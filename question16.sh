#!/bin/bash

# ====== SCRIPT START ======
# This script assumes you have ALREADY cloned:
#   https://github.com/ian-knight-uofa/git-practice-02.git
# Run this script from inside the cloned repository root.
# It will:
#   1) merge branch3 into branch2
#   2) help you resolve conflicts if any
#   3) delete branch3 after a successful merge

set -e

# Make sure we have the latest refs
git fetch origin

# Ensure branch2 exists locally and check it out
if ! git show-ref --verify --quiet refs/heads/branch2; then
  git fetch origin branch2:branch2
fi
git checkout branch2

# Ensure branch3 exists locally (fetch if needed)
if ! git show-ref --verify --quiet refs/heads/branch3; then
  git fetch origin branch3:branch3
fi

echo "Merging branch3 into branch2 ..."
set +e
git merge branch3
merge_status=$?
set -e

if [ $merge_status -ne 0 ]; then
  echo
  echo "======== MERGE CONFLICTS DETECTED ========"
  echo "Unmerged files:"
  git status --porcelain | awk '/^UU|^AA|^DU|^UD|^AU|^UA|^DD/ {print $2}'
  echo
  echo "Open each file above, resolve the conflict markers (<<<<<<< ======= >>>>>>>),"
  echo "then run the following to complete the merge:"
  echo "  git add <resolved_file1> <resolved_file2> ..."
  echo '  git commit -m "Resolve conflicts: merge branch3 into branch2"'
  echo "=========================================="
  exit 1
else
  echo "Merge completed without conflicts."
fi

# Delete branch3 locally (safe delete; if it errors, advise using -D)
set +e
git branch -d branch3
delete_status=$?
set -e

if [ $delete_status -ne 0 ]; then
  echo "Could not delete branch3 with -d (maybe not fully merged). If you intend to force:"
  echo "  git branch -D branch3"
fi

echo "Done: branch3 merged into branch2 and branch3 deleted (if safe)."
