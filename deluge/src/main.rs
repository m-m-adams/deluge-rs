#![no_std]
#![no_main]

use core::fmt::Write;
use core::panic::PanicInfo;
use rtt_target::{ChannelMode, rprintln, rtt_init};
use rza1_hal as hal;

#[panic_handler]
fn panic(_info: &PanicInfo) -> ! {
    loop {}
}

#[cortex_a_rt::entry]
fn main() -> ! {
    // todo - figure out how to adjust the cache offset
    let channels = rtt_init! {
        up: {
            0: { // channel number
                size: 1024, // buffer size in bytes
                mode: ChannelMode::BlockIfFull, // mode (optional, default: NoBlockSkip, see enum ChannelMode)
                name: "Terminal" // name (optional, default: no name)
            }
        }
        down: {
            0: {
                size: 1024,
                name: "Terminal"
            }
        }
    };

    unsafe extern "C" {
        #[link_name = "_SEGGER_RTT"]
        static mut CONTROL_BLOCK: rtt_target::rtt::RttHeader;
    }

    let control_block = core::ptr::addr_of_mut!(CONTROL_BLOCK);

    let mut output = channels.up.0;
    writeln!(output, "Hello, world! I'm at {:?}", control_block).ok();
    let p = unsafe { hal::pac::Peripherals::steal() };
    let clock = p.OSTM0;
    // set to free running with no interrupt for now
    clock.ctl.write(|w| w.md0().clear_bit().md1().set_bit());
    clock.ts.write(|w| w.ts().clear_bit());

    let c = clock.cnt.read().cnt().bits();
    rprintln!("Starting  at {:?}", c);
    clock.cnt.write(|w| w.cnt().bits(0));
    clock.te.write(|w| w.te().set_bit());
    let n = clock.cnt.read().cnt().bits();
    rprintln!("Hello, world!  It's {:?} o clock", n);
    for i in 0..10 {
        writeln!(output, "Hello from rtt {}", i).ok();
    }
    loop {}
}
