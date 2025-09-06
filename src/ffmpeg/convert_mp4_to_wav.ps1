param([string]$filePath)

if (-not (Test-Path $filePath)) { 
    exit 1 
}

$directory = [System.IO.Path]::GetDirectoryName($filePath)
$fileName = [System.IO.Path]::GetFileNameWithoutExtension($filePath)
$outputFile = Join-Path $directory "$fileName.wav"
$ffmpegPath = Join-Path $PSScriptRoot "bin\ffmpeg.exe"

# Ejecutar FFmpeg EXACTAMENTE como en tu BAT
try {
    & $ffmpegPath -y -i "`"$filePath`"" -c:a pcm_s24be -b:a 320k "`"$outputFile`""
    
    if ($LASTEXITCODE -eq 0 -and (Test-Path $outputFile)) {
        exit 0
    } else {
        exit 1
    }
}
catch {
    exit 1
}