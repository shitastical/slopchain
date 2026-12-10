SECTIONS { . = 0x129a61; .aux : { *(.text.aux) } . = 0x129a78; .f : { *(.text.f) } /DISCARD/ : { *(.text) *(.data) *(.bss) *(.comment) *(.note*) *(.eh_frame) } }
