/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11d3b0, "ax"
    .globl f_sub_11d3b0
f_sub_11d3b0:
    .globl a_11d3b0
a_11d3b0:
    endbr64
a_11d3b4:
    push rbx
a_11d3b5:
    vmovss xmm2, xmm0, xmm0
a_11d3b9:
    sub rsp, 0x10
a_11d3bd:
    mov eax, dword ptr [rdi + 0x24]
a_11d3c0:
    vmovss dword ptr [rsp + 8], xmm1
a_11d3c6:
    mov rbx, rdi
a_11d3c9:
    vmovss dword ptr [rdi + 0x18], xmm0
a_11d3ce:
    vmovss dword ptr [rdi + 0x1c], xmm1
a_11d3d3:
    cmp eax, 2
a_11d3d6:
    .byte 0x75
    .byte (a_11d3e5 - . - 1) & 0xff
a_11d3d8:
    vmovss dword ptr [rsp + 0xc], xmm0
a_11d3de:
    call a_11d374
a_11d3e3:
    .byte 0xeb
    .byte (a_11d3fc - . - 1) & 0xff
a_11d3e5:
    dec eax
a_11d3e7:
    .byte 0x75
    .byte (a_11d406 - . - 1) & 0xff
a_11d3e9:
    vmovss dword ptr [rsp + 0xc], xmm0
a_11d3ef:
    call a_11d374
a_11d3f4:
    vmulss xmm0, xmm0, dword ptr [rip + d_1866c8]
a_11d3fc:
    vmovss xmm2, dword ptr [rsp + 0xc]
a_11d402:
    vsubss xmm2, xmm2, xmm0
a_11d406:
    mov rdi, qword ptr [rbx]
a_11d409:
    vmovss xmm0, xmm2, xmm2
a_11d40d:
    lea rsi, [rip + d_18591e]
a_11d414:
    call a_1385c9
a_11d419:
    vmovss xmm0, dword ptr [rsp + 8]
a_11d41f:
    lea rsi, [rip + d_185576]
a_11d426:
    mov rdi, qword ptr [rbx]
a_11d429:
    add rsp, 0x10
a_11d42d:
    pop rbx
a_11d42e:
    jmp a_1385c9
