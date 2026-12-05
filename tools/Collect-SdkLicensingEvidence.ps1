[CmdletBinding()]
param([string]$Root = 'C:\Dev')

$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $Root -PathType Container)) { throw "Source root not found: $Root" }
$rootPath = (Resolve-Path -LiteralPath $Root).Path
$componentPattern = '(?i)iconv|unistring|idn2|(^|[-_])xz($|[-_])|lzma|brotli|(^|[-_])re2($|[-_])|protobuf|grpc|cpython|python|utf8|upb|gettext|cmake|openssl|ninja|nasm|re2c|bzip|libpsl|abseil|cares|c-ares|libuv|libssh2|nghttp2|zlib|zstd|libarchive|expat|gtest|googletest|curl'
$noticePattern = '^(?i:LICEN[CS]E(?:[-._].*)?|COPYING(?:[-._].*|v[0-9].*)?|NOTICE(?:[-._].*)?|COPYRIGHT(?:[-._].*)?|AUTHORS(?:[-._].*)?|THIRD[-_ ]PARTY.*)$'
$buildPattern = '^(?i:CMakeCache\.txt|cmake_install\.cmake|install_manifest\.txt|build\.ninja|configure\.ac|CMakeLists\.txt|config\.log|.*\.(?:patch|diff|ps1|bat|cmd|sh))$'
$dirs = @(Get-ChildItem -LiteralPath $rootPath -Directory -Force | Where-Object { -not ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) })
$selected = @($dirs | Where-Object Name -Match $componentPattern)
'=== TOP-LEVEL DIRECTORY NAMES ==='
$dirs | Select-Object -ExpandProperty Name
'=== MATCHED COMPONENT DIRECTORIES ==='
foreach ($dir in $selected) {
  "[$($dir.Name)]"
  if ((Get-Command git -ErrorAction SilentlyContinue) -and (Test-Path -LiteralPath (Join-Path $dir.FullName '.git'))) {
    $commit = & git -C $dir.FullName rev-parse HEAD 2>$null
    if ($LASTEXITCODE -eq 0) { "Git HEAD: $commit" }
    $tag = & git -C $dir.FullName describe --tags --exact-match HEAD 2>$null
    if ($LASTEXITCODE -eq 0) { "Exact tag: $tag" }
    'Tracked changes and untracked filenames:'
    & git --no-optional-locks -C $dir.FullName status --porcelain --untracked-files=normal 2>$null
  }
  $stack = New-Object 'System.Collections.Generic.Stack[System.IO.DirectoryInfo]'
  $stack.Push($dir)
  while ($stack.Count -gt 0) {
    $current = $stack.Pop()
    foreach ($item in @(Get-ChildItem -LiteralPath $current.FullName -Force -ErrorAction SilentlyContinue)) {
      if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
      if ($item.PSIsContainer) { if ($item.Name -notin @('.git','.vs','node_modules','__pycache__')) { $stack.Push($item) }; continue }
      if ($item.Name -match $noticePattern -or $item.Name -match $buildPattern) {
        $relative = $item.FullName.Substring($rootPath.Length).TrimStart('\')
        '{0} | {1} bytes' -f $relative,$item.Length
      }
    }
  }
}
'Review filenames before sharing. This inventory contains no source file contents and has not uploaded anything.'
