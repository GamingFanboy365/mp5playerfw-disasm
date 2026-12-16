# apps_launcher_s480272_style_1_desktop.so
# sha256 2ebeb9ca42d8fd9b9b7afe494efb03b407b508d6cd422f95afd5e909f0b456ae
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0x47c00000
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  47c00000  47c00000  00000080  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         0000425f  47c00020  47c00020  000000a0  2**5
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  47c04280  47c04280  00004300  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        0000000c  47c05000  47c05000  00004320  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  47c0500c  47c0500c  0000432c  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         000001f0  47c05018  47c05018  00004338  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .bss          00000010  47c05208  47c05208  00004528  2**2
#                   ALLOC
#   7 .reginfo      00000018  00000000  00000000  00004528  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   8 .pdr          00001140  00000000  00000000  00004540  2**2
#                   CONTENTS, READONLY
#   9 .mdebug.abi32 00000000  00000000  00000000  00005680  2**0
#                   CONTENTS, READONLY
#  10 .debug_abbrev 0000079b  00000000  00000000  00005680  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_info   00003add  00000000  00000000  00005e1b  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_line   00000cdd  00000000  00000000  000098f8  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_frame  00000478  00000000  00000000  0000a5d8  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_pubnames 0000040e  00000000  00000000  0000aa50  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_aranges 00000150  00000000  00000000  0000ae60  2**3
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .debug_str    00002733  00000000  00000000  0000afb0  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  17 .comment      00000158  00000000  00000000  0000d6e3  2**0
#                   CONTENTS, READONLY
#  18 .debug_ranges 00000138  00000000  00000000  0000d83b  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS



Disassembly of section .init:

47c00000 <_init>:
47c00000:	27bdffe0 	addiu	sp,sp,-32
47c00004:	afbf0014 	sw	ra,20(sp)
47c00008:	0df0098d 	jal	47c02634 <__do_global_ctors_aux>
47c0000c:	00000000 	nop
47c00010:	8fbf0014 	lw	ra,20(sp)
47c00014:	27bd0020 	addiu	sp,sp,32
47c00018:	03e00008 	jr	ra
47c0001c:	00000000 	nop

Disassembly of section .text:

47c00020 <desktop_load_style>:
47c00020:	27bdffd0 	addiu	sp,sp,-48
47c00024:	afb40028 	sw	s4,40(sp)
47c00028:	afbf002c 	sw	ra,44(sp)
47c0002c:	afb30024 	sw	s3,36(sp)
47c00030:	afb20020 	sw	s2,32(sp)
47c00034:	afb1001c 	sw	s1,28(sp)
47c00038:	afb00018 	sw	s0,24(sp)
47c0003c:	0df0094f 	jal	47c0253c <sty_get_app_scene>
47c00040:	0080a021 	move	s4,a0
47c00044:	10400036 	beqz	v0,47c00120 <desktop_load_style+0x100>
47c00048:	3c093d5e 	lui	t1,0x3d5e
47c0004c:	35252d4c 	ori	a1,t1,0x2d4c
47c00050:	0df008ea 	jal	47c023a8 <get_scene_child>
47c00054:	00402021 	move	a0,v0
47c00058:	3c0647c0 	lui	a2,0x47c0
47c0005c:	8cc551f8 	lw	a1,20984(a2)
47c00060:	00402021 	move	a0,v0
47c00064:	0df008ee 	jal	47c023b8 <get_resgroup_child>
47c00068:	00409021 	move	s2,v0
47c0006c:	3c0547c0 	lui	a1,0x47c0
47c00070:	ae82006c 	sw	v0,108(s4)
47c00074:	24b13438 	addiu	s1,a1,13368
47c00078:	02808021 	move	s0,s4
47c0007c:	2413001d 	li	s3,29
47c00080:	8e250004 	lw	a1,4(s1)
47c00084:	0df008ee 	jal	47c023b8 <get_resgroup_child>
47c00088:	02402021 	move	a0,s2
47c0008c:	8e250008 	lw	a1,8(s1)
47c00090:	ae020070 	sw	v0,112(s0)
47c00094:	0df008ee 	jal	47c023b8 <get_resgroup_child>
47c00098:	02402021 	move	a0,s2
47c0009c:	8e25000c 	lw	a1,12(s1)
47c000a0:	ae0200e8 	sw	v0,232(s0)
47c000a4:	0df008ee 	jal	47c023b8 <get_resgroup_child>
47c000a8:	02402021 	move	a0,s2
47c000ac:	2673ffff 	addiu	s3,s3,-1
47c000b0:	ae02016c 	sw	v0,364(s0)
47c000b4:	26310010 	addiu	s1,s1,16
47c000b8:	0661fff1 	bgez	s3,47c00080 <desktop_load_style+0x60>
47c000bc:	26100004 	addiu	s0,s0,4
47c000c0:	3c0c435d 	lui	t4,0x435d
47c000c4:	3585fa9b 	ori	a1,t4,0xfa9b
47c000c8:	0df008ee 	jal	47c023b8 <get_resgroup_child>
47c000cc:	02402021 	move	a0,s2
47c000d0:	3c0bdab5 	lui	t3,0xdab5
47c000d4:	3565ecb0 	ori	a1,t3,0xecb0
47c000d8:	02402021 	move	a0,s2
47c000dc:	0df008ee 	jal	47c023b8 <get_resgroup_child>
47c000e0:	ae820160 	sw	v0,352(s4)
47c000e4:	3c0a1edd 	lui	t2,0x1edd
47c000e8:	ae820168 	sw	v0,360(s4)
47c000ec:	02402021 	move	a0,s2
47c000f0:	0df008ee 	jal	47c023b8 <get_resgroup_child>
47c000f4:	35455387 	ori	a1,t2,0x5387
47c000f8:	ae820164 	sw	v0,356(s4)
47c000fc:	8fbf002c 	lw	ra,44(sp)
47c00100:	8fb40028 	lw	s4,40(sp)
47c00104:	8fb30024 	lw	s3,36(sp)
47c00108:	8fb20020 	lw	s2,32(sp)
47c0010c:	8fb1001c 	lw	s1,28(sp)
47c00110:	8fb00018 	lw	s0,24(sp)
47c00114:	24020001 	li	v0,1
47c00118:	03e00008 	jr	ra
47c0011c:	27bd0030 	addiu	sp,sp,48
47c00120:	0df009aa 	jal	47c026a8 <__errno>
47c00124:	00000000 	nop
47c00128:	0df009a7 	jal	47c0269c <getpid>
47c0012c:	00408021 	move	s0,v0
47c00130:	8e050000 	lw	a1,0(s0)
47c00134:	3c0347c0 	lui	v1,0x47c0
47c00138:	3c0447c0 	lui	a0,0x47c0
47c0013c:	3c0747c0 	lui	a3,0x47c0
47c00140:	00403021 	move	a2,v0
47c00144:	2408006b 	li	t0,107
47c00148:	24623618 	addiu	v0,v1,13848
47c0014c:	24843a44 	addiu	a0,a0,14916
47c00150:	24e73a84 	addiu	a3,a3,14980
47c00154:	afa80010 	sw	t0,16(sp)
47c00158:	0df00cfc 	jal	47c033f0 <printf>
47c0015c:	afa20014 	sw	v0,20(sp)
47c00160:	8fbf002c 	lw	ra,44(sp)
47c00164:	8fb40028 	lw	s4,40(sp)
47c00168:	8fb30024 	lw	s3,36(sp)
47c0016c:	8fb20020 	lw	s2,32(sp)
47c00170:	8fb1001c 	lw	s1,28(sp)
47c00174:	8fb00018 	lw	s0,24(sp)
47c00178:	00001021 	move	v0,zero
47c0017c:	03e00008 	jr	ra
47c00180:	27bd0030 	addiu	sp,sp,48

47c00184 <launcher_parameter_init>:
47c00184:	27bdffe0 	addiu	sp,sp,-32
47c00188:	3c0547c0 	lui	a1,0x47c0
47c0018c:	afb00018 	sw	s0,24(sp)
47c00190:	24060004 	li	a2,4
47c00194:	00808021 	move	s0,a0
47c00198:	24a43a9c 	addiu	a0,a1,15004
47c0019c:	afbf001c 	sw	ra,28(sp)
47c001a0:	0df00cf3 	jal	47c033cc <get_config>
47c001a4:	27a50010 	addiu	a1,sp,16
47c001a8:	8fa20010 	lw	v0,16(sp)
47c001ac:	3c0447c0 	lui	a0,0x47c0
47c001b0:	ae020200 	sw	v0,512(s0)
47c001b4:	ae0201fc 	sw	v0,508(s0)
47c001b8:	27a50014 	addiu	a1,sp,20
47c001bc:	24843aa8 	addiu	a0,a0,15016
47c001c0:	0df00cf3 	jal	47c033cc <get_config>
47c001c4:	24060004 	li	a2,4
47c001c8:	8fa30014 	lw	v1,20(sp)
47c001cc:	8fbf001c 	lw	ra,28(sp)
47c001d0:	ae03020c 	sw	v1,524(s0)
47c001d4:	8fb00018 	lw	s0,24(sp)
47c001d8:	03e00008 	jr	ra
47c001dc:	27bd0020 	addiu	sp,sp,32

47c001e0 <save_launcher_parameter>:
47c001e0:	27bdffe0 	addiu	sp,sp,-32
47c001e4:	afbf001c 	sw	ra,28(sp)
47c001e8:	afb00018 	sw	s0,24(sp)
47c001ec:	8c8201fc 	lw	v0,508(a0)
47c001f0:	3c0547c0 	lui	a1,0x47c0
47c001f4:	00808021 	move	s0,a0
47c001f8:	24060004 	li	a2,4
47c001fc:	24a43a9c 	addiu	a0,a1,15004
47c00200:	27a50010 	addiu	a1,sp,16
47c00204:	0df00cef 	jal	47c033bc <set_config>
47c00208:	afa20010 	sw	v0,16(sp)
47c0020c:	8e03020c 	lw	v1,524(s0)
47c00210:	3c0447c0 	lui	a0,0x47c0
47c00214:	27a50014 	addiu	a1,sp,20
47c00218:	24843aa8 	addiu	a0,a0,15016
47c0021c:	24060004 	li	a2,4
47c00220:	0df00cef 	jal	47c033bc <set_config>
47c00224:	afa30014 	sw	v1,20(sp)
47c00228:	8fbf001c 	lw	ra,28(sp)
47c0022c:	8fb00018 	lw	s0,24(sp)
47c00230:	03e00008 	jr	ra
47c00234:	27bd0020 	addiu	sp,sp,32

47c00238 <create_single_canvas>:
47c00238:	27bdffd0 	addiu	sp,sp,-48
47c0023c:	afb10024 	sw	s1,36(sp)
47c00240:	afb00020 	sw	s0,32(sp)
47c00244:	00808821 	move	s1,a0
47c00248:	00a08021 	move	s0,a1
47c0024c:	2e080001 	sltiu	t0,s0,1
47c00250:	2e230001 	sltiu	v1,s1,1
47c00254:	3c0747c0 	lui	a3,0x47c0
47c00258:	01031025 	or	v0,t0,v1
47c0025c:	afbf0028 	sw	ra,40(sp)
47c00260:	24050001 	li	a1,1
47c00264:	27a40010 	addiu	a0,sp,16
47c00268:	24e7362c 	addiu	a3,a3,13868
47c0026c:	1440001c 	bnez	v0,47c002e0 <create_single_canvas+0xa8>
47c00270:	240600a6 	li	a2,166
47c00274:	240c0320 	li	t4,800
47c00278:	240b01e0 	li	t3,480
47c0027c:	afac0018 	sw	t4,24(sp)
47c00280:	afab001c 	sw	t3,28(sp)
47c00284:	afa00010 	sw	zero,16(sp)
47c00288:	0df0090a 	jal	47c02428 <canvas_create>
47c0028c:	afa00014 	sw	zero,20(sp)
47c00290:	3c0647c0 	lui	a2,0x47c0
47c00294:	3c0a47c0 	lui	t2,0x47c0
47c00298:	2409ffff 	li	t1,-1
47c0029c:	24c7362c 	addiu	a3,a2,13868
47c002a0:	00402021 	move	a0,v0
47c002a4:	25453a84 	addiu	a1,t2,14980
47c002a8:	240600b5 	li	a2,181
47c002ac:	10490013 	beq	v0,t1,47c002fc <create_single_canvas+0xc4>
47c002b0:	ae020000 	sw	v0,0(s0)
47c002b4:	0df00910 	jal	47c02440 <canvas_show>
47c002b8:	00000000 	nop
47c002bc:	0df00ce9 	jal	47c033a4 <gui_dc_get>
47c002c0:	8e040000 	lw	a0,0(s0)
47c002c4:	ae220000 	sw	v0,0(s1)
47c002c8:	00001021 	move	v0,zero
47c002cc:	8fbf0028 	lw	ra,40(sp)
47c002d0:	8fb10024 	lw	s1,36(sp)
47c002d4:	8fb00020 	lw	s0,32(sp)
47c002d8:	03e00008 	jr	ra
47c002dc:	27bd0030 	addiu	sp,sp,48
47c002e0:	3c0447c0 	lui	a0,0x47c0
47c002e4:	3c0547c0 	lui	a1,0x47c0
47c002e8:	24843ab4 	addiu	a0,a0,15028
47c002ec:	0df00cfc 	jal	47c033f0 <printf>
47c002f0:	24a53a84 	addiu	a1,a1,14980
47c002f4:	1000fff5 	b	47c002cc <create_single_canvas+0x94>
47c002f8:	2402ffff 	li	v0,-1
47c002fc:	3c0d47c0 	lui	t5,0x47c0
47c00300:	0df00cfc 	jal	47c033f0 <printf>
47c00304:	25a43adc 	addiu	a0,t5,15068
47c00308:	1000fff0 	b	47c002cc <create_single_canvas+0x94>
47c0030c:	2402ffff 	li	v0,-1

47c00310 <creat_all_canvas>:
47c00310:	27bdffe8 	addiu	sp,sp,-24
47c00314:	afb00010 	sw	s0,16(sp)
47c00318:	00808021 	move	s0,a0
47c0031c:	26050040 	addiu	a1,s0,64
47c00320:	afbf0014 	sw	ra,20(sp)
47c00324:	0df0008e 	jal	47c00238 <create_single_canvas>
47c00328:	24840044 	addiu	a0,a0,68
47c0032c:	3c0447c0 	lui	a0,0x47c0
47c00330:	24843b0c 	addiu	a0,a0,15116
47c00334:	04400012 	bltz	v0,47c00380 <creat_all_canvas+0x70>
47c00338:	26050048 	addiu	a1,s0,72
47c0033c:	0df0008e 	jal	47c00238 <create_single_canvas>
47c00340:	2604004c 	addiu	a0,s0,76
47c00344:	3c0347c0 	lui	v1,0x47c0
47c00348:	26050050 	addiu	a1,s0,80
47c0034c:	0440000c 	bltz	v0,47c00380 <creat_all_canvas+0x70>
47c00350:	24643b2c 	addiu	a0,v1,15148
47c00354:	0df0008e 	jal	47c00238 <create_single_canvas>
47c00358:	26040054 	addiu	a0,s0,84
47c0035c:	3c0547c0 	lui	a1,0x47c0
47c00360:	24a43b4c 	addiu	a0,a1,15180
47c00364:	04400006 	bltz	v0,47c00380 <creat_all_canvas+0x70>
47c00368:	00001821 	move	v1,zero
47c0036c:	8fbf0014 	lw	ra,20(sp)
47c00370:	8fb00010 	lw	s0,16(sp)
47c00374:	00601021 	move	v0,v1
47c00378:	03e00008 	jr	ra
47c0037c:	27bd0018 	addiu	sp,sp,24
47c00380:	0df00cfc 	jal	47c033f0 <printf>
47c00384:	00000000 	nop
47c00388:	1000fff8 	b	47c0036c <creat_all_canvas+0x5c>
47c0038c:	2403ffff 	li	v1,-1

47c00390 <delete_all_canvas>:
47c00390:	27bdffe8 	addiu	sp,sp,-24
47c00394:	afbf0014 	sw	ra,20(sp)
47c00398:	afb00010 	sw	s0,16(sp)
47c0039c:	00808021 	move	s0,a0
47c003a0:	0df0090d 	jal	47c02434 <canvas_delete>
47c003a4:	8c840040 	lw	a0,64(a0)
47c003a8:	0df0090d 	jal	47c02434 <canvas_delete>
47c003ac:	8e040048 	lw	a0,72(s0)
47c003b0:	8e040050 	lw	a0,80(s0)
47c003b4:	8fbf0014 	lw	ra,20(sp)
47c003b8:	8fb00010 	lw	s0,16(sp)
47c003bc:	09f0090d 	j	47c02434 <canvas_delete>
47c003c0:	27bd0018 	addiu	sp,sp,24

47c003c4 <simple_ui_open_fb>:
47c003c4:	27bdffe8 	addiu	sp,sp,-24
47c003c8:	3c0247c0 	lui	v0,0x47c0
47c003cc:	afb00010 	sw	s0,16(sp)
47c003d0:	24050002 	li	a1,2
47c003d4:	00808021 	move	s0,a0
47c003d8:	00003021 	move	a2,zero
47c003dc:	afbf0014 	sw	ra,20(sp)
47c003e0:	0df009b0 	jal	47c026c0 <open>
47c003e4:	24443b6c 	addiu	a0,v0,15212
47c003e8:	3c0447c0 	lui	a0,0x47c0
47c003ec:	24843b74 	addiu	a0,a0,15220
47c003f0:	2606005c 	addiu	a2,s0,92
47c003f4:	24050008 	li	a1,8
47c003f8:	04400008 	bltz	v0,47c0041c <simple_ui_open_fb+0x58>
47c003fc:	ae020058 	sw	v0,88(s0)
47c00400:	0df00cd1 	jal	47c03344 <gui_fb_device_control>
47c00404:	8e04004c 	lw	a0,76(s0)
47c00408:	8fbf0014 	lw	ra,20(sp)
47c0040c:	8fb00010 	lw	s0,16(sp)
47c00410:	00001021 	move	v0,zero
47c00414:	03e00008 	jr	ra
47c00418:	27bd0018 	addiu	sp,sp,24
47c0041c:	0df00cfc 	jal	47c033f0 <printf>
47c00420:	00000000 	nop
47c00424:	8fbf0014 	lw	ra,20(sp)
47c00428:	8fb00010 	lw	s0,16(sp)
47c0042c:	2402ffff 	li	v0,-1
47c00430:	03e00008 	jr	ra
47c00434:	27bd0018 	addiu	sp,sp,24

47c00438 <apply_for_space>:
47c00438:	27bdffe8 	addiu	sp,sp,-24
47c0043c:	3c020046 	lui	v0,0x46
47c00440:	afb00010 	sw	s0,16(sp)
47c00444:	00808021 	move	s0,a0
47c00448:	afbf0014 	sw	ra,20(sp)
47c0044c:	0df00cff 	jal	47c033fc <malloc_dma>
47c00450:	34445000 	ori	a0,v0,0x5000
47c00454:	3c0447c0 	lui	a0,0x47c0
47c00458:	24843b8c 	addiu	a0,a0,15244
47c0045c:	ae020060 	sw	v0,96(s0)
47c00460:	10400006 	beqz	v0,47c0047c <apply_for_space+0x44>
47c00464:	00001821 	move	v1,zero
47c00468:	8fbf0014 	lw	ra,20(sp)
47c0046c:	8fb00010 	lw	s0,16(sp)
47c00470:	00601021 	move	v0,v1
47c00474:	03e00008 	jr	ra
47c00478:	27bd0018 	addiu	sp,sp,24
47c0047c:	0df00cfc 	jal	47c033f0 <printf>
47c00480:	00000000 	nop
47c00484:	1000fff8 	b	47c00468 <apply_for_space+0x30>
47c00488:	2403ffff 	li	v1,-1

47c0048c <draw_bg_pic>:
47c0048c:	8c8a020c 	lw	t2,524(a0)
47c00490:	00804821 	move	t1,a0
47c00494:	000a4080 	sll	t0,t2,0x2
47c00498:	01093021 	addu	a2,t0,t1
47c0049c:	8cc7006c 	lw	a3,108(a2)
47c004a0:	8c840044 	lw	a0,68(a0)
47c004a4:	90e30013 	lbu	v1,19(a3)
47c004a8:	90e20012 	lbu	v0,18(a3)
47c004ac:	00032a00 	sll	a1,v1,0x8
47c004b0:	00003021 	move	a2,zero
47c004b4:	00a22825 	or	a1,a1,v0
47c004b8:	09f0095b 	j	47c0256c <sty_draw_picture_id>
47c004bc:	00003821 	move	a3,zero

47c004c0 <copy_cur_gui_to_buff>:
47c004c0:	27bdffe0 	addiu	sp,sp,-32
47c004c4:	3c060011 	lui	a2,0x11
47c004c8:	afb20018 	sw	s2,24(sp)
47c004cc:	afb00010 	sw	s0,16(sp)
47c004d0:	afbf001c 	sw	ra,28(sp)
47c004d4:	afb10014 	sw	s1,20(sp)
47c004d8:	34c29400 	ori	v0,a2,0x9400
47c004dc:	8c830060 	lw	v1,96(a0)
47c004e0:	8c91005c 	lw	s1,92(a0)
47c004e4:	70a22002 	mul	a0,a1,v0
47c004e8:	241201df 	li	s2,479
47c004ec:	00838021 	addu	s0,a0,v1
47c004f0:	02002021 	move	a0,s0
47c004f4:	02202821 	move	a1,s1
47c004f8:	24060960 	li	a2,2400
47c004fc:	0df00c48 	jal	47c03120 <memcpy>
47c00500:	2652ffff 	addiu	s2,s2,-1
47c00504:	26100960 	addiu	s0,s0,2400
47c00508:	0641fff9 	bgez	s2,47c004f0 <copy_cur_gui_to_buff+0x30>
47c0050c:	26310960 	addiu	s1,s1,2400
47c00510:	8fbf001c 	lw	ra,28(sp)
47c00514:	8fb20018 	lw	s2,24(sp)
47c00518:	8fb10014 	lw	s1,20(sp)
47c0051c:	8fb00010 	lw	s0,16(sp)
47c00520:	03e00008 	jr	ra
47c00524:	27bd0020 	addiu	sp,sp,32

47c00528 <copy_buff_to_cur_gui>:
47c00528:	27bdffd8 	addiu	sp,sp,-40
47c0052c:	afb3001c 	sw	s3,28(sp)
47c00530:	afb20018 	sw	s2,24(sp)
47c00534:	afbf0020 	sw	ra,32(sp)
47c00538:	afb10014 	sw	s1,20(sp)
47c0053c:	afb00010 	sw	s0,16(sp)
47c00540:	8c910060 	lw	s1,96(a0)
47c00544:	8c90005c 	lw	s0,92(a0)
47c00548:	00809821 	move	s3,a0
47c0054c:	241201df 	li	s2,479
47c00550:	02002021 	move	a0,s0
47c00554:	02202821 	move	a1,s1
47c00558:	24060960 	li	a2,2400
47c0055c:	0df00c48 	jal	47c03120 <memcpy>
47c00560:	2652ffff 	addiu	s2,s2,-1
47c00564:	26100960 	addiu	s0,s0,2400
47c00568:	0641fff9 	bgez	s2,47c00550 <copy_buff_to_cur_gui+0x28>
47c0056c:	26310960 	addiu	s1,s1,2400
47c00570:	0df00cd4 	jal	47c03350 <gui_framebuffer_update>
47c00574:	00000000 	nop
47c00578:	8e640058 	lw	a0,88(s3)
47c0057c:	8fbf0020 	lw	ra,32(sp)
47c00580:	8fb3001c 	lw	s3,28(sp)
47c00584:	8fb20018 	lw	s2,24(sp)
47c00588:	8fb10014 	lw	s1,20(sp)
47c0058c:	8fb00010 	lw	s0,16(sp)
47c00590:	24054666 	li	a1,18022
47c00594:	00003021 	move	a2,zero
47c00598:	09f009ad 	j	47c026b4 <ioctl>
47c0059c:	27bd0028 	addiu	sp,sp,40

47c005a0 <copy_gui_to_buff>:
47c005a0:	27bdffc0 	addiu	sp,sp,-64
47c005a4:	24020014 	li	v0,20
47c005a8:	afbe0038 	sw	s8,56(sp)
47c005ac:	afb70034 	sw	s7,52(sp)
47c005b0:	afbf003c 	sw	ra,60(sp)
47c005b4:	afb60030 	sw	s6,48(sp)
47c005b8:	afb5002c 	sw	s5,44(sp)
47c005bc:	afb40028 	sw	s4,40(sp)
47c005c0:	afb30024 	sw	s3,36(sp)
47c005c4:	afb20020 	sw	s2,32(sp)
47c005c8:	afb1001c 	sw	s1,28(sp)
47c005cc:	afb00018 	sw	s0,24(sp)
47c005d0:	0080b821 	move	s7,a0
47c005d4:	241e0002 	li	s8,2
47c005d8:	afa20010 	sw	v0,16(sp)
47c005dc:	8fac0010 	lw	t4,16(sp)
47c005e0:	3c0b47c0 	lui	t3,0x47c0
47c005e4:	3c0947c0 	lui	t1,0x47c0
47c005e8:	3c0747c0 	lui	a3,0x47c0
47c005ec:	3c0547c0 	lui	a1,0x47c0
47c005f0:	000c2080 	sll	a0,t4,0x2
47c005f4:	256a5018 	addiu	t2,t3,20504
47c005f8:	25285090 	addiu	t0,t1,20624
47c005fc:	24e65108 	addiu	a2,a3,20744
47c00600:	24a35180 	addiu	v1,a1,20864
47c00604:	0080a821 	move	s5,a0
47c00608:	0000b021 	move	s6,zero
47c0060c:	008aa021 	addu	s4,a0,t2
47c00610:	00889821 	addu	s3,a0,t0
47c00614:	00869021 	addu	s2,a0,a2
47c00618:	00838821 	addu	s1,a0,v1
47c0061c:	02b78021 	addu	s0,s5,s7
47c00620:	8e070070 	lw	a3,112(s0)
47c00624:	8e260000 	lw	a2,0(s1)
47c00628:	90e40013 	lbu	a0,19(a3)
47c0062c:	90e30012 	lbu	v1,18(a3)
47c00630:	00042a00 	sll	a1,a0,0x8
47c00634:	8e470000 	lw	a3,0(s2)
47c00638:	8ee4004c 	lw	a0,76(s7)
47c0063c:	0df0095b 	jal	47c0256c <sty_draw_picture_id>
47c00640:	00a32825 	or	a1,a1,v1
47c00644:	967f0000 	lhu	ra,0(s3)
47c00648:	8e19016c 	lw	t9,364(s0)
47c0064c:	001f1202 	srl	v0,ra,0x8
47c00650:	a322000a 	sb	v0,10(t9)
47c00654:	a33f0009 	sb	ra,9(t9)
47c00658:	968f0000 	lhu	t7,0(s4)
47c0065c:	8e0e016c 	lw	t6,364(s0)
47c00660:	000fc202 	srl	t8,t7,0x8
47c00664:	a1d8000c 	sb	t8,12(t6)
47c00668:	a1cf000b 	sb	t7,11(t6)
47c0066c:	8e05016c 	lw	a1,364(s0)
47c00670:	8ee4004c 	lw	a0,76(s7)
47c00674:	0df00958 	jal	47c02560 <sty_draw_string_res>
47c00678:	26d60001 	addiu	s6,s6,1
47c0067c:	2acd000a 	slti	t5,s6,10
47c00680:	26b50004 	addiu	s5,s5,4
47c00684:	26310004 	addiu	s1,s1,4
47c00688:	26520004 	addiu	s2,s2,4
47c0068c:	26730004 	addiu	s3,s3,4
47c00690:	15a0ffe2 	bnez	t5,47c0061c <copy_gui_to_buff+0x7c>
47c00694:	26940004 	addiu	s4,s4,4
47c00698:	02e02021 	move	a0,s7
47c0069c:	0df00130 	jal	47c004c0 <copy_cur_gui_to_buff>
47c006a0:	03c02821 	move	a1,s8
47c006a4:	13c0001a 	beqz	s8,47c00710 <copy_gui_to_buff+0x170>
47c006a8:	02e02021 	move	a0,s7
47c006ac:	8ee40048 	lw	a0,72(s7)
47c006b0:	0df00916 	jal	47c02458 <canvas_erase_all>
47c006b4:	27deffff 	addiu	s8,s8,-1
47c006b8:	8fb20010 	lw	s2,16(sp)
47c006bc:	2651fff6 	addiu	s1,s2,-10
47c006c0:	07c1ffc6 	bgez	s8,47c005dc <copy_gui_to_buff+0x3c>
47c006c4:	afb10010 	sw	s1,16(sp)
47c006c8:	8ef30060 	lw	s3,96(s7)
47c006cc:	3c160034 	lui	s6,0x34
47c006d0:	36d5bc00 	ori	s5,s6,0xbc00
47c006d4:	0275a021 	addu	s4,s3,s5
47c006d8:	aef40068 	sw	s4,104(s7)
47c006dc:	aef30064 	sw	s3,100(s7)
47c006e0:	8fbf003c 	lw	ra,60(sp)
47c006e4:	8fbe0038 	lw	s8,56(sp)
47c006e8:	8fb70034 	lw	s7,52(sp)
47c006ec:	8fb60030 	lw	s6,48(sp)
47c006f0:	8fb5002c 	lw	s5,44(sp)
47c006f4:	8fb40028 	lw	s4,40(sp)
47c006f8:	8fb30024 	lw	s3,36(sp)
47c006fc:	8fb20020 	lw	s2,32(sp)
47c00700:	8fb1001c 	lw	s1,28(sp)
47c00704:	8fb00018 	lw	s0,24(sp)
47c00708:	03e00008 	jr	ra
47c0070c:	27bd0040 	addiu	sp,sp,64
47c00710:	0df00130 	jal	47c004c0 <copy_cur_gui_to_buff>
47c00714:	24050003 	li	a1,3
47c00718:	1000ffe5 	b	47c006b0 <copy_gui_to_buff+0x110>
47c0071c:	8ee40048 	lw	a0,72(s7)

