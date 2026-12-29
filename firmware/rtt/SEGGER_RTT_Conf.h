#ifndef SEGGER_RTT_CONF_H
#define SEGGER_RTT_CONF_H

/* SEGGER has no RISC-V default and SCOoOTER may reorder stores. */
#define RTT__DMB() __asm__ volatile ("fence rw, rw" : : : "memory")

#endif
