#import <substrate.h>
#import <mach-o/dyld.h>
#import <Foundation/Foundation.h>

static int (*orig_versionCheck)(void *arg0, void *arg1, void *arg2, void *arg3);

int replaced_versionCheck(void *arg0, void *arg1, void *arg2, void *arg3) {
    NSLog(@"[NoUpdatePopup] versionCheck intercepted, returning 0");
    return 0;
}

__attribute__((constructor)) static void init() {
    @autoreleasepool {
        // Find the module and binary
        uint32_t count = _dyld_image_count();
        for (uint32_t i = 0; i < count; i++) {
            const char *name = _dyld_get_image_name(i);
            if (name && strstr(name, "ParkingPilot.app/ParkingPilot")) {
                const struct mach_header *header = _dyld_get_image_header(i);
                intptr_t base = (intptr_t)header;
                void *funcAddr = (void *)(base + 0x1b31c0);
                
                MSHookFunction(funcAddr, (void *)replaced_versionCheck, (void **)&orig_versionCheck);
                
                NSLog(@"[NoUpdatePopup] Hook placed on adres %p", funcAddr);
                break;
            }
        }
    }
}