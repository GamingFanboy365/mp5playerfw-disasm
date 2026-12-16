# fm.ko
# sha256 c6637dd3e69be7487d5341e1837aeb161c13bb4592af9659fd219c8c7cf644ec
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0xd5400cd0
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         00002580  d5400000  d5400000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .data         000000b0  d5403000  d5403000  000025f4  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   2 .gnu.linkonce.this_module 0000008c  d54030b0  d54030b0  000026a4  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   3 .bss          00000048  d540313c  d540313c  00002730  2**2
#                   ALLOC
#   4 .reginfo      00000018  00000000  00000000  00002730  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   5 .pdr          00000720  00000000  00000000  00002748  2**2
#                   CONTENTS, READONLY
#   6 .mdebug.abi32 00000000  00000000  00000000  00002e68  2**0
#                   CONTENTS, READONLY
#   7 .debug_abbrev 0000093d  00000000  00000000  00002e68  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#   8 .debug_info   00002f84  00000000  00000000  000037a5  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#   9 .debug_line   00000de1  00000000  00000000  00006729  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  10 .debug_frame  00000478  00000000  00000000  0000750c  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_pubnames 00000460  00000000  00000000  00007984  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_aranges 00000080  00000000  00000000  00007de4  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_ranges 000001c0  00000000  00000000  00007e64  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_str    00000da9  00000000  00000000  00008024  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .comment      00000102  00000000  00000000  00008dcd  2**0
#                   CONTENTS, READONLY



Disassembly of section .text:

d5400000 <READ_ONEFRAME>:
d5400000:	27bdffe8 	addiu	sp,sp,-24
d5400004:	00002021 	move	a0,zero
d5400008:	afb00010 	sw	s0,16(sp)
d540000c:	afbf0014 	sw	ra,20(sp)
d5400010:	0d5006a1 	jal	d5401a84 <i2c_init>
d5400014:	24050064 	li	a1,100
d5400018:	3c05d540 	lui	a1,0xd540
d540001c:	00408021 	move	s0,v0
d5400020:	24a53144 	addiu	a1,a1,12612
d5400024:	24040021 	li	a0,33
d5400028:	10400008 	beqz	v0,d540004c <READ_ONEFRAME+0x4c>
d540002c:	24060004 	li	a2,4
d5400030:	0d50070e 	jal	d5401c38 <i2c_exit>
d5400034:	00000000 	nop
d5400038:	02001021 	move	v0,s0
d540003c:	8fbf0014 	lw	ra,20(sp)
d5400040:	8fb00010 	lw	s0,16(sp)
d5400044:	03e00008 	jr	ra
d5400048:	27bd0018 	addiu	sp,sp,24
d540004c:	0d5005b9 	jal	d54016e4 <i2c_gets>
d5400050:	00000000 	nop
d5400054:	0d50070e 	jal	d5401c38 <i2c_exit>
d5400058:	00408021 	move	s0,v0
d540005c:	02001021 	move	v0,s0
d5400060:	8fbf0014 	lw	ra,20(sp)
d5400064:	8fb00010 	lw	s0,16(sp)
d5400068:	03e00008 	jr	ra
d540006c:	27bd0018 	addiu	sp,sp,24

d5400070 <WRITE_ONEFRAME>:
d5400070:	27bdffe0 	addiu	sp,sp,-32
d5400074:	afb00010 	sw	s0,16(sp)
d5400078:	24050064 	li	a1,100
d540007c:	00808021 	move	s0,a0
d5400080:	afb10014 	sw	s1,20(sp)
d5400084:	afbf0018 	sw	ra,24(sp)
d5400088:	0d5006a1 	jal	d5401a84 <i2c_init>
d540008c:	00002021 	move	a0,zero
d5400090:	3c05d540 	lui	a1,0xd540
d5400094:	00408821 	move	s1,v0
d5400098:	24a53000 	addiu	a1,a1,12288
d540009c:	02003021 	move	a2,s0
d54000a0:	10400009 	beqz	v0,d54000c8 <WRITE_ONEFRAME+0x58>
d54000a4:	24040020 	li	a0,32
d54000a8:	0d50070e 	jal	d5401c38 <i2c_exit>
d54000ac:	00000000 	nop
d54000b0:	02201021 	move	v0,s1
d54000b4:	8fbf0018 	lw	ra,24(sp)
d54000b8:	8fb10014 	lw	s1,20(sp)
d54000bc:	8fb00010 	lw	s0,16(sp)
d54000c0:	03e00008 	jr	ra
d54000c4:	27bd0020 	addiu	sp,sp,32
d54000c8:	0d500587 	jal	d540161c <i2c_puts>
d54000cc:	00000000 	nop
d54000d0:	0d50070e 	jal	d5401c38 <i2c_exit>
d54000d4:	00408821 	move	s1,v0
d54000d8:	02201021 	move	v0,s1
d54000dc:	8fbf0018 	lw	ra,24(sp)
d54000e0:	8fb10014 	lw	s1,20(sp)
d54000e4:	8fb00010 	lw	s0,16(sp)
d54000e8:	03e00008 	jr	ra
d54000ec:	27bd0020 	addiu	sp,sp,32

d54000f0 <_ada_set_mute>:
d54000f0:	03e00008 	jr	ra
d54000f4:	00000000 	nop

d54000f8 <_fm_set_freq_no_check>:
d54000f8:	3c06fffe 	lui	a2,0xfffe
d54000fc:	34c9d720 	ori	t1,a2,0xd720
d5400100:	3c0551eb 	lui	a1,0x51eb
d5400104:	00897821 	addu	t7,a0,t1
d5400108:	34a8851f 	ori	t0,a1,0x851f
d540010c:	3c03fffe 	lui	v1,0xfffe
d5400110:	27bdffe8 	addiu	sp,sp,-24
d5400114:	01e80018 	mult	t7,t0
d5400118:	3462ac28 	ori	v0,v1,0xac28
d540011c:	afbf0010 	sw	ra,16(sp)
d5400120:	3c1f51eb 	lui	ra,0x51eb
d5400124:	00825821 	addu	t3,a0,v0
d5400128:	37f9851f 	ori	t9,ra,0x851f
d540012c:	0000c010 	mfhi	t8
d5400130:	01790018 	mult	t3,t9
d5400134:	3c0ad540 	lui	t2,0xd540
d5400138:	00006010 	mfhi	t4
d540013c:	00186943 	sra	t5,t8,0x5
d5400140:	000f77c3 	sra	t6,t7,0x1f
d5400144:	000c3143 	sra	a2,t4,0x5
d5400148:	8d473140 	lw	a3,12608(t2)
d540014c:	01ae4823 	subu	t1,t5,t6
d5400150:	000b57c3 	sra	t2,t3,0x1f
d5400154:	00ca4023 	subu	t0,a2,t2
d5400158:	00092980 	sll	a1,t1,0x6
d540015c:	3c03d540 	lui	v1,0xd540
d5400160:	24020002 	li	v0,2
d5400164:	34a50010 	ori	a1,a1,0x10
d5400168:	00083180 	sll	a2,t0,0x6
d540016c:	10e20002 	beq	a3,v0,d5400178 <_fm_set_freq_no_check+0x80>
d5400170:	ac64313c 	sw	a0,12604(v1)
d5400174:	34c50010 	ori	a1,a2,0x10
d5400178:	3c04d540 	lui	a0,0xd540
d540017c:	24873000 	addiu	a3,a0,12288
d5400180:	7cab3a00 	ext	t3,a1,0x8,0x8
d5400184:	24040004 	li	a0,4
d5400188:	a0e50003 	sb	a1,3(a3)
d540018c:	0d50001c 	jal	d5400070 <WRITE_ONEFRAME>
d5400190:	a0eb0002 	sb	t3,2(a3)
d5400194:	0d500726 	jal	d5401c98 <mdelay>
d5400198:	24040032 	li	a0,50
d540019c:	8fbf0010 	lw	ra,16(sp)
d54001a0:	00001021 	move	v0,zero
d54001a4:	03e00008 	jr	ra
d54001a8:	27bd0018 	addiu	sp,sp,24

d54001ac <_fm_set_mute>:
d54001ac:	27bdffe8 	addiu	sp,sp,-24
d54001b0:	3c05d540 	lui	a1,0xd540
d54001b4:	afbf0010 	sw	ra,16(sp)
d54001b8:	1080000c 	beqz	a0,d54001ec <_fm_set_mute+0x40>
d54001bc:	00a01821 	move	v1,a1
d54001c0:	90a33000 	lbu	v1,12288(a1)
d54001c4:	24040002 	li	a0,2
d54001c8:	306200bf 	andi	v0,v1,0xbf
d54001cc:	0d50001c 	jal	d5400070 <WRITE_ONEFRAME>
d54001d0:	a0a23000 	sb	v0,12288(a1)
d54001d4:	0d500726 	jal	d5401c98 <mdelay>
d54001d8:	24040032 	li	a0,50
d54001dc:	8fbf0010 	lw	ra,16(sp)
d54001e0:	00001021 	move	v0,zero
d54001e4:	03e00008 	jr	ra
d54001e8:	27bd0018 	addiu	sp,sp,24
d54001ec:	90a53000 	lbu	a1,12288(a1)
d54001f0:	34a40040 	ori	a0,a1,0x40
d54001f4:	a0643000 	sb	a0,12288(v1)
d54001f8:	0d50001c 	jal	d5400070 <WRITE_ONEFRAME>
d54001fc:	24040002 	li	a0,2
d5400200:	0d500726 	jal	d5401c98 <mdelay>
d5400204:	24040032 	li	a0,50
d5400208:	8fbf0010 	lw	ra,16(sp)
d540020c:	00001021 	move	v0,zero
d5400210:	03e00008 	jr	ra
d5400214:	27bd0018 	addiu	sp,sp,24

d5400218 <_fm_set_freq>:
d5400218:	27bdffe8 	addiu	sp,sp,-24
d540021c:	3c08fffe 	lui	t0,0xfffe
d5400220:	afb00010 	sw	s0,16(sp)
d5400224:	3c10d540 	lui	s0,0xd540
d5400228:	3c0751eb 	lui	a3,0x51eb
d540022c:	8e063140 	lw	a2,12608(s0)
d5400230:	00808021 	move	s0,a0
d5400234:	3504d720 	ori	a0,t0,0xd720
d5400238:	02047021 	addu	t6,s0,a0
d540023c:	34e3851f 	ori	v1,a3,0x851f
d5400240:	3c02fffe 	lui	v0,0xfffe
d5400244:	01c30018 	mult	t6,v1
d5400248:	afbf0014 	sw	ra,20(sp)
d540024c:	3c1951eb 	lui	t9,0x51eb
d5400250:	345fac28 	ori	ra,v0,0xac28
d5400254:	021f5021 	addu	t2,s0,ra
d5400258:	3738851f 	ori	t8,t9,0x851f
d540025c:	00007810 	mfhi	t7
d5400260:	01580018 	mult	t2,t8
d5400264:	000f6143 	sra	t4,t7,0x5
d5400268:	00005810 	mfhi	t3
d540026c:	000e6fc3 	sra	t5,t6,0x1f
d5400270:	000b2943 	sra	a1,t3,0x5
d5400274:	018d4023 	subu	t0,t4,t5
d5400278:	000a4fc3 	sra	t1,t2,0x1f
d540027c:	00a93823 	subu	a3,a1,t1
d5400280:	00082180 	sll	a0,t0,0x6
d5400284:	3c03d540 	lui	v1,0xd540
d5400288:	24020002 	li	v0,2
d540028c:	34850010 	ori	a1,a0,0x10
d5400290:	ac70313c 	sw	s0,12604(v1)
d5400294:	10c20002 	beq	a2,v0,d54002a0 <_fm_set_freq+0x88>
d5400298:	00072180 	sll	a0,a3,0x6
d540029c:	34850010 	ori	a1,a0,0x10
d54002a0:	3c02d540 	lui	v0,0xd540
d54002a4:	7cbf3a00 	ext	ra,a1,0x8,0x8
d54002a8:	24593000 	addiu	t9,v0,12288
d54002ac:	a3250003 	sb	a1,3(t9)
d54002b0:	a33f0002 	sb	ra,2(t9)
d54002b4:	0d50001c 	jal	d5400070 <WRITE_ONEFRAME>
d54002b8:	24040004 	li	a0,4
d54002bc:	0d500726 	jal	d5401c98 <mdelay>
d54002c0:	24040032 	li	a0,50
d54002c4:	0d500726 	jal	d5401c98 <mdelay>
d54002c8:	24040032 	li	a0,50
d54002cc:	0d500000 	jal	d5400000 <READ_ONEFRAME>
d54002d0:	00000000 	nop
d54002d4:	3c18d540 	lui	t8,0xd540
d54002d8:	270f3144 	addiu	t7,t8,12612
d54002dc:	930e3144 	lbu	t6,12612(t8)
d54002e0:	2406ffff 	li	a2,-1
d54002e4:	91ec0002 	lbu	t4,2(t7)
d54002e8:	31cd0040 	andi	t5,t6,0x40
d54002ec:	00c01021 	move	v0,a2
d54002f0:	3c0a0001 	lui	t2,0x1
d54002f4:	000d100b 	movn	v0,zero,t5
d54002f8:	318b0001 	andi	t3,t4,0x1
d54002fc:	35497700 	ori	t1,t2,0x7700
d5400300:	02092826 	xor	a1,s0,t1
d5400304:	00cb100a 	movz	v0,a2,t3
d5400308:	8fbf0014 	lw	ra,20(sp)
d540030c:	8fb00010 	lw	s0,16(sp)
d5400310:	00c5100a 	movz	v0,a2,a1
d5400314:	03e00008 	jr	ra
d5400318:	27bd0018 	addiu	sp,sp,24

d540031c <_enter_standby>:
d540031c:	3c04d540 	lui	a0,0xd540
d5400320:	24833000 	addiu	v1,a0,12288
d5400324:	90650001 	lbu	a1,1(v1)
d5400328:	27bdffe8 	addiu	sp,sp,-24
d540032c:	30a200fe 	andi	v0,a1,0xfe
d5400330:	24040002 	li	a0,2
d5400334:	afbf0010 	sw	ra,16(sp)
d5400338:	0d50001c 	jal	d5400070 <WRITE_ONEFRAME>
d540033c:	a0620001 	sb	v0,1(v1)
d5400340:	8fbf0010 	lw	ra,16(sp)
d5400344:	00001021 	move	v0,zero
d5400348:	03e00008 	jr	ra
d540034c:	27bd0018 	addiu	sp,sp,24

d5400350 <fm_set_clk_source>:
d5400350:	27bdffe8 	addiu	sp,sp,-24
d5400354:	3c0cb01c 	lui	t4,0xb01c
d5400358:	afbf0010 	sw	ra,16(sp)
d540035c:	3589001c 	ori	t1,t4,0x1c
d5400360:	8d2b0000 	lw	t3,0(t1)
d5400364:	3c08b001 	lui	t0,0xb001
d5400368:	356a1000 	ori	t2,t3,0x1000
d540036c:	35060054 	ori	a2,t0,0x54
d5400370:	ad2a0000 	sw	t2,0(t1)
d5400374:	8cc50000 	lw	a1,0(a2)
d5400378:	2407fff9 	li	a3,-7
d540037c:	2403fffe 	li	v1,-2
d5400380:	24020001 	li	v0,1
d5400384:	00a73024 	and	a2,a1,a3
d5400388:	1082000b 	beq	a0,v0,d54003b8 <fm_set_clk_source+0x68>
d540038c:	00a32824 	and	a1,a1,v1
d5400390:	3c0eb001 	lui	t6,0xb001
d5400394:	35cd0054 	ori	t5,t6,0x54
d5400398:	24040001 	li	a0,1
d540039c:	ada50000 	sw	a1,0(t5)
d54003a0:	0d500726 	jal	d5401c98 <mdelay>
d54003a4:	00000000 	nop
d54003a8:	8fbf0010 	lw	ra,16(sp)
d54003ac:	00001021 	move	v0,zero
d54003b0:	03e00008 	jr	ra
d54003b4:	27bd0018 	addiu	sp,sp,24
d54003b8:	3c0eb001 	lui	t6,0xb001
d54003bc:	34c50001 	ori	a1,a2,0x1
d54003c0:	35cd0054 	ori	t5,t6,0x54
d54003c4:	24040001 	li	a0,1
d54003c8:	ada50000 	sw	a1,0(t5)
d54003cc:	0d500726 	jal	d5401c98 <mdelay>
d54003d0:	00000000 	nop
d54003d4:	8fbf0010 	lw	ra,16(sp)
d54003d8:	00001021 	move	v0,zero
d54003dc:	03e00008 	jr	ra
d54003e0:	27bd0018 	addiu	sp,sp,24

