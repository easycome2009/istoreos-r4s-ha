include $(TOPDIR)/rules.mk

PKG_NAME:=python-snitun
PKG_VERSION:=0.36.2
PKG_RELEASE:=1
PKG_SOURCE:=snitun-0.36.2.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/1c/dc/7863f1b8c96f66a7fed9ee801c490006fc261e2dca737a55029e62657625
PKG_HASH:=a51b4331acb77d72e6f9d6d34a9721d9411d09c804d75abbbccceb76d90076d1

include $(INCLUDE_DIR)/package.mk

define Package/python3-snitun
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Secure NAT traversal tunnel
  DEPENDS:=+python3-light +python3-async-timeout +python3-attrs +python3-cryptography
endef

define Build/Compile
endef

define Package/python3-snitun/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/snitun
	$(CP) $(PKG_BUILD_DIR)/../snitun-0.36.2/snitun/. $(1)/usr/lib/python3.14/site-packages/snitun/
endef

$(eval $(call BuildPackage,python3-snitun))
