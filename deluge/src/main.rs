#![no_std]
#![no_main]

use rza1_hal as hal;
use panic_halt as _;
use rtt_target::{rprintln, rtt_init_print, ChannelMode};

#[cortex_a_rt::entry]
fn main() -> ! {
    rtt_init_print!(ChannelMode::BlockIfFull);
    let p = unsafe {hal::pac::Peripherals::steal()};
    let clock = p.OSTM0;
    // set to free running with no interrupt for now
    clock.ctl.write(|w| {w.md0().clear_bit().md1().set_bit()});
    clock.ts.write(|w| {w.ts().clear_bit()});

    let c = clock.cnt.read().cnt().bits();
    rprintln!("Starting  at {:?}", c);
    clock.cnt.write(|w| {w.cnt().bits(0)});
    clock.te.write(|w| {w.te().set_bit()});
    loop {
        let n  =  clock.cnt.read().cnt().bits();
        rprintln!("Hello, world!  It's {:?} o clock", n);
    }
}