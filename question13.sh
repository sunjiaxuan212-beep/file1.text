#!/bin/bash

# ====== SCRIPT START ======
# This script creates a new branch, removes all .sh files, creates file13.txt, commits, and pushes.

# 1. Create and switch to a new branch for Question 13
git checkout -b question13_branch

# 2. Remove all .sh files in this branch
rm -f *.sh
git add -u

# 3. Create file13.txt
echo "This is file13.txt for Question 13" > file13.txt

# 4. Stage and commit file13.txt (along with the .sh removals)
git add file13.txt
git commit -m "Remove .sh files and add file13.txt"

# 5. Push the new branch to GitHub
git push -u origin question13_branch

echo "Branch 'question13_branch' created, .sh files removed, file13.txt added and pushed to GitHub."
