ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:13.0
INSTALL_TARGET_PROCESSES = Reynard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = ReynardUpdateBlock
ReynardUpdateBlock_FILES = Tweak.xm
ReynardUpdateBlock_CFLAGS = -fobjc-arc
ReynardUpdateBlock_FRAMEWORKS = Foundation

include $(THEOS_MAKE_PATH)/tweak.mk
