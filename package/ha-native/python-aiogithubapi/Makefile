include $(TOPDIR)/rules.mk
PKG_NAME:=python-aiogithubapi
PKG_VERSION:=26.0.0
PKG_RELEASE:=1
PKG_SOURCE:=aiogithubapi-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/a/aiogithubapi
PKG_HASH:=71ee97ebb242378535551ede80605384d1d3536b83e68dae938ce201d06dac33
include $(INCLUDE_DIR)/package.mk
define Package/python3-aiogithubapi
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Asynchronous GitHub API client
  DEPENDS:=+python3-light +python3-aiohttp +python3-backoff
endef
define Build/Compile
endef
define Package/python3-aiogithubapi/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/aiogithubapi
	$(CP) $(PKG_BUILD_DIR)/../aiogithubapi-$(PKG_VERSION)/aiogithubapi/. $(1)/usr/lib/python3.14/site-packages/aiogithubapi/
endef
$(eval $(call BuildPackage,python3-aiogithubapi))
