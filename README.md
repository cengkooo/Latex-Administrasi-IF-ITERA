# Dokumen Administrasi Tugas Akhir — IF ITERA (LaTeX)

Folder ini berisi templat LaTeX berbasis *Single Source of Truth* (`metadata.tex`) untuk seluruh berkas administrasi Tugas Akhir Program Studi Teknik Informatika ITERA, mengacu pada templat resmi di `../dokumen-template-if/`.

---

## Struktur Folder

```text
administrasi-ta/
├── metadata.tex                 # Data terpusat (nama, NIM, judul, dosen, tanggal, dll.)
├── build.ps1                    # Skrip kompilasi batch seluruh formulir ke out/
├── style/
│   ├── itera_admin.sty          # Styling A4, kop surat ITERA, blok tanda tangan
│   └── assets/
│       └── itera_logo.png       # Logo resmi ITERA
├── forms/
│   ├── 01-sempro/               # Formulir persyaratan & pelaksanaan Seminar Proposal
│   └── 02-sidang-akhir/         # Formulir Sidang Akhir & pasca-sidang
└── out/                         # Hasil PDF siap cetak (dibuat otomatis)
```

---

## Prasyarat

* Distribusi LaTeX dengan **`xelatex`** (MiKTeX atau TeX Live) sudah terpasang dan tersedia di `PATH`.
* Paket LaTeX standar: `geometry`, `fontspec`, `babel` (`indonesian`), `graphicx`, `tabularx`, `longtable`, `booktabs`, `enumitem`, `amssymb`, `xcolor`, `fancyhdr`.

---

## Cara Menggunakan & Build PDF

### 1. Isi Data di `metadata.tex`
Buka `metadata.tex` dan ganti placeholder (mis. `[Nama Mahasiswa]`, `[NIM]`, `[Judul Tugas Akhir]`, NIP, tanggal) dengan data aktual.
> **Catatan karakter khusus LaTeX:** Jika ada karakter `&` (misalnya `Nama & Gelar`), tulis sebagai `\&`.

### 2. Build Otomatis dengan `Ctrl + S` di VS Code (LaTeX Workshop)
Folder ini sudah dilengkapi `.vscode/settings.json` (portabel, memakai `latexmk` dari `PATH`) dan `.latexmkrc` di tiap subfolder `forms/`:
* Buka folder `administrasi-ta/` di VS Code dengan ekstensi **LaTeX Workshop** terpasang.
* Buka salah satu file `.tex` di `forms/01-sempro/` atau `forms/02-sidang-akhir/`, lalu tekan **`Ctrl + S`**.
* PDF dan seluruh file sementara otomatis diarahkan ke `out/` (dan file sementara dibersihkan otomatis setelah build), sehingga `forms/` tetap bersih tanpa residu.

### 3. Build Semua Formulir Sekaligus ke `out/` (Batch)
Jalankan dari root workspace (`Proposal Tugas Akhir/`) atau langsung di dalam `administrasi-ta/`:

```powershell
powershell -ExecutionPolicy Bypass -File "administrasi-ta\build.ps1"
```

Hasil seluruh PDF akan tersimpan di `administrasi-ta\out\`, dan file sementara (`.aux`, `.log`, `.out`, `.toc`) otomatis dibersihkan.

### 4. Build Satu Formulir Tertentu Secara Manual
Jika hanya ingin mengompilasi satu berkas (misalnya `form_persetujuan_sempro.tex`), jalankan dari dalam folder `administrasi-ta\`:

```powershell
cd administrasi-ta
$env:TEXINPUTS = "$PWD;$PWD\style;" + $env:TEXINPUTS
xelatex -interaction=nonstopmode -output-directory=out "forms\01-sempro\form_persetujuan_sempro.tex"
```
