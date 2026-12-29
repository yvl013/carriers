#!/bin/sh
# Carriers для iSH: установка и обновление.
#   wget -qO- https://raw.githubusercontent.com/yvl013/carriers/main/ish.sh | sh
BASE="${CARRIERS_BASE:-https://raw.githubusercontent.com/yvl013/carriers/main}"
SUM=4b9222b28cfc79c5c0ea955e07832d1bafd3d4d77e981774d200ed88aa4f643b
BIN=/usr/local/bin/carriers
NEW="$BIN.new"
AUTO='command -v carriers >/dev/null && [ -t 0 ] && carriers # Carriers'

main() {
  case "$(uname -m)" in i?86) ;; *) echo "Этот файл только для iSH на iPhone."; exit 1 ;; esac
  mkdir -p /usr/local/bin
  echo "Скачиваю Carriers..."
  if ! wget -qO "$NEW" "$BASE/ish/carriers"; then
    rm -f "$NEW"; echo "Не скачалось. Проверьте интернет и повторите."; exit 1
  fi
  if [ "$(sha256sum "$NEW" | cut -d' ' -f1)" != "$SUM" ]; then
    rm -f "$NEW"; echo "Файл повреждён или уже обновился. Повторите через пару минут."; exit 1
  fi
  chmod 755 "$NEW" && mv "$NEW" "$BIN" || exit 1
  echo "Установлено."
  # Отключить: carriers --no-autostart
  grep -qs '# Carriers' "$HOME/.profile" || echo "$AUTO" >>"$HOME/.profile"
  exec "$BIN" </dev/tty
}
main
