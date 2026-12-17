include $(TOPDIR)/rules.mk
PKG_NAME:=python-anyio
PKG_VERSION:=4.1.0
PKG_RELEASE:=1
PKG_SOURCE:=anyio-4.1.0.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/6e/57/075e07fb01ae2b740289ec9daec670f60c06f62d04b23a68077fd5d73fab
PKG_HASH:=5a0bec7085176715be77df87fc66d6c9d70626bd752fcc85f57cdbee5b3760da
include $(INCLUDE_DIR)/package.mk
define Package/python3-anyio
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Async compatibility library
  DEPENDS:=+python3-light +python3-sniffio +python3-idna
endef
define Build/Compile
endef
define Package/python3-anyio/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/anyio
	$(CP) $(PKG_BUILD_DIR)/../anyio-4.1.0/src/anyio/. $(1)/usr/lib/python3.14/site-packages/anyio/
endef
$(eval $(call BuildPackage,python3-anyio))
