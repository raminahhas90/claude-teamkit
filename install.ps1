# Copies TeamKit's 2 files into <Target>\.claude. Target: a project folder, or ~ for all projects.
param([Parameter(Mandatory)][string]$Target)
$ErrorActionPreference = 'Stop'
$src = Join-Path $PSScriptRoot '.claude'
$dst = Join-Path $Target '.claude'
New-Item -ItemType Directory -Force (Join-Path $dst 'rules'), (Join-Path $dst 'agents') | Out-Null
Copy-Item -LiteralPath (Join-Path $src 'rules\team-governance.md') (Join-Path $dst 'rules')
Copy-Item -LiteralPath (Join-Path $src 'agents\sonnet-xhigh.md') (Join-Path $dst 'agents')
"Installed into $dst"
