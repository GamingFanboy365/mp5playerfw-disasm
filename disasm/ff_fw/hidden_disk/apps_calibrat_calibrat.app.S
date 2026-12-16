# apps_calibrat_calibrat.app
# sha256 f99543dc6de2953ac9330f2ea17216c2f6dfc8bac9a5e4b39a3a838fe296faf1
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0x64c01a7c
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  64c00000  64c00000  00000080  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         000035d3  64c00020  64c00020  000000a0  2**5
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  64c035f4  64c035f4  00003674  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        00000008  64c04000  64c04000  00003694  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  64c04008  64c04008  0000369c  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         00000008  64c04014  64c04014  000036a8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .bss          000000bc  64c0401c  64c0401c  000036b0  2**2
#                   ALLOC
#   7 .reginfo      00000018  00000000  00000000  000036b0  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   8 .pdr          00000c60  00000000  00000000  000036c8  2**2
#                   CONTENTS, READONLY
#   9 .mdebug.abi32 00000000  00000000  00000000  00004328  2**0
#                   CONTENTS, READONLY
#  10 .debug_abbrev 00000995  00000000  00000000  00004328  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_info   00002b94  00000000  00000000  00004cbd  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_line   00000c1b  00000000  00000000  00007851  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_frame  000002ec  00000000  00000000  0000846c  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_pubnames 00000338  00000000  00000000  00008758  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_aranges 000001b0  00000000  00000000  00008a90  2**3
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .debug_ranges 00000128  00000000  00000000  00008c40  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  17 .debug_str    00001c60  00000000  00000000  00008d68  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  18 .comment      000001ae  00000000  00000000  0000a9c8  2**0
#                   CONTENTS, READONLY



Disassembly of section .init:

64c00000 <_init>:
64c00000:	27bdffe0 	addiu	sp,sp,-32
64c00004:	afbf0014 	sw	ra,20(sp)
64c00008:	0d300720 	jal	64c01c80 <__do_global_ctors_aux>
64c0000c:	00000000 	nop
64c00010:	8fbf0014 	lw	ra,20(sp)
64c00014:	27bd0020 	addiu	sp,sp,32
64c00018:	03e00008 	jr	ra
64c0001c:	00000000 	nop

Disassembly of section .text:

64c00020 <_lib_deinit>:
64c00020:	27bdffe0 	addiu	sp,sp,-32
64c00024:	afb10014 	sw	s1,20(sp)
64c00028:	3c1164c0 	lui	s1,0x64c0
64c0002c:	afb00010 	sw	s0,16(sp)
64c00030:	afbf0018 	sw	ra,24(sp)
64c00034:	26304020 	addiu	s0,s1,16416
64c00038:	8e040010 	lw	a0,16(s0)
64c0003c:	14800013 	bnez	a0,64c0008c <_lib_deinit+0x6c>
64c00040:	00000000 	nop
64c00044:	8e04000c 	lw	a0,12(s0)
64c00048:	14800015 	bnez	a0,64c000a0 <_lib_deinit+0x80>
64c0004c:	00000000 	nop
64c00050:	8e040008 	lw	a0,8(s0)
64c00054:	14800017 	bnez	a0,64c000b4 <_lib_deinit+0x94>
64c00058:	00000000 	nop
64c0005c:	8e040004 	lw	a0,4(s0)
64c00060:	14800019 	bnez	a0,64c000c8 <_lib_deinit+0xa8>
64c00064:	00000000 	nop
64c00068:	8e244020 	lw	a0,16416(s1)
64c0006c:	1480001b 	bnez	a0,64c000dc <_lib_deinit+0xbc>
64c00070:	00000000 	nop
64c00074:	8fbf0018 	lw	ra,24(sp)
64c00078:	8fb10014 	lw	s1,20(sp)
64c0007c:	8fb00010 	lw	s0,16(sp)
64c00080:	24020001 	li	v0,1
64c00084:	03e00008 	jr	ra
64c00088:	27bd0020 	addiu	sp,sp,32
64c0008c:	0d300afc 	jal	64c02bf0 <dlclose>
64c00090:	00000000 	nop
64c00094:	8e04000c 	lw	a0,12(s0)
64c00098:	1080ffed 	beqz	a0,64c00050 <_lib_deinit+0x30>
64c0009c:	ae000010 	sw	zero,16(s0)
64c000a0:	0d300afc 	jal	64c02bf0 <dlclose>
64c000a4:	00000000 	nop
64c000a8:	8e040008 	lw	a0,8(s0)
64c000ac:	1080ffeb 	beqz	a0,64c0005c <_lib_deinit+0x3c>
64c000b0:	ae00000c 	sw	zero,12(s0)
64c000b4:	0d300afc 	jal	64c02bf0 <dlclose>
64c000b8:	00000000 	nop
64c000bc:	8e040004 	lw	a0,4(s0)
64c000c0:	1080ffe9 	beqz	a0,64c00068 <_lib_deinit+0x48>
64c000c4:	ae000008 	sw	zero,8(s0)
64c000c8:	0d300afc 	jal	64c02bf0 <dlclose>
64c000cc:	00000000 	nop
64c000d0:	8e244020 	lw	a0,16416(s1)
64c000d4:	1080ffe7 	beqz	a0,64c00074 <_lib_deinit+0x54>
64c000d8:	ae000004 	sw	zero,4(s0)
64c000dc:	0d300afc 	jal	64c02bf0 <dlclose>
64c000e0:	00000000 	nop
64c000e4:	ae204020 	sw	zero,16416(s1)
64c000e8:	8fbf0018 	lw	ra,24(sp)
64c000ec:	8fb10014 	lw	s1,20(sp)
64c000f0:	8fb00010 	lw	s0,16(sp)
64c000f4:	24020001 	li	v0,1
64c000f8:	03e00008 	jr	ra
64c000fc:	27bd0020 	addiu	sp,sp,32

64c00100 <main>:
64c00100:	27bdfbd0 	addiu	sp,sp,-1072
64c00104:	afb1041c 	sw	s1,1052(sp)
64c00108:	00808821 	move	s1,a0
64c0010c:	3c0464c0 	lui	a0,0x64c0
64c00110:	afb20420 	sw	s2,1056(sp)
64c00114:	24842f0c 	addiu	a0,a0,12044
64c00118:	00a09021 	move	s2,a1
64c0011c:	24050001 	li	a1,1
64c00120:	afb00418 	sw	s0,1048(sp)
64c00124:	afbf0428 	sw	ra,1064(sp)
64c00128:	afb30424 	sw	s3,1060(sp)
64c0012c:	0d300af9 	jal	64c02be4 <dlopen>
64c00130:	3c1064c0 	lui	s0,0x64c0
64c00134:	10400086 	beqz	v0,64c00350 <main+0x250>
64c00138:	ae024020 	sw	v0,16416(s0)
64c0013c:	3c0264c0 	lui	v0,0x64c0
64c00140:	24442f14 	addiu	a0,v0,12052
64c00144:	0d300af9 	jal	64c02be4 <dlopen>
64c00148:	24050001 	li	a1,1
64c0014c:	26104020 	addiu	s0,s0,16416
64c00150:	10400055 	beqz	v0,64c002a8 <main+0x1a8>
64c00154:	ae020004 	sw	v0,4(s0)
64c00158:	3c0564c0 	lui	a1,0x64c0
64c0015c:	24a42f2c 	addiu	a0,a1,12076
64c00160:	0d300af9 	jal	64c02be4 <dlopen>
64c00164:	24050001 	li	a1,1
64c00168:	10400091 	beqz	v0,64c003b0 <main+0x2b0>
64c0016c:	ae020008 	sw	v0,8(s0)
64c00170:	3c0b64c0 	lui	t3,0x64c0
64c00174:	25642f38 	addiu	a0,t3,12088
64c00178:	0d300af9 	jal	64c02be4 <dlopen>
64c0017c:	24050001 	li	a1,1
64c00180:	10400097 	beqz	v0,64c003e0 <main+0x2e0>
64c00184:	ae02000c 	sw	v0,12(s0)
64c00188:	3c0e64c0 	lui	t6,0x64c0
64c0018c:	25c42f54 	addiu	a0,t6,12116
64c00190:	0d300af9 	jal	64c02be4 <dlopen>
64c00194:	24050001 	li	a1,1
64c00198:	10400079 	beqz	v0,64c00380 <main+0x280>
64c0019c:	ae020010 	sw	v0,16(s0)
64c001a0:	02202021 	move	a0,s1
64c001a4:	02402821 	move	a1,s2
64c001a8:	0d3005fe 	jal	64c017f8 <applib_init>
64c001ac:	00003021 	move	a2,zero
64c001b0:	10400033 	beqz	v0,64c00280 <main+0x180>
64c001b4:	3c0964c0 	lui	t1,0x64c0
64c001b8:	25332c10 	addiu	s3,t1,11280
64c001bc:	0d3005ec 	jal	64c017b0 <sys_pm_set_clk_domain>
64c001c0:	02602021 	move	a0,s3
64c001c4:	0d3005e6 	jal	64c01798 <sys_forbid_screensaver>
64c001c8:	24040001 	li	a0,1
64c001cc:	0d3005e9 	jal	64c017a4 <sys_forbid_auto_standby>
64c001d0:	24040001 	li	a0,1
64c001d4:	0d3005f2 	jal	64c017c8 <sys_get_common_theme_res_dir>
64c001d8:	02009021 	move	s2,s0
64c001dc:	3c0664c0 	lui	a2,0x64c0
64c001e0:	24d12f78 	addiu	s1,a2,12152
64c001e4:	3c0564c0 	lui	a1,0x64c0
64c001e8:	24a72f84 	addiu	a3,a1,12164
64c001ec:	00403021 	move	a2,v0
64c001f0:	27a40018 	addiu	a0,sp,24
64c001f4:	0d300772 	jal	64c01dc8 <sprintf>
64c001f8:	02202821 	move	a1,s1
64c001fc:	0d3005e3 	jal	64c0178c <open_style_file>
64c00200:	27a40018 	addiu	a0,sp,24
64c00204:	10400082 	beqz	v0,64c00410 <main+0x310>
64c00208:	ae020018 	sw	v0,24(s0)
64c0020c:	0d30063d 	jal	64c018f4 <sys_get_app_theme_res_dir>
64c00210:	00000000 	nop
64c00214:	3c0c64c0 	lui	t4,0x64c0
64c00218:	02202821 	move	a1,s1
64c0021c:	00403021 	move	a2,v0
64c00220:	25872f90 	addiu	a3,t4,12176
64c00224:	0d300772 	jal	64c01dc8 <sprintf>
64c00228:	27a40018 	addiu	a0,sp,24
64c0022c:	0d3005e3 	jal	64c0178c <open_style_file>
64c00230:	27a40018 	addiu	a0,sp,24
64c00234:	10400090 	beqz	v0,64c00478 <main+0x378>
64c00238:	ae020014 	sw	v0,20(s0)
64c0023c:	3c1964c0 	lui	t9,0x64c0
64c00240:	0d3001e2 	jal	64c00788 <calibration_scene>
64c00244:	2724403c 	addiu	a0,t9,16444
64c00248:	8e440018 	lw	a0,24(s2)
64c0024c:	14800086 	bnez	a0,64c00468 <main+0x368>
64c00250:	00000000 	nop
64c00254:	8e440014 	lw	a0,20(s2)
64c00258:	1480007f 	bnez	a0,64c00458 <main+0x358>
64c0025c:	00000000 	nop
64c00260:	0d3005e6 	jal	64c01798 <sys_forbid_screensaver>
64c00264:	00002021 	move	a0,zero
64c00268:	0d3005e9 	jal	64c017a4 <sys_forbid_auto_standby>
64c0026c:	00002021 	move	a0,zero
64c00270:	0d3005ef 	jal	64c017bc <sys_pm_clear_clk_domain>
64c00274:	02602021 	move	a0,s3
64c00278:	0d300601 	jal	64c01804 <applib_quit>
64c0027c:	00000000 	nop
64c00280:	0d300008 	jal	64c00020 <_lib_deinit>
64c00284:	00000000 	nop
64c00288:	8fbf0428 	lw	ra,1064(sp)
64c0028c:	8fb30424 	lw	s3,1060(sp)
64c00290:	8fb20420 	lw	s2,1056(sp)
64c00294:	8fb1041c 	lw	s1,1052(sp)
64c00298:	8fb00418 	lw	s0,1048(sp)
64c0029c:	00001021 	move	v0,zero
64c002a0:	03e00008 	jr	ra
64c002a4:	27bd0430 	addiu	sp,sp,1072
64c002a8:	0d300746 	jal	64c01d18 <__errno>
64c002ac:	00000000 	nop
64c002b0:	0d30073d 	jal	64c01cf4 <getpid>
64c002b4:	00408821 	move	s1,v0
64c002b8:	3c0664c0 	lui	a2,0x64c0
64c002bc:	3c0864c0 	lui	t0,0x64c0
64c002c0:	8e250000 	lw	a1,0(s1)
64c002c4:	24c42f9c 	addiu	a0,a2,12188
64c002c8:	25072fd8 	addiu	a3,t0,12248
64c002cc:	00403021 	move	a2,v0
64c002d0:	24030039 	li	v1,57
64c002d4:	3c0864c0 	lui	t0,0x64c0
64c002d8:	25022c20 	addiu	v0,t0,11296
64c002dc:	afa30010 	sw	v1,16(sp)
64c002e0:	0d300af6 	jal	64c02bd8 <printf>
64c002e4:	afa20014 	sw	v0,20(sp)
64c002e8:	0d300008 	jal	64c00020 <_lib_deinit>
64c002ec:	00000000 	nop
64c002f0:	0d300746 	jal	64c01d18 <__errno>
64c002f4:	00000000 	nop
64c002f8:	0d30073d 	jal	64c01cf4 <getpid>
64c002fc:	00408821 	move	s1,v0
64c00300:	8e250000 	lw	a1,0(s1)
64c00304:	3c1f64c0 	lui	ra,0x64c0
64c00308:	3c0464c0 	lui	a0,0x64c0
64c0030c:	3c0764c0 	lui	a3,0x64c0
64c00310:	240300ad 	li	v1,173
64c00314:	27f92c18 	addiu	t9,ra,11288
64c00318:	24842fec 	addiu	a0,a0,12268
64c0031c:	00403021 	move	a2,v0
64c00320:	24e72fd8 	addiu	a3,a3,12248
64c00324:	afa30010 	sw	v1,16(sp)
64c00328:	0d300af6 	jal	64c02bd8 <printf>
64c0032c:	afb90014 	sw	t9,20(sp)
64c00330:	00001021 	move	v0,zero
64c00334:	8fbf0428 	lw	ra,1064(sp)
64c00338:	8fb30424 	lw	s3,1060(sp)
64c0033c:	8fb20420 	lw	s2,1056(sp)
64c00340:	8fb1041c 	lw	s1,1052(sp)
64c00344:	8fb00418 	lw	s0,1048(sp)
64c00348:	03e00008 	jr	ra
64c0034c:	27bd0430 	addiu	sp,sp,1072
64c00350:	0d300746 	jal	64c01d18 <__errno>
64c00354:	00000000 	nop
64c00358:	0d30073d 	jal	64c01cf4 <getpid>
64c0035c:	00408021 	move	s0,v0
64c00360:	3c0364c0 	lui	v1,0x64c0
64c00364:	3c0764c0 	lui	a3,0x64c0
64c00368:	8e050000 	lw	a1,0(s0)
64c0036c:	24643028 	addiu	a0,v1,12328
64c00370:	00403021 	move	a2,v0
64c00374:	24e72fd8 	addiu	a3,a3,12248
64c00378:	1000ffd6 	b	64c002d4 <main+0x1d4>
64c0037c:	24030032 	li	v1,50
64c00380:	0d300746 	jal	64c01d18 <__errno>
64c00384:	00000000 	nop
64c00388:	0d30073d 	jal	64c01cf4 <getpid>
64c0038c:	00408021 	move	s0,v0
64c00390:	3c1864c0 	lui	t8,0x64c0
64c00394:	3c0f64c0 	lui	t7,0x64c0
64c00398:	8e050000 	lw	a1,0(s0)
64c0039c:	27043060 	addiu	a0,t8,12384
64c003a0:	00403021 	move	a2,v0
64c003a4:	25e72fd8 	addiu	a3,t7,12248
64c003a8:	1000ffca 	b	64c002d4 <main+0x1d4>
64c003ac:	2403004e 	li	v1,78
64c003b0:	0d300746 	jal	64c01d18 <__errno>
64c003b4:	00000000 	nop
64c003b8:	0d30073d 	jal	64c01cf4 <getpid>
64c003bc:	00409021 	move	s2,v0
64c003c0:	3c0a64c0 	lui	t2,0x64c0
64c003c4:	3c0964c0 	lui	t1,0x64c0
64c003c8:	8e450000 	lw	a1,0(s2)
64c003cc:	2544309c 	addiu	a0,t2,12444
64c003d0:	00403021 	move	a2,v0
64c003d4:	25272fd8 	addiu	a3,t1,12248
64c003d8:	1000ffbe 	b	64c002d4 <main+0x1d4>
64c003dc:	24030040 	li	v1,64
64c003e0:	0d300746 	jal	64c01d18 <__errno>
64c003e4:	00000000 	nop
64c003e8:	0d30073d 	jal	64c01cf4 <getpid>
64c003ec:	00409821 	move	s3,v0
64c003f0:	3c0d64c0 	lui	t5,0x64c0
64c003f4:	3c0c64c0 	lui	t4,0x64c0
64c003f8:	8e650000 	lw	a1,0(s3)
64c003fc:	25a430d8 	addiu	a0,t5,12504
64c00400:	00403021 	move	a2,v0
64c00404:	25872fd8 	addiu	a3,t4,12248
64c00408:	1000ffb2 	b	64c002d4 <main+0x1d4>
64c0040c:	24030047 	li	v1,71
64c00410:	0d300746 	jal	64c01d18 <__errno>
64c00414:	00000000 	nop
64c00418:	0d30073d 	jal	64c01cf4 <getpid>
64c0041c:	00408021 	move	s0,v0
64c00420:	3c0b64c0 	lui	t3,0x64c0
64c00424:	3c0a64c0 	lui	t2,0x64c0
64c00428:	8e050000 	lw	a1,0(s0)
64c0042c:	25643114 	addiu	a0,t3,12564
64c00430:	00403021 	move	a2,v0
64c00434:	25472fd8 	addiu	a3,t2,12248
64c00438:	24030081 	li	v1,129
64c0043c:	3c1864c0 	lui	t8,0x64c0
64c00440:	270f2c2c 	addiu	t7,t8,11308
64c00444:	afa30010 	sw	v1,16(sp)
64c00448:	0d300af6 	jal	64c02bd8 <printf>
64c0044c:	afaf0014 	sw	t7,20(sp)
64c00450:	1000ff7b 	b	64c00240 <main+0x140>
64c00454:	3c1964c0 	lui	t9,0x64c0
64c00458:	0d3005d3 	jal	64c0174c <close_style_file>
64c0045c:	00000000 	nop
64c00460:	1000ff7f 	b	64c00260 <main+0x160>
64c00464:	ae400014 	sw	zero,20(s2)
64c00468:	0d3005d3 	jal	64c0174c <close_style_file>
64c0046c:	00000000 	nop
64c00470:	1000ff78 	b	64c00254 <main+0x154>
64c00474:	ae400018 	sw	zero,24(s2)
64c00478:	0d300746 	jal	64c01d18 <__errno>
64c0047c:	00000000 	nop
64c00480:	0d30073d 	jal	64c01cf4 <getpid>
64c00484:	00408821 	move	s1,v0
64c00488:	3c0e64c0 	lui	t6,0x64c0
64c0048c:	3c0d64c0 	lui	t5,0x64c0
64c00490:	8e250000 	lw	a1,0(s1)
64c00494:	25c43114 	addiu	a0,t6,12564
64c00498:	00403021 	move	a2,v0
64c0049c:	25a72fd8 	addiu	a3,t5,12248
64c004a0:	1000ffe6 	b	64c0043c <main+0x33c>
64c004a4:	2403008a 	li	v1,138

64c004a8 <_scene_deinit>:
64c004a8:	27bdffd8 	addiu	sp,sp,-40
64c004ac:	afb00018 	sw	s0,24(sp)
64c004b0:	00808021 	move	s0,a0
64c004b4:	afbf0020 	sw	ra,32(sp)
64c004b8:	0d300524 	jal	64c01490 <calibration_close>
64c004bc:	afb1001c 	sw	s1,28(sp)
64c004c0:	8e040044 	lw	a0,68(s0)
64c004c4:	0d300634 	jal	64c018d0 <sty_delete_bitmap>
64c004c8:	24110001 	li	s1,1
64c004cc:	8e040028 	lw	a0,40(s0)
64c004d0:	0d300adc 	jal	64c02b70 <gui_wm_delete_window>
64c004d4:	ae000044 	sw	zero,68(s0)
64c004d8:	8e040020 	lw	a0,32(s0)
64c004dc:	0d3005db 	jal	64c0176c <free_scene>
64c004e0:	ae000028 	sw	zero,40(s0)
64c004e4:	0d30061c 	jal	64c01870 <sty_close_common_pic_res>
64c004e8:	ae000020 	sw	zero,32(s0)
64c004ec:	14400018 	bnez	v0,64c00550 <_scene_deinit+0xa8>
64c004f0:	00000000 	nop
64c004f4:	0d300746 	jal	64c01d18 <__errno>
64c004f8:	00000000 	nop
64c004fc:	0d30073d 	jal	64c01cf4 <getpid>
64c00500:	00408821 	move	s1,v0
64c00504:	3c0464c0 	lui	a0,0x64c0
64c00508:	3c0764c0 	lui	a3,0x64c0
64c0050c:	8e250000 	lw	a1,0(s1)
64c00510:	24843154 	addiu	a0,a0,12628
64c00514:	00403021 	move	a2,v0
64c00518:	24e731a0 	addiu	a3,a3,12704
64c0051c:	24030078 	li	v1,120
64c00520:	3c0964c0 	lui	t1,0x64c0
64c00524:	25282c34 	addiu	t0,t1,11316
64c00528:	afa30010 	sw	v1,16(sp)
64c0052c:	afa80014 	sw	t0,20(sp)
64c00530:	0d300af6 	jal	64c02bd8 <printf>
64c00534:	00008821 	move	s1,zero
64c00538:	02201021 	move	v0,s1
64c0053c:	8fbf0020 	lw	ra,32(sp)
64c00540:	8fb1001c 	lw	s1,28(sp)
64c00544:	8fb00018 	lw	s0,24(sp)
64c00548:	03e00008 	jr	ra
64c0054c:	27bd0028 	addiu	sp,sp,40
64c00550:	0d300622 	jal	64c01888 <sty_close_app_pic_res>
64c00554:	00000000 	nop
64c00558:	1440fff8 	bnez	v0,64c0053c <_scene_deinit+0x94>
64c0055c:	02201021 	move	v0,s1
64c00560:	0d300746 	jal	64c01d18 <__errno>
64c00564:	00000000 	nop
64c00568:	0d30073d 	jal	64c01cf4 <getpid>
64c0056c:	00408021 	move	s0,v0
64c00570:	00403021 	move	a2,v0
64c00574:	3c0364c0 	lui	v1,0x64c0
64c00578:	3c0264c0 	lui	v0,0x64c0
64c0057c:	8e050000 	lw	a1,0(s0)
64c00580:	246431b4 	addiu	a0,v1,12724
64c00584:	244731a0 	addiu	a3,v0,12704
64c00588:	1000ffe5 	b	64c00520 <_scene_deinit+0x78>
64c0058c:	2403007e 	li	v1,126

64c00590 <_scene_paint>:
64c00590:	27bdffe8 	addiu	sp,sp,-24
64c00594:	afb00010 	sw	s0,16(sp)
64c00598:	afbf0014 	sw	ra,20(sp)
64c0059c:	8c830034 	lw	v1,52(a0)
64c005a0:	1460000c 	bnez	v1,64c005d4 <_scene_paint+0x44>
64c005a4:	00808021 	move	s0,a0
64c005a8:	8e0a0000 	lw	t2,0(s0)
64c005ac:	8e04002c 	lw	a0,44(s0)
64c005b0:	000a4880 	sll	t1,t2,0x2
64c005b4:	01304021 	addu	t0,t1,s0
64c005b8:	0d30062b 	jal	64c018ac <sty_draw_picture_res>
64c005bc:	8d050038 	lw	a1,56(t0)
64c005c0:	8fbf0014 	lw	ra,20(sp)
64c005c4:	8fb00010 	lw	s0,16(sp)
64c005c8:	24020001 	li	v0,1
64c005cc:	03e00008 	jr	ra
64c005d0:	27bd0018 	addiu	sp,sp,24
64c005d4:	8064000c 	lb	a0,12(v1)
64c005d8:	8065000a 	lb	a1,10(v1)
64c005dc:	90620009 	lbu	v0,9(v1)
64c005e0:	9063000b 	lbu	v1,11(v1)
64c005e4:	00053200 	sll	a2,a1,0x8
64c005e8:	00043a00 	sll	a3,a0,0x8
64c005ec:	8e050044 	lw	a1,68(s0)
64c005f0:	8e04002c 	lw	a0,44(s0)
64c005f4:	00c23025 	or	a2,a2,v0
64c005f8:	0d30062e 	jal	64c018b8 <sty_draw_bitmap>
64c005fc:	00e33825 	or	a3,a3,v1
64c00600:	8e0a0000 	lw	t2,0(s0)
64c00604:	8e04002c 	lw	a0,44(s0)
64c00608:	000a4880 	sll	t1,t2,0x2
64c0060c:	01304021 	addu	t0,t1,s0
64c00610:	0d30062b 	jal	64c018ac <sty_draw_picture_res>
64c00614:	8d050038 	lw	a1,56(t0)
64c00618:	8fbf0014 	lw	ra,20(sp)
64c0061c:	8fb00010 	lw	s0,16(sp)
64c00620:	24020001 	li	v0,1
64c00624:	03e00008 	jr	ra
64c00628:	27bd0018 	addiu	sp,sp,24

