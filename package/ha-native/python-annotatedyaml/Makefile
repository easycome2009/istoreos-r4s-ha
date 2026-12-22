include $(TOPDIR)/rules.mk

PKG_NAME:=python-annotatedyaml
PKG_VERSION:=1.0.2
PKG_RELEASE:=1

PYPI_NAME:=annotatedyaml
PKG_SOURCE:=annotatedyaml-1.0.2.tar.gz
PKG_SOURCE_URL:=https://pypi.tuna.tsinghua.edu.cn/packages/ec/4b/973067092ee348e331d125acd60c45245f11663373c219650814b43d0025
PKG_HASH:=f9a49952994ef1952ca17d27bb6478342eb1189d2c28e4c0ddbbb32065471fb0

PKG_BUILD_DEPENDS:=python-build/host python-cython/host python-installer/host python-poetry-core/host python-setuptools/host

include $(TOPDIR)/feeds/packages/lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/python/python3-package.mk

PYTHON3_PKG_BUILD_VARS:=REQUIRE_CYTHON=1

define Package/python3-annotatedyaml
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Annotated YAML with secret support
  URL:=https://github.com/home-assistant-libs/annotatedyaml
  DEPENDS:=+python3-light +python3-propcache +python3-yaml +python3-voluptuous
endef

define Package/python3-annotatedyaml/description
Annotated YAML parser used by Home Assistant 2026.9.
endef

$(eval $(call Py3Package,python3-annotatedyaml))
$(eval $(call BuildPackage,python3-annotatedyaml))
