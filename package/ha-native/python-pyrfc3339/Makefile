include $(TOPDIR)/rules.mk

PKG_NAME:=python-pyrfc3339
PKG_VERSION:=1.1
PKG_RELEASE:=1
PKG_SOURCE:=pyRFC3339-1.1.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/00/52/75ea0ae249ba885c9429e421b4f94bc154df68484847f1ac164287d978d7
PKG_HASH:=81b8cbe1519cdb79bed04910dd6fa4e181faf8c88dff1e1b987b5f7ab23a5b1a

include $(INCLUDE_DIR)/package.mk

define Package/python3-pyrfc3339
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=RFC 3339 date time helpers
  DEPENDS:=+python3-light +python3-pytz
endef

define Build/Compile
endef

define Package/python3-pyrfc3339/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/pyrfc3339
	$(CP) $(PKG_BUILD_DIR)/../pyRFC3339-1.1/pyrfc3339/. $(1)/usr/lib/python3.14/site-packages/pyrfc3339/
endef

$(eval $(call BuildPackage,python3-pyrfc3339))
