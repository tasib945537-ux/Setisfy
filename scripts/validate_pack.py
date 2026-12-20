#!/usr/bin/env python3
"""Static source checks for SATISFY Bedrock add-ons. Not an in-game test."""
from __future__ import annotations
import json, re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
errors = []
checked = 0

def load(path):
    global checked
    try:
        value = json.loads(path.read_text(encoding="utf-8"))
        checked += 1
        return value
    except Exception as exc:
        errors.append(f"{path.relative_to(ROOT)}: invalid JSON: {exc}")
        return None

for folder in ("behavior_pack", "resource_pack"):
    root = ROOT / folder
    manifest = load(root / "manifest.json")
    if isinstance(manifest, dict):
        if manifest.get("format_version") != 2:
            errors.append(f"{folder}/manifest.json: expected format_version 2")
        for module in manifest.get("modules", []):
            if module.get("type") == "script":
                entry = root / module.get("entry", "")
                if not entry.is_file():
                    errors.append(f"{folder}/manifest.json: missing script entry {entry}")
    for path in root.rglob("*.json"):
        if path == root / "manifest.json":
            continue
        data = load(path)
        if data is None:
            continue
        if folder == "resource_pack" and path.parent.name == "entity":
            raw = json.dumps(data)
            for texture in re.findall(r'"textures/([A-Za-z0-9_./-]+)"', raw):
                target = root / "textures" / (texture + ".png")
                if not target.is_file():
                    errors.append(f"{path.relative_to(ROOT)}: missing texture {target.relative_to(ROOT)}")

functions = ROOT / "behavior_pack" / "functions"
for path in functions.rglob("*.mcfunction"):
    for line_no, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        match = re.match(r"\s*function\s+([A-Za-z0-9_./:-]+)", line)
        if match:
            target = match.group(1).replace(":", "/")
            if not (functions / (target + ".mcfunction")).is_file():
                errors.append(f"{path.relative_to(ROOT)}:{line_no}: missing function {target}")

print(f"Static validation: {checked} JSON files parsed.")
if errors:
    print(f"Found {len(errors)} issue(s):")
    for item in errors:
        print(" - " + item)
    sys.exit(1)
print("No JSON syntax, script-entry, entity-texture, or local function-call issues found.")
print("Bedrock runtime, gameplay and mobile performance still require in-game tests.")
