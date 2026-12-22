include $(TOPDIR)/rules.mk
PKG_NAME:=python-aiohttp-asyncmdnsresolver
PKG_VERSION:=0.2.0
PKG_RELEASE:=1
PKG_SOURCE:=aiohttp_asyncmdnsresolver-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/a/aiohttp-asyncmdnsresolver
PKG_HASH:=aab2cef7ef8ae45b94abf1fc92aa9f4d70cbef7ac0a3d495a86fb96fce357262
include $(INCLUDE_DIR)/package.mk
define Package/python3-aiohttp-asyncmdnsresolver
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Async DNS and mDNS resolver for aiohttp
  DEPENDS:=+python3-light +python3-aiodns +python3-aiohttp +python3-zeroconf
endef
define Build/Compile
endef
define Package/python3-aiohttp-asyncmdnsresolver/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/aiohttp_asyncmdnsresolver
	$(CP) $(PKG_BUILD_DIR)/../aiohttp_asyncmdnsresolver-$(PKG_VERSION)/src/aiohttp_asyncmdnsresolver/. $(1)/usr/lib/python3.14/site-packages/aiohttp_asyncmdnsresolver/
endef
$(eval $(call BuildPackage,python3-aiohttp-asyncmdnsresolver))
