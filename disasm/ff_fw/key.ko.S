# key.ko
# sha256 34841ca6ebc13e07e018d392168b1ec2dd16398c8eccb4db26a704880d477d2b
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0xd4000d50
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         00003206  d4000000  d4000000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .data         0000005c  d4004000  d4004000  0000327c  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   2 .gnu.linkonce.this_module 0000008c  d400405c  d400405c  000032d8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   3 .bss          000001cc  d40040e8  d40040e8  00003364  2**2
#                   ALLOC
#   4 .reginfo      00000018  00000000  00000000  00003364  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   5 .pdr          00000bc0  00000000  00000000  0000337c  2**2
#                   CONTENTS, READONLY
#   6 .mdebug.abi32 00000000  00000000  00000000  00003f3c  2**0
#                   CONTENTS, READONLY
#   7 .debug_abbrev 00001242  00000000  00000000  00003f3c  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#   8 .debug_info   0000490b  00000000  00000000  0000517e  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#   9 .debug_line   00001815  00000000  00000000  00009a89  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  10 .comment      000002b0  00000000  00000000  0000b29e  2**0
#                   CONTENTS, READONLY
#  11 .debug_frame  000007a4  00000000  00000000  0000b550  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_pubnames 00000848  00000000  00000000  0000bcf4  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_aranges 00000160  00000000  00000000  0000c53c  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_ranges 00000160  00000000  00000000  0000c69c  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_str    00001352  00000000  00000000  0000c7fc  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS



Disassembly of section .text:

d4000000 <i2c_get_gpio>:
d4000000:	03e00008 	jr	ra
d4000004:	00000000 	nop

d4000008 <i2c_release_gpio>:
d4000008:	03e00008 	jr	ra
d400000c:	00000000 	nop

d4000010 <_wait_tcb>:
d4000010:	27bdffe0 	addiu	sp,sp,-32
d4000014:	afb10014 	sw	s1,20(sp)
d4000018:	afbf0018 	sw	ra,24(sp)
d400001c:	afb00010 	sw	s0,16(sp)
d4000020:	3c02d400 	lui	v0,0xd400
d4000024:	3c03d400 	lui	v1,0xd400
d4000028:	8c504004 	lw	s0,16388(v0)
d400002c:	2471429c 	addiu	s1,v1,17052
d4000030:	0d000a05 	jal	d4002814 <udelay>
d4000034:	24040001 	li	a0,1
d4000038:	8e25000c 	lw	a1,12(s1)
d400003c:	2610ffff 	addiu	s0,s0,-1
d4000040:	8ca80000 	lw	t0,0(a1)
d4000044:	0010202b 	sltu	a0,zero,s0
d4000048:	31020080 	andi	v0,t0,0x80
d400004c:	2c470001 	sltiu	a3,v0,1
d4000050:	00e43024 	and	a2,a3,a0
d4000054:	14c0fff6 	bnez	a2,d4000030 <_wait_tcb+0x20>
d4000058:	34490080 	ori	t1,v0,0x80
d400005c:	aca90000 	sw	t1,0(a1)
d4000060:	12000006 	beqz	s0,d400007c <_wait_tcb+0x6c>
d4000064:	00001021 	move	v0,zero
d4000068:	8fbf0018 	lw	ra,24(sp)
d400006c:	8fb10014 	lw	s1,20(sp)
d4000070:	8fb00010 	lw	s0,16(sp)
d4000074:	03e00008 	jr	ra
d4000078:	27bd0020 	addiu	sp,sp,32
d400007c:	3c0bd400 	lui	t3,0xd400
d4000080:	3c0ad400 	lui	t2,0xd400
d4000084:	3c05d400 	lui	a1,0xd400
d4000088:	25642b20 	addiu	a0,t3,11040
d400008c:	24a52b54 	addiu	a1,a1,11092
d4000090:	254728e0 	addiu	a3,t2,10464
d4000094:	0d0009ff 	jal	d40027fc <printf>
d4000098:	2406009e 	li	a2,158
d400009c:	1000fff2 	b	d4000068 <_wait_tcb+0x58>
d40000a0:	2402ffff 	li	v0,-1

d40000a4 <_wait_ack>:
d40000a4:	3c05d400 	lui	a1,0xd400
d40000a8:	8ca442a8 	lw	a0,17064(a1)
d40000ac:	8c820000 	lw	v0,0(a0)
d40000b0:	30430001 	andi	v1,v0,0x1
d40000b4:	2402ffff 	li	v0,-1
d40000b8:	03e00008 	jr	ra
d40000bc:	0003100b 	movn	v0,zero,v1

d40000c0 <i2c_change_clk_div>:
d40000c0:	3c06d400 	lui	a2,0xd400
d40000c4:	8cc542a4 	lw	a1,17060(a2)
d40000c8:	2c830002 	sltiu	v1,a0,2
d40000cc:	24020002 	li	v0,2
d40000d0:	0083100a 	movz	v0,a0,v1
d40000d4:	aca20000 	sw	v0,0(a1)
d40000d8:	03e00008 	jr	ra
d40000dc:	00000000 	nop

d40000e0 <i2c_reset>:
d40000e0:	27bdffe8 	addiu	sp,sp,-24
d40000e4:	3c04d400 	lui	a0,0xd400
d40000e8:	afbf0014 	sw	ra,20(sp)
d40000ec:	afb00010 	sw	s0,16(sp)
d40000f0:	2490429c 	addiu	s0,a0,17052
d40000f4:	8e050004 	lw	a1,4(s0)
d40000f8:	24040001 	li	a0,1
d40000fc:	aca00000 	sw	zero,0(a1)
d4000100:	0d000a05 	jal	d4002814 <udelay>
d4000104:	00000000 	nop
d4000108:	8e030004 	lw	v1,4(s0)
d400010c:	24020080 	li	v0,128
d4000110:	8fbf0014 	lw	ra,20(sp)
d4000114:	8fb00010 	lw	s0,16(sp)
d4000118:	ac620000 	sw	v0,0(v1)
d400011c:	24040001 	li	a0,1
d4000120:	09000a05 	j	d4002814 <udelay>
d4000124:	27bd0018 	addiu	sp,sp,24

d4000128 <i2c_start>:
d4000128:	27bdffe8 	addiu	sp,sp,-24
d400012c:	3c06d400 	lui	a2,0xd400
d4000130:	afbf0010 	sw	ra,16(sp)
d4000134:	24c2429c 	addiu	v0,a2,17052
d4000138:	8c450014 	lw	a1,20(v0)
d400013c:	24030086 	li	v1,134
d4000140:	aca40000 	sw	a0,0(a1)
d4000144:	8c440004 	lw	a0,4(v0)
d4000148:	ac830000 	sw	v1,0(a0)
d400014c:	0d000004 	jal	d4000010 <_wait_tcb>
d4000150:	00000000 	nop
d4000154:	10400003 	beqz	v0,d4000164 <i2c_start+0x3c>
d4000158:	8fbf0010 	lw	ra,16(sp)
d400015c:	03e00008 	jr	ra
d4000160:	27bd0018 	addiu	sp,sp,24
d4000164:	0d000029 	jal	d40000a4 <_wait_ack>
d4000168:	00000000 	nop
d400016c:	8fbf0010 	lw	ra,16(sp)
d4000170:	03e00008 	jr	ra
d4000174:	27bd0018 	addiu	sp,sp,24

d4000178 <i2c_restart>:
d4000178:	27bdffe8 	addiu	sp,sp,-24
d400017c:	3c06d400 	lui	a2,0xd400
d4000180:	afbf0010 	sw	ra,16(sp)
d4000184:	24c2429c 	addiu	v0,a2,17052
d4000188:	8c450014 	lw	a1,20(v0)
d400018c:	2403008e 	li	v1,142
d4000190:	aca40000 	sw	a0,0(a1)
d4000194:	8c440004 	lw	a0,4(v0)
d4000198:	ac830000 	sw	v1,0(a0)
d400019c:	0d000004 	jal	d4000010 <_wait_tcb>
d40001a0:	00000000 	nop
d40001a4:	10400003 	beqz	v0,d40001b4 <i2c_restart+0x3c>
d40001a8:	8fbf0010 	lw	ra,16(sp)
d40001ac:	03e00008 	jr	ra
d40001b0:	27bd0018 	addiu	sp,sp,24
d40001b4:	0d000029 	jal	d40000a4 <_wait_ack>
d40001b8:	00000000 	nop
d40001bc:	8fbf0010 	lw	ra,16(sp)
d40001c0:	03e00008 	jr	ra
d40001c4:	27bd0018 	addiu	sp,sp,24

d40001c8 <i2c_stop>:
d40001c8:	27bdffe0 	addiu	sp,sp,-32
d40001cc:	3c05d400 	lui	a1,0xd400
d40001d0:	afb20018 	sw	s2,24(sp)
d40001d4:	afbf001c 	sw	ra,28(sp)
d40001d8:	afb10014 	sw	s1,20(sp)
d40001dc:	afb00010 	sw	s0,16(sp)
d40001e0:	24b2429c 	addiu	s2,a1,17052
d40001e4:	8e440004 	lw	a0,4(s2)
d40001e8:	3c02d400 	lui	v0,0xd400
d40001ec:	2403008b 	li	v1,139
d40001f0:	8c504000 	lw	s0,16384(v0)
d40001f4:	ac830000 	sw	v1,0(a0)
d40001f8:	0d000a05 	jal	d4002814 <udelay>
d40001fc:	24040001 	li	a0,1
d4000200:	8e4a000c 	lw	t2,12(s2)
d4000204:	2610ffff 	addiu	s0,s0,-1
d4000208:	8d510000 	lw	s1,0(t2)
d400020c:	0010402b 	sltu	t0,zero,s0
d4000210:	32290010 	andi	t1,s1,0x10
d4000214:	2d270001 	sltiu	a3,t1,1
d4000218:	00e83024 	and	a2,a3,t0
d400021c:	14c0fff6 	bnez	a2,d40001f8 <i2c_stop+0x30>
d4000220:	00000000 	nop
d4000224:	1200000a 	beqz	s0,d4000250 <i2c_stop+0x88>
d4000228:	362f0010 	ori	t7,s1,0x10
d400022c:	8e4e000c 	lw	t6,12(s2)
d4000230:	8fbf001c 	lw	ra,28(sp)
d4000234:	8fb20018 	lw	s2,24(sp)
d4000238:	8fb10014 	lw	s1,20(sp)
d400023c:	8fb00010 	lw	s0,16(sp)
d4000240:	27bd0020 	addiu	sp,sp,32
d4000244:	adcf0000 	sw	t7,0(t6)
d4000248:	03e00008 	jr	ra
d400024c:	00000000 	nop
d4000250:	3c0dd400 	lui	t5,0xd400
d4000254:	3c0cd400 	lui	t4,0xd400
d4000258:	3c0bd400 	lui	t3,0xd400
d400025c:	25a42b60 	addiu	a0,t5,11104
d4000260:	25852b54 	addiu	a1,t4,11092
d4000264:	256728ec 	addiu	a3,t3,10476
d4000268:	0d0009ff 	jal	d40027fc <printf>
d400026c:	24060167 	li	a2,359
d4000270:	8e4e000c 	lw	t6,12(s2)
d4000274:	362f0010 	ori	t7,s1,0x10
d4000278:	8fbf001c 	lw	ra,28(sp)
d400027c:	8fb20018 	lw	s2,24(sp)
d4000280:	8fb10014 	lw	s1,20(sp)
d4000284:	8fb00010 	lw	s0,16(sp)
d4000288:	27bd0020 	addiu	sp,sp,32
d400028c:	adcf0000 	sw	t7,0(t6)
d4000290:	03e00008 	jr	ra
d4000294:	00000000 	nop

d4000298 <i2c_write_byte>:
d4000298:	27bdffe8 	addiu	sp,sp,-24
d400029c:	3c07d400 	lui	a3,0xd400
d40002a0:	afbf0010 	sw	ra,16(sp)
d40002a4:	24e2429c 	addiu	v0,a3,17052
d40002a8:	8c450014 	lw	a1,20(v0)
d40002ac:	308600ff 	andi	a2,a0,0xff
d40002b0:	aca60000 	sw	a2,0(a1)
d40002b4:	8c440004 	lw	a0,4(v0)
d40002b8:	24030082 	li	v1,130
d40002bc:	ac830000 	sw	v1,0(a0)
d40002c0:	0d000004 	jal	d4000010 <_wait_tcb>
d40002c4:	00000000 	nop
d40002c8:	10400003 	beqz	v0,d40002d8 <i2c_write_byte+0x40>
d40002cc:	8fbf0010 	lw	ra,16(sp)
d40002d0:	03e00008 	jr	ra
d40002d4:	27bd0018 	addiu	sp,sp,24
d40002d8:	0d000029 	jal	d40000a4 <_wait_ack>
d40002dc:	00000000 	nop
d40002e0:	8fbf0010 	lw	ra,16(sp)
d40002e4:	03e00008 	jr	ra
d40002e8:	27bd0018 	addiu	sp,sp,24

d40002ec <i2c_read_byte>:
d40002ec:	27bdffe0 	addiu	sp,sp,-32
d40002f0:	3c03d400 	lui	v1,0xd400
d40002f4:	24020001 	li	v0,1
d40002f8:	afb10014 	sw	s1,20(sp)
d40002fc:	afb00010 	sw	s0,16(sp)
d4000300:	afbf0018 	sw	ra,24(sp)
d4000304:	2470429c 	addiu	s0,v1,17052
d4000308:	10a20012 	beq	a1,v0,d4000354 <i2c_read_byte+0x68>
d400030c:	00808821 	move	s1,a0
d4000310:	8e030004 	lw	v1,4(s0)
d4000314:	24020083 	li	v0,131
d4000318:	ac620000 	sw	v0,0(v1)
d400031c:	0d000004 	jal	d4000010 <_wait_tcb>
d4000320:	00000000 	nop
d4000324:	0440000e 	bltz	v0,d4000360 <i2c_read_byte+0x74>
d4000328:	3c04d400 	lui	a0,0xd400
d400032c:	8e080014 	lw	t0,20(s0)
d4000330:	00002021 	move	a0,zero
d4000334:	8d060000 	lw	a2,0(t0)
d4000338:	a2260000 	sb	a2,0(s1)
d400033c:	8fbf0018 	lw	ra,24(sp)
d4000340:	8fb10014 	lw	s1,20(sp)
d4000344:	8fb00010 	lw	s0,16(sp)
d4000348:	00801021 	move	v0,a0
d400034c:	03e00008 	jr	ra
d4000350:	27bd0020 	addiu	sp,sp,32
d4000354:	8e030004 	lw	v1,4(s0)
d4000358:	1000ffef 	b	d4000318 <i2c_read_byte+0x2c>
d400035c:	24020082 	li	v0,130
d4000360:	3c05d400 	lui	a1,0xd400
d4000364:	3c07d400 	lui	a3,0xd400
d4000368:	24842b94 	addiu	a0,a0,11156
d400036c:	240601a7 	li	a2,423
d4000370:	24a52b54 	addiu	a1,a1,11092
d4000374:	0d0009ff 	jal	d40027fc <printf>
d4000378:	24e728f8 	addiu	a3,a3,10488
d400037c:	1000ffef 	b	d400033c <i2c_read_byte+0x50>
d4000380:	2404ffff 	li	a0,-1

d4000384 <i2c_puts>:
d4000384:	27bdffe0 	addiu	sp,sp,-32
d4000388:	afb10014 	sw	s1,20(sp)
d400038c:	afb00010 	sw	s0,16(sp)
d4000390:	afbf001c 	sw	ra,28(sp)
d4000394:	afb20018 	sw	s2,24(sp)
d4000398:	00c08021 	move	s0,a2
d400039c:	00a08821 	move	s1,a1
d40003a0:	10c00011 	beqz	a2,d40003e8 <i2c_puts+0x64>
d40003a4:	2402ffff 	li	v0,-1
d40003a8:	0d00004a 	jal	d4000128 <i2c_start>
d40003ac:	00000000 	nop
d40003b0:	04410008 	bgez	v0,d40003d4 <i2c_puts+0x50>
d40003b4:	00409021 	move	s2,v0
d40003b8:	1000001b 	b	d4000428 <i2c_puts+0xa4>
d40003bc:	3c04d400 	lui	a0,0xd400
d40003c0:	0d0000a6 	jal	d4000298 <i2c_write_byte>
d40003c4:	2610ffff 	addiu	s0,s0,-1
d40003c8:	00409021 	move	s2,v0
d40003cc:	0440000c 	bltz	v0,d4000400 <i2c_puts+0x7c>
d40003d0:	26310001 	addiu	s1,s1,1
d40003d4:	5e00fffa 	bgtzl	s0,d40003c0 <i2c_puts+0x3c>
d40003d8:	92240000 	lbu	a0,0(s1)
d40003dc:	0d000072 	jal	d40001c8 <i2c_stop>
d40003e0:	00000000 	nop
d40003e4:	02401021 	move	v0,s2
d40003e8:	8fbf001c 	lw	ra,28(sp)
d40003ec:	8fb20018 	lw	s2,24(sp)
d40003f0:	8fb10014 	lw	s1,20(sp)
d40003f4:	8fb00010 	lw	s0,16(sp)
d40003f8:	03e00008 	jr	ra
d40003fc:	27bd0020 	addiu	sp,sp,32
d4000400:	3c06d400 	lui	a2,0xd400
d4000404:	3c03d400 	lui	v1,0xd400
d4000408:	3c02d400 	lui	v0,0xd400
d400040c:	24c42c00 	addiu	a0,a2,11264
d4000410:	24652b54 	addiu	a1,v1,11092
d4000414:	24472908 	addiu	a3,v0,10504
d4000418:	0d0009ff 	jal	d40027fc <printf>
d400041c:	240601d1 	li	a2,465
d4000420:	1000ffee 	b	d40003dc <i2c_puts+0x58>
d4000424:	00000000 	nop
d4000428:	3c05d400 	lui	a1,0xd400
d400042c:	3c07d400 	lui	a3,0xd400
d4000430:	24842bc8 	addiu	a0,a0,11208
d4000434:	24a52b54 	addiu	a1,a1,11092
d4000438:	24e72908 	addiu	a3,a3,10504
d400043c:	0d0009ff 	jal	d40027fc <printf>
d4000440:	240601c6 	li	a2,454
d4000444:	1000ffe5 	b	d40003dc <i2c_puts+0x58>
d4000448:	00000000 	nop

d400044c <i2c_gets>:
d400044c:	27bdffd8 	addiu	sp,sp,-40
d4000450:	afb10014 	sw	s1,20(sp)
d4000454:	afb00010 	sw	s0,16(sp)
d4000458:	afbf0020 	sw	ra,32(sp)
d400045c:	afb3001c 	sw	s3,28(sp)
d4000460:	afb20018 	sw	s2,24(sp)
d4000464:	00c08021 	move	s0,a2
d4000468:	00a08821 	move	s1,a1
d400046c:	10c00016 	beqz	a2,d40004c8 <i2c_gets+0x7c>
d4000470:	2402ffff 	li	v0,-1
d4000474:	0d00004a 	jal	d4000128 <i2c_start>
d4000478:	00000000 	nop
d400047c:	04400023 	bltz	v0,d400050c <i2c_gets+0xc0>
d4000480:	00409021 	move	s2,v0
d4000484:	1a00000d 	blez	s0,d40004bc <i2c_gets+0x70>
d4000488:	24130001 	li	s3,1
d400048c:	02202021 	move	a0,s1
d4000490:	12130003 	beq	s0,s3,d40004a0 <i2c_gets+0x54>
d4000494:	00002821 	move	a1,zero
d4000498:	02202021 	move	a0,s1
d400049c:	24050001 	li	a1,1
d40004a0:	0d0000bb 	jal	d40002ec <i2c_read_byte>
d40004a4:	2610ffff 	addiu	s0,s0,-1
d40004a8:	00409021 	move	s2,v0
d40004ac:	0440000d 	bltz	v0,d40004e4 <i2c_gets+0x98>
d40004b0:	26310001 	addiu	s1,s1,1
d40004b4:	1e00fff6 	bgtz	s0,d4000490 <i2c_gets+0x44>
d40004b8:	02202021 	move	a0,s1
d40004bc:	0d000072 	jal	d40001c8 <i2c_stop>
d40004c0:	00000000 	nop
d40004c4:	02401021 	move	v0,s2
d40004c8:	8fbf0020 	lw	ra,32(sp)
d40004cc:	8fb3001c 	lw	s3,28(sp)
d40004d0:	8fb20018 	lw	s2,24(sp)
d40004d4:	8fb10014 	lw	s1,20(sp)
d40004d8:	8fb00010 	lw	s0,16(sp)
d40004dc:	03e00008 	jr	ra
d40004e0:	27bd0028 	addiu	sp,sp,40
d40004e4:	3c06d400 	lui	a2,0xd400
d40004e8:	3c03d400 	lui	v1,0xd400
d40004ec:	3c02d400 	lui	v0,0xd400
d40004f0:	24c42c38 	addiu	a0,a2,11320
d40004f4:	24652b54 	addiu	a1,v1,11092
d40004f8:	24472914 	addiu	a3,v0,10516
d40004fc:	0d0009ff 	jal	d40027fc <printf>
d4000500:	2406020c 	li	a2,524
d4000504:	1000ffed 	b	d40004bc <i2c_gets+0x70>
d4000508:	00000000 	nop
d400050c:	3c04d400 	lui	a0,0xd400
d4000510:	3c05d400 	lui	a1,0xd400
d4000514:	3c07d400 	lui	a3,0xd400
d4000518:	24842c70 	addiu	a0,a0,11376
d400051c:	24a52b54 	addiu	a1,a1,11092
d4000520:	24e72914 	addiu	a3,a3,10516
d4000524:	0d0009ff 	jal	d40027fc <printf>
d4000528:	240601f7 	li	a2,503
d400052c:	1000ffe3 	b	d40004bc <i2c_gets+0x70>
d4000530:	00000000 	nop

