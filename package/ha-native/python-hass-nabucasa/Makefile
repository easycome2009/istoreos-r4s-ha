include $(TOPDIR)/rules.mk

PKG_NAME:=python-hass-nabucasa
PKG_VERSION:=2.7.0
PKG_RELEASE:=1
PKG_FILE_DEPENDS:=$(TOPDIR)/configs/r4s-cloud-wheels.lock

include $(INCLUDE_DIR)/package.mk

define Package/python3-hass-nabucasa
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Home Assistant cloud client and pinned dependencies
  DEPENDS:=+python3-light +python3-aiohttp +python3-atomicwrites-homeassistant +python3-attrs +python3-ciso8601 +python3-cryptography +python3-boto3 +python3-envs +python3-pyrfc3339 +python3-pyjwt +python3-pyopenssl +python3-requests +python3-typing-extensions +python3-voluptuous +python3-webrtc-models +python3-yarl
endef

define Build/Prepare
	sh ./files/verify-wheels.sh $(TOPDIR)/configs/r4s-cloud-wheels.lock $(TOPDIR)/../ha-cloud-wheels
	$(INSTALL_DIR) $(PKG_BUILD_DIR)
	$(CP) $(TOPDIR)/../ha-cloud-wheels/. $(PKG_BUILD_DIR)/
endef

define Build/Compile
endef

define Package/python3-hass-nabucasa/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages
	sh ./files/install-wheels.sh $(1)/usr/lib/python3.14/site-packages $(STAGING_DIR_HOST)/bin/patchelf $(PKG_BUILD_DIR)/*.whl
endef

$(eval $(call BuildPackage,python3-hass-nabucasa))
