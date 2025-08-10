#!/bin/bash

# ====== SCRIPT START ======
# This script creates branch2, commits file4, modifies it, and switches to main without committing changes.

# 1. Create and switch to branch2
git checkout -b branch2

# 2. Create file4 and commit it
echo "This is file4" > file4
git add file4
git commit -m "Add file4"

# 3. Modify file4
echo "Modified content in file4" >> file4

# 4. Switch to main branch without committing changes (stash changes first)
git stash
git checkout main
git stash pop  # Optional: restore changes after switching, if needed

echo "Branch 'branch2' created, file4 committed and modified, switched to 'main' without losing changes."
