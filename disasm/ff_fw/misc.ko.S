# misc.ko
# sha256 1ae0c393355db1317c76d7cfdde8db31941c0d88d630ff61873b794559e8d5e3
# architecture: mips:isa32r2, flags 0x00000002:
# EXEC_P
# start address 0xc5c00640
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         0000063e  c5c00000  c5c00000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .init         0000007c  c5c00640  c5c00640  000006b4  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         0000002c  c5c006bc  c5c006bc  00000730  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 __ksymtab_strings 00000034  c5c006e8  c5c006e8  0000075c  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   4 __ksymtab     00000018  c5c0071c  c5c0071c  00000790  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   5 .data         00000040  c5c01000  c5c01000  000007a8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .gnu.linkonce.this_module 0000008c  c5c01040  c5c01040  000007e8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   7 .bss          0000002c  c5c010cc  c5c010cc  00000874  2**2
#                   ALLOC
#   8 .reginfo      00000018  00000000  00000000  00000874  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   9 .mdebug.abi32 00000000  00000000  00000000  0000088c  2**0
#                   CONTENTS, READONLY



Disassembly of section .text:

c5c00000 <.text>:
c5c00000:	09700093 	j	0xc5c0024c <act_misc_open>
c5c00004:	00000000 	nop
c5c00008:	0970011a 	j	0xc5c00468 <act_misc_release>
c5c0000c:	00000000 	nop
c5c00010:	00c02021 	move	a0,a2
c5c00014:	097000c0 	j	0xc5c00300 <act_misc_ioctl>
c5c00018:	00e02821 	move	a1,a3
c5c0001c:	3c09b02e 	lui	t1,0xb02e
c5c00020:	8d280000 	lw	t0,0(t1)
c5c00024:	3c07b001 	lui	a3,0xb001
c5c00028:	ac880008 	sw	t0,8(a0)
c5c0002c:	34e20024 	ori	v0,a3,0x24
c5c00030:	8c450000 	lw	a1,0(v0)
c5c00034:	34e30020 	ori	v1,a3,0x20
c5c00038:	ac850000 	sw	a1,0(a0)
c5c0003c:	8c660000 	lw	a2,0(v1)
c5c00040:	00001021 	move	v0,zero
c5c00044:	03e00008 	jr	ra
c5c00048:	ac860004 	sw	a2,4(a0)
c5c0004c:	8c890004 	lw	t1,4(a0)
c5c00050:	3c07b001 	lui	a3,0xb001
c5c00054:	34e80020 	ori	t0,a3,0x20
c5c00058:	ad090000 	sw	t1,0(t0)
c5c0005c:	8c850000 	lw	a1,0(a0)
c5c00060:	34e60024 	ori	a2,a3,0x24
c5c00064:	acc50000 	sw	a1,0(a2)
c5c00068:	8c830008 	lw	v1,8(a0)
c5c0006c:	3c02b02e 	lui	v0,0xb02e
c5c00070:	ac430000 	sw	v1,0(v0)
c5c00074:	03e00008 	jr	ra
c5c00078:	00001021 	move	v0,zero

c5c0007c <misc_clk7_on>:
c5c0007c:	27bdffe8 	addiu	sp,sp,-24
c5c00080:	afbf0010 	sw	ra,16(sp)
c5c00084:	3c02c5c0 	lui	v0,0xc5c0
c5c00088:	8c4310dc 	lw	v1,4316(v0)
c5c0008c:	14600004 	bnez	v1,0xc5c000a0
c5c00090:	24040007 	li	a0,7
c5c00094:	8fbf0010 	lw	ra,16(sp)
c5c00098:	03e00008 	jr	ra
c5c0009c:	27bd0018 	addiu	sp,sp,24
c5c000a0:	0d700165 	jal	0xc5c00594 <enable_module_clk>
c5c000a4:	00000000 	nop
c5c000a8:	3c08b02e 	lui	t0,0xb02e
c5c000ac:	8d0a0000 	lw	t2,0(t0)
c5c000b0:	3c07b001 	lui	a3,0xb001
c5c000b4:	35490010 	ori	t1,t2,0x10
c5c000b8:	ad090000 	sw	t1,0(t0)
c5c000bc:	34e40024 	ori	a0,a3,0x24
c5c000c0:	8c860000 	lw	a2,0(a0)
c5c000c4:	8fbf0010 	lw	ra,16(sp)
c5c000c8:	34c5001f 	ori	a1,a2,0x1f
c5c000cc:	27bd0018 	addiu	sp,sp,24
c5c000d0:	ac850000 	sw	a1,0(a0)
c5c000d4:	03e00008 	jr	ra
c5c000d8:	00000000 	nop

