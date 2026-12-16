# kerninfo.ko
# sha256 03f68a880f0b7aa163947f809d19062e4ff7d05a4f5e263e6ff5980a20f5c935
# architecture: mips:isa32r2, flags 0x00000002:
# EXEC_P
# start address 0xc6c0063c
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         0000063c  c6c00000  c6c00000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .init         00000088  c6c0063c  c6c0063c  000006b0  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000010  c6c006c4  c6c006c4  00000738  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 __ksymtab_strings 00000028  c6c006d4  c6c006d4  00000748  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   4 __ksymtab     00000010  c6c006fc  c6c006fc  00000770  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   5 .data         000000e4  c6c01000  c6c01000  00000780  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .gnu.linkonce.this_module 0000008c  c6c010e4  c6c010e4  00000864  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   7 .bss          00000058  c6c01170  c6c01170  000008f0  2**2
#                   ALLOC
#   8 .reginfo      00000018  00000000  00000000  000008f0  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   9 .mdebug.abi32 00000000  00000000  00000000  00000908  2**0
#                   CONTENTS, READONLY



Disassembly of section .text:

c6c00000 <.text>:
c6c00000:	27bdffe0 	addiu	sp,sp,-32
c6c00004:	afb00010 	sw	s0,16(sp)
c6c00008:	3c06c6c0 	lui	a2,0xc6c0
c6c0000c:	00808021 	move	s0,a0
c6c00010:	00041180 	sll	v0,a0,0x6
c6c00014:	2e030003 	sltiu	v1,s0,3
c6c00018:	24c41004 	addiu	a0,a2,4100
c6c0001c:	afb10014 	sw	s1,20(sp)
c6c00020:	00442021 	addu	a0,v0,a0
c6c00024:	afbf0018 	sw	ra,24(sp)
c6c00028:	00a08821 	move	s1,a1
c6c0002c:	10600014 	beqz	v1,0xc6c00080
c6c00030:	2402ffea 	li	v0,-22
c6c00034:	3c07c6c0 	lui	a3,0xc6c0
c6c00038:	8ce211c4 	lw	v0,4548(a3)
c6c0003c:	0040f809 	jalr	v0
c6c00040:	00000000 	nop
c6c00044:	3c05c6c0 	lui	a1,0xc6c0
c6c00048:	24a311a0 	addiu	v1,a1,4512
c6c0004c:	001028c0 	sll	a1,s0,0x3
c6c00050:	04400010 	bltz	v0,0xc6c00094
c6c00054:	00a32021 	addu	a0,a1,v1
c6c00058:	3c0ac6c0 	lui	t2,0xc6c0
c6c0005c:	254311a0 	addiu	v1,t2,4512
c6c00060:	001028c0 	sll	a1,s0,0x3
c6c00064:	00a34821 	addu	t1,a1,v1
c6c00068:	ad200004 	sw	zero,4(t1)
c6c0006c:	00a32821 	addu	a1,a1,v1
c6c00070:	02202021 	move	a0,s1
c6c00074:	0db00156 	jal	0xc6c00558 <memcpy>
c6c00078:	24060008 	li	a2,8
c6c0007c:	00001021 	move	v0,zero
c6c00080:	8fbf0018 	lw	ra,24(sp)
c6c00084:	8fb10014 	lw	s1,20(sp)
c6c00088:	8fb00010 	lw	s0,16(sp)
c6c0008c:	03e00008 	jr	ra
c6c00090:	27bd0020 	addiu	sp,sp,32
c6c00094:	24080001 	li	t0,1
c6c00098:	1000fff4 	b	0xc6c0006c
c6c0009c:	ac880004 	sw	t0,4(a0)
c6c000a0:	3c03c6c0 	lui	v1,0xc6c0
c6c000a4:	27bdffe8 	addiu	sp,sp,-24
c6c000a8:	afbf0010 	sw	ra,16(sp)
c6c000ac:	0db0015f 	jal	0xc6c0057c <kernel_sym>
c6c000b0:	24640594 	addiu	a0,v1,1428
c6c000b4:	2c47b1e1 	sltiu	a3,v0,-19999
c6c000b8:	00401821 	move	v1,v0
c6c000bc:	3c04c6c0 	lui	a0,0xc6c0
c6c000c0:	3c05c6c0 	lui	a1,0xc6c0
c6c000c4:	38e20001 	xori	v0,a3,0x1
c6c000c8:	248405a4 	addiu	a0,a0,1444
c6c000cc:	24a505cc 	addiu	a1,a1,1484
c6c000d0:	10400007 	beqz	v0,0xc6c000f0
c6c000d4:	24060098 	li	a2,152
c6c000d8:	0db00153 	jal	0xc6c0054c <printf>
c6c000dc:	00000000 	nop
c6c000e0:	8fbf0010 	lw	ra,16(sp)
c6c000e4:	2402ffff 	li	v0,-1
c6c000e8:	03e00008 	jr	ra
c6c000ec:	27bd0018 	addiu	sp,sp,24
c6c000f0:	0060f809 	jalr	v1
c6c000f4:	24040008 	li	a0,8
c6c000f8:	10400002 	beqz	v0,0xc6c00104
c6c000fc:	24030003 	li	v1,3
c6c00100:	24030002 	li	v1,2
c6c00104:	8fbf0010 	lw	ra,16(sp)
c6c00108:	3c06c6c0 	lui	a2,0xc6c0
c6c0010c:	00001021 	move	v0,zero
c6c00110:	27bd0018 	addiu	sp,sp,24
c6c00114:	03e00008 	jr	ra
c6c00118:	acc311b0 	sw	v1,4528(a2)

