#!/bin/sh

# Git Commit on Lux directory
sudo git --git-dir=/var/www/html/Alpha/Lux/.git/ --work-tree=/var/www/html/Alpha/Lux/ add -A
sudo git --git-dir=/var/www/html/Alpha/Lux/.git/ --work-tree=/var/www/html/Alpha/Lux/ commit -m "Nightly Auto Commit"

# Mosly meant to pull down the README.md, should be the only externally edited file
sudo git --git-dir=/var/www/html/Alpha/Lux/.git/ --work-tree=/var/www/html/Alpha/Lux/ pull origin


# Git on Wiki with automatic updates
sudo awk -f /var/www/html/Alpha/wiki/break.awk /var/www/html/Alpha/Lux/README.md
sudo git add -A 
sudo git commit -m "Automatically updating Wiki from README.md file in Master Repository"
sudo git pull origin

