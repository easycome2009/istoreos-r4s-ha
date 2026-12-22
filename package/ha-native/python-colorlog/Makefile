include $(TOPDIR)/rules.mk
PKG_NAME:=python-colorlog
PKG_VERSION:=6.10.1
PKG_RELEASE:=1
PYPI_NAME:=colorlog
PKG_HASH:=eb4ae5cb65fe7fec7773c2306061a8e63e02efc2c72eba9d27b0fa23c94f1321
PKG_LICENSE:=MIT
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-colorlog
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Colored logging output
  DEPENDS:=+python3-light
endef
$(eval $(call Py3Package,python3-colorlog))
$(eval $(call BuildPackage,python3-colorlog))
