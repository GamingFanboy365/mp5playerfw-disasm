# rtc.ko
# sha256 d0f1731f18b0481880ee15c3f472c5d4b2a4af26fe6801e9350271e3e32a6eec
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0xd7000da8
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         00000da6  d7000000  d7000000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .init         00000068  d7000da8  d7000da8  00000e1c  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000034  d7000e10  d7000e10  00000e84  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 __ksymtab_strings 00000068  d7000e44  d7000e44  00000eb8  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   4 __ksymtab     00000030  d7000eac  d7000eac  00000f20  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   5 .data         00000040  d7001000  d7001000  00000f50  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .gnu.linkonce.this_module 0000008c  d7001040  d7001040  00000f90  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   7 .bss          0000002c  d70010cc  d70010cc  0000101c  2**2
#                   ALLOC
#   8 .reginfo      00000018  00000000  00000000  0000101c  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   9 .pdr          000004c0  00000000  00000000  00001034  2**2
#                   CONTENTS, READONLY
#  10 .mdebug.abi32 00000000  00000000  00000000  000014f4  2**0
#                   CONTENTS, READONLY
#  11 .debug_abbrev 000007bb  00000000  00000000  000014f4  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_info   0000237e  00000000  00000000  00001caf  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_line   00000699  00000000  00000000  0000402d  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_frame  000002f4  00000000  00000000  000046c8  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_pubnames 0000037f  00000000  00000000  000049bc  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .debug_aranges 00000090  00000000  00000000  00004d3b  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  17 .debug_ranges 000000a0  00000000  00000000  00004dcb  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  18 .debug_str    00000af1  00000000  00000000  00004e6b  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  19 .comment      00000102  00000000  00000000  0000595c  2**0
#                   CONTENTS, READONLY



Disassembly of section .text:

d7000000 <is_date_hw_valid>:
d7000000:	27bdffe8 	addiu	sp,sp,-24
d7000004:	afb00010 	sw	s0,16(sp)
d7000008:	afbf0014 	sw	ra,20(sp)
d700000c:	00808021 	move	s0,a0
d7000010:	8c840000 	lw	a0,0(a0)
d7000014:	240507b2 	li	a1,1970
d7000018:	0dc001a4 	jal	d7000690 <int_arg_is_valid>
d700001c:	2406083e 	li	a2,2110
d7000020:	24050001 	li	a1,1
d7000024:	2406000c 	li	a2,12
d7000028:	0440000c 	bltz	v0,d700005c <is_date_hw_valid+0x5c>
d700002c:	2403ffea 	li	v1,-22
d7000030:	0dc001a4 	jal	d7000690 <int_arg_is_valid>
d7000034:	8e040004 	lw	a0,4(s0)
d7000038:	24050001 	li	a1,1
d700003c:	2406001f 	li	a2,31
d7000040:	04400006 	bltz	v0,d700005c <is_date_hw_valid+0x5c>
d7000044:	2403ffea 	li	v1,-22
d7000048:	0dc001a4 	jal	d7000690 <int_arg_is_valid>
d700004c:	8e040008 	lw	a0,8(s0)
d7000050:	28420000 	slti	v0,v0,0
d7000054:	2403ffea 	li	v1,-22
d7000058:	0002180a 	movz	v1,zero,v0
d700005c:	8fbf0014 	lw	ra,20(sp)
d7000060:	8fb00010 	lw	s0,16(sp)
d7000064:	00601021 	move	v0,v1
d7000068:	03e00008 	jr	ra
d700006c:	27bd0018 	addiu	sp,sp,24

d7000070 <rtc_set_date_time_hw>:
d7000070:	8cab0000 	lw	t3,0(a1)
d7000074:	3c0f51eb 	lui	t7,0x51eb
d7000078:	35ee851f 	ori	t6,t7,0x851f
d700007c:	016e0018 	mult	t3,t6
d7000080:	000b47c3 	sra	t0,t3,0x1f
d7000084:	00006810 	mfhi	t5
d7000088:	240c0064 	li	t4,100
d700008c:	000d3143 	sra	a2,t5,0x5
d7000090:	00c8c023 	subu	t8,a2,t0
d7000094:	730c4802 	mul	t1,t8,t4
d7000098:	8c870000 	lw	a3,0(a0)
d700009c:	8c990004 	lw	t9,4(a0)
d70000a0:	01691823 	subu	v1,t3,t1
d70000a4:	8cad0004 	lw	t5,4(a1)
d70000a8:	00035400 	sll	t2,v1,0x10
d70000ac:	00077400 	sll	t6,a3,0x10
d70000b0:	00197a00 	sll	t7,t9,0x8
d70000b4:	00181600 	sll	v0,t8,0x18
d70000b8:	8c8c0008 	lw	t4,8(a0)
d70000bc:	8cab000c 	lw	t3,12(a1)
d70000c0:	004a3021 	addu	a2,v0,t2
d70000c4:	000d4200 	sll	t0,t5,0x8
d70000c8:	01cf4821 	addu	t1,t6,t7
d70000cc:	8ca30008 	lw	v1,8(a1)
d70000d0:	00c83821 	addu	a3,a2,t0
d70000d4:	012cc021 	addu	t8,t1,t4
d70000d8:	000bce00 	sll	t9,t3,0x18
d70000dc:	00e33021 	addu	a2,a3,v1
d70000e0:	03194025 	or	t0,t8,t9
d70000e4:	41786000 	di	t8
d70000e8:	000000c0 	ehb
d70000ec:	3c0bb001 	lui	t3,0xb001
d70000f0:	35798000 	ori	t9,t3,0x8000
d70000f4:	8f220000 	lw	v0,0(t9)
d70000f8:	240af7ef 	li	t2,-2065
d70000fc:	004a7824 	and	t7,v0,t2
d7000100:	af2f0000 	sw	t7,0(t9)
d7000104:	8f2d0000 	lw	t5,0(t9)
d7000108:	240effef 	li	t6,-17
d700010c:	01ae6024 	and	t4,t5,t6
d7000110:	35830800 	ori	v1,t4,0x800
d7000114:	356a8014 	ori	t2,t3,0x8014
d7000118:	35678018 	ori	a3,t3,0x8018
d700011c:	af230000 	sw	v1,0(t9)
d7000120:	ace60000 	sw	a2,0(a3)
d7000124:	ad480000 	sw	t0,0(t2)
d7000128:	8f220000 	lw	v0,0(t9)
d700012c:	34490810 	ori	t1,v0,0x810
d7000130:	af290000 	sw	t1,0(t9)
d7000134:	40016000 	mfc0	at,c0_status
d7000138:	7f010004 	ins	at,t8,0x0,0x1
d700013c:	40816000 	mtc0	at,c0_status
d7000140:	000000c0 	ehb
d7000144:	41696000 	di	t1
d7000148:	000000c0 	ehb
d700014c:	3c0dd700 	lui	t5,0xd700
d7000150:	8c8f0008 	lw	t7,8(a0)
d7000154:	8c8e0000 	lw	t6,0(a0)
d7000158:	8c8c0004 	lw	t4,4(a0)
d700015c:	25ab10e0 	addiu	t3,t5,4320
d7000160:	ad6f0008 	sw	t7,8(t3)
d7000164:	adae10e0 	sw	t6,4320(t5)
d7000168:	ad6c0004 	sw	t4,4(t3)
d700016c:	8ca40010 	lw	a0,16(a1)
d7000170:	8ca60000 	lw	a2,0(a1)
d7000174:	8ca70004 	lw	a3,4(a1)
d7000178:	8ca80008 	lw	t0,8(a1)
d700017c:	8caa000c 	lw	t2,12(a1)
d7000180:	3c03d700 	lui	v1,0xd700
d7000184:	246210cc 	addiu	v0,v1,4300
d7000188:	ac440010 	sw	a0,16(v0)
d700018c:	ac6610cc 	sw	a2,4300(v1)
d7000190:	ac470004 	sw	a3,4(v0)
d7000194:	ac480008 	sw	t0,8(v0)
d7000198:	ac4a000c 	sw	t2,12(v0)
d700019c:	40016000 	mfc0	at,c0_status
d70001a0:	7d210004 	ins	at,t1,0x0,0x1
d70001a4:	40816000 	mtc0	at,c0_status
d70001a8:	000000c0 	ehb
d70001ac:	03e00008 	jr	ra
d70001b0:	00001021 	move	v0,zero

