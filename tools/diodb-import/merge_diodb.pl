#!/usr/bin/env perl
use strict;
use warnings;
use utf8;
use JSON::PP;
use Encode qw(decode encode);
use File::Path qw(make_path);

binmode STDOUT, ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';

my $REPO_DIR    = $ARGV[0] || '.';
my $STAGING_DIR = $ARGV[1] || '/tmp/diodb-import';
my $REPORT_DIR  = "$REPO_DIR/reports/diodb-import";
make_path("$REPO_DIR/data/programs", $REPORT_DIR);

my $json = JSON::PP->new->utf8(1)->pretty(1)->canonical(1);

sub slurp_json {
    my ($path) = @_;
    open my $fh, '<:raw', $path or die "Cannot open $path: $!";
    local $/;
    my $raw = <$fh>;
    close $fh;
    return $json->decode($raw);
}

sub write_json {
    my ($path, $data) = @_;
    open my $fh, '>:raw', $path or die "Cannot write $path: $!";
    print $fh $json->encode($data);
    close $fh;
}

sub clean_emdash {
    my ($s) = @_;
    return '' unless defined $s;
    $s =~ s/\x{2014}/-/g;
    $s =~ s/\x{2013}/-/g;
    $s =~ s/^\s+|\s+$//g;
    return $s;
}

sub norm_url {
    my ($u) = @_;
    return '' unless defined $u && $u ne '';
    $u =~ s/^\s+|\s+$//g;
    $u = lc($u);
    $u =~ s/^https?:\/\/(?:www\.)?//;
    $u =~ s/#.*$//;
    $u =~ s/[?&]utm_[^&]+//g;
    $u =~ s/[?&]$//;
    $u =~ s/\/+$//;
    return $u;
}

