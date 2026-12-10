/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105ffe, "ax"
    .globl f_goldhen_offsets_dispatch
f_goldhen_offsets_dispatch:
    .globl a_105ffe
a_105ffe:
    endbr64
a_106002:
    mov eax, esi
a_106004:
    push r12
a_106006:
    and eax, 0xfffffffd
a_106009:
    mov r12, rdi
a_10600c:
    cmp ax, 0x1f9
a_106010:
    .byte 0x75
    .byte (a_10601e - . - 1) & 0xff
a_106012:
    xor eax, eax
a_106014:
    call a_10c92d
a_106019:
    .byte 0xe9
    .long a_10628b - . - 4
a_10601e:
    cmp si, 0x29f
a_106023:
    .byte 0x75
    .byte (a_106031 - . - 1) & 0xff
a_106025:
    xor eax, eax
a_106027:
    call a_10cf2d
a_10602c:
    .byte 0xe9
    .long a_10628b - . - 4
a_106031:
    cmp si, 0x2a0
a_106036:
    .byte 0x75
    .byte (a_106044 - . - 1) & 0xff
a_106038:
    xor eax, eax
a_10603a:
    call a_10d54d
a_10603f:
    .byte 0xe9
    .long a_10628b - . - 4
a_106044:
    lea edx, [rsi - 0x2bc]
a_10604a:
    cmp dx, 2
a_10604e:
    .byte 0x77
    .byte (a_10605c - . - 1) & 0xff
a_106050:
    xor eax, eax
a_106052:
    call a_10db6d
a_106057:
    .byte 0xe9
    .long a_10628b - . - 4
a_10605c:
    cmp si, 0x2ee
a_106061:
    .byte 0x75
    .byte (a_10606f - . - 1) & 0xff
a_106063:
    xor eax, eax
a_106065:
    call a_10e194
a_10606a:
    .byte 0xe9
    .long a_10628b - . - 4
a_10606f:
    cmp si, 0x2ef
a_106074:
    .byte 0x75
    .byte (a_106082 - . - 1) & 0xff
a_106076:
    xor eax, eax
a_106078:
    call a_10e7d8
a_10607d:
    .byte 0xe9
    .long a_10628b - . - 4
a_106082:
    cmp si, 0x2f3
a_106087:
    .byte 0x75
    .byte (a_106095 - . - 1) & 0xff
a_106089:
    xor eax, eax
a_10608b:
    call a_10ee1c
a_106090:
    .byte 0xe9
    .long a_10628b - . - 4
a_106095:
    cmp si, 0x320
a_10609a:
    .byte 0x75
    .byte (a_1060a8 - . - 1) & 0xff
a_10609c:
    xor eax, eax
a_10609e:
    call a_10f443
a_1060a3:
    .byte 0xe9
    .long a_10628b - . - 4
a_1060a8:
    cmp si, 0x321
a_1060ad:
    .byte 0x75
    .byte (a_1060bb - . - 1) & 0xff
a_1060af:
    xor eax, eax
a_1060b1:
    call a_10fa64
a_1060b6:
    .byte 0xe9
    .long a_10628b - . - 4
a_1060bb:
    cmp si, 0x323
a_1060c0:
    .byte 0x75
    .byte (a_1060ce - . - 1) & 0xff
a_1060c2:
    xor eax, eax
a_1060c4:
    call a_1100a2
a_1060c9:
    .byte 0xe9
    .long a_10628b - . - 4
a_1060ce:
    cmp si, 0x352
a_1060d3:
    .byte 0x75
    .byte (a_1060e1 - . - 1) & 0xff
a_1060d5:
    xor eax, eax
a_1060d7:
    call a_1106e0
a_1060dc:
    .byte 0xe9
    .long a_10628b - . - 4
a_1060e1:
    cmp si, 0x354
a_1060e6:
    .byte 0x75
    .byte (a_1060f4 - . - 1) & 0xff
a_1060e8:
    xor eax, eax
a_1060ea:
    call a_110d1e
a_1060ef:
    .byte 0xe9
    .long a_10628b - . - 4
a_1060f4:
    cmp si, 0x384
a_1060f9:
    .byte 0x75
    .byte (a_106107 - . - 1) & 0xff
a_1060fb:
    xor eax, eax
a_1060fd:
    call a_11135c
a_106102:
    .byte 0xe9
    .long a_10628b - . - 4
a_106107:
    cmp si, 0x387
a_10610c:
    .byte 0x75
    .byte (a_10611a - . - 1) & 0xff
a_10610e:
    xor eax, eax
a_106110:
    call a_11197d
a_106115:
    .byte 0xe9
    .long a_10628b - . - 4
a_10611a:
    cmp si, 0x388
a_10611f:
    .byte 0x75
    .byte (a_10612d - . - 1) & 0xff
a_106121:
    xor eax, eax
a_106123:
    call a_111fbb
a_106128:
    .byte 0xe9
    .long a_10628b - . - 4
a_10612d:
    cmp si, 0x3b6
a_106132:
    .byte 0x75
    .byte (a_106140 - . - 1) & 0xff
a_106134:
    xor eax, eax
a_106136:
    call a_1125f9
a_10613b:
    .byte 0xe9
    .long a_10628b - . - 4
a_106140:
    cmp si, 0x3b7
a_106145:
    .byte 0x75
    .byte (a_106153 - . - 1) & 0xff
a_106147:
    xor eax, eax
a_106149:
    call a_112c31
