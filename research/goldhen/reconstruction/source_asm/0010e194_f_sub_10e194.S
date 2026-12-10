/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10e194, "ax"
    .globl f_sub_10e194
f_sub_10e194:
    .globl a_10e194
a_10e194:
    endbr64
a_10e198:
    push r12
a_10e19a:
    push rbx
a_10e19b:
    sub rsp, 0x1d8
a_10e1a2:
    movabs rax, 0x50059c004ff322
a_10e1ac:
    mov qword ptr [rsp + 0xe8], rax
a_10e1b4:
    movabs rax, 0x668140006dd970
a_10e1be:
    mov qword ptr [rsp + 0xf0], rax
a_10e1c6:
    movabs rax, 0x4523c400668170
a_10e1d0:
    mov qword ptr [rsp + 0xf8], rax
a_10e1d8:
    movabs rax, 0x8b4890000001c8e9
a_10e1e2:
    mov qword ptr [rsp + 0x100], rax
a_10e1ea:
    mov eax, 0x90c3c031
a_10e1ef:
    mov qword ptr [rsp + 0x110], rax
a_10e1f7:
    movabs rax, 0x45235300452343
a_10e201:
    mov qword ptr [rsp + 0x118], rax
a_10e209:
    movabs rax, 0x3014c800452373
a_10e213:
    mov qword ptr [rsp + 0x120], rax
a_10e21b:
    movabs rax, 0x364d6000364d40
a_10e225:
    mov qword ptr [rsp + 0x128], rax
a_10e22d:
    movabs rax, 0x28fa47000dced1
a_10e237:
    mov qword ptr [rsp + 0x130], rax
a_10e23f:
    movabs rax, 0x28f9520028fa53
a_10e249:
    mov qword ptr [rsp + 0x138], rax
a_10e251:
    movabs rax, 0x28fef30028f95e
a_10e25b:
    mov qword ptr [rsp + 0x140], rax
a_10e263:
    movabs rax, 0x65a66e0065a51c
a_10e26d:
    mov qword ptr [rsp + 0x10], rax
a_10e272:
    movabs rax, 0x65bae90065ae06
a_10e27c:
    mov qword ptr [rsp + 0x18], rax
a_10e281:
    movabs rax, 0x658d48006580fd
a_10e28b:
    mov qword ptr [rsp + 0x20], rax
a_10e290:
    movabs rax, 0x644cfd0063e485
a_10e29a:
    mov qword ptr [rsp + 0x28], rax
a_10e29f:
    movabs rax, 0x66759e006667d0
a_10e2a9:
    mov qword ptr [rsp + 0x30], rax
a_10e2ae:
    movabs rax, 0x6d9958006d9727
a_10e2b8:
    mov qword ptr [rsp + 0x38], rax
a_10e2bd:
    movabs rax, 0x77f96000218af4
a_10e2c7:
    mov qword ptr [rsp + 0x158], rax
a_10e2cf:
    movabs rax, 0x31a8f600364cd0
a_10e2d9:
    mov qword ptr [rsp + 0x160], rax
a_10e2e1:
    movabs rax, 0x21597a00215971
a_10e2eb:
    mov qword ptr [rsp + 0x168], rax
a_10e2f3:
    movabs rax, 0x651b5500215983
a_10e2fd:
    mov r12, rdi
a_10e300:
    mov qword ptr [rsp + 0x170], rax
a_10e308:
    lea rdi, [rsp + 0x58]
a_10e30d:
    movabs rax, 0x6378a000651b6b
a_10e317:
    mov edx, 5
a_10e31c:
    lea rsi, [rip + d_19aaa5]
a_10e323:
    mov qword ptr [rsp + 0x178], rax
a_10e32b:
    lea rbx, [rsp + 8]
a_10e330:
    mov dword ptr [rsp + 0x108], 0x29a30
a_10e33b:
    mov dword ptr [rsp + 0x148], 0x28feff
a_10e346:
    mov qword ptr [rsp + 0x188], 0x156140
a_10e352:
    mov qword ptr [rsp + 0x150], 0x4a6c70
