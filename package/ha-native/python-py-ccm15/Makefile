include $(TOPDIR)/rules.mk

PKG_NAME:=python-py-ccm15
PKG_VERSION:=1.1.2
PKG_RELEASE:=1
PYPI_NAME:=py_ccm15
PKG_HASH:=39fffd4a73857647d368137d3d86961a1cfd34b54c5cd56a1c7f629202265b2f
PKG_LICENSE:=MIT
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk

define Package/python3-py-ccm15
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Midea CCM15 controller library
  DEPENDS:=+python3-light +python3-httpx +python3-xmltodict-ha
endef

$(eval $(call Py3Package,python3-py-ccm15))
$(eval $(call BuildPackage,python3-py-ccm15))