64c0062c <_scene_proc_sys>:
64c0062c:	27bdfbd8 	addiu	sp,sp,-1064
64c00630:	afbf0424 	sw	ra,1060(sp)
64c00634:	afb00420 	sw	s0,1056(sp)
64c00638:	8c840000 	lw	a0,0(a0)
64c0063c:	240207db 	li	v0,2011
64c00640:	10820018 	beq	a0,v0,64c006a4 <_scene_proc_sys+0x78>
64c00644:	2c8307dc 	sltiu	v1,a0,2012
64c00648:	1460000b 	bnez	v1,64c00678 <_scene_proc_sys+0x4c>
64c0064c:	240503e9 	li	a1,1001
64c00650:	240707dd 	li	a3,2013
64c00654:	1087001c 	beq	a0,a3,64c006c8 <_scene_proc_sys+0x9c>
64c00658:	240807de 	li	t0,2014
64c0065c:	10880031 	beq	a0,t0,64c00724 <_scene_proc_sys+0xf8>
64c00660:	00000000 	nop
64c00664:	8fbf0424 	lw	ra,1060(sp)
64c00668:	8fb00420 	lw	s0,1056(sp)
64c0066c:	24020001 	li	v0,1
64c00670:	03e00008 	jr	ra
64c00674:	27bd0428 	addiu	sp,sp,1064
64c00678:	10850003 	beq	a0,a1,64c00688 <_scene_proc_sys+0x5c>
64c0067c:	24060400 	li	a2,1024
64c00680:	1486fff9 	bne	a0,a2,64c00668 <_scene_proc_sys+0x3c>
64c00684:	8fbf0424 	lw	ra,1060(sp)
64c00688:	0d300613 	jal	64c0184c <exit_msg_loop>
64c0068c:	00000000 	nop
64c00690:	8fbf0424 	lw	ra,1060(sp)
64c00694:	8fb00420 	lw	s0,1056(sp)
64c00698:	24020001 	li	v0,1
64c0069c:	03e00008 	jr	ra
64c006a0:	27bd0428 	addiu	sp,sp,1064
64c006a4:	27a40018 	addiu	a0,sp,24
64c006a8:	24090001 	li	t1,1
64c006ac:	0d300607 	jal	64c0181c <reply_sync_msg>
64c006b0:	afa90018 	sw	t1,24(sp)
64c006b4:	8fbf0424 	lw	ra,1060(sp)
64c006b8:	8fb00420 	lw	s0,1056(sp)
64c006bc:	24020001 	li	v0,1
64c006c0:	03e00008 	jr	ra
64c006c4:	27bd0428 	addiu	sp,sp,1064
64c006c8:	0d300746 	jal	64c01d18 <__errno>
64c006cc:	00000000 	nop
64c006d0:	0d30073d 	jal	64c01cf4 <getpid>
64c006d4:	00408021 	move	s0,v0
64c006d8:	8e050000 	lw	a1,0(s0)
64c006dc:	3c0364c0 	lui	v1,0x64c0
64c006e0:	3c1f64c0 	lui	ra,0x64c0
64c006e4:	3c0664c0 	lui	a2,0x64c0
64c006e8:	27f92c48 	addiu	t9,ra,11336
64c006ec:	24c431fc 	addiu	a0,a2,12796
64c006f0:	246731a0 	addiu	a3,v1,12704
64c006f4:	00403021 	move	a2,v0
64c006f8:	240201de 	li	v0,478
64c006fc:	afb90014 	sw	t9,20(sp)
64c00700:	0d300af6 	jal	64c02bd8 <printf>
64c00704:	afa20010 	sw	v0,16(sp)
64c00708:	3c1864c0 	lui	t8,0x64c0
64c0070c:	0d300164 	jal	64c00590 <_scene_paint>
64c00710:	2704403c 	addiu	a0,t8,16444
64c00714:	0d300ad0 	jal	64c02b40 <gui_screen_update>
64c00718:	00000000 	nop
64c0071c:	1000ffd2 	b	64c00668 <_scene_proc_sys+0x3c>
64c00720:	8fbf0424 	lw	ra,1060(sp)
64c00724:	0d300746 	jal	64c01d18 <__errno>
64c00728:	00000000 	nop
64c0072c:	0d30073d 	jal	64c01cf4 <getpid>
64c00730:	00408021 	move	s0,v0
64c00734:	8e050000 	lw	a1,0(s0)
64c00738:	3c0f64c0 	lui	t7,0x64c0
64c0073c:	3c0e64c0 	lui	t6,0x64c0
64c00740:	3c0c64c0 	lui	t4,0x64c0
64c00744:	25e43238 	addiu	a0,t7,12856
64c00748:	240d01d5 	li	t5,469
64c0074c:	258b2c48 	addiu	t3,t4,11336
64c00750:	00403021 	move	a2,v0
64c00754:	25c731a0 	addiu	a3,t6,12704
64c00758:	afad0010 	sw	t5,16(sp)
64c0075c:	0d300af6 	jal	64c02bd8 <printf>
64c00760:	afab0014 	sw	t3,20(sp)
64c00764:	27a40018 	addiu	a0,sp,24
64c00768:	240a0001 	li	t2,1
64c0076c:	0d300607 	jal	64c0181c <reply_sync_msg>
64c00770:	afaa0018 	sw	t2,24(sp)
64c00774:	3c0464c0 	lui	a0,0x64c0
64c00778:	0d300164 	jal	64c00590 <_scene_paint>
64c0077c:	2484403c 	addiu	a0,a0,16444
64c00780:	1000ffb9 	b	64c00668 <_scene_proc_sys+0x3c>
64c00784:	8fbf0424 	lw	ra,1060(sp)

64c00788 <calibration_scene>:
64c00788:	27bdf7b0 	addiu	sp,sp,-2128
64c0078c:	00002821 	move	a1,zero
64c00790:	24060048 	li	a2,72
64c00794:	afbf0848 	sw	ra,2120(sp)
64c00798:	afb30844 	sw	s3,2116(sp)
64c0079c:	afb20840 	sw	s2,2112(sp)
64c007a0:	00809821 	move	s3,a0
64c007a4:	afb1083c 	sw	s1,2108(sp)
64c007a8:	0d300a88 	jal	64c02a20 <memset>
64c007ac:	afb00838 	sw	s0,2104(sp)
64c007b0:	2406ffff 	li	a2,-1
64c007b4:	0d300637 	jal	64c018dc <sty_get_view_rotation>
64c007b8:	ae660028 	sw	a2,40(s3)
64c007bc:	384500b4 	xori	a1,v0,0xb4
64c007c0:	2ca30001 	sltiu	v1,a1,1
64c007c4:	2c440001 	sltiu	a0,v0,1
64c007c8:	00409021 	move	s2,v0
64c007cc:	00831025 	or	v0,a0,v1
64c007d0:	10400065 	beqz	v0,64c00968 <calibration_scene+0x1e0>
64c007d4:	3c0c64c0 	lui	t4,0x64c0
64c007d8:	3c0964c0 	lui	t1,0x64c0
64c007dc:	25304020 	addiu	s0,t1,16416
64c007e0:	8e040018 	lw	a0,24(s0)
64c007e4:	3c085b65 	lui	t0,0x5b65
64c007e8:	0d3005d7 	jal	64c0175c <load_scene>
64c007ec:	350592b2 	ori	a1,t0,0x92b2
64c007f0:	8e040014 	lw	a0,20(s0)
64c007f4:	3c0735a5 	lui	a3,0x35a5
64c007f8:	34e5caf7 	ori	a1,a3,0xcaf7
64c007fc:	0d3005d7 	jal	64c0175c <load_scene>
64c00800:	00408821 	move	s1,v0
64c00804:	10400064 	beqz	v0,64c00998 <calibration_scene+0x210>
64c00808:	00408021 	move	s0,v0
64c0080c:	0d300628 	jal	64c018a0 <sty_set_common_scene>
64c00810:	02202021 	move	a0,s1
64c00814:	02002021 	move	a0,s0
64c00818:	0d300625 	jal	64c01894 <sty_set_app_scene>
64c0081c:	ae710024 	sw	s1,36(s3)
64c00820:	ae700020 	sw	s0,32(s3)
64c00824:	82060007 	lb	a2,7(s0)
64c00828:	82040005 	lb	a0,5(s0)
64c0082c:	92030004 	lbu	v1,4(s0)
64c00830:	92020006 	lbu	v0,6(s0)
64c00834:	0004fa00 	sll	ra,a0,0x8
64c00838:	00062a00 	sll	a1,a2,0x8
64c0083c:	03e32025 	or	a0,ra,v1
64c00840:	0d3005f8 	jal	64c017e0 <sty_set_screen_size>
64c00844:	00a22825 	or	a1,a1,v0
64c00848:	0d30063a 	jal	64c018e8 <sty_set_screen_rotation>
64c0084c:	02402021 	move	a0,s2
64c00850:	0d3005f2 	jal	64c017c8 <sys_get_common_theme_res_dir>
64c00854:	00000000 	nop
64c00858:	3c1964c0 	lui	t9,0x64c0
64c0085c:	27303278 	addiu	s0,t9,12920
64c00860:	27b10428 	addiu	s1,sp,1064
64c00864:	3c1864c0 	lui	t8,0x64c0
64c00868:	02202021 	move	a0,s1
64c0086c:	00403021 	move	a2,v0
64c00870:	27072f84 	addiu	a3,t8,12164
64c00874:	0d300772 	jal	64c01dc8 <sprintf>
64c00878:	02002821 	move	a1,s0
64c0087c:	0d300619 	jal	64c01864 <sty_open_common_pic_res>
64c00880:	02202021 	move	a0,s1
64c00884:	10400055 	beqz	v0,64c009dc <calibration_scene+0x254>
64c00888:	00000000 	nop
64c0088c:	0d30063d 	jal	64c018f4 <sys_get_app_theme_res_dir>
64c00890:	00000000 	nop
64c00894:	3c0964c0 	lui	t1,0x64c0
64c00898:	02202021 	move	a0,s1
64c0089c:	02002821 	move	a1,s0
64c008a0:	00403021 	move	a2,v0
64c008a4:	0d300772 	jal	64c01dc8 <sprintf>
64c008a8:	25272f90 	addiu	a3,t1,12176
64c008ac:	0d30061f 	jal	64c0187c <sty_open_app_pic_res>
64c008b0:	02202021 	move	a0,s1
64c008b4:	14400055 	bnez	v0,64c00a0c <calibration_scene+0x284>
64c008b8:	3c1f64c0 	lui	ra,0x64c0
64c008bc:	0d300746 	jal	64c01d18 <__errno>
64c008c0:	00000000 	nop
64c008c4:	0d30073d 	jal	64c01cf4 <getpid>
64c008c8:	00409021 	move	s2,v0
64c008cc:	3c0b64c0 	lui	t3,0x64c0
64c008d0:	3c0a64c0 	lui	t2,0x64c0
64c008d4:	8e450000 	lw	a1,0(s2)
64c008d8:	25643284 	addiu	a0,t3,12932
64c008dc:	00403021 	move	a2,v0
64c008e0:	254731a0 	addiu	a3,t2,12704
64c008e4:	24030069 	li	v1,105
64c008e8:	3c0d64c0 	lui	t5,0x64c0
64c008ec:	25ac2c78 	addiu	t4,t5,11384
64c008f0:	afa30010 	sw	v1,16(sp)
64c008f4:	afac0014 	sw	t4,20(sp)
64c008f8:	0d300af6 	jal	64c02bd8 <printf>
64c008fc:	afb10018 	sw	s1,24(sp)
64c00900:	0d30012a 	jal	64c004a8 <_scene_deinit>
64c00904:	02602021 	move	a0,s3
64c00908:	0d300746 	jal	64c01d18 <__errno>
64c0090c:	3c1264c0 	lui	s2,0x64c0
64c00910:	0d30073d 	jal	64c01cf4 <getpid>
64c00914:	00408821 	move	s1,v0
64c00918:	8e250000 	lw	a1,0(s1)
64c0091c:	3c0b64c0 	lui	t3,0x64c0
64c00920:	3c0664c0 	lui	a2,0x64c0
64c00924:	24c432b8 	addiu	a0,a2,12984
64c00928:	240a0207 	li	t2,519
64c0092c:	25692c58 	addiu	t1,t3,11352
64c00930:	00403021 	move	a2,v0
64c00934:	264731a0 	addiu	a3,s2,12704
64c00938:	afaa0010 	sw	t2,16(sp)
64c0093c:	0d300af6 	jal	64c02bd8 <printf>
64c00940:	afa90014 	sw	t1,20(sp)
64c00944:	0d30012a 	jal	64c004a8 <_scene_deinit>
64c00948:	02602021 	move	a0,s3
64c0094c:	8fbf0848 	lw	ra,2120(sp)
64c00950:	8fb30844 	lw	s3,2116(sp)
64c00954:	8fb20840 	lw	s2,2112(sp)
64c00958:	8fb1083c 	lw	s1,2108(sp)
64c0095c:	8fb00838 	lw	s0,2104(sp)
64c00960:	03e00008 	jr	ra
64c00964:	27bd0850 	addiu	sp,sp,2128
64c00968:	25904020 	addiu	s0,t4,16416
64c0096c:	8e040018 	lw	a0,24(s0)
64c00970:	3c0b220f 	lui	t3,0x220f
64c00974:	0d3005d7 	jal	64c0175c <load_scene>
64c00978:	3565bd5a 	ori	a1,t3,0xbd5a
64c0097c:	8e040014 	lw	a0,20(s0)
64c00980:	3c0a116b 	lui	t2,0x116b
64c00984:	3545ebe1 	ori	a1,t2,0xebe1
64c00988:	0d3005d7 	jal	64c0175c <load_scene>
64c0098c:	00408821 	move	s1,v0
64c00990:	1440ff9e 	bnez	v0,64c0080c <calibration_scene+0x84>
64c00994:	00408021 	move	s0,v0
64c00998:	0d300746 	jal	64c01d18 <__errno>
64c0099c:	3c1164c0 	lui	s1,0x64c0
64c009a0:	0d30073d 	jal	64c01cf4 <getpid>
64c009a4:	00409021 	move	s2,v0
64c009a8:	8e450000 	lw	a1,0(s2)
64c009ac:	3c0f64c0 	lui	t7,0x64c0
64c009b0:	3c0d64c0 	lui	t5,0x64c0
64c009b4:	00403021 	move	a2,v0
64c009b8:	240e004b 	li	t6,75
64c009bc:	25a22c78 	addiu	v0,t5,11384
64c009c0:	262432f0 	addiu	a0,s1,13040
64c009c4:	25e731a0 	addiu	a3,t7,12704
64c009c8:	afae0010 	sw	t6,16(sp)
64c009cc:	0d300af6 	jal	64c02bd8 <printf>
64c009d0:	afa20014 	sw	v0,20(sp)
64c009d4:	1000ffca 	b	64c00900 <calibration_scene+0x178>
64c009d8:	00000000 	nop
64c009dc:	0d300746 	jal	64c01d18 <__errno>
64c009e0:	00000000 	nop
64c009e4:	0d30073d 	jal	64c01cf4 <getpid>
64c009e8:	00408021 	move	s0,v0
64c009ec:	3c0864c0 	lui	t0,0x64c0
64c009f0:	3c0764c0 	lui	a3,0x64c0
64c009f4:	8e050000 	lw	a1,0(s0)
64c009f8:	25043284 	addiu	a0,t0,12932
64c009fc:	00403021 	move	a2,v0
64c00a00:	24e731a0 	addiu	a3,a3,12704
64c00a04:	1000ffb8 	b	64c008e8 <calibration_scene+0x160>
64c00a08:	2403005f 	li	v1,95
64c00a0c:	27f92c8c 	addiu	t9,ra,11404
64c00a10:	8ff12c8c 	lw	s1,11404(ra)
64c00a14:	8f2e0008 	lw	t6,8(t9)
64c00a18:	8f2f0004 	lw	t7,4(t9)
64c00a1c:	3c18d344 	lui	t8,0xd344
64c00a20:	8e640024 	lw	a0,36(s3)
64c00a24:	370592b2 	ori	a1,t8,0x92b2
64c00a28:	afb10828 	sw	s1,2088(sp)
64c00a2c:	afaf082c 	sw	t7,2092(sp)
64c00a30:	0d3005df 	jal	64c0177c <get_scene_child>
64c00a34:	afae0830 	sw	t6,2096(sp)
64c00a38:	ae620034 	sw	v0,52(s3)
64c00a3c:	27b20020 	addiu	s2,sp,32
64c00a40:	02608021 	move	s0,s3
64c00a44:	24110002 	li	s1,2
64c00a48:	8e450808 	lw	a1,2056(s2)
64c00a4c:	8e640020 	lw	a0,32(s3)
64c00a50:	0d3005df 	jal	64c0177c <get_scene_child>
64c00a54:	2631ffff 	addiu	s1,s1,-1
64c00a58:	ae020038 	sw	v0,56(s0)
64c00a5c:	26520004 	addiu	s2,s2,4
64c00a60:	0621fff9 	bgez	s1,64c00a48 <calibration_scene+0x2c0>
64c00a64:	26100004 	addiu	s0,s0,4
64c00a68:	8e640028 	lw	a0,40(s3)
64c00a6c:	2403ffff 	li	v1,-1
64c00a70:	1083000b 	beq	a0,v1,64c00aa0 <calibration_scene+0x318>
64c00a74:	00000000 	nop
64c00a78:	8e690020 	lw	t1,32(s3)
64c00a7c:	81260007 	lb	a2,7(t1)
64c00a80:	81300005 	lb	s0,5(t1)
64c00a84:	91280004 	lbu	t0,4(t1)
64c00a88:	91270006 	lbu	a3,6(t1)
64c00a8c:	00102a00 	sll	a1,s0,0x8
64c00a90:	00061200 	sll	v0,a2,0x8
64c00a94:	00a82825 	or	a1,a1,t0
64c00a98:	0d300adf 	jal	64c02b7c <gui_wm_set_size>
64c00a9c:	00473025 	or	a2,v0,a3
64c00aa0:	0d300634 	jal	64c018d0 <sty_delete_bitmap>
64c00aa4:	8e640044 	lw	a0,68(s3)
64c00aa8:	3c0464c0 	lui	a0,0x64c0
64c00aac:	0d3005fb 	jal	64c017ec <get_user_bg_pic>
64c00ab0:	24843328 	addiu	a0,a0,13096
64c00ab4:	8e630034 	lw	v1,52(s3)
64c00ab8:	10600003 	beqz	v1,64c00ac8 <calibration_scene+0x340>
64c00abc:	ae620044 	sw	v0,68(s3)
64c00ac0:	5040006a 	beqzl	v0,64c00c6c <calibration_scene+0x4e4>
64c00ac4:	90720013 	lbu	s2,19(v1)
64c00ac8:	ae600000 	sw	zero,0(s3)
64c00acc:	02604021 	move	t0,s3
64c00ad0:	02603821 	move	a3,s3
64c00ad4:	24090002 	li	t1,2
64c00ad8:	8d050038 	lw	a1,56(t0)
64c00adc:	2529ffff 	addiu	t1,t1,-1
64c00ae0:	80a2000e 	lb	v0,14(a1)
64c00ae4:	90a3000d 	lbu	v1,13(a1)
64c00ae8:	0002fa00 	sll	ra,v0,0x8
64c00aec:	03e3c825 	or	t9,ra,v1
64c00af0:	27310001 	addiu	s1,t9,1
64c00af4:	80af000a 	lb	t7,10(a1)
64c00af8:	90ae0009 	lbu	t6,9(a1)
64c00afc:	0011c7c2 	srl	t8,s1,0x1f
64c00b00:	02386021 	addu	t4,s1,t8
64c00b04:	000f6a00 	sll	t5,t7,0x8
64c00b08:	01ae5825 	or	t3,t5,t6
64c00b0c:	000c9043 	sra	s2,t4,0x1
64c00b10:	01725021 	addu	t2,t3,s2
64c00b14:	acea0004 	sw	t2,4(a3)
64c00b18:	80a40010 	lb	a0,16(a1)
64c00b1c:	90b0000f 	lbu	s0,15(a1)
64c00b20:	00043200 	sll	a2,a0,0x8
64c00b24:	00d01025 	or	v0,a2,s0
64c00b28:	245f0001 	addiu	ra,v0,1
64c00b2c:	80b9000c 	lb	t9,12(a1)
64c00b30:	90b8000b 	lbu	t8,11(a1)
64c00b34:	001f1fc2 	srl	v1,ra,0x1f
64c00b38:	03e37821 	addu	t7,ra,v1
64c00b3c:	00198a00 	sll	s1,t9,0x8
64c00b40:	02386825 	or	t5,s1,t8
64c00b44:	000f7043 	sra	t6,t7,0x1
64c00b48:	01ae6021 	addu	t4,t5,t6
64c00b4c:	acec0008 	sw	t4,8(a3)
64c00b50:	25080004 	addiu	t0,t0,4
64c00b54:	0521ffe0 	bgez	t1,64c00ad8 <calibration_scene+0x350>
64c00b58:	24e70008 	addiu	a3,a3,8
64c00b5c:	8e790020 	lw	t9,32(s3)
64c00b60:	3c0964c0 	lui	t1,0x64c0
64c00b64:	832e0007 	lb	t6,7(t9)
64c00b68:	83380001 	lb	t8,1(t9)
64c00b6c:	83310003 	lb	s1,3(t9)
64c00b70:	832f0005 	lb	t7,5(t9)
64c00b74:	932d0000 	lbu	t5,0(t9)
64c00b78:	932c0002 	lbu	t4,2(t9)
64c00b7c:	93320004 	lbu	s2,4(t9)
64c00b80:	932a0006 	lbu	t2,6(t9)
64c00b84:	00182200 	sll	a0,t8,0x8
64c00b88:	000f3200 	sll	a2,t7,0x8
64c00b8c:	000e5a00 	sll	t3,t6,0x8
64c00b90:	00112a00 	sll	a1,s1,0x8
64c00b94:	008d2025 	or	a0,a0,t5
64c00b98:	016a3825 	or	a3,t3,t2
64c00b9c:	25280ef4 	addiu	t0,t1,3828
64c00ba0:	00ac2825 	or	a1,a1,t4
64c00ba4:	00d23025 	or	a2,a2,s2
64c00ba8:	24100002 	li	s0,2
64c00bac:	afb00010 	sw	s0,16(sp)
64c00bb0:	afa80014 	sw	t0,20(sp)
64c00bb4:	0d300ad6 	jal	64c02b58 <gui_wm_create_window>
64c00bb8:	afa00018 	sw	zero,24(sp)
64c00bbc:	2407ffff 	li	a3,-1
64c00bc0:	00402021 	move	a0,v0
64c00bc4:	1047002f 	beq	v0,a3,64c00c84 <calibration_scene+0x4fc>
64c00bc8:	ae620028 	sw	v0,40(s3)
64c00bcc:	0d300ad9 	jal	64c02b64 <gui_wm_set_focus>
64c00bd0:	24100001 	li	s0,1
64c00bd4:	0d300ae2 	jal	64c02b88 <gui_dc_get>
64c00bd8:	8e640028 	lw	a0,40(s3)
64c00bdc:	ae62002c 	sw	v0,44(s3)
64c00be0:	0d300164 	jal	64c00590 <_scene_paint>
64c00be4:	02602021 	move	a0,s3
64c00be8:	2404ffff 	li	a0,-1
64c00bec:	0d300616 	jal	64c01858 <clear_key_msg_queue>
64c00bf0:	2405ffff 	li	a1,-1
64c00bf4:	2404ffff 	li	a0,-1
64c00bf8:	0d300616 	jal	64c01858 <clear_key_msg_queue>
64c00bfc:	00002821 	move	a1,zero
64c00c00:	2404ffff 	li	a0,-1
64c00c04:	0d300616 	jal	64c01858 <clear_key_msg_queue>
64c00c08:	24050001 	li	a1,1
64c00c0c:	0d300481 	jal	64c01204 <calibration_open>
64c00c10:	00000000 	nop
64c00c14:	3c0864c0 	lui	t0,0x64c0
64c00c18:	0d30060d 	jal	64c01834 <register_sys_dispatcher>
64c00c1c:	2504062c 	addiu	a0,t0,1580
64c00c20:	10000003 	b	64c00c30 <calibration_scene+0x4a8>
64c00c24:	00000000 	nop
64c00c28:	0d30060a 	jal	64c01828 <dispatch_msg>
64c00c2c:	00000000 	nop
64c00c30:	0d300604 	jal	64c01810 <get_msg>
64c00c34:	27a40020 	addiu	a0,sp,32
64c00c38:	1050fffb 	beq	v0,s0,64c00c28 <calibration_scene+0x4a0>
64c00c3c:	27a40020 	addiu	a0,sp,32
64c00c40:	0d300610 	jal	64c01840 <unregister_sys_dispatcher>
64c00c44:	00000000 	nop
64c00c48:	0d30012a 	jal	64c004a8 <_scene_deinit>
64c00c4c:	02602021 	move	a0,s3
64c00c50:	8fbf0848 	lw	ra,2120(sp)
64c00c54:	8fb30844 	lw	s3,2116(sp)
64c00c58:	8fb20840 	lw	s2,2112(sp)
64c00c5c:	8fb1083c 	lw	s1,2108(sp)
64c00c60:	8fb00838 	lw	s0,2104(sp)
64c00c64:	03e00008 	jr	ra
64c00c68:	27bd0850 	addiu	sp,sp,2128
64c00c6c:	906b0012 	lbu	t3,18(v1)
64c00c70:	00125200 	sll	t2,s2,0x8
64c00c74:	0d300631 	jal	64c018c4 <sty_create_bitmap>
64c00c78:	014b2025 	or	a0,t2,t3
64c00c7c:	1000ff92 	b	64c00ac8 <calibration_scene+0x340>
64c00c80:	ae620044 	sw	v0,68(s3)
64c00c84:	0d300746 	jal	64c01d18 <__errno>
64c00c88:	00000000 	nop
64c00c8c:	0d30073d 	jal	64c01cf4 <getpid>
64c00c90:	00408021 	move	s0,v0
64c00c94:	00403021 	move	a2,v0
64c00c98:	8e050000 	lw	a1,0(s0)
64c00c9c:	3c0764c0 	lui	a3,0x64c0
64c00ca0:	3c0264c0 	lui	v0,0x64c0
64c00ca4:	3c1f64c0 	lui	ra,0x64c0
64c00ca8:	24e43338 	addiu	a0,a3,13112
64c00cac:	24030104 	li	v1,260
64c00cb0:	244731a0 	addiu	a3,v0,12704
64c00cb4:	27e22c6c 	addiu	v0,ra,11372
64c00cb8:	afa30010 	sw	v1,16(sp)
64c00cbc:	0d300af6 	jal	64c02bd8 <printf>
64c00cc0:	afa20014 	sw	v0,20(sp)
64c00cc4:	1000ff0e 	b	64c00900 <calibration_scene+0x178>
64c00cc8:	00000000 	nop

