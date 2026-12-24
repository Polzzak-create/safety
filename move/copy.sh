#!/bin/sh
# 새 저장소에 넣을 파일을 만든다: 지금 main의 파일만, 커밋 기록과 옛 주소 없이 커밋 하나로
# 쓰는 법: sh move/copy.sh <빈 폴더> [기준, 기본 origin/main]
set -eu
out=$1; ref=${2:-origin/main}
[ ! -e "$out" ] || [ -z "$(ls -A "$out")" ] || { echo "빈 폴더가 아닙니다"; exit 1; }
mkdir -p "$out"
git archive "$ref" | tar -x -C "$out"
rm -rf "$out/move"
f="$out/supabase/functions/user/index.ts"
sed -i -e 's#, "https://polzzak-create.github.io"##' -e '/옮기는 동안 옛 주소와/d' "$f"
if grep -rniI polzzak "$out"; then echo "옛 아이디가 남아 있습니다"; exit 1; fi
cd "$out"
git init -q -b main
git add -A
git -c user.name=hiba -c user.email=noreply@hiba-safety.github.io commit -q -m "하이바"
git log --format='%h %an <%ae> %cn <%ce> %s'
