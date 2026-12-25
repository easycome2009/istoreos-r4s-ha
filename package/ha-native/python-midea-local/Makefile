include $(TOPDIR)/rules.mk
PKG_NAME:=python-midea-local
PKG_VERSION:=11.0.1
PKG_RELEASE:=1
PYPI_NAME:=midea_local
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/64/8b/470a94380e8ece69d237cf2c4cfffa5c5bf2148294b30fc4fdb6595bb24b
PKG_HASH:=f1280d79988a6d6db68aea0721729aecc8940cda27320370bcc81cab2c200dd6
PKG_LICENSE:=MIT
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-midea-local
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Midea local protocol library
  DEPENDS:=+python3-light +python3-aiohttp +python3-aiofiles +python3-colorlog +python3-defusedxml +python3-deprecated +python3-ifaddr +python3-cryptodome +python3-platformdirs
endef
$(eval $(call Py3Package,python3-midea-local))
$(eval $(call BuildPackage,python3-midea-local))
