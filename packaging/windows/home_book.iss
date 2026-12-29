; Inno Setup script for Home Book Windows Desktop Installer
; Compile on Windows with: iscc packaging\windows\home_book.iss

[Setup]
AppName=Home Book
AppVersion=1.0.0
AppPublisher=Home Book
DefaultDirName={autopf}\Home Book
DefaultGroupName=Home Book
OutputDir=..\..\build\windows\installer
OutputBaseFilename=HomeBook-Setup-x64
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=lowest

[Files]
Source: "..\..\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Home Book"; Filename: "{app}\home_book.exe"
Name: "{autodesktop}\Home Book"; Filename: "{app}\home_book.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a &desktop icon"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\home_book.exe"; Description: "Launch Home Book"; Flags: nowait postinstall skipifsilent
