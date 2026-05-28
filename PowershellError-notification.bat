@echo off
echo Welcome
powershell -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.NotifyIcon]::new().BalloonTipIcon = 'Info'; $notify = New-Object System.Windows.Forms.NotifyIcon; $notify.Icon = [System.Drawing.SystemIcons]::Error; $notify.Visible = $true; $notify.ShowBalloonTip(5000,'Exemple','Error TEST',[System.Windows.Forms.ToolTipIcon]::Info); Start-Sleep -Seconds 6; $notify.Dispose()"
pause