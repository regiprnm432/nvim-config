# Cheatsheet Neovim (setup ala VS Code)

`Space` = **leader**. Tekan `Space` lalu tunggu sebentar → muncul daftar semua shortcut.
Buka cheatsheet ini kapan saja: `Space ?` (tutup: `q`).

## 1. Dasar Vim (wajib tahu)

| Mode | Masuk | Keluar |
|---|---|---|
| Normal (navigasi/perintah) | `Esc` | — |
| Insert (mengetik) | `i` sebelum kursor · `a` sesudah · `o` baris baru bawah · `O` atas · `I` awal baris · `A` akhir baris | `Esc` |
| Visual (seleksi) | `v` karakter · `V` baris · `Ctrl+V` kolom/blok | `Esc` |
| Command | `:` | `Esc` / `Enter` |

| Gerak | | Edit | |
|---|---|---|---|
| `h j k l` | kiri bawah atas kanan | `u` / `Ctrl+R` | undo / redo |
| `w` / `b` | kata berikut / sebelum | `dd` / `yy` / `p` | cut baris / copy baris / paste |
| `0` / `$` | awal / akhir baris | `x` | hapus karakter |
| `gg` / `G` | awal / akhir file | `ciw` | ganti 1 kata |
| `:42` | ke baris 42 | `ci"` `ci(` `ci{` | ganti isi dalam kutip / kurung |
| `%` | lompat ke pasangan kurung | `diw` / `dt,` | hapus kata / hapus sampai `,` |
| `Ctrl+D` / `Ctrl+U` | scroll ½ layar turun / naik | `.` | ulangi aksi terakhir |
| `zz` | kursor ke tengah layar | `>>` / `<<` | indent / unindent |

| Cari & ganti | |
|---|---|
| `/teks` lalu `n` / `N` | cari di file, berikut / sebelum |
| `*` | cari kata di bawah kursor |
| `:%s/lama/baru/g` | ganti semua di file (`/gc` = konfirmasi satu-satu) |
| `Esc` | hapus highlight pencarian |

| File | |
|---|---|
| `:w` / `Ctrl+S` | simpan |
| `:q` / `:q!` | tutup / tutup tanpa simpan |
| `:wq` | simpan & tutup |
| `Ctrl+Q` | keluar Neovim |

## 2. Shortcut ala VS Code

