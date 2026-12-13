//
//  ZCPluginDefinition.h
//  PluginDemo
//
//  Created by 刘泽辰 on 2026/12/13.
//

typedef struct {
    const char *className;
}ZCPlguinMeta;

// 将类名写入 Mach-O 自定义 Section。这里不会创建插件实例。
#define ZC_EXPORT_PLUGIN(pluginClass) \
    __attribute__((used, section("__DATA,ZC_Plgin"))) \
    static const ZCPlguinMeta demo_exported_##pluginClass = {#pluginClass};
