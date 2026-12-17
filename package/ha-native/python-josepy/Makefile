include $(TOPDIR)/rules.mk

PKG_NAME:=python-josepy
PKG_VERSION:=1.14.0
PKG_RELEASE:=1
PKG_SOURCE:=josepy-1.14.0.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/2c/cd/684c45107851da4507854ef4b16fcdce448e02668f0e7c359d0558cbfbeb
PKG_HASH:=308b3bf9ce825ad4d4bba76372cf19b5dc1c2ce96a9d298f9642975e64bd13dd

include $(INCLUDE_DIR)/package.mk

define Package/python3-josepy
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=JOSE protocol implementation
  DEPENDS:=+python3-light +python3-cryptography
endef

define Build/Compile
endef

define Package/python3-josepy/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/josepy
	$(CP) $(PKG_BUILD_DIR)/../josepy-1.14.0/src/josepy/. $(1)/usr/lib/python3.14/site-packages/josepy/
endef

$(eval $(call BuildPackage,python3-josepy))
