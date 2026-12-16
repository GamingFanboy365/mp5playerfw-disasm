# watchdog.ko
# sha256 df3a1d77e56f34ce90393e5c44c1999f7dfc3c5f669972aaeabfe123eea98d54
# architecture: mips:isa32r2, flags 0x00000002:
# EXEC_P
# start address 0xca0009b0
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         00000bec  ca000000  ca000000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 __ksymtab_strings 00000064  ca000bec  ca000bec  00000c60  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   2 __ksymtab     00000028  ca000c50  ca000c50  00000cc4  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   3 .data         00000024  ca001000  ca001000  00000cec  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .gnu.linkonce.this_module 0000008c  ca001024  ca001024  00000d10  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   5 .bss          0000002c  ca0010b0  ca0010b0  00000d9c  2**2
#                   ALLOC
#   6 .reginfo      00000018  00000000  00000000  00000d9c  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   7 .mdebug.abi32 00000000  00000000  00000000  00000db4  2**0
#                   CONTENTS, READONLY



Disassembly of section .text:

ca000000 <.text>:
ca000000:	27bdffe0 	addiu	sp,sp,-32
ca000004:	afbf001c 	sw	ra,28(sp)
ca000008:	afbe0018 	sw	s8,24(sp)
ca00000c:	03a0f021 	move	s8,sp
ca000010:	3c02ca00 	lui	v0,0xca00
ca000014:	8c4410b4 	lw	a0,4276(v0)
ca000018:	00002821 	move	a1,zero
ca00001c:	27c60010 	addiu	a2,s8,16
ca000020:	0e8002b2 	jal	0xca000ac8 <OSSemPend>
ca000024:	00000000 	nop
ca000028:	03c0e821 	move	sp,s8
ca00002c:	8fbf001c 	lw	ra,28(sp)
ca000030:	8fbe0018 	lw	s8,24(sp)
ca000034:	27bd0020 	addiu	sp,sp,32
ca000038:	03e00008 	jr	ra
ca00003c:	00000000 	nop
ca000040:	27bdffe8 	addiu	sp,sp,-24
ca000044:	afbf0014 	sw	ra,20(sp)
ca000048:	afbe0010 	sw	s8,16(sp)
ca00004c:	03a0f021 	move	s8,sp
ca000050:	3c02ca00 	lui	v0,0xca00
ca000054:	8c4410b4 	lw	a0,4276(v0)
ca000058:	0e8002b5 	jal	0xca000ad4 <OSSemPost>
ca00005c:	00000000 	nop
ca000060:	03c0e821 	move	sp,s8
ca000064:	8fbf0014 	lw	ra,20(sp)
ca000068:	8fbe0010 	lw	s8,16(sp)
ca00006c:	27bd0018 	addiu	sp,sp,24
ca000070:	03e00008 	jr	ra
ca000074:	00000000 	nop
ca000078:	27bdffe0 	addiu	sp,sp,-32
ca00007c:	afbf001c 	sw	ra,28(sp)
ca000080:	afbe0018 	sw	s8,24(sp)
ca000084:	03a0f021 	move	s8,sp
ca000088:	24040001 	li	a0,1
ca00008c:	0e8002ac 	jal	0xca000ab0 <OSSemCreate>
ca000090:	00000000 	nop
ca000094:	00401821 	move	v1,v0
ca000098:	3c02ca00 	lui	v0,0xca00
ca00009c:	ac4310b4 	sw	v1,4276(v0)
ca0000a0:	3c02ca00 	lui	v0,0xca00
ca0000a4:	8c4210b4 	lw	v0,4276(v0)
ca0000a8:	14400005 	bnez	v0,0xca0000c0
ca0000ac:	00000000 	nop
ca0000b0:	2402ffff 	li	v0,-1
ca0000b4:	afc20010 	sw	v0,16(s8)
ca0000b8:	10000002 	b	0xca0000c4
ca0000bc:	00000000 	nop
ca0000c0:	afc00010 	sw	zero,16(s8)
ca0000c4:	8fc20010 	lw	v0,16(s8)
ca0000c8:	03c0e821 	move	sp,s8
ca0000cc:	8fbf001c 	lw	ra,28(sp)
ca0000d0:	8fbe0018 	lw	s8,24(sp)
ca0000d4:	27bd0020 	addiu	sp,sp,32
ca0000d8:	03e00008 	jr	ra
ca0000dc:	00000000 	nop
ca0000e0:	27bdffe0 	addiu	sp,sp,-32
ca0000e4:	afbf001c 	sw	ra,28(sp)
ca0000e8:	afbe0018 	sw	s8,24(sp)
ca0000ec:	03a0f021 	move	s8,sp
ca0000f0:	3c02ca00 	lui	v0,0xca00
ca0000f4:	8c4410b4 	lw	a0,4276(v0)
ca0000f8:	24050001 	li	a1,1
ca0000fc:	27c60010 	addiu	a2,s8,16
ca000100:	0e8002af 	jal	0xca000abc <OSSemDel>
ca000104:	00000000 	nop
ca000108:	03c0e821 	move	sp,s8
ca00010c:	8fbf001c 	lw	ra,28(sp)
ca000110:	8fbe0018 	lw	s8,24(sp)
ca000114:	27bd0020 	addiu	sp,sp,32
ca000118:	03e00008 	jr	ra
ca00011c:	00000000 	nop
ca000120:	27bdffd8 	addiu	sp,sp,-40
ca000124:	afbf0024 	sw	ra,36(sp)
ca000128:	afbe0020 	sw	s8,32(sp)
ca00012c:	03a0f021 	move	s8,sp
ca000130:	0e800000 	jal	0xca000000
ca000134:	00000000 	nop
ca000138:	afc00010 	sw	zero,16(s8)
ca00013c:	3c02ca00 	lui	v0,0xca00
ca000140:	8fc30010 	lw	v1,16(s8)
ca000144:	8c421000 	lw	v0,4096(v0)
ca000148:	0062102a 	slt	v0,v1,v0
ca00014c:	10400026 	beqz	v0,0xca0001e8
ca000150:	00000000 	nop
ca000154:	8fc20010 	lw	v0,16(s8)
ca000158:	00021880 	sll	v1,v0,0x2
ca00015c:	3c02ca00 	lui	v0,0xca00
ca000160:	8c4210d4 	lw	v0,4308(v0)
ca000164:	00621021 	addu	v0,v1,v0
ca000168:	8c420000 	lw	v0,0(v0)
ca00016c:	afc20014 	sw	v0,20(s8)
ca000170:	8fc20014 	lw	v0,20(s8)
ca000174:	10400017 	beqz	v0,0xca0001d4
ca000178:	00000000 	nop
ca00017c:	8fc20014 	lw	v0,20(s8)
ca000180:	8c420000 	lw	v0,0(v0)
ca000184:	10400013 	beqz	v0,0xca0001d4
ca000188:	00000000 	nop
ca00018c:	8fc20014 	lw	v0,20(s8)
ca000190:	8fc30014 	lw	v1,20(s8)
ca000194:	8c440004 	lw	a0,4(v0)
ca000198:	8c620000 	lw	v0,0(v1)
ca00019c:	0044102b 	sltu	v0,v0,a0
ca0001a0:	10400007 	beqz	v0,0xca0001c0
ca0001a4:	00000000 	nop
ca0001a8:	0e800010 	jal	0xca000040
ca0001ac:	00000000 	nop
ca0001b0:	2402ffff 	li	v0,-1
ca0001b4:	afc20018 	sw	v0,24(s8)
ca0001b8:	1000000e 	b	0xca0001f4
ca0001bc:	00000000 	nop
ca0001c0:	8fc30014 	lw	v1,20(s8)
ca0001c4:	8fc20014 	lw	v0,20(s8)
ca0001c8:	8c420004 	lw	v0,4(v0)
ca0001cc:	244201f4 	addiu	v0,v0,500
ca0001d0:	ac620004 	sw	v0,4(v1)
ca0001d4:	8fc20010 	lw	v0,16(s8)
ca0001d8:	24420001 	addiu	v0,v0,1
ca0001dc:	afc20010 	sw	v0,16(s8)
ca0001e0:	1000ffd6 	b	0xca00013c
ca0001e4:	00000000 	nop
ca0001e8:	0e800010 	jal	0xca000040
ca0001ec:	00000000 	nop
ca0001f0:	afc00018 	sw	zero,24(s8)
ca0001f4:	8fc20018 	lw	v0,24(s8)
ca0001f8:	03c0e821 	move	sp,s8
ca0001fc:	8fbf0024 	lw	ra,36(sp)
ca000200:	8fbe0020 	lw	s8,32(sp)
ca000204:	27bd0028 	addiu	sp,sp,40
ca000208:	03e00008 	jr	ra
ca00020c:	00000000 	nop

