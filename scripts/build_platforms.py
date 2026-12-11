#!/usr/bin/env python3
"""Builder for the platform dataset pages (directory/platforms/).

Reads data/platforms/<platform>.json and writes one Markdown page per
platform plus an index. Platform entries are scraped listings, so pages
say so plainly and never present scraped safe-harbor values as verified.
"""
import json
import pathlib

PLATFORM_NAMES = {
    "hackerone": "HackerOne",
    "bugcrowd": "Bugcrowd",
    "intigriti": "Intigriti",
    "yeswehack": "YesWeHack",
    "immunefi": "Immunefi",
    "bugbountych": "Bug Bounty CH (SignalFisher)",
    "gobugfree": "GoBugFree",
    "whitehub": "WhiteHub",
    "bugbase": "Bugbase",
    "redstorm": "RedStorm",
    "secuna": "Secuna",
}


def _reward(e: dict) -> str:
    rmax = e.get("reward_max")
    if not e.get("offers_bounties") or rmax is None:
        return "VDP"
    cur = e.get("reward_currency") or ""
    return f"up to {rmax:,.0f} {cur}".strip()


def build_platforms(root: pathlib.Path) -> int:
    plat_dir = root / "data" / "platforms"
    out_dir = root / "directory" / "platforms"
    if not plat_dir.is_dir():
        return 0
    out_dir.mkdir(parents=True, exist_ok=True)
    total = 0
    index_rows = []
    for pfile in sorted(plat_dir.glob("*.json")):
        platform = pfile.stem
        entries = json.loads(pfile.read_text(encoding="utf-8"))
        entries.sort(key=lambda e: e["name"].lower())
        total += len(entries)
        name = PLATFORM_NAMES.get(platform, platform)
        lines = [
            f"# {name} programs",
            "",
            f"{len(entries)} public programs synced from {name}. Entries are scraped listings, not hand-verified directory records; country is derived from program domains and safe harbor reflects platform fields only.",
            "",
            "| Program | Country | Reward | Safe harbor | Scope targets | State |",
            "|---|---|---|---|---|---|",
        ]
        for e in entries:
            lines.append(
                f"| [{e['name']}]({e['program_url']}) | {e['country_code']} | {_reward(e)} | {e['safe_harbor']} | {len(e['scope_in'])} | {e['submission_state']} |"
            )
        lines.append("")
        (out_dir / f"{platform}.md").write_text("\n".join(lines), encoding="utf-8")
        index_rows.append(f"| [{name}]({platform}.md) | {len(entries)} |")
    index = [
        "# Platform programs",
        "",
        f"{total} public programs hosted on bug bounty and disclosure platforms, synced daily. These are separate from the hand-verified self-hosted directory.",
        "",
        "| Platform | Programs |",
        "|---|---|",
        *index_rows,
        "",
    ]
    (out_dir / "README.md").write_text("\n".join(index), encoding="utf-8")
    print(f"Built platform pages for {total} platform programs.")
    return total
