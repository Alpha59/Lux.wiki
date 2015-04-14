#!/bin/sh
sudo awk -f /var/www/html/Alpha/wiki/break.awk /var/www/html/Alpha/Lux/README.md
sudo git add -A 
sudo git commit -m "Automatically updating Wiki from README.md file in Master Repository"
