# SPDX-License-Identifier: GPL-2.0
# Modules absent from the pinned cloud baseline.
LOCAL_SUPPLEMENTAL_RAMDISK_MODULES = [
    "qcom-spmi-temp-alarm.ko",
    "qcom_smd.ko",
    "qcom_pdr_msg.ko",
    "pdr_interface.ko",
    "qcom_pd_mapper.ko",
    "qcom-cpufreq-hw.ko",
]

LOCAL_SUPPLEMENTAL_IN_TREE_MODULES = [
    "drivers/cpufreq/qcom-cpufreq-hw.ko",
    "drivers/dma/qcom/bam_dma.ko",
    "drivers/edac/qcom_edac.ko",
    "drivers/hwtracing/stm/stm_console.ko",
    "drivers/hwtracing/stm/stm_core.ko",
    "drivers/hwtracing/stm/stm_ftrace.ko",
    "drivers/hwtracing/stm/stm_p_basic.ko",
    "drivers/iio/buffer/industrialio-buffer-cb.ko",
    "drivers/mmc/host/cqhci.ko",
    "drivers/mmc/host/sdhci-msm.ko",
    "drivers/rpmsg/qcom_smd.ko",
    "drivers/scsi/sg.ko",
    "drivers/slimbus/slim-qcom-ngd-ctrl.ko",
    "drivers/slimbus/slimbus.ko",
    "drivers/soc/qcom/pdr_interface.ko",
    "drivers/thermal/qcom/qcom-spmi-temp-alarm.ko",
    "drivers/usb/misc/ehset.ko",
    "net/mac80211/mac80211.ko",
    "net/wireless/cfg80211.ko",
]
