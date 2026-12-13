; ClaudeTray installer. Build: python build.py, then ISCC installer.iss -> dist\ClaudeTraySetup.exe
#define AppVersion "1.1.0"

[Setup]
AppId={{6F3C2B1E-8C4D-4E7A-9B2F-C1A7D5E9F0B3}
AppName=ClaudeTray
AppVersion={#AppVersion}
AppPublisher=VARO Industries
AppPublisherURL=https://varo.industries/apps
AppSupportURL=https://varo.industries/tools/claudetray
DefaultDirName={localappdata}\Programs\ClaudeTray
DefaultGroupName=ClaudeTray
DisableProgramGroupPage=yes
; Per-user install: no UAC prompt, matches the HKCU Run key the app uses.
PrivilegesRequired=lowest
OutputDir=dist
OutputBaseFilename=ClaudeTraySetup
SetupIconFile=assets\icon.ico
UninstallDisplayIcon={app}\ClaudeTray.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
CloseApplications=force

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "dist\ClaudeTray.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\ClaudeTray"; Filename: "{app}\ClaudeTray.exe"
Name: "{autodesktop}\ClaudeTray"; Filename: "{app}\ClaudeTray.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\ClaudeTray.exe"; Description: "{cm:LaunchProgram,ClaudeTray}"; Flags: nowait postinstall skipifsilent

[UninstallRun]
Filename: "{sys}\taskkill.exe"; Parameters: "/F /IM ClaudeTray.exe"; Flags: runhidden; RunOnceId: "KillClaudeTray"

[Registry]
; Remove the run-on-startup entry the app may have written.
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueName: "ClaudeTray"; Flags: dontcreatekey uninsdeletevalue

#include "branding\varo-branding.iss"
