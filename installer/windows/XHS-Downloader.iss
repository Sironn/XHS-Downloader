; XHS-Downloader Windows 安装包（Inno Setup 6）
; 用法：ISCC.exe /DAppVersion=2.9 installer\windows\XHS-Downloader.iss

#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif

#define AppName "XHS-Downloader"
#define AppPublisher "Sironn"
#define AppExeName "XHS-Downloader-GUI.exe"
#define AppSourceDir "..\..\dist\XHS-Downloader"
#define AppOutputDir "..\..\dist"
#define AppIcon "..\..\static\XHS-Downloader.ico"

[Setup]
AppId={{7F4C9D2A-3B8E-4E56-A1C2-D9F0B7E6A513}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={localappdata}\Programs\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir={#AppOutputDir}
OutputBaseFilename=XHS-Downloader-v{#AppVersion}-Windows-x64-Setup
SetupIconFile={#AppIcon}
UninstallDisplayIcon={app}\{#AppExeName}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#AppSourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExeName}"
Name: "{group}\{cm:UninstallProgram,{#AppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExeName}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent
