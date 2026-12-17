include $(TOPDIR)/rules.mk

PKG_NAME:=python-mashumaro
PKG_VERSION:=3.22
PKG_RELEASE:=1
PKG_SOURCE:=mashumaro-3.22.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/d1/e3/a06dcd2e6df094c5e294721926f1f76da30f50823e2ac233a9198e804891
PKG_HASH:=64538cc365204402a060ebde683a86505b5a4344acf6870d79021e9fbfe57360

include $(INCLUDE_DIR)/package.mk

define Package/python3-mashumaro
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Fast Python serialization library
  DEPENDS:=+python3-light
endef

define Build/Compile
endef

define Package/python3-mashumaro/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/mashumaro
	$(CP) $(PKG_BUILD_DIR)/../mashumaro-3.22/mashumaro/. $(1)/usr/lib/python3.14/site-packages/mashumaro/
endef

$(eval $(call BuildPackage,python3-mashumaro))
