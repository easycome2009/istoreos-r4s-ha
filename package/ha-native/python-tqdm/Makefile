include $(TOPDIR)/rules.mk
PKG_NAME:=python-tqdm
PKG_VERSION:=4.67.1
PKG_RELEASE:=1
PYPI_NAME:=tqdm
PKG_HASH:=f8aef9c52c08c13a65f30ea34f4e5aac3fd1a34959879d7e59e63027286627f2
PKG_LICENSE:=MPL-2.0
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-tqdm
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Progress meter
  DEPENDS:=+python3-light
endef
$(eval $(call Py3Package,python3-tqdm))
$(eval $(call BuildPackage,python3-tqdm))
