include $(TOPDIR)/rules.mk
PKG_NAME:=python-anyio
PKG_VERSION:=4.13.0
PKG_RELEASE:=1
PKG_SOURCE:=anyio-$(PKG_VERSION)-py3-none-any.whl
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/da/42/e921fccf5015463e32a3cf6ee7f980a6ed0f395ceeaa45060b61d86486c2
PKG_HASH:=08b310f9e24a9594186fd75b4f73f4a4152069e3853f1ed8bfbf58369f4ad708
include $(INCLUDE_DIR)/package.mk
define Package/python3-anyio
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Async compatibility library
  DEPENDS:=+python3-light +python3-sniffio +python3-idna +python3-typing-extensions
endef
define Build/Prepare
	mkdir -p $(PKG_BUILD_DIR)
	unzip -q $(DL_DIR)/$(PKG_SOURCE) -d $(PKG_BUILD_DIR)
endef
define Build/Compile
endef
define Package/python3-anyio/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/anyio
	$(CP) $(PKG_BUILD_DIR)/anyio/. $(1)/usr/lib/python3.14/site-packages/anyio/
	$(CP) $(PKG_BUILD_DIR)/anyio-$(PKG_VERSION).dist-info $(1)/usr/lib/python3.14/site-packages/
endef
$(eval $(call BuildPackage,python3-anyio))
