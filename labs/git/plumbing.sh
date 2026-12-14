#!/usr/bin/env bash
# H1 lab: porcelain (git add / git commit) kullanmadan, sadece plumbing ile commit oluştur.
# Kaynak: Pro Git, Bölüm 10.2 "Git Objects" ve 10.3 "Git References".
# Çalıştır: bash labs/git/plumbing.sh  (geçici bir dizinde çalışır, mevcut repo'ya dokunmaz)
set -euo pipefail

WORK=$(mktemp -d)
cd "$WORK"
git init -q -b main
echo "Çalışma dizini: $WORK"

# 1) blob: içeriği object database'e yaz
BLOB=$(echo 'hello wallet' | git hash-object -w --stdin)
echo "blob   : $BLOB"

# TODO(H1): aşağıdaki adımları tamamla ve her adımda `find .git/objects -type f` çıktısını not et.
# 2) index'e ekle:        git update-index --add --cacheinfo 100644 "$BLOB" README.md
# 3) tree oluştur:        TREE=$(git write-tree)
# 4) commit oluştur:      COMMIT=$(echo 'first commit' | git commit-tree "$TREE")
# 5) branch'i ilerlet:    git update-ref refs/heads/main "$COMMIT"
# 6) doğrula:             git log --stat; git cat-file -p "$COMMIT"
# 7) Soru: aynı içerikle ikinci dosya eklediğinde kaç yeni object oluşur?

git cat-file -t "$BLOB"
git cat-file -p "$BLOB"
