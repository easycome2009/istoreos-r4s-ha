include $(TOPDIR)/rules.mk

PKG_NAME:=python-jose
PKG_VERSION:=3.3.0
PKG_RELEASE:=1
PKG_SOURCE:=python-jose-3.3.0.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/p/python-jose
PKG_HASH:=55779b5e6ad599c6336191246e95eb2293a9ddebd555f796a65f838f07e5d78a

include $(INCLUDE_DIR)/package.mk

define Package/python3-jose
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=JOSE implementation for Python
  DEPENDS:=+python3-light +python3-cryptography
endef

define Build/Compile
endef

define Package/python3-jose/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/jose
	$(CP) $(PKG_BUILD_DIR)/../python-jose-3.3.0/jose/. $(1)/usr/lib/python3.14/site-packages/jose/
endef

$(eval $(call BuildPackage,python3-jose))