64c00ccc <_calibration_check>:
64c00ccc:	8c830000 	lw	v1,0(a0)
64c00cd0:	24890004 	addiu	t1,a0,4
64c00cd4:	14600013 	bnez	v1,64c00d24 <_calibration_check+0x58>
64c00cd8:	00005021 	move	t2,zero
64c00cdc:	8c820004 	lw	v0,4(a0)
64c00ce0:	00a21023 	subu	v0,a1,v0
64c00ce4:	04420001 	bltzl	v0,64c00cec <_calibration_check+0x20>
64c00ce8:	00021023 	negu	v0,v0
64c00cec:	2843001a 	slti	v1,v0,26
64c00cf0:	50600023 	beqzl	v1,64c00d80 <_calibration_check+0xb4>
64c00cf4:	8d2a0010 	lw	t2,16(t1)
64c00cf8:	8d270004 	lw	a3,4(t1)
64c00cfc:	00c71023 	subu	v0,a2,a3
64c00d00:	04420001 	bltzl	v0,64c00d08 <_calibration_check+0x3c>
64c00d04:	00021023 	negu	v0,v0
64c00d08:	2848001a 	slti	t0,v0,26
64c00d0c:	5100001c 	beqzl	t0,64c00d80 <_calibration_check+0xb4>
64c00d10:	8d2a0010 	lw	t2,16(t1)
64c00d14:	240a0001 	li	t2,1
64c00d18:	ac80001c 	sw	zero,28(a0)
64c00d1c:	03e00008 	jr	ra
64c00d20:	01401021 	move	v0,t2
64c00d24:	24080001 	li	t0,1
64c00d28:	10680033 	beq	v1,t0,64c00df8 <_calibration_check+0x12c>
64c00d2c:	240d0002 	li	t5,2
64c00d30:	146dfffa 	bne	v1,t5,64c00d1c <_calibration_check+0x50>
64c00d34:	00000000 	nop
64c00d38:	8c87001c 	lw	a3,28(a0)
64c00d3c:	50e00008 	beqzl	a3,64c00d60 <_calibration_check+0x94>
64c00d40:	8d220010 	lw	v0,16(t1)
64c00d44:	50e80006 	beql	a3,t0,64c00d60 <_calibration_check+0x94>
64c00d48:	8c820004 	lw	v0,4(a0)
64c00d4c:	10e30067 	beq	a3,v1,64c00eec <_calibration_check+0x220>
64c00d50:	240e0003 	li	t6,3
64c00d54:	14eefff1 	bne	a3,t6,64c00d1c <_calibration_check+0x50>
64c00d58:	00000000 	nop
64c00d5c:	8d220010 	lw	v0,16(t1)
64c00d60:	00a21023 	subu	v0,a1,v0
64c00d64:	04420001 	bltzl	v0,64c00d6c <_calibration_check+0xa0>
64c00d68:	00021023 	negu	v0,v0
64c00d6c:	284f001a 	slti	t7,v0,26
64c00d70:	11e0ffea 	beqz	t7,64c00d1c <_calibration_check+0x50>
64c00d74:	00000000 	nop
64c00d78:	1000004d 	b	64c00eb0 <_calibration_check+0x1e4>
64c00d7c:	8d220014 	lw	v0,20(t1)
64c00d80:	00aa1823 	subu	v1,a1,t2
64c00d84:	04600053 	bltz	v1,64c00ed4 <_calibration_check+0x208>
64c00d88:	2862001a 	slti	v0,v1,26
64c00d8c:	54400011 	bnezl	v0,64c00dd4 <_calibration_check+0x108>
64c00d90:	8d2c0004 	lw	t4,4(t1)
64c00d94:	04600052 	bltz	v1,64c00ee0 <_calibration_check+0x214>
64c00d98:	2862001a 	slti	v0,v1,26
64c00d9c:	50400028 	beqzl	v0,64c00e40 <_calibration_check+0x174>
64c00da0:	8d390000 	lw	t9,0(t1)
64c00da4:	8d2f000c 	lw	t7,12(t1)
64c00da8:	00cf1023 	subu	v0,a2,t7
64c00dac:	04420001 	bltzl	v0,64c00db4 <_calibration_check+0xe8>
64c00db0:	00021023 	negu	v0,v0
64c00db4:	2858001a 	slti	t8,v0,26
64c00db8:	53000021 	beqzl	t8,64c00e40 <_calibration_check+0x174>
64c00dbc:	8d390000 	lw	t9,0(t1)
64c00dc0:	24020002 	li	v0,2
64c00dc4:	240a0001 	li	t2,1
64c00dc8:	ac82001c 	sw	v0,28(a0)
64c00dcc:	03e00008 	jr	ra
64c00dd0:	01401021 	move	v0,t2
64c00dd4:	00cc1023 	subu	v0,a2,t4
64c00dd8:	04420001 	bltzl	v0,64c00de0 <_calibration_check+0x114>
64c00ddc:	00021023 	negu	v0,v0
64c00de0:	284d001a 	slti	t5,v0,26
64c00de4:	11a0ffeb 	beqz	t5,64c00d94 <_calibration_check+0xc8>
64c00de8:	24020001 	li	v0,1
64c00dec:	240a0001 	li	t2,1
64c00df0:	1000fff6 	b	64c00dcc <_calibration_check+0x100>
64c00df4:	ac82001c 	sw	v0,28(a0)
64c00df8:	8c84001c 	lw	a0,28(a0)
64c00dfc:	50800025 	beqzl	a0,64c00e94 <_calibration_check+0x1c8>
64c00e00:	8d240008 	lw	a0,8(t1)
64c00e04:	10830022 	beq	a0,v1,64c00e90 <_calibration_check+0x1c4>
64c00e08:	24070002 	li	a3,2
64c00e0c:	10870003 	beq	a0,a3,64c00e1c <_calibration_check+0x150>
64c00e10:	24080003 	li	t0,3
64c00e14:	1488ffc1 	bne	a0,t0,64c00d1c <_calibration_check+0x50>
64c00e18:	00000000 	nop
64c00e1c:	8d2b0008 	lw	t3,8(t1)
64c00e20:	00ab1023 	subu	v0,a1,t3
64c00e24:	04420001 	bltzl	v0,64c00e2c <_calibration_check+0x160>
64c00e28:	00021023 	negu	v0,v0
64c00e2c:	284c001a 	slti	t4,v0,26
64c00e30:	1180ffba 	beqz	t4,64c00d1c <_calibration_check+0x50>
64c00e34:	00000000 	nop
64c00e38:	1000001d 	b	64c00eb0 <_calibration_check+0x1e4>
64c00e3c:	8d220004 	lw	v0,4(t1)
64c00e40:	00b91023 	subu	v0,a1,t9
64c00e44:	04420001 	bltzl	v0,64c00e4c <_calibration_check+0x180>
64c00e48:	00021023 	negu	v0,v0
64c00e4c:	2845001a 	slti	a1,v0,26
64c00e50:	10a0000c 	beqz	a1,64c00e84 <_calibration_check+0x1b8>
64c00e54:	2402ffff 	li	v0,-1
64c00e58:	8d22000c 	lw	v0,12(t1)
64c00e5c:	00c21023 	subu	v0,a2,v0
64c00e60:	04420001 	bltzl	v0,64c00e68 <_calibration_check+0x19c>
64c00e64:	00021023 	negu	v0,v0
64c00e68:	2846001a 	slti	a2,v0,26
64c00e6c:	50c00005 	beqzl	a2,64c00e84 <_calibration_check+0x1b8>
64c00e70:	2402ffff 	li	v0,-1
64c00e74:	24020003 	li	v0,3
64c00e78:	240a0001 	li	t2,1
64c00e7c:	1000ffd3 	b	64c00dcc <_calibration_check+0x100>
64c00e80:	ac82001c 	sw	v0,28(a0)
64c00e84:	00005021 	move	t2,zero
64c00e88:	1000ffd0 	b	64c00dcc <_calibration_check+0x100>
64c00e8c:	ac82001c 	sw	v0,28(a0)
64c00e90:	8d240008 	lw	a0,8(t1)
64c00e94:	00a41023 	subu	v0,a1,a0
64c00e98:	04420001 	bltzl	v0,64c00ea0 <_calibration_check+0x1d4>
64c00e9c:	00021023 	negu	v0,v0
64c00ea0:	2843001a 	slti	v1,v0,26
64c00ea4:	1060ff9d 	beqz	v1,64c00d1c <_calibration_check+0x50>
64c00ea8:	00000000 	nop
64c00eac:	8d22000c 	lw	v0,12(t1)
64c00eb0:	00c21023 	subu	v0,a2,v0
64c00eb4:	04420001 	bltzl	v0,64c00ebc <_calibration_check+0x1f0>
64c00eb8:	00021023 	negu	v0,v0
64c00ebc:	2849001a 	slti	t1,v0,26
64c00ec0:	1120ff96 	beqz	t1,64c00d1c <_calibration_check+0x50>
64c00ec4:	00000000 	nop
64c00ec8:	240a0001 	li	t2,1
64c00ecc:	03e00008 	jr	ra
64c00ed0:	01401021 	move	v0,t2
64c00ed4:	00035823 	negu	t3,v1
64c00ed8:	1000ffac 	b	64c00d8c <_calibration_check+0xc0>
64c00edc:	2962001a 	slti	v0,t3,26
64c00ee0:	00037023 	negu	t6,v1
64c00ee4:	1000ffad 	b	64c00d9c <_calibration_check+0xd0>
64c00ee8:	29c2001a 	slti	v0,t6,26
64c00eec:	1000ff9c 	b	64c00d60 <_calibration_check+0x94>
64c00ef0:	8c820004 	lw	v0,4(a0)

64c00ef4 <_scene_callback>:
64c00ef4:	27bdffa8 	addiu	sp,sp,-88
64c00ef8:	afb40040 	sw	s4,64(sp)
64c00efc:	afb20038 	sw	s2,56(sp)
64c00f00:	afb10034 	sw	s1,52(sp)
64c00f04:	afb00030 	sw	s0,48(sp)
64c00f08:	afbf0050 	sw	ra,80(sp)
64c00f0c:	afb7004c 	sw	s7,76(sp)
64c00f10:	afb60048 	sw	s6,72(sp)
64c00f14:	afb50044 	sw	s5,68(sp)
64c00f18:	afb3003c 	sw	s3,60(sp)
64c00f1c:	8c830000 	lw	v1,0(a0)
64c00f20:	3c1164c0 	lui	s1,0x64c0
64c00f24:	2402000c 	li	v0,12
64c00f28:	00809021 	move	s2,a0
64c00f2c:	2634403c 	addiu	s4,s1,16444
64c00f30:	10620020 	beq	v1,v0,64c00fb4 <_scene_callback+0xc0>
64c00f34:	00008021 	move	s0,zero
64c00f38:	2405000d 	li	a1,13
64c00f3c:	50650012 	beql	v1,a1,64c00f88 <_scene_callback+0x94>
64c00f40:	8c890008 	lw	t1,8(a0)
64c00f44:	0d300ad3 	jal	64c02b4c <gui_wm_default_callback>
64c00f48:	24140001 	li	s4,1
64c00f4c:	12140004 	beq	s0,s4,64c00f60 <_scene_callback+0x6c>
64c00f50:	8fbf0050 	lw	ra,80(sp)
64c00f54:	0d3005f5 	jal	64c017d4 <canvas_get_focus>
64c00f58:	02402021 	move	a0,s2
64c00f5c:	8fbf0050 	lw	ra,80(sp)
64c00f60:	8fb7004c 	lw	s7,76(sp)
64c00f64:	8fb60048 	lw	s6,72(sp)
64c00f68:	8fb50044 	lw	s5,68(sp)
64c00f6c:	8fb40040 	lw	s4,64(sp)
64c00f70:	8fb3003c 	lw	s3,60(sp)
64c00f74:	8fb20038 	lw	s2,56(sp)
64c00f78:	8fb10034 	lw	s1,52(sp)
64c00f7c:	8fb00030 	lw	s0,48(sp)
64c00f80:	03e00008 	jr	ra
64c00f84:	27bd0058 	addiu	sp,sp,88
64c00f88:	3c060400 	lui	a2,0x400
64c00f8c:	8d280004 	lw	t0,4(t1)
64c00f90:	8d270000 	lw	a3,0(t1)
64c00f94:	34c40800 	ori	a0,a2,0x800
64c00f98:	00e81825 	or	v1,a3,t0
64c00f9c:	1464ffeb 	bne	v1,a0,64c00f4c <_scene_callback+0x58>
64c00fa0:	24140001 	li	s4,1
64c00fa4:	0d300613 	jal	64c0184c <exit_msg_loop>
64c00fa8:	00000000 	nop
64c00fac:	1000ffe7 	b	64c00f4c <_scene_callback+0x58>
64c00fb0:	00000000 	nop
64c00fb4:	8c850008 	lw	a1,8(a0)
64c00fb8:	8caa0008 	lw	t2,8(a1)
64c00fbc:	5540ffe3 	bnezl	t2,64c00f4c <_scene_callback+0x58>
64c00fc0:	24140001 	li	s4,1
64c00fc4:	3c1064c0 	lui	s0,0x64c0
64c00fc8:	8e0c4014 	lw	t4,16404(s0)
64c00fcc:	240bffff 	li	t3,-1
64c00fd0:	8cb50004 	lw	s5,4(a1)
64c00fd4:	8cb30000 	lw	s3,0(a1)
64c00fd8:	26960004 	addiu	s6,s4,4
64c00fdc:	118b003d 	beq	t4,t3,64c010d4 <_scene_callback+0x1e0>
64c00fe0:	0000b821 	move	s7,zero
64c00fe4:	8e23403c 	lw	v1,16444(s1)
64c00fe8:	10600023 	beqz	v1,64c01078 <_scene_callback+0x184>
64c00fec:	24100001 	li	s0,1
64c00ff0:	10700042 	beq	v1,s0,64c010fc <_scene_callback+0x208>
64c00ff4:	24040002 	li	a0,2
64c00ff8:	10640057 	beq	v1,a0,64c01158 <_scene_callback+0x264>
64c00ffc:	02602821 	move	a1,s3
64c01000:	ae20403c 	sw	zero,16444(s1)
64c01004:	02802021 	move	a0,s4
64c01008:	02e08021 	move	s0,s7
64c0100c:	0d300164 	jal	64c00590 <_scene_paint>
64c01010:	24170001 	li	s7,1
64c01014:	5617ffcd 	bnel	s0,s7,64c00f4c <_scene_callback+0x58>
64c01018:	24140001 	li	s4,1
64c0101c:	8e830034 	lw	v1,52(s4)
64c01020:	54600007 	bnezl	v1,64c01040 <_scene_callback+0x14c>
64c01024:	8078000c 	lb	t8,12(v1)
64c01028:	0d300ad0 	jal	64c02b40 <gui_screen_update>
64c0102c:	00000000 	nop
64c01030:	0d300613 	jal	64c0184c <exit_msg_loop>
64c01034:	24140001 	li	s4,1
64c01038:	1000ffc4 	b	64c00f4c <_scene_callback+0x58>
64c0103c:	00000000 	nop
64c01040:	8079000a 	lb	t9,10(v1)
64c01044:	90760009 	lbu	s6,9(v1)
64c01048:	906f000b 	lbu	t7,11(v1)
64c0104c:	0019aa00 	sll	s5,t9,0x8
64c01050:	00187200 	sll	t6,t8,0x8
64c01054:	8e850044 	lw	a1,68(s4)
64c01058:	8e84002c 	lw	a0,44(s4)
64c0105c:	02b63025 	or	a2,s5,s6
64c01060:	0d30062e 	jal	64c018b8 <sty_draw_bitmap>
64c01064:	01cf3825 	or	a3,t6,t7
64c01068:	0d300ad0 	jal	64c02b40 <gui_screen_update>
64c0106c:	00000000 	nop
64c01070:	1000ffef 	b	64c01030 <_scene_callback+0x13c>
64c01074:	00000000 	nop
64c01078:	02602821 	move	a1,s3
64c0107c:	02a03021 	move	a2,s5
64c01080:	0d300333 	jal	64c00ccc <_calibration_check>
64c01084:	02802021 	move	a0,s4
64c01088:	24130001 	li	s3,1
64c0108c:	1453ffdd 	bne	v0,s3,64c01004 <_scene_callback+0x110>
64c01090:	00408021 	move	s0,v0
64c01094:	0d300534 	jal	64c014d0 <calibration_read_adc>
64c01098:	27a40018 	addiu	a0,sp,24
64c0109c:	1440ffda 	bnez	v0,64c01008 <_scene_callback+0x114>
64c010a0:	02802021 	move	a0,s4
64c010a4:	8ed80004 	lw	t8,4(s6)
64c010a8:	8e990004 	lw	t9,4(s4)
64c010ac:	8fb60028 	lw	s6,40(sp)
64c010b0:	8fb5002c 	lw	s5,44(sp)
64c010b4:	27a40018 	addiu	a0,sp,24
64c010b8:	afb90018 	sw	t9,24(sp)
64c010bc:	afb8001c 	sw	t8,28(sp)
64c010c0:	afb60020 	sw	s6,32(sp)
64c010c4:	0d3004ac 	jal	64c012b0 <calibration_first_point>
64c010c8:	afb50024 	sw	s5,36(sp)
64c010cc:	1000ffcd 	b	64c01004 <_scene_callback+0x110>
64c010d0:	ae30403c 	sw	s0,16444(s1)
64c010d4:	3c0f64c0 	lui	t7,0x64c0
64c010d8:	25e43360 	addiu	a0,t7,13152
64c010dc:	26054014 	addiu	a1,s0,16404
64c010e0:	0d300ae9 	jal	64c02ba4 <get_config>
64c010e4:	24060004 	li	a2,4
64c010e8:	8e0d4014 	lw	t5,16404(s0)
64c010ec:	284e0000 	slti	t6,v0,0
64c010f0:	000e680b 	movn	t5,zero,t6
64c010f4:	1000ffbb 	b	64c00fe4 <_scene_callback+0xf0>
64c010f8:	ae0d4014 	sw	t5,16404(s0)
64c010fc:	02602821 	move	a1,s3
64c01100:	02a03021 	move	a2,s5
64c01104:	0d300333 	jal	64c00ccc <_calibration_check>
64c01108:	02802021 	move	a0,s4
64c0110c:	1450ffbe 	bne	v0,s0,64c01008 <_scene_callback+0x114>
64c01110:	02802021 	move	a0,s4
64c01114:	0d300534 	jal	64c014d0 <calibration_read_adc>
64c01118:	27a40018 	addiu	a0,sp,24
64c0111c:	1440ffba 	bnez	v0,64c01008 <_scene_callback+0x114>
64c01120:	02802021 	move	a0,s4
64c01124:	8ec5000c 	lw	a1,12(s6)
64c01128:	8ec30008 	lw	v1,8(s6)
64c0112c:	8fa20028 	lw	v0,40(sp)
64c01130:	8fbf002c 	lw	ra,44(sp)
64c01134:	27a40018 	addiu	a0,sp,24
64c01138:	afa30018 	sw	v1,24(sp)
64c0113c:	afa5001c 	sw	a1,28(sp)
64c01140:	afa20020 	sw	v0,32(sp)
64c01144:	afbf0024 	sw	ra,36(sp)
64c01148:	0d3004d4 	jal	64c01350 <calibration_second_point>
64c0114c:	24100002 	li	s0,2
64c01150:	1000ffac 	b	64c01004 <_scene_callback+0x110>
64c01154:	ae30403c 	sw	s0,16444(s1)
64c01158:	02a03021 	move	a2,s5
64c0115c:	0d300333 	jal	64c00ccc <_calibration_check>
64c01160:	02802021 	move	a0,s4
64c01164:	1450ffa8 	bne	v0,s0,64c01008 <_scene_callback+0x114>
64c01168:	02802021 	move	a0,s4
64c0116c:	0d300534 	jal	64c014d0 <calibration_read_adc>
64c01170:	27a40018 	addiu	a0,sp,24
64c01174:	1440ffa4 	bnez	v0,64c01008 <_scene_callback+0x114>
64c01178:	02802021 	move	a0,s4
64c0117c:	8ec70014 	lw	a3,20(s6)
64c01180:	8ec80010 	lw	t0,16(s6)
64c01184:	8fa60028 	lw	a2,40(sp)
64c01188:	8fb1002c 	lw	s1,44(sp)
64c0118c:	27a40018 	addiu	a0,sp,24
64c01190:	afa80018 	sw	t0,24(sp)
64c01194:	afa7001c 	sw	a3,28(sp)
64c01198:	afa60020 	sw	a2,32(sp)
64c0119c:	0d3004fc 	jal	64c013f0 <calibration_third_point>
64c011a0:	afb10024 	sw	s1,36(sp)
64c011a4:	0d30055f 	jal	64c0157c <calibration_start>
64c011a8:	00000000 	nop
64c011ac:	04400003 	bltz	v0,64c011bc <_scene_callback+0x2c8>
64c011b0:	00000000 	nop
64c011b4:	1000ff93 	b	64c01004 <_scene_callback+0x110>
64c011b8:	24170001 	li	s7,1
64c011bc:	0d300746 	jal	64c01d18 <__errno>
64c011c0:	00000000 	nop
64c011c4:	0d30073d 	jal	64c01cf4 <getpid>
64c011c8:	00409821 	move	s3,v0
64c011cc:	8e650000 	lw	a1,0(s3)
64c011d0:	3c0d64c0 	lui	t5,0x64c0
64c011d4:	3c0c64c0 	lui	t4,0x64c0
64c011d8:	3c0a64c0 	lui	t2,0x64c0
64c011dc:	240b02ee 	li	t3,750
64c011e0:	25492c98 	addiu	t1,t2,11416
64c011e4:	25a43374 	addiu	a0,t5,13172
64c011e8:	00403021 	move	a2,v0
64c011ec:	258731a0 	addiu	a3,t4,12704
64c011f0:	afab0010 	sw	t3,16(sp)
64c011f4:	0d300af6 	jal	64c02bd8 <printf>
64c011f8:	afa90014 	sw	t1,20(sp)
64c011fc:	1000ff82 	b	64c01008 <_scene_callback+0x114>
64c01200:	02802021 	move	a0,s4

