/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10aa15, "ax"
    .globl f_sub_10aa15
f_sub_10aa15:
    .globl a_10aa15
a_10aa15:
    endbr64
a_10aa19:
    push r12
a_10aa1b:
    push rbx
a_10aa1c:
    sub rsp, 0x1d8
a_10aa23:
    movabs rax, 0x4e987e004e87b8
a_10aa2d:
    mov qword ptr [rsp + 0xe8], rax
a_10aa35:
    movabs rax, 0x64ec200069db00
a_10aa3f:
    mov qword ptr [rsp + 0xf0], rax
a_10aa47:
    movabs rax, 0x1b77680064ec50
a_10aa51:
    mov qword ptr [rsp + 0xf8], rax
a_10aa59:
    mov eax, 0x90c3c031
a_10aa5e:
    mov qword ptr [rsp + 0x110], rax
a_10aa66:
    movabs rax, 0x1b7703001b76f3
a_10aa70:
    mov qword ptr [rsp + 0x118], rax
a_10aa78:
    movabs rax, 0x2fc15c001b7723
a_10aa82:
    mov qword ptr [rsp + 0x120], rax
a_10aa8a:
    movabs rax, 0x3b2dd0003b2db0
a_10aa94:
    mov qword ptr [rsp + 0x128], rax
a_10aa9c:
    movabs rax, 0x2bd737001fc4b1
a_10aaa6:
    mov qword ptr [rsp + 0x130], rax
a_10aaae:
    movabs rax, 0x2bd642002bd743
a_10aab8:
    mov qword ptr [rsp + 0x138], rax
a_10aac0:
    movabs rax, 0x2bdbe3002bd64e
a_10aaca:
    mov qword ptr [rsp + 0x140], rax
a_10aad2:
    movabs rax, 0x6421ce0064207c
a_10aadc:
    mov qword ptr [rsp + 0x10], rax
a_10aae1:
    movabs rax, 0x64364900642966
a_10aaeb:
    mov qword ptr [rsp + 0x18], rax
a_10aaf0:
    movabs rax, 0x640cb80064007d
a_10aafa:
    mov qword ptr [rsp + 0x20], rax
a_10aaff:
    movabs rax, 0x62c27d00624875
a_10ab09:
    mov qword ptr [rsp + 0x28], rax
a_10ab0e:
    movabs rax, 0x64d39e0064c5d0
a_10ab18:
    mov qword ptr [rsp + 0x30], rax
a_10ab1d:
    movabs rax, 0x6a312a006a2ef9
a_10ab27:
    mov qword ptr [rsp + 0x38], rax
a_10ab2c:
    movabs rax, 0x76ba3000477cc4
a_10ab36:
    mov qword ptr [rsp + 0x158], rax
a_10ab3e:
    movabs rax, 0x30f66003b2d40
a_10ab48:
    mov qword ptr [rsp + 0x160], rax
a_10ab50:
    movabs rax, 0x474c2e00474c25
a_10ab5a:
    mov qword ptr [rsp + 0x168], rax
a_10ab62:
    movabs rax, 0x63837500474c37
a_10ab6c:
    mov r12, rdi
a_10ab6f:
    mov qword ptr [rsp + 0x170], rax
a_10ab77:
    lea rdi, [rsp + 0x58]
a_10ab7c:
    movabs rax, 0x6280400063838b
a_10ab86:
    mov edx, 5
a_10ab8b:
    lea rsi, [rip + d_19aa1e]
a_10ab92:
    mov qword ptr [rsp + 0x178], rax
a_10ab9a:
    lea rbx, [rsp + 8]
a_10ab9f:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_10abab:
    mov dword ptr [rsp + 0x108], 0x3bd8d0
a_10abb6:
    mov dword ptr [rsp + 0x148], 0x2bdbef
a_10abc1:
    mov qword ptr [rsp + 0x188], 0xf1b50
a_10abcd:
    mov qword ptr [rsp + 0x150], 0x48d070
