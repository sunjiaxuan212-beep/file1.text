#!/bin/bash

# ====== CONFIGURATION ======
# Replace the URL below with your own GitHub repository HTTPS URL (Private repo)
REPO_URL="https://github.com/your-username/assignment01.git"

# ====== SCRIPT START ======

# 1. Clone the repository
echo "Cloning repository from $REPO_URL ..."
git clone "$REPO_URL"

# Extract repo name from URL (remove .git)
REPO_NAME=$(basename "$REPO_URL" .git)

# 2. Navigate into repository directory
cd "$REPO_NAME" || { echo "Failed to enter repository directory"; exit 1; }

# 3. Create file1.txt
echo "This is file1.txt" > file1.txt

# 4. Stage the file
git add file1.txt

# 5. Commit the file
git commit -m "Add file1.txt"

# 6. Push to GitHub
git push origin main

echo "All done! Now submit your repository link on Gradescope."
