include $(TOPDIR)/rules.mk

PKG_NAME:=python-propcache
PKG_VERSION:=0.5.4
PKG_RELEASE:=1
PKG_SOURCE:=propcache-0.5.4.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/b3/9a/9fbf4e4ec0c2d7f1c32519fff782ef467859b8faa9fbc5331a96f6395d43
PKG_HASH:=ff6b113f50bc066a698db5d944d2c6dc7507168dd3341e255a8892fd0715a558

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
	$(CP) $(PKG_BUILD_DIR)/../propcache-0.5.4/src/propcache/. $(1)/usr/lib/python3.14/site-packages/propcache/
endef

$(eval $(call BuildPackage,python3-propcache))
