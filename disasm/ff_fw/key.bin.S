# key.bin  base=0xc0d00000  entry=0xc0d01458
# load address source: header {image_end=0xc0d01d7e, bss_end=0xc0d01dc0, base, entry}

/tmp/claude-0/s/713759574642/scratchpad/files/FWIM_N/key.bin:     file format binary


Disassembly of section .data:

c0d00000 <.data>:
c0d00000:	c0d01d7e 	ll	s0,7550(a2)
c0d00004:	c0d01dc0 	ll	s0,7616(a2)
c0d00008:	c0d00000 	ll	s0,0(a2)
c0d0000c:	c0d01458 	ll	s0,5208(a2)
c0d00010:	000000c8 	.word	0xc8
c0d00014:	00000384 	.word	0x384
c0d00018:	03e00008 	jr	ra
c0d0001c:	00000000 	nop
c0d00020:	03e00008 	jr	ra
c0d00024:	00000000 	nop

_wait_tcb:
c0d00028:	27bdffe0 	addiu	sp,sp,-32
c0d0002c:	afb10014 	sw	s1,20(sp)
c0d00030:	afbf0018 	sw	ra,24(sp)
c0d00034:	afb00010 	sw	s0,16(sp)
c0d00038:	3c02c0d0 	lui	v0,0xc0d0
c0d0003c:	3c03c0d0 	lui	v1,0xc0d0
c0d00040:	8c500014 	lw	s0,20(v0)
c0d00044:	24711da8 	addiu	s1,v1,7592
c0d00048:	0c340575 	jal	0xc0d015d4
c0d0004c:	24040001 	li	a0,1
c0d00050:	8e25000c 	lw	a1,12(s1)
c0d00054:	2610ffff 	addiu	s0,s0,-1
c0d00058:	8ca80000 	lw	t0,0(a1)
c0d0005c:	0010202b 	sltu	a0,zero,s0
c0d00060:	31020080 	andi	v0,t0,0x80
c0d00064:	2c470001 	sltiu	a3,v0,1
c0d00068:	00e43024 	and	a2,a3,a0
c0d0006c:	14c0fff6 	bnez	a2,0xc0d00048
c0d00070:	34490080 	ori	t1,v0,0x80
c0d00074:	aca90000 	sw	t1,0(a1)
c0d00078:	12000006 	beqz	s0,0xc0d00094
c0d0007c:	00001021 	move	v0,zero
c0d00080:	8fbf0018 	lw	ra,24(sp)
c0d00084:	8fb10014 	lw	s1,20(sp)
c0d00088:	8fb00010 	lw	s0,16(sp)
c0d0008c:	03e00008 	jr	ra
c0d00090:	27bd0020 	addiu	sp,sp,32
c0d00094:	3c0bc0d0 	lui	t3,0xc0d0
c0d00098:	3c0ac0d0 	lui	t2,0xc0d0
c0d0009c:	3c05c0d0 	lui	a1,0xc0d0
c0d000a0:	256418b4 	addiu	a0,t3,6324
c0d000a4:	24a518e8 	addiu	a1,a1,6376
c0d000a8:	25471778 	addiu	a3,t2,6008
c0d000ac:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d000b0:	2406009e 	li	a2,158
c0d000b4:	1000fff2 	b	0xc0d00080
c0d000b8:	2402ffff 	li	v0,-1
c0d000bc:	3c05c0d0 	lui	a1,0xc0d0
c0d000c0:	8ca41db4 	lw	a0,7604(a1)
c0d000c4:	8c820000 	lw	v0,0(a0)
c0d000c8:	30430001 	andi	v1,v0,0x1
c0d000cc:	2402ffff 	li	v0,-1
c0d000d0:	03e00008 	jr	ra
c0d000d4:	0003100b 	movn	v0,zero,v1
c0d000d8:	3c06c0d0 	lui	a2,0xc0d0
c0d000dc:	8cc51db0 	lw	a1,7600(a2)
c0d000e0:	2c830002 	sltiu	v1,a0,2
c0d000e4:	24020002 	li	v0,2
c0d000e8:	0083100a 	movz	v0,a0,v1
c0d000ec:	aca20000 	sw	v0,0(a1)
c0d000f0:	03e00008 	jr	ra
c0d000f4:	00000000 	nop
c0d000f8:	27bdffe8 	addiu	sp,sp,-24
c0d000fc:	3c04c0d0 	lui	a0,0xc0d0
c0d00100:	afbf0014 	sw	ra,20(sp)
c0d00104:	afb00010 	sw	s0,16(sp)
c0d00108:	24901da8 	addiu	s0,a0,7592
c0d0010c:	8e050004 	lw	a1,4(s0)
c0d00110:	24040001 	li	a0,1
c0d00114:	aca00000 	sw	zero,0(a1)
c0d00118:	0c340575 	jal	0xc0d015d4
c0d0011c:	00000000 	nop
c0d00120:	8e030004 	lw	v1,4(s0)
c0d00124:	24020080 	li	v0,128
c0d00128:	8fbf0014 	lw	ra,20(sp)
c0d0012c:	8fb00010 	lw	s0,16(sp)
c0d00130:	ac620000 	sw	v0,0(v1)
c0d00134:	24040001 	li	a0,1
c0d00138:	08340575 	j	0xc0d015d4
c0d0013c:	27bd0018 	addiu	sp,sp,24

i2c_start:
c0d00140:	27bdffe8 	addiu	sp,sp,-24
c0d00144:	3c06c0d0 	lui	a2,0xc0d0
c0d00148:	afbf0010 	sw	ra,16(sp)
c0d0014c:	24c21da8 	addiu	v0,a2,7592
c0d00150:	8c450014 	lw	a1,20(v0)
c0d00154:	24030086 	li	v1,134
c0d00158:	aca40000 	sw	a0,0(a1)
c0d0015c:	8c440004 	lw	a0,4(v0)
c0d00160:	ac830000 	sw	v1,0(a0)
c0d00164:	0c34000a 	jal	0xc0d00028 <_wait_tcb>
c0d00168:	00000000 	nop
c0d0016c:	10400003 	beqz	v0,0xc0d0017c
c0d00170:	8fbf0010 	lw	ra,16(sp)
c0d00174:	03e00008 	jr	ra
c0d00178:	27bd0018 	addiu	sp,sp,24
c0d0017c:	0c34002f 	jal	0xc0d000bc
c0d00180:	00000000 	nop
c0d00184:	8fbf0010 	lw	ra,16(sp)
c0d00188:	03e00008 	jr	ra
c0d0018c:	27bd0018 	addiu	sp,sp,24
c0d00190:	27bdffe8 	addiu	sp,sp,-24
c0d00194:	3c06c0d0 	lui	a2,0xc0d0
c0d00198:	afbf0010 	sw	ra,16(sp)
c0d0019c:	24c21da8 	addiu	v0,a2,7592
c0d001a0:	8c450014 	lw	a1,20(v0)
c0d001a4:	2403008e 	li	v1,142
c0d001a8:	aca40000 	sw	a0,0(a1)
c0d001ac:	8c440004 	lw	a0,4(v0)
c0d001b0:	ac830000 	sw	v1,0(a0)
c0d001b4:	0c34000a 	jal	0xc0d00028 <_wait_tcb>
c0d001b8:	00000000 	nop
c0d001bc:	10400003 	beqz	v0,0xc0d001cc
c0d001c0:	8fbf0010 	lw	ra,16(sp)
c0d001c4:	03e00008 	jr	ra
c0d001c8:	27bd0018 	addiu	sp,sp,24
c0d001cc:	0c34002f 	jal	0xc0d000bc
c0d001d0:	00000000 	nop
c0d001d4:	8fbf0010 	lw	ra,16(sp)
c0d001d8:	03e00008 	jr	ra
c0d001dc:	27bd0018 	addiu	sp,sp,24

i2c_stop:
c0d001e0:	27bdffe0 	addiu	sp,sp,-32
c0d001e4:	3c05c0d0 	lui	a1,0xc0d0
c0d001e8:	afb20018 	sw	s2,24(sp)
c0d001ec:	afbf001c 	sw	ra,28(sp)
c0d001f0:	afb10014 	sw	s1,20(sp)
c0d001f4:	afb00010 	sw	s0,16(sp)
c0d001f8:	24b21da8 	addiu	s2,a1,7592
c0d001fc:	8e440004 	lw	a0,4(s2)
c0d00200:	3c02c0d0 	lui	v0,0xc0d0
c0d00204:	2403008b 	li	v1,139
c0d00208:	8c500010 	lw	s0,16(v0)
c0d0020c:	ac830000 	sw	v1,0(a0)
c0d00210:	0c340575 	jal	0xc0d015d4
c0d00214:	24040001 	li	a0,1
c0d00218:	8e4a000c 	lw	t2,12(s2)
c0d0021c:	2610ffff 	addiu	s0,s0,-1
c0d00220:	8d510000 	lw	s1,0(t2)
c0d00224:	0010402b 	sltu	t0,zero,s0
c0d00228:	32290010 	andi	t1,s1,0x10
c0d0022c:	2d270001 	sltiu	a3,t1,1
c0d00230:	00e83024 	and	a2,a3,t0
c0d00234:	14c0fff6 	bnez	a2,0xc0d00210
c0d00238:	00000000 	nop
c0d0023c:	1200000a 	beqz	s0,0xc0d00268
c0d00240:	362f0010 	ori	t7,s1,0x10
c0d00244:	8e4e000c 	lw	t6,12(s2)
c0d00248:	8fbf001c 	lw	ra,28(sp)
c0d0024c:	8fb20018 	lw	s2,24(sp)
c0d00250:	8fb10014 	lw	s1,20(sp)
c0d00254:	8fb00010 	lw	s0,16(sp)
c0d00258:	27bd0020 	addiu	sp,sp,32
c0d0025c:	adcf0000 	sw	t7,0(t6)
c0d00260:	03e00008 	jr	ra
c0d00264:	00000000 	nop
c0d00268:	3c0dc0d0 	lui	t5,0xc0d0
c0d0026c:	3c0cc0d0 	lui	t4,0xc0d0
c0d00270:	3c0bc0d0 	lui	t3,0xc0d0
c0d00274:	25a418f4 	addiu	a0,t5,6388
c0d00278:	258518e8 	addiu	a1,t4,6376
c0d0027c:	25671784 	addiu	a3,t3,6020
c0d00280:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00284:	24060167 	li	a2,359
c0d00288:	8e4e000c 	lw	t6,12(s2)
c0d0028c:	362f0010 	ori	t7,s1,0x10
c0d00290:	8fbf001c 	lw	ra,28(sp)
c0d00294:	8fb20018 	lw	s2,24(sp)
c0d00298:	8fb10014 	lw	s1,20(sp)
c0d0029c:	8fb00010 	lw	s0,16(sp)
c0d002a0:	27bd0020 	addiu	sp,sp,32
c0d002a4:	adcf0000 	sw	t7,0(t6)
c0d002a8:	03e00008 	jr	ra
c0d002ac:	00000000 	nop

i2c_write_byte:
c0d002b0:	27bdffe8 	addiu	sp,sp,-24
c0d002b4:	3c07c0d0 	lui	a3,0xc0d0
c0d002b8:	afbf0010 	sw	ra,16(sp)
c0d002bc:	24e21da8 	addiu	v0,a3,7592
c0d002c0:	8c450014 	lw	a1,20(v0)
c0d002c4:	308600ff 	andi	a2,a0,0xff
c0d002c8:	aca60000 	sw	a2,0(a1)
c0d002cc:	8c440004 	lw	a0,4(v0)
c0d002d0:	24030082 	li	v1,130
c0d002d4:	ac830000 	sw	v1,0(a0)
c0d002d8:	0c34000a 	jal	0xc0d00028 <_wait_tcb>
c0d002dc:	00000000 	nop
c0d002e0:	10400003 	beqz	v0,0xc0d002f0
c0d002e4:	8fbf0010 	lw	ra,16(sp)
c0d002e8:	03e00008 	jr	ra
c0d002ec:	27bd0018 	addiu	sp,sp,24
c0d002f0:	0c34002f 	jal	0xc0d000bc
c0d002f4:	00000000 	nop
c0d002f8:	8fbf0010 	lw	ra,16(sp)
c0d002fc:	03e00008 	jr	ra
c0d00300:	27bd0018 	addiu	sp,sp,24

i2c_read_byte:
c0d00304:	27bdffe0 	addiu	sp,sp,-32
c0d00308:	3c03c0d0 	lui	v1,0xc0d0
c0d0030c:	24020001 	li	v0,1
c0d00310:	afb10014 	sw	s1,20(sp)
c0d00314:	afb00010 	sw	s0,16(sp)
c0d00318:	afbf0018 	sw	ra,24(sp)
c0d0031c:	24701da8 	addiu	s0,v1,7592
c0d00320:	10a20012 	beq	a1,v0,0xc0d0036c
c0d00324:	00808821 	move	s1,a0
c0d00328:	8e030004 	lw	v1,4(s0)
c0d0032c:	24020083 	li	v0,131
c0d00330:	ac620000 	sw	v0,0(v1)
c0d00334:	0c34000a 	jal	0xc0d00028 <_wait_tcb>
c0d00338:	00000000 	nop
c0d0033c:	0440000e 	bltz	v0,0xc0d00378
c0d00340:	3c04c0d0 	lui	a0,0xc0d0
c0d00344:	8e080014 	lw	t0,20(s0)
c0d00348:	00002021 	move	a0,zero
c0d0034c:	8d060000 	lw	a2,0(t0)
c0d00350:	a2260000 	sb	a2,0(s1)
c0d00354:	8fbf0018 	lw	ra,24(sp)
c0d00358:	8fb10014 	lw	s1,20(sp)
c0d0035c:	8fb00010 	lw	s0,16(sp)
c0d00360:	00801021 	move	v0,a0
c0d00364:	03e00008 	jr	ra
c0d00368:	27bd0020 	addiu	sp,sp,32
c0d0036c:	8e030004 	lw	v1,4(s0)
c0d00370:	1000ffef 	b	0xc0d00330
c0d00374:	24020082 	li	v0,130
c0d00378:	3c05c0d0 	lui	a1,0xc0d0
c0d0037c:	3c07c0d0 	lui	a3,0xc0d0
c0d00380:	24841928 	addiu	a0,a0,6440
c0d00384:	240601a7 	li	a2,423
c0d00388:	24a518e8 	addiu	a1,a1,6376
c0d0038c:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00390:	24e71790 	addiu	a3,a3,6032
c0d00394:	1000ffef 	b	0xc0d00354
c0d00398:	2404ffff 	li	a0,-1

