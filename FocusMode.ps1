# Focus Assist Script for Win 10&11
# Purpose: Intercept and queue notifications from Slack, MSTeams, and Chrome while in Focus mode. Then release them chronologically when disabled
# Parameters: -EnableFocus -DisableFocus
# Compatibility: PowerShell 5.1 and 7.x
# Uses BurntToast for notifications; fails back to console if unavailable

param (
    [switch]$EnableFocus,
    [switch]$DisableFocus
)

# Configuration

$logFile = "C:\Logs\FocusMode_$(Get-Date -Format 'yyyyMMdd').log"
$queueFile = "C:\Logs\NotificationQueue.json"
$targetApps = @(
    "Slack",
    "MicrosoftTeams",
    "Chrome"
)

# Log functions
function Write-Log {
    param ($Message)
    $logDir = "C:\Logs"
    if (-not (Test-Path -Path $logDir)) {
        New-Item -Path $logDir -ItemType Directory -Force | Out-Null
    }
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "$timestamp - $Message" | Out-File -FilePath $logFile -Append -ErrorAction SilentlyContinue
}

# Initialize Notification Queue
function Initialize-NotificationQueue {
    if (-not (Test-Path -Path $queueFile)) {
        @() | ConvertTo-Json | Set-Content -Path $queueFile -Force
    }
    Write-Log "Initialized notification queue at $queueFile"
}

# Enable Focus Assist
function Enable-FocusAssist {
    try {
        Write-Log "Enabling Focus Assist (Priority Only)"
        $regPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\`$`$windows.data.notifications.quiethourssettings"
        if (-not (Test-Path -Path $regPath)) {
            New-Item -Path $regPath -Force | Out-Null
        }
        Set-ItemProperty -Path $regPath -Name "QuietHoursProfile" -Value "PriorityOnly" -ErrorAction Stop
        Write-Log "Focus Assist set to Priority Only"
    }
    catch {
        Write-Log "Error enabling Focus Assist: $_"
        throw $_
    }
}

# Disable Focus Assist
function Disable-FocusAssist {
    try {
        Write-Log "Disabling Focus Assist"
        $regPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\`$`$windows.data.notifications.quiethourssettings"
        Set-ItemProperty -Path $regPath -Name "QuietHoursProfile" -Value "Off" -ErrorAction Stop
        Write-Log "Focus Assist turned off"
    }
    catch {
        Write-Log "Error disabling Focus Assist: $_"
        throw $_
    }
}

# Verify and Import BurntToast
function Initialize-BurntToast {
    try {
        if (Get-Module -Name BurntToast -ListAvailable) {
            Import-Module -Name BurntToast -Force -ErrorAction Stop
            Write-Log "Imported BurntToast Module"
            return $true
        } else {
            Write-Log "BurntToast module not found. Falling back to console output."
            Write-Host "Warning: BurntToast module not found. Notifications will be output to console." -ForegroundColor Yellow
            return $false
        }
    }
    catch {
        Write-Log "Error importing BurntToast module: $_"
        Write-Host "Warning: Failed to import BurntToast module. Falling back to console output." -ForegroundColor Yellow
        return $false
    }
}


# Capture and Queue Notifications (Placeholder) 
function Start-NotificationMonitoring {
    try {
        Write-Log "Starting notification monitoring for apps: $($targetApps -join ', ')"
        $outputFile = "C:\Logs\Notifications.txt"
        Start-Job -ScriptBlock {
            param ($outputFile)
            Start-Process -FilePath "C:\Scripts\NotificationListener.exe" -ArgumentList $outputFile -NoNewWindow -RedirectStandardOutput $outputFile
        } -ArgumentList $outputFile
        # Check output file periodically (simplified example)
        Start-Sleep -Seconds 5
        if (Test-Path $outputFile) {
            $notifications = Get-Content $outputFile
            foreach ($line in $notifications) {
                if ($line -match "AppId: (.*?), Content: (.*?), Time: (.*)") {
                    $appId = $matches[1]
                    if ($targetApps -contains ($appId -split '\.')[-1]) {
                        $queuedNotification = [PSCustomObject]@{
                            AppName   = $appId
                            Content   = $matches[2]
                            Timestamp = $matches[3]
                        }
                        Add-NotificationToQueue -Notification $queuedNotification
                    }
                }
            }
        }
        # Simulate for testing
        $simulatedNotification = [PSCustomObject]@{
            AppName   = $targetApps[0]
            Content   = "Sample notification from $($targetApps[0])"
            Timestamp = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
        }
        Add-NotificationToQueue -Notification $simulatedNotification
    } catch {
        Write-Log "Error in notification monitoring: $_"
        throw $_
    }
}

