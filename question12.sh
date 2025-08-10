#!/bin/bash

# ====== SCRIPT START ======
# This script switches back to branch2, restores previously stashed (or uncommitted) changes, and commits them.

# 1. Switch back to branch2
git checkout branch2

# 2. Restore changes if they were stashed in Q11
if git stash list | grep -q .; then
  # Try to pop (apply and remove) the most recent stash; if it fails, fall back to apply
  git stash pop || git stash apply
fi

# 3. Stage and commit the restored/remaining changes
git add -A
git commit -m "Restore and commit previously uncommitted changes on branch2"

echo "Switched to branch2, restored changes, and committed them."