47c00720 <draw_init_page>:
47c00720:	8c8d01fc 	lw	t5,508(a0)
47c00724:	3c0f6666 	lui	t7,0x6666
47c00728:	35ee6667 	ori	t6,t7,0x6667
47c0072c:	01ae0018 	mult	t5,t6
47c00730:	000d5fc3 	sra	t3,t5,0x1f
47c00734:	00006010 	mfhi	t4
47c00738:	3c090011 	lui	t1,0x11
47c0073c:	000c5083 	sra	t2,t4,0x2
47c00740:	014b4023 	subu	t0,t2,t3
47c00744:	35229400 	ori	v0,t1,0x9400
47c00748:	71022802 	mul	a1,t0,v0
47c0074c:	8c870060 	lw	a3,96(a0)
47c00750:	00a71821 	addu	v1,a1,a3
47c00754:	09f0014a 	j	47c00528 <copy_buff_to_cur_gui>
47c00758:	ac830060 	sw	v1,96(a0)

47c0075c <draw_cur_select>:
47c0075c:	27bdffd0 	addiu	sp,sp,-48
47c00760:	3c1847c0 	lui	t8,0x47c0
47c00764:	afb00020 	sw	s0,32(sp)
47c00768:	27105180 	addiu	s0,t8,20864
47c0076c:	afbf0028 	sw	ra,40(sp)
47c00770:	8e0c0010 	lw	t4,16(s0)
47c00774:	afb10024 	sw	s1,36(sp)
47c00778:	240f0320 	li	t7,800
47c0077c:	00808821 	move	s1,a0
47c00780:	8c840050 	lw	a0,80(a0)
47c00784:	01ec7023 	subu	t6,t7,t4
47c00788:	27a50010 	addiu	a1,sp,16
47c0078c:	240d01e0 	li	t5,480
47c00790:	afae0018 	sw	t6,24(sp)
47c00794:	afad001c 	sw	t5,28(sp)
47c00798:	afac0010 	sw	t4,16(sp)
47c0079c:	0df00913 	jal	47c0244c <canvas_erase>
47c007a0:	afa00014 	sw	zero,20(sp)
47c007a4:	8e240160 	lw	a0,352(s1)
47c007a8:	8e2b01fc 	lw	t3,508(s1)
47c007ac:	3c0a47c0 	lui	t2,0x47c0
47c007b0:	000b3880 	sll	a3,t3,0x2
47c007b4:	90860013 	lbu	a2,19(a0)
47c007b8:	25495108 	addiu	t1,t2,20744
47c007bc:	00f01821 	addu	v1,a3,s0
47c007c0:	90880012 	lbu	t0,18(a0)
47c007c4:	00e91021 	addu	v0,a3,t1
47c007c8:	00062a00 	sll	a1,a2,0x8
47c007cc:	8e240054 	lw	a0,84(s1)
47c007d0:	8c660000 	lw	a2,0(v1)
47c007d4:	8c470000 	lw	a3,0(v0)
47c007d8:	0df0095b 	jal	47c0256c <sty_draw_picture_id>
47c007dc:	00a82825 	or	a1,a1,t0
47c007e0:	8fbf0028 	lw	ra,40(sp)
47c007e4:	8fb10024 	lw	s1,36(sp)
47c007e8:	8fb00020 	lw	s0,32(sp)
47c007ec:	03e00008 	jr	ra
47c007f0:	27bd0030 	addiu	sp,sp,48

47c007f4 <draw_page>:
47c007f4:	27bdffd8 	addiu	sp,sp,-40
47c007f8:	afb3001c 	sw	s3,28(sp)
47c007fc:	afb20018 	sw	s2,24(sp)
47c00800:	afb10014 	sw	s1,20(sp)
47c00804:	afb00010 	sw	s0,16(sp)
47c00808:	afbf0020 	sw	ra,32(sp)
47c0080c:	8c8501fc 	lw	a1,508(a0)
47c00810:	3c076666 	lui	a3,0x6666
47c00814:	34e66667 	ori	a2,a3,0x6667
47c00818:	00a60018 	mult	a1,a2
47c0081c:	00809021 	move	s2,a0
47c00820:	00002010 	mfhi	a0
47c00824:	00051fc3 	sra	v1,a1,0x1f
47c00828:	00041083 	sra	v0,a0,0x2
47c0082c:	00439823 	subu	s3,v0,v1
47c00830:	00008021 	move	s0,zero
47c00834:	241100c8 	li	s1,200
47c00838:	24060016 	li	a2,22
47c0083c:	12130015 	beq	s0,s3,47c00894 <draw_page+0xa0>
47c00840:	02203821 	move	a3,s1
47c00844:	8e420168 	lw	v0,360(s2)
47c00848:	8e440054 	lw	a0,84(s2)
47c0084c:	02203821 	move	a3,s1
47c00850:	24060016 	li	a2,22
47c00854:	904b0013 	lbu	t3,19(v0)
47c00858:	904a0012 	lbu	t2,18(v0)
47c0085c:	000b4a00 	sll	t1,t3,0x8
47c00860:	012a2825 	or	a1,t1,t2
47c00864:	0df0095b 	jal	47c0256c <sty_draw_picture_id>
47c00868:	26100001 	addiu	s0,s0,1
47c0086c:	2a080003 	slti	t0,s0,3
47c00870:	1500fff1 	bnez	t0,47c00838 <draw_page+0x44>
47c00874:	2631002f 	addiu	s1,s1,47
47c00878:	8fbf0020 	lw	ra,32(sp)
47c0087c:	8fb3001c 	lw	s3,28(sp)
47c00880:	8fb20018 	lw	s2,24(sp)
47c00884:	8fb10014 	lw	s1,20(sp)
47c00888:	8fb00010 	lw	s0,16(sp)
47c0088c:	03e00008 	jr	ra
47c00890:	27bd0028 	addiu	sp,sp,40
47c00894:	8e420164 	lw	v0,356(s2)
47c00898:	1000ffee 	b	47c00854 <draw_page+0x60>
47c0089c:	8e440054 	lw	a0,84(s2)

47c008a0 <draw_move>:
47c008a0:	27bdffc8 	addiu	sp,sp,-56
47c008a4:	afb40030 	sw	s4,48(sp)
47c008a8:	afb3002c 	sw	s3,44(sp)
47c008ac:	afb20028 	sw	s2,40(sp)
47c008b0:	afb10024 	sw	s1,36(sp)
47c008b4:	afbf0034 	sw	ra,52(sp)
47c008b8:	afb00020 	sw	s0,32(sp)
47c008bc:	8c900200 	lw	s0,512(a0)
47c008c0:	3c186666 	lui	t8,0x6666
47c008c4:	37136667 	ori	s3,t8,0x6667
47c008c8:	8c8b01fc 	lw	t3,508(a0)
47c008cc:	02130018 	mult	s0,s3
47c008d0:	3c1447c0 	lui	s4,0x47c0
47c008d4:	00009010 	mfhi	s2
47c008d8:	01730018 	mult	t3,s3
47c008dc:	8e89518c 	lw	t1,20876(s4)
47c008e0:	00006010 	mfhi	t4
47c008e4:	00127883 	sra	t7,s2,0x2
47c008e8:	001077c3 	sra	t6,s0,0x1f
47c008ec:	240d0320 	li	t5,800
47c008f0:	00808821 	move	s1,a0
47c008f4:	8c840050 	lw	a0,80(a0)
47c008f8:	01ee9823 	subu	s3,t7,t6
47c008fc:	01a93823 	subu	a3,t5,t1
47c00900:	000c5083 	sra	t2,t4,0x2
47c00904:	000b47c3 	sra	t0,t3,0x1f
47c00908:	27a50010 	addiu	a1,sp,16
47c0090c:	240601e0 	li	a2,480
47c00910:	01489023 	subu	s2,t2,t0
47c00914:	afa70018 	sw	a3,24(sp)
47c00918:	afa6001c 	sw	a2,28(sp)
47c0091c:	afa90010 	sw	t1,16(sp)
47c00920:	0df00913 	jal	47c0244c <canvas_erase>
47c00924:	afa00014 	sw	zero,20(sp)
47c00928:	3a650002 	xori	a1,s3,0x2
47c0092c:	2ca40001 	sltiu	a0,a1,1
47c00930:	2e420001 	sltiu	v0,s2,1
47c00934:	00821824 	and	v1,a0,v0
47c00938:	10600024 	beqz	v1,47c009cc <draw_move+0x12c>
47c0093c:	00008021 	move	s0,zero
47c00940:	3c030003 	lui	v1,0x3
47c00944:	3c1f0015 	lui	ra,0x15
47c00948:	3c19fffc 	lui	t9,0xfffc
47c0094c:	3474a980 	ori	s4,v1,0xa980
47c00950:	37f23d80 	ori	s2,ra,0x3d80
47c00954:	37335680 	ori	s3,t9,0x5680
47c00958:	26100064 	addiu	s0,s0,100
47c0095c:	2a0401e1 	slti	a0,s0,481
47c00960:	10800017 	beqz	a0,47c009c0 <draw_move+0x120>
47c00964:	02539021 	addu	s2,s2,s3
47c00968:	8e220060 	lw	v0,96(s1)
47c0096c:	00541021 	addu	v0,v0,s4
47c00970:	ae220060 	sw	v0,96(s1)
47c00974:	0df0014a 	jal	47c00528 <copy_buff_to_cur_gui>
47c00978:	02202021 	move	a0,s1
47c0097c:	2a0901e0 	slti	t1,s0,480
47c00980:	1520fff6 	bnez	t1,47c0095c <draw_move+0xbc>
47c00984:	26100064 	addiu	s0,s0,100
47c00988:	8e260064 	lw	a2,100(s1)
47c0098c:	ae260060 	sw	a2,96(s1)
47c00990:	0df001d7 	jal	47c0075c <draw_cur_select>
47c00994:	02202021 	move	a0,s1
47c00998:	0df001fd 	jal	47c007f4 <draw_page>
47c0099c:	02202021 	move	a0,s1
47c009a0:	8fbf0034 	lw	ra,52(sp)
47c009a4:	8fb40030 	lw	s4,48(sp)
47c009a8:	8fb3002c 	lw	s3,44(sp)
47c009ac:	8fb20028 	lw	s2,40(sp)
47c009b0:	8fb10024 	lw	s1,36(sp)
47c009b4:	8fb00020 	lw	s0,32(sp)
47c009b8:	03e00008 	jr	ra
47c009bc:	27bd0038 	addiu	sp,sp,56
47c009c0:	8e250060 	lw	a1,96(s1)
47c009c4:	1000ffea 	b	47c00970 <draw_move+0xd0>
47c009c8:	00b21021 	addu	v0,a1,s2
47c009cc:	3a4b0002 	xori	t3,s2,0x2
47c009d0:	2d6a0001 	sltiu	t2,t3,1
47c009d4:	2e680001 	sltiu	t0,s3,1
47c009d8:	010a3824 	and	a3,t0,t2
47c009dc:	10e00017 	beqz	a3,47c00a3c <draw_move+0x19c>
47c009e0:	0272c82a 	slt	t9,s3,s2
47c009e4:	10000008 	b	47c00a08 <draw_move+0x168>
47c009e8:	8e250068 	lw	a1,104(s1)
47c009ec:	ae220060 	sw	v0,96(s1)
47c009f0:	0df0014a 	jal	47c00528 <copy_buff_to_cur_gui>
47c009f4:	02202021 	move	a0,s1
47c009f8:	2a1801e0 	slti	t8,s0,480
47c009fc:	1300ffe4 	beqz	t8,47c00990 <draw_move+0xf0>
47c00a00:	00000000 	nop
47c00a04:	8e250060 	lw	a1,96(s1)
47c00a08:	26100064 	addiu	s0,s0,100
47c00a0c:	24140244 	li	s4,580
47c00a10:	02909823 	subu	s3,s4,s0
47c00a14:	24120960 	li	s2,2400
47c00a18:	72727802 	mul	t7,s3,s2
47c00a1c:	3c0efffc 	lui	t6,0xfffc
47c00a20:	35cd5680 	ori	t5,t6,0x5680
47c00a24:	2a0c01e1 	slti	t4,s0,481
47c00a28:	00af2023 	subu	a0,a1,t7
47c00a2c:	1580ffef 	bnez	t4,47c009ec <draw_move+0x14c>
47c00a30:	00ad1021 	addu	v0,a1,t5
47c00a34:	1000ffee 	b	47c009f0 <draw_move+0x150>
47c00a38:	ae240060 	sw	a0,96(s1)
47c00a3c:	17200018 	bnez	t9,47c00aa0 <draw_move+0x200>
47c00a40:	3c040003 	lui	a0,0x3
47c00a44:	0253382a 	slt	a3,s2,s3
47c00a48:	10e0ffd1 	beqz	a3,47c00990 <draw_move+0xf0>
47c00a4c:	3c0afffc 	lui	t2,0xfffc
47c00a50:	35545680 	ori	s4,t2,0x5680
47c00a54:	3c080015 	lui	t0,0x15
47c00a58:	35123d80 	ori	s2,t0,0x3d80
47c00a5c:	10000009 	b	47c00a84 <draw_move+0x1e4>
47c00a60:	02809821 	move	s3,s4
47c00a64:	8e2c0060 	lw	t4,96(s1)
47c00a68:	01941021 	addu	v0,t4,s4
47c00a6c:	ae220060 	sw	v0,96(s1)
47c00a70:	0df0014a 	jal	47c00528 <copy_buff_to_cur_gui>
47c00a74:	02202021 	move	a0,s1
47c00a78:	2a0e01e0 	slti	t6,s0,480
47c00a7c:	11c0ffc4 	beqz	t6,47c00990 <draw_move+0xf0>
47c00a80:	00000000 	nop
47c00a84:	26100064 	addiu	s0,s0,100
47c00a88:	2a0b01e1 	slti	t3,s0,481
47c00a8c:	1560fff5 	bnez	t3,47c00a64 <draw_move+0x1c4>
47c00a90:	02539021 	addu	s2,s2,s3
47c00a94:	8e2d0060 	lw	t5,96(s1)
47c00a98:	1000fff4 	b	47c00a6c <draw_move+0x1cc>
47c00a9c:	01b21023 	subu	v0,t5,s2
47c00aa0:	3c030015 	lui	v1,0x15
47c00aa4:	3c1ffffc 	lui	ra,0xfffc
47c00aa8:	3494a980 	ori	s4,a0,0xa980
47c00aac:	34723d80 	ori	s2,v1,0x3d80
47c00ab0:	10000009 	b	47c00ad8 <draw_move+0x238>
47c00ab4:	37f35680 	ori	s3,ra,0x5680
47c00ab8:	8e250060 	lw	a1,96(s1)
47c00abc:	00b41021 	addu	v0,a1,s4
47c00ac0:	ae220060 	sw	v0,96(s1)
47c00ac4:	0df0014a 	jal	47c00528 <copy_buff_to_cur_gui>
47c00ac8:	02202021 	move	a0,s1
47c00acc:	2a0601e0 	slti	a2,s0,480
47c00ad0:	10c0ffaf 	beqz	a2,47c00990 <draw_move+0xf0>
47c00ad4:	00000000 	nop
47c00ad8:	26100064 	addiu	s0,s0,100
47c00adc:	2a0201e1 	slti	v0,s0,481
47c00ae0:	1440fff5 	bnez	v0,47c00ab8 <draw_move+0x218>
47c00ae4:	02539021 	addu	s2,s2,s3
47c00ae8:	8e290060 	lw	t1,96(s1)
47c00aec:	1000fff4 	b	47c00ac0 <draw_move+0x220>
47c00af0:	01321021 	addu	v0,t1,s2

47c00af4 <enter_simple_launcher_sence>:
47c00af4:	27bdffe8 	addiu	sp,sp,-24
47c00af8:	3c0347c0 	lui	v1,0x47c0
47c00afc:	3c0747c0 	lui	a3,0x47c0
47c00b00:	3c0547c0 	lui	a1,0x47c0
47c00b04:	24e73644 	addiu	a3,a3,13892
47c00b08:	240601cf 	li	a2,463
47c00b0c:	24a53a84 	addiu	a1,a1,14980
47c00b10:	afb00010 	sw	s0,16(sp)
47c00b14:	00808021 	move	s0,a0
47c00b18:	afbf0014 	sw	ra,20(sp)
47c00b1c:	0df00cfc 	jal	47c033f0 <printf>
47c00b20:	24643bac 	addiu	a0,v1,15276
47c00b24:	0df00d05 	jal	47c03414 <os_mem_query>
47c00b28:	00000000 	nop
47c00b2c:	00402821 	move	a1,v0
47c00b30:	3c0247c0 	lui	v0,0x47c0
47c00b34:	0df00cfc 	jal	47c033f0 <printf>
47c00b38:	24443bd4 	addiu	a0,v0,15316
47c00b3c:	0df00008 	jal	47c00020 <desktop_load_style>
47c00b40:	02002021 	move	a0,s0
47c00b44:	3c0447c0 	lui	a0,0x47c0
47c00b48:	04400022 	bltz	v0,47c00bd4 <enter_simple_launcher_sence+0xe0>
47c00b4c:	24843bec 	addiu	a0,a0,15340
47c00b50:	0df000c4 	jal	47c00310 <creat_all_canvas>
47c00b54:	02002021 	move	a0,s0
47c00b58:	3c0647c0 	lui	a2,0x47c0
47c00b5c:	0440001d 	bltz	v0,47c00bd4 <enter_simple_launcher_sence+0xe0>
47c00b60:	24c43c04 	addiu	a0,a2,15364
47c00b64:	0df000f1 	jal	47c003c4 <simple_ui_open_fb>
47c00b68:	02002021 	move	a0,s0
47c00b6c:	3c0847c0 	lui	t0,0x47c0
47c00b70:	04400018 	bltz	v0,47c00bd4 <enter_simple_launcher_sence+0xe0>
47c00b74:	25043b74 	addiu	a0,t0,15220
47c00b78:	0df0010e 	jal	47c00438 <apply_for_space>
47c00b7c:	02002021 	move	a0,s0
47c00b80:	04400012 	bltz	v0,47c00bcc <enter_simple_launcher_sence+0xd8>
47c00b84:	02002021 	move	a0,s0
47c00b88:	0df00061 	jal	47c00184 <launcher_parameter_init>
47c00b8c:	00000000 	nop
47c00b90:	0df00123 	jal	47c0048c <draw_bg_pic>
47c00b94:	02002021 	move	a0,s0
47c00b98:	0df00168 	jal	47c005a0 <copy_gui_to_buff>
47c00b9c:	02002021 	move	a0,s0
47c00ba0:	0df001c8 	jal	47c00720 <draw_init_page>
47c00ba4:	02002021 	move	a0,s0
47c00ba8:	0df001d7 	jal	47c0075c <draw_cur_select>
47c00bac:	02002021 	move	a0,s0
47c00bb0:	0df001fd 	jal	47c007f4 <draw_page>
47c00bb4:	02002021 	move	a0,s0
47c00bb8:	8fbf0014 	lw	ra,20(sp)
47c00bbc:	8fb00010 	lw	s0,16(sp)
47c00bc0:	00001021 	move	v0,zero
47c00bc4:	03e00008 	jr	ra
47c00bc8:	27bd0018 	addiu	sp,sp,24
47c00bcc:	3c0947c0 	lui	t1,0x47c0
47c00bd0:	25243b8c 	addiu	a0,t1,15244
47c00bd4:	0df00cfc 	jal	47c033f0 <printf>
47c00bd8:	00000000 	nop
47c00bdc:	8fbf0014 	lw	ra,20(sp)
47c00be0:	8fb00010 	lw	s0,16(sp)
47c00be4:	2402ffff 	li	v0,-1
47c00be8:	03e00008 	jr	ra
47c00bec:	27bd0018 	addiu	sp,sp,24

47c00bf0 <exit_launcher_sence>:
47c00bf0:	27bdffe8 	addiu	sp,sp,-24
47c00bf4:	afb00010 	sw	s0,16(sp)
47c00bf8:	afbf0014 	sw	ra,20(sp)
47c00bfc:	0df000e4 	jal	47c00390 <delete_all_canvas>
47c00c00:	00808021 	move	s0,a0
47c00c04:	8e040064 	lw	a0,100(s0)
47c00c08:	8fbf0014 	lw	ra,20(sp)
47c00c0c:	8fb00010 	lw	s0,16(sp)
47c00c10:	09f00d02 	j	47c03408 <free_dma>
47c00c14:	27bd0018 	addiu	sp,sp,24

47c00c18 <desktop_api_init>:
47c00c18:	3c0547c0 	lui	a1,0x47c0
47c00c1c:	27bdffe8 	addiu	sp,sp,-24
47c00c20:	24a53660 	addiu	a1,a1,13920
47c00c24:	afbf0010 	sw	ra,16(sp)
47c00c28:	0df00cf6 	jal	47c033d8 <api_install>
47c00c2c:	24040013 	li	a0,19
47c00c30:	8fbf0010 	lw	ra,16(sp)
47c00c34:	00001021 	move	v0,zero
47c00c38:	03e00008 	jr	ra
47c00c3c:	27bd0018 	addiu	sp,sp,24

47c00c40 <desktop_api_exit>:
47c00c40:	09f00cf9 	j	47c033e4 <api_uninstall>
47c00c44:	24040013 	li	a0,19

47c00c48 <_delete_menuview_widget>:
47c00c48:	27bdffe8 	addiu	sp,sp,-24
47c00c4c:	afb00010 	sw	s0,16(sp)
47c00c50:	afbf0014 	sw	ra,20(sp)
47c00c54:	3c1047c0 	lui	s0,0x47c0
47c00c58:	8e035208 	lw	v1,21000(s0)
47c00c5c:	8c620020 	lw	v0,32(v1)
47c00c60:	14400009 	bnez	v0,47c00c88 <_delete_menuview_widget+0x40>
47c00c64:	00402021 	move	a0,v0
47c00c68:	8c650024 	lw	a1,36(v1)
47c00c6c:	14a0000d 	bnez	a1,47c00ca4 <_delete_menuview_widget+0x5c>
47c00c70:	00a02021 	move	a0,a1
47c00c74:	8fbf0014 	lw	ra,20(sp)
47c00c78:	8fb00010 	lw	s0,16(sp)
47c00c7c:	24020001 	li	v0,1
47c00c80:	03e00008 	jr	ra
47c00c84:	27bd0018 	addiu	sp,sp,24
47c00c88:	0df008ae 	jal	47c022b8 <menu_delete>
47c00c8c:	00000000 	nop
47c00c90:	8e035208 	lw	v1,21000(s0)
47c00c94:	8c650024 	lw	a1,36(v1)
47c00c98:	ac600020 	sw	zero,32(v1)
47c00c9c:	10a0fff5 	beqz	a1,47c00c74 <_delete_menuview_widget+0x2c>
47c00ca0:	00a02021 	move	a0,a1
47c00ca4:	0df008ba 	jal	47c022e8 <menuview_delete>
47c00ca8:	00000000 	nop
47c00cac:	8e035208 	lw	v1,21000(s0)
47c00cb0:	8fbf0014 	lw	ra,20(sp)
47c00cb4:	8fb00010 	lw	s0,16(sp)
47c00cb8:	24020001 	li	v0,1
47c00cbc:	27bd0018 	addiu	sp,sp,24
47c00cc0:	03e00008 	jr	ra
47c00cc4:	ac600024 	sw	zero,36(v1)

47c00cc8 <_scene_desktop_quit>:
47c00cc8:	27bdffe8 	addiu	sp,sp,-24
47c00ccc:	24060001 	li	a2,1
47c00cd0:	3c0547c0 	lui	a1,0x47c0
47c00cd4:	afbf0010 	sw	ra,16(sp)
47c00cd8:	0df00928 	jal	47c024a0 <exit_msg_loop>
47c00cdc:	aca6520c 	sw	a2,21004(a1)
47c00ce0:	3c0247c0 	lui	v0,0x47c0
47c00ce4:	8c445208 	lw	a0,21000(v0)
47c00ce8:	8fbf0010 	lw	ra,16(sp)
47c00cec:	24030002 	li	v1,2
47c00cf0:	27bd0018 	addiu	sp,sp,24
47c00cf4:	03e00008 	jr	ra
47c00cf8:	ac830218 	sw	v1,536(a0)

47c00cfc <_msgbox_cb>:
47c00cfc:	24a2fffe 	addiu	v0,a1,-2
47c00d00:	27bdffe0 	addiu	sp,sp,-32
47c00d04:	2c450006 	sltiu	a1,v0,6
47c00d08:	afbf001c 	sw	ra,28(sp)
47c00d0c:	14a00005 	bnez	a1,47c00d24 <_msgbox_cb+0x28>
47c00d10:	afb00018 	sw	s0,24(sp)
47c00d14:	8fbf001c 	lw	ra,28(sp)
47c00d18:	8fb00018 	lw	s0,24(sp)
47c00d1c:	03e00008 	jr	ra
47c00d20:	27bd0020 	addiu	sp,sp,32
47c00d24:	0df009aa 	jal	47c026a8 <__errno>
47c00d28:	00000000 	nop
47c00d2c:	0df009a7 	jal	47c0269c <getpid>
47c00d30:	00408021 	move	s0,v0
47c00d34:	8e050000 	lw	a1,0(s0)
47c00d38:	3c0d47c0 	lui	t5,0x47c0
47c00d3c:	3c0c47c0 	lui	t4,0x47c0
47c00d40:	3c0a47c0 	lui	t2,0x47c0
47c00d44:	25a43c20 	addiu	a0,t5,15392
47c00d48:	00403021 	move	a2,v0
47c00d4c:	25873c54 	addiu	a3,t4,15444
47c00d50:	240b0118 	li	t3,280
47c00d54:	2549366c 	addiu	t1,t2,13932
47c00d58:	afab0010 	sw	t3,16(sp)
47c00d5c:	0df00cfc 	jal	47c033f0 <printf>
47c00d60:	afa90014 	sw	t1,20(sp)
47c00d64:	24080001 	li	t0,1
47c00d68:	3c0747c0 	lui	a3,0x47c0
47c00d6c:	0df00928 	jal	47c024a0 <exit_msg_loop>
47c00d70:	ace8520c 	sw	t0,21004(a3)
47c00d74:	3c0647c0 	lui	a2,0x47c0
47c00d78:	8cc45208 	lw	a0,21000(a2)
47c00d7c:	8fbf001c 	lw	ra,28(sp)
47c00d80:	8fb00018 	lw	s0,24(sp)
47c00d84:	24030003 	li	v1,3
47c00d88:	27bd0020 	addiu	sp,sp,32
47c00d8c:	03e00008 	jr	ra
47c00d90:	ac830218 	sw	v1,536(a0)

47c00d94 <_create_headbar>:
47c00d94:	27bdffd0 	addiu	sp,sp,-48
47c00d98:	afb10024 	sw	s1,36(sp)
47c00d9c:	afbf0028 	sw	ra,40(sp)
47c00da0:	afb00020 	sw	s0,32(sp)
47c00da4:	3c1147c0 	lui	s1,0x47c0
47c00da8:	afa0001c 	sw	zero,28(sp)
47c00dac:	1480001a 	bnez	a0,47c00e18 <_create_headbar+0x84>
47c00db0:	afa40018 	sw	a0,24(sp)
47c00db4:	8e305208 	lw	s0,21000(s1)
47c00db8:	8e030030 	lw	v1,48(s0)
47c00dbc:	10600018 	beqz	v1,47c00e20 <_create_headbar+0x8c>
47c00dc0:	3c0847c0 	lui	t0,0x47c0
47c00dc4:	90650013 	lbu	a1,19(v1)
47c00dc8:	90630012 	lbu	v1,18(v1)
47c00dcc:	00052200 	sll	a0,a1,0x8
47c00dd0:	00831025 	or	v0,a0,v1
47c00dd4:	25050e98 	addiu	a1,t0,3736
47c00dd8:	27a40018 	addiu	a0,sp,24
47c00ddc:	0df008a5 	jal	47c02294 <headbar_create>
47c00de0:	a7a2001c 	sh	v0,28(sp)
47c00de4:	8e275208 	lw	a3,21000(s1)
47c00de8:	ae02001c 	sw	v0,28(s0)
47c00dec:	8ce6001c 	lw	a2,28(a3)
47c00df0:	10c00013 	beqz	a2,47c00e40 <_create_headbar+0xac>
47c00df4:	00c02021 	move	a0,a2
47c00df8:	0df0089f 	jal	47c0227c <headbar_paint>
47c00dfc:	00000000 	nop
47c00e00:	8fbf0028 	lw	ra,40(sp)
47c00e04:	8fb10024 	lw	s1,36(sp)
47c00e08:	8fb00020 	lw	s0,32(sp)
47c00e0c:	24020001 	li	v0,1
47c00e10:	03e00008 	jr	ra
47c00e14:	27bd0030 	addiu	sp,sp,48
47c00e18:	8e305208 	lw	s0,21000(s1)
47c00e1c:	3c0847c0 	lui	t0,0x47c0
47c00e20:	27a40018 	addiu	a0,sp,24
47c00e24:	0df008a5 	jal	47c02294 <headbar_create>
47c00e28:	25050e98 	addiu	a1,t0,3736
47c00e2c:	8e275208 	lw	a3,21000(s1)
47c00e30:	ae02001c 	sw	v0,28(s0)
47c00e34:	8ce6001c 	lw	a2,28(a3)
47c00e38:	14c0ffef 	bnez	a2,47c00df8 <_create_headbar+0x64>
47c00e3c:	00c02021 	move	a0,a2
47c00e40:	0df009aa 	jal	47c026a8 <__errno>
47c00e44:	00000000 	nop
47c00e48:	0df009a7 	jal	47c0269c <getpid>
47c00e4c:	00408021 	move	s0,v0
47c00e50:	8e050000 	lw	a1,0(s0)
47c00e54:	3c0d47c0 	lui	t5,0x47c0
47c00e58:	3c0c47c0 	lui	t4,0x47c0
47c00e5c:	3c0a47c0 	lui	t2,0x47c0
47c00e60:	240b0141 	li	t3,321
47c00e64:	25493678 	addiu	t1,t2,13944
47c00e68:	25a43c70 	addiu	a0,t5,15472
47c00e6c:	00403021 	move	a2,v0
47c00e70:	25873c54 	addiu	a3,t4,15444
47c00e74:	afab0010 	sw	t3,16(sp)
47c00e78:	0df00cfc 	jal	47c033f0 <printf>
47c00e7c:	afa90014 	sw	t1,20(sp)
47c00e80:	8fbf0028 	lw	ra,40(sp)
47c00e84:	8fb10024 	lw	s1,36(sp)
47c00e88:	8fb00020 	lw	s0,32(sp)
47c00e8c:	00001021 	move	v0,zero
47c00e90:	03e00008 	jr	ra
47c00e94:	27bd0030 	addiu	sp,sp,48