c5c000dc <misc_clk1_on>:
c5c000dc:	27bdffe0 	addiu	sp,sp,-32
c5c000e0:	afb10014 	sw	s1,20(sp)
c5c000e4:	afb00010 	sw	s0,16(sp)
c5c000e8:	afbf0018 	sw	ra,24(sp)
c5c000ec:	3c02c5c0 	lui	v0,0xc5c0
c5c000f0:	8c4310d8 	lw	v1,4312(v0)
c5c000f4:	00808821 	move	s1,a0
c5c000f8:	2410005b 	li	s0,91
c5c000fc:	14600006 	bnez	v1,0xc5c00118
c5c00100:	24040001 	li	a0,1
c5c00104:	8fbf0018 	lw	ra,24(sp)
c5c00108:	8fb10014 	lw	s1,20(sp)
c5c0010c:	8fb00010 	lw	s0,16(sp)
c5c00110:	03e00008 	jr	ra
c5c00114:	27bd0020 	addiu	sp,sp,32
c5c00118:	0d700165 	jal	0xc5c00594 <enable_module_clk>
c5c0011c:	00000000 	nop
c5c00120:	0230001a 	div	zero,s1,s0
c5c00124:	020001f4 	teq	s0,zero,0x7
c5c00128:	3c0ab001 	lui	t2,0xb001
c5c0012c:	35440020 	ori	a0,t2,0x20
c5c00130:	8c880000 	lw	t0,0(a0)
c5c00134:	2409fff0 	li	t1,-16
c5c00138:	01093824 	and	a3,t0,t1
c5c0013c:	8fbf0018 	lw	ra,24(sp)
c5c00140:	8fb10014 	lw	s1,20(sp)
c5c00144:	8fb00010 	lw	s0,16(sp)
c5c00148:	27bd0020 	addiu	sp,sp,32
c5c0014c:	00002812 	mflo	a1
c5c00150:	00e53025 	or	a2,a3,a1
c5c00154:	ac860000 	sw	a2,0(a0)
c5c00158:	03e00008 	jr	ra
c5c0015c:	00000000 	nop

c5c00160 <misc_clkadjust_cb>:
c5c00160:	27bdffd8 	addiu	sp,sp,-40
c5c00164:	afb10014 	sw	s1,20(sp)
c5c00168:	8fb10038 	lw	s1,56(sp)
c5c0016c:	24020001 	li	v0,1
c5c00170:	afb3001c 	sw	s3,28(sp)
c5c00174:	afb20018 	sw	s2,24(sp)
c5c00178:	afbf0020 	sw	ra,32(sp)
c5c0017c:	afb00010 	sw	s0,16(sp)
c5c00180:	00a09021 	move	s2,a1
c5c00184:	1222000c 	beq	s1,v0,0xc5c001b8
c5c00188:	00e09821 	move	s3,a3
c5c0018c:	16200004 	bnez	s1,0xc5c001a0
c5c00190:	8fbf0020 	lw	ra,32(sp)
c5c00194:	24060001 	li	a2,1
c5c00198:	52660019 	beql	s3,a2,0xc5c00200
c5c0019c:	8e490000 	lw	t1,0(s2)
c5c001a0:	8fb3001c 	lw	s3,28(sp)
c5c001a4:	8fb20018 	lw	s2,24(sp)
c5c001a8:	8fb10014 	lw	s1,20(sp)
c5c001ac:	8fb00010 	lw	s0,16(sp)
c5c001b0:	03e00008 	jr	ra
c5c001b4:	27bd0028 	addiu	sp,sp,40
c5c001b8:	14e0fff4 	bnez	a3,0xc5c0018c
c5c001bc:	00000000 	nop
c5c001c0:	8ca40000 	lw	a0,0(a1)
c5c001c4:	8ca50004 	lw	a1,4(a1)
c5c001c8:	8e430008 	lw	v1,8(s2)
c5c001cc:	0085001b 	divu	zero,a0,a1
c5c001d0:	00a001f4 	teq	a1,zero,0x7
c5c001d4:	00603021 	move	a2,v1
c5c001d8:	00002012 	mflo	a0
c5c001dc:	0083001b 	divu	zero,a0,v1
c5c001e0:	006001f4 	teq	v1,zero,0x7
c5c001e4:	00008012 	mflo	s0
c5c001e8:	0d70001f 	jal	0xc5c0007c <misc_clk7_on>
c5c001ec:	00002812 	mflo	a1
c5c001f0:	0d700037 	jal	0xc5c000dc <misc_clk1_on>
c5c001f4:	02002021 	move	a0,s0
c5c001f8:	1000ffe4 	b	0xc5c0018c
c5c001fc:	00000000 	nop
c5c00200:	8e480004 	lw	t0,4(s2)
c5c00204:	8e470008 	lw	a3,8(s2)
c5c00208:	0128001b 	divu	zero,t1,t0
c5c0020c:	010001f4 	teq	t0,zero,0x7
c5c00210:	00e03021 	move	a2,a3
c5c00214:	00002012 	mflo	a0
c5c00218:	0087001b 	divu	zero,a0,a3
c5c0021c:	00e001f4 	teq	a3,zero,0x7
c5c00220:	00008812 	mflo	s1
c5c00224:	0d70001f 	jal	0xc5c0007c <misc_clk7_on>
c5c00228:	00002812 	mflo	a1
c5c0022c:	02202021 	move	a0,s1
c5c00230:	8fbf0020 	lw	ra,32(sp)
c5c00234:	8fb3001c 	lw	s3,28(sp)
c5c00238:	8fb20018 	lw	s2,24(sp)
c5c0023c:	8fb10014 	lw	s1,20(sp)
c5c00240:	8fb00010 	lw	s0,16(sp)
c5c00244:	09700037 	j	0xc5c000dc <misc_clk1_on>
c5c00248:	27bd0028 	addiu	sp,sp,40

