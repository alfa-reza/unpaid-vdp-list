# Traps & safety warnings

Programs and patterns to avoid. Entries removed from the main list as ineligible or unsafe to test appear here as short warnings.

> **Disclaimer:** Legal references below summarize public program pages and legislation for awareness only. They are **not legal advice**. Always verify current local law and program terms before testing.

- **DuckDuckGo**: explicitly no safe harbor; avoid active testing.
- **Singapore GovTech**: observe-and-report only; testing prohibited, no immunity.
- **Mozilla**: web program paused until Q1 2027.
- **Handshakes (Singapore)**: does not authorize testing.
- **HostAfrica / Web4Africa**: on hold since 12 Oct 2026. **RecargaPay**: private. **Banco BMG**: closed. **Konecranes**: no acknowledgment.
- **Montevideo**: policy prohibits vulnerability testing.
- **Strasbourg**: no written safe harbor.
- **OIKN-CSIRT (Indonesia)**: written-permission only; unauthorized testing is treated as a crime.
- **APRA (Australia)**: no testing authorized.
- **VTEX**: no active pentest permission (passive findings only).
- **XtraCRM / Farm Acre**: no intrusive-testing authorization and no safe-harbor terms yet.
- **HuntersPay**: selection-only. **Forms2You**: staging environment.
- **Turkey (USOM, municipalities)**: 2025 cyber law carries 8–12 years imprisonment for unauthorized access; TESKİ/SASKİ are vendor Nextcloud instances, not programs.
- **University of Ghana / UWI**: incident channels with legal sensitivity; passive findings only.
- **fisheries.go.ug**: spam trap. **UdelarHITS**: not an official program.

