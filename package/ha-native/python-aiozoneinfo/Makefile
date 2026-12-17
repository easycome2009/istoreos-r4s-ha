include $(TOPDIR)/rules.mk

PKG_NAME:=python-aiozoneinfo
PKG_VERSION:=0.2.3
PKG_RELEASE:=1
PKG_SOURCE:=aiozoneinfo-0.2.3.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/40/00/e437a179ab78ed24780ded10bbb5d7e10832c07f62eab1d44ee2f335c95c
PKG_HASH:=987ce2a7d5141f3f4c2e9d50606310d0bf60d688ad9f087aa7267433ba85fff3

include $(INCLUDE_DIR)/package.mk

define Package/python3-aiozoneinfo
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Asyncio zoneinfo helpers
  DEPENDS:=+python3-light
endef

define Build/Compile
endef

define Package/python3-aiozoneinfo/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/aiozoneinfo
	$(CP) $(PKG_BUILD_DIR)/../aiozoneinfo-0.2.3/src/aiozoneinfo/. $(1)/usr/lib/python3.14/site-packages/aiozoneinfo/
endef

$(eval $(call BuildPackage,python3-aiozoneinfo))
