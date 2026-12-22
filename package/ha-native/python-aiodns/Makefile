include $(TOPDIR)/rules.mk
PKG_NAME:=python-aiodns
PKG_VERSION:=4.0.4
PKG_RELEASE:=1
PKG_SOURCE:=aiodns-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/a/aiodns
PKG_HASH:=cb10e0c0d2591636716ad2fe402e977c16d71bdaf76bb8cb49e8a6633596f736
include $(INCLUDE_DIR)/package.mk
define Package/python3-aiodns
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Asynchronous DNS resolver
  DEPENDS:=+python3-light +python3-pycares
endef
define Build/Compile
endef
define Package/python3-aiodns/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/aiodns
	$(CP) $(PKG_BUILD_DIR)/../aiodns-$(PKG_VERSION)/aiodns/. $(1)/usr/lib/python3.14/site-packages/aiodns/
endef
$(eval $(call BuildPackage,python3-aiodns))
