include $(TOPDIR)/rules.mk

PKG_NAME:=python-acme
PKG_VERSION:=2.8.0
PKG_RELEASE:=1
PKG_SOURCE:=acme-2.8.0.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/5b/ed/b9a33ae79229fe0ab5602bf1f871805ac204a383f3986ebdfb750fcc34a9
PKG_HASH:=f1f700ce60d84512fcd19a887f03557fd58e861b3fa061861f90cb90fdbbf208

include $(INCLUDE_DIR)/package.mk

define Package/python3-acme
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=ACME protocol client
  DEPENDS:=+python3-light +python3-cryptography +python3-pyopenssl +python3-requests +python3-six +python3-pytz +python3-josepy +python3-pyrfc3339
endef

define Build/Compile
endef

define Package/python3-acme/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/acme
	$(CP) $(PKG_BUILD_DIR)/../acme-2.8.0/acme/. $(1)/usr/lib/python3.14/site-packages/acme/
endef

$(eval $(call BuildPackage,python3-acme))
