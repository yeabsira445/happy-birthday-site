param(
  [Parameter(Mandatory=$true)][string]$Host,
  [Parameter(Mandatory=$true)][string]$User,
  [Parameter(Mandatory=$true)][string]$RemotePath,
  [int]$Port = 22,
  [string]$PrivateKey = $null
)

# Simple SCP-based deployment. Requires OpenSSH `scp` available in PATH (Windows 10+ or Git Bash).
if ($PrivateKey) {
  Write-Host "Uploading site to $User@$Host:$RemotePath using key $PrivateKey..."
  scp -i $PrivateKey -P $Port -r ./* "$User@$Host:$RemotePath"
} else {
  Write-Host "Uploading site to $User@$Host:$RemotePath (you will be prompted for password)..."
  scp -P $Port -r ./* "$User@$Host:$RemotePath"
}

if ($LASTEXITCODE -eq 0) { Write-Host "Upload complete." } else { Write-Host "Upload failed with code $LASTEXITCODE"; exit $LASTEXITCODE }