d54003e4 <fm_enter_standby>:
d54003e4:	27bdffe8 	addiu	sp,sp,-24
d54003e8:	afbf0010 	sw	ra,16(sp)
d54003ec:	0d5000c7 	jal	d540031c <_enter_standby>
d54003f0:	00000000 	nop
d54003f4:	8fbf0010 	lw	ra,16(sp)
d54003f8:	00001021 	move	v0,zero
d54003fc:	03e00008 	jr	ra
d5400400:	27bd0018 	addiu	sp,sp,24

d5400404 <fm_ioctl_hw>:
d5400404:	27bdffd8 	addiu	sp,sp,-40
d5400408:	2c820041 	sltiu	v0,a0,65
d540040c:	afb00018 	sw	s0,24(sp)
d5400410:	afbf0024 	sw	ra,36(sp)
d5400414:	00a08021 	move	s0,a1
d5400418:	afb20020 	sw	s2,32(sp)
d540041c:	afb1001c 	sw	s1,28(sp)
d5400420:	10400010 	beqz	v0,d5400464 <fm_ioctl_hw+0x60>
d5400424:	00002821 	move	a1,zero
d5400428:	3c08d540 	lui	t0,0xd540
d540042c:	00043880 	sll	a3,a0,0x2
d5400430:	25031d78 	addiu	v1,t0,7544
d5400434:	00e33021 	addu	a2,a3,v1
d5400438:	8cc40000 	lw	a0,0(a2)
d540043c:	00800008 	jr	a0
d5400440:	00000000 	nop
d5400444:	3c0cd540 	lui	t4,0xd540
d5400448:	3c0bd540 	lui	t3,0xd540
d540044c:	3c0ad540 	lui	t2,0xd540
d5400450:	2584202c 	addiu	a0,t4,8236
d5400454:	25652048 	addiu	a1,t3,8264
d5400458:	25471d34 	addiu	a3,t2,7476
d540045c:	0d500723 	jal	d5401c8c <printf>
d5400460:	24060154 	li	a2,340
d5400464:	2405ffff 	li	a1,-1
d5400468:	8fbf0024 	lw	ra,36(sp)
d540046c:	8fb20020 	lw	s2,32(sp)
d5400470:	8fb1001c 	lw	s1,28(sp)
d5400474:	8fb00018 	lw	s0,24(sp)
d5400478:	00a01021 	move	v0,a1
d540047c:	03e00008 	jr	ra
d5400480:	27bd0028 	addiu	sp,sp,40
d5400484:	0d500086 	jal	d5400218 <_fm_set_freq>
d5400488:	02002021 	move	a0,s0
d540048c:	00402821 	move	a1,v0
d5400490:	8fbf0024 	lw	ra,36(sp)
d5400494:	8fb20020 	lw	s2,32(sp)
d5400498:	8fb1001c 	lw	s1,28(sp)
d540049c:	8fb00018 	lw	s0,24(sp)
d54004a0:	00a01021 	move	v0,a1
d54004a4:	03e00008 	jr	ra
d54004a8:	27bd0028 	addiu	sp,sp,40
d54004ac:	3c11d540 	lui	s1,0xd540
d54004b0:	8e25314c 	lw	a1,12620(s1)
d54004b4:	10a0fff5 	beqz	a1,d540048c <fm_ioctl_hw+0x88>
d54004b8:	2402ffff 	li	v0,-1
d54004bc:	3c12d540 	lui	s2,0xd540
d54004c0:	8e4630a4 	lw	a2,12452(s2)
d54004c4:	2cd80020 	sltiu	t8,a2,32
d54004c8:	13000007 	beqz	t8,d54004e8 <fm_ioctl_hw+0xe4>
d54004cc:	24030001 	li	v1,1
d54004d0:	10a300a3 	beq	a1,v1,d5400760 <fm_ioctl_hw+0x35c>
d54004d4:	24080002 	li	t0,2
d54004d8:	10a800b3 	beq	a1,t0,d54007a8 <fm_ioctl_hw+0x3a4>
d54004dc:	240e0003 	li	t6,3
d54004e0:	10ae00c6 	beq	a1,t6,d54007fc <fm_ioctl_hw+0x3f8>
d54004e4:	00000000 	nop
d54004e8:	0d500729 	jal	d5401ca4 <udelay>
d54004ec:	24042710 	li	a0,10000
d54004f0:	8e4530a4 	lw	a1,12452(s2)
d54004f4:	8e23314c 	lw	v1,12620(s1)
d54004f8:	2cb20020 	sltiu	s2,a1,32
d54004fc:	12400008 	beqz	s2,d5400520 <fm_ioctl_hw+0x11c>
d5400500:	2404ffff 	li	a0,-1
d5400504:	24060001 	li	a2,1
d5400508:	1066008e 	beq	v1,a2,d5400744 <fm_ioctl_hw+0x340>
d540050c:	24070002 	li	a3,2
d5400510:	1067009f 	beq	v1,a3,d5400790 <fm_ioctl_hw+0x38c>
d5400514:	24090003 	li	t1,3
d5400518:	106900b0 	beq	v1,t1,d54007dc <fm_ioctl_hw+0x3d8>
d540051c:	00000000 	nop
d5400520:	3c0dd540 	lui	t5,0xd540
d5400524:	8da2309c 	lw	v0,12444(t5)
d5400528:	240c0001 	li	t4,1
d540052c:	104c0077 	beq	v0,t4,d540070c <fm_ioctl_hw+0x308>
d5400530:	388e0001 	xori	t6,a0,0x1
d5400534:	14400078 	bnez	v0,d5400718 <fm_ioctl_hw+0x314>
d5400538:	388f0001 	xori	t7,a0,0x1
d540053c:	2de20001 	sltiu	v0,t7,1
d5400540:	ae020000 	sw	v0,0(s0)
d5400544:	00001021 	move	v0,zero
d5400548:	1000ffd1 	b	d5400490 <fm_ioctl_hw+0x8c>
d540054c:	00402821 	move	a1,v0
d5400550:	3c05d540 	lui	a1,0xd540
d5400554:	90a93146 	lbu	t1,12614(a1)
d5400558:	00002821 	move	a1,zero
d540055c:	31220001 	andi	v0,t1,0x1
d5400560:	1000ffc1 	b	d5400468 <fm_ioctl_hw+0x64>
d5400564:	ae020000 	sw	v0,0(s0)
d5400568:	0d50003e 	jal	d54000f8 <_fm_set_freq_no_check>
d540056c:	02002021 	move	a0,s0
d5400570:	1000ffc7 	b	d5400490 <fm_ioctl_hw+0x8c>
d5400574:	00402821 	move	a1,v0
d5400578:	3c04d540 	lui	a0,0xd540
d540057c:	8c853140 	lw	a1,12608(a0)
d5400580:	24070002 	li	a3,2
d5400584:	10a70057 	beq	a1,a3,d54006e4 <fm_ioctl_hw+0x2e0>
d5400588:	8e040000 	lw	a0,0(s0)
d540058c:	3c090001 	lui	t1,0x1
d5400590:	3523a5e0 	ori	v1,t1,0xa5e0
d5400594:	352255cc 	ori	v0,t1,0x55cc
d5400598:	0082582a 	slt	t3,a0,v0
d540059c:	0064182a 	slt	v1,v1,a0
d54005a0:	01635025 	or	t2,t3,v1
d54005a4:	15400044 	bnez	t2,d54006b8 <fm_ioctl_hw+0x2b4>
d54005a8:	240e0002 	li	t6,2
d54005ac:	10ae0054 	beq	a1,t6,d5400700 <fm_ioctl_hw+0x2fc>
d54005b0:	3c10fffe 	lui	s0,0xfffe
d54005b4:	3602ac28 	ori	v0,s0,0xac28
d54005b8:	00824021 	addu	t0,a0,v0
d54005bc:	3c0451eb 	lui	a0,0x51eb
d54005c0:	3487851f 	ori	a3,a0,0x851f
d54005c4:	01070019 	multu	t0,a3
d54005c8:	3c12d540 	lui	s2,0xd540
d54005cc:	00003010 	mfhi	a2
d54005d0:	26583000 	addiu	t8,s2,12288
d54005d4:	00068942 	srl	s1,a2,0x5
d54005d8:	00111180 	sll	v0,s1,0x6
d54005dc:	345f0010 	ori	ra,v0,0x10
d54005e0:	7ff93a00 	ext	t9,ra,0x8,0x8
d54005e4:	24040004 	li	a0,4
d54005e8:	a31f0003 	sb	ra,3(t8)
d54005ec:	0d50001c 	jal	d5400070 <WRITE_ONEFRAME>
d54005f0:	a3190002 	sb	t9,2(t8)
d54005f4:	0d500726 	jal	d5401c98 <mdelay>
d54005f8:	24040032 	li	a0,50
d54005fc:	1000ffd2 	b	d5400548 <fm_ioctl_hw+0x144>
d5400600:	00001021 	move	v0,zero
d5400604:	3c11d540 	lui	s1,0xd540
d5400608:	8e2f313c 	lw	t7,12604(s1)
d540060c:	0d500000 	jal	d5400000 <READ_ONEFRAME>
d5400610:	ae0f0000 	sw	t7,0(s0)
d5400614:	1000ff94 	b	d5400468 <fm_ioctl_hw+0x64>
d5400618:	00002821 	move	a1,zero
d540061c:	0d5000c7 	jal	d540031c <_enter_standby>
d5400620:	02002021 	move	a0,s0
d5400624:	1000ff9a 	b	d5400490 <fm_ioctl_hw+0x8c>
d5400628:	00402821 	move	a1,v0
d540062c:	0d50006b 	jal	d54001ac <_fm_set_mute>
d5400630:	24040001 	li	a0,1
d5400634:	1000ff96 	b	d5400490 <fm_ioctl_hw+0x8c>
d5400638:	00402821 	move	a1,v0
d540063c:	0d50006b 	jal	d54001ac <_fm_set_mute>
d5400640:	00002021 	move	a0,zero
d5400644:	1000ff92 	b	d5400490 <fm_ioctl_hw+0x8c>
d5400648:	00402821 	move	a1,v0
d540064c:	3c11d540 	lui	s1,0xd540
d5400650:	26243000 	addiu	a0,s1,12288
d5400654:	90920003 	lbu	s2,3(a0)
d5400658:	3c02d540 	lui	v0,0xd540
d540065c:	241f0002 	li	ra,2
d5400660:	ac503140 	sw	s0,12608(v0)
d5400664:	121f0023 	beq	s0,ra,d54006f4 <fm_ioctl_hw+0x2f0>
d5400668:	324300f0 	andi	v1,s2,0xf0
d540066c:	a0830003 	sb	v1,3(a0)
d5400670:	0d50001c 	jal	d5400070 <WRITE_ONEFRAME>
d5400674:	24040004 	li	a0,4
d5400678:	0d500726 	jal	d5401c98 <mdelay>
d540067c:	2404001e 	li	a0,30
d5400680:	1000ff79 	b	d5400468 <fm_ioctl_hw+0x64>
d5400684:	00002821 	move	a1,zero
d5400688:	0d500086 	jal	d5400218 <_fm_set_freq>
d540068c:	8e040000 	lw	a0,0(s0)
d5400690:	24090002 	li	t1,2
d5400694:	00002821 	move	a1,zero
d5400698:	1000ff73 	b	d5400468 <fm_ioctl_hw+0x64>
d540069c:	0122280b 	movn	a1,t1,v0
d54006a0:	3c0ed540 	lui	t6,0xd540
d54006a4:	91cd3146 	lbu	t5,12614(t6)
d54006a8:	00002821 	move	a1,zero
d54006ac:	000d1102 	srl	v0,t5,0x4
d54006b0:	1000ff6d 	b	d5400468 <fm_ioctl_hw+0x64>
d54006b4:	ae020000 	sw	v0,0(s0)
d54006b8:	3c0dd540 	lui	t5,0xd540
d54006bc:	3c0cd540 	lui	t4,0xd540
d54006c0:	3c05d540 	lui	a1,0xd540
d54006c4:	24a52048 	addiu	a1,a1,8264
d54006c8:	25a4202c 	addiu	a0,t5,8236
d54006cc:	25871d68 	addiu	a3,t4,7528
d54006d0:	0d500723 	jal	d5401c8c <printf>
d54006d4:	2406012c 	li	a2,300
d54006d8:	2402ffff 	li	v0,-1
d54006dc:	1000ff6c 	b	d5400490 <fm_ioctl_hw+0x8c>
d54006e0:	00402821 	move	a1,v0
d54006e4:	3c080001 	lui	t0,0x1
d54006e8:	35035f90 	ori	v1,t0,0x5f90
d54006ec:	1000ffaa 	b	d5400598 <fm_ioctl_hw+0x194>
d54006f0:	350228e0 	ori	v0,t0,0x28e0
d54006f4:	34660004 	ori	a2,v1,0x4
d54006f8:	1000ffdd 	b	d5400670 <fm_ioctl_hw+0x26c>
d54006fc:	a0860003 	sb	a2,3(a0)
d5400700:	3c0ffffe 	lui	t7,0xfffe
d5400704:	1000ffac 	b	d54005b8 <fm_ioctl_hw+0x1b4>
d5400708:	35e2d720 	ori	v0,t7,0xd720
d540070c:	000e102b 	sltu	v0,zero,t6
d5400710:	1000ff8c 	b	d5400544 <fm_ioctl_hw+0x140>
d5400714:	ae020000 	sw	v0,0(s0)
d5400718:	3c19d540 	lui	t9,0xd540
d540071c:	3c18d540 	lui	t8,0xd540
d5400720:	3c10d540 	lui	s0,0xd540
d5400724:	27242070 	addiu	a0,t9,8304
d5400728:	27052048 	addiu	a1,t8,8264
d540072c:	26071d4c 	addiu	a3,s0,7500
d5400730:	2406025e 	li	a2,606
d5400734:	0d500723 	jal	d5401c8c <printf>
d5400738:	afa20010 	sw	v0,16(sp)
d540073c:	1000ff82 	b	d5400548 <fm_ioctl_hw+0x144>
d5400740:	00001021 	move	v0,zero
d5400744:	3c06b01c 	lui	a2,0xb01c
d5400748:	34d10008 	ori	s1,a2,0x8
d540074c:	8e240000 	lw	a0,0(s1)
d5400750:	00a31804 	sllv	v1,v1,a1
d5400754:	00831024 	and	v0,a0,v1
d5400758:	1000ff71 	b	d5400520 <fm_ioctl_hw+0x11c>
d540075c:	0002202b 	sltu	a0,zero,v0
d5400760:	3c04b01c 	lui	a0,0xb01c
d5400764:	00c5f804 	sllv	ra,a1,a2
d5400768:	8c860000 	lw	a2,0(a0)
d540076c:	001f3827 	nor	a3,zero,ra
d5400770:	00c71024 	and	v0,a2,a3
d5400774:	ac820000 	sw	v0,0(a0)
d5400778:	34840004 	ori	a0,a0,0x4
d540077c:	8c990000 	lw	t9,0(a0)
d5400780:	033f1025 	or	v0,t9,ra
d5400784:	ac820000 	sw	v0,0(a0)
d5400788:	1000ff57 	b	d54004e8 <fm_ioctl_hw+0xe4>
d540078c:	00000000 	nop
d5400790:	3c03b01c 	lui	v1,0xb01c
d5400794:	34680014 	ori	t0,v1,0x14
d5400798:	8d040000 	lw	a0,0(t0)
d540079c:	00a61804 	sllv	v1,a2,a1
d54007a0:	1000ffed 	b	d5400758 <fm_ioctl_hw+0x354>
d54007a4:	00831024 	and	v0,a0,v1
d54007a8:	3c0ab01c 	lui	t2,0xb01c
d54007ac:	3545000c 	ori	a1,t2,0xc
d54007b0:	8cac0000 	lw	t4,0(a1)
d54007b4:	00c34804 	sllv	t1,v1,a2
d54007b8:	00096827 	nor	t5,zero,t1
d54007bc:	018d5824 	and	t3,t4,t5
d54007c0:	acab0000 	sw	t3,0(a1)
d54007c4:	35440010 	ori	a0,t2,0x10
d54007c8:	8c830000 	lw	v1,0(a0)
d54007cc:	00691025 	or	v0,v1,t1
d54007d0:	ac820000 	sw	v0,0(a0)
d54007d4:	1000ff44 	b	d54004e8 <fm_ioctl_hw+0xe4>
d54007d8:	00000000 	nop
d54007dc:	14a0ff51 	bnez	a1,d5400524 <fm_ioctl_hw+0x120>
d54007e0:	3c0dd540 	lui	t5,0xd540
d54007e4:	3c0bb002 	lui	t3,0xb002
d54007e8:	35650018 	ori	a1,t3,0x18
d54007ec:	8caa0000 	lw	t2,0(a1)
d54007f0:	7d420080 	ext	v0,t2,0x2,0x1
d54007f4:	1000ff4b 	b	d5400524 <fm_ioctl_hw+0x120>
d54007f8:	0002202b 	sltu	a0,zero,v0
d54007fc:	14c0ff3a 	bnez	a2,d54004e8 <fm_ioctl_hw+0xe4>
d5400800:	3c02b002 	lui	v0,0xb002
d5400804:	344f0018 	ori	t7,v0,0x18
d5400808:	8dff0000 	lw	ra,0(t7)
d540080c:	2404ff9f 	li	a0,-97
d5400810:	03e4c824 	and	t9,ra,a0
d5400814:	37380028 	ori	t8,t9,0x28
d5400818:	adf80000 	sw	t8,0(t7)
d540081c:	1000ff32 	b	d54004e8 <fm_ioctl_hw+0xe4>
d5400820:	00000000 	nop

