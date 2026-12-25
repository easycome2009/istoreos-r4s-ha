include $(TOPDIR)/rules.mk
PKG_NAME:=python-gazetteer-matcher
PKG_VERSION:=1.1.0
PKG_RELEASE:=1
PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE
PYPI_NAME:=gazetteer-matcher
PYPI_SOURCE_NAME:=gazetteer_matcher
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/75/7d/2bc97376715b9d95c769fe07b4143b2e7d51e7d08150714d7cce3e1c0203
PKG_HASH:=844d11cb781302aded70f0a8eae8a2d1601e6e2aaa006745a667b500097635cc
PKG_BUILD_DEPENDS:=python-setuptools/host
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-gazetteer-matcher
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Home Assistant gazetteer-matcher dependency
  DEPENDS:=+python3-light +python3-ha-autoload +libstdcpp
endef
$(eval $(call Py3Package,python3-gazetteer-matcher))
$(eval $(call BuildPackage,python3-gazetteer-matcher))
