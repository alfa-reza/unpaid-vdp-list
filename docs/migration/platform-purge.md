# Wave-1 purge: platform-hosted VDP entries

Generated: 2026-12-10

Entries whose `official_url` points at a third-party bounty/VDP platform were removed.
Entries hosted on an organisation's own website were kept, even when their `channels`
contained a platform token; for eight mixed entries the platform token was revoked and
the remaining channels were kept.

## Totals

| Metric | Before | After |
| --- | ---: | ---: |
| entries | 2350 | 2265 |
| passive_channel | 543 | 541 |
| featured_beginner | 17 | 14 |
| safe_harbor_explicit | 406 | 361 |

## Summary

- Purged: **85**
- Kept via RAW_EXCEPTION: **2**
- Mixed entries with channel edits: **8**

### Per host

| Host | Entries |
| --- | ---: |
| hackerone.com | 42 |
| intigriti.com | 15 |
| bugcrowd.com | 12 |
| bugbounty.fyi | 6 |
| hackzar.com | 3 |
| iraqbugbounty.com | 2 |
| yeswehack.com | 2 |
| encryptsec.com | 1 |
| gobugfree.com | 1 |
| zerocopter.com | 1 |

### Per country file

| Country | Entries |
| --- | ---: |
| AU | 2 |
| BB | 1 |
| BD | 3 |
| BE | 10 |
| BR | 3 |
| CA | 1 |
| CH | 2 |
| EE | 1 |
| GLOBAL | 38 |
| GR | 1 |
| ID | 1 |
| IQ | 3 |
| JP | 1 |
| LI | 1 |
| MX | 1 |
| NO | 1 |
| NP | 1 |
| NZ | 1 |
| QA | 1 |
| SE | 1 |
| TR | 1 |
| US | 10 |

## RAW_EXCEPTION

`raw.githubusercontent.com` is on the platform denylist, but the entries below point at
the project's own raw `SECURITY.md` policy file. They are legitimate reporting references
and were kept.

- `global-dolibarr-erp-crm` (GLOBAL.json) - https://raw.githubusercontent.com/frederic34/dolibarr/develop/SECURITY.md
- `global-open-source-pos` (GLOBAL.json) - https://raw.githubusercontent.com/opensourcepos/opensourcepos/master/SECURITY.md

## Mixed entries: channel edits

| id | Channels before | Channels after |
| --- | --- | --- |
| `cz-kiwi-com` | hackerone, security_txt | security_txt |
| `global-amazon-web-services-aws-vdp` | email, hackerone | email |
| `global-qantas-group-vdp` | bugcrowd, email, security_txt | email, security_txt |
| `iq-miswag` | email, hackerone, security_txt | email, security_txt |
| `ke-safaricom-responsible-disclosure` | email, hackerone | email |
| `kw-gulf-bank` | email, yeswehack | email |
| `us-instructure-canvas` | bugcrowd, email | email |
| `za-naspers-responsible-disclosure` | bugcrowd, email | email |

`contact_email` was not modified for these entries (including `global-qantas-group-vdp`).

## Purged ids

### hackerone.com (42)

- `be-mobile-vikings` (BE.json) - https://hackerone.com/mobilevikings
- `br-hotmart-vdp` (BR.json) - https://hackerone.com/hotmartvdp
- `br-inter-co-banco-inter` (BR.json) - https://hackerone.com/interco_vdp/hacktivity
- `ca-gc-coordinated-vulnerability-disclosure-tbs` (CA.json) - https://hackerone.com/tbs-sct
- `global-airbnb` (GLOBAL.json) - https://hackerone.com/airbnb
- `global-at-t-bug-bounty` (GLOBAL.json) - https://hackerone.com/att
- `global-booking-com` (GLOBAL.json) - https://hackerone.com/bookingcom
- `global-cloudflare` (GLOBAL.json) - https://hackerone.com/cloudflare
- `global-coinbase` (GLOBAL.json) - https://hackerone.com/coinbase
- `global-github` (GLOBAL.json) - https://hackerone.com/github
- `global-gitlab` (GLOBAL.json) - https://hackerone.com/gitlab
- `global-gojek-goto-group` (GLOBAL.json) - https://hackerone.com/gojek
- `global-grab` (GLOBAL.json) - https://hackerone.com/grab
- `global-ibm` (GLOBAL.json) - https://hackerone.com/ibm
- `global-klarna` (GLOBAL.json) - https://hackerone.com/klarna
- `global-latam-airlines` (GLOBAL.json) - https://hackerone.com/latamairlines
- `global-linkedin` (GLOBAL.json) - https://hackerone.com/linkedin
- `global-lufthansa` (GLOBAL.json) - https://hackerone.com/lufthansa
- `global-mercadolibre` (GLOBAL.json) - https://hackerone.com/mercadolibre
- `global-mtn-group-pan-african-hackerone` (GLOBAL.json) - https://hackerone.com/mtn_group/updates
- `global-netflix` (GLOBAL.json) - https://hackerone.com/netflix
- `global-paypal` (GLOBAL.json) - https://hackerone.com/paypal
- `global-revive-adserver` (GLOBAL.json) - https://hackerone.com/revive_adserver/thanks
- `global-salesforce` (GLOBAL.json) - https://hackerone.com/salesforce
- `global-shopify` (GLOBAL.json) - https://hackerone.com/shopify
- `global-spotify` (GLOBAL.json) - https://hackerone.com/spotify
- `global-standard-bank-group-multi-country` (GLOBAL.json) - https://hackerone.com/standardbank
- `global-stripe` (GLOBAL.json) - https://hackerone.com/stripe
- `global-tiktok` (GLOBAL.json) - https://hackerone.com/tiktok
- `global-uber` (GLOBAL.json) - https://hackerone.com/uber
- `global-vf-corporation-vdp` (GLOBAL.json) - https://hackerone.com/vf-corporation-vdp/policy_versions
- `global-vodafone` (GLOBAL.json) - https://hackerone.com/vodafone
- `global-x-xai` (GLOBAL.json) - https://hackerone.com/x
- `gr-aegean-airlines` (GR.json) - https://hackerone.com/aegean_airlines_vdp
- `mx-aerom-xico` (MX.json) - https://hackerone.com/aeromexico_vdp?type=team
- `tr-trendyol-paid-bounty-secondary` (TR.json) - https://hackerone.com/trendyol
- `us-cedars-sinai` (US.json) - https://hackerone.com/cedars-sinai
- `us-los-angeles` (US.json) - https://hackerone.com/city_of_los_angeles_vdp/policy_scopes
- `us-stanford-university` (US.json) - https://hackerone.com/stanford-university
- `us-tennessee-valley-authority` (US.json) - https://hackerone.com/tennessee-valley-authority?type=team
- `us-usa-department-of-defense-vdp` (US.json) - https://hackerone.com/deptofdefense
- `us-usa-gsa-vdp` (US.json) - https://hackerone.com/gsa_vdp

