#!/bin/bash

# ====== SCRIPT START ======
# This script creates a directory 'dir1' containing a file 'file2' and stages it.

# 1. Create directory dir1
mkdir -p dir1

# 2. Create file2 inside dir1 with some content
echo "This is file2 inside dir1" > dir1/file2

# 3. Stage dir1 and its contents (but do not commit)
git add dir1

echo "Directory 'dir1' with file2 created and staged successfully."
