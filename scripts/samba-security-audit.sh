#!/usr/bin/env bash
set -uo pipefail

section() {
  printf '\n===== %s =====\n' "$1"
}

run_if_available() {
  local command_name="$1"
  shift
  if command -v "$command_name" >/dev/null 2>&1; then
    "$command_name" "$@" 2>&1 || true
  else
    printf '%s is not installed or not in PATH.\n' "$command_name"
  fi
}

section 'Host'
uname -a
if [[ -r /etc/os-release ]]; then
  sed -n '1,12p' /etc/os-release
fi

section 'Samba version'
run_if_available smbd --version

section 'Effective Samba configuration'
if command -v testparm >/dev/null 2>&1; then
  testparm -s 2>&1 || true
else
  printf 'testparm is not installed or not in PATH.\n'
fi

section 'Active Samba sessions and locks'
run_if_available smbstatus

section 'Listening SMB and NetBIOS sockets'
if command -v ss >/dev/null 2>&1; then
  ss -lntup 2>/dev/null | awk 'NR == 1 || /:(137|138|139|445)[[:space:]]/' || true
else
  printf 'ss is not installed or not in PATH.\n'
fi

section 'Service state'
if command -v systemctl >/dev/null 2>&1; then
  systemctl --no-pager --full status smbd nmbd winbind samba-ad-dc 2>&1 || true
else
  printf 'systemctl is not available.\n'
fi

section 'Host firewall summary'
if command -v nft >/dev/null 2>&1; then
  nft list ruleset 2>&1 || true
elif command -v firewall-cmd >/dev/null 2>&1; then
  firewall-cmd --list-all-zones 2>&1 || true
elif command -v ufw >/dev/null 2>&1; then
  ufw status verbose 2>&1 || true
else
  printf 'No supported firewall inspection command was found.\n'
fi

printf '\nRead-only Samba assessment complete.\n'
