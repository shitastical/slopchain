/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_136940, "ax"
    .globl f_sub_136940
f_sub_136940:
    .globl a_136940
a_136940:
    endbr64
a_136944:
    or eax, 0xffffffff
a_136947:
    test rdi, rdi
a_13694a:
    .byte 0x0f, 0x84
    .long a_136a76 - . - 4
a_136950:
    push r13
a_136952:
    push r12
a_136954:
    push rbp
a_136955:
    push rbx
a_136956:
    sub rsp, 0x468
a_13695d:
    cmp dword ptr [rdi + 0x14], 1
a_136961:
    mov rbx, rdi
a_136964:
    mov eax, 0xfffffffc
a_136969:
    .byte 0x0f, 0x85
    .long a_136a68 - . - 4
a_13696f:
    mov edx, dword ptr [rdi + 0x10]
a_136972:
    mov r12, rsi
a_136975:
    mov eax, 0xfffffff6
a_13697a:
    cmp rdx, rsi
a_13697d:
    .byte 0x0f, 0x86
    .long a_136a68 - . - 4
a_136983:
    mov rcx, qword ptr [rdi + 0x68]
a_136987:
    mov rax, qword ptr [rcx + 0x20]
a_13698b:
    mov edx, dword ptr [rax + rsi*4]
a_13698e:
    mov eax, 0xfffffff5
a_136993:
    add rdx, qword ptr [rcx]
a_136996:
    .byte 0x0f, 0x84
    .long a_136a68 - . - 4
a_13699c:
    mov rdi, qword ptr [rdi + 0x80]
a_1369a3:
    lea rbp, [rdx + 0x2e]
a_1369a7:
    mov r13w, word ptr [rdx + 0x1c]
a_1369ac:
    test rdi, rdi
a_1369af:
    .byte 0x74
    .byte (a_1369c2 - . - 1) & 0xff
a_1369b1:
    call qword ptr [rip + d_18a690]
a_1369b7:
    mov qword ptr [rbx + 0x80], 0
a_1369c2:
    movzx esi, r13w
a_1369c6:
    mov rdi, rbp
a_1369c9:
    call a_12bf13
a_1369ce:
    mov rdx, rax
a_1369d1:
    mov qword ptr [rbx + 0x80], rax
a_1369d8:
    test rdx, rdx
a_1369db:
    mov eax, 0xfffffffe
a_1369e0:
    .byte 0x0f, 0x84
    .long a_136a68 - . - 4
a_1369e6:
    lea rdx, [rsp + 8]
a_1369eb:
    mov esi, r12d
a_1369ee:
    mov rdi, rbx
a_1369f1:
    call a_134588
a_1369f6:
    mov r8d, eax
a_1369f9:
    mov eax, 0xfffffffd
a_1369fe:
    test r8d, r8d
a_136a01:
    .byte 0x74
    .byte (a_136a68 - . - 1) & 0xff
a_136a03:
    mov rax, qword ptr [rsp + 0x28]
a_136a08:
    mov qword ptr [rbx + 0x78], r12
a_136a0c:
    mov qword ptr [rbx + 0x90], rax
a_136a13:
    mov rax, qword ptr [rsp + 0x30]
a_136a18:
    mov qword ptr [rbx + 0x88], rax
a_136a1f:
    mov eax, dword ptr [rsp + 0x20]
a_136a23:
    mov dword ptr [rbx + 0x98], eax
a_136a29:
    mov rax, qword ptr [rsp + 0x10]
a_136a2e:
    mov qword ptr [rbx + 0xa0], rax
a_136a35:
    mov rax, qword ptr [rsp + 0x40]
a_136a3a:
    mov qword ptr [rbx + 0xc8], rax
a_136a41:
    mov ax, word ptr [rsp + 0x1e]
a_136a46:
    mov word ptr [rbx + 0xd0], ax
a_136a4d:
    mov eax, dword ptr [rsp + 0x3c]
a_136a51:
    mov dword ptr [rbx + 0x4e068], eax
a_136a57:
    mov rax, qword ptr [rsp + 0x458]
a_136a5f:
    mov qword ptr [rbx + 0x4e070], rax
a_136a66:
    xor eax, eax
a_136a68:
    add rsp, 0x468
a_136a6f:
    pop rbx
a_136a70:
    pop rbp
a_136a71:
    pop r12
a_136a73:
    pop r13
a_136a75:
    ret
a_136a76:
    ret
