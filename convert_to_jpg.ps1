$ErrorActionPreference = "Stop"

if ($args.Count -lt 1) {
    Write-Host "Please select at least one image."
    exit 1
}

$magick = Get-Command magick -ErrorAction SilentlyContinue
if (-not $magick) {
    Write-Host 'ImageMagick was not found. Make sure the "magick" command is available.'
    exit 1
}

$validPaths = @(
    foreach ($path in $args) {
        if ([string]::IsNullOrWhiteSpace($path)) { continue }
        if (Test-Path -LiteralPath $path -PathType Leaf) {
            (Resolve-Path -LiteralPath $path).Path
        }
    }
)

if ($validPaths.Count -lt 1) {
    Write-Host "No valid image files were found."
    exit 1
}

$quality = 80
$createdFiles = New-Object System.Collections.Generic.List[string]

foreach ($path in $validPaths) {
    $dir = [System.IO.Path]::GetDirectoryName($path)
    $baseName = [System.IO.Path]::GetFileNameWithoutExtension($path)
    $extension = [System.IO.Path]::GetExtension($path)
    $output = Join-Path $dir ($baseName + ".jpg")

    if ($extension -ieq ".jpg" -or $extension -ieq ".jpeg") {
        $output = Join-Path $dir ($baseName + "_converted.jpg")
    }

    & $magick.Source $path -quality $quality $output

    if (Test-Path -LiteralPath $output) {
        $createdFiles.Add($output)
    }
}

if ($createdFiles.Count -eq 0) {
    Write-Host "Failed to create any JPG files."
    exit 1
}

Write-Host "Created JPG files:"
foreach ($file in $createdFiles) {
    Write-Host $file
}

exit 0
