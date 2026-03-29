$ErrorActionPreference = "Stop"

$requiredPaths = @(
    "README.md",
    "CODE_OF_CONDUCT.md",
    "CONTRIBUTING.md",
    ".github/CODEOWNERS",
    ".github/pull_request_template.md",
    ".github/dependabot.yml",
    ".github/workflows/repository-checks.yml",
    ".github/ISSUE_TEMPLATE/bug_report.md",
    ".github/ISSUE_TEMPLATE/feature_request.md",
    ".github/ISSUE_TEMPLATE/config.yml"
)

foreach ($path in $requiredPaths) {
    if (-not (Test-Path $path)) {
        throw "Missing required repository file: $path"
    }
}

$readme = Get-Content "README.md" -Raw
if ([string]::IsNullOrWhiteSpace($readme)) {
    throw "README.md must not be empty."
}

if ($readme -notmatch "# Codex") {
    throw "README.md must contain the repository title."
}

Write-Host "Repository checks passed."