c5c0024c <act_misc_open>:
c5c0024c:	27bdffe8 	addiu	sp,sp,-24
c5c00250:	afb00010 	sw	s0,16(sp)
c5c00254:	3c02c5c0 	lui	v0,0xc5c0
c5c00258:	afbf0014 	sw	ra,20(sp)
c5c0025c:	8c4610d4 	lw	a2,4308(v0)
c5c00260:	24050001 	li	a1,1
c5c00264:	24c30001 	addiu	v1,a2,1
c5c00268:	24040001 	li	a0,1
c5c0026c:	3c10c5c0 	lui	s0,0xc5c0
c5c00270:	10650006 	beq	v1,a1,0xc5c0028c
c5c00274:	ac4310d4 	sw	v1,4308(v0)
c5c00278:	8fbf0014 	lw	ra,20(sp)
c5c0027c:	8fb00010 	lw	s0,16(sp)
c5c00280:	00001021 	move	v0,zero
c5c00284:	03e00008 	jr	ra
c5c00288:	27bd0018 	addiu	sp,sp,24
c5c0028c:	0d700147 	jal	0xc5c0051c <OSSemCreate>
c5c00290:	00000000 	nop
c5c00294:	3c0dc5c0 	lui	t5,0xc5c0
c5c00298:	25a405c8 	addiu	a0,t5,1480
c5c0029c:	3c0cc5c0 	lui	t4,0xc5c0
c5c002a0:	0d70015f 	jal	0xc5c0057c <kernel_sym>
c5c002a4:	ad8210d0 	sw	v0,4304(t4)
c5c002a8:	3c0bc5c0 	lui	t3,0xc5c0
c5c002ac:	256405dc 	addiu	a0,t3,1500
c5c002b0:	0d70015f 	jal	0xc5c0057c <kernel_sym>
c5c002b4:	ae0210ec 	sw	v0,4332(s0)
c5c002b8:	3c0ac5c0 	lui	t2,0xc5c0
c5c002bc:	3c07c5c0 	lui	a3,0xc5c0
c5c002c0:	254405ec 	addiu	a0,t2,1516
c5c002c4:	0d70015f 	jal	0xc5c0057c <kernel_sym>
c5c002c8:	ace210f4 	sw	v0,4340(a3)
c5c002cc:	8e0710ec 	lw	a3,4332(s0)
c5c002d0:	3c04c5c0 	lui	a0,0xc5c0
c5c002d4:	3c09c5c0 	lui	t1,0xc5c0
c5c002d8:	3c08c5c0 	lui	t0,0xc5c0
c5c002dc:	248605a0 	addiu	a2,a0,1440
c5c002e0:	25250160 	addiu	a1,t1,352
c5c002e4:	24040008 	li	a0,8
c5c002e8:	10e0ffe3 	beqz	a3,0xc5c00278
c5c002ec:	ad0210f0 	sw	v0,4336(t0)
c5c002f0:	00e0f809 	jalr	a3
c5c002f4:	00000000 	nop
c5c002f8:	1000ffe0 	b	0xc5c0027c
c5c002fc:	8fbf0014 	lw	ra,20(sp)

