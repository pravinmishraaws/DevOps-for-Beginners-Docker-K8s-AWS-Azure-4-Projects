#!/bin/bash
# Break-fix drill for the lecture "Five Things Are Broken on Your Server".
# Please do not read this file before you have done the drill!
# Use it only on your own practice server with the Mini Finance website.
#   bash break.sh 1 ... 5    break one thing
#   bash break.sh fix        put everything back

SITE=/var/www/html
CONF=/etc/nginx/sites-available/default
SAVE=/var/tmp/break-fix-drill

# sudo, because call 2 closes the folder for normal users.
if ! sudo test -f "$SITE/wallet.html" || [ ! -f "$CONF" ]; then
  echo "Mini Finance or the Nginx settings are missing here. Nothing was changed."
  exit 1
fi

# Keep one good copy of the website and the settings, made before the first break.
if [ ! -d "$SAVE" ]; then
  if ! sudo test -f "$SITE/index.html" || ! sudo nginx -t 2>/dev/null; then
    echo "The website is not healthy yet. Repair it first, then start the drill."
    exit 1
  fi
  sudo mkdir -p "$SAVE"
  sudo cp -p "$SITE/index.html" "$SAVE/index.html"
  sudo cp -p "$CONF" "$SAVE/default"
fi

case "$1" in
  1) sudo systemctl disable --now nginx >/dev/null 2>&1 ;;
  2) sudo chmod 700 "$SITE" ;;
  3) sudo rm -f "$SITE/index.html" ;;
  4) sudo sed -i 's#^\([[:space:]]*root /var/www/html\);#\1#' "$CONF"
     sudo systemctl restart nginx >/dev/null 2>&1 ;;
  5) for i in 1 2; do nohup yes >/dev/null 2>&1 & done ;;
  fix)
     pkill -u "$USER" -x yes
     sudo chmod 755 "$SITE"
     sudo cp -p "$SAVE/index.html" "$SITE/index.html"
     sudo cp -p "$SAVE/default" "$CONF"
     sudo systemctl enable nginx >/dev/null 2>&1
     sudo systemctl restart nginx
     echo "Everything is back."
     exit 0 ;;
  *) echo "Use: bash break.sh 1, 2, 3, 4, 5 or fix"; exit 1 ;;
esac
echo "Call number $1 is waiting. Open your website and find the reason."
