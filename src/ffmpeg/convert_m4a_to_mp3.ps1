param([string]$filePath)

if (-not (Test-Path $filePath)) { 
    exit 1 
}

$directory = [System.IO.Path]::GetDirectoryName($filePath)
$fileName = [System.IO.Path]::GetFileNameWithoutExtension($filePath)
$outputFile = Join-Path $directory "$fileName.mp3"
$ffmpegPath = Join-Path $PSScriptRoot "bin\ffmpeg.exe"

# Ejecutar FFmpeg directamente sin ventanas
try {
    & $ffmpegPath -y -i "`"$filePath`"" -c:v copy -c:a libmp3lame -q:a 4 "`"$outputFile`""
    
    if ($LASTEXITCODE -eq 0 -and (Test-Path $outputFile)) {
        exit 0
    } else {
        exit 1
    }
}
catch {
    exit 1
}