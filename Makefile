ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:latest

ADDITIONAL_CFLAGS += -Wno-unused-function

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = BumbleSpoof
BumbleSpoof_FILES = Tweak.x
BumbleSpoof_CFLAGS = -fobjc-arc

BUNDLE_NAME = BumbleSpoofPrefs
BumbleSpoofPrefs_FILES = bumblespoofprefs/BSPRootListController.m
BumbleSpoofPrefs_INSTALL_PATH = /var/jb/Library/PreferenceBundles
BumbleSpoofPrefs_FRAMEWORKS = UIKit Preferences
BumbleSpoofPrefs_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
include $(THEOS_MAKE_PATH)/bundle.mk

