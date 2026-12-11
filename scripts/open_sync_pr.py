#!/usr/bin/env python3
"""Open or update the platform-sync PR via the GitHub API (stdlib only)."""
import json
import os
import urllib.request

TOKEN = os.environ["GITHUB_TOKEN"]
REPO = "alfa-reza/vdp-atlas"
BRANCH = "sync/platforms"


def api(method, path, payload=None):
    req = urllib.request.Request(
        f"https://api.github.com/repos/{REPO}{path}",
        method=method,
        data=json.dumps(payload).encode() if payload else None,
        headers={
            "Authorization": f"Bearer {TOKEN}",
            "Accept": "application/vnd.github+json",
        },
    )
    with urllib.request.urlopen(req) as resp:
        return json.loads(resp.read())


def main():
    pulls = api("GET", f"/pulls?head=alfa-reza:{BRANCH}&state=open")
    if pulls:
        print("Sync PR already open:", pulls[0]["html_url"])
        return
    body = (
        "Automated daily sync of platform-hosted programs by CircleCI "
        "running public-vdp-scraper. Data only: data/platforms/*.json. "
        "Platform entries are scraped listings; country is domain-derived "
        "and safe harbor reflects platform fields only."
    )
    pr = api("POST", "/pulls", {
        "title": "chore(data): sync platform programs",
        "head": BRANCH,
        "base": "main",
        "body": body,
        "draft": True,
    })
    print("Opened sync PR:", pr["html_url"])


if __name__ == "__main__":
    main()
