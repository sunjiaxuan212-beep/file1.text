#!/bin/bash

# ====== CONFIG ======
REPO_URL="https://github.com/ian-knight-uofa/git-practice-01.git"
WORKDIR="git-practice-01"

# ====== SCRIPT START ======
set -e

# 1) Clone the repository
if [ -d "$WORKDIR" ]; then
  echo "Directory $WORKDIR already exists. Using existing directory."
else
  echo "Cloning $REPO_URL ..."
  git clone "$REPO_URL"
fi

cd "$WORKDIR"

# Ensure we are on main and up to date
git checkout main
git fetch origin
git pull origin main

# 2) Merge branch1 with main
echo "Merging branch1 into main ..."
# Fetch branch1 if not present locally
if ! git show-ref --verify --quiet refs/heads/branch1; then
  git fetch origin branch1:branch1
fi

set +e
git merge branch1
merge_status=$?
set -e

if [ $merge_status -ne 0 ]; then
  echo
  echo "======== MERGE CONFLICTS DETECTED ========"
  echo "Unmerged files:"
  git status --porcelain | awk '/^UU|^AA|^DU|^UD|^AU|^UA|^DD/ {print $2}'
  echo
  echo "Open the files above, read the conflict markers <<<<<<<, =======, >>>>>>>"
  echo "and follow the instructions in the files to create the correct merged versions."
  echo
  echo "When finished resolving, run:"
  echo "  git add <each_resolved_file>"
  echo "  git commit -m \"Resolve merge conflicts between branch1 and main\""
  echo
  echo "=========================================="
else
  echo "Merge completed without conflicts."
fi
