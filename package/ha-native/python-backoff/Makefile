include $(TOPDIR)/rules.mk
PKG_NAME:=python-backoff
PKG_VERSION:=2.2.1
PKG_RELEASE:=1
PKG_SOURCE:=backoff-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/b/backoff
PKG_HASH:=03f829f5bb1923180821643f8753b0502c3b682293992485b0eef2807afa5cba
include $(INCLUDE_DIR)/package.mk
define Package/python3-backoff
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Function retry decorators
  DEPENDS:=+python3-light
endef
define Build/Compile
endef
define Package/python3-backoff/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/backoff
	$(CP) $(PKG_BUILD_DIR)/../backoff-$(PKG_VERSION)/backoff/. $(1)/usr/lib/python3.14/site-packages/backoff/
endef
$(eval $(call BuildPackage,python3-backoff))
