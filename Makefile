TARGET := iphone:clang:6.1:5.0
INSTALL_TARGET_PROCESSES = Yelp


include $(THEOS)/makefiles/common.mk

TWEAK_NAME = YelpX

YelpX_FILES = Tweak.x
YelpX_CFLAGS = -fobjc-arc -Wno-gcc-compat

include $(THEOS_MAKE_PATH)/tweak.mk