d70001b4 <sync_date_time>:
d70001b4:	3c04d700 	lui	a0,0xd700
d70001b8:	3c05d700 	lui	a1,0xd700
d70001bc:	248410e0 	addiu	a0,a0,4320
d70001c0:	09c0001c 	j	d7000070 <rtc_set_date_time_hw>
d70001c4:	24a510cc 	addiu	a1,a1,4300

d70001c8 <rtc_get_date_time_hw>:
d70001c8:	27bdffd8 	addiu	sp,sp,-40
d70001cc:	3c0db001 	lui	t5,0xb001
d70001d0:	afbf0024 	sw	ra,36(sp)
d70001d4:	afb20020 	sw	s2,32(sp)
d70001d8:	afb1001c 	sw	s1,28(sp)
d70001dc:	afb00018 	sw	s0,24(sp)
d70001e0:	35ac8018 	ori	t4,t5,0x8018
d70001e4:	35ab8014 	ori	t3,t5,0x8014
d70001e8:	8d8d0000 	lw	t5,0(t4)
d70001ec:	8d980000 	lw	t8,0(t4)
d70001f0:	8d870000 	lw	a3,0(t4)
d70001f4:	01b85026 	xor	t2,t5,t8
d70001f8:	01a71826 	xor	v1,t5,a3
d70001fc:	0003402b 	sltu	t0,zero,v1
d7000200:	000a302b 	sltu	a2,zero,t2
d7000204:	0106c824 	and	t9,t0,a2
d7000208:	8d6c0000 	lw	t4,0(t3)
d700020c:	0319680b 	movn	t5,t8,t9
d7000210:	8d6f0000 	lw	t7,0(t3)
d7000214:	8d620000 	lw	v0,0(t3)
d7000218:	7dae3600 	ext	t6,t5,0x18,0x7
d700021c:	240b0064 	li	t3,100
d7000220:	01824826 	xor	t1,t4,v0
d7000224:	018ff826 	xor	ra,t4,t7
d7000228:	71cb3802 	mul	a3,t6,t3
d700022c:	0009882b 	sltu	s1,zero,t1
d7000230:	001f902b 	sltu	s2,zero,ra
d7000234:	02328024 	and	s0,s1,s2
d7000238:	01f0600b 	movn	t4,t7,s0
d700023c:	7daa3400 	ext	t2,t5,0x10,0x7
d7000240:	00a08021 	move	s0,a1
d7000244:	00808821 	move	s1,a0
d7000248:	00ea1821 	addu	v1,a3,t2
d700024c:	7d842400 	ext	a0,t4,0x10,0x5
d7000250:	31a5001f 	andi	a1,t5,0x1f
d7000254:	3186003f 	andi	a2,t4,0x3f
d7000258:	7da81a00 	ext	t0,t5,0x8,0x4
d700025c:	7d821600 	ext	v0,t4,0x18,0x3
d7000260:	7d892a00 	ext	t1,t4,0x8,0x6
d7000264:	ae030000 	sw	v1,0(s0)
d7000268:	ae080004 	sw	t0,4(s0)
d700026c:	ae050008 	sw	a1,8(s0)
d7000270:	ae02000c 	sw	v0,12(s0)
d7000274:	ae240000 	sw	a0,0(s1)
d7000278:	ae290004 	sw	t1,4(s1)
d700027c:	ae260008 	sw	a2,8(s1)
d7000280:	02002021 	move	a0,s0
d7000284:	0dc00000 	jal	d7000000 <is_date_hw_valid>
d7000288:	3c12d700 	lui	s2,0xd700
d700028c:	04400009 	bltz	v0,d70002b4 <rtc_get_date_time_hw+0xec>
d7000290:	3c0dd700 	lui	t5,0xd700
d7000294:	ada010ec 	sw	zero,4332(t5)
d7000298:	8fbf0024 	lw	ra,36(sp)
d700029c:	8fb20020 	lw	s2,32(sp)
d70002a0:	8fb1001c 	lw	s1,28(sp)
d70002a4:	8fb00018 	lw	s0,24(sp)
d70002a8:	00001021 	move	v0,zero
d70002ac:	03e00008 	jr	ra
d70002b0:	27bd0028 	addiu	sp,sp,40
d70002b4:	8e4510ec 	lw	a1,4332(s2)
d70002b8:	28a40064 	slti	a0,a1,100
d70002bc:	10800023 	beqz	a0,d700034c <rtc_get_date_time_hw+0x184>
d70002c0:	24a30001 	addiu	v1,a1,1
d70002c4:	ae4310ec 	sw	v1,4332(s2)
d70002c8:	416e6000 	di	t6
d70002cc:	000000c0 	ehb
d70002d0:	3c02d700 	lui	v0,0xd700
d70002d4:	244310e0 	addiu	v1,v0,4320
d70002d8:	8c6a0008 	lw	t2,8(v1)
d70002dc:	8c4610e0 	lw	a2,4320(v0)
d70002e0:	8c680004 	lw	t0,4(v1)
d70002e4:	3c09d700 	lui	t1,0xd700
d70002e8:	ae2a0008 	sw	t2,8(s1)
d70002ec:	ae260000 	sw	a2,0(s1)
d70002f0:	ae280004 	sw	t0,4(s1)
d70002f4:	253f10cc 	addiu	ra,t1,4300
d70002f8:	8ff90010 	lw	t9,16(ra)
d70002fc:	8d3810cc 	lw	t8,4300(t1)
d7000300:	8ff20004 	lw	s2,4(ra)
d7000304:	8ff10008 	lw	s1,8(ra)
d7000308:	8fef000c 	lw	t7,12(ra)
d700030c:	ae190010 	sw	t9,16(s0)
d7000310:	ae180000 	sw	t8,0(s0)
d7000314:	ae120004 	sw	s2,4(s0)
d7000318:	ae110008 	sw	s1,8(s0)
d700031c:	ae0f000c 	sw	t7,12(s0)
d7000320:	40016000 	mfc0	at,c0_status
d7000324:	7dc10004 	ins	at,t6,0x0,0x1
d7000328:	40816000 	mtc0	at,c0_status
d700032c:	000000c0 	ehb
d7000330:	8fbf0024 	lw	ra,36(sp)
d7000334:	8fb20020 	lw	s2,32(sp)
d7000338:	8fb1001c 	lw	s1,28(sp)
d700033c:	8fb00018 	lw	s0,24(sp)
d7000340:	00001021 	move	v0,zero
d7000344:	03e00008 	jr	ra
d7000348:	27bd0028 	addiu	sp,sp,40
d700034c:	0dc0006d 	jal	d70001b4 <sync_date_time>
d7000350:	00000000 	nop
d7000354:	8e5010ec 	lw	s0,4332(s2)
d7000358:	3c0cd700 	lui	t4,0xd700
d700035c:	3c0bd700 	lui	t3,0xd700
d7000360:	3c07d700 	lui	a3,0xd700
d7000364:	25840bd8 	addiu	a0,t4,3032
d7000368:	25650c14 	addiu	a1,t3,3092
d700036c:	24e70b3c 	addiu	a3,a3,2876
d7000370:	240600ba 	li	a2,186
d7000374:	0dc002cc 	jal	d7000b30 <printk>
d7000378:	afb00010 	sw	s0,16(sp)
d700037c:	1000ffc6 	b	d7000298 <rtc_get_date_time_hw+0xd0>
d7000380:	ae4010ec 	sw	zero,4332(s2)

