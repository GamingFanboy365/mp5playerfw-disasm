# gpu.ko
# sha256 9662db639ac5c8bdc9856042fa67a1f608970d3b4767fd8376c8db9c0b679885
# architecture: mips:isa32r2, flags 0x00000002:
# EXEC_P
# start address 0xca800a3c
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         00000e5f  ca800000  ca800000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 __ksymtab_strings 00000024  ca800e60  ca800e60  00000ed4  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   2 __ksymtab     00000010  ca800e84  ca800e84  00000ef8  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   3 .data         00000044  ca801000  ca801000  00000f08  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .gnu.linkonce.this_module 0000008c  ca801044  ca801044  00000f4c  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   5 .bss          000000a0  ca8010d0  ca8010d0  00000fd8  2**2
#                   ALLOC
#   6 .reginfo      00000018  00000000  00000000  00000fd8  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   7 .mdebug.abi32 00000000  00000000  00000000  00000ff0  2**0
#                   CONTENTS, READONLY



Disassembly of section .text:

ca800000 <.text>:
ca800000:	27bdffe0 	addiu	sp,sp,-32
ca800004:	afbf0018 	sw	ra,24(sp)
ca800008:	0ea0030b 	jal	0xca800c2c <do_gettimeofday>
ca80000c:	27a40010 	addiu	a0,sp,16
ca800010:	8fa90014 	lw	t1,20(sp)
ca800014:	3c0b1062 	lui	t3,0x1062
ca800018:	356a4dd3 	ori	t2,t3,0x4dd3
ca80001c:	8fa20010 	lw	v0,16(sp)
ca800020:	012a0018 	mult	t1,t2
ca800024:	240503e8 	li	a1,1000
ca800028:	00004010 	mfhi	t0
ca80002c:	70451802 	mul	v1,v0,a1
ca800030:	00093fc3 	sra	a3,t1,0x1f
ca800034:	00083183 	sra	a2,t0,0x6
ca800038:	00c72023 	subu	a0,a2,a3
ca80003c:	00641021 	addu	v0,v1,a0
ca800040:	8fbf0018 	lw	ra,24(sp)
ca800044:	00021fc3 	sra	v1,v0,0x1f
ca800048:	03e00008 	jr	ra
ca80004c:	27bd0020 	addiu	sp,sp,32

ca800050 <gpu_isr>:
ca800050:	27bdffd8 	addiu	sp,sp,-40
ca800054:	3c04b02f 	lui	a0,0xb02f
ca800058:	afb20018 	sw	s2,24(sp)
ca80005c:	34838014 	ori	v1,a0,0x8014
ca800060:	afbf0020 	sw	ra,32(sp)
ca800064:	afb3001c 	sw	s3,28(sp)
ca800068:	afb10014 	sw	s1,20(sp)
ca80006c:	afb00010 	sw	s0,16(sp)
ca800070:	8c700000 	lw	s0,0(v1)
ca800074:	ac700000 	sw	s0,0(v1)
ca800078:	0ea00329 	jal	0xca800ca4
ca80007c:	00000000 	nop
ca800080:	00409021 	move	s2,v0
ca800084:	32020004 	andi	v0,s0,0x4
ca800088:	1040001f 	beqz	v0,0xca800108
ca80008c:	32070002 	andi	a3,s0,0x2
ca800090:	3c04ca80 	lui	a0,0xca80
ca800094:	8c83112c 	lw	v1,4396(a0)
ca800098:	10600027 	beqz	v1,0xca800138
ca80009c:	3c05ca80 	lui	a1,0xca80
ca8000a0:	3c09ca80 	lui	t1,0xca80
ca8000a4:	2466ffff 	addiu	a2,v1,-1
ca8000a8:	25281104 	addiu	t0,t1,4356
ca8000ac:	8d271104 	lw	a3,4356(t1)
ca8000b0:	ac86112c 	sw	a2,4396(a0)
ca8000b4:	25030004 	addiu	v1,t0,4
ca8000b8:	24040008 	li	a0,8
ca8000bc:	8c6a0000 	lw	t2,0(v1)
ca8000c0:	2484ffff 	addiu	a0,a0,-1
ca8000c4:	ac6afffc 	sw	t2,-4(v1)
ca8000c8:	0481fffc 	bgez	a0,0xca8000bc
ca8000cc:	24630004 	addiu	v1,v1,4
ca8000d0:	3c0bca80 	lui	t3,0xca80
ca8000d4:	8d6e1158 	lw	t6,4440(t3)
ca8000d8:	3c13ca80 	lui	s3,0xca80
ca8000dc:	3c18ca80 	lui	t8,0xca80
ca8000e0:	000e7880 	sll	t7,t6,0x2
ca8000e4:	26711130 	addiu	s1,s3,4400
ca8000e8:	01f16821 	addu	t5,t7,s1
ca8000ec:	8f04115c 	lw	a0,4444(t8)
ca8000f0:	25cc0001 	addiu	t4,t6,1
ca8000f4:	ada70000 	sw	a3,0(t5)
ca8000f8:	ad000024 	sw	zero,36(t0)
ca8000fc:	0ea002ff 	jal	0xca800bfc <OSSemPost>
ca800100:	ad6c1158 	sw	t4,4440(t3)
ca800104:	32070002 	andi	a3,s0,0x2
ca800108:	14e00012 	bnez	a3,0xca800154
ca80010c:	3c13ca80 	lui	s3,0xca80
ca800110:	0ea0030e 	jal	0xca800c38 <os_cpu_store_sr>
ca800114:	02402021 	move	a0,s2
ca800118:	8fbf0020 	lw	ra,32(sp)
ca80011c:	8fb3001c 	lw	s3,28(sp)
ca800120:	8fb20018 	lw	s2,24(sp)
ca800124:	8fb10014 	lw	s1,20(sp)
ca800128:	8fb00010 	lw	s0,16(sp)
ca80012c:	00001021 	move	v0,zero
ca800130:	03e00008 	jr	ra
ca800134:	27bd0028 	addiu	sp,sp,40
ca800138:	24b00cbc 	addiu	s0,a1,3260
ca80013c:	0ea0032b 	jal	0xca800cac <printk>
ca800140:	02002021 	move	a0,s0
ca800144:	0ea0032b 	jal	0xca800cac <printk>
ca800148:	02002021 	move	a0,s0
ca80014c:	1000fffb 	b	0xca80013c
ca800150:	00000000 	nop
ca800154:	24080002 	li	t0,2
ca800158:	3c07ca80 	lui	a3,0xca80
ca80015c:	8e711164 	lw	s1,4452(s3)
ca800160:	0ea00000 	jal	0xca800000 <gpu_get_time>
ca800164:	ace81020 	sw	t0,4128(a3)
ca800168:	3c18ca80 	lui	t8,0xca80
ca80016c:	8e6e1164 	lw	t6,4452(s3)
ca800170:	3c0fca80 	lui	t7,0xca80
ca800174:	8f131160 	lw	s3,4448(t8)
ca800178:	ae220000 	sw	v0,0(s1)
ca80017c:	8de91168 	lw	t1,4456(t7)
ca800180:	8dcc0000 	lw	t4,0(t6)
ca800184:	8e6d0000 	lw	t5,0(s3)
ca800188:	8d260000 	lw	a2,0(t1)
ca80018c:	018d5823 	subu	t3,t4,t5
ca800190:	3c0aca80 	lui	t2,0xca80
ca800194:	00cb2021 	addu	a0,a2,t3
ca800198:	8d4610e0 	lw	a2,4320(t2)
ca80019c:	ad240000 	sw	a0,0(t1)
ca8001a0:	8cc50000 	lw	a1,0(a2)
ca8001a4:	3c03ca80 	lui	v1,0xca80
ca8001a8:	8c6410ec 	lw	a0,4332(v1)
ca8001ac:	24a2ffff 	addiu	v0,a1,-1
ca8001b0:	acc20000 	sw	v0,0(a2)
ca8001b4:	8c9f0000 	lw	ra,0(a0)
ca8001b8:	3c197fff 	lui	t9,0x7fff
ca8001bc:	27f00001 	addiu	s0,ra,1
ca8001c0:	3728fffe 	ori	t0,t9,0xfffe
ca8001c4:	12080016 	beq	s0,t0,0xca800220
ca8001c8:	ac900000 	sw	s0,0(a0)
ca8001cc:	3c10ca80 	lui	s0,0xca80
ca8001d0:	8e0510e4 	lw	a1,4324(s0)
ca8001d4:	3c11ca80 	lui	s1,0xca80
ca8001d8:	8cac0000 	lw	t4,0(a1)
ca8001dc:	8e2410f0 	lw	a0,4336(s1)
ca8001e0:	000c5840 	sll	t3,t4,0x1
ca8001e4:	016c5021 	addu	t2,t3,t4
ca8001e8:	000a4880 	sll	t1,t2,0x2
ca8001ec:	01241821 	addu	v1,t1,a0
ca8001f0:	ac600008 	sw	zero,8(v1)
ca8001f4:	8ca20000 	lw	v0,0(a1)
ca8001f8:	24190020 	li	t9,32
ca8001fc:	245f0001 	addiu	ra,v0,1
ca800200:	13f90026 	beq	ra,t9,0xca80029c
ca800204:	acbf0000 	sw	ra,0(a1)
ca800208:	8cc50000 	lw	a1,0(a2)
ca80020c:	14a00007 	bnez	a1,0xca80022c
ca800210:	3c0cca80 	lui	t4,0xca80
ca800214:	8d8b10e8 	lw	t3,4328(t4)
ca800218:	1000ffbd 	b	0xca800110
ca80021c:	ad600000 	sw	zero,0(t3)
ca800220:	2410ffff 	li	s0,-1
ca800224:	1000ffe9 	b	0xca8001cc
ca800228:	ac900000 	sw	s0,0(a0)
ca80022c:	0ea00000 	jal	0xca800000 <gpu_get_time>
ca800230:	00000000 	nop
ca800234:	3c19ca80 	lui	t9,0xca80
ca800238:	8f2810e8 	lw	t0,4328(t9)
ca80023c:	ae620000 	sw	v0,0(s3)
ca800240:	8e0710e4 	lw	a3,4324(s0)
ca800244:	24130001 	li	s3,1
ca800248:	ad130000 	sw	s3,0(t0)
ca80024c:	8cf80000 	lw	t8,0(a3)
ca800250:	8e2e10f0 	lw	t6,4336(s1)
ca800254:	00188840 	sll	s1,t8,0x1
ca800258:	02387821 	addu	t7,s1,t8
ca80025c:	000f3080 	sll	a2,t7,0x2
ca800260:	00ce6821 	addu	t5,a2,t6
ca800264:	8da40008 	lw	a0,8(t5)
ca800268:	1080000e 	beqz	a0,0xca8002a4
ca80026c:	8da60004 	lw	a2,4(t5)
ca800270:	3c03b02f 	lui	v1,0xb02f
ca800274:	00042240 	sll	a0,a0,0x9
ca800278:	347f8200 	ori	ra,v1,0x8200
ca80027c:	34890010 	ori	t1,a0,0x10
ca800280:	346a8024 	ori	t2,v1,0x8024
ca800284:	2402001f 	li	v0,31
ca800288:	afe20000 	sw	v0,0(ra)
ca80028c:	ad460000 	sw	a2,0(t2)
ca800290:	afe90000 	sw	t1,0(ra)
ca800294:	1000ff9e 	b	0xca800110
ca800298:	00000000 	nop
ca80029c:	1000ffda 	b	0xca800208
ca8002a0:	aca00000 	sw	zero,0(a1)
ca8002a4:	3c10ca80 	lui	s0,0xca80
ca8002a8:	0ea00302 	jal	0xca800c08 <printf>
ca8002ac:	26040cdc 	addiu	a0,s0,3292
ca8002b0:	1000ff97 	b	0xca800110
ca8002b4:	00000000 	nop