d4000534 <i2c_write_one_reg>:
d4000534:	27bdffe0 	addiu	sp,sp,-32
d4000538:	afb20018 	sw	s2,24(sp)
d400053c:	afb10014 	sw	s1,20(sp)
d4000540:	afb00010 	sw	s0,16(sp)
d4000544:	00c09021 	move	s2,a2
d4000548:	afbf001c 	sw	ra,28(sp)
d400054c:	0d00004a 	jal	d4000128 <i2c_start>
d4000550:	00a08021 	move	s0,a1
d4000554:	3c05d400 	lui	a1,0xd400
d4000558:	3c07d400 	lui	a3,0xd400
d400055c:	00408821 	move	s1,v0
d4000560:	320400ff 	andi	a0,s0,0xff
d4000564:	24a52b54 	addiu	a1,a1,11092
d4000568:	24e72920 	addiu	a3,a3,10528
d400056c:	0440002b 	bltz	v0,d400061c <i2c_write_one_reg+0xe8>
d4000570:	2406022d 	li	a2,557
d4000574:	0d0000a6 	jal	d4000298 <i2c_write_byte>
d4000578:	00000000 	nop
d400057c:	00408821 	move	s1,v0
d4000580:	3c06d400 	lui	a2,0xd400
d4000584:	3c03d400 	lui	v1,0xd400
d4000588:	3c02d400 	lui	v0,0xd400
d400058c:	24c42ca8 	addiu	a0,a2,11432
d4000590:	24652b54 	addiu	a1,v1,11092
d4000594:	24472920 	addiu	a3,v0,10528
d4000598:	06200022 	bltz	s1,d4000624 <i2c_write_one_reg+0xf0>
d400059c:	24060234 	li	a2,564
d40005a0:	0d0000a6 	jal	d4000298 <i2c_write_byte>
d40005a4:	92440001 	lbu	a0,1(s2)
d40005a8:	3c0ad400 	lui	t2,0xd400
d40005ac:	3c09d400 	lui	t1,0xd400
d40005b0:	3c08d400 	lui	t0,0xd400
d40005b4:	00408821 	move	s1,v0
d40005b8:	25442ce0 	addiu	a0,t2,11488
d40005bc:	25252b54 	addiu	a1,t1,11092
d40005c0:	25072920 	addiu	a3,t0,10528
d40005c4:	04400017 	bltz	v0,d4000624 <i2c_write_one_reg+0xf0>
d40005c8:	2406023b 	li	a2,571
d40005cc:	0d0000a6 	jal	d4000298 <i2c_write_byte>
d40005d0:	92440000 	lbu	a0,0(s2)
d40005d4:	3c0dd400 	lui	t5,0xd400
d40005d8:	3c0cd400 	lui	t4,0xd400
d40005dc:	3c0bd400 	lui	t3,0xd400
d40005e0:	00408821 	move	s1,v0
d40005e4:	25a42d18 	addiu	a0,t5,11544
d40005e8:	25852b54 	addiu	a1,t4,11092
d40005ec:	25672920 	addiu	a3,t3,10528
d40005f0:	0440000c 	bltz	v0,d4000624 <i2c_write_one_reg+0xf0>
d40005f4:	24060242 	li	a2,578
d40005f8:	0d000072 	jal	d40001c8 <i2c_stop>
d40005fc:	00000000 	nop
d4000600:	02201021 	move	v0,s1
d4000604:	8fbf001c 	lw	ra,28(sp)
d4000608:	8fb20018 	lw	s2,24(sp)
d400060c:	8fb10014 	lw	s1,20(sp)
d4000610:	8fb00010 	lw	s0,16(sp)
d4000614:	03e00008 	jr	ra
d4000618:	27bd0020 	addiu	sp,sp,32
d400061c:	3c04d400 	lui	a0,0xd400
d4000620:	24842d50 	addiu	a0,a0,11600
d4000624:	0d0009ff 	jal	d40027fc <printf>
d4000628:	00000000 	nop
d400062c:	0d000072 	jal	d40001c8 <i2c_stop>
d4000630:	00000000 	nop
d4000634:	02201021 	move	v0,s1
d4000638:	8fbf001c 	lw	ra,28(sp)
d400063c:	8fb20018 	lw	s2,24(sp)
d4000640:	8fb10014 	lw	s1,20(sp)
d4000644:	8fb00010 	lw	s0,16(sp)
d4000648:	03e00008 	jr	ra
d400064c:	27bd0020 	addiu	sp,sp,32

d4000650 <i2c_write_one_reg1>:
d4000650:	27bdffe0 	addiu	sp,sp,-32
d4000654:	afb20018 	sw	s2,24(sp)
d4000658:	afb10014 	sw	s1,20(sp)
d400065c:	afb00010 	sw	s0,16(sp)
d4000660:	00c09021 	move	s2,a2
d4000664:	afbf001c 	sw	ra,28(sp)
d4000668:	0d00004a 	jal	d4000128 <i2c_start>
d400066c:	00a08021 	move	s0,a1
d4000670:	3c05d400 	lui	a1,0xd400
d4000674:	3c07d400 	lui	a3,0xd400
d4000678:	00408821 	move	s1,v0
d400067c:	320400ff 	andi	a0,s0,0xff
d4000680:	24a52b54 	addiu	a1,a1,11092
d4000684:	24e72934 	addiu	a3,a3,10548
d4000688:	04400020 	bltz	v0,d400070c <i2c_write_one_reg1+0xbc>
d400068c:	24060253 	li	a2,595
d4000690:	0d0000a6 	jal	d4000298 <i2c_write_byte>
d4000694:	00000000 	nop
d4000698:	00408821 	move	s1,v0
d400069c:	3c06d400 	lui	a2,0xd400
d40006a0:	3c03d400 	lui	v1,0xd400
d40006a4:	3c02d400 	lui	v0,0xd400
d40006a8:	24c42ca8 	addiu	a0,a2,11432
d40006ac:	24652b54 	addiu	a1,v1,11092
d40006b0:	24472934 	addiu	a3,v0,10548
d40006b4:	06200017 	bltz	s1,d4000714 <i2c_write_one_reg1+0xc4>
d40006b8:	2406025a 	li	a2,602
d40006bc:	0d0000a6 	jal	d4000298 <i2c_write_byte>
d40006c0:	92440000 	lbu	a0,0(s2)
d40006c4:	3c0ad400 	lui	t2,0xd400
d40006c8:	3c09d400 	lui	t1,0xd400
d40006cc:	3c08d400 	lui	t0,0xd400
d40006d0:	00408821 	move	s1,v0
d40006d4:	25442d18 	addiu	a0,t2,11544
d40006d8:	25252b54 	addiu	a1,t1,11092
d40006dc:	25072934 	addiu	a3,t0,10548
d40006e0:	0440000c 	bltz	v0,d4000714 <i2c_write_one_reg1+0xc4>
d40006e4:	24060261 	li	a2,609
d40006e8:	0d000072 	jal	d40001c8 <i2c_stop>
d40006ec:	00000000 	nop
d40006f0:	02201021 	move	v0,s1
d40006f4:	8fbf001c 	lw	ra,28(sp)
d40006f8:	8fb20018 	lw	s2,24(sp)
d40006fc:	8fb10014 	lw	s1,20(sp)
d4000700:	8fb00010 	lw	s0,16(sp)
d4000704:	03e00008 	jr	ra
d4000708:	27bd0020 	addiu	sp,sp,32
d400070c:	3c04d400 	lui	a0,0xd400
d4000710:	24842d50 	addiu	a0,a0,11600
d4000714:	0d0009ff 	jal	d40027fc <printf>
d4000718:	00000000 	nop
d400071c:	0d000072 	jal	d40001c8 <i2c_stop>
d4000720:	00000000 	nop
d4000724:	02201021 	move	v0,s1
d4000728:	8fbf001c 	lw	ra,28(sp)
d400072c:	8fb20018 	lw	s2,24(sp)
d4000730:	8fb10014 	lw	s1,20(sp)
d4000734:	8fb00010 	lw	s0,16(sp)
d4000738:	03e00008 	jr	ra
d400073c:	27bd0020 	addiu	sp,sp,32

d4000740 <i2c_read_one_reg>:
d4000740:	27bdffd0 	addiu	sp,sp,-48
d4000744:	afb30024 	sw	s3,36(sp)
d4000748:	afb20020 	sw	s2,32(sp)
d400074c:	afb1001c 	sw	s1,28(sp)
d4000750:	afb00018 	sw	s0,24(sp)
d4000754:	afbf0028 	sw	ra,40(sp)
d4000758:	00a08821 	move	s1,a1
d400075c:	00c09821 	move	s3,a2
d4000760:	a3a00010 	sb	zero,16(sp)
d4000764:	0d00004a 	jal	d4000128 <i2c_start>
d4000768:	00809021 	move	s2,a0
d400076c:	04400021 	bltz	v0,d40007f4 <i2c_read_one_reg+0xb4>
d4000770:	00408021 	move	s0,v0
d4000774:	0d0000a6 	jal	d4000298 <i2c_write_byte>
d4000778:	322400ff 	andi	a0,s1,0xff
d400077c:	0440002f 	bltz	v0,d400083c <i2c_read_one_reg+0xfc>
d4000780:	00408021 	move	s0,v0
d4000784:	0d00005e 	jal	d4000178 <i2c_restart>
d4000788:	26440001 	addiu	a0,s2,1
d400078c:	04400035 	bltz	v0,d4000864 <i2c_read_one_reg+0x124>
d4000790:	00408021 	move	s0,v0
d4000794:	27a40010 	addiu	a0,sp,16
d4000798:	0d0000bb 	jal	d40002ec <i2c_read_byte>
d400079c:	24050001 	li	a1,1
d40007a0:	0440003a 	bltz	v0,d400088c <i2c_read_one_reg+0x14c>
d40007a4:	00408021 	move	s0,v0
d40007a8:	93ae0010 	lbu	t6,16(sp)
d40007ac:	27a40010 	addiu	a0,sp,16
d40007b0:	00002821 	move	a1,zero
d40007b4:	0d0000bb 	jal	d40002ec <i2c_read_byte>
d40007b8:	000e8a00 	sll	s1,t6,0x8
d40007bc:	0440003d 	bltz	v0,d40008b4 <i2c_read_one_reg+0x174>
d40007c0:	00408021 	move	s0,v0
d40007c4:	93b90010 	lbu	t9,16(sp)
d40007c8:	0239c021 	addu	t8,s1,t9
d40007cc:	0d000072 	jal	d40001c8 <i2c_stop>
d40007d0:	ae780000 	sw	t8,0(s3)
d40007d4:	02001021 	move	v0,s0
d40007d8:	8fbf0028 	lw	ra,40(sp)
d40007dc:	8fb30024 	lw	s3,36(sp)
d40007e0:	8fb20020 	lw	s2,32(sp)
d40007e4:	8fb1001c 	lw	s1,28(sp)
d40007e8:	8fb00018 	lw	s0,24(sp)
d40007ec:	03e00008 	jr	ra
d40007f0:	27bd0030 	addiu	sp,sp,48
d40007f4:	3c04d400 	lui	a0,0xd400
d40007f8:	3c05d400 	lui	a1,0xd400
d40007fc:	3c07d400 	lui	a3,0xd400
d4000800:	24842d50 	addiu	a0,a0,11600
d4000804:	24a52b54 	addiu	a1,a1,11092
d4000808:	24e72948 	addiu	a3,a3,10568
d400080c:	0d0009ff 	jal	d40027fc <printf>
d4000810:	240602cb 	li	a2,715
d4000814:	0d000072 	jal	d40001c8 <i2c_stop>
d4000818:	00000000 	nop
d400081c:	02001021 	move	v0,s0
d4000820:	8fbf0028 	lw	ra,40(sp)
d4000824:	8fb30024 	lw	s3,36(sp)
d4000828:	8fb20020 	lw	s2,32(sp)
d400082c:	8fb1001c 	lw	s1,28(sp)
d4000830:	8fb00018 	lw	s0,24(sp)
d4000834:	03e00008 	jr	ra
d4000838:	27bd0030 	addiu	sp,sp,48
d400083c:	3c06d400 	lui	a2,0xd400
d4000840:	3c03d400 	lui	v1,0xd400
d4000844:	3c02d400 	lui	v0,0xd400
d4000848:	24c42d84 	addiu	a0,a2,11652
d400084c:	24652b54 	addiu	a1,v1,11092
d4000850:	24472948 	addiu	a3,v0,10568
d4000854:	0d0009ff 	jal	d40027fc <printf>
d4000858:	240602d2 	li	a2,722
d400085c:	1000ffed 	b	d4000814 <i2c_read_one_reg+0xd4>
d4000860:	00000000 	nop
d4000864:	3c0ad400 	lui	t2,0xd400
d4000868:	3c09d400 	lui	t1,0xd400
d400086c:	3c08d400 	lui	t0,0xd400
d4000870:	25442db8 	addiu	a0,t2,11704
d4000874:	25252b54 	addiu	a1,t1,11092
d4000878:	25072948 	addiu	a3,t0,10568
d400087c:	0d0009ff 	jal	d40027fc <printf>
d4000880:	240602d9 	li	a2,729
d4000884:	1000ffe3 	b	d4000814 <i2c_read_one_reg+0xd4>
d4000888:	00000000 	nop
d400088c:	3c0dd400 	lui	t5,0xd400
d4000890:	3c0cd400 	lui	t4,0xd400
d4000894:	3c0bd400 	lui	t3,0xd400
d4000898:	25a42df0 	addiu	a0,t5,11760
d400089c:	25852b54 	addiu	a1,t4,11092
d40008a0:	25672948 	addiu	a3,t3,10568
d40008a4:	0d0009ff 	jal	d40027fc <printf>
d40008a8:	240602e0 	li	a2,736
d40008ac:	1000ffd9 	b	d4000814 <i2c_read_one_reg+0xd4>
d40008b0:	00000000 	nop
d40008b4:	3c12d400 	lui	s2,0xd400
d40008b8:	3c11d400 	lui	s1,0xd400
d40008bc:	3c0fd400 	lui	t7,0xd400
d40008c0:	26442df0 	addiu	a0,s2,11760
d40008c4:	26252b54 	addiu	a1,s1,11092
d40008c8:	25e72948 	addiu	a3,t7,10568
d40008cc:	0d0009ff 	jal	d40027fc <printf>
d40008d0:	240602e8 	li	a2,744
d40008d4:	1000ffcf 	b	d4000814 <i2c_read_one_reg+0xd4>
d40008d8:	00000000 	nop

d40008dc <i2c_init>:
d40008dc:	27bdffe0 	addiu	sp,sp,-32
d40008e0:	afb20018 	sw	s2,24(sp)
d40008e4:	afb10014 	sw	s1,20(sp)
d40008e8:	00809021 	move	s2,a0
d40008ec:	00a08821 	move	s1,a1
d40008f0:	24040017 	li	a0,23
d40008f4:	24050001 	li	a1,1
d40008f8:	00003021 	move	a2,zero
d40008fc:	afb00010 	sw	s0,16(sp)
d4000900:	afbf001c 	sw	ra,28(sp)
d4000904:	0d000a29 	jal	d40028a4 <multip_get_pinowner>
d4000908:	00003821 	move	a3,zero
d400090c:	14400051 	bnez	v0,d4000a54 <i2c_init+0x178>
d4000910:	00408021 	move	s0,v0
d4000914:	24100064 	li	s0,100
d4000918:	24040017 	li	a0,23
d400091c:	0d000a2f 	jal	d40028bc <enable_module_clk>
d4000920:	0231800b 	movn	s0,s1,s1
d4000924:	16400047 	bnez	s2,d4000a44 <i2c_init+0x168>
d4000928:	24020001 	li	v0,1
d400092c:	3c09b018 	lui	t1,0xb018
d4000930:	3c0cd400 	lui	t4,0xd400
d4000934:	2591429c 	addiu	s1,t4,17052
d4000938:	35270010 	ori	a3,t1,0x10
d400093c:	353f0004 	ori	ra,t1,0x4
d4000940:	35390008 	ori	t9,t1,0x8
d4000944:	3538000c 	ori	t8,t1,0xc
d4000948:	ae270014 	sw	a3,20(s1)
d400094c:	ae3f0008 	sw	ra,8(s1)
d4000950:	ae39000c 	sw	t9,12(s1)
d4000954:	ae380010 	sw	t8,16(s1)
d4000958:	ae290004 	sw	t1,4(s1)
d400095c:	0d000038 	jal	d40000e0 <i2c_reset>
d4000960:	ad92429c 	sw	s2,17052(t4)
d4000964:	240c03e8 	li	t4,1000
d4000968:	0190001b 	divu	zero,t4,s0
d400096c:	020001f4 	teq	s0,zero,0x7
d4000970:	3c0fb001 	lui	t7,0xb001
d4000974:	35ee0010 	ori	t6,t7,0x10
d4000978:	8deb0000 	lw	t3,0(t7)
d400097c:	8dcd0000 	lw	t5,0(t6)
d4000980:	8dc30000 	lw	v1,0(t6)
d4000984:	8dc80000 	lw	t0,0(t6)
d4000988:	7daa0900 	ext	t2,t5,0x4,0x2
d400098c:	7c620980 	ext	v0,v1,0x6,0x2
d4000990:	3166007f 	andi	a2,t3,0x7f
d4000994:	7d051a00 	ext	a1,t0,0x8,0x4
d4000998:	254b0001 	addiu	t3,t2,1
d400099c:	244a0001 	addiu	t2,v0,1
d40009a0:	24b80001 	addiu	t8,a1,1
d40009a4:	00062040 	sll	a0,a2,0x1
d40009a8:	000bf82b 	sltu	ra,zero,t3
d40009ac:	000a382b 	sltu	a3,zero,t2
d40009b0:	00864821 	addu	t1,a0,a2
d40009b4:	2f190002 	sltiu	t9,t8,2
d40009b8:	24060002 	li	a2,2
d40009bc:	3c0ed400 	lui	t6,0xd400
d40009c0:	3c03d400 	lui	v1,0xd400
d40009c4:	03e74024 	and	t0,ra,a3
d40009c8:	00092840 	sll	a1,t1,0x1
d40009cc:	0319300a 	movz	a2,t8,t9
d40009d0:	00004821 	move	t1,zero
d40009d4:	00009012 	mflo	s2
d40009d8:	001268c0 	sll	t5,s2,0x3
d40009dc:	01b28821 	addu	s1,t5,s2
d40009e0:	00117880 	sll	t7,s1,0x2
d40009e4:	adcf4004 	sw	t7,16388(t6)
d40009e8:	11000006 	beqz	t0,d4000a04 <i2c_init+0x128>
d40009ec:	ac6d4000 	sw	t5,16384(v1)
d40009f0:	716a2002 	mul	a0,t3,t2
d40009f4:	70869002 	mul	s2,a0,a2
d40009f8:	00b2001b 	divu	zero,a1,s2
d40009fc:	024001f4 	teq	s2,zero,0x7
d4000a00:	00004812 	mflo	t1
d4000a04:	712c1002 	mul	v0,t1,t4
d4000a08:	00504021 	addu	t0,v0,s0
d4000a0c:	2505ffff 	addiu	a1,t0,-1
d4000a10:	00b0001b 	divu	zero,a1,s0
d4000a14:	020001f4 	teq	s0,zero,0x7
d4000a18:	00003012 	mflo	a2
d4000a1c:	24d0000f 	addiu	s0,a2,15
d4000a20:	0d000030 	jal	d40000c0 <i2c_change_clk_div>
d4000a24:	00102102 	srl	a0,s0,0x4
d4000a28:	00001021 	move	v0,zero
d4000a2c:	8fbf001c 	lw	ra,28(sp)
d4000a30:	8fb20018 	lw	s2,24(sp)
d4000a34:	8fb10014 	lw	s1,20(sp)
d4000a38:	8fb00010 	lw	s0,16(sp)
d4000a3c:	03e00008 	jr	ra
d4000a40:	27bd0020 	addiu	sp,sp,32
d4000a44:	1242ffba 	beq	s2,v0,d4000930 <i2c_init+0x54>
d4000a48:	3c09b018 	lui	t1,0xb018
d4000a4c:	1000fff7 	b	d4000a2c <i2c_init+0x150>
d4000a50:	2402ffff 	li	v0,-1
d4000a54:	3c04d400 	lui	a0,0xd400
d4000a58:	3c05d400 	lui	a1,0xd400
d4000a5c:	3c07d400 	lui	a3,0xd400
d4000a60:	24842e24 	addiu	a0,a0,11812
d4000a64:	24a52b54 	addiu	a1,a1,11092
d4000a68:	24e7295c 	addiu	a3,a3,10588
d4000a6c:	0d0009ff 	jal	d40027fc <printf>
d4000a70:	24060308 	li	a2,776
d4000a74:	02001021 	move	v0,s0
d4000a78:	8fbf001c 	lw	ra,28(sp)
d4000a7c:	8fb20018 	lw	s2,24(sp)
d4000a80:	8fb10014 	lw	s1,20(sp)
d4000a84:	8fb00010 	lw	s0,16(sp)
d4000a88:	03e00008 	jr	ra
d4000a8c:	27bd0020 	addiu	sp,sp,32

d4000a90 <i2c_exit>:
d4000a90:	27bdffe8 	addiu	sp,sp,-24
d4000a94:	3c03d400 	lui	v1,0xd400
d4000a98:	afbf0010 	sw	ra,16(sp)
d4000a9c:	8c66429c 	lw	a2,17052(v1)
d4000aa0:	2465429c 	addiu	a1,v1,17052
d4000aa4:	2cc20002 	sltiu	v0,a2,2
d4000aa8:	24040017 	li	a0,23
d4000aac:	10400009 	beqz	v0,d4000ad4 <i2c_exit+0x44>
d4000ab0:	2403ffff 	li	v1,-1
d4000ab4:	8ca70004 	lw	a3,4(a1)
d4000ab8:	ace00000 	sw	zero,0(a3)
d4000abc:	0d000a32 	jal	d40028c8 <disable_module_clk>
d4000ac0:	00000000 	nop
d4000ac4:	24040017 	li	a0,23
d4000ac8:	0d000a2c 	jal	d40028b0 <multip_release_pinowner>
d4000acc:	24050001 	li	a1,1
d4000ad0:	00001821 	move	v1,zero
d4000ad4:	8fbf0010 	lw	ra,16(sp)
d4000ad8:	00601021 	move	v0,v1
d4000adc:	03e00008 	jr	ra
d4000ae0:	27bd0018 	addiu	sp,sp,24

