//
//  ZCOpenPageProtocol.h
//  PluginDemo
//
//  Created by 刘泽辰 on 2026/12/13.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol ZCOpenPageProtocol <NSObject>

@required

// 打开一个页面后，执行一个completionBlock;
- (void)openPage:(dispatch_block_t)complectionBlock;


NS_ASSUME_NONNULL_END
