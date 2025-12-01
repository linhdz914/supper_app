//
//  ChatModule.h
//  Chat Module - Native iOS Sub Module
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

//! Project version number for ChatModule.
FOUNDATION_EXPORT double ChatModuleVersionNumber;

//! Project version string for ChatModule.
FOUNDATION_EXPORT const unsigned char ChatModuleVersionString[];

// Export ChatViewController
@class ChatViewController;

// Module interface
@interface ChatModule : NSObject

+ (UIViewController *)createChatViewController;

@end

