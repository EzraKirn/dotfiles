#!/usr/bin/env bash

## --- Configure --- ###
load_packages() {
  PACMAN_PACKAGES=(
    alacritty                 # terminal emulator
    arduino-cli               # compile and upload Arduino sketches from the command line
    base                      # minimal core system
    base-devel                # compilers and build tools (needed to build yay)
    bluetui                   # terminal UI for bluetooth
    bluez                     # bluetooth stack
    bluez-utils               # bluetoothctl and other bluetooth tools
    brightnessctl             # screen brightness control
    calcurse                  # terminal calendar
    clang                     # C/C++ compiler and language server
    cmake                     # C/C++ build system generator
    csvlens                   # terminal CSV viewer
    discord                   # chat
    docker                    # container engine
    docker-compose            # run multi-container setups (Postgres etc.)
    dosfstools                # FAT tools for the boot partition (ESP)
    doxygen                   # documentation generator
    dunst                     # notification daemon
    efibootmgr                # edit UEFI boot entries and boot order
    evince                    # PDF viewer
    fastfetch                 # system info in the terminal
    feh                       # wallpaper setter and image viewer
    fish                      # login shell
    freecad                   # 3D CAD
    git                       # version control
    graphviz                  # draw graphs and diagrams (dot)
    htop                      # process monitor
    i3-wm                     # tiling window manager
    i3lock                    # screen locker
    imagemagick               # convert and edit images from the command line
    inkscape                  # vector graphics editor
    intel-media-driver        # Intel hardware video decoding
    intel-ucode               # Intel CPU microcode updates
    kicad                     # electronics design (schematics, PCB)
    kicad-library             # KiCad symbols and footprints
    lazygit                   # terminal UI for git
    less                      # pager for long output and man pages
    libnotify                 # notify-send for sending notifications
    linux                     # main kernel
    linux-firmware            # firmware blobs for hardware (wifi, GPU, ...)
    linux-lts                 # LTS kernel, the rescue kernel (boots on Intel graphics only)
    lldb                      # debugger (lldb-dap for neovim)
    luacheck                  # Lua linter
    ly                        # login screen
    maim                      # screenshots
    man-db                    # man command and man page database
    man-pages                 # Linux manual pages (system calls, libc) valid
    mesa                      # Intel 3D graphics (OpenGL)
    mkinitcpio                # builds the initramfs
    neovim                    # editor
    network-manager-applet    # network tray icon
    networkmanager            # wifi and network management
    nftables                  # firewall (rules in /etc/nftables.conf) added
    ninja                     # fast build tool used with cmake
    nmap                      # network scanner
    noto-fonts-emoji          # emoji font
    npm                       # node package manager
    nvidia-open               # NVIDIA kernel driver (open modules)
    nvidia-prime              # prime-run, run a program on the NVIDIA GPU
    nvidia-settings           # NVIDIA settings GUI
    nvidia-utils              # NVIDIA userspace driver, nvidia-smi
    obsidian                  # notes
    octave                    # maths and numerical computing
    openssh                   # ssh client and server tools
    pacman-contrib            # paccache (package cache cleanup) and other pacman tools
    pavucontrol               # audio volume control GUI
    picocom                   # serial terminal (Arduino, serial ports)
    picom                     # compositor (transparency, no tearing)
    pipewire                  # audio and video server
    pipewire-alsa             # ALSA applications use PipeWire
    pipewire-jack             # JACK applications use PipeWire (stops pacman asking which JACK provider)
    pipewire-pulse            # PulseAudio applications use PipeWire
    playerctl                 # media keys (play, pause, next)
    polybar                   # status bar
    python                    # Python interpreter
    python-pipx               # install Python command-line tools in isolated environments
    reflector                 # picks fast mirrors for pacman
    ripgrep                   # fast text search (rg)
    rofi                      # application launcher
    rofi-calc                 # calculator inside rofi
    rsync                     # file sync and copy (used for migration)
    rust                      # Rust compiler and cargo
    smartmontools             # disk health (smartctl)
    sof-firmware              # audio firmware for this laptop
    spotify-launcher          # installs and starts Spotify
    texlive-basic             # core TeX Live
    texlive-bibtexextra       # extra bibliography tools
    texlive-binextra          # extra TeX programs
    texlive-context           # ConTeXt typesetting system
    texlive-fontsextra        # extra fonts for TeX
    texlive-fontsrecommended  # recommended fonts for TeX
    texlive-fontutils         # font tools for TeX
    texlive-formatsextra      # extra TeX formats
    texlive-games             # typesetting chess, go and other games
    texlive-humanities        # packages for humanities documents
    texlive-langpolish        # Polish language support
    texlive-latex             # LaTeX base
    texlive-latexextra        # extra LaTeX packages
    texlive-latexrecommended  # recommended LaTeX packages
    texlive-luatex            # LuaTeX engine
    texlive-mathscience       # maths and science packages
    texlive-metapost          # MetaPost graphics language
    texlive-music             # music typesetting
    texlive-pictures          # TikZ and other graphics packages
    texlive-plaingeneric      # plain TeX and generic packages
    texlive-pstricks          # PostScript graphics for TeX
    texlive-publishers        # templates for journals and publishers
    texlive-xetex             # XeTeX engine
    timeshift                 # system snapshots (scheduled ones also need cronie, which is not installed)
    tlp                       # battery saving
    tree                      # directory listing as a tree
    tree-sitter-cli           # syntax parsers for neovim
    ttf-hack-nerd             # Hack font with icons (terminal, polybar)
    ttf-nerd-fonts-symbols    # icon symbols for any font
    udiskie                   # auto-mount USB drives
    udisks2                   # disk mounting service used by udiskie
    unrar                     # unpack .rar archives
    unzip                     # unpack .zip archives
    vulkan-intel              # Intel Vulkan
    wget                      # download files
    wireplumber               # PipeWire session manager
    xclip                     # clipboard from the command line
    xcolor                    # colour picker
    xdg-utils                 # default applications (xdg-open)
    xkeyboard-config          # keyboard layout definitions
    xorg-server               # X11 display server
    xorg-setxkbmap            # set keyboard layout
    xorg-xinit                # startx
    xorg-xprop                # window properties
    xorg-xrandr               # monitor setup
    xorg-xset                 # screensaver and other X settings
    xss-lock                  # runs the screen locker on idle or suspend
    zip                       # create .zip archives
    zram-generator            # compressed swap in RAM
    # gtk3                    # all below are dependencies for firefo-ESR if fucked try running ldd ~/.local/opt/firefox-esr/firefox/firefox | grep "not found" ldd ~/.local/opt/firefox-esr/firefox/libxul.so | grep "not found" and installing those
    # nss
    # alsa-lib
    # libxt 
    # dbus-glib
  )

  YAY_PACKAGES=(
  )
}

