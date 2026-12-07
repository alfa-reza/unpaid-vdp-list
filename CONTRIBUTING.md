# Contributing

Contributions are welcome via GitHub Issues or Pull Requests. Because this repository summarizes legal safe-harbor terms and testing permissions, accuracy and primary sources are mandatory.

## What is accepted

- **Official Vulnerability Disclosure Programs (VDPs)** with a live, public policy page or official `security.txt`.
- **Official passive reporting channels** (CSIRT/CERT contacts or institutional `security.txt` without testing permission), clearly labeled as passive channels.
- **Corrections, status updates, and closures** backed by an official URL.
- **Translations** of the directory and guides into your language (following the same structure as `README.md` / `GUIDE.md` and `content/`).

## What is NOT accepted

- **Private or invite-only programs** without a public policy page.
- **Third-party aggregators or directories** without an official source URL from the organization itself.
- **Vendor-inherited `security.txt` files** (for example, default Moodle, Nextcloud, Atlassian, or HackerOne vendor contacts on a local government or university domain). Those belong to the software vendor, not the institution.
- **Unverified legal claims** or safe-harbor claims without a direct quote from the official page.

## Entry template

When adding a new program, use the standard 8-field format (9 fields if a `Restriction` applies) in both English (`content/`) and Indonesian (`content-id/`):

```markdown
### Program Name
- Official: https://example.org/security
- Channel: portal
- Safe harbor: explicit
- Recognition: Hall of Fame
- Reward: none
- Language: EN
- Restriction: (omit this line unless the official page states a participant limit)
- Last checked: YYYY-MM-DD · Status: verified
- Notes: concise scope, SLA, or eligibility notes.
```