ca000210 <wd_force_reset>:
ca000210:	27bdffe8 	addiu	sp,sp,-24
ca000214:	afbf0014 	sw	ra,20(sp)
ca000218:	afbe0010 	sw	s8,16(sp)
ca00021c:	03a0f021 	move	s8,sp
ca000220:	0e8002d9 	jal	0xca000b64
ca000224:	00000000 	nop
ca000228:	3c03ca00 	lui	v1,0xca00
ca00022c:	ac6210d8 	sw	v0,4312(v1)
ca000230:	24040071 	li	a0,113
ca000234:	3c02b001 	lui	v0,0xb001
ca000238:	3445801c 	ori	a1,v0,0x801c
ca00023c:	0e800093 	jal	0xca00024c
ca000240:	00000000 	nop

ca000244 <wd_writel>:
ca000244:	1000ffff 	b	0xca000244
ca000248:	00000000 	nop
ca00024c:	27bdfff8 	addiu	sp,sp,-8
ca000250:	afbe0000 	sw	s8,0(sp)
ca000254:	03a0f021 	move	s8,sp
ca000258:	afc40008 	sw	a0,8(s8)
ca00025c:	afc5000c 	sw	a1,12(s8)
ca000260:	8fc3000c 	lw	v1,12(s8)
ca000264:	8fc20008 	lw	v0,8(s8)
ca000268:	ac620000 	sw	v0,0(v1)
ca00026c:	03c0e821 	move	sp,s8
ca000270:	8fbe0000 	lw	s8,0(sp)
ca000274:	27bd0008 	addiu	sp,sp,8
ca000278:	03e00008 	jr	ra
ca00027c:	00000000 	nop
ca000280:	27bdffe8 	addiu	sp,sp,-24
ca000284:	afbf0014 	sw	ra,20(sp)
ca000288:	afbe0010 	sw	s8,16(sp)
ca00028c:	03a0f021 	move	s8,sp
ca000290:	3c02b001 	lui	v0,0xb001
ca000294:	3444801c 	ori	a0,v0,0x801c
ca000298:	0e8000b4 	jal	0xca0002d0 <wd_readl>
ca00029c:	00000000 	nop
ca0002a0:	34420001 	ori	v0,v0,0x1
ca0002a4:	00402021 	move	a0,v0
ca0002a8:	3c02b001 	lui	v0,0xb001
ca0002ac:	3445801c 	ori	a1,v0,0x801c
ca0002b0:	0e800093 	jal	0xca00024c
ca0002b4:	00000000 	nop
ca0002b8:	03c0e821 	move	sp,s8
ca0002bc:	8fbf0014 	lw	ra,20(sp)
ca0002c0:	8fbe0010 	lw	s8,16(sp)
ca0002c4:	27bd0018 	addiu	sp,sp,24
ca0002c8:	03e00008 	jr	ra
ca0002cc:	00000000 	nop

