include $(TOPDIR)/rules.mk
PKG_NAME:=python-httpcore
PKG_VERSION:=1.0.9
PKG_RELEASE:=1
PKG_SOURCE:=httpcore-$(PKG_VERSION)-py3-none-any.whl
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/7e/f5/f66802a942d491edb555dd61e3a9961140fd64c90bce1eafd741609d334d
PKG_HASH:=2d400746a40668fc9dec9810239072b40b4484b640a8c38fd654a024c7a1bf55
include $(INCLUDE_DIR)/package.mk
define Package/python3-httpcore
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=HTTP core transport library
  DEPENDS:=+python3-light +python3-anyio +python3-h11 +python3-sniffio +python3-certifi +python3-idna
endef
define Build/Prepare
	mkdir -p $(PKG_BUILD_DIR)
	unzip -q $(DL_DIR)/$(PKG_SOURCE) -d $(PKG_BUILD_DIR)
endef
define Build/Compile
endef
define Package/python3-httpcore/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/httpcore
	$(CP) $(PKG_BUILD_DIR)/httpcore/. $(1)/usr/lib/python3.14/site-packages/httpcore/
	$(CP) $(PKG_BUILD_DIR)/httpcore-$(PKG_VERSION).dist-info $(1)/usr/lib/python3.14/site-packages/
endef
$(eval $(call BuildPackage,python3-httpcore))