d7000384 <rtc_sync_time_hw>:
d7000384:	27bdffd0 	addiu	sp,sp,-48
d7000388:	afbf0028 	sw	ra,40(sp)
d700038c:	3c1fb001 	lui	ra,0xb001
d7000390:	37f98018 	ori	t9,ra,0x8018
d7000394:	8f270000 	lw	a3,0(t9)
d7000398:	8f2a0000 	lw	t2,0(t9)
d700039c:	8f380000 	lw	t8,0(t9)
d70003a0:	00ea7026 	xor	t6,a3,t2
d70003a4:	00f87826 	xor	t7,a3,t8
d70003a8:	000f602b 	sltu	t4,zero,t7
d70003ac:	000e682b 	sltu	t5,zero,t6
d70003b0:	018d5824 	and	t3,t4,t5
d70003b4:	014b380b 	movn	a3,t2,t3
d70003b8:	7ce93600 	ext	t1,a3,0x18,0x7
d70003bc:	24020064 	li	v0,100
d70003c0:	71224002 	mul	t0,t1,v0
d70003c4:	7ce43400 	ext	a0,a3,0x10,0x7
d70003c8:	01041821 	addu	v1,t0,a0
d70003cc:	30e6001f 	andi	a2,a3,0x1f
d70003d0:	7ce51a00 	ext	a1,a3,0x8,0x4
d70003d4:	27a40010 	addiu	a0,sp,16
d70003d8:	afa30010 	sw	v1,16(sp)
d70003dc:	afa50014 	sw	a1,20(sp)
d70003e0:	0dc00000 	jal	d7000000 <is_date_hw_valid>
d70003e4:	afa60018 	sw	a2,24(sp)
d70003e8:	04400003 	bltz	v0,d70003f8 <rtc_sync_time_hw+0x74>
d70003ec:	8fbf0028 	lw	ra,40(sp)
d70003f0:	03e00008 	jr	ra
d70003f4:	27bd0030 	addiu	sp,sp,48
d70003f8:	0dc0006d 	jal	d70001b4 <sync_date_time>
d70003fc:	00000000 	nop
d7000400:	0dc002bd 	jal	d7000af4 <os_time_dly>
d7000404:	24040064 	li	a0,100
d7000408:	8fbf0028 	lw	ra,40(sp)
d700040c:	03e00008 	jr	ra
d7000410:	27bd0030 	addiu	sp,sp,48

d7000414 <rtc_init_hw>:
d7000414:	03e00008 	jr	ra
d7000418:	00001021 	move	v0,zero

d700041c <rtc_exit_hw>:
d700041c:	03e00008 	jr	ra
d7000420:	00000000 	nop

d7000424 <rtc_is_poweron_initial_hw>:
d7000424:	3c05b000 	lui	a1,0xb000
d7000428:	34a20020 	ori	v0,a1,0x20
d700042c:	8c440000 	lw	a0,0(v0)
d7000430:	2402ffff 	li	v0,-1
d7000434:	30831000 	andi	v1,a0,0x1000
d7000438:	03e00008 	jr	ra
d700043c:	0003100b 	movn	v0,zero,v1

d7000440 <rtc_reset_hw>:
d7000440:	3c02b000 	lui	v0,0xb000
d7000444:	34440020 	ori	a0,v0,0x20
d7000448:	8c850000 	lw	a1,0(a0)
d700044c:	00001021 	move	v0,zero
d7000450:	34a31000 	ori	v1,a1,0x1000
d7000454:	ac830000 	sw	v1,0(a0)
d7000458:	03e00008 	jr	ra
d700045c:	00000000 	nop

