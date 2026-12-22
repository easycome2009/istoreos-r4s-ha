include $(TOPDIR)/rules.mk
PKG_NAME:=python-async-interrupt
PKG_VERSION:=1.2.2
PKG_RELEASE:=1
PKG_SOURCE:=async_interrupt-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/a/async-interrupt
PKG_HASH:=be4331a029b8625777905376a6dc1370984c8c810f30b79703f3ee039d262bf7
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
	$(CP) $(PKG_BUILD_DIR)/../async_interrupt-$(PKG_VERSION)/src/async_interrupt/. $(1)/usr/lib/python3.14/site-packages/async_interrupt/
endef
$(eval $(call BuildPackage,python3-async-interrupt))
