#import <Foundation/Foundation.h>

static NSString *const RUBUpdateURL = @"https://github.com/minh-ton/reynard-browser/releases/download/0.0.1-a1/source.json";
static NSString *const RUBUpdateNotification = @"Settings.AppUpdateAvailable";

static BOOL RUBIsUpdateURL(NSURL *url) {
    return [[url absoluteString] isEqualToString:RUBUpdateURL];
}

%hook NSData

+ (id)dataWithContentsOfURL:(NSURL *)url {
    if (RUBIsUpdateURL(url)) {
        NSLog(@"[ReynardUpdateBlock] blocked update source");
        return nil;
    }
    return %orig;
}

+ (id)dataWithContentsOfURL:(NSURL *)url options:(NSDataReadingOptions)options error:(NSError **)error {
    if (RUBIsUpdateURL(url)) {
        NSLog(@"[ReynardUpdateBlock] blocked update source with options");
        return nil;
    }
    return %orig;
}

- (id)initWithContentsOfURL:(NSURL *)url {
    if (RUBIsUpdateURL(url)) return nil;
    return %orig;
}

- (id)initWithContentsOfURL:(NSURL *)url options:(NSDataReadingOptions)options error:(NSError **)error {
    if (RUBIsUpdateURL(url)) return nil;
    return %orig;
}

%end

%hook NSNotificationCenter

- (void)postNotificationName:(NSString *)name object:(id)object {
    if ([name isEqualToString:RUBUpdateNotification]) {
        NSLog(@"[ReynardUpdateBlock] suppressed update notification");
        return;
    }
    %orig;
}

- (void)postNotificationName:(NSString *)name object:(id)object userInfo:(NSDictionary *)userInfo {
    if ([name isEqualToString:RUBUpdateNotification]) {
        NSLog(@"[ReynardUpdateBlock] suppressed update notification");
        return;
    }
    %orig;
}

%end
