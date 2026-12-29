ARCHS = armv7
TARGET = iphone:clang:6.1:6.0
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = StatusBarLeftTime
StatusBarLeftTime_FILES = Tweak.xm
StatusBarLeftTime_FRAMEWORKS = UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
