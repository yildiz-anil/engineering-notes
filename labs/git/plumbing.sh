#!/usr/bin/env bash
# H1 lab: create a commit without porcelain (git add / git commit), plumbing only.
# Source: Pro Git, Bölüm 10.2 "Git Objects" ve 10.3 "Git References".
# Run: bash labs/git/plumbing.sh  (works in a temp dir, does not touch this repo)
set -euo pipefail

WORK=$(mktemp -d)
cd "$WORK"
git init -q -b main
echo "Work dir: $WORK"

# 1) blob: write the content into the object database
BLOB=$(echo 'hello wallet' | git hash-object -w --stdin)
echo "blob   : $BLOB"

# TODO(H1): finish the steps below; after each one record `find .git/objects -type f`.
# 2) add to index:         git update-index --add --cacheinfo 100644 "$BLOB" README.md
# 3) create tree:         TREE=$(git write-tree)
# 4) create commit:     COMMIT=$(echo 'first commit' | git commit-tree "$TREE")
# 5) move branch:     git update-ref refs/heads/main "$COMMIT"
# 6) verify:                  git log --stat; git cat-file -p "$COMMIT"
# 7) Question: adding a second file with the same content creates how many new objects?

git cat-file -t "$BLOB"
git cat-file -p "$BLOB"