i2c_puts:
c0d0039c:	27bdffe0 	addiu	sp,sp,-32
c0d003a0:	afb10014 	sw	s1,20(sp)
c0d003a4:	afb00010 	sw	s0,16(sp)
c0d003a8:	afbf001c 	sw	ra,28(sp)
c0d003ac:	afb20018 	sw	s2,24(sp)
c0d003b0:	00c08021 	move	s0,a2
c0d003b4:	00a08821 	move	s1,a1
c0d003b8:	10c00011 	beqz	a2,0xc0d00400
c0d003bc:	2402ffff 	li	v0,-1
c0d003c0:	0c340050 	jal	0xc0d00140 <i2c_start>
c0d003c4:	00000000 	nop
c0d003c8:	04410008 	bgez	v0,0xc0d003ec
c0d003cc:	00409021 	move	s2,v0
c0d003d0:	1000001b 	b	0xc0d00440
c0d003d4:	3c04c0d0 	lui	a0,0xc0d0
c0d003d8:	0c3400ac 	jal	0xc0d002b0 <i2c_write_byte>
c0d003dc:	2610ffff 	addiu	s0,s0,-1
c0d003e0:	00409021 	move	s2,v0
c0d003e4:	0440000c 	bltz	v0,0xc0d00418
c0d003e8:	26310001 	addiu	s1,s1,1
c0d003ec:	5e00fffa 	bgtzl	s0,0xc0d003d8
c0d003f0:	92240000 	lbu	a0,0(s1)
c0d003f4:	0c340078 	jal	0xc0d001e0 <i2c_stop>
c0d003f8:	00000000 	nop
c0d003fc:	02401021 	move	v0,s2
c0d00400:	8fbf001c 	lw	ra,28(sp)
c0d00404:	8fb20018 	lw	s2,24(sp)
c0d00408:	8fb10014 	lw	s1,20(sp)
c0d0040c:	8fb00010 	lw	s0,16(sp)
c0d00410:	03e00008 	jr	ra
c0d00414:	27bd0020 	addiu	sp,sp,32
c0d00418:	3c06c0d0 	lui	a2,0xc0d0
c0d0041c:	3c03c0d0 	lui	v1,0xc0d0
c0d00420:	3c02c0d0 	lui	v0,0xc0d0
c0d00424:	24c41994 	addiu	a0,a2,6548
c0d00428:	246518e8 	addiu	a1,v1,6376
c0d0042c:	244717a0 	addiu	a3,v0,6048
c0d00430:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00434:	240601d1 	li	a2,465
c0d00438:	1000ffee 	b	0xc0d003f4
c0d0043c:	00000000 	nop
c0d00440:	3c05c0d0 	lui	a1,0xc0d0
c0d00444:	3c07c0d0 	lui	a3,0xc0d0
c0d00448:	2484195c 	addiu	a0,a0,6492
c0d0044c:	24a518e8 	addiu	a1,a1,6376
c0d00450:	24e717a0 	addiu	a3,a3,6048
c0d00454:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00458:	240601c6 	li	a2,454
c0d0045c:	1000ffe5 	b	0xc0d003f4
c0d00460:	00000000 	nop

i2c_gets:
c0d00464:	27bdffd8 	addiu	sp,sp,-40
c0d00468:	afb10014 	sw	s1,20(sp)
c0d0046c:	afb00010 	sw	s0,16(sp)
c0d00470:	afbf0020 	sw	ra,32(sp)
c0d00474:	afb3001c 	sw	s3,28(sp)
c0d00478:	afb20018 	sw	s2,24(sp)
c0d0047c:	00c08021 	move	s0,a2
c0d00480:	00a08821 	move	s1,a1
c0d00484:	10c00016 	beqz	a2,0xc0d004e0
c0d00488:	2402ffff 	li	v0,-1
c0d0048c:	0c340050 	jal	0xc0d00140 <i2c_start>
c0d00490:	00000000 	nop
c0d00494:	04400023 	bltz	v0,0xc0d00524
c0d00498:	00409021 	move	s2,v0
c0d0049c:	1a00000d 	blez	s0,0xc0d004d4
c0d004a0:	24130001 	li	s3,1
c0d004a4:	02202021 	move	a0,s1
c0d004a8:	12130003 	beq	s0,s3,0xc0d004b8
c0d004ac:	00002821 	move	a1,zero
c0d004b0:	02202021 	move	a0,s1
c0d004b4:	24050001 	li	a1,1
c0d004b8:	0c3400c1 	jal	0xc0d00304 <i2c_read_byte>
c0d004bc:	2610ffff 	addiu	s0,s0,-1
c0d004c0:	00409021 	move	s2,v0
c0d004c4:	0440000d 	bltz	v0,0xc0d004fc
c0d004c8:	26310001 	addiu	s1,s1,1
c0d004cc:	1e00fff6 	bgtz	s0,0xc0d004a8
c0d004d0:	02202021 	move	a0,s1
c0d004d4:	0c340078 	jal	0xc0d001e0 <i2c_stop>
c0d004d8:	00000000 	nop
c0d004dc:	02401021 	move	v0,s2
c0d004e0:	8fbf0020 	lw	ra,32(sp)
c0d004e4:	8fb3001c 	lw	s3,28(sp)
c0d004e8:	8fb20018 	lw	s2,24(sp)
c0d004ec:	8fb10014 	lw	s1,20(sp)
c0d004f0:	8fb00010 	lw	s0,16(sp)
c0d004f4:	03e00008 	jr	ra
c0d004f8:	27bd0028 	addiu	sp,sp,40
c0d004fc:	3c06c0d0 	lui	a2,0xc0d0
c0d00500:	3c03c0d0 	lui	v1,0xc0d0
c0d00504:	3c02c0d0 	lui	v0,0xc0d0
c0d00508:	24c419cc 	addiu	a0,a2,6604
c0d0050c:	246518e8 	addiu	a1,v1,6376
c0d00510:	244717ac 	addiu	a3,v0,6060
c0d00514:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00518:	2406020c 	li	a2,524
c0d0051c:	1000ffed 	b	0xc0d004d4
c0d00520:	00000000 	nop
c0d00524:	3c04c0d0 	lui	a0,0xc0d0
c0d00528:	3c05c0d0 	lui	a1,0xc0d0
c0d0052c:	3c07c0d0 	lui	a3,0xc0d0
c0d00530:	24841a04 	addiu	a0,a0,6660
c0d00534:	24a518e8 	addiu	a1,a1,6376
c0d00538:	24e717ac 	addiu	a3,a3,6060
c0d0053c:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00540:	240601f7 	li	a2,503
c0d00544:	1000ffe3 	b	0xc0d004d4
c0d00548:	00000000 	nop

i2c_write_one_reg:
c0d0054c:	27bdffe0 	addiu	sp,sp,-32
c0d00550:	afb20018 	sw	s2,24(sp)
c0d00554:	afb10014 	sw	s1,20(sp)
c0d00558:	afb00010 	sw	s0,16(sp)
c0d0055c:	00c09021 	move	s2,a2
c0d00560:	afbf001c 	sw	ra,28(sp)
c0d00564:	0c340050 	jal	0xc0d00140 <i2c_start>
c0d00568:	00a08021 	move	s0,a1
c0d0056c:	3c05c0d0 	lui	a1,0xc0d0
c0d00570:	3c07c0d0 	lui	a3,0xc0d0
c0d00574:	00408821 	move	s1,v0
c0d00578:	320400ff 	andi	a0,s0,0xff
c0d0057c:	24a518e8 	addiu	a1,a1,6376
c0d00580:	24e717b8 	addiu	a3,a3,6072
c0d00584:	0440002b 	bltz	v0,0xc0d00634
c0d00588:	2406022d 	li	a2,557
c0d0058c:	0c3400ac 	jal	0xc0d002b0 <i2c_write_byte>
c0d00590:	00000000 	nop
c0d00594:	00408821 	move	s1,v0
c0d00598:	3c06c0d0 	lui	a2,0xc0d0
c0d0059c:	3c03c0d0 	lui	v1,0xc0d0
c0d005a0:	3c02c0d0 	lui	v0,0xc0d0
c0d005a4:	24c41a3c 	addiu	a0,a2,6716
c0d005a8:	246518e8 	addiu	a1,v1,6376
c0d005ac:	244717b8 	addiu	a3,v0,6072
c0d005b0:	06200022 	bltz	s1,0xc0d0063c
c0d005b4:	24060234 	li	a2,564
c0d005b8:	0c3400ac 	jal	0xc0d002b0 <i2c_write_byte>
c0d005bc:	92440001 	lbu	a0,1(s2)
c0d005c0:	3c0ac0d0 	lui	t2,0xc0d0
c0d005c4:	3c09c0d0 	lui	t1,0xc0d0
c0d005c8:	3c08c0d0 	lui	t0,0xc0d0
c0d005cc:	00408821 	move	s1,v0
c0d005d0:	25441a74 	addiu	a0,t2,6772
c0d005d4:	252518e8 	addiu	a1,t1,6376
c0d005d8:	250717b8 	addiu	a3,t0,6072
c0d005dc:	04400017 	bltz	v0,0xc0d0063c
c0d005e0:	2406023b 	li	a2,571
c0d005e4:	0c3400ac 	jal	0xc0d002b0 <i2c_write_byte>
c0d005e8:	92440000 	lbu	a0,0(s2)
c0d005ec:	3c0dc0d0 	lui	t5,0xc0d0
c0d005f0:	3c0cc0d0 	lui	t4,0xc0d0
c0d005f4:	3c0bc0d0 	lui	t3,0xc0d0
c0d005f8:	00408821 	move	s1,v0
c0d005fc:	25a41aac 	addiu	a0,t5,6828
c0d00600:	258518e8 	addiu	a1,t4,6376
c0d00604:	256717b8 	addiu	a3,t3,6072
c0d00608:	0440000c 	bltz	v0,0xc0d0063c
c0d0060c:	24060242 	li	a2,578
c0d00610:	0c340078 	jal	0xc0d001e0 <i2c_stop>
c0d00614:	00000000 	nop
c0d00618:	02201021 	move	v0,s1
c0d0061c:	8fbf001c 	lw	ra,28(sp)
c0d00620:	8fb20018 	lw	s2,24(sp)
c0d00624:	8fb10014 	lw	s1,20(sp)
c0d00628:	8fb00010 	lw	s0,16(sp)
c0d0062c:	03e00008 	jr	ra
c0d00630:	27bd0020 	addiu	sp,sp,32
c0d00634:	3c04c0d0 	lui	a0,0xc0d0
c0d00638:	24841ae4 	addiu	a0,a0,6884
c0d0063c:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00640:	00000000 	nop
c0d00644:	0c340078 	jal	0xc0d001e0 <i2c_stop>
c0d00648:	00000000 	nop
c0d0064c:	02201021 	move	v0,s1
c0d00650:	8fbf001c 	lw	ra,28(sp)
c0d00654:	8fb20018 	lw	s2,24(sp)
c0d00658:	8fb10014 	lw	s1,20(sp)
c0d0065c:	8fb00010 	lw	s0,16(sp)
c0d00660:	03e00008 	jr	ra
c0d00664:	27bd0020 	addiu	sp,sp,32

i2c_write_one_reg1:
c0d00668:	27bdffe0 	addiu	sp,sp,-32
c0d0066c:	afb20018 	sw	s2,24(sp)
c0d00670:	afb10014 	sw	s1,20(sp)
c0d00674:	afb00010 	sw	s0,16(sp)
c0d00678:	00c09021 	move	s2,a2
c0d0067c:	afbf001c 	sw	ra,28(sp)
c0d00680:	0c340050 	jal	0xc0d00140 <i2c_start>
c0d00684:	00a08021 	move	s0,a1
c0d00688:	3c05c0d0 	lui	a1,0xc0d0
c0d0068c:	3c07c0d0 	lui	a3,0xc0d0
c0d00690:	00408821 	move	s1,v0
c0d00694:	320400ff 	andi	a0,s0,0xff
c0d00698:	24a518e8 	addiu	a1,a1,6376
c0d0069c:	24e717cc 	addiu	a3,a3,6092
c0d006a0:	04400020 	bltz	v0,0xc0d00724
c0d006a4:	24060253 	li	a2,595
c0d006a8:	0c3400ac 	jal	0xc0d002b0 <i2c_write_byte>
c0d006ac:	00000000 	nop
c0d006b0:	00408821 	move	s1,v0
c0d006b4:	3c06c0d0 	lui	a2,0xc0d0
c0d006b8:	3c03c0d0 	lui	v1,0xc0d0
c0d006bc:	3c02c0d0 	lui	v0,0xc0d0
c0d006c0:	24c41a3c 	addiu	a0,a2,6716
c0d006c4:	246518e8 	addiu	a1,v1,6376
c0d006c8:	244717cc 	addiu	a3,v0,6092
c0d006cc:	06200017 	bltz	s1,0xc0d0072c
c0d006d0:	2406025a 	li	a2,602
c0d006d4:	0c3400ac 	jal	0xc0d002b0 <i2c_write_byte>
c0d006d8:	92440000 	lbu	a0,0(s2)
c0d006dc:	3c0ac0d0 	lui	t2,0xc0d0
c0d006e0:	3c09c0d0 	lui	t1,0xc0d0
c0d006e4:	3c08c0d0 	lui	t0,0xc0d0
c0d006e8:	00408821 	move	s1,v0
c0d006ec:	25441aac 	addiu	a0,t2,6828
c0d006f0:	252518e8 	addiu	a1,t1,6376
c0d006f4:	250717cc 	addiu	a3,t0,6092
c0d006f8:	0440000c 	bltz	v0,0xc0d0072c
c0d006fc:	24060261 	li	a2,609
c0d00700:	0c340078 	jal	0xc0d001e0 <i2c_stop>
c0d00704:	00000000 	nop
c0d00708:	02201021 	move	v0,s1
c0d0070c:	8fbf001c 	lw	ra,28(sp)
c0d00710:	8fb20018 	lw	s2,24(sp)
c0d00714:	8fb10014 	lw	s1,20(sp)
c0d00718:	8fb00010 	lw	s0,16(sp)
c0d0071c:	03e00008 	jr	ra
c0d00720:	27bd0020 	addiu	sp,sp,32
c0d00724:	3c04c0d0 	lui	a0,0xc0d0
c0d00728:	24841ae4 	addiu	a0,a0,6884
c0d0072c:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00730:	00000000 	nop
c0d00734:	0c340078 	jal	0xc0d001e0 <i2c_stop>
c0d00738:	00000000 	nop
c0d0073c:	02201021 	move	v0,s1
c0d00740:	8fbf001c 	lw	ra,28(sp)
c0d00744:	8fb20018 	lw	s2,24(sp)
c0d00748:	8fb10014 	lw	s1,20(sp)
c0d0074c:	8fb00010 	lw	s0,16(sp)
c0d00750:	03e00008 	jr	ra
c0d00754:	27bd0020 	addiu	sp,sp,32

