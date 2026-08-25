[CmdletBinding()]
param(
    [string]$RepositoryRoot = (Split-Path -Parent $PSScriptRoot)
)

$chapterDirectory = Join-Path $RepositoryRoot 'readme'
$outputPath = Join-Path $RepositoryRoot 'README.md'
$chapters = Get-ChildItem -LiteralPath $chapterDirectory -Filter '*.md' -File | Sort-Object Name

if ($chapters.Count -eq 0) {
    throw "No README chapters found in $chapterDirectory"
}

$banner = @(
    '<!-- GENERATED FILE: edit readme/*.md, then run scripts/build-readme.ps1 -->'
    ''
) -join [Environment]::NewLine

$body = ($chapters | ForEach-Object {
    (Get-Content -Raw -Encoding utf8 -LiteralPath $_.FullName).Trim()
}) -join ([Environment]::NewLine + [Environment]::NewLine)

$content = $banner + $body + [Environment]::NewLine
[System.IO.File]::WriteAllText($outputPath, $content, [System.Text.UTF8Encoding]::new($false))
Write-Output "Built README.md from $($chapters.Count) chapters."