c5c00300 <act_misc_ioctl>:
c5c00300:	27bdffd8 	addiu	sp,sp,-40
c5c00304:	afbf0020 	sw	ra,32(sp)
c5c00308:	afb1001c 	sw	s1,28(sp)
c5c0030c:	afb00018 	sw	s0,24(sp)
c5c00310:	3c10c5c0 	lui	s0,0xc5c0
c5c00314:	8e0210f0 	lw	v0,4336(s0)
c5c00318:	27a50010 	addiu	a1,sp,16
c5c0031c:	00808821 	move	s1,a0
c5c00320:	afa00010 	sw	zero,16(sp)
c5c00324:	24040002 	li	a0,2
c5c00328:	0040f809 	jalr	v0
c5c0032c:	afa00014 	sw	zero,20(sp)
c5c00330:	8e0210f0 	lw	v0,4336(s0)
c5c00334:	24040001 	li	a0,1
c5c00338:	0040f809 	jalr	v0
c5c0033c:	27a50014 	addiu	a1,sp,20
c5c00340:	8fa20010 	lw	v0,16(sp)
c5c00344:	04400013 	bltz	v0,0xc5c00394
c5c00348:	2403ffff 	li	v1,-1
c5c0034c:	3c10c5c0 	lui	s0,0xc5c0
c5c00350:	8e0410d0 	lw	a0,4304(s0)
c5c00354:	3c06c5c0 	lui	a2,0xc5c0
c5c00358:	24c610cc 	addiu	a2,a2,4300
c5c0035c:	0d70014d 	jal	0xc5c00534 <OSSemPend>
c5c00360:	00002821 	move	a1,zero
c5c00364:	24034802 	li	v1,18434
c5c00368:	12230026 	beq	s1,v1,0xc5c00404
c5c0036c:	3c0dc5c0 	lui	t5,0xc5c0
c5c00370:	2e244803 	sltiu	a0,s1,18435
c5c00374:	5480000d 	bnezl	a0,0xc5c003ac
c5c00378:	24054801 	li	a1,18433
c5c0037c:	24074803 	li	a3,18435
c5c00380:	1227002f 	beq	s1,a3,0xc5c00440
c5c00384:	24084804 	li	t0,18436
c5c00388:	12280025 	beq	s1,t0,0xc5c00420
c5c0038c:	3c1fc5c0 	lui	ra,0xc5c0
c5c00390:	2403ffff 	li	v1,-1
c5c00394:	8fbf0020 	lw	ra,32(sp)
c5c00398:	8fb1001c 	lw	s1,28(sp)
c5c0039c:	8fb00018 	lw	s0,24(sp)
c5c003a0:	00601021 	move	v0,v1
c5c003a4:	03e00008 	jr	ra
c5c003a8:	27bd0028 	addiu	sp,sp,40
c5c003ac:	1625fff9 	bne	s1,a1,0xc5c00394
c5c003b0:	2403ffff 	li	v1,-1
c5c003b4:	8fa50010 	lw	a1,16(sp)
c5c003b8:	8fa40014 	lw	a0,20(sp)
c5c003bc:	24ac0001 	addiu	t4,a1,1
c5c003c0:	008c001a 	div	zero,a0,t4
c5c003c4:	018001f4 	teq	t4,zero,0x7
c5c003c8:	3c09c5c0 	lui	t1,0xc5c0
c5c003cc:	8d2b10dc 	lw	t3,4316(t1)
c5c003d0:	256a0001 	addiu	t2,t3,1
c5c003d4:	ad2a10dc 	sw	t2,4316(t1)
c5c003d8:	0d70001f 	jal	0xc5c0007c <misc_clk7_on>
c5c003dc:	00003012 	mflo	a2
c5c003e0:	0d700150 	jal	0xc5c00540 <OSSemPost>
c5c003e4:	8e0410d0 	lw	a0,4304(s0)
c5c003e8:	00001821 	move	v1,zero
c5c003ec:	8fbf0020 	lw	ra,32(sp)
c5c003f0:	8fb1001c 	lw	s1,28(sp)
c5c003f4:	8fb00018 	lw	s0,24(sp)
c5c003f8:	00601021 	move	v0,v1
c5c003fc:	03e00008 	jr	ra
c5c00400:	27bd0028 	addiu	sp,sp,40
c5c00404:	8daf10dc 	lw	t7,4316(t5)
c5c00408:	8e0410d0 	lw	a0,4304(s0)
c5c0040c:	25eeffff 	addiu	t6,t7,-1
c5c00410:	0d700150 	jal	0xc5c00540 <OSSemPost>
c5c00414:	adae10dc 	sw	t6,4316(t5)
c5c00418:	1000fff4 	b	0xc5c003ec
c5c0041c:	00001821 	move	v1,zero
c5c00420:	8fe310d8 	lw	v1,4312(ra)
c5c00424:	8e0410d0 	lw	a0,4304(s0)
c5c00428:	2462ffff 	addiu	v0,v1,-1
c5c0042c:	afe210d8 	sw	v0,4312(ra)
c5c00430:	0d700150 	jal	0xc5c00540 <OSSemPost>
c5c00434:	00000000 	nop
c5c00438:	1000ffec 	b	0xc5c003ec
c5c0043c:	00001821 	move	v1,zero
c5c00440:	3c11c5c0 	lui	s1,0xc5c0
c5c00444:	8e3910d8 	lw	t9,4312(s1)
c5c00448:	8fa40010 	lw	a0,16(sp)
c5c0044c:	27380001 	addiu	t8,t9,1
c5c00450:	0d700037 	jal	0xc5c000dc <misc_clk1_on>
c5c00454:	ae3810d8 	sw	t8,4312(s1)
c5c00458:	0d700150 	jal	0xc5c00540 <OSSemPost>
c5c0045c:	8e0410d0 	lw	a0,4304(s0)
c5c00460:	1000ffe2 	b	0xc5c003ec
c5c00464:	00001821 	move	v1,zero

