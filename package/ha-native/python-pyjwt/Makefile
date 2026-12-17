include $(TOPDIR)/rules.mk

PKG_NAME:=python-pyjwt
PKG_VERSION:=2.8.0
PKG_RELEASE:=1
PKG_SOURCE:=PyJWT-2.8.0.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/P/PyJWT
PKG_HASH:=57e28d156e3d5c10088e0c68abb90bfac3df82b40a71bd0daa20c65ccd5c23de

include $(INCLUDE_DIR)/package.mk

define Package/python3-pyjwt
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=JSON Web Token implementation
  DEPENDS:=+python3-light
endef

define Build/Compile
endef

define Package/python3-pyjwt/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/jwt
	$(CP) $(PKG_BUILD_DIR)/../PyJWT-2.8.0/jwt/. $(1)/usr/lib/python3.14/site-packages/jwt/
endef

$(eval $(call BuildPackage,python3-pyjwt))
