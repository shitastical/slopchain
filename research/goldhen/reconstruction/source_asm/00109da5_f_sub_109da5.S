/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_109da5, "ax"
    .globl f_sub_109da5
f_sub_109da5:
    .globl a_109da5
a_109da5:
    endbr64
a_109da9:
    push r12
a_109dab:
    push rbx
a_109dac:
    sub rsp, 0x1d8
a_109db3:
    movabs rax, 0x4e984e004e8788
a_109dbd:
    mov qword ptr [rsp + 0xe8], rax
a_109dc5:
    movabs rax, 0x64ebd00069da40
a_109dcf:
    mov qword ptr [rsp + 0xf0], rax
a_109dd7:
    movabs rax, 0x1b77580064ec00
a_109de1:
    mov qword ptr [rsp + 0xf8], rax
a_109de9:
    mov eax, 0x90c3c031
a_109dee:
    mov qword ptr [rsp + 0x110], rax
a_109df6:
    movabs rax, 0x1b76f3001b76e3
a_109e00:
    mov qword ptr [rsp + 0x118], rax
a_109e08:
    movabs rax, 0x2fc12c001b7713
a_109e12:
    mov qword ptr [rsp + 0x120], rax
a_109e1a:
    movabs rax, 0x3b2da0003b2d80
a_109e24:
    mov qword ptr [rsp + 0x128], rax
a_109e2c:
    movabs rax, 0x2bd707001fc481
a_109e36:
    mov qword ptr [rsp + 0x130], rax
a_109e3e:
    movabs rax, 0x2bd612002bd713
a_109e48:
    mov qword ptr [rsp + 0x138], rax
a_109e50:
    movabs rax, 0x2bdbb3002bd61e
a_109e5a:
    mov qword ptr [rsp + 0x140], rax
a_109e62:
    movabs rax, 0x64217e0064202c
a_109e6c:
    mov qword ptr [rsp + 0x10], rax
a_109e71:
    movabs rax, 0x6435f900642916
a_109e7b:
    mov qword ptr [rsp + 0x18], rax
a_109e80:
    movabs rax, 0x640c680064002d
a_109e8a:
    mov qword ptr [rsp + 0x20], rax
a_109e8f:
    movabs rax, 0x62c22d00624825
a_109e99:
    mov qword ptr [rsp + 0x28], rax
a_109e9e:
    movabs rax, 0x64d34e0064c580
a_109ea8:
    mov qword ptr [rsp + 0x30], rax
a_109ead:
    movabs rax, 0x6a306a006a2e39
a_109eb7:
    mov qword ptr [rsp + 0x38], rax
a_109ebc:
    movabs rax, 0x76b8b000477c94
a_109ec6:
    mov qword ptr [rsp + 0x158], rax
a_109ece:
    movabs rax, 0x30f66003b2d10
a_109ed8:
    mov qword ptr [rsp + 0x160], rax
a_109ee0:
    movabs rax, 0x474bfe00474bf5
a_109eea:
    mov qword ptr [rsp + 0x168], rax
a_109ef2:
    movabs rax, 0x63832500474c07
a_109efc:
    mov r12, rdi
a_109eff:
    mov qword ptr [rsp + 0x170], rax
a_109f07:
    lea rdi, [rsp + 0x58]
a_109f0c:
    movabs rax, 0x627ff00063833b
a_109f16:
    mov edx, 5
a_109f1b:
    lea rsi, [rip + d_19aa00]
a_109f22:
    mov qword ptr [rsp + 0x178], rax
a_109f2a:
    lea rbx, [rsp + 8]
a_109f2f:
    mov qword ptr [rsp + 0x100], 0x13de9
a_109f3b:
    mov dword ptr [rsp + 0x108], 0x3bd8a0
a_109f46:
    mov dword ptr [rsp + 0x148], 0x2bdbbf
a_109f51:
    mov qword ptr [rsp + 0x188], 0xf1b50
a_109f5d:
    mov qword ptr [rsp + 0x150], 0x48d040
