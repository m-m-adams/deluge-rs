#![no_std]
#![no_main]

use rza1_hal as hal;
use panic_halt as _;
use rtt_target::{rprintln, rtt_init_print, ChannelMode};

#[cortex_a_rt::entry]
fn main() -> ! {
    rtt_init_print!(ChannelMode::BlockIfFull);

    loop {
        rprintln!("Hello, world!");
    }
}