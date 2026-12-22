include $(TOPDIR)/rules.mk
PKG_NAME:=python-standard-aifc
PKG_VERSION:=3.13.0
PKG_RELEASE:=1
PYPI_NAME:=standard_aifc
PYPI_SOURCE_NAME:=standard_aifc
PKG_HASH:=64e249c7cb4b3daf2fdba4e95721f811bde8bdfc43ad9f936589b7bb2fae2e43
PKG_LICENSE:=PSF-2.0
PKG_LICENSE_FILES:=LICENSE
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-standard-aifc
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Python aifc compatibility module
  DEPENDS:=+python3-light +python3-standard-chunk +python3-audioop-lts
endef
$(eval $(call Py3Package,python3-standard-aifc))
$(eval $(call BuildPackage,python3-standard-aifc))
