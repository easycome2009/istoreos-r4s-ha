include $(TOPDIR)/rules.mk
PKG_NAME:=python-ulid-transform
PKG_VERSION:=2.2.9
PKG_RELEASE:=1
PKG_SOURCE:=ulid_transform-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/u/ulid-transform
PKG_HASH:=6a8b573de0158ab4bd0424f26ed4d1cef42f15afaa718c924a8427fe24a3838f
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
	$(CP) $(PKG_BUILD_DIR)/../ulid_transform-$(PKG_VERSION)/src/ulid_transform/. $(1)/usr/lib/python3.14/site-packages/ulid_transform/
endef
$(eval $(call BuildPackage,python3-ulid-transform))
