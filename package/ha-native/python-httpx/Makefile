include $(TOPDIR)/rules.mk
PKG_NAME:=python-httpx
PKG_VERSION:=0.28.1
PKG_RELEASE:=1
PKG_SOURCE:=httpx-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/h/httpx
PKG_HASH:=75e98c5f16b0f35b567856f597f06ff2270a374470a5c2392242528e3e3e42fc
include $(INCLUDE_DIR)/package.mk
define Package/python3-httpx
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=HTTP client for Python
  DEPENDS:=+python3-light +python3-httpcore +python3-anyio +python3-sniffio +python3-certifi +python3-idna
endef
define Build/Compile
endef
define Package/python3-httpx/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/httpx
	$(CP) $(PKG_BUILD_DIR)/../httpx-$(PKG_VERSION)/httpx/. $(1)/usr/lib/python3.14/site-packages/httpx/
endef
$(eval $(call BuildPackage,python3-httpx))
