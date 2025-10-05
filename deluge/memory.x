/*
Memory configuration for the deluge
*/

MEMORY {
    SDRAM (rwx)   : ORIGIN = 0x0C000000, LENGTH = 0x04000000  /* SDRAM 64MB attached to CS3 H'0C000000 to H'0FFFFFFF */
    RAM012L   (rwx) : ORIGIN = 0x20000000, LENGTH =  0x00300000 /* internal 3MB ram */
    ROM   (rw)    : ORIGIN = 0x18000000, LENGTH = 0x02000000  /* SPI ROM attached to H'18000000 to H'19FFFFFF */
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
} INSERT AFTER .text;