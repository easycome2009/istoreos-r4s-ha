# iStoreOS + 原生 Home Assistant：NanoPi R4S 1GB

这是面向 **FriendlyELEC NanoPi R4S 1GB（ARM64）** 的实验性固件项目，基于 iStoreOS，将 Home Assistant Core 集成到路由系统中，以原生进程和 OpenWrt `procd` 服务运行，**不依赖 Docker**。项目同时包含 R4S 1GB 镜像布局适配和 Open-Box。

> **测试版，不建议用于生产环境。** 当前镜像中的 Home Assistant 数据目录位于 `/var/lib/homeassistant`，而 `/var` 是临时文件系统。账号、配置和数据库可能在重启后丢失。请先修复并验证持久化，再用于日常运行。

## 已完成的工作

- 基于 iStoreOS 25.12 的源码快照，适配 NanoPi R4S 1GB 镜像构建与分区布局。
- 增加 `package/ha-native/`：Home Assistant 原生服务、启动脚本、Python 依赖包构建配方及 Swap 服务。
- 将 Home Assistant Core 2026.9.3 集成到测试镜像，使用系统 Python 3.14.2 和 NumPy 2.3.4，启动时检查架构和关键模块，不在启动时自动执行 pip。
- 测试镜像内包含 Xiaomi Miot、Midea AC、Haier、AUX Cloud 自定义集成，以及 Open-Box v0.1.260。
- 提供条件式 4 GiB Swap 服务：只有 `/overlay` 有足够空间时才创建并启用。

各家设备集成是否可用取决于设备型号、网络、账号和第三方接口；不能保证所有设备均已测试或可用。

## 测试镜像

镜像及软件包清单见 [Releases](https://github.com/easycome2009/istoreos-r4s-ha/releases)。本次发布的是 2026-10-06 构建的设备测试镜像：

| 项目 | 内容 |
| --- | --- |
| 硬件 | NanoPi R4S 1GB，ARM64 |
| 系统 | iStoreOS 25.12.5，Linux 6.12.94 |
| Home Assistant | Core 2026.9.3，原生服务，无 Docker |
| Open-Box | v0.1.260，镜像内默认面板端口 `2026` |
| 镜像 | `istoreos-r4s-1g-ha-2026.9.3-py314-openbox-v0.1.260-sdcard.img`，641 MiB |
| SHA-256 | `9c60fe726aacc0153c85c85921c3521ac461deae4dff23bd146470c3e8131e08` |

这份原始镜像曾在项目设备上刷写并启动，之后可访问 iStoreOS 和 Open-Box 面板；这不代表所有硬件、Home Assistant 集成、重启持久化或长期稳定性均已验证。设备后来升级到 Open-Box v0.1.518 属于运行时修改，**未包含在本发布镜像中**。

## 写卡与访问

1. 下载 `.img` 镜像，并用发布中的 `SHA256SUMS.txt` 校验。
2. 使用 balenaEtcher，或使用 Rufus 的 DD 镜像模式写入备用 microSD 卡。**写卡会清除目标卡上的数据，请确认设备。**
3. 将卡插入 R4S，从 LAN 口连接电脑并启动。此前测试设备使用 `192.168.100.1`，但访问地址取决于实际镜像配置和网络环境。
4. 在管理页面检查网络和服务。此前测试镜像 Open-Box 面板位于 `http://192.168.100.1:2026/`；首次使用时按面板提示设置密码。

镜像分区表包含约 64 MiB 启动分区、512 MiB 系统分区和 2 GiB userdata 分区；启动区部分内容来自官方 R4S 1GB 镜像。镜像本身约 641 MiB，写入更大的卡后不能假定剩余空间会自动可用。

## 已知限制

- **HA 数据持久化未完成：** `/var/lib/homeassistant` 位于临时文件系统，重启可能丢失账号、配置和数据库。
- **自动扩容不完整：** 当前服务只尝试扩大 ext4 文件系统，不会先扩大 userdata 分区；大容量卡剩余空间可能仍未分配。
- **4 GiB Swap 不保证自动启用：** 初始 userdata 只有 2 GiB，空间不足时服务会跳过创建；需要先安全扩容，再检查 `/proc/swaps`。
- **联网与代理需单独配置：** WAN、订阅、节点和路由规则依赖实际网络；面板或内核运行不代表代理已经成功。
- **源码快照不等于可复现构建：** 当前仓库以浅克隆源码树为基础保存定制修改，没有完整上游 Git 历史；原构建 `.config`、完整输入、最终 WSL 定制提交和构建环境尚未全部整理进仓库，因此暂不能保证从仓库重建出此镜像。
- 镜像及软件版本较旧，安全更新和第三方服务兼容性需要单独评估。

## 源码与上游

R4S 相关修改主要在 `target/linux/rockchip/image/`、`scripts/gen_image_generic.sh` 和 `package/ha-native/`。仓库快照基于 iStoreOS 提交 `83cda09f2609f18be819909c4e632e6c85cef3ec`；其余代码来自各自上游。

上游 iStoreOS/OpenWrt 介绍保留在 [README.upstream.md](README.upstream.md)。各组件遵循各自许可证；Open-Box 自有程序的使用与分发条款以其[官方项目](https://github.com/liandu2024/Open-Box)为准。
