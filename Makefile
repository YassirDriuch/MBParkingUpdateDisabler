ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0
INSTALL_TARGET_PROCESSES = ParkingPilot
PACKAGE_VERSION = 0.0.1


include $(THEOS)/makefiles/common.mk

TWEAK_NAME = MBParkingUpdateDisabler
MBParkingUpdateDisabler_LIBRARIES = substrate
MBParkingUpdateDisabler_FILES = Tweak.xm
MBParkingUpdateDisabler_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
