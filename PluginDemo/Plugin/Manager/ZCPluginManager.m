//
//  ZCPluginManager.m
//  PluginDemo
//
//  Created by 刘泽辰 on 2026/12/13.
//

#import "ZCPluginManager.h"

@interface ZCPluginManager ()

@property (nonatomic, strong) NSArray<NSObject *> *impClassArrary;

@end

@implementation ZCPluginManager


- (instancetype)init {
    self = [super init];
    if (self) {
        _impClassArrary = [NSArray array];
    }
    return self;
}

+(instancetype)sharedManager {
    static dispatch_once_t onceToken;
    static ZCPluginManager *manager;
    dispatch_once(&onceToken, ^{
        manager = [[ZCPluginManager alloc] init];
    });
    return manager;
}



+ (NSObject *)pluginForProtocol:(Protocol *)protocol {
    return [[ZCPluginManager sharedManager] pluginForProtocol:protocol];
}

- (NSObject *)pluginForProtocol:(Protocol *)protocol {
    if (!protocol) {
        return nil;
    }
    
    NSObject *plugin = nil;
    for (int i = 0; i < self.impClassArrary.count; i++) {
        NSObject *imp = self.impClassArrary[i];
        if ([imp conformsToProtocol:protocol]) {
            plugin = imp;
        }
    }
    return plugin;
}


@end
