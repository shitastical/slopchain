/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10b04d, "ax"
    .globl f_sub_10b04d
f_sub_10b04d:
    .globl a_10b04d
a_10b04d:
    endbr64
a_10b051:
    push r12
a_10b053:
    push rbx
a_10b054:
    sub rsp, 0x1d8
a_10b05b:
    movabs rax, 0x4e9cbe004e8bf8
a_10b065:
    mov qword ptr [rsp + 0xe8], rax
a_10b06d:
    movabs rax, 0x64f0600069df40
a_10b077:
    mov qword ptr [rsp + 0xf0], rax
a_10b07f:
    movabs rax, 0x1b77780064f090
a_10b089:
    mov qword ptr [rsp + 0xf8], rax
a_10b091:
    mov eax, 0x90c3c031
a_10b096:
    mov qword ptr [rsp + 0x110], rax
a_10b09e:
    movabs rax, 0x1b7713001b7703
a_10b0a8:
    mov qword ptr [rsp + 0x118], rax
a_10b0b0:
    movabs rax, 0x2fc4ac001b7733
a_10b0ba:
    mov qword ptr [rsp + 0x120], rax
a_10b0c2:
    movabs rax, 0x3b3210003b31f0
a_10b0cc:
    mov qword ptr [rsp + 0x128], rax
a_10b0d4:
    movabs rax, 0x2bd747001fc4c1
a_10b0de:
    mov qword ptr [rsp + 0x130], rax
a_10b0e6:
    movabs rax, 0x2bd652002bd753
a_10b0f0:
    mov qword ptr [rsp + 0x138], rax
a_10b0f8:
    movabs rax, 0x2bdbf3002bd65e
a_10b102:
    mov qword ptr [rsp + 0x140], rax
a_10b10a:
    movabs rax, 0x64260e006424bc
a_10b114:
    mov qword ptr [rsp + 0x10], rax
a_10b119:
    movabs rax, 0x643a8900642da6
a_10b123:
    mov qword ptr [rsp + 0x18], rax
a_10b128:
    movabs rax, 0x6410f8006404bd
a_10b132:
    mov qword ptr [rsp + 0x20], rax
a_10b137:
    movabs rax, 0x62c6bd00624cb5
a_10b141:
    mov qword ptr [rsp + 0x28], rax
a_10b146:
    movabs rax, 0x64d7de0064ca10
a_10b150:
    mov qword ptr [rsp + 0x30], rax
a_10b155:
    movabs rax, 0x6a356a006a3339
a_10b15f:
    mov qword ptr [rsp + 0x38], rax
a_10b164:
    movabs rax, 0x76be7000478104
a_10b16e:
    mov qword ptr [rsp + 0x158], rax
a_10b176:
    movabs rax, 0x30f66003b3180
a_10b180:
    mov qword ptr [rsp + 0x160], rax
a_10b188:
    movabs rax, 0x47506e00475065
a_10b192:
    mov qword ptr [rsp + 0x168], rax
a_10b19a:
    movabs rax, 0x6387b500475077
a_10b1a4:
    mov r12, rdi
a_10b1a7:
    mov qword ptr [rsp + 0x170], rax
a_10b1af:
    lea rdi, [rsp + 0x58]
a_10b1b4:
    movabs rax, 0x628480006387cb
a_10b1be:
    mov edx, 5
a_10b1c3:
    lea rsi, [rip + d_19aa2d]
a_10b1ca:
    mov qword ptr [rsp + 0x178], rax
a_10b1d2:
    lea rbx, [rsp + 8]
a_10b1d7:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_10b1e3:
    mov dword ptr [rsp + 0x108], 0x3bdd10
a_10b1ee:
    mov dword ptr [rsp + 0x148], 0x2bdbff
a_10b1f9:
    mov qword ptr [rsp + 0x188], 0xf1b50
a_10b205:
    mov qword ptr [rsp + 0x150], 0x48d4b0
