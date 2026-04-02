$ErrorActionPreference = "Stop"

if ($args.Count -lt 3) {
    Write-Host "Please select at least two images."
    exit 1
}

$Mode = [string]$args[0]
if ($Mode -notin @("vertical", "horizontal")) {
    Write-Host "Invalid mode: $Mode"
    exit 1
}

$Paths = @($args[1..($args.Count - 1)])

$magick = Get-Command magick -ErrorAction SilentlyContinue
if (-not $magick) {
    Write-Host 'ImageMagick was not found. Make sure the "magick" command is available.'
    exit 1
}

$validPaths = @(
    foreach ($path in $Paths) {
        if ([string]::IsNullOrWhiteSpace($path)) { continue }
        if (Test-Path -LiteralPath $path -PathType Leaf) {
            (Resolve-Path -LiteralPath $path).Path
        }
    }
)

if ($validPaths.Count -lt 2) {
    Write-Host "Fewer than two valid images were found."
    exit 1
}

$outDir = [System.IO.Path]::GetDirectoryName($validPaths[0])
$stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$output = Join-Path $outDir ("joined_{0}_{1}.png" -f $Mode, $stamp)

$workDir = Join-Path $env:TEMP ("imgjoin_{0}_{1}" -f $Mode, [guid]::NewGuid().ToString("N"))
$null = New-Item -ItemType Directory -Path $workDir -Force

$targetWidth = 1200
$targetHeight = 1200
$spacing = 20
$background = "white"
$processedFiles = New-Object System.Collections.Generic.List[string]

try {
    $index = 0
    foreach ($path in $validPaths) {
        $index++
        $resized = Join-Path $workDir ("img_{0:D3}.png" -f $index)

        if ($Mode -eq "vertical") {
            & $magick.Source $path -resize "$($targetWidth)x" $resized
        } else {
            & $magick.Source $path -resize "x$($targetHeight)" $resized
        }

        if (-not (Test-Path -LiteralPath $resized)) {
            continue
        }

        $finalInput = $resized
        if ($processedFiles.Count -gt 0) {
            $padded = Join-Path $workDir ("img_{0:D3}_pad.png" -f $index)
            if ($Mode -eq "vertical") {
                & $magick.Source $resized -background $background -splice "0x$spacing" $padded
            } else {
                & $magick.Source $resized -background $background -splice "$($spacing)x0" $padded
            }

            if (Test-Path -LiteralPath $padded) {
                $finalInput = $padded
            }
        }

        $processedFiles.Add($finalInput)
    }

    if ($processedFiles.Count -lt 2) {
        Write-Host "Fewer than two valid images were processed."
        exit 1
    }

    $appendFlag = if ($Mode -eq "vertical") { "-append" } else { "+append" }
    & $magick.Source @processedFiles $appendFlag $output

    if (Test-Path -LiteralPath $output) {
        Write-Host "Created:"
        Write-Host $output
        exit 0
    }

    Write-Host "Failed to create the output image."
    exit 1
}
finally {
    if (Test-Path -LiteralPath $workDir) {
        Remove-Item -LiteralPath $workDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}
