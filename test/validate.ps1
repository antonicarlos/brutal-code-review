# ==============================================================================
# brutal-code-review Integrity & Smoke Test Suite (Windows PowerShell)
# Validates symlinks/files, rule books indexing, and repository sanity.
# ==============================================================================

[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Split-Path -Parent $ScriptDir

Set-Location $RepoRoot

$Failed = 0
$CheckCount = 0

function Write-Pass($message) {
    Write-Host "[PASS] $message" -ForegroundColor Green
}

function Write-Fail($message) {
    Write-Host "[FAIL] $message" -ForegroundColor Red
    $script:Failed = 1
}

function Run-Check($description, [scriptblock]$check) {
    $script:CheckCount++
    try {
        $result = & $check
        if ($result -eq $true -or $null -eq $result) {
            Write-Pass $description
        } else {
            Write-Fail $description
        }
    } catch {
        Write-Fail "$description (Error: $_)"
    }
}

Write-Host "=== Running brutal-code-review sanity checks (Windows) ===" -ForegroundColor Cyan

# 1. Symlink or reference file validations
function Check-LinkOrTarget($filePath, $expectedTarget) {
    if (-not (Test-Path $filePath)) {
        return $false
    }
    $item = Get-Item -Path $filePath -Force
    if ($item.LinkType -eq "SymbolicLink") {
        return (Test-Path $item.Target)
    }
    # Fallback when Git cloned symlinks as text files (core.symlinks=false)
    $content = (Get-Content -Path $filePath -Raw).Trim()
    return ($content -like "*$expectedTarget*")
}

Run-Check "Link/Pointer .cursorrules resolves correctly" {
    Check-LinkOrTarget ".cursorrules" "SKILL.md"
}

Run-Check "Link/Pointer CLAUDE.md resolves correctly" {
    Check-LinkOrTarget "CLAUDE.md" "SKILL.md"
}

Run-Check "Link/Pointer .github/copilot-instructions.md resolves correctly" {
    Check-LinkOrTarget ".github/copilot-instructions.md" "SKILL.md"
}

# 2. Base files and knowledge structure existence
Run-Check "SKILL.md exists" { Test-Path "SKILL.md" }
Run-Check "KNOWLEDGE.md exists" { Test-Path "KNOWLEDGE.md" }
Run-Check "README.md exists" { Test-Path "README.md" }
Run-Check ".gitignore exists" { Test-Path ".gitignore" }
Run-Check "knowledge/global/KNOWLEDGE.md exists" { Test-Path "knowledge/global/KNOWLEDGE.md" }
Run-Check "knowledge/projects directory exists" { Test-Path "knowledge/projects" }
Run-Check "knowledge/projects/TEMPLATE.md exists" { Test-Path "knowledge/projects/TEMPLATE.md" }
Run-Check "checklists/migrations-zero-downtime.md contains DDL & Migration Scripts Exemption" {
    (Get-Content -Path "checklists/migrations-zero-downtime.md" -Raw) -match "DDL & Migration Scripts Exemption"
}
Run-Check "checklists/companion-pass.md exists" { Test-Path "checklists/companion-pass.md" }
Run-Check "SKILL.md references --with and companion-pass.md" {
    $sc = Get-Content -Path "SKILL.md" -Raw
    return ($sc -match "--with" -and $sc -match "companion-pass\.md")
}
Run-Check "SKILL.md is under 110 lines" {
    ((Get-Content -Path "SKILL.md").Count -lt 110)
}
Run-Check "SKILL.md contains no leaked project-specific references" {
    -not ((Get-Content -Path "SKILL.md" -Raw) -match "tcloud-watch|HostId|InfluxDB|RESTORE DATABASE")
}
Run-Check "All checklists, stacks, and templates referenced in SKILL.md exist" {
    $skillContent = Get-Content -Path "SKILL.md" -Raw
    $refs = [regex]::Matches($skillContent, '\./(checklists|stacks|templates)/[a-zA-Z0-9_-]+\.md') | ForEach-Object { $_.Value.Substring(2) } | Sort-Object -Unique
    $missing = 0
    foreach ($r in $refs) {
        if (-not (Test-Path $r)) {
            Write-Host "Missing modular file: $r" -ForegroundColor Yellow
            $missing++
        }
    }
    return ($missing -eq 0)
}
Run-Check "knowledge/global/KNOWLEDGE.md is under 250 lines" {
    ((Get-Content -Path "knowledge/global/KNOWLEDGE.md").Count -lt 250)
}
Run-Check "TEMPLATE.md defines Project Slug convention" {
    (Get-Content -Path "knowledge/projects/TEMPLATE.md" -Raw) -match "Project Slug"
}

# 3. Check for unwanted NTFS Zone.Identifier artifacts
Run-Check "No NTFS Zone.Identifier artifact files exist" {
    $zoneFiles = Get-ChildItem -Path . -Recurse -Filter "*Zone.Identifier*" -File -ErrorAction SilentlyContinue
    if ($null -ne $zoneFiles -and $zoneFiles.Count -gt 0) {
        Write-Host "Found $($zoneFiles.Count) Zone.Identifier files." -ForegroundColor Yellow
        return $false
    }
    return $true
}

# 4. Extract and validate book directories from SKILL.md index
Run-Check "All 14 rule books in SKILL.md exist physically with SKILL.md" {
    $skillContent = Get-Content -Path "SKILL.md" -Raw
    $sectionMatch = [regex]::Match($skillContent, '(?s)# PATHS & RULES BOOKS INDEX.*?(?=\r?\n# |\z)')
    $matches = [regex]::Matches($sectionMatch.Value, '\./([a-zA-Z0-9_-]+)/')
    $bookDirs = $matches | ForEach-Object { $_.Groups[1].Value } | Where-Object { $_ -notin @("checklists", "stacks", "templates") } | Sort-Object -Unique

    if ($bookDirs.Count -lt 14) {
        Write-Host "Expected at least 14 books, found $($bookDirs.Count)." -ForegroundColor Yellow
        return $false
    }

    $missing = 0
    foreach ($b in $bookDirs) {
        $dirPath = Join-Path "agent-rules-books" $b
        $skillPath = Join-Path $dirPath "SKILL.md"
        if (-not (Test-Path $dirPath)) {
            Write-Host "Missing book directory: $dirPath" -ForegroundColor Yellow
            $missing++
        } elseif (-not (Test-Path $skillPath)) {
            Write-Host "Missing SKILL.md in: $dirPath" -ForegroundColor Yellow
            $missing++
        }
    }
    return ($missing -eq 0)
}

# 5. Check .gitignore rules
Run-Check ".gitignore contains .code-review/logs/ and Zone.Identifier" {
    $giContent = Get-Content -Path ".gitignore" -Raw
    return ($giContent -match '\.code-review/logs/' -and $giContent -match 'Zone\.Identifier')
}

Write-Host "=========================================================" -ForegroundColor Cyan
if ($Failed -eq 0) {
    Write-Host "All $CheckCount validation checks passed successfully!" -ForegroundColor Green
    exit 0
} else {
    Write-Host "Validation failed!" -ForegroundColor Red
    exit 1
}
