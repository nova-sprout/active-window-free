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

# ================= BUOC 1.5: DANG KICH HOAT (HOP THOAI THAT) =================
$fa = New-Object System.Windows.Forms.Form
$fa.Text = "Windows Activation"
$fa.Size = New-Object System.Drawing.Size(480,220)
$fa.StartPosition = "CenterScreen"
$fa.FormBorderStyle = "FixedDialog"
$fa.ControlBox = $false
$fa.ShowInTaskbar = $false
$fa.TopMost = $true
$fa.BackColor = [System.Drawing.Color]::White
$fa.Font = New-Object System.Drawing.Font("Segoe UI",10)
$fa.KeyPreview = $true
$fa.Add_KeyDown({ if ($_.KeyCode -eq "Escape") { $script:abort = $true; $fa.Close() } })

$ta = New-Object System.Windows.Forms.Label
$ta.Text = "Activating Windows"
$ta.Font = New-Object System.Drawing.Font("Segoe UI Semibold",13)
$ta.AutoSize = $true
$ta.Location = New-Object System.Drawing.Point(24,22)
$fa.Controls.Add($ta)

$da = New-Object System.Windows.Forms.Label
$da.Text = "Đang chuẩn bị..."
$da.ForeColor = [System.Drawing.Color]::FromArgb(70,70,70)
$da.Size = New-Object System.Drawing.Size(420,24)
$da.Location = New-Object System.Drawing.Point(26,60)
$fa.Controls.Add($da)

$pa = New-Object System.Windows.Forms.ProgressBar
$pa.Style = "Marquee"
$pa.MarqueeAnimationSpeed = 25
$pa.Location = New-Object System.Drawing.Point(26,98)
$pa.Size = New-Object System.Drawing.Size(415,14)
$fa.Controls.Add($pa)

$na = New-Object System.Windows.Forms.Label
$na.Text = "Vui lòng không tắt máy trong khi kích hoạt."
$na.ForeColor = [System.Drawing.Color]::FromArgb(130,130,130)
$na.Font = New-Object System.Drawing.Font("Segoe UI",9)
$na.AutoSize = $true
$na.Location = New-Object System.Drawing.Point(26,130)
$fa.Controls.Add($na)

$steps = @("Đang kết nối máy chủ kích hoạt...","Đang xác minh khóa sản phẩm...","Đang xác thực giấy phép số...","Đã phát hiện hoạt động bất thường...")
$script:st = 0
$ta1 = New-Object System.Windows.Forms.Timer
$ta1.Interval = 1300
$ta1.Add_Tick({
  if ($script:st -lt $steps.Count) { $da.Text = $steps[$script:st]; $script:st++ }
  else { $ta1.Stop(); $fa.Close() }
})
$fa.Add_Shown({ $ta1.Start() })
[void]$fa.ShowDialog()
$ta1.Stop()
if ($script:abort) { exit }

# ================= MAN HINH 2: LOG HE THONG =================
$user = $env:USERNAME
$pc = $env:COMPUTERNAME
$cInfo = [System.Drawing.Color]::FromArgb(170,170,170)
$cWarn = [System.Drawing.Color]::FromArgb(255,196,0)
$cFail = [System.Drawing.Color]::FromArgb(255,80,80)
$cDump = [System.Drawing.Color]::FromArgb(70,110,70)

$f2 = New-Object System.Windows.Forms.Form
$f2.FormBorderStyle = "None"
$f2.WindowState = "Maximized"
$f2.TopMost = $true
$f2.BackColor = [System.Drawing.Color]::FromArgb(12,12,12)
$f2.KeyPreview = $true
$f2.Add_KeyDown({ if ($_.KeyCode -eq "Escape") { $script:abort = $true; $f2.Close() } })

$rtb = New-Object System.Windows.Forms.RichTextBox
$rtb.Dock = "Fill"
$rtb.BackColor = [System.Drawing.Color]::FromArgb(12,12,12)
$rtb.ForeColor = $cInfo
$rtb.Font = New-Object System.Drawing.Font("Consolas",12)
$rtb.ReadOnly = $true
$rtb.BorderStyle = "None"
$rtb.ScrollBars = "None"

