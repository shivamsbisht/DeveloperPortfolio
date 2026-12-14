#!/usr/bin/env bash
#
# collect_evidence.sh
# Author: Shivam Singh Bisht (2601060041)
#
# Regenerates the Question 1 files from the live Ubuntu machine:
#   Linux/system_profile.md
#   Linux/commands_output.txt
#
# Usage (from the repository root):
#   chmod +x Linux/collect_evidence.sh
#   ./Linux/collect_evidence.sh
#
set -u

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT" || { echo "Could not enter the repository root."; exit 1; }

if [ ! -d "ShellScripts" ]; then
  echo "Run this script from inside the DeveloperPortfolio repository."
  exit 1
fi

cpu_model="$(lscpu | awk -F: '/^Model name/ {sub(/^[ \t]+/, "", $2); print $2; exit}')"
cpu_cores="$(nproc)"
mem_total="$(free -h | awk '/^Mem:/ {print $2}')"
mem_available="$(free -h | awk '/^Mem:/ {print $7}')"

root_source="$(findmnt -n -o SOURCE / 2>/dev/null)"
root_disk="$(lsblk -no PKNAME "$root_source" 2>/dev/null | head -n 1)"

if [ -n "$root_disk" ]; then
  disk_row="$(lsblk -d -o NAME,SIZE,ROTA,TYPE -n "/dev/${root_disk}" | head -n 1)"
else
  disk_row="$(lsblk -d -o NAME,SIZE,ROTA,TYPE -n | awk '$4 == "disk" && $1 !~ /^(fd|sr)/' | sort -k2 -h -r | head -n 1)"
fi

disk_name="$(printf '%s\n' "$disk_row" | awk '{print $1}')"
disk_size="$(printf '%s\n' "$disk_row" | awk '{print $2}')"
disk_rota="$(printf '%s\n' "$disk_row" | awk '{print $3}')"

if [ "$disk_rota" = "0" ]; then
  disk_type="SSD (non-rotational virtual disk)"
else
  disk_type="HDD (rotational virtual disk)"
fi

os_name="$( (. /etc/os-release 2>/dev/null && printf '%s' "$PRETTY_NAME") || uname -s )"
kernel_version="$(uname -r)"
host_name="$(hostname)"
today="$(date '+%d %B %Y')"

cat > Linux/system_profile.md <<EOF
# System Profile

This profile was generated from the live Ubuntu lab machine on ${today} using
\`lscpu\`, \`free -h\`, \`lsblk\` and \`uname -a\`.

| Component | Specification |
|---|---|
| CPU model | ${cpu_model} |
| CPU cores | ${cpu_cores} |
| Total RAM | ${mem_total} |
| Available RAM | ${mem_available} |
| Primary storage | ${disk_size} (${disk_name}, ${disk_type}) |
| Operating system | ${os_name} |
| Kernel version | ${kernel_version} |

## Binary Number Representation

### Converting decimal 75 to binary

Repeated division by 2, reading the remainders from the last step to the first:

\`\`\`text
75 / 2 = 37  remainder 1
37 / 2 = 18  remainder 1
18 / 2 = 9   remainder 0
 9 / 2 = 4   remainder 1
 4 / 2 = 2   remainder 0
 2 / 2 = 1   remainder 0
 1 / 2 = 0   remainder 1
\`\`\`

Reading the remainders from bottom to top gives:

**75 (decimal) = 1001011 (binary)**

Check: 64 + 8 + 2 + 1 = 75.

### Converting binary 110101 to decimal

Positional weight method, working from right to left:

\`\`\`text
1 1 0 1 0 1
| | | | | +-- 1 x 2^0 = 1
| | | | +---- 0 x 2^1 = 0
| | | +------ 1 x 2^2 = 4
| | +-------- 0 x 2^3 = 0
| +---------- 1 x 2^4 = 16
+------------ 1 x 2^5 = 32
\`\`\`

32 + 16 + 0 + 4 + 0 + 1 = 53

**110101 (binary) = 53 (decimal)**

### Why computers use binary

Computers use binary because their electronic circuits have two reliable
states, on and off, which map directly to 1 and 0, making data simple and
reliable to store and process.

## Commands used

The commands behind this document are recorded in
[\`commands_output.txt\`](commands_output.txt).
EOF

{
  echo "# Linux command outputs"
  echo "# Host: ${host_name}"
  echo "# Generated: $(date '+%Y-%m-%d %H:%M:%S')"
  echo
  echo "## uname -a"
  uname -a
  echo
  echo "## ls -la ~"
  ls -la ~
  echo
  echo "## ps aux | head -10"
  ps aux | head -10
  echo
  echo "## df -h"
  df -h
  echo
  echo "## free -h"
  free -h
} > Linux/commands_output.txt

echo
echo "Created Linux/system_profile.md"
echo "Created Linux/commands_output.txt"