a_109f69:
    mov dword ptr [rsp + 0x180], 0x627ed0
a_109f74:
    mov dword ptr [rsp + 0x6c], 0x82a0
a_109f7c:
    mov qword ptr [rsp + 0x48], 0x18b3b0
a_109f85:
    mov qword ptr [rsp + 0x50], 0xec88c2
a_109f8e:
    mov byte ptr [rsp + 0x68], 5
a_109f93:
    call a_105fe7
a_109f98:
    movabs rax, 0xed210000ed1f5
a_109fa2:
    lea rdi, [rsp + 0xa0]
a_109faa:
    mov qword ptr [rsp + 0x70], rax
a_109faf:
    movabs rax, 0x8746440016f5a4
a_109fb9:
    mov qword ptr [rsp + 0x78], rax
a_109fbe:
    movabs rax, 0xa28224008c4962
a_109fc8:
    mov qword ptr [rsp + 0x80], rax
a_109fd0:
    movabs rax, 0x24e11c0016f5d2
a_109fda:
    mov qword ptr [rsp + 0x88], rax
a_109fe2:
    movabs rax, 0xa2825200874672
a_109fec:
    mov qword ptr [rsp + 0x90], rax
a_109ff4:
    lea rsi, [rip + d_19aa06]
a_109ffb:
    movabs rax, 0x3de07f00323380
a_10a005:
    mov edx, 8
a_10a00a:
    mov qword ptr [rsp + 0x98], rax
a_10a012:
    mov byte ptr [rsp + 0xb0], 8
a_10a01a:
    call a_105fe7
a_10a01f:
    movabs rax, 0x61465d00a11771
a_10a029:
    mov dword ptr [rsp + 0xb4], 0xfd0e19
a_10a034:
    mov qword ptr [rsp + 0xb8], rax
a_10a03c:
    movabs rax, 0xd22160074d099
a_10a046:
    mov qword ptr [rsp + 0xc0], rax
a_10a04e:
    movabs rax, 0x3ca34000daf5c0
a_10a058:
    mov qword ptr [rsp + 0xc8], rax
a_10a060:
    movabs rax, 0x8243b0003cd5f0
a_10a06a:
    mov qword ptr [rsp + 0xd0], rax
a_10a072:
    movabs rax, 0x3ca3a7001389a0
a_10a07c:
    mov qword ptr [rsp + 0xe0], rax
a_10a084:
    movabs rax, 0x8e4300008e430
a_10a08e:
    mov qword ptr [rsp + 0x190], rax
a_10a096:
    movabs rax, 0x134a00008e830
a_10a0a0:
    mov qword ptr [rsp + 0x198], rax
a_10a0a8:
    movabs rax, 0x14010000069d0
a_10a0b2:
    mov qword ptr [rsp + 0x1a0], rax
a_10a0ba:
    movabs rax, 0x6e20000134c0
a_10a0c4:
    mov qword ptr [rsp + 0x1a8], rax
a_10a0cc:
    movabs rax, 0x138e000014030
a_10a0d6:
    mov qword ptr [rsp + 0x1b0], rax
a_10a0de:
    movabs rax, 0x1445000009710
a_10a0e8:
    mov qword ptr [rsp + 0x1b8], rax
a_10a0f0:
    movabs rax, 0xcae000013980
a_10a0fa:
    mov qword ptr [rsp + 0x1c0], rax
a_10a102:
    mov rdi, r12
a_10a105:
    mov qword ptr [rsp + 0xd8], 0x6efcd0
a_10a111:
    mov rsi, rbx
a_10a114:
    mov dword ptr [rsp + 0x1c8], 0x144f0
a_10a11f:
    mov ecx, 0x72
a_10a124:
    mov rax, r12
a_10a127:
    .byte 0xf3, 0xa5
a_10a129:
    add rsp, 0x1d8
a_10a130:
    pop rbx
a_10a131:
    pop r12
a_10a133:
    ret