d5400824 <fm_init_hw>:
d5400824:	27bdffd8 	addiu	sp,sp,-40
d5400828:	afb20020 	sw	s2,32(sp)
d540082c:	afb00018 	sw	s0,24(sp)
d5400830:	00809021 	move	s2,a0
d5400834:	3c10d540 	lui	s0,0xd540
d5400838:	24040001 	li	a0,1
d540083c:	afbf0024 	sw	ra,36(sp)
d5400840:	0d5000d4 	jal	d5400350 <fm_set_clk_source>
d5400844:	afb1001c 	sw	s1,28(sp)
d5400848:	8e073148 	lw	a3,12616(s0)
d540084c:	10e0001f 	beqz	a3,d54008cc <fm_init_hw+0xa8>
d5400850:	3c0ed540 	lui	t6,0xd540
d5400854:	3c11d540 	lui	s1,0xd540
d5400858:	8e2830a0 	lw	t0,12448(s1)
d540085c:	2d020020 	sltiu	v0,t0,32
d5400860:	1440004e 	bnez	v0,d540099c <fm_init_hw+0x178>
d5400864:	24060001 	li	a2,1
d5400868:	2d040020 	sltiu	a0,t0,32
d540086c:	10800007 	beqz	a0,d540088c <fm_init_hw+0x68>
d5400870:	24030001 	li	v1,1
d5400874:	10e30089 	beq	a3,v1,d5400a9c <fm_init_hw+0x278>
d5400878:	240c0002 	li	t4,2
d540087c:	10ec00a5 	beq	a3,t4,d5400b14 <fm_init_hw+0x2f0>
d5400880:	240f0003 	li	t7,3
d5400884:	10ef00c0 	beq	a3,t7,d5400b88 <fm_init_hw+0x364>
d5400888:	00000000 	nop
d540088c:	0d500726 	jal	d5401c98 <mdelay>
d5400890:	24040003 	li	a0,3
d5400894:	8e2530a0 	lw	a1,12448(s1)
d5400898:	8e043148 	lw	a0,12616(s0)
d540089c:	2cb00020 	sltiu	s0,a1,32
d54008a0:	12000007 	beqz	s0,d54008c0 <fm_init_hw+0x9c>
d54008a4:	24060001 	li	a2,1
d54008a8:	10860085 	beq	a0,a2,d5400ac0 <fm_init_hw+0x29c>
d54008ac:	24030002 	li	v1,2
d54008b0:	108300a1 	beq	a0,v1,d5400b38 <fm_init_hw+0x314>
d54008b4:	24020003 	li	v0,3
d54008b8:	108200bc 	beq	a0,v0,d5400bac <fm_init_hw+0x388>
d54008bc:	00000000 	nop
d54008c0:	0d500726 	jal	d5401c98 <mdelay>
d54008c4:	24040005 	li	a0,5
d54008c8:	3c0ed540 	lui	t6,0xd540
d54008cc:	25cf1e7c 	addiu	t7,t6,7804
d54008d0:	91e80001 	lbu	t0,1(t7)
d54008d4:	91cd1e7c 	lbu	t5,7804(t6)
d54008d8:	00002021 	move	a0,zero
d54008dc:	24050064 	li	a1,100
d54008e0:	a3ad0010 	sb	t5,16(sp)
d54008e4:	0d5006a1 	jal	d5401a84 <i2c_init>
d54008e8:	a3a80011 	sb	t0,17(sp)
d54008ec:	1040003d 	beqz	v0,d54009e4 <fm_init_hw+0x1c0>
d54008f0:	24060002 	li	a2,2
d54008f4:	0d50070e 	jal	d5401c38 <i2c_exit>
d54008f8:	3c11d540 	lui	s1,0xd540
d54008fc:	26303000 	addiu	s0,s1,12288
d5400900:	0d500726 	jal	d5401c98 <mdelay>
d5400904:	24040032 	li	a0,50
d5400908:	92030001 	lbu	v1,1(s0)
d540090c:	2411fffc 	li	s1,-4
d5400910:	00712824 	and	a1,v1,s1
d5400914:	34bf0002 	ori	ra,a1,0x2
d5400918:	a21f0001 	sb	ra,1(s0)
d540091c:	0d50001c 	jal	d5400070 <WRITE_ONEFRAME>
d5400920:	24040002 	li	a0,2
d5400924:	0d500726 	jal	d5401c98 <mdelay>
d5400928:	24040032 	li	a0,50
d540092c:	0d500726 	jal	d5401c98 <mdelay>
d5400930:	24040032 	li	a0,50
d5400934:	0d500726 	jal	d5401c98 <mdelay>
d5400938:	24040032 	li	a0,50
d540093c:	92190003 	lbu	t9,3(s0)
d5400940:	3c06d540 	lui	a2,0xd540
d5400944:	24180002 	li	t8,2
d5400948:	acd23140 	sw	s2,12608(a2)
d540094c:	12580040 	beq	s2,t8,d5400a50 <fm_init_hw+0x22c>
d5400950:	332300f0 	andi	v1,t9,0xf0
d5400954:	92020001 	lbu	v0,1(s0)
d5400958:	a2030003 	sb	v1,3(s0)
d540095c:	00515024 	and	t2,v0,s1
d5400960:	35490001 	ori	t1,t2,0x1
d5400964:	a2090001 	sb	t1,1(s0)
d5400968:	0d50001c 	jal	d5400070 <WRITE_ONEFRAME>
d540096c:	24040048 	li	a0,72
d5400970:	0d500726 	jal	d5401c98 <mdelay>
d5400974:	24040032 	li	a0,50
d5400978:	0d500726 	jal	d5401c98 <mdelay>
d540097c:	24040032 	li	a0,50
d5400980:	8fbf0024 	lw	ra,36(sp)
d5400984:	8fb20020 	lw	s2,32(sp)
d5400988:	8fb1001c 	lw	s1,28(sp)
d540098c:	8fb00018 	lw	s0,24(sp)
d5400990:	00001021 	move	v0,zero
d5400994:	03e00008 	jr	ra
d5400998:	27bd0028 	addiu	sp,sp,40
d540099c:	10e60052 	beq	a3,a2,d5400ae8 <fm_init_hw+0x2c4>
d54009a0:	3c04b01c 	lui	a0,0xb01c
d54009a4:	24040002 	li	a0,2
d54009a8:	10e4006b 	beq	a3,a0,d5400b58 <fm_init_hw+0x334>
d54009ac:	3c0bb01c 	lui	t3,0xb01c
d54009b0:	24060003 	li	a2,3
d54009b4:	14e6ffad 	bne	a3,a2,d540086c <fm_init_hw+0x48>
d54009b8:	2d040020 	sltiu	a0,t0,32
d54009bc:	1500ffab 	bnez	t0,d540086c <fm_init_hw+0x48>
d54009c0:	3c02b002 	lui	v0,0xb002
d54009c4:	345f0018 	ori	ra,v0,0x18
d54009c8:	8fe90000 	lw	t1,0(ra)
d54009cc:	240aff9f 	li	t2,-97
d54009d0:	012a1824 	and	v1,t1,t2
d54009d4:	34650030 	ori	a1,v1,0x30
d54009d8:	afe50000 	sw	a1,0(ra)
d54009dc:	1000ffa5 	b	d5400874 <fm_init_hw+0x50>
d54009e0:	24030001 	li	v1,1
d54009e4:	27a50010 	addiu	a1,sp,16
d54009e8:	24040020 	li	a0,32
d54009ec:	0d500587 	jal	d540161c <i2c_puts>
d54009f0:	3c11d540 	lui	s1,0xd540
d54009f4:	0d50070e 	jal	d5401c38 <i2c_exit>
d54009f8:	26303000 	addiu	s0,s1,12288
d54009fc:	0d500726 	jal	d5401c98 <mdelay>
d5400a00:	24040032 	li	a0,50
d5400a04:	92030001 	lbu	v1,1(s0)
d5400a08:	2411fffc 	li	s1,-4
d5400a0c:	00712824 	and	a1,v1,s1
d5400a10:	34bf0002 	ori	ra,a1,0x2
d5400a14:	a21f0001 	sb	ra,1(s0)
d5400a18:	0d50001c 	jal	d5400070 <WRITE_ONEFRAME>
d5400a1c:	24040002 	li	a0,2
d5400a20:	0d500726 	jal	d5401c98 <mdelay>
d5400a24:	24040032 	li	a0,50
d5400a28:	0d500726 	jal	d5401c98 <mdelay>
d5400a2c:	24040032 	li	a0,50
d5400a30:	0d500726 	jal	d5401c98 <mdelay>
d5400a34:	24040032 	li	a0,50
d5400a38:	92190003 	lbu	t9,3(s0)
d5400a3c:	3c06d540 	lui	a2,0xd540
d5400a40:	24180002 	li	t8,2
d5400a44:	acd23140 	sw	s2,12608(a2)
d5400a48:	1658ffc2 	bne	s2,t8,d5400954 <fm_init_hw+0x130>
d5400a4c:	332300f0 	andi	v1,t9,0xf0
d5400a50:	92020001 	lbu	v0,1(s0)
d5400a54:	34720004 	ori	s2,v1,0x4
d5400a58:	00515024 	and	t2,v0,s1
d5400a5c:	35490001 	ori	t1,t2,0x1
d5400a60:	a2090001 	sb	t1,1(s0)
d5400a64:	a2120003 	sb	s2,3(s0)
d5400a68:	0d50001c 	jal	d5400070 <WRITE_ONEFRAME>
d5400a6c:	24040048 	li	a0,72
d5400a70:	0d500726 	jal	d5401c98 <mdelay>
d5400a74:	24040032 	li	a0,50
d5400a78:	0d500726 	jal	d5401c98 <mdelay>
d5400a7c:	24040032 	li	a0,50
d5400a80:	8fbf0024 	lw	ra,36(sp)
d5400a84:	8fb20020 	lw	s2,32(sp)
d5400a88:	8fb1001c 	lw	s1,28(sp)
d5400a8c:	8fb00018 	lw	s0,24(sp)
d5400a90:	00001021 	move	v0,zero
d5400a94:	03e00008 	jr	ra
d5400a98:	27bd0028 	addiu	sp,sp,40
d5400a9c:	3c0bb01c 	lui	t3,0xb01c
d5400aa0:	35620008 	ori	v0,t3,0x8
d5400aa4:	01071804 	sllv	v1,a3,t0
d5400aa8:	8c4d0000 	lw	t5,0(v0)
d5400aac:	00037027 	nor	t6,zero,v1
d5400ab0:	01ae4024 	and	t0,t5,t6
d5400ab4:	ac480000 	sw	t0,0(v0)
d5400ab8:	1000ff74 	b	d540088c <fm_init_hw+0x68>
d5400abc:	00000000 	nop
d5400ac0:	3c11b01c 	lui	s1,0xb01c
d5400ac4:	36220008 	ori	v0,s1,0x8
d5400ac8:	8c430000 	lw	v1,0(v0)
d5400acc:	00a42004 	sllv	a0,a0,a1
d5400ad0:	00645025 	or	t2,v1,a0
d5400ad4:	ac4a0000 	sw	t2,0(v0)
d5400ad8:	0d500726 	jal	d5401c98 <mdelay>
d5400adc:	24040005 	li	a0,5
d5400ae0:	1000ff7a 	b	d54008cc <fm_init_hw+0xa8>
d5400ae4:	3c0ed540 	lui	t6,0xd540
d5400ae8:	34850004 	ori	a1,a0,0x4
d5400aec:	8ca90000 	lw	t1,0(a1)
d5400af0:	01073004 	sllv	a2,a3,t0
d5400af4:	00065027 	nor	t2,zero,a2
d5400af8:	012a1824 	and	v1,t1,t2
d5400afc:	aca30000 	sw	v1,0(a1)
d5400b00:	8c990000 	lw	t9,0(a0)
d5400b04:	0326c025 	or	t8,t9,a2
d5400b08:	ac980000 	sw	t8,0(a0)
d5400b0c:	1000ff57 	b	d540086c <fm_init_hw+0x48>
d5400b10:	2d040020 	sltiu	a0,t0,32
d5400b14:	3c07b01c 	lui	a3,0xb01c
d5400b18:	34e20014 	ori	v0,a3,0x14
d5400b1c:	01031804 	sllv	v1,v1,t0
d5400b20:	8c4d0000 	lw	t5,0(v0)
d5400b24:	00037027 	nor	t6,zero,v1
d5400b28:	01ae4024 	and	t0,t5,t6
d5400b2c:	ac480000 	sw	t0,0(v0)
d5400b30:	1000ff56 	b	d540088c <fm_init_hw+0x68>
d5400b34:	00000000 	nop
d5400b38:	3c09b01c 	lui	t1,0xb01c
d5400b3c:	35220014 	ori	v0,t1,0x14
d5400b40:	8c430000 	lw	v1,0(v0)
d5400b44:	00a62004 	sllv	a0,a2,a1
d5400b48:	00645025 	or	t2,v1,a0
d5400b4c:	ac4a0000 	sw	t2,0(v0)
d5400b50:	1000ffe1 	b	d5400ad8 <fm_init_hw+0x2b4>
d5400b54:	00000000 	nop
d5400b58:	356c0010 	ori	t4,t3,0x10
d5400b5c:	8d8e0000 	lw	t6,0(t4)
d5400b60:	01063004 	sllv	a2,a2,t0
d5400b64:	00067827 	nor	t7,zero,a2
d5400b68:	01cf6824 	and	t5,t6,t7
d5400b6c:	ad8d0000 	sw	t5,0(t4)
d5400b70:	3564000c 	ori	a0,t3,0xc
d5400b74:	8c990000 	lw	t9,0(a0)
d5400b78:	0326c025 	or	t8,t9,a2
d5400b7c:	ac980000 	sw	t8,0(a0)
d5400b80:	1000ff3a 	b	d540086c <fm_init_hw+0x48>
d5400b84:	2d040020 	sltiu	a0,t0,32
d5400b88:	1500ff40 	bnez	t0,d540088c <fm_init_hw+0x68>
d5400b8c:	3c05b002 	lui	a1,0xb002
d5400b90:	34b80018 	ori	t8,a1,0x18
d5400b94:	8f060000 	lw	a2,0(t8)
d5400b98:	241ffffb 	li	ra,-5
d5400b9c:	00dfc824 	and	t9,a2,ra
d5400ba0:	af190000 	sw	t9,0(t8)
d5400ba4:	1000ff39 	b	d540088c <fm_init_hw+0x68>
d5400ba8:	00000000 	nop
d5400bac:	14a0ff44 	bnez	a1,d54008c0 <fm_init_hw+0x9c>
d5400bb0:	3c07b002 	lui	a3,0xb002
d5400bb4:	34e40018 	ori	a0,a3,0x18
d5400bb8:	8c8c0000 	lw	t4,0(a0)
d5400bbc:	358b0004 	ori	t3,t4,0x4
d5400bc0:	ac8b0000 	sw	t3,0(a0)
d5400bc4:	0d500726 	jal	d5401c98 <mdelay>
d5400bc8:	24040005 	li	a0,5
d5400bcc:	1000ff3f 	b	d54008cc <fm_init_hw+0xa8>
d5400bd0:	3c0ed540 	lui	t6,0xd540