i2c_read_one_reg:
c0d00758:	27bdffd0 	addiu	sp,sp,-48
c0d0075c:	afb30024 	sw	s3,36(sp)
c0d00760:	afb20020 	sw	s2,32(sp)
c0d00764:	afb1001c 	sw	s1,28(sp)
c0d00768:	afb00018 	sw	s0,24(sp)
c0d0076c:	afbf0028 	sw	ra,40(sp)
c0d00770:	00a08821 	move	s1,a1
c0d00774:	00c09821 	move	s3,a2
c0d00778:	a3a00010 	sb	zero,16(sp)
c0d0077c:	0c340050 	jal	0xc0d00140 <i2c_start>
c0d00780:	00809021 	move	s2,a0
c0d00784:	04400021 	bltz	v0,0xc0d0080c
c0d00788:	00408021 	move	s0,v0
c0d0078c:	0c3400ac 	jal	0xc0d002b0 <i2c_write_byte>
c0d00790:	322400ff 	andi	a0,s1,0xff
c0d00794:	0440002f 	bltz	v0,0xc0d00854
c0d00798:	00408021 	move	s0,v0
c0d0079c:	0c340064 	jal	0xc0d00190
c0d007a0:	26440001 	addiu	a0,s2,1
c0d007a4:	04400035 	bltz	v0,0xc0d0087c
c0d007a8:	00408021 	move	s0,v0
c0d007ac:	27a40010 	addiu	a0,sp,16
c0d007b0:	0c3400c1 	jal	0xc0d00304 <i2c_read_byte>
c0d007b4:	24050001 	li	a1,1
c0d007b8:	0440003a 	bltz	v0,0xc0d008a4
c0d007bc:	00408021 	move	s0,v0
c0d007c0:	93ae0010 	lbu	t6,16(sp)
c0d007c4:	27a40010 	addiu	a0,sp,16
c0d007c8:	00002821 	move	a1,zero
c0d007cc:	0c3400c1 	jal	0xc0d00304 <i2c_read_byte>
c0d007d0:	000e8a00 	sll	s1,t6,0x8
c0d007d4:	0440003d 	bltz	v0,0xc0d008cc
c0d007d8:	00408021 	move	s0,v0
c0d007dc:	93b90010 	lbu	t9,16(sp)
c0d007e0:	0239c021 	addu	t8,s1,t9
c0d007e4:	0c340078 	jal	0xc0d001e0 <i2c_stop>
c0d007e8:	ae780000 	sw	t8,0(s3)
c0d007ec:	02001021 	move	v0,s0
c0d007f0:	8fbf0028 	lw	ra,40(sp)
c0d007f4:	8fb30024 	lw	s3,36(sp)
c0d007f8:	8fb20020 	lw	s2,32(sp)
c0d007fc:	8fb1001c 	lw	s1,28(sp)
c0d00800:	8fb00018 	lw	s0,24(sp)
c0d00804:	03e00008 	jr	ra
c0d00808:	27bd0030 	addiu	sp,sp,48
c0d0080c:	3c04c0d0 	lui	a0,0xc0d0
c0d00810:	3c05c0d0 	lui	a1,0xc0d0
c0d00814:	3c07c0d0 	lui	a3,0xc0d0
c0d00818:	24841ae4 	addiu	a0,a0,6884
c0d0081c:	24a518e8 	addiu	a1,a1,6376
c0d00820:	24e717e0 	addiu	a3,a3,6112
c0d00824:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00828:	240602cb 	li	a2,715
c0d0082c:	0c340078 	jal	0xc0d001e0 <i2c_stop>
c0d00830:	00000000 	nop
c0d00834:	02001021 	move	v0,s0
c0d00838:	8fbf0028 	lw	ra,40(sp)
c0d0083c:	8fb30024 	lw	s3,36(sp)
c0d00840:	8fb20020 	lw	s2,32(sp)
c0d00844:	8fb1001c 	lw	s1,28(sp)
c0d00848:	8fb00018 	lw	s0,24(sp)
c0d0084c:	03e00008 	jr	ra
c0d00850:	27bd0030 	addiu	sp,sp,48
c0d00854:	3c06c0d0 	lui	a2,0xc0d0
c0d00858:	3c03c0d0 	lui	v1,0xc0d0
c0d0085c:	3c02c0d0 	lui	v0,0xc0d0
c0d00860:	24c41b18 	addiu	a0,a2,6936
c0d00864:	246518e8 	addiu	a1,v1,6376
c0d00868:	244717e0 	addiu	a3,v0,6112
c0d0086c:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00870:	240602d2 	li	a2,722
c0d00874:	1000ffed 	b	0xc0d0082c
c0d00878:	00000000 	nop
c0d0087c:	3c0ac0d0 	lui	t2,0xc0d0
c0d00880:	3c09c0d0 	lui	t1,0xc0d0
c0d00884:	3c08c0d0 	lui	t0,0xc0d0
c0d00888:	25441b4c 	addiu	a0,t2,6988
c0d0088c:	252518e8 	addiu	a1,t1,6376
c0d00890:	250717e0 	addiu	a3,t0,6112
c0d00894:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00898:	240602d9 	li	a2,729
c0d0089c:	1000ffe3 	b	0xc0d0082c
c0d008a0:	00000000 	nop
c0d008a4:	3c0dc0d0 	lui	t5,0xc0d0
c0d008a8:	3c0cc0d0 	lui	t4,0xc0d0
c0d008ac:	3c0bc0d0 	lui	t3,0xc0d0
c0d008b0:	25a41b84 	addiu	a0,t5,7044
c0d008b4:	258518e8 	addiu	a1,t4,6376
c0d008b8:	256717e0 	addiu	a3,t3,6112
c0d008bc:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d008c0:	240602e0 	li	a2,736
c0d008c4:	1000ffd9 	b	0xc0d0082c
c0d008c8:	00000000 	nop
c0d008cc:	3c12c0d0 	lui	s2,0xc0d0
c0d008d0:	3c11c0d0 	lui	s1,0xc0d0
c0d008d4:	3c0fc0d0 	lui	t7,0xc0d0
c0d008d8:	26441b84 	addiu	a0,s2,7044
c0d008dc:	262518e8 	addiu	a1,s1,6376
c0d008e0:	25e717e0 	addiu	a3,t7,6112
c0d008e4:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d008e8:	240602e8 	li	a2,744
c0d008ec:	1000ffcf 	b	0xc0d0082c
c0d008f0:	00000000 	nop

i2c_init:
c0d008f4:	27bdffe0 	addiu	sp,sp,-32
c0d008f8:	afb20018 	sw	s2,24(sp)
c0d008fc:	afb10014 	sw	s1,20(sp)
c0d00900:	00809021 	move	s2,a0
c0d00904:	00a08821 	move	s1,a1
c0d00908:	24040017 	li	a0,23
c0d0090c:	24050001 	li	a1,1
c0d00910:	00003021 	move	a2,zero
c0d00914:	afb00010 	sw	s0,16(sp)
c0d00918:	afbf001c 	sw	ra,28(sp)
c0d0091c:	0c34059f 	jal	0xc0d0167c
c0d00920:	00003821 	move	a3,zero
c0d00924:	14400051 	bnez	v0,0xc0d00a6c
c0d00928:	00408021 	move	s0,v0
c0d0092c:	24100064 	li	s0,100
c0d00930:	24040017 	li	a0,23
c0d00934:	0c3405ad 	jal	0xc0d016b4
c0d00938:	0231800b 	movn	s0,s1,s1
c0d0093c:	16400047 	bnez	s2,0xc0d00a5c
c0d00940:	24020001 	li	v0,1
c0d00944:	3c09b018 	lui	t1,0xb018
c0d00948:	3c0cc0d0 	lui	t4,0xc0d0
c0d0094c:	25911da8 	addiu	s1,t4,7592
c0d00950:	35270010 	ori	a3,t1,0x10
c0d00954:	353f0004 	ori	ra,t1,0x4
c0d00958:	35390008 	ori	t9,t1,0x8
c0d0095c:	3538000c 	ori	t8,t1,0xc
c0d00960:	ae270014 	sw	a3,20(s1)
c0d00964:	ae3f0008 	sw	ra,8(s1)
c0d00968:	ae39000c 	sw	t9,12(s1)
c0d0096c:	ae380010 	sw	t8,16(s1)
c0d00970:	ae290004 	sw	t1,4(s1)
c0d00974:	0c34003e 	jal	0xc0d000f8
c0d00978:	ad921da8 	sw	s2,7592(t4)
c0d0097c:	240c03e8 	li	t4,1000
c0d00980:	0190001b 	divu	zero,t4,s0
c0d00984:	020001f4 	teq	s0,zero,0x7
c0d00988:	3c0fb001 	lui	t7,0xb001
c0d0098c:	35ee0010 	ori	t6,t7,0x10
c0d00990:	8deb0000 	lw	t3,0(t7)
c0d00994:	8dcd0000 	lw	t5,0(t6)
c0d00998:	8dc30000 	lw	v1,0(t6)
c0d0099c:	8dc80000 	lw	t0,0(t6)
c0d009a0:	7daa0900 	ext	t2,t5,0x4,0x2
c0d009a4:	7c620980 	ext	v0,v1,0x6,0x2
c0d009a8:	3166007f 	andi	a2,t3,0x7f
c0d009ac:	7d051a00 	ext	a1,t0,0x8,0x4
c0d009b0:	254b0001 	addiu	t3,t2,1
c0d009b4:	244a0001 	addiu	t2,v0,1
c0d009b8:	24b80001 	addiu	t8,a1,1
c0d009bc:	00062040 	sll	a0,a2,0x1
c0d009c0:	000bf82b 	sltu	ra,zero,t3
c0d009c4:	000a382b 	sltu	a3,zero,t2
c0d009c8:	00864821 	addu	t1,a0,a2
c0d009cc:	2f190002 	sltiu	t9,t8,2
c0d009d0:	24060002 	li	a2,2
c0d009d4:	3c0ec0d0 	lui	t6,0xc0d0
c0d009d8:	3c03c0d0 	lui	v1,0xc0d0
c0d009dc:	03e74024 	and	t0,ra,a3
c0d009e0:	00092840 	sll	a1,t1,0x1
c0d009e4:	0319300a 	movz	a2,t8,t9
c0d009e8:	00004821 	move	t1,zero
c0d009ec:	00009012 	mflo	s2
c0d009f0:	001268c0 	sll	t5,s2,0x3
c0d009f4:	01b28821 	addu	s1,t5,s2
c0d009f8:	00117880 	sll	t7,s1,0x2
c0d009fc:	adcf0014 	sw	t7,20(t6)
c0d00a00:	11000006 	beqz	t0,0xc0d00a1c
c0d00a04:	ac6d0010 	sw	t5,16(v1)
c0d00a08:	716a2002 	mul	a0,t3,t2
c0d00a0c:	70869002 	mul	s2,a0,a2
c0d00a10:	00b2001b 	divu	zero,a1,s2
c0d00a14:	024001f4 	teq	s2,zero,0x7
c0d00a18:	00004812 	mflo	t1
c0d00a1c:	712c1002 	mul	v0,t1,t4
c0d00a20:	00504021 	addu	t0,v0,s0
c0d00a24:	2505ffff 	addiu	a1,t0,-1
c0d00a28:	00b0001b 	divu	zero,a1,s0
c0d00a2c:	020001f4 	teq	s0,zero,0x7
c0d00a30:	00003012 	mflo	a2
c0d00a34:	24d0000f 	addiu	s0,a2,15
c0d00a38:	0c340036 	jal	0xc0d000d8
c0d00a3c:	00102102 	srl	a0,s0,0x4
c0d00a40:	00001021 	move	v0,zero
c0d00a44:	8fbf001c 	lw	ra,28(sp)
c0d00a48:	8fb20018 	lw	s2,24(sp)
c0d00a4c:	8fb10014 	lw	s1,20(sp)
c0d00a50:	8fb00010 	lw	s0,16(sp)
c0d00a54:	03e00008 	jr	ra
c0d00a58:	27bd0020 	addiu	sp,sp,32
c0d00a5c:	1242ffba 	beq	s2,v0,0xc0d00948
c0d00a60:	3c09b018 	lui	t1,0xb018
c0d00a64:	1000fff7 	b	0xc0d00a44
c0d00a68:	2402ffff 	li	v0,-1
c0d00a6c:	3c04c0d0 	lui	a0,0xc0d0
c0d00a70:	3c05c0d0 	lui	a1,0xc0d0
c0d00a74:	3c07c0d0 	lui	a3,0xc0d0
c0d00a78:	24841bb8 	addiu	a0,a0,7096
c0d00a7c:	24a518e8 	addiu	a1,a1,6376
c0d00a80:	24e717f4 	addiu	a3,a3,6132
c0d00a84:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00a88:	24060308 	li	a2,776
c0d00a8c:	02001021 	move	v0,s0
c0d00a90:	8fbf001c 	lw	ra,28(sp)
c0d00a94:	8fb20018 	lw	s2,24(sp)
c0d00a98:	8fb10014 	lw	s1,20(sp)
c0d00a9c:	8fb00010 	lw	s0,16(sp)
c0d00aa0:	03e00008 	jr	ra
c0d00aa4:	27bd0020 	addiu	sp,sp,32

i2c_release:
c0d00aa8:	27bdffe8 	addiu	sp,sp,-24
c0d00aac:	3c03c0d0 	lui	v1,0xc0d0
c0d00ab0:	afbf0010 	sw	ra,16(sp)
c0d00ab4:	8c661da8 	lw	a2,7592(v1)
c0d00ab8:	24651da8 	addiu	a1,v1,7592
c0d00abc:	2cc20002 	sltiu	v0,a2,2
c0d00ac0:	24040017 	li	a0,23
c0d00ac4:	10400009 	beqz	v0,0xc0d00aec
c0d00ac8:	2403ffff 	li	v1,-1
c0d00acc:	8ca70004 	lw	a3,4(a1)
c0d00ad0:	ace00000 	sw	zero,0(a3)
c0d00ad4:	0c3405b4 	jal	0xc0d016d0
c0d00ad8:	00000000 	nop
c0d00adc:	24040017 	li	a0,23
c0d00ae0:	0c3405a6 	jal	0xc0d01698
c0d00ae4:	24050001 	li	a1,1
c0d00ae8:	00001821 	move	v1,zero
c0d00aec:	8fbf0010 	lw	ra,16(sp)
c0d00af0:	00601021 	move	v0,v1
c0d00af4:	03e00008 	jr	ra
c0d00af8:	27bd0018 	addiu	sp,sp,24