47c00e98 <_headbar_callback>:
47c00e98:	03e00008 	jr	ra
47c00e9c:	00000000 	nop

47c00ea0 <_delete_headbar>:
47c00ea0:	27bdffe8 	addiu	sp,sp,-24
47c00ea4:	afb00010 	sw	s0,16(sp)
47c00ea8:	afbf0014 	sw	ra,20(sp)
47c00eac:	3c1047c0 	lui	s0,0x47c0
47c00eb0:	8e025208 	lw	v0,21000(s0)
47c00eb4:	8c43001c 	lw	v1,28(v0)
47c00eb8:	14600005 	bnez	v1,47c00ed0 <_delete_headbar+0x30>
47c00ebc:	00602021 	move	a0,v1
47c00ec0:	8fbf0014 	lw	ra,20(sp)
47c00ec4:	8fb00010 	lw	s0,16(sp)
47c00ec8:	03e00008 	jr	ra
47c00ecc:	27bd0018 	addiu	sp,sp,24
47c00ed0:	0df008a8 	jal	47c022a0 <headbar_delete>
47c00ed4:	00000000 	nop
47c00ed8:	8e045208 	lw	a0,21000(s0)
47c00edc:	8fbf0014 	lw	ra,20(sp)
47c00ee0:	8fb00010 	lw	s0,16(sp)
47c00ee4:	27bd0018 	addiu	sp,sp,24
47c00ee8:	03e00008 	jr	ra
47c00eec:	ac80001c 	sw	zero,28(a0)

47c00ef0 <_menuview_widget_callback>:
47c00ef0:	27bdffe0 	addiu	sp,sp,-32
47c00ef4:	24020001 	li	v0,1
47c00ef8:	afbf001c 	sw	ra,28(sp)
47c00efc:	10a20015 	beq	a1,v0,47c00f54 <_menuview_widget_callback+0x64>
47c00f00:	afb00018 	sw	s0,24(sp)
47c00f04:	10a0000b 	beqz	a1,47c00f34 <_menuview_widget_callback+0x44>
47c00f08:	3c0647c0 	lui	a2,0x47c0
47c00f0c:	24030002 	li	v1,2
47c00f10:	50a3002e 	beql	a1,v1,47c00fcc <_menuview_widget_callback+0xdc>
47c00f14:	8c84000c 	lw	a0,12(a0)
47c00f18:	24040003 	li	a0,3
47c00f1c:	10a40013 	beq	a1,a0,47c00f6c <_menuview_widget_callback+0x7c>
47c00f20:	3c1047c0 	lui	s0,0x47c0
47c00f24:	8fbf001c 	lw	ra,28(sp)
47c00f28:	8fb00018 	lw	s0,24(sp)
47c00f2c:	03e00008 	jr	ra
47c00f30:	27bd0020 	addiu	sp,sp,32
47c00f34:	8cc45208 	lw	a0,21000(a2)
47c00f38:	8c8501e8 	lw	a1,488(a0)
47c00f3c:	8ca20030 	lw	v0,48(a1)
47c00f40:	ac8201e8 	sw	v0,488(a0)
47c00f44:	8fbf001c 	lw	ra,28(sp)
47c00f48:	8fb00018 	lw	s0,24(sp)
47c00f4c:	03e00008 	jr	ra
47c00f50:	27bd0020 	addiu	sp,sp,32
47c00f54:	3c0847c0 	lui	t0,0x47c0
47c00f58:	8d045208 	lw	a0,21000(t0)
47c00f5c:	8c8701e8 	lw	a3,488(a0)
47c00f60:	8ce20034 	lw	v0,52(a3)
47c00f64:	1000fff7 	b	47c00f44 <_menuview_widget_callback+0x54>
47c00f68:	ac8201e8 	sw	v0,488(a0)
47c00f6c:	8e035208 	lw	v1,21000(s0)
47c00f70:	8c6901e4 	lw	t1,484(v1)
47c00f74:	8d240038 	lw	a0,56(t1)
47c00f78:	1080ffeb 	beqz	a0,47c00f28 <_menuview_widget_callback+0x38>
47c00f7c:	8fbf001c 	lw	ra,28(sp)
47c00f80:	8c6e01f0 	lw	t6,496(v1)
47c00f84:	ac6401e8 	sw	a0,488(v1)
47c00f88:	0df00312 	jal	47c00c48 <_delete_menuview_widget>
47c00f8c:	ac6e01e4 	sw	t6,484(v1)
47c00f90:	0df003a8 	jal	47c00ea0 <_delete_headbar>
47c00f94:	00000000 	nop
47c00f98:	0df00365 	jal	47c00d94 <_create_headbar>
47c00f9c:	24040001 	li	a0,1
47c00fa0:	8e045208 	lw	a0,21000(s0)
47c00fa4:	0df002bd 	jal	47c00af4 <enter_simple_launcher_sence>
47c00fa8:	ac8001f8 	sw	zero,504(a0)
47c00fac:	04400020 	bltz	v0,47c01030 <_menuview_widget_callback+0x140>
47c00fb0:	3c0f47c0 	lui	t7,0x47c0
47c00fb4:	0df00cd7 	jal	47c0335c <gui_screen_update>
47c00fb8:	00000000 	nop
47c00fbc:	8fbf001c 	lw	ra,28(sp)
47c00fc0:	8fb00018 	lw	s0,24(sp)
47c00fc4:	03e00008 	jr	ra
47c00fc8:	27bd0020 	addiu	sp,sp,32
47c00fcc:	8c890008 	lw	t1,8(a0)
47c00fd0:	1920ffd4 	blez	t1,47c00f24 <_menuview_widget_callback+0x34>
47c00fd4:	00003821 	move	a3,zero
47c00fd8:	3c0a47c0 	lui	t2,0x47c0
47c00fdc:	8d485208 	lw	t0,21000(t2)
47c00fe0:	8c840004 	lw	a0,4(a0)
47c00fe4:	8d0501e8 	lw	a1,488(t0)
47c00fe8:	24ec0001 	addiu	t4,a3,1
47c00fec:	8cab0004 	lw	t3,4(a1)
47c00ff0:	318700ff 	andi	a3,t4,0xff
47c00ff4:	11640008 	beq	t3,a0,47c01018 <_menuview_widget_callback+0x128>
47c00ff8:	00e9302a 	slt	a2,a3,t1
47c00ffc:	8cad0030 	lw	t5,48(a1)
47c01000:	14c0fff8 	bnez	a2,47c00fe4 <_menuview_widget_callback+0xf4>
47c01004:	ad0d01e8 	sw	t5,488(t0)
47c01008:	8fbf001c 	lw	ra,28(sp)
47c0100c:	8fb00018 	lw	s0,24(sp)
47c01010:	03e00008 	jr	ra
47c01014:	27bd0020 	addiu	sp,sp,32
47c01018:	0df00332 	jal	47c00cc8 <_scene_desktop_quit>
47c0101c:	00000000 	nop
47c01020:	8fbf001c 	lw	ra,28(sp)
47c01024:	8fb00018 	lw	s0,24(sp)
47c01028:	03e00008 	jr	ra
47c0102c:	27bd0020 	addiu	sp,sp,32
47c01030:	0df00cfc 	jal	47c033f0 <printf>
47c01034:	25e43cac 	addiu	a0,t7,15532
47c01038:	8fbf001c 	lw	ra,28(sp)
47c0103c:	8fb00018 	lw	s0,24(sp)
47c01040:	03e00008 	jr	ra
47c01044:	27bd0020 	addiu	sp,sp,32

47c01048 <_delete_volumebar>:
47c01048:	27bdffe8 	addiu	sp,sp,-24
47c0104c:	afb00010 	sw	s0,16(sp)
47c01050:	afbf0014 	sw	ra,20(sp)
47c01054:	3c1047c0 	lui	s0,0x47c0
47c01058:	8e025208 	lw	v0,21000(s0)
47c0105c:	8c430028 	lw	v1,40(v0)
47c01060:	14600005 	bnez	v1,47c01078 <_delete_volumebar+0x30>
47c01064:	00602021 	move	a0,v1
47c01068:	8fbf0014 	lw	ra,20(sp)
47c0106c:	8fb00010 	lw	s0,16(sp)
47c01070:	03e00008 	jr	ra
47c01074:	27bd0018 	addiu	sp,sp,24
47c01078:	0df008d8 	jal	47c02360 <volumebar_delete>
47c0107c:	00000000 	nop
47c01080:	8e045208 	lw	a0,21000(s0)
47c01084:	8fbf0014 	lw	ra,20(sp)
47c01088:	8fb00010 	lw	s0,16(sp)
47c0108c:	27bd0018 	addiu	sp,sp,24
47c01090:	03e00008 	jr	ra
47c01094:	ac800028 	sw	zero,40(a0)

47c01098 <_volumebar_callback>:
47c01098:	24020001 	li	v0,1
47c0109c:	10a20003 	beq	a1,v0,47c010ac <_volumebar_callback+0x14>
47c010a0:	00000000 	nop
47c010a4:	03e00008 	jr	ra
47c010a8:	00000000 	nop
47c010ac:	09f00412 	j	47c01048 <_delete_volumebar>
47c010b0:	00000000 	nop

47c010b4 <_scene_desktop_set_default_font>:
47c010b4:	27bdffd8 	addiu	sp,sp,-40
47c010b8:	afb1001c 	sw	s1,28(sp)
47c010bc:	afbf0020 	sw	ra,32(sp)
47c010c0:	afb00018 	sw	s0,24(sp)
47c010c4:	3c1147c0 	lui	s1,0x47c0
47c010c8:	8e305208 	lw	s0,21000(s1)
47c010cc:	8e020214 	lw	v0,532(s0)
47c010d0:	18400007 	blez	v0,47c010f0 <_scene_desktop_set_default_font+0x3c>
47c010d4:	00001821 	move	v1,zero
47c010d8:	8fbf0020 	lw	ra,32(sp)
47c010dc:	8fb1001c 	lw	s1,28(sp)
47c010e0:	8fb00018 	lw	s0,24(sp)
47c010e4:	00601021 	move	v0,v1
47c010e8:	03e00008 	jr	ra
47c010ec:	27bd0028 	addiu	sp,sp,40
47c010f0:	0df00970 	jal	47c025c0 <sys_get_default_font_file>
47c010f4:	00000000 	nop
47c010f8:	00402021 	move	a0,v0
47c010fc:	0df00ccb 	jal	47c0332c <gui_create_font>
47c01100:	24050010 	li	a1,16
47c01104:	8e235208 	lw	v1,21000(s1)
47c01108:	ae020214 	sw	v0,532(s0)
47c0110c:	8c650214 	lw	a1,532(v1)
47c01110:	04a00017 	bltz	a1,47c01170 <_scene_desktop_set_default_font+0xbc>
47c01114:	00a02021 	move	a0,a1
47c01118:	0df00cec 	jal	47c033b0 <gui_dc_set_default_fontface>
47c0111c:	00000000 	nop
47c01120:	0441ffed 	bgez	v0,47c010d8 <_scene_desktop_set_default_font+0x24>
47c01124:	24030001 	li	v1,1
47c01128:	0df009aa 	jal	47c026a8 <__errno>
47c0112c:	00000000 	nop
47c01130:	0df009a7 	jal	47c0269c <getpid>
47c01134:	00408821 	move	s1,v0
47c01138:	3c0647c0 	lui	a2,0x47c0
47c0113c:	3c0847c0 	lui	t0,0x47c0
47c01140:	8e250000 	lw	a1,0(s1)
47c01144:	24c43cd0 	addiu	a0,a2,15568
47c01148:	25073c54 	addiu	a3,t0,15444
47c0114c:	00403021 	move	a2,v0
47c01150:	24030241 	li	v1,577
47c01154:	3c0a47c0 	lui	t2,0x47c0
47c01158:	25493688 	addiu	t1,t2,13960
47c0115c:	afa30010 	sw	v1,16(sp)
47c01160:	0df00cfc 	jal	47c033f0 <printf>
47c01164:	afa90014 	sw	t1,20(sp)
47c01168:	1000ffdb 	b	47c010d8 <_scene_desktop_set_default_font+0x24>
47c0116c:	00001821 	move	v1,zero
47c01170:	0df009aa 	jal	47c026a8 <__errno>
47c01174:	00000000 	nop
47c01178:	0df009a7 	jal	47c0269c <getpid>
47c0117c:	00408021 	move	s0,v0
47c01180:	3c0447c0 	lui	a0,0x47c0
47c01184:	3c0747c0 	lui	a3,0x47c0
47c01188:	8e050000 	lw	a1,0(s0)
47c0118c:	24843d18 	addiu	a0,a0,15640
47c01190:	00403021 	move	a2,v0
47c01194:	24e73c54 	addiu	a3,a3,15444
47c01198:	1000ffee 	b	47c01154 <_scene_desktop_set_default_font+0xa0>
47c0119c:	2403023b 	li	v1,571

47c011a0 <_scene_desktop_proc_gui>:
47c011a0:	27bdffd8 	addiu	sp,sp,-40
47c011a4:	afb1001c 	sw	s1,28(sp)
47c011a8:	afb00018 	sw	s0,24(sp)
47c011ac:	afbf0024 	sw	ra,36(sp)
47c011b0:	afb20020 	sw	s2,32(sp)
47c011b4:	8ca30000 	lw	v1,0(a1)
47c011b8:	24020003 	li	v0,3
47c011bc:	00a03021 	move	a2,a1
47c011c0:	00808021 	move	s0,a0
47c011c4:	1062000c 	beq	v1,v0,47c011f8 <_scene_desktop_proc_gui+0x58>
47c011c8:	00008821 	move	s1,zero
47c011cc:	28670004 	slti	a3,v1,4
47c011d0:	54e00011 	bnezl	a3,47c01218 <_scene_desktop_proc_gui+0x78>
47c011d4:	24040001 	li	a0,1
47c011d8:	2408000c 	li	t0,12
47c011dc:	10680034 	beq	v1,t0,47c012b0 <_scene_desktop_proc_gui+0x110>
47c011e0:	3c1f47c0 	lui	ra,0x47c0
47c011e4:	2405000d 	li	a1,13
47c011e8:	10650011 	beq	v1,a1,47c01230 <_scene_desktop_proc_gui+0x90>
47c011ec:	3c0a47c0 	lui	t2,0x47c0
47c011f0:	0df00cda 	jal	47c03368 <gui_wm_default_callback>
47c011f4:	00c02021 	move	a0,a2
47c011f8:	02202821 	move	a1,s1
47c011fc:	8fbf0024 	lw	ra,36(sp)
47c01200:	8fb20020 	lw	s2,32(sp)
47c01204:	8fb1001c 	lw	s1,28(sp)
47c01208:	8fb00018 	lw	s0,24(sp)
47c0120c:	00a01021 	move	v0,a1
47c01210:	03e00008 	jr	ra
47c01214:	27bd0028 	addiu	sp,sp,40
47c01218:	5064fff8 	beql	v1,a0,47c011fc <_scene_desktop_proc_gui+0x5c>
47c0121c:	02202821 	move	a1,s1
47c01220:	0df00cda 	jal	47c03368 <gui_wm_default_callback>
47c01224:	00c02021 	move	a0,a2
47c01228:	1000fff4 	b	47c011fc <_scene_desktop_proc_gui+0x5c>
47c0122c:	02202821 	move	a1,s1
47c01230:	8d495204 	lw	t1,20996(t2)
47c01234:	24030001 	li	v1,1
47c01238:	1523fff0 	bne	t1,v1,47c011fc <_scene_desktop_proc_gui+0x5c>
47c0123c:	02202821 	move	a1,s1
47c01240:	8cce0008 	lw	t6,8(a2)
47c01244:	3c072000 	lui	a3,0x2000
47c01248:	8dcd0004 	lw	t5,4(t6)
47c0124c:	8dcc0000 	lw	t4,0(t6)
47c01250:	34eb0002 	ori	t3,a3,0x2
47c01254:	018d2825 	or	a1,t4,t5
47c01258:	0165302b 	sltu	a2,t3,a1
47c0125c:	14c0003d 	bnez	a2,47c01354 <_scene_desktop_proc_gui+0x1b4>
47c01260:	34e20100 	ori	v0,a3,0x100
47c01264:	34f20001 	ori	s2,a3,0x1
47c01268:	00b2782b 	sltu	t7,a1,s2
47c0126c:	51e0005f 	beqzl	t7,47c013ec <_scene_desktop_proc_gui+0x24c>
47c01270:	3c1247c0 	lui	s2,0x47c0
47c01274:	3c030800 	lui	v1,0x800
47c01278:	34620020 	ori	v0,v1,0x20
47c0127c:	10a2003e 	beq	a1,v0,47c01378 <_scene_desktop_proc_gui+0x1d8>
47c01280:	0045c02b 	sltu	t8,v0,a1
47c01284:	57000097 	bnezl	t8,47c014e4 <_scene_desktop_proc_gui+0x344>
47c01288:	34620100 	ori	v0,v1,0x100
47c0128c:	3c1f0400 	lui	ra,0x400
47c01290:	37f90400 	ori	t9,ra,0x400
47c01294:	50b900a3 	beql	a1,t9,47c01524 <_scene_desktop_proc_gui+0x384>
47c01298:	3c0747c0 	lui	a3,0x47c0
47c0129c:	34700010 	ori	s0,v1,0x10
47c012a0:	10b0000c 	beq	a1,s0,47c012d4 <_scene_desktop_proc_gui+0x134>
47c012a4:	3c0547c0 	lui	a1,0x47c0
47c012a8:	1000ffd3 	b	47c011f8 <_scene_desktop_proc_gui+0x58>
47c012ac:	00008821 	move	s1,zero
47c012b0:	8ff95208 	lw	t9,21000(ra)
47c012b4:	8f380024 	lw	t8,36(t9)
47c012b8:	5300ffd0 	beqzl	t8,47c011fc <_scene_desktop_proc_gui+0x5c>
47c012bc:	02202821 	move	a1,s1
47c012c0:	0df008a2 	jal	47c02288 <headbar_proc_gui>
47c012c4:	8c84001c 	lw	a0,28(a0)
47c012c8:	1000ffcc 	b	47c011fc <_scene_desktop_proc_gui+0x5c>
47c012cc:	00002821 	move	a1,zero
47c012d0:	3c0547c0 	lui	a1,0x47c0
47c012d4:	8ca65208 	lw	a2,21000(a1)
47c012d8:	8cc70024 	lw	a3,36(a2)
47c012dc:	14e0ffc7 	bnez	a3,47c011fc <_scene_desktop_proc_gui+0x5c>
47c012e0:	00002821 	move	a1,zero
47c012e4:	8cc501fc 	lw	a1,508(a2)
47c012e8:	3c1f6666 	lui	ra,0x6666
47c012ec:	37f96667 	ori	t9,ra,0x6667
47c012f0:	00b90018 	mult	a1,t9
47c012f4:	000597c3 	sra	s2,a1,0x1f
47c012f8:	0000c010 	mfhi	t8
47c012fc:	24aafffa 	addiu	t2,a1,-6
47c01300:	00187883 	sra	t7,t8,0x2
47c01304:	01f27023 	subu	t6,t7,s2
47c01308:	000e6880 	sll	t5,t6,0x2
47c0130c:	01ae6021 	addu	t4,t5,t6
47c01310:	000c5840 	sll	t3,t4,0x1
47c01314:	116a009c 	beq	t3,t2,47c01588 <_scene_desktop_proc_gui+0x3e8>
47c01318:	acc50200 	sw	a1,512(a2)
47c0131c:	24a2fffd 	addiu	v0,a1,-3
47c01320:	0442000a 	bltzl	v0,47c0134c <_scene_desktop_proc_gui+0x1ac>
47c01324:	24a2001b 	addiu	v0,a1,27
47c01328:	acc201fc 	sw	v0,508(a2)
47c0132c:	00c02021 	move	a0,a2
47c01330:	0df00228 	jal	47c008a0 <draw_move>
47c01334:	00000000 	nop
47c01338:	2404ffff 	li	a0,-1
47c0133c:	0df0092b 	jal	47c024ac <clear_key_msg_queue>
47c01340:	2405ffff 	li	a1,-1
47c01344:	1000ffad 	b	47c011fc <_scene_desktop_proc_gui+0x5c>
47c01348:	02202821 	move	a1,s1
47c0134c:	1000fff7 	b	47c0132c <_scene_desktop_proc_gui+0x18c>
47c01350:	acc201fc 	sw	v0,508(a2)
47c01354:	10a20058 	beq	a1,v0,47c014b8 <_scene_desktop_proc_gui+0x318>
47c01358:	0045202b 	sltu	a0,v0,a1
47c0135c:	54800042 	bnezl	a0,47c01468 <_scene_desktop_proc_gui+0x2c8>
47c01360:	34e24000 	ori	v0,a3,0x4000
47c01364:	34e80010 	ori	t0,a3,0x10
47c01368:	10a8ffd9 	beq	a1,t0,47c012d0 <_scene_desktop_proc_gui+0x130>
47c0136c:	34e30020 	ori	v1,a3,0x20
47c01370:	54a3ffa1 	bnel	a1,v1,47c011f8 <_scene_desktop_proc_gui+0x58>
47c01374:	00008821 	move	s1,zero
47c01378:	3c0247c0 	lui	v0,0x47c0
47c0137c:	8c465208 	lw	a2,21000(v0)
47c01380:	8cd00024 	lw	s0,36(a2)
47c01384:	1600ff9d 	bnez	s0,47c011fc <_scene_desktop_proc_gui+0x5c>
47c01388:	00002821 	move	a1,zero
47c0138c:	8cc501fc 	lw	a1,508(a2)
47c01390:	3c0e6666 	lui	t6,0x6666
47c01394:	35cd6667 	ori	t5,t6,0x6667
47c01398:	00ad0018 	mult	a1,t5
47c0139c:	00055fc3 	sra	t3,a1,0x1f
47c013a0:	00006010 	mfhi	t4
47c013a4:	24a4fffd 	addiu	a0,a1,-3
47c013a8:	000c5083 	sra	t2,t4,0x2
47c013ac:	014b3823 	subu	a3,t2,t3
47c013b0:	00074880 	sll	t1,a3,0x2
47c013b4:	01271821 	addu	v1,t1,a3
47c013b8:	00034040 	sll	t0,v1,0x1
47c013bc:	1104006f 	beq	t0,a0,47c0157c <_scene_desktop_proc_gui+0x3dc>
47c013c0:	acc50200 	sw	a1,512(a2)
47c013c4:	24a30003 	addiu	v1,a1,3
47c013c8:	286f001e 	slti	t7,v1,30
47c013cc:	55e0ffd7 	bnezl	t7,47c0132c <_scene_desktop_proc_gui+0x18c>
47c013d0:	acc301fc 	sw	v1,508(a2)
47c013d4:	24a2ffe5 	addiu	v0,a1,-27
47c013d8:	1000ffd4 	b	47c0132c <_scene_desktop_proc_gui+0x18c>
47c013dc:	acc201fc 	sw	v0,508(a2)
47c013e0:	14b1ff85 	bne	a1,s1,47c011f8 <_scene_desktop_proc_gui+0x58>
47c013e4:	00008821 	move	s1,zero
47c013e8:	3c1247c0 	lui	s2,0x47c0
47c013ec:	8e505208 	lw	s0,21000(s2)
47c013f0:	8e040028 	lw	a0,40(s0)
47c013f4:	1480ff80 	bnez	a0,47c011f8 <_scene_desktop_proc_gui+0x58>
47c013f8:	00008821 	move	s1,zero
47c013fc:	3c0b47c0 	lui	t3,0x47c0
47c01400:	00002021 	move	a0,zero
47c01404:	0df008d5 	jal	47c02354 <volumebar_create>
47c01408:	25651098 	addiu	a1,t3,4248
47c0140c:	8e515208 	lw	s1,21000(s2)
47c01410:	ae020028 	sw	v0,40(s0)
47c01414:	8e240028 	lw	a0,40(s1)
47c01418:	14800036 	bnez	a0,47c014f4 <_scene_desktop_proc_gui+0x354>
47c0141c:	00000000 	nop
47c01420:	0df009aa 	jal	47c026a8 <__errno>
47c01424:	24110001 	li	s1,1
47c01428:	0df009a7 	jal	47c0269c <getpid>
47c0142c:	00409021 	move	s2,v0
47c01430:	8e450000 	lw	a1,0(s2)
47c01434:	3c0647c0 	lui	a2,0x47c0
47c01438:	3c0f47c0 	lui	t7,0x47c0
47c0143c:	3c0d47c0 	lui	t5,0x47c0
47c01440:	24c43d58 	addiu	a0,a2,15704
47c01444:	240e0163 	li	t6,355
47c01448:	25ac36a8 	addiu	t4,t5,13992
47c0144c:	00403021 	move	a2,v0
47c01450:	25e73c54 	addiu	a3,t7,15444
47c01454:	afae0010 	sw	t6,16(sp)
47c01458:	0df00cfc 	jal	47c033f0 <printf>
47c0145c:	afac0014 	sw	t4,20(sp)
47c01460:	1000ff66 	b	47c011fc <_scene_desktop_proc_gui+0x5c>
47c01464:	02202821 	move	a1,s1
47c01468:	10a20026 	beq	a1,v0,47c01504 <_scene_desktop_proc_gui+0x364>
47c0146c:	0045482b 	sltu	t1,v0,a1
47c01470:	5520ffdb 	bnezl	t1,47c013e0 <_scene_desktop_proc_gui+0x240>
47c01474:	3c112400 	lui	s1,0x2400
47c01478:	34e20200 	ori	v0,a3,0x200
47c0147c:	54a2ff5e 	bnel	a1,v0,47c011f8 <_scene_desktop_proc_gui+0x58>
47c01480:	00008821 	move	s1,zero
47c01484:	3c1f47c0 	lui	ra,0x47c0
47c01488:	8fe65208 	lw	a2,21000(ra)
47c0148c:	8cd90024 	lw	t9,36(a2)
47c01490:	1720ff5a 	bnez	t9,47c011fc <_scene_desktop_proc_gui+0x5c>
47c01494:	00002821 	move	a1,zero
47c01498:	8cd001fc 	lw	s0,508(a2)
47c0149c:	00c02021 	move	a0,a2
47c014a0:	26020001 	addiu	v0,s0,1
47c014a4:	2848001e 	slti	t0,v0,30
47c014a8:	0008100a 	movz	v0,zero,t0
47c014ac:	acc201fc 	sw	v0,508(a2)
47c014b0:	1000ff9f 	b	47c01330 <_scene_desktop_proc_gui+0x190>
47c014b4:	acd00200 	sw	s0,512(a2)
47c014b8:	3c0547c0 	lui	a1,0x47c0
47c014bc:	8ca45208 	lw	a0,21000(a1)
47c014c0:	8c860024 	lw	a2,36(a0)
47c014c4:	14c0ff4d 	bnez	a2,47c011fc <_scene_desktop_proc_gui+0x5c>
47c014c8:	00002821 	move	a1,zero
47c014cc:	8c9201fc 	lw	s2,508(a0)
47c014d0:	2643ffff 	addiu	v1,s2,-1
47c014d4:	04600026 	bltz	v1,47c01570 <_scene_desktop_proc_gui+0x3d0>
47c014d8:	ac920200 	sw	s2,512(a0)
47c014dc:	1000ff94 	b	47c01330 <_scene_desktop_proc_gui+0x190>
47c014e0:	ac8301fc 	sw	v1,508(a0)
47c014e4:	10a2fff4 	beq	a1,v0,47c014b8 <_scene_desktop_proc_gui+0x318>
47c014e8:	34620200 	ori	v0,v1,0x200
47c014ec:	1000ffe3 	b	47c0147c <_scene_desktop_proc_gui+0x2dc>
47c014f0:	00000000 	nop
47c014f4:	0df008db 	jal	47c0236c <volumebar_paint>
47c014f8:	24110001 	li	s1,1
47c014fc:	1000ff3f 	b	47c011fc <_scene_desktop_proc_gui+0x5c>
47c01500:	02202821 	move	a1,s1
47c01504:	24040800 	li	a0,2048
47c01508:	0df00ce6 	jal	47c03398 <gui_wm_send_key_message>
47c0150c:	3c052000 	lui	a1,0x2000
47c01510:	24040800 	li	a0,2048
47c01514:	0df00ce6 	jal	47c03398 <gui_wm_send_key_message>
47c01518:	3c050400 	lui	a1,0x400
47c0151c:	1000ff37 	b	47c011fc <_scene_desktop_proc_gui+0x5c>
47c01520:	02202821 	move	a1,s1
47c01524:	8ce35208 	lw	v1,21000(a3)
47c01528:	8c690024 	lw	t1,36(v1)
47c0152c:	1520ff33 	bnez	t1,47c011fc <_scene_desktop_proc_gui+0x5c>
47c01530:	00002821 	move	a1,zero
47c01534:	0df00078 	jal	47c001e0 <save_launcher_parameter>
47c01538:	00000000 	nop
47c0153c:	8e0401ec 	lw	a0,492(s0)
47c01540:	8e0201fc 	lw	v0,508(s0)
47c01544:	18400006 	blez	v0,47c01560 <_scene_desktop_proc_gui+0x3c0>
47c01548:	ae0401e8 	sw	a0,488(s0)
47c0154c:	00401821 	move	v1,v0
47c01550:	8c840034 	lw	a0,52(a0)
47c01554:	2463ffff 	addiu	v1,v1,-1
47c01558:	1460fffd 	bnez	v1,47c01550 <_scene_desktop_proc_gui+0x3b0>
47c0155c:	ae0401e8 	sw	a0,488(s0)
47c01560:	0df00332 	jal	47c00cc8 <_scene_desktop_quit>
47c01564:	00000000 	nop
47c01568:	1000ff24 	b	47c011fc <_scene_desktop_proc_gui+0x5c>
47c0156c:	02202821 	move	a1,s1
47c01570:	2418001d 	li	t8,29
47c01574:	1000ff6e 	b	47c01330 <_scene_desktop_proc_gui+0x190>
47c01578:	ac9801fc 	sw	t8,508(a0)
47c0157c:	24a20004 	addiu	v0,a1,4
47c01580:	1000ff6a 	b	47c0132c <_scene_desktop_proc_gui+0x18c>
47c01584:	acc201fc 	sw	v0,508(a2)
47c01588:	24a2fffc 	addiu	v0,a1,-4
47c0158c:	1000ff67 	b	47c0132c <_scene_desktop_proc_gui+0x18c>
47c01590:	acc201fc 	sw	v0,508(a2)

