# Batch compiler untuk seluruh formulir administrasi TA (XeLaTeX)
$ErrorActionPreference = "Stop"

$RootDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$OutDir = Join-Path $RootDir "out"
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$TexFiles = Get-ChildItem -Path (Join-Path $RootDir "forms") -Filter "*.tex" -Recurse | Sort-Object FullName

Push-Location $RootDir
try {
    $env:TEXINPUTS = "$RootDir;$RootDir\style;" + $env:TEXINPUTS
    $failed = @()

    foreach ($file in $TexFiles) {
        Write-Host "[*] Compiling $($file.Name)..." -ForegroundColor Cyan
        Push-Location $file.DirectoryName
        try {
            & xelatex -interaction=nonstopmode -halt-on-error -output-directory="$OutDir" "$($file.Name)" | Out-Null
            $code = $LASTEXITCODE
        }
        finally {
            Pop-Location
        }
        if ($code -ne 0) {
            Write-Host "[!] FAILED: $($file.Name)" -ForegroundColor Red
            $failed += $file.Name
        } else {
            Write-Host "[+] OK: out/$($file.BaseName).pdf" -ForegroundColor Green
        }
    }

    # Bersihkan file auxiliary sementara di out/
    Get-ChildItem -Path $OutDir -Include *.aux,*.log,*.out,*.toc,*.fdb_latexmk,*.fls,*.xdv,*.synctex.gz -Recurse | Remove-Item -Force -ErrorAction SilentlyContinue

    if ($failed.Count -gt 0) {
        Write-Host "`n[!] Ada $($failed.Count) berkas gagal kompilasi: $($failed -join ', ')" -ForegroundColor Red
        exit 1
    }
    Write-Host "`n[+] Semua $($TexFiles.Count) formulir berhasil dikompilasi ke $OutDir" -ForegroundColor Green
}
finally {
    Pop-Location
}
