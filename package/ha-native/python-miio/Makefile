include $(TOPDIR)/rules.mk
PKG_NAME:=python-miio
PKG_VERSION:=0.5.12
PKG_RELEASE:=1
PYPI_NAME:=python-miio
PKG_HASH:=049c351a0dc53b647a5962a392ba710cde1f4cc4ee8390088f448dab58046c16
PKG_LICENSE:=GPL-3.0-or-later
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-miio
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Xiaomi device protocol library
  DEPENDS:=+python3-light +python3-yaml +python3-appdirs +python3-click +python3-cryptography +python3-defusedxml +python3-netifaces +python3-pytz +python3-tqdm +python3-zeroconf +python3-construct +python3-micloud +python3-attrs +python3-croniter
endef
$(eval $(call Py3Package,python3-miio))
$(eval $(call BuildPackage,python3-miio))
