param([string]$filePath)

if (-not (Test-Path $filePath)) { 
    Write-Error "Archivo no encontrado: $filePath"
    exit 1 
}

$directory = [System.IO.Path]::GetDirectoryName($filePath)
$fileName = [System.IO.Path]::GetFileNameWithoutExtension($filePath)
$outputFile = Join-Path $directory "$fileName-compressed.mp4"
$ffmpegPath = Join-Path $PSScriptRoot "bin\ffmpeg.exe"

# Parámetros para compresión H.265 (más eficiente)
try {
    & $ffmpegPath -y -i "`"$filePath`"" -c:v libx265 -crf 28 -preset medium -c:a aac -b:a 128k "`"$outputFile`""
    
    if ($LASTEXITCODE -eq 0 -and (Test-Path $outputFile)) {
        Write-Host "Conversión exitosa: $outputFile" -ForegroundColor Green
        exit 0
    } else {
        Write-Error "Error en la conversión"
        exit 1
    }
}
catch {
    Write-Error "Error: $($_.Exception.Message)"
    exit 1
}