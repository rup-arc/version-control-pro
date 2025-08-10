#!/usr/bin/env bash
# This script initializes a git repository, creates branches, commits files, and adds a tag.
# Edit USER_NAME and USER_EMAIL below if you want commits attributed to your identity.

set -e

USER_NAME="${GIT_USER_NAME:-Your Name}"
USER_EMAIL="${GIT_USER_EMAIL:-you@example.com}"

echo "Initializing git repo in $(pwd)"
if [ -d ".git" ]; then
  echo ".git already exists. Aborting to avoid overwriting existing repo."
  exit 1
fi

git init -b main
git config user.name "$USER_NAME"
git config user.email "$USER_EMAIL"

git add .
git commit -m "chore: initial commit - project scaffold"

# create dev branch and make a small change
git checkout -b dev
echo "Dev branch created on $(date)" >> DEV_NOTES.md
git add DEV_NOTES.md
git commit -m "chore: add dev notes"

# create feature branch and modify app
git checkout -b feature/add-greeting
echo -e "\n# Feature: greeting improvements" >> docs/TASK.md
git add docs/TASK.md
git commit -m "feat: update TASK docs with feature note"

# merge feature into dev (simulate PR merge)
git checkout dev
git merge --no-ff feature/add-greeting -m "chore: merge feature/add-greeting into dev"

# create a release tag on main after merging dev
git checkout main
git merge --no-ff dev -m "chore: merge dev into main"
git tag -a v0.1.0 -m "release: v0.1.0"

echo "Repository initialized. Branches: $(git branch --all)"
echo "Tag v0.1.0 created."
echo "Now add a remote: git remote add origin <your-repo-url> and push:"
echo "  git push -u origin main"
echo "  git push origin --all"
echo "  git push origin --tags"
