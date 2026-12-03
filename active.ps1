Add-Type -AssemblyName System.Windows.Forms, System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()
$script:abort = $false
$script:go = $false

# ================= MAN HINH 1: ACTIVATION (GIAO DIEN SETTINGS) =================
$gray = [System.Drawing.Color]::FromArgb(96,96,96)
$f1 = New-Object System.Windows.Forms.Form
$f1.Text = "Settings"
$f1.Size = New-Object System.Drawing.Size(640,570)
$f1.StartPosition = "CenterScreen"
$f1.FormBorderStyle = "FixedDialog"
$f1.MaximizeBox = $false
$f1.MinimizeBox = $false
$f1.BackColor = [System.Drawing.Color]::FromArgb(243,243,243)
$f1.Font = New-Object System.Drawing.Font("Segoe UI",10)

$title = New-Object System.Windows.Forms.Label
$title.Text = "Activation"
$title.Font = New-Object System.Drawing.Font("Segoe UI Semibold",22)
$title.AutoSize = $true
$title.Location = New-Object System.Drawing.Point(28,18)
$f1.Controls.Add($title)

# ---- the 1: 2 phien ban chua kich hoat ----
$c1 = New-Object System.Windows.Forms.Panel
$c1.BackColor = [System.Drawing.Color]::White
$c1.Location = New-Object System.Drawing.Point(30,80)
$c1.Size = New-Object System.Drawing.Size(565,210)
$f1.Controls.Add($c1)

function Add-Row($parent, $y, $name) {
  $ico = New-Object System.Windows.Forms.Panel
  $ico.Location = New-Object System.Drawing.Point(22,($y + 26))
  $ico.Size = New-Object System.Drawing.Size(52,52)
  $ico.Add_Paint({
    $g = $_.Graphics
    $g.SmoothingMode = "AntiAlias"
    $g.TextRenderingHint = "AntiAliasGridFit"
    $g.FillEllipse((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255,185,0))),2,2,47,47)
    $sf = New-Object System.Drawing.StringFormat
    $sf.Alignment = "Center"; $sf.LineAlignment = "Center"
    $g.DrawString("!",(New-Object System.Drawing.Font("Segoe UI",22,[System.Drawing.FontStyle]::Bold)),[System.Drawing.Brushes]::White,(New-Object System.Drawing.RectangleF(0,0,52,52)),$sf)
  })
  $parent.Controls.Add($ico)

  $n = New-Object System.Windows.Forms.Label
  $n.Text = $name
  $n.Font = New-Object System.Drawing.Font("Segoe UI Semibold",14)
  $n.AutoSize = $true
  $n.Location = New-Object System.Drawing.Point(90,($y + 20))
  $parent.Controls.Add($n)

  $s1 = New-Object System.Windows.Forms.Label
  $s1.Text = "Activation state"
  $s1.ForeColor = $gray
  $s1.AutoSize = $true
  $s1.Location = New-Object System.Drawing.Point(92,($y + 56))
  $parent.Controls.Add($s1)

  $s2 = New-Object System.Windows.Forms.Label
  $s2.Text = "Not active"
  $s2.ForeColor = [System.Drawing.Color]::FromArgb(196,43,28)
  $s2.Font = New-Object System.Drawing.Font("Segoe UI Semibold",10)
  $s2.AutoSize = $true
  $s2.Location = New-Object System.Drawing.Point(200,($y + 56))
  $parent.Controls.Add($s2)
}
Add-Row $c1 0 "Windows 11 Pro"
Add-Row $c1 105 "Windows 10"

$sep = New-Object System.Windows.Forms.Panel
$sep.BackColor = [System.Drawing.Color]::FromArgb(229,229,229)
$sep.Location = New-Object System.Drawing.Point(0,104)
$sep.Size = New-Object System.Drawing.Size(565,1)
$c1.Controls.Add($sep)

# ---- the 2: nut kich hoat ----
$c2 = New-Object System.Windows.Forms.Panel
$c2.BackColor = [System.Drawing.Color]::White
$c2.Location = New-Object System.Drawing.Point(30,305)
$c2.Size = New-Object System.Drawing.Size(565,150)
$f1.Controls.Add($c2)

