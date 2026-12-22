include $(TOPDIR)/rules.mk
PKG_NAME:=python-standard-chunk
PKG_VERSION:=3.13.0
PKG_RELEASE:=1
PYPI_NAME:=standard_chunk
PYPI_SOURCE_NAME:=standard_chunk
PKG_HASH:=4ac345d37d7e686d2755e01836b8d98eda0d1a3ee90375e597ae43aaf064d654
PKG_LICENSE:=PSF-2.0
PKG_LICENSE_FILES:=LICENSE
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-standard-chunk
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Python chunk compatibility module
  DEPENDS:=+python3-light
endef
$(eval $(call Py3Package,python3-standard-chunk))
$(eval $(call BuildPackage,python3-standard-chunk))
