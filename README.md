# A PowerShell Script To Automate the Focus Assist Functionality 🔕

This script helps you stay in control of your Windows notifications. You can queue, manage, and release toast notifications at will.

<img width="1911" height="524" alt="Screenshot 2025-08-22 100112" src="https://github.com/user-attachments/assets/c3742c9c-fd6f-4ea9-8bac-7c57f093599b" />



# 1. The Problem

Constant notification interruptions during deep work. <br>
Missing important notifications when in Do Not Disturb. <br>
No native Windows solution for smart notification management. <br>
Developers/admins losing focus during critical tasks. <br>

# 2. The Solution

Queue Control: Hold notifications until you're ready. <br>
Batch Release: Review and release notifications in batches. <br>
Focus Sessions: Set time-based focus periods.<br>
Smart Filtering: Prioritize critical system alerts.<br>

# 3. Quick Start
Prerequisites

Windows 10/11 <br>
PowerShell 5.1 or 7.x <br>
Administrator privileges (recommended)


# Download and run
git clone https://github.com/Baye8946/FocusModeScript

cd FocusMode <br>
.\FocusMode.ps1 -Help <br>

 Start focus mode (queue all notifications) <br>
.\FocusMode.ps1 -Start <br>

 Release queued notifications <br>
.\FocusMode.ps1 -Release <br>

 Focus for 2 hours then auto-release <br>
.\FocusMode.ps1 -FocusTime 120 <br>

# 4. Detailed Command Reference
Core Commands

. "C:\MockADLab\Focus Assist Script for Win 10&11.ps1" -EnableFocus

| Id      |   Name      |   PSJobTypeName |  State   |  HasMoreData  |   Location    |         Command | <br>
|:------  |  : ------:  |   :------:      | :-------:| :------:      | :------:      |     -------:    | <br>
|1        |  Job1       |   BackgroundJob |  Running |      True     |   localhost   |         …       | <br>

Focus mode enabled. Notifications from Slack,MicrosoftTeams,Chrome are being queued. <br>
Run script with -DisableFocus to release notifications.<br>

PS C:\Windows\System32> . 'C:\MockADLab\Focus Assist Script for Win 10&11.ps1' -DisableFocus <br>
Notification Summary:<br>
[2025-08-22 12:13:53] Slack: Sample notification from Slack <br>
Focus mode disabled. All queued notifications released. <br>


# 5. PowerShell-Specific Details
Execution Policy <br>

Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser <br>

Compatibility-- PowerShell 5.1 and PowerShell 7.x <br>

Features-- Basic queuing, advanced filtering, auto-scheduling. <br>

Required Modules/Dependencies <br>

- Built-in Windows APIs (no external modules required)

# 6. Advanced Usage
Integration Examples

- Task Scheduler integration
- IDE/Editor plugins
- Batch scripts for development workflows
- System monitoring integration

Configuration

- Config file location and options
- Customizing notification priorities
- Setting up automated schedules

# 7. Troubleshooting
Common Issues

"Access Denied" errors → Run as Administrator. <br>
Notifications still showing → Check Windows Focus Assist settings. <br>
Queue not working → Verify Windows version compatibility. <br>

Logging and Debugging

- Log file locations
- Verbose mode options
- How to report issues

# 8. Technical Details
How It Works

- Windows Registry modifications
- WinRT API interactions
- Focus Assist integration

# File Structure

FocusMode/
├── FocusMode.ps1          # Main script
├── README.md              # This file
├── LICENSE                # License information
└── docs/                  # Additional documentation

# 9. Footer

Author
Alfa Baye

Acknowledgments
Windows Toast Notification APIs <br>
PowerShell community resources <br>