d7000460 <rtc_change_to_stdsec>:
d7000460:	2ca30001 	sltiu	v1,a1,1
d7000464:	2c860001 	sltiu	a2,a0,1
d7000468:	00c31025 	or	v0,a2,v1
d700046c:	1440002d 	bnez	v0,d7000524 <rtc_change_to_stdsec+0xc4>
d7000470:	2403ffea 	li	v1,-22
d7000474:	8ca30004 	lw	v1,4(a1)
d7000478:	8ca80008 	lw	t0,8(a1)
d700047c:	246cfffe 	addiu	t4,v1,-2
d7000480:	8c8b0008 	lw	t3,8(a0)
d7000484:	8ca70000 	lw	a3,0(a1)
d7000488:	8c890000 	lw	t1,0(a0)
d700048c:	19800027 	blez	t4,d700052c <rtc_change_to_stdsec+0xcc>
d7000490:	8c8a0004 	lw	t2,4(a0)
d7000494:	2418016f 	li	t8,367
d7000498:	70782802 	mul	a1,v1,t8
d700049c:	3c0f51eb 	lui	t7,0x51eb
d70004a0:	35ee851f 	ori	t6,t7,0x851f
d70004a4:	00ee0019 	multu	a3,t6
d70004a8:	3c04aaaa 	lui	a0,0xaaaa
d70004ac:	348daaab 	ori	t5,a0,0xaaab
d70004b0:	00006010 	mfhi	t4
d70004b4:	00ad0019 	multu	a1,t5
d70004b8:	00071882 	srl	v1,a3,0x2
d70004bc:	000c3142 	srl	a2,t4,0x5
d70004c0:	0000c010 	mfhi	t8
d70004c4:	0066c823 	subu	t9,v1,a2
d70004c8:	000c11c2 	srl	v0,t4,0x7
d70004cc:	03227021 	addu	t6,t9,v0
d70004d0:	001878c2 	srl	t7,t8,0x3
d70004d4:	01cf2021 	addu	a0,t6,t7
d70004d8:	240d016d 	li	t5,365
d70004dc:	00882821 	addu	a1,a0,t0
d70004e0:	70ed4002 	mul	t0,a3,t5
d70004e4:	3c0786b1 	lui	a3,0x86b1
d70004e8:	01051821 	addu	v1,t0,a1
d70004ec:	00036040 	sll	t4,v1,0x1
d70004f0:	01833021 	addu	a2,t4,v1
d70004f4:	000610c0 	sll	v0,a2,0x3
d70004f8:	0049c821 	addu	t9,v0,t1
d70004fc:	0019c100 	sll	t8,t9,0x4
d7000500:	03197823 	subu	t7,t8,t9
d7000504:	000f7080 	sll	t6,t7,0x2
d7000508:	01ca6821 	addu	t5,t6,t2
d700050c:	000d5100 	sll	t2,t5,0x4
d7000510:	014d4823 	subu	t1,t2,t5
d7000514:	00094080 	sll	t0,t1,0x2
d7000518:	010b2021 	addu	a0,t0,t3
d700051c:	34e5bf80 	ori	a1,a3,0xbf80
d7000520:	00851821 	addu	v1,a0,a1
d7000524:	03e00008 	jr	ra
d7000528:	00601021 	move	v0,v1
d700052c:	24e7ffff 	addiu	a3,a3,-1
d7000530:	1000ffd8 	b	d7000494 <rtc_change_to_stdsec+0x34>
d7000534:	2463000c 	addiu	v1,v1,12

d7000538 <tm_change_timoff>:
d7000538:	03e00008 	jr	ra
d700053c:	00001021 	move	v0,zero

d7000540 <rtc_set_drm_dateandtime>:
d7000540:	03e00008 	jr	ra
d7000544:	00001021 	move	v0,zero

d7000548 <rtc_get_drm_dateandtime>:
d7000548:	03e00008 	jr	ra
d700054c:	00001021 	move	v0,zero

d7000550 <rtc_open>:
d7000550:	03e00008 	jr	ra
d7000554:	00001021 	move	v0,zero

d7000558 <rtc_release>:
d7000558:	03e00008 	jr	ra
d700055c:	00001021 	move	v0,zero

d7000560 <rtc_ioctl>:
d7000560:	27bdffe0 	addiu	sp,sp,-32
d7000564:	2cc20009 	sltiu	v0,a2,9
d7000568:	afb10014 	sw	s1,20(sp)
d700056c:	afb00010 	sw	s0,16(sp)
d7000570:	afbf0018 	sw	ra,24(sp)
d7000574:	00e08821 	move	s1,a3
d7000578:	10400008 	beqz	v0,d700059c <rtc_ioctl+0x3c>
d700057c:	00008021 	move	s0,zero
d7000580:	00063880 	sll	a3,a2,0x2
d7000584:	3c06d700 	lui	a2,0xd700
d7000588:	24c30b54 	addiu	v1,a2,2900
d700058c:	00e32821 	addu	a1,a3,v1
d7000590:	8ca40000 	lw	a0,0(a1)
d7000594:	00800008 	jr	a0
d7000598:	00000000 	nop
d700059c:	2410ffff 	li	s0,-1
d70005a0:	02001021 	move	v0,s0
d70005a4:	8fbf0018 	lw	ra,24(sp)
d70005a8:	8fb10014 	lw	s1,20(sp)
d70005ac:	8fb00010 	lw	s0,16(sp)
d70005b0:	03e00008 	jr	ra
d70005b4:	27bd0020 	addiu	sp,sp,32
d70005b8:	0dc00272 	jal	d70009c8 <rtc_reset>
d70005bc:	02202021 	move	a0,s1
d70005c0:	00408021 	move	s0,v0
d70005c4:	02001021 	move	v0,s0
d70005c8:	8fbf0018 	lw	ra,24(sp)
d70005cc:	8fb10014 	lw	s1,20(sp)
d70005d0:	8fb00010 	lw	s0,16(sp)
d70005d4:	03e00008 	jr	ra
d70005d8:	27bd0020 	addiu	sp,sp,32
d70005dc:	1220fff0 	beqz	s1,d70005a0 <rtc_ioctl+0x40>
d70005e0:	2410ffea 	li	s0,-22
d70005e4:	02202821 	move	a1,s1
d70005e8:	0dc0021b 	jal	d700086c <rtc_get_dateandtime>
d70005ec:	26240014 	addiu	a0,s1,20
d70005f0:	1000fff4 	b	d70005c4 <rtc_ioctl+0x64>
d70005f4:	00408021 	move	s0,v0
d70005f8:	1220ffe9 	beqz	s1,d70005a0 <rtc_ioctl+0x40>
d70005fc:	2410ffea 	li	s0,-22
d7000600:	02202821 	move	a1,s1
d7000604:	0dc00152 	jal	d7000548 <rtc_get_drm_dateandtime>
d7000608:	26240014 	addiu	a0,s1,20
d700060c:	1000ffed 	b	d70005c4 <rtc_ioctl+0x64>
d7000610:	00408021 	move	s0,v0
d7000614:	1220ffe2 	beqz	s1,d70005a0 <rtc_ioctl+0x40>
d7000618:	2410ffea 	li	s0,-22
d700061c:	02202821 	move	a1,s1
d7000620:	0dc00150 	jal	d7000540 <rtc_set_drm_dateandtime>
d7000624:	26240014 	addiu	a0,s1,20
d7000628:	1000ffe6 	b	d70005c4 <rtc_ioctl+0x64>
d700062c:	00408021 	move	s0,v0
d7000630:	1620000b 	bnez	s1,d7000660 <rtc_ioctl+0x100>
d7000634:	26240014 	addiu	a0,s1,20
d7000638:	1000ffd9 	b	d70005a0 <rtc_ioctl+0x40>
d700063c:	2410ffea 	li	s0,-22
d7000640:	0dc0022f 	jal	d70008bc <rtc_set_dateandtime>
d7000644:	02202021 	move	a0,s1
d7000648:	1000ffde 	b	d70005c4 <rtc_ioctl+0x64>
d700064c:	00408021 	move	s0,v0
d7000650:	0dc00270 	jal	d70009c0 <rtc_is_poweron_initial>
d7000654:	00000000 	nop
d7000658:	1000ffda 	b	d70005c4 <rtc_ioctl+0x64>
d700065c:	00408021 	move	s0,v0
d7000660:	0dc00118 	jal	d7000460 <rtc_change_to_stdsec>
d7000664:	02202821 	move	a1,s1
d7000668:	1000ffcd 	b	d70005a0 <rtc_ioctl+0x40>
d700066c:	ae220020 	sw	v0,32(s1)