47c01594 <_scene_desktop_callback>:
47c01594:	3c0547c0 	lui	a1,0x47c0
47c01598:	8ca3520c 	lw	v1,21004(a1)
47c0159c:	27bdffe0 	addiu	sp,sp,-32
47c015a0:	24020001 	li	v0,1
47c015a4:	afb00010 	sw	s0,16(sp)
47c015a8:	afbf0018 	sw	ra,24(sp)
47c015ac:	afb10014 	sw	s1,20(sp)
47c015b0:	10620023 	beq	v1,v0,47c01640 <_scene_desktop_callback+0xac>
47c015b4:	00808021 	move	s0,a0
47c015b8:	0df00901 	jal	47c02404 <canvas_get_focus>
47c015bc:	3c1147c0 	lui	s1,0x47c0
47c015c0:	8e235208 	lw	v1,21000(s1)
47c015c4:	8c640028 	lw	a0,40(v1)
47c015c8:	14800014 	bnez	a0,47c0161c <_scene_desktop_callback+0x88>
47c015cc:	00402821 	move	a1,v0
47c015d0:	8c640024 	lw	a0,36(v1)
47c015d4:	50800005 	beqzl	a0,47c015ec <_scene_desktop_callback+0x58>
47c015d8:	8c64002c 	lw	a0,44(v1)
47c015dc:	8c870004 	lw	a3,4(a0)
47c015e0:	10e5001c 	beq	a3,a1,47c01654 <_scene_desktop_callback+0xc0>
47c015e4:	00000000 	nop
47c015e8:	8c64002c 	lw	a0,44(v1)
47c015ec:	50800005 	beqzl	a0,47c01604 <_scene_desktop_callback+0x70>
47c015f0:	00602021 	move	a0,v1
47c015f4:	8c880000 	lw	t0,0(a0)
47c015f8:	1105001a 	beq	t0,a1,47c01664 <_scene_desktop_callback+0xd0>
47c015fc:	02002821 	move	a1,s0
47c01600:	00602021 	move	a0,v1
47c01604:	02002821 	move	a1,s0
47c01608:	8fbf0018 	lw	ra,24(sp)
47c0160c:	8fb10014 	lw	s1,20(sp)
47c01610:	8fb00010 	lw	s0,16(sp)
47c01614:	09f00468 	j	47c011a0 <_scene_desktop_proc_gui>
47c01618:	27bd0020 	addiu	sp,sp,32
47c0161c:	8c860010 	lw	a2,16(a0)
47c01620:	54c2ffec 	bnel	a2,v0,47c015d4 <_scene_desktop_callback+0x40>
47c01624:	8c640024 	lw	a0,36(v1)
47c01628:	02002821 	move	a1,s0
47c0162c:	8fbf0018 	lw	ra,24(sp)
47c01630:	8fb10014 	lw	s1,20(sp)
47c01634:	8fb00010 	lw	s0,16(sp)
47c01638:	09f008d2 	j	47c02348 <volumebar_proc_gui>
47c0163c:	27bd0020 	addiu	sp,sp,32
47c01640:	8fbf0018 	lw	ra,24(sp)
47c01644:	8fb10014 	lw	s1,20(sp)
47c01648:	8fb00010 	lw	s0,16(sp)
47c0164c:	03e00008 	jr	ra
47c01650:	27bd0020 	addiu	sp,sp,32
47c01654:	0df008c0 	jal	47c02300 <menuview_proc_gui>
47c01658:	02002821 	move	a1,s0
47c0165c:	1000ffe9 	b	47c01604 <_scene_desktop_callback+0x70>
47c01660:	8e245208 	lw	a0,21000(s1)
47c01664:	8fbf0018 	lw	ra,24(sp)
47c01668:	8fb10014 	lw	s1,20(sp)
47c0166c:	8fb00010 	lw	s0,16(sp)
47c01670:	09f008c6 	j	47c02318 <msgbox_proc_gui>
47c01674:	27bd0020 	addiu	sp,sp,32

47c01678 <_scene_desktop_proc_sys>:
47c01678:	27bdfbe0 	addiu	sp,sp,-1056
47c0167c:	afbf0418 	sw	ra,1048(sp)
47c01680:	8c830000 	lw	v1,0(a0)
47c01684:	240207db 	li	v0,2011
47c01688:	10620026 	beq	v1,v0,47c01724 <_scene_desktop_proc_sys+0xac>
47c0168c:	00802821 	move	a1,a0
47c01690:	2c6407dc 	sltiu	a0,v1,2012
47c01694:	1480000e 	bnez	a0,47c016d0 <_scene_desktop_proc_sys+0x58>
47c01698:	240603e9 	li	a2,1001
47c0169c:	240707de 	li	a3,2014
47c016a0:	10670018 	beq	v1,a3,47c01704 <_scene_desktop_proc_sys+0x8c>
47c016a4:	24080fba 	li	t0,4026
47c016a8:	10680006 	beq	v1,t0,47c016c4 <_scene_desktop_proc_sys+0x4c>
47c016ac:	8fbf0418 	lw	ra,1048(sp)
47c016b0:	3c0f47c0 	lui	t7,0x47c0
47c016b4:	8dee5208 	lw	t6,21000(t7)
47c016b8:	8dc4002c 	lw	a0,44(t6)
47c016bc:	14800021 	bnez	a0,47c01744 <_scene_desktop_proc_sys+0xcc>
47c016c0:	8fbf0418 	lw	ra,1048(sp)
47c016c4:	00001021 	move	v0,zero
47c016c8:	03e00008 	jr	ra
47c016cc:	27bd0420 	addiu	sp,sp,1056
47c016d0:	1466fff8 	bne	v1,a2,47c016b4 <_scene_desktop_proc_sys+0x3c>
47c016d4:	3c0f47c0 	lui	t7,0x47c0
47c016d8:	240d0001 	li	t5,1
47c016dc:	3c0c47c0 	lui	t4,0x47c0
47c016e0:	0df00928 	jal	47c024a0 <exit_msg_loop>
47c016e4:	ad8d520c 	sw	t5,21004(t4)
47c016e8:	3c0b47c0 	lui	t3,0x47c0
47c016ec:	8d6a5208 	lw	t2,21000(t3)
47c016f0:	8fbf0418 	lw	ra,1048(sp)
47c016f4:	00001021 	move	v0,zero
47c016f8:	27bd0420 	addiu	sp,sp,1056
47c016fc:	03e00008 	jr	ra
47c01700:	ad400218 	sw	zero,536(t2)
47c01704:	0df0042d 	jal	47c010b4 <_scene_desktop_set_default_font>
47c01708:	00000000 	nop
47c0170c:	0df00931 	jal	47c024c4 <enter_foreground_mode>
47c01710:	00000000 	nop
47c01714:	3c0347c0 	lui	v1,0x47c0
47c01718:	8c655208 	lw	a1,21000(v1)
47c0171c:	0df00ce0 	jal	47c03380 <gui_wm_set_focus>
47c01720:	8ca40034 	lw	a0,52(a1)
47c01724:	27a40010 	addiu	a0,sp,16
47c01728:	24090001 	li	t1,1
47c0172c:	0df0091c 	jal	47c02470 <reply_sync_msg>
47c01730:	afa90010 	sw	t1,16(sp)
47c01734:	8fbf0418 	lw	ra,1048(sp)
47c01738:	00001021 	move	v0,zero
47c0173c:	03e00008 	jr	ra
47c01740:	27bd0420 	addiu	sp,sp,1056
47c01744:	0df008c9 	jal	47c02324 <msgbox_proc_sys>
47c01748:	00000000 	nop
47c0174c:	8fbf0418 	lw	ra,1048(sp)
47c01750:	00001021 	move	v0,zero
47c01754:	03e00008 	jr	ra
47c01758:	27bd0420 	addiu	sp,sp,1056

