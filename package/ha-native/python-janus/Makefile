include $(TOPDIR)/rules.mk

PKG_NAME:=python-janus
PKG_VERSION:=1.0.0
PKG_RELEASE:=1
PKG_SOURCE:=janus-1.0.0.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/b8/a8/facab7275d7d3d2032f375843fe46fad1cfa604a108b5a238638d4615bdc
PKG_HASH:=df976f2cdcfb034b147a2d51edfc34ff6bfb12d4e2643d3ad0e10de058cb1612

include $(INCLUDE_DIR)/package.mk

define Package/python3-janus
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Thread-safe asyncio queue
  DEPENDS:=+python3-light
endef

define Build/Compile
endef

define Package/python3-janus/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/janus
	$(CP) $(PKG_BUILD_DIR)/../janus-1.0.0/janus/. $(1)/usr/lib/python3.14/site-packages/janus/
endef

$(eval $(call BuildPackage,python3-janus))
