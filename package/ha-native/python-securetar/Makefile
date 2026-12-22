include $(TOPDIR)/rules.mk

PKG_NAME:=python-securetar
PKG_VERSION:=2026.4.1
PKG_RELEASE:=1
PKG_SOURCE:=securetar-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/source/s/securetar
PKG_HASH:=536108c7cec0bdd6fb51abd8d293deba02930124d76ec5dd4599ae5e0c755638

include $(INCLUDE_DIR)/package.mk

define Package/python3-securetar
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Secure tar archive helpers
  DEPENDS:=+python3-light +python3-cryptography +python3-pynacl
endef

define Build/Compile
endef

define Package/python3-securetar/install
	$(INSTALL_DIR) $(1)/usr/lib/python3.14/site-packages/securetar
	$(CP) $(PKG_BUILD_DIR)/../securetar-$(PKG_VERSION)/securetar/. $(1)/usr/lib/python3.14/site-packages/securetar/
endef

$(eval $(call BuildPackage,python3-securetar))
