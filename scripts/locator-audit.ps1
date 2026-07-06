param(
    [string]$RootPath = ".",
    [string]$OutputDir = "TestResults",
    [int]$TopFiles = 25
)

$ErrorActionPreference = "Stop"

function Get-RelativePath {
    param(
        [string]$BasePath,
        [string]$FullPath
    )

    $base = [System.IO.Path]::GetFullPath($BasePath)
    $full = [System.IO.Path]::GetFullPath($FullPath)
    $baseUri = New-Object System.Uri(($base.TrimEnd('\') + '\'))
    $fullUri = New-Object System.Uri($full)
    return [System.Uri]::UnescapeDataString($baseUri.MakeRelativeUri($fullUri).ToString()).Replace('/', '\')
}

$resolvedRoot = [System.IO.Path]::GetFullPath($RootPath)
$sourceRoot = Join-Path $resolvedRoot "src"
$resolvedOutputDir = Join-Path $resolvedRoot $OutputDir

if (-not (Test-Path $sourceRoot)) {
    throw "Source folder not found: $sourceRoot"
}

if (-not (Test-Path $resolvedOutputDir)) {
    New-Item -ItemType Directory -Path $resolvedOutputDir | Out-Null
}

$javaFiles = Get-ChildItem -Path $sourceRoot -Recurse -File -Include *.java
$records = New-Object System.Collections.Generic.List[object]

foreach ($file in $javaFiles) {
    $relativePath = Get-RelativePath -BasePath $resolvedRoot -FullPath $file.FullName
    $scope = if ($relativePath -like "src\test\java\*") { "test" } else { "main" }
    $lines = Get-Content -Path $file.FullName

    for ($i = 0; $i -lt $lines.Count; $i++) {
        $line = $lines[$i]
        $lineNumber = $i + 1

        $findByPattern = '@FindBy\s*\(\s*(?<kind>xpath|css|id|name|className|linkText|partialLinkText|tagName)\s*=\s*"(?<value>(?:[^"\\]|\\.)*)"'
        if ($line -match $findByPattern) {
            $records.Add([PSCustomObject]@{
                    File       = $relativePath
                    Scope      = $scope
                    Line       = $lineNumber
                    SourceType = "@FindBy"
                    LocatorKind = $matches["kind"]
                    Value      = $matches["value"]
                    RawLine    = $line.Trim()
                })
        }

        $byPattern = 'By\.(?<kind>xpath|cssSelector|id|name|className|linkText|partialLinkText|tagName)\s*\(\s*"(?<value>(?:[^"\\]|\\.)*)"'
        if ($line -match $byPattern) {
            $records.Add([PSCustomObject]@{
                    File       = $relativePath
                    Scope      = $scope
                    Line       = $lineNumber
                    SourceType = "By"
                    LocatorKind = $matches["kind"]
                    Value      = $matches["value"]
                    RawLine    = $line.Trim()
                })
        }
    }
}

$inventoryPath = Join-Path $resolvedOutputDir "locator-inventory.csv"
$duplicatesPath = Join-Path $resolvedOutputDir "locator-duplicates.csv"
$summaryPath = Join-Path $resolvedOutputDir "locator-summary.json"

$records | Sort-Object File, Line | Export-Csv -Path $inventoryPath -NoTypeInformation -Encoding UTF8

$duplicateLocators = $records |
    Where-Object { $_.Value -and $_.Value.Length -ge 8 } |
    Group-Object LocatorKind, Value |
    Where-Object { $_.Count -gt 1 } |
    ForEach-Object {
        $sample = $_.Group | Select-Object -First 1
        [PSCustomObject]@{
            Count       = $_.Count
            LocatorKind = $sample.LocatorKind
            Value       = $sample.Value
            Files       = ($_.Group.File | Sort-Object -Unique) -join "; "
        }
    } |
    Sort-Object Count -Descending

$duplicateLocators | Export-Csv -Path $duplicatesPath -NoTypeInformation -Encoding UTF8

$summary = [PSCustomObject]@{
    generatedAt = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ssK")
    rootPath = $resolvedRoot
    totals = [PSCustomObject]@{
        all = $records.Count
        main = ($records | Where-Object Scope -eq "main").Count
        test = ($records | Where-Object Scope -eq "test").Count
        findBy = ($records | Where-Object SourceType -eq "@FindBy").Count
        by = ($records | Where-Object SourceType -eq "By").Count
    }
    topFiles = ($records | Group-Object File | Sort-Object Count -Descending | Select-Object -First $TopFiles Count, Name)
    topLocatorKinds = ($records | Group-Object LocatorKind | Sort-Object Count -Descending | Select-Object Count, Name)
    duplicates = [PSCustomObject]@{
        totalRepeatedLocatorDefinitions = $duplicateLocators.Count
        topRepeatedLocators = ($duplicateLocators | Select-Object -First 20)
    }
}

$summary | ConvertTo-Json -Depth 8 | Set-Content -Path $summaryPath -Encoding UTF8

Write-Host ""
Write-Host "Locator audit complete."
Write-Host "Inventory : $inventoryPath"
Write-Host "Duplicates: $duplicatesPath"
Write-Host "Summary   : $summaryPath"
Write-Host ""
Write-Host "Top files with locator usage:"
$summary.topFiles | Format-Table -AutoSize

