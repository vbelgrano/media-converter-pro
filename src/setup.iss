[Setup]
AppName=MediaConverter Pro
AppVersion=1.5.0
AppPublisher=discovirtual.es
AppPublisherURL=https://www.discovirtual.es
AppSupportURL=https://www.discovirtual.es/support
AppUpdatesURL=https://www.discovirtual.es/updates
AppCopyright=Copyright © 2025 discovirtual.es
DefaultDirName={commonpf}\MediaConverter Pro
DefaultGroupName=MediaConverter Pro
OutputDir=..\output
OutputBaseFilename=MediaConverterProSetup
Compression=lzma
SolidCompression=yes
SetupIconFile=icono.ico
UninstallDisplayIcon={app}\bin\ffmpeg.exe
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
LicenseFile=licencia.txt
InfoBeforeFile=info_antes.txt
InfoAfterFile=info_despues.txt
WizardStyle=modern
DisableWelcomePage=no
DisableDirPage=no
DisableProgramGroupPage=no

[Languages]
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"

[CustomMessages]
spanish.LicenseAccepted=Acepto los términos del acuerdo de licencia
spanish.InfoBefore=Antes de instalar...
spanish.InfoAfter=Instalación completada con éxito.

[Messages]
spanish.WelcomeLabel2=Esta aplicación instalará [name/ver] en su equipo.%n%nSe recomienda cerrar todas las demás aplicaciones antes de continuar.

[Files]
Source: "ffmpeg\bin\ffmpeg.exe"; DestDir: "{app}\bin"; Flags: ignoreversion
Source: "ffmpeg\convert_m4a_to_mp3.ps1"; DestDir: "{app}"; Flags: ignoreversion
Source: "ffmpeg\convert_mp4_to_gif.ps1"; DestDir: "{app}"; Flags: ignoreversion
Source: "licencia.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "info_antes.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "info_despues.txt"; DestDir: "{app}"; Flags: ignoreversion

[Registry]
Root: HKCR; Subkey: "SystemFileAssociations\.m4a\shell\ConvertToMP3"; ValueType: string; ValueName: ""; ValueData: "Convertir a MP3"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.m4a\shell\ConvertToMP3\command"; ValueType: string; ValueName: ""; ValueData: "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\convert_m4a_to_mp3.ps1"" ""%1"""; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\ConvertToGIF"; ValueType: string; ValueName: ""; ValueData: "Convertir a GIF"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\ConvertToGIF\command"; ValueType: string; ValueName: ""; ValueData: "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\convert_mp4_to_gif.ps1"" ""%1"""; Flags: uninsdeletekey

[Icons]
Name: "{group}\MediaConverter Pro"; Filename: "{app}\bin\ffmpeg.exe"; IconFilename: "{app}\bin\ffmpeg.exe"
Name: "{group}\Desinstalar MediaConverter Pro"; Filename: "{uninstallexe}"

[Run]
Filename: "{app}\bin\ffmpeg.exe"; Parameters: "-version"; StatusMsg: "Verificando FFmpeg..."; Flags: runhidden
Filename: "https://www.discovirtual.es/support"; Description: "Visitar sitio de soporte"; Flags: postinstall shellexec unchecked

[UninstallRun]
Filename: "{app}\bin\ffmpeg.exe"; Parameters: "-version"; Flags: runhidden

[Code]
function InitializeSetup(): Boolean;
begin
  Result := True;
  // Verificar si .NET Framework está instalado (opcional)
  // if not IsDotNetInstalled then...
end;