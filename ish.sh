#!/bin/sh
# Carriers для iSH: установка и обновление.
#   wget -qO- https://raw.githubusercontent.com/yvl013/carriers/main/ish.sh | sh
BASE="${CARRIERS_BASE:-https://raw.githubusercontent.com/yvl013/carriers/main}"
SUM=ef927d4a9b8a1fafaf1aa4892db1e512770f20e4837252cf4e2e39f6363000b0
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
