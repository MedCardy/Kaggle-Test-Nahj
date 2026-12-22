#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
command -v gh >/dev/null || { echo 'Install GitHub CLI first.'; exit 1; }
command -v git >/dev/null || { echo 'Install Git first.'; exit 1; }
gh auth status
owner=$(gh api user --jq .login)
repo=nahj-studio
if gh repo view "$owner/$repo" >/dev/null 2>&1; then echo 'Repository already exists. Use manual setup. No changes made.'; exit 1; fi
printf 'The translation, source PDF and future study data will be public. Confirm publication rights and public storage. Type PUBLISH: '
read -r answer
[[ "$answer" == PUBLISH ]] || exit 1
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp index.html .nojekyll README.md "$work/"
cd "$work"
git init -b main
git add index.html .nojekyll README.md
git commit -m 'Publish Nahj Studio'
gh repo create "$owner/$repo" --public --source=. --remote=origin --push
gh api --method POST "repos/$owner/$repo/pages" -f 'source[branch]=main' -f 'source[path]=/'
echo 'Pages requested. Verify deployment in Settings → Pages.'
echo "https://$owner.github.io/$repo/"
echo "Connect to $owner/$repo using a repository-scoped token (Contents read/write)."