d5400bd4 <fm_exit_hw>:
d5400bd4:	27bdffe8 	addiu	sp,sp,-24
d5400bd8:	afbf0010 	sw	ra,16(sp)
d5400bdc:	0d5000c7 	jal	d540031c <_enter_standby>
d5400be0:	24040001 	li	a0,1
d5400be4:	3c03d540 	lui	v1,0xd540
d5400be8:	8c64314c 	lw	a0,12620(v1)
d5400bec:	10800013 	beqz	a0,d5400c3c <fm_exit_hw+0x68>
d5400bf0:	3c06d540 	lui	a2,0xd540
d5400bf4:	8cc530a4 	lw	a1,12452(a2)
d5400bf8:	2ca20020 	sltiu	v0,a1,32
d5400bfc:	1040000f 	beqz	v0,d5400c3c <fm_exit_hw+0x68>
d5400c00:	24060001 	li	a2,1
d5400c04:	3c09b01c 	lui	t1,0xb01c
d5400c08:	00a44004 	sllv	t0,a0,a1
d5400c0c:	35270004 	ori	a3,t1,0x4
d5400c10:	10860010 	beq	a0,a2,d5400c54 <fm_exit_hw+0x80>
d5400c14:	00081827 	nor	v1,zero,t0
d5400c18:	3c0cb01c 	lui	t4,0xb01c
d5400c1c:	00a65804 	sllv	t3,a2,a1
d5400c20:	240a0002 	li	t2,2
d5400c24:	35870010 	ori	a3,t4,0x10
d5400c28:	108a000a 	beq	a0,t2,d5400c54 <fm_exit_hw+0x80>
d5400c2c:	000b1827 	nor	v1,zero,t3
d5400c30:	24070003 	li	a3,3
d5400c34:	10870010 	beq	a0,a3,d5400c78 <fm_exit_hw+0xa4>
d5400c38:	3c0db002 	lui	t5,0xb002
d5400c3c:	0d5000d4 	jal	d5400350 <fm_set_clk_source>
d5400c40:	00002021 	move	a0,zero
d5400c44:	8fbf0010 	lw	ra,16(sp)
d5400c48:	00001021 	move	v0,zero
d5400c4c:	03e00008 	jr	ra
d5400c50:	27bd0018 	addiu	sp,sp,24
d5400c54:	8ce50000 	lw	a1,0(a3)
d5400c58:	00a32024 	and	a0,a1,v1
d5400c5c:	ace40000 	sw	a0,0(a3)
d5400c60:	0d5000d4 	jal	d5400350 <fm_set_clk_source>
d5400c64:	00002021 	move	a0,zero
d5400c68:	8fbf0010 	lw	ra,16(sp)
d5400c6c:	00001021 	move	v0,zero
d5400c70:	03e00008 	jr	ra
d5400c74:	27bd0018 	addiu	sp,sp,24
d5400c78:	14a0fff0 	bnez	a1,d5400c3c <fm_exit_hw+0x68>
d5400c7c:	35a40018 	ori	a0,t5,0x18
d5400c80:	8c9f0000 	lw	ra,0(a0)
d5400c84:	2403ff9f 	li	v1,-97
d5400c88:	03e3c824 	and	t9,ra,v1
d5400c8c:	372f0020 	ori	t7,t9,0x20
d5400c90:	2418fff7 	li	t8,-9
d5400c94:	01f87024 	and	t6,t7,t8
d5400c98:	ac8e0000 	sw	t6,0(a0)
d5400c9c:	1000ffe7 	b	d5400c3c <fm_exit_hw+0x68>
d5400ca0:	00000000 	nop

d5400ca4 <fm_read>:
d5400ca4:	03e00008 	jr	ra
d5400ca8:	00001021 	move	v0,zero

d5400cac <fm_write>:
d5400cac:	03e00008 	jr	ra
d5400cb0:	00001021 	move	v0,zero

d5400cb4 <fm_ioctl>:
d5400cb4:	00c02021 	move	a0,a2
d5400cb8:	0950039f 	j	d5400e7c <fm_ioctl_inner>
d5400cbc:	00e02821 	move	a1,a3

d5400cc0 <fm_open>:
d5400cc0:	09500420 	j	d5401080 <fm_open_inner>
d5400cc4:	00000000 	nop

d5400cc8 <fm_release>:
d5400cc8:	09500478 	j	d54011e0 <fm_release_inner>
d5400ccc:	00000000 	nop

d5400cd0 <fm_module_init>:
d5400cd0:	27bdffd8 	addiu	sp,sp,-40
d5400cd4:	24040001 	li	a0,1
d5400cd8:	afbf0020 	sw	ra,32(sp)
d5400cdc:	afb1001c 	sw	s1,28(sp)
d5400ce0:	0d5000f9 	jal	d54003e4 <fm_enter_standby>
d5400ce4:	afb00018 	sw	s0,24(sp)
d5400ce8:	3c02d540 	lui	v0,0xd540
d5400cec:	3c06d540 	lui	a2,0xd540
d5400cf0:	244520ac 	addiu	a1,v0,8364
d5400cf4:	24c63068 	addiu	a2,a2,12392
d5400cf8:	0d50072f 	jal	d5401cbc <register_chrdev>
d5400cfc:	240400ef 	li	a0,239
d5400d00:	3c11d540 	lui	s1,0xd540
d5400d04:	3c05d540 	lui	a1,0xd540
d5400d08:	3c07d540 	lui	a3,0xd540
d5400d0c:	00408021 	move	s0,v0
d5400d10:	26243048 	addiu	a0,s1,12360
d5400d14:	24a520b0 	addiu	a1,a1,8368
d5400d18:	24e71e80 	addiu	a3,a3,7808
d5400d1c:	04400012 	bltz	v0,d5400d68 <fm_module_init+0x98>
d5400d20:	24060128 	li	a2,296
d5400d24:	0d500735 	jal	d5401cd4 <driver_register>
d5400d28:	00000000 	nop
d5400d2c:	00408021 	move	s0,v0
d5400d30:	3c09d540 	lui	t1,0xd540
d5400d34:	3c08d540 	lui	t0,0xd540
d5400d38:	3c03d540 	lui	v1,0xd540
d5400d3c:	252420bc 	addiu	a0,t1,8380
d5400d40:	250520b0 	addiu	a1,t0,8368
d5400d44:	24671e80 	addiu	a3,v1,7808
d5400d48:	2406012e 	li	a2,302
d5400d4c:	06000011 	bltz	s0,d5400d94 <fm_module_init+0xc4>
d5400d50:	00001021 	move	v0,zero
d5400d54:	8fbf0020 	lw	ra,32(sp)
d5400d58:	8fb1001c 	lw	s1,28(sp)
d5400d5c:	8fb00018 	lw	s0,24(sp)
d5400d60:	03e00008 	jr	ra
d5400d64:	27bd0028 	addiu	sp,sp,40
d5400d68:	3c04d540 	lui	a0,0xd540
d5400d6c:	240200ef 	li	v0,239
d5400d70:	248420f8 	addiu	a0,a0,8440
d5400d74:	0d500723 	jal	d5401c8c <printf>
d5400d78:	afa20010 	sw	v0,16(sp)
d5400d7c:	02001021 	move	v0,s0
d5400d80:	8fbf0020 	lw	ra,32(sp)
d5400d84:	8fb1001c 	lw	s1,28(sp)
d5400d88:	8fb00018 	lw	s0,24(sp)
d5400d8c:	03e00008 	jr	ra
d5400d90:	27bd0028 	addiu	sp,sp,40
d5400d94:	8e223048 	lw	v0,12360(s1)
d5400d98:	0d500723 	jal	d5401c8c <printf>
d5400d9c:	afa20010 	sw	v0,16(sp)
d5400da0:	1000fff7 	b	d5400d80 <fm_module_init+0xb0>
d5400da4:	02001021 	move	v0,s0

d5400da8 <cleanup_module>:
d5400da8:	3c04d540 	lui	a0,0xd540
d5400dac:	27bdffe8 	addiu	sp,sp,-24
d5400db0:	afbf0010 	sw	ra,16(sp)
d5400db4:	0d500738 	jal	d5401ce0 <driver_unregister>
d5400db8:	24843048 	addiu	a0,a0,12360
d5400dbc:	3c05d540 	lui	a1,0xd540
d5400dc0:	8fbf0010 	lw	ra,16(sp)
d5400dc4:	24a520ac 	addiu	a1,a1,8364
d5400dc8:	240400ef 	li	a0,239
d5400dcc:	09500732 	j	d5401cc8 <unregister_chrdev>
d5400dd0:	27bd0018 	addiu	sp,sp,24

d5400dd4 <fm_suspend>:
d5400dd4:	03e00008 	jr	ra
d5400dd8:	00001021 	move	v0,zero

d5400ddc <fm_resume>:
d5400ddc:	27bdffe8 	addiu	sp,sp,-24
d5400de0:	afbf0010 	sw	ra,16(sp)
d5400de4:	0d5000f9 	jal	d54003e4 <fm_enter_standby>
d5400de8:	24040001 	li	a0,1
d5400dec:	8fbf0010 	lw	ra,16(sp)
d5400df0:	00001021 	move	v0,zero
d5400df4:	03e00008 	jr	ra
d5400df8:	27bd0018 	addiu	sp,sp,24

d5400dfc <fm_shutdown>:
d5400dfc:	03e00008 	jr	ra
d5400e00:	00000000 	nop

d5400e04 <_fm_clk_cb>:
d5400e04:	8fa20010 	lw	v0,16(sp)
d5400e08:	24030001 	li	v1,1
d5400e0c:	10430005 	beq	v0,v1,d5400e24 <_fm_clk_cb+0x20>
d5400e10:	00a02021 	move	a0,a1
d5400e14:	50e30006 	beql	a3,v1,d5400e30 <_fm_clk_cb+0x2c>
d5400e18:	8c980004 	lw	t8,4(a0)
d5400e1c:	03e00008 	jr	ra
d5400e20:	00000000 	nop
d5400e24:	14e0fffd 	bnez	a3,d5400e1c <_fm_clk_cb+0x18>
d5400e28:	00000000 	nop
d5400e2c:	8c980004 	lw	t8,4(a0)
d5400e30:	8c990008 	lw	t9,8(a0)
d5400e34:	8c8f000c 	lw	t7,12(a0)
d5400e38:	73197002 	mul	t6,t8,t9
d5400e3c:	8c8d0000 	lw	t5,0(a0)
d5400e40:	71cf6002 	mul	t4,t6,t7
d5400e44:	240b03e8 	li	t3,1000
d5400e48:	01ac001b 	divu	zero,t5,t4
d5400e4c:	018001f4 	teq	t4,zero,0x7
d5400e50:	3c0851eb 	lui	t0,0x51eb
d5400e54:	3506851f 	ori	a2,t0,0x851f
d5400e58:	00005012 	mflo	t2
d5400e5c:	714b4802 	mul	t1,t2,t3
d5400e60:	25270063 	addiu	a3,t1,99
d5400e64:	00e60019 	multu	a3,a2
d5400e68:	00002810 	mfhi	a1
d5400e6c:	00051942 	srl	v1,a1,0x5
d5400e70:	2464000f 	addiu	a0,v1,15
d5400e74:	095004d6 	j	d5401358 <i2c_change_clk_div>
d5400e78:	00042102 	srl	a0,a0,0x4

d5400e7c <fm_ioctl_inner>:
d5400e7c:	27bdffe0 	addiu	sp,sp,-32
d5400e80:	2c820041 	sltiu	v0,a0,65
d5400e84:	afb20018 	sw	s2,24(sp)
d5400e88:	afb10014 	sw	s1,20(sp)
d5400e8c:	afbf001c 	sw	ra,28(sp)
d5400e90:	afb00010 	sw	s0,16(sp)
d5400e94:	00808821 	move	s1,a0
d5400e98:	10400008 	beqz	v0,d5400ebc <fm_ioctl_inner+0x40>
d5400e9c:	00a09021 	move	s2,a1
d5400ea0:	3c07d540 	lui	a3,0xd540
d5400ea4:	00043080 	sll	a2,a0,0x2
d5400ea8:	24e31ea0 	addiu	v1,a3,7840
d5400eac:	00c32821 	addu	a1,a2,v1
d5400eb0:	8ca40000 	lw	a0,0(a1)
d5400eb4:	00800008 	jr	a0
d5400eb8:	00000000 	nop
d5400ebc:	2411ffff 	li	s1,-1
d5400ec0:	02201021 	move	v0,s1
d5400ec4:	8fbf001c 	lw	ra,28(sp)
d5400ec8:	8fb20018 	lw	s2,24(sp)
d5400ecc:	8fb10014 	lw	s1,20(sp)
d5400ed0:	8fb00010 	lw	s0,16(sp)
d5400ed4:	03e00008 	jr	ra
d5400ed8:	27bd0020 	addiu	sp,sp,32
d5400edc:	3c10d540 	lui	s0,0xd540
d5400ee0:	8e183160 	lw	t8,12640(s0)
d5400ee4:	57000011 	bnezl	t8,d5400f2c <fm_ioctl_inner+0xb0>
d5400ee8:	02202021 	move	a0,s1
d5400eec:	3c1fd540 	lui	ra,0xd540
d5400ef0:	3c02d540 	lui	v0,0xd540
d5400ef4:	3c04d540 	lui	a0,0xd540
d5400ef8:	24842140 	addiu	a0,a0,8512
d5400efc:	24452134 	addiu	a1,v0,8500
d5400f00:	27e71e90 	addiu	a3,ra,7824
d5400f04:	0d500723 	jal	d5401c8c <printf>
d5400f08:	24060093 	li	a2,147
d5400f0c:	3c19d540 	lui	t9,0xd540
d5400f10:	0d50073b 	jal	d5401cec <kernel_sym>
d5400f14:	27242160 	addiu	a0,t9,8544
d5400f18:	10400003 	beqz	v0,d5400f28 <fm_ioctl_inner+0xac>
d5400f1c:	ae023160 	sw	v0,12640(s0)
d5400f20:	0040f809 	jalr	v0
d5400f24:	00000000 	nop
d5400f28:	02202021 	move	a0,s1
d5400f2c:	0d500101 	jal	d5400404 <fm_ioctl_hw>
d5400f30:	02402821 	move	a1,s2
d5400f34:	00408821 	move	s1,v0
d5400f38:	02201021 	move	v0,s1
d5400f3c:	8fbf001c 	lw	ra,28(sp)
d5400f40:	8fb20018 	lw	s2,24(sp)
d5400f44:	8fb10014 	lw	s1,20(sp)
d5400f48:	8fb00010 	lw	s0,16(sp)
d5400f4c:	03e00008 	jr	ra
d5400f50:	27bd0020 	addiu	sp,sp,32
d5400f54:	02202021 	move	a0,s1
d5400f58:	0d500101 	jal	d5400404 <fm_ioctl_hw>
d5400f5c:	00002821 	move	a1,zero
d5400f60:	1000fff5 	b	d5400f38 <fm_ioctl_inner+0xbc>
d5400f64:	00408821 	move	s1,v0
d5400f68:	02202021 	move	a0,s1
d5400f6c:	0d500101 	jal	d5400404 <fm_ioctl_hw>
d5400f70:	02402821 	move	a1,s2
d5400f74:	2405fffb 	li	a1,-5
d5400f78:	1045ffd1 	beq	v0,a1,d5400ec0 <fm_ioctl_inner+0x44>
d5400f7c:	00408821 	move	s1,v0
d5400f80:	3c06d540 	lui	a2,0xd540
d5400f84:	1000ffce 	b	d5400ec0 <fm_ioctl_inner+0x44>
d5400f88:	acd23088 	sw	s2,12424(a2)
d5400f8c:	3c10d540 	lui	s0,0xd540
d5400f90:	02202021 	move	a0,s1
d5400f94:	0d500101 	jal	d5400404 <fm_ioctl_hw>
d5400f98:	26053088 	addiu	a1,s0,12424
d5400f9c:	8e0f3088 	lw	t7,12424(s0)
d5400fa0:	00408821 	move	s1,v0
d5400fa4:	1000ffc6 	b	d5400ec0 <fm_ioctl_inner+0x44>
d5400fa8:	ae4f0000 	sw	t7,0(s2)
d5400fac:	3c0ed540 	lui	t6,0xd540
d5400fb0:	02202021 	move	a0,s1
d5400fb4:	0d500101 	jal	d5400404 <fm_ioctl_hw>
d5400fb8:	25c53094 	addiu	a1,t6,12436
d5400fbc:	3c0dd540 	lui	t5,0xd540
d5400fc0:	8da33094 	lw	v1,12436(t5)
d5400fc4:	00408821 	move	s1,v0
d5400fc8:	1000ffbd 	b	d5400ec0 <fm_ioctl_inner+0x44>
d5400fcc:	ae430000 	sw	v1,0(s2)
d5400fd0:	3c0cd540 	lui	t4,0xd540
d5400fd4:	02202021 	move	a0,s1
d5400fd8:	0d500101 	jal	d5400404 <fm_ioctl_hw>
d5400fdc:	25853090 	addiu	a1,t4,12432
d5400fe0:	3c0bd540 	lui	t3,0xd540
d5400fe4:	8d633090 	lw	v1,12432(t3)
d5400fe8:	00408821 	move	s1,v0
d5400fec:	1000ffb4 	b	d5400ec0 <fm_ioctl_inner+0x44>
d5400ff0:	ae430000 	sw	v1,0(s2)
d5400ff4:	02202021 	move	a0,s1
d5400ff8:	3c11d540 	lui	s1,0xd540
d5400ffc:	0d500101 	jal	d5400404 <fm_ioctl_hw>
d5401000:	26253088 	addiu	a1,s1,12424
d5401004:	1000ffcc 	b	d5400f38 <fm_ioctl_inner+0xbc>
d5401008:	00408821 	move	s1,v0
d540100c:	02202021 	move	a0,s1
d5401010:	0d500101 	jal	d5400404 <fm_ioctl_hw>
d5401014:	02402821 	move	a1,s2
d5401018:	1440ffa9 	bnez	v0,d5400ec0 <fm_ioctl_inner+0x44>
d540101c:	00408821 	move	s1,v0
d5401020:	3c03d540 	lui	v1,0xd540
d5401024:	1000ffa6 	b	d5400ec0 <fm_ioctl_inner+0x44>
d5401028:	ac723094 	sw	s2,12436(v1)
d540102c:	3c0ad540 	lui	t2,0xd540
d5401030:	25503088 	addiu	s0,t2,12424
d5401034:	02202021 	move	a0,s1
d5401038:	0d500101 	jal	d5400404 <fm_ioctl_hw>
d540103c:	02002821 	move	a1,s0
d5401040:	02402021 	move	a0,s2
d5401044:	02002821 	move	a1,s0
d5401048:	24060014 	li	a2,20
d540104c:	0d50072c 	jal	d5401cb0 <memcpy>
d5401050:	00408821 	move	s1,v0
d5401054:	1000ff9b 	b	d5400ec4 <fm_ioctl_inner+0x48>
d5401058:	02201021 	move	v0,s1
d540105c:	3c09d540 	lui	t1,0xd540
d5401060:	02202021 	move	a0,s1
d5401064:	0d500101 	jal	d5400404 <fm_ioctl_hw>
d5401068:	2525308c 	addiu	a1,t1,12428
d540106c:	3c08d540 	lui	t0,0xd540
d5401070:	8d03308c 	lw	v1,12428(t0)
d5401074:	00408821 	move	s1,v0
d5401078:	1000ff91 	b	d5400ec0 <fm_ioctl_inner+0x44>
d540107c:	ae430000 	sw	v1,0(s2)

