/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1381ec, "ax"
    .globl f_shellui_sub_1381ec
f_shellui_sub_1381ec:
    .globl a_1381ec
a_1381ec:
    endbr64
a_1381f0:
    test rdi, rdi
a_1381f3:
    .byte 0x74
    .byte (a_138250 - . - 1) & 0xff
a_1381f5:
    push r12
a_1381f7:
    push rbp
a_1381f8:
    mov r12, rsi
a_1381fb:
    push r8
a_1381fd:
    mov rsi, rdx
a_138200:
    mov rbp, rcx
a_138203:
    call qword ptr [rip + d_18a4a0]
a_138209:
    test rax, rax
a_13820c:
    mov rdi, rax
a_13820f:
    .byte 0x74
    .byte (a_13824b - . - 1) & 0xff
a_138211:
    call qword ptr [rip + d_18a488]
a_138217:
    test rax, rax
a_13821a:
    mov rsi, rax
a_13821d:
    .byte 0x74
    .byte (a_13824b - . - 1) & 0xff
a_13821f:
    mov rdi, qword ptr [rip + d_18a9d0]
a_138226:
    call qword ptr [rip + d_18a4c8]
a_13822c:
    test rax, rax
a_13822f:
    .byte 0x74
    .byte (a_13824b - . - 1) & 0xff
a_138231:
    test r12, r12
a_138234:
    .byte 0x74
    .byte (a_138242 - . - 1) & 0xff
a_138236:
    pop rcx
a_138237:
    mov rsi, rbp
a_13823a:
    mov rdi, r12
a_13823d:
    pop rbp
a_13823e:
    pop r12
a_138240:
    jmp rax
a_138242:
    pop rdx
a_138243:
    mov rdi, rbp
a_138246:
    pop rbp
a_138247:
    pop r12
a_138249:
    jmp rax
a_13824b:
    pop rax
a_13824c:
    pop rbp
a_13824d:
    pop r12
a_13824f:
    ret
a_138250:
    ret
