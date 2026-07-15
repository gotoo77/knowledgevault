$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$InitScript = Join-Path $RepoRoot "scripts/init-vault.ps1"

function Fail($Message) {
    throw "FAIL: $Message"
}

function Assert-Directory($Path) {
    if (-not (Test-Path -LiteralPath $Path -PathType Container)) {
        Fail "missing directory: $Path"
    }
}

function Assert-File($Path) {
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        Fail "missing file: $Path"
    }
}

function Assert-Contains($Path, $Expected) {
    $content = Get-Content -LiteralPath $Path -Raw
    if ($content -notlike "*$Expected*") {
        Fail "expected '$Expected' in $Path"
    }
}

$TempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("knowledgevault-" + [System.Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $TempRoot | Out-Null

try {
    $Empty = Join-Path $TempRoot "empty"
    New-Item -ItemType Directory -Path $Empty | Out-Null
    Push-Location $Empty
    try {
        & $InitScript | Out-Null
    } finally {
        Pop-Location
    }
    Assert-Directory (Join-Path $Empty "Knowledge")
    Assert-File (Join-Path (Join-Path $Empty "Knowledge") "README.md")
    Assert-File (Join-Path (Join-Path $Empty "Knowledge") "index.md")

    $Vault = Join-Path $TempRoot "Knowledge With Spaces"
    & $InitScript -Path $Vault | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Fail "init script failed"
    }

    @(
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
    ) | ForEach-Object {
        Assert-Directory (Join-Path $Vault $_)
    }

    Assert-File (Join-Path $Vault "README.md")
    Assert-File (Join-Path $Vault "index.md")
    Assert-File (Join-Path $Vault ".gitignore")
    Assert-File (Join-Path $Vault ".knowledge-vault.yml")
    Assert-File (Join-Path $Vault "99 Templates/journal.md")
    Assert-File (Join-Path $Vault "99 Templates/decision.md")
    Assert-File (Join-Path $Vault "99 Templates/experiment.md")
    Assert-File (Join-Path $Vault "99 Templates/friction.md")
    Assert-File (Join-Path $Vault "99 Templates/playbook.md")
    Assert-Contains (Join-Path $Vault "99 Templates/journal.md") "{{date:YYYY-MM-DD}}"

    New-Item -ItemType Directory -Path (Join-Path $Vault "99 Templates/Nested") | Out-Null
    Set-Content -LiteralPath (Join-Path $Vault "99 Templates/Nested/custom.md") -Value "nested custom template"
    Set-Content -LiteralPath (Join-Path $Vault "03 Concepts/user-note.md") -Value "user content"

    Set-Content -LiteralPath (Join-Path $Vault "README.md") -Value "custom readme"
    Set-Content -LiteralPath (Join-Path $Vault "99 Templates/journal.md") -Value "custom journal"
    & $InitScript -Path $Vault | Out-Null

    Assert-Contains (Join-Path $Vault "README.md") "custom readme"
    Assert-Contains (Join-Path $Vault "99 Templates/journal.md") "custom journal"
    Assert-Contains (Join-Path $Vault "99 Templates/Nested/custom.md") "nested custom template"
    Assert-Contains (Join-Path $Vault "03 Concepts/user-note.md") "user content"

    Remove-Item -LiteralPath (Join-Path $Vault "99 Templates/decision.md")
    & $InitScript -Path $Vault | Out-Null
    Assert-File (Join-Path $Vault "99 Templates/decision.md")
    Assert-Contains (Join-Path $Vault "README.md") "custom readme"

    if (Get-Command git -ErrorAction SilentlyContinue) {
        Assert-Directory (Join-Path $Vault ".git")
    }

    $BadStructure = Join-Path $TempRoot "bad structure"
    New-Item -ItemType Directory -Path $BadStructure | Out-Null
    Set-Content -LiteralPath (Join-Path $BadStructure "03 Concepts") -Value "not a directory"
    $badStructureFailed = $false
    try {
        & $InitScript -Path $BadStructure | Out-Null
    } catch {
        $badStructureFailed = $true
    }

    if (-not $badStructureFailed) {
        Fail "script succeeded when an expected directory path was a file"
    }

    $BadTarget = Join-Path $TempRoot "not-a-directory"
    Set-Content -LiteralPath $BadTarget -Value "occupied"
    $failed = $false
    try {
        & $InitScript -Path $BadTarget | Out-Null
    } catch {
        $failed = $true
        if ($_.Exception.Message -notlike "*target exists and is not a directory*") {
            Fail "unexpected error for file target: $($_.Exception.Message)"
        }
    }

    if (-not $failed) {
        Fail "script succeeded for file target"
    }

    Write-Output "ok: powershell init tests passed"
} finally {
    Remove-Item -LiteralPath $TempRoot -Recurse -Force -ErrorAction SilentlyContinue
}