ca0002d0 <wd_readl>:
ca0002d0:	27bdfff8 	addiu	sp,sp,-8
ca0002d4:	afbe0000 	sw	s8,0(sp)
ca0002d8:	03a0f021 	move	s8,sp
ca0002dc:	afc40008 	sw	a0,8(s8)
ca0002e0:	8fc20008 	lw	v0,8(s8)
ca0002e4:	8c420000 	lw	v0,0(v0)
ca0002e8:	03c0e821 	move	sp,s8
ca0002ec:	8fbe0000 	lw	s8,0(sp)
ca0002f0:	27bd0008 	addiu	sp,sp,8
ca0002f4:	03e00008 	jr	ra
ca0002f8:	00000000 	nop

ca0002fc <wd_timer_tick>:
ca0002fc:	27bdffe0 	addiu	sp,sp,-32
ca000300:	afbf0018 	sw	ra,24(sp)
ca000304:	afbe0014 	sw	s8,20(sp)
ca000308:	afb00010 	sw	s0,16(sp)
ca00030c:	03a0f021 	move	s8,sp
ca000310:	afc40020 	sw	a0,32(s8)
ca000314:	0e800048 	jal	0xca000120
ca000318:	00000000 	nop
ca00031c:	10400007 	beqz	v0,0xca00033c
ca000320:	00000000 	nop
ca000324:	3c02ca00 	lui	v0,0xca00
ca000328:	24440b78 	addiu	a0,v0,2936
ca00032c:	0e8002b8 	jal	0xca000ae0 <printf>
ca000330:	00000000 	nop
ca000334:	0e800084 	jal	0xca000210 <wd_force_reset>
ca000338:	00000000 	nop
ca00033c:	0e8000a0 	jal	0xca000280
ca000340:	00000000 	nop
ca000344:	3c02ca00 	lui	v0,0xca00
ca000348:	8c5010d0 	lw	s0,4304(v0)
ca00034c:	240401f4 	li	a0,500
ca000350:	0e8000e5 	jal	0xca000394
ca000354:	00000000 	nop
ca000358:	00401821 	move	v1,v0
ca00035c:	8e020000 	lw	v0,0(s0)
ca000360:	00621821 	addu	v1,v1,v0
ca000364:	3c02ca00 	lui	v0,0xca00
ca000368:	244410b8 	addiu	a0,v0,4280
ca00036c:	00602821 	move	a1,v1
ca000370:	0e8002d3 	jal	0xca000b4c <mod_timer>
ca000374:	00000000 	nop
ca000378:	03c0e821 	move	sp,s8
ca00037c:	8fbf0018 	lw	ra,24(sp)
ca000380:	8fbe0014 	lw	s8,20(sp)
ca000384:	8fb00010 	lw	s0,16(sp)
ca000388:	27bd0020 	addiu	sp,sp,32
ca00038c:	03e00008 	jr	ra
ca000390:	00000000 	nop
ca000394:	27bdffe0 	addiu	sp,sp,-32
ca000398:	afbf001c 	sw	ra,28(sp)
ca00039c:	afbe0018 	sw	s8,24(sp)
ca0003a0:	03a0f021 	move	s8,sp
ca0003a4:	afc40020 	sw	a0,32(s8)
ca0003a8:	3c027fff 	lui	v0,0x7fff
ca0003ac:	3444fffe 	ori	a0,v0,0xfffe
ca0003b0:	0e800107 	jal	0xca00041c
ca0003b4:	00000000 	nop
ca0003b8:	00401821 	move	v1,v0
ca0003bc:	8fc20020 	lw	v0,32(s8)
ca0003c0:	0062102b 	sltu	v0,v1,v0
ca0003c4:	10400006 	beqz	v0,0xca0003e0
ca0003c8:	00000000 	nop
ca0003cc:	3c027fff 	lui	v0,0x7fff
ca0003d0:	3442fffe 	ori	v0,v0,0xfffe
ca0003d4:	afc20010 	sw	v0,16(s8)
ca0003d8:	10000009 	b	0xca000400
ca0003dc:	00000000 	nop
ca0003e0:	8fc20020 	lw	v0,32(s8)
ca0003e4:	24430009 	addiu	v1,v0,9
ca0003e8:	3c02cccc 	lui	v0,0xcccc
ca0003ec:	3442cccd 	ori	v0,v0,0xcccd
ca0003f0:	00620019 	multu	v1,v0
ca0003f4:	00001010 	mfhi	v0
ca0003f8:	000210c2 	srl	v0,v0,0x3
ca0003fc:	afc20010 	sw	v0,16(s8)
ca000400:	8fc20010 	lw	v0,16(s8)
ca000404:	03c0e821 	move	sp,s8
ca000408:	8fbf001c 	lw	ra,28(sp)
ca00040c:	8fbe0018 	lw	s8,24(sp)
ca000410:	27bd0020 	addiu	sp,sp,32
ca000414:	03e00008 	jr	ra
ca000418:	00000000 	nop
ca00041c:	27bdfff8 	addiu	sp,sp,-8
ca000420:	afbe0000 	sw	s8,0(sp)
ca000424:	03a0f021 	move	s8,sp
ca000428:	afc40008 	sw	a0,8(s8)
ca00042c:	8fc30008 	lw	v1,8(s8)
ca000430:	00601021 	move	v0,v1
ca000434:	00021080 	sll	v0,v0,0x2
ca000438:	00431021 	addu	v0,v0,v1
ca00043c:	00021040 	sll	v0,v0,0x1
ca000440:	03c0e821 	move	sp,s8
ca000444:	8fbe0000 	lw	s8,0(sp)
ca000448:	27bd0008 	addiu	sp,sp,8
ca00044c:	03e00008 	jr	ra
ca000450:	00000000 	nop

