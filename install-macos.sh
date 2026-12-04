#!/usr/bin/env bash
set -euo pipefail

if [[ "$(uname -s)" != 'Darwin' ]]; then
  echo '此安装脚本仅适用于 macOS。' >&2
  exit 1
fi

case "$(uname -m)" in
  arm64) asset='apikit-macos-arm64.tar.gz' ;;
  x86_64) asset='apikit-macos-x64.tar.gz' ;;
  *) echo '不支持当前 Mac 的处理器架构。' >&2; exit 1 ;;
esac

install_dir="$HOME/.local/share/apikit-cli"
bin_dir="$HOME/.local/bin"
target="$install_dir/apikit"
link="$bin_dir/apikit"
path_line='export PATH="$HOME/.local/bin:$PATH" # apikit-cli'

if [[ -L "$link" ]]; then
  if [[ "$(readlink "$link")" != "$target" ]]; then
    echo "安装已停止：$link 已指向其他程序。" >&2
    exit 1
  fi
elif [[ -e "$link" ]]; then
  echo "安装已停止：$link 已存在。" >&2
  exit 1
fi

temp_dir="$(mktemp -d "${TMPDIR:-/tmp}/apikit-cli.XXXXXXXX")"
trap 'rm -rf -- "$temp_dir"' EXIT
base_url='https://github.com/Saury-t/apikit_cli/releases/latest/download'

curl -fsSL "$base_url/$asset" -o "$temp_dir/$asset"
curl -fsSL "$base_url/$asset.sha256" -o "$temp_dir/$asset.sha256"
expected="$(tr -d '[:space:]' < "$temp_dir/$asset.sha256")"
actual="$(shasum -a 256 "$temp_dir/$asset" | awk '{print $1}')"
if [[ "$actual" != "$expected" ]]; then
  echo '下载文件的 SHA-256 校验失败，安装已停止。' >&2
  exit 1
fi

tar -xzf "$temp_dir/$asset" -C "$temp_dir"
codesign --verify "$temp_dir/apikit"
mkdir -p "$install_dir" "$bin_dir"
install -m 755 "$temp_dir/apikit" "$target"
ln -sfn "$target" "$link"

for profile in "$HOME/.zshrc" "$HOME/.bash_profile"; do
  if [[ ! -f "$profile" ]] || ! grep -Fqx "$path_line" "$profile"; then
    printf '\n%s\n' "$path_line" >> "$profile"
  fi
done

echo "Apikit 已安装到 $target"
"$target" -V
echo '打开新的终端窗口后，运行 apikit -h。'
