#import <UIKit/UIKit.h>
#import <substrate.h>

static BOOL sbContains(NSString *s, NSString *needle) {
    if (!s || !needle) return NO;
    return [s rangeOfString:needle options:NSCaseInsensitiveSearch].location != NSNotFound;
}

static void sbApplyLeftLayout(id barId) {
    if (!barId || ![barId isKindOfClass:[UIView class]]) return;

    UIView *bar = (UIView *)barId;
    NSArray *subs = [bar subviews];
    if (!subs || [subs count] == 0) return;

    UIView *timeView = nil;
    UIView *carrierView = nil;
    UIView *signalView = nil;
    UIView *wifiView = nil;

    for (UIView *v in subs) {
        NSString *cn = NSStringFromClass([v class]);

        if (sbContains(cn, @"Time")) {
            timeView = v;
        } else if (sbContains(cn, @"Carrier") ||
                   sbContains(cn, @"Operator") ||
                   sbContains(cn, @"Service")) {
            carrierView = v;
        } else if (sbContains(cn, @"Signal")) {
            signalView = v;
        } else if (sbContains(cn, @"Wifi") ||
                   sbContains(cn, @"WiFi") ||
                   sbContains(cn, @"DataNetwork")) {
            wifiView = v;
        }
    }

    if (!timeView) {
        @try {
            id t = [bar valueForKey:@"_timeItemView"];
            if ([t isKindOfClass:[UIView class]]) {
                timeView = (UIView *)t;
            }
        } @catch (NSException *e) {}
    }

    if (carrierView) carrierView.hidden = YES;
    if (!timeView) return;

    CGRect tf = timeView.frame;
    tf.origin.x = 5.0;
    timeView.frame = tf;
    timeView.hidden = NO;

    CGFloat nextX = tf.origin.x + tf.size.width + 4.0;

    if (signalView && !signalView.hidden) {
        CGRect sf = signalView.frame;
        sf.origin.x = nextX;
        signalView.frame = sf;
        nextX = sf.origin.x + sf.size.width + 2.0;
    }

    if (wifiView && !wifiView.hidden) {
        CGRect wf = wifiView.frame;
        wf.origin.x = nextX;
        wifiView.frame = wf;
    }
}

%hook UIStatusBar
- (void)layoutSubviews {
    %orig;
    sbApplyLeftLayout(self);
}
%end

%hook SBStatusBar
- (void)layoutSubviews {
    %orig;
    sbApplyLeftLayout(self);
}
%end

%hook SBLockScreenStatusBar
- (void)layoutSubviews {
    %orig;
    sbApplyLeftLayout(self);
}
%end
