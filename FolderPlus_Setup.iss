[Setup]
AppName=Mitraphix Folder+
AppVersion=1.3.1
AppPublisher=Mitraphix Design
AppPublisherURL=https://github.com/mitraphix/Mitraphix-FolderPlus
DefaultDirName={autopf}\Mitraphix Folder+
DefaultGroupName=Mitraphix Folder+
AllowNoIcons=yes
OutputDir=Output
OutputBaseFilename=Mitraphix_FolderPlus_Setup_v1.3.1
SetupIconFile="C:\Users\Suman Mitra\SM_Tools\Windows_Apps\Folder Plus\logo.ico"
; This line ensures the icon appears in the Add/Remove Programs list
UninstallDisplayIcon={app}\logo.ico
Compression=lzma
SolidCompression=yes
PrivilegesRequired=admin
ArchitecturesInstallIn64BitMode=x64os
DisableProgramGroupPage=yes

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[InstallDelete]
Type: filesandordirs; Name: "{app}\*"

[Files]
Source: "C:\Users\Suman Mitra\SM_Tools\Windows_Apps\Folder Plus\bin\Release\FolderPlus.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\Suman Mitra\SM_Tools\Windows_Apps\Folder Plus\logo.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Mitraphix Folder+"; Filename: "{app}\FolderPlus.exe"; IconFilename: "{app}\logo.ico"
Name: "{autodesktop}\Mitraphix Folder+"; Filename: "{app}\FolderPlus.exe"; Tasks: desktopicon; IconFilename: "{app}\logo.ico"
Name: "{autostartup}\Mitraphix Folder+"; Filename: "{app}\FolderPlus.exe"; Parameters: "-tray"

[Registry]
; --- Folder+ Direct Directory Menu ---
Root: HKCR; Subkey: "Directory\shell\MitraphixFolderPlus"; ValueType: string; ValueData: "Folder+	Ctrl+Shift+F"; Flags: uninsdeletekey
Root: HKCR; Subkey: "Directory\shell\MitraphixFolderPlus"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\logo.ico"
Root: HKCR; Subkey: "Directory\shell\MitraphixFolderPlus"; ValueType: string; ValueName: "NoWorkingDirectory"; ValueData: ""
Root: HKCR; Subkey: "Directory\shell\MitraphixFolderPlus\command"; ValueType: string; ValueData: """{app}\FolderPlus.exe"" ""%1"""

; --- Folder+ Background Menu ---
Root: HKCR; Subkey: "Directory\Background\shell\MitraphixFolderPlusDesktop"; ValueType: string; ValueData: "Folder+	Ctrl+Shift+F"; Flags: uninsdeletekey
Root: HKCR; Subkey: "Directory\Background\shell\MitraphixFolderPlusDesktop"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\logo.ico"
Root: HKCR; Subkey: "Directory\Background\shell\MitraphixFolderPlusDesktop"; ValueType: string; ValueName: "NoWorkingDirectory"; ValueData: ""
Root: HKCR; Subkey: "Directory\Background\shell\MitraphixFolderPlusDesktop\command"; ValueType: string; ValueData: """{app}\FolderPlus.exe"" ""%V"""

; --- Mitraphix New+ Direct Directory Menu ---
Root: HKCR; Subkey: "Directory\shell\MitraphixNewPlus"; ValueType: string; ValueData: "New+	Ctrl+Shift+D"; Flags: uninsdeletekey
Root: HKCR; Subkey: "Directory\shell\MitraphixNewPlus"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\logo.ico"
Root: HKCR; Subkey: "Directory\shell\MitraphixNewPlus"; ValueType: string; ValueName: "NoWorkingDirectory"; ValueData: ""
Root: HKCR; Subkey: "Directory\shell\MitraphixNewPlus\command"; ValueType: string; ValueData: """{app}\FolderPlus.exe"" -newplus ""%1"""

; --- Mitraphix New+ Background Menu ---
Root: HKCR; Subkey: "Directory\Background\shell\MitraphixNewPlusDesktop"; ValueType: string; ValueData: "New+	Ctrl+Shift+D"; Flags: uninsdeletekey
Root: HKCR; Subkey: "Directory\Background\shell\MitraphixNewPlusDesktop"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\logo.ico"
Root: HKCR; Subkey: "Directory\Background\shell\MitraphixNewPlusDesktop"; ValueType: string; ValueName: "NoWorkingDirectory"; ValueData: ""
Root: HKCR; Subkey: "Directory\Background\shell\MitraphixNewPlusDesktop\command"; ValueType: string; ValueData: """{app}\FolderPlus.exe"" -newplus ""%V"""

[Run]
Filename: "{app}\FolderPlus.exe"; Parameters: "-tray"; Description: "Start Folder+ Background Service"; Flags: nowait postinstall skipifsilent