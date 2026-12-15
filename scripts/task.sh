#!/bin/bash
# task.sh - everyday workflow for Nazly (macOS Terminal). Run from the repo folder.
#
#   bash scripts/task.sh start 4 feat/sms-eda                     # fresh main, branch linked to issue #4, card -> In Progress
#   bash scripts/task.sh pr 4 "feat: EDA for SMS and Enron-Spam"   # commit everything, push, PR "Closes #4", reviewer = Altynay, card -> Review / QA
#   bash scripts/task.sh review                                    # PRs waiting for my review
#   bash scripts/task.sh approve 15                                # approve + merge PR #15, back to fresh main

OWNER="altynayzhumagazykyzy"
PARTNER="altynayzhumagazykyzy"
PROJECT="Spam Study Board"

set_status() {
  local issue="$1" status="$2"
  local num pid fid oid iid
  num=$(gh project list --owner "$OWNER" --format json --jq ".projects[] | select(.title==\"$PROJECT\") | .number") || true
  pid=$(gh project list --owner "$OWNER" --format json --jq ".projects[] | select(.title==\"$PROJECT\") | .id") || true
  fid=$(gh project field-list "$num" --owner "$OWNER" --format json --jq '.fields[] | select(.name=="Status") | .id') || true
  oid=$(gh project field-list "$num" --owner "$OWNER" --format json --jq ".fields[] | select(.name==\"Status\") | .options[] | select(.name==\"$status\") | .id") || true
  iid=$(gh project item-list "$num" --owner "$OWNER" --format json --limit 200 --jq ".items[] | select(.content.number==$issue) | .id") || true
  if [ -n "$iid" ] && [ -n "$oid" ] && gh project item-edit --id "$iid" --project-id "$pid" --field-id "$fid" --single-select-option-id "$oid" >/dev/null 2>&1; then
    echo "Card #$issue -> $status"
  else
    echo "Could not move card #$issue, move it to '$status' by hand."
  fi
}

case "$1" in
  start)
    [ -z "$2" ] || [ -z "$3" ] && { echo "Usage: bash scripts/task.sh start <issue> <branch>"; exit 1; }
    git checkout main && git pull && gh issue develop "$2" --name "$3" --checkout && set_status "$2" "In Progress"
    ;;
  pr)
    [ -z "$2" ] || [ -z "$3" ] && { echo 'Usage: bash scripts/task.sh pr <issue> "<title>"'; exit 1; }
    git add -A
    git commit -m "$3 (#$2)"
    git push -u origin HEAD && gh pr create --base main --title "$3 (#$2)" --body "Closes #$2" --reviewer "$PARTNER" && set_status "$2" "Review / QA"
    ;;
  review)
    gh pr list --search "review-requested:@me"
    ;;
  approve)
    [ -z "$2" ] && { echo "Usage: bash scripts/task.sh approve <pr number>"; exit 1; }
    gh pr review "$2" --approve && gh pr merge "$2" --merge --delete-branch && git checkout main && git pull
    ;;
  *)
    echo "Commands: start <issue> <branch> | pr <issue> \"<title>\" | review | approve <pr>"
    ;;
esac
