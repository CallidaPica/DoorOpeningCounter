#include <stdint.h>
#include <stdbool.h>

typedef struct {
    uint32_t systemTick;
    bool initialized;
} SystemContext_t;

static SystemContext_t sysCtx;

static void System_Init(void);
static void System_Run(void);

int main(void)
{
    System_Init();

    while (1)
    {
        System_Run();
    }

    return 0;
}

static void System_Init(void)
{
    sysCtx.systemTick = 0;
    sysCtx.initialized = true;
    // Initialize peripherals, GPIO, timers, etc.
}

static void System_Run(void)
{
    // Main application loop
    sysCtx.systemTick++;
    // TODO: Add task scheduling and event handling
    (void)sysCtx;
}