i2c_read_one_reg1:
c0d00afc:	27bdffd0 	addiu	sp,sp,-48
c0d00b00:	afb40028 	sw	s4,40(sp)
c0d00b04:	afb30024 	sw	s3,36(sp)
c0d00b08:	afb20020 	sw	s2,32(sp)
c0d00b0c:	afb1001c 	sw	s1,28(sp)
c0d00b10:	afb00018 	sw	s0,24(sp)
c0d00b14:	00c0a021 	move	s4,a2
c0d00b18:	00a09821 	move	s3,a1
c0d00b1c:	00809021 	move	s2,a0
c0d00b20:	afbf002c 	sw	ra,44(sp)
c0d00b24:	0c340050 	jal	0xc0d00140 <i2c_start>
c0d00b28:	a3a00010 	sb	zero,16(sp)
c0d00b2c:	00408021 	move	s0,v0
c0d00b30:	3c02c0d0 	lui	v0,0xc0d0
c0d00b34:	245118e8 	addiu	s1,v0,6376
c0d00b38:	3c04c0d0 	lui	a0,0xc0d0
c0d00b3c:	3c07c0d0 	lui	a3,0xc0d0
c0d00b40:	24841bf4 	addiu	a0,a0,7156
c0d00b44:	24e71800 	addiu	a3,a3,6144
c0d00b48:	02202821 	move	a1,s1
c0d00b4c:	0600003c 	bltz	s0,0xc0d00c40
c0d00b50:	24060281 	li	a2,641
c0d00b54:	0c3400ac 	jal	0xc0d002b0 <i2c_write_byte>
c0d00b58:	326400ff 	andi	a0,s3,0xff
c0d00b5c:	3c09c0d0 	lui	t1,0xc0d0
c0d00b60:	3c06c0d0 	lui	a2,0xc0d0
c0d00b64:	253118e8 	addiu	s1,t1,6376
c0d00b68:	3c08c0d0 	lui	t0,0xc0d0
c0d00b6c:	24c71800 	addiu	a3,a2,6144
c0d00b70:	00408021 	move	s0,v0
c0d00b74:	25041c20 	addiu	a0,t0,7200
c0d00b78:	02202821 	move	a1,s1
c0d00b7c:	0440004e 	bltz	v0,0xc0d00cb8
c0d00b80:	24060289 	li	a2,649
c0d00b84:	0c340064 	jal	0xc0d00190
c0d00b88:	26440001 	addiu	a0,s2,1
c0d00b8c:	3c0ec0d0 	lui	t6,0xc0d0
c0d00b90:	25d118e8 	addiu	s1,t6,6376
c0d00b94:	3c0dc0d0 	lui	t5,0xc0d0
c0d00b98:	3c0cc0d0 	lui	t4,0xc0d0
c0d00b9c:	00408021 	move	s0,v0
c0d00ba0:	25a41c4c 	addiu	a0,t5,7244
c0d00ba4:	25871800 	addiu	a3,t4,6144
c0d00ba8:	02202821 	move	a1,s1
c0d00bac:	0440004d 	bltz	v0,0xc0d00ce4
c0d00bb0:	24060291 	li	a2,657
c0d00bb4:	27a40010 	addiu	a0,sp,16
c0d00bb8:	0c3400c1 	jal	0xc0d00304 <i2c_read_byte>
c0d00bbc:	00002821 	move	a1,zero
c0d00bc0:	3c1fc0d0 	lui	ra,0xc0d0
c0d00bc4:	27f118e8 	addiu	s1,ra,6376
c0d00bc8:	3c19c0d0 	lui	t9,0xc0d0
c0d00bcc:	3c18c0d0 	lui	t8,0xc0d0
c0d00bd0:	00408021 	move	s0,v0
c0d00bd4:	27241c78 	addiu	a0,t9,7288
c0d00bd8:	27071800 	addiu	a3,t8,6144
c0d00bdc:	02202821 	move	a1,s1
c0d00be0:	0440004a 	bltz	v0,0xc0d00d0c
c0d00be4:	24060299 	li	a2,665
c0d00be8:	93a40010 	lbu	a0,16(sp)
c0d00bec:	0c340078 	jal	0xc0d001e0 <i2c_stop>
c0d00bf0:	a2840000 	sb	a0,0(s4)
c0d00bf4:	0c3402aa 	jal	0xc0d00aa8 <i2c_release>
c0d00bf8:	00000000 	nop
c0d00bfc:	92850000 	lbu	a1,0(s4)
c0d00c00:	3c02c0d0 	lui	v0,0xc0d0
c0d00c04:	24441ca4 	addiu	a0,v0,7332
c0d00c08:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00c0c:	3c14c0d0 	lui	s4,0xc0d0
c0d00c10:	26841cb8 	addiu	a0,s4,7352
c0d00c14:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00c18:	02602821 	move	a1,s3
c0d00c1c:	02001021 	move	v0,s0
c0d00c20:	8fbf002c 	lw	ra,44(sp)
c0d00c24:	8fb40028 	lw	s4,40(sp)
c0d00c28:	8fb30024 	lw	s3,36(sp)
c0d00c2c:	8fb20020 	lw	s2,32(sp)
c0d00c30:	8fb1001c 	lw	s1,28(sp)
c0d00c34:	8fb00018 	lw	s0,24(sp)
c0d00c38:	03e00008 	jr	ra
c0d00c3c:	27bd0030 	addiu	sp,sp,48
c0d00c40:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00c44:	00000000 	nop
c0d00c48:	3c05c0d0 	lui	a1,0xc0d0
c0d00c4c:	3c03c0d0 	lui	v1,0xc0d0
c0d00c50:	24a41ae4 	addiu	a0,a1,6884
c0d00c54:	24671814 	addiu	a3,v1,6164
c0d00c58:	02202821 	move	a1,s1
c0d00c5c:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00c60:	24060282 	li	a2,642
c0d00c64:	0c340078 	jal	0xc0d001e0 <i2c_stop>
c0d00c68:	00000000 	nop
c0d00c6c:	0c3402aa 	jal	0xc0d00aa8 <i2c_release>
c0d00c70:	00000000 	nop
c0d00c74:	92850000 	lbu	a1,0(s4)
c0d00c78:	3c02c0d0 	lui	v0,0xc0d0
c0d00c7c:	24441ca4 	addiu	a0,v0,7332
c0d00c80:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00c84:	3c14c0d0 	lui	s4,0xc0d0
c0d00c88:	26841cb8 	addiu	a0,s4,7352
c0d00c8c:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00c90:	02602821 	move	a1,s3
c0d00c94:	02001021 	move	v0,s0
c0d00c98:	8fbf002c 	lw	ra,44(sp)
c0d00c9c:	8fb40028 	lw	s4,40(sp)
c0d00ca0:	8fb30024 	lw	s3,36(sp)
c0d00ca4:	8fb20020 	lw	s2,32(sp)
c0d00ca8:	8fb1001c 	lw	s1,28(sp)
c0d00cac:	8fb00018 	lw	s0,24(sp)
c0d00cb0:	03e00008 	jr	ra
c0d00cb4:	27bd0030 	addiu	sp,sp,48
c0d00cb8:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00cbc:	00000000 	nop
c0d00cc0:	3c0bc0d0 	lui	t3,0xc0d0
c0d00cc4:	3c0ac0d0 	lui	t2,0xc0d0
c0d00cc8:	25641b18 	addiu	a0,t3,6936
c0d00ccc:	02202821 	move	a1,s1
c0d00cd0:	25471814 	addiu	a3,t2,6164
c0d00cd4:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00cd8:	2406028a 	li	a2,650
c0d00cdc:	1000ffe1 	b	0xc0d00c64
c0d00ce0:	00000000 	nop
c0d00ce4:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00ce8:	3c12c0d0 	lui	s2,0xc0d0
c0d00cec:	3c0fc0d0 	lui	t7,0xc0d0
c0d00cf0:	26441b4c 	addiu	a0,s2,6988
c0d00cf4:	02202821 	move	a1,s1
c0d00cf8:	25e71814 	addiu	a3,t7,6164
c0d00cfc:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00d00:	24060292 	li	a2,658
c0d00d04:	1000ffd7 	b	0xc0d00c64
c0d00d08:	00000000 	nop
c0d00d0c:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00d10:	00000000 	nop
c0d00d14:	3c07c0d0 	lui	a3,0xc0d0
c0d00d18:	02202821 	move	a1,s1
c0d00d1c:	3c11c0d0 	lui	s1,0xc0d0
c0d00d20:	24e41b84 	addiu	a0,a3,7044
c0d00d24:	2406029a 	li	a2,666
c0d00d28:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00d2c:	26271814 	addiu	a3,s1,6164
c0d00d30:	1000ffcc 	b	0xc0d00c64
c0d00d34:	00000000 	nop

onoff_key_init:
c0d00d38:	3c06b000 	lui	a2,0xb000
c0d00d3c:	34c20008 	ori	v0,a2,0x8
c0d00d40:	24030003 	li	v1,3
c0d00d44:	ac430000 	sw	v1,0(v0)
c0d00d48:	34c5000c 	ori	a1,a2,0xc
c0d00d4c:	24040002 	li	a0,2
c0d00d50:	00001021 	move	v0,zero
c0d00d54:	aca40000 	sw	a0,0(a1)
c0d00d58:	03e00008 	jr	ra
c0d00d5c:	00000000 	nop
c0d00d60:	3c03b000 	lui	v1,0xb000
c0d00d64:	34620008 	ori	v0,v1,0x8
c0d00d68:	ac400000 	sw	zero,0(v0)
c0d00d6c:	03e00008 	jr	ra
c0d00d70:	00001021 	move	v0,zero

onoff_key_read:
c0d00d74:	27bdffe8 	addiu	sp,sp,-24
c0d00d78:	3c03b000 	lui	v1,0xb000
c0d00d7c:	afb00010 	sw	s0,16(sp)
c0d00d80:	34660008 	ori	a2,v1,0x8
c0d00d84:	afbf0014 	sw	ra,20(sp)
c0d00d88:	8cc50000 	lw	a1,0(a2)
c0d00d8c:	3c04c0d0 	lui	a0,0xc0d0
c0d00d90:	30a20001 	andi	v0,a1,0x1
c0d00d94:	24841ccc 	addiu	a0,a0,7372
c0d00d98:	3c10c0d0 	lui	s0,0xc0d0
c0d00d9c:	1440001b 	bnez	v0,0xc0d00e0c
c0d00da0:	30a30002 	andi	v1,a1,0x2
c0d00da4:	3c08c0d0 	lui	t0,0xc0d0
c0d00da8:	1460000f 	bnez	v1,0xc0d00de8
c0d00dac:	25041ce8 	addiu	a0,t0,7400
c0d00db0:	8e061d84 	lw	a2,7556(s0)
c0d00db4:	10c00007 	beqz	a2,0xc0d00dd4
c0d00db8:	3c04c0d0 	lui	a0,0xc0d0
c0d00dbc:	8c8d1d80 	lw	t5,7552(a0)
c0d00dc0:	25ac0001 	addiu	t4,t5,1
c0d00dc4:	2d8b0008 	sltiu	t3,t4,8
c0d00dc8:	15600002 	bnez	t3,0xc0d00dd4
c0d00dcc:	ac8c1d80 	sw	t4,7552(a0)
c0d00dd0:	ae001d84 	sw	zero,7556(s0)
c0d00dd4:	8e021d84 	lw	v0,7556(s0)
c0d00dd8:	8fbf0014 	lw	ra,20(sp)
c0d00ddc:	8fb00010 	lw	s0,16(sp)
c0d00de0:	03e00008 	jr	ra
c0d00de4:	27bd0018 	addiu	sp,sp,24
c0d00de8:	240a0008 	li	t2,8
c0d00dec:	3c09c0d0 	lui	t1,0xc0d0
c0d00df0:	ae0a1d84 	sw	t2,7556(s0)
c0d00df4:	ad201d80 	sw	zero,7552(t1)
c0d00df8:	acc50000 	sw	a1,0(a2)
c0d00dfc:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00e00:	00000000 	nop
c0d00e04:	1000ffea 	b	0xc0d00db0
c0d00e08:	00000000 	nop
c0d00e0c:	3c070002 	lui	a3,0x2
c0d00e10:	ae071d84 	sw	a3,7556(s0)
c0d00e14:	acc50000 	sw	a1,0(a2)
c0d00e18:	3c05c0d0 	lui	a1,0xc0d0
c0d00e1c:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d00e20:	aca01d80 	sw	zero,7552(a1)
c0d00e24:	1000ffe2 	b	0xc0d00db0
c0d00e28:	00000000 	nop

remote_adc_enable:
c0d00e2c:	3c06b000 	lui	a2,0xb000
c0d00e30:	34c20018 	ori	v0,a2,0x18
c0d00e34:	8c450000 	lw	a1,0(v0)
c0d00e38:	3c040010 	lui	a0,0x10
c0d00e3c:	00a41825 	or	v1,a1,a0
c0d00e40:	ac430000 	sw	v1,0(v0)
c0d00e44:	03e00008 	jr	ra
c0d00e48:	00001021 	move	v0,zero

remote_adc_disable:
c0d00e4c:	3c07b000 	lui	a3,0xb000
c0d00e50:	34e40018 	ori	a0,a3,0x18
c0d00e54:	8c850000 	lw	a1,0(a0)
c0d00e58:	3c06ffef 	lui	a2,0xffef
c0d00e5c:	34c2ffff 	ori	v0,a2,0xffff
c0d00e60:	00a21824 	and	v1,a1,v0
c0d00e64:	00001021 	move	v0,zero
c0d00e68:	ac830000 	sw	v1,0(a0)
c0d00e6c:	03e00008 	jr	ra
c0d00e70:	00000000 	nop