47c0175c <launcher_scene_desktop>:
47c0175c:	27bde770 	addiu	sp,sp,-6288
47c01760:	3c0547c0 	lui	a1,0x47c0
47c01764:	afb5187c 	sw	s5,6268(sp)
47c01768:	3c0247c0 	lui	v0,0x47c0
47c0176c:	24b53c54 	addiu	s5,a1,15444
47c01770:	3c0747c0 	lui	a3,0x47c0
47c01774:	24e736d4 	addiu	a3,a3,14036
47c01778:	02a02821 	move	a1,s5
47c0177c:	24060263 	li	a2,611
47c01780:	afb41878 	sw	s4,6264(sp)
47c01784:	0080a021 	move	s4,a0
47c01788:	24443d9c 	addiu	a0,v0,15772
47c0178c:	afbf188c 	sw	ra,6284(sp)
47c01790:	afbe1888 	sw	s8,6280(sp)
47c01794:	afb71884 	sw	s7,6276(sp)
47c01798:	afb61880 	sw	s6,6272(sp)
47c0179c:	afb31874 	sw	s3,6260(sp)
47c017a0:	afb21870 	sw	s2,6256(sp)
47c017a4:	afb1186c 	sw	s1,6252(sp)
47c017a8:	0df00cfc 	jal	47c033f0 <printf>
47c017ac:	afb01868 	sw	s0,6248(sp)
47c017b0:	3c0347c0 	lui	v1,0x47c0
47c017b4:	247e3664 	addiu	s8,v1,13924
47c017b8:	0df008f5 	jal	47c023d4 <sys_pm_set_clk_domain>
47c017bc:	03c02021 	move	a0,s8
47c017c0:	3c0447c0 	lui	a0,0x47c0
47c017c4:	24843dc8 	addiu	a0,a0,15816
47c017c8:	0df00d08 	jal	47c03420 <dlopen>
47c017cc:	24050001 	li	a1,1
47c017d0:	1440002c 	bnez	v0,47c01884 <launcher_scene_desktop+0x128>
47c017d4:	ae820000 	sw	v0,0(s4)
47c017d8:	0df009aa 	jal	47c026a8 <__errno>
47c017dc:	00000000 	nop
47c017e0:	0df009a7 	jal	47c0269c <getpid>
47c017e4:	00408021 	move	s0,v0
47c017e8:	3c0647c0 	lui	a2,0x47c0
47c017ec:	2403026b 	li	v1,619
47c017f0:	3c0e47c0 	lui	t6,0x47c0
47c017f4:	8e050000 	lw	a1,0(s0)
47c017f8:	24c43dd0 	addiu	a0,a2,15824
47c017fc:	02a03821 	move	a3,s5
47c01800:	00403021 	move	a2,v0
47c01804:	afa30010 	sw	v1,16(sp)
47c01808:	25c236e8 	addiu	v0,t6,14056
47c0180c:	0df00cfc 	jal	47c033f0 <printf>
47c01810:	afa20014 	sw	v0,20(sp)
47c01814:	0df009aa 	jal	47c026a8 <__errno>
47c01818:	00000000 	nop
47c0181c:	0df009a7 	jal	47c0269c <getpid>
47c01820:	00408021 	move	s0,v0
47c01824:	3c0447c0 	lui	a0,0x47c0
47c01828:	8e050000 	lw	a1,0(s0)
47c0182c:	24843e08 	addiu	a0,a0,15880
47c01830:	00403021 	move	a2,v0
47c01834:	02a03821 	move	a3,s5
47c01838:	24030454 	li	v1,1108
47c0183c:	3c1947c0 	lui	t9,0x47c0
47c01840:	273436bc 	addiu	s4,t9,14012
47c01844:	afa30010 	sw	v1,16(sp)
47c01848:	0df00cfc 	jal	47c033f0 <printf>
47c0184c:	afb40014 	sw	s4,20(sp)
47c01850:	2402ffff 	li	v0,-1
47c01854:	8fbf188c 	lw	ra,6284(sp)
47c01858:	8fbe1888 	lw	s8,6280(sp)
47c0185c:	8fb71884 	lw	s7,6276(sp)
47c01860:	8fb61880 	lw	s6,6272(sp)
47c01864:	8fb5187c 	lw	s5,6268(sp)
47c01868:	8fb41878 	lw	s4,6264(sp)
47c0186c:	8fb31874 	lw	s3,6260(sp)
47c01870:	8fb21870 	lw	s2,6256(sp)
47c01874:	8fb1186c 	lw	s1,6252(sp)
47c01878:	8fb01868 	lw	s0,6248(sp)
47c0187c:	03e00008 	jr	ra
47c01880:	27bd1890 	addiu	sp,sp,6288
47c01884:	3c0f47c0 	lui	t7,0x47c0
47c01888:	8e8501fc 	lw	a1,508(s4)
47c0188c:	25e43e40 	addiu	a0,t7,15936
47c01890:	3c1347c0 	lui	s3,0x47c0
47c01894:	0df00cfc 	jal	47c033f0 <printf>
47c01898:	ae745208 	sw	s4,21000(s3)
47c0189c:	0df008fb 	jal	47c023ec <sys_get_common_theme_res_dir>
47c018a0:	00000000 	nop
47c018a4:	3c0e47c0 	lui	t6,0x47c0
47c018a8:	3c0d47c0 	lui	t5,0x47c0
47c018ac:	25d13e4c 	addiu	s1,t6,15948
47c018b0:	25b63e58 	addiu	s6,t5,15960
47c018b4:	27b20428 	addiu	s2,sp,1064
47c018b8:	02202821 	move	a1,s1
47c018bc:	00403021 	move	a2,v0
47c018c0:	02c03821 	move	a3,s6
47c018c4:	0df009b2 	jal	47c026c8 <sprintf>
47c018c8:	02402021 	move	a0,s2
47c018cc:	02402021 	move	a0,s2
47c018d0:	0df008f2 	jal	47c023c8 <open_style_file>
47c018d4:	8e775208 	lw	s7,21000(s3)
47c018d8:	0df00964 	jal	47c02590 <sys_get_app_theme_res_dir>
47c018dc:	aee20010 	sw	v0,16(s7)
47c018e0:	3c0c47c0 	lui	t4,0x47c0
47c018e4:	25973e64 	addiu	s7,t4,15972
47c018e8:	27b00828 	addiu	s0,sp,2088
47c018ec:	02202821 	move	a1,s1
47c018f0:	00403021 	move	a2,v0
47c018f4:	02e03821 	move	a3,s7
47c018f8:	0df009b2 	jal	47c026c8 <sprintf>
47c018fc:	02002021 	move	a0,s0
47c01900:	02002021 	move	a0,s0
47c01904:	0df008f2 	jal	47c023c8 <open_style_file>
47c01908:	8e725208 	lw	s2,21000(s3)
47c0190c:	0df0095e 	jal	47c02578 <sty_get_view_rotation>
47c01910:	ae42000c 	sw	v0,12(s2)
47c01914:	00408821 	move	s1,v0
47c01918:	0df00961 	jal	47c02584 <sty_set_screen_rotation>
47c0191c:	00402021 	move	a0,v0
47c01920:	3a2b00b4 	xori	t3,s1,0xb4
47c01924:	2d6a0001 	sltiu	t2,t3,1
47c01928:	2e290001 	sltiu	t1,s1,1
47c0192c:	012a4025 	or	t0,t1,t2
47c01930:	15000015 	bnez	t0,47c01988 <launcher_scene_desktop+0x22c>
47c01934:	8e715208 	lw	s1,21000(s3)
47c01938:	8e625208 	lw	v0,21000(s3)
47c0193c:	8c440018 	lw	a0,24(v0)
47c01940:	10800004 	beqz	a0,47c01954 <launcher_scene_desktop+0x1f8>
47c01944:	00000000 	nop
47c01948:	8c5f0014 	lw	ra,20(v0)
47c0194c:	17e0001a 	bnez	ra,47c019b8 <launcher_scene_desktop+0x25c>
47c01950:	00000000 	nop
47c01954:	0df009aa 	jal	47c026a8 <__errno>
47c01958:	3c1647c0 	lui	s6,0x47c0
47c0195c:	0df009a7 	jal	47c0269c <getpid>
47c01960:	0040f021 	move	s8,v0
47c01964:	3c1347c0 	lui	s3,0x47c0
47c01968:	8fc50000 	lw	a1,0(s8)
47c0196c:	00403021 	move	a2,v0
47c01970:	241401c1 	li	s4,449
47c01974:	26c43e70 	addiu	a0,s6,15984
47c01978:	02a03821 	move	a3,s5
47c0197c:	266236fc 	addiu	v0,s3,14076
47c01980:	1000ffa2 	b	47c0180c <launcher_scene_desktop+0xb0>
47c01984:	afb40010 	sw	s4,16(sp)
47c01988:	3c195b65 	lui	t9,0x5b65
47c0198c:	8e240010 	lw	a0,16(s1)
47c01990:	0df008e2 	jal	47c02388 <load_scene>
47c01994:	372592b2 	ori	a1,t9,0x92b2
47c01998:	8e705208 	lw	s0,21000(s3)
47c0199c:	3c18e9dc 	lui	t8,0xe9dc
47c019a0:	8e04000c 	lw	a0,12(s0)
47c019a4:	ae220018 	sw	v0,24(s1)
47c019a8:	0df008e2 	jal	47c02388 <load_scene>
47c019ac:	37058b71 	ori	a1,t8,0x8b71
47c019b0:	1000ffe1 	b	47c01938 <launcher_scene_desktop+0x1dc>
47c019b4:	ae020014 	sw	v0,20(s0)
47c019b8:	0df00952 	jal	47c02548 <sty_set_common_scene>
47c019bc:	00000000 	nop
47c019c0:	8e6b5208 	lw	t3,21000(s3)
47c019c4:	27b10c30 	addiu	s1,sp,3120
47c019c8:	0df0094c 	jal	47c02530 <sty_set_app_scene>
47c019cc:	8d640014 	lw	a0,20(t3)
47c019d0:	8e6a5208 	lw	t2,21000(s3)
47c019d4:	8d490014 	lw	t1,20(t2)
47c019d8:	81250007 	lb	a1,7(t1)
47c019dc:	81280005 	lb	t0,5(t1)
47c019e0:	91270006 	lbu	a3,6(t1)
47c019e4:	91230004 	lbu	v1,4(t1)
47c019e8:	00083200 	sll	a2,t0,0x8
47c019ec:	00051200 	sll	v0,a1,0x8
47c019f0:	00c32025 	or	a0,a2,v1
47c019f4:	0df00904 	jal	47c02410 <sty_set_screen_size>
47c019f8:	00472825 	or	a1,v0,a3
47c019fc:	0df008fb 	jal	47c023ec <sys_get_common_theme_res_dir>
47c01a00:	00000000 	nop
47c01a04:	3c0447c0 	lui	a0,0x47c0
47c01a08:	24903eb0 	addiu	s0,a0,16048
47c01a0c:	00403021 	move	a2,v0
47c01a10:	02202021 	move	a0,s1
47c01a14:	02002821 	move	a1,s0
47c01a18:	0df009b2 	jal	47c026c8 <sprintf>
47c01a1c:	02c03821 	move	a3,s6
47c01a20:	0df00934 	jal	47c024d0 <sty_open_common_pic_res>
47c01a24:	02202021 	move	a0,s1
47c01a28:	14400013 	bnez	v0,47c01a78 <launcher_scene_desktop+0x31c>
47c01a2c:	00000000 	nop
47c01a30:	0df009aa 	jal	47c026a8 <__errno>
47c01a34:	00000000 	nop
47c01a38:	0df009a7 	jal	47c0269c <getpid>
47c01a3c:	0040b821 	move	s7,v0
47c01a40:	3c0c47c0 	lui	t4,0x47c0
47c01a44:	240301d0 	li	v1,464
47c01a48:	3c0d47c0 	lui	t5,0x47c0
47c01a4c:	8ee50000 	lw	a1,0(s7)
47c01a50:	00403021 	move	a2,v0
47c01a54:	25843ebc 	addiu	a0,t4,16060
47c01a58:	02a03821 	move	a3,s5
47c01a5c:	afa30010 	sw	v1,16(sp)
47c01a60:	25a236fc 	addiu	v0,t5,14076
47c01a64:	afa20014 	sw	v0,20(sp)
47c01a68:	0df00cfc 	jal	47c033f0 <printf>
47c01a6c:	afb10018 	sw	s1,24(sp)
47c01a70:	1000ff68 	b	47c01814 <launcher_scene_desktop+0xb8>
47c01a74:	00000000 	nop
47c01a78:	0df00964 	jal	47c02590 <sys_get_app_theme_res_dir>
47c01a7c:	00000000 	nop
47c01a80:	27b11030 	addiu	s1,sp,4144
47c01a84:	02202021 	move	a0,s1
47c01a88:	02002821 	move	a1,s0
47c01a8c:	00403021 	move	a2,v0
47c01a90:	0df009b2 	jal	47c026c8 <sprintf>
47c01a94:	02e03821 	move	a3,s7
47c01a98:	0df00940 	jal	47c02500 <sty_open_app_pic_res>
47c01a9c:	02202021 	move	a0,s1
47c01aa0:	10400024 	beqz	v0,47c01b34 <launcher_scene_desktop+0x3d8>
47c01aa4:	00000000 	nop
47c01aa8:	0df008fe 	jal	47c023f8 <sys_get_common_string_res_dir>
47c01aac:	00000000 	nop
47c01ab0:	0df0096a 	jal	47c025a8 <sys_get_cur_language_codes>
47c01ab4:	00408021 	move	s0,v0
47c01ab8:	3c0e47c0 	lui	t6,0x47c0
47c01abc:	25d23ef0 	addiu	s2,t6,16112
47c01ac0:	27b11430 	addiu	s1,sp,5168
47c01ac4:	02202021 	move	a0,s1
47c01ac8:	02003021 	move	a2,s0
47c01acc:	02c03821 	move	a3,s6
47c01ad0:	02402821 	move	a1,s2
47c01ad4:	0df009b2 	jal	47c026c8 <sprintf>
47c01ad8:	afa20010 	sw	v0,16(sp)
47c01adc:	0df00937 	jal	47c024dc <sty_open_common_str_res>
47c01ae0:	02202021 	move	a0,s1
47c01ae4:	14400020 	bnez	v0,47c01b68 <launcher_scene_desktop+0x40c>
47c01ae8:	00000000 	nop
47c01aec:	0df009aa 	jal	47c026a8 <__errno>
47c01af0:	00000000 	nop
47c01af4:	0df009a7 	jal	47c0269c <getpid>
47c01af8:	00409821 	move	s3,v0
47c01afc:	3c0f47c0 	lui	t7,0x47c0
47c01b00:	24030205 	li	v1,517
47c01b04:	3c1947c0 	lui	t9,0x47c0
47c01b08:	8e650000 	lw	a1,0(s3)
47c01b0c:	00403021 	move	a2,v0
47c01b10:	25e43ebc 	addiu	a0,t7,16060
47c01b14:	02a03821 	move	a3,s5
47c01b18:	afa30010 	sw	v1,16(sp)
47c01b1c:	27223718 	addiu	v0,t9,14104
47c01b20:	afa20014 	sw	v0,20(sp)
47c01b24:	0df00cfc 	jal	47c033f0 <printf>
47c01b28:	afb10018 	sw	s1,24(sp)
47c01b2c:	1000ff39 	b	47c01814 <launcher_scene_desktop+0xb8>
47c01b30:	00000000 	nop
47c01b34:	0df009aa 	jal	47c026a8 <__errno>
47c01b38:	3c1247c0 	lui	s2,0x47c0
47c01b3c:	0df009a7 	jal	47c0269c <getpid>
47c01b40:	00408021 	move	s0,v0
47c01b44:	8e050000 	lw	a1,0(s0)
47c01b48:	3c0d47c0 	lui	t5,0x47c0
47c01b4c:	00403021 	move	a2,v0
47c01b50:	240301d8 	li	v1,472
47c01b54:	26443ebc 	addiu	a0,s2,16060
47c01b58:	02a03821 	move	a3,s5
47c01b5c:	25a236fc 	addiu	v0,t5,14076
47c01b60:	1000ffc0 	b	47c01a64 <launcher_scene_desktop+0x308>
47c01b64:	afa30010 	sw	v1,16(sp)
47c01b68:	0df00967 	jal	47c0259c <sys_get_app_string_res_dir>
47c01b6c:	00000000 	nop
47c01b70:	0df0096a 	jal	47c025a8 <sys_get_cur_language_codes>
47c01b74:	0040b021 	move	s6,v0
47c01b78:	02202021 	move	a0,s1
47c01b7c:	02402821 	move	a1,s2
47c01b80:	02c03021 	move	a2,s6
47c01b84:	02e03821 	move	a3,s7
47c01b88:	0df009b2 	jal	47c026c8 <sprintf>
47c01b8c:	afa20010 	sw	v0,16(sp)
47c01b90:	0df00943 	jal	47c0250c <sty_open_app_str_res>
47c01b94:	02202021 	move	a0,s1
47c01b98:	1440000f 	bnez	v0,47c01bd8 <launcher_scene_desktop+0x47c>
47c01b9c:	00000000 	nop
47c01ba0:	0df009aa 	jal	47c026a8 <__errno>
47c01ba4:	00000000 	nop
47c01ba8:	0df009a7 	jal	47c0269c <getpid>
47c01bac:	0040a021 	move	s4,v0
47c01bb0:	8e850000 	lw	a1,0(s4)
47c01bb4:	3c1847c0 	lui	t8,0x47c0
47c01bb8:	3c1947c0 	lui	t9,0x47c0
47c01bbc:	00403021 	move	a2,v0
47c01bc0:	2403020f 	li	v1,527
47c01bc4:	27043ebc 	addiu	a0,t8,16060
47c01bc8:	02a03821 	move	a3,s5
47c01bcc:	27223718 	addiu	v0,t9,14104
47c01bd0:	1000ffd3 	b	47c01b20 <launcher_scene_desktop+0x3c4>
47c01bd4:	afa30010 	sw	v1,16(sp)
47c01bd8:	0df00955 	jal	47c02554 <sty_set_text_encoding>
47c01bdc:	24040001 	li	a0,1
47c01be0:	0df0096d 	jal	47c025b4 <sys_get_cur_language_id>
47c01be4:	00000000 	nop
47c01be8:	0df00cc8 	jal	47c03320 <gui_set_language_mode>
47c01bec:	00402021 	move	a0,v0
47c01bf0:	0df0042d 	jal	47c010b4 <_scene_desktop_set_default_font>
47c01bf4:	00000000 	nop
47c01bf8:	1040ff06 	beqz	v0,47c01814 <launcher_scene_desktop+0xb8>
47c01bfc:	00000000 	nop
47c01c00:	0df00008 	jal	47c00020 <desktop_load_style>
47c01c04:	02802021 	move	a0,s4
47c01c08:	8e900014 	lw	s0,20(s4)
47c01c0c:	3c0247c0 	lui	v0,0x47c0
47c01c10:	820c0007 	lb	t4,7(s0)
47c01c14:	820d0001 	lb	t5,1(s0)
47c01c18:	82120003 	lb	s2,3(s0)
47c01c1c:	82170005 	lb	s7,5(s0)
47c01c20:	920b0000 	lbu	t3,0(s0)
47c01c24:	92080002 	lbu	t0,2(s0)
47c01c28:	92090004 	lbu	t1,4(s0)
47c01c2c:	920a0006 	lbu	t2,6(s0)
47c01c30:	000d2200 	sll	a0,t5,0x8
47c01c34:	000c3a00 	sll	a3,t4,0x8
47c01c38:	00122a00 	sll	a1,s2,0x8
47c01c3c:	00173200 	sll	a2,s7,0x8
47c01c40:	008b2025 	or	a0,a0,t3
47c01c44:	24030002 	li	v1,2
47c01c48:	245f1594 	addiu	ra,v0,5524
47c01c4c:	00a82825 	or	a1,a1,t0
47c01c50:	00c93025 	or	a2,a2,t1
47c01c54:	00ea3825 	or	a3,a3,t2
47c01c58:	afa30010 	sw	v1,16(sp)
47c01c5c:	afbf0014 	sw	ra,20(sp)
47c01c60:	afa00018 	sw	zero,24(sp)
47c01c64:	0df00cdd 	jal	47c03374 <gui_wm_create_window>
47c01c68:	2411ffff 	li	s1,-1
47c01c6c:	00402021 	move	a0,v0
47c01c70:	105100c5 	beq	v0,s1,47c01f88 <launcher_scene_desktop+0x82c>
47c01c74:	ae820034 	sw	v0,52(s4)
47c01c78:	0df00ce9 	jal	47c033a4 <gui_dc_get>
47c01c7c:	00000000 	nop
47c01c80:	8e840034 	lw	a0,52(s4)
47c01c84:	0df00ce0 	jal	47c03380 <gui_wm_set_focus>
47c01c88:	ae820038 	sw	v0,56(s4)
47c01c8c:	8e840038 	lw	a0,56(s4)
47c01c90:	24050008 	li	a1,8
47c01c94:	0df00cd1 	jal	47c03344 <gui_fb_device_control>
47c01c98:	2686003c 	addiu	a2,s4,60
47c01c9c:	0df00365 	jal	47c00d94 <_create_headbar>
47c01ca0:	24040004 	li	a0,4
47c01ca4:	1040fedb 	beqz	v0,47c01814 <launcher_scene_desktop+0xb8>
47c01ca8:	3c1847c0 	lui	t8,0x47c0
47c01cac:	8e715208 	lw	s1,21000(s3)
47c01cb0:	0df008cc 	jal	47c02330 <msgbox_create>
47c01cb4:	27040cfc 	addiu	a0,t8,3324
47c01cb8:	8e765208 	lw	s6,21000(s3)
47c01cbc:	ae22002c 	sw	v0,44(s1)
47c01cc0:	8ecf002c 	lw	t7,44(s6)
47c01cc4:	11e000bd 	beqz	t7,47c01fbc <launcher_scene_desktop+0x860>
47c01cc8:	00000000 	nop
47c01ccc:	0df00907 	jal	47c0241c <sys_get_default_displayer>
47c01cd0:	27a40c28 	addiu	a0,sp,3112
47c01cd4:	24190001 	li	t9,1
47c01cd8:	105900a4 	beq	v0,t9,47c01f6c <launcher_scene_desktop+0x810>
47c01cdc:	00401821 	move	v1,v0
47c01ce0:	ae80021c 	sw	zero,540(s4)
47c01ce4:	8e8701e4 	lw	a3,484(s4)
47c01ce8:	8ce30038 	lw	v1,56(a3)
47c01cec:	106000ef 	beqz	v1,47c020ac <launcher_scene_desktop+0x950>
47c01cf0:	8e665208 	lw	a2,21000(s3)
47c01cf4:	3c1247c0 	lui	s2,0x47c0
47c01cf8:	8cca0024 	lw	t2,36(a2)
47c01cfc:	154000e3 	bnez	t2,47c0208c <launcher_scene_desktop+0x930>
47c01d00:	02802021 	move	a0,s4
47c01d04:	0df003a8 	jal	47c00ea0 <_delete_headbar>
47c01d08:	00000000 	nop
47c01d0c:	0df00365 	jal	47c00d94 <_create_headbar>
47c01d10:	00002021 	move	a0,zero
47c01d14:	3c0547c0 	lui	a1,0x47c0
47c01d18:	8e575208 	lw	s7,21000(s2)
47c01d1c:	24a50ef0 	addiu	a1,a1,3824
47c01d20:	24040002 	li	a0,2
47c01d24:	afa01830 	sw	zero,6192(sp)
47c01d28:	afa01834 	sw	zero,6196(sp)
47c01d2c:	afa01838 	sw	zero,6200(sp)
47c01d30:	afa0183c 	sw	zero,6204(sp)
47c01d34:	afa01840 	sw	zero,6208(sp)
47c01d38:	afa01844 	sw	zero,6212(sp)
47c01d3c:	afa01848 	sw	zero,6216(sp)
47c01d40:	afa0184c 	sw	zero,6220(sp)
47c01d44:	afa01850 	sw	zero,6224(sp)
47c01d48:	afa01854 	sw	zero,6228(sp)
47c01d4c:	afa01858 	sw	zero,6232(sp)
47c01d50:	afa0185c 	sw	zero,6236(sp)
47c01d54:	0df008b7 	jal	47c022dc <menuview_create>
47c01d58:	afa01860 	sw	zero,6240(sp)
47c01d5c:	8e515208 	lw	s1,21000(s2)
47c01d60:	aee20024 	sw	v0,36(s7)
47c01d64:	8e290024 	lw	t1,36(s1)
47c01d68:	152000a6 	bnez	t1,47c02004 <launcher_scene_desktop+0x8a8>
47c01d6c:	00000000 	nop
47c01d70:	0df009aa 	jal	47c026a8 <__errno>
47c01d74:	00000000 	nop
47c01d78:	0df009a7 	jal	47c0269c <getpid>
47c01d7c:	00409021 	move	s2,v0
47c01d80:	3c0847c0 	lui	t0,0x47c0
47c01d84:	8e450000 	lw	a1,0(s2)
47c01d88:	25043f00 	addiu	a0,t0,16128
47c01d8c:	00403021 	move	a2,v0
47c01d90:	02a03821 	move	a3,s5
47c01d94:	240300c0 	li	v1,192
47c01d98:	3c0d47c0 	lui	t5,0x47c0
47c01d9c:	25ac3744 	addiu	t4,t5,14148
47c01da0:	afa30010 	sw	v1,16(sp)
47c01da4:	0df00cfc 	jal	47c033f0 <printf>
47c01da8:	afac0014 	sw	t4,20(sp)
47c01dac:	8e675208 	lw	a3,21000(s3)
47c01db0:	24020001 	li	v0,1
47c01db4:	8ce30004 	lw	v1,4(a3)
47c01db8:	1062008d 	beq	v1,v0,47c01ff0 <launcher_scene_desktop+0x894>
47c01dbc:	00000000 	nop
47c01dc0:	0df00931 	jal	47c024c4 <enter_foreground_mode>
47c01dc4:	00000000 	nop
47c01dc8:	0df00cd7 	jal	47c0335c <gui_screen_update>
47c01dcc:	00000000 	nop
47c01dd0:	2405ffff 	li	a1,-1
47c01dd4:	0df0092b 	jal	47c024ac <clear_key_msg_queue>
47c01dd8:	2404ffff 	li	a0,-1
47c01ddc:	3c0947c0 	lui	t1,0x47c0
47c01de0:	0df00cfc 	jal	47c033f0 <printf>
47c01de4:	25243f44 	addiu	a0,t1,16196
47c01de8:	3c0647c0 	lui	a2,0x47c0
47c01dec:	24c41678 	addiu	a0,a2,5752
47c01df0:	3c1347c0 	lui	s3,0x47c0
47c01df4:	ae60520c 	sw	zero,21004(s3)
47c01df8:	0df00922 	jal	47c02488 <register_sys_dispatcher>
47c01dfc:	24100001 	li	s0,1
47c01e00:	10000003 	b	47c01e10 <launcher_scene_desktop+0x6b4>
47c01e04:	00000000 	nop
47c01e08:	0df0091f 	jal	47c0247c <dispatch_msg>
47c01e0c:	00000000 	nop
47c01e10:	0df00919 	jal	47c02464 <get_msg>
47c01e14:	27a40020 	addiu	a0,sp,32
47c01e18:	1050fffb 	beq	v0,s0,47c01e08 <launcher_scene_desktop+0x6ac>
47c01e1c:	27a40020 	addiu	a0,sp,32
47c01e20:	0df00925 	jal	47c02494 <unregister_sys_dispatcher>
47c01e24:	3c1047c0 	lui	s0,0x47c0
47c01e28:	0df00ce3 	jal	47c0338c <gui_wm_delete_window>
47c01e2c:	8e840034 	lw	a0,52(s4)
47c01e30:	02802021 	move	a0,s4
47c01e34:	0df002fc 	jal	47c00bf0 <exit_launcher_sence>
47c01e38:	ae800034 	sw	zero,52(s4)
47c01e3c:	0df003a8 	jal	47c00ea0 <_delete_headbar>
47c01e40:	00000000 	nop
47c01e44:	0df00412 	jal	47c01048 <_delete_volumebar>
47c01e48:	00000000 	nop
47c01e4c:	0df00312 	jal	47c00c48 <_delete_menuview_widget>
47c01e50:	00000000 	nop
47c01e54:	8e055208 	lw	a1,21000(s0)
47c01e58:	8ca4002c 	lw	a0,44(a1)
47c01e5c:	10800005 	beqz	a0,47c01e74 <launcher_scene_desktop+0x718>
47c01e60:	00000000 	nop
47c01e64:	0df008cf 	jal	47c0233c <msgbox_delete>
47c01e68:	00000000 	nop
47c01e6c:	8e0b5208 	lw	t3,21000(s0)
47c01e70:	ad60002c 	sw	zero,44(t3)
47c01e74:	0df008e6 	jal	47c02398 <free_scene>
47c01e78:	8e840014 	lw	a0,20(s4)
47c01e7c:	8e0e5208 	lw	t6,21000(s0)
47c01e80:	ae800014 	sw	zero,20(s4)
47c01e84:	0df008de 	jal	47c02378 <close_style_file>
47c01e88:	8dc40010 	lw	a0,16(t6)
47c01e8c:	8e0d5208 	lw	t5,21000(s0)
47c01e90:	0df008de 	jal	47c02378 <close_style_file>
47c01e94:	8da4000c 	lw	a0,12(t5)
47c01e98:	8e0c5208 	lw	t4,21000(s0)
47c01e9c:	8d840214 	lw	a0,532(t4)
47c01ea0:	18800005 	blez	a0,47c01eb8 <launcher_scene_desktop+0x75c>
47c01ea4:	00000000 	nop
47c01ea8:	0df00cce 	jal	47c03338 <gui_destroy_font>
47c01eac:	00000000 	nop
47c01eb0:	8e0f5208 	lw	t7,21000(s0)
47c01eb4:	ade00214 	sw	zero,532(t7)
47c01eb8:	0df0093d 	jal	47c024f4 <sty_close_common_str_res>
47c01ebc:	00000000 	nop
47c01ec0:	14400082 	bnez	v0,47c020cc <launcher_scene_desktop+0x970>
47c01ec4:	00000000 	nop
47c01ec8:	0df009aa 	jal	47c026a8 <__errno>
47c01ecc:	3c1647c0 	lui	s6,0x47c0
47c01ed0:	0df009a7 	jal	47c0269c <getpid>
47c01ed4:	00408821 	move	s1,v0
47c01ed8:	8e250000 	lw	a1,0(s1)
47c01edc:	26c43f50 	addiu	a0,s6,16208
47c01ee0:	00403021 	move	a2,v0
47c01ee4:	02a03821 	move	a3,s5
47c01ee8:	24030220 	li	v1,544
47c01eec:	3c0247c0 	lui	v0,0x47c0
47c01ef0:	245f3774 	addiu	ra,v0,14196
47c01ef4:	afa30010 	sw	v1,16(sp)
47c01ef8:	afbf0014 	sw	ra,20(sp)
47c01efc:	0df00cfc 	jal	47c033f0 <printf>
47c01f00:	00000000 	nop
47c01f04:	0df009aa 	jal	47c026a8 <__errno>
47c01f08:	00000000 	nop
47c01f0c:	0df009a7 	jal	47c0269c <getpid>
47c01f10:	00409821 	move	s3,v0
47c01f14:	3c1947c0 	lui	t9,0x47c0
47c01f18:	8e650000 	lw	a1,0(s3)
47c01f1c:	27243f98 	addiu	a0,t9,16280
47c01f20:	00403021 	move	a2,v0
47c01f24:	02a03821 	move	a3,s5
47c01f28:	240302f8 	li	v1,760
47c01f2c:	3c1847c0 	lui	t8,0x47c0
47c01f30:	2711375c 	addiu	s1,t8,14172
47c01f34:	afa30010 	sw	v1,16(sp)
47c01f38:	0df00cfc 	jal	47c033f0 <printf>
47c01f3c:	afb10014 	sw	s1,20(sp)
47c01f40:	0df009aa 	jal	47c026a8 <__errno>
47c01f44:	00000000 	nop
47c01f48:	0df009a7 	jal	47c0269c <getpid>
47c01f4c:	0040b021 	move	s6,v0
47c01f50:	3c0f47c0 	lui	t7,0x47c0
47c01f54:	8ec50000 	lw	a1,0(s6)
47c01f58:	25e43fe0 	addiu	a0,t7,16352
47c01f5c:	00403021 	move	a2,v0
47c01f60:	02a03821 	move	a3,s5
47c01f64:	1000fe35 	b	47c0183c <launcher_scene_desktop+0xe0>
47c01f68:	24030468 	li	v1,1128
47c01f6c:	8fa20c28 	lw	v0,3112(sp)
47c01f70:	385f0001 	xori	ra,v0,0x1
47c01f74:	001f102b 	sltu	v0,zero,ra
47c01f78:	5443ff5a 	bnel	v0,v1,47c01ce4 <launcher_scene_desktop+0x588>
47c01f7c:	ae80021c 	sw	zero,540(s4)
47c01f80:	1000ff58 	b	47c01ce4 <launcher_scene_desktop+0x588>
47c01f84:	ae82021c 	sw	v0,540(s4)
47c01f88:	0df009aa 	jal	47c026a8 <__errno>
47c01f8c:	3c1e47c0 	lui	s8,0x47c0
47c01f90:	0df009a7 	jal	47c0269c <getpid>
47c01f94:	00409821 	move	s3,v0
47c01f98:	8e650000 	lw	a1,0(s3)
47c01f9c:	3c0e47c0 	lui	t6,0x47c0
47c01fa0:	00403021 	move	a2,v0
47c01fa4:	2403028a 	li	v1,650
47c01fa8:	27c44018 	addiu	a0,s8,16408
47c01fac:	02a03821 	move	a3,s5
47c01fb0:	25c236e8 	addiu	v0,t6,14056
47c01fb4:	1000fe15 	b	47c0180c <launcher_scene_desktop+0xb0>
47c01fb8:	afa30010 	sw	v1,16(sp)
47c01fbc:	0df009aa 	jal	47c026a8 <__errno>
47c01fc0:	3c1e47c0 	lui	s8,0x47c0
47c01fc4:	0df009a7 	jal	47c0269c <getpid>
47c01fc8:	00409021 	move	s2,v0
47c01fcc:	8e450000 	lw	a1,0(s2)
47c01fd0:	3c0847c0 	lui	t0,0x47c0
47c01fd4:	00403021 	move	a2,v0
47c01fd8:	241700f9 	li	s7,249
47c01fdc:	25044054 	addiu	a0,t0,16468
47c01fe0:	02a03821 	move	a3,s5
47c01fe4:	27c23734 	addiu	v0,s8,14132
47c01fe8:	1000fe08 	b	47c0180c <launcher_scene_desktop+0xb0>
47c01fec:	afb70010 	sw	s7,16(sp)
47c01ff0:	0df0092e 	jal	47c024b8 <enter_background_mode>
47c01ff4:	00000000 	nop
47c01ff8:	8e6a5208 	lw	t2,21000(s3)
47c01ffc:	1000ff74 	b	47c01dd0 <launcher_scene_desktop+0x674>
47c02000:	ad400004 	sw	zero,4(t2)
47c02004:	0df008ab 	jal	47c022ac <menu_create>
47c02008:	00000000 	nop
47c0200c:	8e435208 	lw	v1,21000(s2)
47c02010:	ae220020 	sw	v0,32(s1)
47c02014:	8c640020 	lw	a0,32(v1)
47c02018:	10800064 	beqz	a0,47c021ac <launcher_scene_desktop+0xa50>
47c0201c:	00000000 	nop
47c02020:	8c7001e4 	lw	s0,484(v1)
47c02024:	27b11830 	addiu	s1,sp,6192
47c02028:	8e0f0020 	lw	t7,32(s0)
47c0202c:	8c640020 	lw	a0,32(v1)
47c02030:	02202821 	move	a1,s1
47c02034:	0df008b4 	jal	47c022d0 <menu_append_item>
47c02038:	afaf184c 	sw	t7,6220(sp)
47c0203c:	8e635208 	lw	v1,21000(s3)
47c02040:	8e100034 	lw	s0,52(s0)
47c02044:	8c6e01e4 	lw	t6,484(v1)
47c02048:	55d0fff8 	bnel	t6,s0,47c0202c <launcher_scene_desktop+0x8d0>
47c0204c:	8e0f0020 	lw	t7,32(s0)
47c02050:	8c650020 	lw	a1,32(v1)
47c02054:	0df008c3 	jal	47c0230c <menuview_set_menu>
47c02058:	8c640024 	lw	a0,36(v1)
47c0205c:	8e795208 	lw	t9,21000(s3)
47c02060:	8f3801e8 	lw	t8,488(t9)
47c02064:	8f240020 	lw	a0,32(t9)
47c02068:	0df008b1 	jal	47c022c4 <menu_set_cur_index>
47c0206c:	8f050004 	lw	a1,4(t8)
47c02070:	8e715208 	lw	s1,21000(s3)
47c02074:	0df00916 	jal	47c02458 <canvas_erase_all>
47c02078:	8e240048 	lw	a0,72(s1)
47c0207c:	8e765208 	lw	s6,21000(s3)
47c02080:	0df00916 	jal	47c02458 <canvas_erase_all>
47c02084:	8ec40050 	lw	a0,80(s6)
47c02088:	8e645208 	lw	a0,21000(s3)
47c0208c:	0df00123 	jal	47c0048c <draw_bg_pic>
47c02090:	00000000 	nop
47c02094:	8e7f5208 	lw	ra,21000(s3)
47c02098:	8fe40024 	lw	a0,36(ra)
47c0209c:	0df008bd 	jal	47c022f4 <menuview_paint>
47c020a0:	00000000 	nop
47c020a4:	1000ff42 	b	47c01db0 <launcher_scene_desktop+0x654>
47c020a8:	8e675208 	lw	a3,21000(s3)
47c020ac:	0df002bd 	jal	47c00af4 <enter_simple_launcher_sence>
47c020b0:	02802021 	move	a0,s4
47c020b4:	04420014 	bltzl	v0,47c02108 <launcher_scene_desktop+0x9ac>
47c020b8:	3c1447c0 	lui	s4,0x47c0
47c020bc:	0df00cd7 	jal	47c0335c <gui_screen_update>
47c020c0:	00000000 	nop
47c020c4:	1000ff3a 	b	47c01db0 <launcher_scene_desktop+0x654>
47c020c8:	8e675208 	lw	a3,21000(s3)
47c020cc:	0df00949 	jal	47c02524 <sty_close_app_str_res>
47c020d0:	00000000 	nop
47c020d4:	14400010 	bnez	v0,47c02118 <launcher_scene_desktop+0x9bc>
47c020d8:	8e0a5208 	lw	t2,21000(s0)
47c020dc:	0df009aa 	jal	47c026a8 <__errno>
47c020e0:	00000000 	nop
47c020e4:	0df009a7 	jal	47c0269c <getpid>
47c020e8:	0040a021 	move	s4,v0
47c020ec:	3c1847c0 	lui	t8,0x47c0
47c020f0:	8e850000 	lw	a1,0(s4)
47c020f4:	270440bc 	addiu	a0,t8,16572
47c020f8:	00403021 	move	a2,v0
47c020fc:	02a03821 	move	a3,s5
47c02100:	1000ff7a 	b	47c01eec <launcher_scene_desktop+0x790>
47c02104:	24030226 	li	v1,550
47c02108:	0df00cfc 	jal	47c033f0 <printf>
47c0210c:	26844090 	addiu	a0,s4,16528
47c02110:	1000fdc0 	b	47c01814 <launcher_scene_desktop+0xb8>
47c02114:	00000000 	nop
47c02118:	0df008e6 	jal	47c02398 <free_scene>
47c0211c:	8d440018 	lw	a0,24(t2)
47c02120:	8e075208 	lw	a3,21000(s0)
47c02124:	8ce40014 	lw	a0,20(a3)
47c02128:	0df008e6 	jal	47c02398 <free_scene>
47c0212c:	ace00018 	sw	zero,24(a3)
47c02130:	8e035208 	lw	v1,21000(s0)
47c02134:	0df0093a 	jal	47c024e8 <sty_close_common_pic_res>
47c02138:	ac600014 	sw	zero,20(v1)
47c0213c:	14400026 	bnez	v0,47c021d8 <launcher_scene_desktop+0xa7c>
47c02140:	00000000 	nop
47c02144:	0df009aa 	jal	47c026a8 <__errno>
47c02148:	00000000 	nop
47c0214c:	0df009a7 	jal	47c0269c <getpid>
47c02150:	0040f021 	move	s8,v0
47c02154:	3c0647c0 	lui	a2,0x47c0
47c02158:	8fc50000 	lw	a1,0(s8)
47c0215c:	24c44104 	addiu	a0,a2,16644
47c02160:	02a03821 	move	a3,s5
47c02164:	00403021 	move	a2,v0
47c02168:	240301ec 	li	v1,492
47c0216c:	3c0b47c0 	lui	t3,0x47c0
47c02170:	25703794 	addiu	s0,t3,14228
47c02174:	afa30010 	sw	v1,16(sp)
47c02178:	0df00cfc 	jal	47c033f0 <printf>
47c0217c:	afb00014 	sw	s0,20(sp)
47c02180:	0df009aa 	jal	47c026a8 <__errno>
47c02184:	00000000 	nop
47c02188:	0df009a7 	jal	47c0269c <getpid>
47c0218c:	00409021 	move	s2,v0
47c02190:	3c0847c0 	lui	t0,0x47c0
47c02194:	8e450000 	lw	a1,0(s2)
47c02198:	25044150 	addiu	a0,t0,16720
47c0219c:	00403021 	move	a2,v0
47c021a0:	02a03821 	move	a3,s5
47c021a4:	1000ff61 	b	47c01f2c <launcher_scene_desktop+0x7d0>
47c021a8:	240302fe 	li	v1,766
47c021ac:	0df009aa 	jal	47c026a8 <__errno>
47c021b0:	00000000 	nop
47c021b4:	0df009a7 	jal	47c0269c <getpid>
47c021b8:	00408021 	move	s0,v0
47c021bc:	3c0b47c0 	lui	t3,0x47c0
47c021c0:	8e050000 	lw	a1,0(s0)
47c021c4:	25644198 	addiu	a0,t3,16792
47c021c8:	00403021 	move	a2,v0
47c021cc:	02a03821 	move	a3,s5
47c021d0:	1000fef1 	b	47c01d98 <launcher_scene_desktop+0x63c>
47c021d4:	240300c8 	li	v1,200
47c021d8:	0df00946 	jal	47c02518 <sty_close_app_pic_res>
47c021dc:	00000000 	nop
47c021e0:	5440000c 	bnezl	v0,47c02214 <launcher_scene_desktop+0xab8>
47c021e4:	8e840000 	lw	a0,0(s4)
47c021e8:	0df009aa 	jal	47c026a8 <__errno>
47c021ec:	00000000 	nop
47c021f0:	0df009a7 	jal	47c0269c <getpid>
47c021f4:	0040b821 	move	s7,v0
47c021f8:	3c0947c0 	lui	t1,0x47c0
47c021fc:	8ee50000 	lw	a1,0(s7)
47c02200:	252441d0 	addiu	a0,t1,16848
47c02204:	00403021 	move	a2,v0
47c02208:	02a03821 	move	a3,s5
47c0220c:	1000ffd7 	b	47c0216c <launcher_scene_desktop+0xa10>
47c02210:	240301f2 	li	v1,498
47c02214:	0df00d0b 	jal	47c0342c <dlclose>
47c02218:	3c1547c0 	lui	s5,0x47c0
47c0221c:	8e8501e8 	lw	a1,488(s4)
47c02220:	8ca4001c 	lw	a0,28(a1)
47c02224:	0df00c3c 	jal	47c030f0 <strcmp>
47c02228:	26a54218 	addiu	a1,s5,16920
47c0222c:	54400005 	bnezl	v0,47c02244 <launcher_scene_desktop+0xae8>
47c02230:	8e8d01e8 	lw	t5,488(s4)
47c02234:	8e84021c 	lw	a0,540(s4)
47c02238:	10800008 	beqz	a0,47c0225c <launcher_scene_desktop+0xb00>
47c0223c:	240e0001 	li	t6,1
47c02240:	8e8d01e8 	lw	t5,488(s4)
47c02244:	3c0c47c0 	lui	t4,0x47c0
47c02248:	8da4001c 	lw	a0,28(t5)
47c0224c:	0df00c3c 	jal	47c030f0 <strcmp>
47c02250:	25854220 	addiu	a1,t4,16928
47c02254:	14400002 	bnez	v0,47c02260 <launcher_scene_desktop+0xb04>
47c02258:	240e0001 	li	t6,1
47c0225c:	ae8e0210 	sw	t6,528(s4)
47c02260:	0df008f8 	jal	47c023e0 <sys_pm_clear_clk_domain>
47c02264:	03c02021 	move	a0,s8
47c02268:	0df0092e 	jal	47c024b8 <enter_background_mode>
47c0226c:	00000000 	nop
47c02270:	8e135208 	lw	s3,21000(s0)
47c02274:	1000fd77 	b	47c01854 <launcher_scene_desktop+0xf8>
47c02278:	8e620218 	lw	v0,536(s3)

47c0227c <headbar_paint>:
47c0227c:	3c030013 	lui	v1,0x13
47c02280:	34630027 	ori	v1,v1,0x27
47c02284:	0000000c 	syscall	# syscall 0x00130027 headbar_paint

47c02288 <headbar_proc_gui>:
47c02288:	3c030013 	lui	v1,0x13
47c0228c:	34630028 	ori	v1,v1,0x28
47c02290:	0000000c 	syscall	# syscall 0x00130028 headbar_proc_gui

47c02294 <headbar_create>:
47c02294:	3c030013 	lui	v1,0x13
47c02298:	34630029 	ori	v1,v1,0x29
47c0229c:	0000000c 	syscall	# syscall 0x00130029 headbar_create

47c022a0 <headbar_delete>:
47c022a0:	3c030013 	lui	v1,0x13
47c022a4:	3463002a 	ori	v1,v1,0x2a
47c022a8:	0000000c 	syscall	# syscall 0x0013002a headbar_delete

47c022ac <menu_create>:
47c022ac:	3c030013 	lui	v1,0x13
47c022b0:	34630032 	ori	v1,v1,0x32
47c022b4:	0000000c 	syscall	# syscall 0x00130032 menu_create

47c022b8 <menu_delete>:
47c022b8:	3c030013 	lui	v1,0x13
47c022bc:	34630033 	ori	v1,v1,0x33
47c022c0:	0000000c 	syscall	# syscall 0x00130033 menu_delete

47c022c4 <menu_set_cur_index>:
47c022c4:	3c030013 	lui	v1,0x13
47c022c8:	34630034 	ori	v1,v1,0x34
47c022cc:	0000000c 	syscall	# syscall 0x00130034 menu_set_cur_index

47c022d0 <menu_append_item>:
47c022d0:	3c030013 	lui	v1,0x13
47c022d4:	3463003e 	ori	v1,v1,0x3e
47c022d8:	0000000c 	syscall	# syscall 0x0013003e menu_append_item

47c022dc <menuview_create>:
47c022dc:	3c030013 	lui	v1,0x13
47c022e0:	34630048 	ori	v1,v1,0x48
47c022e4:	0000000c 	syscall	# syscall 0x00130048 menuview_create

47c022e8 <menuview_delete>:
47c022e8:	3c030013 	lui	v1,0x13
47c022ec:	34630049 	ori	v1,v1,0x49
47c022f0:	0000000c 	syscall	# syscall 0x00130049 menuview_delete

47c022f4 <menuview_paint>:
47c022f4:	3c030013 	lui	v1,0x13
47c022f8:	3463004a 	ori	v1,v1,0x4a
47c022fc:	0000000c 	syscall	# syscall 0x0013004a menuview_paint

47c02300 <menuview_proc_gui>:
47c02300:	3c030013 	lui	v1,0x13
47c02304:	3463004b 	ori	v1,v1,0x4b
47c02308:	0000000c 	syscall	# syscall 0x0013004b menuview_proc_gui

47c0230c <menuview_set_menu>:
47c0230c:	3c030013 	lui	v1,0x13
47c02310:	3463004f 	ori	v1,v1,0x4f
47c02314:	0000000c 	syscall	# syscall 0x0013004f menuview_set_menu

47c02318 <msgbox_proc_gui>:
47c02318:	3c030013 	lui	v1,0x13
47c0231c:	34630056 	ori	v1,v1,0x56
47c02320:	0000000c 	syscall	# syscall 0x00130056 msgbox_proc_gui

47c02324 <msgbox_proc_sys>:
47c02324:	3c030013 	lui	v1,0x13
47c02328:	34630057 	ori	v1,v1,0x57
47c0232c:	0000000c 	syscall	# syscall 0x00130057 msgbox_proc_sys

47c02330 <msgbox_create>:
47c02330:	3c030013 	lui	v1,0x13
47c02334:	34630058 	ori	v1,v1,0x58
47c02338:	0000000c 	syscall	# syscall 0x00130058 msgbox_create

47c0233c <msgbox_delete>:
47c0233c:	3c030013 	lui	v1,0x13
47c02340:	3463005a 	ori	v1,v1,0x5a
47c02344:	0000000c 	syscall	# syscall 0x0013005a msgbox_delete

47c02348 <volumebar_proc_gui>:
47c02348:	3c030013 	lui	v1,0x13
47c0234c:	3463006b 	ori	v1,v1,0x6b
47c02350:	0000000c 	syscall	# syscall 0x0013006b volumebar_proc_gui

47c02354 <volumebar_create>:
47c02354:	3c030013 	lui	v1,0x13
47c02358:	3463006c 	ori	v1,v1,0x6c
47c0235c:	0000000c 	syscall	# syscall 0x0013006c volumebar_create

47c02360 <volumebar_delete>:
47c02360:	3c030013 	lui	v1,0x13
47c02364:	3463006d 	ori	v1,v1,0x6d
47c02368:	0000000c 	syscall	# syscall 0x0013006d volumebar_delete

47c0236c <volumebar_paint>:
47c0236c:	3c030013 	lui	v1,0x13
47c02370:	3463006e 	ori	v1,v1,0x6e
47c02374:	0000000c 	syscall	# syscall 0x0013006e volumebar_paint

47c02378 <close_style_file>:
47c02378:	3c03000d 	lui	v1,0xd
47c0237c:	34630001 	ori	v1,v1,0x1
47c02380:	0000000c 	syscall	# syscall 0x000d0001 close_style_file
47c02384:	00000000 	nop

47c02388 <load_scene>:
47c02388:	3c03000d 	lui	v1,0xd
47c0238c:	34630002 	ori	v1,v1,0x2
47c02390:	0000000c 	syscall	# syscall 0x000d0002 load_scene
47c02394:	00000000 	nop

47c02398 <free_scene>:
47c02398:	3c03000d 	lui	v1,0xd
47c0239c:	34630003 	ori	v1,v1,0x3
47c023a0:	0000000c 	syscall	# syscall 0x000d0003 free_scene
47c023a4:	00000000 	nop

47c023a8 <get_scene_child>:
47c023a8:	3c03000d 	lui	v1,0xd
47c023ac:	34630004 	ori	v1,v1,0x4
47c023b0:	0000000c 	syscall	# syscall 0x000d0004 get_scene_child
47c023b4:	00000000 	nop

47c023b8 <get_resgroup_child>:
47c023b8:	3c03000d 	lui	v1,0xd
47c023bc:	34630006 	ori	v1,v1,0x6
47c023c0:	0000000c 	syscall	# syscall 0x000d0006 get_resgroup_child
47c023c4:	00000000 	nop

47c023c8 <open_style_file>:
47c023c8:	3c03000d 	lui	v1,0xd
47c023cc:	0000000c 	syscall	# syscall 0x000d0000 open_style_file
47c023d0:	00000000 	nop

47c023d4 <sys_pm_set_clk_domain>:
47c023d4:	3c030012 	lui	v1,0x12
47c023d8:	3463008f 	ori	v1,v1,0x8f
47c023dc:	0000000c 	syscall	# syscall 0x0012008f sys_pm_set_clk_domain

47c023e0 <sys_pm_clear_clk_domain>:
47c023e0:	3c030012 	lui	v1,0x12
47c023e4:	34630090 	ori	v1,v1,0x90
47c023e8:	0000000c 	syscall	# syscall 0x00120090 sys_pm_clear_clk_domain

