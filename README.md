# Things Used:
* Hyprland config
  * Changed scale of primary monitor (to 1.25)
  * Added refresh waybar keybind (`mainMod` + `B`)
  * Start terminal: `mainMod` + `SPACE`
  * Kill Applications: `mainMod` + `Q`
  * Float window: `mainMod` + `F`
  * Move focus: `mainMod` + vim `hjkl`
  * Move windows: `mainMod` + `SHIFT` + vim `hjkl`
  * Resize windows: `mainMod` + `ALT` + vim `hjkl`
  * Swap window position: `mainMod` + `SHIFT` + `j`
  * Group windows like tabs: `mainMod` + `G`
    * Lock group: `mainMod` + `ALT` + `G`
    * Switch tabs: `ALT` + `TAB`
  * Screenshot
    * Monitor: `mainMod` + `PRINT`
    * Region: `mainMod` + `SHIFT` + `PRINT`
    * Window: `PRINT`
  * Lock Screen: `mainMod` + `END`
* Fonts: JetBrains Mono, JetBrainsMono Nerd Font, noto-fonts-cjk
* Chinese Input: Install `fcitx5-im`, `fcitx5-chinese-addons`, `fcitx5-pinyin-zhwiki`, `fcitx5-nord (github repo)`
* Bar: [waybar](https://github.com/alexays/waybar)
  * Change name of `interface` under `"network"` in `.config/waybar/config` accordingly
* IDE: Neovim and vim
  * Place `.vim` and `.vimrc` in home folder
* Browser: firefox
  * Fix scaling issue: Go to `about:config` and adjust `layout.css.devPixelsPerPx` to 1.1
* Notifications: dunst
* Launcher: hyprlauncher
* Wallpaper: hyprpaper
  * Standardised wallpaper for all displays
* Clipboard: cliphist
* File Manager: thunar
* Screenshot: hyprshot
* Bluetooth Manager: blueman
* Backup: timeshift, Pika Backup
* Authentication agent: hyprpolkitagent
* Audio: pipewire and pavucontrol
* VPN: Cisco Secure Client (`cisco-secure-client-linux64-5.1.8.122-predeploy-k9.tar.gz`) and `openfortivpn` (replacement for Forticlient VPN Only)
  * Cisco Secure Client might need `libxml2-legacy` and `webkit2gtk-4.1`
  * `openfortivpn` might need to enable `systemd-resolved.service` and soft link `/run/systemd/resolve/stub-resolv.conf` to `/etc/resolv.conf`
* Power Manager: auto-cpufreq

# Additional Configuration:
1. Mount Windows NTFS partition permanently
   * Install `ntfs-3g`
   * Use `/etc/fstab` to mount partition permanently to a directory in Linux
2. Use `Timeshift` to backup system configurations to external drive (backup to NAS is not supported)
3. Use `Pika Backup` to backup user configurations and data to external drive and NAS if possible.
