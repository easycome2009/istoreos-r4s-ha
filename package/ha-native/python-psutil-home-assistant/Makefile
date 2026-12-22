include $(TOPDIR)/rules.mk

PKG_NAME:=python-psutil-home-assistant
PKG_VERSION:=0.0.1
PKG_RELEASE:=1
PKG_SOURCE:=psutil-home-assistant-0.0.1.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/01/4f/32a51f53d645044740d0513a6a029d782b35bdc51a55ea171ce85034f5b7
PKG_HASH:=ebe4f3a98d76d93a3140da2823e9ef59ca50a59761fdc453b30b4407c4c1bdb8

include $(INCLUDE_DIR)/package.mk

define Package/python3-psutil-home-assistant
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Home Assistant psutil compatibility package
  DEPENDS:=+python3-light +python3-psutil
endef

define Build/Compile
endef

define Package/python3-psutil-home-assistant/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/psutil_home_assistant
	$(CP) $(PKG_BUILD_DIR)/../psutil-home-assistant-0.0.1/psutil_home_assistant/. $(1)/usr/lib/python3.14/site-packages/psutil_home_assistant/
	$(CP) $(PKG_BUILD_DIR)/../psutil-home-assistant-0.0.1/psutil_home_assistant.egg-info $(1)/usr/lib/python3.14/site-packages/
endef

$(eval $(call BuildPackage,python3-psutil-home-assistant))
