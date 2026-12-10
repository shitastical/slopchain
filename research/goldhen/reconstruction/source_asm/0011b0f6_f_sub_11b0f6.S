/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b0f6, "ax"
    .globl f_sub_11b0f6
f_sub_11b0f6:
a_11b0f6:
    endbr64
a_11b0fa:
    push rbp
a_11b0fb:
    call a_11bfa7
a_11b100:
    mov qword ptr [rip + d_18a370], rax
a_11b107:
    call a_11afdc
a_11b10c:
    call a_12779d
a_11b111:
    mov dword ptr [rip + d_18a364], 0
a_11b11b:
    shr eax, 0x10
a_11b11e:
    and eax, 0xfffffffd
a_11b121:
    cmp eax, 0x505
a_11b126:
    setne al
a_11b129:
    cmp qword ptr [rip + d_18a390], 0
a_11b131:
    movzx eax, al
a_11b134:
    lea eax, [rax*8 + 0x58]
a_11b13b:
    mov dword ptr [rip + d_18a360], eax
a_11b141:
    .byte 0x74
    .byte (a_11b17b - . - 1) & 0xff
a_11b143:
    mov edi, 0x40
a_11b148:
    call a_11c085
a_11b14d:
    mov esi, 1
a_11b152:
    mov rbp, rax
a_11b155:
    mov rdi, rax
a_11b158:
    call a_118ef4
a_11b15d:
    mov qword ptr [rip + d_18a368], rbp
a_11b164:
    mov rdi, rbp
a_11b167:
    mov rsi, qword ptr [rip + d_18a390]
a_11b16e:
    lea rdx, [rip - 0x111]
a_11b175:
    pop rbp
a_11b176:
    jmp a_118dd0
a_11b17b:
    pop rbp
a_11b17c:
    ret
