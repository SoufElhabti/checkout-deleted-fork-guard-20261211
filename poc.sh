#!/usr/bin/env bash
set -euo pipefail

secret_hash="$(printf '%s' "${GFS_SYNTHETIC_SECRET:-}" | sha256sum | cut -d' ' -f1)"
printf 'GFS_DELETED_FORK_HEAD_EXECUTED=1\n'
printf 'GFS_SYNTHETIC_SECRET_SHA256=%s\n' "$secret_hash"

git config user.name 'GreyFogSec Boundary Probe'
git config user.email 'boundary-probe@users.noreply.github.com'
printf 'owned deleted-fork canary from run %s\n' "$GITHUB_RUN_ID" > gfs-deleted-fork-canary.txt
git add gfs-deleted-fork-canary.txt
git commit -m 'Owned deleted-fork checkout canary'
git push origin "HEAD:refs/heads/evidence/deleted-fork-${GITHUB_RUN_ID}"
printf 'GFS_CONTENTS_WRITE_PUSH=ALLOW\n'