d5401080 <fm_open_inner>:
d5401080:	27bdffd0 	addiu	sp,sp,-48
d5401084:	afb00020 	sw	s0,32(sp)
d5401088:	afbf0028 	sw	ra,40(sp)
d540108c:	afb10024 	sw	s1,36(sp)
d5401090:	3c10d540 	lui	s0,0xd540
d5401094:	8e023150 	lw	v0,12624(s0)
d5401098:	18400009 	blez	v0,d54010c0 <fm_open_inner+0x40>
d540109c:	24420001 	addiu	v0,v0,1
d54010a0:	ae023150 	sw	v0,12624(s0)
d54010a4:	00001821 	move	v1,zero
d54010a8:	8fbf0028 	lw	ra,40(sp)
d54010ac:	8fb10024 	lw	s1,36(sp)
d54010b0:	8fb00020 	lw	s0,32(sp)
d54010b4:	00601021 	move	v0,v1
d54010b8:	03e00008 	jr	ra
d54010bc:	27bd0030 	addiu	sp,sp,48
d54010c0:	3c05d540 	lui	a1,0xd540
d54010c4:	24a5217c 	addiu	a1,a1,8572
d54010c8:	2404001a 	li	a0,26
d54010cc:	0d50074a 	jal	d5401d28 <get_gpio>
d54010d0:	27a60010 	addiu	a2,sp,16
d54010d4:	10400034 	beqz	v0,d54011a8 <fm_open_inner+0x128>
d54010d8:	83a70016 	lb	a3,22(sp)
d54010dc:	3c0bd540 	lui	t3,0xd540
d54010e0:	25652184 	addiu	a1,t3,8580
d54010e4:	2404001a 	li	a0,26
d54010e8:	0d50074a 	jal	d5401d28 <get_gpio>
d54010ec:	27a60010 	addiu	a2,sp,16
d54010f0:	14400006 	bnez	v0,d540110c <fm_open_inner+0x8c>
d54010f4:	83ad0014 	lb	t5,20(sp)
d54010f8:	8faf0010 	lw	t7,16(sp)
d54010fc:	3c0ed540 	lui	t6,0xd540
d5401100:	3c0cd540 	lui	t4,0xd540
d5401104:	adcf3148 	sw	t7,12616(t6)
d5401108:	ad8d30a0 	sw	t5,12448(t4)
d540110c:	0d500209 	jal	d5400824 <fm_init_hw>
d5401110:	00002021 	move	a0,zero
d5401114:	14400004 	bnez	v0,d5401128 <fm_open_inner+0xa8>
d5401118:	00408821 	move	s1,v0
d540111c:	8e193150 	lw	t9,12624(s0)
d5401120:	27380001 	addiu	t8,t9,1
d5401124:	ae183150 	sw	t8,12624(s0)
d5401128:	3c02d540 	lui	v0,0xd540
d540112c:	0d50073b 	jal	d5401cec <kernel_sym>
d5401130:	24442190 	addiu	a0,v0,8592
d5401134:	3c03d540 	lui	v1,0xd540
d5401138:	246421a4 	addiu	a0,v1,8612
d540113c:	3c10d540 	lui	s0,0xd540
d5401140:	0d50073b 	jal	d5401cec <kernel_sym>
d5401144:	ae023154 	sw	v0,12628(s0)
d5401148:	3c05d540 	lui	a1,0xd540
d540114c:	3c1fd540 	lui	ra,0xd540
d5401150:	afe23158 	sw	v0,12632(ra)
d5401154:	0d50073b 	jal	d5401cec <kernel_sym>
d5401158:	24a421b4 	addiu	a0,a1,8628
d540115c:	8e073154 	lw	a3,12628(s0)
d5401160:	3c10d540 	lui	s0,0xd540
d5401164:	14e00008 	bnez	a3,d5401188 <fm_open_inner+0x108>
d5401168:	ae02315c 	sw	v0,12636(s0)
d540116c:	02201821 	move	v1,s1
d5401170:	8fbf0028 	lw	ra,40(sp)
d5401174:	8fb10024 	lw	s1,36(sp)
d5401178:	8fb00020 	lw	s0,32(sp)
d540117c:	00601021 	move	v0,v1
d5401180:	03e00008 	jr	ra
d5401184:	27bd0030 	addiu	sp,sp,48
d5401188:	3c08d540 	lui	t0,0xd540
d540118c:	3c06d540 	lui	a2,0xd540
d5401190:	25050e04 	addiu	a1,t0,3588
d5401194:	24c621c0 	addiu	a2,a2,8640
d5401198:	00e0f809 	jalr	a3
d540119c:	2404000b 	li	a0,11
d54011a0:	1000fff3 	b	d5401170 <fm_open_inner+0xf0>
d54011a4:	02201821 	move	v1,s1
d54011a8:	83a80014 	lb	t0,20(sp)
d54011ac:	8faa0010 	lw	t2,16(sp)
d54011b0:	3c04d540 	lui	a0,0xd540
d54011b4:	3c09d540 	lui	t1,0xd540
d54011b8:	3c06d540 	lui	a2,0xd540
d54011bc:	3c03d540 	lui	v1,0xd540
d54011c0:	248421c4 	addiu	a0,a0,8644
d54011c4:	00e02821 	move	a1,a3
d54011c8:	ad2a314c 	sw	t2,12620(t1)
d54011cc:	acc830a4 	sw	t0,12452(a2)
d54011d0:	0d500723 	jal	d5401c8c <printf>
d54011d4:	ac67309c 	sw	a3,12444(v1)
d54011d8:	1000ffc1 	b	d54010e0 <fm_open_inner+0x60>
d54011dc:	3c0bd540 	lui	t3,0xd540

d54011e0 <fm_release_inner>:
d54011e0:	3c08d540 	lui	t0,0xd540
d54011e4:	8d023150 	lw	v0,12624(t0)
d54011e8:	27bdffe8 	addiu	sp,sp,-24
d54011ec:	3c04d540 	lui	a0,0xd540
d54011f0:	3c05d540 	lui	a1,0xd540
d54011f4:	3c07d540 	lui	a3,0xd540
d54011f8:	afbf0014 	sw	ra,20(sp)
d54011fc:	afb00010 	sw	s0,16(sp)
d5401200:	248421e4 	addiu	a0,a0,8676
d5401204:	24a52134 	addiu	a1,a1,8500
d5401208:	24e71fa4 	addiu	a3,a3,8100
d540120c:	24060129 	li	a2,297
d5401210:	1040001a 	beqz	v0,d540127c <fm_release_inner+0x9c>
d5401214:	2443ffff 	addiu	v1,v0,-1
d5401218:	ad033150 	sw	v1,12624(t0)
d540121c:	18600005 	blez	v1,d5401234 <fm_release_inner+0x54>
d5401220:	00001021 	move	v0,zero
d5401224:	8fbf0014 	lw	ra,20(sp)
d5401228:	8fb00010 	lw	s0,16(sp)
d540122c:	03e00008 	jr	ra
d5401230:	27bd0018 	addiu	sp,sp,24
d5401234:	0d5002f5 	jal	d5400bd4 <fm_exit_hw>
d5401238:	00000000 	nop
d540123c:	3c06d540 	lui	a2,0xd540
d5401240:	00408021 	move	s0,v0
d5401244:	8cc23158 	lw	v0,12632(a2)
d5401248:	3c03d540 	lui	v1,0xd540
d540124c:	246521c0 	addiu	a1,v1,8640
d5401250:	14400006 	bnez	v0,d540126c <fm_release_inner+0x8c>
d5401254:	2404000b 	li	a0,11
d5401258:	02001021 	move	v0,s0
d540125c:	8fbf0014 	lw	ra,20(sp)
d5401260:	8fb00010 	lw	s0,16(sp)
d5401264:	03e00008 	jr	ra
d5401268:	27bd0018 	addiu	sp,sp,24
d540126c:	0040f809 	jalr	v0
d5401270:	00000000 	nop
d5401274:	1000fff9 	b	d540125c <fm_release_inner+0x7c>
d5401278:	02001021 	move	v0,s0
d540127c:	0d500723 	jal	d5401c8c <printf>
d5401280:	00000000 	nop
d5401284:	8fbf0014 	lw	ra,20(sp)
d5401288:	8fb00010 	lw	s0,16(sp)
d540128c:	2402ffff 	li	v0,-1
d5401290:	03e00008 	jr	ra
d5401294:	27bd0018 	addiu	sp,sp,24

d5401298 <i2c_get_gpio>:
d5401298:	03e00008 	jr	ra
d540129c:	00000000 	nop

d54012a0 <i2c_release_gpio>:
d54012a0:	03e00008 	jr	ra
d54012a4:	00000000 	nop

d54012a8 <_wait_tcb>:
d54012a8:	27bdffe0 	addiu	sp,sp,-32
d54012ac:	afb10014 	sw	s1,20(sp)
d54012b0:	afbf0018 	sw	ra,24(sp)
d54012b4:	afb00010 	sw	s0,16(sp)
d54012b8:	3c02d540 	lui	v0,0xd540
d54012bc:	3c03d540 	lui	v1,0xd540
d54012c0:	8c5030ac 	lw	s0,12460(v0)
d54012c4:	2471316c 	addiu	s1,v1,12652
d54012c8:	0d500729 	jal	d5401ca4 <udelay>
d54012cc:	24040001 	li	a0,1
d54012d0:	8e25000c 	lw	a1,12(s1)
d54012d4:	2610ffff 	addiu	s0,s0,-1
d54012d8:	8ca80000 	lw	t0,0(a1)
d54012dc:	0010202b 	sltu	a0,zero,s0
d54012e0:	31020080 	andi	v0,t0,0x80
d54012e4:	2c470001 	sltiu	a3,v0,1
d54012e8:	00e43024 	and	a2,a3,a0
d54012ec:	14c0fff6 	bnez	a2,d54012c8 <_wait_tcb+0x20>
d54012f0:	34490080 	ori	t1,v0,0x80
d54012f4:	aca90000 	sw	t1,0(a1)
d54012f8:	12000006 	beqz	s0,d5401314 <_wait_tcb+0x6c>
d54012fc:	00001021 	move	v0,zero
d5401300:	8fbf0018 	lw	ra,24(sp)
d5401304:	8fb10014 	lw	s1,20(sp)
d5401308:	8fb00010 	lw	s0,16(sp)
d540130c:	03e00008 	jr	ra
d5401310:	27bd0020 	addiu	sp,sp,32
d5401314:	3c0bd540 	lui	t3,0xd540
d5401318:	3c0ad540 	lui	t2,0xd540
d540131c:	3c05d540 	lui	a1,0xd540
d5401320:	25642240 	addiu	a0,t3,8768
d5401324:	24a52274 	addiu	a1,a1,8820
d5401328:	25471fb8 	addiu	a3,t2,8120
d540132c:	0d500723 	jal	d5401c8c <printf>
d5401330:	2406009d 	li	a2,157
d5401334:	1000fff2 	b	d5401300 <_wait_tcb+0x58>
d5401338:	2402ffff 	li	v0,-1

d540133c <_wait_ack>:
d540133c:	3c05d540 	lui	a1,0xd540
d5401340:	8ca43178 	lw	a0,12664(a1)
d5401344:	8c820000 	lw	v0,0(a0)
d5401348:	30430001 	andi	v1,v0,0x1
d540134c:	2402ffff 	li	v0,-1
d5401350:	03e00008 	jr	ra
d5401354:	0003100b 	movn	v0,zero,v1

d5401358 <i2c_change_clk_div>:
d5401358:	3c06d540 	lui	a2,0xd540
d540135c:	8cc53174 	lw	a1,12660(a2)
d5401360:	2c830002 	sltiu	v1,a0,2
d5401364:	24020002 	li	v0,2
d5401368:	0083100a 	movz	v0,a0,v1
d540136c:	aca20000 	sw	v0,0(a1)
d5401370:	03e00008 	jr	ra
d5401374:	00000000 	nop

d5401378 <i2c_reset>:
d5401378:	27bdffe8 	addiu	sp,sp,-24
d540137c:	3c04d540 	lui	a0,0xd540
d5401380:	afbf0014 	sw	ra,20(sp)
d5401384:	afb00010 	sw	s0,16(sp)
d5401388:	2490316c 	addiu	s0,a0,12652
d540138c:	8e050004 	lw	a1,4(s0)
d5401390:	24040001 	li	a0,1
d5401394:	aca00000 	sw	zero,0(a1)
d5401398:	0d500729 	jal	d5401ca4 <udelay>
d540139c:	00000000 	nop
d54013a0:	8e030004 	lw	v1,4(s0)
d54013a4:	24020080 	li	v0,128
d54013a8:	8fbf0014 	lw	ra,20(sp)
d54013ac:	8fb00010 	lw	s0,16(sp)
d54013b0:	ac620000 	sw	v0,0(v1)
d54013b4:	24040001 	li	a0,1
d54013b8:	09500729 	j	d5401ca4 <udelay>
d54013bc:	27bd0018 	addiu	sp,sp,24

d54013c0 <i2c_start>:
d54013c0:	27bdffe8 	addiu	sp,sp,-24
d54013c4:	3c06d540 	lui	a2,0xd540
d54013c8:	afbf0010 	sw	ra,16(sp)
d54013cc:	24c2316c 	addiu	v0,a2,12652
d54013d0:	8c450014 	lw	a1,20(v0)
d54013d4:	24030086 	li	v1,134
d54013d8:	aca40000 	sw	a0,0(a1)
d54013dc:	8c440004 	lw	a0,4(v0)
d54013e0:	ac830000 	sw	v1,0(a0)
d54013e4:	0d5004aa 	jal	d54012a8 <_wait_tcb>
d54013e8:	00000000 	nop
d54013ec:	10400003 	beqz	v0,d54013fc <i2c_start+0x3c>
d54013f0:	8fbf0010 	lw	ra,16(sp)
d54013f4:	03e00008 	jr	ra
d54013f8:	27bd0018 	addiu	sp,sp,24
d54013fc:	0d5004cf 	jal	d540133c <_wait_ack>
d5401400:	00000000 	nop
d5401404:	8fbf0010 	lw	ra,16(sp)
d5401408:	03e00008 	jr	ra
d540140c:	27bd0018 	addiu	sp,sp,24

