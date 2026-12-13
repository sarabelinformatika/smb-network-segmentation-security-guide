#!/usr/bin/env bash
set -uo pipefail

usage() {
  cat <<'EOF'
Usage: smb-network-path-audit.sh --target HOST [--timeout SECONDS]

Performs read-only DNS and TCP connection tests to one explicitly supplied host.
It does not authenticate, enumerate shares, or modify the target.
EOF
}

target=''
timeout_seconds='3'

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      target="${2:-}"
      shift 2
      ;;
    --timeout)
      timeout_seconds="${2:-}"
      shift 2
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      printf 'Unknown argument: %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [[ -z "$target" ]]; then
  usage >&2
  exit 2
fi

if ! [[ "$timeout_seconds" =~ ^[0-9]+$ ]] || [[ "$timeout_seconds" -lt 1 ]]; then
  printf 'Timeout must be a positive integer.\n' >&2
  exit 2
fi

printf 'Target: %s\n' "$target"
printf '\n===== Name resolution =====\n'
if command -v getent >/dev/null 2>&1; then
  getent ahosts "$target" || true
elif command -v host >/dev/null 2>&1; then
  host "$target" || true
else
  printf 'No supported resolver command found.\n'
fi

printf '\n===== TCP reachability =====\n'
for port in 445 139; do
  if command -v nc >/dev/null 2>&1; then
    if nc -z -w "$timeout_seconds" "$target" "$port" >/dev/null 2>&1; then
      printf 'TCP %s: reachable\n' "$port"
    else
      printf 'TCP %s: not reachable or filtered\n' "$port"
    fi
  elif command -v timeout >/dev/null 2>&1; then
    # The positional parameters are intentionally expanded by the inner Bash process.
    # shellcheck disable=SC2016
    if timeout "$timeout_seconds" bash -c 'exec 3<>/dev/tcp/$1/$2' _ "$target" "$port" 2>/dev/null; then
      printf 'TCP %s: reachable\n' "$port"
    else
      printf 'TCP %s: not reachable or filtered\n' "$port"
    fi
  else
    printf 'TCP %s: not tested; install netcat or timeout.\n' "$port"
  fi
done

printf '\nRead-only path assessment complete. Interpret results with firewall logs and approved policy.\n'
