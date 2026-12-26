; Blackboard Sorter (Java edition) - Windows installer.
; Wraps the folder made by jpackage (build\image\Blackboard Sorter) into one setup file.
; Built automatically by .github/workflows/build.yml; see README.md to build it yourself.

#define AppName      "Blackboard Sorter"
; what the app was called up to version 1.2.0; AppId stays the same, so this installs as an update of it
#define OldName      "KFUPM Sorter Desktop"
#define AppExe       "Blackboard Sorter.exe"
#define AppVersion   "1.3.0"
#define AppPublisher "Blackboard Sorter (student project)"
#define AppURL       "https://github.com/kal429/kfupm-sorter-windows-mac"

[Setup]
AppId={{B6E1B0B2-5C47-4E11-9C1B-7A7C2D4A9E31}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL={#AppURL}/issues
AppUpdatesURL={#AppURL}/releases/latest
; per-user install: no administrator rights needed
PrivilegesRequired=lowest
DefaultDirName={localappdata}\Programs\{#AppName}
; an update from the old name moves to the folder with the new name
UsePreviousAppDir=no
DisableProgramGroupPage=yes
DisableDirPage=yes
OutputDir=..\build\installer
OutputBaseFilename=Blackboard-Sorter-Windows-Setup
SetupIconFile=app.ico
UninstallDisplayIcon={app}\{#AppExe}
UninstallDisplayName={#AppName}
WizardStyle=modern
WizardImageFile=wizard-large.bmp
WizardSmallImageFile=wizard-small.bmp
Compression=lzma2/max
SolidCompression=yes
CloseApplications=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Shortcuts:"; Flags: unchecked

[InstallDelete]
; the program and shortcuts under the old name (settings are kept)
Type: filesandordirs; Name: "{localappdata}\Programs\{#OldName}"
Type: files; Name: "{userprograms}\{#OldName}.lnk"
Type: files; Name: "{userdesktop}\{#OldName}.lnk"

[Files]
Source: "..\build\image\{#AppName}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{userprograms}\{#AppName}"; Filename: "{app}\{#AppExe}"; Comment: "Pick your courses and keep Downloads sorted"
Name: "{userdesktop}\{#AppName}";  Filename: "{app}\{#AppExe}"; Tasks: desktopicon

[Run]
; automatic sorting was on under the old name: carry on, and replace the old sign-in launcher
Filename: "{app}\{#AppExe}"; Parameters: "--background"; Flags: nowait runhidden; Check: HadOldLauncher
Filename: "{app}\{#AppExe}"; Description: "Open {#AppName} now"; Flags: postinstall nowait skipifsilent

[UninstallRun]
; stop the background sorter so its files can be removed
Filename: "{sys}\taskkill.exe"; Parameters: "/F /IM ""{#AppExe}"""; Flags: runhidden; RunOnceId: "StopSorter"

[UninstallDelete]
; the sign-in launcher, settings and log. Your sorted files are never touched.
Type: files; Name: "{userstartup}\{#AppName}.vbs"
Type: filesandordirs; Name: "{userappdata}\{#AppName}"
Type: files; Name: "{userstartup}\{#OldName}.vbs"
Type: filesandordirs; Name: "{userappdata}\{#OldName}"

[Code]
function HadOldLauncher: Boolean;
begin
  Result := FileExists(ExpandConstant('{userstartup}\{#OldName}.vbs'));
end;

{ Stops the app under its old name, so its folder can be removed. }
function PrepareToInstall(var NeedsRestart: Boolean): String;
var
  Code: Integer;
begin
  Result := '';
  if DirExists(ExpandConstant('{localappdata}\Programs\{#OldName}')) then
  begin
    Exec(ExpandConstant('{sys}\taskkill.exe'), '/F /IM "{#OldName}.exe"', '', SW_HIDE, ewWaitUntilTerminated, Code);
    Sleep(1000);
  end;
end;