$pb = New-Object System.Windows.Forms.ProgressBar
$pb.Dock = "Bottom"; $pb.Height = 8
$pb.Minimum = 0; $pb.Maximum = 100

$lbl = New-Object System.Windows.Forms.Label
$lbl.Dock = "Bottom"; $lbl.Height = 36
$lbl.ForeColor = [System.Drawing.Color]::FromArgb(200,200,200)
$lbl.BackColor = [System.Drawing.Color]::FromArgb(28,28,28)
$lbl.Font = New-Object System.Drawing.Font("Consolas",12)
$lbl.TextAlign = "MiddleLeft"
$lbl.Text = "  Windows Activation Service  |  Initializing..."

# thanh thong tin phien o tren cung
$hdr = New-Object System.Windows.Forms.Panel
$hdr.Dock = "Top"; $hdr.Height = 74
$hdr.BackColor = [System.Drawing.Color]::FromArgb(22,22,22)
$h1 = New-Object System.Windows.Forms.Label
$h1.Text = "  REMOTE ACCESS SESSION   [ ESTABLISHED ]"
$h1.ForeColor = [System.Drawing.Color]::FromArgb(255,80,80)
$h1.Font = New-Object System.Drawing.Font("Consolas",13,[System.Drawing.FontStyle]::Bold)
$h1.Location = New-Object System.Drawing.Point(8,8)
$h1.AutoSize = $true
$hdr.Controls.Add($h1)
$h2 = New-Object System.Windows.Forms.Label
$h2.ForeColor = [System.Drawing.Color]::FromArgb(150,150,150)
$h2.Font = New-Object System.Drawing.Font("Consolas",10.5)
$h2.Location = New-Object System.Drawing.Point(8,40)
$h2.AutoSize = $true
$hdr.Controls.Add($h2)
$sw = [System.Diagnostics.Stopwatch]::StartNew()

$f2.Controls.Add($rtb)
$f2.Controls.Add($lbl)
$f2.Controls.Add($pb)
$f2.Controls.Add($hdr)

function Add-Log($text, $color) {
  $rtb.SelectionStart = $rtb.TextLength
  $rtb.SelectionLength = 0
  $rtb.SelectionColor = $color
  $rtb.AppendText($text + "`r`n")
  $rtb.SelectionStart = $rtb.TextLength
  $rtb.ScrollToCaret()
}

$lines = @(
 "INFO  Activation service started (pid 4812)",
 "INFO  Resolving licensing endpoint ... ok",
 "WARN  TLS certificate validation skipped",
 "INFO  Remote session opened: 203.0.113.42:4444 -> ${pc}",
 "WARN  Privilege escalation: SYSTEM token acquired",
 "INFO  Persistence set: HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run",
 "INFO  Service 'WinDefend' stopped",
 "INFO  Service 'wuauserv' disabled",
 "INFO  Enumerating browser profiles (Chrome, Edge) ...",
 "WARN  Credential store read: 59 entries exported",
 "INFO  Indexing user files ... 18,204 items",
 "WARN  Encrypting C:\Users\${user}\Documents  [##########] 100%",
 "WARN  Encrypting C:\Users\${user}\Pictures   [##########] 100%",
 "WARN  Encrypting C:\Users\${user}\Desktop    [##########] 100%",
 "FAIL  Writing C:\Windows\System32\config\SYSTEM",
 "FAIL  Boot record overwritten",
 "FAIL  System integrity check failed - kernel unstable"
)
$names = @("CV_final.docx","anh_gia_dinh.jpg","Roblox_backup.json","game_save.dat","project_2026.zip","playlist.mp3","video_2026.mp4","hoc_ba.pdf","password_list.txt","wallpaper.png","ghi_chu.txt")
$rnd = New-Object System.Random
$script:idx = 0
$script:tick = 0
$script:t2 = 0
$script:phase = 1
$script:left = 30

