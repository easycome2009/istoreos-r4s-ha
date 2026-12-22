include $(TOPDIR)/rules.mk

PKG_NAME:=python-aiohappyeyeballs
PKG_VERSION:=2.7.1
PKG_RELEASE:=1
PYPI_NAME:=aiohappyeyeballs
PKG_HASH:=065665c041c42a5938ed220bdcd7230f22527fbec085e1853d2402c8a3615d9d
PKG_LICENSE:=PSF-2.0
PKG_LICENSE_FILES:=LICENSE

include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk

define Package/python3-aiohappyeyeballs
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Happy Eyeballs support for asyncio
  URL:=https://github.com/aio-libs/aiohappyeyeballs
  DEPENDS:=+python3-light
endef

$(eval $(call Py3Package,python3-aiohappyeyeballs))
$(eval $(call BuildPackage,python3-aiohappyeyeballs))
$(eval $(call BuildPackage,python3-aiohappyeyeballs-src))
