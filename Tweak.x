#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>
#import <objc/runtime.h>

static BOOL isBumbleApp() {
    NSString *bundleID = [[NSBundle mainBundle] bundleIdentifier];
    return [bundleID isEqualToString:@"com.moxco.bumble"]; // Bumble iOS
}

%hook UIScreen

- (CGRect)bounds {
    if (isBumbleApp()) {
        return CGRectMake(0, 0, 1242, 2688); // подмена логического разрешения
    }
    return %orig;
}

- (CGRect)nativeBounds {
    if (isBumbleApp()) {
        return CGRectMake(0, 0, 1242, 2688); // подмена физического разрешения
    }
    return %orig;
}

- (CGFloat)scale {
    if (isBumbleApp()) {
        return 3.0; // подмена scale
    }
    return %orig;
}

- (CGFloat)nativeScale {
    if (isBumbleApp()) {
        return 3.0; // подмена nativeScale
    }
    return %orig;
}

%end