64c01204 <calibration_open>:
64c01204:	27bdffd8 	addiu	sp,sp,-40
64c01208:	afb1001c 	sw	s1,28(sp)
64c0120c:	3c1164c0 	lui	s1,0x64c0
64c01210:	8e224018 	lw	v0,16408(s1)
64c01214:	3c0464c0 	lui	a0,0x64c0
64c01218:	afbf0020 	sw	ra,32(sp)
64c0121c:	afb00018 	sw	s0,24(sp)
64c01220:	248433b0 	addiu	a0,a0,13232
64c01224:	24050002 	li	a1,2
64c01228:	00003021 	move	a2,zero
64c0122c:	18400007 	blez	v0,64c0124c <calibration_open+0x48>
64c01230:	00001821 	move	v1,zero
64c01234:	8fbf0020 	lw	ra,32(sp)
64c01238:	8fb1001c 	lw	s1,28(sp)
64c0123c:	8fb00018 	lw	s0,24(sp)
64c01240:	00601021 	move	v0,v1
64c01244:	03e00008 	jr	ra
64c01248:	27bd0028 	addiu	sp,sp,40
64c0124c:	0d300770 	jal	64c01dc0 <open>
64c01250:	00000000 	nop
64c01254:	ae224018 	sw	v0,16408(s1)
64c01258:	0441fff6 	bgez	v0,64c01234 <calibration_open+0x30>
64c0125c:	00001821 	move	v1,zero
64c01260:	0d300746 	jal	64c01d18 <__errno>
64c01264:	00000000 	nop
64c01268:	0d30073d 	jal	64c01cf4 <getpid>
64c0126c:	00408021 	move	s0,v0
64c01270:	8e050000 	lw	a1,0(s0)
64c01274:	3c0664c0 	lui	a2,0x64c0
64c01278:	3c0964c0 	lui	t1,0x64c0
64c0127c:	3c0764c0 	lui	a3,0x64c0
64c01280:	24c433b8 	addiu	a0,a2,13240
64c01284:	240a0036 	li	t2,54
64c01288:	25282cac 	addiu	t0,t1,11436
64c0128c:	00403021 	move	a2,v0
64c01290:	24e733f4 	addiu	a3,a3,13300
64c01294:	afaa0010 	sw	t2,16(sp)
64c01298:	0d300af6 	jal	64c02bd8 <printf>
64c0129c:	afa80014 	sw	t0,20(sp)
64c012a0:	2403ffff 	li	v1,-1
64c012a4:	ae234018 	sw	v1,16408(s1)
64c012a8:	1000ffe2 	b	64c01234 <calibration_open+0x30>
64c012ac:	2403fc7c 	li	v1,-900

64c012b0 <calibration_first_point>:
64c012b0:	27bdffe0 	addiu	sp,sp,-32
64c012b4:	afbf001c 	sw	ra,28(sp)
64c012b8:	afb00018 	sw	s0,24(sp)
64c012bc:	3c0264c0 	lui	v0,0x64c0
64c012c0:	8c434018 	lw	v1,16408(v0)
64c012c4:	3c0664c0 	lui	a2,0x64c0
64c012c8:	0460000f 	bltz	v1,64c01308 <calibration_first_point+0x58>
64c012cc:	24c54088 	addiu	a1,a2,16520
64c012d0:	8c8d0000 	lw	t5,0(a0)
64c012d4:	00003821 	move	a3,zero
64c012d8:	accd4088 	sw	t5,16520(a2)
64c012dc:	8c8c0004 	lw	t4,4(a0)
64c012e0:	acac0004 	sw	t4,4(a1)
64c012e4:	8c8b0008 	lw	t3,8(a0)
64c012e8:	acab0008 	sw	t3,8(a1)
64c012ec:	8c86000c 	lw	a2,12(a0)
64c012f0:	aca6000c 	sw	a2,12(a1)
64c012f4:	8fbf001c 	lw	ra,28(sp)
64c012f8:	8fb00018 	lw	s0,24(sp)
64c012fc:	00e01021 	move	v0,a3
64c01300:	03e00008 	jr	ra
64c01304:	27bd0020 	addiu	sp,sp,32
64c01308:	0d300746 	jal	64c01d18 <__errno>
64c0130c:	00000000 	nop
64c01310:	0d30073d 	jal	64c01cf4 <getpid>
64c01314:	00408021 	move	s0,v0
64c01318:	8e050000 	lw	a1,0(s0)
64c0131c:	3c0964c0 	lui	t1,0x64c0
64c01320:	3c0464c0 	lui	a0,0x64c0
64c01324:	3c0764c0 	lui	a3,0x64c0
64c01328:	24e733f4 	addiu	a3,a3,13300
64c0132c:	240a00f6 	li	t2,246
64c01330:	25282cc0 	addiu	t0,t1,11456
64c01334:	2484340c 	addiu	a0,a0,13324
64c01338:	00403021 	move	a2,v0
64c0133c:	afaa0010 	sw	t2,16(sp)
64c01340:	0d300af6 	jal	64c02bd8 <printf>
64c01344:	afa80014 	sw	t0,20(sp)
64c01348:	1000ffea 	b	64c012f4 <calibration_first_point+0x44>
64c0134c:	2407fc7a 	li	a3,-902

64c01350 <calibration_second_point>:
64c01350:	3c0364c0 	lui	v1,0x64c0
64c01354:	8c624018 	lw	v0,16408(v1)
64c01358:	27bdffe0 	addiu	sp,sp,-32
64c0135c:	3c0664c0 	lui	a2,0x64c0
64c01360:	afbf001c 	sw	ra,28(sp)
64c01364:	afb00018 	sw	s0,24(sp)
64c01368:	0440000f 	bltz	v0,64c013a8 <calibration_second_point+0x58>
64c0136c:	24c54088 	addiu	a1,a2,16520
64c01370:	8c8e0000 	lw	t6,0(a0)
64c01374:	00003021 	move	a2,zero
64c01378:	acae0010 	sw	t6,16(a1)
64c0137c:	8c8d0004 	lw	t5,4(a0)
64c01380:	acad0014 	sw	t5,20(a1)
64c01384:	8c8c0008 	lw	t4,8(a0)
64c01388:	acac0018 	sw	t4,24(a1)
64c0138c:	8c8b000c 	lw	t3,12(a0)
64c01390:	acab001c 	sw	t3,28(a1)
64c01394:	8fbf001c 	lw	ra,28(sp)
64c01398:	8fb00018 	lw	s0,24(sp)
64c0139c:	00c01021 	move	v0,a2
64c013a0:	03e00008 	jr	ra
64c013a4:	27bd0020 	addiu	sp,sp,32
64c013a8:	0d300746 	jal	64c01d18 <__errno>
64c013ac:	00000000 	nop
64c013b0:	0d30073d 	jal	64c01cf4 <getpid>
64c013b4:	00408021 	move	s0,v0
64c013b8:	8e050000 	lw	a1,0(s0)
64c013bc:	3c0964c0 	lui	t1,0x64c0
64c013c0:	3c0464c0 	lui	a0,0x64c0
64c013c4:	3c0764c0 	lui	a3,0x64c0
64c013c8:	00403021 	move	a2,v0
64c013cc:	240a0115 	li	t2,277
64c013d0:	25282cd8 	addiu	t0,t1,11480
64c013d4:	2484340c 	addiu	a0,a0,13324
64c013d8:	24e733f4 	addiu	a3,a3,13300
64c013dc:	afaa0010 	sw	t2,16(sp)
64c013e0:	0d300af6 	jal	64c02bd8 <printf>
64c013e4:	afa80014 	sw	t0,20(sp)
64c013e8:	1000ffea 	b	64c01394 <calibration_second_point+0x44>
64c013ec:	2406fc7a 	li	a2,-902

64c013f0 <calibration_third_point>:
64c013f0:	3c0364c0 	lui	v1,0x64c0
64c013f4:	8c624018 	lw	v0,16408(v1)
64c013f8:	27bdffe0 	addiu	sp,sp,-32
64c013fc:	3c0664c0 	lui	a2,0x64c0
64c01400:	afbf001c 	sw	ra,28(sp)
64c01404:	afb00018 	sw	s0,24(sp)
64c01408:	0440000f 	bltz	v0,64c01448 <calibration_third_point+0x58>
64c0140c:	24c54088 	addiu	a1,a2,16520
64c01410:	8c8e0000 	lw	t6,0(a0)
64c01414:	00003021 	move	a2,zero
64c01418:	acae0020 	sw	t6,32(a1)
64c0141c:	8c8d0004 	lw	t5,4(a0)
64c01420:	acad0024 	sw	t5,36(a1)
64c01424:	8c8c0008 	lw	t4,8(a0)
64c01428:	acac0028 	sw	t4,40(a1)
64c0142c:	8c8b000c 	lw	t3,12(a0)
64c01430:	acab002c 	sw	t3,44(a1)
64c01434:	8fbf001c 	lw	ra,28(sp)
64c01438:	8fb00018 	lw	s0,24(sp)
64c0143c:	00c01021 	move	v0,a2
64c01440:	03e00008 	jr	ra
64c01444:	27bd0020 	addiu	sp,sp,32
64c01448:	0d300746 	jal	64c01d18 <__errno>
64c0144c:	00000000 	nop
64c01450:	0d30073d 	jal	64c01cf4 <getpid>
64c01454:	00408021 	move	s0,v0
64c01458:	8e050000 	lw	a1,0(s0)
64c0145c:	3c0964c0 	lui	t1,0x64c0
64c01460:	3c0464c0 	lui	a0,0x64c0
64c01464:	3c0764c0 	lui	a3,0x64c0
64c01468:	00403021 	move	a2,v0
64c0146c:	240a0136 	li	t2,310
64c01470:	25282cf4 	addiu	t0,t1,11508
64c01474:	2484340c 	addiu	a0,a0,13324
64c01478:	24e733f4 	addiu	a3,a3,13300
64c0147c:	afaa0010 	sw	t2,16(sp)
64c01480:	0d300af6 	jal	64c02bd8 <printf>
64c01484:	afa80014 	sw	t0,20(sp)
64c01488:	1000ffea 	b	64c01434 <calibration_third_point+0x44>
64c0148c:	2406fc7a 	li	a2,-902

64c01490 <calibration_close>:
64c01490:	27bdffe8 	addiu	sp,sp,-24
64c01494:	afb00010 	sw	s0,16(sp)
64c01498:	3c1064c0 	lui	s0,0x64c0
64c0149c:	8e024018 	lw	v0,16408(s0)
64c014a0:	afbf0014 	sw	ra,20(sp)
64c014a4:	04400005 	bltz	v0,64c014bc <calibration_close+0x2c>
64c014a8:	00402021 	move	a0,v0
64c014ac:	0d30076a 	jal	64c01da8 <close>
64c014b0:	00000000 	nop
64c014b4:	2403ffff 	li	v1,-1
64c014b8:	ae034018 	sw	v1,16408(s0)
64c014bc:	8fbf0014 	lw	ra,20(sp)
64c014c0:	8fb00010 	lw	s0,16(sp)
64c014c4:	00001021 	move	v0,zero
64c014c8:	03e00008 	jr	ra
64c014cc:	27bd0018 	addiu	sp,sp,24

64c014d0 <calibration_read_adc>:
64c014d0:	27bdffd0 	addiu	sp,sp,-48
64c014d4:	afb10024 	sw	s1,36(sp)
64c014d8:	afbf0028 	sw	ra,40(sp)
64c014dc:	afb00020 	sw	s0,32(sp)
64c014e0:	3c0264c0 	lui	v0,0x64c0
64c014e4:	00808821 	move	s1,a0
64c014e8:	3c051017 	lui	a1,0x1017
64c014ec:	8c444018 	lw	a0,16408(v0)
64c014f0:	34a50004 	ori	a1,a1,0x4
64c014f4:	0d30076d 	jal	64c01db4 <ioctl>
64c014f8:	27a60018 	addiu	a2,sp,24
64c014fc:	0440000a 	bltz	v0,64c01528 <calibration_read_adc+0x58>
64c01500:	8fa6001c 	lw	a2,28(sp)
64c01504:	8fab0018 	lw	t3,24(sp)
64c01508:	00001021 	move	v0,zero
64c0150c:	ae2b0010 	sw	t3,16(s1)
64c01510:	ae260014 	sw	a2,20(s1)
64c01514:	8fbf0028 	lw	ra,40(sp)
64c01518:	8fb10024 	lw	s1,36(sp)
64c0151c:	8fb00020 	lw	s0,32(sp)
64c01520:	03e00008 	jr	ra
64c01524:	27bd0030 	addiu	sp,sp,48
64c01528:	0d300746 	jal	64c01d18 <__errno>
64c0152c:	00000000 	nop
64c01530:	0d30073d 	jal	64c01cf4 <getpid>
64c01534:	00408021 	move	s0,v0
64c01538:	8e050000 	lw	a1,0(s0)
64c0153c:	3c0964c0 	lui	t1,0x64c0
64c01540:	3c0464c0 	lui	a0,0x64c0
64c01544:	3c0764c0 	lui	a3,0x64c0
64c01548:	240a00d8 	li	t2,216
64c0154c:	25282d0c 	addiu	t0,t1,11532
64c01550:	2484344c 	addiu	a0,a0,13388
64c01554:	00403021 	move	a2,v0
64c01558:	24e733f4 	addiu	a3,a3,13300
64c0155c:	afaa0010 	sw	t2,16(sp)
64c01560:	0d300af6 	jal	64c02bd8 <printf>
64c01564:	afa80014 	sw	t0,20(sp)
64c01568:	2403ffff 	li	v1,-1
64c0156c:	2402fc7b 	li	v0,-901
64c01570:	ae230014 	sw	v1,20(s1)
64c01574:	1000ffe7 	b	64c01514 <calibration_read_adc+0x44>
64c01578:	ae230010 	sw	v1,16(s1)

64c0157c <calibration_start>:
64c0157c:	27bdff68 	addiu	sp,sp,-152
64c01580:	afb00090 	sw	s0,144(sp)
64c01584:	afbf0094 	sw	ra,148(sp)
64c01588:	3c0364c0 	lui	v1,0x64c0
64c0158c:	3c0464c0 	lui	a0,0x64c0
64c01590:	8c624018 	lw	v0,16408(v1)
64c01594:	24904088 	addiu	s0,a0,16520
64c01598:	3c051017 	lui	a1,0x1017
64c0159c:	34a50003 	ori	a1,a1,0x3
64c015a0:	00402021 	move	a0,v0
64c015a4:	04400023 	bltz	v0,64c01634 <calibration_start+0xb8>
64c015a8:	02003021 	move	a2,s0
64c015ac:	0d30076d 	jal	64c01db4 <ioctl>
64c015b0:	00000000 	nop
64c015b4:	3c0864c0 	lui	t0,0x64c0
64c015b8:	25053490 	addiu	a1,t0,13456
64c015bc:	0440002f 	bltz	v0,64c0167c <calibration_start+0x100>
64c015c0:	27a40018 	addiu	a0,sp,24
64c015c4:	0d3009fc 	jal	64c027f0 <strcpy>
64c015c8:	00000000 	nop
64c015cc:	02002821 	move	a1,s0
64c015d0:	27a40038 	addiu	a0,sp,56
64c015d4:	0d300a08 	jal	64c02820 <memcpy>
64c015d8:	24060050 	li	a2,80
64c015dc:	3c1864c0 	lui	t8,0x64c0
64c015e0:	270434a8 	addiu	a0,t8,13480
64c015e4:	27a50018 	addiu	a1,sp,24
64c015e8:	0d300ae5 	jal	64c02b94 <set_config>
64c015ec:	24060070 	li	a2,112
64c015f0:	3c0f64c0 	lui	t7,0x64c0
64c015f4:	240e0001 	li	t6,1
64c015f8:	25e43360 	addiu	a0,t7,13152
64c015fc:	27a50088 	addiu	a1,sp,136
64c01600:	24060004 	li	a2,4
64c01604:	0d300ae5 	jal	64c02b94 <set_config>
64c01608:	afae0088 	sw	t6,136(sp)
64c0160c:	0d300aec 	jal	64c02bb0 <sync_config>
64c01610:	00000000 	nop
64c01614:	284d0000 	slti	t5,v0,0
64c01618:	2403fc79 	li	v1,-903
64c0161c:	000d180a 	movz	v1,zero,t5
64c01620:	8fbf0094 	lw	ra,148(sp)
64c01624:	8fb00090 	lw	s0,144(sp)
64c01628:	00601021 	move	v0,v1
64c0162c:	03e00008 	jr	ra
64c01630:	27bd0098 	addiu	sp,sp,152
64c01634:	0d300746 	jal	64c01d18 <__errno>
64c01638:	00000000 	nop
64c0163c:	0d30073d 	jal	64c01cf4 <getpid>
64c01640:	00408021 	move	s0,v0
64c01644:	3c0664c0 	lui	a2,0x64c0
64c01648:	3c0764c0 	lui	a3,0x64c0
64c0164c:	8e050000 	lw	a1,0(s0)
64c01650:	24c4340c 	addiu	a0,a2,13324
64c01654:	24e733f4 	addiu	a3,a3,13300
64c01658:	00403021 	move	a2,v0
64c0165c:	2403009e 	li	v1,158
64c01660:	3c0c64c0 	lui	t4,0x64c0
64c01664:	258b2d24 	addiu	t3,t4,11556
64c01668:	afa30010 	sw	v1,16(sp)
64c0166c:	0d300af6 	jal	64c02bd8 <printf>
64c01670:	afab0014 	sw	t3,20(sp)
64c01674:	1000ffea 	b	64c01620 <calibration_start+0xa4>
64c01678:	2403fc79 	li	v1,-903
64c0167c:	0d300746 	jal	64c01d18 <__errno>
64c01680:	00000000 	nop
64c01684:	0d30073d 	jal	64c01cf4 <getpid>
64c01688:	00408021 	move	s0,v0
64c0168c:	3c0a64c0 	lui	t2,0x64c0
64c01690:	3c0964c0 	lui	t1,0x64c0
64c01694:	8e050000 	lw	a1,0(s0)
64c01698:	254434bc 	addiu	a0,t2,13500
64c0169c:	00403021 	move	a2,v0
64c016a0:	252733f4 	addiu	a3,t1,13300
64c016a4:	1000ffee 	b	64c01660 <calibration_start+0xe4>
64c016a8:	240300ad 	li	v1,173

64c016ac <calibration_control>:
64c016ac:	27bdffe8 	addiu	sp,sp,-24
64c016b0:	2c82000a 	sltiu	v0,a0,10
64c016b4:	afbf0010 	sw	ra,16(sp)
64c016b8:	10400008 	beqz	v0,64c016dc <calibration_control+0x30>
64c016bc:	00003021 	move	a2,zero
64c016c0:	3c0964c0 	lui	t1,0x64c0
64c016c4:	00044080 	sll	t0,a0,0x2
64c016c8:	25232d38 	addiu	v1,t1,11576
64c016cc:	01033821 	addu	a3,t0,v1
64c016d0:	8ce40000 	lw	a0,0(a3)
64c016d4:	00800008 	jr	a0
64c016d8:	00000000 	nop
64c016dc:	2406ffff 	li	a2,-1
64c016e0:	8fbf0010 	lw	ra,16(sp)
64c016e4:	00c01021 	move	v0,a2
64c016e8:	03e00008 	jr	ra
64c016ec:	27bd0018 	addiu	sp,sp,24
64c016f0:	0d3004d4 	jal	64c01350 <calibration_second_point>
64c016f4:	00a02021 	move	a0,a1
64c016f8:	00403021 	move	a2,v0
64c016fc:	8fbf0010 	lw	ra,16(sp)
64c01700:	00c01021 	move	v0,a2
64c01704:	03e00008 	jr	ra
64c01708:	27bd0018 	addiu	sp,sp,24
64c0170c:	0d3004fc 	jal	64c013f0 <calibration_third_point>
64c01710:	00a02021 	move	a0,a1
64c01714:	1000fff9 	b	64c016fc <calibration_control+0x50>
64c01718:	00403021 	move	a2,v0
64c0171c:	0d30055f 	jal	64c0157c <calibration_start>
64c01720:	00000000 	nop
64c01724:	1000fff5 	b	64c016fc <calibration_control+0x50>
64c01728:	00403021 	move	a2,v0
64c0172c:	0d300534 	jal	64c014d0 <calibration_read_adc>
64c01730:	00a02021 	move	a0,a1
64c01734:	1000fff1 	b	64c016fc <calibration_control+0x50>
64c01738:	00403021 	move	a2,v0
64c0173c:	0d3004ac 	jal	64c012b0 <calibration_first_point>
64c01740:	00a02021 	move	a0,a1
64c01744:	1000ffed 	b	64c016fc <calibration_control+0x50>
64c01748:	00403021 	move	a2,v0

64c0174c <close_style_file>:
64c0174c:	3c03000d 	lui	v1,0xd
64c01750:	34630001 	ori	v1,v1,0x1
64c01754:	0000000c 	syscall	# syscall 0x000d0001 close_style_file
64c01758:	00000000 	nop

64c0175c <load_scene>:
64c0175c:	3c03000d 	lui	v1,0xd
64c01760:	34630002 	ori	v1,v1,0x2
64c01764:	0000000c 	syscall	# syscall 0x000d0002 load_scene
64c01768:	00000000 	nop

64c0176c <free_scene>:
64c0176c:	3c03000d 	lui	v1,0xd
64c01770:	34630003 	ori	v1,v1,0x3
64c01774:	0000000c 	syscall	# syscall 0x000d0003 free_scene
64c01778:	00000000 	nop

64c0177c <get_scene_child>:
64c0177c:	3c03000d 	lui	v1,0xd
64c01780:	34630004 	ori	v1,v1,0x4
64c01784:	0000000c 	syscall	# syscall 0x000d0004 get_scene_child
64c01788:	00000000 	nop

64c0178c <open_style_file>:
64c0178c:	3c03000d 	lui	v1,0xd
64c01790:	0000000c 	syscall	# syscall 0x000d0000 open_style_file
64c01794:	00000000 	nop

64c01798 <sys_forbid_screensaver>:
64c01798:	3c030012 	lui	v1,0x12
64c0179c:	3463007d 	ori	v1,v1,0x7d
64c017a0:	0000000c 	syscall	# syscall 0x0012007d sys_forbid_screensaver

64c017a4 <sys_forbid_auto_standby>:
64c017a4:	3c030012 	lui	v1,0x12
64c017a8:	34630080 	ori	v1,v1,0x80
64c017ac:	0000000c 	syscall	# syscall 0x00120080 sys_forbid_auto_standby

64c017b0 <sys_pm_set_clk_domain>:
64c017b0:	3c030012 	lui	v1,0x12
64c017b4:	3463008f 	ori	v1,v1,0x8f
64c017b8:	0000000c 	syscall	# syscall 0x0012008f sys_pm_set_clk_domain

64c017bc <sys_pm_clear_clk_domain>:
64c017bc:	3c030012 	lui	v1,0x12
64c017c0:	34630090 	ori	v1,v1,0x90
64c017c4:	0000000c 	syscall	# syscall 0x00120090 sys_pm_clear_clk_domain

64c017c8 <sys_get_common_theme_res_dir>:
64c017c8:	3c030012 	lui	v1,0x12
64c017cc:	34630094 	ori	v1,v1,0x94
64c017d0:	0000000c 	syscall	# syscall 0x00120094 sys_get_common_theme_res_dir

64c017d4 <canvas_get_focus>:
64c017d4:	3c030012 	lui	v1,0x12
64c017d8:	3463009f 	ori	v1,v1,0x9f
64c017dc:	0000000c 	syscall	# syscall 0x0012009f canvas_get_focus

64c017e0 <sty_set_screen_size>:
64c017e0:	3c030012 	lui	v1,0x12
64c017e4:	346300b7 	ori	v1,v1,0xb7
64c017e8:	0000000c 	syscall	# syscall 0x001200b7 sty_set_screen_size

64c017ec <get_user_bg_pic>:
64c017ec:	3c030012 	lui	v1,0x12
64c017f0:	34630023 	ori	v1,v1,0x23
64c017f4:	0000000c 	syscall	# syscall 0x00120023 get_user_bg_pic

64c017f8 <applib_init>:
64c017f8:	3c030012 	lui	v1,0x12
64c017fc:	34630036 	ori	v1,v1,0x36
64c01800:	0000000c 	syscall	# syscall 0x00120036 applib_init

