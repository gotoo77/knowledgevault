[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [string]$Path = "Knowledge"
)

$ErrorActionPreference = "Stop"

function Write-Step {
    param([string]$Message)
    Write-Output $Message
}

function Copy-IfMissing {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Source,
        [Parameter(Mandatory = $true)]
        [string]$Destination
    )

    if (Test-Path -LiteralPath $Destination) {
        Write-Step "kept existing $Destination"
        return
    }

    $parent = Split-Path -Parent $Destination
    if ($parent) {
        New-Item -ItemType Directory -Force -Path $parent | Out-Null
    }

    Copy-Item -LiteralPath $Source -Destination $Destination
    Write-Step "created $Destination"
}

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = Split-Path -Parent $scriptDir
$sourceDir = Join-Path $repoRoot "vault-templates"
$target = $Path

if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "template directory not found: $sourceDir"
}

if ((Test-Path -LiteralPath $target) -and -not (Test-Path -LiteralPath $target -PathType Container)) {
    throw "target exists and is not a directory: $target"
}

New-Item -ItemType Directory -Force -Path $target | Out-Null

$directories = @(
    "00 Inbox",
    "01 Journal",
    "02 Projects",
    "03 Concepts",
    "04 Playbooks",
    "05 Decisions",
    "06 Observatory",
    "07 References",
    "09 Archive",
    "99 Templates"
)

foreach ($directory in $directories) {
    New-Item -ItemType Directory -Force -Path (Join-Path $target $directory) | Out-Null
}

Copy-IfMissing (Join-Path $sourceDir "README.md") (Join-Path $target "README.md")
Copy-IfMissing (Join-Path $sourceDir "index.md") (Join-Path $target "index.md")
Copy-IfMissing (Join-Path $sourceDir ".gitignore") (Join-Path $target ".gitignore")
Copy-IfMissing (Join-Path $sourceDir ".knowledge-vault.yml") (Join-Path $target ".knowledge-vault.yml")

$templateRoot = Join-Path $sourceDir "99 Templates"
Get-ChildItem -LiteralPath $templateRoot -File -Recurse | Sort-Object FullName | ForEach-Object {
    $relativePath = [System.IO.Path]::GetRelativePath($sourceDir, $_.FullName)
    $destination = Join-Path $target $relativePath
    Copy-IfMissing $_.FullName $destination
}

$gitDir = Join-Path $target ".git"
if (Test-Path -LiteralPath $gitDir -PathType Container) {
    Write-Step "git already initialized in $target"
} else {
    $git = Get-Command git -ErrorAction SilentlyContinue
    if ($null -eq $git) {
        Write-Warning "git command not found; vault created without git repository"
    } else {
        & git -C $target init -q | Out-Null
        if ($LASTEXITCODE -ne 0) {
            throw "git init failed for $target"
        }
        Write-Step "initialized git in $target"
    }
}

Write-Step "vault ready: $target"