d4000ae4 <i2c_read_one_reg1>:
d4000ae4:	27bdffd0 	addiu	sp,sp,-48
d4000ae8:	afb40028 	sw	s4,40(sp)
d4000aec:	afb30024 	sw	s3,36(sp)
d4000af0:	afb20020 	sw	s2,32(sp)
d4000af4:	afb1001c 	sw	s1,28(sp)
d4000af8:	afb00018 	sw	s0,24(sp)
d4000afc:	00c0a021 	move	s4,a2
d4000b00:	00a09821 	move	s3,a1
d4000b04:	00809021 	move	s2,a0
d4000b08:	afbf002c 	sw	ra,44(sp)
d4000b0c:	0d00004a 	jal	d4000128 <i2c_start>
d4000b10:	a3a00010 	sb	zero,16(sp)
d4000b14:	00408021 	move	s0,v0
d4000b18:	3c02d400 	lui	v0,0xd400
d4000b1c:	24512b54 	addiu	s1,v0,11092
d4000b20:	3c04d400 	lui	a0,0xd400
d4000b24:	3c07d400 	lui	a3,0xd400
d4000b28:	24842e60 	addiu	a0,a0,11872
d4000b2c:	24e72968 	addiu	a3,a3,10600
d4000b30:	02202821 	move	a1,s1
d4000b34:	0600003c 	bltz	s0,d4000c28 <i2c_read_one_reg1+0x144>
d4000b38:	24060281 	li	a2,641
d4000b3c:	0d0000a6 	jal	d4000298 <i2c_write_byte>
d4000b40:	326400ff 	andi	a0,s3,0xff
d4000b44:	3c09d400 	lui	t1,0xd400
d4000b48:	3c06d400 	lui	a2,0xd400
d4000b4c:	25312b54 	addiu	s1,t1,11092
d4000b50:	3c08d400 	lui	t0,0xd400
d4000b54:	24c72968 	addiu	a3,a2,10600
d4000b58:	00408021 	move	s0,v0
d4000b5c:	25042e8c 	addiu	a0,t0,11916
d4000b60:	02202821 	move	a1,s1
d4000b64:	0440004e 	bltz	v0,d4000ca0 <i2c_read_one_reg1+0x1bc>
d4000b68:	24060289 	li	a2,649
d4000b6c:	0d00005e 	jal	d4000178 <i2c_restart>
d4000b70:	26440001 	addiu	a0,s2,1
d4000b74:	3c0ed400 	lui	t6,0xd400
d4000b78:	25d12b54 	addiu	s1,t6,11092
d4000b7c:	3c0dd400 	lui	t5,0xd400
d4000b80:	3c0cd400 	lui	t4,0xd400
d4000b84:	00408021 	move	s0,v0
d4000b88:	25a42eb8 	addiu	a0,t5,11960
d4000b8c:	25872968 	addiu	a3,t4,10600
d4000b90:	02202821 	move	a1,s1
d4000b94:	0440004d 	bltz	v0,d4000ccc <i2c_read_one_reg1+0x1e8>
d4000b98:	24060291 	li	a2,657
d4000b9c:	27a40010 	addiu	a0,sp,16
d4000ba0:	0d0000bb 	jal	d40002ec <i2c_read_byte>
d4000ba4:	00002821 	move	a1,zero
d4000ba8:	3c1fd400 	lui	ra,0xd400
d4000bac:	27f12b54 	addiu	s1,ra,11092
d4000bb0:	3c19d400 	lui	t9,0xd400
d4000bb4:	3c18d400 	lui	t8,0xd400
d4000bb8:	00408021 	move	s0,v0
d4000bbc:	27242ee4 	addiu	a0,t9,12004
d4000bc0:	27072968 	addiu	a3,t8,10600
d4000bc4:	02202821 	move	a1,s1
d4000bc8:	0440004a 	bltz	v0,d4000cf4 <i2c_read_one_reg1+0x210>
d4000bcc:	24060299 	li	a2,665
d4000bd0:	93a40010 	lbu	a0,16(sp)
d4000bd4:	0d000072 	jal	d40001c8 <i2c_stop>
d4000bd8:	a2840000 	sb	a0,0(s4)
d4000bdc:	0d0002a4 	jal	d4000a90 <i2c_exit>
d4000be0:	00000000 	nop
d4000be4:	92850000 	lbu	a1,0(s4)
d4000be8:	3c02d400 	lui	v0,0xd400
d4000bec:	24442f10 	addiu	a0,v0,12048
d4000bf0:	0d0009ff 	jal	d40027fc <printf>
d4000bf4:	3c14d400 	lui	s4,0xd400
d4000bf8:	26842f24 	addiu	a0,s4,12068
d4000bfc:	0d0009ff 	jal	d40027fc <printf>
d4000c00:	02602821 	move	a1,s3
d4000c04:	02001021 	move	v0,s0
d4000c08:	8fbf002c 	lw	ra,44(sp)
d4000c0c:	8fb40028 	lw	s4,40(sp)
d4000c10:	8fb30024 	lw	s3,36(sp)
d4000c14:	8fb20020 	lw	s2,32(sp)
d4000c18:	8fb1001c 	lw	s1,28(sp)
d4000c1c:	8fb00018 	lw	s0,24(sp)
d4000c20:	03e00008 	jr	ra
d4000c24:	27bd0030 	addiu	sp,sp,48
d4000c28:	0d0009ff 	jal	d40027fc <printf>
d4000c2c:	00000000 	nop
d4000c30:	3c05d400 	lui	a1,0xd400
d4000c34:	3c03d400 	lui	v1,0xd400
d4000c38:	24a42d50 	addiu	a0,a1,11600
d4000c3c:	2467297c 	addiu	a3,v1,10620
d4000c40:	02202821 	move	a1,s1
d4000c44:	0d0009ff 	jal	d40027fc <printf>
d4000c48:	24060282 	li	a2,642
d4000c4c:	0d000072 	jal	d40001c8 <i2c_stop>
d4000c50:	00000000 	nop
d4000c54:	0d0002a4 	jal	d4000a90 <i2c_exit>
d4000c58:	00000000 	nop
d4000c5c:	92850000 	lbu	a1,0(s4)
d4000c60:	3c02d400 	lui	v0,0xd400
d4000c64:	24442f10 	addiu	a0,v0,12048
d4000c68:	0d0009ff 	jal	d40027fc <printf>
d4000c6c:	3c14d400 	lui	s4,0xd400
d4000c70:	26842f24 	addiu	a0,s4,12068
d4000c74:	0d0009ff 	jal	d40027fc <printf>
d4000c78:	02602821 	move	a1,s3
d4000c7c:	02001021 	move	v0,s0
d4000c80:	8fbf002c 	lw	ra,44(sp)
d4000c84:	8fb40028 	lw	s4,40(sp)
d4000c88:	8fb30024 	lw	s3,36(sp)
d4000c8c:	8fb20020 	lw	s2,32(sp)
d4000c90:	8fb1001c 	lw	s1,28(sp)
d4000c94:	8fb00018 	lw	s0,24(sp)
d4000c98:	03e00008 	jr	ra
d4000c9c:	27bd0030 	addiu	sp,sp,48
d4000ca0:	0d0009ff 	jal	d40027fc <printf>
d4000ca4:	00000000 	nop
d4000ca8:	3c0bd400 	lui	t3,0xd400
d4000cac:	3c0ad400 	lui	t2,0xd400
d4000cb0:	25642d84 	addiu	a0,t3,11652
d4000cb4:	02202821 	move	a1,s1
d4000cb8:	2547297c 	addiu	a3,t2,10620
d4000cbc:	0d0009ff 	jal	d40027fc <printf>
d4000cc0:	2406028a 	li	a2,650
d4000cc4:	1000ffe1 	b	d4000c4c <i2c_read_one_reg1+0x168>
d4000cc8:	00000000 	nop
d4000ccc:	0d0009ff 	jal	d40027fc <printf>
d4000cd0:	3c12d400 	lui	s2,0xd400
d4000cd4:	3c0fd400 	lui	t7,0xd400
d4000cd8:	26442db8 	addiu	a0,s2,11704
d4000cdc:	02202821 	move	a1,s1
d4000ce0:	25e7297c 	addiu	a3,t7,10620
d4000ce4:	0d0009ff 	jal	d40027fc <printf>
d4000ce8:	24060292 	li	a2,658
d4000cec:	1000ffd7 	b	d4000c4c <i2c_read_one_reg1+0x168>
d4000cf0:	00000000 	nop
d4000cf4:	0d0009ff 	jal	d40027fc <printf>
d4000cf8:	00000000 	nop
d4000cfc:	3c07d400 	lui	a3,0xd400
d4000d00:	02202821 	move	a1,s1
d4000d04:	3c11d400 	lui	s1,0xd400
d4000d08:	24e42df0 	addiu	a0,a3,11760
d4000d0c:	2406029a 	li	a2,666
d4000d10:	0d0009ff 	jal	d40027fc <printf>
d4000d14:	2627297c 	addiu	a3,s1,10620
d4000d18:	1000ffcc 	b	d4000c4c <i2c_read_one_reg1+0x168>
d4000d1c:	00000000 	nop

d4000d20 <key_read>:
d4000d20:	00a02021 	move	a0,a1
d4000d24:	0900068e 	j	d4001a38 <key_read_inner>
d4000d28:	00c02821 	move	a1,a2

d4000d2c <key_write>:
d4000d2c:	09000722 	j	d4001c88 <key_write_inner>
d4000d30:	00000000 	nop

d4000d34 <key_ioctl>:
d4000d34:	00c02021 	move	a0,a2
d4000d38:	09000724 	j	d4001c90 <key_ioctl_inner>
d4000d3c:	00e02821 	move	a1,a3

d4000d40 <key_open>:
d4000d40:	0900074b 	j	d4001d2c <key_open_inner>
d4000d44:	00000000 	nop

d4000d48 <key_release>:
d4000d48:	090007a0 	j	d4001e80 <key_release_inner>
d4000d4c:	00000000 	nop

d4000d50 <init_module>:
d4000d50:	3c02d400 	lui	v0,0xd400
d4000d54:	3c06d400 	lui	a2,0xd400
d4000d58:	27bdffd8 	addiu	sp,sp,-40
d4000d5c:	24452f38 	addiu	a1,v0,12088
d4000d60:	24c64028 	addiu	a2,a2,16424
d4000d64:	240400e8 	li	a0,232
d4000d68:	afb1001c 	sw	s1,28(sp)
d4000d6c:	afb00018 	sw	s0,24(sp)
d4000d70:	afbf0020 	sw	ra,32(sp)
d4000d74:	0d000a11 	jal	d4002844 <register_chrdev>
d4000d78:	3c11d400 	lui	s1,0xd400
d4000d7c:	3c05d400 	lui	a1,0xd400
d4000d80:	3c07d400 	lui	a3,0xd400
d4000d84:	00408021 	move	s0,v0
d4000d88:	26244008 	addiu	a0,s1,16392
d4000d8c:	24a52f3c 	addiu	a1,a1,12092
d4000d90:	24e72990 	addiu	a3,a3,10640
d4000d94:	04400012 	bltz	v0,d4000de0 <init_module+0x90>
d4000d98:	240600fa 	li	a2,250
d4000d9c:	0d000a17 	jal	d400285c <driver_register>
d4000da0:	00000000 	nop
d4000da4:	00408021 	move	s0,v0
d4000da8:	3c09d400 	lui	t1,0xd400
d4000dac:	3c08d400 	lui	t0,0xd400
d4000db0:	3c03d400 	lui	v1,0xd400
d4000db4:	25242f48 	addiu	a0,t1,12104
d4000db8:	25052f3c 	addiu	a1,t0,12092
d4000dbc:	24672990 	addiu	a3,v1,10640
d4000dc0:	24060100 	li	a2,256
d4000dc4:	06000011 	bltz	s0,d4000e0c <init_module+0xbc>
d4000dc8:	00001021 	move	v0,zero
d4000dcc:	8fbf0020 	lw	ra,32(sp)
d4000dd0:	8fb1001c 	lw	s1,28(sp)
d4000dd4:	8fb00018 	lw	s0,24(sp)
d4000dd8:	03e00008 	jr	ra
d4000ddc:	27bd0028 	addiu	sp,sp,40
d4000de0:	3c04d400 	lui	a0,0xd400
d4000de4:	240200e8 	li	v0,232
d4000de8:	24842f7c 	addiu	a0,a0,12156
d4000dec:	0d0009ff 	jal	d40027fc <printf>
d4000df0:	afa20010 	sw	v0,16(sp)
d4000df4:	02001021 	move	v0,s0
d4000df8:	8fbf0020 	lw	ra,32(sp)
d4000dfc:	8fb1001c 	lw	s1,28(sp)
d4000e00:	8fb00018 	lw	s0,24(sp)
d4000e04:	03e00008 	jr	ra
d4000e08:	27bd0028 	addiu	sp,sp,40
d4000e0c:	8e224008 	lw	v0,16392(s1)
d4000e10:	0d0009ff 	jal	d40027fc <printf>
d4000e14:	afa20010 	sw	v0,16(sp)
d4000e18:	1000fff7 	b	d4000df8 <init_module+0xa8>
d4000e1c:	02001021 	move	v0,s0

d4000e20 <cleanup_module>:
d4000e20:	3c04d400 	lui	a0,0xd400
d4000e24:	27bdffe8 	addiu	sp,sp,-24
d4000e28:	afbf0010 	sw	ra,16(sp)
d4000e2c:	0d000a1a 	jal	d4002868 <driver_unregister>
d4000e30:	24844008 	addiu	a0,a0,16392
d4000e34:	3c05d400 	lui	a1,0xd400
d4000e38:	8fbf0010 	lw	ra,16(sp)
d4000e3c:	24a52f38 	addiu	a1,a1,12088
d4000e40:	240400e8 	li	a0,232
d4000e44:	09000a14 	j	d4002850 <unregister_chrdev>
d4000e48:	27bd0018 	addiu	sp,sp,24

d4000e4c <key_suspend>:
d4000e4c:	27bdffe8 	addiu	sp,sp,-24
d4000e50:	afbf0010 	sw	ra,16(sp)
d4000e54:	0d00048e 	jal	d4001238 <key_onoff_exit>
d4000e58:	00000000 	nop
d4000e5c:	0d00050b 	jal	d400142c <key_scan_matrix_exit>
d4000e60:	00000000 	nop
d4000e64:	0d0003ce 	jal	d4000f38 <key_adc_exit>
d4000e68:	00000000 	nop
d4000e6c:	0d000565 	jal	d4001594 <key_single_gpio_exit>
d4000e70:	00000000 	nop
d4000e74:	0d00040e 	jal	d4001038 <key_gpio_matrix_exit>
d4000e78:	00000000 	nop
d4000e7c:	0d000480 	jal	d4001200 <key_ir_exit>
d4000e80:	00000000 	nop
d4000e84:	8fbf0010 	lw	ra,16(sp)
d4000e88:	00001021 	move	v0,zero
d4000e8c:	03e00008 	jr	ra
d4000e90:	27bd0018 	addiu	sp,sp,24

d4000e94 <key_resume>:
d4000e94:	27bdffe8 	addiu	sp,sp,-24
d4000e98:	afbf0010 	sw	ra,16(sp)
d4000e9c:	0d000484 	jal	d4001210 <key_onoff_init>
d4000ea0:	00000000 	nop
d4000ea4:	0d0004f6 	jal	d40013d8 <key_scan_matrix_init>
d4000ea8:	00000000 	nop
d4000eac:	0d0003c6 	jal	d4000f18 <key_adc_init>
d4000eb0:	00000000 	nop
d4000eb4:	0d000563 	jal	d400158c <key_single_gpio_init>
d4000eb8:	00000000 	nop
d4000ebc:	0d00040c 	jal	d4001030 <key_gpio_matrix_init>
d4000ec0:	00000000 	nop
d4000ec4:	0d00047e 	jal	d40011f8 <key_ir_init>
d4000ec8:	00000000 	nop
d4000ecc:	8fbf0010 	lw	ra,16(sp)
d4000ed0:	00001021 	move	v0,zero
d4000ed4:	03e00008 	jr	ra
d4000ed8:	27bd0018 	addiu	sp,sp,24

d4000edc <key_shutdown>:
d4000edc:	27bdffe8 	addiu	sp,sp,-24
d4000ee0:	afbf0010 	sw	ra,16(sp)
d4000ee4:	0d00048e 	jal	d4001238 <key_onoff_exit>
d4000ee8:	00000000 	nop
d4000eec:	0d00050b 	jal	d400142c <key_scan_matrix_exit>
d4000ef0:	00000000 	nop
d4000ef4:	0d0003ce 	jal	d4000f38 <key_adc_exit>
d4000ef8:	00000000 	nop
d4000efc:	0d000565 	jal	d4001594 <key_single_gpio_exit>
d4000f00:	00000000 	nop
d4000f04:	0d00040e 	jal	d4001038 <key_gpio_matrix_exit>
d4000f08:	00000000 	nop
d4000f0c:	8fbf0010 	lw	ra,16(sp)
d4000f10:	09000480 	j	d4001200 <key_ir_exit>
d4000f14:	27bd0018 	addiu	sp,sp,24

d4000f18 <key_adc_init>:
d4000f18:	3c06b000 	lui	a2,0xb000
d4000f1c:	34c20018 	ori	v0,a2,0x18
d4000f20:	8c450000 	lw	a1,0(v0)
d4000f24:	3c040010 	lui	a0,0x10
d4000f28:	00a41825 	or	v1,a1,a0
d4000f2c:	ac430000 	sw	v1,0(v0)
d4000f30:	03e00008 	jr	ra
d4000f34:	00001021 	move	v0,zero

d4000f38 <key_adc_exit>:
d4000f38:	3c07b000 	lui	a3,0xb000
d4000f3c:	34e40018 	ori	a0,a3,0x18
d4000f40:	8c850000 	lw	a1,0(a0)
d4000f44:	3c06ffef 	lui	a2,0xffef
d4000f48:	34c2ffff 	ori	v0,a2,0xffff
d4000f4c:	00a21824 	and	v1,a1,v0
d4000f50:	00001021 	move	v0,zero
d4000f54:	ac830000 	sw	v1,0(a0)
d4000f58:	03e00008 	jr	ra
d4000f5c:	00000000 	nop

d4000f60 <get_adc_keyval>:
d4000f60:	3c06b000 	lui	a2,0xb000
d4000f64:	34c50020 	ori	a1,a2,0x20
d4000f68:	8ca30000 	lw	v1,0(a1)
d4000f6c:	7c632c80 	ext	v1,v1,0x12,0x6
d4000f70:	2464ffc3 	addiu	a0,v1,-61
d4000f74:	2c820003 	sltiu	v0,a0,3
d4000f78:	1040000d 	beqz	v0,d4000fb0 <get_adc_keyval+0x50>
d4000f7c:	00003821 	move	a3,zero
d4000f80:	3c05d400 	lui	a1,0xd400
d4000f84:	3c04d400 	lui	a0,0xd400
d4000f88:	340d8000 	li	t5,0x8000
d4000f8c:	aca040e8 	sw	zero,16616(a1)
d4000f90:	10ed001b 	beq	a3,t5,d4001000 <get_adc_keyval+0xa0>
d4000f94:	ac8040ec 	sw	zero,16620(a0)
d4000f98:	ac8040ec 	sw	zero,16620(a0)
d4000f9c:	8ca340e8 	lw	v1,16616(a1)
d4000fa0:	34e28000 	ori	v0,a3,0x8000
d4000fa4:	38640001 	xori	a0,v1,0x1
d4000fa8:	03e00008 	jr	ra
d4000fac:	00e4100b 	movn	v0,a3,a0
d4000fb0:	3c08d400 	lui	t0,0xd400
d4000fb4:	250529a0 	addiu	a1,t0,10656
d4000fb8:	10000003 	b	d4000fc8 <get_adc_keyval+0x68>
d4000fbc:	00002021 	move	a0,zero
d4000fc0:	10c0000b 	beqz	a2,d4000ff0 <get_adc_keyval+0x90>
d4000fc4:	24a5000c 	addiu	a1,a1,12
d4000fc8:	8caa0000 	lw	t2,0(a1)
d4000fcc:	24840001 	addiu	a0,a0,1
d4000fd0:	006a482b 	sltu	t1,v1,t2
d4000fd4:	1520fffa 	bnez	t1,d4000fc0 <get_adc_keyval+0x60>
d4000fd8:	2c860008 	sltiu	a2,a0,8
d4000fdc:	8cac0004 	lw	t4,4(a1)
d4000fe0:	0183582b 	sltu	t3,t4,v1
d4000fe4:	1560fff6 	bnez	t3,d4000fc0 <get_adc_keyval+0x60>
d4000fe8:	00000000 	nop
d4000fec:	8ca70008 	lw	a3,8(a1)
d4000ff0:	340d8000 	li	t5,0x8000
d4000ff4:	3c05d400 	lui	a1,0xd400
d4000ff8:	14edffe7 	bne	a3,t5,d4000f98 <get_adc_keyval+0x38>
d4000ffc:	3c04d400 	lui	a0,0xd400
d4001000:	8c9840ec 	lw	t8,16620(a0)
d4001004:	270f0001 	addiu	t7,t8,1
d4001008:	29ee0004 	slti	t6,t7,4
d400100c:	15c0ffe3 	bnez	t6,d4000f9c <get_adc_keyval+0x3c>
d4001010:	ac8f40ec 	sw	t7,16620(a0)
d4001014:	24190001 	li	t9,1
d4001018:	acb940e8 	sw	t9,16616(a1)
d400101c:	8ca340e8 	lw	v1,16616(a1)
d4001020:	34e28000 	ori	v0,a3,0x8000
d4001024:	38640001 	xori	a0,v1,0x1
d4001028:	03e00008 	jr	ra
d400102c:	00e4100b 	movn	v0,a3,a0

d4001030 <key_gpio_matrix_init>:
d4001030:	03e00008 	jr	ra
d4001034:	00001021 	move	v0,zero

d4001038 <key_gpio_matrix_exit>:
d4001038:	03e00008 	jr	ra
d400103c:	00001021 	move	v0,zero

d4001040 <get_gpio_matrix_keyval>:
d4001040:	03e00008 	jr	ra
d4001044:	00001021 	move	v0,zero

d4001048 <_code_qstore>:
d4001048:	3c06d400 	lui	a2,0xd400
d400104c:	8ccb40f8 	lw	t3,16632(a2)
d4001050:	8ccd40f8 	lw	t5,16632(a2)
d4001054:	3c0ad400 	lui	t2,0xd400
d4001058:	25ac0001 	addiu	t4,t5,1
d400105c:	accc40f8 	sw	t4,16632(a2)
d4001060:	000b4080 	sll	t0,t3,0x2
d4001064:	254940fc 	addiu	t1,t2,16636
d4001068:	8cc540f8 	lw	a1,16632(a2)
d400106c:	01091821 	addu	v1,t0,t1
d4001070:	24020014 	li	v0,20
d4001074:	3c07d400 	lui	a3,0xd400
d4001078:	10a20006 	beq	a1,v0,d4001094 <_code_qstore+0x4c>
d400107c:	ac640000 	sw	a0,0(v1)
d4001080:	8ce640f4 	lw	a2,16628(a3)
d4001084:	24c40001 	addiu	a0,a2,1
d4001088:	ace440f4 	sw	a0,16628(a3)
d400108c:	03e00008 	jr	ra
d4001090:	00000000 	nop
d4001094:	acc040f8 	sw	zero,16632(a2)
d4001098:	8ce640f4 	lw	a2,16628(a3)
d400109c:	24c40001 	addiu	a0,a2,1
d40010a0:	ace440f4 	sw	a0,16628(a3)
d40010a4:	03e00008 	jr	ra
d40010a8:	00000000 	nop

