SECTIONS {
  . = 0x100000;
  .payload : { *(.k_*) }
  /DISCARD/ : { *(*) }
}
