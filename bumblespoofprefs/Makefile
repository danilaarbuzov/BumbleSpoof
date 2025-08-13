ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:latest

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = BumbleSpoofPrefs
BumbleSpoofPrefs_FILES = BSPRootListController.m
BumbleSpoofPrefs_INSTALL_PATH = /var/jb/Library/PreferenceBundles
BumbleSpoofPrefs_FRAMEWORKS = UIKit
BumbleSpoofPrefs_PRIVATE_FRAMEWORKS = Preferences
BumbleSpoofPrefs_CFLAGS = -fobjc-arc

# Копируем plist на этапе сборки
internal-stage::
	mkdir -p $(THEOS_STAGING_DIR)/var/jb/Library/PreferenceLoader/Preferences
	cp $(SRCROOT)/bumblespoofprefs/BumbleSpoofPrefs.plist $(THEOS_STAGING_DIR)/var/jb/Library/PreferenceLoader/Preferences/

include $(THEOS_MAKE_PATH)/bundle.mk
