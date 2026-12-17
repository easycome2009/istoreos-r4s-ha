include $(TOPDIR)/rules.mk
PKG_NAME:=python-atomicwrites-homeassistant
PKG_VERSION:=1.4.1
PKG_RELEASE:=1
PKG_SOURCE:=atomicwrites-homeassistant-1.4.1.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/9a/5a/10ff0fd9aa04f78a0b31bb617c8d29796a12bea33f1e48aa54687d635e44
PKG_HASH:=256a672106f16745445228d966240b77b55f46a096d20305901a57aa5d1f4c2f
include $(INCLUDE_DIR)/package.mk
define Package/python3-atomicwrites-homeassistant
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Atomic file writes for Home Assistant
  DEPENDS:=+python3-light
endef
define Build/Compile
endef
define Package/python3-atomicwrites-homeassistant/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/atomicwrites
	$(CP) $(PKG_BUILD_DIR)/../atomicwrites-homeassistant-1.4.1/atomicwrites/. $(1)/usr/lib/python3.14/site-packages/atomicwrites/
endef
$(eval $(call BuildPackage,python3-atomicwrites-homeassistant))
