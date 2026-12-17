include $(TOPDIR)/rules.mk

PKG_NAME:=python-securetar
PKG_VERSION:=2024.2.1
PKG_RELEASE:=1
PKG_SOURCE:=securetar-2024.2.1.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/fb/7a/8977c50b54f474aa0a7541a69c06eb459885c7fc7c7b96de5dd6e939fd51
PKG_HASH:=0475d5d515b52195e1c4095629834dbcf7038be39dea5b734faa59e4286ed068

include $(INCLUDE_DIR)/package.mk

define Package/python3-securetar
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Secure tar archive helpers
  DEPENDS:=+python3-light
endef

define Build/Compile
endef

define Package/python3-securetar/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/securetar
	$(CP) $(PKG_BUILD_DIR)/../securetar-2024.2.1/securetar/. $(1)/usr/lib/python3.14/site-packages/securetar/
endef

$(eval $(call BuildPackage,python3-securetar))
