# luci-theme-eloquent

A light, airy theme for OpenWrt's LuCI web interface: a soft pastel aurora,
large headlines with gradient-tinted words, white rounded cards and black
pill buttons, with a dark mode to match.

It is a **wrapper** around the stock `luci-theme-bootstrap`. It loads
Bootstrap's stylesheet and then its own on top, so every LuCI page and app
keeps working and the theme follows LuCI upgrades instead of pinning a copy
of the stock CSS.

## Screenshots

Host names, addresses and policy names are replaced with placeholders.

A router with two WAN uplinks (mwan3), light and dark:

![Overview dashboard on a multi-WAN router, light mode](docs/screenshots/overview-multiwan-light.png)

![Overview dashboard on a multi-WAN router, dark mode](docs/screenshots/overview-multiwan-dark.png)

A Wi-Fi access point, with its single uplink over the LAN:

![Overview dashboard on an access point](docs/screenshots/overview-ap-light.png)

The login page:

![Login page](docs/screenshots/login.png)

On a phone, the sidebar becomes a bottom tab bar (multi-WAN router):

<img src="docs/screenshots/mobile.png" width="300" alt="Overview dashboard at phone width with the bottom tab bar">

## What you get

- **Sidebar navigation** with a pill-shaped active item. On phones it turns
  into a bottom tab bar, and a section's pages open in a sheet above it.
- **Redesigned login page.**
- **Status > Overview dashboard** placed above LuCI's stock sections:
  - a headline with uplink state and the number of connected devices
    (DHCP clients and Wi-Fi clients),
  - one row per WAN uplink with a live download/upload graph,
  - system, memory and storage, ports and networks cards.
- **Restyled LuCI widgets:** tabs, tables, forms, dropdowns, buttons,
  alerts, modals and progress bars.
- **Light and dark mode.** It follows the system setting, and the moon
  button in the top bar overrides it per browser.
- **Works offline.** The font is bundled; nothing is fetched from the
  internet.

## Requirements

- OpenWrt 23.05 or newer (LuCI with ucode templates). Developed on 25.12.
- `luci-theme-bootstrap` installed (it is the default theme).
- Optional: `luci-mod-status` for the traffic history and `luci-app-mwan3`
  for the policy chips. Without them the dashboard still works; it builds
  the graph from interface counters and leaves the chips out.

## Install

From a computer that can SSH into the router:

```sh
git clone https://github.com/<you>/luci-theme-eloquent.git
cd luci-theme-eloquent
./install.sh root@192.168.1.1
```

Then reload LuCI and log out and back in once, so your session picks up the
read permissions the dashboard uses.

To install without switching to it, add `--no-activate` and choose
**Eloquent** later under *System > System > Language and Style*.

The installer only copies the theme's own files, registers the theme in
`/etc/config/luci`, clears LuCI's cache and reloads `rpcd`. It does not
touch network, firewall or wireless configuration and restarts none of
them, so it does not interrupt connectivity.

### Verify

```sh
./scripts/check.sh root@192.168.1.1
```

Read-only. It confirms the files are in place, the theme is registered,
LuCI serves the login page with the theme, and the router still reaches the
internet.

### Uninstall

```sh
./uninstall.sh root@192.168.1.1
```

Removes every file and switches LuCI back to the theme that was active
before. If LuCI ever fails to load, the theme can also be switched back by
hand on the router:

```sh
uci set luci.main.mediaurlbase=/luci-static/bootstrap && uci commit luci
```

## What is installed

| Path on the router | Purpose |
| --- | --- |
| `/usr/share/ucode/luci/template/themes/eloquent/` | header, footer and login templates |
| `/www/luci-static/eloquent/` | stylesheet, logo and font |
| `/www/luci-static/resources/menu-eloquent.js` | sidebar, tabs, breadcrumbs, dark toggle |
| `/www/luci-static/resources/eloquent/overview.js` | Overview dashboard |
| `/usr/share/rpcd/acl.d/luci-theme-eloquent.json` | read-only permissions for the dashboard |
| `/lib/upgrade/keep.d/luci-theme-eloquent` | keeps the theme across `sysupgrade` |

The ACL grants read access to interface status, device counters, DHCP
leases, the list of Wi-Fi clients, mount points, board and system info, mwan3 status and the CPU
temperature file. It grants no write access.

## Building as an OpenWrt package

Copy this directory into the LuCI feed as
`feeds/luci/themes/luci-theme-eloquent`, select it in `make menuconfig`
under *LuCI > Themes* and build. The `Makefile` uses the feed's `luci.mk`.

## Known limits

- Apps that ship their own inline styles (for example dockerman and the
  statistics graphs) are only partly themed.
- The Overview dashboard sits above the stock sections and repeats some of
  what they show. Use each stock section's *Hide* button to collapse the
  ones you do not need.
- The dashboard text is English only; the rest of LuCI keeps its
  translations.

## Credits and licence

- Templates and menu script are derived from
  [luci-theme-bootstrap](https://github.com/openwrt/luci), Apache-2.0.
- The bundled font is [Figtree](https://github.com/erikdkennedy/figtree),
  SIL Open Font License 1.1 (see `root/www/luci-static/eloquent/fonts/OFL.txt`).
- The look is inspired by Google's AI Edge Eloquent app. This project is
  not affiliated with or endorsed by Google and contains none of its
  assets.

Licensed under the Apache License 2.0; see `LICENSE`.
