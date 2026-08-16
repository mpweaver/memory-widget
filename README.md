# memory-widget

An Omarchy Quickshell bar widget that displays currently used physical memory. Hover over it to see used and total memory.

The widget reads `/proc/meminfo` every three seconds and calculates used memory as `MemTotal - MemAvailable`, so reclaimable cache is not treated as actively used memory.

## Install

```bash
omarchy plugin add https://github.com/mpweaver/memory-widget --enable --yes
omarchy bar move user.memory --section right
```

Or run the included installer:

```bash
git clone https://github.com/mpweaver/memory-widget
cd memory-widget
bash install.sh
```

The widget uses a Nerd Font memory glyph. Omarchy includes a compatible font by default.

## License

MIT