d40010ac <uart0_irq>:
d40010ac:	27bdffe0 	addiu	sp,sp,-32
d40010b0:	3c03b016 	lui	v1,0xb016
d40010b4:	afb00010 	sw	s0,16(sp)
d40010b8:	afbf001c 	sw	ra,28(sp)
d40010bc:	afb20018 	sw	s2,24(sp)
d40010c0:	afb10014 	sw	s1,20(sp)
d40010c4:	34700054 	ori	s0,v1,0x54
d40010c8:	8e040000 	lw	a0,0(s0)
d40010cc:	30820004 	andi	v0,a0,0x4
d40010d0:	5040001d 	beqzl	v0,d4001148 <uart0_irq+0x9c>
d40010d4:	8fbf001c 	lw	ra,28(sp)
d40010d8:	8e050000 	lw	a1,0(s0)
d40010dc:	3c07d400 	lui	a3,0xd400
d40010e0:	30a60061 	andi	a2,a1,0x61
d40010e4:	3c12d400 	lui	s2,0xd400
d40010e8:	24e42fb4 	addiu	a0,a3,12212
d40010ec:	14c00029 	bnez	a2,d4001194 <uart0_irq+0xe8>
d40010f0:	00c02821 	move	a1,a2
d40010f4:	8e4940f0 	lw	t1,16624(s2)
d40010f8:	3463005c 	ori	v1,v1,0x5c
d40010fc:	2d280009 	sltiu	t0,t1,9
d4001100:	11000017 	beqz	t0,d4001160 <uart0_irq+0xb4>
d4001104:	3c11d400 	lui	s1,0xd400
d4001108:	8e0c0000 	lw	t4,0(s0)
d400110c:	318b0010 	andi	t3,t4,0x10
d4001110:	15600019 	bnez	t3,d4001178 <uart0_irq+0xcc>
d4001114:	00000000 	nop
d4001118:	8c6d0000 	lw	t5,0(v1)
d400111c:	31b000ff 	andi	s0,t5,0xff
d4001120:	0d000412 	jal	d4001048 <_code_qstore>
d4001124:	02002021 	move	a0,s0
d4001128:	ae304048 	sw	s0,16456(s1)
d400112c:	3c19b016 	lui	t9,0xb016
d4001130:	37310054 	ori	s1,t9,0x54
d4001134:	8e380000 	lw	t8,0(s1)
d4001138:	ae4040f0 	sw	zero,16624(s2)
d400113c:	37120004 	ori	s2,t8,0x4
d4001140:	ae320000 	sw	s2,0(s1)
d4001144:	8fbf001c 	lw	ra,28(sp)
d4001148:	8fb20018 	lw	s2,24(sp)
d400114c:	8fb10014 	lw	s1,20(sp)
d4001150:	8fb00010 	lw	s0,16(sp)
d4001154:	00001021 	move	v0,zero
d4001158:	03e00008 	jr	ra
d400115c:	27bd0020 	addiu	sp,sp,32
d4001160:	240a00ff 	li	t2,255
d4001164:	ae2a4048 	sw	t2,16456(s1)
d4001168:	8e0c0000 	lw	t4,0(s0)
d400116c:	318b0010 	andi	t3,t4,0x10
d4001170:	1160ffe9 	beqz	t3,d4001118 <uart0_irq+0x6c>
d4001174:	00000000 	nop
d4001178:	0d000412 	jal	d4001048 <_code_qstore>
d400117c:	8e244048 	lw	a0,16456(s1)
d4001180:	8e0f0000 	lw	t7,0(s0)
d4001184:	35ee0010 	ori	t6,t7,0x10
d4001188:	ae0e0000 	sw	t6,0(s0)
d400118c:	1000ffe8 	b	d4001130 <uart0_irq+0x84>
d4001190:	3c19b016 	lui	t9,0xb016
d4001194:	0d0009ff 	jal	d40027fc <printf>
d4001198:	00000000 	nop
d400119c:	24030077 	li	v1,119
d40011a0:	ae030000 	sw	v1,0(s0)
d40011a4:	8fbf001c 	lw	ra,28(sp)
d40011a8:	8fb20018 	lw	s2,24(sp)
d40011ac:	8fb10014 	lw	s1,20(sp)
d40011b0:	8fb00010 	lw	s0,16(sp)
d40011b4:	00001021 	move	v0,zero
d40011b8:	03e00008 	jr	ra
d40011bc:	27bd0020 	addiu	sp,sp,32

d40011c0 <get_key_map>:
d40011c0:	3c02d400 	lui	v0,0xd400
d40011c4:	24462a18 	addiu	a2,v0,10776
d40011c8:	00003821 	move	a3,zero
d40011cc:	10000003 	b	d40011dc <get_key_map+0x1c>
d40011d0:	00002821 	move	a1,zero
d40011d4:	10600006 	beqz	v1,d40011f0 <get_key_map+0x30>
d40011d8:	24c60008 	addiu	a2,a2,8
d40011dc:	8cc80000 	lw	t0,0(a2)
d40011e0:	24a50001 	addiu	a1,a1,1
d40011e4:	1504fffb 	bne	t0,a0,d40011d4 <get_key_map+0x14>
d40011e8:	2ca30014 	sltiu	v1,a1,20
d40011ec:	8cc70004 	lw	a3,4(a2)
d40011f0:	03e00008 	jr	ra
d40011f4:	00e01021 	move	v0,a3

d40011f8 <key_ir_init>:
d40011f8:	03e00008 	jr	ra
d40011fc:	00001021 	move	v0,zero

d4001200 <key_ir_exit>:
d4001200:	03e00008 	jr	ra
d4001204:	00001021 	move	v0,zero

d4001208 <get_ir_keyval>:
d4001208:	03e00008 	jr	ra
d400120c:	00001021 	move	v0,zero

d4001210 <key_onoff_init>:
d4001210:	3c06b000 	lui	a2,0xb000
d4001214:	34c20008 	ori	v0,a2,0x8
d4001218:	24030003 	li	v1,3
d400121c:	ac430000 	sw	v1,0(v0)
d4001220:	34c5000c 	ori	a1,a2,0xc
d4001224:	24040002 	li	a0,2
d4001228:	00001021 	move	v0,zero
d400122c:	aca40000 	sw	a0,0(a1)
d4001230:	03e00008 	jr	ra
d4001234:	00000000 	nop

d4001238 <key_onoff_exit>:
d4001238:	3c03b000 	lui	v1,0xb000
d400123c:	34620008 	ori	v0,v1,0x8
d4001240:	ac400000 	sw	zero,0(v0)
d4001244:	03e00008 	jr	ra
d4001248:	00001021 	move	v0,zero

d400124c <get_onoff_keyval>:
d400124c:	27bdffe8 	addiu	sp,sp,-24
d4001250:	3c03b000 	lui	v1,0xb000
d4001254:	afb00010 	sw	s0,16(sp)
d4001258:	34660008 	ori	a2,v1,0x8
d400125c:	afbf0014 	sw	ra,20(sp)
d4001260:	8cc50000 	lw	a1,0(a2)
d4001264:	3c04d400 	lui	a0,0xd400
d4001268:	30a20001 	andi	v0,a1,0x1
d400126c:	24842fd4 	addiu	a0,a0,12244
d4001270:	3c10d400 	lui	s0,0xd400
d4001274:	1440001b 	bnez	v0,d40012e4 <get_onoff_keyval+0x98>
d4001278:	30a30002 	andi	v1,a1,0x2
d400127c:	3c08d400 	lui	t0,0xd400
d4001280:	1460000f 	bnez	v1,d40012c0 <get_onoff_keyval+0x74>
d4001284:	25042ff0 	addiu	a0,t0,12272
d4001288:	8e064150 	lw	a2,16720(s0)
d400128c:	10c00007 	beqz	a2,d40012ac <get_onoff_keyval+0x60>
d4001290:	3c04d400 	lui	a0,0xd400
d4001294:	8c8d414c 	lw	t5,16716(a0)
d4001298:	25ac0001 	addiu	t4,t5,1
d400129c:	2d8b0008 	sltiu	t3,t4,8
d40012a0:	15600002 	bnez	t3,d40012ac <get_onoff_keyval+0x60>
d40012a4:	ac8c414c 	sw	t4,16716(a0)
d40012a8:	ae004150 	sw	zero,16720(s0)
d40012ac:	8e024150 	lw	v0,16720(s0)
d40012b0:	8fbf0014 	lw	ra,20(sp)
d40012b4:	8fb00010 	lw	s0,16(sp)
d40012b8:	03e00008 	jr	ra
d40012bc:	27bd0018 	addiu	sp,sp,24
d40012c0:	240a0008 	li	t2,8
d40012c4:	3c09d400 	lui	t1,0xd400
d40012c8:	ae0a4150 	sw	t2,16720(s0)
d40012cc:	ad20414c 	sw	zero,16716(t1)
d40012d0:	acc50000 	sw	a1,0(a2)
d40012d4:	0d0009ff 	jal	d40027fc <printf>
d40012d8:	00000000 	nop
d40012dc:	1000ffea 	b	d4001288 <get_onoff_keyval+0x3c>
d40012e0:	00000000 	nop
d40012e4:	3c070002 	lui	a3,0x2
d40012e8:	ae074150 	sw	a3,16720(s0)
d40012ec:	acc50000 	sw	a1,0(a2)
d40012f0:	3c05d400 	lui	a1,0xd400
d40012f4:	0d0009ff 	jal	d40027fc <printf>
d40012f8:	aca0414c 	sw	zero,16716(a1)
d40012fc:	1000ffe2 	b	d4001288 <get_onoff_keyval+0x3c>
d4001300:	00000000 	nop

d4001304 <_cal_keyval>:
d4001304:	00004821 	move	t1,zero
d4001308:	00003821 	move	a3,zero
d400130c:	240a0008 	li	t2,8
d4001310:	240c0002 	li	t4,2
d4001314:	2406001f 	li	a2,31
d4001318:	240e0004 	li	t6,4
d400131c:	240b0020 	li	t3,32
d4001320:	240d0010 	li	t5,16
d4001324:	30820001 	andi	v0,a0,0x1
d4001328:	50400012 	beqzl	v0,d4001374 <_cal_keyval+0x70>
d400132c:	24c6ffff 	addiu	a2,a2,-1
d4001330:	24080001 	li	t0,1
d4001334:	00e81804 	sllv	v1,t0,a3
d4001338:	106a000c 	beq	v1,t2,d400136c <_cal_keyval+0x68>
d400133c:	24050040 	li	a1,64
d4001340:	2c650009 	sltiu	a1,v1,9
d4001344:	10a00010 	beqz	a1,d4001388 <_cal_keyval+0x84>
d4001348:	00000000 	nop
d400134c:	106c0007 	beq	v1,t4,d400136c <_cal_keyval+0x68>
d4001350:	24052000 	li	a1,8192
d4001354:	2c6f0003 	sltiu	t7,v1,3
d4001358:	11e00014 	beqz	t7,d40013ac <_cal_keyval+0xa8>
d400135c:	00000000 	nop
d4001360:	10680002 	beq	v1,t0,d400136c <_cal_keyval+0x68>
d4001364:	24051000 	li	a1,4096
d4001368:	00002821 	move	a1,zero
d400136c:	01254825 	or	t1,t1,a1
d4001370:	24c6ffff 	addiu	a2,a2,-1
d4001374:	00042042 	srl	a0,a0,0x1
d4001378:	04c1ffea 	bgez	a2,d4001324 <_cal_keyval+0x20>
d400137c:	24e70001 	addiu	a3,a3,1
d4001380:	03e00008 	jr	ra
d4001384:	01201021 	move	v0,t1
d4001388:	106bfff8 	beq	v1,t3,d400136c <_cal_keyval+0x68>
d400138c:	24050800 	li	a1,2048
d4001390:	2c680021 	sltiu	t0,v1,33
d4001394:	11000009 	beqz	t0,d40013bc <_cal_keyval+0xb8>
d4001398:	24180040 	li	t8,64
d400139c:	106dfff3 	beq	v1,t5,d400136c <_cal_keyval+0x68>
d40013a0:	24050400 	li	a1,1024
d40013a4:	1000fff1 	b	d400136c <_cal_keyval+0x68>
d40013a8:	00002821 	move	a1,zero
d40013ac:	106effef 	beq	v1,t6,d400136c <_cal_keyval+0x68>
d40013b0:	24050010 	li	a1,16
d40013b4:	1000ffed 	b	d400136c <_cal_keyval+0x68>
d40013b8:	00002821 	move	a1,zero
d40013bc:	1078ffeb 	beq	v1,t8,d400136c <_cal_keyval+0x68>
d40013c0:	24050020 	li	a1,32
d40013c4:	24190080 	li	t9,128
d40013c8:	1079ffe8 	beq	v1,t9,d400136c <_cal_keyval+0x68>
d40013cc:	24050080 	li	a1,128
d40013d0:	1000ffe6 	b	d400136c <_cal_keyval+0x68>
d40013d4:	00002821 	move	a1,zero

d40013d8 <key_scan_matrix_init>:
d40013d8:	27bdffe8 	addiu	sp,sp,-24
d40013dc:	afbf0010 	sw	ra,16(sp)
d40013e0:	0d000a2f 	jal	d40028bc <enable_module_clk>
d40013e4:	24040019 	li	a0,25
d40013e8:	0d000a2f 	jal	d40028bc <enable_module_clk>
d40013ec:	2404001a 	li	a0,26
d40013f0:	3c0ab01c 	lui	t2,0xb01c
d40013f4:	3545001c 	ori	a1,t2,0x1c
d40013f8:	8ca70000 	lw	a3,0(a1)
d40013fc:	3c09e0ff 	lui	t1,0xe0ff
d4001400:	3528ffff 	ori	t0,t1,0xffff
d4001404:	3c040001 	lui	a0,0x1
d4001408:	3482ff01 	ori	v0,a0,0xff01
d400140c:	00e83024 	and	a2,a3,t0
d4001410:	3c03b01a 	lui	v1,0xb01a
d4001414:	8fbf0010 	lw	ra,16(sp)
d4001418:	aca60000 	sw	a2,0(a1)
d400141c:	27bd0018 	addiu	sp,sp,24
d4001420:	ac620000 	sw	v0,0(v1)
d4001424:	03e00008 	jr	ra
d4001428:	00001021 	move	v0,zero

d400142c <key_scan_matrix_exit>:
d400142c:	27bdffe8 	addiu	sp,sp,-24
d4001430:	afbf0010 	sw	ra,16(sp)
d4001434:	0d000a32 	jal	d40028c8 <disable_module_clk>
d4001438:	24040019 	li	a0,25
d400143c:	8fbf0010 	lw	ra,16(sp)
d4001440:	3c03b01a 	lui	v1,0xb01a
d4001444:	00001021 	move	v0,zero
d4001448:	27bd0018 	addiu	sp,sp,24
d400144c:	ac600000 	sw	zero,0(v1)
d4001450:	03e00008 	jr	ra
d4001454:	00000000 	nop

d4001458 <get_scan_matrix_keyval>:
d4001458:	27bdffe8 	addiu	sp,sp,-24
d400145c:	3c04b01a 	lui	a0,0xb01a
d4001460:	afbf0010 	sw	ra,16(sp)
d4001464:	8c860000 	lw	a2,0(a0)
d4001468:	3c030001 	lui	v1,0x1
d400146c:	00c31024 	and	v0,a2,v1
d4001470:	00c32825 	or	a1,a2,v1
d4001474:	34870004 	ori	a3,a0,0x4
d4001478:	1440000e 	bnez	v0,d40014b4 <get_scan_matrix_keyval+0x5c>
d400147c:	3c06d400 	lui	a2,0xd400
d4001480:	8cca415c 	lw	t2,16732(a2)
d4001484:	11400007 	beqz	t2,d40014a4 <get_scan_matrix_keyval+0x4c>
d4001488:	3c04d400 	lui	a0,0xd400
d400148c:	8c8d4158 	lw	t5,16728(a0)
d4001490:	25ac0001 	addiu	t4,t5,1
d4001494:	2d8b0003 	sltiu	t3,t4,3
d4001498:	15600002 	bnez	t3,d40014a4 <get_scan_matrix_keyval+0x4c>
d400149c:	ac8c4158 	sw	t4,16728(a0)
d40014a0:	acc0415c 	sw	zero,16732(a2)
d40014a4:	8cc2415c 	lw	v0,16732(a2)
d40014a8:	8fbf0010 	lw	ra,16(sp)
d40014ac:	03e00008 	jr	ra
d40014b0:	27bd0018 	addiu	sp,sp,24
d40014b4:	ac850000 	sw	a1,0(a0)
d40014b8:	8ce90000 	lw	t1,0(a3)
d40014bc:	3c05d400 	lui	a1,0xd400
d40014c0:	00094027 	nor	t0,zero,t1
d40014c4:	310700ff 	andi	a3,t0,0xff
d40014c8:	00e02021 	move	a0,a3
d40014cc:	0d0004c1 	jal	d4001304 <_cal_keyval>
d40014d0:	aca74154 	sw	a3,16724(a1)
d40014d4:	3c06d400 	lui	a2,0xd400
d40014d8:	3c04d400 	lui	a0,0xd400
d40014dc:	acc2415c 	sw	v0,16732(a2)
d40014e0:	1000ffe7 	b	d4001480 <get_scan_matrix_keyval+0x28>
d40014e4:	ac804158 	sw	zero,16728(a0)

d40014e8 <boot_get_scan_matrix_keyval>:
d40014e8:	27bdffe0 	addiu	sp,sp,-32
d40014ec:	afb20018 	sw	s2,24(sp)
d40014f0:	afb10014 	sw	s1,20(sp)
d40014f4:	afb00010 	sw	s0,16(sp)
d40014f8:	afbf001c 	sw	ra,28(sp)
d40014fc:	00008021 	move	s0,zero
d4001500:	3c11b01a 	lui	s1,0xb01a
d4001504:	3c120001 	lui	s2,0x1
d4001508:	0d000a02 	jal	d4002808 <mdelay>
d400150c:	24040028 	li	a0,40
d4001510:	8e230000 	lw	v1,0(s1)
d4001514:	00721024 	and	v0,v1,s2
d4001518:	5440000b 	bnezl	v0,d4001548 <boot_get_scan_matrix_keyval+0x60>
d400151c:	2a040002 	slti	a0,s0,2
d4001520:	26100001 	addiu	s0,s0,1
d4001524:	2a030002 	slti	v1,s0,2
d4001528:	1460fff7 	bnez	v1,d4001508 <boot_get_scan_matrix_keyval+0x20>
d400152c:	8fbf001c 	lw	ra,28(sp)
d4001530:	8fb20018 	lw	s2,24(sp)
d4001534:	8fb10014 	lw	s1,20(sp)
d4001538:	8fb00010 	lw	s0,16(sp)
d400153c:	00001021 	move	v0,zero
d4001540:	03e00008 	jr	ra
d4001544:	27bd0020 	addiu	sp,sp,32
d4001548:	1080fff9 	beqz	a0,d4001530 <boot_get_scan_matrix_keyval+0x48>
d400154c:	8fbf001c 	lw	ra,28(sp)
d4001550:	00725025 	or	t2,v1,s2
d4001554:	ae2a0000 	sw	t2,0(s1)
d4001558:	36290004 	ori	t1,s1,0x4
d400155c:	8d280000 	lw	t0,0(t1)
d4001560:	3c05d400 	lui	a1,0xd400
d4001564:	00083827 	nor	a3,zero,t0
d4001568:	30e600ff 	andi	a2,a3,0xff
d400156c:	8fbf001c 	lw	ra,28(sp)
d4001570:	8fb20018 	lw	s2,24(sp)
d4001574:	8fb10014 	lw	s1,20(sp)
d4001578:	8fb00010 	lw	s0,16(sp)
d400157c:	00c02021 	move	a0,a2
d4001580:	27bd0020 	addiu	sp,sp,32
d4001584:	090004c1 	j	d4001304 <_cal_keyval>
d4001588:	aca64154 	sw	a2,16724(a1)

d400158c <key_single_gpio_init>:
d400158c:	03e00008 	jr	ra
d4001590:	00001021 	move	v0,zero

d4001594 <key_single_gpio_exit>:
d4001594:	03e00008 	jr	ra
d4001598:	00001021 	move	v0,zero

d400159c <get_single_gpio_keyval>:
d400159c:	03e00008 	jr	ra
d40015a0:	00001021 	move	v0,zero

