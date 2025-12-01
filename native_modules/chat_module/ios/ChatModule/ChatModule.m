//
//  ChatModule.m
//  Chat Module - Native iOS Sub Module
//

#import "ChatModule.h"
#import "ChatModule-Swift.h"

@implementation ChatModule

+ (UIViewController *)createChatViewController {
    ChatViewController *viewController = [[ChatViewController alloc] init];
    return viewController;
}

@end

