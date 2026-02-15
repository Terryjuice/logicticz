#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: migrate_to_new_repo.sh <new_repo_url> [remote_name]

Environment variables:
  GITHUB_TOKEN   Optional. If set and <new_repo_url> is https://github.com/...,
                 push uses x-access-token auth without modifying stored remote URL.

Examples:
  ./scripts/migrate_to_new_repo.sh https://github.com/you/new-repo.git origin
  GITHUB_TOKEN=*** ./scripts/migrate_to_new_repo.sh https://github.com/you/new-repo.git
USAGE
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

if [[ $# -lt 1 ]]; then
  usage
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

PUSH_URL="$NEW_REPO_URL"
if [[ -n "${GITHUB_TOKEN:-}" && "$NEW_REPO_URL" =~ ^https://github\.com/ ]]; then
  PUSH_URL="${NEW_REPO_URL/https:\/\/github.com/https:\/\/x-access-token:${GITHUB_TOKEN}@github.com}"
  echo "🔐 Using GITHUB_TOKEN for authenticated push (remote URL remains unchanged)."
fi

echo "🚀 Pushing branch '$CURRENT_BRANCH' to '$REMOTE_NAME'"
if ! git push -u "$PUSH_URL" "$CURRENT_BRANCH"; then
  cat <<'ERR'
❌ Push failed.
Tip for fine-grained GitHub PAT:
  - Repository access: include the target repository
  - Permissions: Contents = Read and write
ERR
  exit 1
fi

echo "✅ Done. Remote list:"
git remote -v

echo "Next: open a PR from '$CURRENT_BRANCH' to 'main' in your Git host UI."
