SECTIONS { . = 0x101d4e; .f : { *(.text.f) } /DISCARD/ : { *(.text) *(.data) *(.bss) *(.comment) *(.note*) *(.eh_frame) } }
