#!/usr/bin/env bash
# wait-for.sh <url> <digest>: wait until /ready is 200 and /version reports the digest
set -euo pipefail

url="$1"
want="$2"

for _ in $(seq 1 40); do
  got=$(curl -fsS -m 10 "$url/version" 2>/dev/null | jq -r .digest 2>/dev/null || true)
  if [ "$got" = "$want" ] && curl -fsS -m 10 "$url/ready"; then
    exit 0
  fi
  sleep 3
done

echo "::error::$url does not answer with $want (last answer: ${got:-none})"
exit 1
