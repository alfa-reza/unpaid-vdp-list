# diodb Import & Filtering Report

- **Source:** `disclose/diodb` (`program-list.json`, License: CC0 1.0 Universal)
- **Attribution & License Copy:** `NOTICE/README.md` & `NOTICE/CC0-1.0.txt`
- **Platform Policy:** Excluded all entries with `policy_url`, `contact_url`, or `contact_email` on third-party bug bounty platforms (`hackerone`, `bugcrowd`, `intigriti`, `yeswehack`, `federacy`, `zerocopter`, `openbugbounty`, `cobalt`, `synack`, `yogosha`, `hacktify`, etc.).
- **Safe Harbor Policy:** Set `safe_harbor: "unknown"` across imported entries (strict evidence rule; `diodb` claims preserved in `notes`).

## 1. Reconciliation Funnel

| Stage | Count |
| --- | ---: |
| Total `diodb` raw entries | 2433 |
| (-) Dead or empty `policy_url_status` | 22 |
| (-) Third-party platform excluded | 291 |
| (-) Duplicate with `do-not-test.json` | 4 |
| (-) Duplicate with existing repo (1,262) | 672 |
| (-) Internal `diodb` duplicate `policy_url` clusters merged | 234 |
| **= Unique candidates sent to AI (`subq/subq-savant-1.4` + `exa`)** | **1210** |
| (-) Post-review rejected (`non_vdp_privacy_page`, `dead_or_invalid`, `platform_excluded`, etc.) | 85 |
| (-) Missing AI decision | 2 |
| **= Total New Entries Accepted** | **1123** |

**Repository Total:** `1262` -> **`2385`** (+`1123`)

## 2. Post-Review Rejections Breakdown

| Reason | Count |
| --- | ---: |
| `dead_or_invalid` | 18 |
| `non_vdp_privacy_page` | 62 |
| `platform_excluded` | 4 |
| `vendor_default` | 1 |

## 3. Confidence Distribution (Accepted)

| Confidence | Count |
| --- | ---: |
| `high` | 774 |
| `low` | 15 |
| `medium` | 334 |

## 4. Additions Per Country (`data/programs/<CC>.json`)

| Country Code | Added | New Total |
| --- | ---: | ---: |
| `GLOBAL` | +519 | 638 |
| `US` | +296 | 382 |
| `NL` | +70 | 164 |
| `GB` | +48 | 114 |
| `DE` | +26 | 56 |
| `IN` | +24 | 47 |
| `AU` | +18 | 46 |
| `CA` | +13 | 30 |
| `CH` | +11 | 23 |
| `NZ` | +9 | 13 |
| `FR` | +8 | 38 |
| `SE` | +7 | 15 |
| `BE` | +6 | 24 |
| `DK` | +6 | 14 |
| `CZ` | +5 | 11 |
| `FI` | +5 | 12 |
| `AT` | +4 | 12 |
| `ES` | +4 | 16 |
| `NO` | +4 | 14 |
| `SG` | +4 | 11 |
| `AE` | +3 | 7 |
| `ID` | +3 | 150 |
| `IL` | +3 | 6 |
| `IT` | +3 | 21 |
| `JP` | +3 | 19 |
| `KR` | +3 | 5 |
| `EE` | +2 | 4 |
| `PT` | +2 | 9 |
| `TW` | +2 | 13 |
| `AR` | +1 | 15 |
| `BD` | +1 | 14 |
| `BG` | +1 | 2 |
| `IE` | +1 | 3 |
| `IS` | +1 | 4 |
| `LK` | +1 | 11 |
| `LU` | +1 | 3 |
| `LV` | +1 | 9 |
| `MY` | +1 | 13 |
| `PL` | +1 | 7 |
| `TR` | +1 | 13 |
| `ZA` | +1 | 14 |
