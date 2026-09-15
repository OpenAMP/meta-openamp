FILESEXTRAPATHS:prepend := "${THISDIR}:"
SRC_URI:append = " file://openamp-kmeta;type=kmeta;name=openamp-kmeta;destsuffix=openamp-kmeta"

KERNEL_FEATURES:append = "${@bb.utils.contains('DISTRO_FEATURES', 'openamp', ' cfg/openamp.scc', '', d)}"

# genericarm64 via qemuarm64 w/ openamp distro feature
KERNEL_FEATURES:append:qemuarm64 = "${@bb.utils.contains('DISTRO_FEATURES', 'openamp', ' cfg/remoteproc-generic-arm64.scc', '', d)}"
KERNEL_FEATURES:append:generic-arm64 = "${@bb.utils.contains('DISTRO_FEATURES', 'openamp', ' cfg/remoteproc-generic-arm64.scc', '', d)}"
KERNEL_FEATURES:append:genericarm64 = "${@bb.utils.contains('DISTRO_FEATURES', 'openamp', ' cfg/remoteproc-generic-arm64.scc', '', d)}"
KERNEL_FEATURES:append:qemuarm = "${@bb.utils.contains('DISTRO_FEATURES', 'openamp', ' cfg/remoteproc-generic-armv7a.scc', '', d)}"
KERNEL_FEATURES:append:generic-armv7a = "${@bb.utils.contains('DISTRO_FEATURES', 'openamp', ' cfg/remoteproc-generic-armv7a.scc', '', d)}"
