# Switzerland

## Subnational governments

### City of Zürich
- Official: https://www.stadt-zuerich.ch/de/service/vulnerability-disclosure-program.html
- Channel: unknown
- Safe harbor: none; strongest safe harbor (Swiss Penal Code 143/143bis/144bis)
- Recognition: thanks
- Reward: none
- Language: EN
- Last checked: 2026-12-07 · Status: verified
- Notes: first-reporter recognition

### Canton of Geneva
- Official: https://www.ge.ch/en/report-online-security-breach/how-report-vulnerability
- Channel: form
- Safe harbor: none
- Recognition: thanks
- Reward: none
- Language: EN/FR
- Last checked: 2026-12-07 · Status: verified
- Notes: official disclosure policy (FR: https://www.ge.ch/signaler-faille-securite/comment-signaler-vulnerabilite): allow a reasonable time to fix before disclosure, do not disclose to third parties before the fix; scope = Geneva cantonal administration services; aimed at cybersecurity specialists and vigilant citizens; acknowledgement with estimated processing time ≤3 workdays; no safe-harbor promise

### Canton of Aargau
- Official: https://www.ag.ch/en/vdp
- Channel: portal
- Safe harbor: none; strongest safe harbor
- Recognition: thanks
- Reward: none
- Language: EN
- Last checked: 2026-12-07 · Status: verified
- Notes: Open to international researchers. first-reporter recognition; manual verification of automated-tool reports required

### Canton of Bern KAIO
- Official: https://www.kaio.fin.be.ch/de/start/dienstleistungen/sicherheit/melden-einer-schwachstelle--cvd-.html
- Channel: form
- Safe harbor: explicit
- Recognition: none
- Reward: none
- Language: DE
- Last checked: 2026-12-07 · Status: verified
- Notes: Open to international researchers. official KAIO CVD page with reporting form; rules page (…/rahmenbedingungen-und-regeln--cvd-.html): explicit safe harbor (no civil/criminal steps when the rules are followed), no compensation, anonymous allowed; fastest DACH SLA (ack ≤3 workdays, triage ≤5 workdays, solution coordination ≤60 days); no HoF

### Canton of Jura / RCJU
- Official: https://www.jura.ch/scripts/index.aspx?idn=12853
- Channel: portal
- Safe harbor: explicit
- Recognition: thanks+CVE
- Reward: discretionary
- Language: FR/EN
- Last checked: 2026-12-07 · Status: verified
- Notes: Open to international researchers. name credit with consent + CVE coordination; formal bilingual CVD: ack ≤5 workdays, triage ≤10, remediation coordination ≤60 days; anonymous allowed; small French-speaking canton, very low competition; possible reward eligibility via Bug Bounty Switzerland (see PAID)

### Canton of Valais
- Official: https://vs.ch/vdp
- Channel: email
- Safe harbor: none
- Recognition: none
- Reward: none
- Language: EN
- Last checked: 2026-12-07 · Status: verify-live
- Notes: Open to international researchers. no credit promised; ask explicitly; official VDP for all cantonal digital assets, 90-day publication embargo; security-incidents@vs.ch; test very conservatively, no non-prosecution clause

### University of Basel
- Official: https://app.intigriti.com/programs/universityofbasel/universityofbaselvdp/detail
- Channel: platform
- Safe harbor: none
- Recognition: none
- Reward: none
- Language: EN
- Last checked: 2026-12-07 · Status: verify-live
- Notes: new Intigriti program 2026; avoid Reflected XSS (known)

## Universities & institutions

### ETH Zurich
- Official: https://www.ethz.ch/.well-known/security.txt
- Channel: email security@ethz.ch
- Safe harbor: none
- Recognition: none
- Reward: none
- Language: EN/DE
- Last checked: 2026-12-07 · Status: verified
- Notes: reclassified from passive: the official security.txt (expires 2028-01-31) invites reports ("we encourage you to report it to us") under a Vulnerability Disclosure Policy (https://www.ethz.ch/content/dam/ethz/associates/services/Service/IT-Services/files/documents/eth-disclosure-policy-en.pdf) run by the CISEC unit; explicitly no bug bounties and no accreditation offered. Confirm the policy's safe-harbor wording live before active testing

## Companies & platforms

### Universitätsspital Zürich / USZ
- Official: https://app.intigriti.com/programs/universitatsspitalzurich/usz-vdp/detail
- Channel: platform
- Safe harbor: explicit; (Intigriti)
- Recognition: leaderboard
- Reward: discretionary
- Language: EN/DE
- Last checked: 2026-12-07 · Status: verified
- Notes: Intigriti profile/leaderboard credit; Critical validation 2 workdays; €25/€50 discretionary tokens; disclosing even that a report was made is banned without written consent; ⚠️ never touch clinical systems/devices

### Aargau Verkehr AG
- Official: https://www.aargauverkehr.ch/vdp
- Channel: portal
- Safe harbor: explicit
- Recognition: acknowledged contribution if first unique report triggers a change
- Reward: none
- Language: EN/DE
- Last checked: 2026-12-07 · Status: verify-live
- Notes: Regional rail/bus operator (AVA) and subsidiaries, Aargau. Swiss FADP data rules; no phishing, spam, brute force or DoS. Water/operational assets not mentioned. No participant limit stated.

## Passive reporting channels (no testing permission)

### Kanton St. Gallen
- Official: https://www.sg.ch/.well-known/security.txt
- Channel: security.txt
- Safe harbor: none
- Recognition: thanks
- Reward: none
- Language: EN/DE/FR
- Last checked: 2026-12-07 · Status: verified
- Notes: Open to international researchers. appreciation only, explicitly no monetary compensation; official cantonal security.txt (cms.sk@sg.ch), valid to 2027-11-01; passive-findings channel; this security.txt route grants no testing permission and no safe harbor. Separately, the canton runs paid bug-bounty programs for critical applications (e.g. E-Login, VOTING suite via Abraxas) with a legal safe harbor for good-faith participants: https://www.sg.ch/wirtschaft-arbeit/informatik/bugbounty.html

### Kanton Schwyz
- Official: https://www.sz.ch/.well-known/security.txt
- Channel: security.txt
- Safe harbor: none
- Recognition: none
- Reward: none
- Language: EN/DE
- Last checked: 2026-12-07 · Status: verify-live
- Notes: Open to international researchers. no recognition promised; official cantonal security.txt (incidents.afi@sz.ch), expires 2026-12-31; re-check before use; passive-findings channel


