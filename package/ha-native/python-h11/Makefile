include $(TOPDIR)/rules.mk
PKG_NAME:=python-h11
PKG_VERSION:=0.16.0
PKG_RELEASE:=1
PKG_SOURCE:=h11-$(PKG_VERSION)-py3-none-any.whl
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/04/4b/29cac41a4d98d144bf5f6d33995617b185d14b22401f75ca86f384e87ff1
PKG_HASH:=63cf8bbe7522de3bf65932fda1d9c2772064ffb3dae62d55932da54b31cb6c86
include $(INCLUDE_DIR)/package.mk
define Package/python3-h11
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=HTTP/1.1 protocol library
  DEPENDS:=+python3-light
endef
define Build/Prepare
	mkdir -p $(PKG_BUILD_DIR)
	unzip -q $(DL_DIR)/$(PKG_SOURCE) -d $(PKG_BUILD_DIR)
endef
define Build/Compile
endef
define Package/python3-h11/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/h11
	$(CP) $(PKG_BUILD_DIR)/h11/. $(1)/usr/lib/python3.14/site-packages/h11/
	$(CP) $(PKG_BUILD_DIR)/h11-$(PKG_VERSION).dist-info $(1)/usr/lib/python3.14/site-packages/
endef
$(eval $(call BuildPackage,python3-h11))
