// Minimum content size for the ui host's main window.
// `ui.app.run` hard-codes `WindowSpec.standard` (no min size), so the minimum is applied to the
// AppKit window once it exists instead of going through Runner's WindowSpec.
#import <AppKit/AppKit.h>
#include <stdint.h>

void timer_blood_macos_apply_min_size(double w, double h) {
    @autoreleasepool {
        NSWindow *win = NSApp.mainWindow ?: NSApp.keyWindow;
        if (!win) {
            win = NSApp.windows.firstObject;
        }
        if (!win) {
            return;
        }
        static uintptr_t last_win = 0;
        uintptr_t cur = (uintptr_t)(__bridge void *)win;
        if (cur == last_win) {
            return;
        }
        last_win = cur;
        [win setContentMinSize:NSMakeSize(w, h)];
    }
}