d7000670 <rtc_shutdown>:
d7000670:	3c04d700 	lui	a0,0xd700
d7000674:	27bdffe8 	addiu	sp,sp,-24
d7000678:	afbf0010 	sw	ra,16(sp)
d700067c:	0dc002cc 	jal	d7000b30 <printk>
d7000680:	24840c44 	addiu	a0,a0,3140
d7000684:	8fbf0010 	lw	ra,16(sp)
d7000688:	09c000e1 	j	d7000384 <rtc_sync_time_hw>
d700068c:	27bd0018 	addiu	sp,sp,24

d7000690 <int_arg_is_valid>:
d7000690:	00c4302a 	slt	a2,a2,a0
d7000694:	2402ffff 	li	v0,-1
d7000698:	14c00002 	bnez	a2,d70006a4 <int_arg_is_valid+0x14>
d700069c:	0085202a 	slt	a0,a0,a1
d70006a0:	0004100a 	movz	v0,zero,a0
d70006a4:	03e00008 	jr	ra
d70006a8:	00000000 	nop

d70006ac <is_time_valid>:
d70006ac:	27bdffe8 	addiu	sp,sp,-24
d70006b0:	afb00010 	sw	s0,16(sp)
d70006b4:	afbf0014 	sw	ra,20(sp)
d70006b8:	00808021 	move	s0,a0
d70006bc:	8c840000 	lw	a0,0(a0)
d70006c0:	00002821 	move	a1,zero
d70006c4:	0dc001a4 	jal	d7000690 <int_arg_is_valid>
d70006c8:	24060017 	li	a2,23
d70006cc:	00002821 	move	a1,zero
d70006d0:	2406003b 	li	a2,59
d70006d4:	0440000c 	bltz	v0,d7000708 <is_time_valid+0x5c>
d70006d8:	2403ffea 	li	v1,-22
d70006dc:	0dc001a4 	jal	d7000690 <int_arg_is_valid>
d70006e0:	8e040004 	lw	a0,4(s0)
d70006e4:	00002821 	move	a1,zero
d70006e8:	2406003b 	li	a2,59
d70006ec:	04400006 	bltz	v0,d7000708 <is_time_valid+0x5c>
d70006f0:	2403ffea 	li	v1,-22
d70006f4:	0dc001a4 	jal	d7000690 <int_arg_is_valid>
d70006f8:	8e040008 	lw	a0,8(s0)
d70006fc:	28420000 	slti	v0,v0,0
d7000700:	2403ffea 	li	v1,-22
d7000704:	0002180a 	movz	v1,zero,v0
d7000708:	8fbf0014 	lw	ra,20(sp)
d700070c:	8fb00010 	lw	s0,16(sp)
d7000710:	00601021 	move	v0,v1
d7000714:	03e00008 	jr	ra
d7000718:	27bd0018 	addiu	sp,sp,24

d700071c <is_date_valid>:
d700071c:	27bdffe8 	addiu	sp,sp,-24
d7000720:	afb00010 	sw	s0,16(sp)
d7000724:	afbf0014 	sw	ra,20(sp)
d7000728:	00808021 	move	s0,a0
d700072c:	8c840000 	lw	a0,0(a0)
d7000730:	240507b2 	li	a1,1970
d7000734:	0dc001a4 	jal	d7000690 <int_arg_is_valid>
d7000738:	24060834 	li	a2,2100
d700073c:	24050001 	li	a1,1
d7000740:	2406000c 	li	a2,12
d7000744:	0440000c 	bltz	v0,d7000778 <is_date_valid+0x5c>
d7000748:	2403ffea 	li	v1,-22
d700074c:	0dc001a4 	jal	d7000690 <int_arg_is_valid>
d7000750:	8e040004 	lw	a0,4(s0)
d7000754:	24050001 	li	a1,1
d7000758:	2406001f 	li	a2,31
d700075c:	04400006 	bltz	v0,d7000778 <is_date_valid+0x5c>
d7000760:	2403ffea 	li	v1,-22
d7000764:	0dc001a4 	jal	d7000690 <int_arg_is_valid>
d7000768:	8e040008 	lw	a0,8(s0)
d700076c:	28420000 	slti	v0,v0,0
d7000770:	2403ffea 	li	v1,-22
d7000774:	0002180a 	movz	v1,zero,v0
d7000778:	8fbf0014 	lw	ra,20(sp)
d700077c:	8fb00010 	lw	s0,16(sp)
d7000780:	00601021 	move	v0,v1
d7000784:	03e00008 	jr	ra
d7000788:	27bd0018 	addiu	sp,sp,24

d700078c <rtc_set_time>:
d700078c:	3c04d700 	lui	a0,0xd700
d7000790:	3c05d700 	lui	a1,0xd700
d7000794:	3c07d700 	lui	a3,0xd700
d7000798:	27bdffe8 	addiu	sp,sp,-24
d700079c:	24840c74 	addiu	a0,a0,3188
d70007a0:	24a50cc0 	addiu	a1,a1,3264
d70007a4:	24e70b78 	addiu	a3,a3,2936
d70007a8:	afbf0010 	sw	ra,16(sp)
d70007ac:	0dc002cc 	jal	d7000b30 <printk>
d70007b0:	24060085 	li	a2,133
d70007b4:	8fbf0010 	lw	ra,16(sp)
d70007b8:	2402ffea 	li	v0,-22
d70007bc:	03e00008 	jr	ra
d70007c0:	27bd0018 	addiu	sp,sp,24

d70007c4 <rtc_set_date>:
d70007c4:	3c04d700 	lui	a0,0xd700
d70007c8:	3c05d700 	lui	a1,0xd700
d70007cc:	3c07d700 	lui	a3,0xd700
d70007d0:	27bdffe8 	addiu	sp,sp,-24
d70007d4:	24840c74 	addiu	a0,a0,3188
d70007d8:	24a50cc0 	addiu	a1,a1,3264
d70007dc:	24e70b88 	addiu	a3,a3,2952
d70007e0:	afbf0010 	sw	ra,16(sp)
d70007e4:	0dc002cc 	jal	d7000b30 <printk>
d70007e8:	24060094 	li	a2,148
d70007ec:	8fbf0010 	lw	ra,16(sp)
d70007f0:	2402ffea 	li	v0,-22
d70007f4:	03e00008 	jr	ra
d70007f8:	27bd0018 	addiu	sp,sp,24

