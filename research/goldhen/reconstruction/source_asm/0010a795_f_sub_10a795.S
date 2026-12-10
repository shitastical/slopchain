/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10a795, "ax"
    .globl f_sub_10a795
f_sub_10a795:
    .globl a_10a795
a_10a795:
    endbr64
a_10a799:
    movabs rdx, 0x2e0450000001c0
a_10a7a3:
    movabs rcx, 0x97e000009520
a_10a7ad:
    movabs rsi, 0x2bd4f0000096e0
a_10a7b7:
    mov qword ptr [rdi], rdx
a_10a7ba:
    mov qword ptr [rdi + 8], rcx
a_10a7be:
    movabs rdx, 0x394310001fa1b0
a_10a7c8:
    mov qword ptr [rdi + 0x10], rsi
a_10a7cc:
    movabs rcx, 0x36aba000465a50
a_10a7d6:
    movabs rsi, 0x4c6c000140290
a_10a7e0:
    mov rax, rdi
a_10a7e3:
    mov qword ptr [rdi + 0x18], rdx
a_10a7e7:
    movabs rdx, 0x2f7120003a1de0
a_10a7f1:
    mov qword ptr [rdi + 0x20], rcx
a_10a7f5:
    movabs rcx, 0x2f7170002f7760
a_10a7ff:
    mov qword ptr [rdi + 0x28], rsi
a_10a803:
    movabs rdi, 0xa3a00000a3840
a_10a80d:
    movabs rsi, 0x2fbf80002f9c20
a_10a817:
    mov qword ptr [rax + 0x30], rdi
a_10a81b:
    mov qword ptr [rax + 0x38], rdx
a_10a81f:
    movabs rdi, 0x2f8320002fa1e0
a_10a829:
    mov qword ptr [rax + 0x40], rcx
a_10a82d:
    movabs rdx, 0x2f7040002f6fd0
a_10a837:
    mov qword ptr [rax + 0x48], rsi
a_10a83b:
    movabs rcx, 0x1e005000366010
a_10a845:
    movabs rsi, 0x224180001e0110
a_10a84f:
    mov qword ptr [rax + 0x50], rdi
a_10a853:
    mov qword ptr [rax + 0x58], rdx
a_10a857:
    movabs rdi, 0x2bdb900021ccc0
a_10a861:
    mov qword ptr [rax + 0x60], rcx
a_10a865:
    movabs rdx, 0x3c6380002bd5f0
a_10a86f:
    mov qword ptr [rax + 0x68], rsi
a_10a873:
    movabs rcx, 0x2e0750003a82c0
a_10a87d:
    movabs rsi, 0xf0060002e0690
a_10a887:
    mov qword ptr [rax + 0x70], rdi
a_10a88b:
    mov qword ptr [rax + 0x78], rdx
a_10a88f:
    movabs rdi, 0x626770001f8db0
a_10a899:
    mov qword ptr [rax + 0x80], rcx
a_10a8a0:
    movabs rdx, 0x340ea00021bc70
a_10a8aa:
    mov qword ptr [rax + 0x88], rsi
a_10a8b1:
    movabs rcx, 0x62b0c0003410d0
a_10a8bb:
    movabs rsi, 0x62ac900062b400
a_10a8c5:
    mov qword ptr [rax + 0x90], rdi
a_10a8cc:
    mov qword ptr [rax + 0x98], rdx
a_10a8d3:
    movabs rdi, 0x6247d00061c030
a_10a8dd:
    mov qword ptr [rax + 0xa0], rcx
a_10a8e4:
    movabs rdx, 0x63f9b00063d0a0
a_10a8ee:
    mov qword ptr [rax + 0xa8], rsi
a_10a8f5:
    movabs rcx, 0x63dc300063c860
a_10a8ff:
    movabs rsi, 0x3b2df00062f9f0
a_10a909:
    mov qword ptr [rax + 0xb0], rdi
a_10a910:
    mov qword ptr [rax + 0xb8], rdx
a_10a917:
    movabs rdi, 0x1d4650001d38e0
a_10a921:
    mov qword ptr [rax + 0xc0], rcx
a_10a928:
    movabs rdx, 0x1d4130001d4540
a_10a932:
    mov qword ptr [rax + 0xc8], rsi
a_10a939:
    movabs rcx, 0x22d1f300046fa00
a_10a943:
    movabs rsi, 0x638340001da050
a_10a94d:
    mov qword ptr [rax + 0xd0], rdi
a_10a954:
    mov qword ptr [rax + 0xd8], rdx
a_10a95b:
    movabs rdi, 0x1520d0001a47f40
a_10a965:
    mov qword ptr [rax + 0xe0], rcx
a_10a96c:
    movabs rdx, 0x111fa18022d1d50
a_10a976:
    mov qword ptr [rax + 0xe8], rsi
a_10a97d:
    movabs rcx, 0x1b2853802136e90
a_10a987:
    movabs rsi, 0x26542c001102b70
a_10a991:
    mov qword ptr [rax + 0xf0], rdi
a_10a998:
    mov qword ptr [rax + 0xf8], rdx
a_10a99f:
    movabs rdi, 0x21d278c0153d6c8
a_10a9a9:
    mov qword ptr [rax + 0x100], rcx
a_10a9b0:
    movabs rdx, 0x264735000047b31
a_10a9ba:
    mov qword ptr [rax + 0x108], rsi
a_10a9c1:
    movabs rcx, 0x26680400265c080
a_10a9cb:
    movabs rsi, 0x266c00002668050
a_10a9d5:
    mov qword ptr [rax + 0x110], rdi
a_10a9dc:
    mov qword ptr [rax + 0x118], rdx
a_10a9e3:
    mov qword ptr [rax + 0x120], rcx
a_10a9ea:
    mov qword ptr [rax + 0x128], rsi
a_10a9f1:
    mov dword ptr [rax + 0x130], 0x266c808
a_10a9fb:
    ret
