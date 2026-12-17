include $(TOPDIR)/rules.mk
PKG_NAME:=python-aiohttp-zlib-ng
PKG_VERSION:=0.3.1
PKG_RELEASE:=1
PKG_SOURCE:=aiohttp_zlib_ng-0.3.1.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/39/14/3a5233e51e5ea81fc4c956cb6b48964b2bbe2ac07fe2ab526c75af2d086a
PKG_HASH:=e8ac72b855a194da4c869e89f69a9dc9339229d2366931dfea34cff93fb960fa
include $(INCLUDE_DIR)/package.mk
define Package/python3-aiohttp-zlib-ng
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=aiohttp zlib acceleration adapter
  DEPENDS:=+python3-aiohttp +python3-light
endef
define Build/Compile
endef
define Package/python3-aiohttp-zlib-ng/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/aiohttp_zlib_ng
	$(CP) $(PKG_BUILD_DIR)/../aiohttp_zlib_ng-0.3.1/src/aiohttp_zlib_ng/. $(1)/usr/lib/python3.14/site-packages/aiohttp_zlib_ng/
	$(INSTALL_DATA) ./files/__init__.py $(1)/usr/lib/python3.14/site-packages/aiohttp_zlib_ng/__init__.py
endef
$(eval $(call BuildPackage,python3-aiohttp-zlib-ng))
