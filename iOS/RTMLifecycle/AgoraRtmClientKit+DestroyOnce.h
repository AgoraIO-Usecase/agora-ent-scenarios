#import <AgoraRtmKit/AgoraRtmKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface AgoraRtmClientKit (DestroyOnce)

/// Calls destroy at most once for this client, including calls from different owners.
- (AgoraRtmErrorCode)agora_destroyOnce NS_SWIFT_NAME(destroyOnce());

@end

NS_ASSUME_NONNULL_END
