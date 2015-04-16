#!/bin/sh

# Git Commit on Lux directory
echo "Committing Lux to local directory" 
sudo git --git-dir=/var/www/html/Alpha/Lux/.git/ --work-tree=/var/www/html/Alpha/Lux/ add -A
sudo git --git-dir=/var/www/html/Alpha/Lux/.git/ --work-tree=/var/www/html/Alpha/Lux/ commit -m "Nightly Auto Commit"

echo "Pulling down Alpha59"
# Mosly meant to pull down the README.md, should be the only externally edited file
sudo git --git-dir=/var/www/html/Alpha/Lux/.git/ --work-tree=/var/www/html/Alpha/Lux/ pull origin


# Git on Wiki with automatic updates
echo "Breaking file"
sudo awk -f /var/www/html/Alpha/wiki/break.awk /var/www/html/Alpha/Lux/README.md
echo "Committing and Pushing wiki"
sudo git --git-dir=/var/www/html/Alpha/wiki/.git/ --work-tree=/var/www/html/Alpha/wiki/ add -A
sudo git --git-dir=/var/www/html/Alpha/wiki/.git/ --work-tree=/var/www/html/Alpha/wiki/ commit -m "Automatically updating Wiki from README.md file in Master Repository"
sudo git --git-dir=/var/www/html/Alpha/wiki/.git/ --work-tree=/var/www/html/Alpha/wiki/ push origin

