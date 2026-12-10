/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_13303f, "ax"
    .globl f_sub_13303f
f_sub_13303f:
    .globl a_13303f
a_13303f:
    endbr64
a_133043:
    push r15
a_133045:
    push r14
a_133047:
    push r13
a_133049:
    push r12
a_13304b:
    push rbp
a_13304c:
    push rbx
a_13304d:
    sub rsp, 0x98
a_133054:
    mov rbp, rdx
a_133057:
    lea r15, [rsp + 0x10]
a_13305c:
    mov qword ptr [rsp], rsi
a_133060:
    mov qword ptr [rsp + 8], rcx
a_133065:
    xor esi, esi
a_133067:
    mov ebx, r8d
a_13306a:
    mov r14d, r9d
a_13306d:
    mov edx, 8
a_133072:
    mov r13, rdi
a_133075:
    mov rdi, r15
a_133078:
    call qword ptr [rip + d_18a650]
a_13307e:
    lea rsi, [rsp + 0x18]
a_133083:
    mov rdi, rbp
a_133086:
    call a_11c054
a_13308b:
    test eax, eax
a_13308d:
    .byte 0x74
    .byte (a_13309e - . - 1) & 0xff
a_13308f:
    test r13, r13
a_133092:
    .byte 0x74
    .byte (a_1330c5 - . - 1) & 0xff
a_133094:
    mov dword ptr [r13 + 0x1c], 0x17
a_13309c:
    .byte 0xeb
    .byte (a_1330c5 - . - 1) & 0xff
a_13309e:
    mov r12d, eax
a_1330a1:
    mov rax, qword ptr [rsp + 0x40]
a_1330a6:
    mov rdi, rbp
a_1330a9:
    lea rsi, [rip + d_188e87]
a_1330b0:
    mov qword ptr [rsp + 0x10], rax
a_1330b5:
    call qword ptr [rip + d_18a580]
a_1330bb:
    test rax, rax
a_1330be:
    mov rbp, rax
a_1330c1:
    .byte 0x75
    .byte (a_1330d9 - . - 1) & 0xff
a_1330c3:
    .byte 0xeb
    .byte (a_1330ca - . - 1) & 0xff
a_1330c5:
    xor r12d, r12d
a_1330c8:
    .byte 0xeb
    .byte (a_133144 - . - 1) & 0xff
a_1330ca:
    test r13, r13
a_1330cd:
    .byte 0x74
    .byte (a_1330c5 - . - 1) & 0xff
a_1330cf:
    mov dword ptr [r13 + 0x1c], 0x11
a_1330d7:
    .byte 0xeb
    .byte (a_133144 - . - 1) & 0xff
a_1330d9:
    mov edx, 2
a_1330de:
    xor esi, esi
a_1330e0:
    mov rdi, rax
a_1330e3:
    movzx ebx, bx
a_1330e6:
    call qword ptr [rip + d_18a528]
a_1330ec:
    mov rdi, rbp
a_1330ef:
    call qword ptr [rip + d_18a538]
a_1330f5:
    xor edx, edx
a_1330f7:
    xor esi, esi
a_1330f9:
    mov r12, rax
a_1330fc:
    mov rdi, rbp
a_1330ff:
    call qword ptr [rip + d_18a528]
a_133105:
    mov rcx, r12
a_133108:
    mov rdi, r13
a_13310b:
    push rax
a_13310c:
    push 0
a_13310e:
    push 0
a_133110:
    push 0
a_133112:
    push 0
a_133114:
    mov eax, dword ptr [rsp + 0xf8]
a_13311b:
    mov r8, r15
a_13311e:
    mov rdx, rbp
a_133121:
    push rax
a_133122:
    push r14
a_133124:
    push rbx
a_133125:
    mov r9, qword ptr [rsp + 0x48]
a_13312a:
    mov rsi, qword ptr [rsp + 0x40]
a_13312f:
    call a_132ffc
a_133134:
    add rsp, 0x40
a_133138:
    mov rdi, rbp
a_13313b:
    mov r12d, eax
a_13313e:
    call qword ptr [rip + d_18a568]
a_133144:
    add rsp, 0x98
a_13314b:
    mov eax, r12d
a_13314e:
    pop rbx
a_13314f:
    pop rbp
a_133150:
    pop r12
a_133152:
    pop r13
a_133154:
    pop r14
a_133156:
    pop r15
a_133158:
    ret
