param([string]$filePath)

if (-not (Test-Path $filePath)) { 
    exit 1 
}

$directory = [System.IO.Path]::GetDirectoryName($filePath)
$fileName = [System.IO.Path]::GetFileNameWithoutExtension($filePath)
$outputFile = Join-Path $directory "$fileName.wav"  # Cambiado a .wav
$ffmpegPath = Join-Path $PSScriptRoot "bin\ffmpeg.exe"

# Ejecutar FFmpeg para MP3 to WAV (formato sin compresión)
try {
    & $ffmpegPath -y -i "`"$filePath`"" -acodec pcm_s16le -ar 44100 -ac 2 "`"$outputFile`""
    
    if ($LASTEXITCODE -eq 0 -and (Test-Path $outputFile)) {
        exit 0
    } else {
        exit 1
    }
}
catch {
    exit 1
}