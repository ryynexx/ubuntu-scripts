#!/bin/bash

echo "Doing updates and upgrades..."
sudo apt update && sudo apt upgrade -y
echo "The system has been upgraded."

echo "Installing Google Chrome..."
wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
sudo dpkg -i google-chrome-stable_current_amd64.deb || sudo apt --fix-broken install -y
echo "Google Chrome installed."

echo "Installing VS Code..."
sudo snap install --classic code
echo "VS Code installed."

echo "Installing Slack..."
sudo snap install slack 
echo "Slack installed."

echo "Installing SSH..."
sudo apt install -y ssh
echo "SSH installed."

echo "Installing Vim..."
sudo apt install -y vim
echo "Vim installed."

echo "Installing Git..."
sudo apt install -y git 
echo "Git installed."

echo "Installing Neofetch..."
sudo apt install -y neofetch
echo "Neofetch installed."

echo "Removing Firefox..."
sudo snap remove firefox
sudo apt purge -y firefox
echo "Firefox removed."

echo "Removing Thunderbird..."
sudo snap remove thunderbird
sudo apt purge -y thunderbird
echo "Thunderbird removed."

echo "Cleaning system..."
sudo apt autoremove -y 
sudo apt autoclean
echo "System cleaned."

echo "Updating system again..."
sudo apt update && sudo apt upgrade -y
echo "System is up to date."