ca000454 <wd_hw_start>:
ca000454:	27bdffe0 	addiu	sp,sp,-32
ca000458:	afbf0018 	sw	ra,24(sp)
ca00045c:	afbe0014 	sw	s8,20(sp)
ca000460:	afb00010 	sw	s0,16(sp)
ca000464:	03a0f021 	move	s8,sp
ca000468:	3c02ca00 	lui	v0,0xca00
ca00046c:	8c4210b0 	lw	v0,4272(v0)
ca000470:	14400022 	bnez	v0,0xca0004fc
ca000474:	00000000 	nop
ca000478:	24040079 	li	a0,121
ca00047c:	3c02b001 	lui	v0,0xb001
ca000480:	3445801c 	ori	a1,v0,0x801c
ca000484:	0e800093 	jal	0xca00024c
ca000488:	00000000 	nop
ca00048c:	3c10ca00 	lui	s0,0xca00
ca000490:	3c02ca00 	lui	v0,0xca00
ca000494:	24440ba4 	addiu	a0,v0,2980
ca000498:	0e8002cd 	jal	0xca000b34 <kernel_sym>
ca00049c:	00000000 	nop
ca0004a0:	ae0210d0 	sw	v0,4304(s0)
ca0004a4:	3c02ca00 	lui	v0,0xca00
ca0004a8:	244410b8 	addiu	a0,v0,4280
ca0004ac:	0e8002d0 	jal	0xca000b40 <init_timer>
ca0004b0:	00000000 	nop
ca0004b4:	3c02ca00 	lui	v0,0xca00
ca0004b8:	244310b8 	addiu	v1,v0,4280
ca0004bc:	3c02ca00 	lui	v0,0xca00
ca0004c0:	244202fc 	addiu	v0,v0,764
ca0004c4:	ac62000c 	sw	v0,12(v1)
ca0004c8:	3c02ca00 	lui	v0,0xca00
ca0004cc:	8c5010d0 	lw	s0,4304(v0)
ca0004d0:	240401f4 	li	a0,500
ca0004d4:	0e8000e5 	jal	0xca000394
ca0004d8:	00000000 	nop
ca0004dc:	00401821 	move	v1,v0
ca0004e0:	8e020000 	lw	v0,0(s0)
ca0004e4:	00621821 	addu	v1,v1,v0
ca0004e8:	3c02ca00 	lui	v0,0xca00
ca0004ec:	244410b8 	addiu	a0,v0,4280
ca0004f0:	00602821 	move	a1,v1
ca0004f4:	0e8002d3 	jal	0xca000b4c <mod_timer>
ca0004f8:	00000000 	nop
ca0004fc:	3c03ca00 	lui	v1,0xca00
ca000500:	3c02ca00 	lui	v0,0xca00
ca000504:	8c4210b0 	lw	v0,4272(v0)
ca000508:	24420001 	addiu	v0,v0,1
ca00050c:	ac6210b0 	sw	v0,4272(v1)
ca000510:	03c0e821 	move	sp,s8
ca000514:	8fbf0018 	lw	ra,24(sp)
ca000518:	8fbe0014 	lw	s8,20(sp)
ca00051c:	8fb00010 	lw	s0,16(sp)
ca000520:	27bd0020 	addiu	sp,sp,32
ca000524:	03e00008 	jr	ra
ca000528:	00000000 	nop
ca00052c:	27bdffe8 	addiu	sp,sp,-24
ca000530:	afbf0014 	sw	ra,20(sp)
ca000534:	afbe0010 	sw	s8,16(sp)
ca000538:	03a0f021 	move	s8,sp
ca00053c:	3c02ca00 	lui	v0,0xca00
ca000540:	8c4210b0 	lw	v0,4272(v0)
ca000544:	18400006 	blez	v0,0xca000560
ca000548:	00000000 	nop
ca00054c:	3c03ca00 	lui	v1,0xca00
ca000550:	3c02ca00 	lui	v0,0xca00
ca000554:	8c4210b0 	lw	v0,4272(v0)
ca000558:	2442ffff 	addiu	v0,v0,-1
ca00055c:	ac6210b0 	sw	v0,4272(v1)
ca000560:	3c02ca00 	lui	v0,0xca00
ca000564:	8c4210b0 	lw	v0,4272(v0)
ca000568:	14400012 	bnez	v0,0xca0005b4
ca00056c:	00000000 	nop
ca000570:	3c02ca00 	lui	v0,0xca00
ca000574:	244410b8 	addiu	a0,v0,4280
ca000578:	0e8002d6 	jal	0xca000b58 <del_timer_sync>
ca00057c:	00000000 	nop
ca000580:	3c02b001 	lui	v0,0xb001
ca000584:	3444801c 	ori	a0,v0,0x801c
ca000588:	0e8000b4 	jal	0xca0002d0 <wd_readl>
ca00058c:	00000000 	nop
ca000590:	00401821 	move	v1,v0
ca000594:	2402ffcf 	li	v0,-49
ca000598:	00621024 	and	v0,v1,v0
ca00059c:	34420041 	ori	v0,v0,0x41
ca0005a0:	00402021 	move	a0,v0
ca0005a4:	3c02b001 	lui	v0,0xb001
ca0005a8:	3445801c 	ori	a1,v0,0x801c
ca0005ac:	0e800093 	jal	0xca00024c
ca0005b0:	00000000 	nop
ca0005b4:	03c0e821 	move	sp,s8
ca0005b8:	8fbf0014 	lw	ra,20(sp)
ca0005bc:	8fbe0010 	lw	s8,16(sp)
ca0005c0:	27bd0018 	addiu	sp,sp,24
ca0005c4:	03e00008 	jr	ra
ca0005c8:	00000000 	nop
ca0005cc:	27bdffd8 	addiu	sp,sp,-40
ca0005d0:	afbf0020 	sw	ra,32(sp)
ca0005d4:	afbe001c 	sw	s8,28(sp)
ca0005d8:	afb00018 	sw	s0,24(sp)
ca0005dc:	03a0f021 	move	s8,sp
ca0005e0:	0e80001e 	jal	0xca000078
ca0005e4:	00000000 	nop
ca0005e8:	afc20010 	sw	v0,16(s8)
ca0005ec:	8fc20010 	lw	v0,16(s8)
ca0005f0:	04410005 	bgez	v0,0xca000608
ca0005f4:	00000000 	nop
ca0005f8:	8fc20010 	lw	v0,16(s8)
ca0005fc:	afc20014 	sw	v0,20(s8)
ca000600:	1000001d 	b	0xca000678
ca000604:	00000000 	nop
ca000608:	3c10ca00 	lui	s0,0xca00
ca00060c:	3c02ca00 	lui	v0,0xca00
ca000610:	8c421000 	lw	v0,4096(v0)
ca000614:	00021080 	sll	v0,v0,0x2
ca000618:	00402021 	move	a0,v0
ca00061c:	0e8002bb 	jal	0xca000aec <malloc>
ca000620:	00000000 	nop
ca000624:	ae0210d4 	sw	v0,4308(s0)
ca000628:	3c02ca00 	lui	v0,0xca00
ca00062c:	8c4210d4 	lw	v0,4308(v0)
ca000630:	14400007 	bnez	v0,0xca000650
ca000634:	00000000 	nop
ca000638:	0e800038 	jal	0xca0000e0
ca00063c:	00000000 	nop
ca000640:	2402ffff 	li	v0,-1
ca000644:	afc20014 	sw	v0,20(s8)
ca000648:	1000000b 	b	0xca000678
ca00064c:	00000000 	nop
ca000650:	3c03ca00 	lui	v1,0xca00
ca000654:	3c02ca00 	lui	v0,0xca00
ca000658:	8c421000 	lw	v0,4096(v0)
ca00065c:	00021080 	sll	v0,v0,0x2
ca000660:	8c6410d4 	lw	a0,4308(v1)
ca000664:	00002821 	move	a1,zero
ca000668:	00403021 	move	a2,v0
ca00066c:	0e8002c4 	jal	0xca000b10 <memset>
ca000670:	00000000 	nop
ca000674:	afc00014 	sw	zero,20(s8)
ca000678:	8fc20014 	lw	v0,20(s8)
ca00067c:	03c0e821 	move	sp,s8
ca000680:	8fbf0020 	lw	ra,32(sp)
ca000684:	8fbe001c 	lw	s8,28(sp)
ca000688:	8fb00018 	lw	s0,24(sp)
ca00068c:	27bd0028 	addiu	sp,sp,40
ca000690:	03e00008 	jr	ra
ca000694:	00000000 	nop
ca000698:	27bdffe8 	addiu	sp,sp,-24
ca00069c:	afbf0014 	sw	ra,20(sp)
ca0006a0:	afbe0010 	sw	s8,16(sp)
ca0006a4:	03a0f021 	move	s8,sp
ca0006a8:	0e80014b 	jal	0xca00052c
ca0006ac:	00000000 	nop
ca0006b0:	0e800038 	jal	0xca0000e0
ca0006b4:	00000000 	nop
ca0006b8:	03c0e821 	move	sp,s8
ca0006bc:	8fbf0014 	lw	ra,20(sp)
ca0006c0:	8fbe0010 	lw	s8,16(sp)
ca0006c4:	27bd0018 	addiu	sp,sp,24
ca0006c8:	03e00008 	jr	ra
ca0006cc:	00000000 	nop

