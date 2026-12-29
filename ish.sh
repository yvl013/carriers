#!/bin/sh
# Carriers для iSH: установка и обновление.
#   wget -qO- https://raw.githubusercontent.com/yvl013/carriers/main/ish.sh | sh
BASE="${CARRIERS_BASE:-https://raw.githubusercontent.com/yvl013/carriers/main}"
SUM=6957eb07f43aef7d3ea6009e9cd3f0c9a778cf650305b453db0ab0031f5b1997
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
  if ! grep -qs '# Carriers$' "$HOME/.profile"; then
    printf '\nОткрывать Carriers сразу при запуске iSH?\n1  Да\n0  Нет\n> '
    read -r a </dev/tty
    [ "$a" = 1 ] && echo "$AUTO" >>"$HOME/.profile"
  fi
  printf '\nВ следующий раз наберите: carriers\n\n'
  exec "$BIN" </dev/tty
}
main