a_10e35e:
    mov dword ptr [rsp + 0x180], 0x637780
a_10e369:
    mov dword ptr [rsp + 0x6c], 0x8300
a_10e371:
    mov qword ptr [rsp + 0x48], 0x18e120
a_10e37a:
    mov qword ptr [rsp + 0x50], 0xec6491
a_10e383:
    mov byte ptr [rsp + 0x68], 5
a_10e388:
    call a_105fe7
a_10e38d:
    movabs rax, 0x10a1550010a13a
a_10e397:
    lea rdi, [rsp + 0xa0]
a_10e39f:
    mov qword ptr [rsp + 0x70], rax
a_10e3a4:
    movabs rax, 0x7fbf7000168a90
a_10e3ae:
    mov qword ptr [rsp + 0x78], rax
a_10e3b3:
    movabs rax, 0x9d31d00084afb2
a_10e3bd:
    mov qword ptr [rsp + 0x80], rax
a_10e3c5:
    movabs rax, 0x23ce4800168aba
a_10e3cf:
    mov qword ptr [rsp + 0x88], rax
a_10e3d7:
    movabs rax, 0x9d31fa007fbf9a
a_10e3e1:
    mov qword ptr [rsp + 0x90], rax
a_10e3e9:
    lea rsi, [rip + d_19aaab]
a_10e3f0:
    movabs rax, 0x3c244f00316bc3
a_10e3fa:
    mov edx, 8
a_10e3ff:
    mov qword ptr [rsp + 0x98], rax
a_10e407:
    mov byte ptr [rsp + 0xb0], 8
a_10e40f:
    call a_105fe7
a_10e414:
    movabs rax, 0x5bcf2d009bc1c1
a_10e41e:
    mov dword ptr [rsp + 0xb4], 0xf66891
a_10e429:
    mov qword ptr [rsp + 0xb8], rax
a_10e431:
    movabs rax, 0xcd6b6006e7d29
a_10e43b:
    mov qword ptr [rsp + 0xc0], rax
a_10e443:
    movabs rax, 0x3b0ae000d57ee0
a_10e44d:
    mov qword ptr [rsp + 0xc8], rax
a_10e455:
    movabs rax, 0x7ae020003b3200
a_10e45f:
    mov qword ptr [rsp + 0xd0], rax
a_10e467:
    movabs rax, 0x132f9d006951f0
a_10e471:
    mov qword ptr [rsp + 0xd8], rax
a_10e479:
    movabs rax, 0x3b0b4700133080
a_10e483:
    mov qword ptr [rsp + 0xe0], rax
a_10e48b:
    movabs rax, 0x8d4200008d420
a_10e495:
    mov qword ptr [rsp + 0x190], rax
a_10e49d:
    movabs rax, 0x136300008d830
a_10e4a7:
    mov qword ptr [rsp + 0x198], rax
a_10e4af:
    movabs rax, 0x141600001fa70
a_10e4b9:
    mov qword ptr [rsp + 0x1a0], rax
a_10e4c1:
    movabs rax, 0x1038000013650
a_10e4cb:
    mov qword ptr [rsp + 0x1a8], rax
a_10e4d3:
    movabs rax, 0x13a7000014180
a_10e4dd:
    mov qword ptr [rsp + 0x1b0], rax
a_10e4e5:
    movabs rax, 0x145a000009f10
a_10e4ef:
    mov qword ptr [rsp + 0x1b8], rax
a_10e4f7:
    movabs rax, 0xe96000013b10
a_10e501:
    mov qword ptr [rsp + 0x1c0], rax
a_10e509:
    mov rdi, r12
a_10e50c:
    mov dword ptr [rsp + 0x1c8], 0x14640
a_10e517:
    mov rsi, rbx
a_10e51a:
    mov ecx, 0x72
a_10e51f:
    mov rax, r12
a_10e522:
    .byte 0xf3, 0xa5
a_10e524:
    add rsp, 0x1d8
a_10e52b:
    pop rbx
a_10e52c:
    pop r12
a_10e52e:
    ret
