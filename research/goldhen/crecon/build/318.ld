SECTIONS { . = 0x129a94; .aux : { *(.text.aux) } . = 0x129aab; .f : { *(.text.f) } /DISCARD/ : { *(.text) *(.data) *(.bss) *(.comment) *(.note*) *(.eh_frame) } }