47c023ec <sys_get_common_theme_res_dir>:
47c023ec:	3c030012 	lui	v1,0x12
47c023f0:	34630094 	ori	v1,v1,0x94
47c023f4:	0000000c 	syscall	# syscall 0x00120094 sys_get_common_theme_res_dir

47c023f8 <sys_get_common_string_res_dir>:
47c023f8:	3c030012 	lui	v1,0x12
47c023fc:	34630095 	ori	v1,v1,0x95
47c02400:	0000000c 	syscall	# syscall 0x00120095 sys_get_common_string_res_dir

47c02404 <canvas_get_focus>:
47c02404:	3c030012 	lui	v1,0x12
47c02408:	3463009f 	ori	v1,v1,0x9f
47c0240c:	0000000c 	syscall	# syscall 0x0012009f canvas_get_focus

47c02410 <sty_set_screen_size>:
47c02410:	3c030012 	lui	v1,0x12
47c02414:	346300b7 	ori	v1,v1,0xb7
47c02418:	0000000c 	syscall	# syscall 0x001200b7 sty_set_screen_size

47c0241c <sys_get_default_displayer>:
47c0241c:	3c030012 	lui	v1,0x12
47c02420:	346300bc 	ori	v1,v1,0xbc
47c02424:	0000000c 	syscall	# syscall 0x001200bc sys_get_default_displayer

47c02428 <canvas_create>:
47c02428:	3c030012 	lui	v1,0x12
47c0242c:	34630024 	ori	v1,v1,0x24
47c02430:	0000000c 	syscall	# syscall 0x00120024 canvas_create

47c02434 <canvas_delete>:
47c02434:	3c030012 	lui	v1,0x12
47c02438:	34630025 	ori	v1,v1,0x25
47c0243c:	0000000c 	syscall	# syscall 0x00120025 canvas_delete

47c02440 <canvas_show>:
47c02440:	3c030012 	lui	v1,0x12
47c02444:	34630026 	ori	v1,v1,0x26
47c02448:	0000000c 	syscall	# syscall 0x00120026 canvas_show

47c0244c <canvas_erase>:
47c0244c:	3c030012 	lui	v1,0x12
47c02450:	34630029 	ori	v1,v1,0x29
47c02454:	0000000c 	syscall	# syscall 0x00120029 canvas_erase

47c02458 <canvas_erase_all>:
47c02458:	3c030012 	lui	v1,0x12
47c0245c:	3463002a 	ori	v1,v1,0x2a
47c02460:	0000000c 	syscall	# syscall 0x0012002a canvas_erase_all

47c02464 <get_msg>:
47c02464:	3c030012 	lui	v1,0x12
47c02468:	34630038 	ori	v1,v1,0x38
47c0246c:	0000000c 	syscall	# syscall 0x00120038 get_msg

47c02470 <reply_sync_msg>:
47c02470:	3c030012 	lui	v1,0x12
47c02474:	3463003a 	ori	v1,v1,0x3a
47c02478:	0000000c 	syscall	# syscall 0x0012003a reply_sync_msg

47c0247c <dispatch_msg>:
47c0247c:	3c030012 	lui	v1,0x12
47c02480:	3463003d 	ori	v1,v1,0x3d
47c02484:	0000000c 	syscall	# syscall 0x0012003d dispatch_msg

47c02488 <register_sys_dispatcher>:
47c02488:	3c030012 	lui	v1,0x12
47c0248c:	3463003e 	ori	v1,v1,0x3e
47c02490:	0000000c 	syscall	# syscall 0x0012003e register_sys_dispatcher

47c02494 <unregister_sys_dispatcher>:
47c02494:	3c030012 	lui	v1,0x12
47c02498:	3463003f 	ori	v1,v1,0x3f
47c0249c:	0000000c 	syscall	# syscall 0x0012003f unregister_sys_dispatcher

47c024a0 <exit_msg_loop>:
47c024a0:	3c030012 	lui	v1,0x12
47c024a4:	34630040 	ori	v1,v1,0x40
47c024a8:	0000000c 	syscall	# syscall 0x00120040 exit_msg_loop

47c024ac <clear_key_msg_queue>:
47c024ac:	3c030012 	lui	v1,0x12
47c024b0:	34630042 	ori	v1,v1,0x42
47c024b4:	0000000c 	syscall	# syscall 0x00120042 clear_key_msg_queue

47c024b8 <enter_background_mode>:
47c024b8:	3c030012 	lui	v1,0x12
47c024bc:	34630043 	ori	v1,v1,0x43
47c024c0:	0000000c 	syscall	# syscall 0x00120043 enter_background_mode

47c024c4 <enter_foreground_mode>:
47c024c4:	3c030012 	lui	v1,0x12
47c024c8:	34630044 	ori	v1,v1,0x44
47c024cc:	0000000c 	syscall	# syscall 0x00120044 enter_foreground_mode

47c024d0 <sty_open_common_pic_res>:
47c024d0:	3c030012 	lui	v1,0x12
47c024d4:	34630047 	ori	v1,v1,0x47
47c024d8:	0000000c 	syscall	# syscall 0x00120047 sty_open_common_pic_res

47c024dc <sty_open_common_str_res>:
47c024dc:	3c030012 	lui	v1,0x12
47c024e0:	34630048 	ori	v1,v1,0x48
47c024e4:	0000000c 	syscall	# syscall 0x00120048 sty_open_common_str_res

47c024e8 <sty_close_common_pic_res>:
47c024e8:	3c030012 	lui	v1,0x12
47c024ec:	34630049 	ori	v1,v1,0x49
47c024f0:	0000000c 	syscall	# syscall 0x00120049 sty_close_common_pic_res

47c024f4 <sty_close_common_str_res>:
47c024f4:	3c030012 	lui	v1,0x12
47c024f8:	3463004a 	ori	v1,v1,0x4a
47c024fc:	0000000c 	syscall	# syscall 0x0012004a sty_close_common_str_res

47c02500 <sty_open_app_pic_res>:
47c02500:	3c030012 	lui	v1,0x12
47c02504:	3463004b 	ori	v1,v1,0x4b
47c02508:	0000000c 	syscall	# syscall 0x0012004b sty_open_app_pic_res

47c0250c <sty_open_app_str_res>:
47c0250c:	3c030012 	lui	v1,0x12
47c02510:	3463004c 	ori	v1,v1,0x4c
47c02514:	0000000c 	syscall	# syscall 0x0012004c sty_open_app_str_res

47c02518 <sty_close_app_pic_res>:
47c02518:	3c030012 	lui	v1,0x12
47c0251c:	3463004d 	ori	v1,v1,0x4d
47c02520:	0000000c 	syscall	# syscall 0x0012004d sty_close_app_pic_res

47c02524 <sty_close_app_str_res>:
47c02524:	3c030012 	lui	v1,0x12
47c02528:	3463004e 	ori	v1,v1,0x4e
47c0252c:	0000000c 	syscall	# syscall 0x0012004e sty_close_app_str_res

47c02530 <sty_set_app_scene>:
47c02530:	3c030012 	lui	v1,0x12
47c02534:	3463004f 	ori	v1,v1,0x4f
47c02538:	0000000c 	syscall	# syscall 0x0012004f sty_set_app_scene

47c0253c <sty_get_app_scene>:
47c0253c:	3c030012 	lui	v1,0x12
47c02540:	34630050 	ori	v1,v1,0x50
47c02544:	0000000c 	syscall	# syscall 0x00120050 sty_get_app_scene

47c02548 <sty_set_common_scene>:
47c02548:	3c030012 	lui	v1,0x12
47c0254c:	34630051 	ori	v1,v1,0x51
47c02550:	0000000c 	syscall	# syscall 0x00120051 sty_set_common_scene

47c02554 <sty_set_text_encoding>:
47c02554:	3c030012 	lui	v1,0x12
47c02558:	34630053 	ori	v1,v1,0x53
47c0255c:	0000000c 	syscall	# syscall 0x00120053 sty_set_text_encoding

47c02560 <sty_draw_string_res>:
47c02560:	3c030012 	lui	v1,0x12
47c02564:	3463005b 	ori	v1,v1,0x5b
47c02568:	0000000c 	syscall	# syscall 0x0012005b sty_draw_string_res

47c0256c <sty_draw_picture_id>:
47c0256c:	3c030012 	lui	v1,0x12
47c02570:	34630061 	ori	v1,v1,0x61
47c02574:	0000000c 	syscall	# syscall 0x00120061 sty_draw_picture_id

47c02578 <sty_get_view_rotation>:
47c02578:	3c030012 	lui	v1,0x12
47c0257c:	3463006d 	ori	v1,v1,0x6d
47c02580:	0000000c 	syscall	# syscall 0x0012006d sty_get_view_rotation

47c02584 <sty_set_screen_rotation>:
47c02584:	3c030012 	lui	v1,0x12
47c02588:	3463006e 	ori	v1,v1,0x6e
47c0258c:	0000000c 	syscall	# syscall 0x0012006e sty_set_screen_rotation

47c02590 <sys_get_app_theme_res_dir>:
47c02590:	3c030012 	lui	v1,0x12
47c02594:	34630072 	ori	v1,v1,0x72
47c02598:	0000000c 	syscall	# syscall 0x00120072 sys_get_app_theme_res_dir

47c0259c <sys_get_app_string_res_dir>:
47c0259c:	3c030012 	lui	v1,0x12
47c025a0:	34630074 	ori	v1,v1,0x74
47c025a4:	0000000c 	syscall	# syscall 0x00120074 sys_get_app_string_res_dir

47c025a8 <sys_get_cur_language_codes>:
47c025a8:	3c030012 	lui	v1,0x12
47c025ac:	34630075 	ori	v1,v1,0x75
47c025b0:	0000000c 	syscall	# syscall 0x00120075 sys_get_cur_language_codes

47c025b4 <sys_get_cur_language_id>:
47c025b4:	3c030012 	lui	v1,0x12
47c025b8:	34630076 	ori	v1,v1,0x76
47c025bc:	0000000c 	syscall	# syscall 0x00120076 sys_get_cur_language_id

47c025c0 <sys_get_default_font_file>:
47c025c0:	3c030012 	lui	v1,0x12
47c025c4:	3463007b 	ori	v1,v1,0x7b
47c025c8:	0000000c 	syscall	# syscall 0x0012007b sys_get_default_font_file

47c025cc <__do_global_dtors_aux>:
47c025cc:	27bdffe0 	addiu	sp,sp,-32
47c025d0:	afbf001c 	sw	ra,28(sp)
47c025d4:	afbe0018 	sw	s8,24(sp)
47c025d8:	03a0f021 	move	s8,sp
47c025dc:	3c0247c0 	lui	v0,0x47c0
47c025e0:	24425010 	addiu	v0,v0,20496
47c025e4:	afc20010 	sw	v0,16(s8)
47c025e8:	8fc20010 	lw	v0,16(s8)
47c025ec:	8c420000 	lw	v0,0(v0)
47c025f0:	1040000a 	beqz	v0,47c0261c <__do_global_dtors_aux+0x50>
47c025f4:	00000000 	nop
47c025f8:	8fc20010 	lw	v0,16(s8)
47c025fc:	8c420000 	lw	v0,0(v0)
47c02600:	0040f809 	jalr	v0
47c02604:	00000000 	nop
47c02608:	8fc20010 	lw	v0,16(s8)
47c0260c:	24420004 	addiu	v0,v0,4
47c02610:	afc20010 	sw	v0,16(s8)
47c02614:	1000fff4 	b	47c025e8 <__do_global_dtors_aux+0x1c>
47c02618:	00000000 	nop
47c0261c:	03c0e821 	move	sp,s8
47c02620:	8fbf001c 	lw	ra,28(sp)
47c02624:	8fbe0018 	lw	s8,24(sp)
47c02628:	27bd0020 	addiu	sp,sp,32
47c0262c:	03e00008 	jr	ra
47c02630:	00000000 	nop

47c02634 <__do_global_ctors_aux>:
47c02634:	27bdffe0 	addiu	sp,sp,-32
47c02638:	afbf001c 	sw	ra,28(sp)
47c0263c:	afbe0018 	sw	s8,24(sp)
47c02640:	03a0f021 	move	s8,sp
47c02644:	3c0247c0 	lui	v0,0x47c0
47c02648:	24425004 	addiu	v0,v0,20484
47c0264c:	afc20010 	sw	v0,16(s8)
47c02650:	8fc20010 	lw	v0,16(s8)
47c02654:	8c420000 	lw	v0,0(v0)
47c02658:	1040000a 	beqz	v0,47c02684 <__do_global_ctors_aux+0x50>
47c0265c:	00000000 	nop
47c02660:	8fc20010 	lw	v0,16(s8)
47c02664:	8c420000 	lw	v0,0(v0)
47c02668:	0040f809 	jalr	v0
47c0266c:	00000000 	nop
47c02670:	8fc20010 	lw	v0,16(s8)
47c02674:	24420004 	addiu	v0,v0,4
47c02678:	afc20010 	sw	v0,16(s8)
47c0267c:	1000fff4 	b	47c02650 <__do_global_ctors_aux+0x1c>
47c02680:	00000000 	nop
47c02684:	03c0e821 	move	sp,s8
47c02688:	8fbf001c 	lw	ra,28(sp)
47c0268c:	8fbe0018 	lw	s8,24(sp)
47c02690:	27bd0020 	addiu	sp,sp,32
47c02694:	03e00008 	jr	ra
47c02698:	00000000 	nop

47c0269c <getpid>:
47c0269c:	3c030007 	lui	v1,0x7
47c026a0:	34630016 	ori	v1,v1,0x16
47c026a4:	0000000c 	syscall	# syscall 0x00070016 libc_sys_api_16

47c026a8 <__errno>:
47c026a8:	3c030007 	lui	v1,0x7
47c026ac:	34630024 	ori	v1,v1,0x24
47c026b0:	0000000c 	syscall	# syscall 0x00070024 libc_sys_api_24

47c026b4 <ioctl>:
47c026b4:	3c030006 	lui	v1,0x6
47c026b8:	3463003f 	ori	v1,v1,0x3f
47c026bc:	0000000c 	syscall	# syscall 0x0006003f ioctl

47c026c0 <open>:
47c026c0:	3c030006 	lui	v1,0x6
47c026c4:	0000000c 	syscall	# syscall 0x00060000 open

47c026c8 <sprintf>:
47c026c8:	27bdffe8 	addiu	sp,sp,-24
47c026cc:	afa60020 	sw	a2,32(sp)
47c026d0:	27a60020 	addiu	a2,sp,32
47c026d4:	afbf0010 	sw	ra,16(sp)
47c026d8:	afa70024 	sw	a3,36(sp)
47c026dc:	0df00a6c 	jal	47c029b0 <vsprintf>
47c026e0:	afa5001c 	sw	a1,28(sp)
47c026e4:	8fbf0010 	lw	ra,16(sp)
47c026e8:	03e00008 	jr	ra
47c026ec:	27bd0018 	addiu	sp,sp,24

47c026f0 <skip_atoi>:
47c026f0:	8c870000 	lw	a3,0(a0)
47c026f4:	00804821 	move	t1,a0
47c026f8:	90e50000 	lbu	a1,0(a3)
47c026fc:	00004021 	move	t0,zero
47c02700:	24a4ffd0 	addiu	a0,a1,-48
47c02704:	308300ff 	andi	v1,a0,0xff
47c02708:	2c62000a 	sltiu	v0,v1,10
47c0270c:	1040000f 	beqz	v0,47c0274c <skip_atoi+0x5c>
47c02710:	00e03021 	move	a2,a3
47c02714:	24c60001 	addiu	a2,a2,1
47c02718:	ad260000 	sw	a2,0(t1)
47c0271c:	24e70001 	addiu	a3,a3,1
47c02720:	7c056c20 	seb	t5,a1
47c02724:	90e50000 	lbu	a1,0(a3)
47c02728:	0008c080 	sll	t8,t0,0x2
47c0272c:	03087821 	addu	t7,t8,t0
47c02730:	24aeffd0 	addiu	t6,a1,-48
47c02734:	31c800ff 	andi	t0,t6,0xff
47c02738:	000f6040 	sll	t4,t7,0x1
47c0273c:	018d5821 	addu	t3,t4,t5
47c02740:	2d0a000a 	sltiu	t2,t0,10
47c02744:	1540fff3 	bnez	t2,47c02714 <skip_atoi+0x24>
47c02748:	2568ffd0 	addiu	t0,t3,-48
47c0274c:	03e00008 	jr	ra
47c02750:	01001021 	move	v0,t0

47c02754 <number_signed>:
47c02754:	27bdffb8 	addiu	sp,sp,-72
47c02758:	8fab005c 	lw	t3,92(sp)
47c0275c:	3c0247c0 	lui	v0,0x47c0
47c02760:	31630040 	andi	v1,t3,0x40
47c02764:	00804021 	move	t0,a0
47c02768:	244d4228 	addiu	t5,v0,16936
47c0276c:	10600003 	beqz	v1,47c0277c <number_signed+0x28>
47c02770:	8fb80058 	lw	t8,88(sp)
47c02774:	3c0447c0 	lui	a0,0x47c0
47c02778:	248d4250 	addiu	t5,a0,16976
47c0277c:	31690010 	andi	t1,t3,0x10
47c02780:	11200003 	beqz	t1,47c02790 <number_signed+0x3c>
47c02784:	24cefffe 	addiu	t6,a2,-2
47c02788:	240afffe 	li	t2,-2
47c0278c:	016a5824 	and	t3,t3,t2
47c02790:	2dcc0023 	sltiu	t4,t6,35
47c02794:	11800050 	beqz	t4,47c028d8 <number_signed+0x184>
47c02798:	00001821 	move	v1,zero
47c0279c:	240f0020 	li	t7,32
47c027a0:	31630001 	andi	v1,t3,0x1
47c027a4:	240c0030 	li	t4,48
47c027a8:	31790002 	andi	t9,t3,0x2
47c027ac:	01e3600a 	movz	t4,t7,v1
47c027b0:	17200064 	bnez	t9,47c02944 <number_signed+0x1f0>
47c027b4:	00007821 	move	t7,zero
47c027b8:	316e0020 	andi	t6,t3,0x20
47c027bc:	11c00007 	beqz	t6,47c027dc <number_signed+0x88>
47c027c0:	00005021 	move	t2,zero
47c027c4:	24090010 	li	t1,16
47c027c8:	10c9006e 	beq	a2,t1,47c02984 <number_signed+0x230>
47c027cc:	38d90008 	xori	t9,a2,0x8
47c027d0:	2f2a0001 	sltiu	t2,t9,1
47c027d4:	00ea3823 	subu	a3,a3,t2
47c027d8:	00005021 	move	t2,zero
47c027dc:	14a00041 	bnez	a1,47c028e4 <number_signed+0x190>
47c027e0:	03a04821 	move	t1,sp
47c027e4:	24050030 	li	a1,48
47c027e8:	240a0001 	li	t2,1
47c027ec:	a3a50000 	sb	a1,0(sp)
47c027f0:	030a482a 	slt	t1,t8,t2
47c027f4:	01402021 	move	a0,t2
47c027f8:	0309200a 	movz	a0,t8,t1
47c027fc:	31780011 	andi	t8,t3,0x11
47c02800:	17000008 	bnez	t8,47c02824 <number_signed+0xd0>
47c02804:	00e43823 	subu	a3,a3,a0
47c02808:	18e00006 	blez	a3,47c02824 <number_signed+0xd0>
47c0280c:	00000000 	nop
47c02810:	24020020 	li	v0,32
47c02814:	24e7ffff 	addiu	a3,a3,-1
47c02818:	a1020000 	sb	v0,0(t0)
47c0281c:	1ce0fffd 	bgtz	a3,47c02814 <number_signed+0xc0>
47c02820:	25080001 	addiu	t0,t0,1
47c02824:	11e00003 	beqz	t7,47c02834 <number_signed+0xe0>
47c02828:	00000000 	nop
47c0282c:	a10f0000 	sb	t7,0(t0)
47c02830:	25080001 	addiu	t0,t0,1
47c02834:	51c00007 	beqzl	t6,47c02854 <number_signed+0x100>
47c02838:	316d0010 	andi	t5,t3,0x10
47c0283c:	240e0008 	li	t6,8
47c02840:	10ce004c 	beq	a2,t6,47c02974 <number_signed+0x220>
47c02844:	240f0010 	li	t7,16
47c02848:	10cf0054 	beq	a2,t7,47c0299c <number_signed+0x248>
47c0284c:	24030030 	li	v1,48
47c02850:	316d0010 	andi	t5,t3,0x10
47c02854:	15a00008 	bnez	t5,47c02878 <number_signed+0x124>
47c02858:	0144582a 	slt	t3,t2,a0
47c0285c:	10000003 	b	47c0286c <number_signed+0x118>
47c02860:	00000000 	nop
47c02864:	24e7ffff 	addiu	a3,a3,-1
47c02868:	25080001 	addiu	t0,t0,1
47c0286c:	5ce0fffd 	bgtzl	a3,47c02864 <number_signed+0x110>
47c02870:	a10c0000 	sb	t4,0(t0)
47c02874:	0144582a 	slt	t3,t2,a0
47c02878:	11600007 	beqz	t3,47c02898 <number_signed+0x144>
47c0287c:	00000000 	nop
47c02880:	24030030 	li	v1,48
47c02884:	2484ffff 	addiu	a0,a0,-1
47c02888:	0144602a 	slt	t4,t2,a0
47c0288c:	a1030000 	sb	v1,0(t0)
47c02890:	1580fffc 	bnez	t4,47c02884 <number_signed+0x130>
47c02894:	25080001 	addiu	t0,t0,1
47c02898:	19400008 	blez	t2,47c028bc <number_signed+0x168>
47c0289c:	00000000 	nop
47c028a0:	015d1821 	addu	v1,t2,sp
47c028a4:	2463ffff 	addiu	v1,v1,-1
47c028a8:	90640000 	lbu	a0,0(v1)
47c028ac:	254affff 	addiu	t2,t2,-1
47c028b0:	a1040000 	sb	a0,0(t0)
47c028b4:	1d40fffb 	bgtz	t2,47c028a4 <number_signed+0x150>
47c028b8:	25080001 	addiu	t0,t0,1
47c028bc:	18e00005 	blez	a3,47c028d4 <number_signed+0x180>
47c028c0:	24020020 	li	v0,32
47c028c4:	24e7ffff 	addiu	a3,a3,-1
47c028c8:	a1020000 	sb	v0,0(t0)
47c028cc:	1ce0fffd 	bgtz	a3,47c028c4 <number_signed+0x170>
47c028d0:	25080001 	addiu	t0,t0,1
47c028d4:	01001821 	move	v1,t0
47c028d8:	00601021 	move	v0,v1
47c028dc:	03e00008 	jr	ra
47c028e0:	27bd0048 	addiu	sp,sp,72
47c028e4:	00a6001a 	div	zero,a1,a2
47c028e8:	00c001f4 	teq	a2,zero,0x7
47c028ec:	254a0001 	addiu	t2,t2,1
47c028f0:	0000c810 	mfhi	t9
47c028f4:	00002012 	mflo	a0
47c028f8:	032d1021 	addu	v0,t9,t5
47c028fc:	90430000 	lbu	v1,0(v0)
47c02900:	00002812 	mflo	a1
47c02904:	a1230000 	sb	v1,0(t1)
47c02908:	1080ffb9 	beqz	a0,47c027f0 <number_signed+0x9c>
47c0290c:	25290001 	addiu	t1,t1,1
47c02910:	00a6001a 	div	zero,a1,a2
47c02914:	00c001f4 	teq	a2,zero,0x7
47c02918:	254a0001 	addiu	t2,t2,1
47c0291c:	0000c810 	mfhi	t9
47c02920:	00002012 	mflo	a0
47c02924:	032d1021 	addu	v0,t9,t5
47c02928:	90430000 	lbu	v1,0(v0)
47c0292c:	00002812 	mflo	a1
47c02930:	a1230000 	sb	v1,0(t1)
47c02934:	1480ffeb 	bnez	a0,47c028e4 <number_signed+0x190>
47c02938:	25290001 	addiu	t1,t1,1
47c0293c:	1000ffad 	b	47c027f4 <number_signed+0xa0>
47c02940:	030a482a 	slt	t1,t8,t2
47c02944:	04a00011 	bltz	a1,47c0298c <number_signed+0x238>
47c02948:	31620004 	andi	v0,t3,0x4
47c0294c:	54400007 	bnezl	v0,47c0296c <number_signed+0x218>
47c02950:	24e7ffff 	addiu	a3,a3,-1
47c02954:	31640008 	andi	a0,t3,0x8
47c02958:	1080ff98 	beqz	a0,47c027bc <number_signed+0x68>
47c0295c:	316e0020 	andi	t6,t3,0x20
47c02960:	24e7ffff 	addiu	a3,a3,-1
47c02964:	1000ff95 	b	47c027bc <number_signed+0x68>
47c02968:	240f0020 	li	t7,32
47c0296c:	1000ff92 	b	47c027b8 <number_signed+0x64>
47c02970:	240f002b 	li	t7,43
47c02974:	24060030 	li	a2,48
47c02978:	a1060000 	sb	a2,0(t0)
47c0297c:	1000ffb4 	b	47c02850 <number_signed+0xfc>
47c02980:	25080001 	addiu	t0,t0,1
47c02984:	1000ff94 	b	47c027d8 <number_signed+0x84>
47c02988:	24e7fffe 	addiu	a3,a3,-2
47c0298c:	00052823 	negu	a1,a1
47c02990:	24e7ffff 	addiu	a3,a3,-1
47c02994:	1000ff88 	b	47c027b8 <number_signed+0x64>
47c02998:	240f002d 	li	t7,45
47c0299c:	a1030000 	sb	v1,0(t0)
47c029a0:	91a50021 	lbu	a1,33(t5)
47c029a4:	a1050001 	sb	a1,1(t0)
47c029a8:	1000ffa9 	b	47c02850 <number_signed+0xfc>
47c029ac:	25080002 	addiu	t0,t0,2

