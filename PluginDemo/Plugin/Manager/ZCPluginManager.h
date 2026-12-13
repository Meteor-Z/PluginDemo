//
//  ZCPluginManager.h
//  PluginDemo
//
//  Created by 刘泽辰 on 2026/12/13.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface ZCPluginManager : NSObject

+(instancetype)sharedManager;


// 根据协议获取到对应的实现类
+ (NSObject *)pluginForProtocol:(Protocol *)protocol;



@end

NS_ASSUME_NONNULL_END