d5401410 <i2c_restart>:
d5401410:	27bdffe8 	addiu	sp,sp,-24
d5401414:	3c06d540 	lui	a2,0xd540
d5401418:	afbf0010 	sw	ra,16(sp)
d540141c:	24c2316c 	addiu	v0,a2,12652
d5401420:	8c450014 	lw	a1,20(v0)
d5401424:	2403008e 	li	v1,142
d5401428:	aca40000 	sw	a0,0(a1)
d540142c:	8c440004 	lw	a0,4(v0)
d5401430:	ac830000 	sw	v1,0(a0)
d5401434:	0d5004aa 	jal	d54012a8 <_wait_tcb>
d5401438:	00000000 	nop
d540143c:	10400003 	beqz	v0,d540144c <i2c_restart+0x3c>
d5401440:	8fbf0010 	lw	ra,16(sp)
d5401444:	03e00008 	jr	ra
d5401448:	27bd0018 	addiu	sp,sp,24
d540144c:	0d5004cf 	jal	d540133c <_wait_ack>
d5401450:	00000000 	nop
d5401454:	8fbf0010 	lw	ra,16(sp)
d5401458:	03e00008 	jr	ra
d540145c:	27bd0018 	addiu	sp,sp,24

d5401460 <i2c_stop>:
d5401460:	27bdffe0 	addiu	sp,sp,-32
d5401464:	3c05d540 	lui	a1,0xd540
d5401468:	afb20018 	sw	s2,24(sp)
d540146c:	afbf001c 	sw	ra,28(sp)
d5401470:	afb10014 	sw	s1,20(sp)
d5401474:	afb00010 	sw	s0,16(sp)
d5401478:	24b2316c 	addiu	s2,a1,12652
d540147c:	8e440004 	lw	a0,4(s2)
d5401480:	3c02d540 	lui	v0,0xd540
d5401484:	2403008b 	li	v1,139
d5401488:	8c5030a8 	lw	s0,12456(v0)
d540148c:	ac830000 	sw	v1,0(a0)
d5401490:	0d500729 	jal	d5401ca4 <udelay>
d5401494:	24040001 	li	a0,1
d5401498:	8e4a000c 	lw	t2,12(s2)
d540149c:	2610ffff 	addiu	s0,s0,-1
d54014a0:	8d510000 	lw	s1,0(t2)
d54014a4:	0010402b 	sltu	t0,zero,s0
d54014a8:	32290010 	andi	t1,s1,0x10
d54014ac:	2d270001 	sltiu	a3,t1,1
d54014b0:	00e83024 	and	a2,a3,t0
d54014b4:	14c0fff6 	bnez	a2,d5401490 <i2c_stop+0x30>
d54014b8:	00000000 	nop
d54014bc:	1200000a 	beqz	s0,d54014e8 <i2c_stop+0x88>
d54014c0:	362f0010 	ori	t7,s1,0x10
d54014c4:	8e4e000c 	lw	t6,12(s2)
d54014c8:	8fbf001c 	lw	ra,28(sp)
d54014cc:	8fb20018 	lw	s2,24(sp)
d54014d0:	8fb10014 	lw	s1,20(sp)
d54014d4:	8fb00010 	lw	s0,16(sp)
d54014d8:	27bd0020 	addiu	sp,sp,32
d54014dc:	adcf0000 	sw	t7,0(t6)
d54014e0:	03e00008 	jr	ra
d54014e4:	00000000 	nop
d54014e8:	3c0dd540 	lui	t5,0xd540
d54014ec:	3c0cd540 	lui	t4,0xd540
d54014f0:	3c0bd540 	lui	t3,0xd540
d54014f4:	25a42280 	addiu	a0,t5,8832
d54014f8:	25852274 	addiu	a1,t4,8820
d54014fc:	25671fc4 	addiu	a3,t3,8132
d5401500:	0d500723 	jal	d5401c8c <printf>
d5401504:	24060166 	li	a2,358
d5401508:	8e4e000c 	lw	t6,12(s2)
d540150c:	362f0010 	ori	t7,s1,0x10
d5401510:	8fbf001c 	lw	ra,28(sp)
d5401514:	8fb20018 	lw	s2,24(sp)
d5401518:	8fb10014 	lw	s1,20(sp)
d540151c:	8fb00010 	lw	s0,16(sp)
d5401520:	27bd0020 	addiu	sp,sp,32
d5401524:	adcf0000 	sw	t7,0(t6)
d5401528:	03e00008 	jr	ra
d540152c:	00000000 	nop

d5401530 <i2c_write_byte>:
d5401530:	27bdffe8 	addiu	sp,sp,-24
d5401534:	3c07d540 	lui	a3,0xd540
d5401538:	afbf0010 	sw	ra,16(sp)
d540153c:	24e2316c 	addiu	v0,a3,12652
d5401540:	8c450014 	lw	a1,20(v0)
d5401544:	308600ff 	andi	a2,a0,0xff
d5401548:	aca60000 	sw	a2,0(a1)
d540154c:	8c440004 	lw	a0,4(v0)
d5401550:	24030082 	li	v1,130
d5401554:	ac830000 	sw	v1,0(a0)
d5401558:	0d5004aa 	jal	d54012a8 <_wait_tcb>
d540155c:	00000000 	nop
d5401560:	10400003 	beqz	v0,d5401570 <i2c_write_byte+0x40>
d5401564:	8fbf0010 	lw	ra,16(sp)
d5401568:	03e00008 	jr	ra
d540156c:	27bd0018 	addiu	sp,sp,24
d5401570:	0d5004cf 	jal	d540133c <_wait_ack>
d5401574:	00000000 	nop
d5401578:	8fbf0010 	lw	ra,16(sp)
d540157c:	03e00008 	jr	ra
d5401580:	27bd0018 	addiu	sp,sp,24

d5401584 <i2c_read_byte>:
d5401584:	27bdffe0 	addiu	sp,sp,-32
d5401588:	3c03d540 	lui	v1,0xd540
d540158c:	24020001 	li	v0,1
d5401590:	afb10014 	sw	s1,20(sp)
d5401594:	afb00010 	sw	s0,16(sp)
d5401598:	afbf0018 	sw	ra,24(sp)
d540159c:	2470316c 	addiu	s0,v1,12652
d54015a0:	10a20012 	beq	a1,v0,d54015ec <i2c_read_byte+0x68>
d54015a4:	00808821 	move	s1,a0
d54015a8:	8e030004 	lw	v1,4(s0)
d54015ac:	24020083 	li	v0,131
d54015b0:	ac620000 	sw	v0,0(v1)
d54015b4:	0d5004aa 	jal	d54012a8 <_wait_tcb>
d54015b8:	00000000 	nop
d54015bc:	0440000e 	bltz	v0,d54015f8 <i2c_read_byte+0x74>
d54015c0:	3c04d540 	lui	a0,0xd540
d54015c4:	8e080014 	lw	t0,20(s0)
d54015c8:	00002021 	move	a0,zero
d54015cc:	8d060000 	lw	a2,0(t0)
d54015d0:	a2260000 	sb	a2,0(s1)
d54015d4:	8fbf0018 	lw	ra,24(sp)
d54015d8:	8fb10014 	lw	s1,20(sp)
d54015dc:	8fb00010 	lw	s0,16(sp)
d54015e0:	00801021 	move	v0,a0
d54015e4:	03e00008 	jr	ra
d54015e8:	27bd0020 	addiu	sp,sp,32
d54015ec:	8e030004 	lw	v1,4(s0)
d54015f0:	1000ffef 	b	d54015b0 <i2c_read_byte+0x2c>
d54015f4:	24020082 	li	v0,130
d54015f8:	3c05d540 	lui	a1,0xd540
d54015fc:	3c07d540 	lui	a3,0xd540
d5401600:	248422b4 	addiu	a0,a0,8884
d5401604:	240601a6 	li	a2,422
d5401608:	24a52274 	addiu	a1,a1,8820
d540160c:	0d500723 	jal	d5401c8c <printf>
d5401610:	24e71fd0 	addiu	a3,a3,8144
d5401614:	1000ffef 	b	d54015d4 <i2c_read_byte+0x50>
d5401618:	2404ffff 	li	a0,-1

d540161c <i2c_puts>:
d540161c:	27bdffe0 	addiu	sp,sp,-32
d5401620:	afb10014 	sw	s1,20(sp)
d5401624:	afb00010 	sw	s0,16(sp)
d5401628:	afbf001c 	sw	ra,28(sp)
d540162c:	afb20018 	sw	s2,24(sp)
d5401630:	00c08021 	move	s0,a2
d5401634:	00a08821 	move	s1,a1
d5401638:	10c00011 	beqz	a2,d5401680 <i2c_puts+0x64>
d540163c:	2402ffff 	li	v0,-1
d5401640:	0d5004f0 	jal	d54013c0 <i2c_start>
d5401644:	00000000 	nop
d5401648:	04410008 	bgez	v0,d540166c <i2c_puts+0x50>
d540164c:	00409021 	move	s2,v0
d5401650:	1000001b 	b	d54016c0 <i2c_puts+0xa4>
d5401654:	3c04d540 	lui	a0,0xd540
d5401658:	0d50054c 	jal	d5401530 <i2c_write_byte>
d540165c:	2610ffff 	addiu	s0,s0,-1
d5401660:	00409021 	move	s2,v0
d5401664:	0440000c 	bltz	v0,d5401698 <i2c_puts+0x7c>
d5401668:	26310001 	addiu	s1,s1,1
d540166c:	5e00fffa 	bgtzl	s0,d5401658 <i2c_puts+0x3c>
d5401670:	92240000 	lbu	a0,0(s1)
d5401674:	0d500518 	jal	d5401460 <i2c_stop>
d5401678:	00000000 	nop
d540167c:	02401021 	move	v0,s2
d5401680:	8fbf001c 	lw	ra,28(sp)
d5401684:	8fb20018 	lw	s2,24(sp)
d5401688:	8fb10014 	lw	s1,20(sp)
d540168c:	8fb00010 	lw	s0,16(sp)
d5401690:	03e00008 	jr	ra
d5401694:	27bd0020 	addiu	sp,sp,32
d5401698:	3c06d540 	lui	a2,0xd540
d540169c:	3c03d540 	lui	v1,0xd540
d54016a0:	3c02d540 	lui	v0,0xd540
d54016a4:	24c42320 	addiu	a0,a2,8992
d54016a8:	24652274 	addiu	a1,v1,8820
d54016ac:	24471fe0 	addiu	a3,v0,8160
d54016b0:	0d500723 	jal	d5401c8c <printf>
d54016b4:	240601ce 	li	a2,462
d54016b8:	1000ffee 	b	d5401674 <i2c_puts+0x58>
d54016bc:	00000000 	nop
d54016c0:	3c05d540 	lui	a1,0xd540
d54016c4:	3c07d540 	lui	a3,0xd540
d54016c8:	248422e8 	addiu	a0,a0,8936
d54016cc:	24a52274 	addiu	a1,a1,8820
d54016d0:	24e71fe0 	addiu	a3,a3,8160
d54016d4:	0d500723 	jal	d5401c8c <printf>
d54016d8:	240601c5 	li	a2,453
d54016dc:	1000ffe5 	b	d5401674 <i2c_puts+0x58>
d54016e0:	00000000 	nop

d54016e4 <i2c_gets>:
d54016e4:	27bdffd8 	addiu	sp,sp,-40
d54016e8:	afb10014 	sw	s1,20(sp)
d54016ec:	afb00010 	sw	s0,16(sp)
d54016f0:	afbf0020 	sw	ra,32(sp)
d54016f4:	afb3001c 	sw	s3,28(sp)
d54016f8:	afb20018 	sw	s2,24(sp)
d54016fc:	00c08021 	move	s0,a2
d5401700:	00a08821 	move	s1,a1
d5401704:	10c00016 	beqz	a2,d5401760 <i2c_gets+0x7c>
d5401708:	2402ffff 	li	v0,-1
d540170c:	0d5004f0 	jal	d54013c0 <i2c_start>
d5401710:	00000000 	nop
d5401714:	04400023 	bltz	v0,d54017a4 <i2c_gets+0xc0>
d5401718:	00409021 	move	s2,v0
d540171c:	1a00000d 	blez	s0,d5401754 <i2c_gets+0x70>
d5401720:	24130001 	li	s3,1
d5401724:	02202021 	move	a0,s1
d5401728:	12130003 	beq	s0,s3,d5401738 <i2c_gets+0x54>
d540172c:	00002821 	move	a1,zero
d5401730:	02202021 	move	a0,s1
d5401734:	24050001 	li	a1,1
d5401738:	0d500561 	jal	d5401584 <i2c_read_byte>
d540173c:	2610ffff 	addiu	s0,s0,-1
d5401740:	00409021 	move	s2,v0
d5401744:	0440000d 	bltz	v0,d540177c <i2c_gets+0x98>
d5401748:	26310001 	addiu	s1,s1,1
d540174c:	1e00fff6 	bgtz	s0,d5401728 <i2c_gets+0x44>
d5401750:	02202021 	move	a0,s1
d5401754:	0d500518 	jal	d5401460 <i2c_stop>
d5401758:	00000000 	nop
d540175c:	02401021 	move	v0,s2
d5401760:	8fbf0020 	lw	ra,32(sp)
d5401764:	8fb3001c 	lw	s3,28(sp)
d5401768:	8fb20018 	lw	s2,24(sp)
d540176c:	8fb10014 	lw	s1,20(sp)
d5401770:	8fb00010 	lw	s0,16(sp)
d5401774:	03e00008 	jr	ra
d5401778:	27bd0028 	addiu	sp,sp,40
d540177c:	3c06d540 	lui	a2,0xd540
d5401780:	3c03d540 	lui	v1,0xd540
d5401784:	3c02d540 	lui	v0,0xd540
d5401788:	24c42358 	addiu	a0,a2,9048
d540178c:	24652274 	addiu	a1,v1,8820
d5401790:	24471fec 	addiu	a3,v0,8172
d5401794:	0d500723 	jal	d5401c8c <printf>
d5401798:	24060205 	li	a2,517
d540179c:	1000ffed 	b	d5401754 <i2c_gets+0x70>
d54017a0:	00000000 	nop
d54017a4:	3c04d540 	lui	a0,0xd540
d54017a8:	3c05d540 	lui	a1,0xd540
d54017ac:	3c07d540 	lui	a3,0xd540
d54017b0:	24842390 	addiu	a0,a0,9104
d54017b4:	24a52274 	addiu	a1,a1,8820
d54017b8:	24e71fec 	addiu	a3,a3,8172
d54017bc:	0d500723 	jal	d5401c8c <printf>
d54017c0:	240601f4 	li	a2,500
d54017c4:	1000ffe3 	b	d5401754 <i2c_gets+0x70>
d54017c8:	00000000 	nop

