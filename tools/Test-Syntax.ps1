# Parses every PowerShell file of the repository without running it. Exits 1 on a syntax error.
$root = Split-Path -Parent $PSScriptRoot
$files = Get-ChildItem -Path $root -Recurse -File -Include *.ps1, *.psm1, *.psd1
$failed = 0
foreach ($file in $files) {
    $errors = $null
    [System.Management.Automation.Language.Parser]::ParseFile($file.FullName, [ref]$null, [ref]$errors) | Out-Null
    foreach ($problem in $errors) {
        Write-Host "$($file.Name):$($problem.Extent.StartLineNumber): $($problem.Message)"
        $failed++
    }
}
Write-Host "$($files.Count) files parsed, $failed errors"
if ($failed) { exit 1 }
