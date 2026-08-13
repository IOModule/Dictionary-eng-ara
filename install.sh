#!/usr/bin/env sh

set -eu

SOURCE_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
INSTALL_DIR=${MEAN_INSTALL_DIR:-"$HOME/.local/bin"}
UPDATE_PATH=1

usage() {
  cat <<'EOF'
Usage: install.sh [--install-dir DIR] [--no-path-update]

Installs the offline mean command for Linux/macOS.
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --install-dir)
      [ $# -ge 2 ] || { usage >&2; exit 1; }
      INSTALL_DIR=$2
      shift 2
      ;;
    --no-path-update)
      UPDATE_PATH=0
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'Unknown option: %s\n' "$1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

mkdir -p "$INSTALL_DIR"
cp "$SOURCE_DIR/mean.py" "$INSTALL_DIR/mean.py"
cp "$SOURCE_DIR/engAraDictionary.sql" "$INSTALL_DIR/engAraDictionary.sql"

cat > "$INSTALL_DIR/mean" <<'EOF'
#!/usr/bin/env sh

set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

if command -v python3 >/dev/null 2>&1; then
  exec python3 "$SCRIPT_DIR/mean.py" "$@"
fi

exec python "$SCRIPT_DIR/mean.py" "$@"
EOF

chmod +x "$INSTALL_DIR/mean"

if [ "$UPDATE_PATH" -eq 1 ]; then
  for rc in "$HOME/.profile" "$HOME/.bashrc" "$HOME/.bash_profile" "$HOME/.zprofile" "$HOME/.zshrc"; do
    mkdir -p "$(dirname "$rc")"
    touch "$rc"
    if ! grep -Fqs 'MEAN_OFFLINE_TRANSLATOR' "$rc"; then
      {
        printf '\n# MEAN_OFFLINE_TRANSLATOR\n'
        printf 'export PATH="%s:$PATH"\n' "$INSTALL_DIR"
      } >> "$rc"
    fi
  done
fi

printf 'Installed mean to %s\n' "$INSTALL_DIR"
printf 'Open a new terminal to use: mean hello\n'
