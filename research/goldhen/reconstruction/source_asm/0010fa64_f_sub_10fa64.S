/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10fa64, "ax"
    .globl f_sub_10fa64
f_sub_10fa64:
    .globl a_10fa64
a_10fa64:
    endbr64
a_10fa68:
    push r12
a_10fa6a:
    push rbx
a_10fa6b:
    sub rsp, 0x1d8
a_10fa72:
    movabs rax, 0x4e584c004e45d8
a_10fa7c:
    mov qword ptr [rsp + 0xe8], rax
a_10fa84:
    movabs rax, 0x64df0000681dd0
a_10fa8e:
    mov qword ptr [rsp + 0xf0], rax
a_10fa96:
    movabs rax, 0x31953f0064df30
a_10faa0:
    mov qword ptr [rsp + 0xf8], rax
a_10faa8:
    mov eax, 0x90c3c031
a_10faad:
    mov qword ptr [rsp + 0x110], rax
a_10fab5:
    movabs rax, 0x3192d3003192c3
a_10fabf:
    mov qword ptr [rsp + 0x118], rax
a_10fac7:
    movabs rax, 0x3ec68b003192f3
a_10fad1:
    mov qword ptr [rsp + 0x120], rax
a_10fad9:
    movabs rax, 0x1d57a0001d5780
a_10fae3:
    mov qword ptr [rsp + 0x128], rax
a_10faeb:
    movabs rax, 0x25e407000fed61
a_10faf5:
    mov qword ptr [rsp + 0x130], rax
a_10fafd:
    movabs rax, 0x25e3120025e413
a_10fb07:
    mov qword ptr [rsp + 0x138], rax
a_10fb0f:
    movabs rax, 0x25e8b30025e31e
a_10fb19:
    mov qword ptr [rsp + 0x140], rax
a_10fb21:
    movabs rax, 0x63ba0e0063b8bc
a_10fb2b:
    mov qword ptr [rsp + 0x10], rax
a_10fb30:
    movabs rax, 0x63ce890063c1a6
a_10fb3a:
    mov qword ptr [rsp + 0x18], rax
a_10fb3f:
    movabs rax, 0x6401d80063f59d
a_10fb49:
    mov qword ptr [rsp + 0x20], rax
a_10fb4e:
    movabs rax, 0x61f40d00628055
a_10fb58:
    mov qword ptr [rsp + 0x28], rax
a_10fb5d:
    movabs rax, 0x64d35e0064c590
a_10fb67:
    mov qword ptr [rsp + 0x30], rax
a_10fb6c:
    movabs rax, 0x68d73a0068d509
a_10fb76:
    mov qword ptr [rsp + 0x38], rax
a_10fb7b:
    movabs rax, 0x766df0002856f4
a_10fb85:
    mov qword ptr [rsp + 0x158], rax
a_10fb8d:
    movabs rax, 0x1b0b6001d5710
a_10fb97:
    mov qword ptr [rsp + 0x160], rax
a_10fb9f:
    movabs rax, 0x2825fa002825f1
a_10fba9:
    mov qword ptr [rsp + 0x168], rax
a_10fbb1:
    movabs rax, 0x636c5500282603
a_10fbbb:
    mov r12, rdi
a_10fbbe:
    mov qword ptr [rsp + 0x170], rax
a_10fbc6:
    lea rdi, [rsp + 0x58]
a_10fbcb:
    movabs rax, 0x62d71000636c6b
a_10fbd5:
    mov edx, 5
a_10fbda:
    lea rsi, [rip + d_19aae1]
a_10fbe1:
    mov qword ptr [rsp + 0x178], rax
a_10fbe9:
    lea rbx, [rsp + 8]
a_10fbee:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_10fbfa:
    mov dword ptr [rsp + 0x108], 0x951c0
a_10fc05:
    mov dword ptr [rsp + 0x148], 0x25e8bf
a_10fc10:
    mov qword ptr [rsp + 0x188], 0x1dc290
a_10fc1c:
    mov qword ptr [rsp + 0x150], 0x48da70
