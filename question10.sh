#!/bin/bash

# ====== SCRIPT START ======
# This script switches to the main branch and merges branch1 into it.

# 1. Switch to the main branch
git checkout main

# 2. Merge branch1 into main
git merge branch1

echo "Merged branch1 into main successfully."
