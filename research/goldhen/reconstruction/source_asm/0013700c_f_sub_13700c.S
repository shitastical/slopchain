/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_13700c, "ax"
    .globl f_sub_13700c
f_sub_13700c:
    .globl a_13700c
a_13700c:
    endbr64
a_137010:
    or eax, 0xffffffff
a_137013:
    test rdi, rdi
a_137016:
    .byte 0x0f, 0x84
    .long a_1370ad - . - 4
a_13701c:
    test rsi, rsi
a_13701f:
    mov r10, rsi
a_137022:
    .byte 0x0f, 0x84
    .long a_1370ab - . - 4
a_137028:
    test rdx, rdx
a_13702b:
    push r12
a_13702d:
    push rbx
a_13702e:
    mov r12, rdx
a_137031:
    push rcx
a_137032:
    .byte 0x74
    .byte (a_137084 - . - 1) & 0xff
a_137034:
    add qword ptr [rdi + 0x88], rdx
a_13703b:
    mov rbx, rdi
a_13703e:
    mov edi, dword ptr [rdi + 0x98]
a_137044:
    call a_12d66b
a_137049:
    test byte ptr [rbx + 0x70], 0xf
a_13704d:
    mov dword ptr [rbx + 0x98], eax
a_137053:
    .byte 0x75
    .byte (a_137088 - . - 1) & 0xff
a_137055:
    mov rsi, qword ptr [rbx + 0xa0]
a_13705c:
    mov rcx, r12
a_13705f:
    mov rdi, qword ptr [rbx + 0x60]
a_137063:
    mov rdx, r10
a_137066:
    call qword ptr [rbx + 0x50]
a_137069:
    mov r8, rax
a_13706c:
    mov eax, 0xfffffff8
a_137071:
    cmp r12, r8
a_137074:
    .byte 0x75
    .byte (a_1370a6 - . - 1) & 0xff
a_137076:
    add qword ptr [rbx + 0xa0], r12
a_13707d:
    add qword ptr [rbx + 0x90], r12
a_137084:
    xor eax, eax
a_137086:
    .byte 0xeb
    .byte (a_1370a6 - . - 1) & 0xff
a_137088:
    xor ecx, ecx
a_13708a:
    lea rdi, [rbx + 0xf0]
a_137091:
    mov rdx, r12
a_137094:
    mov rsi, r10
a_137097:
    call a_12e454
a_13709c:
    cmp eax, 1
a_13709f:
    .byte 0x76
    .byte (a_137084 - . - 1) & 0xff
a_1370a1:
    mov eax, 0xfffffff4
a_1370a6:
    pop rdx
a_1370a7:
    pop rbx
a_1370a8:
    pop r12
a_1370aa:
    ret
a_1370ab:
    xor eax, eax
a_1370ad:
    ret