d70007fc <rtc_get_time>:
d70007fc:	3c04d700 	lui	a0,0xd700
d7000800:	3c05d700 	lui	a1,0xd700
d7000804:	3c07d700 	lui	a3,0xd700
d7000808:	27bdffe8 	addiu	sp,sp,-24
d700080c:	24840ccc 	addiu	a0,a0,3276
d7000810:	24a50cc0 	addiu	a1,a1,3264
d7000814:	24e70b98 	addiu	a3,a3,2968
d7000818:	afbf0010 	sw	ra,16(sp)
d700081c:	0dc002cc 	jal	d7000b30 <printk>
d7000820:	240600ea 	li	a2,234
d7000824:	8fbf0010 	lw	ra,16(sp)
d7000828:	2402ffea 	li	v0,-22
d700082c:	03e00008 	jr	ra
d7000830:	27bd0018 	addiu	sp,sp,24

d7000834 <rtc_get_date>:
d7000834:	3c04d700 	lui	a0,0xd700
d7000838:	3c05d700 	lui	a1,0xd700
d700083c:	3c07d700 	lui	a3,0xd700
d7000840:	27bdffe8 	addiu	sp,sp,-24
d7000844:	24840ccc 	addiu	a0,a0,3276
d7000848:	24a50cc0 	addiu	a1,a1,3264
d700084c:	24e70ba8 	addiu	a3,a3,2984
d7000850:	afbf0010 	sw	ra,16(sp)
d7000854:	0dc002cc 	jal	d7000b30 <printk>
d7000858:	240600f9 	li	a2,249
d700085c:	8fbf0010 	lw	ra,16(sp)
d7000860:	2402ffea 	li	v0,-22
d7000864:	03e00008 	jr	ra
d7000868:	27bd0018 	addiu	sp,sp,24

d700086c <rtc_get_dateandtime>:
d700086c:	2ca30001 	sltiu	v1,a1,1
d7000870:	2c860001 	sltiu	a2,a0,1
d7000874:	27bdffe8 	addiu	sp,sp,-24
d7000878:	00c31025 	or	v0,a2,v1
d700087c:	afb00010 	sw	s0,16(sp)
d7000880:	afbf0014 	sw	ra,20(sp)
d7000884:	00a08021 	move	s0,a1
d7000888:	14400007 	bnez	v0,d70008a8 <rtc_get_dateandtime+0x3c>
d700088c:	2403ffea 	li	v1,-22
d7000890:	0dc00072 	jal	d70001c8 <rtc_get_date_time_hw>
d7000894:	00000000 	nop
d7000898:	04400003 	bltz	v0,d70008a8 <rtc_get_dateandtime+0x3c>
d700089c:	00401821 	move	v1,v0
d70008a0:	a2000010 	sb	zero,16(s0)
d70008a4:	00001821 	move	v1,zero
d70008a8:	8fbf0014 	lw	ra,20(sp)
d70008ac:	8fb00010 	lw	s0,16(sp)
d70008b0:	00601021 	move	v0,v1
d70008b4:	03e00008 	jr	ra
d70008b8:	27bd0018 	addiu	sp,sp,24

d70008bc <rtc_set_dateandtime>:
d70008bc:	27bdffb0 	addiu	sp,sp,-80
d70008c0:	afb20040 	sw	s2,64(sp)
d70008c4:	24920014 	addiu	s2,a0,20
d70008c8:	2c830001 	sltiu	v1,a0,1
d70008cc:	2e420001 	sltiu	v0,s2,1
d70008d0:	afb30044 	sw	s3,68(sp)
d70008d4:	afbf0048 	sw	ra,72(sp)
d70008d8:	afb1003c 	sw	s1,60(sp)
d70008dc:	afb00038 	sw	s0,56(sp)
d70008e0:	00809821 	move	s3,a0
d70008e4:	00621825 	or	v1,v1,v0
d70008e8:	1080002d 	beqz	a0,d70009a0 <rtc_set_dateandtime+0xe4>
d70008ec:	2405ffea 	li	a1,-22
d70008f0:	1460002c 	bnez	v1,d70009a4 <rtc_set_dateandtime+0xe8>
d70008f4:	8fbf0048 	lw	ra,72(sp)
d70008f8:	80860010 	lb	a2,16(a0)
d70008fc:	54c0002a 	bnezl	a2,d70009a8 <rtc_set_dateandtime+0xec>
d7000900:	8fb30044 	lw	s3,68(sp)
d7000904:	0dc001c7 	jal	d700071c <is_date_valid>
d7000908:	00000000 	nop
d700090c:	02402021 	move	a0,s2
d7000910:	04400023 	bltz	v0,d70009a0 <rtc_set_dateandtime+0xe4>
d7000914:	2405ffea 	li	a1,-22
d7000918:	0dc001ab 	jal	d70006ac <is_time_valid>
d700091c:	00000000 	nop
d7000920:	0440001f 	bltz	v0,d70009a0 <rtc_set_dateandtime+0xe4>
d7000924:	2405ffea 	li	a1,-22
d7000928:	afa00010 	sw	zero,16(sp)
d700092c:	afa00014 	sw	zero,20(sp)
d7000930:	afa00018 	sw	zero,24(sp)
d7000934:	afa0001c 	sw	zero,28(sp)
d7000938:	afa00020 	sw	zero,32(sp)
d700093c:	afa00024 	sw	zero,36(sp)
d7000940:	afa00028 	sw	zero,40(sp)
d7000944:	afa0002c 	sw	zero,44(sp)
d7000948:	afa00030 	sw	zero,48(sp)
d700094c:	41706000 	di	s0
d7000950:	000000c0 	ehb
d7000954:	27b10024 	addiu	s1,sp,36
d7000958:	02202021 	move	a0,s1
d700095c:	0dc0021b 	jal	d700086c <rtc_get_dateandtime>
d7000960:	27a50010 	addiu	a1,sp,16
d7000964:	02202021 	move	a0,s1
d7000968:	27a50010 	addiu	a1,sp,16
d700096c:	02403021 	move	a2,s2
d7000970:	0dc0014e 	jal	d7000538 <tm_change_timoff>
d7000974:	02603821 	move	a3,s3
d7000978:	40016000 	mfc0	at,c0_status
d700097c:	7e010004 	ins	at,s0,0x0,0x1
d7000980:	40816000 	mtc0	at,c0_status
d7000984:	000000c0 	ehb
d7000988:	02402021 	move	a0,s2
d700098c:	0dc0001c 	jal	d7000070 <rtc_set_date_time_hw>
d7000990:	02602821 	move	a1,s3
d7000994:	28440000 	slti	a0,v0,0
d7000998:	00002821 	move	a1,zero
d700099c:	0044280b 	movn	a1,v0,a0
d70009a0:	8fbf0048 	lw	ra,72(sp)
d70009a4:	8fb30044 	lw	s3,68(sp)
d70009a8:	8fb20040 	lw	s2,64(sp)
d70009ac:	8fb1003c 	lw	s1,60(sp)
d70009b0:	8fb00038 	lw	s0,56(sp)
d70009b4:	00a01021 	move	v0,a1
d70009b8:	03e00008 	jr	ra
d70009bc:	27bd0050 	addiu	sp,sp,80

