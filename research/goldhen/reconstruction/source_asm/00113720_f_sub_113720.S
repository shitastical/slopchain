/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_113720, "ax"
    .globl f_sub_113720
f_sub_113720:
    .globl a_113720
a_113720:
    endbr64
a_113724:
    push rbx
a_113725:
    mov ebx, edi
a_113727:
    sub rsp, 0x140
a_11372e:
    movzx esi, bx
a_113731:
    lea rdi, [rsp + 0xc]
a_113736:
    call a_106524
a_11373b:
    mov esi, dword ptr [rsp + 0xc]
a_11373f:
    mov eax, 1
a_113744:
    test esi, esi
a_113746:
    .byte 0x0f, 0x84
    .long a_113c2a - . - 4
a_11374c:
    xor eax, eax
a_11374e:
    and ebx, 0xfffffffd
a_113751:
    call a_113604
a_113756:
    mov edx, dword ptr [rsp + 0x10]
a_11375a:
    add rsi, rax
a_11375d:
    mov qword ptr [rip + 0x89234], rsi
a_113764:
    add rdx, rax
a_113767:
    mov qword ptr [rip + 0x89222], rdx
a_11376e:
    mov edx, dword ptr [rsp + 0x14]
a_113772:
    add rdx, rax
a_113775:
    mov qword ptr [rip + 0x8920c], rdx
a_11377c:
    mov edx, dword ptr [rsp + 0x18]
a_113780:
    add rdx, rax
a_113783:
    mov qword ptr [rip + 0x891f6], rdx
a_11378a:
    mov edx, dword ptr [rsp + 0x1c]
a_11378e:
    add rdx, rax
a_113791:
    mov qword ptr [rip + 0x891e0], rdx
a_113798:
    mov edx, dword ptr [rsp + 0x20]
a_11379c:
    add rdx, rax
a_11379f:
    mov qword ptr [rip + 0x891ca], rdx
a_1137a6:
    mov edx, dword ptr [rsp + 0x24]
a_1137aa:
    add rdx, rax
a_1137ad:
    mov qword ptr [rip + 0x891b4], rdx
a_1137b4:
    mov edx, dword ptr [rsp + 0x28]
a_1137b8:
    add rdx, rax
a_1137bb:
    mov qword ptr [rip + 0x8919e], rdx
a_1137c2:
    mov edx, dword ptr [rsp + 0x2c]
a_1137c6:
    add rdx, rax
a_1137c9:
    mov qword ptr [rip + 0x89188], rdx
a_1137d0:
    mov edx, dword ptr [rsp + 0x30]
a_1137d4:
    add rdx, rax
a_1137d7:
    mov qword ptr [rip + 0x89172], rdx
a_1137de:
    mov edx, dword ptr [rsp + 0x34]
a_1137e2:
    add rdx, rax
a_1137e5:
    mov qword ptr [rip + 0x8915c], rdx
a_1137ec:
    mov edx, dword ptr [rsp + 0x38]
a_1137f0:
    add rdx, rax
a_1137f3:
    mov qword ptr [rip + 0x89146], rdx
a_1137fa:
    mov edx, dword ptr [rsp + 0x3c]
a_1137fe:
    add rdx, rax
a_113801:
    mov qword ptr [rip + 0x89130], rdx
a_113808:
    mov edx, dword ptr [rsp + 0x40]
a_11380c:
    add rdx, rax
a_11380f:
    mov qword ptr [rip + 0x8911a], rdx
a_113816:
    mov edx, dword ptr [rsp + 0x44]
a_11381a:
    add rdx, rax
a_11381d:
    mov qword ptr [rip + 0x89104], rdx
a_113824:
    mov edx, dword ptr [rsp + 0x48]
a_113828:
    add rdx, rax
a_11382b:
    mov qword ptr [rip + 0x890ee], rdx
a_113832:
    mov edx, dword ptr [rsp + 0x4c]
a_113836:
    add rdx, rax
a_113839:
    mov qword ptr [rip + 0x890d8], rdx
