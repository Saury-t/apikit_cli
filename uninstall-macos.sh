#!/usr/bin/env bash
set -euo pipefail

if [[ "$(uname -s)" != 'Darwin' ]]; then
  echo '此卸载脚本仅适用于 macOS。' >&2
  exit 1
fi

install_dir="$HOME/.local/share/apikit-cli"
target="$install_dir/apikit"
link="$HOME/.local/bin/apikit"
path_line='export PATH="$HOME/.local/bin:$PATH" # apikit-cli'

if [[ -L "$link" ]] && [[ "$(readlink "$link")" == "$target" ]]; then
  rm -- "$link"
fi
if [[ -f "$target" ]]; then
  rm -- "$target"
fi
rmdir "$install_dir" 2>/dev/null || true

for profile in "$HOME/.zshrc" "$HOME/.bash_profile"; do
  if [[ -f "$profile" ]] && grep -Fqx "$path_line" "$profile"; then
    temp_file="$(mktemp "${TMPDIR:-/tmp}/apikit-profile.XXXXXXXX")"
    awk -v line="$path_line" '$0 != line' "$profile" > "$temp_file"
    cat "$temp_file" > "$profile"
    rm -- "$temp_file"
  fi
done

echo 'Apikit macOS 独立版已卸载。打开新的终端窗口后，PATH 更新生效。'