d70009c0 <rtc_is_poweron_initial>:
d70009c0:	09c00109 	j	d7000424 <rtc_is_poweron_initial_hw>
d70009c4:	00000000 	nop

d70009c8 <rtc_reset>:
d70009c8:	27bdffb8 	addiu	sp,sp,-72
d70009cc:	afb1003c 	sw	s1,60(sp)
d70009d0:	afb00038 	sw	s0,56(sp)
d70009d4:	afbf0040 	sw	ra,64(sp)
d70009d8:	0dc00110 	jal	d7000440 <rtc_reset_hw>
d70009dc:	00808821 	move	s1,a0
d70009e0:	00408021 	move	s0,v0
d70009e4:	3c07d700 	lui	a3,0xd700
d70009e8:	3c02d700 	lui	v0,0xd700
d70009ec:	24490bc4 	addiu	t1,v0,3012
d70009f0:	27a50020 	addiu	a1,sp,32
d70009f4:	27a40010 	addiu	a0,sp,16
d70009f8:	24e70bb8 	addiu	a3,a3,3000
d70009fc:	06000028 	bltz	s0,d7000aa0 <rtc_reset+0xd8>
d7000a00:	24060136 	li	a2,310
d7000a04:	8d260008 	lw	a2,8(t1)
d7000a08:	8d280010 	lw	t0,16(t1)
d7000a0c:	8c4c0bc4 	lw	t4,3012(v0)
d7000a10:	8d2b0004 	lw	t3,4(t1)
d7000a14:	8d2a000c 	lw	t2,12(t1)
d7000a18:	afa60028 	sw	a2,40(sp)
d7000a1c:	afac0020 	sw	t4,32(sp)
d7000a20:	afab0024 	sw	t3,36(sp)
d7000a24:	afaa002c 	sw	t2,44(sp)
d7000a28:	afa80030 	sw	t0,48(sp)
d7000a2c:	afa00010 	sw	zero,16(sp)
d7000a30:	afa00014 	sw	zero,20(sp)
d7000a34:	0dc0001c 	jal	d7000070 <rtc_set_date_time_hw>
d7000a38:	afa00018 	sw	zero,24(sp)
d7000a3c:	00408021 	move	s0,v0
d7000a40:	3c03d700 	lui	v1,0xd700
d7000a44:	3c02d700 	lui	v0,0xd700
d7000a48:	02202021 	move	a0,s1
d7000a4c:	24650cc0 	addiu	a1,v1,3264
d7000a50:	24470bb8 	addiu	a3,v0,3000
d7000a54:	0600001e 	bltz	s0,d7000ad0 <rtc_reset+0x108>
d7000a58:	2406015e 	li	a2,350
d7000a5c:	0dc0022f 	jal	d70008bc <rtc_set_dateandtime>
d7000a60:	00000000 	nop
d7000a64:	3c0fd700 	lui	t7,0xd700
d7000a68:	3c0ed700 	lui	t6,0xd700
d7000a6c:	3c0dd700 	lui	t5,0xd700
d7000a70:	00408021 	move	s0,v0
d7000a74:	25e40d18 	addiu	a0,t7,3352
d7000a78:	25c50cc0 	addiu	a1,t6,3264
d7000a7c:	25a70bb8 	addiu	a3,t5,3000
d7000a80:	0440000b 	bltz	v0,d7000ab0 <rtc_reset+0xe8>
d7000a84:	24060172 	li	a2,370
d7000a88:	02001021 	move	v0,s0
d7000a8c:	8fbf0040 	lw	ra,64(sp)
d7000a90:	8fb1003c 	lw	s1,60(sp)
d7000a94:	8fb00038 	lw	s0,56(sp)
d7000a98:	03e00008 	jr	ra
d7000a9c:	27bd0048 	addiu	sp,sp,72
d7000aa0:	3c04d700 	lui	a0,0xd700
d7000aa4:	3c05d700 	lui	a1,0xd700
d7000aa8:	24840d48 	addiu	a0,a0,3400
d7000aac:	24a50cc0 	addiu	a1,a1,3264
d7000ab0:	0dc002cc 	jal	d7000b30 <printk>
d7000ab4:	00000000 	nop
d7000ab8:	02001021 	move	v0,s0
d7000abc:	8fbf0040 	lw	ra,64(sp)
d7000ac0:	8fb1003c 	lw	s1,60(sp)
d7000ac4:	8fb00038 	lw	s0,56(sp)
d7000ac8:	03e00008 	jr	ra
d7000acc:	27bd0048 	addiu	sp,sp,72
d7000ad0:	3c09d700 	lui	t1,0xd700
d7000ad4:	0dc002cc 	jal	d7000b30 <printk>
d7000ad8:	25240d74 	addiu	a0,t1,3444
d7000adc:	1000fff7 	b	d7000abc <rtc_reset+0xf4>
d7000ae0:	02001021 	move	v0,s0

d7000ae4 <rtc_inner_init>:
d7000ae4:	09c00105 	j	d7000414 <rtc_init_hw>
d7000ae8:	00000000 	nop

d7000aec <rtc_inner_exit>:
d7000aec:	09c00107 	j	d700041c <rtc_exit_hw>
d7000af0:	00000000 	nop

d7000af4 <os_time_dly>:
d7000af4:	3c030001 	lui	v1,0x1
d7000af8:	34630010 	ori	v1,v1,0x10
d7000afc:	0000000c 	syscall	# syscall 0x00010010 OSTimeDly

d7000b00 <register_chrdev>:
d7000b00:	3c030002 	lui	v1,0x2
d7000b04:	34630025 	ori	v1,v1,0x25
d7000b08:	0000000c 	syscall	# syscall 0x00020025 register_chrdev

d7000b0c <unregister_chrdev>:
d7000b0c:	3c030002 	lui	v1,0x2
d7000b10:	34630026 	ori	v1,v1,0x26
d7000b14:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev

