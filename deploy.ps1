# PowerShell deploy helper using GitHub CLI
# Requirements: git, gh (GitHub CLI) authenticated

param(
  [string]$RepoName = "happy-birthday-site",
  [string]$Remote = "origin"
)

Write-Host "Initializing git repository (if none)..."
git init 2>$null
git add .
try { git commit -m "Finish site + add deploy helpers" } catch { Write-Host "Nothing to commit" }

if (-not (gh repo view $RepoName -q . 2>$null)) {
  Write-Host "Creating repo on GitHub: $RepoName"
  gh repo create $RepoName --public --source=. --remote=$Remote --push
} else {
  Write-Host "Repo exists. Ensure remote '$Remote' is set and push manually: git push -u $Remote main"
}

Write-Host "Done. GitHub Actions will deploy to Pages on push to main."
