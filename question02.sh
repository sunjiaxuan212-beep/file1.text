#!/bin/bash

# ====== SCRIPT START ======
# This script initialises a new git repository in the current working directory

# 1. Initialise repository
git init

# 2. Create a new file (example)
echo "This is a new repository" > README.md

# 3. Stage the file
git add README.md

# 4. Commit the file
git commit -m "Initial commit"

# 5. (Optional) Add remote repository - replace with your actual URL if needed
# git remote add origin https://github.com/your-username/your-repo.git

# 6. (Optional) Push to remote (uncomment after setting remote)
# git push -u origin main

echo "Repository initialised and initial commit created."
