include $(TOPDIR)/rules.mk

PKG_NAME:=python-tzlocal
PKG_VERSION:=5.2
PKG_RELEASE:=1
PKG_SOURCE:=tzlocal-5.2.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/t/tzlocal
PKG_HASH:=8d399205578f1a9342816409cc1e46a93ebd5755e39ea2d85334bea911bf0e6e

include $(INCLUDE_DIR)/package.mk

define Package/python3-tzlocal
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Local timezone information
  DEPENDS:=+python3-light
endef

define Build/Compile
endef

define Package/python3-tzlocal/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/tzlocal
	$(CP) $(PKG_BUILD_DIR)/../tzlocal-5.2/tzlocal/. $(1)/usr/lib/python3.14/site-packages/tzlocal/
endef

$(eval $(call BuildPackage,python3-tzlocal))
