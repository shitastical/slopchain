SECTIONS
{
  . = 0x100000;
  .payload : { *(.payload) }
  /DISCARD/ : { *(*) }
}
