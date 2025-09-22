[Setup]
AppName=MediaConverter Pro
AppVersion=1.5.0
AppPublisher=discovirtual.es
AppPublisherURL=https://www.discovirtual.es
AppSupportURL=https://www.discovirtual.es
AppUpdatesURL=https://www.discovirtual.es
AppCopyright=Copyright © 2025 discovirtual.es
DefaultDirName={commonpf}\MediaConverter Pro
DefaultGroupName=MediaConverter Pro
OutputDir=..\output
OutputBaseFilename=MediaConverterProSetup
Compression=lzma
SolidCompression=yes
SetupIconFile=icono.ico
UninstallDisplayIcon={app}\icono.ico,0
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
LicenseFile=license.txt
InfoBeforeFile=info_before.txt
InfoAfterFile=info_after.txt
WizardStyle=modern
DisableWelcomePage=no
DisableDirPage=no
DisableProgramGroupPage=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[CustomMessages]
english.LicenseAccepted=I accept the terms of the license agreement
english.InfoBefore=Before installing...
english.InfoAfter=Installation completed successfully
english.DonateText=Buy me a coffee

[Messages]
english.WelcomeLabel2=This application will install [name/ver] on your computer.%n%nIt is recommended to close all other applications before continuing.

[Files]
Source: "ffmpeg\bin\ffmpeg.exe"; DestDir: "{app}\bin"; Flags: ignoreversion
Source: "ffmpeg\convert_*.ps1"; DestDir: "{app}"; Flags: ignoreversion
Source: "license.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "info_before.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "info_after.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "icono.ico"; DestDir: "{app}"; Flags: ignoreversion

[Registry]
; *************** Para archivos MP4 ***************
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\MediaConverterPro"; ValueType: string; ValueName: "MUIVerb"; ValueData: "MediaConverter Pro"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\MediaConverterPro"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\MediaConverterPro"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\icono.ico"; Flags: uninsdeletekey
; Subcomandos para MP4 
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\MediaConverterPro\shell\convertgif"; ValueType: string; ValueName: "MUIVerb"; ValueData: "Convertir a GIF"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\MediaConverterPro\shell\convertgif\command"; ValueType: string; ValueName: ""; ValueData: "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\convert_mp4_to_gif.ps1"" ""%1"""; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\MediaConverterPro\shell\convertmp3"; ValueType: string; ValueName: "MUIVerb"; ValueData: "Extraer audio a MP3"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\MediaConverterPro\shell\convertmp3\command"; ValueType: string; ValueName: ""; ValueData: "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\convert_mp4_to_mp3.ps1"" ""%1"""; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\MediaConverterPro\shell\convertwav"; ValueType: string; ValueName: "MUIVerb"; ValueData: "Extraer audio a WAV"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\MediaConverterPro\shell\convertwav\command"; ValueType: string; ValueName: ""; ValueData: "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\convert_mp4_to_wav.ps1"" ""%1"""; Flags: uninsdeletekey
; ---- link donacion --
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\MediaConverterPro\shell\00donar"; ValueType: string; ValueName: "MUIVerb"; ValueData: "{cm:DonateText}"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\MediaConverterPro\shell\00donar"; ValueType: string; ValueName: "Icon"; ValueData: "shell32.dll,176"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\MediaConverterPro\shell\00donar\command"; ValueType: string; ValueName: ""; ValueData: "cmd.exe /c start https://www.paypal.com/donate/?hosted_button_id=TG99EUMZWEE2G"; Flags: uninsdeletekey

; *************** Para archivos M4A ***************
Root: HKCR; Subkey: "SystemFileAssociations\.m4a\shell\MediaConverterPro"; ValueType: string; ValueName: "MUIVerb"; ValueData: "MediaConverter Pro"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.m4a\shell\MediaConverterPro"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Flags: uninsdeletekey  
Root: HKCR; Subkey: "SystemFileAssociations\.m4a\shell\MediaConverterPro"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\icono.ico"; Flags: uninsdeletekey
; Subcomandos para M4A
Root: HKCR; Subkey: "SystemFileAssociations\.m4a\shell\MediaConverterPro\shell\convertmp3"; ValueType: string; ValueName: "MUIVerb"; ValueData: "Convertir a MP3"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.m4a\shell\MediaConverterPro\shell\convertmp3\command"; ValueType: string; ValueName: ""; ValueData: "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\convert_m4a_to_mp3.ps1"" ""%1"""; Flags: uninsdeletekey
; ---- link donacion --
Root: HKCR; Subkey: "SystemFileAssociations\.m4a\shell\MediaConverterPro\shell\00donar"; ValueType: string; ValueName: "MUIVerb"; ValueData: "{cm:DonateText}"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.m4a\shell\MediaConverterPro\shell\00donar"; ValueType: string; ValueName: "Icon"; ValueData: "shell32.dll,176"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.m4a\shell\MediaConverterPro\shell\00donar\command"; ValueType: string; ValueName: ""; ValueData: "cmd.exe /c start https://www.paypal.com/donate/?hosted_button_id=TG99EUMZWEE2G"; Flags: uninsdeletekey

; *************** Para archivos WAV ***************
Root: HKCR; Subkey: "SystemFileAssociations\.wav\shell\MediaConverterPro"; ValueType: string; ValueName: "MUIVerb"; ValueData: "MediaConverter Pro"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.wav\shell\MediaConverterPro"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.wav\shell\MediaConverterPro"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\icono.ico"; Flags: uninsdeletekey
; Subcomandos para WAV 
Root: HKCR; Subkey: "SystemFileAssociations\.wav\shell\MediaConverterPro\shell\convertmp3"; ValueType: string; ValueName: "MUIVerb"; ValueData: "Convertir a MP3"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.wav\shell\MediaConverterPro\shell\convertmp3\command"; ValueType: string; ValueName: ""; ValueData: "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\convert_wav_to_mp3.ps1"" ""%1"""; Flags: uninsdeletekey
; ---- link donacion --
Root: HKCR; Subkey: "SystemFileAssociations\.wav\shell\MediaConverterPro\shell\00donar"; ValueType: string; ValueName: "MUIVerb"; ValueData: "{cm:DonateText}"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.wav\shell\MediaConverterPro\shell\00donar"; ValueType: string; ValueName: "Icon"; ValueData: "shell32.dll,176"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.wav\shell\MediaConverterPro\shell\00donar\command"; ValueType: string; ValueName: ""; ValueData: "cmd.exe /c start https://www.paypal.com/donate/?hosted_button_id=TG99EUMZWEE2G"; Flags: uninsdeletekey

