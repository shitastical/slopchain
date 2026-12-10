/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_110a9e, "ax"
    .globl f_sub_110a9e
f_sub_110a9e:
    .globl a_110a9e
a_110a9e:
    endbr64
a_110aa2:
    movabs rdx, 0x15d570000001c0
a_110aac:
    movabs rcx, 0xb5d00000b5a40
a_110ab6:
    movabs rsi, 0x3a40f0000b5c00
a_110ac0:
    mov qword ptr [rdi], rdx
a_110ac3:
    mov qword ptr [rdi + 8], rcx
a_110ac7:
    movabs rdx, 0x20f280003d6710
a_110ad1:
    mov qword ptr [rdi + 0x10], rsi
a_110ad5:
    movabs rcx, 0x270c40002199a0
a_110adf:
    movabs rsi, 0x3924400027c590
a_110ae9:
    mov rax, rdi
a_110aec:
    mov qword ptr [rdi + 0x18], rdx
a_110af0:
    movabs rdx, 0x1486d00040b420
a_110afa:
    mov qword ptr [rdi + 0x20], rcx
a_110afe:
    movabs rcx, 0x14872000148d10
a_110b08:
    mov qword ptr [rdi + 0x28], rsi
a_110b0c:
    movabs rdi, 0x2bb0d0002baf10
a_110b16:
    movabs rsi, 0x14d5100014b1d0
a_110b20:
    mov qword ptr [rax + 0x30], rdi
a_110b24:
    mov qword ptr [rax + 0x38], rdx
a_110b28:
    movabs rdi, 0x1498d00014b790
a_110b32:
    mov qword ptr [rax + 0x40], rcx
a_110b36:
    movabs rdx, 0x1485f000148580
a_110b40:
    mov qword ptr [rax + 0x48], rsi
a_110b44:
    movabs rcx, 0x81d2000131b50
a_110b4e:
    movabs rsi, 0x1ed3d000081de0
a_110b58:
    mov qword ptr [rax + 0x50], rdi
a_110b5c:
    mov qword ptr [rax + 0x58], rdx
a_110b60:
    movabs rdi, 0x3a479000456420
a_110b6a:
    mov qword ptr [rax + 0x60], rcx
a_110b6e:
    movabs rdx, 0x3cf6d0003a41f0
a_110b78:
    mov qword ptr [rax + 0x68], rsi
a_110b7c:
    movabs rcx, 0x15d87000156e00
a_110b86:
    movabs rsi, 0x1bf100015d7b0
a_110b90:
    mov qword ptr [rax + 0x70], rdi
a_110b94:
    mov qword ptr [rax + 0x78], rdx
a_110b98:
    movabs rdi, 0x6295b000073d90
a_110ba2:
    mov qword ptr [rax + 0x80], rcx
a_110ba9:
    movabs rdx, 0x2639a000487240
a_110bb3:
    mov qword ptr [rax + 0x88], rsi
a_110bba:
    movabs rcx, 0x620d0000263bd0
a_110bc4:
    movabs rsi, 0x6208d000621040
a_110bce:
    mov qword ptr [rax + 0x90], rdi
a_110bd5:
    mov qword ptr [rax + 0x98], rdx
a_110bdc:
    movabs rdi, 0x62ee900061b030
a_110be6:
    mov qword ptr [rax + 0xa0], rcx
a_110bed:
    movabs rdx, 0x640030006421d0
a_110bf7:
    mov qword ptr [rax + 0xa8], rsi
a_110bfe:
    movabs rcx, 0x63e2b000641990
a_110c08:
    movabs rsi, 0x2936900062f8e0
a_110c12:
    mov qword ptr [rax + 0xb0], rdi
a_110c19:
    mov qword ptr [rax + 0xb8], rdx
a_110c20:
    movabs rdi, 0x1138000010610
a_110c2a:
    mov qword ptr [rax + 0xc0], rcx
a_110c31:
    movabs rdx, 0x10e6000011270
a_110c3b:
    mov qword ptr [rax + 0xc8], rsi
a_110c42:
    movabs rcx, 0x1bd77b8000db870
a_110c4c:
    movabs rsi, 0x6380c0001cea20
a_110c56:
    mov qword ptr [rax + 0xd0], rdi
a_110c5d:
    mov qword ptr [rax + 0xd8], rdx
a_110c64:
    movabs rdi, 0x1528ff00153ae88
a_110c6e:
    mov qword ptr [rax + 0xe0], rcx
a_110c75:
    movabs rdx, 0x111a8f001c64228
a_110c7f:
    mov qword ptr [rax + 0xe8], rsi
a_110c86:
    movabs rcx, 0x1bd72d801c66150
a_110c90:
    movabs rsi, 0x264c040010fc5c0
a_110c9a:
    mov qword ptr [rax + 0xf0], rdi
a_110ca1:
    mov qword ptr [rax + 0xf8], rdx
a_110ca8:
    movabs rdi, 0x1c3d48c01583618
a_110cb2:
    mov qword ptr [rax + 0x100], rcx
a_110cb9:
    movabs rdx, 0x2646238000c810d
a_110cc3:
    mov qword ptr [rax + 0x108], rsi
a_110cca:
    movabs rcx, 0x26500780266ca40
a_110cd4:
    movabs rsi, 0x265400002650088
a_110cde:
    mov qword ptr [rax + 0x110], rdi
a_110ce5:
    mov qword ptr [rax + 0x118], rdx
a_110cec:
    mov qword ptr [rax + 0x120], rcx
a_110cf3:
    mov qword ptr [rax + 0x128], rsi
a_110cfa:
    mov dword ptr [rax + 0x130], 0x2654808
a_110d04:
    ret
