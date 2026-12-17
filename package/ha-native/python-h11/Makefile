include $(TOPDIR)/rules.mk
PKG_NAME:=python-h11
PKG_VERSION:=0.14.0
PKG_RELEASE:=1
PKG_SOURCE:=h11-0.14.0.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/f5/38/3af3d3633a34a3316095b39c8e8fb4853a28a536e55d347bd8d8e9a14b03
PKG_HASH:=8f19fbbe99e72420ff35c00b27a34cb9937e902a8b810e2c88300c6f0a3b699d
include $(INCLUDE_DIR)/package.mk
define Package/python3-h11
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=HTTP/1.1 protocol library
  DEPENDS:=+python3-light
endef
define Build/Compile
endef
define Package/python3-h11/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/h11
	$(CP) $(PKG_BUILD_DIR)/../h11-0.14.0/h11/. $(1)/usr/lib/python3.14/site-packages/h11/
endef
$(eval $(call BuildPackage,python3-h11))