a_10b211:
    mov dword ptr [rsp + 0x180], 0x628360
a_10b21c:
    mov dword ptr [rsp + 0x6c], 0x82a0
a_10b224:
    mov qword ptr [rsp + 0x48], 0x18b3b0
a_10b22d:
    mov qword ptr [rsp + 0x50], 0xec8902
a_10b236:
    mov byte ptr [rsp + 0x68], 5
a_10b23b:
    call a_105fe7
a_10b240:
    movabs rax, 0xed210000ed1f5
a_10b24a:
    lea rdi, [rsp + 0xa0]
a_10b252:
    mov qword ptr [rsp + 0x70], rax
a_10b257:
    movabs rax, 0x874c140016f5a4
a_10b261:
    mov qword ptr [rsp + 0x78], rax
a_10b266:
    movabs rax, 0xa287e4008c4f32
a_10b270:
    mov qword ptr [rsp + 0x80], rax
a_10b278:
    movabs rax, 0x24e11c0016f5d2
a_10b282:
    mov qword ptr [rsp + 0x88], rax
a_10b28a:
    movabs rax, 0xa2881200874c42
a_10b294:
    mov qword ptr [rsp + 0x90], rax
a_10b29c:
    lea rsi, [rip + d_19aa33]
a_10b2a3:
    movabs rax, 0x3de07f00323380
a_10b2ad:
    mov edx, 8
a_10b2b2:
    mov qword ptr [rsp + 0x98], rax
a_10b2ba:
    mov byte ptr [rsp + 0xb0], 8
a_10b2c2:
    call a_105fe7
a_10b2c7:
    movabs rax, 0x61465d00a11d31
a_10b2d1:
    mov dword ptr [rsp + 0xb4], 0xfd13f9
a_10b2dc:
    mov qword ptr [rsp + 0xb8], rax
a_10b2e4:
    movabs rax, 0xd22160074d5e9
a_10b2ee:
    mov qword ptr [rsp + 0xc0], rax
a_10b2f6:
    movabs rax, 0x3ca34000dafb80
a_10b300:
    mov qword ptr [rsp + 0xc8], rax
a_10b308:
    movabs rax, 0x824980003cd5f0
a_10b312:
    mov qword ptr [rsp + 0xd0], rax
a_10b31a:
    movabs rax, 0x3ca3a7001389a0
a_10b324:
    mov qword ptr [rsp + 0xe0], rax
a_10b32c:
    movabs rax, 0x8e4300008e430
a_10b336:
    mov qword ptr [rsp + 0x190], rax
a_10b33e:
    movabs rax, 0x134a00008e830
a_10b348:
    mov qword ptr [rsp + 0x198], rax
a_10b350:
    movabs rax, 0x1401000008a80
a_10b35a:
    mov qword ptr [rsp + 0x1a0], rax
a_10b362:
    movabs rax, 0x38b0000134c0
a_10b36c:
    mov qword ptr [rsp + 0x1a8], rax
a_10b374:
    movabs rax, 0x138e000014030
a_10b37e:
    mov qword ptr [rsp + 0x1b0], rax
a_10b386:
    movabs rax, 0x1445000016460
a_10b390:
    mov qword ptr [rsp + 0x1b8], rax
a_10b398:
    movabs rax, 0x24fd000013980
a_10b3a2:
    mov qword ptr [rsp + 0x1c0], rax
a_10b3aa:
    mov rdi, r12
a_10b3ad:
    mov qword ptr [rsp + 0xd8], 0x6f0100
a_10b3b9:
    mov rsi, rbx
a_10b3bc:
    mov dword ptr [rsp + 0x1c8], 0x144f0
a_10b3c7:
    mov ecx, 0x72
a_10b3cc:
    mov rax, r12
a_10b3cf:
    .byte 0xf3, 0xa5
a_10b3d1:
    add rsp, 0x1d8
a_10b3d8:
    pop rbx
a_10b3d9:
    pop r12
a_10b3db:
    ret
