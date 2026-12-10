/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_110d1e, "ax"
    .globl f_sub_110d1e
f_sub_110d1e:
    .globl a_110d1e
a_110d1e:
    endbr64
a_110d22:
    push r12
a_110d24:
    push rbx
a_110d25:
    sub rsp, 0x1d8
a_110d2c:
    movabs rax, 0x4eb36c004ea0f8
a_110d36:
    mov qword ptr [rsp + 0xe8], rax
a_110d3e:
    movabs rax, 0x64dc6000683f40
a_110d48:
    mov qword ptr [rsp + 0xf0], rax
a_110d50:
    movabs rax, 0x17c2f0064dc90
a_110d5a:
    mov qword ptr [rsp + 0xf8], rax
a_110d62:
    mov eax, 0x90c3c031
a_110d67:
    mov qword ptr [rsp + 0x110], rax
a_110d6f:
    movabs rax, 0x179c3000179b3
a_110d79:
    mov qword ptr [rsp + 0x118], rax
a_110d81:
    movabs rax, 0x14d6db000179e3
a_110d8b:
    mov qword ptr [rsp + 0x120], rax
a_110d93:
    movabs rax, 0x29367000293650
a_110d9d:
    mov qword ptr [rsp + 0x128], rax
a_110da5:
    movabs rax, 0x3a433700084411
a_110daf:
    mov qword ptr [rsp + 0x130], rax
a_110db7:
    movabs rax, 0x3a4242003a4343
a_110dc1:
    mov qword ptr [rsp + 0x138], rax
a_110dc9:
    movabs rax, 0x3a47e3003a424e
a_110dd3:
    mov qword ptr [rsp + 0x140], rax
a_110ddb:
    movabs rax, 0x64258e0064243c
a_110de5:
    mov qword ptr [rsp + 0x10], rax
a_110dea:
    movabs rax, 0x643a0900642d26
a_110df4:
    mov qword ptr [rsp + 0x18], rax
a_110df9:
    movabs rax, 0x641338006406fd
a_110e03:
    mov qword ptr [rsp + 0x20], rax
a_110e08:
    movabs rax, 0x621ebd0062ef35
a_110e12:
    mov qword ptr [rsp + 0x28], rax
a_110e17:
    movabs rax, 0x64d0be0064c2f0
a_110e21:
    mov qword ptr [rsp + 0x30], rax
a_110e26:
    movabs rax, 0x6a095a006a0729
a_110e30:
    mov qword ptr [rsp + 0x38], rax
a_110e35:
    movabs rax, 0x76ceb000215154
a_110e3f:
    mov qword ptr [rsp + 0x158], rax
a_110e47:
    movabs rax, 0x164e36002935e0
a_110e51:
    mov qword ptr [rsp + 0x160], rax
a_110e59:
    movabs rax, 0x21205a00212051
a_110e63:
    mov qword ptr [rsp + 0x168], rax
a_110e6b:
    movabs rax, 0x6380f500212063
a_110e75:
    mov r12, rdi
a_110e78:
    mov qword ptr [rsp + 0x170], rax
a_110e80:
    lea rdi, [rsp + 0x58]
a_110e85:
    movabs rax, 0x624b300063810b
a_110e8f:
    mov edx, 5
a_110e94:
    lea rsi, [rip + d_19ab0e]
a_110e9b:
    mov qword ptr [rsp + 0x178], rax
a_110ea3:
    lea rbx, [rsp + 8]
a_110ea8:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_110eb4:
    mov dword ptr [rsp + 0x108], 0x3ad040
a_110ebf:
    mov dword ptr [rsp + 0x148], 0x3a47ef
a_110eca:
    mov qword ptr [rsp + 0x188], 0xb3970
a_110ed6:
    mov qword ptr [rsp + 0x150], 0x48d550
a_110ee2:
    mov dword ptr [rsp + 0x180], 0x624a10
a_110eed:
    mov dword ptr [rsp + 0x6c], 0x8380
a_110ef5:
    mov qword ptr [rsp + 0x48], 0x1888c0
a_110efe:
    mov qword ptr [rsp + 0x50], 0xeda401
a_110f07:
    mov byte ptr [rsp + 0x68], 5
a_110f0c:
    call a_105fe7
a_110f11:
    movabs rax, 0xfc5e6000fc5cb
a_110f1b:
    lea rdi, [rsp + 0xa0]
a_110f23:
    mov qword ptr [rsp + 0x70], rax
a_110f28:
    movabs rax, 0x84f5c00016c3d0
a_110f32:
    mov qword ptr [rsp + 0x78], rax
a_110f37:
    movabs rax, 0xa15ca00089e982
a_110f41:
    mov qword ptr [rsp + 0x80], rax
a_110f49:
    movabs rax, 0x2471080016c3fa
a_110f53:
    mov qword ptr [rsp + 0x88], rax
a_110f5b:
    movabs rax, 0xa15cca0084f5ea
a_110f65:
    mov qword ptr [rsp + 0x90], rax
a_110f6d:
    lea rsi, [rip + d_19ab14]
a_110f74:
    movabs rax, 0x3d3adf00320713
a_110f7e:
    mov edx, 8
a_110f83:
    mov qword ptr [rsp + 0x98], rax
a_110f8b:
    mov byte ptr [rsp + 0xb0], 8
a_110f93:
    call a_105fe7
a_110f98:
    movabs rax, 0x607cad009febb1
a_110fa2:
    mov dword ptr [rsp + 0xb4], 0xfbc371
a_110fad:
    mov qword ptr [rsp + 0xb8], rax
a_110fb5:
    movabs rax, 0xcfca60072fa49
a_110fbf:
    mov qword ptr [rsp + 0xc0], rax
a_110fc7:
    movabs rax, 0x3c1df000d9b8b0
a_110fd1:
    mov qword ptr [rsp + 0xc8], rax
a_110fd9:
    movabs rax, 0x7fdd80003c44c0
a_110fe3:
    mov qword ptr [rsp + 0xd0], rax
a_110feb:
    movabs rax, 0x136e60006dc0b0
a_110ff5:
    mov qword ptr [rsp + 0xd8], rax
a_110ffd:
    movabs rax, 0x3c1e5700136f50
a_111007:
    mov qword ptr [rsp + 0xe0], rax
a_11100f:
    movabs rax, 0x8943000089430
a_111019:
    mov qword ptr [rsp + 0x190], rax
a_111021:
    movabs rax, 0x136600008d830
a_11102b:
    mov qword ptr [rsp + 0x198], rax
a_111033:
    movabs rax, 0x1419000018d50
a_11103d:
    mov qword ptr [rsp + 0x1a0], rax
a_111045:
    movabs rax, 0x86c000013680
a_11104f:
    mov qword ptr [rsp + 0x1a8], rax
a_111057:
    movabs rax, 0x13aa0000141b0
a_111061:
    mov qword ptr [rsp + 0x1b0], rax
a_111069:
    movabs rax, 0x145d0000286b0
a_111073:
    mov qword ptr [rsp + 0x1b8], rax
a_11107b:
    movabs rax, 0x26a1000013b40
a_111085:
    mov qword ptr [rsp + 0x1c0], rax
a_11108d:
    mov rdi, r12
a_111090:
    mov dword ptr [rsp + 0x1c8], 0x14670
a_11109b:
    mov rsi, rbx
a_11109e:
    mov ecx, 0x72
a_1110a3:
    mov rax, r12
a_1110a6:
    .byte 0xf3, 0xa5
a_1110a8:
    add rsp, 0x1d8
a_1110af:
    pop rbx
a_1110b0:
    pop r12
a_1110b2:
    ret
