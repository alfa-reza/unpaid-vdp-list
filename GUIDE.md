# Guide, field legend & safety rules

> **Legal disclaimer:** The legal notes, safe-harbor summaries, and country warnings in this repository are informational summaries of public pages and legislation. They are **not legal advice** and do not grant permission to test any system. Always read the current official program page and local law before testing.

## How to read each entry

Programs are organized by country in [content/countries/](content/countries/), with multi-country platforms and open-source projects in [content/global.md](content/global.md).

Inside each file, entries are grouped into: **National government**, **Subnational governments**, **Companies & platforms**, **Universities & institutions**, and **Passive reporting channels** (official contacts with no testing permission).

### Entry fields

- **Official**: direct link to the program policy or official `security.txt`.
- **Channel**: how reports are submitted (`portal`, `email`, `HackerOne`, `Bugcrowd`, `Intigriti`, `YesWeHack`, `security.txt`, etc.).
- **Safe harbor**: written promise that good-faith, in-scope research will not be prosecuted (`explicit`, `partial`, or `none`). If `none`, confirm permission in writing before active testing.
- **Recognition**: public credit on offer (Hall of Fame, certificate, letter of appreciation, CVE credit, or `none`).
- **Reward**: `none`, `token` (gift card, swag, or points), `discretionary`, or `paid` (with stated amount).
- **Language**: accepted **report language** (for example, `EN` means reports in English are accepted). This describes the reporting language, not who is eligible to participate.
- **Restriction** *(optional)*: shown only when the official source states a limit on who may report (for example, `national ID required`, `students & staff only`, `invite-only`). No `Restriction` line means no eligibility limit was found in the official source; the program's own terms still apply.
- **Last checked**: date of the last check (`YYYY-MM-DD`) and verification status:
  - `Status: verified`: official page was read directly.
  - `Status: verify-live`: re-open the official page and confirm live safe-harbor wording and scope before active testing.
- **Notes**: key scope limits, SLAs, AI rules, or whether the program explicitly welcomes international researchers.

## Passive reporting channels

Passive reporting channels (`security.txt` files or CSIRT/CERT contacts without a VDP) are **not** authorization to test. Report only issues you observed passively without active scanning or exploitation, and request written acknowledgment.

## Safety rules

1. **Prioritize explicit safe harbor.** Read the scope and out-of-scope lists on the official page before touching any target.
2. **Test only with your own accounts.** Never access, modify, or download other users' data. Stop at minimal proof of impact.
3. **Use extra care on sensitive targets:** child data (Kief Skole, Tasmania DoE, EducaMadrid), patient data (UMMC, NHS, AP-HP, CHU Lyon, Bupa), election systems (SC, Ohio, Iowa), and fintech targets.
4. **No written safe harbor is not permission to test.** For permission-first targets (most Asia/Africa subnational entries, UTPL, Japanese CSIRTs, ITB, Middle East national CERTs, Latin America permission-first channels, UK Group C/D, AKDB), send an introduction and permission email first.
5. **Respect disclosure rules.** Keep findings confidential until the program permits disclosure. Several programs (DoD, Plausible, Los Angeles, Ohio SOS, Trustly, Aegean, Hotmart, XP, Cengage, Bupa, ANZ, LATAM, Aeroméxico, SAS) restrict or ban public write-ups.
6. **Request recognition explicitly** in your report for discretionary programs (IISc, UPG, Maryland, Madrid HoF, IBD nomination for Dutch municipalities).
7. **Target-specific technical limits:**
   - **Sheffield (university)**: bans automated scanners/fuzzers and requires stopping after the first vulnerability.
   - **Twente**: drops PDF/DOC attachments.
   - **THWS**: rejects pseudonyms.
   - **New York State ITS**: bans automated scanners.
   - **EducaMadrid**: requires the `X-007-HACKER` header and max 7 req/s.
   - **MAGDOX**: allows testing only in an isolated/local environment.
   - **Duke**: requires written permission for scanning.

## Country-specific legal notes

- **Conflict & high-risk jurisdictions (Iran, Yemen, Sudan, Libya):** Do not run active testing against Iranian or Yemeni systems. For Sudan and Libya, conflict conditions and strict cybercrime laws make active testing unsafe; keep to passive reporting or obtain explicit written authorization first (see [content/traps.md](content/traps.md)).
- **Singapore GovTech:** observe-and-report only.
- **United Kingdom (NHS England):** authorizes no testing under the Computer Misuse Act 1990.
- **Turkey:** Turkey's 2025 cyber law (8–12 years imprisonment for unauthorized access) makes USOM and Turkish municipal testing unsafe; passive findings only.
- **Ecuador:** Ecuador's 2026 law requires explicit consent (UTA).
- **Pakistan:** PKCERT international eligibility is confirmed, but its safe-harbor wording is unverified; keep to non-destructive testing and minimal proof.
- **India:** IT Act §§43/66 still apply without written permission.
- **Tunisia & Egypt:** Tunisia's Decree-Law 2022-54 and Egypt's Law 175/2018 are broad; stay strictly inside written program policies.
- **France:** No general researcher safe harbor (Penal Code Art. 323-1); use the ANSSI/CERT-FR route or written permission only.
- **Mozambique:** Lei 13/2026 provides a statutory shield via nCSIRT.Mz / CSIRT.GOV.

## AI usage rules

Rules vary widely by program. Always check the official page first:

- **Banned / strictly restricted:** Kukar "VDP Etam" bans AI-assisted testing and AI-written reports (grammar/translation of self-written reports only). Dokan, Jellyfin, and VDP.DO reject automated or AI-generated reports. Land Niederösterreich ignores unverified "AI slop" (manual verification and visual PoC required).
- **Allowed with manual verification:** Canada GC CVD, Zulip, Kredivo, GADSC Santa Cruz, Canton of Aargau, LLV, VTEX, and Immich allow AI tools only when paired with meaningful human analysis, fresh/live manual verification, and no mass submissions. Indonesian programs generally reject raw scanner output without manual validation.
