$ErrorActionPreference = 'Stop'

$source = Join-Path $PSScriptRoot 'skills'
$installed = Join-Path $HOME '.agents\skills'
$differences = @()

Get-ChildItem -LiteralPath $source -Directory | ForEach-Object {
    $name = $_.Name
    foreach ($file in @('SKILL.md', 'README.md')) {
        $repoFile = Join-Path $_.FullName $file
        $installedFile = Join-Path (Join-Path $installed $name) $file
        if ((Test-Path -LiteralPath $repoFile) -and (Test-Path -LiteralPath $installedFile)) {
            if ((Get-FileHash -LiteralPath $repoFile).Hash -ne (Get-FileHash -LiteralPath $installedFile).Hash) {
                $differences += "$name/$file differs"
            }
        } elseif (Test-Path -LiteralPath $repoFile) {
            $differences += "$name/$file is not installed"
        }
    }
}

if ($differences.Count) {
    $differences | ForEach-Object { Write-Host $_ }
    Write-Host 'Run .\sync-skills.ps1 to install the repository versions.'
    exit 1
}

Write-Host 'Installed skills match the repository checkout.'
