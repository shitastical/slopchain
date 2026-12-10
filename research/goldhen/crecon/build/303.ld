SECTIONS { . = 0x1291d2; .aux : { *(.text.aux) } . = 0x129229; .f : { *(.text.f) } /DISCARD/ : { *(.text) *(.data) *(.bss) *(.comment) *(.note*) *(.eh_frame) } }
