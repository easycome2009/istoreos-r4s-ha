include $(TOPDIR)/rules.mk
PKG_NAME:=python-construct
PKG_VERSION:=2.10.68
PKG_RELEASE:=1
PYPI_NAME:=construct
PKG_HASH:=7b2a3fd8e5f597a5aa1d614c3bd516fa065db01704c72a1efaaeec6ef23d8b45
PKG_LICENSE:=MIT
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-construct
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Declarative binary data parser
  DEPENDS:=+python3-light
endef
$(eval $(call Py3Package,python3-construct))
$(eval $(call BuildPackage,python3-construct))