ca8002b8 <gpu_open>:
ca8002b8:	27bdffe0 	addiu	sp,sp,-32
ca8002bc:	afb10014 	sw	s1,20(sp)
ca8002c0:	afbf0018 	sw	ra,24(sp)
ca8002c4:	afb00010 	sw	s0,16(sp)
ca8002c8:	3c02ca80 	lui	v0,0xca80
ca8002cc:	8c4510dc 	lw	a1,4316(v0)
ca8002d0:	3c11ca80 	lui	s1,0xca80
ca8002d4:	8e2410f4 	lw	a0,4340(s1)
ca8002d8:	24a30001 	addiu	v1,a1,1
ca8002dc:	14800054 	bnez	a0,0xca800430
ca8002e0:	ac4310dc 	sw	v1,4316(v0)
ca8002e4:	0ea00305 	jal	0xca800c14 <kmalloc>
ca8002e8:	24042000 	li	a0,8192
ca8002ec:	10400055 	beqz	v0,0xca800444
ca8002f0:	ae2210f4 	sw	v0,4340(s1)
ca8002f4:	00402021 	move	a0,v0
ca8002f8:	0ea00311 	jal	0xca800c44 <r4k_dma_cache_wback_inv>
ca8002fc:	24052000 	li	a1,8192
ca800300:	8e2210f4 	lw	v0,4340(s1)
ca800304:	3c10a000 	lui	s0,0xa000
ca800308:	0050c025 	or	t8,v0,s0
ca80030c:	27060004 	addiu	a2,t8,4
ca800310:	27050008 	addiu	a1,t8,8
ca800314:	3c03ca80 	lui	v1,0xca80
ca800318:	3c19ca80 	lui	t9,0xca80
ca80031c:	2708000c 	addiu	t0,t8,12
ca800320:	270a0014 	addiu	t2,t8,20
ca800324:	270b0018 	addiu	t3,t8,24
ca800328:	270c001c 	addiu	t4,t8,28
ca80032c:	ac6610e4 	sw	a2,4324(v1)
ca800330:	af2510e8 	sw	a1,4328(t9)
ca800334:	3c03ca80 	lui	v1,0xca80
ca800338:	2404ffff 	li	a0,-1
ca80033c:	3c0dca80 	lui	t5,0xca80
ca800340:	3c06ca80 	lui	a2,0xca80
ca800344:	3c05ca80 	lui	a1,0xca80
ca800348:	27090010 	addiu	t1,t8,16
ca80034c:	ada810ec 	sw	t0,4332(t5)
ca800350:	3c07ca80 	lui	a3,0xca80
ca800354:	ac6c1164 	sw	t4,4452(v1)
ca800358:	af04000c 	sw	a0,12(t8)
ca80035c:	271f0020 	addiu	ra,t8,32
ca800360:	270e0024 	addiu	t6,t8,36
ca800364:	270f1000 	addiu	t7,t8,4096
ca800368:	27101004 	addiu	s0,t8,4100
ca80036c:	acca1100 	sw	t2,4352(a2)
ca800370:	acab1160 	sw	t3,4448(a1)
ca800374:	3c19ca80 	lui	t9,0xca80
ca800378:	3c0dca80 	lui	t5,0xca80
ca80037c:	3c0cca80 	lui	t4,0xca80
ca800380:	3c0bca80 	lui	t3,0xca80
ca800384:	3c0aca80 	lui	t2,0xca80
ca800388:	af001000 	sw	zero,4096(t8)
ca80038c:	af000020 	sw	zero,32(t8)
ca800390:	af000000 	sw	zero,0(t8)
ca800394:	af000004 	sw	zero,4(t8)
ca800398:	af000008 	sw	zero,8(t8)
ca80039c:	af000010 	sw	zero,16(t8)
ca8003a0:	af000014 	sw	zero,20(t8)
ca8003a4:	00002021 	move	a0,zero
ca8003a8:	ace910fc 	sw	t1,4348(a3)
ca8003ac:	af3f1168 	sw	ra,4456(t9)
ca8003b0:	adae10f0 	sw	t6,4336(t5)
ca8003b4:	ad8f10d8 	sw	t7,4312(t4)
ca8003b8:	ad7010f8 	sw	s0,4344(t3)
ca8003bc:	ae3810f4 	sw	t8,4340(s1)
ca8003c0:	0ea002f6 	jal	0xca800bd8 <OSSemCreate>
ca8003c4:	ad5810e0 	sw	t8,4320(t2)
ca8003c8:	3c09ca80 	lui	t1,0xca80
ca8003cc:	3c08ca80 	lui	t0,0xca80
ca8003d0:	3c07ca80 	lui	a3,0xca80
ca8003d4:	ad22115c 	sw	v0,4444(t1)
ca8003d8:	ad001158 	sw	zero,4440(t0)
ca8003dc:	24e31130 	addiu	v1,a3,4400
ca8003e0:	24020009 	li	v0,9
ca8003e4:	2442ffff 	addiu	v0,v0,-1
ca8003e8:	ac600000 	sw	zero,0(v1)
ca8003ec:	0441fffd 	bgez	v0,0xca8003e4
ca8003f0:	24630004 	addiu	v1,v1,4
ca8003f4:	3c18ca80 	lui	t8,0xca80
ca8003f8:	3c11ca80 	lui	s1,0xca80
ca8003fc:	af00112c 	sw	zero,4396(t8)
ca800400:	26231104 	addiu	v1,s1,4356
ca800404:	24020009 	li	v0,9
ca800408:	2442ffff 	addiu	v0,v0,-1
ca80040c:	ac600000 	sw	zero,0(v1)
ca800410:	0441fffd 	bgez	v0,0xca800408
ca800414:	24630004 	addiu	v1,v1,4
ca800418:	00001021 	move	v0,zero
ca80041c:	8fbf0018 	lw	ra,24(sp)
ca800420:	8fb10014 	lw	s1,20(sp)
ca800424:	8fb00010 	lw	s0,16(sp)
ca800428:	03e00008 	jr	ra
ca80042c:	27bd0020 	addiu	sp,sp,32
ca800430:	3c0fca80 	lui	t7,0xca80
ca800434:	0ea0032b 	jal	0xca800cac <printk>
ca800438:	25e40d10 	addiu	a0,t7,3344
ca80043c:	1000fff7 	b	0xca80041c
ca800440:	2402fff2 	li	v0,-14
ca800444:	3c06ca80 	lui	a2,0xca80
ca800448:	0ea0032b 	jal	0xca800cac <printk>
ca80044c:	24c40d34 	addiu	a0,a2,3380
ca800450:	1000fff2 	b	0xca80041c
ca800454:	2402fff4 	li	v0,-12

