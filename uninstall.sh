#!/bin/sh
# Remove luci-theme-eloquent from an OpenWrt router and switch LuCI back
# to the theme that was active before it was installed.
#
#   ./uninstall.sh [user@host]
set -e
R="${1:-root@192.168.1.1}"

ssh "$R" '
	prev=$(cat /etc/luci-theme-eloquent.previous 2>/dev/null)
	[ -n "$prev" ] && [ -d "/www$prev" ] && [ "$prev" != /luci-static/eloquent ] || prev=/luci-static/bootstrap

	if [ "$(uci -q get luci.main.mediaurlbase)" = /luci-static/eloquent ]; then
		uci set luci.main.mediaurlbase="$prev"
	fi
	uci -q delete luci.themes.Eloquent
	uci commit luci

	rm -rf /usr/share/ucode/luci/template/themes/eloquent \
		/www/luci-static/eloquent \
		/www/luci-static/resources/eloquent
	rm -f /www/luci-static/resources/menu-eloquent.js \
		/usr/share/rpcd/acl.d/luci-theme-eloquent.json \
		/lib/upgrade/keep.d/luci-theme-eloquent \
		/etc/uci-defaults/30_luci-theme-eloquent \
		/etc/luci-theme-eloquent.previous

	rm -rf /tmp/luci-indexcache* /tmp/luci-modulecache
	/etc/init.d/rpcd reload
	echo "removed. LuCI theme is now: $(uci -q get luci.main.mediaurlbase)"
'