link_configs() {
  create_symlink "$HOME/dotfiles/alacritty"           "$HOME/.config/alacritty"
  create_symlink "$HOME/dotfiles/calcurse"            "$HOME/.config/calcurse"
  create_symlink "$HOME/dotfiles/dunst"               "$HOME/.config/dunst"
  local PROFILE=( "$HOME/.config/mozilla/firefox"/*.default-esr )
  create_symlink "$HOME/dotfiles/firefox/user.js"     "$PROFILE/user.js"
  create_symlink "$HOME/dotfiles/fish"                "$HOME/.config/fish"
  create_symlink "$HOME/dotfiles/git"                 "$HOME/.config/git"
  create_symlink "$HOME/dotfiles/i3"                  "$HOME/.config/i3"
  create_symlink "$HOME/dotfiles/lazygit"             "$HOME/.config/lazygit"
  create_symlink "$HOME/dotfiles/nvim"                "$HOME/.config/nvim"
  create_symlink "$HOME/dotfiles/picom"               "$HOME/.config/picom"
  create_symlink "$HOME/dotfiles/polybar"             "$HOME/.config/polybar"
  create_symlink "$HOME/dotfiles/rofi"                "$HOME/.config/rofi"
  local f
  for f in "$HOME/dotfiles/_desktop"/*.desktop; do
    if [ ! -e "$f" ]; then continue; fi
    create_symlink "$f" "$HOME/.local/share/applications/$(basename "$f")"
  done
}


install_etc_configs() {
  say "Copying configs to /etc"
  copy_etc "$HOME/dotfiles/_etc/zram-generator.conf"   /etc/systemd/zram-generator.conf               # compressed swap in RAM
  copy_etc "$HOME/dotfiles/_etc/lid-and-power.conf"    /etc/systemd/logind.conf.d/lid-and-power.conf  # lid close locks the screen (needs xss-lock running)
  copy_etc "$HOME/dotfiles/_etc/daemon.json"           /etc/docker/daemon.json                        # DNS servers for containers
  copy_etc "$HOME/dotfiles/_etc/config.ini"            /etc/ly/config.ini                             # login screen (animation = matrix)
  copy_etc "$HOME/dotfiles/_etc/reflector.conf"        /etc/xdg/reflector/reflector.conf   # mirror list settings for reflector.timer

}
 
## --- Helpers --- ###
TS=$(date +%Y%m%d-%H%M%S)

start_LOG (){
  if [ ! -e "$HOME/dotfiles/_setup/LOG" ]; then
    mkdir "$HOME/dotfiles/_setup/LOG"
  fi
  exec > >(tee -a "$HOME/dotfiles/_setup/LOG/setup-$TS.log") 2>&1
  printf '\n\033[1m==> Starting log at %s\033[0m\n' "$TS"
}

say() { printf '\n==> %s\n' "$*"; }
say_bold() { printf '\n\033[1m==> %s\033[0m\n' "$*"; }

create_symlink() {
  local src=$1 dst=$2
  local backup="$HOME/.config-backup/$TS"
  local rel

  # 1. the source must exist
  if [ ! -e "$src" ]; then
    echo "Not in the dotfiles repo: $src"
    exit 1
  fi

  # 2. already linked correctly: nothing to do
  if [ -L "$dst" ]; then
    if [ "$(readlink -f "$dst")" = "$(readlink -f "$src")" ]; then
      echo "ok      $dst"
      return
    fi
  fi

  # 3. something else is in the way: move it to the backup folder
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    rel=${dst#"$HOME"/}
    mkdir -p "$backup/$(dirname "$rel")"
    mv "$dst" "$backup/$rel"
    echo "moved   $dst -> $backup/$rel"
  fi

  # 4. create the parent folder if needed, then the link
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "linked  $dst -> $src"
}

verifyInstalledPackages() {
  say "Installed packages against the lists"
  load_packages
  local listed
  listed=$(printf '%s\n' "${PACMAN_PACKAGES[@]}" ${YAY_PACKAGES[@]+"${YAY_PACKAGES[@]}"} yay-bin yay-bin-debug | sort -u)

  echo "== in the lists, not installed =="
  comm -23 <(echo "$listed") <(pacman -Qq | sort -u)
  echo
  echo "== installed by you, not in the lists =="
  comm -13 <(echo "$listed") <(pacman -Qqe | sort -u)
}

copy_etc() {
  local src=$1 dst=$2 mode=${3:-644}
  if [ ! -f "$src" ]; then
    echo "Not in the dotfiles repo: $src"
    exit 1
  fi
  sudo install -Dm"$mode" "$src" "$dst"
  echo "copied  $src -> $dst"
}

## --- Installers --- ###

install_packages() {
  say "Installing pacman packages"
  load_packages
  if [ "${#PACMAN_PACKAGES[@]}" -eq 0 ]; then echo "none listed"; return; fi
  sudo pacman -Syu --needed --noconfirm "${PACMAN_PACKAGES[@]}"
}

setup_nvim() {
  say "Restoring Neovim plugins"
  if ! nvim --headless "+Lazy! restore" +qa; then
    echo "Neovim plugin restore failed, run :Lazy restore inside nvim"
  fi
}

install_yay() {
  say "Installing yay"

  if command -v yay >/dev/null; then
    echo "yay already installed: $(command -v yay)"
    return
  fi

  local dir="$HOME/.cache/aur/yay-bin"
  mkdir -p "$HOME/.cache/aur"
  rm -rf "$dir"
  git clone https://aur.archlinux.org/yay-bin.git "$dir"
  ( cd "$dir" && makepkg -si --noconfirm )
}

install_yay_packages() {
  say "Installing yay packages"
  load_packages
  if [ "${#YAY_PACKAGES[@]}" -eq 0 ]; then echo "none listed"; return; fi
  yay -S --needed --noconfirm "${YAY_PACKAGES[@]}"
}

install_firefox_esr() {
  say "Installing Firefox ESR from Mozilla"
  local dir="$HOME/.local/opt/firefox-esr" tmp="/tmp/firefox-esr.tar"
  mkdir -p "$dir" "$HOME/.local/bin" "$HOME/.local/share/applications"
  if [ ! -x "$dir/firefox/firefox" ]; then
    curl -fL -o "$tmp" "https://download.mozilla.org/?product=firefox-esr-latest-ssl&os=linux64&lang=en-US"
    tar -xf "$tmp" -C "$dir"
    rm -f "$tmp"
  fi
  ln -sfn "$dir/firefox/firefox" "$HOME/.local/bin/firefox-esr"
  install -Dm644 "$dir/firefox/browser/chrome/icons/default/default128.png" "$HOME/.local/share/icons/hicolor/128x128/apps/firefox-esr.png"
  if ! compgen -G "$HOME/.config/mozilla/firefox/*.default-esr" >/dev/null; then
    timeout 20 "$dir/firefox/firefox" --headless about:blank || true   # first start creates the profile; stopped after 20 s
  fi
}

install_claude_code() {
  say "Installing Claude Code"
  if [ -x "$HOME/.local/bin/claude" ]; then echo "already installed"; return; fi
  local tmp
  tmp=$(mktemp)
  curl -fsSL https://claude.ai/install.sh -o "$tmp"
  bash "$tmp"
  rm -f "$tmp"
}

install_latex_package() {
  say "Cloning LaTexPWR"
  local url="git@github.com:EzraKirn/LaTexPWR.git"
  local dir="$HOME/texmf/tex/latex/mylatex/LaTexPWR"

  if [ -d "$dir/.git" ]; then
    git -C "$dir" pull --ff-only
  else
    mkdir -p "$(dirname "$dir")"
    git clone "$url" "$dir"
  fi

  mktexlsr "$HOME/texmf"      # index the personal texmf tree so LaTeX finds the package
}

## --- System config --- ###
configure_MISC() {
  say "Groups"
  sudo usermod -aG video,uucp,docker "$USER"         # brightnessctl, serial ports (arduino, picocom), docker without sudo; log out and in to apply
 
  say "Services"
  sudo systemctl enable NetworkManager.service       # network
  sudo systemctl enable bluetooth.service            # bluetooth
  sudo systemctl enable systemd-timesyncd.service    # clock sync
  sudo systemctl enable fstrim.timer                 # weekly SSD trim
  sudo systemctl enable docker.service               # containers
  sudo systemctl enable tlp.service                  # battery saving
  sudo systemctl enable reflector.timer              # refreshes the mirror list weekly
  sudo systemctl enable paccache.timer               # weekly package cache cleanup
  sudo systemctl enable nftables.service             # firewall, loads /etc/nftables.conf
  sudo systemctl mask systemd-rfkill.service systemd-rfkill.socket   # tlp manages radios itself
  sudo systemctl disable getty@tty1.service          # tty1 is handed to the login screen
  sudo systemctl enable ly@tty1.service              # login screen
  sudo systemctl enable systemd-boot-update.service  # keeps the boot loader on the ESP up to date after systemd upgrades
 
  say "Boot menu entries"
  if ! sudo test -d /boot/loader/entries; then
    echo "No /boot/loader/entries (systemd-boot not installed?)"
    exit 1
  fi
  local uuid
  uuid=$(findmnt -no UUID /)
 
  sudo tee /boot/loader/entries/arch.conf >/dev/null <<EOT
title   Arch Linux
linux   /vmlinuz-linux
initrd  /intel-ucode.img
initrd  /initramfs-linux.img
options root=UUID=$uuid rw loglevel=3 quiet zswap.enabled=0
EOT
 
  sudo tee /boot/loader/entries/arch-lts.conf >/dev/null <<EOT
title   Arch Linux (LTS rescue kernel, Intel graphics only)
linux   /vmlinuz-linux-lts
initrd  /intel-ucode.img
initrd  /initramfs-linux-lts.img
options root=UUID=$uuid rw loglevel=3 quiet zswap.enabled=0
EOT
  # park archinstall's own entries so the menu only shows ours (renamed, not deleted)
  sudo find /boot/loader/entries -name '*.conf' ! -name arch.conf ! -name arch-lts.conf -exec mv {} {}.bak \;

  sudo tee /boot/loader/loader.conf >/dev/null <<EOT
default arch.conf
timeout 3
console-mode max
editor no
EOT

  say "Login shell"
  if [ "$(getent passwd "$USER" | cut -d: -f7)" != "/usr/bin/fish" ]; then
    sudo chsh -s /usr/bin/fish "$USER"               # sudo so there is no password prompt; applies at next login
  else
    echo "ok      fish is already the login shell"
  fi
}
 
 
 
# --- Main --- ###
main() {
  set -euo pipefail
 
  if [ "$EUID" -eq 0 ]; then
    echo "Run as your normal user, not root (makepkg refuses root, sudo is called where needed)."
    exit 1
  fi
 
  start_LOG
 
  install_packages          # pacman: everything in PACMAN_PACKAGES
  install_yay               # needs git + base-devel from the step above
  install_yay_packages      # AUR packages (needs yay)
  install_firefox_esr       # must come before link_configs: it creates the profile
  link_configs              # symlinks, user.js needs the Firefox profile
  setup_nvim
  install_claude_code
  install_latex_package

  install_etc_configs       # copies from _etc to /etc (needs the packages: docker, ly, ...)
  configure_MISC   

  verifyInstalledPackages   # last: shows drift between the lists and the system
 
  say_bold "Done. Log: $HOME/dotfiles/_setup/LOG/setup-$TS.log"
}
 
# run only when executed (bash 001_Instals.sh), not when sourced
if [ "${BASH_SOURCE[0]}" = "$0" ]; then
  main "$@"
fi