- **Yogosha CoTer/CSNC/ANSSI mutualised bug bounty (France)**: closed/invite-only. Phase 3 (2025) covers only existing Yogosha client collectivités, has no public registration, and its safe harbor does not cover uninvited researchers. Do not test collectivité apps (Publik, ENT, etc.).
- **France**: Article 323-1 Code pénal criminalizes fraudulent access/presence in a data system; Article L.2321-4 protects only good-faith reporting to ANSSI, not active testing. Without a written authorization clause (AP-HP-style template), French targets are passive-findings only.
- **security.txt is not authorization** (RFC 9116 states this explicitly). In France, 25 of 38 collectivité security.txt files pointed to the same web-provider domain (vendor templates, not institution-owned channels).
- **Vendor-inherited security.txt files** (Moodle/Nextcloud/HackerOne/Atlassian defaults) are software artifacts, not institution VDPs. Common across Greek, Serbian, Latvian, and Irish government sites; credit for vendor bugs goes to the vendor, never treat them as local programs.
- **Balkans & Eastern Europe**: no country in this group has an ethical-hacking safe-harbor law or a local-government VDP with a non-prosecution clause; all are Budapest Convention parties criminalizing unauthorized access. Active testing anywhere in the region requires prior written permission.
- **Luxembourg precedent (CVE-2025-43928)**: a researcher who responsibly disclosed a law-enforcement system flaw was criminally investigated in Luxembourg (investigation later closed). Without a written safe harbor, active testing in Luxembourg carries real legal risk; keep to passive findings only.
- **San Marino**: no national response team and criminalizes unauthorized access to protected systems (Art. 182-bis). Do not actively test anything in San Marino; public credit without an official channel is near zero.
- **CHU de la Guadeloupe**: suffered a major ransomware-scale attack on 21 Nov 2026 (systems down, plan blanc, back to paper). Do not test anything related to it during the crisis; report accidental passive exposures minimally via CERT Santé/CSIRT-ATLANTIC and stop.
- **Greece (Dec 2026)**: active attacks on ministries and gov.gr are under investigation with the intelligence service involved. Do not run active testing against `.gov.gr` assets without explicit written permission.
- **cybersecuritystbarts.com**: private resource hub (G5 Cyber Security, US) that explicitly states it is not a government site and does not accept crime reports. Never send vulnerability reports there; Saint-Barthélemy's official route is CSIRT-ATLANTIC/CERT-FR only.
- **".gouv.fr covered by YesWeHack" claims**: third-party directory claims that all `.gouv.fr` sites are covered by YesWeHack are unverified on official pages and are not a safe harbor. DINUM's YesWeHack bounty covers named national services (FranceConnect, Tchap), not collectivité domains.
- **Ville de Luxembourg & monaco.com**: Ville de Luxembourg's "Politique de signalement" is a whistleblowing policy (legal/ethical violations), not a technical VDP; `monaco.com` is a private company, not the Principality of Monaco. Neither is a vulnerability-reporting route.
- **UK NCSC-baseline policies**: state they do not authorize unlawful acts, and the Computer Misuse Act 1990 still applies. Without an explicit safe-harbor clause (rare: ACE Learning partial, NHS Scotland), keep UK testing passive with minimal PoCs.
- **HSE (Ireland)**: no VDP and a documented poor disclosure history (a COVID vaccination-portal bug reported Dec 2021 surfaced publicly two years later after coordination stalled). Do not actively test HSE systems; route significant passive findings via NCSC IE.
- **Expired security.txt files** are not live permission: Mogila (expired 2025-12-31, policy 404), Açores (expired 2025-11-27), London Councils (expired 2025-07-02). Confirm the contact is monitored with a short opening email before sending any detail.
- **CARIC (Macau)**: closed channel for mandatory reporting by critical-infrastructure operators only (fines up to MOP 5,000,000 under Cybersecurity Law 13/2019). International researchers must not report there; Macau findings go to MOCERT or the system owner, passive only.
- **TWNCERT / NCCST (Taiwan)**: internal government CERT for agencies and critical infrastructure, not a public VDP. Government-site findings belong to HITCON ZeroDay (listed in Taiwan).
- **CERT-TM (Turkmenistan)**: exists institutionally but publishes no researcher channel, safe harbor, or program; closed ecosystem with high unmapped legal risk. Do not target.
- **Tajikistan**: no public CERT, VDP, or government security.txt found. Do not test `.tj` systems without direct written permission from the system owner.
- **Afghanistan**: no registered national CERT; the only indexed government security.txt uses the placeholder `security@example.com` (unusable); the Al-Khandaq `.af` disclosure channel is record-only. Do not test Afghan assets without legal advice and clear written authorization.
- **CSI3 Forensic Police (Thailand)**: security.txt (`saraban_csi03.pfs@police.go.th`, aggregator-sourced) on a sensitive law-enforcement target. Passive at most; consider avoiding entirely.
- **Vendor security.txt is not a local program**: most government security.txt files found in Kyrgyzstan, Cambodia, Laos, Myanmar, Thailand, the Philippines, and Nepal municipalities are Moodle/Nextcloud/Gitea vendor files (e.g., CEIR Myanmar's vendor contact). Credit goes to the software vendor, not the local agency.
- **Qarabug `*.gov.az` outside an active period**: the 2025 testing period has ended; testing Azerbaijani government domains outside a live program period is unprotected.
- **Company safe harbor binds only the company**: outside a program's written scope, illegal-access law still applies (Uzbekistan Criminal Code Art. 278, Pakistan PECA, Bangladesh DSA/CSA, Malaysia Computer Crimes Act 1997, Vietnam Cybersecurity Law, Thailand Computer Crime Act).
- **U Mobile & UOB Thailand rights assignment**: both are formal VDPs but offer no safe harbor or recognition and take assignment of report rights (U Mobile bans disclosing that you reported). Public credit value is near zero; passive findings only.
- **Birinchi Shop real orders**: never place real orders while testing; the call center phones real people for every order.
- **PaCSON / PacCERT / PacNOG**: none is a vulnerability-disclosure channel (intergovernmental operational network, historical initiative, operator community). Do not send vulnerability reports there. Kiribati, Palau, FSM, Marshall Islands, Nauru, and Tuvalu have no public CERT or VDP.
- **Chapa (Ethiopia)**: since 10 Apr 2024 accepts submissions from local testers only; closed to international researchers. Do not test.
- **Uganda Change Agents Association & Directorate of Fisheries Uganda**: near-identical "Bug Bounty" template text across unrelated organizations ($1–$100, Wall of Fame); likely template/SEO insertion, not credible programs. Verify page ownership live before any report.
- **WanGov (Sierra Leone)**: complete security.txt, but policy unreadable (404 via text fetch); the Cybersecurity and Crime Act 2021 criminalizes unauthorized access. No active testing until safe harbor is verified live.
- **MTN Group**: automated scanning software is banned; manual testing only, and re-read the live HackerOne policy first.
- **OTIT (Libya)**: only formal VDP found in Libya, but conflict context applies. Get written authorization by email first, use minimal PoC, and never touch third-party data.
- **Uganda Civil Aviation Authority (`caa.go.ug`)**: security.txt points to a vendor Gmail (`cybitinc@gmail.com`) on critical aviation infrastructure. Never test actively; route passive findings via UG-CERT.
- **GamSwitch (Gambia)**: terms prohibit unauthorized access on critical payment infrastructure; passive findings via gmCSIRT only.
- **Ecobank (HQ Lomé)**: customer-fraud channel only, no researcher VDP; a bank without safe harbor is not a safe target.
- **CinetPay (Côte d'Ivoire)**: no public VDP; suffered a Sep 2025 attack and is in litigation. Avoid.
- **Sudan (all targets)**: active armed conflict and 2007/2018 cybercrime laws (unauthorized access up to 2 years, network disruption up to 10 years) with extraterritorial reach; government security.txt contacts are personal Gmail addresses. No active testing anywhere; incidental passive findings via Sudan-CERT at most. (The SCA form asks for ID name and phone and covers SCA systems only.)
- **Tunisia (all targets)**: Decree-Law 2022-54 criminalizes unauthorized access/presence; test only inside a written safe harbor.
- **221 / Orvene Labs (Senegal)**: payment gateway with no explicit safe-harbor clause; use researcher test mode or passive findings only.
- **RDC Pass (DR Congo)**: the formerly listed security.txt URL returns the application homepage (no official security.txt or reporting channel exists); passport/identity system. Never test actively.
- **Vendor security.txt (Nextcloud/HackerOne, Moodle, Total.js, Humnce, Frappe, IBM)**: widespread on African government/university domains; findings belong to the software vendor, not the local institution. Do not count as country programs.
- **False positives**: `vdp.sekolah.mu` is Indonesian edtech using the `.mu` ccTLD (not Mauritius); `paynow.gg` is a global gaming platform (not Paynow Zimbabwe); ESCOM tip-offs are fraud whistleblowing, not vulnerability disclosure.
- **Semera University (Ethiopia)**: community reports indicate it stayed silent on responsible reports (contrast Addis Ababa University's appreciation letter).
- **M-Pesa Africa**: report publication is prohibited, so even a paid finding yields little public credit.
- **Qadaya Misr (Egypt)**: permission-first prohibition, not a VDP (`https://www.qadayamisr.com/information-security-policy/`). The policy explicitly bans pentesting, scanning, and exploitation without prior written authorization; legal/client data is highly sensitive. Passive minimal findings only.
- **Iran (Makanet, Divar, CERT MAHER / `.gov.ir`)**: Computer Crimes Law 2009, US/EU sanctions blocking Toman payouts, and espionage-suspicion risk for foreign researchers (`https://makanet.ir/bug-bounty/`, `https://divar.ir/bugbounty`). Do not active-test Iranian systems.
- **Yemen (active testing)**: no VDP and no FIRST-listed national team; Yemen-CERT is a nonprofit education/advisory outfit without safe harbor or SLA; armed conflict with fragmented authority. Passive only; never actively test.
- **Libya (active testing & false leads)**: Law 5/2022 (up to 15 years, site blocking without court order), fragmented enforcement, no verified primary CERT contact. Adala CRATC's security.txt is a Moodle vendor channel; IMG.LY is a German company (`.ly` != Libya); LIBUX is not a verified public VDP.
- **Northern Cyprus (TRNC)**: de facto entity recognized only by Türkiye; no VDP/security.txt program found for municipalities (Lefkoşa, Girne, Mağusa, Güzelyurt, İskele, Lefke), EMU, Near East University, or Ercan airport operator; CSIRT-CY serves the Republic of Cyprus only.
- **Maharate (`maharate.justice.gov.ma`, Morocco)**: vendor trap. `security.txt` points to `bugbounty@docebo.com` (Docebo LMS), same pattern as Takwine DGCT; credit flows to the vendor, not the Moroccan Ministry of Justice, with no institutional safe harbor.
- **Vendor security.txt clusters (Egypt, Jordan, Lebanon, Palestine, Oman, Iraq, Sudan)**: Moodle (`maharatech/gothi/ncjs-moj .gov.eg`, `teachers.gov.jo`, `demoexam.spac.gov.jo`, `vte4all.vte.gov.lb`, `afstc.rafo.gov.om`, `ftc.mof.gov.iq`) and Nextcloud (`dcloud.gov.ps`, `drive.economy.gov.om`, etc.) route to software vendors, not the local agencies.
- **Lebanon & Palestine**: neither has a FIRST-listed national response team; municipalities and universities show no standalone VDP/security.txt; unauthorized access is criminalized (Lebanon Law 81/2018; Palestine Electronic Crimes Law 2018) with fragmented enforcement. Passive findings only.
- **MOC Iraq without permission**: the MOC channel is authorization-gated; any scanning, AI/agent probing, fuzzing, or pentesting before written approval is logged, blocked, and may be reported under Iraqi law. Always send the permission email first.
- **JCE (Dominican Republic)**: hostile stance toward external audits (10 Nov 2026, reserving legal action over the cédula audit); do not test actively, route passive `*.gob.do` findings via CNCS only.
- **Cuba**: illegal testing/scanning is categorized as an incident; high risk for foreign testers. Skip active testing entirely.
- **Puerto Rico**: US CFAA applies; no public VDP; Evertec and CRIM are sensitive post-incident targets. Do not test actively.
- **Desjardins (Canada)**: anti-safe-harbor; official channel warns an investigation may be considered a crime and that the law overrides program terms. Passive findings only, never test actively.
- **Georgia SOG VDP (USA)**: invitation-only membership plus mandatory MOU registration; closed to independent international researchers. Passive findings go to CISA CVD instead.
- **AFAP Itaú (Uruguay)**: conditional safe harbor exists, but publication of findings is prohibited without express Itaú approval, so public credit is limited unless publication is negotiated first.
- **Barbados government security.txt files**: all four state `"Permission: none"`; that is a contact route, not testing permission. Passive findings only.
- **Guatemala**: Decreto 26-2026 protects authorized pentesting/research only when legality, object, and scope are defined beforehand in a written contract or convenio; independent good-faith testing without a program is unprotected (CRIC-GT expected ~2028).
- **Vendor security.txt files (Moodle/Nextcloud/Snipe-IT/PostHog on government sites)**: these route to the software vendor, not the institution; credit belongs to the vendor program, do not count them as local VDPs.
- **TotalEnergies (France)**: policy explicitly prohibits active vulnerability hunting; incidental findings only via its VDP portal. Do not active-test.
- **Cricket Australia (Australia)**: 38-name acknowledgement register, but the program explicitly does not authorize hacking/pentesting and gives no no-legal-action promise. Incidental findings only, or written permission first.
- **Bajaj Life Insurance (India)**: public "Security Heros" list, but no safe harbor, legal threats for non-compliance, exploit actions banned, perpetual confidentiality, and evidence destruction may be demanded. No active testing without written permission.
- **DFI Nusantara (Indonesia)**: policy explicitly bans taking any action to exploit, test, or use a suspected vulnerability. Passive-findings reporting channel, not a testing authorization.
- **BukuWarung (Indonesia)**: no safe harbor; public disclosure threatened with legal action plus permanent disqualification; all PoC artifacts must be destroyed after closure; Low needs 3 vulns; "reward" mentioned without any amount/schedule. Passive findings only unless safe harbor is confirmed in writing.
- **Decentro (India)**: Hall of Fame listed, but program page stale since 24 Nov 2023, 15 core subdomains (auth/dashboard/partner) out of scope, no explicit safe harbor, legal-recourse warning. Do not active-test.
- **ShopUp (Bangladesh)**: `PUBLIC NONDISCLOSURE` mode, legal-penalty warning for unauthorized publication, no explicit safe harbor. Never publish without written permission; confirm safe harbor in writing before any active testing.
- **Bugcrowd "Hack Me!"**: unmonitored demo/trap program ("It's a trap!"); reports earn no credit. Real Bugcrowd platform vulns go to Bugcrowd's actual bounty program.
- **Charles University Prague (Czechia)**: serious Nov 2026 SIS incident (compromised web app, personal data downloaded, criminal report filed, ~55,000 password resets). Do not active-test; passive or permission-first only until the investigation closes.
- **UWI (Caribbean)**: Dec 2026 unauthorized-website-replication incident context; the webmaster channel is for fake-site/phishing reports, not a vuln VDP. Stay passive; do not active-test during incident response.
- **NUS & SMU (Singapore)**: bug bounties restricted to own staff/students (InterUni challenge; NUS 2026 via YesWeHack up to S$3,000). Non-members are ineligible and unprotected. Do not test.
- **Sorona (third-party payer)**: claims to pay for Ghost/Zulip/Rocket.Chat findings ($100–$1,500+), but its safe harbor binds only Sorona, not the upstream vendors. Vendor channels decide CVE/HoF credit; verify Sorona payout and eligibility independently before relying on it.

**Restricted to local or specific groups (not open to most international researchers):**
- **NUS (Singapore)**: bounty limited to NUS staff and students.
- **Gmina Władysławowo / CERT Polska (Poland)**: requires PESEL, Polish tax residency, and a Polish bank account.
- **SKKU & KISA (Korea)**: SKKU students/staff or Korean citizens only.
- **Ghent University via YesWeHack**: selected/invited groups (the public route stays unpaid and usable).
- **NADRA (Pakistan)**: selected partner-university teams only.
- **VUB Bug Hunt (Belgium)**: students only. **KU Leuven Online Enrollment**: login-only, paid.
- **Kemendikdasmen Bug Bounty (Indonesia)**: only active students, teachers, or lecturers in DAPODIK/PDDIKTI.
- **NVDP Bangladesh (BCSI)**: invite-only, likely paid, international eligibility doubtful.

Big-company additions (7 Dec 2026):

- **Tokopedia Bug Bounty (CLOSED)**: CLOSED to new reports; only pending valid reports are handled by email; contact security@bytedance.com.
- **Sea / Shopee (private program)**: Sea business units: Garena, Shopee, Monee; researchers without an invite can report via security@sea.com.
- **Orange France (YesWeHack)**: the Orange France bug bounty is a private, invite-based program; there is no public self-signup. The public route is the Orange Cyberdefense VDP (listed in global.md).
