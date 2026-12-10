/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_126794, "ax"
    .globl f_monitor_sce_vsh_shell
f_monitor_sce_vsh_shell:
    .globl a_126794
a_126794:
    endbr64
a_126798:
    push rbp
a_126799:
    push rbx
a_12679a:
    sub rsp, 0x18
a_12679e:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1267a5:
    lea rdx, [rip + d_1883ef]
a_1267ac:
    lea rsi, [rip + d_185585]
a_1267b3:
    call a_11e562
a_1267b8:
    test rax, rax
a_1267bb:
    .byte 0x75
    .byte (a_1267c1 - . - 1) & 0xff
a_1267bd:
    xor eax, eax
a_1267bf:
    .byte 0xeb
    .byte (a_126836 - . - 1) & 0xff
a_1267c1:
    xor edx, edx
a_1267c3:
    mov rdi, rax
a_1267c6:
    mov rbp, rax
a_1267c9:
    lea rsi, [rip + d_188a58]
a_1267d0:
    call qword ptr [rip + d_18a430]
a_1267d6:
    test rax, rax
a_1267d9:
    mov rdi, rax
a_1267dc:
    .byte 0x74
    .byte (a_1267bd - . - 1) & 0xff
a_1267de:
    xor ecx, ecx
a_1267e0:
    xor edx, edx
a_1267e2:
    xor esi, esi
a_1267e4:
    mov rbx, qword ptr [rip + d_18a478]
a_1267eb:
    call qword ptr [rip + d_18a480]
a_1267f1:
    mov rdi, rax
a_1267f4:
    call rbx
a_1267f6:
    mov eax, dword ptr [rax]
a_1267f8:
    test eax, eax
a_1267fa:
    mov dword ptr [rsp + 4], eax
a_1267fe:
    .byte 0x7e
    .byte (a_1267bd - . - 1) & 0xff
a_126800:
    mov rdi, rbp
a_126803:
    mov edx, 1
a_126808:
    lea rsi, [rip + d_188a64]
a_12680f:
    call qword ptr [rip + d_18a430]
a_126815:
    test rax, rax
a_126818:
    mov rdi, rax
a_12681b:
    .byte 0x74
    .byte (a_1267bd - . - 1) & 0xff
a_12681d:
    lea rax, [rsp + 4]
a_126822:
    lea rdx, [rsp + 8]
a_126827:
    mov qword ptr [rsp + 8], rax
a_12682c:
    xor ecx, ecx
a_12682e:
    xor esi, esi
a_126830:
    call qword ptr [rip + d_18a480]
a_126836:
    add rsp, 0x18
a_12683a:
    pop rbx
a_12683b:
    pop rbp
a_12683c:
    ret
