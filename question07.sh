#!/bin/bash

# ====== SCRIPT START ======
# This script adds and commits all Python (.py) files in the current directory.

# 1. Stage all Python files
git add *.py

# 2. Commit with a message
git commit -m "Add and commit all Python files"

echo "All Python files staged and committed successfully."
