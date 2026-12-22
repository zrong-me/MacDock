param(
    [ValidateSet("UI","Run","Stop","Uninstall")]
    [string]$Action = "UI"
)

$ErrorActionPreference = "Stop"
$exe = Join-Path $PSScriptRoot "macdock.exe"
$uninstaller = Join-Path $PSScriptRoot "unins000.exe"
$runKey = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"

if (-not ("MacDockWindowApi" -as [type])) {
Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;

public static class MacDockWindowApi {
    public delegate bool EnumWindowsProc(IntPtr hWnd, IntPtr lParam);

    [DllImport("user32.dll")]
    public static extern bool EnumWindows(EnumWindowsProc callback, IntPtr lParam);

    [DllImport("user32.dll")]
    public static extern uint GetWindowThreadProcessId(IntPtr hWnd, out uint pid);

    [DllImport("user32.dll")]
    public static extern bool PostMessage(IntPtr hWnd, uint msg, IntPtr wp, IntPtr lp);

    public static int CloseWindowsForProcess(uint targetPid) {
        int count = 0;
        EnumWindows(delegate(IntPtr h, IntPtr l) {
            uint pid;
            GetWindowThreadProcessId(h, out pid);
            if (pid == targetPid && PostMessage(h, 0x0010, IntPtr.Zero, IntPtr.Zero))
                count++;
            return true;
        }, IntPtr.Zero);
        return count;
    }
}
"@
}

function Get-DockProcesses {
    @(Get-Process -Name macdock -ErrorAction SilentlyContinue)
}

function Start-Dock {
    if (!(Test-Path $exe)) { throw "macdock.exe not found." }
    if ((Get-DockProcesses).Count -eq 0) {
        Start-Process -FilePath $exe
    }
}

function Stop-Dock {
    $processes = Get-DockProcesses
    if ($processes.Count -eq 0) { return $true }

    foreach ($p in $processes) {
        [void][MacDockWindowApi]::CloseWindowsForProcess([uint32]$p.Id)
    }

    for ($i = 0; $i -lt 50; $i++) {
        Start-Sleep -Milliseconds 100
        if ((Get-DockProcesses).Count -eq 0) { return $true }
    }
    return $false
}

function Get-AutoStart {
    try {
        $v = (Get-ItemProperty $runKey -Name MacDock -ErrorAction Stop).MacDock
        return ($v -match [regex]::Escape($exe))
    } catch { return $false }
}

function Set-AutoStart([bool]$enabled) {
    if ($enabled) {
        if (!(Test-Path $runKey)) {
            New-Item $runKey -Force | Out-Null
        }
        Set-ItemProperty $runKey -Name MacDock -Value ('"{0}"' -f $exe)
    } else {
        Remove-ItemProperty $runKey -Name MacDock -ErrorAction SilentlyContinue
    }
}

if ($Action -eq "Run") { Start-Dock; exit }
if ($Action -eq "Stop") {
    if (!(Stop-Dock)) { throw "MacDock did not close normally." }
    exit
}
if ($Action -eq "Uninstall") {
    [void](Stop-Dock)
    if (Test-Path $uninstaller) {
        Start-Process $uninstaller -Verb RunAs
    } else { throw "Uninstaller not found." }
    exit
}

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$form = New-Object Windows.Forms.Form
$form.Text = "MacDock Control Center"
$form.StartPosition = "CenterScreen"
$form.Size = New-Object Drawing.Size(440,300)
$form.MaximizeBox = $false
$form.Font = New-Object Drawing.Font("Segoe UI",9)
$form.BackColor = [Drawing.Color]::FromArgb(246,248,250)

$header = New-Object Windows.Forms.Label
$header.Text = "MacDock"
$header.Font = New-Object Drawing.Font("Segoe UI Semibold",21)
$header.Location = New-Object Drawing.Point(24,18)
$header.Size = New-Object Drawing.Size(360,38)
$form.Controls.Add($header)

$status = New-Object Windows.Forms.Label
$status.Location = New-Object Drawing.Point(27,75)
$status.Size = New-Object Drawing.Size(370,28)
$status.Font = New-Object Drawing.Font("Segoe UI Semibold",10)
$form.Controls.Add($status)

function Update-Status {
    if ((Get-DockProcesses).Count -gt 0) {
        $status.Text = "Status: Running"
        $status.ForeColor = [Drawing.Color]::ForestGreen
    } else {
        $status.Text = "Status: Stopped"
        $status.ForeColor = [Drawing.Color]::DimGray
    }
}

$run = New-Object Windows.Forms.Button
$run.Text = "Run"
$run.Location = New-Object Drawing.Point(27,120)
$run.Size = New-Object Drawing.Size(112,42)
$run.Add_Click({
    try { Start-Dock; Update-Status }
    catch { [Windows.Forms.MessageBox]::Show($_.Exception.Message) | Out-Null }
})
$form.Controls.Add($run)

$stop = New-Object Windows.Forms.Button
$stop.Text = "Stop"
$stop.Location = New-Object Drawing.Point(151,120)
$stop.Size = New-Object Drawing.Size(112,42)
$stop.Add_Click({
    if (Stop-Dock) { Update-Status }
    else {
        [Windows.Forms.MessageBox]::Show(
            "MacDock did not close normally. Try Quit from its own menu."
        ) | Out-Null
    }
})
$form.Controls.Add($stop)

$uninstall = New-Object Windows.Forms.Button
$uninstall.Text = "Uninstall"
$uninstall.Location = New-Object Drawing.Point(275,120)
$uninstall.Size = New-Object Drawing.Size(112,42)
$uninstall.Add_Click({
    $answer = [Windows.Forms.MessageBox]::Show(
        "Uninstall MacDock?", "MacDock",
        [Windows.Forms.MessageBoxButtons]::YesNo
    )
    if ($answer -eq [Windows.Forms.DialogResult]::Yes) {
        [void](Stop-Dock)
        if (Test-Path $uninstaller) {
            Start-Process $uninstaller -Verb RunAs
            $form.Close()
        }
    }
})
$form.Controls.Add($uninstall)

$auto = New-Object Windows.Forms.CheckBox
$auto.Text = "Start MacDock when I sign in to Windows"
$auto.Location = New-Object Drawing.Point(28,185)
$auto.Size = New-Object Drawing.Size(350,28)
$auto.Checked = Get-AutoStart
$auto.Add_CheckedChanged({
    try { Set-AutoStart $auto.Checked }
    catch { [Windows.Forms.MessageBox]::Show($_.Exception.Message) | Out-Null }
})
$form.Controls.Add($auto)

$footer = New-Object Windows.Forms.Label
$footer.Text = "Stopping does not uninstall MacDock."
$footer.Location = New-Object Drawing.Point(28,230)
$footer.Size = New-Object Drawing.Size(350,22)
$footer.ForeColor = [Drawing.Color]::DimGray
$form.Controls.Add($footer)

$timer = New-Object Windows.Forms.Timer
$timer.Interval = 1000
$timer.Add_Tick({ Update-Status })
$timer.Start()
$form.Add_FormClosed({ $timer.Stop(); $timer.Dispose() })

Update-Status
[void]$form.ShowDialog()