ca800458 <gpu_release>:
ca800458:	27bdffe0 	addiu	sp,sp,-32
ca80045c:	afb00018 	sw	s0,24(sp)
ca800460:	3c03ca80 	lui	v1,0xca80
ca800464:	afbf001c 	sw	ra,28(sp)
ca800468:	8c6410dc 	lw	a0,4316(v1)
ca80046c:	3c10ca80 	lui	s0,0xca80
ca800470:	2482ffff 	addiu	v0,a0,-1
ca800474:	14400009 	bnez	v0,0xca80049c
ca800478:	ac6210dc 	sw	v0,4316(v1)
ca80047c:	8e0510f4 	lw	a1,4340(s0)
ca800480:	3c091fff 	lui	t1,0x1fff
ca800484:	3528ffff 	ori	t0,t1,0xffff
ca800488:	00a83024 	and	a2,a1,t0
ca80048c:	3c078000 	lui	a3,0x8000
ca800490:	00c71825 	or	v1,a2,a3
ca800494:	14a00006 	bnez	a1,0xca8004b0
ca800498:	00602021 	move	a0,v1
ca80049c:	8fbf001c 	lw	ra,28(sp)
ca8004a0:	8fb00018 	lw	s0,24(sp)
ca8004a4:	00001021 	move	v0,zero
ca8004a8:	03e00008 	jr	ra
ca8004ac:	27bd0020 	addiu	sp,sp,32
ca8004b0:	0ea00308 	jal	0xca800c20 <kfree>
ca8004b4:	ae0310f4 	sw	v1,4340(s0)
ca8004b8:	3c0aca80 	lui	t2,0xca80
ca8004bc:	8d44115c 	lw	a0,4444(t2)
ca8004c0:	27a60010 	addiu	a2,sp,16
ca8004c4:	0ea002f9 	jal	0xca800be4 <OSSemDel>
ca8004c8:	24050001 	li	a1,1
ca8004cc:	ae0010f4 	sw	zero,4340(s0)
ca8004d0:	8fbf001c 	lw	ra,28(sp)
ca8004d4:	8fb00018 	lw	s0,24(sp)
ca8004d8:	00001021 	move	v0,zero
ca8004dc:	03e00008 	jr	ra
ca8004e0:	27bd0020 	addiu	sp,sp,32