sub valid_http_url {
    my ($u) = @_;
    return undef unless defined $u && $u =~ m{^https?://[^\s]+$}i;
    return $u;
}

sub slugify {
    my ($s) = @_;
    $s = lc($s // '');
    $s =~ s/[^a-z0-9]+/-/g;
    $s =~ s/^-+|-+$//g;
    $s = substr($s, 0, 50);
    $s =~ s/-+$//g;
    return $s || 'program';
}

my %LANG_NAME_TO_ISO = (
    english => 'EN', en => 'EN',
    indonesian => 'ID', id => 'ID',
    dutch => 'NL', nl => 'NL',
    german => 'DE', de => 'DE',
    french => 'FR', fr => 'FR',
    spanish => 'ES', es => 'ES',
    portuguese => 'PT', pt => 'PT',
    italian => 'IT', it => 'IT',
    japanese => 'JA', ja => 'JA', jp => 'JA',
    korean => 'KO', ko => 'KO',
    chinese => 'ZH', zh => 'ZH',
    russian => 'RU', ru => 'RU',
    polish => 'PL', pl => 'PL',
    czech => 'CS', cs => 'CS', cz => 'CS',
    danish => 'DA', da => 'DA', dk => 'DA',
    norwegian => 'NO', no => 'NO', nb => 'NO',
    swedish => 'SV', sv => 'SV',
    finnish => 'FI', fi => 'FI',
    turkish => 'TR', tr => 'TR',
    arabic => 'AR', ar => 'AR',
    hindi => 'HI', hi => 'HI',
);

sub parse_languages {
    my ($raw) = @_;
    return ['unknown'] unless defined $raw && $raw ne '';
    my @parts = split /[,;\/|\s]+/, lc($raw);
    my (%seen, @out);
    for my $p (@parts) {
        $p =~ s/[^a-z]//g;
        next unless $p;
        my $iso = $LANG_NAME_TO_ISO{$p} // (length($p) >= 2 && length($p) <= 3 ? uc($p) : undef);
        next unless $iso && $iso =~ /^[A-Z]{2,3}$/;
        next if $seen{$iso}++;
        push @out, $iso;
    }
    return @out ? \@out : ['unknown'];
}

my $countries = slurp_json("$REPO_DIR/data/countries.json");
my %valid_cc = map { $_->{country_code} => 1 } @$countries;
my %VALID_CATS = map { $_ => 1 } qw(national_government subnational_government company university open_source passive_channel);

# Load existing programs
my %by_cc;
my %seen_id;
my %seen_official_url;
my $existing_total = 0;

for my $pfile (sort glob("$REPO_DIR/data/programs/*.json")) {
    my $items = slurp_json($pfile);
    for my $p (@$items) {
        $existing_total++;
        push @{ $by_cc{ $p->{country_code} } }, $p;
        $seen_id{ $p->{id} } = 1;
        if ($p->{official_url}) {
            $seen_official_url{ norm_url($p->{official_url}) } = $p->{id};
        }
    }
}

# Load 1,210 candidates
my $cctld_cands = slurp_json("$STAGING_DIR/bucket_cctld_known.json");
my $ambig_cands = slurp_json("$STAGING_DIR/bucket_ambiguous.json");
my @all_cands = (@$cctld_cands, @$ambig_cands);

# Load all decisions
my %dec_by_url;
for my $df (sort glob("$STAGING_DIR/decisions/*.json")) {
    my $arr = slurp_json($df);
    for my $d (@$arr) {
        next unless ref($d) eq 'HASH' && $d->{policy_url};
        $dec_by_url{ $d->{policy_url} } = $d;
    }
}

my $pre_stats = slurp_json("$STAGING_DIR/stats.json");
my $pre_rejected = slurp_json("$REPORT_DIR/rejected_summary.json");

my (%post_reject_counts, %country_added, %conf_counts);
my (@accepted_log, @post_rejected);
my $missing_dec = 0;

for my $c (@all_cands) {
    my $pu = $c->{policy_url};
    my $d = $dec_by_url{$pu};
    unless ($d) {
        $missing_dec++;
        next;
    }

    my $decision = lc($d->{decision} // 'reject');
    if ($decision ne 'accept') {
        my $reason = $d->{reject_reason} || 'post_review_rejected';
        $post_reject_counts{$reason}++;
        push @post_rejected, {
            program_name  => clean_emdash($c->{program_name}),
            policy_url    => $pu,
            contact_url   => $c->{contact_url} // '',
            contact_email => $c->{contact_email} // '',
            reason        => "ai_$reason",
            detail        => clean_emdash($d->{evidence} // ''),
        };
        next;
    }

    my $off_u = valid_http_url($pu);
    unless ($off_u) {
        $post_reject_counts{invalid_url}++;
        push @post_rejected, {
            program_name  => clean_emdash($c->{program_name}),
            policy_url    => $pu,
            contact_url   => $c->{contact_url} // '',
            contact_email => $c->{contact_email} // '',
            reason        => 'ai_dead_or_invalid',
            detail        => 'Invalid policy_url format',
        };
        next;
    }

    my $nu = norm_url($off_u);
    if ($seen_official_url{$nu}) {
        $post_reject_counts{duplicate_official_url}++;
        push @post_rejected, {
            program_name  => clean_emdash($c->{program_name}),
            policy_url    => $pu,
            contact_url   => $c->{contact_url} // '',
            contact_email => $c->{contact_email} // '',
            reason        => 'post_dup_official_url',
            detail        => "Collides with $seen_official_url{$nu}",
        };
        next;
    }

    my $cc = uc($d->{country_code} // 'GLOBAL');
    $cc = 'GLOBAL' unless $valid_cc{$cc};

    my $cat = lc($d->{category} // 'company');
    $cat = 'company' unless $VALID_CATS{$cat};

    my $base_id = lc($cc) . '-' . slugify($c->{program_name});
    my $pid = $base_id;
    my $suffix = 2;
    while ($seen_id{$pid}) {
        $pid = "$base_id-$suffix";
        $suffix++;
    }
    $seen_id{$pid} = 1;
    $seen_official_url{$nu} = $pid;

    my $cu = valid_http_url($c->{contact_url});
    my $ce = ($c->{contact_email} && $c->{contact_email} =~ /\@/) ? $c->{contact_email} : undef;
    my $st = valid_http_url($c->{securitytxt_url});
    my $pg = valid_http_url($c->{pgp_key});
    my $hf = valid_http_url($c->{hall_of_fame});

    my @channels;
    push @channels, 'email' if $ce;
    push @channels, 'form'  if $cu;
    push @channels, 'security_txt' if $st;
    @channels = ('other') unless @channels;

    my @recog;
    push @recog, 'hall_of_fame' if $hf;
    push @recog, 'swag' if $c->{offers_swag};
    @recog = ('unknown') unless @recog;

    my $ob = lc($c->{offers_bounty} // '');
    my $reward = $ob eq 'yes' ? 'paid' : $ob eq 'partial' ? 'discretionary' : $ob eq 'no' ? 'none' : 'unknown';

    my $notes_en = clean_emdash($d->{notes_en}) || "Official VDP listed in diodb.";
    my $notes_id = clean_emdash($d->{notes_id}) || "Kebijakan pengungkapan kerentanan resmi yang tercatat di diodb.";

    my $entry = {
        id                   => $pid,
        name                 => clean_emdash($c->{program_name}),
        country_code         => $cc,
        category             => $cat,
        official_url         => $off_u,
        policy_url           => $off_u,
        contact_url          => $cu // JSON::PP::null,
        contact_email        => $ce // JSON::PP::null,
        securitytxt_url      => $st // JSON::PP::null,
        pgp_key_url          => $pg // JSON::PP::null,
        hall_of_fame_url     => $hf // JSON::PP::null,
        domains              => $c->{domains} || [],
        channels             => \@channels,
        safe_harbor          => 'unknown',
        safe_harbor_evidence => JSON::PP::null,
        recognition          => \@recog,
        reward               => $reward,
        reward_details       => JSON::PP::null,
        languages            => parse_languages($c->{preferred_languages}),
        restriction          => JSON::PP::null,
        source               => 'diodb',
        featured_beginner    => JSON::PP::false,
        notes                => {
            en => $notes_en,
            id => $notes_id,
        },
    };

    push @{ $by_cc{$cc} }, $entry;
    $country_added{$cc}++;
    my $conf = lc($d->{confidence} // 'medium');
    $conf_counts{$conf}++;
    push @accepted_log, {
        id           => $pid,
        name         => $entry->{name},
        country_code => $cc,
        category     => $cat,
        official_url => $off_u,
        confidence   => $conf,
        evidence     => clean_emdash($d->{evidence} // ''),
    };
}

# Write updated data/programs/<CC>.json sorted by id
for my $cc (sort keys %by_cc) {
    my @sorted = sort { $a->{id} cmp $b->{id} } @{ $by_cc{$cc} };
    write_json("$REPO_DIR/data/programs/$cc.json", \@sorted);
}

# Combined rejected_summary
my @all_rejected = (@$pre_rejected, @post_rejected);
write_json("$REPORT_DIR/rejected_summary.json", \@all_rejected);
open my $rtsv, '>:encoding(UTF-8)', "$REPORT_DIR/rejected_summary.tsv" or die $!;
print $rtsv "reason\tdetail\tprogram_name\tpolicy_url\tcontact_url\tcontact_email\n";
for my $r (@all_rejected) {
    my @cols = map { my $v = $_ // ''; $v =~ s/[\t\r\n]+/ /g; $v }
        ($r->{reason}, $r->{detail}, $r->{program_name}, $r->{policy_url}, $r->{contact_url}, $r->{contact_email});
    print $rtsv join("\t", @cols) . "\n";
}
close $rtsv;

# Accepted classification log
open my $ctsv, '>:encoding(UTF-8)', "$REPORT_DIR/accepted_classifications.tsv" or die $!;
print $ctsv "id\tcountry_code\tcategory\tconfidence\tname\tofficial_url\tevidence\n";
for my $a (@accepted_log) {
    my @cols = map { my $v = $_ // ''; $v =~ s/[\t\r\n]+/ /g; $v }
        ($a->{id}, $a->{country_code}, $a->{category}, $a->{confidence}, $a->{name}, $a->{official_url}, $a->{evidence});
    print $ctsv join("\t", @cols) . "\n";
}
close $ctsv;

# Reconciliation counts
my $accepted_total = scalar(@accepted_log);
my $post_rej_total = scalar(@post_rejected);
my $new_total = $existing_total + $accepted_total;

# Write REPORT.md
open my $rep, '>:encoding(UTF-8)', "$REPORT_DIR/REPORT.md" or die $!;
print $rep "# diodb Import & Filtering Report\n\n";
print $rep "- **Source:** `disclose/diodb` (`program-list.json`, License: CC0 1.0 Universal)\n";
print $rep "- **Attribution & License Copy:** `NOTICE/README.md` & `NOTICE/CC0-1.0.txt`\n";
print $rep "- **Platform Policy:** Excluded all entries with `policy_url` or `contact_url` on third-party bug bounty platforms (`hackerone`, `bugcrowd`, `intigriti`, `yeswehack`, `federacy`, `zerocopter`, `openbugbounty`, `cobalt`, `synack`, `yogosha`, etc.).\n";
print $rep "- **Safe Harbor Policy:** Set `safe_harbor: \"unknown\"` across imported entries (strict evidence rule; `diodb` claims preserved in `notes`).\n\n";

print $rep "## 1. Reconciliation Funnel\n\n";
print $rep "| Stage | Count |\n| --- | ---: |\n";
print $rep "| Total `diodb` raw entries | $pre_stats->{total_diodb} |\n";
print $rep "| (-) Dead or empty `policy_url_status` | $pre_stats->{rejected_dead} |\n";
print $rep "| (-) Third-party platform excluded | $pre_stats->{rejected_platform} |\n";
print $rep "| (-) Duplicate with `do-not-test.json` | $pre_stats->{rejected_dup_dnt} |\n";
print $rep "| (-) Duplicate with existing repo (1,262) | $pre_stats->{rejected_dup_repo} |\n";
print $rep "| (-) Internal `diodb` duplicate `policy_url` clusters merged | $pre_stats->{rejected_internal_clust} |\n";
print $rep "| **= Unique candidates sent to AI (`subq/subq-savant-1.4` + `exa`)** | **$pre_stats->{unique_candidates}** |\n";
print $rep "| (-) Post-review rejected (`non_vdp_privacy_page`, `vendor_default`, etc.) | $post_rej_total |\n";
print $rep "| (-) Missing AI decision | $missing_dec |\n";
print $rep "| **= Total New Entries Accepted** | **$accepted_total** |\n\n";
print $rep "**Repository Total:** `$existing_total` -> **`$new_total`** (+`$accepted_total`)\n\n";

print $rep "## 2. Post-Review Rejections Breakdown\n\n";
print $rep "| Reason | Count |\n| --- | ---: |\n";
for my $k (sort keys %post_reject_counts) {
    print $rep "| `$k` | $post_reject_counts{$k} |\n";
}

print $rep "\n## 3. Confidence Distribution (Accepted)\n\n";
print $rep "| Confidence | Count |\n| --- | ---: |\n";
for my $k (sort keys %conf_counts) {
    print $rep "| `$k` | $conf_counts{$k} |\n";
}

print $rep "\n## 4. Additions Per Country (`data/programs/<CC>.json`)\n\n";
print $rep "| Country Code | Added | New Total |\n| --- | ---: | ---: |\n";
for my $cc (sort { $country_added{$b} <=> $country_added{$a} || $a cmp $b } keys %country_added) {
    my $tot = scalar(@{ $by_cc{$cc} });
    print $rep "| `$cc` | +$country_added{$cc} | $tot |\n";
}
close $rep;

print "MERGE_DONE existing=$existing_total accepted=$accepted_total new_total=$new_total post_rejected=$post_rej_total missing=$missing_dec\n";
