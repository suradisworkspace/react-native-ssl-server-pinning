#import "SslServerPinning.h"

@implementation SslServerPinning
RCT_EXPORT_MODULE()

SslServerPinningImpl *sslServerPinningImpl = [[SslServerPinningImpl alloc] init];

- (void)fetchCertAsync:(nonnull NSDictionary *)options resolve:(nonnull RCTPromiseResolveBlock)resolve reject:(nonnull RCTPromiseRejectBlock)reject {
  
  [sslServerPinningImpl fetchCertWithCompletion:^(BOOL result) {
    
    resolve(@(result));
  } options:options];
}

- (void)fetch:(nonnull NSString *)url configs:(nonnull NSDictionary *)configs resolve:(nonnull RCTPromiseResolveBlock)resolve reject:(nonnull RCTPromiseRejectBlock)reject {
  [sslServerPinningImpl fetchWithCompletion:^(NSDictionary * _Nullable response, NSError * _Nullable error) {
    if (response != nil) {
      resolve(response);
    } else {
      resolve(error);
    }
  } withUrl:url withConfigs:configs];
}


- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
(const facebook::react::ObjCTurboModule::InitParams &)params
{
  return std::make_shared<facebook::react::NativeSslServerPinningSpecJSI>(params);
}



@end