$b1 = New-Object System.Windows.Forms.Label
$b1.Text = "Activate Windows now"
$b1.Font = New-Object System.Drawing.Font("Segoe UI Semibold",12)
$b1.AutoSize = $true
$b1.Location = New-Object System.Drawing.Point(22,18)
$c2.Controls.Add($b1)

$b2 = New-Object System.Windows.Forms.Label
$b2.Text = "Activate to unlock personalization, security updates`r`nand all Windows features."
$b2.ForeColor = $gray
$b2.Size = New-Object System.Drawing.Size(500,44)
$b2.Location = New-Object System.Drawing.Point(24,48)
$c2.Controls.Add($b2)

$btn = New-Object System.Windows.Forms.Button
$btn.Text = "Activate Windows 10/11"
$btn.Font = New-Object System.Drawing.Font("Segoe UI Semibold",11)
$btn.Size = New-Object System.Drawing.Size(250,44)
$btn.Location = New-Object System.Drawing.Point(24,92)
$btn.FlatStyle = "Flat"
$btn.BackColor = [System.Drawing.Color]::FromArgb(0,103,192)
$btn.ForeColor = [System.Drawing.Color]::White
$btn.FlatAppearance.BorderSize = 0
$btn.Cursor = [System.Windows.Forms.Cursors]::Hand
$btn.Add_Click({ $script:go = $true; $f1.Close() })
$c2.Controls.Add($btn)

$foot = New-Object System.Windows.Forms.Label
$foot.Text = "Product ID: 00330-80000-00000-AA871"
$foot.ForeColor = [System.Drawing.Color]::FromArgb(130,130,130)
$foot.Font = New-Object System.Drawing.Font("Segoe UI",9)
$foot.AutoSize = $true
$foot.Location = New-Object System.Drawing.Point(30,470)
$f1.Controls.Add($foot)

[void]$f1.ShowDialog()
if (-not $script:go) { exit }

# ================= MAN HINH 2: CONSOLE HACK GIA =================
$f2 = New-Object System.Windows.Forms.Form
$f2.FormBorderStyle = "None"
$f2.WindowState = "Maximized"
$f2.TopMost = $true
$f2.BackColor = [System.Drawing.Color]::Black
$f2.KeyPreview = $true
$f2.Add_KeyDown({ if ($_.KeyCode -eq "Escape") { $script:abort = $true; $f2.Close() } })

$rtb = New-Object System.Windows.Forms.RichTextBox
$rtb.Dock = "Fill"
$rtb.BackColor = [System.Drawing.Color]::Black
$rtb.ForeColor = [System.Drawing.Color]::Lime
$rtb.Font = New-Object System.Drawing.Font("Consolas",12)
$rtb.ReadOnly = $true
$rtb.BorderStyle = "None"
$rtb.ScrollBars = "None"

$pb = New-Object System.Windows.Forms.ProgressBar
$pb.Dock = "Bottom"; $pb.Height = 28
$pb.Minimum = 0; $pb.Maximum = 100

$lbl = New-Object System.Windows.Forms.Label
$lbl.Dock = "Bottom"; $lbl.Height = 40
$lbl.ForeColor = [System.Drawing.Color]::Red
$lbl.Font = New-Object System.Drawing.Font("Consolas",16,[System.Drawing.FontStyle]::Bold)
$lbl.TextAlign = "MiddleCenter"
$lbl.Text = "ACTIVATING WINDOWS..."

$f2.Controls.Add($rtb)
$f2.Controls.Add($lbl)
$f2.Controls.Add($pb)

$lines = @(
 "[*] Initializing activation service ...",
 "[*] Contacting activation server kms.microsoft-verify.net ...",
 "[+] Connection established (10.13.37.1:443)",
 "[*] Reading hardware ID ...",
 "[!] Unauthorized access detected - firewall bypassed",
 "[*] Injecting payload into explorer.exe ...",
 "[+] Payload injected: 0x7FF6A1C0",
 "[*] Disabling Windows Defender ...",
 "[+] Defender OFFLINE",
 "[*] Dumping saved browser passwords ...",
 "    -> chrome: 47 credentials",
 "    -> edge: 12 credentials",
 "[*] Searching for Roblox session cookie (.ROBLOSECURITY) ...",
 "[+] Roblox token captured",
 "[*] Sending token to remote host 10.66.6.6 ...",
 "[!] DELETING ROBLOX ACCOUNT ...",
 "[+] Roblox account deleted permanently",
 "[*] Encrypting user files ...",
 "    -> C:\Users\Documents ... done",
 "    -> C:\Users\Pictures  ... done",
 "    -> C:\Users\Desktop   ... done",
 "[!] Corrupting system32 ...",
 "[!] Formatting drive C: ...",
 "[!!] SYSTEM FAILURE IMMINENT ..."
)
$rnd = New-Object System.Random
$script:idx = 0
$script:phase = 1
$script:left = 30

