include $(TOPDIR)/rules.mk
PKG_NAME:=python-ulid-transform
PKG_VERSION:=1.5.2
PKG_RELEASE:=1
PKG_SOURCE:=ulid_transform-1.5.2.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/25/44/2ef5e7218ad021fda3fedcb6c1347dd3bf972e9cbdea94644aaa7e4884bb
PKG_HASH:=9a5caf279ec21789ddc2f36b9008ce33a3197d7d66fdd7628fbebec9ba778829
include $(INCLUDE_DIR)/package.mk
define Package/python3-ulid-transform
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=ULID transformation helpers
  DEPENDS:=+python3-light
endef
define Build/Compile
endef
define Package/python3-ulid-transform/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/ulid_transform
	$(CP) $(PKG_BUILD_DIR)/../ulid_transform-1.5.2/src/ulid_transform/. $(1)/usr/lib/python3.14/site-packages/ulid_transform/
endef
$(eval $(call BuildPackage,python3-ulid-transform))
