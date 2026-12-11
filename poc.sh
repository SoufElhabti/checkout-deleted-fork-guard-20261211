#!/usr/bin/env bash
set -euo pipefail

echo GFS_CHECKOUT_V7_DELETED_FORK_CODE_EXECUTED
echo GFS_DELETED_FORK_RACE_NONCE=run-two

proof_branch="gfs-checkout-v7-proof-${GITHUB_RUN_ID}"
git config user.name "GreyFogSec boundary test"
git config user.email "security-lab@users.noreply.github.com"
git push origin "HEAD:refs/heads/${proof_branch}"

echo "GFS_PRIVILEGED_PUSH_CREATED=${proof_branch}"
