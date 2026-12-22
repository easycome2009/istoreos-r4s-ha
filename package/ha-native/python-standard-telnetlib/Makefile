include $(TOPDIR)/rules.mk
PKG_NAME:=python-standard-telnetlib
PKG_VERSION:=3.13.0
PKG_RELEASE:=1
PYPI_NAME:=standard_telnetlib
PYPI_SOURCE_NAME:=standard_telnetlib
PKG_HASH:=243333696bf1659a558eb999c23add82c41ffc2f2d04a56fae13b61b536fb173
PKG_LICENSE:=PSF-2.0
PKG_LICENSE_FILES:=LICENSE
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-standard-telnetlib
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Python telnetlib compatibility module
  DEPENDS:=+python3-light
endef
$(eval $(call Py3Package,python3-standard-telnetlib))
$(eval $(call BuildPackage,python3-standard-telnetlib))
