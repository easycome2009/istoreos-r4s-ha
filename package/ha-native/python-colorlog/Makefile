include $(TOPDIR)/rules.mk
PKG_NAME:=python-colorlog
PKG_VERSION:=6.9.0
PKG_RELEASE:=1
PYPI_NAME:=colorlog
PKG_HASH:=bfba54a1b93b94f54e1f4fe48395725a3d92fd2a4af702f6bd70946bdc0c6ac2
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
