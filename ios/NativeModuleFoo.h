#import <Foundation/Foundation.h>

#ifdef RCT_NEW_ARCH_ENABLED

#import <NativeModuleSpec/NativeModuleSpec.h>

@interface NativeModuleFoo : NativeModuleFooSpecBase <NativeModuleFooSpec>
@end

#else

@interface NativeModuleFoo : NSObject
@end

#endif