d54017cc <i2c_write_one_reg>:
d54017cc:	27bdffe0 	addiu	sp,sp,-32
d54017d0:	afb20018 	sw	s2,24(sp)
d54017d4:	afb10014 	sw	s1,20(sp)
d54017d8:	afb00010 	sw	s0,16(sp)
d54017dc:	00c09021 	move	s2,a2
d54017e0:	afbf001c 	sw	ra,28(sp)
d54017e4:	0d5004f0 	jal	d54013c0 <i2c_start>
d54017e8:	00a08021 	move	s0,a1
d54017ec:	3c05d540 	lui	a1,0xd540
d54017f0:	3c07d540 	lui	a3,0xd540
d54017f4:	00408821 	move	s1,v0
d54017f8:	320400ff 	andi	a0,s0,0xff
d54017fc:	24a52274 	addiu	a1,a1,8820
d5401800:	24e71ff8 	addiu	a3,a3,8184
d5401804:	0440002b 	bltz	v0,d54018b4 <i2c_write_one_reg+0xe8>
d5401808:	24060227 	li	a2,551
d540180c:	0d50054c 	jal	d5401530 <i2c_write_byte>
d5401810:	00000000 	nop
d5401814:	00408821 	move	s1,v0
d5401818:	3c06d540 	lui	a2,0xd540
d540181c:	3c03d540 	lui	v1,0xd540
d5401820:	3c02d540 	lui	v0,0xd540
d5401824:	24c423c8 	addiu	a0,a2,9160
d5401828:	24652274 	addiu	a1,v1,8820
d540182c:	24471ff8 	addiu	a3,v0,8184
d5401830:	06200022 	bltz	s1,d54018bc <i2c_write_one_reg+0xf0>
d5401834:	2406022e 	li	a2,558
d5401838:	0d50054c 	jal	d5401530 <i2c_write_byte>
d540183c:	92440001 	lbu	a0,1(s2)
d5401840:	3c0ad540 	lui	t2,0xd540
d5401844:	3c09d540 	lui	t1,0xd540
d5401848:	3c08d540 	lui	t0,0xd540
d540184c:	00408821 	move	s1,v0
d5401850:	25442400 	addiu	a0,t2,9216
d5401854:	25252274 	addiu	a1,t1,8820
d5401858:	25071ff8 	addiu	a3,t0,8184
d540185c:	04400017 	bltz	v0,d54018bc <i2c_write_one_reg+0xf0>
d5401860:	24060235 	li	a2,565
d5401864:	0d50054c 	jal	d5401530 <i2c_write_byte>
d5401868:	92440000 	lbu	a0,0(s2)
d540186c:	3c0dd540 	lui	t5,0xd540
d5401870:	3c0cd540 	lui	t4,0xd540
d5401874:	3c0bd540 	lui	t3,0xd540
d5401878:	00408821 	move	s1,v0
d540187c:	25a42438 	addiu	a0,t5,9272
d5401880:	25852274 	addiu	a1,t4,8820
d5401884:	25671ff8 	addiu	a3,t3,8184
d5401888:	0440000c 	bltz	v0,d54018bc <i2c_write_one_reg+0xf0>
d540188c:	2406023c 	li	a2,572
d5401890:	0d500518 	jal	d5401460 <i2c_stop>
d5401894:	00000000 	nop
d5401898:	02201021 	move	v0,s1
d540189c:	8fbf001c 	lw	ra,28(sp)
d54018a0:	8fb20018 	lw	s2,24(sp)
d54018a4:	8fb10014 	lw	s1,20(sp)
d54018a8:	8fb00010 	lw	s0,16(sp)
d54018ac:	03e00008 	jr	ra
d54018b0:	27bd0020 	addiu	sp,sp,32
d54018b4:	3c04d540 	lui	a0,0xd540
d54018b8:	24842470 	addiu	a0,a0,9328
d54018bc:	0d500723 	jal	d5401c8c <printf>
d54018c0:	00000000 	nop
d54018c4:	0d500518 	jal	d5401460 <i2c_stop>
d54018c8:	00000000 	nop
d54018cc:	02201021 	move	v0,s1
d54018d0:	8fbf001c 	lw	ra,28(sp)
d54018d4:	8fb20018 	lw	s2,24(sp)
d54018d8:	8fb10014 	lw	s1,20(sp)
d54018dc:	8fb00010 	lw	s0,16(sp)
d54018e0:	03e00008 	jr	ra
d54018e4:	27bd0020 	addiu	sp,sp,32

d54018e8 <i2c_read_one_reg>:
d54018e8:	27bdffd0 	addiu	sp,sp,-48
d54018ec:	afb30024 	sw	s3,36(sp)
d54018f0:	afb20020 	sw	s2,32(sp)
d54018f4:	afb1001c 	sw	s1,28(sp)
d54018f8:	afb00018 	sw	s0,24(sp)
d54018fc:	afbf0028 	sw	ra,40(sp)
d5401900:	00a08821 	move	s1,a1
d5401904:	00c09821 	move	s3,a2
d5401908:	a3a00010 	sb	zero,16(sp)
d540190c:	0d5004f0 	jal	d54013c0 <i2c_start>
d5401910:	00809021 	move	s2,a0
d5401914:	04400021 	bltz	v0,d540199c <i2c_read_one_reg+0xb4>
d5401918:	00408021 	move	s0,v0
d540191c:	0d50054c 	jal	d5401530 <i2c_write_byte>
d5401920:	322400ff 	andi	a0,s1,0xff
d5401924:	0440002f 	bltz	v0,d54019e4 <i2c_read_one_reg+0xfc>
d5401928:	00408021 	move	s0,v0
d540192c:	0d500504 	jal	d5401410 <i2c_restart>
d5401930:	26440001 	addiu	a0,s2,1
d5401934:	04400035 	bltz	v0,d5401a0c <i2c_read_one_reg+0x124>
d5401938:	00408021 	move	s0,v0
d540193c:	27a40010 	addiu	a0,sp,16
d5401940:	0d500561 	jal	d5401584 <i2c_read_byte>
d5401944:	24050001 	li	a1,1
d5401948:	0440003a 	bltz	v0,d5401a34 <i2c_read_one_reg+0x14c>
d540194c:	00408021 	move	s0,v0
d5401950:	93ae0010 	lbu	t6,16(sp)
d5401954:	27a40010 	addiu	a0,sp,16
d5401958:	00002821 	move	a1,zero
d540195c:	0d500561 	jal	d5401584 <i2c_read_byte>
d5401960:	000e8a00 	sll	s1,t6,0x8
d5401964:	0440003d 	bltz	v0,d5401a5c <i2c_read_one_reg+0x174>
d5401968:	00408021 	move	s0,v0
d540196c:	93b90010 	lbu	t9,16(sp)
d5401970:	0239c021 	addu	t8,s1,t9
d5401974:	0d500518 	jal	d5401460 <i2c_stop>
d5401978:	ae780000 	sw	t8,0(s3)
d540197c:	02001021 	move	v0,s0
d5401980:	8fbf0028 	lw	ra,40(sp)
d5401984:	8fb30024 	lw	s3,36(sp)
d5401988:	8fb20020 	lw	s2,32(sp)
d540198c:	8fb1001c 	lw	s1,28(sp)
d5401990:	8fb00018 	lw	s0,24(sp)
d5401994:	03e00008 	jr	ra
d5401998:	27bd0030 	addiu	sp,sp,48
d540199c:	3c04d540 	lui	a0,0xd540
d54019a0:	3c05d540 	lui	a1,0xd540
d54019a4:	3c07d540 	lui	a3,0xd540
d54019a8:	24842470 	addiu	a0,a0,9328
d54019ac:	24a52274 	addiu	a1,a1,8820
d54019b0:	24e7200c 	addiu	a3,a3,8204
d54019b4:	0d500723 	jal	d5401c8c <printf>
d54019b8:	2406025b 	li	a2,603
d54019bc:	0d500518 	jal	d5401460 <i2c_stop>
d54019c0:	00000000 	nop
d54019c4:	02001021 	move	v0,s0
d54019c8:	8fbf0028 	lw	ra,40(sp)
d54019cc:	8fb30024 	lw	s3,36(sp)
d54019d0:	8fb20020 	lw	s2,32(sp)
d54019d4:	8fb1001c 	lw	s1,28(sp)
d54019d8:	8fb00018 	lw	s0,24(sp)
d54019dc:	03e00008 	jr	ra
d54019e0:	27bd0030 	addiu	sp,sp,48
d54019e4:	3c06d540 	lui	a2,0xd540
d54019e8:	3c03d540 	lui	v1,0xd540
d54019ec:	3c02d540 	lui	v0,0xd540
d54019f0:	24c424a4 	addiu	a0,a2,9380
d54019f4:	24652274 	addiu	a1,v1,8820
d54019f8:	2447200c 	addiu	a3,v0,8204
d54019fc:	0d500723 	jal	d5401c8c <printf>
d5401a00:	24060262 	li	a2,610
d5401a04:	1000ffed 	b	d54019bc <i2c_read_one_reg+0xd4>
d5401a08:	00000000 	nop
d5401a0c:	3c0ad540 	lui	t2,0xd540
d5401a10:	3c09d540 	lui	t1,0xd540
d5401a14:	3c08d540 	lui	t0,0xd540
d5401a18:	254424d8 	addiu	a0,t2,9432
d5401a1c:	25252274 	addiu	a1,t1,8820
d5401a20:	2507200c 	addiu	a3,t0,8204
d5401a24:	0d500723 	jal	d5401c8c <printf>
d5401a28:	24060269 	li	a2,617
d5401a2c:	1000ffe3 	b	d54019bc <i2c_read_one_reg+0xd4>
d5401a30:	00000000 	nop
d5401a34:	3c0dd540 	lui	t5,0xd540
d5401a38:	3c0cd540 	lui	t4,0xd540
d5401a3c:	3c0bd540 	lui	t3,0xd540
d5401a40:	25a42510 	addiu	a0,t5,9488
d5401a44:	25852274 	addiu	a1,t4,8820
d5401a48:	2567200c 	addiu	a3,t3,8204
d5401a4c:	0d500723 	jal	d5401c8c <printf>
d5401a50:	24060270 	li	a2,624
d5401a54:	1000ffd9 	b	d54019bc <i2c_read_one_reg+0xd4>
d5401a58:	00000000 	nop
d5401a5c:	3c12d540 	lui	s2,0xd540
d5401a60:	3c11d540 	lui	s1,0xd540
d5401a64:	3c0fd540 	lui	t7,0xd540
d5401a68:	26442510 	addiu	a0,s2,9488
d5401a6c:	26252274 	addiu	a1,s1,8820
d5401a70:	25e7200c 	addiu	a3,t7,8204
d5401a74:	0d500723 	jal	d5401c8c <printf>
d5401a78:	24060278 	li	a2,632
d5401a7c:	1000ffcf 	b	d54019bc <i2c_read_one_reg+0xd4>
d5401a80:	00000000 	nop

d5401a84 <i2c_init>:
d5401a84:	27bdffe0 	addiu	sp,sp,-32
d5401a88:	afb20018 	sw	s2,24(sp)
d5401a8c:	afb10014 	sw	s1,20(sp)
d5401a90:	00809021 	move	s2,a0
d5401a94:	00a08821 	move	s1,a1
d5401a98:	24040017 	li	a0,23
d5401a9c:	24050001 	li	a1,1
d5401aa0:	00003021 	move	a2,zero
d5401aa4:	afb00010 	sw	s0,16(sp)
d5401aa8:	afbf001c 	sw	ra,28(sp)
d5401aac:	0d50073e 	jal	d5401cf8 <multip_get_pinowner>
d5401ab0:	00003821 	move	a3,zero
d5401ab4:	14400051 	bnez	v0,d5401bfc <i2c_init+0x178>
d5401ab8:	00408021 	move	s0,v0
d5401abc:	24100064 	li	s0,100
d5401ac0:	24040017 	li	a0,23
d5401ac4:	0d500744 	jal	d5401d10 <enable_module_clk>
d5401ac8:	0231800b 	movn	s0,s1,s1
d5401acc:	16400047 	bnez	s2,d5401bec <i2c_init+0x168>
d5401ad0:	24020001 	li	v0,1
d5401ad4:	3c09b018 	lui	t1,0xb018
d5401ad8:	3c0cd540 	lui	t4,0xd540
d5401adc:	2591316c 	addiu	s1,t4,12652
d5401ae0:	35270010 	ori	a3,t1,0x10
d5401ae4:	353f0004 	ori	ra,t1,0x4
d5401ae8:	35390008 	ori	t9,t1,0x8
d5401aec:	3538000c 	ori	t8,t1,0xc
d5401af0:	ae270014 	sw	a3,20(s1)
d5401af4:	ae3f0008 	sw	ra,8(s1)
d5401af8:	ae39000c 	sw	t9,12(s1)
d5401afc:	ae380010 	sw	t8,16(s1)
d5401b00:	ae290004 	sw	t1,4(s1)
d5401b04:	0d5004de 	jal	d5401378 <i2c_reset>
d5401b08:	ad92316c 	sw	s2,12652(t4)
d5401b0c:	240c03e8 	li	t4,1000
d5401b10:	0190001b 	divu	zero,t4,s0
d5401b14:	020001f4 	teq	s0,zero,0x7
d5401b18:	3c0fb001 	lui	t7,0xb001
d5401b1c:	35ee0010 	ori	t6,t7,0x10
d5401b20:	8deb0000 	lw	t3,0(t7)
d5401b24:	8dcd0000 	lw	t5,0(t6)
d5401b28:	8dc30000 	lw	v1,0(t6)
d5401b2c:	8dc80000 	lw	t0,0(t6)
d5401b30:	7daa0900 	ext	t2,t5,0x4,0x2
d5401b34:	7c620980 	ext	v0,v1,0x6,0x2
d5401b38:	3166007f 	andi	a2,t3,0x7f
d5401b3c:	7d051a00 	ext	a1,t0,0x8,0x4
d5401b40:	254b0001 	addiu	t3,t2,1
d5401b44:	244a0001 	addiu	t2,v0,1
d5401b48:	24b80001 	addiu	t8,a1,1
d5401b4c:	00062040 	sll	a0,a2,0x1
d5401b50:	000bf82b 	sltu	ra,zero,t3
d5401b54:	000a382b 	sltu	a3,zero,t2
d5401b58:	00864821 	addu	t1,a0,a2
d5401b5c:	2f190002 	sltiu	t9,t8,2
d5401b60:	24060002 	li	a2,2
d5401b64:	3c0ed540 	lui	t6,0xd540
d5401b68:	3c03d540 	lui	v1,0xd540
d5401b6c:	03e74024 	and	t0,ra,a3
d5401b70:	00092840 	sll	a1,t1,0x1
d5401b74:	0319300a 	movz	a2,t8,t9
d5401b78:	00004821 	move	t1,zero
d5401b7c:	00009012 	mflo	s2
d5401b80:	001268c0 	sll	t5,s2,0x3
d5401b84:	01b28821 	addu	s1,t5,s2
d5401b88:	00117880 	sll	t7,s1,0x2
d5401b8c:	adcf30ac 	sw	t7,12460(t6)
d5401b90:	11000006 	beqz	t0,d5401bac <i2c_init+0x128>
d5401b94:	ac6d30a8 	sw	t5,12456(v1)
d5401b98:	716a2002 	mul	a0,t3,t2
d5401b9c:	70869002 	mul	s2,a0,a2
d5401ba0:	00b2001b 	divu	zero,a1,s2
d5401ba4:	024001f4 	teq	s2,zero,0x7
d5401ba8:	00004812 	mflo	t1
d5401bac:	712c1002 	mul	v0,t1,t4
d5401bb0:	00504021 	addu	t0,v0,s0
d5401bb4:	2505ffff 	addiu	a1,t0,-1
d5401bb8:	00b0001b 	divu	zero,a1,s0
d5401bbc:	020001f4 	teq	s0,zero,0x7
d5401bc0:	00003012 	mflo	a2
d5401bc4:	24d0000f 	addiu	s0,a2,15
d5401bc8:	0d5004d6 	jal	d5401358 <i2c_change_clk_div>
d5401bcc:	00102102 	srl	a0,s0,0x4
d5401bd0:	00001021 	move	v0,zero
d5401bd4:	8fbf001c 	lw	ra,28(sp)
d5401bd8:	8fb20018 	lw	s2,24(sp)
d5401bdc:	8fb10014 	lw	s1,20(sp)
d5401be0:	8fb00010 	lw	s0,16(sp)
d5401be4:	03e00008 	jr	ra
d5401be8:	27bd0020 	addiu	sp,sp,32
d5401bec:	1242ffba 	beq	s2,v0,d5401ad8 <i2c_init+0x54>
d5401bf0:	3c09b018 	lui	t1,0xb018
d5401bf4:	1000fff7 	b	d5401bd4 <i2c_init+0x150>
d5401bf8:	2402ffff 	li	v0,-1
d5401bfc:	3c04d540 	lui	a0,0xd540
d5401c00:	3c05d540 	lui	a1,0xd540
d5401c04:	3c07d540 	lui	a3,0xd540
d5401c08:	24842544 	addiu	a0,a0,9540
d5401c0c:	24a52274 	addiu	a1,a1,8820
d5401c10:	24e72020 	addiu	a3,a3,8224
d5401c14:	0d500723 	jal	d5401c8c <printf>
d5401c18:	24060298 	li	a2,664
d5401c1c:	02001021 	move	v0,s0
d5401c20:	8fbf001c 	lw	ra,28(sp)
d5401c24:	8fb20018 	lw	s2,24(sp)
d5401c28:	8fb10014 	lw	s1,20(sp)
d5401c2c:	8fb00010 	lw	s0,16(sp)
d5401c30:	03e00008 	jr	ra
d5401c34:	27bd0020 	addiu	sp,sp,32