64c01804 <applib_quit>:
64c01804:	3c030012 	lui	v1,0x12
64c01808:	34630037 	ori	v1,v1,0x37
64c0180c:	0000000c 	syscall	# syscall 0x00120037 applib_quit

64c01810 <get_msg>:
64c01810:	3c030012 	lui	v1,0x12
64c01814:	34630038 	ori	v1,v1,0x38
64c01818:	0000000c 	syscall	# syscall 0x00120038 get_msg

64c0181c <reply_sync_msg>:
64c0181c:	3c030012 	lui	v1,0x12
64c01820:	3463003a 	ori	v1,v1,0x3a
64c01824:	0000000c 	syscall	# syscall 0x0012003a reply_sync_msg

64c01828 <dispatch_msg>:
64c01828:	3c030012 	lui	v1,0x12
64c0182c:	3463003d 	ori	v1,v1,0x3d
64c01830:	0000000c 	syscall	# syscall 0x0012003d dispatch_msg

64c01834 <register_sys_dispatcher>:
64c01834:	3c030012 	lui	v1,0x12
64c01838:	3463003e 	ori	v1,v1,0x3e
64c0183c:	0000000c 	syscall	# syscall 0x0012003e register_sys_dispatcher

64c01840 <unregister_sys_dispatcher>:
64c01840:	3c030012 	lui	v1,0x12
64c01844:	3463003f 	ori	v1,v1,0x3f
64c01848:	0000000c 	syscall	# syscall 0x0012003f unregister_sys_dispatcher

64c0184c <exit_msg_loop>:
64c0184c:	3c030012 	lui	v1,0x12
64c01850:	34630040 	ori	v1,v1,0x40
64c01854:	0000000c 	syscall	# syscall 0x00120040 exit_msg_loop

64c01858 <clear_key_msg_queue>:
64c01858:	3c030012 	lui	v1,0x12
64c0185c:	34630042 	ori	v1,v1,0x42
64c01860:	0000000c 	syscall	# syscall 0x00120042 clear_key_msg_queue

64c01864 <sty_open_common_pic_res>:
64c01864:	3c030012 	lui	v1,0x12
64c01868:	34630047 	ori	v1,v1,0x47
64c0186c:	0000000c 	syscall	# syscall 0x00120047 sty_open_common_pic_res

64c01870 <sty_close_common_pic_res>:
64c01870:	3c030012 	lui	v1,0x12
64c01874:	34630049 	ori	v1,v1,0x49
64c01878:	0000000c 	syscall	# syscall 0x00120049 sty_close_common_pic_res

64c0187c <sty_open_app_pic_res>:
64c0187c:	3c030012 	lui	v1,0x12
64c01880:	3463004b 	ori	v1,v1,0x4b
64c01884:	0000000c 	syscall	# syscall 0x0012004b sty_open_app_pic_res

64c01888 <sty_close_app_pic_res>:
64c01888:	3c030012 	lui	v1,0x12
64c0188c:	3463004d 	ori	v1,v1,0x4d
64c01890:	0000000c 	syscall	# syscall 0x0012004d sty_close_app_pic_res

64c01894 <sty_set_app_scene>:
64c01894:	3c030012 	lui	v1,0x12
64c01898:	3463004f 	ori	v1,v1,0x4f
64c0189c:	0000000c 	syscall	# syscall 0x0012004f sty_set_app_scene

64c018a0 <sty_set_common_scene>:
64c018a0:	3c030012 	lui	v1,0x12
64c018a4:	34630051 	ori	v1,v1,0x51
64c018a8:	0000000c 	syscall	# syscall 0x00120051 sty_set_common_scene

64c018ac <sty_draw_picture_res>:
64c018ac:	3c030012 	lui	v1,0x12
64c018b0:	34630062 	ori	v1,v1,0x62
64c018b4:	0000000c 	syscall	# syscall 0x00120062 sty_draw_picture_res

64c018b8 <sty_draw_bitmap>:
64c018b8:	3c030012 	lui	v1,0x12
64c018bc:	34630066 	ori	v1,v1,0x66
64c018c0:	0000000c 	syscall	# syscall 0x00120066 sty_draw_bitmap

64c018c4 <sty_create_bitmap>:
64c018c4:	3c030012 	lui	v1,0x12
64c018c8:	34630068 	ori	v1,v1,0x68
64c018cc:	0000000c 	syscall	# syscall 0x00120068 sty_create_bitmap

64c018d0 <sty_delete_bitmap>:
64c018d0:	3c030012 	lui	v1,0x12
64c018d4:	3463006a 	ori	v1,v1,0x6a
64c018d8:	0000000c 	syscall	# syscall 0x0012006a sty_delete_bitmap

64c018dc <sty_get_view_rotation>:
64c018dc:	3c030012 	lui	v1,0x12
64c018e0:	3463006d 	ori	v1,v1,0x6d
64c018e4:	0000000c 	syscall	# syscall 0x0012006d sty_get_view_rotation

64c018e8 <sty_set_screen_rotation>:
64c018e8:	3c030012 	lui	v1,0x12
64c018ec:	3463006e 	ori	v1,v1,0x6e
64c018f0:	0000000c 	syscall	# syscall 0x0012006e sty_set_screen_rotation

64c018f4 <sys_get_app_theme_res_dir>:
64c018f4:	3c030012 	lui	v1,0x12
64c018f8:	34630072 	ori	v1,v1,0x72
64c018fc:	0000000c 	syscall	# syscall 0x00120072 sys_get_app_theme_res_dir

64c01900 <__do_global_dtors_aux>:
64c01900:	27bdffe0 	addiu	sp,sp,-32
64c01904:	afbf001c 	sw	ra,28(sp)
64c01908:	afbe0018 	sw	s8,24(sp)
64c0190c:	03a0f021 	move	s8,sp
64c01910:	3c0264c0 	lui	v0,0x64c0
64c01914:	2442400c 	addiu	v0,v0,16396
64c01918:	afc20010 	sw	v0,16(s8)
64c0191c:	8fc20010 	lw	v0,16(s8)
64c01920:	8c420000 	lw	v0,0(v0)
64c01924:	1040000a 	beqz	v0,64c01950 <__do_global_dtors_aux+0x50>
64c01928:	00000000 	nop
64c0192c:	8fc20010 	lw	v0,16(s8)
64c01930:	8c420000 	lw	v0,0(v0)
64c01934:	0040f809 	jalr	v0
64c01938:	00000000 	nop
64c0193c:	8fc20010 	lw	v0,16(s8)
64c01940:	24420004 	addiu	v0,v0,4
64c01944:	afc20010 	sw	v0,16(s8)
64c01948:	1000fff4 	b	64c0191c <__do_global_dtors_aux+0x1c>
64c0194c:	00000000 	nop
64c01950:	03c0e821 	move	sp,s8
64c01954:	8fbf001c 	lw	ra,28(sp)
64c01958:	8fbe0018 	lw	s8,24(sp)
64c0195c:	27bd0020 	addiu	sp,sp,32
64c01960:	03e00008 	jr	ra
64c01964:	00000000 	nop

64c01968 <exec_release>:
64c01968:	03e00008 	jr	ra
64c0196c:	00001021 	move	v0,zero

64c01970 <process_start>:
64c01970:	27bdffe0 	addiu	sp,sp,-32
64c01974:	afbf001c 	sw	ra,28(sp)
64c01978:	afb10014 	sw	s1,20(sp)
64c0197c:	afb20018 	sw	s2,24(sp)
64c01980:	0d30073d 	jal	64c01cf4 <getpid>
64c01984:	afb00010 	sw	s0,16(sp)
64c01988:	0d300743 	jal	64c01d0c <__kernel_get_process_struct>
64c0198c:	00402021 	move	a0,v0
64c01990:	1040002b 	beqz	v0,64c01a40 <process_start+0xd0>
64c01994:	00008821 	move	s1,zero
64c01998:	8c520060 	lw	s2,96(v0)
64c0199c:	12400009 	beqz	s2,64c019c4 <process_start+0x54>
64c019a0:	3c0364c0 	lui	v1,0x64c0
64c019a4:	8e420000 	lw	v0,0(s2)
64c019a8:	10400005 	beqz	v0,64c019c0 <process_start+0x50>
64c019ac:	02401821 	move	v1,s2
64c019b0:	24630004 	addiu	v1,v1,4
64c019b4:	8c660000 	lw	a2,0(v1)
64c019b8:	14c0fffd 	bnez	a2,64c019b0 <process_start+0x40>
64c019bc:	26310001 	addiu	s1,s1,1
64c019c0:	3c0364c0 	lui	v1,0x64c0
64c019c4:	247034fc 	addiu	s0,v1,13564
64c019c8:	02002021 	move	a0,s0
64c019cc:	0d300af9 	jal	64c02be4 <dlopen>
64c019d0:	24050002 	li	a1,2
64c019d4:	5040000c 	beqzl	v0,64c01a08 <process_start+0x98>
64c019d8:	02002021 	move	a0,s0
64c019dc:	02202021 	move	a0,s1
64c019e0:	0d300040 	jal	64c00100 <main>
64c019e4:	02402821 	move	a1,s2
64c019e8:	0d300764 	jal	64c01d90 <exit>
64c019ec:	00002021 	move	a0,zero
64c019f0:	8fbf001c 	lw	ra,28(sp)
64c019f4:	8fb20018 	lw	s2,24(sp)
64c019f8:	8fb10014 	lw	s1,20(sp)
64c019fc:	8fb00010 	lw	s0,16(sp)
64c01a00:	03e00008 	jr	ra
64c01a04:	27bd0020 	addiu	sp,sp,32
64c01a08:	0d300af9 	jal	64c02be4 <dlopen>
64c01a0c:	24050002 	li	a1,2
64c01a10:	5440fff3 	bnezl	v0,64c019e0 <process_start+0x70>
64c01a14:	02202021 	move	a0,s1
64c01a18:	0d300b02 	jal	64c02c08 <os_cpu_save_sr>
64c01a1c:	00000000 	nop
64c01a20:	3c0764c0 	lui	a3,0x64c0
64c01a24:	00408021 	move	s0,v0
64c01a28:	0d300af6 	jal	64c02bd8 <printf>
64c01a2c:	24e43508 	addiu	a0,a3,13576
64c01a30:	0d300aff 	jal	64c02bfc <os_cpu_store_sr>
64c01a34:	02002021 	move	a0,s0
64c01a38:	1000ffe9 	b	64c019e0 <process_start+0x70>
64c01a3c:	02202021 	move	a0,s1
64c01a40:	0d300b02 	jal	64c02c08 <os_cpu_save_sr>
64c01a44:	00000000 	nop
64c01a48:	0d30073d 	jal	64c01cf4 <getpid>
64c01a4c:	00408021 	move	s0,v0
64c01a50:	3c0464c0 	lui	a0,0x64c0
64c01a54:	3c0564c0 	lui	a1,0x64c0
64c01a58:	24843520 	addiu	a0,a0,13600
64c01a5c:	24a52d60 	addiu	a1,a1,11616
64c01a60:	00403821 	move	a3,v0
64c01a64:	0d300af6 	jal	64c02bd8 <printf>
64c01a68:	2406004d 	li	a2,77
64c01a6c:	0d300aff 	jal	64c02bfc <os_cpu_store_sr>
64c01a70:	02002021 	move	a0,s0
64c01a74:	1000ffde 	b	64c019f0 <process_start+0x80>
64c01a78:	00001021 	move	v0,zero

64c01a7c <__start>:
64c01a7c:	27bdffb0 	addiu	sp,sp,-80
64c01a80:	afbf004c 	sw	ra,76(sp)
64c01a84:	afb20048 	sw	s2,72(sp)
64c01a88:	afb10044 	sw	s1,68(sp)
64c01a8c:	afb00040 	sw	s0,64(sp)
64c01a90:	00808821 	move	s1,a0
64c01a94:	00c09021 	move	s2,a2
64c01a98:	00a08021 	move	s0,a1
64c01a9c:	0d300000 	jal	64c00000 <_init>
64c01aa0:	afa00038 	sw	zero,56(sp)
64c01aa4:	0d300af0 	jal	64c02bc0 <os_sched_lock>
64c01aa8:	00000000 	nop
64c01aac:	0d300755 	jal	64c01d54 <__kernel_get_pid>
64c01ab0:	27a40038 	addiu	a0,sp,56
64c01ab4:	14400055 	bnez	v0,64c01c0c <__start+0x190>
64c01ab8:	00000000 	nop
64c01abc:	0d300749 	jal	64c01d24 <__current_pid>
64c01ac0:	00000000 	nop
64c01ac4:	8fa40038 	lw	a0,56(sp)
64c01ac8:	0d30074c 	jal	64c01d30 <__kernel_insert_sub_to_parent>
64c01acc:	00402821 	move	a1,v0
64c01ad0:	0d300749 	jal	64c01d24 <__current_pid>
64c01ad4:	00000000 	nop
64c01ad8:	8fa40038 	lw	a0,56(sp)
64c01adc:	02202821 	move	a1,s1
64c01ae0:	02003021 	move	a2,s0
64c01ae4:	0d300740 	jal	64c01d00 <__kernel_set_envp>
64c01ae8:	02403821 	move	a3,s2
64c01aec:	14400026 	bnez	v0,64c01b88 <__start+0x10c>
64c01af0:	00408821 	move	s1,v0
64c01af4:	0d300743 	jal	64c01d0c <__kernel_get_process_struct>
64c01af8:	8fa40038 	lw	a0,56(sp)
64c01afc:	10400052 	beqz	v0,64c01c48 <__start+0x1cc>
64c01b00:	27a40010 	addiu	a0,sp,16
64c01b04:	3c0864c0 	lui	t0,0x64c0
64c01b08:	25071968 	addiu	a3,t0,6504
64c01b0c:	0d300758 	jal	64c01d60 <pthread_attr_init>
64c01b10:	ac470008 	sw	a3,8(v0)
64c01b14:	27a40010 	addiu	a0,sp,16
64c01b18:	0d30075e 	jal	64c01d78 <pthread_attr_setinheritsched>
64c01b1c:	24050002 	li	a1,2
64c01b20:	00002821 	move	a1,zero
64c01b24:	0d300761 	jal	64c01d84 <pthread_attr_setdetachstate>
64c01b28:	27a40010 	addiu	a0,sp,16
64c01b2c:	0d300767 	jal	64c01d9c <_kernel_change_thread_pid>
64c01b30:	8fa40038 	lw	a0,56(sp)
64c01b34:	3c0664c0 	lui	a2,0x64c0
64c01b38:	00409021 	move	s2,v0
64c01b3c:	24c61970 	addiu	a2,a2,6512
64c01b40:	00003821 	move	a3,zero
64c01b44:	27a50010 	addiu	a1,sp,16
64c01b48:	0d300752 	jal	64c01d48 <pthread_create>
64c01b4c:	27a4003c 	addiu	a0,sp,60
64c01b50:	02402021 	move	a0,s2
64c01b54:	0d300767 	jal	64c01d9c <_kernel_change_thread_pid>
64c01b58:	00408821 	move	s1,v0
64c01b5c:	0d30075b 	jal	64c01d6c <pthread_attr_destroy>
64c01b60:	27a40010 	addiu	a0,sp,16
64c01b64:	12200020 	beqz	s1,64c01be8 <__start+0x16c>
64c01b68:	00000000 	nop
64c01b6c:	0d300749 	jal	64c01d24 <__current_pid>
64c01b70:	00000000 	nop
64c01b74:	8fa40038 	lw	a0,56(sp)
64c01b78:	0d30074f 	jal	64c01d3c <__kernel_remove_sub_from_parent>
64c01b7c:	00402821 	move	a1,v0
64c01b80:	0d30073a 	jal	64c01ce8 <__kernel_release_pid>
64c01b84:	8fa40038 	lw	a0,56(sp)
64c01b88:	0d300746 	jal	64c01d18 <__errno>
64c01b8c:	00000000 	nop
64c01b90:	0d300b02 	jal	64c02c08 <os_cpu_save_sr>
64c01b94:	ac510000 	sw	s1,0(v0)
64c01b98:	0d300746 	jal	64c01d18 <__errno>
64c01b9c:	00408021 	move	s0,v0
64c01ba0:	8c470000 	lw	a3,0(v0)
64c01ba4:	3c0a64c0 	lui	t2,0x64c0
64c01ba8:	3c0964c0 	lui	t1,0x64c0
64c01bac:	2524354c 	addiu	a0,t1,13644
64c01bb0:	25452d70 	addiu	a1,t2,11632
64c01bb4:	0d300af6 	jal	64c02bd8 <printf>
64c01bb8:	240600ba 	li	a2,186
64c01bbc:	0d300aff 	jal	64c02bfc <os_cpu_store_sr>
64c01bc0:	02002021 	move	a0,s0
64c01bc4:	0d300af3 	jal	64c02bcc <os_sched_unlock>
64c01bc8:	00000000 	nop
64c01bcc:	8fbf004c 	lw	ra,76(sp)
64c01bd0:	8fb20048 	lw	s2,72(sp)
64c01bd4:	8fb10044 	lw	s1,68(sp)
64c01bd8:	8fb00040 	lw	s0,64(sp)
64c01bdc:	2402ffff 	li	v0,-1
64c01be0:	03e00008 	jr	ra
64c01be4:	27bd0050 	addiu	sp,sp,80
64c01be8:	0d300af3 	jal	64c02bcc <os_sched_unlock>
64c01bec:	00000000 	nop
64c01bf0:	8fbf004c 	lw	ra,76(sp)
64c01bf4:	8fb20048 	lw	s2,72(sp)
64c01bf8:	8fb10044 	lw	s1,68(sp)
64c01bfc:	8fb00040 	lw	s0,64(sp)
64c01c00:	00001021 	move	v0,zero
64c01c04:	03e00008 	jr	ra
64c01c08:	27bd0050 	addiu	sp,sp,80
64c01c0c:	0d300b02 	jal	64c02c08 <os_cpu_save_sr>
64c01c10:	00000000 	nop
64c01c14:	3c0564c0 	lui	a1,0x64c0
64c01c18:	3c0464c0 	lui	a0,0x64c0
64c01c1c:	00408021 	move	s0,v0
64c01c20:	24a52d70 	addiu	a1,a1,11632
64c01c24:	2406007c 	li	a2,124
64c01c28:	0d300af6 	jal	64c02bd8 <printf>
64c01c2c:	24843570 	addiu	a0,a0,13680
64c01c30:	0d300aff 	jal	64c02bfc <os_cpu_store_sr>
64c01c34:	02002021 	move	a0,s0
64c01c38:	0d300af3 	jal	64c02bcc <os_sched_unlock>
64c01c3c:	00000000 	nop
64c01c40:	1000ffe3 	b	64c01bd0 <__start+0x154>
64c01c44:	8fbf004c 	lw	ra,76(sp)
64c01c48:	0d300b02 	jal	64c02c08 <os_cpu_save_sr>
64c01c4c:	00000000 	nop
64c01c50:	00408021 	move	s0,v0
64c01c54:	3c0364c0 	lui	v1,0x64c0
64c01c58:	8fa70038 	lw	a3,56(sp)
64c01c5c:	3c0264c0 	lui	v0,0x64c0
64c01c60:	24643520 	addiu	a0,v1,13600
64c01c64:	24452d70 	addiu	a1,v0,11632
64c01c68:	0d300af6 	jal	64c02bd8 <printf>
64c01c6c:	24060095 	li	a2,149
64c01c70:	0d300aff 	jal	64c02bfc <os_cpu_store_sr>
64c01c74:	02002021 	move	a0,s0
64c01c78:	1000ffd5 	b	64c01bd0 <__start+0x154>
64c01c7c:	8fbf004c 	lw	ra,76(sp)

64c01c80 <__do_global_ctors_aux>:
64c01c80:	27bdffe0 	addiu	sp,sp,-32
64c01c84:	afbf001c 	sw	ra,28(sp)
64c01c88:	afbe0018 	sw	s8,24(sp)
64c01c8c:	03a0f021 	move	s8,sp
64c01c90:	3c0264c0 	lui	v0,0x64c0
64c01c94:	24424004 	addiu	v0,v0,16388
64c01c98:	afc20010 	sw	v0,16(s8)
64c01c9c:	8fc20010 	lw	v0,16(s8)
64c01ca0:	8c420000 	lw	v0,0(v0)
64c01ca4:	1040000a 	beqz	v0,64c01cd0 <__do_global_ctors_aux+0x50>
64c01ca8:	00000000 	nop
64c01cac:	8fc20010 	lw	v0,16(s8)
64c01cb0:	8c420000 	lw	v0,0(v0)
64c01cb4:	0040f809 	jalr	v0
64c01cb8:	00000000 	nop
64c01cbc:	8fc20010 	lw	v0,16(s8)
64c01cc0:	24420004 	addiu	v0,v0,4
64c01cc4:	afc20010 	sw	v0,16(s8)
64c01cc8:	1000fff4 	b	64c01c9c <__do_global_ctors_aux+0x1c>
64c01ccc:	00000000 	nop
64c01cd0:	03c0e821 	move	sp,s8
64c01cd4:	8fbf001c 	lw	ra,28(sp)
64c01cd8:	8fbe0018 	lw	s8,24(sp)
64c01cdc:	27bd0020 	addiu	sp,sp,32
64c01ce0:	03e00008 	jr	ra
64c01ce4:	00000000 	nop

64c01ce8 <__kernel_release_pid>:
64c01ce8:	3c030007 	lui	v1,0x7
64c01cec:	34630005 	ori	v1,v1,0x5
64c01cf0:	0000000c 	syscall	# syscall 0x00070005 __kernel_release_pid

64c01cf4 <getpid>:
64c01cf4:	3c030007 	lui	v1,0x7
64c01cf8:	34630016 	ori	v1,v1,0x16
64c01cfc:	0000000c 	syscall	# syscall 0x00070016 getpid

64c01d00 <__kernel_set_envp>:
64c01d00:	3c030007 	lui	v1,0x7
64c01d04:	3463001d 	ori	v1,v1,0x1d
64c01d08:	0000000c 	syscall	# syscall 0x0007001d __kernel_set_envp

64c01d0c <__kernel_get_process_struct>:
64c01d0c:	3c030007 	lui	v1,0x7
64c01d10:	34630006 	ori	v1,v1,0x6
64c01d14:	0000000c 	syscall	# syscall 0x00070006 __kernel_get_process_struct

64c01d18 <__errno>:
64c01d18:	3c030007 	lui	v1,0x7
64c01d1c:	34630024 	ori	v1,v1,0x24
64c01d20:	0000000c 	syscall	# syscall 0x00070024 __errno

64c01d24 <__current_pid>:
64c01d24:	3c030007 	lui	v1,0x7
64c01d28:	34630025 	ori	v1,v1,0x25
64c01d2c:	0000000c 	syscall	# syscall 0x00070025 __current_pid

64c01d30 <__kernel_insert_sub_to_parent>:
64c01d30:	3c030007 	lui	v1,0x7
64c01d34:	34630027 	ori	v1,v1,0x27
64c01d38:	0000000c 	syscall	# syscall 0x00070027 __kernel_insert_sub_to_parent

64c01d3c <__kernel_remove_sub_from_parent>:
64c01d3c:	3c030007 	lui	v1,0x7
64c01d40:	34630028 	ori	v1,v1,0x28
64c01d44:	0000000c 	syscall	# syscall 0x00070028 __kernel_remove_sub_from_parent

64c01d48 <pthread_create>:
64c01d48:	3c030007 	lui	v1,0x7
64c01d4c:	34630060 	ori	v1,v1,0x60
64c01d50:	0000000c 	syscall	# syscall 0x00070060 pthread_create

64c01d54 <__kernel_get_pid>:
64c01d54:	3c030007 	lui	v1,0x7
64c01d58:	34630004 	ori	v1,v1,0x4
64c01d5c:	0000000c 	syscall	# syscall 0x00070004 __kernel_get_pid

64c01d60 <pthread_attr_init>:
64c01d60:	3c030007 	lui	v1,0x7
64c01d64:	34630070 	ori	v1,v1,0x70
64c01d68:	0000000c 	syscall	# syscall 0x00070070 pthread_attr_init

64c01d6c <pthread_attr_destroy>:
64c01d6c:	3c030007 	lui	v1,0x7
64c01d70:	34630071 	ori	v1,v1,0x71
64c01d74:	0000000c 	syscall	# syscall 0x00070071 pthread_attr_destroy

64c01d78 <pthread_attr_setinheritsched>:
64c01d78:	3c030007 	lui	v1,0x7
64c01d7c:	34630072 	ori	v1,v1,0x72
64c01d80:	0000000c 	syscall	# syscall 0x00070072 pthread_attr_setinheritsched

64c01d84 <pthread_attr_setdetachstate>:
64c01d84:	3c030007 	lui	v1,0x7
64c01d88:	34630074 	ori	v1,v1,0x74
64c01d8c:	0000000c 	syscall	# syscall 0x00070074 pthread_attr_setdetachstate

