[CmdletBinding()]
param(
    [string]$RepositoryRoot = (Split-Path -Parent $PSScriptRoot)
)

function Build-Readme {
    param(
        [Parameter(Mandatory)]
        [string]$SourceDirectoryName,

        [Parameter(Mandatory)]
        [string]$OutputFileName
    )

    $chapterDirectory = Join-Path $RepositoryRoot $SourceDirectoryName
    $outputPath = Join-Path $RepositoryRoot $OutputFileName
    $chapters = @(Get-ChildItem -LiteralPath $chapterDirectory -Filter '*.md' -File | Sort-Object Name)

    if ($chapters.Count -eq 0) {
        throw "No README chapters found in $chapterDirectory"
    }

    $banner = "<!-- GENERATED FILE: edit $SourceDirectoryName/*.md, then run scripts/build-readme.ps1 -->" + [Environment]::NewLine
    $body = ($chapters | ForEach-Object {
        (Get-Content -Raw -Encoding utf8 -LiteralPath $_.FullName).Trim()
    }) -join ([Environment]::NewLine + [Environment]::NewLine)

    $content = $banner + $body + [Environment]::NewLine
    [System.IO.File]::WriteAllText($outputPath, $content, [System.Text.UTF8Encoding]::new($false))
    Write-Output "Built $OutputFileName from $($chapters.Count) chapters."
}

Build-Readme -SourceDirectoryName 'readme' -OutputFileName 'README.md'
Build-Readme -SourceDirectoryName 'readme-en' -OutputFileName 'README_EN.md'
