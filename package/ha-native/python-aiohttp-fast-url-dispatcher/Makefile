include $(TOPDIR)/rules.mk
PKG_NAME:=python-aiohttp-fast-url-dispatcher
PKG_VERSION:=0.3.0
PKG_RELEASE:=1
PKG_SOURCE:=aiohttp_fast_url_dispatcher-0.3.0.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/78/e8/ad774b006fc21425ee29708de0f58696d8f1f5a9a9ce1f744e72ee8b4bfd
PKG_HASH:=0fc11c60a4209429340d9d2d07b6b0819a45ebd0d47ceb78bea915dbe042addd
include $(INCLUDE_DIR)/package.mk
define Package/python3-aiohttp-fast-url-dispatcher
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Fast aiohttp URL dispatcher
  DEPENDS:=+python3-aiohttp
endef
define Build/Compile
endef
define Package/python3-aiohttp-fast-url-dispatcher/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/aiohttp_fast_url_dispatcher
	$(CP) $(PKG_BUILD_DIR)/../aiohttp_fast_url_dispatcher-0.3.0/src/aiohttp_fast_url_dispatcher/. $(1)/usr/lib/python3.14/site-packages/aiohttp_fast_url_dispatcher/
endef
$(eval $(call BuildPackage,python3-aiohttp-fast-url-dispatcher))