ca0006d0 <watchdog_open>:
ca0006d0:	27bdffd8 	addiu	sp,sp,-40
ca0006d4:	afbf0024 	sw	ra,36(sp)
ca0006d8:	afbe0020 	sw	s8,32(sp)
ca0006dc:	03a0f021 	move	s8,sp
ca0006e0:	afc40028 	sw	a0,40(s8)
ca0006e4:	afc5002c 	sw	a1,44(s8)
ca0006e8:	0e800000 	jal	0xca000000
ca0006ec:	00000000 	nop
ca0006f0:	afc00014 	sw	zero,20(s8)
ca0006f4:	3c02ca00 	lui	v0,0xca00
ca0006f8:	8fc30014 	lw	v1,20(s8)
ca0006fc:	8c421000 	lw	v0,4096(v0)
ca000700:	0062102a 	slt	v0,v1,v0
ca000704:	10400010 	beqz	v0,0xca000748
ca000708:	00000000 	nop
ca00070c:	8fc20014 	lw	v0,20(s8)
ca000710:	00021880 	sll	v1,v0,0x2
ca000714:	3c02ca00 	lui	v0,0xca00
ca000718:	8c4210d4 	lw	v0,4308(v0)
ca00071c:	00621021 	addu	v0,v1,v0
ca000720:	8c420000 	lw	v0,0(v0)
ca000724:	14400003 	bnez	v0,0xca000734
ca000728:	00000000 	nop
ca00072c:	10000006 	b	0xca000748
ca000730:	00000000 	nop
ca000734:	8fc20014 	lw	v0,20(s8)
ca000738:	24420001 	addiu	v0,v0,1
ca00073c:	afc20014 	sw	v0,20(s8)
ca000740:	1000ffec 	b	0xca0006f4
ca000744:	00000000 	nop
ca000748:	3c02ca00 	lui	v0,0xca00
ca00074c:	8fc30014 	lw	v1,20(s8)
ca000750:	8c421000 	lw	v0,4096(v0)
ca000754:	1462001c 	bne	v1,v0,0xca0007c8
ca000758:	00000000 	nop
ca00075c:	3c03ca00 	lui	v1,0xca00
ca000760:	3c02ca00 	lui	v0,0xca00
ca000764:	8c421000 	lw	v0,4096(v0)
ca000768:	00021080 	sll	v0,v0,0x2
ca00076c:	24420004 	addiu	v0,v0,4
ca000770:	8c6410d4 	lw	a0,4308(v1)
ca000774:	00402821 	move	a1,v0
ca000778:	0e8002c1 	jal	0xca000b04 <realloc>
ca00077c:	00000000 	nop
ca000780:	afc20018 	sw	v0,24(s8)
ca000784:	8fc20018 	lw	v0,24(s8)
ca000788:	14400007 	bnez	v0,0xca0007a8
ca00078c:	00000000 	nop
ca000790:	0e800010 	jal	0xca000040
ca000794:	00000000 	nop
ca000798:	2402ffff 	li	v0,-1
ca00079c:	afc2001c 	sw	v0,28(s8)
ca0007a0:	1000002c 	b	0xca000854
ca0007a4:	00000000 	nop
ca0007a8:	3c03ca00 	lui	v1,0xca00
ca0007ac:	8fc20018 	lw	v0,24(s8)
ca0007b0:	ac6210d4 	sw	v0,4308(v1)
ca0007b4:	3c03ca00 	lui	v1,0xca00
ca0007b8:	3c02ca00 	lui	v0,0xca00
ca0007bc:	8c421000 	lw	v0,4096(v0)
ca0007c0:	24420001 	addiu	v0,v0,1
ca0007c4:	ac621000 	sw	v0,4096(v1)
ca0007c8:	2404000c 	li	a0,12
ca0007cc:	0e8002bb 	jal	0xca000aec <malloc>
ca0007d0:	00000000 	nop
ca0007d4:	afc20010 	sw	v0,16(s8)
ca0007d8:	8fc20010 	lw	v0,16(s8)
ca0007dc:	14400007 	bnez	v0,0xca0007fc
ca0007e0:	00000000 	nop
ca0007e4:	0e800010 	jal	0xca000040
ca0007e8:	00000000 	nop
ca0007ec:	2402ffff 	li	v0,-1
ca0007f0:	afc2001c 	sw	v0,28(s8)
ca0007f4:	10000017 	b	0xca000854
ca0007f8:	00000000 	nop
ca0007fc:	8fc20010 	lw	v0,16(s8)
ca000800:	ac400000 	sw	zero,0(v0)
ca000804:	8fc20010 	lw	v0,16(s8)
ca000808:	ac400004 	sw	zero,4(v0)
ca00080c:	8fc30010 	lw	v1,16(s8)
ca000810:	8fc20014 	lw	v0,20(s8)
ca000814:	ac620008 	sw	v0,8(v1)
ca000818:	8fc20014 	lw	v0,20(s8)
ca00081c:	00021880 	sll	v1,v0,0x2
ca000820:	3c02ca00 	lui	v0,0xca00
ca000824:	8c4210d4 	lw	v0,4308(v0)
ca000828:	00621821 	addu	v1,v1,v0
ca00082c:	8fc20010 	lw	v0,16(s8)
ca000830:	ac620000 	sw	v0,0(v1)
ca000834:	8fc3002c 	lw	v1,44(s8)
ca000838:	8fc20010 	lw	v0,16(s8)
ca00083c:	ac620038 	sw	v0,56(v1)
ca000840:	0e800115 	jal	0xca000454 <wd_hw_start>
ca000844:	00000000 	nop
ca000848:	0e800010 	jal	0xca000040
ca00084c:	00000000 	nop
ca000850:	afc0001c 	sw	zero,28(s8)
ca000854:	8fc2001c 	lw	v0,28(s8)
ca000858:	03c0e821 	move	sp,s8
ca00085c:	8fbf0024 	lw	ra,36(sp)
ca000860:	8fbe0020 	lw	s8,32(sp)
ca000864:	27bd0028 	addiu	sp,sp,40
ca000868:	03e00008 	jr	ra
ca00086c:	00000000 	nop

