/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_106c2b, "ax"
    .globl f_sub_106c2b
f_sub_106c2b:
    .globl a_106c2b
a_106c2b:
    endbr64
a_106c2f:
    push r12
a_106c31:
    push rbx
a_106c32:
    sub rsp, 0x1d8
a_106c39:
    movabs rax, 0x4ed9ce004ec908
a_106c43:
    mov qword ptr [rsp + 0xe8], rax
a_106c4b:
    movabs rax, 0x64a510006926e0
a_106c55:
    mov qword ptr [rsp + 0xf0], rax
a_106c5d:
    movabs rax, 0x19025f0064a540
a_106c67:
    mov qword ptr [rsp + 0xf8], rax
a_106c6f:
    mov eax, 0x90c3c031
a_106c74:
    mov qword ptr [rsp + 0x110], rax
a_106c7c:
    movabs rax, 0xa5cd00039207b
a_106c86:
    mov qword ptr [rsp + 0x124], rax
a_106c8e:
    movabs rax, 0xef2c1000a5cf0
a_106c98:
    mov qword ptr [rsp + 0x12c], rax
a_106ca0:
    movabs rax, 0x472f7300472f67
a_106caa:
    mov qword ptr [rsp + 0x134], rax
a_106cb2:
    movabs rax, 0x472e7e00472e72
a_106cbc:
    mov qword ptr [rsp + 0x13c], rax
a_106cc4:
    movabs rax, 0x47341f00473413
a_106cce:
    mov qword ptr [rsp + 0x144], rax
a_106cd6:
    movabs rax, 0x63a94e0063a7fc
a_106ce0:
    mov qword ptr [rsp + 0x10], rax
a_106ce5:
    movabs rax, 0x63bdc90063b0e6
a_106cef:
    mov qword ptr [rsp + 0x18], rax
a_106cf4:
    movabs rax, 0x6408180063fbdd
a_106cfe:
    mov qword ptr [rsp + 0x20], rax
a_106d03:
    movabs rax, 0x6223dd00624d45
a_106d0d:
    mov qword ptr [rsp + 0x28], rax
a_106d12:
    movabs rax, 0x64bade0064ad10
a_106d1c:
    mov qword ptr [rsp + 0x30], rax
a_106d21:
    movabs rax, 0x68e6fa0068e4c9
a_106d2b:
    mov qword ptr [rsp + 0x38], rax
a_106d30:
    movabs rax, 0x765620003bf3a4
a_106d3a:
    mov qword ptr [rsp + 0x158], rax
a_106d42:
    movabs rax, 0x450e56000a5c60
a_106d4c:
    mov qword ptr [rsp + 0x160], rax
a_106d54:
    movabs rax, 0x3bc2aa003bc2a1
a_106d5e:
    mov qword ptr [rsp + 0x168], rax
a_106d66:
    movabs rax, 0x636565003bc2b3
a_106d70:
    mov r12, rdi
a_106d73:
    mov qword ptr [rsp + 0x170], rax
a_106d7b:
    lea rdi, [rsp + 0x58]
a_106d80:
    movabs rax, 0x61ed200063657b
a_106d8a:
    mov edx, 5
a_106d8f:
    lea rsi, [rip + d_19a988]
a_106d96:
    mov qword ptr [rsp + 0x178], rax
a_106d9e:
    lea rbx, [rsp + 8]
a_106da3:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_106daf:
    mov dword ptr [rsp + 0x108], 0x1bea40
a_106dba:
    mov qword ptr [rsp + 0x188], 0x2af8d0
a_106dc6:
    mov qword ptr [rsp + 0x150], 0x48bf20
a_106dd2:
    mov dword ptr [rsp + 0x180], 0x61ec00
a_106ddd:
    mov dword ptr [rsp + 0x6c], 0x8260
a_106de5:
    mov qword ptr [rsp + 0x48], 0x185e90
a_106dee:
    mov qword ptr [rsp + 0x50], 0xec2282
a_106df7:
    mov byte ptr [rsp + 0x68], 5
a_106dfc:
    call a_105fe7
a_106e01:
    movabs rax, 0xecb70000ecb55
a_106e0b:
    lea rdi, [rsp + 0xa0]
a_106e13:
    mov qword ptr [rsp + 0x70], rax
a_106e18:
    movabs rax, 0x8594b40016b694
a_106e22:
    mov qword ptr [rsp + 0x78], rax
a_106e27:
    movabs rax, 0xa08094008a85f2
a_106e31:
    mov qword ptr [rsp + 0x80], rax
a_106e39:
    movabs rax, 0x247e4c0016b6c2
a_106e43:
    mov qword ptr [rsp + 0x88], rax
a_106e4b:
    movabs rax, 0xa080c2008594e2
a_106e55:
    mov qword ptr [rsp + 0x90], rax
a_106e5d:
    lea rsi, [rip + d_19a98e]
a_106e64:
    movabs rax, 0x3d26af0031b310
a_106e6e:
    mov edx, 8
a_106e73:
    mov qword ptr [rsp + 0x98], rax
a_106e7b:
    mov byte ptr [rsp + 0xb0], 8
a_106e83:
    call a_105fe7
a_106e88:
    movabs rax, 0x604ffd009f15e1
a_106e92:
    mov dword ptr [rsp + 0xb4], 0xfb08b9
a_106e9d:
    mov qword ptr [rsp + 0xb8], rax
a_106ea5:
    movabs rax, 0xcf8b600738319
a_106eaf:
    mov qword ptr [rsp + 0xc0], rax
a_106eb7:
    movabs rax, 0x3bf74000d919e0
a_106ec1:
    mov qword ptr [rsp + 0xc8], rax
a_106ec9:
    movabs rax, 0x80a6f0003c29f0
a_106ed3:
    mov qword ptr [rsp + 0xd0], rax
a_106edb:
    movabs rax, 0x3bf7a700134a90
a_106ee5:
    mov qword ptr [rsp + 0xe0], rax
a_106eed:
    movabs rax, 0x8a4300008a430
a_106ef7:
    mov qword ptr [rsp + 0x190], rax
a_106eff:
    movabs rax, 0x132f00008e830
a_106f09:
    mov qword ptr [rsp + 0x198], rax
a_106f11:
    movabs rax, 0x13e2000014c20
a_106f1b:
    mov qword ptr [rsp + 0x1a0], rax
a_106f23:
    movabs rax, 0x106d000013310
a_106f2d:
    mov qword ptr [rsp + 0x1a8], rax
a_106f35:
    movabs rax, 0x1373000013e40
a_106f3f:
    mov qword ptr [rsp + 0x1b0], rax
a_106f47:
    movabs rax, 0x1426000005800
a_106f51:
    mov qword ptr [rsp + 0x1b8], rax
a_106f59:
    movabs rax, 0x22350000137d0
a_106f63:
    mov qword ptr [rsp + 0x1c0], rax
a_106f6b:
    mov rdi, r12
a_106f6e:
    mov qword ptr [rsp + 0xd8], 0x6dd510
a_106f7a:
    mov rsi, rbx
a_106f7d:
    mov dword ptr [rsp + 0x1c8], 0x14300
a_106f88:
    mov ecx, 0x72
a_106f8d:
    mov rax, r12
a_106f90:
    .byte 0xf3, 0xa5
a_106f92:
    add rsp, 0x1d8
a_106f99:
    pop rbx
a_106f9a:
    pop r12
a_106f9c:
    ret
