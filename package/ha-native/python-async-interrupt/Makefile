include $(TOPDIR)/rules.mk
PKG_NAME:=python-async-interrupt
PKG_VERSION:=1.1.1
PKG_RELEASE:=1
PKG_SOURCE:=async_interrupt-1.1.1.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/6e/cb/4e2b30cb2b99fbf02bf8d56f2f3ef71cc69bbbc6c0ef2906a470d69b1ea0
PKG_HASH:=1e5999f0980b5db21293e4cd022518eeaf52284c0499631932a1df250cb99215
include $(INCLUDE_DIR)/package.mk
define Package/python3-async-interrupt
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Async interrupt helpers
  DEPENDS:=+python3-light
endef
define Build/Compile
endef
define Package/python3-async-interrupt/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/async_interrupt
	$(CP) $(PKG_BUILD_DIR)/../async_interrupt-1.1.1/src/async_interrupt/. $(1)/usr/lib/python3.14/site-packages/async_interrupt/
endef
$(eval $(call BuildPackage,python3-async-interrupt))