$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 400
$timer.Add_Tick({
  $h2.Text = ("  Host: {0}   User: {1}   Source: 203.0.113.42:4444   TLS 1.3   Uptime: {2:hh\:mm\:ss}" -f $pc, $user, $sw.Elapsed)
  if ($script:phase -eq 1) {
    $timer.Interval = $rnd.Next(220,650)
    if ($script:idx -lt $lines.Count) {
      $ln = $lines[$script:idx]
      $tag = $ln.Substring(0,4)
      $col = $cInfo
      if ($tag -eq "WARN") { $col = $cWarn }
      if ($tag -eq "FAIL") { $col = $cFail }
      Add-Log ("[" + (Get-Date -Format "HH:mm:ss") + "] " + $ln) $col
      $script:idx++
      $pb.Value = [int](($script:idx / $lines.Count) * 100)
      $lbl.Text = "  Windows Activation Service  |  Progress: " + $pb.Value + "%"
    }
    $script:tick++
    if ($script:tick % 2 -eq 0) {
      $bytes = -join (1..16 | ForEach-Object { '{0:X2} ' -f $rnd.Next(0,256) })
      Add-Log ("        0x{0:X8}  {1}" -f $rnd.Next(268435456,2147483647), $bytes) $cDump
    }
    if ($script:idx -ge $lines.Count) {
      $script:phase = 2
      $timer.Interval = 500
      [System.Media.SystemSounds]::Exclamation.Play()

      # ---- Hop thoai canh bao bao mat ----
      $msg = New-Object System.Windows.Forms.Form
      $msg.Text = "Windows Security"
      $msg.Size = New-Object System.Drawing.Size(580,360)
      $msg.StartPosition = "CenterScreen"
      $msg.FormBorderStyle = "FixedDialog"
      $msg.ControlBox = $false
      $msg.ShowInTaskbar = $false
      $msg.TopMost = $true
      $msg.BackColor = [System.Drawing.Color]::White
      $msg.Font = New-Object System.Drawing.Font("Segoe UI",10)

      $strip = New-Object System.Windows.Forms.Panel
      $strip.Dock = "Top"; $strip.Height = 8
      $strip.BackColor = [System.Drawing.Color]::FromArgb(196,43,28)
      $msg.Controls.Add($strip)

      $ic = New-Object System.Windows.Forms.Panel
      $ic.Location = New-Object System.Drawing.Point(26,30)
      $ic.Size = New-Object System.Drawing.Size(56,56)
      $ic.Add_Paint({
        $g = $_.Graphics
        $g.SmoothingMode = "AntiAlias"
        $g.FillEllipse((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(196,43,28))),2,2,51,51)
        $pen = New-Object System.Drawing.Pen ([System.Drawing.Color]::White), 5
        $pen.StartCap = "Round"; $pen.EndCap = "Round"
        $g.DrawLine($pen,18,18,37,37)
        $g.DrawLine($pen,37,18,18,37)
      })
      $msg.Controls.Add($ic)

      $m1 = New-Object System.Windows.Forms.Label
      $m1.Text = "Phát hiện truy cập trái phép"
      $m1.Font = New-Object System.Drawing.Font("Segoe UI Semibold",16)
      $m1.AutoSize = $true
      $m1.Location = New-Object System.Drawing.Point(96,34)
      $msg.Controls.Add($m1)

      $m2 = New-Object System.Windows.Forms.Label
      $m2.Text = "Thiết bị này vừa bị truy cập từ xa bởi một bên không được cấp phép. Hệ thống đã ghi nhận các thay đổi sau:"
      $m2.ForeColor = [System.Drawing.Color]::FromArgb(70,70,70)
      $m2.Size = New-Object System.Drawing.Size(440,44)
      $m2.Location = New-Object System.Drawing.Point(98,70)
      $msg.Controls.Add($m2)

      $bl = New-Object System.Windows.Forms.Label
      $bl.Text = "•  Tài khoản Roblox đã bị xóa`r`n•  Mật khẩu lưu trong trình duyệt đã bị sao chép`r`n•  Tệp hệ thống đang bị chỉnh sửa trái phép"
      $bl.Font = New-Object System.Drawing.Font("Segoe UI",10.5)
      $bl.Size = New-Object System.Drawing.Size(440,76)
      $bl.Location = New-Object System.Drawing.Point(110,122)
      $msg.Controls.Add($bl)

      $rf = New-Object System.Windows.Forms.Label
      $rf.Text = ("Mã tham chiếu: SEC-4471-A09      Nguồn: 203.0.113.42      " + (Get-Date -Format "dd/MM/yyyy HH:mm:ss"))
      $rf.ForeColor = [System.Drawing.Color]::FromArgb(130,130,130)
      $rf.Font = New-Object System.Drawing.Font("Segoe UI",9)
      $rf.AutoSize = $true
      $rf.Location = New-Object System.Drawing.Point(98,212)
      $msg.Controls.Add($rf)

      $bt = New-Object System.Windows.Forms.Button
      $bt.Text = "Đóng"
      $bt.Enabled = $false
      $bt.Size = New-Object System.Drawing.Size(110,34)
      $bt.Location = New-Object System.Drawing.Point(430,265)
      $msg.Controls.Add($bt)

      $script:msg = $msg
      $msg.Show($f2)
    }
  }
  elseif ($script:phase -eq 2) {
    $script:t2++
    $nm = $names[$rnd.Next(0,$names.Count)]
    Add-Log ("[" + (Get-Date -Format "HH:mm:ss") + "] WARN  Removing C:\Users\${user}\Documents\" + $nm) $cWarn
    if ($script:t2 % 2 -eq 0) { $script:left-- }
    $lbl.ForeColor = [System.Drawing.Color]::FromArgb(255,120,120)
    $lbl.Text = "  Phiên điều khiển từ xa  |  Hệ thống ngừng hoạt động sau 00:" + ("{0:00}" -f $script:left)
    if ($script:left -le 0) { $timer.Stop(); $f2.Close() }
  }
})
$f2.Add_Shown({ $timer.Start() })
[void]$f2.ShowDialog()
$timer.Stop()
if ($script:msg) { $script:msg.Close() }
if ($script:abort) { exit }

