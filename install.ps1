# ติดตั้ง Craft Anything ฉบับภาษาไทย (แอป + CLI) จากซอร์สของ upstream ที่ปักเวอร์ชันไว้
# ต้องมี: git, Rust (cargo 1.97+) และ C++ Build Tools บน Windows
# ใช้: .\install.ps1 [-NoBuild] [-Register] [-Dest <โฟลเดอร์>]
param(
    [string]$Dest = (Join-Path $env:LOCALAPPDATA 'Programs\CraftAnything-TH'),
    [switch]$NoBuild,   # เตรียมซอร์ส + วางไฟล์ไทย แล้วหยุด (ไม่คอมไพล์)
    [switch]$Register   # ลงทะเบียน MCP กับ OpenCode / OpenClaw ถ้ามีในเครื่อง
)
$ErrorActionPreference = 'Stop'
$Upstream = 'https://github.com/storytold/craft-anything'
$Sha = 'bafcf2c78285028bd7e1a34b5c7668384ed27efb'   # เวอร์ชัน upstream ที่ไฟล์ไทยนี้ใช้คู่กัน
$Work = Join-Path $env:TEMP 'craft-anything-th-build'
$Tsv = Join-Path $PSScriptRoot 'thai\core.tsv'

if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw 'ไม่พบ git' }
if (-not $NoBuild -and -not (Get-Command cargo -ErrorAction SilentlyContinue)) {
    throw 'ไม่พบ cargo: ติดตั้ง Rust จาก https://rustup.rs ก่อน (หรือใช้ -NoBuild)'
}
if (-not (Test-Path $Tsv)) { throw "ไม่พบ $Tsv" }

Write-Host "1/4 ดึงซอร์ส upstream ที่ $($Sha.Substring(0,8))"
Remove-Item $Work -Recurse -Force -ErrorAction SilentlyContinue
git init -q $Work
git -C $Work remote add origin $Upstream
git -C $Work fetch -q --depth 1 origin $Sha
git -C $Work checkout -q FETCH_HEAD

Write-Host '2/4 วางไฟล์แปลไทย'
# แปลงเป็น LF (git บน Windows อาจแปลงเป็น CRLF ทำให้คำแปลมีตัว \r ติด)
$text = [IO.File]::ReadAllText($Tsv) -replace "`r`n", "`n"
$dst = Join-Path $Work 'crates\ui-egui\src\i18n\th\core.tsv'
[IO.File]::WriteAllText($dst, $text, (New-Object Text.UTF8Encoding($false)))


if ($NoBuild) { Write-Host "เสร็จ (ไม่คอมไพล์) ซอร์สอยู่ที่ $Work"; return }

Write-Host '3/4 คอมไพล์ (ใช้เวลานาน)'
Push-Location $Work
try { cargo build --release -p craft-anything -p craft-anything-cli } finally { Pop-Location }

Write-Host "4/4 ติดตั้งไปที่ $Dest"
New-Item -ItemType Directory -Force $Dest | Out-Null
Copy-Item (Join-Path $Work 'target\release\craft-anything.exe') $Dest -Force
Copy-Item (Join-Path $Work 'target\release\craft-anything-cli.exe') $Dest -Force
$Cli = Join-Path $Dest 'craft-anything-cli.exe'

if ($Register) {
    # ลงทะเบียนกับทุกแอปที่ตรวจพบ (OpenCode, VS Code, Claude Code, Codex, Cursor ฯลฯ) ดูแผนก่อนแล้วค่อยเขียน
    & $Cli setup --all-detected --dry-run --format text
    & $Cli setup --all-detected --yes
    # OpenClaw ยังไม่อยู่ใน setup ของ upstream จึงลงทะเบียนด้วยคำสั่งของมันเอง
    if (Get-Command openclaw -ErrorAction SilentlyContinue) {
        $json = @{ command = $Cli; args = @('mcp') } | ConvertTo-Json -Compress
        openclaw mcp set craft-anything $json
    }
}Write-Host "เสร็จแล้ว: $Cli"
Write-Host 'เพิ่มโฟลเดอร์นี้เข้า PATH ถ้าต้องการเรียก craft-anything-cli จากที่อื่น'
