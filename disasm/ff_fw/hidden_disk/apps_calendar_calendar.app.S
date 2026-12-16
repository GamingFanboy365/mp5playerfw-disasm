# apps_calendar_calendar.app
# sha256 cf0efc8b24204a95d9af0edbca313f27af2dec2134e90bca55830fe95f35a893
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0x65c05a38
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  65c00000  65c00000  00000080  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         00007ed3  65c00020  65c00020  000000a0  2**5
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  65c07ef4  65c07ef4  00007f74  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        00000008  65c08000  65c08000  00007f94  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  65c08008  65c08008  00007f9c  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         00000a54  65c08014  65c08014  00007fa8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .bss          0000022c  65c08a68  65c08a68  000089fc  2**2
#                   ALLOC
#   7 .reginfo      00000018  00000000  00000000  000089fc  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   8 .pdr          00001620  00000000  00000000  00008a14  2**2
#                   CONTENTS, READONLY
#   9 .mdebug.abi32 00000000  00000000  00000000  0000a034  2**0
#                   CONTENTS, READONLY
#  10 .debug_abbrev 000012b8  00000000  00000000  0000a034  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_info   00006871  00000000  00000000  0000b2ec  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_line   00001a3f  00000000  00000000  00011b5d  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_frame  0000071c  00000000  00000000  0001359c  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_pubnames 000005f9  00000000  00000000  00013cb8  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_aranges 00000230  00000000  00000000  000142b8  2**3
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .debug_ranges 00000220  00000000  00000000  000144e8  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  17 .debug_str    00002d40  00000000  00000000  00014708  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  18 .comment      00000285  00000000  00000000  00017448  2**0
#                   CONTENTS, READONLY



Disassembly of section .init:

65c00000 <_init>:
65c00000:	27bdffe0 	addiu	sp,sp,-32
65c00004:	afbf0014 	sw	ra,20(sp)
65c00008:	0d70170f 	jal	65c05c3c <__do_global_ctors_aux>
65c0000c:	00000000 	nop
65c00010:	8fbf0014 	lw	ra,20(sp)
65c00014:	27bd0020 	addiu	sp,sp,32
65c00018:	03e00008 	jr	ra
65c0001c:	00000000 	nop

Disassembly of section .text:

65c00020 <_lib_deinit>:
65c00020:	27bdffe8 	addiu	sp,sp,-24
65c00024:	afb00010 	sw	s0,16(sp)
65c00028:	afbf0014 	sw	ra,20(sp)
65c0002c:	00808021 	move	s0,a0
65c00030:	8c840010 	lw	a0,16(a0)
65c00034:	14800015 	bnez	a0,65c0008c <_lib_deinit+0x6c>
65c00038:	00000000 	nop
65c0003c:	8e040014 	lw	a0,20(s0)
65c00040:	14800017 	bnez	a0,65c000a0 <_lib_deinit+0x80>
65c00044:	00000000 	nop
65c00048:	8e04000c 	lw	a0,12(s0)
65c0004c:	14800019 	bnez	a0,65c000b4 <_lib_deinit+0x94>
65c00050:	00000000 	nop
65c00054:	8e040000 	lw	a0,0(s0)
65c00058:	1480001b 	bnez	a0,65c000c8 <_lib_deinit+0xa8>
65c0005c:	00000000 	nop
65c00060:	8e040004 	lw	a0,4(s0)
65c00064:	1480001d 	bnez	a0,65c000dc <_lib_deinit+0xbc>
65c00068:	00000000 	nop
65c0006c:	8e040008 	lw	a0,8(s0)
65c00070:	1480001f 	bnez	a0,65c000f0 <_lib_deinit+0xd0>
65c00074:	00000000 	nop
65c00078:	8fbf0014 	lw	ra,20(sp)
65c0007c:	8fb00010 	lw	s0,16(sp)
65c00080:	24020001 	li	v0,1
65c00084:	03e00008 	jr	ra
65c00088:	27bd0018 	addiu	sp,sp,24
65c0008c:	0d701b12 	jal	65c06c48 <dlclose>
65c00090:	00000000 	nop
65c00094:	8e040014 	lw	a0,20(s0)
65c00098:	1080ffeb 	beqz	a0,65c00048 <_lib_deinit+0x28>
65c0009c:	ae000010 	sw	zero,16(s0)
65c000a0:	0d701b12 	jal	65c06c48 <dlclose>
65c000a4:	00000000 	nop
65c000a8:	8e04000c 	lw	a0,12(s0)
65c000ac:	1080ffe9 	beqz	a0,65c00054 <_lib_deinit+0x34>
65c000b0:	ae000014 	sw	zero,20(s0)
65c000b4:	0d701b12 	jal	65c06c48 <dlclose>
65c000b8:	00000000 	nop
65c000bc:	8e040000 	lw	a0,0(s0)
65c000c0:	1080ffe7 	beqz	a0,65c00060 <_lib_deinit+0x40>
65c000c4:	ae00000c 	sw	zero,12(s0)
65c000c8:	0d701b12 	jal	65c06c48 <dlclose>
65c000cc:	00000000 	nop
65c000d0:	8e040004 	lw	a0,4(s0)
65c000d4:	1080ffe5 	beqz	a0,65c0006c <_lib_deinit+0x4c>
65c000d8:	ae000000 	sw	zero,0(s0)
65c000dc:	0d701b12 	jal	65c06c48 <dlclose>
65c000e0:	00000000 	nop
65c000e4:	8e040008 	lw	a0,8(s0)
65c000e8:	1080ffe3 	beqz	a0,65c00078 <_lib_deinit+0x58>
65c000ec:	ae000004 	sw	zero,4(s0)
65c000f0:	0d701b12 	jal	65c06c48 <dlclose>
65c000f4:	00000000 	nop
65c000f8:	ae000008 	sw	zero,8(s0)
65c000fc:	8fbf0014 	lw	ra,20(sp)
65c00100:	8fb00010 	lw	s0,16(sp)
65c00104:	24020001 	li	v0,1
65c00108:	03e00008 	jr	ra
65c0010c:	27bd0018 	addiu	sp,sp,24

65c00110 <main>:
65c00110:	27bdfbb8 	addiu	sp,sp,-1096
65c00114:	afb10434 	sw	s1,1076(sp)
65c00118:	00808821 	move	s1,a0
65c0011c:	3c0465c0 	lui	a0,0x65c0
65c00120:	afb00430 	sw	s0,1072(sp)
65c00124:	2484708c 	addiu	a0,a0,28812
65c00128:	00a08021 	move	s0,a1
65c0012c:	24050001 	li	a1,1
65c00130:	afb40440 	sw	s4,1088(sp)
65c00134:	afbf0444 	sw	ra,1092(sp)
65c00138:	afb3043c 	sw	s3,1084(sp)
65c0013c:	0d701b0f 	jal	65c06c3c <dlopen>
65c00140:	afb20438 	sw	s2,1080(sp)
65c00144:	afa20018 	sw	v0,24(sp)
65c00148:	10400084 	beqz	v0,65c0035c <main+0x24c>
65c0014c:	27b40018 	addiu	s4,sp,24
65c00150:	3c0265c0 	lui	v0,0x65c0
65c00154:	244470a8 	addiu	a0,v0,28840
65c00158:	0d701b0f 	jal	65c06c3c <dlopen>
65c0015c:	24050001 	li	a1,1
65c00160:	10400054 	beqz	v0,65c002b4 <main+0x1a4>
65c00164:	afa2001c 	sw	v0,28(sp)
65c00168:	3c0565c0 	lui	a1,0x65c0
65c0016c:	24a470cc 	addiu	a0,a1,28876
65c00170:	0d701b0f 	jal	65c06c3c <dlopen>
65c00174:	24050001 	li	a1,1
65c00178:	10400090 	beqz	v0,65c003bc <main+0x2ac>
65c0017c:	afa20020 	sw	v0,32(sp)
65c00180:	3c0b65c0 	lui	t3,0x65c0
65c00184:	256470e8 	addiu	a0,t3,28904
65c00188:	0d701b0f 	jal	65c06c3c <dlopen>
65c0018c:	24050001 	li	a1,1
65c00190:	10400096 	beqz	v0,65c003ec <main+0x2dc>
65c00194:	afa20024 	sw	v0,36(sp)
65c00198:	3c0e65c0 	lui	t6,0x65c0
65c0019c:	25c470f0 	addiu	a0,t6,28912
65c001a0:	0d701b0f 	jal	65c06c3c <dlopen>
65c001a4:	24050001 	li	a1,1
65c001a8:	10400078 	beqz	v0,65c0038c <main+0x27c>
65c001ac:	afa20028 	sw	v0,40(sp)
65c001b0:	3c1965c0 	lui	t9,0x65c0
65c001b4:	27247108 	addiu	a0,t9,28936
65c001b8:	0d701b0f 	jal	65c06c3c <dlopen>
65c001bc:	24050001 	li	a1,1
65c001c0:	10400096 	beqz	v0,65c0041c <main+0x30c>
65c001c4:	afa2002c 	sw	v0,44(sp)
65c001c8:	02002821 	move	a1,s0
65c001cc:	00003021 	move	a2,zero
65c001d0:	0d7015bb 	jal	65c056ec <applib_init>
65c001d4:	02202021 	move	a0,s1
65c001d8:	3c0965c0 	lui	t1,0x65c0
65c001dc:	25326c68 	addiu	s2,t1,27752
65c001e0:	0d7015a9 	jal	65c056a4 <sys_pm_set_clk_domain>
65c001e4:	02402021 	move	a0,s2
65c001e8:	0d7015af 	jal	65c056bc <sys_get_common_theme_res_dir>
65c001ec:	3c1365c1 	lui	s3,0x65c1
65c001f0:	3c0665c0 	lui	a2,0x65c0
65c001f4:	24d07114 	addiu	s0,a2,28948
65c001f8:	27b10030 	addiu	s1,sp,48
65c001fc:	3c0565c0 	lui	a1,0x65c0
65c00200:	24a77120 	addiu	a3,a1,28960
65c00204:	00403021 	move	a2,v0
65c00208:	02002821 	move	a1,s0
65c0020c:	0d701761 	jal	65c05d84 <sprintf>
65c00210:	02202021 	move	a0,s1
65c00214:	0d7015a2 	jal	65c05688 <open_style_file>
65c00218:	02202021 	move	a0,s1
65c0021c:	0d701612 	jal	65c05848 <sys_get_app_theme_res_dir>
65c00220:	ae628c40 	sw	v0,-29632(s3)
65c00224:	3c0865c0 	lui	t0,0x65c0
65c00228:	02002821 	move	a1,s0
65c0022c:	00403021 	move	a2,v0
65c00230:	2507712c 	addiu	a3,t0,28972
65c00234:	0d701761 	jal	65c05d84 <sprintf>
65c00238:	02202021 	move	a0,s1
65c0023c:	0d7015a2 	jal	65c05688 <open_style_file>
65c00240:	02202021 	move	a0,s1
65c00244:	3c1065c1 	lui	s0,0x65c1
65c00248:	00002021 	move	a0,zero
65c0024c:	0d7007b8 	jal	65c01ee0 <calendar_scene>
65c00250:	ae028c44 	sw	v0,-29628(s0)
65c00254:	0d701592 	jal	65c05648 <close_style_file>
65c00258:	8e648c40 	lw	a0,-29632(s3)
65c0025c:	0d701592 	jal	65c05648 <close_style_file>
65c00260:	8e048c44 	lw	a0,-29628(s0)
65c00264:	0d7015ac 	jal	65c056b0 <sys_pm_clear_clk_domain>
65c00268:	02402021 	move	a0,s2
65c0026c:	0d7015be 	jal	65c056f8 <applib_quit>
65c00270:	00000000 	nop
65c00274:	0d700008 	jal	65c00020 <_lib_deinit>
65c00278:	02802021 	move	a0,s4
65c0027c:	1440002f 	bnez	v0,65c0033c <main+0x22c>
65c00280:	8fbf0444 	lw	ra,1092(sp)
65c00284:	0d701735 	jal	65c05cd4 <__errno>
65c00288:	00000000 	nop
65c0028c:	0d70172c 	jal	65c05cb0 <getpid>
65c00290:	0040a021 	move	s4,v0
65c00294:	3c0b65c0 	lui	t3,0x65c0
65c00298:	3c0a65c0 	lui	t2,0x65c0
65c0029c:	8e850000 	lw	a1,0(s4)
65c002a0:	25647138 	addiu	a0,t3,28984
65c002a4:	00403021 	move	a2,v0
65c002a8:	25477170 	addiu	a3,t2,29040
65c002ac:	1000001d 	b	65c00324 <main+0x214>
65c002b0:	240300c2 	li	v1,194
65c002b4:	0d701735 	jal	65c05cd4 <__errno>
65c002b8:	00000000 	nop
65c002bc:	0d70172c 	jal	65c05cb0 <getpid>
65c002c0:	00408821 	move	s1,v0
65c002c4:	3c0665c0 	lui	a2,0x65c0
65c002c8:	3c0865c0 	lui	t0,0x65c0
65c002cc:	8e250000 	lw	a1,0(s1)
65c002d0:	24c47180 	addiu	a0,a2,29056
65c002d4:	25077170 	addiu	a3,t0,29040
65c002d8:	00403021 	move	a2,v0
65c002dc:	2403004c 	li	v1,76
65c002e0:	3c0265c0 	lui	v0,0x65c0
65c002e4:	afa30010 	sw	v1,16(sp)
65c002e8:	24436c78 	addiu	v1,v0,27768
65c002ec:	0d701b06 	jal	65c06c18 <printf>
65c002f0:	afa30014 	sw	v1,20(sp)
65c002f4:	0d700008 	jal	65c00020 <_lib_deinit>
65c002f8:	02802021 	move	a0,s4
65c002fc:	0d701735 	jal	65c05cd4 <__errno>
65c00300:	3c1465c0 	lui	s4,0x65c0
65c00304:	0d70172c 	jal	65c05cb0 <getpid>
65c00308:	00409021 	move	s2,v0
65c0030c:	3c0765c0 	lui	a3,0x65c0
65c00310:	8e450000 	lw	a1,0(s2)
65c00314:	24e471c0 	addiu	a0,a3,29120
65c00318:	00403021 	move	a2,v0
65c0031c:	26877170 	addiu	a3,s4,29040
65c00320:	240300a7 	li	v1,167
65c00324:	3c0d65c0 	lui	t5,0x65c0
65c00328:	25ac6c70 	addiu	t4,t5,27760
65c0032c:	afa30010 	sw	v1,16(sp)
65c00330:	0d701b06 	jal	65c06c18 <printf>
65c00334:	afac0014 	sw	t4,20(sp)
65c00338:	8fbf0444 	lw	ra,1092(sp)
65c0033c:	8fb40440 	lw	s4,1088(sp)
65c00340:	8fb3043c 	lw	s3,1084(sp)
65c00344:	8fb20438 	lw	s2,1080(sp)
65c00348:	8fb10434 	lw	s1,1076(sp)
65c0034c:	8fb00430 	lw	s0,1072(sp)
65c00350:	00001021 	move	v0,zero
65c00354:	03e00008 	jr	ra
65c00358:	27bd0448 	addiu	sp,sp,1096
65c0035c:	0d701735 	jal	65c05cd4 <__errno>
65c00360:	00000000 	nop
65c00364:	0d70172c 	jal	65c05cb0 <getpid>
65c00368:	00408021 	move	s0,v0
65c0036c:	3c0365c0 	lui	v1,0x65c0
65c00370:	3c0765c0 	lui	a3,0x65c0
65c00374:	8e050000 	lw	a1,0(s0)
65c00378:	246471f8 	addiu	a0,v1,29176
65c0037c:	00403021 	move	a2,v0
65c00380:	24e77170 	addiu	a3,a3,29040
65c00384:	1000ffd6 	b	65c002e0 <main+0x1d0>
65c00388:	24030045 	li	v1,69
65c0038c:	0d701735 	jal	65c05cd4 <__errno>
65c00390:	00000000 	nop
65c00394:	0d70172c 	jal	65c05cb0 <getpid>
65c00398:	00408021 	move	s0,v0
65c0039c:	3c1865c0 	lui	t8,0x65c0
65c003a0:	3c0f65c0 	lui	t7,0x65c0
65c003a4:	8e050000 	lw	a1,0(s0)
65c003a8:	27047230 	addiu	a0,t8,29232
65c003ac:	00403021 	move	a2,v0
65c003b0:	25e77170 	addiu	a3,t7,29040
65c003b4:	1000ffca 	b	65c002e0 <main+0x1d0>
65c003b8:	24030061 	li	v1,97
65c003bc:	0d701735 	jal	65c05cd4 <__errno>
65c003c0:	00000000 	nop
65c003c4:	0d70172c 	jal	65c05cb0 <getpid>
65c003c8:	00409021 	move	s2,v0
65c003cc:	3c0a65c0 	lui	t2,0x65c0
65c003d0:	3c0965c0 	lui	t1,0x65c0
65c003d4:	8e450000 	lw	a1,0(s2)
65c003d8:	2544726c 	addiu	a0,t2,29292
65c003dc:	00403021 	move	a2,v0
65c003e0:	25277170 	addiu	a3,t1,29040
65c003e4:	1000ffbe 	b	65c002e0 <main+0x1d0>
65c003e8:	24030053 	li	v1,83
65c003ec:	0d701735 	jal	65c05cd4 <__errno>
65c003f0:	00000000 	nop
65c003f4:	0d70172c 	jal	65c05cb0 <getpid>
65c003f8:	00409821 	move	s3,v0
65c003fc:	3c0d65c0 	lui	t5,0x65c0
65c00400:	3c0c65c0 	lui	t4,0x65c0
65c00404:	8e650000 	lw	a1,0(s3)
65c00408:	25a472a8 	addiu	a0,t5,29352
65c0040c:	00403021 	move	a2,v0
65c00410:	25877170 	addiu	a3,t4,29040
65c00414:	1000ffb2 	b	65c002e0 <main+0x1d0>
65c00418:	2403005a 	li	v1,90
65c0041c:	0d701735 	jal	65c05cd4 <__errno>
65c00420:	00000000 	nop
65c00424:	0d70172c 	jal	65c05cb0 <getpid>
65c00428:	00408821 	move	s1,v0
65c0042c:	3c0465c0 	lui	a0,0x65c0
65c00430:	3c1f65c0 	lui	ra,0x65c0
65c00434:	8e250000 	lw	a1,0(s1)
65c00438:	248472e0 	addiu	a0,a0,29408
65c0043c:	00403021 	move	a2,v0
65c00440:	27e77170 	addiu	a3,ra,29040
65c00444:	1000ffa6 	b	65c002e0 <main+0x1d0>
65c00448:	24030068 	li	v1,104

65c0044c <get_date_panes_coordinate>:
65c0044c:	3c1965c1 	lui	t9,0x65c1
65c00450:	8f2b8bd0 	lw	t3,-29744(t9)
65c00454:	3c1865c1 	lui	t8,0x65c1
65c00458:	8d620090 	lw	v0,144(t3)
65c0045c:	270b8c50 	addiu	t3,t8,-29616
65c00460:	804f000c 	lb	t7,12(v0)
65c00464:	9047000b 	lbu	a3,11(v0)
65c00468:	804c0010 	lb	t4,16(v0)
65c0046c:	804e000a 	lb	t6,10(v0)
65c00470:	804d000e 	lb	t5,14(v0)
65c00474:	90480009 	lbu	t0,9(v0)
65c00478:	9049000d 	lbu	t1,13(v0)
65c0047c:	904a000f 	lbu	t2,15(v0)
65c00480:	000f2200 	sll	a0,t7,0x8
65c00484:	00872025 	or	a0,a0,a3
65c00488:	000e2a00 	sll	a1,t6,0x8
65c0048c:	000d1a00 	sll	v1,t5,0x8
65c00490:	000c3200 	sll	a2,t4,0x8
65c00494:	00a82825 	or	a1,a1,t0
65c00498:	00691825 	or	v1,v1,t1
65c0049c:	00ca3025 	or	a2,a2,t2
65c004a0:	00801021 	move	v0,a0
65c004a4:	24070005 	li	a3,5
65c004a8:	24e7ffff 	addiu	a3,a3,-1
65c004ac:	ad620000 	sw	v0,0(t3)
65c004b0:	256b0004 	addiu	t3,t3,4
65c004b4:	04e1fffc 	bgez	a3,65c004a8 <get_date_panes_coordinate+0x5c>
65c004b8:	00461021 	addu	v0,v0,a2
65c004bc:	3c0a65c1 	lui	t2,0x65c1
65c004c0:	25428c6c 	addiu	v0,t2,-29588
65c004c4:	00a03821 	move	a3,a1
65c004c8:	24080006 	li	t0,6
65c004cc:	2508ffff 	addiu	t0,t0,-1
65c004d0:	ac470000 	sw	a3,0(v0)
65c004d4:	24420004 	addiu	v0,v0,4
65c004d8:	0501fffc 	bgez	t0,65c004cc <get_date_panes_coordinate+0x80>
65c004dc:	00e33821 	addu	a3,a3,v1
65c004e0:	3c0965c1 	lui	t1,0x65c1
65c004e4:	252c8a80 	addiu	t4,t1,-30080
65c004e8:	00005821 	move	t3,zero
65c004ec:	000b70c0 	sll	t6,t3,0x3
65c004f0:	01cb6823 	subu	t5,t6,t3
65c004f4:	000d40c0 	sll	t0,t5,0x3
65c004f8:	010c3821 	addu	a3,t0,t4
65c004fc:	00865021 	addu	t2,a0,a2
65c00500:	00a04021 	move	t0,a1
65c00504:	24090006 	li	t1,6
65c00508:	01031021 	addu	v0,t0,v1
65c0050c:	2529ffff 	addiu	t1,t1,-1
65c00510:	a4e80000 	sh	t0,0(a3)
65c00514:	a4e40002 	sh	a0,2(a3)
65c00518:	a4e20004 	sh	v0,4(a3)
65c0051c:	a4ea0006 	sh	t2,6(a3)
65c00520:	00404021 	move	t0,v0
65c00524:	0521fff8 	bgez	t1,65c00508 <get_date_panes_coordinate+0xbc>
65c00528:	24e70008 	addiu	a3,a3,8
65c0052c:	256b0001 	addiu	t3,t3,1
65c00530:	29670006 	slti	a3,t3,6
65c00534:	14e0ffed 	bnez	a3,65c004ec <get_date_panes_coordinate+0xa0>
65c00538:	00862021 	addu	a0,a0,a2
65c0053c:	03e00008 	jr	ra
65c00540:	24020001 	li	v0,1

65c00544 <calendar_tp_mamage>:
65c00544:	27bdffe0 	addiu	sp,sp,-32
65c00548:	afbf001c 	sw	ra,28(sp)
65c0054c:	afb20018 	sw	s2,24(sp)
65c00550:	afb10014 	sw	s1,20(sp)
65c00554:	afb00010 	sw	s0,16(sp)
65c00558:	8ca30008 	lw	v1,8(a1)
65c0055c:	24040001 	li	a0,1
65c00560:	50640038 	beql	v1,a0,65c00644 <calendar_tp_mamage+0x100>
65c00564:	8fbf001c 	lw	ra,28(sp)
65c00568:	5060000a 	beqzl	v1,65c00594 <calendar_tp_mamage+0x50>
65c0056c:	8ca60000 	lw	a2,0(a1)
65c00570:	24020002 	li	v0,2
65c00574:	5062005b 	beql	v1,v0,65c006e4 <calendar_tp_mamage+0x1a0>
65c00578:	8ca30000 	lw	v1,0(a1)
65c0057c:	8fbf001c 	lw	ra,28(sp)
65c00580:	8fb20018 	lw	s2,24(sp)
65c00584:	8fb10014 	lw	s1,20(sp)
65c00588:	8fb00010 	lw	s0,16(sp)
65c0058c:	03e00008 	jr	ra
65c00590:	27bd0020 	addiu	sp,sp,32
65c00594:	3c0365c1 	lui	v1,0x65c1
65c00598:	ac648a70 	sw	a0,-30096(v1)
65c0059c:	28c700c8 	slti	a3,a2,200
65c005a0:	3c0465c1 	lui	a0,0x65c1
65c005a4:	10e00032 	beqz	a3,65c00670 <calendar_tp_mamage+0x12c>
65c005a8:	ac868a74 	sw	a2,-30092(a0)
65c005ac:	28cb0224 	slti	t3,a2,548
65c005b0:	15600008 	bnez	t3,65c005d4 <calendar_tp_mamage+0x90>
65c005b4:	28cf010e 	slti	t7,a2,270
65c005b8:	8ca30004 	lw	v1,4(a1)
65c005bc:	286c0054 	slti	t4,v1,84
65c005c0:	15800004 	bnez	t4,65c005d4 <calendar_tp_mamage+0x90>
65c005c4:	28cd0252 	slti	t5,a2,594
65c005c8:	15a00069 	bnez	t5,65c00770 <calendar_tp_mamage+0x22c>
65c005cc:	286e0084 	slti	t6,v1,132
65c005d0:	28cf010e 	slti	t7,a2,270
65c005d4:	15e00008 	bnez	t7,65c005f8 <calendar_tp_mamage+0xb4>
65c005d8:	28d80191 	slti	t8,a2,401
65c005dc:	8ca30004 	lw	v1,4(a1)
65c005e0:	2870005e 	slti	s0,v1,94
65c005e4:	16000004 	bnez	s0,65c005f8 <calendar_tp_mamage+0xb4>
65c005e8:	28d1017b 	slti	s1,a2,379
65c005ec:	16200065 	bnez	s1,65c00784 <calendar_tp_mamage+0x240>
65c005f0:	2872007d 	slti	s2,v1,125
65c005f4:	28d80191 	slti	t8,a2,401
65c005f8:	17000028 	bnez	t8,65c0069c <calendar_tp_mamage+0x158>
65c005fc:	28c701da 	slti	a3,a2,474
65c00600:	8ca30004 	lw	v1,4(a1)
65c00604:	2879005e 	slti	t9,v1,94
65c00608:	17200024 	bnez	t9,65c0069c <calendar_tp_mamage+0x158>
65c0060c:	28df01c4 	slti	ra,a2,452
65c00610:	13e00022 	beqz	ra,65c0069c <calendar_tp_mamage+0x158>
65c00614:	2862007d 	slti	v0,v1,125
65c00618:	10400020 	beqz	v0,65c0069c <calendar_tp_mamage+0x158>
65c0061c:	24040400 	li	a0,1024
65c00620:	3c0665c1 	lui	a2,0x65c1
65c00624:	3c052000 	lui	a1,0x2000
65c00628:	acc08a6c 	sw	zero,-30100(a2)
65c0062c:	8fbf001c 	lw	ra,28(sp)
65c00630:	8fb20018 	lw	s2,24(sp)
65c00634:	8fb10014 	lw	s1,20(sp)
65c00638:	8fb00010 	lw	s0,16(sp)
65c0063c:	09701ae8 	j	65c06ba0 <gui_wm_send_key_message>
65c00640:	27bd0020 	addiu	sp,sp,32
65c00644:	8fb20018 	lw	s2,24(sp)
65c00648:	8fb10014 	lw	s1,20(sp)
65c0064c:	8fb00010 	lw	s0,16(sp)
65c00650:	3c0b65c1 	lui	t3,0x65c1
65c00654:	3c0a65c1 	lui	t2,0x65c1
65c00658:	3c0565c1 	lui	a1,0x65c1
65c0065c:	27bd0020 	addiu	sp,sp,32
65c00660:	ad608a70 	sw	zero,-30096(t3)
65c00664:	ad408a74 	sw	zero,-30092(t2)
65c00668:	03e00008 	jr	ra
65c0066c:	aca08a78 	sw	zero,-30088(a1)
65c00670:	8ca30004 	lw	v1,4(a1)
65c00674:	28680054 	slti	t0,v1,84
65c00678:	1500ffcd 	bnez	t0,65c005b0 <calendar_tp_mamage+0x6c>
65c0067c:	28cb0224 	slti	t3,a2,548
65c00680:	28c900f6 	slti	t1,a2,246
65c00684:	1120ffca 	beqz	t1,65c005b0 <calendar_tp_mamage+0x6c>
65c00688:	286a0084 	slti	t2,v1,132
65c0068c:	1140ffc8 	beqz	t2,65c005b0 <calendar_tp_mamage+0x6c>
65c00690:	24040100 	li	a0,256
65c00694:	1000ffe5 	b	65c0062c <calendar_tp_mamage+0xe8>
65c00698:	3c052000 	lui	a1,0x2000
65c0069c:	14e0ffb8 	bnez	a3,65c00580 <calendar_tp_mamage+0x3c>
65c006a0:	8fbf001c 	lw	ra,28(sp)
65c006a4:	8ca50004 	lw	a1,4(a1)
65c006a8:	28a4005e 	slti	a0,a1,94
65c006ac:	1480ffb5 	bnez	a0,65c00584 <calendar_tp_mamage+0x40>
65c006b0:	8fb20018 	lw	s2,24(sp)
65c006b4:	28c3020d 	slti	v1,a2,525
65c006b8:	1060ffb3 	beqz	v1,65c00588 <calendar_tp_mamage+0x44>
65c006bc:	8fb10014 	lw	s1,20(sp)
65c006c0:	28a8007d 	slti	t0,a1,125
65c006c4:	1100ffb1 	beqz	t0,65c0058c <calendar_tp_mamage+0x48>
65c006c8:	8fb00010 	lw	s0,16(sp)
65c006cc:	24030002 	li	v1,2
65c006d0:	3c0965c1 	lui	t1,0x65c1
65c006d4:	24040400 	li	a0,1024
65c006d8:	3c052000 	lui	a1,0x2000
65c006dc:	1000ffd7 	b	65c0063c <calendar_tp_mamage+0xf8>
65c006e0:	ad238a6c 	sw	v1,-30100(t1)
65c006e4:	0460ffa6 	bltz	v1,65c00580 <calendar_tp_mamage+0x3c>
65c006e8:	8fbf001c 	lw	ra,28(sp)
65c006ec:	8ca50004 	lw	a1,4(a1)
65c006f0:	28ac00ce 	slti	t4,a1,206
65c006f4:	1580ffa3 	bnez	t4,65c00584 <calendar_tp_mamage+0x40>
65c006f8:	8fb20018 	lw	s2,24(sp)
65c006fc:	286d0191 	slti	t5,v1,401
65c00700:	11a0ffa1 	beqz	t5,65c00588 <calendar_tp_mamage+0x44>
65c00704:	8fb10014 	lw	s1,20(sp)
65c00708:	28ae01e1 	slti	t6,a1,481
65c0070c:	11c0ff9f 	beqz	t6,65c0058c <calendar_tp_mamage+0x48>
65c00710:	8fb00010 	lw	s0,16(sp)
65c00714:	3c1165c1 	lui	s1,0x65c1
65c00718:	8e268a70 	lw	a2,-30096(s1)
65c0071c:	3c1065c1 	lui	s0,0x65c1
65c00720:	14c4ff98 	bne	a2,a0,65c00584 <calendar_tp_mamage+0x40>
65c00724:	ae038a78 	sw	v1,-30088(s0)
65c00728:	3c1265c1 	lui	s2,0x65c1
65c0072c:	8e448a74 	lw	a0,-30092(s2)
65c00730:	0064c023 	subu	t8,v1,a0
65c00734:	2b0f003d 	slti	t7,t8,61
65c00738:	11e0001a 	beqz	t7,65c007a4 <calendar_tp_mamage+0x260>
65c0073c:	0083f823 	subu	ra,a0,v1
65c00740:	2bf9003d 	slti	t9,ra,61
65c00744:	1720ff8e 	bnez	t9,65c00580 <calendar_tp_mamage+0x3c>
65c00748:	8fbf001c 	lw	ra,28(sp)
65c0074c:	24040100 	li	a0,256
65c00750:	3c0265c1 	lui	v0,0x65c1
65c00754:	3c052000 	lui	a1,0x2000
65c00758:	0d701ae8 	jal	65c06ba0 <gui_wm_send_key_message>
65c0075c:	ac468a6c 	sw	a2,-30100(v0)
65c00760:	ae208a70 	sw	zero,-30096(s1)
65c00764:	ae408a74 	sw	zero,-30092(s2)
65c00768:	1000ff84 	b	65c0057c <calendar_tp_mamage+0x38>
65c0076c:	ae008a78 	sw	zero,-30088(s0)
65c00770:	11c0ff98 	beqz	t6,65c005d4 <calendar_tp_mamage+0x90>
65c00774:	28cf010e 	slti	t7,a2,270
65c00778:	24040200 	li	a0,512
65c0077c:	1000ffab 	b	65c0062c <calendar_tp_mamage+0xe8>
65c00780:	3c052000 	lui	a1,0x2000
65c00784:	1240ff9c 	beqz	s2,65c005f8 <calendar_tp_mamage+0xb4>
65c00788:	28d80191 	slti	t8,a2,401
65c0078c:	24030001 	li	v1,1
65c00790:	3c0965c1 	lui	t1,0x65c1
65c00794:	24040400 	li	a0,1024
65c00798:	3c052000 	lui	a1,0x2000
65c0079c:	1000ffa3 	b	65c0062c <calendar_tp_mamage+0xe8>
65c007a0:	ad238a6c 	sw	v1,-30100(t1)
65c007a4:	1000ffea 	b	65c00750 <calendar_tp_mamage+0x20c>
65c007a8:	24040200 	li	a0,512

65c007ac <_daysInMonth_Internal>:
65c007ac:	3c0765c0 	lui	a3,0x65c0
65c007b0:	24e66dd8 	addiu	a2,a3,28120
65c007b4:	00051840 	sll	v1,a1,0x1
65c007b8:	24020002 	li	v0,2
65c007bc:	00664021 	addu	t0,v1,a2
65c007c0:	10a20004 	beq	a1,v0,65c007d4 <_daysInMonth_Internal+0x28>
65c007c4:	30860003 	andi	a2,a0,0x3
65c007c8:	85070000 	lh	a3,0(t0)
65c007cc:	03e00008 	jr	ra
65c007d0:	00e01021 	move	v0,a3
65c007d4:	3c0b51eb 	lui	t3,0x51eb
65c007d8:	3569851f 	ori	t1,t3,0x851f
65c007dc:	00890018 	mult	a0,t1
65c007e0:	2407001d 	li	a3,29
65c007e4:	00002810 	mfhi	a1
65c007e8:	00005010 	mfhi	t2
65c007ec:	00051143 	sra	v0,a1,0x5
65c007f0:	000a49c3 	sra	t1,t2,0x7
65c007f4:	14c00007 	bnez	a2,65c00814 <_daysInMonth_Internal+0x68>
65c007f8:	00042fc3 	sra	a1,a0,0x1f
65c007fc:	00457823 	subu	t7,v0,a1
65c00800:	240e0064 	li	t6,100
65c00804:	71ee6802 	mul	t5,t7,t6
65c00808:	008d6023 	subu	t4,a0,t5
65c0080c:	1580ffef 	bnez	t4,65c007cc <_daysInMonth_Internal+0x20>
65c00810:	00000000 	nop
65c00814:	01251023 	subu	v0,t1,a1
65c00818:	24060190 	li	a2,400
65c0081c:	7046c802 	mul	t9,v0,a2
65c00820:	0099c023 	subu	t8,a0,t9
65c00824:	5700ffe9 	bnezl	t8,65c007cc <_daysInMonth_Internal+0x20>
65c00828:	85070000 	lh	a3,0(t0)
65c0082c:	03e00008 	jr	ra
65c00830:	00e01021 	move	v0,a3

65c00834 <_onKeyPrevDay>:
65c00834:	27bdffe8 	addiu	sp,sp,-24
65c00838:	afb00010 	sw	s0,16(sp)
65c0083c:	afbf0014 	sw	ra,20(sp)
65c00840:	3c1065c1 	lui	s0,0x65c1
65c00844:	8e038c8c 	lw	v1,-29556(s0)
65c00848:	3c0665c1 	lui	a2,0x65c1
65c0084c:	2462ffff 	addiu	v0,v1,-1
65c00850:	18400005 	blez	v0,65c00868 <_onKeyPrevDay+0x34>
65c00854:	ae028c8c 	sw	v0,-29556(s0)
65c00858:	8fbf0014 	lw	ra,20(sp)
65c0085c:	8fb00010 	lw	s0,16(sp)
65c00860:	03e00008 	jr	ra
65c00864:	27bd0018 	addiu	sp,sp,24
65c00868:	8cc48c4c 	lw	a0,-29620(a2)
65c0086c:	2485ffff 	addiu	a1,a0,-1
65c00870:	18a0000a 	blez	a1,65c0089c <_onKeyPrevDay+0x68>
65c00874:	3c0765c1 	lui	a3,0x65c1
65c00878:	3c0765c1 	lui	a3,0x65c1
65c0087c:	8ce48c90 	lw	a0,-29552(a3)
65c00880:	0d7001eb 	jal	65c007ac <_daysInMonth_Internal>
65c00884:	acc58c4c 	sw	a1,-29620(a2)
65c00888:	ae028c8c 	sw	v0,-29556(s0)
65c0088c:	8fbf0014 	lw	ra,20(sp)
65c00890:	8fb00010 	lw	s0,16(sp)
65c00894:	03e00008 	jr	ra
65c00898:	27bd0018 	addiu	sp,sp,24
65c0089c:	8ce98c90 	lw	t1,-29552(a3)
65c008a0:	2405000c 	li	a1,12
65c008a4:	2524ffff 	addiu	a0,t1,-1
65c008a8:	288807b2 	slti	t0,a0,1970
65c008ac:	11000002 	beqz	t0,65c008b8 <_onKeyPrevDay+0x84>
65c008b0:	acc58c4c 	sw	a1,-29620(a2)
65c008b4:	24040834 	li	a0,2100
65c008b8:	0d7001eb 	jal	65c007ac <_daysInMonth_Internal>
65c008bc:	ace48c90 	sw	a0,-29552(a3)
65c008c0:	1000fff2 	b	65c0088c <_onKeyPrevDay+0x58>
65c008c4:	ae028c8c 	sw	v0,-29556(s0)

65c008c8 <_onKeyNextDay>:
65c008c8:	27bdffd0 	addiu	sp,sp,-48
65c008cc:	afb50024 	sw	s5,36(sp)
65c008d0:	afb40020 	sw	s4,32(sp)
65c008d4:	afb3001c 	sw	s3,28(sp)
65c008d8:	afb00010 	sw	s0,16(sp)
65c008dc:	afbf0028 	sw	ra,40(sp)
65c008e0:	afb20018 	sw	s2,24(sp)
65c008e4:	afb10014 	sw	s1,20(sp)
65c008e8:	3c1365c1 	lui	s3,0x65c1
65c008ec:	8e638c8c 	lw	v1,-29556(s3)
65c008f0:	3c1565c1 	lui	s5,0x65c1
65c008f4:	3c1465c1 	lui	s4,0x65c1
65c008f8:	8e918c4c 	lw	s1,-29620(s4)
65c008fc:	8eb28c90 	lw	s2,-29552(s5)
65c00900:	24700001 	addiu	s0,v1,1
65c00904:	02202821 	move	a1,s1
65c00908:	ae708c8c 	sw	s0,-29556(s3)
65c0090c:	0d7001eb 	jal	65c007ac <_daysInMonth_Internal>
65c00910:	02402021 	move	a0,s2
65c00914:	26310001 	addiu	s1,s1,1
65c00918:	0050102a 	slt	v0,v0,s0
65c0091c:	24050001 	li	a1,1
65c00920:	10400009 	beqz	v0,65c00948 <_onKeyNextDay+0x80>
65c00924:	2a23000d 	slti	v1,s1,13
65c00928:	26440001 	addiu	a0,s2,1
65c0092c:	28820835 	slti	v0,a0,2101
65c00930:	1460000e 	bnez	v1,65c0096c <_onKeyNextDay+0xa4>
65c00934:	ae658c8c 	sw	a1,-29556(s3)
65c00938:	14400016 	bnez	v0,65c00994 <_onKeyNextDay+0xcc>
65c0093c:	ae858c4c 	sw	a1,-29620(s4)
65c00940:	240407b2 	li	a0,1970
65c00944:	aea48c90 	sw	a0,-29552(s5)
65c00948:	8fbf0028 	lw	ra,40(sp)
65c0094c:	8fb50024 	lw	s5,36(sp)
65c00950:	8fb40020 	lw	s4,32(sp)
65c00954:	8fb3001c 	lw	s3,28(sp)
65c00958:	8fb20018 	lw	s2,24(sp)
65c0095c:	8fb10014 	lw	s1,20(sp)
65c00960:	8fb00010 	lw	s0,16(sp)
65c00964:	03e00008 	jr	ra
65c00968:	27bd0030 	addiu	sp,sp,48
65c0096c:	ae918c4c 	sw	s1,-29620(s4)
65c00970:	8fbf0028 	lw	ra,40(sp)
65c00974:	8fb50024 	lw	s5,36(sp)
65c00978:	8fb40020 	lw	s4,32(sp)
65c0097c:	8fb3001c 	lw	s3,28(sp)
65c00980:	8fb20018 	lw	s2,24(sp)
65c00984:	8fb10014 	lw	s1,20(sp)
65c00988:	8fb00010 	lw	s0,16(sp)
65c0098c:	03e00008 	jr	ra
65c00990:	27bd0030 	addiu	sp,sp,48
65c00994:	aea48c90 	sw	a0,-29552(s5)
65c00998:	8fbf0028 	lw	ra,40(sp)
65c0099c:	8fb50024 	lw	s5,36(sp)
65c009a0:	8fb40020 	lw	s4,32(sp)
65c009a4:	8fb3001c 	lw	s3,28(sp)
65c009a8:	8fb20018 	lw	s2,24(sp)
65c009ac:	8fb10014 	lw	s1,20(sp)
65c009b0:	8fb00010 	lw	s0,16(sp)
65c009b4:	03e00008 	jr	ra
65c009b8:	27bd0030 	addiu	sp,sp,48

65c009bc <calendar_key_mamage>:
65c009bc:	27bdffe0 	addiu	sp,sp,-32
65c009c0:	afb20018 	sw	s2,24(sp)
65c009c4:	afbf001c 	sw	ra,28(sp)
65c009c8:	afb10014 	sw	s1,20(sp)
65c009cc:	afb00010 	sw	s0,16(sp)
65c009d0:	8ca20000 	lw	v0,0(a1)
65c009d4:	8ca30004 	lw	v1,4(a1)
65c009d8:	3c051000 	lui	a1,0x1000
65c009dc:	00431825 	or	v1,v0,v1
65c009e0:	34a20080 	ori	v0,a1,0x80
65c009e4:	10620030 	beq	v1,v0,65c00aa8 <calendar_key_mamage+0xec>
65c009e8:	00809021 	move	s2,a0
65c009ec:	0043302b 	sltu	a2,v0,v1
65c009f0:	54c00011 	bnezl	a2,65c00a38 <calendar_key_mamage+0x7c>
65c009f4:	3c062000 	lui	a2,0x2000
65c009f8:	3c040800 	lui	a0,0x800
65c009fc:	34820100 	ori	v0,a0,0x100
65c00a00:	1062005b 	beq	v1,v0,65c00b70 <calendar_key_mamage+0x1b4>
65c00a04:	0043382b 	sltu	a3,v0,v1
65c00a08:	14e00020 	bnez	a3,65c00a8c <calendar_key_mamage+0xd0>
65c00a0c:	34a20010 	ori	v0,a1,0x10
65c00a10:	34820020 	ori	v0,a0,0x20
65c00a14:	106200b0 	beq	v1,v0,65c00cd8 <calendar_key_mamage+0x31c>
65c00a18:	0043282b 	sltu	a1,v0,v1
65c00a1c:	10a000a1 	beqz	a1,65c00ca4 <calendar_key_mamage+0x2e8>
65c00a20:	34880010 	ori	t0,a0,0x10
65c00a24:	34890040 	ori	t1,a0,0x40
65c00a28:	10690051 	beq	v1,t1,65c00b70 <calendar_key_mamage+0x1b4>
65c00a2c:	34820080 	ori	v0,a0,0x80
65c00a30:	1000001b 	b	65c00aa0 <calendar_key_mamage+0xe4>
65c00a34:	00000000 	nop
65c00a38:	34c20040 	ori	v0,a2,0x40
65c00a3c:	1062004c 	beq	v1,v0,65c00b70 <calendar_key_mamage+0x1b4>
65c00a40:	0043582b 	sltu	t3,v0,v1
65c00a44:	1560002d 	bnez	t3,65c00afc <calendar_key_mamage+0x140>
65c00a48:	34c20100 	ori	v0,a2,0x100
65c00a4c:	34a20200 	ori	v0,a1,0x200
65c00a50:	10620015 	beq	v1,v0,65c00aa8 <calendar_key_mamage+0xec>
65c00a54:	0043602b 	sltu	t4,v0,v1
65c00a58:	51800043 	beqzl	t4,65c00b68 <calendar_key_mamage+0x1ac>
65c00a5c:	34a20100 	ori	v0,a1,0x100
65c00a60:	34cd0010 	ori	t5,a2,0x10
65c00a64:	106d0091 	beq	v1,t5,65c00cac <calendar_key_mamage+0x2f0>
65c00a68:	34ce0020 	ori	t6,a2,0x20
65c00a6c:	106e009b 	beq	v1,t6,65c00cdc <calendar_key_mamage+0x320>
65c00a70:	3c0d65c1 	lui	t5,0x65c1
65c00a74:	8fbf001c 	lw	ra,28(sp)
65c00a78:	8fb20018 	lw	s2,24(sp)
65c00a7c:	8fb10014 	lw	s1,20(sp)
65c00a80:	8fb00010 	lw	s0,16(sp)
65c00a84:	03e00008 	jr	ra
65c00a88:	27bd0020 	addiu	sp,sp,32
65c00a8c:	10620087 	beq	v1,v0,65c00cac <calendar_key_mamage+0x2f0>
65c00a90:	0043502b 	sltu	t2,v0,v1
65c00a94:	55400032 	bnezl	t2,65c00b60 <calendar_key_mamage+0x1a4>
65c00a98:	34a40020 	ori	a0,a1,0x20
65c00a9c:	34820200 	ori	v0,a0,0x200
65c00aa0:	1462fff5 	bne	v1,v0,65c00a78 <calendar_key_mamage+0xbc>
65c00aa4:	8fbf001c 	lw	ra,28(sp)
65c00aa8:	3c1865c1 	lui	t8,0x65c1
65c00aac:	8f048a6c 	lw	a0,-30100(t8)
65c00ab0:	24110001 	li	s1,1
65c00ab4:	10910043 	beq	a0,s1,65c00bc4 <calendar_key_mamage+0x208>
65c00ab8:	28990002 	slti	t9,a0,2
65c00abc:	17200069 	bnez	t9,65c00c64 <calendar_key_mamage+0x2a8>
65c00ac0:	241f0002 	li	ra,2
65c00ac4:	149fffec 	bne	a0,ra,65c00a78 <calendar_key_mamage+0xbc>
65c00ac8:	8fbf001c 	lw	ra,28(sp)
65c00acc:	3c0565c1 	lui	a1,0x65c1
65c00ad0:	8caa8c90 	lw	t2,-29552(a1)
65c00ad4:	25440001 	addiu	a0,t2,1
65c00ad8:	28860835 	slti	a2,a0,2101
65c00adc:	50c00001 	beqzl	a2,65c00ae4 <calendar_key_mamage+0x128>
65c00ae0:	240407b2 	li	a0,1970
65c00ae4:	3c0b65c1 	lui	t3,0x65c1
65c00ae8:	aca48c90 	sw	a0,-29552(a1)
65c00aec:	0d7001eb 	jal	65c007ac <_daysInMonth_Internal>
65c00af0:	8d658c4c 	lw	a1,-29620(t3)
65c00af4:	1000004e 	b	65c00c30 <calendar_key_mamage+0x274>
65c00af8:	3c0e65c1 	lui	t6,0x65c1
65c00afc:	1062001c 	beq	v1,v0,65c00b70 <calendar_key_mamage+0x1b4>
65c00b00:	0043782b 	sltu	t7,v0,v1
65c00b04:	51e0ffe6 	beqzl	t7,65c00aa0 <calendar_key_mamage+0xe4>
65c00b08:	34c20080 	ori	v0,a2,0x80
65c00b0c:	34d00200 	ori	s0,a2,0x200
65c00b10:	1070ffe5 	beq	v1,s0,65c00aa8 <calendar_key_mamage+0xec>
65c00b14:	34d10400 	ori	s1,a2,0x400
65c00b18:	1471ffd7 	bne	v1,s1,65c00a78 <calendar_key_mamage+0xbc>
65c00b1c:	8fbf001c 	lw	ra,28(sp)
65c00b20:	3c0565c1 	lui	a1,0x65c1
65c00b24:	8cb28a6c 	lw	s2,-30100(a1)
65c00b28:	26420001 	addiu	v0,s2,1
65c00b2c:	04420001 	bltzl	v0,65c00b34 <calendar_key_mamage+0x178>
65c00b30:	24020002 	li	v0,2
65c00b34:	aca28a6c 	sw	v0,-30100(a1)
65c00b38:	8cb88a6c 	lw	t8,-30100(a1)
65c00b3c:	8fbf001c 	lw	ra,28(sp)
65c00b40:	2b190003 	slti	t9,t8,3
65c00b44:	0019c00a 	movz	t8,zero,t9
65c00b48:	8fb20018 	lw	s2,24(sp)
65c00b4c:	8fb10014 	lw	s1,20(sp)
65c00b50:	8fb00010 	lw	s0,16(sp)
65c00b54:	27bd0020 	addiu	sp,sp,32
65c00b58:	09700a87 	j	65c02a1c <drawDateBar>
65c00b5c:	acb88a6c 	sw	t8,-30100(a1)
65c00b60:	1064005d 	beq	v1,a0,65c00cd8 <calendar_key_mamage+0x31c>
65c00b64:	34a20040 	ori	v0,a1,0x40
65c00b68:	1462ffc3 	bne	v1,v0,65c00a78 <calendar_key_mamage+0xbc>
65c00b6c:	8fbf001c 	lw	ra,28(sp)
65c00b70:	3c0365c1 	lui	v1,0x65c1
65c00b74:	8c648a6c 	lw	a0,-30100(v1)
65c00b78:	241f0001 	li	ra,1
65c00b7c:	109f0022 	beq	a0,ra,65c00c08 <calendar_key_mamage+0x24c>
65c00b80:	28820002 	slti	v0,a0,2
65c00b84:	1440005f 	bnez	v0,65c00d04 <calendar_key_mamage+0x348>
65c00b88:	24060002 	li	a2,2
65c00b8c:	1486ffba 	bne	a0,a2,65c00a78 <calendar_key_mamage+0xbc>
65c00b90:	8fbf001c 	lw	ra,28(sp)
65c00b94:	3c0565c1 	lui	a1,0x65c1
65c00b98:	8cac8c90 	lw	t4,-29552(a1)
65c00b9c:	2584ffff 	addiu	a0,t4,-1
65c00ba0:	288b07b2 	slti	t3,a0,1970
65c00ba4:	55600001 	bnezl	t3,65c00bac <calendar_key_mamage+0x1f0>
65c00ba8:	24040834 	li	a0,2100
65c00bac:	3c0d65c1 	lui	t5,0x65c1
65c00bb0:	aca48c90 	sw	a0,-29552(a1)
65c00bb4:	0d7001eb 	jal	65c007ac <_daysInMonth_Internal>
65c00bb8:	8da58c4c 	lw	a1,-29620(t5)
65c00bbc:	1000001c 	b	65c00c30 <calendar_key_mamage+0x274>
65c00bc0:	3c0e65c1 	lui	t6,0x65c1
65c00bc4:	3c0665c1 	lui	a2,0x65c1
65c00bc8:	8cc28c4c 	lw	v0,-29620(a2)
65c00bcc:	24450001 	addiu	a1,v0,1
65c00bd0:	28a3000d 	slti	v1,a1,13
65c00bd4:	1460002e 	bnez	v1,65c00c90 <calendar_key_mamage+0x2d4>
65c00bd8:	3c0765c1 	lui	a3,0x65c1
65c00bdc:	8ce98c90 	lw	t1,-29552(a3)
65c00be0:	24050001 	li	a1,1
65c00be4:	25240001 	addiu	a0,t1,1
65c00be8:	28880835 	slti	t0,a0,2101
65c00bec:	15000002 	bnez	t0,65c00bf8 <calendar_key_mamage+0x23c>
65c00bf0:	acc58c4c 	sw	a1,-29620(a2)
65c00bf4:	240407b2 	li	a0,1970
65c00bf8:	0d7001eb 	jal	65c007ac <_daysInMonth_Internal>
65c00bfc:	ace48c90 	sw	a0,-29552(a3)
65c00c00:	1000000b 	b	65c00c30 <calendar_key_mamage+0x274>
65c00c04:	3c0e65c1 	lui	t6,0x65c1
65c00c08:	3c0665c1 	lui	a2,0x65c1
65c00c0c:	8cc78c4c 	lw	a3,-29620(a2)
65c00c10:	24e5ffff 	addiu	a1,a3,-1
65c00c14:	18a00041 	blez	a1,65c00d1c <calendar_key_mamage+0x360>
65c00c18:	3c0a65c1 	lui	t2,0x65c1
65c00c1c:	8d448c90 	lw	a0,-29552(t2)
65c00c20:	acc58c4c 	sw	a1,-29620(a2)
65c00c24:	0d7001eb 	jal	65c007ac <_daysInMonth_Internal>
65c00c28:	00000000 	nop
65c00c2c:	3c0e65c1 	lui	t6,0x65c1
65c00c30:	8dd08c8c 	lw	s0,-29556(t6)
65c00c34:	8fbf001c 	lw	ra,28(sp)
65c00c38:	0050782a 	slt	t7,v0,s0
65c00c3c:	02002821 	move	a1,s0
65c00c40:	39e40000 	xori	a0,t7,0x0
65c00c44:	0044280b 	movn	a1,v0,a0
65c00c48:	8fb10014 	lw	s1,20(sp)
65c00c4c:	02402021 	move	a0,s2
65c00c50:	8fb00010 	lw	s0,16(sp)
65c00c54:	8fb20018 	lw	s2,24(sp)
65c00c58:	27bd0020 	addiu	sp,sp,32
65c00c5c:	09700d54 	j	65c03550 <rePaintWindowArea>
65c00c60:	adc58c8c 	sw	a1,-29556(t6)
65c00c64:	1480ff84 	bnez	a0,65c00a78 <calendar_key_mamage+0xbc>
65c00c68:	8fbf001c 	lw	ra,28(sp)
65c00c6c:	0d700232 	jal	65c008c8 <_onKeyNextDay>
65c00c70:	02402021 	move	a0,s2
65c00c74:	02402021 	move	a0,s2
65c00c78:	8fbf001c 	lw	ra,28(sp)
65c00c7c:	8fb20018 	lw	s2,24(sp)
65c00c80:	8fb10014 	lw	s1,20(sp)
65c00c84:	8fb00010 	lw	s0,16(sp)
65c00c88:	09700d54 	j	65c03550 <rePaintWindowArea>
65c00c8c:	27bd0020 	addiu	sp,sp,32
65c00c90:	8ce48c90 	lw	a0,-29552(a3)
65c00c94:	0d7001eb 	jal	65c007ac <_daysInMonth_Internal>
65c00c98:	acc58c4c 	sw	a1,-29620(a2)
65c00c9c:	1000ffe4 	b	65c00c30 <calendar_key_mamage+0x274>
65c00ca0:	3c0e65c1 	lui	t6,0x65c1
65c00ca4:	1468ff74 	bne	v1,t0,65c00a78 <calendar_key_mamage+0xbc>
65c00ca8:	8fbf001c 	lw	ra,28(sp)
65c00cac:	3c0c65c1 	lui	t4,0x65c1
65c00cb0:	ad808a6c 	sw	zero,-30100(t4)
65c00cb4:	00008021 	move	s0,zero
65c00cb8:	24110007 	li	s1,7
65c00cbc:	26100001 	addiu	s0,s0,1
65c00cc0:	0d70020d 	jal	65c00834 <_onKeyPrevDay>
65c00cc4:	02402021 	move	a0,s2
65c00cc8:	1611fffd 	bne	s0,s1,65c00cc0 <calendar_key_mamage+0x304>
65c00ccc:	26100001 	addiu	s0,s0,1
65c00cd0:	1000ffe9 	b	65c00c78 <calendar_key_mamage+0x2bc>
65c00cd4:	02402021 	move	a0,s2
65c00cd8:	3c0d65c1 	lui	t5,0x65c1
65c00cdc:	ada08a6c 	sw	zero,-30100(t5)
65c00ce0:	00008021 	move	s0,zero
65c00ce4:	24110007 	li	s1,7
65c00ce8:	26100001 	addiu	s0,s0,1
65c00cec:	0d700232 	jal	65c008c8 <_onKeyNextDay>
65c00cf0:	02402021 	move	a0,s2
65c00cf4:	1611fffd 	bne	s0,s1,65c00cec <calendar_key_mamage+0x330>
65c00cf8:	26100001 	addiu	s0,s0,1
65c00cfc:	1000ffde 	b	65c00c78 <calendar_key_mamage+0x2bc>
65c00d00:	02402021 	move	a0,s2
65c00d04:	1480ff5c 	bnez	a0,65c00a78 <calendar_key_mamage+0xbc>
65c00d08:	8fbf001c 	lw	ra,28(sp)
65c00d0c:	0d70020d 	jal	65c00834 <_onKeyPrevDay>
65c00d10:	02402021 	move	a0,s2
65c00d14:	1000ffd8 	b	65c00c78 <calendar_key_mamage+0x2bc>
65c00d18:	02402021 	move	a0,s2
65c00d1c:	3c0765c1 	lui	a3,0x65c1
65c00d20:	8ce98c90 	lw	t1,-29552(a3)
65c00d24:	2405000c 	li	a1,12
65c00d28:	2524ffff 	addiu	a0,t1,-1
65c00d2c:	288807b2 	slti	t0,a0,1970
65c00d30:	11000002 	beqz	t0,65c00d3c <calendar_key_mamage+0x380>
65c00d34:	acc58c4c 	sw	a1,-29620(a2)
65c00d38:	24040834 	li	a0,2100
65c00d3c:	1000ffb9 	b	65c00c24 <calendar_key_mamage+0x268>
65c00d40:	ace48c90 	sw	a0,-29552(a3)

65c00d44 <get_language_mode>:
65c00d44:	27bdffe8 	addiu	sp,sp,-24
65c00d48:	afbf0010 	sw	ra,16(sp)
65c00d4c:	0d70161b 	jal	65c0586c <sys_get_cur_language_id>
65c00d50:	00000000 	nop
65c00d54:	240300f4 	li	v1,244
65c00d58:	10430007 	beq	v0,v1,65c00d78 <get_language_mode+0x34>
65c00d5c:	24040002 	li	a0,2
65c00d60:	0d70161b 	jal	65c0586c <sys_get_cur_language_id>
65c00d64:	00000000 	nop
65c00d68:	384200f6 	xori	v0,v0,0xf6
65c00d6c:	24040003 	li	a0,3
65c00d70:	24050001 	li	a1,1
65c00d74:	00a2200b 	movn	a0,a1,v0
65c00d78:	8fbf0010 	lw	ra,16(sp)
65c00d7c:	00801021 	move	v0,a0
65c00d80:	03e00008 	jr	ra
65c00d84:	27bd0018 	addiu	sp,sp,24

65c00d88 <paintCalendarTable>:
65c00d88:	27bdff50 	addiu	sp,sp,-176
65c00d8c:	3c0265c1 	lui	v0,0x65c1
65c00d90:	afb700a4 	sw	s7,164(sp)
65c00d94:	afb600a0 	sw	s6,160(sp)
65c00d98:	3c1765c1 	lui	s7,0x65c1
65c00d9c:	0080b021 	move	s6,a0
65c00da0:	24448c48 	addiu	a0,v0,-29624
65c00da4:	afbf00ac 	sw	ra,172(sp)
65c00da8:	afbe00a8 	sw	s8,168(sp)
65c00dac:	afb5009c 	sw	s5,156(sp)
65c00db0:	afb40098 	sw	s4,152(sp)
65c00db4:	afb30094 	sw	s3,148(sp)
65c00db8:	afb20090 	sw	s2,144(sp)
65c00dbc:	afb1008c 	sw	s1,140(sp)
65c00dc0:	afb00088 	sw	s0,136(sp)
65c00dc4:	0d700dd4 	jal	65c03750 <dayOfWeek>
65c00dc8:	afb70080 	sw	s7,128(sp)
65c00dcc:	8fbf0080 	lw	ra,128(sp)
65c00dd0:	3c1765c1 	lui	s7,0x65c1
65c00dd4:	8ee38c90 	lw	v1,-29552(s7)
65c00dd8:	8fe48c4c 	lw	a0,-29620(ra)
65c00ddc:	8edf0040 	lw	ra,64(s6)
65c00de0:	afa30058 	sw	v1,88(sp)
65c00de4:	afa4005c 	sw	a0,92(sp)
65c00de8:	83fe000a 	lb	s8,10(ra)
65c00dec:	93f90009 	lbu	t9,9(ra)
65c00df0:	001ec200 	sll	t8,s8,0x8
65c00df4:	0319a825 	or	s5,t8,t9
65c00df8:	afb50018 	sw	s5,24(sp)
65c00dfc:	83f4000c 	lb	s4,12(ra)
65c00e00:	93f3000b 	lbu	s3,11(ra)
65c00e04:	00149200 	sll	s2,s4,0x8
65c00e08:	02538825 	or	s1,s2,s3
65c00e0c:	afb1001c 	sw	s1,28(sp)
65c00e10:	83f0000e 	lb	s0,14(ra)
65c00e14:	93ef000d 	lbu	t7,13(ra)
65c00e18:	00107200 	sll	t6,s0,0x8
65c00e1c:	01cf6825 	or	t5,t6,t7
65c00e20:	3c0c9249 	lui	t4,0x9249
65c00e24:	afad0020 	sw	t5,32(sp)
65c00e28:	358b2493 	ori	t3,t4,0x2493
65c00e2c:	83ea0010 	lb	t2,16(ra)
65c00e30:	004b0018 	mult	v0,t3
65c00e34:	93e6000f 	lbu	a2,15(ra)
65c00e38:	00004810 	mfhi	t1
65c00e3c:	000a2a00 	sll	a1,t2,0x8
65c00e40:	00a64025 	or	t0,a1,a2
65c00e44:	afa80024 	sw	t0,36(sp)
65c00e48:	01223821 	addu	a3,t1,v0
65c00e4c:	00071883 	sra	v1,a3,0x2
65c00e50:	83fe000a 	lb	s8,10(ra)
65c00e54:	83f9000c 	lb	t9,12(ra)
65c00e58:	000227c3 	sra	a0,v0,0x1f
65c00e5c:	0064c023 	subu	t8,v1,a0
65c00e60:	93f40009 	lbu	s4,9(ra)
65c00e64:	93f2000b 	lbu	s2,11(ra)
65c00e68:	8ec40014 	lw	a0,20(s6)
65c00e6c:	8ec5002c 	lw	a1,44(s6)
65c00e70:	001e9a00 	sll	s3,s8,0x8
65c00e74:	00198a00 	sll	s1,t9,0x8
65c00e78:	0018a8c0 	sll	s5,t8,0x3
65c00e7c:	02b88023 	subu	s0,s5,t8
65c00e80:	02743025 	or	a2,s3,s4
65c00e84:	27af0018 	addiu	t7,sp,24
65c00e88:	02323825 	or	a3,s1,s2
65c00e8c:	00509823 	subu	s3,v0,s0
65c00e90:	0d701603 	jal	65c0580c <sty_draw_sub_bitmap>
65c00e94:	afaf0010 	sw	t7,16(sp)
65c00e98:	8ece0040 	lw	t6,64(s6)
65c00e9c:	8ec40014 	lw	a0,20(s6)
65c00ea0:	81cb000c 	lb	t3,12(t6)
65c00ea4:	91cd0013 	lbu	t5,19(t6)
65c00ea8:	81cc000a 	lb	t4,10(t6)
65c00eac:	91ca0012 	lbu	t2,18(t6)
65c00eb0:	91c80009 	lbu	t0,9(t6)
65c00eb4:	91c9000b 	lbu	t1,11(t6)
65c00eb8:	000d2a00 	sll	a1,t5,0x8
65c00ebc:	000c3200 	sll	a2,t4,0x8
65c00ec0:	000b3a00 	sll	a3,t3,0x8
65c00ec4:	00aa2825 	or	a1,a1,t2
65c00ec8:	00c83025 	or	a2,a2,t0
65c00ecc:	0d7015f7 	jal	65c057dc <sty_draw_picture_id>
65c00ed0:	00e93825 	or	a3,a3,t1
65c00ed4:	8fa30080 	lw	v1,128(sp)
65c00ed8:	8c708c4c 	lw	s0,-29620(v1)
65c00edc:	2a020002 	slti	v0,s0,2
65c00ee0:	144000af 	bnez	v0,65c011a0 <paintCalendarTable+0x418>
65c00ee4:	0000f021 	move	s8,zero
65c00ee8:	8ee48c90 	lw	a0,-29552(s7)
65c00eec:	0d7001eb 	jal	65c007ac <_daysInMonth_Internal>
65c00ef0:	2605ffff 	addiu	a1,s0,-1
65c00ef4:	3c0665c1 	lui	a2,0x65c1
65c00ef8:	8cc88bd0 	lw	t0,-29744(a2)
65c00efc:	afa60078 	sw	a2,120(sp)
65c00f00:	8d090060 	lw	t1,96(t0)
65c00f04:	2672ffff 	addiu	s2,s3,-1
65c00f08:	89340018 	lwl	s4,24(t1)
65c00f0c:	06400018 	bltz	s2,65c00f70 <paintCalendarTable+0x1e8>
65c00f10:	99340015 	lwr	s4,21(t1)
65c00f14:	3c0e65c1 	lui	t6,0x65c1
65c00f18:	3c0b65c1 	lui	t3,0x65c1
65c00f1c:	00022880 	sll	a1,v0,0x2
65c00f20:	001268c0 	sll	t5,s2,0x3
65c00f24:	25cc8a80 	addiu	t4,t6,-30080
65c00f28:	256a8014 	addiu	t2,t3,-32748
65c00f2c:	01ac8821 	addu	s1,t5,t4
65c00f30:	00aa8021 	addu	s0,a1,t2
65c00f34:	24150002 	li	s5,2
65c00f38:	2610fffc 	addiu	s0,s0,-4
65c00f3c:	8e050000 	lw	a1,0(s0)
65c00f40:	02203021 	move	a2,s1
65c00f44:	02c02021 	move	a0,s6
65c00f48:	24070010 	li	a3,16
65c00f4c:	2652ffff 	addiu	s2,s2,-1
65c00f50:	afb40010 	sw	s4,16(sp)
65c00f54:	afb50014 	sw	s5,20(sp)
65c00f58:	0d7009f2 	jal	65c027c8 <drawStrAnyWhere>
65c00f5c:	2631fff8 	addiu	s1,s1,-8
65c00f60:	0641fff6 	bgez	s2,65c00f3c <paintCalendarTable+0x1b4>
65c00f64:	2610fffc 	addiu	s0,s0,-4
65c00f68:	8faf0080 	lw	t7,128(sp)
65c00f6c:	8df08c4c 	lw	s0,-29620(t7)
65c00f70:	8ee48c90 	lw	a0,-29552(s7)
65c00f74:	0d7001eb 	jal	65c007ac <_daysInMonth_Internal>
65c00f78:	02002821 	move	a1,s0
65c00f7c:	0d700351 	jal	65c00d44 <get_language_mode>
65c00f80:	0040b821 	move	s7,v0
65c00f84:	305200ff 	andi	s2,v0,0xff
65c00f88:	1ae00055 	blez	s7,65c010e0 <paintCalendarTable+0x358>
65c00f8c:	00008821 	move	s1,zero
65c00f90:	3c1065c1 	lui	s0,0x65c1
65c00f94:	27b50068 	addiu	s5,sp,104
65c00f98:	0000a021 	move	s4,zero
65c00f9c:	1000001c 	b	65c01010 <paintCalendarTable+0x288>
65c00fa0:	afb0007c 	sw	s0,124(sp)
65c00fa4:	8d278bd0 	lw	a3,-29744(t1)
65c00fa8:	8ce20068 	lw	v0,104(a3)
65c00fac:	88480018 	lwl	t0,24(v0)
65c00fb0:	98480015 	lwr	t0,21(v0)
65c00fb4:	3c1f65c1 	lui	ra,0x65c1
65c00fb8:	00112080 	sll	a0,s1,0x2
65c00fbc:	27e38014 	addiu	v1,ra,-32748
65c00fc0:	0083c821 	addu	t9,a0,v1
65c00fc4:	0293c021 	addu	t8,s4,s3
65c00fc8:	3c0f65c1 	lui	t7,0x65c1
65c00fcc:	8f250000 	lw	a1,0(t9)
65c00fd0:	001868c0 	sll	t5,t8,0x3
65c00fd4:	25ee8a80 	addiu	t6,t7,-30080
65c00fd8:	240c0002 	li	t4,2
65c00fdc:	01ae3021 	addu	a2,t5,t6
65c00fe0:	02c02021 	move	a0,s6
65c00fe4:	24070010 	li	a3,16
65c00fe8:	26730001 	addiu	s3,s3,1
65c00fec:	24110007 	li	s1,7
65c00ff0:	afa80010 	sw	t0,16(sp)
65c00ff4:	0d7009f2 	jal	65c027c8 <drawStrAnyWhere>
65c00ff8:	afac0014 	sw	t4,20(sp)
65c00ffc:	12710033 	beq	s3,s1,65c010cc <paintCalendarTable+0x344>
65c01000:	02008821 	move	s1,s0
65c01004:	0217802a 	slt	s0,s0,s7
65c01008:	52000036 	beqzl	s0,65c010e4 <paintCalendarTable+0x35c>
65c0100c:	8fb20078 	lw	s2,120(sp)
65c01010:	8fb9007c 	lw	t9,124(sp)
65c01014:	26300001 	addiu	s0,s1,1
65c01018:	8f388c8c 	lw	t8,-29556(t9)
65c0101c:	1218006d 	beq	s0,t8,65c011d4 <paintCalendarTable+0x44c>
65c01020:	afb00060 	sw	s0,96(sp)
65c01024:	27a40028 	addiu	a0,sp,40
65c01028:	27a50058 	addiu	a1,sp,88
65c0102c:	02a03021 	move	a2,s5
65c01030:	0d70127b 	jal	65c049ec <getLunarString>
65c01034:	02403821 	move	a3,s2
65c01038:	27a40028 	addiu	a0,sp,40
65c0103c:	27a50058 	addiu	a1,sp,88
65c01040:	02a03021 	move	a2,s5
65c01044:	0d701011 	jal	65c04044 <getHolidayStr>
65c01048:	02403821 	move	a3,s2
65c0104c:	241f0001 	li	ra,1
65c01050:	105fffd8 	beq	v0,ra,65c00fb4 <paintCalendarTable+0x22c>
65c01054:	240800ff 	li	t0,255
65c01058:	1260ffd2 	beqz	s3,65c00fa4 <paintCalendarTable+0x21c>
65c0105c:	8fa90078 	lw	t1,120(sp)
65c01060:	24080006 	li	t0,6
65c01064:	12680060 	beq	s3,t0,65c011e8 <paintCalendarTable+0x460>
65c01068:	8fa50078 	lw	a1,120(sp)
65c0106c:	8cab8bd0 	lw	t3,-29744(a1)
65c01070:	8d620060 	lw	v0,96(t3)
65c01074:	88480014 	lwl	t0,20(v0)
65c01078:	98480011 	lwr	t0,17(v0)
65c0107c:	3c1f65c1 	lui	ra,0x65c1
65c01080:	00112080 	sll	a0,s1,0x2
65c01084:	27e38014 	addiu	v1,ra,-32748
65c01088:	0083c821 	addu	t9,a0,v1
65c0108c:	0293c021 	addu	t8,s4,s3
65c01090:	3c0f65c1 	lui	t7,0x65c1
65c01094:	8f250000 	lw	a1,0(t9)
65c01098:	001868c0 	sll	t5,t8,0x3
65c0109c:	25ee8a80 	addiu	t6,t7,-30080
65c010a0:	240c0002 	li	t4,2
65c010a4:	01ae3021 	addu	a2,t5,t6
65c010a8:	02c02021 	move	a0,s6
65c010ac:	24070010 	li	a3,16
65c010b0:	26730001 	addiu	s3,s3,1
65c010b4:	24110007 	li	s1,7
65c010b8:	afa80010 	sw	t0,16(sp)
65c010bc:	0d7009f2 	jal	65c027c8 <drawStrAnyWhere>
65c010c0:	afac0014 	sw	t4,20(sp)
65c010c4:	1671ffcf 	bne	s3,s1,65c01004 <paintCalendarTable+0x27c>
65c010c8:	02008821 	move	s1,s0
65c010cc:	0217802a 	slt	s0,s0,s7
65c010d0:	27de0001 	addiu	s8,s8,1
65c010d4:	26940007 	addiu	s4,s4,7
65c010d8:	1600ffcd 	bnez	s0,65c01010 <paintCalendarTable+0x288>
65c010dc:	00009821 	move	s3,zero
65c010e0:	8fb20078 	lw	s2,120(sp)
65c010e4:	8e548bd0 	lw	s4,-29744(s2)
65c010e8:	2bd20006 	slti	s2,s8,6
65c010ec:	8e950060 	lw	s5,96(s4)
65c010f0:	8ab40018 	lwl	s4,24(s5)
65c010f4:	1240001e 	beqz	s2,65c01170 <paintCalendarTable+0x3e8>
65c010f8:	9ab40015 	lwr	s4,21(s5)
65c010fc:	3c1765c1 	lui	s7,0x65c1
65c01100:	001e10c0 	sll	v0,s8,0x3
65c01104:	26f18014 	addiu	s1,s7,-32748
65c01108:	005e8023 	subu	s0,v0,s8
65c0110c:	24170002 	li	s7,2
65c01110:	10000003 	b	65c01120 <paintCalendarTable+0x398>
65c01114:	24150007 	li	s5,7
65c01118:	12400016 	beqz	s2,65c01174 <paintCalendarTable+0x3ec>
65c0111c:	8fbf00ac 	lw	ra,172(sp)
65c01120:	02133021 	addu	a2,s0,s3
65c01124:	3c0865c1 	lui	t0,0x65c1
65c01128:	8e250000 	lw	a1,0(s1)
65c0112c:	000638c0 	sll	a3,a2,0x3
65c01130:	25098a80 	addiu	t1,t0,-30080
65c01134:	00e93021 	addu	a2,a3,t1
65c01138:	02c02021 	move	a0,s6
65c0113c:	24070010 	li	a3,16
65c01140:	26730001 	addiu	s3,s3,1
65c01144:	afb40010 	sw	s4,16(sp)
65c01148:	afb70014 	sw	s7,20(sp)
65c0114c:	0d7009f2 	jal	65c027c8 <drawStrAnyWhere>
65c01150:	26310004 	addiu	s1,s1,4
65c01154:	1675fff0 	bne	s3,s5,65c01118 <paintCalendarTable+0x390>
65c01158:	00000000 	nop
65c0115c:	27de0001 	addiu	s8,s8,1
65c01160:	2bd20006 	slti	s2,s8,6
65c01164:	26100007 	addiu	s0,s0,7
65c01168:	1640ffed 	bnez	s2,65c01120 <paintCalendarTable+0x398>
65c0116c:	00009821 	move	s3,zero
65c01170:	8fbf00ac 	lw	ra,172(sp)
65c01174:	8fbe00a8 	lw	s8,168(sp)
65c01178:	8fb700a4 	lw	s7,164(sp)
65c0117c:	8fb600a0 	lw	s6,160(sp)
65c01180:	8fb5009c 	lw	s5,156(sp)
65c01184:	8fb40098 	lw	s4,152(sp)
65c01188:	8fb30094 	lw	s3,148(sp)
65c0118c:	8fb20090 	lw	s2,144(sp)
65c01190:	8fb1008c 	lw	s1,140(sp)
65c01194:	8fb00088 	lw	s0,136(sp)
65c01198:	03e00008 	jr	ra
65c0119c:	27bd00b0 	addiu	sp,sp,176
65c011a0:	8ee48c90 	lw	a0,-29552(s7)
65c011a4:	288707b3 	slti	a3,a0,1971
65c011a8:	54e00006 	bnezl	a3,65c011c4 <paintCalendarTable+0x43c>
65c011ac:	24040834 	li	a0,2100
65c011b0:	2484ffff 	addiu	a0,a0,-1
65c011b4:	0d7001eb 	jal	65c007ac <_daysInMonth_Internal>
65c011b8:	2405000c 	li	a1,12
65c011bc:	1000ff4e 	b	65c00ef8 <paintCalendarTable+0x170>
65c011c0:	3c0665c1 	lui	a2,0x65c1
65c011c4:	0d7001eb 	jal	65c007ac <_daysInMonth_Internal>
65c011c8:	2405000c 	li	a1,12
65c011cc:	1000ff4a 	b	65c00ef8 <paintCalendarTable+0x170>
65c011d0:	3c0665c1 	lui	a2,0x65c1
65c011d4:	3c0365c1 	lui	v1,0x65c1
65c011d8:	3c0465c1 	lui	a0,0x65c1
65c011dc:	ac7e8c68 	sw	s8,-29592(v1)
65c011e0:	1000ff90 	b	65c01024 <paintCalendarTable+0x29c>
65c011e4:	ac938c88 	sw	s3,-29560(a0)
65c011e8:	8faa0078 	lw	t2,120(sp)
65c011ec:	8d468bd0 	lw	a2,-29744(t2)
65c011f0:	8cc20068 	lw	v0,104(a2)
65c011f4:	88480014 	lwl	t0,20(v0)
65c011f8:	1000ffa0 	b	65c0107c <paintCalendarTable+0x2f4>
65c011fc:	98480011 	lwr	t0,17(v0)

65c01200 <calendar_load>:
65c01200:	27bdffb8 	addiu	sp,sp,-72
65c01204:	afb1003c 	sw	s1,60(sp)
65c01208:	00808821 	move	s1,a0
65c0120c:	3c0465c0 	lui	a0,0x65c0
65c01210:	24847398 	addiu	a0,a0,29592
65c01214:	afb00038 	sw	s0,56(sp)
65c01218:	afbf0040 	sw	ra,64(sp)
65c0121c:	0d70175f 	jal	65c05d7c <open>
65c01220:	24050002 	li	a1,2
65c01224:	00408021 	move	s0,v0
65c01228:	00402021 	move	a0,v0
65c0122c:	24050002 	li	a1,2
65c01230:	04400005 	bltz	v0,65c01248 <calendar_load+0x48>
65c01234:	27a60010 	addiu	a2,sp,16
65c01238:	0d70175c 	jal	65c05d70 <ioctl>
65c0123c:	00402021 	move	a0,v0
65c01240:	10400010 	beqz	v0,65c01284 <calendar_load+0x84>
65c01244:	02002021 	move	a0,s0
65c01248:	0d701759 	jal	65c05d64 <close>
65c0124c:	00000000 	nop
65c01250:	0d700362 	jal	65c00d88 <paintCalendarTable>
65c01254:	02202021 	move	a0,s1
65c01258:	0d700a87 	jal	65c02a1c <drawDateBar>
65c0125c:	02202021 	move	a0,s1
65c01260:	0d700cb9 	jal	65c032e4 <drawInfoBar>
65c01264:	02202021 	move	a0,s1
65c01268:	0d700c67 	jal	65c0319c <drawCurDay>
65c0126c:	02202021 	move	a0,s1
65c01270:	8fbf0040 	lw	ra,64(sp)
65c01274:	8fb1003c 	lw	s1,60(sp)
65c01278:	8fb00038 	lw	s0,56(sp)
65c0127c:	03e00008 	jr	ra
65c01280:	27bd0048 	addiu	sp,sp,72
65c01284:	0d701759 	jal	65c05d64 <close>
65c01288:	00000000 	nop
65c0128c:	8fa90010 	lw	t1,16(sp)
65c01290:	8faa0014 	lw	t2,20(sp)
65c01294:	8fad0018 	lw	t5,24(sp)
65c01298:	3c0765c1 	lui	a3,0x65c1
65c0129c:	01202021 	move	a0,t1
65c012a0:	3c0c65c1 	lui	t4,0x65c1
65c012a4:	3c0b65c1 	lui	t3,0x65c1
65c012a8:	3c0865c1 	lui	t0,0x65c1
65c012ac:	3c0365c1 	lui	v1,0x65c1
65c012b0:	3c0265c1 	lui	v0,0x65c1
65c012b4:	01402821 	move	a1,t2
65c012b8:	24e78c48 	addiu	a3,a3,-29624
65c012bc:	24060001 	li	a2,1
65c012c0:	ad8d8c8c 	sw	t5,-29556(t4)
65c012c4:	ad698c90 	sw	t1,-29552(t3)
65c012c8:	ad0a8c4c 	sw	t2,-29620(t0)
65c012cc:	ac608a6c 	sw	zero,-30100(v1)
65c012d0:	0d700f2b 	jal	65c03cac <setCurYMD>
65c012d4:	ac408a68 	sw	zero,-30104(v0)
65c012d8:	0d700362 	jal	65c00d88 <paintCalendarTable>
65c012dc:	02202021 	move	a0,s1
65c012e0:	0d700a87 	jal	65c02a1c <drawDateBar>
65c012e4:	02202021 	move	a0,s1
65c012e8:	0d700cb9 	jal	65c032e4 <drawInfoBar>
65c012ec:	02202021 	move	a0,s1
65c012f0:	0d700c67 	jal	65c0319c <drawCurDay>
65c012f4:	02202021 	move	a0,s1
65c012f8:	8fbf0040 	lw	ra,64(sp)
65c012fc:	8fb1003c 	lw	s1,60(sp)
65c01300:	8fb00038 	lw	s0,56(sp)
65c01304:	03e00008 	jr	ra
65c01308:	27bd0048 	addiu	sp,sp,72

65c0130c <_headbar_cb>:
65c0130c:	03e00008 	jr	ra
65c01310:	00000000 	nop

65c01314 <_msgbox_cb>:
65c01314:	03e00008 	jr	ra
65c01318:	00000000 	nop

65c0131c <_delete_volumebar>:
65c0131c:	27bdffe8 	addiu	sp,sp,-24
65c01320:	afb00010 	sw	s0,16(sp)
65c01324:	afbf0014 	sw	ra,20(sp)
65c01328:	3c1065c1 	lui	s0,0x65c1
65c0132c:	8e028bd0 	lw	v0,-29744(s0)
65c01330:	8c430028 	lw	v1,40(v0)
65c01334:	14600006 	bnez	v1,65c01350 <_delete_volumebar+0x34>
65c01338:	00602021 	move	a0,v1
65c0133c:	8fbf0014 	lw	ra,20(sp)
65c01340:	8fb00010 	lw	s0,16(sp)
65c01344:	24020001 	li	v0,1
65c01348:	03e00008 	jr	ra
65c0134c:	27bd0018 	addiu	sp,sp,24
65c01350:	0d701589 	jal	65c05624 <volumebar_delete>
65c01354:	00000000 	nop
65c01358:	8e048bd0 	lw	a0,-29744(s0)
65c0135c:	8fbf0014 	lw	ra,20(sp)
65c01360:	8fb00010 	lw	s0,16(sp)
65c01364:	24020001 	li	v0,1
65c01368:	27bd0018 	addiu	sp,sp,24
65c0136c:	03e00008 	jr	ra
65c01370:	ac800028 	sw	zero,40(a0)

65c01374 <_volumebar_cb>:
65c01374:	24020001 	li	v0,1
65c01378:	10a20003 	beq	a1,v0,65c01388 <_volumebar_cb+0x14>
65c0137c:	00000000 	nop
65c01380:	03e00008 	jr	ra
65c01384:	00000000 	nop
65c01388:	097004c7 	j	65c0131c <_delete_volumebar>
65c0138c:	00000000 	nop

65c01390 <_calendar_scene_callback>:
65c01390:	27bdffd8 	addiu	sp,sp,-40
65c01394:	afb20020 	sw	s2,32(sp)
65c01398:	3c1265c1 	lui	s2,0x65c1
65c0139c:	afb1001c 	sw	s1,28(sp)
65c013a0:	afb00018 	sw	s0,24(sp)
65c013a4:	afbf0024 	sw	ra,36(sp)
65c013a8:	0d7015b5 	jal	65c056d4 <canvas_get_focus>
65c013ac:	00808021 	move	s0,a0
65c013b0:	8e518bd0 	lw	s1,-29744(s2)
65c013b4:	8e240020 	lw	a0,32(s1)
65c013b8:	10800004 	beqz	a0,65c013cc <_calendar_scene_callback+0x3c>
65c013bc:	00401821 	move	v1,v0
65c013c0:	8c820010 	lw	v0,16(a0)
65c013c4:	1043002a 	beq	v0,v1,65c01470 <_calendar_scene_callback+0xe0>
65c013c8:	02002821 	move	a1,s0
65c013cc:	8e240024 	lw	a0,36(s1)
65c013d0:	54800016 	bnezl	a0,65c0142c <_calendar_scene_callback+0x9c>
65c013d4:	8c850000 	lw	a1,0(a0)
65c013d8:	8e240028 	lw	a0,40(s1)
65c013dc:	50800005 	beqzl	a0,65c013f4 <_calendar_scene_callback+0x64>
65c013e0:	8e030000 	lw	v1,0(s0)
65c013e4:	8c860010 	lw	a2,16(a0)
65c013e8:	10c3002f 	beq	a2,v1,65c014a8 <_calendar_scene_callback+0x118>
65c013ec:	02002821 	move	a1,s0
65c013f0:	8e030000 	lw	v1,0(s0)
65c013f4:	2404000c 	li	a0,12
65c013f8:	10640023 	beq	v1,a0,65c01488 <_calendar_scene_callback+0xf8>
65c013fc:	2867000d 	slti	a3,v1,13
65c01400:	10e00013 	beqz	a3,65c01450 <_calendar_scene_callback+0xc0>
65c01404:	2409000d 	li	t1,13
65c01408:	24080003 	li	t0,3
65c0140c:	14680012 	bne	v1,t0,65c01458 <_calendar_scene_callback+0xc8>
65c01410:	02002021 	move	a0,s0
65c01414:	8fbf0024 	lw	ra,36(sp)
65c01418:	8fb20020 	lw	s2,32(sp)
65c0141c:	8fb1001c 	lw	s1,28(sp)
65c01420:	8fb00018 	lw	s0,24(sp)
65c01424:	03e00008 	jr	ra
65c01428:	27bd0028 	addiu	sp,sp,40
65c0142c:	54a3ffeb 	bnel	a1,v1,65c013dc <_calendar_scene_callback+0x4c>
65c01430:	8e240028 	lw	a0,40(s1)
65c01434:	02002821 	move	a1,s0
65c01438:	8fbf0024 	lw	ra,36(sp)
65c0143c:	8fb20020 	lw	s2,32(sp)
65c01440:	8fb1001c 	lw	s1,28(sp)
65c01444:	8fb00018 	lw	s0,24(sp)
65c01448:	09701571 	j	65c055c4 <msgbox_proc_gui>
65c0144c:	27bd0028 	addiu	sp,sp,40
65c01450:	1069001b 	beq	v1,t1,65c014c0 <_calendar_scene_callback+0x130>
65c01454:	02002021 	move	a0,s0
65c01458:	8fbf0024 	lw	ra,36(sp)
65c0145c:	8fb20020 	lw	s2,32(sp)
65c01460:	8fb1001c 	lw	s1,28(sp)
65c01464:	8fb00018 	lw	s0,24(sp)
65c01468:	09701ad9 	j	65c06b64 <gui_wm_default_callback>
65c0146c:	27bd0028 	addiu	sp,sp,40
65c01470:	8fbf0024 	lw	ra,36(sp)
65c01474:	8fb20020 	lw	s2,32(sp)
65c01478:	8fb1001c 	lw	s1,28(sp)
65c0147c:	8fb00018 	lw	s0,24(sp)
65c01480:	09701568 	j	65c055a0 <headbar_proc_gui>
65c01484:	27bd0028 	addiu	sp,sp,40
65c01488:	8e050008 	lw	a1,8(s0)
65c0148c:	02202021 	move	a0,s1
65c01490:	8fbf0024 	lw	ra,36(sp)
65c01494:	8fb20020 	lw	s2,32(sp)
65c01498:	8fb1001c 	lw	s1,28(sp)
65c0149c:	8fb00018 	lw	s0,24(sp)
65c014a0:	09700151 	j	65c00544 <calendar_tp_mamage>
65c014a4:	27bd0028 	addiu	sp,sp,40
65c014a8:	8fbf0024 	lw	ra,36(sp)
65c014ac:	8fb20020 	lw	s2,32(sp)
65c014b0:	8fb1001c 	lw	s1,28(sp)
65c014b4:	8fb00018 	lw	s0,24(sp)
65c014b8:	09701583 	j	65c0560c <volumebar_proc_gui>
65c014bc:	27bd0028 	addiu	sp,sp,40
65c014c0:	8e050008 	lw	a1,8(s0)
65c014c4:	3c061000 	lui	a2,0x1000
65c014c8:	8ca30000 	lw	v1,0(a1)
65c014cc:	8caa0004 	lw	t2,4(a1)
65c014d0:	34c40100 	ori	a0,a2,0x100
65c014d4:	006a1825 	or	v1,v1,t2
65c014d8:	10640030 	beq	v1,a0,65c0159c <_calendar_scene_callback+0x20c>
65c014dc:	0083582b 	sltu	t3,a0,v1
65c014e0:	1560001d 	bnez	t3,65c01558 <_calendar_scene_callback+0x1c8>
65c014e4:	3c042000 	lui	a0,0x2000
65c014e8:	3c040800 	lui	a0,0x800
65c014ec:	34820080 	ori	v0,a0,0x80
65c014f0:	1062002a 	beq	v1,v0,65c0159c <_calendar_scene_callback+0x20c>
65c014f4:	0043602b 	sltu	t4,v0,v1
65c014f8:	1580002f 	bnez	t4,65c015b8 <_calendar_scene_callback+0x228>
65c014fc:	34c20010 	ori	v0,a2,0x10
65c01500:	3c0d0400 	lui	t5,0x400
65c01504:	35a20800 	ori	v0,t5,0x800
65c01508:	1062000a 	beq	v1,v0,65c01534 <_calendar_scene_callback+0x1a4>
65c0150c:	0043702b 	sltu	t6,v0,v1
65c01510:	55c0003d 	bnezl	t6,65c01608 <_calendar_scene_callback+0x278>
65c01514:	34820020 	ori	v0,a0,0x20
65c01518:	3c100100 	lui	s0,0x100
65c0151c:	360f0800 	ori	t7,s0,0x800
65c01520:	106f0004 	beq	v1,t7,65c01534 <_calendar_scene_callback+0x1a4>
65c01524:	3c180200 	lui	t8,0x200
65c01528:	37110800 	ori	s1,t8,0x800
65c0152c:	5471ffba 	bnel	v1,s1,65c01418 <_calendar_scene_callback+0x88>
65c01530:	8fbf0024 	lw	ra,36(sp)
65c01534:	0d7015d0 	jal	65c05740 <exit_msg_loop>
65c01538:	00000000 	nop
65c0153c:	8e598bd0 	lw	t9,-29744(s2)
65c01540:	2404ffff 	li	a0,-1
65c01544:	af200018 	sw	zero,24(t9)
65c01548:	0d7015d3 	jal	65c0574c <clear_key_msg_queue>
65c0154c:	2405ffff 	li	a1,-1
65c01550:	1000ffb1 	b	65c01418 <_calendar_scene_callback+0x88>
65c01554:	8fbf0024 	lw	ra,36(sp)
65c01558:	34820080 	ori	v0,a0,0x80
65c0155c:	1062000f 	beq	v1,v0,65c0159c <_calendar_scene_callback+0x20c>
65c01560:	00000000 	nop
65c01564:	0043f82b 	sltu	ra,v0,v1
65c01568:	17e0001e 	bnez	ra,65c015e4 <_calendar_scene_callback+0x254>
65c0156c:	34820400 	ori	v0,a0,0x400
65c01570:	34870002 	ori	a3,a0,0x2
65c01574:	00e3102b 	sltu	v0,a3,v1
65c01578:	14400023 	bnez	v0,65c01608 <_calendar_scene_callback+0x278>
65c0157c:	34820020 	ori	v0,a0,0x20
65c01580:	34880001 	ori	t0,a0,0x1
65c01584:	0068202b 	sltu	a0,v1,t0
65c01588:	5080002e 	beqzl	a0,65c01644 <_calendar_scene_callback+0x2b4>
65c0158c:	8e2c0028 	lw	t4,40(s1)
65c01590:	34c20200 	ori	v0,a2,0x200
65c01594:	5462ffa0 	bnel	v1,v0,65c01418 <_calendar_scene_callback+0x88>
65c01598:	8fbf0024 	lw	ra,36(sp)
65c0159c:	0d70026f 	jal	65c009bc <calendar_key_mamage>
65c015a0:	02202021 	move	a0,s1
65c015a4:	2404ffff 	li	a0,-1
65c015a8:	0d7015d3 	jal	65c0574c <clear_key_msg_queue>
65c015ac:	2405ffff 	li	a1,-1
65c015b0:	1000ff99 	b	65c01418 <_calendar_scene_callback+0x88>
65c015b4:	8fbf0024 	lw	ra,36(sp)
65c015b8:	1062fff8 	beq	v1,v0,65c0159c <_calendar_scene_callback+0x20c>
65c015bc:	0043902b 	sltu	s2,v0,v1
65c015c0:	1240000d 	beqz	s2,65c015f8 <_calendar_scene_callback+0x268>
65c015c4:	348a0100 	ori	t2,a0,0x100
65c015c8:	34c20040 	ori	v0,a2,0x40
65c015cc:	1062fff3 	beq	v1,v0,65c0159c <_calendar_scene_callback+0x20c>
65c015d0:	0043c82b 	sltu	t9,v0,v1
65c015d4:	5720ffef 	bnezl	t9,65c01594 <_calendar_scene_callback+0x204>
65c015d8:	34c20080 	ori	v0,a2,0x80
65c015dc:	1000ffed 	b	65c01594 <_calendar_scene_callback+0x204>
65c015e0:	34c20020 	ori	v0,a2,0x20
65c015e4:	1062ffed 	beq	v1,v0,65c0159c <_calendar_scene_callback+0x20c>
65c015e8:	0043482b 	sltu	t1,v0,v1
65c015ec:	1520000c 	bnez	t1,65c01620 <_calendar_scene_callback+0x290>
65c015f0:	34824000 	ori	v0,a0,0x4000
65c015f4:	348a0100 	ori	t2,a0,0x100
65c015f8:	106affe8 	beq	v1,t2,65c0159c <_calendar_scene_callback+0x20c>
65c015fc:	34820200 	ori	v0,a0,0x200
65c01600:	1000ffe4 	b	65c01594 <_calendar_scene_callback+0x204>
65c01604:	00000000 	nop
65c01608:	1062ffe4 	beq	v1,v0,65c0159c <_calendar_scene_callback+0x20c>
65c0160c:	0043302b 	sltu	a2,v0,v1
65c01610:	54c0ffe0 	bnezl	a2,65c01594 <_calendar_scene_callback+0x204>
65c01614:	34820040 	ori	v0,a0,0x40
65c01618:	1000ffde 	b	65c01594 <_calendar_scene_callback+0x204>
65c0161c:	34820010 	ori	v0,a0,0x10
65c01620:	10620024 	beq	v1,v0,65c016b4 <_calendar_scene_callback+0x324>
65c01624:	0043582b 	sltu	t3,v0,v1
65c01628:	55600003 	bnezl	t3,65c01638 <_calendar_scene_callback+0x2a8>
65c0162c:	3c052400 	lui	a1,0x2400
65c01630:	1000ffd8 	b	65c01594 <_calendar_scene_callback+0x204>
65c01634:	34821000 	ori	v0,a0,0x1000
65c01638:	1465ff77 	bne	v1,a1,65c01418 <_calendar_scene_callback+0x88>
65c0163c:	8fbf0024 	lw	ra,36(sp)
65c01640:	8e2c0028 	lw	t4,40(s1)
65c01644:	1580ff74 	bnez	t4,65c01418 <_calendar_scene_callback+0x88>
65c01648:	8fbf0024 	lw	ra,36(sp)
65c0164c:	3c0e65c0 	lui	t6,0x65c0
65c01650:	00002021 	move	a0,zero
65c01654:	0d701586 	jal	65c05618 <volumebar_create>
65c01658:	25c51374 	addiu	a1,t6,4980
65c0165c:	8e4d8bd0 	lw	t5,-29744(s2)
65c01660:	ae220028 	sw	v0,40(s1)
65c01664:	8da40028 	lw	a0,40(t5)
65c01668:	14800017 	bnez	a0,65c016c8 <_calendar_scene_callback+0x338>
65c0166c:	00000000 	nop
65c01670:	0d701735 	jal	65c05cd4 <__errno>
65c01674:	3c1265c0 	lui	s2,0x65c0
65c01678:	0d70172c 	jal	65c05cb0 <getpid>
65c0167c:	00408021 	move	s0,v0
65c01680:	8e050000 	lw	a1,0(s0)
65c01684:	3c1865c0 	lui	t8,0x65c0
65c01688:	3c1065c0 	lui	s0,0x65c0
65c0168c:	241100f2 	li	s1,242
65c01690:	260f6c84 	addiu	t7,s0,27780
65c01694:	264473a4 	addiu	a0,s2,29604
65c01698:	00403021 	move	a2,v0
65c0169c:	270773e0 	addiu	a3,t8,29664
65c016a0:	afb10010 	sw	s1,16(sp)
65c016a4:	0d701b06 	jal	65c06c18 <printf>
65c016a8:	afaf0014 	sw	t7,20(sp)
65c016ac:	1000ff5a 	b	65c01418 <_calendar_scene_callback+0x88>
65c016b0:	8fbf0024 	lw	ra,36(sp)
65c016b4:	0d7015d0 	jal	65c05740 <exit_msg_loop>
65c016b8:	00000000 	nop
65c016bc:	8e438bd0 	lw	v1,-29744(s2)
65c016c0:	1000ff54 	b	65c01414 <_calendar_scene_callback+0x84>
65c016c4:	ac600018 	sw	zero,24(v1)
65c016c8:	0d70158c 	jal	65c05630 <volumebar_paint>
65c016cc:	00000000 	nop
65c016d0:	1000ff51 	b	65c01418 <_calendar_scene_callback+0x88>
65c016d4:	8fbf0024 	lw	ra,36(sp)

65c016d8 <_scene_calendar_load_resources>:
65c016d8:	27bdffe0 	addiu	sp,sp,-32
65c016dc:	3c0465c1 	lui	a0,0x65c1
65c016e0:	afb00010 	sw	s0,16(sp)
65c016e4:	8c908bd0 	lw	s0,-29744(a0)
65c016e8:	afbf0018 	sw	ra,24(sp)
65c016ec:	afb10014 	sw	s1,20(sp)
65c016f0:	3c0fd344 	lui	t7,0xd344
65c016f4:	8e040004 	lw	a0,4(s0)
65c016f8:	0d70159e 	jal	65c05678 <get_scene_child>
65c016fc:	35e592b2 	ori	a1,t7,0x92b2
65c01700:	3c0e49fd 	lui	t6,0x49fd
65c01704:	8e040000 	lw	a0,0(s0)
65c01708:	35c5cac0 	ori	a1,t6,0xcac0
65c0170c:	0d70159e 	jal	65c05678 <get_scene_child>
65c01710:	ae020030 	sw	v0,48(s0)
65c01714:	3c0dcddb 	lui	t5,0xcddb
65c01718:	8e040000 	lw	a0,0(s0)
65c0171c:	35a543fc 	ori	a1,t5,0x43fc
65c01720:	0d70159e 	jal	65c05678 <get_scene_child>
65c01724:	ae020034 	sw	v0,52(s0)
65c01728:	3c0c0080 	lui	t4,0x80
65c0172c:	8e040000 	lw	a0,0(s0)
65c01730:	3585b31f 	ori	a1,t4,0xb31f
65c01734:	0d70159e 	jal	65c05678 <get_scene_child>
65c01738:	ae02003c 	sw	v0,60(s0)
65c0173c:	3c0be83d 	lui	t3,0xe83d
65c01740:	8e040000 	lw	a0,0(s0)
65c01744:	3565dea0 	ori	a1,t3,0xdea0
65c01748:	0d70159e 	jal	65c05678 <get_scene_child>
65c0174c:	ae020038 	sw	v0,56(s0)
65c01750:	3c0a0b86 	lui	t2,0xb86
65c01754:	8e040000 	lw	a0,0(s0)
65c01758:	354516a0 	ori	a1,t2,0x16a0
65c0175c:	0d70159e 	jal	65c05678 <get_scene_child>
65c01760:	ae020040 	sw	v0,64(s0)
65c01764:	3c09c333 	lui	t1,0xc333
65c01768:	8e040000 	lw	a0,0(s0)
65c0176c:	3525c3d7 	ori	a1,t1,0xc3d7
65c01770:	0d70159e 	jal	65c05678 <get_scene_child>
65c01774:	ae020044 	sw	v0,68(s0)
65c01778:	3c116b83 	lui	s1,0x6b83
65c0177c:	8e040000 	lw	a0,0(s0)
65c01780:	36255b86 	ori	a1,s1,0x5b86
65c01784:	0d70159e 	jal	65c05678 <get_scene_child>
65c01788:	ae020048 	sw	v0,72(s0)
65c0178c:	8e040000 	lw	a0,0(s0)
65c01790:	36255b85 	ori	a1,s1,0x5b85
65c01794:	0d70159e 	jal	65c05678 <get_scene_child>
65c01798:	ae020058 	sw	v0,88(s0)
65c0179c:	3c11b8b6 	lui	s1,0xb8b6
65c017a0:	8e040000 	lw	a0,0(s0)
65c017a4:	3625a309 	ori	a1,s1,0xa309
65c017a8:	0d70159e 	jal	65c05678 <get_scene_child>
65c017ac:	ae02005c 	sw	v0,92(s0)
65c017b0:	8e040000 	lw	a0,0(s0)
65c017b4:	3625a307 	ori	a1,s1,0xa307
65c017b8:	0d70159e 	jal	65c05678 <get_scene_child>
65c017bc:	ae020050 	sw	v0,80(s0)
65c017c0:	3c08a3dd 	lui	t0,0xa3dd
65c017c4:	8e040000 	lw	a0,0(s0)
65c017c8:	35056b60 	ori	a1,t0,0x6b60
65c017cc:	0d70159e 	jal	65c05678 <get_scene_child>
65c017d0:	ae02004c 	sw	v0,76(s0)
65c017d4:	3c07a3ed 	lui	a3,0xa3ed
65c017d8:	8e040000 	lw	a0,0(s0)
65c017dc:	34e56ca8 	ori	a1,a3,0x6ca8
65c017e0:	0d70159e 	jal	65c05678 <get_scene_child>
65c017e4:	ae020054 	sw	v0,84(s0)
65c017e8:	3c0621ae 	lui	a2,0x21ae
65c017ec:	8e040000 	lw	a0,0(s0)
65c017f0:	34c5a382 	ori	a1,a2,0xa382
65c017f4:	0d70159e 	jal	65c05678 <get_scene_child>
65c017f8:	ae020064 	sw	v0,100(s0)
65c017fc:	3c039d54 	lui	v1,0x9d54
65c01800:	8e040000 	lw	a0,0(s0)
65c01804:	346534b8 	ori	a1,v1,0x34b8
65c01808:	ae020060 	sw	v0,96(s0)
65c0180c:	0d70159e 	jal	65c05678 <get_scene_child>
65c01810:	3c11db6f 	lui	s1,0xdb6f
65c01814:	8e040000 	lw	a0,0(s0)
65c01818:	3625f9cb 	ori	a1,s1,0xf9cb
65c0181c:	0d70159e 	jal	65c05678 <get_scene_child>
65c01820:	ae020068 	sw	v0,104(s0)
65c01824:	8e040000 	lw	a0,0(s0)
65c01828:	3625f9c8 	ori	a1,s1,0xf9c8
65c0182c:	0d70159e 	jal	65c05678 <get_scene_child>
65c01830:	ae020070 	sw	v0,112(s0)
65c01834:	8e040000 	lw	a0,0(s0)
65c01838:	3625f9c9 	ori	a1,s1,0xf9c9
65c0183c:	0d70159e 	jal	65c05678 <get_scene_child>
65c01840:	ae020074 	sw	v0,116(s0)
65c01844:	8e040000 	lw	a0,0(s0)
65c01848:	3625f9ce 	ori	a1,s1,0xf9ce
65c0184c:	0d70159e 	jal	65c05678 <get_scene_child>
65c01850:	ae020078 	sw	v0,120(s0)
65c01854:	8e040000 	lw	a0,0(s0)
65c01858:	3625f9cf 	ori	a1,s1,0xf9cf
65c0185c:	0d70159e 	jal	65c05678 <get_scene_child>
65c01860:	ae02007c 	sw	v0,124(s0)
65c01864:	8e040000 	lw	a0,0(s0)
65c01868:	3625f9cc 	ori	a1,s1,0xf9cc
65c0186c:	0d70159e 	jal	65c05678 <get_scene_child>
65c01870:	ae020080 	sw	v0,128(s0)
65c01874:	8e040000 	lw	a0,0(s0)
65c01878:	3625f9cd 	ori	a1,s1,0xf9cd
65c0187c:	0d70159e 	jal	65c05678 <get_scene_child>
65c01880:	ae020084 	sw	v0,132(s0)
65c01884:	8e040000 	lw	a0,0(s0)
65c01888:	3625f9c2 	ori	a1,s1,0xf9c2
65c0188c:	0d70159e 	jal	65c05678 <get_scene_child>
65c01890:	ae020088 	sw	v0,136(s0)
65c01894:	ae02008c 	sw	v0,140(s0)
65c01898:	8e040000 	lw	a0,0(s0)
65c0189c:	3c023172 	lui	v0,0x3172
65c018a0:	0d70159e 	jal	65c05678 <get_scene_child>
65c018a4:	34450246 	ori	a1,v0,0x246
65c018a8:	8e040000 	lw	a0,0(s0)
65c018ac:	3c059c62 	lui	a1,0x9c62
65c018b0:	ae020090 	sw	v0,144(s0)
65c018b4:	0d70159e 	jal	65c05678 <get_scene_child>
65c018b8:	34a5efca 	ori	a1,a1,0xefca
65c018bc:	ae02006c 	sw	v0,108(s0)
65c018c0:	8fbf0018 	lw	ra,24(sp)
65c018c4:	8fb10014 	lw	s1,20(sp)
65c018c8:	8fb00010 	lw	s0,16(sp)
65c018cc:	24020001 	li	v0,1
65c018d0:	03e00008 	jr	ra
65c018d4:	27bd0020 	addiu	sp,sp,32

65c018d8 <_scene_calendar_open_theme>:
65c018d8:	27bdfdd0 	addiu	sp,sp,-560
65c018dc:	afbf0228 	sw	ra,552(sp)
65c018e0:	afb10224 	sw	s1,548(sp)
65c018e4:	0d70160c 	jal	65c05830 <sty_get_view_rotation>
65c018e8:	afb00220 	sw	s0,544(sp)
65c018ec:	00408821 	move	s1,v0
65c018f0:	0d70160f 	jal	65c0583c <sty_set_screen_rotation>
65c018f4:	00402021 	move	a0,v0
65c018f8:	3a2400b4 	xori	a0,s1,0xb4
65c018fc:	2c830001 	sltiu	v1,a0,1
65c01900:	2e220001 	sltiu	v0,s1,1
65c01904:	00438025 	or	s0,v0,v1
65c01908:	1200002e 	beqz	s0,65c019c4 <_scene_calendar_open_theme+0xec>
65c0190c:	3c0c65c1 	lui	t4,0x65c1
65c01910:	3c0865c1 	lui	t0,0x65c1
65c01914:	8d048c40 	lw	a0,-29632(t0)
65c01918:	3c075b65 	lui	a3,0x5b65
65c0191c:	34e592b2 	ori	a1,a3,0x92b2
65c01920:	3c1165c1 	lui	s1,0x65c1
65c01924:	0d701596 	jal	65c05658 <load_scene>
65c01928:	8e308bd0 	lw	s0,-29744(s1)
65c0192c:	3c0665c1 	lui	a2,0x65c1
65c01930:	3c05f006 	lui	a1,0xf006
65c01934:	8cc48c44 	lw	a0,-29628(a2)
65c01938:	ae020004 	sw	v0,4(s0)
65c0193c:	34a5eadb 	ori	a1,a1,0xeadb
65c01940:	0d701596 	jal	65c05658 <load_scene>
65c01944:	8e308bd0 	lw	s0,-29744(s1)
65c01948:	ae020000 	sw	v0,0(s0)
65c0194c:	8e228bd0 	lw	v0,-29744(s1)
65c01950:	8c440004 	lw	a0,4(v0)
65c01954:	10800004 	beqz	a0,65c01968 <_scene_calendar_open_theme+0x90>
65c01958:	00000000 	nop
65c0195c:	8c4d0000 	lw	t5,0(v0)
65c01960:	15a00024 	bnez	t5,65c019f4 <_scene_calendar_open_theme+0x11c>
65c01964:	00000000 	nop
65c01968:	0d701735 	jal	65c05cd4 <__errno>
65c0196c:	00000000 	nop
65c01970:	0d70172c 	jal	65c05cb0 <getpid>
65c01974:	00408821 	move	s1,v0
65c01978:	8e250000 	lw	a1,0(s1)
65c0197c:	3c1f65c0 	lui	ra,0x65c0
65c01980:	3c1965c0 	lui	t9,0x65c0
65c01984:	3c0f65c0 	lui	t7,0x65c0
65c01988:	24180231 	li	t8,561
65c0198c:	25ee6c98 	addiu	t6,t7,27800
65c01990:	27e473f4 	addiu	a0,ra,29684
65c01994:	00403021 	move	a2,v0
65c01998:	272773e0 	addiu	a3,t9,29664
65c0199c:	afb80010 	sw	t8,16(sp)
65c019a0:	0d701b06 	jal	65c06c18 <printf>
65c019a4:	afae0014 	sw	t6,20(sp)
65c019a8:	00001821 	move	v1,zero
65c019ac:	8fbf0228 	lw	ra,552(sp)
65c019b0:	8fb10224 	lw	s1,548(sp)
65c019b4:	8fb00220 	lw	s0,544(sp)
65c019b8:	00601021 	move	v0,v1
65c019bc:	03e00008 	jr	ra
65c019c0:	27bd0230 	addiu	sp,sp,560
65c019c4:	8d848c40 	lw	a0,-29632(t4)
65c019c8:	3c0b220f 	lui	t3,0x220f
65c019cc:	3565bd5a 	ori	a1,t3,0xbd5a
65c019d0:	3c1165c1 	lui	s1,0x65c1
65c019d4:	0d701596 	jal	65c05658 <load_scene>
65c019d8:	8e308bd0 	lw	s0,-29744(s1)
65c019dc:	3c0a65c1 	lui	t2,0x65c1
65c019e0:	3c09bd3f 	lui	t1,0xbd3f
65c019e4:	8d448c44 	lw	a0,-29628(t2)
65c019e8:	35255a45 	ori	a1,t1,0x5a45
65c019ec:	1000ffd4 	b	65c01940 <_scene_calendar_open_theme+0x68>
65c019f0:	ae020004 	sw	v0,4(s0)
65c019f4:	0d7015f1 	jal	65c057c4 <sty_set_common_scene>
65c019f8:	00000000 	nop
65c019fc:	3c0465c1 	lui	a0,0x65c1
65c01a00:	8c858bd0 	lw	a1,-29744(a0)
65c01a04:	0d7015ee 	jal	65c057b8 <sty_set_app_scene>
65c01a08:	8ca40000 	lw	a0,0(a1)
65c01a0c:	0d7015af 	jal	65c056bc <sys_get_common_theme_res_dir>
65c01a10:	00000000 	nop
65c01a14:	3c0365c0 	lui	v1,0x65c0
65c01a18:	24707434 	addiu	s0,v1,29748
65c01a1c:	00403021 	move	a2,v0
65c01a20:	3c0265c0 	lui	v0,0x65c0
65c01a24:	27a40020 	addiu	a0,sp,32
65c01a28:	24477120 	addiu	a3,v0,28960
65c01a2c:	0d701761 	jal	65c05d84 <sprintf>
65c01a30:	02002821 	move	a1,s0
65c01a34:	0d7015d6 	jal	65c05758 <sty_open_common_pic_res>
65c01a38:	27a40020 	addiu	a0,sp,32
65c01a3c:	14400015 	bnez	v0,65c01a94 <_scene_calendar_open_theme+0x1bc>
65c01a40:	00000000 	nop
65c01a44:	0d701735 	jal	65c05cd4 <__errno>
65c01a48:	00000000 	nop
65c01a4c:	0d70172c 	jal	65c05cb0 <getpid>
65c01a50:	00408021 	move	s0,v0
65c01a54:	3c0665c0 	lui	a2,0x65c0
65c01a58:	3c0765c0 	lui	a3,0x65c0
65c01a5c:	8e050000 	lw	a1,0(s0)
65c01a60:	24c47440 	addiu	a0,a2,29760
65c01a64:	24e773e0 	addiu	a3,a3,29664
65c01a68:	00403021 	move	a2,v0
65c01a6c:	2403023e 	li	v1,574
65c01a70:	3c0d65c0 	lui	t5,0x65c0
65c01a74:	25ac6c98 	addiu	t4,t5,27800
65c01a78:	27ab0020 	addiu	t3,sp,32
65c01a7c:	afa30010 	sw	v1,16(sp)
65c01a80:	afac0014 	sw	t4,20(sp)
65c01a84:	0d701b06 	jal	65c06c18 <printf>
65c01a88:	afab0018 	sw	t3,24(sp)
65c01a8c:	1000ffc7 	b	65c019ac <_scene_calendar_open_theme+0xd4>
65c01a90:	00001821 	move	v1,zero
65c01a94:	0d701612 	jal	65c05848 <sys_get_app_theme_res_dir>
65c01a98:	00000000 	nop
65c01a9c:	3c0865c0 	lui	t0,0x65c0
65c01aa0:	02002821 	move	a1,s0
65c01aa4:	00403021 	move	a2,v0
65c01aa8:	2507712c 	addiu	a3,t0,28972
65c01aac:	0d701761 	jal	65c05d84 <sprintf>
65c01ab0:	27a40020 	addiu	a0,sp,32
65c01ab4:	0d7015e2 	jal	65c05788 <sty_open_app_pic_res>
65c01ab8:	27a40020 	addiu	a0,sp,32
65c01abc:	1440ffbb 	bnez	v0,65c019ac <_scene_calendar_open_theme+0xd4>
65c01ac0:	24030001 	li	v1,1
65c01ac4:	0d701735 	jal	65c05cd4 <__errno>
65c01ac8:	00000000 	nop
65c01acc:	0d70172c 	jal	65c05cb0 <getpid>
65c01ad0:	00408821 	move	s1,v0
65c01ad4:	3c0a65c0 	lui	t2,0x65c0
65c01ad8:	3c0965c0 	lui	t1,0x65c0
65c01adc:	8e250000 	lw	a1,0(s1)
65c01ae0:	25447440 	addiu	a0,t2,29760
65c01ae4:	00403021 	move	a2,v0
65c01ae8:	252773e0 	addiu	a3,t1,29664
65c01aec:	1000ffe0 	b	65c01a70 <_scene_calendar_open_theme+0x198>
65c01af0:	24030246 	li	v1,582

65c01af4 <_scene_calendar_close_theme>:
65c01af4:	27bdffe0 	addiu	sp,sp,-32
65c01af8:	afbf001c 	sw	ra,28(sp)
65c01afc:	afb00018 	sw	s0,24(sp)
65c01b00:	3c1065c1 	lui	s0,0x65c1
65c01b04:	8e058bd0 	lw	a1,-29744(s0)
65c01b08:	0d70159a 	jal	65c05668 <free_scene>
65c01b0c:	8ca40000 	lw	a0,0(a1)
65c01b10:	8e038bd0 	lw	v1,-29744(s0)
65c01b14:	8c640004 	lw	a0,4(v1)
65c01b18:	0d70159a 	jal	65c05668 <free_scene>
65c01b1c:	ac600000 	sw	zero,0(v1)
65c01b20:	8e028bd0 	lw	v0,-29744(s0)
65c01b24:	0d7015dc 	jal	65c05770 <sty_close_common_pic_res>
65c01b28:	ac400004 	sw	zero,4(v0)
65c01b2c:	14400017 	bnez	v0,65c01b8c <_scene_calendar_close_theme+0x98>
65c01b30:	00000000 	nop
65c01b34:	0d701735 	jal	65c05cd4 <__errno>
65c01b38:	00000000 	nop
65c01b3c:	0d70172c 	jal	65c05cb0 <getpid>
65c01b40:	00408021 	move	s0,v0
65c01b44:	3c0465c0 	lui	a0,0x65c0
65c01b48:	3c0765c0 	lui	a3,0x65c0
65c01b4c:	8e050000 	lw	a1,0(s0)
65c01b50:	24847474 	addiu	a0,a0,29812
65c01b54:	00403021 	move	a2,v0
65c01b58:	24e773e0 	addiu	a3,a3,29664
65c01b5c:	24030257 	li	v1,599
65c01b60:	3c0a65c0 	lui	t2,0x65c0
65c01b64:	25496cb4 	addiu	t1,t2,27828
65c01b68:	afa30010 	sw	v1,16(sp)
65c01b6c:	0d701b06 	jal	65c06c18 <printf>
65c01b70:	afa90014 	sw	t1,20(sp)
65c01b74:	00001821 	move	v1,zero
65c01b78:	8fbf001c 	lw	ra,28(sp)
65c01b7c:	8fb00018 	lw	s0,24(sp)
65c01b80:	00601021 	move	v0,v1
65c01b84:	03e00008 	jr	ra
65c01b88:	27bd0020 	addiu	sp,sp,32
65c01b8c:	0d7015e8 	jal	65c057a0 <sty_close_app_pic_res>
65c01b90:	00000000 	nop
65c01b94:	1440fff8 	bnez	v0,65c01b78 <_scene_calendar_close_theme+0x84>
65c01b98:	24030001 	li	v1,1
65c01b9c:	0d701735 	jal	65c05cd4 <__errno>
65c01ba0:	00000000 	nop
65c01ba4:	0d70172c 	jal	65c05cb0 <getpid>
65c01ba8:	00408021 	move	s0,v0
65c01bac:	3c0665c0 	lui	a2,0x65c0
65c01bb0:	3c0865c0 	lui	t0,0x65c0
65c01bb4:	8e050000 	lw	a1,0(s0)
65c01bb8:	24c474c0 	addiu	a0,a2,29888
65c01bbc:	250773e0 	addiu	a3,t0,29664
65c01bc0:	00403021 	move	a2,v0
65c01bc4:	1000ffe6 	b	65c01b60 <_scene_calendar_close_theme+0x6c>
65c01bc8:	2403025d 	li	v1,605

65c01bcc <_proc_sys_msg>:
65c01bcc:	27bdfbc8 	addiu	sp,sp,-1080
65c01bd0:	afbf0434 	sw	ra,1076(sp)
65c01bd4:	afb20430 	sw	s2,1072(sp)
65c01bd8:	afb1042c 	sw	s1,1068(sp)
65c01bdc:	afb00428 	sw	s0,1064(sp)
65c01be0:	8c830000 	lw	v1,0(a0)
65c01be4:	240207db 	li	v0,2011
65c01be8:	10620024 	beq	v1,v0,65c01c7c <_proc_sys_msg+0xb0>
65c01bec:	00802821 	move	a1,a0
65c01bf0:	2c6407dc 	sltiu	a0,v1,2012
65c01bf4:	14800010 	bnez	a0,65c01c38 <_proc_sys_msg+0x6c>
65c01bf8:	240603e9 	li	a2,1001
65c01bfc:	24070fba 	li	a3,4026
65c01c00:	10670029 	beq	v1,a3,65c01ca8 <_proc_sys_msg+0xdc>
65c01c04:	27b10420 	addiu	s1,sp,1056
65c01c08:	3c0c65c1 	lui	t4,0x65c1
65c01c0c:	8d8b8bd0 	lw	t3,-29744(t4)
65c01c10:	8d640024 	lw	a0,36(t3)
65c01c14:	14800010 	bnez	a0,65c01c58 <_proc_sys_msg+0x8c>
65c01c18:	00000000 	nop
65c01c1c:	8fbf0434 	lw	ra,1076(sp)
65c01c20:	8fb20430 	lw	s2,1072(sp)
65c01c24:	8fb1042c 	lw	s1,1068(sp)
65c01c28:	8fb00428 	lw	s0,1064(sp)
65c01c2c:	00001021 	move	v0,zero
65c01c30:	03e00008 	jr	ra
65c01c34:	27bd0438 	addiu	sp,sp,1080
65c01c38:	1466fff4 	bne	v1,a2,65c01c0c <_proc_sys_msg+0x40>
65c01c3c:	3c0c65c1 	lui	t4,0x65c1
65c01c40:	0d7015d0 	jal	65c05740 <exit_msg_loop>
65c01c44:	00000000 	nop
65c01c48:	3c0865c1 	lui	t0,0x65c1
65c01c4c:	8d058bd0 	lw	a1,-29744(t0)
65c01c50:	1000fff2 	b	65c01c1c <_proc_sys_msg+0x50>
65c01c54:	aca00018 	sw	zero,24(a1)
65c01c58:	0d701574 	jal	65c055d0 <msgbox_proc_sys>
65c01c5c:	00000000 	nop
65c01c60:	8fbf0434 	lw	ra,1076(sp)
65c01c64:	8fb20430 	lw	s2,1072(sp)
65c01c68:	8fb1042c 	lw	s1,1068(sp)
65c01c6c:	8fb00428 	lw	s0,1064(sp)
65c01c70:	00001021 	move	v0,zero
65c01c74:	03e00008 	jr	ra
65c01c78:	27bd0438 	addiu	sp,sp,1080
65c01c7c:	27a40018 	addiu	a0,sp,24
65c01c80:	24030001 	li	v1,1
65c01c84:	0d7015c4 	jal	65c05710 <reply_sync_msg>
65c01c88:	afa30018 	sw	v1,24(sp)
65c01c8c:	8fbf0434 	lw	ra,1076(sp)
65c01c90:	8fb20430 	lw	s2,1072(sp)
65c01c94:	8fb1042c 	lw	s1,1068(sp)
65c01c98:	8fb00428 	lw	s0,1064(sp)
65c01c9c:	00001021 	move	v0,zero
65c01ca0:	03e00008 	jr	ra
65c01ca4:	27bd0438 	addiu	sp,sp,1080
65c01ca8:	02203021 	move	a2,s1
65c01cac:	00002821 	move	a1,zero
65c01cb0:	24040004 	li	a0,4
65c01cb4:	afa00420 	sw	zero,1056(sp)
65c01cb8:	0d70162a 	jal	65c058a8 <fusion_get_config>
65c01cbc:	afa00424 	sw	zero,1060(sp)
65c01cc0:	0d70162d 	jal	65c058b4 <fusion_set_effect>
65c01cc4:	02202021 	move	a0,s1
65c01cc8:	3c1265c1 	lui	s2,0x65c1
65c01ccc:	0d701621 	jal	65c05884 <fusion_set_first_frame>
65c01cd0:	00002021 	move	a0,zero
65c01cd4:	0d7006bd 	jal	65c01af4 <_scene_calendar_close_theme>
65c01cd8:	00000000 	nop
65c01cdc:	0d700636 	jal	65c018d8 <_scene_calendar_open_theme>
65c01ce0:	00000000 	nop
65c01ce4:	0d7005b6 	jal	65c016d8 <_scene_calendar_load_resources>
65c01ce8:	00000000 	nop
65c01cec:	8e508bd0 	lw	s0,-29744(s2)
65c01cf0:	8e0f0000 	lw	t7,0(s0)
65c01cf4:	8e040010 	lw	a0,16(s0)
65c01cf8:	81ed0007 	lb	t5,7(t7)
65c01cfc:	81ee0005 	lb	t6,5(t7)
65c01d00:	91ec0004 	lbu	t4,4(t7)
65c01d04:	91ea0006 	lbu	t2,6(t7)
65c01d08:	000e5a00 	sll	t3,t6,0x8
65c01d0c:	000d4a00 	sll	t1,t5,0x8
65c01d10:	016c2825 	or	a1,t3,t4
65c01d14:	0d701ae5 	jal	65c06b94 <gui_wm_set_size>
65c01d18:	012a3025 	or	a2,t1,t2
65c01d1c:	8e518bd0 	lw	s1,-29744(s2)
65c01d20:	8e24002c 	lw	a0,44(s1)
65c01d24:	14800042 	bnez	a0,65c01e30 <_proc_sys_msg+0x264>
65c01d28:	00000000 	nop
65c01d2c:	3c1865c0 	lui	t8,0x65c0
65c01d30:	0d7015b8 	jal	65c056e0 <get_user_bg_pic>
65c01d34:	27047508 	addiu	a0,t8,29960
65c01d38:	8e508bd0 	lw	s0,-29744(s2)
65c01d3c:	ae22002c 	sw	v0,44(s1)
65c01d40:	8e05002c 	lw	a1,44(s0)
65c01d44:	54a0000e 	bnezl	a1,65c01d80 <_proc_sys_msg+0x1b4>
65c01d48:	8e040014 	lw	a0,20(s0)
65c01d4c:	8e020030 	lw	v0,48(s0)
65c01d50:	90440013 	lbu	a0,19(v0)
65c01d54:	905f0012 	lbu	ra,18(v0)
65c01d58:	0004ca00 	sll	t9,a0,0x8
65c01d5c:	033f2025 	or	a0,t9,ra
65c01d60:	0d701606 	jal	65c05818 <sty_create_bitmap>
65c01d64:	00000000 	nop
65c01d68:	ae02002c 	sw	v0,44(s0)
65c01d6c:	8e508bd0 	lw	s0,-29744(s2)
65c01d70:	8e05002c 	lw	a1,44(s0)
65c01d74:	10a00048 	beqz	a1,65c01e98 <_proc_sys_msg+0x2cc>
65c01d78:	00000000 	nop
65c01d7c:	8e040014 	lw	a0,20(s0)
65c01d80:	00003021 	move	a2,zero
65c01d84:	0d701600 	jal	65c05800 <sty_draw_bitmap>
65c01d88:	00003821 	move	a3,zero
65c01d8c:	8e040014 	lw	a0,20(s0)
65c01d90:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c01d94:	8e050040 	lw	a1,64(s0)
65c01d98:	8e040014 	lw	a0,20(s0)
65c01d9c:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c01da0:	8e05003c 	lw	a1,60(s0)
65c01da4:	8e040014 	lw	a0,20(s0)
65c01da8:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c01dac:	8e050038 	lw	a1,56(s0)
65c01db0:	8e040014 	lw	a0,20(s0)
65c01db4:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c01db8:	8e050044 	lw	a1,68(s0)
65c01dbc:	8e040014 	lw	a0,20(s0)
65c01dc0:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c01dc4:	8e050048 	lw	a1,72(s0)
65c01dc8:	8e040014 	lw	a0,20(s0)
65c01dcc:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c01dd0:	8e050058 	lw	a1,88(s0)
65c01dd4:	8e040014 	lw	a0,20(s0)
65c01dd8:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c01ddc:	8e05005c 	lw	a1,92(s0)
65c01de0:	0d700113 	jal	65c0044c <get_date_panes_coordinate>
65c01de4:	00000000 	nop
65c01de8:	0d700d54 	jal	65c03550 <rePaintWindowArea>
65c01dec:	02002021 	move	a0,s0
65c01df0:	8e448bd0 	lw	a0,-29744(s2)
65c01df4:	8c820020 	lw	v0,32(a0)
65c01df8:	14400020 	bnez	v0,65c01e7c <_proc_sys_msg+0x2b0>
65c01dfc:	00000000 	nop
65c01e00:	8c820028 	lw	v0,40(a0)
65c01e04:	14400016 	bnez	v0,65c01e60 <_proc_sys_msg+0x294>
65c01e08:	00000000 	nop
65c01e0c:	8c840024 	lw	a0,36(a0)
65c01e10:	1480000c 	bnez	a0,65c01e44 <_proc_sys_msg+0x278>
65c01e14:	00000000 	nop
65c01e18:	0d701624 	jal	65c05890 <fusion_set_last_frame>
65c01e1c:	00002021 	move	a0,zero
65c01e20:	0d701627 	jal	65c0589c <fusion_display>
65c01e24:	00002021 	move	a0,zero
65c01e28:	1000ff7d 	b	65c01c20 <_proc_sys_msg+0x54>
65c01e2c:	8fbf0434 	lw	ra,1076(sp)
65c01e30:	0d701609 	jal	65c05824 <sty_delete_bitmap>
65c01e34:	00000000 	nop
65c01e38:	8e518bd0 	lw	s1,-29744(s2)
65c01e3c:	1000ffbb 	b	65c01d2c <_proc_sys_msg+0x160>
65c01e40:	ae20002c 	sw	zero,44(s1)
65c01e44:	0d701580 	jal	65c05600 <msgbox_load_style>
65c01e48:	00000000 	nop
65c01e4c:	8e4a8bd0 	lw	t2,-29744(s2)
65c01e50:	0d70157a 	jal	65c055e8 <msgbox_paint>
65c01e54:	8d440024 	lw	a0,36(t2)
65c01e58:	1000ffef 	b	65c01e18 <_proc_sys_msg+0x24c>
65c01e5c:	00000000 	nop
65c01e60:	0d70158f 	jal	65c0563c <volumebar_load_style>
65c01e64:	00402021 	move	a0,v0
65c01e68:	8e498bd0 	lw	t1,-29744(s2)
65c01e6c:	0d70158c 	jal	65c05630 <volumebar_paint>
65c01e70:	8d240028 	lw	a0,40(t1)
65c01e74:	1000ffe5 	b	65c01e0c <_proc_sys_msg+0x240>
65c01e78:	8e448bd0 	lw	a0,-29744(s2)
65c01e7c:	0d701562 	jal	65c05588 <headbar_load_style>
65c01e80:	00402021 	move	a0,v0
65c01e84:	8e458bd0 	lw	a1,-29744(s2)
65c01e88:	0d701565 	jal	65c05594 <headbar_paint>
65c01e8c:	8ca40020 	lw	a0,32(a1)
65c01e90:	1000ffdb 	b	65c01e00 <_proc_sys_msg+0x234>
65c01e94:	8e448bd0 	lw	a0,-29744(s2)
65c01e98:	0d701735 	jal	65c05cd4 <__errno>
65c01e9c:	00000000 	nop
65c01ea0:	0d70172c 	jal	65c05cb0 <getpid>
65c01ea4:	00408021 	move	s0,v0
65c01ea8:	8e050000 	lw	a1,0(s0)
65c01eac:	3c0665c0 	lui	a2,0x65c0
65c01eb0:	3c0365c0 	lui	v1,0x65c0
65c01eb4:	3c0765c0 	lui	a3,0x65c0
65c01eb8:	24c47518 	addiu	a0,a2,29976
65c01ebc:	240802f4 	li	t0,756
65c01ec0:	24726cd0 	addiu	s2,v1,27856
65c01ec4:	00403021 	move	a2,v0
65c01ec8:	24e773e0 	addiu	a3,a3,29664
65c01ecc:	afa80010 	sw	t0,16(sp)
65c01ed0:	0d701b06 	jal	65c06c18 <printf>
65c01ed4:	afb20014 	sw	s2,20(sp)
65c01ed8:	1000ff51 	b	65c01c20 <_proc_sys_msg+0x54>
65c01edc:	8fbf0434 	lw	ra,1076(sp)

65c01ee0 <calendar_scene>:
65c01ee0:	27bdf980 	addiu	sp,sp,-1664
65c01ee4:	afb30674 	sw	s3,1652(sp)
65c01ee8:	afbf067c 	sw	ra,1660(sp)
65c01eec:	afb40678 	sw	s4,1656(sp)
65c01ef0:	afb20670 	sw	s2,1648(sp)
65c01ef4:	afb1066c 	sw	s1,1644(sp)
65c01ef8:	afb00668 	sw	s0,1640(sp)
65c01efc:	3c1365c1 	lui	s3,0x65c1
65c01f00:	8e628bd0 	lw	v0,-29744(s3)
65c01f04:	1440004a 	bnez	v0,65c02030 <calendar_scene+0x150>
65c01f08:	00000000 	nop
65c01f0c:	0d701b09 	jal	65c06c24 <malloc>
65c01f10:	24040094 	li	a0,148
65c01f14:	14400042 	bnez	v0,65c02020 <calendar_scene+0x140>
65c01f18:	ae628bd0 	sw	v0,-29744(s3)
65c01f1c:	0d701735 	jal	65c05cd4 <__errno>
65c01f20:	00000000 	nop
65c01f24:	0d70172c 	jal	65c05cb0 <getpid>
65c01f28:	00408021 	move	s0,v0
65c01f2c:	3c0465c0 	lui	a0,0x65c0
65c01f30:	3c0765c0 	lui	a3,0x65c0
65c01f34:	240301b9 	li	v1,441
65c01f38:	3c0f65c0 	lui	t7,0x65c0
65c01f3c:	8e050000 	lw	a1,0(s0)
65c01f40:	00403021 	move	a2,v0
65c01f44:	24847558 	addiu	a0,a0,30040
65c01f48:	24e773e0 	addiu	a3,a3,29664
65c01f4c:	afa30010 	sw	v1,16(sp)
65c01f50:	25e26cf8 	addiu	v0,t7,27896
65c01f54:	0d701b06 	jal	65c06c18 <printf>
65c01f58:	afa20014 	sw	v0,20(sp)
65c01f5c:	8e628bd0 	lw	v0,-29744(s3)
65c01f60:	8c44002c 	lw	a0,44(v0)
65c01f64:	10800039 	beqz	a0,65c0204c <calendar_scene+0x16c>
65c01f68:	3c1165c1 	lui	s1,0x65c1
65c01f6c:	0d701609 	jal	65c05824 <sty_delete_bitmap>
65c01f70:	00000000 	nop
65c01f74:	8e628bd0 	lw	v0,-29744(s3)
65c01f78:	8c440020 	lw	a0,32(v0)
65c01f7c:	0d70156e 	jal	65c055b8 <headbar_delete>
65c01f80:	ac40002c 	sw	zero,44(v0)
65c01f84:	8e248bd0 	lw	a0,-29744(s1)
65c01f88:	0002802b 	sltu	s0,zero,v0
65c01f8c:	0d7004c7 	jal	65c0131c <_delete_volumebar>
65c01f90:	ac800020 	sw	zero,32(a0)
65c01f94:	8e398bd0 	lw	t9,-29744(s1)
65c01f98:	0002800a 	movz	s0,zero,v0
65c01f9c:	0d70157d 	jal	65c055f4 <msgbox_delete>
65c01fa0:	8f240024 	lw	a0,36(t9)
65c01fa4:	8e388bd0 	lw	t8,-29744(s1)
65c01fa8:	8f040010 	lw	a0,16(t8)
65c01fac:	0d701ae2 	jal	65c06b88 <gui_wm_delete_window>
65c01fb0:	af000024 	sw	zero,36(t8)
65c01fb4:	8e258bd0 	lw	a1,-29744(s1)
65c01fb8:	284f0000 	slti	t7,v0,0
65c01fbc:	8ca4001c 	lw	a0,28(a1)
65c01fc0:	1c800035 	bgtz	a0,65c02098 <calendar_scene+0x1b8>
65c01fc4:	000f800b 	movn	s0,zero,t7
65c01fc8:	0d7006bd 	jal	65c01af4 <_scene_calendar_close_theme>
65c01fcc:	00008021 	move	s0,zero
65c01fd0:	0d7015df 	jal	65c0577c <sty_close_common_str_res>
65c01fd4:	0002800a 	movz	s0,zero,v0
65c01fd8:	10400039 	beqz	v0,65c020c0 <calendar_scene+0x1e0>
65c01fdc:	00000000 	nop
65c01fe0:	0d7015eb 	jal	65c057ac <sty_close_app_str_res>
65c01fe4:	00000000 	nop
65c01fe8:	14400045 	bnez	v0,65c02100 <calendar_scene+0x220>
65c01fec:	00000000 	nop
65c01ff0:	0d701735 	jal	65c05cd4 <__errno>
65c01ff4:	00000000 	nop
65c01ff8:	0d70172c 	jal	65c05cb0 <getpid>
65c01ffc:	0040a021 	move	s4,v0
65c02000:	00403021 	move	a2,v0
65c02004:	3c0965c0 	lui	t1,0x65c0
65c02008:	3c0265c0 	lui	v0,0x65c0
65c0200c:	8e850000 	lw	a1,0(s4)
65c02010:	25247580 	addiu	a0,t1,30080
65c02014:	244773e0 	addiu	a3,v0,29664
65c02018:	10000033 	b	65c020e8 <calendar_scene+0x208>
65c0201c:	2403028e 	li	v1,654
65c02020:	00402021 	move	a0,v0
65c02024:	00002821 	move	a1,zero
65c02028:	0d701a88 	jal	65c06a20 <memset>
65c0202c:	24060094 	li	a2,148
65c02030:	0d700636 	jal	65c018d8 <_scene_calendar_open_theme>
65c02034:	00000000 	nop
65c02038:	1440003d 	bnez	v0,65c02130 <calendar_scene+0x250>
65c0203c:	8e628bd0 	lw	v0,-29744(s3)
65c02040:	8c44002c 	lw	a0,44(v0)
65c02044:	1480ffc9 	bnez	a0,65c01f6c <calendar_scene+0x8c>
65c02048:	3c1165c1 	lui	s1,0x65c1
65c0204c:	0d70156e 	jal	65c055b8 <headbar_delete>
65c02050:	8c440020 	lw	a0,32(v0)
65c02054:	8e248bd0 	lw	a0,-29744(s1)
65c02058:	0002802b 	sltu	s0,zero,v0
65c0205c:	0d7004c7 	jal	65c0131c <_delete_volumebar>
65c02060:	ac800020 	sw	zero,32(a0)
65c02064:	8e398bd0 	lw	t9,-29744(s1)
65c02068:	0002800a 	movz	s0,zero,v0
65c0206c:	0d70157d 	jal	65c055f4 <msgbox_delete>
65c02070:	8f240024 	lw	a0,36(t9)
65c02074:	8e388bd0 	lw	t8,-29744(s1)
65c02078:	8f040010 	lw	a0,16(t8)
65c0207c:	0d701ae2 	jal	65c06b88 <gui_wm_delete_window>
65c02080:	af000024 	sw	zero,36(t8)
65c02084:	8e258bd0 	lw	a1,-29744(s1)
65c02088:	284f0000 	slti	t7,v0,0
65c0208c:	8ca4001c 	lw	a0,28(a1)
65c02090:	1880ffcd 	blez	a0,65c01fc8 <calendar_scene+0xe8>
65c02094:	000f800b 	movn	s0,zero,t7
65c02098:	0d701ad6 	jal	65c06b58 <gui_destroy_font>
65c0209c:	00000000 	nop
65c020a0:	8e3f8bd0 	lw	ra,-29744(s1)
65c020a4:	afe0001c 	sw	zero,28(ra)
65c020a8:	0d7006bd 	jal	65c01af4 <_scene_calendar_close_theme>
65c020ac:	00000000 	nop
65c020b0:	0d7015df 	jal	65c0577c <sty_close_common_str_res>
65c020b4:	0002800a 	movz	s0,zero,v0
65c020b8:	1440ffc9 	bnez	v0,65c01fe0 <calendar_scene+0x100>
65c020bc:	00000000 	nop
65c020c0:	0d701735 	jal	65c05cd4 <__errno>
65c020c4:	3c1165c0 	lui	s1,0x65c0
65c020c8:	0d70172c 	jal	65c05cb0 <getpid>
65c020cc:	00409021 	move	s2,v0
65c020d0:	3c0865c0 	lui	t0,0x65c0
65c020d4:	8e450000 	lw	a1,0(s2)
65c020d8:	250475c8 	addiu	a0,t0,30152
65c020dc:	00403021 	move	a2,v0
65c020e0:	262773e0 	addiu	a3,s1,29664
65c020e4:	24030288 	li	v1,648
65c020e8:	3c0b65c0 	lui	t3,0x65c0
65c020ec:	afa30010 	sw	v1,16(sp)
65c020f0:	25636d68 	addiu	v1,t3,28008
65c020f4:	afa30014 	sw	v1,20(sp)
65c020f8:	0d701b06 	jal	65c06c18 <printf>
65c020fc:	00008021 	move	s0,zero
65c02100:	0d701b0c 	jal	65c06c30 <free>
65c02104:	8e648bd0 	lw	a0,-29744(s3)
65c02108:	1200008f 	beqz	s0,65c02348 <calendar_scene+0x468>
65c0210c:	00001021 	move	v0,zero
65c02110:	8fbf067c 	lw	ra,1660(sp)
65c02114:	8fb40678 	lw	s4,1656(sp)
65c02118:	8fb30674 	lw	s3,1652(sp)
65c0211c:	8fb20670 	lw	s2,1648(sp)
65c02120:	8fb1066c 	lw	s1,1644(sp)
65c02124:	8fb00668 	lw	s0,1640(sp)
65c02128:	03e00008 	jr	ra
65c0212c:	27bd0680 	addiu	sp,sp,1664
65c02130:	0d7015b2 	jal	65c056c8 <sys_get_common_string_res_dir>
65c02134:	00000000 	nop
65c02138:	0d701618 	jal	65c05860 <sys_get_cur_language_codes>
65c0213c:	0040a021 	move	s4,v0
65c02140:	3c0565c0 	lui	a1,0x65c0
65c02144:	27b10428 	addiu	s1,sp,1064
65c02148:	3c0365c0 	lui	v1,0x65c0
65c0214c:	24b27610 	addiu	s2,a1,30224
65c02150:	02202021 	move	a0,s1
65c02154:	02803021 	move	a2,s4
65c02158:	24677120 	addiu	a3,v1,28960
65c0215c:	02402821 	move	a1,s2
65c02160:	0d701761 	jal	65c05d84 <sprintf>
65c02164:	afa20010 	sw	v0,16(sp)
65c02168:	0d7015d9 	jal	65c05764 <sty_open_common_str_res>
65c0216c:	02202021 	move	a0,s1
65c02170:	10400023 	beqz	v0,65c02200 <calendar_scene+0x320>
65c02174:	00000000 	nop
65c02178:	0d701615 	jal	65c05854 <sys_get_app_string_res_dir>
65c0217c:	00000000 	nop
65c02180:	0d701618 	jal	65c05860 <sys_get_cur_language_codes>
65c02184:	00408021 	move	s0,v0
65c02188:	3c0965c0 	lui	t1,0x65c0
65c0218c:	02202021 	move	a0,s1
65c02190:	02402821 	move	a1,s2
65c02194:	02003021 	move	a2,s0
65c02198:	2527712c 	addiu	a3,t1,28972
65c0219c:	0d701761 	jal	65c05d84 <sprintf>
65c021a0:	afa20010 	sw	v0,16(sp)
65c021a4:	0d7015e5 	jal	65c05794 <sty_open_app_str_res>
65c021a8:	02202021 	move	a0,s1
65c021ac:	14400020 	bnez	v0,65c02230 <calendar_scene+0x350>
65c021b0:	00000000 	nop
65c021b4:	0d701735 	jal	65c05cd4 <__errno>
65c021b8:	00000000 	nop
65c021bc:	0d70172c 	jal	65c05cb0 <getpid>
65c021c0:	0040a021 	move	s4,v0
65c021c4:	3c0b65c0 	lui	t3,0x65c0
65c021c8:	3c0a65c0 	lui	t2,0x65c0
65c021cc:	8e850000 	lw	a1,0(s4)
65c021d0:	25647440 	addiu	a0,t3,29760
65c021d4:	00403021 	move	a2,v0
65c021d8:	254773e0 	addiu	a3,t2,29664
65c021dc:	24030278 	li	v1,632
65c021e0:	3c0d65c0 	lui	t5,0x65c0
65c021e4:	25ac6d10 	addiu	t4,t5,27920
65c021e8:	afa30010 	sw	v1,16(sp)
65c021ec:	afac0014 	sw	t4,20(sp)
65c021f0:	0d701b06 	jal	65c06c18 <printf>
65c021f4:	afb10018 	sw	s1,24(sp)
65c021f8:	1000ff91 	b	65c02040 <calendar_scene+0x160>
65c021fc:	8e628bd0 	lw	v0,-29744(s3)
65c02200:	0d701735 	jal	65c05cd4 <__errno>
65c02204:	00000000 	nop
65c02208:	0d70172c 	jal	65c05cb0 <getpid>
65c0220c:	00409021 	move	s2,v0
65c02210:	3c0665c0 	lui	a2,0x65c0
65c02214:	3c0865c0 	lui	t0,0x65c0
65c02218:	8e450000 	lw	a1,0(s2)
65c0221c:	24c47440 	addiu	a0,a2,29760
65c02220:	250773e0 	addiu	a3,t0,29664
65c02224:	00403021 	move	a2,v0
65c02228:	1000ffed 	b	65c021e0 <calendar_scene+0x300>
65c0222c:	2403026e 	li	v1,622
65c02230:	0d7015f4 	jal	65c057d0 <sty_set_text_encoding>
65c02234:	24040001 	li	a0,1
65c02238:	0d70161b 	jal	65c0586c <sys_get_cur_language_id>
65c0223c:	3c1165c1 	lui	s1,0x65c1
65c02240:	0d701ad0 	jal	65c06b40 <gui_set_language_mode>
65c02244:	00402021 	move	a0,v0
65c02248:	8e708bd0 	lw	s0,-29744(s3)
65c0224c:	8e0e001c 	lw	t6,28(s0)
65c02250:	1dc0ff7b 	bgtz	t6,65c02040 <calendar_scene+0x160>
65c02254:	8e628bd0 	lw	v0,-29744(s3)
65c02258:	0d70161e 	jal	65c05878 <sys_get_default_font_file>
65c0225c:	00000000 	nop
65c02260:	00402021 	move	a0,v0
65c02264:	0d701ad3 	jal	65c06b4c <gui_create_font>
65c02268:	24050010 	li	a1,16
65c0226c:	8e2f8bd0 	lw	t7,-29744(s1)
65c02270:	ae02001c 	sw	v0,28(s0)
65c02274:	8de4001c 	lw	a0,28(t7)
65c02278:	048000d1 	bltz	a0,65c025c0 <calendar_scene+0x6e0>
65c0227c:	00000000 	nop
65c02280:	0d701aee 	jal	65c06bb8 <gui_dc_set_default_fontface>
65c02284:	00000000 	nop
65c02288:	044000de 	bltz	v0,65c02604 <calendar_scene+0x724>
65c0228c:	00000000 	nop
65c02290:	0d7005b6 	jal	65c016d8 <_scene_calendar_load_resources>
65c02294:	00000000 	nop
65c02298:	8e748bd0 	lw	s4,-29744(s3)
65c0229c:	3c0865c0 	lui	t0,0x65c0
65c022a0:	8e9f0000 	lw	ra,0(s4)
65c022a4:	24090002 	li	t1,2
65c022a8:	83ef0007 	lb	t7,7(ra)
65c022ac:	83f90001 	lb	t9,1(ra)
65c022b0:	83f20003 	lb	s2,3(ra)
65c022b4:	83f80005 	lb	t8,5(ra)
65c022b8:	93ee0000 	lbu	t6,0(ra)
65c022bc:	93ed0002 	lbu	t5,2(ra)
65c022c0:	93ec0004 	lbu	t4,4(ra)
65c022c4:	93ea0006 	lbu	t2,6(ra)
65c022c8:	00192200 	sll	a0,t9,0x8
65c022cc:	00183200 	sll	a2,t8,0x8
65c022d0:	000f5a00 	sll	t3,t7,0x8
65c022d4:	00122a00 	sll	a1,s2,0x8
65c022d8:	008e2025 	or	a0,a0,t6
65c022dc:	016a3825 	or	a3,t3,t2
65c022e0:	25031390 	addiu	v1,t0,5008
65c022e4:	00ad2825 	or	a1,a1,t5
65c022e8:	00cc3025 	or	a2,a2,t4
65c022ec:	afa90010 	sw	t1,16(sp)
65c022f0:	afa30014 	sw	v1,20(sp)
65c022f4:	0d701adc 	jal	65c06b70 <gui_wm_create_window>
65c022f8:	afa00018 	sw	zero,24(sp)
65c022fc:	8e678bd0 	lw	a3,-29744(s3)
65c02300:	ae820010 	sw	v0,16(s4)
65c02304:	8ce40010 	lw	a0,16(a3)
65c02308:	14800020 	bnez	a0,65c0238c <calendar_scene+0x4ac>
65c0230c:	0220a021 	move	s4,s1
65c02310:	0d701735 	jal	65c05cd4 <__errno>
65c02314:	3c1065c0 	lui	s0,0x65c0
65c02318:	0d70172c 	jal	65c05cb0 <getpid>
65c0231c:	0040a021 	move	s4,v0
65c02320:	3c1165c0 	lui	s1,0x65c0
65c02324:	8e850000 	lw	a1,0(s4)
65c02328:	3c0f65c0 	lui	t7,0x65c0
65c0232c:	00403021 	move	a2,v0
65c02330:	240301f0 	li	v1,496
65c02334:	26047620 	addiu	a0,s0,30240
65c02338:	262773e0 	addiu	a3,s1,29664
65c0233c:	25e26cf8 	addiu	v0,t7,27896
65c02340:	1000ff04 	b	65c01f54 <calendar_scene+0x74>
65c02344:	afa30010 	sw	v1,16(sp)
65c02348:	0d701735 	jal	65c05cd4 <__errno>
65c0234c:	24100383 	li	s0,899
65c02350:	0d70172c 	jal	65c05cb0 <getpid>
65c02354:	00408821 	move	s1,v0
65c02358:	8e250000 	lw	a1,0(s1)
65c0235c:	3c0c65c0 	lui	t4,0x65c0
65c02360:	3c0a65c0 	lui	t2,0x65c0
65c02364:	3c0765c0 	lui	a3,0x65c0
65c02368:	25536ce8 	addiu	s3,t2,27880
65c0236c:	25847668 	addiu	a0,t4,30312
65c02370:	00403021 	move	a2,v0
65c02374:	24e773e0 	addiu	a3,a3,29664
65c02378:	afb00010 	sw	s0,16(sp)
65c0237c:	0d701b06 	jal	65c06c18 <printf>
65c02380:	afb30014 	sw	s3,20(sp)
65c02384:	1000ff62 	b	65c02110 <calendar_scene+0x230>
65c02388:	2402ffff 	li	v0,-1
65c0238c:	0d701adf 	jal	65c06b7c <gui_wm_set_focus>
65c02390:	00000000 	nop
65c02394:	8e328bd0 	lw	s2,-29744(s1)
65c02398:	0d701aeb 	jal	65c06bac <gui_dc_get>
65c0239c:	96440010 	lhu	a0,16(s2)
65c023a0:	3c0765c0 	lui	a3,0x65c0
65c023a4:	ae420014 	sw	v0,20(s2)
65c023a8:	8e318bd0 	lw	s1,-29744(s1)
65c023ac:	0d7015b8 	jal	65c056e0 <get_user_bg_pic>
65c023b0:	24e47508 	addiu	a0,a3,29960
65c023b4:	8e928bd0 	lw	s2,-29744(s4)
65c023b8:	ae22002c 	sw	v0,44(s1)
65c023bc:	8e42002c 	lw	v0,44(s2)
65c023c0:	5440000c 	bnezl	v0,65c023f4 <calendar_scene+0x514>
65c023c4:	27b10640 	addiu	s1,sp,1600
65c023c8:	8e4a0030 	lw	t2,48(s2)
65c023cc:	914b0013 	lbu	t3,19(t2)
65c023d0:	91490012 	lbu	t1,18(t2)
65c023d4:	000b4200 	sll	t0,t3,0x8
65c023d8:	0d701606 	jal	65c05818 <sty_create_bitmap>
65c023dc:	01092025 	or	a0,t0,t1
65c023e0:	ae42002c 	sw	v0,44(s2)
65c023e4:	8e928bd0 	lw	s2,-29744(s4)
65c023e8:	8e43002c 	lw	v1,44(s2)
65c023ec:	106000e7 	beqz	v1,65c0278c <calendar_scene+0x8ac>
65c023f0:	27b10640 	addiu	s1,sp,1600
65c023f4:	8e500000 	lw	s0,0(s2)
65c023f8:	02203021 	move	a2,s1
65c023fc:	00002821 	move	a1,zero
65c02400:	0d70162a 	jal	65c058a8 <fusion_get_config>
65c02404:	24040001 	li	a0,1
65c02408:	0d70162d 	jal	65c058b4 <fusion_set_effect>
65c0240c:	02202021 	move	a0,s1
65c02410:	82020001 	lb	v0,1(s0)
65c02414:	921f0000 	lbu	ra,0(s0)
65c02418:	0002ca00 	sll	t9,v0,0x8
65c0241c:	033fc025 	or	t8,t9,ra
65c02420:	afb80628 	sw	t8,1576(sp)
65c02424:	820f0003 	lb	t7,3(s0)
65c02428:	920e0002 	lbu	t6,2(s0)
65c0242c:	000f2200 	sll	a0,t7,0x8
65c02430:	008e6825 	or	t5,a0,t6
65c02434:	afad062c 	sw	t5,1580(sp)
65c02438:	82110005 	lb	s1,5(s0)
65c0243c:	92050004 	lbu	a1,4(s0)
65c02440:	00113200 	sll	a2,s1,0x8
65c02444:	00c56025 	or	t4,a2,a1
65c02448:	afac0630 	sw	t4,1584(sp)
65c0244c:	820a0007 	lb	t2,7(s0)
65c02450:	920b0006 	lbu	t3,6(s0)
65c02454:	000a4a00 	sll	t1,t2,0x8
65c02458:	012b4025 	or	t0,t1,t3
65c0245c:	27a40628 	addiu	a0,sp,1576
65c02460:	afa80634 	sw	t0,1588(sp)
65c02464:	afa00638 	sw	zero,1592(sp)
65c02468:	0d701621 	jal	65c05884 <fusion_set_first_frame>
65c0246c:	afa0063c 	sw	zero,1596(sp)
65c02470:	8e908bd0 	lw	s0,-29744(s4)
65c02474:	00003021 	move	a2,zero
65c02478:	8e040014 	lw	a0,20(s0)
65c0247c:	8e05002c 	lw	a1,44(s0)
65c02480:	0d701600 	jal	65c05800 <sty_draw_bitmap>
65c02484:	00003821 	move	a3,zero
65c02488:	8e040014 	lw	a0,20(s0)
65c0248c:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c02490:	8e050040 	lw	a1,64(s0)
65c02494:	8e040014 	lw	a0,20(s0)
65c02498:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c0249c:	8e05003c 	lw	a1,60(s0)
65c024a0:	8e040014 	lw	a0,20(s0)
65c024a4:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c024a8:	8e050038 	lw	a1,56(s0)
65c024ac:	8e040014 	lw	a0,20(s0)
65c024b0:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c024b4:	8e050044 	lw	a1,68(s0)
65c024b8:	8e040014 	lw	a0,20(s0)
65c024bc:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c024c0:	8e050048 	lw	a1,72(s0)
65c024c4:	8e040014 	lw	a0,20(s0)
65c024c8:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c024cc:	8e050058 	lw	a1,88(s0)
65c024d0:	8e05005c 	lw	a1,92(s0)
65c024d4:	0d7015fa 	jal	65c057e8 <sty_draw_picture_res>
65c024d8:	8e040014 	lw	a0,20(s0)
65c024dc:	0d700113 	jal	65c0044c <get_date_panes_coordinate>
65c024e0:	00000000 	nop
65c024e4:	0d700480 	jal	65c01200 <calendar_load>
65c024e8:	02002021 	move	a0,s0
65c024ec:	8e918bd0 	lw	s1,-29744(s4)
65c024f0:	afa00648 	sw	zero,1608(sp)
65c024f4:	8e230060 	lw	v1,96(s1)
65c024f8:	8e390034 	lw	t9,52(s1)
65c024fc:	9072001e 	lbu	s2,30(v1)
65c02500:	9067001d 	lbu	a3,29(v1)
65c02504:	00121200 	sll	v0,s2,0x8
65c02508:	0047f825 	or	ra,v0,a3
65c0250c:	a7bf064e 	sh	ra,1614(sp)
65c02510:	93380013 	lbu	t8,19(t9)
65c02514:	932f0012 	lbu	t7,18(t9)
65c02518:	00187200 	sll	t6,t8,0x8
65c0251c:	3c0465c0 	lui	a0,0x65c0
65c02520:	2485130c 	addiu	a1,a0,4876
65c02524:	01cf6825 	or	t5,t6,t7
65c02528:	27a40648 	addiu	a0,sp,1608
65c0252c:	0d70156b 	jal	65c055ac <headbar_create>
65c02530:	a7ad064c 	sh	t5,1612(sp)
65c02534:	8e858bd0 	lw	a1,-29744(s4)
65c02538:	ae220020 	sw	v0,32(s1)
65c0253c:	8ca40020 	lw	a0,32(a1)
65c02540:	1480003f 	bnez	a0,65c02640 <calendar_scene+0x760>
65c02544:	00000000 	nop
65c02548:	0d701735 	jal	65c05cd4 <__errno>
65c0254c:	3c1265c0 	lui	s2,0x65c0
65c02550:	0d70172c 	jal	65c05cb0 <getpid>
65c02554:	0040a021 	move	s4,v0
65c02558:	3c0765c0 	lui	a3,0x65c0
65c0255c:	8e850000 	lw	a1,0(s4)
65c02560:	3c0865c0 	lui	t0,0x65c0
65c02564:	265176a0 	addiu	s1,s2,30368
65c02568:	24f473e0 	addiu	s4,a3,29664
65c0256c:	25036d48 	addiu	v1,t0,27976
65c02570:	00403021 	move	a2,v0
65c02574:	02202021 	move	a0,s1
65c02578:	02803821 	move	a3,s4
65c0257c:	240900b2 	li	t1,178
65c02580:	afa30014 	sw	v1,20(sp)
65c02584:	0d701b06 	jal	65c06c18 <printf>
65c02588:	afa90010 	sw	t1,16(sp)
65c0258c:	0d701735 	jal	65c05cd4 <__errno>
65c02590:	00000000 	nop
65c02594:	0d70172c 	jal	65c05cb0 <getpid>
65c02598:	00408021 	move	s0,v0
65c0259c:	8e050000 	lw	a1,0(s0)
65c025a0:	3c0f65c0 	lui	t7,0x65c0
65c025a4:	00403021 	move	a2,v0
65c025a8:	24030209 	li	v1,521
65c025ac:	02202021 	move	a0,s1
65c025b0:	02803821 	move	a3,s4
65c025b4:	25e26cf8 	addiu	v0,t7,27896
65c025b8:	1000fe66 	b	65c01f54 <calendar_scene+0x74>
65c025bc:	afa30010 	sw	v1,16(sp)
65c025c0:	0d701735 	jal	65c05cd4 <__errno>
65c025c4:	3c1165c0 	lui	s1,0x65c0
65c025c8:	0d70172c 	jal	65c05cb0 <getpid>
65c025cc:	00409021 	move	s2,v0
65c025d0:	00403021 	move	a2,v0
65c025d4:	3c1865c0 	lui	t8,0x65c0
65c025d8:	24030052 	li	v1,82
65c025dc:	3c0265c0 	lui	v0,0x65c0
65c025e0:	8e450000 	lw	a1,0(s2)
65c025e4:	270476dc 	addiu	a0,t8,30428
65c025e8:	262773e0 	addiu	a3,s1,29664
65c025ec:	afa30010 	sw	v1,16(sp)
65c025f0:	24426d30 	addiu	v0,v0,27952
65c025f4:	0d701b06 	jal	65c06c18 <printf>
65c025f8:	afa20014 	sw	v0,20(sp)
65c025fc:	1000fe58 	b	65c01f60 <calendar_scene+0x80>
65c02600:	8e628bd0 	lw	v0,-29744(s3)
65c02604:	0d701735 	jal	65c05cd4 <__errno>
65c02608:	00000000 	nop
65c0260c:	0d70172c 	jal	65c05cb0 <getpid>
65c02610:	00408021 	move	s0,v0
65c02614:	00403021 	move	a2,v0
65c02618:	8e050000 	lw	a1,0(s0)
65c0261c:	3c1f65c0 	lui	ra,0x65c0
65c02620:	3c1965c0 	lui	t9,0x65c0
65c02624:	3c0265c0 	lui	v0,0x65c0
65c02628:	24030058 	li	v1,88
65c0262c:	27e4771c 	addiu	a0,ra,30492
65c02630:	272773e0 	addiu	a3,t9,29664
65c02634:	24426d30 	addiu	v0,v0,27952
65c02638:	1000ffee 	b	65c025f4 <calendar_scene+0x714>
65c0263c:	afa30010 	sw	v1,16(sp)
65c02640:	0d701565 	jal	65c05594 <headbar_paint>
65c02644:	00000000 	nop
65c02648:	3c0a65c0 	lui	t2,0x65c0
65c0264c:	8e718bd0 	lw	s1,-29744(s3)
65c02650:	0d701577 	jal	65c055dc <msgbox_create>
65c02654:	25441314 	addiu	a0,t2,4884
65c02658:	8e658bd0 	lw	a1,-29744(s3)
65c0265c:	ae220024 	sw	v0,36(s1)
65c02660:	8cab0024 	lw	t3,36(a1)
65c02664:	55600020 	bnezl	t3,65c026e8 <calendar_scene+0x808>
65c02668:	8ca80000 	lw	t0,0(a1)
65c0266c:	0d701735 	jal	65c05cd4 <__errno>
65c02670:	00000000 	nop
65c02674:	0d70172c 	jal	65c05cb0 <getpid>
65c02678:	00408821 	move	s1,v0
65c0267c:	3c0465c0 	lui	a0,0x65c0
65c02680:	3c0665c0 	lui	a2,0x65c0
65c02684:	8e250000 	lw	a1,0(s1)
65c02688:	3c0d65c0 	lui	t5,0x65c0
65c0268c:	24d273e0 	addiu	s2,a2,29664
65c02690:	24947764 	addiu	s4,a0,30564
65c02694:	00403021 	move	a2,v0
65c02698:	02802021 	move	a0,s4
65c0269c:	02403821 	move	a3,s2
65c026a0:	240e00ca 	li	t6,202
65c026a4:	25ac6d58 	addiu	t4,t5,27992
65c026a8:	afae0010 	sw	t6,16(sp)
65c026ac:	0d701b06 	jal	65c06c18 <printf>
65c026b0:	afac0014 	sw	t4,20(sp)
65c026b4:	0d701735 	jal	65c05cd4 <__errno>
65c026b8:	00000000 	nop
65c026bc:	0d70172c 	jal	65c05cb0 <getpid>
65c026c0:	00408021 	move	s0,v0
65c026c4:	8e050000 	lw	a1,0(s0)
65c026c8:	3c0f65c0 	lui	t7,0x65c0
65c026cc:	00403021 	move	a2,v0
65c026d0:	2403020f 	li	v1,527
65c026d4:	02802021 	move	a0,s4
65c026d8:	02403821 	move	a3,s2
65c026dc:	25e26cf8 	addiu	v0,t7,27896
65c026e0:	1000fe1c 	b	65c01f54 <calendar_scene+0x74>
65c026e4:	afa30010 	sw	v1,16(sp)
65c026e8:	27a40650 	addiu	a0,sp,1616
65c026ec:	81060001 	lb	a2,1(t0)
65c026f0:	910e0000 	lbu	t6,0(t0)
65c026f4:	00066a00 	sll	t5,a2,0x8
65c026f8:	01ae6025 	or	t4,t5,t6
65c026fc:	afac0650 	sw	t4,1616(sp)
65c02700:	81100003 	lb	s0,3(t0)
65c02704:	91140002 	lbu	s4,2(t0)
65c02708:	00109200 	sll	s2,s0,0x8
65c0270c:	02545025 	or	t2,s2,s4
65c02710:	afaa0654 	sw	t2,1620(sp)
65c02714:	810b0005 	lb	t3,5(t0)
65c02718:	91030004 	lbu	v1,4(t0)
65c0271c:	000b3a00 	sll	a3,t3,0x8
65c02720:	00e34825 	or	t1,a3,v1
65c02724:	afa90658 	sw	t1,1624(sp)
65c02728:	81020007 	lb	v0,7(t0)
65c0272c:	911f0006 	lbu	ra,6(t0)
65c02730:	0002ca00 	sll	t9,v0,0x8
65c02734:	033fc025 	or	t8,t9,ra
65c02738:	afb8065c 	sw	t8,1628(sp)
65c0273c:	afa00660 	sw	zero,1632(sp)
65c02740:	0d701624 	jal	65c05890 <fusion_set_last_frame>
65c02744:	afa00664 	sw	zero,1636(sp)
65c02748:	0d701627 	jal	65c0589c <fusion_display>
65c0274c:	00002021 	move	a0,zero
65c02750:	3c0565c0 	lui	a1,0x65c0
65c02754:	0d7015ca 	jal	65c05728 <register_sys_dispatcher>
65c02758:	24a41bcc 	addiu	a0,a1,7116
65c0275c:	10000003 	b	65c0276c <calendar_scene+0x88c>
65c02760:	24100001 	li	s0,1
65c02764:	0d7015c7 	jal	65c0571c <dispatch_msg>
65c02768:	00000000 	nop
65c0276c:	0d7015c1 	jal	65c05704 <get_msg>
65c02770:	27a40020 	addiu	a0,sp,32
65c02774:	1050fffb 	beq	v0,s0,65c02764 <calendar_scene+0x884>
65c02778:	27a40020 	addiu	a0,sp,32
65c0277c:	0d7015cd 	jal	65c05734 <unregister_sys_dispatcher>
65c02780:	00000000 	nop
65c02784:	1000fe2e 	b	65c02040 <calendar_scene+0x160>
65c02788:	8e628bd0 	lw	v0,-29744(s3)
65c0278c:	0d701735 	jal	65c05cd4 <__errno>
65c02790:	00000000 	nop
65c02794:	0d70172c 	jal	65c05cb0 <getpid>
65c02798:	00408021 	move	s0,v0
65c0279c:	3c0665c0 	lui	a2,0x65c0
65c027a0:	8e050000 	lw	a1,0(s0)
65c027a4:	3c0c65c0 	lui	t4,0x65c0
65c027a8:	3c0f65c0 	lui	t7,0x65c0
65c027ac:	24c47518 	addiu	a0,a2,29976
65c027b0:	240301ff 	li	v1,511
65c027b4:	00403021 	move	a2,v0
65c027b8:	258773e0 	addiu	a3,t4,29664
65c027bc:	25e26cf8 	addiu	v0,t7,27896
65c027c0:	1000fde4 	b	65c01f54 <calendar_scene+0x74>
65c027c4:	afa30010 	sw	v1,16(sp)

65c027c8 <drawStrAnyWhere>:
65c027c8:	27bdffd0 	addiu	sp,sp,-48
65c027cc:	afb20028 	sw	s2,40(sp)
65c027d0:	afb00020 	sw	s0,32(sp)
65c027d4:	afbf002c 	sw	ra,44(sp)
65c027d8:	afb10024 	sw	s1,36(sp)
65c027dc:	8c9f0054 	lw	ra,84(a0)
65c027e0:	00808021 	move	s0,a0
65c027e4:	83f80010 	lb	t8,16(ra)
65c027e8:	83f9000e 	lb	t9,14(ra)
65c027ec:	93f1000d 	lbu	s1,13(ra)
65c027f0:	93ee000f 	lbu	t6,15(ra)
65c027f4:	00197a00 	sll	t7,t9,0x8
65c027f8:	00186a00 	sll	t5,t8,0x8
65c027fc:	01f16025 	or	t4,t7,s1
65c02800:	01ae5825 	or	t3,t5,t6
65c02804:	258affec 	addiu	t2,t4,-20
65c02808:	2569ffec 	addiu	t1,t3,-20
65c0280c:	000a27c2 	srl	a0,t2,0x1f
65c02810:	000947c2 	srl	t0,t1,0x1f
65c02814:	01441021 	addu	v0,t2,a0
65c02818:	01281821 	addu	v1,t1,t0
65c0281c:	00a09021 	move	s2,a1
65c02820:	00e08821 	move	s1,a3
65c02824:	24050002 	li	a1,2
65c02828:	00024043 	sra	t0,v0,0x1
65c0282c:	1240001e 	beqz	s2,65c028a8 <drawStrAnyWhere+0xe0>
65c02830:	00032043 	sra	a0,v1,0x1
65c02834:	94ce0006 	lhu	t6,6(a2)
65c02838:	94cd0002 	lhu	t5,2(a2)
65c0283c:	94cf0004 	lhu	t7,4(a2)
65c02840:	94cc0000 	lhu	t4,0(a2)
65c02844:	01c44823 	subu	t1,t6,a0
65c02848:	008d5821 	addu	t3,a0,t5
65c0284c:	01e85023 	subu	t2,t7,t0
65c02850:	8e040014 	lw	a0,20(s0)
65c02854:	010c3021 	addu	a2,t0,t4
65c02858:	2527ffff 	addiu	a3,t1,-1
65c0285c:	2562ffff 	addiu	v0,t3,-1
65c02860:	2543ffff 	addiu	v1,t2,-1
65c02864:	a7a60018 	sh	a2,24(sp)
65c02868:	a7a7001e 	sh	a3,30(sp)
65c0286c:	a7a3001c 	sh	v1,28(sp)
65c02870:	0d701af1 	jal	65c06bc4 <gui_dc_set_text_mode>
65c02874:	a7a2001a 	sh	v0,26(sp)
65c02878:	8e040014 	lw	a0,20(s0)
65c0287c:	0d701af7 	jal	65c06bdc <gui_dc_set_font_size>
65c02880:	02202821 	move	a1,s1
65c02884:	8e040014 	lw	a0,20(s0)
65c02888:	0d701af4 	jal	65c06bd0 <gui_dc_set_color>
65c0288c:	8fa50040 	lw	a1,64(sp)
65c02890:	8e040014 	lw	a0,20(s0)
65c02894:	8fa70044 	lw	a3,68(sp)
65c02898:	02402821 	move	a1,s2
65c0289c:	27a60018 	addiu	a2,sp,24
65c028a0:	0d701afd 	jal	65c06bf4 <gui_dc_display_string_in_rect>
65c028a4:	afa00010 	sw	zero,16(sp)
65c028a8:	8fbf002c 	lw	ra,44(sp)
65c028ac:	8fb20028 	lw	s2,40(sp)
65c028b0:	8fb10024 	lw	s1,36(sp)
65c028b4:	8fb00020 	lw	s0,32(sp)
65c028b8:	03e00008 	jr	ra
65c028bc:	27bd0030 	addiu	sp,sp,48

65c028c0 <wipe_pic>:
65c028c0:	27bdffd0 	addiu	sp,sp,-48
65c028c4:	8fac0040 	lw	t4,64(sp)
65c028c8:	afbf0028 	sw	ra,40(sp)
65c028cc:	00a05021 	move	t2,a1
65c028d0:	8d89000c 	lw	t1,12(t4)
65c028d4:	8d850004 	lw	a1,4(t4)
65c028d8:	8d8b0000 	lw	t3,0(t4)
65c028dc:	8d880008 	lw	t0,8(t4)
65c028e0:	afa5001c 	sw	a1,28(sp)
65c028e4:	afab0018 	sw	t3,24(sp)
65c028e8:	afa80020 	sw	t0,32(sp)
65c028ec:	afa90024 	sw	t1,36(sp)
65c028f0:	00c01821 	move	v1,a2
65c028f4:	8c840014 	lw	a0,20(a0)
65c028f8:	27a20018 	addiu	v0,sp,24
65c028fc:	00e02821 	move	a1,a3
65c02900:	01403021 	move	a2,t2
65c02904:	00603821 	move	a3,v1
65c02908:	0d7015fd 	jal	65c057f4 <sty_draw_sub_picture_id>
65c0290c:	afa20010 	sw	v0,16(sp)
65c02910:	8fbf0028 	lw	ra,40(sp)
65c02914:	03e00008 	jr	ra
65c02918:	27bd0030 	addiu	sp,sp,48

65c0291c <drawYellowNumPic>:
65c0291c:	27bdffd0 	addiu	sp,sp,-48
65c02920:	2ca2000a 	sltiu	v0,a1,10
65c02924:	afb20028 	sw	s2,40(sp)
65c02928:	afb10024 	sw	s1,36(sp)
65c0292c:	afb00020 	sw	s0,32(sp)
65c02930:	afbf002c 	sw	ra,44(sp)
65c02934:	00808021 	move	s0,a0
65c02938:	00c08821 	move	s1,a2
65c0293c:	10400011 	beqz	v0,65c02984 <drawYellowNumPic+0x68>
65c02940:	00e09021 	move	s2,a3
65c02944:	3c0865c0 	lui	t0,0x65c0
65c02948:	00053880 	sll	a3,a1,0x2
65c0294c:	25036d88 	addiu	v1,t0,28040
65c02950:	00e33021 	addu	a2,a3,v1
65c02954:	8cc40000 	lw	a0,0(a2)
65c02958:	00800008 	jr	a0
65c0295c:	00000000 	nop
65c02960:	8e04004c 	lw	a0,76(s0)
65c02964:	30a5ffff 	andi	a1,a1,0xffff
65c02968:	0d7015a5 	jal	65c05694 <get_picregion_frame>
65c0296c:	27a60010 	addiu	a2,sp,16
65c02970:	8e040014 	lw	a0,20(s0)
65c02974:	97a5001e 	lhu	a1,30(sp)
65c02978:	02203021 	move	a2,s1
65c0297c:	0d7015f7 	jal	65c057dc <sty_draw_picture_id>
65c02980:	02403821 	move	a3,s2
65c02984:	8fbf002c 	lw	ra,44(sp)
65c02988:	8fb20028 	lw	s2,40(sp)
65c0298c:	8fb10024 	lw	s1,36(sp)
65c02990:	8fb00020 	lw	s0,32(sp)
65c02994:	03e00008 	jr	ra
65c02998:	27bd0030 	addiu	sp,sp,48

65c0299c <drawWhiteNumPic>:
65c0299c:	27bdffd0 	addiu	sp,sp,-48
65c029a0:	2ca2000a 	sltiu	v0,a1,10
65c029a4:	afb20028 	sw	s2,40(sp)
65c029a8:	afb10024 	sw	s1,36(sp)
65c029ac:	afb00020 	sw	s0,32(sp)
65c029b0:	afbf002c 	sw	ra,44(sp)
65c029b4:	00808021 	move	s0,a0
65c029b8:	00c08821 	move	s1,a2
65c029bc:	10400011 	beqz	v0,65c02a04 <drawWhiteNumPic+0x68>
65c029c0:	00e09021 	move	s2,a3
65c029c4:	3c0865c0 	lui	t0,0x65c0
65c029c8:	00053880 	sll	a3,a1,0x2
65c029cc:	25036db0 	addiu	v1,t0,28080
65c029d0:	00e33021 	addu	a2,a3,v1
65c029d4:	8cc40000 	lw	a0,0(a2)
65c029d8:	00800008 	jr	a0
65c029dc:	00000000 	nop
65c029e0:	8e040050 	lw	a0,80(s0)
65c029e4:	30a5ffff 	andi	a1,a1,0xffff
65c029e8:	0d7015a5 	jal	65c05694 <get_picregion_frame>
65c029ec:	27a60010 	addiu	a2,sp,16
65c029f0:	8e040014 	lw	a0,20(s0)
65c029f4:	97a5001e 	lhu	a1,30(sp)
65c029f8:	02203021 	move	a2,s1
65c029fc:	0d7015f7 	jal	65c057dc <sty_draw_picture_id>
65c02a00:	02403821 	move	a3,s2
65c02a04:	8fbf002c 	lw	ra,44(sp)
65c02a08:	8fb20028 	lw	s2,40(sp)
65c02a0c:	8fb10024 	lw	s1,36(sp)
65c02a10:	8fb00020 	lw	s0,32(sp)
65c02a14:	03e00008 	jr	ra
65c02a18:	27bd0030 	addiu	sp,sp,48

65c02a1c <drawDateBar>:
65c02a1c:	27bdffa0 	addiu	sp,sp,-96
65c02a20:	afb30054 	sw	s3,84(sp)
65c02a24:	afb20050 	sw	s2,80(sp)
65c02a28:	afbf005c 	sw	ra,92(sp)
65c02a2c:	afb40058 	sw	s4,88(sp)
65c02a30:	afb1004c 	sw	s1,76(sp)
65c02a34:	afb00048 	sw	s0,72(sp)
65c02a38:	8c8b0070 	lw	t3,112(a0)
65c02a3c:	00809821 	move	s3,a0
65c02a40:	816c000a 	lb	t4,10(t3)
65c02a44:	916e0009 	lbu	t6,9(t3)
65c02a48:	000c4200 	sll	t0,t4,0x8
65c02a4c:	010e6025 	or	t4,t0,t6
65c02a50:	8c840074 	lw	a0,116(a0)
65c02a54:	916e000b 	lbu	t6,11(t3)
65c02a58:	8174000c 	lb	s4,12(t3)
65c02a5c:	afac0028 	sw	t4,40(sp)
65c02a60:	808a000a 	lb	t2,10(a0)
65c02a64:	90890009 	lbu	t1,9(a0)
65c02a68:	000a1200 	sll	v0,t2,0x8
65c02a6c:	00493825 	or	a3,v0,t1
65c02a70:	8e7f0078 	lw	ra,120(s3)
65c02a74:	afa7002c 	sw	a3,44(sp)
65c02a78:	83f9000a 	lb	t9,10(ra)
65c02a7c:	93f80009 	lbu	t8,9(ra)
65c02a80:	00199200 	sll	s2,t9,0x8
65c02a84:	02587825 	or	t7,s2,t8
65c02a88:	8e66007c 	lw	a2,124(s3)
65c02a8c:	afaf0030 	sw	t7,48(sp)
65c02a90:	80d1000a 	lb	s1,10(a2)
65c02a94:	90d00009 	lbu	s0,9(a2)
65c02a98:	00112a00 	sll	a1,s1,0x8
65c02a9c:	00b02825 	or	a1,a1,s0
65c02aa0:	8e6d0080 	lw	t5,128(s3)
65c02aa4:	afa50034 	sw	a1,52(sp)
65c02aa8:	81ab000a 	lb	t3,10(t5)
65c02aac:	91a40009 	lbu	a0,9(t5)
65c02ab0:	000b1a00 	sll	v1,t3,0x8
65c02ab4:	00645025 	or	t2,v1,a0
65c02ab8:	8e690084 	lw	t1,132(s3)
65c02abc:	afaa0038 	sw	t2,56(sp)
65c02ac0:	8122000a 	lb	v0,10(t1)
65c02ac4:	91270009 	lbu	a3,9(t1)
65c02ac8:	0002fa00 	sll	ra,v0,0x8
65c02acc:	03e7c825 	or	t9,ra,a3
65c02ad0:	8e780088 	lw	t8,136(s3)
65c02ad4:	afb9003c 	sw	t9,60(sp)
65c02ad8:	8312000a 	lb	s2,10(t8)
65c02adc:	930f0009 	lbu	t7,9(t8)
65c02ae0:	8e70008c 	lw	s0,140(s3)
65c02ae4:	00123200 	sll	a2,s2,0x8
65c02ae8:	00cf8825 	or	s1,a2,t7
65c02aec:	afb10040 	sw	s1,64(sp)
65c02af0:	820d000a 	lb	t5,10(s0)
65c02af4:	920b0009 	lbu	t3,9(s0)
65c02af8:	000d1a00 	sll	v1,t5,0x8
65c02afc:	8e720050 	lw	s2,80(s3)
65c02b00:	006b5025 	or	t2,v1,t3
65c02b04:	afaa0044 	sw	t2,68(sp)
65c02b08:	8244000e 	lb	a0,14(s2)
65c02b0c:	9249000d 	lbu	t1,13(s2)
65c02b10:	00041200 	sll	v0,a0,0x8
65c02b14:	00acf823 	subu	ra,a1,t4
65c02b18:	00493825 	or	a3,v0,t1
65c02b1c:	03e7c821 	addu	t9,ra,a3
65c02b20:	7c19c620 	seh	t8,t9
65c02b24:	afb80020 	sw	t8,32(sp)
65c02b28:	82460010 	lb	a2,16(s2)
65c02b2c:	9251000f 	lbu	s1,15(s2)
65c02b30:	00147a00 	sll	t7,s4,0x8
65c02b34:	01ee9025 	or	s2,t7,t6
65c02b38:	8e640014 	lw	a0,20(s3)
65c02b3c:	8e65002c 	lw	a1,44(s3)
65c02b40:	00068200 	sll	s0,a2,0x8
65c02b44:	02116825 	or	t5,s0,s1
65c02b48:	01803021 	move	a2,t4
65c02b4c:	27b00018 	addiu	s0,sp,24
65c02b50:	7c128e20 	seh	s1,s2
65c02b54:	02403821 	move	a3,s2
65c02b58:	afac0018 	sw	t4,24(sp)
65c02b5c:	afad0024 	sw	t5,36(sp)
65c02b60:	afb1001c 	sw	s1,28(sp)
65c02b64:	0d701603 	jal	65c0580c <sty_draw_sub_bitmap>
65c02b68:	afb00010 	sw	s0,16(sp)
65c02b6c:	8e74003c 	lw	s4,60(s3)
65c02b70:	8fa60028 	lw	a2,40(sp)
65c02b74:	828b000a 	lb	t3,10(s4)
65c02b78:	92830009 	lbu	v1,9(s4)
65c02b7c:	000b5200 	sll	t2,t3,0x8
65c02b80:	01432025 	or	a0,t2,v1
65c02b84:	00c42823 	subu	a1,a2,a0
65c02b88:	7c054e20 	seh	t1,a1
65c02b8c:	afa90018 	sw	t1,24(sp)
65c02b90:	8282000c 	lb	v0,12(s4)
65c02b94:	9288000b 	lbu	t0,11(s4)
65c02b98:	00023a00 	sll	a3,v0,0x8
65c02b9c:	00e8f825 	or	ra,a3,t0
65c02ba0:	025fc823 	subu	t9,s2,ra
65c02ba4:	7c19c620 	seh	t8,t9
65c02ba8:	afb8001c 	sw	t8,28(sp)
65c02bac:	928f0013 	lbu	t7,19(s4)
65c02bb0:	928e0012 	lbu	t6,18(s4)
65c02bb4:	000f6a00 	sll	t5,t7,0x8
65c02bb8:	8e640014 	lw	a0,20(s3)
65c02bbc:	01ae2825 	or	a1,t5,t6
65c02bc0:	02403821 	move	a3,s2
65c02bc4:	0d7015fd 	jal	65c057f4 <sty_draw_sub_picture_id>
65c02bc8:	afb00010 	sw	s0,16(sp)
65c02bcc:	8e680050 	lw	t0,80(s3)
65c02bd0:	8fb90038 	lw	t9,56(sp)
65c02bd4:	810c000e 	lb	t4,14(t0)
65c02bd8:	910b000d 	lbu	t3,13(t0)
65c02bdc:	8fa4003c 	lw	a0,60(sp)
65c02be0:	000c5200 	sll	t2,t4,0x8
65c02be4:	014b1825 	or	v1,t2,t3
65c02be8:	00992823 	subu	a1,a0,t9
65c02bec:	00a34821 	addu	t1,a1,v1
65c02bf0:	7c091620 	seh	v0,t1
65c02bf4:	afa20020 	sw	v0,32(sp)
65c02bf8:	81070010 	lb	a3,16(t0)
65c02bfc:	911f000f 	lbu	ra,15(t0)
65c02c00:	8e640014 	lw	a0,20(s3)
65c02c04:	8e65002c 	lw	a1,44(s3)
65c02c08:	00073200 	sll	a2,a3,0x8
65c02c0c:	00dfc025 	or	t8,a2,ra
65c02c10:	7c19a620 	seh	s4,t9
65c02c14:	03203021 	move	a2,t9
65c02c18:	02403821 	move	a3,s2
65c02c1c:	afb80024 	sw	t8,36(sp)
65c02c20:	afb40018 	sw	s4,24(sp)
65c02c24:	afb1001c 	sw	s1,28(sp)
65c02c28:	0d701603 	jal	65c0580c <sty_draw_sub_bitmap>
65c02c2c:	afb00010 	sw	s0,16(sp)
65c02c30:	8e67003c 	lw	a3,60(s3)
65c02c34:	8fa60038 	lw	a2,56(sp)
65c02c38:	80ef000a 	lb	t7,10(a3)
65c02c3c:	90ee0009 	lbu	t6,9(a3)
65c02c40:	000f6a00 	sll	t5,t7,0x8
65c02c44:	01ae6025 	or	t4,t5,t6
65c02c48:	00cc5823 	subu	t3,a2,t4
65c02c4c:	7c0b5620 	seh	t2,t3
65c02c50:	afaa0018 	sw	t2,24(sp)
65c02c54:	80e4000c 	lb	a0,12(a3)
65c02c58:	90e5000b 	lbu	a1,11(a3)
65c02c5c:	00044a00 	sll	t1,a0,0x8
65c02c60:	01254025 	or	t0,t1,a1
65c02c64:	02481823 	subu	v1,s2,t0
65c02c68:	7c031620 	seh	v0,v1
65c02c6c:	afa2001c 	sw	v0,28(sp)
65c02c70:	90ff0013 	lbu	ra,19(a3)
65c02c74:	90f90012 	lbu	t9,18(a3)
65c02c78:	001fc200 	sll	t8,ra,0x8
65c02c7c:	8e640014 	lw	a0,20(s3)
65c02c80:	03192825 	or	a1,t8,t9
65c02c84:	02403821 	move	a3,s2
65c02c88:	0d7015fd 	jal	65c057f4 <sty_draw_sub_picture_id>
65c02c8c:	afb00010 	sw	s0,16(sp)
65c02c90:	8e650050 	lw	a1,80(s3)
65c02c94:	8fa70040 	lw	a3,64(sp)
65c02c98:	80b4000e 	lb	s4,14(a1)
65c02c9c:	90af000d 	lbu	t7,13(a1)
65c02ca0:	8fad0044 	lw	t5,68(sp)
65c02ca4:	00147200 	sll	t6,s4,0x8
65c02ca8:	01cf6025 	or	t4,t6,t7
65c02cac:	01a75823 	subu	t3,t5,a3
65c02cb0:	016c5021 	addu	t2,t3,t4
65c02cb4:	7c0a2620 	seh	a0,t2
65c02cb8:	afa40020 	sw	a0,32(sp)
65c02cbc:	80a90010 	lb	t1,16(a1)
65c02cc0:	90a8000f 	lbu	t0,15(a1)
65c02cc4:	8e640014 	lw	a0,20(s3)
65c02cc8:	00093200 	sll	a2,t1,0x8
65c02ccc:	8e65002c 	lw	a1,44(s3)
65c02cd0:	00c81825 	or	v1,a2,t0
65c02cd4:	7c071620 	seh	v0,a3
65c02cd8:	00e03021 	move	a2,a3
65c02cdc:	02403821 	move	a3,s2
65c02ce0:	afa30024 	sw	v1,36(sp)
65c02ce4:	afb1001c 	sw	s1,28(sp)
65c02ce8:	afa20018 	sw	v0,24(sp)
65c02cec:	0d701603 	jal	65c0580c <sty_draw_sub_bitmap>
65c02cf0:	afb00010 	sw	s0,16(sp)
65c02cf4:	8e64003c 	lw	a0,60(s3)
65c02cf8:	8fa60040 	lw	a2,64(sp)
65c02cfc:	809f000a 	lb	ra,10(a0)
65c02d00:	90990009 	lbu	t9,9(a0)
65c02d04:	001fc200 	sll	t8,ra,0x8
65c02d08:	0319a025 	or	s4,t8,t9
65c02d0c:	00d48823 	subu	s1,a2,s4
65c02d10:	7c117e20 	seh	t7,s1
65c02d14:	afaf0018 	sw	t7,24(sp)
65c02d18:	808e000c 	lb	t6,12(a0)
65c02d1c:	908d000b 	lbu	t5,11(a0)
65c02d20:	000e6200 	sll	t4,t6,0x8
65c02d24:	018d5825 	or	t3,t4,t5
65c02d28:	024b5023 	subu	t2,s2,t3
65c02d2c:	7c0a4e20 	seh	t1,t2
65c02d30:	afa9001c 	sw	t1,28(sp)
65c02d34:	90880013 	lbu	t0,19(a0)
65c02d38:	90870012 	lbu	a3,18(a0)
65c02d3c:	00082a00 	sll	a1,t0,0x8
65c02d40:	8e640014 	lw	a0,20(s3)
65c02d44:	00a72825 	or	a1,a1,a3
65c02d48:	3c1465c1 	lui	s4,0x65c1
65c02d4c:	02403821 	move	a3,s2
65c02d50:	0d7015fd 	jal	65c057f4 <sty_draw_sub_picture_id>
65c02d54:	afb00010 	sw	s0,16(sp)
65c02d58:	8e838a6c 	lw	v1,-30100(s4)
65c02d5c:	24020002 	li	v0,2
65c02d60:	106200aa 	beq	v1,v0,65c0300c <drawDateBar+0x5f0>
65c02d64:	3c1165c1 	lui	s1,0x65c1
65c02d68:	8e3f8c90 	lw	ra,-29552(s1)
65c02d6c:	3c061062 	lui	a2,0x1062
65c02d70:	34c74dd3 	ori	a3,a2,0x4dd3
65c02d74:	03e70018 	mult	ra,a3
65c02d78:	001fc7c3 	sra	t8,ra,0x1f
65c02d7c:	0000c810 	mfhi	t9
65c02d80:	8fa60028 	lw	a2,40(sp)
65c02d84:	00192983 	sra	a1,t9,0x6
65c02d88:	00b82823 	subu	a1,a1,t8
65c02d8c:	02602021 	move	a0,s3
65c02d90:	0d700a67 	jal	65c0299c <drawWhiteNumPic>
65c02d94:	02403821 	move	a3,s2
65c02d98:	8e2d8c90 	lw	t5,-29552(s1)
65c02d9c:	3c0351eb 	lui	v1,0x51eb
65c02da0:	346f851f 	ori	t7,v1,0x851f
65c02da4:	01af0018 	mult	t5,t7
65c02da8:	000d77c3 	sra	t6,t5,0x1f
65c02dac:	00006010 	mfhi	t4
65c02db0:	3c106666 	lui	s0,0x6666
65c02db4:	000c4143 	sra	t0,t4,0x5
65c02db8:	010e3823 	subu	a3,t0,t6
65c02dbc:	36106667 	ori	s0,s0,0x6667
65c02dc0:	00f00018 	mult	a3,s0
65c02dc4:	00075fc3 	sra	t3,a3,0x1f
65c02dc8:	00002010 	mfhi	a0
65c02dcc:	00041083 	sra	v0,a0,0x2
65c02dd0:	004b5023 	subu	t2,v0,t3
65c02dd4:	000a4880 	sll	t1,t2,0x2
65c02dd8:	012a3021 	addu	a2,t1,t2
65c02ddc:	0006f840 	sll	ra,a2,0x1
65c02de0:	8fa6002c 	lw	a2,44(sp)
65c02de4:	00ff2823 	subu	a1,a3,ra
65c02de8:	02602021 	move	a0,s3
65c02dec:	0d700a67 	jal	65c0299c <drawWhiteNumPic>
65c02df0:	02403821 	move	a3,s2
65c02df4:	8e398c90 	lw	t9,-29552(s1)
65c02df8:	8fa60030 	lw	a2,48(sp)
65c02dfc:	03300018 	mult	t9,s0
65c02e00:	00192fc3 	sra	a1,t9,0x1f
65c02e04:	0000c010 	mfhi	t8
65c02e08:	02403821 	move	a3,s2
65c02e0c:	00181883 	sra	v1,t8,0x2
65c02e10:	00655823 	subu	t3,v1,a1
65c02e14:	01700018 	mult	t3,s0
65c02e18:	000b6fc3 	sra	t5,t3,0x1f
65c02e1c:	00007810 	mfhi	t7
65c02e20:	000f6083 	sra	t4,t7,0x2
65c02e24:	018d7023 	subu	t6,t4,t5
65c02e28:	000e4080 	sll	t0,t6,0x2
65c02e2c:	010e2021 	addu	a0,t0,t6
65c02e30:	00041040 	sll	v0,a0,0x1
65c02e34:	01622823 	subu	a1,t3,v0
65c02e38:	0d700a67 	jal	65c0299c <drawWhiteNumPic>
65c02e3c:	02602021 	move	a0,s3
65c02e40:	8e388c90 	lw	t8,-29552(s1)
65c02e44:	8fa60034 	lw	a2,52(sp)
65c02e48:	03100018 	mult	t8,s0
65c02e4c:	001857c3 	sra	t2,t8,0x1f
65c02e50:	00008010 	mfhi	s0
65c02e54:	02602021 	move	a0,s3
65c02e58:	00104883 	sra	t1,s0,0x2
65c02e5c:	012a3823 	subu	a3,t1,t2
65c02e60:	0007f880 	sll	ra,a3,0x2
65c02e64:	03e7c821 	addu	t9,ra,a3
65c02e68:	00198840 	sll	s1,t9,0x1
65c02e6c:	03112823 	subu	a1,t8,s1
65c02e70:	0d700a67 	jal	65c0299c <drawWhiteNumPic>
65c02e74:	02403821 	move	a3,s2
65c02e78:	8e898a6c 	lw	t1,-30100(s4)
65c02e7c:	24110001 	li	s1,1
65c02e80:	113100aa 	beq	t1,s1,65c0312c <drawDateBar+0x710>
65c02e84:	3c1165c1 	lui	s1,0x65c1
65c02e88:	8e2c8c4c 	lw	t4,-29620(s1)
65c02e8c:	3c0d6666 	lui	t5,0x6666
65c02e90:	35b06667 	ori	s0,t5,0x6667
65c02e94:	01900018 	mult	t4,s0
65c02e98:	000c77c3 	sra	t6,t4,0x1f
65c02e9c:	00003010 	mfhi	a2
65c02ea0:	02602021 	move	a0,s3
65c02ea4:	00064083 	sra	t0,a2,0x2
65c02ea8:	8fa60038 	lw	a2,56(sp)
65c02eac:	010e2823 	subu	a1,t0,t6
65c02eb0:	0d700a67 	jal	65c0299c <drawWhiteNumPic>
65c02eb4:	02403821 	move	a3,s2
65c02eb8:	8e3f8c4c 	lw	ra,-29620(s1)
65c02ebc:	8fa6003c 	lw	a2,60(sp)
65c02ec0:	03f00018 	mult	ra,s0
65c02ec4:	001f17c3 	sra	v0,ra,0x1f
65c02ec8:	00002010 	mfhi	a0
65c02ecc:	00045883 	sra	t3,a0,0x2
65c02ed0:	01625023 	subu	t2,t3,v0
65c02ed4:	000a4880 	sll	t1,t2,0x2
65c02ed8:	012a3821 	addu	a3,t1,t2
65c02edc:	0007c840 	sll	t9,a3,0x1
65c02ee0:	03f92823 	subu	a1,ra,t9
65c02ee4:	02602021 	move	a0,s3
65c02ee8:	0d700a67 	jal	65c0299c <drawWhiteNumPic>
65c02eec:	02403821 	move	a3,s2
65c02ef0:	8e8f8a6c 	lw	t7,-30100(s4)
65c02ef4:	15e00023 	bnez	t7,65c02f84 <drawDateBar+0x568>
65c02ef8:	3c1165c1 	lui	s1,0x65c1
65c02efc:	8e228c8c 	lw	v0,-29556(s1)
65c02f00:	3c086666 	lui	t0,0x6666
65c02f04:	35106667 	ori	s0,t0,0x6667
65c02f08:	00500018 	mult	v0,s0
65c02f0c:	00025fc3 	sra	t3,v0,0x1f
65c02f10:	00002010 	mfhi	a0
65c02f14:	8fa60040 	lw	a2,64(sp)
65c02f18:	00045083 	sra	t2,a0,0x2
65c02f1c:	014b2823 	subu	a1,t2,t3
65c02f20:	02602021 	move	a0,s3
65c02f24:	0d700a47 	jal	65c0291c <drawYellowNumPic>
65c02f28:	02403821 	move	a3,s2
65c02f2c:	8e238c8c 	lw	v1,-29556(s1)
65c02f30:	8fa60044 	lw	a2,68(sp)
65c02f34:	00700018 	mult	v1,s0
65c02f38:	00033fc3 	sra	a3,v1,0x1f
65c02f3c:	00004810 	mfhi	t1
65c02f40:	02602021 	move	a0,s3
65c02f44:	0009f883 	sra	ra,t1,0x2
65c02f48:	03e7c823 	subu	t9,ra,a3
65c02f4c:	0019c080 	sll	t8,t9,0x2
65c02f50:	03192821 	addu	a1,t8,t9
65c02f54:	0005a040 	sll	s4,a1,0x1
65c02f58:	00742823 	subu	a1,v1,s4
65c02f5c:	0d700a47 	jal	65c0291c <drawYellowNumPic>
65c02f60:	02403821 	move	a3,s2
65c02f64:	8fbf005c 	lw	ra,92(sp)
65c02f68:	8fb40058 	lw	s4,88(sp)
65c02f6c:	8fb30054 	lw	s3,84(sp)
65c02f70:	8fb20050 	lw	s2,80(sp)
65c02f74:	8fb1004c 	lw	s1,76(sp)
65c02f78:	8fb00048 	lw	s0,72(sp)
65c02f7c:	03e00008 	jr	ra
65c02f80:	27bd0060 	addiu	sp,sp,96
65c02f84:	8e278c8c 	lw	a3,-29556(s1)
65c02f88:	3c096666 	lui	t1,0x6666
65c02f8c:	35306667 	ori	s0,t1,0x6667
65c02f90:	00f00018 	mult	a3,s0
65c02f94:	0007ffc3 	sra	ra,a3,0x1f
65c02f98:	00003010 	mfhi	a2
65c02f9c:	02602021 	move	a0,s3
65c02fa0:	0006c883 	sra	t9,a2,0x2
65c02fa4:	8fa60040 	lw	a2,64(sp)
65c02fa8:	033f2823 	subu	a1,t9,ra
65c02fac:	0d700a67 	jal	65c0299c <drawWhiteNumPic>
65c02fb0:	02403821 	move	a3,s2
65c02fb4:	8e2c8c8c 	lw	t4,-29556(s1)
65c02fb8:	8fa60044 	lw	a2,68(sp)
65c02fbc:	01900018 	mult	t4,s0
65c02fc0:	000c2fc3 	sra	a1,t4,0x1f
65c02fc4:	0000c010 	mfhi	t8
65c02fc8:	02602021 	move	a0,s3
65c02fcc:	00181883 	sra	v1,t8,0x2
65c02fd0:	0065a023 	subu	s4,v1,a1
65c02fd4:	00147880 	sll	t7,s4,0x2
65c02fd8:	01f46821 	addu	t5,t7,s4
65c02fdc:	000d7040 	sll	t6,t5,0x1
65c02fe0:	02403821 	move	a3,s2
65c02fe4:	0d700a67 	jal	65c0299c <drawWhiteNumPic>
65c02fe8:	018e2823 	subu	a1,t4,t6
65c02fec:	8fbf005c 	lw	ra,92(sp)
65c02ff0:	8fb40058 	lw	s4,88(sp)
65c02ff4:	8fb30054 	lw	s3,84(sp)
65c02ff8:	8fb20050 	lw	s2,80(sp)
65c02ffc:	8fb1004c 	lw	s1,76(sp)
65c03000:	8fb00048 	lw	s0,72(sp)
65c03004:	03e00008 	jr	ra
65c03008:	27bd0060 	addiu	sp,sp,96
65c0300c:	8e2f8c90 	lw	t7,-29552(s1)
65c03010:	3c061062 	lui	a2,0x1062
65c03014:	34c54dd3 	ori	a1,a2,0x4dd3
65c03018:	01e50018 	mult	t7,a1
65c0301c:	000f6fc3 	sra	t5,t7,0x1f
65c03020:	00001810 	mfhi	v1
65c03024:	8fa60028 	lw	a2,40(sp)
65c03028:	00036183 	sra	t4,v1,0x6
65c0302c:	018d2823 	subu	a1,t4,t5
65c03030:	02602021 	move	a0,s3
65c03034:	0d700a47 	jal	65c0291c <drawYellowNumPic>
65c03038:	02403821 	move	a3,s2
65c0303c:	8e248c90 	lw	a0,-29552(s1)
65c03040:	3c0e51eb 	lui	t6,0x51eb
65c03044:	35c8851f 	ori	t0,t6,0x851f
65c03048:	00880018 	mult	a0,t0
65c0304c:	000417c3 	sra	v0,a0,0x1f
65c03050:	00005810 	mfhi	t3
65c03054:	3c106666 	lui	s0,0x6666
65c03058:	000b5143 	sra	t2,t3,0x5
65c0305c:	01427823 	subu	t7,t2,v0
65c03060:	36106667 	ori	s0,s0,0x6667
65c03064:	01f00018 	mult	t7,s0
65c03068:	000f3fc3 	sra	a3,t7,0x1f
65c0306c:	00004810 	mfhi	t1
65c03070:	02602021 	move	a0,s3
65c03074:	0009f883 	sra	ra,t1,0x2
65c03078:	03e7c823 	subu	t9,ra,a3
65c0307c:	0019c080 	sll	t8,t9,0x2
65c03080:	03193021 	addu	a2,t8,t9
65c03084:	00062840 	sll	a1,a2,0x1
65c03088:	8fa6002c 	lw	a2,44(sp)
65c0308c:	01e52823 	subu	a1,t7,a1
65c03090:	0d700a47 	jal	65c0291c <drawYellowNumPic>
65c03094:	02403821 	move	a3,s2
65c03098:	8e238c90 	lw	v1,-29552(s1)
65c0309c:	8fa60030 	lw	a2,48(sp)
65c030a0:	00700018 	mult	v1,s0
65c030a4:	000367c3 	sra	t4,v1,0x1f
65c030a8:	00006810 	mfhi	t5
65c030ac:	000d7083 	sra	t6,t5,0x2
65c030b0:	01cc3823 	subu	a3,t6,t4
65c030b4:	00f00018 	mult	a3,s0
65c030b8:	000727c3 	sra	a0,a3,0x1f
65c030bc:	00004010 	mfhi	t0
65c030c0:	00085883 	sra	t3,t0,0x2
65c030c4:	01641023 	subu	v0,t3,a0
65c030c8:	00025080 	sll	t2,v0,0x2
65c030cc:	01424821 	addu	t1,t2,v0
65c030d0:	0009f840 	sll	ra,t1,0x1
65c030d4:	00ff2823 	subu	a1,a3,ra
65c030d8:	02602021 	move	a0,s3
65c030dc:	0d700a47 	jal	65c0291c <drawYellowNumPic>
65c030e0:	02403821 	move	a3,s2
65c030e4:	8e238c90 	lw	v1,-29552(s1)
65c030e8:	8fa60034 	lw	a2,52(sp)
65c030ec:	00700018 	mult	v1,s0
65c030f0:	0003c7c3 	sra	t8,v1,0x1f
65c030f4:	0000c810 	mfhi	t9
65c030f8:	02602021 	move	a0,s3
65c030fc:	00197883 	sra	t7,t9,0x2
65c03100:	01f88023 	subu	s0,t7,t8
65c03104:	00108880 	sll	s1,s0,0x2
65c03108:	02302821 	addu	a1,s1,s0
65c0310c:	00056840 	sll	t5,a1,0x1
65c03110:	006d2823 	subu	a1,v1,t5
65c03114:	0d700a47 	jal	65c0291c <drawYellowNumPic>
65c03118:	02403821 	move	a3,s2
65c0311c:	8e898a6c 	lw	t1,-30100(s4)
65c03120:	24110001 	li	s1,1
65c03124:	1531ff58 	bne	t1,s1,65c02e88 <drawDateBar+0x46c>
65c03128:	3c1165c1 	lui	s1,0x65c1
65c0312c:	8e258c4c 	lw	a1,-29620(s1)
65c03130:	3c186666 	lui	t8,0x6666
65c03134:	37106667 	ori	s0,t8,0x6667
65c03138:	00b00018 	mult	a1,s0
65c0313c:	00057fc3 	sra	t7,a1,0x1f
65c03140:	00001810 	mfhi	v1
65c03144:	8fa60038 	lw	a2,56(sp)
65c03148:	00036883 	sra	t5,v1,0x2
65c0314c:	01af2823 	subu	a1,t5,t7
65c03150:	02602021 	move	a0,s3
65c03154:	0d700a47 	jal	65c0291c <drawYellowNumPic>
65c03158:	02403821 	move	a3,s2
65c0315c:	8e2b8c4c 	lw	t3,-29620(s1)
65c03160:	8fa6003c 	lw	a2,60(sp)
65c03164:	01700018 	mult	t3,s0
65c03168:	000b77c3 	sra	t6,t3,0x1f
65c0316c:	00006010 	mfhi	t4
65c03170:	02403821 	move	a3,s2
65c03174:	000c4083 	sra	t0,t4,0x2
65c03178:	010e8023 	subu	s0,t0,t6
65c0317c:	00102080 	sll	a0,s0,0x2
65c03180:	00901021 	addu	v0,a0,s0
65c03184:	00025040 	sll	t2,v0,0x1
65c03188:	016a2823 	subu	a1,t3,t2
65c0318c:	0d700a47 	jal	65c0291c <drawYellowNumPic>
65c03190:	02602021 	move	a0,s3
65c03194:	1000ff57 	b	65c02ef4 <drawDateBar+0x4d8>
65c03198:	8e8f8a6c 	lw	t7,-30100(s4)

65c0319c <drawCurDay>:
65c0319c:	27bdffc0 	addiu	sp,sp,-64
65c031a0:	afb50034 	sw	s5,52(sp)
65c031a4:	afb40030 	sw	s4,48(sp)
65c031a8:	afb3002c 	sw	s3,44(sp)
65c031ac:	afb20028 	sw	s2,40(sp)
65c031b0:	afb10024 	sw	s1,36(sp)
65c031b4:	afb00020 	sw	s0,32(sp)
65c031b8:	afbf0038 	sw	ra,56(sp)
65c031bc:	3c1565c1 	lui	s5,0x65c1
65c031c0:	00809021 	move	s2,a0
65c031c4:	3c1465c1 	lui	s4,0x65c1
65c031c8:	8ea48c68 	lw	a0,-29592(s5)
65c031cc:	8e4e0054 	lw	t6,84(s2)
65c031d0:	8e9f8c88 	lw	ra,-29560(s4)
65c031d4:	3c0365c1 	lui	v1,0x65c1
65c031d8:	24718c50 	addiu	s1,v1,-29616
65c031dc:	0004c880 	sll	t9,a0,0x2
65c031e0:	3c0265c1 	lui	v0,0x65c1
65c031e4:	03317821 	addu	t7,t9,s1
65c031e8:	8e490064 	lw	t1,100(s2)
65c031ec:	24508c6c 	addiu	s0,v0,-29588
65c031f0:	91cd0013 	lbu	t5,19(t6)
65c031f4:	001fc080 	sll	t8,ra,0x2
65c031f8:	03109821 	addu	s3,t8,s0
65c031fc:	8dea0000 	lw	t2,0(t7)
65c03200:	91cc0012 	lbu	t4,18(t6)
65c03204:	000d5a00 	sll	t3,t5,0x8
65c03208:	8e660000 	lw	a2,0(s3)
65c0320c:	8e440014 	lw	a0,20(s2)
65c03210:	89330018 	lwl	s3,24(t1)
65c03214:	016c2825 	or	a1,t3,t4
65c03218:	2547ffff 	addiu	a3,t2,-1
65c0321c:	0d7015f7 	jal	65c057dc <sty_draw_picture_id>
65c03220:	99330015 	lwr	s3,21(t1)
65c03224:	8ea88c68 	lw	t0,-29592(s5)
65c03228:	8e868c88 	lw	a2,-29560(s4)
65c0322c:	00083880 	sll	a3,t0,0x2
65c03230:	00f11821 	addu	v1,a3,s1
65c03234:	00062880 	sll	a1,a2,0x2
65c03238:	00b02021 	addu	a0,a1,s0
65c0323c:	8c6a0000 	lw	t2,0(v1)
65c03240:	8c940000 	lw	s4,0(a0)
65c03244:	8e500054 	lw	s0,84(s2)
65c03248:	2542ffff 	addiu	v0,t2,-1
65c0324c:	a7a2001a 	sh	v0,26(sp)
65c03250:	a7b40018 	sh	s4,24(sp)
65c03254:	821f000e 	lb	ra,14(s0)
65c03258:	9219000d 	lbu	t9,13(s0)
65c0325c:	001fc200 	sll	t8,ra,0x8
65c03260:	0319a825 	or	s5,t8,t9
65c03264:	02958821 	addu	s1,s4,s5
65c03268:	a7b1001c 	sh	s1,28(sp)
65c0326c:	820f0010 	lb	t7,16(s0)
65c03270:	920d000f 	lbu	t5,15(s0)
65c03274:	3c0e65c1 	lui	t6,0x65c1
65c03278:	000f6200 	sll	t4,t7,0x8
65c0327c:	8dc98c8c 	lw	t1,-29556(t6)
65c03280:	018d5825 	or	t3,t4,t5
65c03284:	3c0765c1 	lui	a3,0x65c1
65c03288:	8e430068 	lw	v1,104(s2)
65c0328c:	00092880 	sll	a1,t1,0x2
65c03290:	24e68014 	addiu	a2,a3,-32748
65c03294:	014b4021 	addu	t0,t2,t3
65c03298:	a7a8001e 	sh	t0,30(sp)
65c0329c:	00a62021 	addu	a0,a1,a2
65c032a0:	8c85fffc 	lw	a1,-4(a0)
65c032a4:	9067001c 	lbu	a3,28(v1)
65c032a8:	02402021 	move	a0,s2
65c032ac:	27a60018 	addiu	a2,sp,24
65c032b0:	24020002 	li	v0,2
65c032b4:	afb30010 	sw	s3,16(sp)
65c032b8:	0d7009f2 	jal	65c027c8 <drawStrAnyWhere>
65c032bc:	afa20014 	sw	v0,20(sp)
65c032c0:	8fbf0038 	lw	ra,56(sp)
65c032c4:	8fb50034 	lw	s5,52(sp)
65c032c8:	8fb40030 	lw	s4,48(sp)
65c032cc:	8fb3002c 	lw	s3,44(sp)
65c032d0:	8fb20028 	lw	s2,40(sp)
65c032d4:	8fb10024 	lw	s1,36(sp)
65c032d8:	8fb00020 	lw	s0,32(sp)
65c032dc:	03e00008 	jr	ra
65c032e0:	27bd0040 	addiu	sp,sp,64

65c032e4 <drawInfoBar>:
65c032e4:	27bdff68 	addiu	sp,sp,-152
65c032e8:	3c0b65c1 	lui	t3,0x65c1
65c032ec:	3c0a65c1 	lui	t2,0x65c1
65c032f0:	3c0965c1 	lui	t1,0x65c1
65c032f4:	afbf0094 	sw	ra,148(sp)
65c032f8:	8d458c4c 	lw	a1,-29620(t2)
65c032fc:	8d688c90 	lw	t0,-29552(t3)
65c03300:	afb40090 	sw	s4,144(sp)
65c03304:	afb3008c 	sw	s3,140(sp)
65c03308:	afb20088 	sw	s2,136(sp)
65c0330c:	00809821 	move	s3,a0
65c03310:	afb10084 	sw	s1,132(sp)
65c03314:	8d248c8c 	lw	a0,-29556(t1)
65c03318:	afb00080 	sw	s0,128(sp)
65c0331c:	8e670064 	lw	a3,100(s3)
65c03320:	afa80060 	sw	t0,96(sp)
65c03324:	afa50064 	sw	a1,100(sp)
65c03328:	afa40068 	sw	a0,104(sp)
65c0332c:	88e50014 	lwl	a1,20(a3)
65c03330:	8e640014 	lw	a0,20(s3)
65c03334:	98e50011 	lwr	a1,17(a3)
65c03338:	0d701af4 	jal	65c06bd0 <gui_dc_set_color>
65c0333c:	27b20060 	addiu	s2,sp,96
65c03340:	8e640014 	lw	a0,20(s3)
65c03344:	0d701af1 	jal	65c06bc4 <gui_dc_set_text_mode>
65c03348:	24050002 	li	a1,2
65c0334c:	8e660064 	lw	a2,100(s3)
65c03350:	8e640014 	lw	a0,20(s3)
65c03354:	90c5001c 	lbu	a1,28(a2)
65c03358:	0d701af7 	jal	65c06bdc <gui_dc_set_font_size>
65c0335c:	27b10070 	addiu	s1,sp,112
65c03360:	8e640014 	lw	a0,20(s3)
65c03364:	0d701afa 	jal	65c06be8 <gui_dc_set_pen_size>
65c03368:	24050001 	li	a1,1
65c0336c:	0d700351 	jal	65c00d44 <get_language_mode>
65c03370:	00000000 	nop
65c03374:	00408021 	move	s0,v0
65c03378:	3c0265c1 	lui	v0,0x65c1
65c0337c:	24548bd4 	addiu	s4,v0,-29740
65c03380:	02802021 	move	a0,s4
65c03384:	02402821 	move	a1,s2
65c03388:	02203021 	move	a2,s1
65c0338c:	0d70127b 	jal	65c049ec <getLunarString>
65c03390:	02003821 	move	a3,s0
65c03394:	02402821 	move	a1,s2
65c03398:	02203021 	move	a2,s1
65c0339c:	02003821 	move	a3,s0
65c033a0:	0d701011 	jal	65c04044 <getHolidayStr>
65c033a4:	27a40018 	addiu	a0,sp,24
65c033a8:	24030001 	li	v1,1
65c033ac:	10430060 	beq	v0,v1,65c03530 <drawInfoBar+0x24c>
65c033b0:	3c0c65c0 	lui	t4,0x65c0
65c033b4:	8e640064 	lw	a0,100(s3)
65c033b8:	8e6c003c 	lw	t4,60(s3)
65c033bc:	8083000a 	lb	v1,10(a0)
65c033c0:	8190000a 	lb	s0,10(t4)
65c033c4:	909f0009 	lbu	ra,9(a0)
65c033c8:	91980009 	lbu	t8,9(t4)
65c033cc:	0003ca00 	sll	t9,v1,0x8
65c033d0:	00107a00 	sll	t7,s0,0x8
65c033d4:	033f6825 	or	t5,t9,ra
65c033d8:	01f87025 	or	t6,t7,t8
65c033dc:	01ae5823 	subu	t3,t5,t6
65c033e0:	afab0050 	sw	t3,80(sp)
65c033e4:	808a000c 	lb	t2,12(a0)
65c033e8:	8182000c 	lb	v0,12(t4)
65c033ec:	9085000b 	lbu	a1,11(a0)
65c033f0:	9186000b 	lbu	a2,11(t4)
65c033f4:	000a3a00 	sll	a3,t2,0x8
65c033f8:	00024a00 	sll	t1,v0,0x8
65c033fc:	00e59025 	or	s2,a3,a1
65c03400:	01264025 	or	t0,t1,a2
65c03404:	02488823 	subu	s1,s2,t0
65c03408:	afb10054 	sw	s1,84(sp)
65c0340c:	8083000e 	lb	v1,14(a0)
65c03410:	9090000d 	lbu	s0,13(a0)
65c03414:	0003fa00 	sll	ra,v1,0x8
65c03418:	03f0c825 	or	t9,ra,s0
65c0341c:	afb90058 	sw	t9,88(sp)
65c03420:	80980010 	lb	t8,16(a0)
65c03424:	908f000f 	lbu	t7,15(a0)
65c03428:	00187200 	sll	t6,t8,0x8
65c0342c:	01cf6825 	or	t5,t6,t7
65c03430:	afad005c 	sw	t5,92(sp)
65c03434:	918b0013 	lbu	t3,19(t4)
65c03438:	8087000c 	lb	a3,12(a0)
65c0343c:	808a000a 	lb	t2,10(a0)
65c03440:	90890009 	lbu	t1,9(a0)
65c03444:	9088000b 	lbu	t0,11(a0)
65c03448:	91820012 	lbu	v0,18(t4)
65c0344c:	8e640014 	lw	a0,20(s3)
65c03450:	000b2a00 	sll	a1,t3,0x8
65c03454:	000a3200 	sll	a2,t2,0x8
65c03458:	00079200 	sll	s2,a3,0x8
65c0345c:	02483825 	or	a3,s2,t0
65c03460:	00c93025 	or	a2,a2,t1
65c03464:	27b10050 	addiu	s1,sp,80
65c03468:	00a22825 	or	a1,a1,v0
65c0346c:	0d7015fd 	jal	65c057f4 <sty_draw_sub_picture_id>
65c03470:	afb10010 	sw	s1,16(sp)
65c03474:	8e720064 	lw	s2,100(s3)
65c03478:	8e640014 	lw	a0,20(s3)
65c0347c:	8243000a 	lb	v1,10(s2)
65c03480:	92500009 	lbu	s0,9(s2)
65c03484:	0003fa00 	sll	ra,v1,0x8
65c03488:	03f0c825 	or	t9,ra,s0
65c0348c:	a7b90048 	sh	t9,72(sp)
65c03490:	8258000c 	lb	t8,12(s2)
65c03494:	9253000b 	lbu	s3,11(s2)
65c03498:	00187a00 	sll	t7,t8,0x8
65c0349c:	01f37025 	or	t6,t7,s3
65c034a0:	a7ae004a 	sh	t6,74(sp)
65c034a4:	824d000a 	lb	t5,10(s2)
65c034a8:	824c000e 	lb	t4,14(s2)
65c034ac:	9247000d 	lbu	a3,13(s2)
65c034b0:	924b0009 	lbu	t3,9(s2)
65c034b4:	000d5200 	sll	t2,t5,0x8
65c034b8:	000c4a00 	sll	t1,t4,0x8
65c034bc:	014b2825 	or	a1,t2,t3
65c034c0:	01274025 	or	t0,t1,a3
65c034c4:	00a83021 	addu	a2,a1,t0
65c034c8:	24c2ffff 	addiu	v0,a2,-1
65c034cc:	a7a2004c 	sh	v0,76(sp)
65c034d0:	8251000c 	lb	s1,12(s2)
65c034d4:	82430010 	lb	v1,16(s2)
65c034d8:	9250000b 	lbu	s0,11(s2)
65c034dc:	9259000f 	lbu	t9,15(s2)
65c034e0:	0011fa00 	sll	ra,s1,0x8
65c034e4:	0003c200 	sll	t8,v1,0x8
65c034e8:	03f07825 	or	t7,ra,s0
65c034ec:	03199825 	or	s3,t8,t9
65c034f0:	01f37021 	addu	t6,t7,s3
65c034f4:	25cdffff 	addiu	t5,t6,-1
65c034f8:	02802821 	move	a1,s4
65c034fc:	27a60048 	addiu	a2,sp,72
65c03500:	24070002 	li	a3,2
65c03504:	a7ad004e 	sh	t5,78(sp)
65c03508:	0d701afd 	jal	65c06bf4 <gui_dc_display_string_in_rect>
65c0350c:	afa00010 	sw	zero,16(sp)
65c03510:	8fbf0094 	lw	ra,148(sp)
65c03514:	8fb40090 	lw	s4,144(sp)
65c03518:	8fb3008c 	lw	s3,140(sp)
65c0351c:	8fb20088 	lw	s2,136(sp)
65c03520:	8fb10084 	lw	s1,132(sp)
65c03524:	8fb00080 	lw	s0,128(sp)
65c03528:	03e00008 	jr	ra
65c0352c:	27bd0098 	addiu	sp,sp,152
65c03530:	258577a0 	addiu	a1,t4,30624
65c03534:	0d7019eb 	jal	65c067ac <strcat>
65c03538:	02802021 	move	a0,s4
65c0353c:	02802021 	move	a0,s4
65c03540:	0d7019eb 	jal	65c067ac <strcat>
65c03544:	27a50018 	addiu	a1,sp,24
65c03548:	1000ff9b 	b	65c033b8 <drawInfoBar+0xd4>
65c0354c:	8e640064 	lw	a0,100(s3)

65c03550 <rePaintWindowArea>:
65c03550:	27bdffe8 	addiu	sp,sp,-24
65c03554:	3c0265c1 	lui	v0,0x65c1
65c03558:	3c0365c1 	lui	v1,0x65c1
65c0355c:	8c458c4c 	lw	a1,-29620(v0)
65c03560:	afb00010 	sw	s0,16(sp)
65c03564:	3c0765c1 	lui	a3,0x65c1
65c03568:	00808021 	move	s0,a0
65c0356c:	8c648c90 	lw	a0,-29552(v1)
65c03570:	24e78c48 	addiu	a3,a3,-29624
65c03574:	afbf0014 	sw	ra,20(sp)
65c03578:	0d700f2b 	jal	65c03cac <setCurYMD>
65c0357c:	24060001 	li	a2,1
65c03580:	0d700362 	jal	65c00d88 <paintCalendarTable>
65c03584:	02002021 	move	a0,s0
65c03588:	0d700c67 	jal	65c0319c <drawCurDay>
65c0358c:	02002021 	move	a0,s0
65c03590:	0d700a87 	jal	65c02a1c <drawDateBar>
65c03594:	02002021 	move	a0,s0
65c03598:	02002021 	move	a0,s0
65c0359c:	8fbf0014 	lw	ra,20(sp)
65c035a0:	8fb00010 	lw	s0,16(sp)
65c035a4:	09700cb9 	j	65c032e4 <drawInfoBar>
65c035a8:	27bd0018 	addiu	sp,sp,24

65c035ac <isValid>:
65c035ac:	8c830000 	lw	v1,0(a0)
65c035b0:	3c040024 	lui	a0,0x24
65c035b4:	34820785 	ori	v0,a0,0x785
65c035b8:	03e00008 	jr	ra
65c035bc:	0043102b 	sltu	v0,v0,v1

65c035c0 <julianToGregorian>:
65c035c0:	3c0cffe5 	lui	t4,0xffe5
65c035c4:	358bbce1 	ori	t3,t4,0xbce1
65c035c8:	008b2021 	addu	a0,a0,t3
65c035cc:	00044080 	sll	t0,a0,0x2
65c035d0:	3c03396b 	lui	v1,0x396b
65c035d4:	250dffff 	addiu	t5,t0,-1
65c035d8:	346206bd 	ori	v0,v1,0x6bd
65c035dc:	01a20018 	mult	t5,v0
65c035e0:	000dcfc3 	sra	t9,t5,0x1f
65c035e4:	00007010 	mfhi	t6
65c035e8:	3c0a0002 	lui	t2,0x2
65c035ec:	000e4bc3 	sra	t1,t6,0xf
65c035f0:	01397023 	subu	t6,t1,t9
65c035f4:	35583ab1 	ori	t8,t2,0x3ab1
65c035f8:	71d87802 	mul	t7,t6,t8
65c035fc:	3c02166d 	lui	v0,0x166d
65c03600:	010f6023 	subu	t4,t0,t7
65c03604:	258bffff 	addiu	t3,t4,-1
65c03608:	000b1882 	srl	v1,t3,0x2
65c0360c:	00032080 	sll	a0,v1,0x2
65c03610:	248d0003 	addiu	t5,a0,3
65c03614:	3459b073 	ori	t9,v0,0xb073
65c03618:	01b90019 	multu	t5,t9
65c0361c:	241805b5 	li	t8,1461
65c03620:	00005010 	mfhi	t2
65c03624:	3c0dd62b 	lui	t5,0xd62b
65c03628:	000a51c2 	srl	t2,t2,0x7
65c0362c:	71587802 	mul	t7,t2,t8
65c03630:	35a280d7 	ori	v0,t5,0x80d7
65c03634:	008f4023 	subu	t0,a0,t7
65c03638:	250c0007 	addiu	t4,t0,7
65c0363c:	000c5882 	srl	t3,t4,0x2
65c03640:	000b1880 	sll	v1,t3,0x2
65c03644:	006b6021 	addu	t4,v1,t3
65c03648:	2599fffd 	addiu	t9,t4,-3
65c0364c:	03220018 	mult	t9,v0
65c03650:	001927c3 	sra	a0,t9,0x1f
65c03654:	0000c010 	mfhi	t8
65c03658:	240bff67 	li	t3,-153
65c0365c:	03197821 	addu	t7,t8,t9
65c03660:	000f41c3 	sra	t0,t7,0x7
65c03664:	01044023 	subu	t0,t0,a0
65c03668:	710b6802 	mul	t5,t0,t3
65c0366c:	3c036666 	lui	v1,0x6666
65c03670:	01ac1021 	addu	v0,t5,t4
65c03674:	24580002 	addiu	t8,v0,2
65c03678:	34796667 	ori	t9,v1,0x6667
65c0367c:	03190018 	mult	t8,t9
65c03680:	24040064 	li	a0,100
65c03684:	00007810 	mfhi	t7
65c03688:	71c45802 	mul	t3,t6,a0
65c0368c:	00186fc3 	sra	t5,t8,0x1f
65c03690:	000f6043 	sra	t4,t7,0x1
65c03694:	018d1823 	subu	v1,t4,t5
65c03698:	016a4821 	addu	t1,t3,t2
65c0369c:	aca90000 	sw	t1,0(a1)
65c036a0:	acc80000 	sw	t0,0(a2)
65c036a4:	ace30000 	sw	v1,0(a3)
65c036a8:	8cc50000 	lw	a1,0(a2)
65c036ac:	28a2000a 	slti	v0,a1,10
65c036b0:	24a40003 	addiu	a0,a1,3
65c036b4:	10400003 	beqz	v0,65c036c4 <julianToGregorian+0x104>
65c036b8:	24a3fff7 	addiu	v1,a1,-9
65c036bc:	03e00008 	jr	ra
65c036c0:	acc40000 	sw	a0,0(a2)
65c036c4:	03e00008 	jr	ra
65c036c8:	acc30000 	sw	v1,0(a2)

65c036cc <year>:
65c036cc:	27bdffd8 	addiu	sp,sp,-40
65c036d0:	afbf0020 	sw	ra,32(sp)
65c036d4:	8c840000 	lw	a0,0(a0)
65c036d8:	27a50010 	addiu	a1,sp,16
65c036dc:	27a60014 	addiu	a2,sp,20
65c036e0:	0d700d70 	jal	65c035c0 <julianToGregorian>
65c036e4:	27a70018 	addiu	a3,sp,24
65c036e8:	8fa20010 	lw	v0,16(sp)
65c036ec:	8fbf0020 	lw	ra,32(sp)
65c036f0:	03e00008 	jr	ra
65c036f4:	27bd0028 	addiu	sp,sp,40

65c036f8 <month>:
65c036f8:	27bdffd8 	addiu	sp,sp,-40
65c036fc:	afbf0020 	sw	ra,32(sp)
65c03700:	8c840000 	lw	a0,0(a0)
65c03704:	27a50010 	addiu	a1,sp,16
65c03708:	27a60014 	addiu	a2,sp,20
65c0370c:	0d700d70 	jal	65c035c0 <julianToGregorian>
65c03710:	27a70018 	addiu	a3,sp,24
65c03714:	8fa20014 	lw	v0,20(sp)
65c03718:	8fbf0020 	lw	ra,32(sp)
65c0371c:	03e00008 	jr	ra
65c03720:	27bd0028 	addiu	sp,sp,40

65c03724 <day>:
65c03724:	27bdffd8 	addiu	sp,sp,-40
65c03728:	afbf0020 	sw	ra,32(sp)
65c0372c:	8c840000 	lw	a0,0(a0)
65c03730:	27a50010 	addiu	a1,sp,16
65c03734:	27a60014 	addiu	a2,sp,20
65c03738:	0d700d70 	jal	65c035c0 <julianToGregorian>
65c0373c:	27a70018 	addiu	a3,sp,24
65c03740:	8fa20018 	lw	v0,24(sp)
65c03744:	8fbf0020 	lw	ra,32(sp)
65c03748:	03e00008 	jr	ra
65c0374c:	27bd0028 	addiu	sp,sp,40

65c03750 <dayOfWeek>:
65c03750:	8c850000 	lw	a1,0(a0)
65c03754:	3c0c2492 	lui	t4,0x2492
65c03758:	358b4925 	ori	t3,t4,0x4925
65c0375c:	00ab0019 	multu	a1,t3
65c03760:	00004010 	mfhi	t0
65c03764:	00a85023 	subu	t2,a1,t0
65c03768:	000a4842 	srl	t1,t2,0x1
65c0376c:	01093821 	addu	a3,t0,t1
65c03770:	00071882 	srl	v1,a3,0x2
65c03774:	000330c0 	sll	a2,v1,0x3
65c03778:	00c32023 	subu	a0,a2,v1
65c0377c:	00a41023 	subu	v0,a1,a0
65c03780:	03e00008 	jr	ra
65c03784:	24420001 	addiu	v0,v0,1

65c03788 <gregorianToJulian>:
65c03788:	00a03821 	move	a3,a1
65c0378c:	2482076c 	addiu	v0,a0,1900
65c03790:	28830064 	slti	v1,a0,100
65c03794:	28a50003 	slti	a1,a1,3
65c03798:	0043200b 	movn	a0,v0,v1
65c0379c:	00c04021 	move	t0,a2
65c037a0:	10a00003 	beqz	a1,65c037b0 <gregorianToJulian+0x28>
65c037a4:	24e2fffd 	addiu	v0,a3,-3
65c037a8:	24e20009 	addiu	v0,a3,9
65c037ac:	2484ffff 	addiu	a0,a0,-1
65c037b0:	3c1951eb 	lui	t9,0x51eb
65c037b4:	3738851f 	ori	t8,t9,0x851f
65c037b8:	00980019 	multu	a0,t8
65c037bc:	240d0064 	li	t5,100
65c037c0:	00007010 	mfhi	t6
65c037c4:	000278c0 	sll	t7,v0,0x3
65c037c8:	000e1942 	srl	v1,t6,0x5
65c037cc:	706d6002 	mul	t4,v1,t5
65c037d0:	01e24821 	addu	t1,t7,v0
65c037d4:	3c0b0002 	lui	t3,0x2
65c037d8:	008c3023 	subu	a2,a0,t4
65c037dc:	00093900 	sll	a3,t1,0x4
65c037e0:	356a3ab1 	ori	t2,t3,0x3ab1
65c037e4:	240405b5 	li	a0,1461
65c037e8:	70c47002 	mul	t6,a2,a0
65c037ec:	706a7802 	mul	t7,v1,t2
65c037f0:	01272821 	addu	a1,t1,a3
65c037f4:	3c02cccc 	lui	v0,0xcccc
65c037f8:	3458cccd 	ori	t8,v0,0xcccd
65c037fc:	24b90002 	addiu	t9,a1,2
65c03800:	03380019 	multu	t9,t8
65c03804:	000f6082 	srl	t4,t7,0x2
65c03808:	00005010 	mfhi	t2
65c0380c:	000e6882 	srl	t5,t6,0x2
65c03810:	018d5821 	addu	t3,t4,t5
65c03814:	010b4821 	addu	t1,t0,t3
65c03818:	3c07001a 	lui	a3,0x1a
65c0381c:	000a4082 	srl	t0,t2,0x2
65c03820:	01283021 	addu	a2,t1,t0
65c03824:	34e4431f 	ori	a0,a3,0x431f
65c03828:	03e00008 	jr	ra
65c0382c:	00c41021 	addu	v0,a2,a0

65c03830 <dayOfYear>:
65c03830:	27bdffe8 	addiu	sp,sp,-24
65c03834:	afbf0014 	sw	ra,20(sp)
65c03838:	afb00010 	sw	s0,16(sp)
65c0383c:	0d700db3 	jal	65c036cc <year>
65c03840:	00808021 	move	s0,a0
65c03844:	00402021 	move	a0,v0
65c03848:	24050001 	li	a1,1
65c0384c:	0d700de2 	jal	65c03788 <gregorianToJulian>
65c03850:	24060001 	li	a2,1
65c03854:	8e040000 	lw	a0,0(s0)
65c03858:	8fbf0014 	lw	ra,20(sp)
65c0385c:	00821823 	subu	v1,a0,v0
65c03860:	8fb00010 	lw	s0,16(sp)
65c03864:	24620001 	addiu	v0,v1,1
65c03868:	03e00008 	jr	ra
65c0386c:	27bd0018 	addiu	sp,sp,24

65c03870 <isLeapYear>:
65c03870:	3c0751eb 	lui	a3,0x51eb
65c03874:	34e6851f 	ori	a2,a3,0x851f
65c03878:	00860018 	mult	a0,a2
65c0387c:	30820003 	andi	v0,a0,0x3
65c03880:	00002810 	mfhi	a1
65c03884:	00001810 	mfhi	v1
65c03888:	000531c3 	sra	a2,a1,0x7
65c0388c:	00031943 	sra	v1,v1,0x5
65c03890:	00003821 	move	a3,zero
65c03894:	14400007 	bnez	v0,65c038b4 <isLeapYear+0x44>
65c03898:	00042fc3 	sra	a1,a0,0x1f
65c0389c:	00655823 	subu	t3,v1,a1
65c038a0:	240a0064 	li	t2,100
65c038a4:	716a4002 	mul	t0,t3,t2
65c038a8:	00884823 	subu	t1,a0,t0
65c038ac:	55200007 	bnezl	t1,65c038cc <isLeapYear+0x5c>
65c038b0:	24070001 	li	a3,1
65c038b4:	00c57823 	subu	t7,a2,a1
65c038b8:	240e0190 	li	t6,400
65c038bc:	71ee6802 	mul	t5,t7,t6
65c038c0:	008d6023 	subu	t4,a0,t5
65c038c4:	51800001 	beqzl	t4,65c038cc <isLeapYear+0x5c>
65c038c8:	24070001 	li	a3,1
65c038cc:	03e00008 	jr	ra
65c038d0:	00e01021 	move	v0,a3

65c038d4 <daysInMonth>:
65c038d4:	27bdffd8 	addiu	sp,sp,-40
65c038d8:	afb00020 	sw	s0,32(sp)
65c038dc:	afbf0024 	sw	ra,36(sp)
65c038e0:	8c840000 	lw	a0,0(a0)
65c038e4:	27a50010 	addiu	a1,sp,16
65c038e8:	27a60014 	addiu	a2,sp,20
65c038ec:	0d700d70 	jal	65c035c0 <julianToGregorian>
65c038f0:	27a70018 	addiu	a3,sp,24
65c038f4:	8fb00014 	lw	s0,20(sp)
65c038f8:	24020002 	li	v0,2
65c038fc:	1202000b 	beq	s0,v0,65c0392c <daysInMonth+0x58>
65c03900:	00000000 	nop
65c03904:	3c0765c0 	lui	a3,0x65c0
65c03908:	00102040 	sll	a0,s0,0x1
65c0390c:	24e66dd8 	addiu	a2,a3,28120
65c03910:	00862821 	addu	a1,a0,a2
65c03914:	84a40000 	lh	a0,0(a1)
65c03918:	8fbf0024 	lw	ra,36(sp)
65c0391c:	8fb00020 	lw	s0,32(sp)
65c03920:	00801021 	move	v0,a0
65c03924:	03e00008 	jr	ra
65c03928:	27bd0028 	addiu	sp,sp,40
65c0392c:	0d700e1c 	jal	65c03870 <isLeapYear>
65c03930:	8fa40010 	lw	a0,16(sp)
65c03934:	24030001 	li	v1,1
65c03938:	1443fff2 	bne	v0,v1,65c03904 <daysInMonth+0x30>
65c0393c:	2404001d 	li	a0,29
65c03940:	1000fff6 	b	65c0391c <daysInMonth+0x48>
65c03944:	8fbf0024 	lw	ra,36(sp)

65c03948 <daysInYear>:
65c03948:	27bdffd8 	addiu	sp,sp,-40
65c0394c:	afbf0020 	sw	ra,32(sp)
65c03950:	8c840000 	lw	a0,0(a0)
65c03954:	27a50010 	addiu	a1,sp,16
65c03958:	27a60014 	addiu	a2,sp,20
65c0395c:	0d700d70 	jal	65c035c0 <julianToGregorian>
65c03960:	27a70018 	addiu	a3,sp,24
65c03964:	0d700e1c 	jal	65c03870 <isLeapYear>
65c03968:	8fa40010 	lw	a0,16(sp)
65c0396c:	38440001 	xori	a0,v0,0x1
65c03970:	2403016d 	li	v1,365
65c03974:	2402016e 	li	v0,366
65c03978:	8fbf0020 	lw	ra,32(sp)
65c0397c:	0064100b 	movn	v0,v1,a0
65c03980:	03e00008 	jr	ra
65c03984:	27bd0028 	addiu	sp,sp,40

65c03988 <weekNumber>:
65c03988:	27bdffd0 	addiu	sp,sp,-48
65c0398c:	afb50024 	sw	s5,36(sp)
65c03990:	afb00010 	sw	s0,16(sp)
65c03994:	0080a821 	move	s5,a0
65c03998:	00a08021 	move	s0,a1
65c0399c:	00a02021 	move	a0,a1
65c039a0:	afbf0028 	sw	ra,40(sp)
65c039a4:	afb3001c 	sw	s3,28(sp)
65c039a8:	afb20018 	sw	s2,24(sp)
65c039ac:	afb10014 	sw	s1,20(sp)
65c039b0:	0d700db3 	jal	65c036cc <year>
65c039b4:	afb40020 	sw	s4,32(sp)
65c039b8:	02002021 	move	a0,s0
65c039bc:	0d700e0c 	jal	65c03830 <dayOfYear>
65c039c0:	00409021 	move	s2,v0
65c039c4:	02002021 	move	a0,s0
65c039c8:	0d700dd4 	jal	65c03750 <dayOfWeek>
65c039cc:	2451ffff 	addiu	s1,v0,-1
65c039d0:	02002021 	move	a0,s0
65c039d4:	0d700d6b 	jal	65c035ac <isValid>
65c039d8:	00409821 	move	s3,v0
65c039dc:	10400037 	beqz	v0,65c03abc <weekNumber+0x134>
65c039e0:	00001821 	move	v1,zero
65c039e4:	3a690007 	xori	t1,s3,0x7
65c039e8:	3c089249 	lui	t0,0x9249
65c039ec:	0009980a 	movz	s3,zero,t1
65c039f0:	35102493 	ori	s0,t0,0x2493
65c039f4:	1000000b 	b	65c03a24 <weekNumber+0x9c>
65c039f8:	24140001 	li	s4,1
65c039fc:	10600039 	beqz	v1,65c03ae4 <weekNumber+0x15c>
65c03a00:	02253823 	subu	a3,s1,a1
65c03a04:	2652ffff 	addiu	s2,s2,-1
65c03a08:	0d700e1c 	jal	65c03870 <isLeapYear>
65c03a0c:	02402021 	move	a0,s2
65c03a10:	2626016e 	addiu	a2,s1,366
65c03a14:	2639016d 	addiu	t9,s1,365
65c03a18:	0054f826 	xor	ra,v0,s4
65c03a1c:	00c08821 	move	s1,a2
65c03a20:	033f880b 	movn	s1,t9,ra
65c03a24:	0d700e1c 	jal	65c03870 <isLeapYear>
65c03a28:	02402021 	move	a0,s2
65c03a2c:	02336823 	subu	t5,s1,s3
65c03a30:	25a5000b 	addiu	a1,t5,11
65c03a34:	0054c026 	xor	t8,v0,s4
65c03a38:	00b00018 	mult	a1,s0
65c03a3c:	240f016d 	li	t7,365
65c03a40:	240d016e 	li	t5,366
65c03a44:	01f8680b 	movn	t5,t7,t8
65c03a48:	00007010 	mfhi	t6
65c03a4c:	01b00018 	mult	t5,s0
65c03a50:	01c56021 	addu	t4,t6,a1
65c03a54:	00004810 	mfhi	t1
65c03a58:	000c5083 	sra	t2,t4,0x2
65c03a5c:	00055fc3 	sra	t3,a1,0x1f
65c03a60:	014b2023 	subu	a0,t2,t3
65c03a64:	012d4021 	addu	t0,t1,t5
65c03a68:	00083083 	sra	a2,t0,0x2
65c03a6c:	000438c0 	sll	a3,a0,0x3
65c03a70:	00e41823 	subu	v1,a3,a0
65c03a74:	000610c0 	sll	v0,a2,0x3
65c03a78:	00a3f823 	subu	ra,a1,v1
65c03a7c:	0046c823 	subu	t9,v0,a2
65c03a80:	27e5fffd 	addiu	a1,ra,-3
65c03a84:	01b9c023 	subu	t8,t5,t9
65c03a88:	00b86023 	subu	t4,a1,t8
65c03a8c:	298ffffd 	slti	t7,t4,-3
65c03a90:	258e0007 	addiu	t6,t4,7
65c03a94:	01cf600b 	movn	t4,t6,t7
65c03a98:	018d5821 	addu	t3,t4,t5
65c03a9c:	022b502a 	slt	t2,s1,t3
65c03aa0:	1540ffd6 	bnez	t2,65c039fc <weekNumber+0x74>
65c03aa4:	0225182a 	slt	v1,s1,a1
65c03aa8:	26520001 	addiu	s2,s2,1
65c03aac:	24020001 	li	v0,1
65c03ab0:	56a00001 	bnezl	s5,65c03ab8 <weekNumber+0x130>
65c03ab4:	aeb20000 	sw	s2,0(s5)
65c03ab8:	00401821 	move	v1,v0
65c03abc:	8fbf0028 	lw	ra,40(sp)
65c03ac0:	8fb50024 	lw	s5,36(sp)
65c03ac4:	8fb40020 	lw	s4,32(sp)
65c03ac8:	8fb3001c 	lw	s3,28(sp)
65c03acc:	8fb20018 	lw	s2,24(sp)
65c03ad0:	8fb10014 	lw	s1,20(sp)
65c03ad4:	8fb00010 	lw	s0,16(sp)
65c03ad8:	00601021 	move	v0,v1
65c03adc:	03e00008 	jr	ra
65c03ae0:	27bd0030 	addiu	sp,sp,48
65c03ae4:	00f00018 	mult	a3,s0
65c03ae8:	000727c3 	sra	a0,a3,0x1f
65c03aec:	00003010 	mfhi	a2
65c03af0:	00c72821 	addu	a1,a2,a3
65c03af4:	00051083 	sra	v0,a1,0x2
65c03af8:	00441823 	subu	v1,v0,a0
65c03afc:	1000ffec 	b	65c03ab0 <weekNumber+0x128>
65c03b00:	24620001 	addiu	v0,v1,1

65c03b04 <setYMD>:
65c03b04:	27bdffd8 	addiu	sp,sp,-40
65c03b08:	afb00010 	sw	s0,16(sp)
65c03b0c:	00808021 	move	s0,a0
65c03b10:	00e02021 	move	a0,a3
65c03b14:	afb40020 	sw	s4,32(sp)
65c03b18:	afb3001c 	sw	s3,28(sp)
65c03b1c:	afb10014 	sw	s1,20(sp)
65c03b20:	afbf0024 	sw	ra,36(sp)
65c03b24:	afb20018 	sw	s2,24(sp)
65c03b28:	00e0a021 	move	s4,a3
65c03b2c:	00a08821 	move	s1,a1
65c03b30:	0d700db3 	jal	65c036cc <year>
65c03b34:	00c09821 	move	s3,a2
65c03b38:	1050004b 	beq	v0,s0,65c03c68 <setYMD+0x164>
65c03b3c:	2e020064 	sltiu	v0,s0,100
65c03b40:	1040002b 	beqz	v0,65c03bf0 <setYMD+0xec>
65c03b44:	02003021 	move	a2,s0
65c03b48:	2606076c 	addiu	a2,s0,1900
65c03b4c:	0011102a 	slt	v0,zero,s1
65c03b50:	0013f82a 	slt	ra,zero,s3
65c03b54:	3a79001d 	xori	t9,s3,0x1d
65c03b58:	3a380002 	xori	t8,s1,0x2
65c03b5c:	03e27024 	and	t6,ra,v0
65c03b60:	2f120001 	sltiu	s2,t8,1
65c03b64:	2f2f0001 	sltiu	t7,t9,1
65c03b68:	01f25824 	and	t3,t7,s2
65c03b6c:	39cd0000 	xori	t5,t6,0x0
65c03b70:	00009021 	move	s2,zero
65c03b74:	2a2c000d 	slti	t4,s1,13
65c03b78:	018d900b 	movn	s2,t4,t5
65c03b7c:	11600005 	beqz	t3,65c03b94 <setYMD+0x90>
65c03b80:	00001021 	move	v0,zero
65c03b84:	0d700e1c 	jal	65c03870 <isLeapYear>
65c03b88:	00c02021 	move	a0,a2
65c03b8c:	38460001 	xori	a2,v0,0x1
65c03b90:	2cc20001 	sltiu	v0,a2,1
65c03b94:	14400009 	bnez	v0,65c03bbc <setYMD+0xb8>
65c03b98:	00002821 	move	a1,zero
65c03b9c:	3c0a65c0 	lui	t2,0x65c0
65c03ba0:	00114040 	sll	t0,s1,0x1
65c03ba4:	25496dd8 	addiu	t1,t2,28120
65c03ba8:	01093821 	addu	a3,t0,t1
65c03bac:	84e40000 	lh	a0,0(a3)
65c03bb0:	0093182a 	slt	v1,a0,s3
65c03bb4:	14600003 	bnez	v1,65c03bc4 <setYMD+0xc0>
65c03bb8:	02455824 	and	t3,s2,a1
65c03bbc:	24050001 	li	a1,1
65c03bc0:	02455824 	and	t3,s2,a1
65c03bc4:	1560001b 	bnez	t3,65c03c34 <setYMD+0x130>
65c03bc8:	02002021 	move	a0,s0
65c03bcc:	8fbf0024 	lw	ra,36(sp)
65c03bd0:	8fb40020 	lw	s4,32(sp)
65c03bd4:	8fb3001c 	lw	s3,28(sp)
65c03bd8:	8fb20018 	lw	s2,24(sp)
65c03bdc:	8fb10014 	lw	s1,20(sp)
65c03be0:	8fb00010 	lw	s0,16(sp)
65c03be4:	00001021 	move	v0,zero
65c03be8:	03e00008 	jr	ra
65c03bec:	27bd0028 	addiu	sp,sp,40
65c03bf0:	2a0306d8 	slti	v1,s0,1752
65c03bf4:	1460fff6 	bnez	v1,65c03bd0 <setYMD+0xcc>
65c03bf8:	8fbf0024 	lw	ra,36(sp)
65c03bfc:	240406d8 	li	a0,1752
65c03c00:	1604ffd3 	bne	s0,a0,65c03b50 <setYMD+0x4c>
65c03c04:	0011102a 	slt	v0,zero,s1
65c03c08:	2a250009 	slti	a1,s1,9
65c03c0c:	54a0fff1 	bnezl	a1,65c03bd4 <setYMD+0xd0>
65c03c10:	8fb40020 	lw	s4,32(sp)
65c03c14:	3a2a0009 	xori	t2,s1,0x9
65c03c18:	2d480001 	sltiu	t0,t2,1
65c03c1c:	2a69000e 	slti	t1,s3,14
65c03c20:	01093824 	and	a3,t0,t1
65c03c24:	54e0ffeb 	bnezl	a3,65c03bd4 <setYMD+0xd0>
65c03c28:	8fb40020 	lw	s4,32(sp)
65c03c2c:	1000ffc9 	b	65c03b54 <setYMD+0x50>
65c03c30:	0013f82a 	slt	ra,zero,s3
65c03c34:	02202821 	move	a1,s1
65c03c38:	0d700de2 	jal	65c03788 <gregorianToJulian>
65c03c3c:	02603021 	move	a2,s3
65c03c40:	ae820000 	sw	v0,0(s4)
65c03c44:	8fbf0024 	lw	ra,36(sp)
65c03c48:	8fb40020 	lw	s4,32(sp)
65c03c4c:	8fb3001c 	lw	s3,28(sp)
65c03c50:	8fb20018 	lw	s2,24(sp)
65c03c54:	8fb10014 	lw	s1,20(sp)
65c03c58:	8fb00010 	lw	s0,16(sp)
65c03c5c:	24020001 	li	v0,1
65c03c60:	03e00008 	jr	ra
65c03c64:	27bd0028 	addiu	sp,sp,40
65c03c68:	0d700dbe 	jal	65c036f8 <month>
65c03c6c:	02802021 	move	a0,s4
65c03c70:	1451ffb3 	bne	v0,s1,65c03b40 <setYMD+0x3c>
65c03c74:	2e020064 	sltiu	v0,s0,100
65c03c78:	0d700dc9 	jal	65c03724 <day>
65c03c7c:	02802021 	move	a0,s4
65c03c80:	1453ffaf 	bne	v0,s3,65c03b40 <setYMD+0x3c>
65c03c84:	2e020064 	sltiu	v0,s0,100
65c03c88:	02802021 	move	a0,s4
65c03c8c:	8fbf0024 	lw	ra,36(sp)
65c03c90:	8fb40020 	lw	s4,32(sp)
65c03c94:	8fb3001c 	lw	s3,28(sp)
65c03c98:	8fb20018 	lw	s2,24(sp)
65c03c9c:	8fb10014 	lw	s1,20(sp)
65c03ca0:	8fb00010 	lw	s0,16(sp)
65c03ca4:	09700d6b 	j	65c035ac <isValid>
65c03ca8:	27bd0028 	addiu	sp,sp,40

65c03cac <setCurYMD>:
65c03cac:	09700ec1 	j	65c03b04 <setYMD>
65c03cb0:	ace00000 	sw	zero,0(a3)

65c03cb4 <addDays>:
65c03cb4:	8ca30000 	lw	v1,0(a1)
65c03cb8:	00641021 	addu	v0,v1,a0
65c03cbc:	03e00008 	jr	ra
65c03cc0:	aca20000 	sw	v0,0(a1)

65c03cc4 <addMonths>:
65c03cc4:	27bdffd0 	addiu	sp,sp,-48
65c03cc8:	afb10024 	sw	s1,36(sp)
65c03ccc:	afb00020 	sw	s0,32(sp)
65c03cd0:	afbf0028 	sw	ra,40(sp)
65c03cd4:	00808021 	move	s0,a0
65c03cd8:	8ca40000 	lw	a0,0(a1)
65c03cdc:	00a08821 	move	s1,a1
65c03ce0:	27a60014 	addiu	a2,sp,20
65c03ce4:	27a50010 	addiu	a1,sp,16
65c03ce8:	0d700d70 	jal	65c035c0 <julianToGregorian>
65c03cec:	27a70018 	addiu	a3,sp,24
65c03cf0:	1200002b 	beqz	s0,65c03da0 <addMonths+0xdc>
65c03cf4:	8fa50014 	lw	a1,20(sp)
65c03cf8:	8fa40010 	lw	a0,16(sp)
65c03cfc:	10000004 	b	65c03d10 <addMonths+0x4c>
65c03d00:	2403000c 	li	v1,12
65c03d04:	00408021 	move	s0,v0
65c03d08:	12000012 	beqz	s0,65c03d54 <addMonths+0x90>
65c03d0c:	afa40010 	sw	a0,16(sp)
65c03d10:	2a02fff5 	slti	v0,s0,-11
65c03d14:	10400004 	beqz	v0,65c03d28 <addMonths+0x64>
65c03d18:	00000000 	nop
65c03d1c:	2484ffff 	addiu	a0,a0,-1
65c03d20:	afa40010 	sw	a0,16(sp)
65c03d24:	2610000c 	addiu	s0,s0,12
65c03d28:	06000036 	bltz	s0,65c03e04 <addMonths+0x140>
65c03d2c:	2602fff4 	addiu	v0,s0,-12
65c03d30:	0443fff4 	bgezl	v0,65c03d04 <addMonths+0x40>
65c03d34:	24840001 	addiu	a0,a0,1
65c03d38:	14a3003c 	bne	a1,v1,65c03e2c <addMonths+0x168>
65c03d3c:	00b03821 	addu	a3,a1,s0
65c03d40:	24840001 	addiu	a0,a0,1
65c03d44:	00002821 	move	a1,zero
65c03d48:	afa00014 	sw	zero,20(sp)
65c03d4c:	1600fff0 	bnez	s0,65c03d10 <addMonths+0x4c>
65c03d50:	afa40010 	sw	a0,16(sp)
65c03d54:	24060001 	li	a2,1
65c03d58:	02203821 	move	a3,s1
65c03d5c:	0d700ec1 	jal	65c03b04 <setYMD>
65c03d60:	ae200000 	sw	zero,0(s1)
65c03d64:	0d700e35 	jal	65c038d4 <daysInMonth>
65c03d68:	02202021 	move	a0,s1
65c03d6c:	8fa60018 	lw	a2,24(sp)
65c03d70:	0046202a 	slt	a0,v0,a2
65c03d74:	14800015 	bnez	a0,65c03dcc <addMonths+0x108>
65c03d78:	8fa40010 	lw	a0,16(sp)
65c03d7c:	8fa50014 	lw	a1,20(sp)
65c03d80:	02203821 	move	a3,s1
65c03d84:	0d700ec1 	jal	65c03b04 <setYMD>
65c03d88:	ae200000 	sw	zero,0(s1)
65c03d8c:	8fbf0028 	lw	ra,40(sp)
65c03d90:	8fb10024 	lw	s1,36(sp)
65c03d94:	8fb00020 	lw	s0,32(sp)
65c03d98:	03e00008 	jr	ra
65c03d9c:	27bd0030 	addiu	sp,sp,48
65c03da0:	8fa40010 	lw	a0,16(sp)
65c03da4:	24060001 	li	a2,1
65c03da8:	02203821 	move	a3,s1
65c03dac:	0d700ec1 	jal	65c03b04 <setYMD>
65c03db0:	ae200000 	sw	zero,0(s1)
65c03db4:	0d700e35 	jal	65c038d4 <daysInMonth>
65c03db8:	02202021 	move	a0,s1
65c03dbc:	8fa60018 	lw	a2,24(sp)
65c03dc0:	0046202a 	slt	a0,v0,a2
65c03dc4:	1080ffed 	beqz	a0,65c03d7c <addMonths+0xb8>
65c03dc8:	8fa40010 	lw	a0,16(sp)
65c03dcc:	0d700e35 	jal	65c038d4 <daysInMonth>
65c03dd0:	02202021 	move	a0,s1
65c03dd4:	8fa40010 	lw	a0,16(sp)
65c03dd8:	8fa50014 	lw	a1,20(sp)
65c03ddc:	afa20018 	sw	v0,24(sp)
65c03de0:	02203821 	move	a3,s1
65c03de4:	ae200000 	sw	zero,0(s1)
65c03de8:	0d700ec1 	jal	65c03b04 <setYMD>
65c03dec:	00403021 	move	a2,v0
65c03df0:	8fbf0028 	lw	ra,40(sp)
65c03df4:	8fb10024 	lw	s1,36(sp)
65c03df8:	8fb00020 	lw	s0,32(sp)
65c03dfc:	03e00008 	jr	ra
65c03e00:	27bd0030 	addiu	sp,sp,48
65c03e04:	00b01821 	addu	v1,a1,s0
65c03e08:	00602821 	move	a1,v1
65c03e0c:	1c60ffd1 	bgtz	v1,65c03d54 <addMonths+0x90>
65c03e10:	afa30014 	sw	v1,20(sp)
65c03e14:	2462000c 	addiu	v0,v1,12
65c03e18:	2484ffff 	addiu	a0,a0,-1
65c03e1c:	00402821 	move	a1,v0
65c03e20:	afa40010 	sw	a0,16(sp)
65c03e24:	1000ffcb 	b	65c03d54 <addMonths+0x90>
65c03e28:	afa20014 	sw	v0,20(sp)
65c03e2c:	28e6000d 	slti	a2,a3,13
65c03e30:	00e02821 	move	a1,a3
65c03e34:	14c0ffc7 	bnez	a2,65c03d54 <addMonths+0x90>
65c03e38:	afa70014 	sw	a3,20(sp)
65c03e3c:	24e2fff4 	addiu	v0,a3,-12
65c03e40:	24840001 	addiu	a0,a0,1
65c03e44:	00402821 	move	a1,v0
65c03e48:	afa40010 	sw	a0,16(sp)
65c03e4c:	1000ffc1 	b	65c03d54 <addMonths+0x90>
65c03e50:	afa20014 	sw	v0,20(sp)

65c03e54 <addYears>:
65c03e54:	27bdffd0 	addiu	sp,sp,-48
65c03e58:	afbf0028 	sw	ra,40(sp)
65c03e5c:	afb10024 	sw	s1,36(sp)
65c03e60:	afb00020 	sw	s0,32(sp)
65c03e64:	00808021 	move	s0,a0
65c03e68:	8ca40000 	lw	a0,0(a1)
65c03e6c:	00a08821 	move	s1,a1
65c03e70:	27a60014 	addiu	a2,sp,20
65c03e74:	27a50010 	addiu	a1,sp,16
65c03e78:	0d700d70 	jal	65c035c0 <julianToGregorian>
65c03e7c:	27a70018 	addiu	a3,sp,24
65c03e80:	8fa40010 	lw	a0,16(sp)
65c03e84:	8fa50014 	lw	a1,20(sp)
65c03e88:	00901821 	addu	v1,a0,s0
65c03e8c:	00602021 	move	a0,v1
65c03e90:	24060001 	li	a2,1
65c03e94:	ae200000 	sw	zero,0(s1)
65c03e98:	02203821 	move	a3,s1
65c03e9c:	0d700ec1 	jal	65c03b04 <setYMD>
65c03ea0:	afa30010 	sw	v1,16(sp)
65c03ea4:	0d700e35 	jal	65c038d4 <daysInMonth>
65c03ea8:	02202021 	move	a0,s1
65c03eac:	8fa60018 	lw	a2,24(sp)
65c03eb0:	0046102a 	slt	v0,v0,a2
65c03eb4:	1440000b 	bnez	v0,65c03ee4 <addYears+0x90>
65c03eb8:	02202021 	move	a0,s1
65c03ebc:	8fa40010 	lw	a0,16(sp)
65c03ec0:	8fa50014 	lw	a1,20(sp)
65c03ec4:	02203821 	move	a3,s1
65c03ec8:	0d700ec1 	jal	65c03b04 <setYMD>
65c03ecc:	ae200000 	sw	zero,0(s1)
65c03ed0:	8fbf0028 	lw	ra,40(sp)
65c03ed4:	8fb10024 	lw	s1,36(sp)
65c03ed8:	8fb00020 	lw	s0,32(sp)
65c03edc:	03e00008 	jr	ra
65c03ee0:	27bd0030 	addiu	sp,sp,48
65c03ee4:	0d700e35 	jal	65c038d4 <daysInMonth>
65c03ee8:	00000000 	nop
65c03eec:	8fa40010 	lw	a0,16(sp)
65c03ef0:	8fa50014 	lw	a1,20(sp)
65c03ef4:	afa20018 	sw	v0,24(sp)
65c03ef8:	02203821 	move	a3,s1
65c03efc:	ae200000 	sw	zero,0(s1)
65c03f00:	0d700ec1 	jal	65c03b04 <setYMD>
65c03f04:	00403021 	move	a2,v0
65c03f08:	8fbf0028 	lw	ra,40(sp)
65c03f0c:	8fb10024 	lw	s1,36(sp)
65c03f10:	8fb00020 	lw	s0,32(sp)
65c03f14:	03e00008 	jr	ra
65c03f18:	27bd0030 	addiu	sp,sp,48

65c03f1c <isMother_Day>:
65c03f1c:	24c3fff8 	addiu	v1,a2,-8
65c03f20:	27bdffe0 	addiu	sp,sp,-32
65c03f24:	2c620007 	sltiu	v0,v1,7
65c03f28:	afbf0018 	sw	ra,24(sp)
65c03f2c:	27a70010 	addiu	a3,sp,16
65c03f30:	14400005 	bnez	v0,65c03f48 <isMother_Day+0x2c>
65c03f34:	00001821 	move	v1,zero
65c03f38:	8fbf0018 	lw	ra,24(sp)
65c03f3c:	00601021 	move	v0,v1
65c03f40:	03e00008 	jr	ra
65c03f44:	27bd0020 	addiu	sp,sp,32
65c03f48:	0d700ec1 	jal	65c03b04 <setYMD>
65c03f4c:	00000000 	nop
65c03f50:	24050001 	li	a1,1
65c03f54:	10450006 	beq	v0,a1,65c03f70 <isMother_Day+0x54>
65c03f58:	27a40010 	addiu	a0,sp,16
65c03f5c:	00001821 	move	v1,zero
65c03f60:	8fbf0018 	lw	ra,24(sp)
65c03f64:	00601021 	move	v0,v1
65c03f68:	03e00008 	jr	ra
65c03f6c:	27bd0020 	addiu	sp,sp,32
65c03f70:	0d700dd4 	jal	65c03750 <dayOfWeek>
65c03f74:	00000000 	nop
65c03f78:	3c0d9249 	lui	t5,0x9249
65c03f7c:	35ac2493 	ori	t4,t5,0x2493
65c03f80:	004c0018 	mult	v0,t4
65c03f84:	00024fc3 	sra	t1,v0,0x1f
65c03f88:	00005810 	mfhi	t3
65c03f8c:	01625021 	addu	t2,t3,v0
65c03f90:	000a4083 	sra	t0,t2,0x2
65c03f94:	01093823 	subu	a3,t0,t1
65c03f98:	000730c0 	sll	a2,a3,0x3
65c03f9c:	00c72023 	subu	a0,a2,a3
65c03fa0:	1044ffe5 	beq	v0,a0,65c03f38 <isMother_Day+0x1c>
65c03fa4:	24030001 	li	v1,1
65c03fa8:	1000ffed 	b	65c03f60 <isMother_Day+0x44>
65c03fac:	00001821 	move	v1,zero

65c03fb0 <isFather_Day>:
65c03fb0:	24c3fff1 	addiu	v1,a2,-15
65c03fb4:	27bdffe0 	addiu	sp,sp,-32
65c03fb8:	2c620007 	sltiu	v0,v1,7
65c03fbc:	afbf0018 	sw	ra,24(sp)
65c03fc0:	27a70010 	addiu	a3,sp,16
65c03fc4:	14400005 	bnez	v0,65c03fdc <isFather_Day+0x2c>
65c03fc8:	00001821 	move	v1,zero
65c03fcc:	8fbf0018 	lw	ra,24(sp)
65c03fd0:	00601021 	move	v0,v1
65c03fd4:	03e00008 	jr	ra
65c03fd8:	27bd0020 	addiu	sp,sp,32
65c03fdc:	0d700ec1 	jal	65c03b04 <setYMD>
65c03fe0:	00000000 	nop
65c03fe4:	24050001 	li	a1,1
65c03fe8:	10450006 	beq	v0,a1,65c04004 <isFather_Day+0x54>
65c03fec:	27a40010 	addiu	a0,sp,16
65c03ff0:	00001821 	move	v1,zero
65c03ff4:	8fbf0018 	lw	ra,24(sp)
65c03ff8:	00601021 	move	v0,v1
65c03ffc:	03e00008 	jr	ra
65c04000:	27bd0020 	addiu	sp,sp,32
65c04004:	0d700dd4 	jal	65c03750 <dayOfWeek>
65c04008:	00000000 	nop
65c0400c:	3c0d9249 	lui	t5,0x9249
65c04010:	35ac2493 	ori	t4,t5,0x2493
65c04014:	004c0018 	mult	v0,t4
65c04018:	00024fc3 	sra	t1,v0,0x1f
65c0401c:	00005810 	mfhi	t3
65c04020:	01625021 	addu	t2,t3,v0
65c04024:	000a4083 	sra	t0,t2,0x2
65c04028:	01093823 	subu	a3,t0,t1
65c0402c:	000730c0 	sll	a2,a3,0x3
65c04030:	00c72023 	subu	a0,a2,a3
65c04034:	1044ffe5 	beq	v0,a0,65c03fcc <isFather_Day+0x1c>
65c04038:	24030001 	li	v1,1
65c0403c:	1000ffed 	b	65c03ff4 <isFather_Day+0x44>
65c04040:	00001821 	move	v1,zero

65c04044 <getHolidayStr>:
65c04044:	27bdffd8 	addiu	sp,sp,-40
65c04048:	afb3001c 	sw	s3,28(sp)
65c0404c:	afbf0024 	sw	ra,36(sp)
65c04050:	afb40020 	sw	s4,32(sp)
65c04054:	afb20018 	sw	s2,24(sp)
65c04058:	afb10014 	sw	s1,20(sp)
65c0405c:	afb00010 	sw	s0,16(sp)
65c04060:	00809821 	move	s3,a0
65c04064:	8cb20008 	lw	s2,8(a1)
65c04068:	8cb40000 	lw	s4,0(a1)
65c0406c:	8cb10004 	lw	s1,4(a1)
65c04070:	10800026 	beqz	a0,65c0410c <getHolidayStr+0xc8>
65c04074:	00001021 	move	v0,zero
65c04078:	24020002 	li	v0,2
65c0407c:	10e2002b 	beq	a3,v0,65c0412c <getHolidayStr+0xe8>
65c04080:	24030003 	li	v1,3
65c04084:	10e30037 	beq	a3,v1,65c04164 <getHolidayStr+0x120>
65c04088:	2e27000d 	sltiu	a3,s1,13
65c0408c:	50e0001e 	beqzl	a3,65c04108 <getHolidayStr+0xc4>
65c04090:	a2600000 	sb	zero,0(s3)
65c04094:	3c0b65c0 	lui	t3,0x65c0
65c04098:	00114880 	sll	t1,s1,0x2
65c0409c:	256a6df4 	addiu	t2,t3,28148
65c040a0:	012a2821 	addu	a1,t1,t2
65c040a4:	8ca80000 	lw	t0,0(a1)
65c040a8:	01000008 	jr	t0
65c040ac:	00000000 	nop
65c040b0:	8cc80008 	lw	t0,8(a2)
65c040b4:	24070009 	li	a3,9
65c040b8:	1507000b 	bne	t0,a3,65c040e8 <getHolidayStr+0xa4>
65c040bc:	24090001 	li	t1,1
65c040c0:	3c0565c0 	lui	a1,0x65c0
65c040c4:	24b077a4 	addiu	s0,a1,30628
65c040c8:	0d7019fe 	jal	65c067f8 <strlen>
65c040cc:	02002021 	move	a0,s0
65c040d0:	24460001 	addiu	a2,v0,1
65c040d4:	02002821 	move	a1,s0
65c040d8:	0d701a08 	jal	65c06820 <memcpy>
65c040dc:	02602021 	move	a0,s3
65c040e0:	24050001 	li	a1,1
65c040e4:	24090001 	li	t1,1
65c040e8:	50a90001 	beql	a1,t1,65c040f0 <getHolidayStr+0xac>
65c040ec:	a2600000 	sb	zero,0(s3)
65c040f0:	14a00006 	bnez	a1,65c0410c <getHolidayStr+0xc8>
65c040f4:	00a01021 	move	v0,a1
65c040f8:	2e2a000d 	sltiu	t2,s1,13
65c040fc:	1540002a 	bnez	t2,65c041a8 <getHolidayStr+0x164>
65c04100:	3c0d65c0 	lui	t5,0x65c0
65c04104:	a2600000 	sb	zero,0(s3)
65c04108:	00001021 	move	v0,zero
65c0410c:	8fbf0024 	lw	ra,36(sp)
65c04110:	8fb40020 	lw	s4,32(sp)
65c04114:	8fb3001c 	lw	s3,28(sp)
65c04118:	8fb20018 	lw	s2,24(sp)
65c0411c:	8fb10014 	lw	s1,20(sp)
65c04120:	8fb00010 	lw	s0,16(sp)
65c04124:	03e00008 	jr	ra
65c04128:	27bd0028 	addiu	sp,sp,40
65c0412c:	8cc30004 	lw	v1,4(a2)
65c04130:	2c64000a 	sltiu	a0,v1,10
65c04134:	14800016 	bnez	a0,65c04190 <getHolidayStr+0x14c>
65c04138:	3c0a65c0 	lui	t2,0x65c0
65c0413c:	2e28000d 	sltiu	t0,s1,13
65c04140:	1100fff0 	beqz	t0,65c04104 <getHolidayStr+0xc0>
65c04144:	a2600000 	sb	zero,0(s3)
65c04148:	3c1065c0 	lui	s0,0x65c0
65c0414c:	00113080 	sll	a2,s1,0x2
65c04150:	260b6e28 	addiu	t3,s0,28200
65c04154:	00cb5021 	addu	t2,a2,t3
65c04158:	8d490000 	lw	t1,0(t2)
65c0415c:	01200008 	jr	t1
65c04160:	00000000 	nop
65c04164:	8cc30004 	lw	v1,4(a2)
65c04168:	2c64000a 	sltiu	a0,v1,10
65c0416c:	1080ffdd 	beqz	a0,65c040e4 <getHolidayStr+0xa0>
65c04170:	00002821 	move	a1,zero
65c04174:	3c0b65c0 	lui	t3,0x65c0
65c04178:	00034880 	sll	t1,v1,0x2
65c0417c:	256a6e5c 	addiu	t2,t3,28252
65c04180:	012a4021 	addu	t0,t1,t2
65c04184:	8d070000 	lw	a3,0(t0)
65c04188:	00e00008 	jr	a3
65c0418c:	00000000 	nop
65c04190:	00034080 	sll	t0,v1,0x2
65c04194:	25496e84 	addiu	t1,t2,28292
65c04198:	01093821 	addu	a3,t0,t1
65c0419c:	8ce50000 	lw	a1,0(a3)
65c041a0:	00a00008 	jr	a1
65c041a4:	00000000 	nop
65c041a8:	00116080 	sll	t4,s1,0x2
65c041ac:	25b06eac 	addiu	s0,t5,28332
65c041b0:	01903021 	addu	a2,t4,s0
65c041b4:	8ccb0000 	lw	t3,0(a2)
65c041b8:	01600008 	jr	t3
65c041bc:	00000000 	nop
65c041c0:	3c0c65c0 	lui	t4,0x65c0
65c041c4:	24060001 	li	a2,1
65c041c8:	1246001d 	beq	s2,a2,65c04240 <getHolidayStr+0x1fc>
65c041cc:	259077ac 	addiu	s0,t4,30636
65c041d0:	00001021 	move	v0,zero
65c041d4:	a2600000 	sb	zero,0(s3)
65c041d8:	8fbf0024 	lw	ra,36(sp)
65c041dc:	8fb40020 	lw	s4,32(sp)
65c041e0:	8fb3001c 	lw	s3,28(sp)
65c041e4:	8fb20018 	lw	s2,24(sp)
65c041e8:	8fb10014 	lw	s1,20(sp)
65c041ec:	8fb00010 	lw	s0,16(sp)
65c041f0:	03e00008 	jr	ra
65c041f4:	27bd0028 	addiu	sp,sp,40
65c041f8:	240d000e 	li	t5,14
65c041fc:	564dfff5 	bnel	s2,t5,65c041d4 <getHolidayStr+0x190>
65c04200:	00001021 	move	v0,zero
65c04204:	3c1265c0 	lui	s2,0x65c0
65c04208:	0d7019fe 	jal	65c067f8 <strlen>
65c0420c:	264477bc 	addiu	a0,s2,30652
65c04210:	02602021 	move	a0,s3
65c04214:	3c1365c0 	lui	s3,0x65c0
65c04218:	266577cc 	addiu	a1,s3,30668
65c0421c:	0d701a08 	jal	65c06820 <memcpy>
65c04220:	24460001 	addiu	a2,v0,1
65c04224:	1000ffb9 	b	65c0410c <getHolidayStr+0xc8>
65c04228:	24020001 	li	v0,1
65c0422c:	240f0019 	li	t7,25
65c04230:	564fffe8 	bnel	s2,t7,65c041d4 <getHolidayStr+0x190>
65c04234:	00001021 	move	v0,zero
65c04238:	3c1865c0 	lui	t8,0x65c0
65c0423c:	271077dc 	addiu	s0,t8,30684
65c04240:	0d7019fe 	jal	65c067f8 <strlen>
65c04244:	02002021 	move	a0,s0
65c04248:	02602021 	move	a0,s3
65c0424c:	02002821 	move	a1,s0
65c04250:	0d701a08 	jal	65c06820 <memcpy>
65c04254:	24460001 	addiu	a2,v0,1
65c04258:	1000ffac 	b	65c0410c <getHolidayStr+0xc8>
65c0425c:	24020001 	li	v0,1
65c04260:	3c0e65c0 	lui	t6,0x65c0
65c04264:	2414001f 	li	s4,31
65c04268:	1254fff5 	beq	s2,s4,65c04240 <getHolidayStr+0x1fc>
65c0426c:	25d077ec 	addiu	s0,t6,30700
65c04270:	00001021 	move	v0,zero
65c04274:	1000ffd8 	b	65c041d8 <getHolidayStr+0x194>
65c04278:	a2600000 	sb	zero,0(s3)
65c0427c:	3c1065c0 	lui	s0,0x65c0
65c04280:	24110001 	li	s1,1
65c04284:	1251ffee 	beq	s2,s1,65c04240 <getHolidayStr+0x1fc>
65c04288:	261077fc 	addiu	s0,s0,30716
65c0428c:	00001021 	move	v0,zero
65c04290:	1000ffd1 	b	65c041d8 <getHolidayStr+0x194>
65c04294:	a2600000 	sb	zero,0(s3)
65c04298:	8cc50008 	lw	a1,8(a2)
65c0429c:	3c0765c0 	lui	a3,0x65c0
65c042a0:	24040009 	li	a0,9
65c042a4:	14a4ffa5 	bne	a1,a0,65c0413c <getHolidayStr+0xf8>
65c042a8:	24f07808 	addiu	s0,a3,30728
65c042ac:	0d7019fe 	jal	65c067f8 <strlen>
65c042b0:	02002021 	move	a0,s0
65c042b4:	02602021 	move	a0,s3
65c042b8:	1000ffe5 	b	65c04250 <getHolidayStr+0x20c>
65c042bc:	02002821 	move	a1,s0
65c042c0:	8cc20008 	lw	v0,8(a2)
65c042c4:	3c0365c0 	lui	v1,0x65c0
65c042c8:	241f000f 	li	ra,15
65c042cc:	145fff9b 	bne	v0,ra,65c0413c <getHolidayStr+0xf8>
65c042d0:	24707810 	addiu	s0,v1,30736
65c042d4:	0d7019fe 	jal	65c067f8 <strlen>
65c042d8:	02002021 	move	a0,s0
65c042dc:	02602021 	move	a0,s3
65c042e0:	1000ffdb 	b	65c04250 <getHolidayStr+0x20c>
65c042e4:	02002821 	move	a1,s0
65c042e8:	8cd80008 	lw	t8,8(a2)
65c042ec:	3c1965c0 	lui	t9,0x65c0
65c042f0:	240f0007 	li	t7,7
65c042f4:	170fff91 	bne	t8,t7,65c0413c <getHolidayStr+0xf8>
65c042f8:	27307818 	addiu	s0,t9,30744
65c042fc:	0d7019fe 	jal	65c067f8 <strlen>
65c04300:	02002021 	move	a0,s0
65c04304:	02602021 	move	a0,s3
65c04308:	1000ffd1 	b	65c04250 <getHolidayStr+0x20c>
65c0430c:	02002821 	move	a1,s0
65c04310:	8ccd0008 	lw	t5,8(a2)
65c04314:	3c0e65c0 	lui	t6,0x65c0
65c04318:	240c0005 	li	t4,5
65c0431c:	15acff87 	bne	t5,t4,65c0413c <getHolidayStr+0xf8>
65c04320:	25d07820 	addiu	s0,t6,30752
65c04324:	0d7019fe 	jal	65c067f8 <strlen>
65c04328:	02002021 	move	a0,s0
65c0432c:	02602021 	move	a0,s3
65c04330:	1000ffc7 	b	65c04250 <getHolidayStr+0x20c>
65c04334:	02002821 	move	a1,s0
65c04338:	8ccb0008 	lw	t3,8(a2)
65c0433c:	3c1065c0 	lui	s0,0x65c0
65c04340:	24060001 	li	a2,1
65c04344:	1566ff7d 	bne	t3,a2,65c0413c <getHolidayStr+0xf8>
65c04348:	26107828 	addiu	s0,s0,30760
65c0434c:	0d7019fe 	jal	65c067f8 <strlen>
65c04350:	02002021 	move	a0,s0
65c04354:	02602021 	move	a0,s3
65c04358:	1000ffbd 	b	65c04250 <getHolidayStr+0x20c>
65c0435c:	02002821 	move	a1,s0
65c04360:	8cc30008 	lw	v1,8(a2)
65c04364:	3c0465c0 	lui	a0,0x65c0
65c04368:	2402000f 	li	v0,15
65c0436c:	1462ff5d 	bne	v1,v0,65c040e4 <getHolidayStr+0xa0>
65c04370:	24907830 	addiu	s0,a0,30768
65c04374:	1000ff54 	b	65c040c8 <getHolidayStr+0x84>
65c04378:	00000000 	nop
65c0437c:	8cd90008 	lw	t9,8(a2)
65c04380:	3c1f65c0 	lui	ra,0x65c0
65c04384:	24180007 	li	t8,7
65c04388:	1738ff56 	bne	t9,t8,65c040e4 <getHolidayStr+0xa0>
65c0438c:	27f07838 	addiu	s0,ra,30776
65c04390:	1000ff4d 	b	65c040c8 <getHolidayStr+0x84>
65c04394:	00000000 	nop
65c04398:	8cce0008 	lw	t6,8(a2)
65c0439c:	3c0f65c0 	lui	t7,0x65c0
65c043a0:	240d0005 	li	t5,5
65c043a4:	15cdff4f 	bne	t6,t5,65c040e4 <getHolidayStr+0xa0>
65c043a8:	25f07840 	addiu	s0,t7,30784
65c043ac:	1000ff46 	b	65c040c8 <getHolidayStr+0x84>
65c043b0:	00000000 	nop
65c043b4:	8ccc0008 	lw	t4,8(a2)
65c043b8:	3c1065c0 	lui	s0,0x65c0
65c043bc:	24060001 	li	a2,1
65c043c0:	1586ff48 	bne	t4,a2,65c040e4 <getHolidayStr+0xa0>
65c043c4:	26107848 	addiu	s0,s0,30792
65c043c8:	1000ff3f 	b	65c040c8 <getHolidayStr+0x84>
65c043cc:	00000000 	nop
65c043d0:	3c1465c0 	lui	s4,0x65c0
65c043d4:	24110001 	li	s1,1
65c043d8:	1251ff99 	beq	s2,s1,65c04240 <getHolidayStr+0x1fc>
65c043dc:	26907850 	addiu	s0,s4,30800
65c043e0:	00001021 	move	v0,zero
65c043e4:	1000ff7c 	b	65c041d8 <getHolidayStr+0x194>
65c043e8:	a2600000 	sb	zero,0(s3)
65c043ec:	240e0008 	li	t6,8
65c043f0:	124e00ea 	beq	s2,t6,65c0479c <getHolidayStr+0x758>
65c043f4:	240f000c 	li	t7,12
65c043f8:	564fff76 	bnel	s2,t7,65c041d4 <getHolidayStr+0x190>
65c043fc:	00001021 	move	v0,zero
65c04400:	3c1865c0 	lui	t8,0x65c0
65c04404:	27107858 	addiu	s0,t8,30808
65c04408:	0d7019fe 	jal	65c067f8 <strlen>
65c0440c:	02002021 	move	a0,s0
65c04410:	02602021 	move	a0,s3
65c04414:	1000ff8e 	b	65c04250 <getHolidayStr+0x20c>
65c04418:	02002821 	move	a1,s0
65c0441c:	3c0d65c0 	lui	t5,0x65c0
65c04420:	240c000e 	li	t4,14
65c04424:	124cff86 	beq	s2,t4,65c04240 <getHolidayStr+0x1fc>
65c04428:	25b07860 	addiu	s0,t5,30816
65c0442c:	00001021 	move	v0,zero
65c04430:	1000ff69 	b	65c041d8 <getHolidayStr+0x194>
65c04434:	a2600000 	sb	zero,0(s3)
65c04438:	3c0365c0 	lui	v1,0x65c0
65c0443c:	24020019 	li	v0,25
65c04440:	1242ff7f 	beq	s2,v0,65c04240 <getHolidayStr+0x1fc>
65c04444:	24707868 	addiu	s0,v1,30824
65c04448:	00001021 	move	v0,zero
65c0444c:	1000ff62 	b	65c041d8 <getHolidayStr+0x194>
65c04450:	a2600000 	sb	zero,0(s3)
65c04454:	3c1f65c0 	lui	ra,0x65c0
65c04458:	24190001 	li	t9,1
65c0445c:	1259ff78 	beq	s2,t9,65c04240 <getHolidayStr+0x1fc>
65c04460:	27f07870 	addiu	s0,ra,30832
65c04464:	00001021 	move	v0,zero
65c04468:	1000ff5b 	b	65c041d8 <getHolidayStr+0x194>
65c0446c:	a2600000 	sb	zero,0(s3)
65c04470:	240e000a 	li	t6,10
65c04474:	124e00c2 	beq	s2,t6,65c04780 <getHolidayStr+0x73c>
65c04478:	240f0012 	li	t7,18
65c0447c:	564fff55 	bnel	s2,t7,65c041d4 <getHolidayStr+0x190>
65c04480:	00001021 	move	v0,zero
65c04484:	3c1865c0 	lui	t8,0x65c0
65c04488:	27107878 	addiu	s0,t8,30840
65c0448c:	0d7019fe 	jal	65c067f8 <strlen>
65c04490:	02002021 	move	a0,s0
65c04494:	02602021 	move	a0,s3
65c04498:	1000ff6d 	b	65c04250 <getHolidayStr+0x20c>
65c0449c:	02002821 	move	a1,s0
65c044a0:	3c0d65c0 	lui	t5,0x65c0
65c044a4:	240c0001 	li	t4,1
65c044a8:	124cff65 	beq	s2,t4,65c04240 <getHolidayStr+0x1fc>
65c044ac:	25b07884 	addiu	s0,t5,30852
65c044b0:	00001021 	move	v0,zero
65c044b4:	1000ff48 	b	65c041d8 <getHolidayStr+0x194>
65c044b8:	a2600000 	sb	zero,0(s3)
65c044bc:	3c1465c0 	lui	s4,0x65c0
65c044c0:	24110001 	li	s1,1
65c044c4:	1251ff5e 	beq	s2,s1,65c04240 <getHolidayStr+0x1fc>
65c044c8:	2690788c 	addiu	s0,s4,30860
65c044cc:	00001021 	move	v0,zero
65c044d0:	1000ff41 	b	65c041d8 <getHolidayStr+0x194>
65c044d4:	a2600000 	sb	zero,0(s3)
65c044d8:	24100001 	li	s0,1
65c044dc:	12500099 	beq	s2,s0,65c04744 <getHolidayStr+0x700>
65c044e0:	3c0b65c0 	lui	t3,0x65c0
65c044e4:	02802021 	move	a0,s4
65c044e8:	02202821 	move	a1,s1
65c044ec:	0d700fec 	jal	65c03fb0 <isFather_Day>
65c044f0:	02403021 	move	a2,s2
65c044f4:	5450ff37 	bnel	v0,s0,65c041d4 <getHolidayStr+0x190>
65c044f8:	00001021 	move	v0,zero
65c044fc:	3c1065c0 	lui	s0,0x65c0
65c04500:	2610789c 	addiu	s0,s0,30876
65c04504:	0d7019fe 	jal	65c067f8 <strlen>
65c04508:	02002021 	move	a0,s0
65c0450c:	02602021 	move	a0,s3
65c04510:	1000ff4f 	b	65c04250 <getHolidayStr+0x20c>
65c04514:	02002821 	move	a1,s0
65c04518:	24020004 	li	v0,4
65c0451c:	124200a6 	beq	s2,v0,65c047b8 <getHolidayStr+0x774>
65c04520:	2a430005 	slti	v1,s2,5
65c04524:	1060007e 	beqz	v1,65c04720 <getHolidayStr+0x6dc>
65c04528:	2405000c 	li	a1,12
65c0452c:	24040001 	li	a0,1
65c04530:	124400ae 	beq	s2,a0,65c047ec <getHolidayStr+0x7a8>
65c04534:	3c0865c0 	lui	t0,0x65c0
65c04538:	02403021 	move	a2,s2
65c0453c:	02802021 	move	a0,s4
65c04540:	0d700fc7 	jal	65c03f1c <isMother_Day>
65c04544:	02202821 	move	a1,s1
65c04548:	3c0665c0 	lui	a2,0x65c0
65c0454c:	240a0001 	li	t2,1
65c04550:	104aff3b 	beq	v0,t2,65c04240 <getHolidayStr+0x1fc>
65c04554:	24d078b0 	addiu	s0,a2,30896
65c04558:	00001021 	move	v0,zero
65c0455c:	1000ff1e 	b	65c041d8 <getHolidayStr+0x194>
65c04560:	a2600000 	sb	zero,0(s3)
65c04564:	3c1f65c0 	lui	ra,0x65c0
65c04568:	24190001 	li	t9,1
65c0456c:	1259ff34 	beq	s2,t9,65c04240 <getHolidayStr+0x1fc>
65c04570:	27f078b8 	addiu	s0,ra,30904
65c04574:	00001021 	move	v0,zero
65c04578:	1000ff17 	b	65c041d8 <getHolidayStr+0x194>
65c0457c:	a2600000 	sb	zero,0(s3)
65c04580:	3c0265c0 	lui	v0,0x65c0
65c04584:	241f0001 	li	ra,1
65c04588:	125fff2d 	beq	s2,ra,65c04240 <getHolidayStr+0x1fc>
65c0458c:	245078c0 	addiu	s0,v0,30912
65c04590:	00001021 	move	v0,zero
65c04594:	1000ff10 	b	65c041d8 <getHolidayStr+0x194>
65c04598:	a2600000 	sb	zero,0(s3)
65c0459c:	240e000a 	li	t6,10
65c045a0:	124e009e 	beq	s2,t6,65c0481c <getHolidayStr+0x7d8>
65c045a4:	240f0012 	li	t7,18
65c045a8:	564fff0a 	bnel	s2,t7,65c041d4 <getHolidayStr+0x190>
65c045ac:	00001021 	move	v0,zero
65c045b0:	3c1965c0 	lui	t9,0x65c0
65c045b4:	273078c8 	addiu	s0,t9,30920
65c045b8:	0d7019fe 	jal	65c067f8 <strlen>
65c045bc:	02002021 	move	a0,s0
65c045c0:	02602021 	move	a0,s3
65c045c4:	1000ff22 	b	65c04250 <getHolidayStr+0x20c>
65c045c8:	02002821 	move	a1,s0
65c045cc:	3c0465c0 	lui	a0,0x65c0
65c045d0:	24030019 	li	v1,25
65c045d4:	1243ff1a 	beq	s2,v1,65c04240 <getHolidayStr+0x1fc>
65c045d8:	249078d4 	addiu	s0,a0,30932
65c045dc:	00001021 	move	v0,zero
65c045e0:	1000fefd 	b	65c041d8 <getHolidayStr+0x194>
65c045e4:	a2600000 	sb	zero,0(s3)
65c045e8:	3c1465c0 	lui	s4,0x65c0
65c045ec:	24110001 	li	s1,1
65c045f0:	1251ff13 	beq	s2,s1,65c04240 <getHolidayStr+0x1fc>
65c045f4:	269078dc 	addiu	s0,s4,30940
65c045f8:	00001021 	move	v0,zero
65c045fc:	1000fef6 	b	65c041d8 <getHolidayStr+0x194>
65c04600:	a2600000 	sb	zero,0(s3)
65c04604:	3c1065c0 	lui	s0,0x65c0
65c04608:	240d0001 	li	t5,1
65c0460c:	124dff0c 	beq	s2,t5,65c04240 <getHolidayStr+0x1fc>
65c04610:	261078e4 	addiu	s0,s0,30948
65c04614:	00001021 	move	v0,zero
65c04618:	1000feef 	b	65c041d8 <getHolidayStr+0x194>
65c0461c:	a2600000 	sb	zero,0(s3)
65c04620:	24100001 	li	s0,1
65c04624:	1250006b 	beq	s2,s0,65c047d4 <getHolidayStr+0x790>
65c04628:	3c0665c0 	lui	a2,0x65c0
65c0462c:	02802021 	move	a0,s4
65c04630:	02202821 	move	a1,s1
65c04634:	0d700fec 	jal	65c03fb0 <isFather_Day>
65c04638:	02403021 	move	a2,s2
65c0463c:	5450fee5 	bnel	v0,s0,65c041d4 <getHolidayStr+0x190>
65c04640:	00001021 	move	v0,zero
65c04644:	3c0c65c0 	lui	t4,0x65c0
65c04648:	259078f4 	addiu	s0,t4,30964
65c0464c:	0d7019fe 	jal	65c067f8 <strlen>
65c04650:	02002021 	move	a0,s0
65c04654:	02602021 	move	a0,s3
65c04658:	1000fefd 	b	65c04250 <getHolidayStr+0x20c>
65c0465c:	02002821 	move	a1,s0
65c04660:	24030004 	li	v1,4
65c04664:	52430067 	beql	s2,v1,65c04804 <getHolidayStr+0x7c0>
65c04668:	3c1265c0 	lui	s2,0x65c0
65c0466c:	2a440005 	slti	a0,s2,5
65c04670:	1080003a 	beqz	a0,65c0475c <getHolidayStr+0x718>
65c04674:	2408000c 	li	t0,12
65c04678:	24070001 	li	a3,1
65c0467c:	1247006e 	beq	s2,a3,65c04838 <getHolidayStr+0x7f4>
65c04680:	3c0565c0 	lui	a1,0x65c0
65c04684:	02802021 	move	a0,s4
65c04688:	02202821 	move	a1,s1
65c0468c:	0d700fc7 	jal	65c03f1c <isMother_Day>
65c04690:	02403021 	move	a2,s2
65c04694:	3c0b65c0 	lui	t3,0x65c0
65c04698:	240a0001 	li	t2,1
65c0469c:	104afee8 	beq	v0,t2,65c04240 <getHolidayStr+0x1fc>
65c046a0:	25707910 	addiu	s0,t3,30992
65c046a4:	00001021 	move	v0,zero
65c046a8:	1000fecb 	b	65c041d8 <getHolidayStr+0x194>
65c046ac:	a2600000 	sb	zero,0(s3)
65c046b0:	3c0265c0 	lui	v0,0x65c0
65c046b4:	241f0001 	li	ra,1
65c046b8:	125ffee1 	beq	s2,ra,65c04240 <getHolidayStr+0x1fc>
65c046bc:	24507918 	addiu	s0,v0,31000
65c046c0:	00001021 	move	v0,zero
65c046c4:	1000fec4 	b	65c041d8 <getHolidayStr+0x194>
65c046c8:	a2600000 	sb	zero,0(s3)
65c046cc:	3c0f65c0 	lui	t7,0x65c0
65c046d0:	240e000e 	li	t6,14
65c046d4:	124efeda 	beq	s2,t6,65c04240 <getHolidayStr+0x1fc>
65c046d8:	25f07920 	addiu	s0,t7,31008
65c046dc:	00001021 	move	v0,zero
65c046e0:	1000febd 	b	65c041d8 <getHolidayStr+0x194>
65c046e4:	a2600000 	sb	zero,0(s3)
65c046e8:	3c1465c0 	lui	s4,0x65c0
65c046ec:	24110001 	li	s1,1
65c046f0:	1251fed3 	beq	s2,s1,65c04240 <getHolidayStr+0x1fc>
65c046f4:	26907928 	addiu	s0,s4,31016
65c046f8:	00001021 	move	v0,zero
65c046fc:	1000feb6 	b	65c041d8 <getHolidayStr+0x194>
65c04700:	a2600000 	sb	zero,0(s3)
65c04704:	3c1965c0 	lui	t9,0x65c0
65c04708:	24180008 	li	t8,8
65c0470c:	1258fecc 	beq	s2,t8,65c04240 <getHolidayStr+0x1fc>
65c04710:	27307930 	addiu	s0,t9,31024
65c04714:	00001021 	move	v0,zero
65c04718:	1000feaf 	b	65c041d8 <getHolidayStr+0x194>
65c0471c:	a2600000 	sb	zero,0(s3)
65c04720:	1645ff86 	bne	s2,a1,65c0453c <getHolidayStr+0x4f8>
65c04724:	02403021 	move	a2,s2
65c04728:	3c0965c0 	lui	t1,0x65c0
65c0472c:	25307938 	addiu	s0,t1,31032
65c04730:	0d7019fe 	jal	65c067f8 <strlen>
65c04734:	02002021 	move	a0,s0
65c04738:	02602021 	move	a0,s3
65c0473c:	1000fec4 	b	65c04250 <getHolidayStr+0x20c>
65c04740:	02002821 	move	a1,s0
65c04744:	25707894 	addiu	s0,t3,30868
65c04748:	0d7019fe 	jal	65c067f8 <strlen>
65c0474c:	02002021 	move	a0,s0
65c04750:	02602021 	move	a0,s3
65c04754:	1000febe 	b	65c04250 <getHolidayStr+0x20c>
65c04758:	02002821 	move	a1,s0
65c0475c:	5648ffca 	bnel	s2,t0,65c04688 <getHolidayStr+0x644>
65c04760:	02802021 	move	a0,s4
65c04764:	3c0965c0 	lui	t1,0x65c0
65c04768:	25307940 	addiu	s0,t1,31040
65c0476c:	0d7019fe 	jal	65c067f8 <strlen>
65c04770:	02002021 	move	a0,s0
65c04774:	02602021 	move	a0,s3
65c04778:	1000feb5 	b	65c04250 <getHolidayStr+0x20c>
65c0477c:	02002821 	move	a1,s0
65c04780:	3c1265c0 	lui	s2,0x65c0
65c04784:	26507948 	addiu	s0,s2,31048
65c04788:	0d7019fe 	jal	65c067f8 <strlen>
65c0478c:	02002021 	move	a0,s0
65c04790:	02602021 	move	a0,s3
65c04794:	1000feae 	b	65c04250 <getHolidayStr+0x20c>
65c04798:	02002821 	move	a1,s0
65c0479c:	3c1265c0 	lui	s2,0x65c0
65c047a0:	26507950 	addiu	s0,s2,31056
65c047a4:	0d7019fe 	jal	65c067f8 <strlen>
65c047a8:	02002021 	move	a0,s0
65c047ac:	02602021 	move	a0,s3
65c047b0:	1000fea7 	b	65c04250 <getHolidayStr+0x20c>
65c047b4:	02002821 	move	a1,s0
65c047b8:	3c0765c0 	lui	a3,0x65c0
65c047bc:	24f07958 	addiu	s0,a3,31064
65c047c0:	0d7019fe 	jal	65c067f8 <strlen>
65c047c4:	02002021 	move	a0,s0
65c047c8:	02602021 	move	a0,s3
65c047cc:	1000fea0 	b	65c04250 <getHolidayStr+0x20c>
65c047d0:	02002821 	move	a1,s0
65c047d4:	24d078ec 	addiu	s0,a2,30956
65c047d8:	0d7019fe 	jal	65c067f8 <strlen>
65c047dc:	02002021 	move	a0,s0
65c047e0:	02602021 	move	a0,s3
65c047e4:	1000fe9a 	b	65c04250 <getHolidayStr+0x20c>
65c047e8:	02002821 	move	a1,s0
65c047ec:	251078a4 	addiu	s0,t0,30884
65c047f0:	0d7019fe 	jal	65c067f8 <strlen>
65c047f4:	02002021 	move	a0,s0
65c047f8:	02602021 	move	a0,s3
65c047fc:	1000fe94 	b	65c04250 <getHolidayStr+0x20c>
65c04800:	02002821 	move	a1,s0
65c04804:	265078fc 	addiu	s0,s2,30972
65c04808:	0d7019fe 	jal	65c067f8 <strlen>
65c0480c:	02002021 	move	a0,s0
65c04810:	02602021 	move	a0,s3
65c04814:	1000fe8e 	b	65c04250 <getHolidayStr+0x20c>
65c04818:	02002821 	move	a1,s0
65c0481c:	3c1865c0 	lui	t8,0x65c0
65c04820:	27107960 	addiu	s0,t8,31072
65c04824:	0d7019fe 	jal	65c067f8 <strlen>
65c04828:	02002021 	move	a0,s0
65c0482c:	02602021 	move	a0,s3
65c04830:	1000fe87 	b	65c04250 <getHolidayStr+0x20c>
65c04834:	02002821 	move	a1,s0
65c04838:	24b07904 	addiu	s0,a1,30980
65c0483c:	0d7019fe 	jal	65c067f8 <strlen>
65c04840:	02002021 	move	a0,s0
65c04844:	02602021 	move	a0,s3
65c04848:	1000fe81 	b	65c04250 <getHolidayStr+0x20c>
65c0484c:	02002821 	move	a1,s0

65c04850 <isGregorianLeapYear>:
65c04850:	3c1951eb 	lui	t9,0x51eb
65c04854:	3738851f 	ori	t8,t9,0x851f
65c04858:	00980018 	mult	a0,t8
65c0485c:	00045fc3 	sra	t3,a0,0x1f
65c04860:	00007010 	mfhi	t6
65c04864:	240c0064 	li	t4,100
65c04868:	000e7943 	sra	t7,t6,0x5
65c0486c:	01eb6823 	subu	t5,t7,t3
65c04870:	000e51c3 	sra	t2,t6,0x7
65c04874:	014b1023 	subu	v0,t2,t3
65c04878:	71ac4002 	mul	t0,t5,t4
65c0487c:	24030190 	li	v1,400
65c04880:	70433802 	mul	a3,v0,v1
65c04884:	30890003 	andi	t1,a0,0x3
65c04888:	00883023 	subu	a2,a0,t0
65c0488c:	2d250001 	sltiu	a1,t1,1
65c04890:	00872023 	subu	a0,a0,a3
65c04894:	0006280a 	movz	a1,zero,a2
65c04898:	24020001 	li	v0,1
65c0489c:	03e00008 	jr	ra
65c048a0:	00a4100b 	movn	v0,a1,a0

65c048a4 <daysInChineseMonth>:
65c048a4:	3c0765c1 	lui	a3,0x65c1
65c048a8:	00a04021 	move	t0,a1
65c048ac:	3c0665c1 	lui	a2,0x65c1
65c048b0:	8ce583c0 	lw	a1,-31808(a3)
65c048b4:	8cc28c10 	lw	v0,-29680(a2)
65c048b8:	2506ffff 	addiu	a2,t0,-1
65c048bc:	00852023 	subu	a0,a0,a1
65c048c0:	2cc30008 	sltiu	v1,a2,8
65c048c4:	00823821 	addu	a3,a0,v0
65c048c8:	240a001e 	li	t2,30
65c048cc:	1060000c 	beqz	v1,65c04900 <daysInChineseMonth+0x5c>
65c048d0:	00004821 	move	t1,zero
65c048d4:	3c0d65c1 	lui	t5,0x65c1
65c048d8:	00075840 	sll	t3,a3,0x1
65c048dc:	25ac842c 	addiu	t4,t5,-31700
65c048e0:	016c4821 	addu	t1,t3,t4
65c048e4:	91280000 	lbu	t0,0(t1)
65c048e8:	00c82006 	srlv	a0,t0,a2
65c048ec:	30840001 	andi	a0,a0,0x1
65c048f0:	54800001 	bnezl	a0,65c048f8 <daysInChineseMonth+0x54>
65c048f4:	240a001d 	li	t2,29
65c048f8:	03e00008 	jr	ra
65c048fc:	01401021 	move	v0,t2
65c04900:	2505fff7 	addiu	a1,t0,-9
65c04904:	2cae0004 	sltiu	t6,a1,4
65c04908:	11c00008 	beqz	t6,65c0492c <daysInChineseMonth+0x88>
65c0490c:	3c1865c1 	lui	t8,0x65c1
65c04910:	3c0265c1 	lui	v0,0x65c1
65c04914:	0007c840 	sll	t9,a3,0x1
65c04918:	2443842c 	addiu	v1,v0,-31700
65c0491c:	0323c021 	addu	t8,t9,v1
65c04920:	930f0001 	lbu	t7,1(t8)
65c04924:	1000fff1 	b	65c048ec <daysInChineseMonth+0x48>
65c04928:	00af2006 	srlv	a0,t7,a1
65c0492c:	00077040 	sll	t6,a3,0x1
65c04930:	270f842c 	addiu	t7,t8,-31700
65c04934:	01cf6821 	addu	t5,t6,t7
65c04938:	91aa0001 	lbu	t2,1(t5)
65c0493c:	000867c3 	sra	t4,t0,0x1f
65c04940:	01885826 	xor	t3,t4,t0
65c04944:	000a2902 	srl	a1,t2,0x4
65c04948:	016c3023 	subu	a2,t3,t4
65c0494c:	14c5ffea 	bne	a2,a1,65c048f8 <daysInChineseMonth+0x54>
65c04950:	00005021 	move	t2,zero
65c04954:	3c0865c1 	lui	t0,0x65c1
65c04958:	250483dc 	addiu	a0,t0,-31780
65c0495c:	10000003 	b	65c0496c <daysInChineseMonth+0xc8>
65c04960:	240a001d 	li	t2,29
65c04964:	1060ffe4 	beqz	v1,65c048f8 <daysInChineseMonth+0x54>
65c04968:	00000000 	nop
65c0496c:	8c990000 	lw	t9,0(a0)
65c04970:	25290001 	addiu	t1,t1,1
65c04974:	29230014 	slti	v1,t1,20
65c04978:	1727fffa 	bne	t9,a3,65c04964 <daysInChineseMonth+0xc0>
65c0497c:	24840004 	addiu	a0,a0,4
65c04980:	240a001e 	li	t2,30
65c04984:	03e00008 	jr	ra
65c04988:	01401021 	move	v0,t2

65c0498c <nextChineseMonth>:
65c0498c:	00051fc3 	sra	v1,a1,0x1f
65c04990:	00653026 	xor	a2,v1,a1
65c04994:	00c31023 	subu	v0,a2,v1
65c04998:	00054023 	negu	t0,a1
65c0499c:	18a0000f 	blez	a1,65c049dc <nextChineseMonth+0x50>
65c049a0:	24460001 	addiu	a2,v0,1
65c049a4:	3c0365c1 	lui	v1,0x65c1
65c049a8:	8c7983c0 	lw	t9,-31808(v1)
65c049ac:	3c0265c1 	lui	v0,0x65c1
65c049b0:	8c588c10 	lw	t8,-29680(v0)
65c049b4:	00997823 	subu	t7,a0,t9
65c049b8:	01f87021 	addu	t6,t7,t8
65c049bc:	3c0d65c1 	lui	t5,0x65c1
65c049c0:	000e5840 	sll	t3,t6,0x1
65c049c4:	25ac842c 	addiu	t4,t5,-31700
65c049c8:	016c5021 	addu	t2,t3,t4
65c049cc:	91490001 	lbu	t1,1(t2)
65c049d0:	00093902 	srl	a3,t1,0x4
65c049d4:	00a72026 	xor	a0,a1,a3
65c049d8:	0104300a 	movz	a2,t0,a0
65c049dc:	38c5000d 	xori	a1,a2,0xd
65c049e0:	24020001 	li	v0,1
65c049e4:	03e00008 	jr	ra
65c049e8:	00c5100b 	movn	v0,a2,a1

65c049ec <getLunarString>:
65c049ec:	27bdff90 	addiu	sp,sp,-112
65c049f0:	afbf006c 	sw	ra,108(sp)
65c049f4:	afbe0068 	sw	s8,104(sp)
65c049f8:	afb70064 	sw	s7,100(sp)
65c049fc:	afb60060 	sw	s6,96(sp)
65c04a00:	afb5005c 	sw	s5,92(sp)
65c04a04:	afb40058 	sw	s4,88(sp)
65c04a08:	afb30054 	sw	s3,84(sp)
65c04a0c:	afb20050 	sw	s2,80(sp)
65c04a10:	afb1004c 	sw	s1,76(sp)
65c04a14:	afb00048 	sw	s0,72(sp)
65c04a18:	afa7007c 	sw	a3,124(sp)
65c04a1c:	8ca20008 	lw	v0,8(a1)
65c04a20:	afa40070 	sw	a0,112(sp)
65c04a24:	afa60078 	sw	a2,120(sp)
65c04a28:	afa20020 	sw	v0,32(sp)
65c04a2c:	8cb40000 	lw	s4,0(a1)
65c04a30:	108001e0 	beqz	a0,65c051b4 <getLunarString+0x7c8>
65c04a34:	8cbe0004 	lw	s8,4(a1)
65c04a38:	3c1665c1 	lui	s6,0x65c1
65c04a3c:	afb60030 	sw	s6,48(sp)
65c04a40:	8fb30030 	lw	s3,48(sp)
65c04a44:	8fb20020 	lw	s2,32(sp)
65c04a48:	3c1565c1 	lui	s5,0x65c1
65c04a4c:	3c1165c1 	lui	s1,0x65c1
65c04a50:	02802021 	move	a0,s4
65c04a54:	ae7e8c18 	sw	s8,-29672(s3)
65c04a58:	ae328c1c 	sw	s2,-29668(s1)
65c04a5c:	afb50040 	sw	s5,64(sp)
65c04a60:	afb10028 	sw	s1,40(sp)
65c04a64:	0d701214 	jal	65c04850 <isGregorianLeapYear>
65c04a68:	aeb48c14 	sw	s4,-29676(s5)
65c04a6c:	3c0f65c1 	lui	t7,0x65c1
65c04a70:	3c0e65c1 	lui	t6,0x65c1
65c04a74:	3c0d65c1 	lui	t5,0x65c1
65c04a78:	3c0c65c1 	lui	t4,0x65c1
65c04a7c:	3c0665c1 	lui	a2,0x65c1
65c04a80:	afaf002c 	sw	t7,44(sp)
65c04a84:	afae0034 	sw	t6,52(sp)
65c04a88:	afad0038 	sw	t5,56(sp)
65c04a8c:	afac003c 	sw	t4,60(sp)
65c04a90:	8fa90034 	lw	t1,52(sp)
65c04a94:	8cc583c4 	lw	a1,-31804(a2)
65c04a98:	2690f893 	addiu	s0,s4,-1901
65c04a9c:	8faa002c 	lw	t2,44(sp)
65c04aa0:	8fa80038 	lw	t0,56(sp)
65c04aa4:	8fa3003c 	lw	v1,60(sp)
65c04aa8:	3c1665c1 	lui	s6,0x65c1
65c04aac:	3c1765c1 	lui	s7,0x65c1
65c04ab0:	3c0b65c1 	lui	t3,0x65c1
65c04ab4:	3c0765c1 	lui	a3,0x65c1
65c04ab8:	2e0400c8 	sltiu	a0,s0,200
65c04abc:	ad208c30 	sw	zero,-29648(t1)
65c04ac0:	ad628c20 	sw	v0,-29664(t3)
65c04ac4:	aec08c24 	sw	zero,-29660(s6)
65c04ac8:	ad408c28 	sw	zero,-29656(t2)
65c04acc:	aee08c2c 	sw	zero,-29652(s7)
65c04ad0:	ad008c34 	sw	zero,-29644(t0)
65c04ad4:	8cf283c8 	lw	s2,-31800(a3)
65c04ad8:	afa50024 	sw	a1,36(sp)
65c04adc:	02804821 	move	t1,s4
65c04ae0:	8c6683cc 	lw	a2,-31796(v1)
65c04ae4:	10800099 	beqz	a0,65c04d4c <getLunarString+0x360>
65c04ae8:	00009821 	move	s3,zero
65c04aec:	3c0565c1 	lui	a1,0x65c1
65c04af0:	3c0365c1 	lui	v1,0x65c1
65c04af4:	3c0265c1 	lui	v0,0x65c1
65c04af8:	8ca783c0 	lw	a3,-31808(a1)
65c04afc:	8c6483bc 	lw	a0,-31812(v1)
65c04b00:	8c5983b8 	lw	t9,-31816(v0)
65c04b04:	8fbf002c 	lw	ra,44(sp)
65c04b08:	2a9807d0 	slti	t8,s4,2000
65c04b0c:	afe48c28 	sw	a0,-29656(ra)
65c04b10:	aef98c2c 	sw	t9,-29652(s7)
65c04b14:	1700000b 	bnez	t8,65c04b44 <getLunarString+0x158>
65c04b18:	aec78c24 	sw	a3,-29660(s6)
65c04b1c:	8fa8002c 	lw	t0,44(sp)
65c04b20:	24ea0063 	addiu	t2,a3,99
65c04b24:	2409000b 	li	t1,11
65c04b28:	24070019 	li	a3,25
65c04b2c:	24120001 	li	s2,1
65c04b30:	aeca8c24 	sw	t2,-29660(s6)
65c04b34:	ad098c28 	sw	t1,-29656(t0)
65c04b38:	aee78c2c 	sw	a3,-29652(s7)
65c04b3c:	24c60063 	addiu	a2,a2,99
65c04b40:	afb20024 	sw	s2,36(sp)
65c04b44:	00c08021 	move	s0,a2
65c04b48:	00d4302a 	slt	a2,a2,s4
65c04b4c:	10c0000c 	beqz	a2,65c04b80 <getLunarString+0x194>
65c04b50:	025e782a 	slt	t7,s2,s8
65c04b54:	24110001 	li	s1,1
65c04b58:	0d701214 	jal	65c04850 <isGregorianLeapYear>
65c04b5c:	02002021 	move	a0,s0
65c04b60:	00517026 	xor	t6,v0,s1
65c04b64:	26100001 	addiu	s0,s0,1
65c04b68:	266d016d 	addiu	t5,s3,365
65c04b6c:	2dcc0001 	sltiu	t4,t6,1
65c04b70:	0214582a 	slt	t3,s0,s4
65c04b74:	1560fff8 	bnez	t3,65c04b58 <getLunarString+0x16c>
65c04b78:	01ac9821 	addu	s3,t5,t4
65c04b7c:	025e782a 	slt	t7,s2,s8
65c04b80:	11e00016 	beqz	t7,65c04bdc <getLunarString+0x1f0>
65c04b84:	02408821 	move	s1,s2
65c04b88:	3c1265c1 	lui	s2,0x65c1
65c04b8c:	265083d0 	addiu	s0,s2,-31792
65c04b90:	02309021 	addu	s2,s1,s0
65c04b94:	10000005 	b	65c04bac <getLunarString+0x1c0>
65c04b98:	24150002 	li	s5,2
65c04b9c:	26310001 	addiu	s1,s1,1
65c04ba0:	023ef82a 	slt	ra,s1,s8
65c04ba4:	13e0000d 	beqz	ra,65c04bdc <getLunarString+0x1f0>
65c04ba8:	02709821 	addu	s3,s3,s0
65c04bac:	9250ffff 	lbu	s0,-1(s2)
65c04bb0:	02802021 	move	a0,s4
65c04bb4:	1635fff9 	bne	s1,s5,65c04b9c <getLunarString+0x1b0>
65c04bb8:	26520001 	addiu	s2,s2,1
65c04bbc:	0d701214 	jal	65c04850 <isGregorianLeapYear>
65c04bc0:	26310001 	addiu	s1,s1,1
65c04bc4:	38590001 	xori	t9,v0,0x1
65c04bc8:	2f380001 	sltiu	t8,t9,1
65c04bcc:	02188021 	addu	s0,s0,t8
65c04bd0:	023ef82a 	slt	ra,s1,s8
65c04bd4:	17e0fff5 	bnez	ra,65c04bac <getLunarString+0x1c0>
65c04bd8:	02709821 	addu	s3,s3,s0
65c04bdc:	8fa80020 	lw	t0,32(sp)
65c04be0:	8fa50024 	lw	a1,36(sp)
65c04be4:	8fa7002c 	lw	a3,44(sp)
65c04be8:	01052023 	subu	a0,t0,a1
65c04bec:	8ee38c2c 	lw	v1,-29652(s7)
65c04bf0:	02641021 	addu	v0,s3,a0
65c04bf4:	8ce58c28 	lw	a1,-29656(a3)
65c04bf8:	8ec48c24 	lw	a0,-29660(s6)
65c04bfc:	00628821 	addu	s1,v1,v0
65c04c00:	0d701229 	jal	65c048a4 <daysInChineseMonth>
65c04c04:	aef18c2c 	sw	s1,-29652(s7)
65c04c08:	8fb3002c 	lw	s3,44(sp)
65c04c0c:	8ed28c24 	lw	s2,-29660(s6)
65c04c10:	8e708c28 	lw	s0,-29656(s3)
65c04c14:	02402021 	move	a0,s2
65c04c18:	02002821 	move	a1,s0
65c04c1c:	0d701263 	jal	65c0498c <nextChineseMonth>
65c04c20:	00408821 	move	s1,v0
65c04c24:	8ee38c2c 	lw	v1,-29652(s7)
65c04c28:	00403821 	move	a3,v0
65c04c2c:	0223a82a 	slt	s5,s1,v1
65c04c30:	12a0015d 	beqz	s5,65c051a8 <getLunarString+0x7bc>
65c04c34:	3c1365c1 	lui	s3,0x65c1
65c04c38:	000777c3 	sra	t6,a3,0x1f
65c04c3c:	001037c3 	sra	a2,s0,0x1f
65c04c40:	00d06026 	xor	t4,a2,s0
65c04c44:	01c76826 	xor	t5,t6,a3
65c04c48:	01ae5023 	subu	t2,t5,t6
65c04c4c:	01865823 	subu	t3,t4,a2
65c04c50:	014b482a 	slt	t1,t2,t3
65c04c54:	00714023 	subu	t0,v1,s1
65c04c58:	00e02821 	move	a1,a3
65c04c5c:	11200003 	beqz	t1,65c04c6c <getLunarString+0x280>
65c04c60:	26430001 	addiu	v1,s2,1
65c04c64:	00609021 	move	s2,v1
65c04c68:	aec38c24 	sw	v1,-29660(s6)
65c04c6c:	02402021 	move	a0,s2
65c04c70:	ae678c28 	sw	a3,-29656(s3)
65c04c74:	0d701229 	jal	65c048a4 <daysInChineseMonth>
65c04c78:	aee88c2c 	sw	t0,-29652(s7)
65c04c7c:	8e708c28 	lw	s0,-29656(s3)
65c04c80:	8ed28c24 	lw	s2,-29660(s6)
65c04c84:	02002821 	move	a1,s0
65c04c88:	02402021 	move	a0,s2
65c04c8c:	0d701263 	jal	65c0498c <nextChineseMonth>
65c04c90:	00408821 	move	s1,v0
65c04c94:	8ee38c2c 	lw	v1,-29652(s7)
65c04c98:	0223782a 	slt	t7,s1,v1
65c04c9c:	15e0ffe6 	bnez	t7,65c04c38 <getLunarString+0x24c>
65c04ca0:	00403821 	move	a3,v0
65c04ca4:	8fb60040 	lw	s6,64(sp)
65c04ca8:	8ec98c14 	lw	t1,-29676(s6)
65c04cac:	2539f893 	addiu	t9,t1,-1901
65c04cb0:	2f3800c8 	sltiu	t8,t9,200
65c04cb4:	1700002b 	bnez	t8,65c04d64 <getLunarString+0x378>
65c04cb8:	8fa70030 	lw	a3,48(sp)
65c04cbc:	8faf002c 	lw	t7,44(sp)
65c04cc0:	8ee98c2c 	lw	t1,-29652(s7)
65c04cc4:	8de48c28 	lw	a0,-29656(t7)
65c04cc8:	8faa0078 	lw	t2,120(sp)
65c04ccc:	00043fc3 	sra	a3,a0,0x1f
65c04cd0:	00e42826 	xor	a1,a3,a0
65c04cd4:	00a74023 	subu	t0,a1,a3
65c04cd8:	ad490008 	sw	t1,8(t2)
65c04cdc:	ad520000 	sw	s2,0(t2)
65c04ce0:	ad480004 	sw	t0,4(t2)
65c04ce4:	8fa3007c 	lw	v1,124(sp)
65c04ce8:	24170002 	li	s7,2
65c04cec:	10770094 	beq	v1,s7,65c04f40 <getLunarString+0x554>
65c04cf0:	24160003 	li	s6,3
65c04cf4:	107600e6 	beq	v1,s6,65c05090 <getLunarString+0x6a4>
65c04cf8:	02803021 	move	a2,s4
65c04cfc:	3c0865c0 	lui	t0,0x65c0
65c04d00:	8fa90020 	lw	t1,32(sp)
65c04d04:	8fa40070 	lw	a0,112(sp)
65c04d08:	25057d68 	addiu	a1,t0,32104
65c04d0c:	03c03821 	move	a3,s8
65c04d10:	0d701761 	jal	65c05d84 <sprintf>
65c04d14:	afa90010 	sw	t1,16(sp)
65c04d18:	8fbf006c 	lw	ra,108(sp)
65c04d1c:	8fbe0068 	lw	s8,104(sp)
65c04d20:	8fb70064 	lw	s7,100(sp)
65c04d24:	8fb60060 	lw	s6,96(sp)
65c04d28:	8fb5005c 	lw	s5,92(sp)
65c04d2c:	8fb40058 	lw	s4,88(sp)
65c04d30:	8fb30054 	lw	s3,84(sp)
65c04d34:	8fb20050 	lw	s2,80(sp)
65c04d38:	8fb1004c 	lw	s1,76(sp)
65c04d3c:	8fb00048 	lw	s0,72(sp)
65c04d40:	00001021 	move	v0,zero
65c04d44:	03e00008 	jr	ra
65c04d48:	27bd0070 	addiu	sp,sp,112
65c04d4c:	8ed28c24 	lw	s2,-29660(s6)
65c04d50:	2539f893 	addiu	t9,t1,-1901
65c04d54:	2f3800c8 	sltiu	t8,t9,200
65c04d58:	1300ffd9 	beqz	t8,65c04cc0 <getLunarString+0x2d4>
65c04d5c:	8faf002c 	lw	t7,44(sp)
65c04d60:	8fa70030 	lw	a3,48(sp)
65c04d64:	3c0465c1 	lui	a0,0x65c1
65c04d68:	8cea8c18 	lw	t2,-29672(a3)
65c04d6c:	24828770 	addiu	v0,a0,-30864
65c04d70:	000a3880 	sll	a3,t2,0x2
65c04d74:	8fa3003c 	lw	v1,60(sp)
65c04d78:	00e28821 	addu	s1,a3,v0
65c04d7c:	8c6b83cc 	lw	t3,-31796(v1)
65c04d80:	8e24fffc 	lw	a0,-4(s1)
65c04d84:	012b9823 	subu	s3,t1,t3
65c04d88:	90950000 	lbu	s5,0(a0)
65c04d8c:	26650001 	addiu	a1,s3,1
65c04d90:	00b5f82a 	slt	ra,a1,s5
65c04d94:	17e00007 	bnez	ra,65c04db4 <getLunarString+0x3c8>
65c04d98:	00003021 	move	a2,zero
65c04d9c:	00801821 	move	v1,a0
65c04da0:	24630001 	addiu	v1,v1,1
65c04da4:	906c0000 	lbu	t4,0(v1)
65c04da8:	00ac402a 	slt	t0,a1,t4
65c04dac:	1100fffc 	beqz	t0,65c04da0 <getLunarString+0x3b4>
65c04db0:	24c60001 	addiu	a2,a2,1
65c04db4:	3c1165c1 	lui	s1,0x65c1
65c04db8:	28b50000 	slti	s5,a1,0
65c04dbc:	263385c0 	addiu	s3,s1,-31296
65c04dc0:	24bf0003 	addiu	ra,a1,3
65c04dc4:	00f3c821 	addu	t9,a3,s3
65c04dc8:	00b5f80a 	movz	ra,a1,s5
65c04dcc:	001fc083 	sra	t8,ra,0x2
65c04dd0:	8f30fffc 	lw	s0,-4(t9)
65c04dd4:	00187880 	sll	t7,t8,0x2
65c04dd8:	0006b080 	sll	s6,a2,0x2
65c04ddc:	02d06821 	addu	t5,s6,s0
65c04de0:	00af7023 	subu	t6,a1,t7
65c04de4:	01ae6021 	addu	t4,t5,t6
65c04de8:	38a80079 	xori	t0,a1,0x79
65c04dec:	39470004 	xori	a3,t2,0x4
65c04df0:	2cf10001 	sltiu	s1,a3,1
65c04df4:	38a30084 	xori	v1,a1,0x84
65c04df8:	81980000 	lb	t8,0(t4)
65c04dfc:	2d040001 	sltiu	a0,t0,1
65c04e00:	2c730001 	sltiu	s3,v1,1
65c04e04:	38b500c2 	xori	s5,a1,0xc2
65c04e08:	24060005 	li	a2,5
65c04e0c:	00911024 	and	v0,a0,s1
65c04e10:	395f0006 	xori	ra,t2,0x6
65c04e14:	00c2c00b 	movn	t8,a2,v0
65c04e18:	0271c824 	and	t9,s3,s1
65c04e1c:	2eb60001 	sltiu	s6,s5,1
65c04e20:	2ff00001 	sltiu	s0,ra,1
65c04e24:	0319300a 	movz	a2,t8,t9
65c04e28:	02d07824 	and	t7,s6,s0
65c04e2c:	252ef893 	addiu	t6,t1,-1901
65c04e30:	240d0006 	li	t5,6
65c04e34:	012b2823 	subu	a1,t1,t3
65c04e38:	00cf680a 	movz	t5,a2,t7
65c04e3c:	3c0b65c1 	lui	t3,0x65c1
65c04e40:	2dc900c8 	sltiu	t1,t6,200
65c04e44:	24a70001 	addiu	a3,a1,1
65c04e48:	ad6d8c30 	sw	t5,-29648(t3)
65c04e4c:	00002821 	move	a1,zero
65c04e50:	1120002b 	beqz	t1,65c04f00 <getLunarString+0x514>
65c04e54:	00001821 	move	v1,zero
65c04e58:	3c0465c1 	lui	a0,0x65c1
65c04e5c:	000a3080 	sll	a2,t2,0x2
65c04e60:	248389d8 	addiu	v1,a0,-30248
65c04e64:	00c31021 	addu	v0,a2,v1
65c04e68:	8c42fffc 	lw	v0,-4(v0)
65c04e6c:	904b0000 	lbu	t3,0(v0)
65c04e70:	00eb482a 	slt	t1,a3,t3
65c04e74:	15200006 	bnez	t1,65c04e90 <getLunarString+0x4a4>
65c04e78:	00401821 	move	v1,v0
65c04e7c:	24630001 	addiu	v1,v1,1
65c04e80:	906c0000 	lbu	t4,0(v1)
65c04e84:	00ec402a 	slt	t0,a3,t4
65c04e88:	1100fffc 	beqz	t0,65c04e7c <getLunarString+0x490>
65c04e8c:	24a50001 	addiu	a1,a1,1
65c04e90:	3c0e65c1 	lui	t6,0x65c1
65c04e94:	25cd8830 	addiu	t5,t6,-30672
65c04e98:	24e80003 	addiu	t0,a3,3
65c04e9c:	28ec0000 	slti	t4,a3,0
65c04ea0:	00cd1821 	addu	v1,a2,t5
65c04ea4:	00ec400a 	movz	t0,a3,t4
65c04ea8:	8c64fffc 	lw	a0,-4(v1)
65c04eac:	00081083 	sra	v0,t0,0x2
65c04eb0:	00055880 	sll	t3,a1,0x2
65c04eb4:	00024880 	sll	t1,v0,0x2
65c04eb8:	00e98823 	subu	s1,a3,t1
65c04ebc:	01649821 	addu	s3,t3,a0
65c04ec0:	38ff00ab 	xori	ra,a3,0xab
65c04ec4:	39590003 	xori	t9,t2,0x3
65c04ec8:	0271a821 	addu	s5,s3,s1
65c04ecc:	38f600b5 	xori	s6,a3,0xb5
65c04ed0:	394f0005 	xori	t7,t2,0x5
65c04ed4:	92a60000 	lbu	a2,0(s5)
65c04ed8:	2ff00001 	sltiu	s0,ra,1
65c04edc:	2f380001 	sltiu	t8,t9,1
65c04ee0:	24070015 	li	a3,21
65c04ee4:	02182824 	and	a1,s0,t8
65c04ee8:	2ecd0001 	sltiu	t5,s6,1
65c04eec:	2dee0001 	sltiu	t6,t7,1
65c04ef0:	00e5300b 	movn	a2,a3,a1
65c04ef4:	01ae5024 	and	t2,t5,t6
65c04ef8:	00e01821 	move	v1,a3
65c04efc:	00ca180a 	movz	v1,a2,t2
65c04f00:	8faf002c 	lw	t7,44(sp)
65c04f04:	8ee98c2c 	lw	t1,-29652(s7)
65c04f08:	8de48c28 	lw	a0,-29656(t7)
65c04f0c:	8faa0078 	lw	t2,120(sp)
65c04f10:	00043fc3 	sra	a3,a0,0x1f
65c04f14:	00e42826 	xor	a1,a3,a0
65c04f18:	3c0665c1 	lui	a2,0x65c1
65c04f1c:	00a74023 	subu	t0,a1,a3
65c04f20:	acc38c34 	sw	v1,-29644(a2)
65c04f24:	ad490008 	sw	t1,8(t2)
65c04f28:	ad520000 	sw	s2,0(t2)
65c04f2c:	ad480004 	sw	t0,4(t2)
65c04f30:	8fa3007c 	lw	v1,124(sp)
65c04f34:	24170002 	li	s7,2
65c04f38:	1477ff6e 	bne	v1,s7,65c04cf4 <getLunarString+0x308>
65c04f3c:	24160003 	li	s6,3
65c04f40:	1a40ff76 	blez	s2,65c04d1c <getLunarString+0x330>
65c04f44:	8fbf006c 	lw	ra,108(sp)
65c04f48:	1920ff74 	blez	t1,65c04d1c <getLunarString+0x330>
65c04f4c:	8fb40030 	lw	s4,48(sp)
65c04f50:	8e8a8c18 	lw	t2,-29672(s4)
65c04f54:	1940ff72 	blez	t2,65c04d20 <getLunarString+0x334>
65c04f58:	8fbe0068 	lw	s8,104(sp)
65c04f5c:	1080ff71 	beqz	a0,65c04d24 <getLunarString+0x338>
65c04f60:	8fb70064 	lw	s7,100(sp)
65c04f64:	8fb80028 	lw	t8,40(sp)
65c04f68:	8fb00038 	lw	s0,56(sp)
65c04f6c:	8f038c1c 	lw	v1,-29668(t8)
65c04f70:	8e1e8c34 	lw	s8,-29644(s0)
65c04f74:	107e010e 	beq	v1,s8,65c053b0 <getLunarString+0x9c4>
65c04f78:	8fbe0034 	lw	s8,52(sp)
65c04f7c:	8fc78c30 	lw	a3,-29648(s8)
65c04f80:	10670092 	beq	v1,a3,65c051cc <getLunarString+0x7e0>
65c04f84:	3c116666 	lui	s1,0x6666
65c04f88:	2657ffff 	addiu	s7,s2,-1
65c04f8c:	36336667 	ori	s3,s1,0x6667
65c04f90:	02f30018 	mult	s7,s3
65c04f94:	3c152aaa 	lui	s5,0x2aaa
65c04f98:	36a5aaab 	ori	a1,s5,0xaaab
65c04f9c:	0000f810 	mfhi	ra
65c04fa0:	02e50018 	mult	s7,a1
65c04fa4:	0017c7c3 	sra	t8,s7,0x1f
65c04fa8:	0000c810 	mfhi	t9
65c04fac:	001f8083 	sra	s0,ra,0x2
65c04fb0:	00199043 	sra	s2,t9,0x1
65c04fb4:	0258f023 	subu	s8,s2,t8
65c04fb8:	02183823 	subu	a3,s0,t8
65c04fbc:	001e5040 	sll	t2,s8,0x1
65c04fc0:	00072080 	sll	a0,a3,0x2
65c04fc4:	015eb021 	addu	s6,t2,s8
65c04fc8:	0087a021 	addu	s4,a0,a3
65c04fcc:	00167880 	sll	t7,s6,0x2
65c04fd0:	00141040 	sll	v0,s4,0x1
65c04fd4:	02ef1823 	subu	v1,s7,t7
65c04fd8:	3c1365c1 	lui	s3,0x65c1
65c04fdc:	3c1f65c1 	lui	ra,0x65c1
65c04fe0:	3c1265c1 	lui	s2,0x65c1
65c04fe4:	00032880 	sll	a1,v1,0x2
65c04fe8:	02e23023 	subu	a2,s7,v0
65c04fec:	00098080 	sll	s0,t1,0x2
65c04ff0:	3c0e65c1 	lui	t6,0x65c1
65c04ff4:	3c0b65c1 	lui	t3,0x65c1
65c04ff8:	00084080 	sll	t0,t0,0x2
65c04ffc:	26758330 	addiu	s5,s3,-31952
65c05000:	27f98300 	addiu	t9,ra,-32000
65c05004:	26588284 	addiu	t8,s2,-32124
65c05008:	00066080 	sll	t4,a2,0x2
65c0500c:	00b5f021 	addu	s8,a1,s5
65c05010:	01195021 	addu	t2,t0,t9
65c05014:	25cd8390 	addiu	t5,t6,-31856
65c05018:	25718360 	addiu	s1,t3,-31904
65c0501c:	0218a021 	addu	s4,s0,t8
65c05020:	8d43fffc 	lw	v1,-4(t2)
65c05024:	00b12021 	addu	a0,a1,s1
65c05028:	8fc20000 	lw	v0,0(s8)
65c0502c:	8e8afffc 	lw	t2,-4(s4)
65c05030:	018d3821 	addu	a3,t4,t5
65c05034:	8ce60000 	lw	a2,0(a3)
65c05038:	3c0965c0 	lui	t1,0x65c0
65c0503c:	8c870000 	lw	a3,0(a0)
65c05040:	8fa40070 	lw	a0,112(sp)
65c05044:	25257d74 	addiu	a1,t1,32116
65c05048:	afa20010 	sw	v0,16(sp)
65c0504c:	afa30014 	sw	v1,20(sp)
65c05050:	afaa0018 	sw	t2,24(sp)
65c05054:	0d701761 	jal	65c05d84 <sprintf>
65c05058:	00000000 	nop
65c0505c:	8fbf006c 	lw	ra,108(sp)
65c05060:	8fbe0068 	lw	s8,104(sp)
65c05064:	8fb70064 	lw	s7,100(sp)
65c05068:	8fb60060 	lw	s6,96(sp)
65c0506c:	8fb5005c 	lw	s5,92(sp)
65c05070:	8fb40058 	lw	s4,88(sp)
65c05074:	8fb30054 	lw	s3,84(sp)
65c05078:	8fb20050 	lw	s2,80(sp)
65c0507c:	8fb1004c 	lw	s1,76(sp)
65c05080:	8fb00048 	lw	s0,72(sp)
65c05084:	00001021 	move	v0,zero
65c05088:	03e00008 	jr	ra
65c0508c:	27bd0070 	addiu	sp,sp,112
65c05090:	1a40ff22 	blez	s2,65c04d1c <getLunarString+0x330>
65c05094:	8fbf006c 	lw	ra,108(sp)
65c05098:	1920ff20 	blez	t1,65c04d1c <getLunarString+0x330>
65c0509c:	8fab0030 	lw	t3,48(sp)
65c050a0:	8d6a8c18 	lw	t2,-29672(t3)
65c050a4:	1940ff1e 	blez	t2,65c04d20 <getLunarString+0x334>
65c050a8:	8fbe0068 	lw	s8,104(sp)
65c050ac:	1080ff1d 	beqz	a0,65c04d24 <getLunarString+0x338>
65c050b0:	8fb70064 	lw	s7,100(sp)
65c050b4:	8fae0028 	lw	t6,40(sp)
65c050b8:	8fad0038 	lw	t5,56(sp)
65c050bc:	8dc38c1c 	lw	v1,-29668(t6)
65c050c0:	8dac8c34 	lw	t4,-29644(t5)
65c050c4:	106c00f5 	beq	v1,t4,65c0549c <getLunarString+0xab0>
65c050c8:	8fac0034 	lw	t4,52(sp)
65c050cc:	8d878c30 	lw	a3,-29648(t4)
65c050d0:	1067007c 	beq	v1,a3,65c052c4 <getLunarString+0x8d8>
65c050d4:	3c142aaa 	lui	s4,0x2aaa
65c050d8:	3c066666 	lui	a2,0x6666
65c050dc:	265fffff 	addiu	ra,s2,-1
65c050e0:	34de6667 	ori	s8,a2,0x6667
65c050e4:	03fe0018 	mult	ra,s8
65c050e8:	3685aaab 	ori	a1,s4,0xaaab
65c050ec:	0000b010 	mfhi	s6
65c050f0:	03e50018 	mult	ra,a1
65c050f4:	001f77c3 	sra	t6,ra,0x1f
65c050f8:	00007810 	mfhi	t7
65c050fc:	00166883 	sra	t5,s6,0x2
65c05100:	000fb843 	sra	s7,t7,0x1
65c05104:	02ee6023 	subu	t4,s7,t6
65c05108:	01ae3823 	subu	a3,t5,t6
65c0510c:	00072080 	sll	a0,a3,0x2
65c05110:	000c5040 	sll	t2,t4,0x1
65c05114:	00875821 	addu	t3,a0,a3
65c05118:	014c8821 	addu	s1,t2,t4
65c0511c:	000ba840 	sll	s5,t3,0x1
65c05120:	00119880 	sll	s3,s1,0x2
65c05124:	03f31823 	subu	v1,ra,s3
65c05128:	3c0265c1 	lui	v0,0x65c1
65c0512c:	03f5c823 	subu	t9,ra,s5
65c05130:	3c1065c1 	lui	s0,0x65c1
65c05134:	3c1e65c1 	lui	s8,0x65c1
65c05138:	3c1665c1 	lui	s6,0x65c1
65c0513c:	3c1765c1 	lui	s7,0x65c1
65c05140:	00032880 	sll	a1,v1,0x2
65c05144:	245281fc 	addiu	s2,v0,-32260
65c05148:	260681cc 	addiu	a2,s0,-32308
65c0514c:	00096880 	sll	t5,t1,0x2
65c05150:	0019c080 	sll	t8,t9,0x2
65c05154:	00084080 	sll	t0,t0,0x2
65c05158:	27d4819c 	addiu	s4,s8,-32356
65c0515c:	26cf816c 	addiu	t7,s6,-32404
65c05160:	26ee80f0 	addiu	t6,s7,-32528
65c05164:	00a62021 	addu	a0,a1,a2
65c05168:	03123821 	addu	a3,t8,s2
65c0516c:	00b46021 	addu	t4,a1,s4
65c05170:	010f5021 	addu	t2,t0,t7
65c05174:	01ae5821 	addu	t3,t5,t6
65c05178:	8ce60000 	lw	a2,0(a3)
65c0517c:	8d43fffc 	lw	v1,-4(t2)
65c05180:	8c870000 	lw	a3,0(a0)
65c05184:	8d820000 	lw	v0,0(t4)
65c05188:	8d6afffc 	lw	t2,-4(t3)
65c0518c:	3c0965c0 	lui	t1,0x65c0
65c05190:	8fa40070 	lw	a0,112(sp)
65c05194:	25257d88 	addiu	a1,t1,32136
65c05198:	afa20010 	sw	v0,16(sp)
65c0519c:	afa30014 	sw	v1,20(sp)
65c051a0:	1000ffac 	b	65c05054 <getLunarString+0x668>
65c051a4:	afaa0018 	sw	t2,24(sp)
65c051a8:	8fb00040 	lw	s0,64(sp)
65c051ac:	1000fee8 	b	65c04d50 <getLunarString+0x364>
65c051b0:	8e098c14 	lw	t1,-29676(s0)
65c051b4:	00c02021 	move	a0,a2
65c051b8:	00002821 	move	a1,zero
65c051bc:	0d701a88 	jal	65c06a20 <memset>
65c051c0:	2406000c 	li	a2,12
65c051c4:	1000fed5 	b	65c04d1c <getLunarString+0x330>
65c051c8:	8fbf006c 	lw	ra,108(sp)
65c051cc:	3c166666 	lui	s6,0x6666
65c051d0:	2650ffff 	addiu	s0,s2,-1
65c051d4:	36cf6667 	ori	t7,s6,0x6667
65c051d8:	020f0018 	mult	s0,t7
65c051dc:	3c172aaa 	lui	s7,0x2aaa
65c051e0:	36e2aaab 	ori	v0,s7,0xaaab
65c051e4:	00001810 	mfhi	v1
65c051e8:	02020018 	mult	s0,v0
65c051ec:	00106fc3 	sra	t5,s0,0x1f
65c051f0:	00003010 	mfhi	a2
65c051f4:	00036083 	sra	t4,v1,0x2
65c051f8:	00067043 	sra	t6,a2,0x1
65c051fc:	01cd9823 	subu	s3,t6,t5
65c05200:	0013a840 	sll	s5,s3,0x1
65c05204:	018d5823 	subu	t3,t4,t5
65c05208:	02b3c821 	addu	t9,s5,s3
65c0520c:	000b8880 	sll	s1,t3,0x2
65c05210:	00199080 	sll	s2,t9,0x2
65c05214:	022bf821 	addu	ra,s1,t3
65c05218:	02122823 	subu	a1,s0,s2
65c0521c:	3c1765c1 	lui	s7,0x65c1
65c05220:	3c0e65c1 	lui	t6,0x65c1
65c05224:	3c0c65c1 	lui	t4,0x65c1
65c05228:	3c1365c1 	lui	s3,0x65c1
65c0522c:	00053080 	sll	a2,a1,0x2
65c05230:	001fc040 	sll	t8,ra,0x1
65c05234:	26e28330 	addiu	v0,s7,-31952
65c05238:	000af880 	sll	ra,t2,0x2
65c0523c:	25c38300 	addiu	v1,t6,-32000
65c05240:	258b8284 	addiu	t3,t4,-32124
65c05244:	00086880 	sll	t5,t0,0x2
65c05248:	00098880 	sll	s1,t1,0x2
65c0524c:	26758224 	addiu	s5,s3,-32220
65c05250:	02183823 	subu	a3,s0,t8
65c05254:	01a34021 	addu	t0,t5,v1
65c05258:	00c2c021 	addu	t8,a2,v0
65c0525c:	3c1e65c1 	lui	s8,0x65c1
65c05260:	3c1665c1 	lui	s6,0x65c1
65c05264:	022b4821 	addu	t1,s1,t3
65c05268:	03f58021 	addu	s0,ra,s5
65c0526c:	8d03fffc 	lw	v1,-4(t0)
65c05270:	8f020000 	lw	v0,0(t8)
65c05274:	8d2bfffc 	lw	t3,-4(t1)
65c05278:	8e08fffc 	lw	t0,-4(s0)
65c0527c:	00072080 	sll	a0,a3,0x2
65c05280:	27d48390 	addiu	s4,s8,-31856
65c05284:	26cf8360 	addiu	t7,s6,-31904
65c05288:	0094c821 	addu	t9,a0,s4
65c0528c:	00cf9021 	addu	s2,a2,t7
65c05290:	3c0a65c0 	lui	t2,0x65c0
65c05294:	8fa40070 	lw	a0,112(sp)
65c05298:	8f260000 	lw	a2,0(t9)
65c0529c:	8e470000 	lw	a3,0(s2)
65c052a0:	25457d9c 	addiu	a1,t2,32156
65c052a4:	afa20010 	sw	v0,16(sp)
65c052a8:	afa30014 	sw	v1,20(sp)
65c052ac:	afab0018 	sw	t3,24(sp)
65c052b0:	afa8001c 	sw	t0,28(sp)
65c052b4:	0d701761 	jal	65c05d84 <sprintf>
65c052b8:	00000000 	nop
65c052bc:	1000ff68 	b	65c05060 <getLunarString+0x674>
65c052c0:	8fbf006c 	lw	ra,108(sp)
65c052c4:	3c116666 	lui	s1,0x6666
65c052c8:	264dffff 	addiu	t5,s2,-1
65c052cc:	36336667 	ori	s3,s1,0x6667
65c052d0:	01b30018 	mult	t5,s3
65c052d4:	3c152aaa 	lui	s5,0x2aaa
65c052d8:	36bfaaab 	ori	ra,s5,0xaaab
65c052dc:	00001810 	mfhi	v1
65c052e0:	01bf0018 	mult	t5,ra
65c052e4:	000d97c3 	sra	s2,t5,0x1f
65c052e8:	0000c810 	mfhi	t9
65c052ec:	0003c083 	sra	t8,v1,0x2
65c052f0:	00191043 	sra	v0,t9,0x1
65c052f4:	0052f023 	subu	s8,v0,s2
65c052f8:	03128023 	subu	s0,t8,s2
65c052fc:	00103080 	sll	a2,s0,0x2
65c05300:	001ea040 	sll	s4,s8,0x1
65c05304:	00d0b021 	addu	s6,a2,s0
65c05308:	029e7821 	addu	t7,s4,s8
65c0530c:	00167040 	sll	t6,s6,0x1
65c05310:	000fb880 	sll	s7,t7,0x2
65c05314:	01b72823 	subu	a1,t5,s7
65c05318:	01ae3823 	subu	a3,t5,t6
65c0531c:	3c0265c1 	lui	v0,0x65c1
65c05320:	3c0c65c1 	lui	t4,0x65c1
65c05324:	3c1165c1 	lui	s1,0x65c1
65c05328:	3c1565c1 	lui	s5,0x65c1
65c0532c:	3c1265c1 	lui	s2,0x65c1
65c05330:	3c1e65c1 	lui	s8,0x65c1
65c05334:	0005c880 	sll	t9,a1,0x2
65c05338:	00072080 	sll	a0,a3,0x2
65c0533c:	258b81fc 	addiu	t3,t4,-32260
65c05340:	00093080 	sll	a2,t1,0x2
65c05344:	000ab080 	sll	s6,t2,0x2
65c05348:	2643816c 	addiu	v1,s2,-32404
65c0534c:	245080f0 	addiu	s0,v0,-32528
65c05350:	263381cc 	addiu	s3,s1,-32308
65c05354:	0008c080 	sll	t8,t0,0x2
65c05358:	26bf819c 	addiu	ra,s5,-32356
65c0535c:	27d48090 	addiu	s4,s8,-32624
65c05360:	008b7821 	addu	t7,a0,t3
65c05364:	03034021 	addu	t0,t8,v1
65c05368:	00d04821 	addu	t1,a2,s0
65c0536c:	0333b821 	addu	s7,t9,s3
65c05370:	033f7021 	addu	t6,t9,ra
65c05374:	02d46821 	addu	t5,s6,s4
65c05378:	8d03fffc 	lw	v1,-4(t0)
65c0537c:	8de60000 	lw	a2,0(t7)
65c05380:	8ee70000 	lw	a3,0(s7)
65c05384:	8dc20000 	lw	v0,0(t6)
65c05388:	8d2bfffc 	lw	t3,-4(t1)
65c0538c:	8da8fffc 	lw	t0,-4(t5)
65c05390:	3c0a65c0 	lui	t2,0x65c0
65c05394:	8fa40070 	lw	a0,112(sp)
65c05398:	25457db4 	addiu	a1,t2,32180
65c0539c:	afa20010 	sw	v0,16(sp)
65c053a0:	afa30014 	sw	v1,20(sp)
65c053a4:	afab0018 	sw	t3,24(sp)
65c053a8:	1000ffc2 	b	65c052b4 <getLunarString+0x8c8>
65c053ac:	afa8001c 	sw	t0,28(sp)
65c053b0:	3c146666 	lui	s4,0x6666
65c053b4:	2659ffff 	addiu	t9,s2,-1
65c053b8:	36846667 	ori	a0,s4,0x6667
65c053bc:	03240018 	mult	t9,a0
65c053c0:	3c162aaa 	lui	s6,0x2aaa
65c053c4:	36cfaaab 	ori	t7,s6,0xaaab
65c053c8:	00002810 	mfhi	a1
65c053cc:	032f0018 	mult	t9,t7
65c053d0:	001937c3 	sra	a2,t9,0x1f
65c053d4:	0000b810 	mfhi	s7
65c053d8:	00057083 	sra	t6,a1,0x2
65c053dc:	00171043 	sra	v0,s7,0x1
65c053e0:	00466023 	subu	t4,v0,a2
65c053e4:	01c61823 	subu	v1,t6,a2
65c053e8:	00036880 	sll	t5,v1,0x2
65c053ec:	000c5840 	sll	t3,t4,0x1
65c053f0:	01a38821 	addu	s1,t5,v1
65c053f4:	016c9821 	addu	s3,t3,t4
65c053f8:	0011f840 	sll	ra,s1,0x1
65c053fc:	0013a880 	sll	s5,s3,0x2
65c05400:	03359023 	subu	s2,t9,s5
65c05404:	033fc023 	subu	t8,t9,ra
65c05408:	3c0365c1 	lui	v1,0x65c1
65c0540c:	3c1065c1 	lui	s0,0x65c1
65c05410:	3c1465c1 	lui	s4,0x65c1
65c05414:	3c1665c1 	lui	s6,0x65c1
65c05418:	3c1765c1 	lui	s7,0x65c1
65c0541c:	3c0e65c1 	lui	t6,0x65c1
65c05420:	00122880 	sll	a1,s2,0x2
65c05424:	24628254 	addiu	v0,v1,-32172
65c05428:	00183880 	sll	a3,t8,0x2
65c0542c:	26848360 	addiu	a0,s4,-31904
65c05430:	00084080 	sll	t0,t0,0x2
65c05434:	26e68300 	addiu	a2,s7,-32000
65c05438:	261e8390 	addiu	s8,s0,-31856
65c0543c:	00094880 	sll	t1,t1,0x2
65c05440:	000a6080 	sll	t4,t2,0x2
65c05444:	26cf8330 	addiu	t7,s6,-31952
65c05448:	25cd8284 	addiu	t5,t6,-32124
65c0544c:	00fe5821 	addu	t3,a3,s8
65c05450:	00a48821 	addu	s1,a1,a0
65c05454:	0106a821 	addu	s5,t0,a2
65c05458:	00af9821 	addu	s3,a1,t7
65c0545c:	0182c821 	addu	t9,t4,v0
65c05460:	012df821 	addu	ra,t1,t5
65c05464:	8d660000 	lw	a2,0(t3)
65c05468:	8e270000 	lw	a3,0(s1)
65c0546c:	8e620000 	lw	v0,0(s3)
65c05470:	8ea3fffc 	lw	v1,-4(s5)
65c05474:	8febfffc 	lw	t3,-4(ra)
65c05478:	8f28fffc 	lw	t0,-4(t9)
65c0547c:	3c1265c0 	lui	s2,0x65c0
65c05480:	8fa40070 	lw	a0,112(sp)
65c05484:	26457dcc 	addiu	a1,s2,32204
65c05488:	afa20010 	sw	v0,16(sp)
65c0548c:	afa30014 	sw	v1,20(sp)
65c05490:	afab0018 	sw	t3,24(sp)
65c05494:	1000ff87 	b	65c052b4 <getLunarString+0x8c8>
65c05498:	afa8001c 	sw	t0,28(sp)
65c0549c:	3c0b6666 	lui	t3,0x6666
65c054a0:	264fffff 	addiu	t7,s2,-1
65c054a4:	35646667 	ori	a0,t3,0x6667
65c054a8:	01e40018 	mult	t7,a0
65c054ac:	3c112aaa 	lui	s1,0x2aaa
65c054b0:	3633aaab 	ori	s3,s1,0xaaab
65c054b4:	00002810 	mfhi	a1
65c054b8:	01f30018 	mult	t7,s3
65c054bc:	000fcfc3 	sra	t9,t7,0x1f
65c054c0:	0000a810 	mfhi	s5
65c054c4:	00059083 	sra	s2,a1,0x2
65c054c8:	0015f843 	sra	ra,s5,0x1
65c054cc:	03f91023 	subu	v0,ra,t9
65c054d0:	02591823 	subu	v1,s2,t9
65c054d4:	0003c080 	sll	t8,v1,0x2
65c054d8:	00028040 	sll	s0,v0,0x1
65c054dc:	03033021 	addu	a2,t8,v1
65c054e0:	0202f021 	addu	s8,s0,v0
65c054e4:	0006b040 	sll	s6,a2,0x1
65c054e8:	001ea080 	sll	s4,s8,0x2
65c054ec:	01f4b823 	subu	s7,t7,s4
65c054f0:	01f67023 	subu	t6,t7,s6
65c054f4:	3c0b65c1 	lui	t3,0x65c1
65c054f8:	3c0265c1 	lui	v0,0x65c1
65c054fc:	3c0d65c1 	lui	t5,0x65c1
65c05500:	3c1165c1 	lui	s1,0x65c1
65c05504:	3c1565c1 	lui	s5,0x65c1
65c05508:	3c1265c1 	lui	s2,0x65c1
65c0550c:	00172880 	sll	a1,s7,0x2
65c05510:	256481cc 	addiu	a0,t3,-32308
65c05514:	244380c0 	addiu	v1,v0,-32576
65c05518:	000e3880 	sll	a3,t6,0x2
65c0551c:	00098080 	sll	s0,t1,0x2
65c05520:	000a3080 	sll	a2,t2,0x2
65c05524:	25ac81fc 	addiu	t4,t5,-32260
65c05528:	0008c880 	sll	t9,t0,0x2
65c0552c:	2633819c 	addiu	s3,s1,-32356
65c05530:	26bf816c 	addiu	ra,s5,-32404
65c05534:	265880f0 	addiu	t8,s2,-32528
65c05538:	00a4a021 	addu	s4,a1,a0
65c0553c:	00c3b821 	addu	s7,a2,v1
65c05540:	00ecf021 	addu	s8,a3,t4
65c05544:	00b3b021 	addu	s6,a1,s3
65c05548:	033f4021 	addu	t0,t9,ra
65c0554c:	02187821 	addu	t7,s0,t8
65c05550:	8d03fffc 	lw	v1,-4(t0)
65c05554:	8fc60000 	lw	a2,0(s8)
65c05558:	8e870000 	lw	a3,0(s4)
65c0555c:	8ec20000 	lw	v0,0(s6)
65c05560:	8debfffc 	lw	t3,-4(t7)
65c05564:	8ee8fffc 	lw	t0,-4(s7)
65c05568:	3c0965c0 	lui	t1,0x65c0
65c0556c:	8fa40070 	lw	a0,112(sp)
65c05570:	25257de4 	addiu	a1,t1,32228
65c05574:	afa20010 	sw	v0,16(sp)
65c05578:	afa30014 	sw	v1,20(sp)
65c0557c:	afab0018 	sw	t3,24(sp)
65c05580:	1000ff4c 	b	65c052b4 <getLunarString+0x8c8>
65c05584:	afa8001c 	sw	t0,28(sp)

65c05588 <headbar_load_style>:
65c05588:	3c030013 	lui	v1,0x13
65c0558c:	34630026 	ori	v1,v1,0x26
65c05590:	0000000c 	syscall	# syscall 0x00130026 headbar_load_style

65c05594 <headbar_paint>:
65c05594:	3c030013 	lui	v1,0x13
65c05598:	34630027 	ori	v1,v1,0x27
65c0559c:	0000000c 	syscall	# syscall 0x00130027 headbar_paint

65c055a0 <headbar_proc_gui>:
65c055a0:	3c030013 	lui	v1,0x13
65c055a4:	34630028 	ori	v1,v1,0x28
65c055a8:	0000000c 	syscall	# syscall 0x00130028 headbar_proc_gui

65c055ac <headbar_create>:
65c055ac:	3c030013 	lui	v1,0x13
65c055b0:	34630029 	ori	v1,v1,0x29
65c055b4:	0000000c 	syscall	# syscall 0x00130029 headbar_create

65c055b8 <headbar_delete>:
65c055b8:	3c030013 	lui	v1,0x13
65c055bc:	3463002a 	ori	v1,v1,0x2a
65c055c0:	0000000c 	syscall	# syscall 0x0013002a headbar_delete

65c055c4 <msgbox_proc_gui>:
65c055c4:	3c030013 	lui	v1,0x13
65c055c8:	34630056 	ori	v1,v1,0x56
65c055cc:	0000000c 	syscall	# syscall 0x00130056 msgbox_proc_gui

65c055d0 <msgbox_proc_sys>:
65c055d0:	3c030013 	lui	v1,0x13
65c055d4:	34630057 	ori	v1,v1,0x57
65c055d8:	0000000c 	syscall	# syscall 0x00130057 msgbox_proc_sys

65c055dc <msgbox_create>:
65c055dc:	3c030013 	lui	v1,0x13
65c055e0:	34630058 	ori	v1,v1,0x58
65c055e4:	0000000c 	syscall	# syscall 0x00130058 msgbox_create

65c055e8 <msgbox_paint>:
65c055e8:	3c030013 	lui	v1,0x13
65c055ec:	34630059 	ori	v1,v1,0x59
65c055f0:	0000000c 	syscall	# syscall 0x00130059 msgbox_paint

65c055f4 <msgbox_delete>:
65c055f4:	3c030013 	lui	v1,0x13
65c055f8:	3463005a 	ori	v1,v1,0x5a
65c055fc:	0000000c 	syscall	# syscall 0x0013005a msgbox_delete

65c05600 <msgbox_load_style>:
65c05600:	3c030013 	lui	v1,0x13
65c05604:	3463005b 	ori	v1,v1,0x5b
65c05608:	0000000c 	syscall	# syscall 0x0013005b msgbox_load_style

65c0560c <volumebar_proc_gui>:
65c0560c:	3c030013 	lui	v1,0x13
65c05610:	3463006b 	ori	v1,v1,0x6b
65c05614:	0000000c 	syscall	# syscall 0x0013006b volumebar_proc_gui

65c05618 <volumebar_create>:
65c05618:	3c030013 	lui	v1,0x13
65c0561c:	3463006c 	ori	v1,v1,0x6c
65c05620:	0000000c 	syscall	# syscall 0x0013006c volumebar_create

65c05624 <volumebar_delete>:
65c05624:	3c030013 	lui	v1,0x13
65c05628:	3463006d 	ori	v1,v1,0x6d
65c0562c:	0000000c 	syscall	# syscall 0x0013006d volumebar_delete

65c05630 <volumebar_paint>:
65c05630:	3c030013 	lui	v1,0x13
65c05634:	3463006e 	ori	v1,v1,0x6e
65c05638:	0000000c 	syscall	# syscall 0x0013006e volumebar_paint

65c0563c <volumebar_load_style>:
65c0563c:	3c030013 	lui	v1,0x13
65c05640:	3463006f 	ori	v1,v1,0x6f
65c05644:	0000000c 	syscall	# syscall 0x0013006f volumebar_load_style

65c05648 <close_style_file>:
65c05648:	3c03000d 	lui	v1,0xd
65c0564c:	34630001 	ori	v1,v1,0x1
65c05650:	0000000c 	syscall	# syscall 0x000d0001 close_style_file
65c05654:	00000000 	nop

65c05658 <load_scene>:
65c05658:	3c03000d 	lui	v1,0xd
65c0565c:	34630002 	ori	v1,v1,0x2
65c05660:	0000000c 	syscall	# syscall 0x000d0002 load_scene
65c05664:	00000000 	nop

65c05668 <free_scene>:
65c05668:	3c03000d 	lui	v1,0xd
65c0566c:	34630003 	ori	v1,v1,0x3
65c05670:	0000000c 	syscall	# syscall 0x000d0003 free_scene
65c05674:	00000000 	nop

65c05678 <get_scene_child>:
65c05678:	3c03000d 	lui	v1,0xd
65c0567c:	34630004 	ori	v1,v1,0x4
65c05680:	0000000c 	syscall	# syscall 0x000d0004 get_scene_child
65c05684:	00000000 	nop

65c05688 <open_style_file>:
65c05688:	3c03000d 	lui	v1,0xd
65c0568c:	0000000c 	syscall	# syscall 0x000d0000 open_style_file
65c05690:	00000000 	nop

65c05694 <get_picregion_frame>:
65c05694:	3c03000d 	lui	v1,0xd
65c05698:	34630008 	ori	v1,v1,0x8
65c0569c:	0000000c 	syscall	# syscall 0x000d0008 get_picregion_frame
65c056a0:	00000000 	nop

65c056a4 <sys_pm_set_clk_domain>:
65c056a4:	3c030012 	lui	v1,0x12
65c056a8:	3463008f 	ori	v1,v1,0x8f
65c056ac:	0000000c 	syscall	# syscall 0x0012008f sys_pm_set_clk_domain

65c056b0 <sys_pm_clear_clk_domain>:
65c056b0:	3c030012 	lui	v1,0x12
65c056b4:	34630090 	ori	v1,v1,0x90
65c056b8:	0000000c 	syscall	# syscall 0x00120090 sys_pm_clear_clk_domain

65c056bc <sys_get_common_theme_res_dir>:
65c056bc:	3c030012 	lui	v1,0x12
65c056c0:	34630094 	ori	v1,v1,0x94
65c056c4:	0000000c 	syscall	# syscall 0x00120094 sys_get_common_theme_res_dir

65c056c8 <sys_get_common_string_res_dir>:
65c056c8:	3c030012 	lui	v1,0x12
65c056cc:	34630095 	ori	v1,v1,0x95
65c056d0:	0000000c 	syscall	# syscall 0x00120095 sys_get_common_string_res_dir

65c056d4 <canvas_get_focus>:
65c056d4:	3c030012 	lui	v1,0x12
65c056d8:	3463009f 	ori	v1,v1,0x9f
65c056dc:	0000000c 	syscall	# syscall 0x0012009f canvas_get_focus

65c056e0 <get_user_bg_pic>:
65c056e0:	3c030012 	lui	v1,0x12
65c056e4:	34630023 	ori	v1,v1,0x23
65c056e8:	0000000c 	syscall	# syscall 0x00120023 get_user_bg_pic

65c056ec <applib_init>:
65c056ec:	3c030012 	lui	v1,0x12
65c056f0:	34630036 	ori	v1,v1,0x36
65c056f4:	0000000c 	syscall	# syscall 0x00120036 applib_init

65c056f8 <applib_quit>:
65c056f8:	3c030012 	lui	v1,0x12
65c056fc:	34630037 	ori	v1,v1,0x37
65c05700:	0000000c 	syscall	# syscall 0x00120037 applib_quit

65c05704 <get_msg>:
65c05704:	3c030012 	lui	v1,0x12
65c05708:	34630038 	ori	v1,v1,0x38
65c0570c:	0000000c 	syscall	# syscall 0x00120038 get_msg

65c05710 <reply_sync_msg>:
65c05710:	3c030012 	lui	v1,0x12
65c05714:	3463003a 	ori	v1,v1,0x3a
65c05718:	0000000c 	syscall	# syscall 0x0012003a reply_sync_msg

65c0571c <dispatch_msg>:
65c0571c:	3c030012 	lui	v1,0x12
65c05720:	3463003d 	ori	v1,v1,0x3d
65c05724:	0000000c 	syscall	# syscall 0x0012003d dispatch_msg

65c05728 <register_sys_dispatcher>:
65c05728:	3c030012 	lui	v1,0x12
65c0572c:	3463003e 	ori	v1,v1,0x3e
65c05730:	0000000c 	syscall	# syscall 0x0012003e register_sys_dispatcher

65c05734 <unregister_sys_dispatcher>:
65c05734:	3c030012 	lui	v1,0x12
65c05738:	3463003f 	ori	v1,v1,0x3f
65c0573c:	0000000c 	syscall	# syscall 0x0012003f unregister_sys_dispatcher

65c05740 <exit_msg_loop>:
65c05740:	3c030012 	lui	v1,0x12
65c05744:	34630040 	ori	v1,v1,0x40
65c05748:	0000000c 	syscall	# syscall 0x00120040 exit_msg_loop

65c0574c <clear_key_msg_queue>:
65c0574c:	3c030012 	lui	v1,0x12
65c05750:	34630042 	ori	v1,v1,0x42
65c05754:	0000000c 	syscall	# syscall 0x00120042 clear_key_msg_queue

65c05758 <sty_open_common_pic_res>:
65c05758:	3c030012 	lui	v1,0x12
65c0575c:	34630047 	ori	v1,v1,0x47
65c05760:	0000000c 	syscall	# syscall 0x00120047 sty_open_common_pic_res

65c05764 <sty_open_common_str_res>:
65c05764:	3c030012 	lui	v1,0x12
65c05768:	34630048 	ori	v1,v1,0x48
65c0576c:	0000000c 	syscall	# syscall 0x00120048 sty_open_common_str_res

65c05770 <sty_close_common_pic_res>:
65c05770:	3c030012 	lui	v1,0x12
65c05774:	34630049 	ori	v1,v1,0x49
65c05778:	0000000c 	syscall	# syscall 0x00120049 sty_close_common_pic_res

65c0577c <sty_close_common_str_res>:
65c0577c:	3c030012 	lui	v1,0x12
65c05780:	3463004a 	ori	v1,v1,0x4a
65c05784:	0000000c 	syscall	# syscall 0x0012004a sty_close_common_str_res

65c05788 <sty_open_app_pic_res>:
65c05788:	3c030012 	lui	v1,0x12
65c0578c:	3463004b 	ori	v1,v1,0x4b
65c05790:	0000000c 	syscall	# syscall 0x0012004b sty_open_app_pic_res

65c05794 <sty_open_app_str_res>:
65c05794:	3c030012 	lui	v1,0x12
65c05798:	3463004c 	ori	v1,v1,0x4c
65c0579c:	0000000c 	syscall	# syscall 0x0012004c sty_open_app_str_res

65c057a0 <sty_close_app_pic_res>:
65c057a0:	3c030012 	lui	v1,0x12
65c057a4:	3463004d 	ori	v1,v1,0x4d
65c057a8:	0000000c 	syscall	# syscall 0x0012004d sty_close_app_pic_res

65c057ac <sty_close_app_str_res>:
65c057ac:	3c030012 	lui	v1,0x12
65c057b0:	3463004e 	ori	v1,v1,0x4e
65c057b4:	0000000c 	syscall	# syscall 0x0012004e sty_close_app_str_res

65c057b8 <sty_set_app_scene>:
65c057b8:	3c030012 	lui	v1,0x12
65c057bc:	3463004f 	ori	v1,v1,0x4f
65c057c0:	0000000c 	syscall	# syscall 0x0012004f sty_set_app_scene

65c057c4 <sty_set_common_scene>:
65c057c4:	3c030012 	lui	v1,0x12
65c057c8:	34630051 	ori	v1,v1,0x51
65c057cc:	0000000c 	syscall	# syscall 0x00120051 sty_set_common_scene

65c057d0 <sty_set_text_encoding>:
65c057d0:	3c030012 	lui	v1,0x12
65c057d4:	34630053 	ori	v1,v1,0x53
65c057d8:	0000000c 	syscall	# syscall 0x00120053 sty_set_text_encoding

65c057dc <sty_draw_picture_id>:
65c057dc:	3c030012 	lui	v1,0x12
65c057e0:	34630061 	ori	v1,v1,0x61
65c057e4:	0000000c 	syscall	# syscall 0x00120061 sty_draw_picture_id

65c057e8 <sty_draw_picture_res>:
65c057e8:	3c030012 	lui	v1,0x12
65c057ec:	34630062 	ori	v1,v1,0x62
65c057f0:	0000000c 	syscall	# syscall 0x00120062 sty_draw_picture_res

65c057f4 <sty_draw_sub_picture_id>:
65c057f4:	3c030012 	lui	v1,0x12
65c057f8:	34630065 	ori	v1,v1,0x65
65c057fc:	0000000c 	syscall	# syscall 0x00120065 sty_draw_sub_picture_id

65c05800 <sty_draw_bitmap>:
65c05800:	3c030012 	lui	v1,0x12
65c05804:	34630066 	ori	v1,v1,0x66
65c05808:	0000000c 	syscall	# syscall 0x00120066 sty_draw_bitmap

65c0580c <sty_draw_sub_bitmap>:
65c0580c:	3c030012 	lui	v1,0x12
65c05810:	34630067 	ori	v1,v1,0x67
65c05814:	0000000c 	syscall	# syscall 0x00120067 sty_draw_sub_bitmap

65c05818 <sty_create_bitmap>:
65c05818:	3c030012 	lui	v1,0x12
65c0581c:	34630068 	ori	v1,v1,0x68
65c05820:	0000000c 	syscall	# syscall 0x00120068 sty_create_bitmap

65c05824 <sty_delete_bitmap>:
65c05824:	3c030012 	lui	v1,0x12
65c05828:	3463006a 	ori	v1,v1,0x6a
65c0582c:	0000000c 	syscall	# syscall 0x0012006a sty_delete_bitmap

65c05830 <sty_get_view_rotation>:
65c05830:	3c030012 	lui	v1,0x12
65c05834:	3463006d 	ori	v1,v1,0x6d
65c05838:	0000000c 	syscall	# syscall 0x0012006d sty_get_view_rotation

65c0583c <sty_set_screen_rotation>:
65c0583c:	3c030012 	lui	v1,0x12
65c05840:	3463006e 	ori	v1,v1,0x6e
65c05844:	0000000c 	syscall	# syscall 0x0012006e sty_set_screen_rotation

65c05848 <sys_get_app_theme_res_dir>:
65c05848:	3c030012 	lui	v1,0x12
65c0584c:	34630072 	ori	v1,v1,0x72
65c05850:	0000000c 	syscall	# syscall 0x00120072 sys_get_app_theme_res_dir

65c05854 <sys_get_app_string_res_dir>:
65c05854:	3c030012 	lui	v1,0x12
65c05858:	34630074 	ori	v1,v1,0x74
65c0585c:	0000000c 	syscall	# syscall 0x00120074 sys_get_app_string_res_dir

65c05860 <sys_get_cur_language_codes>:
65c05860:	3c030012 	lui	v1,0x12
65c05864:	34630075 	ori	v1,v1,0x75
65c05868:	0000000c 	syscall	# syscall 0x00120075 sys_get_cur_language_codes

65c0586c <sys_get_cur_language_id>:
65c0586c:	3c030012 	lui	v1,0x12
65c05870:	34630076 	ori	v1,v1,0x76
65c05874:	0000000c 	syscall	# syscall 0x00120076 sys_get_cur_language_id

65c05878 <sys_get_default_font_file>:
65c05878:	3c030012 	lui	v1,0x12
65c0587c:	3463007b 	ori	v1,v1,0x7b
65c05880:	0000000c 	syscall	# syscall 0x0012007b sys_get_default_font_file

65c05884 <fusion_set_first_frame>:
65c05884:	3c030017 	lui	v1,0x17
65c05888:	34630001 	ori	v1,v1,0x1
65c0588c:	0000000c 	syscall	# syscall 0x00170001 fusion_set_first_frame

65c05890 <fusion_set_last_frame>:
65c05890:	3c030017 	lui	v1,0x17
65c05894:	34630002 	ori	v1,v1,0x2
65c05898:	0000000c 	syscall	# syscall 0x00170002 fusion_set_last_frame

65c0589c <fusion_display>:
65c0589c:	3c030017 	lui	v1,0x17
65c058a0:	34630003 	ori	v1,v1,0x3
65c058a4:	0000000c 	syscall	# syscall 0x00170003 fusion_display

65c058a8 <fusion_get_config>:
65c058a8:	3c030017 	lui	v1,0x17
65c058ac:	34630005 	ori	v1,v1,0x5
65c058b0:	0000000c 	syscall	# syscall 0x00170005 fusion_get_config

65c058b4 <fusion_set_effect>:
65c058b4:	3c030017 	lui	v1,0x17
65c058b8:	0000000c 	syscall	# syscall 0x00170000 fusion_set_effect

65c058bc <__do_global_dtors_aux>:
65c058bc:	27bdffe0 	addiu	sp,sp,-32
65c058c0:	afbf001c 	sw	ra,28(sp)
65c058c4:	afbe0018 	sw	s8,24(sp)
65c058c8:	03a0f021 	move	s8,sp
65c058cc:	3c0265c1 	lui	v0,0x65c1
65c058d0:	2442800c 	addiu	v0,v0,-32756
65c058d4:	afc20010 	sw	v0,16(s8)
65c058d8:	8fc20010 	lw	v0,16(s8)
65c058dc:	8c420000 	lw	v0,0(v0)
65c058e0:	1040000a 	beqz	v0,65c0590c <__do_global_dtors_aux+0x50>
65c058e4:	00000000 	nop
65c058e8:	8fc20010 	lw	v0,16(s8)
65c058ec:	8c420000 	lw	v0,0(v0)
65c058f0:	0040f809 	jalr	v0
65c058f4:	00000000 	nop
65c058f8:	8fc20010 	lw	v0,16(s8)
65c058fc:	24420004 	addiu	v0,v0,4
65c05900:	afc20010 	sw	v0,16(s8)
65c05904:	1000fff4 	b	65c058d8 <__do_global_dtors_aux+0x1c>
65c05908:	00000000 	nop
65c0590c:	03c0e821 	move	sp,s8
65c05910:	8fbf001c 	lw	ra,28(sp)
65c05914:	8fbe0018 	lw	s8,24(sp)
65c05918:	27bd0020 	addiu	sp,sp,32
65c0591c:	03e00008 	jr	ra
65c05920:	00000000 	nop

65c05924 <exec_release>:
65c05924:	03e00008 	jr	ra
65c05928:	00001021 	move	v0,zero

65c0592c <process_start>:
65c0592c:	27bdffe0 	addiu	sp,sp,-32
65c05930:	afbf001c 	sw	ra,28(sp)
65c05934:	afb10014 	sw	s1,20(sp)
65c05938:	afb20018 	sw	s2,24(sp)
65c0593c:	0d70172c 	jal	65c05cb0 <getpid>
65c05940:	afb00010 	sw	s0,16(sp)
65c05944:	0d701732 	jal	65c05cc8 <__kernel_get_process_struct>
65c05948:	00402021 	move	a0,v0
65c0594c:	1040002b 	beqz	v0,65c059fc <process_start+0xd0>
65c05950:	00008821 	move	s1,zero
65c05954:	8c520060 	lw	s2,96(v0)
65c05958:	12400009 	beqz	s2,65c05980 <process_start+0x54>
65c0595c:	3c0365c0 	lui	v1,0x65c0
65c05960:	8e420000 	lw	v0,0(s2)
65c05964:	10400005 	beqz	v0,65c0597c <process_start+0x50>
65c05968:	02401821 	move	v1,s2
65c0596c:	24630004 	addiu	v1,v1,4
65c05970:	8c660000 	lw	a2,0(v1)
65c05974:	14c0fffd 	bnez	a2,65c0596c <process_start+0x40>
65c05978:	26310001 	addiu	s1,s1,1
65c0597c:	3c0365c0 	lui	v1,0x65c0
65c05980:	24707dfc 	addiu	s0,v1,32252
65c05984:	02002021 	move	a0,s0
65c05988:	0d701b0f 	jal	65c06c3c <dlopen>
65c0598c:	24050002 	li	a1,2
65c05990:	5040000c 	beqzl	v0,65c059c4 <process_start+0x98>
65c05994:	02002021 	move	a0,s0
65c05998:	02202021 	move	a0,s1
65c0599c:	0d700044 	jal	65c00110 <main>
65c059a0:	02402821 	move	a1,s2
65c059a4:	0d701753 	jal	65c05d4c <exit>
65c059a8:	00002021 	move	a0,zero
65c059ac:	8fbf001c 	lw	ra,28(sp)
65c059b0:	8fb20018 	lw	s2,24(sp)
65c059b4:	8fb10014 	lw	s1,20(sp)
65c059b8:	8fb00010 	lw	s0,16(sp)
65c059bc:	03e00008 	jr	ra
65c059c0:	27bd0020 	addiu	sp,sp,32
65c059c4:	0d701b0f 	jal	65c06c3c <dlopen>
65c059c8:	24050002 	li	a1,2
65c059cc:	5440fff3 	bnezl	v0,65c0599c <process_start+0x70>
65c059d0:	02202021 	move	a0,s1
65c059d4:	0d701b18 	jal	65c06c60 <os_cpu_save_sr>
65c059d8:	00000000 	nop
65c059dc:	3c0765c0 	lui	a3,0x65c0
65c059e0:	00408021 	move	s0,v0
65c059e4:	0d701b06 	jal	65c06c18 <printf>
65c059e8:	24e47e08 	addiu	a0,a3,32264
65c059ec:	0d701b15 	jal	65c06c54 <os_cpu_store_sr>
65c059f0:	02002021 	move	a0,s0
65c059f4:	1000ffe9 	b	65c0599c <process_start+0x70>
65c059f8:	02202021 	move	a0,s1
65c059fc:	0d701b18 	jal	65c06c60 <os_cpu_save_sr>
65c05a00:	00000000 	nop
65c05a04:	0d70172c 	jal	65c05cb0 <getpid>
65c05a08:	00408021 	move	s0,v0
65c05a0c:	3c0465c0 	lui	a0,0x65c0
65c05a10:	3c0565c0 	lui	a1,0x65c0
65c05a14:	24847e20 	addiu	a0,a0,32288
65c05a18:	24a56ee0 	addiu	a1,a1,28384
65c05a1c:	00403821 	move	a3,v0
65c05a20:	0d701b06 	jal	65c06c18 <printf>
65c05a24:	2406004d 	li	a2,77
65c05a28:	0d701b15 	jal	65c06c54 <os_cpu_store_sr>
65c05a2c:	02002021 	move	a0,s0
65c05a30:	1000ffde 	b	65c059ac <process_start+0x80>
65c05a34:	00001021 	move	v0,zero

65c05a38 <__start>:
65c05a38:	27bdffb0 	addiu	sp,sp,-80
65c05a3c:	afbf004c 	sw	ra,76(sp)
65c05a40:	afb20048 	sw	s2,72(sp)
65c05a44:	afb10044 	sw	s1,68(sp)
65c05a48:	afb00040 	sw	s0,64(sp)
65c05a4c:	00808821 	move	s1,a0
65c05a50:	00c09021 	move	s2,a2
65c05a54:	00a08021 	move	s0,a1
65c05a58:	0d700000 	jal	65c00000 <_init>
65c05a5c:	afa00038 	sw	zero,56(sp)
65c05a60:	0d701b00 	jal	65c06c00 <os_sched_lock>
65c05a64:	00000000 	nop
65c05a68:	0d701744 	jal	65c05d10 <__kernel_get_pid>
65c05a6c:	27a40038 	addiu	a0,sp,56
65c05a70:	14400055 	bnez	v0,65c05bc8 <__start+0x190>
65c05a74:	00000000 	nop
65c05a78:	0d701738 	jal	65c05ce0 <__current_pid>
65c05a7c:	00000000 	nop
65c05a80:	8fa40038 	lw	a0,56(sp)
65c05a84:	0d70173b 	jal	65c05cec <__kernel_insert_sub_to_parent>
65c05a88:	00402821 	move	a1,v0
65c05a8c:	0d701738 	jal	65c05ce0 <__current_pid>
65c05a90:	00000000 	nop
65c05a94:	8fa40038 	lw	a0,56(sp)
65c05a98:	02202821 	move	a1,s1
65c05a9c:	02003021 	move	a2,s0
65c05aa0:	0d70172f 	jal	65c05cbc <__kernel_set_envp>
65c05aa4:	02403821 	move	a3,s2
65c05aa8:	14400026 	bnez	v0,65c05b44 <__start+0x10c>
65c05aac:	00408821 	move	s1,v0
65c05ab0:	0d701732 	jal	65c05cc8 <__kernel_get_process_struct>
65c05ab4:	8fa40038 	lw	a0,56(sp)
65c05ab8:	10400052 	beqz	v0,65c05c04 <__start+0x1cc>
65c05abc:	27a40010 	addiu	a0,sp,16
65c05ac0:	3c0865c0 	lui	t0,0x65c0
65c05ac4:	25075924 	addiu	a3,t0,22820
65c05ac8:	0d701747 	jal	65c05d1c <pthread_attr_init>
65c05acc:	ac470008 	sw	a3,8(v0)
65c05ad0:	27a40010 	addiu	a0,sp,16
65c05ad4:	0d70174d 	jal	65c05d34 <pthread_attr_setinheritsched>
65c05ad8:	24050002 	li	a1,2
65c05adc:	00002821 	move	a1,zero
65c05ae0:	0d701750 	jal	65c05d40 <pthread_attr_setdetachstate>
65c05ae4:	27a40010 	addiu	a0,sp,16
65c05ae8:	0d701756 	jal	65c05d58 <_kernel_change_thread_pid>
65c05aec:	8fa40038 	lw	a0,56(sp)
65c05af0:	3c0665c0 	lui	a2,0x65c0
65c05af4:	00409021 	move	s2,v0
65c05af8:	24c6592c 	addiu	a2,a2,22828
65c05afc:	00003821 	move	a3,zero
65c05b00:	27a50010 	addiu	a1,sp,16
65c05b04:	0d701741 	jal	65c05d04 <pthread_create>
65c05b08:	27a4003c 	addiu	a0,sp,60
65c05b0c:	02402021 	move	a0,s2
65c05b10:	0d701756 	jal	65c05d58 <_kernel_change_thread_pid>
65c05b14:	00408821 	move	s1,v0
65c05b18:	0d70174a 	jal	65c05d28 <pthread_attr_destroy>
65c05b1c:	27a40010 	addiu	a0,sp,16
65c05b20:	12200020 	beqz	s1,65c05ba4 <__start+0x16c>
65c05b24:	00000000 	nop
65c05b28:	0d701738 	jal	65c05ce0 <__current_pid>
65c05b2c:	00000000 	nop
65c05b30:	8fa40038 	lw	a0,56(sp)
65c05b34:	0d70173e 	jal	65c05cf8 <__kernel_remove_sub_from_parent>
65c05b38:	00402821 	move	a1,v0
65c05b3c:	0d701729 	jal	65c05ca4 <__kernel_release_pid>
65c05b40:	8fa40038 	lw	a0,56(sp)
65c05b44:	0d701735 	jal	65c05cd4 <__errno>
65c05b48:	00000000 	nop
65c05b4c:	0d701b18 	jal	65c06c60 <os_cpu_save_sr>
65c05b50:	ac510000 	sw	s1,0(v0)
65c05b54:	0d701735 	jal	65c05cd4 <__errno>
65c05b58:	00408021 	move	s0,v0
65c05b5c:	8c470000 	lw	a3,0(v0)
65c05b60:	3c0a65c0 	lui	t2,0x65c0
65c05b64:	3c0965c0 	lui	t1,0x65c0
65c05b68:	25247e4c 	addiu	a0,t1,32332
65c05b6c:	25456ef0 	addiu	a1,t2,28400
65c05b70:	0d701b06 	jal	65c06c18 <printf>
65c05b74:	240600ba 	li	a2,186
65c05b78:	0d701b15 	jal	65c06c54 <os_cpu_store_sr>
65c05b7c:	02002021 	move	a0,s0
65c05b80:	0d701b03 	jal	65c06c0c <os_sched_unlock>
65c05b84:	00000000 	nop
65c05b88:	8fbf004c 	lw	ra,76(sp)
65c05b8c:	8fb20048 	lw	s2,72(sp)
65c05b90:	8fb10044 	lw	s1,68(sp)
65c05b94:	8fb00040 	lw	s0,64(sp)
65c05b98:	2402ffff 	li	v0,-1
65c05b9c:	03e00008 	jr	ra
65c05ba0:	27bd0050 	addiu	sp,sp,80
65c05ba4:	0d701b03 	jal	65c06c0c <os_sched_unlock>
65c05ba8:	00000000 	nop
65c05bac:	8fbf004c 	lw	ra,76(sp)
65c05bb0:	8fb20048 	lw	s2,72(sp)
65c05bb4:	8fb10044 	lw	s1,68(sp)
65c05bb8:	8fb00040 	lw	s0,64(sp)
65c05bbc:	00001021 	move	v0,zero
65c05bc0:	03e00008 	jr	ra
65c05bc4:	27bd0050 	addiu	sp,sp,80
65c05bc8:	0d701b18 	jal	65c06c60 <os_cpu_save_sr>
65c05bcc:	00000000 	nop
65c05bd0:	3c0565c0 	lui	a1,0x65c0
65c05bd4:	3c0465c0 	lui	a0,0x65c0
65c05bd8:	00408021 	move	s0,v0
65c05bdc:	24a56ef0 	addiu	a1,a1,28400
65c05be0:	2406007c 	li	a2,124
65c05be4:	0d701b06 	jal	65c06c18 <printf>
65c05be8:	24847e70 	addiu	a0,a0,32368
65c05bec:	0d701b15 	jal	65c06c54 <os_cpu_store_sr>
65c05bf0:	02002021 	move	a0,s0
65c05bf4:	0d701b03 	jal	65c06c0c <os_sched_unlock>
65c05bf8:	00000000 	nop
65c05bfc:	1000ffe3 	b	65c05b8c <__start+0x154>
65c05c00:	8fbf004c 	lw	ra,76(sp)
65c05c04:	0d701b18 	jal	65c06c60 <os_cpu_save_sr>
65c05c08:	00000000 	nop
65c05c0c:	00408021 	move	s0,v0
65c05c10:	3c0365c0 	lui	v1,0x65c0
65c05c14:	8fa70038 	lw	a3,56(sp)
65c05c18:	3c0265c0 	lui	v0,0x65c0
65c05c1c:	24647e20 	addiu	a0,v1,32288
65c05c20:	24456ef0 	addiu	a1,v0,28400
65c05c24:	0d701b06 	jal	65c06c18 <printf>
65c05c28:	24060095 	li	a2,149
65c05c2c:	0d701b15 	jal	65c06c54 <os_cpu_store_sr>
65c05c30:	02002021 	move	a0,s0
65c05c34:	1000ffd5 	b	65c05b8c <__start+0x154>
65c05c38:	8fbf004c 	lw	ra,76(sp)

65c05c3c <__do_global_ctors_aux>:
65c05c3c:	27bdffe0 	addiu	sp,sp,-32
65c05c40:	afbf001c 	sw	ra,28(sp)
65c05c44:	afbe0018 	sw	s8,24(sp)
65c05c48:	03a0f021 	move	s8,sp
65c05c4c:	3c0265c1 	lui	v0,0x65c1
65c05c50:	24428004 	addiu	v0,v0,-32764
65c05c54:	afc20010 	sw	v0,16(s8)
65c05c58:	8fc20010 	lw	v0,16(s8)
65c05c5c:	8c420000 	lw	v0,0(v0)
65c05c60:	1040000a 	beqz	v0,65c05c8c <__do_global_ctors_aux+0x50>
65c05c64:	00000000 	nop
65c05c68:	8fc20010 	lw	v0,16(s8)
65c05c6c:	8c420000 	lw	v0,0(v0)
65c05c70:	0040f809 	jalr	v0
65c05c74:	00000000 	nop
65c05c78:	8fc20010 	lw	v0,16(s8)
65c05c7c:	24420004 	addiu	v0,v0,4
65c05c80:	afc20010 	sw	v0,16(s8)
65c05c84:	1000fff4 	b	65c05c58 <__do_global_ctors_aux+0x1c>
65c05c88:	00000000 	nop
65c05c8c:	03c0e821 	move	sp,s8
65c05c90:	8fbf001c 	lw	ra,28(sp)
65c05c94:	8fbe0018 	lw	s8,24(sp)
65c05c98:	27bd0020 	addiu	sp,sp,32
65c05c9c:	03e00008 	jr	ra
65c05ca0:	00000000 	nop

65c05ca4 <__kernel_release_pid>:
65c05ca4:	3c030007 	lui	v1,0x7
65c05ca8:	34630005 	ori	v1,v1,0x5
65c05cac:	0000000c 	syscall	# syscall 0x00070005 __kernel_release_pid

65c05cb0 <getpid>:
65c05cb0:	3c030007 	lui	v1,0x7
65c05cb4:	34630016 	ori	v1,v1,0x16
65c05cb8:	0000000c 	syscall	# syscall 0x00070016 getpid

65c05cbc <__kernel_set_envp>:
65c05cbc:	3c030007 	lui	v1,0x7
65c05cc0:	3463001d 	ori	v1,v1,0x1d
65c05cc4:	0000000c 	syscall	# syscall 0x0007001d __kernel_set_envp

65c05cc8 <__kernel_get_process_struct>:
65c05cc8:	3c030007 	lui	v1,0x7
65c05ccc:	34630006 	ori	v1,v1,0x6
65c05cd0:	0000000c 	syscall	# syscall 0x00070006 __kernel_get_process_struct

65c05cd4 <__errno>:
65c05cd4:	3c030007 	lui	v1,0x7
65c05cd8:	34630024 	ori	v1,v1,0x24
65c05cdc:	0000000c 	syscall	# syscall 0x00070024 __errno

65c05ce0 <__current_pid>:
65c05ce0:	3c030007 	lui	v1,0x7
65c05ce4:	34630025 	ori	v1,v1,0x25
65c05ce8:	0000000c 	syscall	# syscall 0x00070025 __current_pid

65c05cec <__kernel_insert_sub_to_parent>:
65c05cec:	3c030007 	lui	v1,0x7
65c05cf0:	34630027 	ori	v1,v1,0x27
65c05cf4:	0000000c 	syscall	# syscall 0x00070027 __kernel_insert_sub_to_parent

65c05cf8 <__kernel_remove_sub_from_parent>:
65c05cf8:	3c030007 	lui	v1,0x7
65c05cfc:	34630028 	ori	v1,v1,0x28
65c05d00:	0000000c 	syscall	# syscall 0x00070028 __kernel_remove_sub_from_parent

65c05d04 <pthread_create>:
65c05d04:	3c030007 	lui	v1,0x7
65c05d08:	34630060 	ori	v1,v1,0x60
65c05d0c:	0000000c 	syscall	# syscall 0x00070060 pthread_create

65c05d10 <__kernel_get_pid>:
65c05d10:	3c030007 	lui	v1,0x7
65c05d14:	34630004 	ori	v1,v1,0x4
65c05d18:	0000000c 	syscall	# syscall 0x00070004 __kernel_get_pid

65c05d1c <pthread_attr_init>:
65c05d1c:	3c030007 	lui	v1,0x7
65c05d20:	34630070 	ori	v1,v1,0x70
65c05d24:	0000000c 	syscall	# syscall 0x00070070 pthread_attr_init

65c05d28 <pthread_attr_destroy>:
65c05d28:	3c030007 	lui	v1,0x7
65c05d2c:	34630071 	ori	v1,v1,0x71
65c05d30:	0000000c 	syscall	# syscall 0x00070071 pthread_attr_destroy

65c05d34 <pthread_attr_setinheritsched>:
65c05d34:	3c030007 	lui	v1,0x7
65c05d38:	34630072 	ori	v1,v1,0x72
65c05d3c:	0000000c 	syscall	# syscall 0x00070072 pthread_attr_setinheritsched

65c05d40 <pthread_attr_setdetachstate>:
65c05d40:	3c030007 	lui	v1,0x7
65c05d44:	34630074 	ori	v1,v1,0x74
65c05d48:	0000000c 	syscall	# syscall 0x00070074 pthread_attr_setdetachstate

65c05d4c <exit>:
65c05d4c:	3c030007 	lui	v1,0x7
65c05d50:	34630082 	ori	v1,v1,0x82
65c05d54:	0000000c 	syscall	# syscall 0x00070082 exit

65c05d58 <_kernel_change_thread_pid>:
65c05d58:	3c030007 	lui	v1,0x7
65c05d5c:	3463000e 	ori	v1,v1,0xe
65c05d60:	0000000c 	syscall	# syscall 0x0007000e _kernel_change_thread_pid

65c05d64 <close>:
65c05d64:	3c030006 	lui	v1,0x6
65c05d68:	34630001 	ori	v1,v1,0x1
65c05d6c:	0000000c 	syscall	# syscall 0x00060001 close

65c05d70 <ioctl>:
65c05d70:	3c030006 	lui	v1,0x6
65c05d74:	3463003f 	ori	v1,v1,0x3f
65c05d78:	0000000c 	syscall	# syscall 0x0006003f ioctl

65c05d7c <open>:
65c05d7c:	3c030006 	lui	v1,0x6
65c05d80:	0000000c 	syscall	# syscall 0x00060000 open

65c05d84 <sprintf>:
65c05d84:	27bdffe8 	addiu	sp,sp,-24
65c05d88:	afa60020 	sw	a2,32(sp)
65c05d8c:	27a60020 	addiu	a2,sp,32
65c05d90:	afbf0010 	sw	ra,16(sp)
65c05d94:	afa70024 	sw	a3,36(sp)
65c05d98:	0d70181b 	jal	65c0606c <vsprintf>
65c05d9c:	afa5001c 	sw	a1,28(sp)
65c05da0:	8fbf0010 	lw	ra,16(sp)
65c05da4:	03e00008 	jr	ra
65c05da8:	27bd0018 	addiu	sp,sp,24

65c05dac <skip_atoi>:
65c05dac:	8c870000 	lw	a3,0(a0)
65c05db0:	00804821 	move	t1,a0
65c05db4:	90e50000 	lbu	a1,0(a3)
65c05db8:	00004021 	move	t0,zero
65c05dbc:	24a4ffd0 	addiu	a0,a1,-48
65c05dc0:	308300ff 	andi	v1,a0,0xff
65c05dc4:	2c62000a 	sltiu	v0,v1,10
65c05dc8:	1040000f 	beqz	v0,65c05e08 <skip_atoi+0x5c>
65c05dcc:	00e03021 	move	a2,a3
65c05dd0:	24c60001 	addiu	a2,a2,1
65c05dd4:	ad260000 	sw	a2,0(t1)
65c05dd8:	24e70001 	addiu	a3,a3,1
65c05ddc:	7c056c20 	seb	t5,a1
65c05de0:	90e50000 	lbu	a1,0(a3)
65c05de4:	0008c080 	sll	t8,t0,0x2
65c05de8:	03087821 	addu	t7,t8,t0
65c05dec:	24aeffd0 	addiu	t6,a1,-48
65c05df0:	31c800ff 	andi	t0,t6,0xff
65c05df4:	000f6040 	sll	t4,t7,0x1
65c05df8:	018d5821 	addu	t3,t4,t5
65c05dfc:	2d0a000a 	sltiu	t2,t0,10
65c05e00:	1540fff3 	bnez	t2,65c05dd0 <skip_atoi+0x24>
65c05e04:	2568ffd0 	addiu	t0,t3,-48
65c05e08:	03e00008 	jr	ra
65c05e0c:	01001021 	move	v0,t0

65c05e10 <number_signed>:
65c05e10:	27bdffb8 	addiu	sp,sp,-72
65c05e14:	8fab005c 	lw	t3,92(sp)
65c05e18:	3c0265c0 	lui	v0,0x65c0
65c05e1c:	31630040 	andi	v1,t3,0x40
65c05e20:	00804021 	move	t0,a0
65c05e24:	244d7e9c 	addiu	t5,v0,32412
65c05e28:	10600003 	beqz	v1,65c05e38 <number_signed+0x28>
65c05e2c:	8fb80058 	lw	t8,88(sp)
65c05e30:	3c0465c0 	lui	a0,0x65c0
65c05e34:	248d7ec4 	addiu	t5,a0,32452
65c05e38:	31690010 	andi	t1,t3,0x10
65c05e3c:	11200003 	beqz	t1,65c05e4c <number_signed+0x3c>
65c05e40:	24cefffe 	addiu	t6,a2,-2
65c05e44:	240afffe 	li	t2,-2
65c05e48:	016a5824 	and	t3,t3,t2
65c05e4c:	2dcc0023 	sltiu	t4,t6,35
65c05e50:	11800050 	beqz	t4,65c05f94 <number_signed+0x184>
65c05e54:	00001821 	move	v1,zero
65c05e58:	240f0020 	li	t7,32
65c05e5c:	31630001 	andi	v1,t3,0x1
65c05e60:	240c0030 	li	t4,48
65c05e64:	31790002 	andi	t9,t3,0x2
65c05e68:	01e3600a 	movz	t4,t7,v1
65c05e6c:	17200064 	bnez	t9,65c06000 <number_signed+0x1f0>
65c05e70:	00007821 	move	t7,zero
65c05e74:	316e0020 	andi	t6,t3,0x20
65c05e78:	11c00007 	beqz	t6,65c05e98 <number_signed+0x88>
65c05e7c:	00005021 	move	t2,zero
65c05e80:	24090010 	li	t1,16
65c05e84:	10c9006e 	beq	a2,t1,65c06040 <number_signed+0x230>
65c05e88:	38d90008 	xori	t9,a2,0x8
65c05e8c:	2f2a0001 	sltiu	t2,t9,1
65c05e90:	00ea3823 	subu	a3,a3,t2
65c05e94:	00005021 	move	t2,zero
65c05e98:	14a00041 	bnez	a1,65c05fa0 <number_signed+0x190>
65c05e9c:	03a04821 	move	t1,sp
65c05ea0:	24050030 	li	a1,48
65c05ea4:	240a0001 	li	t2,1
65c05ea8:	a3a50000 	sb	a1,0(sp)
65c05eac:	030a482a 	slt	t1,t8,t2
65c05eb0:	01402021 	move	a0,t2
65c05eb4:	0309200a 	movz	a0,t8,t1
65c05eb8:	31780011 	andi	t8,t3,0x11
65c05ebc:	17000008 	bnez	t8,65c05ee0 <number_signed+0xd0>
65c05ec0:	00e43823 	subu	a3,a3,a0
65c05ec4:	18e00006 	blez	a3,65c05ee0 <number_signed+0xd0>
65c05ec8:	00000000 	nop
65c05ecc:	24020020 	li	v0,32
65c05ed0:	24e7ffff 	addiu	a3,a3,-1
65c05ed4:	a1020000 	sb	v0,0(t0)
65c05ed8:	1ce0fffd 	bgtz	a3,65c05ed0 <number_signed+0xc0>
65c05edc:	25080001 	addiu	t0,t0,1
65c05ee0:	11e00003 	beqz	t7,65c05ef0 <number_signed+0xe0>
65c05ee4:	00000000 	nop
65c05ee8:	a10f0000 	sb	t7,0(t0)
65c05eec:	25080001 	addiu	t0,t0,1
65c05ef0:	51c00007 	beqzl	t6,65c05f10 <number_signed+0x100>
65c05ef4:	316d0010 	andi	t5,t3,0x10
65c05ef8:	240e0008 	li	t6,8
65c05efc:	10ce004c 	beq	a2,t6,65c06030 <number_signed+0x220>
65c05f00:	240f0010 	li	t7,16
65c05f04:	10cf0054 	beq	a2,t7,65c06058 <number_signed+0x248>
65c05f08:	24030030 	li	v1,48
65c05f0c:	316d0010 	andi	t5,t3,0x10
65c05f10:	15a00008 	bnez	t5,65c05f34 <number_signed+0x124>
65c05f14:	0144582a 	slt	t3,t2,a0
65c05f18:	10000003 	b	65c05f28 <number_signed+0x118>
65c05f1c:	00000000 	nop
65c05f20:	24e7ffff 	addiu	a3,a3,-1
65c05f24:	25080001 	addiu	t0,t0,1
65c05f28:	5ce0fffd 	bgtzl	a3,65c05f20 <number_signed+0x110>
65c05f2c:	a10c0000 	sb	t4,0(t0)
65c05f30:	0144582a 	slt	t3,t2,a0
65c05f34:	11600007 	beqz	t3,65c05f54 <number_signed+0x144>
65c05f38:	00000000 	nop
65c05f3c:	24030030 	li	v1,48
65c05f40:	2484ffff 	addiu	a0,a0,-1
65c05f44:	0144602a 	slt	t4,t2,a0
65c05f48:	a1030000 	sb	v1,0(t0)
65c05f4c:	1580fffc 	bnez	t4,65c05f40 <number_signed+0x130>
65c05f50:	25080001 	addiu	t0,t0,1
65c05f54:	19400008 	blez	t2,65c05f78 <number_signed+0x168>
65c05f58:	00000000 	nop
65c05f5c:	015d1821 	addu	v1,t2,sp
65c05f60:	2463ffff 	addiu	v1,v1,-1
65c05f64:	90640000 	lbu	a0,0(v1)
65c05f68:	254affff 	addiu	t2,t2,-1
65c05f6c:	a1040000 	sb	a0,0(t0)
65c05f70:	1d40fffb 	bgtz	t2,65c05f60 <number_signed+0x150>
65c05f74:	25080001 	addiu	t0,t0,1
65c05f78:	18e00005 	blez	a3,65c05f90 <number_signed+0x180>
65c05f7c:	24020020 	li	v0,32
65c05f80:	24e7ffff 	addiu	a3,a3,-1
65c05f84:	a1020000 	sb	v0,0(t0)
65c05f88:	1ce0fffd 	bgtz	a3,65c05f80 <number_signed+0x170>
65c05f8c:	25080001 	addiu	t0,t0,1
65c05f90:	01001821 	move	v1,t0
65c05f94:	00601021 	move	v0,v1
65c05f98:	03e00008 	jr	ra
65c05f9c:	27bd0048 	addiu	sp,sp,72
65c05fa0:	00a6001a 	div	zero,a1,a2
65c05fa4:	00c001f4 	teq	a2,zero,0x7
65c05fa8:	254a0001 	addiu	t2,t2,1
65c05fac:	0000c810 	mfhi	t9
65c05fb0:	00002012 	mflo	a0
65c05fb4:	032d1021 	addu	v0,t9,t5
65c05fb8:	90430000 	lbu	v1,0(v0)
65c05fbc:	00002812 	mflo	a1
65c05fc0:	a1230000 	sb	v1,0(t1)
65c05fc4:	1080ffb9 	beqz	a0,65c05eac <number_signed+0x9c>
65c05fc8:	25290001 	addiu	t1,t1,1
65c05fcc:	00a6001a 	div	zero,a1,a2
65c05fd0:	00c001f4 	teq	a2,zero,0x7
65c05fd4:	254a0001 	addiu	t2,t2,1
65c05fd8:	0000c810 	mfhi	t9
65c05fdc:	00002012 	mflo	a0
65c05fe0:	032d1021 	addu	v0,t9,t5
65c05fe4:	90430000 	lbu	v1,0(v0)
65c05fe8:	00002812 	mflo	a1
65c05fec:	a1230000 	sb	v1,0(t1)
65c05ff0:	1480ffeb 	bnez	a0,65c05fa0 <number_signed+0x190>
65c05ff4:	25290001 	addiu	t1,t1,1
65c05ff8:	1000ffad 	b	65c05eb0 <number_signed+0xa0>
65c05ffc:	030a482a 	slt	t1,t8,t2
65c06000:	04a00011 	bltz	a1,65c06048 <number_signed+0x238>
65c06004:	31620004 	andi	v0,t3,0x4
65c06008:	54400007 	bnezl	v0,65c06028 <number_signed+0x218>
65c0600c:	24e7ffff 	addiu	a3,a3,-1
65c06010:	31640008 	andi	a0,t3,0x8
65c06014:	1080ff98 	beqz	a0,65c05e78 <number_signed+0x68>
65c06018:	316e0020 	andi	t6,t3,0x20
65c0601c:	24e7ffff 	addiu	a3,a3,-1
65c06020:	1000ff95 	b	65c05e78 <number_signed+0x68>
65c06024:	240f0020 	li	t7,32
65c06028:	1000ff92 	b	65c05e74 <number_signed+0x64>
65c0602c:	240f002b 	li	t7,43
65c06030:	24060030 	li	a2,48
65c06034:	a1060000 	sb	a2,0(t0)
65c06038:	1000ffb4 	b	65c05f0c <number_signed+0xfc>
65c0603c:	25080001 	addiu	t0,t0,1
65c06040:	1000ff94 	b	65c05e94 <number_signed+0x84>
65c06044:	24e7fffe 	addiu	a3,a3,-2
65c06048:	00052823 	negu	a1,a1
65c0604c:	24e7ffff 	addiu	a3,a3,-1
65c06050:	1000ff88 	b	65c05e74 <number_signed+0x64>
65c06054:	240f002d 	li	t7,45
65c06058:	a1030000 	sb	v1,0(t0)
65c0605c:	91a50021 	lbu	a1,33(t5)
65c06060:	a1050001 	sb	a1,1(t0)
65c06064:	1000ffa9 	b	65c05f0c <number_signed+0xfc>
65c06068:	25080002 	addiu	t0,t0,2

65c0606c <vsprintf>:
65c0606c:	27bdff80 	addiu	sp,sp,-128
65c06070:	2ca20001 	sltiu	v0,a1,1
65c06074:	afb40070 	sw	s4,112(sp)
65c06078:	0080a021 	move	s4,a0
65c0607c:	2c840001 	sltiu	a0,a0,1
65c06080:	00821825 	or	v1,a0,v0
65c06084:	afb50074 	sw	s5,116(sp)
65c06088:	afb3006c 	sw	s3,108(sp)
65c0608c:	afbf0078 	sw	ra,120(sp)
65c06090:	afb20068 	sw	s2,104(sp)
65c06094:	afb10064 	sw	s1,100(sp)
65c06098:	afb00060 	sw	s0,96(sp)
65c0609c:	00a04021 	move	t0,a1
65c060a0:	afa50084 	sw	a1,132(sp)
65c060a4:	00c09821 	move	s3,a2
65c060a8:	0000a821 	move	s5,zero
65c060ac:	14600013 	bnez	v1,65c060fc <vsprintf+0x90>
65c060b0:	00001021 	move	v0,zero
65c060b4:	91040000 	lbu	a0,0(t0)
65c060b8:	7c041c20 	seb	v1,a0
65c060bc:	1060000d 	beqz	v1,65c060f4 <vsprintf+0x88>
65c060c0:	02808021 	move	s0,s4
65c060c4:	24050025 	li	a1,37
65c060c8:	10650016 	beq	v1,a1,65c06124 <vsprintf+0xb8>
65c060cc:	00008821 	move	s1,zero
65c060d0:	a2040000 	sb	a0,0(s0)
65c060d4:	8fa80084 	lw	t0,132(sp)
65c060d8:	26100001 	addiu	s0,s0,1
65c060dc:	25080001 	addiu	t0,t0,1
65c060e0:	afa80084 	sw	t0,132(sp)
65c060e4:	91040000 	lbu	a0,0(t0)
65c060e8:	7c041c20 	seb	v1,a0
65c060ec:	1460fff6 	bnez	v1,65c060c8 <vsprintf+0x5c>
65c060f0:	24050025 	li	a1,37
65c060f4:	02141023 	subu	v0,s0,s4
65c060f8:	a2000000 	sb	zero,0(s0)
65c060fc:	8fbf0078 	lw	ra,120(sp)
65c06100:	8fb50074 	lw	s5,116(sp)
65c06104:	8fb40070 	lw	s4,112(sp)
65c06108:	8fb3006c 	lw	s3,108(sp)
65c0610c:	8fb20068 	lw	s2,104(sp)
65c06110:	8fb10064 	lw	s1,100(sp)
65c06114:	8fb00060 	lw	s0,96(sp)
65c06118:	03e00008 	jr	ra
65c0611c:	27bd0080 	addiu	sp,sp,128
65c06120:	36310001 	ori	s1,s1,0x1
65c06124:	25080001 	addiu	t0,t0,1
65c06128:	afa80084 	sw	t0,132(sp)
65c0612c:	91070000 	lbu	a3,0(t0)
65c06130:	7c072420 	seb	a0,a3
65c06134:	388d002d 	xori	t5,a0,0x2d
65c06138:	388c002b 	xori	t4,a0,0x2b
65c0613c:	2daa0001 	sltiu	t2,t5,1
65c06140:	2d8b0001 	sltiu	t3,t4,1
65c06144:	014b4825 	or	t1,t2,t3
65c06148:	15200008 	bnez	t1,65c0616c <vsprintf+0x100>
65c0614c:	01003021 	move	a2,t0
65c06150:	240e0023 	li	t6,35
65c06154:	108e0005 	beq	a0,t6,65c0616c <vsprintf+0x100>
65c06158:	240f0030 	li	t7,48
65c0615c:	108f0003 	beq	a0,t7,65c0616c <vsprintf+0x100>
65c06160:	24120020 	li	s2,32
65c06164:	14920015 	bne	a0,s2,65c061bc <vsprintf+0x150>
65c06168:	24eaffd0 	addiu	t2,a3,-48
65c0616c:	80c70000 	lb	a3,0(a2)
65c06170:	24e2ffe0 	addiu	v0,a3,-32
65c06174:	2c460011 	sltiu	a2,v0,17
65c06178:	50c0ffeb 	beqzl	a2,65c06128 <vsprintf+0xbc>
65c0617c:	25080001 	addiu	t0,t0,1
65c06180:	3c0465c0 	lui	a0,0x65c0
65c06184:	0002f880 	sll	ra,v0,0x2
65c06188:	24836ef8 	addiu	v1,a0,28408
65c0618c:	03e3c821 	addu	t9,ra,v1
65c06190:	8f380000 	lw	t8,0(t9)
65c06194:	03000008 	jr	t8
65c06198:	00000000 	nop
65c0619c:	1000ffe1 	b	65c06124 <vsprintf+0xb8>
65c061a0:	36310010 	ori	s1,s1,0x10
65c061a4:	1000ffdf 	b	65c06124 <vsprintf+0xb8>
65c061a8:	36310004 	ori	s1,s1,0x4
65c061ac:	1000ffdd 	b	65c06124 <vsprintf+0xb8>
65c061b0:	36310020 	ori	s1,s1,0x20
65c061b4:	1000ffdb 	b	65c06124 <vsprintf+0xb8>
65c061b8:	36310008 	ori	s1,s1,0x8
65c061bc:	314900ff 	andi	t1,t2,0xff
65c061c0:	2d22000a 	sltiu	v0,t1,10
65c061c4:	14400030 	bnez	v0,65c06288 <vsprintf+0x21c>
65c061c8:	2412ffff 	li	s2,-1
65c061cc:	240b002a 	li	t3,42
65c061d0:	508b004b 	beql	a0,t3,65c06300 <vsprintf+0x294>
65c061d4:	26730004 	addiu	s3,s3,4
65c061d8:	91050000 	lbu	a1,0(t0)
65c061dc:	240d002e 	li	t5,46
65c061e0:	7c057420 	seb	t6,a1
65c061e4:	11cd0031 	beq	t6,t5,65c062ac <vsprintf+0x240>
65c061e8:	240cffff 	li	t4,-1
65c061ec:	7c052420 	seb	a0,a1
65c061f0:	38830068 	xori	v1,a0,0x68
65c061f4:	3889006c 	xori	t1,a0,0x6c
65c061f8:	2c7f0001 	sltiu	ra,v1,1
65c061fc:	2d220001 	sltiu	v0,t1,1
65c06200:	03e2c825 	or	t9,ra,v0
65c06204:	17200010 	bnez	t9,65c06248 <vsprintf+0x1dc>
65c06208:	2407ffff 	li	a3,-1
65c0620c:	240a0071 	li	t2,113
65c06210:	108a000d 	beq	a0,t2,65c06248 <vsprintf+0x1dc>
65c06214:	2482ffdb 	addiu	v0,a0,-37
65c06218:	2c450054 	sltiu	a1,v0,84
65c0621c:	14a00013 	bnez	a1,65c0626c <vsprintf+0x200>
65c06220:	2406000a 	li	a2,10
65c06224:	240a0025 	li	t2,37
65c06228:	a20a0000 	sb	t2,0(s0)
65c0622c:	8fa30084 	lw	v1,132(sp)
65c06230:	26100001 	addiu	s0,s0,1
65c06234:	90640000 	lbu	a0,0(v1)
65c06238:	1080ffa8 	beqz	a0,65c060dc <vsprintf+0x70>
65c0623c:	2468ffff 	addiu	t0,v1,-1
65c06240:	1000ffa4 	b	65c060d4 <vsprintf+0x68>
65c06244:	a2040000 	sb	a0,0(s0)
65c06248:	25080001 	addiu	t0,t0,1
65c0624c:	afa80084 	sw	t0,132(sp)
65c06250:	91050000 	lbu	a1,0(t0)
65c06254:	00803821 	move	a3,a0
65c06258:	7c052420 	seb	a0,a1
65c0625c:	2482ffdb 	addiu	v0,a0,-37
65c06260:	2c450054 	sltiu	a1,v0,84
65c06264:	10a0ffef 	beqz	a1,65c06224 <vsprintf+0x1b8>
65c06268:	2406000a 	li	a2,10
65c0626c:	3c1865c0 	lui	t8,0x65c0
65c06270:	00027080 	sll	t6,v0,0x2
65c06274:	270f6f3c 	addiu	t7,t8,28476
65c06278:	01cf6821 	addu	t5,t6,t7
65c0627c:	8dab0000 	lw	t3,0(t5)
65c06280:	01600008 	jr	t3
65c06284:	00000000 	nop
65c06288:	0d70176b 	jal	65c05dac <skip_atoi>
65c0628c:	27a40084 	addiu	a0,sp,132
65c06290:	8fa80084 	lw	t0,132(sp)
65c06294:	240d002e 	li	t5,46
65c06298:	91050000 	lbu	a1,0(t0)
65c0629c:	00409021 	move	s2,v0
65c062a0:	7c057420 	seb	t6,a1
65c062a4:	15cdffd1 	bne	t6,t5,65c061ec <vsprintf+0x180>
65c062a8:	240cffff 	li	t4,-1
65c062ac:	25080001 	addiu	t0,t0,1
65c062b0:	afa80084 	sw	t0,132(sp)
65c062b4:	91030000 	lbu	v1,0(t0)
65c062b8:	2466ffd0 	addiu	a2,v1,-48
65c062bc:	30cf00ff 	andi	t7,a2,0xff
65c062c0:	2dec000a 	sltiu	t4,t7,10
65c062c4:	15800015 	bnez	t4,65c0631c <vsprintf+0x2b0>
65c062c8:	7c03c420 	seb	t8,v1
65c062cc:	2407002a 	li	a3,42
65c062d0:	53070004 	beql	t8,a3,65c062e4 <vsprintf+0x278>
65c062d4:	26730004 	addiu	s3,s3,4
65c062d8:	91050000 	lbu	a1,0(t0)
65c062dc:	1000ffc3 	b	65c061ec <vsprintf+0x180>
65c062e0:	00006021 	move	t4,zero
65c062e4:	25080001 	addiu	t0,t0,1
65c062e8:	8e6cfffc 	lw	t4,-4(s3)
65c062ec:	afa80084 	sw	t0,132(sp)
65c062f0:	0580fffa 	bltz	t4,65c062dc <vsprintf+0x270>
65c062f4:	91050000 	lbu	a1,0(t0)
65c062f8:	1000ffbd 	b	65c061f0 <vsprintf+0x184>
65c062fc:	7c052420 	seb	a0,a1
65c06300:	8e72fffc 	lw	s2,-4(s3)
65c06304:	25080001 	addiu	t0,t0,1
65c06308:	0641ffb3 	bgez	s2,65c061d8 <vsprintf+0x16c>
65c0630c:	afa80084 	sw	t0,132(sp)
65c06310:	00129023 	negu	s2,s2
65c06314:	1000ffb0 	b	65c061d8 <vsprintf+0x16c>
65c06318:	36310010 	ori	s1,s1,0x10
65c0631c:	0d70176b 	jal	65c05dac <skip_atoi>
65c06320:	27a40084 	addiu	a0,sp,132
65c06324:	8fa80084 	lw	t0,132(sp)
65c06328:	1000fff1 	b	65c062f0 <vsprintf+0x284>
65c0632c:	00406021 	move	t4,v0
65c06330:	36310040 	ori	s1,s1,0x40
65c06334:	24060010 	li	a2,16
65c06338:	2405006c 	li	a1,108
65c0633c:	10e50003 	beq	a3,a1,65c0634c <vsprintf+0x2e0>
65c06340:	24040068 	li	a0,104
65c06344:	10e400fb 	beq	a3,a0,65c06734 <vsprintf+0x6c8>
65c06348:	32220002 	andi	v0,s1,0x2
65c0634c:	32220002 	andi	v0,s1,0x2
65c06350:	104000f6 	beqz	v0,65c0672c <vsprintf+0x6c0>
65c06354:	26730004 	addiu	s3,s3,4
65c06358:	8e65fffc 	lw	a1,-4(s3)
65c0635c:	144000f9 	bnez	v0,65c06744 <vsprintf+0x6d8>
65c06360:	02002021 	move	a0,s0
65c06364:	02002821 	move	a1,s0
65c06368:	322e0040 	andi	t6,s1,0x40
65c0636c:	3c1065c0 	lui	s0,0x65c0
65c06370:	260d7e9c 	addiu	t5,s0,32412
65c06374:	02205821 	move	t3,s1
65c06378:	02403821 	move	a3,s2
65c0637c:	02a05021 	move	t2,s5
65c06380:	11c00003 	beqz	t6,65c06390 <vsprintf+0x324>
65c06384:	01808021 	move	s0,t4
65c06388:	3c0f65c0 	lui	t7,0x65c0
65c0638c:	25ed7ec4 	addiu	t5,t7,32452
65c06390:	31780010 	andi	t8,t3,0x10
65c06394:	13000003 	beqz	t8,65c063a4 <vsprintf+0x338>
65c06398:	24dffffe 	addiu	ra,a2,-2
65c0639c:	2411fffe 	li	s1,-2
65c063a0:	01715824 	and	t3,t3,s1
65c063a4:	2ff90023 	sltiu	t9,ra,35
65c063a8:	13200057 	beqz	t9,65c06508 <vsprintf+0x49c>
65c063ac:	00002021 	move	a0,zero
65c063b0:	31620001 	andi	v0,t3,0x1
65c063b4:	240e0030 	li	t6,48
65c063b8:	24120020 	li	s2,32
65c063bc:	31680002 	andi	t0,t3,0x2
65c063c0:	0242700a 	movz	t6,s2,v0
65c063c4:	11000006 	beqz	t0,65c063e0 <vsprintf+0x374>
65c063c8:	00008821 	move	s1,zero
65c063cc:	31690004 	andi	t1,t3,0x4
65c063d0:	112000e4 	beqz	t1,65c06764 <vsprintf+0x6f8>
65c063d4:	31630008 	andi	v1,t3,0x8
65c063d8:	24e7ffff 	addiu	a3,a3,-1
65c063dc:	2411002b 	li	s1,43
65c063e0:	316f0020 	andi	t7,t3,0x20
65c063e4:	11e00007 	beqz	t7,65c06404 <vsprintf+0x398>
65c063e8:	00004821 	move	t1,zero
65c063ec:	24040010 	li	a0,16
65c063f0:	10c400e1 	beq	a2,a0,65c06778 <vsprintf+0x70c>
65c063f4:	38d90008 	xori	t9,a2,0x8
65c063f8:	2f380001 	sltiu	t8,t9,1
65c063fc:	00f83823 	subu	a3,a3,t8
65c06400:	00004821 	move	t1,zero
65c06404:	16a00044 	bnez	s5,65c06518 <vsprintf+0x4ac>
65c06408:	27a80018 	addiu	t0,sp,24
65c0640c:	240a0030 	li	t2,48
65c06410:	24090001 	li	t1,1
65c06414:	a3aa0018 	sb	t2,24(sp)
65c06418:	0189402a 	slt	t0,t4,t1
65c0641c:	01202021 	move	a0,t1
65c06420:	0208200a 	movz	a0,s0,t0
65c06424:	316c0011 	andi	t4,t3,0x11
65c06428:	15800008 	bnez	t4,65c0644c <vsprintf+0x3e0>
65c0642c:	00e43823 	subu	a3,a3,a0
65c06430:	18e00006 	blez	a3,65c0644c <vsprintf+0x3e0>
65c06434:	00000000 	nop
65c06438:	24020020 	li	v0,32
65c0643c:	24e7ffff 	addiu	a3,a3,-1
65c06440:	a0a20000 	sb	v0,0(a1)
65c06444:	1ce0fffd 	bgtz	a3,65c0643c <vsprintf+0x3d0>
65c06448:	24a50001 	addiu	a1,a1,1
65c0644c:	12200003 	beqz	s1,65c0645c <vsprintf+0x3f0>
65c06450:	00000000 	nop
65c06454:	a0b10000 	sb	s1,0(a1)
65c06458:	24a50001 	addiu	a1,a1,1
65c0645c:	11e00007 	beqz	t7,65c0647c <vsprintf+0x410>
65c06460:	31780010 	andi	t8,t3,0x10
65c06464:	24100008 	li	s0,8
65c06468:	10d000c5 	beq	a2,s0,65c06780 <vsprintf+0x714>
65c0646c:	240f0010 	li	t7,16
65c06470:	10cf00c9 	beq	a2,t7,65c06798 <vsprintf+0x72c>
65c06474:	24110030 	li	s1,48
65c06478:	31780010 	andi	t8,t3,0x10
65c0647c:	17000008 	bnez	t8,65c064a0 <vsprintf+0x434>
65c06480:	0124582a 	slt	t3,t1,a0
65c06484:	10000003 	b	65c06494 <vsprintf+0x428>
65c06488:	00000000 	nop
65c0648c:	24e7ffff 	addiu	a3,a3,-1
65c06490:	24a50001 	addiu	a1,a1,1
65c06494:	5ce0fffd 	bgtzl	a3,65c0648c <vsprintf+0x420>
65c06498:	a0ae0000 	sb	t6,0(a1)
65c0649c:	0124582a 	slt	t3,t1,a0
65c064a0:	11600007 	beqz	t3,65c064c0 <vsprintf+0x454>
65c064a4:	00000000 	nop
65c064a8:	24030030 	li	v1,48
65c064ac:	2484ffff 	addiu	a0,a0,-1
65c064b0:	0124702a 	slt	t6,t1,a0
65c064b4:	a0a30000 	sb	v1,0(a1)
65c064b8:	15c0fffc 	bnez	t6,65c064ac <vsprintf+0x440>
65c064bc:	24a50001 	addiu	a1,a1,1
65c064c0:	19200008 	blez	t1,65c064e4 <vsprintf+0x478>
65c064c4:	27a40018 	addiu	a0,sp,24
65c064c8:	01241821 	addu	v1,t1,a0
65c064cc:	2463ffff 	addiu	v1,v1,-1
65c064d0:	90790000 	lbu	t9,0(v1)
65c064d4:	2529ffff 	addiu	t1,t1,-1
65c064d8:	a0b90000 	sb	t9,0(a1)
65c064dc:	1d20fffb 	bgtz	t1,65c064cc <vsprintf+0x460>
65c064e0:	24a50001 	addiu	a1,a1,1
65c064e4:	18e00007 	blez	a3,65c06504 <vsprintf+0x498>
65c064e8:	8fa80084 	lw	t0,132(sp)
65c064ec:	24020020 	li	v0,32
65c064f0:	24e7ffff 	addiu	a3,a3,-1
65c064f4:	a0a20000 	sb	v0,0(a1)
65c064f8:	1ce0fffd 	bgtz	a3,65c064f0 <vsprintf+0x484>
65c064fc:	24a50001 	addiu	a1,a1,1
65c06500:	8fa80084 	lw	t0,132(sp)
65c06504:	00a02021 	move	a0,a1
65c06508:	25080001 	addiu	t0,t0,1
65c0650c:	00808021 	move	s0,a0
65c06510:	1000fef4 	b	65c060e4 <vsprintf+0x78>
65c06514:	afa80084 	sw	t0,132(sp)
65c06518:	0146001b 	divu	zero,t2,a2
65c0651c:	00c001f4 	teq	a2,zero,0x7
65c06520:	25290001 	addiu	t1,t1,1
65c06524:	00001810 	mfhi	v1
65c06528:	0000f812 	mflo	ra
65c0652c:	006d1021 	addu	v0,v1,t5
65c06530:	90520000 	lbu	s2,0(v0)
65c06534:	00005012 	mflo	t2
65c06538:	a1120000 	sb	s2,0(t0)
65c0653c:	13e0ffb6 	beqz	ra,65c06418 <vsprintf+0x3ac>
65c06540:	25080001 	addiu	t0,t0,1
65c06544:	0146001b 	divu	zero,t2,a2
65c06548:	00c001f4 	teq	a2,zero,0x7
65c0654c:	25290001 	addiu	t1,t1,1
65c06550:	00001810 	mfhi	v1
65c06554:	0000f812 	mflo	ra
65c06558:	006d1021 	addu	v0,v1,t5
65c0655c:	90520000 	lbu	s2,0(v0)
65c06560:	00005012 	mflo	t2
65c06564:	a1120000 	sb	s2,0(t0)
65c06568:	17e0ffeb 	bnez	ra,65c06518 <vsprintf+0x4ac>
65c0656c:	25080001 	addiu	t0,t0,1
65c06570:	1000ffaa 	b	65c0641c <vsprintf+0x3b0>
65c06574:	0189402a 	slt	t0,t4,t1
65c06578:	26730004 	addiu	s3,s3,4
65c0657c:	8e64fffc 	lw	a0,-4(s3)
65c06580:	10800083 	beqz	a0,65c06790 <vsprintf+0x724>
65c06584:	3c0665c0 	lui	a2,0x65c0
65c06588:	01802821 	move	a1,t4
65c0658c:	1180000a 	beqz	t4,65c065b8 <vsprintf+0x54c>
65c06590:	00801821 	move	v1,a0
65c06594:	80820000 	lb	v0,0(a0)
65c06598:	10400008 	beqz	v0,65c065bc <vsprintf+0x550>
65c0659c:	00643023 	subu	a2,v1,a0
65c065a0:	24a5ffff 	addiu	a1,a1,-1
65c065a4:	10a00004 	beqz	a1,65c065b8 <vsprintf+0x54c>
65c065a8:	24630001 	addiu	v1,v1,1
65c065ac:	80620000 	lb	v0,0(v1)
65c065b0:	1440fffc 	bnez	v0,65c065a4 <vsprintf+0x538>
65c065b4:	24a5ffff 	addiu	a1,a1,-1
65c065b8:	00643023 	subu	a2,v1,a0
65c065bc:	322c0010 	andi	t4,s1,0x10
65c065c0:	15800009 	bnez	t4,65c065e8 <vsprintf+0x57c>
65c065c4:	00d2282a 	slt	a1,a2,s2
65c065c8:	10a00007 	beqz	a1,65c065e8 <vsprintf+0x57c>
65c065cc:	00000000 	nop
65c065d0:	24020020 	li	v0,32
65c065d4:	2652ffff 	addiu	s2,s2,-1
65c065d8:	00d2282a 	slt	a1,a2,s2
65c065dc:	a2020000 	sb	v0,0(s0)
65c065e0:	14a0fffc 	bnez	a1,65c065d4 <vsprintf+0x568>
65c065e4:	26100001 	addiu	s0,s0,1
65c065e8:	18c00007 	blez	a2,65c06608 <vsprintf+0x59c>
65c065ec:	00c01821 	move	v1,a2
65c065f0:	90870000 	lbu	a3,0(a0)
65c065f4:	2463ffff 	addiu	v1,v1,-1
65c065f8:	a2070000 	sb	a3,0(s0)
65c065fc:	24840001 	addiu	a0,a0,1
65c06600:	1460fffb 	bnez	v1,65c065f0 <vsprintf+0x584>
65c06604:	26100001 	addiu	s0,s0,1
65c06608:	10a00006 	beqz	a1,65c06624 <vsprintf+0x5b8>
65c0660c:	24030020 	li	v1,32
65c06610:	2652ffff 	addiu	s2,s2,-1
65c06614:	00d2c82a 	slt	t9,a2,s2
65c06618:	a2030000 	sb	v1,0(s0)
65c0661c:	1720fffc 	bnez	t9,65c06610 <vsprintf+0x5a4>
65c06620:	26100001 	addiu	s0,s0,1
65c06624:	8fa80084 	lw	t0,132(sp)
65c06628:	25080001 	addiu	t0,t0,1
65c0662c:	1000fead 	b	65c060e4 <vsprintf+0x78>
65c06630:	afa80084 	sw	t0,132(sp)
65c06634:	241fffff 	li	ra,-1
65c06638:	125f0035 	beq	s2,ra,65c06710 <vsprintf+0x6a4>
65c0663c:	26730004 	addiu	s3,s3,4
65c06640:	8e65fffc 	lw	a1,-4(s3)
65c06644:	02002021 	move	a0,s0
65c06648:	02403821 	move	a3,s2
65c0664c:	24060010 	li	a2,16
65c06650:	afac0010 	sw	t4,16(sp)
65c06654:	0d701784 	jal	65c05e10 <number_signed>
65c06658:	afb10014 	sw	s1,20(sp)
65c0665c:	00408021 	move	s0,v0
65c06660:	1000fff1 	b	65c06628 <vsprintf+0x5bc>
65c06664:	8fa80084 	lw	t0,132(sp)
65c06668:	1000ff33 	b	65c06338 <vsprintf+0x2cc>
65c0666c:	24060008 	li	a2,8
65c06670:	26730004 	addiu	s3,s3,4
65c06674:	8e72fffc 	lw	s2,-4(s3)
65c06678:	02141023 	subu	v0,s0,s4
65c0667c:	25080001 	addiu	t0,t0,1
65c06680:	ae420000 	sw	v0,0(s2)
65c06684:	1000fe97 	b	65c060e4 <vsprintf+0x78>
65c06688:	afa80084 	sw	t0,132(sp)
65c0668c:	1000ff2a 	b	65c06338 <vsprintf+0x2cc>
65c06690:	36310080 	ori	s1,s1,0x80
65c06694:	1000ff28 	b	65c06338 <vsprintf+0x2cc>
65c06698:	36310002 	ori	s1,s1,0x2
65c0669c:	32280010 	andi	t0,s1,0x10
65c066a0:	5500000a 	bnezl	t0,65c066cc <vsprintf+0x660>
65c066a4:	26730004 	addiu	s3,s3,4
65c066a8:	2652ffff 	addiu	s2,s2,-1
65c066ac:	5a400007 	blezl	s2,65c066cc <vsprintf+0x660>
65c066b0:	26730004 	addiu	s3,s3,4
65c066b4:	24020020 	li	v0,32
65c066b8:	2652ffff 	addiu	s2,s2,-1
65c066bc:	a2020000 	sb	v0,0(s0)
65c066c0:	1e40fffd 	bgtz	s2,65c066b8 <vsprintf+0x64c>
65c066c4:	26100001 	addiu	s0,s0,1
65c066c8:	26730004 	addiu	s3,s3,4
65c066cc:	8e71fffc 	lw	s1,-4(s3)
65c066d0:	2647ffff 	addiu	a3,s2,-1
65c066d4:	a2110000 	sb	s1,0(s0)
65c066d8:	18e0ffd2 	blez	a3,65c06624 <vsprintf+0x5b8>
65c066dc:	26100001 	addiu	s0,s0,1
65c066e0:	24020020 	li	v0,32
65c066e4:	24e7ffff 	addiu	a3,a3,-1
65c066e8:	a2020000 	sb	v0,0(s0)
65c066ec:	1ce0fffd 	bgtz	a3,65c066e4 <vsprintf+0x678>
65c066f0:	26100001 	addiu	s0,s0,1
65c066f4:	1000ffcc 	b	65c06628 <vsprintf+0x5bc>
65c066f8:	8fa80084 	lw	t0,132(sp)
65c066fc:	24090025 	li	t1,37
65c06700:	a2090000 	sb	t1,0(s0)
65c06704:	8fa80084 	lw	t0,132(sp)
65c06708:	1000fe74 	b	65c060dc <vsprintf+0x70>
65c0670c:	26100001 	addiu	s0,s0,1
65c06710:	24120008 	li	s2,8
65c06714:	8e65fffc 	lw	a1,-4(s3)
65c06718:	36310001 	ori	s1,s1,0x1
65c0671c:	02002021 	move	a0,s0
65c06720:	02403821 	move	a3,s2
65c06724:	1000ffca 	b	65c06650 <vsprintf+0x5e4>
65c06728:	24060010 	li	a2,16
65c0672c:	1000ff0d 	b	65c06364 <vsprintf+0x2f8>
65c06730:	8e75fffc 	lw	s5,-4(s3)
65c06734:	10400009 	beqz	v0,65c0675c <vsprintf+0x6f0>
65c06738:	26730004 	addiu	s3,s3,4
65c0673c:	1000ff07 	b	65c0635c <vsprintf+0x2f0>
65c06740:	8665fffc 	lh	a1,-4(s3)
65c06744:	02403821 	move	a3,s2
65c06748:	afac0010 	sw	t4,16(sp)
65c0674c:	0d701784 	jal	65c05e10 <number_signed>
65c06750:	afb10014 	sw	s1,20(sp)
65c06754:	1000ffc2 	b	65c06660 <vsprintf+0x5f4>
65c06758:	00408021 	move	s0,v0
65c0675c:	1000ff01 	b	65c06364 <vsprintf+0x2f8>
65c06760:	9675fffc 	lhu	s5,-4(s3)
65c06764:	1060ff1f 	beqz	v1,65c063e4 <vsprintf+0x378>
65c06768:	316f0020 	andi	t7,t3,0x20
65c0676c:	24e7ffff 	addiu	a3,a3,-1
65c06770:	1000ff1c 	b	65c063e4 <vsprintf+0x378>
65c06774:	24110020 	li	s1,32
65c06778:	1000ff21 	b	65c06400 <vsprintf+0x394>
65c0677c:	24e7fffe 	addiu	a3,a3,-2
65c06780:	240d0030 	li	t5,48
65c06784:	a0ad0000 	sb	t5,0(a1)
65c06788:	1000ff3b 	b	65c06478 <vsprintf+0x40c>
65c0678c:	24a50001 	addiu	a1,a1,1
65c06790:	1000ff7d 	b	65c06588 <vsprintf+0x51c>
65c06794:	24c47eec 	addiu	a0,a2,32492
65c06798:	a0b10000 	sb	s1,0(a1)
65c0679c:	91a60021 	lbu	a2,33(t5)
65c067a0:	a0a60001 	sb	a2,1(a1)
65c067a4:	1000ff34 	b	65c06478 <vsprintf+0x40c>
65c067a8:	24a50002 	addiu	a1,a1,2

65c067ac <strcat>:
65c067ac:	2c870001 	sltiu	a3,a0,1
65c067b0:	2ca30001 	sltiu	v1,a1,1
65c067b4:	00e31025 	or	v0,a3,v1
65c067b8:	1440000d 	bnez	v0,65c067f0 <strcat+0x44>
65c067bc:	00803021 	move	a2,a0
65c067c0:	10000002 	b	65c067cc <strcat+0x20>
65c067c4:	80820000 	lb	v0,0(a0)
65c067c8:	80820000 	lb	v0,0(a0)
65c067cc:	5440fffe 	bnezl	v0,65c067c8 <strcat+0x1c>
65c067d0:	24840001 	addiu	a0,a0,1
65c067d4:	10000004 	b	65c067e8 <strcat+0x3c>
65c067d8:	90a20000 	lbu	v0,0(a1)
65c067dc:	24a50001 	addiu	a1,a1,1
65c067e0:	90a20000 	lbu	v0,0(a1)
65c067e4:	24840001 	addiu	a0,a0,1
65c067e8:	1440fffc 	bnez	v0,65c067dc <strcat+0x30>
65c067ec:	a0820000 	sb	v0,0(a0)
65c067f0:	03e00008 	jr	ra
65c067f4:	00c01021 	move	v0,a2

65c067f8 <strlen>:
65c067f8:	80820000 	lb	v0,0(a0)
65c067fc:	10000002 	b	65c06808 <strlen+0x10>
65c06800:	00801821 	move	v1,a0
65c06804:	80620000 	lb	v0,0(v1)
65c06808:	5440fffe 	bnezl	v0,65c06804 <strlen+0xc>
65c0680c:	24630001 	addiu	v1,v1,1
65c06810:	03e00008 	jr	ra
65c06814:	00641023 	subu	v0,v1,a0
65c06818:	00000000 	nop
65c0681c:	00000000 	nop

65c06820 <memcpy>:
65c06820:	00801021 	move	v0,a0

65c06824 <__memcpy>:
65c06824:	cca00000 	pref	0x0,0(a1)
65c06828:	cc810000 	pref	0x1,0(a0)
65c0682c:	2cca0004 	sltiu	t2,a2,4
65c06830:	30890003 	andi	t1,a0,0x3
65c06834:	cca00010 	pref	0x0,16(a1)
65c06838:	cc810010 	pref	0x1,16(a0)
65c0683c:	15400066 	bnez	t2,65c069d8 <copy_bytes_checklen>
65c06840:	30a80003 	andi	t0,a1,0x3
65c06844:	cca00020 	pref	0x0,32(a1)
65c06848:	cc810020 	pref	0x1,32(a0)
65c0684c:	15200035 	bnez	t1,65c06924 <dst_unaligned>
65c06850:	00000000 	nop
65c06854:	1500003e 	bnez	t0,65c06950 <src_unaligned_dst_aligned>

65c06858 <both_aligned>:
65c06858:	00064102 	srl	t0,a2,0x4
65c0685c:	11000013 	beqz	t0,65c068ac <cleanup_both_aligned>
65c06860:	30d8000f 	andi	t8,a2,0xf
65c06864:	cca00030 	pref	0x0,48(a1)
65c06868:	cc810030 	pref	0x1,48(a0)
65c0686c:	00000000 	nop
65c06870:	8ca80000 	lw	t0,0(a1)
65c06874:	8ca90004 	lw	t1,4(a1)
65c06878:	8caa0008 	lw	t2,8(a1)
65c0687c:	8cab000c 	lw	t3,12(a1)
65c06880:	ac880000 	sw	t0,0(a0)
65c06884:	ac890004 	sw	t1,4(a0)
65c06888:	ac8a0008 	sw	t2,8(a0)
65c0688c:	ac8b000c 	sw	t3,12(a0)
65c06890:	20c6fff0 	addi	a2,a2,-16
65c06894:	24a50010 	addiu	a1,a1,16
65c06898:	24840010 	addiu	a0,a0,16
65c0689c:	cca00030 	pref	0x0,48(a1)
65c068a0:	cc810030 	pref	0x1,48(a0)
65c068a4:	14d8fff2 	bne	a2,t8,65c06870 <both_aligned+0x18>
65c068a8:	00000000 	nop

65c068ac <cleanup_both_aligned>:
65c068ac:	10c00057 	beqz	a2,65c06a0c <done>
65c068b0:	2cc80008 	sltiu	t0,a2,8
65c068b4:	15000009 	bnez	t0,65c068dc <less_than_2units>
65c068b8:	30d80003 	andi	t8,a2,0x3
65c068bc:	8ca80000 	lw	t0,0(a1)
65c068c0:	8ca90004 	lw	t1,4(a1)
65c068c4:	20c6fff8 	addi	a2,a2,-8
65c068c8:	20a50008 	addi	a1,a1,8
65c068cc:	ac880000 	sw	t0,0(a0)
65c068d0:	ac890004 	sw	t1,4(a0)
65c068d4:	10c0004d 	beqz	a2,65c06a0c <done>
65c068d8:	20840008 	addi	a0,a0,8

65c068dc <less_than_2units>:
65c068dc:	13060040 	beq	t8,a2,65c069e0 <copy_bytes>
65c068e0:	00000000 	nop
65c068e4:	8ca80000 	lw	t0,0(a1)
65c068e8:	24a50004 	addiu	a1,a1,4
65c068ec:	20c6fffc 	addi	a2,a2,-4
65c068f0:	ac880000 	sw	t0,0(a0)
65c068f4:	1706fffb 	bne	t8,a2,65c068e4 <less_than_2units+0x8>
65c068f8:	24840004 	addiu	a0,a0,4
65c068fc:	10c00043 	beqz	a2,65c06a0c <done>
65c06900:	00864820 	add	t1,a0,a2
65c06904:	240a0020 	li	t2,32
65c06908:	0006c0c0 	sll	t8,a2,0x3
65c0690c:	8ca80000 	lw	t0,0(a1)
65c06910:	01585022 	sub	t2,t2,t8
65c06914:	01484004 	sllv	t0,t0,t2
65c06918:	a928ffff 	swl	t0,-1(t1)
65c0691c:	03e00008 	jr	ra
65c06920:	00003021 	move	a2,zero

65c06924 <dst_unaligned>:
65c06924:	98ab0000 	lwr	t3,0(a1)
65c06928:	240a0004 	li	t2,4
65c0692c:	88ab0003 	lwl	t3,3(a1)
65c06930:	01495022 	sub	t2,t2,t1
65c06934:	0109c026 	xor	t8,t0,t1
65c06938:	b88b0000 	swr	t3,0(a0)
65c0693c:	10ca0033 	beq	a2,t2,65c06a0c <done>
65c06940:	00ca3022 	sub	a2,a2,t2
65c06944:	008a2020 	add	a0,a0,t2
65c06948:	1300ffc3 	beqz	t8,65c06858 <both_aligned>
65c0694c:	00aa2820 	add	a1,a1,t2

65c06950 <src_unaligned_dst_aligned>:
65c06950:	00064102 	srl	t0,a2,0x4
65c06954:	cca00030 	pref	0x0,48(a1)
65c06958:	11000014 	beqz	t0,65c069ac <cleanup_src_unaligned>
65c0695c:	30d8000f 	andi	t8,a2,0xf
65c06960:	cc800030 	pref	0x0,48(a0)
65c06964:	98a80000 	lwr	t0,0(a1)
65c06968:	98a90004 	lwr	t1,4(a1)
65c0696c:	20c6fff0 	addi	a2,a2,-16
65c06970:	88a80003 	lwl	t0,3(a1)
65c06974:	88a90007 	lwl	t1,7(a1)
65c06978:	98aa0008 	lwr	t2,8(a1)
65c0697c:	98ab000c 	lwr	t3,12(a1)
65c06980:	88aa000b 	lwl	t2,11(a1)
65c06984:	88ab000f 	lwl	t3,15(a1)
65c06988:	cca00050 	pref	0x0,80(a1)
65c0698c:	20a50010 	addi	a1,a1,16
65c06990:	ac880000 	sw	t0,0(a0)
65c06994:	ac890004 	sw	t1,4(a0)
65c06998:	ac8a0008 	sw	t2,8(a0)
65c0699c:	ac8b000c 	sw	t3,12(a0)
65c069a0:	cc810050 	pref	0x1,80(a0)
65c069a4:	14d8ffef 	bne	a2,t8,65c06964 <src_unaligned_dst_aligned+0x14>
65c069a8:	20840010 	addi	a0,a0,16

65c069ac <cleanup_src_unaligned>:
65c069ac:	10c00017 	beqz	a2,65c06a0c <done>
65c069b0:	30d80003 	andi	t8,a2,0x3
65c069b4:	1306000a 	beq	t8,a2,65c069e0 <copy_bytes>
65c069b8:	00000000 	nop
65c069bc:	98a80000 	lwr	t0,0(a1)
65c069c0:	88a80003 	lwl	t0,3(a1)
65c069c4:	20a50004 	addi	a1,a1,4
65c069c8:	20c6fffc 	addi	a2,a2,-4
65c069cc:	ac880000 	sw	t0,0(a0)
65c069d0:	14d8fffa 	bne	a2,t8,65c069bc <cleanup_src_unaligned+0x10>
65c069d4:	20840004 	addi	a0,a0,4

65c069d8 <copy_bytes_checklen>:
65c069d8:	10c0000c 	beqz	a2,65c06a0c <done>
65c069dc:	00000000 	nop

65c069e0 <copy_bytes>:
65c069e0:	80a80000 	lb	t0,0(a1)
65c069e4:	20c6ffff 	addi	a2,a2,-1
65c069e8:	10c00008 	beqz	a2,65c06a0c <done>
65c069ec:	a0880000 	sb	t0,0(a0)
65c069f0:	80a80001 	lb	t0,1(a1)
65c069f4:	20c6ffff 	addi	a2,a2,-1
65c069f8:	10c00004 	beqz	a2,65c06a0c <done>
65c069fc:	a0880001 	sb	t0,1(a0)
65c06a00:	80a80002 	lb	t0,2(a1)
65c06a04:	20c6ffff 	addi	a2,a2,-1
65c06a08:	a0880002 	sb	t0,2(a0)

65c06a0c <done>:
65c06a0c:	03e00008 	jr	ra
65c06a10:	00000000 	nop
65c06a14:	00000000 	nop
65c06a18:	00000000 	nop
65c06a1c:	00000000 	nop

65c06a20 <memset>:
65c06a20:	10a00004 	beqz	a1,65c06a34 <memset+0x14>
65c06a24:	00801021 	move	v0,a0
65c06a28:	30a500ff 	andi	a1,a1,0xff
65c06a2c:	7ca57a04 	ins	a1,a1,0x8,0x8
65c06a30:	7ca5fc04 	ins	a1,a1,0x10,0x10
65c06a34:	2cc80004 	sltiu	t0,a2,4
65c06a38:	15000039 	bnez	t0,65c06b20 <small_memset>
65c06a3c:	30880003 	andi	t0,a0,0x3
65c06a40:	11000004 	beqz	t0,65c06a54 <memset+0x34>
65c06a44:	2508fffc 	addiu	t0,t0,-4
65c06a48:	b8850000 	swr	a1,0(a0)
65c06a4c:	00882023 	subu	a0,a0,t0
65c06a50:	00c83021 	addu	a2,a2,t0
65c06a54:	34c9003f 	ori	t1,a2,0x3f
65c06a58:	3929003f 	xori	t1,t1,0x3f
65c06a5c:	11200015 	beqz	t1,65c06ab4 <memset_partial>
65c06a60:	30c8003c 	andi	t0,a2,0x3c
65c06a64:	01244821 	addu	t1,t1,a0
65c06a68:	24840040 	addiu	a0,a0,64
65c06a6c:	ac85ffc0 	sw	a1,-64(a0)
65c06a70:	ac85ffc4 	sw	a1,-60(a0)
65c06a74:	ac85ffc8 	sw	a1,-56(a0)
65c06a78:	ac85ffcc 	sw	a1,-52(a0)
65c06a7c:	ac85ffd0 	sw	a1,-48(a0)
65c06a80:	ac85ffd4 	sw	a1,-44(a0)
65c06a84:	ac85ffd8 	sw	a1,-40(a0)
65c06a88:	ac85ffdc 	sw	a1,-36(a0)
65c06a8c:	ac85ffe0 	sw	a1,-32(a0)
65c06a90:	ac85ffe4 	sw	a1,-28(a0)
65c06a94:	ac85ffe8 	sw	a1,-24(a0)
65c06a98:	ac85ffec 	sw	a1,-20(a0)
65c06a9c:	ac85fff0 	sw	a1,-16(a0)
65c06aa0:	ac85fff4 	sw	a1,-12(a0)
65c06aa4:	ac85fff8 	sw	a1,-8(a0)
65c06aa8:	ac85fffc 	sw	a1,-4(a0)
65c06aac:	1524ffee 	bne	t1,a0,65c06a68 <memset+0x48>
65c06ab0:	00000000 	nop

65c06ab4 <memset_partial>:
65c06ab4:	3c0965c0 	lui	t1,0x65c0
65c06ab8:	25296b08 	addiu	t1,t1,27400
65c06abc:	01284823 	subu	t1,t1,t0
65c06ac0:	01200008 	jr	t1
65c06ac4:	00882021 	addu	a0,a0,t0
65c06ac8:	ac85ffc0 	sw	a1,-64(a0)
65c06acc:	ac85ffc4 	sw	a1,-60(a0)
65c06ad0:	ac85ffc8 	sw	a1,-56(a0)
65c06ad4:	ac85ffcc 	sw	a1,-52(a0)
65c06ad8:	ac85ffd0 	sw	a1,-48(a0)
65c06adc:	ac85ffd4 	sw	a1,-44(a0)
65c06ae0:	ac85ffd8 	sw	a1,-40(a0)
65c06ae4:	ac85ffdc 	sw	a1,-36(a0)
65c06ae8:	ac85ffe0 	sw	a1,-32(a0)
65c06aec:	ac85ffe4 	sw	a1,-28(a0)
65c06af0:	ac85ffe8 	sw	a1,-24(a0)
65c06af4:	ac85ffec 	sw	a1,-20(a0)
65c06af8:	ac85fff0 	sw	a1,-16(a0)
65c06afc:	ac85fff4 	sw	a1,-12(a0)
65c06b00:	ac85fff8 	sw	a1,-8(a0)
65c06b04:	ac85fffc 	sw	a1,-4(a0)
65c06b08:	30c60003 	andi	a2,a2,0x3
65c06b0c:	10c00002 	beqz	a2,65c06b18 <memset_partial+0x64>
65c06b10:	00862021 	addu	a0,a0,a2
65c06b14:	a885ffff 	swl	a1,-1(a0)
65c06b18:	03e00008 	jr	ra
65c06b1c:	00003021 	move	a2,zero

65c06b20 <small_memset>:
65c06b20:	10c00004 	beqz	a2,65c06b34 <small_memset+0x14>
65c06b24:	00864821 	addu	t1,a0,a2
65c06b28:	24840001 	addiu	a0,a0,1
65c06b2c:	1524fffe 	bne	t1,a0,65c06b28 <small_memset+0x8>
65c06b30:	a085ffff 	sb	a1,-1(a0)
65c06b34:	03e00008 	jr	ra
65c06b38:	00003021 	move	a2,zero
65c06b3c:	00000000 	nop

65c06b40 <gui_set_language_mode>:
65c06b40:	3c030003 	lui	v1,0x3
65c06b44:	34630021 	ori	v1,v1,0x21
65c06b48:	0000000c 	syscall	# syscall 0x00030021 gui_set_language_mode

65c06b4c <gui_create_font>:
65c06b4c:	3c030003 	lui	v1,0x3
65c06b50:	3463002b 	ori	v1,v1,0x2b
65c06b54:	0000000c 	syscall	# syscall 0x0003002b gui_create_font

65c06b58 <gui_destroy_font>:
65c06b58:	3c030003 	lui	v1,0x3
65c06b5c:	3463002c 	ori	v1,v1,0x2c
65c06b60:	0000000c 	syscall	# syscall 0x0003002c gui_destroy_font

65c06b64 <gui_wm_default_callback>:
65c06b64:	3c030003 	lui	v1,0x3
65c06b68:	34630040 	ori	v1,v1,0x40
65c06b6c:	0000000c 	syscall	# syscall 0x00030040 gui_wm_default_callback

65c06b70 <gui_wm_create_window>:
65c06b70:	3c030003 	lui	v1,0x3
65c06b74:	34630048 	ori	v1,v1,0x48
65c06b78:	0000000c 	syscall	# syscall 0x00030048 gui_wm_create_window

65c06b7c <gui_wm_set_focus>:
65c06b7c:	3c030003 	lui	v1,0x3
65c06b80:	3463004a 	ori	v1,v1,0x4a
65c06b84:	0000000c 	syscall	# syscall 0x0003004a gui_wm_set_focus

65c06b88 <gui_wm_delete_window>:
65c06b88:	3c030003 	lui	v1,0x3
65c06b8c:	3463004b 	ori	v1,v1,0x4b
65c06b90:	0000000c 	syscall	# syscall 0x0003004b gui_wm_delete_window

65c06b94 <gui_wm_set_size>:
65c06b94:	3c030003 	lui	v1,0x3
65c06b98:	34630050 	ori	v1,v1,0x50
65c06b9c:	0000000c 	syscall	# syscall 0x00030050 gui_wm_set_size

65c06ba0 <gui_wm_send_key_message>:
65c06ba0:	3c030003 	lui	v1,0x3
65c06ba4:	34630053 	ori	v1,v1,0x53
65c06ba8:	0000000c 	syscall	# syscall 0x00030053 gui_wm_send_key_message

65c06bac <gui_dc_get>:
65c06bac:	3c030003 	lui	v1,0x3
65c06bb0:	34630056 	ori	v1,v1,0x56
65c06bb4:	0000000c 	syscall	# syscall 0x00030056 gui_dc_get

65c06bb8 <gui_dc_set_default_fontface>:
65c06bb8:	3c030003 	lui	v1,0x3
65c06bbc:	34630058 	ori	v1,v1,0x58
65c06bc0:	0000000c 	syscall	# syscall 0x00030058 gui_dc_set_default_fontface

65c06bc4 <gui_dc_set_text_mode>:
65c06bc4:	3c030003 	lui	v1,0x3
65c06bc8:	34630059 	ori	v1,v1,0x59
65c06bcc:	0000000c 	syscall	# syscall 0x00030059 gui_dc_set_text_mode

65c06bd0 <gui_dc_set_color>:
65c06bd0:	3c030003 	lui	v1,0x3
65c06bd4:	3463005a 	ori	v1,v1,0x5a
65c06bd8:	0000000c 	syscall	# syscall 0x0003005a gui_dc_set_color

65c06bdc <gui_dc_set_font_size>:
65c06bdc:	3c030003 	lui	v1,0x3
65c06be0:	3463005e 	ori	v1,v1,0x5e
65c06be4:	0000000c 	syscall	# syscall 0x0003005e gui_dc_set_font_size

65c06be8 <gui_dc_set_pen_size>:
65c06be8:	3c030003 	lui	v1,0x3
65c06bec:	34630060 	ori	v1,v1,0x60
65c06bf0:	0000000c 	syscall	# syscall 0x00030060 gui_dc_set_pen_size

65c06bf4 <gui_dc_display_string_in_rect>:
65c06bf4:	3c030003 	lui	v1,0x3
65c06bf8:	3463006b 	ori	v1,v1,0x6b
65c06bfc:	0000000c 	syscall	# syscall 0x0003006b gui_dc_display_string_in_rect

65c06c00 <os_sched_lock>:
65c06c00:	3c030001 	lui	v1,0x1
65c06c04:	34630002 	ori	v1,v1,0x2
65c06c08:	0000000c 	syscall	# syscall 0x00010002 OSSchedLock

65c06c0c <os_sched_unlock>:
65c06c0c:	3c030001 	lui	v1,0x1
65c06c10:	34630003 	ori	v1,v1,0x3
65c06c14:	0000000c 	syscall	# syscall 0x00010003 OSSchedUnlock

65c06c18 <printf>:
65c06c18:	3c030001 	lui	v1,0x1
65c06c1c:	34630032 	ori	v1,v1,0x32
65c06c20:	0000000c 	syscall	# syscall 0x00010032 printf

65c06c24 <malloc>:
65c06c24:	3c030001 	lui	v1,0x1
65c06c28:	3463003a 	ori	v1,v1,0x3a
65c06c2c:	0000000c 	syscall	# syscall 0x0001003a malloc

65c06c30 <free>:
65c06c30:	3c030001 	lui	v1,0x1
65c06c34:	3463003b 	ori	v1,v1,0x3b
65c06c38:	0000000c 	syscall	# syscall 0x0001003b free

65c06c3c <dlopen>:
65c06c3c:	3c030001 	lui	v1,0x1
65c06c40:	3463006c 	ori	v1,v1,0x6c
65c06c44:	0000000c 	syscall	# syscall 0x0001006c dlopen

65c06c48 <dlclose>:
65c06c48:	3c030001 	lui	v1,0x1
65c06c4c:	3463006d 	ori	v1,v1,0x6d
65c06c50:	0000000c 	syscall	# syscall 0x0001006d dlclose

65c06c54 <os_cpu_store_sr>:
65c06c54:	3c030002 	lui	v1,0x2
65c06c58:	34630001 	ori	v1,v1,0x1
65c06c5c:	0000000c 	syscall	# syscall 0x00020001 os_cpu_store_sr

65c06c60 <os_cpu_save_sr>:
65c06c60:	3c030002 	lui	v1,0x2
65c06c64:	0000000c 	syscall	# syscall 0x00020000 os_cpu_save_sr

65c06c68 <s_clk_domain>:
65c06c68:	00000000 00000014                       ........

65c06c70 <__func__.0>:
65c06c70:	6e69616d 00000000                       main....

65c06c78 <__func__.1>:
65c06c78:	62696c5f 696e695f 00000074              _lib_init...

65c06c84 <__func__.7>:
65c06c84:	6572635f 5f657461 756c6f76 6162656d     _create_volumeba
65c06c94:	00000072                                r...

65c06c98 <__func__.2>:
65c06c98:	6563735f 635f656e 6e656c61 5f726164     _scene_calendar_
65c06ca8:	6e65706f 6568745f 0000656d              open_theme..

65c06cb4 <__func__.8>:
65c06cb4:	6563735f 635f656e 6e656c61 5f726164     _scene_calendar_
65c06cc4:	736f6c63 68745f65 00656d65              close_theme.

65c06cd0 <__func__.10>:
65c06cd0:	6563735f 635f656e 6e656c61 5f726164     _scene_calendar_
65c06ce0:	61746f72 00006574                       rotate..

65c06ce8 <__func__.0>:
65c06ce8:	656c6163 7261646e 6563735f 0000656e     calendar_scene..

65c06cf8 <__func__.1>:
65c06cf8:	6c61635f 61646e65 63735f72 5f656e65     _calendar_scene_
65c06d08:	74696e69 00000000                       init....

65c06d10 <__func__.3>:
65c06d10:	6563735f 635f656e 6e656c61 5f726164     _scene_calendar_
65c06d20:	6e65706f 7274735f 7365725f 00000000     open_str_res....

65c06d30 <__func__.4>:
65c06d30:	6563735f 735f656e 645f7465 75616665     _scene_set_defau
65c06d40:	665f746c 00746e6f                       lt_font.

65c06d48 <__func__.5>:
65c06d48:	6572635f 5f657461 64616568 00726162     _create_headbar.

65c06d58 <__func__.6>:
65c06d58:	6572635f 5f657461 6267736d 0000786f     _create_msgbox..

65c06d68 <__func__.9>:
65c06d68:	6563735f 635f656e 6e656c61 5f726164     _scene_calendar_
65c06d78:	736f6c63 74735f65 65725f72 00000073     close_str_res...
65c06d88:	65c02960 65c02960 65c02960 65c02960     `).e`).e`).e`).e
65c06d98:	65c02960 65c02960 65c02960 65c02960     `).e`).e`).e`).e
65c06da8:	65c02960 65c02960 65c029e0 65c029e0     `).e`).e.).e.).e
65c06db8:	65c029e0 65c029e0 65c029e0 65c029e0     .).e.).e.).e.).e
65c06dc8:	65c029e0 65c029e0 65c029e0 65c029e0     .).e.).e.).e.).e

65c06dd8 <monthDays>:
65c06dd8:	001f0000 001f001c 001f001e 001f001e     ................
65c06de8:	001e001f 001e001f 0000001f 65c04104     .............A.e
65c06df8:	65c041c0 65c041f8 65c04104 65c0427c     .A.e.A.e.A.e|B.e
65c06e08:	65c04104 65c04104 65c04104 65c04104     .A.e.A.e.A.e.A.e
65c06e18:	65c04104 65c04260 65c04104 65c0422c     .A.e`B.e.A.e,B.e
65c06e28:	65c04104 65c043d0 65c0441c 65c043ec     .A.e.C.e.D.e.C.e
65c06e38:	65c04564 65c04518 65c044d8 65c044bc     dE.e.E.e.D.e.D.e
65c06e48:	65c044a0 65c04470 65c04454 65c04104     .D.epD.eTD.e.A.e
65c06e58:	65c04438 65c040e4 65c043b4 65c040e4     8D.e.@.e.C.e.@.e
65c06e68:	65c040e4 65c040e4 65c04398 65c040e4     .@.e.@.e.C.e.@.e
65c06e78:	65c0437c 65c04360 65c040b0 65c0413c     |C.e`C.e.@.e<A.e
65c06e88:	65c04338 65c0413c 65c0413c 65c0413c     8C.e<A.e<A.e<A.e
65c06e98:	65c04310 65c0413c 65c042e8 65c042c0     .C.e<A.e.B.e.B.e
65c06ea8:	65c04298 65c04104 65c046e8 65c046cc     .B.e.A.e.F.e.F.e
65c06eb8:	65c04704 65c046b0 65c04660 65c04620     .G.e.F.e`F.e F.e
65c06ec8:	65c04604 65c045e8 65c0459c 65c04580     .F.e.E.e.E.e.E.e
65c06ed8:	65c04104 65c045cc                       .A.e.E.e

65c06ee0 <__FUNCTION__.1>:
65c06ee0:	636f7270 5f737365 72617473 00000074     process_start...

65c06ef0 <__FUNCTION__.0>:
65c06ef0:	74735f5f 00747261 65c061b4 65c06124     __start..a.e$a.e
65c06f00:	65c06124 65c061ac 65c06124 65c06124     $a.e.a.e$a.e$a.e
65c06f10:	65c06124 65c06124 65c06124 65c06124     $a.e$a.e$a.e$a.e
65c06f20:	65c06124 65c061a4 65c06124 65c0619c     $a.e.a.e$a.e.a.e
65c06f30:	65c06124 65c06124 65c06120 65c066fc     $a.e$a.e a.e.f.e
65c06f40:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c06f50:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c06f60:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c06f70:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c06f80:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c06f90:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c06fa0:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c06fb0:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c06fc0:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c06fd0:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c06fe0:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c06ff0:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c07000:	65c06224 65c06224 65c06330 65c06224     $b.e$b.e0c.e$b.e
65c07010:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c07020:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c07030:	65c06224 65c0669c 65c06694 65c06224     $b.e.f.e.f.e$b.e
65c07040:	65c06224 65c06224 65c06224 65c06694     $b.e$b.e$b.e.f.e
65c07050:	65c06224 65c06224 65c06224 65c06224     $b.e$b.e$b.e$b.e
65c07060:	65c06670 65c06668 65c06634 65c06224     pf.ehf.e4f.e$b.e
65c07070:	65c06224 65c06578 65c06224 65c0668c     $b.exe.e$b.e.f.e
65c07080:	65c06224 65c06224 65c06334 746e6d2f     $b.e$b.e4c.e/mnt
65c07090:	7369642f 6c2f616b 612f6269 696c7070     /diska/lib/appli
65c070a0:	6f732e62 00000000 746e6d2f 7369642f     b.so..../mnt/dis
65c070b0:	6c2f616b 632f6269 6f6d6d6f 2f69756e     ka/lib/commonui/
65c070c0:	6d6d6f63 69756e6f 006f732e 746e6d2f     commonui.so./mnt
65c070d0:	7369642f 6c2f616b 662f6269 6f697375     /diska/lib/fusio
65c070e0:	6f732e6e 00000000 2e697567 00006f73     n.so....gui.so..
65c070f0:	746e6d2f 7369642f 6c2f616b 732f6269     /mnt/diska/lib/s
65c07100:	656c7974 006f732e 6f637061 6769666e     tyle.so.apconfig
65c07110:	006f732e 252f7325 74732e73 00000079     .so.%s/%s.sty...
65c07120:	6d6d6f63 69756e6f 00000000 656c6163     commonui....cale
65c07130:	7261646e 00000000 4f525245 72652852     ndar....ERROR(er
65c07140:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
65c07150:	64252c73 2d73252c 61202d2d 65207070     s,%d,%s--- app e
65c07160:	20746978 6f727265 0a202172 0000000a     xit error! .....
65c07170:	656c6163 7261646e 69616d5f 00632e6e     calendar_main.c.
65c07180:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
65c07190:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
65c071a0:	6f202d2d 206e6570 6d6d6f63 69756e6f     -- open commonui
65c071b0:	696c2020 72652062 0a202172 0000000a       lib err! .....
65c071c0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
65c071d0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
65c071e0:	61202d2d 69207070 2074696e 6f727265     -- app init erro
65c071f0:	0a202172 0000000a 4f525245 72652852     r! .....ERROR(er
65c07200:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
65c07210:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
65c07220:	6c707061 65206269 20217272 00000a0a     applib err! ....
65c07230:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
65c07240:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
65c07250:	6f202d2d 206e6570 6c797473 696c2065     -- open style li
65c07260:	72652062 0a202172 0000000a 4f525245     b err! .....ERRO
65c07270:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
65c07280:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
65c07290:	206e6570 69737566 20206e6f 2062696c     pen fusion  lib 
65c072a0:	21727265 000a0a20 4f525245 72652852     err! ...ERROR(er
65c072b0:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
65c072c0:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
65c072d0:	20697567 2062696c 21727265 000a0a20     gui lib err! ...
65c072e0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
65c072f0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
65c07300:	6f202d2d 206e6570 6f637061 6769666e     -- open apconfig
65c07310:	62696c20 72726520 00000a21 00000031      lib err!...1...
65c07320:	00000032 00000033 00000034 00000035     2...3...4...5...
65c07330:	00000036 00000037 00000038 00000039     6...7...8...9...
65c07340:	00003031 00003131 00003231 00003331     10..11..12..13..
65c07350:	00003431 00003531 00003631 00003731     14..15..16..17..
65c07360:	00003831 00003931 00003032 00003132     18..19..20..21..
65c07370:	00003232 00003332 00003432 00003532     22..23..24..25..
65c07380:	00003632 00003732 00003832 00003932     26..27..28..29..
65c07390:	00003033 00003133 7665642f 6374722f     30..31../dev/rtc
65c073a0:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
65c073b0:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
65c073c0:	2d73252c 63202d2d 74616572 6f762065     ,%s--- create vo
65c073d0:	656d756c 20726162 6f727265 00000a72     lumebar error...
65c073e0:	656c6163 7261646e 6563735f 632e656e     calendar_scene.c
65c073f0:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
65c07400:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
65c07410:	2d73252c 6c202d2d 2064616f 6d6d6f63     ,%s--- load comm
65c07420:	69756e6f 65637320 6620656e 656c6961     onui scene faile
65c07430:	00000a64 252f7325 65722e73 00000073     d...%s/%s.res...
65c07440:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
65c07450:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
65c07460:	6f202d2d 206e6570 66207325 656c6961     -- open %s faile
65c07470:	000a2164 4f525245 72652852 3d6f6e72     d!..ERROR(errno=
65c07480:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
65c07490:	2d73252c 63202d2d 65736f6c 6d6f6320     ,%s--- close com
65c074a0:	206e6f6d 74636970 20657275 6f736572     mon picture reso
65c074b0:	65637275 72726520 0a21726f 00000000     urce error!.....
65c074c0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
65c074d0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
65c074e0:	63202d2d 65736f6c 70706120 63697020     -- close app pic
65c074f0:	65727574 73657220 6372756f 72652065     ture resource er
65c07500:	21726f72 0000000a 635f6762 6e656c61     ror!....bg_calen
65c07510:	2e726164 006e6962 4f525245 72652852     dar.bin.ERROR(er
65c07520:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
65c07530:	64252c73 2d73252c 62202d2d 69625f67     s,%d,%s--- bg_bi
65c07540:	70616d74 666e695f 7369206f 4c554e20     tmap_info is NUL
65c07550:	0a202e4c 0000000a 4f525245 72652852     L. .....ERROR(er
65c07560:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
65c07570:	64252c73 2d73252c 0a202d2d 00000000     s,%d,%s--- .....
65c07580:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
65c07590:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
65c075a0:	63202d2d 65736f6c 70706120 72747320     -- close app str
65c075b0:	20676e69 6f736572 65637275 72726520     ing resource err
65c075c0:	0a21726f 00000000 4f525245 72652852     or!.....ERROR(er
65c075d0:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
65c075e0:	64252c73 2d73252c 63202d2d 65736f6c     s,%d,%s--- close
65c075f0:	6d6f6320 206e6f6d 69727473 7220676e      common string r
65c07600:	756f7365 20656372 6f727265 000a2172     esource error!..
65c07610:	252f7325 73255f73 7274732e 00000000     %s/%s_%s.str....
65c07620:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
65c07630:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
65c07640:	63202d2d 206c6c61 5f697567 635f6d77     -- call gui_wm_c
65c07650:	74616572 69775f65 776f646e 69616620     reate_window fai
65c07660:	0a64656c 00000000 4f525245 72652852     led.....ERROR(er
65c07670:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
65c07680:	64252c73 2d73252c 73202d2d 656e6563     s,%d,%s--- scene
65c07690:	69786520 72652074 21726f72 000a0a20      exit error! ...
65c076a0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
65c076b0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
65c076c0:	63202d2d 74616572 65682065 61626461     -- create headba
65c076d0:	61662072 64656c69 00000a21 4f525245     r failed!...ERRO
65c076e0:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
65c076f0:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
65c07700:	206c6c61 5f697567 61657263 665f6574     all gui_create_f
65c07710:	20746e6f 6c696166 000a6465 4f525245     ont failed..ERRO
65c07720:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
65c07730:	252d6425 64252c73 2d73252c 67202d2d     %d-%s,%d,%s--- g
65c07740:	645f6975 65735f63 65645f74 6c756166     ui_dc_set_defaul
65c07750:	6f665f74 6166746e 66206563 656c6961     t_fontface faile
65c07760:	00000a64 4f525245 72652852 3d6f6e72     d...ERROR(errno=
65c07770:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
65c07780:	2d73252c 63202d2d 74616572 736d2065     ,%s--- create ms
65c07790:	786f6267 69616620 2164656c 0000000a     gbox failed!....
65c077a0:	00000020 a7b6abad 000060b8 2077654e      ........`..New 
65c077b0:	72616559 44207327 00007961 656c6176     Year's Day..vale
65c077c0:	6e69746e 20732765 00796164 656c6156     ntine's day.Vale
65c077d0:	6e69746e 20732765 00796144 69726843     ntine's Day.Chri
65c077e0:	616d7473 61442073 00000079 6c6c6148     stmas Day...Hall
65c077f0:	6565776f 7645206e 00000065 6c6f6f46     oween Eve...Fool
65c07800:	44207327 00007961 f4d1d8d6 0000dabd     's Day..........
65c07810:	efc7d0d6 0000dabd a6cfdfc6 00000000     ................
65c07820:	e7cecbb6 0000dabd dabdbab4 00000000     ................
65c07830:	eeaca4a4 000060b8 69a443a4 00000000     .....`...C.i....
65c07840:	c8a4ddba 000060b8 60b84bac 00000000     .....`...K.`....
65c07850:	a9b5aad4 00000000 f7cab2d6 0000dabd     ................
65c07860:	cbc8e9c7 0000dabd aeb5a5ca 0000dabd     ................
65c07870:	ecc7fab9 0000dabd bbd2c5be c2cacbb0     ................
65c07880:	0000e4b1 fcbea8bd 0000dabd b3b5a8bd     ................
65c07890:	0000dabd afcdf9b6 0000dabd d7c7b8b8     ................
65c078a0:	0000dabd cabcfab9 afb6cdc0 0000dabd     ................
65c078b0:	d7c7b8c4 0000dabd cbc8ded3 0000dabd     ................
65c078c0:	79bceab0 000060b8 40a445a4 c6a84ba4     ...y.`...E.@.K..
65c078d0:	0000dcc5 cfbd74b8 000060b8 78add8ab     .....t...`.....x
65c078e0:	000060b8 d2c4d8ab 000060b8 a3b5e0a8     .`.......`......
65c078f0:	000060b8 cbbff7a4 000060b8 7ea643ab     .`.......`...C.~
65c07900:	000060b8 dabbeab0 cab0d2b3 000060b8     .`...........`..
65c07910:	cbbfc0a5 000060b8 48a44db7 000060b8     .....`...M.H.`..
65c07920:	48a4a1b1 000060b8 b9a5b8a4 00000000     ...H.`..........
65c07930:	6ba4fcb0 000060b8 bfcaa4bb 0000dabd     ...k.`..........
65c07940:	68a440c5 000060b8 a6caccbd 0000dabd     .@.h.`..........
65c07950:	aec5beb8 0000dabd eac4e0c7 0000dabd     ................
65c07960:	76aed0b1 000060b8 48b470a4 00000000     ...v.`...p.H....
65c07970:	4bacdfa5 00000000 68eee5c5 00000000     ...K.......h....
65c07980:	faa94db2 00000000 4caedfa5 00000000     .M.........L....
65c07990:	d8ba7ea8 00000000 bbb470a4 00000000     .~.......p......
65c079a0:	eeacdfa5 00000000 53c5d5a5 00000000     ...........S....
65c079b0:	53c548b4 00000000 56a5dfa5 00000000     .H.S.......V....
65c079c0:	b7b36aa4 00000000 48b46aa4 00000000     .j.......j.H....
65c079d0:	f4a442ab 00000000 c0a44bac 00000000     .B.......K......
65c079e0:	42aba6a8 00000000 a1ba70a4 00000000     ...B.....p......
65c079f0:	dca64cae 00000000 bbb46aa4 00000000     .L.......j......
65c07a00:	bbb442b3 00000000 c0a4eeac 00000000     .B..............
65c07a10:	b0adf7c1 00000000 b7b370a4 00000000     .........p......
65c07a20:	dca656a5 00000000 000051a4 40a451a4     .V.......Q...Q.@
65c07a30:	00000000 47a451a4 00000000 54a451a4     .....Q.G.....Q.T
65c07a40:	00000000 7ca551a4 00000000 ada451a4     .....Q.|.....Q..
65c07a50:	00000000 bba451a4 00000000 43a451a4     .....Q.......Q.C
65c07a60:	00000000 4ba451a4 00000000 45a451a4     .....Q.K.....Q.E
65c07a70:	00000000 51a447a4 00000000 51a447a4     .....G.Q.....G.Q
65c07a80:	000040a4 51a447a4 000047a4 51a447a4     .@...G.Q.G...G.Q
65c07a90:	000054a4 51a447a4 00007ca5 51a447a4     .T...G.Q.|...G.Q
65c07aa0:	0000ada4 51a447a4 0000bba4 51a447a4     .....G.Q.....G.Q
65c07ab0:	000043a4 51a447a4 00004ba4 51a447a4     .C...G.Q.K...G.Q
65c07ac0:	000045a4 51a454a4 00000000 51a454a4     .E...T.Q.....T.Q
65c07ad0:	000040a4 0000bfa5 000056a5 0000bec3     .@.......V......
65c07ae0:	0000abb9 0000fba4 0000eaaa 0000dfa8     ................
65c07af0:	000073c0 000044b3 0000a8b0 0000cfa6     .s...D..........
65c07b00:	000055b5 0000fbc2 0000afaa 0000debd     .U..............
65c07b10:	00006ca4 0000a1a4 000047b1 000066a5     .l.......G...f..
65c07b20:	0000b0a8 000078a4 0000c8a4 0000bca5     .....x..........
65c07b30:	0000d3a5 0000bba8 0000a6a6 0000e8a5     ................
65c07b40:	0000d2a5 000041a4 0000fea4 000042a4     .....A.......B..
65c07b50:	0000b3a5 000076a4 0000b0a9 0000afa8     .....v..........
65c07b60:	0000d0a4 0000d1ac aebaa1d0 00000000     ................
65c07b70:	bab4a2c1 00000000 ddd5aabe 00000000     ................
65c07b80:	f7c3e5c7 00000000 c4cfa2c1 00000000     ................
65c07b90:	d6d6a2c3 00000000 eecaa1d0 00000000     ................
65c07ba0:	efc7a2c1 00000000 b6c2d7b0 00000000     ................
65c07bb0:	b6c2aeba 00000000 acb6a2c1 00000000     ................
65c07bc0:	a9d1f3b4 00000000 aebaf3b4 00000000     ................
65c07bd0:	aecbead3 00000000 d6b7bab4 00000000     ................
65c07be0:	ead3c8b9 00000000 fac2a1d0 00000000     ................
65c07bf0:	c1d6c4cf 00000000 eecaf3b4 00000000     ................
65c07c00:	eecaa6b4 00000000 d6b7efc7 00000000     ................
65c07c10:	b5bdaacb 00000000 a9d1a1d0 00000000     ................
65c07c20:	c1d6acb6 00000000 0000aeca bbd2aeca     ................
65c07c30:	00000000 feb6aeca 00000000 fdc8aeca     ................
65c07c40:	00000000 c4cbaeca 00000000 e5ceaeca     ................
65c07c50:	00000000 f9c1aeca 00000000 dfc6aeca     ................
65c07c60:	00000000 cbb0aeca 00000000 c5beaeca     ................
65c07c70:	00000000 aecafeb6 00000000 aecafeb6     ................
65c07c80:	0000bbd2 aecafeb6 0000feb6 aecafeb6     ................
65c07c90:	0000fdc8 aecafeb6 0000c4cb aecafeb6     ................
65c07ca0:	0000e5ce aecafeb6 0000f9c1 aecafeb6     ................
65c07cb0:	0000dfc6 aecafeb6 0000cbb0 aecafeb6     ................
65c07cc0:	0000c5be aecafdc8 00000000 aecafdc8     ................
65c07cd0:	0000bbd2 0000fdd5 0000acb6 0000b0c0     ................
65c07ce0:	0000f3ca 0000a3c5 0000a2bb 0000c3cd     ................
65c07cf0:	0000fac1 0000dfc9 0000edc2 0000f2d1     ................
65c07d00:	0000efba 0000a6bc 0000b7b9 0000edd6     ................
65c07d10:	0000d3d7 0000f3b3 0000fad2 0000aec3     ................
65c07d20:	0000bdb3 0000c8cb 0000e7ce 0000b4ce     ................
65c07d30:	0000eac9 0000cfd3 0000e7d0 0000a5ba     ................
65c07d40:	0000d7bc 0000d2d2 0000fbb1 0000a1b6     ................
65c07d50:	0000ecce 0000babc 0000fdb8 0000c1d0     ................
65c07d60:	0000c9c8 0000efb9 252f6425 64252f64     ........%d/%d/%d
65c07d70:	00000000 73257325 29732528 7325eac4     ....%s%s(%s)..%s
65c07d80:	7325c2d4 00000000 73257325 29732528     ..%s....%s%s(%s)
65c07d90:	73257ea6 7325eba4 00000000 73257325     .~%s..%s....%s%s
65c07da0:	29732528 7325eac4 7325c2d4 73252020     (%s)..%s..%s  %s
65c07db0:	00000000 73257325 29732528 73257ea6     ....%s%s(%s).~%s
65c07dc0:	7325eba4 73252020 00000000 73257325     ..%s  %s....%s%s
65c07dd0:	29732528 7325eac4 7325c2d4 25202020     (%s)..%s..%s   %
65c07de0:	00000073 73257325 29732528 73257ea6     s...%s%s(%s).~%s
65c07df0:	7325eba4 25202020 00000073 6362696c     ..%s   %s...libc
65c07e00:	2e73665f 00006f73 6362696c 2e73665f     _fs.so..libc_fs.
65c07e10:	6f206f73 206e6570 6f727265 00000a72     so open error...
65c07e20:	6f727265 25202172 64252c73 b7dece3a     error! %s,%d:...
65c07e30:	b5d2d5a8 697028bd 253d3d64 c4b52964     .....(pid==%d)..
65c07e40:	ccb3f8bd b9b9e1bd 000ae5cc 6f727265     ............erro
65c07e50:	25202172 64252c73 b3f8bd3a bdb4b4cc     r! %s,%d:.......
65c07e60:	b0a7caa8 727265dc 253d6f6e 00000a64     .....errno=%d...
65c07e70:	6f727265 25202172 64252c73 b4d1d23a     error! %s,%d:...
65c07e80:	cfbdb5ef d6b3cdb5 b5d6b3a7 b4eed7c4     ................
65c07e90:	b3f8bdf3 0afdcacc 00000000 33323130     ............0123
65c07ea0:	37363534 62613938 66656463 6a696867     456789abcdefghij
65c07eb0:	6e6d6c6b 7271706f 76757473 7a797877     klmnopqrstuvwxyz
65c07ec0:	00000000 33323130 37363534 42413938     ....0123456789AB
65c07ed0:	46454443 4a494847 4e4d4c4b 5251504f     CDEFGHIJKLMNOPQR
65c07ee0:	56555453 5a595857 00000000 4c554e3c     STUVWXYZ....<NUL
65c07ef0:	                                         L>.

Disassembly of section .fini:

65c07ef4 <_fini>:
65c07ef4:	27bdffe0 	addiu	sp,sp,-32
65c07ef8:	afbf0014 	sw	ra,20(sp)
65c07efc:	0d70162f 	jal	65c058bc <__do_global_dtors_aux>
65c07f00:	00000000 	nop
65c07f04:	8fbf0014 	lw	ra,20(sp)
65c07f08:	27bd0020 	addiu	sp,sp,32
65c07f0c:	03e00008 	jr	ra
65c07f10:	00000000 	nop