ca8004e4 <gpu_ioctl>:
ca8004e4:	27bdfed0 	addiu	sp,sp,-304
ca8004e8:	24023000 	li	v0,12288
ca8004ec:	afb10124 	sw	s1,292(sp)
ca8004f0:	afbf0128 	sw	ra,296(sp)
ca8004f4:	afb00120 	sw	s0,288(sp)
ca8004f8:	10c2002f 	beq	a2,v0,0xca8005b8
ca8004fc:	00e08821 	move	s1,a3
ca800500:	2cc33001 	sltiu	v1,a2,12289
ca800504:	10600012 	beqz	v1,0xca800550
ca800508:	24095000 	li	t1,20480
ca80050c:	24041234 	li	a0,4660
ca800510:	10c40082 	beq	a2,a0,0xca80071c
ca800514:	00e02821 	move	a1,a3
ca800518:	2cc51235 	sltiu	a1,a2,4661
ca80051c:	10a00061 	beqz	a1,0xca8006a4
ca800520:	24082000 	li	t0,8192
ca800524:	24071000 	li	a3,4096
ca800528:	10c70085 	beq	a2,a3,0xca800740
ca80052c:	3c11ca80 	lui	s1,0xca80
ca800530:	0ea00302 	jal	0xca800c08 <printf>
ca800534:	26240d50 	addiu	a0,s1,3408
ca800538:	8fbf0128 	lw	ra,296(sp)
ca80053c:	8fb10124 	lw	s1,292(sp)
ca800540:	8fb00120 	lw	s0,288(sp)
ca800544:	2402fffb 	li	v0,-5
ca800548:	03e00008 	jr	ra
ca80054c:	27bd0130 	addiu	sp,sp,304
ca800550:	10c9006b 	beq	a2,t1,0xca800700
ca800554:	2cca5001 	sltiu	t2,a2,20481
ca800558:	1140003f 	beqz	t2,0xca800658
ca80055c:	240c6000 	li	t4,24576
ca800560:	240b4000 	li	t3,16384
ca800564:	54cbfff2 	bnel	a2,t3,0xca800530
ca800568:	3c11ca80 	lui	s1,0xca80
ca80056c:	00e02821 	move	a1,a3
ca800570:	27a4011c 	addiu	a0,sp,284
ca800574:	0ea00317 	jal	0xca800c5c <memcpy>
ca800578:	24060004 	li	a2,4
ca80057c:	41656000 	di	a1
ca800580:	000000c0 	ehb
ca800584:	3c07ca80 	lui	a3,0xca80
ca800588:	8ce4112c 	lw	a0,4396(a3)
ca80058c:	288a000a 	slti	t2,a0,10
ca800590:	15400077 	bnez	t2,0xca800770
ca800594:	8fa6011c 	lw	a2,284(sp)
ca800598:	3c0bca80 	lui	t3,0xca80
ca80059c:	25700d7c 	addiu	s0,t3,3452
ca8005a0:	0ea0032b 	jal	0xca800cac <printk>
ca8005a4:	02002021 	move	a0,s0
ca8005a8:	0ea0032b 	jal	0xca800cac <printk>
ca8005ac:	02002021 	move	a0,s0
ca8005b0:	1000fffb 	b	0xca8005a0
ca8005b4:	00000000 	nop
ca8005b8:	00e02821 	move	a1,a3
ca8005bc:	27a4011c 	addiu	a0,sp,284
ca8005c0:	0ea00317 	jal	0xca800c5c <memcpy>
ca8005c4:	24060004 	li	a2,4
ca8005c8:	3c03ca80 	lui	v1,0xca80
ca8005cc:	8c64115c 	lw	a0,4444(v1)
ca8005d0:	00002821 	move	a1,zero
ca8005d4:	0ea002fc 	jal	0xca800bf0 <OSSemPend>
ca8005d8:	27a60110 	addiu	a2,sp,272
ca8005dc:	0ea00329 	jal	0xca800ca4
ca8005e0:	00000000 	nop
ca8005e4:	3c05ca80 	lui	a1,0xca80
ca8005e8:	8ca31158 	lw	v1,4440(a1)
ca8005ec:	1060003c 	beqz	v1,0xca8006e0
ca8005f0:	00402021 	move	a0,v0
ca8005f4:	3c08ca80 	lui	t0,0xca80
ca8005f8:	2467ffff 	addiu	a3,v1,-1
ca8005fc:	25061130 	addiu	a2,t0,4400
ca800600:	8d101130 	lw	s0,4400(t0)
ca800604:	aca71158 	sw	a3,4440(a1)
ca800608:	24c30004 	addiu	v1,a2,4
ca80060c:	24050008 	li	a1,8
ca800610:	8c690000 	lw	t1,0(v1)
ca800614:	24a5ffff 	addiu	a1,a1,-1
ca800618:	ac69fffc 	sw	t1,-4(v1)
ca80061c:	04a1fffc 	bgez	a1,0xca800610
ca800620:	24630004 	addiu	v1,v1,4
ca800624:	0ea0030e 	jal	0xca800c38 <os_cpu_store_sr>
ca800628:	acc00024 	sw	zero,36(a2)
ca80062c:	02202021 	move	a0,s1
ca800630:	27a5011c 	addiu	a1,sp,284
ca800634:	24060004 	li	a2,4
ca800638:	0ea00317 	jal	0xca800c5c <memcpy>
ca80063c:	afb0011c 	sw	s0,284(sp)
ca800640:	00001021 	move	v0,zero
ca800644:	8fbf0128 	lw	ra,296(sp)
ca800648:	8fb10124 	lw	s1,292(sp)
ca80064c:	8fb00120 	lw	s0,288(sp)
ca800650:	03e00008 	jr	ra
ca800654:	27bd0130 	addiu	sp,sp,304
ca800658:	54ccffb5 	bnel	a2,t4,0xca800530
ca80065c:	3c11ca80 	lui	s1,0xca80
ca800660:	0ea00329 	jal	0xca800ca4
ca800664:	00000000 	nop
ca800668:	02202821 	move	a1,s1
ca80066c:	27a40114 	addiu	a0,sp,276
ca800670:	24060004 	li	a2,4
ca800674:	0ea00317 	jal	0xca800c5c <memcpy>
ca800678:	00408021 	move	s0,v0
ca80067c:	3c19ca80 	lui	t9,0xca80
ca800680:	8f3810e0 	lw	t8,4320(t9)
ca800684:	02202021 	move	a0,s1
ca800688:	8f110000 	lw	s1,0(t8)
ca80068c:	27a50114 	addiu	a1,sp,276
ca800690:	24060004 	li	a2,4
ca800694:	0ea00317 	jal	0xca800c5c <memcpy>
ca800698:	afb10114 	sw	s1,276(sp)
ca80069c:	10000030 	b	0xca800760
ca8006a0:	02002021 	move	a0,s0
ca8006a4:	54c8ffa2 	bnel	a2,t0,0xca800530
ca8006a8:	3c11ca80 	lui	s1,0xca80
ca8006ac:	27a40118 	addiu	a0,sp,280
ca8006b0:	00e02821 	move	a1,a3
ca8006b4:	0ea00317 	jal	0xca800c5c <memcpy>
ca8006b8:	24060004 	li	a2,4
ca8006bc:	3c02ca80 	lui	v0,0xca80
ca8006c0:	8c5f10f4 	lw	ra,4340(v0)
ca8006c4:	02202021 	move	a0,s1
ca8006c8:	27a50118 	addiu	a1,sp,280
ca8006cc:	afbf0118 	sw	ra,280(sp)
ca8006d0:	0ea00317 	jal	0xca800c5c <memcpy>
ca8006d4:	24060004 	li	a2,4
ca8006d8:	1000ffda 	b	0xca800644
ca8006dc:	00001021 	move	v0,zero
ca8006e0:	3c04ca80 	lui	a0,0xca80
ca8006e4:	24900d9c 	addiu	s0,a0,3484
ca8006e8:	0ea0032b 	jal	0xca800cac <printk>
ca8006ec:	02002021 	move	a0,s0
ca8006f0:	0ea0032b 	jal	0xca800cac <printk>
ca8006f4:	02002021 	move	a0,s0
ca8006f8:	1000fffb 	b	0xca8006e8
ca8006fc:	00000000 	nop
ca800700:	3c05ca80 	lui	a1,0xca80
ca800704:	00e02021 	move	a0,a3
ca800708:	24a51020 	addiu	a1,a1,4128
ca80070c:	0ea00317 	jal	0xca800c5c <memcpy>
ca800710:	24060004 	li	a2,4
ca800714:	1000ffcb 	b	0xca800644
ca800718:	00001021 	move	v0,zero
ca80071c:	27a40010 	addiu	a0,sp,16
ca800720:	0ea00317 	jal	0xca800c5c <memcpy>
ca800724:	24060100 	li	a2,256
ca800728:	3c06ca80 	lui	a2,0xca80
ca80072c:	24c40db0 	addiu	a0,a2,3504
ca800730:	0ea0032b 	jal	0xca800cac <printk>
ca800734:	27a50010 	addiu	a1,sp,16
ca800738:	1000ffc2 	b	0xca800644
ca80073c:	00001021 	move	v0,zero
ca800740:	0ea00329 	jal	0xca800ca4
ca800744:	00000000 	nop
ca800748:	3c0fca80 	lui	t7,0xca80
ca80074c:	8de610e0 	lw	a2,4320(t7)
ca800750:	00402021 	move	a0,v0
ca800754:	8cce0000 	lw	t6,0(a2)
ca800758:	25cd0001 	addiu	t5,t6,1
ca80075c:	accd0000 	sw	t5,0(a2)
ca800760:	0ea0030e 	jal	0xca800c38 <os_cpu_store_sr>
ca800764:	00000000 	nop
ca800768:	1000ffb6 	b	0xca800644
ca80076c:	00001021 	move	v0,zero
ca800770:	3c10ca80 	lui	s0,0xca80
ca800774:	00047080 	sll	t6,a0,0x2
ca800778:	260f1104 	addiu	t7,s0,4356
ca80077c:	01cf6821 	addu	t5,t6,t7
ca800780:	248c0001 	addiu	t4,a0,1
ca800784:	ada60000 	sw	a2,0(t5)
ca800788:	acec112c 	sw	t4,4396(a3)
ca80078c:	40016000 	mfc0	at,c0_status
ca800790:	7ca10004 	ins	at,a1,0x0,0x1
ca800794:	40816000 	mtc0	at,c0_status
ca800798:	000000c0 	ehb
ca80079c:	1000ffa9 	b	0xca800644
ca8007a0:	00001021 	move	v0,zero