ca000870 <watchdog_ioctl>:
ca000870:	27bdffd8 	addiu	sp,sp,-40
ca000874:	afbf0024 	sw	ra,36(sp)
ca000878:	afbe0020 	sw	s8,32(sp)
ca00087c:	03a0f021 	move	s8,sp
ca000880:	afc40028 	sw	a0,40(s8)
ca000884:	afc5002c 	sw	a1,44(s8)
ca000888:	afc60030 	sw	a2,48(s8)
ca00088c:	afc70034 	sw	a3,52(s8)
ca000890:	afc00014 	sw	zero,20(s8)
ca000894:	0e800000 	jal	0xca000000
ca000898:	00000000 	nop
ca00089c:	8fc2002c 	lw	v0,44(s8)
ca0008a0:	8c420038 	lw	v0,56(v0)
ca0008a4:	afc20010 	sw	v0,16(s8)
ca0008a8:	8fc20010 	lw	v0,16(s8)
ca0008ac:	14400007 	bnez	v0,0xca0008cc
ca0008b0:	00000000 	nop
ca0008b4:	0e800010 	jal	0xca000040
ca0008b8:	00000000 	nop
ca0008bc:	2402ffff 	li	v0,-1
ca0008c0:	afc20018 	sw	v0,24(s8)
ca0008c4:	10000011 	b	0xca00090c
ca0008c8:	00000000 	nop
ca0008cc:	8fc20030 	lw	v0,48(s8)
ca0008d0:	14400008 	bnez	v0,0xca0008f4
ca0008d4:	00000000 	nop
ca0008d8:	8fc20010 	lw	v0,16(s8)
ca0008dc:	8fc30034 	lw	v1,52(s8)
ca0008e0:	ac430000 	sw	v1,0(v0)
ca0008e4:	8fc20010 	lw	v0,16(s8)
ca0008e8:	ac400004 	sw	zero,4(v0)
ca0008ec:	10000003 	b	0xca0008fc
ca0008f0:	00000000 	nop
ca0008f4:	2402ffff 	li	v0,-1
ca0008f8:	afc20014 	sw	v0,20(s8)
ca0008fc:	0e800010 	jal	0xca000040
ca000900:	00000000 	nop
ca000904:	8fc20014 	lw	v0,20(s8)
ca000908:	afc20018 	sw	v0,24(s8)
ca00090c:	8fc20018 	lw	v0,24(s8)
ca000910:	03c0e821 	move	sp,s8
ca000914:	8fbf0024 	lw	ra,36(sp)
ca000918:	8fbe0020 	lw	s8,32(sp)
ca00091c:	27bd0028 	addiu	sp,sp,40
ca000920:	03e00008 	jr	ra
ca000924:	00000000 	nop