a_113840:
    mov edx, dword ptr [rsp + 0x50]
a_113844:
    add rdx, rax
a_113847:
    mov qword ptr [rip + 0x890c2], rdx
a_11384e:
    mov edx, dword ptr [rsp + 0x54]
a_113852:
    add rdx, rax
a_113855:
    mov qword ptr [rip + 0x890ac], rdx
a_11385c:
    mov edx, dword ptr [rsp + 0x58]
a_113860:
    add rdx, rax
a_113863:
    mov qword ptr [rip + 0x89096], rdx
a_11386a:
    mov edx, dword ptr [rsp + 0x5c]
a_11386e:
    add rdx, rax
a_113871:
    mov qword ptr [rip + 0x89080], rdx
a_113878:
    mov edx, dword ptr [rsp + 0x60]
a_11387c:
    add rdx, rax
a_11387f:
    mov qword ptr [rip + 0x8906a], rdx
a_113886:
    mov edx, dword ptr [rsp + 0x64]
a_11388a:
    add rdx, rax
a_11388d:
    mov qword ptr [rip + 0x89054], rdx
a_113894:
    mov edx, dword ptr [rsp + 0x68]
a_113898:
    add rdx, rax
a_11389b:
    mov qword ptr [rip + 0x8903e], rdx
a_1138a2:
    mov edx, dword ptr [rsp + 0x6c]
a_1138a6:
    add rdx, rax
a_1138a9:
    mov qword ptr [rip + 0x89028], rdx
a_1138b0:
    mov edx, dword ptr [rsp + 0x70]
a_1138b4:
    add rdx, rax
a_1138b7:
    mov qword ptr [rip + 0x89012], rdx
a_1138be:
    mov edx, dword ptr [rsp + 0x74]
a_1138c2:
    add rdx, rax
a_1138c5:
    mov qword ptr [rip + 0x88ffc], rdx
a_1138cc:
    mov edx, dword ptr [rsp + 0x78]
a_1138d0:
    add rdx, rax
a_1138d3:
    cmp bx, 0x1f9
a_1138d8:
    .byte 0x75
    .byte (a_1138e3 - . - 1) & 0xff
a_1138da:
    mov qword ptr [rip + 0x88fdf], rdx
a_1138e1:
    .byte 0xeb
    .byte (a_1138ea - . - 1) & 0xff
a_1138e3:
    mov qword ptr [rip + 0x88fce], rdx
a_1138ea:
    mov edx, dword ptr [rsp + 0x7c]
a_1138ee:
    add rdx, rax
a_1138f1:
    mov qword ptr [rip + 0x88fb8], rdx
a_1138f8:
    mov edx, dword ptr [rsp + 0x80]
a_1138ff:
    add rdx, rax
a_113902:
    mov qword ptr [rip + 0x88f9f], rdx
a_113909:
    mov edx, dword ptr [rsp + 0x84]
a_113910:
    add rdx, rax
a_113913:
    mov qword ptr [rip + 0x88f86], rdx
a_11391a:
    mov edx, dword ptr [rsp + 0x88]
a_113921:
    add rdx, rax
a_113924:
    mov qword ptr [rip + 0x88f6d], rdx
a_11392b:
    mov edx, dword ptr [rsp + 0x8c]
a_113932:
    add rdx, rax
a_113935:
    mov qword ptr [rip + 0x88f54], rdx
a_11393c:
    mov edx, dword ptr [rsp + 0x90]
a_113943:
    add rdx, rax
a_113946:
    mov qword ptr [rip + 0x88f3b], rdx
a_11394d:
    mov edx, dword ptr [rsp + 0x94]
a_113954:
    add rdx, rax
a_113957:
    mov qword ptr [rip + 0x88f22], rdx
a_11395e:
    mov edx, dword ptr [rsp + 0x98]
a_113965:
    add rdx, rax
a_113968:
    mov qword ptr [rip + 0x88f09], rdx
a_11396f:
    mov edx, dword ptr [rsp + 0x9c]
a_113976:
    add rdx, rax
