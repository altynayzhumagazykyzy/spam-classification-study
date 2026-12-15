# task.ps1 - everyday workflow for Altynay (Windows PowerShell). Run from the repo folder.
#
#   .\scripts\task.ps1 start 8 feat/distilbert          # fresh main, branch linked to issue #8, card -> In Progress
#   .\scripts\task.ps1 pr 8 "feat: DistilBERT fine-tuning"  # commit everything, push, PR "Closes #8", reviewer = Nazly, card -> Review / QA
#   .\scripts\task.ps1 review                           # PRs waiting for my review
#   .\scripts\task.ps1 approve 17                       # approve + merge PR #17, back to fresh main

param(
    [Parameter(Mandatory = $true)][ValidateSet("start", "pr", "review", "approve")][string]$Cmd,
    [string]$A1,
    [string]$A2
)

$Owner   = "altynayzhumagazykyzy"
$Partner = "nazly717"
$Project = "Spam Study Board"

function Set-Status($issue, $status) {
    try {
        $p = (gh project list --owner $Owner --format json | ConvertFrom-Json).projects | Where-Object { $_.title -eq $Project }
        $f = (gh project field-list $p.number --owner $Owner --format json | ConvertFrom-Json).fields | Where-Object { $_.name -eq "Status" }
        $o = $f.options | Where-Object { $_.name -eq $status }
        $it = (gh project item-list $p.number --owner $Owner --format json --limit 200 | ConvertFrom-Json).items | Where-Object { $_.content.number -eq [int]$issue }
        gh project item-edit --id $it.id --project-id $p.id --field-id $f.id --single-select-option-id $o.id | Out-Null
        Write-Host "Card #$issue -> $status" -ForegroundColor Green
    } catch {
        Write-Host "Could not move card #$issue, move it to '$status' by hand." -ForegroundColor Yellow
    }
}

switch ($Cmd) {
    "start" {
        if (-not $A1 -or -not $A2) { Write-Host 'Usage: .\scripts\task.ps1 start <issue> <branch>'; exit 1 }
        git checkout main; git pull
        gh issue develop $A1 --name $A2 --checkout
        Set-Status $A1 "In Progress"
    }
    "pr" {
        if (-not $A1 -or -not $A2) { Write-Host 'Usage: .\scripts\task.ps1 pr <issue> "<title>"'; exit 1 }
        git add -A
        git commit -m "$A2 (#$A1)"
        git push -u origin HEAD
        gh pr create --base main --title "$A2 (#$A1)" --body "Closes #$A1" --reviewer $Partner
        Set-Status $A1 "Review / QA"
    }
    "review" { gh pr list --search "review-requested:@me" }
    "approve" {
        if (-not $A1) { Write-Host 'Usage: .\scripts\task.ps1 approve <pr number>'; exit 1 }
        gh pr review $A1 --approve
        gh pr merge $A1 --merge --delete-branch
        git checkout main; git pull
    }
}
