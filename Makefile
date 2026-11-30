TARGET := iphone:clang:latest:14.0
ARCHS = arm64 arm64e
THEOS_PACKAGE_SCHEME ?= rootless
INSTALL_TARGET_PROCESSES = WhatsApp Preferences

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = TickTint
SUBPROJECTS += ticktintprefs
TickTint_FILES = Tweak.x
TickTint_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
include $(THEOS_MAKE_PATH)/aggregate.mk
