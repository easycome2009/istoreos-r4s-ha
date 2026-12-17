include $(TOPDIR)/rules.mk

PKG_NAME:=python-envs
PKG_VERSION:=1.4
PKG_RELEASE:=1
PKG_SOURCE:=envs-1.4.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/3c/7f/2098df91ff1499860935b4276ea0c27d3234170b03f803a8b9c97e42f0e9
PKG_HASH:=9d8435c6985d1cdd68299e04c58e2bdb8ae6cf66b2596a8079e6f9a93f2a0398

include $(INCLUDE_DIR)/package.mk

define Package/python3-envs
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Environment variable helpers
  DEPENDS:=+python3-light
endef

define Build/Compile
endef

define Package/python3-envs/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/envs
	$(CP) $(PKG_BUILD_DIR)/../envs-1.4/envs/. $(1)/usr/lib/python3.14/site-packages/envs/
endef

$(eval $(call BuildPackage,python3-envs))