47c029b0 <vsprintf>:
47c029b0:	27bdff80 	addiu	sp,sp,-128
47c029b4:	2ca20001 	sltiu	v0,a1,1
47c029b8:	afb40070 	sw	s4,112(sp)
47c029bc:	0080a021 	move	s4,a0
47c029c0:	2c840001 	sltiu	a0,a0,1
47c029c4:	00821825 	or	v1,a0,v0
47c029c8:	afb50074 	sw	s5,116(sp)
47c029cc:	afb3006c 	sw	s3,108(sp)
47c029d0:	afbf0078 	sw	ra,120(sp)
47c029d4:	afb20068 	sw	s2,104(sp)
47c029d8:	afb10064 	sw	s1,100(sp)
47c029dc:	afb00060 	sw	s0,96(sp)
47c029e0:	00a04021 	move	t0,a1
47c029e4:	afa50084 	sw	a1,132(sp)
47c029e8:	00c09821 	move	s3,a2
47c029ec:	0000a821 	move	s5,zero
47c029f0:	14600013 	bnez	v1,47c02a40 <vsprintf+0x90>
47c029f4:	00001021 	move	v0,zero
47c029f8:	91040000 	lbu	a0,0(t0)
47c029fc:	7c041c20 	seb	v1,a0
47c02a00:	1060000d 	beqz	v1,47c02a38 <vsprintf+0x88>
47c02a04:	02808021 	move	s0,s4
47c02a08:	24050025 	li	a1,37
47c02a0c:	10650016 	beq	v1,a1,47c02a68 <vsprintf+0xb8>
47c02a10:	00008821 	move	s1,zero
47c02a14:	a2040000 	sb	a0,0(s0)
47c02a18:	8fa80084 	lw	t0,132(sp)
47c02a1c:	26100001 	addiu	s0,s0,1
47c02a20:	25080001 	addiu	t0,t0,1
47c02a24:	afa80084 	sw	t0,132(sp)
47c02a28:	91040000 	lbu	a0,0(t0)
47c02a2c:	7c041c20 	seb	v1,a0
47c02a30:	1460fff6 	bnez	v1,47c02a0c <vsprintf+0x5c>
47c02a34:	24050025 	li	a1,37
47c02a38:	02141023 	subu	v0,s0,s4
47c02a3c:	a2000000 	sb	zero,0(s0)
47c02a40:	8fbf0078 	lw	ra,120(sp)
47c02a44:	8fb50074 	lw	s5,116(sp)
47c02a48:	8fb40070 	lw	s4,112(sp)
47c02a4c:	8fb3006c 	lw	s3,108(sp)
47c02a50:	8fb20068 	lw	s2,104(sp)
47c02a54:	8fb10064 	lw	s1,100(sp)
47c02a58:	8fb00060 	lw	s0,96(sp)
47c02a5c:	03e00008 	jr	ra
47c02a60:	27bd0080 	addiu	sp,sp,128
47c02a64:	36310001 	ori	s1,s1,0x1
47c02a68:	25080001 	addiu	t0,t0,1
47c02a6c:	afa80084 	sw	t0,132(sp)
47c02a70:	91070000 	lbu	a3,0(t0)
47c02a74:	7c072420 	seb	a0,a3
47c02a78:	388d002d 	xori	t5,a0,0x2d
47c02a7c:	388c002b 	xori	t4,a0,0x2b
47c02a80:	2daa0001 	sltiu	t2,t5,1
47c02a84:	2d8b0001 	sltiu	t3,t4,1
47c02a88:	014b4825 	or	t1,t2,t3
47c02a8c:	15200008 	bnez	t1,47c02ab0 <vsprintf+0x100>
47c02a90:	01003021 	move	a2,t0
47c02a94:	240e0023 	li	t6,35
47c02a98:	108e0005 	beq	a0,t6,47c02ab0 <vsprintf+0x100>
47c02a9c:	240f0030 	li	t7,48
47c02aa0:	108f0003 	beq	a0,t7,47c02ab0 <vsprintf+0x100>
47c02aa4:	24120020 	li	s2,32
47c02aa8:	14920015 	bne	a0,s2,47c02b00 <vsprintf+0x150>
47c02aac:	24eaffd0 	addiu	t2,a3,-48
47c02ab0:	80c70000 	lb	a3,0(a2)
47c02ab4:	24e2ffe0 	addiu	v0,a3,-32
47c02ab8:	2c460011 	sltiu	a2,v0,17
47c02abc:	50c0ffeb 	beqzl	a2,47c02a6c <vsprintf+0xbc>
47c02ac0:	25080001 	addiu	t0,t0,1
47c02ac4:	3c0447c0 	lui	a0,0x47c0
47c02ac8:	0002f880 	sll	ra,v0,0x2
47c02acc:	248337b0 	addiu	v1,a0,14256
47c02ad0:	03e3c821 	addu	t9,ra,v1
47c02ad4:	8f380000 	lw	t8,0(t9)
47c02ad8:	03000008 	jr	t8
47c02adc:	00000000 	nop
47c02ae0:	1000ffe1 	b	47c02a68 <vsprintf+0xb8>
47c02ae4:	36310010 	ori	s1,s1,0x10
47c02ae8:	1000ffdf 	b	47c02a68 <vsprintf+0xb8>
47c02aec:	36310004 	ori	s1,s1,0x4
47c02af0:	1000ffdd 	b	47c02a68 <vsprintf+0xb8>
47c02af4:	36310020 	ori	s1,s1,0x20
47c02af8:	1000ffdb 	b	47c02a68 <vsprintf+0xb8>
47c02afc:	36310008 	ori	s1,s1,0x8
47c02b00:	314900ff 	andi	t1,t2,0xff
47c02b04:	2d22000a 	sltiu	v0,t1,10
47c02b08:	14400030 	bnez	v0,47c02bcc <vsprintf+0x21c>
47c02b0c:	2412ffff 	li	s2,-1
47c02b10:	240b002a 	li	t3,42
47c02b14:	508b004b 	beql	a0,t3,47c02c44 <vsprintf+0x294>
47c02b18:	26730004 	addiu	s3,s3,4
47c02b1c:	91050000 	lbu	a1,0(t0)
47c02b20:	240d002e 	li	t5,46
47c02b24:	7c057420 	seb	t6,a1
47c02b28:	11cd0031 	beq	t6,t5,47c02bf0 <vsprintf+0x240>
47c02b2c:	240cffff 	li	t4,-1
47c02b30:	7c052420 	seb	a0,a1
47c02b34:	38830068 	xori	v1,a0,0x68
47c02b38:	3889006c 	xori	t1,a0,0x6c
47c02b3c:	2c7f0001 	sltiu	ra,v1,1
47c02b40:	2d220001 	sltiu	v0,t1,1
47c02b44:	03e2c825 	or	t9,ra,v0
47c02b48:	17200010 	bnez	t9,47c02b8c <vsprintf+0x1dc>
47c02b4c:	2407ffff 	li	a3,-1
47c02b50:	240a0071 	li	t2,113
47c02b54:	108a000d 	beq	a0,t2,47c02b8c <vsprintf+0x1dc>
47c02b58:	2482ffdb 	addiu	v0,a0,-37
47c02b5c:	2c450054 	sltiu	a1,v0,84
47c02b60:	14a00013 	bnez	a1,47c02bb0 <vsprintf+0x200>
47c02b64:	2406000a 	li	a2,10
47c02b68:	240a0025 	li	t2,37
47c02b6c:	a20a0000 	sb	t2,0(s0)
47c02b70:	8fa30084 	lw	v1,132(sp)
47c02b74:	26100001 	addiu	s0,s0,1
47c02b78:	90640000 	lbu	a0,0(v1)
47c02b7c:	1080ffa8 	beqz	a0,47c02a20 <vsprintf+0x70>
47c02b80:	2468ffff 	addiu	t0,v1,-1
47c02b84:	1000ffa4 	b	47c02a18 <vsprintf+0x68>
47c02b88:	a2040000 	sb	a0,0(s0)
47c02b8c:	25080001 	addiu	t0,t0,1
47c02b90:	afa80084 	sw	t0,132(sp)
47c02b94:	91050000 	lbu	a1,0(t0)
47c02b98:	00803821 	move	a3,a0
47c02b9c:	7c052420 	seb	a0,a1
47c02ba0:	2482ffdb 	addiu	v0,a0,-37
47c02ba4:	2c450054 	sltiu	a1,v0,84
47c02ba8:	10a0ffef 	beqz	a1,47c02b68 <vsprintf+0x1b8>
47c02bac:	2406000a 	li	a2,10
47c02bb0:	3c1847c0 	lui	t8,0x47c0
47c02bb4:	00027080 	sll	t6,v0,0x2
47c02bb8:	270f37f4 	addiu	t7,t8,14324
47c02bbc:	01cf6821 	addu	t5,t6,t7
47c02bc0:	8dab0000 	lw	t3,0(t5)
47c02bc4:	01600008 	jr	t3
47c02bc8:	00000000 	nop
47c02bcc:	0df009bc 	jal	47c026f0 <skip_atoi>
47c02bd0:	27a40084 	addiu	a0,sp,132
47c02bd4:	8fa80084 	lw	t0,132(sp)
47c02bd8:	240d002e 	li	t5,46
47c02bdc:	91050000 	lbu	a1,0(t0)
47c02be0:	00409021 	move	s2,v0
47c02be4:	7c057420 	seb	t6,a1
47c02be8:	15cdffd1 	bne	t6,t5,47c02b30 <vsprintf+0x180>
47c02bec:	240cffff 	li	t4,-1
47c02bf0:	25080001 	addiu	t0,t0,1
47c02bf4:	afa80084 	sw	t0,132(sp)
47c02bf8:	91030000 	lbu	v1,0(t0)
47c02bfc:	2466ffd0 	addiu	a2,v1,-48
47c02c00:	30cf00ff 	andi	t7,a2,0xff
47c02c04:	2dec000a 	sltiu	t4,t7,10
47c02c08:	15800015 	bnez	t4,47c02c60 <vsprintf+0x2b0>
47c02c0c:	7c03c420 	seb	t8,v1
47c02c10:	2407002a 	li	a3,42
47c02c14:	53070004 	beql	t8,a3,47c02c28 <vsprintf+0x278>
47c02c18:	26730004 	addiu	s3,s3,4
47c02c1c:	91050000 	lbu	a1,0(t0)
47c02c20:	1000ffc3 	b	47c02b30 <vsprintf+0x180>
47c02c24:	00006021 	move	t4,zero
47c02c28:	25080001 	addiu	t0,t0,1
47c02c2c:	8e6cfffc 	lw	t4,-4(s3)
47c02c30:	afa80084 	sw	t0,132(sp)
47c02c34:	0580fffa 	bltz	t4,47c02c20 <vsprintf+0x270>
47c02c38:	91050000 	lbu	a1,0(t0)
47c02c3c:	1000ffbd 	b	47c02b34 <vsprintf+0x184>
47c02c40:	7c052420 	seb	a0,a1
47c02c44:	8e72fffc 	lw	s2,-4(s3)
47c02c48:	25080001 	addiu	t0,t0,1
47c02c4c:	0641ffb3 	bgez	s2,47c02b1c <vsprintf+0x16c>
47c02c50:	afa80084 	sw	t0,132(sp)
47c02c54:	00129023 	negu	s2,s2
47c02c58:	1000ffb0 	b	47c02b1c <vsprintf+0x16c>
47c02c5c:	36310010 	ori	s1,s1,0x10
47c02c60:	0df009bc 	jal	47c026f0 <skip_atoi>
47c02c64:	27a40084 	addiu	a0,sp,132
47c02c68:	8fa80084 	lw	t0,132(sp)
47c02c6c:	1000fff1 	b	47c02c34 <vsprintf+0x284>
47c02c70:	00406021 	move	t4,v0
47c02c74:	36310040 	ori	s1,s1,0x40
47c02c78:	24060010 	li	a2,16
47c02c7c:	2405006c 	li	a1,108
47c02c80:	10e50003 	beq	a3,a1,47c02c90 <vsprintf+0x2e0>
47c02c84:	24040068 	li	a0,104
47c02c88:	10e400fb 	beq	a3,a0,47c03078 <vsprintf+0x6c8>
47c02c8c:	32220002 	andi	v0,s1,0x2
47c02c90:	32220002 	andi	v0,s1,0x2
47c02c94:	104000f6 	beqz	v0,47c03070 <vsprintf+0x6c0>
47c02c98:	26730004 	addiu	s3,s3,4
47c02c9c:	8e65fffc 	lw	a1,-4(s3)
47c02ca0:	144000f9 	bnez	v0,47c03088 <vsprintf+0x6d8>
47c02ca4:	02002021 	move	a0,s0
47c02ca8:	02002821 	move	a1,s0
47c02cac:	322e0040 	andi	t6,s1,0x40
47c02cb0:	3c1047c0 	lui	s0,0x47c0
47c02cb4:	260d4228 	addiu	t5,s0,16936
47c02cb8:	02205821 	move	t3,s1
47c02cbc:	02403821 	move	a3,s2
47c02cc0:	02a05021 	move	t2,s5
47c02cc4:	11c00003 	beqz	t6,47c02cd4 <vsprintf+0x324>
47c02cc8:	01808021 	move	s0,t4
47c02ccc:	3c0f47c0 	lui	t7,0x47c0
47c02cd0:	25ed4250 	addiu	t5,t7,16976
47c02cd4:	31780010 	andi	t8,t3,0x10
47c02cd8:	13000003 	beqz	t8,47c02ce8 <vsprintf+0x338>
47c02cdc:	24dffffe 	addiu	ra,a2,-2
47c02ce0:	2411fffe 	li	s1,-2
47c02ce4:	01715824 	and	t3,t3,s1
47c02ce8:	2ff90023 	sltiu	t9,ra,35
47c02cec:	13200057 	beqz	t9,47c02e4c <vsprintf+0x49c>
47c02cf0:	00002021 	move	a0,zero
47c02cf4:	31620001 	andi	v0,t3,0x1
47c02cf8:	240e0030 	li	t6,48
47c02cfc:	24120020 	li	s2,32
47c02d00:	31680002 	andi	t0,t3,0x2
47c02d04:	0242700a 	movz	t6,s2,v0
47c02d08:	11000006 	beqz	t0,47c02d24 <vsprintf+0x374>
47c02d0c:	00008821 	move	s1,zero
47c02d10:	31690004 	andi	t1,t3,0x4
47c02d14:	112000e4 	beqz	t1,47c030a8 <vsprintf+0x6f8>
47c02d18:	31630008 	andi	v1,t3,0x8
47c02d1c:	24e7ffff 	addiu	a3,a3,-1
47c02d20:	2411002b 	li	s1,43
47c02d24:	316f0020 	andi	t7,t3,0x20
47c02d28:	11e00007 	beqz	t7,47c02d48 <vsprintf+0x398>
47c02d2c:	00004821 	move	t1,zero
47c02d30:	24040010 	li	a0,16
47c02d34:	10c400e1 	beq	a2,a0,47c030bc <vsprintf+0x70c>
47c02d38:	38d90008 	xori	t9,a2,0x8
47c02d3c:	2f380001 	sltiu	t8,t9,1
47c02d40:	00f83823 	subu	a3,a3,t8
47c02d44:	00004821 	move	t1,zero
47c02d48:	16a00044 	bnez	s5,47c02e5c <vsprintf+0x4ac>
47c02d4c:	27a80018 	addiu	t0,sp,24
47c02d50:	240a0030 	li	t2,48
47c02d54:	24090001 	li	t1,1
47c02d58:	a3aa0018 	sb	t2,24(sp)
47c02d5c:	0189402a 	slt	t0,t4,t1
47c02d60:	01202021 	move	a0,t1
47c02d64:	0208200a 	movz	a0,s0,t0
47c02d68:	316c0011 	andi	t4,t3,0x11
47c02d6c:	15800008 	bnez	t4,47c02d90 <vsprintf+0x3e0>
47c02d70:	00e43823 	subu	a3,a3,a0
47c02d74:	18e00006 	blez	a3,47c02d90 <vsprintf+0x3e0>
47c02d78:	00000000 	nop
47c02d7c:	24020020 	li	v0,32
47c02d80:	24e7ffff 	addiu	a3,a3,-1
47c02d84:	a0a20000 	sb	v0,0(a1)
47c02d88:	1ce0fffd 	bgtz	a3,47c02d80 <vsprintf+0x3d0>
47c02d8c:	24a50001 	addiu	a1,a1,1
47c02d90:	12200003 	beqz	s1,47c02da0 <vsprintf+0x3f0>
47c02d94:	00000000 	nop
47c02d98:	a0b10000 	sb	s1,0(a1)
47c02d9c:	24a50001 	addiu	a1,a1,1
47c02da0:	11e00007 	beqz	t7,47c02dc0 <vsprintf+0x410>
47c02da4:	31780010 	andi	t8,t3,0x10
47c02da8:	24100008 	li	s0,8
47c02dac:	10d000c5 	beq	a2,s0,47c030c4 <vsprintf+0x714>
47c02db0:	240f0010 	li	t7,16
47c02db4:	10cf00c9 	beq	a2,t7,47c030dc <vsprintf+0x72c>
47c02db8:	24110030 	li	s1,48
47c02dbc:	31780010 	andi	t8,t3,0x10
47c02dc0:	17000008 	bnez	t8,47c02de4 <vsprintf+0x434>
47c02dc4:	0124582a 	slt	t3,t1,a0
47c02dc8:	10000003 	b	47c02dd8 <vsprintf+0x428>
47c02dcc:	00000000 	nop
47c02dd0:	24e7ffff 	addiu	a3,a3,-1
47c02dd4:	24a50001 	addiu	a1,a1,1
47c02dd8:	5ce0fffd 	bgtzl	a3,47c02dd0 <vsprintf+0x420>
47c02ddc:	a0ae0000 	sb	t6,0(a1)
47c02de0:	0124582a 	slt	t3,t1,a0
47c02de4:	11600007 	beqz	t3,47c02e04 <vsprintf+0x454>
47c02de8:	00000000 	nop
47c02dec:	24030030 	li	v1,48
47c02df0:	2484ffff 	addiu	a0,a0,-1
47c02df4:	0124702a 	slt	t6,t1,a0
47c02df8:	a0a30000 	sb	v1,0(a1)
47c02dfc:	15c0fffc 	bnez	t6,47c02df0 <vsprintf+0x440>
47c02e00:	24a50001 	addiu	a1,a1,1
47c02e04:	19200008 	blez	t1,47c02e28 <vsprintf+0x478>
47c02e08:	27a40018 	addiu	a0,sp,24
47c02e0c:	01241821 	addu	v1,t1,a0
47c02e10:	2463ffff 	addiu	v1,v1,-1
47c02e14:	90790000 	lbu	t9,0(v1)
47c02e18:	2529ffff 	addiu	t1,t1,-1
47c02e1c:	a0b90000 	sb	t9,0(a1)
47c02e20:	1d20fffb 	bgtz	t1,47c02e10 <vsprintf+0x460>
47c02e24:	24a50001 	addiu	a1,a1,1
47c02e28:	18e00007 	blez	a3,47c02e48 <vsprintf+0x498>
47c02e2c:	8fa80084 	lw	t0,132(sp)
47c02e30:	24020020 	li	v0,32
47c02e34:	24e7ffff 	addiu	a3,a3,-1
47c02e38:	a0a20000 	sb	v0,0(a1)
47c02e3c:	1ce0fffd 	bgtz	a3,47c02e34 <vsprintf+0x484>
47c02e40:	24a50001 	addiu	a1,a1,1
47c02e44:	8fa80084 	lw	t0,132(sp)
47c02e48:	00a02021 	move	a0,a1
47c02e4c:	25080001 	addiu	t0,t0,1
47c02e50:	00808021 	move	s0,a0
47c02e54:	1000fef4 	b	47c02a28 <vsprintf+0x78>
47c02e58:	afa80084 	sw	t0,132(sp)
47c02e5c:	0146001b 	divu	zero,t2,a2
47c02e60:	00c001f4 	teq	a2,zero,0x7
47c02e64:	25290001 	addiu	t1,t1,1
47c02e68:	00001810 	mfhi	v1
47c02e6c:	0000f812 	mflo	ra
47c02e70:	006d1021 	addu	v0,v1,t5
47c02e74:	90520000 	lbu	s2,0(v0)
47c02e78:	00005012 	mflo	t2
47c02e7c:	a1120000 	sb	s2,0(t0)
47c02e80:	13e0ffb6 	beqz	ra,47c02d5c <vsprintf+0x3ac>
47c02e84:	25080001 	addiu	t0,t0,1
47c02e88:	0146001b 	divu	zero,t2,a2
47c02e8c:	00c001f4 	teq	a2,zero,0x7
47c02e90:	25290001 	addiu	t1,t1,1
47c02e94:	00001810 	mfhi	v1
47c02e98:	0000f812 	mflo	ra
47c02e9c:	006d1021 	addu	v0,v1,t5
47c02ea0:	90520000 	lbu	s2,0(v0)
47c02ea4:	00005012 	mflo	t2
47c02ea8:	a1120000 	sb	s2,0(t0)
47c02eac:	17e0ffeb 	bnez	ra,47c02e5c <vsprintf+0x4ac>
47c02eb0:	25080001 	addiu	t0,t0,1
47c02eb4:	1000ffaa 	b	47c02d60 <vsprintf+0x3b0>
47c02eb8:	0189402a 	slt	t0,t4,t1
47c02ebc:	26730004 	addiu	s3,s3,4
47c02ec0:	8e64fffc 	lw	a0,-4(s3)
47c02ec4:	10800083 	beqz	a0,47c030d4 <vsprintf+0x724>
47c02ec8:	3c0647c0 	lui	a2,0x47c0
47c02ecc:	01802821 	move	a1,t4
47c02ed0:	1180000a 	beqz	t4,47c02efc <vsprintf+0x54c>
47c02ed4:	00801821 	move	v1,a0
47c02ed8:	80820000 	lb	v0,0(a0)
47c02edc:	10400008 	beqz	v0,47c02f00 <vsprintf+0x550>
47c02ee0:	00643023 	subu	a2,v1,a0
47c02ee4:	24a5ffff 	addiu	a1,a1,-1
47c02ee8:	10a00004 	beqz	a1,47c02efc <vsprintf+0x54c>
47c02eec:	24630001 	addiu	v1,v1,1
47c02ef0:	80620000 	lb	v0,0(v1)
47c02ef4:	1440fffc 	bnez	v0,47c02ee8 <vsprintf+0x538>
47c02ef8:	24a5ffff 	addiu	a1,a1,-1
47c02efc:	00643023 	subu	a2,v1,a0
47c02f00:	322c0010 	andi	t4,s1,0x10
47c02f04:	15800009 	bnez	t4,47c02f2c <vsprintf+0x57c>
47c02f08:	00d2282a 	slt	a1,a2,s2
47c02f0c:	10a00007 	beqz	a1,47c02f2c <vsprintf+0x57c>
47c02f10:	00000000 	nop
47c02f14:	24020020 	li	v0,32
47c02f18:	2652ffff 	addiu	s2,s2,-1
47c02f1c:	00d2282a 	slt	a1,a2,s2
47c02f20:	a2020000 	sb	v0,0(s0)
47c02f24:	14a0fffc 	bnez	a1,47c02f18 <vsprintf+0x568>
47c02f28:	26100001 	addiu	s0,s0,1
47c02f2c:	18c00007 	blez	a2,47c02f4c <vsprintf+0x59c>
47c02f30:	00c01821 	move	v1,a2
47c02f34:	90870000 	lbu	a3,0(a0)
47c02f38:	2463ffff 	addiu	v1,v1,-1
47c02f3c:	a2070000 	sb	a3,0(s0)
47c02f40:	24840001 	addiu	a0,a0,1
47c02f44:	1460fffb 	bnez	v1,47c02f34 <vsprintf+0x584>
47c02f48:	26100001 	addiu	s0,s0,1
47c02f4c:	10a00006 	beqz	a1,47c02f68 <vsprintf+0x5b8>
47c02f50:	24030020 	li	v1,32
47c02f54:	2652ffff 	addiu	s2,s2,-1
47c02f58:	00d2c82a 	slt	t9,a2,s2
47c02f5c:	a2030000 	sb	v1,0(s0)
47c02f60:	1720fffc 	bnez	t9,47c02f54 <vsprintf+0x5a4>
47c02f64:	26100001 	addiu	s0,s0,1
47c02f68:	8fa80084 	lw	t0,132(sp)
47c02f6c:	25080001 	addiu	t0,t0,1
47c02f70:	1000fead 	b	47c02a28 <vsprintf+0x78>
47c02f74:	afa80084 	sw	t0,132(sp)
47c02f78:	241fffff 	li	ra,-1
47c02f7c:	125f0035 	beq	s2,ra,47c03054 <vsprintf+0x6a4>
47c02f80:	26730004 	addiu	s3,s3,4
47c02f84:	8e65fffc 	lw	a1,-4(s3)
47c02f88:	02002021 	move	a0,s0
47c02f8c:	02403821 	move	a3,s2
47c02f90:	24060010 	li	a2,16
47c02f94:	afac0010 	sw	t4,16(sp)
47c02f98:	0df009d5 	jal	47c02754 <number_signed>
47c02f9c:	afb10014 	sw	s1,20(sp)
47c02fa0:	00408021 	move	s0,v0
47c02fa4:	1000fff1 	b	47c02f6c <vsprintf+0x5bc>
47c02fa8:	8fa80084 	lw	t0,132(sp)
47c02fac:	1000ff33 	b	47c02c7c <vsprintf+0x2cc>
47c02fb0:	24060008 	li	a2,8
47c02fb4:	26730004 	addiu	s3,s3,4
47c02fb8:	8e72fffc 	lw	s2,-4(s3)
47c02fbc:	02141023 	subu	v0,s0,s4
47c02fc0:	25080001 	addiu	t0,t0,1
47c02fc4:	ae420000 	sw	v0,0(s2)
47c02fc8:	1000fe97 	b	47c02a28 <vsprintf+0x78>
47c02fcc:	afa80084 	sw	t0,132(sp)
47c02fd0:	1000ff2a 	b	47c02c7c <vsprintf+0x2cc>
47c02fd4:	36310080 	ori	s1,s1,0x80
47c02fd8:	1000ff28 	b	47c02c7c <vsprintf+0x2cc>
47c02fdc:	36310002 	ori	s1,s1,0x2
47c02fe0:	32280010 	andi	t0,s1,0x10
47c02fe4:	5500000a 	bnezl	t0,47c03010 <vsprintf+0x660>
47c02fe8:	26730004 	addiu	s3,s3,4
47c02fec:	2652ffff 	addiu	s2,s2,-1
47c02ff0:	5a400007 	blezl	s2,47c03010 <vsprintf+0x660>
47c02ff4:	26730004 	addiu	s3,s3,4
47c02ff8:	24020020 	li	v0,32
47c02ffc:	2652ffff 	addiu	s2,s2,-1
47c03000:	a2020000 	sb	v0,0(s0)
47c03004:	1e40fffd 	bgtz	s2,47c02ffc <vsprintf+0x64c>
47c03008:	26100001 	addiu	s0,s0,1
47c0300c:	26730004 	addiu	s3,s3,4
47c03010:	8e71fffc 	lw	s1,-4(s3)
47c03014:	2647ffff 	addiu	a3,s2,-1
47c03018:	a2110000 	sb	s1,0(s0)
47c0301c:	18e0ffd2 	blez	a3,47c02f68 <vsprintf+0x5b8>
47c03020:	26100001 	addiu	s0,s0,1
47c03024:	24020020 	li	v0,32
47c03028:	24e7ffff 	addiu	a3,a3,-1
47c0302c:	a2020000 	sb	v0,0(s0)
47c03030:	1ce0fffd 	bgtz	a3,47c03028 <vsprintf+0x678>
47c03034:	26100001 	addiu	s0,s0,1
47c03038:	1000ffcc 	b	47c02f6c <vsprintf+0x5bc>
47c0303c:	8fa80084 	lw	t0,132(sp)
47c03040:	24090025 	li	t1,37
47c03044:	a2090000 	sb	t1,0(s0)
47c03048:	8fa80084 	lw	t0,132(sp)
47c0304c:	1000fe74 	b	47c02a20 <vsprintf+0x70>
47c03050:	26100001 	addiu	s0,s0,1
47c03054:	24120008 	li	s2,8
47c03058:	8e65fffc 	lw	a1,-4(s3)
47c0305c:	36310001 	ori	s1,s1,0x1
47c03060:	02002021 	move	a0,s0
47c03064:	02403821 	move	a3,s2
47c03068:	1000ffca 	b	47c02f94 <vsprintf+0x5e4>
47c0306c:	24060010 	li	a2,16
47c03070:	1000ff0d 	b	47c02ca8 <vsprintf+0x2f8>
47c03074:	8e75fffc 	lw	s5,-4(s3)
47c03078:	10400009 	beqz	v0,47c030a0 <vsprintf+0x6f0>
47c0307c:	26730004 	addiu	s3,s3,4
47c03080:	1000ff07 	b	47c02ca0 <vsprintf+0x2f0>
47c03084:	8665fffc 	lh	a1,-4(s3)
47c03088:	02403821 	move	a3,s2
47c0308c:	afac0010 	sw	t4,16(sp)
47c03090:	0df009d5 	jal	47c02754 <number_signed>
47c03094:	afb10014 	sw	s1,20(sp)
47c03098:	1000ffc2 	b	47c02fa4 <vsprintf+0x5f4>
47c0309c:	00408021 	move	s0,v0
47c030a0:	1000ff01 	b	47c02ca8 <vsprintf+0x2f8>
47c030a4:	9675fffc 	lhu	s5,-4(s3)
47c030a8:	1060ff1f 	beqz	v1,47c02d28 <vsprintf+0x378>
47c030ac:	316f0020 	andi	t7,t3,0x20
47c030b0:	24e7ffff 	addiu	a3,a3,-1
47c030b4:	1000ff1c 	b	47c02d28 <vsprintf+0x378>
47c030b8:	24110020 	li	s1,32
47c030bc:	1000ff21 	b	47c02d44 <vsprintf+0x394>
47c030c0:	24e7fffe 	addiu	a3,a3,-2
47c030c4:	240d0030 	li	t5,48
47c030c8:	a0ad0000 	sb	t5,0(a1)
47c030cc:	1000ff3b 	b	47c02dbc <vsprintf+0x40c>
47c030d0:	24a50001 	addiu	a1,a1,1
47c030d4:	1000ff7d 	b	47c02ecc <vsprintf+0x51c>
47c030d8:	24c44278 	addiu	a0,a2,17016
47c030dc:	a0b10000 	sb	s1,0(a1)
47c030e0:	91a60021 	lbu	a2,33(t5)
47c030e4:	a0a60001 	sb	a2,1(a1)
47c030e8:	1000ff34 	b	47c02dbc <vsprintf+0x40c>
47c030ec:	24a50002 	addiu	a1,a1,2

47c030f0 <strcmp>:
47c030f0:	90820000 	lbu	v0,0(a0)
47c030f4:	90a30000 	lbu	v1,0(a1)
47c030f8:	24840001 	addiu	a0,a0,1
47c030fc:	10400005 	beqz	v0,47c03114 <strcmp+0x24>
47c03100:	24a50001 	addiu	a1,a1,1
47c03104:	5043fffb 	beql	v0,v1,47c030f4 <strcmp+0x4>
47c03108:	90820000 	lbu	v0,0(a0)
47c0310c:	03e00008 	jr	ra
47c03110:	00431023 	subu	v0,v0,v1
47c03114:	03e00008 	jr	ra
47c03118:	00031023 	negu	v0,v1
47c0311c:	00000000 	nop

47c03120 <memcpy>:
47c03120:	00801021 	move	v0,a0

47c03124 <__memcpy>:
47c03124:	cca00000 	pref	0x0,0(a1)
47c03128:	cc810000 	pref	0x1,0(a0)
47c0312c:	2cca0004 	sltiu	t2,a2,4
47c03130:	30890003 	andi	t1,a0,0x3
47c03134:	cca00010 	pref	0x0,16(a1)
47c03138:	cc810010 	pref	0x1,16(a0)
47c0313c:	15400066 	bnez	t2,47c032d8 <copy_bytes_checklen>
47c03140:	30a80003 	andi	t0,a1,0x3
47c03144:	cca00020 	pref	0x0,32(a1)
47c03148:	cc810020 	pref	0x1,32(a0)
47c0314c:	15200035 	bnez	t1,47c03224 <dst_unaligned>
47c03150:	00000000 	nop
47c03154:	1500003e 	bnez	t0,47c03250 <src_unaligned_dst_aligned>

47c03158 <both_aligned>:
47c03158:	00064102 	srl	t0,a2,0x4
47c0315c:	11000013 	beqz	t0,47c031ac <cleanup_both_aligned>
47c03160:	30d8000f 	andi	t8,a2,0xf
47c03164:	cca00030 	pref	0x0,48(a1)
47c03168:	cc810030 	pref	0x1,48(a0)
47c0316c:	00000000 	nop
47c03170:	8ca80000 	lw	t0,0(a1)
47c03174:	8ca90004 	lw	t1,4(a1)
47c03178:	8caa0008 	lw	t2,8(a1)
47c0317c:	8cab000c 	lw	t3,12(a1)
47c03180:	ac880000 	sw	t0,0(a0)
47c03184:	ac890004 	sw	t1,4(a0)
47c03188:	ac8a0008 	sw	t2,8(a0)
47c0318c:	ac8b000c 	sw	t3,12(a0)
47c03190:	20c6fff0 	addi	a2,a2,-16
47c03194:	24a50010 	addiu	a1,a1,16
47c03198:	24840010 	addiu	a0,a0,16
47c0319c:	cca00030 	pref	0x0,48(a1)
47c031a0:	cc810030 	pref	0x1,48(a0)
47c031a4:	14d8fff2 	bne	a2,t8,47c03170 <both_aligned+0x18>
47c031a8:	00000000 	nop

47c031ac <cleanup_both_aligned>:
47c031ac:	10c00057 	beqz	a2,47c0330c <done>
47c031b0:	2cc80008 	sltiu	t0,a2,8
47c031b4:	15000009 	bnez	t0,47c031dc <less_than_2units>
47c031b8:	30d80003 	andi	t8,a2,0x3
47c031bc:	8ca80000 	lw	t0,0(a1)
47c031c0:	8ca90004 	lw	t1,4(a1)
47c031c4:	20c6fff8 	addi	a2,a2,-8
47c031c8:	20a50008 	addi	a1,a1,8
47c031cc:	ac880000 	sw	t0,0(a0)
47c031d0:	ac890004 	sw	t1,4(a0)
47c031d4:	10c0004d 	beqz	a2,47c0330c <done>
47c031d8:	20840008 	addi	a0,a0,8