c6c0011c <kerninfo_put_msg>:
c6c0011c:	27bdffe0 	addiu	sp,sp,-32
c6c00120:	afb10014 	sw	s1,20(sp)
c6c00124:	afb00010 	sw	s0,16(sp)
c6c00128:	afbf0018 	sw	ra,24(sp)
c6c0012c:	3c10c6c0 	lui	s0,0xc6c0
c6c00130:	8e071000 	lw	a3,4096(s0)
c6c00134:	00808821 	move	s1,a0
c6c00138:	10e0002f 	beqz	a3,0xc6c001f8
c6c0013c:	2402ff7c 	li	v0,-132
c6c00140:	3c03fc00 	lui	v1,0xfc00
c6c00144:	346200ff 	ori	v0,v1,0xff
c6c00148:	3c050800 	lui	a1,0x800
c6c0014c:	00821824 	and	v1,a0,v0
c6c00150:	34a20001 	ori	v0,a1,0x1
c6c00154:	1062003a 	beq	v1,v0,0xc6c00240
c6c00158:	0043202b 	sltu	a0,v0,v1
c6c0015c:	1480002b 	bnez	a0,0xc6c0020c
c6c00160:	3c040c00 	lui	a0,0xc00
c6c00164:	3c040400 	lui	a0,0x400
c6c00168:	34820002 	ori	v0,a0,0x2
c6c0016c:	10620067 	beq	v1,v0,0xc6c0030c
c6c00170:	0043302b 	sltu	a2,v0,v1
c6c00174:	14c0004e 	bnez	a2,0xc6c002b0
c6c00178:	34880003 	ori	t0,a0,0x3
c6c0017c:	10640063 	beq	v1,a0,0xc6c0030c
c6c00180:	34850001 	ori	a1,a0,0x1
c6c00184:	14650031 	bne	v1,a1,0xc6c0024c
c6c00188:	3c06c6c0 	lui	a2,0xc6c0
c6c0018c:	3c1fc6c0 	lui	ra,0xc6c0
c6c00190:	8fe211c0 	lw	v0,4544(ra)
c6c00194:	00002021 	move	a0,zero
c6c00198:	0040f809 	jalr	v0
c6c0019c:	00002821 	move	a1,zero
c6c001a0:	8e071000 	lw	a3,4096(s0)
c6c001a4:	3c06c6c0 	lui	a2,0xc6c0
c6c001a8:	8ccc1174 	lw	t4,4468(a2)
c6c001ac:	3c1fcccc 	lui	ra,0xcccc
c6c001b0:	25880001 	addiu	t0,t4,1
c6c001b4:	37f9cccd 	ori	t9,ra,0xcccd
c6c001b8:	01190019 	multu	t0,t9
c6c001bc:	3c0bc6c0 	lui	t3,0xc6c0
c6c001c0:	0000c010 	mfhi	t8
c6c001c4:	000c4880 	sll	t1,t4,0x2
c6c001c8:	001878c2 	srl	t7,t8,0x3
c6c001cc:	000f7080 	sll	t6,t7,0x2
c6c001d0:	01cf6821 	addu	t5,t6,t7
c6c001d4:	000d1840 	sll	v1,t5,0x1
c6c001d8:	256a1178 	addiu	t2,t3,4472
c6c001dc:	24e2ffff 	addiu	v0,a3,-1
c6c001e0:	012a2021 	addu	a0,t1,t2
c6c001e4:	01032823 	subu	a1,t0,v1
c6c001e8:	ae021000 	sw	v0,4096(s0)
c6c001ec:	ac910000 	sw	s1,0(a0)
c6c001f0:	acc51174 	sw	a1,4468(a2)
c6c001f4:	00001021 	move	v0,zero
c6c001f8:	8fbf0018 	lw	ra,24(sp)
c6c001fc:	8fb10014 	lw	s1,20(sp)
c6c00200:	8fb00010 	lw	s0,16(sp)
c6c00204:	03e00008 	jr	ra
c6c00208:	27bd0020 	addiu	sp,sp,32
c6c0020c:	1064003b 	beq	v1,a0,0xc6c002fc
c6c00210:	0083482b 	sltu	t1,a0,v1
c6c00214:	1520002e 	bnez	t1,0xc6c002d0
c6c00218:	34820002 	ori	v0,a0,0x2
c6c0021c:	34aa0002 	ori	t2,a1,0x2
c6c00220:	106a0047 	beq	v1,t2,0xc6c00340
c6c00224:	34ab0004 	ori	t3,a1,0x4
c6c00228:	146b0008 	bne	v1,t3,0xc6c0024c
c6c0022c:	3c06c6c0 	lui	a2,0xc6c0
c6c00230:	24030003 	li	v1,3
c6c00234:	3c18c6c0 	lui	t8,0xc6c0
c6c00238:	10000004 	b	0xc6c0024c
c6c0023c:	af0311a8 	sw	v1,4520(t8)
c6c00240:	3c19c6c0 	lui	t9,0xc6c0
c6c00244:	af2011a8 	sw	zero,4520(t9)
c6c00248:	3c06c6c0 	lui	a2,0xc6c0
c6c0024c:	8ccc1174 	lw	t4,4468(a2)
c6c00250:	3c1fcccc 	lui	ra,0xcccc
c6c00254:	25880001 	addiu	t0,t4,1
c6c00258:	37f9cccd 	ori	t9,ra,0xcccd
c6c0025c:	01190019 	multu	t0,t9
c6c00260:	3c0bc6c0 	lui	t3,0xc6c0
c6c00264:	0000c010 	mfhi	t8
c6c00268:	000c4880 	sll	t1,t4,0x2
c6c0026c:	001878c2 	srl	t7,t8,0x3
c6c00270:	000f7080 	sll	t6,t7,0x2
c6c00274:	256a1178 	addiu	t2,t3,4472
c6c00278:	24e2ffff 	addiu	v0,a3,-1
c6c0027c:	01cf6821 	addu	t5,t6,t7
c6c00280:	012a2021 	addu	a0,t1,t2
c6c00284:	ae021000 	sw	v0,4096(s0)
c6c00288:	000d1840 	sll	v1,t5,0x1
c6c0028c:	ac910000 	sw	s1,0(a0)
c6c00290:	8fbf0018 	lw	ra,24(sp)
c6c00294:	8fb10014 	lw	s1,20(sp)
c6c00298:	8fb00010 	lw	s0,16(sp)
c6c0029c:	01032823 	subu	a1,t0,v1
c6c002a0:	00001021 	move	v0,zero
c6c002a4:	27bd0020 	addiu	sp,sp,32
c6c002a8:	03e00008 	jr	ra
c6c002ac:	acc51174 	sw	a1,4468(a2)
c6c002b0:	1068ffb7 	beq	v1,t0,0xc6c00190
c6c002b4:	3c1fc6c0 	lui	ra,0xc6c0
c6c002b8:	1465ffe4 	bne	v1,a1,0xc6c0024c
c6c002bc:	3c06c6c0 	lui	a2,0xc6c0
c6c002c0:	24030001 	li	v1,1
c6c002c4:	3c18c6c0 	lui	t8,0xc6c0
c6c002c8:	1000ffe0 	b	0xc6c0024c
c6c002cc:	af0311a8 	sw	v1,4520(t8)
c6c002d0:	10620017 	beq	v1,v0,0xc6c00330
c6c002d4:	0062602b 	sltu	t4,v1,v0
c6c002d8:	15800013 	bnez	t4,0xc6c00328
c6c002dc:	3c0fc6c0 	lui	t7,0xc6c0
c6c002e0:	348d0003 	ori	t5,a0,0x3
c6c002e4:	146dffd9 	bne	v1,t5,0xc6c0024c
c6c002e8:	3c06c6c0 	lui	a2,0xc6c0
c6c002ec:	24030003 	li	v1,3
c6c002f0:	3c0ec6c0 	lui	t6,0xc6c0
c6c002f4:	1000ffd5 	b	0xc6c0024c
c6c002f8:	adc311a0 	sw	v1,4512(t6)
c6c002fc:	24030001 	li	v1,1
c6c00300:	3c0ec6c0 	lui	t6,0xc6c0
c6c00304:	1000ffd0 	b	0xc6c00248
c6c00308:	adc311a0 	sw	v1,4512(t6)
c6c0030c:	3c07c6c0 	lui	a3,0xc6c0
c6c00310:	8ce211c0 	lw	v0,4544(a3)
c6c00314:	2404000b 	li	a0,11
c6c00318:	0040f809 	jalr	v0
c6c0031c:	00002821 	move	a1,zero
c6c00320:	1000ffa0 	b	0xc6c001a4
c6c00324:	8e071000 	lw	a3,4096(s0)
c6c00328:	1000ffc7 	b	0xc6c00248
c6c0032c:	ade011a0 	sw	zero,4512(t7)
c6c00330:	24030002 	li	v1,2
c6c00334:	3c0ec6c0 	lui	t6,0xc6c0
c6c00338:	1000ffc3 	b	0xc6c00248
c6c0033c:	adc311a0 	sw	v1,4512(t6)
c6c00340:	24030002 	li	v1,2
c6c00344:	3c18c6c0 	lui	t8,0xc6c0
c6c00348:	1000ffbf 	b	0xc6c00248
c6c0034c:	af0311a8 	sw	v1,4520(t8)

