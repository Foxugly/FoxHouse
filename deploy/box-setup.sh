#!/usr/bin/env bash
#
# FoxHouse — préparation de la machine, UNE fois, en root (relançable sans risque).
#
# L'application a son propre utilisateur Unix, sans sudo (OPERATIONS.md §3.31) :
#   /srv/foxhouse/FoxHouse   code et venv, foxhouse:foxhouse 750 — illisible pour les autres sites
#   /srv/foxhouse/www        site Angular et statiques de l'admin, groupe www-data : nginx ne lit que cela
set -euo pipefail
umask 027
ROOT=/srv/foxhouse
id foxhouse >/dev/null 2>&1 || useradd --system --user-group --home-dir "$ROOT" --no-create-home --shell /usr/sbin/nologin foxhouse
install -d -m 755 -o root -g root "$ROOT"
install -d -m 750 -o foxhouse -g foxhouse "$ROOT/FoxHouse"
install -d -m 2750 -o foxhouse -g www-data "$ROOT/www"
echo "[box-setup] $(id foxhouse) ; $ROOT prêt"
