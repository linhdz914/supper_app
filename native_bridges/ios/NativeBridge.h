#import <Flutter/Flutter.h>

@interface NativeBridge : NSObject <FlutterPlugin>

/// Register a native module
+ (void)registerModule:(NSString *)moduleName 
            withVersion:(NSString *)version
              andConfig:(NSDictionary *)config;

/// Unregister a native module
+ (void)unregisterModule:(NSString *)moduleName;

/// Call a method on a native module
+ (id)callModuleMethod:(NSString *)moduleName 
               method:(NSString *)method 
           withParams:(NSDictionary *)params;

@end

