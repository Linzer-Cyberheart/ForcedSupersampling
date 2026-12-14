# Abre o DW8 Empires 4K pelo atalho e, quando a janela existir, tira a barra e as bordas e encaixa no monitor 4K (tela cheia sem borda, sem tela cheia exclusiva).
# Motivo: em tela cheia exclusiva o jogo minimiza ao perder o foco e o menu quebra (caso de 13/12/2026). Requer WindowMode=1 no registro do jogo.
Add-Type -Namespace W -Name J -MemberDefinition '[DllImport("user32.dll")] public static extern int GetWindowLong(IntPtr h,int i); [DllImport("user32.dll")] public static extern int SetWindowLong(IntPtr h,int i,int v); [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h,IntPtr a,int x,int y,int w,int ht,uint f);'
Add-Type -AssemblyName System.Windows.Forms
$reg = "HKCU:\Software\KoeiTecmo\Dynasty Warriors 8 Empires\Graphic Setting"
if ((Get-ItemProperty $reg).WindowMode -ne 1) { Set-ItemProperty $reg -Name WindowMode -Value 1 }
if (-not (Get-Process Launch -ErrorAction SilentlyContinue)) { Start-Process (Join-Path $PSScriptRoot "Dynasty Warriors 8 Empires 4K.lnk") }
$g = $null
for ($i = 0; $i -lt 120; $i++) { Start-Sleep -Milliseconds 500; $g = Get-Process Launch -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowHandle -ne 0 } | Select-Object -First 1; if ($g) { break } }
if (-not $g) { exit 1 }
Start-Sleep -Seconds 3
$scr = [System.Windows.Forms.Screen]::AllScreens | Where-Object { $_.Bounds.Width -eq 3840 } | Select-Object -First 1
if (-not $scr) { $scr = [System.Windows.Forms.Screen]::PrimaryScreen }
$h = $g.MainWindowHandle
$st = [W.J]::GetWindowLong($h, -16); [void][W.J]::SetWindowLong($h, -16, ($st -band (-bnot (0x00C00000 -bor 0x00040000 -bor 0x00020000 -bor 0x00010000))))
$ex = [W.J]::GetWindowLong($h, -20); [void][W.J]::SetWindowLong($h, -20, ($ex -band (-bnot (0x100 -bor 0x200 -bor 0x20000 -bor 0x1))))
[void][W.J]::SetWindowPos($h, [IntPtr]::Zero, $scr.Bounds.X, $scr.Bounds.Y, $scr.Bounds.Width, $scr.Bounds.Height, 0x0024 -bor 0x0020)
