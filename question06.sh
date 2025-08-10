#!/bin/bash

# ====== SCRIPT START ======
# This script stages and commits all modified files in the current repository.

# 1. Stage all modified files
git add -u

# 2. Commit changes with a message
git commit -m "Commit all modified files"

echo "All modified files staged and committed successfully."
