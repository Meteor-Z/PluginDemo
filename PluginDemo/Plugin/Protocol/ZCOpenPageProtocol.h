//
//  ZCOpenPageProtocol.h
//  PluginDemo
//
//  Created by 刘泽辰 on 2026/12/13.
//

/**

 这是一个协议，外部的人可以依赖这个协议，进行实现，
 调用方通过协议获取到对应的实现类，即可
 
 
 */

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol ZCOpenPageProtocol <NSObject>

@required

// 打开一个页面后，执行一个completionBlock;
- (void)openPage:(dispatch_block_t)complectionBlock;


@end
NS_ASSUME_NONNULL_END
