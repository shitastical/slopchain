/* Entry for the GoldHEN 9090 loader: it jumps to e_entry with no usable stack,
 * so the first thing that runs is this trampoline. The stack lives inside the
 * single PT_LOAD, file-backed, immediately after the globals. */
    .section .text.start,"ax",@progbits
    .globl _start
    .type _start,@function
_start:
    lea g_stack_top(%rip), %rsp
    andq $-16, %rsp
    call main
1:
    jmp 1b
    .size _start, .-_start

    .section .stack,"aw",@progbits
    .balign 16
    .space 0x100000
    .globl g_stack_top
g_stack_top:
    .byte 0
