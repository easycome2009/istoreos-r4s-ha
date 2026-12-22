include $(TOPDIR)/rules.mk

PKG_NAME:=python-propcache
PKG_VERSION:=0.5.2
PKG_RELEASE:=1
PKG_SOURCE:=propcache-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/p/propcache
PKG_HASH:=01c4fc7480cd0598bb4b57022df55b9ca296da7fc5a8760bd8451a7e63a7d427

include $(INCLUDE_DIR)/package.mk

define Package/python3-propcache
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Property cache for Python
  DEPENDS:=+python3-light
endef

define Build/Compile
endef

define Package/python3-propcache/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/propcache
	$(CP) $(PKG_BUILD_DIR)/../propcache-$(PKG_VERSION)/src/propcache/. $(1)/usr/lib/python3.14/site-packages/propcache/
endef

$(eval $(call BuildPackage,python3-propcache))
