include $(TOPDIR)/rules.mk
PKG_NAME:=python-wrapt
PKG_VERSION:=1.17.2
PKG_RELEASE:=1
PYPI_NAME:=wrapt
PKG_HASH:=41388e9d4d1522446fe79d3213196bd9e3b301a336965b9e27ca2788ebd122f3
PKG_LICENSE:=BSD-2-Clause
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-wrapt
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Decorator utility for Python
  DEPENDS:=+python3-light
endef
$(eval $(call Py3Package,python3-wrapt))
$(eval $(call BuildPackage,python3-wrapt))
