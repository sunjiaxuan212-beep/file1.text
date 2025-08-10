#!/bin/bash

# ====== SCRIPT START ======
# This script creates branch1, switches to it, creates file3, and commits it.

# 1. Create and switch to branch1
git checkout -b branch1

# 2. Create file3 with some content
echo "This is file3 in branch1" > file3

# 3. Stage file3
git add file3

# 4. Commit file3
git commit -m "Add file3 in branch1"

echo "Branch 'branch1' created, file3 added, and committed successfully."