ca8007a4 <gpu_suspend>:
ca8007a4:	3c06b001 	lui	a2,0xb001
ca8007a8:	34c50058 	ori	a1,a2,0x58
ca8007ac:	8ca40000 	lw	a0,0(a1)
ca8007b0:	3c02ca80 	lui	v0,0xca80
ca8007b4:	3c03ca80 	lui	v1,0xca80
ca8007b8:	ac401020 	sw	zero,4128(v0)
ca8007bc:	00001021 	move	v0,zero
ca8007c0:	03e00008 	jr	ra
ca8007c4:	ac6410d4 	sw	a0,4308(v1)

ca8007c8 <gpu_resume>:
ca8007c8:	3c02ca80 	lui	v0,0xca80
ca8007cc:	8c4410d8 	lw	a0,4312(v0)
ca8007d0:	3c03ca80 	lui	v1,0xca80
ca8007d4:	27bdfff8 	addiu	sp,sp,-8
ca8007d8:	10800063 	beqz	a0,0xca800968
ca8007dc:	8c6610f8 	lw	a2,4344(v1)
ca8007e0:	8c850000 	lw	a1,0(a0)
ca8007e4:	10a00061 	beqz	a1,0xca80096c
ca8007e8:	240d0001 	li	t5,1
ca8007ec:	ac800000 	sw	zero,0(a0)
ca8007f0:	3c0db02f 	lui	t5,0xb02f
ca8007f4:	8ccb0000 	lw	t3,0(a2)
ca8007f8:	35aa801c 	ori	t2,t5,0x801c
ca8007fc:	ad4b0000 	sw	t3,0(t2)
ca800800:	8cc90004 	lw	t1,4(a2)
ca800804:	35a88024 	ori	t0,t5,0x8024
ca800808:	ad090000 	sw	t1,0(t0)
ca80080c:	8cc20008 	lw	v0,8(a2)
ca800810:	35a481c4 	ori	a0,t5,0x81c4
ca800814:	ac820000 	sw	v0,0(a0)
ca800818:	8cc5000c 	lw	a1,12(a2)
ca80081c:	35a381c8 	ori	v1,t5,0x81c8
ca800820:	ac650000 	sw	a1,0(v1)
ca800824:	8cc70010 	lw	a3,16(a2)
ca800828:	35b981cc 	ori	t9,t5,0x81cc
ca80082c:	af270000 	sw	a3,0(t9)
ca800830:	8cd80014 	lw	t8,20(a2)
ca800834:	35af81d0 	ori	t7,t5,0x81d0
ca800838:	adf80000 	sw	t8,0(t7)
ca80083c:	8cce0018 	lw	t6,24(a2)
ca800840:	35ac81e8 	ori	t4,t5,0x81e8
ca800844:	ad8e0000 	sw	t6,0(t4)
ca800848:	8ccb001c 	lw	t3,28(a2)
ca80084c:	35aa81ec 	ori	t2,t5,0x81ec
ca800850:	ad4b0000 	sw	t3,0(t2)
ca800854:	8cc90020 	lw	t1,32(a2)
ca800858:	35a880c0 	ori	t0,t5,0x80c0
ca80085c:	ad090000 	sw	t1,0(t0)
ca800860:	8cc20024 	lw	v0,36(a2)
ca800864:	35a480c4 	ori	a0,t5,0x80c4
ca800868:	ac820000 	sw	v0,0(a0)
ca80086c:	8cc30028 	lw	v1,40(a2)
ca800870:	35a580c8 	ori	a1,t5,0x80c8
ca800874:	aca30000 	sw	v1,0(a1)
ca800878:	8cc7002c 	lw	a3,44(a2)
ca80087c:	35b980cc 	ori	t9,t5,0x80cc
ca800880:	af270000 	sw	a3,0(t9)
ca800884:	8cd80030 	lw	t8,48(a2)
ca800888:	35af80d0 	ori	t7,t5,0x80d0
ca80088c:	adf80000 	sw	t8,0(t7)
ca800890:	8cce0034 	lw	t6,52(a2)
ca800894:	35ac80d4 	ori	t4,t5,0x80d4
ca800898:	ad8e0000 	sw	t6,0(t4)
ca80089c:	8ccb0038 	lw	t3,56(a2)
ca8008a0:	35aa80d8 	ori	t2,t5,0x80d8
ca8008a4:	ad4b0000 	sw	t3,0(t2)
ca8008a8:	8cc9003c 	lw	t1,60(a2)
ca8008ac:	35a880dc 	ori	t0,t5,0x80dc
ca8008b0:	ad090000 	sw	t1,0(t0)
ca8008b4:	8cc20040 	lw	v0,64(a2)
ca8008b8:	35a480e0 	ori	a0,t5,0x80e0
ca8008bc:	ac820000 	sw	v0,0(a0)
ca8008c0:	8cc50044 	lw	a1,68(a2)
ca8008c4:	35a380e4 	ori	v1,t5,0x80e4
ca8008c8:	ac650000 	sw	a1,0(v1)
ca8008cc:	8cc70048 	lw	a3,72(a2)
ca8008d0:	35b981a0 	ori	t9,t5,0x81a0
ca8008d4:	af270000 	sw	a3,0(t9)
ca8008d8:	8cd8004c 	lw	t8,76(a2)
ca8008dc:	35af81a4 	ori	t7,t5,0x81a4
ca8008e0:	adf80000 	sw	t8,0(t7)
ca8008e4:	8cce0050 	lw	t6,80(a2)
ca8008e8:	35ac81a8 	ori	t4,t5,0x81a8
ca8008ec:	ad8e0000 	sw	t6,0(t4)
ca8008f0:	8ccb0054 	lw	t3,84(a2)
ca8008f4:	35aa81ac 	ori	t2,t5,0x81ac
ca8008f8:	ad4b0000 	sw	t3,0(t2)
ca8008fc:	8cc90058 	lw	t1,88(a2)
ca800900:	3c05b001 	lui	a1,0xb001
ca800904:	35a881b0 	ori	t0,t5,0x81b0
ca800908:	ad090000 	sw	t1,0(t0)
ca80090c:	34a70080 	ori	a3,a1,0x80
ca800910:	8ce40000 	lw	a0,0(a3)
ca800914:	3c02ca80 	lui	v0,0xca80
ca800918:	8c5910d4 	lw	t9,4308(v0)
ca80091c:	34834000 	ori	v1,a0,0x4000
ca800920:	34b80058 	ori	t8,a1,0x58
ca800924:	3c0fb002 	lui	t7,0xb002
ca800928:	ace30000 	sw	v1,0(a3)
ca80092c:	35e90004 	ori	t1,t7,0x4
ca800930:	af190000 	sw	t9,0(t8)
ca800934:	8d2e0000 	lw	t6,0(t1)
ca800938:	35a78014 	ori	a3,t5,0x8014
ca80093c:	afae0000 	sw	t6,0(sp)
ca800940:	8fac0000 	lw	t4,0(sp)
ca800944:	35a88018 	ori	t0,t5,0x8018
ca800948:	358b0010 	ori	t3,t4,0x10
ca80094c:	afab0000 	sw	t3,0(sp)
ca800950:	8faa0000 	lw	t2,0(sp)
ca800954:	24060006 	li	a2,6
ca800958:	2404ffff 	li	a0,-1
ca80095c:	ad2a0000 	sw	t2,0(t1)
ca800960:	ad060000 	sw	a2,0(t0)
ca800964:	ace40000 	sw	a0,0(a3)
ca800968:	240d0001 	li	t5,1
ca80096c:	3c06ca80 	lui	a2,0xca80
ca800970:	00001021 	move	v0,zero
ca800974:	27bd0008 	addiu	sp,sp,8
ca800978:	03e00008 	jr	ra
ca80097c:	accd1020 	sw	t5,4128(a2)

