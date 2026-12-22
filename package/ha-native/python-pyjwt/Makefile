include $(TOPDIR)/rules.mk

PKG_NAME:=python-pyjwt
PKG_VERSION:=2.13.0
PKG_RELEASE:=1
PKG_SOURCE:=pyjwt-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/p/pyjwt
PKG_HASH:=41571c89ca91598c79e8ef18a2d07367d4810fbbd6f637794879baf1b7703423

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
	$(CP) $(PKG_BUILD_DIR)/../pyjwt-$(PKG_VERSION)/jwt/. $(1)/usr/lib/python3.14/site-packages/jwt/
endef

$(eval $(call BuildPackage,python3-pyjwt))