### intigriti.com (15)


### bugcrowd.com (12)

- `au-nsw-service-nsw` (AU.json) - https://bugcrowd.com/engagements/service-nsw-vdp
- `bb-cibc-vdp-firstcaribbean-fcib` (BB.json) - https://bugcrowd.com/engagements/cibc-vdp
- `global-atlassian` (GLOBAL.json) - https://bugcrowd.com/atlassian
- `global-cengage-vdp` (GLOBAL.json) - https://bugcrowd.com/engagements/cengage-vdp
- `global-dell-technologies-application-bug-bounty` (GLOBAL.json) - https://bugcrowd.com/engagements/dell-com
- `global-eurocontrol-europe` (GLOBAL.json) - https://bugcrowd.com/engagements/eurocontrol-vdpc
- `global-mastercard-public-bug-bounty` (GLOBAL.json) - https://bugcrowd.com/engagements/mastercard
- `global-sardine-vdp` (GLOBAL.json) - https://bugcrowd.com/engagements/sardine-vdp-ess
- `nz-anz-vdp` (NZ.json) - https://bugcrowd.com/engagements/anz-vdp
- `us-california-cdt` (US.json) - https://bugcrowd.com/engagements/cdt-vdp-pro
- `us-ncua-national-credit-union-administration` (US.json) - https://bugcrowd.com/engagements/ncua-vdp
- `us-usa-nasa-vdp` (US.json) - https://bugcrowd.com/engagements/nasa-vdp

### bugbounty.fyi (6)

- `au-rmit-university` (AU.json) - https://bugbounty.fyi/programs/rmit-university-vulnerability-disclosure-program
- `br-xp-inc` (BR.json) - https://bugbounty.fyi/programs/xp-inc-vulnerability-disclosure
- `ee-omnios-vultax` (EE.json) - https://bugbounty.fyi/programs/vultax-com
- `iq-elite-pipe-iraq` (IQ.json) - https://bugbounty.fyi/companies/elitepipeiraq.com
- `jp-smarthp-one` (JP.json) - https://bugbounty.fyi/programs/yamagatan-com
- `us-ohio-attorney-general` (US.json) - https://bugbounty.fyi/programs/ohio-attorney-general-s-office-vulnerability-disclosure-engagement

### hackzar.com (3)

- `bd-khulna-university` (BD.json) - https://hackzar.com/programs/khulna-university
- `bd-kisc` (BD.json) - https://hackzar.com/programs/kisc
- `bd-nubtk` (BD.json) - https://hackzar.com/programs/nubtk

### iraqbugbounty.com (2)

- `iq-iraq-bug-bounty-platform-host-programs` (IQ.json) - https://iraqbugbounty.com/
- `iq-iraq-bug-bounty-platform-vdp` (IQ.json) - https://iraqbugbounty.com/programs/ce0129ca-cdc8-4cc7-83e6-cc063cbcd5e7

### yeswehack.com (2)

- `id-dana` (ID.json) - https://yeswehack.com/programs/dana-bug-bounty-program
- `qa-ooredoo-qpsc` (QA.json) - https://yeswehack.com/programs/ooredoo-qpsc-bug-bounty-program

### encryptsec.com (1)


### gobugfree.com (1)


### zerocopter.com (1)