a_10614e:
    .byte 0xe9
    .long a_10628b - . - 4
a_106153:
    cmp si, 0x3c0
a_106158:
    .byte 0x75
    .byte (a_106166 - . - 1) & 0xff
a_10615a:
    xor eax, eax
a_10615c:
    call a_113269
a_106161:
    .byte 0xe9
    .long a_10628b - . - 4
a_106166:
    cmp si, 0x3e8
a_10616b:
    .byte 0x75
    .byte (a_106179 - . - 1) & 0xff
a_10616d:
    xor eax, eax
a_10616f:
    call a_106c2b
a_106174:
    .byte 0xe9
    .long a_10628b - . - 4
a_106179:
    cmp si, 0x3e9
a_10617e:
    .byte 0x75
    .byte (a_10618c - . - 1) & 0xff
a_106180:
    xor eax, eax
a_106182:
    call a_107246
a_106187:
    .byte 0xe9
    .long a_10628b - . - 4
a_10618c:
    cmp si, 0x41a
a_106191:
    .byte 0x75
    .byte (a_10619f - . - 1) & 0xff
a_106193:
    xor eax, eax
a_106195:
    call a_107861
a_10619a:
    .byte 0xe9
    .long a_10628b - . - 4
a_10619f:
    lea edx, [rsi - 0x42e]
a_1061a5:
    cmp dx, 1
a_1061a9:
    .byte 0x77
    .byte (a_1061b7 - . - 1) & 0xff
a_1061ab:
    xor eax, eax
a_1061ad:
    call a_107e93
a_1061b2:
    .byte 0xe9
    .long a_10628b - . - 4
a_1061b7:
    cmp si, 0x44c
a_1061bc:
    .byte 0x75
    .byte (a_1061ca - . - 1) & 0xff
a_1061be:
    xor eax, eax
a_1061c0:
    call a_1084c5
a_1061c5:
    .byte 0xe9
    .long a_10628b - . - 4
a_1061ca:
    cmp si, 0x44e
a_1061cf:
    .byte 0x75
    .byte (a_1061dd - . - 1) & 0xff
a_1061d1:
    xor eax, eax
a_1061d3:
    call a_108afd
a_1061d8:
    .byte 0xe9
    .long a_10628b - . - 4
a_1061dd:
    lea edx, [rsi - 0x47e]
a_1061e3:
    test dx, 0xfffd
a_1061e8:
    .byte 0x75
    .byte (a_1061f6 - . - 1) & 0xff
a_1061ea:
    xor eax, eax
a_1061ec:
    call a_109135
a_1061f1:
    .byte 0xe9
    .long a_10628b - . - 4
a_1061f6:
    cmp ax, 0x4b0
a_1061fa:
    .byte 0x75
    .byte (a_106208 - . - 1) & 0xff
a_1061fc:
    xor eax, eax
a_1061fe:
    call a_10976d
a_106203:
    .byte 0xe9
    .long a_10628b - . - 4
a_106208:
    lea eax, [rsi - 0x4e2]
a_10620e:
    test ax, 0xfffd
a_106212:
    .byte 0x75
    .byte (a_10621d - . - 1) & 0xff
a_106214:
    xor eax, eax
a_106216:
    call a_109da5
a_10621b:
    .byte 0xeb
    .byte (a_10628b - . - 1) & 0xff
a_10621d:
    cmp si, 0x514
a_106222:
    .byte 0x75
    .byte (a_10622d - . - 1) & 0xff
a_106224:
    xor eax, eax
a_106226:
    call a_10a3dd
a_10622b:
    .byte 0xeb
    .byte (a_10628b - . - 1) & 0xff
a_10622d:
    lea eax, [rsi - 0x516]
a_106233:
    test ax, 0xfffd
a_106237:
    .byte 0x75
    .byte (a_106242 - . - 1) & 0xff
a_106239:
    xor eax, eax
a_10623b:
    call a_10aa15
a_106240:
    .byte 0xeb
    .byte (a_10628b - . - 1) & 0xff
a_106242:
    cmp si, 0x546
a_106247:
    .byte 0x75
    .byte (a_106252 - . - 1) & 0xff
a_106249:
    xor eax, eax
a_10624b:
    call a_10b04d
a_106250:
    .byte 0xeb
    .byte (a_10628b - . - 1) & 0xff
a_106252:
    cmp si, 0x548
a_106257:
    .byte 0x75
    .byte (a_106262 - . - 1) & 0xff
a_106259:
    xor eax, eax
a_10625b:
    call a_10b685
a_106260:
    .byte 0xeb
    .byte (a_10628b - . - 1) & 0xff
a_106262:
    cmp si, 0x578
a_106267:
    .byte 0x75
    .byte (a_106272 - . - 1) & 0xff
a_106269:
    xor eax, eax
a_10626b:
    call a_10bcbd
a_106270:
    .byte 0xeb
    .byte (a_10628b - . - 1) & 0xff
a_106272:
    cmp si, 0x57a
a_106277:
    .byte 0x75
    .byte (a_106282 - . - 1) & 0xff
a_106279:
    xor eax, eax
a_10627b:
    call a_10c2f5
a_106280:
    .byte 0xeb
    .byte (a_10628b - . - 1) & 0xff
a_106282:
    mov ecx, 0x72
a_106287:
    xor eax, eax
a_106289:
    .byte 0xf3, 0xab
a_10628b:
    mov rax, r12
a_10628e:
    pop r12
a_106290:
    ret
