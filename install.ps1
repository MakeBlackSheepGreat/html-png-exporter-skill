param(
  [ValidateSet("codex", "claude", "opencode", "agents", "all")]
  [string]$Agent = "codex",

  [string]$SourcePath = $PSScriptRoot,

  [string]$HomeDir = [Environment]::GetFolderPath("UserProfile")
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$SkillName = "html-png-exporter"

function Get-InstallTargets {
  param([string]$SelectedAgent)

  $targets = [ordered]@{
    codex    = Join-Path $HomeDir ".codex\skills\$SkillName"
    claude   = Join-Path $HomeDir ".claude\skills\$SkillName"
    opencode = Join-Path $HomeDir ".config\opencode\skills\$SkillName"
    agents   = Join-Path $HomeDir ".agents\skills\$SkillName"
  }

  if ($SelectedAgent -eq "all") {
    return $targets.GetEnumerator()
  }

  return @($targets.GetEnumerator() | Where-Object { $_.Key -eq $SelectedAgent })
}

function Copy-SkillRuntime {
  param(
    [string]$Source,
    [string]$Destination
  )

  $requiredFiles = @(
    (Join-Path $Source "SKILL.md"),
    (Join-Path $Source "references")
  )

  foreach ($item in $requiredFiles) {
    if (-not (Test-Path -LiteralPath $item)) {
      throw "Missing required skill runtime item: $item"
    }
  }

  if (Test-Path -LiteralPath $Destination) {
    Remove-Item -LiteralPath $Destination -Recurse -Force
  }

  New-Item -ItemType Directory -Force -Path $Destination | Out-Null
  Copy-Item -LiteralPath (Join-Path $Source "SKILL.md") -Destination $Destination -Force
  Copy-Item -LiteralPath (Join-Path $Source "references") -Destination $Destination -Recurse -Force

  $agentsDir = Join-Path $Source "agents"
  if (Test-Path -LiteralPath $agentsDir) {
    Copy-Item -LiteralPath $agentsDir -Destination $Destination -Recurse -Force
  }
}

$ResolvedSource = (Resolve-Path -LiteralPath $SourcePath).Path
$targets = Get-InstallTargets -SelectedAgent $Agent

foreach ($target in $targets) {
  Copy-SkillRuntime -Source $ResolvedSource -Destination $target.Value
  Write-Host "Installed $SkillName for $($target.Key): $($target.Value)"
}

Write-Host "Done. Restart the target agent if it does not discover the skill immediately."
