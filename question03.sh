#!/bin/bash

# ====== SCRIPT START ======
# This script creates a new text file named file3.txt and stages it in git.

# 1. Create file3.txt with some content
echo "This is file3.txt" > file3.txt

# 2. Stage the file
git add file3.txt

echo "file3.txt created and staged successfully."
