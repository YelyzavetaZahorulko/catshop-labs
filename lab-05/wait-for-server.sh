#!/usr/bin/env bash
# Some runners cannot reach the course server at all: fail fast, a re-run gets another runner
set -euo pipefail

for _ in 1 2 3; do
  curl -fsS --connect-timeout 8 -m 12 https://grizik.tech/slots && exit 0
  sleep 2
done

echo "::error::grizik.tech is unreachable from this runner, re-run the failed jobs"
exit 1
