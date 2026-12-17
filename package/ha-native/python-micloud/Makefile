include $(TOPDIR)/rules.mk
PKG_NAME:=python-micloud
PKG_VERSION:=0.5
PKG_RELEASE:=1
PYPI_NAME:=micloud
PKG_HASH:=d5d77c40c182b20fa256c8c1b5383eb296515f1f75418e997c75465e5e1af403
PKG_LICENSE:=MIT
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-micloud
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Xiaomi cloud client
  DEPENDS:=+python3-light +python3-requests +python3-cryptodomex
endef
$(eval $(call Py3Package,python3-micloud))
$(eval $(call BuildPackage,python3-micloud))
