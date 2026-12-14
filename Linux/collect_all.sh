#!/usr/bin/env bash
#
# collect_all.sh
# Author: Shivam Singh Bisht (2601060041)
#
# One-pass helper for the Ubuntu lab machine. It:
#   1. regenerates the Question 1 files;
#   2. runs the Question 2 scripts and saves the real output;
#   3. fetches the Question 3 API responses with curl and jq;
#   4. commits each section with a Conventional Commit message;
#   5. pushes once at the end;
#   6. prints a summary that is used for the backup screenshot.
#
# Usage (from the repository root):
#   chmod +x Linux/collect_all.sh
#   ./Linux/collect_all.sh
#
set -u

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT" || { echo "Could not enter the repository root."; exit 1; }

STUDENT_NAME="Shivam Singh Bisht"
STUDENT_EMAIL="shivamsbisht37@gmail.com"
GITHUB_USER="shivamsbisht"

echo "============================================================"
echo " DeveloperPortfolio evidence run"
echo " Repository: $REPO_ROOT"
echo "============================================================"

for tool in git curl jq awk tar date; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Missing required tool: $tool"
    echo "Install the missing packages with:"
    echo "  sudo apt install -y curl jq git tar gawk"
    exit 1
  fi
done

git config user.name "$STUDENT_NAME"
git config user.email "$STUDENT_EMAIL"

commit_if_changed() {
  message="$1"
  shift
  git add "$@"
  if git diff --cached --quiet; then
    echo "No changes to commit for: $message"
  else
    git commit -m "$message"
  fi
}

chmod +x Linux/collect_evidence.sh ShellScripts/sysinfo.sh ShellScripts/backup.sh Linux/collect_all.sh

echo
echo "--- Question 1: system profile and Linux command outputs ---"
./Linux/collect_evidence.sh
commit_if_changed "docs: add system profile and Linux command outputs" \
  Linux/system_profile.md Linux/commands_output.txt

echo
echo "--- Question 2A: system information report ---"
./ShellScripts/sysinfo.sh | tee ShellScripts/sysinfo_output.txt
commit_if_changed "test: add verified sysinfo output" ShellScripts/sysinfo_output.txt

echo
echo "--- Question 2B: backup test ---"
BACKUP_OUTPUT="$(./ShellScripts/backup.sh "$REPO_ROOT")"
BACKUP_STATUS=$?
echo "$BACKUP_OUTPUT"

echo
echo "--- Question 3: API responses ---"
curl -s "https://api.github.com/users/${GITHUB_USER}" > API/github_profile.json
curl -s "https://jsonplaceholder.typicode.com/posts" > API/sample_posts.json

if ! jq -e '.public_repos != null and .name != null' API/github_profile.json >/dev/null 2>&1; then
  echo "The GitHub API response did not contain the expected fields."
  echo "This is usually a temporary rate limit. Try again later."
  head -n 20 API/github_profile.json
  exit 1
fi

GITHUB_CODE="$(curl -s -o /dev/null -w '%{http_code}' "https://api.github.com/users/${GITHUB_USER}")"
POSTS_CODE="$(curl -s -o /dev/null -w '%{http_code}' "https://jsonplaceholder.typicode.com/posts")"
MISSING_CODE="$(curl -s -o /dev/null -w '%{http_code}' "https://api.github.com/users/this-user-does-not-exist-2601060041")"

{
  echo "HTTP status checks"
  echo "------------------"
  echo "GET https://api.github.com/users/${GITHUB_USER} -> ${GITHUB_CODE}"
  echo "GET https://jsonplaceholder.typicode.com/posts -> ${POSTS_CODE}"
  echo "GET https://api.github.com/users/this-user-does-not-exist-2601060041 -> ${MISSING_CODE}"
} > API/http_status_checks.txt

echo
echo "GitHub profile fields (jq):"
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
echo "JSONPlaceholder post count: $(jq length API/sample_posts.json)"

commit_if_changed "data: add GitHub and JSONPlaceholder API responses" \
  API/github_profile.json API/sample_posts.json API/http_status_checks.txt

echo
echo "--- Pushing commits ---"
if git push origin main; then
  echo "Push completed."
else
  echo "Push failed. Fix the GitHub sign-in in this terminal, then run:"
  echo "  git push origin main"
fi

echo
echo "============================================================"
echo " EVIDENCE SUMMARY"
echo "============================================================"
echo "System profile : Linux/system_profile.md"
echo "Command output : Linux/commands_output.txt"
echo "Sysinfo output : ShellScripts/sysinfo_output.txt"
echo "API responses  : API/github_profile.json, API/sample_posts.json"
echo
echo "Backup command : ./ShellScripts/backup.sh $REPO_ROOT"
if [ "$BACKUP_STATUS" -eq 0 ]; then
  echo "Backup result  : SUCCESS"
else
  echo "Backup result  : FAILED"
fi
echo "$BACKUP_OUTPUT" | sed 's/^/  /'
echo
if [ -f "$HOME/DeveloperPortfolio_Backups/backup.log" ]; then
  echo "Last log lines:"
  tail -n 3 "$HOME/DeveloperPortfolio_Backups/backup.log" | sed 's/^/  /'
fi
echo
echo "Commit history:"
git log --oneline -n 6
echo "============================================================"
echo " Ready for the screenshot: leave this terminal open."