a_10fc28:
    mov dword ptr [rsp + 0x180], 0x62d5f0
a_10fc33:
    mov dword ptr [rsp + 0x6c], 0x82f0
a_10fc3b:
    mov qword ptr [rsp + 0x48], 0x187300
a_10fc44:
    mov qword ptr [rsp + 0x50], 0xedb1b1
a_10fc4d:
    mov byte ptr [rsp + 0x68], 5
a_10fc52:
    call a_105fe7
a_10fc57:
    movabs rax, 0x10c4e60010c4cb
a_10fc61:
    lea rdi, [rsp + 0xa0]
a_10fc69:
    mov qword ptr [rsp + 0x70], rax
a_10fc6e:
    movabs rax, 0x84cfd000168d20
a_10fc78:
    mov qword ptr [rsp + 0x78], rax
a_10fc7d:
    movabs rax, 0xa235e00089c132
a_10fc87:
    mov qword ptr [rsp + 0x80], rax
a_10fc8f:
    movabs rax, 0x24297800168d4a
a_10fc99:
    mov qword ptr [rsp + 0x88], rax
a_10fca1:
    movabs rax, 0xa2360a0084cffa
a_10fcab:
    mov qword ptr [rsp + 0x90], rax
a_10fcb3:
    lea rsi, [rip + d_19aae7]
a_10fcba:
    movabs rax, 0x3d1a2f0031c503
a_10fcc4:
    mov edx, 8
a_10fcc9:
    mov qword ptr [rsp + 0x98], rax
a_10fcd1:
    mov byte ptr [rsp + 0xb0], 8
a_10fcd9:
    call a_105fe7
a_10fcde:
    movabs rax, 0x60756d00a0c5c1
a_10fce8:
    mov dword ptr [rsp + 0xb4], 0xfc61f1
a_10fcf3:
    mov qword ptr [rsp + 0xb8], rax
a_10fcfb:
    movabs rax, 0xcf3f60072d5b9
a_10fd05:
    mov qword ptr [rsp + 0xc0], rax
a_10fd0d:
    movabs rax, 0x3c028000da7480
a_10fd17:
    mov qword ptr [rsp + 0xc8], rax
a_10fd1f:
    movabs rax, 0x7fa6f0003c2970
a_10fd29:
    mov qword ptr [rsp + 0xd0], rax
a_10fd31:
    movabs rax, 0x133480006d9f80
a_10fd3b:
    mov qword ptr [rsp + 0xd8], rax
a_10fd43:
    movabs rax, 0x3c02e700133570
a_10fd4d:
    mov qword ptr [rsp + 0xe0], rax
a_10fd55:
    movabs rax, 0x8d4200008d420
a_10fd5f:
    mov qword ptr [rsp + 0x190], rax
a_10fd67:
    movabs rax, 0x135d00008d830
a_10fd71:
    mov qword ptr [rsp + 0x198], rax
a_10fd79:
    movabs rax, 0x141000001f920
a_10fd83:
    mov qword ptr [rsp + 0x1a0], rax
a_10fd8b:
    movabs rax, 0x10270000135f0
a_10fd95:
    mov qword ptr [rsp + 0x1a8], rax
a_10fd9d:
    movabs rax, 0x13a1000014120
a_10fda7:
    mov qword ptr [rsp + 0x1b0], rax
a_10fdaf:
    movabs rax, 0x1454000009f60
a_10fdb9:
    mov qword ptr [rsp + 0x1b8], rax
a_10fdc1:
    movabs rax, 0xe85000013ab0
a_10fdcb:
    mov qword ptr [rsp + 0x1c0], rax
a_10fdd3:
    mov rdi, r12
a_10fdd6:
    mov dword ptr [rsp + 0x1c8], 0x145e0
a_10fde1:
    mov rsi, rbx
a_10fde4:
    mov ecx, 0x72
a_10fde9:
    mov rax, r12
a_10fdec:
    .byte 0xf3, 0xa5
a_10fdee:
    add rsp, 0x1d8
a_10fdf5:
    pop rbx
a_10fdf6:
    pop r12
a_10fdf8:
    ret
