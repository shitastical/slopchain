/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_120ffe, "ax"
    .globl f_sub_120ffe
f_sub_120ffe:
    .globl a_120ffe
a_120ffe:
    push r13
a_121000:
    push r12
a_121002:
    push rbp
a_121003:
    push rbx
a_121004:
    sub rsp, 0x28
a_121008:
    xor ebp, ebp
a_12100a:
    test dl, dl
a_12100c:
    mov dword ptr [rsp + 0x18], 0
a_121014:
    mov r12, rdi
a_121017:
    mov r13d, edx
a_12101a:
    .byte 0x74
    .byte (a_121033 - . - 1) & 0xff
a_12101c:
    lea rdi, [rsp + 0x18]
a_121021:
    mov qword ptr [rsp + 8], rsi
a_121026:
    call a_128110
a_12102b:
    mov rsi, qword ptr [rsp + 8]
a_121030:
    mov rbp, rax
a_121033:
    mov r9d, dword ptr [rsp + 0x18]
a_121038:
    xor edx, edx
a_12103a:
    mov rdi, r12
a_12103d:
    lea rcx, [rsp + 0x1c]
a_121042:
    mov r8, rbp
a_121045:
    mov dword ptr [rsp + 0x1c], 2
a_12104d:
    call a_137cba
a_121052:
    not eax
a_121054:
    mov r12d, eax
a_121057:
    shr r12d, 0x1f
a_12105b:
    test rbp, rbp
a_12105e:
    .byte 0x74
    .byte (a_121085 - . - 1) & 0xff
a_121060:
    xor ebx, ebx
a_121062:
    test r13b, r13b
a_121065:
    .byte 0x74
    .byte (a_121085 - . - 1) & 0xff
a_121067:
    cmp dword ptr [rsp + 0x18], ebx
a_12106b:
    mov rax, qword ptr [rip + d_18a690]
a_121072:
    .byte 0x7e
    .byte (a_121080 - . - 1) & 0xff
a_121074:
    mov rdi, qword ptr [rbp + rbx*8]
a_121079:
    inc rbx
a_12107c:
    call rax
a_12107e:
    .byte 0xeb
    .byte (a_121067 - . - 1) & 0xff
a_121080:
    mov rdi, rbp
a_121083:
    call rax
a_121085:
    add rsp, 0x28
a_121089:
    mov eax, r12d
a_12108c:
    pop rbx
a_12108d:
    pop rbp
a_12108e:
    pop r12
a_121090:
    pop r13
a_121092:
    ret
