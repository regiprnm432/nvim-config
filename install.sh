#!/usr/bin/env bash
# Pasang Neovim + tools pendukung ke ~/.local (tanpa sudo), lalu pasang plugin.
# Pakai: git clone https://github.com/regiprnm432/nvim-config ~/.config/nvim && ~/.config/nvim/install.sh
set -euo pipefail

BIN="$HOME/.local/bin"; OPT="$HOME/.local/opt"
mkdir -p "$BIN" "$OPT"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
ARCH=$(uname -m)   # x86_64 / aarch64

latest_asset() { # repo, regex
  curl -fsSL "https://api.github.com/repos/$1/releases/latest" | grep -oE "https://[^\"]*$2" | head -1
}

echo "==> Neovim"
NV_ARCH=$([ "$ARCH" = "aarch64" ] && echo arm64 || echo x86_64)
curl -fsSL "https://github.com/neovim/neovim/releases/latest/download/nvim-linux-$NV_ARCH.tar.gz" | tar -xz -C "$OPT"
ln -sf "$OPT/nvim-linux-$NV_ARCH/bin/nvim" "$BIN/nvim"

echo "==> ripgrep, fd"
for repo in BurntSushi/ripgrep sharkdp/fd; do
  url=$(latest_asset "$repo" "$ARCH-unknown-linux-musl\.tar\.gz")
  [ -z "$url" ] && url=$(latest_asset "$repo" "$ARCH-unknown-linux-gnu\.tar\.gz")
  curl -fsSL "$url" | tar -xz -C "$TMP"
done
cp "$TMP"/ripgrep-*/rg "$TMP"/fd-*/fd "$BIN/"

echo "==> lazygit"
LG_ARCH=$([ "$ARCH" = "aarch64" ] && echo arm64 || echo x86_64)
curl -fsSL "$(latest_asset jesseduffield/lazygit "lazygit_[^\"]*_linux_$LG_ARCH\.tar\.gz")" | tar -xz -C "$TMP" lazygit
mv "$TMP/lazygit" "$BIN/"

case ":$PATH:" in
  *":$BIN:"*) ;;
  *) echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"; export PATH="$BIN:$PATH"
     echo "   (menambahkan ~/.local/bin ke PATH di ~/.bashrc)";;
esac

echo "==> Plugin (versi sesuai lazy-lock.json)"
"$BIN/nvim" --headless "+Lazy! restore" +qa

echo
echo "Selesai! Jalankan: nvim"
echo "Language server terpasang otomatis saat pertama membuka file (lihat :Mason)."
echo "Jangan lupa pasang Nerd Font di terminal (lihat README)."
