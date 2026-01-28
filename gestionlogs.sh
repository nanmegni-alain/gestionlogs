#!/bin/bash

LOGFILE="access.log"


echo "=== Début de l'analyse du fichier $LOGFILE ==="
echo ""

# ----------------------------
# PARTIE 1 : Accès à wp-login.php
# ----------------------------

echo "IP ayant tenté d'accéder à wp-login.php :"

grep "wp-login.php" "$LOGFILE" | cut -d " " -f1 |sort| uniq -c  > wp_moto.txt

cat wp_moto.txt

echo ""
echo "---------------fin partie 1---------------------------"
echo ""

# -----------------------------------------
# PARTIE 2 : Nombre élevé de requêtes (>100)
# -----------------------------------------
echo "IP avec un nombre de requêtes supérieur à 100 :"

# extraire les IP (champ 1) puis compter
cut -d " " -f1 "$LOGFILE"| sort | uniq -c | awk '$1 > 100 ' > high_moto.txt

cat high_moto.txt

echo ""
echo "-----------fin partie 2-------------------------------"
echo ""
