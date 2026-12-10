SECTIONS { . = 0x18c848; .f : { *(.text.f) } /DISCARD/ : { *(.text) *(.data) *(.bss) *(.comment) *(.note*) *(.eh_frame) } }
