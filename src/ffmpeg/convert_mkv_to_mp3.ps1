param([string]$filePath)

if (-not (Test-Path $filePath)) { 
    Write-Error "Archivo no encontrado: $filePath"
    exit 1 
}

$directory = [System.IO.Path]::GetDirectoryName($filePath)
$fileName = [System.IO.Path]::GetFileNameWithoutExtension($filePath)
$outputFile = Join-Path $directory "$fileName.mp3"
$ffmpegPath = Join-Path $PSScriptRoot "bin\ffmpeg.exe"

try {
    & $ffmpegPath -y -i "`"$filePath`"" -q:a 0 -map a "`"$outputFile`""
    
    if ($LASTEXITCODE -eq 0 -and (Test-Path $outputFile)) {
        Write-Host "Extracción de audio exitosa: $outputFile" -ForegroundColor Green
        exit 0
    } else {
        Write-Error "Error en la extracción de audio"
        exit 1
    }
}
catch {
    Write-Error "Error: $($_.Exception.Message)"
    exit 1
}