/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11f0da, "ax"
    .globl f_sub_11f0da
f_sub_11f0da:
    .globl a_11f0da
a_11f0da:
    push r13
a_11f0dc:
    push r12
a_11f0de:
    push rbp
a_11f0df:
    push rbx
a_11f0e0:
    sub rsp, 0x28
a_11f0e4:
    xor ebp, ebp
a_11f0e6:
    test dl, dl
a_11f0e8:
    mov dword ptr [rsp + 0x18], 0
a_11f0f0:
    mov r12, rdi
a_11f0f3:
    mov r13d, edx
a_11f0f6:
    .byte 0x74
    .byte (a_11f10f - . - 1) & 0xff
a_11f0f8:
    lea rdi, [rsp + 0x18]
a_11f0fd:
    mov qword ptr [rsp + 8], rsi
a_11f102:
    call a_128110
a_11f107:
    mov rsi, qword ptr [rsp + 8]
a_11f10c:
    mov rbp, rax
a_11f10f:
    mov r9d, dword ptr [rsp + 0x18]
a_11f114:
    xor edx, edx
a_11f116:
    mov rdi, r12
a_11f119:
    lea rcx, [rsp + 0x1c]
a_11f11e:
    mov r8, rbp
a_11f121:
    mov dword ptr [rsp + 0x1c], 2
a_11f129:
    call a_137e46
a_11f12e:
    not eax
a_11f130:
    mov r12d, eax
a_11f133:
    shr r12d, 0x1f
a_11f137:
    test rbp, rbp
a_11f13a:
    .byte 0x74
    .byte (a_11f161 - . - 1) & 0xff
a_11f13c:
    xor ebx, ebx
a_11f13e:
    test r13b, r13b
a_11f141:
    .byte 0x74
    .byte (a_11f161 - . - 1) & 0xff
a_11f143:
    cmp dword ptr [rsp + 0x18], ebx
a_11f147:
    mov rax, qword ptr [rip + d_18a690]
a_11f14e:
    .byte 0x7e
    .byte (a_11f15c - . - 1) & 0xff
a_11f150:
    mov rdi, qword ptr [rbp + rbx*8]
a_11f155:
    inc rbx
a_11f158:
    call rax
a_11f15a:
    .byte 0xeb
    .byte (a_11f143 - . - 1) & 0xff
a_11f15c:
    mov rdi, rbp
a_11f15f:
    call rax
a_11f161:
    add rsp, 0x28
a_11f165:
    mov eax, r12d
a_11f168:
    pop rbx
a_11f169:
    pop rbp
a_11f16a:
    pop r12
a_11f16c:
    pop r13
a_11f16e:
    ret
