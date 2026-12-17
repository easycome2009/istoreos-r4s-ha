include $(TOPDIR)/rules.mk
PKG_NAME:=python-deprecated
PKG_VERSION:=1.2.15
PKG_RELEASE:=1
PYPI_NAME:=Deprecated
PYPI_SOURCE_NAME:=deprecated
PKG_HASH:=683e561a90de76239796e6b6feac66b99030d2dd3fcf61ef996330f14bbb9b0d
PKG_LICENSE:=MIT
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-deprecated
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Python deprecation decorators
  DEPENDS:=+python3-light +python3-wrapt
endef
$(eval $(call Py3Package,python3-deprecated))
$(eval $(call BuildPackage,python3-deprecated))
