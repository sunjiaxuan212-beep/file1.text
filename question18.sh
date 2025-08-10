#!/bin/bash

# ====== SCRIPT START ======
# This script assumes you have already cloned:
#   https://github.com/ian-knight-uofa/git-practice-04.git
# Run this script from inside the cloned repository root.

set -e

# Fetch all branches from remote
git fetch --all

# List all branches (local + remote, unique names)
echo "Listing all branches:"
git branch -a

# Ensure we are on main
git checkout main
git pull origin main

############################################
# Merge all branches starting with "ready"
############################################
for branch in $(git branch -r | grep "origin/ready" | sed 's#origin/##'); do
    echo "Merging branch $branch into main ..."
    # Create local branch if not exists
    if ! git show-ref --verify --quiet refs/heads/$branch; then
        git checkout -b $branch origin/$branch
    fi
    git checkout main
    set +e
    git merge $branch
    merge_status=$?
    set -e

    if [ $merge_status -ne 0 ]; then
        echo "Merge conflict detected in $branch. Please resolve manually:"
        git status --porcelain | awk '/^UU/ {print $2}'
        echo "After resolving conflicts, run:"
        echo "  git add <resolved_files>"
        echo "  git commit -m \"Merge $branch into main\""
    else
        echo "Merge completed for $branch."
    fi

    # Delete branch if merge was successful
    if git branch --merged main | grep -q "$branch"; then
        git branch -d $branch || true
        git push origin --delete $branch || true
    fi
done

############################################
# Update all branches starting with "update"
############################################
for branch in $(git branch -r | grep "origin/update" | sed 's#origin/##'); do
    echo "Updating branch $branch with latest changes from main ..."
    # Create local branch if not exists
    if ! git show-ref --verify --quiet refs/heads/$branch; then
        git checkout -b $branch origin/$branch
    fi
    git checkout $branch
    git merge main
done

git checkout main
echo "All tasks completed."
