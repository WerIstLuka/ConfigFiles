#!/bin/bash

set -e

echo "this only works on systems with apt installed"
echo "set mirror to fastest available to speed up install"
read -r -p "enter \"done\" to continue: " continue

if [ "$continue" != "done" ]; then
	exit
fi

echo "updating and installing packages"
sudo apt update && sudo apt upgrade -y
sudo apt install -y steam dconf-cli openssh-server zoxide eza extrepo ghex gimp kdenlive obs-studio virt-manager libvirt-daemon-system libvirt-clients git gcc g++ openjdk-8-jdk openjdk-17-jdk radeontop scanmem geary micro lutris golang htop meld oathtool gh python3-pip xapp-vorbiscomment-thumbnailer supertuxkart gnome-terminal
#out of repo stuff
sudo extrepo enable librewolf

# legacy function, i'll keep it just in case. Might be useful
downloadGitRelease(){
	url=$(curl -i $1 | sed 's/\r$//' | grep -Po "(?<=location: ).+" | sed s/tag/download/)
	wget $url/$2
}

# legacy function, i'll keep it just in case. Might be useful
getGitReleaseVersion(){
	curl --silent "https://api.github.com/repos/$1/releases/latest" | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/' | cut -c 2-
}

# prefer to use this function for downloading from github
getGitDirectLink(){
	curl --silent "https://api.github.com/repos/$1/releases/latest" | grep -Po '(?<="browser_download_url": ").+(?=")'
}

pushd OTHER/packages

# wget $(getGitDirectLink "KSP-CKAN/CKAN" | grep ".deb")
# ckan broken
wget $(getGitDirectLink "robiot/xclicker" | grep ".deb" | grep "amd64")
wget $(getGitDirectLink "WerIstLuka/20.3-Mint-Y-Luka-Icons" | grep ".deb")
wget $(getGitDirectLink "WerIstLuka/20.3-Mint-Y-Luka-Themes" | grep ".deb")
wget $(getGitDirectLink "WerIstLuka/ds3stop" | grep ".deb")
wget $(getGitDirectLink "WerIstLuka/Int" | grep ".deb" | grep "amd64")
wget $(getGitDirectLink "WerIstLuka/LukaMenu" | grep ".deb")
wget $(getGitDirectLink "PrismLauncher/PrismLauncher" | grep "Linux-x86_64.AppImage$")
# wget $(getGitDirectLink "mullvad/mullvadvpn-app" | grep -v "beta" | grep "amd64.deb$")
# mullvad changed something with their github releases

wget "https://discord.com/api/downloads/distributions/app/installers/latest?channel=stable&platform=linux&arch=x64" -O discord.deb

echo "https://www.spotify.com/us/download/linux" > ~/IMPORTANT_LINKS
# mullvad vpn is already downloaded from github so I at least get a secure connection
# but that will not get updated so I also put it in the file
echo "https://mullvad.net/en/help/install-mullvad-app-linux#ubuntu-debian" > ~/IMPORTANT_LINKS
echo "https://vencord.dev/download/#linux" > ~/IMPORTANT_LINKS
echo "https://github.com/SpotX-Official/SpotX-Bash" > ~/IMPORTANT_LINKS
echo "https://neutrino.ahwoo.com/#linux" > ~/IMPORTANT_LINKS

wget https://dtinth.github.io/comic-mono-font/ComicMono.ttf -O ComicMono.ttf > /dev/null

popd

sudo apt update
sudo apt install librewolf -y
sudo apt deb ./OTHER/packages/*.deb

sudo chown -R root:root etc
sudo cp -r etc /
sudo chown root:root ./OTHER/packages/ComicMono.ttf
sudo mv ./OTHER/packages/ComicMono.ttf /usr/share/fonts

echo "installing applets"
git clone https://github.com/linuxmint/cinnamon-spices-applets > /dev/null
pushd cinnamon-spices-applets/ > /dev/null
cp -r {gpumonitor@axel358/files/*,cpu-monitor-text@gnemonix/files/*,multicore-sys-monitor@ccadeptic23/files/*,mem-monitor-text@datanom.net/files/*} ~/.local/share/cinnamon/applets/
popd > /dev/null

echo "installing extensions"
git clone https://github.com/linuxmint/cinnamon-spices-extensions > /dev/null
pushd cinnamon-spices-extensions > /dev/null
cp -r {transparent-panels@germanfr/files/*,compiz-windows-effect@hermes83.github.com/files/*,opacify@anish.org/files/*,opacity-slider@neatnit/files/*,user-shadows@nathan818fr/files/*,BlurCinnamon@klangman/files/*} ~/.local/share/cinnamon/extensions/
popd > /dev/null

echo "applying .config"
cp -r home/luka/.config ~/

echo "applying .local"
cp -r home/luka/.local ~/

echo "applying other dot files"
cp home/luka/.bashrc home/luka/.profile ~/

echo "applying dconf settings"
dconf load / < OTHER/dconf/dconf
