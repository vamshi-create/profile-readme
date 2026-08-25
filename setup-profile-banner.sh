#!/usr/bin/env bash
# Run this while logged into the vamshi-create GitHub account.
# Usage: ./setup-profile-banner.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$REPO_DIR"

echo "Checking GitHub account..."
LOGIN=$(gh api user --jq '.login')
if [ "$LOGIN" != "vamshi-create" ]; then
  echo "ERROR: Logged in as '$LOGIN', but this script requires the vamshi-create account."
  echo "Run: gh auth login"
  exit 1
fi

echo "Creating vamshi-create/vamshi-create repo (if it doesn't exist)..."
if gh api repos/vamshi-create/vamshi-create >/dev/null 2>&1; then
  echo "Repo already exists."
else
  gh repo create vamshi-create/vamshi-create --public --description "GitHub profile README"
fi

echo "Updating git remote..."
git remote set-url origin https://github.com/vamshi-create/vamshi-create.git

echo "Committing and pushing README..."
git add README.md
git diff --cached --quiet || git commit -m "Fix profile README links and stats username for banner display"
git push -u origin main

echo ""
echo "Done! Your profile README should appear at:"
echo "  https://github.com/vamshi-create"
echo ""
echo "Optional: rename or delete the old profile-readme repo in GitHub Settings."