47c031dc <less_than_2units>:
47c031dc:	13060040 	beq	t8,a2,47c032e0 <copy_bytes>
47c031e0:	00000000 	nop
47c031e4:	8ca80000 	lw	t0,0(a1)
47c031e8:	24a50004 	addiu	a1,a1,4
47c031ec:	20c6fffc 	addi	a2,a2,-4
47c031f0:	ac880000 	sw	t0,0(a0)
47c031f4:	1706fffb 	bne	t8,a2,47c031e4 <less_than_2units+0x8>
47c031f8:	24840004 	addiu	a0,a0,4
47c031fc:	10c00043 	beqz	a2,47c0330c <done>
47c03200:	00864820 	add	t1,a0,a2
47c03204:	240a0020 	li	t2,32
47c03208:	0006c0c0 	sll	t8,a2,0x3
47c0320c:	8ca80000 	lw	t0,0(a1)
47c03210:	01585022 	sub	t2,t2,t8
47c03214:	01484004 	sllv	t0,t0,t2
47c03218:	a928ffff 	swl	t0,-1(t1)
47c0321c:	03e00008 	jr	ra
47c03220:	00003021 	move	a2,zero

47c03224 <dst_unaligned>:
47c03224:	98ab0000 	lwr	t3,0(a1)
47c03228:	240a0004 	li	t2,4
47c0322c:	88ab0003 	lwl	t3,3(a1)
47c03230:	01495022 	sub	t2,t2,t1
47c03234:	0109c026 	xor	t8,t0,t1
47c03238:	b88b0000 	swr	t3,0(a0)
47c0323c:	10ca0033 	beq	a2,t2,47c0330c <done>
47c03240:	00ca3022 	sub	a2,a2,t2
47c03244:	008a2020 	add	a0,a0,t2
47c03248:	1300ffc3 	beqz	t8,47c03158 <both_aligned>
47c0324c:	00aa2820 	add	a1,a1,t2

47c03250 <src_unaligned_dst_aligned>:
47c03250:	00064102 	srl	t0,a2,0x4
47c03254:	cca00030 	pref	0x0,48(a1)
47c03258:	11000014 	beqz	t0,47c032ac <cleanup_src_unaligned>
47c0325c:	30d8000f 	andi	t8,a2,0xf
47c03260:	cc800030 	pref	0x0,48(a0)
47c03264:	98a80000 	lwr	t0,0(a1)
47c03268:	98a90004 	lwr	t1,4(a1)
47c0326c:	20c6fff0 	addi	a2,a2,-16
47c03270:	88a80003 	lwl	t0,3(a1)
47c03274:	88a90007 	lwl	t1,7(a1)
47c03278:	98aa0008 	lwr	t2,8(a1)
47c0327c:	98ab000c 	lwr	t3,12(a1)
47c03280:	88aa000b 	lwl	t2,11(a1)
47c03284:	88ab000f 	lwl	t3,15(a1)
47c03288:	cca00050 	pref	0x0,80(a1)
47c0328c:	20a50010 	addi	a1,a1,16
47c03290:	ac880000 	sw	t0,0(a0)
47c03294:	ac890004 	sw	t1,4(a0)
47c03298:	ac8a0008 	sw	t2,8(a0)
47c0329c:	ac8b000c 	sw	t3,12(a0)
47c032a0:	cc810050 	pref	0x1,80(a0)
47c032a4:	14d8ffef 	bne	a2,t8,47c03264 <src_unaligned_dst_aligned+0x14>
47c032a8:	20840010 	addi	a0,a0,16

47c032ac <cleanup_src_unaligned>:
47c032ac:	10c00017 	beqz	a2,47c0330c <done>
47c032b0:	30d80003 	andi	t8,a2,0x3
47c032b4:	1306000a 	beq	t8,a2,47c032e0 <copy_bytes>
47c032b8:	00000000 	nop
47c032bc:	98a80000 	lwr	t0,0(a1)
47c032c0:	88a80003 	lwl	t0,3(a1)
47c032c4:	20a50004 	addi	a1,a1,4
47c032c8:	20c6fffc 	addi	a2,a2,-4
47c032cc:	ac880000 	sw	t0,0(a0)
47c032d0:	14d8fffa 	bne	a2,t8,47c032bc <cleanup_src_unaligned+0x10>
47c032d4:	20840004 	addi	a0,a0,4

47c032d8 <copy_bytes_checklen>:
47c032d8:	10c0000c 	beqz	a2,47c0330c <done>
47c032dc:	00000000 	nop

47c032e0 <copy_bytes>:
47c032e0:	80a80000 	lb	t0,0(a1)
47c032e4:	20c6ffff 	addi	a2,a2,-1
47c032e8:	10c00008 	beqz	a2,47c0330c <done>
47c032ec:	a0880000 	sb	t0,0(a0)
47c032f0:	80a80001 	lb	t0,1(a1)
47c032f4:	20c6ffff 	addi	a2,a2,-1
47c032f8:	10c00004 	beqz	a2,47c0330c <done>
47c032fc:	a0880001 	sb	t0,1(a0)
47c03300:	80a80002 	lb	t0,2(a1)
47c03304:	20c6ffff 	addi	a2,a2,-1
47c03308:	a0880002 	sb	t0,2(a0)

47c0330c <done>:
47c0330c:	03e00008 	jr	ra
47c03310:	00000000 	nop
47c03314:	00000000 	nop
47c03318:	00000000 	nop
47c0331c:	00000000 	nop

47c03320 <gui_set_language_mode>:
47c03320:	3c030003 	lui	v1,0x3
47c03324:	34630021 	ori	v1,v1,0x21
47c03328:	0000000c 	syscall	# syscall 0x00030021 gui_set_language_mode

47c0332c <gui_create_font>:
47c0332c:	3c030003 	lui	v1,0x3
47c03330:	3463002b 	ori	v1,v1,0x2b
47c03334:	0000000c 	syscall	# syscall 0x0003002b gui_create_font

47c03338 <gui_destroy_font>:
47c03338:	3c030003 	lui	v1,0x3
47c0333c:	3463002c 	ori	v1,v1,0x2c
47c03340:	0000000c 	syscall	# syscall 0x0003002c gui_destroy_font

47c03344 <gui_fb_device_control>:
47c03344:	3c030003 	lui	v1,0x3
47c03348:	34630036 	ori	v1,v1,0x36
47c0334c:	0000000c 	syscall	# syscall 0x00030036 gui_fb_device_control

47c03350 <gui_framebuffer_update>:
47c03350:	3c030003 	lui	v1,0x3
47c03354:	3463003b 	ori	v1,v1,0x3b
47c03358:	0000000c 	syscall	# syscall 0x0003003b gui_framebuffer_update

47c0335c <gui_screen_update>:
47c0335c:	3c030003 	lui	v1,0x3
47c03360:	3463003c 	ori	v1,v1,0x3c
47c03364:	0000000c 	syscall	# syscall 0x0003003c gui_screen_update

47c03368 <gui_wm_default_callback>:
47c03368:	3c030003 	lui	v1,0x3
47c0336c:	34630040 	ori	v1,v1,0x40
47c03370:	0000000c 	syscall	# syscall 0x00030040 gui_wm_default_callback

47c03374 <gui_wm_create_window>:
47c03374:	3c030003 	lui	v1,0x3
47c03378:	34630048 	ori	v1,v1,0x48
47c0337c:	0000000c 	syscall	# syscall 0x00030048 gui_wm_create_window

47c03380 <gui_wm_set_focus>:
47c03380:	3c030003 	lui	v1,0x3
47c03384:	3463004a 	ori	v1,v1,0x4a
47c03388:	0000000c 	syscall	# syscall 0x0003004a gui_wm_set_focus

47c0338c <gui_wm_delete_window>:
47c0338c:	3c030003 	lui	v1,0x3
47c03390:	3463004b 	ori	v1,v1,0x4b
47c03394:	0000000c 	syscall	# syscall 0x0003004b gui_wm_delete_window

47c03398 <gui_wm_send_key_message>:
47c03398:	3c030003 	lui	v1,0x3
47c0339c:	34630053 	ori	v1,v1,0x53
47c033a0:	0000000c 	syscall	# syscall 0x00030053 gui_wm_send_key_message

47c033a4 <gui_dc_get>:
47c033a4:	3c030003 	lui	v1,0x3
47c033a8:	34630056 	ori	v1,v1,0x56
47c033ac:	0000000c 	syscall	# syscall 0x00030056 gui_dc_get

47c033b0 <gui_dc_set_default_fontface>:
47c033b0:	3c030003 	lui	v1,0x3
47c033b4:	34630058 	ori	v1,v1,0x58
47c033b8:	0000000c 	syscall	# syscall 0x00030058 gui_dc_set_default_fontface

47c033bc <set_config>:
47c033bc:	3c030011 	lui	v1,0x11
47c033c0:	34630001 	ori	v1,v1,0x1
47c033c4:	0000000c 	syscall	# syscall 0x00110001 set_config
47c033c8:	00000000 	nop

47c033cc <get_config>:
47c033cc:	3c030011 	lui	v1,0x11
47c033d0:	0000000c 	syscall	# syscall 0x00110000 get_config
47c033d4:	00000000 	nop

47c033d8 <api_install>:
47c033d8:	3c030001 	lui	v1,0x1
47c033dc:	34630028 	ori	v1,v1,0x28
47c033e0:	0000000c 	syscall	# syscall 0x00010028 api_install

47c033e4 <api_uninstall>:
47c033e4:	3c030001 	lui	v1,0x1
47c033e8:	34630029 	ori	v1,v1,0x29
47c033ec:	0000000c 	syscall	# syscall 0x00010029 api_uninstall

47c033f0 <printf>:
47c033f0:	3c030001 	lui	v1,0x1
47c033f4:	34630032 	ori	v1,v1,0x32
47c033f8:	0000000c 	syscall	# syscall 0x00010032 printf

47c033fc <malloc_dma>:
47c033fc:	3c030001 	lui	v1,0x1
47c03400:	3463003c 	ori	v1,v1,0x3c
47c03404:	0000000c 	syscall	# syscall 0x0001003c kmalloc

47c03408 <free_dma>:
47c03408:	3c030001 	lui	v1,0x1
47c0340c:	3463003d 	ori	v1,v1,0x3d
47c03410:	0000000c 	syscall	# syscall 0x0001003d kfree

47c03414 <os_mem_query>:
47c03414:	3c030001 	lui	v1,0x1
47c03418:	3463003f 	ori	v1,v1,0x3f
47c0341c:	0000000c 	syscall	# syscall 0x0001003f os_mem_query

47c03420 <dlopen>:
47c03420:	3c030001 	lui	v1,0x1
47c03424:	3463006c 	ori	v1,v1,0x6c
47c03428:	0000000c 	syscall	# syscall 0x0001006c dlopen

47c0342c <dlclose>:
47c0342c:	3c030001 	lui	v1,0x1
47c03430:	3463006d 	ori	v1,v1,0x6d
47c03434:	0000000c 	syscall	# syscall 0x0001006d dlclose

47c03438 <app_map>:
47c03438:	47c03944 5db53c99 5db53c99 09dc2065     D9.G.<.].<.]e ..
47c03448:	47c0394c 24786779 24786779 2a75fca5     L9.Gygx$ygx$..u*
47c03458:	47c03954 796fbdec 796fbdec c835268e     T9.G..oy..oy.&5.
47c03468:	47c0395c 05eb5daa 05eb5daa f3ef14c4     \9.G.]...]......
47c03478:	47c03964 066c58b0 066c58b0 8f31dfa2     d9.G.Xl..Xl...1.
47c03488:	47c0396c 71348060 71348060 789d8fca     l9.G`.4q`.4q...x
47c03498:	47c03978 bae84b99 bae84b99 89d4af05     x9.G.K...K......
47c034a8:	47c03980 f59f51e6 f59f51e6 3bf14f90     .9.G.Q...Q...O.;
47c034b8:	47c0398c 61c515a6 61c515a6 d7faafa0     .9.G...a...a....
47c034c8:	47c03998 bfb1f804 bfb1f804 7ef5c126     .9.G........&..~
47c034d8:	47c039a0 fc286bc1 fc286bc1 bf1c7343     .9.G.k(..k(.Cs..
47c034e8:	47c039a8 bec15894 bec15894 ff1d8cda     .9.G.X...X......
47c034f8:	47c039b0 5769b82f 5769b82f 01c002e5     .9.G/.iW/.iW....
47c03508:	47c039b8 d929c12a d929c12a 3dbc5f7c     .9.G*.).*.).|_.=
47c03518:	47c039c0 e781619d e781619d 9c7cbabf     .9.G.a...a....|.
47c03528:	47c039c8 cbc631c0 cbc631c0 6eaac716     .9.G.1...1.....n
47c03538:	47c039d0 35db68db 35db68db 1df3ca71     .9.G.h.5.h.5q...
47c03548:	47c039d8 abd76dd6 abd76dd6 cd49cc08     .9.G.m...m....I.
47c03558:	47c039e0 9b7f51e9 9b7f51e9 99ed84eb     .9.G.Q...Q......
47c03568:	47c039e8 f6906957 f6906957 06c3658d     .9.GWi..Wi...e..
47c03578:	47c039f0 8f9c4975 8f9c4975 17948f99     .9.GuI..uI......
47c03588:	47c039fc 8fbb5944 8fbb5944 eef74de6     .9.GDY..DY...M..
47c03598:	47c03a00 88eaef88 88eaef88 e60e37d2     .:.G.........7..
47c035a8:	47c03a0c ff83ce9c ff83ce9c 5040c8a2     .:.G..........@P
47c035b8:	47c03a14 164dd8a9 164dd8a9 4d9a976b     .:.G..M...M.k..M
47c035c8:	47c03a1c 7a702796 7a702796 80f6de88     .:.G.'pz.'pz....
47c035d8:	47c03a24 508730e3 508730e3 a28fb139     $:.G.0.P.0.P9...
47c035e8:	47c03a2c b668ba88 b668ba88 eee0159e     ,:.G..h...h.....
47c035f8:	47c03a34 8f44ea65 8f44ea65 e966e2a7     4:.Ge.D.e.D...f.
47c03608:	47c03a3c 42a9ef52 42a9ef52 4c39b9a4     <:.GR..BR..B..9L

47c03618 <__func__.2>:
47c03618:	6b736564 5f706f74 64616f6c 7974735f     desktop_load_sty
47c03628:	0000656c                                le..

47c0362c <__FUNCTION__.1>:
47c0362c:	61657263 735f6574 6c676e69 61635f65     create_single_ca
47c0363c:	7361766e 00000000                       nvas....

47c03644 <__FUNCTION__.0>:
47c03644:	65746e65 69735f72 656c706d 75616c5f     enter_simple_lau
47c03654:	6568636e 65735f72 0065636e              ncher_sence.

47c03660 <desktop_apitbl>:
47c03660:	47c0175c                                \..G

47c03664 <s_clk_domain>:
47c03664:	00000000 00000015                       ........

47c0366c <__func__.7>:
47c0366c:	67736d5f 5f786f62 00006263              _msgbox_cb..

47c03678 <__func__.14>:
47c03678:	6572635f 5f657461 64616568 00726162     _create_headbar.

47c03688 <__func__.5>:
47c03688:	6563735f 645f656e 746b7365 735f706f     _scene_desktop_s
47c03698:	645f7465 75616665 665f746c 00746e6f     et_default_font.

47c036a8 <__func__.10>:
47c036a8:	6572635f 5f657461 756c6f76 6162656d     _create_volumeba
47c036b8:	00000072                                r...

47c036bc <__func__.0>:
47c036bc:	6e75616c 72656863 6563735f 645f656e     launcher_scene_d
47c036cc:	746b7365 0000706f                       esktop..

47c036d4 <__FUNCTION__.1>:
47c036d4:	6563735f 645f656e 746b7365 695f706f     _scene_desktop_i
47c036e4:	0074696e                                nit.

47c036e8 <__func__.2>:
47c036e8:	6563735f 645f656e 746b7365 695f706f     _scene_desktop_i
47c036f8:	0074696e                                nit.

47c036fc <__func__.3>:
47c036fc:	6563735f 645f656e 746b7365 6f5f706f     _scene_desktop_o
47c0370c:	5f6e6570 6d656874 00000065              pen_theme...

47c03718 <__func__.4>:
47c03718:	6563735f 645f656e 746b7365 6f5f706f     _scene_desktop_o
47c03728:	5f6e6570 5f727473 00736572              pen_str_res.

47c03734 <__func__.6>:
47c03734:	6572635f 5f657461 6267736d 0000786f     _create_msgbox..

47c03744 <__func__.8>:
47c03744:	6572635f 5f657461 756e656d 77656976     _create_menuview
47c03754:	6469775f 00746567                       _widget.

47c0375c <__func__.11>:
47c0375c:	6563735f 645f656e 746b7365 645f706f     _scene_desktop_d
47c0376c:	696e6965 00000074                       einit...

47c03774 <__func__.12>:
47c03774:	6563735f 645f656e 746b7365 635f706f     _scene_desktop_c
47c03784:	65736f6c 7274735f 7365725f 00000000     lose_str_res....

47c03794 <__func__.13>:
47c03794:	6563735f 645f656e 746b7365 635f706f     _scene_desktop_c
47c037a4:	65736f6c 6568745f 0000656d 47c02af8     lose_theme...*.G
47c037b4:	47c02a68 47c02a68 47c02af0 47c02a68     h*.Gh*.G.*.Gh*.G
47c037c4:	47c02a68 47c02a68 47c02a68 47c02a68     h*.Gh*.Gh*.Gh*.G
47c037d4:	47c02a68 47c02a68 47c02ae8 47c02a68     h*.Gh*.G.*.Gh*.G
47c037e4:	47c02ae0 47c02a68 47c02a68 47c02a64     .*.Gh*.Gh*.Gd*.G
47c037f4:	47c03040 47c02b68 47c02b68 47c02b68     @0.Gh+.Gh+.Gh+.G
47c03804:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c03814:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c03824:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c03834:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c03844:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c03854:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c03864:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c03874:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c03884:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c03894:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c038a4:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c038b4:	47c02b68 47c02b68 47c02b68 47c02c74     h+.Gh+.Gh+.Gt,.G
47c038c4:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c038d4:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c038e4:	47c02b68 47c02b68 47c02fe0 47c02fd8     h+.Gh+.G./.G./.G
47c038f4:	47c02b68 47c02b68 47c02b68 47c02b68     h+.Gh+.Gh+.Gh+.G
47c03904:	47c02fd8 47c02b68 47c02b68 47c02b68     ./.Gh+.Gh+.Gh+.G
47c03914:	47c02b68 47c02fb4 47c02fac 47c02f78     h+.G./.G./.Gx/.G
47c03924:	47c02b68 47c02b68 47c02ebc 47c02b68     h+.Gh+.G...Gh+.G
47c03934:	47c02fd0 47c02b68 47c02b68 47c02c78     ./.Gh+.Gh+.Gx,.G
47c03944:	65646976 0000006f 6973756d 00000063     video...music...
47c03954:	746f6870 0000006f 6f6f6265 0000006b     photo...ebook...
47c03964:	776f7262 00726573 636c6163 74616c75     browser.calculat
47c03974:	0000726f 63746177 00000068 656c6163     or..watch...cale
47c03984:	7261646e 00000000 6f636572 72656472     ndar....recorder
47c03994:	00000000 74746573 00676e69 656d6167     ....setting.game
47c039a4:	00000031 656d6167 00000032 656d6167     1...game2...game
47c039b4:	00000033 656d6167 00000034 656d6167     3...game4...game
47c039c4:	00000035 656d6167 00000036 656d6167     5...game6...game
47c039d4:	00000037 656d6167 00000038 656d6167     7...game8...game
47c039e4:	00000039 656d6167 00003031 6c756d65     9...game10..emul
47c039f4:	726f7461 00000000 00616267 615f6433     ator....gba.3d_a
47c03a04:	64616372 00000065 656d6167 00003131     rcade...game11..
47c03a14:	656d6167 00003231 656d6167 00003331     game12..game13..
47c03a24:	656d6167 00003431 656d6167 00003531     game14..game15..
47c03a34:	656d6167 00003631 656d6167 00003731     game16..game17..
47c03a44:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47c03a54:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47c03a64:	63202d2d 276e6e61 69662074 6420646e     -- cann't find d
47c03a74:	746b7365 7320706f 656e6563 00000a21     esktop scene!...
47c03a84:	6e75614c 72656863 7365645f 706f746b     Launcher_desktop
47c03a94:	2e69755f 00000063 5f525543 5f505041     _ui.c...CUR_APP_
47c03aa4:	00004449 5f525543 495f4742 00000044     ID..CUR_BG_ID...
47c03ab4:	6570200a 20726574 fdcaceb2 f3ceedb4     . peter ........
47c03ac4:	3a732520 3a752520 73252220 75662022      %s: %u: "%s" fu
47c03ad4:	6974636e 002e6e6f 6570200a 20726574     nction... peter 
47c03ae4:	2079656b bcb2adbb a8bdb4b4 dcb0a7ca     key ............
47c03af4:	3a732520 3a752520 73252220 75662022      %s: %u: "%s" fu
47c03b04:	6974636e 002e6e6f 4d2d2d0a 75685f72     nction...--Mr_hu
47c03b14:	20676e61 a8bdb4b4 b0beb3b1 bcb2adbb     ang ............
47c03b24:	dcb0a7ca 0000000a 4d2d2d0a 75685f72     .........--Mr_hu
47c03b34:	20676e61 a8bdb4b4 c3d3a6d3 bcb2adbb     ang ............
47c03b44:	dcb0a7ca 0000000a 4d2d2d0a 75685f72     .........--Mr_hu
47c03b54:	20676e61 a8bdb4b4 d0d6a1d1 adbbf2bf     ang ............
47c03b64:	a7cabcb2 000adcb0 7665642f 0062662f     ......../dev/fb.
47c03b74:	4d2d2d0a 75685f72 20676e61 aabff2b4     .--Mr_huang ....
47c03b84:	a7ca6266 000adcb0 4d2d2d0a 75685f72     fb.......--Mr_hu
47c03b94:	20676e61 ebc7eac9 e6b4dac4 e4bcd5bf     ang ............
47c03ba4:	dcb0a7ca 0000000a c6bb200a ddbdf4c3     ......... ......
47c03bb4:	746e4520 25207265 25203a73 22203a75      Enter %s: %u: "
47c03bc4:	20227325 636e7566 6e6f6974 0000002e     %s" function....
47c03bd4:	736f200a 6d656d5f 6575715f 3d207972     . os_mem_query =
47c03be4:	25783020 00000a78 4d2d2d0a 75685f72      0x%x....--Mr_hu
47c03bf4:	20676e61 d8d4d3bc edb44955 000af3ce     ang ....UI......
47c03c04:	4d2d2d0a 75685f72 20676e61 a8bdb4b4     .--Mr_huang ....
47c03c14:	bcb2adbb dcb0a7ca 0000000a 4f525245     ............ERRO
47c03c24:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47c03c34:	252d6425 64252c73 2d73252c 65202d2d     %d-%s,%d,%s--- e
47c03c44:	20746978 6b736564 0a706f74 00000000     xit desktop.....
47c03c54:	6e75616c 72656863 6563735f 645f656e     launcher_scene_d
47c03c64:	746b7365 632e706f 00000000 4f525245     esktop.c....ERRO
47c03c74:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47c03c84:	252d6425 64252c73 2d73252c 68202d2d     %d-%s,%d,%s--- h
47c03c94:	62646165 635f7261 74616572 61662065     eadbar_create fa
47c03ca4:	64656c69 000a0a0a 4d2d2d0a 75685f72     iled.....--Mr_hu
47c03cb4:	20676e61 a8bdb4b4 6e75616c 72656863     ang ....launcher
47c03cc4:	e6c3e7bd f3ceedb4 0000000a 4f525245     ............ERRO
47c03cd4:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47c03ce4:	252d6425 64252c73 2d73252c 67202d2d     %d-%s,%d,%s--- g
47c03cf4:	645f6975 65735f63 65645f74 6c756166     ui_dc_set_defaul
47c03d04:	6f665f74 6166746e 66206563 656c6961     t_fontface faile
47c03d14:	00000a64 4f525245 72652852 3d6f6e72     d...ERROR(errno=
47c03d24:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47c03d34:	2d73252c 63202d2d 206c6c61 5f697567     ,%s--- call gui_
47c03d44:	61657263 665f6574 20746e6f 6c696166     create_font fail
47c03d54:	000a6465 4f525245 72652852 3d6f6e72     ed..ERROR(errno=
47c03d64:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47c03d74:	2d73252c 63202d2d 74616572 6f762065     ,%s--- create vo
47c03d84:	656d756c 20726162 6d6d6f63 65206e6f     lumebar common e
47c03d94:	726f7272 0000000a 6e45200a 20726574     rror..... Enter 
47c03da4:	6b736564 20706f74 74696e69 3a732520     desktop init %s:
47c03db4:	3a752520 73252220 75662022 6974636e      %u: "%s" functi
47c03dc4:	002e6e6f 2e697567 00006f73 4f525245     on..gui.so..ERRO
47c03dd4:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47c03de4:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
47c03df4:	206e6570 20697567 2062696c 21727265     pen gui lib err!
47c03e04:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
47c03e14:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47c03e24:	2d73252c 73202d2d 656e6563 696e6920     ,%s--- scene ini
47c03e34:	72652074 21726f72 0000000a 75636f66     t error!....focu
47c03e44:	3d3d2073 00642520 252f7325 74732e73     s == %d.%s/%s.st
47c03e54:	00000079 6d6d6f63 69756e6f 00000000     y...commonui....
47c03e64:	6e75616c 72656863 00000000 4f525245     launcher....ERRO
47c03e74:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47c03e84:	252d6425 64252c73 2d73252c 6c202d2d     %d-%s,%d,%s--- l
47c03e94:	2064616f 6b736564 20706f74 6e656373     oad desktop scen
47c03ea4:	61662065 64656c69 0000000a 252f7325     e failed....%s/%
47c03eb4:	65722e73 00000073 4f525245 72652852     s.res...ERROR(er
47c03ec4:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
47c03ed4:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
47c03ee4:	66207325 656c6961 000a2164 252f7325     %s failed!..%s/%
47c03ef4:	73255f73 7274732e 00000000 4f525245     s_%s.str....ERRO
47c03f04:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47c03f14:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
47c03f24:	74616572 656d2065 6976756e 63207765     reate menuview c
47c03f34:	6f6d6d6f 7265206e 0a726f72 00000000     ommon error.....
47c03f44:	74697865 3e3e3e20 00000000 4f525245     exit >>>....ERRO
47c03f54:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47c03f64:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
47c03f74:	65736f6c 6d6f6320 206e6f6d 69727473     lose common stri
47c03f84:	7220676e 756f7365 20656372 6f727265     ng resource erro
47c03f94:	000a2172 4f525245 72652852 3d6f6e72     r!..ERROR(errno=
47c03fa4:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47c03fb4:	2d73252c 63202d2d 65736f6c 73656420     ,%s--- close des
47c03fc4:	706f746b 72747320 73657220 6372756f     ktop str resourc
47c03fd4:	61662065 2165736c 0000000a 4f525245     e false!....ERRO
47c03fe4:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47c03ff4:	252d6425 64252c73 2d73252c 73202d2d     %d-%s,%d,%s--- s
47c04004:	656e6563 69786520 72652074 21726f72     cene exit error!
47c04014:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
47c04024:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47c04034:	2d73252c 63202d2d 74616572 20474220     ,%s--- creat BG 
47c04044:	646e6977 6620776f 656c6961 000a0a64     window failed...
47c04054:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47c04064:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47c04074:	63202d2d 74616572 736d2065 786f6267     -- create msgbox
47c04084:	69616620 2164656c 0000000a 4d2d2d0a      failed!.....--M
47c04094:	75685f72 20676e61 a8bdb4b4 706d6973     r_huang ....simp
47c040a4:	6c20656c 636e7561 bd726568 b4e6c3e7     le launcher.....
47c040b4:	0af3ceed 00000000 4f525245 72652852     ........ERROR(er
47c040c4:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
47c040d4:	64252c73 2d73252c 63202d2d 65736f6c     s,%d,%s--- close
47c040e4:	70706120 72747320 20676e69 6f736572      app string reso
47c040f4:	65637275 72726520 0a21726f 00000000     urce error!.....
47c04104:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47c04114:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47c04124:	63202d2d 65736f6c 6d6f6320 206e6f6d     -- close common 
47c04134:	74636970 20657275 6f736572 65637275     picture resource
47c04144:	72726520 0a21726f 00000000 4f525245      error!.....ERRO
47c04154:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47c04164:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
47c04174:	65736f6c 73656420 706f746b 65687420     lose desktop the
47c04184:	7220656d 756f7365 20656372 736c6166     me resource fals
47c04194:	000a2165 4f525245 72652852 3d6f6e72     e!..ERROR(errno=
47c041a4:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47c041b4:	2d73252c 63202d2d 74616572 656d2065     ,%s--- create me
47c041c4:	6620756e 656c6961 000a2164 4f525245     nu failed!..ERRO
47c041d4:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47c041e4:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
47c041f4:	65736f6c 70706120 63697020 65727574     lose app picture
47c04204:	73657220 6372756f 72652065 21726f72      resource error!
47c04214:	0000000a 776f7242 00726573 74746553     ....Browser.Sett
47c04224:	00676e69 33323130 37363534 62613938     ing.0123456789ab
47c04234:	66656463 6a696867 6e6d6c6b 7271706f     cdefghijklmnopqr
47c04244:	76757473 7a797877 00000000 33323130     stuvwxyz....0123
47c04254:	37363534 42413938 46454443 4a494847     456789ABCDEFGHIJ
47c04264:	4e4d4c4b 5251504f 56555453 5a595857     KLMNOPQRSTUVWXYZ
47c04274:	00000000 4c554e3c                        ....<NULL>.

Disassembly of section .fini:

47c04280 <_fini>:
47c04280:	27bdffe0 	addiu	sp,sp,-32
47c04284:	afbf0014 	sw	ra,20(sp)
47c04288:	0df00973 	jal	47c025cc <__do_global_dtors_aux>
47c0428c:	00000000 	nop
47c04290:	8fbf0014 	lw	ra,20(sp)
47c04294:	27bd0020 	addiu	sp,sp,32
47c04298:	03e00008 	jr	ra
47c0429c:	00000000 	nop