c5c00468 <act_misc_release>:
c5c00468:	27bdffe0 	addiu	sp,sp,-32
c5c0046c:	afb00010 	sw	s0,16(sp)
c5c00470:	3c10c5c0 	lui	s0,0xc5c0
c5c00474:	8e0210d4 	lw	v0,4308(s0)
c5c00478:	3c05c5c0 	lui	a1,0xc5c0
c5c0047c:	2442ffff 	addiu	v0,v0,-1
c5c00480:	afb10014 	sw	s1,20(sp)
c5c00484:	afbf0018 	sw	ra,24(sp)
c5c00488:	24a505a0 	addiu	a1,a1,1440
c5c0048c:	24040008 	li	a0,8
c5c00490:	3c11c5c0 	lui	s1,0xc5c0
c5c00494:	1040000b 	beqz	v0,0xc5c004c4
c5c00498:	ae0210d4 	sw	v0,4308(s0)
c5c0049c:	3c04c5c0 	lui	a0,0xc5c0
c5c004a0:	248405f8 	addiu	a0,a0,1528
c5c004a4:	04400013 	bltz	v0,0xc5c004f4
c5c004a8:	00001821 	move	v1,zero
c5c004ac:	8fbf0018 	lw	ra,24(sp)
c5c004b0:	8fb10014 	lw	s1,20(sp)
c5c004b4:	8fb00010 	lw	s0,16(sp)
c5c004b8:	00601021 	move	v0,v1
c5c004bc:	03e00008 	jr	ra
c5c004c0:	27bd0020 	addiu	sp,sp,32
c5c004c4:	3c03c5c0 	lui	v1,0xc5c0
c5c004c8:	8c6210f4 	lw	v0,4340(v1)
c5c004cc:	0040f809 	jalr	v0
c5c004d0:	00000000 	nop
c5c004d4:	8e2410d0 	lw	a0,4304(s1)
c5c004d8:	3c06c5c0 	lui	a2,0xc5c0
c5c004dc:	24c610cc 	addiu	a2,a2,4300
c5c004e0:	0d70014a 	jal	0xc5c00528 <OSSemDel>
c5c004e4:	24050001 	li	a1,1
c5c004e8:	8e0210d4 	lw	v0,4308(s0)
c5c004ec:	1000ffeb 	b	0xc5c0049c
c5c004f0:	ae2010d0 	sw	zero,4304(s1)
c5c004f4:	0d700162 	jal	0xc5c00588 <printk>
c5c004f8:	00000000 	nop
c5c004fc:	1000ffeb 	b	0xc5c004ac
c5c00500:	2403ffff 	li	v1,-1

