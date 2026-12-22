include $(TOPDIR)/rules.mk
PKG_NAME:=python-audioop-lts
PKG_VERSION:=0.2.2
PKG_RELEASE:=1
PYPI_NAME:=audioop_lts
PYPI_SOURCE_NAME:=audioop_lts
PKG_HASH:=64d0c62d88e67b98a1a5e71987b7aa7b5bcffc7dcee65b635823dbdd0a8dbbd0
PKG_LICENSE:=PSF-2.0
PKG_LICENSE_FILES:=LICENSE
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-audioop-lts
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Python audioop compatibility module
  DEPENDS:=+python3-light
endef
$(eval $(call Py3Package,python3-audioop-lts))
$(eval $(call BuildPackage,python3-audioop-lts))
