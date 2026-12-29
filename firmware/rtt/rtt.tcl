# RTT terminal on TCP port 9090. Load it after a target configuration:
#   openocd -f openocd.cfg -f firmware/rtt/rtt.tcl

if {![info exists SCOOOTER_RTT_PORT]} {
    set SCOOOTER_RTT_PORT 9090
}

# The hart has no address translation, and OpenOCD can only check while it is halted.
riscv virt2phys_mode off

rtt setup 0x80000000 0xF000 "SEGGER RTT"

# The control block only exists once the boot ROM has started the application.
for {set attempt 0} {$attempt < 50} {incr attempt} {
    rtt start
    if {![catch {rtt channels}]} {
        break
    }
    sleep 200
}

rtt server start $SCOOOTER_RTT_PORT 0
