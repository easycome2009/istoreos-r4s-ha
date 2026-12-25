include $(TOPDIR)/rules.mk
PKG_NAME:=python-pyspeex-noise
PKG_VERSION:=1.0.2
PKG_RELEASE:=1
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE.md
PYPI_NAME:=pyspeex-noise
PYPI_SOURCE_NAME:=pyspeex_noise
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/ee/1d/7d2ebb8f73c2b2e929b4ba5370b35dbc91f37268ea53f4b6acd9afa532cb
PKG_HASH:=56a888ca2ef7fdea2316aa7fad3636d2fcf5f4450f3a0db58caa7c10a614b254
PKG_BUILD_DEPENDS:=python-setuptools/host python-pybind11/host
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-pyspeex-noise
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Home Assistant pyspeex-noise dependency
  DEPENDS:=+python3-light +libstdcpp
endef
$(eval $(call Py3Package,python3-pyspeex-noise))
$(eval $(call BuildPackage,python3-pyspeex-noise))
