#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
version=3.8.0
case "$(uname -m)" in
  x86_64)
    arch=amd64
    checksum=4764303d0726380c1a4c1a03d38cd6b87685598757f146739317d413f2d8ed08
    ;;
  aarch64)
    arch=arm64
    checksum=0323a2b2d37986ff83280a507dc81bbc6f797e6875e785557e3c32b94f5ff8ed
    ;;
  *) printf 'Unsupported workshop architecture: %s\n' "$(uname -m)" >&2; exit 1 ;;
esac

cli="${XDG_CACHE_HOME:-$HOME/.cache}/educates/$version/educates"
if [ ! -x "$cli" ]; then
  mkdir -p "$(dirname "$cli")"
  download="$(mktemp)"
  trap 'rm -f -- "$download"' EXIT
  curl -fsSL --retry 3 --max-time 120 -o "$download" \
    "https://github.com/educates/educates-training-platform/releases/download/$version/educates-linux-$arch"
  printf '%s  %s\n' "$checksum" "$download" | sha256sum -c -
  install -m 0755 "$download" "$cli"
fi

for attempt in {1..20}; do
  if docker info >/dev/null 2>&1; then
    break
  fi
  if [ "$attempt" -eq 20 ]; then
    docker info
    exit 1
  fi
  sleep 2
done

bundle="$root/lab-terragrunt"
"$cli" docker workshop deploy --file "$bundle" --assets "$bundle" \
  --host 127.0.0.1 --port 10081 --disable-open-browser

curl -fsSL --retry 30 --retry-all-errors --retry-delay 2 --retry-max-time 120 \
  --max-time 5 -o /dev/null http://127.0.0.1:10081/dashboard/
printf 'Workshop ready. In VS Code, open the forwarded Terragrunt Workshop port (10081).\n'
