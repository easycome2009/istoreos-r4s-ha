include $(TOPDIR)/rules.mk

PKG_NAME:=homeassistant-core
PKG_VERSION:=2026.9.3
PKG_RELEASE:=1

PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=local

# The generic package rules do not include python3-package.mk for this
# non-standard source package. Keep the path in sync with the target runtime.
PYTHON3_PKG_DIR:=/usr/lib/python3.14/site-packages
PROBATIO_WHEEL:=probatio-0.11.4-py3-none-any.whl

include $(INCLUDE_DIR)/package.mk

define Package/homeassistant-core
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Home Assistant Core (native, no Docker)
  URL:=https://www.home-assistant.io/
	DEPENDS:=+python3 +python3-annotatedyaml +python3-aiozoneinfo +python3-propcache +python3-numpy +python3-async-timeout +python3-aiohttp +python3-aiohttp-cors +python3-cryptography +python3-yaml +python3-requests +python3-sqlalchemy +python3-zeroconf +python3-construct +python3-miio +python3-micloud +python3-midea-local +python3-py-ccm15 +python3-psutil-home-assistant +python3-hass-nabucasa +python3-janus +python3-pillow +python3-securetar \
	+python3-home-assistant-bluetooth +python3-astral +python3-async-interrupt +python3-atomicwrites-homeassistant +python3-awesomeversion +python3-bcrypt +python3-ciso8601 \
	+python3-httpx +python3-httpcore +python3-anyio +python3-h11 +python3-aiohttp-fast-url-dispatcher +python3-aiohttp-zlib-ng \
	+python3-jinja2 +python3-lru-dict +python3-orjson +python3-packaging +python3-pyopenssl +python3-slugify \
	+python3-typing-extensions +python3-ulid-transform +python3-voluptuous +python3-voluptuous-serialize +python3-yarl +python3-sniffio \
	+python3-tzlocal +python3-pyjwt +python3-webrtc-models +python3-aiodns +python3-aiogithubapi +python3-aiohttp-fast-zlib +python3-aiohttp-asyncmdnsresolver \
	+python3-audioop-lts +python3-colorlog +python3-cronsim +python3-ha-fnv-hash-fast +python3-standard-aifc +python3-standard-telnetlib +sfdisk +partx-utils +resize2fs
endef

define Package/homeassistant-core/description
 Home Assistant Core installed as a native procd service. The source tree is
 staged by build_r4s_1g_ha.sh and no container runtime is used.
endef

define Build/Prepare
	$(INSTALL_DIR) $(PKG_BUILD_DIR)
	$(CP) $(TOPDIR)/../home-assistant-core-2026.9.3/homeassistant/. $(PKG_BUILD_DIR)/homeassistant/
	$(CP) $(TOPDIR)/../home-assistant-core-2026.9.3/pyproject.toml $(PKG_BUILD_DIR)/
	$(CP) $(TOPDIR)/../home-assistant-frontend-20260826.7/hass_frontend $(PKG_BUILD_DIR)/hass_frontend
	$(CP) $(TOPDIR)/../home-assistant-frontend-20260826.7/home_assistant_frontend-20260826.7.dist-info $(PKG_BUILD_DIR)/home_assistant_frontend-20260826.7.dist-info
	$(CP) $(TOPDIR)/../$(PROBATIO_WHEEL) $(PKG_BUILD_DIR)/$(PROBATIO_WHEEL)
endef

define Build/Compile
endef

define Package/homeassistant-core/install
	$(INSTALL_DIR) $(1)$(PYTHON3_PKG_DIR)/homeassistant
	$(CP) $(PKG_BUILD_DIR)/homeassistant/. $(1)$(PYTHON3_PKG_DIR)/homeassistant/
	$(INSTALL_DIR) $(1)$(PYTHON3_PKG_DIR)/homeassistant/components/midea/translations $(1)$(PYTHON3_PKG_DIR)/homeassistant/components/ccm15/translations
	$(INSTALL_DATA) $(TOPDIR)/../home-assistant-core-2026.9.3/homeassistant/components/midea/translations/en.json $(1)$(PYTHON3_PKG_DIR)/homeassistant/components/midea/translations/en.json
	$(INSTALL_DATA) $(TOPDIR)/../home-assistant-core-2026.9.3/homeassistant/components/midea/translations/zh-Hans.json $(1)$(PYTHON3_PKG_DIR)/homeassistant/components/midea/translations/zh-Hans.json
	$(INSTALL_DATA) $(TOPDIR)/../home-assistant-core-2026.9.3/homeassistant/components/ccm15/translations/en.json $(1)$(PYTHON3_PKG_DIR)/homeassistant/components/ccm15/translations/en.json
	$(INSTALL_DATA) $(TOPDIR)/../home-assistant-core-2026.9.3/homeassistant/components/ccm15/translations/zh-Hans.json $(1)$(PYTHON3_PKG_DIR)/homeassistant/components/ccm15/translations/zh-Hans.json
	$(INSTALL_DIR) $(1)$(PYTHON3_PKG_DIR)
	$(CP) $(PKG_BUILD_DIR)/pyproject.toml $(1)$(PYTHON3_PKG_DIR)/
	unzip -q -o $(PKG_BUILD_DIR)/$(PROBATIO_WHEEL) -d $(1)$(PYTHON3_PKG_DIR)/
	$(INSTALL_DIR) $(1)$(PYTHON3_PKG_DIR)/hass_frontend
	$(CP) $(PKG_BUILD_DIR)/hass_frontend/. $(1)$(PYTHON3_PKG_DIR)/hass_frontend/
	$(CP) $(PKG_BUILD_DIR)/home_assistant_frontend-20260826.7.dist-info $(1)$(PYTHON3_PKG_DIR)/
	$(INSTALL_DIR) $(1)/usr/share/homeassistant/custom_components/xiaomi_miot
	$(CP) $(TOPDIR)/../ha-xiaomi-miot/custom_components/xiaomi_miot/. $(1)/usr/share/homeassistant/custom_components/xiaomi_miot/
	$(INSTALL_DIR) $(1)/usr/share/homeassistant/custom_components/midea_ac
	$(CP) $(TOPDIR)/../ha-midea-ac/custom_components/midea_ac/. $(1)/usr/share/homeassistant/custom_components/midea_ac/
	$(INSTALL_DIR) $(1)/usr/share/homeassistant/custom_components/haier
	$(CP) $(TOPDIR)/../haier/custom_components/haier/. $(1)/usr/share/homeassistant/custom_components/haier/
	$(INSTALL_DIR) $(1)/etc/homeassistant
	$(INSTALL_DATA) ./files/configuration.yaml $(1)/etc/homeassistant/configuration.yaml
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/homeassistant.init $(1)/etc/init.d/homeassistant
	$(INSTALL_BIN) ./files/ha-swapfile.init $(1)/etc/init.d/ha-swapfile
	$(INSTALL_BIN) ./files/resize-r4s-userdata.init $(1)/etc/init.d/resize-r4s-userdata
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) ./files/hass-native $(1)/usr/sbin/hass-native
endef

$(eval $(call BuildPackage,homeassistant-core))