c5c00504 <misc_suspend>:
c5c00504:	3c04c5c0 	lui	a0,0xc5c0
c5c00508:	09700007 	j	0xc5c0001c
c5c0050c:	248410e0 	addiu	a0,a0,4320

c5c00510 <misc_resume>:
c5c00510:	3c04c5c0 	lui	a0,0xc5c0
c5c00514:	09700013 	j	0xc5c0004c
c5c00518:	248410e0 	addiu	a0,a0,4320
c5c0051c:	3c030001 	lui	v1,0x1
c5c00520:	3463001d 	ori	v1,v1,0x1d
c5c00524:	0000000c 	syscall	# syscall 0x0001001d OSSemCreate
c5c00528:	3c030001 	lui	v1,0x1
c5c0052c:	3463001e 	ori	v1,v1,0x1e
c5c00530:	0000000c 	syscall	# syscall 0x0001001e OSSemDel
c5c00534:	3c030001 	lui	v1,0x1
c5c00538:	3463001f 	ori	v1,v1,0x1f
c5c0053c:	0000000c 	syscall	# syscall 0x0001001f OSSemPend
c5c00540:	3c030001 	lui	v1,0x1
c5c00544:	34630020 	ori	v1,v1,0x20
c5c00548:	0000000c 	syscall	# syscall 0x00010020 OSSemPost
c5c0054c:	3c030002 	lui	v1,0x2
c5c00550:	34630025 	ori	v1,v1,0x25
c5c00554:	0000000c 	syscall	# syscall 0x00020025 register_chrdev
c5c00558:	3c030002 	lui	v1,0x2
c5c0055c:	34630026 	ori	v1,v1,0x26
c5c00560:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev
c5c00564:	3c030002 	lui	v1,0x2
c5c00568:	34630032 	ori	v1,v1,0x32
c5c0056c:	0000000c 	syscall	# syscall 0x00020032 driver_register
c5c00570:	3c030002 	lui	v1,0x2
c5c00574:	34630033 	ori	v1,v1,0x33
c5c00578:	0000000c 	syscall	# syscall 0x00020033 driver_unregister
c5c0057c:	3c030002 	lui	v1,0x2
c5c00580:	3463003e 	ori	v1,v1,0x3e
c5c00584:	0000000c 	syscall	# syscall 0x0002003e kernel_sym
c5c00588:	3c030002 	lui	v1,0x2
c5c0058c:	34630062 	ori	v1,v1,0x62
c5c00590:	0000000c 	syscall	# syscall 0x00020062 printk
c5c00594:	3c03001a 	lui	v1,0x1a
c5c00598:	34630004 	ori	v1,v1,0x4
c5c0059c:	0000000c 	syscall	# syscall 0x001a0004 enable_module_clk
c5c005a0:	6373696d 	.word	0x6373696d
c5c005a4:	00000000 	nop
c5c005a8:	6d3e343c 	.word	0x6d3e343c
c5c005ac:	3a637369 	xori	v1,s3,0x7369
c5c005b0:	6e616320 	.word	0x6e616320
c5c005b4:	67207427 	.word	0x67207427
c5c005b8:	6d207465 	.word	0x6d207465
c5c005bc:	726f6a61 	.word	0x726f6a61
c5c005c0:	0a642520 	j	0xc9909480
c5c005c4:	00000000 	nop
c5c005c8:	75716572 	jalx	0xc5c595c8
c5c005cc:	5f747365 	.word	0x5f747365
c5c005d0:	616b6c63 	.word	0x616b6c63
c5c005d4:	73756a64 	.word	0x73756a64
c5c005d8:	00000074 	teq	zero,zero,0x1
c5c005dc:	65657266 	.word	0x65657266
c5c005e0:	6b6c635f 	.word	0x6b6c635f
c5c005e4:	756a6461 	jalx	0xc5a99184
c5c005e8:	00007473 	tltu	zero,zero,0x1d1
c5c005ec:	5f746567 	.word	0x5f746567
c5c005f0:	636f6c63 	.word	0x636f6c63
c5c005f4:	0000006b 	.word	0x6b
c5c005f8:	7264bea1 	.word	0x7264bea1
c5c005fc:	72657669 	.word	0x72657669
c5c00600:	736dbaa3 	.word	0x736dbaa3
c5c00604:	bfa16369 	cache	0x1,25449(sp)
c5c00608:	646f6d20 	.word	0x646f6d20
c5c0060c:	20656c75 	addi	a1,v1,27765
c5c00610:	736f6c63 	.word	0x736f6c63
c5c00614:	74202065 	jalx	0xc0808194
c5c00618:	6d206f6f 	.word	0x6d206f6f
c5c0061c:	21796e61 	addi	t9,t3,28257
c5c00620:	21212121 	addi	at,t1,8481
c5c00624:	21212121 	addi	at,t1,8481
c5c00628:	21212121 	addi	at,t1,8481
c5c0062c:	21212121 	addi	at,t1,8481
c5c00630:	21212121 	addi	at,t1,8481
c5c00634:	21212121 	addi	at,t1,8481
c5c00638:	21212121 	addi	at,t1,8481
c5c0063c:	Address 0xffffffffc5c0063c is out of bounds.


