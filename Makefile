
THEOS_PACKAGE_SCHEME = rootless
ARCHS = arm64
TARGET := iphone:clang:latest:14.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = DTempleSu

DTempleSu_FILES = Tweak.m \
	DAIConfig.m \
	DAIRuntimeLog.m \
	DAISettingsInjector.m \
	DAIStatusProbe.m \
	DAIEasterEgg.m \
	DAIHostRowIcon.m

DTempleSu_CFLAGS = -fobjc-arc
DTempleSu_FRAMEWORKS = UIKit Foundation CoreGraphics QuartzCore Security
DTempleSu_INSTALL_PATH = /Library/MobileSubstrate/DynamicLibraries

include $(THEOS)/makefiles/tweak.mk
