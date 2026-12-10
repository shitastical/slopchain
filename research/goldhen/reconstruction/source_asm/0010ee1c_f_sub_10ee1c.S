/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10ee1c, "ax"
    .globl f_sub_10ee1c
f_sub_10ee1c:
    .globl a_10ee1c
a_10ee1c:
    endbr64
a_10ee20:
    push r12
a_10ee22:
    push rbx
a_10ee23:
    sub rsp, 0x1d8
a_10ee2a:
    movabs rax, 0x50059c004ff322
a_10ee34:
    mov qword ptr [rsp + 0xe8], rax
a_10ee3c:
    movabs rax, 0x668140006dd9a0
a_10ee46:
    mov qword ptr [rsp + 0xf0], rax
a_10ee4e:
    movabs rax, 0x4523c400668170
a_10ee58:
    mov qword ptr [rsp + 0xf8], rax
a_10ee60:
    movabs rax, 0x8b4890000001c8e9
a_10ee6a:
    mov qword ptr [rsp + 0x100], rax
a_10ee72:
    mov eax, 0x90c3c031
a_10ee77:
    mov qword ptr [rsp + 0x110], rax
a_10ee7f:
    movabs rax, 0x364d40003014c8
a_10ee89:
    mov qword ptr [rsp + 0x124], rax
a_10ee91:
    movabs rax, 0xdced100364d60
a_10ee9b:
    mov qword ptr [rsp + 0x12c], rax
a_10eea3:
    movabs rax, 0x28fa530028fa47
a_10eead:
    mov qword ptr [rsp + 0x134], rax
a_10eeb5:
    movabs rax, 0x28f95e0028f952
a_10eebf:
    mov qword ptr [rsp + 0x13c], rax
a_10eec7:
    movabs rax, 0x28feff0028fef3
a_10eed1:
    mov qword ptr [rsp + 0x144], rax
a_10eed9:
    movabs rax, 0x65a66e0065a51c
a_10eee3:
    mov qword ptr [rsp + 0x10], rax
a_10eee8:
    movabs rax, 0x65bae90065ae06
a_10eef2:
    mov qword ptr [rsp + 0x18], rax
a_10eef7:
    movabs rax, 0x658d48006580fd
a_10ef01:
    mov qword ptr [rsp + 0x20], rax
a_10ef06:
    movabs rax, 0x644cfd0063e485
a_10ef10:
    mov qword ptr [rsp + 0x28], rax
a_10ef15:
    movabs rax, 0x66759e006667d0
a_10ef1f:
    mov qword ptr [rsp + 0x30], rax
a_10ef24:
    movabs rax, 0x6d9988006d9757
a_10ef2e:
    mov qword ptr [rsp + 0x38], rax
a_10ef33:
    movabs rax, 0x77f9a000218af4
a_10ef3d:
    mov qword ptr [rsp + 0x158], rax
a_10ef45:
    movabs rax, 0x31a8f600364cd0
a_10ef4f:
    mov qword ptr [rsp + 0x160], rax
a_10ef57:
    movabs rax, 0x21597a00215971
a_10ef61:
    mov qword ptr [rsp + 0x168], rax
a_10ef69:
    movabs rax, 0x651b5500215983
a_10ef73:
    mov r12, rdi
a_10ef76:
    mov qword ptr [rsp + 0x170], rax
a_10ef7e:
    lea rdi, [rsp + 0x58]
a_10ef83:
    movabs rax, 0x6378a000651b6b
a_10ef8d:
    mov edx, 5
a_10ef92:
    lea rsi, [rip + d_19aac3]
a_10ef99:
    mov qword ptr [rsp + 0x178], rax
a_10efa1:
    lea rbx, [rsp + 8]
a_10efa6:
    mov dword ptr [rsp + 0x108], 0x29a30
a_10efb1:
    mov qword ptr [rsp + 0x188], 0x156140
a_10efbd:
    mov qword ptr [rsp + 0x150], 0x4a6c70
