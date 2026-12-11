#!/usr/bin/env python3
"""Validator for the platform dataset (data/platforms/*.json).

Platform entries are scraped, not hand-verified, so the rules differ from
the self-hosted directory: safe_harbor is never "explicit", country is a
domain-derived inference, and scope assets are free-form target/type pairs.
"""
import json
import pathlib
import re
import sys

PLATFORMS = {
    "hackerone", "bugcrowd", "intigriti", "yeswehack", "immunefi",
    "bugbountych", "gobugfree", "whitehub", "bugbase", "redstorm", "secuna",
}
SAFE_HARBOR = {"stated", "partial", "unknown"}
COUNTRY_BASIS = {"domain", "platform"}
SUBMISSION_STATE = {"open", "paused", "closed", "invite_only"}
REQUIRED = [
    "id", "platform", "name", "program_url", "website", "country_code",
    "country_basis", "offers_bounties", "reward_min", "reward_max",
    "reward_currency", "safe_harbor", "scope_in", "scope_out",
    "submission_state", "managed", "last_synced",
]
URL_RE = re.compile(r"^https?://[^\s]+$")
DATE_RE = re.compile(r"^\d{4}-\d{2}-\d{2}$")
ID_RE = re.compile(r"^[a-z0-9-]+$")
CC_RE = re.compile(r"^([A-Z]{2}|GLOBAL)$")


def validate_platforms(data_dir: pathlib.Path) -> list[str]:
    errors: list[str] = []
    plat_dir = data_dir / "platforms"
    if not plat_dir.is_dir():
        return errors
    seen_ids: dict[str, str] = {}
    for pfile in sorted(plat_dir.glob("*.json")):
        platform = pfile.stem
        if platform not in PLATFORMS:
            errors.append(f"{pfile.name}: unknown platform file")
            continue
        try:
            entries = json.loads(pfile.read_text(encoding="utf-8"))
        except json.JSONDecodeError as e:
            errors.append(f"{pfile.name}: invalid JSON: {e}")
            continue
        if not isinstance(entries, list):
            errors.append(f"{pfile.name}: top level must be a list")
            continue
        for i, e in enumerate(entries):
            where = f"{pfile.name}[{i}]"
            if not isinstance(e, dict):
                errors.append(f"{where}: entry must be an object")
                continue
            for key in REQUIRED:
                if key not in e:
                    errors.append(f"{where}: missing {key}")
            eid = e.get("id", "")
            if not isinstance(eid, str) or not ID_RE.match(eid):
                errors.append(f"{where}: bad id {eid!r}")
            elif eid in seen_ids:
                errors.append(f"{where}: duplicate id {eid} (also {seen_ids[eid]})")
            else:
                seen_ids[eid] = where
            if e.get("platform") != platform:
                errors.append(f"{where}: platform {e.get('platform')!r} != file {platform!r}")
            if not isinstance(e.get("name"), str) or not e["name"].strip():
                errors.append(f"{where}: empty name")
            if not URL_RE.match(str(e.get("program_url", ""))):
                errors.append(f"{where}: bad program_url")
            web = e.get("website")
            if web is not None and not URL_RE.match(str(web)):
                errors.append(f"{where}: bad website")
            if not CC_RE.match(str(e.get("country_code", ""))):
                errors.append(f"{where}: bad country_code")
            if e.get("country_basis") not in COUNTRY_BASIS:
                errors.append(f"{where}: bad country_basis")
            if e.get("safe_harbor") not in SAFE_HARBOR:
                errors.append(f"{where}: bad safe_harbor (explicit is not allowed for scraped entries)")
            if e.get("submission_state") not in SUBMISSION_STATE:
                errors.append(f"{where}: bad submission_state")
            if not DATE_RE.match(str(e.get("last_synced", ""))):
                errors.append(f"{where}: bad last_synced")
            for field in ("offers_bounties", "managed"):
                if not isinstance(e.get(field), bool):
                    errors.append(f"{where}: {field} must be boolean")
            for field in ("reward_min", "reward_max"):
                v = e.get(field)
                if v is not None and not isinstance(v, (int, float)):
                    errors.append(f"{where}: {field} must be number or null")
            rmin, rmax = e.get("reward_min"), e.get("reward_max")
            if isinstance(rmin, (int, float)) and isinstance(rmax, (int, float)) and rmin > rmax:
                errors.append(f"{where}: reward_min > reward_max")
            for field in ("scope_in", "scope_out"):
                assets = e.get(field)
                if not isinstance(assets, list):
                    errors.append(f"{where}: {field} must be a list")
                    continue
                for j, a in enumerate(assets):
                    if not isinstance(a, dict) or not a.get("target") or not a.get("type"):
                        errors.append(f"{where}.{field}[{j}]: asset needs target and type")
    return errors


def main() -> int:
    data_dir = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path("data")
    errors = validate_platforms(data_dir)
    if errors:
        print(f"platform validation failed: {len(errors)} error(s)")
        for e in errors[:50]:
            print(" -", e)
        return 1
    total = 0
    plat_dir = data_dir / "platforms"
    if plat_dir.is_dir():
        for pfile in sorted(plat_dir.glob("*.json")):
            total += len(json.loads(pfile.read_text(encoding="utf-8")))
    print(f"platform validation OK: {total} platform programs")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