d7000b18 <driver_register>:
d7000b18:	3c030002 	lui	v1,0x2
d7000b1c:	34630032 	ori	v1,v1,0x32
d7000b20:	0000000c 	syscall	# syscall 0x00020032 driver_register

d7000b24 <driver_unregister>:
d7000b24:	3c030002 	lui	v1,0x2
d7000b28:	34630033 	ori	v1,v1,0x33
d7000b2c:	0000000c 	syscall	# syscall 0x00020033 driver_unregister

d7000b30 <printk>:
d7000b30:	3c030002 	lui	v1,0x2
d7000b34:	34630062 	ori	v1,v1,0x62
d7000b38:	0000000c 	syscall	# syscall 0x00020062 printk

d7000b3c <__func__.0>:
d7000b3c:	5f637472 5f746567 65746164 6d69745f     rtc_get_date_tim
d7000b4c:	77685f65 00000000 d700059c d700059c     e_hw............
d7000b5c:	d70005dc d70005f8 d7000614 d7000630     ............0...
d7000b6c:	d7000640 d7000650 d70005b8              @...P.......

d7000b78 <__func__.4>:
d7000b78:	5f637472 5f746573 656d6974 00000000     rtc_set_time....

d7000b88 <__func__.3>:
d7000b88:	5f637472 5f746573 65746164 00000000     rtc_set_date....

d7000b98 <__func__.2>:
d7000b98:	5f637472 5f746567 656d6974 00000000     rtc_get_time....

d7000ba8 <__func__.1>:
d7000ba8:	5f637472 5f746567 65746164 00000000     rtc_get_date....

d7000bb8 <__func__.0>:
d7000bb8:	5f637472 65736572 00000074 000007b2     rtc_reset.......
d7000bc8:	00000001 00000001 00000003 00000000     ................
d7000bd8:	4e524157 2d474e49 252c7325 73252c64     WARNING-%s,%d,%s
d7000be8:	202d2d2d 64616572 74616420 72772065     --- read date wr
d7000bf8:	5f676e6f 656d6974 64252073 656e202c     ong_times %d, ne
d7000c08:	74206465 7973206f 000a636e 5f637472     ed to sync..rtc_
d7000c18:	2f62696c 69746361 5f736e6f 65746e69     lib/actions_inte
d7000c28:	6c616e72 6374722f 5f77685f 75646f6d     rnal/rtc_hw_modu
d7000c38:	632e656c 00000000 00637472 20637472     le.c....rtc.rtc 
d7000c48:	74756873 776f6420 00000a6e 723e333c     shut down...<3>r
d7000c58:	203a6374 62616e75 7420656c 6567206f     tc: unable to ge
d7000c68:	616d2074 20726f6a 000a6425 4f525245     t major %d..ERRO
d7000c78:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d7000c88:	2d2d7325 7061202d 6f6e2069 73752074     %s--- api not us
d7000c98:	656c6261 6c70202c 65736165 65737520     able, please use
d7000ca8:	63747220 7465735f 7461645f 646e6165      rtc_set_dateand
d7000cb8:	656d6974 0000000a 5f637472 656e6e69     time....rtc_inne
d7000cc8:	00632e72 4f525245 72652852 3d6f6e72     r.c.ERROR(errno=
d7000cd8:	73252d29 2c64252c 2d2d7325 7061202d     )-%s,%d,%s--- ap
d7000ce8:	6f6e2069 73752074 656c6261 6c70202c     i not usable, pl
d7000cf8:	65736165 65737520 63747220 7465675f     ease use rtc_get
d7000d08:	7461645f 646e6165 656d6974 0000000a     _dateandtime....
d7000d18:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d7000d28:	2c64252c 2d2d7325 7472202d 65732063     ,%d,%s--- rtc se
d7000d38:	65642074 6c756166 72652074 00000a72     t default err...
d7000d48:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d7000d58:	2c64252c 2d2d7325 7472202d 65722063     ,%d,%s--- rtc re
d7000d68:	20746573 0a727265 00000000 4f525245     set err.....ERRO
d7000d78:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d7000d88:	2d2d7325 7472202d 65732063 77682074     %s--- rtc set hw
d7000d98:	66656420 746c7561 72726520                default err..

Disassembly of section .init:

d7000da8 <init_module>:
d7000da8:	3c05d700 	lui	a1,0xd700
d7000dac:	3c06d700 	lui	a2,0xd700
d7000db0:	27bdffe8 	addiu	sp,sp,-24
d7000db4:	24a50c40 	addiu	a1,a1,3136
d7000db8:	240400e6 	li	a0,230
d7000dbc:	afbf0010 	sw	ra,16(sp)
d7000dc0:	0dc002c0 	jal	d7000b00 <register_chrdev>
d7000dc4:	24c61020 	addiu	a2,a2,4128
d7000dc8:	3c04d700 	lui	a0,0xd700
d7000dcc:	24840c54 	addiu	a0,a0,3156
d7000dd0:	04400007 	bltz	v0,d7000df0 <init_module+0x48>
d7000dd4:	240500e6 	li	a1,230
d7000dd8:	3c02d700 	lui	v0,0xd700
d7000ddc:	0dc002c6 	jal	d7000b18 <driver_register>
d7000de0:	24441000 	addiu	a0,v0,4096
d7000de4:	8fbf0010 	lw	ra,16(sp)
d7000de8:	09c002b9 	j	d7000ae4 <rtc_inner_init>
d7000dec:	27bd0018 	addiu	sp,sp,24
d7000df0:	0dc002cc 	jal	d7000b30 <printk>
d7000df4:	00000000 	nop
d7000df8:	3c02d700 	lui	v0,0xd700
d7000dfc:	0dc002c6 	jal	d7000b18 <driver_register>
d7000e00:	24441000 	addiu	a0,v0,4096
d7000e04:	8fbf0010 	lw	ra,16(sp)
d7000e08:	09c002b9 	j	d7000ae4 <rtc_inner_init>
d7000e0c:	27bd0018 	addiu	sp,sp,24

Disassembly of section .fini:

d7000e10 <cleanup_module>:
d7000e10:	27bdffe8 	addiu	sp,sp,-24
d7000e14:	afbf0010 	sw	ra,16(sp)
d7000e18:	0dc002bb 	jal	d7000aec <rtc_inner_exit>
d7000e1c:	00000000 	nop
d7000e20:	3c04d700 	lui	a0,0xd700
d7000e24:	0dc002c9 	jal	d7000b24 <driver_unregister>
d7000e28:	24841000 	addiu	a0,a0,4096
d7000e2c:	3c05d700 	lui	a1,0xd700
d7000e30:	8fbf0010 	lw	ra,16(sp)
d7000e34:	24a50c40 	addiu	a1,a1,3136
d7000e38:	240400e6 	li	a0,230
d7000e3c:	09c002c3 	j	d7000b0c <unregister_chrdev>
d7000e40:	27bd0018 	addiu	sp,sp,24
