/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10ba3d, "ax"
    .globl f_sub_10ba3d
f_sub_10ba3d:
    .globl a_10ba3d
a_10ba3d:
    endbr64
a_10ba41:
    movabs rdx, 0x2e07c0000001c0
a_10ba4b:
    movabs rcx, 0x97e000009520
a_10ba55:
    movabs rsi, 0x2bd850000096e0
a_10ba5f:
    mov qword ptr [rdi], rdx
a_10ba62:
    mov qword ptr [rdi + 8], rcx
a_10ba66:
    movabs rdx, 0x394d80001fa500
a_10ba70:
    mov qword ptr [rdi + 0x10], rsi
a_10ba74:
    movabs rcx, 0x36b5a000466540
a_10ba7e:
    movabs rsi, 0x4c6c000140590
a_10ba88:
    mov rax, rdi
a_10ba8b:
    mov qword ptr [rdi + 0x18], rdx
a_10ba8f:
    movabs rdx, 0x2f7b20003a2850
a_10ba99:
    mov qword ptr [rdi + 0x20], rcx
a_10ba9d:
    movabs rcx, 0x2f7b70002f8160
a_10baa7:
    mov qword ptr [rdi + 0x28], rsi
a_10baab:
    movabs rdi, 0xa3a00000a3840
a_10bab5:
    movabs rsi, 0x2fc980002fa620
a_10babf:
    mov qword ptr [rax + 0x30], rdi
a_10bac3:
    mov qword ptr [rax + 0x38], rdx
a_10bac7:
    movabs rdi, 0x2f8d20002fabe0
a_10bad1:
    mov qword ptr [rax + 0x40], rcx
a_10bad5:
    movabs rdx, 0x2f7a40002f79d0
a_10badf:
    mov qword ptr [rax + 0x48], rsi
a_10bae3:
    movabs rcx, 0x1e03a000366a10
a_10baed:
    movabs rsi, 0x2244c0001e0460
a_10baf7:
    mov qword ptr [rax + 0x50], rdi
a_10bafb:
    mov qword ptr [rax + 0x58], rdx
a_10baff:
    movabs rdi, 0x2bdef00021d010
a_10bb09:
    mov qword ptr [rax + 0x60], rcx
a_10bb0d:
    movabs rdx, 0x3c6e70002bd950
a_10bb17:
    mov qword ptr [rax + 0x68], rsi
a_10bb1b:
    movabs rcx, 0x2e0ac0003a8db0
a_10bb25:
    movabs rsi, 0xf00a0002e0a00
a_10bb2f:
    mov qword ptr [rax + 0x70], rdi
a_10bb33:
    mov qword ptr [rax + 0x78], rdx
a_10bb37:
    movabs rdi, 0x627270001f9100
a_10bb41:
    mov qword ptr [rax + 0x80], rcx
a_10bb48:
    movabs rdx, 0x3418a00021bfc0
a_10bb52:
    mov qword ptr [rax + 0x88], rsi
a_10bb59:
    movabs rcx, 0x62bbc000341ad0
a_10bb63:
    movabs rsi, 0x62b7900062bf00
a_10bb6d:
    mov qword ptr [rax + 0x90], rdi
a_10bb74:
    mov qword ptr [rax + 0x98], rdx
a_10bb7b:
    movabs rdi, 0x6252d00061cb30
a_10bb85:
    mov qword ptr [rax + 0xa0], rcx
a_10bb8c:
    movabs rdx, 0x6404b00063dba0
a_10bb96:
    mov qword ptr [rax + 0xa8], rsi
a_10bb9d:
    movabs rcx, 0x63e7300063d360
a_10bba7:
    movabs rsi, 0x3b38e0006304f0
a_10bbb1:
    mov qword ptr [rax + 0xb0], rdi
a_10bbb8:
    mov qword ptr [rax + 0xb8], rdx
a_10bbbf:
    movabs rdi, 0x1d49a0001d3c30
a_10bbc9:
    mov qword ptr [rax + 0xc0], rcx
a_10bbd0:
    movabs rdx, 0x1d4480001d4890
a_10bbda:
    mov qword ptr [rax + 0xc8], rsi
a_10bbe1:
    movabs rcx, 0x22d1f30004704f0
a_10bbeb:
    movabs rsi, 0x638e40001da3a0
a_10bbf5:
    mov qword ptr [rax + 0xd0], rdi
a_10bbfc:
    mov qword ptr [rax + 0xd8], rdx
a_10bc03:
    movabs rdi, 0x1520d0001a47f90
a_10bc0d:
    mov qword ptr [rax + 0xe0], rcx
a_10bc14:
    movabs rdx, 0x111fa18022d1d50
a_10bc1e:
    mov qword ptr [rax + 0xe8], rsi
a_10bc25:
    movabs rcx, 0x1b2853802136e90
a_10bc2f:
    movabs rsi, 0x26542c001102b70
a_10bc39:
    mov qword ptr [rax + 0xf0], rdi
a_10bc40:
    mov qword ptr [rax + 0xf8], rdx
a_10bc47:
    movabs rdi, 0x21d278c0153d6c8
a_10bc51:
    mov qword ptr [rax + 0x100], rcx
a_10bc58:
    movabs rdx, 0x2647350000250be
a_10bc62:
    mov qword ptr [rax + 0x108], rsi
a_10bc69:
    movabs rcx, 0x26680400265c080
a_10bc73:
    movabs rsi, 0x266c00002668050
a_10bc7d:
    mov qword ptr [rax + 0x110], rdi
a_10bc84:
    mov qword ptr [rax + 0x118], rdx
a_10bc8b:
    mov qword ptr [rax + 0x120], rcx
a_10bc92:
    mov qword ptr [rax + 0x128], rsi
a_10bc99:
    mov dword ptr [rax + 0x130], 0x266c808
a_10bca3:
    ret
