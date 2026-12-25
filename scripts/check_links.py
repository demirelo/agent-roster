#!/usr/bin/env python3
"""Fail if a relative Markdown link in the repo points at a file that does not exist."""
import os
import re
import subprocess
import sys

broken = 0
files = subprocess.check_output(["git", "ls-files", "*.md"], text=True).split()
for path in files:
    with open(path, encoding="utf-8") as f:
        text = f.read()
    for m in re.finditer(r"\]\(([^)#\s]+)(?:#[^)]*)?\)", text):
        target = m.group(1)
        if re.match(r"[a-z][a-z0-9+.-]*:", target):
            continue
        if not os.path.exists(os.path.normpath(os.path.join(os.path.dirname(path), target))):
            print(f"{path}: broken link {target}")
            broken += 1
print(f"{len(files)} Markdown files checked, {broken} broken links")
sys.exit(1 if broken else 0)