a_113979:
    mov qword ptr [rip + 0x88ef0], rdx
a_113980:
    mov edx, dword ptr [rsp + 0xa0]
a_113987:
    add rdx, rax
a_11398a:
    mov qword ptr [rip + 0x88ed7], rdx
a_113991:
    mov edx, dword ptr [rsp + 0xa4]
a_113998:
    add rdx, rax
a_11399b:
    mov qword ptr [rip + 0x88ebe], rdx
a_1139a2:
    mov edx, dword ptr [rsp + 0xa8]
a_1139a9:
    add rdx, rax
a_1139ac:
    mov qword ptr [rip + 0x88ea5], rdx
a_1139b3:
    mov edx, dword ptr [rsp + 0xac]
a_1139ba:
    add rdx, rax
a_1139bd:
    mov qword ptr [rip + 0x88e8c], rdx
a_1139c4:
    mov edx, dword ptr [rsp + 0xb0]
a_1139cb:
    add rdx, rax
a_1139ce:
    mov qword ptr [rip + 0x88e73], rdx
a_1139d5:
    mov edx, dword ptr [rsp + 0xb4]
a_1139dc:
    add rdx, rax
a_1139df:
    mov qword ptr [rip + 0x88e5a], rdx
a_1139e6:
    mov edx, dword ptr [rsp + 0xb8]
a_1139ed:
    add rdx, rax
a_1139f0:
    mov qword ptr [rip + 0x88e41], rdx
a_1139f7:
    mov edx, dword ptr [rsp + 0xbc]
a_1139fe:
    add rdx, rax
a_113a01:
    mov qword ptr [rip + 0x88e28], rdx
a_113a08:
    mov edx, dword ptr [rsp + 0xc0]
a_113a0f:
    add rdx, rax
a_113a12:
    mov qword ptr [rip + 0x88e0f], rdx
a_113a19:
    mov edx, dword ptr [rsp + 0xc4]
a_113a20:
    add rdx, rax
a_113a23:
    mov qword ptr [rip + 0x88df6], rdx
a_113a2a:
    mov edx, dword ptr [rsp + 0xc8]
a_113a31:
    add rdx, rax
a_113a34:
    mov qword ptr [rip + 0x88ddd], rdx
a_113a3b:
    mov edx, dword ptr [rsp + 0xcc]
a_113a42:
    add rdx, rax
a_113a45:
    mov qword ptr [rip + 0x88dc4], rdx
a_113a4c:
    mov edx, dword ptr [rsp + 0xd0]
a_113a53:
    add rdx, rax
a_113a56:
    mov qword ptr [rip + 0x88dab], rdx
a_113a5d:
    mov edx, dword ptr [rsp + 0xd4]
a_113a64:
    add rdx, rax
a_113a67:
    mov qword ptr [rip + 0x88d92], rdx
a_113a6e:
    mov edx, dword ptr [rsp + 0xd8]
a_113a75:
    add rdx, rax
a_113a78:
    mov qword ptr [rip + 0x88d79], rdx
a_113a7f:
    mov edx, dword ptr [rsp + 0xdc]
a_113a86:
    add rdx, rax
a_113a89:
    mov qword ptr [rip + 0x88d60], rdx
a_113a90:
    mov edx, dword ptr [rsp + 0xe0]
a_113a97:
    add rdx, rax
a_113a9a:
    mov qword ptr [rip + 0x88d47], rdx
a_113aa1:
    mov edx, dword ptr [rsp + 0xe4]
a_113aa8:
    add rdx, rax
a_113aab:
    mov qword ptr [rip + 0x88d2e], rdx
a_113ab2:
    mov edx, dword ptr [rsp + 0xe8]
a_113ab9:
    add rdx, rax
a_113abc:
    mov qword ptr [rip + 0x88d15], rdx
a_113ac3:
    mov edx, dword ptr [rsp + 0xec]
a_113aca:
    add rdx, rax
a_113acd:
    mov qword ptr [rip + 0x88cfc], rdx
