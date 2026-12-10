/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10db6d, "ax"
    .globl f_sub_10db6d
f_sub_10db6d:
    .globl a_10db6d
a_10db6d:
    endbr64
a_10db71:
    push r12
a_10db73:
    push rbx
a_10db74:
    sub rsp, 0x1d8
a_10db7b:
    movabs rax, 0x50296c005016fa
a_10db85:
    mov qword ptr [rsp + 0xe8], rax
a_10db8d:
    movabs rax, 0x668270006be880
a_10db97:
    mov qword ptr [rsp + 0xf0], rax
a_10db9f:
    movabs rax, 0x9547b006682a0
a_10dba9:
    mov qword ptr [rsp + 0xf8], rax
a_10dbb1:
    movabs rax, 0x8b4890000001bde9
a_10dbbb:
    mov qword ptr [rsp + 0x100], rax
a_10dbc3:
    mov eax, 0x90c3c031
a_10dbc8:
    mov qword ptr [rsp + 0x110], rax
a_10dbd0:
    movabs rax, 0x1cb8f000264c08
a_10dbda:
    mov qword ptr [rsp + 0x124], rax
a_10dbe2:
    movabs rax, 0x1d40bb001cb910
a_10dbec:
    mov qword ptr [rsp + 0x12c], rax
a_10dbf4:
    movabs rax, 0x2f2930002f287
a_10dbfe:
    mov qword ptr [rsp + 0x134], rax
a_10dc06:
    movabs rax, 0x2f19e0002f192
a_10dc10:
    mov qword ptr [rsp + 0x13c], rax
a_10dc18:
    movabs rax, 0x2f73f0002f733
a_10dc22:
    mov qword ptr [rsp + 0x144], rax
a_10dc2a:
    movabs rax, 0x65eacf0065e97c
a_10dc34:
    mov qword ptr [rsp + 0x10], rax
a_10dc39:
    movabs rax, 0x65fef80065f256
a_10dc43:
    mov qword ptr [rsp + 0x18], rax
a_10dc48:
    movabs rax, 0x65d6690065ca0d
a_10dc52:
    mov qword ptr [rsp + 0x20], rax
a_10dc57:
    movabs rax, 0x64989d0063e2d5
a_10dc61:
    mov qword ptr [rsp + 0x28], rax
a_10dc66:
    movabs rax, 0x66985e00668a50
a_10dc70:
    mov qword ptr [rsp + 0x30], rax
a_10dc75:
    movabs rax, 0x6b557c006b534b
a_10dc7f:
    mov qword ptr [rsp + 0x38], rax
a_10dc84:
    movabs rax, 0x7889e0000c1f9a
a_10dc8e:
    mov qword ptr [rsp + 0x158], rax
a_10dc96:
    movabs rax, 0x2761c6001cb880
a_10dca0:
    mov qword ptr [rsp + 0x160], rax
a_10dca8:
    movabs rax, 0xbee7a000bee71
a_10dcb2:
    mov qword ptr [rsp + 0x168], rax
a_10dcba:
    movabs rax, 0x653af5000bee83
a_10dcc4:
    mov r12, rdi
a_10dcc7:
    mov qword ptr [rsp + 0x170], rax
a_10dccf:
    lea rdi, [rsp + 0x58]
a_10dcd4:
    movabs rax, 0x63b1c000653b0b
a_10dcde:
    mov edx, 5
a_10dce3:
    lea rsi, [rip + d_19aa96]
a_10dcea:
    mov qword ptr [rsp + 0x178], rax
a_10dcf2:
    lea rbx, [rsp + 8]
a_10dcf7:
    mov dword ptr [rsp + 0x108], 0x2f2c20
a_10dd02:
    mov qword ptr [rsp + 0x188], 0x34ac10
a_10dd0e:
    mov qword ptr [rsp + 0x150], 0x4aaed0
a_10dd1a:
    mov dword ptr [rsp + 0x180], 0x63b0a0