adc_key_read:
c0d00e74:	3c06b000 	lui	a2,0xb000
c0d00e78:	34c50020 	ori	a1,a2,0x20
c0d00e7c:	8ca30000 	lw	v1,0(a1)
c0d00e80:	7c632c80 	ext	v1,v1,0x12,0x6
c0d00e84:	2464ffc3 	addiu	a0,v1,-61
c0d00e88:	2c820003 	sltiu	v0,a0,3
c0d00e8c:	1040000d 	beqz	v0,0xc0d00ec4
c0d00e90:	00003821 	move	a3,zero
c0d00e94:	3c05c0d0 	lui	a1,0xc0d0
c0d00e98:	3c04c0d0 	lui	a0,0xc0d0
c0d00e9c:	340d8000 	li	t5,0x8000
c0d00ea0:	aca01d88 	sw	zero,7560(a1)
c0d00ea4:	10ed001b 	beq	a3,t5,0xc0d00f14
c0d00ea8:	ac801d8c 	sw	zero,7564(a0)
c0d00eac:	ac801d8c 	sw	zero,7564(a0)
c0d00eb0:	8ca31d88 	lw	v1,7560(a1)
c0d00eb4:	34e28000 	ori	v0,a3,0x8000
c0d00eb8:	38640001 	xori	a0,v1,0x1
c0d00ebc:	03e00008 	jr	ra
c0d00ec0:	00e4100b 	movn	v0,a3,a0
c0d00ec4:	3c08c0d0 	lui	t0,0xc0d0
c0d00ec8:	25051828 	addiu	a1,t0,6184
c0d00ecc:	10000003 	b	0xc0d00edc
c0d00ed0:	00002021 	move	a0,zero
c0d00ed4:	10c0000b 	beqz	a2,0xc0d00f04
c0d00ed8:	24a5000c 	addiu	a1,a1,12
c0d00edc:	8caa0000 	lw	t2,0(a1)
c0d00ee0:	24840001 	addiu	a0,a0,1
c0d00ee4:	006a482b 	sltu	t1,v1,t2
c0d00ee8:	1520fffa 	bnez	t1,0xc0d00ed4
c0d00eec:	2c860008 	sltiu	a2,a0,8
c0d00ef0:	8cac0004 	lw	t4,4(a1)
c0d00ef4:	0183582b 	sltu	t3,t4,v1
c0d00ef8:	1560fff6 	bnez	t3,0xc0d00ed4
c0d00efc:	00000000 	nop
c0d00f00:	8ca70008 	lw	a3,8(a1)
c0d00f04:	340d8000 	li	t5,0x8000
c0d00f08:	3c05c0d0 	lui	a1,0xc0d0
c0d00f0c:	14edffe7 	bne	a3,t5,0xc0d00eac
c0d00f10:	3c04c0d0 	lui	a0,0xc0d0
c0d00f14:	8c981d8c 	lw	t8,7564(a0)
c0d00f18:	270f0001 	addiu	t7,t8,1
c0d00f1c:	29ee0004 	slti	t6,t7,4
c0d00f20:	15c0ffe3 	bnez	t6,0xc0d00eb0
c0d00f24:	ac8f1d8c 	sw	t7,7564(a0)
c0d00f28:	24190001 	li	t9,1
c0d00f2c:	acb91d88 	sw	t9,7560(a1)
c0d00f30:	8ca31d88 	lw	v1,7560(a1)
c0d00f34:	34e28000 	ori	v0,a3,0x8000
c0d00f38:	38640001 	xori	a0,v1,0x1
c0d00f3c:	03e00008 	jr	ra
c0d00f40:	00e4100b 	movn	v0,a3,a0
c0d00f44:	03e00008 	jr	ra
c0d00f48:	00001021 	move	v0,zero
c0d00f4c:	03e00008 	jr	ra
c0d00f50:	00001021 	move	v0,zero
c0d00f54:	03e00008 	jr	ra
c0d00f58:	00001021 	move	v0,zero

matrix_bits_to_keys:
c0d00f5c:	00004821 	move	t1,zero
c0d00f60:	00003821 	move	a3,zero
c0d00f64:	240a0008 	li	t2,8
c0d00f68:	240c0002 	li	t4,2
c0d00f6c:	2406001f 	li	a2,31
c0d00f70:	240e0004 	li	t6,4
c0d00f74:	240b0020 	li	t3,32
c0d00f78:	240d0010 	li	t5,16
c0d00f7c:	30820001 	andi	v0,a0,0x1
c0d00f80:	50400012 	beqzl	v0,0xc0d00fcc
c0d00f84:	24c6ffff 	addiu	a2,a2,-1
c0d00f88:	24080001 	li	t0,1
c0d00f8c:	00e81804 	sllv	v1,t0,a3
c0d00f90:	106a000c 	beq	v1,t2,0xc0d00fc4
c0d00f94:	24050040 	li	a1,64
c0d00f98:	2c650009 	sltiu	a1,v1,9
c0d00f9c:	10a00010 	beqz	a1,0xc0d00fe0
c0d00fa0:	00000000 	nop
c0d00fa4:	106c0007 	beq	v1,t4,0xc0d00fc4
c0d00fa8:	24052000 	li	a1,8192
c0d00fac:	2c6f0003 	sltiu	t7,v1,3
c0d00fb0:	11e00014 	beqz	t7,0xc0d01004
c0d00fb4:	00000000 	nop
c0d00fb8:	10680002 	beq	v1,t0,0xc0d00fc4
c0d00fbc:	24051000 	li	a1,4096
c0d00fc0:	00002821 	move	a1,zero
c0d00fc4:	01254825 	or	t1,t1,a1
c0d00fc8:	24c6ffff 	addiu	a2,a2,-1
c0d00fcc:	00042042 	srl	a0,a0,0x1
c0d00fd0:	04c1ffea 	bgez	a2,0xc0d00f7c
c0d00fd4:	24e70001 	addiu	a3,a3,1
c0d00fd8:	03e00008 	jr	ra
c0d00fdc:	01201021 	move	v0,t1
c0d00fe0:	106bfff8 	beq	v1,t3,0xc0d00fc4
c0d00fe4:	24050800 	li	a1,2048
c0d00fe8:	2c680021 	sltiu	t0,v1,33
c0d00fec:	11000009 	beqz	t0,0xc0d01014
c0d00ff0:	24180040 	li	t8,64
c0d00ff4:	106dfff3 	beq	v1,t5,0xc0d00fc4
c0d00ff8:	24050400 	li	a1,1024
c0d00ffc:	1000fff1 	b	0xc0d00fc4
c0d01000:	00002821 	move	a1,zero
c0d01004:	106effef 	beq	v1,t6,0xc0d00fc4
c0d01008:	24050010 	li	a1,16
c0d0100c:	1000ffed 	b	0xc0d00fc4
c0d01010:	00002821 	move	a1,zero
c0d01014:	1078ffeb 	beq	v1,t8,0xc0d00fc4
c0d01018:	24050020 	li	a1,32
c0d0101c:	24190080 	li	t9,128
c0d01020:	1079ffe8 	beq	v1,t9,0xc0d00fc4
c0d01024:	24050080 	li	a1,128
c0d01028:	1000ffe6 	b	0xc0d00fc4
c0d0102c:	00002821 	move	a1,zero

key_matrix_init:
c0d01030:	27bdffe8 	addiu	sp,sp,-24
c0d01034:	afbf0010 	sw	ra,16(sp)
c0d01038:	0c3405ad 	jal	0xc0d016b4
c0d0103c:	24040019 	li	a0,25
c0d01040:	0c3405ad 	jal	0xc0d016b4
c0d01044:	2404001a 	li	a0,26
c0d01048:	3c0ab01c 	lui	t2,0xb01c
c0d0104c:	3545001c 	ori	a1,t2,0x1c
c0d01050:	8ca70000 	lw	a3,0(a1)
c0d01054:	3c09e0ff 	lui	t1,0xe0ff
c0d01058:	3528ffff 	ori	t0,t1,0xffff
c0d0105c:	3c040001 	lui	a0,0x1
c0d01060:	3482ff01 	ori	v0,a0,0xff01
c0d01064:	00e83024 	and	a2,a3,t0
c0d01068:	3c03b01a 	lui	v1,0xb01a
c0d0106c:	8fbf0010 	lw	ra,16(sp)
c0d01070:	aca60000 	sw	a2,0(a1)
c0d01074:	27bd0018 	addiu	sp,sp,24
c0d01078:	ac620000 	sw	v0,0(v1)
c0d0107c:	03e00008 	jr	ra
c0d01080:	00001021 	move	v0,zero

key_matrix_exit:
c0d01084:	27bdffe8 	addiu	sp,sp,-24
c0d01088:	afbf0010 	sw	ra,16(sp)
c0d0108c:	0c3405b4 	jal	0xc0d016d0
c0d01090:	24040019 	li	a0,25
c0d01094:	8fbf0010 	lw	ra,16(sp)
c0d01098:	3c03b01a 	lui	v1,0xb01a
c0d0109c:	00001021 	move	v0,zero
c0d010a0:	27bd0018 	addiu	sp,sp,24
c0d010a4:	ac600000 	sw	zero,0(v1)
c0d010a8:	03e00008 	jr	ra
c0d010ac:	00000000 	nop
c0d010b0:	27bdffe8 	addiu	sp,sp,-24
c0d010b4:	3c04b01a 	lui	a0,0xb01a
c0d010b8:	afbf0010 	sw	ra,16(sp)
c0d010bc:	8c860000 	lw	a2,0(a0)
c0d010c0:	3c030001 	lui	v1,0x1
c0d010c4:	00c31024 	and	v0,a2,v1
c0d010c8:	00c32825 	or	a1,a2,v1
c0d010cc:	34870004 	ori	a3,a0,0x4
c0d010d0:	1440000e 	bnez	v0,0xc0d0110c
c0d010d4:	3c06c0d0 	lui	a2,0xc0d0
c0d010d8:	8cca1d98 	lw	t2,7576(a2)
c0d010dc:	11400007 	beqz	t2,0xc0d010fc
c0d010e0:	3c04c0d0 	lui	a0,0xc0d0
c0d010e4:	8c8d1d94 	lw	t5,7572(a0)
c0d010e8:	25ac0001 	addiu	t4,t5,1
c0d010ec:	2d8b0003 	sltiu	t3,t4,3
c0d010f0:	15600002 	bnez	t3,0xc0d010fc
c0d010f4:	ac8c1d94 	sw	t4,7572(a0)
c0d010f8:	acc01d98 	sw	zero,7576(a2)
c0d010fc:	8cc21d98 	lw	v0,7576(a2)
c0d01100:	8fbf0010 	lw	ra,16(sp)
c0d01104:	03e00008 	jr	ra
c0d01108:	27bd0018 	addiu	sp,sp,24
c0d0110c:	ac850000 	sw	a1,0(a0)
c0d01110:	8ce90000 	lw	t1,0(a3)
c0d01114:	3c05c0d0 	lui	a1,0xc0d0
c0d01118:	00094027 	nor	t0,zero,t1
c0d0111c:	310700ff 	andi	a3,t0,0xff
c0d01120:	00e02021 	move	a0,a3
c0d01124:	0c3403d7 	jal	0xc0d00f5c <matrix_bits_to_keys>
c0d01128:	aca71d90 	sw	a3,7568(a1)
c0d0112c:	3c06c0d0 	lui	a2,0xc0d0
c0d01130:	3c04c0d0 	lui	a0,0xc0d0
c0d01134:	acc21d98 	sw	v0,7576(a2)
c0d01138:	1000ffe7 	b	0xc0d010d8
c0d0113c:	ac801d94 	sw	zero,7572(a0)

key_matrix_read:
c0d01140:	27bdffe0 	addiu	sp,sp,-32
c0d01144:	afb20018 	sw	s2,24(sp)
c0d01148:	afb10014 	sw	s1,20(sp)
c0d0114c:	afb00010 	sw	s0,16(sp)
c0d01150:	afbf001c 	sw	ra,28(sp)
c0d01154:	00008021 	move	s0,zero
c0d01158:	3c11b01a 	lui	s1,0xb01a
c0d0115c:	3c120001 	lui	s2,0x1
c0d01160:	0c34056e 	jal	0xc0d015b8 <brec_delay_ms>
c0d01164:	24040028 	li	a0,40
c0d01168:	8e230000 	lw	v1,0(s1)
c0d0116c:	00721024 	and	v0,v1,s2
c0d01170:	5440000b 	bnezl	v0,0xc0d011a0
c0d01174:	2a040002 	slti	a0,s0,2
c0d01178:	26100001 	addiu	s0,s0,1
c0d0117c:	2a030002 	slti	v1,s0,2
c0d01180:	1460fff7 	bnez	v1,0xc0d01160
c0d01184:	8fbf001c 	lw	ra,28(sp)
c0d01188:	8fb20018 	lw	s2,24(sp)
c0d0118c:	8fb10014 	lw	s1,20(sp)
c0d01190:	8fb00010 	lw	s0,16(sp)
c0d01194:	00001021 	move	v0,zero
c0d01198:	03e00008 	jr	ra
c0d0119c:	27bd0020 	addiu	sp,sp,32
c0d011a0:	1080fff9 	beqz	a0,0xc0d01188
c0d011a4:	8fbf001c 	lw	ra,28(sp)
c0d011a8:	00725025 	or	t2,v1,s2
c0d011ac:	ae2a0000 	sw	t2,0(s1)
c0d011b0:	36290004 	ori	t1,s1,0x4
c0d011b4:	8d280000 	lw	t0,0(t1)
c0d011b8:	3c05c0d0 	lui	a1,0xc0d0
c0d011bc:	00083827 	nor	a3,zero,t0
c0d011c0:	30e600ff 	andi	a2,a3,0xff
c0d011c4:	8fbf001c 	lw	ra,28(sp)
c0d011c8:	8fb20018 	lw	s2,24(sp)
c0d011cc:	8fb10014 	lw	s1,20(sp)
c0d011d0:	8fb00010 	lw	s0,16(sp)
c0d011d4:	00c02021 	move	a0,a2
c0d011d8:	27bd0020 	addiu	sp,sp,32
c0d011dc:	083403d7 	j	0xc0d00f5c <matrix_bits_to_keys>
c0d011e0:	aca61d90 	sw	a2,7568(a1)
c0d011e4:	03e00008 	jr	ra
c0d011e8:	00001021 	move	v0,zero
c0d011ec:	03e00008 	jr	ra
c0d011f0:	00001021 	move	v0,zero
c0d011f4:	03e00008 	jr	ra
c0d011f8:	00001021 	move	v0,zero

