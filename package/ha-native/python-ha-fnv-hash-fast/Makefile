include $(TOPDIR)/rules.mk
PKG_NAME:=python-ha-fnv-hash-fast
PKG_VERSION:=2.0.3
PKG_RELEASE:=1
PYPI_NAME:=fnv-hash-fast
PYPI_SOURCE_NAME:=fnv_hash_fast
PKG_HASH:=57b499a80ea8f7daf901aff047377264ef21577b40575183807dba37bcc00d6f
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PKG_BUILD_DEPENDS:=python-cython/host python-poetry-core/host
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-ha-fnv-hash-fast
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Home Assistant FNV hash implementation
  DEPENDS:=+python3-light +python3-fnvhash
endef
$(eval $(call Py3Package,python3-ha-fnv-hash-fast))
$(eval $(call BuildPackage,python3-ha-fnv-hash-fast))
