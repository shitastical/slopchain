/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10976d, "ax"
    .globl f_sub_10976d
f_sub_10976d:
    .globl a_10976d
a_10976d:
    endbr64
a_109771:
    push r12
a_109773:
    push rbx
a_109774:
    sub rsp, 0x1d8
a_10977b:
    movabs rax, 0x4e980e004e8748
a_109785:
    mov qword ptr [rsp + 0xe8], rax
a_10978d:
    movabs rax, 0x64eb300069d9a0
a_109797:
    mov qword ptr [rsp + 0xf0], rax
a_10979f:
    movabs rax, 0x1b77180064eb60
a_1097a9:
    mov qword ptr [rsp + 0xf8], rax
a_1097b1:
    mov eax, 0x90c3c031
a_1097b6:
    mov qword ptr [rsp + 0x110], rax
a_1097be:
    movabs rax, 0x1b76b3001b76a3
a_1097c8:
    mov qword ptr [rsp + 0x118], rax
a_1097d0:
    movabs rax, 0x2fc0ec001b76d3
a_1097da:
    mov qword ptr [rsp + 0x120], rax
a_1097e2:
    movabs rax, 0x3b2d60003b2d40
a_1097ec:
    mov qword ptr [rsp + 0x128], rax
a_1097f4:
    movabs rax, 0x2bd6c7001fc441
a_1097fe:
    mov qword ptr [rsp + 0x130], rax
a_109806:
    movabs rax, 0x2bd5d2002bd6d3
a_109810:
    mov qword ptr [rsp + 0x138], rax
a_109818:
    movabs rax, 0x2bdb73002bd5de
a_109822:
    mov qword ptr [rsp + 0x140], rax
a_10982a:
    movabs rax, 0x6420de00641f8c
a_109834:
    mov qword ptr [rsp + 0x10], rax
a_109839:
    movabs rax, 0x64355900642876
a_109843:
    mov qword ptr [rsp + 0x18], rax
a_109848:
    movabs rax, 0x640bc80063ff8d
a_109852:
    mov qword ptr [rsp + 0x20], rax
a_109857:
    movabs rax, 0x62c1ed006247e5
a_109861:
    mov qword ptr [rsp + 0x28], rax
a_109866:
    movabs rax, 0x64d2ae0064c4e0
a_109870:
    mov qword ptr [rsp + 0x30], rax
a_109875:
    movabs rax, 0x6a2fca006a2d99
a_10987f:
    mov qword ptr [rsp + 0x38], rax
a_109884:
    movabs rax, 0x76b7f000477c54
a_10988e:
    mov qword ptr [rsp + 0x158], rax
a_109896:
    movabs rax, 0x30f66003b2cd0
a_1098a0:
    mov qword ptr [rsp + 0x160], rax
a_1098a8:
    movabs rax, 0x474bbe00474bb5
a_1098b2:
    mov qword ptr [rsp + 0x168], rax
a_1098ba:
    movabs rax, 0x6382e500474bc7
a_1098c4:
    mov r12, rdi
a_1098c7:
    mov qword ptr [rsp + 0x170], rax
a_1098cf:
    lea rdi, [rsp + 0x58]
a_1098d4:
    movabs rax, 0x627fb0006382fb
a_1098de:
    mov edx, 5
a_1098e3:
    lea rsi, [rip + d_19a9f1]
a_1098ea:
    mov qword ptr [rsp + 0x178], rax
a_1098f2:
    lea rbx, [rsp + 8]
a_1098f7:
    mov qword ptr [rsp + 0x100], 0x13ae9
a_109903:
    mov dword ptr [rsp + 0x108], 0x3bd860
a_10990e:
    mov dword ptr [rsp + 0x148], 0x2bdb7f
a_109919:
    mov qword ptr [rsp + 0x188], 0xf1b50
a_109925:
    mov qword ptr [rsp + 0x150], 0x48d000