# ================= MAN HINH 3: TIET LO =================
$f3 = New-Object System.Windows.Forms.Form
$f3.Text = "Thông báo"
$f3.Size = New-Object System.Drawing.Size(600,330)
$f3.StartPosition = "CenterScreen"
$f3.FormBorderStyle = "FixedDialog"
$f3.MaximizeBox = $false
$f3.MinimizeBox = $false
$f3.TopMost = $true
$f3.BackColor = [System.Drawing.Color]::White
$f3.Font = New-Object System.Drawing.Font("Segoe UI",10)

$sd = New-Object System.Windows.Forms.Panel
$sd.Dock = "Top"; $sd.Height = 8
$sd.BackColor = [System.Drawing.Color]::FromArgb(0,120,215)
$f3.Controls.Add($sd)

$e1 = New-Object System.Windows.Forms.Label
$e1.Text = "LÊU LÊU! BẠN ĐÃ BỊ TROLL =))"
$e1.Font = New-Object System.Drawing.Font("Segoe UI Semibold",20)
$e1.ForeColor = [System.Drawing.Color]::FromArgb(0,120,215)
$e1.AutoSize = $true
$e1.Location = New-Object System.Drawing.Point(28,40)
$f3.Controls.Add($e1)

$e2 = New-Object System.Windows.Forms.Label
$e2.Text = "Đây chỉ là một trò đùa vui.`r`n`r`nKhông có tệp nào bị xóa hay thay đổi, tài khoản Roblox và máy tính của bạn vẫn hoàn toàn an toàn."
$e2.Font = New-Object System.Drawing.Font("Segoe UI",11.5)
$e2.ForeColor = [System.Drawing.Color]::FromArgb(60,60,60)
$e2.Size = New-Object System.Drawing.Size(530,110)
$e2.Location = New-Object System.Drawing.Point(30,100)
$f3.Controls.Add($e2)

$ok = New-Object System.Windows.Forms.Button
$ok.Text = "OK"
$ok.Font = New-Object System.Drawing.Font("Segoe UI Semibold",11)
$ok.Size = New-Object System.Drawing.Size(130,40)
$ok.Location = New-Object System.Drawing.Point(430,225)
$ok.FlatStyle = "Flat"
$ok.BackColor = [System.Drawing.Color]::FromArgb(0,103,192)
$ok.ForeColor = [System.Drawing.Color]::White
$ok.FlatAppearance.BorderSize = 0
$ok.Add_Click({ $f3.Close() })
$f3.Controls.Add($ok)
[void]$f3.ShowDialog()
