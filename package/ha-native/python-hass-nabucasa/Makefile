include $(TOPDIR)/rules.mk

PKG_NAME:=python-hass-nabucasa
PKG_VERSION:=0.78.0
PKG_RELEASE:=1
PKG_SOURCE:=hass-nabucasa-0.78.0.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/88/02/1ad7e5681a6f223b8756268f6c984f169f0a8ddb419137809b5058a6b580
PKG_HASH:=f2bb020398bfa2e9f4cf5a3e88016037f5edc16c1b4b6360f3c4d37aee0fcecd

include $(INCLUDE_DIR)/package.mk

define Package/python3-hass-nabucasa
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Home Assistant Nabu Casa cloud client
  DEPENDS:=+python3-light +python3-aiohttp +python3-atomicwrites-homeassistant +python3-cryptography +python3-jose +python3-boto3 +python3-pycognito +python3-snitun +python3-acme
endef

define Build/Compile
endef

define Package/python3-hass-nabucasa/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/hass_nabucasa
	$(CP) $(PKG_BUILD_DIR)/../hass-nabucasa-0.78.0/hass_nabucasa/. $(1)/usr/lib/python3.14/site-packages/hass_nabucasa/
endef

$(eval $(call BuildPackage,python3-hass-nabucasa))
