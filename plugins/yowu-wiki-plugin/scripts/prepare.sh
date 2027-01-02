#!/bin/sh
# Prepares the wiki repository and prints its folder as the last line of stdout.
# YOWU_WIKI_DIR: folder of the clone (default ~/.yowu-wiki/dev-wiki)
# YOWU_WIKI_REPO: git address (default git@github.com:uyu423/dev-wiki.git)
set -eu
dir=${YOWU_WIKI_DIR:-$HOME/.yowu-wiki/dev-wiki}
repo=${YOWU_WIKI_REPO:-git@github.com:uyu423/dev-wiki.git}
fail() { echo "error: $1" >&2; exit 1; }

command -v git >/dev/null || fail "git is not installed"
command -v node >/dev/null || fail "Node.js is not installed. The wiki needs version 24 or newer"
major=$(node -p 'process.versions.node.split(".")[0]')
[ "$major" -ge 24 ] || fail "Node.js $major is too old. The wiki needs version 24 or newer"
command -v pnpm >/dev/null || fail "pnpm is not installed. See https://pnpm.io/installation"

if [ ! -e "$dir" ]; then
  mkdir -p "$(dirname "$dir")"
  git clone -q "$repo" "$dir" >&2 || fail "cannot clone $repo. Check the SSH key of GitHub"
fi
[ -f "$dir/.claude/skills/wiki-post/SKILL.md" ] || fail "$dir is not the wiki repository. Set YOWU_WIKI_DIR to another folder"
cd "$dir"

# Work of an earlier session is never touched
if [ -n "$(git status --porcelain)" ]; then
  echo "warning: unfinished changes, so the repository was not updated:" >&2
  git status --short >&2
elif [ "$(git branch --show-current)" != main ]; then
  echo "warning: the current branch is not main, so the repository was not updated" >&2
else
  git pull -q --ff-only >&2 || echo "warning: could not update from GitHub, or there are commits that were not pushed" >&2
fi
CI=true pnpm install --frozen-lockfile >/dev/null || fail "pnpm install failed in $dir"
pwd