ca000928 <watchdog_release>:
ca000928:	27bdffe0 	addiu	sp,sp,-32
ca00092c:	afbf001c 	sw	ra,28(sp)
ca000930:	afbe0018 	sw	s8,24(sp)
ca000934:	03a0f021 	move	s8,sp
ca000938:	afc40020 	sw	a0,32(s8)
ca00093c:	afc50024 	sw	a1,36(s8)
ca000940:	8fc20024 	lw	v0,36(s8)
ca000944:	8c420038 	lw	v0,56(v0)
ca000948:	afc20010 	sw	v0,16(s8)
ca00094c:	0e800000 	jal	0xca000000
ca000950:	00000000 	nop
ca000954:	0e80014b 	jal	0xca00052c
ca000958:	00000000 	nop
ca00095c:	8fc20010 	lw	v0,16(s8)
ca000960:	8c420008 	lw	v0,8(v0)
ca000964:	00021880 	sll	v1,v0,0x2
ca000968:	3c02ca00 	lui	v0,0xca00
ca00096c:	8c4210d4 	lw	v0,4308(v0)
ca000970:	00621021 	addu	v0,v1,v0
ca000974:	ac400000 	sw	zero,0(v0)
ca000978:	8fc40010 	lw	a0,16(s8)
ca00097c:	0e8002be 	jal	0xca000af8 <free>
ca000980:	00000000 	nop
ca000984:	8fc20024 	lw	v0,36(s8)
ca000988:	ac400038 	sw	zero,56(v0)
ca00098c:	0e800010 	jal	0xca000040
ca000990:	00000000 	nop
ca000994:	00001021 	move	v0,zero
ca000998:	03c0e821 	move	sp,s8
ca00099c:	8fbf001c 	lw	ra,28(sp)
ca0009a0:	8fbe0018 	lw	s8,24(sp)
ca0009a4:	27bd0020 	addiu	sp,sp,32
ca0009a8:	03e00008 	jr	ra
ca0009ac:	00000000 	nop

ca0009b0 <watchdog_init_module>:
ca0009b0:	27bdffe0 	addiu	sp,sp,-32
ca0009b4:	afbf001c 	sw	ra,28(sp)
ca0009b8:	afbe0018 	sw	s8,24(sp)
ca0009bc:	03a0f021 	move	s8,sp
ca0009c0:	0e800173 	jal	0xca0005cc
ca0009c4:	00000000 	nop
ca0009c8:	afc20010 	sw	v0,16(s8)
ca0009cc:	8fc20010 	lw	v0,16(s8)
ca0009d0:	0441000a 	bgez	v0,0xca0009fc
ca0009d4:	00000000 	nop
ca0009d8:	3c02ca00 	lui	v0,0xca00
ca0009dc:	24440bac 	addiu	a0,v0,2988
ca0009e0:	240500fa 	li	a1,250
ca0009e4:	0e8002db 	jal	0xca000b6c <printk>
ca0009e8:	00000000 	nop
ca0009ec:	2402ffff 	li	v0,-1
ca0009f0:	afc20014 	sw	v0,20(s8)
ca0009f4:	10000016 	b	0xca000a50
ca0009f8:	00000000 	nop
ca0009fc:	240400fa 	li	a0,250
ca000a00:	3c02ca00 	lui	v0,0xca00
ca000a04:	24450bc8 	addiu	a1,v0,3016
ca000a08:	3c02ca00 	lui	v0,0xca00
ca000a0c:	24461004 	addiu	a2,v0,4100
ca000a10:	0e8002c7 	jal	0xca000b1c <register_chrdev>
ca000a14:	00000000 	nop
ca000a18:	afc20010 	sw	v0,16(s8)
ca000a1c:	8fc20010 	lw	v0,16(s8)
ca000a20:	0441000a 	bgez	v0,0xca000a4c
ca000a24:	00000000 	nop
ca000a28:	3c02ca00 	lui	v0,0xca00
ca000a2c:	24440bcc 	addiu	a0,v0,3020
ca000a30:	240500fa 	li	a1,250
ca000a34:	0e8002db 	jal	0xca000b6c <printk>
ca000a38:	00000000 	nop
ca000a3c:	8fc20010 	lw	v0,16(s8)
ca000a40:	afc20014 	sw	v0,20(s8)
ca000a44:	10000002 	b	0xca000a50
ca000a48:	00000000 	nop
ca000a4c:	afc00014 	sw	zero,20(s8)
ca000a50:	8fc20014 	lw	v0,20(s8)
ca000a54:	03c0e821 	move	sp,s8
ca000a58:	8fbf001c 	lw	ra,28(sp)
ca000a5c:	8fbe0018 	lw	s8,24(sp)
ca000a60:	27bd0020 	addiu	sp,sp,32
ca000a64:	03e00008 	jr	ra
ca000a68:	00000000 	nop