ca800980 <gpu_shutdown>:
ca800980:	03e00008 	jr	ra
ca800984:	00000000 	nop

ca800988 <gpu_get_busy_time>:
ca800988:	3c02ca80 	lui	v0,0xca80
ca80098c:	8c431168 	lw	v1,4456(v0)
ca800990:	10600002 	beqz	v1,0xca80099c
ca800994:	00001021 	move	v0,zero
ca800998:	8c620000 	lw	v0,0(v1)
ca80099c:	03e00008 	jr	ra
ca8009a0:	00000000 	nop

ca8009a4 <gpu_is_hw_idle>:
ca8009a4:	3c05b02f 	lui	a1,0xb02f
ca8009a8:	34a48000 	ori	a0,a1,0x8000
ca8009ac:	8c830004 	lw	v1,4(a0)
ca8009b0:	27bdfff8 	addiu	sp,sp,-8
ca8009b4:	afa30000 	sw	v1,0(sp)
ca8009b8:	8fa20000 	lw	v0,0(sp)
ca8009bc:	27bd0008 	addiu	sp,sp,8
ca8009c0:	03e00008 	jr	ra
ca8009c4:	7c420080 	ext	v0,v0,0x2,0x1
ca8009c8:	288400f1 	slti	a0,a0,241
ca8009cc:	14800007 	bnez	a0,0xca8009ec
ca8009d0:	3c07b001 	lui	a3,0xb001
ca8009d4:	3c05b001 	lui	a1,0xb001
ca8009d8:	24030001 	li	v1,1
ca8009dc:	34a20058 	ori	v0,a1,0x58
ca8009e0:	ac430000 	sw	v1,0(v0)
ca8009e4:	03e00008 	jr	ra
ca8009e8:	00000000 	nop
ca8009ec:	34e60058 	ori	a2,a3,0x58
ca8009f0:	acc00000 	sw	zero,0(a2)
ca8009f4:	03e00008 	jr	ra
ca8009f8:	00000000 	nop
ca8009fc:	8ca40000 	lw	a0,0(a1)
ca800a00:	8ca30004 	lw	v1,4(a1)
ca800a04:	8fa20010 	lw	v0,16(sp)
ca800a08:	0083001b 	divu	zero,a0,v1
ca800a0c:	006001f4 	teq	v1,zero,0x7
ca800a10:	24050001 	li	a1,1
ca800a14:	10450005 	beq	v0,a1,0xca800a2c
ca800a18:	00002012 	mflo	a0
ca800a1c:	10e50005 	beq	a3,a1,0xca800a34
ca800a20:	00000000 	nop
ca800a24:	03e00008 	jr	ra
ca800a28:	00000000 	nop
ca800a2c:	14e0fffd 	bnez	a3,0xca800a24
ca800a30:	00000000 	nop
ca800a34:	0aa00272 	j	0xca8009c8
ca800a38:	00000000 	nop

