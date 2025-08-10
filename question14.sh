#!/bin/bash

# ====== SCRIPT START ======
# This script retrieves the branch 'update1' from a remote repository and switches to it.
# Note: The repository should already be cloned before running this script.

# 1. Fetch all branches from remote
git fetch origin

# 2. Switch to the branch 'update1'
git checkout update1 || git checkout -b update1 origin/update1

echo "Switched to branch 'update1' from remote successfully."
