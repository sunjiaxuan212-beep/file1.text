#!/bin/bash

# ====== SCRIPT START ======
# This script assumes you have already cloned:
#   https://github.com/ian-knight-uofa/git-practice-03.git
# Run this script from inside the cloned repository root.

set -e

# Ensure we are on main branch and up to date
git checkout main
git fetch origin
git pull origin main

######################################
# MAIN BRANCH SETUP
######################################
# Expected structure:
# main
# ├── dir1/dir2/foo
# ├── dir3/bar
# ├── bar_copy
# ├── LICENSE
# └── README.md

mkdir -p dir1/dir2
mkdir -p dir3

# Create files
echo "foo content" > dir1/dir2/foo
echo "bar content" > dir3/bar

# Copy bar to bar_copy
cp dir3/bar bar_copy

git add dir1 dir3 bar_copy
git commit -m "Setup main branch structure"

######################################
# BRANCH1 SETUP
######################################
git checkout -b branch1

# Structure:
# ├── dir1/foo
# ├── dir3/bar
# ├── LICENSE
# ├── README.md
# └── newfile1

# Move foo out of dir2 to dir1
mv dir1/dir2/foo dir1/foo
rm -rf dir1/dir2

# Remove bar_copy
rm -f bar_copy

# Add newfile1
echo "newfile1 content" > newfile1

git add dir1/foo newfile1
git rm -r --cached dir1/dir2 || true
git rm -f bar_copy || true
git commit -m "Setup branch1 structure"

######################################
# BRANCH2 SETUP
######################################
git checkout main
git checkout -b branch2

# Structure:
# ├── dir1/dir2/foo_modified
# ├── dir3/newfile2
# ├── LICENSE
# └── README.md

# Modify foo -> foo_modified
mv dir1/dir2/foo dir1/dir2/foo_modified
echo "modified content" > dir1/dir2/foo_modified

# Remove bar_copy
rm -f bar_copy

# Remove dir3/bar and add dir3/newfile2
rm -f dir3/bar
echo "newfile2 content" > dir3/newfile2

git add dir1/dir2/foo_modified dir3/newfile2
git rm -f bar_copy || true
git rm -f dir3/bar || true
git commit -m "Setup branch2 structure"
