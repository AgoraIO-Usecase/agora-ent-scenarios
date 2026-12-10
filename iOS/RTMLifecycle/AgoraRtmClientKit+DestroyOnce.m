#import "AgoraRtmClientKit+DestroyOnce.h"
#import <objc/runtime.h>

static char AgoraRtmDestroyStartedKey;

@implementation AgoraRtmClientKit (DestroyOnce)

- (AgoraRtmErrorCode)agora_destroyOnce {
    @synchronized (self) {
        if (objc_getAssociatedObject(self, &AgoraRtmDestroyStartedKey) != nil) {
            return AgoraRtmErrorInstanceAlreadyReleased;
        }
        // RTM 2.2.1 can return InstanceAlreadyReleased even on the first destroy.
        // Keep the marker regardless of the result to avoid deleting its handler twice.
        objc_setAssociatedObject(self, &AgoraRtmDestroyStartedKey, @YES,
                                 OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    // Do not hold the marker lock while the SDK releases its resources.
    return [self destroy];
}

@end