d40015a4 <_set_key_light>:
d40015a4:	3c02d400 	lui	v0,0xd400
d40015a8:	8c474168 	lw	a3,16744(v0)
d40015ac:	10e0000f 	beqz	a3,d40015ec <_set_key_light+0x48>
d40015b0:	00804821 	move	t1,a0
d40015b4:	3c04d400 	lui	a0,0xd400
d40015b8:	8c88404c 	lw	t0,16460(a0)
d40015bc:	2d030020 	sltiu	v1,t0,32
d40015c0:	1460000c 	bnez	v1,d40015f4 <_set_key_light+0x50>
d40015c4:	24060001 	li	a2,1
d40015c8:	2d0f0020 	sltiu	t7,t0,32
d40015cc:	11e00007 	beqz	t7,d40015ec <_set_key_light+0x48>
d40015d0:	24040001 	li	a0,1
d40015d4:	10e40018 	beq	a3,a0,d4001638 <_set_key_light+0x94>
d40015d8:	24190002 	li	t9,2
d40015dc:	10f9002d 	beq	a3,t9,d4001694 <_set_key_light+0xf0>
d40015e0:	240a0003 	li	t2,3
d40015e4:	10ea003d 	beq	a3,t2,d40016dc <_set_key_light+0x138>
d40015e8:	00000000 	nop
d40015ec:	03e00008 	jr	ra
d40015f0:	00000000 	nop
d40015f4:	10e6001b 	beq	a3,a2,d4001664 <_set_key_light+0xc0>
d40015f8:	240d0002 	li	t5,2
d40015fc:	10ed002b 	beq	a3,t5,d40016ac <_set_key_light+0x108>
d4001600:	3c0eb01c 	lui	t6,0xb01c
d4001604:	24060003 	li	a2,3
d4001608:	14e6fff0 	bne	a3,a2,d40015cc <_set_key_light+0x28>
d400160c:	2d0f0020 	sltiu	t7,t0,32
d4001610:	1500ffee 	bnez	t0,d40015cc <_set_key_light+0x28>
d4001614:	3c0eb002 	lui	t6,0xb002
d4001618:	35ca0018 	ori	t2,t6,0x18
d400161c:	8d4c0000 	lw	t4,0(t2)
d4001620:	240dff9f 	li	t5,-97
d4001624:	018d5824 	and	t3,t4,t5
d4001628:	35640030 	ori	a0,t3,0x30
d400162c:	ad440000 	sw	a0,0(t2)
d4001630:	1000ffe8 	b	d40015d4 <_set_key_light+0x30>
d4001634:	24040001 	li	a0,1
d4001638:	15200035 	bnez	t1,d4001710 <_set_key_light+0x16c>
d400163c:	3c18b01c 	lui	t8,0xb01c
d4001640:	3c09b01c 	lui	t1,0xb01c
d4001644:	35220008 	ori	v0,t1,0x8
d4001648:	01071804 	sllv	v1,a3,t0
d400164c:	8c450000 	lw	a1,0(v0)
d4001650:	00031827 	nor	v1,zero,v1
d4001654:	00a34024 	and	t0,a1,v1
d4001658:	ac480000 	sw	t0,0(v0)
d400165c:	03e00008 	jr	ra
d4001660:	00000000 	nop
d4001664:	3c04b01c 	lui	a0,0xb01c
d4001668:	34850004 	ori	a1,a0,0x4
d400166c:	8cab0000 	lw	t3,0(a1)
d4001670:	01073004 	sllv	a2,a3,t0
d4001674:	00066027 	nor	t4,zero,a2
d4001678:	016c5024 	and	t2,t3,t4
d400167c:	acaa0000 	sw	t2,0(a1)
d4001680:	8c850000 	lw	a1,0(a0)
d4001684:	00a61825 	or	v1,a1,a2
d4001688:	ac830000 	sw	v1,0(a0)
d400168c:	1000ffcf 	b	d40015cc <_set_key_light+0x28>
d4001690:	2d0f0020 	sltiu	t7,t0,32
d4001694:	55200025 	bnezl	t1,d400172c <_set_key_light+0x188>
d4001698:	3c02b01c 	lui	v0,0xb01c
d400169c:	3c07b01c 	lui	a3,0xb01c
d40016a0:	34e20014 	ori	v0,a3,0x14
d40016a4:	1000ffe9 	b	d400164c <_set_key_light+0xa8>
d40016a8:	01041804 	sllv	v1,a0,t0
d40016ac:	35cf0010 	ori	t7,t6,0x10
d40016b0:	8df90000 	lw	t9,0(t7)
d40016b4:	01063004 	sllv	a2,a2,t0
d40016b8:	00061027 	nor	v0,zero,a2
d40016bc:	0322c024 	and	t8,t9,v0
d40016c0:	adf80000 	sw	t8,0(t7)
d40016c4:	35c4000c 	ori	a0,t6,0xc
d40016c8:	8c850000 	lw	a1,0(a0)
d40016cc:	00a61825 	or	v1,a1,a2
d40016d0:	ac830000 	sw	v1,0(a0)
d40016d4:	1000ffbd 	b	d40015cc <_set_key_light+0x28>
d40016d8:	2d0f0020 	sltiu	t7,t0,32
d40016dc:	1500ffc3 	bnez	t0,d40015ec <_set_key_light+0x48>
d40016e0:	3c0cb002 	lui	t4,0xb002
d40016e4:	358b0018 	ori	t3,t4,0x18
d40016e8:	8d620000 	lw	v0,0(t3)
d40016ec:	2404fffb 	li	a0,-5
d40016f0:	11200002 	beqz	t1,d40016fc <_set_key_light+0x158>
d40016f4:	00441824 	and	v1,v0,a0
d40016f8:	34430004 	ori	v1,v0,0x4
d40016fc:	3c0eb002 	lui	t6,0xb002
d4001700:	35cd0018 	ori	t5,t6,0x18
d4001704:	ada30000 	sw	v1,0(t5)
d4001708:	03e00008 	jr	ra
d400170c:	00000000 	nop
d4001710:	37020008 	ori	v0,t8,0x8
d4001714:	8c430000 	lw	v1,0(v0)
d4001718:	01072004 	sllv	a0,a3,t0
d400171c:	00643025 	or	a2,v1,a0
d4001720:	ac460000 	sw	a2,0(v0)
d4001724:	03e00008 	jr	ra
d4001728:	00000000 	nop
d400172c:	34420014 	ori	v0,v0,0x14
d4001730:	8c430000 	lw	v1,0(v0)
d4001734:	01042004 	sllv	a0,a0,t0
d4001738:	00643025 	or	a2,v1,a0
d400173c:	ac460000 	sw	a2,0(v0)
d4001740:	03e00008 	jr	ra
d4001744:	00000000 	nop

d4001748 <key_init_default_value>:
d4001748:	ac850000 	sw	a1,0(a0)
d400174c:	3c058080 	lui	a1,0x8080
d4001750:	ac800004 	sw	zero,4(a0)
d4001754:	34a58080 	ori	a1,a1,0x8080
d4001758:	24840008 	addiu	a0,a0,8
d400175c:	09000a0e 	j	d4002838 <memset>
d4001760:	24060004 	li	a2,4

d4001764 <process_ps_handle_key>:
d4001764:	94820004 	lhu	v0,4(a0)
d4001768:	1040000a 	beqz	v0,d4001794 <process_ps_handle_key+0x30>
d400176c:	00802821 	move	a1,a0
d4001770:	8c830000 	lw	v1,0(a0)
d4001774:	24040001 	li	a0,1
d4001778:	10640018 	beq	v1,a0,d40017dc <process_ps_handle_key+0x78>
d400177c:	2409ffff 	li	t1,-1
d4001780:	3c08d400 	lui	t0,0xd400
d4001784:	00a02021 	move	a0,a1
d4001788:	ad094054 	sw	t1,16468(t0)
d400178c:	090007d9 	j	d4001f64 <key_qstore>
d4001790:	00000000 	nop
d4001794:	8c8a0000 	lw	t2,0(a0)
d4001798:	24050001 	li	a1,1
d400179c:	11450007 	beq	t2,a1,d40017bc <process_ps_handle_key+0x58>
d40017a0:	3c05d400 	lui	a1,0xd400
d40017a4:	8cae4054 	lw	t6,16468(a1)
d40017a8:	240dffff 	li	t5,-1
d40017ac:	11cd0011 	beq	t6,t5,d40017f4 <process_ps_handle_key+0x90>
d40017b0:	00000000 	nop
d40017b4:	03e00008 	jr	ra
d40017b8:	00000000 	nop
d40017bc:	3c05d400 	lui	a1,0xd400
d40017c0:	8cac4058 	lw	t4,16472(a1)
d40017c4:	240bffff 	li	t3,-1
d40017c8:	158bfffa 	bne	t4,t3,d40017b4 <process_ps_handle_key+0x50>
d40017cc:	00000000 	nop
d40017d0:	aca04058 	sw	zero,16472(a1)
d40017d4:	090007fa 	j	d4001fe8 <key_qstore_up>
d40017d8:	00000000 	nop
d40017dc:	2407ffff 	li	a3,-1
d40017e0:	3c06d400 	lui	a2,0xd400
d40017e4:	00a02021 	move	a0,a1
d40017e8:	acc74058 	sw	a3,16472(a2)
d40017ec:	090007d9 	j	d4001f64 <key_qstore>
d40017f0:	00000000 	nop
d40017f4:	aca04054 	sw	zero,16468(a1)
d40017f8:	090007fa 	j	d4001fe8 <key_qstore_up>
d40017fc:	00000000 	nop

d4001800 <_timer_handle_key>:
d4001800:	27bdffa8 	addiu	sp,sp,-88
d4001804:	27a40010 	addiu	a0,sp,16
d4001808:	00002821 	move	a1,zero
d400180c:	afbf0054 	sw	ra,84(sp)
d4001810:	afb40050 	sw	s4,80(sp)
d4001814:	afb3004c 	sw	s3,76(sp)
d4001818:	afb20048 	sw	s2,72(sp)
d400181c:	afb00040 	sw	s0,64(sp)
d4001820:	0d0005d2 	jal	d4001748 <key_init_default_value>
d4001824:	afb10044 	sw	s1,68(sp)
d4001828:	0d000493 	jal	d400124c <get_onoff_keyval>
d400182c:	0000a021 	move	s4,zero
d4001830:	0d0003d8 	jal	d4000f60 <get_adc_keyval>
d4001834:	00409021 	move	s2,v0
d4001838:	0d000567 	jal	d400159c <get_single_gpio_keyval>
d400183c:	00409821 	move	s3,v0
d4001840:	1040005f 	beqz	v0,d40019c0 <_timer_handle_key+0x1c0>
d4001844:	00408021 	move	s0,v0
d4001848:	0d000516 	jal	d4001458 <get_scan_matrix_keyval>
d400184c:	00000000 	nop
d4001850:	00408821 	move	s1,v0
d4001854:	3c02d400 	lui	v0,0xd400
d4001858:	8c434178 	lw	v1,16760(v0)
d400185c:	14600054 	bnez	v1,d40019b0 <_timer_handle_key+0x1b0>
d4001860:	00002021 	move	a0,zero
d4001864:	02534825 	or	t1,s2,s3
d4001868:	01304025 	or	t0,t1,s0
d400186c:	01143825 	or	a3,t0,s4
d4001870:	00f13025 	or	a2,a3,s1
d4001874:	00c42025 	or	a0,a2,a0
d4001878:	30858000 	andi	a1,a0,0x8000
d400187c:	10a00027 	beqz	a1,d400191c <_timer_handle_key+0x11c>
d4001880:	afa40014 	sw	a0,20(sp)
d4001884:	3c06d400 	lui	a2,0xd400
d4001888:	8cc54174 	lw	a1,16756(a2)
d400188c:	3c0cffff 	lui	t4,0xffff
d4001890:	358b7fff 	ori	t3,t4,0x7fff
d4001894:	28aa0003 	slti	t2,a1,3
d4001898:	11400041 	beqz	t2,d40019a0 <_timer_handle_key+0x1a0>
d400189c:	008b2024 	and	a0,a0,t3
d40018a0:	24ad0001 	addiu	t5,a1,1
d40018a4:	accd4174 	sw	t5,16756(a2)
d40018a8:	14800024 	bnez	a0,d400193c <_timer_handle_key+0x13c>
d40018ac:	27a40010 	addiu	a0,sp,16
d40018b0:	3c10d400 	lui	s0,0xd400
d40018b4:	8e184050 	lw	t8,16464(s0)
d40018b8:	2414ffff 	li	s4,-1
d40018bc:	13140059 	beq	t8,s4,d4001a24 <_timer_handle_key+0x224>
d40018c0:	00000000 	nop
d40018c4:	3c02d400 	lui	v0,0xd400
d40018c8:	8c43416c 	lw	v1,16748(v0)
d40018cc:	24190064 	li	t9,100
d40018d0:	247f0001 	addiu	ra,v1,1
d40018d4:	13f90041 	beq	ra,t9,d40019dc <_timer_handle_key+0x1dc>
d40018d8:	ac5f416c 	sw	ra,16748(v0)
d40018dc:	3c08d400 	lui	t0,0xd400
d40018e0:	8d074194 	lw	a3,16788(t0)
d40018e4:	3c06d400 	lui	a2,0xd400
d40018e8:	8ce50000 	lw	a1,0(a3)
d40018ec:	24c4417c 	addiu	a0,a2,16764
d40018f0:	0d000a23 	jal	d400288c <mod_timer>
d40018f4:	24a50003 	addiu	a1,a1,3
d40018f8:	8fbf0054 	lw	ra,84(sp)
d40018fc:	8fb40050 	lw	s4,80(sp)
d4001900:	8fb3004c 	lw	s3,76(sp)
d4001904:	8fb20048 	lw	s2,72(sp)
d4001908:	8fb10044 	lw	s1,68(sp)
d400190c:	8fb00040 	lw	s0,64(sp)
d4001910:	00001021 	move	v0,zero
d4001914:	03e00008 	jr	ra
d4001918:	27bd0058 	addiu	sp,sp,88
d400191c:	1660ffe2 	bnez	s3,d40018a8 <_timer_handle_key+0xa8>
d4001920:	3c03d400 	lui	v1,0xd400
d4001924:	8c624174 	lw	v0,16756(v1)
d4001928:	18400029 	blez	v0,d40019d0 <_timer_handle_key+0x1d0>
d400192c:	2450ffff 	addiu	s0,v0,-1
d4001930:	1080ffdf 	beqz	a0,d40018b0 <_timer_handle_key+0xb0>
d4001934:	ac704174 	sw	s0,16756(v1)
d4001938:	27a40010 	addiu	a0,sp,16
d400193c:	2413ffff 	li	s3,-1
d4001940:	3c12d400 	lui	s2,0xd400
d4001944:	ae534050 	sw	s3,16464(s2)
d4001948:	0d0007d9 	jal	d4001f64 <key_qstore>
d400194c:	00000000 	nop
d4001950:	0d000569 	jal	d40015a4 <_set_key_light>
d4001954:	24040001 	li	a0,1
d4001958:	3c08d400 	lui	t0,0xd400
d400195c:	8d074194 	lw	a3,16788(t0)
d4001960:	3c04d400 	lui	a0,0xd400
d4001964:	8ce50000 	lw	a1,0(a3)
d4001968:	3c06d400 	lui	a2,0xd400
d400196c:	ac80416c 	sw	zero,16748(a0)
d4001970:	24a50003 	addiu	a1,a1,3
d4001974:	0d000a23 	jal	d400288c <mod_timer>
d4001978:	24c4417c 	addiu	a0,a2,16764
d400197c:	8fbf0054 	lw	ra,84(sp)
d4001980:	8fb40050 	lw	s4,80(sp)
d4001984:	8fb3004c 	lw	s3,76(sp)
d4001988:	8fb20048 	lw	s2,72(sp)
d400198c:	8fb10044 	lw	s1,68(sp)
d4001990:	8fb00040 	lw	s0,64(sp)
d4001994:	00001021 	move	v0,zero
d4001998:	03e00008 	jr	ra
d400199c:	27bd0058 	addiu	sp,sp,88
d40019a0:	240f0001 	li	t7,1
d40019a4:	3c0ed400 	lui	t6,0xd400
d40019a8:	1000ffbf 	b	d40018a8 <_timer_handle_key+0xa8>
d40019ac:	adcf4170 	sw	t7,16752(t6)
d40019b0:	0d000482 	jal	d4001208 <get_ir_keyval>
d40019b4:	00000000 	nop
d40019b8:	1000ffaa 	b	d4001864 <_timer_handle_key+0x64>
d40019bc:	00402021 	move	a0,v0
d40019c0:	0d000410 	jal	d4001040 <get_gpio_matrix_keyval>
d40019c4:	00000000 	nop
d40019c8:	1000ff9f 	b	d4001848 <_timer_handle_key+0x48>
d40019cc:	0040a021 	move	s4,v0
d40019d0:	3c11d400 	lui	s1,0xd400
d40019d4:	1000ffb4 	b	d40018a8 <_timer_handle_key+0xa8>
d40019d8:	ae204170 	sw	zero,16752(s1)
d40019dc:	0d000569 	jal	d40015a4 <_set_key_light>
d40019e0:	00002021 	move	a0,zero
d40019e4:	3c08d400 	lui	t0,0xd400
d40019e8:	8d074194 	lw	a3,16788(t0)
d40019ec:	3c06d400 	lui	a2,0xd400
d40019f0:	8ce50000 	lw	a1,0(a3)
d40019f4:	24c4417c 	addiu	a0,a2,16764
d40019f8:	0d000a23 	jal	d400288c <mod_timer>
d40019fc:	24a50003 	addiu	a1,a1,3
d4001a00:	8fbf0054 	lw	ra,84(sp)
d4001a04:	8fb40050 	lw	s4,80(sp)
d4001a08:	8fb3004c 	lw	s3,76(sp)
d4001a0c:	8fb20048 	lw	s2,72(sp)
d4001a10:	8fb10044 	lw	s1,68(sp)
d4001a14:	8fb00040 	lw	s0,64(sp)
d4001a18:	00001021 	move	v0,zero
d4001a1c:	03e00008 	jr	ra
d4001a20:	27bd0058 	addiu	sp,sp,88
d4001a24:	0d0007fa 	jal	d4001fe8 <key_qstore_up>
d4001a28:	27a40010 	addiu	a0,sp,16
d4001a2c:	ae004050 	sw	zero,16464(s0)
d4001a30:	1000ffa5 	b	d40018c8 <_timer_handle_key+0xc8>
d4001a34:	3c02d400 	lui	v0,0xd400

d4001a38 <key_read_inner>:
d4001a38:	27bdffc0 	addiu	sp,sp,-64
d4001a3c:	afb60038 	sw	s6,56(sp)
d4001a40:	afb00020 	sw	s0,32(sp)
d4001a44:	afbf003c 	sw	ra,60(sp)
d4001a48:	afb50034 	sw	s5,52(sp)
d4001a4c:	afb40030 	sw	s4,48(sp)
d4001a50:	afb3002c 	sw	s3,44(sp)
d4001a54:	afb20028 	sw	s2,40(sp)
d4001a58:	afb10024 	sw	s1,36(sp)
d4001a5c:	0080b021 	move	s6,a0
d4001a60:	0d000853 	jal	d400214c <get_key_queue_saved_num>
d4001a64:	00a08021 	move	s0,a1
d4001a68:	10400009 	beqz	v0,d4001a90 <key_read_inner+0x58>
d4001a6c:	2403ffff 	li	v1,-1
d4001a70:	3c02d400 	lui	v0,0xd400
d4001a74:	8c444160 	lw	a0,16736(v0)
d4001a78:	10800010 	beqz	a0,d4001abc <key_read_inner+0x84>
d4001a7c:	24070002 	li	a3,2
d4001a80:	10870055 	beq	a0,a3,d4001bd8 <key_read_inner+0x1a0>
d4001a84:	240e0001 	li	t6,1
d4001a88:	108e0032 	beq	a0,t6,d4001b54 <key_read_inner+0x11c>
d4001a8c:	00000000 	nop
d4001a90:	8fbf003c 	lw	ra,60(sp)
d4001a94:	8fb60038 	lw	s6,56(sp)
d4001a98:	8fb50034 	lw	s5,52(sp)
d4001a9c:	8fb40030 	lw	s4,48(sp)
d4001aa0:	8fb3002c 	lw	s3,44(sp)
d4001aa4:	8fb20028 	lw	s2,40(sp)
d4001aa8:	8fb10024 	lw	s1,36(sp)
d4001aac:	8fb00020 	lw	s0,32(sp)
d4001ab0:	00601021 	move	v0,v1
d4001ab4:	03e00008 	jr	ra
d4001ab8:	27bd0040 	addiu	sp,sp,64
d4001abc:	0d000853 	jal	d400214c <get_key_queue_saved_num>
d4001ac0:	00000000 	nop
d4001ac4:	00022080 	sll	a0,v0,0x2
d4001ac8:	0090182b 	sltu	v1,a0,s0
d4001acc:	0203200a 	movz	a0,s0,v1
d4001ad0:	00049882 	srl	s3,a0,0x2
d4001ad4:	1260ffee 	beqz	s3,d4001a90 <key_read_inner+0x58>
d4001ad8:	00001821 	move	v1,zero
d4001adc:	12600011 	beqz	s3,d4001b24 <key_read_inner+0xec>
d4001ae0:	3c05d400 	lui	a1,0xd400
d4001ae4:	3c06d400 	lui	a2,0xd400
d4001ae8:	24d54198 	addiu	s5,a2,16792
d4001aec:	24b4419c 	addiu	s4,a1,16796
d4001af0:	02c08821 	move	s1,s6
d4001af4:	00009021 	move	s2,zero
d4001af8:	02608021 	move	s0,s3
d4001afc:	0d00082d 	jal	d40020b4 <key_qretrieve>
d4001b00:	02552021 	addu	a0,s2,s5
d4001b04:	2610ffff 	addiu	s0,s0,-1
d4001b08:	02202021 	move	a0,s1
d4001b0c:	02542821 	addu	a1,s2,s4
d4001b10:	0d000a0b 	jal	d400282c <memcpy>
d4001b14:	24060004 	li	a2,4
d4001b18:	2652000c 	addiu	s2,s2,12
d4001b1c:	1600fff7 	bnez	s0,d4001afc <key_read_inner+0xc4>
d4001b20:	26310004 	addiu	s1,s1,4
d4001b24:	00131880 	sll	v1,s3,0x2
d4001b28:	8fbf003c 	lw	ra,60(sp)
d4001b2c:	8fb60038 	lw	s6,56(sp)
d4001b30:	8fb50034 	lw	s5,52(sp)
d4001b34:	8fb40030 	lw	s4,48(sp)
d4001b38:	8fb3002c 	lw	s3,44(sp)
d4001b3c:	8fb20028 	lw	s2,40(sp)
d4001b40:	8fb10024 	lw	s1,36(sp)
d4001b44:	8fb00020 	lw	s0,32(sp)
d4001b48:	00601021 	move	v0,v1
d4001b4c:	03e00008 	jr	ra
d4001b50:	27bd0040 	addiu	sp,sp,64
d4001b54:	0d000853 	jal	d400214c <get_key_queue_saved_num>
d4001b58:	3c11aaaa 	lui	s1,0xaaaa
d4001b5c:	0002a840 	sll	s5,v0,0x1
d4001b60:	02a29821 	addu	s3,s5,v0
d4001b64:	0013a080 	sll	s4,s3,0x2
d4001b68:	0290902b 	sltu	s2,s4,s0
d4001b6c:	02809821 	move	s3,s4
d4001b70:	0212980a 	movz	s3,s0,s2
d4001b74:	3630aaab 	ori	s0,s1,0xaaab
d4001b78:	02700019 	multu	s3,s0
d4001b7c:	00007810 	mfhi	t7
d4001b80:	000f90c2 	srl	s2,t7,0x3
d4001b84:	1240ffc2 	beqz	s2,d4001a90 <key_read_inner+0x58>
d4001b88:	00001821 	move	v1,zero
d4001b8c:	3c18d400 	lui	t8,0xd400
d4001b90:	27144198 	addiu	s4,t8,16792
d4001b94:	12400008 	beqz	s2,d4001bb8 <key_read_inner+0x180>
d4001b98:	00008821 	move	s1,zero
d4001b9c:	02808021 	move	s0,s4
d4001ba0:	02002021 	move	a0,s0
d4001ba4:	0d00082d 	jal	d40020b4 <key_qretrieve>
d4001ba8:	26310001 	addiu	s1,s1,1
d4001bac:	0232c82b 	sltu	t9,s1,s2
d4001bb0:	1720fffb 	bnez	t9,d4001ba0 <key_read_inner+0x168>
d4001bb4:	2610000c 	addiu	s0,s0,12
d4001bb8:	02c02021 	move	a0,s6
d4001bbc:	02802821 	move	a1,s4
d4001bc0:	0d000a0b 	jal	d400282c <memcpy>
d4001bc4:	02603021 	move	a2,s3
d4001bc8:	0012f840 	sll	ra,s2,0x1
d4001bcc:	03f2b021 	addu	s6,ra,s2
d4001bd0:	1000ffaf 	b	d4001a90 <key_read_inner+0x58>
d4001bd4:	00161880 	sll	v1,s6,0x2
d4001bd8:	0d000853 	jal	d400214c <get_key_queue_saved_num>
d4001bdc:	00000000 	nop
d4001be0:	00024080 	sll	t0,v0,0x2
d4001be4:	0110482b 	sltu	t1,t0,s0
d4001be8:	0209400a 	movz	t0,s0,t1
d4001bec:	0008a082 	srl	s4,t0,0x2
d4001bf0:	1280ffa7 	beqz	s4,d4001a90 <key_read_inner+0x58>
d4001bf4:	00001821 	move	v1,zero
d4001bf8:	1280001d 	beqz	s4,d4001c70 <key_read_inner+0x238>
d4001bfc:	3c0bd400 	lui	t3,0xd400
d4001c00:	3c0ad400 	lui	t2,0xd400
d4001c04:	2573419c 	addiu	s3,t3,16796
d4001c08:	02c09021 	move	s2,s6
d4001c0c:	25504198 	addiu	s0,t2,16792
d4001c10:	24150001 	li	s5,1
d4001c14:	1000000c 	b	d4001c48 <key_read_inner+0x210>
d4001c18:	02808821 	move	s1,s4
d4001c1c:	506c0016 	beql	v1,t4,d4001c78 <key_read_inner+0x240>
d4001c20:	8e030004 	lw	v1,4(s0)
d4001c24:	02402021 	move	a0,s2
d4001c28:	02602821 	move	a1,s3
d4001c2c:	24060004 	li	a2,4
d4001c30:	2631ffff 	addiu	s1,s1,-1
d4001c34:	2610000c 	addiu	s0,s0,12
d4001c38:	0d000a0b 	jal	d400282c <memcpy>
d4001c3c:	26520004 	addiu	s2,s2,4
d4001c40:	1220000b 	beqz	s1,d4001c70 <key_read_inner+0x238>
d4001c44:	2673000c 	addiu	s3,s3,12
d4001c48:	0d00082d 	jal	d40020b4 <key_qretrieve>
d4001c4c:	02002021 	move	a0,s0
d4001c50:	8e030000 	lw	v1,0(s0)
d4001c54:	1475fff1 	bne	v1,s5,d4001c1c <key_read_inner+0x1e4>
d4001c58:	240c0002 	li	t4,2
d4001c5c:	8e030004 	lw	v1,4(s0)
d4001c60:	3c021000 	lui	v0,0x1000
d4001c64:	00626825 	or	t5,v1,v0
d4001c68:	1000ffee 	b	d4001c24 <key_read_inner+0x1ec>
d4001c6c:	ae0d0004 	sw	t5,4(s0)
d4001c70:	1000ff87 	b	d4001a90 <key_read_inner+0x58>
d4001c74:	00141880 	sll	v1,s4,0x2
d4001c78:	3c022000 	lui	v0,0x2000
d4001c7c:	00626825 	or	t5,v1,v0
d4001c80:	1000ffe8 	b	d4001c24 <key_read_inner+0x1ec>
d4001c84:	ae0d0004 	sw	t5,4(s0)

