SECTIONS { . = 0x105ed7; .aux : { *(.text.aux) } . = 0x105f0c; .f : { *(.text.f) } /DISCARD/ : { *(.text) *(.data) *(.bss) *(.comment) *(.note*) *(.eh_frame) } }