goto_encrypt_check:
c0d011fc:	27bdffd0 	addiu	sp,sp,-48
c0d01200:	3c0fc0d0 	lui	t7,0xc0d0
c0d01204:	3c0ec0d0 	lui	t6,0xc0d0
c0d01208:	afb20020 	sw	s2,32(sp)
c0d0120c:	afb1001c 	sw	s1,28(sp)
c0d01210:	25d218a0 	addiu	s2,t6,6304
c0d01214:	25f11d00 	addiu	s1,t7,7424
c0d01218:	3c0dc0d0 	lui	t5,0xc0d0
c0d0121c:	25a41d10 	addiu	a0,t5,7440
c0d01220:	02202821 	move	a1,s1
c0d01224:	2406002c 	li	a2,44
c0d01228:	02403821 	move	a3,s2
c0d0122c:	240c0001 	li	t4,1
c0d01230:	afb30024 	sw	s3,36(sp)
c0d01234:	afb00018 	sw	s0,24(sp)
c0d01238:	afbf0028 	sw	ra,40(sp)
c0d0123c:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d01240:	afac0010 	sw	t4,16(sp)
c0d01244:	3c07b01c 	lui	a3,0xb01c
c0d01248:	8ceb0000 	lw	t3,0(a3)
c0d0124c:	2405dfff 	li	a1,-8193
c0d01250:	01655024 	and	t2,t3,a1
c0d01254:	acea0000 	sw	t2,0(a3)
c0d01258:	8ce90000 	lw	t1,0(a3)
c0d0125c:	34e60004 	ori	a2,a3,0x4
c0d01260:	01254024 	and	t0,t1,a1
c0d01264:	ace80000 	sw	t0,0(a3)
c0d01268:	8cc40000 	lw	a0,0(a2)
c0d0126c:	3c13c0d0 	lui	s3,0xc0d0
c0d01270:	8e631d9c 	lw	v1,7580(s3)
c0d01274:	34822000 	ori	v0,a0,0x2000
c0d01278:	acc20000 	sw	v0,0(a2)
c0d0127c:	00008021 	move	s0,zero
c0d01280:	10600008 	beqz	v1,0xc0d012a4
c0d01284:	00001021 	move	v0,zero
c0d01288:	8fbf0028 	lw	ra,40(sp)
c0d0128c:	8fb30024 	lw	s3,36(sp)
c0d01290:	8fb20020 	lw	s2,32(sp)
c0d01294:	8fb1001c 	lw	s1,28(sp)
c0d01298:	8fb00018 	lw	s0,24(sp)
c0d0129c:	03e00008 	jr	ra
c0d012a0:	27bd0030 	addiu	sp,sp,48
c0d012a4:	00002021 	move	a0,zero
c0d012a8:	0c34023d 	jal	0xc0d008f4 <i2c_init>
c0d012ac:	24050014 	li	a1,20
c0d012b0:	240400a6 	li	a0,166
c0d012b4:	24050003 	li	a1,3
c0d012b8:	0c34019a 	jal	0xc0d00668 <i2c_write_one_reg1>
c0d012bc:	27a60010 	addiu	a2,sp,16
c0d012c0:	0c3402aa 	jal	0xc0d00aa8 <i2c_release>
c0d012c4:	00000000 	nop
c0d012c8:	3c03b01c 	lui	v1,0xb01c
c0d012cc:	347f0008 	ori	ra,v1,0x8
c0d012d0:	8ff90000 	lw	t9,0(ra)
c0d012d4:	3c06c0d0 	lui	a2,0xc0d0
c0d012d8:	7f230340 	ext	v1,t9,0xd,0x1
c0d012dc:	24180001 	li	t8,1
c0d012e0:	24c41d38 	addiu	a0,a2,7480
c0d012e4:	02202821 	move	a1,s1
c0d012e8:	2406003f 	li	a2,63
c0d012ec:	10780012 	beq	v1,t8,0xc0d01338
c0d012f0:	02403821 	move	a3,s2
c0d012f4:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d012f8:	00000000 	nop
c0d012fc:	0c34056e 	jal	0xc0d015b8 <brec_delay_ms>
c0d01300:	2404000a 	li	a0,10
c0d01304:	26040001 	addiu	a0,s0,1
c0d01308:	309000ff 	andi	s0,a0,0xff
c0d0130c:	2e020006 	sltiu	v0,s0,6
c0d01310:	5440ffe5 	bnezl	v0,0xc0d012a8
c0d01314:	00002021 	move	a0,zero
c0d01318:	8fbf0028 	lw	ra,40(sp)
c0d0131c:	8fb30024 	lw	s3,36(sp)
c0d01320:	8fb20020 	lw	s2,32(sp)
c0d01324:	8fb1001c 	lw	s1,28(sp)
c0d01328:	8fb00018 	lw	s0,24(sp)
c0d0132c:	2402ffff 	li	v0,-1
c0d01330:	03e00008 	jr	ra
c0d01334:	27bd0030 	addiu	sp,sp,48
c0d01338:	3c10c0d0 	lui	s0,0xc0d0
c0d0133c:	26041d5c 	addiu	a0,s0,7516
c0d01340:	2406003a 	li	a2,58
c0d01344:	0c340567 	jal	0xc0d0159c <brec_printf>
c0d01348:	ae631d9c 	sw	v1,7580(s3)
c0d0134c:	1000ffce 	b	0xc0d01288
c0d01350:	00001021 	move	v0,zero

boot_key_scan:
c0d01354:	27bdffd0 	addiu	sp,sp,-48
c0d01358:	afbf0028 	sw	ra,40(sp)
c0d0135c:	afb30024 	sw	s3,36(sp)
c0d01360:	afb20020 	sw	s2,32(sp)
c0d01364:	afb1001c 	sw	s1,28(sp)
c0d01368:	afb00018 	sw	s0,24(sp)
c0d0136c:	afa00010 	sw	zero,16(sp)
c0d01370:	0c34034e 	jal	0xc0d00d38 <onoff_key_init>
c0d01374:	afa00014 	sw	zero,20(sp)
c0d01378:	0c34040c 	jal	0xc0d01030 <key_matrix_init>
c0d0137c:	00009821 	move	s3,zero
c0d01380:	0c34038b 	jal	0xc0d00e2c <remote_adc_enable>
c0d01384:	00000000 	nop
c0d01388:	0c34056e 	jal	0xc0d015b8 <brec_delay_ms>
c0d0138c:	24040001 	li	a0,1
c0d01390:	0c340479 	jal	0xc0d011e4
c0d01394:	00000000 	nop
c0d01398:	0c3403d1 	jal	0xc0d00f44
c0d0139c:	00000000 	nop
c0d013a0:	0c34035d 	jal	0xc0d00d74 <onoff_key_read>
c0d013a4:	00000000 	nop
c0d013a8:	0c34039d 	jal	0xc0d00e74 <adc_key_read>
c0d013ac:	00409021 	move	s2,v0
c0d013b0:	0c34047d 	jal	0xc0d011f4
c0d013b4:	00408821 	move	s1,v0
c0d013b8:	10400023 	beqz	v0,0xc0d01448
c0d013bc:	00408021 	move	s0,v0
c0d013c0:	0c340450 	jal	0xc0d01140 <key_matrix_read>
c0d013c4:	00000000 	nop
c0d013c8:	02512825 	or	a1,s2,s1
c0d013cc:	00b02025 	or	a0,a1,s0
c0d013d0:	00931825 	or	v1,a0,s3
c0d013d4:	00621825 	or	v1,v1,v0
c0d013d8:	afa30010 	sw	v1,16(sp)
c0d013dc:	30624000 	andi	v0,v1,0x4000
c0d013e0:	30650001 	andi	a1,v1,0x1
c0d013e4:	14400010 	bnez	v0,0xc0d01428
c0d013e8:	2404fffe 	li	a0,-2
c0d013ec:	30620002 	andi	v0,v1,0x2
c0d013f0:	14a0000d 	bnez	a1,0xc0d01428
c0d013f4:	2404ffff 	li	a0,-1
c0d013f8:	30658000 	andi	a1,v1,0x8000
c0d013fc:	1440000a 	bnez	v0,0xc0d01428
c0d01400:	24040002 	li	a0,2
c0d01404:	3c060800 	lui	a2,0x800
c0d01408:	00661024 	and	v0,v1,a2
c0d0140c:	14a00006 	bnez	a1,0xc0d01428
c0d01410:	24040003 	li	a0,3
c0d01414:	14400004 	bnez	v0,0xc0d01428
c0d01418:	24040064 	li	a0,100
c0d0141c:	0c34047f 	jal	0xc0d011fc <goto_encrypt_check>
c0d01420:	00000000 	nop
c0d01424:	00402021 	move	a0,v0
c0d01428:	8fbf0028 	lw	ra,40(sp)
c0d0142c:	8fb30024 	lw	s3,36(sp)
c0d01430:	8fb20020 	lw	s2,32(sp)
c0d01434:	8fb1001c 	lw	s1,28(sp)
c0d01438:	8fb00018 	lw	s0,24(sp)
c0d0143c:	00801021 	move	v0,a0
c0d01440:	03e00008 	jr	ra
c0d01444:	27bd0030 	addiu	sp,sp,48
c0d01448:	0c3403d5 	jal	0xc0d00f54
c0d0144c:	00000000 	nop
c0d01450:	1000ffdb 	b	0xc0d013c0
c0d01454:	00409821 	move	s3,v0

key_entry:
c0d01458:	3c06c0d0 	lui	a2,0xc0d0
c0d0145c:	27bdffe8 	addiu	sp,sp,-24
c0d01460:	24c61354 	addiu	a2,a2,4948
c0d01464:	2404000d 	li	a0,13
c0d01468:	afbf0010 	sw	ra,16(sp)
c0d0146c:	0c340521 	jal	0xc0d01484
c0d01470:	00002821 	move	a1,zero
c0d01474:	8fbf0010 	lw	ra,16(sp)
c0d01478:	00001021 	move	v0,zero
c0d0147c:	03e00008 	jr	ra
c0d01480:	27bd0018 	addiu	sp,sp,24
c0d01484:	24030000 	li	v1,0
c0d01488:	00031900 	sll	v1,v1,0x4
c0d0148c:	20630000 	addi	v1,v1,0
c0d01490:	3c02c308 	lui	v0,0xc308
c0d01494:	34420e00 	ori	v0,v0,0xe00
c0d01498:	00400008 	jr	v0
c0d0149c:	00000000 	nop
c0d014a0:	24030000 	li	v1,0
c0d014a4:	00031900 	sll	v1,v1,0x4
c0d014a8:	20630001 	addi	v1,v1,1
c0d014ac:	3c02c308 	lui	v0,0xc308
c0d014b0:	34420e00 	ori	v0,v0,0xe00
c0d014b4:	00400008 	jr	v0
c0d014b8:	00000000 	nop
c0d014bc:	24030000 	li	v1,0
c0d014c0:	00031900 	sll	v1,v1,0x4
c0d014c4:	20630002 	addi	v1,v1,2
c0d014c8:	3c02c308 	lui	v0,0xc308
c0d014cc:	34420e00 	ori	v0,v0,0xe00
c0d014d0:	00400008 	jr	v0
c0d014d4:	00000000 	nop
c0d014d8:	24030000 	li	v1,0
c0d014dc:	00031900 	sll	v1,v1,0x4
c0d014e0:	20630003 	addi	v1,v1,3
c0d014e4:	3c02c308 	lui	v0,0xc308
c0d014e8:	34420e00 	ori	v0,v0,0xe00
c0d014ec:	00400008 	jr	v0
c0d014f0:	00000000 	nop
c0d014f4:	24030000 	li	v1,0
c0d014f8:	00031900 	sll	v1,v1,0x4
c0d014fc:	20630004 	addi	v1,v1,4
c0d01500:	3c02c308 	lui	v0,0xc308
c0d01504:	34420e00 	ori	v0,v0,0xe00
c0d01508:	00400008 	jr	v0
c0d0150c:	00000000 	nop
c0d01510:	24030000 	li	v1,0
c0d01514:	00031900 	sll	v1,v1,0x4
c0d01518:	20630005 	addi	v1,v1,5
c0d0151c:	3c02c308 	lui	v0,0xc308
c0d01520:	34420e00 	ori	v0,v0,0xe00
c0d01524:	00400008 	jr	v0
c0d01528:	00000000 	nop
c0d0152c:	24030000 	li	v1,0
c0d01530:	00031900 	sll	v1,v1,0x4
c0d01534:	20630006 	addi	v1,v1,6
c0d01538:	3c02c308 	lui	v0,0xc308
c0d0153c:	34420e00 	ori	v0,v0,0xe00
c0d01540:	00400008 	jr	v0
c0d01544:	00000000 	nop
c0d01548:	24030000 	li	v1,0
c0d0154c:	00031900 	sll	v1,v1,0x4
c0d01550:	20630007 	addi	v1,v1,7
c0d01554:	3c02c308 	lui	v0,0xc308
c0d01558:	34420e00 	ori	v0,v0,0xe00
c0d0155c:	00400008 	jr	v0
c0d01560:	00000000 	nop
c0d01564:	24030000 	li	v1,0
c0d01568:	00031900 	sll	v1,v1,0x4
c0d0156c:	20630008 	addi	v1,v1,8
c0d01570:	3c02c308 	lui	v0,0xc308
c0d01574:	34420e00 	ori	v0,v0,0xe00
c0d01578:	00400008 	jr	v0
c0d0157c:	00000000 	nop
c0d01580:	24030000 	li	v1,0
c0d01584:	00031900 	sll	v1,v1,0x4
c0d01588:	20630009 	addi	v1,v1,9
c0d0158c:	3c02c308 	lui	v0,0xc308
c0d01590:	34420e00 	ori	v0,v0,0xe00
c0d01594:	00400008 	jr	v0
c0d01598:	00000000 	nop

brec_printf:
c0d0159c:	24030000 	li	v1,0
c0d015a0:	00031900 	sll	v1,v1,0x4
c0d015a4:	2063000a 	addi	v1,v1,10
c0d015a8:	3c02c308 	lui	v0,0xc308
c0d015ac:	34420e00 	ori	v0,v0,0xe00
c0d015b0:	00400008 	jr	v0
c0d015b4:	00000000 	nop

