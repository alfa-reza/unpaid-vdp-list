# Platform programs

Programs hosted on bug bounty and disclosure platforms, kept separate from
the self-hosted directory in `data/programs/`.

- One JSON file per platform: `<platform>.json`.
- Schema: `schema/platforms.schema.json`. Validate with
  `python3 scripts/validate_platforms.py data`.
- Data is synced daily by CircleCI running
  [public-vdp-scraper](https://github.com/alfa-reza/public-vdp-scraper);
  the sync opens a pull request for review instead of pushing to main.
- `country_code` is derived passively from program domains
  (`country_basis: domain`) or from the platform region when no scope
  domains are public (`country_basis: platform`). It is an inference,
  not a verification.
- `safe_harbor` is never `explicit` here: entries are scraped from
  platform listings, not verified against official policy pages.