c6c00350 <kerninfo_get_msg>:
c6c00350:	27bdffe8 	addiu	sp,sp,-24
c6c00354:	3c05c6c0 	lui	a1,0xc6c0
c6c00358:	00804821 	move	t1,a0
c6c0035c:	3c04c6c0 	lui	a0,0xc6c0
c6c00360:	afbf0010 	sw	ra,16(sp)
c6c00364:	3c08c6c0 	lui	t0,0xc6c0
c6c00368:	24a505cc 	addiu	a1,a1,1484
c6c0036c:	240600d1 	li	a2,209
c6c00370:	11200021 	beqz	t1,0xc6c003f8
c6c00374:	248405a4 	addiu	a0,a0,1444
c6c00378:	8d031000 	lw	v1,4096(t0)
c6c0037c:	2402000a 	li	v0,10
c6c00380:	3c06c6c0 	lui	a2,0xc6c0
c6c00384:	10620018 	beq	v1,v0,0xc6c003e8
c6c00388:	2407ffdd 	li	a3,-35
c6c0038c:	8ccd1170 	lw	t5,4464(a2)
c6c00390:	3c0cc6c0 	lui	t4,0xc6c0
c6c00394:	000d5080 	sll	t2,t5,0x2
c6c00398:	258b1178 	addiu	t3,t4,4472
c6c0039c:	014b1821 	addu	v1,t2,t3
c6c003a0:	8c620000 	lw	v0,0(v1)
c6c003a4:	3c04cccc 	lui	a0,0xcccc
c6c003a8:	ad220000 	sw	v0,0(t1)
c6c003ac:	8cc51170 	lw	a1,4464(a2)
c6c003b0:	349fcccd 	ori	ra,a0,0xcccd
c6c003b4:	24ab0001 	addiu	t3,a1,1
c6c003b8:	017f0019 	multu	t3,ra
c6c003bc:	8d191000 	lw	t9,4096(t0)
c6c003c0:	0000c010 	mfhi	t8
c6c003c4:	27290001 	addiu	t1,t9,1
c6c003c8:	001878c2 	srl	t7,t8,0x3
c6c003cc:	000f7080 	sll	t6,t7,0x2
c6c003d0:	01cf6821 	addu	t5,t6,t7
c6c003d4:	000d6040 	sll	t4,t5,0x1
c6c003d8:	016c5023 	subu	t2,t3,t4
c6c003dc:	00003821 	move	a3,zero
c6c003e0:	acca1170 	sw	t2,4464(a2)
c6c003e4:	ad091000 	sw	t1,4096(t0)
c6c003e8:	8fbf0010 	lw	ra,16(sp)
c6c003ec:	00e01021 	move	v0,a3
c6c003f0:	03e00008 	jr	ra
c6c003f4:	27bd0018 	addiu	sp,sp,24
c6c003f8:	0db00153 	jal	0xc6c0054c <printf>
c6c003fc:	00000000 	nop
c6c00400:	2407ffea 	li	a3,-22
c6c00404:	8fbf0010 	lw	ra,16(sp)
c6c00408:	00e01021 	move	v0,a3
c6c0040c:	03e00008 	jr	ra
c6c00410:	27bd0018 	addiu	sp,sp,24

