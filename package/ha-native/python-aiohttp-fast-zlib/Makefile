include $(TOPDIR)/rules.mk
PKG_NAME:=python-aiohttp-fast-zlib
PKG_VERSION:=0.3.0
PKG_RELEASE:=1
PKG_SOURCE:=aiohttp_fast_zlib-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/a/aiohttp-fast-zlib
PKG_HASH:=963a09de571b67fa0ef9cb44c5a32ede5cb1a51bc79fc21181b1cddd56b58b28
include $(INCLUDE_DIR)/package.mk
define Package/python3-aiohttp-fast-zlib
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Compression support for aiohttp
  DEPENDS:=+python3-light +python3-aiohttp
endef
define Build/Compile
endef
define Package/python3-aiohttp-fast-zlib/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/aiohttp_fast_zlib
	$(CP) $(PKG_BUILD_DIR)/../aiohttp_fast_zlib-$(PKG_VERSION)/src/aiohttp_fast_zlib/. $(1)/usr/lib/python3.14/site-packages/aiohttp_fast_zlib/
endef
$(eval $(call BuildPackage,python3-aiohttp-fast-zlib))
