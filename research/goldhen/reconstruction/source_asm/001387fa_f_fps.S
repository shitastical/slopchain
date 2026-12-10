/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1387fa, "ax"
    .globl f_fps
f_fps:
    .globl a_1387fa
a_1387fa:
    endbr64
a_1387fe:
    cmp byte ptr [rip + d_18a2ed], 0
a_138805:
    .byte 0x0f, 0x84
    .long a_1388a6 - . - 4
a_13880b:
    push r12
a_13880d:
    sub rsp, 0x10
a_138811:
    mov al, byte ptr [rip + d_18aa65]
a_138817:
    test al, al
a_138819:
    .byte 0x74
    .byte (a_138838 - . - 1) & 0xff
a_13881b:
    mov al, byte ptr [rip + d_18aa66]
a_138821:
    test al, al
a_138823:
    .byte 0x74
    .byte (a_138838 - . - 1) & 0xff
a_138825:
    vmovsd xmm1, qword ptr [rip + d_189730]
a_13882d:
    vxorpd xmm0, xmm0, xmm0
a_138831:
    vcomisd xmm1, xmm0
a_138835:
    setae al
a_138838:
    mov byte ptr [rip + d_18a2ec], al
a_13883e:
    mov rax, qword ptr [rip + d_18a2d8]
a_138845:
    lea rsi, [rip + d_18669f]
a_13884c:
    mov rdi, qword ptr [rax]
a_13884f:
    call a_1382a9
a_138854:
    lea rdi, [rip + d_1855c8]
a_13885b:
    mov al, 1
a_13885d:
    vmovss dword ptr [rsp + 0xc], xmm0
a_138863:
    vmovsd xmm0, qword ptr [rip + d_189730]
a_13886b:
    movzx r12d, byte ptr [rip + d_18a2ec]
a_138873:
    call a_11e5a2
a_138878:
    vmovss xmm1, dword ptr [rsp + 0xc]
a_13887e:
    mov edx, r12d
a_138881:
    mov rsi, rax
a_138884:
    lea rdi, [rip + d_185518]
a_13888b:
    vsubss xmm0, xmm1, dword ptr [rip + d_1856fc]
a_138893:
    vmovss xmm1, dword ptr [rip + d_185700]
a_13889b:
    add rsp, 0x10
a_13889f:
    pop r12
a_1388a1:
    jmp a_119392
a_1388a6:
    ret
