SECTIONS {
  .text 0x100 : {
    *(.start)
    *(.text*)
    *(.rdata*)
    *(.rodata*)
    *(.data*)
    *(.game)
  }
  /DISCARD/ : { *(*) }
}
