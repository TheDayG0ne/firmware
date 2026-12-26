################################################################################
# rts3903-osdrv
################################################################################

RTS3903_OSDRV_VERSION =
RTS3903_OSDRV_SITE =
RTS3903_OSDRV_LICENSE = Proprietary

# WIP: no OpenIPC kernel source for RTS3903 yet. This package is a placeholder
# for vendor kernel modules / sensor drivers.

define RTS3903_OSDRV_INSTALL_TARGET_CMDS
	$(INSTALL) -m 755 -d $(TARGET_DIR)/lib/modules
endef

$(eval $(generic-package))
