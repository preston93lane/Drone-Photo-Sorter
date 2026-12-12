; Windows installer for Drone Pitch Sorter (built by CI with Inno Setup).
; Installs per-user into %LOCALAPPDATA%\Programs\Drone Pitch Sorter, so no admin
; rights are needed, the folder is outside OneDrive, and the app can update itself.

#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif

[Setup]
AppId={{6F2B8E1C-4A7D-4C2B-9E61-3D5A7C9B1F24}
AppName=Drone Pitch Sorter
AppVersion={#AppVersion}
AppPublisher=Drone Pitch Sorter
DefaultDirName={localappdata}\Programs\Drone Pitch Sorter
DefaultGroupName=Drone Pitch Sorter
DisableProgramGroupPage=yes
DisableDirPage=yes
PrivilegesRequired=lowest
OutputDir=..\dist
OutputBaseFilename=DronePitchSorterSetup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
UninstallDisplayIcon={app}\DronePitchSorter.exe
UninstallDisplayName=Drone Pitch Sorter
CloseApplications=yes

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Shortcuts:"

[Files]
Source: "..\dist\DronePitchSorter.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{userprograms}\Drone Pitch Sorter"; Filename: "{app}\DronePitchSorter.exe"
Name: "{userdesktop}\Drone Pitch Sorter"; Filename: "{app}\DronePitchSorter.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\DronePitchSorter.exe"; Description: "Open Drone Pitch Sorter now"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
; Leftovers from self-updates. Your categories.json settings are removed only if
; you delete the folder yourself.
Type: files; Name: "{app}\DronePitchSorter.old.exe"
