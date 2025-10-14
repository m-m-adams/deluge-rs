/*
Memory configuration for the deluge
*/

MEMORY {
    SDRAM (rwx)         : ORIGIN = 0x0C000000, LENGTH = 0x04000000  /* SDRAM 64MB attached to CS3 H'0C000000 to H'0FFFFFFF */
    RAM012L   (rwx)     : ORIGIN = 0x20000000, LENGTH =  0x002FF000 /* internal 3MB ram */
    SEGGER (rwx)        : ORIGIN = 0x202FF000, LENGTH = 0x00001000  /* mark some ram for RTT to ensure the addresses aren't reused */
    SEGGER_MIRROR (rwx) : ORIGIN = 0x602FF000, LENGTH = 0x00001000  /* uncached mirror of RTT */
    ROM   (rw)          : ORIGIN = 0x18000000, LENGTH = 0x02000000  /* SPI ROM attached to H'18000000 to H'19FFFFFF */
}

REGION_ALIAS("VECTORS", RAM012L);
REGION_ALIAS("CODE", RAM012L);
REGION_ALIAS("DATA", RAM012L);

SECTIONS {
    /* ### Interrupt Handler Entries
     *
     * The IRQ handler walks this section to find registered
     * interrupt handlers
     * Seems to be needed but I can't find any docs?
     * possibly from svd2rust?
     */
    .irq_entries : ALIGN(4)
    {
        /* We put this in the header */
        __irq_entries_start = .;
        /* Here are the entries */
        KEEP(*(.irq_entries));
        /* Keep this block a nice round size */
        . = ALIGN(4);
        /* We put this in the header */
        __irq_entries_end = .;
    } > CODE
    .segger_rtt : ALIGN(4)
    {
        /* ### RTT buffers
         *
         * RTT uses background access and won't sync to the cache for reads or writes.
         * To workaround that we make a section in RAM and then a matching section with the uncached bit set
         * The linker will load to the normal ram section but link all accesses against the uncached copy
         */
        __segger_rtt_start = .;
        KEEP(*(.segger_rtt));
        . = ALIGN(4);
        __segger_rtt_end = .;
    } > SEGGER_MIRROR AT> SEGGER

} INSERT AFTER .text;