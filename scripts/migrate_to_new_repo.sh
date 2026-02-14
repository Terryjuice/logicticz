#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <new_repo_url> [remote_name]"
  echo "Example: $0 git@github.com:you/new-repo.git origin"
  exit 1
fi

NEW_REPO_URL="$1"
REMOTE_NAME="${2:-origin}"

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "❌ Current directory is not a git repository"
  exit 1
fi

CURRENT_BRANCH="$(git branch --show-current)"
if [[ -z "$CURRENT_BRANCH" ]]; then
  echo "❌ Could not detect current branch"
  exit 1
fi

if [[ -n "$(git status --porcelain)" ]]; then
  echo "❌ Working tree is not clean. Commit or stash changes first."
  git status --short
  exit 1
fi

if git remote get-url "$REMOTE_NAME" >/dev/null 2>&1; then
  echo "ℹ️ Remote '$REMOTE_NAME' already exists. Updating URL..."
  git remote set-url "$REMOTE_NAME" "$NEW_REPO_URL"
else
  echo "ℹ️ Adding remote '$REMOTE_NAME' -> $NEW_REPO_URL"
  git remote add "$REMOTE_NAME" "$NEW_REPO_URL"
fi

echo "🚀 Pushing branch '$CURRENT_BRANCH' to '$REMOTE_NAME'"
git push -u "$REMOTE_NAME" "$CURRENT_BRANCH"

echo "✅ Done. Remote list:"
git remote -v

echo "Next: open a PR from '$CURRENT_BRANCH' to 'main' in your Git host UI."
