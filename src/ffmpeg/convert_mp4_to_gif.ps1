param([string]$filePath)

if (-not (Test-Path $filePath)) { 
    Write-Error "Archivo no encontrado: $filePath"
    exit 1 
}

$directory = [System.IO.Path]::GetDirectoryName($filePath)
$fileName = [System.IO.Path]::GetFileNameWithoutExtension($filePath)
$outputFile = Join-Path $directory "$fileName.gif"
$ffmpegPath = Join-Path $PSScriptRoot "bin\ffmpeg.exe"

# Parámetros optimizados para GIF
try {
    & $ffmpegPath -y -i "`"$filePath`"" `
                  -vf "fps=15,scale=640:-1:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" `
                  -loop 0 "`"$outputFile`""
    
    if ($LASTEXITCODE -eq 0 -and (Test-Path $outputFile)) {
        Write-Host "GIF creado exitosamente: $outputFile"
        exit 0
    } else {
        Write-Error "Error al crear el GIF"
        exit 1
    }
}
catch {
    Write-Error "Error en la conversión: $($_.Exception.Message)"
    exit 1
}