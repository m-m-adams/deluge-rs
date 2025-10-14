Current status: Super draft

1. Compilation works
2. Uploaded code via JLink GDB works
3. Debugging works
4. RTT works - may need to specify rtt address of 0x602ff000
5. No peripherals added yet

rza1_hal:
This crate will provide a HAL for the Renesas RZ/A1 family of microcontrollers (or at least the RZ/A1L)

deluge_bsp:
This crate will be a bsp for the deluge as currently setup, ideally with midi/usb/OLED all working

deluge:
This is going to be the main crate, right now it mostly just builds and tries to say hello world
