#!/bin/sh

mkdir -pm 0700 \
    "${XDG_CACHE_HOME:-"$HOME/.cache"}" \
    "${XDG_CONFIG_HOME:-"$HOME/.config"}" \
    "${XDG_DATA_HOME:-"$HOME/.local/share"}" \
    "${XDG_STATE_HOME:-"$HOME/.local/state"}" \
    "${XDG_STATE_HOME:-"$HOME/.local/state"}/mpd" \
    "${XDG_STATE_HOME:-"$HOME/.local/state"}/vim"

case "$SHELL" in
    *"termux"* )
        pkg upgrade
        apt autoremove --purge

        pkg install \
            bash-completion git man ncurses-utils vim \
            cmatrix cowsay figlet fortune sl openssl-tool \
            curl dnsutils iproute2 nmap openssh whois

        dotfiles="${XDG_DATA_HOME:-"$HOME/.local/share"}/dotfiles"

        mkdir -pm 0700 "$dotfiles" \
            && git clone --bare "https://github.com/oersen/dotfiles.git" "$dotfiles" \
            && git --git-dir="$dotfiles" --work-tree="$HOME" checkout -f master

        exit
        ;;
esac

on="$(tput setaf 2)"
off="$(tput sgr0)"

pretty_print() {
    printf "%s[%s]%s\n" "$on" "$*" "$off"
}

pretty_print "add 'rpm fusion' repositories"
sudo dnf install \
    https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-"$(rpm -E %fedora)".noarch.rpm \
    https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-"$(rpm -E %fedora)".noarch.rpm

pretty_print "install additional packages"
sudo dnf install \
    android-tools \
    aria2 \
    asciiquarium \
    atool \
    awesome-vim-colorschemes \
    bash-completion \
    blueman \
    boxes \
    brightnessctl \
    bsd-games \
    calcurse \
    cifs-utils \
    cmatrix \
    cowsay \
    cups \
    dbus-tools \
    default-fonts \
    dnscrypt-proxy \
    espeak-ng \
    ethtool \
    exfatprogs \
    ffmpeg \
    figlet \
    firefox \
    foot \
    fortune-mod \
    fzf \
    galculator \
    git \
    gnome-themes-extra \
    grimshot \
    gvfs-mtp \
    gvfs-smb \
    highlight \
    igt-gpu-tools \
    imv \
    irssi \
    iwlwifi-dvm-firmware \
    libreoffice-calc \
    libreoffice-draw \
    libreoffice-impress \
    libreoffice-writer \
    libsixel-utils \
    libva-intel-driver \
    libva-utils \
    lolcat \
    lshw \
    lsof \
    lynx \
    mako \
    man-pages \
    mate-polkit \
    microcode_ctl \
    mozilla-ublock-origin \
    mpc \
    mpd \
    mpv \
    msmtp \
    mtr \
    ncdu \
    ncmpcpp \
    network-manager-applet \
    NetworkManager-bluetooth \
    NetworkManager-openconnect-gnome \
    NetworkManager-openvpn-gnome \
    NetworkManager-wifi \
    newsboat \
    nmap \
    pandoc-cli \
    papirus-icon-theme-dark \
    parallel \
    pass \
    pavucontrol \
    pciutils \
    pcmanfm \
    perl \
    perl\(Image::ExifTool\) \
    perl\(Perl::Critic\) \
    perl\(Perl::Tidy\) \
    pinentry-gnome3 \
    pipewire-pulseaudio \
    playerctl \
    plocate \
    pv \
    ranger \
    rng-tools \
    rsync \
    screen \
    ShellCheck \
    sl \
    smartmontools \
    swappy \
    sway \
    swayidle \
    swaylock \
    tcpdump \
    tmux \
    translate-shell \
    transmission-daemon \
    udiskie \
    unrar \
    usbutils \
    util-linux \
    vim-enhanced \
    vim-X11 \
    waybar \
    wdisplays \
    wev \
    wf-recorder \
    whois \
    wl-clipboard \
    wlr-randr \
    wlsunset \
    wofi \
    words \
    wshowkeys \
    xarchiver \
    yt-dlp \
    zathura-pdf-mupdf \
    zip

pretty_print "update all packages"
sudo dnf upgrade
sudo dnf autoremove

pretty_print "disable services"
sudo systemctl disable --now ModemManager.service sshd.service
