include $(TOPDIR)/rules.mk

PKG_NAME:=python-home-assistant-bluetooth
PKG_VERSION:=2.0.0
PKG_RELEASE:=1
PKG_FILE_DEPENDS:=$(TOPDIR)/configs/r4s-bluetooth-inputs.lock

include $(INCLUDE_DIR)/package.mk

define Package/python3-home-assistant-bluetooth
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Home Assistant Bluetooth and pinned dependencies
  DEPENDS:=+python3-light +python3-aiohttp +python3-async-interrupt +python3-cryptography +python3-mashumaro +python3-orjson +python3-typing-extensions
endef

define Build/Prepare
	sh $(TOPDIR)/package/ha-native/python-hass-nabucasa/files/verify-wheels.sh $(TOPDIR)/configs/r4s-bluetooth-inputs.lock $(TOPDIR)/../ha-bluetooth-inputs
	$(INSTALL_DIR) $(PKG_BUILD_DIR)
	$(CP) $(TOPDIR)/../ha-bluetooth-inputs/. $(PKG_BUILD_DIR)/
	tar -xzf $(PKG_BUILD_DIR)/PyRIC-0.1.6.3.tar.gz -C $(PKG_BUILD_DIR)
endef

define Build/Compile
endef

define Package/python3-home-assistant-bluetooth/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages
	sh $(TOPDIR)/package/ha-native/python-hass-nabucasa/files/install-wheels.sh $(1)/usr/lib/python3.14/site-packages $(STAGING_DIR_HOST)/bin/patchelf $(PKG_BUILD_DIR)/*.whl
	$(CP) $(PKG_BUILD_DIR)/PyRIC-0.1.6.3/pyric $(1)/usr/lib/python3.14/site-packages/
	$(CP) $(PKG_BUILD_DIR)/PyRIC-0.1.6.3/PyRIC.egg-info $(1)/usr/lib/python3.14/site-packages/PyRIC-0.1.6.3.egg-info
	$(INSTALL_DIR) $(1)/usr/share/licenses/python3-home-assistant-bluetooth
	$(CP) $(PKG_BUILD_DIR)/PyRIC-0.1.6.3/LICENSE $(1)/usr/share/licenses/python3-home-assistant-bluetooth/PyRIC-LICENSE
endef

$(eval $(call BuildPackage,python3-home-assistant-bluetooth))
