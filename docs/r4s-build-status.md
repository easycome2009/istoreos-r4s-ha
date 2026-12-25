# R4S 1GB 开发构建状态

本分支为开发中的源码，不是可发布固件。不要把源码检查或模拟测试当作实机验收。

## 本次修改

- HA 启动目录改为 `/overlay/homeassistant`；只有 `/overlay` 确认为 ext4/f2fs 块设备挂载时才启动，防止配置写入临时内存。
- 首次启动时将预装自定义集成复制到持久化目录，之后保留用户的修改；HACS 和集成更新不再写入只读的系统目录。
- 新增 `resize-r4s-userdata` 服务：仅对设备树标识为 NanoPi R4S、且 `/overlay` 为 MMC 第三分区的情况操作；目标大小为 8 GiB，不缩小较大的分区，并在卡容量不足、存在后续分区或分区工具检查失败时跳过。
- 更新 HA 软件包依赖，包含扩容所需工具；新增不选择 OpenBox 和 Docker 的构建配置片段。
- 系统分区使用 512 MiB SquashFS；初始独立用户数据分区仍为 ext4，并由扩容服务按条件扩至 8 GiB。关闭额外的 ext4 系统镜像构建，避免将全部 HA 文件装入 512 MiB 未压缩系统分区。
- R4S 专用启动脚本设置 `fstools_overlay_fstype=ext4`。首次启动时数据分区由系统格式化；该参数避免默认自动选择 F2FS 导致 ext4 扩容服务跳过。
- 首次启动的 `mount_root done` 先初始化持久化分区，再依次启动扩容、Swap 和 HA；实际格式化、分区刷新和重启行为仍需实机验证。
- R4S 刷卡镜像覆盖数据分区开头 4 MiB，清除复用卡上旧的文件系统签名；刷卡会破坏该分区现有数据。保留配置的正常 sysupgrade 跳过该分区。

这些改动已编译为候选镜像，但尚未经过 R4S 实机启动、断电恢复或重启持久化验证。自动分区操作具有数据风险：现阶段不要将此开发版本用于含重要数据的卡。

## 历史构建材料与差异

源码快照基于 iStoreOS `83cda09f2609f18be819909c4e632e6c85cef3ec`，但旧成功构建使用过另外的 WSL 活动仓库和经过修改的 `feeds/packages`。历史记录提到主树提交 `b7519f8`、feed 提交 `2772d36`；两者目前均未在保存的源码快照中找到。旧构建的具体 feeds 锁定版本、完整构建环境和后处理步骤仍需恢复。

2026-12-22 在隔离 WSL 环境中用公开 feeds 进行预检查，出现 `python3-aiohttp`、`python3-annotatedyaml` 等 HA 依赖缺失，以及 LuCI 包的 Kconfig 递归依赖。已从本地快照恢复部分配方，添加缺失的异步网络包，并尝试以固定的 OpenWrt Python 3.14 配方替代缺失 feed；此组合不是原 feed，仍需完整编译及运行时验证。

本机保存有 HA Core 2026.9.3 源码、20260826.7 前端 wheel 和部分第三方集成；HA 上游源码和 Midea 集成存在本地补丁。公开构建流程需要恢复、审阅并记录这些补丁和所有输入的版本与校验值，不能假设上游原始源码与旧镜像相同。旧镜像的启动区还引用官方 R4S 1GB 镜像数据，需要确定其来源、授权和可复现的生成方式。

## 试验性构建准备

`configs/feeds.r4s.locked.conf` 固定本次试验的 feed 版本；`scripts/r4s-prepare-build.sh` 在**全新的隔离克隆**中准备这些 feeds、固定提交的 HA 与三个集成、前端和 `probatio` wheel，以及锁定的云和蓝牙输入，并校验这些文件的 SHA-256。HA 集成的英文和简体中文翻译从同版本、校验过的官方 HA wheel 提取；源码 Git 检出本身不含这些发布生成的翻译。脚本会用固定提交 `670a7b3b0ebee25b76d78d6387be1bcb7ae9e676` 的 OpenWrt Python feed 替代缺失的原 feed，使用 Python 3.14.7；这是新的实验构建输入，不是旧镜像的精确复现。

脚本拒绝覆盖既有 feeds、`.config` 或输入目录。2026-12-25 在新的 WSL 隔离检出中，使用已校验的本地缓存完成了包含云、蓝牙和翻译输入的准备脚本；生成的 `.config` 与当时的增量构建配置一致。尚未完成两次干净编译及镜像对比，不能据此声称最终镜像可复现。构建使用的 Linux 依赖、上游许可证、启动区生成方式和最终软件包版本仍需验收。

如果已有前端、`probatio`、云组件或蓝牙输入，可将它们放在同一个缓存目录并设置 `R4S_BUILD_CACHE=/path/to/cache` 后运行准备脚本。脚本会优先复制缓存文件，并对缓存和下载文件执行相同的 SHA-256 校验；没有对应缓存时仍从固定上游地址下载。

准备完成后执行 `sh scripts/r4s-build-image.sh`，可通过 `R4S_JOBS` 调整并行数。脚本使用 Linux 工具目录组成的 PATH，避免 WSL 继承含空格的 Windows 路径时，GNU `find -execdir` 拒绝生成镜像。Cargo 和 Rust 下载可使用受信任的镜像，源文件和锁定依赖仍需通过原有哈希校验。

`scripts/audit-ha-dependencies.py` 可将 HA 的直接依赖与本地配方名称及版本逐项对照，辅助发现遗漏。该工具只按名称查找，不解析别名或传递依赖，`NO MATCH` 需要人工复核；存在配方也不代表被选择、已成功构建或可在目标系统运行。