c6c00414 <kerninfo_open>:
c6c00414:	03e00008 	jr	ra
c6c00418:	00001021 	move	v0,zero

c6c0041c <kerninfo_release>:
c6c0041c:	03e00008 	jr	ra
c6c00420:	00001021 	move	v0,zero

c6c00424 <kerninfo_ioctl>:
c6c00424:	27bdffe8 	addiu	sp,sp,-24
c6c00428:	24020001 	li	v0,1
c6c0042c:	afbf0010 	sw	ra,16(sp)
c6c00430:	00e02021 	move	a0,a3
c6c00434:	10c20017 	beq	a2,v0,0xc6c00494
c6c00438:	2403ffff 	li	v1,-1
c6c0043c:	10c00007 	beqz	a2,0xc6c0045c
c6c00440:	24040002 	li	a0,2
c6c00444:	10c4000c 	beq	a2,a0,0xc6c00478
c6c00448:	00000000 	nop
c6c0044c:	8fbf0010 	lw	ra,16(sp)
c6c00450:	00601021 	move	v0,v1
c6c00454:	03e00008 	jr	ra
c6c00458:	27bd0018 	addiu	sp,sp,24
c6c0045c:	0db00047 	jal	0xc6c0011c <kerninfo_put_msg>
c6c00460:	8ce40000 	lw	a0,0(a3)
c6c00464:	00401821 	move	v1,v0
c6c00468:	8fbf0010 	lw	ra,16(sp)
c6c0046c:	00601021 	move	v0,v1
c6c00470:	03e00008 	jr	ra
c6c00474:	27bd0018 	addiu	sp,sp,24
c6c00478:	10e0fff4 	beqz	a3,0xc6c0044c
c6c0047c:	2403ffea 	li	v1,-22
c6c00480:	8ce50004 	lw	a1,4(a3)
c6c00484:	0db00000 	jal	0xc6c00000
c6c00488:	8ce40000 	lw	a0,0(a3)
c6c0048c:	1000fff6 	b	0xc6c00468
c6c00490:	00401821 	move	v1,v0
c6c00494:	0db000d4 	jal	0xc6c00350 <kerninfo_get_msg>
c6c00498:	00000000 	nop
c6c0049c:	1000fff2 	b	0xc6c00468
c6c004a0:	00401821 	move	v1,v0
c6c004a4:	3c02c6c0 	lui	v0,0xc6c0
c6c004a8:	27bdffe8 	addiu	sp,sp,-24
c6c004ac:	afbf0010 	sw	ra,16(sp)
c6c004b0:	0db0015f 	jal	0xc6c0057c <kernel_sym>
c6c004b4:	244405d8 	addiu	a0,v0,1496
c6c004b8:	2c46b1e1 	sltiu	a2,v0,-19999
c6c004bc:	38c70001 	xori	a3,a2,0x1
c6c004c0:	3c05c6c0 	lui	a1,0xc6c0
c6c004c4:	3c04c6c0 	lui	a0,0xc6c0
c6c004c8:	3c03c6c0 	lui	v1,0xc6c0
c6c004cc:	24a505e8 	addiu	a1,a1,1512
c6c004d0:	248405a4 	addiu	a0,a0,1444
c6c004d4:	240600a0 	li	a2,160
c6c004d8:	14e00018 	bnez	a3,0xc6c0053c
c6c004dc:	ac6211c4 	sw	v0,4548(v1)
c6c004e0:	3c0dc6c0 	lui	t5,0xc6c0
c6c004e4:	0db0015f 	jal	0xc6c0057c <kernel_sym>
c6c004e8:	25a405f8 	addiu	a0,t5,1528
c6c004ec:	2c4cb1e1 	sltiu	t4,v0,-19999
c6c004f0:	3c0bc6c0 	lui	t3,0xc6c0
c6c004f4:	3c0ac6c0 	lui	t2,0xc6c0
c6c004f8:	3c09c6c0 	lui	t1,0xc6c0
c6c004fc:	39880001 	xori	t0,t4,0x1
c6c00500:	256405a4 	addiu	a0,t3,1444
c6c00504:	254505e8 	addiu	a1,t2,1512
c6c00508:	240600a3 	li	a2,163
c6c0050c:	15000005 	bnez	t0,0xc6c00524
c6c00510:	ad2211c0 	sw	v0,4544(t1)
c6c00514:	8fbf0010 	lw	ra,16(sp)
c6c00518:	00001021 	move	v0,zero
c6c0051c:	03e00008 	jr	ra
c6c00520:	27bd0018 	addiu	sp,sp,24
c6c00524:	0db00153 	jal	0xc6c0054c <printf>
c6c00528:	00000000 	nop
c6c0052c:	8fbf0010 	lw	ra,16(sp)
c6c00530:	00001021 	move	v0,zero
c6c00534:	03e00008 	jr	ra
c6c00538:	27bd0018 	addiu	sp,sp,24
c6c0053c:	0db00153 	jal	0xc6c0054c <printf>
c6c00540:	00000000 	nop
c6c00544:	1000ffe7 	b	0xc6c004e4
c6c00548:	3c0dc6c0 	lui	t5,0xc6c0
c6c0054c:	3c030001 	lui	v1,0x1
c6c00550:	34630032 	ori	v1,v1,0x32
c6c00554:	0000000c 	syscall	# syscall 0x00010032 printf
c6c00558:	3c030002 	lui	v1,0x2
c6c0055c:	34630002 	ori	v1,v1,0x2
c6c00560:	0000000c 	syscall	# syscall 0x00020002 memcpy
c6c00564:	3c030002 	lui	v1,0x2
c6c00568:	34630025 	ori	v1,v1,0x25
c6c0056c:	0000000c 	syscall	# syscall 0x00020025 register_chrdev
c6c00570:	3c030002 	lui	v1,0x2
c6c00574:	34630026 	ori	v1,v1,0x26
c6c00578:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev
c6c0057c:	3c030002 	lui	v1,0x2
c6c00580:	3463003e 	ori	v1,v1,0x3e
c6c00584:	0000000c 	syscall	# syscall 0x0002003e kernel_sym
c6c00588:	3c030002 	lui	v1,0x2
c6c0058c:	34630062 	ori	v1,v1,0x62
c6c00590:	0000000c 	syscall	# syscall 0x00020062 printk
c6c00594:	646e616e 	.word	0x646e616e
c6c00598:	7465675f 	jalx	0xc1959d7c
c6c0059c:	7061635f 	udi15	v1,at,t4,0xd
c6c005a0:	00000000 	nop
c6c005a4:	65737361 	.word	0x65737361
c6c005a8:	66207472 	.word	0x66207472
c6c005ac:	656c6961 	.word	0x656c6961
c6c005b0:	6e692064 	.word	0x6e692064
c6c005b4:	6c696620 	.word	0x6c696620
c6c005b8:	73252065 	.word	0x73252065
c6c005bc:	20746120 	addi	s4,v1,24864
c6c005c0:	656e696c 	.word	0x656e696c
c6c005c4:	0a642520 	j	0xc9909480
c6c005c8:	00000000 	nop
c6c005cc:	69737973 	.word	0x69737973
c6c005d0:	2e6f666e 	sltiu	t7,s3,26222
c6c005d4:	00000063 	.word	0x63
c6c005d8:	6374616d 	.word	0x6374616d
c6c005dc:	6e6d5f68 	.word	0x6e6d5f68
c6c005e0:	65645f74 	.word	0x65645f74
c6c005e4:	00000076 	tne	zero,zero,0x1
c6c005e8:	69737973 	.word	0x69737973
c6c005ec:	5f6f666e 	.word	0x5f6f666e
c6c005f0:	632e6f6b 	.word	0x632e6f6b
c6c005f4:	00000000 	nop
c6c005f8:	5f746573 	.word	0x5f746573
c6c005fc:	746c6f76 	jalx	0xc1b1bdd8
c6c00600:	5f656761 	.word	0x5f656761
c6c00604:	65776f6c 	.word	0x65776f6c
c6c00608:	696c5f72 	.word	0x696c5f72
c6c0060c:	0074696d 	.word	0x74696d
c6c00610:	69737973 	.word	0x69737973
c6c00614:	006f666e 	.word	0x6f666e
c6c00618:	733e333c 	.word	0x733e333c
c6c0061c:	6e697379 	.word	0x6e697379
c6c00620:	203a6f66 	addi	k0,at,28518
c6c00624:	62616e75 	.word	0x62616e75
c6c00628:	7420656c 	jalx	0xc08195b0
c6c0062c:	6567206f 	.word	0x6567206f
c6c00630:	616d2074 	.word	0x616d2074
c6c00634:	20726f6a 	addi	s2,v1,28522
c6c00638:	000a6425 	.word	0xa6425

