# dotfiles

> **Notice:** parts of this configuration and of the setup scripts were written with the help of AI (Claude). Read them before you run them.

Arch Linux setup: i3, polybar, rofi, fish, neovim and friends.
Packages, symlinks, system config and services are installed by one script: `~/dotfiles/_setup/Setup.sh`.

## 0. Before you start

Install Arch with `archinstall` and check these:

- Bootloader: **systemd-boot**, with the EFI partition mounted at `/boot` (the script writes boot entries to `/boot/loader/entries`).
- Filesystem: ext4.
- A normal user with sudo rights. The script must not run as root.
- Network: NetworkManager, and a working connection.

Reboot into the new system, log in as your user, and take **system image #1** (clean install).

## 1. Prerequisites (by hand)

```bash
sudo pacman -S --needed git openssh
```

**VERY IMPORTANT: you need your SSH keys before you continue.**
Copy your existing SSH keys into `~/.ssh/` (`id_ed25519` and `id_ed25519.pub`, or whatever names you use) and fix the permissions:

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
```

If you don't have the keys, do this instead: create a new key and add it to GitHub (Settings -> SSH and GPG keys):

```bash
ssh-keygen -t ed25519 -C "you@example.com"
cat ~/.ssh/id_ed25519.pub        # paste into GitHub
```

Then check that it works. It should greet you by name:

```bash
ssh -T git@github.com
```

**VERY IMPORTANT: clone the repo WITH submodules (`--recurse-submodules`). Do not clone only the repo, it will break the setup.** (`firefox` is a private submodule, so SSH must work first):

```bash
git clone --recurse-submodules git@github.com:EzraKirn/dotfiles.git ~/dotfiles
```

The script expects the repo at `~/dotfiles`.

## 2. pacman tweaks (optional, by hand)

Edit `/etc/pacman.conf`:

- uncomment `Color`
- set `ParallelDownloads = 10`

## 3. Run the setup

```bash
bash ~/dotfiles/_setup/Setup.sh
```

Run it as your normal user. It asks for your sudo password when needed. It is safe to run again. The log is saved in `_setup/LOG/` (not tracked by git).

What it does, in order:

1. `install_packages`: pacman packages from the list at the top of the script
2. `install_yay`, `install_yay_packages`: yay and AUR packages
3. `install_firefox_esr`: Firefox ESR from Mozilla into `~/.local/opt/firefox-esr`, and a first headless start that creates the profile
4. `link_configs`: symlinks from the repo into `~/.config`, `user.js` into the Firefox profile, `.desktop` files into `~/.local/share/applications`. Anything that was in the way is moved to `~/.config-backup/<timestamp>/`
5. `setup_nvim`: `Lazy! restore` installs the plugins at the locked versions
6. `install_claude_code`
7. `install_latex_package`: clones LaTexPWR into `~/texmf` and runs `mktexlsr`
8. `install_etc_configs`: copies `_etc/*` to `/etc` (zram, logind lid, docker DNS, ly, reflector)
9. `configure_MISC`: groups, services, boot entries, `loader.conf`, fish as login shell
10. `verifyInstalledPackages`: lists what differs between the script's lists and the system

## 4. After the script

- Log out and back in (or reboot) so the groups (`docker`, `video`, `uucp`), the fish shell and the login screen apply.
- Check the boot menu entries: `bootctl list`. archinstall's own entries were renamed to `*.conf.bak`. If the new entries don't boot, rename a `.bak` back from a live USB.
- Check the battery names used by polybar: `ls /sys/class/power_supply/`. The module expects `BAT1` and `ACAD` (`polybar/modules/battery.ini`).
- Check that `verifyInstalledPackages` has nothing unexpected in its two lists.
- Take **system image #2** (setup done). After that, make Timeshift snapshots by hand only before risky changes.

## 5. Troubleshooting

- **Stray folder named `*.default-esr`** in `~/.config/mozilla/firefox/`: the Firefox profile was not created before `link_configs`. Delete the folder (`rm -r ~/.config/mozilla/firefox/'*.default-esr'`), run Firefox ESR once, then run the script again.
- **Firefox ESR does not start:** run `ldd ~/.local/opt/firefox-esr/firefox/firefox | grep "not found"` and install the missing libraries (`libmoz*.so` entries are false alarms).
- **Neovim plugins failed:** open nvim and run `:Lazy restore`.
- **`git clone` fails with permission denied:** the SSH key is not added to GitHub, see step 1.

## 6. Known TODO

- Screen lock on lid close: `xss-lock` autostart in the i3 config (lid is set to `lock` in `_etc/lid-and-power.conf`, nothing listens for it yet).
- Firewall rules (`nftables.conf`).
- Hardcoded `/home/grzeszko/...` paths in `nvim/lua/plugins/lsp/servers/texlab.lua` and `fish/config.fish`.
- `i3/lid-close-xautolock.service` and the old tutorial in `_RaicingLinux/` are outdated.