HA 以 `--skip-pip` 启动，第三方集成的 Python 依赖不会由 HA 自动安装。部分音频依赖已补入；指定的 `uv==0.12.5` 没有发现 ARM64 musl wheel，能否在此运行模式下完全省略仍需目标环境验证。不能将镜像描述为已验证的通用 HA 安装。

云组件使用 `configs/r4s-cloud-wheels.lock` 固定九个上游 wheel 的地址和 SHA-256，准备和打包时均校验。其中 grpcio 和 regex 是上游提供的 ARM64 musl 原生二进制 wheel，其他为 Python wheel；软件包保留各 wheel 的元数据和许可证文件。使用这些 wheel 在旧镜像的隔离 ARM64 模拟根文件系统中导入 HA 云组件并通过配置检查；新固件的构建、云账号连接和实机运行尚未验证。最终发布仍需核对各依赖的许可证及其分发条件。

为兼容 OpenWrt 的 musl 库名称，打包时使用 `patchelf` 将 wheel 中 ELF 文件的 `libc.musl-aarch64.so.1` 依赖改为 `libc.so`。原始 wheel 校验发生在修改之前，修改后的 ELF 已在旧镜像隔离 ARM64 环境中做过导入测试；wheel 原有 RECORD 不反映此处的二进制修改。

蓝牙和 USB 发现依赖由 `configs/r4s-bluetooth-inputs.lock` 固定。该清单包含 ARM64 musl wheel，以及 GPL 授权的 PyRIC 源码包；安装时保留 wheel 中的许可证和 PyRIC 许可证。HA 蓝牙组件已在补入这些输入的旧镜像隔离 ARM64 环境中成功导入，HA 配置检查正常退出；尚未验证真实适配器、扫描、连接或新镜像运行。所有输入的分发条件仍需在发布前审阅。

首次构建的新镜像在 ARM64 隔离启动检查中暴露 `httpcore` 版本与 Python 3.14 不兼容和时区数据库缺失；已把 HTTP 依赖版本对齐 HA 约束并加入时区数据。用补充依赖及主机时区数据的隔离副本测试，HA 返回 HTTP 302 并创建数据库，但多个自动加载的可选组件仍缺少依赖并报错。新配方仍需重建镜像及实机验证，当前不能发布为验证通过的固件。

自动加载平台的纯 Python 依赖由 `configs/r4s-autoload-wheels.lock` 固定；语音识别相关的三个原生扩展和相机 Python 绑定使用固定源码交叉编译。构建额外启用 libturbojpeg API。新增包已编入候选镜像，其相机和语音功能仍需目标环境验证。

2026-12-26 的候选镜像已编译成功，包含 FFmpeg 6.1.4。SHA-256、分区表、启动参数、服务顺序、旧文件系统签名清除及 OpenBox/Docker 排除检查通过。提取镜像根文件系统后，QEMU user 中的 HA 返回 HTTP 302、创建 SQLite 数据库，蓝牙与云组件可导入；FFmpeg 的 ARM64 可执行文件也可运行。为模拟子进程，测试副本使用 QEMU 包装器，不修改镜像本身。模拟环境的 Zeroconf 遇到 `Protocol not available`，真实网络、适配器及各集成功能仍需实机测试。

## 已执行检查

在 Linux 上运行：

```sh
sh -n package/ha-native/files/hass-native
sh -n package/ha-native/files/homeassistant.init
sh -n package/ha-native/files/resize-r4s-userdata.init
python3 tests/test_r4s_grow.py
python3 tests/test_ha_persistence.py
sh tests/test-r4s-layout.sh
```

最后一项需要 Linux 的 `sfdisk`、`truncate` 和足以创建 12 GiB 稀疏文件的文件系统。测试使用临时文件，不操作真实磁盘。模拟测试覆盖正常扩容、已有后续分区、小卡、非 R4S、非 ext4、内核刷新失败和已扩容情况；它不等同于真实设备测试。

构建镜像后，可运行 `bash tests/test-r4s-image.sh path/to/r4s-squashfs-sysupgrade.img.gz` 检查压缩数据、分区布局、启动参数、服务顺序和旧文件系统签名清除。该测试使用临时文件；需要构建出的 `fwtool`、`unsquashfs`、`sfdisk`、`debugfs`、`mkfs.ext4` 和 `blkid`。它不启动真实 R4S，也不替代实机验收。

### 旧镜像隔离测试（2026-12-22）

从旧镜像的 SquashFS 提取独立根文件系统，使用 QEMU user 模拟 ARM64：Python 3.14.2 可导入 HA bootstrap。将 `colorlog`、前端版本元数据、SQLAlchemy、FNV 和 psutil 元数据按待修复版本补入该隔离副本后，HA 配置检查不再报告缺少前端或 recorder 依赖；HA 以 `--skip-pip` 启动后，测试端口返回 HTTP 302，并创建 SQLite 数据库。模拟环境未挂载 `/proc`，且无法直接运行 ARM64 的 FFmpeg 子进程，因此出现相应告警。该测试使用了旧镜像根文件系统和额外安装的 wheel，**不是新固件构建或实机验收**。

## 发布前验收

恢复可复现输入并在干净环境编译后，至少需要核对镜像软件包清单不含 OpenBox/Docker，验证首次启动、网络、HA 首次配置、重启后的账号和数据库、断电恢复、2 GiB 到 8 GiB 的扩容、后续分区保护及 4 GiB Swap。实机验收应使用备用卡，并保留现有可用系统。
