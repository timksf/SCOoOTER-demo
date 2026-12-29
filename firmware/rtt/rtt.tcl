# RTT terminal on TCP port 9090. Load it after a target configuration:
#   openocd -f openocd.cfg -f firmware/rtt/rtt.tcl

if {![info exists SCOOOTER_RTT_PORT]} {
    set SCOOOTER_RTT_PORT 9090
}

if {[catch {help rtt setup} text] || ![string match "*rtt setup*" $text]} {
    error "this OpenOCD has no RTT support for RISC-V targets, use the one from the Nix shell"
}

# The hart has no address translation, and OpenOCD can only check while it is halted.
riscv virt2phys_mode off

rtt setup 0x80000000 0xF000 "SEGGER RTT"

# The control block only exists once the boot ROM has started the application.
for {set attempt 0} {[catch {rtt start}]} {incr attempt} {
    if {$attempt == 50} {
        error "no RTT control block found, is the demo firmware running?"
    }
    sleep 200
}

rtt server start $SCOOOTER_RTT_PORT 0