a_10efc9:
    mov dword ptr [rsp + 0x180], 0x637780
a_10efd4:
    mov dword ptr [rsp + 0x6c], 0x8300
a_10efdc:
    mov qword ptr [rsp + 0x48], 0x18e120
a_10efe5:
    mov qword ptr [rsp + 0x50], 0xec66e1
a_10efee:
    mov byte ptr [rsp + 0x68], 5
a_10eff3:
    call a_105fe7
a_10eff8:
    movabs rax, 0x10a1550010a13a
a_10f002:
    lea rdi, [rsp + 0xa0]
a_10f00a:
    mov qword ptr [rsp + 0x70], rax
a_10f00f:
    movabs rax, 0x7fbf0000168a90
a_10f019:
    mov qword ptr [rsp + 0x78], rax
a_10f01e:
    movabs rax, 0x9d31500084af42
a_10f028:
    mov qword ptr [rsp + 0x80], rax
a_10f030:
    movabs rax, 0x23ce4800168aba
a_10f03a:
    mov qword ptr [rsp + 0x88], rax
a_10f042:
    movabs rax, 0x9d317a007fbf2a
a_10f04c:
    mov qword ptr [rsp + 0x90], rax
a_10f054:
    lea rsi, [rip + d_19aac9]
a_10f05b:
    movabs rax, 0x3c244f00316bc3
a_10f065:
    mov edx, 8
a_10f06a:
    mov qword ptr [rsp + 0x98], rax
a_10f072:
    mov byte ptr [rsp + 0xb0], 8
a_10f07a:
    call a_105fe7
a_10f07f:
    movabs rax, 0x5bcf2d009bc141
a_10f089:
    mov dword ptr [rsp + 0xb4], 0xf66831
a_10f094:
    mov qword ptr [rsp + 0xb8], rax
a_10f09c:
    movabs rax, 0xcd6b6006e7d29
a_10f0a6:
    mov qword ptr [rsp + 0xc0], rax
a_10f0ae:
    movabs rax, 0x3b0ae000d57e60
a_10f0b8:
    mov qword ptr [rsp + 0xc8], rax
a_10f0c0:
    movabs rax, 0x7adfb0003b3200
a_10f0ca:
    mov qword ptr [rsp + 0xd0], rax
a_10f0d2:
    movabs rax, 0x132f9d006951f0
a_10f0dc:
    mov qword ptr [rsp + 0xd8], rax
a_10f0e4:
    movabs rax, 0x3b0b4700133080
a_10f0ee:
    mov qword ptr [rsp + 0xe0], rax
a_10f0f6:
    movabs rax, 0x8d4200008d420
a_10f100:
    mov qword ptr [rsp + 0x190], rax
a_10f108:
    movabs rax, 0x136300008d830
a_10f112:
    mov qword ptr [rsp + 0x198], rax
a_10f11a:
    movabs rax, 0x141600001fa70
a_10f124:
    mov qword ptr [rsp + 0x1a0], rax
a_10f12c:
    movabs rax, 0x1038000013650
a_10f136:
    mov qword ptr [rsp + 0x1a8], rax
a_10f13e:
    movabs rax, 0x13a7000014180
a_10f148:
    mov qword ptr [rsp + 0x1b0], rax
a_10f150:
    movabs rax, 0x145a000009f10
a_10f15a:
    mov qword ptr [rsp + 0x1b8], rax
a_10f162:
    movabs rax, 0xe96000013b10
a_10f16c:
    mov qword ptr [rsp + 0x1c0], rax
a_10f174:
    mov rdi, r12
a_10f177:
    mov dword ptr [rsp + 0x1c8], 0x14640
a_10f182:
    mov rsi, rbx
a_10f185:
    mov ecx, 0x72
a_10f18a:
    mov rax, r12
a_10f18d:
    .byte 0xf3, 0xa5
a_10f18f:
    add rsp, 0x1d8
a_10f196:
    pop rbx
a_10f197:
    pop r12
a_10f199:
    ret