a_10abd9:
    mov dword ptr [rsp + 0x180], 0x627f20
a_10abe4:
    mov dword ptr [rsp + 0x6c], 0x82a0
a_10abec:
    mov qword ptr [rsp + 0x48], 0x18b3b0
a_10abf5:
    mov qword ptr [rsp + 0x50], 0xec8902
a_10abfe:
    mov byte ptr [rsp + 0x68], 5
a_10ac03:
    call a_105fe7
a_10ac08:
    movabs rax, 0xed210000ed1f5
a_10ac12:
    lea rdi, [rsp + 0xa0]
a_10ac1a:
    mov qword ptr [rsp + 0x70], rax
a_10ac1f:
    movabs rax, 0x8746740016f5a4
a_10ac29:
    mov qword ptr [rsp + 0x78], rax
a_10ac2e:
    movabs rax, 0xa28244008c4992
a_10ac38:
    mov qword ptr [rsp + 0x80], rax
a_10ac40:
    movabs rax, 0x24e11c0016f5d2
a_10ac4a:
    mov qword ptr [rsp + 0x88], rax
a_10ac52:
    movabs rax, 0xa28272008746a2
a_10ac5c:
    mov qword ptr [rsp + 0x90], rax
a_10ac64:
    lea rsi, [rip + d_19aa24]
a_10ac6b:
    movabs rax, 0x3de07f00323380
a_10ac75:
    mov edx, 8
a_10ac7a:
    mov qword ptr [rsp + 0x98], rax
a_10ac82:
    mov byte ptr [rsp + 0xb0], 8
a_10ac8a:
    call a_105fe7
a_10ac8f:
    movabs rax, 0x61465d00a11791
a_10ac99:
    mov dword ptr [rsp + 0xb4], 0xfd0e59
a_10aca4:
    mov qword ptr [rsp + 0xb8], rax
a_10acac:
    movabs rax, 0xd22160074d0c9
a_10acb6:
    mov qword ptr [rsp + 0xc0], rax
a_10acbe:
    movabs rax, 0x3ca34000daf5e0
a_10acc8:
    mov qword ptr [rsp + 0xc8], rax
a_10acd0:
    movabs rax, 0x8243e0003cd5f0
a_10acda:
    mov qword ptr [rsp + 0xd0], rax
a_10ace2:
    movabs rax, 0x3ca3a7001389a0
a_10acec:
    mov qword ptr [rsp + 0xe0], rax
a_10acf4:
    movabs rax, 0x8e4300008e430
a_10acfe:
    mov qword ptr [rsp + 0x190], rax
a_10ad06:
    movabs rax, 0x134a00008e830
a_10ad10:
    mov qword ptr [rsp + 0x198], rax
a_10ad18:
    movabs rax, 0x140100000fec0
a_10ad22:
    mov qword ptr [rsp + 0x1a0], rax
a_10ad2a:
    movabs rax, 0x15f40000134c0
a_10ad34:
    mov qword ptr [rsp + 0x1a8], rax
a_10ad3c:
    movabs rax, 0x138e000014030
a_10ad46:
    mov qword ptr [rsp + 0x1b0], rax
a_10ad4e:
    movabs rax, 0x1445000029f30
a_10ad58:
    mov qword ptr [rsp + 0x1b8], rax
a_10ad60:
    movabs rax, 0x2797000013980
a_10ad6a:
    mov qword ptr [rsp + 0x1c0], rax
a_10ad72:
    mov rdi, r12
a_10ad75:
    mov qword ptr [rsp + 0xd8], 0x6efd00
a_10ad81:
    mov rsi, rbx
a_10ad84:
    mov dword ptr [rsp + 0x1c8], 0x144f0
a_10ad8f:
    mov ecx, 0x72
a_10ad94:
    mov rax, r12
a_10ad97:
    .byte 0xf3, 0xa5
a_10ad99:
    add rsp, 0x1d8
a_10ada0:
    pop rbx
a_10ada1:
    pop r12
a_10ada3:
    ret
