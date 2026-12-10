/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10cf2d, "ax"
    .globl f_sub_10cf2d
f_sub_10cf2d:
    .globl a_10cf2d
a_10cf2d:
    endbr64
a_10cf31:
    push r12
a_10cf33:
    push rbx
a_10cf34:
    sub rsp, 0x1d8
a_10cf3b:
    movabs rax, 0x508d5c00507b09
a_10cf45:
    mov qword ptr [rsp + 0xe8], rax
a_10cf4d:
    movabs rax, 0x66aeb0006a8eb0
a_10cf57:
    mov qword ptr [rsp + 0xf0], rax
a_10cf5f:
    movabs rax, 0x1d895a0066aee0
a_10cf69:
    mov qword ptr [rsp + 0xf8], rax
a_10cf71:
    movabs rax, 0x8b4890000001c7e9
a_10cf7b:
    mov qword ptr [rsp + 0x100], rax
a_10cf83:
    mov eax, 0x90c3c031
a_10cf88:
    mov qword ptr [rsp + 0x110], rax
a_10cf90:
    movabs rax, 0x233c5000233c40
a_10cf9a:
    mov qword ptr [rsp + 0x128], rax
a_10cfa2:
    movabs rax, 0x3c17f7000ad2e4
a_10cfac:
    mov qword ptr [rsp + 0x130], rax
a_10cfb4:
    movabs rax, 0x3c1702003c1803
a_10cfbe:
    mov qword ptr [rsp + 0x138], rax
a_10cfc6:
    movabs rax, 0x3c1ca3003c170e
a_10cfd0:
    mov qword ptr [rsp + 0x140], rax
a_10cfd8:
    movabs rax, 0x65930f006591bc
a_10cfe2:
    mov qword ptr [rsp + 0x10], rax
a_10cfe7:
    movabs rax, 0x65a75800659ac6
a_10cff1:
    mov qword ptr [rsp + 0x18], rax
a_10cff6:
    movabs rax, 0x6615710066092a
a_10d000:
    mov qword ptr [rsp + 0x20], rax
a_10d005:
    movabs rax, 0x64aa3d00646ea5
a_10d00f:
    mov qword ptr [rsp + 0x28], rax
a_10d014:
    movabs rax, 0x66a31300669500
a_10d01e:
    mov qword ptr [rsp + 0x30], rax
a_10d023:
    movabs rax, 0x6ce141006cdf15
a_10d02d:
    mov qword ptr [rsp + 0x38], rax
a_10d032:
    movabs rax, 0x784120003cece1
a_10d03c:
    mov qword ptr [rsp + 0x158], rax
a_10d044:
    movabs rax, 0x2d265600233bd0
a_10d04e:
    mov qword ptr [rsp + 0x160], rax
a_10d056:
    movabs rax, 0x3cbbe9003cbbe0
a_10d060:
    mov qword ptr [rsp + 0x168], rax
a_10d068:
    movabs rax, 0x654c75003cbbf2
a_10d072:
    mov r12, rdi
a_10d075:
    mov qword ptr [rsp + 0x170], rax
a_10d07d:
    lea rdi, [rsp + 0x58]
a_10d082:
    movabs rax, 0x63cdb000654c8b
a_10d08c:
    mov edx, 5
a_10d091:
    lea rsi, [rip + d_19aa78]
a_10d098:
    mov qword ptr [rsp + 0x178], rax
a_10d0a0:
    lea rbx, [rsp + 8]
a_10d0a5:
    mov dword ptr [rsp + 0x108], 0x41a2d0
a_10d0b0:
    mov dword ptr [rsp + 0x148], 0x3c1caf
a_10d0bb:
    mov qword ptr [rsp + 0x188], 0x394690
a_10d0c7:
    mov qword ptr [rsp + 0x150], 0x4aa310
a_10d0d3:
    mov dword ptr [rsp + 0x180], 0x63cc90
