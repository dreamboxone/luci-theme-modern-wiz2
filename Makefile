#
# OpenWrt package definition, for building luci-theme-eloquent inside the
# LuCI feed (copy this directory to feeds/luci/themes/luci-theme-eloquent).
# For a quick install over SSH use ./install.sh instead.
#

include $(TOPDIR)/rules.mk

LUCI_TITLE:=Eloquent theme (a wrapper around the Bootstrap theme)
LUCI_DEPENDS:=+luci-base +luci-theme-bootstrap
LUCI_PKGARCH:=all

PKG_VERSION:=1.0.0
PKG_RELEASE:=1
PKG_LICENSE:=Apache-2.0

include ../../luci.mk

# call BuildPackage - OpenWrt buildroot signature