a_10dd25:
    mov dword ptr [rsp + 0x6c], 0x83d0
a_10dd2d:
    mov qword ptr [rsp + 0x48], 0x191220
a_10dd36:
    mov qword ptr [rsp + 0x50], 0xecc9a1
a_10dd3f:
    mov byte ptr [rsp + 0x68], 5
a_10dd44:
    call a_105fe7
a_10dd49:
    movabs rax, 0x10b35e0010b343
a_10dd53:
    lea rdi, [rsp + 0xa0]
a_10dd5b:
    mov qword ptr [rsp + 0x70], rax
a_10dd60:
    movabs rax, 0x7f5d0000174260
a_10dd6a:
    mov qword ptr [rsp + 0x78], rax
a_10dd6f:
    movabs rax, 0x9ce10000840132
a_10dd79:
    mov qword ptr [rsp + 0x80], rax
a_10dd81:
    movabs rax, 0x23a6fc0017428a
a_10dd8b:
    mov qword ptr [rsp + 0x88], rax
a_10dd93:
    movabs rax, 0x9ce12a007f5d2a
a_10dd9d:
    mov qword ptr [rsp + 0x90], rax
a_10dda5:
    lea rsi, [rip + d_19aa9c]
a_10ddac:
    movabs rax, 0x3c590000318fe1
a_10ddb6:
    mov edx, 8
a_10ddbb:
    mov qword ptr [rsp + 0x98], rax
a_10ddc3:
    mov byte ptr [rsp + 0xb0], 8
a_10ddcb:
    call a_105fe7
a_10ddd0:
    movabs rax, 0x5c6aad009b6c41
a_10ddda:
    mov dword ptr [rsp + 0xb4], 0xf5e9b1
a_10dde5:
    mov qword ptr [rsp + 0xb8], rax
a_10dded:
    movabs rax, 0xd61f6006e85a9
a_10ddf7:
    mov qword ptr [rsp + 0xc0], rax
a_10ddff:
    movabs rax, 0x3b3ad000d629a0
a_10de09:
    mov qword ptr [rsp + 0xc8], rax
a_10de11:
    movabs rax, 0x7aaed0003b6270
a_10de1b:
    mov qword ptr [rsp + 0xd0], rax
a_10de23:
    movabs rax, 0x13ce3d00695aa0
a_10de2d:
    mov qword ptr [rsp + 0xd8], rax
a_10de35:
    movabs rax, 0x3b3b380013cf20
a_10de3f:
    mov qword ptr [rsp + 0xe0], rax
a_10de47:
    movabs rax, 0x8d4200008d420
a_10de51:
    mov qword ptr [rsp + 0x190], rax
a_10de59:
    movabs rax, 0x136e00008d830
a_10de63:
    mov qword ptr [rsp + 0x198], rax
a_10de6b:
    movabs rax, 0x142100001f9b0
a_10de75:
    mov qword ptr [rsp + 0x1a0], rax
a_10de7d:
    movabs rax, 0x103c000013700
a_10de87:
    mov qword ptr [rsp + 0x1a8], rax
a_10de8f:
    movabs rax, 0x13b2000014230
a_10de99:
    mov qword ptr [rsp + 0x1b0], rax
a_10dea1:
    movabs rax, 0x1465000009ff0
a_10deab:
    mov qword ptr [rsp + 0x1b8], rax
a_10deb3:
    movabs rax, 0xe99000013bc0
a_10debd:
    mov qword ptr [rsp + 0x1c0], rax
a_10dec5:
    mov rdi, r12
a_10dec8:
    mov dword ptr [rsp + 0x1c8], 0x146f0
a_10ded3:
    mov rsi, rbx
a_10ded6:
    mov ecx, 0x72
a_10dedb:
    mov rax, r12
a_10dede:
    .byte 0xf3, 0xa5
a_10dee0:
    add rsp, 0x1d8
a_10dee7:
    pop rbx
a_10dee8:
    pop r12
a_10deea:
    ret
