include $(TOPDIR)/rules.mk
PKG_NAME:=python-pyturbojpeg
PKG_VERSION:=1.8.3
PKG_RELEASE:=1
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PYPI_NAME:=pyturbojpeg
PYPI_SOURCE_NAME:=pyturbojpeg
PKG_SOURCE_URL:=https://files.pythonhosted.org/packages/f2/2b/5fc7a7f51af947708a5d75d7637e923d2d4e60f43f6a4cfe55ae1ea241a2
PKG_HASH:=c131591a3990cc57f45a8b2705d6261c25df913a19b1fe88de5e911dbe04a1d4
PKG_BUILD_DEPENDS:=python-setuptools/host
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-pyturbojpeg
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Home Assistant pyturbojpeg dependency
  DEPENDS:=+python3-light +python3-numpy +libjpeg-turbo
endef
$(eval $(call Py3Package,python3-pyturbojpeg))
$(eval $(call BuildPackage,python3-pyturbojpeg))
