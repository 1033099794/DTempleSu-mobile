#import <UIKit/UIKit.h>
#import "DAISettingsInjector.h"

// 仅在抖音目标 Bundle ID 中安装设置页与只读状态检测。
static BOOL DTSSupportedHost(void) {
    NSString *bid = [NSBundle mainBundle].bundleIdentifier ?: @"";
    NSString *prefix = @"com.ss.iphone.ugc.aweme";
    if (bid.length < prefix.length) return NO;
    NSRange range = NSMakeRange(0, prefix.length);
    if ([bid compare:prefix options:NSCaseInsensitiveSearch range:range] != NSOrderedSame) return NO;
    return bid.length == prefix.length || [bid characterAtIndex:prefix.length] == '.';
}

__attribute__((constructor))
static void DAIInit(void) {
    @autoreleasepool {
        if (!DTSSupportedHost()) return;
        dispatch_async(dispatch_get_main_queue(), ^{
            [DAISettingsInjector install];
        });
    }
}
