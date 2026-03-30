#define MyAppName "Forensic Accounting_Fraud_Detector"
#define MyAppVersion "2.0"
#define MyAppPublisher "Sendyowa Vincent Andrew"
#define MyAppExName "Forensic Accounting_Fraud_Detector_v2.0.exe"

[Setup]
AppId={{6f04c49a-83f1-4985-a608-386d36255af5}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\{#MyAppName}
UninstallDisplayIcon={app}\{#MyAppExName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=C:\Users\SEND DFIS\Desktop\Installer
OutputBaseFilename=Forensic_Accounting_Setup
SetupIconFile=C:\Users\SEND DFIS\acc1.ico
SolidCompression=yes
WizardStyle=modern

[Files]
Source: "C:\Users\SEND DFIS\Desktop\Forensic Accounting_Fraud_Detector\Forensic Accounting_Fraud_Detector_v2.0.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\SEND DFIS\Desktop\guide\sample_data1.csv"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\SEND DFIS\Desktop\guide\sample_data2.csv"; DestDir: "{app}"; Flags: ignoreversion

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts"

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExName}"; Description: "Launch {#MyAppName}"; Flags: postinstall nowait skipifsilent