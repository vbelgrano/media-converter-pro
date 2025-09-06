param([string]$filePath)

if (-not (Test-Path $filePath)) { exit 1 }

$directory = [System.IO.Path]::GetDirectoryName($filePath)
$fileName = [System.IO.Path]::GetFileNameWithoutExtension($filePath)
$outputFile = Join-Path $directory "$fileName.gif"
$ffmpegPath = Join-Path $PSScriptRoot "bin\ffmpeg.exe"

# Ejecutar FFmpeg en segundo plano
$process = Start-Process -FilePath $ffmpegPath `
    -ArgumentList @("-i", "`"$filePath`"", "-vf", "fps=10,scale=640:-1:flags=lanczos", "-c:v", "gif", "`"$outputFile`"") `
    -WindowStyle Hidden -PassThru -Wait

if ($process.ExitCode -eq 0 -and (Test-Path $outputFile)) {
    # Mostrar notificación Toast
    $notification = @"
[Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime] | Out-Null
[Windows.Data.Xml.Dom.XmlDocument, Windows.Data.Xml.Dom.XmlDocument, ContentType = WindowsRuntime] | Out-Null

$template = @"
<toast>
    <visual>
        <binding template="ToastGeneric">
            <text>Conversión completada</text>
            <text>$fileName.gif</text>
        </binding>
    </visual>
</toast>
"@

    $xml = New-Object Windows.Data.Xml.Dom.XmlDocument
    $xml.LoadXml($template)
    $toast = [Windows.UI.Notifications.ToastNotification]::new($xml)
    [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier("MediaConverter Pro").Show($toast)
"@
    Invoke-Expression $notification
    exit 0
} else {
    exit 1
}