brec_delay_ms:
c0d015b8:	24030000 	li	v1,0
c0d015bc:	00031900 	sll	v1,v1,0x4
c0d015c0:	2063000b 	addi	v1,v1,11
c0d015c4:	3c02c308 	lui	v0,0xc308
c0d015c8:	34420e00 	ori	v0,v0,0xe00
c0d015cc:	00400008 	jr	v0
c0d015d0:	00000000 	nop
c0d015d4:	24030000 	li	v1,0
c0d015d8:	00031900 	sll	v1,v1,0x4
c0d015dc:	2063000c 	addi	v1,v1,12
c0d015e0:	3c02c308 	lui	v0,0xc308
c0d015e4:	34420e00 	ori	v0,v0,0xe00
c0d015e8:	00400008 	jr	v0
c0d015ec:	00000000 	nop
c0d015f0:	24030000 	li	v1,0
c0d015f4:	00031900 	sll	v1,v1,0x4
c0d015f8:	2063000d 	addi	v1,v1,13
c0d015fc:	3c02c308 	lui	v0,0xc308
c0d01600:	34420e00 	ori	v0,v0,0xe00
c0d01604:	00400008 	jr	v0
c0d01608:	00000000 	nop
c0d0160c:	24030000 	li	v1,0
c0d01610:	00031900 	sll	v1,v1,0x4
c0d01614:	2063000e 	addi	v1,v1,14
c0d01618:	3c02c308 	lui	v0,0xc308
c0d0161c:	34420e00 	ori	v0,v0,0xe00
c0d01620:	00400008 	jr	v0
c0d01624:	00000000 	nop
c0d01628:	24030000 	li	v1,0
c0d0162c:	00031900 	sll	v1,v1,0x4
c0d01630:	2063000f 	addi	v1,v1,15
c0d01634:	3c02c308 	lui	v0,0xc308
c0d01638:	34420e00 	ori	v0,v0,0xe00
c0d0163c:	00400008 	jr	v0
c0d01640:	00000000 	nop
c0d01644:	24030016 	li	v1,22
c0d01648:	00031900 	sll	v1,v1,0x4
c0d0164c:	20630000 	addi	v1,v1,0
c0d01650:	3c02c308 	lui	v0,0xc308
c0d01654:	34420e00 	ori	v0,v0,0xe00
c0d01658:	00400008 	jr	v0
c0d0165c:	00000000 	nop
c0d01660:	24030016 	li	v1,22
c0d01664:	00031900 	sll	v1,v1,0x4
c0d01668:	20630001 	addi	v1,v1,1
c0d0166c:	3c02c308 	lui	v0,0xc308
c0d01670:	34420e00 	ori	v0,v0,0xe00
c0d01674:	00400008 	jr	v0
c0d01678:	00000000 	nop
c0d0167c:	24030016 	li	v1,22
c0d01680:	00031900 	sll	v1,v1,0x4
c0d01684:	20630002 	addi	v1,v1,2
c0d01688:	3c02c308 	lui	v0,0xc308
c0d0168c:	34420e00 	ori	v0,v0,0xe00
c0d01690:	00400008 	jr	v0
c0d01694:	00000000 	nop
c0d01698:	24030016 	li	v1,22
c0d0169c:	00031900 	sll	v1,v1,0x4
c0d016a0:	20630003 	addi	v1,v1,3
c0d016a4:	3c02c308 	lui	v0,0xc308
c0d016a8:	34420e00 	ori	v0,v0,0xe00
c0d016ac:	00400008 	jr	v0
c0d016b0:	00000000 	nop
c0d016b4:	24030016 	li	v1,22
c0d016b8:	00031900 	sll	v1,v1,0x4
c0d016bc:	20630004 	addi	v1,v1,4
c0d016c0:	3c02c308 	lui	v0,0xc308
c0d016c4:	34420e00 	ori	v0,v0,0xe00
c0d016c8:	00400008 	jr	v0
c0d016cc:	00000000 	nop
c0d016d0:	24030016 	li	v1,22
c0d016d4:	00031900 	sll	v1,v1,0x4
c0d016d8:	20630005 	addi	v1,v1,5
c0d016dc:	3c02c308 	lui	v0,0xc308
c0d016e0:	34420e00 	ori	v0,v0,0xe00
c0d016e4:	00400008 	jr	v0
c0d016e8:	00000000 	nop
c0d016ec:	24030016 	li	v1,22
c0d016f0:	00031900 	sll	v1,v1,0x4
c0d016f4:	20630006 	addi	v1,v1,6
c0d016f8:	3c02c308 	lui	v0,0xc308
c0d016fc:	34420e00 	ori	v0,v0,0xe00
c0d01700:	00400008 	jr	v0
c0d01704:	00000000 	nop
c0d01708:	24030016 	li	v1,22
c0d0170c:	00031900 	sll	v1,v1,0x4
c0d01710:	20630007 	addi	v1,v1,7
c0d01714:	3c02c308 	lui	v0,0xc308
c0d01718:	34420e00 	ori	v0,v0,0xe00
c0d0171c:	00400008 	jr	v0
c0d01720:	00000000 	nop
c0d01724:	24030016 	li	v1,22
c0d01728:	00031900 	sll	v1,v1,0x4
c0d0172c:	20630008 	addi	v1,v1,8
c0d01730:	3c02c308 	lui	v0,0xc308
c0d01734:	34420e00 	ori	v0,v0,0xe00
c0d01738:	00400008 	jr	v0
c0d0173c:	00000000 	nop
c0d01740:	24030016 	li	v1,22
c0d01744:	00031900 	sll	v1,v1,0x4
c0d01748:	20630009 	addi	v1,v1,9
c0d0174c:	3c02c308 	lui	v0,0xc308
c0d01750:	34420e00 	ori	v0,v0,0xe00
c0d01754:	00400008 	jr	v0
c0d01758:	00000000 	nop
c0d0175c:	24030016 	li	v1,22
c0d01760:	00031900 	sll	v1,v1,0x4
c0d01764:	2063000a 	addi	v1,v1,10
c0d01768:	3c02c308 	lui	v0,0xc308
c0d0176c:	34420e00 	ori	v0,v0,0xe00
c0d01770:	00400008 	jr	v0
c0d01774:	00000000 	nop
c0d01778:	6961775f 	.word	0x6961775f
c0d0177c:	63745f74 	.word	0x63745f74
c0d01780:	00000062 	.word	0x62
c0d01784:	5f633269 	.word	0x5f633269
c0d01788:	706f7473 	.word	0x706f7473
c0d0178c:	00000000 	nop
c0d01790:	5f633269 	.word	0x5f633269
c0d01794:	64616572 	.word	0x64616572
c0d01798:	7479625f 	jalx	0xc1e5897d
c0d0179c:	00000065 	.word	0x65
c0d017a0:	5f633269 	.word	0x5f633269
c0d017a4:	73747570 	.word	0x73747570
c0d017a8:	00000000 	nop
c0d017ac:	5f633269 	.word	0x5f633269
c0d017b0:	73746567 	.word	0x73746567
c0d017b4:	00000000 	nop
c0d017b8:	5f633269 	.word	0x5f633269
c0d017bc:	74697277 	jalx	0xc1a5c9dd
c0d017c0:	6e6f5f65 	.word	0x6e6f5f65
c0d017c4:	65725f65 	.word	0x65725f65
c0d017c8:	00000067 	.word	0x67
c0d017cc:	5f633269 	.word	0x5f633269
c0d017d0:	74697277 	jalx	0xc1a5c9dd
c0d017d4:	6e6f5f65 	.word	0x6e6f5f65
c0d017d8:	65725f65 	.word	0x65725f65
c0d017dc:	00003167 	.word	0x3167
c0d017e0:	5f633269 	.word	0x5f633269
c0d017e4:	64616572 	.word	0x64616572
c0d017e8:	656e6f5f 	.word	0x656e6f5f
c0d017ec:	6765725f 	.word	0x6765725f
c0d017f0:	00000000 	nop
c0d017f4:	5f633269 	.word	0x5f633269
c0d017f8:	74696e69 	jalx	0xc1a5b9a5
c0d017fc:	00000000 	nop
c0d01800:	5f633269 	.word	0x5f633269
c0d01804:	64616572 	.word	0x64616572
c0d01808:	656e6f5f 	.word	0x656e6f5f
c0d0180c:	6765725f 	.word	0x6765725f
c0d01810:	00000031 	tgeu	zero,zero
c0d01814:	5f633269 	.word	0x5f633269
c0d01818:	64616572 	.word	0x64616572
c0d0181c:	656e6f5f 	.word	0x656e6f5f
c0d01820:	6765725f 	.word	0x6765725f
c0d01824:	00000031 	tgeu	zero,zero

