SECTIONS { . = 0x12a2e6; .f : { *(.text.f) } /DISCARD/ : { *(.text) *(.data) *(.bss) *(.comment) *(.note*) *(.eh_frame) } }