# Add Notification to Queue
function Add-NotificationToQueue {
    param ($Notification)
    try {
        $queue = if (Test-Path -Path $queueFile) { Get-Content -Path $queueFile -Raw | ConvertFrom-Json } else { @() }
        $queue += $Notification
        $queue | ConvertTo-Json -Depth 10 | Set-Content -Path $queueFile -Force
        Write-Log "Queued notification from $($Notification.AppName) at $($Notification.Timestamp)"
    }
    catch {
        Write-Log "Error queuing notification: $_"
        throw $_
    }
}

# Release Queued Notifications
function Release-Notifications {
    try {
        if (-not (Test-Path -Path $queueFile)) {
            Write-Log "No queued notifications found"
            Write-Host "No queued notifications found." -ForegroundColor Yellow
            return
        }
        $queuedNotifications = Get-Content -Path $queueFile -Raw | ConvertFrom-Json
        if ($queuedNotifications.Count -eq 0) {
            Write-Log "Notification queue is empty"
            Write-Host "Notification queue is empty." -ForegroundColor Yellow
            return
        }

        Write-Log "Releasing $($queuedNotifications.Count) queued notifications"
        Write-Host "Notification Summary:" -ForegroundColor Green
        $burntToastAvailable = Initialize-BurntToast
        foreach ($notification in $queuedNotifications | Sort-Object Timestamp) {
            Write-Host "[$($notification.Timestamp)] $($notification.AppName): $($notification.Content)"
            if ($burntToastAvailable) {
                try {
                    New-BurntToastNotification -Text $notification.AppName, $notification.Content -ErrorAction Stop
                    Write-Log "Released notification from $($notification.AppName) at $($notification.Timestamp)"
                } catch {
                    Write-Log "Error releasing notification from $($notification.AppName) with BurntToast: $_"
                    Write-Host "[$($notification.Timestamp)] $($notification.AppName): $($notification.Content)" -ForegroundColor Yellow
                }
            } else {
                Write-Log "BurntToast not available. Notification output to console: $($notification.AppName) at $($notification.Timestamp)"
                Write-Host "[$($notification.Timestamp)] $($notification.AppName): $($notification.Content)" -ForegroundColor Yellow
            }
        }
        Remove-Item -Path $queueFile -Force -ErrorAction SilentlyContinue
        Write-Log "Cleared notification queue"
    } catch {
        Write-Log "Error releasing notifications: $_"
        throw $_
    }
}


# Main script

try {
    Write-Log "Starting Focus mode script with parameters: EnableFocus=$EnableFocus, DisableFocus=$DisableFocus"

    # Initialize notification from queue
    Initialize-NotificationQueue

    if ($EnableFocus -and $DisableFocus) {
        Write-Log "Error: Cannot specify both -EnableFocus and -DisableFocus"
        Write-Host "Error: Specify either -EnableFocus or -DisableFocus, not both" -ForegroundColor Red
        exit 1
    }

    if ($EnableFocus) {
        Enable-FocusAssist
        Start-NotificationMonitoring
        Write-Host "Focus mode enabled. Notifications from $($targetApps -join ',') are being queued." -ForegroundColor Green
        Write-Host "Run script with -DisableFocus to release notifications."
    } elseif ($DisableFocus) {
        Disable-FocusAssist
        Release-Notifications
        Write-Host "Focus mode disabled. All queued notifications released." -ForegroundColor Green
        
    } else {
        Write-Log "No action specified. Use -EnableFocus or -DisableFocus"
        Write-Host "Usage: .\FocusMode.ps1 -EnableFocus or -DisableFocus" -ForegroundColor Yellow
    }
}
catch {
    Write-Log "Error in script: $_"
    Write-Host "Error: $_" -ForegroundColor Red
    exit 1
}
finally {
    Write-Log "Focus Mode script execution completed"
}