#!/usr/bin/env perl
use strict;
use warnings;
use utf8;
use JSON::PP;
use Encode qw(decode encode);
use File::Path qw(make_path);

binmode STDOUT, ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';

my $DIODB_PATH   = $ARGV[0] || '/tmp/diodb/program-list.json';
my $REPO_DIR     = $ARGV[1] || '.';
my $STAGING_DIR  = $ARGV[2] || '/tmp/diodb-import';
my $REPORT_DIR   = "$REPO_DIR/reports/diodb-import";

make_path($STAGING_DIR, $REPORT_DIR);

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
    return $s unless defined $s;
    $s =~ s/\x{2014}/-/g;
    $s =~ s/\x{2013}/-/g;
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

sub get_host {
    my ($u) = @_;
    return '' unless defined $u && $u ne '';
    $u =~ s/^\s+|\s+$//g;
    if ($u =~ m{^(?:https?://)?([^/?#:\s]+)}i) {
        my $h = lc($1);
        $h =~ s/^www\.//;
        return $h;
    }
    return '';
}

my %MULTI_SLD = map { $_ => 1 } qw(
    co.uk gov.uk ac.uk org.uk net.uk me.uk nhs.uk police.uk mod.uk
    co.id go.id ac.id or.id web.id sch.id net.id mil.id
    com.au gov.au edu.au org.au net.au asn.au
    co.jp go.jp ne.jp ac.jp or.jp gr.jp ed.jp
    com.br gov.br org.br net.br edu.br
    co.nz govt.nz ac.nz org.nz net.nz
    co.za gov.za ac.za org.za
    com.sg gov.sg edu.sg org.sg
    com.my gov.my edu.my org.my
    co.kr go.kr or.kr ac.kr
    com.tw gov.tw edu.tw org.tw
    com.hk gov.hk edu.hk org.hk
    co.in gov.in ac.in res.in org.in net.in
    gc.ca qc.ca on.ca bc.ca
    com.mx gob.mx org.mx
    com.ar gob.ar
    com.tr gov.tr edu.tr org.tr
    co.il gov.il ac.il org.il
    com.ua gov.ua org.ua
    com.cn gov.cn edu.cn org.cn
    com.vn gov.vn edu.vn
    co.th go.th ac.th or.th
    com.ph gov.ph edu.ph
    com.pk gov.pk edu.pk
    com.ng gov.ng edu.ng
    co.ke go.ke ac.ke
    com.eg gov.eg edu.eg
    com.sa gov.sa edu.sa
    ae gov.ae ac.ae
    eu.int
);

sub registrable_domain {
    my ($h) = @_;
    return '' unless defined $h && $h ne '';
    my @p = split /\./, $h;
    return $h if @p <= 2;
    my $last2 = "$p[-2].$p[-1]";
    if ($MULTI_SLD{$last2} && @p >= 3) {
        return "$p[-3].$last2";
    }
    return $last2;
}

sub norm_name {
    my ($n) = @_;
    return '' unless defined $n;
    $n = lc($n);
    $n =~ s/\b(?:inc|llc|ltd|limited|corp|corporation|gmbh|ag|sa|bv|nv|plc|pty|co|vdp|bug bounty|vulnerability disclosure|program|security)\b//g;
    $n =~ s/[^a-z0-9]//g;
    return $n;
}

# Load countries.json
my $countries = slurp_json("$REPO_DIR/data/countries.json");
my %valid_cc = map { $_->{country_code} => 1 } @$countries;

# Load existing programs
my (%seen_norm_url, %seen_host, %seen_reg_domain, %seen_email, %seen_name, %seen_id);
my $existing_count = 0;
for my $pfile (sort glob("$REPO_DIR/data/programs/*.json")) {
    my $items = slurp_json($pfile);
    for my $p (@$items) {
        $existing_count++;
        $seen_id{ $p->{id} } = 1 if $p->{id};
        for my $f (qw(official_url policy_url contact_url securitytxt_url)) {
            my $u = $p->{$f};
            next unless defined $u && $u ne '';
            my $nu = norm_url($u);
            $seen_norm_url{$nu} = $p->{id} if $nu;
            my $h = get_host($u);
            if ($h) {
                $seen_host{$h} = $p->{id};
                my $rd = registrable_domain($h);
                $seen_reg_domain{$rd} = $p->{id} if $rd;
            }
        }
        for my $d (@{ $p->{domains} || [] }) {
            my $dl = lc($d);
            $dl =~ s/^www\.//;
            $seen_host{$dl} = $p->{id};
            my $rd = registrable_domain($dl);
            $seen_reg_domain{$rd} = $p->{id} if $rd;
        }
        if ($p->{contact_email}) {
            $seen_email{ lc($p->{contact_email}) } = $p->{id};
        }
        my $nn = norm_name($p->{name});
        $seen_name{$nn} = $p->{id} if length($nn) >= 4;
    }
}

# Known aliases already in GLOBAL.json (different URL shortener / brand domain)
$seen_norm_url{'g.co/vrp'} = 'global-google-bug-hunters-vrp';
$seen_norm_url{'google.com/about/appsecurity'} = 'global-google-bug-hunters-vrp';
$seen_norm_url{'atlassian.com/trust/security/report-a-vulnerability'} = 'global-atlassian';

# Load do-not-test.json
my $dnt = slurp_json("$REPO_DIR/data/do-not-test.json");
my (%dnt_url, %dnt_host, %dnt_name);
for my $d (@$dnt) {
    if ($d->{source_url}) {
        $dnt_url{ norm_url($d->{source_url}) } = $d->{id};
        my $h = get_host($d->{source_url});
        $dnt_host{$h} = $d->{id} if $h;
    }
    my $nn = norm_name($d->{name});
    $dnt_name{$nn} = $d->{id} if length($nn) >= 4;
}

# Third-party bug bounty / VDP aggregator platforms to exclude
my @PLATFORM_DOMAINS = qw(
    hackerone.com
    bugcrowd.com
    intigriti.com
    yeswehack.com
    hackenproof.com
    federacy.com
    openbugbounty.org
    yogosha.com
    zerocopter.com
    synack.com
    immunefi.com
    huntr.dev
    huntr.com
    cobalt.io
    bugbountyhq.com
    safehats.com
    bountyfactory.io
    vulnerability-lab.com
    inspectiv.com
    bugv.io
);

sub matches_platform {
    my ($url) = @_;
    my $h = get_host($url);
    return '' unless $h;
    for my $pd (@PLATFORM_DOMAINS) {
        return $pd if $h eq $pd || $h =~ /\.\Q$pd\E$/;
    }
    return '';
}

# Deterministic ccTLD map (only unambiguous national TLDs; .io/.co/.ai/.me/.tv/.cc/.ws/.gg/.eu/.edu excluded -> ambiguous)
my %CCTLD_TO_ISO = (
    uk => 'GB', gb => 'GB',
    id => 'ID',
    de => 'DE',
    nl => 'NL',
    fr => 'FR',
    jp => 'JP',
    au => 'AU',
    ca => 'CA',
    in => 'IN',
    sg => 'SG',
    my => 'MY',
    ph => 'PH',
    th => 'TH',
    vn => 'VN',
    kr => 'KR',
    tw => 'TW',
    hk => 'HK',
    cn => 'CN',
    nz => 'NZ',
    za => 'ZA',
    br => 'BR',
    mx => 'MX',
    ar => 'AR',
    cl => 'CL',
    pe => 'PE',
    uy => 'UY',
    dk => 'DK',
    no => 'NO',
    se => 'SE',
    fi => 'FI',
    is => 'IS',
    ie => 'IE',
    ch => 'CH',
    at => 'AT',
    be => 'BE',
    lu => 'LU',
    es => 'ES',
    pt => 'PT',
    it => 'IT',
    pl => 'PL',
    cz => 'CZ',
    sk => 'SK',
    hu => 'HU',
    ro => 'RO',
    bg => 'BG',
    hr => 'HR',
    si => 'SI',
    ee => 'EE',
    lv => 'LV',
    lt => 'LT',
    gr => 'GR',
    tr => 'TR',
    il => 'IL',
    ae => 'AE',
    sa => 'SA',
    qa => 'QA',
    kw => 'KW',
    eg => 'EG',
    ng => 'NG',
    ke => 'KE',
    ua => 'UA',
    ru => 'RU',
    by => 'BY',
    kz => 'KZ',
    pk => 'PK',
    bd => 'BD',
    lk => 'LK',
    np => 'NP',
    us => 'US',
    gov => 'US',
    mil => 'US',
);

sub detect_cctld {
    my ($url) = @_;
    my $h = get_host($url);
    return '' unless $h;
    my @p = split /\./, $h;
    return '' unless @p >= 2;
    my $tld = $p[-1];
    if (exists $CCTLD_TO_ISO{$tld}) {
        my $cc = $CCTLD_TO_ISO{$tld};
        return $cc if $valid_cc{$cc};
    }
    return '';
}

my $diodb = slurp_json($DIODB_PATH);
my @rejected;
my %counts = (
    total_diodb             => scalar(@$diodb),
    existing_repo           => $existing_count,
    rejected_dead           => 0,
    rejected_platform       => 0,
    rejected_dup_repo       => 0,
    rejected_dup_dnt        => 0,
    rejected_internal_clust => 0,
    unique_candidates       => 0,
    bucket_cctld            => 0,
    bucket_ambiguous        => 0,
);

sub add_reject {
    my ($entry, $reason, $detail) = @_;
    push @rejected, {
        program_name  => clean_emdash($entry->{program_name} // ''),
        policy_url    => $entry->{policy_url} // '',
        contact_url   => $entry->{contact_url} // '',
        contact_email => $entry->{contact_email} // '',
        reason        => $reason,
        detail        => $detail,
    };
}

my %clusters;
my @cluster_order;

for my $e (@$diodb) {
    # Sanitize minor format issues
    for my $k (keys %$e) {
        $e->{$k} = clean_emdash($e->{$k}) if defined $e->{$k} && !ref($e->{$k});
    }
    if ($e->{contact_url} && $e->{contact_url} =~ /^[^@\s]+\@[^@\s]+$/ && $e->{contact_url} !~ m{^https?://}i) {
        $e->{contact_email} ||= $e->{contact_url};
        $e->{contact_url} = '';
    }
    if ($e->{policy_url} && $e->{policy_url} !~ m{^https?://}i) {
        $e->{policy_url} = 'https://' . $e->{policy_url};
    }

    # 1. Dead / empty status
    my $st = $e->{policy_url_status} // '';
    if ($st ne 'alive') {
        $counts{rejected_dead}++;
        add_reject($e, 'dead_or_empty_status', "policy_url_status=$st");
        next;
    }

    # 2. Platform exclusion (policy_url OR contact_url)
    my $p_plat = matches_platform($e->{policy_url});
    my $c_plat = matches_platform($e->{contact_url});
    if ($p_plat || $c_plat) {
        $counts{rejected_platform}++;
        my $where = ($p_plat && $c_plat) ? "both($p_plat/$c_plat)" : $p_plat ? "policy_url($p_plat)" : "contact_url($c_plat)";
        add_reject($e, 'platform_excluded', $where);
        next;
    }

    # 3. Dedup against do-not-test.json
    my $pu_norm = norm_url($e->{policy_url});
    my $cu_norm = norm_url($e->{contact_url});
    my $pu_host = get_host($e->{policy_url});
    my $nname   = norm_name($e->{program_name});

    if ($dnt_url{$pu_norm} || ($cu_norm && $dnt_url{$cu_norm}) || ($pu_host && $dnt_host{$pu_host}) || ($nname && $dnt_name{$nname})) {
        my $hit = $dnt_url{$pu_norm} || $dnt_url{$cu_norm} || $dnt_host{$pu_host} || $dnt_name{$nname};
        $counts{rejected_dup_dnt}++;
        add_reject($e, 'dup_do_not_test', "matches DNT: $hit");
        next;
    }

    # 4. Dedup against existing repo
    my $pu_rd = registrable_domain($pu_host);
    my $em_l  = lc($e->{contact_email} // '');
    my $dup_hit = $seen_norm_url{$pu_norm}
        || ($cu_norm && $seen_norm_url{$cu_norm})
        || ($pu_host && $seen_host{$pu_host})
        || ($pu_rd   && $seen_reg_domain{$pu_rd})
        || ($em_l    && $seen_email{$em_l})
        || ($nname   && $seen_name{$nname});

    if ($dup_hit) {
        $counts{rejected_dup_repo}++;
        add_reject($e, 'dup_existing_repo', "matches existing: $dup_hit");
        next;
    }

    # 5. Collapse internal clusters sharing the exact same normalized policy_url
    if (exists $clusters{$pu_norm}) {
        $counts{rejected_internal_clust}++;
        push @{ $clusters{$pu_norm}{extra_names} }, $e->{program_name} if $e->{program_name};
        push @{ $clusters{$pu_norm}{extra_domains} }, $pu_host if $pu_host;
        add_reject($e, 'internal_cluster_merged', "collapsed into policy_url=$pu_norm");
        next;
    }

    $clusters{$pu_norm} = {
        entry         => $e,
        norm_url      => $pu_norm,
        host          => $pu_host,
        extra_names   => [],
        extra_domains => $pu_host ? [$pu_host] : [],
    };
    push @cluster_order, $pu_norm;
}

my (@bucket_cctld, @bucket_ambiguous);
my %cctld_dist;

for my $k (@cluster_order) {
    my $c = $clusters{$k};
    my $e = $c->{entry};

    # Unique domains
    my %dom_seen;
    my @doms;
    for my $d (@{ $c->{extra_domains} }) {
        next unless $d;
        next if $dom_seen{$d}++;
        push @doms, $d;
    }

    my $cc = detect_cctld($e->{policy_url});
    my $rec = {
        program_name             => $e->{program_name} // '',
        policy_url               => $e->{policy_url} // '',
        contact_url              => $e->{contact_url} || JSON::PP::null,
        contact_email            => $e->{contact_email} || JSON::PP::null,
        securitytxt_url          => $e->{securitytxt_url} || JSON::PP::null,
        pgp_key                  => $e->{pgp_key} || JSON::PP::null,
        hall_of_fame             => $e->{hall_of_fame} || JSON::PP::null,
        offers_bounty            => $e->{offers_bounty} // '',
        offers_swag              => $e->{offers_swag} ? JSON::PP::true : JSON::PP::false,
        safe_harbor_diodb        => $e->{safe_harbor} // '',
        public_disclosure        => $e->{public_disclosure} // '',
        disclosure_timeline_days => $e->{disclosure_timeline_days},
        launch_date              => $e->{launch_date} // '',
        preferred_languages      => $e->{preferred_languages} // '',
        domains                  => \@doms,
        cluster_size             => 1 + scalar(@{ $c->{extra_names} }),
        detected_country         => $cc || undef,
    };

    $counts{unique_candidates}++;
    if ($cc) {
        $counts{bucket_cctld}++;
        $cctld_dist{$cc}++;
        push @bucket_cctld, $rec;
    } else {
        $counts{bucket_ambiguous}++;
        push @bucket_ambiguous, $rec;
    }
}

$counts{cctld_breakdown} = \%cctld_dist;

write_json("$STAGING_DIR/bucket_cctld_known.json", \@bucket_cctld);
write_json("$STAGING_DIR/bucket_ambiguous.json", \@bucket_ambiguous);
write_json("$STAGING_DIR/stats.json", \%counts);
write_json("$REPORT_DIR/rejected_summary.json", \@rejected);

open my $tsv, '>:encoding(UTF-8)', "$REPORT_DIR/rejected_summary.tsv" or die $!;
print $tsv "reason\tdetail\tprogram_name\tpolicy_url\tcontact_url\tcontact_email\n";
for my $r (@rejected) {
    my @cols = map { my $v = $_ // ''; $v =~ s/[\t\r\n]+/ /g; $v }
        ($r->{reason}, $r->{detail}, $r->{program_name}, $r->{policy_url}, $r->{contact_url}, $r->{contact_email});
    print $tsv join("\t", @cols) . "\n";
}
close $tsv;

print $json->encode(\%counts);
