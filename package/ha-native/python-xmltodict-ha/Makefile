include $(TOPDIR)/rules.mk

PKG_NAME:=python-xmltodict-ha
PKG_VERSION:=0.13.0
PKG_RELEASE:=1
PYPI_NAME:=xmltodict
PKG_HASH:=341595a488e3e01a85a9d8911d8912fd922ede5fecc4dce437eb4b6c8d037e56
PKG_LICENSE:=MIT
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk

define Package/python3-xmltodict-ha
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=xmltodict for Home Assistant Python 3.14
  DEPENDS:=+python3-light
endef

$(eval $(call Py3Package,python3-xmltodict-ha))
$(eval $(call BuildPackage,python3-xmltodict-ha))
