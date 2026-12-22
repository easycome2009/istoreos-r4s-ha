include $(TOPDIR)/rules.mk
PKG_NAME:=python-cronsim
PKG_VERSION:=2.7
PKG_RELEASE:=1
PKG_SOURCE:=cronsim-$(PKG_VERSION)-py3-none-any.whl
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/fb/1a/02f105147f7f2e06ed4f734ff5a6439590bb275a53dd91fc73df6312298a
PKG_HASH:=1e1431fa08c51dc7f72e67e571c7c7a09af26420169b607badd4ca9677ffad1e
PKG_LICENSE:=BSD-2-Clause
PKG_LICENSE_FILES:=cronsim-$(PKG_VERSION).dist-info/licenses/LICENSE
include $(INCLUDE_DIR)/package.mk
define Package/python3-cronsim
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Cron expression simulator
  DEPENDS:=+python3-light
endef
define Build/Prepare
	mkdir -p $(PKG_BUILD_DIR)
	unzip -q $(DL_DIR)/$(PKG_SOURCE) -d $(PKG_BUILD_DIR)
endef
define Build/Compile
endef
define Package/python3-cronsim/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages
	$(CP) $(PKG_BUILD_DIR)/cronsim $(1)/usr/lib/python3.14/site-packages/
	$(CP) $(PKG_BUILD_DIR)/cronsim-$(PKG_VERSION).dist-info $(1)/usr/lib/python3.14/site-packages/
endef
$(eval $(call BuildPackage,python3-cronsim))