64c01d90 <exit>:
64c01d90:	3c030007 	lui	v1,0x7
64c01d94:	34630082 	ori	v1,v1,0x82
64c01d98:	0000000c 	syscall	# syscall 0x00070082 exit

64c01d9c <_kernel_change_thread_pid>:
64c01d9c:	3c030007 	lui	v1,0x7
64c01da0:	3463000e 	ori	v1,v1,0xe
64c01da4:	0000000c 	syscall	# syscall 0x0007000e _kernel_change_thread_pid

64c01da8 <close>:
64c01da8:	3c030006 	lui	v1,0x6
64c01dac:	34630001 	ori	v1,v1,0x1
64c01db0:	0000000c 	syscall	# syscall 0x00060001 close

64c01db4 <ioctl>:
64c01db4:	3c030006 	lui	v1,0x6
64c01db8:	3463003f 	ori	v1,v1,0x3f
64c01dbc:	0000000c 	syscall	# syscall 0x0006003f ioctl

64c01dc0 <open>:
64c01dc0:	3c030006 	lui	v1,0x6
64c01dc4:	0000000c 	syscall	# syscall 0x00060000 open

64c01dc8 <sprintf>:
64c01dc8:	27bdffe8 	addiu	sp,sp,-24
64c01dcc:	afa60020 	sw	a2,32(sp)
64c01dd0:	27a60020 	addiu	a2,sp,32
64c01dd4:	afbf0010 	sw	ra,16(sp)
64c01dd8:	afa70024 	sw	a3,36(sp)
64c01ddc:	0d30082c 	jal	64c020b0 <vsprintf>
64c01de0:	afa5001c 	sw	a1,28(sp)
64c01de4:	8fbf0010 	lw	ra,16(sp)
64c01de8:	03e00008 	jr	ra
64c01dec:	27bd0018 	addiu	sp,sp,24

64c01df0 <skip_atoi>:
64c01df0:	8c870000 	lw	a3,0(a0)
64c01df4:	00804821 	move	t1,a0
64c01df8:	90e50000 	lbu	a1,0(a3)
64c01dfc:	00004021 	move	t0,zero
64c01e00:	24a4ffd0 	addiu	a0,a1,-48
64c01e04:	308300ff 	andi	v1,a0,0xff
64c01e08:	2c62000a 	sltiu	v0,v1,10
64c01e0c:	1040000f 	beqz	v0,64c01e4c <skip_atoi+0x5c>
64c01e10:	00e03021 	move	a2,a3
64c01e14:	24c60001 	addiu	a2,a2,1
64c01e18:	ad260000 	sw	a2,0(t1)
64c01e1c:	24e70001 	addiu	a3,a3,1
64c01e20:	7c056c20 	seb	t5,a1
64c01e24:	90e50000 	lbu	a1,0(a3)
64c01e28:	0008c080 	sll	t8,t0,0x2
64c01e2c:	03087821 	addu	t7,t8,t0
64c01e30:	24aeffd0 	addiu	t6,a1,-48
64c01e34:	31c800ff 	andi	t0,t6,0xff
64c01e38:	000f6040 	sll	t4,t7,0x1
64c01e3c:	018d5821 	addu	t3,t4,t5
64c01e40:	2d0a000a 	sltiu	t2,t0,10
64c01e44:	1540fff3 	bnez	t2,64c01e14 <skip_atoi+0x24>
64c01e48:	2568ffd0 	addiu	t0,t3,-48
64c01e4c:	03e00008 	jr	ra
64c01e50:	01001021 	move	v0,t0

64c01e54 <number_signed>:
64c01e54:	27bdffb8 	addiu	sp,sp,-72
64c01e58:	8fab005c 	lw	t3,92(sp)
64c01e5c:	3c0264c0 	lui	v0,0x64c0
64c01e60:	31630040 	andi	v1,t3,0x40
64c01e64:	00804021 	move	t0,a0
64c01e68:	244d359c 	addiu	t5,v0,13724
64c01e6c:	10600003 	beqz	v1,64c01e7c <number_signed+0x28>
64c01e70:	8fb80058 	lw	t8,88(sp)
64c01e74:	3c0464c0 	lui	a0,0x64c0
64c01e78:	248d35c4 	addiu	t5,a0,13764
64c01e7c:	31690010 	andi	t1,t3,0x10
64c01e80:	11200003 	beqz	t1,64c01e90 <number_signed+0x3c>
64c01e84:	24cefffe 	addiu	t6,a2,-2
64c01e88:	240afffe 	li	t2,-2
64c01e8c:	016a5824 	and	t3,t3,t2
64c01e90:	2dcc0023 	sltiu	t4,t6,35
64c01e94:	11800050 	beqz	t4,64c01fd8 <number_signed+0x184>
64c01e98:	00001821 	move	v1,zero
64c01e9c:	240f0020 	li	t7,32
64c01ea0:	31630001 	andi	v1,t3,0x1
64c01ea4:	240c0030 	li	t4,48
64c01ea8:	31790002 	andi	t9,t3,0x2
64c01eac:	01e3600a 	movz	t4,t7,v1
64c01eb0:	17200064 	bnez	t9,64c02044 <number_signed+0x1f0>
64c01eb4:	00007821 	move	t7,zero
64c01eb8:	316e0020 	andi	t6,t3,0x20
64c01ebc:	11c00007 	beqz	t6,64c01edc <number_signed+0x88>
64c01ec0:	00005021 	move	t2,zero
64c01ec4:	24090010 	li	t1,16
64c01ec8:	10c9006e 	beq	a2,t1,64c02084 <number_signed+0x230>
64c01ecc:	38d90008 	xori	t9,a2,0x8
64c01ed0:	2f2a0001 	sltiu	t2,t9,1
64c01ed4:	00ea3823 	subu	a3,a3,t2
64c01ed8:	00005021 	move	t2,zero
64c01edc:	14a00041 	bnez	a1,64c01fe4 <number_signed+0x190>
64c01ee0:	03a04821 	move	t1,sp
64c01ee4:	24050030 	li	a1,48
64c01ee8:	240a0001 	li	t2,1
64c01eec:	a3a50000 	sb	a1,0(sp)
64c01ef0:	030a482a 	slt	t1,t8,t2
64c01ef4:	01402021 	move	a0,t2
64c01ef8:	0309200a 	movz	a0,t8,t1
64c01efc:	31780011 	andi	t8,t3,0x11
64c01f00:	17000008 	bnez	t8,64c01f24 <number_signed+0xd0>
64c01f04:	00e43823 	subu	a3,a3,a0
64c01f08:	18e00006 	blez	a3,64c01f24 <number_signed+0xd0>
64c01f0c:	00000000 	nop
64c01f10:	24020020 	li	v0,32
64c01f14:	24e7ffff 	addiu	a3,a3,-1
64c01f18:	a1020000 	sb	v0,0(t0)
64c01f1c:	1ce0fffd 	bgtz	a3,64c01f14 <number_signed+0xc0>
64c01f20:	25080001 	addiu	t0,t0,1
64c01f24:	11e00003 	beqz	t7,64c01f34 <number_signed+0xe0>
64c01f28:	00000000 	nop
64c01f2c:	a10f0000 	sb	t7,0(t0)
64c01f30:	25080001 	addiu	t0,t0,1
64c01f34:	51c00007 	beqzl	t6,64c01f54 <number_signed+0x100>
64c01f38:	316d0010 	andi	t5,t3,0x10
64c01f3c:	240e0008 	li	t6,8
64c01f40:	10ce004c 	beq	a2,t6,64c02074 <number_signed+0x220>
64c01f44:	240f0010 	li	t7,16
64c01f48:	10cf0054 	beq	a2,t7,64c0209c <number_signed+0x248>
64c01f4c:	24030030 	li	v1,48
64c01f50:	316d0010 	andi	t5,t3,0x10
64c01f54:	15a00008 	bnez	t5,64c01f78 <number_signed+0x124>
64c01f58:	0144582a 	slt	t3,t2,a0
64c01f5c:	10000003 	b	64c01f6c <number_signed+0x118>
64c01f60:	00000000 	nop
64c01f64:	24e7ffff 	addiu	a3,a3,-1
64c01f68:	25080001 	addiu	t0,t0,1
64c01f6c:	5ce0fffd 	bgtzl	a3,64c01f64 <number_signed+0x110>
64c01f70:	a10c0000 	sb	t4,0(t0)
64c01f74:	0144582a 	slt	t3,t2,a0
64c01f78:	11600007 	beqz	t3,64c01f98 <number_signed+0x144>
64c01f7c:	00000000 	nop
64c01f80:	24030030 	li	v1,48
64c01f84:	2484ffff 	addiu	a0,a0,-1
64c01f88:	0144602a 	slt	t4,t2,a0
64c01f8c:	a1030000 	sb	v1,0(t0)
64c01f90:	1580fffc 	bnez	t4,64c01f84 <number_signed+0x130>
64c01f94:	25080001 	addiu	t0,t0,1
64c01f98:	19400008 	blez	t2,64c01fbc <number_signed+0x168>
64c01f9c:	00000000 	nop
64c01fa0:	015d1821 	addu	v1,t2,sp
64c01fa4:	2463ffff 	addiu	v1,v1,-1
64c01fa8:	90640000 	lbu	a0,0(v1)
64c01fac:	254affff 	addiu	t2,t2,-1
64c01fb0:	a1040000 	sb	a0,0(t0)
64c01fb4:	1d40fffb 	bgtz	t2,64c01fa4 <number_signed+0x150>
64c01fb8:	25080001 	addiu	t0,t0,1
64c01fbc:	18e00005 	blez	a3,64c01fd4 <number_signed+0x180>
64c01fc0:	24020020 	li	v0,32
64c01fc4:	24e7ffff 	addiu	a3,a3,-1
64c01fc8:	a1020000 	sb	v0,0(t0)
64c01fcc:	1ce0fffd 	bgtz	a3,64c01fc4 <number_signed+0x170>
64c01fd0:	25080001 	addiu	t0,t0,1
64c01fd4:	01001821 	move	v1,t0
64c01fd8:	00601021 	move	v0,v1
64c01fdc:	03e00008 	jr	ra
64c01fe0:	27bd0048 	addiu	sp,sp,72
64c01fe4:	00a6001a 	div	zero,a1,a2
64c01fe8:	00c001f4 	teq	a2,zero,0x7
64c01fec:	254a0001 	addiu	t2,t2,1
64c01ff0:	0000c810 	mfhi	t9
64c01ff4:	00002012 	mflo	a0
64c01ff8:	032d1021 	addu	v0,t9,t5
64c01ffc:	90430000 	lbu	v1,0(v0)
64c02000:	00002812 	mflo	a1
64c02004:	a1230000 	sb	v1,0(t1)
64c02008:	1080ffb9 	beqz	a0,64c01ef0 <number_signed+0x9c>
64c0200c:	25290001 	addiu	t1,t1,1
64c02010:	00a6001a 	div	zero,a1,a2
64c02014:	00c001f4 	teq	a2,zero,0x7
64c02018:	254a0001 	addiu	t2,t2,1
64c0201c:	0000c810 	mfhi	t9
64c02020:	00002012 	mflo	a0
64c02024:	032d1021 	addu	v0,t9,t5
64c02028:	90430000 	lbu	v1,0(v0)
64c0202c:	00002812 	mflo	a1
64c02030:	a1230000 	sb	v1,0(t1)
64c02034:	1480ffeb 	bnez	a0,64c01fe4 <number_signed+0x190>
64c02038:	25290001 	addiu	t1,t1,1
64c0203c:	1000ffad 	b	64c01ef4 <number_signed+0xa0>
64c02040:	030a482a 	slt	t1,t8,t2
64c02044:	04a00011 	bltz	a1,64c0208c <number_signed+0x238>
64c02048:	31620004 	andi	v0,t3,0x4
64c0204c:	54400007 	bnezl	v0,64c0206c <number_signed+0x218>
64c02050:	24e7ffff 	addiu	a3,a3,-1
64c02054:	31640008 	andi	a0,t3,0x8
64c02058:	1080ff98 	beqz	a0,64c01ebc <number_signed+0x68>
64c0205c:	316e0020 	andi	t6,t3,0x20
64c02060:	24e7ffff 	addiu	a3,a3,-1
64c02064:	1000ff95 	b	64c01ebc <number_signed+0x68>
64c02068:	240f0020 	li	t7,32
64c0206c:	1000ff92 	b	64c01eb8 <number_signed+0x64>
64c02070:	240f002b 	li	t7,43
64c02074:	24060030 	li	a2,48
64c02078:	a1060000 	sb	a2,0(t0)
64c0207c:	1000ffb4 	b	64c01f50 <number_signed+0xfc>
64c02080:	25080001 	addiu	t0,t0,1
64c02084:	1000ff94 	b	64c01ed8 <number_signed+0x84>
64c02088:	24e7fffe 	addiu	a3,a3,-2
64c0208c:	00052823 	negu	a1,a1
64c02090:	24e7ffff 	addiu	a3,a3,-1
64c02094:	1000ff88 	b	64c01eb8 <number_signed+0x64>
64c02098:	240f002d 	li	t7,45
64c0209c:	a1030000 	sb	v1,0(t0)
64c020a0:	91a50021 	lbu	a1,33(t5)
64c020a4:	a1050001 	sb	a1,1(t0)
64c020a8:	1000ffa9 	b	64c01f50 <number_signed+0xfc>
64c020ac:	25080002 	addiu	t0,t0,2

