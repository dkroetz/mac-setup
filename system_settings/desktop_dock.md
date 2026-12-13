# Desktop & Dock
> Applied by `macos/defaults.sh` except where marked *(manual)*.

## Dock
- Size -> 53
- Automatically hide and show the Dock -> On
- Pinned apps *(manual)* -> Outlook, Teams, Zen, OpenCode, Zed, System Settings, Chrome
## Desktop & Stage Manager
- Click wallpaper to reveal desktop -> Only in Stage Manager
- Show items on desktop -> Off
- Tiled windows have margins -> Off
## Mission Control
- Automatically rearrange Spaces based on most recent use -> Off
- Hot Corners -> bottom right: Quick Note

# Control Center / Menu Bar
- Battery, Wi-Fi, Clock -> Show
- Sound -> Always Show in Menu Bar *(`macos/defaults.sh`)*

# Screenshots
- Save to `~/Screenshots` *(`macos/defaults.sh`)*

# Battery / Power *(manual, needs sudo)*
- Turn display off -> 10 min on power adapter, 15 min on battery
- Low Power Mode -> Never
```sh
sudo pmset -c displaysleep 10
sudo pmset -b displaysleep 15
```