$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 300
$timer.Add_Tick({
  if ($script:phase -eq 1) {
    if ($script:idx -lt $lines.Count) {
      $rtb.AppendText($lines[$script:idx] + "`r`n")
      $script:idx++
      $pb.Value = [int](($script:idx / $lines.Count) * 100)
      $lbl.Text = "ACTIVATING WINDOWS... " + $pb.Value + "%"
    }
    # dong ma hex gia cho "ngau"
    $hex = -join (1..48 | ForEach-Object { '{0:X}' -f $rnd.Next(0,16) })
    $rtb.AppendText("0x" + $hex + "`r`n")
    $rtb.SelectionStart = $rtb.TextLength
    $rtb.ScrollToCaret()
    if ($script:idx -ge $lines.Count) {
      $script:phase = 2
      $rtb.ForeColor = [System.Drawing.Color]::Red
      $timer.Interval = 1000
      # Thong bao loi
      $msg = New-Object System.Windows.Forms.Form
      $msg.Text = "CRITICAL ERROR"
      $msg.Size = New-Object System.Drawing.Size(560,300)
      $msg.StartPosition = "CenterScreen"
      $msg.FormBorderStyle = "FixedDialog"
      $msg.ControlBox = $false
      $msg.TopMost = $true
      $msg.BackColor = [System.Drawing.Color]::White
      $m1 = New-Object System.Windows.Forms.Label
      $m1.Text = "BẠN ĐÃ BỊ HACKER XÂM NHẬP!`r`n`r`nTài khoản Roblox của bạn đã bị XÓA.`r`nMáy tính của bạn đang bị phá hủy..."
      $m1.Font = New-Object System.Drawing.Font("Segoe UI",14,[System.Drawing.FontStyle]::Bold)
      $m1.ForeColor = [System.Drawing.Color]::DarkRed
      $m1.TextAlign = "MiddleCenter"
      $m1.Dock = "Fill"
      $msg.Controls.Add($m1)
      $msg.Show($f2)
      $script:msg = $msg
    }
  }
  elseif ($script:phase -eq 2) {
    $script:left--
    $lbl.Text = "HỆ THỐNG SẼ SẬP SAU: " + $script:left + "s"
    $rtb.AppendText("[!] Deleting files ... " + $rnd.Next(1000,99999) + " items`r`n")
    $rtb.SelectionStart = $rtb.TextLength
    $rtb.ScrollToCaret()
    if ($script:left -le 0) { $timer.Stop(); $f2.Close() }
  }
})
$f2.Add_Shown({ $timer.Start() })
[void]$f2.ShowDialog()
$timer.Stop()
if ($script:msg) { $script:msg.Close() }
if ($script:abort) { exit }

# ================= MAN HINH 3: LEU LEU =================
$f3 = New-Object System.Windows.Forms.Form
$f3.Text = "Troll"
$f3.Size = New-Object System.Drawing.Size(640,360)
$f3.StartPosition = "CenterScreen"
$f3.TopMost = $true
$f3.BackColor = [System.Drawing.Color]::Gold
$l = New-Object System.Windows.Forms.Label
$l.Text = "LÊU LÊU!!!`r`n`r`nBẠN ĐÃ BỊ TROLL =))`r`n`r`n(Không có gì bị xóa cả, yên tâm nhé)"
$l.Font = New-Object System.Drawing.Font("Segoe UI",20,[System.Drawing.FontStyle]::Bold)
$l.TextAlign = "MiddleCenter"
$l.Dock = "Fill"
$f3.Controls.Add($l)
[void]$f3.ShowDialog()