Disassembly of section .init:

c5c00640 <.init>:
c5c00640:	3c05c5c0 	lui	a1,0xc5c0
c5c00644:	3c06c5c0 	lui	a2,0xc5c0
c5c00648:	27bdffe8 	addiu	sp,sp,-24
c5c0064c:	24a505a0 	addiu	a1,a1,1440
c5c00650:	240400ff 	li	a0,255
c5c00654:	afb00010 	sw	s0,16(sp)
c5c00658:	afbf0014 	sw	ra,20(sp)
c5c0065c:	0d700153 	jal	0xc5c0054c <register_chrdev>
c5c00660:	24c61000 	addiu	a2,a2,4096
c5c00664:	3c04c5c0 	lui	a0,0xc5c0
c5c00668:	00408021 	move	s0,v0
c5c0066c:	248405a8 	addiu	a0,a0,1448
c5c00670:	0440000b 	bltz	v0,0xc5c006a0
c5c00674:	240500ff 	li	a1,255
c5c00678:	3c02c5c0 	lui	v0,0xc5c0
c5c0067c:	0d700159 	jal	0xc5c00564 <driver_register>
c5c00680:	24441020 	addiu	a0,v0,4128
c5c00684:	2403ffff 	li	v1,-1
c5c00688:	0002180a 	movz	v1,zero,v0
c5c0068c:	8fbf0014 	lw	ra,20(sp)
c5c00690:	8fb00010 	lw	s0,16(sp)
c5c00694:	00601021 	move	v0,v1
c5c00698:	03e00008 	jr	ra
c5c0069c:	27bd0018 	addiu	sp,sp,24
c5c006a0:	0d700162 	jal	0xc5c00588 <printk>
c5c006a4:	00000000 	nop
c5c006a8:	02001021 	move	v0,s0
c5c006ac:	8fbf0014 	lw	ra,20(sp)
c5c006b0:	8fb00010 	lw	s0,16(sp)
c5c006b4:	03e00008 	jr	ra
c5c006b8:	27bd0018 	addiu	sp,sp,24

Disassembly of section .fini:

c5c006bc <.fini>:
c5c006bc:	3c04c5c0 	lui	a0,0xc5c0
c5c006c0:	27bdffe8 	addiu	sp,sp,-24
c5c006c4:	afbf0010 	sw	ra,16(sp)
c5c006c8:	0d70015c 	jal	0xc5c00570 <driver_unregister>
c5c006cc:	24841020 	addiu	a0,a0,4128
c5c006d0:	3c05c5c0 	lui	a1,0xc5c0
c5c006d4:	8fbf0010 	lw	ra,16(sp)
c5c006d8:	24a505a0 	addiu	a1,a1,1440
c5c006dc:	240400ff 	li	a0,255
c5c006e0:	09700156 	j	0xc5c00558 <unregister_chrdev>
c5c006e4:	27bd0018 	addiu	sp,sp,24
