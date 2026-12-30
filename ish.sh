#!/bin/sh
# Carriers для iSH: установка и обновление.
#   wget -qO- https://raw.githubusercontent.com/yvl013/carriers/main/ish.sh | sh
BASE="${CARRIERS_BASE:-https://raw.githubusercontent.com/yvl013/carriers/main}"
SUM=b08fa58bd022fb8b62966d39d60b46408e6c37184d98a7183bbbb86c034bc2f3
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
