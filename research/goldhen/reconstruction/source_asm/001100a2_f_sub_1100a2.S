/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1100a2, "ax"
    .globl f_sub_1100a2
f_sub_1100a2:
    .globl a_1100a2
a_1100a2:
    endbr64
a_1100a6:
    push r12
a_1100a8:
    push rbx
a_1100a9:
    sub rsp, 0x1d8
a_1100b0:
    movabs rax, 0x4e584c004e45d8
a_1100ba:
    mov qword ptr [rsp + 0xe8], rax
a_1100c2:
    movabs rax, 0x64df0000681dd0
a_1100cc:
    mov qword ptr [rsp + 0xf0], rax
a_1100d4:
    movabs rax, 0x31953f0064df30
a_1100de:
    mov qword ptr [rsp + 0xf8], rax
a_1100e6:
    mov eax, 0x90c3c031
a_1100eb:
    mov qword ptr [rsp + 0x110], rax
a_1100f3:
    movabs rax, 0x3192d3003192c3
a_1100fd:
    mov qword ptr [rsp + 0x118], rax
a_110105:
    movabs rax, 0x3ec68b003192f3
a_11010f:
    mov qword ptr [rsp + 0x120], rax
a_110117:
    movabs rax, 0x1d57a0001d5780
a_110121:
    mov qword ptr [rsp + 0x128], rax
a_110129:
    movabs rax, 0x25e407000fed61
a_110133:
    mov qword ptr [rsp + 0x130], rax
a_11013b:
    movabs rax, 0x25e3120025e413
a_110145:
    mov qword ptr [rsp + 0x138], rax
a_11014d:
    movabs rax, 0x25e8b30025e31e
a_110157:
    mov qword ptr [rsp + 0x140], rax
a_11015f:
    movabs rax, 0x63ba0e0063b8bc
a_110169:
    mov qword ptr [rsp + 0x10], rax
a_11016e:
    movabs rax, 0x63ce890063c1a6
a_110178:
    mov qword ptr [rsp + 0x18], rax
a_11017d:
    movabs rax, 0x6401d80063f59d
a_110187:
    mov qword ptr [rsp + 0x20], rax
a_11018c:
    movabs rax, 0x61f40d00628055
a_110196:
    mov qword ptr [rsp + 0x28], rax
a_11019b:
    movabs rax, 0x64d35e0064c590
a_1101a5:
    mov qword ptr [rsp + 0x30], rax
a_1101aa:
    movabs rax, 0x68d73a0068d509
a_1101b4:
    mov qword ptr [rsp + 0x38], rax
a_1101b9:
    movabs rax, 0x766df0002856f4
a_1101c3:
    mov qword ptr [rsp + 0x158], rax
a_1101cb:
    movabs rax, 0x1b0b6001d5710
a_1101d5:
    mov qword ptr [rsp + 0x160], rax
a_1101dd:
    movabs rax, 0x2825fa002825f1
a_1101e7:
    mov qword ptr [rsp + 0x168], rax
a_1101ef:
    movabs rax, 0x636c5500282603
a_1101f9:
    mov r12, rdi
a_1101fc:
    mov qword ptr [rsp + 0x170], rax
a_110204:
    lea rdi, [rsp + 0x58]
a_110209:
    movabs rax, 0x62d71000636c6b
a_110213:
    mov edx, 5
a_110218:
    lea rsi, [rip + d_19aaf0]
a_11021f:
    mov qword ptr [rsp + 0x178], rax
a_110227:
    lea rbx, [rsp + 8]
a_11022c:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_110238:
    mov dword ptr [rsp + 0x108], 0x951c0
a_110243:
    mov dword ptr [rsp + 0x148], 0x25e8bf
a_11024e:
    mov qword ptr [rsp + 0x188], 0x1dc290
a_11025a:
    mov qword ptr [rsp + 0x150], 0x48da70
a_110266:
    mov dword ptr [rsp + 0x180], 0x62d5f0
a_110271:
    mov dword ptr [rsp + 0x6c], 0x82f0
a_110279:
    mov qword ptr [rsp + 0x48], 0x187300
a_110282:
    mov qword ptr [rsp + 0x50], 0xedb6b1
a_11028b:
    mov byte ptr [rsp + 0x68], 5
a_110290:
    call a_105fe7
a_110295:
    movabs rax, 0x10c4e60010c4cb
a_11029f:
    lea rdi, [rsp + 0xa0]
a_1102a7:
    mov qword ptr [rsp + 0x70], rax
a_1102ac:
    movabs rax, 0x84d08000168d20
a_1102b6:
    mov qword ptr [rsp + 0x78], rax
a_1102bb:
    movabs rax, 0xa236a00089c1e2
a_1102c5:
    mov qword ptr [rsp + 0x80], rax
a_1102cd:
    movabs rax, 0x24297800168d4a
a_1102d7:
    mov qword ptr [rsp + 0x88], rax
a_1102df:
    movabs rax, 0xa236ca0084d0aa
a_1102e9:
    mov qword ptr [rsp + 0x90], rax
a_1102f1:
    lea rsi, [rip + d_19aaf6]
a_1102f8:
    movabs rax, 0x3d1a2f0031c503
a_110302:
    mov edx, 8
a_110307:
    mov qword ptr [rsp + 0x98], rax
a_11030f:
    mov byte ptr [rsp + 0xb0], 8
a_110317:
    call a_105fe7
a_11031c:
    movabs rax, 0x60761d00a0c681
a_110326:
    mov dword ptr [rsp + 0xb4], 0xfc62b1
a_110331:
    mov qword ptr [rsp + 0xb8], rax
a_110339:
    movabs rax, 0xcf3f60072d669
a_110343:
    mov qword ptr [rsp + 0xc0], rax
a_11034b:
    movabs rax, 0x3c028000da7540
a_110355:
    mov qword ptr [rsp + 0xc8], rax
a_11035d:
    movabs rax, 0x7fa7a0003c2970
a_110367:
    mov qword ptr [rsp + 0xd0], rax
a_11036f:
    movabs rax, 0x133480006da030
a_110379:
    mov qword ptr [rsp + 0xd8], rax
a_110381:
    movabs rax, 0x3c02e700133570
a_11038b:
    mov qword ptr [rsp + 0xe0], rax
a_110393:
    movabs rax, 0x8d4200008d420
a_11039d:
    mov qword ptr [rsp + 0x190], rax
a_1103a5:
    movabs rax, 0x135d00008d830
a_1103af:
    mov qword ptr [rsp + 0x198], rax
a_1103b7:
    movabs rax, 0x141000001f920
a_1103c1:
    mov qword ptr [rsp + 0x1a0], rax
a_1103c9:
    movabs rax, 0x10270000135f0
a_1103d3:
    mov qword ptr [rsp + 0x1a8], rax
a_1103db:
    movabs rax, 0x13a1000014120
a_1103e5:
    mov qword ptr [rsp + 0x1b0], rax
a_1103ed:
    movabs rax, 0x1454000009f60
a_1103f7:
    mov qword ptr [rsp + 0x1b8], rax
a_1103ff:
    movabs rax, 0xe85000013ab0
a_110409:
    mov qword ptr [rsp + 0x1c0], rax
a_110411:
    mov rdi, r12
a_110414:
    mov dword ptr [rsp + 0x1c8], 0x145e0
a_11041f:
    mov rsi, rbx
a_110422:
    mov ecx, 0x72
a_110427:
    mov rax, r12
a_11042a:
    .byte 0xf3, 0xa5
a_11042c:
    add rsp, 0x1d8
a_110433:
    pop rbx
a_110434:
    pop r12
a_110436:
    ret
