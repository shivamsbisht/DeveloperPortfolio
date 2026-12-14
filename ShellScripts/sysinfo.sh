#!/usr/bin/env bash
#
# sysinfo.sh
# Author: Shivam Singh Bisht (2601060041)
#
# Prints a short system information report: student details, CPU, memory and
# the three processes using the most CPU.
#
# Usage:
#   chmod +x ShellScripts/sysinfo.sh
#   ./ShellScripts/sysinfo.sh
#
set -u

NAME="Shivam Singh Bisht"
ROLL_NUMBER="2601060041"
LINE="============================================================"

echo "$LINE"
echo " System Information Report"
echo " Student : $NAME"
echo " Roll No : $ROLL_NUMBER"
echo " Date    : $(date '+%d %B %Y, %H:%M:%S')"
echo " Host    : $(hostname)"
echo "$LINE"

echo
echo "CPU"
cpu_model="$(lscpu | awk -F: '/^Model name/ {sub(/^[ \t]+/, "", $2); print $2; exit}')"
echo "  Model : ${cpu_model:-Unknown}"
echo "  Cores : $(nproc)"

echo
echo "Memory (free -h)"
free -h | awk '/^Mem:/ {print "  Total: " $2 "   Used: " $3 "   Free: " $4 "   Available: " $7}'

echo
echo "Top 3 processes by CPU usage"
ps aux --sort=-%cpu | head -n 4 | awk '
  NR == 1 {
    printf "  %-12s %-8s %-6s %-6s %s\n", "USER", "PID", "%CPU", "%MEM", "COMMAND"
  }
  NR > 1 {
    cmd = ""
    for (i = 11; i <= NF; i++) cmd = cmd $i " "
    printf "  %-12s %-8s %-6s %-6s %s\n", $1, $2, $3, $4, cmd
  }
'

echo
echo "$LINE"
echo " Report generated successfully."
echo "$LINE"