ca000a6c <watchdog_cleanup_module>:
ca000a6c:	27bdffe8 	addiu	sp,sp,-24
ca000a70:	afbf0014 	sw	ra,20(sp)
ca000a74:	afbe0010 	sw	s8,16(sp)
ca000a78:	03a0f021 	move	s8,sp
ca000a7c:	0e8001a6 	jal	0xca000698
ca000a80:	00000000 	nop
ca000a84:	240400fa 	li	a0,250
ca000a88:	3c02ca00 	lui	v0,0xca00
ca000a8c:	24450bc8 	addiu	a1,v0,3016
ca000a90:	0e8002ca 	jal	0xca000b28 <unregister_chrdev>
ca000a94:	00000000 	nop
ca000a98:	03c0e821 	move	sp,s8
ca000a9c:	8fbf0014 	lw	ra,20(sp)
ca000aa0:	8fbe0010 	lw	s8,16(sp)
ca000aa4:	27bd0018 	addiu	sp,sp,24
ca000aa8:	03e00008 	jr	ra
ca000aac:	00000000 	nop
ca000ab0:	3c030001 	lui	v1,0x1
ca000ab4:	3463001d 	ori	v1,v1,0x1d
ca000ab8:	0000000c 	syscall	# syscall 0x0001001d OSSemCreate
ca000abc:	3c030001 	lui	v1,0x1
ca000ac0:	3463001e 	ori	v1,v1,0x1e
ca000ac4:	0000000c 	syscall	# syscall 0x0001001e OSSemDel
ca000ac8:	3c030001 	lui	v1,0x1
ca000acc:	3463001f 	ori	v1,v1,0x1f
ca000ad0:	0000000c 	syscall	# syscall 0x0001001f OSSemPend
ca000ad4:	3c030001 	lui	v1,0x1
ca000ad8:	34630020 	ori	v1,v1,0x20
ca000adc:	0000000c 	syscall	# syscall 0x00010020 OSSemPost
ca000ae0:	3c030001 	lui	v1,0x1
ca000ae4:	34630032 	ori	v1,v1,0x32
ca000ae8:	0000000c 	syscall	# syscall 0x00010032 printf
ca000aec:	3c030001 	lui	v1,0x1
ca000af0:	3463003a 	ori	v1,v1,0x3a
ca000af4:	0000000c 	syscall	# syscall 0x0001003a malloc
ca000af8:	3c030001 	lui	v1,0x1
ca000afc:	3463003b 	ori	v1,v1,0x3b
ca000b00:	0000000c 	syscall	# syscall 0x0001003b free
ca000b04:	3c030001 	lui	v1,0x1
ca000b08:	3463003e 	ori	v1,v1,0x3e
ca000b0c:	0000000c 	syscall	# syscall 0x0001003e realloc
ca000b10:	3c030002 	lui	v1,0x2
ca000b14:	34630003 	ori	v1,v1,0x3
ca000b18:	0000000c 	syscall	# syscall 0x00020003 memset
ca000b1c:	3c030002 	lui	v1,0x2
ca000b20:	34630025 	ori	v1,v1,0x25
ca000b24:	0000000c 	syscall	# syscall 0x00020025 register_chrdev
ca000b28:	3c030002 	lui	v1,0x2
ca000b2c:	34630026 	ori	v1,v1,0x26
ca000b30:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev
ca000b34:	3c030002 	lui	v1,0x2
ca000b38:	3463003e 	ori	v1,v1,0x3e
ca000b3c:	0000000c 	syscall	# syscall 0x0002003e kernel_sym
ca000b40:	3c030002 	lui	v1,0x2
ca000b44:	3463003f 	ori	v1,v1,0x3f
ca000b48:	0000000c 	syscall	# syscall 0x0002003f init_timer
ca000b4c:	3c030002 	lui	v1,0x2
ca000b50:	34630041 	ori	v1,v1,0x41
ca000b54:	0000000c 	syscall	# syscall 0x00020041 mod_timer
ca000b58:	3c030002 	lui	v1,0x2
ca000b5c:	34630043 	ori	v1,v1,0x43
ca000b60:	0000000c 	syscall	# syscall 0x00020043 del_timer_sync
ca000b64:	3c030002 	lui	v1,0x2
ca000b68:	0000000c 	syscall	# syscall 0x00020000 os_cpu_save_sr
ca000b6c:	3c030002 	lui	v1,0x2
ca000b70:	34630062 	ori	v1,v1,0x62
ca000b74:	0000000c 	syscall	# syscall 0x00020062 printk
ca000b78:	63746177 	.word	0x63746177
ca000b7c:	676f6468 	.word	0x676f6468
ca000b80:	6d697420 	.word	0x6d697420
ca000b84:	756f2065 	jalx	0xc5bc8194
ca000b88:	73202c74 	.word	0x73202c74
ca000b8c:	65747379 	.word	0x65747379
ca000b90:	6572206d 	.word	0x6572206d
ca000b94:	72617473 	.word	0x72617473
ca000b98:	676e6974 	.word	0x676e6974
ca000b9c:	2e2e2e20 	sltiu	t6,s1,11808
ca000ba0:	0000000a 	movz	zero,zero,zero
ca000ba4:	6666696a 	.word	0x6666696a
ca000ba8:	00736569 	.word	0x736569
ca000bac:	63746177 	.word	0x63746177
ca000bb0:	676f6468 	.word	0x676f6468
ca000bb4:	6e69203a 	.word	0x6e69203a
ca000bb8:	66207469 	.word	0x66207469
ca000bbc:	656c6961 	.word	0x656c6961
ca000bc0:	64252064 	.word	0x64252064
ca000bc4:	0000000a 	movz	zero,zero,zero
ca000bc8:	00006477 	.word	0x6477
ca000bcc:	63746177 	.word	0x63746177
ca000bd0:	676f6468 	.word	0x676f6468
ca000bd4:	6163203a 	.word	0x6163203a
ca000bd8:	2074276e 	addi	s4,v1,10094
ca000bdc:	20746567 	addi	s4,v1,25959
ca000be0:	6f6a616d 	.word	0x6f6a616d
ca000be4:	64252072 	.word	0x64252072
ca000be8:	0000000a 	movz	zero,zero,zero