; *************** Para archivos MP3 ***************
Root: HKCR; Subkey: "SystemFileAssociations\.mp3\shell\MediaConverterPro"; ValueType: string; ValueName: "MUIVerb"; ValueData: "MediaConverter Pro"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp3\shell\MediaConverterPro"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp3\shell\MediaConverterPro"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\icono.ico"; Flags: uninsdeletekey
; Subcomandos para MP3
Root: HKCR; Subkey: "SystemFileAssociations\.mp3\shell\MediaConverterPro\shell\convertwav"; ValueType: string; ValueName: "MUIVerb"; ValueData: "Convertir a WAV"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp3\shell\MediaConverterPro\shell\convertwav\command"; ValueType: string; ValueName: ""; ValueData: "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\convert_mp3_to_wav.ps1"" ""%1"""; Flags: uninsdeletekey
; ---- link donacion --
Root: HKCR; Subkey: "SystemFileAssociations\.mp3\shell\MediaConverterPro\shell\00donar"; ValueType: string; ValueName: "MUIVerb"; ValueData: "{cm:DonateText}"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp3\shell\MediaConverterPro\shell\00donar"; ValueType: string; ValueName: "Icon"; ValueData: "shell32.dll,176"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp3\shell\MediaConverterPro\shell\00donar\command"; ValueType: string; ValueName: ""; ValueData: "cmd.exe /c start https://www.paypal.com/donate/?hosted_button_id=TG99EUMZWEE2G"; Flags: uninsdeletekey

; *************** Para archivos MKV ***************
Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro"; ValueType: string; ValueName: "MUIVerb"; ValueData: "MediaConverter Pro"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\icono.ico"; Flags: uninsdeletekey
; Subcomandos para MKV
Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro\shell\converth264"; ValueType: string; ValueName: "MUIVerb"; ValueData: "Comprimir a MP4 (H.264)"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro\shell\converth264\command"; ValueType: string; ValueName: ""; ValueData: "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\convert_mkv_to_mp4_h264.ps1"" ""%1"""; Flags: uninsdeletekey

Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro\shell\converth265"; ValueType: string; ValueName: "MUIVerb"; ValueData: "Comprimir a MP4 (H.265)"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro\shell\converth265\command"; ValueType: string; ValueName: ""; ValueData: "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\convert_mkv_to_mp4_h265.ps1"" ""%1"""; Flags: uninsdeletekey

Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro\shell\convertmp3"; ValueType: string; ValueName: "MUIVerb"; ValueData: "Extraer audio a MP3"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro\shell\convertmp3\command"; ValueType: string; ValueName: ""; ValueData: "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\convert_mkv_to_mp3.ps1"" ""%1"""; Flags: uninsdeletekey

Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro\shell\convertwav"; ValueType: string; ValueName: "MUIVerb"; ValueData: "Extraer audio a WAV"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro\shell\convertwav\command"; ValueType: string; ValueName: ""; ValueData: "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\convert_mkv_to_wav.ps1"" ""%1"""; Flags: uninsdeletekey
; ---- link donacion --
Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro\shell\00donar"; ValueType: string; ValueName: "MUIVerb"; ValueData: "{cm:DonateText}"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro\shell\00donar"; ValueType: string; ValueName: "Icon"; ValueData: "shell32.dll,176"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mkv\shell\MediaConverterPro\shell\00donar\command"; ValueType: string; ValueName: ""; ValueData: "cmd.exe /c start https://www.paypal.com/donate/?hosted_button_id=TG99EUMZWEE2G"; Flags: uninsdeletekey


[Icons]
Name: "{group}\MediaConverter Pro"; Filename: "{app}\bin\ffmpeg.exe"; IconFilename: "{app}\bin\ffmpeg.exe"
Name: "{group}\Uninstall MediaConverter Pro"; Filename: "{uninstallexe}"

[Run]
Filename: "{app}\bin\ffmpeg.exe"; Parameters: "-version"; StatusMsg: "Checking FFmpeg..."; Flags: runhidden
Filename: "https://www.discovirtual.es/"; Description: "Visit support website"; Flags: postinstall shellexec unchecked

; [UninstallRun]
; Filename: "{app}\bin\ffmpeg.exe"; Parameters: "-version"; Flags: runhidden

[Code]
function InitializeSetup(): Boolean;
begin
  Result := True;
  // Verificar si .NET Framework está instalado (opcional)
  // if not IsDotNetInstalled then...
end;