#!/usr/bin/env bash
# Some runners cannot reach the course server for a while; retry instead of failing the job
set -euo pipefail

for i in $(seq 1 30); do
  if curl -fsS --connect-timeout 5 -m 10 https://grizik.tech/slots; then
    echo " reachable on attempt $i"
    exit 0
  fi
  sleep 5
done

echo "::error::grizik.tech is unreachable from this runner, re-run the failed jobs"
exit 1