adc_key_map:
c0d01828:	00000000 	nop
c0d0182c:	00000002 	srl	zero,zero,0x0
c0d01830:	00000200 	sll	zero,zero,0x8
c0d01834:	00000003 	sra	zero,zero,0x0
c0d01838:	00000009 	jalr	zero,zero
c0d0183c:	00000008 	jr	zero
c0d01840:	0000000a 	movz	zero,zero,zero
c0d01844:	00000010 	mfhi	zero
c0d01848:	00000004 	sllv	zero,zero,zero
c0d0184c:	00000011 	mthi	zero
c0d01850:	00000015 	.word	0x15
c0d01854:	00200000 	.word	0x200000
c0d01858:	00000016 	.word	0x16
c0d0185c:	0000001c 	.word	0x1c
c0d01860:	00000100 	sll	zero,zero,0x4
c0d01864:	0000001d 	.word	0x1d
c0d01868:	00000023 	negu	zero,zero
c0d0186c:	00000002 	srl	zero,zero,0x0
c0d01870:	00000024 	and	zero,zero,zero
c0d01874:	0000002b 	sltu	zero,zero,zero
c0d01878:	00000001 	movf	zero,zero,$fcc0
c0d0187c:	0000002c 	.word	0x2c
c0d01880:	00000032 	tlt	zero,zero
c0d01884:	00000000 	nop
c0d01888:	00000033 	tltu	zero,zero
c0d0188c:	00000037 	.word	0x37
c0d01890:	00000000 	nop
c0d01894:	00000038 	.word	0x38
c0d01898:	0000003c 	.word	0x3c
c0d0189c:	00000000 	nop
c0d018a0:	6f746f67 	.word	0x6f746f67
c0d018a4:	636e655f 	.word	0x636e655f
c0d018a8:	74707972 	jalx	0xc1c1e5c9
c0d018ac:	6568635f 	.word	0x6568635f
c0d018b0:	00006b63 	.word	0x6b63
c0d018b4:	4f525245 	.word	0x4f525245
c0d018b8:	72652852 	udi2	s3,a1,a1,0x1
c0d018bc:	3d6f6e72 	.word	0x3d6f6e72
c0d018c0:	73252d29 	.word	0x73252d29
c0d018c4:	2c64252c 	sltiu	a0,v1,9516
c0d018c8:	2d2d7325 	sltiu	t5,t1,29477
c0d018cc:	0a0a202d 	j	0xc82880b4
c0d018d0:	656d6974 	.word	0x656d6974
c0d018d4:	74756f20 	jalx	0xc1d5bc81
c0d018d8:	2e2e2e2e 	sltiu	t6,s1,11822
c0d018dc:	2e2e2e2e 	sltiu	t6,s1,11822
c0d018e0:	2e2e2e2e 	sltiu	t6,s1,11822
c0d018e4:	00000a2e 	.word	0xa2e
c0d018e8:	5f633269 	.word	0x5f633269
c0d018ec:	6d6d6f63 	.word	0x6d6d6f63
c0d018f0:	0000632e 	.word	0x632e
c0d018f4:	4f525245 	.word	0x4f525245
c0d018f8:	72652852 	udi2	s3,a1,a1,0x1
c0d018fc:	3d6f6e72 	.word	0x3d6f6e72
c0d01900:	73252d29 	.word	0x73252d29
c0d01904:	2c64252c 	sltiu	a0,v1,9516
c0d01908:	2d2d7325 	sltiu	t5,t1,29477
c0d0190c:	0a0a202d 	j	0xc82880b4
c0d01910:	656d6974 	.word	0x656d6974
c0d01914:	74756f20 	jalx	0xc1d5bc81
c0d01918:	2e2e2e2e 	sltiu	t6,s1,11822
c0d0191c:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01920:	0a2e2e2e 	j	0xc8b8b8b8
c0d01924:	00000000 	nop
c0d01928:	4f525245 	.word	0x4f525245
c0d0192c:	72652852 	udi2	s3,a1,a1,0x1
c0d01930:	3d6f6e72 	.word	0x3d6f6e72
c0d01934:	73252d29 	.word	0x73252d29
c0d01938:	2c64252c 	sltiu	a0,v1,9516
c0d0193c:	2d2d7325 	sltiu	t5,t1,29477
c0d01940:	0a0a202d 	j	0xc82880b4
c0d01944:	64616572 	.word	0x64616572
c0d01948:	72726520 	.word	0x72726520
c0d0194c:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01950:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01954:	0a2e2e2e 	j	0xc8b8b8b8
c0d01958:	0000000a 	movz	zero,zero,zero
c0d0195c:	4f525245 	.word	0x4f525245
c0d01960:	72652852 	udi2	s3,a1,a1,0x1
c0d01964:	3d6f6e72 	.word	0x3d6f6e72
c0d01968:	73252d29 	.word	0x73252d29
c0d0196c:	2c64252c 	sltiu	a0,v1,9516
c0d01970:	2d2d7325 	sltiu	t5,t1,29477
c0d01974:	0a0a202d 	j	0xc82880b4
c0d01978:	72617473 	.word	0x72617473
c0d0197c:	72652074 	.word	0x72652074
c0d01980:	2e2e0a72 	sltiu	t6,s1,2674
c0d01984:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01988:	2e2e2e2e 	sltiu	t6,s1,11822
c0d0198c:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01990:	0000000a 	movz	zero,zero,zero
c0d01994:	4f525245 	.word	0x4f525245
c0d01998:	72652852 	udi2	s3,a1,a1,0x1
c0d0199c:	3d6f6e72 	.word	0x3d6f6e72
c0d019a0:	73252d29 	.word	0x73252d29
c0d019a4:	2c64252c 	sltiu	a0,v1,9516
c0d019a8:	2d2d7325 	sltiu	t5,t1,29477
c0d019ac:	0a0a202d 	j	0xc82880b4
c0d019b0:	74697277 	jalx	0xc1a5c9dd
c0d019b4:	72652065 	.word	0x72652065
c0d019b8:	2e2e0a72 	sltiu	t6,s1,2674
c0d019bc:	2e2e2e2e 	sltiu	t6,s1,11822
c0d019c0:	2e2e2e2e 	sltiu	t6,s1,11822
c0d019c4:	2e2e2e2e 	sltiu	t6,s1,11822
c0d019c8:	0000000a 	movz	zero,zero,zero
c0d019cc:	4f525245 	.word	0x4f525245
c0d019d0:	72652852 	udi2	s3,a1,a1,0x1
c0d019d4:	3d6f6e72 	.word	0x3d6f6e72
c0d019d8:	73252d29 	.word	0x73252d29
c0d019dc:	2c64252c 	sltiu	a0,v1,9516
c0d019e0:	2d2d7325 	sltiu	t5,t1,29477
c0d019e4:	0a0a202d 	j	0xc82880b4
c0d019e8:	64616572 	.word	0x64616572
c0d019ec:	72726520 	.word	0x72726520
c0d019f0:	2e2e2e2e 	sltiu	t6,s1,11822
c0d019f4:	2e2e2e2e 	sltiu	t6,s1,11822
c0d019f8:	2e2e2e2e 	sltiu	t6,s1,11822
c0d019fc:	0a0a2e2e 	j	0xc828b8b8
c0d01a00:	00000000 	nop
c0d01a04:	4f525245 	.word	0x4f525245
c0d01a08:	72652852 	udi2	s3,a1,a1,0x1
c0d01a0c:	3d6f6e72 	.word	0x3d6f6e72
c0d01a10:	73252d29 	.word	0x73252d29
c0d01a14:	2c64252c 	sltiu	a0,v1,9516
c0d01a18:	2d2d7325 	sltiu	t5,t1,29477
c0d01a1c:	0a0a202d 	j	0xc82880b4
c0d01a20:	72617473 	.word	0x72617473
c0d01a24:	72652074 	.word	0x72652074
c0d01a28:	2e2e2e72 	sltiu	t6,s1,11890
c0d01a2c:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01a30:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01a34:	0a2e2e2e 	j	0xc8b8b8b8
c0d01a38:	0000000a 	movz	zero,zero,zero
c0d01a3c:	4f525245 	.word	0x4f525245
c0d01a40:	72652852 	udi2	s3,a1,a1,0x1
c0d01a44:	3d6f6e72 	.word	0x3d6f6e72
c0d01a48:	73252d29 	.word	0x73252d29
c0d01a4c:	2c64252c 	sltiu	a0,v1,9516
c0d01a50:	2d2d7325 	sltiu	t5,t1,29477
c0d01a54:	770a202d 	jalx	0xcc2880b5
c0d01a58:	65746972 	.word	0x65746972
c0d01a5c:	72652031 	.word	0x72652031
c0d01a60:	2e2e2e72 	sltiu	t6,s1,11890
c0d01a64:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01a68:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01a6c:	0a2e2e2e 	j	0xc8b8b8b8
c0d01a70:	00000000 	nop
c0d01a74:	4f525245 	.word	0x4f525245
c0d01a78:	72652852 	udi2	s3,a1,a1,0x1
c0d01a7c:	3d6f6e72 	.word	0x3d6f6e72
c0d01a80:	73252d29 	.word	0x73252d29
c0d01a84:	2c64252c 	sltiu	a0,v1,9516
c0d01a88:	2d2d7325 	sltiu	t5,t1,29477
c0d01a8c:	770a202d 	jalx	0xcc2880b5
c0d01a90:	65746972 	.word	0x65746972
c0d01a94:	72652032 	.word	0x72652032
c0d01a98:	2e2e2e72 	sltiu	t6,s1,11890
c0d01a9c:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01aa0:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01aa4:	0a2e2e2e 	j	0xc8b8b8b8
c0d01aa8:	00000000 	nop
c0d01aac:	4f525245 	.word	0x4f525245
c0d01ab0:	72652852 	udi2	s3,a1,a1,0x1
c0d01ab4:	3d6f6e72 	.word	0x3d6f6e72
c0d01ab8:	73252d29 	.word	0x73252d29
c0d01abc:	2c64252c 	sltiu	a0,v1,9516
c0d01ac0:	2d2d7325 	sltiu	t5,t1,29477
c0d01ac4:	770a202d 	jalx	0xcc2880b5
c0d01ac8:	65746972 	.word	0x65746972
c0d01acc:	72652033 	.word	0x72652033
c0d01ad0:	2e2e2e72 	sltiu	t6,s1,11890
c0d01ad4:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01ad8:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01adc:	0a2e2e2e 	j	0xc8b8b8b8
c0d01ae0:	00000000 	nop
c0d01ae4:	4f525245 	.word	0x4f525245
c0d01ae8:	72652852 	udi2	s3,a1,a1,0x1
c0d01aec:	3d6f6e72 	.word	0x3d6f6e72
c0d01af0:	73252d29 	.word	0x73252d29
c0d01af4:	2c64252c 	sltiu	a0,v1,9516
c0d01af8:	2d2d7325 	sltiu	t5,t1,29477
c0d01afc:	730a202d 	.word	0x730a202d
c0d01b00:	74726174 	jalx	0xc1c985d1
c0d01b04:	72726520 	.word	0x72726520
c0d01b08:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01b0c:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01b10:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01b14:	000a2e2e 	.word	0xa2e2e
c0d01b18:	4f525245 	.word	0x4f525245
c0d01b1c:	72652852 	udi2	s3,a1,a1,0x1
c0d01b20:	3d6f6e72 	.word	0x3d6f6e72
c0d01b24:	73252d29 	.word	0x73252d29
c0d01b28:	2c64252c 	sltiu	a0,v1,9516
c0d01b2c:	2d2d7325 	sltiu	t5,t1,29477
c0d01b30:	770a202d 	jalx	0xcc2880b5
c0d01b34:	65746972 	.word	0x65746972
c0d01b38:	72726520 	.word	0x72726520
c0d01b3c:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01b40:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01b44:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01b48:	000a2e2e 	.word	0xa2e2e
c0d01b4c:	4f525245 	.word	0x4f525245
c0d01b50:	72652852 	udi2	s3,a1,a1,0x1
c0d01b54:	3d6f6e72 	.word	0x3d6f6e72
c0d01b58:	73252d29 	.word	0x73252d29
c0d01b5c:	2c64252c 	sltiu	a0,v1,9516
c0d01b60:	2d2d7325 	sltiu	t5,t1,29477
c0d01b64:	720a202d 	.word	0x720a202d
c0d01b68:	61747365 	.word	0x61747365
c0d01b6c:	65207472 	.word	0x65207472
c0d01b70:	2e2e7272 	sltiu	t6,s1,29298
c0d01b74:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01b78:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01b7c:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01b80:	0000000a 	movz	zero,zero,zero
c0d01b84:	4f525245 	.word	0x4f525245
c0d01b88:	72652852 	udi2	s3,a1,a1,0x1
c0d01b8c:	3d6f6e72 	.word	0x3d6f6e72
c0d01b90:	73252d29 	.word	0x73252d29
c0d01b94:	2c64252c 	sltiu	a0,v1,9516
c0d01b98:	2d2d7325 	sltiu	t5,t1,29477
c0d01b9c:	720a202d 	.word	0x720a202d
c0d01ba0:	20646165 	addi	a0,v1,24933
c0d01ba4:	2e727265 	sltiu	s2,s3,29285
c0d01ba8:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01bac:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01bb0:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01bb4:	00000a2e 	.word	0xa2e
c0d01bb8:	4f525245 	.word	0x4f525245
c0d01bbc:	72652852 	udi2	s3,a1,a1,0x1
c0d01bc0:	3d6f6e72 	.word	0x3d6f6e72
c0d01bc4:	73252d29 	.word	0x73252d29
c0d01bc8:	2c64252c 	sltiu	a0,v1,9516
c0d01bcc:	2d2d7325 	sltiu	t5,t1,29477
c0d01bd0:	0a0a202d 	j	0xc82880b4
c0d01bd4:	20746567 	addi	s4,v1,25959
c0d01bd8:	5f444f4d 	.word	0x5f444f4d
c0d01bdc:	20433249 	addi	v1,v0,12873
c0d01be0:	206e6970 	addi	t6,v1,26992
c0d01be4:	2e727265 	sltiu	s2,s3,29285
c0d01be8:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01bec:	2e2e2e2e 	sltiu	t6,s1,11822
c0d01bf0:	000a0a2e 	.word	0xa0a2e
c0d01bf4:	6570200a 	.word	0x6570200a
c0d01bf8:	20726574 	addi	s2,v1,25972
c0d01bfc:	72617473 	.word	0x72617473
c0d01c00:	b0a7ca74 	.word	0xb0a7ca74
c0d01c04:	732520dc 	udi12	t9,a1,a0,0x3
c0d01c08:	7525203a 	jalx	0xc49480e9
c0d01c0c:	2522203a 	addiu	v0,t1,8250
c0d01c10:	66202273 	.word	0x66202273
c0d01c14:	74636e75 	jalx	0xc18db9d5
c0d01c18:	2e6e6f69 	sltiu	t6,s3,28521
c0d01c1c:	00000000 	nop
c0d01c20:	6570200a 	.word	0x6570200a
c0d01c24:	20726574 	addi	s2,v1,25972
c0d01c28:	6972776e 	.word	0x6972776e
c0d01c2c:	a7ca6574 	sh	t2,25972(s8)
c0d01c30:	2520dcb0 	addiu	zero,t1,-9040
c0d01c34:	25203a73 	addiu	zero,t1,14963
c0d01c38:	22203a75 	addi	zero,s1,14965
c0d01c3c:	20227325 	addi	v0,at,29477
c0d01c40:	636e7566 	.word	0x636e7566
c0d01c44:	6e6f6974 	.word	0x6e6f6974
c0d01c48:	0000002e 	.word	0x2e
c0d01c4c:	6570200a 	.word	0x6570200a
c0d01c50:	20726574 	addi	s2,v1,25972
c0d01c54:	7365726e 	.word	0x7365726e
c0d01c58:	74726174 	jalx	0xc1c985d1
c0d01c5c:	dcb0a7ca 	.word	0xdcb0a7ca
c0d01c60:	3a732520 	xori	s3,s3,0x2520
c0d01c64:	3a752520 	xori	s5,s3,0x2520
c0d01c68:	73252220 	.word	0x73252220
c0d01c6c:	75662022 	jalx	0xc5988089
c0d01c70:	6974636e 	.word	0x6974636e
c0d01c74:	002e6e6f 	.word	0x2e6e6f
c0d01c78:	6570200a 	.word	0x6570200a
c0d01c7c:	20726574 	addi	s2,v1,25972
c0d01c80:	6165726e 	.word	0x6165726e
c0d01c84:	b0a7ca64 	.word	0xb0a7ca64
c0d01c88:	732520dc 	udi12	t9,a1,a0,0x3
c0d01c8c:	7525203a 	jalx	0xc49480e9
c0d01c90:	2522203a 	addiu	v0,t1,8250
c0d01c94:	66202273 	.word	0x66202273
c0d01c98:	74636e75 	jalx	0xc18db9d5
c0d01c9c:	2e6e6f69 	sltiu	t6,s3,28521
c0d01ca0:	00000000 	nop
c0d01ca4:	c1e4b10a 	ll	a0,-20214(t7)
c0d01ca8:	746164bf 	jalx	0xc18592fd
c0d01cac:	75625f61 	jalx	0xc5897d85
c0d01cb0:	203d2066 	addi	sp,at,8294
c0d01cb4:	000a6425 	.word	0xa6425
c0d01cb8:	c1e4b10a 	ll	a0,-20214(t7)
c0d01cbc:	676572bf 	.word	0x676572bf
c0d01cc0:	6464615f 	.word	0x6464615f
c0d01cc4:	203d2072 	addi	sp,at,8306
c0d01cc8:	000a6425 	.word	0xa6425
c0d01ccc:	2079656b 	addi	t9,v1,25963
c0d01cd0:	65776f70 	.word	0x65776f70
c0d01cd4:	6e6f2072 	.word	0x6e6f2072
c0d01cd8:	2066666f 	addi	a2,v1,26223
c0d01cdc:	676e6f6c 	.word	0x676e6f6c
c0d01ce0:	65727020 	.word	0x65727020
c0d01ce4:	000a7373 	tltu	zero,t2,0x1cd
c0d01ce8:	2079656b 	addi	t9,v1,25963
c0d01cec:	65776f70 	.word	0x65776f70
c0d01cf0:	6e6f2072 	.word	0x6e6f2072
c0d01cf4:	2066666f 	addi	a2,v1,26223
c0d01cf8:	73657270 	.word	0x73657270
c0d01cfc:	00000a73 	tltu	zero,zero,0x29
c0d01d00:	746f6f62 	jalx	0xc1bdbd89
c0d01d04:	79656b5f 	.word	0x79656b5f
c0d01d08:	6163735f 	.word	0x6163735f
c0d01d0c:	00632e6e 	.word	0x632e6e
c0d01d10:	7453200a 	jalx	0xc14c8029
c0d01d14:	20747261 	addi	s4,v1,29281
c0d01d18:	72636e65 	.word	0x72636e65
c0d01d1c:	20747079 	addi	s4,v1,28793
c0d01d20:	203a7325 	addi	k0,at,29477
c0d01d24:	203a7525 	addi	k0,at,29989
c0d01d28:	22732522 	addi	s3,s3,9506
c0d01d2c:	6e756620 	.word	0x6e756620
c0d01d30:	6f697463 	.word	0x6f697463
c0d01d34:	00002e6e 	.word	0x2e6e
c0d01d38:	6570200a 	.word	0x6570200a
c0d01d3c:	20726574 	addi	s2,v1,25972
c0d01d40:	d4cad8d6 	ldc1	$f10,-10026(a2)
c0d01d44:	3a732520 	xori	s3,s3,0x2520
c0d01d48:	3a752520 	xori	s5,s3,0x2520
c0d01d4c:	73252220 	.word	0x73252220
c0d01d50:	75662022 	jalx	0xc5988089
c0d01d54:	6974636e 	.word	0x6974636e
c0d01d58:	002e6e6f 	.word	0x2e6e6f
c0d01d5c:	e2bd200a 	sc	sp,8202(s5)
c0d01d60:	c9b3dcc3 	lwc2	$19,-9021(t5)
c0d01d64:	2520a6b9 	addiu	zero,t1,-22855
c0d01d68:	25203a73 	addiu	zero,t1,14963
c0d01d6c:	22203a75 	addi	zero,s1,14965
c0d01d70:	20227325 	addi	v0,at,29477
c0d01d74:	636e7566 	.word	0x636e7566
c0d01d78:	6e6f6974 	.word	0x6e6f6974
c0d01d7c:	Address 0xc0d01d7c is out of bounds.