a_109931:
    mov dword ptr [rsp + 0x180], 0x627e90
a_10993c:
    mov dword ptr [rsp + 0x6c], 0x82a0
a_109944:
    mov qword ptr [rsp + 0x48], 0x18b310
a_10994d:
    mov qword ptr [rsp + 0x50], 0xec7012
a_109956:
    mov byte ptr [rsp + 0x68], 5
a_10995b:
    call a_105fe7
a_109960:
    movabs rax, 0xed210000ed1f5
a_10996a:
    lea rdi, [rsp + 0xa0]
a_109972:
    mov qword ptr [rsp + 0x70], rax
a_109977:
    movabs rax, 0x8737540016f5a4
a_109981:
    mov qword ptr [rsp + 0x78], rax
a_109986:
    movabs rax, 0xa27304008c3a52
a_109990:
    mov qword ptr [rsp + 0x80], rax
a_109998:
    movabs rax, 0x24e14c0016f5d2
a_1099a2:
    mov qword ptr [rsp + 0x88], rax
a_1099aa:
    movabs rax, 0xa2733200873782
a_1099b4:
    mov qword ptr [rsp + 0x90], rax
a_1099bc:
    lea rsi, [rip + d_19a9f7]
a_1099c3:
    movabs rax, 0x3de23f003233b0
a_1099cd:
    mov edx, 8
a_1099d2:
    mov qword ptr [rsp + 0x98], rax
a_1099da:
    mov byte ptr [rsp + 0xb0], 8
a_1099e2:
    call a_105fe7
a_1099e7:
    movabs rax, 0x61475d00a10851
a_1099f1:
    mov dword ptr [rsp + 0xb4], 0xfcfdf9
a_1099fc:
    mov qword ptr [rsp + 0xb8], rax
a_109a04:
    movabs rax, 0xd22160074ccc9
a_109a0e:
    mov qword ptr [rsp + 0xc0], rax
a_109a16:
    movabs rax, 0x3ca50000dae610
a_109a20:
    mov qword ptr [rsp + 0xc8], rax
a_109a28:
    movabs rax, 0x8238f0003cd7b0
a_109a32:
    mov qword ptr [rsp + 0xd0], rax
a_109a3a:
    movabs rax, 0x3ca567001389a0
a_109a44:
    mov qword ptr [rsp + 0xe0], rax
a_109a4c:
    movabs rax, 0x8e4300008e430
a_109a56:
    mov qword ptr [rsp + 0x190], rax
a_109a5e:
    movabs rax, 0x134a00008e830
a_109a68:
    mov qword ptr [rsp + 0x198], rax
a_109a70:
    movabs rax, 0x1401000007a00
a_109a7a:
    mov qword ptr [rsp + 0x1a0], rax
a_109a82:
    movabs rax, 0xeda0000134c0
a_109a8c:
    mov qword ptr [rsp + 0x1a8], rax
a_109a94:
    movabs rax, 0x138e000014030
a_109a9e:
    mov qword ptr [rsp + 0x1b0], rax
a_109aa6:
    movabs rax, 0x1445000009700
a_109ab0:
    mov qword ptr [rsp + 0x1b8], rax
a_109ab8:
    movabs rax, 0xa62000013980
a_109ac2:
    mov qword ptr [rsp + 0x1c0], rax
a_109aca:
    mov rdi, r12
a_109acd:
    mov qword ptr [rsp + 0xd8], 0x6ef9e0
a_109ad9:
    mov rsi, rbx
a_109adc:
    mov dword ptr [rsp + 0x1c8], 0x144f0
a_109ae7:
    mov ecx, 0x72
a_109aec:
    mov rax, r12
a_109aef:
    .byte 0xf3, 0xa5
a_109af1:
    add rsp, 0x1d8
a_109af8:
    pop rbx
a_109af9:
    pop r12
a_109afb:
    ret
