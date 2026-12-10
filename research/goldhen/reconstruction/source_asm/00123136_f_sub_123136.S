/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_123136, "ax"
    .globl f_sub_123136
f_sub_123136:
    .globl a_123136
a_123136:
    endbr64
a_12313a:
    push r12
a_12313c:
    push rbp
a_12313d:
    push rcx
a_12313e:
    xor r12d, r12d
a_123141:
    call qword ptr [rip + d_18a3f8]
a_123147:
    test rax, rax
a_12314a:
    .byte 0x0f, 0x84
    .long a_123219 - . - 4
a_123150:
    mov rbp, rax
a_123153:
    mov edx, 4
a_123158:
    mov rsi, rax
a_12315b:
    lea rdi, [rip + d_1881e8]
a_123162:
    call qword ptr [rip + d_18a630]
a_123168:
    test eax, eax
a_12316a:
    .byte 0x75
    .byte (a_123174 - . - 1) & 0xff
a_12316c:
    mov r12b, 1
a_12316f:
    .byte 0xe9
    .long a_123210 - . - 4
a_123174:
    mov edx, 4
a_123179:
    mov rsi, rbp
a_12317c:
    lea rdi, [rip + d_1881ed]
a_123183:
    call qword ptr [rip + d_18a630]
a_123189:
    test eax, eax
a_12318b:
    .byte 0x74
    .byte (a_12316c - . - 1) & 0xff
a_12318d:
    mov edx, 4
a_123192:
    mov rsi, rbp
a_123195:
    lea rdi, [rip + d_1881f2]
a_12319c:
    call qword ptr [rip + d_18a630]
a_1231a2:
    test eax, eax
a_1231a4:
    .byte 0x74
    .byte (a_12316c - . - 1) & 0xff
a_1231a6:
    mov edx, 4
a_1231ab:
    mov rsi, rbp
a_1231ae:
    lea rdi, [rip + d_1881f7]
a_1231b5:
    call qword ptr [rip + d_18a630]
a_1231bb:
    test eax, eax
a_1231bd:
    .byte 0x74
    .byte (a_12316c - . - 1) & 0xff
a_1231bf:
    mov edx, 4
a_1231c4:
    mov rsi, rbp
a_1231c7:
    lea rdi, [rip + d_1881fc]
a_1231ce:
    call qword ptr [rip + d_18a630]
a_1231d4:
    test eax, eax
a_1231d6:
    .byte 0x74
    .byte (a_12316c - . - 1) & 0xff
a_1231d8:
    mov edx, 4
a_1231dd:
    mov rsi, rbp
a_1231e0:
    lea rdi, [rip + d_188201]
a_1231e7:
    call qword ptr [rip + d_18a630]
a_1231ed:
    test eax, eax
a_1231ef:
    .byte 0x0f, 0x84
    .long a_12316c - . - 4
a_1231f5:
    mov edx, 4
a_1231fa:
    mov rsi, rbp
a_1231fd:
    lea rdi, [rip + d_188206]
a_123204:
    call qword ptr [rip + d_18a630]
a_12320a:
    test eax, eax
a_12320c:
    sete r12b
a_123210:
    mov rdi, rbp
a_123213:
    call qword ptr [rip + d_18a3c8]
a_123219:
    pop rdx
a_12321a:
    mov eax, r12d
a_12321d:
    pop rbp
a_12321e:
    pop r12
a_123220:
    ret