64c020b0 <vsprintf>:
64c020b0:	27bdff80 	addiu	sp,sp,-128
64c020b4:	2ca20001 	sltiu	v0,a1,1
64c020b8:	afb40070 	sw	s4,112(sp)
64c020bc:	0080a021 	move	s4,a0
64c020c0:	2c840001 	sltiu	a0,a0,1
64c020c4:	00821825 	or	v1,a0,v0
64c020c8:	afb50074 	sw	s5,116(sp)
64c020cc:	afb3006c 	sw	s3,108(sp)
64c020d0:	afbf0078 	sw	ra,120(sp)
64c020d4:	afb20068 	sw	s2,104(sp)
64c020d8:	afb10064 	sw	s1,100(sp)
64c020dc:	afb00060 	sw	s0,96(sp)
64c020e0:	00a04021 	move	t0,a1
64c020e4:	afa50084 	sw	a1,132(sp)
64c020e8:	00c09821 	move	s3,a2
64c020ec:	0000a821 	move	s5,zero
64c020f0:	14600013 	bnez	v1,64c02140 <vsprintf+0x90>
64c020f4:	00001021 	move	v0,zero
64c020f8:	91040000 	lbu	a0,0(t0)
64c020fc:	7c041c20 	seb	v1,a0
64c02100:	1060000d 	beqz	v1,64c02138 <vsprintf+0x88>
64c02104:	02808021 	move	s0,s4
64c02108:	24050025 	li	a1,37
64c0210c:	10650016 	beq	v1,a1,64c02168 <vsprintf+0xb8>
64c02110:	00008821 	move	s1,zero
64c02114:	a2040000 	sb	a0,0(s0)
64c02118:	8fa80084 	lw	t0,132(sp)
64c0211c:	26100001 	addiu	s0,s0,1
64c02120:	25080001 	addiu	t0,t0,1
64c02124:	afa80084 	sw	t0,132(sp)
64c02128:	91040000 	lbu	a0,0(t0)
64c0212c:	7c041c20 	seb	v1,a0
64c02130:	1460fff6 	bnez	v1,64c0210c <vsprintf+0x5c>
64c02134:	24050025 	li	a1,37
64c02138:	02141023 	subu	v0,s0,s4
64c0213c:	a2000000 	sb	zero,0(s0)
64c02140:	8fbf0078 	lw	ra,120(sp)
64c02144:	8fb50074 	lw	s5,116(sp)
64c02148:	8fb40070 	lw	s4,112(sp)
64c0214c:	8fb3006c 	lw	s3,108(sp)
64c02150:	8fb20068 	lw	s2,104(sp)
64c02154:	8fb10064 	lw	s1,100(sp)
64c02158:	8fb00060 	lw	s0,96(sp)
64c0215c:	03e00008 	jr	ra
64c02160:	27bd0080 	addiu	sp,sp,128
64c02164:	36310001 	ori	s1,s1,0x1
64c02168:	25080001 	addiu	t0,t0,1
64c0216c:	afa80084 	sw	t0,132(sp)
64c02170:	91070000 	lbu	a3,0(t0)
64c02174:	7c072420 	seb	a0,a3
64c02178:	388d002d 	xori	t5,a0,0x2d
64c0217c:	388c002b 	xori	t4,a0,0x2b
64c02180:	2daa0001 	sltiu	t2,t5,1
64c02184:	2d8b0001 	sltiu	t3,t4,1
64c02188:	014b4825 	or	t1,t2,t3
64c0218c:	15200008 	bnez	t1,64c021b0 <vsprintf+0x100>
64c02190:	01003021 	move	a2,t0
64c02194:	240e0023 	li	t6,35
64c02198:	108e0005 	beq	a0,t6,64c021b0 <vsprintf+0x100>
64c0219c:	240f0030 	li	t7,48
64c021a0:	108f0003 	beq	a0,t7,64c021b0 <vsprintf+0x100>
64c021a4:	24120020 	li	s2,32
64c021a8:	14920015 	bne	a0,s2,64c02200 <vsprintf+0x150>
64c021ac:	24eaffd0 	addiu	t2,a3,-48
64c021b0:	80c70000 	lb	a3,0(a2)
64c021b4:	24e2ffe0 	addiu	v0,a3,-32
64c021b8:	2c460011 	sltiu	a2,v0,17
64c021bc:	50c0ffeb 	beqzl	a2,64c0216c <vsprintf+0xbc>
64c021c0:	25080001 	addiu	t0,t0,1
64c021c4:	3c0464c0 	lui	a0,0x64c0
64c021c8:	0002f880 	sll	ra,v0,0x2
64c021cc:	24832d78 	addiu	v1,a0,11640
64c021d0:	03e3c821 	addu	t9,ra,v1
64c021d4:	8f380000 	lw	t8,0(t9)
64c021d8:	03000008 	jr	t8
64c021dc:	00000000 	nop
64c021e0:	1000ffe1 	b	64c02168 <vsprintf+0xb8>
64c021e4:	36310010 	ori	s1,s1,0x10
64c021e8:	1000ffdf 	b	64c02168 <vsprintf+0xb8>
64c021ec:	36310004 	ori	s1,s1,0x4
64c021f0:	1000ffdd 	b	64c02168 <vsprintf+0xb8>
64c021f4:	36310020 	ori	s1,s1,0x20
64c021f8:	1000ffdb 	b	64c02168 <vsprintf+0xb8>
64c021fc:	36310008 	ori	s1,s1,0x8
64c02200:	314900ff 	andi	t1,t2,0xff
64c02204:	2d22000a 	sltiu	v0,t1,10
64c02208:	14400030 	bnez	v0,64c022cc <vsprintf+0x21c>
64c0220c:	2412ffff 	li	s2,-1
64c02210:	240b002a 	li	t3,42
64c02214:	508b004b 	beql	a0,t3,64c02344 <vsprintf+0x294>
64c02218:	26730004 	addiu	s3,s3,4
64c0221c:	91050000 	lbu	a1,0(t0)
64c02220:	240d002e 	li	t5,46
64c02224:	7c057420 	seb	t6,a1
64c02228:	11cd0031 	beq	t6,t5,64c022f0 <vsprintf+0x240>
64c0222c:	240cffff 	li	t4,-1
64c02230:	7c052420 	seb	a0,a1
64c02234:	38830068 	xori	v1,a0,0x68
64c02238:	3889006c 	xori	t1,a0,0x6c
64c0223c:	2c7f0001 	sltiu	ra,v1,1
64c02240:	2d220001 	sltiu	v0,t1,1
64c02244:	03e2c825 	or	t9,ra,v0
64c02248:	17200010 	bnez	t9,64c0228c <vsprintf+0x1dc>
64c0224c:	2407ffff 	li	a3,-1
64c02250:	240a0071 	li	t2,113
64c02254:	108a000d 	beq	a0,t2,64c0228c <vsprintf+0x1dc>
64c02258:	2482ffdb 	addiu	v0,a0,-37
64c0225c:	2c450054 	sltiu	a1,v0,84
64c02260:	14a00013 	bnez	a1,64c022b0 <vsprintf+0x200>
64c02264:	2406000a 	li	a2,10
64c02268:	240a0025 	li	t2,37
64c0226c:	a20a0000 	sb	t2,0(s0)
64c02270:	8fa30084 	lw	v1,132(sp)
64c02274:	26100001 	addiu	s0,s0,1
64c02278:	90640000 	lbu	a0,0(v1)
64c0227c:	1080ffa8 	beqz	a0,64c02120 <vsprintf+0x70>
64c02280:	2468ffff 	addiu	t0,v1,-1
64c02284:	1000ffa4 	b	64c02118 <vsprintf+0x68>
64c02288:	a2040000 	sb	a0,0(s0)
64c0228c:	25080001 	addiu	t0,t0,1
64c02290:	afa80084 	sw	t0,132(sp)
64c02294:	91050000 	lbu	a1,0(t0)
64c02298:	00803821 	move	a3,a0
64c0229c:	7c052420 	seb	a0,a1
64c022a0:	2482ffdb 	addiu	v0,a0,-37
64c022a4:	2c450054 	sltiu	a1,v0,84
64c022a8:	10a0ffef 	beqz	a1,64c02268 <vsprintf+0x1b8>
64c022ac:	2406000a 	li	a2,10
64c022b0:	3c1864c0 	lui	t8,0x64c0
64c022b4:	00027080 	sll	t6,v0,0x2
64c022b8:	270f2dbc 	addiu	t7,t8,11708
64c022bc:	01cf6821 	addu	t5,t6,t7
64c022c0:	8dab0000 	lw	t3,0(t5)
64c022c4:	01600008 	jr	t3
64c022c8:	00000000 	nop
64c022cc:	0d30077c 	jal	64c01df0 <skip_atoi>
64c022d0:	27a40084 	addiu	a0,sp,132
64c022d4:	8fa80084 	lw	t0,132(sp)
64c022d8:	240d002e 	li	t5,46
64c022dc:	91050000 	lbu	a1,0(t0)
64c022e0:	00409021 	move	s2,v0
64c022e4:	7c057420 	seb	t6,a1
64c022e8:	15cdffd1 	bne	t6,t5,64c02230 <vsprintf+0x180>
64c022ec:	240cffff 	li	t4,-1
64c022f0:	25080001 	addiu	t0,t0,1
64c022f4:	afa80084 	sw	t0,132(sp)
64c022f8:	91030000 	lbu	v1,0(t0)
64c022fc:	2466ffd0 	addiu	a2,v1,-48
64c02300:	30cf00ff 	andi	t7,a2,0xff
64c02304:	2dec000a 	sltiu	t4,t7,10
64c02308:	15800015 	bnez	t4,64c02360 <vsprintf+0x2b0>
64c0230c:	7c03c420 	seb	t8,v1
64c02310:	2407002a 	li	a3,42
64c02314:	53070004 	beql	t8,a3,64c02328 <vsprintf+0x278>
64c02318:	26730004 	addiu	s3,s3,4
64c0231c:	91050000 	lbu	a1,0(t0)
64c02320:	1000ffc3 	b	64c02230 <vsprintf+0x180>
64c02324:	00006021 	move	t4,zero
64c02328:	25080001 	addiu	t0,t0,1
64c0232c:	8e6cfffc 	lw	t4,-4(s3)
64c02330:	afa80084 	sw	t0,132(sp)
64c02334:	0580fffa 	bltz	t4,64c02320 <vsprintf+0x270>
64c02338:	91050000 	lbu	a1,0(t0)
64c0233c:	1000ffbd 	b	64c02234 <vsprintf+0x184>
64c02340:	7c052420 	seb	a0,a1
64c02344:	8e72fffc 	lw	s2,-4(s3)
64c02348:	25080001 	addiu	t0,t0,1
64c0234c:	0641ffb3 	bgez	s2,64c0221c <vsprintf+0x16c>
64c02350:	afa80084 	sw	t0,132(sp)
64c02354:	00129023 	negu	s2,s2
64c02358:	1000ffb0 	b	64c0221c <vsprintf+0x16c>
64c0235c:	36310010 	ori	s1,s1,0x10
64c02360:	0d30077c 	jal	64c01df0 <skip_atoi>
64c02364:	27a40084 	addiu	a0,sp,132
64c02368:	8fa80084 	lw	t0,132(sp)
64c0236c:	1000fff1 	b	64c02334 <vsprintf+0x284>
64c02370:	00406021 	move	t4,v0
64c02374:	36310040 	ori	s1,s1,0x40
64c02378:	24060010 	li	a2,16
64c0237c:	2405006c 	li	a1,108
64c02380:	10e50003 	beq	a3,a1,64c02390 <vsprintf+0x2e0>
64c02384:	24040068 	li	a0,104
64c02388:	10e400fb 	beq	a3,a0,64c02778 <vsprintf+0x6c8>
64c0238c:	32220002 	andi	v0,s1,0x2
64c02390:	32220002 	andi	v0,s1,0x2
64c02394:	104000f6 	beqz	v0,64c02770 <vsprintf+0x6c0>
64c02398:	26730004 	addiu	s3,s3,4
64c0239c:	8e65fffc 	lw	a1,-4(s3)
64c023a0:	144000f9 	bnez	v0,64c02788 <vsprintf+0x6d8>
64c023a4:	02002021 	move	a0,s0
64c023a8:	02002821 	move	a1,s0
64c023ac:	322e0040 	andi	t6,s1,0x40
64c023b0:	3c1064c0 	lui	s0,0x64c0
64c023b4:	260d359c 	addiu	t5,s0,13724
64c023b8:	02205821 	move	t3,s1
64c023bc:	02403821 	move	a3,s2
64c023c0:	02a05021 	move	t2,s5
64c023c4:	11c00003 	beqz	t6,64c023d4 <vsprintf+0x324>
64c023c8:	01808021 	move	s0,t4
64c023cc:	3c0f64c0 	lui	t7,0x64c0
64c023d0:	25ed35c4 	addiu	t5,t7,13764
64c023d4:	31780010 	andi	t8,t3,0x10
64c023d8:	13000003 	beqz	t8,64c023e8 <vsprintf+0x338>
64c023dc:	24dffffe 	addiu	ra,a2,-2
64c023e0:	2411fffe 	li	s1,-2
64c023e4:	01715824 	and	t3,t3,s1
64c023e8:	2ff90023 	sltiu	t9,ra,35
64c023ec:	13200057 	beqz	t9,64c0254c <vsprintf+0x49c>
64c023f0:	00002021 	move	a0,zero
64c023f4:	31620001 	andi	v0,t3,0x1
64c023f8:	240e0030 	li	t6,48
64c023fc:	24120020 	li	s2,32
64c02400:	31680002 	andi	t0,t3,0x2
64c02404:	0242700a 	movz	t6,s2,v0
64c02408:	11000006 	beqz	t0,64c02424 <vsprintf+0x374>
64c0240c:	00008821 	move	s1,zero
64c02410:	31690004 	andi	t1,t3,0x4
64c02414:	112000e4 	beqz	t1,64c027a8 <vsprintf+0x6f8>
64c02418:	31630008 	andi	v1,t3,0x8
64c0241c:	24e7ffff 	addiu	a3,a3,-1
64c02420:	2411002b 	li	s1,43
64c02424:	316f0020 	andi	t7,t3,0x20
64c02428:	11e00007 	beqz	t7,64c02448 <vsprintf+0x398>
64c0242c:	00004821 	move	t1,zero
64c02430:	24040010 	li	a0,16
64c02434:	10c400e1 	beq	a2,a0,64c027bc <vsprintf+0x70c>
64c02438:	38d90008 	xori	t9,a2,0x8
64c0243c:	2f380001 	sltiu	t8,t9,1
64c02440:	00f83823 	subu	a3,a3,t8
64c02444:	00004821 	move	t1,zero
64c02448:	16a00044 	bnez	s5,64c0255c <vsprintf+0x4ac>
64c0244c:	27a80018 	addiu	t0,sp,24
64c02450:	240a0030 	li	t2,48
64c02454:	24090001 	li	t1,1
64c02458:	a3aa0018 	sb	t2,24(sp)
64c0245c:	0189402a 	slt	t0,t4,t1
64c02460:	01202021 	move	a0,t1
64c02464:	0208200a 	movz	a0,s0,t0
64c02468:	316c0011 	andi	t4,t3,0x11
64c0246c:	15800008 	bnez	t4,64c02490 <vsprintf+0x3e0>
64c02470:	00e43823 	subu	a3,a3,a0
64c02474:	18e00006 	blez	a3,64c02490 <vsprintf+0x3e0>
64c02478:	00000000 	nop
64c0247c:	24020020 	li	v0,32
64c02480:	24e7ffff 	addiu	a3,a3,-1
64c02484:	a0a20000 	sb	v0,0(a1)
64c02488:	1ce0fffd 	bgtz	a3,64c02480 <vsprintf+0x3d0>
64c0248c:	24a50001 	addiu	a1,a1,1
64c02490:	12200003 	beqz	s1,64c024a0 <vsprintf+0x3f0>
64c02494:	00000000 	nop
64c02498:	a0b10000 	sb	s1,0(a1)
64c0249c:	24a50001 	addiu	a1,a1,1
64c024a0:	11e00007 	beqz	t7,64c024c0 <vsprintf+0x410>
64c024a4:	31780010 	andi	t8,t3,0x10
64c024a8:	24100008 	li	s0,8
64c024ac:	10d000c5 	beq	a2,s0,64c027c4 <vsprintf+0x714>
64c024b0:	240f0010 	li	t7,16
64c024b4:	10cf00c9 	beq	a2,t7,64c027dc <vsprintf+0x72c>
64c024b8:	24110030 	li	s1,48
64c024bc:	31780010 	andi	t8,t3,0x10
64c024c0:	17000008 	bnez	t8,64c024e4 <vsprintf+0x434>
64c024c4:	0124582a 	slt	t3,t1,a0
64c024c8:	10000003 	b	64c024d8 <vsprintf+0x428>
64c024cc:	00000000 	nop
64c024d0:	24e7ffff 	addiu	a3,a3,-1
64c024d4:	24a50001 	addiu	a1,a1,1
64c024d8:	5ce0fffd 	bgtzl	a3,64c024d0 <vsprintf+0x420>
64c024dc:	a0ae0000 	sb	t6,0(a1)
64c024e0:	0124582a 	slt	t3,t1,a0
64c024e4:	11600007 	beqz	t3,64c02504 <vsprintf+0x454>
64c024e8:	00000000 	nop
64c024ec:	24030030 	li	v1,48
64c024f0:	2484ffff 	addiu	a0,a0,-1
64c024f4:	0124702a 	slt	t6,t1,a0
64c024f8:	a0a30000 	sb	v1,0(a1)
64c024fc:	15c0fffc 	bnez	t6,64c024f0 <vsprintf+0x440>
64c02500:	24a50001 	addiu	a1,a1,1
64c02504:	19200008 	blez	t1,64c02528 <vsprintf+0x478>
64c02508:	27a40018 	addiu	a0,sp,24
64c0250c:	01241821 	addu	v1,t1,a0
64c02510:	2463ffff 	addiu	v1,v1,-1
64c02514:	90790000 	lbu	t9,0(v1)
64c02518:	2529ffff 	addiu	t1,t1,-1
64c0251c:	a0b90000 	sb	t9,0(a1)
64c02520:	1d20fffb 	bgtz	t1,64c02510 <vsprintf+0x460>
64c02524:	24a50001 	addiu	a1,a1,1
64c02528:	18e00007 	blez	a3,64c02548 <vsprintf+0x498>
64c0252c:	8fa80084 	lw	t0,132(sp)
64c02530:	24020020 	li	v0,32
64c02534:	24e7ffff 	addiu	a3,a3,-1
64c02538:	a0a20000 	sb	v0,0(a1)
64c0253c:	1ce0fffd 	bgtz	a3,64c02534 <vsprintf+0x484>
64c02540:	24a50001 	addiu	a1,a1,1
64c02544:	8fa80084 	lw	t0,132(sp)
64c02548:	00a02021 	move	a0,a1
64c0254c:	25080001 	addiu	t0,t0,1
64c02550:	00808021 	move	s0,a0
64c02554:	1000fef4 	b	64c02128 <vsprintf+0x78>
64c02558:	afa80084 	sw	t0,132(sp)
64c0255c:	0146001b 	divu	zero,t2,a2
64c02560:	00c001f4 	teq	a2,zero,0x7
64c02564:	25290001 	addiu	t1,t1,1
64c02568:	00001810 	mfhi	v1
64c0256c:	0000f812 	mflo	ra
64c02570:	006d1021 	addu	v0,v1,t5
64c02574:	90520000 	lbu	s2,0(v0)
64c02578:	00005012 	mflo	t2
64c0257c:	a1120000 	sb	s2,0(t0)
64c02580:	13e0ffb6 	beqz	ra,64c0245c <vsprintf+0x3ac>
64c02584:	25080001 	addiu	t0,t0,1
64c02588:	0146001b 	divu	zero,t2,a2
64c0258c:	00c001f4 	teq	a2,zero,0x7
64c02590:	25290001 	addiu	t1,t1,1
64c02594:	00001810 	mfhi	v1
64c02598:	0000f812 	mflo	ra
64c0259c:	006d1021 	addu	v0,v1,t5
64c025a0:	90520000 	lbu	s2,0(v0)
64c025a4:	00005012 	mflo	t2
64c025a8:	a1120000 	sb	s2,0(t0)
64c025ac:	17e0ffeb 	bnez	ra,64c0255c <vsprintf+0x4ac>
64c025b0:	25080001 	addiu	t0,t0,1
64c025b4:	1000ffaa 	b	64c02460 <vsprintf+0x3b0>
64c025b8:	0189402a 	slt	t0,t4,t1
64c025bc:	26730004 	addiu	s3,s3,4
64c025c0:	8e64fffc 	lw	a0,-4(s3)
64c025c4:	10800083 	beqz	a0,64c027d4 <vsprintf+0x724>
64c025c8:	3c0664c0 	lui	a2,0x64c0
64c025cc:	01802821 	move	a1,t4
64c025d0:	1180000a 	beqz	t4,64c025fc <vsprintf+0x54c>
64c025d4:	00801821 	move	v1,a0
64c025d8:	80820000 	lb	v0,0(a0)
64c025dc:	10400008 	beqz	v0,64c02600 <vsprintf+0x550>
64c025e0:	00643023 	subu	a2,v1,a0
64c025e4:	24a5ffff 	addiu	a1,a1,-1
64c025e8:	10a00004 	beqz	a1,64c025fc <vsprintf+0x54c>
64c025ec:	24630001 	addiu	v1,v1,1
64c025f0:	80620000 	lb	v0,0(v1)
64c025f4:	1440fffc 	bnez	v0,64c025e8 <vsprintf+0x538>
64c025f8:	24a5ffff 	addiu	a1,a1,-1
64c025fc:	00643023 	subu	a2,v1,a0
64c02600:	322c0010 	andi	t4,s1,0x10
64c02604:	15800009 	bnez	t4,64c0262c <vsprintf+0x57c>
64c02608:	00d2282a 	slt	a1,a2,s2
64c0260c:	10a00007 	beqz	a1,64c0262c <vsprintf+0x57c>
64c02610:	00000000 	nop
64c02614:	24020020 	li	v0,32
64c02618:	2652ffff 	addiu	s2,s2,-1
64c0261c:	00d2282a 	slt	a1,a2,s2
64c02620:	a2020000 	sb	v0,0(s0)
64c02624:	14a0fffc 	bnez	a1,64c02618 <vsprintf+0x568>
64c02628:	26100001 	addiu	s0,s0,1
64c0262c:	18c00007 	blez	a2,64c0264c <vsprintf+0x59c>
64c02630:	00c01821 	move	v1,a2
64c02634:	90870000 	lbu	a3,0(a0)
64c02638:	2463ffff 	addiu	v1,v1,-1
64c0263c:	a2070000 	sb	a3,0(s0)
64c02640:	24840001 	addiu	a0,a0,1
64c02644:	1460fffb 	bnez	v1,64c02634 <vsprintf+0x584>
64c02648:	26100001 	addiu	s0,s0,1
64c0264c:	10a00006 	beqz	a1,64c02668 <vsprintf+0x5b8>
64c02650:	24030020 	li	v1,32
64c02654:	2652ffff 	addiu	s2,s2,-1
64c02658:	00d2c82a 	slt	t9,a2,s2
64c0265c:	a2030000 	sb	v1,0(s0)
64c02660:	1720fffc 	bnez	t9,64c02654 <vsprintf+0x5a4>
64c02664:	26100001 	addiu	s0,s0,1
64c02668:	8fa80084 	lw	t0,132(sp)
64c0266c:	25080001 	addiu	t0,t0,1
64c02670:	1000fead 	b	64c02128 <vsprintf+0x78>
64c02674:	afa80084 	sw	t0,132(sp)
64c02678:	241fffff 	li	ra,-1
64c0267c:	125f0035 	beq	s2,ra,64c02754 <vsprintf+0x6a4>
64c02680:	26730004 	addiu	s3,s3,4
64c02684:	8e65fffc 	lw	a1,-4(s3)
64c02688:	02002021 	move	a0,s0
64c0268c:	02403821 	move	a3,s2
64c02690:	24060010 	li	a2,16
64c02694:	afac0010 	sw	t4,16(sp)
64c02698:	0d300795 	jal	64c01e54 <number_signed>
64c0269c:	afb10014 	sw	s1,20(sp)
64c026a0:	00408021 	move	s0,v0
64c026a4:	1000fff1 	b	64c0266c <vsprintf+0x5bc>
64c026a8:	8fa80084 	lw	t0,132(sp)
64c026ac:	1000ff33 	b	64c0237c <vsprintf+0x2cc>
64c026b0:	24060008 	li	a2,8
64c026b4:	26730004 	addiu	s3,s3,4
64c026b8:	8e72fffc 	lw	s2,-4(s3)
64c026bc:	02141023 	subu	v0,s0,s4
64c026c0:	25080001 	addiu	t0,t0,1
64c026c4:	ae420000 	sw	v0,0(s2)
64c026c8:	1000fe97 	b	64c02128 <vsprintf+0x78>
64c026cc:	afa80084 	sw	t0,132(sp)
64c026d0:	1000ff2a 	b	64c0237c <vsprintf+0x2cc>
64c026d4:	36310080 	ori	s1,s1,0x80
64c026d8:	1000ff28 	b	64c0237c <vsprintf+0x2cc>
64c026dc:	36310002 	ori	s1,s1,0x2
64c026e0:	32280010 	andi	t0,s1,0x10
64c026e4:	5500000a 	bnezl	t0,64c02710 <vsprintf+0x660>
64c026e8:	26730004 	addiu	s3,s3,4
64c026ec:	2652ffff 	addiu	s2,s2,-1
64c026f0:	5a400007 	blezl	s2,64c02710 <vsprintf+0x660>
64c026f4:	26730004 	addiu	s3,s3,4
64c026f8:	24020020 	li	v0,32
64c026fc:	2652ffff 	addiu	s2,s2,-1
64c02700:	a2020000 	sb	v0,0(s0)
64c02704:	1e40fffd 	bgtz	s2,64c026fc <vsprintf+0x64c>
64c02708:	26100001 	addiu	s0,s0,1
64c0270c:	26730004 	addiu	s3,s3,4
64c02710:	8e71fffc 	lw	s1,-4(s3)
64c02714:	2647ffff 	addiu	a3,s2,-1
64c02718:	a2110000 	sb	s1,0(s0)
64c0271c:	18e0ffd2 	blez	a3,64c02668 <vsprintf+0x5b8>
64c02720:	26100001 	addiu	s0,s0,1
64c02724:	24020020 	li	v0,32
64c02728:	24e7ffff 	addiu	a3,a3,-1
64c0272c:	a2020000 	sb	v0,0(s0)
64c02730:	1ce0fffd 	bgtz	a3,64c02728 <vsprintf+0x678>
64c02734:	26100001 	addiu	s0,s0,1
64c02738:	1000ffcc 	b	64c0266c <vsprintf+0x5bc>
64c0273c:	8fa80084 	lw	t0,132(sp)
64c02740:	24090025 	li	t1,37
64c02744:	a2090000 	sb	t1,0(s0)
64c02748:	8fa80084 	lw	t0,132(sp)
64c0274c:	1000fe74 	b	64c02120 <vsprintf+0x70>
64c02750:	26100001 	addiu	s0,s0,1
64c02754:	24120008 	li	s2,8
64c02758:	8e65fffc 	lw	a1,-4(s3)
64c0275c:	36310001 	ori	s1,s1,0x1
64c02760:	02002021 	move	a0,s0
64c02764:	02403821 	move	a3,s2
64c02768:	1000ffca 	b	64c02694 <vsprintf+0x5e4>
64c0276c:	24060010 	li	a2,16
64c02770:	1000ff0d 	b	64c023a8 <vsprintf+0x2f8>
64c02774:	8e75fffc 	lw	s5,-4(s3)
64c02778:	10400009 	beqz	v0,64c027a0 <vsprintf+0x6f0>
64c0277c:	26730004 	addiu	s3,s3,4
64c02780:	1000ff07 	b	64c023a0 <vsprintf+0x2f0>
64c02784:	8665fffc 	lh	a1,-4(s3)
64c02788:	02403821 	move	a3,s2
64c0278c:	afac0010 	sw	t4,16(sp)
64c02790:	0d300795 	jal	64c01e54 <number_signed>
64c02794:	afb10014 	sw	s1,20(sp)
64c02798:	1000ffc2 	b	64c026a4 <vsprintf+0x5f4>
64c0279c:	00408021 	move	s0,v0
64c027a0:	1000ff01 	b	64c023a8 <vsprintf+0x2f8>
64c027a4:	9675fffc 	lhu	s5,-4(s3)
64c027a8:	1060ff1f 	beqz	v1,64c02428 <vsprintf+0x378>
64c027ac:	316f0020 	andi	t7,t3,0x20
64c027b0:	24e7ffff 	addiu	a3,a3,-1
64c027b4:	1000ff1c 	b	64c02428 <vsprintf+0x378>
64c027b8:	24110020 	li	s1,32
64c027bc:	1000ff21 	b	64c02444 <vsprintf+0x394>
64c027c0:	24e7fffe 	addiu	a3,a3,-2
64c027c4:	240d0030 	li	t5,48
64c027c8:	a0ad0000 	sb	t5,0(a1)
64c027cc:	1000ff3b 	b	64c024bc <vsprintf+0x40c>
64c027d0:	24a50001 	addiu	a1,a1,1
64c027d4:	1000ff7d 	b	64c025cc <vsprintf+0x51c>
64c027d8:	24c435ec 	addiu	a0,a2,13804
64c027dc:	a0b10000 	sb	s1,0(a1)
64c027e0:	91a60021 	lbu	a2,33(t5)
64c027e4:	a0a60001 	sb	a2,1(a1)
64c027e8:	1000ff34 	b	64c024bc <vsprintf+0x40c>
64c027ec:	24a50002 	addiu	a1,a1,2

64c027f0 <strcpy>:
64c027f0:	90a20000 	lbu	v0,0(a1)
64c027f4:	00801821 	move	v1,a0
64c027f8:	10000004 	b	64c0280c <strcpy+0x1c>
64c027fc:	a0820000 	sb	v0,0(a0)
64c02800:	90a20000 	lbu	v0,0(a1)
64c02804:	24840001 	addiu	a0,a0,1
64c02808:	a0820000 	sb	v0,0(a0)
64c0280c:	5440fffc 	bnezl	v0,64c02800 <strcpy+0x10>
64c02810:	24a50001 	addiu	a1,a1,1
64c02814:	03e00008 	jr	ra
64c02818:	00601021 	move	v0,v1
64c0281c:	00000000 	nop

64c02820 <memcpy>:
64c02820:	00801021 	move	v0,a0

64c02824 <__memcpy>:
64c02824:	cca00000 	pref	0x0,0(a1)
64c02828:	cc810000 	pref	0x1,0(a0)
64c0282c:	2cca0004 	sltiu	t2,a2,4
64c02830:	30890003 	andi	t1,a0,0x3
64c02834:	cca00010 	pref	0x0,16(a1)
64c02838:	cc810010 	pref	0x1,16(a0)
64c0283c:	15400066 	bnez	t2,64c029d8 <copy_bytes_checklen>
64c02840:	30a80003 	andi	t0,a1,0x3
64c02844:	cca00020 	pref	0x0,32(a1)
64c02848:	cc810020 	pref	0x1,32(a0)
64c0284c:	15200035 	bnez	t1,64c02924 <dst_unaligned>
64c02850:	00000000 	nop
64c02854:	1500003e 	bnez	t0,64c02950 <src_unaligned_dst_aligned>

64c02858 <both_aligned>:
64c02858:	00064102 	srl	t0,a2,0x4
64c0285c:	11000013 	beqz	t0,64c028ac <cleanup_both_aligned>
64c02860:	30d8000f 	andi	t8,a2,0xf
64c02864:	cca00030 	pref	0x0,48(a1)
64c02868:	cc810030 	pref	0x1,48(a0)
64c0286c:	00000000 	nop
64c02870:	8ca80000 	lw	t0,0(a1)
64c02874:	8ca90004 	lw	t1,4(a1)
64c02878:	8caa0008 	lw	t2,8(a1)
64c0287c:	8cab000c 	lw	t3,12(a1)
64c02880:	ac880000 	sw	t0,0(a0)
64c02884:	ac890004 	sw	t1,4(a0)
64c02888:	ac8a0008 	sw	t2,8(a0)
64c0288c:	ac8b000c 	sw	t3,12(a0)
64c02890:	20c6fff0 	addi	a2,a2,-16
64c02894:	24a50010 	addiu	a1,a1,16
64c02898:	24840010 	addiu	a0,a0,16
64c0289c:	cca00030 	pref	0x0,48(a1)
64c028a0:	cc810030 	pref	0x1,48(a0)
64c028a4:	14d8fff2 	bne	a2,t8,64c02870 <both_aligned+0x18>
64c028a8:	00000000 	nop

64c028ac <cleanup_both_aligned>:
64c028ac:	10c00057 	beqz	a2,64c02a0c <done>
64c028b0:	2cc80008 	sltiu	t0,a2,8
64c028b4:	15000009 	bnez	t0,64c028dc <less_than_2units>
64c028b8:	30d80003 	andi	t8,a2,0x3
64c028bc:	8ca80000 	lw	t0,0(a1)
64c028c0:	8ca90004 	lw	t1,4(a1)
64c028c4:	20c6fff8 	addi	a2,a2,-8
64c028c8:	20a50008 	addi	a1,a1,8
64c028cc:	ac880000 	sw	t0,0(a0)
64c028d0:	ac890004 	sw	t1,4(a0)
64c028d4:	10c0004d 	beqz	a2,64c02a0c <done>
64c028d8:	20840008 	addi	a0,a0,8

64c028dc <less_than_2units>:
64c028dc:	13060040 	beq	t8,a2,64c029e0 <copy_bytes>
64c028e0:	00000000 	nop
64c028e4:	8ca80000 	lw	t0,0(a1)
64c028e8:	24a50004 	addiu	a1,a1,4
64c028ec:	20c6fffc 	addi	a2,a2,-4
64c028f0:	ac880000 	sw	t0,0(a0)
64c028f4:	1706fffb 	bne	t8,a2,64c028e4 <less_than_2units+0x8>
64c028f8:	24840004 	addiu	a0,a0,4
64c028fc:	10c00043 	beqz	a2,64c02a0c <done>
64c02900:	00864820 	add	t1,a0,a2
64c02904:	240a0020 	li	t2,32
64c02908:	0006c0c0 	sll	t8,a2,0x3
64c0290c:	8ca80000 	lw	t0,0(a1)
64c02910:	01585022 	sub	t2,t2,t8
64c02914:	01484004 	sllv	t0,t0,t2
64c02918:	a928ffff 	swl	t0,-1(t1)
64c0291c:	03e00008 	jr	ra
64c02920:	00003021 	move	a2,zero

64c02924 <dst_unaligned>:
64c02924:	98ab0000 	lwr	t3,0(a1)
64c02928:	240a0004 	li	t2,4
64c0292c:	88ab0003 	lwl	t3,3(a1)
64c02930:	01495022 	sub	t2,t2,t1
64c02934:	0109c026 	xor	t8,t0,t1
64c02938:	b88b0000 	swr	t3,0(a0)
64c0293c:	10ca0033 	beq	a2,t2,64c02a0c <done>
64c02940:	00ca3022 	sub	a2,a2,t2
64c02944:	008a2020 	add	a0,a0,t2
64c02948:	1300ffc3 	beqz	t8,64c02858 <both_aligned>
64c0294c:	00aa2820 	add	a1,a1,t2

64c02950 <src_unaligned_dst_aligned>:
64c02950:	00064102 	srl	t0,a2,0x4
64c02954:	cca00030 	pref	0x0,48(a1)
64c02958:	11000014 	beqz	t0,64c029ac <cleanup_src_unaligned>
64c0295c:	30d8000f 	andi	t8,a2,0xf
64c02960:	cc800030 	pref	0x0,48(a0)
64c02964:	98a80000 	lwr	t0,0(a1)
64c02968:	98a90004 	lwr	t1,4(a1)
64c0296c:	20c6fff0 	addi	a2,a2,-16
64c02970:	88a80003 	lwl	t0,3(a1)
64c02974:	88a90007 	lwl	t1,7(a1)
64c02978:	98aa0008 	lwr	t2,8(a1)
64c0297c:	98ab000c 	lwr	t3,12(a1)
64c02980:	88aa000b 	lwl	t2,11(a1)
64c02984:	88ab000f 	lwl	t3,15(a1)
64c02988:	cca00050 	pref	0x0,80(a1)
64c0298c:	20a50010 	addi	a1,a1,16
64c02990:	ac880000 	sw	t0,0(a0)
64c02994:	ac890004 	sw	t1,4(a0)
64c02998:	ac8a0008 	sw	t2,8(a0)
64c0299c:	ac8b000c 	sw	t3,12(a0)
64c029a0:	cc810050 	pref	0x1,80(a0)
64c029a4:	14d8ffef 	bne	a2,t8,64c02964 <src_unaligned_dst_aligned+0x14>
64c029a8:	20840010 	addi	a0,a0,16