a_113ad4:
    mov edx, dword ptr [rsp + 0xf0]
a_113adb:
    add rdx, rax
a_113ade:
    mov qword ptr [rip + 0x88ce3], rdx
a_113ae5:
    mov edx, dword ptr [rsp + 0xf4]
a_113aec:
    add rdx, rax
a_113aef:
    mov qword ptr [rip + 0x88cca], rdx
a_113af6:
    mov edx, dword ptr [rsp + 0xf8]
a_113afd:
    add rdx, rax
a_113b00:
    mov qword ptr [rip + 0x88cb1], rdx
a_113b07:
    mov edx, dword ptr [rsp + 0xfc]
a_113b0e:
    add rdx, rax
a_113b11:
    mov qword ptr [rip + 0x88c98], rdx
a_113b18:
    mov edx, dword ptr [rsp + 0x100]
a_113b1f:
    add rdx, rax
a_113b22:
    mov qword ptr [rip + 0x88c7f], rdx
a_113b29:
    mov edx, dword ptr [rsp + 0x104]
a_113b30:
    add rdx, rax
a_113b33:
    mov qword ptr [rip + 0x88c66], rdx
a_113b3a:
    mov edx, dword ptr [rsp + 0x108]
a_113b41:
    add rdx, rax
a_113b44:
    mov qword ptr [rip + 0x88c4d], rdx
a_113b4b:
    mov edx, dword ptr [rsp + 0x10c]
a_113b52:
    add rdx, rax
a_113b55:
    mov qword ptr [rip + 0x88c34], rdx
a_113b5c:
    mov edx, dword ptr [rsp + 0x110]
a_113b63:
    add rdx, rax
a_113b66:
    mov qword ptr [rip + 0x88c1b], rdx
a_113b6d:
    mov edx, dword ptr [rsp + 0x114]
a_113b74:
    add rdx, rax
a_113b77:
    mov qword ptr [rip + 0x88c02], rdx
a_113b7e:
    mov edx, dword ptr [rsp + 0x118]
a_113b85:
    add rdx, rax
a_113b88:
    mov qword ptr [rip + 0x88be9], rdx
a_113b8f:
    mov edx, dword ptr [rsp + 0x11c]
a_113b96:
    add rdx, rax
a_113b99:
    mov qword ptr [rip + 0x88bd0], rdx
a_113ba0:
    mov edx, dword ptr [rsp + 0x120]
a_113ba7:
    add rdx, rax
a_113baa:
    mov qword ptr [rip + 0x88bb7], rdx
a_113bb1:
    mov edx, dword ptr [rsp + 0x124]
a_113bb8:
    add rdx, rax
a_113bbb:
    mov qword ptr [rip + 0x88b9e], rdx
a_113bc2:
    mov edx, dword ptr [rsp + 0x128]
a_113bc9:
    add rdx, rax
a_113bcc:
    mov qword ptr [rip + 0x88b85], rdx
a_113bd3:
    mov edx, dword ptr [rsp + 0x12c]
a_113bda:
    add rdx, rax
a_113bdd:
    mov qword ptr [rip + 0x88b6c], rdx
a_113be4:
    mov edx, dword ptr [rsp + 0x130]
a_113beb:
    add rdx, rax
a_113bee:
    mov qword ptr [rip + 0x88b53], rdx
a_113bf5:
    mov edx, dword ptr [rsp + 0x134]
a_113bfc:
    add rdx, rax
a_113bff:
    mov qword ptr [rip + 0x88b3a], rdx
a_113c06:
    mov edx, dword ptr [rsp + 0x138]
a_113c0d:
    add rdx, rax
a_113c10:
    mov qword ptr [rip + 0x88b21], rdx
a_113c17:
    mov edx, dword ptr [rsp + 0x13c]
a_113c1e:
    add rax, rdx
a_113c21:
    mov qword ptr [rip + 0x88b08], rax
a_113c28:
    xor eax, eax
a_113c2a:
    add rsp, 0x140
a_113c31:
    pop rbx
a_113c32:
    ret