ca800a3c <gpu_module_init>:
ca800a3c:	3c05ca80 	lui	a1,0xca80
ca800a40:	3c06ca80 	lui	a2,0xca80
ca800a44:	27bdffd8 	addiu	sp,sp,-40
ca800a48:	2404001f 	li	a0,31
ca800a4c:	24a50db4 	addiu	a1,a1,3508
ca800a50:	24c61024 	addiu	a2,a2,4132
ca800a54:	afb1001c 	sw	s1,28(sp)
ca800a58:	afb00018 	sw	s0,24(sp)
ca800a5c:	afbf0020 	sw	ra,32(sp)
ca800a60:	0ea0031a 	jal	0xca800c68 <register_chrdev>
ca800a64:	3c10ca80 	lui	s0,0xca80
ca800a68:	3c04ca80 	lui	a0,0xca80
ca800a6c:	3c11ca80 	lui	s1,0xca80
ca800a70:	24840dc0 	addiu	a0,a0,3520
ca800a74:	04400029 	bltz	v0,0xca800b1c
ca800a78:	ae0210d0 	sw	v0,4304(s0)
ca800a7c:	0ea00320 	jal	0xca800c80 <driver_register>
ca800a80:	26241000 	addiu	a0,s1,4096
ca800a84:	3c03ca80 	lui	v1,0xca80
ca800a88:	24640de0 	addiu	a0,v1,3552
ca800a8c:	0440002b 	bltz	v0,0xca800b3c
ca800a90:	ae0210d0 	sw	v0,4304(s0)
ca800a94:	0ea00326 	jal	0xca800c98 <kernel_sym>
ca800a98:	00000000 	nop
ca800a9c:	3c0fca80 	lui	t7,0xca80
ca800aa0:	3c0eca80 	lui	t6,0xca80
ca800aa4:	25e509fc 	addiu	a1,t7,2556
ca800aa8:	25c60cb8 	addiu	a2,t6,3256
ca800aac:	0040f809 	jalr	v0
ca800ab0:	2404000c 	li	a0,12
ca800ab4:	3c0dca80 	lui	t5,0xca80
ca800ab8:	0ea00326 	jal	0xca800c98 <kernel_sym>
ca800abc:	25a40df4 	addiu	a0,t5,3572
ca800ac0:	3c0cca80 	lui	t4,0xca80
ca800ac4:	258b0988 	addiu	t3,t4,2440
ca800ac8:	3c0aca80 	lui	t2,0xca80
ca800acc:	3c09ca80 	lui	t1,0xca80
ca800ad0:	ac4b0000 	sw	t3,0(v0)
ca800ad4:	25270dfc 	addiu	a3,t1,3580
ca800ad8:	24040004 	li	a0,4
ca800adc:	3c08ca80 	lui	t0,0xca80
ca800ae0:	25450050 	addiu	a1,t2,80
ca800ae4:	00003021 	move	a2,zero
ca800ae8:	ad02116c 	sw	v0,4460(t0)
ca800aec:	0ea00314 	jal	0xca800c50 <request_irq>
ca800af0:	afa00010 	sw	zero,16(sp)
ca800af4:	00408021 	move	s0,v0
ca800af8:	3c07ca80 	lui	a3,0xca80
ca800afc:	24e40e04 	addiu	a0,a3,3588
ca800b00:	06000014 	bltz	s0,0xca800b54
ca800b04:	00001021 	move	v0,zero
ca800b08:	8fbf0020 	lw	ra,32(sp)
ca800b0c:	8fb1001c 	lw	s1,28(sp)
ca800b10:	8fb00018 	lw	s0,24(sp)
ca800b14:	03e00008 	jr	ra
ca800b18:	27bd0028 	addiu	sp,sp,40
ca800b1c:	0ea0032b 	jal	0xca800cac <printk>
ca800b20:	00000000 	nop
ca800b24:	8e0210d0 	lw	v0,4304(s0)
ca800b28:	8fbf0020 	lw	ra,32(sp)
ca800b2c:	8fb1001c 	lw	s1,28(sp)
ca800b30:	8fb00018 	lw	s0,24(sp)
ca800b34:	03e00008 	jr	ra
ca800b38:	27bd0028 	addiu	sp,sp,40
ca800b3c:	3c02ca80 	lui	v0,0xca80
ca800b40:	8e251000 	lw	a1,4096(s1)
ca800b44:	0ea0032b 	jal	0xca800cac <printk>
ca800b48:	24440e20 	addiu	a0,v0,3616
ca800b4c:	1000fff6 	b	0xca800b28
ca800b50:	8e0210d0 	lw	v0,4304(s0)
ca800b54:	0ea0032b 	jal	0xca800cac <printk>
ca800b58:	00000000 	nop
ca800b5c:	1000ffea 	b	0xca800b08
ca800b60:	02001021 	move	v0,s0

