/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10adcd, "ax"
    .globl f_sub_10adcd
f_sub_10adcd:
    .globl a_10adcd
a_10adcd:
    endbr64
a_10add1:
    movabs rdx, 0x2e0460000001c0
a_10addb:
    movabs rcx, 0x97e000009520
a_10ade5:
    movabs rsi, 0x2bd500000096e0
a_10adef:
    mov qword ptr [rdi], rdx
a_10adf2:
    mov qword ptr [rdi + 8], rcx
a_10adf6:
    movabs rdx, 0x3946d0001fa1c0
a_10ae00:
    mov qword ptr [rdi + 0x10], rsi
a_10ae04:
    movabs rcx, 0x36aef000465e90
a_10ae0e:
    movabs rsi, 0x4c6c000140290
a_10ae18:
    mov rax, rdi
a_10ae1b:
    mov qword ptr [rdi + 0x18], rdx
a_10ae1f:
    movabs rdx, 0x2f7470003a21a0
a_10ae29:
    mov qword ptr [rdi + 0x20], rcx
a_10ae2d:
    movabs rcx, 0x2f74c0002f7ab0
a_10ae37:
    mov qword ptr [rdi + 0x28], rsi
a_10ae3b:
    movabs rdi, 0xa3a00000a3840
a_10ae45:
    movabs rsi, 0x2fc2d0002f9f70
a_10ae4f:
    mov qword ptr [rax + 0x30], rdi
a_10ae53:
    mov qword ptr [rax + 0x38], rdx
a_10ae57:
    movabs rdi, 0x2f8670002fa530
a_10ae61:
    mov qword ptr [rax + 0x40], rcx
a_10ae65:
    movabs rdx, 0x2f7390002f7320
a_10ae6f:
    mov qword ptr [rax + 0x48], rsi
a_10ae73:
    movabs rcx, 0x1e006000366360
a_10ae7d:
    movabs rsi, 0x224190001e0120
a_10ae87:
    mov qword ptr [rax + 0x50], rdi
a_10ae8b:
    mov qword ptr [rax + 0x58], rdx
a_10ae8f:
    movabs rdi, 0x2bdba00021ccd0
a_10ae99:
    mov qword ptr [rax + 0x60], rcx
a_10ae9d:
    movabs rdx, 0x3c67c0002bd600
a_10aea7:
    mov qword ptr [rax + 0x68], rsi
a_10aeab:
    movabs rcx, 0x2e0760003a8700
a_10aeb5:
    movabs rsi, 0xf0060002e06a0
a_10aebf:
    mov qword ptr [rax + 0x70], rdi
a_10aec3:
    mov qword ptr [rax + 0x78], rdx
a_10aec7:
    movabs rdi, 0x626bb0001f8dc0
a_10aed1:
    mov qword ptr [rax + 0x80], rcx
a_10aed8:
    movabs rdx, 0x3411f00021bc80
a_10aee2:
    mov qword ptr [rax + 0x88], rsi
a_10aee9:
    movabs rcx, 0x62b50000341420
a_10aef3:
    movabs rsi, 0x62b0d00062b840
a_10aefd:
    mov qword ptr [rax + 0x90], rdi
a_10af04:
    mov qword ptr [rax + 0x98], rdx
a_10af0b:
    movabs rdi, 0x624c100061c470
a_10af15:
    mov qword ptr [rax + 0xa0], rcx
a_10af1c:
    movabs rdx, 0x63fdf00063d4e0
a_10af26:
    mov qword ptr [rax + 0xa8], rsi
a_10af2d:
    movabs rcx, 0x63e0700063cca0
a_10af37:
    movabs rsi, 0x3b32300062fe30
a_10af41:
    mov qword ptr [rax + 0xb0], rdi
a_10af48:
    mov qword ptr [rax + 0xb8], rdx
a_10af4f:
    movabs rdi, 0x1d4660001d38f0
a_10af59:
    mov qword ptr [rax + 0xc0], rcx
a_10af60:
    movabs rdx, 0x1d4140001d4550
a_10af6a:
    mov qword ptr [rax + 0xc8], rsi
a_10af71:
    movabs rcx, 0x22d1f300046fe40
a_10af7b:
    movabs rsi, 0x638780001d9ff0
a_10af85:
    mov qword ptr [rax + 0xd0], rdi
a_10af8c:
    mov qword ptr [rax + 0xd8], rdx
a_10af93:
    movabs rdi, 0x1520d0001a47f40
a_10af9d:
    mov qword ptr [rax + 0xe0], rcx
a_10afa4:
    movabs rdx, 0x111fa18022d1d50
a_10afae:
    mov qword ptr [rax + 0xe8], rsi
a_10afb5:
    movabs rcx, 0x1b2853802136e90
a_10afbf:
    movabs rsi, 0x26542c001102b70
a_10afc9:
    mov qword ptr [rax + 0xf0], rdi
a_10afd0:
    mov qword ptr [rax + 0xf8], rdx
a_10afd7:
    movabs rdi, 0x21d278c0153d6c8
a_10afe1:
    mov qword ptr [rax + 0x100], rcx
a_10afe8:
    movabs rdx, 0x264735000047b31
a_10aff2:
    mov qword ptr [rax + 0x108], rsi
a_10aff9:
    movabs rcx, 0x26680400265c080
a_10b003:
    movabs rsi, 0x266c00002668050
a_10b00d:
    mov qword ptr [rax + 0x110], rdi
a_10b014:
    mov qword ptr [rax + 0x118], rdx
a_10b01b:
    mov qword ptr [rax + 0x120], rcx
a_10b022:
    mov qword ptr [rax + 0x128], rsi
a_10b029:
    mov dword ptr [rax + 0x130], 0x266c808
a_10b033:
    ret
