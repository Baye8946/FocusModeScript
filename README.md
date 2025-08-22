# A PowerShell Script To Automate the Focus Assist Functionality 🔕

This script helps you stay in control of your Windows notifications. You can queue, manage, and release toast notifications at will.

<img width="1911" height="524" alt="Screenshot 2025-08-22 100112" src="https://github.com/user-attachments/assets/c3742c9c-fd6f-4ea9-8bac-7c57f093599b" />

[![PowerShell 5.1+](badge)] [![Windows 10/11](badge)] [![License](badge)]

# 1. The Problem

Constant notification interruptions during deep work.
Missing important notifications when in Do Not Disturb.
No native Windows solution for smart notification management.
Developers/admins losing focus during critical tasks.

# 2. The Solution

Queue Control: Hold notifications until you're ready.
Batch Release: Review and release notifications in batches.
Focus Sessions: Set time-based focus periods.
Smart Filtering: Prioritize critical system alerts.

# 3. Quick Start
Prerequisites

Windows 10/11
PowerShell 5.1 or 7.x
Administrator privileges (recommended)


# Download and run
git clone https://github.com/Baye8946/FocusModeScript

cd FocusMode
.\FocusMode.ps1 -Help

 Start focus mode (queue all notifications)
.\FocusMode.ps1 -Start

 Release queued notifications
.\FocusMode.ps1 -Release

 Focus for 2 hours then auto-release
.\FocusMode.ps1 -FocusTime 120

# 4. Detailed Command Reference
Core Commands

. "C:\MockADLab\Focus Assist Script for Win 10&11.ps1" -EnableFocus

Id     Name            PSJobTypeName   State         HasMoreData     Location             Command
--     ----            -------------   -----         -----------     --------             -------
1      Job1            BackgroundJob   Running       True            localhost            …
Focus mode enabled. Notifications from Slack,MicrosoftTeams,Chrome are being queued.
Run script with -DisableFocus to release notifications.

PS C:\Windows\System32> . 'C:\MockADLab\Focus Assist Script for Win 10&11.ps1' -DisableFocus
Notification Summary:
[2025-08-22 12:13:53] Slack: Sample notification from Slack
Focus mode disabled. All queued notifications released.


# 5. PowerShell-Specific Details
Execution Policy

Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

Compatibility-- PowerShell 5.1 and PowerShell 7.x

Features-- Basic queuing, advanced filtering, auto-scheduling.

Required Modules/Dependencies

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

"Access Denied" errors → Run as Administrator
Notifications still showing → Check Windows Focus Assist settings
Queue not working → Verify Windows version compatibility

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
License
MIT License - see LICENSE file
Author
Alfa Baye

Acknowledgments
Windows Toast Notification APIs
PowerShell community resources

Changelog
Link to CHANGELOG.md or releases page







