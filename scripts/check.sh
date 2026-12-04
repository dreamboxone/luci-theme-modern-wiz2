#!/bin/sh
# Verify an installation of luci-theme-eloquent.
#
#   scripts/check.sh [user@host]
#
# Checks that every file is in place, that the theme is registered, that
# LuCI serves the login page with the theme, and that the router can still
# reach the internet. It reads only; nothing on the router is changed.
R="${1:-root@192.168.1.1}"

ssh "$R" '
	fail=0
	ok()  { echo "  ok    $1"; }
	bad() { echo "  FAIL  $1"; fail=1; }

	for f in \
		/usr/share/ucode/luci/template/themes/eloquent/header.ut \
		/usr/share/ucode/luci/template/themes/eloquent/footer.ut \
		/usr/share/ucode/luci/template/themes/eloquent/sysauth.ut \
		/www/luci-static/eloquent/eloquent.css \
		/www/luci-static/eloquent/logo.svg \
		/www/luci-static/eloquent/fonts/figtree-latin-wght-normal.woff2 \
		/www/luci-static/resources/menu-eloquent.js \
		/www/luci-static/resources/eloquent/overview.js \
		/usr/share/rpcd/acl.d/luci-theme-eloquent.json \
		/www/luci-static/bootstrap/cascade.css
	do
		[ -s "$f" ] && ok "$f" || bad "$f missing"
	done

	[ "$(uci -q get luci.themes.Eloquent)" = /luci-static/eloquent ] \
		&& ok "theme registered" || bad "theme not registered in /etc/config/luci"
	echo "  info  active theme: $(uci -q get luci.main.mediaurlbase)"

	jsonfilter -i /usr/share/rpcd/acl.d/luci-theme-eloquent.json -e "@" >/dev/null 2>&1 \
		&& ok "ACL file parses" || bad "ACL file is not valid JSON"

	if [ "$(uci -q get luci.main.mediaurlbase)" = /luci-static/eloquent ]; then
		# LuCI answers the login page with HTTP 403, which uclient-fetch
		# treats as a failure, so the page itself is only checked with curl.
		if command -v curl >/dev/null 2>&1; then
			page=$(curl -s http://127.0.0.1/cgi-bin/luci/)
			echo "$page" | grep -q "eloquent.css" && ok "LuCI serves the login page with the theme" \
				|| bad "LuCI login page does not reference eloquent.css"
			echo "$page" | grep -q "elq-login-card" && ok "login form rendered" \
				|| bad "login form missing from the page (template error?)"
		fi
		uclient-fetch -q -O /dev/null http://127.0.0.1/luci-static/eloquent/eloquent.css 2>/dev/null \
			&& ok "web server serves the theme stylesheet" || bad "theme stylesheet not reachable over HTTP"
	fi

	if ping -c 2 -W 3 1.1.1.1 >/dev/null 2>&1 || ping -c 2 -W 3 8.8.8.8 >/dev/null 2>&1; then
		ok "router reaches the internet"
	else
		bad "router cannot ping 1.1.1.1 or 8.8.8.8"
	fi

	exit $fail
'
rc=$?

# Stock OpenWrt has no curl. The login page is then fetched from this
# computer instead, over the same address used for SSH.
if [ "$(ssh "$R" '[ "$(uci -q get luci.main.mediaurlbase)" = /luci-static/eloquent ] && ! command -v curl >/dev/null 2>&1 && echo yes')" = yes ]; then
	host="${R#*@}"

	if command -v curl >/dev/null 2>&1; then
		page=$(curl -s -m 10 "http://$host/cgi-bin/luci/" 2>/dev/null)
		[ -n "$page" ] || page=$(curl -sk -m 10 "https://$host/cgi-bin/luci/" 2>/dev/null)

		if [ -z "$page" ]; then
			echo "  info  no curl on the router and LuCI is not reachable at $host from here; login page not checked"
		else
			if echo "$page" | grep -q "eloquent.css"; then
				echo "  ok    LuCI serves the login page with the theme"
			else
				echo "  FAIL  LuCI login page does not reference eloquent.css"; rc=1
			fi
			if echo "$page" | grep -q "elq-login-card"; then
				echo "  ok    login form rendered"
			else
				echo "  FAIL  login form missing from the page (template error?)"; rc=1
			fi
		fi
	else
		echo "  info  curl not installed here or on the router; login page not checked"
	fi
fi

exit $rc
