#!/bin/bash

# ====== SCRIPT START ======
# This script creates dir2, moves all .txt files into it, stages and commits the changes.

# 1. Create directory dir2
mkdir -p dir2

# 2. Move all .txt files into dir2
mv *.txt dir2/ 2>/dev/null

# 3. Stage the changes
git add dir2

# 4. Commit the changes
git commit -m "Move all .txt files into dir2"

echo "All .txt files moved to dir2, staged, and committed successfully."
