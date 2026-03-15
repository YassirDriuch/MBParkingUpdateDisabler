export ARCHS = arm64 arm64e
export TARGET = iphone:clang:16.5:17.0
export THEOS_PACKAGE_SCHEME = roothide


include $(THEOS)/makefiles/common.mk

TWEAK_NAME = MBParkingUpdateDisabler
MBParkingUpdateDisabler_LIBRARIES = substrate
MBParkingUpdateDisabler_FILES = Tweak.x
MBParkingUpdateDisabler_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
