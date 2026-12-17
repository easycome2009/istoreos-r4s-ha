include $(TOPDIR)/rules.mk
PKG_NAME:=python-aiofiles
PKG_VERSION:=24.1.0
PKG_RELEASE:=1
PYPI_NAME:=aiofiles
PKG_HASH:=22a075c9e5a3810f0c2e48f3008c94d68c65d763b9b03857924c99e57355166c
PKG_LICENSE:=Apache-2.0
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-aiofiles
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Asynchronous file operations
  DEPENDS:=+python3-light
endef
$(eval $(call Py3Package,python3-aiofiles))
$(eval $(call BuildPackage,python3-aiofiles))