a_10d0de:
    mov dword ptr [rsp + 0x6c], 0x84e0
a_10d0e6:
    mov qword ptr [rsp + 0x48], 0x1a0900
a_10d0ef:
    mov qword ptr [rsp + 0x50], 0xec8291
a_10d0f8:
    mov byte ptr [rsp + 0x68], 5
a_10d0fd:
    call a_105fe7
a_10d102:
    movabs rax, 0x10c6ef0010c6d4
a_10d10c:
    lea rdi, [rsp + 0xa0]
a_10d114:
    mov qword ptr [rsp + 0x70], rax
a_10d119:
    movabs rax, 0x8355a200189602
a_10d123:
    mov qword ptr [rsp + 0x78], rax
a_10d128:
    movabs rax, 0xa12af2008803f2
a_10d132:
    mov qword ptr [rsp + 0x80], rax
a_10d13a:
    movabs rax, 0x25410700189630
a_10d144:
    mov qword ptr [rsp + 0x88], rax
a_10d14c:
    movabs rax, 0xa12b20008355d0
a_10d156:
    mov qword ptr [rsp + 0x90], rax
a_10d15e:
    lea rsi, [rip + d_19aa7e]
a_10d165:
    movabs rax, 0x3efcf00033943e
a_10d16f:
    mov edx, 8
a_10d174:
    mov qword ptr [rsp + 0x98], rax
a_10d17c:
    mov byte ptr [rsp + 0xb0], 8
a_10d184:
    call a_105fe7
a_10d189:
    movabs rax, 0x606a0d009fb270
a_10d193:
    mov dword ptr [rsp + 0xb4], 0xfd2b51
a_10d19e:
    mov qword ptr [rsp + 0xb8], rax
a_10d1a6:
    movabs rax, 0xdd2a600726829
a_10d1b0:
    mov qword ptr [rsp + 0xc0], rax
a_10d1b8:
    movabs rax, 0x3db69000dddcb0
a_10d1c2:
    mov qword ptr [rsp + 0xc8], rax
a_10d1ca:
    movabs rax, 0x7ea100003decc0
a_10d1d4:
    mov qword ptr [rsp + 0xd0], rax
a_10d1dc:
    movabs rax, 0x149afd006d3d20
a_10d1e6:
    mov qword ptr [rsp + 0xd8], rax
a_10d1ee:
    movabs rax, 0x3db6f800149bf0
a_10d1f8:
    mov qword ptr [rsp + 0xe0], rax
a_10d200:
    movabs rax, 0x43542000435420
a_10d20a:
    mov qword ptr [rsp + 0x190], rax
a_10d212:
    movabs rax, 0x13a4000435830
a_10d21c:
    mov qword ptr [rsp + 0x198], rax
a_10d224:
    movabs rax, 0x145700001fd20
a_10d22e:
    mov qword ptr [rsp + 0x1a0], rax
a_10d236:
    movabs rax, 0x1054000013a60
a_10d240:
    mov qword ptr [rsp + 0x1a8], rax
a_10d248:
    movabs rax, 0x13e8000014590
a_10d252:
    mov qword ptr [rsp + 0x1b0], rax
a_10d25a:
    movabs rax, 0x149b00000a0f0
a_10d264:
    mov qword ptr [rsp + 0x1b8], rax
a_10d26c:
    movabs rax, 0xeac000013f20
a_10d276:
    mov qword ptr [rsp + 0x1c0], rax
a_10d27e:
    mov rdi, r12
a_10d281:
    mov dword ptr [rsp + 0x1c8], 0x14a50
a_10d28c:
    mov rsi, rbx
a_10d28f:
    mov ecx, 0x72
a_10d294:
    mov rax, r12
a_10d297:
    .byte 0xf3, 0xa5
a_10d299:
    add rsp, 0x1d8
a_10d2a0:
    pop rbx
a_10d2a1:
    pop r12
a_10d2a3:
    ret
