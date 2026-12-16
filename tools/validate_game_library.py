#!/usr/bin/env python3
"""Validate GAME_LIBRARY/catalog.json and emit a normalized JSON index."""

from __future__ import annotations

import json
import sys
from pathlib import Path
from urllib.parse import urlparse

ROOT = Path(__file__).resolve().parents[1]
CATALOG = ROOT / "GAME_LIBRARY" / "catalog.json"
OUTPUT = ROOT / "build" / "game-library-index.json"

CATEGORIES = {
    "engines", "templates", "characters", "environments", "animations",
    "gameplay-systems", "audio", "vfx", "ui", "tools",
}
STATUSES = {"candidate", "review_required", "approved", "rejected"}
REQUIRED = {
    "id", "name", "category", "source_url", "license", "license_url",
    "compatibility", "status",
}


def is_http_url(value: object) -> bool:
    if not isinstance(value, str):
        return False
    parsed = urlparse(value)
    return parsed.scheme in {"http", "https"} and bool(parsed.netloc)


def main() -> int:
    errors: list[str] = []
    try:
        data = json.loads(CATALOG.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        print(f"ERROR: cannot read catalog: {exc}", file=sys.stderr)
        return 1

    if data.get("schema_version") != 1:
        errors.append("schema_version must be 1")
    if data.get("engine_selection") != "open":
        errors.append("engine_selection must remain 'open' until the owner selects an engine")

    resources = data.get("resources")
    if not isinstance(resources, list):
        errors.append("resources must be a JSON array")
        resources = []

    seen_ids: set[str] = set()
    normalized: list[dict] = []
    for index, item in enumerate(resources):
        label = f"resources[{index}]"
        if not isinstance(item, dict):
            errors.append(f"{label} must be an object")
            continue
        missing = sorted(REQUIRED - item.keys())
        if missing:
            errors.append(f"{label} missing fields: {', '.join(missing)}")
            continue
        rid = item["id"]
        if not isinstance(rid, str) or not rid.strip():
            errors.append(f"{label}.id must be a non-empty string")
        elif rid in seen_ids:
            errors.append(f"duplicate resource id: {rid}")
        else:
            seen_ids.add(rid)
        if item["category"] not in CATEGORIES:
            errors.append(f"{label}.category is not a supported category")
        if item["status"] not in STATUSES:
            errors.append(f"{label}.status must be one of {sorted(STATUSES)}")
        if not is_http_url(item["source_url"]):
            errors.append(f"{label}.source_url must be an http(s) URL")
        if not is_http_url(item["license_url"]):
            errors.append(f"{label}.license_url must be an http(s) URL")
        for field in ("name", "license", "compatibility"):
            if not isinstance(item[field], str) or not item[field].strip():
                errors.append(f"{label}.{field} must be a non-empty string")
        if item["status"] == "approved" and item["license"].strip().lower() in {
            "unknown", "tbd", "missing", "unclear"
        }:
            errors.append(f"{label}: approved resources cannot have an unknown license")
        normalized.append(item)

    if errors:
        for error in errors:
            print(f"ERROR: {error}", file=sys.stderr)
        return 1

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    index = {
        "library_name": data.get("library_name", "OVERLORD Game Library"),
        "schema_version": data["schema_version"],
        "engine_selection": data["engine_selection"],
        "resource_count": len(normalized),
        "resources": sorted(normalized, key=lambda resource: (resource["category"], resource["name"].lower())),
    }
    OUTPUT.write_text(json.dumps(index, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"OK: validated {len(normalized)} resource record(s); index written to {OUTPUT.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
