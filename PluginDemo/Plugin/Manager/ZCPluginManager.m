//
//  ZCPluginManager.m
//  PluginDemo
//
//  Created by 刘泽辰 on 2026/12/13.
//

#import "ZCPluginManager.h"
#import "dlfcn.h"
#import "mach-o/getsect.h"
#import "../ZCPluginDefinition.h"


static ZCPluginManager *_zcPluginManager;

@interface ZCPluginManager ()

@property (nonatomic, strong) NSArray<NSObject *> *impClassArrary;

@end

@implementation ZCPluginManager


- (instancetype)init {
    self = [super init];
    if (self) {
        self.impClassArrary = [NSArray array];
        [self loadDefaultPlugins];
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
- (void)addPlugin:(NSObject *)plguinImpClass {
    if (!plguinImpClass) {
        return;
    }
    NSMutableArray *array = [self.impClassArrary mutableCopy];
    [array addObject:plguinImpClass];
    
    self.impClassArrary = [array copy];
}

- (void)loadDefaultPlugins {
    Dl_info info;
    dladdr(&_zcPluginManager, &info);
    
#ifdef __LP64__
    uint64_t addr = 0;
    const uint64_t mach_header = (uint64_t)info.dli_fbase;
    const struct section_64 *section = getsectbynamefromheader_64((void *)mach_header, "__DATA", "ZC_Plgin");
#else
    // 这个是64的，后续再适配一下
    uint64_t addr = 0;
    const uint64_t mach_header = (uint64_t)info.dli_fbase;
    const struct section_64 *section = getsectbynamefromheader_64((void *)mach_header, "__DATA", "ZC_Plgin");
#endif
    
    if (section == NULL) {
        return;
    }
    
    for (addr = section->offset; addr < section->offset + section->size; addr += sizeof(ZCPlguinMeta)) {
        ZCPlguinMeta *pluginMeta = (ZCPlguinMeta *)(mach_header + addr);
        if (pluginMeta) {
            NSString *className = [NSString stringWithUTF8String:pluginMeta->className];
            Class clas = NSClassFromString(className);
            id plguin = [[clas alloc] init];
            if (plguin) {
                [self addPlugin:plguin];
            }
        }
    }
}


@end