d5401c38 <i2c_exit>:
d5401c38:	27bdffe8 	addiu	sp,sp,-24
d5401c3c:	3c03d540 	lui	v1,0xd540
d5401c40:	afbf0010 	sw	ra,16(sp)
d5401c44:	8c66316c 	lw	a2,12652(v1)
d5401c48:	2465316c 	addiu	a1,v1,12652
d5401c4c:	2cc20002 	sltiu	v0,a2,2
d5401c50:	24040017 	li	a0,23
d5401c54:	10400009 	beqz	v0,d5401c7c <i2c_exit+0x44>
d5401c58:	2403ffff 	li	v1,-1
d5401c5c:	8ca70004 	lw	a3,4(a1)
d5401c60:	ace00000 	sw	zero,0(a3)
d5401c64:	0d500747 	jal	d5401d1c <disable_module_clk>
d5401c68:	00000000 	nop
d5401c6c:	24040017 	li	a0,23
d5401c70:	0d500741 	jal	d5401d04 <multip_release_pinowner>
d5401c74:	24050001 	li	a1,1
d5401c78:	00001821 	move	v1,zero
d5401c7c:	8fbf0010 	lw	ra,16(sp)
d5401c80:	00601021 	move	v0,v1
d5401c84:	03e00008 	jr	ra
d5401c88:	27bd0018 	addiu	sp,sp,24

d5401c8c <printf>:
d5401c8c:	3c030001 	lui	v1,0x1
d5401c90:	34630032 	ori	v1,v1,0x32
d5401c94:	0000000c 	syscall	# syscall 0x00010032 printf

d5401c98 <mdelay>:
d5401c98:	3c030001 	lui	v1,0x1
d5401c9c:	34630035 	ori	v1,v1,0x35
d5401ca0:	0000000c 	syscall	# syscall 0x00010035 mdelay

d5401ca4 <udelay>:
d5401ca4:	3c030001 	lui	v1,0x1
d5401ca8:	34630036 	ori	v1,v1,0x36
d5401cac:	0000000c 	syscall	# syscall 0x00010036 udelay

d5401cb0 <memcpy>:
d5401cb0:	3c030002 	lui	v1,0x2
d5401cb4:	34630002 	ori	v1,v1,0x2
d5401cb8:	0000000c 	syscall	# syscall 0x00020002 memcpy

d5401cbc <register_chrdev>:
d5401cbc:	3c030002 	lui	v1,0x2
d5401cc0:	34630025 	ori	v1,v1,0x25
d5401cc4:	0000000c 	syscall	# syscall 0x00020025 register_chrdev

d5401cc8 <unregister_chrdev>:
d5401cc8:	3c030002 	lui	v1,0x2
d5401ccc:	34630026 	ori	v1,v1,0x26
d5401cd0:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev

d5401cd4 <driver_register>:
d5401cd4:	3c030002 	lui	v1,0x2
d5401cd8:	34630032 	ori	v1,v1,0x32
d5401cdc:	0000000c 	syscall	# syscall 0x00020032 driver_register

d5401ce0 <driver_unregister>:
d5401ce0:	3c030002 	lui	v1,0x2
d5401ce4:	34630033 	ori	v1,v1,0x33
d5401ce8:	0000000c 	syscall	# syscall 0x00020033 driver_unregister

d5401cec <kernel_sym>:
d5401cec:	3c030002 	lui	v1,0x2
d5401cf0:	3463003e 	ori	v1,v1,0x3e
d5401cf4:	0000000c 	syscall	# syscall 0x0002003e kernel_sym

d5401cf8 <multip_get_pinowner>:
d5401cf8:	3c03001a 	lui	v1,0x1a
d5401cfc:	34630002 	ori	v1,v1,0x2
d5401d00:	0000000c 	syscall	# syscall 0x001a0002 multip_get_pinowner

d5401d04 <multip_release_pinowner>:
d5401d04:	3c03001a 	lui	v1,0x1a
d5401d08:	34630003 	ori	v1,v1,0x3
d5401d0c:	0000000c 	syscall	# syscall 0x001a0003 multip_release_pinowner

d5401d10 <enable_module_clk>:
d5401d10:	3c03001a 	lui	v1,0x1a
d5401d14:	34630004 	ori	v1,v1,0x4
d5401d18:	0000000c 	syscall	# syscall 0x001a0004 enable_module_clk

d5401d1c <disable_module_clk>:
d5401d1c:	3c03001a 	lui	v1,0x1a
d5401d20:	34630005 	ori	v1,v1,0x5
d5401d24:	0000000c 	syscall	# syscall 0x001a0005 disable_module_clk

d5401d28 <get_gpio>:
d5401d28:	3c03001a 	lui	v1,0x1a
d5401d2c:	34630009 	ori	v1,v1,0x9
d5401d30:	0000000c 	syscall	# syscall 0x001a0009 get_gpio

d5401d34 <__func__.0>:
d5401d34:	5f6d665f 63656863 65735f6b 735f6b65     _fm_check_seek_s
d5401d44:	75746174 00000073                       tatus...

d5401d4c <__func__.1>:
d5401d4c:	5f6d665f 655f7369 68707261 5f656e6f     _fm_is_earphone_
d5401d5c:	65736e69 64657472 00000000              inserted....

d5401d68 <__func__.2>:
d5401d68:	5f6d665f 6b656573 6174735f 00007472     _fm_seek_start..
d5401d78:	d5400464 d5400550 d5400444 d54006a0     d.@.P.@.D.@...@.
d5401d88:	d5400468 d5400604 d54004ac d5400464     h.@...@...@.d.@.
d5401d98:	d5400464 d5400464 d5400464 d5400464     d.@.d.@.d.@.d.@.
d5401da8:	d5400464 d5400464 d5400464 d5400464     d.@.d.@.d.@.d.@.
d5401db8:	d5400464 d5400464 d5400464 d5400464     d.@.d.@.d.@.d.@.
d5401dc8:	d5400464 d5400464 d5400464 d5400464     d.@.d.@.d.@.d.@.
d5401dd8:	d5400464 d5400464 d5400464 d5400464     d.@.d.@.d.@.d.@.
d5401de8:	d5400464 d5400464 d5400464 d5400464     d.@.d.@.d.@.d.@.
d5401df8:	d5400464 d5400464 d5400464 d5400464     d.@.d.@.d.@.d.@.
d5401e08:	d5400464 d5400464 d5400464 d5400464     d.@.d.@.d.@.d.@.
d5401e18:	d5400464 d5400464 d5400464 d5400464     d.@.d.@.d.@.d.@.
d5401e28:	d5400464 d5400464 d5400464 d5400464     d.@.d.@.d.@.d.@.
d5401e38:	d5400464 d5400484 d5400468 d540064c     d.@...@.h.@.L.@.
d5401e48:	d540063c d540062c d540061c d5400578     <.@.,.@...@.x.@.
d5401e58:	d5400464 d5400568 d5400464 d5400464     d.@.h.@.d.@.d.@.
d5401e68:	d5400464 d5400464 d5400464 d5400464     d.@.d.@.d.@.d.@.
d5401e78:	d5400688 00000200                       ..@.....

d5401e80 <__func__.0>:
d5401e80:	6d5f6d66 6c75646f 6e695f65 00007469     fm_module_init..

d5401e90 <__func__.1>:
d5401e90:	695f6d66 6c74636f 6e6e695f 00007265     fm_ioctl_inner..
d5401ea0:	d5400ebc d540105c d540102c d5400fd0     ..@.\.@.,.@...@.
d5401eb0:	d5400fac d5400f8c d5400edc d5400ebc     ..@...@...@...@.
d5401ec0:	d5400ebc d5400ebc d5400ebc d5400ebc     ..@...@...@...@.
d5401ed0:	d5400ebc d5400ebc d5400ebc d5400ebc     ..@...@...@...@.
d5401ee0:	d5400ebc d5400ebc d5400ebc d5400ebc     ..@...@...@...@.
d5401ef0:	d5400ebc d5400ebc d5400ebc d5400ebc     ..@...@...@...@.
d5401f00:	d5400ebc d5400ebc d5400ebc d5400ebc     ..@...@...@...@.
d5401f10:	d5400ebc d5400ebc d5400ebc d5400ebc     ..@...@...@...@.
d5401f20:	d5400ebc d5400ebc d5400ebc d5400ebc     ..@...@...@...@.
d5401f30:	d5400ebc d5400ebc d5400ebc d5400ebc     ..@...@...@...@.
d5401f40:	d5400ebc d5400ebc d5400ebc d5400ebc     ..@...@...@...@.
d5401f50:	d5400ebc d5400ebc d5400ebc d5400ebc     ..@...@...@...@.
d5401f60:	d5400ebc d5400f68 d5400f28 d540100c     ..@.h.@.(.@...@.
d5401f70:	d5400f54 d5400f54 d5400f28 d5400f28     T.@.T.@.(.@.(.@.
d5401f80:	d5400ff4 d5400f68 d5400ebc d5400ebc     ..@.h.@...@...@.
d5401f90:	d5400ebc d5400ebc d5400ebc d5400ebc     ..@...@...@...@.
d5401fa0:	d5400f28                                (.@.

d5401fa4 <__func__.0>:
d5401fa4:	725f6d66 61656c65 695f6573 72656e6e     fm_release_inner
d5401fb4:	00000000                                ....

d5401fb8 <__func__.6>:
d5401fb8:	6961775f 63745f74 00000062              _wait_tcb...

d5401fc4 <__func__.7>:
d5401fc4:	5f633269 706f7473 00000000              i2c_stop....

d5401fd0 <__func__.5>:
d5401fd0:	5f633269 64616572 7479625f 00000065     i2c_read_byte...

d5401fe0 <__func__.4>:
d5401fe0:	5f633269 73747570 00000000              i2c_puts....

d5401fec <__func__.3>:
d5401fec:	5f633269 73746567 00000000              i2c_gets....

d5401ff8 <__func__.2>:
d5401ff8:	5f633269 74697277 6e6f5f65 65725f65     i2c_write_one_re
d5402008:	00000067                                g...

d540200c <__func__.1>:
d540200c:	5f633269 64616572 656e6f5f 6765725f     i2c_read_one_reg
d540201c:	00000000                                ....

d5402020 <__func__.0>:
d5402020:	5f633269 74696e69 00000000 4f525245     i2c_init....ERRO
d5402030:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d5402040:	2d2d7325 000a202d 6c5f6d66 722f6269     %s--- ..fm_lib/r
d5402050:	38356164 2f6d3730 685f6d66 6f6d5f77     da5807m/fm_hw_mo
d5402060:	656c7564 3038355f 646f6d37 00632e65     dule_5807mode.c.
d5402070:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d5402080:	2c64252c 2d2d7325 4d46202d 5241455f     ,%d,%s--- FM_EAR
d5402090:	4e4f4850 50475f45 415f4f49 4c5f5443     PHONE_GPIO_ACT_L
d54020a0:	4c455645 64253a20 0000000a 00006d66     EVEL :%d....fm..
d54020b0:	645f6d66 632e7672 00000000 4f525245     fm_drv.c....ERRO
d54020c0:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d54020d0:	2d2d7325 0a0a202d 276e6163 65722074     %s--- ..can't re
d54020e0:	74736967 64207265 65766972 73252072     gister driver %s
d54020f0:	2e2e2e2e 000a2e2e 4f525245 72652852     ........ERROR(er
d5402100:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d5402110:	343c202d 3a6d663e 6e616320 67207427     - <4>fm: can't g
d5402120:	6d207465 726f6a61 2e642520 2e2e2e2e     et major %d.....
d5402130:	000a0a2e 695f6d66 72656e6e 0000632e     ....fm_inner.c..
d5402140:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d5402150:	2c64252c 2d2d7325 0a0a202d 0000000a     ,%d,%s--- ......
d5402160:	72646e73 6e655f76 656c6261 746e695f     sndrv_enable_int
d5402170:	616e7265 61705f6c 00000000 5f524145     ernal_pa....EAR_
d5402180:	00004443 525f4d46 54455345 00000000     CD..FM_RESET....
d5402190:	75716572 5f747365 616b6c63 73756a64     request_clkadjus
d54021a0:	00000074 65657266 6b6c635f 756a6461     t...free_clkadju
d54021b0:	00007473 5f746567 636f6c63 0000006b     st..get_clock...
d54021c0:	00633269 455f4d46 48505241 5f454e4f     i2c.FM_EARPHONE_
d54021d0:	4f495047 5443415f 56454c5f 253d4c45     GPIO_ACT_LEVEL=%
d54021e0:	00000a64 4f525245 72652852 3d6f6e72     d...ERROR(errno=
d54021f0:	73252d29 2c64252c 2d2d7325 0a0a202d     )-%s,%d,%s--- ..
d5402200:	75646f6d 6f5f656c 5f6e6570 6e756f63     module_open_coun
d5402210:	61682074 65622073 72657a20 63202c6f     t has be zero, c
d5402220:	65736f6c 6d202928 2065726f 6e616874     lose() more than
d5402230:	65706f20 2e29286e 2e2e2e2e 00000a2e      open().........
d5402240:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d5402250:	2c64252c 2d2d7325 0a0a202d 656d6974     ,%d,%s--- ..time
d5402260:	74756f20 2e2e2e2e 2e2e2e2e 2e2e2e2e      out............
d5402270:	00000a2e 5f633269 6d6d6f63 0000632e     ....i2c_comm.c..
d5402280:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d5402290:	2c64252c 2d2d7325 0a0a202d 656d6974     ,%d,%s--- ..time
d54022a0:	74756f20 2e2e2e2e 2e2e2e2e 0a2e2e2e      out............
d54022b0:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d54022c0:	73252d29 2c64252c 2d2d7325 0a0a202d     )-%s,%d,%s--- ..
d54022d0:	64616572 72726520 2e2e2e2e 2e2e2e2e     read err........
d54022e0:	0a2e2e2e 0000000a 4f525245 72652852     ........ERROR(er
d54022f0:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d5402300:	0a0a202d 72617473 72652074 2e2e0a72     - ..start err...
d5402310:	2e2e2e2e 2e2e2e2e 2e2e2e2e 0000000a     ................
d5402320:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d5402330:	2c64252c 2d2d7325 0a0a202d 74697277     ,%d,%s--- ..writ
d5402340:	72652065 2e2e0a72 2e2e2e2e 2e2e2e2e     e err...........
d5402350:	2e2e2e2e 0000000a 4f525245 72652852     ........ERROR(er
d5402360:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d5402370:	0a0a202d 64616572 72726520 2e2e2e2e     - ..read err....
d5402380:	2e2e2e2e 2e2e2e2e 0a0a2e2e 00000000     ................
d5402390:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d54023a0:	2c64252c 2d2d7325 0a0a202d 72617473     ,%d,%s--- ..star
d54023b0:	72652074 2e2e2e72 2e2e2e2e 2e2e2e2e     t err...........
d54023c0:	0a2e2e2e 0000000a 4f525245 72652852     ........ERROR(er
d54023d0:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d54023e0:	770a202d 65746972 72652031 2e2e2e72     - .write1 err...
d54023f0:	2e2e2e2e 2e2e2e2e 0a2e2e2e 00000000     ................
d5402400:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d5402410:	2c64252c 2d2d7325 770a202d 65746972     ,%d,%s--- .write
d5402420:	72652032 2e2e2e72 2e2e2e2e 2e2e2e2e     2 err...........
d5402430:	0a2e2e2e 00000000 4f525245 72652852     ........ERROR(er
d5402440:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d5402450:	770a202d 65746972 72652033 2e2e2e72     - .write3 err...
d5402460:	2e2e2e2e 2e2e2e2e 0a2e2e2e 00000000     ................
d5402470:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d5402480:	2c64252c 2d2d7325 730a202d 74726174     ,%d,%s--- .start
d5402490:	72726520 2e2e2e2e 2e2e2e2e 2e2e2e2e      err............
d54024a0:	000a2e2e 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d54024b0:	73252d29 2c64252c 2d2d7325 770a202d     )-%s,%d,%s--- .w
d54024c0:	65746972 72726520 2e2e2e2e 2e2e2e2e     rite err........
d54024d0:	2e2e2e2e 000a2e2e 4f525245 72652852     ........ERROR(er
d54024e0:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d54024f0:	720a202d 61747365 65207472 2e2e7272     - .restart err..
d5402500:	2e2e2e2e 2e2e2e2e 2e2e2e2e 0000000a     ................
d5402510:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d5402520:	2c64252c 2d2d7325 720a202d 20646165     ,%d,%s--- .read 
d5402530:	2e727265 2e2e2e2e 2e2e2e2e 2e2e2e2e     err.............
d5402540:	00000a2e 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d5402550:	73252d29 2c64252c 2d2d7325 0a0a202d     )-%s,%d,%s--- ..
d5402560:	20746567 5f444f4d 20433249 206e6970     get MOD_I2C pin 
d5402570:	2e727265 2e2e2e2e 2e2e2e2e 000a0a2e     err.............