| VS Code | Neovim | Fungsi |
|---|---|---|
| `Ctrl+P` | `Ctrl+P` | Buka file cepat |
| `Ctrl+Shift+F` | `Space f g` | Cari teks di semua file |
| `Ctrl+Shift+P` | `Space :` | Command palette |
| `Ctrl+B` | `Ctrl+B` / `Space e` | Toggle sidebar Explorer |
| `` Ctrl+` `` | `Ctrl+\` | Toggle terminal |
| `Ctrl+S` | `Ctrl+S` | Simpan |
| `Ctrl+/` | `Ctrl+/` (atau `gcc`; visual: `gc`) | Toggle komentar |
| `Alt+↑/↓` | `Alt+↑/↓` | Pindah baris / seleksi |
| `Ctrl+A` | `Ctrl+A` | Select all |
| `Ctrl+Tab` | `Tab` / `Shift+Tab` | Tab (file) berikut / sebelum |
| `Ctrl+W` | `Space w` | Tutup tab |
| `Shift+Alt+F` | `Space c f` | Format (juga otomatis saat save) |

## 3. Cari (`Space f …`)

| Shortcut | Fungsi |
|---|---|
| `Space Space` | Smart find (file + recent + buffer) |
| `Space f f` | File |
| `Space f g` | Teks di semua file (grep) |
| `Space f w` | Kata di bawah kursor / seleksi di semua file |
| `Space f b` | Tab yang sedang terbuka |
| `Space f r` | File terakhir dibuka |
| `Space f s` | Fungsi/class di file ini |
| `Space f d` | Problems (error & warning) |
| `Space f k` | Semua keymap |

**Di dalam jendela pencarian:** ketik untuk filter · `Ctrl+J/K` atau `↑/↓` pilih · `Enter` buka ·
`Ctrl+V` buka di split kanan · `Ctrl+S` split bawah · `Tab` tandai banyak · `Alt+H` tampilkan file hidden ·
`Alt+I` tampilkan file ignored · `Ctrl+Q` kirim ke quickfix · `Esc` tutup.

## 4. Explorer (sidebar)

| Tombol | Fungsi | Tombol | Fungsi |
|---|---|---|---|
| `Enter` / `l` | Buka file / folder | `h` | Tutup folder |
| `a` | File/folder baru (akhiri `/` = folder) | `r` | Rename |
| `d` | Hapus | `m` | Pindah |
| `c` | Copy ke… | `y` / `p` | Yank / paste file |
| `H` | Toggle file hidden | `I` | Toggle file gitignored |
| `Backspace` | Naik 1 folder | `.` | Jadikan folder root |
| `Z` | Tutup semua folder | `P` | Toggle preview |
| `]g` / `[g` | File berubah (git) berikut / sebelum | `]d` / `[d` | File error berikut / sebelum |
| `q` | Tutup Explorer | `?` | Semua tombol |

> Kotak "Copy to" / input lain muncul tak sengaja? Tekan `Esc` **dua kali**.

## 5. Kode / LSP (tracing)

| Shortcut | Fungsi |
|---|---|
| `F12` / `gd` | Go to definition |
| `Shift+F12` / `gr` | Find all references |
| `Ctrl+O` / `Ctrl+I` | Kembali / maju (setelah lompat) |
| `K` | Hover: tipe & dokumentasi |
| `F2` / `Space c r` | Rename symbol |
| `Space c a` | Quick fix / code action |
| `Space c d` | Tampilkan detail error di baris ini |
| `F8` | Lompat ke problem berikutnya |
| `]d` / `[d` | Diagnostic berikut / sebelum |

**Autocomplete:** muncul otomatis · `Tab` / `Shift+Tab` pilih · `Enter` terima · `Ctrl+Space` paksa muncul · `Ctrl+E` tutup.

## 6. Git (`Space g …`)

| Shortcut | Fungsi |
|---|---|
| `Space g g` | **Lazygit** (UI git lengkap) |
| `Space g d` | **Source Control**: file berubah + diff (toggle) |
| `]h` / `[h` | Perubahan berikut / sebelum |
| `Space g p` | Preview perubahan |
| `Space g a` | Stage/unstage perubahan (visual: seleksi) |
| `Space g A` | Stage seluruh file |
| `Space g r` / `Space g R` | Revert perubahan / seluruh file |
| `Space g b` | Blame baris ini |
| `Space g B` | Toggle blame inline |
| `Space g h` / `Space g H` | Riwayat file / riwayat branch |
| `Space g m` | Diff branch ini vs main (review PR) |
| `Space g w` | Ganti branch |
| `Space g s` / `Space g l` | Status / log |
| `Space g f` | Log file ini (lazygit) |

**Di lazygit:** `Space` stage · `a` stage semua · `c` commit · `P` push · `p` pull · `b` branch ·
`[` / `]` pindah tab · `?` bantuan · `q` keluar.

**Di diffview:** `Tab` file berikut · `-` stage/unstage file · `S` stage semua · `X` revert file ·
`Space g d` tutup.

## 7. Terminal

| Shortcut | Fungsi |
|---|---|
| `Ctrl+\` | Buka / sembunyikan terminal (proses tetap jalan) |
| `Esc Esc` | Keluar mode ketik terminal (untuk scroll / copy) |
| `i` | Kembali mengetik di terminal |
| `:split \| terminal` | Terminal tambahan di bawah |

## 8. Claude Code (`Space a …`)

| Shortcut | Fungsi |
|---|---|
| `Space a c` | Buka / tutup Claude (panel kanan) |
| `Space a f` | Fokus ke panel Claude |
| `Space a b` | Kirim file ini ke Claude |
| `Space a s` | (visual) Kirim seleksi ke Claude |
| `Space a a` / `Space a d` | Terima / tolak diff usulan Claude |
| `Space a r` / `Space a C` | Resume sesi / lanjutkan sesi terakhir |

## 9. Window & tab

| Shortcut | Fungsi |
|---|---|
| `Ctrl+H/J/K/L` | Pindah ke window kiri / bawah / atas / kanan |
| `:vsplit` / `:split` | Belah layar kanan / bawah |
| `Ctrl+W =` | Samakan ukuran window |
| `Ctrl+W o` | Tutup semua window lain |
| `Ctrl+W q` | Tutup window ini |

## 10. Perintah perawatan

| Perintah | Fungsi |
|---|---|
| `:Lazy` | Kelola plugin (`U` update, `S` sync) |
| `:Lazy restore` | Samakan versi plugin dengan `lazy-lock.json` |
| `:Mason` | Pasang language server / formatter (`i` install) |
| `:TSInstall <bahasa>` | Pasang syntax highlighting (butuh gcc + tree-sitter CLI) |
| `:LspInfo` / `:checkhealth` | Cek status LSP / kesehatan setup |
| `:ConformInfo` | Cek formatter |
