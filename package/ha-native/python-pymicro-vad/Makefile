include $(TOPDIR)/rules.mk
PKG_NAME:=python-pymicro-vad
PKG_VERSION:=1.0.1
PKG_RELEASE:=1
PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE
PYPI_NAME:=pymicro-vad
PYPI_SOURCE_NAME:=pymicro_vad
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/2e/0f/a92acea368e2b37fbc706f6d049f04557497d981316a2f428b26f14666a9
PKG_HASH:=60e0508b338b694c7ad71c633c0da6fcd2678a88abb8e948b80fa68934965111
PKG_BUILD_DEPENDS:=python-setuptools/host python-pybind11/host
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-pymicro-vad
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Home Assistant pymicro-vad dependency
  DEPENDS:=+python3-light +libstdcpp
endef
$(eval $(call Py3Package,python3-pymicro-vad))
$(eval $(call BuildPackage,python3-pymicro-vad))
