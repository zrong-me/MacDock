#define MyAppName "MacDock"
#ifndef AppVersion
  #define AppVersion "0.8.7"
#endif

[Setup]
SetupIconFile=..\assets\macdock.ico
AppId={{9E3E76A1-4C52-4E3F-AC90-72D9C2F6A0B1}
AppName={#MyAppName}
AppVersion={#AppVersion}
AppPublisher=Jayson Christopher Lim
AppPublisherURL=https://github.com/zrong-me/MacDock
DefaultDirName={autopf}\MacDock
DefaultGroupName=MacDock
DisableProgramGroupPage=yes
OutputDir=..\dist
OutputBaseFilename=MacDock-Setup-{#AppVersion}
UninstallDisplayIcon={app}\macdock.exe
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin
PrivilegesRequiredOverridesAllowed=dialog
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
RestartApplications=no
Uninstallable=yes

[Tasks]
Name: "autostart"; Description: "Start MacDock automatically when I sign in"; Flags: unchecked
Name: "desktopicon"; Description: "Create a Desktop shortcut"; Flags: unchecked

[Files]
Source: "..\assets\macdock.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\target\release\macdock.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\tools\MacDock-Control.ps1"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\README.md"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\MacDock"; Filename: "{sys}\WindowsPowerShell\v1.0\powershell.exe"; Parameters: "-NoProfile -STA -WindowStyle Hidden -ExecutionPolicy Bypass -File ""{app}\MacDock-Control.ps1"""; WorkingDir: "{app}"; IconFilename: "{app}\macdock.ico"
Name: "{autodesktop}\MacDock"; Filename: "{sys}\WindowsPowerShell\v1.0\powershell.exe"; Parameters: "-NoProfile -STA -WindowStyle Hidden -ExecutionPolicy Bypass -File ""{app}\MacDock-Control.ps1"""; WorkingDir: "{app}"; IconFilename: "{app}\macdock.ico"; Tasks: desktopicon
[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "MacDock"; ValueData: """{app}\macdock.exe"""; Tasks: autostart; Flags: uninsdeletevalue

[Run]
Filename: "{app}\macdock.exe"; Description: "Launch MacDock now"; Flags: postinstall nowait skipifsilent

[UninstallRun]
Filename: "{sys}\WindowsPowerShell\v1.0\powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -File ""{app}\MacDock-Control.ps1"" -Action Stop"; Flags: runhidden waituntilterminated; RunOnceId: "StopMacDock"; StatusMsg: "Closing MacDock..."




