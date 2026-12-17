include $(TOPDIR)/rules.mk
PKG_NAME:=python-croniter
PKG_VERSION:=3.0.4
PKG_RELEASE:=1
PYPI_NAME:=croniter
PKG_HASH:=f9dcd4bdb6c97abedb6f09d6ed3495b13ede4d4544503fa580b6372a56a0c520
PKG_LICENSE:=MIT
include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk
define Package/python3-croniter
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Cron expression iterator
  DEPENDS:=+python3-light +python3-dateutil
endef
$(eval $(call Py3Package,python3-croniter))
$(eval $(call BuildPackage,python3-croniter))
