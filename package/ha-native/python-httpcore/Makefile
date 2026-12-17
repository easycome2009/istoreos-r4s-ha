include $(TOPDIR)/rules.mk
PKG_NAME:=python-httpcore
PKG_VERSION:=1.0.4
PKG_RELEASE:=1
PKG_SOURCE:=httpcore-1.0.4.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/03/9d/2055e6b65592d3a485a1141761ba7047674bbe085cebac0988b30e93c9e6
PKG_HASH:=cb2839ccfcba0d2d3c1131d3c3e26dfc327326fbe7a5dc0dbfe9f6c9151bb022
include $(INCLUDE_DIR)/package.mk
define Package/python3-httpcore
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=HTTP core transport library
  DEPENDS:=+python3-light +python3-anyio +python3-h11 +python3-sniffio +python3-certifi +python3-idna
endef
define Build/Compile
endef
define Package/python3-httpcore/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/httpcore
	$(CP) $(PKG_BUILD_DIR)/../httpcore-1.0.4/httpcore/. $(1)/usr/lib/python3.14/site-packages/httpcore/
endef
$(eval $(call BuildPackage,python3-httpcore))