d4001c88 <key_write_inner>:
d4001c88:	03e00008 	jr	ra
d4001c8c:	00001021 	move	v0,zero

d4001c90 <key_ioctl_inner>:
d4001c90:	27bdffe8 	addiu	sp,sp,-24
d4001c94:	24024003 	li	v0,16387
d4001c98:	afb00010 	sw	s0,16(sp)
d4001c9c:	afbf0014 	sw	ra,20(sp)
d4001ca0:	10820016 	beq	a0,v0,d4001cfc <key_ioctl_inner+0x6c>
d4001ca4:	00a08021 	move	s0,a1
d4001ca8:	2c834004 	sltiu	v1,a0,16388
d4001cac:	5460000c 	bnezl	v1,d4001ce0 <key_ioctl_inner+0x50>
d4001cb0:	24054002 	li	a1,16386
d4001cb4:	24064004 	li	a2,16388
d4001cb8:	1086000b 	beq	a0,a2,d4001ce8 <key_ioctl_inner+0x58>
d4001cbc:	3c081015 	lui	t0,0x1015
d4001cc0:	35070001 	ori	a3,t0,0x1
d4001cc4:	10870013 	beq	a0,a3,d4001d14 <key_ioctl_inner+0x84>
d4001cc8:	3c09d400 	lui	t1,0xd400
d4001ccc:	8fbf0014 	lw	ra,20(sp)
d4001cd0:	8fb00010 	lw	s0,16(sp)
d4001cd4:	2402ffff 	li	v0,-1
d4001cd8:	03e00008 	jr	ra
d4001cdc:	27bd0018 	addiu	sp,sp,24
d4001ce0:	1485fffb 	bne	a0,a1,d4001cd0 <key_ioctl_inner+0x40>
d4001ce4:	8fbf0014 	lw	ra,20(sp)
d4001ce8:	00001021 	move	v0,zero
d4001cec:	8fbf0014 	lw	ra,20(sp)
d4001cf0:	8fb00010 	lw	s0,16(sp)
d4001cf4:	03e00008 	jr	ra
d4001cf8:	27bd0018 	addiu	sp,sp,24
d4001cfc:	0d0007cd 	jal	d4001f34 <key_clear>
d4001d00:	00000000 	nop
d4001d04:	3c04d400 	lui	a0,0xd400
d4001d08:	00001021 	move	v0,zero
d4001d0c:	1000fff7 	b	d4001cec <key_ioctl_inner+0x5c>
d4001d10:	ac904160 	sw	s0,16736(a0)
d4001d14:	00a02021 	move	a0,a1
d4001d18:	24060004 	li	a2,4
d4001d1c:	0d000a0b 	jal	d400282c <memcpy>
d4001d20:	25254170 	addiu	a1,t1,16752
d4001d24:	1000fff1 	b	d4001cec <key_ioctl_inner+0x5c>
d4001d28:	00001021 	move	v0,zero

d4001d2c <key_open_inner>:
d4001d2c:	27bdffd0 	addiu	sp,sp,-48
d4001d30:	afb20028 	sw	s2,40(sp)
d4001d34:	afb00020 	sw	s0,32(sp)
d4001d38:	afbf002c 	sw	ra,44(sp)
d4001d3c:	afb10024 	sw	s1,36(sp)
d4001d40:	3c10d400 	lui	s0,0xd400
d4001d44:	8e024164 	lw	v0,16740(s0)
d4001d48:	3c05d400 	lui	a1,0xd400
d4001d4c:	24a53008 	addiu	a1,a1,12296
d4001d50:	27a60010 	addiu	a2,sp,16
d4001d54:	2404001a 	li	a0,26
d4001d58:	24430001 	addiu	v1,v0,1
d4001d5c:	3c12d400 	lui	s2,0xd400
d4001d60:	18400009 	blez	v0,d4001d88 <key_open_inner+0x5c>
d4001d64:	00003821 	move	a3,zero
d4001d68:	ae034164 	sw	v1,16740(s0)
d4001d6c:	8fbf002c 	lw	ra,44(sp)
d4001d70:	8fb20028 	lw	s2,40(sp)
d4001d74:	8fb10024 	lw	s1,36(sp)
d4001d78:	8fb00020 	lw	s0,32(sp)
d4001d7c:	00e01021 	move	v0,a3
d4001d80:	03e00008 	jr	ra
d4001d84:	27bd0030 	addiu	sp,sp,48
d4001d88:	0d000a35 	jal	d40028d4 <get_gpio>
d4001d8c:	00000000 	nop
d4001d90:	14400006 	bnez	v0,d4001dac <key_open_inner+0x80>
d4001d94:	83a60014 	lb	a2,20(sp)
d4001d98:	8fa40010 	lw	a0,16(sp)
d4001d9c:	3c07d400 	lui	a3,0xd400
d4001da0:	3c03d400 	lui	v1,0xd400
d4001da4:	ace44168 	sw	a0,16744(a3)
d4001da8:	ac66404c 	sw	a2,16460(v1)
d4001dac:	0d000484 	jal	d4001210 <key_onoff_init>
d4001db0:	00000000 	nop
d4001db4:	0d0004f6 	jal	d40013d8 <key_scan_matrix_init>
d4001db8:	00000000 	nop
d4001dbc:	0d0003c6 	jal	d4000f18 <key_adc_init>
d4001dc0:	00000000 	nop
d4001dc4:	0d000563 	jal	d400158c <key_single_gpio_init>
d4001dc8:	00000000 	nop
d4001dcc:	0d00040c 	jal	d4001030 <key_gpio_matrix_init>
d4001dd0:	00000000 	nop
d4001dd4:	0d00047e 	jal	d40011f8 <key_ir_init>
d4001dd8:	00000000 	nop
d4001ddc:	3c0bd400 	lui	t3,0xd400
d4001de0:	0d000a1d 	jal	d4002874 <kernel_sym>
d4001de4:	25643010 	addiu	a0,t3,12304
d4001de8:	3c0ad400 	lui	t2,0xd400
d4001dec:	2551417c 	addiu	s1,t2,16764
d4001df0:	3c09d400 	lui	t1,0xd400
d4001df4:	3c08d400 	lui	t0,0xd400
d4001df8:	02202021 	move	a0,s1
d4001dfc:	25253018 	addiu	a1,t1,12312
d4001e00:	25072ab8 	addiu	a3,t0,10936
d4001e04:	24060107 	li	a2,263
d4001e08:	1440000d 	bnez	v0,d4001e40 <key_open_inner+0x114>
d4001e0c:	ae424194 	sw	v0,16788(s2)
d4001e10:	3c0cd400 	lui	t4,0xd400
d4001e14:	0d0009ff 	jal	d40027fc <printf>
d4001e18:	25843024 	addiu	a0,t4,12324
d4001e1c:	2402ffff 	li	v0,-1
d4001e20:	00403821 	move	a3,v0
d4001e24:	8fbf002c 	lw	ra,44(sp)
d4001e28:	8fb20028 	lw	s2,40(sp)
d4001e2c:	8fb10024 	lw	s1,36(sp)
d4001e30:	8fb00020 	lw	s0,32(sp)
d4001e34:	00e01021 	move	v0,a3
d4001e38:	03e00008 	jr	ra
d4001e3c:	27bd0030 	addiu	sp,sp,48
d4001e40:	0d000a20 	jal	d4002880 <init_timer>
d4001e44:	00000000 	nop
d4001e48:	8e594194 	lw	t9,16788(s2)
d4001e4c:	3c12d400 	lui	s2,0xd400
d4001e50:	8f380000 	lw	t8,0(t9)
d4001e54:	264f1800 	addiu	t7,s2,6144
d4001e58:	02202021 	move	a0,s1
d4001e5c:	27050003 	addiu	a1,t8,3
d4001e60:	0d000a23 	jal	d400288c <mod_timer>
d4001e64:	ae2f000c 	sw	t7,12(s1)
d4001e68:	8e0e4164 	lw	t6,16740(s0)
d4001e6c:	00001021 	move	v0,zero
d4001e70:	25cd0001 	addiu	t5,t6,1
d4001e74:	00403821 	move	a3,v0
d4001e78:	1000ffea 	b	d4001e24 <key_open_inner+0xf8>
d4001e7c:	ae0d4164 	sw	t5,16740(s0)

d4001e80 <key_release_inner>:
d4001e80:	3c08d400 	lui	t0,0xd400
d4001e84:	8d024164 	lw	v0,16740(t0)
d4001e88:	27bdffe8 	addiu	sp,sp,-24
d4001e8c:	3c04d400 	lui	a0,0xd400
d4001e90:	3c05d400 	lui	a1,0xd400
d4001e94:	3c07d400 	lui	a3,0xd400
d4001e98:	afbf0010 	sw	ra,16(sp)
d4001e9c:	2484305c 	addiu	a0,a0,12380
d4001ea0:	24a53018 	addiu	a1,a1,12312
d4001ea4:	24e72ad0 	addiu	a3,a3,10960
d4001ea8:	24060246 	li	a2,582
d4001eac:	1040001b 	beqz	v0,d4001f1c <key_release_inner+0x9c>
d4001eb0:	2443ffff 	addiu	v1,v0,-1
d4001eb4:	3c06d400 	lui	a2,0xd400
d4001eb8:	24c4417c 	addiu	a0,a2,16764
d4001ebc:	ad034164 	sw	v1,16740(t0)
d4001ec0:	18600004 	blez	v1,d4001ed4 <key_release_inner+0x54>
d4001ec4:	00001021 	move	v0,zero
d4001ec8:	8fbf0010 	lw	ra,16(sp)
d4001ecc:	03e00008 	jr	ra
d4001ed0:	27bd0018 	addiu	sp,sp,24
d4001ed4:	0d000a26 	jal	d4002898 <del_timer_sync>
d4001ed8:	00000000 	nop
d4001edc:	0d00048e 	jal	d4001238 <key_onoff_exit>
d4001ee0:	00000000 	nop
d4001ee4:	0d00050b 	jal	d400142c <key_scan_matrix_exit>
d4001ee8:	00000000 	nop
d4001eec:	0d0003ce 	jal	d4000f38 <key_adc_exit>
d4001ef0:	00000000 	nop
d4001ef4:	0d000565 	jal	d4001594 <key_single_gpio_exit>
d4001ef8:	00000000 	nop
d4001efc:	0d00040e 	jal	d4001038 <key_gpio_matrix_exit>
d4001f00:	00000000 	nop
d4001f04:	0d000480 	jal	d4001200 <key_ir_exit>
d4001f08:	00000000 	nop
d4001f0c:	8fbf0010 	lw	ra,16(sp)
d4001f10:	00001021 	move	v0,zero
d4001f14:	03e00008 	jr	ra
d4001f18:	27bd0018 	addiu	sp,sp,24
d4001f1c:	0d0009ff 	jal	d40027fc <printf>
d4001f20:	00000000 	nop
d4001f24:	8fbf0010 	lw	ra,16(sp)
d4001f28:	2402ffff 	li	v0,-1
d4001f2c:	03e00008 	jr	ra
d4001f30:	27bd0018 	addiu	sp,sp,24

d4001f34 <key_clear>:
d4001f34:	3c04d400 	lui	a0,0xd400
d4001f38:	3c03d400 	lui	v1,0xd400
d4001f3c:	3c02d400 	lui	v0,0xd400
d4001f40:	ac804214 	sw	zero,16916(a0)
d4001f44:	ac604210 	sw	zero,16912(v1)
d4001f48:	03e00008 	jr	ra
d4001f4c:	ac404218 	sw	zero,16920(v0)

d4001f50 <_is_key_queue_full>:
d4001f50:	3c03d400 	lui	v1,0xd400
d4001f54:	8c644218 	lw	a0,16920(v1)
d4001f58:	2c82000a 	sltiu	v0,a0,10
d4001f5c:	03e00008 	jr	ra
d4001f60:	38420001 	xori	v0,v0,0x1

d4001f64 <key_qstore>:
d4001f64:	27bdffe0 	addiu	sp,sp,-32
d4001f68:	afb10014 	sw	s1,20(sp)
d4001f6c:	afb00010 	sw	s0,16(sp)
d4001f70:	afbf0018 	sw	ra,24(sp)
d4001f74:	0d0007d4 	jal	d4001f50 <_is_key_queue_full>
d4001f78:	00808021 	move	s0,a0
d4001f7c:	24030001 	li	v1,1
d4001f80:	3c11d400 	lui	s1,0xd400
d4001f84:	02002821 	move	a1,s0
d4001f88:	10430012 	beq	v0,v1,d4001fd4 <key_qstore+0x70>
d4001f8c:	2406000c 	li	a2,12
d4001f90:	8e2e4214 	lw	t6,16916(s1)
d4001f94:	3c0bd400 	lui	t3,0xd400
d4001f98:	000e6840 	sll	t5,t6,0x1
d4001f9c:	01ae6021 	addu	t4,t5,t6
d4001fa0:	000c5080 	sll	t2,t4,0x2
d4001fa4:	2569421c 	addiu	t1,t3,16924
d4001fa8:	0d000a0b 	jal	d400282c <memcpy>
d4001fac:	01492021 	addu	a0,t2,t1
d4001fb0:	8e284214 	lw	t0,16916(s1)
d4001fb4:	3c05d400 	lui	a1,0xd400
d4001fb8:	25060001 	addiu	a2,t0,1
d4001fbc:	8ca74218 	lw	a3,16920(a1)
d4001fc0:	38c2000a 	xori	v0,a2,0xa
d4001fc4:	0002300a 	movz	a2,zero,v0
d4001fc8:	24e40001 	addiu	a0,a3,1
d4001fcc:	ae264214 	sw	a2,16916(s1)
d4001fd0:	aca44218 	sw	a0,16920(a1)
d4001fd4:	8fbf0018 	lw	ra,24(sp)
d4001fd8:	8fb10014 	lw	s1,20(sp)
d4001fdc:	8fb00010 	lw	s0,16(sp)
d4001fe0:	03e00008 	jr	ra
d4001fe4:	27bd0020 	addiu	sp,sp,32

d4001fe8 <key_qstore_up>:
d4001fe8:	27bdffe0 	addiu	sp,sp,-32
d4001fec:	afb10014 	sw	s1,20(sp)
d4001ff0:	afb00010 	sw	s0,16(sp)
d4001ff4:	afbf0018 	sw	ra,24(sp)
d4001ff8:	0d0007d4 	jal	d4001f50 <_is_key_queue_full>
d4001ffc:	00808021 	move	s0,a0
d4002000:	24030001 	li	v1,1
d4002004:	3c11d400 	lui	s1,0xd400
d4002008:	02002821 	move	a1,s0
d400200c:	10430017 	beq	v0,v1,d400206c <key_qstore_up+0x84>
d4002010:	2406000c 	li	a2,12
d4002014:	8e234214 	lw	v1,16916(s1)
d4002018:	3c1fd400 	lui	ra,0xd400
d400201c:	00031040 	sll	v0,v1,0x1
d4002020:	00433821 	addu	a3,v0,v1
d4002024:	27f8421c 	addiu	t8,ra,16924
d4002028:	0007c880 	sll	t9,a3,0x2
d400202c:	0d000a0b 	jal	d400282c <memcpy>
d4002030:	03382021 	addu	a0,t9,t8
d4002034:	8e304214 	lw	s0,16916(s1)
d4002038:	3c0bd400 	lui	t3,0xd400
d400203c:	260d0001 	addiu	t5,s0,1
d4002040:	39af000a 	xori	t7,t5,0xa
d4002044:	8d6e4218 	lw	t6,16920(t3)
d4002048:	000f680a 	movz	t5,zero,t7
d400204c:	ae2d4214 	sw	t5,16916(s1)
d4002050:	8fbf0018 	lw	ra,24(sp)
d4002054:	8fb10014 	lw	s1,20(sp)
d4002058:	8fb00010 	lw	s0,16(sp)
d400205c:	25cc0001 	addiu	t4,t6,1
d4002060:	27bd0020 	addiu	sp,sp,32
d4002064:	03e00008 	jr	ra
d4002068:	ad6c4218 	sw	t4,16920(t3)
d400206c:	8e274214 	lw	a3,16916(s1)
d4002070:	3c04d400 	lui	a0,0xd400
d4002074:	00074040 	sll	t0,a3,0x1
d4002078:	01071021 	addu	v0,t0,a3
d400207c:	24844288 	addiu	a0,a0,17032
d4002080:	10e00007 	beqz	a3,d40020a0 <key_qstore_up+0xb8>
d4002084:	00021080 	sll	v0,v0,0x2
d4002088:	3c0ad400 	lui	t2,0xd400
d400208c:	2546421c 	addiu	a2,t2,16924
d4002090:	24c5fff4 	addiu	a1,a2,-12
d4002094:	00452021 	addu	a0,v0,a1
d4002098:	2406000c 	li	a2,12
d400209c:	02002821 	move	a1,s0
d40020a0:	8fbf0018 	lw	ra,24(sp)
d40020a4:	8fb10014 	lw	s1,20(sp)
d40020a8:	8fb00010 	lw	s0,16(sp)
d40020ac:	09000a0b 	j	d400282c <memcpy>
d40020b0:	27bd0020 	addiu	sp,sp,32

d40020b4 <key_qretrieve>:
d40020b4:	27bdffe0 	addiu	sp,sp,-32
d40020b8:	afb00010 	sw	s0,16(sp)
d40020bc:	3c10d400 	lui	s0,0xd400
d40020c0:	8e024218 	lw	v0,16920(s0)
d40020c4:	afb10014 	sw	s1,20(sp)
d40020c8:	afbf0018 	sw	ra,24(sp)
d40020cc:	3c11d400 	lui	s1,0xd400
d40020d0:	2406000c 	li	a2,12
d40020d4:	14400005 	bnez	v0,d40020ec <key_qretrieve+0x38>
d40020d8:	00001821 	move	v1,zero
d40020dc:	3c03d400 	lui	v1,0xd400
d40020e0:	ac604214 	sw	zero,16916(v1)
d40020e4:	ae204210 	sw	zero,16912(s1)
d40020e8:	24030001 	li	v1,1
d40020ec:	24070001 	li	a3,1
d40020f0:	10670010 	beq	v1,a3,d4002134 <key_qretrieve+0x80>
d40020f4:	8e384210 	lw	t8,16912(s1)
d40020f8:	3c0dd400 	lui	t5,0xd400
d40020fc:	00187840 	sll	t7,t8,0x1
d4002100:	01f87021 	addu	t6,t7,t8
d4002104:	000e6080 	sll	t4,t6,0x2
d4002108:	25ab421c 	addiu	t3,t5,16924
d400210c:	0d000a0b 	jal	d400282c <memcpy>
d4002110:	018b2821 	addu	a1,t4,t3
d4002114:	8e2a4210 	lw	t2,16912(s1)
d4002118:	8e084218 	lw	t0,16920(s0)
d400211c:	25460001 	addiu	a2,t2,1
d4002120:	38c9000a 	xori	t1,a2,0xa
d4002124:	0009300a 	movz	a2,zero,t1
d4002128:	2504ffff 	addiu	a0,t0,-1
d400212c:	ae264210 	sw	a2,16912(s1)
d4002130:	ae044218 	sw	a0,16920(s0)
d4002134:	8fbf0018 	lw	ra,24(sp)
d4002138:	8fb10014 	lw	s1,20(sp)
d400213c:	8fb00010 	lw	s0,16(sp)
d4002140:	00001021 	move	v0,zero
d4002144:	03e00008 	jr	ra
d4002148:	27bd0020 	addiu	sp,sp,32

