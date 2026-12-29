ARCHS = armv7
TARGET = iphone:clang:6.1:6.0
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = StatusBarLeftTime
StatusBarLeftTime_FILES = Tweak.xm
StatusBarLeftTime_FRAMEWORKS = UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
ARCHS = armv7
TARGET = iphone:clang:latest:6.0
_THEOS_PLATFORM_DPKG_DEB_COMPRESSION = gzip
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = StatusBarLeftTime
StatusBarLeftTime_FILES = Tweak.xm
StatusBarLeftTime_FRAMEWORKS = UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
