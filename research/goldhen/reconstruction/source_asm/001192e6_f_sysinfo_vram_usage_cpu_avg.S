/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1192e6, "ax"
    .globl f_sysinfo_vram_usage_cpu_avg
f_sysinfo_vram_usage_cpu_avg:
a_1192e6:
    endbr64
a_1192ea:
    push rdx
a_1192eb:
    call a_1190ee
a_1192f0:
    call a_125bc8
a_1192f5:
    cmp byte ptr [rip + d_18aa65], 0
a_1192fc:
    mov byte ptr [rip + d_18a2c0], 1
a_119303:
    .byte 0x74
    .byte (a_119318 - . - 1) & 0xff
a_119305:
    lea rdi, [rip + d_185518]
a_11930c:
    call a_1192d2
a_119311:
    mov byte ptr [rip + d_18a2ed], 0
a_119318:
    cmp byte ptr [rip + d_18aa67], 0
a_11931f:
    .byte 0x74
    .byte (a_119388 - . - 1) & 0xff
a_119321:
    lea rdi, [rip + d_18551d]
a_119328:
    call a_1192d2
a_11932d:
    lea rdi, [rip + d_18551c]
a_119334:
    call a_1192d2
a_119339:
    lea rdi, [rip + d_185527]
a_119340:
    call a_1192d2
a_119345:
    lea rdi, [rip + d_185531]
a_11934c:
    call a_1192d2
a_119351:
    lea rdi, [rip + d_18553f]
a_119358:
    call a_1192d2
a_11935d:
    lea rdi, [rip + d_185548]
a_119364:
    call a_1192d2
a_119369:
    lea rdi, [rip + d_185551]
a_119370:
    call a_1192d2
a_119375:
    lea rdi, [rip + d_18555e]
a_11937c:
    call a_1192d2
a_119381:
    mov byte ptr [rip + d_18a2eb], 0
a_119388:
    mov byte ptr [rip + d_18a2c1], 0
a_11938f:
    pop rax
a_119390:
    ret