d400214c <get_key_queue_saved_num>:
d400214c:	3c02d400 	lui	v0,0xd400
d4002150:	8c444218 	lw	a0,16920(v0)
d4002154:	14800004 	bnez	a0,d4002168 <get_key_queue_saved_num+0x1c>
d4002158:	3c05d400 	lui	a1,0xd400
d400215c:	3c03d400 	lui	v1,0xd400
d4002160:	aca04214 	sw	zero,16916(a1)
d4002164:	ac604210 	sw	zero,16912(v1)
d4002168:	03e00008 	jr	ra
d400216c:	00801021 	move	v0,a0

d4002170 <spi_init>:
d4002170:	3c06b01c 	lui	a2,0xb01c
d4002174:	34cc0014 	ori	t4,a2,0x14
d4002178:	8d880000 	lw	t0,0(t4)
d400217c:	2419bfff 	li	t9,-16385
d4002180:	01192824 	and	a1,t0,t9
d4002184:	ad850000 	sw	a1,0(t4)
d4002188:	34c5000c 	ori	a1,a2,0xc
d400218c:	8ca40000 	lw	a0,0(a1)
d4002190:	34c60010 	ori	a2,a2,0x10
d4002194:	00993824 	and	a3,a0,t9
d4002198:	aca70000 	sw	a3,0(a1)
d400219c:	8cc20000 	lw	v0,0(a2)
d40021a0:	3c0a0002 	lui	t2,0x2
d40021a4:	34434000 	ori	v1,v0,0x4000
d40021a8:	acc30000 	sw	v1,0(a2)
d40021ac:	8cb80000 	lw	t8,0(a1)
d40021b0:	000a3827 	nor	a3,zero,t2
d40021b4:	03197824 	and	t7,t8,t9
d40021b8:	acaf0000 	sw	t7,0(a1)
d40021bc:	8d8e0000 	lw	t6,0(t4)
d40021c0:	01c76824 	and	t5,t6,a3
d40021c4:	ad8d0000 	sw	t5,0(t4)
d40021c8:	8cab0000 	lw	t3,0(a1)
d40021cc:	01674824 	and	t1,t3,a3
d40021d0:	aca90000 	sw	t1,0(a1)
d40021d4:	8cc80000 	lw	t0,0(a2)
d40021d8:	010a2025 	or	a0,t0,t2
d40021dc:	acc40000 	sw	a0,0(a2)
d40021e0:	8ca20000 	lw	v0,0(a1)
d40021e4:	00471824 	and	v1,v0,a3
d40021e8:	aca30000 	sw	v1,0(a1)
d40021ec:	03e00008 	jr	ra
d40021f0:	00000000 	nop

d40021f4 <_cal_keyval>:
d40021f4:	00004821 	move	t1,zero
d40021f8:	00004021 	move	t0,zero
d40021fc:	2407000f 	li	a3,15
d4002200:	30820001 	andi	v0,a0,0x1
d4002204:	50400014 	beqzl	v0,d4002258 <_cal_keyval+0x64>
d4002208:	24e7ffff 	addiu	a3,a3,-1
d400220c:	24050001 	li	a1,1
d4002210:	01051804 	sllv	v1,a1,t0
d4002214:	240a0100 	li	t2,256
d4002218:	106a0040 	beq	v1,t2,d400231c <_cal_keyval+0x128>
d400221c:	00003021 	move	a2,zero
d4002220:	2c6b0101 	sltiu	t3,v1,257
d4002224:	51600011 	beqzl	t3,d400226c <_cal_keyval+0x78>
d4002228:	24021000 	li	v0,4096
d400222c:	240c0004 	li	t4,4
d4002230:	106c003c 	beq	v1,t4,d4002324 <_cal_keyval+0x130>
d4002234:	2c6d0005 	sltiu	t5,v1,5
d4002238:	11a0001a 	beqz	t5,d40022a4 <_cal_keyval+0xb0>
d400223c:	240e0040 	li	t6,64
d4002240:	1065003c 	beq	v1,a1,d4002334 <_cal_keyval+0x140>
d4002244:	24050002 	li	a1,2
d4002248:	50650001 	beql	v1,a1,d4002250 <_cal_keyval+0x5c>
d400224c:	24060100 	li	a2,256
d4002250:	01264825 	or	t1,t1,a2
d4002254:	24e7ffff 	addiu	a3,a3,-1
d4002258:	00042042 	srl	a0,a0,0x1
d400225c:	04e1ffe8 	bgez	a3,d4002200 <_cal_keyval+0xc>
d4002260:	25080001 	addiu	t0,t0,1
d4002264:	03e00008 	jr	ra
d4002268:	01201021 	move	v0,t1
d400226c:	1062002f 	beq	v1,v0,d400232c <_cal_keyval+0x138>
d4002270:	2c6a1001 	sltiu	t2,v1,4097
d4002274:	11400014 	beqz	t2,d40022c8 <_cal_keyval+0xd4>
d4002278:	240e4000 	li	t6,16384
d400227c:	240b0400 	li	t3,1024
d4002280:	106b002e 	beq	v1,t3,d400233c <_cal_keyval+0x148>
d4002284:	2c6c0401 	sltiu	t4,v1,1025
d4002288:	11800020 	beqz	t4,d400230c <_cal_keyval+0x118>
d400228c:	24050800 	li	a1,2048
d4002290:	240d0200 	li	t5,512
d4002294:	506dffee 	beql	v1,t5,d4002250 <_cal_keyval+0x5c>
d4002298:	24060800 	li	a2,2048
d400229c:	1000ffed 	b	d4002254 <_cal_keyval+0x60>
d40022a0:	01264825 	or	t1,t1,a2
d40022a4:	106e0029 	beq	v1,t6,d400234c <_cal_keyval+0x158>
d40022a8:	2c6f0041 	sltiu	t7,v1,65
d40022ac:	11e00013 	beqz	t7,d40022fc <_cal_keyval+0x108>
d40022b0:	24190080 	li	t9,128
d40022b4:	24180008 	li	t8,8
d40022b8:	5078ffe5 	beql	v1,t8,d4002250 <_cal_keyval+0x5c>
d40022bc:	3c060100 	lui	a2,0x100
d40022c0:	1000ffe4 	b	d4002254 <_cal_keyval+0x60>
d40022c4:	01264825 	or	t1,t1,a2
d40022c8:	106e001e 	beq	v1,t6,d4002344 <_cal_keyval+0x150>
d40022cc:	2c6f4001 	sltiu	t7,v1,16385
d40022d0:	11e00006 	beqz	t7,d40022ec <_cal_keyval+0xf8>
d40022d4:	34198000 	li	t9,0x8000
d40022d8:	24182000 	li	t8,8192
d40022dc:	5078ffdc 	beql	v1,t8,d4002250 <_cal_keyval+0x5c>
d40022e0:	24060040 	li	a2,64
d40022e4:	1000ffdb 	b	d4002254 <_cal_keyval+0x60>
d40022e8:	01264825 	or	t1,t1,a2
d40022ec:	5079ffd8 	beql	v1,t9,d4002250 <_cal_keyval+0x5c>
d40022f0:	24060010 	li	a2,16
d40022f4:	1000ffd7 	b	d4002254 <_cal_keyval+0x60>
d40022f8:	01264825 	or	t1,t1,a2
d40022fc:	5079ffd4 	beql	v1,t9,d4002250 <_cal_keyval+0x5c>
d4002300:	24060008 	li	a2,8
d4002304:	1000ffd3 	b	d4002254 <_cal_keyval+0x60>
d4002308:	01264825 	or	t1,t1,a2
d400230c:	5065ffd0 	beql	v1,a1,d4002250 <_cal_keyval+0x5c>
d4002310:	24062000 	li	a2,8192
d4002314:	1000ffcf 	b	d4002254 <_cal_keyval+0x60>
d4002318:	01264825 	or	t1,t1,a2
d400231c:	1000ffcc 	b	d4002250 <_cal_keyval+0x5c>
d4002320:	24060400 	li	a2,1024
d4002324:	1000ffca 	b	d4002250 <_cal_keyval+0x5c>
d4002328:	3c060200 	lui	a2,0x200
d400232c:	1000ffc8 	b	d4002250 <_cal_keyval+0x5c>
d4002330:	24060080 	li	a2,128
d4002334:	1000ffc6 	b	d4002250 <_cal_keyval+0x5c>
d4002338:	24060200 	li	a2,512
d400233c:	1000ffc4 	b	d4002250 <_cal_keyval+0x5c>
d4002340:	24061000 	li	a2,4096
d4002344:	1000ffc2 	b	d4002250 <_cal_keyval+0x5c>
d4002348:	24060020 	li	a2,32
d400234c:	1000ffc0 	b	d4002250 <_cal_keyval+0x5c>
d4002350:	24060004 	li	a2,4

d4002354 <deal_data_spi_to_key>:
d4002354:	27bdffb0 	addiu	sp,sp,-80
d4002358:	afb10044 	sw	s1,68(sp)
d400235c:	27b10020 	addiu	s1,sp,32
d4002360:	afb20048 	sw	s2,72(sp)
d4002364:	afb00040 	sw	s0,64(sp)
d4002368:	24050001 	li	a1,1
d400236c:	00808021 	move	s0,a0
d4002370:	27b20030 	addiu	s2,sp,48
d4002374:	afbf004c 	sw	ra,76(sp)
d4002378:	0d0005d2 	jal	d4001748 <key_init_default_value>
d400237c:	02202021 	move	a0,s1
d4002380:	24050002 	li	a1,2
d4002384:	0d0005d2 	jal	d4001748 <key_init_default_value>
d4002388:	02402021 	move	a0,s2
d400238c:	3203ffff 	andi	v1,s0,0xffff
d4002390:	240200c0 	li	v0,192
d4002394:	00108402 	srl	s0,s0,0x10
d4002398:	27a40010 	addiu	a0,sp,16
d400239c:	12020013 	beq	s0,v0,d40023ec <deal_data_spi_to_key+0x98>
d40023a0:	00002821 	move	a1,zero
d40023a4:	10620011 	beq	v1,v0,d40023ec <deal_data_spi_to_key+0x98>
d40023a8:	00000000 	nop
d40023ac:	0d00087d 	jal	d40021f4 <_cal_keyval>
d40023b0:	00602021 	move	a0,v1
d40023b4:	02002021 	move	a0,s0
d40023b8:	0d00087d 	jal	d40021f4 <_cal_keyval>
d40023bc:	afa20024 	sw	v0,36(sp)
d40023c0:	02202021 	move	a0,s1
d40023c4:	0d0005d9 	jal	d4001764 <process_ps_handle_key>
d40023c8:	afa20034 	sw	v0,52(sp)
d40023cc:	0d0005d9 	jal	d4001764 <process_ps_handle_key>
d40023d0:	02402021 	move	a0,s2
d40023d4:	8fbf004c 	lw	ra,76(sp)
d40023d8:	8fb20048 	lw	s2,72(sp)
d40023dc:	8fb10044 	lw	s1,68(sp)
d40023e0:	8fb00040 	lw	s0,64(sp)
d40023e4:	03e00008 	jr	ra
d40023e8:	27bd0050 	addiu	sp,sp,80
d40023ec:	0d0005d2 	jal	d4001748 <key_init_default_value>
d40023f0:	00000000 	nop
d40023f4:	3c04d400 	lui	a0,0xd400
d40023f8:	3c05d400 	lui	a1,0xd400
d40023fc:	3c07d400 	lui	a3,0xd400
d4002400:	24a530d8 	addiu	a1,a1,12504
d4002404:	24e72ae4 	addiu	a3,a3,10980
d4002408:	2406007a 	li	a2,122
d400240c:	0d0009ff 	jal	d40027fc <printf>
d4002410:	248430b0 	addiu	a0,a0,12464
d4002414:	24020100 	li	v0,256
d4002418:	27a40010 	addiu	a0,sp,16
d400241c:	0d0007d9 	jal	d4001f64 <key_qstore>
d4002420:	afa20014 	sw	v0,20(sp)
d4002424:	27a40010 	addiu	a0,sp,16
d4002428:	0d0007fa 	jal	d4001fe8 <key_qstore_up>
d400242c:	afa00014 	sw	zero,20(sp)
d4002430:	0d0005d9 	jal	d4001764 <process_ps_handle_key>
d4002434:	02202021 	move	a0,s1
d4002438:	0d0005d9 	jal	d4001764 <process_ps_handle_key>
d400243c:	02402021 	move	a0,s2
d4002440:	8fbf004c 	lw	ra,76(sp)
d4002444:	8fb20048 	lw	s2,72(sp)
d4002448:	8fb10044 	lw	s1,68(sp)
d400244c:	8fb00040 	lw	s0,64(sp)
d4002450:	03e00008 	jr	ra
d4002454:	27bd0050 	addiu	sp,sp,80

d4002458 <spi_read>:
d4002458:	27bdffc8 	addiu	sp,sp,-56
d400245c:	3c02b01c 	lui	v0,0xb01c
d4002460:	afb3001c 	sw	s3,28(sp)
d4002464:	34530014 	ori	s3,v0,0x14
d4002468:	afbe0030 	sw	s8,48(sp)
d400246c:	afb7002c 	sw	s7,44(sp)
d4002470:	afb60028 	sw	s6,40(sp)
d4002474:	afb50024 	sw	s5,36(sp)
d4002478:	afb40020 	sw	s4,32(sp)
d400247c:	afbf0034 	sw	ra,52(sp)
d4002480:	afb20018 	sw	s2,24(sp)
d4002484:	afb10014 	sw	s1,20(sp)
d4002488:	afb00010 	sw	s0,16(sp)
d400248c:	0000b021 	move	s6,zero
d4002490:	0000a821 	move	s5,zero
d4002494:	3c140002 	lui	s4,0x2
d4002498:	3c1ed400 	lui	s8,0xd400
d400249c:	0260b821 	move	s7,s3
d40024a0:	10000006 	b	d40024bc <spi_read+0x64>
d40024a4:	00008021 	move	s0,zero
d40024a8:	0d000a05 	jal	d4002814 <udelay>
d40024ac:	00000000 	nop
d40024b0:	2a032711 	slti	v1,s0,10001
d40024b4:	5060002b 	beqzl	v1,d4002564 <spi_read+0x10c>
d40024b8:	27c430e8 	addiu	a0,s8,12520
d40024bc:	8e680000 	lw	t0,0(s3)
d40024c0:	26100001 	addiu	s0,s0,1
d40024c4:	01143024 	and	a2,t0,s4
d40024c8:	10c0fff7 	beqz	a2,d40024a8 <spi_read+0x50>
d40024cc:	24040001 	li	a0,1
d40024d0:	8e6b0000 	lw	t3,0(s3)
d40024d4:	00164840 	sll	t1,s6,0x1
d40024d8:	7d6a0380 	ext	t2,t3,0xe,0x1
d40024dc:	0149b025 	or	s6,t2,t1
d40024e0:	00008021 	move	s0,zero
d40024e4:	02e09021 	move	s2,s7
d40024e8:	10000008 	b	d400250c <spi_read+0xb4>
d40024ec:	2411001f 	li	s1,31
d40024f0:	52b1000c 	beql	s5,s1,d4002524 <spi_read+0xcc>
d40024f4:	26b50001 	addiu	s5,s5,1
d40024f8:	0d000a05 	jal	d4002814 <udelay>
d40024fc:	00000000 	nop
d4002500:	2a0c2711 	slti	t4,s0,10001
d4002504:	1180002f 	beqz	t4,d40025c4 <spi_read+0x16c>
d4002508:	27c430e8 	addiu	a0,s8,12520
d400250c:	8e590000 	lw	t9,0(s2)
d4002510:	26100001 	addiu	s0,s0,1
d4002514:	0334c024 	and	t8,t9,s4
d4002518:	1700fff5 	bnez	t8,d40024f0 <spi_read+0x98>
d400251c:	24040001 	li	a0,1
d4002520:	26b50001 	addiu	s5,s5,1
d4002524:	2ab00020 	slti	s0,s5,32
d4002528:	1600ffe4 	bnez	s0,d40024bc <spi_read+0x64>
d400252c:	00008021 	move	s0,zero
d4002530:	02c01021 	move	v0,s6
d4002534:	8fbf0034 	lw	ra,52(sp)
d4002538:	8fbe0030 	lw	s8,48(sp)
d400253c:	8fb7002c 	lw	s7,44(sp)
d4002540:	8fb60028 	lw	s6,40(sp)
d4002544:	8fb50024 	lw	s5,36(sp)
d4002548:	8fb40020 	lw	s4,32(sp)
d400254c:	8fb3001c 	lw	s3,28(sp)
d4002550:	8fb20018 	lw	s2,24(sp)
d4002554:	8fb10014 	lw	s1,20(sp)
d4002558:	8fb00010 	lw	s0,16(sp)
d400255c:	03e00008 	jr	ra
d4002560:	27bd0038 	addiu	sp,sp,56
d4002564:	0d0009ff 	jal	d40027fc <printf>
d4002568:	02a02821 	move	a1,s5
d400256c:	3c04d400 	lui	a0,0xd400
d4002570:	3c05d400 	lui	a1,0xd400
d4002574:	3c07d400 	lui	a3,0xd400
d4002578:	248430f8 	addiu	a0,a0,12536
d400257c:	24a530d8 	addiu	a1,a1,12504
d4002580:	24e72afc 	addiu	a3,a3,11004
d4002584:	240600a0 	li	a2,160
d4002588:	0d0009ff 	jal	d40027fc <printf>
d400258c:	00000000 	nop
d4002590:	8fbf0034 	lw	ra,52(sp)
d4002594:	8fbe0030 	lw	s8,48(sp)
d4002598:	8fb7002c 	lw	s7,44(sp)
d400259c:	8fb60028 	lw	s6,40(sp)
d40025a0:	8fb50024 	lw	s5,36(sp)
d40025a4:	8fb40020 	lw	s4,32(sp)
d40025a8:	8fb3001c 	lw	s3,28(sp)
d40025ac:	8fb20018 	lw	s2,24(sp)
d40025b0:	8fb10014 	lw	s1,20(sp)
d40025b4:	8fb00010 	lw	s0,16(sp)
d40025b8:	00001021 	move	v0,zero
d40025bc:	03e00008 	jr	ra
d40025c0:	27bd0038 	addiu	sp,sp,56
d40025c4:	0d0009ff 	jal	d40027fc <printf>
d40025c8:	02a02821 	move	a1,s5
d40025cc:	3c0fd400 	lui	t7,0xd400
d40025d0:	3c0ed400 	lui	t6,0xd400
d40025d4:	3c0dd400 	lui	t5,0xd400
d40025d8:	25e43124 	addiu	a0,t7,12580
d40025dc:	25c530d8 	addiu	a1,t6,12504
d40025e0:	25a72afc 	addiu	a3,t5,11004
d40025e4:	1000ffe8 	b	d4002588 <spi_read+0x130>
d40025e8:	240600b3 	li	a2,179

d40025ec <SIRQ0_irq>:
d40025ec:	27bdffe8 	addiu	sp,sp,-24
d40025f0:	afbf0014 	sw	ra,20(sp)
d40025f4:	0d000916 	jal	d4002458 <spi_read>
d40025f8:	afb00010 	sw	s0,16(sp)
d40025fc:	0d0008d5 	jal	d4002354 <deal_data_spi_to_key>
d4002600:	00402021 	move	a0,v0
d4002604:	3c06b002 	lui	a2,0xb002
d4002608:	36040043 	ori	a0,s0,0x43
d400260c:	34c20018 	ori	v0,a2,0x18
d4002610:	8fbf0014 	lw	ra,20(sp)
d4002614:	8fb00010 	lw	s0,16(sp)
d4002618:	ac440000 	sw	a0,0(v0)
d400261c:	34c50014 	ori	a1,a2,0x14
d4002620:	24030701 	li	v1,1793
d4002624:	00001021 	move	v0,zero
d4002628:	27bd0018 	addiu	sp,sp,24
d400262c:	aca30000 	sw	v1,0(a1)
d4002630:	03e00008 	jr	ra
d4002634:	00000000 	nop

d4002638 <SIRQ0_init>:
d4002638:	27bdffe0 	addiu	sp,sp,-32
d400263c:	afbf001c 	sw	ra,28(sp)
d4002640:	0d00085c 	jal	d4002170 <spi_init>
d4002644:	afb00018 	sw	s0,24(sp)
d4002648:	3c0ad400 	lui	t2,0xd400
d400264c:	3c08d400 	lui	t0,0xd400
d4002650:	3c02d400 	lui	v0,0xd400
d4002654:	25443148 	addiu	a0,t2,12616
d4002658:	250530d8 	addiu	a1,t0,12504
d400265c:	24472b08 	addiu	a3,v0,11016
d4002660:	0d0009ff 	jal	d40027fc <printf>
d4002664:	240600db 	li	a2,219
d4002668:	3c06b002 	lui	a2,0xb002
d400266c:	34c80018 	ori	t0,a2,0x18
d4002670:	8d090000 	lw	t1,0(t0)
d4002674:	240fff9f 	li	t7,-97
d4002678:	012f2024 	and	a0,t1,t7
d400267c:	34990020 	ori	t9,a0,0x20
d4002680:	241ffff7 	li	ra,-9
d4002684:	033fc024 	and	t8,t9,ra
d4002688:	ad180000 	sw	t8,0(t0)
d400268c:	8d0e0000 	lw	t6,0(t0)
d4002690:	240cffef 	li	t4,-17
d4002694:	01cf6824 	and	t5,t6,t7
d4002698:	35ab0020 	ori	t3,t5,0x20
d400269c:	34c90014 	ori	t1,a2,0x14
d40026a0:	016c1824 	and	v1,t3,t4
d40026a4:	360a0043 	ori	t2,s0,0x43
d40026a8:	24020701 	li	v0,1793
d40026ac:	3c05d400 	lui	a1,0xd400
d40026b0:	3c07d400 	lui	a3,0xd400
d40026b4:	ad030000 	sw	v1,0(t0)
d40026b8:	2404000d 	li	a0,13
d40026bc:	ad0a0000 	sw	t2,0(t0)
d40026c0:	24a525ec 	addiu	a1,a1,9708
d40026c4:	ad220000 	sw	v0,0(t1)
d40026c8:	24e73174 	addiu	a3,a3,12660
d40026cc:	00003021 	move	a2,zero
d40026d0:	0d000a08 	jal	d4002820 <request_irq>
d40026d4:	afa00010 	sw	zero,16(sp)
d40026d8:	3c04d400 	lui	a0,0xd400
d40026dc:	14400005 	bnez	v0,d40026f4 <SIRQ0_init+0xbc>
d40026e0:	24843188 	addiu	a0,a0,12680
d40026e4:	8fbf001c 	lw	ra,28(sp)
d40026e8:	8fb00018 	lw	s0,24(sp)
d40026ec:	03e00008 	jr	ra
d40026f0:	27bd0020 	addiu	sp,sp,32
d40026f4:	8fbf001c 	lw	ra,28(sp)
d40026f8:	8fb00018 	lw	s0,24(sp)
d40026fc:	090009ff 	j	d40027fc <printf>
d4002700:	27bd0020 	addiu	sp,sp,32

