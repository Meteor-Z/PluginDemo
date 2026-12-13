//
//  ZCOpenPageImp.m
//  PluginDemo
//
//  Created by 刘泽辰 on 2026/12/13.
//

#import "ZCOpenPageImp.h"
#import "../ZCPluginDefinition.h"
@implementation ZCOpenPageImp


ZC_EXPORT_PLUGIN(ZCOpenPageImp);

- (void)openPage:(dispatch_block_t)complectionBlock {
    NSLog(@"zechen 这是 imp 中的实现");
    if (complectionBlock) {
        complectionBlock();
    }
}


@end
