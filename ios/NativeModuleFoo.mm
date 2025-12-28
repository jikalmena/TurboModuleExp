#import "NativeModuleFoo.h"
#import "TurboModuleExp-Swift.h"

@implementation NativeModuleFoo{
  NativeModuleFooImpl *impl;
}

RCT_EXPORT_MODULE()

- (id) init {
  self = [super init];
  if (self) {
    impl = [[NativeModuleFooImpl alloc] initWithBridge:self];
  }
  return self;
}

- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:(const facebook::react::ObjCTurboModule::InitParams &)params {
  return std::make_shared<facebook::react::NativeModuleFooSpecJSI>(params);
}

- (NSString *)foo:(NSString *)str {
  return [impl foo:str];
}

@end