d4002704 <SIRQ1_irq>:
d4002704:	27bdffe8 	addiu	sp,sp,-24
d4002708:	afbf0010 	sw	ra,16(sp)
d400270c:	0d000916 	jal	d4002458 <spi_read>
d4002710:	00000000 	nop
d4002714:	0d0008d5 	jal	d4002354 <deal_data_spi_to_key>
d4002718:	00402021 	move	a0,v0
d400271c:	3c04b002 	lui	a0,0xb002
d4002720:	34820014 	ori	v0,a0,0x14
d4002724:	3c030701 	lui	v1,0x701
d4002728:	8fbf0010 	lw	ra,16(sp)
d400272c:	ac430000 	sw	v1,0(v0)
d4002730:	27bd0018 	addiu	sp,sp,24
d4002734:	03e00008 	jr	ra
d4002738:	00001021 	move	v0,zero

d400273c <SIRQ1_init>:
d400273c:	27bdffe0 	addiu	sp,sp,-32
d4002740:	afbf0018 	sw	ra,24(sp)
d4002744:	0d00085c 	jal	d4002170 <spi_init>
d4002748:	00000000 	nop
d400274c:	3c03d400 	lui	v1,0xd400
d4002750:	3c09d400 	lui	t1,0xd400
d4002754:	3c02d400 	lui	v0,0xd400
d4002758:	246431a8 	addiu	a0,v1,12712
d400275c:	252530d8 	addiu	a1,t1,12504
d4002760:	24472b14 	addiu	a3,v0,11028
d4002764:	0d0009ff 	jal	d40027fc <printf>
d4002768:	2406010c 	li	a2,268
d400276c:	3c19b01c 	lui	t9,0xb01c
d4002770:	8f240000 	lw	a0,0(t9)
d4002774:	2418fffd 	li	t8,-3
d4002778:	0098f824 	and	ra,a0,t8
d400277c:	af3f0000 	sw	ra,0(t9)
d4002780:	372d0004 	ori	t5,t9,0x4
d4002784:	8daf0000 	lw	t7,0(t5)
d4002788:	372a001c 	ori	t2,t9,0x1c
d400278c:	01f87024 	and	t6,t7,t8
d4002790:	adae0000 	sw	t6,0(t5)
d4002794:	8d460000 	lw	a2,0(t2)
d4002798:	3c0cffdf 	lui	t4,0xffdf
d400279c:	358bffff 	ori	t3,t4,0xffff
d40027a0:	3c03b002 	lui	v1,0xb002
d40027a4:	00cb4024 	and	t0,a2,t3
d40027a8:	3c090701 	lui	t1,0x701
d40027ac:	34620014 	ori	v0,v1,0x14
d40027b0:	3c05d400 	lui	a1,0xd400
d40027b4:	3c07d400 	lui	a3,0xd400
d40027b8:	ad480000 	sw	t0,0(t2)
d40027bc:	2404000d 	li	a0,13
d40027c0:	ac490000 	sw	t1,0(v0)
d40027c4:	24a52704 	addiu	a1,a1,9988
d40027c8:	24e731d4 	addiu	a3,a3,12756
d40027cc:	00003021 	move	a2,zero
d40027d0:	0d000a08 	jal	d4002820 <request_irq>
d40027d4:	afa00010 	sw	zero,16(sp)
d40027d8:	3c04d400 	lui	a0,0xd400
d40027dc:	14400004 	bnez	v0,d40027f0 <SIRQ1_init+0xb4>
d40027e0:	248431e8 	addiu	a0,a0,12776
d40027e4:	8fbf0018 	lw	ra,24(sp)
d40027e8:	03e00008 	jr	ra
d40027ec:	27bd0020 	addiu	sp,sp,32
d40027f0:	8fbf0018 	lw	ra,24(sp)
d40027f4:	090009ff 	j	d40027fc <printf>
d40027f8:	27bd0020 	addiu	sp,sp,32

d40027fc <printf>:
d40027fc:	3c030001 	lui	v1,0x1
d4002800:	34630032 	ori	v1,v1,0x32
d4002804:	0000000c 	syscall	# syscall 0x00010032 printf

d4002808 <mdelay>:
d4002808:	3c030001 	lui	v1,0x1
d400280c:	34630035 	ori	v1,v1,0x35
d4002810:	0000000c 	syscall	# syscall 0x00010035 mdelay

d4002814 <udelay>:
d4002814:	3c030001 	lui	v1,0x1
d4002818:	34630036 	ori	v1,v1,0x36
d400281c:	0000000c 	syscall	# syscall 0x00010036 udelay

d4002820 <request_irq>:
d4002820:	3c030002 	lui	v1,0x2
d4002824:	34630017 	ori	v1,v1,0x17
d4002828:	0000000c 	syscall	# syscall 0x00020017 request_irq

d400282c <memcpy>:
d400282c:	3c030002 	lui	v1,0x2
d4002830:	34630002 	ori	v1,v1,0x2
d4002834:	0000000c 	syscall	# syscall 0x00020002 memcpy

d4002838 <memset>:
d4002838:	3c030002 	lui	v1,0x2
d400283c:	34630003 	ori	v1,v1,0x3
d4002840:	0000000c 	syscall	# syscall 0x00020003 memset

d4002844 <register_chrdev>:
d4002844:	3c030002 	lui	v1,0x2
d4002848:	34630025 	ori	v1,v1,0x25
d400284c:	0000000c 	syscall	# syscall 0x00020025 register_chrdev

d4002850 <unregister_chrdev>:
d4002850:	3c030002 	lui	v1,0x2
d4002854:	34630026 	ori	v1,v1,0x26
d4002858:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev

d400285c <driver_register>:
d400285c:	3c030002 	lui	v1,0x2
d4002860:	34630032 	ori	v1,v1,0x32
d4002864:	0000000c 	syscall	# syscall 0x00020032 driver_register

d4002868 <driver_unregister>:
d4002868:	3c030002 	lui	v1,0x2
d400286c:	34630033 	ori	v1,v1,0x33
d4002870:	0000000c 	syscall	# syscall 0x00020033 driver_unregister

d4002874 <kernel_sym>:
d4002874:	3c030002 	lui	v1,0x2
d4002878:	3463003e 	ori	v1,v1,0x3e
d400287c:	0000000c 	syscall	# syscall 0x0002003e kernel_sym

d4002880 <init_timer>:
d4002880:	3c030002 	lui	v1,0x2
d4002884:	3463003f 	ori	v1,v1,0x3f
d4002888:	0000000c 	syscall	# syscall 0x0002003f init_timer

d400288c <mod_timer>:
d400288c:	3c030002 	lui	v1,0x2
d4002890:	34630041 	ori	v1,v1,0x41
d4002894:	0000000c 	syscall	# syscall 0x00020041 mod_timer

d4002898 <del_timer_sync>:
d4002898:	3c030002 	lui	v1,0x2
d400289c:	34630043 	ori	v1,v1,0x43
d40028a0:	0000000c 	syscall	# syscall 0x00020043 del_timer_sync

d40028a4 <multip_get_pinowner>:
d40028a4:	3c03001a 	lui	v1,0x1a
d40028a8:	34630002 	ori	v1,v1,0x2
d40028ac:	0000000c 	syscall	# syscall 0x001a0002 multip_get_pinowner

d40028b0 <multip_release_pinowner>:
d40028b0:	3c03001a 	lui	v1,0x1a
d40028b4:	34630003 	ori	v1,v1,0x3
d40028b8:	0000000c 	syscall	# syscall 0x001a0003 multip_release_pinowner

d40028bc <enable_module_clk>:
d40028bc:	3c03001a 	lui	v1,0x1a
d40028c0:	34630004 	ori	v1,v1,0x4
d40028c4:	0000000c 	syscall	# syscall 0x001a0004 enable_module_clk

d40028c8 <disable_module_clk>:
d40028c8:	3c03001a 	lui	v1,0x1a
d40028cc:	34630005 	ori	v1,v1,0x5
d40028d0:	0000000c 	syscall	# syscall 0x001a0005 disable_module_clk

d40028d4 <get_gpio>:
d40028d4:	3c03001a 	lui	v1,0x1a
d40028d8:	34630009 	ori	v1,v1,0x9
d40028dc:	0000000c 	syscall	# syscall 0x001a0009 get_gpio

d40028e0 <__func__.9>:
d40028e0:	6961775f 63745f74 00000062              _wait_tcb...

d40028ec <__func__.10>:
d40028ec:	5f633269 706f7473 00000000              i2c_stop....

d40028f8 <__func__.8>:
d40028f8:	5f633269 64616572 7479625f 00000065     i2c_read_byte...

d4002908 <__func__.7>:
d4002908:	5f633269 73747570 00000000              i2c_puts....

d4002914 <__func__.6>:
d4002914:	5f633269 73746567 00000000              i2c_gets....

d4002920 <__func__.5>:
d4002920:	5f633269 74697277 6e6f5f65 65725f65     i2c_write_one_re
d4002930:	00000067                                g...

d4002934 <__func__.4>:
d4002934:	5f633269 74697277 6e6f5f65 65725f65     i2c_write_one_re
d4002944:	00003167                                g1..

d4002948 <__func__.1>:
d4002948:	5f633269 64616572 656e6f5f 6765725f     i2c_read_one_reg
d4002958:	00000000                                ....

d400295c <__func__.0>:
d400295c:	5f633269 74696e69 00000000              i2c_init....

d4002968 <__FUNCTION__.2>:
d4002968:	5f633269 64616572 656e6f5f 6765725f     i2c_read_one_reg
d4002978:	00000031                                1...

d400297c <__func__.3>:
d400297c:	5f633269 64616572 656e6f5f 6765725f     i2c_read_one_reg
d400298c:	00000031                                1...

d4002990 <__func__.0>:
d4002990:	5f79656b 75646f6d 695f656c 0074696e     key_module_init.

d40029a0 <adc_key_maps>:
d40029a0:	00000000 00000002 00000200 00000003     ................
d40029b0:	00000009 00000008 0000000a 00000010     ................
d40029c0:	00000004 00000011 00000015 00200000     .............. .
d40029d0:	00000016 0000001c 00000100 0000001d     ................
d40029e0:	00000023 00000002 00000024 0000002b     #.......$...+...
d40029f0:	00000001 0000002c 00000032 00000000     ....,...2.......
d4002a00:	00000033 00000037 00000000 00000038     3...7.......8...
d4002a10:	0000003c 00000000                       <.......

d4002a18 <ir_key_map>:
d4002a18:	00000023 00200000 00000024 00100000     #..... .$.......
d4002a28:	00000025 00000010 00000026 00000040     %.......&...@...
d4002a38:	00000027 00000400 00000028 00000080     '.......(.......
d4002a48:	00000029 00000020 0000002a 00000002     )... ...*.......
d4002a58:	0000002b 00000001 0000002f 00004000     +......./....@..
d4002a68:	00000030 00001000 000000ff 00000000     0...............
d4002a78:	000000ff 00000000 000000ff 00000000     ................
d4002a88:	000000ff 00000000 000000ff 00000000     ................
d4002a98:	000000ff 00000000 000000ff 00000000     ................
d4002aa8:	000000ff 00000000 000000ff 00000000     ................

d4002ab8 <__func__.1>:
d4002ab8:	6572635f 5f657461 5f79656b 6e616373     _create_key_scan
d4002ac8:	6d69745f 00007265                       _timer..

d4002ad0 <__func__.0>:
d4002ad0:	5f79656b 656c6572 5f657361 656e6e69     key_release_inne
d4002ae0:	00000072                                r...

d4002ae4 <__FUNCTION__.3>:
d4002ae4:	6c616564 7461645f 70735f61 6f745f69     deal_data_spi_to
d4002af4:	79656b5f 00000000                       _key....

d4002afc <__FUNCTION__.2>:
d4002afc:	5f697073 64616572 00000000              spi_read....

d4002b08 <__FUNCTION__.1>:
d4002b08:	51524953 6e695f30 00007469              SIRQ0_init..

d4002b14 <__FUNCTION__.0>:
d4002b14:	51524953 6e695f31 00007469 4f525245     SIRQ1_init..ERRO
d4002b24:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d4002b34:	2d2d7325 0a0a202d 656d6974 74756f20     %s--- ..time out
d4002b44:	2e2e2e2e 2e2e2e2e 2e2e2e2e 00000a2e     ................
d4002b54:	5f633269 6d6d6f63 0000632e 4f525245     i2c_comm.c..ERRO
d4002b64:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d4002b74:	2d2d7325 0a0a202d 656d6974 74756f20     %s--- ..time out
d4002b84:	2e2e2e2e 2e2e2e2e 0a2e2e2e 00000000     ................
d4002b94:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d4002ba4:	2c64252c 2d2d7325 0a0a202d 64616572     ,%d,%s--- ..read
d4002bb4:	72726520 2e2e2e2e 2e2e2e2e 0a2e2e2e      err............
d4002bc4:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d4002bd4:	73252d29 2c64252c 2d2d7325 0a0a202d     )-%s,%d,%s--- ..
d4002be4:	72617473 72652074 2e2e0a72 2e2e2e2e     start err.......
d4002bf4:	2e2e2e2e 2e2e2e2e 0000000a 4f525245     ............ERRO
d4002c04:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d4002c14:	2d2d7325 0a0a202d 74697277 72652065     %s--- ..write er
d4002c24:	2e2e0a72 2e2e2e2e 2e2e2e2e 2e2e2e2e     r...............
d4002c34:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d4002c44:	73252d29 2c64252c 2d2d7325 0a0a202d     )-%s,%d,%s--- ..
d4002c54:	64616572 72726520 2e2e2e2e 2e2e2e2e     read err........
d4002c64:	2e2e2e2e 0a0a2e2e 00000000 4f525245     ............ERRO
d4002c74:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d4002c84:	2d2d7325 0a0a202d 72617473 72652074     %s--- ..start er
d4002c94:	2e2e2e72 2e2e2e2e 2e2e2e2e 0a2e2e2e     r...............
d4002ca4:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d4002cb4:	73252d29 2c64252c 2d2d7325 770a202d     )-%s,%d,%s--- .w
d4002cc4:	65746972 72652031 2e2e2e72 2e2e2e2e     rite1 err.......
d4002cd4:	2e2e2e2e 0a2e2e2e 00000000 4f525245     ............ERRO
d4002ce4:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d4002cf4:	2d2d7325 770a202d 65746972 72652032     %s--- .write2 er
d4002d04:	2e2e2e72 2e2e2e2e 2e2e2e2e 0a2e2e2e     r...............
d4002d14:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d4002d24:	73252d29 2c64252c 2d2d7325 770a202d     )-%s,%d,%s--- .w
d4002d34:	65746972 72652033 2e2e2e72 2e2e2e2e     rite3 err.......
d4002d44:	2e2e2e2e 0a2e2e2e 00000000 4f525245     ............ERRO
d4002d54:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d4002d64:	2d2d7325 730a202d 74726174 72726520     %s--- .start err
d4002d74:	2e2e2e2e 2e2e2e2e 2e2e2e2e 000a2e2e     ................
d4002d84:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d4002d94:	2c64252c 2d2d7325 770a202d 65746972     ,%d,%s--- .write
d4002da4:	72726520 2e2e2e2e 2e2e2e2e 2e2e2e2e      err............
d4002db4:	000a2e2e 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d4002dc4:	73252d29 2c64252c 2d2d7325 720a202d     )-%s,%d,%s--- .r
d4002dd4:	61747365 65207472 2e2e7272 2e2e2e2e     estart err......
d4002de4:	2e2e2e2e 2e2e2e2e 0000000a 4f525245     ............ERRO
d4002df4:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d4002e04:	2d2d7325 720a202d 20646165 2e727265     %s--- .read err.
d4002e14:	2e2e2e2e 2e2e2e2e 2e2e2e2e 00000a2e     ................
d4002e24:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d4002e34:	2c64252c 2d2d7325 0a0a202d 20746567     ,%d,%s--- ..get 
d4002e44:	5f444f4d 20433249 206e6970 2e727265     MOD_I2C pin err.
d4002e54:	2e2e2e2e 2e2e2e2e 000a0a2e 6570200a     ............. pe
d4002e64:	20726574 72617473 b0a7ca74 732520dc     ter start.... %s
d4002e74:	7525203a 2522203a 66202273 74636e75     : %u: "%s" funct
d4002e84:	2e6e6f69 00000000 6570200a 20726574     ion...... peter 
d4002e94:	6972776e a7ca6574 2520dcb0 25203a73     nwrite.... %s: %
d4002ea4:	22203a75 20227325 636e7566 6e6f6974     u: "%s" function
d4002eb4:	0000002e 6570200a 20726574 7365726e     ..... peter nres
d4002ec4:	74726174 dcb0a7ca 3a732520 3a752520     tart.... %s: %u:
d4002ed4:	73252220 75662022 6974636e 002e6e6f      "%s" function..
d4002ee4:	6570200a 20726574 6165726e b0a7ca64     . peter nread...
d4002ef4:	732520dc 7525203a 2522203a 66202273     . %s: %u: "%s" f
d4002f04:	74636e75 2e6e6f69 00000000 c1e4b10a     unction.........
d4002f14:	746164bf 75625f61 203d2066 000a6425     .data_buf = %d..
d4002f24:	c1e4b10a 676572bf 6464615f 203d2072     .....reg_addr = 
d4002f34:	000a6425 0079656b 5f79656b 2e767264     %d..key.key_drv.
d4002f44:	00000063 4f525245 72652852 3d6f6e72     c...ERROR(errno=
d4002f54:	73252d29 2c64252c 2d2d7325 6163202d     )-%s,%d,%s--- ca
d4002f64:	2074276e 69676572 72657473 69726420     n't register dri
d4002f74:	20726576 000a7325 4f525245 72652852     ver %s..ERROR(er
d4002f84:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d4002f94:	7562202d 6e6f7474 6163203a 2074276e     - button: can't 
d4002fa4:	20746567 6f6a616d 64252072 00000a0a     get major %d....
d4002fb4:	72726520 61747320 6f207574 72756363      err statu occur
d4002fc4:	6d742073 203d2070 0a207825 00000000     s tmp = %x .....
d4002fd4:	2079656b 65776f70 6e6f2072 2066666f     key power onoff 
d4002fe4:	676e6f6c 65727020 000a7373 2079656b     long press..key 
d4002ff4:	65776f70 6e6f2072 2066666f 73657270     power onoff pres
d4003004:	00000a73 5f44454c 0059454b 6666696a     s...LED_KEY.jiff
d4003014:	00736569 5f79656b 656e6e69 00632e72     ies.key_inner.c.
d4003024:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d4003034:	2c64252c 2d2d7325 656b202d 6c656e72     ,%d,%s--- kernel
d4003044:	6d79735f 6a5f6720 69666669 69207365     _sym g_jiffies i
d4003054:	554e2073 000a4c4c 4f525245 72652852     s NULL..ERROR(er
d4003064:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d4003074:	6f6d202d 656c7564 65706f5f 6f635f6e     - module_open_co
d4003084:	20746e75 20736168 7a206562 2c6f7265     unt has be zero,
d4003094:	6f6c6320 29286573 726f6d20 68742065      close() more th
d40030a4:	6f206e61 286e6570 00000a29 6570200a     an open().... pe
d40030b4:	20726574 f6b3cbcd b7cfced3 3a732520     ter ........ %s:
d40030c4:	3a752520 73252220 75662022 6974636e      %u: "%s" functi
d40030d4:	002e6e6f 5f79656b 5f697073 76616c73     on..key_spi_slav
d40030e4:	00632e65 c1e4b10a 3d2069bf 0a642520     e.c......i = %d.
d40030f4:	00000000 5053200a 4c435f49 303d3d4b     ..... SPI_CLK==0
d4003104:	caacb320 732520b1 7525203a 2522203a      .... %s: %u: "%
d4003114:	66202273 74636e75 2e6e6f69 00000000     s" function.....
d4003124:	6570200a 20726574 b1caacb3 3a732520     . peter .... %s:
d4003134:	3a752520 73252220 75662022 6974636e      %u: "%s" functi
d4003144:	002e6e6f d0d6200a b330cfb6 bbbccaf5     on... ....0.....
d4003154:	6e4520af 20726574 203a7325 203a7525     . Enter %s: %u: 
d4003164:	22732522 6e756620 6f697463 00002e6e     "%s" function...
d4003174:	72657375 7478655f 616e7265 72695f6c     user_external_ir
d4003184:	00003071 2a2a2a2a 2a2a2a2a c7eac920     q0..******** ...
d4003194:	495320eb 20305152 cfb6d0d6 dcb0a7ca     . SIRQ0 ........
d40031a4:	0000000a d0d6200a b331cfb6 bbbccaf5     ..... ....1.....
d40031b4:	6e4520af 20726574 203a7325 203a7525     . Enter %s: %u: 
d40031c4:	22732522 6e756620 6f697463 00002e6e     "%s" function...
d40031d4:	72657375 7478655f 616e7265 72695f6c     user_external_ir
d40031e4:	00003171 2a2a2a2a 2a2a2a2a c7eac920     q1..******** ...
d40031f4:	495320eb 20315152 cfb6d0d6 dcb0a7ca     . SIRQ1 ........
d4003204:	                                         ..
