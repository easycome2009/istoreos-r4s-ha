include $(TOPDIR)/rules.mk

PKG_NAME:=python-webrtc-models
PKG_VERSION:=0.3.0
PKG_RELEASE:=1
PKG_SOURCE:=webrtc_models-0.3.0.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/80/e8/050ffe3b71ff44d3885eee2bed763ca937e2a30bc950d866f22ba657776b
PKG_HASH:=559c743e5cc3bcc8133be1b6fb5e8492a9ddb17151129c21cbb2e3f2a1166526

include $(INCLUDE_DIR)/package.mk

define Package/python3-webrtc-models
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=WebRTC data models
  DEPENDS:=+python3-light +python3-mashumaro
endef

define Build/Compile
endef

define Package/python3-webrtc-models/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/webrtc_models
	$(CP) $(PKG_BUILD_DIR)/../webrtc_models-0.3.0/webrtc_models/. $(1)/usr/lib/python3.14/site-packages/webrtc_models/
endef

$(eval $(call BuildPackage,python3-webrtc-models))