ca800b64 <gpu_module_exit>:
ca800b64:	3c06ca80 	lui	a2,0xca80
ca800b68:	27bdffe8 	addiu	sp,sp,-24
ca800b6c:	afbf0010 	sw	ra,16(sp)
ca800b70:	0ea0032b 	jal	0xca800cac <printk>
ca800b74:	24c40e3c 	addiu	a0,a2,3644
ca800b78:	3c04ca80 	lui	a0,0xca80
ca800b7c:	0ea00323 	jal	0xca800c8c <driver_unregister>
ca800b80:	24841000 	addiu	a0,a0,4096
ca800b84:	3c03ca80 	lui	v1,0xca80
ca800b88:	8c6210d0 	lw	v0,4304(v1)
ca800b8c:	3c05ca80 	lui	a1,0xca80
ca800b90:	24a50db4 	addiu	a1,a1,3508
ca800b94:	04400003 	bltz	v0,0xca800ba4
ca800b98:	2404001f 	li	a0,31
ca800b9c:	0ea0031d 	jal	0xca800c74 <unregister_chrdev>
ca800ba0:	00000000 	nop
ca800ba4:	3c0aca80 	lui	t2,0xca80
ca800ba8:	0ea00326 	jal	0xca800c98 <kernel_sym>
ca800bac:	25440e50 	addiu	a0,t2,3664
ca800bb0:	3c09ca80 	lui	t1,0xca80
ca800bb4:	25250cb8 	addiu	a1,t1,3256
ca800bb8:	0040f809 	jalr	v0
ca800bbc:	2404000c 	li	a0,12
ca800bc0:	3c08ca80 	lui	t0,0xca80
ca800bc4:	8d07116c 	lw	a3,4460(t0)
ca800bc8:	8fbf0010 	lw	ra,16(sp)
ca800bcc:	27bd0018 	addiu	sp,sp,24
ca800bd0:	03e00008 	jr	ra
ca800bd4:	ace00000 	sw	zero,0(a3)
ca800bd8:	3c030001 	lui	v1,0x1
ca800bdc:	3463001d 	ori	v1,v1,0x1d
ca800be0:	0000000c 	syscall	# syscall 0x0001001d OSSemCreate
ca800be4:	3c030001 	lui	v1,0x1
ca800be8:	3463001e 	ori	v1,v1,0x1e
ca800bec:	0000000c 	syscall	# syscall 0x0001001e OSSemDel
ca800bf0:	3c030001 	lui	v1,0x1
ca800bf4:	3463001f 	ori	v1,v1,0x1f
ca800bf8:	0000000c 	syscall	# syscall 0x0001001f OSSemPend
ca800bfc:	3c030001 	lui	v1,0x1
ca800c00:	34630020 	ori	v1,v1,0x20
ca800c04:	0000000c 	syscall	# syscall 0x00010020 OSSemPost
ca800c08:	3c030001 	lui	v1,0x1
ca800c0c:	34630032 	ori	v1,v1,0x32
ca800c10:	0000000c 	syscall	# syscall 0x00010032 printf
ca800c14:	3c030001 	lui	v1,0x1
ca800c18:	3463003c 	ori	v1,v1,0x3c
ca800c1c:	0000000c 	syscall	# syscall 0x0001003c kmalloc
ca800c20:	3c030001 	lui	v1,0x1
ca800c24:	3463003d 	ori	v1,v1,0x3d
ca800c28:	0000000c 	syscall	# syscall 0x0001003d kfree
ca800c2c:	3c030001 	lui	v1,0x1
ca800c30:	34630070 	ori	v1,v1,0x70
ca800c34:	0000000c 	syscall	# syscall 0x00010070 do_gettimeofday
ca800c38:	3c030002 	lui	v1,0x2
ca800c3c:	34630001 	ori	v1,v1,0x1
ca800c40:	0000000c 	syscall	# syscall 0x00020001 os_cpu_store_sr
ca800c44:	3c030002 	lui	v1,0x2
ca800c48:	34630014 	ori	v1,v1,0x14
ca800c4c:	0000000c 	syscall	# syscall 0x00020014 r4k_dma_cache_wback_inv
ca800c50:	3c030002 	lui	v1,0x2
ca800c54:	34630017 	ori	v1,v1,0x17
ca800c58:	0000000c 	syscall	# syscall 0x00020017 request_irq
ca800c5c:	3c030002 	lui	v1,0x2
ca800c60:	34630002 	ori	v1,v1,0x2
ca800c64:	0000000c 	syscall	# syscall 0x00020002 memcpy
ca800c68:	3c030002 	lui	v1,0x2
ca800c6c:	34630025 	ori	v1,v1,0x25
ca800c70:	0000000c 	syscall	# syscall 0x00020025 register_chrdev
ca800c74:	3c030002 	lui	v1,0x2
ca800c78:	34630026 	ori	v1,v1,0x26
ca800c7c:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev
ca800c80:	3c030002 	lui	v1,0x2
ca800c84:	34630032 	ori	v1,v1,0x32
ca800c88:	0000000c 	syscall	# syscall 0x00020032 driver_register
ca800c8c:	3c030002 	lui	v1,0x2
ca800c90:	34630033 	ori	v1,v1,0x33
ca800c94:	0000000c 	syscall	# syscall 0x00020033 driver_unregister
ca800c98:	3c030002 	lui	v1,0x2
ca800c9c:	3463003e 	ori	v1,v1,0x3e
ca800ca0:	0000000c 	syscall	# syscall 0x0002003e kernel_sym
ca800ca4:	3c030002 	lui	v1,0x2
ca800ca8:	0000000c 	syscall	# syscall 0x00020000 os_cpu_save_sr
ca800cac:	3c030002 	lui	v1,0x2
ca800cb0:	34630062 	ori	v1,v1,0x62
ca800cb4:	0000000c 	syscall	# syscall 0x00020062 printk
ca800cb8:	00757067 	.word	0x757067
ca800cbc:	6f727265 	.word	0x6f727265
ca800cc0:	203a2072 	addi	k0,at,8306
ca800cc4:	70736964 	.word	0x70736964
ca800cc8:	66756220 	.word	0x66756220
ca800ccc:	20726566 	addi	s2,v1,25958
ca800cd0:	65207369 	.word	0x65207369
ca800cd4:	7974706d 	.word	0x7974706d
ca800cd8:	00000a21 	.word	0xa21
ca800cdc:	72452d2d 	.word	0x72452d2d
ca800ce0:	3a726f72 	xori	s2,s3,0x6f72
ca800ce4:	20555047 	addi	s5,v0,20551
ca800ce8:	63657865 	.word	0x63657865
ca800cec:	20657475 	addi	a1,v1,29813
ca800cf0:	6f632061 	.word	0x6f632061
ca800cf4:	6e616d6d 	.word	0x6e616d6d
ca800cf8:	69772064 	.word	0x69772064
ca800cfc:	6c206874 	.word	0x6c206874
ca800d00:	74676e65 	jalx	0xc19db994
ca800d04:	657a2068 	.word	0x657a2068
ca800d08:	2d2d6f72 	sltiu	t5,t1,28530
ca800d0c:	0000000a 	movz	zero,zero,zero
ca800d10:	20555047 	addi	s5,v0,20551
ca800d14:	76697264 	jalx	0xc9a5c990
ca800d18:	68207265 	.word	0x68207265
ca800d1c:	62207361 	.word	0x62207361
ca800d20:	206e6565 	addi	t6,v1,25957
ca800d24:	6e65706f 	.word	0x6e65706f
ca800d28:	65622064 	.word	0x65622064
ca800d2c:	65726f66 	.word	0x65726f66
ca800d30:	00000a21 	.word	0xa21
ca800d34:	6c616d6b 	.word	0x6c616d6b
ca800d38:	20636f6c 	addi	v1,v1,28524
ca800d3c:	20757067 	addi	s5,v1,28775
ca800d40:	66667562 	.word	0x66667562
ca800d44:	66207265 	.word	0x66207265
ca800d48:	656c6961 	.word	0x656c6961
ca800d4c:	000a2164 	.word	0xa2164
ca800d50:	4e524157 	.word	0x4e524157
ca800d54:	3a474e49 	xori	a3,s2,0x4e49
ca800d58:	75706720 	jalx	0xc5c19c80
ca800d5c:	69726420 	.word	0x69726420
ca800d60:	20726576 	addi	s2,v1,25974
ca800d64:	6d6d6f63 	.word	0x6d6d6f63
ca800d68:	20646e61 	addi	a0,v1,28257
ca800d6c:	20746f6e 	addi	s4,v1,28526
ca800d70:	70707573 	.word	0x70707573
ca800d74:	6574726f 	.word	0x6574726f
ca800d78:	00000a64 	.word	0xa64
ca800d7c:	6f727265 	.word	0x6f727265
ca800d80:	203a2072 	addi	k0,at,8306
ca800d84:	70736964 	.word	0x70736964
ca800d88:	66756220 	.word	0x66756220
ca800d8c:	20726566 	addi	s2,v1,25958
ca800d90:	66207369 	.word	0x66207369
ca800d94:	216c6c75 	addi	t4,t3,27765
ca800d98:	0000000a 	movz	zero,zero,zero
ca800d9c:	64616572 	.word	0x64616572
ca800da0:	75622079 	jalx	0xc58881e4
ca800da4:	72652066 	.word	0x72652066
ca800da8:	0a726f72 	j	0xc9c9bdc8
ca800dac:	00000000 	nop
ca800db0:	000a7325 	.word	0xa7325
ca800db4:	5f757067 	.word	0x5f757067
ca800db8:	76697264 	jalx	0xc9a5c990
ca800dbc:	00007265 	.word	0x7265
ca800dc0:	69676572 	.word	0x69676572
ca800dc4:	72657473 	.word	0x72657473
ca800dc8:	75706720 	jalx	0xc5c19c80
ca800dcc:	69726420 	.word	0x69726420
ca800dd0:	20726576 	addi	s2,v1,25974
ca800dd4:	6c696166 	.word	0x6c696166
ca800dd8:	0a216465 	j	0xc8859194
ca800ddc:	00000000 	nop
ca800de0:	75716572 	jalx	0xc5c595c8
ca800de4:	5f747365 	.word	0x5f747365
ca800de8:	616b6c63 	.word	0x616b6c63
ca800dec:	73756a64 	.word	0x73756a64
ca800df0:	00000074 	teq	zero,zero,0x1
ca800df4:	32676572 	andi	a3,s3,0x6572
ca800df8:	00006d70 	tge	zero,zero,0x1b5
ca800dfc:	5f757067 	.word	0x5f757067
ca800e00:	00727369 	.word	0x727369
ca800e04:	69676572 	.word	0x69676572
ca800e08:	72657473 	.word	0x72657473
ca800e0c:	75706720 	jalx	0xc5c19c80
ca800e10:	71726920 	.word	0x71726920
ca800e14:	69616620 	.word	0x69616620
ca800e18:	2164656c 	addi	a0,t3,25964
ca800e1c:	0000000a 	movz	zero,zero,zero
ca800e20:	276e6163 	addiu	t6,k1,24931
ca800e24:	65722074 	.word	0x65722074
ca800e28:	74736967 	jalx	0xc1cda59c
ca800e2c:	64207265 	.word	0x64207265
ca800e30:	65766972 	.word	0x65766972
ca800e34:	73252072 	.word	0x73252072
ca800e38:	00000000 	nop
ca800e3c:	20757067 	addi	s5,v1,28775
ca800e40:	76697264 	jalx	0xc9a5c990
ca800e44:	65207265 	.word	0x65207265
ca800e48:	2e746978 	sltiu	s4,s3,27000
ca800e4c:	00000a20 	.word	0xa20
ca800e50:	65657266 	.word	0x65657266
ca800e54:	6b6c635f 	.word	0x6b6c635f
ca800e58:	756a6461 	jalx	0xc5a99184
ca800e5c:	Address 0xffffffffca800e5c is out of bounds.

