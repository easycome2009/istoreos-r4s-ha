include $(TOPDIR)/rules.mk

PKG_NAME:=python-pycognito
PKG_VERSION:=2023.5.0
PKG_RELEASE:=1
PKG_SOURCE:=pycognito-2023.5.0.tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/2e/3f/680674a3c85008d755661f5e8f7d6d769d944a068e9aafad45bef122c967
PKG_HASH:=3843cfff56969f7c4b0b2fd499877941d0bf33e39c4541dc896c2b83bef5db24

include $(INCLUDE_DIR)/package.mk

define Package/python3-pycognito
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Amazon Cognito client
  DEPENDS:=+python3-light +python3-boto3 +python3-envs +python3-jose +python3-requests
endef

define Build/Compile
endef

define Package/python3-pycognito/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/pycognito
	$(CP) $(PKG_BUILD_DIR)/../pycognito-2023.5.0/pycognito/. $(1)/usr/lib/python3.14/site-packages/pycognito/
endef

$(eval $(call BuildPackage,python3-pycognito))
