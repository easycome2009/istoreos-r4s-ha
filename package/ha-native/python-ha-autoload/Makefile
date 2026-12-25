include $(TOPDIR)/rules.mk
PKG_NAME:=python-ha-autoload
PKG_VERSION:=2026.9.3
PKG_RELEASE:=1
PKG_FILE_DEPENDS:=$(TOPDIR)/configs/r4s-autoload-wheels.lock
include $(INCLUDE_DIR)/package.mk
define Package/python3-ha-autoload
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Home Assistant automatically loaded platform dependencies
  DEPENDS:=+python3-light +python3-yaml +python3-async-timeout
endef
define Build/Prepare
	sh $(TOPDIR)/package/ha-native/python-hass-nabucasa/files/verify-wheels.sh $(TOPDIR)/configs/r4s-autoload-wheels.lock $(TOPDIR)/../ha-autoload-wheels
	$(INSTALL_DIR) $(PKG_BUILD_DIR)
	$(CP) $(TOPDIR)/../ha-autoload-wheels/. $(PKG_BUILD_DIR)/
endef
define Build/Compile
endef
define Package/python3-ha-autoload/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages
	sh $(TOPDIR)/package/ha-native/python-hass-nabucasa/files/install-wheels.sh $(1)/usr/lib/python3.14/site-packages $(STAGING_DIR_HOST)/bin/patchelf $(PKG_BUILD_DIR)/*.whl
endef
$(eval $(call BuildPackage,python3-ha-autoload))
