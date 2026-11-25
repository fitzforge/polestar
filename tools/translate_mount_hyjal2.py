#!/usr/bin/env python3
"""Apply remaining German translations to mount-hyjal.deDE .lua.

The 155 translations from the earlier run are already applied. This run fixes the
72 remaining keys. Keys in the .lua file use a literal backslash-n for line
breaks; the translation dict was loaded with real newlines, so we normalize
before matching (both sides become real newlines), then re-emit the value with
literal backslash-n so the Lua file's escaping is preserved.
"""
import re
from pathlib import Path

PATH = Path(
    "/home/tobber/src/polestar/guides/locales/deDE/forever/50-60/mount-hyjal.lua"
)

# Load the translation dict from the existing script (no main()).
gm = {}
exec(open("/home/tobber/src/polestar/tools/translate_mount_hyjal.py").read().split("def main")[0], gm)
TRANSLATION = gm["TRANSLATION"]

# Normalization: the .lua file stores line breaks as the two characters
# backslash+n. Our dict keys already contain real newlines. Normalize both.
def to_real(s):
    return s.replace("\\n", "\n")

def to_lua(s):
    return s.replace("\n", "\\n")

# Build a lookup from normalized key -> translation.
T_NORM = {to_real(k): v for k, v in TRANSLATION.items()}

path = PATH
text = path.read_text(encoding="utf-8")

# Match every ["KEY"] = ""   (value empty).
pattern = re.compile(r'\["((?:[^"\\]|\\.)*)"\]\s*=\s*""')

applied = 0
def repl(m):
    global applied
    raw_key = m.group(1)
    key = to_real(raw_key)          # make it real newlines
    if key in T_NORM:
        val = T_NORM[key]
        val = to_lua(val)           # re-emit with literal backslash-n for Lua
        # re-escape backslashes and double quotes for the Lua literal
        val = val.replace("\\", "\\\\").replace('"', '\\"')
        applied += 1
        return f'[ "{raw_key}" ] = "{val}",'
    return m.group(0)

new_text = pattern.sub(repl, text)

# Verify: nothing was applied twice; count now-empty vs previously-empty.
remaining = len(re.findall(r'\["((?:[^"\\]|\\.)*)"\]\s*=\s*""', new_text))
print(f"remaining empty keys after this run: {remaining}")
print(f"applied this run: {applied}")

path.write_text(new_text, encoding="utf-8")
print("written:", path)