Disassembly of section .init:

c6c0063c <.init>:
c6c0063c:	3c05c6c0 	lui	a1,0xc6c0
c6c00640:	3c06c6c0 	lui	a2,0xc6c0
c6c00644:	27bdffe8 	addiu	sp,sp,-24
c6c00648:	24a50610 	addiu	a1,a1,1552
c6c0064c:	240400e5 	li	a0,229
c6c00650:	afb00010 	sw	s0,16(sp)
c6c00654:	afbf0014 	sw	ra,20(sp)
c6c00658:	0db00159 	jal	0xc6c00564 <register_chrdev>
c6c0065c:	24c610c4 	addiu	a2,a2,4292
c6c00660:	3c04c6c0 	lui	a0,0xc6c0
c6c00664:	00408021 	move	s0,v0
c6c00668:	24840618 	addiu	a0,a0,1560
c6c0066c:	0440000a 	bltz	v0,0xc6c00698
c6c00670:	240500e5 	li	a1,229
c6c00674:	0db00129 	jal	0xc6c004a4
c6c00678:	00000000 	nop
c6c0067c:	0db00028 	jal	0xc6c000a0
c6c00680:	00000000 	nop
c6c00684:	02001021 	move	v0,s0
c6c00688:	8fbf0014 	lw	ra,20(sp)
c6c0068c:	8fb00010 	lw	s0,16(sp)
c6c00690:	03e00008 	jr	ra
c6c00694:	27bd0018 	addiu	sp,sp,24
c6c00698:	0db00162 	jal	0xc6c00588 <printk>
c6c0069c:	00000000 	nop
c6c006a0:	0db00129 	jal	0xc6c004a4
c6c006a4:	00000000 	nop
c6c006a8:	0db00028 	jal	0xc6c000a0
c6c006ac:	00000000 	nop
c6c006b0:	02001021 	move	v0,s0
c6c006b4:	8fbf0014 	lw	ra,20(sp)
c6c006b8:	8fb00010 	lw	s0,16(sp)
c6c006bc:	03e00008 	jr	ra
c6c006c0:	27bd0018 	addiu	sp,sp,24

Disassembly of section .fini:

c6c006c4 <.fini>:
c6c006c4:	3c05c6c0 	lui	a1,0xc6c0
c6c006c8:	24a50610 	addiu	a1,a1,1552
c6c006cc:	09b0015c 	j	0xc6c00570 <unregister_chrdev>
c6c006d0:	240400e5 	li	a0,229
