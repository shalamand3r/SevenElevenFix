#import <Foundation/Foundation.h>
#include <mach-o/dyld.h>
#include <mach-o/getsect.h>
#include <mach/mach.h>
#include <objc/runtime.h>
#include <string.h>

static void noop(void) {}
static void noop_load(id self, SEL _cmd) {
    (void)self;
    (void)_cmd;
}

__attribute__((constructor))
static void seven_eleven_fix_init(void) {
    uint32_t count = _dyld_image_count();
    for (uint32_t i = 0; i < count; i++) {
        const char *name = _dyld_get_image_name(i);
        if (!name || !strstr(name, "MobileProtect")) continue;

        const struct mach_header_64 *hdr = (const struct mach_header_64 *)_dyld_get_image_header(i);
        if (!hdr) continue;

        unsigned long initSize = 0;
        uint8_t *initSec = getsectiondata(hdr, "__DATA", "__mod_init_func", &initSize);
        if (initSec && initSize >= sizeof(void *)) {
            vm_protect(mach_task_self(), (vm_address_t)initSec, (vm_size_t)initSize, FALSE,
                       VM_PROT_READ | VM_PROT_WRITE | VM_PROT_COPY);
            void (**funcs)(void) = (void (**)(void))initSec;
            for (size_t j = 0; j < initSize / sizeof(void *); j++) {
                if (funcs[j]) funcs[j] = noop;
            }
        }

        unsigned long nlSize = 0;
        uint8_t *nlSec = getsectiondata(hdr, "__DATA", "__objc_nlclslist", &nlSize);
        if (nlSec && nlSize >= sizeof(Class)) {
            Class *classes = (Class *)nlSec;
            for (size_t j = 0; j < nlSize / sizeof(Class); j++) {
                Class cls = classes[j];
                if (!cls) continue;
                Class meta = object_getClass((id)cls);
                Method m = meta ? class_getInstanceMethod(meta, @selector(load)) : NULL;
                if (m) method_setImplementation(m, (IMP)noop_load);
            }
        }
    }
}
