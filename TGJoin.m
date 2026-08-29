#import <UIKit/UIKit.h>

static NSString *const kTGLink = @"https://t.me/Chetasios1";

__attribute__((constructor))
static void TGJoinLoad(void) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        UIAlertController *alert =
            [UIAlertController alertControllerWithTitle:@"Join Telegram Channel"
                                                message:@"Join our channel for updates"
                                         preferredStyle:UIAlertControllerStyleAlert];

        [alert addAction:[UIAlertAction actionWithTitle:@"Later"
                                                  style:UIAlertActionStyleCancel
                                                handler:nil];

        [alert addAction:[UIAlertAction actionWithTitle:@"Join"
                                                  style:UIAlertActionStyleDefault
                                                  handler:^(__kindof UIAlertAction *action) { openURL: options:@
                                     completionHandler:nil];
        }];

        UIWindow *window = nil;
        for (UIWindow *w in .windows) {
            if (w.isKeyWindow) { window = w; break; }
        }
        UIViewController *root = window.rootViewController;
        while (root.presentedViewController) root = root.presentedViewController; ;
    });
}
