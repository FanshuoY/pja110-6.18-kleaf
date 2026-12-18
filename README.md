# PJA110 (OnePlus Ace 2 Pro) Linux 6.18 Kleaf 构建

在 `uwuGKI/device_oneplus_aston-kernel` 与 `uwuGKI/kernel_manifest`（SM8550 / Android 17 / Linux 6.18 Kleaf）平台基础上，适配 OnePlus Ace 2 Pro（PJA110 / OP5943L1 / xigua-22851）。

## 内容

- `default.xml`：基于 uwuGKI `kernel_manifest` 的 repo manifest。AOSP remote 修正为 `https://android.googlesource.com/`，移除了 `device/oneplus/aston` 项目。
- `device/oneplus/pja110/`：PJA110 设备配置（由 aston 配置改名并补充 PJA110 bootconfig、vendor cmdline、面板参数；DT 使用 OnePlusOSS 的 xigua-22851 源文件）。
- `device/oneplus/pja110/dts/`：从 OnePlusOSS `android_kernel_modules_and_devicetree_oneplus_sm8550` 分支 `oneplus/sm8550_b_16.0.0_ace_2_pro` 提取的 PJA110/xigua 设备树、display 设备树，以及合并后的 kernel-devicetree `BUILD.bazel`。
- `.github/workflows/build.yml`：GitHub Actions 工作流，执行 repo init/sync、应用 PJA110 配置、`tools/bazel run //device/oneplus/pja110:pja110_dist`，并上传 `out/pja110_618/dist`。

## 说明

- 第一版不集成 KernelSU / SukiSU，仅验证开机。
- 不 fork uwuGKI 的 31 个仓库，构建时通过 manifest 只读引用；应用配置阶段会把 workspace 内 `//device/oneplus/aston:aston_kernel` 引用替换为 `//device/oneplus/pja110:pja110_kernel`。
- 若构建需要修改 uwuGKI 源码，再单独 fork 对应仓库并更新 manifest。
