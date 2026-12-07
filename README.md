# nvim-config

Setup Neovim ringan dengan fitur mirip VS Code, dioptimalkan untuk WSL + Claude Code.

## Install di device baru

```bash
git clone https://github.com/regiprnm432/nvim-config ~/.config/nvim
~/.config/nvim/install.sh
```

Script memasang **Neovim, ripgrep, fd, lazygit** ke `~/.local` (tanpa sudo), lalu semua plugin
dengan versi yang sama persis (`lazy-lock.json`).

Opsional:
- **Nerd Font** di terminal (mis. *JetBrainsMono Nerd Font* dari nerdfonts.com) agar ikon tampil.
- `sudo apt install unzip build-essential` (untuk sebagian paket Mason & `:TSInstall`).
- **.NET SDK** untuk language server C# (`csharp_ls`).
- **Claude Code CLI** (`claude`) untuk integrasi `Space a ...`.

## Sinkron perubahan

```bash
cd ~/.config/nvim
git pull                       # ambil perubahan dari device lain, lalu di nvim: :Lazy restore
git add -A && git commit -m "..." && git push   # kirim perubahan
```

## Shortcut utama (`Space` = leader, tekan Space lalu tunggu untuk daftar lengkap)

Cheatsheet lengkap: [CHEATSHEET.md](CHEATSHEET.md), atau tekan `Space ?` di Neovim.

| Fungsi | Shortcut |
|---|---|
| Cari file / explorer / terminal | `Ctrl+P` / `Ctrl+B` / `Ctrl+\` |
| Cari teks di semua file | `Space f g` |
| Command palette | `Space :` |
| Save / komentar | `Ctrl+S` / `Ctrl+/` |
| Definition / references / rename | `F12` `gd` / `Shift+F12` `gr` / `F2` |
| Kembali / maju | `Ctrl+O` / `Ctrl+I` |
| Quick fix / format / problems | `Space c a` / `Space c f` / `Space f d` |
| Lazygit / Source Control (diff) | `Space g g` / `Space g d` |
| Stage / revert / blame | `Space g a` / `Space g r` / `Space g b` |
| Claude: toggle / kirim file / kirim seleksi | `Space a c` / `Space a b` / `Space a s` |
| Claude: terima / tolak diff | `Space a a` / `Space a d` |

## Struktur

```
init.lua
lua/config/   options, keymaps, lazy (plugin manager)
lua/plugins/  ui, snacks, editor, git, lsp, completion, claude
```
