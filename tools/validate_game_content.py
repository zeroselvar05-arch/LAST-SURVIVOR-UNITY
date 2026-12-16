#!/usr/bin/env python3
"""Validate the engine-neutral first-region content pack."""

from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "GAME_CONTENT" / "verdant_reach.json"


def fail(errors: list[str], message: str) -> None:
    errors.append(message)


def main() -> int:
    errors: list[str] = []
    try:
        data = json.loads(SOURCE.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        print(f"ERROR: cannot read content pack: {exc}", file=sys.stderr)
        return 1

    if data.get("schema_version") != 1:
        fail(errors, "schema_version must be 1")
    if data.get("content_status") != "proposed":
        fail(errors, "content_status must remain 'proposed' until content is approved")
    if data.get("design_scope") != "offline-first, non-combat exploration and environmental discovery":
        fail(errors, "design_scope must preserve the offline-first exploration scope")

    region = data.get("region", {})
    landmarks = region.get("landmarks", [])
    landmark_ids = {item.get("id") for item in landmarks if isinstance(item, dict)}
    band_ids = {item.get("id") for item in region.get("navigation_bands", []) if isinstance(item, dict)}
    if len(landmark_ids) != len(landmarks):
        fail(errors, "landmark IDs must be present and unique")
    if len(band_ids) != len(region.get("navigation_bands", [])):
        fail(errors, "navigation band IDs must be present and unique")

    for landmark in landmarks:
        if landmark.get("band") not in band_ids:
            fail(errors, f"landmark {landmark.get('id')} references an unknown navigation band")

    for route in region.get("routes", []):
        if route.get("from") not in landmark_ids or route.get("to") not in landmark_ids:
            fail(errors, f"route references an unknown landmark: {route}")

    character_ids = [item.get("id") for item in data.get("characters", [])]
    if len(set(character_ids)) != len(character_ids) or None in character_ids:
        fail(errors, "character IDs must be present and unique")

    ability_ids = [item.get("utility_ability", {}).get("id") for item in data.get("characters", [])]
    if len(set(ability_ids)) != len(ability_ids) or None in ability_ids:
        fail(errors, "utility ability IDs must be present and unique")
    for character in data.get("characters", []):
        ability = character.get("utility_ability", {})
        for field in ("id", "name", "purpose", "feedback"):
            if not isinstance(ability.get(field), str) or not ability[field].strip():
                fail(errors, f"character {character.get('id')} has missing utility_ability.{field}")

    npc_ids = [item.get("id") for item in data.get("npcs", [])]
    if len(set(npc_ids)) != len(npc_ids) or None in npc_ids:
        fail(errors, "NPC IDs must be present and unique")
    for npc in data.get("npcs", []):
        if npc.get("location") not in landmark_ids:
            fail(errors, f"NPC {npc.get('id')} references an unknown landmark")

    quests = data.get("quests", [])
    quest_ids = [item.get("id") for item in quests]
    if len(set(quest_ids)) != len(quest_ids) or None in quest_ids:
        fail(errors, "quest IDs must be present and unique")
    quest_id_set = set(quest_ids)
    rewards = data.get("rewards", [])
    reward_ids = [item.get("id") for item in rewards]
    if len(set(reward_ids)) != len(reward_ids) or None in reward_ids:
        fail(errors, "reward IDs must be present and unique")
    reward_id_set = set(reward_ids)

    step_ids: list[str] = []
    for quest in quests:
        for prerequisite in quest.get("prerequisites", []):
            if prerequisite not in quest_id_set:
                fail(errors, f"quest {quest.get('id')} has unknown prerequisite {prerequisite}")
        steps = quest.get("steps", [])
        if not steps:
            fail(errors, f"quest {quest.get('id')} must contain at least one step")
        for step in steps:
            step_ids.append(step.get("id"))
            if not step.get("objective"):
                fail(errors, f"quest {quest.get('id')} has a step without an objective")
        for reward in quest.get("completion_rewards", []):
            if reward not in reward_id_set:
                fail(errors, f"quest {quest.get('id')} references unknown reward {reward}")
    if len(set(step_ids)) != len(step_ids) or None in step_ids:
        fail(errors, "quest step IDs must be present and globally unique")

    if errors:
        for error in errors:
            print(f"ERROR: {error}", file=sys.stderr)
        return 1

    print(
        "OK: validated "
        f"{len(landmarks)} landmarks, {len(character_ids)} characters, "
        f"{len(npc_ids)} NPCs, {len(quest_ids)} quests, and {len(reward_ids)} rewards."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
