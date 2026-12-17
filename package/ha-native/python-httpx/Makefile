include $(TOPDIR)/rules.mk
PKG_NAME:=python-httpx
PKG_VERSION:=0.27.0
PKG_RELEASE:=1
PKG_SOURCE:=httpx-0.27.0.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/5c/2d/3da5bdf4408b8b2800061c339f240c1802f2e82d55e50bd39c5a881f47f0
PKG_HASH:=a0cb88a46f32dc874e04ee956e4c2764aba2aa228f650b06788ba6bda2962ab5
include $(INCLUDE_DIR)/package.mk
define Package/python3-httpx
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=HTTP client for Python
  DEPENDS:=+python3-light +python3-httpcore +python3-anyio +python3-sniffio +python3-certifi +python3-idna
endef
define Build/Compile
endef
define Package/python3-httpx/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/httpx
	$(CP) $(PKG_BUILD_DIR)/../httpx-0.27.0/httpx/. $(1)/usr/lib/python3.14/site-packages/httpx/
endef
$(eval $(call BuildPackage,python3-httpx))