64c029ac <cleanup_src_unaligned>:
64c029ac:	10c00017 	beqz	a2,64c02a0c <done>
64c029b0:	30d80003 	andi	t8,a2,0x3
64c029b4:	1306000a 	beq	t8,a2,64c029e0 <copy_bytes>
64c029b8:	00000000 	nop
64c029bc:	98a80000 	lwr	t0,0(a1)
64c029c0:	88a80003 	lwl	t0,3(a1)
64c029c4:	20a50004 	addi	a1,a1,4
64c029c8:	20c6fffc 	addi	a2,a2,-4
64c029cc:	ac880000 	sw	t0,0(a0)
64c029d0:	14d8fffa 	bne	a2,t8,64c029bc <cleanup_src_unaligned+0x10>
64c029d4:	20840004 	addi	a0,a0,4

64c029d8 <copy_bytes_checklen>:
64c029d8:	10c0000c 	beqz	a2,64c02a0c <done>
64c029dc:	00000000 	nop

64c029e0 <copy_bytes>:
64c029e0:	80a80000 	lb	t0,0(a1)
64c029e4:	20c6ffff 	addi	a2,a2,-1
64c029e8:	10c00008 	beqz	a2,64c02a0c <done>
64c029ec:	a0880000 	sb	t0,0(a0)
64c029f0:	80a80001 	lb	t0,1(a1)
64c029f4:	20c6ffff 	addi	a2,a2,-1
64c029f8:	10c00004 	beqz	a2,64c02a0c <done>
64c029fc:	a0880001 	sb	t0,1(a0)
64c02a00:	80a80002 	lb	t0,2(a1)
64c02a04:	20c6ffff 	addi	a2,a2,-1
64c02a08:	a0880002 	sb	t0,2(a0)

64c02a0c <done>:
64c02a0c:	03e00008 	jr	ra
64c02a10:	00000000 	nop
64c02a14:	00000000 	nop
64c02a18:	00000000 	nop
64c02a1c:	00000000 	nop

64c02a20 <memset>:
64c02a20:	10a00004 	beqz	a1,64c02a34 <memset+0x14>
64c02a24:	00801021 	move	v0,a0
64c02a28:	30a500ff 	andi	a1,a1,0xff
64c02a2c:	7ca57a04 	ins	a1,a1,0x8,0x8
64c02a30:	7ca5fc04 	ins	a1,a1,0x10,0x10
64c02a34:	2cc80004 	sltiu	t0,a2,4
64c02a38:	15000039 	bnez	t0,64c02b20 <small_memset>
64c02a3c:	30880003 	andi	t0,a0,0x3
64c02a40:	11000004 	beqz	t0,64c02a54 <memset+0x34>
64c02a44:	2508fffc 	addiu	t0,t0,-4
64c02a48:	b8850000 	swr	a1,0(a0)
64c02a4c:	00882023 	subu	a0,a0,t0
64c02a50:	00c83021 	addu	a2,a2,t0
64c02a54:	34c9003f 	ori	t1,a2,0x3f
64c02a58:	3929003f 	xori	t1,t1,0x3f
64c02a5c:	11200015 	beqz	t1,64c02ab4 <memset_partial>
64c02a60:	30c8003c 	andi	t0,a2,0x3c
64c02a64:	01244821 	addu	t1,t1,a0
64c02a68:	24840040 	addiu	a0,a0,64
64c02a6c:	ac85ffc0 	sw	a1,-64(a0)
64c02a70:	ac85ffc4 	sw	a1,-60(a0)
64c02a74:	ac85ffc8 	sw	a1,-56(a0)
64c02a78:	ac85ffcc 	sw	a1,-52(a0)
64c02a7c:	ac85ffd0 	sw	a1,-48(a0)
64c02a80:	ac85ffd4 	sw	a1,-44(a0)
64c02a84:	ac85ffd8 	sw	a1,-40(a0)
64c02a88:	ac85ffdc 	sw	a1,-36(a0)
64c02a8c:	ac85ffe0 	sw	a1,-32(a0)
64c02a90:	ac85ffe4 	sw	a1,-28(a0)
64c02a94:	ac85ffe8 	sw	a1,-24(a0)
64c02a98:	ac85ffec 	sw	a1,-20(a0)
64c02a9c:	ac85fff0 	sw	a1,-16(a0)
64c02aa0:	ac85fff4 	sw	a1,-12(a0)
64c02aa4:	ac85fff8 	sw	a1,-8(a0)
64c02aa8:	ac85fffc 	sw	a1,-4(a0)
64c02aac:	1524ffee 	bne	t1,a0,64c02a68 <memset+0x48>
64c02ab0:	00000000 	nop

64c02ab4 <memset_partial>:
64c02ab4:	3c0964c0 	lui	t1,0x64c0
64c02ab8:	25292b08 	addiu	t1,t1,11016
64c02abc:	01284823 	subu	t1,t1,t0
64c02ac0:	01200008 	jr	t1
64c02ac4:	00882021 	addu	a0,a0,t0
64c02ac8:	ac85ffc0 	sw	a1,-64(a0)
64c02acc:	ac85ffc4 	sw	a1,-60(a0)
64c02ad0:	ac85ffc8 	sw	a1,-56(a0)
64c02ad4:	ac85ffcc 	sw	a1,-52(a0)
64c02ad8:	ac85ffd0 	sw	a1,-48(a0)
64c02adc:	ac85ffd4 	sw	a1,-44(a0)
64c02ae0:	ac85ffd8 	sw	a1,-40(a0)
64c02ae4:	ac85ffdc 	sw	a1,-36(a0)
64c02ae8:	ac85ffe0 	sw	a1,-32(a0)
64c02aec:	ac85ffe4 	sw	a1,-28(a0)
64c02af0:	ac85ffe8 	sw	a1,-24(a0)
64c02af4:	ac85ffec 	sw	a1,-20(a0)
64c02af8:	ac85fff0 	sw	a1,-16(a0)
64c02afc:	ac85fff4 	sw	a1,-12(a0)
64c02b00:	ac85fff8 	sw	a1,-8(a0)
64c02b04:	ac85fffc 	sw	a1,-4(a0)
64c02b08:	30c60003 	andi	a2,a2,0x3
64c02b0c:	10c00002 	beqz	a2,64c02b18 <memset_partial+0x64>
64c02b10:	00862021 	addu	a0,a0,a2
64c02b14:	a885ffff 	swl	a1,-1(a0)
64c02b18:	03e00008 	jr	ra
64c02b1c:	00003021 	move	a2,zero

64c02b20 <small_memset>:
64c02b20:	10c00004 	beqz	a2,64c02b34 <small_memset+0x14>
64c02b24:	00864821 	addu	t1,a0,a2
64c02b28:	24840001 	addiu	a0,a0,1
64c02b2c:	1524fffe 	bne	t1,a0,64c02b28 <small_memset+0x8>
64c02b30:	a085ffff 	sb	a1,-1(a0)
64c02b34:	03e00008 	jr	ra
64c02b38:	00003021 	move	a2,zero
64c02b3c:	00000000 	nop

64c02b40 <gui_screen_update>:
64c02b40:	3c030003 	lui	v1,0x3
64c02b44:	3463003c 	ori	v1,v1,0x3c
64c02b48:	0000000c 	syscall	# syscall 0x0003003c gui_screen_update

64c02b4c <gui_wm_default_callback>:
64c02b4c:	3c030003 	lui	v1,0x3
64c02b50:	34630040 	ori	v1,v1,0x40
64c02b54:	0000000c 	syscall	# syscall 0x00030040 gui_wm_default_callback

64c02b58 <gui_wm_create_window>:
64c02b58:	3c030003 	lui	v1,0x3
64c02b5c:	34630048 	ori	v1,v1,0x48
64c02b60:	0000000c 	syscall	# syscall 0x00030048 gui_wm_create_window

64c02b64 <gui_wm_set_focus>:
64c02b64:	3c030003 	lui	v1,0x3
64c02b68:	3463004a 	ori	v1,v1,0x4a
64c02b6c:	0000000c 	syscall	# syscall 0x0003004a gui_wm_set_focus

64c02b70 <gui_wm_delete_window>:
64c02b70:	3c030003 	lui	v1,0x3
64c02b74:	3463004b 	ori	v1,v1,0x4b
64c02b78:	0000000c 	syscall	# syscall 0x0003004b gui_wm_delete_window

64c02b7c <gui_wm_set_size>:
64c02b7c:	3c030003 	lui	v1,0x3
64c02b80:	34630050 	ori	v1,v1,0x50
64c02b84:	0000000c 	syscall	# syscall 0x00030050 gui_wm_set_size

64c02b88 <gui_dc_get>:
64c02b88:	3c030003 	lui	v1,0x3
64c02b8c:	34630056 	ori	v1,v1,0x56
64c02b90:	0000000c 	syscall	# syscall 0x00030056 gui_dc_get

64c02b94 <set_config>:
64c02b94:	3c030011 	lui	v1,0x11
64c02b98:	34630001 	ori	v1,v1,0x1
64c02b9c:	0000000c 	syscall	# syscall 0x00110001 set_config
64c02ba0:	00000000 	nop

64c02ba4 <get_config>:
64c02ba4:	3c030011 	lui	v1,0x11
64c02ba8:	0000000c 	syscall	# syscall 0x00110000 get_config
64c02bac:	00000000 	nop

64c02bb0 <sync_config>:
64c02bb0:	3c030011 	lui	v1,0x11
64c02bb4:	34630006 	ori	v1,v1,0x6
64c02bb8:	0000000c 	syscall	# syscall 0x00110006 sync_config
64c02bbc:	00000000 	nop

64c02bc0 <os_sched_lock>:
64c02bc0:	3c030001 	lui	v1,0x1
64c02bc4:	34630002 	ori	v1,v1,0x2
64c02bc8:	0000000c 	syscall	# syscall 0x00010002 OSSchedLock

64c02bcc <os_sched_unlock>:
64c02bcc:	3c030001 	lui	v1,0x1
64c02bd0:	34630003 	ori	v1,v1,0x3
64c02bd4:	0000000c 	syscall	# syscall 0x00010003 OSSchedUnlock

64c02bd8 <printf>:
64c02bd8:	3c030001 	lui	v1,0x1
64c02bdc:	34630032 	ori	v1,v1,0x32
64c02be0:	0000000c 	syscall	# syscall 0x00010032 printf

64c02be4 <dlopen>:
64c02be4:	3c030001 	lui	v1,0x1
64c02be8:	3463006c 	ori	v1,v1,0x6c
64c02bec:	0000000c 	syscall	# syscall 0x0001006c dlopen

64c02bf0 <dlclose>:
64c02bf0:	3c030001 	lui	v1,0x1
64c02bf4:	3463006d 	ori	v1,v1,0x6d
64c02bf8:	0000000c 	syscall	# syscall 0x0001006d dlclose

64c02bfc <os_cpu_store_sr>:
64c02bfc:	3c030002 	lui	v1,0x2
64c02c00:	34630001 	ori	v1,v1,0x1
64c02c04:	0000000c 	syscall	# syscall 0x00020001 os_cpu_store_sr

64c02c08 <os_cpu_save_sr>:
64c02c08:	3c030002 	lui	v1,0x2
64c02c0c:	0000000c 	syscall	# syscall 0x00020000 os_cpu_save_sr

64c02c10 <s_clk_domain>:
64c02c10:	00000000 00000014                       ........

64c02c18 <__func__.0>:
64c02c18:	6e69616d 00000000                       main....

64c02c20 <__func__.1>:
64c02c20:	62696c5f 696e695f 00000074              _lib_init...

64c02c2c <__func__.2>:
64c02c2c:	696e695f 00000074                       _init...

64c02c34 <__func__.5>:
64c02c34:	6563735f 635f656e 65736f6c 6568745f     _scene_close_the
64c02c44:	0000656d                                me..

64c02c48 <__func__.6>:
64c02c48:	6563735f 705f656e 5f636f72 00737973     _scene_proc_sys.

64c02c58 <__func__.0>:
64c02c58:	696c6163 74617262 5f6e6f69 6e656373     calibration_scen
64c02c68:	00000065                                e...

64c02c6c <__func__.1>:
64c02c6c:	6563735f 695f656e 0074696e              _scene_init.

64c02c78 <__func__.2>:
64c02c78:	6563735f 6f5f656e 5f6e6570 6d656874     _scene_open_them
64c02c88:	00000065 606569ae 606569ad 606569ac     e....ie`.ie`.ie`

64c02c98 <__func__.3>:
64c02c98:	6c61635f 61726269 6e6f6974 6f72705f     _calibration_pro
64c02ca8:	00000063                                c...

64c02cac <__func__.5>:
64c02cac:	696c6163 74617262 5f6e6f69 6e65706f     calibration_open
64c02cbc:	00000000                                ....

64c02cc0 <__func__.2>:
64c02cc0:	696c6163 74617262 5f6e6f69 73726966     calibration_firs
64c02cd0:	6f705f74 00746e69                       t_point.

64c02cd8 <__func__.1>:
64c02cd8:	696c6163 74617262 5f6e6f69 6f636573     calibration_seco
64c02ce8:	705f646e 746e696f 00000000              nd_point....

64c02cf4 <__func__.0>:
64c02cf4:	696c6163 74617262 5f6e6f69 72696874     calibration_thir
64c02d04:	6f705f64 00746e69                       d_point.

64c02d0c <__func__.3>:
64c02d0c:	696c6163 74617262 5f6e6f69 64616572     calibration_read
64c02d1c:	6364615f 00000000                       _adc....

64c02d24 <__func__.4>:
64c02d24:	696c6163 74617262 5f6e6f69 72617473     calibration_star
64c02d34:	00000074 64c016dc 64c0172c 64c0173c     t......d,..d<..d
64c02d44:	64c016f0 64c016dc 64c016e0 64c016e0     ...d...d...d...d
64c02d54:	64c016dc 64c0170c 64c0171c              ...d...d...d

64c02d60 <__FUNCTION__.1>:
64c02d60:	636f7270 5f737365 72617473 00000074     process_start...

64c02d70 <__FUNCTION__.0>:
64c02d70:	74735f5f 00747261 64c021f8 64c02168     __start..!.dh!.d
64c02d80:	64c02168 64c021f0 64c02168 64c02168     h!.d.!.dh!.dh!.d
64c02d90:	64c02168 64c02168 64c02168 64c02168     h!.dh!.dh!.dh!.d
64c02da0:	64c02168 64c021e8 64c02168 64c021e0     h!.d.!.dh!.d.!.d
64c02db0:	64c02168 64c02168 64c02164 64c02740     h!.dh!.dd!.d@'.d
64c02dc0:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02dd0:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02de0:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02df0:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02e00:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02e10:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02e20:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02e30:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02e40:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02e50:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02e60:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02e70:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02e80:	64c02268 64c02268 64c02374 64c02268     h".dh".dt#.dh".d
64c02e90:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02ea0:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02eb0:	64c02268 64c026e0 64c026d8 64c02268     h".d.&.d.&.dh".d
64c02ec0:	64c02268 64c02268 64c02268 64c026d8     h".dh".dh".d.&.d
64c02ed0:	64c02268 64c02268 64c02268 64c02268     h".dh".dh".dh".d
64c02ee0:	64c026b4 64c026ac 64c02678 64c02268     .&.d.&.dx&.dh".d
64c02ef0:	64c02268 64c025bc 64c02268 64c026d0     h".d.%.dh".d.&.d
64c02f00:	64c02268 64c02268 64c02378 2e697567     h".dh".dx#.dgui.
64c02f10:	00006f73 746e6d2f 7369642f 6c2f616b     so../mnt/diska/l
64c02f20:	732f6269 656c7974 006f732e 6f637061     ib/style.so.apco
64c02f30:	6769666e 006f732e 746e6d2f 7369642f     nfig.so./mnt/dis
64c02f40:	6c2f616b 612f6269 696c7070 6f732e62     ka/lib/applib.so
64c02f50:	00000000 746e6d2f 7369642f 6c2f616b     ..../mnt/diska/l
64c02f60:	632f6269 6f6d6d6f 2f69756e 6d6d6f63     ib/commonui/comm
64c02f70:	69756e6f 006f732e 252f7325 74732e73     onui.so.%s/%s.st
64c02f80:	00000079 6d6d6f63 69756e6f 00000000     y...commonui....
64c02f90:	696c6163 74617262 00000000 4f525245     calibrat....ERRO
64c02fa0:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
64c02fb0:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
64c02fc0:	206e6570 6c797473 6f732e65 72726520     pen style.so err
64c02fd0:	0a0a2021 00000000 696c6163 74617262     ! ......calibrat
64c02fe0:	5f6e6f69 6e69616d 0000632e 4f525245     ion_main.c..ERRO
64c02ff0:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
64c03000:	252d6425 64252c73 2d73252c 70202d2d     %d-%s,%d,%s--- p
64c03010:	7265776f 69206e6f 2074696e 6f727265     oweron init erro
64c03020:	0a0a2172 00000000 4f525245 72652852     r!......ERROR(er
64c03030:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
64c03040:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
64c03050:	2e697567 65206f73 20217272 00000a0a     gui.so err! ....
64c03060:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
64c03070:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
64c03080:	6f202d2d 206e6570 6d6d6f63 69756e6f     -- open commonui
64c03090:	206f732e 21727265 000a0a20 4f525245     .so err! ...ERRO
64c030a0:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
64c030b0:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
64c030c0:	206e6570 6f637061 6769666e 206f732e     pen apconfig.so 
64c030d0:	21727265 000a0a20 4f525245 72652852     err! ...ERROR(er
64c030e0:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
64c030f0:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
64c03100:	6c707061 732e6269 7265206f 0a202172     applib.so err! .
64c03110:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
64c03120:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
64c03130:	2d73252c 6f202d2d 206e6570 6e65706f     ,%s--- open open
64c03140:	7974735f 665f656c 20656c69 21727265     _style_file err!
64c03150:	000a0a20 4f525245 72652852 3d6f6e72      ...ERROR(errno=
64c03160:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
64c03170:	2d73252c 63202d2d 65736f6c 6d6f6320     ,%s--- close com
64c03180:	206e6f6d 74636970 20657275 6f736572     mon picture reso
64c03190:	65637275 72726520 0a21726f 00000000     urce error!.....
64c031a0:	696c6163 74617262 5f6e6f69 6e656373     calibration_scen
64c031b0:	00632e65 4f525245 72652852 3d6f6e72     e.c.ERROR(errno=
64c031c0:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
64c031d0:	2d73252c 63202d2d 65736f6c 70706120     ,%s--- close app
64c031e0:	63697020 65727574 73657220 6372756f      picture resourc
64c031f0:	72652065 21726f72 0000000a 4f525245     e error!....ERRO
64c03200:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
64c03210:	252d6425 64252c73 2d73252c 4d202d2d     %d-%s,%d,%s--- M
64c03220:	535f4753 415f5445 465f5050 4745524f     SG_SET_APP_FOREG
64c03230:	4e554f52 00000a44 4f525245 72652852     ROUND...ERROR(er
64c03240:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
64c03250:	64252c73 2d73252c 4d202d2d 535f4753     s,%d,%s--- MSG_S
64c03260:	415f5445 465f5050 4745524f 4e554f52     ET_APP_FOREGROUN
64c03270:	59535f44 000a434e 252f7325 65722e73     D_SYNC..%s/%s.re
64c03280:	00000073 4f525245 72652852 3d6f6e72     s...ERROR(errno=
64c03290:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
64c032a0:	2d73252c 6f202d2d 206e6570 66207325     ,%s--- open %s f
64c032b0:	656c6961 000a2164 4f525245 72652852     ailed!..ERROR(er
64c032c0:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
64c032d0:	64252c73 2d73252c 73202d2d 656e6563     s,%d,%s--- scene
64c032e0:	696e6920 72652074 21726f72 00000a0a      init error!....
64c032f0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
64c03300:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
64c03310:	6c202d2d 5f64616f 6e656373 61662065     -- load_scene fa
64c03320:	0a0a6c69 0000000a 6d5f6762 63697375     il......bg_music
64c03330:	6e69622e 00000000 4f525245 72652852     .bin....ERROR(er
64c03340:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
64c03350:	64252c73 2d73252c 0a202d2d 00000000     s,%d,%s--- .....
64c03360:	435f5054 42494c41 49544152 465f4e4f     TP_CALIBRATION_F
64c03370:	0047414c 4f525245 72652852 3d6f6e72     LAG.ERROR(errno=
64c03380:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
64c03390:	2d73252c 74202d2d 61632070 7262696c     ,%s--- tp calibr
64c033a0:	6f697461 6166206e 64656c69 00000a21     ation failed!...
64c033b0:	7665642f 0070742f 4f525245 72652852     /dev/tp.ERROR(er
64c033c0:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
64c033d0:	64252c73 2d73252c 4f202d2d 206e6570     s,%d,%s--- Open 
64c033e0:	63756f74 61702068 6c656e6e 69616620     touch pannel fai
64c033f0:	000a216c 5f767264 635f706f 62696c61     l!..drv_op_calib
64c03400:	69746172 632e6e6f 00000000 4f525245     ration.c....ERRO
64c03410:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
64c03420:	252d6425 64252c73 2d73252c 54202d2d     %d-%s,%d,%s--- T
64c03430:	6863756f 6e615020 206c656e 6e207369     ouch Pannel is n
64c03440:	6520746f 74736978 00000a21 4f525245     ot exist!...ERRO
64c03450:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
64c03460:	252d6425 64252c73 2d73252c 47202d2d     %d-%s,%d,%s--- G
64c03470:	61207465 6c6f7362 20657475 726f6f63     et absolute coor
64c03480:	616e6964 66206574 216c6961 0000000a     dinate fail!....
64c03490:	6967616d 61635f63 7262696c 6f697461     magic_calibratio
64c034a0:	68635f6e 006b6365 435f5054 42494c41     n_check.TP_CALIB
64c034b0:	49544152 495f4e4f 004f464e 4f525245     RATION_INFO.ERRO
64c034c0:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
64c034d0:	252d6425 64252c73 2d73252c 54202d2d     %d-%s,%d,%s--- T
64c034e0:	5f4f4950 5f544553 5f464552 4e494f50     PIO_SET_REF_POIN
64c034f0:	61662054 0a216c69 00000000 6362696c     T fail!.....libc
64c03500:	2e73665f 00006f73 6362696c 2e73665f     _fs.so..libc_fs.
64c03510:	6f206f73 206e6570 6f727265 00000a72     so open error...
64c03520:	6f727265 25202172 64252c73 b7dece3a     error! %s,%d:...
64c03530:	b5d2d5a8 697028bd 253d3d64 c4b52964     .....(pid==%d)..
64c03540:	ccb3f8bd b9b9e1bd 000ae5cc 6f727265     ............erro
64c03550:	25202172 64252c73 b3f8bd3a bdb4b4cc     r! %s,%d:.......
64c03560:	b0a7caa8 727265dc 253d6f6e 00000a64     .....errno=%d...
64c03570:	6f727265 25202172 64252c73 b4d1d23a     error! %s,%d:...
64c03580:	cfbdb5ef d6b3cdb5 b5d6b3a7 b4eed7c4     ................
64c03590:	b3f8bdf3 0afdcacc 00000000 33323130     ............0123
64c035a0:	37363534 62613938 66656463 6a696867     456789abcdefghij
64c035b0:	6e6d6c6b 7271706f 76757473 7a797877     klmnopqrstuvwxyz
64c035c0:	00000000 33323130 37363534 42413938     ....0123456789AB
64c035d0:	46454443 4a494847 4e4d4c4b 5251504f     CDEFGHIJKLMNOPQR
64c035e0:	56555453 5a595857 00000000 4c554e3c     STUVWXYZ....<NUL
64c035f0:	                                         L>.

Disassembly of section .fini:

64c035f4 <_fini>:
64c035f4:	27bdffe0 	addiu	sp,sp,-32
64c035f8:	afbf0014 	sw	ra,20(sp)
64c035fc:	0d300640 	jal	64c01900 <__do_global_dtors_aux>
64c03600:	00000000 	nop
64c03604:	8fbf0014 	lw	ra,20(sp)
64c03608:	27bd0020 	addiu	sp,sp,32
64c0360c:	03e00008 	jr	ra
64c03610:	00000000 	nop
