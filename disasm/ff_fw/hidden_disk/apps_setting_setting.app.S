# apps_setting_setting.app
# sha256 aba542aececbc660f446278b2465f5e338f3ab8e9148cea7383422415c7839b8
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0x67010884
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  67000000  67000000  00000080  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         00014827  67000020  67000020  000000a0  2**5
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  67014848  67014848  000148c8  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        00000008  67015000  67015000  000148e8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  67015008  67015008  000148f0  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         00004164  67015014  67015014  000148fc  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .bss          000009ac  67019178  67019178  00018a60  2**3
#                   ALLOC
#   7 .reginfo      00000018  00000000  00000000  00018a60  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   8 .pdr          00003700  00000000  00000000  00018a78  2**2
#                   CONTENTS, READONLY
#   9 .mdebug.abi32 00000000  00000000  00000000  0001c178  2**0
#                   CONTENTS, READONLY
#  10 .debug_abbrev 0000309b  00000000  00000000  0001c178  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_info   000194d1  00000000  00000000  0001f213  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_line   00004aa7  00000000  00000000  000386e4  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_frame  000018dc  00000000  00000000  0003d18c  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_pubnames 00000dcb  00000000  00000000  0003ea68  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_aranges 00000390  00000000  00000000  0003f838  2**3
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .debug_str    00004ece  00000000  00000000  0003fbc8  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  17 .comment      0000060c  00000000  00000000  00044a96  2**0
#                   CONTENTS, READONLY
#  18 .debug_ranges 00000598  00000000  00000000  000450a2  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS



Disassembly of section .init:

67000000 <_init>:
67000000:	27bdffe0 	addiu	sp,sp,-32
67000004:	afbf0014 	sw	ra,20(sp)
67000008:	0dc042a2 	jal	67010a88 <__do_global_ctors_aux>
6700000c:	00000000 	nop
67000010:	8fbf0014 	lw	ra,20(sp)
67000014:	27bd0020 	addiu	sp,sp,32
67000018:	03e00008 	jr	ra
6700001c:	00000000 	nop

Disassembly of section .text:

67000020 <setting_cfg_init>:
67000020:	27bdffd0 	addiu	sp,sp,-48
67000024:	afb40028 	sw	s4,40(sp)
67000028:	afbf002c 	sw	ra,44(sp)
6700002c:	afb30024 	sw	s3,36(sp)
67000030:	afb20020 	sw	s2,32(sp)
67000034:	afb1001c 	sw	s1,28(sp)
67000038:	afb00018 	sw	s0,24(sp)
6700003c:	10800040 	beqz	a0,67000140 <setting_cfg_init+0x120>
67000040:	00a0a021 	move	s4,a1
67000044:	18a00018 	blez	a1,670000a8 <setting_cfg_init+0x88>
67000048:	00009021 	move	s2,zero
6700004c:	00808821 	move	s1,a0
67000050:	10000004 	b	67000064 <setting_cfg_init+0x44>
67000054:	24130001 	li	s3,1
67000058:	0254302a 	slt	a2,s2,s4
6700005c:	10c00012 	beqz	a2,670000a8 <setting_cfg_init+0x88>
67000060:	26310050 	addiu	s1,s1,80
67000064:	8e250040 	lw	a1,64(s1)
67000068:	26520001 	addiu	s2,s2,1
6700006c:	10b3fffa 	beq	a1,s3,67000058 <setting_cfg_init+0x38>
67000070:	24040200 	li	a0,512
67000074:	0dc047eb 	jal	67011fac <malloc>
67000078:	00000000 	nop
6700007c:	00408021 	move	s0,v0
67000080:	00402021 	move	a0,v0
67000084:	10400015 	beqz	v0,670000dc <setting_cfg_init+0xbc>
67000088:	24060200 	li	a2,512
6700008c:	8e2a0044 	lw	t2,68(s1)
67000090:	1540000e 	bnez	t2,670000cc <setting_cfg_init+0xac>
67000094:	01402821 	move	a1,t2
67000098:	ae300044 	sw	s0,68(s1)
6700009c:	0254302a 	slt	a2,s2,s4
670000a0:	14c0fff0 	bnez	a2,67000064 <setting_cfg_init+0x44>
670000a4:	26310050 	addiu	s1,s1,80
670000a8:	8fbf002c 	lw	ra,44(sp)
670000ac:	8fb40028 	lw	s4,40(sp)
670000b0:	8fb30024 	lw	s3,36(sp)
670000b4:	8fb20020 	lw	s2,32(sp)
670000b8:	8fb1001c 	lw	s1,28(sp)
670000bc:	8fb00018 	lw	s0,24(sp)
670000c0:	24020001 	li	v0,1
670000c4:	03e00008 	jr	ra
670000c8:	27bd0030 	addiu	sp,sp,48
670000cc:	0dc04632 	jal	670118c8 <strncpy>
670000d0:	00000000 	nop
670000d4:	1000fff1 	b	6700009c <setting_cfg_init+0x7c>
670000d8:	ae300044 	sw	s0,68(s1)
670000dc:	0dc042c8 	jal	67010b20 <__errno>
670000e0:	00000000 	nop
670000e4:	0dc042bf 	jal	67010afc <getpid>
670000e8:	00408821 	move	s1,v0
670000ec:	00403021 	move	a2,v0
670000f0:	3c036701 	lui	v1,0x6701
670000f4:	3c026701 	lui	v0,0x6701
670000f8:	8e250000 	lw	a1,0(s1)
670000fc:	24642b48 	addiu	a0,v1,11080
67000100:	24472b7c 	addiu	a3,v0,11132
67000104:	2403008f 	li	v1,143
67000108:	3c096701 	lui	t1,0x6701
6700010c:	25282080 	addiu	t0,t1,8320
67000110:	afa30010 	sw	v1,16(sp)
67000114:	0dc047e8 	jal	67011fa0 <printf>
67000118:	afa80014 	sw	t0,20(sp)
6700011c:	8fbf002c 	lw	ra,44(sp)
67000120:	8fb40028 	lw	s4,40(sp)
67000124:	8fb30024 	lw	s3,36(sp)
67000128:	8fb20020 	lw	s2,32(sp)
6700012c:	8fb1001c 	lw	s1,28(sp)
67000130:	8fb00018 	lw	s0,24(sp)
67000134:	00001021 	move	v0,zero
67000138:	03e00008 	jr	ra
6700013c:	27bd0030 	addiu	sp,sp,48
67000140:	0dc042c8 	jal	67010b20 <__errno>
67000144:	00000000 	nop
67000148:	0dc042bf 	jal	67010afc <getpid>
6700014c:	00408021 	move	s0,v0
67000150:	3c046701 	lui	a0,0x6701
67000154:	3c076701 	lui	a3,0x6701
67000158:	8e050000 	lw	a1,0(s0)
6700015c:	24842b90 	addiu	a0,a0,11152
67000160:	00403021 	move	a2,v0
67000164:	24e72b7c 	addiu	a3,a3,11132
67000168:	1000ffe7 	b	67000108 <setting_cfg_init+0xe8>
6700016c:	24030081 	li	v1,129

67000170 <setting_cfg_deinit>:
67000170:	27bdffd8 	addiu	sp,sp,-40
67000174:	afbf0024 	sw	ra,36(sp)
67000178:	afb20020 	sw	s2,32(sp)
6700017c:	afb1001c 	sw	s1,28(sp)
67000180:	1080001a 	beqz	a0,670001ec <setting_cfg_deinit+0x7c>
67000184:	afb00018 	sw	s0,24(sp)
67000188:	18a00011 	blez	a1,670001d0 <setting_cfg_deinit+0x60>
6700018c:	00808021 	move	s0,a0
67000190:	00a08821 	move	s1,a1
67000194:	10000003 	b	670001a4 <setting_cfg_deinit+0x34>
67000198:	24120001 	li	s2,1
6700019c:	1220000c 	beqz	s1,670001d0 <setting_cfg_deinit+0x60>
670001a0:	26100050 	addiu	s0,s0,80
670001a4:	8e050040 	lw	a1,64(s0)
670001a8:	10b2fffc 	beq	a1,s2,6700019c <setting_cfg_deinit+0x2c>
670001ac:	2631ffff 	addiu	s1,s1,-1
670001b0:	8e060044 	lw	a2,68(s0)
670001b4:	10c0fff9 	beqz	a2,6700019c <setting_cfg_deinit+0x2c>
670001b8:	00c02021 	move	a0,a2
670001bc:	0dc047ee 	jal	67011fb8 <free>
670001c0:	00000000 	nop
670001c4:	ae000044 	sw	zero,68(s0)
670001c8:	1620fff6 	bnez	s1,670001a4 <setting_cfg_deinit+0x34>
670001cc:	26100050 	addiu	s0,s0,80
670001d0:	24020001 	li	v0,1
670001d4:	8fbf0024 	lw	ra,36(sp)
670001d8:	8fb20020 	lw	s2,32(sp)
670001dc:	8fb1001c 	lw	s1,28(sp)
670001e0:	8fb00018 	lw	s0,24(sp)
670001e4:	03e00008 	jr	ra
670001e8:	27bd0028 	addiu	sp,sp,40
670001ec:	0dc042c8 	jal	67010b20 <__errno>
670001f0:	00000000 	nop
670001f4:	0dc042bf 	jal	67010afc <getpid>
670001f8:	00408021 	move	s0,v0
670001fc:	8e050000 	lw	a1,0(s0)
67000200:	3c036701 	lui	v1,0x6701
67000204:	3c046701 	lui	a0,0x6701
67000208:	3c076701 	lui	a3,0x6701
6700020c:	00403021 	move	a2,v0
67000210:	240800a4 	li	t0,164
67000214:	24622094 	addiu	v0,v1,8340
67000218:	24842b90 	addiu	a0,a0,11152
6700021c:	24e72b7c 	addiu	a3,a3,11132
67000220:	afa80010 	sw	t0,16(sp)
67000224:	0dc047e8 	jal	67011fa0 <printf>
67000228:	afa20014 	sw	v0,20(sp)
6700022c:	1000ffe9 	b	670001d4 <setting_cfg_deinit+0x64>
67000230:	00001021 	move	v0,zero

67000234 <setting_cfg_read>:
67000234:	27bdfdc8 	addiu	sp,sp,-568
67000238:	afb1022c 	sw	s1,556(sp)
6700023c:	afbf0230 	sw	ra,560(sp)
67000240:	afb00228 	sw	s0,552(sp)
67000244:	1080001d 	beqz	a0,670002bc <setting_cfg_read+0x88>
67000248:	00808821 	move	s1,a0
6700024c:	8c830040 	lw	v1,64(a0)
67000250:	1060000a 	beqz	v1,6700027c <setting_cfg_read+0x48>
67000254:	24050001 	li	a1,1
67000258:	10650012 	beq	v1,a1,670002a4 <setting_cfg_read+0x70>
6700025c:	27a50220 	addiu	a1,sp,544
67000260:	ae20004c 	sw	zero,76(s1)
67000264:	24020001 	li	v0,1
67000268:	8fbf0230 	lw	ra,560(sp)
6700026c:	8fb1022c 	lw	s1,556(sp)
67000270:	8fb00228 	lw	s0,552(sp)
67000274:	03e00008 	jr	ra
67000278:	27bd0238 	addiu	sp,sp,568
6700027c:	27a50020 	addiu	a1,sp,32
67000280:	0dc047d8 	jal	67011f60 <get_config>
67000284:	24060200 	li	a2,512
67000288:	0440001e 	bltz	v0,67000304 <setting_cfg_read+0xd0>
6700028c:	27a50020 	addiu	a1,sp,32
67000290:	8e240044 	lw	a0,68(s1)
67000294:	0dc04632 	jal	670118c8 <strncpy>
67000298:	24060200 	li	a2,512
6700029c:	1000fff1 	b	67000264 <setting_cfg_read+0x30>
670002a0:	ae20004c 	sw	zero,76(s1)
670002a4:	0dc047d8 	jal	67011f60 <get_config>
670002a8:	24060004 	li	a2,4
670002ac:	04400030 	bltz	v0,67000370 <setting_cfg_read+0x13c>
670002b0:	8fae0220 	lw	t6,544(sp)
670002b4:	1000ffea 	b	67000260 <setting_cfg_read+0x2c>
670002b8:	ae2e0048 	sw	t6,72(s1)
670002bc:	0dc042c8 	jal	67010b20 <__errno>
670002c0:	00000000 	nop
670002c4:	0dc042bf 	jal	67010afc <getpid>
670002c8:	00408021 	move	s0,v0
670002cc:	8e050000 	lw	a1,0(s0)
670002d0:	3c036701 	lui	v1,0x6701
670002d4:	3c046701 	lui	a0,0x6701
670002d8:	3c076701 	lui	a3,0x6701
670002dc:	00403021 	move	a2,v0
670002e0:	240800c0 	li	t0,192
670002e4:	246220a8 	addiu	v0,v1,8360
670002e8:	24842bdc 	addiu	a0,a0,11228
670002ec:	24e72b7c 	addiu	a3,a3,11132
670002f0:	afa80010 	sw	t0,16(sp)
670002f4:	0dc047e8 	jal	67011fa0 <printf>
670002f8:	afa20014 	sw	v0,20(sp)
670002fc:	1000ffda 	b	67000268 <setting_cfg_read+0x34>
67000300:	00001021 	move	v0,zero
67000304:	0dc0462a 	jal	670118a8 <strlen>
67000308:	8e240044 	lw	a0,68(s1)
6700030c:	8e250044 	lw	a1,68(s1)
67000310:	02202021 	move	a0,s1
67000314:	0dc047cc 	jal	67011f30 <set_config>
67000318:	24460001 	addiu	a2,v0,1
6700031c:	0443ffd1 	bgezl	v0,67000264 <setting_cfg_read+0x30>
67000320:	ae20004c 	sw	zero,76(s1)
67000324:	0dc042c8 	jal	67010b20 <__errno>
67000328:	00000000 	nop
6700032c:	0dc042bf 	jal	67010afc <getpid>
67000330:	00408021 	move	s0,v0
67000334:	3c066701 	lui	a2,0x6701
67000338:	3c096701 	lui	t1,0x6701
6700033c:	8e050000 	lw	a1,0(s0)
67000340:	24c42c28 	addiu	a0,a2,11304
67000344:	25272b7c 	addiu	a3,t1,11132
67000348:	00403021 	move	a2,v0
6700034c:	240300cb 	li	v1,203
67000350:	3c0d6701 	lui	t5,0x6701
67000354:	25ac20a8 	addiu	t4,t5,8360
67000358:	afa30010 	sw	v1,16(sp)
6700035c:	afac0014 	sw	t4,20(sp)
67000360:	0dc047e8 	jal	67011fa0 <printf>
67000364:	afb10018 	sw	s1,24(sp)
67000368:	1000ffbf 	b	67000268 <setting_cfg_read+0x34>
6700036c:	00001021 	move	v0,zero
67000370:	02202021 	move	a0,s1
67000374:	26250048 	addiu	a1,s1,72
67000378:	0dc047cc 	jal	67011f30 <set_config>
6700037c:	24060004 	li	a2,4
67000380:	0443ffb8 	bgezl	v0,67000264 <setting_cfg_read+0x30>
67000384:	ae20004c 	sw	zero,76(s1)
67000388:	0dc042c8 	jal	67010b20 <__errno>
6700038c:	00000000 	nop
67000390:	0dc042bf 	jal	67010afc <getpid>
67000394:	00408021 	move	s0,v0
67000398:	3c0b6701 	lui	t3,0x6701
6700039c:	3c0a6701 	lui	t2,0x6701
670003a0:	8e050000 	lw	a1,0(s0)
670003a4:	25642c28 	addiu	a0,t3,11304
670003a8:	00403021 	move	a2,v0
670003ac:	25472b7c 	addiu	a3,t2,11132
670003b0:	1000ffe7 	b	67000350 <setting_cfg_read+0x11c>
670003b4:	240300db 	li	v1,219

670003b8 <setting_cfg_read_all>:
670003b8:	27bdffd8 	addiu	sp,sp,-40
670003bc:	afb20020 	sw	s2,32(sp)
670003c0:	afbf0024 	sw	ra,36(sp)
670003c4:	afb1001c 	sw	s1,28(sp)
670003c8:	afb00018 	sw	s0,24(sp)
670003cc:	10800013 	beqz	a0,6700041c <setting_cfg_read_all+0x64>
670003d0:	00a09021 	move	s2,a1
670003d4:	18a0000a 	blez	a1,67000400 <setting_cfg_read_all+0x48>
670003d8:	00008821 	move	s1,zero
670003dc:	00808021 	move	s0,a0
670003e0:	02002021 	move	a0,s0
670003e4:	0dc0008d 	jal	67000234 <setting_cfg_read>
670003e8:	26310001 	addiu	s1,s1,1
670003ec:	26100050 	addiu	s0,s0,80
670003f0:	1040001a 	beqz	v0,6700045c <setting_cfg_read_all+0xa4>
670003f4:	0232182a 	slt	v1,s1,s2
670003f8:	1460fffa 	bnez	v1,670003e4 <setting_cfg_read_all+0x2c>
670003fc:	02002021 	move	a0,s0
67000400:	8fbf0024 	lw	ra,36(sp)
67000404:	8fb20020 	lw	s2,32(sp)
67000408:	8fb1001c 	lw	s1,28(sp)
6700040c:	8fb00018 	lw	s0,24(sp)
67000410:	24020001 	li	v0,1
67000414:	03e00008 	jr	ra
67000418:	27bd0028 	addiu	sp,sp,40
6700041c:	0dc042c8 	jal	67010b20 <__errno>
67000420:	00000000 	nop
67000424:	0dc042bf 	jal	67010afc <getpid>
67000428:	00408021 	move	s0,v0
6700042c:	8e050000 	lw	a1,0(s0)
67000430:	3c046701 	lui	a0,0x6701
67000434:	3c076701 	lui	a3,0x6701
67000438:	3c036701 	lui	v1,0x6701
6700043c:	00403021 	move	a2,v0
67000440:	240800f3 	li	t0,243
67000444:	246220bc 	addiu	v0,v1,8380
67000448:	24842b90 	addiu	a0,a0,11152
6700044c:	24e72b7c 	addiu	a3,a3,11132
67000450:	afa80010 	sw	t0,16(sp)
67000454:	0dc047e8 	jal	67011fa0 <printf>
67000458:	afa20014 	sw	v0,20(sp)
6700045c:	8fbf0024 	lw	ra,36(sp)
67000460:	8fb20020 	lw	s2,32(sp)
67000464:	8fb1001c 	lw	s1,28(sp)
67000468:	8fb00018 	lw	s0,24(sp)
6700046c:	00001021 	move	v0,zero
67000470:	03e00008 	jr	ra
67000474:	27bd0028 	addiu	sp,sp,40

67000478 <setting_cfg_write>:
67000478:	27bdffd0 	addiu	sp,sp,-48
6700047c:	afb10024 	sw	s1,36(sp)
67000480:	afbf0028 	sw	ra,40(sp)
67000484:	afb00020 	sw	s0,32(sp)
67000488:	10800025 	beqz	a0,67000520 <setting_cfg_write+0xa8>
6700048c:	00808821 	move	s1,a0
67000490:	8c85004c 	lw	a1,76(a0)
67000494:	10a00008 	beqz	a1,670004b8 <setting_cfg_write+0x40>
67000498:	24030001 	li	v1,1
6700049c:	8c830040 	lw	v1,64(a0)
670004a0:	1060000b 	beqz	v1,670004d0 <setting_cfg_write+0x58>
670004a4:	240a0001 	li	t2,1
670004a8:	106a0034 	beq	v1,t2,6700057c <setting_cfg_write+0x104>
670004ac:	24850048 	addiu	a1,a0,72
670004b0:	ae20004c 	sw	zero,76(s1)
670004b4:	24030001 	li	v1,1
670004b8:	8fbf0028 	lw	ra,40(sp)
670004bc:	8fb10024 	lw	s1,36(sp)
670004c0:	8fb00020 	lw	s0,32(sp)
670004c4:	00601021 	move	v0,v1
670004c8:	03e00008 	jr	ra
670004cc:	27bd0030 	addiu	sp,sp,48
670004d0:	0dc0462a 	jal	670118a8 <strlen>
670004d4:	8c840044 	lw	a0,68(a0)
670004d8:	8e250044 	lw	a1,68(s1)
670004dc:	02202021 	move	a0,s1
670004e0:	0dc047cc 	jal	67011f30 <set_config>
670004e4:	24460001 	addiu	a2,v0,1
670004e8:	0443fff2 	bgezl	v0,670004b4 <setting_cfg_write+0x3c>
670004ec:	ae20004c 	sw	zero,76(s1)
670004f0:	0dc042c8 	jal	67010b20 <__errno>
670004f4:	00000000 	nop
670004f8:	0dc042bf 	jal	67010afc <getpid>
670004fc:	00408021 	move	s0,v0
67000500:	3c066701 	lui	a2,0x6701
67000504:	3c096701 	lui	t1,0x6701
67000508:	8e050000 	lw	a1,0(s0)
6700050c:	24c42c28 	addiu	a0,a2,11304
67000510:	25272b7c 	addiu	a3,t1,11132
67000514:	00403021 	move	a2,v0
67000518:	10000027 	b	670005b8 <setting_cfg_write+0x140>
6700051c:	24030115 	li	v1,277
67000520:	0dc042c8 	jal	67010b20 <__errno>
67000524:	00000000 	nop
67000528:	0dc042bf 	jal	67010afc <getpid>
6700052c:	00408021 	move	s0,v0
67000530:	8e050000 	lw	a1,0(s0)
67000534:	3c036701 	lui	v1,0x6701
67000538:	3c046701 	lui	a0,0x6701
6700053c:	3c076701 	lui	a3,0x6701
67000540:	00403021 	move	a2,v0
67000544:	24080107 	li	t0,263
67000548:	246220d4 	addiu	v0,v1,8404
6700054c:	24842bdc 	addiu	a0,a0,11228
67000550:	24e72b7c 	addiu	a3,a3,11132
67000554:	afa80010 	sw	t0,16(sp)
67000558:	0dc047e8 	jal	67011fa0 <printf>
6700055c:	afa20014 	sw	v0,20(sp)
67000560:	00001821 	move	v1,zero
67000564:	8fbf0028 	lw	ra,40(sp)
67000568:	8fb10024 	lw	s1,36(sp)
6700056c:	8fb00020 	lw	s0,32(sp)
67000570:	00601021 	move	v0,v1
67000574:	03e00008 	jr	ra
67000578:	27bd0030 	addiu	sp,sp,48
6700057c:	0dc047cc 	jal	67011f30 <set_config>
67000580:	24060004 	li	a2,4
67000584:	0443ffcb 	bgezl	v0,670004b4 <setting_cfg_write+0x3c>
67000588:	ae20004c 	sw	zero,76(s1)
6700058c:	0dc042c8 	jal	67010b20 <__errno>
67000590:	00000000 	nop
67000594:	0dc042bf 	jal	67010afc <getpid>
67000598:	00408021 	move	s0,v0
6700059c:	3c0c6701 	lui	t4,0x6701
670005a0:	3c0b6701 	lui	t3,0x6701
670005a4:	8e050000 	lw	a1,0(s0)
670005a8:	25842c28 	addiu	a0,t4,11304
670005ac:	00403021 	move	a2,v0
670005b0:	25672b7c 	addiu	a3,t3,11132
670005b4:	2403011d 	li	v1,285
670005b8:	3c0e6701 	lui	t6,0x6701
670005bc:	25cd20d4 	addiu	t5,t6,8404
670005c0:	afa30010 	sw	v1,16(sp)
670005c4:	afad0014 	sw	t5,20(sp)
670005c8:	0dc047e8 	jal	67011fa0 <printf>
670005cc:	afb10018 	sw	s1,24(sp)
670005d0:	1000ffe4 	b	67000564 <setting_cfg_write+0xec>
670005d4:	00001821 	move	v1,zero

670005d8 <setting_cfg_write_all>:
670005d8:	27bdffd8 	addiu	sp,sp,-40
670005dc:	afb20020 	sw	s2,32(sp)
670005e0:	afbf0024 	sw	ra,36(sp)
670005e4:	afb1001c 	sw	s1,28(sp)
670005e8:	afb00018 	sw	s0,24(sp)
670005ec:	10800013 	beqz	a0,6700063c <setting_cfg_write_all+0x64>
670005f0:	00a09021 	move	s2,a1
670005f4:	18a0000a 	blez	a1,67000620 <setting_cfg_write_all+0x48>
670005f8:	00008821 	move	s1,zero
670005fc:	00808021 	move	s0,a0
67000600:	02002021 	move	a0,s0
67000604:	0dc0011e 	jal	67000478 <setting_cfg_write>
67000608:	26310001 	addiu	s1,s1,1
6700060c:	26100050 	addiu	s0,s0,80
67000610:	1040001a 	beqz	v0,6700067c <setting_cfg_write_all+0xa4>
67000614:	0232182a 	slt	v1,s1,s2
67000618:	1460fffa 	bnez	v1,67000604 <setting_cfg_write_all+0x2c>
6700061c:	02002021 	move	a0,s0
67000620:	8fbf0024 	lw	ra,36(sp)
67000624:	8fb20020 	lw	s2,32(sp)
67000628:	8fb1001c 	lw	s1,28(sp)
6700062c:	8fb00018 	lw	s0,24(sp)
67000630:	24020001 	li	v0,1
67000634:	03e00008 	jr	ra
67000638:	27bd0028 	addiu	sp,sp,40
6700063c:	0dc042c8 	jal	67010b20 <__errno>
67000640:	00000000 	nop
67000644:	0dc042bf 	jal	67010afc <getpid>
67000648:	00408021 	move	s0,v0
6700064c:	8e050000 	lw	a1,0(s0)
67000650:	3c046701 	lui	a0,0x6701
67000654:	3c076701 	lui	a3,0x6701
67000658:	3c036701 	lui	v1,0x6701
6700065c:	00403021 	move	a2,v0
67000660:	24080130 	li	t0,304
67000664:	246220e8 	addiu	v0,v1,8424
67000668:	24842b90 	addiu	a0,a0,11152
6700066c:	24e72b7c 	addiu	a3,a3,11132
67000670:	afa80010 	sw	t0,16(sp)
67000674:	0dc047e8 	jal	67011fa0 <printf>
67000678:	afa20014 	sw	v0,20(sp)
6700067c:	8fbf0024 	lw	ra,36(sp)
67000680:	8fb20020 	lw	s2,32(sp)
67000684:	8fb1001c 	lw	s1,28(sp)
67000688:	8fb00018 	lw	s0,24(sp)
6700068c:	00001021 	move	v0,zero
67000690:	03e00008 	jr	ra
67000694:	27bd0028 	addiu	sp,sp,40

67000698 <_menu_update_minor_info>:
67000698:	27bdffe0 	addiu	sp,sp,-32
6700069c:	3c046701 	lui	a0,0x6701
670006a0:	afb00010 	sw	s0,16(sp)
670006a4:	afbf0018 	sw	ra,24(sp)
670006a8:	afb10014 	sw	s1,20(sp)
670006ac:	24906650 	addiu	s0,a0,26192
670006b0:	8e030038 	lw	v1,56(s0)
670006b4:	24020001 	li	v0,1
670006b8:	1062001e 	beq	v1,v0,67000734 <_menu_update_minor_info+0x9c>
670006bc:	3c056702 	lui	a1,0x6702
670006c0:	8e070058 	lw	a3,88(s0)
670006c4:	24060001 	li	a2,1
670006c8:	10e60023 	beq	a3,a2,67000758 <_menu_update_minor_info+0xc0>
670006cc:	3c086702 	lui	t0,0x6702
670006d0:	8e0a0078 	lw	t2,120(s0)
670006d4:	24090001 	li	t1,1
670006d8:	11490028 	beq	t2,t1,6700077c <_menu_update_minor_info+0xe4>
670006dc:	3c0b6702 	lui	t3,0x6702
670006e0:	8e0d0098 	lw	t5,152(s0)
670006e4:	240c0001 	li	t4,1
670006e8:	11ac002d 	beq	t5,t4,670007a0 <_menu_update_minor_info+0x108>
670006ec:	3c0e6702 	lui	t6,0x6702
670006f0:	8e110158 	lw	s1,344(s0)
670006f4:	240f0001 	li	t7,1
670006f8:	122f0032 	beq	s1,t7,670007c4 <_menu_update_minor_info+0x12c>
670006fc:	3c186702 	lui	t8,0x6702
67000700:	8e0300b8 	lw	v1,184(s0)
67000704:	24020001 	li	v0,1
67000708:	1062003a 	beq	v1,v0,670007f4 <_menu_update_minor_info+0x15c>
6700070c:	3c056702 	lui	a1,0x6702
67000710:	8e0800d8 	lw	t0,216(s0)
67000714:	24040001 	li	a0,1
67000718:	11040041 	beq	t0,a0,67000820 <_menu_update_minor_info+0x188>
6700071c:	3c096702 	lui	t1,0x6702
67000720:	8fbf0018 	lw	ra,24(sp)
67000724:	8fb10014 	lw	s1,20(sp)
67000728:	8fb00010 	lw	s0,16(sp)
6700072c:	03e00008 	jr	ra
67000730:	27bd0020 	addiu	sp,sp,32
67000734:	8ca49180 	lw	a0,-28288(a1)
67000738:	0dc03676 	jal	6700d9d8 <menu_get_item>
6700073c:	8e05003c 	lw	a1,60(s0)
67000740:	1040ffdf 	beqz	v0,670006c0 <_menu_update_minor_info+0x28>
67000744:	00408821 	move	s1,v0
67000748:	0dc00ded 	jal	670037b4 <setting_list_menu_connect_type_get_cur_selected_text>
6700074c:	00000000 	nop
67000750:	1000ffdb 	b	670006c0 <_menu_update_minor_info+0x28>
67000754:	ae220020 	sw	v0,32(s1)
67000758:	8d049180 	lw	a0,-28288(t0)
6700075c:	0dc03676 	jal	6700d9d8 <menu_get_item>
67000760:	8e05005c 	lw	a1,92(s0)
67000764:	1040ffda 	beqz	v0,670006d0 <_menu_update_minor_info+0x38>
67000768:	00408821 	move	s1,v0
6700076c:	0dc016ee 	jal	67005bb8 <setting_list_menu_font_select_get_cur_selected_text>
67000770:	00000000 	nop
67000774:	1000ffd6 	b	670006d0 <_menu_update_minor_info+0x38>
67000778:	ae220020 	sw	v0,32(s1)
6700077c:	8d649180 	lw	a0,-28288(t3)
67000780:	0dc03676 	jal	6700d9d8 <menu_get_item>
67000784:	8e05007c 	lw	a1,124(s0)
67000788:	1040ffd5 	beqz	v0,670006e0 <_menu_update_minor_info+0x48>
6700078c:	00408821 	move	s1,v0
67000790:	0dc01b79 	jal	67006de4 <setting_list_menu_key_tone_get_cur_selected_text>
67000794:	00000000 	nop
67000798:	1000ffd1 	b	670006e0 <_menu_update_minor_info+0x48>
6700079c:	ae220020 	sw	v0,32(s1)
670007a0:	8dc49180 	lw	a0,-28288(t6)
670007a4:	0dc03676 	jal	6700d9d8 <menu_get_item>
670007a8:	8e05009c 	lw	a1,156(s0)
670007ac:	1040ffd0 	beqz	v0,670006f0 <_menu_update_minor_info+0x58>
670007b0:	00408821 	move	s1,v0
670007b4:	0dc02508 	jal	67009420 <setting_list_menu_show_effect_get_cur_selected_text>
670007b8:	00000000 	nop
670007bc:	1000ffcc 	b	670006f0 <_menu_update_minor_info+0x58>
670007c0:	ae220020 	sw	v0,32(s1)
670007c4:	8f049180 	lw	a0,-28288(t8)
670007c8:	0dc03676 	jal	6700d9d8 <menu_get_item>
670007cc:	8e05015c 	lw	a1,348(s0)
670007d0:	1040ffcb 	beqz	v0,67000700 <_menu_update_minor_info+0x68>
670007d4:	3c1f6701 	lui	ra,0x6701
670007d8:	8ff964f8 	lw	t9,25848(ra)
670007dc:	8e0300b8 	lw	v1,184(s0)
670007e0:	ac590020 	sw	t9,32(v0)
670007e4:	24020001 	li	v0,1
670007e8:	5462ffca 	bnel	v1,v0,67000714 <_menu_update_minor_info+0x7c>
670007ec:	8e0800d8 	lw	t0,216(s0)
670007f0:	3c056702 	lui	a1,0x6702
670007f4:	8ca49180 	lw	a0,-28288(a1)
670007f8:	0dc03676 	jal	6700d9d8 <menu_get_item>
670007fc:	8e0500bc 	lw	a1,188(s0)
67000800:	1040ffc3 	beqz	v0,67000710 <_menu_update_minor_info+0x78>
67000804:	3c076701 	lui	a3,0x6701
67000808:	8ce66598 	lw	a2,26008(a3)
6700080c:	8e0800d8 	lw	t0,216(s0)
67000810:	24040001 	li	a0,1
67000814:	1504ffc2 	bne	t0,a0,67000720 <_menu_update_minor_info+0x88>
67000818:	ac460020 	sw	a2,32(v0)
6700081c:	3c096702 	lui	t1,0x6702
67000820:	8d249180 	lw	a0,-28288(t1)
67000824:	0dc03676 	jal	6700d9d8 <menu_get_item>
67000828:	8e0500dc 	lw	a1,220(s0)
6700082c:	1040ffbc 	beqz	v0,67000720 <_menu_update_minor_info+0x88>
67000830:	3c0a6701 	lui	t2,0x6701
67000834:	8d5065e8 	lw	s0,26088(t2)
67000838:	8fbf0018 	lw	ra,24(sp)
6700083c:	ac500020 	sw	s0,32(v0)
67000840:	8fb10014 	lw	s1,20(sp)
67000844:	8fb00010 	lw	s0,16(sp)
67000848:	03e00008 	jr	ra
6700084c:	27bd0020 	addiu	sp,sp,32

67000850 <myatoi>:
67000850:	00803021 	move	a2,a0
67000854:	00003821 	move	a3,zero
67000858:	10800014 	beqz	a0,670008ac <myatoi+0x5c>
6700085c:	00001021 	move	v0,zero
67000860:	90850000 	lbu	a1,0(a0)
67000864:	24a4ffd0 	addiu	a0,a1,-48
67000868:	308300ff 	andi	v1,a0,0xff
6700086c:	2c62000a 	sltiu	v0,v1,10
67000870:	1040000e 	beqz	v0,670008ac <myatoi+0x5c>
67000874:	00e01021 	move	v0,a3
67000878:	24c60001 	addiu	a2,a2,1
6700087c:	7c055c20 	seb	t3,a1
67000880:	90c50000 	lbu	a1,0(a2)
67000884:	00077080 	sll	t6,a3,0x2
67000888:	01c76821 	addu	t5,t6,a3
6700088c:	24acffd0 	addiu	t4,a1,-48
67000890:	318700ff 	andi	a3,t4,0xff
67000894:	000d5040 	sll	t2,t5,0x1
67000898:	014b4821 	addu	t1,t2,t3
6700089c:	2ce8000a 	sltiu	t0,a3,10
670008a0:	1500fff5 	bnez	t0,67000878 <myatoi+0x28>
670008a4:	2527ffd0 	addiu	a3,t1,-48
670008a8:	00e01021 	move	v0,a3
670008ac:	03e00008 	jr	ra
670008b0:	00000000 	nop

670008b4 <_delete_sofkeyboard_widget>:
670008b4:	27bdffe8 	addiu	sp,sp,-24
670008b8:	afb00010 	sw	s0,16(sp)
670008bc:	afbf0014 	sw	ra,20(sp)
670008c0:	3c106702 	lui	s0,0x6702
670008c4:	8e029b10 	lw	v0,-25840(s0)
670008c8:	8c430024 	lw	v1,36(v0)
670008cc:	14600006 	bnez	v1,670008e8 <_delete_sofkeyboard_widget+0x34>
670008d0:	00602021 	move	a0,v1
670008d4:	8fbf0014 	lw	ra,20(sp)
670008d8:	8fb00010 	lw	s0,16(sp)
670008dc:	24020001 	li	v0,1
670008e0:	03e00008 	jr	ra
670008e4:	27bd0018 	addiu	sp,sp,24
670008e8:	0dc036c3 	jal	6700db0c <softkeyboard_delete>
670008ec:	00000000 	nop
670008f0:	8e059b10 	lw	a1,-25840(s0)
670008f4:	3c066702 	lui	a2,0x6702
670008f8:	8cc4917c 	lw	a0,-28292(a2)
670008fc:	0dc02bab 	jal	6700aeac <setting_list_widget_menu_show>
67000900:	aca00024 	sw	zero,36(a1)
67000904:	8fbf0014 	lw	ra,20(sp)
67000908:	8fb00010 	lw	s0,16(sp)
6700090c:	24020001 	li	v0,1
67000910:	03e00008 	jr	ra
67000914:	27bd0018 	addiu	sp,sp,24

67000918 <_softkeyboard_widget_cb>:
67000918:	27bdffe0 	addiu	sp,sp,-32
6700091c:	3c036701 	lui	v1,0x6701
67000920:	24020001 	li	v0,1
67000924:	afb10014 	sw	s1,20(sp)
67000928:	afb00010 	sw	s0,16(sp)
6700092c:	afbf0018 	sw	ra,24(sp)
67000930:	24715ec4 	addiu	s1,v1,24260
67000934:	24060200 	li	a2,512
67000938:	10a20008 	beq	a1,v0,6700095c <_softkeyboard_widget_cb+0x44>
6700093c:	00a08021 	move	s0,a1
67000940:	24040002 	li	a0,2
67000944:	10a40014 	beq	a1,a0,67000998 <_softkeyboard_widget_cb+0x80>
67000948:	8fbf0018 	lw	ra,24(sp)
6700094c:	8fb10014 	lw	s1,20(sp)
67000950:	8fb00010 	lw	s0,16(sp)
67000954:	03e00008 	jr	ra
67000958:	27bd0020 	addiu	sp,sp,32
6700095c:	3c086702 	lui	t0,0x6702
67000960:	8d079b10 	lw	a3,-25840(t0)
67000964:	8e250634 	lw	a1,1588(s1)
67000968:	0dc036c6 	jal	6700db18 <softkeyboard_get_text>
6700096c:	8ce40024 	lw	a0,36(a3)
67000970:	0dc0022d 	jal	670008b4 <_delete_sofkeyboard_widget>
67000974:	00000000 	nop
67000978:	3c056701 	lui	a1,0x6701
6700097c:	ae30063c 	sw	s0,1596(s1)
67000980:	8fbf0018 	lw	ra,24(sp)
67000984:	8fb10014 	lw	s1,20(sp)
67000988:	8fb00010 	lw	s0,16(sp)
6700098c:	24a464b4 	addiu	a0,a1,25780
67000990:	09c0011e 	j	67000478 <setting_cfg_write>
67000994:	27bd0020 	addiu	sp,sp,32
67000998:	8fb10014 	lw	s1,20(sp)
6700099c:	8fb00010 	lw	s0,16(sp)
670009a0:	09c0022d 	j	670008b4 <_delete_sofkeyboard_widget>
670009a4:	27bd0020 	addiu	sp,sp,32

670009a8 <setting_list_menu_advanced_enter>:
670009a8:	27bdfca8 	addiu	sp,sp,-856
670009ac:	afb50344 	sw	s5,836(sp)
670009b0:	27b50020 	addiu	s5,sp,32
670009b4:	afb7034c 	sw	s7,844(sp)
670009b8:	afb40340 	sw	s4,832(sp)
670009bc:	afb3033c 	sw	s3,828(sp)
670009c0:	0080a021 	move	s4,a0
670009c4:	00a0b821 	move	s7,a1
670009c8:	02a02021 	move	a0,s5
670009cc:	00002821 	move	a1,zero
670009d0:	2406030c 	li	a2,780
670009d4:	3c136702 	lui	s3,0x6702
670009d8:	afbf0350 	sw	ra,848(sp)
670009dc:	afb60348 	sw	s6,840(sp)
670009e0:	afb20338 	sw	s2,824(sp)
670009e4:	afb10334 	sw	s1,820(sp)
670009e8:	afb00330 	sw	s0,816(sp)
670009ec:	afa00018 	sw	zero,24(sp)
670009f0:	0dc04748 	jal	67011d20 <memset>
670009f4:	afa0001c 	sw	zero,28(sp)
670009f8:	8e639180 	lw	v1,-28288(s3)
670009fc:	14600070 	bnez	v1,67000bc0 <setting_list_menu_advanced_enter+0x218>
67000a00:	8e659180 	lw	a1,-28288(s3)
67000a04:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
67000a08:	00000000 	nop
67000a0c:	1040008c 	beqz	v0,67000c40 <setting_list_menu_advanced_enter+0x298>
67000a10:	3c055277 	lui	a1,0x5277
67000a14:	00402021 	move	a0,v0
67000a18:	0dc036fc 	jal	6700dbf0 <get_scene_child>
67000a1c:	34a5424b 	ori	a1,a1,0x424b
67000a20:	104000bd 	beqz	v0,67000d18 <setting_list_menu_advanced_enter+0x370>
67000a24:	00409021 	move	s2,v0
67000a28:	3c186701 	lui	t8,0x6701
67000a2c:	27105294 	addiu	s0,t8,21140
67000a30:	02002021 	move	a0,s0
67000a34:	0dc00008 	jal	67000020 <setting_cfg_init>
67000a38:	2405000f 	li	a1,15
67000a3c:	02002021 	move	a0,s0
67000a40:	0dc000ee 	jal	670003b8 <setting_cfg_read_all>
67000a44:	2405000f 	li	a1,15
67000a48:	8e0f0048 	lw	t7,72(s0)
67000a4c:	3c166701 	lui	s6,0x6701
67000a50:	11e00079 	beqz	t7,67000c38 <setting_list_menu_advanced_enter+0x290>
67000a54:	26d16650 	addiu	s1,s6,26192
67000a58:	8e190098 	lw	t9,152(s0)
67000a5c:	53200001 	beqzl	t9,67000a64 <setting_list_menu_advanced_enter+0xbc>
67000a60:	ae200038 	sw	zero,56(s1)
67000a64:	8e1f00e8 	lw	ra,232(s0)
67000a68:	53e00001 	beqzl	ra,67000a70 <setting_list_menu_advanced_enter+0xc8>
67000a6c:	ae200058 	sw	zero,88(s1)
67000a70:	8e030138 	lw	v1,312(s0)
67000a74:	50600001 	beqzl	v1,67000a7c <setting_list_menu_advanced_enter+0xd4>
67000a78:	ae200078 	sw	zero,120(s1)
67000a7c:	8e070188 	lw	a3,392(s0)
67000a80:	50e00001 	beqzl	a3,67000a88 <setting_list_menu_advanced_enter+0xe0>
67000a84:	ae200098 	sw	zero,152(s1)
67000a88:	8e0401d8 	lw	a0,472(s0)
67000a8c:	50800001 	beqzl	a0,67000a94 <setting_list_menu_advanced_enter+0xec>
67000a90:	ae2000b8 	sw	zero,184(s1)
67000a94:	8e050228 	lw	a1,552(s0)
67000a98:	50a00001 	beqzl	a1,67000aa0 <setting_list_menu_advanced_enter+0xf8>
67000a9c:	ae2000d8 	sw	zero,216(s1)
67000aa0:	8e020278 	lw	v0,632(s0)
67000aa4:	50400001 	beqzl	v0,67000aac <setting_list_menu_advanced_enter+0x104>
67000aa8:	ae2000f8 	sw	zero,248(s1)
67000aac:	8e0602c8 	lw	a2,712(s0)
67000ab0:	50c00001 	beqzl	a2,67000ab8 <setting_list_menu_advanced_enter+0x110>
67000ab4:	ae200118 	sw	zero,280(s1)
67000ab8:	8e080318 	lw	t0,792(s0)
67000abc:	51000001 	beqzl	t0,67000ac4 <setting_list_menu_advanced_enter+0x11c>
67000ac0:	ae200138 	sw	zero,312(s1)
67000ac4:	8e090368 	lw	t1,872(s0)
67000ac8:	51200001 	beqzl	t1,67000ad0 <setting_list_menu_advanced_enter+0x128>
67000acc:	ae200158 	sw	zero,344(s1)
67000ad0:	8e0a03b8 	lw	t2,952(s0)
67000ad4:	51400001 	beqzl	t2,67000adc <setting_list_menu_advanced_enter+0x134>
67000ad8:	ae200178 	sw	zero,376(s1)
67000adc:	8e0b0408 	lw	t3,1032(s0)
67000ae0:	51600001 	beqzl	t3,67000ae8 <setting_list_menu_advanced_enter+0x140>
67000ae4:	ae200198 	sw	zero,408(s1)
67000ae8:	8e0c0458 	lw	t4,1112(s0)
67000aec:	51800001 	beqzl	t4,67000af4 <setting_list_menu_advanced_enter+0x14c>
67000af0:	ae2001b8 	sw	zero,440(s1)
67000af4:	8e0d04a8 	lw	t5,1192(s0)
67000af8:	51a00001 	beqzl	t5,67000b00 <setting_list_menu_advanced_enter+0x158>
67000afc:	ae2001d8 	sw	zero,472(s1)
67000b00:	02002021 	move	a0,s0
67000b04:	0dc0005c 	jal	67000170 <setting_cfg_deinit>
67000b08:	2405000f 	li	a1,15
67000b0c:	02202821 	move	a1,s1
67000b10:	02402021 	move	a0,s2
67000b14:	02a03021 	move	a2,s5
67000b18:	2407000f 	li	a3,15
67000b1c:	0dc02cb0 	jal	6700b2c0 <menu_load_item_resource>
67000b20:	3c116701 	lui	s1,0x6701
67000b24:	263065f8 	addiu	s0,s1,26104
67000b28:	0040b021 	move	s6,v0
67000b2c:	2411000a 	li	s1,10
67000b30:	8e050000 	lw	a1,0(s0)
67000b34:	0dc03700 	jal	6700dc00 <get_resgroup_child>
67000b38:	02402021 	move	a0,s2
67000b3c:	10400006 	beqz	v0,67000b58 <setting_list_menu_advanced_enter+0x1b0>
67000b40:	2631ffff 	addiu	s1,s1,-1
67000b44:	9059001e 	lbu	t9,30(v0)
67000b48:	9058001d 	lbu	t8,29(v0)
67000b4c:	00197a00 	sll	t7,t9,0x8
67000b50:	01f87025 	or	t6,t7,t8
67000b54:	a60e0004 	sh	t6,4(s0)
67000b58:	0621fff5 	bgez	s1,67000b30 <setting_list_menu_advanced_enter+0x188>
67000b5c:	26100008 	addiu	s0,s0,8
67000b60:	0dc03664 	jal	6700d990 <menu_create>
67000b64:	00000000 	nop
67000b68:	1440000c 	bnez	v0,67000b9c <setting_list_menu_advanced_enter+0x1f4>
67000b6c:	ae629180 	sw	v0,-28288(s3)
67000b70:	0dc042c8 	jal	67010b20 <__errno>
67000b74:	3c146701 	lui	s4,0x6701
67000b78:	0dc042bf 	jal	67010afc <getpid>
67000b7c:	0040a821 	move	s5,v0
67000b80:	3c136701 	lui	s3,0x6701
67000b84:	8ea50000 	lw	a1,0(s5)
67000b88:	26842c64 	addiu	a0,s4,11364
67000b8c:	00403021 	move	a2,v0
67000b90:	26672c9c 	addiu	a3,s3,11420
67000b94:	10000035 	b	67000c6c <setting_list_menu_advanced_enter+0x2c4>
67000b98:	24030102 	li	v1,258
67000b9c:	00402021 	move	a0,v0
67000ba0:	02a02821 	move	a1,s5
67000ba4:	02c03021 	move	a2,s6
67000ba8:	0dc0367f 	jal	6700d9fc <menu_append_items>
67000bac:	3c106702 	lui	s0,0x6702
67000bb0:	8e049180 	lw	a0,-28288(s0)
67000bb4:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
67000bb8:	00002821 	move	a1,zero
67000bbc:	8e659180 	lw	a1,-28288(s3)
67000bc0:	0dc0369a 	jal	6700da68 <menuview_set_menu>
67000bc4:	02802021 	move	a0,s4
67000bc8:	3c106701 	lui	s0,0x6701
67000bcc:	02802021 	move	a0,s4
67000bd0:	0dc0368e 	jal	6700da38 <menuview_load_style>
67000bd4:	24050008 	li	a1,8
67000bd8:	8e1665f4 	lw	s6,26100(s0)
67000bdc:	2412ffff 	li	s2,-1
67000be0:	12d20043 	beq	s6,s2,67000cf0 <setting_list_menu_advanced_enter+0x348>
67000be4:	3c026700 	lui	v0,0x6700
67000be8:	0dc001a6 	jal	67000698 <_menu_update_minor_info>
67000bec:	00000000 	nop
67000bf0:	02802021 	move	a0,s4
67000bf4:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
67000bf8:	02e02821 	move	a1,s7
67000bfc:	3c176702 	lui	s7,0x6702
67000c00:	3c046702 	lui	a0,0x6702
67000c04:	aef4917c 	sw	s4,-28292(s7)
67000c08:	8c829180 	lw	v0,-28288(a0)
67000c0c:	8fbf0350 	lw	ra,848(sp)
67000c10:	8fb7034c 	lw	s7,844(sp)
67000c14:	8fb60348 	lw	s6,840(sp)
67000c18:	8fb50344 	lw	s5,836(sp)
67000c1c:	8fb40340 	lw	s4,832(sp)
67000c20:	8fb3033c 	lw	s3,828(sp)
67000c24:	8fb20338 	lw	s2,824(sp)
67000c28:	8fb10334 	lw	s1,820(sp)
67000c2c:	8fb00330 	lw	s0,816(sp)
67000c30:	03e00008 	jr	ra
67000c34:	27bd0358 	addiu	sp,sp,856
67000c38:	1000ff87 	b	67000a58 <setting_list_menu_advanced_enter+0xb0>
67000c3c:	ae200018 	sw	zero,24(s1)
67000c40:	0dc042c8 	jal	67010b20 <__errno>
67000c44:	00000000 	nop
67000c48:	0dc042bf 	jal	67010afc <getpid>
67000c4c:	00408021 	move	s0,v0
67000c50:	3c046701 	lui	a0,0x6701
67000c54:	3c076701 	lui	a3,0x6701
67000c58:	8e050000 	lw	a1,0(s0)
67000c5c:	24842cbc 	addiu	a0,a0,11452
67000c60:	00403021 	move	a2,v0
67000c64:	24e72c9c 	addiu	a3,a3,11420
67000c68:	240300ea 	li	v1,234
67000c6c:	3c0e6701 	lui	t6,0x6701
67000c70:	25cd2124 	addiu	t5,t6,8484
67000c74:	afa30010 	sw	v1,16(sp)
67000c78:	0dc047e8 	jal	67011fa0 <printf>
67000c7c:	afad0014 	sw	t5,20(sp)
67000c80:	0dc042c8 	jal	67010b20 <__errno>
67000c84:	00000000 	nop
67000c88:	0dc042bf 	jal	67010afc <getpid>
67000c8c:	00409021 	move	s2,v0
67000c90:	8e450000 	lw	a1,0(s2)
67000c94:	3c0c6701 	lui	t4,0x6701
67000c98:	3c0b6701 	lui	t3,0x6701
67000c9c:	3c096701 	lui	t1,0x6701
67000ca0:	240a00bd 	li	t2,189
67000ca4:	25282100 	addiu	t0,t1,8448
67000ca8:	25842cf8 	addiu	a0,t4,11512
67000cac:	00403021 	move	a2,v0
67000cb0:	25672c9c 	addiu	a3,t3,11420
67000cb4:	afaa0010 	sw	t2,16(sp)
67000cb8:	0dc047e8 	jal	67011fa0 <printf>
67000cbc:	afa80014 	sw	t0,20(sp)
67000cc0:	8fbf0350 	lw	ra,848(sp)
67000cc4:	8fb7034c 	lw	s7,844(sp)
67000cc8:	8fb60348 	lw	s6,840(sp)
67000ccc:	8fb50344 	lw	s5,836(sp)
67000cd0:	8fb40340 	lw	s4,832(sp)
67000cd4:	8fb3033c 	lw	s3,828(sp)
67000cd8:	8fb20338 	lw	s2,824(sp)
67000cdc:	8fb10334 	lw	s1,820(sp)
67000ce0:	8fb00330 	lw	s0,816(sp)
67000ce4:	00001021 	move	v0,zero
67000ce8:	03e00008 	jr	ra
67000cec:	27bd0358 	addiu	sp,sp,856
67000cf0:	3c036700 	lui	v1,0x6700
67000cf4:	244710cc 	addiu	a3,v0,4300
67000cf8:	247f0698 	addiu	ra,v1,1688
67000cfc:	02802021 	move	a0,s4
67000d00:	afa70018 	sw	a3,24(sp)
67000d04:	afbf001c 	sw	ra,28(sp)
67000d08:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
67000d0c:	27a50018 	addiu	a1,sp,24
67000d10:	1000ffb5 	b	67000be8 <setting_list_menu_advanced_enter+0x240>
67000d14:	ae0265f4 	sw	v0,26100(s0)
67000d18:	0dc042c8 	jal	67010b20 <__errno>
67000d1c:	00000000 	nop
67000d20:	0dc042bf 	jal	67010afc <getpid>
67000d24:	00408821 	move	s1,v0
67000d28:	3c066701 	lui	a2,0x6701
67000d2c:	24c42d34 	addiu	a0,a2,11572
67000d30:	8e250000 	lw	a1,0(s1)
67000d34:	00403021 	move	a2,v0
67000d38:	3c026701 	lui	v0,0x6701
67000d3c:	24472c9c 	addiu	a3,v0,11420
67000d40:	1000ffca 	b	67000c6c <setting_list_menu_advanced_enter+0x2c4>
67000d44:	240300f2 	li	v1,242

67000d48 <_delete_info_dialog_widget>:
67000d48:	27bdffe8 	addiu	sp,sp,-24
67000d4c:	afb00010 	sw	s0,16(sp)
67000d50:	afbf0014 	sw	ra,20(sp)
67000d54:	3c106702 	lui	s0,0x6702
67000d58:	8e029b10 	lw	v0,-25840(s0)
67000d5c:	8c43001c 	lw	v1,28(v0)
67000d60:	14600006 	bnez	v1,67000d7c <_delete_info_dialog_widget+0x34>
67000d64:	00602021 	move	a0,v1
67000d68:	8fbf0014 	lw	ra,20(sp)
67000d6c:	8fb00010 	lw	s0,16(sp)
67000d70:	24020001 	li	v0,1
67000d74:	03e00008 	jr	ra
67000d78:	27bd0018 	addiu	sp,sp,24
67000d7c:	0dc0362e 	jal	6700d8b8 <dialog_delete>
67000d80:	00000000 	nop
67000d84:	8e049b10 	lw	a0,-25840(s0)
67000d88:	8fbf0014 	lw	ra,20(sp)
67000d8c:	8fb00010 	lw	s0,16(sp)
67000d90:	24020001 	li	v0,1
67000d94:	27bd0018 	addiu	sp,sp,24
67000d98:	03e00008 	jr	ra
67000d9c:	ac80001c 	sw	zero,28(a0)

67000da0 <_info_dialog_widget_cb>:
67000da0:	2ca50002 	sltiu	a1,a1,2
67000da4:	14a00003 	bnez	a1,67000db4 <_info_dialog_widget_cb+0x14>
67000da8:	00000000 	nop
67000dac:	03e00008 	jr	ra
67000db0:	00000000 	nop
67000db4:	09c00352 	j	67000d48 <_delete_info_dialog_widget>
67000db8:	00000000 	nop

67000dbc <_delete_search_forlder_adjust_widget>:
67000dbc:	27bdffe8 	addiu	sp,sp,-24
67000dc0:	afb00010 	sw	s0,16(sp)
67000dc4:	afbf0014 	sw	ra,20(sp)
67000dc8:	3c106702 	lui	s0,0x6702
67000dcc:	8e029b10 	lw	v0,-25840(s0)
67000dd0:	8c430018 	lw	v1,24(v0)
67000dd4:	14600006 	bnez	v1,67000df0 <_delete_search_forlder_adjust_widget+0x34>
67000dd8:	00602021 	move	a0,v1
67000ddc:	8fbf0014 	lw	ra,20(sp)
67000de0:	8fb00010 	lw	s0,16(sp)
67000de4:	24020001 	li	v0,1
67000de8:	03e00008 	jr	ra
67000dec:	27bd0018 	addiu	sp,sp,24
67000df0:	0dc0363a 	jal	6700d8e8 <adjust_delete>
67000df4:	00000000 	nop
67000df8:	8e049b10 	lw	a0,-25840(s0)
67000dfc:	8fbf0014 	lw	ra,20(sp)
67000e00:	8fb00010 	lw	s0,16(sp)
67000e04:	24020001 	li	v0,1
67000e08:	27bd0018 	addiu	sp,sp,24
67000e0c:	03e00008 	jr	ra
67000e10:	ac800018 	sw	zero,24(a0)

67000e14 <_search_forlder_widget_cb>:
67000e14:	27bdffe0 	addiu	sp,sp,-32
67000e18:	afbf001c 	sw	ra,28(sp)
67000e1c:	afb00018 	sw	s0,24(sp)
67000e20:	10a00007 	beqz	a1,67000e40 <_search_forlder_widget_cb+0x2c>
67000e24:	27a40010 	addiu	a0,sp,16
67000e28:	24020001 	li	v0,1
67000e2c:	10a20025 	beq	a1,v0,67000ec4 <_search_forlder_widget_cb+0xb0>
67000e30:	8fbf001c 	lw	ra,28(sp)
67000e34:	8fb00018 	lw	s0,24(sp)
67000e38:	03e00008 	jr	ra
67000e3c:	27bd0020 	addiu	sp,sp,32
67000e40:	0dc03691 	jal	6700da44 <adjust_get_switch_status>
67000e44:	00000000 	nop
67000e48:	8fa30010 	lw	v1,16(sp)
67000e4c:	3c046701 	lui	a0,0x6701
67000e50:	3c056701 	lui	a1,0x6701
67000e54:	24905ec4 	addiu	s0,a0,24260
67000e58:	24a52d78 	addiu	a1,a1,11640
67000e5c:	10600017 	beqz	v1,67000ebc <_search_forlder_widget_cb+0xa8>
67000e60:	24060200 	li	a2,512
67000e64:	3c076701 	lui	a3,0x6701
67000e68:	24f05ec4 	addiu	s0,a3,24260
67000e6c:	3c066701 	lui	a2,0x6701
67000e70:	8e0406d4 	lw	a0,1748(s0)
67000e74:	24c52d7c 	addiu	a1,a2,11644
67000e78:	24060200 	li	a2,512
67000e7c:	0dc04632 	jal	670118c8 <strncpy>
67000e80:	00000000 	nop
67000e84:	240a0001 	li	t2,1
67000e88:	3c096701 	lui	t1,0x6701
67000e8c:	ae0a06dc 	sw	t2,1756(s0)
67000e90:	0dc0011e 	jal	67000478 <setting_cfg_write>
67000e94:	25246554 	addiu	a0,t1,25940
67000e98:	0dc0036f 	jal	67000dbc <_delete_search_forlder_adjust_widget>
67000e9c:	00000000 	nop
67000ea0:	3c086702 	lui	t0,0x6702
67000ea4:	0dc03688 	jal	6700da20 <menuview_paint>
67000ea8:	8d04917c 	lw	a0,-28292(t0)
67000eac:	8fbf001c 	lw	ra,28(sp)
67000eb0:	8fb00018 	lw	s0,24(sp)
67000eb4:	03e00008 	jr	ra
67000eb8:	27bd0020 	addiu	sp,sp,32
67000ebc:	1000ffef 	b	67000e7c <_search_forlder_widget_cb+0x68>
67000ec0:	8e0406d4 	lw	a0,1748(s0)
67000ec4:	0dc0036f 	jal	67000dbc <_delete_search_forlder_adjust_widget>
67000ec8:	00000000 	nop
67000ecc:	8fbf001c 	lw	ra,28(sp)
67000ed0:	8fb00018 	lw	s0,24(sp)
67000ed4:	03e00008 	jr	ra
67000ed8:	27bd0020 	addiu	sp,sp,32

67000edc <_delete_gsensor_support_adjust_widget>:
67000edc:	27bdffe8 	addiu	sp,sp,-24
67000ee0:	afb00010 	sw	s0,16(sp)
67000ee4:	afbf0014 	sw	ra,20(sp)
67000ee8:	3c106702 	lui	s0,0x6702
67000eec:	8e029b10 	lw	v0,-25840(s0)
67000ef0:	8c430018 	lw	v1,24(v0)
67000ef4:	14600006 	bnez	v1,67000f10 <_delete_gsensor_support_adjust_widget+0x34>
67000ef8:	00602021 	move	a0,v1
67000efc:	8fbf0014 	lw	ra,20(sp)
67000f00:	8fb00010 	lw	s0,16(sp)
67000f04:	24020001 	li	v0,1
67000f08:	03e00008 	jr	ra
67000f0c:	27bd0018 	addiu	sp,sp,24
67000f10:	0dc0363a 	jal	6700d8e8 <adjust_delete>
67000f14:	00000000 	nop
67000f18:	8e049b10 	lw	a0,-25840(s0)
67000f1c:	8fbf0014 	lw	ra,20(sp)
67000f20:	8fb00010 	lw	s0,16(sp)
67000f24:	24020001 	li	v0,1
67000f28:	27bd0018 	addiu	sp,sp,24
67000f2c:	03e00008 	jr	ra
67000f30:	ac800018 	sw	zero,24(a0)

67000f34 <_gsensor_support_widget_cb>:
67000f34:	27bdfbd8 	addiu	sp,sp,-1064
67000f38:	afb00420 	sw	s0,1056(sp)
67000f3c:	27a40010 	addiu	a0,sp,16
67000f40:	00a08021 	move	s0,a1
67000f44:	24060408 	li	a2,1032
67000f48:	afbf0424 	sw	ra,1060(sp)
67000f4c:	0dc04748 	jal	67011d20 <memset>
67000f50:	00002821 	move	a1,zero
67000f54:	12000007 	beqz	s0,67000f74 <_gsensor_support_widget_cb+0x40>
67000f58:	27a40418 	addiu	a0,sp,1048
67000f5c:	24020001 	li	v0,1
67000f60:	1202002b 	beq	s0,v0,67001010 <_gsensor_support_widget_cb+0xdc>
67000f64:	8fbf0424 	lw	ra,1060(sp)
67000f68:	8fb00420 	lw	s0,1056(sp)
67000f6c:	03e00008 	jr	ra
67000f70:	27bd0428 	addiu	sp,sp,1064
67000f74:	0dc03691 	jal	6700da44 <adjust_get_switch_status>
67000f78:	00000000 	nop
67000f7c:	8fa30418 	lw	v1,1048(sp)
67000f80:	3c046701 	lui	a0,0x6701
67000f84:	3c056701 	lui	a1,0x6701
67000f88:	24905ec4 	addiu	s0,a0,24260
67000f8c:	24a52d78 	addiu	a1,a1,11640
67000f90:	1060001d 	beqz	v1,67001008 <_gsensor_support_widget_cb+0xd4>
67000f94:	24060200 	li	a2,512
67000f98:	3c076701 	lui	a3,0x6701
67000f9c:	24f05ec4 	addiu	s0,a3,24260
67000fa0:	3c066701 	lui	a2,0x6701
67000fa4:	8e040724 	lw	a0,1828(s0)
67000fa8:	24c52d7c 	addiu	a1,a2,11644
67000fac:	24060200 	li	a2,512
67000fb0:	0dc04632 	jal	670118c8 <strncpy>
67000fb4:	00000000 	nop
67000fb8:	240c0001 	li	t4,1
67000fbc:	3c0b6701 	lui	t3,0x6701
67000fc0:	ae0c072c 	sw	t4,1836(s0)
67000fc4:	0dc0011e 	jal	67000478 <setting_cfg_write>
67000fc8:	256465a4 	addiu	a0,t3,26020
67000fcc:	3c0a6701 	lui	t2,0x6701
67000fd0:	25442d80 	addiu	a0,t2,11648
67000fd4:	27a50010 	addiu	a1,sp,16
67000fd8:	24090fbc 	li	t1,4028
67000fdc:	0dc0376d 	jal	6700ddb4 <send_async_msg>
67000fe0:	afa90010 	sw	t1,16(sp)
67000fe4:	0dc003b7 	jal	67000edc <_delete_gsensor_support_adjust_widget>
67000fe8:	00000000 	nop
67000fec:	3c086702 	lui	t0,0x6702
67000ff0:	0dc03688 	jal	6700da20 <menuview_paint>
67000ff4:	8d04917c 	lw	a0,-28292(t0)
67000ff8:	8fbf0424 	lw	ra,1060(sp)
67000ffc:	8fb00420 	lw	s0,1056(sp)
67001000:	03e00008 	jr	ra
67001004:	27bd0428 	addiu	sp,sp,1064
67001008:	1000ffe9 	b	67000fb0 <_gsensor_support_widget_cb+0x7c>
6700100c:	8e040724 	lw	a0,1828(s0)
67001010:	0dc003b7 	jal	67000edc <_delete_gsensor_support_adjust_widget>
67001014:	00000000 	nop
67001018:	8fbf0424 	lw	ra,1060(sp)
6700101c:	8fb00420 	lw	s0,1056(sp)
67001020:	03e00008 	jr	ra
67001024:	27bd0428 	addiu	sp,sp,1064

67001028 <_progress_box_widget_cb>:
67001028:	27bdffe0 	addiu	sp,sp,-32
6700102c:	afb00018 	sw	s0,24(sp)
67001030:	afbf001c 	sw	ra,28(sp)
67001034:	10a00005 	beqz	a1,6700104c <_progress_box_widget_cb+0x24>
67001038:	3c106701 	lui	s0,0x6701
6700103c:	8fbf001c 	lw	ra,28(sp)
67001040:	8fb00018 	lw	s0,24(sp)
67001044:	03e00008 	jr	ra
67001048:	27bd0020 	addiu	sp,sp,32
6700104c:	0dc03755 	jal	6700dd54 <kill_timer>
67001050:	8e046834 	lw	a0,26676(s0)
67001054:	2403ffff 	li	v1,-1
67001058:	0dc047db 	jal	67011f6c <sync_config>
6700105c:	ae036834 	sw	v1,26676(s0)
67001060:	04400008 	bltz	v0,67001084 <_progress_box_widget_cb+0x5c>
67001064:	3c056700 	lui	a1,0x6700
67001068:	8fbf001c 	lw	ra,28(sp)
6700106c:	8fb00018 	lw	s0,24(sp)
67001070:	240407d0 	li	a0,2000
67001074:	00003021 	move	a2,zero
67001078:	24a51844 	addiu	a1,a1,6212
6700107c:	09c0373a 	j	6700dce8 <set_single_shot_timer>
67001080:	27bd0020 	addiu	sp,sp,32
67001084:	0dc042c8 	jal	67010b20 <__errno>
67001088:	00000000 	nop
6700108c:	0dc042bf 	jal	67010afc <getpid>
67001090:	00408021 	move	s0,v0
67001094:	8e050000 	lw	a1,0(s0)
67001098:	3c086701 	lui	t0,0x6701
6700109c:	3c046701 	lui	a0,0x6701
670010a0:	3c076701 	lui	a3,0x6701
670010a4:	00403021 	move	a2,v0
670010a8:	2409061e 	li	t1,1566
670010ac:	25022130 	addiu	v0,t0,8496
670010b0:	24842da0 	addiu	a0,a0,11680
670010b4:	24e72c9c 	addiu	a3,a3,11420
670010b8:	afa90010 	sw	t1,16(sp)
670010bc:	0dc047e8 	jal	67011fa0 <printf>
670010c0:	afa20014 	sw	v0,20(sp)
670010c4:	1000ffe8 	b	67001068 <_progress_box_widget_cb+0x40>
670010c8:	3c056700 	lui	a1,0x6700

670010cc <_menu_deinit>:
670010cc:	27bdffe0 	addiu	sp,sp,-32
670010d0:	afb00010 	sw	s0,16(sp)
670010d4:	afbf001c 	sw	ra,28(sp)
670010d8:	afb20018 	sw	s2,24(sp)
670010dc:	afb10014 	sw	s1,20(sp)
670010e0:	3c106702 	lui	s0,0x6702
670010e4:	8e049180 	lw	a0,-28288(s0)
670010e8:	14800007 	bnez	a0,67001108 <_menu_deinit+0x3c>
670010ec:	00001021 	move	v0,zero
670010f0:	8fbf001c 	lw	ra,28(sp)
670010f4:	8fb20018 	lw	s2,24(sp)
670010f8:	8fb10014 	lw	s1,20(sp)
670010fc:	8fb00010 	lw	s0,16(sp)
67001100:	03e00008 	jr	ra
67001104:	27bd0020 	addiu	sp,sp,32
67001108:	0dc03667 	jal	6700d99c <menu_delete>
6700110c:	3c116701 	lui	s1,0x6701
67001110:	8e2465f4 	lw	a0,26100(s1)
67001114:	2412ffff 	li	s2,-1
67001118:	10920004 	beq	a0,s2,6700112c <_menu_deinit+0x60>
6700111c:	ae009180 	sw	zero,-28288(s0)
67001120:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
67001124:	00000000 	nop
67001128:	ae3265f4 	sw	s2,26100(s1)
6700112c:	3c026702 	lui	v0,0x6702
67001130:	3c106702 	lui	s0,0x6702
67001134:	0dc0022d 	jal	670008b4 <_delete_sofkeyboard_widget>
67001138:	ac40917c 	sw	zero,-28292(v0)
6700113c:	0dc00352 	jal	67000d48 <_delete_info_dialog_widget>
67001140:	00000000 	nop
67001144:	0dc0036f 	jal	67000dbc <_delete_search_forlder_adjust_widget>
67001148:	00000000 	nop
6700114c:	8e039b10 	lw	v1,-25840(s0)
67001150:	8c64002c 	lw	a0,44(v1)
67001154:	14800015 	bnez	a0,670011ac <_menu_deinit+0xe0>
67001158:	00000000 	nop
6700115c:	3c106701 	lui	s0,0x6701
67001160:	8e046834 	lw	a0,26676(s0)
67001164:	18800005 	blez	a0,6700117c <_menu_deinit+0xb0>
67001168:	3c056701 	lui	a1,0x6701
6700116c:	0dc03755 	jal	6700dd54 <kill_timer>
67001170:	00000000 	nop
67001174:	ae126834 	sw	s2,26676(s0)
67001178:	3c056701 	lui	a1,0x6701
6700117c:	8ca46830 	lw	a0,26672(a1)
67001180:	18800004 	blez	a0,67001194 <_menu_deinit+0xc8>
67001184:	8fbf001c 	lw	ra,28(sp)
67001188:	0dc03755 	jal	6700dd54 <kill_timer>
6700118c:	00000000 	nop
67001190:	8fbf001c 	lw	ra,28(sp)
67001194:	8fb20018 	lw	s2,24(sp)
67001198:	8fb10014 	lw	s1,20(sp)
6700119c:	8fb00010 	lw	s0,16(sp)
670011a0:	24020001 	li	v0,1
670011a4:	03e00008 	jr	ra
670011a8:	27bd0020 	addiu	sp,sp,32
670011ac:	0dc036ea 	jal	6700dba8 <progress_box_delete>
670011b0:	00000000 	nop
670011b4:	8e049b10 	lw	a0,-25840(s0)
670011b8:	1000ffe8 	b	6700115c <_menu_deinit+0x90>
670011bc:	ac80002c 	sw	zero,44(a0)

670011c0 <_menu_return>:
670011c0:	27bdffe8 	addiu	sp,sp,-24
670011c4:	afb00010 	sw	s0,16(sp)
670011c8:	afbf0014 	sw	ra,20(sp)
670011cc:	0dc00433 	jal	670010cc <_menu_deinit>
670011d0:	00808021 	move	s0,a0
670011d4:	02002021 	move	a0,s0
670011d8:	8fbf0014 	lw	ra,20(sp)
670011dc:	8fb00010 	lw	s0,16(sp)
670011e0:	24050001 	li	a1,1
670011e4:	09c01e47 	j	6700791c <setting_list_menu_main_enter>
670011e8:	27bd0018 	addiu	sp,sp,24

670011ec <_tp_calibrat_cb>:
670011ec:	27bdfbd8 	addiu	sp,sp,-1064
670011f0:	afb20420 	sw	s2,1056(sp)
670011f4:	27b20010 	addiu	s2,sp,16
670011f8:	afb1041c 	sw	s1,1052(sp)
670011fc:	afb00418 	sw	s0,1048(sp)
67001200:	24060408 	li	a2,1032
67001204:	00808821 	move	s1,a0
67001208:	00a08021 	move	s0,a1
6700120c:	02402021 	move	a0,s2
67001210:	afbf0424 	sw	ra,1060(sp)
67001214:	0dc04748 	jal	67011d20 <memset>
67001218:	00002821 	move	a1,zero
6700121c:	3c056701 	lui	a1,0x6701
67001220:	24020002 	li	v0,2
67001224:	24a52de4 	addiu	a1,a1,11748
67001228:	27a40014 	addiu	a0,sp,20
6700122c:	1202000a 	beq	s0,v0,67001258 <_tp_calibrat_cb+0x6c>
67001230:	24060400 	li	a2,1024
67001234:	24030003 	li	v1,3
67001238:	12030014 	beq	s0,v1,6700128c <_tp_calibrat_cb+0xa0>
6700123c:	02202021 	move	a0,s1
67001240:	8fbf0424 	lw	ra,1060(sp)
67001244:	8fb20420 	lw	s2,1056(sp)
67001248:	8fb1041c 	lw	s1,1052(sp)
6700124c:	8fb00418 	lw	s0,1048(sp)
67001250:	03e00008 	jr	ra
67001254:	27bd0428 	addiu	sp,sp,1064
67001258:	240707d8 	li	a3,2008
6700125c:	0dc04632 	jal	670118c8 <strncpy>
67001260:	afa70010 	sw	a3,16(sp)
67001264:	3c046701 	lui	a0,0x6701
67001268:	02402821 	move	a1,s2
6700126c:	0dc0376d 	jal	6700ddb4 <send_async_msg>
67001270:	24842e0c 	addiu	a0,a0,11788
67001274:	8fbf0424 	lw	ra,1060(sp)
67001278:	8fb20420 	lw	s2,1056(sp)
6700127c:	8fb1041c 	lw	s1,1052(sp)
67001280:	8fb00418 	lw	s0,1048(sp)
67001284:	03e00008 	jr	ra
67001288:	27bd0428 	addiu	sp,sp,1064
6700128c:	0dc00470 	jal	670011c0 <_menu_return>
67001290:	00000000 	nop
67001294:	8fbf0424 	lw	ra,1060(sp)
67001298:	8fb20420 	lw	s2,1056(sp)
6700129c:	8fb1041c 	lw	s1,1052(sp)
670012a0:	8fb00418 	lw	s0,1048(sp)
670012a4:	03e00008 	jr	ra
670012a8:	27bd0428 	addiu	sp,sp,1064

670012ac <_clear_drm_cb>:
670012ac:	3c076701 	lui	a3,0x6701
670012b0:	94e36624 	lhu	v1,26148(a3)
670012b4:	27bdffd0 	addiu	sp,sp,-48
670012b8:	24060001 	li	a2,1
670012bc:	24020002 	li	v0,2
670012c0:	afa0001c 	sw	zero,28(sp)
670012c4:	afbf002c 	sw	ra,44(sp)
670012c8:	afb00028 	sw	s0,40(sp)
670012cc:	afa60020 	sw	a2,32(sp)
670012d0:	a7a3001c 	sh	v1,28(sp)
670012d4:	10a2000e 	beq	a1,v0,67001310 <_clear_drm_cb+0x64>
670012d8:	afa00018 	sw	zero,24(sp)
670012dc:	24080003 	li	t0,3
670012e0:	10a80005 	beq	a1,t0,670012f8 <_clear_drm_cb+0x4c>
670012e4:	00000000 	nop
670012e8:	8fbf002c 	lw	ra,44(sp)
670012ec:	8fb00028 	lw	s0,40(sp)
670012f0:	03e00008 	jr	ra
670012f4:	27bd0030 	addiu	sp,sp,48
670012f8:	0dc00470 	jal	670011c0 <_menu_return>
670012fc:	00000000 	nop
67001300:	8fbf002c 	lw	ra,44(sp)
67001304:	8fb00028 	lw	s0,40(sp)
67001308:	03e00008 	jr	ra
6700130c:	27bd0030 	addiu	sp,sp,48
67001310:	0dc03631 	jal	6700d8c4 <dialog_modal>
67001314:	27a40018 	addiu	a0,sp,24
67001318:	1440fff3 	bnez	v0,670012e8 <_clear_drm_cb+0x3c>
6700131c:	24040001 	li	a0,1
67001320:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
67001324:	00000000 	nop
67001328:	0dc047b1 	jal	67011ec4 <gui_screen_update>
6700132c:	00000000 	nop
67001330:	3c046701 	lui	a0,0x6701
67001334:	3c056701 	lui	a1,0x6701
67001338:	24842e28 	addiu	a0,a0,11816
6700133c:	0dc047d4 	jal	67011f50 <clear_hds>
67001340:	24a52e34 	addiu	a1,a1,11828
67001344:	04400007 	bltz	v0,67001364 <_clear_drm_cb+0xb8>
67001348:	00000000 	nop
6700134c:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
67001350:	00002021 	move	a0,zero
67001354:	8fbf002c 	lw	ra,44(sp)
67001358:	8fb00028 	lw	s0,40(sp)
6700135c:	03e00008 	jr	ra
67001360:	27bd0030 	addiu	sp,sp,48
67001364:	0dc042c8 	jal	67010b20 <__errno>
67001368:	00000000 	nop
6700136c:	0dc042bf 	jal	67010afc <getpid>
67001370:	00408021 	move	s0,v0
67001374:	8e050000 	lw	a1,0(s0)
67001378:	3c0d6701 	lui	t5,0x6701
6700137c:	3c0c6701 	lui	t4,0x6701
67001380:	3c0a6701 	lui	t2,0x6701
67001384:	25a42e4c 	addiu	a0,t5,11852
67001388:	240b0336 	li	t3,822
6700138c:	25492148 	addiu	t1,t2,8520
67001390:	00403021 	move	a2,v0
67001394:	25872c9c 	addiu	a3,t4,11420
67001398:	afab0010 	sw	t3,16(sp)
6700139c:	0dc047e8 	jal	67011fa0 <printf>
670013a0:	afa90014 	sw	t1,20(sp)
670013a4:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
670013a8:	00002021 	move	a0,zero
670013ac:	1000ffea 	b	67001358 <_clear_drm_cb+0xac>
670013b0:	8fbf002c 	lw	ra,44(sp)

670013b4 <_set_username_cb>:
670013b4:	27bdffd8 	addiu	sp,sp,-40
670013b8:	00a01821 	move	v1,a1
670013bc:	24020002 	li	v0,2
670013c0:	3c056700 	lui	a1,0x6700
670013c4:	afb1001c 	sw	s1,28(sp)
670013c8:	afbf0020 	sw	ra,32(sp)
670013cc:	afb00018 	sw	s0,24(sp)
670013d0:	3c116702 	lui	s1,0x6702
670013d4:	1062000c 	beq	v1,v0,67001408 <_set_username_cb+0x54>
670013d8:	24a50918 	addiu	a1,a1,2328
670013dc:	24060003 	li	a2,3
670013e0:	10660005 	beq	v1,a2,670013f8 <_set_username_cb+0x44>
670013e4:	8fbf0020 	lw	ra,32(sp)
670013e8:	8fb1001c 	lw	s1,28(sp)
670013ec:	8fb00018 	lw	s0,24(sp)
670013f0:	03e00008 	jr	ra
670013f4:	27bd0028 	addiu	sp,sp,40
670013f8:	8fb1001c 	lw	s1,28(sp)
670013fc:	8fb00018 	lw	s0,24(sp)
67001400:	09c00470 	j	670011c0 <_menu_return>
67001404:	27bd0028 	addiu	sp,sp,40
67001408:	24040001 	li	a0,1
6700140c:	0dc036bd 	jal	6700daf4 <softkeyboard_create>
67001410:	8e309b10 	lw	s0,-25840(s1)
67001414:	8e239b10 	lw	v1,-25840(s1)
67001418:	ae020024 	sw	v0,36(s0)
6700141c:	8c640024 	lw	a0,36(v1)
67001420:	14800013 	bnez	a0,67001470 <_set_username_cb+0xbc>
67001424:	3c0f6702 	lui	t7,0x6702
67001428:	0dc042c8 	jal	67010b20 <__errno>
6700142c:	00000000 	nop
67001430:	0dc042bf 	jal	67010afc <getpid>
67001434:	00408821 	move	s1,v0
67001438:	8e250000 	lw	a1,0(s1)
6700143c:	3c0b6701 	lui	t3,0x6701
67001440:	3c096701 	lui	t1,0x6701
67001444:	3c076701 	lui	a3,0x6701
67001448:	240a04d5 	li	t2,1237
6700144c:	25282158 	addiu	t0,t1,8536
67001450:	25642e8c 	addiu	a0,t3,11916
67001454:	00403021 	move	a2,v0
67001458:	24e72c9c 	addiu	a3,a3,11420
6700145c:	afaa0010 	sw	t2,16(sp)
67001460:	0dc047e8 	jal	67011fa0 <printf>
67001464:	afa80014 	sw	t0,20(sp)
67001468:	1000ffdf 	b	670013e8 <_set_username_cb+0x34>
6700146c:	8fbf0020 	lw	ra,32(sp)
67001470:	0dc02ba9 	jal	6700aea4 <setting_list_widget_menu_hide>
67001474:	8de4917c 	lw	a0,-28292(t7)
67001478:	8e2e9b10 	lw	t6,-25840(s1)
6700147c:	3c0d6701 	lui	t5,0x6701
67001480:	8dc40024 	lw	a0,36(t6)
67001484:	0dc036c9 	jal	6700db24 <softkeyboard_set_text>
67001488:	8da564f8 	lw	a1,25848(t5)
6700148c:	8e2c9b10 	lw	t4,-25840(s1)
67001490:	0dc036c0 	jal	6700db00 <softkeyboard_paint>
67001494:	8d840024 	lw	a0,36(t4)
67001498:	1000ffd3 	b	670013e8 <_set_username_cb+0x34>
6700149c:	8fbf0020 	lw	ra,32(sp)

670014a0 <_gsensor_support_cb>:
670014a0:	27bdffd0 	addiu	sp,sp,-48
670014a4:	24020002 	li	v0,2
670014a8:	afbf0028 	sw	ra,40(sp)
670014ac:	afb10024 	sw	s1,36(sp)
670014b0:	10a20008 	beq	a1,v0,670014d4 <_gsensor_support_cb+0x34>
670014b4:	afb00020 	sw	s0,32(sp)
670014b8:	24030003 	li	v1,3
670014bc:	10a30035 	beq	a1,v1,67001594 <_gsensor_support_cb+0xf4>
670014c0:	8fbf0028 	lw	ra,40(sp)
670014c4:	8fb10024 	lw	s1,36(sp)
670014c8:	8fb00020 	lw	s0,32(sp)
670014cc:	03e00008 	jr	ra
670014d0:	27bd0030 	addiu	sp,sp,48
670014d4:	3c056702 	lui	a1,0x6702
670014d8:	3c066701 	lui	a2,0x6701
670014dc:	8ca49180 	lw	a0,-28288(a1)
670014e0:	8cc5672c 	lw	a1,26412(a2)
670014e4:	afa00018 	sw	zero,24(sp)
670014e8:	0dc03676 	jal	6700d9d8 <menu_get_item>
670014ec:	afa0001c 	sw	zero,28(sp)
670014f0:	10400003 	beqz	v0,67001500 <_gsensor_support_cb+0x60>
670014f4:	3c086701 	lui	t0,0x6701
670014f8:	8c440010 	lw	a0,16(v0)
670014fc:	afa40018 	sw	a0,24(sp)
67001500:	3c076701 	lui	a3,0x6701
67001504:	8d046598 	lw	a0,26008(t0)
67001508:	0dc04614 	jal	67011850 <strcmp>
6700150c:	24e52d78 	addiu	a1,a3,11640
67001510:	1440002b 	bnez	v0,670015c0 <_gsensor_support_cb+0x120>
67001514:	24090001 	li	t1,1
67001518:	afa0001c 	sw	zero,28(sp)
6700151c:	3c106702 	lui	s0,0x6702
67001520:	3c0b6700 	lui	t3,0x6700
67001524:	8e119b10 	lw	s1,-25840(s0)
67001528:	27a40018 	addiu	a0,sp,24
6700152c:	25660f34 	addiu	a2,t3,3892
67001530:	0dc03634 	jal	6700d8d0 <adjust_create>
67001534:	24050001 	li	a1,1
67001538:	8e0a9b10 	lw	t2,-25840(s0)
6700153c:	ae220018 	sw	v0,24(s1)
67001540:	8d440018 	lw	a0,24(t2)
67001544:	1480001a 	bnez	a0,670015b0 <_gsensor_support_cb+0x110>
67001548:	00000000 	nop
6700154c:	0dc042c8 	jal	67010b20 <__errno>
67001550:	00000000 	nop
67001554:	0dc042bf 	jal	67010afc <getpid>
67001558:	00408821 	move	s1,v0
6700155c:	8e250000 	lw	a1,0(s1)
67001560:	3c186701 	lui	t8,0x6701
67001564:	3c0f6701 	lui	t7,0x6701
67001568:	3c0d6701 	lui	t5,0x6701
6700156c:	240e05b4 	li	t6,1460
67001570:	25ac2174 	addiu	t4,t5,8564
67001574:	27042ed4 	addiu	a0,t8,11988
67001578:	00403021 	move	a2,v0
6700157c:	25e72c9c 	addiu	a3,t7,11420
67001580:	afae0010 	sw	t6,16(sp)
67001584:	0dc047e8 	jal	67011fa0 <printf>
67001588:	afac0014 	sw	t4,20(sp)
6700158c:	1000ffcd 	b	670014c4 <_gsensor_support_cb+0x24>
67001590:	8fbf0028 	lw	ra,40(sp)
67001594:	0dc00470 	jal	670011c0 <_menu_return>
67001598:	00000000 	nop
6700159c:	8fbf0028 	lw	ra,40(sp)
670015a0:	8fb10024 	lw	s1,36(sp)
670015a4:	8fb00020 	lw	s0,32(sp)
670015a8:	03e00008 	jr	ra
670015ac:	27bd0030 	addiu	sp,sp,48
670015b0:	0dc03658 	jal	6700d960 <adjust_paint>
670015b4:	00000000 	nop
670015b8:	1000ffc2 	b	670014c4 <_gsensor_support_cb+0x24>
670015bc:	8fbf0028 	lw	ra,40(sp)
670015c0:	1000ffd6 	b	6700151c <_gsensor_support_cb+0x7c>
670015c4:	afa9001c 	sw	t1,28(sp)

670015c8 <_search_forlder_cb>:
670015c8:	27bdffd0 	addiu	sp,sp,-48
670015cc:	24020002 	li	v0,2
670015d0:	afbf0028 	sw	ra,40(sp)
670015d4:	afb10024 	sw	s1,36(sp)
670015d8:	10a20008 	beq	a1,v0,670015fc <_search_forlder_cb+0x34>
670015dc:	afb00020 	sw	s0,32(sp)
670015e0:	24030003 	li	v1,3
670015e4:	10a30035 	beq	a1,v1,670016bc <_search_forlder_cb+0xf4>
670015e8:	8fbf0028 	lw	ra,40(sp)
670015ec:	8fb10024 	lw	s1,36(sp)
670015f0:	8fb00020 	lw	s0,32(sp)
670015f4:	03e00008 	jr	ra
670015f8:	27bd0030 	addiu	sp,sp,48
670015fc:	3c056702 	lui	a1,0x6702
67001600:	3c066701 	lui	a2,0x6701
67001604:	8ca49180 	lw	a0,-28288(a1)
67001608:	8cc5670c 	lw	a1,26380(a2)
6700160c:	afa00018 	sw	zero,24(sp)
67001610:	0dc03676 	jal	6700d9d8 <menu_get_item>
67001614:	afa0001c 	sw	zero,28(sp)
67001618:	10400003 	beqz	v0,67001628 <_search_forlder_cb+0x60>
6700161c:	3c086701 	lui	t0,0x6701
67001620:	8c440010 	lw	a0,16(v0)
67001624:	afa40018 	sw	a0,24(sp)
67001628:	3c076701 	lui	a3,0x6701
6700162c:	8d046598 	lw	a0,26008(t0)
67001630:	0dc04614 	jal	67011850 <strcmp>
67001634:	24e52d78 	addiu	a1,a3,11640
67001638:	1440002b 	bnez	v0,670016e8 <_search_forlder_cb+0x120>
6700163c:	24090001 	li	t1,1
67001640:	afa0001c 	sw	zero,28(sp)
67001644:	3c106702 	lui	s0,0x6702
67001648:	3c0b6700 	lui	t3,0x6700
6700164c:	8e119b10 	lw	s1,-25840(s0)
67001650:	27a40018 	addiu	a0,sp,24
67001654:	25660e14 	addiu	a2,t3,3604
67001658:	0dc03634 	jal	6700d8d0 <adjust_create>
6700165c:	24050001 	li	a1,1
67001660:	8e0a9b10 	lw	t2,-25840(s0)
67001664:	ae220018 	sw	v0,24(s1)
67001668:	8d440018 	lw	a0,24(t2)
6700166c:	1480001a 	bnez	a0,670016d8 <_search_forlder_cb+0x110>
67001670:	00000000 	nop
67001674:	0dc042c8 	jal	67010b20 <__errno>
67001678:	00000000 	nop
6700167c:	0dc042bf 	jal	67010afc <getpid>
67001680:	00408821 	move	s1,v0
67001684:	8e250000 	lw	a1,0(s1)
67001688:	3c186701 	lui	t8,0x6701
6700168c:	3c0f6701 	lui	t7,0x6701
67001690:	3c0d6701 	lui	t5,0x6701
67001694:	240e055c 	li	t6,1372
67001698:	25ac219c 	addiu	t4,t5,8604
6700169c:	27042ed4 	addiu	a0,t8,11988
670016a0:	00403021 	move	a2,v0
670016a4:	25e72c9c 	addiu	a3,t7,11420
670016a8:	afae0010 	sw	t6,16(sp)
670016ac:	0dc047e8 	jal	67011fa0 <printf>
670016b0:	afac0014 	sw	t4,20(sp)
670016b4:	1000ffcd 	b	670015ec <_search_forlder_cb+0x24>
670016b8:	8fbf0028 	lw	ra,40(sp)
670016bc:	0dc00470 	jal	670011c0 <_menu_return>
670016c0:	00000000 	nop
670016c4:	8fbf0028 	lw	ra,40(sp)
670016c8:	8fb10024 	lw	s1,36(sp)
670016cc:	8fb00020 	lw	s0,32(sp)
670016d0:	03e00008 	jr	ra
670016d4:	27bd0030 	addiu	sp,sp,48
670016d8:	0dc03658 	jal	6700d960 <adjust_paint>
670016dc:	00000000 	nop
670016e0:	1000ffc2 	b	670015ec <_search_forlder_cb+0x24>
670016e4:	8fbf0028 	lw	ra,40(sp)
670016e8:	1000ffd6 	b	67001644 <_search_forlder_cb+0x7c>
670016ec:	afa9001c 	sw	t1,28(sp)

670016f0 <_show_effect_cb>:
670016f0:	00a01821 	move	v1,a1
670016f4:	24020002 	li	v0,2
670016f8:	10620006 	beq	v1,v0,67001714 <_show_effect_cb+0x24>
670016fc:	00002821 	move	a1,zero
67001700:	24050003 	li	a1,3
67001704:	10650005 	beq	v1,a1,6700171c <_show_effect_cb+0x2c>
67001708:	00000000 	nop
6700170c:	03e00008 	jr	ra
67001710:	00000000 	nop
67001714:	09c024a1 	j	67009284 <setting_list_menu_show_effect_enter>
67001718:	00000000 	nop
6700171c:	09c00470 	j	670011c0 <_menu_return>
67001720:	00000000 	nop

67001724 <_set_key_tone_cb>:
67001724:	00a01821 	move	v1,a1
67001728:	24020002 	li	v0,2
6700172c:	10620006 	beq	v1,v0,67001748 <_set_key_tone_cb+0x24>
67001730:	00002821 	move	a1,zero
67001734:	24050003 	li	a1,3
67001738:	10650005 	beq	v1,a1,67001750 <_set_key_tone_cb+0x2c>
6700173c:	00000000 	nop
67001740:	03e00008 	jr	ra
67001744:	00000000 	nop
67001748:	09c01b0f 	j	67006c3c <setting_list_menu_key_tone_enter>
6700174c:	00000000 	nop
67001750:	09c00470 	j	670011c0 <_menu_return>
67001754:	00000000 	nop

67001758 <_select_font_cb>:
67001758:	00a01821 	move	v1,a1
6700175c:	24020002 	li	v0,2
67001760:	10620006 	beq	v1,v0,6700177c <_select_font_cb+0x24>
67001764:	00002821 	move	a1,zero
67001768:	24050003 	li	a1,3
6700176c:	10650005 	beq	v1,a1,67001784 <_select_font_cb+0x2c>
67001770:	00000000 	nop
67001774:	03e00008 	jr	ra
67001778:	00000000 	nop
6700177c:	09c01708 	j	67005c20 <setting_list_menu_font_select_enter>
67001780:	00000000 	nop
67001784:	09c00470 	j	670011c0 <_menu_return>
67001788:	00000000 	nop

6700178c <_connect_type_cb>:
6700178c:	00a01821 	move	v1,a1
67001790:	24020002 	li	v0,2
67001794:	10620006 	beq	v1,v0,670017b0 <_connect_type_cb+0x24>
67001798:	00002821 	move	a1,zero
6700179c:	24050003 	li	a1,3
670017a0:	10650005 	beq	v1,a1,670017b8 <_connect_type_cb+0x2c>
670017a4:	00000000 	nop
670017a8:	03e00008 	jr	ra
670017ac:	00000000 	nop
670017b0:	09c00d86 	j	67003618 <setting_list_menu_connect_type_enter>
670017b4:	00000000 	nop
670017b8:	09c00470 	j	670011c0 <_menu_return>
670017bc:	00000000 	nop

670017c0 <_player_info_cb>:
670017c0:	00a01821 	move	v1,a1
670017c4:	24020002 	li	v0,2
670017c8:	10620006 	beq	v1,v0,670017e4 <_player_info_cb+0x24>
670017cc:	00002821 	move	a1,zero
670017d0:	24050003 	li	a1,3
670017d4:	10650005 	beq	v1,a1,670017ec <_player_info_cb+0x2c>
670017d8:	00000000 	nop
670017dc:	03e00008 	jr	ra
670017e0:	00000000 	nop
670017e4:	09c0186d 	j	670061b4 <setting_list_menu_info_enter>
670017e8:	00000000 	nop
670017ec:	09c00470 	j	670011c0 <_menu_return>
670017f0:	00000000 	nop

670017f4 <_monitor_sys_check_status_timer>:
670017f4:	27bdffe0 	addiu	sp,sp,-32
670017f8:	24040002 	li	a0,2
670017fc:	afbf0018 	sw	ra,24(sp)
67001800:	0dc047df 	jal	67011f7c <system_codecheck>
67001804:	27a50010 	addiu	a1,sp,16
67001808:	3c036702 	lui	v1,0x6702
6700180c:	8c629b10 	lw	v0,-25840(v1)
67001810:	8c45002c 	lw	a1,44(v0)
67001814:	14a00005 	bnez	a1,6700182c <_monitor_sys_check_status_timer+0x38>
67001818:	00a02021 	move	a0,a1
6700181c:	8fbf0018 	lw	ra,24(sp)
67001820:	00001021 	move	v0,zero
67001824:	03e00008 	jr	ra
67001828:	27bd0020 	addiu	sp,sp,32
6700182c:	0dc03622 	jal	6700d888 <progress_box_set_cur_step>
67001830:	8fa50010 	lw	a1,16(sp)
67001834:	8fbf0018 	lw	ra,24(sp)
67001838:	00001021 	move	v0,zero
6700183c:	03e00008 	jr	ra
67001840:	27bd0020 	addiu	sp,sp,32

67001844 <_reboot_system>:
67001844:	3c046701 	lui	a0,0x6701
67001848:	27bdffd8 	addiu	sp,sp,-40
6700184c:	24842f10 	addiu	a0,a0,12048
67001850:	24050002 	li	a1,2
67001854:	00003021 	move	a2,zero
67001858:	afb1001c 	sw	s1,28(sp)
6700185c:	afbf0020 	sw	ra,32(sp)
67001860:	0dc04319 	jal	67010c64 <open>
67001864:	afb00018 	sw	s0,24(sp)
67001868:	04400007 	bltz	v0,67001888 <_reboot_system+0x44>
6700186c:	00408821 	move	s1,v0
67001870:	02202021 	move	a0,s1
67001874:	00002821 	move	a1,zero
67001878:	0dc04316 	jal	67010c58 <ioctl>
6700187c:	240603e8 	li	a2,1000
67001880:	1000ffff 	b	67001880 <_reboot_system+0x3c>
67001884:	00000000 	nop
67001888:	0dc042c8 	jal	67010b20 <__errno>
6700188c:	00000000 	nop
67001890:	0dc042bf 	jal	67010afc <getpid>
67001894:	00408021 	move	s0,v0
67001898:	8e050000 	lw	a1,0(s0)
6700189c:	3c036701 	lui	v1,0x6701
670018a0:	3c066701 	lui	a2,0x6701
670018a4:	3c076701 	lui	a3,0x6701
670018a8:	24c42f18 	addiu	a0,a2,12056
670018ac:	24080658 	li	t0,1624
670018b0:	00403021 	move	a2,v0
670018b4:	24e72c9c 	addiu	a3,a3,11420
670018b8:	246221c0 	addiu	v0,v1,8640
670018bc:	afa80010 	sw	t0,16(sp)
670018c0:	0dc047e8 	jal	67011fa0 <printf>
670018c4:	afa20014 	sw	v0,20(sp)
670018c8:	02202021 	move	a0,s1
670018cc:	00002821 	move	a1,zero
670018d0:	0dc04316 	jal	67010c58 <ioctl>
670018d4:	240603e8 	li	a2,1000
670018d8:	1000ffe9 	b	67001880 <_reboot_system+0x3c>
670018dc:	00000000 	nop

670018e0 <_create_loadingbox_widget>:
670018e0:	27bdffd8 	addiu	sp,sp,-40
670018e4:	afb1001c 	sw	s1,28(sp)
670018e8:	afbf0020 	sw	ra,32(sp)
670018ec:	afb00018 	sw	s0,24(sp)
670018f0:	3c116702 	lui	s1,0x6702
670018f4:	8e309b10 	lw	s0,-25840(s1)
670018f8:	3c056700 	lui	a1,0x6700
670018fc:	8e020030 	lw	v0,48(s0)
67001900:	24a519a8 	addiu	a1,a1,6568
67001904:	10400007 	beqz	v0,67001924 <_create_loadingbox_widget+0x44>
67001908:	24040001 	li	a0,1
6700190c:	8fbf0020 	lw	ra,32(sp)
67001910:	8fb1001c 	lw	s1,28(sp)
67001914:	8fb00018 	lw	s0,24(sp)
67001918:	24020001 	li	v0,1
6700191c:	03e00008 	jr	ra
67001920:	27bd0028 	addiu	sp,sp,40
67001924:	0dc0364c 	jal	6700d930 <loadingbox_create>
67001928:	00000000 	nop
6700192c:	8e239b10 	lw	v1,-25840(s1)
67001930:	ae020030 	sw	v0,48(s0)
67001934:	8c660030 	lw	a2,48(v1)
67001938:	14c00017 	bnez	a2,67001998 <_create_loadingbox_widget+0xb8>
6700193c:	00c02021 	move	a0,a2
67001940:	0dc042c8 	jal	67010b20 <__errno>
67001944:	00000000 	nop
67001948:	0dc042bf 	jal	67010afc <getpid>
6700194c:	00408021 	move	s0,v0
67001950:	8e050000 	lw	a1,0(s0)
67001954:	3c096701 	lui	t1,0x6701
67001958:	3c046701 	lui	a0,0x6701
6700195c:	3c076701 	lui	a3,0x6701
67001960:	240a0670 	li	t2,1648
67001964:	252821d0 	addiu	t0,t1,8656
67001968:	24842f5c 	addiu	a0,a0,12124
6700196c:	00403021 	move	a2,v0
67001970:	24e72c9c 	addiu	a3,a3,11420
67001974:	afaa0010 	sw	t2,16(sp)
67001978:	0dc047e8 	jal	67011fa0 <printf>
6700197c:	afa80014 	sw	t0,20(sp)
67001980:	8fbf0020 	lw	ra,32(sp)
67001984:	8fb1001c 	lw	s1,28(sp)
67001988:	8fb00018 	lw	s0,24(sp)
6700198c:	00001021 	move	v0,zero
67001990:	03e00008 	jr	ra
67001994:	27bd0028 	addiu	sp,sp,40
67001998:	0dc03652 	jal	6700d948 <loadingbox_paint>
6700199c:	00000000 	nop
670019a0:	1000ffdb 	b	67001910 <_create_loadingbox_widget+0x30>
670019a4:	8fbf0020 	lw	ra,32(sp)

670019a8 <_loadingbox_widget_cb>:
670019a8:	03e00008 	jr	ra
670019ac:	00000000 	nop

670019b0 <_thread_sys_check>:
670019b0:	27bdffe8 	addiu	sp,sp,-24
670019b4:	afbf0010 	sw	ra,16(sp)
670019b8:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
670019bc:	24040001 	li	a0,1
670019c0:	24040001 	li	a0,1
670019c4:	0dc047df 	jal	67011f7c <system_codecheck>
670019c8:	00002821 	move	a1,zero
670019cc:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
670019d0:	00002021 	move	a0,zero
670019d4:	8fbf0010 	lw	ra,16(sp)
670019d8:	00001021 	move	v0,zero
670019dc:	03e00008 	jr	ra
670019e0:	27bd0018 	addiu	sp,sp,24

670019e4 <_thread_format_internal>:
670019e4:	27bdffc8 	addiu	sp,sp,-56
670019e8:	24040001 	li	a0,1
670019ec:	afb20030 	sw	s2,48(sp)
670019f0:	afbf0034 	sw	ra,52(sp)
670019f4:	afb1002c 	sw	s1,44(sp)
670019f8:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
670019fc:	afb00028 	sw	s0,40(sp)
67001a00:	3c036701 	lui	v1,0x6701
67001a04:	24722f9c 	addiu	s2,v1,12188
67001a08:	02402021 	move	a0,s2
67001a0c:	0dc047f4 	jal	67011fd0 <sys_umount>
67001a10:	00002821 	move	a1,zero
67001a14:	04400099 	bltz	v0,67001c7c <_thread_format_internal+0x298>
67001a18:	00000000 	nop
67001a1c:	3c066701 	lui	a2,0x6701
67001a20:	24d12fa8 	addiu	s1,a2,12200
67001a24:	3c056701 	lui	a1,0x6701
67001a28:	24a52fb4 	addiu	a1,a1,12212
67001a2c:	0dc04122 	jal	67010488 <format>
67001a30:	02202021 	move	a0,s1
67001a34:	14400026 	bnez	v0,67001ad0 <_thread_format_internal+0xec>
67001a38:	3c0f6701 	lui	t7,0x6701
67001a3c:	25e62fbc 	addiu	a2,t7,12220
67001a40:	02202021 	move	a0,s1
67001a44:	02402821 	move	a1,s2
67001a48:	00003821 	move	a3,zero
67001a4c:	0dc047f1 	jal	67011fc4 <sys_mount>
67001a50:	afa00010 	sw	zero,16(sp)
67001a54:	04400038 	bltz	v0,67001b38 <_thread_format_internal+0x154>
67001a58:	00000000 	nop
67001a5c:	0dc03734 	jal	6700dcd0 <sys_get_main_disk>
67001a60:	00000000 	nop
67001a64:	1040006d 	beqz	v0,67001c1c <_thread_format_internal+0x238>
67001a68:	00000000 	nop
67001a6c:	0dc03734 	jal	6700dcd0 <sys_get_main_disk>
67001a70:	00000000 	nop
67001a74:	00408021 	move	s0,v0
67001a78:	24020001 	li	v0,1
67001a7c:	12020070 	beq	s0,v0,67001c40 <_thread_format_internal+0x25c>
67001a80:	24040001 	li	a0,1
67001a84:	3c076701 	lui	a3,0x6701
67001a88:	24f15ec4 	addiu	s1,a3,24260
67001a8c:	8e290458 	lw	t1,1112(s1)
67001a90:	15200044 	bnez	t1,67001ba4 <_thread_format_internal+0x1c0>
67001a94:	3c0a6701 	lui	t2,0x6701
67001a98:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
67001a9c:	00002021 	move	a0,zero
67001aa0:	3c0b6700 	lui	t3,0x6700
67001aa4:	256530cc 	addiu	a1,t3,12492
67001aa8:	24040001 	li	a0,1
67001aac:	0dc0373a 	jal	6700dce8 <set_single_shot_timer>
67001ab0:	00003021 	move	a2,zero
67001ab4:	8fbf0034 	lw	ra,52(sp)
67001ab8:	8fb20030 	lw	s2,48(sp)
67001abc:	8fb1002c 	lw	s1,44(sp)
67001ac0:	8fb00028 	lw	s0,40(sp)
67001ac4:	00001021 	move	v0,zero
67001ac8:	03e00008 	jr	ra
67001acc:	27bd0038 	addiu	sp,sp,56
67001ad0:	0dc042c8 	jal	67010b20 <__errno>
67001ad4:	00000000 	nop
67001ad8:	0dc042bf 	jal	67010afc <getpid>
67001adc:	00408021 	move	s0,v0
67001ae0:	8e050000 	lw	a1,0(s0)
67001ae4:	3c0e6701 	lui	t6,0x6701
67001ae8:	3c0d6701 	lui	t5,0x6701
67001aec:	3c0b6701 	lui	t3,0x6701
67001af0:	25c42fc0 	addiu	a0,t6,12224
67001af4:	00403021 	move	a2,v0
67001af8:	25a72c9c 	addiu	a3,t5,11420
67001afc:	240c06a6 	li	t4,1702
67001b00:	256a21ec 	addiu	t2,t3,8684
67001b04:	afac0010 	sw	t4,16(sp)
67001b08:	afaa0014 	sw	t2,20(sp)
67001b0c:	0dc047e8 	jal	67011fa0 <printf>
67001b10:	afb10018 	sw	s1,24(sp)
67001b14:	3c0f6701 	lui	t7,0x6701
67001b18:	25e62fbc 	addiu	a2,t7,12220
67001b1c:	02202021 	move	a0,s1
67001b20:	02402821 	move	a1,s2
67001b24:	00003821 	move	a3,zero
67001b28:	0dc047f1 	jal	67011fc4 <sys_mount>
67001b2c:	afa00010 	sw	zero,16(sp)
67001b30:	0441ffca 	bgez	v0,67001a5c <_thread_format_internal+0x78>
67001b34:	00000000 	nop
67001b38:	0dc042c8 	jal	67010b20 <__errno>
67001b3c:	00000000 	nop
67001b40:	0dc042bf 	jal	67010afc <getpid>
67001b44:	00408021 	move	s0,v0
67001b48:	8e050000 	lw	a1,0(s0)
67001b4c:	3c086701 	lui	t0,0x6701
67001b50:	3c036701 	lui	v1,0x6701
67001b54:	3c196701 	lui	t9,0x6701
67001b58:	241f06ab 	li	ra,1707
67001b5c:	273821ec 	addiu	t8,t9,8684
67001b60:	25042ff8 	addiu	a0,t0,12280
67001b64:	00403021 	move	a2,v0
67001b68:	24672c9c 	addiu	a3,v1,11420
67001b6c:	afbf0010 	sw	ra,16(sp)
67001b70:	afb80014 	sw	t8,20(sp)
67001b74:	afb10018 	sw	s1,24(sp)
67001b78:	afb2001c 	sw	s2,28(sp)
67001b7c:	0dc047e8 	jal	67011fa0 <printf>
67001b80:	24110001 	li	s1,1
67001b84:	0dc03734 	jal	6700dcd0 <sys_get_main_disk>
67001b88:	00000000 	nop
67001b8c:	5451ffbe 	bnel	v0,s1,67001a88 <_thread_format_internal+0xa4>
67001b90:	3c076701 	lui	a3,0x6701
67001b94:	0dc03737 	jal	6700dcdc <sys_set_main_disk>
67001b98:	00002021 	move	a0,zero
67001b9c:	1000ffba 	b	67001a88 <_thread_format_internal+0xa4>
67001ba0:	3c076701 	lui	a3,0x6701
67001ba4:	8e2404a4 	lw	a0,1188(s1)
67001ba8:	25452204 	addiu	a1,t2,8708
67001bac:	0dc04632 	jal	670118c8 <strncpy>
67001bb0:	24060200 	li	a2,512
67001bb4:	24100001 	li	s0,1
67001bb8:	3c066701 	lui	a2,0x6701
67001bbc:	24c462d4 	addiu	a0,a2,25300
67001bc0:	ae30045c 	sw	s0,1116(s1)
67001bc4:	0dc0011e 	jal	67000478 <setting_cfg_write>
67001bc8:	ae200458 	sw	zero,1112(s1)
67001bcc:	3c056701 	lui	a1,0x6701
67001bd0:	24a46324 	addiu	a0,a1,25380
67001bd4:	0dc0011e 	jal	67000478 <setting_cfg_write>
67001bd8:	ae3004ac 	sw	s0,1196(s1)
67001bdc:	3c046702 	lui	a0,0x6702
67001be0:	ac909178 	sw	s0,-28296(a0)
67001be4:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
67001be8:	00002021 	move	a0,zero
67001bec:	3c0b6700 	lui	t3,0x6700
67001bf0:	256530cc 	addiu	a1,t3,12492
67001bf4:	24040001 	li	a0,1
67001bf8:	0dc0373a 	jal	6700dce8 <set_single_shot_timer>
67001bfc:	00003021 	move	a2,zero
67001c00:	8fbf0034 	lw	ra,52(sp)
67001c04:	8fb20030 	lw	s2,48(sp)
67001c08:	8fb1002c 	lw	s1,44(sp)
67001c0c:	8fb00028 	lw	s0,40(sp)
67001c10:	00001021 	move	v0,zero
67001c14:	03e00008 	jr	ra
67001c18:	27bd0038 	addiu	sp,sp,56
67001c1c:	0dc03737 	jal	6700dcdc <sys_set_main_disk>
67001c20:	24040001 	li	a0,1
67001c24:	0dc03734 	jal	6700dcd0 <sys_get_main_disk>
67001c28:	00000000 	nop
67001c2c:	00408021 	move	s0,v0
67001c30:	24020001 	li	v0,1
67001c34:	5602ff94 	bnel	s0,v0,67001a88 <_thread_format_internal+0xa4>
67001c38:	3c076701 	lui	a3,0x6701
67001c3c:	24040001 	li	a0,1
67001c40:	0dc03740 	jal	6700dd00 <sys_get_media_dir>
67001c44:	24050013 	li	a1,19
67001c48:	00402021 	move	a0,v0
67001c4c:	02402821 	move	a1,s2
67001c50:	0dc03707 	jal	6700dc1c <sys_check_media_dir>
67001c54:	3c126701 	lui	s2,0x6701
67001c58:	26443038 	addiu	a0,s2,12344
67001c5c:	27a50020 	addiu	a1,sp,32
67001c60:	24060004 	li	a2,4
67001c64:	0dc047cc 	jal	67011f30 <set_config>
67001c68:	afb00020 	sw	s0,32(sp)
67001c6c:	0dc047db 	jal	67011f6c <sync_config>
67001c70:	00000000 	nop
67001c74:	1000ff84 	b	67001a88 <_thread_format_internal+0xa4>
67001c78:	3c076701 	lui	a3,0x6701
67001c7c:	0dc042c8 	jal	67010b20 <__errno>
67001c80:	00000000 	nop
67001c84:	0dc042bf 	jal	67010afc <getpid>
67001c88:	00408021 	move	s0,v0
67001c8c:	8e050000 	lw	a1,0(s0)
67001c90:	3c086701 	lui	t0,0x6701
67001c94:	3c046701 	lui	a0,0x6701
67001c98:	3c076701 	lui	a3,0x6701
67001c9c:	00403021 	move	a2,v0
67001ca0:	240906a1 	li	t1,1697
67001ca4:	250221ec 	addiu	v0,t0,8684
67001ca8:	24843048 	addiu	a0,a0,12360
67001cac:	24e72c9c 	addiu	a3,a3,11420
67001cb0:	afa90010 	sw	t1,16(sp)
67001cb4:	afa20014 	sw	v0,20(sp)
67001cb8:	0dc047e8 	jal	67011fa0 <printf>
67001cbc:	afb20018 	sw	s2,24(sp)
67001cc0:	1000ff57 	b	67001a20 <_thread_format_internal+0x3c>
67001cc4:	3c066701 	lui	a2,0x6701

67001cc8 <_thread_format_card>:
67001cc8:	27bdffc0 	addiu	sp,sp,-64
67001ccc:	24040001 	li	a0,1
67001cd0:	afbf0038 	sw	ra,56(sp)
67001cd4:	afb30034 	sw	s3,52(sp)
67001cd8:	afb20030 	sw	s2,48(sp)
67001cdc:	afb1002c 	sw	s1,44(sp)
67001ce0:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
67001ce4:	afb00028 	sw	s0,40(sp)
67001ce8:	24040002 	li	a0,2
67001cec:	0dc037be 	jal	6700def8 <sys_get_hotplugin_dev_info>
67001cf0:	27a50020 	addiu	a1,sp,32
67001cf4:	8fa20024 	lw	v0,36(sp)
67001cf8:	3c036701 	lui	v1,0x6701
67001cfc:	1040002b 	beqz	v0,67001dac <_thread_format_card+0xe4>
67001d00:	24733084 	addiu	s3,v1,12420
67001d04:	3c066701 	lui	a2,0x6701
67001d08:	24d13090 	addiu	s1,a2,12432
67001d0c:	3c056701 	lui	a1,0x6701
67001d10:	24a52fb4 	addiu	a1,a1,12212
67001d14:	0dc04122 	jal	67010488 <format>
67001d18:	02202021 	move	a0,s1
67001d1c:	1440003b 	bnez	v0,67001e0c <_thread_format_card+0x144>
67001d20:	3c0b6701 	lui	t3,0x6701
67001d24:	3c186701 	lui	t8,0x6701
67001d28:	27062fbc 	addiu	a2,t8,12220
67001d2c:	02202021 	move	a0,s1
67001d30:	02602821 	move	a1,s3
67001d34:	00003821 	move	a3,zero
67001d38:	02609021 	move	s2,s3
67001d3c:	0dc047f1 	jal	67011fc4 <sys_mount>
67001d40:	afa00010 	sw	zero,16(sp)
67001d44:	04400063 	bltz	v0,67001ed4 <_thread_format_card+0x20c>
67001d48:	00000000 	nop
67001d4c:	0dc03734 	jal	6700dcd0 <sys_get_main_disk>
67001d50:	00000000 	nop
67001d54:	10400044 	beqz	v0,67001e68 <_thread_format_card+0x1a0>
67001d58:	00000000 	nop
67001d5c:	0dc03734 	jal	6700dcd0 <sys_get_main_disk>
67001d60:	00000000 	nop
67001d64:	24080002 	li	t0,2
67001d68:	10480046 	beq	v0,t0,67001e84 <_thread_format_card+0x1bc>
67001d6c:	24040002 	li	a0,2
67001d70:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
67001d74:	00002021 	move	a0,zero
67001d78:	3c096700 	lui	t1,0x6700
67001d7c:	252530cc 	addiu	a1,t1,12492
67001d80:	24040001 	li	a0,1
67001d84:	0dc0373a 	jal	6700dce8 <set_single_shot_timer>
67001d88:	00003021 	move	a2,zero
67001d8c:	8fbf0038 	lw	ra,56(sp)
67001d90:	8fb30034 	lw	s3,52(sp)
67001d94:	8fb20030 	lw	s2,48(sp)
67001d98:	8fb1002c 	lw	s1,44(sp)
67001d9c:	8fb00028 	lw	s0,40(sp)
67001da0:	00001021 	move	v0,zero
67001da4:	03e00008 	jr	ra
67001da8:	27bd0040 	addiu	sp,sp,64
67001dac:	02602021 	move	a0,s3
67001db0:	0dc047f4 	jal	67011fd0 <sys_umount>
67001db4:	00002821 	move	a1,zero
67001db8:	0443ffd3 	bgezl	v0,67001d08 <_thread_format_card+0x40>
67001dbc:	3c066701 	lui	a2,0x6701
67001dc0:	0dc042c8 	jal	67010b20 <__errno>
67001dc4:	00000000 	nop
67001dc8:	0dc042bf 	jal	67010afc <getpid>
67001dcc:	00408021 	move	s0,v0
67001dd0:	8e050000 	lw	a1,0(s0)
67001dd4:	3c096701 	lui	t1,0x6701
67001dd8:	3c046701 	lui	a0,0x6701
67001ddc:	3c076701 	lui	a3,0x6701
67001de0:	240a06e9 	li	t2,1769
67001de4:	25282208 	addiu	t0,t1,8712
67001de8:	24843048 	addiu	a0,a0,12360
67001dec:	00403021 	move	a2,v0
67001df0:	24e72c9c 	addiu	a3,a3,11420
67001df4:	afaa0010 	sw	t2,16(sp)
67001df8:	afa80014 	sw	t0,20(sp)
67001dfc:	0dc047e8 	jal	67011fa0 <printf>
67001e00:	afb30018 	sw	s3,24(sp)
67001e04:	1000ffc0 	b	67001d08 <_thread_format_card+0x40>
67001e08:	3c066701 	lui	a2,0x6701
67001e0c:	2565309c 	addiu	a1,t3,12444
67001e10:	0dc04122 	jal	67010488 <format>
67001e14:	02202021 	move	a0,s1
67001e18:	5040ffc3 	beqzl	v0,67001d28 <_thread_format_card+0x60>
67001e1c:	3c186701 	lui	t8,0x6701
67001e20:	0dc042c8 	jal	67010b20 <__errno>
67001e24:	3c126701 	lui	s2,0x6701
67001e28:	0dc042bf 	jal	67010afc <getpid>
67001e2c:	00408021 	move	s0,v0
67001e30:	8e050000 	lw	a1,0(s0)
67001e34:	3c0f6701 	lui	t7,0x6701
67001e38:	3c0d6701 	lui	t5,0x6701
67001e3c:	240e06f2 	li	t6,1778
67001e40:	25ac2208 	addiu	t4,t5,8712
67001e44:	26442fc0 	addiu	a0,s2,12224
67001e48:	00403021 	move	a2,v0
67001e4c:	25e72c9c 	addiu	a3,t7,11420
67001e50:	afae0010 	sw	t6,16(sp)
67001e54:	afac0014 	sw	t4,20(sp)
67001e58:	0dc047e8 	jal	67011fa0 <printf>
67001e5c:	afb10018 	sw	s1,24(sp)
67001e60:	1000ffb1 	b	67001d28 <_thread_format_card+0x60>
67001e64:	3c186701 	lui	t8,0x6701
67001e68:	0dc03737 	jal	6700dcdc <sys_set_main_disk>
67001e6c:	24040002 	li	a0,2
67001e70:	0dc03734 	jal	6700dcd0 <sys_get_main_disk>
67001e74:	00000000 	nop
67001e78:	24080002 	li	t0,2
67001e7c:	1448ffbc 	bne	v0,t0,67001d70 <_thread_format_card+0xa8>
67001e80:	24040002 	li	a0,2
67001e84:	0dc03740 	jal	6700dd00 <sys_get_media_dir>
67001e88:	24050013 	li	a1,19
67001e8c:	00402021 	move	a0,v0
67001e90:	0dc03707 	jal	6700dc1c <sys_check_media_dir>
67001e94:	02602821 	move	a1,s3
67001e98:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
67001e9c:	00002021 	move	a0,zero
67001ea0:	3c096700 	lui	t1,0x6700
67001ea4:	252530cc 	addiu	a1,t1,12492
67001ea8:	24040001 	li	a0,1
67001eac:	0dc0373a 	jal	6700dce8 <set_single_shot_timer>
67001eb0:	00003021 	move	a2,zero
67001eb4:	8fbf0038 	lw	ra,56(sp)
67001eb8:	8fb30034 	lw	s3,52(sp)
67001ebc:	8fb20030 	lw	s2,48(sp)
67001ec0:	8fb1002c 	lw	s1,44(sp)
67001ec4:	8fb00028 	lw	s0,40(sp)
67001ec8:	00001021 	move	v0,zero
67001ecc:	03e00008 	jr	ra
67001ed0:	27bd0040 	addiu	sp,sp,64
67001ed4:	0dc042c8 	jal	67010b20 <__errno>
67001ed8:	00000000 	nop
67001edc:	0dc042bf 	jal	67010afc <getpid>
67001ee0:	00408021 	move	s0,v0
67001ee4:	00403021 	move	a2,v0
67001ee8:	8e050000 	lw	a1,0(s0)
67001eec:	3c036701 	lui	v1,0x6701
67001ef0:	3c196701 	lui	t9,0x6701
67001ef4:	3c026701 	lui	v0,0x6701
67001ef8:	241f06f8 	li	ra,1784
67001efc:	27332208 	addiu	s3,t9,8712
67001f00:	24642ff8 	addiu	a0,v1,12280
67001f04:	24472c9c 	addiu	a3,v0,11420
67001f08:	afbf0010 	sw	ra,16(sp)
67001f0c:	afb10018 	sw	s1,24(sp)
67001f10:	afb30014 	sw	s3,20(sp)
67001f14:	afb2001c 	sw	s2,28(sp)
67001f18:	0dc047e8 	jal	67011fa0 <printf>
67001f1c:	24110002 	li	s1,2
67001f20:	0dc03734 	jal	6700dcd0 <sys_get_main_disk>
67001f24:	00000000 	nop
67001f28:	1451ff91 	bne	v0,s1,67001d70 <_thread_format_card+0xa8>
67001f2c:	00000000 	nop
67001f30:	0dc03737 	jal	6700dcdc <sys_set_main_disk>
67001f34:	00002021 	move	a0,zero
67001f38:	1000ff8d 	b	67001d70 <_thread_format_card+0xa8>
67001f3c:	00000000 	nop

67001f40 <_thread_format_external>:
67001f40:	27bdffc0 	addiu	sp,sp,-64
67001f44:	24040001 	li	a0,1
67001f48:	afbf0038 	sw	ra,56(sp)
67001f4c:	afb30034 	sw	s3,52(sp)
67001f50:	afb20030 	sw	s2,48(sp)
67001f54:	afb1002c 	sw	s1,44(sp)
67001f58:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
67001f5c:	afb00028 	sw	s0,40(sp)
67001f60:	24040003 	li	a0,3
67001f64:	0dc037be 	jal	6700def8 <sys_get_hotplugin_dev_info>
67001f68:	27a50020 	addiu	a1,sp,32
67001f6c:	8fa20024 	lw	v0,36(sp)
67001f70:	3c036701 	lui	v1,0x6701
67001f74:	1040002a 	beqz	v0,67002020 <_thread_format_external+0xe0>
67001f78:	247330a4 	addiu	s3,v1,12452
67001f7c:	3c066701 	lui	a2,0x6701
67001f80:	24d130b4 	addiu	s1,a2,12468
67001f84:	3c056701 	lui	a1,0x6701
67001f88:	24a52fb4 	addiu	a1,a1,12212
67001f8c:	0dc04122 	jal	67010488 <format>
67001f90:	02202021 	move	a0,s1
67001f94:	1440003a 	bnez	v0,67002080 <_thread_format_external+0x140>
67001f98:	3c186701 	lui	t8,0x6701
67001f9c:	27062fbc 	addiu	a2,t8,12220
67001fa0:	02202021 	move	a0,s1
67001fa4:	02602821 	move	a1,s3
67001fa8:	00003821 	move	a3,zero
67001fac:	02609021 	move	s2,s3
67001fb0:	0dc047f1 	jal	67011fc4 <sys_mount>
67001fb4:	afa00010 	sw	zero,16(sp)
67001fb8:	0440004c 	bltz	v0,670020ec <_thread_format_external+0x1ac>
67001fbc:	00000000 	nop
67001fc0:	0dc03734 	jal	6700dcd0 <sys_get_main_disk>
67001fc4:	00000000 	nop
67001fc8:	10400063 	beqz	v0,67002158 <_thread_format_external+0x218>
67001fcc:	00000000 	nop
67001fd0:	0dc03734 	jal	6700dcd0 <sys_get_main_disk>
67001fd4:	00000000 	nop
67001fd8:	24080003 	li	t0,3
67001fdc:	10480065 	beq	v0,t0,67002174 <_thread_format_external+0x234>
67001fe0:	24040003 	li	a0,3
67001fe4:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
67001fe8:	00002021 	move	a0,zero
67001fec:	3c096700 	lui	t1,0x6700
67001ff0:	252530cc 	addiu	a1,t1,12492
67001ff4:	24040001 	li	a0,1
67001ff8:	0dc0373a 	jal	6700dce8 <set_single_shot_timer>
67001ffc:	00003021 	move	a2,zero
67002000:	8fbf0038 	lw	ra,56(sp)
67002004:	8fb30034 	lw	s3,52(sp)
67002008:	8fb20030 	lw	s2,48(sp)
6700200c:	8fb1002c 	lw	s1,44(sp)
67002010:	8fb00028 	lw	s0,40(sp)
67002014:	00001021 	move	v0,zero
67002018:	03e00008 	jr	ra
6700201c:	27bd0040 	addiu	sp,sp,64
67002020:	02602021 	move	a0,s3
67002024:	0dc047f4 	jal	67011fd0 <sys_umount>
67002028:	00002821 	move	a1,zero
6700202c:	0443ffd4 	bgezl	v0,67001f80 <_thread_format_external+0x40>
67002030:	3c066701 	lui	a2,0x6701
67002034:	0dc042c8 	jal	67010b20 <__errno>
67002038:	00000000 	nop
6700203c:	0dc042bf 	jal	67010afc <getpid>
67002040:	00408021 	move	s0,v0
67002044:	8e050000 	lw	a1,0(s0)
67002048:	3c096701 	lui	t1,0x6701
6700204c:	3c046701 	lui	a0,0x6701
67002050:	3c076701 	lui	a3,0x6701
67002054:	240a0725 	li	t2,1829
67002058:	2528221c 	addiu	t0,t1,8732
6700205c:	24843048 	addiu	a0,a0,12360
67002060:	00403021 	move	a2,v0
67002064:	24e72c9c 	addiu	a3,a3,11420
67002068:	afaa0010 	sw	t2,16(sp)
6700206c:	afa80014 	sw	t0,20(sp)
67002070:	0dc047e8 	jal	67011fa0 <printf>
67002074:	afb30018 	sw	s3,24(sp)
67002078:	1000ffc1 	b	67001f80 <_thread_format_external+0x40>
6700207c:	3c066701 	lui	a2,0x6701
67002080:	0dc042c8 	jal	67010b20 <__errno>
67002084:	00000000 	nop
67002088:	0dc042bf 	jal	67010afc <getpid>
6700208c:	00409021 	move	s2,v0
67002090:	8e450000 	lw	a1,0(s2)
67002094:	3c0f6701 	lui	t7,0x6701
67002098:	3c0e6701 	lui	t6,0x6701
6700209c:	3c0c6701 	lui	t4,0x6701
670020a0:	25e42fc0 	addiu	a0,t7,12224
670020a4:	00403021 	move	a2,v0
670020a8:	25c72c9c 	addiu	a3,t6,11420
670020ac:	240d072b 	li	t5,1835
670020b0:	258b221c 	addiu	t3,t4,8732
670020b4:	afad0010 	sw	t5,16(sp)
670020b8:	afab0014 	sw	t3,20(sp)
670020bc:	0dc047e8 	jal	67011fa0 <printf>
670020c0:	afb10018 	sw	s1,24(sp)
670020c4:	3c186701 	lui	t8,0x6701
670020c8:	27062fbc 	addiu	a2,t8,12220
670020cc:	02202021 	move	a0,s1
670020d0:	02602821 	move	a1,s3
670020d4:	00003821 	move	a3,zero
670020d8:	02609021 	move	s2,s3
670020dc:	0dc047f1 	jal	67011fc4 <sys_mount>
670020e0:	afa00010 	sw	zero,16(sp)
670020e4:	0441ffb6 	bgez	v0,67001fc0 <_thread_format_external+0x80>
670020e8:	00000000 	nop
670020ec:	0dc042c8 	jal	67010b20 <__errno>
670020f0:	00000000 	nop
670020f4:	0dc042bf 	jal	67010afc <getpid>
670020f8:	00408021 	move	s0,v0
670020fc:	00403021 	move	a2,v0
67002100:	8e050000 	lw	a1,0(s0)
67002104:	3c036701 	lui	v1,0x6701
67002108:	3c196701 	lui	t9,0x6701
6700210c:	3c026701 	lui	v0,0x6701
67002110:	241f0730 	li	ra,1840
67002114:	2733221c 	addiu	s3,t9,8732
67002118:	24642ff8 	addiu	a0,v1,12280
6700211c:	24472c9c 	addiu	a3,v0,11420
67002120:	afbf0010 	sw	ra,16(sp)
67002124:	afb10018 	sw	s1,24(sp)
67002128:	afb30014 	sw	s3,20(sp)
6700212c:	afb2001c 	sw	s2,28(sp)
67002130:	0dc047e8 	jal	67011fa0 <printf>
67002134:	24110003 	li	s1,3
67002138:	0dc03734 	jal	6700dcd0 <sys_get_main_disk>
6700213c:	00000000 	nop
67002140:	1451ffa8 	bne	v0,s1,67001fe4 <_thread_format_external+0xa4>
67002144:	00000000 	nop
67002148:	0dc03737 	jal	6700dcdc <sys_set_main_disk>
6700214c:	00002021 	move	a0,zero
67002150:	1000ffa4 	b	67001fe4 <_thread_format_external+0xa4>
67002154:	00000000 	nop
67002158:	0dc03737 	jal	6700dcdc <sys_set_main_disk>
6700215c:	24040003 	li	a0,3
67002160:	0dc03734 	jal	6700dcd0 <sys_get_main_disk>
67002164:	00000000 	nop
67002168:	24080003 	li	t0,3
6700216c:	1448ff9d 	bne	v0,t0,67001fe4 <_thread_format_external+0xa4>
67002170:	24040003 	li	a0,3
67002174:	0dc03740 	jal	6700dd00 <sys_get_media_dir>
67002178:	24050013 	li	a1,19
6700217c:	00402021 	move	a0,v0
67002180:	0dc03707 	jal	6700dc1c <sys_check_media_dir>
67002184:	02602821 	move	a1,s3
67002188:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
6700218c:	00002021 	move	a0,zero
67002190:	3c096700 	lui	t1,0x6700
67002194:	252530cc 	addiu	a1,t1,12492
67002198:	24040001 	li	a0,1
6700219c:	0dc0373a 	jal	6700dce8 <set_single_shot_timer>
670021a0:	00003021 	move	a2,zero
670021a4:	8fbf0038 	lw	ra,56(sp)
670021a8:	8fb30034 	lw	s3,52(sp)
670021ac:	8fb20030 	lw	s2,48(sp)
670021b0:	8fb1002c 	lw	s1,44(sp)
670021b4:	8fb00028 	lw	s0,40(sp)
670021b8:	00001021 	move	v0,zero
670021bc:	03e00008 	jr	ra
670021c0:	27bd0040 	addiu	sp,sp,64

670021c4 <_create_thread>:
670021c4:	27bdffa0 	addiu	sp,sp,-96
670021c8:	afb10054 	sw	s1,84(sp)
670021cc:	00808821 	move	s1,a0
670021d0:	27a40040 	addiu	a0,sp,64
670021d4:	afbf0058 	sw	ra,88(sp)
670021d8:	afb00050 	sw	s0,80(sp)
670021dc:	0dc042da 	jal	67010b68 <pthread_self>
670021e0:	00a08021 	move	s0,a1
670021e4:	8fa40040 	lw	a0,64(sp)
670021e8:	27a60048 	addiu	a2,sp,72
670021ec:	0dc042d4 	jal	67010b50 <pthread_getschedparam>
670021f0:	27a50044 	addiu	a1,sp,68
670021f4:	8fa30048 	lw	v1,72(sp)
670021f8:	27a40018 	addiu	a0,sp,24
670021fc:	2462fffe 	addiu	v0,v1,-2
67002200:	0dc042e0 	jal	67010b80 <pthread_attr_init>
67002204:	afa20048 	sw	v0,72(sp)
67002208:	27a40018 	addiu	a0,sp,24
6700220c:	0dc042e6 	jal	67010b98 <pthread_attr_setinheritsched>
67002210:	24050002 	li	a1,2
67002214:	27a40018 	addiu	a0,sp,24
67002218:	0dc042e9 	jal	67010ba4 <pthread_attr_setdetachstate>
6700221c:	00002821 	move	a1,zero
67002220:	27a40018 	addiu	a0,sp,24
67002224:	0dc042ec 	jal	67010bb0 <pthread_attr_setscope>
67002228:	24050001 	li	a1,1
6700222c:	27a40018 	addiu	a0,sp,24
67002230:	0dc042ef 	jal	67010bbc <pthread_attr_setschedparam>
67002234:	27a50048 	addiu	a1,sp,72
67002238:	27a4004c 	addiu	a0,sp,76
6700223c:	02203021 	move	a2,s1
67002240:	02003821 	move	a3,s0
67002244:	0dc042d7 	jal	67010b5c <pthread_create>
67002248:	27a50018 	addiu	a1,sp,24
6700224c:	10400019 	beqz	v0,670022b4 <_create_thread+0xf0>
67002250:	27a40018 	addiu	a0,sp,24
67002254:	0dc042c8 	jal	67010b20 <__errno>
67002258:	00000000 	nop
6700225c:	0dc042bf 	jal	67010afc <getpid>
67002260:	00408021 	move	s0,v0
67002264:	8e050000 	lw	a1,0(s0)
67002268:	3c096701 	lui	t1,0x6701
6700226c:	3c046701 	lui	a0,0x6701
67002270:	3c076701 	lui	a3,0x6701
67002274:	240a0795 	li	t2,1941
67002278:	25282234 	addiu	t0,t1,8756
6700227c:	248430c0 	addiu	a0,a0,12480
67002280:	00403021 	move	a2,v0
67002284:	24e72c9c 	addiu	a3,a3,11420
67002288:	afaa0010 	sw	t2,16(sp)
6700228c:	0dc047e8 	jal	67011fa0 <printf>
67002290:	afa80014 	sw	t0,20(sp)
67002294:	0dc042e3 	jal	67010b8c <pthread_attr_destroy>
67002298:	27a40018 	addiu	a0,sp,24
6700229c:	8fbf0058 	lw	ra,88(sp)
670022a0:	8fb10054 	lw	s1,84(sp)
670022a4:	8fb00050 	lw	s0,80(sp)
670022a8:	00001021 	move	v0,zero
670022ac:	03e00008 	jr	ra
670022b0:	27bd0060 	addiu	sp,sp,96
670022b4:	0dc042e3 	jal	67010b8c <pthread_attr_destroy>
670022b8:	00000000 	nop
670022bc:	8fbf0058 	lw	ra,88(sp)
670022c0:	8fb10054 	lw	s1,84(sp)
670022c4:	8fb00050 	lw	s0,80(sp)
670022c8:	24020001 	li	v0,1
670022cc:	03e00008 	jr	ra
670022d0:	27bd0060 	addiu	sp,sp,96

670022d4 <_check_system_cb>:
670022d4:	27bdf798 	addiu	sp,sp,-2152
670022d8:	3c076701 	lui	a3,0x6701
670022dc:	afb00850 	sw	s0,2128(sp)
670022e0:	afbf0860 	sw	ra,2144(sp)
670022e4:	afb3085c 	sw	s3,2140(sp)
670022e8:	afb20858 	sw	s2,2136(sp)
670022ec:	afb10854 	sw	s1,2132(sp)
670022f0:	24f065f8 	addiu	s0,a3,26104
670022f4:	96030034 	lhu	v1,52(s0)
670022f8:	24060001 	li	a2,1
670022fc:	24020002 	li	v0,2
67002300:	afa0001c 	sw	zero,28(sp)
67002304:	afa60020 	sw	a2,32(sp)
67002308:	a7a3001c 	sh	v1,28(sp)
6700230c:	10a2000b 	beq	a1,v0,6700233c <_check_system_cb+0x68>
67002310:	afa00018 	sw	zero,24(sp)
67002314:	24080003 	li	t0,3
67002318:	10a8004e 	beq	a1,t0,67002454 <_check_system_cb+0x180>
6700231c:	00000000 	nop
67002320:	8fbf0860 	lw	ra,2144(sp)
67002324:	8fb3085c 	lw	s3,2140(sp)
67002328:	8fb20858 	lw	s2,2136(sp)
6700232c:	8fb10854 	lw	s1,2132(sp)
67002330:	8fb00850 	lw	s0,2128(sp)
67002334:	03e00008 	jr	ra
67002338:	27bd0868 	addiu	sp,sp,2152
6700233c:	0dc03631 	jal	6700d8c4 <dialog_modal>
67002340:	27a40018 	addiu	a0,sp,24
67002344:	27b10028 	addiu	s1,sp,40
67002348:	27b20430 	addiu	s2,sp,1072
6700234c:	3c136702 	lui	s3,0x6702
67002350:	02202021 	move	a0,s1
67002354:	00002821 	move	a1,zero
67002358:	1440fff1 	bnez	v0,67002320 <_check_system_cb+0x4c>
6700235c:	24060408 	li	a2,1032
67002360:	0dc04748 	jal	67011d20 <memset>
67002364:	00000000 	nop
67002368:	02402021 	move	a0,s2
6700236c:	00002821 	move	a1,zero
67002370:	0dc04748 	jal	67011d20 <memset>
67002374:	24060404 	li	a2,1028
67002378:	3c0e6701 	lui	t6,0x6701
6700237c:	25c42e0c 	addiu	a0,t6,11788
67002380:	240d07d9 	li	t5,2009
67002384:	02403021 	move	a2,s2
67002388:	00003821 	move	a3,zero
6700238c:	02202821 	move	a1,s1
67002390:	0dc03767 	jal	6700dd9c <send_sync_msg>
67002394:	afad0028 	sw	t5,40(sp)
67002398:	0dc047b1 	jal	67011ec4 <gui_screen_update>
6700239c:	00000000 	nop
670023a0:	27a50848 	addiu	a1,sp,2120
670023a4:	00002021 	move	a0,zero
670023a8:	afa00838 	sw	zero,2104(sp)
670023ac:	afa0083c 	sw	zero,2108(sp)
670023b0:	afa00840 	sw	zero,2112(sp)
670023b4:	0dc047df 	jal	67011f7c <system_codecheck>
670023b8:	afa00844 	sw	zero,2116(sp)
670023bc:	960a0044 	lhu	t2,68(s0)
670023c0:	960b003c 	lhu	t3,60(s0)
670023c4:	3c0c6700 	lui	t4,0x6700
670023c8:	8fa90848 	lw	t1,2120(sp)
670023cc:	25851028 	addiu	a1,t4,4136
670023d0:	27a40838 	addiu	a0,sp,2104
670023d4:	8e709b10 	lw	s0,-25840(s3)
670023d8:	afab0838 	sw	t3,2104(sp)
670023dc:	afaa083c 	sw	t2,2108(sp)
670023e0:	afa90840 	sw	t1,2112(sp)
670023e4:	0dc036e7 	jal	6700db9c <progress_box_create>
670023e8:	afa00844 	sw	zero,2116(sp)
670023ec:	8e649b10 	lw	a0,-25840(s3)
670023f0:	ae02002c 	sw	v0,44(s0)
670023f4:	8c85002c 	lw	a1,44(a0)
670023f8:	14a0001f 	bnez	a1,67002478 <_check_system_cb+0x1a4>
670023fc:	00a02021 	move	a0,a1
67002400:	0dc042c8 	jal	67010b20 <__errno>
67002404:	3c136701 	lui	s3,0x6701
67002408:	0dc042bf 	jal	67010afc <getpid>
6700240c:	00408021 	move	s0,v0
67002410:	3c116701 	lui	s1,0x6701
67002414:	8e050000 	lw	a1,0(s0)
67002418:	3c186701 	lui	t8,0x6701
6700241c:	270430fc 	addiu	a0,t8,12540
67002420:	262f2244 	addiu	t7,s1,8772
67002424:	00403021 	move	a2,v0
67002428:	26672c9c 	addiu	a3,s3,11420
6700242c:	24120609 	li	s2,1545
67002430:	afb20010 	sw	s2,16(sp)
67002434:	0dc047e8 	jal	67011fa0 <printf>
67002438:	afaf0014 	sw	t7,20(sp)
6700243c:	3c026700 	lui	v0,0x6700
67002440:	00002821 	move	a1,zero
67002444:	0dc00871 	jal	670021c4 <_create_thread>
67002448:	244419b0 	addiu	a0,v0,6576
6700244c:	1000ffb5 	b	67002324 <_check_system_cb+0x50>
67002450:	8fbf0860 	lw	ra,2144(sp)
67002454:	0dc00470 	jal	670011c0 <_menu_return>
67002458:	00000000 	nop
6700245c:	8fbf0860 	lw	ra,2144(sp)
67002460:	8fb3085c 	lw	s3,2140(sp)
67002464:	8fb20858 	lw	s2,2136(sp)
67002468:	8fb10854 	lw	s1,2132(sp)
6700246c:	8fb00850 	lw	s0,2128(sp)
67002470:	03e00008 	jr	ra
67002474:	27bd0868 	addiu	sp,sp,2152
67002478:	0dc036ed 	jal	6700dbb4 <progress_box_paint>
6700247c:	00000000 	nop
67002480:	3c1f6700 	lui	ra,0x6700
67002484:	27e517f4 	addiu	a1,ra,6132
67002488:	00003021 	move	a2,zero
6700248c:	0dc0372b 	jal	6700dcac <set_timer>
67002490:	240400c8 	li	a0,200
67002494:	3c196701 	lui	t9,0x6701
67002498:	af226834 	sw	v0,26676(t9)
6700249c:	3c026700 	lui	v0,0x6700
670024a0:	00002821 	move	a1,zero
670024a4:	0dc00871 	jal	670021c4 <_create_thread>
670024a8:	244419b0 	addiu	a0,v0,6576
670024ac:	1000ff9d 	b	67002324 <_check_system_cb+0x50>
670024b0:	8fbf0860 	lw	ra,2144(sp)

670024b4 <_format_internal_cb>:
670024b4:	27bdf7b8 	addiu	sp,sp,-2120
670024b8:	afb3083c 	sw	s3,2108(sp)
670024bc:	27b30020 	addiu	s3,sp,32
670024c0:	afb20838 	sw	s2,2104(sp)
670024c4:	afb10834 	sw	s1,2100(sp)
670024c8:	afb00830 	sw	s0,2096(sp)
670024cc:	24060408 	li	a2,1032
670024d0:	00808821 	move	s1,a0
670024d4:	00a08021 	move	s0,a1
670024d8:	02602021 	move	a0,s3
670024dc:	00002821 	move	a1,zero
670024e0:	27b20428 	addiu	s2,sp,1064
670024e4:	afbf0840 	sw	ra,2112(sp)
670024e8:	afa00010 	sw	zero,16(sp)
670024ec:	afa00014 	sw	zero,20(sp)
670024f0:	0dc04748 	jal	67011d20 <memset>
670024f4:	afa00018 	sw	zero,24(sp)
670024f8:	00002821 	move	a1,zero
670024fc:	02402021 	move	a0,s2
67002500:	0dc04748 	jal	67011d20 <memset>
67002504:	24060404 	li	a2,1028
67002508:	3c046701 	lui	a0,0x6701
6700250c:	948565fc 	lhu	a1,26108(a0)
67002510:	24030001 	li	v1,1
67002514:	24020002 	li	v0,2
67002518:	27a40010 	addiu	a0,sp,16
6700251c:	a7a50014 	sh	a1,20(sp)
67002520:	afa30018 	sw	v1,24(sp)
67002524:	1202000b 	beq	s0,v0,67002554 <_format_internal_cb+0xa0>
67002528:	afa00010 	sw	zero,16(sp)
6700252c:	24060003 	li	a2,3
67002530:	1206001c 	beq	s0,a2,670025a4 <_format_internal_cb+0xf0>
67002534:	02202021 	move	a0,s1
67002538:	8fbf0840 	lw	ra,2112(sp)
6700253c:	8fb3083c 	lw	s3,2108(sp)
67002540:	8fb20838 	lw	s2,2104(sp)
67002544:	8fb10834 	lw	s1,2100(sp)
67002548:	8fb00830 	lw	s0,2096(sp)
6700254c:	03e00008 	jr	ra
67002550:	27bd0848 	addiu	sp,sp,2120
67002554:	0dc03631 	jal	6700d8c4 <dialog_modal>
67002558:	00000000 	nop
6700255c:	5440fff7 	bnezl	v0,6700253c <_format_internal_cb+0x88>
67002560:	8fbf0840 	lw	ra,2112(sp)
67002564:	0dc00638 	jal	670018e0 <_create_loadingbox_widget>
67002568:	00000000 	nop
6700256c:	3c096701 	lui	t1,0x6701
67002570:	25242e0c 	addiu	a0,t1,11788
67002574:	02602821 	move	a1,s3
67002578:	240807d9 	li	t0,2009
6700257c:	02403021 	move	a2,s2
67002580:	00003821 	move	a3,zero
67002584:	0dc03767 	jal	6700dd9c <send_sync_msg>
67002588:	afa80020 	sw	t0,32(sp)
6700258c:	3c076700 	lui	a3,0x6700
67002590:	24e419e4 	addiu	a0,a3,6628
67002594:	0dc00871 	jal	670021c4 <_create_thread>
67002598:	00002821 	move	a1,zero
6700259c:	1000ffe7 	b	6700253c <_format_internal_cb+0x88>
670025a0:	8fbf0840 	lw	ra,2112(sp)
670025a4:	0dc00470 	jal	670011c0 <_menu_return>
670025a8:	00000000 	nop
670025ac:	8fbf0840 	lw	ra,2112(sp)
670025b0:	8fb3083c 	lw	s3,2108(sp)
670025b4:	8fb20838 	lw	s2,2104(sp)
670025b8:	8fb10834 	lw	s1,2100(sp)
670025bc:	8fb00830 	lw	s0,2096(sp)
670025c0:	03e00008 	jr	ra
670025c4:	27bd0848 	addiu	sp,sp,2120

670025c8 <_popup_info_dialog>:
670025c8:	27bdffc8 	addiu	sp,sp,-56
670025cc:	afb20030 	sw	s2,48(sp)
670025d0:	afb1002c 	sw	s1,44(sp)
670025d4:	afbf0034 	sw	ra,52(sp)
670025d8:	afb00028 	sw	s0,40(sp)
670025dc:	3c116702 	lui	s1,0x6702
670025e0:	00a09021 	move	s2,a1
670025e4:	3c056700 	lui	a1,0x6700
670025e8:	afa0001c 	sw	zero,28(sp)
670025ec:	8e309b10 	lw	s0,-25840(s1)
670025f0:	a7a4001c 	sh	a0,28(sp)
670025f4:	24060003 	li	a2,3
670025f8:	27a40018 	addiu	a0,sp,24
670025fc:	24a50da0 	addiu	a1,a1,3488
67002600:	afa60018 	sw	a2,24(sp)
67002604:	0dc0362b 	jal	6700d8ac <dialog_create>
67002608:	afa00020 	sw	zero,32(sp)
6700260c:	8e239b10 	lw	v1,-25840(s1)
67002610:	ae02001c 	sw	v0,28(s0)
67002614:	8c62001c 	lw	v0,28(v1)
67002618:	14400023 	bnez	v0,670026a8 <_popup_info_dialog+0xe0>
6700261c:	00402021 	move	a0,v0
67002620:	0dc042c8 	jal	67010b20 <__errno>
67002624:	00000000 	nop
67002628:	0dc042bf 	jal	67010afc <getpid>
6700262c:	00408021 	move	s0,v0
67002630:	8e050000 	lw	a1,0(s0)
67002634:	3c096701 	lui	t1,0x6701
67002638:	3c046701 	lui	a0,0x6701
6700263c:	3c076701 	lui	a3,0x6701
67002640:	2484313c 	addiu	a0,a0,12604
67002644:	00403021 	move	a2,v0
67002648:	240a0520 	li	t2,1312
6700264c:	25282260 	addiu	t0,t1,8800
67002650:	24e72c9c 	addiu	a3,a3,11420
67002654:	3c106701 	lui	s0,0x6701
67002658:	afaa0010 	sw	t2,16(sp)
6700265c:	0dc047e8 	jal	67011fa0 <printf>
67002660:	afa80014 	sw	t0,20(sp)
67002664:	8e036830 	lw	v1,26672(s0)
67002668:	240bffff 	li	t3,-1
6700266c:	02402821 	move	a1,s2
67002670:	02402021 	move	a0,s2
67002674:	106b0014 	beq	v1,t3,670026c8 <_popup_info_dialog+0x100>
67002678:	00003021 	move	a2,zero
6700267c:	0dc03743 	jal	6700dd0c <modify_timer>
67002680:	00602021 	move	a0,v1
67002684:	0dc0374f 	jal	6700dd3c <restart_timer>
67002688:	8e046830 	lw	a0,26672(s0)
6700268c:	8fbf0034 	lw	ra,52(sp)
67002690:	8fb20030 	lw	s2,48(sp)
67002694:	8fb1002c 	lw	s1,44(sp)
67002698:	8fb00028 	lw	s0,40(sp)
6700269c:	24020001 	li	v0,1
670026a0:	03e00008 	jr	ra
670026a4:	27bd0038 	addiu	sp,sp,56
670026a8:	0dc03625 	jal	6700d894 <dialog_paint>
670026ac:	3c106701 	lui	s0,0x6701
670026b0:	8e036830 	lw	v1,26672(s0)
670026b4:	240bffff 	li	t3,-1
670026b8:	02402821 	move	a1,s2
670026bc:	02402021 	move	a0,s2
670026c0:	146bffee 	bne	v1,t3,6700267c <_popup_info_dialog+0xb4>
670026c4:	00003021 	move	a2,zero
670026c8:	3c0c6700 	lui	t4,0x6700
670026cc:	0dc0373a 	jal	6700dce8 <set_single_shot_timer>
670026d0:	258533bc 	addiu	a1,t4,13244
670026d4:	8fbf0034 	lw	ra,52(sp)
670026d8:	8fb20030 	lw	s2,48(sp)
670026dc:	8fb1002c 	lw	s1,44(sp)
670026e0:	8fb00028 	lw	s0,40(sp)
670026e4:	24020001 	li	v0,1
670026e8:	03e00008 	jr	ra
670026ec:	27bd0038 	addiu	sp,sp,56

670026f0 <_reset_cb>:
670026f0:	27bdf670 	addiu	sp,sp,-2448
670026f4:	afb40978 	sw	s4,2424(sp)
670026f8:	27b40018 	addiu	s4,sp,24
670026fc:	afb20970 	sw	s2,2416(sp)
67002700:	afb1096c 	sw	s1,2412(sp)
67002704:	afb00968 	sw	s0,2408(sp)
67002708:	24060408 	li	a2,1032
6700270c:	00809021 	move	s2,a0
67002710:	00a08021 	move	s0,a1
67002714:	02802021 	move	a0,s4
67002718:	00002821 	move	a1,zero
6700271c:	27b10420 	addiu	s1,sp,1056
67002720:	afbf098c 	sw	ra,2444(sp)
67002724:	afb5097c 	sw	s5,2428(sp)
67002728:	afb30974 	sw	s3,2420(sp)
6700272c:	afbe0988 	sw	s8,2440(sp)
67002730:	afb70984 	sw	s7,2436(sp)
67002734:	0dc04748 	jal	67011d20 <memset>
67002738:	afb60980 	sw	s6,2432(sp)
6700273c:	02202021 	move	a0,s1
67002740:	00002821 	move	a1,zero
67002744:	0dc04748 	jal	67011d20 <memset>
67002748:	24060404 	li	a2,1028
6700274c:	3c046701 	lui	a0,0x6701
67002750:	249565f8 	addiu	s5,a0,26104
67002754:	96a3004c 	lhu	v1,76(s5)
67002758:	24130001 	li	s3,1
6700275c:	24020002 	li	v0,2
67002760:	afa00854 	sw	zero,2132(sp)
67002764:	afa00848 	sw	zero,2120(sp)
67002768:	a7a30854 	sh	v1,2132(sp)
6700276c:	afa00850 	sw	zero,2128(sp)
67002770:	1202000f 	beq	s0,v0,670027b0 <_reset_cb+0xc0>
67002774:	afb30858 	sw	s3,2136(sp)
67002778:	24050003 	li	a1,3
6700277c:	120500a8 	beq	s0,a1,67002a20 <_reset_cb+0x330>
67002780:	8fbf098c 	lw	ra,2444(sp)
67002784:	8fbe0988 	lw	s8,2440(sp)
67002788:	8fb70984 	lw	s7,2436(sp)
6700278c:	8fb60980 	lw	s6,2432(sp)
67002790:	8fb5097c 	lw	s5,2428(sp)
67002794:	8fb40978 	lw	s4,2424(sp)
67002798:	8fb30974 	lw	s3,2420(sp)
6700279c:	8fb20970 	lw	s2,2416(sp)
670027a0:	8fb1096c 	lw	s1,2412(sp)
670027a4:	8fb00968 	lw	s0,2408(sp)
670027a8:	03e00008 	jr	ra
670027ac:	27bd0990 	addiu	sp,sp,2448
670027b0:	0dc03631 	jal	6700d8c4 <dialog_modal>
670027b4:	27a40850 	addiu	a0,sp,2128
670027b8:	1440fff2 	bnez	v0,67002784 <_reset_cb+0x94>
670027bc:	8fbf098c 	lw	ra,2444(sp)
670027c0:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
670027c4:	24040001 	li	a0,1
670027c8:	0dc047b1 	jal	67011ec4 <gui_screen_update>
670027cc:	3c106702 	lui	s0,0x6702
670027d0:	3c0d6701 	lui	t5,0x6701
670027d4:	25a42e0c 	addiu	a0,t5,11788
670027d8:	00003821 	move	a3,zero
670027dc:	240c07d9 	li	t4,2009
670027e0:	02203021 	move	a2,s1
670027e4:	02802821 	move	a1,s4
670027e8:	0dc03767 	jal	6700dd9c <send_sync_msg>
670027ec:	afac0018 	sw	t4,24(sp)
670027f0:	0dc03734 	jal	6700dcd0 <sys_get_main_disk>
670027f4:	261e9184 	addiu	s8,s0,-28284
670027f8:	3c0b6701 	lui	t3,0x6701
670027fc:	25773184 	addiu	s7,t3,12676
67002800:	02e02021 	move	a0,s7
67002804:	03c02821 	move	a1,s8
67002808:	24060004 	li	a2,4
6700280c:	0dc047d8 	jal	67011f60 <get_config>
67002810:	afa20960 	sw	v0,2400(sp)
67002814:	3c086701 	lui	t0,0x6701
67002818:	8e079184 	lw	a3,-28284(s0)
6700281c:	25063490 	addiu	a2,t0,13456
67002820:	3c0a6702 	lui	t2,0x6702
67002824:	28490000 	slti	t1,v0,0
67002828:	25569188 	addiu	s6,t2,-28280
6700282c:	8cc40000 	lw	a0,0(a2)
67002830:	0009380b 	movn	a3,zero,t1
67002834:	02c02821 	move	a1,s6
67002838:	24060070 	li	a2,112
6700283c:	0dc047d8 	jal	67011f60 <get_config>
67002840:	ae079184 	sw	a3,-28284(s0)
67002844:	04400168 	bltz	v0,67002de8 <_reset_cb+0x6f8>
67002848:	02c02021 	move	a0,s6
6700284c:	0dc047d0 	jal	67011f40 <reset_all_config>
67002850:	00000000 	nop
67002854:	04400153 	bltz	v0,67002da4 <_reset_cb+0x6b4>
67002858:	00000000 	nop
6700285c:	27b00860 	addiu	s0,sp,2144
67002860:	24060080 	li	a2,128
67002864:	02002021 	move	a0,s0
67002868:	0dc04748 	jal	67011d20 <memset>
6700286c:	00002821 	move	a1,zero
67002870:	3c196701 	lui	t9,0x6701
67002874:	27315ec4 	addiu	s1,t9,24260
67002878:	8e250274 	lw	a1,628(s1)
6700287c:	0dc0461f 	jal	6701187c <strcpy>
67002880:	02002021 	move	a0,s0
67002884:	8e250364 	lw	a1,868(s1)
67002888:	0dc0461f 	jal	6701187c <strcpy>
6700288c:	8e240274 	lw	a0,628(s1)
67002890:	3c186701 	lui	t8,0x6701
67002894:	271260f4 	addiu	s2,t8,24820
67002898:	02402021 	move	a0,s2
6700289c:	0dc0011e 	jal	67000478 <setting_cfg_write>
670028a0:	ae33027c 	sw	s3,636(s1)
670028a4:	0dc0374c 	jal	6700dd30 <sys_load_displayer_config>
670028a8:	00002021 	move	a0,zero
670028ac:	8e240274 	lw	a0,628(s1)
670028b0:	0dc0461f 	jal	6701187c <strcpy>
670028b4:	02002821 	move	a1,s0
670028b8:	02402021 	move	a0,s2
670028bc:	0dc0011e 	jal	67000478 <setting_cfg_write>
670028c0:	ae33027c 	sw	s3,636(s1)
670028c4:	02e02021 	move	a0,s7
670028c8:	03c02821 	move	a1,s8
670028cc:	0dc047cc 	jal	67011f30 <set_config>
670028d0:	24060004 	li	a2,4
670028d4:	04400161 	bltz	v0,67002e5c <_reset_cb+0x76c>
670028d8:	00000000 	nop
670028dc:	3c046701 	lui	a0,0x6701
670028e0:	24853490 	addiu	a1,a0,13456
670028e4:	8ca40000 	lw	a0,0(a1)
670028e8:	24060070 	li	a2,112
670028ec:	0dc047cc 	jal	67011f30 <set_config>
670028f0:	02c02821 	move	a1,s6
670028f4:	04400147 	bltz	v0,67002e14 <_reset_cb+0x724>
670028f8:	00000000 	nop
670028fc:	0dc03737 	jal	6700dcdc <sys_set_main_disk>
67002900:	8fa40960 	lw	a0,2400(sp)
67002904:	3c0a6701 	lui	t2,0x6701
67002908:	0dc03758 	jal	6700dd60 <restore_default_bg_pic>
6700290c:	254431ac 	addiu	a0,t2,12716
67002910:	10400088 	beqz	v0,67002b34 <_reset_cb+0x444>
67002914:	00000000 	nop
67002918:	0dc03731 	jal	6700dcc4 <restore_default_all_animation>
6700291c:	00000000 	nop
67002920:	10400073 	beqz	v0,67002af0 <_reset_cb+0x400>
67002924:	00000000 	nop
67002928:	27b208e0 	addiu	s2,sp,2272
6700292c:	02402021 	move	a0,s2
67002930:	00002821 	move	a1,zero
67002934:	2406001e 	li	a2,30
67002938:	0dc04748 	jal	67011d20 <memset>
6700293c:	27b30900 	addiu	s3,sp,2304
67002940:	02602021 	move	a0,s3
67002944:	00002821 	move	a1,zero
67002948:	0dc04748 	jal	67011d20 <memset>
6700294c:	2406001e 	li	a2,30
67002950:	3c1f6701 	lui	ra,0x6701
67002954:	27e432c4 	addiu	a0,ra,12996
67002958:	02402821 	move	a1,s2
6700295c:	2406001e 	li	a2,30
67002960:	0dc047d8 	jal	67011f60 <get_config>
67002964:	27b6083c 	addiu	s6,sp,2108
67002968:	04400124 	bltz	v0,67002dfc <_reset_cb+0x70c>
6700296c:	83a308e0 	lb	v1,2272(sp)
67002970:	2405003a 	li	a1,58
67002974:	1065000c 	beq	v1,a1,670029a8 <_reset_cb+0x2b8>
67002978:	00008021 	move	s0,zero
6700297c:	2405003a 	li	a1,58
67002980:	02801821 	move	v1,s4
67002984:	26100001 	addiu	s0,s0,1
67002988:	2a04001e 	slti	a0,s0,30
6700298c:	10800032 	beqz	a0,67002a58 <_reset_cb+0x368>
67002990:	24630001 	addiu	v1,v1,1
67002994:	806808c8 	lb	t0,2248(v1)
67002998:	5505fffb 	bnel	t0,a1,67002988 <_reset_cb+0x298>
6700299c:	26100001 	addiu	s0,s0,1
670029a0:	1080002e 	beqz	a0,67002a5c <_reset_cb+0x36c>
670029a4:	3c046701 	lui	a0,0x6701
670029a8:	02602021 	move	a0,s3
670029ac:	02402821 	move	a1,s2
670029b0:	0dc046c8 	jal	67011b20 <memcpy>
670029b4:	02003021 	move	a2,s0
670029b8:	02903821 	addu	a3,s4,s0
670029bc:	02602021 	move	a0,s3
670029c0:	0dc00214 	jal	67000850 <myatoi>
670029c4:	a0e008e8 	sb	zero,2280(a3)
670029c8:	2c490018 	sltiu	t1,v0,24
670029cc:	15200002 	bnez	t1,670029d8 <_reset_cb+0x2e8>
670029d0:	aec20000 	sw	v0,0(s6)
670029d4:	aec00000 	sw	zero,0(s6)
670029d8:	26100001 	addiu	s0,s0,1
670029dc:	2a04001e 	slti	a0,s0,30
670029e0:	10800009 	beqz	a0,67002a08 <_reset_cb+0x318>
670029e4:	02008821 	move	s1,s0
670029e8:	02901821 	addu	v1,s4,s0
670029ec:	806608c8 	lb	a2,2248(v1)
670029f0:	10c00062 	beqz	a2,67002b7c <_reset_cb+0x48c>
670029f4:	00000000 	nop
670029f8:	26100001 	addiu	s0,s0,1
670029fc:	2a04001e 	slti	a0,s0,30
67002a00:	1480fffa 	bnez	a0,670029ec <_reset_cb+0x2fc>
67002a04:	24630001 	addiu	v1,v1,1
67002a08:	3c0a6701 	lui	t2,0x6701
67002a0c:	3c116701 	lui	s1,0x6701
67002a10:	254432cc 	addiu	a0,t2,13004
67002a14:	26252c9c 	addiu	a1,s1,11420
67002a18:	10000014 	b	67002a6c <_reset_cb+0x37c>
67002a1c:	2406041f 	li	a2,1055
67002a20:	0dc00470 	jal	670011c0 <_menu_return>
67002a24:	02402021 	move	a0,s2
67002a28:	8fbf098c 	lw	ra,2444(sp)
67002a2c:	8fbe0988 	lw	s8,2440(sp)
67002a30:	8fb70984 	lw	s7,2436(sp)
67002a34:	8fb60980 	lw	s6,2432(sp)
67002a38:	8fb5097c 	lw	s5,2428(sp)
67002a3c:	8fb40978 	lw	s4,2424(sp)
67002a40:	8fb30974 	lw	s3,2420(sp)
67002a44:	8fb20970 	lw	s2,2416(sp)
67002a48:	8fb1096c 	lw	s1,2412(sp)
67002a4c:	8fb00968 	lw	s0,2408(sp)
67002a50:	03e00008 	jr	ra
67002a54:	27bd0990 	addiu	sp,sp,2448
67002a58:	3c046701 	lui	a0,0x6701
67002a5c:	3c166701 	lui	s6,0x6701
67002a60:	248432cc 	addiu	a0,a0,13004
67002a64:	26c52c9c 	addiu	a1,s6,11420
67002a68:	2406040b 	li	a2,1035
67002a6c:	0dc047e8 	jal	67011fa0 <printf>
67002a70:	3c166701 	lui	s6,0x6701
67002a74:	0dc042c8 	jal	67010b20 <__errno>
67002a78:	3c146701 	lui	s4,0x6701
67002a7c:	0dc042bf 	jal	67010afc <getpid>
67002a80:	00408821 	move	s1,v0
67002a84:	8e250000 	lw	a1,0(s1)
67002a88:	3c046701 	lui	a0,0x6701
67002a8c:	24030471 	li	v1,1137
67002a90:	2693227c 	addiu	s3,s4,8828
67002a94:	248432ec 	addiu	a0,a0,13036
67002a98:	00403021 	move	a2,v0
67002a9c:	26c72c9c 	addiu	a3,s6,11420
67002aa0:	afa30010 	sw	v1,16(sp)
67002aa4:	0dc047e8 	jal	67011fa0 <printf>
67002aa8:	afb30014 	sw	s3,20(sp)
67002aac:	27a40018 	addiu	a0,sp,24
67002ab0:	241603fa 	li	s6,1018
67002ab4:	afb60018 	sw	s6,24(sp)
67002ab8:	0dc03770 	jal	6700ddc0 <broadcast_msg>
67002abc:	241e03fb 	li	s8,1019
67002ac0:	27a40018 	addiu	a0,sp,24
67002ac4:	0dc03770 	jal	6700ddc0 <broadcast_msg>
67002ac8:	afbe0018 	sw	s8,24(sp)
67002acc:	96a40054 	lhu	a0,84(s5)
67002ad0:	0dc00972 	jal	670025c8 <_popup_info_dialog>
67002ad4:	24050bb8 	li	a1,3000
67002ad8:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
67002adc:	00002021 	move	a0,zero
67002ae0:	0dc047db 	jal	67011f6c <sync_config>
67002ae4:	00000000 	nop
67002ae8:	1000ff26 	b	67002784 <_reset_cb+0x94>
67002aec:	8fbf098c 	lw	ra,2444(sp)
67002af0:	0dc042c8 	jal	67010b20 <__errno>
67002af4:	3c1e6701 	lui	s8,0x6701
67002af8:	0dc042bf 	jal	67010afc <getpid>
67002afc:	00409821 	move	s3,v0
67002b00:	3c176701 	lui	s7,0x6701
67002b04:	8e650000 	lw	a1,0(s3)
67002b08:	3c186701 	lui	t8,0x6701
67002b0c:	2419046b 	li	t9,1131
67002b10:	2710227c 	addiu	s0,t8,8828
67002b14:	27c43334 	addiu	a0,s8,13108
67002b18:	00403021 	move	a2,v0
67002b1c:	26e72c9c 	addiu	a3,s7,11420
67002b20:	afb90010 	sw	t9,16(sp)
67002b24:	0dc047e8 	jal	67011fa0 <printf>
67002b28:	afb00014 	sw	s0,20(sp)
67002b2c:	1000ff7f 	b	6700292c <_reset_cb+0x23c>
67002b30:	27b208e0 	addiu	s2,sp,2272
67002b34:	0dc042c8 	jal	67010b20 <__errno>
67002b38:	00000000 	nop
67002b3c:	0dc042bf 	jal	67010afc <getpid>
67002b40:	00409021 	move	s2,v0
67002b44:	8e450000 	lw	a1,0(s2)
67002b48:	3c0f6701 	lui	t7,0x6701
67002b4c:	3c0e6701 	lui	t6,0x6701
67002b50:	3c0c6701 	lui	t4,0x6701
67002b54:	240d0466 	li	t5,1126
67002b58:	258b227c 	addiu	t3,t4,8828
67002b5c:	25e43388 	addiu	a0,t7,13192
67002b60:	00403021 	move	a2,v0
67002b64:	25c72c9c 	addiu	a3,t6,11420
67002b68:	afad0010 	sw	t5,16(sp)
67002b6c:	0dc047e8 	jal	67011fa0 <printf>
67002b70:	afab0014 	sw	t3,20(sp)
67002b74:	1000ff68 	b	67002918 <_reset_cb+0x228>
67002b78:	00000000 	nop
67002b7c:	1080ffa3 	beqz	a0,67002a0c <_reset_cb+0x31c>
67002b80:	3c0a6701 	lui	t2,0x6701
67002b84:	0230582a 	slt	t3,s1,s0
67002b88:	116000c5 	beqz	t3,67002ea0 <_reset_cb+0x7b0>
67002b8c:	3c0d6701 	lui	t5,0x6701
67002b90:	02118023 	subu	s0,s0,s1
67002b94:	02512821 	addu	a1,s2,s1
67002b98:	02602021 	move	a0,s3
67002b9c:	0dc046c8 	jal	67011b20 <memcpy>
67002ba0:	02003021 	move	a2,s0
67002ba4:	02907821 	addu	t7,s4,s0
67002ba8:	02602021 	move	a0,s3
67002bac:	0dc00214 	jal	67000850 <myatoi>
67002bb0:	a1e008e8 	sb	zero,2280(t7)
67002bb4:	2c4e003c 	sltiu	t6,v0,60
67002bb8:	15c00002 	bnez	t6,67002bc4 <_reset_cb+0x4d4>
67002bbc:	aec20004 	sw	v0,4(s6)
67002bc0:	aec00004 	sw	zero,4(s6)
67002bc4:	27b70920 	addiu	s7,sp,2336
67002bc8:	02e02021 	move	a0,s7
67002bcc:	00002821 	move	a1,zero
67002bd0:	2406001e 	li	a2,30
67002bd4:	27b30940 	addiu	s3,sp,2368
67002bd8:	0dc04748 	jal	67011d20 <memset>
67002bdc:	aec00008 	sw	zero,8(s6)
67002be0:	3c126701 	lui	s2,0x6701
67002be4:	02602021 	move	a0,s3
67002be8:	00002821 	move	a1,zero
67002bec:	0dc04748 	jal	67011d20 <memset>
67002bf0:	2406001e 	li	a2,30
67002bf4:	264433f4 	addiu	a0,s2,13300
67002bf8:	02e02821 	move	a1,s7
67002bfc:	2406001e 	li	a2,30
67002c00:	0dc047d8 	jal	67011f60 <get_config>
67002c04:	27be0828 	addiu	s8,sp,2088
67002c08:	044000ac 	bltz	v0,67002ebc <_reset_cb+0x7cc>
67002c0c:	83a20920 	lb	v0,2336(sp)
67002c10:	241f002d 	li	ra,45
67002c14:	105f000c 	beq	v0,ra,67002c48 <_reset_cb+0x558>
67002c18:	00008021 	move	s0,zero
67002c1c:	2405002d 	li	a1,45
67002c20:	02801821 	move	v1,s4
67002c24:	26100001 	addiu	s0,s0,1
67002c28:	2a04001e 	slti	a0,s0,30
67002c2c:	10800051 	beqz	a0,67002d74 <_reset_cb+0x684>
67002c30:	24630001 	addiu	v1,v1,1
67002c34:	80680908 	lb	t0,2312(v1)
67002c38:	5505fffb 	bnel	t0,a1,67002c28 <_reset_cb+0x538>
67002c3c:	26100001 	addiu	s0,s0,1
67002c40:	5080004d 	beqzl	a0,67002d78 <_reset_cb+0x688>
67002c44:	3c1e6701 	lui	s8,0x6701
67002c48:	02e02821 	move	a1,s7
67002c4c:	02602021 	move	a0,s3
67002c50:	0dc046c8 	jal	67011b20 <memcpy>
67002c54:	02003021 	move	a2,s0
67002c58:	02904821 	addu	t1,s4,s0
67002c5c:	02602021 	move	a0,s3
67002c60:	0dc00214 	jal	67000850 <myatoi>
67002c64:	a1200928 	sb	zero,2344(t1)
67002c68:	284507d0 	slti	a1,v0,2000
67002c6c:	10a00003 	beqz	a1,67002c7c <_reset_cb+0x58c>
67002c70:	afc20000 	sw	v0,0(s8)
67002c74:	240707d0 	li	a3,2000
67002c78:	afc70000 	sw	a3,0(s8)
67002c7c:	26110001 	addiu	s1,s0,1
67002c80:	2a24001e 	slti	a0,s1,30
67002c84:	10800041 	beqz	a0,67002d8c <_reset_cb+0x69c>
67002c88:	02209021 	move	s2,s1
67002c8c:	02912821 	addu	a1,s4,s1
67002c90:	80aa0908 	lb	t2,2312(a1)
67002c94:	2406002d 	li	a2,45
67002c98:	1146000a 	beq	t2,a2,67002cc4 <_reset_cb+0x5d4>
67002c9c:	00000000 	nop
67002ca0:	00a01821 	move	v1,a1
67002ca4:	2405002d 	li	a1,45
67002ca8:	26310001 	addiu	s1,s1,1
67002cac:	2a24001e 	slti	a0,s1,30
67002cb0:	10800036 	beqz	a0,67002d8c <_reset_cb+0x69c>
67002cb4:	24630001 	addiu	v1,v1,1
67002cb8:	806b0908 	lb	t3,2312(v1)
67002cbc:	5565fffb 	bnel	t3,a1,67002cac <_reset_cb+0x5bc>
67002cc0:	26310001 	addiu	s1,s1,1
67002cc4:	10800032 	beqz	a0,67002d90 <_reset_cb+0x6a0>
67002cc8:	3c0d6701 	lui	t5,0x6701
67002ccc:	0251702a 	slt	t6,s2,s1
67002cd0:	15c00008 	bnez	t6,67002cf4 <_reset_cb+0x604>
67002cd4:	02328023 	subu	s0,s1,s2
67002cd8:	3c106701 	lui	s0,0x6701
67002cdc:	3c0f6701 	lui	t7,0x6701
67002ce0:	260433cc 	addiu	a0,s0,13260
67002ce4:	25e52c9c 	addiu	a1,t7,11420
67002ce8:	0dc047e8 	jal	67011fa0 <printf>
67002cec:	240603d2 	li	a2,978
67002cf0:	02328023 	subu	s0,s1,s2
67002cf4:	02f22821 	addu	a1,s7,s2
67002cf8:	02602021 	move	a0,s3
67002cfc:	0dc046c8 	jal	67011b20 <memcpy>
67002d00:	02003021 	move	a2,s0
67002d04:	0290c821 	addu	t9,s4,s0
67002d08:	02602021 	move	a0,s3
67002d0c:	0dc00214 	jal	67000850 <myatoi>
67002d10:	a3200928 	sb	zero,2344(t9)
67002d14:	2458ffff 	addiu	t8,v0,-1
67002d18:	2f12000c 	sltiu	s2,t8,12
67002d1c:	16400003 	bnez	s2,67002d2c <_reset_cb+0x63c>
67002d20:	afc20004 	sw	v0,4(s8)
67002d24:	241f0001 	li	ra,1
67002d28:	afdf0004 	sw	ra,4(s8)
67002d2c:	26300001 	addiu	s0,s1,1
67002d30:	2a04001e 	slti	a0,s0,30
67002d34:	10800009 	beqz	a0,67002d5c <_reset_cb+0x66c>
67002d38:	02008821 	move	s1,s0
67002d3c:	02901821 	addu	v1,s4,s0
67002d40:	80620908 	lb	v0,2312(v1)
67002d44:	10400063 	beqz	v0,67002ed4 <_reset_cb+0x7e4>
67002d48:	00000000 	nop
67002d4c:	26100001 	addiu	s0,s0,1
67002d50:	2a04001e 	slti	a0,s0,30
67002d54:	1480fffa 	bnez	a0,67002d40 <_reset_cb+0x650>
67002d58:	24630001 	addiu	v1,v1,1
67002d5c:	3c176701 	lui	s7,0x6701
67002d60:	3c086701 	lui	t0,0x6701
67002d64:	26e432cc 	addiu	a0,s7,13004
67002d68:	25052c9c 	addiu	a1,t0,11420
67002d6c:	1000ff3f 	b	67002a6c <_reset_cb+0x37c>
67002d70:	240603e4 	li	a2,996
67002d74:	3c1e6701 	lui	s8,0x6701
67002d78:	3c176701 	lui	s7,0x6701
67002d7c:	27c432cc 	addiu	a0,s8,13004
67002d80:	26e52c9c 	addiu	a1,s7,11420
67002d84:	1000ff39 	b	67002a6c <_reset_cb+0x37c>
67002d88:	240603bb 	li	a2,955
67002d8c:	3c0d6701 	lui	t5,0x6701
67002d90:	3c0c6701 	lui	t4,0x6701
67002d94:	25a432cc 	addiu	a0,t5,13004
67002d98:	25852c9c 	addiu	a1,t4,11420
67002d9c:	1000ff33 	b	67002a6c <_reset_cb+0x37c>
67002da0:	240603cf 	li	a2,975
67002da4:	0dc042c8 	jal	67010b20 <__errno>
67002da8:	3c136701 	lui	s3,0x6701
67002dac:	0dc042bf 	jal	67010afc <getpid>
67002db0:	00408021 	move	s0,v0
67002db4:	3c126701 	lui	s2,0x6701
67002db8:	8e050000 	lw	a1,0(s0)
67002dbc:	3c0f6701 	lui	t7,0x6701
67002dc0:	24110458 	li	s1,1112
67002dc4:	25ee227c 	addiu	t6,t7,8828
67002dc8:	266433fc 	addiu	a0,s3,13308
67002dcc:	00403021 	move	a2,v0
67002dd0:	26472c9c 	addiu	a3,s2,11420
67002dd4:	afb10010 	sw	s1,16(sp)
67002dd8:	0dc047e8 	jal	67011fa0 <printf>
67002ddc:	afae0014 	sw	t6,20(sp)
67002de0:	1000feb9 	b	670028c8 <_reset_cb+0x1d8>
67002de4:	02e02021 	move	a0,s7
67002de8:	00002821 	move	a1,zero
67002dec:	0dc04748 	jal	67011d20 <memset>
67002df0:	24060070 	li	a2,112
67002df4:	1000fe95 	b	6700284c <_reset_cb+0x15c>
67002df8:	00000000 	nop
67002dfc:	3c026701 	lui	v0,0x6701
67002e00:	3c146701 	lui	s4,0x6701
67002e04:	2444343c 	addiu	a0,v0,13372
67002e08:	26852c9c 	addiu	a1,s4,11420
67002e0c:	1000ff17 	b	67002a6c <_reset_cb+0x37c>
67002e10:	240603fe 	li	a2,1022
67002e14:	0dc042c8 	jal	67010b20 <__errno>
67002e18:	00000000 	nop
67002e1c:	0dc042bf 	jal	67010afc <getpid>
67002e20:	00408821 	move	s1,v0
67002e24:	8e250000 	lw	a1,0(s1)
67002e28:	3c066701 	lui	a2,0x6701
67002e2c:	3c086701 	lui	t0,0x6701
67002e30:	3c076701 	lui	a3,0x6701
67002e34:	24c4345c 	addiu	a0,a2,13404
67002e38:	240904af 	li	t1,1199
67002e3c:	25162288 	addiu	s6,t0,8840
67002e40:	00403021 	move	a2,v0
67002e44:	24e72c9c 	addiu	a3,a3,11420
67002e48:	afa90010 	sw	t1,16(sp)
67002e4c:	0dc047e8 	jal	67011fa0 <printf>
67002e50:	afb60014 	sw	s6,20(sp)
67002e54:	1000fea9 	b	670028fc <_reset_cb+0x20c>
67002e58:	00000000 	nop
67002e5c:	0dc042c8 	jal	67010b20 <__errno>
67002e60:	3c1e6701 	lui	s8,0x6701
67002e64:	0dc042bf 	jal	67010afc <getpid>
67002e68:	00409821 	move	s3,v0
67002e6c:	00403021 	move	a2,v0
67002e70:	8e650000 	lw	a1,0(s3)
67002e74:	3c036701 	lui	v1,0x6701
67002e78:	3c026701 	lui	v0,0x6701
67002e7c:	241f04aa 	li	ra,1194
67002e80:	27d72288 	addiu	s7,s8,8840
67002e84:	2464345c 	addiu	a0,v1,13404
67002e88:	24472c9c 	addiu	a3,v0,11420
67002e8c:	afbf0010 	sw	ra,16(sp)
67002e90:	0dc047e8 	jal	67011fa0 <printf>
67002e94:	afb70014 	sw	s7,20(sp)
67002e98:	1000fe91 	b	670028e0 <_reset_cb+0x1f0>
67002e9c:	3c046701 	lui	a0,0x6701
67002ea0:	3c0c6701 	lui	t4,0x6701
67002ea4:	25a433cc 	addiu	a0,t5,13260
67002ea8:	25852c9c 	addiu	a1,t4,11420
67002eac:	0dc047e8 	jal	67011fa0 <printf>
67002eb0:	24060422 	li	a2,1058
67002eb4:	1000ff37 	b	67002b94 <_reset_cb+0x4a4>
67002eb8:	02118023 	subu	s0,s0,s1
67002ebc:	3c196701 	lui	t9,0x6701
67002ec0:	3c186701 	lui	t8,0x6701
67002ec4:	2724343c 	addiu	a0,t9,13372
67002ec8:	27052c9c 	addiu	a1,t8,11420
67002ecc:	1000fee7 	b	67002a6c <_reset_cb+0x37c>
67002ed0:	240603ae 	li	a2,942
67002ed4:	5080ffa2 	beqzl	a0,67002d60 <_reset_cb+0x670>
67002ed8:	3c176701 	lui	s7,0x6701
67002edc:	0230182a 	slt	v1,s1,s0
67002ee0:	14600008 	bnez	v1,67002f04 <_reset_cb+0x814>
67002ee4:	02119023 	subu	s2,s0,s1
67002ee8:	3c046701 	lui	a0,0x6701
67002eec:	3c056701 	lui	a1,0x6701
67002ef0:	248433cc 	addiu	a0,a0,13260
67002ef4:	24a52c9c 	addiu	a1,a1,11420
67002ef8:	0dc047e8 	jal	67011fa0 <printf>
67002efc:	240603e7 	li	a2,999
67002f00:	02119023 	subu	s2,s0,s1
67002f04:	02f12821 	addu	a1,s7,s1
67002f08:	02602021 	move	a0,s3
67002f0c:	02403021 	move	a2,s2
67002f10:	0dc046c8 	jal	67011b20 <memcpy>
67002f14:	02928821 	addu	s1,s4,s2
67002f18:	02602021 	move	a0,s3
67002f1c:	0dc00214 	jal	67000850 <myatoi>
67002f20:	a2200928 	sb	zero,2344(s1)
67002f24:	2454ffff 	addiu	s4,v0,-1
67002f28:	2e93001f 	sltiu	s3,s4,31
67002f2c:	16600003 	bnez	s3,67002f3c <_reset_cb+0x84c>
67002f30:	afc20008 	sw	v0,8(s8)
67002f34:	24090001 	li	t1,1
67002f38:	afc90008 	sw	t1,8(s8)
67002f3c:	02c02021 	move	a0,s6
67002f40:	03c02821 	move	a1,s8
67002f44:	0dc03716 	jal	6700dc58 <sys_set_rtc_date_time>
67002f48:	a3c00010 	sb	zero,16(s8)
67002f4c:	1000fed8 	b	67002ab0 <_reset_cb+0x3c0>
67002f50:	27a40018 	addiu	a0,sp,24

67002f54 <_format_external_cb>:
67002f54:	27bdf7a8 	addiu	sp,sp,-2136
67002f58:	afb5084c 	sw	s5,2124(sp)
67002f5c:	27b50028 	addiu	s5,sp,40
67002f60:	afb40848 	sw	s4,2120(sp)
67002f64:	afb30844 	sw	s3,2116(sp)
67002f68:	afb20840 	sw	s2,2112(sp)
67002f6c:	24060408 	li	a2,1032
67002f70:	00809821 	move	s3,a0
67002f74:	00a09021 	move	s2,a1
67002f78:	02a02021 	move	a0,s5
67002f7c:	00002821 	move	a1,zero
67002f80:	27b40430 	addiu	s4,sp,1072
67002f84:	afbf0850 	sw	ra,2128(sp)
67002f88:	afb1083c 	sw	s1,2108(sp)
67002f8c:	afb00838 	sw	s0,2104(sp)
67002f90:	afa00010 	sw	zero,16(sp)
67002f94:	afa00014 	sw	zero,20(sp)
67002f98:	0dc04748 	jal	67011d20 <memset>
67002f9c:	afa00018 	sw	zero,24(sp)
67002fa0:	02802021 	move	a0,s4
67002fa4:	00002821 	move	a1,zero
67002fa8:	0dc04748 	jal	67011d20 <memset>
67002fac:	24060404 	li	a2,1028
67002fb0:	3c046701 	lui	a0,0x6701
67002fb4:	249165f8 	addiu	s1,a0,26104
67002fb8:	96230024 	lhu	v1,36(s1)
67002fbc:	24100001 	li	s0,1
67002fc0:	24020002 	li	v0,2
67002fc4:	27a50020 	addiu	a1,sp,32
67002fc8:	24040003 	li	a0,3
67002fcc:	a7a30014 	sh	v1,20(sp)
67002fd0:	afa00010 	sw	zero,16(sp)
67002fd4:	1242000d 	beq	s2,v0,6700300c <_format_external_cb+0xb8>
67002fd8:	afb00018 	sw	s0,24(sp)
67002fdc:	24050003 	li	a1,3
67002fe0:	1245001b 	beq	s2,a1,67003050 <_format_external_cb+0xfc>
67002fe4:	02602021 	move	a0,s3
67002fe8:	8fbf0850 	lw	ra,2128(sp)
67002fec:	8fb5084c 	lw	s5,2124(sp)
67002ff0:	8fb40848 	lw	s4,2120(sp)
67002ff4:	8fb30844 	lw	s3,2116(sp)
67002ff8:	8fb20840 	lw	s2,2112(sp)
67002ffc:	8fb1083c 	lw	s1,2108(sp)
67003000:	8fb00838 	lw	s0,2104(sp)
67003004:	03e00008 	jr	ra
67003008:	27bd0858 	addiu	sp,sp,2136
6700300c:	0dc037be 	jal	6700def8 <sys_get_hotplugin_dev_info>
67003010:	00000000 	nop
67003014:	8fa60020 	lw	a2,32(sp)
67003018:	24050bb8 	li	a1,3000
6700301c:	10d00017 	beq	a2,s0,6700307c <_format_external_cb+0x128>
67003020:	27a40010 	addiu	a0,sp,16
67003024:	0dc00972 	jal	670025c8 <_popup_info_dialog>
67003028:	96240014 	lhu	a0,20(s1)
6700302c:	8fbf0850 	lw	ra,2128(sp)
67003030:	8fb5084c 	lw	s5,2124(sp)
67003034:	8fb40848 	lw	s4,2120(sp)
67003038:	8fb30844 	lw	s3,2116(sp)
6700303c:	8fb20840 	lw	s2,2112(sp)
67003040:	8fb1083c 	lw	s1,2108(sp)
67003044:	8fb00838 	lw	s0,2104(sp)
67003048:	03e00008 	jr	ra
6700304c:	27bd0858 	addiu	sp,sp,2136
67003050:	0dc00470 	jal	670011c0 <_menu_return>
67003054:	00000000 	nop
67003058:	8fbf0850 	lw	ra,2128(sp)
6700305c:	8fb5084c 	lw	s5,2124(sp)
67003060:	8fb40848 	lw	s4,2120(sp)
67003064:	8fb30844 	lw	s3,2116(sp)
67003068:	8fb20840 	lw	s2,2112(sp)
6700306c:	8fb1083c 	lw	s1,2108(sp)
67003070:	8fb00838 	lw	s0,2104(sp)
67003074:	03e00008 	jr	ra
67003078:	27bd0858 	addiu	sp,sp,2136
6700307c:	0dc03631 	jal	6700d8c4 <dialog_modal>
67003080:	00000000 	nop
67003084:	5440ffd9 	bnezl	v0,67002fec <_format_external_cb+0x98>
67003088:	8fbf0850 	lw	ra,2128(sp)
6700308c:	0dc00638 	jal	670018e0 <_create_loadingbox_widget>
67003090:	00000000 	nop
67003094:	3c096701 	lui	t1,0x6701
67003098:	25242e0c 	addiu	a0,t1,11788
6700309c:	02a02821 	move	a1,s5
670030a0:	240807d9 	li	t0,2009
670030a4:	02803021 	move	a2,s4
670030a8:	00003821 	move	a3,zero
670030ac:	0dc03767 	jal	6700dd9c <send_sync_msg>
670030b0:	afa80028 	sw	t0,40(sp)
670030b4:	3c076700 	lui	a3,0x6700
670030b8:	24e41f40 	addiu	a0,a3,8000
670030bc:	0dc00871 	jal	670021c4 <_create_thread>
670030c0:	00002821 	move	a1,zero
670030c4:	1000ffc9 	b	67002fec <_format_external_cb+0x98>
670030c8:	8fbf0850 	lw	ra,2128(sp)

670030cc <_format_done>:
670030cc:	27bdf7d8 	addiu	sp,sp,-2088
670030d0:	afb1081c 	sw	s1,2076(sp)
670030d4:	27b10010 	addiu	s1,sp,16
670030d8:	afb20820 	sw	s2,2080(sp)
670030dc:	02202021 	move	a0,s1
670030e0:	00002821 	move	a1,zero
670030e4:	24060408 	li	a2,1032
670030e8:	afb00818 	sw	s0,2072(sp)
670030ec:	afbf0824 	sw	ra,2084(sp)
670030f0:	0dc04748 	jal	67011d20 <memset>
670030f4:	3c126702 	lui	s2,0x6702
670030f8:	8e509178 	lw	s0,-28296(s2)
670030fc:	24020001 	li	v0,1
67003100:	12020038 	beq	s0,v0,670031e4 <_format_done+0x118>
67003104:	3c066702 	lui	a2,0x6702
67003108:	27b10418 	addiu	s1,sp,1048
6700310c:	3c086701 	lui	t0,0x6701
67003110:	25043484 	addiu	a0,t0,13444
67003114:	02202821 	move	a1,s1
67003118:	0dc047d8 	jal	67011f60 <get_config>
6700311c:	24060400 	li	a2,1024
67003120:	1840000e 	blez	v0,6700315c <_format_done+0x90>
67003124:	3c0a6701 	lui	t2,0x6701
67003128:	3c090001 	lui	t1,0x1
6700312c:	25442f9c 	addiu	a0,t2,12188
67003130:	35250002 	ori	a1,t1,0x2
67003134:	0dc04319 	jal	67010c64 <open>
67003138:	00003021 	move	a2,zero
6700313c:	04400007 	bltz	v0,6700315c <_format_done+0x90>
67003140:	00408021 	move	s0,v0
67003144:	00402021 	move	a0,v0
67003148:	02203021 	move	a2,s1
6700314c:	0dc04313 	jal	67010c4c <fcntl>
67003150:	24050020 	li	a1,32
67003154:	0dc042f8 	jal	67010be0 <close>
67003158:	02002021 	move	a0,s0
6700315c:	3c106702 	lui	s0,0x6702
67003160:	8e0b9b10 	lw	t3,-25840(s0)
67003164:	8d640030 	lw	a0,48(t3)
67003168:	1480000d 	bnez	a0,670031a0 <_format_done+0xd4>
6700316c:	3c0d6701 	lui	t5,0x6701
67003170:	95a46604 	lhu	a0,26116(t5)
67003174:	0dc00972 	jal	670025c8 <_popup_info_dialog>
67003178:	24050bb8 	li	a1,3000
6700317c:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
67003180:	00002021 	move	a0,zero
67003184:	8fbf0824 	lw	ra,2084(sp)
67003188:	8fb20820 	lw	s2,2080(sp)
6700318c:	8fb1081c 	lw	s1,2076(sp)
67003190:	8fb00818 	lw	s0,2072(sp)
67003194:	00001021 	move	v0,zero
67003198:	03e00008 	jr	ra
6700319c:	27bd0828 	addiu	sp,sp,2088
670031a0:	0dc0364f 	jal	6700d93c <loadingbox_delete>
670031a4:	00000000 	nop
670031a8:	8e0c9b10 	lw	t4,-25840(s0)
670031ac:	3c0d6701 	lui	t5,0x6701
670031b0:	95a46604 	lhu	a0,26116(t5)
670031b4:	ad800030 	sw	zero,48(t4)
670031b8:	0dc00972 	jal	670025c8 <_popup_info_dialog>
670031bc:	24050bb8 	li	a1,3000
670031c0:	0dc03746 	jal	6700dd18 <sys_forbid_interrupt_evt>
670031c4:	00002021 	move	a0,zero
670031c8:	8fbf0824 	lw	ra,2084(sp)
670031cc:	8fb20820 	lw	s2,2080(sp)
670031d0:	8fb1081c 	lw	s1,2076(sp)
670031d4:	8fb00818 	lw	s0,2072(sp)
670031d8:	00001021 	move	v0,zero
670031dc:	03e00008 	jr	ra
670031e0:	27bd0828 	addiu	sp,sp,2088
670031e4:	8cc4917c 	lw	a0,-28292(a2)
670031e8:	0dc02bb7 	jal	6700aedc <setting_list_widget_menu_emit_signal>
670031ec:	24050004 	li	a1,4
670031f0:	02202021 	move	a0,s1
670031f4:	240503fc 	li	a1,1020
670031f8:	0dc03770 	jal	6700ddc0 <broadcast_msg>
670031fc:	afa50010 	sw	a1,16(sp)
67003200:	3c036701 	lui	v1,0x6701
67003204:	24636650 	addiu	v1,v1,26192
67003208:	8c640058 	lw	a0,88(v1)
6700320c:	10900003 	beq	a0,s0,6700321c <_format_done+0x150>
67003210:	3c076702 	lui	a3,0x6702
67003214:	1000ffbc 	b	67003108 <_format_done+0x3c>
67003218:	ae409178 	sw	zero,-28296(s2)
6700321c:	8ce49180 	lw	a0,-28288(a3)
67003220:	0dc03676 	jal	6700d9d8 <menu_get_item>
67003224:	8c65005c 	lw	a1,92(v1)
67003228:	1040fffa 	beqz	v0,67003214 <_format_done+0x148>
6700322c:	00408021 	move	s0,v0
67003230:	0dc016ee 	jal	67005bb8 <setting_list_menu_font_select_get_cur_selected_text>
67003234:	00000000 	nop
67003238:	ae020020 	sw	v0,32(s0)
6700323c:	1000ffb2 	b	67003108 <_format_done+0x3c>
67003240:	ae409178 	sw	zero,-28296(s2)

67003244 <_format_card_cb>:
67003244:	27bdf7a8 	addiu	sp,sp,-2136
67003248:	afb5084c 	sw	s5,2124(sp)
6700324c:	27b50028 	addiu	s5,sp,40
67003250:	afb40848 	sw	s4,2120(sp)
67003254:	afb30844 	sw	s3,2116(sp)
67003258:	afb20840 	sw	s2,2112(sp)
6700325c:	24060408 	li	a2,1032
67003260:	00809821 	move	s3,a0
67003264:	00a09021 	move	s2,a1
67003268:	02a02021 	move	a0,s5
6700326c:	00002821 	move	a1,zero
67003270:	27b40430 	addiu	s4,sp,1072
67003274:	afbf0850 	sw	ra,2128(sp)
67003278:	afb1083c 	sw	s1,2108(sp)
6700327c:	afb00838 	sw	s0,2104(sp)
67003280:	afa00010 	sw	zero,16(sp)
67003284:	afa00014 	sw	zero,20(sp)
67003288:	0dc04748 	jal	67011d20 <memset>
6700328c:	afa00018 	sw	zero,24(sp)
67003290:	02802021 	move	a0,s4
67003294:	00002821 	move	a1,zero
67003298:	0dc04748 	jal	67011d20 <memset>
6700329c:	24060404 	li	a2,1028
670032a0:	3c046701 	lui	a0,0x6701
670032a4:	249165f8 	addiu	s1,a0,26104
670032a8:	9623001c 	lhu	v1,28(s1)
670032ac:	24100001 	li	s0,1
670032b0:	24020002 	li	v0,2
670032b4:	27a50020 	addiu	a1,sp,32
670032b8:	24040002 	li	a0,2
670032bc:	a7a30014 	sh	v1,20(sp)
670032c0:	afa00010 	sw	zero,16(sp)
670032c4:	1242000d 	beq	s2,v0,670032fc <_format_card_cb+0xb8>
670032c8:	afb00018 	sw	s0,24(sp)
670032cc:	24050003 	li	a1,3
670032d0:	1245001b 	beq	s2,a1,67003340 <_format_card_cb+0xfc>
670032d4:	02602021 	move	a0,s3
670032d8:	8fbf0850 	lw	ra,2128(sp)
670032dc:	8fb5084c 	lw	s5,2124(sp)
670032e0:	8fb40848 	lw	s4,2120(sp)
670032e4:	8fb30844 	lw	s3,2116(sp)
670032e8:	8fb20840 	lw	s2,2112(sp)
670032ec:	8fb1083c 	lw	s1,2108(sp)
670032f0:	8fb00838 	lw	s0,2104(sp)
670032f4:	03e00008 	jr	ra
670032f8:	27bd0858 	addiu	sp,sp,2136
670032fc:	0dc037be 	jal	6700def8 <sys_get_hotplugin_dev_info>
67003300:	00000000 	nop
67003304:	8fa60020 	lw	a2,32(sp)
67003308:	24050bb8 	li	a1,3000
6700330c:	10d00017 	beq	a2,s0,6700336c <_format_card_cb+0x128>
67003310:	27a40010 	addiu	a0,sp,16
67003314:	0dc00972 	jal	670025c8 <_popup_info_dialog>
67003318:	96240014 	lhu	a0,20(s1)
6700331c:	8fbf0850 	lw	ra,2128(sp)
67003320:	8fb5084c 	lw	s5,2124(sp)
67003324:	8fb40848 	lw	s4,2120(sp)
67003328:	8fb30844 	lw	s3,2116(sp)
6700332c:	8fb20840 	lw	s2,2112(sp)
67003330:	8fb1083c 	lw	s1,2108(sp)
67003334:	8fb00838 	lw	s0,2104(sp)
67003338:	03e00008 	jr	ra
6700333c:	27bd0858 	addiu	sp,sp,2136
67003340:	0dc00470 	jal	670011c0 <_menu_return>
67003344:	00000000 	nop
67003348:	8fbf0850 	lw	ra,2128(sp)
6700334c:	8fb5084c 	lw	s5,2124(sp)
67003350:	8fb40848 	lw	s4,2120(sp)
67003354:	8fb30844 	lw	s3,2116(sp)
67003358:	8fb20840 	lw	s2,2112(sp)
6700335c:	8fb1083c 	lw	s1,2108(sp)
67003360:	8fb00838 	lw	s0,2104(sp)
67003364:	03e00008 	jr	ra
67003368:	27bd0858 	addiu	sp,sp,2136
6700336c:	0dc03631 	jal	6700d8c4 <dialog_modal>
67003370:	00000000 	nop
67003374:	5440ffd9 	bnezl	v0,670032dc <_format_card_cb+0x98>
67003378:	8fbf0850 	lw	ra,2128(sp)
6700337c:	0dc00638 	jal	670018e0 <_create_loadingbox_widget>
67003380:	00000000 	nop
67003384:	3c096701 	lui	t1,0x6701
67003388:	25242e0c 	addiu	a0,t1,11788
6700338c:	02a02821 	move	a1,s5
67003390:	240807d9 	li	t0,2009
67003394:	02803021 	move	a2,s4
67003398:	00003821 	move	a3,zero
6700339c:	0dc03767 	jal	6700dd9c <send_sync_msg>
670033a0:	afa80028 	sw	t0,40(sp)
670033a4:	3c076700 	lui	a3,0x6700
670033a8:	24e41cc8 	addiu	a0,a3,7368
670033ac:	0dc00871 	jal	670021c4 <_create_thread>
670033b0:	00002821 	move	a1,zero
670033b4:	1000ffc9 	b	670032dc <_format_card_cb+0x98>
670033b8:	8fbf0850 	lw	ra,2128(sp)

670033bc <_info_dialog_timeout>:
670033bc:	27bdffe8 	addiu	sp,sp,-24
670033c0:	afbf0010 	sw	ra,16(sp)
670033c4:	0dc00352 	jal	67000d48 <_delete_info_dialog_widget>
670033c8:	00000000 	nop
670033cc:	8fbf0010 	lw	ra,16(sp)
670033d0:	00001021 	move	v0,zero
670033d4:	03e00008 	jr	ra
670033d8:	27bd0018 	addiu	sp,sp,24

670033dc <_menu_init>:
670033dc:	27bdff68 	addiu	sp,sp,-152
670033e0:	afb10084 	sw	s1,132(sp)
670033e4:	27b10018 	addiu	s1,sp,24
670033e8:	afb20088 	sw	s2,136(sp)
670033ec:	02202021 	move	a0,s1
670033f0:	00002821 	move	a1,zero
670033f4:	24060068 	li	a2,104
670033f8:	3c126702 	lui	s2,0x6702
670033fc:	afbf0094 	sw	ra,148(sp)
67003400:	afb40090 	sw	s4,144(sp)
67003404:	afb3008c 	sw	s3,140(sp)
67003408:	0dc04748 	jal	67011d20 <memset>
6700340c:	afb00080 	sw	s0,128(sp)
67003410:	8e439278 	lw	v1,-28040(s2)
67003414:	10600009 	beqz	v1,6700343c <_menu_init+0x60>
67003418:	8fbf0094 	lw	ra,148(sp)
6700341c:	8fb40090 	lw	s4,144(sp)
67003420:	8fb3008c 	lw	s3,140(sp)
67003424:	8fb20088 	lw	s2,136(sp)
67003428:	8fb10084 	lw	s1,132(sp)
6700342c:	8fb00080 	lw	s0,128(sp)
67003430:	24020001 	li	v0,1
67003434:	03e00008 	jr	ra
67003438:	27bd0098 	addiu	sp,sp,152
6700343c:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
67003440:	00000000 	nop
67003444:	10400059 	beqz	v0,670035ac <_menu_init+0x1d0>
67003448:	00000000 	nop
6700344c:	3c055061 	lui	a1,0x5061
67003450:	00402021 	move	a0,v0
67003454:	0dc036fc 	jal	6700dbf0 <get_scene_child>
67003458:	34a5c0a4 	ori	a1,a1,0xc0a4
6700345c:	1040005f 	beqz	v0,670035dc <_menu_init+0x200>
67003460:	00408021 	move	s0,v0
67003464:	3c0a6701 	lui	t2,0x6701
67003468:	25456838 	addiu	a1,t2,26680
6700346c:	00402021 	move	a0,v0
67003470:	02203021 	move	a2,s1
67003474:	0dc02cb0 	jal	6700b2c0 <menu_load_item_resource>
67003478:	24070002 	li	a3,2
6700347c:	3c096701 	lui	t1,0x6701
67003480:	3c086701 	lui	t0,0x6701
67003484:	8d246278 	lw	a0,25208(t1)
67003488:	25053494 	addiu	a1,t0,13460
6700348c:	0dc04614 	jal	67011850 <strcmp>
67003490:	0040a021 	move	s4,v0
67003494:	14400038 	bnez	v0,67003578 <_menu_init+0x19c>
67003498:	3c136702 	lui	s3,0x6702
6700349c:	240b0001 	li	t3,1
670034a0:	ae6b9280 	sw	t3,-28032(s3)
670034a4:	3c0c16fc 	lui	t4,0x16fc
670034a8:	02002021 	move	a0,s0
670034ac:	0dc03700 	jal	6700dc00 <get_resgroup_child>
670034b0:	35857b2f 	ori	a1,t4,0x7b2f
670034b4:	10400055 	beqz	v0,6700360c <_menu_init+0x230>
670034b8:	3c0d6702 	lui	t5,0x6702
670034bc:	90580013 	lbu	t8,19(v0)
670034c0:	904e0012 	lbu	t6,18(v0)
670034c4:	00187a00 	sll	t7,t8,0x8
670034c8:	01ee2825 	or	a1,t7,t6
670034cc:	ada5927c 	sw	a1,-28036(t5)
670034d0:	8e679280 	lw	a3,-28032(s3)
670034d4:	24030034 	li	v1,52
670034d8:	70e3f802 	mul	ra,a3,v1
670034dc:	03f19821 	addu	s3,ra,s1
670034e0:	8e640010 	lw	a0,16(s3)
670034e4:	ae650004 	sw	a1,4(s3)
670034e8:	0dc037ac 	jal	6700deb0 <sty_get_string>
670034ec:	ae650000 	sw	a1,0(s3)
670034f0:	10400005 	beqz	v0,67003508 <_menu_init+0x12c>
670034f4:	3c046702 	lui	a0,0x6702
670034f8:	248491f8 	addiu	a0,a0,-28168
670034fc:	00402821 	move	a1,v0
67003500:	0dc04632 	jal	670118c8 <strncpy>
67003504:	24060080 	li	a2,128
67003508:	0dc03664 	jal	6700d990 <menu_create>
6700350c:	00000000 	nop
67003510:	1440001b 	bnez	v0,67003580 <_menu_init+0x1a4>
67003514:	ae429278 	sw	v0,-28040(s2)
67003518:	0dc042c8 	jal	67010b20 <__errno>
6700351c:	3c146701 	lui	s4,0x6701
67003520:	0dc042bf 	jal	67010afc <getpid>
67003524:	00408021 	move	s0,v0
67003528:	3c126701 	lui	s2,0x6701
6700352c:	8e050000 	lw	a1,0(s0)
67003530:	26842c64 	addiu	a0,s4,11364
67003534:	00403021 	move	a2,v0
67003538:	26473498 	addiu	a3,s2,13464
6700353c:	2403009c 	li	v1,156
67003540:	3c116701 	lui	s1,0x6701
67003544:	262222a0 	addiu	v0,s1,8864
67003548:	afa30010 	sw	v1,16(sp)
6700354c:	0dc047e8 	jal	67011fa0 <printf>
67003550:	afa20014 	sw	v0,20(sp)
67003554:	8fbf0094 	lw	ra,148(sp)
67003558:	8fb40090 	lw	s4,144(sp)
6700355c:	8fb3008c 	lw	s3,140(sp)
67003560:	8fb20088 	lw	s2,136(sp)
67003564:	8fb10084 	lw	s1,132(sp)
67003568:	8fb00080 	lw	s0,128(sp)
6700356c:	00001021 	move	v0,zero
67003570:	03e00008 	jr	ra
67003574:	27bd0098 	addiu	sp,sp,152
67003578:	1000ffca 	b	670034a4 <_menu_init+0xc8>
6700357c:	ae609280 	sw	zero,-28032(s3)
67003580:	02202821 	move	a1,s1
67003584:	02803021 	move	a2,s4
67003588:	0dc0367f 	jal	6700d9fc <menu_append_items>
6700358c:	00402021 	move	a0,v0
67003590:	3c056702 	lui	a1,0x6702
67003594:	3c066702 	lui	a2,0x6702
67003598:	8ca49278 	lw	a0,-28040(a1)
6700359c:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
670035a0:	8cc59280 	lw	a1,-28032(a2)
670035a4:	1000ff9d 	b	6700341c <_menu_init+0x40>
670035a8:	8fbf0094 	lw	ra,148(sp)
670035ac:	0dc042c8 	jal	67010b20 <__errno>
670035b0:	3c116701 	lui	s1,0x6701
670035b4:	0dc042bf 	jal	67010afc <getpid>
670035b8:	00408021 	move	s0,v0
670035bc:	3c046701 	lui	a0,0x6701
670035c0:	3c076701 	lui	a3,0x6701
670035c4:	8e050000 	lw	a1,0(s0)
670035c8:	24842cbc 	addiu	a0,a0,11452
670035cc:	00403021 	move	a2,v0
670035d0:	24e73498 	addiu	a3,a3,13464
670035d4:	1000ffdb 	b	67003544 <_menu_init+0x168>
670035d8:	24030070 	li	v1,112
670035dc:	0dc042c8 	jal	67010b20 <__errno>
670035e0:	00000000 	nop
670035e4:	0dc042bf 	jal	67010afc <getpid>
670035e8:	00408821 	move	s1,v0
670035ec:	3c066701 	lui	a2,0x6701
670035f0:	24c434bc 	addiu	a0,a2,13500
670035f4:	8e250000 	lw	a1,0(s1)
670035f8:	00403021 	move	a2,v0
670035fc:	3c026701 	lui	v0,0x6701
67003600:	24473498 	addiu	a3,v0,13464
67003604:	1000ffce 	b	67003540 <_menu_init+0x164>
67003608:	24030078 	li	v1,120
6700360c:	3c196702 	lui	t9,0x6702
67003610:	1000ffaf 	b	670034d0 <_menu_init+0xf4>
67003614:	8f25927c 	lw	a1,-28036(t9)

67003618 <setting_list_menu_connect_type_enter>:
67003618:	27bdffc8 	addiu	sp,sp,-56
6700361c:	afb3002c 	sw	s3,44(sp)
67003620:	afb20028 	sw	s2,40(sp)
67003624:	afb10024 	sw	s1,36(sp)
67003628:	afb00020 	sw	s0,32(sp)
6700362c:	afbf0030 	sw	ra,48(sp)
67003630:	00808021 	move	s0,a0
67003634:	00a09821 	move	s3,a1
67003638:	afa00018 	sw	zero,24(sp)
6700363c:	0dc00cf7 	jal	670033dc <_menu_init>
67003640:	afa0001c 	sw	zero,28(sp)
67003644:	3c116702 	lui	s1,0x6702
67003648:	3c126701 	lui	s2,0x6701
6700364c:	1040001d 	beqz	v0,670036c4 <setting_list_menu_connect_type_enter+0xac>
67003650:	02002021 	move	a0,s0
67003654:	0dc0369a 	jal	6700da68 <menuview_set_menu>
67003658:	8e259278 	lw	a1,-28040(s1)
6700365c:	02002021 	move	a0,s0
67003660:	0dc0368e 	jal	6700da38 <menuview_load_style>
67003664:	24050005 	li	a1,5
67003668:	8e496878 	lw	t1,26744(s2)
6700366c:	2406ffff 	li	a2,-1
67003670:	02002021 	move	a0,s0
67003674:	1126000c 	beq	t1,a2,670036a8 <setting_list_menu_connect_type_enter+0x90>
67003678:	27a50018 	addiu	a1,sp,24
6700367c:	02002021 	move	a0,s0
67003680:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
67003684:	02602821 	move	a1,s3
67003688:	8e229278 	lw	v0,-28040(s1)
6700368c:	8fbf0030 	lw	ra,48(sp)
67003690:	8fb3002c 	lw	s3,44(sp)
67003694:	8fb20028 	lw	s2,40(sp)
67003698:	8fb10024 	lw	s1,36(sp)
6700369c:	8fb00020 	lw	s0,32(sp)
670036a0:	03e00008 	jr	ra
670036a4:	27bd0038 	addiu	sp,sp,56
670036a8:	3c0b6700 	lui	t3,0x6700
670036ac:	256a3724 	addiu	t2,t3,14116
670036b0:	afaa0018 	sw	t2,24(sp)
670036b4:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
670036b8:	afa0001c 	sw	zero,28(sp)
670036bc:	1000ffef 	b	6700367c <setting_list_menu_connect_type_enter+0x64>
670036c0:	ae426878 	sw	v0,26744(s2)
670036c4:	0dc042c8 	jal	67010b20 <__errno>
670036c8:	00000000 	nop
670036cc:	0dc042bf 	jal	67010afc <getpid>
670036d0:	00408021 	move	s0,v0
670036d4:	8e050000 	lw	a1,0(s0)
670036d8:	3c036701 	lui	v1,0x6701
670036dc:	3c046701 	lui	a0,0x6701
670036e0:	3c076701 	lui	a3,0x6701
670036e4:	00403021 	move	a2,v0
670036e8:	2408003a 	li	t0,58
670036ec:	246222ac 	addiu	v0,v1,8876
670036f0:	24842cf8 	addiu	a0,a0,11512
670036f4:	24e73498 	addiu	a3,a3,13464
670036f8:	afa80010 	sw	t0,16(sp)
670036fc:	0dc047e8 	jal	67011fa0 <printf>
67003700:	afa20014 	sw	v0,20(sp)
67003704:	8fbf0030 	lw	ra,48(sp)
67003708:	8fb3002c 	lw	s3,44(sp)
6700370c:	8fb20028 	lw	s2,40(sp)
67003710:	8fb10024 	lw	s1,36(sp)
67003714:	8fb00020 	lw	s0,32(sp)
67003718:	00001021 	move	v0,zero
6700371c:	03e00008 	jr	ra
67003720:	27bd0038 	addiu	sp,sp,56

67003724 <_menu_deinit>:
67003724:	27bdffe0 	addiu	sp,sp,-32
67003728:	afb20018 	sw	s2,24(sp)
6700372c:	afb10014 	sw	s1,20(sp)
67003730:	afb00010 	sw	s0,16(sp)
67003734:	afbf001c 	sw	ra,28(sp)
67003738:	3c106702 	lui	s0,0x6702
6700373c:	8e029278 	lw	v0,-28040(s0)
67003740:	3c126701 	lui	s2,0x6701
67003744:	2411ffff 	li	s1,-1
67003748:	00402021 	move	a0,v0
6700374c:	14400008 	bnez	v0,67003770 <_menu_deinit+0x4c>
67003750:	00001821 	move	v1,zero
67003754:	8fbf001c 	lw	ra,28(sp)
67003758:	8fb20018 	lw	s2,24(sp)
6700375c:	8fb10014 	lw	s1,20(sp)
67003760:	8fb00010 	lw	s0,16(sp)
67003764:	00601021 	move	v0,v1
67003768:	03e00008 	jr	ra
6700376c:	27bd0020 	addiu	sp,sp,32
67003770:	0dc03667 	jal	6700d99c <menu_delete>
67003774:	00000000 	nop
67003778:	8e436878 	lw	v1,26744(s2)
6700377c:	ae009278 	sw	zero,-28040(s0)
67003780:	10710004 	beq	v1,s1,67003794 <_menu_deinit+0x70>
67003784:	00602021 	move	a0,v1
67003788:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
6700378c:	00000000 	nop
67003790:	ae516878 	sw	s1,26744(s2)
67003794:	24030001 	li	v1,1
67003798:	8fbf001c 	lw	ra,28(sp)
6700379c:	8fb20018 	lw	s2,24(sp)
670037a0:	8fb10014 	lw	s1,20(sp)
670037a4:	8fb00010 	lw	s0,16(sp)
670037a8:	00601021 	move	v0,v1
670037ac:	03e00008 	jr	ra
670037b0:	27bd0020 	addiu	sp,sp,32

670037b4 <setting_list_menu_connect_type_get_cur_selected_text>:
670037b4:	27bdffe8 	addiu	sp,sp,-24
670037b8:	afbf0010 	sw	ra,16(sp)
670037bc:	3c026702 	lui	v0,0x6702
670037c0:	8c439278 	lw	v1,-28040(v0)
670037c4:	1460000a 	bnez	v1,670037f0 <setting_list_menu_connect_type_get_cur_selected_text+0x3c>
670037c8:	00000000 	nop
670037cc:	0dc00cf7 	jal	670033dc <_menu_init>
670037d0:	00000000 	nop
670037d4:	0dc00dc9 	jal	67003724 <_menu_deinit>
670037d8:	00000000 	nop
670037dc:	3c046702 	lui	a0,0x6702
670037e0:	8fbf0010 	lw	ra,16(sp)
670037e4:	248291f8 	addiu	v0,a0,-28168
670037e8:	03e00008 	jr	ra
670037ec:	27bd0018 	addiu	sp,sp,24
670037f0:	0dc00dc9 	jal	67003724 <_menu_deinit>
670037f4:	00000000 	nop
670037f8:	0dc00cf7 	jal	670033dc <_menu_init>
670037fc:	00000000 	nop
67003800:	0dc00dc9 	jal	67003724 <_menu_deinit>
67003804:	00000000 	nop
67003808:	3c046702 	lui	a0,0x6702
6700380c:	8fbf0010 	lw	ra,16(sp)
67003810:	248291f8 	addiu	v0,a0,-28168
67003814:	03e00008 	jr	ra
67003818:	27bd0018 	addiu	sp,sp,24

6700381c <_menu_return>:
6700381c:	27bdffe8 	addiu	sp,sp,-24
67003820:	afb00010 	sw	s0,16(sp)
67003824:	afbf0014 	sw	ra,20(sp)
67003828:	0dc00dc9 	jal	67003724 <_menu_deinit>
6700382c:	00808021 	move	s0,a0
67003830:	02002021 	move	a0,s0
67003834:	8fbf0014 	lw	ra,20(sp)
67003838:	8fb00010 	lw	s0,16(sp)
6700383c:	24050001 	li	a1,1
67003840:	09c0026a 	j	670009a8 <setting_list_menu_advanced_enter>
67003844:	27bd0018 	addiu	sp,sp,24

67003848 <_udisk_cb>:
67003848:	27bdffd8 	addiu	sp,sp,-40
6700384c:	24020002 	li	v0,2
67003850:	afb3001c 	sw	s3,28(sp)
67003854:	afbf0024 	sw	ra,36(sp)
67003858:	afb40020 	sw	s4,32(sp)
6700385c:	afb20018 	sw	s2,24(sp)
67003860:	afb10014 	sw	s1,20(sp)
67003864:	afb00010 	sw	s0,16(sp)
67003868:	10a20013 	beq	a1,v0,670038b8 <_udisk_cb+0x70>
6700386c:	00809821 	move	s3,a0
67003870:	24030003 	li	v1,3
67003874:	10a30009 	beq	a1,v1,6700389c <_udisk_cb+0x54>
67003878:	8fbf0024 	lw	ra,36(sp)
6700387c:	8fbf0024 	lw	ra,36(sp)
67003880:	8fb40020 	lw	s4,32(sp)
67003884:	8fb3001c 	lw	s3,28(sp)
67003888:	8fb20018 	lw	s2,24(sp)
6700388c:	8fb10014 	lw	s1,20(sp)
67003890:	8fb00010 	lw	s0,16(sp)
67003894:	03e00008 	jr	ra
67003898:	27bd0028 	addiu	sp,sp,40
6700389c:	8fb40020 	lw	s4,32(sp)
670038a0:	8fb3001c 	lw	s3,28(sp)
670038a4:	8fb20018 	lw	s2,24(sp)
670038a8:	8fb10014 	lw	s1,20(sp)
670038ac:	8fb00010 	lw	s0,16(sp)
670038b0:	09c00e07 	j	6700381c <_menu_return>
670038b4:	27bd0028 	addiu	sp,sp,40
670038b8:	0dc0369d 	jal	6700da74 <menuview_get_menu>
670038bc:	3c146702 	lui	s4,0x6702
670038c0:	8c450004 	lw	a1,4(v0)
670038c4:	8e849280 	lw	a0,-28032(s4)
670038c8:	10a4ffec 	beq	a1,a0,6700387c <_udisk_cb+0x34>
670038cc:	00408821 	move	s1,v0
670038d0:	0dc03673 	jal	6700d9cc <menu_get_cur_item>
670038d4:	00402021 	move	a0,v0
670038d8:	1040ffe8 	beqz	v0,6700387c <_udisk_cb+0x34>
670038dc:	00409021 	move	s2,v0
670038e0:	3c096701 	lui	t1,0x6701
670038e4:	25305ec4 	addiu	s0,t1,24260
670038e8:	3c086701 	lui	t0,0x6701
670038ec:	8e0403b4 	lw	a0,948(s0)
670038f0:	0dc0461f 	jal	6701187c <strcpy>
670038f4:	25053504 	addiu	a1,t0,13572
670038f8:	3c076701 	lui	a3,0x6701
670038fc:	24060001 	li	a2,1
67003900:	24e46234 	addiu	a0,a3,25140
67003904:	0dc0011e 	jal	67000478 <setting_cfg_write>
67003908:	ae0603bc 	sw	a2,956(s0)
6700390c:	8e859280 	lw	a1,-28032(s4)
67003910:	0dc03676 	jal	6700d9d8 <menu_get_item>
67003914:	02202021 	move	a0,s1
67003918:	10400003 	beqz	v0,67003928 <_udisk_cb+0xe0>
6700391c:	3c0c6702 	lui	t4,0x6702
67003920:	ac400004 	sw	zero,4(v0)
67003924:	ac400000 	sw	zero,0(v0)
67003928:	8d8b927c 	lw	t3,-28036(t4)
6700392c:	8e2a0004 	lw	t2,4(s1)
67003930:	8e440010 	lw	a0,16(s2)
67003934:	ae4b0004 	sw	t3,4(s2)
67003938:	ae4b0000 	sw	t3,0(s2)
6700393c:	0dc037ac 	jal	6700deb0 <sty_get_string>
67003940:	ae8a9280 	sw	t2,-28032(s4)
67003944:	10400007 	beqz	v0,67003964 <_udisk_cb+0x11c>
67003948:	02602021 	move	a0,s3
6700394c:	3c0d6702 	lui	t5,0x6702
67003950:	25a491f8 	addiu	a0,t5,-28168
67003954:	00402821 	move	a1,v0
67003958:	0dc04632 	jal	670118c8 <strncpy>
6700395c:	24060080 	li	a2,128
67003960:	02602021 	move	a0,s3
67003964:	8fbf0024 	lw	ra,36(sp)
67003968:	8fb40020 	lw	s4,32(sp)
6700396c:	8fb3001c 	lw	s3,28(sp)
67003970:	8fb20018 	lw	s2,24(sp)
67003974:	8fb10014 	lw	s1,20(sp)
67003978:	8fb00010 	lw	s0,16(sp)
6700397c:	09c03688 	j	6700da20 <menuview_paint>
67003980:	27bd0028 	addiu	sp,sp,40

67003984 <_mtp_cb>:
67003984:	27bdffd8 	addiu	sp,sp,-40
67003988:	24020002 	li	v0,2
6700398c:	afb3001c 	sw	s3,28(sp)
67003990:	afbf0024 	sw	ra,36(sp)
67003994:	afb40020 	sw	s4,32(sp)
67003998:	afb20018 	sw	s2,24(sp)
6700399c:	afb10014 	sw	s1,20(sp)
670039a0:	afb00010 	sw	s0,16(sp)
670039a4:	10a20013 	beq	a1,v0,670039f4 <_mtp_cb+0x70>
670039a8:	00809821 	move	s3,a0
670039ac:	24030003 	li	v1,3
670039b0:	10a30009 	beq	a1,v1,670039d8 <_mtp_cb+0x54>
670039b4:	8fbf0024 	lw	ra,36(sp)
670039b8:	8fbf0024 	lw	ra,36(sp)
670039bc:	8fb40020 	lw	s4,32(sp)
670039c0:	8fb3001c 	lw	s3,28(sp)
670039c4:	8fb20018 	lw	s2,24(sp)
670039c8:	8fb10014 	lw	s1,20(sp)
670039cc:	8fb00010 	lw	s0,16(sp)
670039d0:	03e00008 	jr	ra
670039d4:	27bd0028 	addiu	sp,sp,40
670039d8:	8fb40020 	lw	s4,32(sp)
670039dc:	8fb3001c 	lw	s3,28(sp)
670039e0:	8fb20018 	lw	s2,24(sp)
670039e4:	8fb10014 	lw	s1,20(sp)
670039e8:	8fb00010 	lw	s0,16(sp)
670039ec:	09c00e07 	j	6700381c <_menu_return>
670039f0:	27bd0028 	addiu	sp,sp,40
670039f4:	0dc0369d 	jal	6700da74 <menuview_get_menu>
670039f8:	3c146702 	lui	s4,0x6702
670039fc:	8c450004 	lw	a1,4(v0)
67003a00:	8e849280 	lw	a0,-28032(s4)
67003a04:	10a4ffec 	beq	a1,a0,670039b8 <_mtp_cb+0x34>
67003a08:	00408821 	move	s1,v0
67003a0c:	0dc03673 	jal	6700d9cc <menu_get_cur_item>
67003a10:	00402021 	move	a0,v0
67003a14:	1040ffe8 	beqz	v0,670039b8 <_mtp_cb+0x34>
67003a18:	00409021 	move	s2,v0
67003a1c:	3c096701 	lui	t1,0x6701
67003a20:	25305ec4 	addiu	s0,t1,24260
67003a24:	3c086701 	lui	t0,0x6701
67003a28:	8e0403b4 	lw	a0,948(s0)
67003a2c:	0dc0461f 	jal	6701187c <strcpy>
67003a30:	25053494 	addiu	a1,t0,13460
67003a34:	3c076701 	lui	a3,0x6701
67003a38:	24060001 	li	a2,1
67003a3c:	24e46234 	addiu	a0,a3,25140
67003a40:	0dc0011e 	jal	67000478 <setting_cfg_write>
67003a44:	ae0603bc 	sw	a2,956(s0)
67003a48:	8e859280 	lw	a1,-28032(s4)
67003a4c:	0dc03676 	jal	6700d9d8 <menu_get_item>
67003a50:	02202021 	move	a0,s1
67003a54:	10400003 	beqz	v0,67003a64 <_mtp_cb+0xe0>
67003a58:	3c0c6702 	lui	t4,0x6702
67003a5c:	ac400004 	sw	zero,4(v0)
67003a60:	ac400000 	sw	zero,0(v0)
67003a64:	8d8b927c 	lw	t3,-28036(t4)
67003a68:	8e2a0004 	lw	t2,4(s1)
67003a6c:	8e440010 	lw	a0,16(s2)
67003a70:	ae4b0004 	sw	t3,4(s2)
67003a74:	ae4b0000 	sw	t3,0(s2)
67003a78:	0dc037ac 	jal	6700deb0 <sty_get_string>
67003a7c:	ae8a9280 	sw	t2,-28032(s4)
67003a80:	10400007 	beqz	v0,67003aa0 <_mtp_cb+0x11c>
67003a84:	02602021 	move	a0,s3
67003a88:	3c0d6702 	lui	t5,0x6702
67003a8c:	25a491f8 	addiu	a0,t5,-28168
67003a90:	00402821 	move	a1,v0
67003a94:	0dc04632 	jal	670118c8 <strncpy>
67003a98:	24060080 	li	a2,128
67003a9c:	02602021 	move	a0,s3
67003aa0:	8fbf0024 	lw	ra,36(sp)
67003aa4:	8fb40020 	lw	s4,32(sp)
67003aa8:	8fb3001c 	lw	s3,28(sp)
67003aac:	8fb20018 	lw	s2,24(sp)
67003ab0:	8fb10014 	lw	s1,20(sp)
67003ab4:	8fb00010 	lw	s0,16(sp)
67003ab8:	09c03688 	j	6700da20 <menuview_paint>
67003abc:	27bd0028 	addiu	sp,sp,40

67003ac0 <_delete_time_adjust_widget>:
67003ac0:	27bdffe8 	addiu	sp,sp,-24
67003ac4:	afb00010 	sw	s0,16(sp)
67003ac8:	afbf0014 	sw	ra,20(sp)
67003acc:	3c106702 	lui	s0,0x6702
67003ad0:	8e029b10 	lw	v0,-25840(s0)
67003ad4:	8c430018 	lw	v1,24(v0)
67003ad8:	14600006 	bnez	v1,67003af4 <_delete_time_adjust_widget+0x34>
67003adc:	00602021 	move	a0,v1
67003ae0:	8fbf0014 	lw	ra,20(sp)
67003ae4:	8fb00010 	lw	s0,16(sp)
67003ae8:	24020001 	li	v0,1
67003aec:	03e00008 	jr	ra
67003af0:	27bd0018 	addiu	sp,sp,24
67003af4:	0dc0363a 	jal	6700d8e8 <adjust_delete>
67003af8:	00000000 	nop
67003afc:	8e049b10 	lw	a0,-25840(s0)
67003b00:	8fbf0014 	lw	ra,20(sp)
67003b04:	8fb00010 	lw	s0,16(sp)
67003b08:	24020001 	li	v0,1
67003b0c:	27bd0018 	addiu	sp,sp,24
67003b10:	03e00008 	jr	ra
67003b14:	ac800018 	sw	zero,24(a0)

67003b18 <_delete_date_adjust_widget>:
67003b18:	27bdffe8 	addiu	sp,sp,-24
67003b1c:	afb00010 	sw	s0,16(sp)
67003b20:	afbf0014 	sw	ra,20(sp)
67003b24:	3c106702 	lui	s0,0x6702
67003b28:	8e029b10 	lw	v0,-25840(s0)
67003b2c:	8c430018 	lw	v1,24(v0)
67003b30:	14600006 	bnez	v1,67003b4c <_delete_date_adjust_widget+0x34>
67003b34:	00602021 	move	a0,v1
67003b38:	8fbf0014 	lw	ra,20(sp)
67003b3c:	8fb00010 	lw	s0,16(sp)
67003b40:	24020001 	li	v0,1
67003b44:	03e00008 	jr	ra
67003b48:	27bd0018 	addiu	sp,sp,24
67003b4c:	0dc0363a 	jal	6700d8e8 <adjust_delete>
67003b50:	00000000 	nop
67003b54:	8e049b10 	lw	a0,-25840(s0)
67003b58:	8fbf0014 	lw	ra,20(sp)
67003b5c:	8fb00010 	lw	s0,16(sp)
67003b60:	24020001 	li	v0,1
67003b64:	27bd0018 	addiu	sp,sp,24
67003b68:	03e00008 	jr	ra
67003b6c:	ac800018 	sw	zero,24(a0)

67003b70 <_menu_deinit>:
67003b70:	27bdffd8 	addiu	sp,sp,-40
67003b74:	afb3001c 	sw	s3,28(sp)
67003b78:	afb20018 	sw	s2,24(sp)
67003b7c:	afb10014 	sw	s1,20(sp)
67003b80:	afb00010 	sw	s0,16(sp)
67003b84:	afbf0020 	sw	ra,32(sp)
67003b88:	3c106702 	lui	s0,0x6702
67003b8c:	8e029288 	lw	v0,-28024(s0)
67003b90:	3c116702 	lui	s1,0x6702
67003b94:	3c136701 	lui	s3,0x6701
67003b98:	2412ffff 	li	s2,-1
67003b9c:	00402021 	move	a0,v0
67003ba0:	14400009 	bnez	v0,67003bc8 <_menu_deinit+0x58>
67003ba4:	00001821 	move	v1,zero
67003ba8:	8fbf0020 	lw	ra,32(sp)
67003bac:	8fb3001c 	lw	s3,28(sp)
67003bb0:	8fb20018 	lw	s2,24(sp)
67003bb4:	8fb10014 	lw	s1,20(sp)
67003bb8:	8fb00010 	lw	s0,16(sp)
67003bbc:	00601021 	move	v0,v1
67003bc0:	03e00008 	jr	ra
67003bc4:	27bd0028 	addiu	sp,sp,40
67003bc8:	0dc03667 	jal	6700d99c <menu_delete>
67003bcc:	00000000 	nop
67003bd0:	8e239290 	lw	v1,-28016(s1)
67003bd4:	ae009288 	sw	zero,-28024(s0)
67003bd8:	14600015 	bnez	v1,67003c30 <_menu_deinit+0xc0>
67003bdc:	00602021 	move	a0,v1
67003be0:	8e65687c 	lw	a1,26748(s3)
67003be4:	10b20004 	beq	a1,s2,67003bf8 <_menu_deinit+0x88>
67003be8:	00a02021 	move	a0,a1
67003bec:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
67003bf0:	00000000 	nop
67003bf4:	ae72687c 	sw	s2,26748(s3)
67003bf8:	3c046702 	lui	a0,0x6702
67003bfc:	0dc00ec6 	jal	67003b18 <_delete_date_adjust_widget>
67003c00:	ac809284 	sw	zero,-28028(a0)
67003c04:	0dc00eb0 	jal	67003ac0 <_delete_time_adjust_widget>
67003c08:	00000000 	nop
67003c0c:	24030001 	li	v1,1
67003c10:	8fbf0020 	lw	ra,32(sp)
67003c14:	8fb3001c 	lw	s3,28(sp)
67003c18:	8fb20018 	lw	s2,24(sp)
67003c1c:	8fb10014 	lw	s1,20(sp)
67003c20:	8fb00010 	lw	s0,16(sp)
67003c24:	00601021 	move	v0,v1
67003c28:	03e00008 	jr	ra
67003c2c:	27bd0028 	addiu	sp,sp,40
67003c30:	0dc03755 	jal	6700dd54 <kill_timer>
67003c34:	00000000 	nop
67003c38:	1000ffe9 	b	67003be0 <_menu_deinit+0x70>
67003c3c:	ae209290 	sw	zero,-28016(s1)

67003c40 <_menu_return>:
67003c40:	27bdffe8 	addiu	sp,sp,-24
67003c44:	afb00010 	sw	s0,16(sp)
67003c48:	afbf0014 	sw	ra,20(sp)
67003c4c:	0dc00edc 	jal	67003b70 <_menu_deinit>
67003c50:	00808021 	move	s0,a0
67003c54:	02002021 	move	a0,s0
67003c58:	8fbf0014 	lw	ra,20(sp)
67003c5c:	8fb00010 	lw	s0,16(sp)
67003c60:	24050001 	li	a1,1
67003c64:	09c01e47 	j	6700791c <setting_list_menu_main_enter>
67003c68:	27bd0018 	addiu	sp,sp,24

67003c6c <_drm_time_cb>:
67003c6c:	24020003 	li	v0,3
67003c70:	10a20003 	beq	a1,v0,67003c80 <_drm_time_cb+0x14>
67003c74:	00000000 	nop
67003c78:	03e00008 	jr	ra
67003c7c:	00000000 	nop
67003c80:	09c00f10 	j	67003c40 <_menu_return>
67003c84:	00000000 	nop

67003c88 <_adjust_time_cb>:
67003c88:	27bdffc8 	addiu	sp,sp,-56
67003c8c:	24020002 	li	v0,2
67003c90:	afb1002c 	sw	s1,44(sp)
67003c94:	afbf0030 	sw	ra,48(sp)
67003c98:	afb00028 	sw	s0,40(sp)
67003c9c:	10a20008 	beq	a1,v0,67003cc0 <_adjust_time_cb+0x38>
67003ca0:	3c116702 	lui	s1,0x6702
67003ca4:	24030003 	li	v1,3
67003ca8:	10a30035 	beq	a1,v1,67003d80 <_adjust_time_cb+0xf8>
67003cac:	8fbf0030 	lw	ra,48(sp)
67003cb0:	8fb1002c 	lw	s1,44(sp)
67003cb4:	8fb00028 	lw	s0,40(sp)
67003cb8:	03e00008 	jr	ra
67003cbc:	27bd0038 	addiu	sp,sp,56
67003cc0:	3c076701 	lui	a3,0x6701
67003cc4:	3c056702 	lui	a1,0x6702
67003cc8:	8ca49288 	lw	a0,-28024(a1)
67003ccc:	8ce568c0 	lw	a1,26816(a3)
67003cd0:	afa00018 	sw	zero,24(sp)
67003cd4:	afa0001c 	sw	zero,28(sp)
67003cd8:	afa00020 	sw	zero,32(sp)
67003cdc:	0dc03676 	jal	6700d9d8 <menu_get_item>
67003ce0:	afa00024 	sw	zero,36(sp)
67003ce4:	3c046702 	lui	a0,0x6702
67003ce8:	3c066700 	lui	a2,0x6700
67003cec:	24889294 	addiu	t0,a0,-28012
67003cf0:	8c879294 	lw	a3,-28012(a0)
67003cf4:	24c645d0 	addiu	a2,a2,17872
67003cf8:	27a40018 	addiu	a0,sp,24
67003cfc:	24050002 	li	a1,2
67003d00:	10400003 	beqz	v0,67003d10 <_adjust_time_cb+0x88>
67003d04:	8e309b10 	lw	s0,-25840(s1)
67003d08:	8c490010 	lw	t1,16(v0)
67003d0c:	afa90018 	sw	t1,24(sp)
67003d10:	8d0b0008 	lw	t3,8(t0)
67003d14:	8d0c0004 	lw	t4,4(t0)
67003d18:	afa7001c 	sw	a3,28(sp)
67003d1c:	afac0020 	sw	t4,32(sp)
67003d20:	0dc03634 	jal	6700d8d0 <adjust_create>
67003d24:	afab0024 	sw	t3,36(sp)
67003d28:	8e2a9b10 	lw	t2,-25840(s1)
67003d2c:	ae020018 	sw	v0,24(s0)
67003d30:	8d480018 	lw	t0,24(t2)
67003d34:	15000019 	bnez	t0,67003d9c <_adjust_time_cb+0x114>
67003d38:	01002021 	move	a0,t0
67003d3c:	0dc042c8 	jal	67010b20 <__errno>
67003d40:	3c116701 	lui	s1,0x6701
67003d44:	0dc042bf 	jal	67010afc <getpid>
67003d48:	00408021 	move	s0,v0
67003d4c:	8e050000 	lw	a1,0(s0)
67003d50:	3c0e6701 	lui	t6,0x6701
67003d54:	3c106701 	lui	s0,0x6701
67003d58:	240f01ad 	li	t7,429
67003d5c:	25cd22d4 	addiu	t5,t6,8916
67003d60:	26242ed4 	addiu	a0,s1,11988
67003d64:	00403021 	move	a2,v0
67003d68:	2607350c 	addiu	a3,s0,13580
67003d6c:	afaf0010 	sw	t7,16(sp)
67003d70:	0dc047e8 	jal	67011fa0 <printf>
67003d74:	afad0014 	sw	t5,20(sp)
67003d78:	1000ffcd 	b	67003cb0 <_adjust_time_cb+0x28>
67003d7c:	8fbf0030 	lw	ra,48(sp)
67003d80:	0dc00f10 	jal	67003c40 <_menu_return>
67003d84:	00000000 	nop
67003d88:	8fbf0030 	lw	ra,48(sp)
67003d8c:	8fb1002c 	lw	s1,44(sp)
67003d90:	8fb00028 	lw	s0,40(sp)
67003d94:	03e00008 	jr	ra
67003d98:	27bd0038 	addiu	sp,sp,56
67003d9c:	0dc03658 	jal	6700d960 <adjust_paint>
67003da0:	00000000 	nop
67003da4:	1000ffc2 	b	67003cb0 <_adjust_time_cb+0x28>
67003da8:	8fbf0030 	lw	ra,48(sp)

67003dac <_adjust_date_cb>:
67003dac:	27bdffc0 	addiu	sp,sp,-64
67003db0:	24020002 	li	v0,2
67003db4:	afb10034 	sw	s1,52(sp)
67003db8:	afbf0038 	sw	ra,56(sp)
67003dbc:	afb00030 	sw	s0,48(sp)
67003dc0:	10a20008 	beq	a1,v0,67003de4 <_adjust_date_cb+0x38>
67003dc4:	3c116702 	lui	s1,0x6702
67003dc8:	24030003 	li	v1,3
67003dcc:	10a3003b 	beq	a1,v1,67003ebc <_adjust_date_cb+0x110>
67003dd0:	8fbf0038 	lw	ra,56(sp)
67003dd4:	8fb10034 	lw	s1,52(sp)
67003dd8:	8fb00030 	lw	s0,48(sp)
67003ddc:	03e00008 	jr	ra
67003de0:	27bd0040 	addiu	sp,sp,64
67003de4:	3c076701 	lui	a3,0x6701
67003de8:	3c056702 	lui	a1,0x6702
67003dec:	8ca49288 	lw	a0,-28024(a1)
67003df0:	8ce568a0 	lw	a1,26784(a3)
67003df4:	afa00018 	sw	zero,24(sp)
67003df8:	afa0001c 	sw	zero,28(sp)
67003dfc:	afa00020 	sw	zero,32(sp)
67003e00:	afa00024 	sw	zero,36(sp)
67003e04:	afa00028 	sw	zero,40(sp)
67003e08:	0dc03676 	jal	6700d9d8 <menu_get_item>
67003e0c:	afa0002c 	sw	zero,44(sp)
67003e10:	3c046702 	lui	a0,0x6702
67003e14:	3c066700 	lui	a2,0x6700
67003e18:	248792a0 	addiu	a3,a0,-28000
67003e1c:	8c8992a0 	lw	t1,-28000(a0)
67003e20:	24c64710 	addiu	a2,a2,18192
67003e24:	27a40018 	addiu	a0,sp,24
67003e28:	24050003 	li	a1,3
67003e2c:	10400003 	beqz	v0,67003e3c <_adjust_date_cb+0x90>
67003e30:	8e309b10 	lw	s0,-25840(s1)
67003e34:	8c480010 	lw	t0,16(v0)
67003e38:	afa80018 	sw	t0,24(sp)
67003e3c:	8ceb0010 	lw	t3,16(a3)
67003e40:	8cee0004 	lw	t6,4(a3)
67003e44:	8ced0008 	lw	t5,8(a3)
67003e48:	8cec000c 	lw	t4,12(a3)
67003e4c:	afa9001c 	sw	t1,28(sp)
67003e50:	afae0020 	sw	t6,32(sp)
67003e54:	afad0024 	sw	t5,36(sp)
67003e58:	afac0028 	sw	t4,40(sp)
67003e5c:	0dc03634 	jal	6700d8d0 <adjust_create>
67003e60:	afab002c 	sw	t3,44(sp)
67003e64:	8e2a9b10 	lw	t2,-25840(s1)
67003e68:	ae020018 	sw	v0,24(s0)
67003e6c:	8d490018 	lw	t1,24(t2)
67003e70:	15200019 	bnez	t1,67003ed8 <_adjust_date_cb+0x12c>
67003e74:	01202021 	move	a0,t1
67003e78:	0dc042c8 	jal	67010b20 <__errno>
67003e7c:	24110168 	li	s1,360
67003e80:	0dc042bf 	jal	67010afc <getpid>
67003e84:	00408021 	move	s0,v0
67003e88:	8e050000 	lw	a1,0(s0)
67003e8c:	3c196701 	lui	t9,0x6701
67003e90:	3c186701 	lui	t8,0x6701
67003e94:	3c106701 	lui	s0,0x6701
67003e98:	260f22f0 	addiu	t7,s0,8944
67003e9c:	27242ed4 	addiu	a0,t9,11988
67003ea0:	00403021 	move	a2,v0
67003ea4:	2707350c 	addiu	a3,t8,13580
67003ea8:	afb10010 	sw	s1,16(sp)
67003eac:	0dc047e8 	jal	67011fa0 <printf>
67003eb0:	afaf0014 	sw	t7,20(sp)
67003eb4:	1000ffc7 	b	67003dd4 <_adjust_date_cb+0x28>
67003eb8:	8fbf0038 	lw	ra,56(sp)
67003ebc:	0dc00f10 	jal	67003c40 <_menu_return>
67003ec0:	00000000 	nop
67003ec4:	8fbf0038 	lw	ra,56(sp)
67003ec8:	8fb10034 	lw	s1,52(sp)
67003ecc:	8fb00030 	lw	s0,48(sp)
67003ed0:	03e00008 	jr	ra
67003ed4:	27bd0040 	addiu	sp,sp,64
67003ed8:	0dc03658 	jal	6700d960 <adjust_paint>
67003edc:	00000000 	nop
67003ee0:	1000ffbc 	b	67003dd4 <_adjust_date_cb+0x28>
67003ee4:	8fbf0038 	lw	ra,56(sp)

67003ee8 <_update_date_timer_cb>:
67003ee8:	27bdffd0 	addiu	sp,sp,-48
67003eec:	afb20020 	sw	s2,32(sp)
67003ef0:	afb1001c 	sw	s1,28(sp)
67003ef4:	3c126702 	lui	s2,0x6702
67003ef8:	3c116702 	lui	s1,0x6702
67003efc:	afb30024 	sw	s3,36(sp)
67003f00:	afb00018 	sw	s0,24(sp)
67003f04:	26539294 	addiu	s3,s2,-28012
67003f08:	263092a0 	addiu	s0,s1,-28000
67003f0c:	02602021 	move	a0,s3
67003f10:	afbf0028 	sw	ra,40(sp)
67003f14:	0dc03719 	jal	6700dc64 <sys_get_rtc_date_time>
67003f18:	02002821 	move	a1,s0
67003f1c:	8e070004 	lw	a3,4(s0)
67003f20:	8e080008 	lw	t0,8(s0)
67003f24:	8e2692a0 	lw	a2,-28000(s1)
67003f28:	3c0a6702 	lui	t2,0x6702
67003f2c:	3c096701 	lui	t1,0x6701
67003f30:	254492f4 	addiu	a0,t2,-27916
67003f34:	2525352c 	addiu	a1,t1,13612
67003f38:	0dc04324 	jal	67010c90 <sprintf>
67003f3c:	afa80010 	sw	t0,16(sp)
67003f40:	3c046701 	lui	a0,0x6701
67003f44:	8c876880 	lw	a3,26752(a0)
67003f48:	3c036702 	lui	v1,0x6702
67003f4c:	3c056701 	lui	a1,0x6701
67003f50:	246892b4 	addiu	t0,v1,-27980
67003f54:	2402000c 	li	v0,12
67003f58:	24a5353c 	addiu	a1,a1,13628
67003f5c:	10e20010 	beq	a3,v0,67003fa0 <_update_date_timer_cb+0xb8>
67003f60:	01002021 	move	a0,t0
67003f64:	8e469294 	lw	a2,-28012(s2)
67003f68:	8e670004 	lw	a3,4(s3)
67003f6c:	0dc04324 	jal	67010c90 <sprintf>
67003f70:	00000000 	nop
67003f74:	3c076702 	lui	a3,0x6702
67003f78:	0dc03688 	jal	6700da20 <menuview_paint>
67003f7c:	8ce49284 	lw	a0,-28028(a3)
67003f80:	8fbf0028 	lw	ra,40(sp)
67003f84:	8fb30024 	lw	s3,36(sp)
67003f88:	8fb20020 	lw	s2,32(sp)
67003f8c:	8fb1001c 	lw	s1,28(sp)
67003f90:	8fb00018 	lw	s0,24(sp)
67003f94:	00001021 	move	v0,zero
67003f98:	03e00008 	jr	ra
67003f9c:	27bd0030 	addiu	sp,sp,48
67003fa0:	8e439294 	lw	v1,-28012(s2)
67003fa4:	3c066701 	lui	a2,0x6701
67003fa8:	286b000d 	slti	t3,v1,13
67003fac:	24c53548 	addiu	a1,a2,13640
67003fb0:	1160ffed 	beqz	t3,67003f68 <_update_date_timer_cb+0x80>
67003fb4:	2466fff4 	addiu	a2,v1,-12
67003fb8:	3c0c6701 	lui	t4,0x6701
67003fbc:	01002021 	move	a0,t0
67003fc0:	25853558 	addiu	a1,t4,13656
67003fc4:	1060ffe8 	beqz	v1,67003f68 <_update_date_timer_cb+0x80>
67003fc8:	2406000c 	li	a2,12
67003fcc:	3c0d6701 	lui	t5,0x6701
67003fd0:	01002021 	move	a0,t0
67003fd4:	25a53548 	addiu	a1,t5,13640
67003fd8:	10670011 	beq	v1,a3,67004020 <_update_date_timer_cb+0x138>
67003fdc:	00603021 	move	a2,v1
67003fe0:	8e670004 	lw	a3,4(s3)
67003fe4:	3c0e6701 	lui	t6,0x6701
67003fe8:	01002021 	move	a0,t0
67003fec:	0dc04324 	jal	67010c90 <sprintf>
67003ff0:	25c53558 	addiu	a1,t6,13656
67003ff4:	3c076702 	lui	a3,0x6702
67003ff8:	0dc03688 	jal	6700da20 <menuview_paint>
67003ffc:	8ce49284 	lw	a0,-28028(a3)
67004000:	8fbf0028 	lw	ra,40(sp)
67004004:	8fb30024 	lw	s3,36(sp)
67004008:	8fb20020 	lw	s2,32(sp)
6700400c:	8fb1001c 	lw	s1,28(sp)
67004010:	8fb00018 	lw	s0,24(sp)
67004014:	00001021 	move	v0,zero
67004018:	03e00008 	jr	ra
6700401c:	27bd0030 	addiu	sp,sp,48
67004020:	8e670004 	lw	a3,4(s3)
67004024:	1000ffd1 	b	67003f6c <_update_date_timer_cb+0x84>
67004028:	2406000c 	li	a2,12

6700402c <_update_drm_timer_cb>:
6700402c:	27bdffd0 	addiu	sp,sp,-48
67004030:	afb20020 	sw	s2,32(sp)
67004034:	afb1001c 	sw	s1,28(sp)
67004038:	3c126702 	lui	s2,0x6702
6700403c:	3c116702 	lui	s1,0x6702
67004040:	afb30024 	sw	s3,36(sp)
67004044:	afb00018 	sw	s0,24(sp)
67004048:	26539334 	addiu	s3,s2,-27852
6700404c:	26309340 	addiu	s0,s1,-27840
67004050:	02002821 	move	a1,s0
67004054:	afbf0028 	sw	ra,40(sp)
67004058:	0dc0371f 	jal	6700dc7c <sys_get_rtc_drm_date_time>
6700405c:	02602021 	move	a0,s3
67004060:	3c0a6702 	lui	t2,0x6702
67004064:	8e070004 	lw	a3,4(s0)
67004068:	8e269340 	lw	a2,-27840(s1)
6700406c:	8e080008 	lw	t0,8(s0)
67004070:	25519394 	addiu	s1,t2,-27756
67004074:	3c096701 	lui	t1,0x6701
67004078:	2525352c 	addiu	a1,t1,13612
6700407c:	02202021 	move	a0,s1
67004080:	0dc04324 	jal	67010c90 <sprintf>
67004084:	afa80010 	sw	t0,16(sp)
67004088:	3c046701 	lui	a0,0x6701
6700408c:	8c876880 	lw	a3,26752(a0)
67004090:	3c036702 	lui	v1,0x6702
67004094:	3c056701 	lui	a1,0x6701
67004098:	24709354 	addiu	s0,v1,-27820
6700409c:	2402000c 	li	v0,12
670040a0:	24a5353c 	addiu	a1,a1,13628
670040a4:	10e20016 	beq	a3,v0,67004100 <_update_drm_timer_cb+0xd4>
670040a8:	02002021 	move	a0,s0
670040ac:	8e469334 	lw	a2,-27852(s2)
670040b0:	8e670004 	lw	a3,4(s3)
670040b4:	0dc04324 	jal	67010c90 <sprintf>
670040b8:	3c126702 	lui	s2,0x6702
670040bc:	3c0f6701 	lui	t7,0x6701
670040c0:	02203021 	move	a2,s1
670040c4:	02003821 	move	a3,s0
670040c8:	264493d4 	addiu	a0,s2,-27692
670040cc:	0dc04324 	jal	67010c90 <sprintf>
670040d0:	25e53568 	addiu	a1,t7,13672
670040d4:	3c076702 	lui	a3,0x6702
670040d8:	0dc03688 	jal	6700da20 <menuview_paint>
670040dc:	8ce49284 	lw	a0,-28028(a3)
670040e0:	8fbf0028 	lw	ra,40(sp)
670040e4:	8fb30024 	lw	s3,36(sp)
670040e8:	8fb20020 	lw	s2,32(sp)
670040ec:	8fb1001c 	lw	s1,28(sp)
670040f0:	8fb00018 	lw	s0,24(sp)
670040f4:	00001021 	move	v0,zero
670040f8:	03e00008 	jr	ra
670040fc:	27bd0030 	addiu	sp,sp,48
67004100:	8e439334 	lw	v1,-27852(s2)
67004104:	3c066701 	lui	a2,0x6701
67004108:	286b000d 	slti	t3,v1,13
6700410c:	24c53548 	addiu	a1,a2,13640
67004110:	1160ffe7 	beqz	t3,670040b0 <_update_drm_timer_cb+0x84>
67004114:	2466fff4 	addiu	a2,v1,-12
67004118:	3c0c6701 	lui	t4,0x6701
6700411c:	25853558 	addiu	a1,t4,13656
67004120:	02002021 	move	a0,s0
67004124:	1060ffe2 	beqz	v1,670040b0 <_update_drm_timer_cb+0x84>
67004128:	2406000c 	li	a2,12
6700412c:	3c0d6701 	lui	t5,0x6701
67004130:	25a53548 	addiu	a1,t5,13640
67004134:	10670018 	beq	v1,a3,67004198 <_update_drm_timer_cb+0x16c>
67004138:	00603021 	move	a2,v1
6700413c:	3c0e6701 	lui	t6,0x6701
67004140:	8e670004 	lw	a3,4(s3)
67004144:	25c53558 	addiu	a1,t6,13656
67004148:	0dc04324 	jal	67010c90 <sprintf>
6700414c:	02002021 	move	a0,s0
67004150:	3c126702 	lui	s2,0x6702
67004154:	3c0f6701 	lui	t7,0x6701
67004158:	02203021 	move	a2,s1
6700415c:	02003821 	move	a3,s0
67004160:	264493d4 	addiu	a0,s2,-27692
67004164:	0dc04324 	jal	67010c90 <sprintf>
67004168:	25e53568 	addiu	a1,t7,13672
6700416c:	3c076702 	lui	a3,0x6702
67004170:	0dc03688 	jal	6700da20 <menuview_paint>
67004174:	8ce49284 	lw	a0,-28028(a3)
67004178:	8fbf0028 	lw	ra,40(sp)
6700417c:	8fb30024 	lw	s3,36(sp)
67004180:	8fb20020 	lw	s2,32(sp)
67004184:	8fb1001c 	lw	s1,28(sp)
67004188:	8fb00018 	lw	s0,24(sp)
6700418c:	00001021 	move	v0,zero
67004190:	03e00008 	jr	ra
67004194:	27bd0030 	addiu	sp,sp,48
67004198:	8e670004 	lw	a3,4(s3)
6700419c:	1000ffc5 	b	670040b4 <_update_drm_timer_cb+0x88>
670041a0:	2406000c 	li	a2,12

670041a4 <setting_list_menu_date_time_enter>:
670041a4:	27bdff10 	addiu	sp,sp,-240
670041a8:	afb200d0 	sw	s2,208(sp)
670041ac:	27b20020 	addiu	s2,sp,32
670041b0:	afb700e4 	sw	s7,228(sp)
670041b4:	afb300d4 	sw	s3,212(sp)
670041b8:	afb100cc 	sw	s1,204(sp)
670041bc:	00809821 	move	s3,a0
670041c0:	3c116702 	lui	s1,0x6702
670041c4:	00a0b821 	move	s7,a1
670041c8:	02402021 	move	a0,s2
670041cc:	00002821 	move	a1,zero
670041d0:	2406009c 	li	a2,156
670041d4:	afb600e0 	sw	s6,224(sp)
670041d8:	afb500dc 	sw	s5,220(sp)
670041dc:	afbf00e8 	sw	ra,232(sp)
670041e0:	afb400d8 	sw	s4,216(sp)
670041e4:	afb000c8 	sw	s0,200(sp)
670041e8:	afa00018 	sw	zero,24(sp)
670041ec:	afa0001c 	sw	zero,28(sp)
670041f0:	0dc04748 	jal	67011d20 <memset>
670041f4:	afa000c0 	sw	zero,192(sp)
670041f8:	8e239288 	lw	v1,-28024(s1)
670041fc:	3c026701 	lui	v0,0x6701
67004200:	24556884 	addiu	s5,v0,26756
67004204:	1060002f 	beqz	v1,670042c4 <setting_list_menu_date_time_enter+0x120>
67004208:	0220b021 	move	s6,s1
6700420c:	8eb00058 	lw	s0,88(s5)
67004210:	24120001 	li	s2,1
67004214:	12120096 	beq	s0,s2,67004470 <setting_list_menu_date_time_enter+0x2cc>
67004218:	3c086700 	lui	t0,0x6700
6700421c:	3c096701 	lui	t1,0x6701
67004220:	25243570 	addiu	a0,t1,13680
67004224:	27a500c0 	addiu	a1,sp,192
67004228:	0dc047d8 	jal	67011f60 <get_config>
6700422c:	24060004 	li	a2,4
67004230:	044000a8 	bltz	v0,670044d4 <setting_list_menu_date_time_enter+0x330>
67004234:	00000000 	nop
67004238:	8fa300c0 	lw	v1,192(sp)
6700423c:	240f000c 	li	t7,12
67004240:	546f0001 	bnel	v1,t7,67004248 <setting_list_menu_date_time_enter+0xa4>
67004244:	24030018 	li	v1,24
67004248:	8e259288 	lw	a1,-28024(s1)
6700424c:	3c196701 	lui	t9,0x6701
67004250:	02602021 	move	a0,s3
67004254:	af236880 	sw	v1,26752(t9)
67004258:	0dc0369a 	jal	6700da68 <menuview_set_menu>
6700425c:	3c106701 	lui	s0,0x6701
67004260:	02602021 	move	a0,s3
67004264:	0dc0368e 	jal	6700da38 <menuview_load_style>
67004268:	24050008 	li	a1,8
6700426c:	8e18687c 	lw	t8,26748(s0)
67004270:	2411ffff 	li	s1,-1
67004274:	13110076 	beq	t8,s1,67004450 <setting_list_menu_date_time_enter+0x2ac>
67004278:	3c036700 	lui	v1,0x6700
6700427c:	02e02821 	move	a1,s7
67004280:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
67004284:	02602021 	move	a0,s3
67004288:	3c076702 	lui	a3,0x6702
6700428c:	3c056702 	lui	a1,0x6702
67004290:	8ce29288 	lw	v0,-28024(a3)
67004294:	acb39284 	sw	s3,-28028(a1)
67004298:	8fbf00e8 	lw	ra,232(sp)
6700429c:	8fb700e4 	lw	s7,228(sp)
670042a0:	8fb600e0 	lw	s6,224(sp)
670042a4:	8fb500dc 	lw	s5,220(sp)
670042a8:	8fb400d8 	lw	s4,216(sp)
670042ac:	8fb300d4 	lw	s3,212(sp)
670042b0:	8fb200d0 	lw	s2,208(sp)
670042b4:	8fb100cc 	lw	s1,204(sp)
670042b8:	8fb000c8 	lw	s0,200(sp)
670042bc:	03e00008 	jr	ra
670042c0:	27bd00f0 	addiu	sp,sp,240
670042c4:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
670042c8:	00000000 	nop
670042cc:	104000a8 	beqz	v0,67004570 <setting_list_menu_date_time_enter+0x3cc>
670042d0:	00000000 	nop
670042d4:	3c05ecdd 	lui	a1,0xecdd
670042d8:	00402021 	move	a0,v0
670042dc:	0dc036fc 	jal	6700dbf0 <get_scene_child>
670042e0:	34a5e58f 	ori	a1,a1,0xe58f
670042e4:	104000ae 	beqz	v0,670045a0 <setting_list_menu_date_time_enter+0x3fc>
670042e8:	0040a021 	move	s4,v0
670042ec:	3c156701 	lui	s5,0x6701
670042f0:	26b05884 	addiu	s0,s5,22660
670042f4:	02002021 	move	a0,s0
670042f8:	0dc00008 	jal	67000020 <setting_cfg_init>
670042fc:	24050003 	li	a1,3
67004300:	02002021 	move	a0,s0
67004304:	0dc000ee 	jal	670003b8 <setting_cfg_read_all>
67004308:	24050003 	li	a1,3
6700430c:	8e180048 	lw	t8,72(s0)
67004310:	3c196701 	lui	t9,0x6701
67004314:	17000002 	bnez	t8,67004320 <setting_list_menu_date_time_enter+0x17c>
67004318:	27356884 	addiu	s5,t9,26756
6700431c:	aea00018 	sw	zero,24(s5)
67004320:	8e1f0098 	lw	ra,152(s0)
67004324:	53e00001 	beqzl	ra,6700432c <setting_list_menu_date_time_enter+0x188>
67004328:	aea00038 	sw	zero,56(s5)
6700432c:	8e0300e8 	lw	v1,232(s0)
67004330:	50600001 	beqzl	v1,67004338 <setting_list_menu_date_time_enter+0x194>
67004334:	aea00058 	sw	zero,88(s5)
67004338:	02002021 	move	a0,s0
6700433c:	0dc0005c 	jal	67000170 <setting_cfg_deinit>
67004340:	24050003 	li	a1,3
67004344:	02a02821 	move	a1,s5
67004348:	02802021 	move	a0,s4
6700434c:	02403021 	move	a2,s2
67004350:	0dc02cb0 	jal	6700b2c0 <menu_load_item_resource>
67004354:	24070003 	li	a3,3
67004358:	00002021 	move	a0,zero
6700435c:	0dc00fba 	jal	67003ee8 <_update_date_timer_cb>
67004360:	00408021 	move	s0,v0
67004364:	0dc0100b 	jal	6700402c <_update_drm_timer_cb>
67004368:	00002021 	move	a0,zero
6700436c:	8eb40018 	lw	s4,24(s5)
67004370:	24050001 	li	a1,1
67004374:	52850077 	beql	s4,a1,67004554 <setting_list_menu_date_time_enter+0x3b0>
67004378:	8ea9001c 	lw	t1,28(s5)
6700437c:	8eaa0038 	lw	t2,56(s5)
67004380:	5145006d 	beql	t2,a1,67004538 <setting_list_menu_date_time_enter+0x394>
67004384:	8eb8003c 	lw	t8,60(s5)
67004388:	8eb90058 	lw	t9,88(s5)
6700438c:	53250063 	beql	t9,a1,6700451c <setting_list_menu_date_time_enter+0x378>
67004390:	8ea2005c 	lw	v0,92(s5)
67004394:	0dc03664 	jal	6700d990 <menu_create>
67004398:	00000000 	nop
6700439c:	14400044 	bnez	v0,670044b0 <setting_list_menu_date_time_enter+0x30c>
670043a0:	aec29288 	sw	v0,-28024(s6)
670043a4:	0dc042c8 	jal	67010b20 <__errno>
670043a8:	3c166701 	lui	s6,0x6701
670043ac:	0dc042bf 	jal	67010afc <getpid>
670043b0:	0040b821 	move	s7,v0
670043b4:	3c136701 	lui	s3,0x6701
670043b8:	8ee50000 	lw	a1,0(s7)
670043bc:	26c42c64 	addiu	a0,s6,11364
670043c0:	00403021 	move	a2,v0
670043c4:	2667350c 	addiu	a3,s3,13580
670043c8:	240300ac 	li	v1,172
670043cc:	3c0f6701 	lui	t7,0x6701
670043d0:	25ee2330 	addiu	t6,t7,9008
670043d4:	afa30010 	sw	v1,16(sp)
670043d8:	0dc047e8 	jal	67011fa0 <printf>
670043dc:	afae0014 	sw	t6,20(sp)
670043e0:	0dc042c8 	jal	67010b20 <__errno>
670043e4:	00000000 	nop
670043e8:	0dc042bf 	jal	67010afc <getpid>
670043ec:	00409021 	move	s2,v0
670043f0:	8e450000 	lw	a1,0(s2)
670043f4:	3c0d6701 	lui	t5,0x6701
670043f8:	3c0c6701 	lui	t4,0x6701
670043fc:	3c0a6701 	lui	t2,0x6701
67004400:	240b005d 	li	t3,93
67004404:	2549230c 	addiu	t1,t2,8972
67004408:	25a42cf8 	addiu	a0,t5,11512
6700440c:	00403021 	move	a2,v0
67004410:	2587350c 	addiu	a3,t4,13580
67004414:	afab0010 	sw	t3,16(sp)
67004418:	0dc047e8 	jal	67011fa0 <printf>
6700441c:	afa90014 	sw	t1,20(sp)
67004420:	8fbf00e8 	lw	ra,232(sp)
67004424:	8fb700e4 	lw	s7,228(sp)
67004428:	8fb600e0 	lw	s6,224(sp)
6700442c:	8fb500dc 	lw	s5,220(sp)
67004430:	8fb400d8 	lw	s4,216(sp)
67004434:	8fb300d4 	lw	s3,212(sp)
67004438:	8fb200d0 	lw	s2,208(sp)
6700443c:	8fb100cc 	lw	s1,204(sp)
67004440:	8fb000c8 	lw	s0,200(sp)
67004444:	00001021 	move	v0,zero
67004448:	03e00008 	jr	ra
6700444c:	27bd00f0 	addiu	sp,sp,240
67004450:	247f3b70 	addiu	ra,v1,15216
67004454:	02602021 	move	a0,s3
67004458:	27a50018 	addiu	a1,sp,24
6700445c:	afbf0018 	sw	ra,24(sp)
67004460:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
67004464:	afa0001c 	sw	zero,28(sp)
67004468:	1000ff84 	b	6700427c <setting_list_menu_date_time_enter+0xd8>
6700446c:	ae02687c 	sw	v0,26748(s0)
67004470:	240407d0 	li	a0,2000
67004474:	25053ee8 	addiu	a1,t0,16104
67004478:	0dc0372b 	jal	6700dcac <set_timer>
6700447c:	00003021 	move	a2,zero
67004480:	8ea40058 	lw	a0,88(s5)
67004484:	3c156702 	lui	s5,0x6702
67004488:	1490ff64 	bne	a0,s0,6700421c <setting_list_menu_date_time_enter+0x78>
6700448c:	aea29290 	sw	v0,-28016(s5)
67004490:	3c066700 	lui	a2,0x6700
67004494:	24c5402c 	addiu	a1,a2,16428
67004498:	240407d0 	li	a0,2000
6700449c:	0dc0372b 	jal	6700dcac <set_timer>
670044a0:	00003021 	move	a2,zero
670044a4:	3c106702 	lui	s0,0x6702
670044a8:	1000ff5c 	b	6700421c <setting_list_menu_date_time_enter+0x78>
670044ac:	ae02928c 	sw	v0,-28020(s0)
670044b0:	02402821 	move	a1,s2
670044b4:	00402021 	move	a0,v0
670044b8:	0dc0367f 	jal	6700d9fc <menu_append_items>
670044bc:	02003021 	move	a2,s0
670044c0:	8ec49288 	lw	a0,-28024(s6)
670044c4:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
670044c8:	00002821 	move	a1,zero
670044cc:	1000ff50 	b	67004210 <setting_list_menu_date_time_enter+0x6c>
670044d0:	8eb00058 	lw	s0,88(s5)
670044d4:	0dc042c8 	jal	67010b20 <__errno>
670044d8:	00000000 	nop
670044dc:	0dc042bf 	jal	67010afc <getpid>
670044e0:	0040a021 	move	s4,v0
670044e4:	8e850000 	lw	a1,0(s4)
670044e8:	3c0e6701 	lui	t6,0x6701
670044ec:	3c0d6701 	lui	t5,0x6701
670044f0:	3c0b6701 	lui	t3,0x6701
670044f4:	240c00c4 	li	t4,196
670044f8:	256a2330 	addiu	t2,t3,9008
670044fc:	25c4357c 	addiu	a0,t6,13692
67004500:	00403021 	move	a2,v0
67004504:	25a7350c 	addiu	a3,t5,13580
67004508:	afac0010 	sw	t4,16(sp)
6700450c:	0dc047e8 	jal	67011fa0 <printf>
67004510:	afaa0014 	sw	t2,20(sp)
67004514:	1000ff49 	b	6700423c <setting_list_menu_date_time_enter+0x98>
67004518:	8fa300c0 	lw	v1,192(sp)
6700451c:	24070034 	li	a3,52
67004520:	7047a002 	mul	s4,v0,a3
67004524:	3c036702 	lui	v1,0x6702
67004528:	029d2821 	addu	a1,s4,sp
6700452c:	247f93d4 	addiu	ra,v1,-27692
67004530:	1000ff98 	b	67004394 <setting_list_menu_date_time_enter+0x1f0>
67004534:	acbf0040 	sw	ra,64(a1)
67004538:	240f0034 	li	t7,52
6700453c:	730f7002 	mul	t6,t8,t7
67004540:	3c0d6702 	lui	t5,0x6702
67004544:	01dd5821 	addu	t3,t6,sp
67004548:	25ac92b4 	addiu	t4,t5,-27980
6700454c:	1000ff8e 	b	67004388 <setting_list_menu_date_time_enter+0x1e4>
67004550:	ad6c0040 	sw	t4,64(t3)
67004554:	24060034 	li	a2,52
67004558:	71264002 	mul	t0,t1,a2
6700455c:	3c046702 	lui	a0,0x6702
67004560:	011d3821 	addu	a3,t0,sp
67004564:	248292f4 	addiu	v0,a0,-27916
67004568:	1000ff84 	b	6700437c <setting_list_menu_date_time_enter+0x1d8>
6700456c:	ace20040 	sw	v0,64(a3)
67004570:	0dc042c8 	jal	67010b20 <__errno>
67004574:	00000000 	nop
67004578:	0dc042bf 	jal	67010afc <getpid>
6700457c:	00408021 	move	s0,v0
67004580:	3c046701 	lui	a0,0x6701
67004584:	3c076701 	lui	a3,0x6701
67004588:	8e050000 	lw	a1,0(s0)
6700458c:	24842cbc 	addiu	a0,a0,11452
67004590:	00403021 	move	a2,v0
67004594:	24e7350c 	addiu	a3,a3,13580
67004598:	1000ff8c 	b	670043cc <setting_list_menu_date_time_enter+0x228>
6700459c:	24030087 	li	v1,135
670045a0:	0dc042c8 	jal	67010b20 <__errno>
670045a4:	00000000 	nop
670045a8:	0dc042bf 	jal	67010afc <getpid>
670045ac:	00408821 	move	s1,v0
670045b0:	3c066701 	lui	a2,0x6701
670045b4:	3c086701 	lui	t0,0x6701
670045b8:	8e250000 	lw	a1,0(s1)
670045bc:	24c435c4 	addiu	a0,a2,13764
670045c0:	2507350c 	addiu	a3,t0,13580
670045c4:	00403021 	move	a2,v0
670045c8:	1000ff80 	b	670043cc <setting_list_menu_date_time_enter+0x228>
670045cc:	2403008f 	li	v1,143

670045d0 <_time_adjust_widget_cb>:
670045d0:	27bdffa8 	addiu	sp,sp,-88
670045d4:	afbf0050 	sw	ra,80(sp)
670045d8:	afb1004c 	sw	s1,76(sp)
670045dc:	10a00008 	beqz	a1,67004600 <_time_adjust_widget_cb+0x30>
670045e0:	afb00048 	sw	s0,72(sp)
670045e4:	24020001 	li	v0,1
670045e8:	10a20038 	beq	a1,v0,670046cc <_time_adjust_widget_cb+0xfc>
670045ec:	8fbf0050 	lw	ra,80(sp)
670045f0:	8fb1004c 	lw	s1,76(sp)
670045f4:	8fb00048 	lw	s0,72(sp)
670045f8:	03e00008 	jr	ra
670045fc:	27bd0058 	addiu	sp,sp,88
67004600:	27a40010 	addiu	a0,sp,16
67004604:	27b00020 	addiu	s0,sp,32
67004608:	0dc036a5 	jal	6700da94 <adjust_get_setting_time>
6700460c:	27b10030 	addiu	s1,sp,48
67004610:	0dc00eb0 	jal	67003ac0 <_delete_time_adjust_widget>
67004614:	00000000 	nop
67004618:	02002021 	move	a0,s0
6700461c:	02202821 	move	a1,s1
67004620:	0dc0371f 	jal	6700dc7c <sys_get_rtc_drm_date_time>
67004624:	afa00018 	sw	zero,24(sp)
67004628:	27a40010 	addiu	a0,sp,16
6700462c:	0dc03716 	jal	6700dc58 <sys_set_rtc_date_time>
67004630:	00002821 	move	a1,zero
67004634:	02002021 	move	a0,s0
67004638:	0dc0371c 	jal	6700dc70 <sys_set_rtc_drm_date_time>
6700463c:	02202821 	move	a1,s1
67004640:	3c066701 	lui	a2,0x6701
67004644:	3c046702 	lui	a0,0x6702
67004648:	8fa70014 	lw	a3,20(sp)
6700464c:	8faa0018 	lw	t2,24(sp)
67004650:	8cc56880 	lw	a1,26752(a2)
67004654:	8fa60010 	lw	a2,16(sp)
67004658:	24899294 	addiu	t1,a0,-28012
6700465c:	3c086702 	lui	t0,0x6702
67004660:	2403000c 	li	v1,12
67004664:	ac869294 	sw	a2,-28012(a0)
67004668:	ad2a0008 	sw	t2,8(t1)
6700466c:	ad270004 	sw	a3,4(t1)
67004670:	10a3000d 	beq	a1,v1,670046a8 <_time_adjust_widget_cb+0xd8>
67004674:	250492b4 	addiu	a0,t0,-27980
67004678:	3c0f6701 	lui	t7,0x6701
6700467c:	25e5353c 	addiu	a1,t7,13628
67004680:	0dc04324 	jal	67010c90 <sprintf>
67004684:	00000000 	nop
67004688:	3c076702 	lui	a3,0x6702
6700468c:	0dc03688 	jal	6700da20 <menuview_paint>
67004690:	8ce49284 	lw	a0,-28028(a3)
67004694:	8fbf0050 	lw	ra,80(sp)
67004698:	8fb1004c 	lw	s1,76(sp)
6700469c:	8fb00048 	lw	s0,72(sp)
670046a0:	03e00008 	jr	ra
670046a4:	27bd0058 	addiu	sp,sp,88
670046a8:	28cb000d 	slti	t3,a2,13
670046ac:	5160000e 	beqzl	t3,670046e8 <_time_adjust_widget_cb+0x118>
670046b0:	3c056701 	lui	a1,0x6701
670046b4:	10c0000f 	beqz	a2,670046f4 <_time_adjust_widget_cb+0x124>
670046b8:	3c0c6701 	lui	t4,0x6701
670046bc:	10c50010 	beq	a2,a1,67004700 <_time_adjust_widget_cb+0x130>
670046c0:	3c0e6701 	lui	t6,0x6701
670046c4:	1000ffee 	b	67004680 <_time_adjust_widget_cb+0xb0>
670046c8:	25c53558 	addiu	a1,t6,13656
670046cc:	0dc00eb0 	jal	67003ac0 <_delete_time_adjust_widget>
670046d0:	00000000 	nop
670046d4:	8fbf0050 	lw	ra,80(sp)
670046d8:	8fb1004c 	lw	s1,76(sp)
670046dc:	8fb00048 	lw	s0,72(sp)
670046e0:	03e00008 	jr	ra
670046e4:	27bd0058 	addiu	sp,sp,88
670046e8:	24a53548 	addiu	a1,a1,13640
670046ec:	1000ffe4 	b	67004680 <_time_adjust_widget_cb+0xb0>
670046f0:	24c6fff4 	addiu	a2,a2,-12
670046f4:	25853558 	addiu	a1,t4,13656
670046f8:	1000ffe1 	b	67004680 <_time_adjust_widget_cb+0xb0>
670046fc:	2406000c 	li	a2,12
67004700:	3c0d6701 	lui	t5,0x6701
67004704:	25a53548 	addiu	a1,t5,13640
67004708:	1000ffdd 	b	67004680 <_time_adjust_widget_cb+0xb0>
6700470c:	2406000c 	li	a2,12

67004710 <_date_adjust_widget_cb>:
67004710:	27bdff98 	addiu	sp,sp,-104
67004714:	afb1005c 	sw	s1,92(sp)
67004718:	afb00058 	sw	s0,88(sp)
6700471c:	afbf0060 	sw	ra,96(sp)
67004720:	27a40018 	addiu	a0,sp,24
67004724:	27b00030 	addiu	s0,sp,48
67004728:	10a00008 	beqz	a1,6700474c <_date_adjust_widget_cb+0x3c>
6700472c:	27b10040 	addiu	s1,sp,64
67004730:	24020001 	li	v0,1
67004734:	10a2002e 	beq	a1,v0,670047f0 <_date_adjust_widget_cb+0xe0>
67004738:	8fbf0060 	lw	ra,96(sp)
6700473c:	8fb1005c 	lw	s1,92(sp)
67004740:	8fb00058 	lw	s0,88(sp)
67004744:	03e00008 	jr	ra
67004748:	27bd0068 	addiu	sp,sp,104
6700474c:	0dc036b7 	jal	6700dadc <adjust_get_setting_date>
67004750:	00000000 	nop
67004754:	0dc00ec6 	jal	67003b18 <_delete_date_adjust_widget>
67004758:	00000000 	nop
6700475c:	02002021 	move	a0,s0
67004760:	0dc0371f 	jal	6700dc7c <sys_get_rtc_drm_date_time>
67004764:	02202821 	move	a1,s1
67004768:	27a50018 	addiu	a1,sp,24
6700476c:	0dc03716 	jal	6700dc58 <sys_set_rtc_date_time>
67004770:	00002021 	move	a0,zero
67004774:	02002021 	move	a0,s0
67004778:	0dc0371c 	jal	6700dc70 <sys_set_rtc_drm_date_time>
6700477c:	02202821 	move	a1,s1
67004780:	8faa0018 	lw	t2,24(sp)
67004784:	8fab001c 	lw	t3,28(sp)
67004788:	8fac0020 	lw	t4,32(sp)
6700478c:	3c096702 	lui	t1,0x6702
67004790:	8fae0028 	lw	t6,40(sp)
67004794:	8fad0024 	lw	t5,36(sp)
67004798:	3c046702 	lui	a0,0x6702
6700479c:	3c056701 	lui	a1,0x6701
670047a0:	252892a0 	addiu	t0,t1,-28000
670047a4:	248492f4 	addiu	a0,a0,-27916
670047a8:	24a5352c 	addiu	a1,a1,13612
670047ac:	01403021 	move	a2,t2
670047b0:	01603821 	move	a3,t3
670047b4:	afac0010 	sw	t4,16(sp)
670047b8:	ad0e0010 	sw	t6,16(t0)
670047bc:	ad0d000c 	sw	t5,12(t0)
670047c0:	ad2a92a0 	sw	t2,-28000(t1)
670047c4:	ad0b0004 	sw	t3,4(t0)
670047c8:	0dc04324 	jal	67010c90 <sprintf>
670047cc:	ad0c0008 	sw	t4,8(t0)
670047d0:	3c036702 	lui	v1,0x6702
670047d4:	0dc03688 	jal	6700da20 <menuview_paint>
670047d8:	8c649284 	lw	a0,-28028(v1)
670047dc:	8fbf0060 	lw	ra,96(sp)
670047e0:	8fb1005c 	lw	s1,92(sp)
670047e4:	8fb00058 	lw	s0,88(sp)
670047e8:	03e00008 	jr	ra
670047ec:	27bd0068 	addiu	sp,sp,104
670047f0:	0dc00ec6 	jal	67003b18 <_delete_date_adjust_widget>
670047f4:	00000000 	nop
670047f8:	8fbf0060 	lw	ra,96(sp)
670047fc:	8fb1005c 	lw	s1,92(sp)
67004800:	8fb00058 	lw	s0,88(sp)
67004804:	03e00008 	jr	ra
67004808:	27bd0068 	addiu	sp,sp,104

6700480c <setting_list_menu_display_enter>:
6700480c:	27bdff50 	addiu	sp,sp,-176
67004810:	afb5009c 	sw	s5,156(sp)
67004814:	27b50020 	addiu	s5,sp,32
67004818:	afb40098 	sw	s4,152(sp)
6700481c:	afb30094 	sw	s3,148(sp)
67004820:	afa500b4 	sw	a1,180(sp)
67004824:	3c136702 	lui	s3,0x6702
67004828:	0080a021 	move	s4,a0
6700482c:	00002821 	move	a1,zero
67004830:	02a02021 	move	a0,s5
67004834:	24060068 	li	a2,104
67004838:	afbe00a8 	sw	s8,168(sp)
6700483c:	afbf00ac 	sw	ra,172(sp)
67004840:	afb700a4 	sw	s7,164(sp)
67004844:	afb600a0 	sw	s6,160(sp)
67004848:	afb20090 	sw	s2,144(sp)
6700484c:	afb1008c 	sw	s1,140(sp)
67004850:	afb00088 	sw	s0,136(sp)
67004854:	afa00018 	sw	zero,24(sp)
67004858:	0dc04748 	jal	67011d20 <memset>
6700485c:	afa0001c 	sw	zero,28(sp)
67004860:	8e639458 	lw	v1,-27560(s3)
67004864:	14600060 	bnez	v1,670049e8 <setting_list_menu_display_enter+0x1dc>
67004868:	0260f021 	move	s8,s3
6700486c:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
67004870:	00000000 	nop
67004874:	1040007c 	beqz	v0,67004a68 <setting_list_menu_display_enter+0x25c>
67004878:	00000000 	nop
6700487c:	3c05dfe8 	lui	a1,0xdfe8
67004880:	00402021 	move	a0,v0
67004884:	0dc036fc 	jal	6700dbf0 <get_scene_child>
67004888:	34a53d2d 	ori	a1,a1,0x3d2d
6700488c:	1040008a 	beqz	v0,67004ab8 <setting_list_menu_display_enter+0x2ac>
67004890:	00409021 	move	s2,v0
67004894:	3c166701 	lui	s6,0x6701
67004898:	26d05a14 	addiu	s0,s6,23060
6700489c:	02002021 	move	a0,s0
670048a0:	0dc00008 	jal	67000020 <setting_cfg_init>
670048a4:	24050002 	li	a1,2
670048a8:	02002021 	move	a0,s0
670048ac:	0dc000ee 	jal	670003b8 <setting_cfg_read_all>
670048b0:	24050002 	li	a1,2
670048b4:	8e0f0048 	lw	t7,72(s0)
670048b8:	3c176701 	lui	s7,0x6701
670048bc:	11e00068 	beqz	t7,67004a60 <setting_list_menu_display_enter+0x254>
670048c0:	26f66ac4 	addiu	s6,s7,27332
670048c4:	8e180098 	lw	t8,152(s0)
670048c8:	53000001 	beqzl	t8,670048d0 <setting_list_menu_display_enter+0xc4>
670048cc:	aec00038 	sw	zero,56(s6)
670048d0:	02002021 	move	a0,s0
670048d4:	0dc0005c 	jal	67000170 <setting_cfg_deinit>
670048d8:	24050002 	li	a1,2
670048dc:	02402021 	move	a0,s2
670048e0:	02c02821 	move	a1,s6
670048e4:	02a03021 	move	a2,s5
670048e8:	0dc02cb0 	jal	6700b2c0 <menu_load_item_resource>
670048ec:	24070002 	li	a3,2
670048f0:	8ed90018 	lw	t9,24(s6)
670048f4:	24120001 	li	s2,1
670048f8:	1332007b 	beq	t9,s2,67004ae8 <setting_list_menu_display_enter+0x2dc>
670048fc:	0040b821 	move	s7,v0
67004900:	8ed10038 	lw	s1,56(s6)
67004904:	12320086 	beq	s1,s2,67004b20 <setting_list_menu_display_enter+0x314>
67004908:	3c076701 	lui	a3,0x6701
6700490c:	0dc03664 	jal	6700d990 <menu_create>
67004910:	00000000 	nop
67004914:	1440002d 	bnez	v0,670049cc <setting_list_menu_display_enter+0x1c0>
67004918:	afc29458 	sw	v0,-27560(s8)
6700491c:	0dc042c8 	jal	67010b20 <__errno>
67004920:	3c146701 	lui	s4,0x6701
67004924:	0dc042bf 	jal	67010afc <getpid>
67004928:	0040a821 	move	s5,v0
6700492c:	3c136701 	lui	s3,0x6701
67004930:	8ea50000 	lw	a1,0(s5)
67004934:	26842c64 	addiu	a0,s4,11364
67004938:	00403021 	move	a2,v0
6700493c:	2667360c 	addiu	a3,s3,13836
67004940:	240300ae 	li	v1,174
67004944:	3c0e6701 	lui	t6,0x6701
67004948:	25cd235c 	addiu	t5,t6,9052
6700494c:	afa30010 	sw	v1,16(sp)
67004950:	0dc047e8 	jal	67011fa0 <printf>
67004954:	afad0014 	sw	t5,20(sp)
67004958:	0dc042c8 	jal	67010b20 <__errno>
6700495c:	00000000 	nop
67004960:	0dc042bf 	jal	67010afc <getpid>
67004964:	00409021 	move	s2,v0
67004968:	8e450000 	lw	a1,0(s2)
6700496c:	3c0c6701 	lui	t4,0x6701
67004970:	3c0b6701 	lui	t3,0x6701
67004974:	3c096701 	lui	t1,0x6701
67004978:	240a005f 	li	t2,95
6700497c:	2528233c 	addiu	t0,t1,9020
67004980:	25842cf8 	addiu	a0,t4,11512
67004984:	00403021 	move	a2,v0
67004988:	2567360c 	addiu	a3,t3,13836
6700498c:	afaa0010 	sw	t2,16(sp)
67004990:	0dc047e8 	jal	67011fa0 <printf>
67004994:	afa80014 	sw	t0,20(sp)
67004998:	8fbf00ac 	lw	ra,172(sp)
6700499c:	8fbe00a8 	lw	s8,168(sp)
670049a0:	8fb700a4 	lw	s7,164(sp)
670049a4:	8fb600a0 	lw	s6,160(sp)
670049a8:	8fb5009c 	lw	s5,156(sp)
670049ac:	8fb40098 	lw	s4,152(sp)
670049b0:	8fb30094 	lw	s3,148(sp)
670049b4:	8fb20090 	lw	s2,144(sp)
670049b8:	8fb1008c 	lw	s1,140(sp)
670049bc:	8fb00088 	lw	s0,136(sp)
670049c0:	00001021 	move	v0,zero
670049c4:	03e00008 	jr	ra
670049c8:	27bd00b0 	addiu	sp,sp,176
670049cc:	00402021 	move	a0,v0
670049d0:	02a02821 	move	a1,s5
670049d4:	0dc0367f 	jal	6700d9fc <menu_append_items>
670049d8:	02e03021 	move	a2,s7
670049dc:	8fc49458 	lw	a0,-27560(s8)
670049e0:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
670049e4:	00002821 	move	a1,zero
670049e8:	8e659458 	lw	a1,-27560(s3)
670049ec:	0dc0369a 	jal	6700da68 <menuview_set_menu>
670049f0:	02802021 	move	a0,s4
670049f4:	3c106701 	lui	s0,0x6701
670049f8:	02802021 	move	a0,s4
670049fc:	0dc0368e 	jal	6700da38 <menuview_load_style>
67004a00:	24050008 	li	a1,8
67004a04:	8e1768e4 	lw	s7,26852(s0)
67004a08:	241effff 	li	s8,-1
67004a0c:	12fe0022 	beq	s7,s8,67004a98 <setting_list_menu_display_enter+0x28c>
67004a10:	3c036700 	lui	v1,0x6700
67004a14:	8fa500b4 	lw	a1,180(sp)
67004a18:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
67004a1c:	02802021 	move	a0,s4
67004a20:	3c056702 	lui	a1,0x6702
67004a24:	3c046702 	lui	a0,0x6702
67004a28:	8ca29458 	lw	v0,-27560(a1)
67004a2c:	ac949454 	sw	s4,-27564(a0)
67004a30:	8fbf00ac 	lw	ra,172(sp)
67004a34:	8fbe00a8 	lw	s8,168(sp)
67004a38:	8fb700a4 	lw	s7,164(sp)
67004a3c:	8fb600a0 	lw	s6,160(sp)
67004a40:	8fb5009c 	lw	s5,156(sp)
67004a44:	8fb40098 	lw	s4,152(sp)
67004a48:	8fb30094 	lw	s3,148(sp)
67004a4c:	8fb20090 	lw	s2,144(sp)
67004a50:	8fb1008c 	lw	s1,140(sp)
67004a54:	8fb00088 	lw	s0,136(sp)
67004a58:	03e00008 	jr	ra
67004a5c:	27bd00b0 	addiu	sp,sp,176
67004a60:	1000ff98 	b	670048c4 <setting_list_menu_display_enter+0xb8>
67004a64:	aec00018 	sw	zero,24(s6)
67004a68:	0dc042c8 	jal	67010b20 <__errno>
67004a6c:	00000000 	nop
67004a70:	0dc042bf 	jal	67010afc <getpid>
67004a74:	00408021 	move	s0,v0
67004a78:	3c046701 	lui	a0,0x6701
67004a7c:	3c076701 	lui	a3,0x6701
67004a80:	8e050000 	lw	a1,0(s0)
67004a84:	24842cbc 	addiu	a0,a0,11452
67004a88:	00403021 	move	a2,v0
67004a8c:	24e7360c 	addiu	a3,a3,13836
67004a90:	1000ffac 	b	67004944 <setting_list_menu_display_enter+0x138>
67004a94:	2403008b 	li	v1,139
67004a98:	24764c30 	addiu	s6,v1,19504
67004a9c:	02802021 	move	a0,s4
67004aa0:	27a50018 	addiu	a1,sp,24
67004aa4:	afb60018 	sw	s6,24(sp)
67004aa8:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
67004aac:	afa0001c 	sw	zero,28(sp)
67004ab0:	1000ffd8 	b	67004a14 <setting_list_menu_display_enter+0x208>
67004ab4:	ae0268e4 	sw	v0,26852(s0)
67004ab8:	0dc042c8 	jal	67010b20 <__errno>
67004abc:	00000000 	nop
67004ac0:	0dc042bf 	jal	67010afc <getpid>
67004ac4:	00408821 	move	s1,v0
67004ac8:	3c066701 	lui	a2,0x6701
67004acc:	24c43628 	addiu	a0,a2,13864
67004ad0:	8e250000 	lw	a1,0(s1)
67004ad4:	00403021 	move	a2,v0
67004ad8:	3c026701 	lui	v0,0x6701
67004adc:	2447360c 	addiu	a3,v0,13836
67004ae0:	1000ff98 	b	67004944 <setting_list_menu_display_enter+0x138>
67004ae4:	24030093 	li	v1,147
67004ae8:	3c066702 	lui	a2,0x6702
67004aec:	3c026701 	lui	v0,0x6701
67004af0:	24d094a0 	addiu	s0,a2,-27488
67004af4:	3c056701 	lui	a1,0x6701
67004af8:	8c465fac 	lw	a2,24492(v0)
67004afc:	02002021 	move	a0,s0
67004b00:	0dc04324 	jal	67010c90 <sprintf>
67004b04:	24a5366c 	addiu	a1,a1,13932
67004b08:	8ec3001c 	lw	v1,28(s6)
67004b0c:	24040034 	li	a0,52
67004b10:	70643802 	mul	a3,v1,a0
67004b14:	00fdf821 	addu	ra,a3,sp
67004b18:	1000ff79 	b	67004900 <setting_list_menu_display_enter+0xf4>
67004b1c:	aff00040 	sw	s0,64(ra)
67004b20:	8ce65ffc 	lw	a2,24572(a3)
67004b24:	3c106701 	lui	s0,0x6701
67004b28:	260468e8 	addiu	a0,s0,26856
67004b2c:	0dc02d06 	jal	6700b418 <maps_find>
67004b30:	24050007 	li	a1,7
67004b34:	0002f900 	sll	ra,v0,0x4
67004b38:	03e2c021 	addu	t8,ra,v0
67004b3c:	3c196702 	lui	t9,0x6702
67004b40:	3c0f6701 	lui	t7,0x6701
67004b44:	2732945c 	addiu	s2,t9,-27556
67004b48:	00187080 	sll	t6,t8,0x2
67004b4c:	25ed68ec 	addiu	t5,t7,26860
67004b50:	3c0c6702 	lui	t4,0x6702
67004b54:	01cd2821 	addu	a1,t6,t5
67004b58:	02402021 	move	a0,s2
67004b5c:	24060040 	li	a2,64
67004b60:	0dc04632 	jal	670118c8 <strncpy>
67004b64:	ad82949c 	sw	v0,-27492(t4)
67004b68:	8ecb003c 	lw	t3,60(s6)
67004b6c:	240a0034 	li	t2,52
67004b70:	716a4802 	mul	t1,t3,t2
67004b74:	013d4021 	addu	t0,t1,sp
67004b78:	1000ff64 	b	6700490c <setting_list_menu_display_enter+0x100>
67004b7c:	ad120040 	sw	s2,64(t0)

67004b80 <_delete_backlight_adjust_widget>:
67004b80:	27bdffe8 	addiu	sp,sp,-24
67004b84:	afb00010 	sw	s0,16(sp)
67004b88:	afbf0014 	sw	ra,20(sp)
67004b8c:	3c106702 	lui	s0,0x6702
67004b90:	8e029b10 	lw	v0,-25840(s0)
67004b94:	8c430018 	lw	v1,24(v0)
67004b98:	14600006 	bnez	v1,67004bb4 <_delete_backlight_adjust_widget+0x34>
67004b9c:	00602021 	move	a0,v1
67004ba0:	8fbf0014 	lw	ra,20(sp)
67004ba4:	8fb00010 	lw	s0,16(sp)
67004ba8:	24020001 	li	v0,1
67004bac:	03e00008 	jr	ra
67004bb0:	27bd0018 	addiu	sp,sp,24
67004bb4:	0dc0363a 	jal	6700d8e8 <adjust_delete>
67004bb8:	00000000 	nop
67004bbc:	8e049b10 	lw	a0,-25840(s0)
67004bc0:	8fbf0014 	lw	ra,20(sp)
67004bc4:	8fb00010 	lw	s0,16(sp)
67004bc8:	24020001 	li	v0,1
67004bcc:	27bd0018 	addiu	sp,sp,24
67004bd0:	03e00008 	jr	ra
67004bd4:	ac800018 	sw	zero,24(a0)

67004bd8 <_delete_brightness_adjust_widget>:
67004bd8:	27bdffe8 	addiu	sp,sp,-24
67004bdc:	afb00010 	sw	s0,16(sp)
67004be0:	afbf0014 	sw	ra,20(sp)
67004be4:	3c106702 	lui	s0,0x6702
67004be8:	8e029b10 	lw	v0,-25840(s0)
67004bec:	8c430018 	lw	v1,24(v0)
67004bf0:	14600006 	bnez	v1,67004c0c <_delete_brightness_adjust_widget+0x34>
67004bf4:	00602021 	move	a0,v1
67004bf8:	8fbf0014 	lw	ra,20(sp)
67004bfc:	8fb00010 	lw	s0,16(sp)
67004c00:	24020001 	li	v0,1
67004c04:	03e00008 	jr	ra
67004c08:	27bd0018 	addiu	sp,sp,24
67004c0c:	0dc0363a 	jal	6700d8e8 <adjust_delete>
67004c10:	00000000 	nop
67004c14:	8e049b10 	lw	a0,-25840(s0)
67004c18:	8fbf0014 	lw	ra,20(sp)
67004c1c:	8fb00010 	lw	s0,16(sp)
67004c20:	24020001 	li	v0,1
67004c24:	27bd0018 	addiu	sp,sp,24
67004c28:	03e00008 	jr	ra
67004c2c:	ac800018 	sw	zero,24(a0)

67004c30 <_menu_deinit>:
67004c30:	27bdffe0 	addiu	sp,sp,-32
67004c34:	afb20018 	sw	s2,24(sp)
67004c38:	afb10014 	sw	s1,20(sp)
67004c3c:	afb00010 	sw	s0,16(sp)
67004c40:	afbf001c 	sw	ra,28(sp)
67004c44:	3c106702 	lui	s0,0x6702
67004c48:	8e029458 	lw	v0,-27560(s0)
67004c4c:	3c126701 	lui	s2,0x6701
67004c50:	2411ffff 	li	s1,-1
67004c54:	00402021 	move	a0,v0
67004c58:	14400008 	bnez	v0,67004c7c <_menu_deinit+0x4c>
67004c5c:	00001821 	move	v1,zero
67004c60:	8fbf001c 	lw	ra,28(sp)
67004c64:	8fb20018 	lw	s2,24(sp)
67004c68:	8fb10014 	lw	s1,20(sp)
67004c6c:	8fb00010 	lw	s0,16(sp)
67004c70:	00601021 	move	v0,v1
67004c74:	03e00008 	jr	ra
67004c78:	27bd0020 	addiu	sp,sp,32
67004c7c:	0dc03667 	jal	6700d99c <menu_delete>
67004c80:	00000000 	nop
67004c84:	8e4368e4 	lw	v1,26852(s2)
67004c88:	ae009458 	sw	zero,-27560(s0)
67004c8c:	10710004 	beq	v1,s1,67004ca0 <_menu_deinit+0x70>
67004c90:	00602021 	move	a0,v1
67004c94:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
67004c98:	00000000 	nop
67004c9c:	ae5168e4 	sw	s1,26852(s2)
67004ca0:	3c046702 	lui	a0,0x6702
67004ca4:	0dc012f6 	jal	67004bd8 <_delete_brightness_adjust_widget>
67004ca8:	ac809454 	sw	zero,-27564(a0)
67004cac:	0dc012e0 	jal	67004b80 <_delete_backlight_adjust_widget>
67004cb0:	00000000 	nop
67004cb4:	24030001 	li	v1,1
67004cb8:	8fbf001c 	lw	ra,28(sp)
67004cbc:	8fb20018 	lw	s2,24(sp)
67004cc0:	8fb10014 	lw	s1,20(sp)
67004cc4:	8fb00010 	lw	s0,16(sp)
67004cc8:	00601021 	move	v0,v1
67004ccc:	03e00008 	jr	ra
67004cd0:	27bd0020 	addiu	sp,sp,32

67004cd4 <_menu_return>:
67004cd4:	27bdffe8 	addiu	sp,sp,-24
67004cd8:	afb00010 	sw	s0,16(sp)
67004cdc:	afbf0014 	sw	ra,20(sp)
67004ce0:	0dc0130c 	jal	67004c30 <_menu_deinit>
67004ce4:	00808021 	move	s0,a0
67004ce8:	02002021 	move	a0,s0
67004cec:	8fbf0014 	lw	ra,20(sp)
67004cf0:	8fb00010 	lw	s0,16(sp)
67004cf4:	24050001 	li	a1,1
67004cf8:	09c01e47 	j	6700791c <setting_list_menu_main_enter>
67004cfc:	27bd0018 	addiu	sp,sp,24

67004d00 <_backlight_cb>:
67004d00:	27bdfeb8 	addiu	sp,sp,-328
67004d04:	24020002 	li	v0,2
67004d08:	afbf0140 	sw	ra,320(sp)
67004d0c:	afb1013c 	sw	s1,316(sp)
67004d10:	10a20008 	beq	a1,v0,67004d34 <_backlight_cb+0x34>
67004d14:	afb00138 	sw	s0,312(sp)
67004d18:	24030003 	li	v1,3
67004d1c:	10a30040 	beq	a1,v1,67004e20 <_backlight_cb+0x120>
67004d20:	8fbf0140 	lw	ra,320(sp)
67004d24:	8fb1013c 	lw	s1,316(sp)
67004d28:	8fb00138 	lw	s0,312(sp)
67004d2c:	03e00008 	jr	ra
67004d30:	27bd0148 	addiu	sp,sp,328
67004d34:	27b00018 	addiu	s0,sp,24
67004d38:	02002021 	move	a0,s0
67004d3c:	00002821 	move	a1,zero
67004d40:	0dc04748 	jal	67011d20 <memset>
67004d44:	24060120 	li	a2,288
67004d48:	3c056702 	lui	a1,0x6702
67004d4c:	3c066701 	lui	a2,0x6701
67004d50:	8ca49458 	lw	a0,-27560(a1)
67004d54:	0dc03676 	jal	6700d9d8 <menu_get_item>
67004d58:	8cc56b00 	lw	a1,27392(a2)
67004d5c:	10400003 	beqz	v0,67004d6c <_backlight_cb+0x6c>
67004d60:	3c0a6702 	lui	t2,0x6702
67004d64:	8c440010 	lw	a0,16(v0)
67004d68:	afa40018 	sw	a0,24(sp)
67004d6c:	8d49949c 	lw	t1,-27492(t2)
67004d70:	24030006 	li	v1,6
67004d74:	24080001 	li	t0,1
67004d78:	3c076701 	lui	a3,0x6701
67004d7c:	afa30128 	sw	v1,296(sp)
67004d80:	afa90130 	sw	t1,304(sp)
67004d84:	afa80134 	sw	t0,308(sp)
67004d88:	afa0012c 	sw	zero,300(sp)
67004d8c:	24e268ec 	addiu	v0,a3,26860
67004d90:	02002021 	move	a0,s0
67004d94:	2463ffff 	addiu	v1,v1,-1
67004d98:	ac8200d0 	sw	v0,208(a0)
67004d9c:	24840004 	addiu	a0,a0,4
67004da0:	0461fffc 	bgez	v1,67004d94 <_backlight_cb+0x94>
67004da4:	24420044 	addiu	v0,v0,68
67004da8:	3c106702 	lui	s0,0x6702
67004dac:	3c0c6700 	lui	t4,0x6700
67004db0:	8e119b10 	lw	s1,-25840(s0)
67004db4:	27a40018 	addiu	a0,sp,24
67004db8:	2586511c 	addiu	a2,t4,20764
67004dbc:	0dc03634 	jal	6700d8d0 <adjust_create>
67004dc0:	00002821 	move	a1,zero
67004dc4:	8e0b9b10 	lw	t3,-25840(s0)
67004dc8:	ae220018 	sw	v0,24(s1)
67004dcc:	8d640018 	lw	a0,24(t3)
67004dd0:	1480001a 	bnez	a0,67004e3c <_backlight_cb+0x13c>
67004dd4:	00000000 	nop
67004dd8:	0dc042c8 	jal	67010b20 <__errno>
67004ddc:	00000000 	nop
67004de0:	0dc042bf 	jal	67010afc <getpid>
67004de4:	00408821 	move	s1,v0
67004de8:	8e250000 	lw	a1,0(s1)
67004dec:	3c196701 	lui	t9,0x6701
67004df0:	3c186701 	lui	t8,0x6701
67004df4:	3c0e6701 	lui	t6,0x6701
67004df8:	240f0194 	li	t7,404
67004dfc:	25cd2368 	addiu	t5,t6,9064
67004e00:	27242ed4 	addiu	a0,t9,11988
67004e04:	00403021 	move	a2,v0
67004e08:	2707360c 	addiu	a3,t8,13836
67004e0c:	afaf0010 	sw	t7,16(sp)
67004e10:	0dc047e8 	jal	67011fa0 <printf>
67004e14:	afad0014 	sw	t5,20(sp)
67004e18:	1000ffc2 	b	67004d24 <_backlight_cb+0x24>
67004e1c:	8fbf0140 	lw	ra,320(sp)
67004e20:	0dc01335 	jal	67004cd4 <_menu_return>
67004e24:	00000000 	nop
67004e28:	8fbf0140 	lw	ra,320(sp)
67004e2c:	8fb1013c 	lw	s1,316(sp)
67004e30:	8fb00138 	lw	s0,312(sp)
67004e34:	03e00008 	jr	ra
67004e38:	27bd0148 	addiu	sp,sp,328
67004e3c:	0dc03658 	jal	6700d960 <adjust_paint>
67004e40:	00000000 	nop
67004e44:	1000ffb7 	b	67004d24 <_backlight_cb+0x24>
67004e48:	8fbf0140 	lw	ra,320(sp)

67004e4c <_brightness_cb>:
67004e4c:	27bdfeb8 	addiu	sp,sp,-328
67004e50:	00a01821 	move	v1,a1
67004e54:	24020002 	li	v0,2
67004e58:	afb1013c 	sw	s1,316(sp)
67004e5c:	afb00138 	sw	s0,312(sp)
67004e60:	afbf0140 	sw	ra,320(sp)
67004e64:	27b00018 	addiu	s0,sp,24
67004e68:	3c116702 	lui	s1,0x6702
67004e6c:	24060120 	li	a2,288
67004e70:	10620008 	beq	v1,v0,67004e94 <_brightness_cb+0x48>
67004e74:	00002821 	move	a1,zero
67004e78:	24050003 	li	a1,3
67004e7c:	10650035 	beq	v1,a1,67004f54 <_brightness_cb+0x108>
67004e80:	8fbf0140 	lw	ra,320(sp)
67004e84:	8fb1013c 	lw	s1,316(sp)
67004e88:	8fb00138 	lw	s0,312(sp)
67004e8c:	03e00008 	jr	ra
67004e90:	27bd0148 	addiu	sp,sp,328
67004e94:	0dc04748 	jal	67011d20 <memset>
67004e98:	02002021 	move	a0,s0
67004e9c:	3c076702 	lui	a3,0x6702
67004ea0:	3c036701 	lui	v1,0x6701
67004ea4:	8ce49458 	lw	a0,-27560(a3)
67004ea8:	0dc03676 	jal	6700d9d8 <menu_get_item>
67004eac:	8c656ae0 	lw	a1,27360(v1)
67004eb0:	3c046701 	lui	a0,0x6701
67004eb4:	3c066700 	lui	a2,0x6700
67004eb8:	8c875fac 	lw	a3,24492(a0)
67004ebc:	24c64f80 	addiu	a2,a2,20352
67004ec0:	02002021 	move	a0,s0
67004ec4:	00002821 	move	a1,zero
67004ec8:	24080001 	li	t0,1
67004ecc:	10400003 	beqz	v0,67004edc <_brightness_cb+0x90>
67004ed0:	8e309b10 	lw	s0,-25840(s1)
67004ed4:	8c490010 	lw	t1,16(v0)
67004ed8:	afa90018 	sw	t1,24(sp)
67004edc:	3c0c6702 	lui	t4,0x6702
67004ee0:	240b0005 	li	t3,5
67004ee4:	afa80134 	sw	t0,308(sp)
67004ee8:	afa8012c 	sw	t0,300(sp)
67004eec:	ad8794e0 	sw	a3,-27424(t4)
67004ef0:	afab0128 	sw	t3,296(sp)
67004ef4:	0dc03634 	jal	6700d8d0 <adjust_create>
67004ef8:	afa70130 	sw	a3,304(sp)
67004efc:	8e2a9b10 	lw	t2,-25840(s1)
67004f00:	ae020018 	sw	v0,24(s0)
67004f04:	8d480018 	lw	t0,24(t2)
67004f08:	15000019 	bnez	t0,67004f70 <_brightness_cb+0x124>
67004f0c:	01002021 	move	a0,t0
67004f10:	0dc042c8 	jal	67010b20 <__errno>
67004f14:	3c116701 	lui	s1,0x6701
67004f18:	0dc042bf 	jal	67010afc <getpid>
67004f1c:	00408021 	move	s0,v0
67004f20:	8e050000 	lw	a1,0(s0)
67004f24:	3c0e6701 	lui	t6,0x6701
67004f28:	3c106701 	lui	s0,0x6701
67004f2c:	240f0130 	li	t7,304
67004f30:	25cd2388 	addiu	t5,t6,9096
67004f34:	26242ed4 	addiu	a0,s1,11988
67004f38:	00403021 	move	a2,v0
67004f3c:	2607360c 	addiu	a3,s0,13836
67004f40:	afaf0010 	sw	t7,16(sp)
67004f44:	0dc047e8 	jal	67011fa0 <printf>
67004f48:	afad0014 	sw	t5,20(sp)
67004f4c:	1000ffcd 	b	67004e84 <_brightness_cb+0x38>
67004f50:	8fbf0140 	lw	ra,320(sp)
67004f54:	0dc01335 	jal	67004cd4 <_menu_return>
67004f58:	00000000 	nop
67004f5c:	8fbf0140 	lw	ra,320(sp)
67004f60:	8fb1013c 	lw	s1,316(sp)
67004f64:	8fb00138 	lw	s0,312(sp)
67004f68:	03e00008 	jr	ra
67004f6c:	27bd0148 	addiu	sp,sp,328
67004f70:	0dc03658 	jal	6700d960 <adjust_paint>
67004f74:	00000000 	nop
67004f78:	1000ffc2 	b	67004e84 <_brightness_cb+0x38>
67004f7c:	8fbf0140 	lw	ra,320(sp)

67004f80 <_brightness_adjust_widget_cb>:
67004f80:	27bdffd8 	addiu	sp,sp,-40
67004f84:	24020001 	li	v0,1
67004f88:	afbf0024 	sw	ra,36(sp)
67004f8c:	10a20020 	beq	a1,v0,67005010 <_brightness_adjust_widget_cb+0x90>
67004f90:	afb00020 	sw	s0,32(sp)
67004f94:	10a00044 	beqz	a1,670050a8 <_brightness_adjust_widget_cb+0x128>
67004f98:	24a4fffc 	addiu	a0,a1,-4
67004f9c:	2c830002 	sltiu	v1,a0,2
67004fa0:	10600018 	beqz	v1,67005004 <_brightness_adjust_widget_cb+0x84>
67004fa4:	8fbf0024 	lw	ra,36(sp)
67004fa8:	0dc03670 	jal	6700d9c0 <adjust_get_current_val>
67004fac:	27a40018 	addiu	a0,sp,24
67004fb0:	3c076701 	lui	a3,0x6701
67004fb4:	8fa20018 	lw	v0,24(sp)
67004fb8:	24e55ec4 	addiu	a1,a3,24260
67004fbc:	24030001 	li	v1,1
67004fc0:	3c046701 	lui	a0,0x6701
67004fc4:	aca300ec 	sw	v1,236(a1)
67004fc8:	24845f64 	addiu	a0,a0,24420
67004fcc:	0dc0011e 	jal	67000478 <setting_cfg_write>
67004fd0:	aca200e8 	sw	v0,232(a1)
67004fd4:	3c1f6702 	lui	ra,0x6702
67004fd8:	3c196701 	lui	t9,0x6701
67004fdc:	8fa60018 	lw	a2,24(sp)
67004fe0:	27e494a0 	addiu	a0,ra,-27488
67004fe4:	0dc04324 	jal	67010c90 <sprintf>
67004fe8:	2725366c 	addiu	a1,t9,13932
67004fec:	0dc03713 	jal	6700dc4c <sys_set_lcd_backlight>
67004ff0:	8fa40018 	lw	a0,24(sp)
67004ff4:	0dc047db 	jal	67011f6c <sync_config>
67004ff8:	00000000 	nop
67004ffc:	04400033 	bltz	v0,670050cc <_brightness_adjust_widget_cb+0x14c>
67005000:	8fbf0024 	lw	ra,36(sp)
67005004:	8fb00020 	lw	s0,32(sp)
67005008:	03e00008 	jr	ra
6700500c:	27bd0028 	addiu	sp,sp,40
67005010:	3c0c6702 	lui	t4,0x6702
67005014:	8d8894e0 	lw	t0,-27424(t4)
67005018:	3c0b6701 	lui	t3,0x6701
6700501c:	25695ec4 	addiu	t1,t3,24260
67005020:	3c0a6701 	lui	t2,0x6701
67005024:	25445f64 	addiu	a0,t2,24420
67005028:	ad2500ec 	sw	a1,236(t1)
6700502c:	ad2800e8 	sw	t0,232(t1)
67005030:	0dc0011e 	jal	67000478 <setting_cfg_write>
67005034:	afa80018 	sw	t0,24(sp)
67005038:	3c076702 	lui	a3,0x6702
6700503c:	8fa60018 	lw	a2,24(sp)
67005040:	3c056701 	lui	a1,0x6701
67005044:	24e494a0 	addiu	a0,a3,-27488
67005048:	0dc04324 	jal	67010c90 <sprintf>
6700504c:	24a5366c 	addiu	a1,a1,13932
67005050:	0dc03713 	jal	6700dc4c <sys_set_lcd_backlight>
67005054:	8fa40018 	lw	a0,24(sp)
67005058:	0dc047db 	jal	67011f6c <sync_config>
6700505c:	00000000 	nop
67005060:	04410011 	bgez	v0,670050a8 <_brightness_adjust_widget_cb+0x128>
67005064:	00000000 	nop
67005068:	0dc042c8 	jal	67010b20 <__errno>
6700506c:	00000000 	nop
67005070:	0dc042bf 	jal	67010afc <getpid>
67005074:	00408021 	move	s0,v0
67005078:	8e050000 	lw	a1,0(s0)
6700507c:	3c066701 	lui	a2,0x6701
67005080:	3c106701 	lui	s0,0x6701
67005084:	3c0e6701 	lui	t6,0x6701
67005088:	24c42da0 	addiu	a0,a2,11680
6700508c:	240f015a 	li	t7,346
67005090:	25cd23ac 	addiu	t5,t6,9132
67005094:	00403021 	move	a2,v0
67005098:	2607360c 	addiu	a3,s0,13836
6700509c:	afaf0010 	sw	t7,16(sp)
670050a0:	0dc047e8 	jal	67011fa0 <printf>
670050a4:	afad0014 	sw	t5,20(sp)
670050a8:	0dc012f6 	jal	67004bd8 <_delete_brightness_adjust_widget>
670050ac:	00000000 	nop
670050b0:	3c186702 	lui	t8,0x6702
670050b4:	0dc03688 	jal	6700da20 <menuview_paint>
670050b8:	8f049454 	lw	a0,-27564(t8)
670050bc:	8fbf0024 	lw	ra,36(sp)
670050c0:	8fb00020 	lw	s0,32(sp)
670050c4:	03e00008 	jr	ra
670050c8:	27bd0028 	addiu	sp,sp,40
670050cc:	0dc042c8 	jal	67010b20 <__errno>
670050d0:	00000000 	nop
670050d4:	0dc042bf 	jal	67010afc <getpid>
670050d8:	00408021 	move	s0,v0
670050dc:	8e050000 	lw	a1,0(s0)
670050e0:	3c0c6701 	lui	t4,0x6701
670050e4:	3c0b6701 	lui	t3,0x6701
670050e8:	3c096701 	lui	t1,0x6701
670050ec:	240a016e 	li	t2,366
670050f0:	252823ac 	addiu	t0,t1,9132
670050f4:	25842da0 	addiu	a0,t4,11680
670050f8:	00403021 	move	a2,v0
670050fc:	2567360c 	addiu	a3,t3,13836
67005100:	afaa0010 	sw	t2,16(sp)
67005104:	0dc047e8 	jal	67011fa0 <printf>
67005108:	afa80014 	sw	t0,20(sp)
6700510c:	8fbf0024 	lw	ra,36(sp)
67005110:	8fb00020 	lw	s0,32(sp)
67005114:	03e00008 	jr	ra
67005118:	27bd0028 	addiu	sp,sp,40

6700511c <_backlight_adjust_widget_cb>:
6700511c:	27bdffe0 	addiu	sp,sp,-32
67005120:	afbf001c 	sw	ra,28(sp)
67005124:	afb00018 	sw	s0,24(sp)
67005128:	10a00007 	beqz	a1,67005148 <_backlight_adjust_widget_cb+0x2c>
6700512c:	27a40010 	addiu	a0,sp,16
67005130:	24020001 	li	v0,1
67005134:	10a2002a 	beq	a1,v0,670051e0 <_backlight_adjust_widget_cb+0xc4>
67005138:	8fbf001c 	lw	ra,28(sp)
6700513c:	8fb00018 	lw	s0,24(sp)
67005140:	03e00008 	jr	ra
67005144:	27bd0020 	addiu	sp,sp,32
67005148:	0dc03670 	jal	6700d9c0 <adjust_get_current_val>
6700514c:	00000000 	nop
67005150:	8fa70010 	lw	a3,16(sp)
67005154:	3c186701 	lui	t8,0x6701
67005158:	0007f900 	sll	ra,a3,0x4
6700515c:	03e7c821 	addu	t9,ra,a3
67005160:	00196080 	sll	t4,t9,0x2
67005164:	270f68e8 	addiu	t7,t8,26856
67005168:	018f7021 	addu	t6,t4,t7
6700516c:	8dc80000 	lw	t0,0(t6)
67005170:	3c0d6701 	lui	t5,0x6701
67005174:	3c0a6701 	lui	t2,0x6701
67005178:	25505ec4 	addiu	s0,t2,24260
6700517c:	25ab68ec 	addiu	t3,t5,26860
67005180:	3c066702 	lui	a2,0x6702
67005184:	018b2821 	addu	a1,t4,t3
67005188:	3c096702 	lui	t1,0x6702
6700518c:	ae080138 	sw	t0,312(s0)
67005190:	24c4945c 	addiu	a0,a2,-27556
67005194:	24060040 	li	a2,64
67005198:	0dc04632 	jal	670118c8 <strncpy>
6700519c:	ad27949c 	sw	a3,-27492(t1)
670051a0:	24050001 	li	a1,1
670051a4:	3c046701 	lui	a0,0x6701
670051a8:	ae05013c 	sw	a1,316(s0)
670051ac:	0dc0011e 	jal	67000478 <setting_cfg_write>
670051b0:	24845fb4 	addiu	a0,a0,24500
670051b4:	0dc012e0 	jal	67004b80 <_delete_backlight_adjust_widget>
670051b8:	00000000 	nop
670051bc:	3c036702 	lui	v1,0x6702
670051c0:	0dc03688 	jal	6700da20 <menuview_paint>
670051c4:	8c649454 	lw	a0,-27564(v1)
670051c8:	0dc0370a 	jal	6700dc28 <sys_set_screensaver_idle_time>
670051cc:	8e040138 	lw	a0,312(s0)
670051d0:	8fbf001c 	lw	ra,28(sp)
670051d4:	8fb00018 	lw	s0,24(sp)
670051d8:	03e00008 	jr	ra
670051dc:	27bd0020 	addiu	sp,sp,32
670051e0:	0dc012e0 	jal	67004b80 <_delete_backlight_adjust_widget>
670051e4:	00000000 	nop
670051e8:	8fbf001c 	lw	ra,28(sp)
670051ec:	8fb00018 	lw	s0,24(sp)
670051f0:	03e00008 	jr	ra
670051f4:	27bd0020 	addiu	sp,sp,32

670051f8 <_menu_deinit>:
670051f8:	27bdffe0 	addiu	sp,sp,-32
670051fc:	afb00010 	sw	s0,16(sp)
67005200:	afbf001c 	sw	ra,28(sp)
67005204:	afb20018 	sw	s2,24(sp)
67005208:	afb10014 	sw	s1,20(sp)
6700520c:	3c106702 	lui	s0,0x6702
67005210:	8e049564 	lw	a0,-27292(s0)
67005214:	14800007 	bnez	a0,67005234 <_menu_deinit+0x3c>
67005218:	00001021 	move	v0,zero
6700521c:	8fbf001c 	lw	ra,28(sp)
67005220:	8fb20018 	lw	s2,24(sp)
67005224:	8fb10014 	lw	s1,20(sp)
67005228:	8fb00010 	lw	s0,16(sp)
6700522c:	03e00008 	jr	ra
67005230:	27bd0020 	addiu	sp,sp,32
67005234:	0dc03667 	jal	6700d99c <menu_delete>
67005238:	3c126702 	lui	s2,0x6702
6700523c:	8e51956c 	lw	s1,-27284(s2)
67005240:	10000006 	b	6700525c <_menu_deinit+0x64>
67005244:	ae009564 	sw	zero,-27292(s0)
67005248:	02208021 	move	s0,s1
6700524c:	0dc047ee 	jal	67011fb8 <free>
67005250:	8e310008 	lw	s1,8(s1)
67005254:	0dc047ee 	jal	67011fb8 <free>
67005258:	02002021 	move	a0,s0
6700525c:	5620fffa 	bnezl	s1,67005248 <_menu_deinit+0x50>
67005260:	8e240004 	lw	a0,4(s1)
67005264:	3c116701 	lui	s1,0x6701
67005268:	8e246b04 	lw	a0,27396(s1)
6700526c:	2410ffff 	li	s0,-1
67005270:	10900004 	beq	a0,s0,67005284 <_menu_deinit+0x8c>
67005274:	ae40956c 	sw	zero,-27284(s2)
67005278:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
6700527c:	00000000 	nop
67005280:	ae306b04 	sw	s0,27396(s1)
67005284:	8fbf001c 	lw	ra,28(sp)
67005288:	8fb20018 	lw	s2,24(sp)
6700528c:	8fb10014 	lw	s1,20(sp)
67005290:	8fb00010 	lw	s0,16(sp)
67005294:	24020001 	li	v0,1
67005298:	03e00008 	jr	ra
6700529c:	27bd0020 	addiu	sp,sp,32

670052a0 <_item_cb>:
670052a0:	27bdf7c0 	addiu	sp,sp,-2112
670052a4:	afb3082c 	sw	s3,2092(sp)
670052a8:	afb10824 	sw	s1,2084(sp)
670052ac:	afb00820 	sw	s0,2080(sp)
670052b0:	24060408 	li	a2,1032
670052b4:	00809821 	move	s3,a0
670052b8:	00a08021 	move	s0,a1
670052bc:	27a40018 	addiu	a0,sp,24
670052c0:	00002821 	move	a1,zero
670052c4:	27b10420 	addiu	s1,sp,1056
670052c8:	afbf0838 	sw	ra,2104(sp)
670052cc:	afb50834 	sw	s5,2100(sp)
670052d0:	afb40830 	sw	s4,2096(sp)
670052d4:	0dc04748 	jal	67011d20 <memset>
670052d8:	afb20828 	sw	s2,2088(sp)
670052dc:	02202021 	move	a0,s1
670052e0:	00002821 	move	a1,zero
670052e4:	0dc04748 	jal	67011d20 <memset>
670052e8:	24060400 	li	a2,1024
670052ec:	24030002 	li	v1,2
670052f0:	1203000c 	beq	s0,v1,67005324 <_item_cb+0x84>
670052f4:	24020003 	li	v0,3
670052f8:	12020056 	beq	s0,v0,67005454 <_item_cb+0x1b4>
670052fc:	00000000 	nop
67005300:	8fbf0838 	lw	ra,2104(sp)
67005304:	8fb50834 	lw	s5,2100(sp)
67005308:	8fb40830 	lw	s4,2096(sp)
6700530c:	8fb3082c 	lw	s3,2092(sp)
67005310:	8fb20828 	lw	s2,2088(sp)
67005314:	8fb10824 	lw	s1,2084(sp)
67005318:	8fb00820 	lw	s0,2080(sp)
6700531c:	03e00008 	jr	ra
67005320:	27bd0840 	addiu	sp,sp,2112
67005324:	0dc0369d 	jal	6700da74 <menuview_get_menu>
67005328:	02602021 	move	a0,s3
6700532c:	3c156702 	lui	s5,0x6702
67005330:	8c450004 	lw	a1,4(v0)
67005334:	8ea49568 	lw	a0,-27288(s5)
67005338:	10a4fff1 	beq	a1,a0,67005300 <_item_cb+0x60>
6700533c:	00409021 	move	s2,v0
67005340:	0dc03673 	jal	6700d9cc <menu_get_cur_item>
67005344:	00402021 	move	a0,v0
67005348:	1040ffed 	beqz	v0,67005300 <_item_cb+0x60>
6700534c:	0040a021 	move	s4,v0
67005350:	8e460004 	lw	a2,4(s2)
67005354:	18c0004d 	blez	a2,6700548c <_item_cb+0x1ec>
67005358:	3c036701 	lui	v1,0x6701
6700535c:	24040001 	li	a0,1
67005360:	0dc03740 	jal	6700dd00 <sys_get_media_dir>
67005364:	2405000f 	li	a1,15
67005368:	3c086701 	lui	t0,0x6701
6700536c:	8e87001c 	lw	a3,28(s4)
67005370:	25053670 	addiu	a1,t0,13936
67005374:	02202021 	move	a0,s1
67005378:	0dc04324 	jal	67010c90 <sprintf>
6700537c:	00403021 	move	a2,v0
67005380:	02202021 	move	a0,s1
67005384:	0dc047ab 	jal	67011eac <gui_create_font>
67005388:	24050010 	li	a1,16
6700538c:	0440004b 	bltz	v0,670054bc <_item_cb+0x21c>
67005390:	00000000 	nop
67005394:	0dc047ae 	jal	67011eb8 <gui_destroy_font>
67005398:	00402021 	move	a0,v0
6700539c:	3c0f6701 	lui	t7,0x6701
670053a0:	25f15ec4 	addiu	s1,t7,24260
670053a4:	8e2404a4 	lw	a0,1188(s1)
670053a8:	8e85001c 	lw	a1,28(s4)
670053ac:	0dc04632 	jal	670118c8 <strncpy>
670053b0:	24060200 	li	a2,512
670053b4:	240e0001 	li	t6,1
670053b8:	3c0d6702 	lui	t5,0x6702
670053bc:	8e85001c 	lw	a1,28(s4)
670053c0:	ae2e0458 	sw	t6,1112(s1)
670053c4:	25a494e4 	addiu	a0,t5,-27420
670053c8:	0dc04632 	jal	670118c8 <strncpy>
670053cc:	24060080 	li	a2,128
670053d0:	24100001 	li	s0,1
670053d4:	3c046701 	lui	a0,0x6701
670053d8:	248462d4 	addiu	a0,a0,25300
670053dc:	0dc0011e 	jal	67000478 <setting_cfg_write>
670053e0:	ae30045c 	sw	s0,1116(s1)
670053e4:	3c026701 	lui	v0,0x6701
670053e8:	ae3004ac 	sw	s0,1196(s1)
670053ec:	0dc0011e 	jal	67000478 <setting_cfg_write>
670053f0:	24446324 	addiu	a0,v0,25380
670053f4:	24050004 	li	a1,4
670053f8:	0dc02bb7 	jal	6700aedc <setting_list_widget_menu_emit_signal>
670053fc:	02602021 	move	a0,s3
67005400:	241103fc 	li	s1,1020
67005404:	27a40018 	addiu	a0,sp,24
67005408:	0dc03770 	jal	6700ddc0 <broadcast_msg>
6700540c:	afb10018 	sw	s1,24(sp)
67005410:	8ea59568 	lw	a1,-27288(s5)
67005414:	0dc03676 	jal	6700d9d8 <menu_get_item>
67005418:	02402021 	move	a0,s2
6700541c:	10400003 	beqz	v0,6700542c <_item_cb+0x18c>
67005420:	3c066702 	lui	a2,0x6702
67005424:	ac400004 	sw	zero,4(v0)
67005428:	ac400000 	sw	zero,0(v0)
6700542c:	8e450004 	lw	a1,4(s2)
67005430:	8cd295f0 	lw	s2,-27152(a2)
67005434:	3c156702 	lui	s5,0x6702
67005438:	aea59568 	sw	a1,-27288(s5)
6700543c:	02602021 	move	a0,s3
67005440:	ae920004 	sw	s2,4(s4)
67005444:	0dc03688 	jal	6700da20 <menuview_paint>
67005448:	ae920000 	sw	s2,0(s4)
6700544c:	1000ffad 	b	67005304 <_item_cb+0x64>
67005450:	8fbf0838 	lw	ra,2104(sp)
67005454:	0dc0147e 	jal	670051f8 <_menu_deinit>
67005458:	00000000 	nop
6700545c:	02602021 	move	a0,s3
67005460:	0dc0026a 	jal	670009a8 <setting_list_menu_advanced_enter>
67005464:	24050001 	li	a1,1
67005468:	8fbf0838 	lw	ra,2104(sp)
6700546c:	8fb50834 	lw	s5,2100(sp)
67005470:	8fb40830 	lw	s4,2096(sp)
67005474:	8fb3082c 	lw	s3,2092(sp)
67005478:	8fb20828 	lw	s2,2088(sp)
6700547c:	8fb10824 	lw	s1,2084(sp)
67005480:	8fb00820 	lw	s0,2080(sp)
67005484:	03e00008 	jr	ra
67005488:	27bd0840 	addiu	sp,sp,2112
6700548c:	24715ec4 	addiu	s1,v1,24260
67005490:	8e2404a4 	lw	a0,1188(s1)
67005494:	3c1f6701 	lui	ra,0x6701
67005498:	27e523d8 	addiu	a1,ra,9176
6700549c:	0dc04632 	jal	670118c8 <strncpy>
670054a0:	24060200 	li	a2,512
670054a4:	3c196702 	lui	t9,0x6702
670054a8:	3c186702 	lui	t8,0x6702
670054ac:	272494e4 	addiu	a0,t9,-27420
670054b0:	27059570 	addiu	a1,t8,-27280
670054b4:	1000ffc4 	b	670053c8 <_item_cb+0x128>
670054b8:	ae200458 	sw	zero,1112(s1)
670054bc:	0dc042c8 	jal	67010b20 <__errno>
670054c0:	00000000 	nop
670054c4:	0dc042bf 	jal	67010afc <getpid>
670054c8:	00408021 	move	s0,v0
670054cc:	8e050000 	lw	a1,0(s0)
670054d0:	3c0c6701 	lui	t4,0x6701
670054d4:	3c0a6701 	lui	t2,0x6701
670054d8:	3c076701 	lui	a3,0x6701
670054dc:	240b010b 	li	t3,267
670054e0:	254923cc 	addiu	t1,t2,9164
670054e4:	25843678 	addiu	a0,t4,13944
670054e8:	00403021 	move	a2,v0
670054ec:	24e736b0 	addiu	a3,a3,14000
670054f0:	afab0010 	sw	t3,16(sp)
670054f4:	0dc047e8 	jal	67011fa0 <printf>
670054f8:	afa90014 	sw	t1,20(sp)
670054fc:	1000ff81 	b	67005304 <_item_cb+0x64>
67005500:	8fbf0838 	lw	ra,2104(sp)

67005504 <_menu_init>:
67005504:	27bdfb58 	addiu	sp,sp,-1192
67005508:	afb3048c 	sw	s3,1164(sp)
6700550c:	afb10484 	sw	s1,1156(sp)
67005510:	3c136702 	lui	s3,0x6702
67005514:	afbf04a4 	sw	ra,1188(sp)
67005518:	afbe04a0 	sw	s8,1184(sp)
6700551c:	afb7049c 	sw	s7,1180(sp)
67005520:	afb60498 	sw	s6,1176(sp)
67005524:	afb50494 	sw	s5,1172(sp)
67005528:	afb40490 	sw	s4,1168(sp)
6700552c:	afb20488 	sw	s2,1160(sp)
67005530:	afb00480 	sw	s0,1152(sp)
67005534:	8e629564 	lw	v0,-27292(s3)
67005538:	1040000e 	beqz	v0,67005574 <_menu_init+0x70>
6700553c:	02608821 	move	s1,s3
67005540:	8fbf04a4 	lw	ra,1188(sp)
67005544:	8fbe04a0 	lw	s8,1184(sp)
67005548:	8fb7049c 	lw	s7,1180(sp)
6700554c:	8fb60498 	lw	s6,1176(sp)
67005550:	8fb50494 	lw	s5,1172(sp)
67005554:	8fb40490 	lw	s4,1168(sp)
67005558:	8fb3048c 	lw	s3,1164(sp)
6700555c:	8fb20488 	lw	s2,1160(sp)
67005560:	8fb10484 	lw	s1,1156(sp)
67005564:	8fb00480 	lw	s0,1152(sp)
67005568:	24020001 	li	v0,1
6700556c:	03e00008 	jr	ra
67005570:	27bd04a8 	addiu	sp,sp,1192
67005574:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
67005578:	00000000 	nop
6700557c:	1040009b 	beqz	v0,670057ec <_menu_init+0x2e8>
67005580:	00000000 	nop
67005584:	3c05d774 	lui	a1,0xd774
67005588:	00402021 	move	a0,v0
6700558c:	0dc036fc 	jal	6700dbf0 <get_scene_child>
67005590:	34a5e7f2 	ori	a1,a1,0xe7f2
67005594:	104000a1 	beqz	v0,6700581c <_menu_init+0x318>
67005598:	00408021 	move	s0,v0
6700559c:	3c0816fc 	lui	t0,0x16fc
670055a0:	35057b2f 	ori	a1,t0,0x7b2f
670055a4:	0dc03700 	jal	6700dc00 <get_resgroup_child>
670055a8:	00402021 	move	a0,v0
670055ac:	10400006 	beqz	v0,670055c8 <_menu_init+0xc4>
670055b0:	3c096702 	lui	t1,0x6702
670055b4:	904d0013 	lbu	t5,19(v0)
670055b8:	904c0012 	lbu	t4,18(v0)
670055bc:	000d5a00 	sll	t3,t5,0x8
670055c0:	016c5025 	or	t2,t3,t4
670055c4:	ad2a95f0 	sw	t2,-27152(t1)
670055c8:	3c0e97e8 	lui	t6,0x97e8
670055cc:	02002021 	move	a0,s0
670055d0:	0dc03700 	jal	6700dc00 <get_resgroup_child>
670055d4:	35c5e46f 	ori	a1,t6,0xe46f
670055d8:	1040000c 	beqz	v0,6700560c <_menu_init+0x108>
670055dc:	00000000 	nop
670055e0:	9054001e 	lbu	s4,30(v0)
670055e4:	9052001d 	lbu	s2,29(v0)
670055e8:	00147a00 	sll	t7,s4,0x8
670055ec:	0dc037ac 	jal	6700deb0 <sty_get_string>
670055f0:	01f22025 	or	a0,t7,s2
670055f4:	10400005 	beqz	v0,6700560c <_menu_init+0x108>
670055f8:	3c156702 	lui	s5,0x6702
670055fc:	26a49570 	addiu	a0,s5,-27280
67005600:	00402821 	move	a1,v0
67005604:	0dc04632 	jal	670118c8 <strncpy>
67005608:	24060080 	li	a2,128
6700560c:	0dc03664 	jal	6700d990 <menu_create>
67005610:	00000000 	nop
67005614:	1440001d 	bnez	v0,6700568c <_menu_init+0x188>
67005618:	ae229564 	sw	v0,-27292(s1)
6700561c:	0dc042c8 	jal	67010b20 <__errno>
67005620:	3c166701 	lui	s6,0x6701
67005624:	0dc042bf 	jal	67010afc <getpid>
67005628:	0040b821 	move	s7,v0
6700562c:	3c136701 	lui	s3,0x6701
67005630:	8ee50000 	lw	a1,0(s7)
67005634:	26c42c64 	addiu	a0,s6,11364
67005638:	00403021 	move	a2,v0
6700563c:	266736b0 	addiu	a3,s3,14000
67005640:	24030091 	li	v1,145
67005644:	3c196701 	lui	t9,0x6701
67005648:	273823dc 	addiu	t8,t9,9180
6700564c:	afa30010 	sw	v1,16(sp)
67005650:	0dc047e8 	jal	67011fa0 <printf>
67005654:	afb80014 	sw	t8,20(sp)
67005658:	8fbf04a4 	lw	ra,1188(sp)
6700565c:	8fbe04a0 	lw	s8,1184(sp)
67005660:	8fb7049c 	lw	s7,1180(sp)
67005664:	8fb60498 	lw	s6,1176(sp)
67005668:	8fb50494 	lw	s5,1172(sp)
6700566c:	8fb40490 	lw	s4,1168(sp)
67005670:	8fb3048c 	lw	s3,1164(sp)
67005674:	8fb20488 	lw	s2,1160(sp)
67005678:	8fb10484 	lw	s1,1156(sp)
6700567c:	8fb00480 	lw	s0,1152(sp)
67005680:	00001021 	move	v0,zero
67005684:	03e00008 	jr	ra
67005688:	27bd04a8 	addiu	sp,sp,1192
6700568c:	27b40060 	addiu	s4,sp,96
67005690:	02802021 	move	a0,s4
67005694:	00002821 	move	a1,zero
67005698:	0dc04748 	jal	67011d20 <memset>
6700569c:	24060400 	li	a2,1024
670056a0:	0dc047eb 	jal	67011fac <malloc>
670056a4:	2404000c 	li	a0,12
670056a8:	3c1e6702 	lui	s8,0x6702
670056ac:	00408821 	move	s1,v0
670056b0:	104000df 	beqz	v0,67005a30 <_menu_init+0x52c>
670056b4:	afbe0460 	sw	s8,1120(sp)
670056b8:	3c056701 	lui	a1,0x6701
670056bc:	24b05ec4 	addiu	s0,a1,24260
670056c0:	0dc0462a 	jal	670118a8 <strlen>
670056c4:	8e040404 	lw	a0,1028(s0)
670056c8:	0dc047eb 	jal	67011fac <malloc>
670056cc:	24440001 	addiu	a0,v0,1
670056d0:	1040005e 	beqz	v0,6700584c <_menu_init+0x348>
670056d4:	ae220004 	sw	v0,4(s1)
670056d8:	8e050404 	lw	a1,1028(s0)
670056dc:	00402021 	move	a0,v0
670056e0:	0dc0461f 	jal	6701187c <strcpy>
670056e4:	ae200000 	sw	zero,0(s1)
670056e8:	24040001 	li	a0,1
670056ec:	2405000f 	li	a1,15
670056f0:	0dc03740 	jal	6700dd00 <sys_get_media_dir>
670056f4:	ae200008 	sw	zero,8(s1)
670056f8:	24040001 	li	a0,1
670056fc:	2405000f 	li	a1,15
67005700:	0dc03740 	jal	6700dd00 <sys_get_media_dir>
67005704:	0040a821 	move	s5,v0
67005708:	3c0b6701 	lui	t3,0x6701
6700570c:	00402021 	move	a0,v0
67005710:	0dc03707 	jal	6700dc1c <sys_check_media_dir>
67005714:	25652f9c 	addiu	a1,t3,12188
67005718:	0dc04307 	jal	67010c1c <opendir>
6700571c:	02a02021 	move	a0,s5
67005720:	00409021 	move	s2,v0
67005724:	0220b021 	move	s6,s1
67005728:	104000f3 	beqz	v0,67005af8 <_menu_init+0x5f4>
6700572c:	afb10464 	sw	s1,1124(sp)
67005730:	0dc0430a 	jal	67010c28 <readdir>
67005734:	00402021 	move	a0,v0
67005738:	10400026 	beqz	v0,670057d4 <_menu_init+0x2d0>
6700573c:	00402021 	move	a0,v0
67005740:	3c1f6701 	lui	ra,0x6701
67005744:	3c196701 	lui	t9,0x6701
67005748:	3c186701 	lui	t8,0x6701
6700574c:	27f73568 	addiu	s7,ra,13672
67005750:	afb90468 	sw	t9,1128(sp)
67005754:	afb8046c 	sw	t8,1132(sp)
67005758:	24900010 	addiu	s0,a0,16
6700575c:	24050400 	li	a1,1024
67005760:	02802021 	move	a0,s4
67005764:	02e03021 	move	a2,s7
67005768:	02a03821 	move	a3,s5
6700576c:	0dc0431b 	jal	67010c6c <snprintf>
67005770:	afb00010 	sw	s0,16(sp)
67005774:	02802021 	move	a0,s4
67005778:	0dc042fb 	jal	67010bec <stat>
6700577c:	27a50020 	addiu	a1,sp,32
67005780:	14400010 	bnez	v0,670057c4 <_menu_init+0x2c0>
67005784:	8fb10028 	lw	s1,40(sp)
67005788:	24024000 	li	v0,16384
6700578c:	3227f000 	andi	a3,s1,0xf000
67005790:	02002021 	move	a0,s0
67005794:	10e2000b 	beq	a3,v0,670057c4 <_menu_init+0x2c0>
67005798:	2405002e 	li	a1,46
6700579c:	0dc04647 	jal	6701191c <strrchr>
670057a0:	00000000 	nop
670057a4:	3c046701 	lui	a0,0x6701
670057a8:	248536d0 	addiu	a1,a0,14032
670057ac:	10400005 	beqz	v0,670057c4 <_menu_init+0x2c0>
670057b0:	00402021 	move	a0,v0
670057b4:	0dc045d5 	jal	67011754 <strcasecmp>
670057b8:	00000000 	nop
670057bc:	104000ad 	beqz	v0,67005a74 <_menu_init+0x570>
670057c0:	2404000c 	li	a0,12
670057c4:	0dc0430a 	jal	67010c28 <readdir>
670057c8:	02402021 	move	a0,s2
670057cc:	1440ffe2 	bnez	v0,67005758 <_menu_init+0x254>
670057d0:	00402021 	move	a0,v0
670057d4:	0dc0430d 	jal	67010c34 <closedir>
670057d8:	02402021 	move	a0,s2
670057dc:	14400056 	bnez	v0,67005938 <_menu_init+0x434>
670057e0:	00000000 	nop
670057e4:	1000002c 	b	67005898 <_menu_init+0x394>
670057e8:	02c01021 	move	v0,s6
670057ec:	0dc042c8 	jal	67010b20 <__errno>
670057f0:	00000000 	nop
670057f4:	0dc042bf 	jal	67010afc <getpid>
670057f8:	00408021 	move	s0,v0
670057fc:	3c046701 	lui	a0,0x6701
67005800:	3c076701 	lui	a3,0x6701
67005804:	8e050000 	lw	a1,0(s0)
67005808:	24842cbc 	addiu	a0,a0,11452
6700580c:	00403021 	move	a2,v0
67005810:	24e736b0 	addiu	a3,a3,14000
67005814:	1000ff8b 	b	67005644 <_menu_init+0x140>
67005818:	24030070 	li	v1,112
6700581c:	0dc042c8 	jal	67010b20 <__errno>
67005820:	00000000 	nop
67005824:	0dc042bf 	jal	67010afc <getpid>
67005828:	00408821 	move	s1,v0
6700582c:	3c066701 	lui	a2,0x6701
67005830:	3c036701 	lui	v1,0x6701
67005834:	8e250000 	lw	a1,0(s1)
67005838:	24c436d8 	addiu	a0,a2,14040
6700583c:	246736b0 	addiu	a3,v1,14000
67005840:	00403021 	move	a2,v0
67005844:	1000ff7f 	b	67005644 <_menu_init+0x140>
67005848:	24030078 	li	v1,120
6700584c:	0dc042c8 	jal	67010b20 <__errno>
67005850:	00000000 	nop
67005854:	0dc042bf 	jal	67010afc <getpid>
67005858:	00409021 	move	s2,v0
6700585c:	8e450000 	lw	a1,0(s2)
67005860:	3c066701 	lui	a2,0x6701
67005864:	3c0a6701 	lui	t2,0x6701
67005868:	3c086701 	lui	t0,0x6701
6700586c:	24c42b48 	addiu	a0,a2,11080
67005870:	24090161 	li	t1,353
67005874:	250323e8 	addiu	v1,t0,9192
67005878:	00403021 	move	a2,v0
6700587c:	254736b0 	addiu	a3,t2,14000
67005880:	afa90010 	sw	t1,16(sp)
67005884:	0dc047e8 	jal	67011fa0 <printf>
67005888:	afa30014 	sw	v1,20(sp)
6700588c:	0dc047ee 	jal	67011fb8 <free>
67005890:	02202021 	move	a0,s1
67005894:	00001021 	move	v0,zero
67005898:	8fb50460 	lw	s5,1120(sp)
6700589c:	00008821 	move	s1,zero
670058a0:	aea2956c 	sw	v0,-27284(s5)
670058a4:	8fd0956c 	lw	s0,-27284(s8)
670058a8:	12000050 	beqz	s0,670059ec <_menu_init+0x4e8>
670058ac:	3c166702 	lui	s6,0x6702
670058b0:	3c046701 	lui	a0,0x6701
670058b4:	3c1e6702 	lui	s8,0x6702
670058b8:	24945ec4 	addiu	s4,a0,24260
670058bc:	3c076700 	lui	a3,0x6700
670058c0:	3c126702 	lui	s2,0x6702
670058c4:	27d79570 	addiu	s7,s8,-27280
670058c8:	3c026702 	lui	v0,0x6702
670058cc:	3c1f6702 	lui	ra,0x6702
670058d0:	24f552a0 	addiu	s5,a3,21152
670058d4:	0280f021 	move	s8,s4
670058d8:	afb20470 	sw	s2,1136(sp)
670058dc:	afa20474 	sw	v0,1140(sp)
670058e0:	10000004 	b	670058f4 <_menu_init+0x3f0>
670058e4:	afbf0478 	sw	ra,1144(sp)
670058e8:	8e100008 	lw	s0,8(s0)
670058ec:	1200003f 	beqz	s0,670059ec <_menu_init+0x4e8>
670058f0:	26310001 	addiu	s1,s1,1
670058f4:	0dc0365e 	jal	6700d978 <menuitem_create>
670058f8:	00000000 	nop
670058fc:	00402821 	move	a1,v0
67005900:	1040fff9 	beqz	v0,670058e8 <_menu_init+0x3e4>
67005904:	ae4295f4 	sw	v0,-27148(s2)
67005908:	8e030000 	lw	v1,0(s0)
6700590c:	1460001c 	bnez	v1,67005980 <_menu_init+0x47c>
67005910:	ac550018 	sw	s5,24(v0)
67005914:	8fc80458 	lw	t0,1112(s8)
67005918:	11000039 	beqz	t0,67005a00 <_menu_init+0x4fc>
6700591c:	ac57001c 	sw	s7,28(v0)
67005920:	0dc0367c 	jal	6700d9f0 <menu_append_item>
67005924:	8e649564 	lw	a0,-27292(s3)
67005928:	0dc03661 	jal	6700d984 <menuitem_delete>
6700592c:	8e4495f4 	lw	a0,-27148(s2)
67005930:	1000ffee 	b	670058ec <_menu_init+0x3e8>
67005934:	8e100008 	lw	s0,8(s0)
67005938:	0dc042c8 	jal	67010b20 <__errno>
6700593c:	3c146701 	lui	s4,0x6701
67005940:	0dc042bf 	jal	67010afc <getpid>
67005944:	00408821 	move	s1,v0
67005948:	8e250000 	lw	a1,0(s1)
6700594c:	3c196701 	lui	t9,0x6701
67005950:	3c186701 	lui	t8,0x6701
67005954:	27243718 	addiu	a0,t9,14104
67005958:	00403021 	move	a2,v0
6700595c:	270736b0 	addiu	a3,t8,14000
67005960:	241701a0 	li	s7,416
67005964:	269223e8 	addiu	s2,s4,9192
67005968:	afb70010 	sw	s7,16(sp)
6700596c:	afb20014 	sw	s2,20(sp)
67005970:	0dc047e8 	jal	67011fa0 <printf>
67005974:	afb50018 	sw	s5,24(sp)
67005978:	1000ffc7 	b	67005898 <_menu_init+0x394>
6700597c:	02c01021 	move	v0,s6
67005980:	8e0d0004 	lw	t5,4(s0)
67005984:	8e8c0458 	lw	t4,1112(s4)
67005988:	1180ffe5 	beqz	t4,67005920 <_menu_init+0x41c>
6700598c:	ac4d001c 	sw	t5,28(v0)
67005990:	8e020004 	lw	v0,4(s0)
67005994:	1040ffe2 	beqz	v0,67005920 <_menu_init+0x41c>
67005998:	00000000 	nop
6700599c:	8e8404a4 	lw	a0,1188(s4)
670059a0:	0dc04614 	jal	67011850 <strcmp>
670059a4:	00402821 	move	a1,v0
670059a8:	50400003 	beqzl	v0,670059b8 <_menu_init+0x4b4>
670059ac:	8fa50474 	lw	a1,1140(sp)
670059b0:	1000ffdb 	b	67005920 <_menu_init+0x41c>
670059b4:	8e4595f4 	lw	a1,-27148(s2)
670059b8:	8fb80470 	lw	t8,1136(sp)
670059bc:	8ca695f0 	lw	a2,-27152(a1)
670059c0:	8f0f95f4 	lw	t7,-27148(t8)
670059c4:	8fae0478 	lw	t6,1144(sp)
670059c8:	8e050004 	lw	a1,4(s0)
670059cc:	ade60004 	sw	a2,4(t7)
670059d0:	ade60000 	sw	a2,0(t7)
670059d4:	25c494e4 	addiu	a0,t6,-27420
670059d8:	24060080 	li	a2,128
670059dc:	0dc04632 	jal	670118c8 <strncpy>
670059e0:	aed19568 	sw	s1,-27288(s6)
670059e4:	1000ffce 	b	67005920 <_menu_init+0x41c>
670059e8:	8e4595f4 	lw	a1,-27148(s2)
670059ec:	8e649564 	lw	a0,-27292(s3)
670059f0:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
670059f4:	8ec59568 	lw	a1,-27288(s6)
670059f8:	1000fed2 	b	67005544 <_menu_init+0x40>
670059fc:	8fbf04a4 	lw	ra,1188(sp)
67005a00:	8fab0474 	lw	t3,1140(sp)
67005a04:	8faa0478 	lw	t2,1144(sp)
67005a08:	8d6995f0 	lw	t1,-27152(t3)
67005a0c:	254494e4 	addiu	a0,t2,-27420
67005a10:	ac490004 	sw	t1,4(v0)
67005a14:	ac490000 	sw	t1,0(v0)
67005a18:	02e02821 	move	a1,s7
67005a1c:	24060080 	li	a2,128
67005a20:	0dc04632 	jal	670118c8 <strncpy>
67005a24:	aed19568 	sw	s1,-27288(s6)
67005a28:	1000ffbd 	b	67005920 <_menu_init+0x41c>
67005a2c:	8e4595f4 	lw	a1,-27148(s2)
67005a30:	0dc042c8 	jal	67010b20 <__errno>
67005a34:	2410015a 	li	s0,346
67005a38:	0dc042bf 	jal	67010afc <getpid>
67005a3c:	00408821 	move	s1,v0
67005a40:	00403021 	move	a2,v0
67005a44:	8e250000 	lw	a1,0(s1)
67005a48:	3c046701 	lui	a0,0x6701
67005a4c:	3c076701 	lui	a3,0x6701
67005a50:	3c026701 	lui	v0,0x6701
67005a54:	245f23e8 	addiu	ra,v0,9192
67005a58:	24842b48 	addiu	a0,a0,11080
67005a5c:	afb00010 	sw	s0,16(sp)
67005a60:	afbf0014 	sw	ra,20(sp)
67005a64:	0dc047e8 	jal	67011fa0 <printf>
67005a68:	24e736b0 	addiu	a3,a3,14000
67005a6c:	1000ff8a 	b	67005898 <_menu_init+0x394>
67005a70:	00001021 	move	v0,zero
67005a74:	0dc047eb 	jal	67011fac <malloc>
67005a78:	00000000 	nop
67005a7c:	00408821 	move	s1,v0
67005a80:	1040003b 	beqz	v0,67005b70 <_menu_init+0x66c>
67005a84:	02002021 	move	a0,s0
67005a88:	0dc0462a 	jal	670118a8 <strlen>
67005a8c:	00000000 	nop
67005a90:	0dc047eb 	jal	67011fac <malloc>
67005a94:	24440001 	addiu	a0,v0,1
67005a98:	00402021 	move	a0,v0
67005a9c:	02002821 	move	a1,s0
67005aa0:	1440002b 	bnez	v0,67005b50 <_menu_init+0x64c>
67005aa4:	ae220004 	sw	v0,4(s1)
67005aa8:	0dc042c8 	jal	67010b20 <__errno>
67005aac:	00000000 	nop
67005ab0:	0dc042bf 	jal	67010afc <getpid>
67005ab4:	00408021 	move	s0,v0
67005ab8:	8faf0468 	lw	t7,1128(sp)
67005abc:	8fae046c 	lw	t6,1132(sp)
67005ac0:	8e050000 	lw	a1,0(s0)
67005ac4:	3c0c6701 	lui	t4,0x6701
67005ac8:	25e42b48 	addiu	a0,t7,11080
67005acc:	240d018f 	li	t5,399
67005ad0:	258b23e8 	addiu	t3,t4,9192
67005ad4:	00403021 	move	a2,v0
67005ad8:	25c736b0 	addiu	a3,t6,14000
67005adc:	afad0010 	sw	t5,16(sp)
67005ae0:	0dc047e8 	jal	67011fa0 <printf>
67005ae4:	afab0014 	sw	t3,20(sp)
67005ae8:	0dc047ee 	jal	67011fb8 <free>
67005aec:	02202021 	move	a0,s1
67005af0:	1000ff34 	b	670057c4 <_menu_init+0x2c0>
67005af4:	00000000 	nop
67005af8:	0dc042c8 	jal	67010b20 <__errno>
67005afc:	3c146701 	lui	s4,0x6701
67005b00:	0dc042bf 	jal	67010afc <getpid>
67005b04:	0040b821 	move	s7,v0
67005b08:	8ee50000 	lw	a1,0(s7)
67005b0c:	3c0f6701 	lui	t7,0x6701
67005b10:	3c0d6701 	lui	t5,0x6701
67005b14:	25e4375c 	addiu	a0,t7,14172
67005b18:	240e0173 	li	t6,371
67005b1c:	25ac23e8 	addiu	t4,t5,9192
67005b20:	00403021 	move	a2,v0
67005b24:	268736b0 	addiu	a3,s4,14000
67005b28:	afae0010 	sw	t6,16(sp)
67005b2c:	afac0014 	sw	t4,20(sp)
67005b30:	0dc047e8 	jal	67011fa0 <printf>
67005b34:	afb50018 	sw	s5,24(sp)
67005b38:	0dc047ee 	jal	67011fb8 <free>
67005b3c:	8e240004 	lw	a0,4(s1)
67005b40:	0dc047ee 	jal	67011fb8 <free>
67005b44:	02202021 	move	a0,s1
67005b48:	1000ff53 	b	67005898 <_menu_init+0x394>
67005b4c:	00001021 	move	v0,zero
67005b50:	24060001 	li	a2,1
67005b54:	0dc0461f 	jal	6701187c <strcpy>
67005b58:	ae260000 	sw	a2,0(s1)
67005b5c:	8fa50464 	lw	a1,1124(sp)
67005b60:	ae200008 	sw	zero,8(s1)
67005b64:	afb10464 	sw	s1,1124(sp)
67005b68:	1000ff16 	b	670057c4 <_menu_init+0x2c0>
67005b6c:	acb10008 	sw	s1,8(a1)
67005b70:	0dc042c8 	jal	67010b20 <__errno>
67005b74:	00000000 	nop
67005b78:	0dc042bf 	jal	67010afc <getpid>
67005b7c:	00408821 	move	s1,v0
67005b80:	8faa0468 	lw	t2,1128(sp)
67005b84:	8fa9046c 	lw	t1,1132(sp)
67005b88:	8e250000 	lw	a1,0(s1)
67005b8c:	3c036701 	lui	v1,0x6701
67005b90:	24080187 	li	t0,391
67005b94:	247023e8 	addiu	s0,v1,9192
67005b98:	00403021 	move	a2,v0
67005b9c:	25442b48 	addiu	a0,t2,11080
67005ba0:	252736b0 	addiu	a3,t1,14000
67005ba4:	afa80010 	sw	t0,16(sp)
67005ba8:	0dc047e8 	jal	67011fa0 <printf>
67005bac:	afb00014 	sw	s0,20(sp)
67005bb0:	1000ff04 	b	670057c4 <_menu_init+0x2c0>
67005bb4:	00000000 	nop

67005bb8 <setting_list_menu_font_select_get_cur_selected_text>:
67005bb8:	27bdffe8 	addiu	sp,sp,-24
67005bbc:	afbf0010 	sw	ra,16(sp)
67005bc0:	3c026702 	lui	v0,0x6702
67005bc4:	8c439564 	lw	v1,-27292(v0)
67005bc8:	1460000a 	bnez	v1,67005bf4 <setting_list_menu_font_select_get_cur_selected_text+0x3c>
67005bcc:	00000000 	nop
67005bd0:	0dc01541 	jal	67005504 <_menu_init>
67005bd4:	00000000 	nop
67005bd8:	0dc0147e 	jal	670051f8 <_menu_deinit>
67005bdc:	00000000 	nop
67005be0:	3c046702 	lui	a0,0x6702
67005be4:	8fbf0010 	lw	ra,16(sp)
67005be8:	248294e4 	addiu	v0,a0,-27420
67005bec:	03e00008 	jr	ra
67005bf0:	27bd0018 	addiu	sp,sp,24
67005bf4:	0dc0147e 	jal	670051f8 <_menu_deinit>
67005bf8:	00000000 	nop
67005bfc:	0dc01541 	jal	67005504 <_menu_init>
67005c00:	00000000 	nop
67005c04:	0dc0147e 	jal	670051f8 <_menu_deinit>
67005c08:	00000000 	nop
67005c0c:	3c046702 	lui	a0,0x6702
67005c10:	8fbf0010 	lw	ra,16(sp)
67005c14:	248294e4 	addiu	v0,a0,-27420
67005c18:	03e00008 	jr	ra
67005c1c:	27bd0018 	addiu	sp,sp,24

67005c20 <setting_list_menu_font_select_enter>:
67005c20:	27bdffc8 	addiu	sp,sp,-56
67005c24:	afb3002c 	sw	s3,44(sp)
67005c28:	afb20028 	sw	s2,40(sp)
67005c2c:	afb10024 	sw	s1,36(sp)
67005c30:	afb00020 	sw	s0,32(sp)
67005c34:	afbf0030 	sw	ra,48(sp)
67005c38:	00808021 	move	s0,a0
67005c3c:	00a09821 	move	s3,a1
67005c40:	afa00018 	sw	zero,24(sp)
67005c44:	0dc01541 	jal	67005504 <_menu_init>
67005c48:	afa0001c 	sw	zero,28(sp)
67005c4c:	3c116702 	lui	s1,0x6702
67005c50:	3c126701 	lui	s2,0x6701
67005c54:	1040001d 	beqz	v0,67005ccc <setting_list_menu_font_select_enter+0xac>
67005c58:	02002021 	move	a0,s0
67005c5c:	0dc0369a 	jal	6700da68 <menuview_set_menu>
67005c60:	8e259564 	lw	a1,-27292(s1)
67005c64:	02002021 	move	a0,s0
67005c68:	0dc0368e 	jal	6700da38 <menuview_load_style>
67005c6c:	24050005 	li	a1,5
67005c70:	8e496b04 	lw	t1,27396(s2)
67005c74:	2406ffff 	li	a2,-1
67005c78:	02002021 	move	a0,s0
67005c7c:	1126000c 	beq	t1,a2,67005cb0 <setting_list_menu_font_select_enter+0x90>
67005c80:	27a50018 	addiu	a1,sp,24
67005c84:	02002021 	move	a0,s0
67005c88:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
67005c8c:	02602821 	move	a1,s3
67005c90:	8e229564 	lw	v0,-27292(s1)
67005c94:	8fbf0030 	lw	ra,48(sp)
67005c98:	8fb3002c 	lw	s3,44(sp)
67005c9c:	8fb20028 	lw	s2,40(sp)
67005ca0:	8fb10024 	lw	s1,36(sp)
67005ca4:	8fb00020 	lw	s0,32(sp)
67005ca8:	03e00008 	jr	ra
67005cac:	27bd0038 	addiu	sp,sp,56
67005cb0:	3c0b6700 	lui	t3,0x6700
67005cb4:	256a51f8 	addiu	t2,t3,20984
67005cb8:	afaa0018 	sw	t2,24(sp)
67005cbc:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
67005cc0:	afa0001c 	sw	zero,28(sp)
67005cc4:	1000ffef 	b	67005c84 <setting_list_menu_font_select_enter+0x64>
67005cc8:	ae426b04 	sw	v0,27396(s2)
67005ccc:	0dc042c8 	jal	67010b20 <__errno>
67005cd0:	00000000 	nop
67005cd4:	0dc042bf 	jal	67010afc <getpid>
67005cd8:	00408021 	move	s0,v0
67005cdc:	8e050000 	lw	a1,0(s0)
67005ce0:	3c036701 	lui	v1,0x6701
67005ce4:	3c046701 	lui	a0,0x6701
67005ce8:	3c076701 	lui	a3,0x6701
67005cec:	00403021 	move	a2,v0
67005cf0:	2408003d 	li	t0,61
67005cf4:	246223fc 	addiu	v0,v1,9212
67005cf8:	24842cf8 	addiu	a0,a0,11512
67005cfc:	24e736b0 	addiu	a3,a3,14000
67005d00:	afa80010 	sw	t0,16(sp)
67005d04:	0dc047e8 	jal	67011fa0 <printf>
67005d08:	afa20014 	sw	v0,20(sp)
67005d0c:	8fbf0030 	lw	ra,48(sp)
67005d10:	8fb3002c 	lw	s3,44(sp)
67005d14:	8fb20028 	lw	s2,40(sp)
67005d18:	8fb10024 	lw	s1,36(sp)
67005d1c:	8fb00020 	lw	s0,32(sp)
67005d20:	00001021 	move	v0,zero
67005d24:	03e00008 	jr	ra
67005d28:	27bd0038 	addiu	sp,sp,56

67005d2c <_menu_deinit>:
67005d2c:	27bdffe0 	addiu	sp,sp,-32
67005d30:	afb20018 	sw	s2,24(sp)
67005d34:	afb10014 	sw	s1,20(sp)
67005d38:	afb00010 	sw	s0,16(sp)
67005d3c:	afbf001c 	sw	ra,28(sp)
67005d40:	3c106702 	lui	s0,0x6702
67005d44:	8e0295f8 	lw	v0,-27144(s0)
67005d48:	3c126701 	lui	s2,0x6701
67005d4c:	2411ffff 	li	s1,-1
67005d50:	00402021 	move	a0,v0
67005d54:	14400008 	bnez	v0,67005d78 <_menu_deinit+0x4c>
67005d58:	00001821 	move	v1,zero
67005d5c:	8fbf001c 	lw	ra,28(sp)
67005d60:	8fb20018 	lw	s2,24(sp)
67005d64:	8fb10014 	lw	s1,20(sp)
67005d68:	8fb00010 	lw	s0,16(sp)
67005d6c:	00601021 	move	v0,v1
67005d70:	03e00008 	jr	ra
67005d74:	27bd0020 	addiu	sp,sp,32
67005d78:	0dc03667 	jal	6700d99c <menu_delete>
67005d7c:	00000000 	nop
67005d80:	8e436b08 	lw	v1,27400(s2)
67005d84:	ae0095f8 	sw	zero,-27144(s0)
67005d88:	10710004 	beq	v1,s1,67005d9c <_menu_deinit+0x70>
67005d8c:	00602021 	move	a0,v1
67005d90:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
67005d94:	00000000 	nop
67005d98:	ae516b08 	sw	s1,27400(s2)
67005d9c:	24030001 	li	v1,1
67005da0:	8fbf001c 	lw	ra,28(sp)
67005da4:	8fb20018 	lw	s2,24(sp)
67005da8:	8fb10014 	lw	s1,20(sp)
67005dac:	8fb00010 	lw	s0,16(sp)
67005db0:	00601021 	move	v0,v1
67005db4:	03e00008 	jr	ra
67005db8:	27bd0020 	addiu	sp,sp,32

67005dbc <_item_cb>:
67005dbc:	27bdffb8 	addiu	sp,sp,-72
67005dc0:	24020002 	li	v0,2
67005dc4:	afb00030 	sw	s0,48(sp)
67005dc8:	afbf0040 	sw	ra,64(sp)
67005dcc:	afb3003c 	sw	s3,60(sp)
67005dd0:	afb20038 	sw	s2,56(sp)
67005dd4:	afb10034 	sw	s1,52(sp)
67005dd8:	10a2000b 	beq	a1,v0,67005e08 <_item_cb+0x4c>
67005ddc:	00808021 	move	s0,a0
67005de0:	24030003 	li	v1,3
67005de4:	10a30021 	beq	a1,v1,67005e6c <_item_cb+0xb0>
67005de8:	00000000 	nop
67005dec:	8fbf0040 	lw	ra,64(sp)
67005df0:	8fb3003c 	lw	s3,60(sp)
67005df4:	8fb20038 	lw	s2,56(sp)
67005df8:	8fb10034 	lw	s1,52(sp)
67005dfc:	8fb00030 	lw	s0,48(sp)
67005e00:	03e00008 	jr	ra
67005e04:	27bd0048 	addiu	sp,sp,72
67005e08:	0dc0366d 	jal	6700d9b4 <menu_get_cur_index>
67005e0c:	8c84000c 	lw	a0,12(a0)
67005e10:	24040001 	li	a0,1
67005e14:	1444fff5 	bne	v0,a0,67005dec <_item_cb+0x30>
67005e18:	00408821 	move	s1,v0
67005e1c:	0dc03673 	jal	6700d9cc <menu_get_cur_item>
67005e20:	8e04000c 	lw	a0,12(s0)
67005e24:	3c056701 	lui	a1,0x6701
67005e28:	24b25ec4 	addiu	s2,a1,24260
67005e2c:	8c440020 	lw	a0,32(v0)
67005e30:	8e450684 	lw	a1,1668(s2)
67005e34:	0dc04614 	jal	67011850 <strcmp>
67005e38:	00409821 	move	s3,v0
67005e3c:	10400017 	beqz	v0,67005e9c <_item_cb+0xe0>
67005e40:	3c086701 	lui	t0,0x6701
67005e44:	8e460684 	lw	a2,1668(s2)
67005e48:	ae660020 	sw	a2,32(s3)
67005e4c:	8e04000c 	lw	a0,12(s0)
67005e50:	02202821 	move	a1,s1
67005e54:	0dc03679 	jal	6700d9e4 <menu_set_item>
67005e58:	02603021 	move	a2,s3
67005e5c:	0dc03688 	jal	6700da20 <menuview_paint>
67005e60:	02002021 	move	a0,s0
67005e64:	1000ffe2 	b	67005df0 <_item_cb+0x34>
67005e68:	8fbf0040 	lw	ra,64(sp)
67005e6c:	0dc0174b 	jal	67005d2c <_menu_deinit>
67005e70:	00000000 	nop
67005e74:	02002021 	move	a0,s0
67005e78:	0dc0026a 	jal	670009a8 <setting_list_menu_advanced_enter>
67005e7c:	24050001 	li	a1,1
67005e80:	8fbf0040 	lw	ra,64(sp)
67005e84:	8fb3003c 	lw	s3,60(sp)
67005e88:	8fb20038 	lw	s2,56(sp)
67005e8c:	8fb10034 	lw	s1,52(sp)
67005e90:	8fb00030 	lw	s0,48(sp)
67005e94:	03e00008 	jr	ra
67005e98:	27bd0048 	addiu	sp,sp,72
67005e9c:	3c076701 	lui	a3,0x6701
67005ea0:	25043794 	addiu	a0,t0,14228
67005ea4:	0dc042fe 	jal	67010bf8 <fopen>
67005ea8:	24e537bc 	addiu	a1,a3,14268
67005eac:	10400012 	beqz	v0,67005ef8 <_item_cb+0x13c>
67005eb0:	00409021 	move	s2,v0
67005eb4:	24050020 	li	a1,32
67005eb8:	00403021 	move	a2,v0
67005ebc:	0dc04304 	jal	67010c10 <fgets>
67005ec0:	27a40010 	addiu	a0,sp,16
67005ec4:	0dc04301 	jal	67010c04 <fclose>
67005ec8:	02402021 	move	a0,s2
67005ecc:	0dc0462a 	jal	670118a8 <strlen>
67005ed0:	27a40010 	addiu	a0,sp,16
67005ed4:	27a50010 	addiu	a1,sp,16
67005ed8:	00454821 	addu	t1,v0,a1
67005edc:	3c0b6701 	lui	t3,0x6701
67005ee0:	a120fffe 	sb	zero,-2(t1)
67005ee4:	256437c0 	addiu	a0,t3,14272
67005ee8:	0dc047e8 	jal	67011fa0 <printf>
67005eec:	ae650020 	sw	a1,32(s3)
67005ef0:	1000ffd7 	b	67005e50 <_item_cb+0x94>
67005ef4:	8e04000c 	lw	a0,12(s0)
67005ef8:	3c0a6701 	lui	t2,0x6701
67005efc:	254537d0 	addiu	a1,t2,14288
67005f00:	0dc0461f 	jal	6701187c <strcpy>
67005f04:	27a40010 	addiu	a0,sp,16
67005f08:	27a50010 	addiu	a1,sp,16
67005f0c:	3c0b6701 	lui	t3,0x6701
67005f10:	ae650020 	sw	a1,32(s3)
67005f14:	0dc047e8 	jal	67011fa0 <printf>
67005f18:	256437c0 	addiu	a0,t3,14272
67005f1c:	1000ffcc 	b	67005e50 <_item_cb+0x94>
67005f20:	8e04000c 	lw	a0,12(s0)

67005f24 <_get_storage_info>:
67005f24:	27bdff98 	addiu	sp,sp,-104
67005f28:	afb20060 	sw	s2,96(sp)
67005f2c:	afb1005c 	sw	s1,92(sp)
67005f30:	afb00058 	sw	s0,88(sp)
67005f34:	afbf0064 	sw	ra,100(sp)
67005f38:	00a08821 	move	s1,a1
67005f3c:	00809021 	move	s2,a0
67005f40:	10a0006f 	beqz	a1,67006100 <_get_storage_info+0x1dc>
67005f44:	24100001 	li	s0,1
67005f48:	0dc04310 	jal	67010c40 <statfs>
67005f4c:	27a50020 	addiu	a1,sp,32
67005f50:	04400082 	bltz	v0,6700615c <_get_storage_info+0x238>
67005f54:	00000000 	nop
67005f58:	8faf0024 	lw	t7,36(sp)
67005f5c:	8fad002c 	lw	t5,44(sp)
67005f60:	00007021 	move	t6,zero
67005f64:	01af0019 	multu	t5,t7
67005f68:	00002821 	move	a1,zero
67005f6c:	00001010 	mfhi	v0
67005f70:	00004012 	mflo	t0
67005f74:	71ae1802 	mul	v1,t5,t6
67005f78:	71e5f802 	mul	ra,t7,a1
67005f7c:	8fb80034 	lw	t8,52(sp)
67005f80:	0062c821 	addu	t9,v1,v0
67005f84:	00009021 	move	s2,zero
67005f88:	03f94821 	addu	t1,ra,t9
67005f8c:	ae380010 	sw	t8,16(s1)
67005f90:	ae320014 	sw	s2,20(s1)
67005f94:	ae2f0000 	sw	t7,0(s1)
67005f98:	ae2e0004 	sw	t6,4(s1)
67005f9c:	ae2d0008 	sw	t5,8(s1)
67005fa0:	1520003b 	bnez	t1,67006090 <_get_storage_info+0x16c>
67005fa4:	ae25000c 	sw	a1,12(s1)
67005fa8:	11200035 	beqz	t1,67006080 <_get_storage_info+0x15c>
67005fac:	3c0a000f 	lui	t2,0xf
67005fb0:	55200006 	bnezl	t1,67005fcc <_get_storage_info+0xa8>
67005fb4:	00082a82 	srl	a1,t0,0xa
67005fb8:	15200043 	bnez	t1,670060c8 <_get_storage_info+0x1a4>
67005fbc:	2d060400 	sltiu	a2,t0,1024
67005fc0:	14c00042 	bnez	a2,670060cc <_get_storage_info+0x1a8>
67005fc4:	3c0e6701 	lui	t6,0x6701
67005fc8:	00082a82 	srl	a1,t0,0xa
67005fcc:	00096d80 	sll	t5,t1,0x16
67005fd0:	3c096701 	lui	t1,0x6701
67005fd4:	00ad3025 	or	a2,a1,t5
67005fd8:	252537f0 	addiu	a1,t1,14320
67005fdc:	0dc04324 	jal	67010c90 <sprintf>
67005fe0:	26240018 	addiu	a0,s1,24
67005fe4:	8e220010 	lw	v0,16(s1)
67005fe8:	8e390000 	lw	t9,0(s1)
67005fec:	8e270004 	lw	a3,4(s1)
67005ff0:	00590019 	multu	v0,t9
67005ff4:	8e380014 	lw	t8,20(s1)
67005ff8:	0000f810 	mfhi	ra
67005ffc:	00003012 	mflo	a2
67006000:	70471802 	mul	v1,v0,a3
67006004:	73389002 	mul	s2,t9,t8
67006008:	007f7821 	addu	t7,v1,ra
6700600c:	024f3821 	addu	a3,s2,t7
67006010:	14e00025 	bnez	a3,670060a8 <_get_storage_info+0x184>
67006014:	00065d02 	srl	t3,a2,0x14
67006018:	14e00005 	bnez	a3,67006030 <_get_storage_info+0x10c>
6700601c:	3c08000f 	lui	t0,0xf
67006020:	350affff 	ori	t2,t0,0xffff
67006024:	0146202b 	sltu	a0,t2,a2
67006028:	14800020 	bnez	a0,670060ac <_get_storage_info+0x188>
6700602c:	00076300 	sll	t4,a3,0xc
67006030:	54e00006 	bnezl	a3,6700604c <_get_storage_info+0x128>
67006034:	00063282 	srl	a2,a2,0xa
67006038:	14e0002b 	bnez	a3,670060e8 <_get_storage_info+0x1c4>
6700603c:	2cc90400 	sltiu	t1,a2,1024
67006040:	1520002a 	bnez	t1,670060ec <_get_storage_info+0x1c8>
67006044:	3c0e6701 	lui	t6,0x6701
67006048:	00063282 	srl	a2,a2,0xa
6700604c:	00076d80 	sll	t5,a3,0x16
67006050:	3c056701 	lui	a1,0x6701
67006054:	00cd3025 	or	a2,a2,t5
67006058:	26240038 	addiu	a0,s1,56
6700605c:	0dc04324 	jal	67010c90 <sprintf>
67006060:	24a537f0 	addiu	a1,a1,14320
67006064:	02001021 	move	v0,s0
67006068:	8fbf0064 	lw	ra,100(sp)
6700606c:	8fb20060 	lw	s2,96(sp)
67006070:	8fb1005c 	lw	s1,92(sp)
67006074:	8fb00058 	lw	s0,88(sp)
67006078:	03e00008 	jr	ra
6700607c:	27bd0068 	addiu	sp,sp,104
67006080:	3544ffff 	ori	a0,t2,0xffff
67006084:	0088382b 	sltu	a3,a0,t0
67006088:	10e0ffc9 	beqz	a3,67005fb0 <_get_storage_info+0x8c>
6700608c:	00000000 	nop
67006090:	00085d02 	srl	t3,t0,0x14
67006094:	00096300 	sll	t4,t1,0xc
67006098:	3c086701 	lui	t0,0x6701
6700609c:	016c3025 	or	a2,t3,t4
670060a0:	1000ffce 	b	67005fdc <_get_storage_info+0xb8>
670060a4:	250537f8 	addiu	a1,t0,14328
670060a8:	00076300 	sll	t4,a3,0xc
670060ac:	26240038 	addiu	a0,s1,56
670060b0:	3c116701 	lui	s1,0x6701
670060b4:	016c3025 	or	a2,t3,t4
670060b8:	0dc04324 	jal	67010c90 <sprintf>
670060bc:	262537f8 	addiu	a1,s1,14328
670060c0:	1000ffe9 	b	67006068 <_get_storage_info+0x144>
670060c4:	02001021 	move	v0,s0
670060c8:	3c0e6701 	lui	t6,0x6701
670060cc:	25c537e8 	addiu	a1,t6,14312
670060d0:	01003021 	move	a2,t0
670060d4:	01203821 	move	a3,t1
670060d8:	0dc04324 	jal	67010c90 <sprintf>
670060dc:	26240018 	addiu	a0,s1,24
670060e0:	1000ffc1 	b	67005fe8 <_get_storage_info+0xc4>
670060e4:	8e220010 	lw	v0,16(s1)
670060e8:	3c0e6701 	lui	t6,0x6701
670060ec:	26240038 	addiu	a0,s1,56
670060f0:	0dc04324 	jal	67010c90 <sprintf>
670060f4:	25c537e8 	addiu	a1,t6,14312
670060f8:	1000ffdb 	b	67006068 <_get_storage_info+0x144>
670060fc:	02001021 	move	v0,s0
67006100:	0dc042c8 	jal	67010b20 <__errno>
67006104:	00000000 	nop
67006108:	0dc042bf 	jal	67010afc <getpid>
6700610c:	00408021 	move	s0,v0
67006110:	8e050000 	lw	a1,0(s0)
67006114:	3c036701 	lui	v1,0x6701
67006118:	3c046701 	lui	a0,0x6701
6700611c:	3c076701 	lui	a3,0x6701
67006120:	00403021 	move	a2,v0
67006124:	24080148 	li	t0,328
67006128:	24622420 	addiu	v0,v1,9248
6700612c:	24843800 	addiu	a0,a0,14336
67006130:	24e73848 	addiu	a3,a3,14408
67006134:	afa80010 	sw	t0,16(sp)
67006138:	0dc047e8 	jal	67011fa0 <printf>
6700613c:	afa20014 	sw	v0,20(sp)
67006140:	8fbf0064 	lw	ra,100(sp)
67006144:	8fb20060 	lw	s2,96(sp)
67006148:	8fb1005c 	lw	s1,92(sp)
6700614c:	8fb00058 	lw	s0,88(sp)
67006150:	00001021 	move	v0,zero
67006154:	03e00008 	jr	ra
67006158:	27bd0068 	addiu	sp,sp,104
6700615c:	0dc042c8 	jal	67010b20 <__errno>
67006160:	00000000 	nop
67006164:	0dc042bf 	jal	67010afc <getpid>
67006168:	00408021 	move	s0,v0
6700616c:	8e050000 	lw	a1,0(s0)
67006170:	3c066701 	lui	a2,0x6701
67006174:	3c0c6701 	lui	t4,0x6701
67006178:	3c0a6701 	lui	t2,0x6701
6700617c:	24c43864 	addiu	a0,a2,14436
67006180:	240b014e 	li	t3,334
67006184:	25492420 	addiu	t1,t2,9248
67006188:	00403021 	move	a2,v0
6700618c:	25873848 	addiu	a3,t4,14408
67006190:	afab0010 	sw	t3,16(sp)
67006194:	afa90014 	sw	t1,20(sp)
67006198:	afb20018 	sw	s2,24(sp)
6700619c:	0dc047e8 	jal	67011fa0 <printf>
670061a0:	00008021 	move	s0,zero
670061a4:	afa00024 	sw	zero,36(sp)
670061a8:	afa0002c 	sw	zero,44(sp)
670061ac:	1000ff6a 	b	67005f58 <_get_storage_info+0x34>
670061b0:	afa00034 	sw	zero,52(sp)

670061b4 <setting_list_menu_info_enter>:
670061b4:	27bdfe20 	addiu	sp,sp,-480
670061b8:	afb501d4 	sw	s5,468(sp)
670061bc:	27b50020 	addiu	s5,sp,32
670061c0:	afb601d8 	sw	s6,472(sp)
670061c4:	afb401d0 	sw	s4,464(sp)
670061c8:	afb301cc 	sw	s3,460(sp)
670061cc:	0080a021 	move	s4,a0
670061d0:	00a0b021 	move	s6,a1
670061d4:	02a02021 	move	a0,s5
670061d8:	00002821 	move	a1,zero
670061dc:	240601a0 	li	a2,416
670061e0:	3c136702 	lui	s3,0x6702
670061e4:	afbf01dc 	sw	ra,476(sp)
670061e8:	afb201c8 	sw	s2,456(sp)
670061ec:	afb101c4 	sw	s1,452(sp)
670061f0:	afb001c0 	sw	s0,448(sp)
670061f4:	afa00018 	sw	zero,24(sp)
670061f8:	0dc04748 	jal	67011d20 <memset>
670061fc:	afa0001c 	sw	zero,28(sp)
67006200:	8e6395f8 	lw	v1,-27144(s3)
67006204:	14600086 	bnez	v1,67006420 <setting_list_menu_info_enter+0x26c>
67006208:	8e6595f8 	lw	a1,-27144(s3)
6700620c:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
67006210:	00000000 	nop
67006214:	1040009d 	beqz	v0,6700648c <setting_list_menu_info_enter+0x2d8>
67006218:	00000000 	nop
6700621c:	3c05aa28 	lui	a1,0xaa28
67006220:	00402021 	move	a0,v0
67006224:	0dc036fc 	jal	6700dbf0 <get_scene_child>
67006228:	34a52f99 	ori	a1,a1,0x2f99
6700622c:	104000ab 	beqz	v0,670064dc <setting_list_menu_info_enter+0x328>
67006230:	00409021 	move	s2,v0
67006234:	3c196701 	lui	t9,0x6701
67006238:	27305014 	addiu	s0,t9,20500
6700623c:	02002021 	move	a0,s0
67006240:	0dc00008 	jal	67000020 <setting_cfg_init>
67006244:	24050008 	li	a1,8
67006248:	02002021 	move	a0,s0
6700624c:	0dc000ee 	jal	670003b8 <setting_cfg_read_all>
67006250:	24050008 	li	a1,8
67006254:	8e0f0048 	lw	t7,72(s0)
67006258:	3c186701 	lui	t8,0x6701
6700625c:	11e00089 	beqz	t7,67006484 <setting_list_menu_info_enter+0x2d0>
67006260:	27116b0c 	addiu	s1,t8,27404
67006264:	8e1f0098 	lw	ra,152(s0)
67006268:	53e00001 	beqzl	ra,67006270 <setting_list_menu_info_enter+0xbc>
6700626c:	ae200038 	sw	zero,56(s1)
67006270:	8e0300e8 	lw	v1,232(s0)
67006274:	50600001 	beqzl	v1,6700627c <setting_list_menu_info_enter+0xc8>
67006278:	ae200058 	sw	zero,88(s1)
6700627c:	8e070138 	lw	a3,312(s0)
67006280:	50e00001 	beqzl	a3,67006288 <setting_list_menu_info_enter+0xd4>
67006284:	ae200078 	sw	zero,120(s1)
67006288:	8e040188 	lw	a0,392(s0)
6700628c:	50800001 	beqzl	a0,67006294 <setting_list_menu_info_enter+0xe0>
67006290:	ae200098 	sw	zero,152(s1)
67006294:	8e0501d8 	lw	a1,472(s0)
67006298:	50a00001 	beqzl	a1,670062a0 <setting_list_menu_info_enter+0xec>
6700629c:	ae2000b8 	sw	zero,184(s1)
670062a0:	8e020228 	lw	v0,552(s0)
670062a4:	50400001 	beqzl	v0,670062ac <setting_list_menu_info_enter+0xf8>
670062a8:	ae2000d8 	sw	zero,216(s1)
670062ac:	8e060278 	lw	a2,632(s0)
670062b0:	50c00001 	beqzl	a2,670062b8 <setting_list_menu_info_enter+0x104>
670062b4:	ae2000f8 	sw	zero,248(s1)
670062b8:	02002021 	move	a0,s0
670062bc:	0dc0005c 	jal	67000170 <setting_cfg_deinit>
670062c0:	24050008 	li	a1,8
670062c4:	02a03021 	move	a2,s5
670062c8:	02402021 	move	a0,s2
670062cc:	02202821 	move	a1,s1
670062d0:	0dc02cb0 	jal	6700b2c0 <menu_load_item_resource>
670062d4:	24070008 	li	a3,8
670062d8:	3c0c6701 	lui	t4,0x6701
670062dc:	258b5ec4 	addiu	t3,t4,24260
670062e0:	8d690684 	lw	t1,1668(t3)
670062e4:	8d6a0634 	lw	t2,1588(t3)
670062e8:	8e280058 	lw	t0,88(s1)
670062ec:	24060001 	li	a2,1
670062f0:	00408021 	move	s0,v0
670062f4:	afaa0040 	sw	t2,64(sp)
670062f8:	11060084 	beq	t0,a2,6700650c <setting_list_menu_info_enter+0x358>
670062fc:	afa90074 	sw	t1,116(sp)
67006300:	8e320078 	lw	s2,120(s1)
67006304:	52460082 	beql	s2,a2,67006510 <setting_list_menu_info_enter+0x35c>
67006308:	3c096701 	lui	t1,0x6701
6700630c:	8e2a0098 	lw	t2,152(s1)
67006310:	24030001 	li	v1,1
67006314:	114300a4 	beq	t2,v1,670065a8 <setting_list_menu_info_enter+0x3f4>
67006318:	3c066701 	lui	a2,0x6701
6700631c:	8e2b00b8 	lw	t3,184(s1)
67006320:	116300a2 	beq	t3,v1,670065ac <setting_list_menu_info_enter+0x3f8>
67006324:	3c026702 	lui	v0,0x6702
67006328:	8e2800d8 	lw	t0,216(s1)
6700632c:	24030001 	li	v1,1
67006330:	5103008a 	beql	t0,v1,6700655c <setting_list_menu_info_enter+0x3a8>
67006334:	3c036702 	lui	v1,0x6702
67006338:	8e2900f8 	lw	t1,248(s1)
6700633c:	11230087 	beq	t1,v1,6700655c <setting_list_menu_info_enter+0x3a8>
67006340:	3c036702 	lui	v1,0x6702
67006344:	0dc03664 	jal	6700d990 <menu_create>
67006348:	00000000 	nop
6700634c:	1440002b 	bnez	v0,670063fc <setting_list_menu_info_enter+0x248>
67006350:	ae6295f8 	sw	v0,-27144(s3)
67006354:	0dc042c8 	jal	67010b20 <__errno>
67006358:	3c146701 	lui	s4,0x6701
6700635c:	0dc042bf 	jal	67010afc <getpid>
67006360:	0040a821 	move	s5,v0
67006364:	3c136701 	lui	s3,0x6701
67006368:	8ea50000 	lw	a1,0(s5)
6700636c:	26842c64 	addiu	a0,s4,11364
67006370:	00403021 	move	a2,v0
67006374:	26673848 	addiu	a3,s3,14408
67006378:	240300aa 	li	v1,170
6700637c:	3c0e6701 	lui	t6,0x6701
67006380:	25cd2454 	addiu	t5,t6,9300
67006384:	afa30010 	sw	v1,16(sp)
67006388:	0dc047e8 	jal	67011fa0 <printf>
6700638c:	afad0014 	sw	t5,20(sp)
67006390:	0dc042c8 	jal	67010b20 <__errno>
67006394:	00000000 	nop
67006398:	0dc042bf 	jal	67010afc <getpid>
6700639c:	00409021 	move	s2,v0
670063a0:	8e450000 	lw	a1,0(s2)
670063a4:	3c0c6701 	lui	t4,0x6701
670063a8:	3c0b6701 	lui	t3,0x6701
670063ac:	3c096701 	lui	t1,0x6701
670063b0:	240a0053 	li	t2,83
670063b4:	25282434 	addiu	t0,t1,9268
670063b8:	25842cf8 	addiu	a0,t4,11512
670063bc:	00403021 	move	a2,v0
670063c0:	25673848 	addiu	a3,t3,14408
670063c4:	afaa0010 	sw	t2,16(sp)
670063c8:	0dc047e8 	jal	67011fa0 <printf>
670063cc:	afa80014 	sw	t0,20(sp)
670063d0:	8fbf01dc 	lw	ra,476(sp)
670063d4:	8fb601d8 	lw	s6,472(sp)
670063d8:	8fb501d4 	lw	s5,468(sp)
670063dc:	8fb401d0 	lw	s4,464(sp)
670063e0:	8fb301cc 	lw	s3,460(sp)
670063e4:	8fb201c8 	lw	s2,456(sp)
670063e8:	8fb101c4 	lw	s1,452(sp)
670063ec:	8fb001c0 	lw	s0,448(sp)
670063f0:	00001021 	move	v0,zero
670063f4:	03e00008 	jr	ra
670063f8:	27bd01e0 	addiu	sp,sp,480
670063fc:	00402021 	move	a0,v0
67006400:	02a02821 	move	a1,s5
67006404:	02003021 	move	a2,s0
67006408:	0dc0367f 	jal	6700d9fc <menu_append_items>
6700640c:	3c106702 	lui	s0,0x6702
67006410:	8e0495f8 	lw	a0,-27144(s0)
67006414:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
67006418:	00002821 	move	a1,zero
6700641c:	8e6595f8 	lw	a1,-27144(s3)
67006420:	0dc0369a 	jal	6700da68 <menuview_set_menu>
67006424:	02802021 	move	a0,s4
67006428:	3c106701 	lui	s0,0x6701
6700642c:	2405000d 	li	a1,13
67006430:	0dc0368e 	jal	6700da38 <menuview_load_style>
67006434:	02802021 	move	a0,s4
67006438:	8e026b08 	lw	v0,27400(s0)
6700643c:	2405ffff 	li	a1,-1
67006440:	1045001e 	beq	v0,a1,670064bc <setting_list_menu_info_enter+0x308>
67006444:	3c086700 	lui	t0,0x6700
67006448:	02802021 	move	a0,s4
6700644c:	02c02821 	move	a1,s6
67006450:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
67006454:	3c166702 	lui	s6,0x6702
67006458:	8ec295f8 	lw	v0,-27144(s6)
6700645c:	8fbf01dc 	lw	ra,476(sp)
67006460:	8fb601d8 	lw	s6,472(sp)
67006464:	8fb501d4 	lw	s5,468(sp)
67006468:	8fb401d0 	lw	s4,464(sp)
6700646c:	8fb301cc 	lw	s3,460(sp)
67006470:	8fb201c8 	lw	s2,456(sp)
67006474:	8fb101c4 	lw	s1,452(sp)
67006478:	8fb001c0 	lw	s0,448(sp)
6700647c:	03e00008 	jr	ra
67006480:	27bd01e0 	addiu	sp,sp,480
67006484:	1000ff77 	b	67006264 <setting_list_menu_info_enter+0xb0>
67006488:	ae200018 	sw	zero,24(s1)
6700648c:	0dc042c8 	jal	67010b20 <__errno>
67006490:	00000000 	nop
67006494:	0dc042bf 	jal	67010afc <getpid>
67006498:	00408021 	move	s0,v0
6700649c:	3c046701 	lui	a0,0x6701
670064a0:	3c076701 	lui	a3,0x6701
670064a4:	8e050000 	lw	a1,0(s0)
670064a8:	24842cbc 	addiu	a0,a0,11452
670064ac:	00403021 	move	a2,v0
670064b0:	24e73848 	addiu	a3,a3,14408
670064b4:	1000ffb1 	b	6700637c <setting_list_menu_info_enter+0x1c8>
670064b8:	2403007b 	li	v1,123
670064bc:	25065d2c 	addiu	a2,t0,23852
670064c0:	02802021 	move	a0,s4
670064c4:	27a50018 	addiu	a1,sp,24
670064c8:	afa60018 	sw	a2,24(sp)
670064cc:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
670064d0:	afa0001c 	sw	zero,28(sp)
670064d4:	1000ffdc 	b	67006448 <setting_list_menu_info_enter+0x294>
670064d8:	ae026b08 	sw	v0,27400(s0)
670064dc:	0dc042c8 	jal	67010b20 <__errno>
670064e0:	00000000 	nop
670064e4:	0dc042bf 	jal	67010afc <getpid>
670064e8:	00408821 	move	s1,v0
670064ec:	3c066701 	lui	a2,0x6701
670064f0:	24c438a4 	addiu	a0,a2,14500
670064f4:	8e250000 	lw	a1,0(s1)
670064f8:	00403021 	move	a2,v0
670064fc:	3c026701 	lui	v0,0x6701
67006500:	24473848 	addiu	a3,v0,14408
67006504:	1000ff9d 	b	6700637c <setting_list_menu_info_enter+0x1c8>
67006508:	24030083 	li	v1,131
6700650c:	3c096701 	lui	t1,0x6701
67006510:	3c086702 	lui	t0,0x6702
67006514:	25242f9c 	addiu	a0,t1,12188
67006518:	0dc017c9 	jal	67005f24 <_get_storage_info>
6700651c:	250596b0 	addiu	a1,t0,-26960
67006520:	8e24005c 	lw	a0,92(s1)
67006524:	8e26007c 	lw	a2,124(s1)
67006528:	24030034 	li	v1,52
6700652c:	70c31002 	mul	v0,a2,v1
67006530:	70832802 	mul	a1,a0,v1
67006534:	27a70018 	addiu	a3,sp,24
67006538:	3c1f6702 	lui	ra,0x6702
6700653c:	3c0f6702 	lui	t7,0x6702
67006540:	00476821 	addu	t5,v0,a3
67006544:	00a7c021 	addu	t8,a1,a3
67006548:	27f996c8 	addiu	t9,ra,-26936
6700654c:	25ee96e8 	addiu	t6,t7,-26904
67006550:	af190028 	sw	t9,40(t8)
67006554:	1000ff6d 	b	6700630c <setting_list_menu_info_enter+0x158>
67006558:	adae0028 	sw	t6,40(t5)
6700655c:	3c046701 	lui	a0,0x6701
67006560:	248430a4 	addiu	a0,a0,12452
67006564:	0dc017c9 	jal	67005f24 <_get_storage_info>
67006568:	24659600 	addiu	a1,v1,-27136
6700656c:	8e2700fc 	lw	a3,252(s1)
67006570:	8e3900dc 	lw	t9,220(s1)
67006574:	24180034 	li	t8,52
67006578:	70f8f802 	mul	ra,a3,t8
6700657c:	73387802 	mul	t7,t9,t8
67006580:	27ae0018 	addiu	t6,sp,24
67006584:	3c0d6702 	lui	t5,0x6702
67006588:	3c0b6702 	lui	t3,0x6702
6700658c:	03ee8821 	addu	s1,ra,t6
67006590:	01ee6021 	addu	t4,t7,t6
67006594:	25b29618 	addiu	s2,t5,-27112
67006598:	256a9638 	addiu	t2,t3,-27080
6700659c:	ad920028 	sw	s2,40(t4)
670065a0:	1000ff68 	b	67006344 <setting_list_menu_info_enter+0x190>
670065a4:	ae2a0028 	sw	t2,40(s1)
670065a8:	3c026702 	lui	v0,0x6702
670065ac:	24c43084 	addiu	a0,a2,12420
670065b0:	0dc017c9 	jal	67005f24 <_get_storage_info>
670065b4:	24459658 	addiu	a1,v0,-27048
670065b8:	8e23009c 	lw	v1,156(s1)
670065bc:	8e2500bc 	lw	a1,188(s1)
670065c0:	24070034 	li	a3,52
670065c4:	70a72002 	mul	a0,a1,a3
670065c8:	7067f802 	mul	ra,v1,a3
670065cc:	27b90018 	addiu	t9,sp,24
670065d0:	3c186702 	lui	t8,0x6702
670065d4:	3c0d6702 	lui	t5,0x6702
670065d8:	00996021 	addu	t4,a0,t9
670065dc:	03f97021 	addu	t6,ra,t9
670065e0:	270f9670 	addiu	t7,t8,-27024
670065e4:	25b29690 	addiu	s2,t5,-26992
670065e8:	adcf0028 	sw	t7,40(t6)
670065ec:	1000ff4e 	b	67006328 <setting_list_menu_info_enter+0x174>
670065f0:	ad920028 	sw	s2,40(t4)

670065f4 <_menu_init>:
670065f4:	27bdfdc0 	addiu	sp,sp,-576
670065f8:	afb30224 	sw	s3,548(sp)
670065fc:	afbf023c 	sw	ra,572(sp)
67006600:	afbe0238 	sw	s8,568(sp)
67006604:	afb70234 	sw	s7,564(sp)
67006608:	afb60230 	sw	s6,560(sp)
6700660c:	afb5022c 	sw	s5,556(sp)
67006610:	afb40228 	sw	s4,552(sp)
67006614:	afb20220 	sw	s2,544(sp)
67006618:	afb1021c 	sw	s1,540(sp)
6700661c:	afb00218 	sw	s0,536(sp)
67006620:	3c136702 	lui	s3,0x6702
67006624:	8e629788 	lw	v0,-26744(s3)
67006628:	1040000e 	beqz	v0,67006664 <_menu_init+0x70>
6700662c:	24030001 	li	v1,1
67006630:	8fbf023c 	lw	ra,572(sp)
67006634:	8fbe0238 	lw	s8,568(sp)
67006638:	8fb70234 	lw	s7,564(sp)
6700663c:	8fb60230 	lw	s6,560(sp)
67006640:	8fb5022c 	lw	s5,556(sp)
67006644:	8fb40228 	lw	s4,552(sp)
67006648:	8fb30224 	lw	s3,548(sp)
6700664c:	8fb20220 	lw	s2,544(sp)
67006650:	8fb1021c 	lw	s1,540(sp)
67006654:	8fb00218 	lw	s0,536(sp)
67006658:	00601021 	move	v0,v1
6700665c:	03e00008 	jr	ra
67006660:	27bd0240 	addiu	sp,sp,576
67006664:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
67006668:	00000000 	nop
6700666c:	10400030 	beqz	v0,67006730 <_menu_init+0x13c>
67006670:	3c057e66 	lui	a1,0x7e66
67006674:	00402021 	move	a0,v0
67006678:	0dc036fc 	jal	6700dbf0 <get_scene_child>
6700667c:	34a5a65d 	ori	a1,a1,0xa65d
67006680:	10400049 	beqz	v0,670067a8 <_menu_init+0x1b4>
67006684:	00409021 	move	s2,v0
67006688:	3c0816fc 	lui	t0,0x16fc
6700668c:	35057b2f 	ori	a1,t0,0x7b2f
67006690:	0dc03700 	jal	6700dc00 <get_resgroup_child>
67006694:	00402021 	move	a0,v0
67006698:	10400006 	beqz	v0,670066b4 <_menu_init+0xc0>
6700669c:	3c096702 	lui	t1,0x6702
670066a0:	904d0013 	lbu	t5,19(v0)
670066a4:	904c0012 	lbu	t4,18(v0)
670066a8:	000d5a00 	sll	t3,t5,0x8
670066ac:	016c5025 	or	t2,t3,t4
670066b0:	ad2a9794 	sw	t2,-26732(t1)
670066b4:	3c0e6701 	lui	t6,0x6701
670066b8:	25d66c0c 	addiu	s6,t6,27660
670066bc:	02c08021 	move	s0,s6
670066c0:	24110004 	li	s1,4
670066c4:	8e050000 	lw	a1,0(s0)
670066c8:	0dc03700 	jal	6700dc00 <get_resgroup_child>
670066cc:	02402021 	move	a0,s2
670066d0:	10400006 	beqz	v0,670066ec <_menu_init+0xf8>
670066d4:	2631ffff 	addiu	s1,s1,-1
670066d8:	9057001e 	lbu	s7,30(v0)
670066dc:	9055001d 	lbu	s5,29(v0)
670066e0:	0017a200 	sll	s4,s7,0x8
670066e4:	02957825 	or	t7,s4,s5
670066e8:	a60f0004 	sh	t7,4(s0)
670066ec:	0621fff5 	bgez	s1,670066c4 <_menu_init+0xd0>
670066f0:	26100008 	addiu	s0,s0,8
670066f4:	0dc03664 	jal	6700d990 <menu_create>
670066f8:	00000000 	nop
670066fc:	14400036 	bnez	v0,670067d8 <_menu_init+0x1e4>
67006700:	ae629788 	sw	v0,-26744(s3)
67006704:	0dc042c8 	jal	67010b20 <__errno>
67006708:	3c136701 	lui	s3,0x6701
6700670c:	0dc042bf 	jal	67010afc <getpid>
67006710:	0040b021 	move	s6,v0
67006714:	3c126701 	lui	s2,0x6701
67006718:	8ec50000 	lw	a1,0(s6)
6700671c:	26642c64 	addiu	a0,s3,11364
67006720:	00403021 	move	a2,v0
67006724:	264738e4 	addiu	a3,s2,14564
67006728:	1000000c 	b	6700675c <_menu_init+0x168>
6700672c:	240300a1 	li	v1,161
67006730:	0dc042c8 	jal	67010b20 <__errno>
67006734:	00000000 	nop
67006738:	0dc042bf 	jal	67010afc <getpid>
6700673c:	00408021 	move	s0,v0
67006740:	3c046701 	lui	a0,0x6701
67006744:	3c076701 	lui	a3,0x6701
67006748:	8e050000 	lw	a1,0(s0)
6700674c:	24842cbc 	addiu	a0,a0,11452
67006750:	00403021 	move	a2,v0
67006754:	24e738e4 	addiu	a3,a3,14564
67006758:	24030089 	li	v1,137
6700675c:	3c196701 	lui	t9,0x6701
67006760:	27382460 	addiu	t8,t9,9312
67006764:	afa30010 	sw	v1,16(sp)
67006768:	0dc047e8 	jal	67011fa0 <printf>
6700676c:	afb80014 	sw	t8,20(sp)
67006770:	00001821 	move	v1,zero
67006774:	8fbf023c 	lw	ra,572(sp)
67006778:	8fbe0238 	lw	s8,568(sp)
6700677c:	8fb70234 	lw	s7,564(sp)
67006780:	8fb60230 	lw	s6,560(sp)
67006784:	8fb5022c 	lw	s5,556(sp)
67006788:	8fb40228 	lw	s4,552(sp)
6700678c:	8fb30224 	lw	s3,548(sp)
67006790:	8fb20220 	lw	s2,544(sp)
67006794:	8fb1021c 	lw	s1,540(sp)
67006798:	8fb00218 	lw	s0,536(sp)
6700679c:	00601021 	move	v0,v1
670067a0:	03e00008 	jr	ra
670067a4:	27bd0240 	addiu	sp,sp,576
670067a8:	0dc042c8 	jal	67010b20 <__errno>
670067ac:	00000000 	nop
670067b0:	0dc042bf 	jal	67010afc <getpid>
670067b4:	00408821 	move	s1,v0
670067b8:	3c066701 	lui	a2,0x6701
670067bc:	3c036701 	lui	v1,0x6701
670067c0:	8e250000 	lw	a1,0(s1)
670067c4:	24c43904 	addiu	a0,a2,14596
670067c8:	246738e4 	addiu	a3,v1,14564
670067cc:	00403021 	move	a2,v0
670067d0:	1000ffe2 	b	6700675c <_menu_init+0x168>
670067d4:	24030091 	li	v1,145
670067d8:	27b00018 	addiu	s0,sp,24
670067dc:	02002021 	move	a0,s0
670067e0:	00002821 	move	a1,zero
670067e4:	24060200 	li	a2,512
670067e8:	0dc04748 	jal	67011d20 <memset>
670067ec:	3c1e6701 	lui	s8,0x6701
670067f0:	3c176702 	lui	s7,0x6702
670067f4:	27c43948 	addiu	a0,s8,14664
670067f8:	02002821 	move	a1,s0
670067fc:	24060200 	li	a2,512
67006800:	02e0f021 	move	s8,s7
67006804:	0000a821 	move	s5,zero
67006808:	0dc047d8 	jal	67011f60 <get_config>
6700680c:	0000a021 	move	s4,zero
67006810:	044000eb 	bltz	v0,67006bc0 <_menu_init+0x5cc>
67006814:	00000000 	nop
67006818:	83a20018 	lb	v0,24(sp)
6700681c:	1040005e 	beqz	v0,67006998 <_menu_init+0x3a4>
67006820:	02009021 	move	s2,s0
67006824:	104000a5 	beqz	v0,67006abc <_menu_init+0x4c8>
67006828:	02408021 	move	s0,s2
6700682c:	38480020 	xori	t0,v0,0x20
67006830:	2449fff7 	addiu	t1,v0,-9
67006834:	2d260005 	sltiu	a2,t1,5
67006838:	2d030001 	sltiu	v1,t0,1
6700683c:	00c32825 	or	a1,a2,v1
67006840:	50a0000b 	beqzl	a1,67006870 <_menu_init+0x27c>
67006844:	82440000 	lb	a0,0(s2)
67006848:	26100001 	addiu	s0,s0,1
6700684c:	82040000 	lb	a0,0(s0)
67006850:	248dfff7 	addiu	t5,a0,-9
67006854:	388c0020 	xori	t4,a0,0x20
67006858:	2daa0005 	sltiu	t2,t5,5
6700685c:	2d8b0001 	sltiu	t3,t4,1
67006860:	1080000c 	beqz	a0,67006894 <_menu_init+0x2a0>
67006864:	014b1825 	or	v1,t2,t3
67006868:	5460fff8 	bnezl	v1,6700684c <_menu_init+0x258>
6700686c:	26100001 	addiu	s0,s0,1
67006870:	10800008 	beqz	a0,67006894 <_menu_init+0x2a0>
67006874:	00801021 	move	v0,a0
67006878:	2403002c 	li	v1,44
6700687c:	10430005 	beq	v0,v1,67006894 <_menu_init+0x2a0>
67006880:	00000000 	nop
67006884:	26100001 	addiu	s0,s0,1
67006888:	82020000 	lb	v0,0(s0)
6700688c:	1440fffb 	bnez	v0,6700687c <_menu_init+0x288>
67006890:	00000000 	nop
67006894:	0dc047eb 	jal	67011fac <malloc>
67006898:	24040088 	li	a0,136
6700689c:	10400089 	beqz	v0,67006ac4 <_menu_init+0x4d0>
670068a0:	00408821 	move	s1,v0
670068a4:	00402021 	move	a0,v0
670068a8:	00002821 	move	a1,zero
670068ac:	0dc04748 	jal	67011d20 <memset>
670068b0:	24060088 	li	a2,136
670068b4:	02402821 	move	a1,s2
670068b8:	02202021 	move	a0,s1
670068bc:	0dc046c8 	jal	67011b20 <memcpy>
670068c0:	02123023 	subu	a2,s0,s2
670068c4:	0dc0462a 	jal	670118a8 <strlen>
670068c8:	02202021 	move	a0,s1
670068cc:	00517821 	addu	t7,v0,s1
670068d0:	25e4ffff 	addiu	a0,t7,-1
670068d4:	10000009 	b	670068fc <_menu_init+0x308>
670068d8:	2625ffff 	addiu	a1,s1,-1
670068dc:	38ff0020 	xori	ra,a3,0x20
670068e0:	24e2fff7 	addiu	v0,a3,-9
670068e4:	2c580005 	sltiu	t8,v0,5
670068e8:	2ff90001 	sltiu	t9,ra,1
670068ec:	03199025 	or	s2,t8,t9
670068f0:	52400004 	beqzl	s2,67006904 <_menu_init+0x310>
670068f4:	a0800001 	sb	zero,1(a0)
670068f8:	2484ffff 	addiu	a0,a0,-1
670068fc:	54a4fff7 	bnel	a1,a0,670068dc <_menu_init+0x2e8>
67006900:	80870000 	lb	a3,0(a0)
67006904:	82250000 	lb	a1,0(s1)
67006908:	10a0000d 	beqz	a1,67006940 <_menu_init+0x34c>
6700690c:	02202021 	move	a0,s1
67006910:	00a01021 	move	v0,a1
67006914:	38490020 	xori	t1,v0,0x20
67006918:	244afff7 	addiu	t2,v0,-9
6700691c:	2d480005 	sltiu	t0,t2,5
67006920:	2d230001 	sltiu	v1,t1,1
67006924:	01033025 	or	a2,t0,v1
67006928:	10c00005 	beqz	a2,67006940 <_menu_init+0x34c>
6700692c:	00000000 	nop
67006930:	24840001 	addiu	a0,a0,1
67006934:	80820000 	lb	v0,0(a0)
67006938:	1440fff7 	bnez	v0,67006918 <_menu_init+0x324>
6700693c:	38490020 	xori	t1,v0,0x20
67006940:	1091000b 	beq	a0,s1,67006970 <_menu_init+0x37c>
67006944:	00000000 	nop
67006948:	10a00007 	beqz	a1,67006968 <_menu_init+0x374>
6700694c:	02201821 	move	v1,s1
67006950:	908b0000 	lbu	t3,0(a0)
67006954:	a06b0000 	sb	t3,0(v1)
67006958:	24630001 	addiu	v1,v1,1
6700695c:	80650000 	lb	a1,0(v1)
67006960:	14a0fffb 	bnez	a1,67006950 <_menu_init+0x35c>
67006964:	24840001 	addiu	a0,a0,1
67006968:	908c0000 	lbu	t4,0(a0)
6700696c:	a06c0000 	sb	t4,0(v1)
67006970:	12a00079 	beqz	s5,67006b58 <_menu_init+0x564>
67006974:	ae200084 	sw	zero,132(s1)
67006978:	ae910084 	sw	s1,132(s4)
6700697c:	0220a021 	move	s4,s1
67006980:	82110000 	lb	s1,0(s0)
67006984:	0011202b 	sltu	a0,zero,s1
67006988:	02049021 	addu	s2,s0,a0
6700698c:	82420000 	lb	v0,0(s2)
67006990:	1440ffa4 	bnez	v0,67006824 <_menu_init+0x230>
67006994:	00000000 	nop
67006998:	02a01021 	move	v0,s5
6700699c:	afc29790 	sw	v0,-26736(s8)
670069a0:	0dc0365e 	jal	6700d978 <menuitem_create>
670069a4:	3c126702 	lui	s2,0x6702
670069a8:	00402821 	move	a1,v0
670069ac:	ae429798 	sw	v0,-26728(s2)
670069b0:	1040001e 	beqz	v0,67006a2c <_menu_init+0x438>
670069b4:	3c1e6702 	lui	s8,0x6702
670069b8:	96c40004 	lhu	a0,4(s6)
670069bc:	3c106700 	lui	s0,0x6700
670069c0:	8ef49790 	lw	s4,-26736(s7)
670069c4:	26156e4c 	addiu	s5,s0,28236
670069c8:	ac550018 	sw	s5,24(v0)
670069cc:	12800005 	beqz	s4,670069e4 <_menu_init+0x3f0>
670069d0:	ac440010 	sw	a0,16(v0)
670069d4:	3c0e6701 	lui	t6,0x6701
670069d8:	8dcd63bc 	lw	t5,25532(t6)
670069dc:	15a0000f 	bnez	t5,67006a1c <_menu_init+0x428>
670069e0:	00000000 	nop
670069e4:	3c0f6702 	lui	t7,0x6702
670069e8:	8dfe9794 	lw	s8,-26732(t7)
670069ec:	acbe0004 	sw	s8,4(a1)
670069f0:	acbe0000 	sw	s8,0(a1)
670069f4:	3c1e6702 	lui	s8,0x6702
670069f8:	0dc037ac 	jal	6700deb0 <sty_get_string>
670069fc:	afc0978c 	sw	zero,-26740(s8)
67006a00:	10400005 	beqz	v0,67006a18 <_menu_init+0x424>
67006a04:	3c186702 	lui	t8,0x6702
67006a08:	27049708 	addiu	a0,t8,-26872
67006a0c:	00402821 	move	a1,v0
67006a10:	0dc04632 	jal	670118c8 <strncpy>
67006a14:	24060080 	li	a2,128
67006a18:	8e459798 	lw	a1,-26728(s2)
67006a1c:	0dc0367c 	jal	6700d9f0 <menu_append_item>
67006a20:	8e649788 	lw	a0,-26744(s3)
67006a24:	0dc03661 	jal	6700d984 <menuitem_delete>
67006a28:	8e449798 	lw	a0,-26728(s2)
67006a2c:	8ef09790 	lw	s0,-26736(s7)
67006a30:	12000044 	beqz	s0,67006b44 <_menu_init+0x550>
67006a34:	24110001 	li	s1,1
67006a38:	3c1f6701 	lui	ra,0x6701
67006a3c:	3c196700 	lui	t9,0x6700
67006a40:	27f75ec4 	addiu	s7,ra,24260
67006a44:	27356e4c 	addiu	s5,t9,28236
67006a48:	10000004 	b	67006a5c <_menu_init+0x468>
67006a4c:	3c146702 	lui	s4,0x6702
67006a50:	8e100084 	lw	s0,132(s0)
67006a54:	1200003b 	beqz	s0,67006b44 <_menu_init+0x550>
67006a58:	26310001 	addiu	s1,s1,1
67006a5c:	0dc0365e 	jal	6700d978 <menuitem_create>
67006a60:	00000000 	nop
67006a64:	1040fffa 	beqz	v0,67006a50 <_menu_init+0x45c>
67006a68:	ae429798 	sw	v0,-26728(s2)
67006a6c:	ac550018 	sw	s5,24(v0)
67006a70:	ac500020 	sw	s0,32(v0)
67006a74:	02002021 	move	a0,s0
67006a78:	0dc04647 	jal	6701191c <strrchr>
67006a7c:	24050031 	li	a1,49
67006a80:	1040003b 	beqz	v0,67006b70 <_menu_init+0x57c>
67006a84:	8e469798 	lw	a2,-26728(s2)
67006a88:	96c2000c 	lhu	v0,12(s6)
67006a8c:	ae020080 	sw	v0,128(s0)
67006a90:	acc20010 	sw	v0,16(a2)
67006a94:	8cc50020 	lw	a1,32(a2)
67006a98:	14a0000f 	bnez	a1,67006ad8 <_menu_init+0x4e4>
67006a9c:	8e649788 	lw	a0,-26744(s3)
67006aa0:	0dc0367c 	jal	6700d9f0 <menu_append_item>
67006aa4:	00c02821 	move	a1,a2
67006aa8:	8e449798 	lw	a0,-26728(s2)
67006aac:	0dc03661 	jal	6700d984 <menuitem_delete>
67006ab0:	00000000 	nop
67006ab4:	1000ffe7 	b	67006a54 <_menu_init+0x460>
67006ab8:	8e100084 	lw	s0,132(s0)
67006abc:	1000ff6c 	b	67006870 <_menu_init+0x27c>
67006ac0:	82440000 	lb	a0,0(s2)
67006ac4:	3c0e6701 	lui	t6,0x6701
67006ac8:	0dc047e8 	jal	67011fa0 <printf>
67006acc:	25c43954 	addiu	a0,t6,14676
67006ad0:	1000ffaf 	b	67006990 <_menu_init+0x39c>
67006ad4:	82420000 	lb	v0,0(s2)
67006ad8:	0dc04614 	jal	67011850 <strcmp>
67006adc:	8ee405e4 	lw	a0,1508(s7)
67006ae0:	14400005 	bnez	v0,67006af8 <_menu_init+0x504>
67006ae4:	8e469798 	lw	a2,-26728(s2)
67006ae8:	8ee704f8 	lw	a3,1272(s7)
67006aec:	14e00007 	bnez	a3,67006b0c <_menu_init+0x518>
67006af0:	3c036702 	lui	v1,0x6702
67006af4:	8e469798 	lw	a2,-26728(s2)
67006af8:	8e649788 	lw	a0,-26744(s3)
67006afc:	0dc0367c 	jal	6700d9f0 <menu_append_item>
67006b00:	00c02821 	move	a1,a2
67006b04:	1000ffe9 	b	67006aac <_menu_init+0x4b8>
67006b08:	8e449798 	lw	a0,-26728(s2)
67006b0c:	8c689794 	lw	t0,-26732(v1)
67006b10:	8cc40010 	lw	a0,16(a2)
67006b14:	acc80004 	sw	t0,4(a2)
67006b18:	acc80000 	sw	t0,0(a2)
67006b1c:	0dc037ac 	jal	6700deb0 <sty_get_string>
67006b20:	afd1978c 	sw	s1,-26740(s8)
67006b24:	1040fff3 	beqz	v0,67006af4 <_menu_init+0x500>
67006b28:	3c096702 	lui	t1,0x6702
67006b2c:	24060080 	li	a2,128
67006b30:	25249708 	addiu	a0,t1,-26872
67006b34:	0dc04632 	jal	670118c8 <strncpy>
67006b38:	00402821 	move	a1,v0
67006b3c:	1000ffee 	b	67006af8 <_menu_init+0x504>
67006b40:	8e469798 	lw	a2,-26728(s2)
67006b44:	8e649788 	lw	a0,-26744(s3)
67006b48:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
67006b4c:	8fc5978c 	lw	a1,-26740(s8)
67006b50:	1000feb7 	b	67006630 <_menu_init+0x3c>
67006b54:	24030001 	li	v1,1
67006b58:	0220a821 	move	s5,s1
67006b5c:	0220a021 	move	s4,s1
67006b60:	82110000 	lb	s1,0(s0)
67006b64:	0011202b 	sltu	a0,zero,s1
67006b68:	1000ff88 	b	6700698c <_menu_init+0x398>
67006b6c:	02049021 	addu	s2,s0,a0
67006b70:	02002021 	move	a0,s0
67006b74:	0dc04647 	jal	6701191c <strrchr>
67006b78:	24050032 	li	a1,50
67006b7c:	10400006 	beqz	v0,67006b98 <_menu_init+0x5a4>
67006b80:	8e839798 	lw	v1,-26728(s4)
67006b84:	96c20014 	lhu	v0,20(s6)
67006b88:	00603021 	move	a2,v1
67006b8c:	ae020080 	sw	v0,128(s0)
67006b90:	1000ffc0 	b	67006a94 <_menu_init+0x4a0>
67006b94:	ac620010 	sw	v0,16(v1)
67006b98:	02002021 	move	a0,s0
67006b9c:	0dc04647 	jal	6701191c <strrchr>
67006ba0:	24050033 	li	a1,51
67006ba4:	10400017 	beqz	v0,67006c04 <_menu_init+0x610>
67006ba8:	8e839798 	lw	v1,-26728(s4)
67006bac:	96c2001c 	lhu	v0,28(s6)
67006bb0:	00603021 	move	a2,v1
67006bb4:	ae020080 	sw	v0,128(s0)
67006bb8:	1000ffb6 	b	67006a94 <_menu_init+0x4a0>
67006bbc:	ac620010 	sw	v0,16(v1)
67006bc0:	0dc042c8 	jal	67010b20 <__errno>
67006bc4:	24100198 	li	s0,408
67006bc8:	0dc042bf 	jal	67010afc <getpid>
67006bcc:	00408821 	move	s1,v0
67006bd0:	00403021 	move	a2,v0
67006bd4:	8e250000 	lw	a1,0(s1)
67006bd8:	3c026701 	lui	v0,0x6701
67006bdc:	3c046701 	lui	a0,0x6701
67006be0:	3c076701 	lui	a3,0x6701
67006be4:	245f246c 	addiu	ra,v0,9324
67006be8:	24843964 	addiu	a0,a0,14692
67006bec:	afb00010 	sw	s0,16(sp)
67006bf0:	afbf0014 	sw	ra,20(sp)
67006bf4:	0dc047e8 	jal	67011fa0 <printf>
67006bf8:	24e738e4 	addiu	a3,a3,14564
67006bfc:	1000ff67 	b	6700699c <_menu_init+0x3a8>
67006c00:	00001021 	move	v0,zero
67006c04:	02002021 	move	a0,s0
67006c08:	0dc04647 	jal	6701191c <strrchr>
67006c0c:	24050034 	li	a1,52
67006c10:	10400006 	beqz	v0,67006c2c <_menu_init+0x638>
67006c14:	8e839798 	lw	v1,-26728(s4)
67006c18:	96c20024 	lhu	v0,36(s6)
67006c1c:	00603021 	move	a2,v1
67006c20:	ae020080 	sw	v0,128(s0)
67006c24:	1000ff9b 	b	67006a94 <_menu_init+0x4a0>
67006c28:	ac620010 	sw	v0,16(v1)
67006c2c:	0dc03661 	jal	6700d984 <menuitem_delete>
67006c30:	8e849798 	lw	a0,-26728(s4)
67006c34:	1000ff87 	b	67006a54 <_menu_init+0x460>
67006c38:	8e100084 	lw	s0,132(s0)

67006c3c <setting_list_menu_key_tone_enter>:
67006c3c:	27bdffc8 	addiu	sp,sp,-56
67006c40:	afb3002c 	sw	s3,44(sp)
67006c44:	afb20028 	sw	s2,40(sp)
67006c48:	afb10024 	sw	s1,36(sp)
67006c4c:	afb00020 	sw	s0,32(sp)
67006c50:	afbf0030 	sw	ra,48(sp)
67006c54:	00808021 	move	s0,a0
67006c58:	00a09821 	move	s3,a1
67006c5c:	afa00018 	sw	zero,24(sp)
67006c60:	0dc0197d 	jal	670065f4 <_menu_init>
67006c64:	afa0001c 	sw	zero,28(sp)
67006c68:	3c116702 	lui	s1,0x6702
67006c6c:	3c126701 	lui	s2,0x6701
67006c70:	1040001d 	beqz	v0,67006ce8 <setting_list_menu_key_tone_enter+0xac>
67006c74:	02002021 	move	a0,s0
67006c78:	0dc0369a 	jal	6700da68 <menuview_set_menu>
67006c7c:	8e259788 	lw	a1,-26744(s1)
67006c80:	02002021 	move	a0,s0
67006c84:	0dc0368e 	jal	6700da38 <menuview_load_style>
67006c88:	24050005 	li	a1,5
67006c8c:	8e496c34 	lw	t1,27700(s2)
67006c90:	2406ffff 	li	a2,-1
67006c94:	02002021 	move	a0,s0
67006c98:	1126000c 	beq	t1,a2,67006ccc <setting_list_menu_key_tone_enter+0x90>
67006c9c:	27a50018 	addiu	a1,sp,24
67006ca0:	02002021 	move	a0,s0
67006ca4:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
67006ca8:	02602821 	move	a1,s3
67006cac:	8e229788 	lw	v0,-26744(s1)
67006cb0:	8fbf0030 	lw	ra,48(sp)
67006cb4:	8fb3002c 	lw	s3,44(sp)
67006cb8:	8fb20028 	lw	s2,40(sp)
67006cbc:	8fb10024 	lw	s1,36(sp)
67006cc0:	8fb00020 	lw	s0,32(sp)
67006cc4:	03e00008 	jr	ra
67006cc8:	27bd0038 	addiu	sp,sp,56
67006ccc:	3c0b6700 	lui	t3,0x6700
67006cd0:	256a6d48 	addiu	t2,t3,27976
67006cd4:	afaa0018 	sw	t2,24(sp)
67006cd8:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
67006cdc:	afa0001c 	sw	zero,28(sp)
67006ce0:	1000ffef 	b	67006ca0 <setting_list_menu_key_tone_enter+0x64>
67006ce4:	ae426c34 	sw	v0,27700(s2)
67006ce8:	0dc042c8 	jal	67010b20 <__errno>
67006cec:	00000000 	nop
67006cf0:	0dc042bf 	jal	67010afc <getpid>
67006cf4:	00408021 	move	s0,v0
67006cf8:	8e050000 	lw	a1,0(s0)
67006cfc:	3c036701 	lui	v1,0x6701
67006d00:	3c046701 	lui	a0,0x6701
67006d04:	3c076701 	lui	a3,0x6701
67006d08:	00403021 	move	a2,v0
67006d0c:	24080053 	li	t0,83
67006d10:	24622480 	addiu	v0,v1,9344
67006d14:	24842cf8 	addiu	a0,a0,11512
67006d18:	24e738e4 	addiu	a3,a3,14564
67006d1c:	afa80010 	sw	t0,16(sp)
67006d20:	0dc047e8 	jal	67011fa0 <printf>
67006d24:	afa20014 	sw	v0,20(sp)
67006d28:	8fbf0030 	lw	ra,48(sp)
67006d2c:	8fb3002c 	lw	s3,44(sp)
67006d30:	8fb20028 	lw	s2,40(sp)
67006d34:	8fb10024 	lw	s1,36(sp)
67006d38:	8fb00020 	lw	s0,32(sp)
67006d3c:	00001021 	move	v0,zero
67006d40:	03e00008 	jr	ra
67006d44:	27bd0038 	addiu	sp,sp,56

67006d48 <_menu_deinit>:
67006d48:	27bdffe0 	addiu	sp,sp,-32
67006d4c:	afb10014 	sw	s1,20(sp)
67006d50:	afbf001c 	sw	ra,28(sp)
67006d54:	afb20018 	sw	s2,24(sp)
67006d58:	afb00010 	sw	s0,16(sp)
67006d5c:	3c116702 	lui	s1,0x6702
67006d60:	8e249788 	lw	a0,-26744(s1)
67006d64:	14800007 	bnez	a0,67006d84 <_menu_deinit+0x3c>
67006d68:	00001021 	move	v0,zero
67006d6c:	8fbf001c 	lw	ra,28(sp)
67006d70:	8fb20018 	lw	s2,24(sp)
67006d74:	8fb10014 	lw	s1,20(sp)
67006d78:	8fb00010 	lw	s0,16(sp)
67006d7c:	03e00008 	jr	ra
67006d80:	27bd0020 	addiu	sp,sp,32
67006d84:	0dc03667 	jal	6700d99c <menu_delete>
67006d88:	3c126702 	lui	s2,0x6702
67006d8c:	8e509790 	lw	s0,-26736(s2)
67006d90:	10000003 	b	67006da0 <_menu_deinit+0x58>
67006d94:	ae209788 	sw	zero,-26744(s1)
67006d98:	0dc047ee 	jal	67011fb8 <free>
67006d9c:	8e100084 	lw	s0,132(s0)
67006da0:	1600fffd 	bnez	s0,67006d98 <_menu_deinit+0x50>
67006da4:	02002021 	move	a0,s0
67006da8:	3c116701 	lui	s1,0x6701
67006dac:	8e246c34 	lw	a0,27700(s1)
67006db0:	2410ffff 	li	s0,-1
67006db4:	10900004 	beq	a0,s0,67006dc8 <_menu_deinit+0x80>
67006db8:	ae409790 	sw	zero,-26736(s2)
67006dbc:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
67006dc0:	00000000 	nop
67006dc4:	ae306c34 	sw	s0,27700(s1)
67006dc8:	8fbf001c 	lw	ra,28(sp)
67006dcc:	8fb20018 	lw	s2,24(sp)
67006dd0:	8fb10014 	lw	s1,20(sp)
67006dd4:	8fb00010 	lw	s0,16(sp)
67006dd8:	24020001 	li	v0,1
67006ddc:	03e00008 	jr	ra
67006de0:	27bd0020 	addiu	sp,sp,32

67006de4 <setting_list_menu_key_tone_get_cur_selected_text>:
67006de4:	27bdffe8 	addiu	sp,sp,-24
67006de8:	afbf0010 	sw	ra,16(sp)
67006dec:	3c026702 	lui	v0,0x6702
67006df0:	8c439788 	lw	v1,-26744(v0)
67006df4:	1460000a 	bnez	v1,67006e20 <setting_list_menu_key_tone_get_cur_selected_text+0x3c>
67006df8:	00000000 	nop
67006dfc:	0dc0197d 	jal	670065f4 <_menu_init>
67006e00:	00000000 	nop
67006e04:	0dc01b52 	jal	67006d48 <_menu_deinit>
67006e08:	00000000 	nop
67006e0c:	3c046702 	lui	a0,0x6702
67006e10:	8fbf0010 	lw	ra,16(sp)
67006e14:	24829708 	addiu	v0,a0,-26872
67006e18:	03e00008 	jr	ra
67006e1c:	27bd0018 	addiu	sp,sp,24
67006e20:	0dc01b52 	jal	67006d48 <_menu_deinit>
67006e24:	00000000 	nop
67006e28:	0dc0197d 	jal	670065f4 <_menu_init>
67006e2c:	00000000 	nop
67006e30:	0dc01b52 	jal	67006d48 <_menu_deinit>
67006e34:	00000000 	nop
67006e38:	3c046702 	lui	a0,0x6702
67006e3c:	8fbf0010 	lw	ra,16(sp)
67006e40:	24829708 	addiu	v0,a0,-26872
67006e44:	03e00008 	jr	ra
67006e48:	27bd0018 	addiu	sp,sp,24

67006e4c <_item_cb>:
67006e4c:	27bdf9a8 	addiu	sp,sp,-1624
67006e50:	afb20638 	sw	s2,1592(sp)
67006e54:	27b20020 	addiu	s2,sp,32
67006e58:	afb40640 	sw	s4,1600(sp)
67006e5c:	afb10634 	sw	s1,1588(sp)
67006e60:	afb00630 	sw	s0,1584(sp)
67006e64:	24060408 	li	a2,1032
67006e68:	0080a021 	move	s4,a0
67006e6c:	00a08021 	move	s0,a1
67006e70:	02402021 	move	a0,s2
67006e74:	00002821 	move	a1,zero
67006e78:	27b10428 	addiu	s1,sp,1064
67006e7c:	afbf0654 	sw	ra,1620(sp)
67006e80:	afbe0650 	sw	s8,1616(sp)
67006e84:	afb7064c 	sw	s7,1612(sp)
67006e88:	afb60648 	sw	s6,1608(sp)
67006e8c:	afb50644 	sw	s5,1604(sp)
67006e90:	0dc04748 	jal	67011d20 <memset>
67006e94:	afb3063c 	sw	s3,1596(sp)
67006e98:	02202021 	move	a0,s1
67006e9c:	00002821 	move	a1,zero
67006ea0:	0dc04748 	jal	67011d20 <memset>
67006ea4:	24060200 	li	a2,512
67006ea8:	24030002 	li	v1,2
67006eac:	1203000f 	beq	s0,v1,67006eec <_item_cb+0xa0>
67006eb0:	24020003 	li	v0,3
67006eb4:	12020064 	beq	s0,v0,67007048 <_item_cb+0x1fc>
67006eb8:	00000000 	nop
67006ebc:	8fbf0654 	lw	ra,1620(sp)
67006ec0:	8fbe0650 	lw	s8,1616(sp)
67006ec4:	8fb7064c 	lw	s7,1612(sp)
67006ec8:	8fb60648 	lw	s6,1608(sp)
67006ecc:	8fb50644 	lw	s5,1604(sp)
67006ed0:	8fb40640 	lw	s4,1600(sp)
67006ed4:	8fb3063c 	lw	s3,1596(sp)
67006ed8:	8fb20638 	lw	s2,1592(sp)
67006edc:	8fb10634 	lw	s1,1588(sp)
67006ee0:	8fb00630 	lw	s0,1584(sp)
67006ee4:	03e00008 	jr	ra
67006ee8:	27bd0658 	addiu	sp,sp,1624
67006eec:	0dc0369d 	jal	6700da74 <menuview_get_menu>
67006ef0:	02802021 	move	a0,s4
67006ef4:	3c176702 	lui	s7,0x6702
67006ef8:	8c450004 	lw	a1,4(v0)
67006efc:	8ee4978c 	lw	a0,-26740(s7)
67006f00:	10a4ffee 	beq	a1,a0,67006ebc <_item_cb+0x70>
67006f04:	00409821 	move	s3,v0
67006f08:	0dc03673 	jal	6700d9cc <menu_get_cur_item>
67006f0c:	00402021 	move	a0,v0
67006f10:	1040ffeb 	beqz	v0,67006ec0 <_item_cb+0x74>
67006f14:	8fbf0654 	lw	ra,1620(sp)
67006f18:	8e660004 	lw	a2,4(s3)
67006f1c:	10c0005b 	beqz	a2,6700708c <_item_cb+0x240>
67006f20:	3c0b6701 	lui	t3,0x6701
67006f24:	3c0d6701 	lui	t5,0x6701
67006f28:	25b55ec4 	addiu	s5,t5,24260
67006f2c:	8c450020 	lw	a1,32(v0)
67006f30:	8ea405e4 	lw	a0,1508(s5)
67006f34:	0dc04324 	jal	67010c90 <sprintf>
67006f38:	24160001 	li	s6,1
67006f3c:	3c0c6701 	lui	t4,0x6701
67006f40:	25846464 	addiu	a0,t4,25700
67006f44:	0dc0011e 	jal	67000478 <setting_cfg_write>
67006f48:	aeb605ec 	sw	s6,1516(s5)
67006f4c:	8ea405e4 	lw	a0,1508(s5)
67006f50:	02202821 	move	a1,s1
67006f54:	0dc047d8 	jal	67011f60 <get_config>
67006f58:	24060200 	li	a2,512
67006f5c:	0440006c 	bltz	v0,67007110 <_item_cb+0x2c4>
67006f60:	00000000 	nop
67006f64:	0dc0462a 	jal	670118a8 <strlen>
67006f68:	02202021 	move	a0,s1
67006f6c:	3c1f6701 	lui	ra,0x6701
67006f70:	27fe39a8 	addiu	s8,ra,14760
67006f74:	02202821 	move	a1,s1
67006f78:	00403021 	move	a2,v0
67006f7c:	0dc047cc 	jal	67011f30 <set_config>
67006f80:	03c02021 	move	a0,s8
67006f84:	0440004f 	bltz	v0,670070c4 <_item_cb+0x278>
67006f88:	00000000 	nop
67006f8c:	3c056701 	lui	a1,0x6701
67006f90:	24a46374 	addiu	a0,a1,25460
67006f94:	aeb604fc 	sw	s6,1276(s5)
67006f98:	aeb604f8 	sw	s6,1272(s5)
67006f9c:	0dc0011e 	jal	67000478 <setting_cfg_write>
67006fa0:	24150fa1 	li	s5,4001
67006fa4:	27a40024 	addiu	a0,sp,36
67006fa8:	27a50628 	addiu	a1,sp,1576
67006fac:	24060004 	li	a2,4
67006fb0:	afb50020 	sw	s5,32(sp)
67006fb4:	afb60628 	sw	s6,1576(sp)
67006fb8:	0dc046c8 	jal	67011b20 <memcpy>
67006fbc:	3c166701 	lui	s6,0x6701
67006fc0:	26c42d80 	addiu	a0,s6,11648
67006fc4:	0dc0376d 	jal	6700ddb4 <send_async_msg>
67006fc8:	02402821 	move	a1,s2
67006fcc:	8ee5978c 	lw	a1,-26740(s7)
67006fd0:	0dc03676 	jal	6700d9d8 <menu_get_item>
67006fd4:	02602021 	move	a0,s3
67006fd8:	50400004 	beqzl	v0,67006fec <_item_cb+0x1a0>
67006fdc:	8e770004 	lw	s7,4(s3)
67006fe0:	ac400004 	sw	zero,4(v0)
67006fe4:	ac400000 	sw	zero,0(v0)
67006fe8:	8e770004 	lw	s7,4(s3)
67006fec:	3c126702 	lui	s2,0x6702
67006ff0:	02602021 	move	a0,s3
67006ff4:	02e02821 	move	a1,s7
67006ff8:	0dc03676 	jal	6700d9d8 <menu_get_item>
67006ffc:	ae57978c 	sw	s7,-26740(s2)
67007000:	1040000d 	beqz	v0,67007038 <_item_cb+0x1ec>
67007004:	00000000 	nop
67007008:	3c066702 	lui	a2,0x6702
6700700c:	8cd39794 	lw	s3,-26732(a2)
67007010:	8c440010 	lw	a0,16(v0)
67007014:	ac530004 	sw	s3,4(v0)
67007018:	0dc037ac 	jal	6700deb0 <sty_get_string>
6700701c:	ac530000 	sw	s3,0(v0)
67007020:	10400005 	beqz	v0,67007038 <_item_cb+0x1ec>
67007024:	3c086702 	lui	t0,0x6702
67007028:	25049708 	addiu	a0,t0,-26872
6700702c:	00402821 	move	a1,v0
67007030:	0dc04632 	jal	670118c8 <strncpy>
67007034:	24060080 	li	a2,128
67007038:	0dc03688 	jal	6700da20 <menuview_paint>
6700703c:	02802021 	move	a0,s4
67007040:	1000ff9f 	b	67006ec0 <_item_cb+0x74>
67007044:	8fbf0654 	lw	ra,1620(sp)
67007048:	0dc01b52 	jal	67006d48 <_menu_deinit>
6700704c:	00000000 	nop
67007050:	02802021 	move	a0,s4
67007054:	0dc0026a 	jal	670009a8 <setting_list_menu_advanced_enter>
67007058:	24050001 	li	a1,1
6700705c:	8fbf0654 	lw	ra,1620(sp)
67007060:	8fbe0650 	lw	s8,1616(sp)
67007064:	8fb7064c 	lw	s7,1612(sp)
67007068:	8fb60648 	lw	s6,1608(sp)
6700706c:	8fb50644 	lw	s5,1604(sp)
67007070:	8fb40640 	lw	s4,1600(sp)
67007074:	8fb3063c 	lw	s3,1596(sp)
67007078:	8fb20638 	lw	s2,1592(sp)
6700707c:	8fb10634 	lw	s1,1588(sp)
67007080:	8fb00630 	lw	s0,1584(sp)
67007084:	03e00008 	jr	ra
67007088:	27bd0658 	addiu	sp,sp,1624
6700708c:	25685ec4 	addiu	t0,t3,24260
67007090:	3c0a6701 	lui	t2,0x6701
67007094:	24090001 	li	t1,1
67007098:	25446374 	addiu	a0,t2,25460
6700709c:	ad0904fc 	sw	t1,1276(t0)
670070a0:	0dc0011e 	jal	67000478 <setting_cfg_write>
670070a4:	ad0004f8 	sw	zero,1272(t0)
670070a8:	24070fa1 	li	a3,4001
670070ac:	27a40024 	addiu	a0,sp,36
670070b0:	27a50628 	addiu	a1,sp,1576
670070b4:	24060004 	li	a2,4
670070b8:	afa70020 	sw	a3,32(sp)
670070bc:	1000ffbe 	b	67006fb8 <_item_cb+0x16c>
670070c0:	afa00628 	sw	zero,1576(sp)
670070c4:	0dc042c8 	jal	67010b20 <__errno>
670070c8:	00000000 	nop
670070cc:	0dc042bf 	jal	67010afc <getpid>
670070d0:	00408021 	move	s0,v0
670070d4:	8e050000 	lw	a1,0(s0)
670070d8:	3c036701 	lui	v1,0x6701
670070dc:	3c046701 	lui	a0,0x6701
670070e0:	3c076701 	lui	a3,0x6701
670070e4:	00403021 	move	a2,v0
670070e8:	247124a4 	addiu	s1,v1,9380
670070ec:	248439bc 	addiu	a0,a0,14780
670070f0:	24e738e4 	addiu	a3,a3,14564
670070f4:	24020154 	li	v0,340
670070f8:	afa20010 	sw	v0,16(sp)
670070fc:	afb10014 	sw	s1,20(sp)
67007100:	0dc047e8 	jal	67011fa0 <printf>
67007104:	afbe0018 	sw	s8,24(sp)
67007108:	1000ffa1 	b	67006f90 <_item_cb+0x144>
6700710c:	3c056701 	lui	a1,0x6701
67007110:	0dc042c8 	jal	67010b20 <__errno>
67007114:	3c1e6701 	lui	s8,0x6701
67007118:	0dc042bf 	jal	67010afc <getpid>
6700711c:	00408021 	move	s0,v0
67007120:	8e050000 	lw	a1,0(s0)
67007124:	8eae05e4 	lw	t6,1508(s5)
67007128:	3c196701 	lui	t9,0x6701
6700712c:	3c106701 	lui	s0,0x6701
67007130:	2418014f 	li	t8,335
67007134:	260f24a4 	addiu	t7,s0,9380
67007138:	27c439f8 	addiu	a0,s8,14840
6700713c:	00403021 	move	a2,v0
67007140:	272738e4 	addiu	a3,t9,14564
67007144:	afb80010 	sw	t8,16(sp)
67007148:	afaf0014 	sw	t7,20(sp)
6700714c:	0dc047e8 	jal	67011fa0 <printf>
67007150:	afae0018 	sw	t6,24(sp)
67007154:	1000ff83 	b	67006f64 <_item_cb+0x118>
67007158:	00000000 	nop

6700715c <_menu_init>:
6700715c:	27bdffc8 	addiu	sp,sp,-56
67007160:	afb1001c 	sw	s1,28(sp)
67007164:	afbf0034 	sw	ra,52(sp)
67007168:	afb60030 	sw	s6,48(sp)
6700716c:	afb5002c 	sw	s5,44(sp)
67007170:	afb40028 	sw	s4,40(sp)
67007174:	afb30024 	sw	s3,36(sp)
67007178:	afb20020 	sw	s2,32(sp)
6700717c:	afb00018 	sw	s0,24(sp)
67007180:	3c116702 	lui	s1,0x6702
67007184:	8e22981c 	lw	v0,-26596(s1)
67007188:	1040000b 	beqz	v0,670071b8 <_menu_init+0x5c>
6700718c:	8fbf0034 	lw	ra,52(sp)
67007190:	8fb60030 	lw	s6,48(sp)
67007194:	8fb5002c 	lw	s5,44(sp)
67007198:	8fb40028 	lw	s4,40(sp)
6700719c:	8fb30024 	lw	s3,36(sp)
670071a0:	8fb20020 	lw	s2,32(sp)
670071a4:	8fb1001c 	lw	s1,28(sp)
670071a8:	8fb00018 	lw	s0,24(sp)
670071ac:	24020001 	li	v0,1
670071b0:	03e00008 	jr	ra
670071b4:	27bd0038 	addiu	sp,sp,56
670071b8:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
670071bc:	00000000 	nop
670071c0:	10400064 	beqz	v0,67007354 <_menu_init+0x1f8>
670071c4:	00000000 	nop
670071c8:	3c054a1b 	lui	a1,0x4a1b
670071cc:	00402021 	move	a0,v0
670071d0:	0dc036fc 	jal	6700dbf0 <get_scene_child>
670071d4:	34a59eb5 	ori	a1,a1,0x9eb5
670071d8:	1040006a 	beqz	v0,67007384 <_menu_init+0x228>
670071dc:	3c0816fc 	lui	t0,0x16fc
670071e0:	00402021 	move	a0,v0
670071e4:	0dc03700 	jal	6700dc00 <get_resgroup_child>
670071e8:	35057b2f 	ori	a1,t0,0x7b2f
670071ec:	10400006 	beqz	v0,67007208 <_menu_init+0xac>
670071f0:	3c096702 	lui	t1,0x6702
670071f4:	904d0013 	lbu	t5,19(v0)
670071f8:	904c0012 	lbu	t4,18(v0)
670071fc:	000d5a00 	sll	t3,t5,0x8
67007200:	016c5025 	or	t2,t3,t4
67007204:	ad2a9828 	sw	t2,-26584(t1)
67007208:	0dc03664 	jal	6700d990 <menu_create>
6700720c:	00000000 	nop
67007210:	1440001b 	bnez	v0,67007280 <_menu_init+0x124>
67007214:	ae22981c 	sw	v0,-26596(s1)
67007218:	0dc042c8 	jal	67010b20 <__errno>
6700721c:	3c146701 	lui	s4,0x6701
67007220:	0dc042bf 	jal	67010afc <getpid>
67007224:	00409021 	move	s2,v0
67007228:	3c0f6701 	lui	t7,0x6701
6700722c:	3c0e6701 	lui	t6,0x6701
67007230:	8e450000 	lw	a1,0(s2)
67007234:	25e42c64 	addiu	a0,t7,11364
67007238:	00403021 	move	a2,v0
6700723c:	25c73a34 	addiu	a3,t6,14900
67007240:	24030075 	li	v1,117
67007244:	269324b0 	addiu	s3,s4,9392
67007248:	afb30014 	sw	s3,20(sp)
6700724c:	0dc047e8 	jal	67011fa0 <printf>
67007250:	afa30010 	sw	v1,16(sp)
67007254:	8fbf0034 	lw	ra,52(sp)
67007258:	8fb60030 	lw	s6,48(sp)
6700725c:	8fb5002c 	lw	s5,44(sp)
67007260:	8fb40028 	lw	s4,40(sp)
67007264:	8fb30024 	lw	s3,36(sp)
67007268:	8fb20020 	lw	s2,32(sp)
6700726c:	8fb1001c 	lw	s1,28(sp)
67007270:	8fb00018 	lw	s0,24(sp)
67007274:	00001021 	move	v0,zero
67007278:	03e00008 	jr	ra
6700727c:	27bd0038 	addiu	sp,sp,56
67007280:	0dc037cd 	jal	6700df34 <sys_get_cur_support_language_list>
67007284:	3c156702 	lui	s5,0x6702
67007288:	00408021 	move	s0,v0
6700728c:	aea29824 	sw	v0,-26588(s5)
67007290:	00009021 	move	s2,zero
67007294:	10400047 	beqz	v0,670073b4 <_menu_init+0x258>
67007298:	3c146702 	lui	s4,0x6702
6700729c:	3c166700 	lui	s6,0x6700
670072a0:	3c186701 	lui	t8,0x6701
670072a4:	26d575e8 	addiu	s5,s6,30184
670072a8:	3c136702 	lui	s3,0x6702
670072ac:	10000004 	b	670072c0 <_menu_init+0x164>
670072b0:	27165ec4 	addiu	s6,t8,24260
670072b4:	8e10000c 	lw	s0,12(s0)
670072b8:	1200003e 	beqz	s0,670073b4 <_menu_init+0x258>
670072bc:	26520001 	addiu	s2,s2,1
670072c0:	0dc0365e 	jal	6700d978 <menuitem_create>
670072c4:	00000000 	nop
670072c8:	1040fffa 	beqz	v0,670072b4 <_menu_init+0x158>
670072cc:	ae62982c 	sw	v0,-26580(s3)
670072d0:	8e1f0004 	lw	ra,4(s0)
670072d4:	ac550018 	sw	s5,24(v0)
670072d8:	ac5f001c 	sw	ra,28(v0)
670072dc:	8e190000 	lw	t9,0(s0)
670072e0:	ac590020 	sw	t9,32(v0)
670072e4:	8e050000 	lw	a1,0(s0)
670072e8:	0dc04614 	jal	67011850 <strcmp>
670072ec:	8ec40224 	lw	a0,548(s6)
670072f0:	1440000d 	bnez	v0,67007328 <_menu_init+0x1cc>
670072f4:	8e67982c 	lw	a3,-26580(s3)
670072f8:	3c076702 	lui	a3,0x6702
670072fc:	8ce39828 	lw	v1,-26584(a3)
67007300:	8e020004 	lw	v0,4(s0)
67007304:	8e67982c 	lw	a3,-26580(s3)
67007308:	3c046702 	lui	a0,0x6702
6700730c:	ace30004 	sw	v1,4(a3)
67007310:	ace30000 	sw	v1,0(a3)
67007314:	2484979c 	addiu	a0,a0,-26724
67007318:	24060080 	li	a2,128
6700731c:	00402821 	move	a1,v0
67007320:	14400008 	bnez	v0,67007344 <_menu_init+0x1e8>
67007324:	ae929820 	sw	s2,-26592(s4)
67007328:	8e24981c 	lw	a0,-26596(s1)
6700732c:	0dc0367c 	jal	6700d9f0 <menu_append_item>
67007330:	00e02821 	move	a1,a3
67007334:	0dc03661 	jal	6700d984 <menuitem_delete>
67007338:	8e64982c 	lw	a0,-26580(s3)
6700733c:	1000ffde 	b	670072b8 <_menu_init+0x15c>
67007340:	8e10000c 	lw	s0,12(s0)
67007344:	0dc04632 	jal	670118c8 <strncpy>
67007348:	00000000 	nop
6700734c:	1000fff6 	b	67007328 <_menu_init+0x1cc>
67007350:	8e67982c 	lw	a3,-26580(s3)
67007354:	0dc042c8 	jal	67010b20 <__errno>
67007358:	3c146701 	lui	s4,0x6701
6700735c:	0dc042bf 	jal	67010afc <getpid>
67007360:	00408021 	move	s0,v0
67007364:	3c046701 	lui	a0,0x6701
67007368:	3c076701 	lui	a3,0x6701
6700736c:	8e050000 	lw	a1,0(s0)
67007370:	24842cbc 	addiu	a0,a0,11452
67007374:	00403021 	move	a2,v0
67007378:	24e73a34 	addiu	a3,a3,14900
6700737c:	1000ffb1 	b	67007244 <_menu_init+0xe8>
67007380:	2403005f 	li	v1,95
67007384:	0dc042c8 	jal	67010b20 <__errno>
67007388:	3c146701 	lui	s4,0x6701
6700738c:	0dc042bf 	jal	67010afc <getpid>
67007390:	00408821 	move	s1,v0
67007394:	3c066701 	lui	a2,0x6701
67007398:	3c036701 	lui	v1,0x6701
6700739c:	8e250000 	lw	a1,0(s1)
670073a0:	24c43a54 	addiu	a0,a2,14932
670073a4:	24673a34 	addiu	a3,v1,14900
670073a8:	00403021 	move	a2,v0
670073ac:	1000ffa5 	b	67007244 <_menu_init+0xe8>
670073b0:	24030067 	li	v1,103
670073b4:	8e24981c 	lw	a0,-26596(s1)
670073b8:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
670073bc:	8e859820 	lw	a1,-26592(s4)
670073c0:	1000ff73 	b	67007190 <_menu_init+0x34>
670073c4:	8fbf0034 	lw	ra,52(sp)

670073c8 <setting_list_menu_language_enter>:
670073c8:	27bdffc8 	addiu	sp,sp,-56
670073cc:	afb3002c 	sw	s3,44(sp)
670073d0:	afb20028 	sw	s2,40(sp)
670073d4:	afb10024 	sw	s1,36(sp)
670073d8:	afb00020 	sw	s0,32(sp)
670073dc:	afbf0030 	sw	ra,48(sp)
670073e0:	00808021 	move	s0,a0
670073e4:	00a09821 	move	s3,a1
670073e8:	afa00018 	sw	zero,24(sp)
670073ec:	0dc01c57 	jal	6700715c <_menu_init>
670073f0:	afa0001c 	sw	zero,28(sp)
670073f4:	3c116702 	lui	s1,0x6702
670073f8:	3c126701 	lui	s2,0x6701
670073fc:	1040001d 	beqz	v0,67007474 <setting_list_menu_language_enter+0xac>
67007400:	02002021 	move	a0,s0
67007404:	0dc0369a 	jal	6700da68 <menuview_set_menu>
67007408:	8e25981c 	lw	a1,-26596(s1)
6700740c:	02002021 	move	a0,s0
67007410:	0dc0368e 	jal	6700da38 <menuview_load_style>
67007414:	24050005 	li	a1,5
67007418:	8e496c38 	lw	t1,27704(s2)
6700741c:	2406ffff 	li	a2,-1
67007420:	02002021 	move	a0,s0
67007424:	1126000c 	beq	t1,a2,67007458 <setting_list_menu_language_enter+0x90>
67007428:	27a50018 	addiu	a1,sp,24
6700742c:	02002021 	move	a0,s0
67007430:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
67007434:	02602821 	move	a1,s3
67007438:	8e22981c 	lw	v0,-26596(s1)
6700743c:	8fbf0030 	lw	ra,48(sp)
67007440:	8fb3002c 	lw	s3,44(sp)
67007444:	8fb20028 	lw	s2,40(sp)
67007448:	8fb10024 	lw	s1,36(sp)
6700744c:	8fb00020 	lw	s0,32(sp)
67007450:	03e00008 	jr	ra
67007454:	27bd0038 	addiu	sp,sp,56
67007458:	3c0b6700 	lui	t3,0x6700
6700745c:	256a74d4 	addiu	t2,t3,29908
67007460:	afaa0018 	sw	t2,24(sp)
67007464:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
67007468:	afa0001c 	sw	zero,28(sp)
6700746c:	1000ffef 	b	6700742c <setting_list_menu_language_enter+0x64>
67007470:	ae426c38 	sw	v0,27704(s2)
67007474:	0dc042c8 	jal	67010b20 <__errno>
67007478:	00000000 	nop
6700747c:	0dc042bf 	jal	67010afc <getpid>
67007480:	00408021 	move	s0,v0
67007484:	8e050000 	lw	a1,0(s0)
67007488:	3c036701 	lui	v1,0x6701
6700748c:	3c046701 	lui	a0,0x6701
67007490:	3c076701 	lui	a3,0x6701
67007494:	00403021 	move	a2,v0
67007498:	2408002c 	li	t0,44
6700749c:	246224bc 	addiu	v0,v1,9404
670074a0:	24842cf8 	addiu	a0,a0,11512
670074a4:	24e73a34 	addiu	a3,a3,14900
670074a8:	afa80010 	sw	t0,16(sp)
670074ac:	0dc047e8 	jal	67011fa0 <printf>
670074b0:	afa20014 	sw	v0,20(sp)
670074b4:	8fbf0030 	lw	ra,48(sp)
670074b8:	8fb3002c 	lw	s3,44(sp)
670074bc:	8fb20028 	lw	s2,40(sp)
670074c0:	8fb10024 	lw	s1,36(sp)
670074c4:	8fb00020 	lw	s0,32(sp)
670074c8:	00001021 	move	v0,zero
670074cc:	03e00008 	jr	ra
670074d0:	27bd0038 	addiu	sp,sp,56

670074d4 <_menu_deinit>:
670074d4:	27bdffd8 	addiu	sp,sp,-40
670074d8:	afb3001c 	sw	s3,28(sp)
670074dc:	afb20018 	sw	s2,24(sp)
670074e0:	afb10014 	sw	s1,20(sp)
670074e4:	afb00010 	sw	s0,16(sp)
670074e8:	afbf0020 	sw	ra,32(sp)
670074ec:	3c106702 	lui	s0,0x6702
670074f0:	8e02981c 	lw	v0,-26596(s0)
670074f4:	3c116702 	lui	s1,0x6702
670074f8:	3c136701 	lui	s3,0x6701
670074fc:	2412ffff 	li	s2,-1
67007500:	00402021 	move	a0,v0
67007504:	14400009 	bnez	v0,6700752c <_menu_deinit+0x58>
67007508:	00001821 	move	v1,zero
6700750c:	8fbf0020 	lw	ra,32(sp)
67007510:	8fb3001c 	lw	s3,28(sp)
67007514:	8fb20018 	lw	s2,24(sp)
67007518:	8fb10014 	lw	s1,20(sp)
6700751c:	8fb00010 	lw	s0,16(sp)
67007520:	00601021 	move	v0,v1
67007524:	03e00008 	jr	ra
67007528:	27bd0028 	addiu	sp,sp,40
6700752c:	0dc03667 	jal	6700d99c <menu_delete>
67007530:	00000000 	nop
67007534:	8e249824 	lw	a0,-26588(s1)
67007538:	0dc037d0 	jal	6700df40 <sys_delete_cur_support_language_list>
6700753c:	ae00981c 	sw	zero,-26596(s0)
67007540:	8e636c38 	lw	v1,27704(s3)
67007544:	ae209824 	sw	zero,-26588(s1)
67007548:	10720004 	beq	v1,s2,6700755c <_menu_deinit+0x88>
6700754c:	00602021 	move	a0,v1
67007550:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
67007554:	00000000 	nop
67007558:	ae726c38 	sw	s2,27704(s3)
6700755c:	24030001 	li	v1,1
67007560:	8fbf0020 	lw	ra,32(sp)
67007564:	8fb3001c 	lw	s3,28(sp)
67007568:	8fb20018 	lw	s2,24(sp)
6700756c:	8fb10014 	lw	s1,20(sp)
67007570:	8fb00010 	lw	s0,16(sp)
67007574:	00601021 	move	v0,v1
67007578:	03e00008 	jr	ra
6700757c:	27bd0028 	addiu	sp,sp,40

67007580 <setting_list_menu_language_get_cur_selected_text>:
67007580:	27bdffe8 	addiu	sp,sp,-24
67007584:	afbf0010 	sw	ra,16(sp)
67007588:	3c026702 	lui	v0,0x6702
6700758c:	8c43981c 	lw	v1,-26596(v0)
67007590:	1460000a 	bnez	v1,670075bc <setting_list_menu_language_get_cur_selected_text+0x3c>
67007594:	00000000 	nop
67007598:	0dc01c57 	jal	6700715c <_menu_init>
6700759c:	00000000 	nop
670075a0:	0dc01d35 	jal	670074d4 <_menu_deinit>
670075a4:	00000000 	nop
670075a8:	3c046702 	lui	a0,0x6702
670075ac:	8fbf0010 	lw	ra,16(sp)
670075b0:	2482979c 	addiu	v0,a0,-26724
670075b4:	03e00008 	jr	ra
670075b8:	27bd0018 	addiu	sp,sp,24
670075bc:	0dc01d35 	jal	670074d4 <_menu_deinit>
670075c0:	00000000 	nop
670075c4:	0dc01c57 	jal	6700715c <_menu_init>
670075c8:	00000000 	nop
670075cc:	0dc01d35 	jal	670074d4 <_menu_deinit>
670075d0:	00000000 	nop
670075d4:	3c046702 	lui	a0,0x6702
670075d8:	8fbf0010 	lw	ra,16(sp)
670075dc:	2482979c 	addiu	v0,a0,-26724
670075e0:	03e00008 	jr	ra
670075e4:	27bd0018 	addiu	sp,sp,24

670075e8 <_item_cb>:
670075e8:	27bdfbc8 	addiu	sp,sp,-1080
670075ec:	afb20420 	sw	s2,1056(sp)
670075f0:	27b20010 	addiu	s2,sp,16
670075f4:	afb1041c 	sw	s1,1052(sp)
670075f8:	afb00418 	sw	s0,1048(sp)
670075fc:	00808821 	move	s1,a0
67007600:	00a08021 	move	s0,a1
67007604:	02402021 	move	a0,s2
67007608:	24060408 	li	a2,1032
6700760c:	00002821 	move	a1,zero
67007610:	afb30424 	sw	s3,1060(sp)
67007614:	afbf0430 	sw	ra,1072(sp)
67007618:	afb5042c 	sw	s5,1068(sp)
6700761c:	0dc04748 	jal	67011d20 <memset>
67007620:	afb40428 	sw	s4,1064(sp)
67007624:	24020002 	li	v0,2
67007628:	3c136702 	lui	s3,0x6702
6700762c:	1202000d 	beq	s0,v0,67007664 <_item_cb+0x7c>
67007630:	02202021 	move	a0,s1
67007634:	24030003 	li	v1,3
67007638:	1203003c 	beq	s0,v1,6700772c <_item_cb+0x144>
6700763c:	00000000 	nop
67007640:	8fbf0430 	lw	ra,1072(sp)
67007644:	8fb5042c 	lw	s5,1068(sp)
67007648:	8fb40428 	lw	s4,1064(sp)
6700764c:	8fb30424 	lw	s3,1060(sp)
67007650:	8fb20420 	lw	s2,1056(sp)
67007654:	8fb1041c 	lw	s1,1052(sp)
67007658:	8fb00418 	lw	s0,1048(sp)
6700765c:	03e00008 	jr	ra
67007660:	27bd0438 	addiu	sp,sp,1080
67007664:	0dc0369d 	jal	6700da74 <menuview_get_menu>
67007668:	00000000 	nop
6700766c:	8c460004 	lw	a2,4(v0)
67007670:	8e659820 	lw	a1,-26592(s3)
67007674:	00408021 	move	s0,v0
67007678:	10c5fff1 	beq	a2,a1,67007640 <_item_cb+0x58>
6700767c:	00402021 	move	a0,v0
67007680:	0dc03673 	jal	6700d9cc <menu_get_cur_item>
67007684:	00000000 	nop
67007688:	3c046701 	lui	a0,0x6701
6700768c:	0040a021 	move	s4,v0
67007690:	24955ec4 	addiu	s5,a0,24260
67007694:	1040ffea 	beqz	v0,67007640 <_item_cb+0x58>
67007698:	24060200 	li	a2,512
6700769c:	8c450020 	lw	a1,32(v0)
670076a0:	0dc04632 	jal	670118c8 <strncpy>
670076a4:	8ea40224 	lw	a0,548(s5)
670076a8:	3c0b6701 	lui	t3,0x6701
670076ac:	240a0001 	li	t2,1
670076b0:	256460a4 	addiu	a0,t3,24740
670076b4:	0dc0011e 	jal	67000478 <setting_cfg_write>
670076b8:	aeaa022c 	sw	t2,556(s5)
670076bc:	24050001 	li	a1,1
670076c0:	0dc02bb7 	jal	6700aedc <setting_list_widget_menu_emit_signal>
670076c4:	02202021 	move	a0,s1
670076c8:	240703fb 	li	a3,1019
670076cc:	02402021 	move	a0,s2
670076d0:	0dc03770 	jal	6700ddc0 <broadcast_msg>
670076d4:	afa70010 	sw	a3,16(sp)
670076d8:	8e659820 	lw	a1,-26592(s3)
670076dc:	0dc03676 	jal	6700d9d8 <menu_get_item>
670076e0:	02002021 	move	a0,s0
670076e4:	3c096702 	lui	t1,0x6702
670076e8:	3c086702 	lui	t0,0x6702
670076ec:	8d279828 	lw	a3,-26584(t1)
670076f0:	2504979c 	addiu	a0,t0,-26724
670076f4:	10400003 	beqz	v0,67007704 <_item_cb+0x11c>
670076f8:	24060080 	li	a2,128
670076fc:	ac400004 	sw	zero,4(v0)
67007700:	ac400000 	sw	zero,0(v0)
67007704:	8e0c0004 	lw	t4,4(s0)
67007708:	8e85001c 	lw	a1,28(s4)
6700770c:	ae6c9820 	sw	t4,-26592(s3)
67007710:	ae870004 	sw	a3,4(s4)
67007714:	0dc04632 	jal	670118c8 <strncpy>
67007718:	ae870000 	sw	a3,0(s4)
6700771c:	0dc03688 	jal	6700da20 <menuview_paint>
67007720:	02202021 	move	a0,s1
67007724:	1000ffc7 	b	67007644 <_item_cb+0x5c>
67007728:	8fbf0430 	lw	ra,1072(sp)
6700772c:	0dc01d35 	jal	670074d4 <_menu_deinit>
67007730:	00000000 	nop
67007734:	02202021 	move	a0,s1
67007738:	0dc01e47 	jal	6700791c <setting_list_menu_main_enter>
6700773c:	24050001 	li	a1,1
67007740:	8fbf0430 	lw	ra,1072(sp)
67007744:	8fb5042c 	lw	s5,1068(sp)
67007748:	8fb40428 	lw	s4,1064(sp)
6700774c:	8fb30424 	lw	s3,1060(sp)
67007750:	8fb20420 	lw	s2,1056(sp)
67007754:	8fb1041c 	lw	s1,1052(sp)
67007758:	8fb00418 	lw	s0,1048(sp)
6700775c:	03e00008 	jr	ra
67007760:	27bd0438 	addiu	sp,sp,1080

67007764 <_menu_deinit>:
67007764:	27bdffe0 	addiu	sp,sp,-32
67007768:	afb20018 	sw	s2,24(sp)
6700776c:	afb10014 	sw	s1,20(sp)
67007770:	afb00010 	sw	s0,16(sp)
67007774:	afbf001c 	sw	ra,28(sp)
67007778:	3c106702 	lui	s0,0x6702
6700777c:	8e029830 	lw	v0,-26576(s0)
67007780:	3c126701 	lui	s2,0x6701
67007784:	2411ffff 	li	s1,-1
67007788:	00402021 	move	a0,v0
6700778c:	14400008 	bnez	v0,670077b0 <_menu_deinit+0x4c>
67007790:	00001821 	move	v1,zero
67007794:	8fbf001c 	lw	ra,28(sp)
67007798:	8fb20018 	lw	s2,24(sp)
6700779c:	8fb10014 	lw	s1,20(sp)
670077a0:	8fb00010 	lw	s0,16(sp)
670077a4:	00601021 	move	v0,v1
670077a8:	03e00008 	jr	ra
670077ac:	27bd0020 	addiu	sp,sp,32
670077b0:	0dc03667 	jal	6700d99c <menu_delete>
670077b4:	00000000 	nop
670077b8:	8e436c3c 	lw	v1,27708(s2)
670077bc:	ae009830 	sw	zero,-26576(s0)
670077c0:	10710004 	beq	v1,s1,670077d4 <_menu_deinit+0x70>
670077c4:	00602021 	move	a0,v1
670077c8:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
670077cc:	00000000 	nop
670077d0:	ae516c3c 	sw	s1,27708(s2)
670077d4:	24030001 	li	v1,1
670077d8:	8fbf001c 	lw	ra,28(sp)
670077dc:	8fb20018 	lw	s2,24(sp)
670077e0:	8fb10014 	lw	s1,20(sp)
670077e4:	8fb00010 	lw	s0,16(sp)
670077e8:	00601021 	move	v0,v1
670077ec:	03e00008 	jr	ra
670077f0:	27bd0020 	addiu	sp,sp,32

670077f4 <_menu_return>:
670077f4:	27bdffe8 	addiu	sp,sp,-24
670077f8:	afb00010 	sw	s0,16(sp)
670077fc:	afbf0014 	sw	ra,20(sp)
67007800:	0dc01dd9 	jal	67007764 <_menu_deinit>
67007804:	00808021 	move	s0,a0
67007808:	02002021 	move	a0,s0
6700780c:	8fbf0014 	lw	ra,20(sp)
67007810:	8fb00010 	lw	s0,16(sp)
67007814:	00002821 	move	a1,zero
67007818:	09c02bc6 	j	6700af18 <setting_list_widget_menu_exit>
6700781c:	27bd0018 	addiu	sp,sp,24

67007820 <_menu_update_minor_info>:
67007820:	27bdffe0 	addiu	sp,sp,-32
67007824:	3c046701 	lui	a0,0x6701
67007828:	afb00010 	sw	s0,16(sp)
6700782c:	afbf0018 	sw	ra,24(sp)
67007830:	afb10014 	sw	s1,20(sp)
67007834:	24906c40 	addiu	s0,a0,27712
67007838:	8e030018 	lw	v1,24(s0)
6700783c:	24020001 	li	v0,1
67007840:	10620012 	beq	v1,v0,6700788c <_menu_update_minor_info+0x6c>
67007844:	3c056702 	lui	a1,0x6702
67007848:	8e070038 	lw	a3,56(s0)
6700784c:	24060001 	li	a2,1
67007850:	10e60017 	beq	a3,a2,670078b0 <_menu_update_minor_info+0x90>
67007854:	3c086702 	lui	t0,0x6702
67007858:	8e0a00b8 	lw	t2,184(s0)
6700785c:	24090001 	li	t1,1
67007860:	1149001c 	beq	t2,t1,670078d4 <_menu_update_minor_info+0xb4>
67007864:	3c0b6702 	lui	t3,0x6702
67007868:	8e0d00d8 	lw	t5,216(s0)
6700786c:	240c0001 	li	t4,1
67007870:	11ac0021 	beq	t5,t4,670078f8 <_menu_update_minor_info+0xd8>
67007874:	3c0e6702 	lui	t6,0x6702
67007878:	8fbf0018 	lw	ra,24(sp)
6700787c:	8fb10014 	lw	s1,20(sp)
67007880:	8fb00010 	lw	s0,16(sp)
67007884:	03e00008 	jr	ra
67007888:	27bd0020 	addiu	sp,sp,32
6700788c:	8ca49830 	lw	a0,-26576(a1)
67007890:	0dc03676 	jal	6700d9d8 <menu_get_item>
67007894:	8e05001c 	lw	a1,28(s0)
67007898:	1040ffeb 	beqz	v0,67007848 <_menu_update_minor_info+0x28>
6700789c:	00408821 	move	s1,v0
670078a0:	0dc02767 	jal	67009d9c <setting_list_menu_theme_get_cur_selected_text>
670078a4:	00000000 	nop
670078a8:	1000ffe7 	b	67007848 <_menu_update_minor_info+0x28>
670078ac:	ae220020 	sw	v0,32(s1)
670078b0:	8d049830 	lw	a0,-26576(t0)
670078b4:	0dc03676 	jal	6700d9d8 <menu_get_item>
670078b8:	8e05003c 	lw	a1,60(s0)
670078bc:	1040ffe6 	beqz	v0,67007858 <_menu_update_minor_info+0x38>
670078c0:	00408821 	move	s1,v0
670078c4:	0dc0236c 	jal	67008db0 <setting_list_menu_screen_mode_get_cur_selected_text>
670078c8:	00000000 	nop
670078cc:	1000ffe2 	b	67007858 <_menu_update_minor_info+0x38>
670078d0:	ae220020 	sw	v0,32(s1)
670078d4:	8d649830 	lw	a0,-26576(t3)
670078d8:	0dc03676 	jal	6700d9d8 <menu_get_item>
670078dc:	8e0500bc 	lw	a1,188(s0)
670078e0:	1040ffe1 	beqz	v0,67007868 <_menu_update_minor_info+0x48>
670078e4:	00408821 	move	s1,v0
670078e8:	0dc01d60 	jal	67007580 <setting_list_menu_language_get_cur_selected_text>
670078ec:	00000000 	nop
670078f0:	1000ffdd 	b	67007868 <_menu_update_minor_info+0x48>
670078f4:	ae220020 	sw	v0,32(s1)
670078f8:	8e0500dc 	lw	a1,220(s0)
670078fc:	0dc03676 	jal	6700d9d8 <menu_get_item>
67007900:	8dc49830 	lw	a0,-26576(t6)
67007904:	1040ffdc 	beqz	v0,67007878 <_menu_update_minor_info+0x58>
67007908:	00408021 	move	s0,v0
6700790c:	0dc028f0 	jal	6700a3c0 <setting_list_menu_tvout_get_cur_selected_text>
67007910:	00000000 	nop
67007914:	1000ffd8 	b	67007878 <_menu_update_minor_info+0x58>
67007918:	ae020020 	sw	v0,32(s0)

6700791c <setting_list_menu_main_enter>:
6700791c:	27bdfdb8 	addiu	sp,sp,-584
67007920:	afb20230 	sw	s2,560(sp)
67007924:	27b20020 	addiu	s2,sp,32
67007928:	afb60240 	sw	s6,576(sp)
6700792c:	afb5023c 	sw	s5,572(sp)
67007930:	afb30234 	sw	s3,564(sp)
67007934:	0080a821 	move	s5,a0
67007938:	00a0b021 	move	s6,a1
6700793c:	02402021 	move	a0,s2
67007940:	00002821 	move	a1,zero
67007944:	24060208 	li	a2,520
67007948:	3c136702 	lui	s3,0x6702
6700794c:	afbf0244 	sw	ra,580(sp)
67007950:	afb40238 	sw	s4,568(sp)
67007954:	afb1022c 	sw	s1,556(sp)
67007958:	afb00228 	sw	s0,552(sp)
6700795c:	afa00018 	sw	zero,24(sp)
67007960:	0dc04748 	jal	67011d20 <memset>
67007964:	afa0001c 	sw	zero,28(sp)
67007968:	8e639830 	lw	v1,-26576(s3)
6700796c:	14600071 	bnez	v1,67007b34 <setting_list_menu_main_enter+0x218>
67007970:	8e659830 	lw	a1,-26576(s3)
67007974:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
67007978:	00000000 	nop
6700797c:	10400097 	beqz	v0,67007bdc <setting_list_menu_main_enter+0x2c0>
67007980:	00000000 	nop
67007984:	3c051ff7 	lui	a1,0x1ff7
67007988:	00402021 	move	a0,v0
6700798c:	0dc036fc 	jal	6700dbf0 <get_scene_child>
67007990:	34a59b0c 	ori	a1,a1,0x9b0c
67007994:	104000ad 	beqz	v0,67007c4c <setting_list_menu_main_enter+0x330>
67007998:	0040a021 	move	s4,v0
6700799c:	3c196701 	lui	t9,0x6701
670079a0:	27305ba4 	addiu	s0,t9,23460
670079a4:	02002021 	move	a0,s0
670079a8:	0dc00008 	jal	67000020 <setting_cfg_init>
670079ac:	2405000a 	li	a1,10
670079b0:	02002021 	move	a0,s0
670079b4:	0dc000ee 	jal	670003b8 <setting_cfg_read_all>
670079b8:	2405000a 	li	a1,10
670079bc:	8e0f0048 	lw	t7,72(s0)
670079c0:	3c186701 	lui	t8,0x6701
670079c4:	11e00079 	beqz	t7,67007bac <setting_list_menu_main_enter+0x290>
670079c8:	27116c40 	addiu	s1,t8,27712
670079cc:	8e1f0098 	lw	ra,152(s0)
670079d0:	53e00001 	beqzl	ra,670079d8 <setting_list_menu_main_enter+0xbc>
670079d4:	ae200038 	sw	zero,56(s1)
670079d8:	8e0300e8 	lw	v1,232(s0)
670079dc:	50600001 	beqzl	v1,670079e4 <setting_list_menu_main_enter+0xc8>
670079e0:	ae200058 	sw	zero,88(s1)
670079e4:	8e070138 	lw	a3,312(s0)
670079e8:	50e00001 	beqzl	a3,670079f0 <setting_list_menu_main_enter+0xd4>
670079ec:	ae200078 	sw	zero,120(s1)
670079f0:	8e040188 	lw	a0,392(s0)
670079f4:	50800001 	beqzl	a0,670079fc <setting_list_menu_main_enter+0xe0>
670079f8:	ae200098 	sw	zero,152(s1)
670079fc:	8e0501d8 	lw	a1,472(s0)
67007a00:	50a00001 	beqzl	a1,67007a08 <setting_list_menu_main_enter+0xec>
67007a04:	ae2000b8 	sw	zero,184(s1)
67007a08:	8e020228 	lw	v0,552(s0)
67007a0c:	50400001 	beqzl	v0,67007a14 <setting_list_menu_main_enter+0xf8>
67007a10:	ae2000d8 	sw	zero,216(s1)
67007a14:	8e060278 	lw	a2,632(s0)
67007a18:	50c00001 	beqzl	a2,67007a20 <setting_list_menu_main_enter+0x104>
67007a1c:	ae2000f8 	sw	zero,248(s1)
67007a20:	8e0802c8 	lw	t0,712(s0)
67007a24:	51000001 	beqzl	t0,67007a2c <setting_list_menu_main_enter+0x110>
67007a28:	ae200118 	sw	zero,280(s1)
67007a2c:	8e090318 	lw	t1,792(s0)
67007a30:	51200001 	beqzl	t1,67007a38 <setting_list_menu_main_enter+0x11c>
67007a34:	ae200138 	sw	zero,312(s1)
67007a38:	02002021 	move	a0,s0
67007a3c:	0dc0005c 	jal	67000170 <setting_cfg_deinit>
67007a40:	2405000a 	li	a1,10
67007a44:	02802021 	move	a0,s4
67007a48:	02202821 	move	a1,s1
67007a4c:	02403021 	move	a2,s2
67007a50:	0dc02cb0 	jal	6700b2c0 <menu_load_item_resource>
67007a54:	2407000a 	li	a3,10
67007a58:	0dc03664 	jal	6700d990 <menu_create>
67007a5c:	00408021 	move	s0,v0
67007a60:	1440002b 	bnez	v0,67007b10 <setting_list_menu_main_enter+0x1f4>
67007a64:	ae629830 	sw	v0,-26576(s3)
67007a68:	0dc042c8 	jal	67010b20 <__errno>
67007a6c:	3c146701 	lui	s4,0x6701
67007a70:	0dc042bf 	jal	67010afc <getpid>
67007a74:	0040a821 	move	s5,v0
67007a78:	3c136701 	lui	s3,0x6701
67007a7c:	8ea50000 	lw	a1,0(s5)
67007a80:	26842c64 	addiu	a0,s4,11364
67007a84:	00403021 	move	a2,v0
67007a88:	26673a94 	addiu	a3,s3,14996
67007a8c:	240300a9 	li	v1,169
67007a90:	3c0e6701 	lui	t6,0x6701
67007a94:	25cd2500 	addiu	t5,t6,9472
67007a98:	afa30010 	sw	v1,16(sp)
67007a9c:	0dc047e8 	jal	67011fa0 <printf>
67007aa0:	afad0014 	sw	t5,20(sp)
67007aa4:	0dc042c8 	jal	67010b20 <__errno>
67007aa8:	00000000 	nop
67007aac:	0dc042bf 	jal	67010afc <getpid>
67007ab0:	00409021 	move	s2,v0
67007ab4:	8e450000 	lw	a1,0(s2)
67007ab8:	3c0c6701 	lui	t4,0x6701
67007abc:	3c0b6701 	lui	t3,0x6701
67007ac0:	3c096701 	lui	t1,0x6701
67007ac4:	240a0055 	li	t2,85
67007ac8:	252824e0 	addiu	t0,t1,9440
67007acc:	25842cf8 	addiu	a0,t4,11512
67007ad0:	00403021 	move	a2,v0
67007ad4:	25673a94 	addiu	a3,t3,14996
67007ad8:	afaa0010 	sw	t2,16(sp)
67007adc:	0dc047e8 	jal	67011fa0 <printf>
67007ae0:	afa80014 	sw	t0,20(sp)
67007ae4:	8fbf0244 	lw	ra,580(sp)
67007ae8:	8fb60240 	lw	s6,576(sp)
67007aec:	8fb5023c 	lw	s5,572(sp)
67007af0:	8fb40238 	lw	s4,568(sp)
67007af4:	8fb30234 	lw	s3,564(sp)
67007af8:	8fb20230 	lw	s2,560(sp)
67007afc:	8fb1022c 	lw	s1,556(sp)
67007b00:	8fb00228 	lw	s0,552(sp)
67007b04:	00001021 	move	v0,zero
67007b08:	03e00008 	jr	ra
67007b0c:	27bd0248 	addiu	sp,sp,584
67007b10:	00402021 	move	a0,v0
67007b14:	02402821 	move	a1,s2
67007b18:	02003021 	move	a2,s0
67007b1c:	0dc0367f 	jal	6700d9fc <menu_append_items>
67007b20:	3c106702 	lui	s0,0x6702
67007b24:	8e049830 	lw	a0,-26576(s0)
67007b28:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
67007b2c:	00002821 	move	a1,zero
67007b30:	8e659830 	lw	a1,-26576(s3)
67007b34:	0dc0369a 	jal	6700da68 <menuview_set_menu>
67007b38:	02a02021 	move	a0,s5
67007b3c:	3c106701 	lui	s0,0x6701
67007b40:	02a02021 	move	a0,s5
67007b44:	0dc0368e 	jal	6700da38 <menuview_load_style>
67007b48:	24050008 	li	a1,8
67007b4c:	8e0a6c3c 	lw	t2,27708(s0)
67007b50:	2411ffff 	li	s1,-1
67007b54:	11510033 	beq	t2,s1,67007c24 <setting_list_menu_main_enter+0x308>
67007b58:	3c0d6700 	lui	t5,0x6700
67007b5c:	0dc01e08 	jal	67007820 <_menu_update_minor_info>
67007b60:	00000000 	nop
67007b64:	3c0f6702 	lui	t7,0x6702
67007b68:	8dee9b20 	lw	t6,-25824(t7)
67007b6c:	05c00027 	bltz	t6,67007c0c <setting_list_menu_main_enter+0x2f0>
67007b70:	3c186702 	lui	t8,0x6702
67007b74:	8f169b1c 	lw	s6,-25828(t8)
67007b78:	16c0000e 	bnez	s6,67007bb4 <setting_list_menu_main_enter+0x298>
67007b7c:	24040800 	li	a0,2048
67007b80:	8e629830 	lw	v0,-26576(s3)
67007b84:	8fbf0244 	lw	ra,580(sp)
67007b88:	8fb60240 	lw	s6,576(sp)
67007b8c:	8fb5023c 	lw	s5,572(sp)
67007b90:	8fb40238 	lw	s4,568(sp)
67007b94:	8fb30234 	lw	s3,564(sp)
67007b98:	8fb20230 	lw	s2,560(sp)
67007b9c:	8fb1022c 	lw	s1,556(sp)
67007ba0:	8fb00228 	lw	s0,552(sp)
67007ba4:	03e00008 	jr	ra
67007ba8:	27bd0248 	addiu	sp,sp,584
67007bac:	1000ff87 	b	670079cc <setting_list_menu_main_enter+0xb0>
67007bb0:	ae200018 	sw	zero,24(s1)
67007bb4:	0dc047c3 	jal	67011f0c <gui_wm_send_key_message>
67007bb8:	3c052000 	lui	a1,0x2000
67007bbc:	24040800 	li	a0,2048
67007bc0:	0dc047c3 	jal	67011f0c <gui_wm_send_key_message>
67007bc4:	3c050400 	lui	a1,0x400
67007bc8:	3c196701 	lui	t9,0x6701
67007bcc:	0dc047e8 	jal	67011fa0 <printf>
67007bd0:	27243ab0 	addiu	a0,t9,15024
67007bd4:	1000ffeb 	b	67007b84 <setting_list_menu_main_enter+0x268>
67007bd8:	8e629830 	lw	v0,-26576(s3)
67007bdc:	0dc042c8 	jal	67010b20 <__errno>
67007be0:	00000000 	nop
67007be4:	0dc042bf 	jal	67010afc <getpid>
67007be8:	00408021 	move	s0,v0
67007bec:	3c046701 	lui	a0,0x6701
67007bf0:	3c076701 	lui	a3,0x6701
67007bf4:	8e050000 	lw	a1,0(s0)
67007bf8:	24842cbc 	addiu	a0,a0,11452
67007bfc:	00403021 	move	a2,v0
67007c00:	24e73a94 	addiu	a3,a3,14996
67007c04:	1000ffa2 	b	67007a90 <setting_list_menu_main_enter+0x174>
67007c08:	24030095 	li	v1,149
67007c0c:	16c0001b 	bnez	s6,67007c7c <setting_list_menu_main_enter+0x360>
67007c10:	02a02021 	move	a0,s5
67007c14:	0dc03688 	jal	6700da20 <menuview_paint>
67007c18:	02a02021 	move	a0,s5
67007c1c:	1000ffd9 	b	67007b84 <setting_list_menu_main_enter+0x268>
67007c20:	8e629830 	lw	v0,-26576(s3)
67007c24:	3c0c6700 	lui	t4,0x6700
67007c28:	25b27764 	addiu	s2,t5,30564
67007c2c:	258b7820 	addiu	t3,t4,30752
67007c30:	02a02021 	move	a0,s5
67007c34:	27a50018 	addiu	a1,sp,24
67007c38:	afb20018 	sw	s2,24(sp)
67007c3c:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
67007c40:	afab001c 	sw	t3,28(sp)
67007c44:	1000ffc5 	b	67007b5c <setting_list_menu_main_enter+0x240>
67007c48:	ae026c3c 	sw	v0,27708(s0)
67007c4c:	0dc042c8 	jal	67010b20 <__errno>
67007c50:	00000000 	nop
67007c54:	0dc042bf 	jal	67010afc <getpid>
67007c58:	00408821 	move	s1,v0
67007c5c:	3c066701 	lui	a2,0x6701
67007c60:	24c43ac0 	addiu	a0,a2,15040
67007c64:	8e250000 	lw	a1,0(s1)
67007c68:	00403021 	move	a2,v0
67007c6c:	3c026701 	lui	v0,0x6701
67007c70:	24473a94 	addiu	a3,v0,14996
67007c74:	1000ff86 	b	67007a90 <setting_list_menu_main_enter+0x174>
67007c78:	2403009d 	li	v1,157
67007c7c:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
67007c80:	02c02821 	move	a1,s6
67007c84:	1000ffbf 	b	67007b84 <setting_list_menu_main_enter+0x268>
67007c88:	8e629830 	lw	v0,-26576(s3)

67007c8c <_theme_cb>:
67007c8c:	00a01821 	move	v1,a1
67007c90:	24020002 	li	v0,2
67007c94:	10620006 	beq	v1,v0,67007cb0 <_theme_cb+0x24>
67007c98:	00002821 	move	a1,zero
67007c9c:	24050003 	li	a1,3
67007ca0:	10650005 	beq	v1,a1,67007cb8 <_theme_cb+0x2c>
67007ca4:	00000000 	nop
67007ca8:	03e00008 	jr	ra
67007cac:	00000000 	nop
67007cb0:	09c02781 	j	67009e04 <setting_list_menu_theme_enter>
67007cb4:	00000000 	nop
67007cb8:	09c01dfd 	j	670077f4 <_menu_return>
67007cbc:	00000000 	nop

67007cc0 <_screen_mode_cb>:
67007cc0:	00a01821 	move	v1,a1
67007cc4:	24020002 	li	v0,2
67007cc8:	10620006 	beq	v1,v0,67007ce4 <_screen_mode_cb+0x24>
67007ccc:	00002821 	move	a1,zero
67007cd0:	24050003 	li	a1,3
67007cd4:	10650005 	beq	v1,a1,67007cec <_screen_mode_cb+0x2c>
67007cd8:	00000000 	nop
67007cdc:	03e00008 	jr	ra
67007ce0:	00000000 	nop
67007ce4:	09c02305 	j	67008c14 <setting_list_menu_screen_mode_enter>
67007ce8:	00000000 	nop
67007cec:	09c01dfd 	j	670077f4 <_menu_return>
67007cf0:	00000000 	nop

67007cf4 <_display_cb>:
67007cf4:	00a01821 	move	v1,a1
67007cf8:	24020002 	li	v0,2
67007cfc:	10620006 	beq	v1,v0,67007d18 <_display_cb+0x24>
67007d00:	00002821 	move	a1,zero
67007d04:	24050003 	li	a1,3
67007d08:	10650005 	beq	v1,a1,67007d20 <_display_cb+0x2c>
67007d0c:	00000000 	nop
67007d10:	03e00008 	jr	ra
67007d14:	00000000 	nop
67007d18:	09c01203 	j	6700480c <setting_list_menu_display_enter>
67007d1c:	00000000 	nop
67007d20:	09c01dfd 	j	670077f4 <_menu_return>
67007d24:	00000000 	nop

67007d28 <_power_cb>:
67007d28:	00a01821 	move	v1,a1
67007d2c:	24020002 	li	v0,2
67007d30:	10620006 	beq	v1,v0,67007d4c <_power_cb+0x24>
67007d34:	00002821 	move	a1,zero
67007d38:	24050003 	li	a1,3
67007d3c:	10650005 	beq	v1,a1,67007d54 <_power_cb+0x2c>
67007d40:	00000000 	nop
67007d44:	03e00008 	jr	ra
67007d48:	00000000 	nop
67007d4c:	09c01fe3 	j	67007f8c <setting_list_menu_power_enter>
67007d50:	00000000 	nop
67007d54:	09c01dfd 	j	670077f4 <_menu_return>
67007d58:	00000000 	nop

67007d5c <_date_time_cb>:
67007d5c:	00a01821 	move	v1,a1
67007d60:	24020002 	li	v0,2
67007d64:	10620006 	beq	v1,v0,67007d80 <_date_time_cb+0x24>
67007d68:	00002821 	move	a1,zero
67007d6c:	24050003 	li	a1,3
67007d70:	10650005 	beq	v1,a1,67007d88 <_date_time_cb+0x2c>
67007d74:	00000000 	nop
67007d78:	03e00008 	jr	ra
67007d7c:	00000000 	nop
67007d80:	09c01069 	j	670041a4 <setting_list_menu_date_time_enter>
67007d84:	00000000 	nop
67007d88:	09c01dfd 	j	670077f4 <_menu_return>
67007d8c:	00000000 	nop

67007d90 <_language_cb>:
67007d90:	00a01821 	move	v1,a1
67007d94:	24020002 	li	v0,2
67007d98:	10620006 	beq	v1,v0,67007db4 <_language_cb+0x24>
67007d9c:	00002821 	move	a1,zero
67007da0:	24050003 	li	a1,3
67007da4:	10650005 	beq	v1,a1,67007dbc <_language_cb+0x2c>
67007da8:	00000000 	nop
67007dac:	03e00008 	jr	ra
67007db0:	00000000 	nop
67007db4:	09c01cf2 	j	670073c8 <setting_list_menu_language_enter>
67007db8:	00000000 	nop
67007dbc:	09c01dfd 	j	670077f4 <_menu_return>
67007dc0:	00000000 	nop

67007dc4 <_tvout_cb>:
67007dc4:	00a01821 	move	v1,a1
67007dc8:	24020002 	li	v0,2
67007dcc:	10620006 	beq	v1,v0,67007de8 <_tvout_cb+0x24>
67007dd0:	00002821 	move	a1,zero
67007dd4:	24050003 	li	a1,3
67007dd8:	10650005 	beq	v1,a1,67007df0 <_tvout_cb+0x2c>
67007ddc:	00000000 	nop
67007de0:	03e00008 	jr	ra
67007de4:	00000000 	nop
67007de8:	09c02889 	j	6700a224 <setting_list_menu_tvout_enter>
67007dec:	00000000 	nop
67007df0:	09c01dfd 	j	670077f4 <_menu_return>
67007df4:	00000000 	nop

67007df8 <_sync_plist_cb>:
67007df8:	27bdfbd8 	addiu	sp,sp,-1064
67007dfc:	afb20420 	sw	s2,1056(sp)
67007e00:	27b20010 	addiu	s2,sp,16
67007e04:	afb1041c 	sw	s1,1052(sp)
67007e08:	afb00418 	sw	s0,1048(sp)
67007e0c:	00808821 	move	s1,a0
67007e10:	00a08021 	move	s0,a1
67007e14:	24060408 	li	a2,1032
67007e18:	02402021 	move	a0,s2
67007e1c:	afbf0424 	sw	ra,1060(sp)
67007e20:	0dc04748 	jal	67011d20 <memset>
67007e24:	00002821 	move	a1,zero
67007e28:	24030002 	li	v1,2
67007e2c:	12030009 	beq	s0,v1,67007e54 <_sync_plist_cb+0x5c>
67007e30:	24020003 	li	v0,3
67007e34:	12020019 	beq	s0,v0,67007e9c <_sync_plist_cb+0xa4>
67007e38:	02202021 	move	a0,s1
67007e3c:	8fbf0424 	lw	ra,1060(sp)
67007e40:	8fb20420 	lw	s2,1056(sp)
67007e44:	8fb1041c 	lw	s1,1052(sp)
67007e48:	8fb00418 	lw	s0,1048(sp)
67007e4c:	03e00008 	jr	ra
67007e50:	27bd0428 	addiu	sp,sp,1064
67007e54:	0dc03782 	jal	6700de08 <enter_background_mode>
67007e58:	00000000 	nop
67007e5c:	3c056701 	lui	a1,0x6701
67007e60:	27a40014 	addiu	a0,sp,20
67007e64:	240607d1 	li	a2,2001
67007e68:	24a53b08 	addiu	a1,a1,15112
67007e6c:	0dc0461f 	jal	6701187c <strcpy>
67007e70:	afa60010 	sw	a2,16(sp)
67007e74:	3c046701 	lui	a0,0x6701
67007e78:	02402821 	move	a1,s2
67007e7c:	0dc0376d 	jal	6700ddb4 <send_async_msg>
67007e80:	24842e0c 	addiu	a0,a0,11788
67007e84:	8fbf0424 	lw	ra,1060(sp)
67007e88:	8fb20420 	lw	s2,1056(sp)
67007e8c:	8fb1041c 	lw	s1,1052(sp)
67007e90:	8fb00418 	lw	s0,1048(sp)
67007e94:	03e00008 	jr	ra
67007e98:	27bd0428 	addiu	sp,sp,1064
67007e9c:	0dc01dfd 	jal	670077f4 <_menu_return>
67007ea0:	00000000 	nop
67007ea4:	8fbf0424 	lw	ra,1060(sp)
67007ea8:	8fb20420 	lw	s2,1056(sp)
67007eac:	8fb1041c 	lw	s1,1052(sp)
67007eb0:	8fb00418 	lw	s0,1048(sp)
67007eb4:	03e00008 	jr	ra
67007eb8:	27bd0428 	addiu	sp,sp,1064

67007ebc <_advanced_cb>:
67007ebc:	00a01821 	move	v1,a1
67007ec0:	24020002 	li	v0,2
67007ec4:	10620006 	beq	v1,v0,67007ee0 <_advanced_cb+0x24>
67007ec8:	00002821 	move	a1,zero
67007ecc:	24050003 	li	a1,3
67007ed0:	10650005 	beq	v1,a1,67007ee8 <_advanced_cb+0x2c>
67007ed4:	00000000 	nop
67007ed8:	03e00008 	jr	ra
67007edc:	00000000 	nop
67007ee0:	09c0026a 	j	670009a8 <setting_list_menu_advanced_enter>
67007ee4:	00000000 	nop
67007ee8:	09c01dfd 	j	670077f4 <_menu_return>
67007eec:	00000000 	nop

67007ef0 <_adjust_screen_size_cb>:
67007ef0:	27bdfbe0 	addiu	sp,sp,-1056
67007ef4:	00a01821 	move	v1,a1
67007ef8:	24020002 	li	v0,2
67007efc:	afb00418 	sw	s0,1048(sp)
67007f00:	afbf041c 	sw	ra,1052(sp)
67007f04:	27b00010 	addiu	s0,sp,16
67007f08:	24060408 	li	a2,1032
67007f0c:	1062000d 	beq	v1,v0,67007f44 <_adjust_screen_size_cb+0x54>
67007f10:	00002821 	move	a1,zero
67007f14:	24050003 	li	a1,3
67007f18:	10650004 	beq	v1,a1,67007f2c <_adjust_screen_size_cb+0x3c>
67007f1c:	8fbf041c 	lw	ra,1052(sp)
67007f20:	8fb00418 	lw	s0,1048(sp)
67007f24:	03e00008 	jr	ra
67007f28:	27bd0420 	addiu	sp,sp,1056
67007f2c:	0dc01dfd 	jal	670077f4 <_menu_return>
67007f30:	00000000 	nop
67007f34:	8fbf041c 	lw	ra,1052(sp)
67007f38:	8fb00418 	lw	s0,1048(sp)
67007f3c:	03e00008 	jr	ra
67007f40:	27bd0420 	addiu	sp,sp,1056
67007f44:	0dc04748 	jal	67011d20 <memset>
67007f48:	02002021 	move	a0,s0
67007f4c:	0dc03782 	jal	6700de08 <enter_background_mode>
67007f50:	00000000 	nop
67007f54:	3c066701 	lui	a2,0x6701
67007f58:	24c53b30 	addiu	a1,a2,15152
67007f5c:	27a40014 	addiu	a0,sp,20
67007f60:	240307d1 	li	v1,2001
67007f64:	0dc0461f 	jal	6701187c <strcpy>
67007f68:	afa30010 	sw	v1,16(sp)
67007f6c:	3c046701 	lui	a0,0x6701
67007f70:	02002821 	move	a1,s0
67007f74:	0dc0376d 	jal	6700ddb4 <send_async_msg>
67007f78:	24842e0c 	addiu	a0,a0,11788
67007f7c:	8fbf041c 	lw	ra,1052(sp)
67007f80:	8fb00418 	lw	s0,1048(sp)
67007f84:	03e00008 	jr	ra
67007f88:	27bd0420 	addiu	sp,sp,1056

67007f8c <setting_list_menu_power_enter>:
67007f8c:	27bdff50 	addiu	sp,sp,-176
67007f90:	afb5009c 	sw	s5,156(sp)
67007f94:	27b50020 	addiu	s5,sp,32
67007f98:	afb40098 	sw	s4,152(sp)
67007f9c:	afb20090 	sw	s2,144(sp)
67007fa0:	afa500b4 	sw	a1,180(sp)
67007fa4:	3c126702 	lui	s2,0x6702
67007fa8:	0080a021 	move	s4,a0
67007fac:	00002821 	move	a1,zero
67007fb0:	02a02021 	move	a0,s5
67007fb4:	24060068 	li	a2,104
67007fb8:	afbe00a8 	sw	s8,168(sp)
67007fbc:	afbf00ac 	sw	ra,172(sp)
67007fc0:	afb700a4 	sw	s7,164(sp)
67007fc4:	afb600a0 	sw	s6,160(sp)
67007fc8:	afb30094 	sw	s3,148(sp)
67007fcc:	afb1008c 	sw	s1,140(sp)
67007fd0:	afb00088 	sw	s0,136(sp)
67007fd4:	afa00018 	sw	zero,24(sp)
67007fd8:	0dc04748 	jal	67011d20 <memset>
67007fdc:	afa0001c 	sw	zero,28(sp)
67007fe0:	8e439838 	lw	v1,-26568(s2)
67007fe4:	14600060 	bnez	v1,67008168 <setting_list_menu_power_enter+0x1dc>
67007fe8:	0240f021 	move	s8,s2
67007fec:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
67007ff0:	00000000 	nop
67007ff4:	1040007c 	beqz	v0,670081e8 <setting_list_menu_power_enter+0x25c>
67007ff8:	00000000 	nop
67007ffc:	3c051dac 	lui	a1,0x1dac
67008000:	00402021 	move	a0,v0
67008004:	0dc036fc 	jal	6700dbf0 <get_scene_child>
67008008:	34a5f160 	ori	a1,a1,0xf160
6700800c:	1040008a 	beqz	v0,67008238 <setting_list_menu_power_enter+0x2ac>
67008010:	00408821 	move	s1,v0
67008014:	3c166701 	lui	s6,0x6701
67008018:	26d05974 	addiu	s0,s6,22900
6700801c:	02002021 	move	a0,s0
67008020:	0dc00008 	jal	67000020 <setting_cfg_init>
67008024:	24050002 	li	a1,2
67008028:	02002021 	move	a0,s0
6700802c:	0dc000ee 	jal	670003b8 <setting_cfg_read_all>
67008030:	24050002 	li	a1,2
67008034:	8e0f0048 	lw	t7,72(s0)
67008038:	3c136701 	lui	s3,0x6701
6700803c:	11e00068 	beqz	t7,670081e0 <setting_list_menu_power_enter+0x254>
67008040:	26767180 	addiu	s6,s3,29056
67008044:	8e170098 	lw	s7,152(s0)
67008048:	52e00001 	beqzl	s7,67008050 <setting_list_menu_power_enter+0xc4>
6700804c:	aec00038 	sw	zero,56(s6)
67008050:	02002021 	move	a0,s0
67008054:	0dc0005c 	jal	67000170 <setting_cfg_deinit>
67008058:	24050002 	li	a1,2
6700805c:	02202021 	move	a0,s1
67008060:	02c02821 	move	a1,s6
67008064:	02a03021 	move	a2,s5
67008068:	0dc02cb0 	jal	6700b2c0 <menu_load_item_resource>
6700806c:	24070002 	li	a3,2
67008070:	8ed80018 	lw	t8,24(s6)
67008074:	24110001 	li	s1,1
67008078:	1311007b 	beq	t8,s1,67008268 <setting_list_menu_power_enter+0x2dc>
6700807c:	0040b821 	move	s7,v0
67008080:	8ecd0038 	lw	t5,56(s6)
67008084:	11b10091 	beq	t5,s1,670082cc <setting_list_menu_power_enter+0x340>
67008088:	3c096701 	lui	t1,0x6701
6700808c:	0dc03664 	jal	6700d990 <menu_create>
67008090:	00000000 	nop
67008094:	1440002d 	bnez	v0,6700814c <setting_list_menu_power_enter+0x1c0>
67008098:	afc29838 	sw	v0,-26568(s8)
6700809c:	0dc042c8 	jal	67010b20 <__errno>
670080a0:	3c156701 	lui	s5,0x6701
670080a4:	0dc042bf 	jal	67010afc <getpid>
670080a8:	0040f021 	move	s8,v0
670080ac:	3c146701 	lui	s4,0x6701
670080b0:	8fc50000 	lw	a1,0(s8)
670080b4:	26a42c64 	addiu	a0,s5,11364
670080b8:	00403021 	move	a2,v0
670080bc:	26873b58 	addiu	a3,s4,15192
670080c0:	240300c2 	li	v1,194
670080c4:	3c0e6701 	lui	t6,0x6701
670080c8:	25cd252c 	addiu	t5,t6,9516
670080cc:	afa30010 	sw	v1,16(sp)
670080d0:	0dc047e8 	jal	67011fa0 <printf>
670080d4:	afad0014 	sw	t5,20(sp)
670080d8:	0dc042c8 	jal	67010b20 <__errno>
670080dc:	00000000 	nop
670080e0:	0dc042bf 	jal	67010afc <getpid>
670080e4:	00409021 	move	s2,v0
670080e8:	8e450000 	lw	a1,0(s2)
670080ec:	3c0c6701 	lui	t4,0x6701
670080f0:	3c0b6701 	lui	t3,0x6701
670080f4:	3c096701 	lui	t1,0x6701
670080f8:	240a0074 	li	t2,116
670080fc:	2528250c 	addiu	t0,t1,9484
67008100:	25842cf8 	addiu	a0,t4,11512
67008104:	00403021 	move	a2,v0
67008108:	25673b58 	addiu	a3,t3,15192
6700810c:	afaa0010 	sw	t2,16(sp)
67008110:	0dc047e8 	jal	67011fa0 <printf>
67008114:	afa80014 	sw	t0,20(sp)
67008118:	8fbf00ac 	lw	ra,172(sp)
6700811c:	8fbe00a8 	lw	s8,168(sp)
67008120:	8fb700a4 	lw	s7,164(sp)
67008124:	8fb600a0 	lw	s6,160(sp)
67008128:	8fb5009c 	lw	s5,156(sp)
6700812c:	8fb40098 	lw	s4,152(sp)
67008130:	8fb30094 	lw	s3,148(sp)
67008134:	8fb20090 	lw	s2,144(sp)
67008138:	8fb1008c 	lw	s1,140(sp)
6700813c:	8fb00088 	lw	s0,136(sp)
67008140:	00001021 	move	v0,zero
67008144:	03e00008 	jr	ra
67008148:	27bd00b0 	addiu	sp,sp,176
6700814c:	00402021 	move	a0,v0
67008150:	02a02821 	move	a1,s5
67008154:	0dc0367f 	jal	6700d9fc <menu_append_items>
67008158:	02e03021 	move	a2,s7
6700815c:	8fc49838 	lw	a0,-26568(s8)
67008160:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
67008164:	00002821 	move	a1,zero
67008168:	8e459838 	lw	a1,-26568(s2)
6700816c:	0dc0369a 	jal	6700da68 <menuview_set_menu>
67008170:	02802021 	move	a0,s4
67008174:	3c106701 	lui	s0,0x6701
67008178:	02802021 	move	a0,s4
6700817c:	0dc0368e 	jal	6700da38 <menuview_load_style>
67008180:	24050008 	li	a1,8
67008184:	8e166d80 	lw	s6,28032(s0)
67008188:	2412ffff 	li	s2,-1
6700818c:	12d20022 	beq	s6,s2,67008218 <setting_list_menu_power_enter+0x28c>
67008190:	3c066701 	lui	a2,0x6701
67008194:	8fa500b4 	lw	a1,180(sp)
67008198:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
6700819c:	02802021 	move	a0,s4
670081a0:	3c0b6702 	lui	t3,0x6702
670081a4:	3c0a6702 	lui	t2,0x6702
670081a8:	8d629838 	lw	v0,-26568(t3)
670081ac:	ad549834 	sw	s4,-26572(t2)
670081b0:	8fbf00ac 	lw	ra,172(sp)
670081b4:	8fbe00a8 	lw	s8,168(sp)
670081b8:	8fb700a4 	lw	s7,164(sp)
670081bc:	8fb600a0 	lw	s6,160(sp)
670081c0:	8fb5009c 	lw	s5,156(sp)
670081c4:	8fb40098 	lw	s4,152(sp)
670081c8:	8fb30094 	lw	s3,148(sp)
670081cc:	8fb20090 	lw	s2,144(sp)
670081d0:	8fb1008c 	lw	s1,140(sp)
670081d4:	8fb00088 	lw	s0,136(sp)
670081d8:	03e00008 	jr	ra
670081dc:	27bd00b0 	addiu	sp,sp,176
670081e0:	1000ff98 	b	67008044 <setting_list_menu_power_enter+0xb8>
670081e4:	aec00018 	sw	zero,24(s6)
670081e8:	0dc042c8 	jal	67010b20 <__errno>
670081ec:	00000000 	nop
670081f0:	0dc042bf 	jal	67010afc <getpid>
670081f4:	00408021 	move	s0,v0
670081f8:	3c046701 	lui	a0,0x6701
670081fc:	3c076701 	lui	a3,0x6701
67008200:	8e050000 	lw	a1,0(s0)
67008204:	24842cbc 	addiu	a0,a0,11452
67008208:	00403021 	move	a2,v0
6700820c:	24e73b58 	addiu	a3,a3,15192
67008210:	1000ffac 	b	670080c4 <setting_list_menu_power_enter+0x138>
67008214:	2403009f 	li	v1,159
67008218:	24d783dc 	addiu	s7,a2,-31780
6700821c:	02802021 	move	a0,s4
67008220:	27a50018 	addiu	a1,sp,24
67008224:	afb70018 	sw	s7,24(sp)
67008228:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
6700822c:	afa0001c 	sw	zero,28(sp)
67008230:	1000ffd8 	b	67008194 <setting_list_menu_power_enter+0x208>
67008234:	ae026d80 	sw	v0,28032(s0)
67008238:	0dc042c8 	jal	67010b20 <__errno>
6700823c:	00000000 	nop
67008240:	0dc042bf 	jal	67010afc <getpid>
67008244:	00408821 	move	s1,v0
67008248:	3c066701 	lui	a2,0x6701
6700824c:	24c43b74 	addiu	a0,a2,15220
67008250:	8e250000 	lw	a1,0(s1)
67008254:	00403021 	move	a2,v0
67008258:	3c026701 	lui	v0,0x6701
6700825c:	24473b58 	addiu	a3,v0,15192
67008260:	1000ff98 	b	670080c4 <setting_list_menu_power_enter+0x138>
67008264:	240300a7 	li	v1,167
67008268:	3c0c6701 	lui	t4,0x6701
6700826c:	8d86604c 	lw	a2,24652(t4)
67008270:	3c026701 	lui	v0,0x6701
67008274:	24446fa4 	addiu	a0,v0,28580
67008278:	0dc02d06 	jal	6700b418 <maps_find>
6700827c:	24050007 	li	a1,7
67008280:	00025900 	sll	t3,v0,0x4
67008284:	01624821 	addu	t1,t3,v0
67008288:	3c0a6702 	lui	t2,0x6702
6700828c:	3c056701 	lui	a1,0x6701
67008290:	25509880 	addiu	s0,t2,-26496
67008294:	00093080 	sll	a2,t1,0x2
67008298:	24a46fa8 	addiu	a0,a1,28584
6700829c:	00c42821 	addu	a1,a2,a0
670082a0:	3c086702 	lui	t0,0x6702
670082a4:	02002021 	move	a0,s0
670082a8:	24060040 	li	a2,64
670082ac:	0dc04632 	jal	670118c8 <strncpy>
670082b0:	ad0298c0 	sw	v0,-26432(t0)
670082b4:	8ec3001c 	lw	v1,28(s6)
670082b8:	24070034 	li	a3,52
670082bc:	7067f802 	mul	ra,v1,a3
670082c0:	03fdc821 	addu	t9,ra,sp
670082c4:	1000ff6e 	b	67008080 <setting_list_menu_power_enter+0xf4>
670082c8:	af300040 	sw	s0,64(t9)
670082cc:	8d26609c 	lw	a2,24732(t1)
670082d0:	3c056701 	lui	a1,0x6701
670082d4:	24a46d84 	addiu	a0,a1,28036
670082d8:	0dc02d06 	jal	6700b418 <maps_find>
670082dc:	24050008 	li	a1,8
670082e0:	00022100 	sll	a0,v0,0x4
670082e4:	00821821 	addu	v1,a0,v0
670082e8:	3c086701 	lui	t0,0x6701
670082ec:	3c106702 	lui	s0,0x6702
670082f0:	2613983c 	addiu	s3,s0,-26564
670082f4:	00033880 	sll	a3,v1,0x2
670082f8:	251f6d88 	addiu	ra,t0,28040
670082fc:	3c196702 	lui	t9,0x6702
67008300:	00ff2821 	addu	a1,a3,ra
67008304:	02602021 	move	a0,s3
67008308:	24060040 	li	a2,64
6700830c:	0dc04632 	jal	670118c8 <strncpy>
67008310:	af22987c 	sw	v0,-26500(t9)
67008314:	8ed8003c 	lw	t8,60(s6)
67008318:	240f0034 	li	t7,52
6700831c:	730f7002 	mul	t6,t8,t7
67008320:	01dd8821 	addu	s1,t6,sp
67008324:	1000ff59 	b	6700808c <setting_list_menu_power_enter+0x100>
67008328:	ae330040 	sw	s3,64(s1)

6700832c <_delete_sleep_time_adjust_widget>:
6700832c:	27bdffe8 	addiu	sp,sp,-24
67008330:	afb00010 	sw	s0,16(sp)
67008334:	afbf0014 	sw	ra,20(sp)
67008338:	3c106702 	lui	s0,0x6702
6700833c:	8e029b10 	lw	v0,-25840(s0)
67008340:	8c430018 	lw	v1,24(v0)
67008344:	14600006 	bnez	v1,67008360 <_delete_sleep_time_adjust_widget+0x34>
67008348:	00602021 	move	a0,v1
6700834c:	8fbf0014 	lw	ra,20(sp)
67008350:	8fb00010 	lw	s0,16(sp)
67008354:	24020001 	li	v0,1
67008358:	03e00008 	jr	ra
6700835c:	27bd0018 	addiu	sp,sp,24
67008360:	0dc0363a 	jal	6700d8e8 <adjust_delete>
67008364:	00000000 	nop
67008368:	8e049b10 	lw	a0,-25840(s0)
6700836c:	8fbf0014 	lw	ra,20(sp)
67008370:	8fb00010 	lw	s0,16(sp)
67008374:	24020001 	li	v0,1
67008378:	27bd0018 	addiu	sp,sp,24
6700837c:	03e00008 	jr	ra
67008380:	ac800018 	sw	zero,24(a0)

67008384 <_delete_idle_time_adjust_widget>:
67008384:	27bdffe8 	addiu	sp,sp,-24
67008388:	afb00010 	sw	s0,16(sp)
6700838c:	afbf0014 	sw	ra,20(sp)
67008390:	3c106702 	lui	s0,0x6702
67008394:	8e029b10 	lw	v0,-25840(s0)
67008398:	8c430018 	lw	v1,24(v0)
6700839c:	14600006 	bnez	v1,670083b8 <_delete_idle_time_adjust_widget+0x34>
670083a0:	00602021 	move	a0,v1
670083a4:	8fbf0014 	lw	ra,20(sp)
670083a8:	8fb00010 	lw	s0,16(sp)
670083ac:	24020001 	li	v0,1
670083b0:	03e00008 	jr	ra
670083b4:	27bd0018 	addiu	sp,sp,24
670083b8:	0dc0363a 	jal	6700d8e8 <adjust_delete>
670083bc:	00000000 	nop
670083c0:	8e049b10 	lw	a0,-25840(s0)
670083c4:	8fbf0014 	lw	ra,20(sp)
670083c8:	8fb00010 	lw	s0,16(sp)
670083cc:	24020001 	li	v0,1
670083d0:	27bd0018 	addiu	sp,sp,24
670083d4:	03e00008 	jr	ra
670083d8:	ac800018 	sw	zero,24(a0)

670083dc <_menu_deinit>:
670083dc:	27bdffe0 	addiu	sp,sp,-32
670083e0:	afb20018 	sw	s2,24(sp)
670083e4:	afb10014 	sw	s1,20(sp)
670083e8:	afb00010 	sw	s0,16(sp)
670083ec:	afbf001c 	sw	ra,28(sp)
670083f0:	3c106702 	lui	s0,0x6702
670083f4:	8e029838 	lw	v0,-26568(s0)
670083f8:	3c126701 	lui	s2,0x6701
670083fc:	2411ffff 	li	s1,-1
67008400:	00402021 	move	a0,v0
67008404:	14400008 	bnez	v0,67008428 <_menu_deinit+0x4c>
67008408:	00001821 	move	v1,zero
6700840c:	8fbf001c 	lw	ra,28(sp)
67008410:	8fb20018 	lw	s2,24(sp)
67008414:	8fb10014 	lw	s1,20(sp)
67008418:	8fb00010 	lw	s0,16(sp)
6700841c:	00601021 	move	v0,v1
67008420:	03e00008 	jr	ra
67008424:	27bd0020 	addiu	sp,sp,32
67008428:	0dc03667 	jal	6700d99c <menu_delete>
6700842c:	00000000 	nop
67008430:	8e436d80 	lw	v1,28032(s2)
67008434:	ae009838 	sw	zero,-26568(s0)
67008438:	10710004 	beq	v1,s1,6700844c <_menu_deinit+0x70>
6700843c:	00602021 	move	a0,v1
67008440:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
67008444:	00000000 	nop
67008448:	ae516d80 	sw	s1,28032(s2)
6700844c:	3c046702 	lui	a0,0x6702
67008450:	0dc020e1 	jal	67008384 <_delete_idle_time_adjust_widget>
67008454:	ac809834 	sw	zero,-26572(a0)
67008458:	0dc020cb 	jal	6700832c <_delete_sleep_time_adjust_widget>
6700845c:	00000000 	nop
67008460:	24030001 	li	v1,1
67008464:	8fbf001c 	lw	ra,28(sp)
67008468:	8fb20018 	lw	s2,24(sp)
6700846c:	8fb10014 	lw	s1,20(sp)
67008470:	8fb00010 	lw	s0,16(sp)
67008474:	00601021 	move	v0,v1
67008478:	03e00008 	jr	ra
6700847c:	27bd0020 	addiu	sp,sp,32

67008480 <_menu_return>:
67008480:	27bdffe8 	addiu	sp,sp,-24
67008484:	afb00010 	sw	s0,16(sp)
67008488:	afbf0014 	sw	ra,20(sp)
6700848c:	0dc020f7 	jal	670083dc <_menu_deinit>
67008490:	00808021 	move	s0,a0
67008494:	02002021 	move	a0,s0
67008498:	8fbf0014 	lw	ra,20(sp)
6700849c:	8fb00010 	lw	s0,16(sp)
670084a0:	24050001 	li	a1,1
670084a4:	09c01e47 	j	6700791c <setting_list_menu_main_enter>
670084a8:	27bd0018 	addiu	sp,sp,24

670084ac <_sleep_time_cb>:
670084ac:	27bdfeb8 	addiu	sp,sp,-328
670084b0:	24020002 	li	v0,2
670084b4:	afbf0140 	sw	ra,320(sp)
670084b8:	afb1013c 	sw	s1,316(sp)
670084bc:	10a20008 	beq	a1,v0,670084e0 <_sleep_time_cb+0x34>
670084c0:	afb00138 	sw	s0,312(sp)
670084c4:	24030003 	li	v1,3
670084c8:	10a30040 	beq	a1,v1,670085cc <_sleep_time_cb+0x120>
670084cc:	8fbf0140 	lw	ra,320(sp)
670084d0:	8fb1013c 	lw	s1,316(sp)
670084d4:	8fb00138 	lw	s0,312(sp)
670084d8:	03e00008 	jr	ra
670084dc:	27bd0148 	addiu	sp,sp,328
670084e0:	27b00018 	addiu	s0,sp,24
670084e4:	02002021 	move	a0,s0
670084e8:	00002821 	move	a1,zero
670084ec:	0dc04748 	jal	67011d20 <memset>
670084f0:	24060120 	li	a2,288
670084f4:	3c056702 	lui	a1,0x6702
670084f8:	3c066701 	lui	a2,0x6701
670084fc:	8ca49838 	lw	a0,-26568(a1)
67008500:	0dc03676 	jal	6700d9d8 <menu_get_item>
67008504:	8cc571bc 	lw	a1,29116(a2)
67008508:	10400003 	beqz	v0,67008518 <_sleep_time_cb+0x6c>
6700850c:	3c0a6702 	lui	t2,0x6702
67008510:	8c440010 	lw	a0,16(v0)
67008514:	afa40018 	sw	a0,24(sp)
67008518:	8d49987c 	lw	t1,-26500(t2)
6700851c:	24030007 	li	v1,7
67008520:	24080001 	li	t0,1
67008524:	3c076701 	lui	a3,0x6701
67008528:	afa30128 	sw	v1,296(sp)
6700852c:	afa90130 	sw	t1,304(sp)
67008530:	afa80134 	sw	t0,308(sp)
67008534:	afa0012c 	sw	zero,300(sp)
67008538:	24e26d88 	addiu	v0,a3,28040
6700853c:	02002021 	move	a0,s0
67008540:	2463ffff 	addiu	v1,v1,-1
67008544:	ac8200d0 	sw	v0,208(a0)
67008548:	24840004 	addiu	a0,a0,4
6700854c:	0461fffc 	bgez	v1,67008540 <_sleep_time_cb+0x94>
67008550:	24420044 	addiu	v0,v0,68
67008554:	3c106702 	lui	s0,0x6702
67008558:	3c0c6701 	lui	t4,0x6701
6700855c:	8e119b10 	lw	s1,-25840(s0)
67008560:	27a40018 	addiu	a0,sp,24
67008564:	2586883c 	addiu	a2,t4,-30660
67008568:	0dc03634 	jal	6700d8d0 <adjust_create>
6700856c:	00002821 	move	a1,zero
67008570:	8e0b9b10 	lw	t3,-25840(s0)
67008574:	ae220018 	sw	v0,24(s1)
67008578:	8d640018 	lw	a0,24(t3)
6700857c:	1480001a 	bnez	a0,670085e8 <_sleep_time_cb+0x13c>
67008580:	00000000 	nop
67008584:	0dc042c8 	jal	67010b20 <__errno>
67008588:	00000000 	nop
6700858c:	0dc042bf 	jal	67010afc <getpid>
67008590:	00408821 	move	s1,v0
67008594:	8e250000 	lw	a1,0(s1)
67008598:	3c196701 	lui	t9,0x6701
6700859c:	3c186701 	lui	t8,0x6701
670085a0:	3c0e6701 	lui	t6,0x6701
670085a4:	240f01a3 	li	t7,419
670085a8:	25cd2538 	addiu	t5,t6,9528
670085ac:	27242ed4 	addiu	a0,t9,11988
670085b0:	00403021 	move	a2,v0
670085b4:	27073b58 	addiu	a3,t8,15192
670085b8:	afaf0010 	sw	t7,16(sp)
670085bc:	0dc047e8 	jal	67011fa0 <printf>
670085c0:	afad0014 	sw	t5,20(sp)
670085c4:	1000ffc2 	b	670084d0 <_sleep_time_cb+0x24>
670085c8:	8fbf0140 	lw	ra,320(sp)
670085cc:	0dc02120 	jal	67008480 <_menu_return>
670085d0:	00000000 	nop
670085d4:	8fbf0140 	lw	ra,320(sp)
670085d8:	8fb1013c 	lw	s1,316(sp)
670085dc:	8fb00138 	lw	s0,312(sp)
670085e0:	03e00008 	jr	ra
670085e4:	27bd0148 	addiu	sp,sp,328
670085e8:	0dc03658 	jal	6700d960 <adjust_paint>
670085ec:	00000000 	nop
670085f0:	1000ffb7 	b	670084d0 <_sleep_time_cb+0x24>
670085f4:	8fbf0140 	lw	ra,320(sp)

670085f8 <_idle_time_cb>:
670085f8:	27bdfeb8 	addiu	sp,sp,-328
670085fc:	24020002 	li	v0,2
67008600:	afbf0140 	sw	ra,320(sp)
67008604:	afb1013c 	sw	s1,316(sp)
67008608:	10a20008 	beq	a1,v0,6700862c <_idle_time_cb+0x34>
6700860c:	afb00138 	sw	s0,312(sp)
67008610:	24030003 	li	v1,3
67008614:	10a30040 	beq	a1,v1,67008718 <_idle_time_cb+0x120>
67008618:	8fbf0140 	lw	ra,320(sp)
6700861c:	8fb1013c 	lw	s1,316(sp)
67008620:	8fb00138 	lw	s0,312(sp)
67008624:	03e00008 	jr	ra
67008628:	27bd0148 	addiu	sp,sp,328
6700862c:	27b00018 	addiu	s0,sp,24
67008630:	02002021 	move	a0,s0
67008634:	00002821 	move	a1,zero
67008638:	0dc04748 	jal	67011d20 <memset>
6700863c:	24060120 	li	a2,288
67008640:	3c056702 	lui	a1,0x6702
67008644:	3c066701 	lui	a2,0x6701
67008648:	8ca49838 	lw	a0,-26568(a1)
6700864c:	0dc03676 	jal	6700d9d8 <menu_get_item>
67008650:	8cc5719c 	lw	a1,29084(a2)
67008654:	10400003 	beqz	v0,67008664 <_idle_time_cb+0x6c>
67008658:	3c0a6702 	lui	t2,0x6702
6700865c:	8c440010 	lw	a0,16(v0)
67008660:	afa40018 	sw	a0,24(sp)
67008664:	8d4998c0 	lw	t1,-26432(t2)
67008668:	24030006 	li	v1,6
6700866c:	24080001 	li	t0,1
67008670:	3c076701 	lui	a3,0x6701
67008674:	afa30128 	sw	v1,296(sp)
67008678:	afa90130 	sw	t1,304(sp)
6700867c:	afa80134 	sw	t0,308(sp)
67008680:	afa0012c 	sw	zero,300(sp)
67008684:	24e26fa8 	addiu	v0,a3,28584
67008688:	02002021 	move	a0,s0
6700868c:	2463ffff 	addiu	v1,v1,-1
67008690:	ac8200d0 	sw	v0,208(a0)
67008694:	24840004 	addiu	a0,a0,4
67008698:	0461fffc 	bgez	v1,6700868c <_idle_time_cb+0x94>
6700869c:	24420044 	addiu	v0,v0,68
670086a0:	3c106702 	lui	s0,0x6702
670086a4:	3c0c6701 	lui	t4,0x6701
670086a8:	8e119b10 	lw	s1,-25840(s0)
670086ac:	27a40018 	addiu	a0,sp,24
670086b0:	25868744 	addiu	a2,t4,-30908
670086b4:	0dc03634 	jal	6700d8d0 <adjust_create>
670086b8:	00002821 	move	a1,zero
670086bc:	8e0b9b10 	lw	t3,-25840(s0)
670086c0:	ae220018 	sw	v0,24(s1)
670086c4:	8d640018 	lw	a0,24(t3)
670086c8:	1480001a 	bnez	a0,67008734 <_idle_time_cb+0x13c>
670086cc:	00000000 	nop
670086d0:	0dc042c8 	jal	67010b20 <__errno>
670086d4:	00000000 	nop
670086d8:	0dc042bf 	jal	67010afc <getpid>
670086dc:	00408821 	move	s1,v0
670086e0:	8e250000 	lw	a1,0(s1)
670086e4:	3c196701 	lui	t9,0x6701
670086e8:	3c186701 	lui	t8,0x6701
670086ec:	3c0e6701 	lui	t6,0x6701
670086f0:	240f014b 	li	t7,331
670086f4:	25cd255c 	addiu	t5,t6,9564
670086f8:	27242ed4 	addiu	a0,t9,11988
670086fc:	00403021 	move	a2,v0
67008700:	27073b58 	addiu	a3,t8,15192
67008704:	afaf0010 	sw	t7,16(sp)
67008708:	0dc047e8 	jal	67011fa0 <printf>
6700870c:	afad0014 	sw	t5,20(sp)
67008710:	1000ffc2 	b	6700861c <_idle_time_cb+0x24>
67008714:	8fbf0140 	lw	ra,320(sp)
67008718:	0dc02120 	jal	67008480 <_menu_return>
6700871c:	00000000 	nop
67008720:	8fbf0140 	lw	ra,320(sp)
67008724:	8fb1013c 	lw	s1,316(sp)
67008728:	8fb00138 	lw	s0,312(sp)
6700872c:	03e00008 	jr	ra
67008730:	27bd0148 	addiu	sp,sp,328
67008734:	0dc03658 	jal	6700d960 <adjust_paint>
67008738:	00000000 	nop
6700873c:	1000ffb7 	b	6700861c <_idle_time_cb+0x24>
67008740:	8fbf0140 	lw	ra,320(sp)

67008744 <_idle_time_adjust_widget_cb>:
67008744:	27bdffd8 	addiu	sp,sp,-40
67008748:	afb1001c 	sw	s1,28(sp)
6700874c:	afbf0020 	sw	ra,32(sp)
67008750:	afb00018 	sw	s0,24(sp)
67008754:	27a40010 	addiu	a0,sp,16
67008758:	10a00008 	beqz	a1,6700877c <_idle_time_adjust_widget_cb+0x38>
6700875c:	3c116702 	lui	s1,0x6702
67008760:	24020001 	li	v0,1
67008764:	10a2002e 	beq	a1,v0,67008820 <_idle_time_adjust_widget_cb+0xdc>
67008768:	8fbf0020 	lw	ra,32(sp)
6700876c:	8fb1001c 	lw	s1,28(sp)
67008770:	8fb00018 	lw	s0,24(sp)
67008774:	03e00008 	jr	ra
67008778:	27bd0028 	addiu	sp,sp,40
6700877c:	0dc03670 	jal	6700d9c0 <adjust_get_current_val>
67008780:	3c106701 	lui	s0,0x6701
67008784:	8fab0010 	lw	t3,16(sp)
67008788:	000b1900 	sll	v1,t3,0x4
6700878c:	006b1021 	addu	v0,v1,t3
67008790:	261f6fa4 	addiu	ra,s0,28580
67008794:	0002c880 	sll	t9,v0,0x2
67008798:	033fc021 	addu	t8,t9,ra
6700879c:	8f0d0000 	lw	t5,0(t8)
670087a0:	3c0f6701 	lui	t7,0x6701
670087a4:	25f05ec4 	addiu	s0,t7,24260
670087a8:	3c0e6701 	lui	t6,0x6701
670087ac:	240c0001 	li	t4,1
670087b0:	25c46004 	addiu	a0,t6,24580
670087b4:	ae0d0188 	sw	t5,392(s0)
670087b8:	ae0c018c 	sw	t4,396(s0)
670087bc:	0dc0011e 	jal	67000478 <setting_cfg_write>
670087c0:	ae2b98c0 	sw	t3,-26432(s1)
670087c4:	8e2a98c0 	lw	t2,-26432(s1)
670087c8:	3c076701 	lui	a3,0x6701
670087cc:	000a4900 	sll	t1,t2,0x4
670087d0:	012a4021 	addu	t0,t1,t2
670087d4:	00083080 	sll	a2,t0,0x2
670087d8:	24e56fa8 	addiu	a1,a3,28584
670087dc:	3c046702 	lui	a0,0x6702
670087e0:	00c52821 	addu	a1,a2,a1
670087e4:	24849880 	addiu	a0,a0,-26496
670087e8:	0dc04632 	jal	670118c8 <strncpy>
670087ec:	24060040 	li	a2,64
670087f0:	0dc020e1 	jal	67008384 <_delete_idle_time_adjust_widget>
670087f4:	00000000 	nop
670087f8:	3c036702 	lui	v1,0x6702
670087fc:	0dc03688 	jal	6700da20 <menuview_paint>
67008800:	8c649834 	lw	a0,-26572(v1)
67008804:	0dc0370d 	jal	6700dc34 <sys_set_auto_standby_idle_time>
67008808:	8e040188 	lw	a0,392(s0)
6700880c:	8fbf0020 	lw	ra,32(sp)
67008810:	8fb1001c 	lw	s1,28(sp)
67008814:	8fb00018 	lw	s0,24(sp)
67008818:	03e00008 	jr	ra
6700881c:	27bd0028 	addiu	sp,sp,40
67008820:	0dc020e1 	jal	67008384 <_delete_idle_time_adjust_widget>
67008824:	00000000 	nop
67008828:	8fbf0020 	lw	ra,32(sp)
6700882c:	8fb1001c 	lw	s1,28(sp)
67008830:	8fb00018 	lw	s0,24(sp)
67008834:	03e00008 	jr	ra
67008838:	27bd0028 	addiu	sp,sp,40

6700883c <_sleep_time_adjust_widget_cb>:
6700883c:	27bdffd8 	addiu	sp,sp,-40
67008840:	afb1001c 	sw	s1,28(sp)
67008844:	afbf0020 	sw	ra,32(sp)
67008848:	afb00018 	sw	s0,24(sp)
6700884c:	27a40010 	addiu	a0,sp,16
67008850:	10a00008 	beqz	a1,67008874 <_sleep_time_adjust_widget_cb+0x38>
67008854:	3c116702 	lui	s1,0x6702
67008858:	24020001 	li	v0,1
6700885c:	10a2002e 	beq	a1,v0,67008918 <_sleep_time_adjust_widget_cb+0xdc>
67008860:	8fbf0020 	lw	ra,32(sp)
67008864:	8fb1001c 	lw	s1,28(sp)
67008868:	8fb00018 	lw	s0,24(sp)
6700886c:	03e00008 	jr	ra
67008870:	27bd0028 	addiu	sp,sp,40
67008874:	0dc03670 	jal	6700d9c0 <adjust_get_current_val>
67008878:	3c106701 	lui	s0,0x6701
6700887c:	8fab0010 	lw	t3,16(sp)
67008880:	000b1900 	sll	v1,t3,0x4
67008884:	006b1021 	addu	v0,v1,t3
67008888:	261f6d84 	addiu	ra,s0,28036
6700888c:	0002c880 	sll	t9,v0,0x2
67008890:	033fc021 	addu	t8,t9,ra
67008894:	8f0d0000 	lw	t5,0(t8)
67008898:	3c0f6701 	lui	t7,0x6701
6700889c:	25f05ec4 	addiu	s0,t7,24260
670088a0:	3c0e6701 	lui	t6,0x6701
670088a4:	240c0001 	li	t4,1
670088a8:	25c46054 	addiu	a0,t6,24660
670088ac:	ae0d01d8 	sw	t5,472(s0)
670088b0:	ae0c01dc 	sw	t4,476(s0)
670088b4:	0dc0011e 	jal	67000478 <setting_cfg_write>
670088b8:	ae2b987c 	sw	t3,-26500(s1)
670088bc:	8e2a987c 	lw	t2,-26500(s1)
670088c0:	3c076701 	lui	a3,0x6701
670088c4:	000a4900 	sll	t1,t2,0x4
670088c8:	012a4021 	addu	t0,t1,t2
670088cc:	00083080 	sll	a2,t0,0x2
670088d0:	24e56d88 	addiu	a1,a3,28040
670088d4:	3c046702 	lui	a0,0x6702
670088d8:	00c52821 	addu	a1,a2,a1
670088dc:	2484983c 	addiu	a0,a0,-26564
670088e0:	0dc04632 	jal	670118c8 <strncpy>
670088e4:	24060040 	li	a2,64
670088e8:	0dc020cb 	jal	6700832c <_delete_sleep_time_adjust_widget>
670088ec:	00000000 	nop
670088f0:	3c036702 	lui	v1,0x6702
670088f4:	0dc03688 	jal	6700da20 <menuview_paint>
670088f8:	8c649834 	lw	a0,-26572(v1)
670088fc:	0dc03710 	jal	6700dc40 <sys_set_timed_shutdown_time>
67008900:	8e0401d8 	lw	a0,472(s0)
67008904:	8fbf0020 	lw	ra,32(sp)
67008908:	8fb1001c 	lw	s1,28(sp)
6700890c:	8fb00018 	lw	s0,24(sp)
67008910:	03e00008 	jr	ra
67008914:	27bd0028 	addiu	sp,sp,40
67008918:	0dc020cb 	jal	6700832c <_delete_sleep_time_adjust_widget>
6700891c:	00000000 	nop
67008920:	8fbf0020 	lw	ra,32(sp)
67008924:	8fb1001c 	lw	s1,28(sp)
67008928:	8fb00018 	lw	s0,24(sp)
6700892c:	03e00008 	jr	ra
67008930:	27bd0028 	addiu	sp,sp,40

67008934 <_menu_init>:
67008934:	27bdff28 	addiu	sp,sp,-216
67008938:	afb300c4 	sw	s3,196(sp)
6700893c:	27b30018 	addiu	s3,sp,24
67008940:	afb500cc 	sw	s5,204(sp)
67008944:	02602021 	move	a0,s3
67008948:	00002821 	move	a1,zero
6700894c:	2406009c 	li	a2,156
67008950:	3c156702 	lui	s5,0x6702
67008954:	afbf00d4 	sw	ra,212(sp)
67008958:	afb600d0 	sw	s6,208(sp)
6700895c:	afb400c8 	sw	s4,200(sp)
67008960:	afb200c0 	sw	s2,192(sp)
67008964:	afb100bc 	sw	s1,188(sp)
67008968:	0dc04748 	jal	67011d20 <memset>
6700896c:	afb000b8 	sw	s0,184(sp)
67008970:	8ea39944 	lw	v1,-26300(s5)
67008974:	1060000b 	beqz	v1,670089a4 <_menu_init+0x70>
67008978:	8fbf00d4 	lw	ra,212(sp)
6700897c:	8fb600d0 	lw	s6,208(sp)
67008980:	8fb500cc 	lw	s5,204(sp)
67008984:	8fb400c8 	lw	s4,200(sp)
67008988:	8fb300c4 	lw	s3,196(sp)
6700898c:	8fb200c0 	lw	s2,192(sp)
67008990:	8fb100bc 	lw	s1,188(sp)
67008994:	8fb000b8 	lw	s0,184(sp)
67008998:	24020001 	li	v0,1
6700899c:	03e00008 	jr	ra
670089a0:	27bd00d8 	addiu	sp,sp,216
670089a4:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
670089a8:	00000000 	nop
670089ac:	1040007f 	beqz	v0,67008bac <_menu_init+0x278>
670089b0:	00000000 	nop
670089b4:	3c05882c 	lui	a1,0x882c
670089b8:	00402021 	move	a0,v0
670089bc:	0dc036fc 	jal	6700dbf0 <get_scene_child>
670089c0:	34a520d7 	ori	a1,a1,0x20d7
670089c4:	10400085 	beqz	v0,67008bdc <_menu_init+0x2a8>
670089c8:	00408821 	move	s1,v0
670089cc:	3c0a6701 	lui	t2,0x6701
670089d0:	25505ab4 	addiu	s0,t2,23220
670089d4:	02002021 	move	a0,s0
670089d8:	0dc00008 	jal	67000020 <setting_cfg_init>
670089dc:	24050003 	li	a1,3
670089e0:	02002021 	move	a0,s0
670089e4:	0dc000ee 	jal	670003b8 <setting_cfg_read_all>
670089e8:	24050003 	li	a1,3
670089ec:	8e080048 	lw	t0,72(s0)
670089f0:	3c096701 	lui	t1,0x6701
670089f4:	15000002 	bnez	t0,67008a00 <_menu_init+0xcc>
670089f8:	253471c0 	addiu	s4,t1,29120
670089fc:	ae800018 	sw	zero,24(s4)
67008a00:	8e0b0098 	lw	t3,152(s0)
67008a04:	51600001 	beqzl	t3,67008a0c <_menu_init+0xd8>
67008a08:	ae800038 	sw	zero,56(s4)
67008a0c:	8e0c00e8 	lw	t4,232(s0)
67008a10:	51800001 	beqzl	t4,67008a18 <_menu_init+0xe4>
67008a14:	ae800058 	sw	zero,88(s4)
67008a18:	02002021 	move	a0,s0
67008a1c:	0dc0005c 	jal	67000170 <setting_cfg_deinit>
67008a20:	24050003 	li	a1,3
67008a24:	02202021 	move	a0,s1
67008a28:	02802821 	move	a1,s4
67008a2c:	02603021 	move	a2,s3
67008a30:	0dc02cb0 	jal	6700b2c0 <menu_load_item_resource>
67008a34:	24070003 	li	a3,3
67008a38:	3c0e6701 	lui	t6,0x6701
67008a3c:	25d05ec4 	addiu	s0,t6,24260
67008a40:	3c0d6701 	lui	t5,0x6701
67008a44:	8e040094 	lw	a0,148(s0)
67008a48:	25a53bb8 	addiu	a1,t5,15288
67008a4c:	0dc04614 	jal	67011850 <strcmp>
67008a50:	0040b021 	move	s6,v0
67008a54:	1440004e 	bnez	v0,67008b90 <_menu_init+0x25c>
67008a58:	3c0f6701 	lui	t7,0x6701
67008a5c:	8e82001c 	lw	v0,28(s4)
67008a60:	3c1216fc 	lui	s2,0x16fc
67008a64:	3c106702 	lui	s0,0x6702
67008a68:	02202021 	move	a0,s1
67008a6c:	36457b2f 	ori	a1,s2,0x7b2f
67008a70:	0dc03700 	jal	6700dc00 <get_resgroup_child>
67008a74:	ae02994c 	sw	v0,-26292(s0)
67008a78:	10400064 	beqz	v0,67008c0c <_menu_init+0x2d8>
67008a7c:	00401821 	move	v1,v0
67008a80:	8e06994c 	lw	a2,-26292(s0)
67008a84:	24080034 	li	t0,52
67008a88:	70c88802 	mul	s1,a2,t0
67008a8c:	90450013 	lbu	a1,19(v0)
67008a90:	90420012 	lbu	v0,18(v0)
67008a94:	00058200 	sll	s0,a1,0x8
67008a98:	0233c821 	addu	t9,s1,s3
67008a9c:	0202c025 	or	t8,s0,v0
67008aa0:	af380000 	sw	t8,0(t9)
67008aa4:	90640013 	lbu	a0,19(v1)
67008aa8:	90630012 	lbu	v1,18(v1)
67008aac:	00043a00 	sll	a3,a0,0x8
67008ab0:	00e3f825 	or	ra,a3,v1
67008ab4:	3c146702 	lui	s4,0x6702
67008ab8:	af3f0004 	sw	ra,4(t9)
67008abc:	ae989948 	sw	t8,-26296(s4)
67008ac0:	240a0034 	li	t2,52
67008ac4:	70ca4802 	mul	t1,a2,t2
67008ac8:	01333021 	addu	a2,t1,s3
67008acc:	0dc037ac 	jal	6700deb0 <sty_get_string>
67008ad0:	8cc40010 	lw	a0,16(a2)
67008ad4:	10400005 	beqz	v0,67008aec <_menu_init+0x1b8>
67008ad8:	3c0b6702 	lui	t3,0x6702
67008adc:	256498c4 	addiu	a0,t3,-26428
67008ae0:	00402821 	move	a1,v0
67008ae4:	0dc04632 	jal	670118c8 <strncpy>
67008ae8:	24060080 	li	a2,128
67008aec:	0dc03664 	jal	6700d990 <menu_create>
67008af0:	00000000 	nop
67008af4:	1440001b 	bnez	v0,67008b64 <_menu_init+0x230>
67008af8:	aea29944 	sw	v0,-26300(s5)
67008afc:	0dc042c8 	jal	67010b20 <__errno>
67008b00:	3c156701 	lui	s5,0x6701
67008b04:	0dc042bf 	jal	67010afc <getpid>
67008b08:	0040b021 	move	s6,v0
67008b0c:	3c136701 	lui	s3,0x6701
67008b10:	8ec50000 	lw	a1,0(s6)
67008b14:	26a42c64 	addiu	a0,s5,11364
67008b18:	00403021 	move	a2,v0
67008b1c:	26673bd0 	addiu	a3,s3,15312
67008b20:	240300a4 	li	v1,164
67008b24:	3c0d6701 	lui	t5,0x6701
67008b28:	25ac257c 	addiu	t4,t5,9596
67008b2c:	afa30010 	sw	v1,16(sp)
67008b30:	0dc047e8 	jal	67011fa0 <printf>
67008b34:	afac0014 	sw	t4,20(sp)
67008b38:	8fbf00d4 	lw	ra,212(sp)
67008b3c:	8fb600d0 	lw	s6,208(sp)
67008b40:	8fb500cc 	lw	s5,204(sp)
67008b44:	8fb400c8 	lw	s4,200(sp)
67008b48:	8fb300c4 	lw	s3,196(sp)
67008b4c:	8fb200c0 	lw	s2,192(sp)
67008b50:	8fb100bc 	lw	s1,188(sp)
67008b54:	8fb000b8 	lw	s0,184(sp)
67008b58:	00001021 	move	v0,zero
67008b5c:	03e00008 	jr	ra
67008b60:	27bd00d8 	addiu	sp,sp,216
67008b64:	02602821 	move	a1,s3
67008b68:	00402021 	move	a0,v0
67008b6c:	0dc0367f 	jal	6700d9fc <menu_append_items>
67008b70:	02c03021 	move	a2,s6
67008b74:	3c0f6702 	lui	t7,0x6702
67008b78:	3c0e6702 	lui	t6,0x6702
67008b7c:	8de49944 	lw	a0,-26300(t7)
67008b80:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
67008b84:	8dc5994c 	lw	a1,-26292(t6)
67008b88:	1000ff7c 	b	6700897c <_menu_init+0x48>
67008b8c:	8fbf00d4 	lw	ra,212(sp)
67008b90:	8e040094 	lw	a0,148(s0)
67008b94:	0dc04614 	jal	67011850 <strcmp>
67008b98:	25e53bc4 	addiu	a1,t7,15300
67008b9c:	5440ffb0 	bnezl	v0,67008a60 <_menu_init+0x12c>
67008ba0:	8e82005c 	lw	v0,92(s4)
67008ba4:	1000ffae 	b	67008a60 <_menu_init+0x12c>
67008ba8:	8e82003c 	lw	v0,60(s4)
67008bac:	0dc042c8 	jal	67010b20 <__errno>
67008bb0:	00000000 	nop
67008bb4:	0dc042bf 	jal	67010afc <getpid>
67008bb8:	00408021 	move	s0,v0
67008bbc:	3c046701 	lui	a0,0x6701
67008bc0:	3c076701 	lui	a3,0x6701
67008bc4:	8e050000 	lw	a1,0(s0)
67008bc8:	24842cbc 	addiu	a0,a0,11452
67008bcc:	00403021 	move	a2,v0
67008bd0:	24e73bd0 	addiu	a3,a3,15312
67008bd4:	1000ffd3 	b	67008b24 <_menu_init+0x1f0>
67008bd8:	24030075 	li	v1,117
67008bdc:	0dc042c8 	jal	67010b20 <__errno>
67008be0:	00000000 	nop
67008be4:	0dc042bf 	jal	67010afc <getpid>
67008be8:	00408821 	move	s1,v0
67008bec:	3c066701 	lui	a2,0x6701
67008bf0:	24c43bf0 	addiu	a0,a2,15344
67008bf4:	8e250000 	lw	a1,0(s1)
67008bf8:	00403021 	move	a2,v0
67008bfc:	3c026701 	lui	v0,0x6701
67008c00:	24473bd0 	addiu	a3,v0,15312
67008c04:	1000ffc7 	b	67008b24 <_menu_init+0x1f0>
67008c08:	2403007d 	li	v1,125
67008c0c:	1000ffac 	b	67008ac0 <_menu_init+0x18c>
67008c10:	8e06994c 	lw	a2,-26292(s0)

67008c14 <setting_list_menu_screen_mode_enter>:
67008c14:	27bdffc8 	addiu	sp,sp,-56
67008c18:	afb3002c 	sw	s3,44(sp)
67008c1c:	afb20028 	sw	s2,40(sp)
67008c20:	afb10024 	sw	s1,36(sp)
67008c24:	afb00020 	sw	s0,32(sp)
67008c28:	afbf0030 	sw	ra,48(sp)
67008c2c:	00808021 	move	s0,a0
67008c30:	00a09821 	move	s3,a1
67008c34:	afa00018 	sw	zero,24(sp)
67008c38:	0dc0224d 	jal	67008934 <_menu_init>
67008c3c:	afa0001c 	sw	zero,28(sp)
67008c40:	3c116702 	lui	s1,0x6702
67008c44:	3c126701 	lui	s2,0x6701
67008c48:	1040001d 	beqz	v0,67008cc0 <setting_list_menu_screen_mode_enter+0xac>
67008c4c:	02002021 	move	a0,s0
67008c50:	0dc0369a 	jal	6700da68 <menuview_set_menu>
67008c54:	8e259944 	lw	a1,-26300(s1)
67008c58:	02002021 	move	a0,s0
67008c5c:	0dc0368e 	jal	6700da38 <menuview_load_style>
67008c60:	24050005 	li	a1,5
67008c64:	8e497220 	lw	t1,29216(s2)
67008c68:	2406ffff 	li	a2,-1
67008c6c:	02002021 	move	a0,s0
67008c70:	1126000c 	beq	t1,a2,67008ca4 <setting_list_menu_screen_mode_enter+0x90>
67008c74:	27a50018 	addiu	a1,sp,24
67008c78:	02002021 	move	a0,s0
67008c7c:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
67008c80:	02602821 	move	a1,s3
67008c84:	8e229944 	lw	v0,-26300(s1)
67008c88:	8fbf0030 	lw	ra,48(sp)
67008c8c:	8fb3002c 	lw	s3,44(sp)
67008c90:	8fb20028 	lw	s2,40(sp)
67008c94:	8fb10024 	lw	s1,36(sp)
67008c98:	8fb00020 	lw	s0,32(sp)
67008c9c:	03e00008 	jr	ra
67008ca0:	27bd0038 	addiu	sp,sp,56
67008ca4:	3c0b6701 	lui	t3,0x6701
67008ca8:	256a8d20 	addiu	t2,t3,-29408
67008cac:	afaa0018 	sw	t2,24(sp)
67008cb0:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
67008cb4:	afa0001c 	sw	zero,28(sp)
67008cb8:	1000ffef 	b	67008c78 <setting_list_menu_screen_mode_enter+0x64>
67008cbc:	ae427220 	sw	v0,29216(s2)
67008cc0:	0dc042c8 	jal	67010b20 <__errno>
67008cc4:	00000000 	nop
67008cc8:	0dc042bf 	jal	67010afc <getpid>
67008ccc:	00408021 	move	s0,v0
67008cd0:	8e050000 	lw	a1,0(s0)
67008cd4:	3c036701 	lui	v1,0x6701
67008cd8:	3c046701 	lui	a0,0x6701
67008cdc:	3c076701 	lui	a3,0x6701
67008ce0:	00403021 	move	a2,v0
67008ce4:	2408003e 	li	t0,62
67008ce8:	24622588 	addiu	v0,v1,9608
67008cec:	24842cf8 	addiu	a0,a0,11512
67008cf0:	24e73bd0 	addiu	a3,a3,15312
67008cf4:	afa80010 	sw	t0,16(sp)
67008cf8:	0dc047e8 	jal	67011fa0 <printf>
67008cfc:	afa20014 	sw	v0,20(sp)
67008d00:	8fbf0030 	lw	ra,48(sp)
67008d04:	8fb3002c 	lw	s3,44(sp)
67008d08:	8fb20028 	lw	s2,40(sp)
67008d0c:	8fb10024 	lw	s1,36(sp)
67008d10:	8fb00020 	lw	s0,32(sp)
67008d14:	00001021 	move	v0,zero
67008d18:	03e00008 	jr	ra
67008d1c:	27bd0038 	addiu	sp,sp,56

67008d20 <_menu_deinit>:
67008d20:	27bdffe0 	addiu	sp,sp,-32
67008d24:	afb20018 	sw	s2,24(sp)
67008d28:	afb10014 	sw	s1,20(sp)
67008d2c:	afb00010 	sw	s0,16(sp)
67008d30:	afbf001c 	sw	ra,28(sp)
67008d34:	3c106702 	lui	s0,0x6702
67008d38:	8e029944 	lw	v0,-26300(s0)
67008d3c:	3c126701 	lui	s2,0x6701
67008d40:	2411ffff 	li	s1,-1
67008d44:	00402021 	move	a0,v0
67008d48:	14400008 	bnez	v0,67008d6c <_menu_deinit+0x4c>
67008d4c:	00001821 	move	v1,zero
67008d50:	8fbf001c 	lw	ra,28(sp)
67008d54:	8fb20018 	lw	s2,24(sp)
67008d58:	8fb10014 	lw	s1,20(sp)
67008d5c:	8fb00010 	lw	s0,16(sp)
67008d60:	00601021 	move	v0,v1
67008d64:	03e00008 	jr	ra
67008d68:	27bd0020 	addiu	sp,sp,32
67008d6c:	0dc03667 	jal	6700d99c <menu_delete>
67008d70:	00000000 	nop
67008d74:	8e437220 	lw	v1,29216(s2)
67008d78:	ae009944 	sw	zero,-26300(s0)
67008d7c:	10710004 	beq	v1,s1,67008d90 <_menu_deinit+0x70>
67008d80:	00602021 	move	a0,v1
67008d84:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
67008d88:	00000000 	nop
67008d8c:	ae517220 	sw	s1,29216(s2)
67008d90:	24030001 	li	v1,1
67008d94:	8fbf001c 	lw	ra,28(sp)
67008d98:	8fb20018 	lw	s2,24(sp)
67008d9c:	8fb10014 	lw	s1,20(sp)
67008da0:	8fb00010 	lw	s0,16(sp)
67008da4:	00601021 	move	v0,v1
67008da8:	03e00008 	jr	ra
67008dac:	27bd0020 	addiu	sp,sp,32

67008db0 <setting_list_menu_screen_mode_get_cur_selected_text>:
67008db0:	27bdffe8 	addiu	sp,sp,-24
67008db4:	afbf0010 	sw	ra,16(sp)
67008db8:	3c026702 	lui	v0,0x6702
67008dbc:	8c439944 	lw	v1,-26300(v0)
67008dc0:	1460000a 	bnez	v1,67008dec <setting_list_menu_screen_mode_get_cur_selected_text+0x3c>
67008dc4:	00000000 	nop
67008dc8:	0dc0224d 	jal	67008934 <_menu_init>
67008dcc:	00000000 	nop
67008dd0:	0dc02348 	jal	67008d20 <_menu_deinit>
67008dd4:	00000000 	nop
67008dd8:	3c046702 	lui	a0,0x6702
67008ddc:	8fbf0010 	lw	ra,16(sp)
67008de0:	248298c4 	addiu	v0,a0,-26428
67008de4:	03e00008 	jr	ra
67008de8:	27bd0018 	addiu	sp,sp,24
67008dec:	0dc02348 	jal	67008d20 <_menu_deinit>
67008df0:	00000000 	nop
67008df4:	0dc0224d 	jal	67008934 <_menu_init>
67008df8:	00000000 	nop
67008dfc:	0dc02348 	jal	67008d20 <_menu_deinit>
67008e00:	00000000 	nop
67008e04:	3c046702 	lui	a0,0x6702
67008e08:	8fbf0010 	lw	ra,16(sp)
67008e0c:	248298c4 	addiu	v0,a0,-26428
67008e10:	03e00008 	jr	ra
67008e14:	27bd0018 	addiu	sp,sp,24

67008e18 <_item_cb>:
67008e18:	27bdfbd0 	addiu	sp,sp,-1072
67008e1c:	afb20420 	sw	s2,1056(sp)
67008e20:	afb00418 	sw	s0,1048(sp)
67008e24:	00809021 	move	s2,a0
67008e28:	00a08021 	move	s0,a1
67008e2c:	27a40010 	addiu	a0,sp,16
67008e30:	00002821 	move	a1,zero
67008e34:	24060408 	li	a2,1032
67008e38:	afbf0428 	sw	ra,1064(sp)
67008e3c:	afb30424 	sw	s3,1060(sp)
67008e40:	0dc04748 	jal	67011d20 <memset>
67008e44:	afb1041c 	sw	s1,1052(sp)
67008e48:	24030002 	li	v1,2
67008e4c:	1203000a 	beq	s0,v1,67008e78 <_item_cb+0x60>
67008e50:	24020003 	li	v0,3
67008e54:	1202004b 	beq	s0,v0,67008f84 <_item_cb+0x16c>
67008e58:	00000000 	nop
67008e5c:	8fbf0428 	lw	ra,1064(sp)
67008e60:	8fb30424 	lw	s3,1060(sp)
67008e64:	8fb20420 	lw	s2,1056(sp)
67008e68:	8fb1041c 	lw	s1,1052(sp)
67008e6c:	8fb00418 	lw	s0,1048(sp)
67008e70:	03e00008 	jr	ra
67008e74:	27bd0430 	addiu	sp,sp,1072
67008e78:	0dc0369d 	jal	6700da74 <menuview_get_menu>
67008e7c:	02402021 	move	a0,s2
67008e80:	3c136702 	lui	s3,0x6702
67008e84:	8c440004 	lw	a0,4(v0)
67008e88:	8e65994c 	lw	a1,-26292(s3)
67008e8c:	1085fff3 	beq	a0,a1,67008e5c <_item_cb+0x44>
67008e90:	00408821 	move	s1,v0
67008e94:	3c076701 	lui	a3,0x6701
67008e98:	24e271c0 	addiu	v0,a3,29120
67008e9c:	8c46001c 	lw	a2,28(v0)
67008ea0:	10c40055 	beq	a2,a0,67008ff8 <_item_cb+0x1e0>
67008ea4:	3c106701 	lui	s0,0x6701
67008ea8:	8c49003c 	lw	t1,60(v0)
67008eac:	11240041 	beq	t1,a0,67008fb4 <_item_cb+0x19c>
67008eb0:	3c186701 	lui	t8,0x6701
67008eb4:	27105ec4 	addiu	s0,t8,24260
67008eb8:	8e040094 	lw	a0,148(s0)
67008ebc:	3c0f6701 	lui	t7,0x6701
67008ec0:	0dc0461f 	jal	6701187c <strcpy>
67008ec4:	25e53c34 	addiu	a1,t7,15412
67008ec8:	3c0e6701 	lui	t6,0x6701
67008ecc:	240d0001 	li	t5,1
67008ed0:	25c45f14 	addiu	a0,t6,24340
67008ed4:	0dc0011e 	jal	67000478 <setting_cfg_write>
67008ed8:	ae0d009c 	sw	t5,156(s0)
67008edc:	3c1f6701 	lui	ra,0x6701
67008ee0:	27e42d80 	addiu	a0,ra,11648
67008ee4:	27a50010 	addiu	a1,sp,16
67008ee8:	24190fb9 	li	t9,4025
67008eec:	0dc0376d 	jal	6700ddb4 <send_async_msg>
67008ef0:	afb90010 	sw	t9,16(sp)
67008ef4:	8e65994c 	lw	a1,-26292(s3)
67008ef8:	0dc03676 	jal	6700d9d8 <menu_get_item>
67008efc:	02202021 	move	a0,s1
67008f00:	50400004 	beqzl	v0,67008f14 <_item_cb+0xfc>
67008f04:	8e330004 	lw	s3,4(s1)
67008f08:	ac400004 	sw	zero,4(v0)
67008f0c:	ac400000 	sw	zero,0(v0)
67008f10:	8e330004 	lw	s3,4(s1)
67008f14:	02202021 	move	a0,s1
67008f18:	02602821 	move	a1,s3
67008f1c:	3c116702 	lui	s1,0x6702
67008f20:	0dc03676 	jal	6700d9d8 <menu_get_item>
67008f24:	ae33994c 	sw	s3,-26292(s1)
67008f28:	1040000d 	beqz	v0,67008f60 <_item_cb+0x148>
67008f2c:	00402821 	move	a1,v0
67008f30:	3c026702 	lui	v0,0x6702
67008f34:	8c439948 	lw	v1,-26296(v0)
67008f38:	8ca40010 	lw	a0,16(a1)
67008f3c:	aca30004 	sw	v1,4(a1)
67008f40:	0dc037ac 	jal	6700deb0 <sty_get_string>
67008f44:	aca30000 	sw	v1,0(a1)
67008f48:	10400005 	beqz	v0,67008f60 <_item_cb+0x148>
67008f4c:	3c056702 	lui	a1,0x6702
67008f50:	24a498c4 	addiu	a0,a1,-26428
67008f54:	24060080 	li	a2,128
67008f58:	0dc04632 	jal	670118c8 <strncpy>
67008f5c:	00402821 	move	a1,v0
67008f60:	0dc03688 	jal	6700da20 <menuview_paint>
67008f64:	02402021 	move	a0,s2
67008f68:	8fbf0428 	lw	ra,1064(sp)
67008f6c:	8fb30424 	lw	s3,1060(sp)
67008f70:	8fb20420 	lw	s2,1056(sp)
67008f74:	8fb1041c 	lw	s1,1052(sp)
67008f78:	8fb00418 	lw	s0,1048(sp)
67008f7c:	03e00008 	jr	ra
67008f80:	27bd0430 	addiu	sp,sp,1072
67008f84:	0dc02348 	jal	67008d20 <_menu_deinit>
67008f88:	00000000 	nop
67008f8c:	02402021 	move	a0,s2
67008f90:	0dc01e47 	jal	6700791c <setting_list_menu_main_enter>
67008f94:	24050001 	li	a1,1
67008f98:	8fbf0428 	lw	ra,1064(sp)
67008f9c:	8fb30424 	lw	s3,1060(sp)
67008fa0:	8fb20420 	lw	s2,1056(sp)
67008fa4:	8fb1041c 	lw	s1,1052(sp)
67008fa8:	8fb00418 	lw	s0,1048(sp)
67008fac:	03e00008 	jr	ra
67008fb0:	27bd0430 	addiu	sp,sp,1072
67008fb4:	3c046701 	lui	a0,0x6701
67008fb8:	24905ec4 	addiu	s0,a0,24260
67008fbc:	3c0a6701 	lui	t2,0x6701
67008fc0:	8e040094 	lw	a0,148(s0)
67008fc4:	25453bc4 	addiu	a1,t2,15300
67008fc8:	0dc0461f 	jal	6701187c <strcpy>
67008fcc:	00000000 	nop
67008fd0:	3c0c6701 	lui	t4,0x6701
67008fd4:	240b0001 	li	t3,1
67008fd8:	25845f14 	addiu	a0,t4,24340
67008fdc:	0dc0011e 	jal	67000478 <setting_cfg_write>
67008fe0:	ae0b009c 	sw	t3,156(s0)
67008fe4:	02402021 	move	a0,s2
67008fe8:	0dc02bb7 	jal	6700aedc <setting_list_widget_menu_emit_signal>
67008fec:	24050003 	li	a1,3
67008ff0:	1000ffbb 	b	67008ee0 <_item_cb+0xc8>
67008ff4:	3c1f6701 	lui	ra,0x6701
67008ff8:	26105ec4 	addiu	s0,s0,24260
67008ffc:	3c086701 	lui	t0,0x6701
67009000:	8e040094 	lw	a0,148(s0)
67009004:	1000fff0 	b	67008fc8 <_item_cb+0x1b0>
67009008:	25053bb8 	addiu	a1,t0,15288

6700900c <_menu_init>:
6700900c:	27bdfef8 	addiu	sp,sp,-264
67009010:	afb100f4 	sw	s1,244(sp)
67009014:	27b10020 	addiu	s1,sp,32
67009018:	afb200f8 	sw	s2,248(sp)
6700901c:	02202021 	move	a0,s1
67009020:	00002821 	move	a1,zero
67009024:	240600d0 	li	a2,208
67009028:	3c126702 	lui	s2,0x6702
6700902c:	afbf0104 	sw	ra,260(sp)
67009030:	afb40100 	sw	s4,256(sp)
67009034:	afb300fc 	sw	s3,252(sp)
67009038:	afb000f0 	sw	s0,240(sp)
6700903c:	afa00018 	sw	zero,24(sp)
67009040:	0dc04748 	jal	67011d20 <memset>
67009044:	afa0001c 	sw	zero,28(sp)
67009048:	8e4399d0 	lw	v1,-26160(s2)
6700904c:	10600009 	beqz	v1,67009074 <_menu_init+0x68>
67009050:	8fbf0104 	lw	ra,260(sp)
67009054:	8fb40100 	lw	s4,256(sp)
67009058:	8fb300fc 	lw	s3,252(sp)
6700905c:	8fb200f8 	lw	s2,248(sp)
67009060:	8fb100f4 	lw	s1,244(sp)
67009064:	8fb000f0 	lw	s0,240(sp)
67009068:	24020001 	li	v0,1
6700906c:	03e00008 	jr	ra
67009070:	27bd0108 	addiu	sp,sp,264
67009074:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
67009078:	00000000 	nop
6700907c:	10400064 	beqz	v0,67009210 <_menu_init+0x204>
67009080:	00000000 	nop
67009084:	3c0569f9 	lui	a1,0x69f9
67009088:	00402021 	move	a0,v0
6700908c:	0dc036fc 	jal	6700dbf0 <get_scene_child>
67009090:	34a58af6 	ori	a1,a1,0x8af6
67009094:	1040006a 	beqz	v0,67009240 <_menu_init+0x234>
67009098:	00408021 	move	s0,v0
6700909c:	3c086701 	lui	t0,0x6701
670090a0:	25057224 	addiu	a1,t0,29220
670090a4:	00402021 	move	a0,v0
670090a8:	02203021 	move	a2,s1
670090ac:	0dc02cb0 	jal	6700b2c0 <menu_load_item_resource>
670090b0:	24070004 	li	a3,4
670090b4:	00002021 	move	a0,zero
670090b8:	00002821 	move	a1,zero
670090bc:	27a60018 	addiu	a2,sp,24
670090c0:	0dc037e2 	jal	6700df88 <fusion_get_config>
670090c4:	0040a021 	move	s4,v0
670090c8:	8fa30018 	lw	v1,24(sp)
670090cc:	24020001 	li	v0,1
670090d0:	1062004c 	beq	v1,v0,67009204 <_menu_init+0x1f8>
670090d4:	24040003 	li	a0,3
670090d8:	10640065 	beq	v1,a0,67009270 <_menu_init+0x264>
670090dc:	3c136702 	lui	s3,0x6702
670090e0:	24090006 	li	t1,6
670090e4:	10690062 	beq	v1,t1,67009270 <_menu_init+0x264>
670090e8:	24020002 	li	v0,2
670090ec:	ae6499d8 	sw	a0,-26152(s3)
670090f0:	3c0a16fc 	lui	t2,0x16fc
670090f4:	02002021 	move	a0,s0
670090f8:	0dc03700 	jal	6700dc00 <get_resgroup_child>
670090fc:	35457b2f 	ori	a1,t2,0x7b2f
67009100:	1040005d 	beqz	v0,67009278 <_menu_init+0x26c>
67009104:	24180034 	li	t8,52
67009108:	8e6699d8 	lw	a2,-26152(s3)
6700910c:	70d89802 	mul	s3,a2,t8
67009110:	90590013 	lbu	t9,19(v0)
67009114:	904f0012 	lbu	t7,18(v0)
67009118:	00197200 	sll	t6,t9,0x8
6700911c:	27a80018 	addiu	t0,sp,24
67009120:	01cf6025 	or	t4,t6,t7
67009124:	02685821 	addu	t3,s3,t0
67009128:	3c0d6702 	lui	t5,0x6702
6700912c:	adac99d4 	sw	t4,-26156(t5)
67009130:	ad6c000c 	sw	t4,12(t3)
67009134:	ad6c0008 	sw	t4,8(t3)
67009138:	24070034 	li	a3,52
6700913c:	70c71802 	mul	v1,a2,a3
67009140:	0068f821 	addu	ra,v1,t0
67009144:	8fe40018 	lw	a0,24(ra)
67009148:	0dc037ac 	jal	6700deb0 <sty_get_string>
6700914c:	00000000 	nop
67009150:	10400005 	beqz	v0,67009168 <_menu_init+0x15c>
67009154:	3c046702 	lui	a0,0x6702
67009158:	24849950 	addiu	a0,a0,-26288
6700915c:	00402821 	move	a1,v0
67009160:	0dc04632 	jal	670118c8 <strncpy>
67009164:	24060080 	li	a2,128
67009168:	0dc03664 	jal	6700d990 <menu_create>
6700916c:	00000000 	nop
67009170:	14400019 	bnez	v0,670091d8 <_menu_init+0x1cc>
67009174:	ae4299d0 	sw	v0,-26160(s2)
67009178:	0dc042c8 	jal	67010b20 <__errno>
6700917c:	3c146701 	lui	s4,0x6701
67009180:	0dc042bf 	jal	67010afc <getpid>
67009184:	00408021 	move	s0,v0
67009188:	3c126701 	lui	s2,0x6701
6700918c:	8e050000 	lw	a1,0(s0)
67009190:	26842c64 	addiu	a0,s4,11364
67009194:	00403021 	move	a2,v0
67009198:	26473c3c 	addiu	a3,s2,15420
6700919c:	240300a4 	li	v1,164
670091a0:	3c116701 	lui	s1,0x6701
670091a4:	262225ac 	addiu	v0,s1,9644
670091a8:	afa30010 	sw	v1,16(sp)
670091ac:	0dc047e8 	jal	67011fa0 <printf>
670091b0:	afa20014 	sw	v0,20(sp)
670091b4:	8fbf0104 	lw	ra,260(sp)
670091b8:	8fb40100 	lw	s4,256(sp)
670091bc:	8fb300fc 	lw	s3,252(sp)
670091c0:	8fb200f8 	lw	s2,248(sp)
670091c4:	8fb100f4 	lw	s1,244(sp)
670091c8:	8fb000f0 	lw	s0,240(sp)
670091cc:	00001021 	move	v0,zero
670091d0:	03e00008 	jr	ra
670091d4:	27bd0108 	addiu	sp,sp,264
670091d8:	02202821 	move	a1,s1
670091dc:	02803021 	move	a2,s4
670091e0:	0dc0367f 	jal	6700d9fc <menu_append_items>
670091e4:	00402021 	move	a0,v0
670091e8:	3c056702 	lui	a1,0x6702
670091ec:	3c066702 	lui	a2,0x6702
670091f0:	8ca499d0 	lw	a0,-26160(a1)
670091f4:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
670091f8:	8cc599d8 	lw	a1,-26152(a2)
670091fc:	1000ff95 	b	67009054 <_menu_init+0x48>
67009200:	8fbf0104 	lw	ra,260(sp)
67009204:	3c136702 	lui	s3,0x6702
67009208:	1000ffb9 	b	670090f0 <_menu_init+0xe4>
6700920c:	ae6099d8 	sw	zero,-26152(s3)
67009210:	0dc042c8 	jal	67010b20 <__errno>
67009214:	3c116701 	lui	s1,0x6701
67009218:	0dc042bf 	jal	67010afc <getpid>
6700921c:	00408021 	move	s0,v0
67009220:	3c046701 	lui	a0,0x6701
67009224:	3c076701 	lui	a3,0x6701
67009228:	8e050000 	lw	a1,0(s0)
6700922c:	24842cbc 	addiu	a0,a0,11452
67009230:	00403021 	move	a2,v0
67009234:	24e73c3c 	addiu	a3,a3,15420
67009238:	1000ffda 	b	670091a4 <_menu_init+0x198>
6700923c:	24030072 	li	v1,114
67009240:	0dc042c8 	jal	67010b20 <__errno>
67009244:	00000000 	nop
67009248:	0dc042bf 	jal	67010afc <getpid>
6700924c:	00408821 	move	s1,v0
67009250:	3c066701 	lui	a2,0x6701
67009254:	24c43c5c 	addiu	a0,a2,15452
67009258:	8e250000 	lw	a1,0(s1)
6700925c:	00403021 	move	a2,v0
67009260:	3c026701 	lui	v0,0x6701
67009264:	24473c3c 	addiu	a3,v0,15420
67009268:	1000ffcd 	b	670091a0 <_menu_init+0x194>
6700926c:	2403007a 	li	v1,122
67009270:	1000ff9f 	b	670090f0 <_menu_init+0xe4>
67009274:	ae6299d8 	sw	v0,-26152(s3)
67009278:	8e6699d8 	lw	a2,-26152(s3)
6700927c:	1000ffae 	b	67009138 <_menu_init+0x12c>
67009280:	27a80018 	addiu	t0,sp,24

67009284 <setting_list_menu_show_effect_enter>:
67009284:	27bdffc8 	addiu	sp,sp,-56
67009288:	afb3002c 	sw	s3,44(sp)
6700928c:	afb20028 	sw	s2,40(sp)
67009290:	afb10024 	sw	s1,36(sp)
67009294:	afb00020 	sw	s0,32(sp)
67009298:	afbf0030 	sw	ra,48(sp)
6700929c:	00808021 	move	s0,a0
670092a0:	00a09821 	move	s3,a1
670092a4:	afa00018 	sw	zero,24(sp)
670092a8:	0dc02403 	jal	6700900c <_menu_init>
670092ac:	afa0001c 	sw	zero,28(sp)
670092b0:	3c116702 	lui	s1,0x6702
670092b4:	3c126701 	lui	s2,0x6701
670092b8:	1040001d 	beqz	v0,67009330 <setting_list_menu_show_effect_enter+0xac>
670092bc:	02002021 	move	a0,s0
670092c0:	0dc0369a 	jal	6700da68 <menuview_set_menu>
670092c4:	8e2599d0 	lw	a1,-26160(s1)
670092c8:	02002021 	move	a0,s0
670092cc:	0dc0368e 	jal	6700da38 <menuview_load_style>
670092d0:	24050005 	li	a1,5
670092d4:	8e4972a4 	lw	t1,29348(s2)
670092d8:	2406ffff 	li	a2,-1
670092dc:	02002021 	move	a0,s0
670092e0:	1126000c 	beq	t1,a2,67009314 <setting_list_menu_show_effect_enter+0x90>
670092e4:	27a50018 	addiu	a1,sp,24
670092e8:	02002021 	move	a0,s0
670092ec:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
670092f0:	02602821 	move	a1,s3
670092f4:	8e2299d0 	lw	v0,-26160(s1)
670092f8:	8fbf0030 	lw	ra,48(sp)
670092fc:	8fb3002c 	lw	s3,44(sp)
67009300:	8fb20028 	lw	s2,40(sp)
67009304:	8fb10024 	lw	s1,36(sp)
67009308:	8fb00020 	lw	s0,32(sp)
6700930c:	03e00008 	jr	ra
67009310:	27bd0038 	addiu	sp,sp,56
67009314:	3c0b6701 	lui	t3,0x6701
67009318:	256a9390 	addiu	t2,t3,-27760
6700931c:	afaa0018 	sw	t2,24(sp)
67009320:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
67009324:	afa0001c 	sw	zero,28(sp)
67009328:	1000ffef 	b	670092e8 <setting_list_menu_show_effect_enter+0x64>
6700932c:	ae4272a4 	sw	v0,29348(s2)
67009330:	0dc042c8 	jal	67010b20 <__errno>
67009334:	00000000 	nop
67009338:	0dc042bf 	jal	67010afc <getpid>
6700933c:	00408021 	move	s0,v0
67009340:	8e050000 	lw	a1,0(s0)
67009344:	3c036701 	lui	v1,0x6701
67009348:	3c046701 	lui	a0,0x6701
6700934c:	3c076701 	lui	a3,0x6701
67009350:	00403021 	move	a2,v0
67009354:	2408003c 	li	t0,60
67009358:	246225b8 	addiu	v0,v1,9656
6700935c:	24842cf8 	addiu	a0,a0,11512
67009360:	24e73c3c 	addiu	a3,a3,15420
67009364:	afa80010 	sw	t0,16(sp)
67009368:	0dc047e8 	jal	67011fa0 <printf>
6700936c:	afa20014 	sw	v0,20(sp)
67009370:	8fbf0030 	lw	ra,48(sp)
67009374:	8fb3002c 	lw	s3,44(sp)
67009378:	8fb20028 	lw	s2,40(sp)
6700937c:	8fb10024 	lw	s1,36(sp)
67009380:	8fb00020 	lw	s0,32(sp)
67009384:	00001021 	move	v0,zero
67009388:	03e00008 	jr	ra
6700938c:	27bd0038 	addiu	sp,sp,56

67009390 <_menu_deinit>:
67009390:	27bdffe0 	addiu	sp,sp,-32
67009394:	afb20018 	sw	s2,24(sp)
67009398:	afb10014 	sw	s1,20(sp)
6700939c:	afb00010 	sw	s0,16(sp)
670093a0:	afbf001c 	sw	ra,28(sp)
670093a4:	3c106702 	lui	s0,0x6702
670093a8:	8e0299d0 	lw	v0,-26160(s0)
670093ac:	3c126701 	lui	s2,0x6701
670093b0:	2411ffff 	li	s1,-1
670093b4:	00402021 	move	a0,v0
670093b8:	14400008 	bnez	v0,670093dc <_menu_deinit+0x4c>
670093bc:	00001821 	move	v1,zero
670093c0:	8fbf001c 	lw	ra,28(sp)
670093c4:	8fb20018 	lw	s2,24(sp)
670093c8:	8fb10014 	lw	s1,20(sp)
670093cc:	8fb00010 	lw	s0,16(sp)
670093d0:	00601021 	move	v0,v1
670093d4:	03e00008 	jr	ra
670093d8:	27bd0020 	addiu	sp,sp,32
670093dc:	0dc03667 	jal	6700d99c <menu_delete>
670093e0:	00000000 	nop
670093e4:	8e4372a4 	lw	v1,29348(s2)
670093e8:	ae0099d0 	sw	zero,-26160(s0)
670093ec:	10710004 	beq	v1,s1,67009400 <_menu_deinit+0x70>
670093f0:	00602021 	move	a0,v1
670093f4:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
670093f8:	00000000 	nop
670093fc:	ae5172a4 	sw	s1,29348(s2)
67009400:	24030001 	li	v1,1
67009404:	8fbf001c 	lw	ra,28(sp)
67009408:	8fb20018 	lw	s2,24(sp)
6700940c:	8fb10014 	lw	s1,20(sp)
67009410:	8fb00010 	lw	s0,16(sp)
67009414:	00601021 	move	v0,v1
67009418:	03e00008 	jr	ra
6700941c:	27bd0020 	addiu	sp,sp,32

67009420 <setting_list_menu_show_effect_get_cur_selected_text>:
67009420:	27bdffe8 	addiu	sp,sp,-24
67009424:	afbf0010 	sw	ra,16(sp)
67009428:	3c026702 	lui	v0,0x6702
6700942c:	8c4399d0 	lw	v1,-26160(v0)
67009430:	1460000a 	bnez	v1,6700945c <setting_list_menu_show_effect_get_cur_selected_text+0x3c>
67009434:	00000000 	nop
67009438:	0dc02403 	jal	6700900c <_menu_init>
6700943c:	00000000 	nop
67009440:	0dc024e4 	jal	67009390 <_menu_deinit>
67009444:	00000000 	nop
67009448:	3c046702 	lui	a0,0x6702
6700944c:	8fbf0010 	lw	ra,16(sp)
67009450:	24829950 	addiu	v0,a0,-26288
67009454:	03e00008 	jr	ra
67009458:	27bd0018 	addiu	sp,sp,24
6700945c:	0dc024e4 	jal	67009390 <_menu_deinit>
67009460:	00000000 	nop
67009464:	0dc02403 	jal	6700900c <_menu_init>
67009468:	00000000 	nop
6700946c:	0dc024e4 	jal	67009390 <_menu_deinit>
67009470:	00000000 	nop
67009474:	3c046702 	lui	a0,0x6702
67009478:	8fbf0010 	lw	ra,16(sp)
6700947c:	24829950 	addiu	v0,a0,-26288
67009480:	03e00008 	jr	ra
67009484:	27bd0018 	addiu	sp,sp,24

67009488 <_item_cb>:
67009488:	27bdffd0 	addiu	sp,sp,-48
6700948c:	24020002 	li	v0,2
67009490:	afb20020 	sw	s2,32(sp)
67009494:	afb00018 	sw	s0,24(sp)
67009498:	afbf0028 	sw	ra,40(sp)
6700949c:	afb30024 	sw	s3,36(sp)
670094a0:	afb1001c 	sw	s1,28(sp)
670094a4:	00a08021 	move	s0,a1
670094a8:	afa00010 	sw	zero,16(sp)
670094ac:	afa00014 	sw	zero,20(sp)
670094b0:	10a2000b 	beq	a1,v0,670094e0 <_item_cb+0x58>
670094b4:	00809021 	move	s2,a0
670094b8:	24030003 	li	v1,3
670094bc:	10a30017 	beq	a1,v1,6700951c <_item_cb+0x94>
670094c0:	00000000 	nop
670094c4:	8fbf0028 	lw	ra,40(sp)
670094c8:	8fb30024 	lw	s3,36(sp)
670094cc:	8fb20020 	lw	s2,32(sp)
670094d0:	8fb1001c 	lw	s1,28(sp)
670094d4:	8fb00018 	lw	s0,24(sp)
670094d8:	03e00008 	jr	ra
670094dc:	27bd0030 	addiu	sp,sp,48
670094e0:	0dc0369d 	jal	6700da74 <menuview_get_menu>
670094e4:	3c136702 	lui	s3,0x6702
670094e8:	8c430004 	lw	v1,4(v0)
670094ec:	8e6499d8 	lw	a0,-26152(s3)
670094f0:	1064fff4 	beq	v1,a0,670094c4 <_item_cb+0x3c>
670094f4:	00408821 	move	s1,v0
670094f8:	10600014 	beqz	v1,6700954c <_item_cb+0xc4>
670094fc:	24020001 	li	v0,1
67009500:	24050001 	li	a1,1
67009504:	10650011 	beq	v1,a1,6700954c <_item_cb+0xc4>
67009508:	24020003 	li	v0,3
6700950c:	1070000f 	beq	v1,s0,6700954c <_item_cb+0xc4>
67009510:	24020006 	li	v0,6
67009514:	1000000e 	b	67009550 <_item_cb+0xc8>
67009518:	afa00010 	sw	zero,16(sp)
6700951c:	0dc024e4 	jal	67009390 <_menu_deinit>
67009520:	00000000 	nop
67009524:	02402021 	move	a0,s2
67009528:	0dc0026a 	jal	670009a8 <setting_list_menu_advanced_enter>
6700952c:	24050001 	li	a1,1
67009530:	8fbf0028 	lw	ra,40(sp)
67009534:	8fb30024 	lw	s3,36(sp)
67009538:	8fb20020 	lw	s2,32(sp)
6700953c:	8fb1001c 	lw	s1,28(sp)
67009540:	8fb00018 	lw	s0,24(sp)
67009544:	03e00008 	jr	ra
67009548:	27bd0030 	addiu	sp,sp,48
6700954c:	afa20010 	sw	v0,16(sp)
67009550:	24080003 	li	t0,3
67009554:	00002021 	move	a0,zero
67009558:	00002821 	move	a1,zero
6700955c:	27a60010 	addiu	a2,sp,16
67009560:	0dc037df 	jal	6700df7c <fusion_set_config>
67009564:	afa80014 	sw	t0,20(sp)
67009568:	24040001 	li	a0,1
6700956c:	00002821 	move	a1,zero
67009570:	0dc037df 	jal	6700df7c <fusion_set_config>
67009574:	27a60010 	addiu	a2,sp,16
67009578:	24070002 	li	a3,2
6700957c:	00002021 	move	a0,zero
67009580:	24050001 	li	a1,1
67009584:	27a60010 	addiu	a2,sp,16
67009588:	0dc037df 	jal	6700df7c <fusion_set_config>
6700958c:	afa70014 	sw	a3,20(sp)
67009590:	24040001 	li	a0,1
67009594:	24050001 	li	a1,1
67009598:	0dc037df 	jal	6700df7c <fusion_set_config>
6700959c:	27a60010 	addiu	a2,sp,16
670095a0:	8e6599d8 	lw	a1,-26152(s3)
670095a4:	0dc03676 	jal	6700d9d8 <menu_get_item>
670095a8:	02202021 	move	a0,s1
670095ac:	50400004 	beqzl	v0,670095c0 <_item_cb+0x138>
670095b0:	8e290004 	lw	t1,4(s1)
670095b4:	ac400004 	sw	zero,4(v0)
670095b8:	ac400000 	sw	zero,0(v0)
670095bc:	8e290004 	lw	t1,4(s1)
670095c0:	3c066702 	lui	a2,0x6702
670095c4:	02202021 	move	a0,s1
670095c8:	01202821 	move	a1,t1
670095cc:	0dc03676 	jal	6700d9d8 <menu_get_item>
670095d0:	acc999d8 	sw	t1,-26152(a2)
670095d4:	1040000c 	beqz	v0,67009608 <_item_cb+0x180>
670095d8:	3c0b6702 	lui	t3,0x6702
670095dc:	8d6a99d4 	lw	t2,-26156(t3)
670095e0:	8c440010 	lw	a0,16(v0)
670095e4:	ac4a0004 	sw	t2,4(v0)
670095e8:	0dc037ac 	jal	6700deb0 <sty_get_string>
670095ec:	ac4a0000 	sw	t2,0(v0)
670095f0:	10400005 	beqz	v0,67009608 <_item_cb+0x180>
670095f4:	3c0c6702 	lui	t4,0x6702
670095f8:	25849950 	addiu	a0,t4,-26288
670095fc:	00402821 	move	a1,v0
67009600:	0dc04632 	jal	670118c8 <strncpy>
67009604:	24060080 	li	a2,128
67009608:	0dc03688 	jal	6700da20 <menuview_paint>
6700960c:	02402021 	move	a0,s2
67009610:	8fbf0028 	lw	ra,40(sp)
67009614:	8fb30024 	lw	s3,36(sp)
67009618:	8fb20020 	lw	s2,32(sp)
6700961c:	8fb1001c 	lw	s1,28(sp)
67009620:	8fb00018 	lw	s0,24(sp)
67009624:	03e00008 	jr	ra
67009628:	27bd0030 	addiu	sp,sp,48

6700962c <_menu_deinit>:
6700962c:	27bdffe0 	addiu	sp,sp,-32
67009630:	afb10014 	sw	s1,20(sp)
67009634:	afbf001c 	sw	ra,28(sp)
67009638:	afb20018 	sw	s2,24(sp)
6700963c:	afb00010 	sw	s0,16(sp)
67009640:	3c116702 	lui	s1,0x6702
67009644:	8e249a5c 	lw	a0,-26020(s1)
67009648:	14800007 	bnez	a0,67009668 <_menu_deinit+0x3c>
6700964c:	00001021 	move	v0,zero
67009650:	8fbf001c 	lw	ra,28(sp)
67009654:	8fb20018 	lw	s2,24(sp)
67009658:	8fb10014 	lw	s1,20(sp)
6700965c:	8fb00010 	lw	s0,16(sp)
67009660:	03e00008 	jr	ra
67009664:	27bd0020 	addiu	sp,sp,32
67009668:	0dc03667 	jal	6700d99c <menu_delete>
6700966c:	3c126702 	lui	s2,0x6702
67009670:	8e509a64 	lw	s0,-26012(s2)
67009674:	10000003 	b	67009684 <_menu_deinit+0x58>
67009678:	ae209a5c 	sw	zero,-26020(s1)
6700967c:	0dc047ee 	jal	67011fb8 <free>
67009680:	8e100084 	lw	s0,132(s0)
67009684:	1600fffd 	bnez	s0,6700967c <_menu_deinit+0x50>
67009688:	02002021 	move	a0,s0
6700968c:	3c116701 	lui	s1,0x6701
67009690:	8e2472c0 	lw	a0,29376(s1)
67009694:	2410ffff 	li	s0,-1
67009698:	10900004 	beq	a0,s0,670096ac <_menu_deinit+0x80>
6700969c:	ae409a64 	sw	zero,-26012(s2)
670096a0:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
670096a4:	00000000 	nop
670096a8:	ae3072c0 	sw	s0,29376(s1)
670096ac:	8fbf001c 	lw	ra,28(sp)
670096b0:	8fb20018 	lw	s2,24(sp)
670096b4:	8fb10014 	lw	s1,20(sp)
670096b8:	8fb00010 	lw	s0,16(sp)
670096bc:	24020001 	li	v0,1
670096c0:	03e00008 	jr	ra
670096c4:	27bd0020 	addiu	sp,sp,32

670096c8 <_item_cb>:
670096c8:	27bdfbd0 	addiu	sp,sp,-1072
670096cc:	afb1041c 	sw	s1,1052(sp)
670096d0:	27b10010 	addiu	s1,sp,16
670096d4:	afb30424 	sw	s3,1060(sp)
670096d8:	afb00418 	sw	s0,1048(sp)
670096dc:	00809821 	move	s3,a0
670096e0:	00a08021 	move	s0,a1
670096e4:	02202021 	move	a0,s1
670096e8:	00002821 	move	a1,zero
670096ec:	24060408 	li	a2,1032
670096f0:	afbf042c 	sw	ra,1068(sp)
670096f4:	afb40428 	sw	s4,1064(sp)
670096f8:	0dc04748 	jal	67011d20 <memset>
670096fc:	afb20420 	sw	s2,1056(sp)
67009700:	24030002 	li	v1,2
67009704:	1203000b 	beq	s0,v1,67009734 <_item_cb+0x6c>
67009708:	24020003 	li	v0,3
6700970c:	12020040 	beq	s0,v0,67009810 <_item_cb+0x148>
67009710:	00000000 	nop
67009714:	8fbf042c 	lw	ra,1068(sp)
67009718:	8fb40428 	lw	s4,1064(sp)
6700971c:	8fb30424 	lw	s3,1060(sp)
67009720:	8fb20420 	lw	s2,1056(sp)
67009724:	8fb1041c 	lw	s1,1052(sp)
67009728:	8fb00418 	lw	s0,1048(sp)
6700972c:	03e00008 	jr	ra
67009730:	27bd0430 	addiu	sp,sp,1072
67009734:	0dc0369d 	jal	6700da74 <menuview_get_menu>
67009738:	02602021 	move	a0,s3
6700973c:	3c146702 	lui	s4,0x6702
67009740:	8c450004 	lw	a1,4(v0)
67009744:	8e849a60 	lw	a0,-26016(s4)
67009748:	10a4fff2 	beq	a1,a0,67009714 <_item_cb+0x4c>
6700974c:	00409021 	move	s2,v0
67009750:	0dc03673 	jal	6700d9cc <menu_get_cur_item>
67009754:	00402021 	move	a0,v0
67009758:	1040ffee 	beqz	v0,67009714 <_item_cb+0x4c>
6700975c:	3c086701 	lui	t0,0x6701
67009760:	25105ec4 	addiu	s0,t0,24260
67009764:	8c450020 	lw	a1,32(v0)
67009768:	0dc0461f 	jal	6701187c <strcpy>
6700976c:	8e040044 	lw	a0,68(s0)
67009770:	24070001 	li	a3,1
67009774:	ae07004c 	sw	a3,76(s0)
67009778:	0dc0011e 	jal	67000478 <setting_cfg_write>
6700977c:	02002021 	move	a0,s0
67009780:	24050002 	li	a1,2
67009784:	0dc02bb7 	jal	6700aedc <setting_list_widget_menu_emit_signal>
67009788:	02602021 	move	a0,s3
6700978c:	02202021 	move	a0,s1
67009790:	240603fd 	li	a2,1021
67009794:	0dc03770 	jal	6700ddc0 <broadcast_msg>
67009798:	afa60010 	sw	a2,16(sp)
6700979c:	8e859a60 	lw	a1,-26016(s4)
670097a0:	0dc03676 	jal	6700d9d8 <menu_get_item>
670097a4:	02402021 	move	a0,s2
670097a8:	50400004 	beqzl	v0,670097bc <_item_cb+0xf4>
670097ac:	8e490004 	lw	t1,4(s2)
670097b0:	ac400004 	sw	zero,4(v0)
670097b4:	ac400000 	sw	zero,0(v0)
670097b8:	8e490004 	lw	t1,4(s2)
670097bc:	02402021 	move	a0,s2
670097c0:	01202821 	move	a1,t1
670097c4:	0dc03676 	jal	6700d9d8 <menu_get_item>
670097c8:	ae899a60 	sw	t1,-26016(s4)
670097cc:	1040000c 	beqz	v0,67009800 <_item_cb+0x138>
670097d0:	3c0b6702 	lui	t3,0x6702
670097d4:	8d6a9a68 	lw	t2,-26008(t3)
670097d8:	8c440010 	lw	a0,16(v0)
670097dc:	ac4a0004 	sw	t2,4(v0)
670097e0:	0dc037ac 	jal	6700deb0 <sty_get_string>
670097e4:	ac4a0000 	sw	t2,0(v0)
670097e8:	10400005 	beqz	v0,67009800 <_item_cb+0x138>
670097ec:	3c0c6702 	lui	t4,0x6702
670097f0:	258499dc 	addiu	a0,t4,-26148
670097f4:	00402821 	move	a1,v0
670097f8:	0dc04632 	jal	670118c8 <strncpy>
670097fc:	24060080 	li	a2,128
67009800:	0dc03688 	jal	6700da20 <menuview_paint>
67009804:	02602021 	move	a0,s3
67009808:	1000ffc3 	b	67009718 <_item_cb+0x50>
6700980c:	8fbf042c 	lw	ra,1068(sp)
67009810:	0dc0258b 	jal	6700962c <_menu_deinit>
67009814:	00000000 	nop
67009818:	02602021 	move	a0,s3
6700981c:	0dc01e47 	jal	6700791c <setting_list_menu_main_enter>
67009820:	24050001 	li	a1,1
67009824:	8fbf042c 	lw	ra,1068(sp)
67009828:	8fb40428 	lw	s4,1064(sp)
6700982c:	8fb30424 	lw	s3,1060(sp)
67009830:	8fb20420 	lw	s2,1056(sp)
67009834:	8fb1041c 	lw	s1,1052(sp)
67009838:	8fb00418 	lw	s0,1048(sp)
6700983c:	03e00008 	jr	ra
67009840:	27bd0430 	addiu	sp,sp,1072

67009844 <_menu_init>:
67009844:	27bdfdc0 	addiu	sp,sp,-576
67009848:	afb30224 	sw	s3,548(sp)
6700984c:	afbf023c 	sw	ra,572(sp)
67009850:	afbe0238 	sw	s8,568(sp)
67009854:	afb70234 	sw	s7,564(sp)
67009858:	afb60230 	sw	s6,560(sp)
6700985c:	afb5022c 	sw	s5,556(sp)
67009860:	afb40228 	sw	s4,552(sp)
67009864:	afb20220 	sw	s2,544(sp)
67009868:	afb1021c 	sw	s1,540(sp)
6700986c:	afb00218 	sw	s0,536(sp)
67009870:	3c136702 	lui	s3,0x6702
67009874:	8e629a5c 	lw	v0,-26020(s3)
67009878:	1040000d 	beqz	v0,670098b0 <_menu_init+0x6c>
6700987c:	8fbf023c 	lw	ra,572(sp)
67009880:	8fbe0238 	lw	s8,568(sp)
67009884:	8fb70234 	lw	s7,564(sp)
67009888:	8fb60230 	lw	s6,560(sp)
6700988c:	8fb5022c 	lw	s5,556(sp)
67009890:	8fb40228 	lw	s4,552(sp)
67009894:	8fb30224 	lw	s3,548(sp)
67009898:	8fb20220 	lw	s2,544(sp)
6700989c:	8fb1021c 	lw	s1,540(sp)
670098a0:	8fb00218 	lw	s0,536(sp)
670098a4:	24020001 	li	v0,1
670098a8:	03e00008 	jr	ra
670098ac:	27bd0240 	addiu	sp,sp,576
670098b0:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
670098b4:	00000000 	nop
670098b8:	10400030 	beqz	v0,6700997c <_menu_init+0x138>
670098bc:	3c05c423 	lui	a1,0xc423
670098c0:	00402021 	move	a0,v0
670098c4:	0dc036fc 	jal	6700dbf0 <get_scene_child>
670098c8:	34a5d780 	ori	a1,a1,0xd780
670098cc:	10400048 	beqz	v0,670099f0 <_menu_init+0x1ac>
670098d0:	00409021 	move	s2,v0
670098d4:	3c0816fc 	lui	t0,0x16fc
670098d8:	35057b2f 	ori	a1,t0,0x7b2f
670098dc:	0dc03700 	jal	6700dc00 <get_resgroup_child>
670098e0:	00402021 	move	a0,v0
670098e4:	10400006 	beqz	v0,67009900 <_menu_init+0xbc>
670098e8:	3c096702 	lui	t1,0x6702
670098ec:	904d0013 	lbu	t5,19(v0)
670098f0:	904c0012 	lbu	t4,18(v0)
670098f4:	000d5a00 	sll	t3,t5,0x8
670098f8:	016c5025 	or	t2,t3,t4
670098fc:	ad2a9a68 	sw	t2,-26008(t1)
67009900:	3c0e6701 	lui	t6,0x6701
67009904:	25d672a8 	addiu	s6,t6,29352
67009908:	02c08021 	move	s0,s6
6700990c:	24110002 	li	s1,2
67009910:	8e050000 	lw	a1,0(s0)
67009914:	0dc03700 	jal	6700dc00 <get_resgroup_child>
67009918:	02402021 	move	a0,s2
6700991c:	10400006 	beqz	v0,67009938 <_menu_init+0xf4>
67009920:	2631ffff 	addiu	s1,s1,-1
67009924:	9057001e 	lbu	s7,30(v0)
67009928:	9055001d 	lbu	s5,29(v0)
6700992c:	0017a200 	sll	s4,s7,0x8
67009930:	02957825 	or	t7,s4,s5
67009934:	a60f0004 	sh	t7,4(s0)
67009938:	0621fff5 	bgez	s1,67009910 <_menu_init+0xcc>
6700993c:	26100008 	addiu	s0,s0,8
67009940:	0dc03664 	jal	6700d990 <menu_create>
67009944:	00000000 	nop
67009948:	14400035 	bnez	v0,67009a20 <_menu_init+0x1dc>
6700994c:	ae629a5c 	sw	v0,-26020(s3)
67009950:	0dc042c8 	jal	67010b20 <__errno>
67009954:	3c136701 	lui	s3,0x6701
67009958:	0dc042bf 	jal	67010afc <getpid>
6700995c:	0040b021 	move	s6,v0
67009960:	3c126701 	lui	s2,0x6701
67009964:	8ec50000 	lw	a1,0(s6)
67009968:	26642c64 	addiu	a0,s3,11364
6700996c:	00403021 	move	a2,v0
67009970:	26473ca4 	addiu	a3,s2,15524
67009974:	1000000c 	b	670099a8 <_menu_init+0x164>
67009978:	2403009c 	li	v1,156
6700997c:	0dc042c8 	jal	67010b20 <__errno>
67009980:	00000000 	nop
67009984:	0dc042bf 	jal	67010afc <getpid>
67009988:	00408021 	move	s0,v0
6700998c:	3c046701 	lui	a0,0x6701
67009990:	3c076701 	lui	a3,0x6701
67009994:	8e050000 	lw	a1,0(s0)
67009998:	24842cbc 	addiu	a0,a0,11452
6700999c:	00403021 	move	a2,v0
670099a0:	24e73ca4 	addiu	a3,a3,15524
670099a4:	24030084 	li	v1,132
670099a8:	3c196701 	lui	t9,0x6701
670099ac:	273825dc 	addiu	t8,t9,9692
670099b0:	afa30010 	sw	v1,16(sp)
670099b4:	0dc047e8 	jal	67011fa0 <printf>
670099b8:	afb80014 	sw	t8,20(sp)
670099bc:	8fbf023c 	lw	ra,572(sp)
670099c0:	8fbe0238 	lw	s8,568(sp)
670099c4:	8fb70234 	lw	s7,564(sp)
670099c8:	8fb60230 	lw	s6,560(sp)
670099cc:	8fb5022c 	lw	s5,556(sp)
670099d0:	8fb40228 	lw	s4,552(sp)
670099d4:	8fb30224 	lw	s3,548(sp)
670099d8:	8fb20220 	lw	s2,544(sp)
670099dc:	8fb1021c 	lw	s1,540(sp)
670099e0:	8fb00218 	lw	s0,536(sp)
670099e4:	00001021 	move	v0,zero
670099e8:	03e00008 	jr	ra
670099ec:	27bd0240 	addiu	sp,sp,576
670099f0:	0dc042c8 	jal	67010b20 <__errno>
670099f4:	00000000 	nop
670099f8:	0dc042bf 	jal	67010afc <getpid>
670099fc:	00408821 	move	s1,v0
67009a00:	3c066701 	lui	a2,0x6701
67009a04:	3c036701 	lui	v1,0x6701
67009a08:	8e250000 	lw	a1,0(s1)
67009a0c:	24c43cc0 	addiu	a0,a2,15552
67009a10:	24673ca4 	addiu	a3,v1,15524
67009a14:	00403021 	move	a2,v0
67009a18:	1000ffe3 	b	670099a8 <_menu_init+0x164>
67009a1c:	2403008c 	li	v1,140
67009a20:	27b00018 	addiu	s0,sp,24
67009a24:	02002021 	move	a0,s0
67009a28:	00002821 	move	a1,zero
67009a2c:	24060200 	li	a2,512
67009a30:	0dc04748 	jal	67011d20 <memset>
67009a34:	3c1e6701 	lui	s8,0x6701
67009a38:	3c176702 	lui	s7,0x6702
67009a3c:	27c43d04 	addiu	a0,s8,15620
67009a40:	02002821 	move	a1,s0
67009a44:	24060200 	li	a2,512
67009a48:	02e0f021 	move	s8,s7
67009a4c:	0000a821 	move	s5,zero
67009a50:	0dc047d8 	jal	67011f60 <get_config>
67009a54:	0000a021 	move	s4,zero
67009a58:	044000bf 	bltz	v0,67009d58 <_menu_init+0x514>
67009a5c:	00000000 	nop
67009a60:	83a20018 	lb	v0,24(sp)
67009a64:	1040005e 	beqz	v0,67009be0 <_menu_init+0x39c>
67009a68:	02009021 	move	s2,s0
67009a6c:	10400083 	beqz	v0,67009c7c <_menu_init+0x438>
67009a70:	02408021 	move	s0,s2
67009a74:	38480020 	xori	t0,v0,0x20
67009a78:	2449fff7 	addiu	t1,v0,-9
67009a7c:	2d260005 	sltiu	a2,t1,5
67009a80:	2d030001 	sltiu	v1,t0,1
67009a84:	00c32825 	or	a1,a2,v1
67009a88:	50a0000b 	beqzl	a1,67009ab8 <_menu_init+0x274>
67009a8c:	82440000 	lb	a0,0(s2)
67009a90:	26100001 	addiu	s0,s0,1
67009a94:	82040000 	lb	a0,0(s0)
67009a98:	248dfff7 	addiu	t5,a0,-9
67009a9c:	388c0020 	xori	t4,a0,0x20
67009aa0:	2daa0005 	sltiu	t2,t5,5
67009aa4:	2d8b0001 	sltiu	t3,t4,1
67009aa8:	1080000c 	beqz	a0,67009adc <_menu_init+0x298>
67009aac:	014b1825 	or	v1,t2,t3
67009ab0:	5460fff8 	bnezl	v1,67009a94 <_menu_init+0x250>
67009ab4:	26100001 	addiu	s0,s0,1
67009ab8:	10800008 	beqz	a0,67009adc <_menu_init+0x298>
67009abc:	00801021 	move	v0,a0
67009ac0:	2403002c 	li	v1,44
67009ac4:	10430005 	beq	v0,v1,67009adc <_menu_init+0x298>
67009ac8:	00000000 	nop
67009acc:	26100001 	addiu	s0,s0,1
67009ad0:	82020000 	lb	v0,0(s0)
67009ad4:	1440fffb 	bnez	v0,67009ac4 <_menu_init+0x280>
67009ad8:	00000000 	nop
67009adc:	0dc047eb 	jal	67011fac <malloc>
67009ae0:	24040088 	li	a0,136
67009ae4:	10400067 	beqz	v0,67009c84 <_menu_init+0x440>
67009ae8:	00408821 	move	s1,v0
67009aec:	00402021 	move	a0,v0
67009af0:	00002821 	move	a1,zero
67009af4:	0dc04748 	jal	67011d20 <memset>
67009af8:	24060088 	li	a2,136
67009afc:	02402821 	move	a1,s2
67009b00:	02202021 	move	a0,s1
67009b04:	0dc046c8 	jal	67011b20 <memcpy>
67009b08:	02123023 	subu	a2,s0,s2
67009b0c:	0dc0462a 	jal	670118a8 <strlen>
67009b10:	02202021 	move	a0,s1
67009b14:	00517821 	addu	t7,v0,s1
67009b18:	25e4ffff 	addiu	a0,t7,-1
67009b1c:	10000009 	b	67009b44 <_menu_init+0x300>
67009b20:	2625ffff 	addiu	a1,s1,-1
67009b24:	38ff0020 	xori	ra,a3,0x20
67009b28:	24e2fff7 	addiu	v0,a3,-9
67009b2c:	2c580005 	sltiu	t8,v0,5
67009b30:	2ff90001 	sltiu	t9,ra,1
67009b34:	03199025 	or	s2,t8,t9
67009b38:	52400004 	beqzl	s2,67009b4c <_menu_init+0x308>
67009b3c:	a0800001 	sb	zero,1(a0)
67009b40:	2484ffff 	addiu	a0,a0,-1
67009b44:	54a4fff7 	bnel	a1,a0,67009b24 <_menu_init+0x2e0>
67009b48:	80870000 	lb	a3,0(a0)
67009b4c:	82250000 	lb	a1,0(s1)
67009b50:	10a0000d 	beqz	a1,67009b88 <_menu_init+0x344>
67009b54:	02202021 	move	a0,s1
67009b58:	00a01021 	move	v0,a1
67009b5c:	38490020 	xori	t1,v0,0x20
67009b60:	244afff7 	addiu	t2,v0,-9
67009b64:	2d480005 	sltiu	t0,t2,5
67009b68:	2d230001 	sltiu	v1,t1,1
67009b6c:	01033025 	or	a2,t0,v1
67009b70:	10c00005 	beqz	a2,67009b88 <_menu_init+0x344>
67009b74:	00000000 	nop
67009b78:	24840001 	addiu	a0,a0,1
67009b7c:	80820000 	lb	v0,0(a0)
67009b80:	1440fff7 	bnez	v0,67009b60 <_menu_init+0x31c>
67009b84:	38490020 	xori	t1,v0,0x20
67009b88:	1091000b 	beq	a0,s1,67009bb8 <_menu_init+0x374>
67009b8c:	00000000 	nop
67009b90:	10a00007 	beqz	a1,67009bb0 <_menu_init+0x36c>
67009b94:	02201821 	move	v1,s1
67009b98:	908b0000 	lbu	t3,0(a0)
67009b9c:	a06b0000 	sb	t3,0(v1)
67009ba0:	24630001 	addiu	v1,v1,1
67009ba4:	80650000 	lb	a1,0(v1)
67009ba8:	14a0fffb 	bnez	a1,67009b98 <_menu_init+0x354>
67009bac:	24840001 	addiu	a0,a0,1
67009bb0:	908c0000 	lbu	t4,0(a0)
67009bb4:	a06c0000 	sb	t4,0(v1)
67009bb8:	12a0003c 	beqz	s5,67009cac <_menu_init+0x468>
67009bbc:	ae200084 	sw	zero,132(s1)
67009bc0:	ae910084 	sw	s1,132(s4)
67009bc4:	0220a021 	move	s4,s1
67009bc8:	82110000 	lb	s1,0(s0)
67009bcc:	0011202b 	sltu	a0,zero,s1
67009bd0:	02049021 	addu	s2,s0,a0
67009bd4:	82420000 	lb	v0,0(s2)
67009bd8:	1440ffa4 	bnez	v0,67009a6c <_menu_init+0x228>
67009bdc:	00000000 	nop
67009be0:	02a01021 	move	v0,s5
67009be4:	afc29a64 	sw	v0,-26012(s8)
67009be8:	8ef09a64 	lw	s0,-26012(s7)
67009bec:	00009021 	move	s2,zero
67009bf0:	12000029 	beqz	s0,67009c98 <_menu_init+0x454>
67009bf4:	3c156702 	lui	s5,0x6702
67009bf8:	3c1e6701 	lui	s8,0x6701
67009bfc:	3c176701 	lui	s7,0x6701
67009c00:	3c116702 	lui	s1,0x6702
67009c04:	27d496c8 	addiu	s4,s8,-26936
67009c08:	26fe5ec4 	addiu	s8,s7,24260
67009c0c:	10000004 	b	67009c20 <_menu_init+0x3dc>
67009c10:	0220b821 	move	s7,s1
67009c14:	8e100084 	lw	s0,132(s0)
67009c18:	1200001f 	beqz	s0,67009c98 <_menu_init+0x454>
67009c1c:	26520001 	addiu	s2,s2,1
67009c20:	0dc0365e 	jal	6700d978 <menuitem_create>
67009c24:	00000000 	nop
67009c28:	1040fffa 	beqz	v0,67009c14 <_menu_init+0x3d0>
67009c2c:	ae229a6c 	sw	v0,-26004(s1)
67009c30:	ac540018 	sw	s4,24(v0)
67009c34:	ac500020 	sw	s0,32(v0)
67009c38:	02002021 	move	a0,s0
67009c3c:	0dc04647 	jal	6701191c <strrchr>
67009c40:	24050031 	li	a1,49
67009c44:	10400034 	beqz	v0,67009d18 <_menu_init+0x4d4>
67009c48:	8e259a6c 	lw	a1,-26004(s1)
67009c4c:	96cd0004 	lhu	t5,4(s6)
67009c50:	ae0d0080 	sw	t5,128(s0)
67009c54:	acad0010 	sw	t5,16(a1)
67009c58:	8ca20020 	lw	v0,32(a1)
67009c5c:	54400019 	bnezl	v0,67009cc4 <_menu_init+0x480>
67009c60:	8fc40044 	lw	a0,68(s8)
67009c64:	0dc0367c 	jal	6700d9f0 <menu_append_item>
67009c68:	8e649a5c 	lw	a0,-26020(s3)
67009c6c:	0dc03661 	jal	6700d984 <menuitem_delete>
67009c70:	8e249a6c 	lw	a0,-26004(s1)
67009c74:	1000ffe8 	b	67009c18 <_menu_init+0x3d4>
67009c78:	8e100084 	lw	s0,132(s0)
67009c7c:	1000ff8e 	b	67009ab8 <_menu_init+0x274>
67009c80:	82440000 	lb	a0,0(s2)
67009c84:	3c0e6701 	lui	t6,0x6701
67009c88:	0dc047e8 	jal	67011fa0 <printf>
67009c8c:	25c43954 	addiu	a0,t6,14676
67009c90:	1000ffd1 	b	67009bd8 <_menu_init+0x394>
67009c94:	82420000 	lb	v0,0(s2)
67009c98:	8e649a5c 	lw	a0,-26020(s3)
67009c9c:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
67009ca0:	8ea59a60 	lw	a1,-26016(s5)
67009ca4:	1000fef6 	b	67009880 <_menu_init+0x3c>
67009ca8:	8fbf023c 	lw	ra,572(sp)
67009cac:	0220a821 	move	s5,s1
67009cb0:	0220a021 	move	s4,s1
67009cb4:	82110000 	lb	s1,0(s0)
67009cb8:	0011202b 	sltu	a0,zero,s1
67009cbc:	1000ffc5 	b	67009bd4 <_menu_init+0x390>
67009cc0:	02049021 	addu	s2,s0,a0
67009cc4:	0dc04614 	jal	67011850 <strcmp>
67009cc8:	00402821 	move	a1,v0
67009ccc:	10400003 	beqz	v0,67009cdc <_menu_init+0x498>
67009cd0:	8e3f9a6c 	lw	ra,-26004(s1)
67009cd4:	1000ffe3 	b	67009c64 <_menu_init+0x420>
67009cd8:	8e259a6c 	lw	a1,-26004(s1)
67009cdc:	3c076702 	lui	a3,0x6702
67009ce0:	8ce29a68 	lw	v0,-26008(a3)
67009ce4:	8fe40010 	lw	a0,16(ra)
67009ce8:	afe20004 	sw	v0,4(ra)
67009cec:	afe20000 	sw	v0,0(ra)
67009cf0:	0dc037ac 	jal	6700deb0 <sty_get_string>
67009cf4:	aeb29a60 	sw	s2,-26016(s5)
67009cf8:	1040fff6 	beqz	v0,67009cd4 <_menu_init+0x490>
67009cfc:	3c066702 	lui	a2,0x6702
67009d00:	24c499dc 	addiu	a0,a2,-26148
67009d04:	00402821 	move	a1,v0
67009d08:	0dc04632 	jal	670118c8 <strncpy>
67009d0c:	24060080 	li	a2,128
67009d10:	1000ffd4 	b	67009c64 <_menu_init+0x420>
67009d14:	8e259a6c 	lw	a1,-26004(s1)
67009d18:	02002021 	move	a0,s0
67009d1c:	0dc04647 	jal	6701191c <strrchr>
67009d20:	24050032 	li	a1,50
67009d24:	10400007 	beqz	v0,67009d44 <_menu_init+0x500>
67009d28:	8ef89a6c 	lw	t8,-26004(s7)
67009d2c:	8eee9a6c 	lw	t6,-26004(s7)
67009d30:	96cf000c 	lhu	t7,12(s6)
67009d34:	01c02821 	move	a1,t6
67009d38:	ae0f0080 	sw	t7,128(s0)
67009d3c:	1000ffc6 	b	67009c58 <_menu_init+0x414>
67009d40:	adcf0010 	sw	t7,16(t6)
67009d44:	96d90014 	lhu	t9,20(s6)
67009d48:	03002821 	move	a1,t8
67009d4c:	ae190080 	sw	t9,128(s0)
67009d50:	1000ffc1 	b	67009c58 <_menu_init+0x414>
67009d54:	af190010 	sw	t9,16(t8)
67009d58:	0dc042c8 	jal	67010b20 <__errno>
67009d5c:	24100153 	li	s0,339
67009d60:	0dc042bf 	jal	67010afc <getpid>
67009d64:	00408821 	move	s1,v0
67009d68:	00403021 	move	a2,v0
67009d6c:	8e250000 	lw	a1,0(s1)
67009d70:	3c026701 	lui	v0,0x6701
67009d74:	3c046701 	lui	a0,0x6701
67009d78:	3c076701 	lui	a3,0x6701
67009d7c:	245f25e8 	addiu	ra,v0,9704
67009d80:	24843964 	addiu	a0,a0,14692
67009d84:	afb00010 	sw	s0,16(sp)
67009d88:	afbf0014 	sw	ra,20(sp)
67009d8c:	0dc047e8 	jal	67011fa0 <printf>
67009d90:	24e73ca4 	addiu	a3,a3,15524
67009d94:	1000ff93 	b	67009be4 <_menu_init+0x3a0>
67009d98:	00001021 	move	v0,zero

67009d9c <setting_list_menu_theme_get_cur_selected_text>:
67009d9c:	27bdffe8 	addiu	sp,sp,-24
67009da0:	afbf0010 	sw	ra,16(sp)
67009da4:	3c026702 	lui	v0,0x6702
67009da8:	8c439a5c 	lw	v1,-26020(v0)
67009dac:	1460000a 	bnez	v1,67009dd8 <setting_list_menu_theme_get_cur_selected_text+0x3c>
67009db0:	00000000 	nop
67009db4:	0dc02611 	jal	67009844 <_menu_init>
67009db8:	00000000 	nop
67009dbc:	0dc0258b 	jal	6700962c <_menu_deinit>
67009dc0:	00000000 	nop
67009dc4:	3c046702 	lui	a0,0x6702
67009dc8:	8fbf0010 	lw	ra,16(sp)
67009dcc:	248299dc 	addiu	v0,a0,-26148
67009dd0:	03e00008 	jr	ra
67009dd4:	27bd0018 	addiu	sp,sp,24
67009dd8:	0dc0258b 	jal	6700962c <_menu_deinit>
67009ddc:	00000000 	nop
67009de0:	0dc02611 	jal	67009844 <_menu_init>
67009de4:	00000000 	nop
67009de8:	0dc0258b 	jal	6700962c <_menu_deinit>
67009dec:	00000000 	nop
67009df0:	3c046702 	lui	a0,0x6702
67009df4:	8fbf0010 	lw	ra,16(sp)
67009df8:	248299dc 	addiu	v0,a0,-26148
67009dfc:	03e00008 	jr	ra
67009e00:	27bd0018 	addiu	sp,sp,24

67009e04 <setting_list_menu_theme_enter>:
67009e04:	27bdffc8 	addiu	sp,sp,-56
67009e08:	afb3002c 	sw	s3,44(sp)
67009e0c:	afb20028 	sw	s2,40(sp)
67009e10:	afb10024 	sw	s1,36(sp)
67009e14:	afb00020 	sw	s0,32(sp)
67009e18:	afbf0030 	sw	ra,48(sp)
67009e1c:	00808021 	move	s0,a0
67009e20:	00a09821 	move	s3,a1
67009e24:	afa00018 	sw	zero,24(sp)
67009e28:	0dc02611 	jal	67009844 <_menu_init>
67009e2c:	afa0001c 	sw	zero,28(sp)
67009e30:	3c116702 	lui	s1,0x6702
67009e34:	3c126701 	lui	s2,0x6701
67009e38:	1040001d 	beqz	v0,67009eb0 <setting_list_menu_theme_enter+0xac>
67009e3c:	02002021 	move	a0,s0
67009e40:	0dc0369a 	jal	6700da68 <menuview_set_menu>
67009e44:	8e259a5c 	lw	a1,-26020(s1)
67009e48:	02002021 	move	a0,s0
67009e4c:	0dc0368e 	jal	6700da38 <menuview_load_style>
67009e50:	24050005 	li	a1,5
67009e54:	8e4972c0 	lw	t1,29376(s2)
67009e58:	2406ffff 	li	a2,-1
67009e5c:	02002021 	move	a0,s0
67009e60:	1126000c 	beq	t1,a2,67009e94 <setting_list_menu_theme_enter+0x90>
67009e64:	27a50018 	addiu	a1,sp,24
67009e68:	02002021 	move	a0,s0
67009e6c:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
67009e70:	02602821 	move	a1,s3
67009e74:	8e229a5c 	lw	v0,-26020(s1)
67009e78:	8fbf0030 	lw	ra,48(sp)
67009e7c:	8fb3002c 	lw	s3,44(sp)
67009e80:	8fb20028 	lw	s2,40(sp)
67009e84:	8fb10024 	lw	s1,36(sp)
67009e88:	8fb00020 	lw	s0,32(sp)
67009e8c:	03e00008 	jr	ra
67009e90:	27bd0038 	addiu	sp,sp,56
67009e94:	3c0b6701 	lui	t3,0x6701
67009e98:	256a962c 	addiu	t2,t3,-27092
67009e9c:	afaa0018 	sw	t2,24(sp)
67009ea0:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
67009ea4:	afa0001c 	sw	zero,28(sp)
67009ea8:	1000ffef 	b	67009e68 <setting_list_menu_theme_enter+0x64>
67009eac:	ae4272c0 	sw	v0,29376(s2)
67009eb0:	0dc042c8 	jal	67010b20 <__errno>
67009eb4:	00000000 	nop
67009eb8:	0dc042bf 	jal	67010afc <getpid>
67009ebc:	00408021 	move	s0,v0
67009ec0:	8e050000 	lw	a1,0(s0)
67009ec4:	3c036701 	lui	v1,0x6701
67009ec8:	3c046701 	lui	a0,0x6701
67009ecc:	3c076701 	lui	a3,0x6701
67009ed0:	00403021 	move	a2,v0
67009ed4:	2408004f 	li	t0,79
67009ed8:	246225f8 	addiu	v0,v1,9720
67009edc:	24842cf8 	addiu	a0,a0,11512
67009ee0:	24e73ca4 	addiu	a3,a3,15524
67009ee4:	afa80010 	sw	t0,16(sp)
67009ee8:	0dc047e8 	jal	67011fa0 <printf>
67009eec:	afa20014 	sw	v0,20(sp)
67009ef0:	8fbf0030 	lw	ra,48(sp)
67009ef4:	8fb3002c 	lw	s3,44(sp)
67009ef8:	8fb20028 	lw	s2,40(sp)
67009efc:	8fb10024 	lw	s1,36(sp)
67009f00:	8fb00020 	lw	s0,32(sp)
67009f04:	00001021 	move	v0,zero
67009f08:	03e00008 	jr	ra
67009f0c:	27bd0038 	addiu	sp,sp,56

67009f10 <_menu_init>:
67009f10:	27bdfeb0 	addiu	sp,sp,-336
67009f14:	afb5013c 	sw	s5,316(sp)
67009f18:	27b50018 	addiu	s5,sp,24
67009f1c:	afbe0148 	sw	s8,328(sp)
67009f20:	02a02021 	move	a0,s5
67009f24:	00002821 	move	a1,zero
67009f28:	24060104 	li	a2,260
67009f2c:	3c1e6702 	lui	s8,0x6702
67009f30:	afbf014c 	sw	ra,332(sp)
67009f34:	afb70144 	sw	s7,324(sp)
67009f38:	afb60140 	sw	s6,320(sp)
67009f3c:	afb40138 	sw	s4,312(sp)
67009f40:	afb30134 	sw	s3,308(sp)
67009f44:	afb20130 	sw	s2,304(sp)
67009f48:	afb1012c 	sw	s1,300(sp)
67009f4c:	0dc04748 	jal	67011d20 <memset>
67009f50:	afb00128 	sw	s0,296(sp)
67009f54:	8fc39af0 	lw	v1,-25872(s8)
67009f58:	1060000d 	beqz	v1,67009f90 <_menu_init+0x80>
67009f5c:	8fbf014c 	lw	ra,332(sp)
67009f60:	8fbe0148 	lw	s8,328(sp)
67009f64:	8fb70144 	lw	s7,324(sp)
67009f68:	8fb60140 	lw	s6,320(sp)
67009f6c:	8fb5013c 	lw	s5,316(sp)
67009f70:	8fb40138 	lw	s4,312(sp)
67009f74:	8fb30134 	lw	s3,308(sp)
67009f78:	8fb20130 	lw	s2,304(sp)
67009f7c:	8fb1012c 	lw	s1,300(sp)
67009f80:	8fb00128 	lw	s0,296(sp)
67009f84:	24020001 	li	v0,1
67009f88:	03e00008 	jr	ra
67009f8c:	27bd0150 	addiu	sp,sp,336
67009f90:	0dc037a3 	jal	6700de8c <sty_get_app_scene>
67009f94:	00000000 	nop
67009f98:	10400084 	beqz	v0,6700a1ac <_menu_init+0x29c>
67009f9c:	00000000 	nop
67009fa0:	3c0510c5 	lui	a1,0x10c5
67009fa4:	00402021 	move	a0,v0
67009fa8:	0dc036fc 	jal	6700dbf0 <get_scene_child>
67009fac:	34a5ea35 	ori	a1,a1,0xea35
67009fb0:	1040008a 	beqz	v0,6700a1dc <_menu_init+0x2cc>
67009fb4:	0040a021 	move	s4,v0
67009fb8:	3c0a6701 	lui	t2,0x6701
67009fbc:	25505744 	addiu	s0,t2,22340
67009fc0:	02002021 	move	a0,s0
67009fc4:	0dc00008 	jal	67000020 <setting_cfg_init>
67009fc8:	24050004 	li	a1,4
67009fcc:	02002021 	move	a0,s0
67009fd0:	0dc000ee 	jal	670003b8 <setting_cfg_read_all>
67009fd4:	24050004 	li	a1,4
67009fd8:	8e080048 	lw	t0,72(s0)
67009fdc:	3c096701 	lui	t1,0x6701
67009fe0:	15000002 	bnez	t0,67009fec <_menu_init+0xdc>
67009fe4:	25317404 	addiu	s1,t1,29700
67009fe8:	ae200038 	sw	zero,56(s1)
67009fec:	8e0b0098 	lw	t3,152(s0)
67009ff0:	51600001 	beqzl	t3,67009ff8 <_menu_init+0xe8>
67009ff4:	ae200058 	sw	zero,88(s1)
67009ff8:	8e0c00e8 	lw	t4,232(s0)
67009ffc:	51800001 	beqzl	t4,6700a004 <_menu_init+0xf4>
6700a000:	ae200078 	sw	zero,120(s1)
6700a004:	8e0d0138 	lw	t5,312(s0)
6700a008:	51a00001 	beqzl	t5,6700a010 <_menu_init+0x100>
6700a00c:	ae200098 	sw	zero,152(s1)
6700a010:	02002021 	move	a0,s0
6700a014:	0dc0005c 	jal	67000170 <setting_cfg_deinit>
6700a018:	24050003 	li	a1,3
6700a01c:	02802021 	move	a0,s4
6700a020:	02202821 	move	a1,s1
6700a024:	02a03021 	move	a2,s5
6700a028:	0dc02cb0 	jal	6700b2c0 <menu_load_item_resource>
6700a02c:	24070005 	li	a3,5
6700a030:	3c0e6701 	lui	t6,0x6701
6700a034:	afa20120 	sw	v0,288(sp)
6700a038:	25d35ec4 	addiu	s3,t6,24260
6700a03c:	3c176702 	lui	s7,0x6702
6700a040:	3c126702 	lui	s2,0x6702
6700a044:	24160001 	li	s6,1
6700a048:	24100004 	li	s0,4
6700a04c:	8e250014 	lw	a1,20(s1)
6700a050:	8e640364 	lw	a0,868(s3)
6700a054:	0dc04614 	jal	67011850 <strcmp>
6700a058:	2610ffff 	addiu	s0,s0,-1
6700a05c:	14400005 	bnez	v0,6700a074 <_menu_init+0x164>
6700a060:	8e4f9af8 	lw	t7,-25864(s2)
6700a064:	8e38001c 	lw	t8,28(s1)
6700a068:	aef89afc 	sw	t8,-25860(s7)
6700a06c:	02d8780b 	movn	t7,s6,t8
6700a070:	ae4f9af8 	sw	t7,-25864(s2)
6700a074:	0601fff5 	bgez	s0,6700a04c <_menu_init+0x13c>
6700a078:	26310020 	addiu	s1,s1,32
6700a07c:	3c1216fc 	lui	s2,0x16fc
6700a080:	02802021 	move	a0,s4
6700a084:	0dc03700 	jal	6700dc00 <get_resgroup_child>
6700a088:	36457b2f 	ori	a1,s2,0x7b2f
6700a08c:	10400062 	beqz	v0,6700a218 <_menu_init+0x308>
6700a090:	3c136702 	lui	s3,0x6702
6700a094:	90590013 	lbu	t9,19(v0)
6700a098:	90540012 	lbu	s4,18(v0)
6700a09c:	0019b200 	sll	s6,t9,0x8
6700a0a0:	02d42825 	or	a1,s6,s4
6700a0a4:	ae659af4 	sw	a1,-25868(s3)
6700a0a8:	8ef09afc 	lw	s0,-25860(s7)
6700a0ac:	24040034 	li	a0,52
6700a0b0:	72043802 	mul	a3,s0,a0
6700a0b4:	00f51821 	addu	v1,a3,s5
6700a0b8:	8c640010 	lw	a0,16(v1)
6700a0bc:	ac650004 	sw	a1,4(v1)
6700a0c0:	0dc037ac 	jal	6700deb0 <sty_get_string>
6700a0c4:	ac650000 	sw	a1,0(v1)
6700a0c8:	10400005 	beqz	v0,6700a0e0 <_menu_init+0x1d0>
6700a0cc:	00408021 	move	s0,v0
6700a0d0:	0dc0462a 	jal	670118a8 <strlen>
6700a0d4:	00402021 	move	a0,v0
6700a0d8:	5440004c 	bnezl	v0,6700a20c <_menu_init+0x2fc>
6700a0dc:	3c156702 	lui	s5,0x6702
6700a0e0:	8ee89afc 	lw	t0,-25860(s7)
6700a0e4:	24110034 	li	s1,52
6700a0e8:	71112802 	mul	a1,t0,s1
6700a0ec:	3c026702 	lui	v0,0x6702
6700a0f0:	00b53021 	addu	a2,a1,s5
6700a0f4:	8cc5001c 	lw	a1,28(a2)
6700a0f8:	24449a70 	addiu	a0,v0,-26000
6700a0fc:	0dc04632 	jal	670118c8 <strncpy>
6700a100:	24060080 	li	a2,128
6700a104:	0dc03664 	jal	6700d990 <menu_create>
6700a108:	00000000 	nop
6700a10c:	1440001d 	bnez	v0,6700a184 <_menu_init+0x274>
6700a110:	afc29af0 	sw	v0,-25872(s8)
6700a114:	0dc042c8 	jal	67010b20 <__errno>
6700a118:	3c1e6701 	lui	s8,0x6701
6700a11c:	0dc042bf 	jal	67010afc <getpid>
6700a120:	00409021 	move	s2,v0
6700a124:	3c176701 	lui	s7,0x6701
6700a128:	8e450000 	lw	a1,0(s2)
6700a12c:	27c42c64 	addiu	a0,s8,11364
6700a130:	00403021 	move	a2,v0
6700a134:	26e73d28 	addiu	a3,s7,15656
6700a138:	240300d8 	li	v1,216
6700a13c:	3c0a6701 	lui	t2,0x6701
6700a140:	25492618 	addiu	t1,t2,9752
6700a144:	afa30010 	sw	v1,16(sp)
6700a148:	0dc047e8 	jal	67011fa0 <printf>
6700a14c:	afa90014 	sw	t1,20(sp)
6700a150:	8fbf014c 	lw	ra,332(sp)
6700a154:	8fbe0148 	lw	s8,328(sp)
6700a158:	8fb70144 	lw	s7,324(sp)
6700a15c:	8fb60140 	lw	s6,320(sp)
6700a160:	8fb5013c 	lw	s5,316(sp)
6700a164:	8fb40138 	lw	s4,312(sp)
6700a168:	8fb30134 	lw	s3,308(sp)
6700a16c:	8fb20130 	lw	s2,304(sp)
6700a170:	8fb1012c 	lw	s1,300(sp)
6700a174:	8fb00128 	lw	s0,296(sp)
6700a178:	00001021 	move	v0,zero
6700a17c:	03e00008 	jr	ra
6700a180:	27bd0150 	addiu	sp,sp,336
6700a184:	8fa60120 	lw	a2,288(sp)
6700a188:	27a50018 	addiu	a1,sp,24
6700a18c:	0dc0367f 	jal	6700d9fc <menu_append_items>
6700a190:	00402021 	move	a0,v0
6700a194:	3c0b6702 	lui	t3,0x6702
6700a198:	8d649af0 	lw	a0,-25872(t3)
6700a19c:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
6700a1a0:	8ee59afc 	lw	a1,-25860(s7)
6700a1a4:	1000ff6e 	b	67009f60 <_menu_init+0x50>
6700a1a8:	8fbf014c 	lw	ra,332(sp)
6700a1ac:	0dc042c8 	jal	67010b20 <__errno>
6700a1b0:	00000000 	nop
6700a1b4:	0dc042bf 	jal	67010afc <getpid>
6700a1b8:	00408021 	move	s0,v0
6700a1bc:	3c046701 	lui	a0,0x6701
6700a1c0:	3c076701 	lui	a3,0x6701
6700a1c4:	8e050000 	lw	a1,0(s0)
6700a1c8:	24842cbc 	addiu	a0,a0,11452
6700a1cc:	00403021 	move	a2,v0
6700a1d0:	24e73d28 	addiu	a3,a3,15656
6700a1d4:	1000ffd9 	b	6700a13c <_menu_init+0x22c>
6700a1d8:	2403008a 	li	v1,138
6700a1dc:	0dc042c8 	jal	67010b20 <__errno>
6700a1e0:	00000000 	nop
6700a1e4:	0dc042bf 	jal	67010afc <getpid>
6700a1e8:	00408821 	move	s1,v0
6700a1ec:	3c066701 	lui	a2,0x6701
6700a1f0:	24c43d44 	addiu	a0,a2,15684
6700a1f4:	8e250000 	lw	a1,0(s1)
6700a1f8:	00403021 	move	a2,v0
6700a1fc:	3c026701 	lui	v0,0x6701
6700a200:	24473d28 	addiu	a3,v0,15656
6700a204:	1000ffcd 	b	6700a13c <_menu_init+0x22c>
6700a208:	24030092 	li	v1,146
6700a20c:	26a49a70 	addiu	a0,s5,-26000
6700a210:	1000ffba 	b	6700a0fc <_menu_init+0x1ec>
6700a214:	02002821 	move	a1,s0
6700a218:	3c1f6702 	lui	ra,0x6702
6700a21c:	1000ffa2 	b	6700a0a8 <_menu_init+0x198>
6700a220:	8fe59af4 	lw	a1,-25868(ra)

6700a224 <setting_list_menu_tvout_enter>:
6700a224:	27bdffc8 	addiu	sp,sp,-56
6700a228:	afb3002c 	sw	s3,44(sp)
6700a22c:	afb20028 	sw	s2,40(sp)
6700a230:	afb10024 	sw	s1,36(sp)
6700a234:	afb00020 	sw	s0,32(sp)
6700a238:	afbf0030 	sw	ra,48(sp)
6700a23c:	00808021 	move	s0,a0
6700a240:	00a09821 	move	s3,a1
6700a244:	afa00018 	sw	zero,24(sp)
6700a248:	0dc027c4 	jal	67009f10 <_menu_init>
6700a24c:	afa0001c 	sw	zero,28(sp)
6700a250:	3c116702 	lui	s1,0x6702
6700a254:	3c126701 	lui	s2,0x6701
6700a258:	1040001d 	beqz	v0,6700a2d0 <setting_list_menu_tvout_enter+0xac>
6700a25c:	02002021 	move	a0,s0
6700a260:	0dc0369a 	jal	6700da68 <menuview_set_menu>
6700a264:	8e259af0 	lw	a1,-25872(s1)
6700a268:	02002021 	move	a0,s0
6700a26c:	0dc0368e 	jal	6700da38 <menuview_load_style>
6700a270:	24050005 	li	a1,5
6700a274:	8e4974a4 	lw	t1,29860(s2)
6700a278:	2406ffff 	li	a2,-1
6700a27c:	02002021 	move	a0,s0
6700a280:	1126000c 	beq	t1,a2,6700a2b4 <setting_list_menu_tvout_enter+0x90>
6700a284:	27a50018 	addiu	a1,sp,24
6700a288:	02002021 	move	a0,s0
6700a28c:	0dc02c30 	jal	6700b0c0 <setting_list_widget_menu_show_fusion>
6700a290:	02602821 	move	a1,s3
6700a294:	8e229af0 	lw	v0,-25872(s1)
6700a298:	8fbf0030 	lw	ra,48(sp)
6700a29c:	8fb3002c 	lw	s3,44(sp)
6700a2a0:	8fb20028 	lw	s2,40(sp)
6700a2a4:	8fb10024 	lw	s1,36(sp)
6700a2a8:	8fb00020 	lw	s0,32(sp)
6700a2ac:	03e00008 	jr	ra
6700a2b0:	27bd0038 	addiu	sp,sp,56
6700a2b4:	3c0b6701 	lui	t3,0x6701
6700a2b8:	256aa330 	addiu	t2,t3,-23760
6700a2bc:	afaa0018 	sw	t2,24(sp)
6700a2c0:	0dc02bd8 	jal	6700af60 <setting_list_widget_menu_register_sub_menu>
6700a2c4:	afa0001c 	sw	zero,28(sp)
6700a2c8:	1000ffef 	b	6700a288 <setting_list_menu_tvout_enter+0x64>
6700a2cc:	ae4274a4 	sw	v0,29860(s2)
6700a2d0:	0dc042c8 	jal	67010b20 <__errno>
6700a2d4:	00000000 	nop
6700a2d8:	0dc042bf 	jal	67010afc <getpid>
6700a2dc:	00408021 	move	s0,v0
6700a2e0:	8e050000 	lw	a1,0(s0)
6700a2e4:	3c036701 	lui	v1,0x6701
6700a2e8:	3c046701 	lui	a0,0x6701
6700a2ec:	3c076701 	lui	a3,0x6701
6700a2f0:	00403021 	move	a2,v0
6700a2f4:	24080052 	li	t0,82
6700a2f8:	24622624 	addiu	v0,v1,9764
6700a2fc:	24842cf8 	addiu	a0,a0,11512
6700a300:	24e73d28 	addiu	a3,a3,15656
6700a304:	afa80010 	sw	t0,16(sp)
6700a308:	0dc047e8 	jal	67011fa0 <printf>
6700a30c:	afa20014 	sw	v0,20(sp)
6700a310:	8fbf0030 	lw	ra,48(sp)
6700a314:	8fb3002c 	lw	s3,44(sp)
6700a318:	8fb20028 	lw	s2,40(sp)
6700a31c:	8fb10024 	lw	s1,36(sp)
6700a320:	8fb00020 	lw	s0,32(sp)
6700a324:	00001021 	move	v0,zero
6700a328:	03e00008 	jr	ra
6700a32c:	27bd0038 	addiu	sp,sp,56

6700a330 <_menu_deinit>:
6700a330:	27bdffe0 	addiu	sp,sp,-32
6700a334:	afb20018 	sw	s2,24(sp)
6700a338:	afb10014 	sw	s1,20(sp)
6700a33c:	afb00010 	sw	s0,16(sp)
6700a340:	afbf001c 	sw	ra,28(sp)
6700a344:	3c106702 	lui	s0,0x6702
6700a348:	8e029af0 	lw	v0,-25872(s0)
6700a34c:	3c126701 	lui	s2,0x6701
6700a350:	2411ffff 	li	s1,-1
6700a354:	00402021 	move	a0,v0
6700a358:	14400008 	bnez	v0,6700a37c <_menu_deinit+0x4c>
6700a35c:	00001821 	move	v1,zero
6700a360:	8fbf001c 	lw	ra,28(sp)
6700a364:	8fb20018 	lw	s2,24(sp)
6700a368:	8fb10014 	lw	s1,20(sp)
6700a36c:	8fb00010 	lw	s0,16(sp)
6700a370:	00601021 	move	v0,v1
6700a374:	03e00008 	jr	ra
6700a378:	27bd0020 	addiu	sp,sp,32
6700a37c:	0dc03667 	jal	6700d99c <menu_delete>
6700a380:	00000000 	nop
6700a384:	8e4374a4 	lw	v1,29860(s2)
6700a388:	ae009af0 	sw	zero,-25872(s0)
6700a38c:	10710004 	beq	v1,s1,6700a3a0 <_menu_deinit+0x70>
6700a390:	00602021 	move	a0,v1
6700a394:	0dc02c0c 	jal	6700b030 <setting_list_widget_menu_unregister_sub_menu>
6700a398:	00000000 	nop
6700a39c:	ae5174a4 	sw	s1,29860(s2)
6700a3a0:	24030001 	li	v1,1
6700a3a4:	8fbf001c 	lw	ra,28(sp)
6700a3a8:	8fb20018 	lw	s2,24(sp)
6700a3ac:	8fb10014 	lw	s1,20(sp)
6700a3b0:	8fb00010 	lw	s0,16(sp)
6700a3b4:	00601021 	move	v0,v1
6700a3b8:	03e00008 	jr	ra
6700a3bc:	27bd0020 	addiu	sp,sp,32

6700a3c0 <setting_list_menu_tvout_get_cur_selected_text>:
6700a3c0:	27bdffe8 	addiu	sp,sp,-24
6700a3c4:	afbf0010 	sw	ra,16(sp)
6700a3c8:	3c026702 	lui	v0,0x6702
6700a3cc:	8c439af0 	lw	v1,-25872(v0)
6700a3d0:	1460000a 	bnez	v1,6700a3fc <setting_list_menu_tvout_get_cur_selected_text+0x3c>
6700a3d4:	00000000 	nop
6700a3d8:	0dc027c4 	jal	67009f10 <_menu_init>
6700a3dc:	00000000 	nop
6700a3e0:	0dc028cc 	jal	6700a330 <_menu_deinit>
6700a3e4:	00000000 	nop
6700a3e8:	3c046702 	lui	a0,0x6702
6700a3ec:	8fbf0010 	lw	ra,16(sp)
6700a3f0:	24829a70 	addiu	v0,a0,-26000
6700a3f4:	03e00008 	jr	ra
6700a3f8:	27bd0018 	addiu	sp,sp,24
6700a3fc:	0dc028cc 	jal	6700a330 <_menu_deinit>
6700a400:	00000000 	nop
6700a404:	0dc027c4 	jal	67009f10 <_menu_init>
6700a408:	00000000 	nop
6700a40c:	0dc028cc 	jal	6700a330 <_menu_deinit>
6700a410:	00000000 	nop
6700a414:	3c046702 	lui	a0,0x6702
6700a418:	8fbf0010 	lw	ra,16(sp)
6700a41c:	24829a70 	addiu	v0,a0,-26000
6700a420:	03e00008 	jr	ra
6700a424:	27bd0018 	addiu	sp,sp,24

6700a428 <_menu_return>:
6700a428:	27bdffe8 	addiu	sp,sp,-24
6700a42c:	afb00010 	sw	s0,16(sp)
6700a430:	afbf0014 	sw	ra,20(sp)
6700a434:	0dc028cc 	jal	6700a330 <_menu_deinit>
6700a438:	00808021 	move	s0,a0
6700a43c:	02002021 	move	a0,s0
6700a440:	8fbf0014 	lw	ra,20(sp)
6700a444:	8fb00010 	lw	s0,16(sp)
6700a448:	24050001 	li	a1,1
6700a44c:	09c01e47 	j	6700791c <setting_list_menu_main_enter>
6700a450:	27bd0018 	addiu	sp,sp,24

6700a454 <_off_cb>:
6700a454:	27bdfbc0 	addiu	sp,sp,-1088
6700a458:	afb20428 	sw	s2,1064(sp)
6700a45c:	27b20010 	addiu	s2,sp,16
6700a460:	afb40430 	sw	s4,1072(sp)
6700a464:	afb00420 	sw	s0,1056(sp)
6700a468:	0080a021 	move	s4,a0
6700a46c:	00a08021 	move	s0,a1
6700a470:	02402021 	move	a0,s2
6700a474:	00002821 	move	a1,zero
6700a478:	24060408 	li	a2,1032
6700a47c:	afbf043c 	sw	ra,1084(sp)
6700a480:	afb60438 	sw	s6,1080(sp)
6700a484:	afb50434 	sw	s5,1076(sp)
6700a488:	afb3042c 	sw	s3,1068(sp)
6700a48c:	0dc04748 	jal	67011d20 <memset>
6700a490:	afb10424 	sw	s1,1060(sp)
6700a494:	24030002 	li	v1,2
6700a498:	1203000d 	beq	s0,v1,6700a4d0 <_off_cb+0x7c>
6700a49c:	24020003 	li	v0,3
6700a4a0:	1202004a 	beq	s0,v0,6700a5cc <_off_cb+0x178>
6700a4a4:	00000000 	nop
6700a4a8:	8fbf043c 	lw	ra,1084(sp)
6700a4ac:	8fb60438 	lw	s6,1080(sp)
6700a4b0:	8fb50434 	lw	s5,1076(sp)
6700a4b4:	8fb40430 	lw	s4,1072(sp)
6700a4b8:	8fb3042c 	lw	s3,1068(sp)
6700a4bc:	8fb20428 	lw	s2,1064(sp)
6700a4c0:	8fb10424 	lw	s1,1060(sp)
6700a4c4:	8fb00420 	lw	s0,1056(sp)
6700a4c8:	03e00008 	jr	ra
6700a4cc:	27bd0440 	addiu	sp,sp,1088
6700a4d0:	0dc0369d 	jal	6700da74 <menuview_get_menu>
6700a4d4:	02802021 	move	a0,s4
6700a4d8:	3c166702 	lui	s6,0x6702
6700a4dc:	8c450004 	lw	a1,4(v0)
6700a4e0:	8ec49afc 	lw	a0,-25860(s6)
6700a4e4:	10a4fff0 	beq	a1,a0,6700a4a8 <_off_cb+0x54>
6700a4e8:	00409821 	move	s3,v0
6700a4ec:	0dc03673 	jal	6700d9cc <menu_get_cur_item>
6700a4f0:	00402021 	move	a0,v0
6700a4f4:	1040ffec 	beqz	v0,6700a4a8 <_off_cb+0x54>
6700a4f8:	0040a821 	move	s5,v0
6700a4fc:	3c0a6701 	lui	t2,0x6701
6700a500:	25505ec4 	addiu	s0,t2,24260
6700a504:	3c096701 	lui	t1,0x6701
6700a508:	8e040364 	lw	a0,868(s0)
6700a50c:	0dc0461f 	jal	6701187c <strcpy>
6700a510:	25252d7c 	addiu	a1,t1,11644
6700a514:	3c086701 	lui	t0,0x6701
6700a518:	24070001 	li	a3,1
6700a51c:	250461e4 	addiu	a0,t0,25060
6700a520:	0dc0011e 	jal	67000478 <setting_cfg_write>
6700a524:	ae07036c 	sw	a3,876(s0)
6700a528:	27b10418 	addiu	s1,sp,1048
6700a52c:	8e050364 	lw	a1,868(s0)
6700a530:	24060403 	li	a2,1027
6700a534:	02202021 	move	a0,s1
6700a538:	0dc03752 	jal	6700dd48 <sys_string_to_displayer>
6700a53c:	afa60010 	sw	a2,16(sp)
6700a540:	02202821 	move	a1,s1
6700a544:	24060008 	li	a2,8
6700a548:	0dc046c8 	jal	67011b20 <memcpy>
6700a54c:	27a40014 	addiu	a0,sp,20
6700a550:	0dc03770 	jal	6700ddc0 <broadcast_msg>
6700a554:	02402021 	move	a0,s2
6700a558:	8ec59afc 	lw	a1,-25860(s6)
6700a55c:	0dc03676 	jal	6700d9d8 <menu_get_item>
6700a560:	02602021 	move	a0,s3
6700a564:	10400003 	beqz	v0,6700a574 <_off_cb+0x120>
6700a568:	3c0d6702 	lui	t5,0x6702
6700a56c:	ac400004 	sw	zero,4(v0)
6700a570:	ac400000 	sw	zero,0(v0)
6700a574:	8dac9af4 	lw	t4,-25868(t5)
6700a578:	8e6b0004 	lw	t3,4(s3)
6700a57c:	8ea40010 	lw	a0,16(s5)
6700a580:	aeac0004 	sw	t4,4(s5)
6700a584:	aeac0000 	sw	t4,0(s5)
6700a588:	0dc037ac 	jal	6700deb0 <sty_get_string>
6700a58c:	aecb9afc 	sw	t3,-25860(s6)
6700a590:	10400005 	beqz	v0,6700a5a8 <_off_cb+0x154>
6700a594:	00408021 	move	s0,v0
6700a598:	0dc0462a 	jal	670118a8 <strlen>
6700a59c:	00402021 	move	a0,v0
6700a5a0:	14400016 	bnez	v0,6700a5fc <_off_cb+0x1a8>
6700a5a4:	3c0e6702 	lui	t6,0x6702
6700a5a8:	3c0f6702 	lui	t7,0x6702
6700a5ac:	8ea5001c 	lw	a1,28(s5)
6700a5b0:	25e49a70 	addiu	a0,t7,-26000
6700a5b4:	0dc04632 	jal	670118c8 <strncpy>
6700a5b8:	24060080 	li	a2,128
6700a5bc:	0dc03688 	jal	6700da20 <menuview_paint>
6700a5c0:	02802021 	move	a0,s4
6700a5c4:	1000ffb9 	b	6700a4ac <_off_cb+0x58>
6700a5c8:	8fbf043c 	lw	ra,1084(sp)
6700a5cc:	0dc0290a 	jal	6700a428 <_menu_return>
6700a5d0:	02802021 	move	a0,s4
6700a5d4:	8fbf043c 	lw	ra,1084(sp)
6700a5d8:	8fb60438 	lw	s6,1080(sp)
6700a5dc:	8fb50434 	lw	s5,1076(sp)
6700a5e0:	8fb40430 	lw	s4,1072(sp)
6700a5e4:	8fb3042c 	lw	s3,1068(sp)
6700a5e8:	8fb20428 	lw	s2,1064(sp)
6700a5ec:	8fb10424 	lw	s1,1060(sp)
6700a5f0:	8fb00420 	lw	s0,1056(sp)
6700a5f4:	03e00008 	jr	ra
6700a5f8:	27bd0440 	addiu	sp,sp,1088
6700a5fc:	25c49a70 	addiu	a0,t6,-26000
6700a600:	1000ffec 	b	6700a5b4 <_off_cb+0x160>
6700a604:	02002821 	move	a1,s0

6700a608 <_pal_cb>:
6700a608:	27bdfbc0 	addiu	sp,sp,-1088
6700a60c:	afb20428 	sw	s2,1064(sp)
6700a610:	27b20010 	addiu	s2,sp,16
6700a614:	afb40430 	sw	s4,1072(sp)
6700a618:	afb00420 	sw	s0,1056(sp)
6700a61c:	0080a021 	move	s4,a0
6700a620:	00a08021 	move	s0,a1
6700a624:	02402021 	move	a0,s2
6700a628:	00002821 	move	a1,zero
6700a62c:	24060408 	li	a2,1032
6700a630:	afbf043c 	sw	ra,1084(sp)
6700a634:	afb60438 	sw	s6,1080(sp)
6700a638:	afb50434 	sw	s5,1076(sp)
6700a63c:	afb3042c 	sw	s3,1068(sp)
6700a640:	0dc04748 	jal	67011d20 <memset>
6700a644:	afb10424 	sw	s1,1060(sp)
6700a648:	24030002 	li	v1,2
6700a64c:	1203000d 	beq	s0,v1,6700a684 <_pal_cb+0x7c>
6700a650:	24020003 	li	v0,3
6700a654:	1202004a 	beq	s0,v0,6700a780 <_pal_cb+0x178>
6700a658:	00000000 	nop
6700a65c:	8fbf043c 	lw	ra,1084(sp)
6700a660:	8fb60438 	lw	s6,1080(sp)
6700a664:	8fb50434 	lw	s5,1076(sp)
6700a668:	8fb40430 	lw	s4,1072(sp)
6700a66c:	8fb3042c 	lw	s3,1068(sp)
6700a670:	8fb20428 	lw	s2,1064(sp)
6700a674:	8fb10424 	lw	s1,1060(sp)
6700a678:	8fb00420 	lw	s0,1056(sp)
6700a67c:	03e00008 	jr	ra
6700a680:	27bd0440 	addiu	sp,sp,1088
6700a684:	0dc0369d 	jal	6700da74 <menuview_get_menu>
6700a688:	02802021 	move	a0,s4
6700a68c:	3c166702 	lui	s6,0x6702
6700a690:	8c450004 	lw	a1,4(v0)
6700a694:	8ec49afc 	lw	a0,-25860(s6)
6700a698:	10a4fff0 	beq	a1,a0,6700a65c <_pal_cb+0x54>
6700a69c:	00409821 	move	s3,v0
6700a6a0:	0dc03673 	jal	6700d9cc <menu_get_cur_item>
6700a6a4:	00402021 	move	a0,v0
6700a6a8:	1040ffec 	beqz	v0,6700a65c <_pal_cb+0x54>
6700a6ac:	0040a821 	move	s5,v0
6700a6b0:	3c0a6701 	lui	t2,0x6701
6700a6b4:	25505ec4 	addiu	s0,t2,24260
6700a6b8:	3c096701 	lui	t1,0x6701
6700a6bc:	8e040364 	lw	a0,868(s0)
6700a6c0:	0dc0461f 	jal	6701187c <strcpy>
6700a6c4:	25253d0c 	addiu	a1,t1,15628
6700a6c8:	3c086701 	lui	t0,0x6701
6700a6cc:	24070001 	li	a3,1
6700a6d0:	250461e4 	addiu	a0,t0,25060
6700a6d4:	0dc0011e 	jal	67000478 <setting_cfg_write>
6700a6d8:	ae07036c 	sw	a3,876(s0)
6700a6dc:	27b10418 	addiu	s1,sp,1048
6700a6e0:	8e050364 	lw	a1,868(s0)
6700a6e4:	24060403 	li	a2,1027
6700a6e8:	02202021 	move	a0,s1
6700a6ec:	0dc03752 	jal	6700dd48 <sys_string_to_displayer>
6700a6f0:	afa60010 	sw	a2,16(sp)
6700a6f4:	02202821 	move	a1,s1
6700a6f8:	24060008 	li	a2,8
6700a6fc:	0dc046c8 	jal	67011b20 <memcpy>
6700a700:	27a40014 	addiu	a0,sp,20
6700a704:	0dc03770 	jal	6700ddc0 <broadcast_msg>
6700a708:	02402021 	move	a0,s2
6700a70c:	8ec59afc 	lw	a1,-25860(s6)
6700a710:	0dc03676 	jal	6700d9d8 <menu_get_item>
6700a714:	02602021 	move	a0,s3
6700a718:	10400003 	beqz	v0,6700a728 <_pal_cb+0x120>
6700a71c:	3c0d6702 	lui	t5,0x6702
6700a720:	ac400004 	sw	zero,4(v0)
6700a724:	ac400000 	sw	zero,0(v0)
6700a728:	8dac9af4 	lw	t4,-25868(t5)
6700a72c:	8e6b0004 	lw	t3,4(s3)
6700a730:	8ea40010 	lw	a0,16(s5)
6700a734:	aeac0004 	sw	t4,4(s5)
6700a738:	aeac0000 	sw	t4,0(s5)
6700a73c:	0dc037ac 	jal	6700deb0 <sty_get_string>
6700a740:	aecb9afc 	sw	t3,-25860(s6)
6700a744:	10400005 	beqz	v0,6700a75c <_pal_cb+0x154>
6700a748:	00408021 	move	s0,v0
6700a74c:	0dc0462a 	jal	670118a8 <strlen>
6700a750:	00402021 	move	a0,v0
6700a754:	14400016 	bnez	v0,6700a7b0 <_pal_cb+0x1a8>
6700a758:	3c0e6702 	lui	t6,0x6702
6700a75c:	3c0f6702 	lui	t7,0x6702
6700a760:	8ea5001c 	lw	a1,28(s5)
6700a764:	25e49a70 	addiu	a0,t7,-26000
6700a768:	0dc04632 	jal	670118c8 <strncpy>
6700a76c:	24060080 	li	a2,128
6700a770:	0dc03688 	jal	6700da20 <menuview_paint>
6700a774:	02802021 	move	a0,s4
6700a778:	1000ffb9 	b	6700a660 <_pal_cb+0x58>
6700a77c:	8fbf043c 	lw	ra,1084(sp)
6700a780:	0dc0290a 	jal	6700a428 <_menu_return>
6700a784:	02802021 	move	a0,s4
6700a788:	8fbf043c 	lw	ra,1084(sp)
6700a78c:	8fb60438 	lw	s6,1080(sp)
6700a790:	8fb50434 	lw	s5,1076(sp)
6700a794:	8fb40430 	lw	s4,1072(sp)
6700a798:	8fb3042c 	lw	s3,1068(sp)
6700a79c:	8fb20428 	lw	s2,1064(sp)
6700a7a0:	8fb10424 	lw	s1,1060(sp)
6700a7a4:	8fb00420 	lw	s0,1056(sp)
6700a7a8:	03e00008 	jr	ra
6700a7ac:	27bd0440 	addiu	sp,sp,1088
6700a7b0:	25c49a70 	addiu	a0,t6,-26000
6700a7b4:	1000ffec 	b	6700a768 <_pal_cb+0x160>
6700a7b8:	02002821 	move	a1,s0

6700a7bc <_ntsc_cb>:
6700a7bc:	27bdfbc0 	addiu	sp,sp,-1088
6700a7c0:	afb20428 	sw	s2,1064(sp)
6700a7c4:	27b20010 	addiu	s2,sp,16
6700a7c8:	afb40430 	sw	s4,1072(sp)
6700a7cc:	afb00420 	sw	s0,1056(sp)
6700a7d0:	0080a021 	move	s4,a0
6700a7d4:	00a08021 	move	s0,a1
6700a7d8:	02402021 	move	a0,s2
6700a7dc:	00002821 	move	a1,zero
6700a7e0:	24060408 	li	a2,1032
6700a7e4:	afbf043c 	sw	ra,1084(sp)
6700a7e8:	afb60438 	sw	s6,1080(sp)
6700a7ec:	afb50434 	sw	s5,1076(sp)
6700a7f0:	afb3042c 	sw	s3,1068(sp)
6700a7f4:	0dc04748 	jal	67011d20 <memset>
6700a7f8:	afb10424 	sw	s1,1060(sp)
6700a7fc:	24030002 	li	v1,2
6700a800:	1203000d 	beq	s0,v1,6700a838 <_ntsc_cb+0x7c>
6700a804:	24020003 	li	v0,3
6700a808:	1202004a 	beq	s0,v0,6700a934 <_ntsc_cb+0x178>
6700a80c:	00000000 	nop
6700a810:	8fbf043c 	lw	ra,1084(sp)
6700a814:	8fb60438 	lw	s6,1080(sp)
6700a818:	8fb50434 	lw	s5,1076(sp)
6700a81c:	8fb40430 	lw	s4,1072(sp)
6700a820:	8fb3042c 	lw	s3,1068(sp)
6700a824:	8fb20428 	lw	s2,1064(sp)
6700a828:	8fb10424 	lw	s1,1060(sp)
6700a82c:	8fb00420 	lw	s0,1056(sp)
6700a830:	03e00008 	jr	ra
6700a834:	27bd0440 	addiu	sp,sp,1088
6700a838:	0dc0369d 	jal	6700da74 <menuview_get_menu>
6700a83c:	02802021 	move	a0,s4
6700a840:	3c166702 	lui	s6,0x6702
6700a844:	8c450004 	lw	a1,4(v0)
6700a848:	8ec49afc 	lw	a0,-25860(s6)
6700a84c:	10a4fff0 	beq	a1,a0,6700a810 <_ntsc_cb+0x54>
6700a850:	00409821 	move	s3,v0
6700a854:	0dc03673 	jal	6700d9cc <menu_get_cur_item>
6700a858:	00402021 	move	a0,v0
6700a85c:	1040ffec 	beqz	v0,6700a810 <_ntsc_cb+0x54>
6700a860:	0040a821 	move	s5,v0
6700a864:	3c0a6701 	lui	t2,0x6701
6700a868:	25505ec4 	addiu	s0,t2,24260
6700a86c:	3c096701 	lui	t1,0x6701
6700a870:	8e040364 	lw	a0,868(s0)
6700a874:	0dc0461f 	jal	6701187c <strcpy>
6700a878:	25253d10 	addiu	a1,t1,15632
6700a87c:	3c086701 	lui	t0,0x6701
6700a880:	24070001 	li	a3,1
6700a884:	250461e4 	addiu	a0,t0,25060
6700a888:	0dc0011e 	jal	67000478 <setting_cfg_write>
6700a88c:	ae07036c 	sw	a3,876(s0)
6700a890:	27b10418 	addiu	s1,sp,1048
6700a894:	8e050364 	lw	a1,868(s0)
6700a898:	24060403 	li	a2,1027
6700a89c:	02202021 	move	a0,s1
6700a8a0:	0dc03752 	jal	6700dd48 <sys_string_to_displayer>
6700a8a4:	afa60010 	sw	a2,16(sp)
6700a8a8:	02202821 	move	a1,s1
6700a8ac:	24060008 	li	a2,8
6700a8b0:	0dc046c8 	jal	67011b20 <memcpy>
6700a8b4:	27a40014 	addiu	a0,sp,20
6700a8b8:	0dc03770 	jal	6700ddc0 <broadcast_msg>
6700a8bc:	02402021 	move	a0,s2
6700a8c0:	8ec59afc 	lw	a1,-25860(s6)
6700a8c4:	0dc03676 	jal	6700d9d8 <menu_get_item>
6700a8c8:	02602021 	move	a0,s3
6700a8cc:	10400003 	beqz	v0,6700a8dc <_ntsc_cb+0x120>
6700a8d0:	3c0d6702 	lui	t5,0x6702
6700a8d4:	ac400004 	sw	zero,4(v0)
6700a8d8:	ac400000 	sw	zero,0(v0)
6700a8dc:	8dac9af4 	lw	t4,-25868(t5)
6700a8e0:	8e6b0004 	lw	t3,4(s3)
6700a8e4:	8ea40010 	lw	a0,16(s5)
6700a8e8:	aeac0004 	sw	t4,4(s5)
6700a8ec:	aeac0000 	sw	t4,0(s5)
6700a8f0:	0dc037ac 	jal	6700deb0 <sty_get_string>
6700a8f4:	aecb9afc 	sw	t3,-25860(s6)
6700a8f8:	10400005 	beqz	v0,6700a910 <_ntsc_cb+0x154>
6700a8fc:	00408021 	move	s0,v0
6700a900:	0dc0462a 	jal	670118a8 <strlen>
6700a904:	00402021 	move	a0,v0
6700a908:	14400016 	bnez	v0,6700a964 <_ntsc_cb+0x1a8>
6700a90c:	3c0e6702 	lui	t6,0x6702
6700a910:	3c0f6702 	lui	t7,0x6702
6700a914:	8ea5001c 	lw	a1,28(s5)
6700a918:	25e49a70 	addiu	a0,t7,-26000
6700a91c:	0dc04632 	jal	670118c8 <strncpy>
6700a920:	24060080 	li	a2,128
6700a924:	0dc03688 	jal	6700da20 <menuview_paint>
6700a928:	02802021 	move	a0,s4
6700a92c:	1000ffb9 	b	6700a814 <_ntsc_cb+0x58>
6700a930:	8fbf043c 	lw	ra,1084(sp)
6700a934:	0dc0290a 	jal	6700a428 <_menu_return>
6700a938:	02802021 	move	a0,s4
6700a93c:	8fbf043c 	lw	ra,1084(sp)
6700a940:	8fb60438 	lw	s6,1080(sp)
6700a944:	8fb50434 	lw	s5,1076(sp)
6700a948:	8fb40430 	lw	s4,1072(sp)
6700a94c:	8fb3042c 	lw	s3,1068(sp)
6700a950:	8fb20428 	lw	s2,1064(sp)
6700a954:	8fb10424 	lw	s1,1060(sp)
6700a958:	8fb00420 	lw	s0,1056(sp)
6700a95c:	03e00008 	jr	ra
6700a960:	27bd0440 	addiu	sp,sp,1088
6700a964:	25c49a70 	addiu	a0,t6,-26000
6700a968:	1000ffec 	b	6700a91c <_ntsc_cb+0x160>
6700a96c:	02002821 	move	a1,s0

6700a970 <_hdmi_cb>:
6700a970:	27bdfbc0 	addiu	sp,sp,-1088
6700a974:	afb20428 	sw	s2,1064(sp)
6700a978:	27b20010 	addiu	s2,sp,16
6700a97c:	afb40430 	sw	s4,1072(sp)
6700a980:	afb00420 	sw	s0,1056(sp)
6700a984:	0080a021 	move	s4,a0
6700a988:	00a08021 	move	s0,a1
6700a98c:	02402021 	move	a0,s2
6700a990:	00002821 	move	a1,zero
6700a994:	24060408 	li	a2,1032
6700a998:	afbf043c 	sw	ra,1084(sp)
6700a99c:	afb60438 	sw	s6,1080(sp)
6700a9a0:	afb50434 	sw	s5,1076(sp)
6700a9a4:	afb3042c 	sw	s3,1068(sp)
6700a9a8:	0dc04748 	jal	67011d20 <memset>
6700a9ac:	afb10424 	sw	s1,1060(sp)
6700a9b0:	24030002 	li	v1,2
6700a9b4:	1203000d 	beq	s0,v1,6700a9ec <_hdmi_cb+0x7c>
6700a9b8:	24020003 	li	v0,3
6700a9bc:	1202004a 	beq	s0,v0,6700aae8 <_hdmi_cb+0x178>
6700a9c0:	00000000 	nop
6700a9c4:	8fbf043c 	lw	ra,1084(sp)
6700a9c8:	8fb60438 	lw	s6,1080(sp)
6700a9cc:	8fb50434 	lw	s5,1076(sp)
6700a9d0:	8fb40430 	lw	s4,1072(sp)
6700a9d4:	8fb3042c 	lw	s3,1068(sp)
6700a9d8:	8fb20428 	lw	s2,1064(sp)
6700a9dc:	8fb10424 	lw	s1,1060(sp)
6700a9e0:	8fb00420 	lw	s0,1056(sp)
6700a9e4:	03e00008 	jr	ra
6700a9e8:	27bd0440 	addiu	sp,sp,1088
6700a9ec:	0dc0369d 	jal	6700da74 <menuview_get_menu>
6700a9f0:	02802021 	move	a0,s4
6700a9f4:	3c166702 	lui	s6,0x6702
6700a9f8:	8c450004 	lw	a1,4(v0)
6700a9fc:	8ec49afc 	lw	a0,-25860(s6)
6700aa00:	10a4fff0 	beq	a1,a0,6700a9c4 <_hdmi_cb+0x54>
6700aa04:	00409821 	move	s3,v0
6700aa08:	0dc03673 	jal	6700d9cc <menu_get_cur_item>
6700aa0c:	00402021 	move	a0,v0
6700aa10:	1040ffec 	beqz	v0,6700a9c4 <_hdmi_cb+0x54>
6700aa14:	0040a821 	move	s5,v0
6700aa18:	3c0a6701 	lui	t2,0x6701
6700aa1c:	25505ec4 	addiu	s0,t2,24260
6700aa20:	3c096701 	lui	t1,0x6701
6700aa24:	8e040364 	lw	a0,868(s0)
6700aa28:	0dc0461f 	jal	6701187c <strcpy>
6700aa2c:	25253d18 	addiu	a1,t1,15640
6700aa30:	3c086701 	lui	t0,0x6701
6700aa34:	24070001 	li	a3,1
6700aa38:	250461e4 	addiu	a0,t0,25060
6700aa3c:	0dc0011e 	jal	67000478 <setting_cfg_write>
6700aa40:	ae07036c 	sw	a3,876(s0)
6700aa44:	27b10418 	addiu	s1,sp,1048
6700aa48:	8e050364 	lw	a1,868(s0)
6700aa4c:	24060403 	li	a2,1027
6700aa50:	02202021 	move	a0,s1
6700aa54:	0dc03752 	jal	6700dd48 <sys_string_to_displayer>
6700aa58:	afa60010 	sw	a2,16(sp)
6700aa5c:	02202821 	move	a1,s1
6700aa60:	24060008 	li	a2,8
6700aa64:	0dc046c8 	jal	67011b20 <memcpy>
6700aa68:	27a40014 	addiu	a0,sp,20
6700aa6c:	0dc03770 	jal	6700ddc0 <broadcast_msg>
6700aa70:	02402021 	move	a0,s2
6700aa74:	8ec59afc 	lw	a1,-25860(s6)
6700aa78:	0dc03676 	jal	6700d9d8 <menu_get_item>
6700aa7c:	02602021 	move	a0,s3
6700aa80:	10400003 	beqz	v0,6700aa90 <_hdmi_cb+0x120>
6700aa84:	3c0d6702 	lui	t5,0x6702
6700aa88:	ac400004 	sw	zero,4(v0)
6700aa8c:	ac400000 	sw	zero,0(v0)
6700aa90:	8dac9af4 	lw	t4,-25868(t5)
6700aa94:	8e6b0004 	lw	t3,4(s3)
6700aa98:	8ea40010 	lw	a0,16(s5)
6700aa9c:	aeac0004 	sw	t4,4(s5)
6700aaa0:	aeac0000 	sw	t4,0(s5)
6700aaa4:	0dc037ac 	jal	6700deb0 <sty_get_string>
6700aaa8:	aecb9afc 	sw	t3,-25860(s6)
6700aaac:	10400005 	beqz	v0,6700aac4 <_hdmi_cb+0x154>
6700aab0:	00408021 	move	s0,v0
6700aab4:	0dc0462a 	jal	670118a8 <strlen>
6700aab8:	00402021 	move	a0,v0
6700aabc:	14400016 	bnez	v0,6700ab18 <_hdmi_cb+0x1a8>
6700aac0:	3c0e6702 	lui	t6,0x6702
6700aac4:	3c0f6702 	lui	t7,0x6702
6700aac8:	8ea5001c 	lw	a1,28(s5)
6700aacc:	25e49a70 	addiu	a0,t7,-26000
6700aad0:	0dc04632 	jal	670118c8 <strncpy>
6700aad4:	24060080 	li	a2,128
6700aad8:	0dc03688 	jal	6700da20 <menuview_paint>
6700aadc:	02802021 	move	a0,s4
6700aae0:	1000ffb9 	b	6700a9c8 <_hdmi_cb+0x58>
6700aae4:	8fbf043c 	lw	ra,1084(sp)
6700aae8:	0dc0290a 	jal	6700a428 <_menu_return>
6700aaec:	02802021 	move	a0,s4
6700aaf0:	8fbf043c 	lw	ra,1084(sp)
6700aaf4:	8fb60438 	lw	s6,1080(sp)
6700aaf8:	8fb50434 	lw	s5,1076(sp)
6700aafc:	8fb40430 	lw	s4,1072(sp)
6700ab00:	8fb3042c 	lw	s3,1068(sp)
6700ab04:	8fb20428 	lw	s2,1064(sp)
6700ab08:	8fb10424 	lw	s1,1060(sp)
6700ab0c:	8fb00420 	lw	s0,1056(sp)
6700ab10:	03e00008 	jr	ra
6700ab14:	27bd0440 	addiu	sp,sp,1088
6700ab18:	25c49a70 	addiu	a0,t6,-26000
6700ab1c:	1000ffec 	b	6700aad0 <_hdmi_cb+0x160>
6700ab20:	02002821 	move	a1,s0

6700ab24 <_ypbpr_cb>:
6700ab24:	27bdfbc0 	addiu	sp,sp,-1088
6700ab28:	afb20428 	sw	s2,1064(sp)
6700ab2c:	27b20010 	addiu	s2,sp,16
6700ab30:	afb40430 	sw	s4,1072(sp)
6700ab34:	afb00420 	sw	s0,1056(sp)
6700ab38:	0080a021 	move	s4,a0
6700ab3c:	00a08021 	move	s0,a1
6700ab40:	02402021 	move	a0,s2
6700ab44:	00002821 	move	a1,zero
6700ab48:	24060408 	li	a2,1032
6700ab4c:	afbf043c 	sw	ra,1084(sp)
6700ab50:	afb60438 	sw	s6,1080(sp)
6700ab54:	afb50434 	sw	s5,1076(sp)
6700ab58:	afb3042c 	sw	s3,1068(sp)
6700ab5c:	0dc04748 	jal	67011d20 <memset>
6700ab60:	afb10424 	sw	s1,1060(sp)
6700ab64:	24030002 	li	v1,2
6700ab68:	1203000d 	beq	s0,v1,6700aba0 <_ypbpr_cb+0x7c>
6700ab6c:	24020003 	li	v0,3
6700ab70:	1202004a 	beq	s0,v0,6700ac9c <_ypbpr_cb+0x178>
6700ab74:	00000000 	nop
6700ab78:	8fbf043c 	lw	ra,1084(sp)
6700ab7c:	8fb60438 	lw	s6,1080(sp)
6700ab80:	8fb50434 	lw	s5,1076(sp)
6700ab84:	8fb40430 	lw	s4,1072(sp)
6700ab88:	8fb3042c 	lw	s3,1068(sp)
6700ab8c:	8fb20428 	lw	s2,1064(sp)
6700ab90:	8fb10424 	lw	s1,1060(sp)
6700ab94:	8fb00420 	lw	s0,1056(sp)
6700ab98:	03e00008 	jr	ra
6700ab9c:	27bd0440 	addiu	sp,sp,1088
6700aba0:	0dc0369d 	jal	6700da74 <menuview_get_menu>
6700aba4:	02802021 	move	a0,s4
6700aba8:	3c166702 	lui	s6,0x6702
6700abac:	8c450004 	lw	a1,4(v0)
6700abb0:	8ec49afc 	lw	a0,-25860(s6)
6700abb4:	10a4fff0 	beq	a1,a0,6700ab78 <_ypbpr_cb+0x54>
6700abb8:	00409821 	move	s3,v0
6700abbc:	0dc03673 	jal	6700d9cc <menu_get_cur_item>
6700abc0:	00402021 	move	a0,v0
6700abc4:	1040ffec 	beqz	v0,6700ab78 <_ypbpr_cb+0x54>
6700abc8:	0040a821 	move	s5,v0
6700abcc:	3c0a6701 	lui	t2,0x6701
6700abd0:	25505ec4 	addiu	s0,t2,24260
6700abd4:	3c096701 	lui	t1,0x6701
6700abd8:	8e040364 	lw	a0,868(s0)
6700abdc:	0dc0461f 	jal	6701187c <strcpy>
6700abe0:	25253d20 	addiu	a1,t1,15648
6700abe4:	3c086701 	lui	t0,0x6701
6700abe8:	24070001 	li	a3,1
6700abec:	250461e4 	addiu	a0,t0,25060
6700abf0:	0dc0011e 	jal	67000478 <setting_cfg_write>
6700abf4:	ae07036c 	sw	a3,876(s0)
6700abf8:	27b10418 	addiu	s1,sp,1048
6700abfc:	8e050364 	lw	a1,868(s0)
6700ac00:	24060403 	li	a2,1027
6700ac04:	02202021 	move	a0,s1
6700ac08:	0dc03752 	jal	6700dd48 <sys_string_to_displayer>
6700ac0c:	afa60010 	sw	a2,16(sp)
6700ac10:	02202821 	move	a1,s1
6700ac14:	24060008 	li	a2,8
6700ac18:	0dc046c8 	jal	67011b20 <memcpy>
6700ac1c:	27a40014 	addiu	a0,sp,20
6700ac20:	0dc03770 	jal	6700ddc0 <broadcast_msg>
6700ac24:	02402021 	move	a0,s2
6700ac28:	8ec59afc 	lw	a1,-25860(s6)
6700ac2c:	0dc03676 	jal	6700d9d8 <menu_get_item>
6700ac30:	02602021 	move	a0,s3
6700ac34:	10400003 	beqz	v0,6700ac44 <_ypbpr_cb+0x120>
6700ac38:	3c0d6702 	lui	t5,0x6702
6700ac3c:	ac400004 	sw	zero,4(v0)
6700ac40:	ac400000 	sw	zero,0(v0)
6700ac44:	8dac9af4 	lw	t4,-25868(t5)
6700ac48:	8e6b0004 	lw	t3,4(s3)
6700ac4c:	8ea40010 	lw	a0,16(s5)
6700ac50:	aeac0004 	sw	t4,4(s5)
6700ac54:	aeac0000 	sw	t4,0(s5)
6700ac58:	0dc037ac 	jal	6700deb0 <sty_get_string>
6700ac5c:	aecb9afc 	sw	t3,-25860(s6)
6700ac60:	10400005 	beqz	v0,6700ac78 <_ypbpr_cb+0x154>
6700ac64:	00408021 	move	s0,v0
6700ac68:	0dc0462a 	jal	670118a8 <strlen>
6700ac6c:	00402021 	move	a0,v0
6700ac70:	14400016 	bnez	v0,6700accc <_ypbpr_cb+0x1a8>
6700ac74:	3c0e6702 	lui	t6,0x6702
6700ac78:	3c0f6702 	lui	t7,0x6702
6700ac7c:	8ea5001c 	lw	a1,28(s5)
6700ac80:	25e49a70 	addiu	a0,t7,-26000
6700ac84:	0dc04632 	jal	670118c8 <strncpy>
6700ac88:	24060080 	li	a2,128
6700ac8c:	0dc03688 	jal	6700da20 <menuview_paint>
6700ac90:	02802021 	move	a0,s4
6700ac94:	1000ffb9 	b	6700ab7c <_ypbpr_cb+0x58>
6700ac98:	8fbf043c 	lw	ra,1084(sp)
6700ac9c:	0dc0290a 	jal	6700a428 <_menu_return>
6700aca0:	02802021 	move	a0,s4
6700aca4:	8fbf043c 	lw	ra,1084(sp)
6700aca8:	8fb60438 	lw	s6,1080(sp)
6700acac:	8fb50434 	lw	s5,1076(sp)
6700acb0:	8fb40430 	lw	s4,1072(sp)
6700acb4:	8fb3042c 	lw	s3,1068(sp)
6700acb8:	8fb20428 	lw	s2,1064(sp)
6700acbc:	8fb10424 	lw	s1,1060(sp)
6700acc0:	8fb00420 	lw	s0,1056(sp)
6700acc4:	03e00008 	jr	ra
6700acc8:	27bd0440 	addiu	sp,sp,1088
6700accc:	25c49a70 	addiu	a0,t6,-26000
6700acd0:	1000ffec 	b	6700ac84 <_ypbpr_cb+0x160>
6700acd4:	02002821 	move	a1,s0

6700acd8 <_menuview_callback>:
6700acd8:	03e00008 	jr	ra
6700acdc:	00000000 	nop

6700ace0 <setting_list_widget_menu_create>:
6700ace0:	27bdffd8 	addiu	sp,sp,-40
6700ace4:	3c056701 	lui	a1,0x6701
6700ace8:	afb1001c 	sw	s1,28(sp)
6700acec:	24a5acd8 	addiu	a1,a1,-21288
6700acf0:	00808821 	move	s1,a0
6700acf4:	afb00018 	sw	s0,24(sp)
6700acf8:	afbf0020 	sw	ra,32(sp)
6700acfc:	0dc03682 	jal	6700da08 <menuview_create>
6700ad00:	24040008 	li	a0,8
6700ad04:	10400012 	beqz	v0,6700ad50 <setting_list_widget_menu_create+0x70>
6700ad08:	00408021 	move	s0,v0
6700ad0c:	3c066702 	lui	a2,0x6702
6700ad10:	8cc29b08 	lw	v0,-25848(a2)
6700ad14:	1440000a 	bnez	v0,6700ad40 <setting_list_widget_menu_create+0x60>
6700ad18:	02002021 	move	a0,s0
6700ad1c:	3c096702 	lui	t1,0x6702
6700ad20:	02002021 	move	a0,s0
6700ad24:	ad319b04 	sw	s1,-25852(t1)
6700ad28:	8fbf0020 	lw	ra,32(sp)
6700ad2c:	8fb1001c 	lw	s1,28(sp)
6700ad30:	8fb00018 	lw	s0,24(sp)
6700ad34:	00801021 	move	v0,a0
6700ad38:	03e00008 	jr	ra
6700ad3c:	27bd0028 	addiu	sp,sp,40
6700ad40:	0040f809 	jalr	v0
6700ad44:	00000000 	nop
6700ad48:	1000fff5 	b	6700ad20 <setting_list_widget_menu_create+0x40>
6700ad4c:	3c096702 	lui	t1,0x6702
6700ad50:	0dc042c8 	jal	67010b20 <__errno>
6700ad54:	00000000 	nop
6700ad58:	0dc042bf 	jal	67010afc <getpid>
6700ad5c:	00408021 	move	s0,v0
6700ad60:	8e050000 	lw	a1,0(s0)
6700ad64:	3c036701 	lui	v1,0x6701
6700ad68:	3c046701 	lui	a0,0x6701
6700ad6c:	3c076701 	lui	a3,0x6701
6700ad70:	24843d88 	addiu	a0,a0,15752
6700ad74:	00403021 	move	a2,v0
6700ad78:	24080027 	li	t0,39
6700ad7c:	24622644 	addiu	v0,v1,9796
6700ad80:	24e73dc4 	addiu	a3,a3,15812
6700ad84:	afa80010 	sw	t0,16(sp)
6700ad88:	0dc047e8 	jal	67011fa0 <printf>
6700ad8c:	afa20014 	sw	v0,20(sp)
6700ad90:	1000ffe5 	b	6700ad28 <setting_list_widget_menu_create+0x48>
6700ad94:	00002021 	move	a0,zero

6700ad98 <setting_list_widget_menu_delete>:
6700ad98:	27bdffd0 	addiu	sp,sp,-48
6700ad9c:	afb30024 	sw	s3,36(sp)
6700ada0:	afb1001c 	sw	s1,28(sp)
6700ada4:	00809821 	move	s3,a0
6700ada8:	3c116702 	lui	s1,0x6702
6700adac:	afbf0028 	sw	ra,40(sp)
6700adb0:	afb20020 	sw	s2,32(sp)
6700adb4:	afb00018 	sw	s0,24(sp)
6700adb8:	12600020 	beqz	s3,6700ae3c <setting_list_widget_menu_delete+0xa4>
6700adbc:	8e249b00 	lw	a0,-25856(s1)
6700adc0:	14800008 	bnez	a0,6700ade4 <setting_list_widget_menu_delete+0x4c>
6700adc4:	02209021 	move	s2,s1
6700adc8:	10000012 	b	6700ae14 <setting_list_widget_menu_delete+0x7c>
6700adcc:	00000000 	nop
6700add0:	0dc047ee 	jal	67011fb8 <free>
6700add4:	02002021 	move	a0,s0
6700add8:	8e429b00 	lw	v0,-25856(s2)
6700addc:	1040000d 	beqz	v0,6700ae14 <setting_list_widget_menu_delete+0x7c>
6700ade0:	00402021 	move	a0,v0
6700ade4:	8c85000c 	lw	a1,12(a0)
6700ade8:	8c830004 	lw	v1,4(a0)
6700adec:	00808021 	move	s0,a0
6700adf0:	1060fff7 	beqz	v1,6700add0 <setting_list_widget_menu_delete+0x38>
6700adf4:	ae259b00 	sw	a1,-25856(s1)
6700adf8:	0060f809 	jalr	v1
6700adfc:	00000000 	nop
6700ae00:	0dc047ee 	jal	67011fb8 <free>
6700ae04:	02002021 	move	a0,s0
6700ae08:	8e429b00 	lw	v0,-25856(s2)
6700ae0c:	1440fff5 	bnez	v0,6700ade4 <setting_list_widget_menu_delete+0x4c>
6700ae10:	00402021 	move	a0,v0
6700ae14:	0dc03685 	jal	6700da14 <menuview_delete>
6700ae18:	02602021 	move	a0,s3
6700ae1c:	24020001 	li	v0,1
6700ae20:	8fbf0028 	lw	ra,40(sp)
6700ae24:	8fb30024 	lw	s3,36(sp)
6700ae28:	8fb20020 	lw	s2,32(sp)
6700ae2c:	8fb1001c 	lw	s1,28(sp)
6700ae30:	8fb00018 	lw	s0,24(sp)
6700ae34:	03e00008 	jr	ra
6700ae38:	27bd0030 	addiu	sp,sp,48
6700ae3c:	0dc042c8 	jal	67010b20 <__errno>
6700ae40:	00000000 	nop
6700ae44:	0dc042bf 	jal	67010afc <getpid>
6700ae48:	00408021 	move	s0,v0
6700ae4c:	8e050000 	lw	a1,0(s0)
6700ae50:	3c036701 	lui	v1,0x6701
6700ae54:	3c046701 	lui	a0,0x6701
6700ae58:	3c076701 	lui	a3,0x6701
6700ae5c:	00403021 	move	a2,v0
6700ae60:	2408003f 	li	t0,63
6700ae64:	24622664 	addiu	v0,v1,9828
6700ae68:	24843de0 	addiu	a0,a0,15840
6700ae6c:	24e73dc4 	addiu	a3,a3,15812
6700ae70:	afa80010 	sw	t0,16(sp)
6700ae74:	0dc047e8 	jal	67011fa0 <printf>
6700ae78:	afa20014 	sw	v0,20(sp)
6700ae7c:	1000ffe8 	b	6700ae20 <setting_list_widget_menu_delete+0x88>
6700ae80:	00001021 	move	v0,zero

6700ae84 <setting_list_widget_menu_load_style>:
6700ae84:	10800003 	beqz	a0,6700ae94 <setting_list_widget_menu_load_style+0x10>
6700ae88:	00000000 	nop
6700ae8c:	09c0368e 	j	6700da38 <menuview_load_style>
6700ae90:	8c850000 	lw	a1,0(a0)
6700ae94:	03e00008 	jr	ra
6700ae98:	00001021 	move	v0,zero

6700ae9c <setting_list_widget_menu_paint>:
6700ae9c:	09c03688 	j	6700da20 <menuview_paint>
6700aea0:	00000000 	nop

6700aea4 <setting_list_widget_menu_hide>:
6700aea4:	09c03697 	j	6700da5c <menuview_hide>
6700aea8:	00000000 	nop

6700aeac <setting_list_widget_menu_show>:
6700aeac:	27bdffe8 	addiu	sp,sp,-24
6700aeb0:	afb00010 	sw	s0,16(sp)
6700aeb4:	afbf0014 	sw	ra,20(sp)
6700aeb8:	0dc03694 	jal	6700da50 <menuview_show>
6700aebc:	00808021 	move	s0,a0
6700aec0:	02002021 	move	a0,s0
6700aec4:	8fbf0014 	lw	ra,20(sp)
6700aec8:	8fb00010 	lw	s0,16(sp)
6700aecc:	09c03688 	j	6700da20 <menuview_paint>
6700aed0:	27bd0018 	addiu	sp,sp,24

6700aed4 <setting_list_widget_menu_proc_gui>:
6700aed4:	09c0368b 	j	6700da2c <menuview_proc_gui>
6700aed8:	00000000 	nop

6700aedc <setting_list_widget_menu_emit_signal>:
6700aedc:	27bdffe8 	addiu	sp,sp,-24
6700aee0:	3c026702 	lui	v0,0x6702
6700aee4:	afbf0010 	sw	ra,16(sp)
6700aee8:	8c439b04 	lw	v1,-25852(v0)
6700aeec:	14600004 	bnez	v1,6700af00 <setting_list_widget_menu_emit_signal+0x24>
6700aef0:	00001021 	move	v0,zero
6700aef4:	8fbf0010 	lw	ra,16(sp)
6700aef8:	03e00008 	jr	ra
6700aefc:	27bd0018 	addiu	sp,sp,24
6700af00:	0060f809 	jalr	v1
6700af04:	00000000 	nop
6700af08:	8fbf0010 	lw	ra,16(sp)
6700af0c:	24020001 	li	v0,1
6700af10:	03e00008 	jr	ra
6700af14:	27bd0018 	addiu	sp,sp,24

6700af18 <setting_list_widget_menu_exit>:
6700af18:	27bdffe8 	addiu	sp,sp,-24
6700af1c:	3c026702 	lui	v0,0x6702
6700af20:	afbf0010 	sw	ra,16(sp)
6700af24:	8c469b04 	lw	a2,-25852(v0)
6700af28:	3c036702 	lui	v1,0x6702
6700af2c:	ac659b08 	sw	a1,-25848(v1)
6700af30:	00001021 	move	v0,zero
6700af34:	14c00004 	bnez	a2,6700af48 <setting_list_widget_menu_exit+0x30>
6700af38:	00002821 	move	a1,zero
6700af3c:	8fbf0010 	lw	ra,16(sp)
6700af40:	03e00008 	jr	ra
6700af44:	27bd0018 	addiu	sp,sp,24
6700af48:	00c0f809 	jalr	a2
6700af4c:	00000000 	nop
6700af50:	8fbf0010 	lw	ra,16(sp)
6700af54:	24020001 	li	v0,1
6700af58:	03e00008 	jr	ra
6700af5c:	27bd0018 	addiu	sp,sp,24

6700af60 <setting_list_widget_menu_register_sub_menu>:
6700af60:	27bdffe0 	addiu	sp,sp,-32
6700af64:	afb00018 	sw	s0,24(sp)
6700af68:	00a08021 	move	s0,a1
6700af6c:	0010102b 	sltu	v0,zero,s0
6700af70:	0004282b 	sltu	a1,zero,a0
6700af74:	00a21824 	and	v1,a1,v0
6700af78:	afbf001c 	sw	ra,28(sp)
6700af7c:	24040010 	li	a0,16
6700af80:	10600012 	beqz	v1,6700afcc <setting_list_widget_menu_register_sub_menu+0x6c>
6700af84:	2402ffff 	li	v0,-1
6700af88:	0dc047eb 	jal	67011fac <malloc>
6700af8c:	00000000 	nop
6700af90:	00403021 	move	a2,v0
6700af94:	3c086702 	lui	t0,0x6702
6700af98:	10400010 	beqz	v0,6700afdc <setting_list_widget_menu_register_sub_menu+0x7c>
6700af9c:	3c076702 	lui	a3,0x6702
6700afa0:	8d0e9b0c 	lw	t6,-25844(t0)
6700afa4:	8ceb9b00 	lw	t3,-25856(a3)
6700afa8:	8e0c0004 	lw	t4,4(s0)
6700afac:	8e0d0000 	lw	t5,0(s0)
6700afb0:	25c20001 	addiu	v0,t6,1
6700afb4:	ace69b00 	sw	a2,-25856(a3)
6700afb8:	ad029b0c 	sw	v0,-25844(t0)
6700afbc:	accd0004 	sw	t5,4(a2)
6700afc0:	accc0008 	sw	t4,8(a2)
6700afc4:	accb000c 	sw	t3,12(a2)
6700afc8:	acc20000 	sw	v0,0(a2)
6700afcc:	8fbf001c 	lw	ra,28(sp)
6700afd0:	8fb00018 	lw	s0,24(sp)
6700afd4:	03e00008 	jr	ra
6700afd8:	27bd0020 	addiu	sp,sp,32
6700afdc:	0dc042c8 	jal	67010b20 <__errno>
6700afe0:	00000000 	nop
6700afe4:	0dc042bf 	jal	67010afc <getpid>
6700afe8:	00408021 	move	s0,v0
6700afec:	8e050000 	lw	a1,0(s0)
6700aff0:	3c096701 	lui	t1,0x6701
6700aff4:	3c046701 	lui	a0,0x6701
6700aff8:	3c076701 	lui	a3,0x6701
6700affc:	240a0095 	li	t2,149
6700b000:	25282684 	addiu	t0,t1,9860
6700b004:	24843e1c 	addiu	a0,a0,15900
6700b008:	00403021 	move	a2,v0
6700b00c:	24e73dc4 	addiu	a3,a3,15812
6700b010:	afaa0010 	sw	t2,16(sp)
6700b014:	0dc047e8 	jal	67011fa0 <printf>
6700b018:	afa80014 	sw	t0,20(sp)
6700b01c:	8fbf001c 	lw	ra,28(sp)
6700b020:	8fb00018 	lw	s0,24(sp)
6700b024:	2402ffff 	li	v0,-1
6700b028:	03e00008 	jr	ra
6700b02c:	27bd0020 	addiu	sp,sp,32

6700b030 <setting_list_widget_menu_unregister_sub_menu>:
6700b030:	27bdffe8 	addiu	sp,sp,-24
6700b034:	afbf0010 	sw	ra,16(sp)
6700b038:	00803021 	move	a2,a0
6700b03c:	3c076702 	lui	a3,0x6702
6700b040:	2402ffff 	li	v0,-1
6700b044:	8ce49b00 	lw	a0,-25856(a3)
6700b048:	00002821 	move	a1,zero
6700b04c:	14c20007 	bne	a2,v0,6700b06c <setting_list_widget_menu_unregister_sub_menu+0x3c>
6700b050:	00001821 	move	v1,zero
6700b054:	10000009 	b	6700b07c <setting_list_widget_menu_unregister_sub_menu+0x4c>
6700b058:	8fbf0010 	lw	ra,16(sp)
6700b05c:	1066000a 	beq	v1,a2,6700b088 <setting_list_widget_menu_unregister_sub_menu+0x58>
6700b060:	00000000 	nop
6700b064:	00802821 	move	a1,a0
6700b068:	8c84000c 	lw	a0,12(a0)
6700b06c:	5480fffb 	bnezl	a0,6700b05c <setting_list_widget_menu_unregister_sub_menu+0x2c>
6700b070:	8c830000 	lw	v1,0(a0)
6700b074:	00001821 	move	v1,zero
6700b078:	8fbf0010 	lw	ra,16(sp)
6700b07c:	00601021 	move	v0,v1
6700b080:	03e00008 	jr	ra
6700b084:	27bd0018 	addiu	sp,sp,24
6700b088:	50a00009 	beqzl	a1,6700b0b0 <setting_list_widget_menu_unregister_sub_menu+0x80>
6700b08c:	8c85000c 	lw	a1,12(a0)
6700b090:	8c86000c 	lw	a2,12(a0)
6700b094:	0dc047ee 	jal	67011fb8 <free>
6700b098:	aca6000c 	sw	a2,12(a1)
6700b09c:	24030001 	li	v1,1
6700b0a0:	8fbf0010 	lw	ra,16(sp)
6700b0a4:	00601021 	move	v0,v1
6700b0a8:	03e00008 	jr	ra
6700b0ac:	27bd0018 	addiu	sp,sp,24
6700b0b0:	0dc047ee 	jal	67011fb8 <free>
6700b0b4:	ace59b00 	sw	a1,-25856(a3)
6700b0b8:	1000fff9 	b	6700b0a0 <setting_list_widget_menu_unregister_sub_menu+0x70>
6700b0bc:	24030001 	li	v1,1

6700b0c0 <setting_list_widget_menu_show_fusion>:
6700b0c0:	27bdffc0 	addiu	sp,sp,-64
6700b0c4:	afb00030 	sw	s0,48(sp)
6700b0c8:	00808021 	move	s0,a0
6700b0cc:	afb20038 	sw	s2,56(sp)
6700b0d0:	afb10034 	sw	s1,52(sp)
6700b0d4:	afbf003c 	sw	ra,60(sp)
6700b0d8:	27a60010 	addiu	a2,sp,16
6700b0dc:	3c116702 	lui	s1,0x6702
6700b0e0:	27b20018 	addiu	s2,sp,24
6700b0e4:	00002021 	move	a0,zero
6700b0e8:	afa00010 	sw	zero,16(sp)
6700b0ec:	1200003d 	beqz	s0,6700b1e4 <setting_list_widget_menu_show_fusion+0x124>
6700b0f0:	afa00014 	sw	zero,20(sp)
6700b0f4:	0dc037e2 	jal	6700df88 <fusion_get_config>
6700b0f8:	00000000 	nop
6700b0fc:	0dc037e8 	jal	6700dfa0 <fusion_set_effect>
6700b100:	27a40010 	addiu	a0,sp,16
6700b104:	8e239b10 	lw	v1,-25840(s1)
6700b108:	02402021 	move	a0,s2
6700b10c:	8c650004 	lw	a1,4(v1)
6700b110:	80bf0001 	lb	ra,1(a1)
6700b114:	90b90000 	lbu	t9,0(a1)
6700b118:	001fc200 	sll	t8,ra,0x8
6700b11c:	03197825 	or	t7,t8,t9
6700b120:	afaf0018 	sw	t7,24(sp)
6700b124:	80ae0003 	lb	t6,3(a1)
6700b128:	90ad0002 	lbu	t5,2(a1)
6700b12c:	000e6200 	sll	t4,t6,0x8
6700b130:	018d5825 	or	t3,t4,t5
6700b134:	afab001c 	sw	t3,28(sp)
6700b138:	80aa0005 	lb	t2,5(a1)
6700b13c:	90a90004 	lbu	t1,4(a1)
6700b140:	000a4200 	sll	t0,t2,0x8
6700b144:	01093825 	or	a3,t0,t1
6700b148:	afa70020 	sw	a3,32(sp)
6700b14c:	80a60007 	lb	a2,7(a1)
6700b150:	90a20006 	lbu	v0,6(a1)
6700b154:	00061a00 	sll	v1,a2,0x8
6700b158:	0062f825 	or	ra,v1,v0
6700b15c:	afbf0024 	sw	ra,36(sp)
6700b160:	afa00028 	sw	zero,40(sp)
6700b164:	0dc037d6 	jal	6700df58 <fusion_set_first_frame>
6700b168:	afa0002c 	sw	zero,44(sp)
6700b16c:	0dc03688 	jal	6700da20 <menuview_paint>
6700b170:	02002021 	move	a0,s0
6700b174:	8e399b10 	lw	t9,-25840(s1)
6700b178:	02402021 	move	a0,s2
6700b17c:	8f270004 	lw	a3,4(t9)
6700b180:	80f80001 	lb	t8,1(a3)
6700b184:	90f20000 	lbu	s2,0(a3)
6700b188:	00188a00 	sll	s1,t8,0x8
6700b18c:	02328025 	or	s0,s1,s2
6700b190:	afb00018 	sw	s0,24(sp)
6700b194:	80ef0003 	lb	t7,3(a3)
6700b198:	90ee0002 	lbu	t6,2(a3)
6700b19c:	000f6a00 	sll	t5,t7,0x8
6700b1a0:	01ae6025 	or	t4,t5,t6
6700b1a4:	afac001c 	sw	t4,28(sp)
6700b1a8:	80eb0005 	lb	t3,5(a3)
6700b1ac:	90ea0004 	lbu	t2,4(a3)
6700b1b0:	000b4a00 	sll	t1,t3,0x8
6700b1b4:	012a4025 	or	t0,t1,t2
6700b1b8:	afa80020 	sw	t0,32(sp)
6700b1bc:	80e60007 	lb	a2,7(a3)
6700b1c0:	90e20006 	lbu	v0,6(a3)
6700b1c4:	00062a00 	sll	a1,a2,0x8
6700b1c8:	00a21825 	or	v1,a1,v0
6700b1cc:	afa30024 	sw	v1,36(sp)
6700b1d0:	afa00028 	sw	zero,40(sp)
6700b1d4:	0dc037d9 	jal	6700df64 <fusion_set_last_frame>
6700b1d8:	afa0002c 	sw	zero,44(sp)
6700b1dc:	0dc037dc 	jal	6700df70 <fusion_display>
6700b1e0:	00002021 	move	a0,zero
6700b1e4:	8fbf003c 	lw	ra,60(sp)
6700b1e8:	8fb20038 	lw	s2,56(sp)
6700b1ec:	8fb10034 	lw	s1,52(sp)
6700b1f0:	8fb00030 	lw	s0,48(sp)
6700b1f4:	03e00008 	jr	ra
6700b1f8:	27bd0040 	addiu	sp,sp,64

6700b1fc <setting_list_widget_menu_update_minor_info>:
6700b1fc:	27bdffe0 	addiu	sp,sp,-32
6700b200:	afb00018 	sw	s0,24(sp)
6700b204:	afbf001c 	sw	ra,28(sp)
6700b208:	3c106702 	lui	s0,0x6702
6700b20c:	10800017 	beqz	a0,6700b26c <setting_list_widget_menu_update_minor_info+0x70>
6700b210:	8e039b00 	lw	v1,-25856(s0)
6700b214:	14600006 	bnez	v1,6700b230 <setting_list_widget_menu_update_minor_info+0x34>
6700b218:	00602821 	move	a1,v1
6700b21c:	1000000f 	b	6700b25c <setting_list_widget_menu_update_minor_info+0x60>
6700b220:	8fbf001c 	lw	ra,28(sp)
6700b224:	1040000d 	beqz	v0,6700b25c <setting_list_widget_menu_update_minor_info+0x60>
6700b228:	8fbf001c 	lw	ra,28(sp)
6700b22c:	00602821 	move	a1,v1
6700b230:	8ca40008 	lw	a0,8(a1)
6700b234:	8c63000c 	lw	v1,12(v1)
6700b238:	00601021 	move	v0,v1
6700b23c:	1080fff9 	beqz	a0,6700b224 <setting_list_widget_menu_update_minor_info+0x28>
6700b240:	ae039b00 	sw	v1,-25856(s0)
6700b244:	0080f809 	jalr	a0
6700b248:	00000000 	nop
6700b24c:	8e029b00 	lw	v0,-25856(s0)
6700b250:	1440fff6 	bnez	v0,6700b22c <setting_list_widget_menu_update_minor_info+0x30>
6700b254:	00401821 	move	v1,v0
6700b258:	8fbf001c 	lw	ra,28(sp)
6700b25c:	8fb00018 	lw	s0,24(sp)
6700b260:	24020001 	li	v0,1
6700b264:	03e00008 	jr	ra
6700b268:	27bd0020 	addiu	sp,sp,32
6700b26c:	0dc042c8 	jal	67010b20 <__errno>
6700b270:	00000000 	nop
6700b274:	0dc042bf 	jal	67010afc <getpid>
6700b278:	00408021 	move	s0,v0
6700b27c:	8e050000 	lw	a1,0(s0)
6700b280:	3c036701 	lui	v1,0x6701
6700b284:	3c046701 	lui	a0,0x6701
6700b288:	3c076701 	lui	a3,0x6701
6700b28c:	00403021 	move	a2,v0
6700b290:	240800f1 	li	t0,241
6700b294:	246226b0 	addiu	v0,v1,9904
6700b298:	24843de0 	addiu	a0,a0,15840
6700b29c:	24e73dc4 	addiu	a3,a3,15812
6700b2a0:	afa80010 	sw	t0,16(sp)
6700b2a4:	0dc047e8 	jal	67011fa0 <printf>
6700b2a8:	afa20014 	sw	v0,20(sp)
6700b2ac:	8fbf001c 	lw	ra,28(sp)
6700b2b0:	8fb00018 	lw	s0,24(sp)
6700b2b4:	00001021 	move	v0,zero
6700b2b8:	03e00008 	jr	ra
6700b2bc:	27bd0020 	addiu	sp,sp,32

6700b2c0 <menu_load_item_resource>:
6700b2c0:	27bdffd8 	addiu	sp,sp,-40
6700b2c4:	afb40020 	sw	s4,32(sp)
6700b2c8:	afb3001c 	sw	s3,28(sp)
6700b2cc:	afbf0024 	sw	ra,36(sp)
6700b2d0:	afb20018 	sw	s2,24(sp)
6700b2d4:	afb10014 	sw	s1,20(sp)
6700b2d8:	afb00010 	sw	s0,16(sp)
6700b2dc:	0080a021 	move	s4,a0
6700b2e0:	18e00022 	blez	a3,6700b36c <menu_load_item_resource+0xac>
6700b2e4:	00009821 	move	s3,zero
6700b2e8:	00a08021 	move	s0,a1
6700b2ec:	00c08821 	move	s1,a2
6700b2f0:	10000003 	b	6700b300 <menu_load_item_resource+0x40>
6700b2f4:	00e09021 	move	s2,a3
6700b2f8:	1240001c 	beqz	s2,6700b36c <menu_load_item_resource+0xac>
6700b2fc:	26100020 	addiu	s0,s0,32
6700b300:	8e020018 	lw	v0,24(s0)
6700b304:	5040fffc 	beqzl	v0,6700b2f8 <menu_load_item_resource+0x38>
6700b308:	2652ffff 	addiu	s2,s2,-1
6700b30c:	8e050000 	lw	a1,0(s0)
6700b310:	14a0001f 	bnez	a1,6700b390 <menu_load_item_resource+0xd0>
6700b314:	00000000 	nop
6700b318:	ae200000 	sw	zero,0(s1)
6700b31c:	8e050004 	lw	a1,4(s0)
6700b320:	14a00027 	bnez	a1,6700b3c0 <menu_load_item_resource+0x100>
6700b324:	00000000 	nop
6700b328:	ae200004 	sw	zero,4(s1)
6700b32c:	8e050008 	lw	a1,8(s0)
6700b330:	14a0002f 	bnez	a1,6700b3f0 <menu_load_item_resource+0x130>
6700b334:	00000000 	nop
6700b338:	ae200010 	sw	zero,16(s1)
6700b33c:	8e19000c 	lw	t9,12(s0)
6700b340:	8e180010 	lw	t8,16(s0)
6700b344:	8e0f0014 	lw	t7,20(s0)
6700b348:	2652ffff 	addiu	s2,s2,-1
6700b34c:	ae13001c 	sw	s3,28(s0)
6700b350:	ae390014 	sw	t9,20(s1)
6700b354:	ae380018 	sw	t8,24(s1)
6700b358:	ae2f001c 	sw	t7,28(s1)
6700b35c:	26730001 	addiu	s3,s3,1
6700b360:	26310034 	addiu	s1,s1,52
6700b364:	1640ffe6 	bnez	s2,6700b300 <menu_load_item_resource+0x40>
6700b368:	26100020 	addiu	s0,s0,32
6700b36c:	02601021 	move	v0,s3
6700b370:	8fbf0024 	lw	ra,36(sp)
6700b374:	8fb40020 	lw	s4,32(sp)
6700b378:	8fb3001c 	lw	s3,28(sp)
6700b37c:	8fb20018 	lw	s2,24(sp)
6700b380:	8fb10014 	lw	s1,20(sp)
6700b384:	8fb00010 	lw	s0,16(sp)
6700b388:	03e00008 	jr	ra
6700b38c:	27bd0028 	addiu	sp,sp,40
6700b390:	0dc03700 	jal	6700dc00 <get_resgroup_child>
6700b394:	02802021 	move	a0,s4
6700b398:	5040ffe1 	beqzl	v0,6700b320 <menu_load_item_resource+0x60>
6700b39c:	8e050004 	lw	a1,4(s0)
6700b3a0:	90460013 	lbu	a2,19(v0)
6700b3a4:	90430012 	lbu	v1,18(v0)
6700b3a8:	00062a00 	sll	a1,a2,0x8
6700b3ac:	00a32025 	or	a0,a1,v1
6700b3b0:	ae240000 	sw	a0,0(s1)
6700b3b4:	8e050004 	lw	a1,4(s0)
6700b3b8:	50a0ffdc 	beqzl	a1,6700b32c <menu_load_item_resource+0x6c>
6700b3bc:	ae200004 	sw	zero,4(s1)
6700b3c0:	0dc03700 	jal	6700dc00 <get_resgroup_child>
6700b3c4:	02802021 	move	a0,s4
6700b3c8:	5040ffd9 	beqzl	v0,6700b330 <menu_load_item_resource+0x70>
6700b3cc:	8e050008 	lw	a1,8(s0)
6700b3d0:	904a0013 	lbu	t2,19(v0)
6700b3d4:	90490012 	lbu	t1,18(v0)
6700b3d8:	000a4200 	sll	t0,t2,0x8
6700b3dc:	01093825 	or	a3,t0,t1
6700b3e0:	ae270004 	sw	a3,4(s1)
6700b3e4:	8e050008 	lw	a1,8(s0)
6700b3e8:	50a0ffd4 	beqzl	a1,6700b33c <menu_load_item_resource+0x7c>
6700b3ec:	ae200010 	sw	zero,16(s1)
6700b3f0:	0dc03700 	jal	6700dc00 <get_resgroup_child>
6700b3f4:	02802021 	move	a0,s4
6700b3f8:	5040ffd1 	beqzl	v0,6700b340 <menu_load_item_resource+0x80>
6700b3fc:	8e19000c 	lw	t9,12(s0)
6700b400:	904e001e 	lbu	t6,30(v0)
6700b404:	904d001d 	lbu	t5,29(v0)
6700b408:	000e6200 	sll	t4,t6,0x8
6700b40c:	018d5825 	or	t3,t4,t5
6700b410:	1000ffca 	b	6700b33c <menu_load_item_resource+0x7c>
6700b414:	ae2b0010 	sw	t3,16(s1)

6700b418 <maps_find>:
6700b418:	18a00008 	blez	a1,6700b43c <maps_find+0x24>
6700b41c:	00001821 	move	v1,zero
6700b420:	8c820000 	lw	v0,0(a0)
6700b424:	10460007 	beq	v0,a2,6700b444 <maps_find+0x2c>
6700b428:	24840044 	addiu	a0,a0,68
6700b42c:	24630001 	addiu	v1,v1,1
6700b430:	0065382a 	slt	a3,v1,a1
6700b434:	54e0fffb 	bnezl	a3,6700b424 <maps_find+0xc>
6700b438:	8c820000 	lw	v0,0(a0)
6700b43c:	03e00008 	jr	ra
6700b440:	00001021 	move	v0,zero
6700b444:	03e00008 	jr	ra
6700b448:	00601021 	move	v0,v1

6700b44c <_lib_deinit>:
6700b44c:	27bdffe8 	addiu	sp,sp,-24
6700b450:	afb00010 	sw	s0,16(sp)
6700b454:	afbf0014 	sw	ra,20(sp)
6700b458:	00808021 	move	s0,a0
6700b45c:	8c840014 	lw	a0,20(a0)
6700b460:	14800015 	bnez	a0,6700b4b8 <_lib_deinit+0x6c>
6700b464:	00000000 	nop
6700b468:	8e040010 	lw	a0,16(s0)
6700b46c:	14800017 	bnez	a0,6700b4cc <_lib_deinit+0x80>
6700b470:	00000000 	nop
6700b474:	8e04000c 	lw	a0,12(s0)
6700b478:	14800019 	bnez	a0,6700b4e0 <_lib_deinit+0x94>
6700b47c:	00000000 	nop
6700b480:	8e040008 	lw	a0,8(s0)
6700b484:	1480001b 	bnez	a0,6700b4f4 <_lib_deinit+0xa8>
6700b488:	00000000 	nop
6700b48c:	8e040004 	lw	a0,4(s0)
6700b490:	1480001d 	bnez	a0,6700b508 <_lib_deinit+0xbc>
6700b494:	00000000 	nop
6700b498:	8e040000 	lw	a0,0(s0)
6700b49c:	1480001f 	bnez	a0,6700b51c <_lib_deinit+0xd0>
6700b4a0:	00000000 	nop
6700b4a4:	8fbf0014 	lw	ra,20(sp)
6700b4a8:	8fb00010 	lw	s0,16(sp)
6700b4ac:	24020001 	li	v0,1
6700b4b0:	03e00008 	jr	ra
6700b4b4:	27bd0018 	addiu	sp,sp,24
6700b4b8:	0dc04812 	jal	67012048 <dlclose>
6700b4bc:	00000000 	nop
6700b4c0:	8e040010 	lw	a0,16(s0)
6700b4c4:	1080ffeb 	beqz	a0,6700b474 <_lib_deinit+0x28>
6700b4c8:	ae000014 	sw	zero,20(s0)
6700b4cc:	0dc04812 	jal	67012048 <dlclose>
6700b4d0:	00000000 	nop
6700b4d4:	8e04000c 	lw	a0,12(s0)
6700b4d8:	1080ffe9 	beqz	a0,6700b480 <_lib_deinit+0x34>
6700b4dc:	ae000010 	sw	zero,16(s0)
6700b4e0:	0dc04812 	jal	67012048 <dlclose>
6700b4e4:	00000000 	nop
6700b4e8:	8e040008 	lw	a0,8(s0)
6700b4ec:	1080ffe7 	beqz	a0,6700b48c <_lib_deinit+0x40>
6700b4f0:	ae00000c 	sw	zero,12(s0)
6700b4f4:	0dc04812 	jal	67012048 <dlclose>
6700b4f8:	00000000 	nop
6700b4fc:	8e040004 	lw	a0,4(s0)
6700b500:	1080ffe5 	beqz	a0,6700b498 <_lib_deinit+0x4c>
6700b504:	ae000008 	sw	zero,8(s0)
6700b508:	0dc04812 	jal	67012048 <dlclose>
6700b50c:	00000000 	nop
6700b510:	8e040000 	lw	a0,0(s0)
6700b514:	1080ffe3 	beqz	a0,6700b4a4 <_lib_deinit+0x58>
6700b518:	ae000004 	sw	zero,4(s0)
6700b51c:	0dc04812 	jal	67012048 <dlclose>
6700b520:	00000000 	nop
6700b524:	ae000000 	sw	zero,0(s0)
6700b528:	8fbf0014 	lw	ra,20(sp)
6700b52c:	8fb00010 	lw	s0,16(sp)
6700b530:	24020001 	li	v0,1
6700b534:	03e00008 	jr	ra
6700b538:	27bd0018 	addiu	sp,sp,24

6700b53c <main>:
6700b53c:	27bdff60 	addiu	sp,sp,-160
6700b540:	afb1008c 	sw	s1,140(sp)
6700b544:	27b10038 	addiu	s1,sp,56
6700b548:	afb20090 	sw	s2,144(sp)
6700b54c:	afb00088 	sw	s0,136(sp)
6700b550:	24060050 	li	a2,80
6700b554:	00808021 	move	s0,a0
6700b558:	00a09021 	move	s2,a1
6700b55c:	02202021 	move	a0,s1
6700b560:	00002821 	move	a1,zero
6700b564:	afbf0098 	sw	ra,152(sp)
6700b568:	0dc04748 	jal	67011d20 <memset>
6700b56c:	afb30094 	sw	s3,148(sp)
6700b570:	3c046701 	lui	a0,0x6701
6700b574:	24843e50 	addiu	a0,a0,15952
6700b578:	0dc0480f 	jal	6701203c <dlopen>
6700b57c:	24050001 	li	a1,1
6700b580:	afa20018 	sw	v0,24(sp)
6700b584:	10400074 	beqz	v0,6700b758 <main+0x21c>
6700b588:	27b30018 	addiu	s3,sp,24
6700b58c:	3c026701 	lui	v0,0x6701
6700b590:	24443e6c 	addiu	a0,v0,15980
6700b594:	0dc0480f 	jal	6701203c <dlopen>
6700b598:	24050001 	li	a1,1
6700b59c:	10400043 	beqz	v0,6700b6ac <main+0x170>
6700b5a0:	afa2001c 	sw	v0,28(sp)
6700b5a4:	3c056701 	lui	a1,0x6701
6700b5a8:	24a43e90 	addiu	a0,a1,16016
6700b5ac:	0dc0480f 	jal	6701203c <dlopen>
6700b5b0:	24050001 	li	a1,1
6700b5b4:	10400080 	beqz	v0,6700b7b8 <main+0x27c>
6700b5b8:	afa20020 	sw	v0,32(sp)
6700b5bc:	3c0d6701 	lui	t5,0x6701
6700b5c0:	25a43eac 	addiu	a0,t5,16044
6700b5c4:	0dc0480f 	jal	6701203c <dlopen>
6700b5c8:	24050001 	li	a1,1
6700b5cc:	10400086 	beqz	v0,6700b7e8 <main+0x2ac>
6700b5d0:	afa20024 	sw	v0,36(sp)
6700b5d4:	3c186701 	lui	t8,0x6701
6700b5d8:	27043eb4 	addiu	a0,t8,16052
6700b5dc:	0dc0480f 	jal	6701203c <dlopen>
6700b5e0:	24050001 	li	a1,1
6700b5e4:	10400068 	beqz	v0,6700b788 <main+0x24c>
6700b5e8:	afa20028 	sw	v0,40(sp)
6700b5ec:	3c046701 	lui	a0,0x6701
6700b5f0:	24843ecc 	addiu	a0,a0,16076
6700b5f4:	0dc0480f 	jal	6701203c <dlopen>
6700b5f8:	24050001 	li	a1,1
6700b5fc:	10400086 	beqz	v0,6700b818 <main+0x2dc>
6700b600:	afa2002c 	sw	v0,44(sp)
6700b604:	02002021 	move	a0,s0
6700b608:	02402821 	move	a1,s2
6700b60c:	0dc0375e 	jal	6700dd78 <applib_init>
6700b610:	00003021 	move	a2,zero
6700b614:	104000a8 	beqz	v0,6700b8b8 <main+0x37c>
6700b618:	240effff 	li	t6,-1
6700b61c:	3c136702 	lui	s3,0x6702
6700b620:	3c0d6702 	lui	t5,0x6702
6700b624:	2a050003 	slti	a1,s0,3
6700b628:	ae6e9b20 	sw	t6,-25824(s3)
6700b62c:	10a0008a 	beqz	a1,6700b858 <main+0x31c>
6700b630:	ada09b1c 	sw	zero,-25828(t5)
6700b634:	3c086701 	lui	t0,0x6701
6700b638:	251226dc 	addiu	s2,t0,9948
6700b63c:	0dc03722 	jal	6700dc88 <sys_pm_set_clk_domain>
6700b640:	02402021 	move	a0,s2
6700b644:	24100001 	li	s0,1
6700b648:	24020001 	li	v0,1
6700b64c:	10000003 	b	6700b65c <main+0x120>
6700b650:	afa20030 	sw	v0,48(sp)
6700b654:	10400007 	beqz	v0,6700b674 <main+0x138>
6700b658:	00000000 	nop
6700b65c:	1450fffd 	bne	v0,s0,6700b654 <main+0x118>
6700b660:	02202021 	move	a0,s1
6700b664:	0dc03465 	jal	6700d194 <setting_scene_list>
6700b668:	00000000 	nop
6700b66c:	1440fffb 	bnez	v0,6700b65c <main+0x120>
6700b670:	afa20030 	sw	v0,48(sp)
6700b674:	0dc03725 	jal	6700dc94 <sys_pm_clear_clk_domain>
6700b678:	02402021 	move	a0,s2
6700b67c:	0dc03761 	jal	6700dd84 <applib_quit>
6700b680:	00000000 	nop
6700b684:	0dc02d13 	jal	6700b44c <_lib_deinit>
6700b688:	27a40018 	addiu	a0,sp,24
6700b68c:	8fbf0098 	lw	ra,152(sp)
6700b690:	8fb30094 	lw	s3,148(sp)
6700b694:	8fb20090 	lw	s2,144(sp)
6700b698:	8fb1008c 	lw	s1,140(sp)
6700b69c:	8fb00088 	lw	s0,136(sp)
6700b6a0:	00001021 	move	v0,zero
6700b6a4:	03e00008 	jr	ra
6700b6a8:	27bd00a0 	addiu	sp,sp,160
6700b6ac:	0dc042c8 	jal	67010b20 <__errno>
6700b6b0:	00000000 	nop
6700b6b4:	0dc042bf 	jal	67010afc <getpid>
6700b6b8:	00408821 	move	s1,v0
6700b6bc:	3c066701 	lui	a2,0x6701
6700b6c0:	3c086701 	lui	t0,0x6701
6700b6c4:	8e250000 	lw	a1,0(s1)
6700b6c8:	24c43ed8 	addiu	a0,a2,16088
6700b6cc:	25073f14 	addiu	a3,t0,16148
6700b6d0:	00403021 	move	a2,v0
6700b6d4:	24030034 	li	v1,52
6700b6d8:	3c0a6701 	lui	t2,0x6701
6700b6dc:	254926ec 	addiu	t1,t2,9964
6700b6e0:	afa30010 	sw	v1,16(sp)
6700b6e4:	afa90014 	sw	t1,20(sp)
6700b6e8:	0dc047e8 	jal	67011fa0 <printf>
6700b6ec:	00000000 	nop
6700b6f0:	0dc02d13 	jal	6700b44c <_lib_deinit>
6700b6f4:	02602021 	move	a0,s3
6700b6f8:	0dc042c8 	jal	67010b20 <__errno>
6700b6fc:	00000000 	nop
6700b700:	0dc042bf 	jal	67010afc <getpid>
6700b704:	00408021 	move	s0,v0
6700b708:	8e050000 	lw	a1,0(s0)
6700b70c:	3c0c6701 	lui	t4,0x6701
6700b710:	3c0b6701 	lui	t3,0x6701
6700b714:	3c096701 	lui	t1,0x6701
6700b718:	240a008f 	li	t2,143
6700b71c:	253326e4 	addiu	s3,t1,9956
6700b720:	25843f24 	addiu	a0,t4,16164
6700b724:	00403021 	move	a2,v0
6700b728:	25673f14 	addiu	a3,t3,16148
6700b72c:	afaa0010 	sw	t2,16(sp)
6700b730:	0dc047e8 	jal	67011fa0 <printf>
6700b734:	afb30014 	sw	s3,20(sp)
6700b738:	8fbf0098 	lw	ra,152(sp)
6700b73c:	8fb30094 	lw	s3,148(sp)
6700b740:	8fb20090 	lw	s2,144(sp)
6700b744:	8fb1008c 	lw	s1,140(sp)
6700b748:	8fb00088 	lw	s0,136(sp)
6700b74c:	2402ffff 	li	v0,-1
6700b750:	03e00008 	jr	ra
6700b754:	27bd00a0 	addiu	sp,sp,160
6700b758:	0dc042c8 	jal	67010b20 <__errno>
6700b75c:	00000000 	nop
6700b760:	0dc042bf 	jal	67010afc <getpid>
6700b764:	00408021 	move	s0,v0
6700b768:	3c036701 	lui	v1,0x6701
6700b76c:	3c076701 	lui	a3,0x6701
6700b770:	8e050000 	lw	a1,0(s0)
6700b774:	24643f58 	addiu	a0,v1,16216
6700b778:	00403021 	move	a2,v0
6700b77c:	24e73f14 	addiu	a3,a3,16148
6700b780:	1000ffd5 	b	6700b6d8 <main+0x19c>
6700b784:	2403002d 	li	v1,45
6700b788:	0dc042c8 	jal	67010b20 <__errno>
6700b78c:	00000000 	nop
6700b790:	0dc042bf 	jal	67010afc <getpid>
6700b794:	00408821 	move	s1,v0
6700b798:	3c1f6701 	lui	ra,0x6701
6700b79c:	3c196701 	lui	t9,0x6701
6700b7a0:	8e250000 	lw	a1,0(s1)
6700b7a4:	27e43f94 	addiu	a0,ra,16276
6700b7a8:	00403021 	move	a2,v0
6700b7ac:	27273f14 	addiu	a3,t9,16148
6700b7b0:	1000ffc9 	b	6700b6d8 <main+0x19c>
6700b7b4:	24030049 	li	v1,73
6700b7b8:	0dc042c8 	jal	67010b20 <__errno>
6700b7bc:	00000000 	nop
6700b7c0:	0dc042bf 	jal	67010afc <getpid>
6700b7c4:	00409021 	move	s2,v0
6700b7c8:	3c0c6701 	lui	t4,0x6701
6700b7cc:	3c0b6701 	lui	t3,0x6701
6700b7d0:	8e450000 	lw	a1,0(s2)
6700b7d4:	25843fcc 	addiu	a0,t4,16332
6700b7d8:	00403021 	move	a2,v0
6700b7dc:	25673f14 	addiu	a3,t3,16148
6700b7e0:	1000ffbd 	b	6700b6d8 <main+0x19c>
6700b7e4:	2403003b 	li	v1,59
6700b7e8:	0dc042c8 	jal	67010b20 <__errno>
6700b7ec:	00000000 	nop
6700b7f0:	0dc042bf 	jal	67010afc <getpid>
6700b7f4:	00408021 	move	s0,v0
6700b7f8:	3c0f6701 	lui	t7,0x6701
6700b7fc:	3c0e6701 	lui	t6,0x6701
6700b800:	8e050000 	lw	a1,0(s0)
6700b804:	25e44008 	addiu	a0,t7,16392
6700b808:	00403021 	move	a2,v0
6700b80c:	25c73f14 	addiu	a3,t6,16148
6700b810:	1000ffb1 	b	6700b6d8 <main+0x19c>
6700b814:	24030042 	li	v1,66
6700b818:	0dc042c8 	jal	67010b20 <__errno>
6700b81c:	00000000 	nop
6700b820:	0dc042bf 	jal	67010afc <getpid>
6700b824:	00409021 	move	s2,v0
6700b828:	3c066701 	lui	a2,0x6701
6700b82c:	8e450000 	lw	a1,0(s2)
6700b830:	24c44040 	addiu	a0,a2,16448
6700b834:	3c076701 	lui	a3,0x6701
6700b838:	00403021 	move	a2,v0
6700b83c:	3c026701 	lui	v0,0x6701
6700b840:	24080050 	li	t0,80
6700b844:	244326ec 	addiu	v1,v0,9964
6700b848:	24e73f14 	addiu	a3,a3,16148
6700b84c:	afa80010 	sw	t0,16(sp)
6700b850:	1000ffa5 	b	6700b6e8 <main+0x1ac>
6700b854:	afa30014 	sw	v1,20(sp)
6700b858:	0010c080 	sll	t8,s0,0x2
6700b85c:	03128021 	addu	s0,t8,s2
6700b860:	3c0f6701 	lui	t7,0x6701
6700b864:	8e04fff8 	lw	a0,-8(s0)
6700b868:	0dc04614 	jal	67011850 <strcmp>
6700b86c:	25e5407c 	addiu	a1,t7,16508
6700b870:	1440ff71 	bnez	v0,6700b638 <main+0xfc>
6700b874:	3c086701 	lui	t0,0x6701
6700b878:	8e04fffc 	lw	a0,-4(s0)
6700b87c:	90820000 	lbu	v0,0(a0)
6700b880:	2443ffd0 	addiu	v1,v0,-48
6700b884:	307f00ff 	andi	ra,v1,0xff
6700b888:	2ff9000a 	sltiu	t9,ra,10
6700b88c:	5320ff6b 	beqzl	t9,6700b63c <main+0x100>
6700b890:	251226dc 	addiu	s2,t0,9948
6700b894:	0dc0468e 	jal	67011a38 <atoi>
6700b898:	00000000 	nop
6700b89c:	3c046701 	lui	a0,0x6701
6700b8a0:	24844740 	addiu	a0,a0,18240
6700b8a4:	00402821 	move	a1,v0
6700b8a8:	0dc047e8 	jal	67011fa0 <printf>
6700b8ac:	ae629b20 	sw	v0,-25824(s3)
6700b8b0:	1000ff61 	b	6700b638 <main+0xfc>
6700b8b4:	3c086701 	lui	t0,0x6701
6700b8b8:	0dc042c8 	jal	67010b20 <__errno>
6700b8bc:	3c126701 	lui	s2,0x6701
6700b8c0:	0dc042bf 	jal	67010afc <getpid>
6700b8c4:	00408021 	move	s0,v0
6700b8c8:	8e050000 	lw	a1,0(s0)
6700b8cc:	3c066701 	lui	a2,0x6701
6700b8d0:	3c076701 	lui	a3,0x6701
6700b8d4:	24c44084 	addiu	a0,a2,16516
6700b8d8:	24090095 	li	t1,149
6700b8dc:	00403021 	move	a2,v0
6700b8e0:	24e73f14 	addiu	a3,a3,16148
6700b8e4:	265126e4 	addiu	s1,s2,9956
6700b8e8:	afa90010 	sw	t1,16(sp)
6700b8ec:	0dc047e8 	jal	67011fa0 <printf>
6700b8f0:	afb10014 	sw	s1,20(sp)
6700b8f4:	0dc02d13 	jal	6700b44c <_lib_deinit>
6700b8f8:	02602021 	move	a0,s3
6700b8fc:	1000ff8f 	b	6700b73c <main+0x200>
6700b900:	8fbf0098 	lw	ra,152(sp)

6700b904 <_scene_list_quit>:
6700b904:	09c0377c 	j	6700ddf0 <exit_msg_loop>
6700b908:	00000000 	nop

6700b90c <_scene_list_open_style_files>:
6700b90c:	27bdfdc0 	addiu	sp,sp,-576
6700b910:	afb10224 	sw	s1,548(sp)
6700b914:	27b10020 	addiu	s1,sp,32
6700b918:	02202021 	move	a0,s1
6700b91c:	00002821 	move	a1,zero
6700b920:	24060200 	li	a2,512
6700b924:	afbf0238 	sw	ra,568(sp)
6700b928:	afb40230 	sw	s4,560(sp)
6700b92c:	afb3022c 	sw	s3,556(sp)
6700b930:	afb20228 	sw	s2,552(sp)
6700b934:	afb00220 	sw	s0,544(sp)
6700b938:	0dc04748 	jal	67011d20 <memset>
6700b93c:	afb50234 	sw	s5,564(sp)
6700b940:	0dc03728 	jal	6700dca0 <sys_get_common_theme_res_dir>
6700b944:	3c126702 	lui	s2,0x6702
6700b948:	3c056701 	lui	a1,0x6701
6700b94c:	3c046701 	lui	a0,0x6701
6700b950:	249440c8 	addiu	s4,a0,16584
6700b954:	24b340bc 	addiu	s3,a1,16572
6700b958:	00403021 	move	a2,v0
6700b95c:	02202021 	move	a0,s1
6700b960:	02602821 	move	a1,s3
6700b964:	0dc04324 	jal	67010c90 <sprintf>
6700b968:	02803821 	move	a3,s4
6700b96c:	8e509b10 	lw	s0,-25840(s2)
6700b970:	0dc03704 	jal	6700dc10 <open_style_file>
6700b974:	02202021 	move	a0,s1
6700b978:	8e439b10 	lw	v1,-25840(s2)
6700b97c:	ae020044 	sw	v0,68(s0)
6700b980:	8c620044 	lw	v0,68(v1)
6700b984:	10400054 	beqz	v0,6700bad8 <_scene_list_open_style_files+0x1cc>
6700b988:	00000000 	nop
6700b98c:	0dc037c1 	jal	6700df04 <sys_get_app_theme_res_dir>
6700b990:	00000000 	nop
6700b994:	3c0d6701 	lui	t5,0x6701
6700b998:	25b540d4 	addiu	s5,t5,16596
6700b99c:	02602821 	move	a1,s3
6700b9a0:	00403021 	move	a2,v0
6700b9a4:	02202021 	move	a0,s1
6700b9a8:	0dc04324 	jal	67010c90 <sprintf>
6700b9ac:	02a03821 	move	a3,s5
6700b9b0:	8e539b10 	lw	s3,-25840(s2)
6700b9b4:	0dc03704 	jal	6700dc10 <open_style_file>
6700b9b8:	02202021 	move	a0,s1
6700b9bc:	8e4c9b10 	lw	t4,-25840(s2)
6700b9c0:	ae620048 	sw	v0,72(s3)
6700b9c4:	8d8b0048 	lw	t3,72(t4)
6700b9c8:	11600023 	beqz	t3,6700ba58 <_scene_list_open_style_files+0x14c>
6700b9cc:	00000000 	nop
6700b9d0:	0dc03728 	jal	6700dca0 <sys_get_common_theme_res_dir>
6700b9d4:	00000000 	nop
6700b9d8:	3c196701 	lui	t9,0x6701
6700b9dc:	273040dc 	addiu	s0,t9,16604
6700b9e0:	02202021 	move	a0,s1
6700b9e4:	00403021 	move	a2,v0
6700b9e8:	02803821 	move	a3,s4
6700b9ec:	0dc04324 	jal	67010c90 <sprintf>
6700b9f0:	02002821 	move	a1,s0
6700b9f4:	0dc03788 	jal	6700de20 <sty_open_common_pic_res>
6700b9f8:	02202021 	move	a0,s1
6700b9fc:	10400049 	beqz	v0,6700bb24 <_scene_list_open_style_files+0x218>
6700ba00:	00000000 	nop
6700ba04:	0dc037c1 	jal	6700df04 <sys_get_app_theme_res_dir>
6700ba08:	00000000 	nop
6700ba0c:	00403021 	move	a2,v0
6700ba10:	02202021 	move	a0,s1
6700ba14:	02002821 	move	a1,s0
6700ba18:	0dc04324 	jal	67010c90 <sprintf>
6700ba1c:	02a03821 	move	a3,s5
6700ba20:	0dc03794 	jal	6700de50 <sty_open_app_pic_res>
6700ba24:	02202021 	move	a0,s1
6700ba28:	10400059 	beqz	v0,6700bb90 <_scene_list_open_style_files+0x284>
6700ba2c:	24030001 	li	v1,1
6700ba30:	8fbf0238 	lw	ra,568(sp)
6700ba34:	8fb50234 	lw	s5,564(sp)
6700ba38:	8fb40230 	lw	s4,560(sp)
6700ba3c:	8fb3022c 	lw	s3,556(sp)
6700ba40:	8fb20228 	lw	s2,552(sp)
6700ba44:	8fb10224 	lw	s1,548(sp)
6700ba48:	8fb00220 	lw	s0,544(sp)
6700ba4c:	00601021 	move	v0,v1
6700ba50:	03e00008 	jr	ra
6700ba54:	27bd0240 	addiu	sp,sp,576
6700ba58:	0dc042c8 	jal	67010b20 <__errno>
6700ba5c:	3c156701 	lui	s5,0x6701
6700ba60:	0dc042bf 	jal	67010afc <getpid>
6700ba64:	00408021 	move	s0,v0
6700ba68:	8e050000 	lw	a1,0(s0)
6700ba6c:	3c186701 	lui	t8,0x6701
6700ba70:	3c0f6701 	lui	t7,0x6701
6700ba74:	25ee26f8 	addiu	t6,t7,9976
6700ba78:	27044100 	addiu	a0,t8,16640
6700ba7c:	00403021 	move	a2,v0
6700ba80:	26a740e8 	addiu	a3,s5,16616
6700ba84:	241401f7 	li	s4,503
6700ba88:	afb40010 	sw	s4,16(sp)
6700ba8c:	afae0014 	sw	t6,20(sp)
6700ba90:	0dc047e8 	jal	67011fa0 <printf>
6700ba94:	afb10018 	sw	s1,24(sp)
6700ba98:	8e429b10 	lw	v0,-25840(s2)
6700ba9c:	0dc036f0 	jal	6700dbc0 <close_style_file>
6700baa0:	8c440044 	lw	a0,68(v0)
6700baa4:	8e459b10 	lw	a1,-25840(s2)
6700baa8:	aca00044 	sw	zero,68(a1)
6700baac:	00001821 	move	v1,zero
6700bab0:	8fbf0238 	lw	ra,568(sp)
6700bab4:	8fb50234 	lw	s5,564(sp)
6700bab8:	8fb40230 	lw	s4,560(sp)
6700babc:	8fb3022c 	lw	s3,556(sp)
6700bac0:	8fb20228 	lw	s2,552(sp)
6700bac4:	8fb10224 	lw	s1,548(sp)
6700bac8:	8fb00220 	lw	s0,544(sp)
6700bacc:	00601021 	move	v0,v1
6700bad0:	03e00008 	jr	ra
6700bad4:	27bd0240 	addiu	sp,sp,576
6700bad8:	0dc042c8 	jal	67010b20 <__errno>
6700badc:	00000000 	nop
6700bae0:	0dc042bf 	jal	67010afc <getpid>
6700bae4:	00409021 	move	s2,v0
6700bae8:	8e450000 	lw	a1,0(s2)
6700baec:	3c066701 	lui	a2,0x6701
6700baf0:	3c096701 	lui	t1,0x6701
6700baf4:	3c076701 	lui	a3,0x6701
6700baf8:	24c44100 	addiu	a0,a2,16640
6700bafc:	240a01ee 	li	t2,494
6700bb00:	252826f8 	addiu	t0,t1,9976
6700bb04:	00403021 	move	a2,v0
6700bb08:	24e740e8 	addiu	a3,a3,16616
6700bb0c:	afaa0010 	sw	t2,16(sp)
6700bb10:	afa80014 	sw	t0,20(sp)
6700bb14:	0dc047e8 	jal	67011fa0 <printf>
6700bb18:	afb10018 	sw	s1,24(sp)
6700bb1c:	1000ffe4 	b	6700bab0 <_scene_list_open_style_files+0x1a4>
6700bb20:	00001821 	move	v1,zero
6700bb24:	0dc042c8 	jal	67010b20 <__errno>
6700bb28:	00000000 	nop
6700bb2c:	0dc042bf 	jal	67010afc <getpid>
6700bb30:	00409821 	move	s3,v0
6700bb34:	00403021 	move	a2,v0
6700bb38:	8e650000 	lw	a1,0(s3)
6700bb3c:	3c046701 	lui	a0,0x6701
6700bb40:	3c086701 	lui	t0,0x6701
6700bb44:	3c026701 	lui	v0,0x6701
6700bb48:	240301ff 	li	v1,511
6700bb4c:	245f26f8 	addiu	ra,v0,9976
6700bb50:	24844140 	addiu	a0,a0,16704
6700bb54:	250740e8 	addiu	a3,t0,16616
6700bb58:	afa30010 	sw	v1,16(sp)
6700bb5c:	afbf0014 	sw	ra,20(sp)
6700bb60:	0dc047e8 	jal	67011fa0 <printf>
6700bb64:	afb10018 	sw	s1,24(sp)
6700bb68:	8e519b10 	lw	s1,-25840(s2)
6700bb6c:	0dc036f0 	jal	6700dbc0 <close_style_file>
6700bb70:	8e240048 	lw	a0,72(s1)
6700bb74:	8e429b10 	lw	v0,-25840(s2)
6700bb78:	8c440044 	lw	a0,68(v0)
6700bb7c:	0dc036f0 	jal	6700dbc0 <close_style_file>
6700bb80:	ac400048 	sw	zero,72(v0)
6700bb84:	8e459b10 	lw	a1,-25840(s2)
6700bb88:	1000ffc8 	b	6700baac <_scene_list_open_style_files+0x1a0>
6700bb8c:	aca00044 	sw	zero,68(a1)
6700bb90:	0dc042c8 	jal	67010b20 <__errno>
6700bb94:	00000000 	nop
6700bb98:	0dc042bf 	jal	67010afc <getpid>
6700bb9c:	0040a021 	move	s4,v0
6700bba0:	8e850000 	lw	a1,0(s4)
6700bba4:	3c066701 	lui	a2,0x6701
6700bba8:	3c0a6701 	lui	t2,0x6701
6700bbac:	3c076701 	lui	a3,0x6701
6700bbb0:	24c44140 	addiu	a0,a2,16704
6700bbb4:	240b0207 	li	t3,519
6700bbb8:	254926f8 	addiu	t1,t2,9976
6700bbbc:	00403021 	move	a2,v0
6700bbc0:	24e740e8 	addiu	a3,a3,16616
6700bbc4:	afab0010 	sw	t3,16(sp)
6700bbc8:	afa90014 	sw	t1,20(sp)
6700bbcc:	0dc047e8 	jal	67011fa0 <printf>
6700bbd0:	afb10018 	sw	s1,24(sp)
6700bbd4:	0dc0378e 	jal	6700de38 <sty_close_common_pic_res>
6700bbd8:	00000000 	nop
6700bbdc:	1000ffe3 	b	6700bb6c <_scene_list_open_style_files+0x260>
6700bbe0:	8e519b10 	lw	s1,-25840(s2)

6700bbe4 <_scene_list_close_style_files>:
6700bbe4:	27bdffe0 	addiu	sp,sp,-32
6700bbe8:	afb00018 	sw	s0,24(sp)
6700bbec:	afbf001c 	sw	ra,28(sp)
6700bbf0:	3c106702 	lui	s0,0x6702
6700bbf4:	8e039b10 	lw	v1,-25840(s0)
6700bbf8:	8c620048 	lw	v0,72(v1)
6700bbfc:	14400032 	bnez	v0,6700bcc8 <_scene_list_close_style_files+0xe4>
6700bc00:	00402021 	move	a0,v0
6700bc04:	8c650044 	lw	a1,68(v1)
6700bc08:	14a0002b 	bnez	a1,6700bcb8 <_scene_list_close_style_files+0xd4>
6700bc0c:	00a02021 	move	a0,a1
6700bc10:	0dc0378e 	jal	6700de38 <sty_close_common_pic_res>
6700bc14:	00000000 	nop
6700bc18:	14400017 	bnez	v0,6700bc78 <_scene_list_close_style_files+0x94>
6700bc1c:	00000000 	nop
6700bc20:	0dc042c8 	jal	67010b20 <__errno>
6700bc24:	00000000 	nop
6700bc28:	0dc042bf 	jal	67010afc <getpid>
6700bc2c:	00408021 	move	s0,v0
6700bc30:	3c046701 	lui	a0,0x6701
6700bc34:	3c076701 	lui	a3,0x6701
6700bc38:	8e050000 	lw	a1,0(s0)
6700bc3c:	24844174 	addiu	a0,a0,16756
6700bc40:	00403021 	move	a2,v0
6700bc44:	24e740e8 	addiu	a3,a3,16616
6700bc48:	2403022f 	li	v1,559
6700bc4c:	3c096701 	lui	t1,0x6701
6700bc50:	25282718 	addiu	t0,t1,10008
6700bc54:	afa30010 	sw	v1,16(sp)
6700bc58:	0dc047e8 	jal	67011fa0 <printf>
6700bc5c:	afa80014 	sw	t0,20(sp)
6700bc60:	00001821 	move	v1,zero
6700bc64:	8fbf001c 	lw	ra,28(sp)
6700bc68:	8fb00018 	lw	s0,24(sp)
6700bc6c:	00601021 	move	v0,v1
6700bc70:	03e00008 	jr	ra
6700bc74:	27bd0020 	addiu	sp,sp,32
6700bc78:	0dc0379a 	jal	6700de68 <sty_close_app_pic_res>
6700bc7c:	00000000 	nop
6700bc80:	1440fff8 	bnez	v0,6700bc64 <_scene_list_close_style_files+0x80>
6700bc84:	24030001 	li	v1,1
6700bc88:	0dc042c8 	jal	67010b20 <__errno>
6700bc8c:	00000000 	nop
6700bc90:	0dc042bf 	jal	67010afc <getpid>
6700bc94:	00408021 	move	s0,v0
6700bc98:	3c066701 	lui	a2,0x6701
6700bc9c:	3c036701 	lui	v1,0x6701
6700bca0:	8e050000 	lw	a1,0(s0)
6700bca4:	24c441c0 	addiu	a0,a2,16832
6700bca8:	246740e8 	addiu	a3,v1,16616
6700bcac:	00403021 	move	a2,v0
6700bcb0:	1000ffe6 	b	6700bc4c <_scene_list_close_style_files+0x68>
6700bcb4:	24030235 	li	v1,565
6700bcb8:	0dc036f0 	jal	6700dbc0 <close_style_file>
6700bcbc:	00000000 	nop
6700bcc0:	1000ffd3 	b	6700bc10 <_scene_list_close_style_files+0x2c>
6700bcc4:	00000000 	nop
6700bcc8:	0dc036f0 	jal	6700dbc0 <close_style_file>
6700bccc:	00000000 	nop
6700bcd0:	1000ffcc 	b	6700bc04 <_scene_list_close_style_files+0x20>
6700bcd4:	8e039b10 	lw	v1,-25840(s0)

6700bcd8 <_scene_list_open_theme>:
6700bcd8:	27bdffd8 	addiu	sp,sp,-40
6700bcdc:	afb1001c 	sw	s1,28(sp)
6700bce0:	afbf0024 	sw	ra,36(sp)
6700bce4:	afb20020 	sw	s2,32(sp)
6700bce8:	0dc037b8 	jal	6700dee0 <sty_get_view_rotation>
6700bcec:	afb00018 	sw	s0,24(sp)
6700bcf0:	384500b4 	xori	a1,v0,0xb4
6700bcf4:	2ca30001 	sltiu	v1,a1,1
6700bcf8:	2c440001 	sltiu	a0,v0,1
6700bcfc:	00408821 	move	s1,v0
6700bd00:	00831025 	or	v0,a0,v1
6700bd04:	1040000d 	beqz	v0,6700bd3c <_scene_list_open_theme+0x64>
6700bd08:	3c126702 	lui	s2,0x6702
6700bd0c:	8e509b10 	lw	s0,-25840(s2)
6700bd10:	8e040044 	lw	a0,68(s0)
6700bd14:	14800053 	bnez	a0,6700be64 <_scene_list_open_theme+0x18c>
6700bd18:	3c0709ef 	lui	a3,0x9ef
6700bd1c:	8e040048 	lw	a0,72(s0)
6700bd20:	1080000d 	beqz	a0,6700bd58 <_scene_list_open_theme+0x80>
6700bd24:	34e5ce91 	ori	a1,a3,0xce91
6700bd28:	0dc036f4 	jal	6700dbd0 <load_scene>
6700bd2c:	00000000 	nop
6700bd30:	ae020004 	sw	v0,4(s0)
6700bd34:	10000008 	b	6700bd58 <_scene_list_open_theme+0x80>
6700bd38:	8e509b10 	lw	s0,-25840(s2)
6700bd3c:	8e509b10 	lw	s0,-25840(s2)
6700bd40:	8e040044 	lw	a0,68(s0)
6700bd44:	1480003a 	bnez	a0,6700be30 <_scene_list_open_theme+0x158>
6700bd48:	3c08220f 	lui	t0,0x220f
6700bd4c:	8e040048 	lw	a0,72(s0)
6700bd50:	1480003f 	bnez	a0,6700be50 <_scene_list_open_theme+0x178>
6700bd54:	3c09ca12 	lui	t1,0xca12
6700bd58:	8e040008 	lw	a0,8(s0)
6700bd5c:	10800004 	beqz	a0,6700bd70 <_scene_list_open_theme+0x98>
6700bd60:	3c126702 	lui	s2,0x6702
6700bd64:	8e0a0004 	lw	t2,4(s0)
6700bd68:	15400018 	bnez	t2,6700bdcc <_scene_list_open_theme+0xf4>
6700bd6c:	00000000 	nop
6700bd70:	0dc042c8 	jal	67010b20 <__errno>
6700bd74:	00000000 	nop
6700bd78:	0dc042bf 	jal	67010afc <getpid>
6700bd7c:	00408021 	move	s0,v0
6700bd80:	8e050000 	lw	a1,0(s0)
6700bd84:	3c0f6701 	lui	t7,0x6701
6700bd88:	3c0e6701 	lui	t6,0x6701
6700bd8c:	3c0c6701 	lui	t4,0x6701
6700bd90:	240d025e 	li	t5,606
6700bd94:	258b2738 	addiu	t3,t4,10040
6700bd98:	25e44208 	addiu	a0,t7,16904
6700bd9c:	00403021 	move	a2,v0
6700bda0:	25c740e8 	addiu	a3,t6,16616
6700bda4:	afad0010 	sw	t5,16(sp)
6700bda8:	0dc047e8 	jal	67011fa0 <printf>
6700bdac:	afab0014 	sw	t3,20(sp)
6700bdb0:	8fbf0024 	lw	ra,36(sp)
6700bdb4:	8fb20020 	lw	s2,32(sp)
6700bdb8:	8fb1001c 	lw	s1,28(sp)
6700bdbc:	8fb00018 	lw	s0,24(sp)
6700bdc0:	00001021 	move	v0,zero
6700bdc4:	03e00008 	jr	ra
6700bdc8:	27bd0028 	addiu	sp,sp,40
6700bdcc:	0dc037a6 	jal	6700de98 <sty_set_common_scene>
6700bdd0:	00000000 	nop
6700bdd4:	8e469b10 	lw	a2,-25840(s2)
6700bdd8:	0dc037a0 	jal	6700de80 <sty_set_app_scene>
6700bddc:	8cc40004 	lw	a0,4(a2)
6700bde0:	8e459b10 	lw	a1,-25840(s2)
6700bde4:	8ca20004 	lw	v0,4(a1)
6700bde8:	80430007 	lb	v1,7(v0)
6700bdec:	80440005 	lb	a0,5(v0)
6700bdf0:	905f0004 	lbu	ra,4(v0)
6700bdf4:	90580006 	lbu	t8,6(v0)
6700bdf8:	00039200 	sll	s2,v1,0x8
6700bdfc:	0004ca00 	sll	t9,a0,0x8
6700be00:	033f2025 	or	a0,t9,ra
6700be04:	0dc03749 	jal	6700dd24 <sty_set_screen_size>
6700be08:	02582825 	or	a1,s2,t8
6700be0c:	0dc037bb 	jal	6700deec <sty_set_screen_rotation>
6700be10:	02202021 	move	a0,s1
6700be14:	8fbf0024 	lw	ra,36(sp)
6700be18:	8fb20020 	lw	s2,32(sp)
6700be1c:	8fb1001c 	lw	s1,28(sp)
6700be20:	8fb00018 	lw	s0,24(sp)
6700be24:	24020001 	li	v0,1
6700be28:	03e00008 	jr	ra
6700be2c:	27bd0028 	addiu	sp,sp,40
6700be30:	0dc036f4 	jal	6700dbd0 <load_scene>
6700be34:	3505bd5a 	ori	a1,t0,0xbd5a
6700be38:	ae020008 	sw	v0,8(s0)
6700be3c:	8e509b10 	lw	s0,-25840(s2)
6700be40:	8e040048 	lw	a0,72(s0)
6700be44:	5080ffc5 	beqzl	a0,6700bd5c <_scene_list_open_theme+0x84>
6700be48:	8e040008 	lw	a0,8(s0)
6700be4c:	3c09ca12 	lui	t1,0xca12
6700be50:	0dc036f4 	jal	6700dbd0 <load_scene>
6700be54:	35259017 	ori	a1,t1,0x9017
6700be58:	ae020004 	sw	v0,4(s0)
6700be5c:	1000ffbe 	b	6700bd58 <_scene_list_open_theme+0x80>
6700be60:	8e509b10 	lw	s0,-25840(s2)
6700be64:	3c065b65 	lui	a2,0x5b65
6700be68:	0dc036f4 	jal	6700dbd0 <load_scene>
6700be6c:	34c592b2 	ori	a1,a2,0x92b2
6700be70:	ae020008 	sw	v0,8(s0)
6700be74:	8e509b10 	lw	s0,-25840(s2)
6700be78:	3c0709ef 	lui	a3,0x9ef
6700be7c:	8e040048 	lw	a0,72(s0)
6700be80:	1080ffb5 	beqz	a0,6700bd58 <_scene_list_open_theme+0x80>
6700be84:	34e5ce91 	ori	a1,a3,0xce91
6700be88:	1000ffa7 	b	6700bd28 <_scene_list_open_theme+0x50>
6700be8c:	00000000 	nop

6700be90 <_scene_list_close_theme>:
6700be90:	27bdffe8 	addiu	sp,sp,-24
6700be94:	afb00010 	sw	s0,16(sp)
6700be98:	3c106702 	lui	s0,0x6702
6700be9c:	8e059b10 	lw	a1,-25840(s0)
6700bea0:	afbf0014 	sw	ra,20(sp)
6700bea4:	0dc036f8 	jal	6700dbe0 <free_scene>
6700bea8:	8ca40008 	lw	a0,8(a1)
6700beac:	8e029b10 	lw	v0,-25840(s0)
6700beb0:	8c440004 	lw	a0,4(v0)
6700beb4:	0dc036f8 	jal	6700dbe0 <free_scene>
6700beb8:	ac400008 	sw	zero,8(v0)
6700bebc:	8e039b10 	lw	v1,-25840(s0)
6700bec0:	8fbf0014 	lw	ra,20(sp)
6700bec4:	8fb00010 	lw	s0,16(sp)
6700bec8:	24020001 	li	v0,1
6700becc:	27bd0018 	addiu	sp,sp,24
6700bed0:	03e00008 	jr	ra
6700bed4:	ac600004 	sw	zero,4(v1)

6700bed8 <_scene_list_open_str_res>:
6700bed8:	27bdfdd0 	addiu	sp,sp,-560
6700bedc:	afbf0228 	sw	ra,552(sp)
6700bee0:	afb10224 	sw	s1,548(sp)
6700bee4:	0dc0372e 	jal	6700dcb8 <sys_get_common_string_res_dir>
6700bee8:	afb00220 	sw	s0,544(sp)
6700beec:	0dc037c7 	jal	6700df1c <sys_get_cur_language_codes>
6700bef0:	00408021 	move	s0,v0
6700bef4:	3c036701 	lui	v1,0x6701
6700bef8:	24714258 	addiu	s1,v1,16984
6700befc:	3c076701 	lui	a3,0x6701
6700bf00:	27a40020 	addiu	a0,sp,32
6700bf04:	02003021 	move	a2,s0
6700bf08:	24e740c8 	addiu	a3,a3,16584
6700bf0c:	02202821 	move	a1,s1
6700bf10:	0dc04324 	jal	67010c90 <sprintf>
6700bf14:	afa20010 	sw	v0,16(sp)
6700bf18:	0dc0378b 	jal	6700de2c <sty_open_common_str_res>
6700bf1c:	27a40020 	addiu	a0,sp,32
6700bf20:	14400019 	bnez	v0,6700bf88 <_scene_list_open_str_res+0xb0>
6700bf24:	00000000 	nop
6700bf28:	0dc042c8 	jal	67010b20 <__errno>
6700bf2c:	00000000 	nop
6700bf30:	0dc042bf 	jal	67010afc <getpid>
6700bf34:	00408821 	move	s1,v0
6700bf38:	00403021 	move	a2,v0
6700bf3c:	3c046701 	lui	a0,0x6701
6700bf40:	3c026701 	lui	v0,0x6701
6700bf44:	8e250000 	lw	a1,0(s1)
6700bf48:	24844140 	addiu	a0,a0,16704
6700bf4c:	244740e8 	addiu	a3,v0,16616
6700bf50:	24030286 	li	v1,646
6700bf54:	3c0c6701 	lui	t4,0x6701
6700bf58:	27aa0020 	addiu	t2,sp,32
6700bf5c:	258b2750 	addiu	t3,t4,10064
6700bf60:	afa30010 	sw	v1,16(sp)
6700bf64:	afab0014 	sw	t3,20(sp)
6700bf68:	0dc047e8 	jal	67011fa0 <printf>
6700bf6c:	afaa0018 	sw	t2,24(sp)
6700bf70:	8fbf0228 	lw	ra,552(sp)
6700bf74:	8fb10224 	lw	s1,548(sp)
6700bf78:	8fb00220 	lw	s0,544(sp)
6700bf7c:	00001021 	move	v0,zero
6700bf80:	03e00008 	jr	ra
6700bf84:	27bd0230 	addiu	sp,sp,560
6700bf88:	0dc037c4 	jal	6700df10 <sys_get_app_string_res_dir>
6700bf8c:	00000000 	nop
6700bf90:	0dc037c7 	jal	6700df1c <sys_get_cur_language_codes>
6700bf94:	00408021 	move	s0,v0
6700bf98:	3c086701 	lui	t0,0x6701
6700bf9c:	02202821 	move	a1,s1
6700bfa0:	02003021 	move	a2,s0
6700bfa4:	250740d4 	addiu	a3,t0,16596
6700bfa8:	27a40020 	addiu	a0,sp,32
6700bfac:	0dc04324 	jal	67010c90 <sprintf>
6700bfb0:	afa20010 	sw	v0,16(sp)
6700bfb4:	0dc03797 	jal	6700de5c <sty_open_app_str_res>
6700bfb8:	27a40020 	addiu	a0,sp,32
6700bfbc:	1440000d 	bnez	v0,6700bff4 <_scene_list_open_str_res+0x11c>
6700bfc0:	24040001 	li	a0,1
6700bfc4:	0dc042c8 	jal	67010b20 <__errno>
6700bfc8:	00000000 	nop
6700bfcc:	0dc042bf 	jal	67010afc <getpid>
6700bfd0:	00408821 	move	s1,v0
6700bfd4:	3c066701 	lui	a2,0x6701
6700bfd8:	3c096701 	lui	t1,0x6701
6700bfdc:	8e250000 	lw	a1,0(s1)
6700bfe0:	24c44140 	addiu	a0,a2,16704
6700bfe4:	252740e8 	addiu	a3,t1,16616
6700bfe8:	00403021 	move	a2,v0
6700bfec:	1000ffd9 	b	6700bf54 <_scene_list_open_str_res+0x7c>
6700bff0:	24030290 	li	v1,656
6700bff4:	0dc037a9 	jal	6700dea4 <sty_set_text_encoding>
6700bff8:	00000000 	nop
6700bffc:	0dc037ca 	jal	6700df28 <sys_get_cur_language_id>
6700c000:	00000000 	nop
6700c004:	0dc047a8 	jal	67011ea0 <gui_set_language_mode>
6700c008:	00402021 	move	a0,v0
6700c00c:	8fbf0228 	lw	ra,552(sp)
6700c010:	8fb10224 	lw	s1,548(sp)
6700c014:	8fb00220 	lw	s0,544(sp)
6700c018:	24020001 	li	v0,1
6700c01c:	03e00008 	jr	ra
6700c020:	27bd0230 	addiu	sp,sp,560

6700c024 <_scene_list_close_str_res>:
6700c024:	27bdffe0 	addiu	sp,sp,-32
6700c028:	afbf001c 	sw	ra,28(sp)
6700c02c:	0dc03791 	jal	6700de44 <sty_close_common_str_res>
6700c030:	afb00018 	sw	s0,24(sp)
6700c034:	14400017 	bnez	v0,6700c094 <_scene_list_close_str_res+0x70>
6700c038:	00000000 	nop
6700c03c:	0dc042c8 	jal	67010b20 <__errno>
6700c040:	00000000 	nop
6700c044:	0dc042bf 	jal	67010afc <getpid>
6700c048:	00408021 	move	s0,v0
6700c04c:	3c046701 	lui	a0,0x6701
6700c050:	3c076701 	lui	a3,0x6701
6700c054:	8e050000 	lw	a1,0(s0)
6700c058:	24844268 	addiu	a0,a0,17000
6700c05c:	00403021 	move	a2,v0
6700c060:	24e740e8 	addiu	a3,a3,16616
6700c064:	2403029f 	li	v1,671
6700c068:	3c096701 	lui	t1,0x6701
6700c06c:	2528276c 	addiu	t0,t1,10092
6700c070:	afa30010 	sw	v1,16(sp)
6700c074:	0dc047e8 	jal	67011fa0 <printf>
6700c078:	afa80014 	sw	t0,20(sp)
6700c07c:	00001821 	move	v1,zero
6700c080:	8fbf001c 	lw	ra,28(sp)
6700c084:	8fb00018 	lw	s0,24(sp)
6700c088:	00601021 	move	v0,v1
6700c08c:	03e00008 	jr	ra
6700c090:	27bd0020 	addiu	sp,sp,32
6700c094:	0dc0379d 	jal	6700de74 <sty_close_app_str_res>
6700c098:	00000000 	nop
6700c09c:	1440fff8 	bnez	v0,6700c080 <_scene_list_close_str_res+0x5c>
6700c0a0:	24030001 	li	v1,1
6700c0a4:	0dc042c8 	jal	67010b20 <__errno>
6700c0a8:	00000000 	nop
6700c0ac:	0dc042bf 	jal	67010afc <getpid>
6700c0b0:	00408021 	move	s0,v0
6700c0b4:	00403021 	move	a2,v0
6700c0b8:	3c036701 	lui	v1,0x6701
6700c0bc:	3c026701 	lui	v0,0x6701
6700c0c0:	8e050000 	lw	a1,0(s0)
6700c0c4:	246442b0 	addiu	a0,v1,17072
6700c0c8:	244740e8 	addiu	a3,v0,16616
6700c0cc:	1000ffe6 	b	6700c068 <_scene_list_close_str_res+0x44>
6700c0d0:	240302a5 	li	v1,677

6700c0d4 <_scene_list_delete_bg_bitmap>:
6700c0d4:	27bdffe8 	addiu	sp,sp,-24
6700c0d8:	afb00010 	sw	s0,16(sp)
6700c0dc:	afbf0014 	sw	ra,20(sp)
6700c0e0:	3c106702 	lui	s0,0x6702
6700c0e4:	8e039b10 	lw	v1,-25840(s0)
6700c0e8:	00002821 	move	a1,zero
6700c0ec:	8c620038 	lw	v0,56(v1)
6700c0f0:	14400006 	bnez	v0,6700c10c <_scene_list_delete_bg_bitmap+0x38>
6700c0f4:	00402021 	move	a0,v0
6700c0f8:	8fbf0014 	lw	ra,20(sp)
6700c0fc:	8fb00010 	lw	s0,16(sp)
6700c100:	00a01021 	move	v0,a1
6700c104:	03e00008 	jr	ra
6700c108:	27bd0018 	addiu	sp,sp,24
6700c10c:	0dc037b5 	jal	6700ded4 <sty_delete_bitmap>
6700c110:	00000000 	nop
6700c114:	8e049b10 	lw	a0,-25840(s0)
6700c118:	24050001 	li	a1,1
6700c11c:	8fbf0014 	lw	ra,20(sp)
6700c120:	8fb00010 	lw	s0,16(sp)
6700c124:	00a01021 	move	v0,a1
6700c128:	27bd0018 	addiu	sp,sp,24
6700c12c:	03e00008 	jr	ra
6700c130:	ac800038 	sw	zero,56(a0)

6700c134 <_scene_list_load_resources>:
6700c134:	27bdffd0 	addiu	sp,sp,-48
6700c138:	afbf0028 	sw	ra,40(sp)
6700c13c:	afb30024 	sw	s3,36(sp)
6700c140:	afb20020 	sw	s2,32(sp)
6700c144:	afb1001c 	sw	s1,28(sp)
6700c148:	3c126702 	lui	s2,0x6702
6700c14c:	afb00018 	sw	s0,24(sp)
6700c150:	8e509b10 	lw	s0,-25840(s2)
6700c154:	3c13d344 	lui	s3,0xd344
6700c158:	8e040008 	lw	a0,8(s0)
6700c15c:	0dc036fc 	jal	6700dbf0 <get_scene_child>
6700c160:	366592b2 	ori	a1,s3,0x92b2
6700c164:	8e519b10 	lw	s1,-25840(s2)
6700c168:	3c0349fd 	lui	v1,0x49fd
6700c16c:	8e240004 	lw	a0,4(s1)
6700c170:	3465cac0 	ori	a1,v1,0xcac0
6700c174:	0dc036fc 	jal	6700dbf0 <get_scene_child>
6700c178:	ae020034 	sw	v0,52(s0)
6700c17c:	8e509b10 	lw	s0,-25840(s2)
6700c180:	3c0521ae 	lui	a1,0x21ae
6700c184:	8e040004 	lw	a0,4(s0)
6700c188:	ae22003c 	sw	v0,60(s1)
6700c18c:	0dc036fc 	jal	6700dbf0 <get_scene_child>
6700c190:	34a5a382 	ori	a1,a1,0xa382
6700c194:	8e519b10 	lw	s1,-25840(s2)
6700c198:	ae020040 	sw	v0,64(s0)
6700c19c:	8e220034 	lw	v0,52(s1)
6700c1a0:	10400019 	beqz	v0,6700c208 <_scene_list_load_resources+0xd4>
6700c1a4:	00000000 	nop
6700c1a8:	8e24003c 	lw	a0,60(s1)
6700c1ac:	10800016 	beqz	a0,6700c208 <_scene_list_load_resources+0xd4>
6700c1b0:	00000000 	nop
6700c1b4:	8e260040 	lw	a2,64(s1)
6700c1b8:	10c00013 	beqz	a2,6700c208 <_scene_list_load_resources+0xd4>
6700c1bc:	00000000 	nop
6700c1c0:	8e2b0038 	lw	t3,56(s1)
6700c1c4:	11600022 	beqz	t3,6700c250 <_scene_list_load_resources+0x11c>
6700c1c8:	3c0e6701 	lui	t6,0x6701
6700c1cc:	0dc03035 	jal	6700c0d4 <_scene_list_delete_bg_bitmap>
6700c1d0:	00000000 	nop
6700c1d4:	8e519b10 	lw	s1,-25840(s2)
6700c1d8:	8e2c0038 	lw	t4,56(s1)
6700c1dc:	1180001c 	beqz	t4,6700c250 <_scene_list_load_resources+0x11c>
6700c1e0:	3c0e6701 	lui	t6,0x6701
6700c1e4:	00002021 	move	a0,zero
6700c1e8:	8fbf0028 	lw	ra,40(sp)
6700c1ec:	8fb30024 	lw	s3,36(sp)
6700c1f0:	8fb20020 	lw	s2,32(sp)
6700c1f4:	8fb1001c 	lw	s1,28(sp)
6700c1f8:	8fb00018 	lw	s0,24(sp)
6700c1fc:	00801021 	move	v0,a0
6700c200:	03e00008 	jr	ra
6700c204:	27bd0030 	addiu	sp,sp,48
6700c208:	0dc042c8 	jal	67010b20 <__errno>
6700c20c:	00000000 	nop
6700c210:	0dc042bf 	jal	67010afc <getpid>
6700c214:	00409021 	move	s2,v0
6700c218:	8e450000 	lw	a1,0(s2)
6700c21c:	3c0a6701 	lui	t2,0x6701
6700c220:	3c086701 	lui	t0,0x6701
6700c224:	3c076701 	lui	a3,0x6701
6700c228:	00403021 	move	a2,v0
6700c22c:	2409033d 	li	t1,829
6700c230:	25022788 	addiu	v0,t0,10120
6700c234:	25444308 	addiu	a0,t2,17160
6700c238:	24e740e8 	addiu	a3,a3,16616
6700c23c:	afa90010 	sw	t1,16(sp)
6700c240:	0dc047e8 	jal	67011fa0 <printf>
6700c244:	afa20014 	sw	v0,20(sp)
6700c248:	1000ffe7 	b	6700c1e8 <_scene_list_load_resources+0xb4>
6700c24c:	00002021 	move	a0,zero
6700c250:	0dc0375b 	jal	6700dd6c <get_user_bg_pic>
6700c254:	25c442f8 	addiu	a0,t6,17144
6700c258:	8e509b10 	lw	s0,-25840(s2)
6700c25c:	ae220038 	sw	v0,56(s1)
6700c260:	8e0d0038 	lw	t5,56(s0)
6700c264:	51a00016 	beqzl	t5,6700c2c0 <_scene_list_load_resources+0x18c>
6700c268:	8e040008 	lw	a0,8(s0)
6700c26c:	8e459b10 	lw	a1,-25840(s2)
6700c270:	8ca20038 	lw	v0,56(a1)
6700c274:	1440ffdc 	bnez	v0,6700c1e8 <_scene_list_load_resources+0xb4>
6700c278:	24040001 	li	a0,1
6700c27c:	0dc042c8 	jal	67010b20 <__errno>
6700c280:	3c106701 	lui	s0,0x6701
6700c284:	0dc042bf 	jal	67010afc <getpid>
6700c288:	00409021 	move	s2,v0
6700c28c:	3c036701 	lui	v1,0x6701
6700c290:	246740e8 	addiu	a3,v1,16616
6700c294:	3c086701 	lui	t0,0x6701
6700c298:	240302c4 	li	v1,708
6700c29c:	8e450000 	lw	a1,0(s2)
6700c2a0:	00403021 	move	a2,v0
6700c2a4:	26044344 	addiu	a0,s0,17220
6700c2a8:	afa30010 	sw	v1,16(sp)
6700c2ac:	250227a4 	addiu	v0,t0,10148
6700c2b0:	0dc047e8 	jal	67011fa0 <printf>
6700c2b4:	afa20014 	sw	v0,20(sp)
6700c2b8:	1000ffcb 	b	6700c1e8 <_scene_list_load_resources+0xb4>
6700c2bc:	00002021 	move	a0,zero
6700c2c0:	0dc036fc 	jal	6700dbf0 <get_scene_child>
6700c2c4:	366592b2 	ori	a1,s3,0x92b2
6700c2c8:	8e519b10 	lw	s1,-25840(s2)
6700c2cc:	ae020034 	sw	v0,52(s0)
6700c2d0:	8e220034 	lw	v0,52(s1)
6700c2d4:	5440000f 	bnezl	v0,6700c314 <_scene_list_load_resources+0x1e0>
6700c2d8:	905f0013 	lbu	ra,19(v0)
6700c2dc:	0dc042c8 	jal	67010b20 <__errno>
6700c2e0:	3c136701 	lui	s3,0x6701
6700c2e4:	0dc042bf 	jal	67010afc <getpid>
6700c2e8:	00408821 	move	s1,v0
6700c2ec:	8e250000 	lw	a1,0(s1)
6700c2f0:	3c0f6701 	lui	t7,0x6701
6700c2f4:	3c086701 	lui	t0,0x6701
6700c2f8:	00403021 	move	a2,v0
6700c2fc:	240302ba 	li	v1,698
6700c300:	26644388 	addiu	a0,s3,17288
6700c304:	25e740e8 	addiu	a3,t7,16616
6700c308:	250227a4 	addiu	v0,t0,10148
6700c30c:	1000ffe8 	b	6700c2b0 <_scene_list_load_resources+0x17c>
6700c310:	afa30010 	sw	v1,16(sp)
6700c314:	90590012 	lbu	t9,18(v0)
6700c318:	001fc200 	sll	t8,ra,0x8
6700c31c:	0dc037b2 	jal	6700dec8 <sty_create_bitmap>
6700c320:	03192025 	or	a0,t8,t9
6700c324:	1000ffd1 	b	6700c26c <_scene_list_load_resources+0x138>
6700c328:	ae220038 	sw	v0,56(s1)

6700c32c <_scene_list_set_default_font>:
6700c32c:	27bdffd0 	addiu	sp,sp,-48
6700c330:	afb10024 	sw	s1,36(sp)
6700c334:	afbf0028 	sw	ra,40(sp)
6700c338:	afb00020 	sw	s0,32(sp)
6700c33c:	3c116702 	lui	s1,0x6702
6700c340:	8e309b10 	lw	s0,-25840(s1)
6700c344:	afa00018 	sw	zero,24(sp)
6700c348:	8e02000c 	lw	v0,12(s0)
6700c34c:	18400007 	blez	v0,6700c36c <_scene_list_set_default_font+0x40>
6700c350:	00001821 	move	v1,zero
6700c354:	8fbf0028 	lw	ra,40(sp)
6700c358:	8fb10024 	lw	s1,36(sp)
6700c35c:	8fb00020 	lw	s0,32(sp)
6700c360:	00601021 	move	v0,v1
6700c364:	03e00008 	jr	ra
6700c368:	27bd0030 	addiu	sp,sp,48
6700c36c:	0dc037d3 	jal	6700df4c <sys_get_default_font_file>
6700c370:	00000000 	nop
6700c374:	00402021 	move	a0,v0
6700c378:	0dc047ab 	jal	67011eac <gui_create_font>
6700c37c:	24050010 	li	a1,16
6700c380:	8e239b10 	lw	v1,-25840(s1)
6700c384:	ae02000c 	sw	v0,12(s0)
6700c388:	8c65000c 	lw	a1,12(v1)
6700c38c:	04a00017 	bltz	a1,6700c3ec <_scene_list_set_default_font+0xc0>
6700c390:	00a02021 	move	a0,a1
6700c394:	0dc047c9 	jal	67011f24 <gui_dc_set_default_fontface>
6700c398:	00000000 	nop
6700c39c:	0441ffed 	bgez	v0,6700c354 <_scene_list_set_default_font+0x28>
6700c3a0:	24030001 	li	v1,1
6700c3a4:	0dc042c8 	jal	67010b20 <__errno>
6700c3a8:	00000000 	nop
6700c3ac:	0dc042bf 	jal	67010afc <getpid>
6700c3b0:	00408821 	move	s1,v0
6700c3b4:	8e250000 	lw	a1,0(s1)
6700c3b8:	3c0f6701 	lui	t7,0x6701
6700c3bc:	3c0e6701 	lui	t6,0x6701
6700c3c0:	3c0c6701 	lui	t4,0x6701
6700c3c4:	240d0319 	li	t5,793
6700c3c8:	258b27c0 	addiu	t3,t4,10176
6700c3cc:	25e443c8 	addiu	a0,t7,17352
6700c3d0:	00403021 	move	a2,v0
6700c3d4:	25c740e8 	addiu	a3,t6,16616
6700c3d8:	afad0010 	sw	t5,16(sp)
6700c3dc:	0dc047e8 	jal	67011fa0 <printf>
6700c3e0:	afab0014 	sw	t3,20(sp)
6700c3e4:	1000ffdb 	b	6700c354 <_scene_list_set_default_font+0x28>
6700c3e8:	00001821 	move	v1,zero
6700c3ec:	0dc042c8 	jal	67010b20 <__errno>
6700c3f0:	00000000 	nop
6700c3f4:	0dc042bf 	jal	67010afc <getpid>
6700c3f8:	00408021 	move	s0,v0
6700c3fc:	8e050000 	lw	a1,0(s0)
6700c400:	3c096701 	lui	t1,0x6701
6700c404:	3c066701 	lui	a2,0x6701
6700c408:	3c076701 	lui	a3,0x6701
6700c40c:	24c44410 	addiu	a0,a2,17424
6700c410:	240a030b 	li	t2,779
6700c414:	252827c0 	addiu	t0,t1,10176
6700c418:	00403021 	move	a2,v0
6700c41c:	24e740e8 	addiu	a3,a3,16616
6700c420:	afaa0010 	sw	t2,16(sp)
6700c424:	0dc047e8 	jal	67011fa0 <printf>
6700c428:	afa80014 	sw	t0,20(sp)
6700c42c:	3c046701 	lui	a0,0x6701
6700c430:	24844450 	addiu	a0,a0,17488
6700c434:	27a50018 	addiu	a1,sp,24
6700c438:	24060004 	li	a2,4
6700c43c:	0dc047cc 	jal	67011f30 <set_config>
6700c440:	afa00018 	sw	zero,24(sp)
6700c444:	1000ffc3 	b	6700c354 <_scene_list_set_default_font+0x28>
6700c448:	00001821 	move	v1,zero

6700c44c <_scene_list_unset_default_font>:
6700c44c:	27bdffe8 	addiu	sp,sp,-24
6700c450:	afb00010 	sw	s0,16(sp)
6700c454:	3c106702 	lui	s0,0x6702
6700c458:	8e039b10 	lw	v1,-25840(s0)
6700c45c:	afbf0014 	sw	ra,20(sp)
6700c460:	8c62000c 	lw	v0,12(v1)
6700c464:	00002821 	move	a1,zero
6700c468:	18400006 	blez	v0,6700c484 <_scene_list_unset_default_font+0x38>
6700c46c:	00402021 	move	a0,v0
6700c470:	0dc047ae 	jal	67011eb8 <gui_destroy_font>
6700c474:	00000000 	nop
6700c478:	8e049b10 	lw	a0,-25840(s0)
6700c47c:	24050001 	li	a1,1
6700c480:	ac80000c 	sw	zero,12(a0)
6700c484:	8fbf0014 	lw	ra,20(sp)
6700c488:	8fb00010 	lw	s0,16(sp)
6700c48c:	00a01021 	move	v0,a1
6700c490:	03e00008 	jr	ra
6700c494:	27bd0018 	addiu	sp,sp,24

6700c498 <_scene_list_reload_widget_style>:
6700c498:	27bdffe8 	addiu	sp,sp,-24
6700c49c:	afb00010 	sw	s0,16(sp)
6700c4a0:	afbf0014 	sw	ra,20(sp)
6700c4a4:	3c106702 	lui	s0,0x6702
6700c4a8:	8e049b10 	lw	a0,-25840(s0)
6700c4ac:	8c820014 	lw	v0,20(a0)
6700c4b0:	14400020 	bnez	v0,6700c534 <_scene_list_reload_widget_style+0x9c>
6700c4b4:	00000000 	nop
6700c4b8:	8c820010 	lw	v0,16(a0)
6700c4bc:	14400023 	bnez	v0,6700c54c <_scene_list_reload_widget_style+0xb4>
6700c4c0:	00000000 	nop
6700c4c4:	8c820018 	lw	v0,24(a0)
6700c4c8:	14400026 	bnez	v0,6700c564 <_scene_list_reload_widget_style+0xcc>
6700c4cc:	00000000 	nop
6700c4d0:	8c820024 	lw	v0,36(a0)
6700c4d4:	14400029 	bnez	v0,6700c57c <_scene_list_reload_widget_style+0xe4>
6700c4d8:	00000000 	nop
6700c4dc:	8c82001c 	lw	v0,28(a0)
6700c4e0:	1440002c 	bnez	v0,6700c594 <_scene_list_reload_widget_style+0xfc>
6700c4e4:	00000000 	nop
6700c4e8:	8c820020 	lw	v0,32(a0)
6700c4ec:	1440002f 	bnez	v0,6700c5ac <_scene_list_reload_widget_style+0x114>
6700c4f0:	00000000 	nop
6700c4f4:	8c820028 	lw	v0,40(a0)
6700c4f8:	14400032 	bnez	v0,6700c5c4 <_scene_list_reload_widget_style+0x12c>
6700c4fc:	00000000 	nop
6700c500:	8c82002c 	lw	v0,44(a0)
6700c504:	14400035 	bnez	v0,6700c5dc <_scene_list_reload_widget_style+0x144>
6700c508:	00000000 	nop
6700c50c:	8c840030 	lw	a0,48(a0)
6700c510:	14800038 	bnez	a0,6700c5f4 <_scene_list_reload_widget_style+0x15c>
6700c514:	00000000 	nop
6700c518:	0dc036de 	jal	6700db78 <dialog_modal_load_style>
6700c51c:	00000000 	nop
6700c520:	8fbf0014 	lw	ra,20(sp)
6700c524:	8fb00010 	lw	s0,16(sp)
6700c528:	24020001 	li	v0,1
6700c52c:	03e00008 	jr	ra
6700c530:	27bd0018 	addiu	sp,sp,24
6700c534:	0dc02ba1 	jal	6700ae84 <setting_list_widget_menu_load_style>
6700c538:	00402021 	move	a0,v0
6700c53c:	8e049b10 	lw	a0,-25840(s0)
6700c540:	8c820010 	lw	v0,16(a0)
6700c544:	5040ffe0 	beqzl	v0,6700c4c8 <_scene_list_reload_widget_style+0x30>
6700c548:	8c820018 	lw	v0,24(a0)
6700c54c:	0dc0363d 	jal	6700d8f4 <headbar_load_style>
6700c550:	00402021 	move	a0,v0
6700c554:	8e049b10 	lw	a0,-25840(s0)
6700c558:	8c820018 	lw	v0,24(a0)
6700c55c:	5040ffdd 	beqzl	v0,6700c4d4 <_scene_list_reload_widget_style+0x3c>
6700c560:	8c820024 	lw	v0,36(a0)
6700c564:	0dc03637 	jal	6700d8dc <adjust_load_style>
6700c568:	00402021 	move	a0,v0
6700c56c:	8e049b10 	lw	a0,-25840(s0)
6700c570:	8c820024 	lw	v0,36(a0)
6700c574:	5040ffda 	beqzl	v0,6700c4e0 <_scene_list_reload_widget_style+0x48>
6700c578:	8c82001c 	lw	v0,28(a0)
6700c57c:	0dc036cc 	jal	6700db30 <softkeyboard_load_style>
6700c580:	00402021 	move	a0,v0
6700c584:	8e049b10 	lw	a0,-25840(s0)
6700c588:	8c82001c 	lw	v0,28(a0)
6700c58c:	5040ffd7 	beqzl	v0,6700c4ec <_scene_list_reload_widget_style+0x54>
6700c590:	8c820020 	lw	v0,32(a0)
6700c594:	0dc036e4 	jal	6700db90 <dialog_load_style>
6700c598:	00402021 	move	a0,v0
6700c59c:	8e049b10 	lw	a0,-25840(s0)
6700c5a0:	8c820020 	lw	v0,32(a0)
6700c5a4:	5040ffd4 	beqzl	v0,6700c4f8 <_scene_list_reload_widget_style+0x60>
6700c5a8:	8c820028 	lw	v0,40(a0)
6700c5ac:	0dc036db 	jal	6700db6c <volumebar_load_style>
6700c5b0:	00402021 	move	a0,v0
6700c5b4:	8e049b10 	lw	a0,-25840(s0)
6700c5b8:	8c820028 	lw	v0,40(a0)
6700c5bc:	5040ffd1 	beqzl	v0,6700c504 <_scene_list_reload_widget_style+0x6c>
6700c5c0:	8c82002c 	lw	v0,44(a0)
6700c5c4:	0dc036b4 	jal	6700dad0 <msgbox_load_style>
6700c5c8:	00402021 	move	a0,v0
6700c5cc:	8e049b10 	lw	a0,-25840(s0)
6700c5d0:	8c82002c 	lw	v0,44(a0)
6700c5d4:	5040ffce 	beqzl	v0,6700c510 <_scene_list_reload_widget_style+0x78>
6700c5d8:	8c840030 	lw	a0,48(a0)
6700c5dc:	0dc0361f 	jal	6700d87c <progress_box_load_style>
6700c5e0:	00402021 	move	a0,v0
6700c5e4:	8e049b10 	lw	a0,-25840(s0)
6700c5e8:	8c840030 	lw	a0,48(a0)
6700c5ec:	1080ffca 	beqz	a0,6700c518 <_scene_list_reload_widget_style+0x80>
6700c5f0:	00000000 	nop
6700c5f4:	0dc0365b 	jal	6700d96c <loadingbox_load_style>
6700c5f8:	00000000 	nop
6700c5fc:	0dc036de 	jal	6700db78 <dialog_modal_load_style>
6700c600:	00000000 	nop
6700c604:	8fbf0014 	lw	ra,20(sp)
6700c608:	8fb00010 	lw	s0,16(sp)
6700c60c:	24020001 	li	v0,1
6700c610:	03e00008 	jr	ra
6700c614:	27bd0018 	addiu	sp,sp,24

6700c618 <_scene_list_reload_theme>:
6700c618:	27bdffe8 	addiu	sp,sp,-24
6700c61c:	afbf0010 	sw	ra,16(sp)
6700c620:	0dc02fa4 	jal	6700be90 <_scene_list_close_theme>
6700c624:	00000000 	nop
6700c628:	0dc02ef9 	jal	6700bbe4 <_scene_list_close_style_files>
6700c62c:	00000000 	nop
6700c630:	0dc02e43 	jal	6700b90c <_scene_list_open_style_files>
6700c634:	00000000 	nop
6700c638:	0dc02f36 	jal	6700bcd8 <_scene_list_open_theme>
6700c63c:	00000000 	nop
6700c640:	0dc0304d 	jal	6700c134 <_scene_list_load_resources>
6700c644:	00000000 	nop
6700c648:	3c046702 	lui	a0,0x6702
6700c64c:	8c8a9b10 	lw	t2,-25840(a0)
6700c650:	8d420004 	lw	v0,4(t2)
6700c654:	8d440000 	lw	a0,0(t2)
6700c658:	80480007 	lb	t0,7(v0)
6700c65c:	80490005 	lb	t1,5(v0)
6700c660:	90430004 	lbu	v1,4(v0)
6700c664:	90470006 	lbu	a3,6(v0)
6700c668:	00092a00 	sll	a1,t1,0x8
6700c66c:	00083200 	sll	a2,t0,0x8
6700c670:	00a32825 	or	a1,a1,v1
6700c674:	0dc047c0 	jal	67011f00 <gui_wm_set_size>
6700c678:	00c73025 	or	a2,a2,a3
6700c67c:	0dc03126 	jal	6700c498 <_scene_list_reload_widget_style>
6700c680:	00000000 	nop
6700c684:	8fbf0010 	lw	ra,16(sp)
6700c688:	24020001 	li	v0,1
6700c68c:	03e00008 	jr	ra
6700c690:	27bd0018 	addiu	sp,sp,24

6700c694 <_scene_list_paint_bg>:
6700c694:	27bdffe8 	addiu	sp,sp,-24
6700c698:	afb00010 	sw	s0,16(sp)
6700c69c:	3c106702 	lui	s0,0x6702
6700c6a0:	8e029b10 	lw	v0,-25840(s0)
6700c6a4:	afbf0014 	sw	ra,20(sp)
6700c6a8:	0dc047c6 	jal	67011f18 <gui_dc_get>
6700c6ac:	8c440000 	lw	a0,0(v0)
6700c6b0:	8e039b10 	lw	v1,-25840(s0)
6700c6b4:	00402021 	move	a0,v0
6700c6b8:	8c650038 	lw	a1,56(v1)
6700c6bc:	00003021 	move	a2,zero
6700c6c0:	0dc037af 	jal	6700debc <sty_draw_bitmap>
6700c6c4:	00003821 	move	a3,zero
6700c6c8:	8fbf0014 	lw	ra,20(sp)
6700c6cc:	8fb00010 	lw	s0,16(sp)
6700c6d0:	24020001 	li	v0,1
6700c6d4:	03e00008 	jr	ra
6700c6d8:	27bd0018 	addiu	sp,sp,24

6700c6dc <_scene_list_paint>:
6700c6dc:	27bdffe8 	addiu	sp,sp,-24
6700c6e0:	afb00010 	sw	s0,16(sp)
6700c6e4:	afbf0014 	sw	ra,20(sp)
6700c6e8:	0dc031a5 	jal	6700c694 <_scene_list_paint_bg>
6700c6ec:	3c106702 	lui	s0,0x6702
6700c6f0:	8e049b10 	lw	a0,-25840(s0)
6700c6f4:	8c820014 	lw	v0,20(a0)
6700c6f8:	14400020 	bnez	v0,6700c77c <_scene_list_paint+0xa0>
6700c6fc:	00000000 	nop
6700c700:	8c820010 	lw	v0,16(a0)
6700c704:	14400023 	bnez	v0,6700c794 <_scene_list_paint+0xb8>
6700c708:	00000000 	nop
6700c70c:	8c820018 	lw	v0,24(a0)
6700c710:	14400026 	bnez	v0,6700c7ac <_scene_list_paint+0xd0>
6700c714:	00000000 	nop
6700c718:	8c820024 	lw	v0,36(a0)
6700c71c:	14400029 	bnez	v0,6700c7c4 <_scene_list_paint+0xe8>
6700c720:	00000000 	nop
6700c724:	8c82001c 	lw	v0,28(a0)
6700c728:	1440002c 	bnez	v0,6700c7dc <_scene_list_paint+0x100>
6700c72c:	00000000 	nop
6700c730:	8c820020 	lw	v0,32(a0)
6700c734:	1440002f 	bnez	v0,6700c7f4 <_scene_list_paint+0x118>
6700c738:	00000000 	nop
6700c73c:	8c820028 	lw	v0,40(a0)
6700c740:	14400032 	bnez	v0,6700c80c <_scene_list_paint+0x130>
6700c744:	00000000 	nop
6700c748:	8c82002c 	lw	v0,44(a0)
6700c74c:	14400035 	bnez	v0,6700c824 <_scene_list_paint+0x148>
6700c750:	00000000 	nop
6700c754:	8c840030 	lw	a0,48(a0)
6700c758:	14800038 	bnez	a0,6700c83c <_scene_list_paint+0x160>
6700c75c:	00000000 	nop
6700c760:	0dc036e1 	jal	6700db84 <dialog_modal_paint>
6700c764:	00000000 	nop
6700c768:	8fbf0014 	lw	ra,20(sp)
6700c76c:	8fb00010 	lw	s0,16(sp)
6700c770:	24020001 	li	v0,1
6700c774:	03e00008 	jr	ra
6700c778:	27bd0018 	addiu	sp,sp,24
6700c77c:	0dc02ba7 	jal	6700ae9c <setting_list_widget_menu_paint>
6700c780:	00402021 	move	a0,v0
6700c784:	8e049b10 	lw	a0,-25840(s0)
6700c788:	8c820010 	lw	v0,16(a0)
6700c78c:	5040ffe0 	beqzl	v0,6700c710 <_scene_list_paint+0x34>
6700c790:	8c820018 	lw	v0,24(a0)
6700c794:	0dc03640 	jal	6700d900 <headbar_paint>
6700c798:	00402021 	move	a0,v0
6700c79c:	8e049b10 	lw	a0,-25840(s0)
6700c7a0:	8c820018 	lw	v0,24(a0)
6700c7a4:	5040ffdd 	beqzl	v0,6700c71c <_scene_list_paint+0x40>
6700c7a8:	8c820024 	lw	v0,36(a0)
6700c7ac:	0dc03658 	jal	6700d960 <adjust_paint>
6700c7b0:	00402021 	move	a0,v0
6700c7b4:	8e049b10 	lw	a0,-25840(s0)
6700c7b8:	8c820024 	lw	v0,36(a0)
6700c7bc:	5040ffda 	beqzl	v0,6700c728 <_scene_list_paint+0x4c>
6700c7c0:	8c82001c 	lw	v0,28(a0)
6700c7c4:	0dc036c0 	jal	6700db00 <softkeyboard_paint>
6700c7c8:	00402021 	move	a0,v0
6700c7cc:	8e049b10 	lw	a0,-25840(s0)
6700c7d0:	8c82001c 	lw	v0,28(a0)
6700c7d4:	5040ffd7 	beqzl	v0,6700c734 <_scene_list_paint+0x58>
6700c7d8:	8c820020 	lw	v0,32(a0)
6700c7dc:	0dc03625 	jal	6700d894 <dialog_paint>
6700c7e0:	00402021 	move	a0,v0
6700c7e4:	8e049b10 	lw	a0,-25840(s0)
6700c7e8:	8c820020 	lw	v0,32(a0)
6700c7ec:	5040ffd4 	beqzl	v0,6700c740 <_scene_list_paint+0x64>
6700c7f0:	8c820028 	lw	v0,40(a0)
6700c7f4:	0dc036d8 	jal	6700db60 <volumebar_paint>
6700c7f8:	00402021 	move	a0,v0
6700c7fc:	8e049b10 	lw	a0,-25840(s0)
6700c800:	8c820028 	lw	v0,40(a0)
6700c804:	5040ffd1 	beqzl	v0,6700c74c <_scene_list_paint+0x70>
6700c808:	8c82002c 	lw	v0,44(a0)
6700c80c:	0dc036ae 	jal	6700dab8 <msgbox_paint>
6700c810:	00402021 	move	a0,v0
6700c814:	8e049b10 	lw	a0,-25840(s0)
6700c818:	8c82002c 	lw	v0,44(a0)
6700c81c:	5040ffce 	beqzl	v0,6700c758 <_scene_list_paint+0x7c>
6700c820:	8c840030 	lw	a0,48(a0)
6700c824:	0dc036ed 	jal	6700dbb4 <progress_box_paint>
6700c828:	00402021 	move	a0,v0
6700c82c:	8e049b10 	lw	a0,-25840(s0)
6700c830:	8c840030 	lw	a0,48(a0)
6700c834:	1080ffca 	beqz	a0,6700c760 <_scene_list_paint+0x84>
6700c838:	00000000 	nop
6700c83c:	0dc03652 	jal	6700d948 <loadingbox_paint>
6700c840:	00000000 	nop
6700c844:	0dc036e1 	jal	6700db84 <dialog_modal_paint>
6700c848:	00000000 	nop
6700c84c:	8fbf0014 	lw	ra,20(sp)
6700c850:	8fb00010 	lw	s0,16(sp)
6700c854:	24020001 	li	v0,1
6700c858:	03e00008 	jr	ra
6700c85c:	27bd0018 	addiu	sp,sp,24

6700c860 <_scene_list_rotate>:
6700c860:	27bdffe0 	addiu	sp,sp,-32
6700c864:	27a60010 	addiu	a2,sp,16
6700c868:	00002821 	move	a1,zero
6700c86c:	24040004 	li	a0,4
6700c870:	afbf0018 	sw	ra,24(sp)
6700c874:	afa00010 	sw	zero,16(sp)
6700c878:	0dc037e2 	jal	6700df88 <fusion_get_config>
6700c87c:	afa00014 	sw	zero,20(sp)
6700c880:	0dc037e8 	jal	6700dfa0 <fusion_set_effect>
6700c884:	27a40010 	addiu	a0,sp,16
6700c888:	0dc037d6 	jal	6700df58 <fusion_set_first_frame>
6700c88c:	00002021 	move	a0,zero
6700c890:	0dc02fa4 	jal	6700be90 <_scene_list_close_theme>
6700c894:	00000000 	nop
6700c898:	0dc02f36 	jal	6700bcd8 <_scene_list_open_theme>
6700c89c:	00000000 	nop
6700c8a0:	0dc0304d 	jal	6700c134 <_scene_list_load_resources>
6700c8a4:	00000000 	nop
6700c8a8:	3c046702 	lui	a0,0x6702
6700c8ac:	8c8a9b10 	lw	t2,-25840(a0)
6700c8b0:	8d420004 	lw	v0,4(t2)
6700c8b4:	8d440000 	lw	a0,0(t2)
6700c8b8:	80480007 	lb	t0,7(v0)
6700c8bc:	80490005 	lb	t1,5(v0)
6700c8c0:	90430004 	lbu	v1,4(v0)
6700c8c4:	90470006 	lbu	a3,6(v0)
6700c8c8:	00092a00 	sll	a1,t1,0x8
6700c8cc:	00083200 	sll	a2,t0,0x8
6700c8d0:	00a32825 	or	a1,a1,v1
6700c8d4:	0dc047c0 	jal	67011f00 <gui_wm_set_size>
6700c8d8:	00c73025 	or	a2,a2,a3
6700c8dc:	0dc03126 	jal	6700c498 <_scene_list_reload_widget_style>
6700c8e0:	00000000 	nop
6700c8e4:	0dc031b7 	jal	6700c6dc <_scene_list_paint>
6700c8e8:	00000000 	nop
6700c8ec:	0dc037d9 	jal	6700df64 <fusion_set_last_frame>
6700c8f0:	00002021 	move	a0,zero
6700c8f4:	0dc037dc 	jal	6700df70 <fusion_display>
6700c8f8:	00002021 	move	a0,zero
6700c8fc:	8fbf0018 	lw	ra,24(sp)
6700c900:	24020001 	li	v0,1
6700c904:	03e00008 	jr	ra
6700c908:	27bd0020 	addiu	sp,sp,32

6700c90c <_scene_list_proc_sys>:
6700c90c:	27bdfb58 	addiu	sp,sp,-1192
6700c910:	afbf04a0 	sw	ra,1184(sp)
6700c914:	afb1049c 	sw	s1,1180(sp)
6700c918:	afb00498 	sw	s0,1176(sp)
6700c91c:	8c830000 	lw	v1,0(a0)
6700c920:	240207db 	li	v0,2011
6700c924:	10620048 	beq	v1,v0,6700ca48 <_scene_list_proc_sys+0x13c>
6700c928:	00802821 	move	a1,a0
6700c92c:	2c6407dc 	sltiu	a0,v1,2012
6700c930:	1480000f 	bnez	a0,6700c970 <_scene_list_proc_sys+0x64>
6700c934:	240603e9 	li	a2,1001
6700c938:	240807dd 	li	t0,2013
6700c93c:	1068004c 	beq	v1,t0,6700ca70 <_scene_list_proc_sys+0x164>
6700c940:	24090fba 	li	t1,4026
6700c944:	1069005a 	beq	v1,t1,6700cab0 <_scene_list_proc_sys+0x1a4>
6700c948:	3c196702 	lui	t9,0x6702
6700c94c:	8f389b10 	lw	t8,-25840(t9)
6700c950:	8f040028 	lw	a0,40(t8)
6700c954:	14800034 	bnez	a0,6700ca28 <_scene_list_proc_sys+0x11c>
6700c958:	8fbf04a0 	lw	ra,1184(sp)
6700c95c:	8fb1049c 	lw	s1,1180(sp)
6700c960:	8fb00498 	lw	s0,1176(sp)
6700c964:	00001021 	move	v0,zero
6700c968:	03e00008 	jr	ra
6700c96c:	27bd04a8 	addiu	sp,sp,1192
6700c970:	10660049 	beq	v1,a2,6700ca98 <_scene_list_proc_sys+0x18c>
6700c974:	240703fa 	li	a3,1018
6700c978:	1467fff4 	bne	v1,a3,6700c94c <_scene_list_proc_sys+0x40>
6700c97c:	3c196702 	lui	t9,0x6702
6700c980:	27b00418 	addiu	s0,sp,1048
6700c984:	24060080 	li	a2,128
6700c988:	02002021 	move	a0,s0
6700c98c:	0dc04748 	jal	67011d20 <memset>
6700c990:	00002821 	move	a1,zero
6700c994:	3c0f6701 	lui	t7,0x6701
6700c998:	25f15ec4 	addiu	s1,t7,24260
6700c99c:	8e250094 	lw	a1,148(s1)
6700c9a0:	0dc0461f 	jal	6701187c <strcpy>
6700c9a4:	02002021 	move	a0,s0
6700c9a8:	24050017 	li	a1,23
6700c9ac:	0dc000ee 	jal	670003b8 <setting_cfg_read_all>
6700c9b0:	02202021 	move	a0,s1
6700c9b4:	0dc037e5 	jal	6700df94 <fusion_update_config>
6700c9b8:	00000000 	nop
6700c9bc:	0dc03009 	jal	6700c024 <_scene_list_close_str_res>
6700c9c0:	00000000 	nop
6700c9c4:	0dc02fb6 	jal	6700bed8 <_scene_list_open_str_res>
6700c9c8:	00000000 	nop
6700c9cc:	0dc03113 	jal	6700c44c <_scene_list_unset_default_font>
6700c9d0:	00000000 	nop
6700c9d4:	0dc030cb 	jal	6700c32c <_scene_list_set_default_font>
6700c9d8:	00000000 	nop
6700c9dc:	3c0e6702 	lui	t6,0x6702
6700c9e0:	8dcd9b10 	lw	t5,-25840(t6)
6700c9e4:	0dc02c7f 	jal	6700b1fc <setting_list_widget_menu_update_minor_info>
6700c9e8:	8da40014 	lw	a0,20(t5)
6700c9ec:	8e250094 	lw	a1,148(s1)
6700c9f0:	0dc04614 	jal	67011850 <strcmp>
6700c9f4:	02002021 	move	a0,s0
6700c9f8:	54400031 	bnezl	v0,6700cac0 <_scene_list_proc_sys+0x1b4>
6700c9fc:	8e240094 	lw	a0,148(s1)
6700ca00:	0dc03186 	jal	6700c618 <_scene_list_reload_theme>
6700ca04:	00000000 	nop
6700ca08:	0dc031b7 	jal	6700c6dc <_scene_list_paint>
6700ca0c:	00000000 	nop
6700ca10:	8fbf04a0 	lw	ra,1184(sp)
6700ca14:	8fb1049c 	lw	s1,1180(sp)
6700ca18:	8fb00498 	lw	s0,1176(sp)
6700ca1c:	00001021 	move	v0,zero
6700ca20:	03e00008 	jr	ra
6700ca24:	27bd04a8 	addiu	sp,sp,1192
6700ca28:	0dc036a8 	jal	6700daa0 <msgbox_proc_sys>
6700ca2c:	00000000 	nop
6700ca30:	8fbf04a0 	lw	ra,1184(sp)
6700ca34:	8fb1049c 	lw	s1,1180(sp)
6700ca38:	8fb00498 	lw	s0,1176(sp)
6700ca3c:	00001021 	move	v0,zero
6700ca40:	03e00008 	jr	ra
6700ca44:	27bd04a8 	addiu	sp,sp,1192
6700ca48:	27a40010 	addiu	a0,sp,16
6700ca4c:	24030001 	li	v1,1
6700ca50:	0dc0376a 	jal	6700dda8 <reply_sync_msg>
6700ca54:	afa30010 	sw	v1,16(sp)
6700ca58:	8fbf04a0 	lw	ra,1184(sp)
6700ca5c:	8fb1049c 	lw	s1,1180(sp)
6700ca60:	8fb00498 	lw	s0,1176(sp)
6700ca64:	00001021 	move	v0,zero
6700ca68:	03e00008 	jr	ra
6700ca6c:	27bd04a8 	addiu	sp,sp,1192
6700ca70:	0dc03785 	jal	6700de14 <enter_foreground_mode>
6700ca74:	00000000 	nop
6700ca78:	3c0c6702 	lui	t4,0x6702
6700ca7c:	8d8b9b10 	lw	t3,-25840(t4)
6700ca80:	0dc047ba 	jal	67011ee8 <gui_wm_set_focus>
6700ca84:	8d640000 	lw	a0,0(t3)
6700ca88:	0dc031b7 	jal	6700c6dc <_scene_list_paint>
6700ca8c:	00000000 	nop
6700ca90:	1000ffe0 	b	6700ca14 <_scene_list_proc_sys+0x108>
6700ca94:	8fbf04a0 	lw	ra,1184(sp)
6700ca98:	3c0a6702 	lui	t2,0x6702
6700ca9c:	8d459b10 	lw	a1,-25840(t2)
6700caa0:	0dc02e41 	jal	6700b904 <_scene_list_quit>
6700caa4:	aca0004c 	sw	zero,76(a1)
6700caa8:	1000ffac 	b	6700c95c <_scene_list_proc_sys+0x50>
6700caac:	8fbf04a0 	lw	ra,1184(sp)
6700cab0:	0dc03218 	jal	6700c860 <_scene_list_rotate>
6700cab4:	00000000 	nop
6700cab8:	1000ffa8 	b	6700c95c <_scene_list_proc_sys+0x50>
6700cabc:	8fbf04a0 	lw	ra,1184(sp)
6700cac0:	3c116701 	lui	s1,0x6701
6700cac4:	0dc04614 	jal	67011850 <strcmp>
6700cac8:	26253c34 	addiu	a1,s1,15412
6700cacc:	0dc03186 	jal	6700c618 <_scene_list_reload_theme>
6700cad0:	00000000 	nop
6700cad4:	1000ffcc 	b	6700ca08 <_scene_list_proc_sys+0xfc>
6700cad8:	00000000 	nop

6700cadc <_scene_list_callback>:
6700cadc:	27bdffd0 	addiu	sp,sp,-48
6700cae0:	afb20020 	sw	s2,32(sp)
6700cae4:	00809021 	move	s2,a0
6700cae8:	afb1001c 	sw	s1,28(sp)
6700caec:	afb00018 	sw	s0,24(sp)
6700caf0:	afbf002c 	sw	ra,44(sp)
6700caf4:	afb40028 	sw	s4,40(sp)
6700caf8:	0dc0373d 	jal	6700dcf4 <canvas_get_focus>
6700cafc:	afb30024 	sw	s3,36(sp)
6700cb00:	8e430000 	lw	v1,0(s2)
6700cb04:	00408821 	move	s1,v0
6700cb08:	2402000c 	li	v0,12
6700cb0c:	10620009 	beq	v1,v0,6700cb34 <_scene_list_callback+0x58>
6700cb10:	00008021 	move	s0,zero
6700cb14:	2864000d 	slti	a0,v1,13
6700cb18:	10800048 	beqz	a0,6700cc3c <_scene_list_callback+0x160>
6700cb1c:	2406000d 	li	a2,13
6700cb20:	24050003 	li	a1,3
6700cb24:	10650004 	beq	v1,a1,6700cb38 <_scene_list_callback+0x5c>
6700cb28:	24050001 	li	a1,1
6700cb2c:	0dc047b4 	jal	67011ed0 <gui_wm_default_callback>
6700cb30:	02402021 	move	a0,s2
6700cb34:	24050001 	li	a1,1
6700cb38:	12050038 	beq	s0,a1,6700cc1c <_scene_list_callback+0x140>
6700cb3c:	3c106702 	lui	s0,0x6702
6700cb40:	8e039b10 	lw	v1,-25840(s0)
6700cb44:	8c640014 	lw	a0,20(v1)
6700cb48:	50800005 	beqzl	a0,6700cb60 <_scene_list_callback+0x84>
6700cb4c:	8c640018 	lw	a0,24(v1)
6700cb50:	8c860004 	lw	a2,4(a0)
6700cb54:	10d10075 	beq	a2,s1,6700cd2c <_scene_list_callback+0x250>
6700cb58:	00000000 	nop
6700cb5c:	8c640018 	lw	a0,24(v1)
6700cb60:	50800005 	beqzl	a0,6700cb78 <_scene_list_callback+0x9c>
6700cb64:	8c640024 	lw	a0,36(v1)
6700cb68:	8c890000 	lw	t1,0(a0)
6700cb6c:	1131006b 	beq	t1,s1,6700cd1c <_scene_list_callback+0x240>
6700cb70:	00000000 	nop
6700cb74:	8c640024 	lw	a0,36(v1)
6700cb78:	50800005 	beqzl	a0,6700cb90 <_scene_list_callback+0xb4>
6700cb7c:	8c64001c 	lw	a0,28(v1)
6700cb80:	8c8a0000 	lw	t2,0(a0)
6700cb84:	11510061 	beq	t2,s1,6700cd0c <_scene_list_callback+0x230>
6700cb88:	00000000 	nop
6700cb8c:	8c64001c 	lw	a0,28(v1)
6700cb90:	50800005 	beqzl	a0,6700cba8 <_scene_list_callback+0xcc>
6700cb94:	8c640020 	lw	a0,32(v1)
6700cb98:	8c8b0014 	lw	t3,20(a0)
6700cb9c:	11710057 	beq	t3,s1,6700ccfc <_scene_list_callback+0x220>
6700cba0:	00000000 	nop
6700cba4:	8c640020 	lw	a0,32(v1)
6700cba8:	50800005 	beqzl	a0,6700cbc0 <_scene_list_callback+0xe4>
6700cbac:	8c640010 	lw	a0,16(v1)
6700cbb0:	8c8c0010 	lw	t4,16(a0)
6700cbb4:	1191004d 	beq	t4,s1,6700ccec <_scene_list_callback+0x210>
6700cbb8:	00000000 	nop
6700cbbc:	8c640010 	lw	a0,16(v1)
6700cbc0:	50800005 	beqzl	a0,6700cbd8 <_scene_list_callback+0xfc>
6700cbc4:	8c64002c 	lw	a0,44(v1)
6700cbc8:	8c8d0010 	lw	t5,16(a0)
6700cbcc:	11b10043 	beq	t5,s1,6700ccdc <_scene_list_callback+0x200>
6700cbd0:	00000000 	nop
6700cbd4:	8c64002c 	lw	a0,44(v1)
6700cbd8:	50800005 	beqzl	a0,6700cbf0 <_scene_list_callback+0x114>
6700cbdc:	8c640030 	lw	a0,48(v1)
6700cbe0:	8c8e0000 	lw	t6,0(a0)
6700cbe4:	11d10039 	beq	t6,s1,6700cccc <_scene_list_callback+0x1f0>
6700cbe8:	00000000 	nop
6700cbec:	8c640030 	lw	a0,48(v1)
6700cbf0:	50800005 	beqzl	a0,6700cc08 <_scene_list_callback+0x12c>
6700cbf4:	8c640028 	lw	a0,40(v1)
6700cbf8:	8c8f0004 	lw	t7,4(a0)
6700cbfc:	11f1002f 	beq	t7,s1,6700ccbc <_scene_list_callback+0x1e0>
6700cc00:	00000000 	nop
6700cc04:	8c640028 	lw	a0,40(v1)
6700cc08:	10800005 	beqz	a0,6700cc20 <_scene_list_callback+0x144>
6700cc0c:	8fbf002c 	lw	ra,44(sp)
6700cc10:	8c830000 	lw	v1,0(a0)
6700cc14:	10710022 	beq	v1,s1,6700cca0 <_scene_list_callback+0x1c4>
6700cc18:	02402821 	move	a1,s2
6700cc1c:	8fbf002c 	lw	ra,44(sp)
6700cc20:	8fb40028 	lw	s4,40(sp)
6700cc24:	8fb30024 	lw	s3,36(sp)
6700cc28:	8fb20020 	lw	s2,32(sp)
6700cc2c:	8fb1001c 	lw	s1,28(sp)
6700cc30:	8fb00018 	lw	s0,24(sp)
6700cc34:	03e00008 	jr	ra
6700cc38:	27bd0030 	addiu	sp,sp,48
6700cc3c:	1466ffbb 	bne	v1,a2,6700cb2c <_scene_list_callback+0x50>
6700cc40:	3c032000 	lui	v1,0x2000
6700cc44:	8e490008 	lw	t1,8(s2)
6700cc48:	8d280004 	lw	t0,4(t1)
6700cc4c:	8d270000 	lw	a3,0(t1)
6700cc50:	34624000 	ori	v0,v1,0x4000
6700cc54:	00e82025 	or	a0,a3,t0
6700cc58:	10820056 	beq	a0,v0,6700cdb4 <_scene_list_callback+0x2d8>
6700cc5c:	00009821 	move	s3,zero
6700cc60:	0044502b 	sltu	t2,v0,a0
6700cc64:	15400035 	bnez	t2,6700cd3c <_scene_list_callback+0x260>
6700cc68:	3c0f2400 	lui	t7,0x2400
6700cc6c:	3c0edfff 	lui	t6,0xdfff
6700cc70:	35cdffff 	ori	t5,t6,0xffff
6700cc74:	008d6021 	addu	t4,a0,t5
6700cc78:	2d8b0002 	sltiu	t3,t4,2
6700cc7c:	1160ffad 	beqz	t3,6700cb34 <_scene_list_callback+0x58>
6700cc80:	02608021 	move	s0,s3
6700cc84:	3c146702 	lui	s4,0x6702
6700cc88:	8e909b10 	lw	s0,-25840(s4)
6700cc8c:	8e180020 	lw	t8,32(s0)
6700cc90:	1300002e 	beqz	t8,6700cd4c <_scene_list_callback+0x270>
6700cc94:	3c196701 	lui	t9,0x6701
6700cc98:	1000ffa6 	b	6700cb34 <_scene_list_callback+0x58>
6700cc9c:	02608021 	move	s0,s3
6700cca0:	8fb40028 	lw	s4,40(sp)
6700cca4:	8fb30024 	lw	s3,36(sp)
6700cca8:	8fb20020 	lw	s2,32(sp)
6700ccac:	8fb1001c 	lw	s1,28(sp)
6700ccb0:	8fb00018 	lw	s0,24(sp)
6700ccb4:	09c036a2 	j	6700da88 <msgbox_proc_gui>
6700ccb8:	27bd0030 	addiu	sp,sp,48
6700ccbc:	0dc03655 	jal	6700d954 <loadingbox_proc_gui>
6700ccc0:	02402821 	move	a1,s2
6700ccc4:	1000ffcf 	b	6700cc04 <_scene_list_callback+0x128>
6700ccc8:	8e039b10 	lw	v1,-25840(s0)
6700cccc:	0dc0361c 	jal	6700d870 <progress_box_proc_gui>
6700ccd0:	02402821 	move	a1,s2
6700ccd4:	1000ffc5 	b	6700cbec <_scene_list_callback+0x110>
6700ccd8:	8e039b10 	lw	v1,-25840(s0)
6700ccdc:	0dc03643 	jal	6700d90c <headbar_proc_gui>
6700cce0:	02402821 	move	a1,s2
6700cce4:	1000ffbb 	b	6700cbd4 <_scene_list_callback+0xf8>
6700cce8:	8e039b10 	lw	v1,-25840(s0)
6700ccec:	0dc036cf 	jal	6700db3c <volumebar_proc_gui>
6700ccf0:	02402821 	move	a1,s2
6700ccf4:	1000ffb1 	b	6700cbbc <_scene_list_callback+0xe0>
6700ccf8:	8e039b10 	lw	v1,-25840(s0)
6700ccfc:	0dc03628 	jal	6700d8a0 <dialog_proc_gui>
6700cd00:	02402821 	move	a1,s2
6700cd04:	1000ffa7 	b	6700cba4 <_scene_list_callback+0xc8>
6700cd08:	8e039b10 	lw	v1,-25840(s0)
6700cd0c:	0dc036ba 	jal	6700dae8 <softkeyboard_proc_gui>
6700cd10:	02402821 	move	a1,s2
6700cd14:	1000ff9d 	b	6700cb8c <_scene_list_callback+0xb0>
6700cd18:	8e039b10 	lw	v1,-25840(s0)
6700cd1c:	0dc036a0 	jal	6700da80 <adjust_proc_gui>
6700cd20:	02402821 	move	a1,s2
6700cd24:	1000ff93 	b	6700cb74 <_scene_list_callback+0x98>
6700cd28:	8e039b10 	lw	v1,-25840(s0)
6700cd2c:	0dc02bb5 	jal	6700aed4 <setting_list_widget_menu_proc_gui>
6700cd30:	02402821 	move	a1,s2
6700cd34:	1000ff89 	b	6700cb5c <_scene_list_callback+0x80>
6700cd38:	8e039b10 	lw	v1,-25840(s0)
6700cd3c:	108fffd1 	beq	a0,t7,6700cc84 <_scene_list_callback+0x1a8>
6700cd40:	02608021 	move	s0,s3
6700cd44:	1000ff7c 	b	6700cb38 <_scene_list_callback+0x5c>
6700cd48:	24050001 	li	a1,1
6700cd4c:	00002021 	move	a0,zero
6700cd50:	0dc036d2 	jal	6700db48 <volumebar_create>
6700cd54:	2725ce34 	addiu	a1,t9,-12748
6700cd58:	8e939b10 	lw	s3,-25840(s4)
6700cd5c:	ae020020 	sw	v0,32(s0)
6700cd60:	8e640020 	lw	a0,32(s3)
6700cd64:	14800019 	bnez	a0,6700cdcc <_scene_list_callback+0x2f0>
6700cd68:	00000000 	nop
6700cd6c:	0dc042c8 	jal	67010b20 <__errno>
6700cd70:	24130001 	li	s3,1
6700cd74:	0dc042bf 	jal	67010afc <getpid>
6700cd78:	00408021 	move	s0,v0
6700cd7c:	00403021 	move	a2,v0
6700cd80:	8e050000 	lw	a1,0(s0)
6700cd84:	3c026701 	lui	v0,0x6701
6700cd88:	3c046701 	lui	a0,0x6701
6700cd8c:	3c076701 	lui	a3,0x6701
6700cd90:	240803ca 	li	t0,970
6700cd94:	245f27e0 	addiu	ra,v0,10208
6700cd98:	24844460 	addiu	a0,a0,17504
6700cd9c:	afa80010 	sw	t0,16(sp)
6700cda0:	afbf0014 	sw	ra,20(sp)
6700cda4:	0dc047e8 	jal	67011fa0 <printf>
6700cda8:	24e740e8 	addiu	a3,a3,16616
6700cdac:	1000ff61 	b	6700cb34 <_scene_list_callback+0x58>
6700cdb0:	02608021 	move	s0,s3
6700cdb4:	3c146702 	lui	s4,0x6702
6700cdb8:	8e909b10 	lw	s0,-25840(s4)
6700cdbc:	0dc02e41 	jal	6700b904 <_scene_list_quit>
6700cdc0:	ae00004c 	sw	zero,76(s0)
6700cdc4:	1000ff5b 	b	6700cb34 <_scene_list_callback+0x58>
6700cdc8:	02608021 	move	s0,s3
6700cdcc:	0dc036d8 	jal	6700db60 <volumebar_paint>
6700cdd0:	24130001 	li	s3,1
6700cdd4:	1000ff57 	b	6700cb34 <_scene_list_callback+0x58>
6700cdd8:	02608021 	move	s0,s3

6700cddc <_delete_volumebar>:
6700cddc:	27bdffe8 	addiu	sp,sp,-24
6700cde0:	afb00010 	sw	s0,16(sp)
6700cde4:	afbf0014 	sw	ra,20(sp)
6700cde8:	3c106702 	lui	s0,0x6702
6700cdec:	8e029b10 	lw	v0,-25840(s0)
6700cdf0:	8c430020 	lw	v1,32(v0)
6700cdf4:	14600006 	bnez	v1,6700ce10 <_delete_volumebar+0x34>
6700cdf8:	00602021 	move	a0,v1
6700cdfc:	8fbf0014 	lw	ra,20(sp)
6700ce00:	8fb00010 	lw	s0,16(sp)
6700ce04:	24020001 	li	v0,1
6700ce08:	03e00008 	jr	ra
6700ce0c:	27bd0018 	addiu	sp,sp,24
6700ce10:	0dc036d5 	jal	6700db54 <volumebar_delete>
6700ce14:	00000000 	nop
6700ce18:	8e049b10 	lw	a0,-25840(s0)
6700ce1c:	8fbf0014 	lw	ra,20(sp)
6700ce20:	8fb00010 	lw	s0,16(sp)
6700ce24:	24020001 	li	v0,1
6700ce28:	27bd0018 	addiu	sp,sp,24
6700ce2c:	03e00008 	jr	ra
6700ce30:	ac800020 	sw	zero,32(a0)

6700ce34 <_volumebar_cb>:
6700ce34:	24020001 	li	v0,1
6700ce38:	10a20003 	beq	a1,v0,6700ce48 <_volumebar_cb+0x14>
6700ce3c:	00000000 	nop
6700ce40:	03e00008 	jr	ra
6700ce44:	00000000 	nop
6700ce48:	09c03377 	j	6700cddc <_delete_volumebar>
6700ce4c:	00000000 	nop

6700ce50 <_headbar_cb>:
6700ce50:	03e00008 	jr	ra
6700ce54:	00000000 	nop

6700ce58 <_delete_headbar>:
6700ce58:	27bdffe8 	addiu	sp,sp,-24
6700ce5c:	afb00010 	sw	s0,16(sp)
6700ce60:	afbf0014 	sw	ra,20(sp)
6700ce64:	3c106702 	lui	s0,0x6702
6700ce68:	8e029b10 	lw	v0,-25840(s0)
6700ce6c:	8c430010 	lw	v1,16(v0)
6700ce70:	14600006 	bnez	v1,6700ce8c <_delete_headbar+0x34>
6700ce74:	00602021 	move	a0,v1
6700ce78:	8fbf0014 	lw	ra,20(sp)
6700ce7c:	8fb00010 	lw	s0,16(sp)
6700ce80:	24020001 	li	v0,1
6700ce84:	03e00008 	jr	ra
6700ce88:	27bd0018 	addiu	sp,sp,24
6700ce8c:	0dc03649 	jal	6700d924 <headbar_delete>
6700ce90:	00000000 	nop
6700ce94:	8e049b10 	lw	a0,-25840(s0)
6700ce98:	8fbf0014 	lw	ra,20(sp)
6700ce9c:	8fb00010 	lw	s0,16(sp)
6700cea0:	24020001 	li	v0,1
6700cea4:	27bd0018 	addiu	sp,sp,24
6700cea8:	03e00008 	jr	ra
6700ceac:	ac800010 	sw	zero,16(a0)

6700ceb0 <_widget_menu_cb>:
6700ceb0:	27bdf7b8 	addiu	sp,sp,-2120
6700ceb4:	afb10834 	sw	s1,2100(sp)
6700ceb8:	afb00830 	sw	s0,2096(sp)
6700cebc:	27a40018 	addiu	a0,sp,24
6700cec0:	00a08021 	move	s0,a1
6700cec4:	24060408 	li	a2,1032
6700cec8:	00002821 	move	a1,zero
6700cecc:	27b10420 	addiu	s1,sp,1056
6700ced0:	afbf0844 	sw	ra,2116(sp)
6700ced4:	afb40840 	sw	s4,2112(sp)
6700ced8:	afb3083c 	sw	s3,2108(sp)
6700cedc:	0dc04748 	jal	67011d20 <memset>
6700cee0:	afb20838 	sw	s2,2104(sp)
6700cee4:	02202021 	move	a0,s1
6700cee8:	00002821 	move	a1,zero
6700ceec:	0dc04748 	jal	67011d20 <memset>
6700cef0:	24060404 	li	a2,1028
6700cef4:	2e030005 	sltiu	v1,s0,5
6700cef8:	10600011 	beqz	v1,6700cf40 <_widget_menu_cb+0x90>
6700cefc:	8fbf0844 	lw	ra,2116(sp)
6700cf00:	3c076701 	lui	a3,0x6701
6700cf04:	00102880 	sll	a1,s0,0x2
6700cf08:	24e62804 	addiu	a2,a3,10244
6700cf0c:	00a61021 	addu	v0,a1,a2
6700cf10:	8c440000 	lw	a0,0(v0)
6700cf14:	00800008 	jr	a0
6700cf18:	00000000 	nop
6700cf1c:	0dc03009 	jal	6700c024 <_scene_list_close_str_res>
6700cf20:	00000000 	nop
6700cf24:	0dc02fb6 	jal	6700bed8 <_scene_list_open_str_res>
6700cf28:	00000000 	nop
6700cf2c:	0dc03186 	jal	6700c618 <_scene_list_reload_theme>
6700cf30:	00000000 	nop
6700cf34:	0dc031b7 	jal	6700c6dc <_scene_list_paint>
6700cf38:	00000000 	nop
6700cf3c:	8fbf0844 	lw	ra,2116(sp)
6700cf40:	8fb40840 	lw	s4,2112(sp)
6700cf44:	8fb3083c 	lw	s3,2108(sp)
6700cf48:	8fb20838 	lw	s2,2104(sp)
6700cf4c:	8fb10834 	lw	s1,2100(sp)
6700cf50:	8fb00830 	lw	s0,2096(sp)
6700cf54:	03e00008 	jr	ra
6700cf58:	27bd0848 	addiu	sp,sp,2120
6700cf5c:	3c0c6701 	lui	t4,0x6701
6700cf60:	2593449c 	addiu	s3,t4,17564
6700cf64:	27b40828 	addiu	s4,sp,2088
6700cf68:	240b03ff 	li	t3,1023
6700cf6c:	24120001 	li	s2,1
6700cf70:	02602021 	move	a0,s3
6700cf74:	27a50018 	addiu	a1,sp,24
6700cf78:	02203021 	move	a2,s1
6700cf7c:	02803821 	move	a3,s4
6700cf80:	afab0018 	sw	t3,24(sp)
6700cf84:	afb20828 	sw	s2,2088(sp)
6700cf88:	0dc03767 	jal	6700dd9c <send_sync_msg>
6700cf8c:	afa0082c 	sw	zero,2092(sp)
6700cf90:	8faa0420 	lw	t2,1056(sp)
6700cf94:	11520011 	beq	t2,s2,6700cfdc <_widget_menu_cb+0x12c>
6700cf98:	00000000 	nop
6700cf9c:	0dc042c8 	jal	67010b20 <__errno>
6700cfa0:	00000000 	nop
6700cfa4:	0dc042bf 	jal	67010afc <getpid>
6700cfa8:	00408021 	move	s0,v0
6700cfac:	8e050000 	lw	a1,0(s0)
6700cfb0:	3c186701 	lui	t8,0x6701
6700cfb4:	3c106701 	lui	s0,0x6701
6700cfb8:	3c0e6701 	lui	t6,0x6701
6700cfbc:	240f045f 	li	t7,1119
6700cfc0:	25cd27f4 	addiu	t5,t6,10228
6700cfc4:	270444b8 	addiu	a0,t8,17592
6700cfc8:	00403021 	move	a2,v0
6700cfcc:	260740e8 	addiu	a3,s0,16616
6700cfd0:	afaf0010 	sw	t7,16(sp)
6700cfd4:	0dc047e8 	jal	67011fa0 <printf>
6700cfd8:	afad0014 	sw	t5,20(sp)
6700cfdc:	0dc03113 	jal	6700c44c <_scene_list_unset_default_font>
6700cfe0:	00000000 	nop
6700cfe4:	0dc030cb 	jal	6700c32c <_scene_list_set_default_font>
6700cfe8:	00000000 	nop
6700cfec:	02602021 	move	a0,s3
6700cff0:	02203021 	move	a2,s1
6700cff4:	02803821 	move	a3,s4
6700cff8:	27a50018 	addiu	a1,sp,24
6700cffc:	241303fe 	li	s3,1022
6700d000:	0dc03767 	jal	6700dd9c <send_sync_msg>
6700d004:	afb30018 	sw	s3,24(sp)
6700d008:	8fb10420 	lw	s1,1056(sp)
6700d00c:	12320011 	beq	s1,s2,6700d054 <_widget_menu_cb+0x1a4>
6700d010:	3c106702 	lui	s0,0x6702
6700d014:	0dc042c8 	jal	67010b20 <__errno>
6700d018:	3c146701 	lui	s4,0x6701
6700d01c:	0dc042bf 	jal	67010afc <getpid>
6700d020:	00408021 	move	s0,v0
6700d024:	8e050000 	lw	a1,0(s0)
6700d028:	3c036701 	lui	v1,0x6701
6700d02c:	3c1f6701 	lui	ra,0x6701
6700d030:	24190469 	li	t9,1129
6700d034:	269227f4 	addiu	s2,s4,10228
6700d038:	24644514 	addiu	a0,v1,17684
6700d03c:	00403021 	move	a2,v0
6700d040:	27e740e8 	addiu	a3,ra,16616
6700d044:	afb90010 	sw	t9,16(sp)
6700d048:	0dc047e8 	jal	67011fa0 <printf>
6700d04c:	afb20014 	sw	s2,20(sp)
6700d050:	3c106702 	lui	s0,0x6702
6700d054:	8e049b10 	lw	a0,-25840(s0)
6700d058:	8c820010 	lw	v0,16(a0)
6700d05c:	1440002e 	bnez	v0,6700d118 <_widget_menu_cb+0x268>
6700d060:	00000000 	nop
6700d064:	8c840014 	lw	a0,20(a0)
6700d068:	5080ffb5 	beqzl	a0,6700cf40 <_widget_menu_cb+0x90>
6700d06c:	8fbf0844 	lw	ra,2116(sp)
6700d070:	0dc02ba1 	jal	6700ae84 <setting_list_widget_menu_load_style>
6700d074:	00000000 	nop
6700d078:	8e059b10 	lw	a1,-25840(s0)
6700d07c:	0dc02ba7 	jal	6700ae9c <setting_list_widget_menu_paint>
6700d080:	8ca40014 	lw	a0,20(a1)
6700d084:	1000ffae 	b	6700cf40 <_widget_menu_cb+0x90>
6700d088:	8fbf0844 	lw	ra,2116(sp)
6700d08c:	0dc02e41 	jal	6700b904 <_scene_list_quit>
6700d090:	00000000 	nop
6700d094:	8fbf0844 	lw	ra,2116(sp)
6700d098:	8fb40840 	lw	s4,2112(sp)
6700d09c:	8fb3083c 	lw	s3,2108(sp)
6700d0a0:	8fb20838 	lw	s2,2104(sp)
6700d0a4:	8fb10834 	lw	s1,2100(sp)
6700d0a8:	8fb00830 	lw	s0,2096(sp)
6700d0ac:	03e00008 	jr	ra
6700d0b0:	27bd0848 	addiu	sp,sp,2120
6700d0b4:	0dc03009 	jal	6700c024 <_scene_list_close_str_res>
6700d0b8:	3c106702 	lui	s0,0x6702
6700d0bc:	0dc02fb6 	jal	6700bed8 <_scene_list_open_str_res>
6700d0c0:	00000000 	nop
6700d0c4:	8e089b10 	lw	t0,-25840(s0)
6700d0c8:	8d040010 	lw	a0,16(t0)
6700d0cc:	5080ff9c 	beqzl	a0,6700cf40 <_widget_menu_cb+0x90>
6700d0d0:	8fbf0844 	lw	ra,2116(sp)
6700d0d4:	0dc0363d 	jal	6700d8f4 <headbar_load_style>
6700d0d8:	00000000 	nop
6700d0dc:	8e099b10 	lw	t1,-25840(s0)
6700d0e0:	0dc03640 	jal	6700d900 <headbar_paint>
6700d0e4:	8d240010 	lw	a0,16(t1)
6700d0e8:	1000ff95 	b	6700cf40 <_widget_menu_cb+0x90>
6700d0ec:	8fbf0844 	lw	ra,2116(sp)
6700d0f0:	0dc03218 	jal	6700c860 <_scene_list_rotate>
6700d0f4:	00000000 	nop
6700d0f8:	8fbf0844 	lw	ra,2116(sp)
6700d0fc:	8fb40840 	lw	s4,2112(sp)
6700d100:	8fb3083c 	lw	s3,2108(sp)
6700d104:	8fb20838 	lw	s2,2104(sp)
6700d108:	8fb10834 	lw	s1,2100(sp)
6700d10c:	8fb00830 	lw	s0,2096(sp)
6700d110:	03e00008 	jr	ra
6700d114:	27bd0848 	addiu	sp,sp,2120
6700d118:	0dc0363d 	jal	6700d8f4 <headbar_load_style>
6700d11c:	00402021 	move	a0,v0
6700d120:	8e029b10 	lw	v0,-25840(s0)
6700d124:	0dc03640 	jal	6700d900 <headbar_paint>
6700d128:	8c440010 	lw	a0,16(v0)
6700d12c:	1000ffcd 	b	6700d064 <_widget_menu_cb+0x1b4>
6700d130:	8e049b10 	lw	a0,-25840(s0)

6700d134 <_delete_widget_menu>:
6700d134:	27bdffe8 	addiu	sp,sp,-24
6700d138:	afb00010 	sw	s0,16(sp)
6700d13c:	afbf0014 	sw	ra,20(sp)
6700d140:	3c106702 	lui	s0,0x6702
6700d144:	8e029b10 	lw	v0,-25840(s0)
6700d148:	8c430014 	lw	v1,20(v0)
6700d14c:	14600006 	bnez	v1,6700d168 <_delete_widget_menu+0x34>
6700d150:	00602021 	move	a0,v1
6700d154:	8fbf0014 	lw	ra,20(sp)
6700d158:	8fb00010 	lw	s0,16(sp)
6700d15c:	24020001 	li	v0,1
6700d160:	03e00008 	jr	ra
6700d164:	27bd0018 	addiu	sp,sp,24
6700d168:	0dc02b66 	jal	6700ad98 <setting_list_widget_menu_delete>
6700d16c:	00000000 	nop
6700d170:	8e049b10 	lw	a0,-25840(s0)
6700d174:	8fbf0014 	lw	ra,20(sp)
6700d178:	8fb00010 	lw	s0,16(sp)
6700d17c:	24020001 	li	v0,1
6700d180:	27bd0018 	addiu	sp,sp,24
6700d184:	03e00008 	jr	ra
6700d188:	ac800014 	sw	zero,20(a0)

6700d18c <_msgbox_cb>:
6700d18c:	03e00008 	jr	ra
6700d190:	00000000 	nop

6700d194 <setting_scene_list>:
6700d194:	27bdfb88 	addiu	sp,sp,-1144
6700d198:	afbf0474 	sw	ra,1140(sp)
6700d19c:	afb20470 	sw	s2,1136(sp)
6700d1a0:	afb1046c 	sw	s1,1132(sp)
6700d1a4:	afb00468 	sw	s0,1128(sp)
6700d1a8:	00801821 	move	v1,a0
6700d1ac:	10800087 	beqz	a0,6700d3cc <setting_scene_list+0x238>
6700d1b0:	2402ffff 	li	v0,-1
6700d1b4:	27b00428 	addiu	s0,sp,1064
6700d1b8:	24040001 	li	a0,1
6700d1bc:	00002821 	move	a1,zero
6700d1c0:	02003021 	move	a2,s0
6700d1c4:	3c126702 	lui	s2,0x6702
6700d1c8:	ae439b10 	sw	v1,-25840(s2)
6700d1cc:	afa00428 	sw	zero,1064(sp)
6700d1d0:	0dc037e2 	jal	6700df88 <fusion_get_config>
6700d1d4:	afa0042c 	sw	zero,1068(sp)
6700d1d8:	0dc037e8 	jal	6700dfa0 <fusion_set_effect>
6700d1dc:	02002021 	move	a0,s0
6700d1e0:	0dc02e43 	jal	6700b90c <_scene_list_open_style_files>
6700d1e4:	00000000 	nop
6700d1e8:	10400068 	beqz	v0,6700d38c <setting_scene_list+0x1f8>
6700d1ec:	00000000 	nop
6700d1f0:	0dc02f36 	jal	6700bcd8 <_scene_list_open_theme>
6700d1f4:	00000000 	nop
6700d1f8:	10400062 	beqz	v0,6700d384 <setting_scene_list+0x1f0>
6700d1fc:	00000000 	nop
6700d200:	0dc02fb6 	jal	6700bed8 <_scene_list_open_str_res>
6700d204:	00000000 	nop
6700d208:	1040005c 	beqz	v0,6700d37c <setting_scene_list+0x1e8>
6700d20c:	00000000 	nop
6700d210:	0dc030cb 	jal	6700c32c <_scene_list_set_default_font>
6700d214:	00000000 	nop
6700d218:	10400056 	beqz	v0,6700d374 <setting_scene_list+0x1e0>
6700d21c:	00000000 	nop
6700d220:	0dc0304d 	jal	6700c134 <_scene_list_load_resources>
6700d224:	00000000 	nop
6700d228:	10400052 	beqz	v0,6700d374 <setting_scene_list+0x1e0>
6700d22c:	8e519b10 	lw	s1,-25840(s2)
6700d230:	3c086701 	lui	t0,0x6701
6700d234:	8e3f0004 	lw	ra,4(s1)
6700d238:	24090002 	li	t1,2
6700d23c:	83ee0007 	lb	t6,7(ra)
6700d240:	83f90001 	lb	t9,1(ra)
6700d244:	83f80003 	lb	t8,3(ra)
6700d248:	83ef0005 	lb	t7,5(ra)
6700d24c:	93ed0000 	lbu	t5,0(ra)
6700d250:	93ec0002 	lbu	t4,2(ra)
6700d254:	93eb0004 	lbu	t3,4(ra)
6700d258:	93ea0006 	lbu	t2,6(ra)
6700d25c:	00192200 	sll	a0,t9,0x8
6700d260:	00182a00 	sll	a1,t8,0x8
6700d264:	000f3200 	sll	a2,t7,0x8
6700d268:	000e3a00 	sll	a3,t6,0x8
6700d26c:	008d2025 	or	a0,a0,t5
6700d270:	2502cadc 	addiu	v0,t0,-13604
6700d274:	00ac2825 	or	a1,a1,t4
6700d278:	00cb3025 	or	a2,a2,t3
6700d27c:	00ea3825 	or	a3,a3,t2
6700d280:	afa90010 	sw	t1,16(sp)
6700d284:	afa20014 	sw	v0,20(sp)
6700d288:	0dc047b7 	jal	67011edc <gui_wm_create_window>
6700d28c:	afa00018 	sw	zero,24(sp)
6700d290:	8e439b10 	lw	v1,-25840(s2)
6700d294:	ae220000 	sw	v0,0(s1)
6700d298:	8c640000 	lw	a0,0(v1)
6700d29c:	1080007b 	beqz	a0,6700d48c <setting_scene_list+0x2f8>
6700d2a0:	00000000 	nop
6700d2a4:	0dc047ba 	jal	67011ee8 <gui_wm_set_focus>
6700d2a8:	00000000 	nop
6700d2ac:	8e499b10 	lw	t1,-25840(s2)
6700d2b0:	27a40430 	addiu	a0,sp,1072
6700d2b4:	8d250004 	lw	a1,4(t1)
6700d2b8:	80a20001 	lb	v0,1(a1)
6700d2bc:	90a30000 	lbu	v1,0(a1)
6700d2c0:	00024200 	sll	t0,v0,0x8
6700d2c4:	01038825 	or	s1,t0,v1
6700d2c8:	afb10430 	sw	s1,1072(sp)
6700d2cc:	80b00003 	lb	s0,3(a1)
6700d2d0:	90bf0002 	lbu	ra,2(a1)
6700d2d4:	0010ca00 	sll	t9,s0,0x8
6700d2d8:	033fc025 	or	t8,t9,ra
6700d2dc:	afb80434 	sw	t8,1076(sp)
6700d2e0:	80af0005 	lb	t7,5(a1)
6700d2e4:	90ae0004 	lbu	t6,4(a1)
6700d2e8:	000f6a00 	sll	t5,t7,0x8
6700d2ec:	01ae6025 	or	t4,t5,t6
6700d2f0:	afac0438 	sw	t4,1080(sp)
6700d2f4:	80ab0007 	lb	t3,7(a1)
6700d2f8:	90a60006 	lbu	a2,6(a1)
6700d2fc:	000b5200 	sll	t2,t3,0x8
6700d300:	01463825 	or	a3,t2,a2
6700d304:	afa7043c 	sw	a3,1084(sp)
6700d308:	afa00440 	sw	zero,1088(sp)
6700d30c:	0dc037d6 	jal	6700df58 <fusion_set_first_frame>
6700d310:	afa00444 	sw	zero,1092(sp)
6700d314:	3c096702 	lui	t1,0x6702
6700d318:	8d229b20 	lw	v0,-25824(t1)
6700d31c:	0440006e 	bltz	v0,6700d4d8 <setting_scene_list+0x344>
6700d320:	00000000 	nop
6700d324:	0dc031a5 	jal	6700c694 <_scene_list_paint_bg>
6700d328:	00000000 	nop
6700d32c:	3c046701 	lui	a0,0x6701
6700d330:	24905ec4 	addiu	s0,a0,24260
6700d334:	02002021 	move	a0,s0
6700d338:	0dc00008 	jal	67000020 <setting_cfg_init>
6700d33c:	24050017 	li	a1,23
6700d340:	02002021 	move	a0,s0
6700d344:	0dc000ee 	jal	670003b8 <setting_cfg_read_all>
6700d348:	24050017 	li	a1,23
6700d34c:	10400066 	beqz	v0,6700d4e8 <setting_scene_list+0x354>
6700d350:	00000000 	nop
6700d354:	8e509b10 	lw	s0,-25840(s2)
6700d358:	8e050010 	lw	a1,16(s0)
6700d35c:	10a00021 	beqz	a1,6700d3e4 <setting_scene_list+0x250>
6700d360:	3c116702 	lui	s1,0x6702
6700d364:	0dc047bd 	jal	67011ef4 <gui_wm_delete_window>
6700d368:	8e040000 	lw	a0,0(s0)
6700d36c:	0dc03113 	jal	6700c44c <_scene_list_unset_default_font>
6700d370:	00000000 	nop
6700d374:	0dc03009 	jal	6700c024 <_scene_list_close_str_res>
6700d378:	00000000 	nop
6700d37c:	0dc02fa4 	jal	6700be90 <_scene_list_close_theme>
6700d380:	00000000 	nop
6700d384:	0dc02ef9 	jal	6700bbe4 <_scene_list_close_style_files>
6700d388:	00000000 	nop
6700d38c:	0dc042c8 	jal	67010b20 <__errno>
6700d390:	3c126701 	lui	s2,0x6701
6700d394:	0dc042bf 	jal	67010afc <getpid>
6700d398:	00408821 	move	s1,v0
6700d39c:	3c0b6701 	lui	t3,0x6701
6700d3a0:	8e250000 	lw	a1,0(s1)
6700d3a4:	25644570 	addiu	a0,t3,17776
6700d3a8:	00403021 	move	a2,v0
6700d3ac:	264740e8 	addiu	a3,s2,16616
6700d3b0:	240304ef 	li	v1,1263
6700d3b4:	3c1f6701 	lui	ra,0x6701
6700d3b8:	27f92818 	addiu	t9,ra,10264
6700d3bc:	afa30010 	sw	v1,16(sp)
6700d3c0:	0dc047e8 	jal	67011fa0 <printf>
6700d3c4:	afb90014 	sw	t9,20(sp)
6700d3c8:	2402ffff 	li	v0,-1
6700d3cc:	8fbf0474 	lw	ra,1140(sp)
6700d3d0:	8fb20470 	lw	s2,1136(sp)
6700d3d4:	8fb1046c 	lw	s1,1132(sp)
6700d3d8:	8fb00468 	lw	s0,1128(sp)
6700d3dc:	03e00008 	jr	ra
6700d3e0:	27bd0478 	addiu	sp,sp,1144
6700d3e4:	8e04003c 	lw	a0,60(s0)
6700d3e8:	afa00448 	sw	zero,1096(sp)
6700d3ec:	90820013 	lbu	v0,19(a0)
6700d3f0:	90890012 	lbu	t1,18(a0)
6700d3f4:	00021a00 	sll	v1,v0,0x8
6700d3f8:	8e1f0040 	lw	ra,64(s0)
6700d3fc:	00694025 	or	t0,v1,t1
6700d400:	a7a8044c 	sh	t0,1100(sp)
6700d404:	93f9001e 	lbu	t9,30(ra)
6700d408:	93f8001d 	lbu	t8,29(ra)
6700d40c:	00197a00 	sll	t7,t9,0x8
6700d410:	3c0e6701 	lui	t6,0x6701
6700d414:	01f86825 	or	t5,t7,t8
6700d418:	27a40448 	addiu	a0,sp,1096
6700d41c:	25c5ce50 	addiu	a1,t6,-12720
6700d420:	0dc03646 	jal	6700d918 <headbar_create>
6700d424:	a7ad044e 	sh	t5,1102(sp)
6700d428:	8e2c9b10 	lw	t4,-25840(s1)
6700d42c:	ae020010 	sw	v0,16(s0)
6700d430:	8d840010 	lw	a0,16(t4)
6700d434:	1480003e 	bnez	a0,6700d530 <setting_scene_list+0x39c>
6700d438:	00000000 	nop
6700d43c:	0dc042c8 	jal	67010b20 <__errno>
6700d440:	3c106701 	lui	s0,0x6701
6700d444:	0dc042bf 	jal	67010afc <getpid>
6700d448:	00408821 	move	s1,v0
6700d44c:	8e250000 	lw	a1,0(s1)
6700d450:	3c076701 	lui	a3,0x6701
6700d454:	3c0b6701 	lui	t3,0x6701
6700d458:	24e445a8 	addiu	a0,a3,17832
6700d45c:	00403021 	move	a2,v0
6700d460:	240a0406 	li	t2,1030
6700d464:	26022840 	addiu	v0,s0,10304
6700d468:	256740e8 	addiu	a3,t3,16616
6700d46c:	afaa0010 	sw	t2,16(sp)
6700d470:	0dc047e8 	jal	67011fa0 <printf>
6700d474:	afa20014 	sw	v0,20(sp)
6700d478:	8e509b10 	lw	s0,-25840(s2)
6700d47c:	0dc047bd 	jal	67011ef4 <gui_wm_delete_window>
6700d480:	8e040000 	lw	a0,0(s0)
6700d484:	1000ffb9 	b	6700d36c <setting_scene_list+0x1d8>
6700d488:	00000000 	nop
6700d48c:	0dc042c8 	jal	67010b20 <__errno>
6700d490:	3c116701 	lui	s1,0x6701
6700d494:	0dc042bf 	jal	67010afc <getpid>
6700d498:	00409021 	move	s2,v0
6700d49c:	3c106701 	lui	s0,0x6701
6700d4a0:	8e450000 	lw	a1,0(s2)
6700d4a4:	3c086701 	lui	t0,0x6701
6700d4a8:	24030069 	li	v1,105
6700d4ac:	250445e4 	addiu	a0,t0,17892
6700d4b0:	00403021 	move	a2,v0
6700d4b4:	262740e8 	addiu	a3,s1,16616
6700d4b8:	2612282c 	addiu	s2,s0,10284
6700d4bc:	afa30010 	sw	v1,16(sp)
6700d4c0:	0dc047e8 	jal	67011fa0 <printf>
6700d4c4:	afb20014 	sw	s2,20(sp)
6700d4c8:	0dc03113 	jal	6700c44c <_scene_list_unset_default_font>
6700d4cc:	00000000 	nop
6700d4d0:	1000ffa8 	b	6700d374 <setting_scene_list+0x1e0>
6700d4d4:	00000000 	nop
6700d4d8:	0dc031b7 	jal	6700c6dc <_scene_list_paint>
6700d4dc:	00000000 	nop
6700d4e0:	1000ff93 	b	6700d330 <setting_scene_list+0x19c>
6700d4e4:	3c046701 	lui	a0,0x6701
6700d4e8:	0dc042c8 	jal	67010b20 <__errno>
6700d4ec:	00000000 	nop
6700d4f0:	0dc042bf 	jal	67010afc <getpid>
6700d4f4:	00408821 	move	s1,v0
6700d4f8:	8e250000 	lw	a1,0(s1)
6700d4fc:	3c066701 	lui	a2,0x6701
6700d500:	3c0a6701 	lui	t2,0x6701
6700d504:	3c076701 	lui	a3,0x6701
6700d508:	24c4462c 	addiu	a0,a2,17964
6700d50c:	240b007e 	li	t3,126
6700d510:	00403021 	move	a2,v0
6700d514:	24e740e8 	addiu	a3,a3,16616
6700d518:	2542282c 	addiu	v0,t2,10284
6700d51c:	afab0010 	sw	t3,16(sp)
6700d520:	0dc047e8 	jal	67011fa0 <printf>
6700d524:	afa20014 	sw	v0,20(sp)
6700d528:	1000ffd4 	b	6700d47c <setting_scene_list+0x2e8>
6700d52c:	8e509b10 	lw	s0,-25840(s2)
6700d530:	0dc03640 	jal	6700d900 <headbar_paint>
6700d534:	00000000 	nop
6700d538:	8e509b10 	lw	s0,-25840(s2)
6700d53c:	8e060014 	lw	a2,20(s0)
6700d540:	14c00018 	bnez	a2,6700d5a4 <setting_scene_list+0x410>
6700d544:	3c0c6701 	lui	t4,0x6701
6700d548:	0dc02b38 	jal	6700ace0 <setting_list_widget_menu_create>
6700d54c:	2584ceb0 	addiu	a0,t4,-12624
6700d550:	8e259b10 	lw	a1,-25840(s1)
6700d554:	ae020014 	sw	v0,20(s0)
6700d558:	8ca40014 	lw	a0,20(a1)
6700d55c:	14800015 	bnez	a0,6700d5b4 <setting_scene_list+0x420>
6700d560:	00000000 	nop
6700d564:	0dc042c8 	jal	67010b20 <__errno>
6700d568:	00000000 	nop
6700d56c:	0dc042bf 	jal	67010afc <getpid>
6700d570:	00408021 	move	s0,v0
6700d574:	8e050000 	lw	a1,0(s0)
6700d578:	3c196701 	lui	t9,0x6701
6700d57c:	3c186701 	lui	t8,0x6701
6700d580:	3c0e6701 	lui	t6,0x6701
6700d584:	240f042d 	li	t7,1069
6700d588:	25cd2850 	addiu	t5,t6,10320
6700d58c:	27244664 	addiu	a0,t9,18020
6700d590:	00403021 	move	a2,v0
6700d594:	270740e8 	addiu	a3,t8,16616
6700d598:	afaf0010 	sw	t7,16(sp)
6700d59c:	0dc047e8 	jal	67011fa0 <printf>
6700d5a0:	afad0014 	sw	t5,20(sp)
6700d5a4:	0dc03396 	jal	6700ce58 <_delete_headbar>
6700d5a8:	00000000 	nop
6700d5ac:	1000ffb3 	b	6700d47c <setting_scene_list+0x2e8>
6700d5b0:	8e509b10 	lw	s0,-25840(s2)
6700d5b4:	0dc01e47 	jal	6700791c <setting_list_menu_main_enter>
6700d5b8:	00002821 	move	a1,zero
6700d5bc:	3c086701 	lui	t0,0x6701
6700d5c0:	8e519b10 	lw	s1,-25840(s2)
6700d5c4:	0dc036ab 	jal	6700daac <msgbox_create>
6700d5c8:	2504d18c 	addiu	a0,t0,-11892
6700d5cc:	8e439b10 	lw	v1,-25840(s2)
6700d5d0:	ae220028 	sw	v0,40(s1)
6700d5d4:	8c7f0028 	lw	ra,40(v1)
6700d5d8:	57e00017 	bnezl	ra,6700d638 <setting_scene_list+0x4a4>
6700d5dc:	8c650004 	lw	a1,4(v1)
6700d5e0:	0dc042c8 	jal	67010b20 <__errno>
6700d5e4:	00000000 	nop
6700d5e8:	0dc042bf 	jal	67010afc <getpid>
6700d5ec:	00408021 	move	s0,v0
6700d5f0:	8e050000 	lw	a1,0(s0)
6700d5f4:	3c0a6701 	lui	t2,0x6701
6700d5f8:	3c096701 	lui	t1,0x6701
6700d5fc:	3c046701 	lui	a0,0x6701
6700d600:	00403021 	move	a2,v0
6700d604:	25232864 	addiu	v1,t1,10340
6700d608:	248446a4 	addiu	a0,a0,18084
6700d60c:	254740e8 	addiu	a3,t2,16616
6700d610:	2402049a 	li	v0,1178
6700d614:	afa20010 	sw	v0,16(sp)
6700d618:	0dc047e8 	jal	67011fa0 <printf>
6700d61c:	afa30014 	sw	v1,20(sp)
6700d620:	0dc0344d 	jal	6700d134 <_delete_widget_menu>
6700d624:	00000000 	nop
6700d628:	0dc03396 	jal	6700ce58 <_delete_headbar>
6700d62c:	00000000 	nop
6700d630:	1000ff92 	b	6700d47c <setting_scene_list+0x2e8>
6700d634:	8e509b10 	lw	s0,-25840(s2)
6700d638:	27a40450 	addiu	a0,sp,1104
6700d63c:	80ab0001 	lb	t3,1(a1)
6700d640:	90b00000 	lbu	s0,0(a1)
6700d644:	000b5200 	sll	t2,t3,0x8
6700d648:	01501025 	or	v0,t2,s0
6700d64c:	afa20450 	sw	v0,1104(sp)
6700d650:	80a30003 	lb	v1,3(a1)
6700d654:	90a90002 	lbu	t1,2(a1)
6700d658:	00034200 	sll	t0,v1,0x8
6700d65c:	0109f825 	or	ra,t0,t1
6700d660:	afbf0454 	sw	ra,1108(sp)
6700d664:	80b90005 	lb	t9,5(a1)
6700d668:	90b80004 	lbu	t8,4(a1)
6700d66c:	00197a00 	sll	t7,t9,0x8
6700d670:	01f87025 	or	t6,t7,t8
6700d674:	afae0458 	sw	t6,1112(sp)
6700d678:	80ad0007 	lb	t5,7(a1)
6700d67c:	90ac0006 	lbu	t4,6(a1)
6700d680:	000d3200 	sll	a2,t5,0x8
6700d684:	00cc3825 	or	a3,a2,t4
6700d688:	afa7045c 	sw	a3,1116(sp)
6700d68c:	afa00460 	sw	zero,1120(sp)
6700d690:	0dc037d9 	jal	6700df64 <fusion_set_last_frame>
6700d694:	afa00464 	sw	zero,1124(sp)
6700d698:	0dc037dc 	jal	6700df70 <fusion_display>
6700d69c:	00002021 	move	a0,zero
6700d6a0:	2404ffff 	li	a0,-1
6700d6a4:	0dc0377f 	jal	6700ddfc <clear_key_msg_queue>
6700d6a8:	2405ffff 	li	a1,-1
6700d6ac:	2404ffff 	li	a0,-1
6700d6b0:	0dc0377f 	jal	6700ddfc <clear_key_msg_queue>
6700d6b4:	00002821 	move	a1,zero
6700d6b8:	3c106702 	lui	s0,0x6702
6700d6bc:	24050001 	li	a1,1
6700d6c0:	0dc0377f 	jal	6700ddfc <clear_key_msg_queue>
6700d6c4:	2404ffff 	li	a0,-1
6700d6c8:	8e059b20 	lw	a1,-25824(s0)
6700d6cc:	04a00012 	bltz	a1,6700d718 <setting_scene_list+0x584>
6700d6d0:	3c036702 	lui	v1,0x6702
6700d6d4:	8c649b1c 	lw	a0,-25828(v1)
6700d6d8:	14800006 	bnez	a0,6700d6f4 <setting_scene_list+0x560>
6700d6dc:	8e429b10 	lw	v0,-25840(s2)
6700d6e0:	10400005 	beqz	v0,6700d6f8 <setting_scene_list+0x564>
6700d6e4:	3c0c6701 	lui	t4,0x6701
6700d6e8:	8c420014 	lw	v0,20(v0)
6700d6ec:	5440004d 	bnezl	v0,6700d824 <setting_scene_list+0x690>
6700d6f0:	8c44000c 	lw	a0,12(v0)
6700d6f4:	3c0c6701 	lui	t4,0x6701
6700d6f8:	0dc047e8 	jal	67011fa0 <printf>
6700d6fc:	258446e0 	addiu	a0,t4,18144
6700d700:	24040800 	li	a0,2048
6700d704:	0dc047c3 	jal	67011f0c <gui_wm_send_key_message>
6700d708:	3c052000 	lui	a1,0x2000
6700d70c:	24040800 	li	a0,2048
6700d710:	0dc047c3 	jal	67011f0c <gui_wm_send_key_message>
6700d714:	3c050200 	lui	a1,0x200
6700d718:	3c0d6701 	lui	t5,0x6701
6700d71c:	0dc03776 	jal	6700ddd8 <register_sys_dispatcher>
6700d720:	25a4c90c 	addiu	a0,t5,-14068
6700d724:	10000003 	b	6700d734 <setting_scene_list+0x5a0>
6700d728:	24100001 	li	s0,1
6700d72c:	0dc03773 	jal	6700ddcc <dispatch_msg>
6700d730:	00000000 	nop
6700d734:	0dc03764 	jal	6700dd90 <get_msg>
6700d738:	27a40020 	addiu	a0,sp,32
6700d73c:	1050fffb 	beq	v0,s0,6700d72c <setting_scene_list+0x598>
6700d740:	27a40020 	addiu	a0,sp,32
6700d744:	0dc03779 	jal	6700dde4 <unregister_sys_dispatcher>
6700d748:	00000000 	nop
6700d74c:	0dc03377 	jal	6700cddc <_delete_volumebar>
6700d750:	00000000 	nop
6700d754:	0dc0344d 	jal	6700d134 <_delete_widget_menu>
6700d758:	0002802b 	sltu	s0,zero,v0
6700d75c:	0dc03396 	jal	6700ce58 <_delete_headbar>
6700d760:	0002800a 	movz	s0,zero,v0
6700d764:	8e449b10 	lw	a0,-25840(s2)
6700d768:	0002800a 	movz	s0,zero,v0
6700d76c:	8c820028 	lw	v0,40(a0)
6700d770:	14400027 	bnez	v0,6700d810 <setting_scene_list+0x67c>
6700d774:	00000000 	nop
6700d778:	0dc047bd 	jal	67011ef4 <gui_wm_delete_window>
6700d77c:	8c840000 	lw	a0,0(a0)
6700d780:	284f0000 	slti	t7,v0,0
6700d784:	0dc03113 	jal	6700c44c <_scene_list_unset_default_font>
6700d788:	000f800b 	movn	s0,zero,t7
6700d78c:	0dc02fa4 	jal	6700be90 <_scene_list_close_theme>
6700d790:	00000000 	nop
6700d794:	0dc02ef9 	jal	6700bbe4 <_scene_list_close_style_files>
6700d798:	0002800a 	movz	s0,zero,v0
6700d79c:	0dc03009 	jal	6700c024 <_scene_list_close_str_res>
6700d7a0:	0002800a 	movz	s0,zero,v0
6700d7a4:	0dc03035 	jal	6700c0d4 <_scene_list_delete_bg_bitmap>
6700d7a8:	0002800a 	movz	s0,zero,v0
6700d7ac:	3c0e6701 	lui	t6,0x6701
6700d7b0:	25d15ec4 	addiu	s1,t6,24260
6700d7b4:	02202021 	move	a0,s1
6700d7b8:	24050017 	li	a1,23
6700d7bc:	0dc00176 	jal	670005d8 <setting_cfg_write_all>
6700d7c0:	0002800a 	movz	s0,zero,v0
6700d7c4:	24050017 	li	a1,23
6700d7c8:	02202021 	move	a0,s1
6700d7cc:	0dc0005c 	jal	67000170 <setting_cfg_deinit>
6700d7d0:	0002800a 	movz	s0,zero,v0
6700d7d4:	8e459b10 	lw	a1,-25840(s2)
6700d7d8:	00001021 	move	v0,zero
6700d7dc:	1600fefb 	bnez	s0,6700d3cc <setting_scene_list+0x238>
6700d7e0:	aca0004c 	sw	zero,76(a1)
6700d7e4:	0dc042c8 	jal	67010b20 <__errno>
6700d7e8:	3c126701 	lui	s2,0x6701
6700d7ec:	0dc042bf 	jal	67010afc <getpid>
6700d7f0:	00408021 	move	s0,v0
6700d7f4:	3c186701 	lui	t8,0x6701
6700d7f8:	8e050000 	lw	a1,0(s0)
6700d7fc:	270446f4 	addiu	a0,t8,18164
6700d800:	00403021 	move	a2,v0
6700d804:	264740e8 	addiu	a3,s2,16616
6700d808:	1000feea 	b	6700d3b4 <setting_scene_list+0x220>
6700d80c:	24030513 	li	v1,1299
6700d810:	0dc036b1 	jal	6700dac4 <msgbox_delete>
6700d814:	00402021 	move	a0,v0
6700d818:	8e449b10 	lw	a0,-25840(s2)
6700d81c:	1000ffd6 	b	6700d778 <setting_scene_list+0x5e4>
6700d820:	ac800028 	sw	zero,40(a0)
6700d824:	24060001 	li	a2,1
6700d828:	0dc0366a 	jal	6700d9a8 <menu_set_cur_index>
6700d82c:	ac669b1c 	sw	a2,-25828(v1)
6700d830:	8e479b10 	lw	a3,-25840(s2)
6700d834:	3c116701 	lui	s1,0x6701
6700d838:	8ce40014 	lw	a0,20(a3)
6700d83c:	0dc0369a 	jal	6700da68 <menuview_set_menu>
6700d840:	8c85000c 	lw	a1,12(a0)
6700d844:	24040400 	li	a0,1024
6700d848:	0dc047c3 	jal	67011f0c <gui_wm_send_key_message>
6700d84c:	3c052000 	lui	a1,0x2000
6700d850:	24040400 	li	a0,1024
6700d854:	0dc047c3 	jal	67011f0c <gui_wm_send_key_message>
6700d858:	3c050400 	lui	a1,0x400
6700d85c:	8e059b20 	lw	a1,-25824(s0)
6700d860:	0dc047e8 	jal	67011fa0 <printf>
6700d864:	26244730 	addiu	a0,s1,18224
6700d868:	1000ffac 	b	6700d71c <setting_scene_list+0x588>
6700d86c:	3c0d6701 	lui	t5,0x6701

6700d870 <progress_box_proc_gui>:
6700d870:	3c030013 	lui	v1,0x13
6700d874:	3463007b 	ori	v1,v1,0x7b
6700d878:	0000000c 	syscall	# syscall 0x0013007b progress_box_proc_gui

6700d87c <progress_box_load_style>:
6700d87c:	3c030013 	lui	v1,0x13
6700d880:	3463007c 	ori	v1,v1,0x7c
6700d884:	0000000c 	syscall	# syscall 0x0013007c progress_box_load_style

6700d888 <progress_box_set_cur_step>:
6700d888:	3c030013 	lui	v1,0x13
6700d88c:	3463007d 	ori	v1,v1,0x7d
6700d890:	0000000c 	syscall	# syscall 0x0013007d progress_box_set_cur_step

6700d894 <dialog_paint>:
6700d894:	3c030013 	lui	v1,0x13
6700d898:	3463000c 	ori	v1,v1,0xc
6700d89c:	0000000c 	syscall	# syscall 0x0013000c dialog_paint

6700d8a0 <dialog_proc_gui>:
6700d8a0:	3c030013 	lui	v1,0x13
6700d8a4:	3463000d 	ori	v1,v1,0xd
6700d8a8:	0000000c 	syscall	# syscall 0x0013000d dialog_proc_gui

6700d8ac <dialog_create>:
6700d8ac:	3c030013 	lui	v1,0x13
6700d8b0:	3463000e 	ori	v1,v1,0xe
6700d8b4:	0000000c 	syscall	# syscall 0x0013000e dialog_create

6700d8b8 <dialog_delete>:
6700d8b8:	3c030013 	lui	v1,0x13
6700d8bc:	3463000f 	ori	v1,v1,0xf
6700d8c0:	0000000c 	syscall	# syscall 0x0013000f dialog_delete

6700d8c4 <dialog_modal>:
6700d8c4:	3c030013 	lui	v1,0x13
6700d8c8:	34630010 	ori	v1,v1,0x10
6700d8cc:	0000000c 	syscall	# syscall 0x00130010 dialog_modal

6700d8d0 <adjust_create>:
6700d8d0:	3c030013 	lui	v1,0x13
6700d8d4:	34630001 	ori	v1,v1,0x1
6700d8d8:	0000000c 	syscall	# syscall 0x00130001 adjust_create

6700d8dc <adjust_load_style>:
6700d8dc:	3c030013 	lui	v1,0x13
6700d8e0:	34630002 	ori	v1,v1,0x2
6700d8e4:	0000000c 	syscall	# syscall 0x00130002 adjust_load_style

6700d8e8 <adjust_delete>:
6700d8e8:	3c030013 	lui	v1,0x13
6700d8ec:	34630003 	ori	v1,v1,0x3
6700d8f0:	0000000c 	syscall	# syscall 0x00130003 adjust_delete

6700d8f4 <headbar_load_style>:
6700d8f4:	3c030013 	lui	v1,0x13
6700d8f8:	34630026 	ori	v1,v1,0x26
6700d8fc:	0000000c 	syscall	# syscall 0x00130026 headbar_load_style

6700d900 <headbar_paint>:
6700d900:	3c030013 	lui	v1,0x13
6700d904:	34630027 	ori	v1,v1,0x27
6700d908:	0000000c 	syscall	# syscall 0x00130027 headbar_paint

6700d90c <headbar_proc_gui>:
6700d90c:	3c030013 	lui	v1,0x13
6700d910:	34630028 	ori	v1,v1,0x28
6700d914:	0000000c 	syscall	# syscall 0x00130028 headbar_proc_gui

6700d918 <headbar_create>:
6700d918:	3c030013 	lui	v1,0x13
6700d91c:	34630029 	ori	v1,v1,0x29
6700d920:	0000000c 	syscall	# syscall 0x00130029 headbar_create

6700d924 <headbar_delete>:
6700d924:	3c030013 	lui	v1,0x13
6700d928:	3463002a 	ori	v1,v1,0x2a
6700d92c:	0000000c 	syscall	# syscall 0x0013002a headbar_delete

6700d930 <loadingbox_create>:
6700d930:	3c030013 	lui	v1,0x13
6700d934:	3463002b 	ori	v1,v1,0x2b
6700d938:	0000000c 	syscall	# syscall 0x0013002b loadingbox_create

6700d93c <loadingbox_delete>:
6700d93c:	3c030013 	lui	v1,0x13
6700d940:	3463002c 	ori	v1,v1,0x2c
6700d944:	0000000c 	syscall	# syscall 0x0013002c loadingbox_delete

6700d948 <loadingbox_paint>:
6700d948:	3c030013 	lui	v1,0x13
6700d94c:	3463002d 	ori	v1,v1,0x2d
6700d950:	0000000c 	syscall	# syscall 0x0013002d loadingbox_paint

6700d954 <loadingbox_proc_gui>:
6700d954:	3c030013 	lui	v1,0x13
6700d958:	3463002e 	ori	v1,v1,0x2e
6700d95c:	0000000c 	syscall	# syscall 0x0013002e loadingbox_proc_gui

6700d960 <adjust_paint>:
6700d960:	3c030013 	lui	v1,0x13
6700d964:	34630004 	ori	v1,v1,0x4
6700d968:	0000000c 	syscall	# syscall 0x00130004 adjust_paint

6700d96c <loadingbox_load_style>:
6700d96c:	3c030013 	lui	v1,0x13
6700d970:	3463002f 	ori	v1,v1,0x2f
6700d974:	0000000c 	syscall	# syscall 0x0013002f loadingbox_load_style

6700d978 <menuitem_create>:
6700d978:	3c030013 	lui	v1,0x13
6700d97c:	34630030 	ori	v1,v1,0x30
6700d980:	0000000c 	syscall	# syscall 0x00130030 menuitem_create

6700d984 <menuitem_delete>:
6700d984:	3c030013 	lui	v1,0x13
6700d988:	34630031 	ori	v1,v1,0x31
6700d98c:	0000000c 	syscall	# syscall 0x00130031 menuitem_delete

6700d990 <menu_create>:
6700d990:	3c030013 	lui	v1,0x13
6700d994:	34630032 	ori	v1,v1,0x32
6700d998:	0000000c 	syscall	# syscall 0x00130032 menu_create

6700d99c <menu_delete>:
6700d99c:	3c030013 	lui	v1,0x13
6700d9a0:	34630033 	ori	v1,v1,0x33
6700d9a4:	0000000c 	syscall	# syscall 0x00130033 menu_delete

6700d9a8 <menu_set_cur_index>:
6700d9a8:	3c030013 	lui	v1,0x13
6700d9ac:	34630034 	ori	v1,v1,0x34
6700d9b0:	0000000c 	syscall	# syscall 0x00130034 menu_set_cur_index

6700d9b4 <menu_get_cur_index>:
6700d9b4:	3c030013 	lui	v1,0x13
6700d9b8:	34630035 	ori	v1,v1,0x35
6700d9bc:	0000000c 	syscall	# syscall 0x00130035 menu_get_cur_index

6700d9c0 <adjust_get_current_val>:
6700d9c0:	3c030013 	lui	v1,0x13
6700d9c4:	34630005 	ori	v1,v1,0x5
6700d9c8:	0000000c 	syscall	# syscall 0x00130005 adjust_get_current_val

6700d9cc <menu_get_cur_item>:
6700d9cc:	3c030013 	lui	v1,0x13
6700d9d0:	34630039 	ori	v1,v1,0x39
6700d9d4:	0000000c 	syscall	# syscall 0x00130039 menu_get_cur_item

6700d9d8 <menu_get_item>:
6700d9d8:	3c030013 	lui	v1,0x13
6700d9dc:	3463003a 	ori	v1,v1,0x3a
6700d9e0:	0000000c 	syscall	# syscall 0x0013003a menu_get_item

6700d9e4 <menu_set_item>:
6700d9e4:	3c030013 	lui	v1,0x13
6700d9e8:	3463003b 	ori	v1,v1,0x3b
6700d9ec:	0000000c 	syscall	# syscall 0x0013003b menu_set_item

6700d9f0 <menu_append_item>:
6700d9f0:	3c030013 	lui	v1,0x13
6700d9f4:	3463003e 	ori	v1,v1,0x3e
6700d9f8:	0000000c 	syscall	# syscall 0x0013003e menu_append_item

6700d9fc <menu_append_items>:
6700d9fc:	3c030013 	lui	v1,0x13
6700da00:	3463003f 	ori	v1,v1,0x3f
6700da04:	0000000c 	syscall	# syscall 0x0013003f menu_append_items

6700da08 <menuview_create>:
6700da08:	3c030013 	lui	v1,0x13
6700da0c:	34630048 	ori	v1,v1,0x48
6700da10:	0000000c 	syscall	# syscall 0x00130048 menuview_create

6700da14 <menuview_delete>:
6700da14:	3c030013 	lui	v1,0x13
6700da18:	34630049 	ori	v1,v1,0x49
6700da1c:	0000000c 	syscall	# syscall 0x00130049 menuview_delete

6700da20 <menuview_paint>:
6700da20:	3c030013 	lui	v1,0x13
6700da24:	3463004a 	ori	v1,v1,0x4a
6700da28:	0000000c 	syscall	# syscall 0x0013004a menuview_paint

6700da2c <menuview_proc_gui>:
6700da2c:	3c030013 	lui	v1,0x13
6700da30:	3463004b 	ori	v1,v1,0x4b
6700da34:	0000000c 	syscall	# syscall 0x0013004b menuview_proc_gui

6700da38 <menuview_load_style>:
6700da38:	3c030013 	lui	v1,0x13
6700da3c:	3463004c 	ori	v1,v1,0x4c
6700da40:	0000000c 	syscall	# syscall 0x0013004c menuview_load_style

6700da44 <adjust_get_switch_status>:
6700da44:	3c030013 	lui	v1,0x13
6700da48:	34630007 	ori	v1,v1,0x7
6700da4c:	0000000c 	syscall	# syscall 0x00130007 adjust_get_switch_status

6700da50 <menuview_show>:
6700da50:	3c030013 	lui	v1,0x13
6700da54:	3463004d 	ori	v1,v1,0x4d
6700da58:	0000000c 	syscall	# syscall 0x0013004d menuview_show

6700da5c <menuview_hide>:
6700da5c:	3c030013 	lui	v1,0x13
6700da60:	3463004e 	ori	v1,v1,0x4e
6700da64:	0000000c 	syscall	# syscall 0x0013004e menuview_hide

6700da68 <menuview_set_menu>:
6700da68:	3c030013 	lui	v1,0x13
6700da6c:	3463004f 	ori	v1,v1,0x4f
6700da70:	0000000c 	syscall	# syscall 0x0013004f menuview_set_menu

6700da74 <menuview_get_menu>:
6700da74:	3c030013 	lui	v1,0x13
6700da78:	34630050 	ori	v1,v1,0x50
6700da7c:	0000000c 	syscall	# syscall 0x00130050 menuview_get_menu

6700da80 <adjust_proc_gui>:
6700da80:	3c030013 	lui	v1,0x13
6700da84:	0000000c 	syscall	# syscall 0x00130000 adjust_proc_gui

6700da88 <msgbox_proc_gui>:
6700da88:	3c030013 	lui	v1,0x13
6700da8c:	34630056 	ori	v1,v1,0x56
6700da90:	0000000c 	syscall	# syscall 0x00130056 msgbox_proc_gui

6700da94 <adjust_get_setting_time>:
6700da94:	3c030013 	lui	v1,0x13
6700da98:	34630008 	ori	v1,v1,0x8
6700da9c:	0000000c 	syscall	# syscall 0x00130008 adjust_get_setting_time

6700daa0 <msgbox_proc_sys>:
6700daa0:	3c030013 	lui	v1,0x13
6700daa4:	34630057 	ori	v1,v1,0x57
6700daa8:	0000000c 	syscall	# syscall 0x00130057 msgbox_proc_sys

6700daac <msgbox_create>:
6700daac:	3c030013 	lui	v1,0x13
6700dab0:	34630058 	ori	v1,v1,0x58
6700dab4:	0000000c 	syscall	# syscall 0x00130058 msgbox_create

6700dab8 <msgbox_paint>:
6700dab8:	3c030013 	lui	v1,0x13
6700dabc:	34630059 	ori	v1,v1,0x59
6700dac0:	0000000c 	syscall	# syscall 0x00130059 msgbox_paint

6700dac4 <msgbox_delete>:
6700dac4:	3c030013 	lui	v1,0x13
6700dac8:	3463005a 	ori	v1,v1,0x5a
6700dacc:	0000000c 	syscall	# syscall 0x0013005a msgbox_delete

6700dad0 <msgbox_load_style>:
6700dad0:	3c030013 	lui	v1,0x13
6700dad4:	3463005b 	ori	v1,v1,0x5b
6700dad8:	0000000c 	syscall	# syscall 0x0013005b msgbox_load_style

6700dadc <adjust_get_setting_date>:
6700dadc:	3c030013 	lui	v1,0x13
6700dae0:	34630009 	ori	v1,v1,0x9
6700dae4:	0000000c 	syscall	# syscall 0x00130009 adjust_get_setting_date

6700dae8 <softkeyboard_proc_gui>:
6700dae8:	3c030013 	lui	v1,0x13
6700daec:	34630063 	ori	v1,v1,0x63
6700daf0:	0000000c 	syscall	# syscall 0x00130063 softkeyboard_proc_gui

6700daf4 <softkeyboard_create>:
6700daf4:	3c030013 	lui	v1,0x13
6700daf8:	34630064 	ori	v1,v1,0x64
6700dafc:	0000000c 	syscall	# syscall 0x00130064 softkeyboard_create

6700db00 <softkeyboard_paint>:
6700db00:	3c030013 	lui	v1,0x13
6700db04:	34630065 	ori	v1,v1,0x65
6700db08:	0000000c 	syscall	# syscall 0x00130065 softkeyboard_paint

6700db0c <softkeyboard_delete>:
6700db0c:	3c030013 	lui	v1,0x13
6700db10:	34630066 	ori	v1,v1,0x66
6700db14:	0000000c 	syscall	# syscall 0x00130066 softkeyboard_delete

6700db18 <softkeyboard_get_text>:
6700db18:	3c030013 	lui	v1,0x13
6700db1c:	34630067 	ori	v1,v1,0x67
6700db20:	0000000c 	syscall	# syscall 0x00130067 softkeyboard_get_text

6700db24 <softkeyboard_set_text>:
6700db24:	3c030013 	lui	v1,0x13
6700db28:	34630068 	ori	v1,v1,0x68
6700db2c:	0000000c 	syscall	# syscall 0x00130068 softkeyboard_set_text

6700db30 <softkeyboard_load_style>:
6700db30:	3c030013 	lui	v1,0x13
6700db34:	3463006a 	ori	v1,v1,0x6a
6700db38:	0000000c 	syscall	# syscall 0x0013006a softkeyboard_load_style

6700db3c <volumebar_proc_gui>:
6700db3c:	3c030013 	lui	v1,0x13
6700db40:	3463006b 	ori	v1,v1,0x6b
6700db44:	0000000c 	syscall	# syscall 0x0013006b volumebar_proc_gui

6700db48 <volumebar_create>:
6700db48:	3c030013 	lui	v1,0x13
6700db4c:	3463006c 	ori	v1,v1,0x6c
6700db50:	0000000c 	syscall	# syscall 0x0013006c volumebar_create

6700db54 <volumebar_delete>:
6700db54:	3c030013 	lui	v1,0x13
6700db58:	3463006d 	ori	v1,v1,0x6d
6700db5c:	0000000c 	syscall	# syscall 0x0013006d volumebar_delete

6700db60 <volumebar_paint>:
6700db60:	3c030013 	lui	v1,0x13
6700db64:	3463006e 	ori	v1,v1,0x6e
6700db68:	0000000c 	syscall	# syscall 0x0013006e volumebar_paint

6700db6c <volumebar_load_style>:
6700db6c:	3c030013 	lui	v1,0x13
6700db70:	3463006f 	ori	v1,v1,0x6f
6700db74:	0000000c 	syscall	# syscall 0x0013006f volumebar_load_style

6700db78 <dialog_modal_load_style>:
6700db78:	3c030013 	lui	v1,0x13
6700db7c:	34630070 	ori	v1,v1,0x70
6700db80:	0000000c 	syscall	# syscall 0x00130070 dialog_modal_load_style

6700db84 <dialog_modal_paint>:
6700db84:	3c030013 	lui	v1,0x13
6700db88:	34630071 	ori	v1,v1,0x71
6700db8c:	0000000c 	syscall	# syscall 0x00130071 dialog_modal_paint

6700db90 <dialog_load_style>:
6700db90:	3c030013 	lui	v1,0x13
6700db94:	3463000b 	ori	v1,v1,0xb
6700db98:	0000000c 	syscall	# syscall 0x0013000b dialog_load_style

6700db9c <progress_box_create>:
6700db9c:	3c030013 	lui	v1,0x13
6700dba0:	34630078 	ori	v1,v1,0x78
6700dba4:	0000000c 	syscall	# syscall 0x00130078 progress_box_create

6700dba8 <progress_box_delete>:
6700dba8:	3c030013 	lui	v1,0x13
6700dbac:	34630079 	ori	v1,v1,0x79
6700dbb0:	0000000c 	syscall	# syscall 0x00130079 progress_box_delete

6700dbb4 <progress_box_paint>:
6700dbb4:	3c030013 	lui	v1,0x13
6700dbb8:	3463007a 	ori	v1,v1,0x7a
6700dbbc:	0000000c 	syscall	# syscall 0x0013007a progress_box_paint

6700dbc0 <close_style_file>:
6700dbc0:	3c03000d 	lui	v1,0xd
6700dbc4:	34630001 	ori	v1,v1,0x1
6700dbc8:	0000000c 	syscall	# syscall 0x000d0001 close_style_file
6700dbcc:	00000000 	nop

6700dbd0 <load_scene>:
6700dbd0:	3c03000d 	lui	v1,0xd
6700dbd4:	34630002 	ori	v1,v1,0x2
6700dbd8:	0000000c 	syscall	# syscall 0x000d0002 load_scene
6700dbdc:	00000000 	nop

6700dbe0 <free_scene>:
6700dbe0:	3c03000d 	lui	v1,0xd
6700dbe4:	34630003 	ori	v1,v1,0x3
6700dbe8:	0000000c 	syscall	# syscall 0x000d0003 free_scene
6700dbec:	00000000 	nop

6700dbf0 <get_scene_child>:
6700dbf0:	3c03000d 	lui	v1,0xd
6700dbf4:	34630004 	ori	v1,v1,0x4
6700dbf8:	0000000c 	syscall	# syscall 0x000d0004 get_scene_child
6700dbfc:	00000000 	nop

6700dc00 <get_resgroup_child>:
6700dc00:	3c03000d 	lui	v1,0xd
6700dc04:	34630006 	ori	v1,v1,0x6
6700dc08:	0000000c 	syscall	# syscall 0x000d0006 get_resgroup_child
6700dc0c:	00000000 	nop

6700dc10 <open_style_file>:
6700dc10:	3c03000d 	lui	v1,0xd
6700dc14:	0000000c 	syscall	# syscall 0x000d0000 open_style_file
6700dc18:	00000000 	nop

6700dc1c <sys_check_media_dir>:
6700dc1c:	3c030012 	lui	v1,0x12
6700dc20:	3463007c 	ori	v1,v1,0x7c
6700dc24:	0000000c 	syscall	# syscall 0x0012007c sys_check_media_dir

6700dc28 <sys_set_screensaver_idle_time>:
6700dc28:	3c030012 	lui	v1,0x12
6700dc2c:	3463007e 	ori	v1,v1,0x7e
6700dc30:	0000000c 	syscall	# syscall 0x0012007e sys_set_screensaver_idle_time

6700dc34 <sys_set_auto_standby_idle_time>:
6700dc34:	3c030012 	lui	v1,0x12
6700dc38:	34630081 	ori	v1,v1,0x81
6700dc3c:	0000000c 	syscall	# syscall 0x00120081 sys_set_auto_standby_idle_time

6700dc40 <sys_set_timed_shutdown_time>:
6700dc40:	3c030012 	lui	v1,0x12
6700dc44:	34630083 	ori	v1,v1,0x83
6700dc48:	0000000c 	syscall	# syscall 0x00120083 sys_set_timed_shutdown_time

6700dc4c <sys_set_lcd_backlight>:
6700dc4c:	3c030012 	lui	v1,0x12
6700dc50:	34630084 	ori	v1,v1,0x84
6700dc54:	0000000c 	syscall	# syscall 0x00120084 sys_set_lcd_backlight

6700dc58 <sys_set_rtc_date_time>:
6700dc58:	3c030012 	lui	v1,0x12
6700dc5c:	34630085 	ori	v1,v1,0x85
6700dc60:	0000000c 	syscall	# syscall 0x00120085 sys_set_rtc_date_time

6700dc64 <sys_get_rtc_date_time>:
6700dc64:	3c030012 	lui	v1,0x12
6700dc68:	34630086 	ori	v1,v1,0x86
6700dc6c:	0000000c 	syscall	# syscall 0x00120086 sys_get_rtc_date_time

6700dc70 <sys_set_rtc_drm_date_time>:
6700dc70:	3c030012 	lui	v1,0x12
6700dc74:	34630087 	ori	v1,v1,0x87
6700dc78:	0000000c 	syscall	# syscall 0x00120087 sys_set_rtc_drm_date_time

6700dc7c <sys_get_rtc_drm_date_time>:
6700dc7c:	3c030012 	lui	v1,0x12
6700dc80:	34630088 	ori	v1,v1,0x88
6700dc84:	0000000c 	syscall	# syscall 0x00120088 sys_get_rtc_drm_date_time

6700dc88 <sys_pm_set_clk_domain>:
6700dc88:	3c030012 	lui	v1,0x12
6700dc8c:	3463008f 	ori	v1,v1,0x8f
6700dc90:	0000000c 	syscall	# syscall 0x0012008f sys_pm_set_clk_domain

6700dc94 <sys_pm_clear_clk_domain>:
6700dc94:	3c030012 	lui	v1,0x12
6700dc98:	34630090 	ori	v1,v1,0x90
6700dc9c:	0000000c 	syscall	# syscall 0x00120090 sys_pm_clear_clk_domain

6700dca0 <sys_get_common_theme_res_dir>:
6700dca0:	3c030012 	lui	v1,0x12
6700dca4:	34630094 	ori	v1,v1,0x94
6700dca8:	0000000c 	syscall	# syscall 0x00120094 sys_get_common_theme_res_dir

6700dcac <set_timer>:
6700dcac:	3c030012 	lui	v1,0x12
6700dcb0:	3463000f 	ori	v1,v1,0xf
6700dcb4:	0000000c 	syscall	# syscall 0x0012000f set_timer

6700dcb8 <sys_get_common_string_res_dir>:
6700dcb8:	3c030012 	lui	v1,0x12
6700dcbc:	34630095 	ori	v1,v1,0x95
6700dcc0:	0000000c 	syscall	# syscall 0x00120095 sys_get_common_string_res_dir

6700dcc4 <restore_default_all_animation>:
6700dcc4:	3c030012 	lui	v1,0x12
6700dcc8:	34630099 	ori	v1,v1,0x99
6700dccc:	0000000c 	syscall	# syscall 0x00120099 restore_default_all_animation

6700dcd0 <sys_get_main_disk>:
6700dcd0:	3c030012 	lui	v1,0x12
6700dcd4:	3463009c 	ori	v1,v1,0x9c
6700dcd8:	0000000c 	syscall	# syscall 0x0012009c sys_get_main_disk

6700dcdc <sys_set_main_disk>:
6700dcdc:	3c030012 	lui	v1,0x12
6700dce0:	3463009d 	ori	v1,v1,0x9d
6700dce4:	0000000c 	syscall	# syscall 0x0012009d sys_set_main_disk

6700dce8 <set_single_shot_timer>:
6700dce8:	3c030012 	lui	v1,0x12
6700dcec:	34630010 	ori	v1,v1,0x10
6700dcf0:	0000000c 	syscall	# syscall 0x00120010 set_single_shot_timer

6700dcf4 <canvas_get_focus>:
6700dcf4:	3c030012 	lui	v1,0x12
6700dcf8:	3463009f 	ori	v1,v1,0x9f
6700dcfc:	0000000c 	syscall	# syscall 0x0012009f canvas_get_focus

6700dd00 <sys_get_media_dir>:
6700dd00:	3c030012 	lui	v1,0x12
6700dd04:	346300a6 	ori	v1,v1,0xa6
6700dd08:	0000000c 	syscall	# syscall 0x001200a6 sys_get_media_dir

6700dd0c <modify_timer>:
6700dd0c:	3c030012 	lui	v1,0x12
6700dd10:	34630011 	ori	v1,v1,0x11
6700dd14:	0000000c 	syscall	# syscall 0x00120011 modify_timer

6700dd18 <sys_forbid_interrupt_evt>:
6700dd18:	3c030012 	lui	v1,0x12
6700dd1c:	346300b3 	ori	v1,v1,0xb3
6700dd20:	0000000c 	syscall	# syscall 0x001200b3 sys_forbid_interrupt_evt

6700dd24 <sty_set_screen_size>:
6700dd24:	3c030012 	lui	v1,0x12
6700dd28:	346300b7 	ori	v1,v1,0xb7
6700dd2c:	0000000c 	syscall	# syscall 0x001200b7 sty_set_screen_size

6700dd30 <sys_load_displayer_config>:
6700dd30:	3c030012 	lui	v1,0x12
6700dd34:	346300ba 	ori	v1,v1,0xba
6700dd38:	0000000c 	syscall	# syscall 0x001200ba sys_load_displayer_config

6700dd3c <restart_timer>:
6700dd3c:	3c030012 	lui	v1,0x12
6700dd40:	34630013 	ori	v1,v1,0x13
6700dd44:	0000000c 	syscall	# syscall 0x00120013 restart_timer

6700dd48 <sys_string_to_displayer>:
6700dd48:	3c030012 	lui	v1,0x12
6700dd4c:	346300bf 	ori	v1,v1,0xbf
6700dd50:	0000000c 	syscall	# syscall 0x001200bf sys_string_to_displayer

6700dd54 <kill_timer>:
6700dd54:	3c030012 	lui	v1,0x12
6700dd58:	34630014 	ori	v1,v1,0x14
6700dd5c:	0000000c 	syscall	# syscall 0x00120014 kill_timer

6700dd60 <restore_default_bg_pic>:
6700dd60:	3c030012 	lui	v1,0x12
6700dd64:	34630022 	ori	v1,v1,0x22
6700dd68:	0000000c 	syscall	# syscall 0x00120022 restore_default_bg_pic

6700dd6c <get_user_bg_pic>:
6700dd6c:	3c030012 	lui	v1,0x12
6700dd70:	34630023 	ori	v1,v1,0x23
6700dd74:	0000000c 	syscall	# syscall 0x00120023 get_user_bg_pic

6700dd78 <applib_init>:
6700dd78:	3c030012 	lui	v1,0x12
6700dd7c:	34630036 	ori	v1,v1,0x36
6700dd80:	0000000c 	syscall	# syscall 0x00120036 applib_init

6700dd84 <applib_quit>:
6700dd84:	3c030012 	lui	v1,0x12
6700dd88:	34630037 	ori	v1,v1,0x37
6700dd8c:	0000000c 	syscall	# syscall 0x00120037 applib_quit

6700dd90 <get_msg>:
6700dd90:	3c030012 	lui	v1,0x12
6700dd94:	34630038 	ori	v1,v1,0x38
6700dd98:	0000000c 	syscall	# syscall 0x00120038 get_msg

6700dd9c <send_sync_msg>:
6700dd9c:	3c030012 	lui	v1,0x12
6700dda0:	34630039 	ori	v1,v1,0x39
6700dda4:	0000000c 	syscall	# syscall 0x00120039 send_sync_msg

6700dda8 <reply_sync_msg>:
6700dda8:	3c030012 	lui	v1,0x12
6700ddac:	3463003a 	ori	v1,v1,0x3a
6700ddb0:	0000000c 	syscall	# syscall 0x0012003a reply_sync_msg

6700ddb4 <send_async_msg>:
6700ddb4:	3c030012 	lui	v1,0x12
6700ddb8:	3463003b 	ori	v1,v1,0x3b
6700ddbc:	0000000c 	syscall	# syscall 0x0012003b send_async_msg

6700ddc0 <broadcast_msg>:
6700ddc0:	3c030012 	lui	v1,0x12
6700ddc4:	3463003c 	ori	v1,v1,0x3c
6700ddc8:	0000000c 	syscall	# syscall 0x0012003c broadcast_msg

6700ddcc <dispatch_msg>:
6700ddcc:	3c030012 	lui	v1,0x12
6700ddd0:	3463003d 	ori	v1,v1,0x3d
6700ddd4:	0000000c 	syscall	# syscall 0x0012003d dispatch_msg

6700ddd8 <register_sys_dispatcher>:
6700ddd8:	3c030012 	lui	v1,0x12
6700dddc:	3463003e 	ori	v1,v1,0x3e
6700dde0:	0000000c 	syscall	# syscall 0x0012003e register_sys_dispatcher

6700dde4 <unregister_sys_dispatcher>:
6700dde4:	3c030012 	lui	v1,0x12
6700dde8:	3463003f 	ori	v1,v1,0x3f
6700ddec:	0000000c 	syscall	# syscall 0x0012003f unregister_sys_dispatcher

6700ddf0 <exit_msg_loop>:
6700ddf0:	3c030012 	lui	v1,0x12
6700ddf4:	34630040 	ori	v1,v1,0x40
6700ddf8:	0000000c 	syscall	# syscall 0x00120040 exit_msg_loop

6700ddfc <clear_key_msg_queue>:
6700ddfc:	3c030012 	lui	v1,0x12
6700de00:	34630042 	ori	v1,v1,0x42
6700de04:	0000000c 	syscall	# syscall 0x00120042 clear_key_msg_queue

6700de08 <enter_background_mode>:
6700de08:	3c030012 	lui	v1,0x12
6700de0c:	34630043 	ori	v1,v1,0x43
6700de10:	0000000c 	syscall	# syscall 0x00120043 enter_background_mode

6700de14 <enter_foreground_mode>:
6700de14:	3c030012 	lui	v1,0x12
6700de18:	34630044 	ori	v1,v1,0x44
6700de1c:	0000000c 	syscall	# syscall 0x00120044 enter_foreground_mode

6700de20 <sty_open_common_pic_res>:
6700de20:	3c030012 	lui	v1,0x12
6700de24:	34630047 	ori	v1,v1,0x47
6700de28:	0000000c 	syscall	# syscall 0x00120047 sty_open_common_pic_res

6700de2c <sty_open_common_str_res>:
6700de2c:	3c030012 	lui	v1,0x12
6700de30:	34630048 	ori	v1,v1,0x48
6700de34:	0000000c 	syscall	# syscall 0x00120048 sty_open_common_str_res

6700de38 <sty_close_common_pic_res>:
6700de38:	3c030012 	lui	v1,0x12
6700de3c:	34630049 	ori	v1,v1,0x49
6700de40:	0000000c 	syscall	# syscall 0x00120049 sty_close_common_pic_res

6700de44 <sty_close_common_str_res>:
6700de44:	3c030012 	lui	v1,0x12
6700de48:	3463004a 	ori	v1,v1,0x4a
6700de4c:	0000000c 	syscall	# syscall 0x0012004a sty_close_common_str_res

6700de50 <sty_open_app_pic_res>:
6700de50:	3c030012 	lui	v1,0x12
6700de54:	3463004b 	ori	v1,v1,0x4b
6700de58:	0000000c 	syscall	# syscall 0x0012004b sty_open_app_pic_res

6700de5c <sty_open_app_str_res>:
6700de5c:	3c030012 	lui	v1,0x12
6700de60:	3463004c 	ori	v1,v1,0x4c
6700de64:	0000000c 	syscall	# syscall 0x0012004c sty_open_app_str_res

6700de68 <sty_close_app_pic_res>:
6700de68:	3c030012 	lui	v1,0x12
6700de6c:	3463004d 	ori	v1,v1,0x4d
6700de70:	0000000c 	syscall	# syscall 0x0012004d sty_close_app_pic_res

6700de74 <sty_close_app_str_res>:
6700de74:	3c030012 	lui	v1,0x12
6700de78:	3463004e 	ori	v1,v1,0x4e
6700de7c:	0000000c 	syscall	# syscall 0x0012004e sty_close_app_str_res

6700de80 <sty_set_app_scene>:
6700de80:	3c030012 	lui	v1,0x12
6700de84:	3463004f 	ori	v1,v1,0x4f
6700de88:	0000000c 	syscall	# syscall 0x0012004f sty_set_app_scene

6700de8c <sty_get_app_scene>:
6700de8c:	3c030012 	lui	v1,0x12
6700de90:	34630050 	ori	v1,v1,0x50
6700de94:	0000000c 	syscall	# syscall 0x00120050 sty_get_app_scene

6700de98 <sty_set_common_scene>:
6700de98:	3c030012 	lui	v1,0x12
6700de9c:	34630051 	ori	v1,v1,0x51
6700dea0:	0000000c 	syscall	# syscall 0x00120051 sty_set_common_scene

6700dea4 <sty_set_text_encoding>:
6700dea4:	3c030012 	lui	v1,0x12
6700dea8:	34630053 	ori	v1,v1,0x53
6700deac:	0000000c 	syscall	# syscall 0x00120053 sty_set_text_encoding

6700deb0 <sty_get_string>:
6700deb0:	3c030012 	lui	v1,0x12
6700deb4:	34630055 	ori	v1,v1,0x55
6700deb8:	0000000c 	syscall	# syscall 0x00120055 sty_get_string

6700debc <sty_draw_bitmap>:
6700debc:	3c030012 	lui	v1,0x12
6700dec0:	34630066 	ori	v1,v1,0x66
6700dec4:	0000000c 	syscall	# syscall 0x00120066 sty_draw_bitmap

6700dec8 <sty_create_bitmap>:
6700dec8:	3c030012 	lui	v1,0x12
6700decc:	34630068 	ori	v1,v1,0x68
6700ded0:	0000000c 	syscall	# syscall 0x00120068 sty_create_bitmap

6700ded4 <sty_delete_bitmap>:
6700ded4:	3c030012 	lui	v1,0x12
6700ded8:	3463006a 	ori	v1,v1,0x6a
6700dedc:	0000000c 	syscall	# syscall 0x0012006a sty_delete_bitmap

6700dee0 <sty_get_view_rotation>:
6700dee0:	3c030012 	lui	v1,0x12
6700dee4:	3463006d 	ori	v1,v1,0x6d
6700dee8:	0000000c 	syscall	# syscall 0x0012006d sty_get_view_rotation

6700deec <sty_set_screen_rotation>:
6700deec:	3c030012 	lui	v1,0x12
6700def0:	3463006e 	ori	v1,v1,0x6e
6700def4:	0000000c 	syscall	# syscall 0x0012006e sty_set_screen_rotation

6700def8 <sys_get_hotplugin_dev_info>:
6700def8:	3c030012 	lui	v1,0x12
6700defc:	34630071 	ori	v1,v1,0x71
6700df00:	0000000c 	syscall	# syscall 0x00120071 sys_get_hotplugin_dev_info

6700df04 <sys_get_app_theme_res_dir>:
6700df04:	3c030012 	lui	v1,0x12
6700df08:	34630072 	ori	v1,v1,0x72
6700df0c:	0000000c 	syscall	# syscall 0x00120072 sys_get_app_theme_res_dir

6700df10 <sys_get_app_string_res_dir>:
6700df10:	3c030012 	lui	v1,0x12
6700df14:	34630074 	ori	v1,v1,0x74
6700df18:	0000000c 	syscall	# syscall 0x00120074 sys_get_app_string_res_dir

6700df1c <sys_get_cur_language_codes>:
6700df1c:	3c030012 	lui	v1,0x12
6700df20:	34630075 	ori	v1,v1,0x75
6700df24:	0000000c 	syscall	# syscall 0x00120075 sys_get_cur_language_codes

6700df28 <sys_get_cur_language_id>:
6700df28:	3c030012 	lui	v1,0x12
6700df2c:	34630076 	ori	v1,v1,0x76
6700df30:	0000000c 	syscall	# syscall 0x00120076 sys_get_cur_language_id

6700df34 <sys_get_cur_support_language_list>:
6700df34:	3c030012 	lui	v1,0x12
6700df38:	34630079 	ori	v1,v1,0x79
6700df3c:	0000000c 	syscall	# syscall 0x00120079 sys_get_cur_support_language_list

6700df40 <sys_delete_cur_support_language_list>:
6700df40:	3c030012 	lui	v1,0x12
6700df44:	3463007a 	ori	v1,v1,0x7a
6700df48:	0000000c 	syscall	# syscall 0x0012007a sys_delete_cur_support_language_list

6700df4c <sys_get_default_font_file>:
6700df4c:	3c030012 	lui	v1,0x12
6700df50:	3463007b 	ori	v1,v1,0x7b
6700df54:	0000000c 	syscall	# syscall 0x0012007b sys_get_default_font_file

6700df58 <fusion_set_first_frame>:
6700df58:	3c030017 	lui	v1,0x17
6700df5c:	34630001 	ori	v1,v1,0x1
6700df60:	0000000c 	syscall	# syscall 0x00170001 fusion_set_first_frame

6700df64 <fusion_set_last_frame>:
6700df64:	3c030017 	lui	v1,0x17
6700df68:	34630002 	ori	v1,v1,0x2
6700df6c:	0000000c 	syscall	# syscall 0x00170002 fusion_set_last_frame

6700df70 <fusion_display>:
6700df70:	3c030017 	lui	v1,0x17
6700df74:	34630003 	ori	v1,v1,0x3
6700df78:	0000000c 	syscall	# syscall 0x00170003 fusion_display

6700df7c <fusion_set_config>:
6700df7c:	3c030017 	lui	v1,0x17
6700df80:	34630004 	ori	v1,v1,0x4
6700df84:	0000000c 	syscall	# syscall 0x00170004 fusion_set_config

6700df88 <fusion_get_config>:
6700df88:	3c030017 	lui	v1,0x17
6700df8c:	34630005 	ori	v1,v1,0x5
6700df90:	0000000c 	syscall	# syscall 0x00170005 fusion_get_config

6700df94 <fusion_update_config>:
6700df94:	3c030017 	lui	v1,0x17
6700df98:	34630006 	ori	v1,v1,0x6
6700df9c:	0000000c 	syscall	# syscall 0x00170006 fusion_update_config

6700dfa0 <fusion_set_effect>:
6700dfa0:	3c030017 	lui	v1,0x17
6700dfa4:	0000000c 	syscall	# syscall 0x00170000 fusion_set_effect

6700dfa8 <vfat_set_bit>:
6700dfa8:	27bdffe8 	addiu	sp,sp,-24
6700dfac:	afbe0010 	sw	s8,16(sp)
6700dfb0:	03a0f021 	move	s8,sp
6700dfb4:	afc40018 	sw	a0,24(s8)
6700dfb8:	afc5001c 	sw	a1,28(s8)
6700dfbc:	8fc2001c 	lw	v0,28(s8)
6700dfc0:	000210c2 	srl	v0,v0,0x3
6700dfc4:	afc20000 	sw	v0,0(s8)
6700dfc8:	8fc30018 	lw	v1,24(s8)
6700dfcc:	8fc20000 	lw	v0,0(s8)
6700dfd0:	00621021 	addu	v0,v1,v0
6700dfd4:	afc20004 	sw	v0,4(s8)
6700dfd8:	8fc20004 	lw	v0,4(s8)
6700dfdc:	90420000 	lbu	v0,0(v0)
6700dfe0:	a3c20008 	sb	v0,8(s8)
6700dfe4:	8fc40004 	lw	a0,4(s8)
6700dfe8:	8fc2001c 	lw	v0,28(s8)
6700dfec:	30430007 	andi	v1,v0,0x7
6700dff0:	24020001 	li	v0,1
6700dff4:	00621004 	sllv	v0,v0,v1
6700dff8:	00401821 	move	v1,v0
6700dffc:	93c20008 	lbu	v0,8(s8)
6700e000:	00621025 	or	v0,v1,v0
6700e004:	a0820000 	sb	v0,0(a0)
6700e008:	03c0e821 	move	sp,s8
6700e00c:	8fbe0010 	lw	s8,16(sp)
6700e010:	27bd0018 	addiu	sp,sp,24
6700e014:	03e00008 	jr	ra
6700e018:	00000000 	nop

6700e01c <exfat_format>:
6700e01c:	27bdff40 	addiu	sp,sp,-192
6700e020:	afbf00bc 	sw	ra,188(sp)
6700e024:	afbe00b8 	sw	s8,184(sp)
6700e028:	03a0f021 	move	s8,sp
6700e02c:	afc400c0 	sw	a0,192(s8)
6700e030:	afc00068 	sw	zero,104(s8)
6700e034:	8fc400c0 	lw	a0,192(s8)
6700e038:	27c50018 	addiu	a1,s8,24
6700e03c:	0dc04806 	jal	67012018 <sys_fstat>
6700e040:	00000000 	nop
6700e044:	afc200a0 	sw	v0,160(s8)
6700e048:	8fc200a0 	lw	v0,160(s8)
6700e04c:	04410003 	bgez	v0,6700e05c <exfat_format+0x40>
6700e050:	00000000 	nop
6700e054:	100002bb 	b	6700eb44 <exfat_format+0xb28>
6700e058:	00000000 	nop
6700e05c:	8fc20044 	lw	v0,68(s8)
6700e060:	afc2006c 	sw	v0,108(s8)
6700e064:	8fc20040 	lw	v0,64(s8)
6700e068:	afc200a4 	sw	v0,164(s8)
6700e06c:	24020009 	li	v0,9
6700e070:	a3c200ac 	sb	v0,172(s8)
6700e074:	2402ffea 	li	v0,-22
6700e078:	afc200a0 	sw	v0,160(s8)
6700e07c:	8fc300a4 	lw	v1,164(s8)
6700e080:	24020200 	li	v0,512
6700e084:	1062000b 	beq	v1,v0,6700e0b4 <exfat_format+0x98>
6700e088:	00000000 	nop
6700e08c:	8fc300a4 	lw	v1,164(s8)
6700e090:	24020400 	li	v0,1024
6700e094:	10620007 	beq	v1,v0,6700e0b4 <exfat_format+0x98>
6700e098:	00000000 	nop
6700e09c:	8fc300a4 	lw	v1,164(s8)
6700e0a0:	24020800 	li	v0,2048
6700e0a4:	10620003 	beq	v1,v0,6700e0b4 <exfat_format+0x98>
6700e0a8:	00000000 	nop
6700e0ac:	100002a5 	b	6700eb44 <exfat_format+0xb28>
6700e0b0:	00000000 	nop
6700e0b4:	8fc300a4 	lw	v1,164(s8)
6700e0b8:	24020400 	li	v0,1024
6700e0bc:	14620003 	bne	v1,v0,6700e0cc <exfat_format+0xb0>
6700e0c0:	00000000 	nop
6700e0c4:	2402000a 	li	v0,10
6700e0c8:	a3c200ac 	sb	v0,172(s8)
6700e0cc:	8fc300a4 	lw	v1,164(s8)
6700e0d0:	24020800 	li	v0,2048
6700e0d4:	14620003 	bne	v1,v0,6700e0e4 <exfat_format+0xc8>
6700e0d8:	00000000 	nop
6700e0dc:	2402000b 	li	v0,11
6700e0e0:	a3c200ac 	sb	v0,172(s8)
6700e0e4:	8fc2006c 	lw	v0,108(s8)
6700e0e8:	24037fff 	li	v1,32767
6700e0ec:	0062102a 	slt	v0,v1,v0
6700e0f0:	14400003 	bnez	v0,6700e100 <exfat_format+0xe4>
6700e0f4:	00000000 	nop
6700e0f8:	10000292 	b	6700eb44 <exfat_format+0xb28>
6700e0fc:	00000000 	nop
6700e100:	24020006 	li	v0,6
6700e104:	a3c200ad 	sb	v0,173(s8)
6700e108:	24020040 	li	v0,64
6700e10c:	afc20070 	sw	v0,112(s8)
6700e110:	8fc20070 	lw	v0,112(s8)
6700e114:	10400019 	beqz	v0,6700e17c <exfat_format+0x160>
6700e118:	00000000 	nop
6700e11c:	8fc20070 	lw	v0,112(s8)
6700e120:	00021940 	sll	v1,v0,0x5
6700e124:	8fc2006c 	lw	v0,108(s8)
6700e128:	00431823 	subu	v1,v0,v1
6700e12c:	8fc20070 	lw	v0,112(s8)
6700e130:	000211c0 	sll	v0,v0,0x7
6700e134:	0062001b 	divu	zero,v1,v0
6700e138:	004001f4 	teq	v0,zero,0x7
6700e13c:	00001012 	mflo	v0
6700e140:	afc20074 	sw	v0,116(s8)
6700e144:	8fc20074 	lw	v0,116(s8)
6700e148:	2c420081 	sltiu	v0,v0,129
6700e14c:	14400003 	bnez	v0,6700e15c <exfat_format+0x140>
6700e150:	00000000 	nop
6700e154:	10000009 	b	6700e17c <exfat_format+0x160>
6700e158:	00000000 	nop
6700e15c:	93c200ad 	lbu	v0,173(s8)
6700e160:	2442ffff 	addiu	v0,v0,-1
6700e164:	a3c200ad 	sb	v0,173(s8)
6700e168:	8fc20070 	lw	v0,112(s8)
6700e16c:	00021042 	srl	v0,v0,0x1
6700e170:	afc20070 	sw	v0,112(s8)
6700e174:	1000ffe6 	b	6700e110 <exfat_format+0xf4>
6700e178:	00000000 	nop
6700e17c:	8fc20070 	lw	v0,112(s8)
6700e180:	14400003 	bnez	v0,6700e190 <exfat_format+0x174>
6700e184:	00000000 	nop
6700e188:	1000026e 	b	6700eb44 <exfat_format+0xb28>
6700e18c:	00000000 	nop
6700e190:	8fc20074 	lw	v0,116(s8)
6700e194:	24420001 	addiu	v0,v0,1
6700e198:	afc20074 	sw	v0,116(s8)
6700e19c:	8fc20074 	lw	v0,116(s8)
6700e1a0:	afc20084 	sw	v0,132(s8)
6700e1a4:	8fc20074 	lw	v0,116(s8)
6700e1a8:	3042007f 	andi	v0,v0,0x7f
6700e1ac:	10400006 	beqz	v0,6700e1c8 <exfat_format+0x1ac>
6700e1b0:	00000000 	nop
6700e1b4:	8fc20074 	lw	v0,116(s8)
6700e1b8:	000211c2 	srl	v0,v0,0x7
6700e1bc:	000211c0 	sll	v0,v0,0x7
6700e1c0:	24420080 	addiu	v0,v0,128
6700e1c4:	afc20084 	sw	v0,132(s8)
6700e1c8:	24020080 	li	v0,128
6700e1cc:	afc20080 	sw	v0,128(s8)
6700e1d0:	8fc30084 	lw	v1,132(s8)
6700e1d4:	8fc20080 	lw	v0,128(s8)
6700e1d8:	00621021 	addu	v0,v1,v0
6700e1dc:	afc20084 	sw	v0,132(s8)
6700e1e0:	8fc3006c 	lw	v1,108(s8)
6700e1e4:	8fc20084 	lw	v0,132(s8)
6700e1e8:	00621823 	subu	v1,v1,v0
6700e1ec:	8fc20070 	lw	v0,112(s8)
6700e1f0:	0062001a 	div	zero,v1,v0
6700e1f4:	004001f4 	teq	v0,zero,0x7
6700e1f8:	00001012 	mflo	v0
6700e1fc:	afc20078 	sw	v0,120(s8)
6700e200:	8fc20078 	lw	v0,120(s8)
6700e204:	afc200b0 	sw	v0,176(s8)
6700e208:	8fc200b0 	lw	v0,176(s8)
6700e20c:	04410004 	bgez	v0,6700e220 <exfat_format+0x204>
6700e210:	00000000 	nop
6700e214:	8fc300b0 	lw	v1,176(s8)
6700e218:	24630007 	addiu	v1,v1,7
6700e21c:	afc300b0 	sw	v1,176(s8)
6700e220:	8fc400b0 	lw	a0,176(s8)
6700e224:	000410c3 	sra	v0,a0,0x3
6700e228:	afc2007c 	sw	v0,124(s8)
6700e22c:	8fc20078 	lw	v0,120(s8)
6700e230:	30420007 	andi	v0,v0,0x7
6700e234:	10400004 	beqz	v0,6700e248 <exfat_format+0x22c>
6700e238:	00000000 	nop
6700e23c:	8fc2007c 	lw	v0,124(s8)
6700e240:	24420001 	addiu	v0,v0,1
6700e244:	afc2007c 	sw	v0,124(s8)
6700e248:	8fc30070 	lw	v1,112(s8)
6700e24c:	8fc200a4 	lw	v0,164(s8)
6700e250:	70621002 	mul	v0,v1,v0
6700e254:	afc200a8 	sw	v0,168(s8)
6700e258:	24020002 	li	v0,2
6700e25c:	afc20088 	sw	v0,136(s8)
6700e260:	afc0008c 	sw	zero,140(s8)
6700e264:	8fc2007c 	lw	v0,124(s8)
6700e268:	afc2009c 	sw	v0,156(s8)
6700e26c:	8fc2009c 	lw	v0,156(s8)
6700e270:	1840000a 	blez	v0,6700e29c <exfat_format+0x280>
6700e274:	00000000 	nop
6700e278:	8fc2008c 	lw	v0,140(s8)
6700e27c:	24420001 	addiu	v0,v0,1
6700e280:	afc2008c 	sw	v0,140(s8)
6700e284:	8fc3009c 	lw	v1,156(s8)
6700e288:	8fc200a8 	lw	v0,168(s8)
6700e28c:	00621023 	subu	v0,v1,v0
6700e290:	afc2009c 	sw	v0,156(s8)
6700e294:	1000fff5 	b	6700e26c <exfat_format+0x250>
6700e298:	00000000 	nop
6700e29c:	8fc2008c 	lw	v0,140(s8)
6700e2a0:	24420002 	addiu	v0,v0,2
6700e2a4:	afc20090 	sw	v0,144(s8)
6700e2a8:	afc00094 	sw	zero,148(s8)
6700e2ac:	240216d0 	li	v0,5840
6700e2b0:	afc2009c 	sw	v0,156(s8)
6700e2b4:	8fc2009c 	lw	v0,156(s8)
6700e2b8:	1840000a 	blez	v0,6700e2e4 <exfat_format+0x2c8>
6700e2bc:	00000000 	nop
6700e2c0:	8fc20094 	lw	v0,148(s8)
6700e2c4:	24420001 	addiu	v0,v0,1
6700e2c8:	afc20094 	sw	v0,148(s8)
6700e2cc:	8fc3009c 	lw	v1,156(s8)
6700e2d0:	8fc200a8 	lw	v0,168(s8)
6700e2d4:	00621023 	subu	v0,v1,v0
6700e2d8:	afc2009c 	sw	v0,156(s8)
6700e2dc:	1000fff5 	b	6700e2b4 <exfat_format+0x298>
6700e2e0:	00000000 	nop
6700e2e4:	2402fff4 	li	v0,-12
6700e2e8:	afc200a0 	sw	v0,160(s8)
6700e2ec:	24042000 	li	a0,8192
6700e2f0:	240500d0 	li	a1,208
6700e2f4:	0dc04818 	jal	67012060 <kmalloc>
6700e2f8:	00000000 	nop
6700e2fc:	afc20068 	sw	v0,104(s8)
6700e300:	8fc20068 	lw	v0,104(s8)
6700e304:	14400003 	bnez	v0,6700e314 <exfat_format+0x2f8>
6700e308:	00000000 	nop
6700e30c:	1000020d 	b	6700eb44 <exfat_format+0xb28>
6700e310:	00000000 	nop
6700e314:	8fc20068 	lw	v0,104(s8)
6700e318:	afc2005c 	sw	v0,92(s8)
6700e31c:	8fc4005c 	lw	a0,92(s8)
6700e320:	00002821 	move	a1,zero
6700e324:	24061800 	li	a2,6144
6700e328:	0dc04748 	jal	67011d20 <memset>
6700e32c:	00000000 	nop
6700e330:	8fc4005c 	lw	a0,92(s8)
6700e334:	3c026702 	lui	v0,0x6702
6700e338:	24458b78 	addiu	a1,v0,-29832
6700e33c:	24060200 	li	a2,512
6700e340:	0dc046c8 	jal	67011b20 <memcpy>
6700e344:	00000000 	nop
6700e348:	8fc3005c 	lw	v1,92(s8)
6700e34c:	2402ffeb 	li	v0,-21
6700e350:	a0620000 	sb	v0,0(v1)
6700e354:	8fc3005c 	lw	v1,92(s8)
6700e358:	24020076 	li	v0,118
6700e35c:	a0620001 	sb	v0,1(v1)
6700e360:	8fc3005c 	lw	v1,92(s8)
6700e364:	2402ff90 	li	v0,-112
6700e368:	a0620002 	sb	v0,2(v1)
6700e36c:	8fc2005c 	lw	v0,92(s8)
6700e370:	24420003 	addiu	v0,v0,3
6700e374:	00402021 	move	a0,v0
6700e378:	3c026701 	lui	v0,0x6701
6700e37c:	24452874 	addiu	a1,v0,10356
6700e380:	24060008 	li	a2,8
6700e384:	0dc046c8 	jal	67011b20 <memcpy>
6700e388:	00000000 	nop
6700e38c:	8fc2005c 	lw	v0,92(s8)
6700e390:	00002021 	move	a0,zero
6700e394:	00002821 	move	a1,zero
6700e398:	ac440040 	sw	a0,64(v0)
6700e39c:	ac450044 	sw	a1,68(v0)
6700e3a0:	8fc3005c 	lw	v1,92(s8)
6700e3a4:	8fc2006c 	lw	v0,108(s8)
6700e3a8:	ac620048 	sw	v0,72(v1)
6700e3ac:	ac60004c 	sw	zero,76(v1)
6700e3b0:	8fc3005c 	lw	v1,92(s8)
6700e3b4:	8fc20080 	lw	v0,128(s8)
6700e3b8:	ac620050 	sw	v0,80(v1)
6700e3bc:	8fc3005c 	lw	v1,92(s8)
6700e3c0:	8fc20074 	lw	v0,116(s8)
6700e3c4:	ac620054 	sw	v0,84(v1)
6700e3c8:	8fc3005c 	lw	v1,92(s8)
6700e3cc:	8fc20084 	lw	v0,132(s8)
6700e3d0:	ac620058 	sw	v0,88(v1)
6700e3d4:	8fc3005c 	lw	v1,92(s8)
6700e3d8:	8fc20078 	lw	v0,120(s8)
6700e3dc:	ac62005c 	sw	v0,92(v1)
6700e3e0:	8fc4005c 	lw	a0,92(s8)
6700e3e4:	8fc3008c 	lw	v1,140(s8)
6700e3e8:	8fc20094 	lw	v0,148(s8)
6700e3ec:	00621021 	addu	v0,v1,v0
6700e3f0:	24420002 	addiu	v0,v0,2
6700e3f4:	ac820060 	sw	v0,96(a0)
6700e3f8:	8fc3005c 	lw	v1,92(s8)
6700e3fc:	93c200ac 	lbu	v0,172(s8)
6700e400:	a062006c 	sb	v0,108(v1)
6700e404:	8fc3005c 	lw	v1,92(s8)
6700e408:	93c200ad 	lbu	v0,173(s8)
6700e40c:	a062006d 	sb	v0,109(v1)
6700e410:	8fc3005c 	lw	v1,92(s8)
6700e414:	24020001 	li	v0,1
6700e418:	a062006e 	sb	v0,110(v1)
6700e41c:	8fc3005c 	lw	v1,92(s8)
6700e420:	2402ffff 	li	v0,-1
6700e424:	a0620070 	sb	v0,112(v1)
6700e428:	8fc3005c 	lw	v1,92(s8)
6700e42c:	2402aa55 	li	v0,-21931
6700e430:	a46201fe 	sh	v0,510(v1)
6700e434:	afc0009c 	sw	zero,156(s8)
6700e438:	8fc2009c 	lw	v0,156(s8)
6700e43c:	28420008 	slti	v0,v0,8
6700e440:	1040000c 	beqz	v0,6700e474 <exfat_format+0x458>
6700e444:	00000000 	nop
6700e448:	8fc3005c 	lw	v1,92(s8)
6700e44c:	8fc2009c 	lw	v0,156(s8)
6700e450:	00021240 	sll	v0,v0,0x9
6700e454:	00431821 	addu	v1,v0,v1
6700e458:	2402aa55 	li	v0,-21931
6700e45c:	a46203fe 	sh	v0,1022(v1)
6700e460:	8fc2009c 	lw	v0,156(s8)
6700e464:	24420001 	addiu	v0,v0,1
6700e468:	afc2009c 	sw	v0,156(s8)
6700e46c:	1000fff2 	b	6700e438 <exfat_format+0x41c>
6700e470:	00000000 	nop
6700e474:	24021600 	li	v0,5632
6700e478:	afc2009c 	sw	v0,156(s8)
6700e47c:	afc00060 	sw	zero,96(s8)
6700e480:	afc00098 	sw	zero,152(s8)
6700e484:	8fc20098 	lw	v0,152(s8)
6700e488:	8fc3009c 	lw	v1,156(s8)
6700e48c:	0043102a 	slt	v0,v0,v1
6700e490:	10400024 	beqz	v0,6700e524 <exfat_format+0x508>
6700e494:	00000000 	nop
6700e498:	8fc30098 	lw	v1,152(s8)
6700e49c:	2402006a 	li	v0,106
6700e4a0:	1062001b 	beq	v1,v0,6700e510 <exfat_format+0x4f4>
6700e4a4:	00000000 	nop
6700e4a8:	8fc30098 	lw	v1,152(s8)
6700e4ac:	2402006b 	li	v0,107
6700e4b0:	10620017 	beq	v1,v0,6700e510 <exfat_format+0x4f4>
6700e4b4:	00000000 	nop
6700e4b8:	8fc30098 	lw	v1,152(s8)
6700e4bc:	24020070 	li	v0,112
6700e4c0:	10620013 	beq	v1,v0,6700e510 <exfat_format+0x4f4>
6700e4c4:	00000000 	nop
6700e4c8:	8fc20060 	lw	v0,96(s8)
6700e4cc:	00022042 	srl	a0,v0,0x1
6700e4d0:	8fc30068 	lw	v1,104(s8)
6700e4d4:	8fc20098 	lw	v0,152(s8)
6700e4d8:	00621021 	addu	v0,v1,v0
6700e4dc:	90420000 	lbu	v0,0(v0)
6700e4e0:	00822021 	addu	a0,a0,v0
6700e4e4:	afc400b4 	sw	a0,180(s8)
6700e4e8:	8fc20060 	lw	v0,96(s8)
6700e4ec:	30420001 	andi	v0,v0,0x1
6700e4f0:	10400005 	beqz	v0,6700e508 <exfat_format+0x4ec>
6700e4f4:	00000000 	nop
6700e4f8:	3c028000 	lui	v0,0x8000
6700e4fc:	8fc500b4 	lw	a1,180(s8)
6700e500:	00a22821 	addu	a1,a1,v0
6700e504:	afc500b4 	sw	a1,180(s8)
6700e508:	8fc200b4 	lw	v0,180(s8)
6700e50c:	afc20060 	sw	v0,96(s8)
6700e510:	8fc20098 	lw	v0,152(s8)
6700e514:	24420001 	addiu	v0,v0,1
6700e518:	afc20098 	sw	v0,152(s8)
6700e51c:	1000ffd9 	b	6700e484 <exfat_format+0x468>
6700e520:	00000000 	nop
6700e524:	afc00098 	sw	zero,152(s8)
6700e528:	8fc20098 	lw	v0,152(s8)
6700e52c:	28420080 	slti	v0,v0,128
6700e530:	1040000c 	beqz	v0,6700e564 <exfat_format+0x548>
6700e534:	00000000 	nop
6700e538:	8fc3005c 	lw	v1,92(s8)
6700e53c:	8fc20098 	lw	v0,152(s8)
6700e540:	00021080 	sll	v0,v0,0x2
6700e544:	00431821 	addu	v1,v0,v1
6700e548:	8fc20060 	lw	v0,96(s8)
6700e54c:	ac621600 	sw	v0,5632(v1)
6700e550:	8fc20098 	lw	v0,152(s8)
6700e554:	24420001 	addiu	v0,v0,1
6700e558:	afc20098 	sw	v0,152(s8)
6700e55c:	1000fff2 	b	6700e528 <exfat_format+0x50c>
6700e560:	00000000 	nop
6700e564:	afa00010 	sw	zero,16(sp)
6700e568:	8fc400c0 	lw	a0,192(s8)
6700e56c:	00003021 	move	a2,zero
6700e570:	00003821 	move	a3,zero
6700e574:	0dc04803 	jal	6701200c <sys_lseek>
6700e578:	00000000 	nop
6700e57c:	afc200a0 	sw	v0,160(s8)
6700e580:	24021800 	li	v0,6144
6700e584:	afc2009c 	sw	v0,156(s8)
6700e588:	8fc400c0 	lw	a0,192(s8)
6700e58c:	8fc50068 	lw	a1,104(s8)
6700e590:	8fc6009c 	lw	a2,156(s8)
6700e594:	0dc04800 	jal	67012000 <sys_write>
6700e598:	00000000 	nop
6700e59c:	afc200a0 	sw	v0,160(s8)
6700e5a0:	8fc300a0 	lw	v1,160(s8)
6700e5a4:	8fc2009c 	lw	v0,156(s8)
6700e5a8:	10620003 	beq	v1,v0,6700e5b8 <exfat_format+0x59c>
6700e5ac:	00000000 	nop
6700e5b0:	10000164 	b	6700eb44 <exfat_format+0xb28>
6700e5b4:	00000000 	nop
6700e5b8:	8fc400c0 	lw	a0,192(s8)
6700e5bc:	8fc50068 	lw	a1,104(s8)
6700e5c0:	8fc6009c 	lw	a2,156(s8)
6700e5c4:	0dc04800 	jal	67012000 <sys_write>
6700e5c8:	00000000 	nop
6700e5cc:	afc200a0 	sw	v0,160(s8)
6700e5d0:	8fc300a0 	lw	v1,160(s8)
6700e5d4:	8fc2009c 	lw	v0,156(s8)
6700e5d8:	10620003 	beq	v1,v0,6700e5e8 <exfat_format+0x5cc>
6700e5dc:	00000000 	nop
6700e5e0:	10000158 	b	6700eb44 <exfat_format+0xb28>
6700e5e4:	00000000 	nop
6700e5e8:	8fc40068 	lw	a0,104(s8)
6700e5ec:	00002821 	move	a1,zero
6700e5f0:	24060200 	li	a2,512
6700e5f4:	0dc04748 	jal	67011d20 <memset>
6700e5f8:	00000000 	nop
6700e5fc:	8fc20068 	lw	v0,104(s8)
6700e600:	afc20064 	sw	v0,100(s8)
6700e604:	8fc30064 	lw	v1,100(s8)
6700e608:	2402fff8 	li	v0,-8
6700e60c:	ac620000 	sw	v0,0(v1)
6700e610:	8fc20064 	lw	v0,100(s8)
6700e614:	24420004 	addiu	v0,v0,4
6700e618:	afc20064 	sw	v0,100(s8)
6700e61c:	8fc30064 	lw	v1,100(s8)
6700e620:	2402ffff 	li	v0,-1
6700e624:	ac620000 	sw	v0,0(v1)
6700e628:	8fc20064 	lw	v0,100(s8)
6700e62c:	24420004 	addiu	v0,v0,4
6700e630:	afc20064 	sw	v0,100(s8)
6700e634:	24020003 	li	v0,3
6700e638:	afc2009c 	sw	v0,156(s8)
6700e63c:	24020001 	li	v0,1
6700e640:	afc20098 	sw	v0,152(s8)
6700e644:	8fc20098 	lw	v0,152(s8)
6700e648:	8fc3008c 	lw	v1,140(s8)
6700e64c:	0043102a 	slt	v0,v0,v1
6700e650:	1040000f 	beqz	v0,6700e690 <exfat_format+0x674>
6700e654:	00000000 	nop
6700e658:	8fc30064 	lw	v1,100(s8)
6700e65c:	8fc2009c 	lw	v0,156(s8)
6700e660:	ac620000 	sw	v0,0(v1)
6700e664:	8fc20064 	lw	v0,100(s8)
6700e668:	24420004 	addiu	v0,v0,4
6700e66c:	afc20064 	sw	v0,100(s8)
6700e670:	8fc20098 	lw	v0,152(s8)
6700e674:	24420001 	addiu	v0,v0,1
6700e678:	afc20098 	sw	v0,152(s8)
6700e67c:	8fc2009c 	lw	v0,156(s8)
6700e680:	24420001 	addiu	v0,v0,1
6700e684:	afc2009c 	sw	v0,156(s8)
6700e688:	1000ffee 	b	6700e644 <exfat_format+0x628>
6700e68c:	00000000 	nop
6700e690:	8fc30064 	lw	v1,100(s8)
6700e694:	2402ffff 	li	v0,-1
6700e698:	ac620000 	sw	v0,0(v1)
6700e69c:	8fc20064 	lw	v0,100(s8)
6700e6a0:	24420004 	addiu	v0,v0,4
6700e6a4:	afc20064 	sw	v0,100(s8)
6700e6a8:	8fc2008c 	lw	v0,140(s8)
6700e6ac:	24420003 	addiu	v0,v0,3
6700e6b0:	afc2009c 	sw	v0,156(s8)
6700e6b4:	24020001 	li	v0,1
6700e6b8:	afc20098 	sw	v0,152(s8)
6700e6bc:	8fc20098 	lw	v0,152(s8)
6700e6c0:	8fc30094 	lw	v1,148(s8)
6700e6c4:	0043102a 	slt	v0,v0,v1
6700e6c8:	1040000f 	beqz	v0,6700e708 <exfat_format+0x6ec>
6700e6cc:	00000000 	nop
6700e6d0:	8fc30064 	lw	v1,100(s8)
6700e6d4:	8fc2009c 	lw	v0,156(s8)
6700e6d8:	ac620000 	sw	v0,0(v1)
6700e6dc:	8fc20064 	lw	v0,100(s8)
6700e6e0:	24420004 	addiu	v0,v0,4
6700e6e4:	afc20064 	sw	v0,100(s8)
6700e6e8:	8fc20098 	lw	v0,152(s8)
6700e6ec:	24420001 	addiu	v0,v0,1
6700e6f0:	afc20098 	sw	v0,152(s8)
6700e6f4:	8fc2009c 	lw	v0,156(s8)
6700e6f8:	24420001 	addiu	v0,v0,1
6700e6fc:	afc2009c 	sw	v0,156(s8)
6700e700:	1000ffee 	b	6700e6bc <exfat_format+0x6a0>
6700e704:	00000000 	nop
6700e708:	8fc30064 	lw	v1,100(s8)
6700e70c:	2402ffff 	li	v0,-1
6700e710:	ac620000 	sw	v0,0(v1)
6700e714:	8fc20064 	lw	v0,100(s8)
6700e718:	24420004 	addiu	v0,v0,4
6700e71c:	afc20064 	sw	v0,100(s8)
6700e720:	8fc30064 	lw	v1,100(s8)
6700e724:	2402ffff 	li	v0,-1
6700e728:	ac620000 	sw	v0,0(v1)
6700e72c:	8fc30080 	lw	v1,128(s8)
6700e730:	8fc200a4 	lw	v0,164(s8)
6700e734:	70622002 	mul	a0,v1,v0
6700e738:	00042fc3 	sra	a1,a0,0x1f
6700e73c:	00801021 	move	v0,a0
6700e740:	00a01821 	move	v1,a1
6700e744:	afa00010 	sw	zero,16(sp)
6700e748:	8fc400c0 	lw	a0,192(s8)
6700e74c:	00403021 	move	a2,v0
6700e750:	00603821 	move	a3,v1
6700e754:	0dc04803 	jal	6701200c <sys_lseek>
6700e758:	00000000 	nop
6700e75c:	afc200a0 	sw	v0,160(s8)
6700e760:	8fc400c0 	lw	a0,192(s8)
6700e764:	8fc50068 	lw	a1,104(s8)
6700e768:	24060200 	li	a2,512
6700e76c:	0dc04800 	jal	67012000 <sys_write>
6700e770:	00000000 	nop
6700e774:	afc200a0 	sw	v0,160(s8)
6700e778:	8fc300a0 	lw	v1,160(s8)
6700e77c:	24020200 	li	v0,512
6700e780:	10620003 	beq	v1,v0,6700e790 <exfat_format+0x774>
6700e784:	00000000 	nop
6700e788:	100000ee 	b	6700eb44 <exfat_format+0xb28>
6700e78c:	00000000 	nop
6700e790:	8fc3008c 	lw	v1,140(s8)
6700e794:	8fc20094 	lw	v0,148(s8)
6700e798:	00621021 	addu	v0,v1,v0
6700e79c:	24420001 	addiu	v0,v0,1
6700e7a0:	afc2009c 	sw	v0,156(s8)
6700e7a4:	8fc40068 	lw	a0,104(s8)
6700e7a8:	00002821 	move	a1,zero
6700e7ac:	24061000 	li	a2,4096
6700e7b0:	0dc04748 	jal	67011d20 <memset>
6700e7b4:	00000000 	nop
6700e7b8:	afc00098 	sw	zero,152(s8)
6700e7bc:	8fc20098 	lw	v0,152(s8)
6700e7c0:	8fc3009c 	lw	v1,156(s8)
6700e7c4:	0043102a 	slt	v0,v0,v1
6700e7c8:	1040000a 	beqz	v0,6700e7f4 <exfat_format+0x7d8>
6700e7cc:	00000000 	nop
6700e7d0:	8fc40068 	lw	a0,104(s8)
6700e7d4:	8fc50098 	lw	a1,152(s8)
6700e7d8:	0dc037ea 	jal	6700dfa8 <vfat_set_bit>
6700e7dc:	00000000 	nop
6700e7e0:	8fc20098 	lw	v0,152(s8)
6700e7e4:	24420001 	addiu	v0,v0,1
6700e7e8:	afc20098 	sw	v0,152(s8)
6700e7ec:	1000fff3 	b	6700e7bc <exfat_format+0x7a0>
6700e7f0:	00000000 	nop
6700e7f4:	8fc3008c 	lw	v1,140(s8)
6700e7f8:	8fc200a4 	lw	v0,164(s8)
6700e7fc:	70621802 	mul	v1,v1,v0
6700e800:	8fc20070 	lw	v0,112(s8)
6700e804:	70621002 	mul	v0,v1,v0
6700e808:	afc2009c 	sw	v0,156(s8)
6700e80c:	8fc30084 	lw	v1,132(s8)
6700e810:	8fc200a4 	lw	v0,164(s8)
6700e814:	70622002 	mul	a0,v1,v0
6700e818:	00042fc3 	sra	a1,a0,0x1f
6700e81c:	00801021 	move	v0,a0
6700e820:	00a01821 	move	v1,a1
6700e824:	afa00010 	sw	zero,16(sp)
6700e828:	8fc400c0 	lw	a0,192(s8)
6700e82c:	00403021 	move	a2,v0
6700e830:	00603821 	move	a3,v1
6700e834:	0dc04803 	jal	6701200c <sys_lseek>
6700e838:	00000000 	nop
6700e83c:	8fc400c0 	lw	a0,192(s8)
6700e840:	8fc50068 	lw	a1,104(s8)
6700e844:	24061000 	li	a2,4096
6700e848:	0dc04800 	jal	67012000 <sys_write>
6700e84c:	00000000 	nop
6700e850:	afc200a0 	sw	v0,160(s8)
6700e854:	8fc40068 	lw	a0,104(s8)
6700e858:	00002821 	move	a1,zero
6700e85c:	24061000 	li	a2,4096
6700e860:	0dc04748 	jal	67011d20 <memset>
6700e864:	00000000 	nop
6700e868:	24021000 	li	v0,4096
6700e86c:	afc20098 	sw	v0,152(s8)
6700e870:	8fc20098 	lw	v0,152(s8)
6700e874:	8fc3009c 	lw	v1,156(s8)
6700e878:	0043102a 	slt	v0,v0,v1
6700e87c:	1040000c 	beqz	v0,6700e8b0 <exfat_format+0x894>
6700e880:	00000000 	nop
6700e884:	8fc400c0 	lw	a0,192(s8)
6700e888:	8fc50068 	lw	a1,104(s8)
6700e88c:	24061000 	li	a2,4096
6700e890:	0dc04800 	jal	67012000 <sys_write>
6700e894:	00000000 	nop
6700e898:	afc200a0 	sw	v0,160(s8)
6700e89c:	8fc20098 	lw	v0,152(s8)
6700e8a0:	24421000 	addiu	v0,v0,4096
6700e8a4:	afc20098 	sw	v0,152(s8)
6700e8a8:	1000fff1 	b	6700e870 <exfat_format+0x854>
6700e8ac:	00000000 	nop
6700e8b0:	8fc40068 	lw	a0,104(s8)
6700e8b4:	00002821 	move	a1,zero
6700e8b8:	24062000 	li	a2,8192
6700e8bc:	0dc04748 	jal	67011d20 <memset>
6700e8c0:	00000000 	nop
6700e8c4:	8fc40068 	lw	a0,104(s8)
6700e8c8:	3c026701 	lui	v0,0x6701
6700e8cc:	244574a8 	addiu	a1,v0,29864
6700e8d0:	240616d0 	li	a2,5840
6700e8d4:	0dc046c8 	jal	67011b20 <memcpy>
6700e8d8:	00000000 	nop
6700e8dc:	8fc3008c 	lw	v1,140(s8)
6700e8e0:	8fc20070 	lw	v0,112(s8)
6700e8e4:	70621802 	mul	v1,v1,v0
6700e8e8:	8fc20084 	lw	v0,132(s8)
6700e8ec:	00621821 	addu	v1,v1,v0
6700e8f0:	8fc200a4 	lw	v0,164(s8)
6700e8f4:	70621002 	mul	v0,v1,v0
6700e8f8:	afc2009c 	sw	v0,156(s8)
6700e8fc:	8fc2009c 	lw	v0,156(s8)
6700e900:	000227c3 	sra	a0,v0,0x1f
6700e904:	8fc2009c 	lw	v0,156(s8)
6700e908:	00801821 	move	v1,a0
6700e90c:	afa00010 	sw	zero,16(sp)
6700e910:	8fc400c0 	lw	a0,192(s8)
6700e914:	00403021 	move	a2,v0
6700e918:	00603821 	move	a3,v1
6700e91c:	0dc04803 	jal	6701200c <sys_lseek>
6700e920:	00000000 	nop
6700e924:	8fc30094 	lw	v1,148(s8)
6700e928:	8fc200a4 	lw	v0,164(s8)
6700e92c:	70621802 	mul	v1,v1,v0
6700e930:	8fc20070 	lw	v0,112(s8)
6700e934:	70621002 	mul	v0,v1,v0
6700e938:	afc2009c 	sw	v0,156(s8)
6700e93c:	8fc400c0 	lw	a0,192(s8)
6700e940:	8fc50068 	lw	a1,104(s8)
6700e944:	24062000 	li	a2,8192
6700e948:	0dc04800 	jal	67012000 <sys_write>
6700e94c:	00000000 	nop
6700e950:	afc200a0 	sw	v0,160(s8)
6700e954:	8fc40068 	lw	a0,104(s8)
6700e958:	00002821 	move	a1,zero
6700e95c:	24062000 	li	a2,8192
6700e960:	0dc04748 	jal	67011d20 <memset>
6700e964:	00000000 	nop
6700e968:	24022000 	li	v0,8192
6700e96c:	afc20098 	sw	v0,152(s8)
6700e970:	8fc20098 	lw	v0,152(s8)
6700e974:	8fc3009c 	lw	v1,156(s8)
6700e978:	0043102a 	slt	v0,v0,v1
6700e97c:	1040000c 	beqz	v0,6700e9b0 <exfat_format+0x994>
6700e980:	00000000 	nop
6700e984:	8fc400c0 	lw	a0,192(s8)
6700e988:	8fc50068 	lw	a1,104(s8)
6700e98c:	24062000 	li	a2,8192
6700e990:	0dc04800 	jal	67012000 <sys_write>
6700e994:	00000000 	nop
6700e998:	afc200a0 	sw	v0,160(s8)
6700e99c:	8fc20098 	lw	v0,152(s8)
6700e9a0:	24422000 	addiu	v0,v0,8192
6700e9a4:	afc20098 	sw	v0,152(s8)
6700e9a8:	1000fff1 	b	6700e970 <exfat_format+0x954>
6700e9ac:	00000000 	nop
6700e9b0:	8fc3008c 	lw	v1,140(s8)
6700e9b4:	8fc20094 	lw	v0,148(s8)
6700e9b8:	00621821 	addu	v1,v1,v0
6700e9bc:	8fc20070 	lw	v0,112(s8)
6700e9c0:	70621802 	mul	v1,v1,v0
6700e9c4:	8fc20084 	lw	v0,132(s8)
6700e9c8:	00621821 	addu	v1,v1,v0
6700e9cc:	8fc200a4 	lw	v0,164(s8)
6700e9d0:	70621002 	mul	v0,v1,v0
6700e9d4:	afc2009c 	sw	v0,156(s8)
6700e9d8:	8fc2009c 	lw	v0,156(s8)
6700e9dc:	000227c3 	sra	a0,v0,0x1f
6700e9e0:	8fc2009c 	lw	v0,156(s8)
6700e9e4:	00801821 	move	v1,a0
6700e9e8:	afa00010 	sw	zero,16(sp)
6700e9ec:	8fc400c0 	lw	a0,192(s8)
6700e9f0:	00403021 	move	a2,v0
6700e9f4:	00603821 	move	a3,v1
6700e9f8:	0dc04803 	jal	6701200c <sys_lseek>
6700e9fc:	00000000 	nop
6700ea00:	8fc30070 	lw	v1,112(s8)
6700ea04:	8fc200a4 	lw	v0,164(s8)
6700ea08:	70621002 	mul	v0,v1,v0
6700ea0c:	afc2009c 	sw	v0,156(s8)
6700ea10:	8fc40068 	lw	a0,104(s8)
6700ea14:	00002821 	move	a1,zero
6700ea18:	24062000 	li	a2,8192
6700ea1c:	0dc04748 	jal	67011d20 <memset>
6700ea20:	00000000 	nop
6700ea24:	8fc20068 	lw	v0,104(s8)
6700ea28:	afc20058 	sw	v0,88(s8)
6700ea2c:	8fc30058 	lw	v1,88(s8)
6700ea30:	24020003 	li	v0,3
6700ea34:	a0620000 	sb	v0,0(v1)
6700ea38:	8fc20058 	lw	v0,88(s8)
6700ea3c:	24420020 	addiu	v0,v0,32
6700ea40:	afc20058 	sw	v0,88(s8)
6700ea44:	8fc30058 	lw	v1,88(s8)
6700ea48:	2402ff81 	li	v0,-127
6700ea4c:	a0620000 	sb	v0,0(v1)
6700ea50:	8fc30058 	lw	v1,88(s8)
6700ea54:	24020002 	li	v0,2
6700ea58:	ac620014 	sw	v0,20(v1)
6700ea5c:	8fc30058 	lw	v1,88(s8)
6700ea60:	8fc2007c 	lw	v0,124(s8)
6700ea64:	ac620018 	sw	v0,24(v1)
6700ea68:	000217c3 	sra	v0,v0,0x1f
6700ea6c:	ac62001c 	sw	v0,28(v1)
6700ea70:	8fc20058 	lw	v0,88(s8)
6700ea74:	24420020 	addiu	v0,v0,32
6700ea78:	afc20058 	sw	v0,88(s8)
6700ea7c:	8fc30058 	lw	v1,88(s8)
6700ea80:	2402ff82 	li	v0,-126
6700ea84:	a0620000 	sb	v0,0(v1)
6700ea88:	8fc30058 	lw	v1,88(s8)
6700ea8c:	3c02e619 	lui	v0,0xe619
6700ea90:	3442d30d 	ori	v0,v0,0xd30d
6700ea94:	ac620004 	sw	v0,4(v1)
6700ea98:	8fc30058 	lw	v1,88(s8)
6700ea9c:	8fc2008c 	lw	v0,140(s8)
6700eaa0:	24420002 	addiu	v0,v0,2
6700eaa4:	ac620014 	sw	v0,20(v1)
6700eaa8:	8fc40058 	lw	a0,88(s8)
6700eaac:	240216cc 	li	v0,5836
6700eab0:	00001821 	move	v1,zero
6700eab4:	ac820018 	sw	v0,24(a0)
6700eab8:	ac83001c 	sw	v1,28(a0)
6700eabc:	8fc400c0 	lw	a0,192(s8)
6700eac0:	8fc50068 	lw	a1,104(s8)
6700eac4:	24062000 	li	a2,8192
6700eac8:	0dc04800 	jal	67012000 <sys_write>
6700eacc:	00000000 	nop
6700ead0:	afc200a0 	sw	v0,160(s8)
6700ead4:	8fc40068 	lw	a0,104(s8)
6700ead8:	00002821 	move	a1,zero
6700eadc:	24062000 	li	a2,8192
6700eae0:	0dc04748 	jal	67011d20 <memset>
6700eae4:	00000000 	nop
6700eae8:	8fc30070 	lw	v1,112(s8)
6700eaec:	8fc200a4 	lw	v0,164(s8)
6700eaf0:	70621002 	mul	v0,v1,v0
6700eaf4:	afc2009c 	sw	v0,156(s8)
6700eaf8:	24022000 	li	v0,8192
6700eafc:	afc20098 	sw	v0,152(s8)
6700eb00:	8fc20098 	lw	v0,152(s8)
6700eb04:	8fc3009c 	lw	v1,156(s8)
6700eb08:	0043102a 	slt	v0,v0,v1
6700eb0c:	1040000c 	beqz	v0,6700eb40 <exfat_format+0xb24>
6700eb10:	00000000 	nop
6700eb14:	8fc400c0 	lw	a0,192(s8)
6700eb18:	8fc50068 	lw	a1,104(s8)
6700eb1c:	24062000 	li	a2,8192
6700eb20:	0dc04800 	jal	67012000 <sys_write>
6700eb24:	00000000 	nop
6700eb28:	afc200a0 	sw	v0,160(s8)
6700eb2c:	8fc20098 	lw	v0,152(s8)
6700eb30:	24422000 	addiu	v0,v0,8192
6700eb34:	afc20098 	sw	v0,152(s8)
6700eb38:	1000fff1 	b	6700eb00 <exfat_format+0xae4>
6700eb3c:	00000000 	nop
6700eb40:	afc000a0 	sw	zero,160(s8)
6700eb44:	8fc20068 	lw	v0,104(s8)
6700eb48:	10400004 	beqz	v0,6700eb5c <exfat_format+0xb40>
6700eb4c:	00000000 	nop
6700eb50:	8fc40068 	lw	a0,104(s8)
6700eb54:	0dc0481b 	jal	6701206c <kfree>
6700eb58:	00000000 	nop
6700eb5c:	8fc200a0 	lw	v0,160(s8)
6700eb60:	03c0e821 	move	sp,s8
6700eb64:	8fbf00bc 	lw	ra,188(sp)
6700eb68:	8fbe00b8 	lw	s8,184(sp)
6700eb6c:	27bd00c0 	addiu	sp,sp,192
6700eb70:	03e00008 	jr	ra
6700eb74:	00000000 	nop

6700eb78 <fs_os_formatfat16>:
6700eb78:	27bdff50 	addiu	sp,sp,-176
6700eb7c:	afbf00ac 	sw	ra,172(sp)
6700eb80:	afbe00a8 	sw	s8,168(sp)
6700eb84:	03a0f021 	move	s8,sp
6700eb88:	afc400b0 	sw	a0,176(s8)
6700eb8c:	8fc400b0 	lw	a0,176(s8)
6700eb90:	27c50018 	addiu	a1,s8,24
6700eb94:	0dc04806 	jal	67012018 <sys_fstat>
6700eb98:	00000000 	nop
6700eb9c:	afc20070 	sw	v0,112(s8)
6700eba0:	8fc20070 	lw	v0,112(s8)
6700eba4:	04410003 	bgez	v0,6700ebb4 <fs_os_formatfat16+0x3c>
6700eba8:	00000000 	nop
6700ebac:	10000262 	b	6700f538 <fs_os_formatfat16+0x9c0>
6700ebb0:	00000000 	nop
6700ebb4:	8fc20044 	lw	v0,68(s8)
6700ebb8:	afc20058 	sw	v0,88(s8)
6700ebbc:	2402ffea 	li	v0,-22
6700ebc0:	afc20070 	sw	v0,112(s8)
6700ebc4:	24020200 	li	v0,512
6700ebc8:	afc20064 	sw	v0,100(s8)
6700ebcc:	8fc20064 	lw	v0,100(s8)
6700ebd0:	afc20088 	sw	v0,136(s8)
6700ebd4:	8fc20088 	lw	v0,136(s8)
6700ebd8:	04410004 	bgez	v0,6700ebec <fs_os_formatfat16+0x74>
6700ebdc:	00000000 	nop
6700ebe0:	8fc30088 	lw	v1,136(s8)
6700ebe4:	246301ff 	addiu	v1,v1,511
6700ebe8:	afc30088 	sw	v1,136(s8)
6700ebec:	8fc30088 	lw	v1,136(s8)
6700ebf0:	00031243 	sra	v0,v1,0x9
6700ebf4:	afc2006c 	sw	v0,108(s8)
6700ebf8:	8fc30058 	lw	v1,88(s8)
6700ebfc:	8fc2006c 	lw	v0,108(s8)
6700ec00:	0062001a 	div	zero,v1,v0
6700ec04:	004001f4 	teq	v0,zero,0x7
6700ec08:	00001012 	mflo	v0
6700ec0c:	afc2005c 	sw	v0,92(s8)
6700ec10:	8fc2005c 	lw	v0,92(s8)
6700ec14:	28421016 	slti	v0,v0,4118
6700ec18:	10400003 	beqz	v0,6700ec28 <fs_os_formatfat16+0xb0>
6700ec1c:	00000000 	nop
6700ec20:	10000245 	b	6700f538 <fs_os_formatfat16+0x9c0>
6700ec24:	00000000 	nop
6700ec28:	8fc2005c 	lw	v0,92(s8)
6700ec2c:	3403ffff 	li	v1,0xffff
6700ec30:	0062102a 	slt	v0,v1,v0
6700ec34:	14400005 	bnez	v0,6700ec4c <fs_os_formatfat16+0xd4>
6700ec38:	00000000 	nop
6700ec3c:	24020001 	li	v0,1
6700ec40:	afc20060 	sw	v0,96(s8)
6700ec44:	1000003b 	b	6700ed34 <fs_os_formatfat16+0x1bc>
6700ec48:	00000000 	nop
6700ec4c:	8fc3005c 	lw	v1,92(s8)
6700ec50:	3c020001 	lui	v0,0x1
6700ec54:	3442ffff 	ori	v0,v0,0xffff
6700ec58:	0043102a 	slt	v0,v0,v1
6700ec5c:	14400005 	bnez	v0,6700ec74 <fs_os_formatfat16+0xfc>
6700ec60:	00000000 	nop
6700ec64:	24020002 	li	v0,2
6700ec68:	afc20060 	sw	v0,96(s8)
6700ec6c:	10000031 	b	6700ed34 <fs_os_formatfat16+0x1bc>
6700ec70:	00000000 	nop
6700ec74:	8fc3005c 	lw	v1,92(s8)
6700ec78:	3c020003 	lui	v0,0x3
6700ec7c:	3442ffff 	ori	v0,v0,0xffff
6700ec80:	0043102a 	slt	v0,v0,v1
6700ec84:	14400005 	bnez	v0,6700ec9c <fs_os_formatfat16+0x124>
6700ec88:	00000000 	nop
6700ec8c:	24020004 	li	v0,4
6700ec90:	afc20060 	sw	v0,96(s8)
6700ec94:	10000027 	b	6700ed34 <fs_os_formatfat16+0x1bc>
6700ec98:	00000000 	nop
6700ec9c:	8fc3005c 	lw	v1,92(s8)
6700eca0:	3c020007 	lui	v0,0x7
6700eca4:	3442ffff 	ori	v0,v0,0xffff
6700eca8:	0043102a 	slt	v0,v0,v1
6700ecac:	14400005 	bnez	v0,6700ecc4 <fs_os_formatfat16+0x14c>
6700ecb0:	00000000 	nop
6700ecb4:	24020008 	li	v0,8
6700ecb8:	afc20060 	sw	v0,96(s8)
6700ecbc:	1000001d 	b	6700ed34 <fs_os_formatfat16+0x1bc>
6700ecc0:	00000000 	nop
6700ecc4:	8fc3005c 	lw	v1,92(s8)
6700ecc8:	3c02000f 	lui	v0,0xf
6700eccc:	3442ffff 	ori	v0,v0,0xffff
6700ecd0:	0043102a 	slt	v0,v0,v1
6700ecd4:	14400005 	bnez	v0,6700ecec <fs_os_formatfat16+0x174>
6700ecd8:	00000000 	nop
6700ecdc:	24020010 	li	v0,16
6700ece0:	afc20060 	sw	v0,96(s8)
6700ece4:	10000013 	b	6700ed34 <fs_os_formatfat16+0x1bc>
6700ece8:	00000000 	nop
6700ecec:	8fc3005c 	lw	v1,92(s8)
6700ecf0:	3c02001f 	lui	v0,0x1f
6700ecf4:	3442ffff 	ori	v0,v0,0xffff
6700ecf8:	0043102a 	slt	v0,v0,v1
6700ecfc:	14400005 	bnez	v0,6700ed14 <fs_os_formatfat16+0x19c>
6700ed00:	00000000 	nop
6700ed04:	24020020 	li	v0,32
6700ed08:	afc20060 	sw	v0,96(s8)
6700ed0c:	10000009 	b	6700ed34 <fs_os_formatfat16+0x1bc>
6700ed10:	00000000 	nop
6700ed14:	8fc3005c 	lw	v1,92(s8)
6700ed18:	3c02003f 	lui	v0,0x3f
6700ed1c:	3442ffff 	ori	v0,v0,0xffff
6700ed20:	0043102a 	slt	v0,v0,v1
6700ed24:	14400204 	bnez	v0,6700f538 <fs_os_formatfat16+0x9c0>
6700ed28:	00000000 	nop
6700ed2c:	24020040 	li	v0,64
6700ed30:	afc20060 	sw	v0,96(s8)
6700ed34:	2402fff4 	li	v0,-12
6700ed38:	afc20070 	sw	v0,112(s8)
6700ed3c:	24042000 	li	a0,8192
6700ed40:	240500d0 	li	a1,208
6700ed44:	0dc04818 	jal	67012060 <kmalloc>
6700ed48:	00000000 	nop
6700ed4c:	afc20074 	sw	v0,116(s8)
6700ed50:	8fc20074 	lw	v0,116(s8)
6700ed54:	14400003 	bnez	v0,6700ed64 <fs_os_formatfat16+0x1ec>
6700ed58:	00000000 	nop
6700ed5c:	100001f6 	b	6700f538 <fs_os_formatfat16+0x9c0>
6700ed60:	00000000 	nop
6700ed64:	8fc20060 	lw	v0,96(s8)
6700ed68:	00021040 	sll	v0,v0,0x1
6700ed6c:	00021823 	negu	v1,v0
6700ed70:	8fc20058 	lw	v0,88(s8)
6700ed74:	00621021 	addu	v0,v1,v0
6700ed78:	2442ffc0 	addiu	v0,v0,-64
6700ed7c:	afc20068 	sw	v0,104(s8)
6700ed80:	8fc30064 	lw	v1,100(s8)
6700ed84:	000317c3 	sra	v0,v1,0x1f
6700ed88:	000217c2 	srl	v0,v0,0x1f
6700ed8c:	00621021 	addu	v0,v1,v0
6700ed90:	00021843 	sra	v1,v0,0x1
6700ed94:	8fc20060 	lw	v0,96(s8)
6700ed98:	70621002 	mul	v0,v1,v0
6700ed9c:	24420002 	addiu	v0,v0,2
6700eda0:	afc2006c 	sw	v0,108(s8)
6700eda4:	8fc30068 	lw	v1,104(s8)
6700eda8:	8fc2006c 	lw	v0,108(s8)
6700edac:	0062001a 	div	zero,v1,v0
6700edb0:	004001f4 	teq	v0,zero,0x7
6700edb4:	00001010 	mfhi	v0
6700edb8:	afc20070 	sw	v0,112(s8)
6700edbc:	8fc30068 	lw	v1,104(s8)
6700edc0:	8fc2006c 	lw	v0,108(s8)
6700edc4:	0062001a 	div	zero,v1,v0
6700edc8:	004001f4 	teq	v0,zero,0x7
6700edcc:	00001012 	mflo	v0
6700edd0:	afc20068 	sw	v0,104(s8)
6700edd4:	8fc20070 	lw	v0,112(s8)
6700edd8:	10400004 	beqz	v0,6700edec <fs_os_formatfat16+0x274>
6700eddc:	00000000 	nop
6700ede0:	8fc20068 	lw	v0,104(s8)
6700ede4:	24420001 	addiu	v0,v0,1
6700ede8:	afc20068 	sw	v0,104(s8)
6700edec:	8fc30068 	lw	v1,104(s8)
6700edf0:	8fc20068 	lw	v0,104(s8)
6700edf4:	00621021 	addu	v0,v1,v0
6700edf8:	afc20080 	sw	v0,128(s8)
6700edfc:	8fc20080 	lw	v0,128(s8)
6700ee00:	3042001f 	andi	v0,v0,0x1f
6700ee04:	1040000d 	beqz	v0,6700ee3c <fs_os_formatfat16+0x2c4>
6700ee08:	00000000 	nop
6700ee0c:	8fc20080 	lw	v0,128(s8)
6700ee10:	3043001f 	andi	v1,v0,0x1f
6700ee14:	8fc20058 	lw	v0,88(s8)
6700ee18:	00431023 	subu	v0,v0,v1
6700ee1c:	afc20058 	sw	v0,88(s8)
6700ee20:	8fc20080 	lw	v0,128(s8)
6700ee24:	3043001f 	andi	v1,v0,0x1f
6700ee28:	24020020 	li	v0,32
6700ee2c:	00431023 	subu	v0,v0,v1
6700ee30:	afc20080 	sw	v0,128(s8)
6700ee34:	10000003 	b	6700ee44 <fs_os_formatfat16+0x2cc>
6700ee38:	00000000 	nop
6700ee3c:	24020020 	li	v0,32
6700ee40:	afc20080 	sw	v0,128(s8)
6700ee44:	8fc20068 	lw	v0,104(s8)
6700ee48:	afa20010 	sw	v0,16(sp)
6700ee4c:	8fc20058 	lw	v0,88(s8)
6700ee50:	afa20014 	sw	v0,20(sp)
6700ee54:	3c026701 	lui	v0,0x6701
6700ee58:	24442894 	addiu	a0,v0,10388
6700ee5c:	3c026701 	lui	v0,0x6701
6700ee60:	24452880 	addiu	a1,v0,10368
6700ee64:	240603cb 	li	a2,971
6700ee68:	8fc70080 	lw	a3,128(s8)
6700ee6c:	0dc047e8 	jal	67011fa0 <printf>
6700ee70:	00000000 	nop
6700ee74:	8fc40074 	lw	a0,116(s8)
6700ee78:	00002821 	move	a1,zero
6700ee7c:	24062000 	li	a2,8192
6700ee80:	0dc04748 	jal	67011d20 <memset>
6700ee84:	00000000 	nop
6700ee88:	8fc40074 	lw	a0,116(s8)
6700ee8c:	3c026702 	lui	v0,0x6702
6700ee90:	24458d78 	addiu	a1,v0,-29320
6700ee94:	24060200 	li	a2,512
6700ee98:	0dc046c8 	jal	67011b20 <memcpy>
6700ee9c:	00000000 	nop
6700eea0:	8fc30074 	lw	v1,116(s8)
6700eea4:	3c020090 	lui	v0,0x90
6700eea8:	34423eeb 	ori	v0,v0,0x3eeb
6700eeac:	ac620000 	sw	v0,0(v1)
6700eeb0:	8fc20074 	lw	v0,116(s8)
6700eeb4:	afc2008c 	sw	v0,140(s8)
6700eeb8:	8fc20064 	lw	v0,100(s8)
6700eebc:	afc20090 	sw	v0,144(s8)
6700eec0:	8fc30090 	lw	v1,144(s8)
6700eec4:	04610004 	bgez	v1,6700eed8 <fs_os_formatfat16+0x360>
6700eec8:	00000000 	nop
6700eecc:	8fc20090 	lw	v0,144(s8)
6700eed0:	244200ff 	addiu	v0,v0,255
6700eed4:	afc20090 	sw	v0,144(s8)
6700eed8:	8fc30090 	lw	v1,144(s8)
6700eedc:	00031203 	sra	v0,v1,0x8
6700eee0:	8fc3008c 	lw	v1,140(s8)
6700eee4:	a062000c 	sb	v0,12(v1)
6700eee8:	8fc30074 	lw	v1,116(s8)
6700eeec:	8fc20060 	lw	v0,96(s8)
6700eef0:	a062000d 	sb	v0,13(v1)
6700eef4:	8fc30074 	lw	v1,116(s8)
6700eef8:	8fc20080 	lw	v0,128(s8)
6700eefc:	a462000e 	sh	v0,14(v1)
6700ef00:	8fc30074 	lw	v1,116(s8)
6700ef04:	24020002 	li	v0,2
6700ef08:	a0620010 	sb	v0,16(v1)
6700ef0c:	8fc30074 	lw	v1,116(s8)
6700ef10:	24020002 	li	v0,2
6700ef14:	a0620012 	sb	v0,18(v1)
6700ef18:	8fc30074 	lw	v1,116(s8)
6700ef1c:	2402fff8 	li	v0,-8
6700ef20:	a0620015 	sb	v0,21(v1)
6700ef24:	8fc30074 	lw	v1,116(s8)
6700ef28:	8fc20068 	lw	v0,104(s8)
6700ef2c:	a4620016 	sh	v0,22(v1)
6700ef30:	8fc20074 	lw	v0,116(s8)
6700ef34:	afc20094 	sw	v0,148(s8)
6700ef38:	8fc20064 	lw	v0,100(s8)
6700ef3c:	afc20098 	sw	v0,152(s8)
6700ef40:	8fc30098 	lw	v1,152(s8)
6700ef44:	04610004 	bgez	v1,6700ef58 <fs_os_formatfat16+0x3e0>
6700ef48:	00000000 	nop
6700ef4c:	8fc20098 	lw	v0,152(s8)
6700ef50:	244201ff 	addiu	v0,v0,511
6700ef54:	afc20098 	sw	v0,152(s8)
6700ef58:	8fc20098 	lw	v0,152(s8)
6700ef5c:	00021a43 	sra	v1,v0,0x9
6700ef60:	8fc20058 	lw	v0,88(s8)
6700ef64:	0043001a 	div	zero,v0,v1
6700ef68:	006001f4 	teq	v1,zero,0x7
6700ef6c:	00001012 	mflo	v0
6700ef70:	8fc30094 	lw	v1,148(s8)
6700ef74:	ac620020 	sw	v0,32(v1)
6700ef78:	8fc30074 	lw	v1,116(s8)
6700ef7c:	2402ffff 	li	v0,-1
6700ef80:	a46201be 	sh	v0,446(v1)
6700ef84:	8fc30074 	lw	v1,116(s8)
6700ef88:	2402aa55 	li	v0,-21931
6700ef8c:	a46201fe 	sh	v0,510(v1)
6700ef90:	8fc20080 	lw	v0,128(s8)
6700ef94:	00021240 	sll	v0,v0,0x9
6700ef98:	28422001 	slti	v0,v0,8193
6700ef9c:	14400024 	bnez	v0,6700f030 <fs_os_formatfat16+0x4b8>
6700efa0:	00000000 	nop
6700efa4:	8fc400b0 	lw	a0,176(s8)
6700efa8:	8fc50074 	lw	a1,116(s8)
6700efac:	24062000 	li	a2,8192
6700efb0:	0dc04800 	jal	67012000 <sys_write>
6700efb4:	00000000 	nop
6700efb8:	afc20070 	sw	v0,112(s8)
6700efbc:	8fc30070 	lw	v1,112(s8)
6700efc0:	24022000 	li	v0,8192
6700efc4:	10620003 	beq	v1,v0,6700efd4 <fs_os_formatfat16+0x45c>
6700efc8:	00000000 	nop
6700efcc:	1000015e 	b	6700f548 <fs_os_formatfat16+0x9d0>
6700efd0:	00000000 	nop
6700efd4:	8fc20080 	lw	v0,128(s8)
6700efd8:	2442fff0 	addiu	v0,v0,-16
6700efdc:	afc2006c 	sw	v0,108(s8)
6700efe0:	8fc40074 	lw	a0,116(s8)
6700efe4:	00002821 	move	a1,zero
6700efe8:	24062000 	li	a2,8192
6700efec:	0dc04748 	jal	67011d20 <memset>
6700eff0:	00000000 	nop
6700eff4:	8fc2006c 	lw	v0,108(s8)
6700eff8:	00021240 	sll	v0,v0,0x9
6700effc:	8fc400b0 	lw	a0,176(s8)
6700f000:	8fc50074 	lw	a1,116(s8)
6700f004:	00403021 	move	a2,v0
6700f008:	0dc04800 	jal	67012000 <sys_write>
6700f00c:	00000000 	nop
6700f010:	afc20070 	sw	v0,112(s8)
6700f014:	8fc2006c 	lw	v0,108(s8)
6700f018:	00021a40 	sll	v1,v0,0x9
6700f01c:	8fc20070 	lw	v0,112(s8)
6700f020:	10620012 	beq	v1,v0,6700f06c <fs_os_formatfat16+0x4f4>
6700f024:	00000000 	nop
6700f028:	10000147 	b	6700f548 <fs_os_formatfat16+0x9d0>
6700f02c:	00000000 	nop
6700f030:	8fc20080 	lw	v0,128(s8)
6700f034:	00021240 	sll	v0,v0,0x9
6700f038:	8fc400b0 	lw	a0,176(s8)
6700f03c:	8fc50074 	lw	a1,116(s8)
6700f040:	00403021 	move	a2,v0
6700f044:	0dc04800 	jal	67012000 <sys_write>
6700f048:	00000000 	nop
6700f04c:	afc20070 	sw	v0,112(s8)
6700f050:	8fc20080 	lw	v0,128(s8)
6700f054:	00021a40 	sll	v1,v0,0x9
6700f058:	8fc20070 	lw	v0,112(s8)
6700f05c:	10620003 	beq	v1,v0,6700f06c <fs_os_formatfat16+0x4f4>
6700f060:	00000000 	nop
6700f064:	10000138 	b	6700f548 <fs_os_formatfat16+0x9d0>
6700f068:	00000000 	nop
6700f06c:	8fc20080 	lw	v0,128(s8)
6700f070:	00022240 	sll	a0,v0,0x9
6700f074:	00042fc3 	sra	a1,a0,0x1f
6700f078:	00801021 	move	v0,a0
6700f07c:	00a01821 	move	v1,a1
6700f080:	afa00010 	sw	zero,16(sp)
6700f084:	8fc400b0 	lw	a0,176(s8)
6700f088:	00403021 	move	a2,v0
6700f08c:	00603821 	move	a3,v1
6700f090:	0dc04803 	jal	6701200c <sys_lseek>
6700f094:	00000000 	nop
6700f098:	afc20070 	sw	v0,112(s8)
6700f09c:	8fc40074 	lw	a0,116(s8)
6700f0a0:	00002821 	move	a1,zero
6700f0a4:	24062000 	li	a2,8192
6700f0a8:	0dc04748 	jal	67011d20 <memset>
6700f0ac:	00000000 	nop
6700f0b0:	8fc30074 	lw	v1,116(s8)
6700f0b4:	2402fff8 	li	v0,-8
6700f0b8:	ac620000 	sw	v0,0(v1)
6700f0bc:	8fc20080 	lw	v0,128(s8)
6700f0c0:	3042000f 	andi	v0,v0,0xf
6700f0c4:	1040001b 	beqz	v0,6700f134 <fs_os_formatfat16+0x5bc>
6700f0c8:	00000000 	nop
6700f0cc:	8fc20080 	lw	v0,128(s8)
6700f0d0:	3043000f 	andi	v1,v0,0xf
6700f0d4:	24020010 	li	v0,16
6700f0d8:	00431023 	subu	v0,v0,v1
6700f0dc:	afc2006c 	sw	v0,108(s8)
6700f0e0:	8fc2006c 	lw	v0,108(s8)
6700f0e4:	00021240 	sll	v0,v0,0x9
6700f0e8:	8fc400b0 	lw	a0,176(s8)
6700f0ec:	8fc50074 	lw	a1,116(s8)
6700f0f0:	00403021 	move	a2,v0
6700f0f4:	0dc04800 	jal	67012000 <sys_write>
6700f0f8:	00000000 	nop
6700f0fc:	afc20070 	sw	v0,112(s8)
6700f100:	8fc2006c 	lw	v0,108(s8)
6700f104:	00021a40 	sll	v1,v0,0x9
6700f108:	8fc20070 	lw	v0,112(s8)
6700f10c:	10620003 	beq	v1,v0,6700f11c <fs_os_formatfat16+0x5a4>
6700f110:	00000000 	nop
6700f114:	1000010c 	b	6700f548 <fs_os_formatfat16+0x9d0>
6700f118:	00000000 	nop
6700f11c:	8fc20068 	lw	v0,104(s8)
6700f120:	8fc3006c 	lw	v1,108(s8)
6700f124:	00431023 	subu	v0,v0,v1
6700f128:	afc2007c 	sw	v0,124(s8)
6700f12c:	10000010 	b	6700f170 <fs_os_formatfat16+0x5f8>
6700f130:	00000000 	nop
6700f134:	8fc400b0 	lw	a0,176(s8)
6700f138:	8fc50074 	lw	a1,116(s8)
6700f13c:	24062000 	li	a2,8192
6700f140:	0dc04800 	jal	67012000 <sys_write>
6700f144:	00000000 	nop
6700f148:	afc20070 	sw	v0,112(s8)
6700f14c:	8fc30070 	lw	v1,112(s8)
6700f150:	24022000 	li	v0,8192
6700f154:	10620003 	beq	v1,v0,6700f164 <fs_os_formatfat16+0x5ec>
6700f158:	00000000 	nop
6700f15c:	100000fa 	b	6700f548 <fs_os_formatfat16+0x9d0>
6700f160:	00000000 	nop
6700f164:	8fc20068 	lw	v0,104(s8)
6700f168:	2442fff0 	addiu	v0,v0,-16
6700f16c:	afc2007c 	sw	v0,124(s8)
6700f170:	8fc40074 	lw	a0,116(s8)
6700f174:	00002821 	move	a1,zero
6700f178:	24062000 	li	a2,8192
6700f17c:	0dc04748 	jal	67011d20 <memset>
6700f180:	00000000 	nop
6700f184:	8fc2007c 	lw	v0,124(s8)
6700f188:	afc2009c 	sw	v0,156(s8)
6700f18c:	8fc2009c 	lw	v0,156(s8)
6700f190:	04410004 	bgez	v0,6700f1a4 <fs_os_formatfat16+0x62c>
6700f194:	00000000 	nop
6700f198:	8fc3009c 	lw	v1,156(s8)
6700f19c:	2463000f 	addiu	v1,v1,15
6700f1a0:	afc3009c 	sw	v1,156(s8)
6700f1a4:	8fc3009c 	lw	v1,156(s8)
6700f1a8:	00031103 	sra	v0,v1,0x4
6700f1ac:	afc20078 	sw	v0,120(s8)
6700f1b0:	afc0006c 	sw	zero,108(s8)
6700f1b4:	8fc2006c 	lw	v0,108(s8)
6700f1b8:	8fc30078 	lw	v1,120(s8)
6700f1bc:	0043102a 	slt	v0,v0,v1
6700f1c0:	10400012 	beqz	v0,6700f20c <fs_os_formatfat16+0x694>
6700f1c4:	00000000 	nop
6700f1c8:	8fc400b0 	lw	a0,176(s8)
6700f1cc:	8fc50074 	lw	a1,116(s8)
6700f1d0:	24062000 	li	a2,8192
6700f1d4:	0dc04800 	jal	67012000 <sys_write>
6700f1d8:	00000000 	nop
6700f1dc:	afc20070 	sw	v0,112(s8)
6700f1e0:	8fc30070 	lw	v1,112(s8)
6700f1e4:	24022000 	li	v0,8192
6700f1e8:	10620003 	beq	v1,v0,6700f1f8 <fs_os_formatfat16+0x680>
6700f1ec:	00000000 	nop
6700f1f0:	100000d5 	b	6700f548 <fs_os_formatfat16+0x9d0>
6700f1f4:	00000000 	nop
6700f1f8:	8fc2006c 	lw	v0,108(s8)
6700f1fc:	24420001 	addiu	v0,v0,1
6700f200:	afc2006c 	sw	v0,108(s8)
6700f204:	1000ffeb 	b	6700f1b4 <fs_os_formatfat16+0x63c>
6700f208:	00000000 	nop
6700f20c:	8fc40074 	lw	a0,116(s8)
6700f210:	00002821 	move	a1,zero
6700f214:	24062000 	li	a2,8192
6700f218:	0dc04748 	jal	67011d20 <memset>
6700f21c:	00000000 	nop
6700f220:	8fc2007c 	lw	v0,124(s8)
6700f224:	3042000f 	andi	v0,v0,0xf
6700f228:	afc2006c 	sw	v0,108(s8)
6700f22c:	8fc2006c 	lw	v0,108(s8)
6700f230:	00021240 	sll	v0,v0,0x9
6700f234:	8fc400b0 	lw	a0,176(s8)
6700f238:	8fc50074 	lw	a1,116(s8)
6700f23c:	00403021 	move	a2,v0
6700f240:	0dc04800 	jal	67012000 <sys_write>
6700f244:	00000000 	nop
6700f248:	afc20070 	sw	v0,112(s8)
6700f24c:	8fc2006c 	lw	v0,108(s8)
6700f250:	00021a40 	sll	v1,v0,0x9
6700f254:	8fc20070 	lw	v0,112(s8)
6700f258:	10620003 	beq	v1,v0,6700f268 <fs_os_formatfat16+0x6f0>
6700f25c:	00000000 	nop
6700f260:	100000b9 	b	6700f548 <fs_os_formatfat16+0x9d0>
6700f264:	00000000 	nop
6700f268:	8fc30080 	lw	v1,128(s8)
6700f26c:	8fc20068 	lw	v0,104(s8)
6700f270:	00621021 	addu	v0,v1,v0
6700f274:	00022240 	sll	a0,v0,0x9
6700f278:	00042fc3 	sra	a1,a0,0x1f
6700f27c:	00801021 	move	v0,a0
6700f280:	00a01821 	move	v1,a1
6700f284:	afa00010 	sw	zero,16(sp)
6700f288:	8fc400b0 	lw	a0,176(s8)
6700f28c:	00403021 	move	a2,v0
6700f290:	00603821 	move	a3,v1
6700f294:	0dc04803 	jal	6701200c <sys_lseek>
6700f298:	00000000 	nop
6700f29c:	afc20070 	sw	v0,112(s8)
6700f2a0:	8fc40074 	lw	a0,116(s8)
6700f2a4:	00002821 	move	a1,zero
6700f2a8:	24062000 	li	a2,8192
6700f2ac:	0dc04748 	jal	67011d20 <memset>
6700f2b0:	00000000 	nop
6700f2b4:	8fc30074 	lw	v1,116(s8)
6700f2b8:	2402fff8 	li	v0,-8
6700f2bc:	ac620000 	sw	v0,0(v1)
6700f2c0:	8fc30080 	lw	v1,128(s8)
6700f2c4:	8fc20068 	lw	v0,104(s8)
6700f2c8:	00621021 	addu	v0,v1,v0
6700f2cc:	3042000f 	andi	v0,v0,0xf
6700f2d0:	1040001d 	beqz	v0,6700f348 <fs_os_formatfat16+0x7d0>
6700f2d4:	00000000 	nop
6700f2d8:	8fc30080 	lw	v1,128(s8)
6700f2dc:	8fc20068 	lw	v0,104(s8)
6700f2e0:	00621021 	addu	v0,v1,v0
6700f2e4:	3043000f 	andi	v1,v0,0xf
6700f2e8:	24020010 	li	v0,16
6700f2ec:	00431023 	subu	v0,v0,v1
6700f2f0:	afc2006c 	sw	v0,108(s8)
6700f2f4:	8fc2006c 	lw	v0,108(s8)
6700f2f8:	00021240 	sll	v0,v0,0x9
6700f2fc:	8fc400b0 	lw	a0,176(s8)
6700f300:	8fc50074 	lw	a1,116(s8)
6700f304:	00403021 	move	a2,v0
6700f308:	0dc04800 	jal	67012000 <sys_write>
6700f30c:	00000000 	nop
6700f310:	afc20070 	sw	v0,112(s8)
6700f314:	8fc2006c 	lw	v0,108(s8)
6700f318:	00021a40 	sll	v1,v0,0x9
6700f31c:	8fc20070 	lw	v0,112(s8)
6700f320:	10620003 	beq	v1,v0,6700f330 <fs_os_formatfat16+0x7b8>
6700f324:	00000000 	nop
6700f328:	10000087 	b	6700f548 <fs_os_formatfat16+0x9d0>
6700f32c:	00000000 	nop
6700f330:	8fc20068 	lw	v0,104(s8)
6700f334:	8fc3006c 	lw	v1,108(s8)
6700f338:	00431023 	subu	v0,v0,v1
6700f33c:	afc2007c 	sw	v0,124(s8)
6700f340:	10000010 	b	6700f384 <fs_os_formatfat16+0x80c>
6700f344:	00000000 	nop
6700f348:	8fc400b0 	lw	a0,176(s8)
6700f34c:	8fc50074 	lw	a1,116(s8)
6700f350:	24062000 	li	a2,8192
6700f354:	0dc04800 	jal	67012000 <sys_write>
6700f358:	00000000 	nop
6700f35c:	afc20070 	sw	v0,112(s8)
6700f360:	8fc30070 	lw	v1,112(s8)
6700f364:	24022000 	li	v0,8192
6700f368:	10620003 	beq	v1,v0,6700f378 <fs_os_formatfat16+0x800>
6700f36c:	00000000 	nop
6700f370:	10000075 	b	6700f548 <fs_os_formatfat16+0x9d0>
6700f374:	00000000 	nop
6700f378:	8fc20068 	lw	v0,104(s8)
6700f37c:	2442fff0 	addiu	v0,v0,-16
6700f380:	afc2007c 	sw	v0,124(s8)
6700f384:	8fc40074 	lw	a0,116(s8)
6700f388:	00002821 	move	a1,zero
6700f38c:	24062000 	li	a2,8192
6700f390:	0dc04748 	jal	67011d20 <memset>
6700f394:	00000000 	nop
6700f398:	8fc2007c 	lw	v0,124(s8)
6700f39c:	afc200a0 	sw	v0,160(s8)
6700f3a0:	8fc200a0 	lw	v0,160(s8)
6700f3a4:	04410004 	bgez	v0,6700f3b8 <fs_os_formatfat16+0x840>
6700f3a8:	00000000 	nop
6700f3ac:	8fc300a0 	lw	v1,160(s8)
6700f3b0:	2463000f 	addiu	v1,v1,15
6700f3b4:	afc300a0 	sw	v1,160(s8)
6700f3b8:	8fc300a0 	lw	v1,160(s8)
6700f3bc:	00031103 	sra	v0,v1,0x4
6700f3c0:	afc20078 	sw	v0,120(s8)
6700f3c4:	afc0006c 	sw	zero,108(s8)
6700f3c8:	8fc2006c 	lw	v0,108(s8)
6700f3cc:	8fc30078 	lw	v1,120(s8)
6700f3d0:	0043102a 	slt	v0,v0,v1
6700f3d4:	10400012 	beqz	v0,6700f420 <fs_os_formatfat16+0x8a8>
6700f3d8:	00000000 	nop
6700f3dc:	8fc400b0 	lw	a0,176(s8)
6700f3e0:	8fc50074 	lw	a1,116(s8)
6700f3e4:	24062000 	li	a2,8192
6700f3e8:	0dc04800 	jal	67012000 <sys_write>
6700f3ec:	00000000 	nop
6700f3f0:	afc20070 	sw	v0,112(s8)
6700f3f4:	8fc30070 	lw	v1,112(s8)
6700f3f8:	24022000 	li	v0,8192
6700f3fc:	10620003 	beq	v1,v0,6700f40c <fs_os_formatfat16+0x894>
6700f400:	00000000 	nop
6700f404:	10000050 	b	6700f548 <fs_os_formatfat16+0x9d0>
6700f408:	00000000 	nop
6700f40c:	8fc2006c 	lw	v0,108(s8)
6700f410:	24420001 	addiu	v0,v0,1
6700f414:	afc2006c 	sw	v0,108(s8)
6700f418:	1000ffeb 	b	6700f3c8 <fs_os_formatfat16+0x850>
6700f41c:	00000000 	nop
6700f420:	8fc40074 	lw	a0,116(s8)
6700f424:	00002821 	move	a1,zero
6700f428:	24062000 	li	a2,8192
6700f42c:	0dc04748 	jal	67011d20 <memset>
6700f430:	00000000 	nop
6700f434:	8fc2007c 	lw	v0,124(s8)
6700f438:	3042000f 	andi	v0,v0,0xf
6700f43c:	afc2006c 	sw	v0,108(s8)
6700f440:	8fc2006c 	lw	v0,108(s8)
6700f444:	00021240 	sll	v0,v0,0x9
6700f448:	8fc400b0 	lw	a0,176(s8)
6700f44c:	8fc50074 	lw	a1,116(s8)
6700f450:	00403021 	move	a2,v0
6700f454:	0dc04800 	jal	67012000 <sys_write>
6700f458:	00000000 	nop
6700f45c:	afc20070 	sw	v0,112(s8)
6700f460:	8fc2006c 	lw	v0,108(s8)
6700f464:	00021a40 	sll	v1,v0,0x9
6700f468:	8fc20070 	lw	v0,112(s8)
6700f46c:	10620003 	beq	v1,v0,6700f47c <fs_os_formatfat16+0x904>
6700f470:	00000000 	nop
6700f474:	10000034 	b	6700f548 <fs_os_formatfat16+0x9d0>
6700f478:	00000000 	nop
6700f47c:	8fc30080 	lw	v1,128(s8)
6700f480:	8fc20068 	lw	v0,104(s8)
6700f484:	00621821 	addu	v1,v1,v0
6700f488:	8fc20068 	lw	v0,104(s8)
6700f48c:	00621021 	addu	v0,v1,v0
6700f490:	00022240 	sll	a0,v0,0x9
6700f494:	00042fc3 	sra	a1,a0,0x1f
6700f498:	00801021 	move	v0,a0
6700f49c:	00a01821 	move	v1,a1
6700f4a0:	afa00010 	sw	zero,16(sp)
6700f4a4:	8fc400b0 	lw	a0,176(s8)
6700f4a8:	00403021 	move	a2,v0
6700f4ac:	00603821 	move	a3,v1
6700f4b0:	0dc04803 	jal	6701200c <sys_lseek>
6700f4b4:	00000000 	nop
6700f4b8:	afc20070 	sw	v0,112(s8)
6700f4bc:	8fc40074 	lw	a0,116(s8)
6700f4c0:	00002821 	move	a1,zero
6700f4c4:	24062000 	li	a2,8192
6700f4c8:	0dc04748 	jal	67011d20 <memset>
6700f4cc:	00000000 	nop
6700f4d0:	24020002 	li	v0,2
6700f4d4:	afc2006c 	sw	v0,108(s8)
6700f4d8:	8fc2006c 	lw	v0,108(s8)
6700f4dc:	18400012 	blez	v0,6700f528 <fs_os_formatfat16+0x9b0>
6700f4e0:	00000000 	nop
6700f4e4:	8fc400b0 	lw	a0,176(s8)
6700f4e8:	8fc50074 	lw	a1,116(s8)
6700f4ec:	24062000 	li	a2,8192
6700f4f0:	0dc04800 	jal	67012000 <sys_write>
6700f4f4:	00000000 	nop
6700f4f8:	afc20070 	sw	v0,112(s8)
6700f4fc:	8fc30070 	lw	v1,112(s8)
6700f500:	24022000 	li	v0,8192
6700f504:	10620003 	beq	v1,v0,6700f514 <fs_os_formatfat16+0x99c>
6700f508:	00000000 	nop
6700f50c:	1000000e 	b	6700f548 <fs_os_formatfat16+0x9d0>
6700f510:	00000000 	nop
6700f514:	8fc2006c 	lw	v0,108(s8)
6700f518:	2442ffff 	addiu	v0,v0,-1
6700f51c:	afc2006c 	sw	v0,108(s8)
6700f520:	1000ffed 	b	6700f4d8 <fs_os_formatfat16+0x960>
6700f524:	00000000 	nop
6700f528:	afc00070 	sw	zero,112(s8)
6700f52c:	8fc40074 	lw	a0,116(s8)
6700f530:	0dc0481b 	jal	6701206c <kfree>
6700f534:	00000000 	nop
6700f538:	8fc20070 	lw	v0,112(s8)
6700f53c:	afc20084 	sw	v0,132(s8)
6700f540:	10000006 	b	6700f55c <fs_os_formatfat16+0x9e4>
6700f544:	00000000 	nop
6700f548:	8fc40074 	lw	a0,116(s8)
6700f54c:	0dc0481b 	jal	6701206c <kfree>
6700f550:	00000000 	nop
6700f554:	2402fffb 	li	v0,-5
6700f558:	afc20084 	sw	v0,132(s8)
6700f55c:	8fc20084 	lw	v0,132(s8)
6700f560:	03c0e821 	move	sp,s8
6700f564:	8fbf00ac 	lw	ra,172(sp)
6700f568:	8fbe00a8 	lw	s8,168(sp)
6700f56c:	27bd00b0 	addiu	sp,sp,176
6700f570:	03e00008 	jr	ra
6700f574:	00000000 	nop

6700f578 <fs_os_formatfat32>:
6700f578:	27bdff48 	addiu	sp,sp,-184
6700f57c:	afbf00b4 	sw	ra,180(sp)
6700f580:	afbe00b0 	sw	s8,176(sp)
6700f584:	03a0f021 	move	s8,sp
6700f588:	afc400b8 	sw	a0,184(s8)
6700f58c:	afc500bc 	sw	a1,188(s8)
6700f590:	afc0008c 	sw	zero,140(s8)
6700f594:	8fc400b8 	lw	a0,184(s8)
6700f598:	27c50018 	addiu	a1,s8,24
6700f59c:	0dc04806 	jal	67012018 <sys_fstat>
6700f5a0:	00000000 	nop
6700f5a4:	afc20070 	sw	v0,112(s8)
6700f5a8:	8fc20070 	lw	v0,112(s8)
6700f5ac:	04410003 	bgez	v0,6700f5bc <fs_os_formatfat32+0x44>
6700f5b0:	00000000 	nop
6700f5b4:	100003a4 	b	67010448 <fs_os_formatfat32+0xed0>
6700f5b8:	00000000 	nop
6700f5bc:	8fc20044 	lw	v0,68(s8)
6700f5c0:	afc20058 	sw	v0,88(s8)
6700f5c4:	2402ffea 	li	v0,-22
6700f5c8:	afc20070 	sw	v0,112(s8)
6700f5cc:	8fc400bc 	lw	a0,188(s8)
6700f5d0:	3c026701 	lui	v0,0x6701
6700f5d4:	244528d4 	addiu	a1,v0,10452
6700f5d8:	0dc04662 	jal	67011988 <strstr>
6700f5dc:	00000000 	nop
6700f5e0:	1040000b 	beqz	v0,6700f610 <fs_os_formatfat32+0x98>
6700f5e4:	00000000 	nop
6700f5e8:	27c2008c 	addiu	v0,s8,140
6700f5ec:	8fc400b8 	lw	a0,184(s8)
6700f5f0:	2405038a 	li	a1,906
6700f5f4:	00403021 	move	a2,v0
6700f5f8:	0dc0480c 	jal	67012030 <sys_ioctl>
6700f5fc:	00000000 	nop
6700f600:	04410005 	bgez	v0,6700f618 <fs_os_formatfat32+0xa0>
6700f604:	00000000 	nop
6700f608:	1000038f 	b	67010448 <fs_os_formatfat32+0xed0>
6700f60c:	00000000 	nop
6700f610:	24020200 	li	v0,512
6700f614:	afc20078 	sw	v0,120(s8)
6700f618:	3c026701 	lui	v0,0x6701
6700f61c:	244428e0 	addiu	a0,v0,10464
6700f620:	3c026701 	lui	v0,0x6701
6700f624:	244528c0 	addiu	a1,v0,10432
6700f628:	240604aa 	li	a2,1194
6700f62c:	8fc7008c 	lw	a3,140(s8)
6700f630:	0dc047e8 	jal	67011fa0 <printf>
6700f634:	00000000 	nop
6700f638:	8fc3008c 	lw	v1,140(s8)
6700f63c:	24021000 	li	v0,4096
6700f640:	14620005 	bne	v1,v0,6700f658 <fs_os_formatfat32+0xe0>
6700f644:	00000000 	nop
6700f648:	24020200 	li	v0,512
6700f64c:	afc20078 	sw	v0,120(s8)
6700f650:	10000019 	b	6700f6b8 <fs_os_formatfat32+0x140>
6700f654:	00000000 	nop
6700f658:	8fc3008c 	lw	v1,140(s8)
6700f65c:	24022000 	li	v0,8192
6700f660:	14620005 	bne	v1,v0,6700f678 <fs_os_formatfat32+0x100>
6700f664:	00000000 	nop
6700f668:	24020400 	li	v0,1024
6700f66c:	afc20078 	sw	v0,120(s8)
6700f670:	10000011 	b	6700f6b8 <fs_os_formatfat32+0x140>
6700f674:	00000000 	nop
6700f678:	8fc3008c 	lw	v1,140(s8)
6700f67c:	24024000 	li	v0,16384
6700f680:	10620007 	beq	v1,v0,6700f6a0 <fs_os_formatfat32+0x128>
6700f684:	00000000 	nop
6700f688:	8fc3008c 	lw	v1,140(s8)
6700f68c:	34028000 	li	v0,0x8000
6700f690:	10620003 	beq	v1,v0,6700f6a0 <fs_os_formatfat32+0x128>
6700f694:	00000000 	nop
6700f698:	10000005 	b	6700f6b0 <fs_os_formatfat32+0x138>
6700f69c:	00000000 	nop
6700f6a0:	24020800 	li	v0,2048
6700f6a4:	afc20078 	sw	v0,120(s8)
6700f6a8:	10000003 	b	6700f6b8 <fs_os_formatfat32+0x140>
6700f6ac:	00000000 	nop
6700f6b0:	24020200 	li	v0,512
6700f6b4:	afc20078 	sw	v0,120(s8)
6700f6b8:	8fc20058 	lw	v0,88(s8)
6700f6bc:	afc2005c 	sw	v0,92(s8)
6700f6c0:	8fc3005c 	lw	v1,92(s8)
6700f6c4:	3402ffff 	li	v0,0xffff
6700f6c8:	0043102a 	slt	v0,v0,v1
6700f6cc:	14400003 	bnez	v0,6700f6dc <fs_os_formatfat32+0x164>
6700f6d0:	00000000 	nop
6700f6d4:	1000035c 	b	67010448 <fs_os_formatfat32+0xed0>
6700f6d8:	00000000 	nop
6700f6dc:	8fc3005c 	lw	v1,92(s8)
6700f6e0:	3c020001 	lui	v0,0x1
6700f6e4:	3442ffff 	ori	v0,v0,0xffff
6700f6e8:	0043102a 	slt	v0,v0,v1
6700f6ec:	14400005 	bnez	v0,6700f704 <fs_os_formatfat32+0x18c>
6700f6f0:	00000000 	nop
6700f6f4:	24020001 	li	v0,1
6700f6f8:	afc20060 	sw	v0,96(s8)
6700f6fc:	1000003b 	b	6700f7ec <fs_os_formatfat32+0x274>
6700f700:	00000000 	nop
6700f704:	8fc3005c 	lw	v1,92(s8)
6700f708:	3c020003 	lui	v0,0x3
6700f70c:	3442ffff 	ori	v0,v0,0xffff
6700f710:	0043102a 	slt	v0,v0,v1
6700f714:	14400005 	bnez	v0,6700f72c <fs_os_formatfat32+0x1b4>
6700f718:	00000000 	nop
6700f71c:	24020002 	li	v0,2
6700f720:	afc20060 	sw	v0,96(s8)
6700f724:	10000031 	b	6700f7ec <fs_os_formatfat32+0x274>
6700f728:	00000000 	nop
6700f72c:	8fc3005c 	lw	v1,92(s8)
6700f730:	3c020007 	lui	v0,0x7
6700f734:	3442ffff 	ori	v0,v0,0xffff
6700f738:	0043102a 	slt	v0,v0,v1
6700f73c:	14400005 	bnez	v0,6700f754 <fs_os_formatfat32+0x1dc>
6700f740:	00000000 	nop
6700f744:	24020004 	li	v0,4
6700f748:	afc20060 	sw	v0,96(s8)
6700f74c:	10000027 	b	6700f7ec <fs_os_formatfat32+0x274>
6700f750:	00000000 	nop
6700f754:	8fc3005c 	lw	v1,92(s8)
6700f758:	3c02001f 	lui	v0,0x1f
6700f75c:	3442ffff 	ori	v0,v0,0xffff
6700f760:	0043102a 	slt	v0,v0,v1
6700f764:	14400005 	bnez	v0,6700f77c <fs_os_formatfat32+0x204>
6700f768:	00000000 	nop
6700f76c:	24020004 	li	v0,4
6700f770:	afc20060 	sw	v0,96(s8)
6700f774:	1000001d 	b	6700f7ec <fs_os_formatfat32+0x274>
6700f778:	00000000 	nop
6700f77c:	8fc3005c 	lw	v1,92(s8)
6700f780:	3c02003f 	lui	v0,0x3f
6700f784:	3442ffff 	ori	v0,v0,0xffff
6700f788:	0043102a 	slt	v0,v0,v1
6700f78c:	14400005 	bnez	v0,6700f7a4 <fs_os_formatfat32+0x22c>
6700f790:	00000000 	nop
6700f794:	24020008 	li	v0,8
6700f798:	afc20060 	sw	v0,96(s8)
6700f79c:	10000013 	b	6700f7ec <fs_os_formatfat32+0x274>
6700f7a0:	00000000 	nop
6700f7a4:	8fc3005c 	lw	v1,92(s8)
6700f7a8:	3c0203ff 	lui	v0,0x3ff
6700f7ac:	3442ffff 	ori	v0,v0,0xffff
6700f7b0:	0043102a 	slt	v0,v0,v1
6700f7b4:	14400005 	bnez	v0,6700f7cc <fs_os_formatfat32+0x254>
6700f7b8:	00000000 	nop
6700f7bc:	24020008 	li	v0,8
6700f7c0:	afc20060 	sw	v0,96(s8)
6700f7c4:	10000009 	b	6700f7ec <fs_os_formatfat32+0x274>
6700f7c8:	00000000 	nop
6700f7cc:	8fc3005c 	lw	v1,92(s8)
6700f7d0:	3c020fff 	lui	v0,0xfff
6700f7d4:	3442ffff 	ori	v0,v0,0xffff
6700f7d8:	0043102a 	slt	v0,v0,v1
6700f7dc:	1440031a 	bnez	v0,67010448 <fs_os_formatfat32+0xed0>
6700f7e0:	00000000 	nop
6700f7e4:	24020008 	li	v0,8
6700f7e8:	afc20060 	sw	v0,96(s8)
6700f7ec:	2402fff4 	li	v0,-12
6700f7f0:	afc20070 	sw	v0,112(s8)
6700f7f4:	24042000 	li	a0,8192
6700f7f8:	240500d0 	li	a1,208
6700f7fc:	0dc04818 	jal	67012060 <kmalloc>
6700f800:	00000000 	nop
6700f804:	afc20074 	sw	v0,116(s8)
6700f808:	8fc20074 	lw	v0,116(s8)
6700f80c:	14400003 	bnez	v0,6700f81c <fs_os_formatfat32+0x2a4>
6700f810:	00000000 	nop
6700f814:	1000030c 	b	67010448 <fs_os_formatfat32+0xed0>
6700f818:	00000000 	nop
6700f81c:	8fc20078 	lw	v0,120(s8)
6700f820:	afc20094 	sw	v0,148(s8)
6700f824:	8fc20094 	lw	v0,148(s8)
6700f828:	04410004 	bgez	v0,6700f83c <fs_os_formatfat32+0x2c4>
6700f82c:	00000000 	nop
6700f830:	8fc30094 	lw	v1,148(s8)
6700f834:	246301ff 	addiu	v1,v1,511
6700f838:	afc30094 	sw	v1,148(s8)
6700f83c:	8fc30094 	lw	v1,148(s8)
6700f840:	00031243 	sra	v0,v1,0x9
6700f844:	afc2006c 	sw	v0,108(s8)
6700f848:	8fc30060 	lw	v1,96(s8)
6700f84c:	8fc2006c 	lw	v0,108(s8)
6700f850:	70621002 	mul	v0,v1,v0
6700f854:	00021840 	sll	v1,v0,0x1
6700f858:	8fc20058 	lw	v0,88(s8)
6700f85c:	00621021 	addu	v0,v1,v0
6700f860:	2442ffc0 	addiu	v0,v0,-64
6700f864:	afc20064 	sw	v0,100(s8)
6700f868:	8fc30060 	lw	v1,96(s8)
6700f86c:	8fc2006c 	lw	v0,108(s8)
6700f870:	70621002 	mul	v0,v1,v0
6700f874:	000211c0 	sll	v0,v0,0x7
6700f878:	24420002 	addiu	v0,v0,2
6700f87c:	afc20068 	sw	v0,104(s8)
6700f880:	8fc30064 	lw	v1,100(s8)
6700f884:	8fc20068 	lw	v0,104(s8)
6700f888:	0062001a 	div	zero,v1,v0
6700f88c:	004001f4 	teq	v0,zero,0x7
6700f890:	00001010 	mfhi	v0
6700f894:	afc20070 	sw	v0,112(s8)
6700f898:	8fc30064 	lw	v1,100(s8)
6700f89c:	8fc20068 	lw	v0,104(s8)
6700f8a0:	0062001a 	div	zero,v1,v0
6700f8a4:	004001f4 	teq	v0,zero,0x7
6700f8a8:	00001012 	mflo	v0
6700f8ac:	afc20064 	sw	v0,100(s8)
6700f8b0:	8fc20070 	lw	v0,112(s8)
6700f8b4:	10400004 	beqz	v0,6700f8c8 <fs_os_formatfat32+0x350>
6700f8b8:	00000000 	nop
6700f8bc:	8fc20064 	lw	v0,100(s8)
6700f8c0:	24420001 	addiu	v0,v0,1
6700f8c4:	afc20064 	sw	v0,100(s8)
6700f8c8:	8fc30064 	lw	v1,100(s8)
6700f8cc:	8fc2006c 	lw	v0,108(s8)
6700f8d0:	0062001a 	div	zero,v1,v0
6700f8d4:	004001f4 	teq	v0,zero,0x7
6700f8d8:	00001010 	mfhi	v0
6700f8dc:	afc20070 	sw	v0,112(s8)
6700f8e0:	8fc30064 	lw	v1,100(s8)
6700f8e4:	8fc2006c 	lw	v0,108(s8)
6700f8e8:	0062001a 	div	zero,v1,v0
6700f8ec:	004001f4 	teq	v0,zero,0x7
6700f8f0:	00001012 	mflo	v0
6700f8f4:	afc20064 	sw	v0,100(s8)
6700f8f8:	8fc20070 	lw	v0,112(s8)
6700f8fc:	10400004 	beqz	v0,6700f910 <fs_os_formatfat32+0x398>
6700f900:	00000000 	nop
6700f904:	8fc20064 	lw	v0,100(s8)
6700f908:	24420001 	addiu	v0,v0,1
6700f90c:	afc20064 	sw	v0,100(s8)
6700f910:	8fc30064 	lw	v1,100(s8)
6700f914:	8fc20064 	lw	v0,100(s8)
6700f918:	00621021 	addu	v0,v1,v0
6700f91c:	afc20084 	sw	v0,132(s8)
6700f920:	8fc20064 	lw	v0,100(s8)
6700f924:	afa20010 	sw	v0,16(sp)
6700f928:	8fc20084 	lw	v0,132(s8)
6700f92c:	afa20014 	sw	v0,20(sp)
6700f930:	3c026701 	lui	v0,0x6701
6700f934:	244428f8 	addiu	a0,v0,10488
6700f938:	3c026701 	lui	v0,0x6701
6700f93c:	244528c0 	addiu	a1,v0,10432
6700f940:	24060511 	li	a2,1297
6700f944:	8fc7006c 	lw	a3,108(s8)
6700f948:	0dc047e8 	jal	67011fa0 <printf>
6700f94c:	00000000 	nop
6700f950:	8fc2006c 	lw	v0,108(s8)
6700f954:	afc20098 	sw	v0,152(s8)
6700f958:	24020002 	li	v0,2
6700f95c:	8fc30098 	lw	v1,152(s8)
6700f960:	10620007 	beq	v1,v0,6700f980 <fs_os_formatfat32+0x408>
6700f964:	00000000 	nop
6700f968:	24020004 	li	v0,4
6700f96c:	8fc30098 	lw	v1,152(s8)
6700f970:	10620012 	beq	v1,v0,6700f9bc <fs_os_formatfat32+0x444>
6700f974:	00000000 	nop
6700f978:	1000001f 	b	6700f9f8 <fs_os_formatfat32+0x480>
6700f97c:	00000000 	nop
6700f980:	8fc20084 	lw	v0,132(s8)
6700f984:	30420007 	andi	v0,v0,0x7
6700f988:	10400008 	beqz	v0,6700f9ac <fs_os_formatfat32+0x434>
6700f98c:	00000000 	nop
6700f990:	8fc20084 	lw	v0,132(s8)
6700f994:	30430007 	andi	v1,v0,0x7
6700f998:	24020020 	li	v0,32
6700f99c:	00431023 	subu	v0,v0,v1
6700f9a0:	afc20084 	sw	v0,132(s8)
6700f9a4:	10000021 	b	6700fa2c <fs_os_formatfat32+0x4b4>
6700f9a8:	00000000 	nop
6700f9ac:	24020010 	li	v0,16
6700f9b0:	afc20084 	sw	v0,132(s8)
6700f9b4:	1000001d 	b	6700fa2c <fs_os_formatfat32+0x4b4>
6700f9b8:	00000000 	nop
6700f9bc:	8fc20084 	lw	v0,132(s8)
6700f9c0:	30420003 	andi	v0,v0,0x3
6700f9c4:	10400008 	beqz	v0,6700f9e8 <fs_os_formatfat32+0x470>
6700f9c8:	00000000 	nop
6700f9cc:	8fc20084 	lw	v0,132(s8)
6700f9d0:	30430003 	andi	v1,v0,0x3
6700f9d4:	24020010 	li	v0,16
6700f9d8:	00431023 	subu	v0,v0,v1
6700f9dc:	afc20084 	sw	v0,132(s8)
6700f9e0:	10000012 	b	6700fa2c <fs_os_formatfat32+0x4b4>
6700f9e4:	00000000 	nop
6700f9e8:	24020008 	li	v0,8
6700f9ec:	afc20084 	sw	v0,132(s8)
6700f9f0:	1000000e 	b	6700fa2c <fs_os_formatfat32+0x4b4>
6700f9f4:	00000000 	nop
6700f9f8:	8fc20084 	lw	v0,132(s8)
6700f9fc:	3042001f 	andi	v0,v0,0x1f
6700fa00:	10400008 	beqz	v0,6700fa24 <fs_os_formatfat32+0x4ac>
6700fa04:	00000000 	nop
6700fa08:	8fc20084 	lw	v0,132(s8)
6700fa0c:	3043001f 	andi	v1,v0,0x1f
6700fa10:	24020040 	li	v0,64
6700fa14:	00431023 	subu	v0,v0,v1
6700fa18:	afc20084 	sw	v0,132(s8)
6700fa1c:	10000003 	b	6700fa2c <fs_os_formatfat32+0x4b4>
6700fa20:	00000000 	nop
6700fa24:	24020020 	li	v0,32
6700fa28:	afc20084 	sw	v0,132(s8)
6700fa2c:	8fc20084 	lw	v0,132(s8)
6700fa30:	afa20010 	sw	v0,16(sp)
6700fa34:	3c026701 	lui	v0,0x6701
6700fa38:	24442920 	addiu	a0,v0,10528
6700fa3c:	3c026701 	lui	v0,0x6701
6700fa40:	244528c0 	addiu	a1,v0,10432
6700fa44:	24060540 	li	a2,1344
6700fa48:	8fc70064 	lw	a3,100(s8)
6700fa4c:	0dc047e8 	jal	67011fa0 <printf>
6700fa50:	00000000 	nop
6700fa54:	8fc40074 	lw	a0,116(s8)
6700fa58:	00002821 	move	a1,zero
6700fa5c:	24062000 	li	a2,8192
6700fa60:	0dc04748 	jal	67011d20 <memset>
6700fa64:	00000000 	nop
6700fa68:	8fc40074 	lw	a0,116(s8)
6700fa6c:	3c026702 	lui	v0,0x6702
6700fa70:	24458f78 	addiu	a1,v0,-28808
6700fa74:	24060200 	li	a2,512
6700fa78:	0dc046c8 	jal	67011b20 <memcpy>
6700fa7c:	00000000 	nop
6700fa80:	8fc30074 	lw	v1,116(s8)
6700fa84:	3c020090 	lui	v0,0x90
6700fa88:	344258eb 	ori	v0,v0,0x58eb
6700fa8c:	ac620000 	sw	v0,0(v1)
6700fa90:	8fc20074 	lw	v0,116(s8)
6700fa94:	afc2009c 	sw	v0,156(s8)
6700fa98:	8fc20078 	lw	v0,120(s8)
6700fa9c:	afc200a0 	sw	v0,160(s8)
6700faa0:	8fc300a0 	lw	v1,160(s8)
6700faa4:	04610004 	bgez	v1,6700fab8 <fs_os_formatfat32+0x540>
6700faa8:	00000000 	nop
6700faac:	8fc200a0 	lw	v0,160(s8)
6700fab0:	244200ff 	addiu	v0,v0,255
6700fab4:	afc200a0 	sw	v0,160(s8)
6700fab8:	8fc300a0 	lw	v1,160(s8)
6700fabc:	00031203 	sra	v0,v1,0x8
6700fac0:	8fc3009c 	lw	v1,156(s8)
6700fac4:	a062000c 	sb	v0,12(v1)
6700fac8:	8fc30074 	lw	v1,116(s8)
6700facc:	8fc20060 	lw	v0,96(s8)
6700fad0:	a062000d 	sb	v0,13(v1)
6700fad4:	8fc30074 	lw	v1,116(s8)
6700fad8:	8fc20084 	lw	v0,132(s8)
6700fadc:	a462000e 	sh	v0,14(v1)
6700fae0:	8fc30074 	lw	v1,116(s8)
6700fae4:	24020002 	li	v0,2
6700fae8:	a0620010 	sb	v0,16(v1)
6700faec:	8fc30074 	lw	v1,116(s8)
6700faf0:	2402fff8 	li	v0,-8
6700faf4:	a0620015 	sb	v0,21(v1)
6700faf8:	8fc20074 	lw	v0,116(s8)
6700fafc:	afc200a4 	sw	v0,164(s8)
6700fb00:	8fc20078 	lw	v0,120(s8)
6700fb04:	afc200a8 	sw	v0,168(s8)
6700fb08:	8fc300a8 	lw	v1,168(s8)
6700fb0c:	04610004 	bgez	v1,6700fb20 <fs_os_formatfat32+0x5a8>
6700fb10:	00000000 	nop
6700fb14:	8fc200a8 	lw	v0,168(s8)
6700fb18:	244201ff 	addiu	v0,v0,511
6700fb1c:	afc200a8 	sw	v0,168(s8)
6700fb20:	8fc200a8 	lw	v0,168(s8)
6700fb24:	00021a43 	sra	v1,v0,0x9
6700fb28:	8fc20058 	lw	v0,88(s8)
6700fb2c:	0043001a 	div	zero,v0,v1
6700fb30:	006001f4 	teq	v1,zero,0x7
6700fb34:	00001012 	mflo	v0
6700fb38:	8fc300a4 	lw	v1,164(s8)
6700fb3c:	ac620020 	sw	v0,32(v1)
6700fb40:	8fc30074 	lw	v1,116(s8)
6700fb44:	8fc20064 	lw	v0,100(s8)
6700fb48:	ac620024 	sw	v0,36(v1)
6700fb4c:	8fc30074 	lw	v1,116(s8)
6700fb50:	24020002 	li	v0,2
6700fb54:	ac62002c 	sw	v0,44(v1)
6700fb58:	8fc30074 	lw	v1,116(s8)
6700fb5c:	24020029 	li	v0,41
6700fb60:	a0620042 	sb	v0,66(v1)
6700fb64:	8fc20074 	lw	v0,116(s8)
6700fb68:	24420052 	addiu	v0,v0,82
6700fb6c:	00402021 	move	a0,v0
6700fb70:	3c026701 	lui	v0,0x6701
6700fb74:	24452944 	addiu	a1,v0,10564
6700fb78:	24060008 	li	a2,8
6700fb7c:	0dc046c8 	jal	67011b20 <memcpy>
6700fb80:	00000000 	nop
6700fb84:	8fc30074 	lw	v1,116(s8)
6700fb88:	2402ffff 	li	v0,-1
6700fb8c:	a46201be 	sh	v0,446(v1)
6700fb90:	8fc30074 	lw	v1,116(s8)
6700fb94:	2402aa55 	li	v0,-21931
6700fb98:	a46201fe 	sh	v0,510(v1)
6700fb9c:	8fc30084 	lw	v1,132(s8)
6700fba0:	8fc20078 	lw	v0,120(s8)
6700fba4:	70621002 	mul	v0,v1,v0
6700fba8:	28422001 	slti	v0,v0,8193
6700fbac:	1440005b 	bnez	v0,6700fd1c <fs_os_formatfat32+0x7a4>
6700fbb0:	00000000 	nop
6700fbb4:	8fc400b8 	lw	a0,184(s8)
6700fbb8:	8fc50074 	lw	a1,116(s8)
6700fbbc:	24062000 	li	a2,8192
6700fbc0:	0dc04800 	jal	67012000 <sys_write>
6700fbc4:	00000000 	nop
6700fbc8:	afc20070 	sw	v0,112(s8)
6700fbcc:	8fc30070 	lw	v1,112(s8)
6700fbd0:	24022000 	li	v0,8192
6700fbd4:	10620003 	beq	v1,v0,6700fbe4 <fs_os_formatfat32+0x66c>
6700fbd8:	00000000 	nop
6700fbdc:	1000021e 	b	67010458 <fs_os_formatfat32+0xee0>
6700fbe0:	00000000 	nop
6700fbe4:	24032000 	li	v1,8192
6700fbe8:	8fc20078 	lw	v0,120(s8)
6700fbec:	0062001a 	div	zero,v1,v0
6700fbf0:	004001f4 	teq	v0,zero,0x7
6700fbf4:	00001812 	mflo	v1
6700fbf8:	8fc20084 	lw	v0,132(s8)
6700fbfc:	00431023 	subu	v0,v0,v1
6700fc00:	afc20068 	sw	v0,104(s8)
6700fc04:	8fc40074 	lw	a0,116(s8)
6700fc08:	00002821 	move	a1,zero
6700fc0c:	24062000 	li	a2,8192
6700fc10:	0dc04748 	jal	67011d20 <memset>
6700fc14:	00000000 	nop
6700fc18:	24032000 	li	v1,8192
6700fc1c:	8fc20078 	lw	v0,120(s8)
6700fc20:	0062001a 	div	zero,v1,v0
6700fc24:	004001f4 	teq	v0,zero,0x7
6700fc28:	00001812 	mflo	v1
6700fc2c:	8fc20068 	lw	v0,104(s8)
6700fc30:	0043001a 	div	zero,v0,v1
6700fc34:	006001f4 	teq	v1,zero,0x7
6700fc38:	00001012 	mflo	v0
6700fc3c:	afc20080 	sw	v0,128(s8)
6700fc40:	afc00068 	sw	zero,104(s8)
6700fc44:	8fc20068 	lw	v0,104(s8)
6700fc48:	8fc30080 	lw	v1,128(s8)
6700fc4c:	0043102a 	slt	v0,v0,v1
6700fc50:	10400012 	beqz	v0,6700fc9c <fs_os_formatfat32+0x724>
6700fc54:	00000000 	nop
6700fc58:	8fc400b8 	lw	a0,184(s8)
6700fc5c:	8fc50074 	lw	a1,116(s8)
6700fc60:	24062000 	li	a2,8192
6700fc64:	0dc04800 	jal	67012000 <sys_write>
6700fc68:	00000000 	nop
6700fc6c:	afc20070 	sw	v0,112(s8)
6700fc70:	8fc30070 	lw	v1,112(s8)
6700fc74:	24022000 	li	v0,8192
6700fc78:	10620003 	beq	v1,v0,6700fc88 <fs_os_formatfat32+0x710>
6700fc7c:	00000000 	nop
6700fc80:	100001f5 	b	67010458 <fs_os_formatfat32+0xee0>
6700fc84:	00000000 	nop
6700fc88:	8fc20068 	lw	v0,104(s8)
6700fc8c:	24420001 	addiu	v0,v0,1
6700fc90:	afc20068 	sw	v0,104(s8)
6700fc94:	1000ffeb 	b	6700fc44 <fs_os_formatfat32+0x6cc>
6700fc98:	00000000 	nop
6700fc9c:	24032000 	li	v1,8192
6700fca0:	8fc20078 	lw	v0,120(s8)
6700fca4:	0062001a 	div	zero,v1,v0
6700fca8:	004001f4 	teq	v0,zero,0x7
6700fcac:	00001812 	mflo	v1
6700fcb0:	8fc20084 	lw	v0,132(s8)
6700fcb4:	00432023 	subu	a0,v0,v1
6700fcb8:	24032000 	li	v1,8192
6700fcbc:	8fc20078 	lw	v0,120(s8)
6700fcc0:	0062001a 	div	zero,v1,v0
6700fcc4:	004001f4 	teq	v0,zero,0x7
6700fcc8:	00001012 	mflo	v0
6700fccc:	2442ffff 	addiu	v0,v0,-1
6700fcd0:	00821024 	and	v0,a0,v0
6700fcd4:	afc20068 	sw	v0,104(s8)
6700fcd8:	8fc30068 	lw	v1,104(s8)
6700fcdc:	8fc20078 	lw	v0,120(s8)
6700fce0:	70621002 	mul	v0,v1,v0
6700fce4:	8fc400b8 	lw	a0,184(s8)
6700fce8:	8fc50074 	lw	a1,116(s8)
6700fcec:	00403021 	move	a2,v0
6700fcf0:	0dc04800 	jal	67012000 <sys_write>
6700fcf4:	00000000 	nop
6700fcf8:	afc20070 	sw	v0,112(s8)
6700fcfc:	8fc30068 	lw	v1,104(s8)
6700fd00:	8fc20078 	lw	v0,120(s8)
6700fd04:	70621802 	mul	v1,v1,v0
6700fd08:	8fc20070 	lw	v0,112(s8)
6700fd0c:	10620014 	beq	v1,v0,6700fd60 <fs_os_formatfat32+0x7e8>
6700fd10:	00000000 	nop
6700fd14:	100001d0 	b	67010458 <fs_os_formatfat32+0xee0>
6700fd18:	00000000 	nop
6700fd1c:	8fc30084 	lw	v1,132(s8)
6700fd20:	8fc20078 	lw	v0,120(s8)
6700fd24:	70621002 	mul	v0,v1,v0
6700fd28:	8fc400b8 	lw	a0,184(s8)
6700fd2c:	8fc50074 	lw	a1,116(s8)
6700fd30:	00403021 	move	a2,v0
6700fd34:	0dc04800 	jal	67012000 <sys_write>
6700fd38:	00000000 	nop
6700fd3c:	afc20070 	sw	v0,112(s8)
6700fd40:	8fc30084 	lw	v1,132(s8)
6700fd44:	8fc20078 	lw	v0,120(s8)
6700fd48:	70621802 	mul	v1,v1,v0
6700fd4c:	8fc20070 	lw	v0,112(s8)
6700fd50:	10620003 	beq	v1,v0,6700fd60 <fs_os_formatfat32+0x7e8>
6700fd54:	00000000 	nop
6700fd58:	100001bf 	b	67010458 <fs_os_formatfat32+0xee0>
6700fd5c:	00000000 	nop
6700fd60:	8fc30084 	lw	v1,132(s8)
6700fd64:	8fc20078 	lw	v0,120(s8)
6700fd68:	70622002 	mul	a0,v1,v0
6700fd6c:	00042fc3 	sra	a1,a0,0x1f
6700fd70:	00801021 	move	v0,a0
6700fd74:	00a01821 	move	v1,a1
6700fd78:	afa00010 	sw	zero,16(sp)
6700fd7c:	8fc400b8 	lw	a0,184(s8)
6700fd80:	00403021 	move	a2,v0
6700fd84:	00603821 	move	a3,v1
6700fd88:	0dc04803 	jal	6701200c <sys_lseek>
6700fd8c:	00000000 	nop
6700fd90:	afc20070 	sw	v0,112(s8)
6700fd94:	8fc40074 	lw	a0,116(s8)
6700fd98:	00002821 	move	a1,zero
6700fd9c:	24062000 	li	a2,8192
6700fda0:	0dc04748 	jal	67011d20 <memset>
6700fda4:	00000000 	nop
6700fda8:	8fc30074 	lw	v1,116(s8)
6700fdac:	3c020fff 	lui	v0,0xfff
6700fdb0:	3442fff8 	ori	v0,v0,0xfff8
6700fdb4:	ac620000 	sw	v0,0(v1)
6700fdb8:	8fc30074 	lw	v1,116(s8)
6700fdbc:	2402ffff 	li	v0,-1
6700fdc0:	ac620004 	sw	v0,4(v1)
6700fdc4:	8fc30074 	lw	v1,116(s8)
6700fdc8:	3c020fff 	lui	v0,0xfff
6700fdcc:	3442ffff 	ori	v0,v0,0xffff
6700fdd0:	ac620008 	sw	v0,8(v1)
6700fdd4:	24032000 	li	v1,8192
6700fdd8:	8fc20078 	lw	v0,120(s8)
6700fddc:	0062001a 	div	zero,v1,v0
6700fde0:	004001f4 	teq	v0,zero,0x7
6700fde4:	00001012 	mflo	v0
6700fde8:	2443ffff 	addiu	v1,v0,-1
6700fdec:	8fc20084 	lw	v0,132(s8)
6700fdf0:	00621024 	and	v0,v1,v0
6700fdf4:	10400027 	beqz	v0,6700fe94 <fs_os_formatfat32+0x91c>
6700fdf8:	00000000 	nop
6700fdfc:	24032000 	li	v1,8192
6700fe00:	8fc20078 	lw	v0,120(s8)
6700fe04:	0062001a 	div	zero,v1,v0
6700fe08:	004001f4 	teq	v0,zero,0x7
6700fe0c:	00002012 	mflo	a0
6700fe10:	24032000 	li	v1,8192
6700fe14:	8fc20078 	lw	v0,120(s8)
6700fe18:	0062001a 	div	zero,v1,v0
6700fe1c:	004001f4 	teq	v0,zero,0x7
6700fe20:	00001012 	mflo	v0
6700fe24:	2443ffff 	addiu	v1,v0,-1
6700fe28:	8fc20084 	lw	v0,132(s8)
6700fe2c:	00621024 	and	v0,v1,v0
6700fe30:	00821023 	subu	v0,a0,v0
6700fe34:	afc20068 	sw	v0,104(s8)
6700fe38:	8fc30068 	lw	v1,104(s8)
6700fe3c:	8fc20078 	lw	v0,120(s8)
6700fe40:	70621002 	mul	v0,v1,v0
6700fe44:	8fc400b8 	lw	a0,184(s8)
6700fe48:	8fc50074 	lw	a1,116(s8)
6700fe4c:	00403021 	move	a2,v0
6700fe50:	0dc04800 	jal	67012000 <sys_write>
6700fe54:	00000000 	nop
6700fe58:	afc20070 	sw	v0,112(s8)
6700fe5c:	8fc30068 	lw	v1,104(s8)
6700fe60:	8fc20078 	lw	v0,120(s8)
6700fe64:	70621802 	mul	v1,v1,v0
6700fe68:	8fc20070 	lw	v0,112(s8)
6700fe6c:	10620003 	beq	v1,v0,6700fe7c <fs_os_formatfat32+0x904>
6700fe70:	00000000 	nop
6700fe74:	10000178 	b	67010458 <fs_os_formatfat32+0xee0>
6700fe78:	00000000 	nop
6700fe7c:	8fc20064 	lw	v0,100(s8)
6700fe80:	8fc30068 	lw	v1,104(s8)
6700fe84:	00431023 	subu	v0,v0,v1
6700fe88:	afc2007c 	sw	v0,124(s8)
6700fe8c:	10000015 	b	6700fee4 <fs_os_formatfat32+0x96c>
6700fe90:	00000000 	nop
6700fe94:	8fc400b8 	lw	a0,184(s8)
6700fe98:	8fc50074 	lw	a1,116(s8)
6700fe9c:	24062000 	li	a2,8192
6700fea0:	0dc04800 	jal	67012000 <sys_write>
6700fea4:	00000000 	nop
6700fea8:	afc20070 	sw	v0,112(s8)
6700feac:	8fc30070 	lw	v1,112(s8)
6700feb0:	24022000 	li	v0,8192
6700feb4:	10620003 	beq	v1,v0,6700fec4 <fs_os_formatfat32+0x94c>
6700feb8:	00000000 	nop
6700febc:	10000166 	b	67010458 <fs_os_formatfat32+0xee0>
6700fec0:	00000000 	nop
6700fec4:	24032000 	li	v1,8192
6700fec8:	8fc20078 	lw	v0,120(s8)
6700fecc:	0062001a 	div	zero,v1,v0
6700fed0:	004001f4 	teq	v0,zero,0x7
6700fed4:	00001812 	mflo	v1
6700fed8:	8fc20064 	lw	v0,100(s8)
6700fedc:	00431023 	subu	v0,v0,v1
6700fee0:	afc2007c 	sw	v0,124(s8)
6700fee4:	8fc40074 	lw	a0,116(s8)
6700fee8:	00002821 	move	a1,zero
6700feec:	24062000 	li	a2,8192
6700fef0:	0dc04748 	jal	67011d20 <memset>
6700fef4:	00000000 	nop
6700fef8:	24032000 	li	v1,8192
6700fefc:	8fc20078 	lw	v0,120(s8)
6700ff00:	0062001a 	div	zero,v1,v0
6700ff04:	004001f4 	teq	v0,zero,0x7
6700ff08:	00001812 	mflo	v1
6700ff0c:	8fc2007c 	lw	v0,124(s8)
6700ff10:	0043001a 	div	zero,v0,v1
6700ff14:	006001f4 	teq	v1,zero,0x7
6700ff18:	00001012 	mflo	v0
6700ff1c:	afc20080 	sw	v0,128(s8)
6700ff20:	afc00068 	sw	zero,104(s8)
6700ff24:	8fc20068 	lw	v0,104(s8)
6700ff28:	8fc30080 	lw	v1,128(s8)
6700ff2c:	0043102a 	slt	v0,v0,v1
6700ff30:	10400012 	beqz	v0,6700ff7c <fs_os_formatfat32+0xa04>
6700ff34:	00000000 	nop
6700ff38:	8fc400b8 	lw	a0,184(s8)
6700ff3c:	8fc50074 	lw	a1,116(s8)
6700ff40:	24062000 	li	a2,8192
6700ff44:	0dc04800 	jal	67012000 <sys_write>
6700ff48:	00000000 	nop
6700ff4c:	afc20070 	sw	v0,112(s8)
6700ff50:	8fc30070 	lw	v1,112(s8)
6700ff54:	24022000 	li	v0,8192
6700ff58:	10620003 	beq	v1,v0,6700ff68 <fs_os_formatfat32+0x9f0>
6700ff5c:	00000000 	nop
6700ff60:	1000013d 	b	67010458 <fs_os_formatfat32+0xee0>
6700ff64:	00000000 	nop
6700ff68:	8fc20068 	lw	v0,104(s8)
6700ff6c:	24420001 	addiu	v0,v0,1
6700ff70:	afc20068 	sw	v0,104(s8)
6700ff74:	1000ffeb 	b	6700ff24 <fs_os_formatfat32+0x9ac>
6700ff78:	00000000 	nop
6700ff7c:	8fc40074 	lw	a0,116(s8)
6700ff80:	00002821 	move	a1,zero
6700ff84:	24062000 	li	a2,8192
6700ff88:	0dc04748 	jal	67011d20 <memset>
6700ff8c:	00000000 	nop
6700ff90:	24032000 	li	v1,8192
6700ff94:	8fc20078 	lw	v0,120(s8)
6700ff98:	0062001a 	div	zero,v1,v0
6700ff9c:	004001f4 	teq	v0,zero,0x7
6700ffa0:	00001012 	mflo	v0
6700ffa4:	2443ffff 	addiu	v1,v0,-1
6700ffa8:	8fc2007c 	lw	v0,124(s8)
6700ffac:	00621024 	and	v0,v1,v0
6700ffb0:	afc20068 	sw	v0,104(s8)
6700ffb4:	8fc30068 	lw	v1,104(s8)
6700ffb8:	8fc20078 	lw	v0,120(s8)
6700ffbc:	70621002 	mul	v0,v1,v0
6700ffc0:	8fc400b8 	lw	a0,184(s8)
6700ffc4:	8fc50074 	lw	a1,116(s8)
6700ffc8:	00403021 	move	a2,v0
6700ffcc:	0dc04800 	jal	67012000 <sys_write>
6700ffd0:	00000000 	nop
6700ffd4:	afc20070 	sw	v0,112(s8)
6700ffd8:	8fc30068 	lw	v1,104(s8)
6700ffdc:	8fc20078 	lw	v0,120(s8)
6700ffe0:	70621802 	mul	v1,v1,v0
6700ffe4:	8fc20070 	lw	v0,112(s8)
6700ffe8:	10620003 	beq	v1,v0,6700fff8 <fs_os_formatfat32+0xa80>
6700ffec:	00000000 	nop
6700fff0:	10000119 	b	67010458 <fs_os_formatfat32+0xee0>
6700fff4:	00000000 	nop
6700fff8:	8fc30084 	lw	v1,132(s8)
6700fffc:	8fc20064 	lw	v0,100(s8)
67010000:	00621821 	addu	v1,v1,v0
67010004:	8fc20078 	lw	v0,120(s8)
67010008:	70622002 	mul	a0,v1,v0
6701000c:	00042fc3 	sra	a1,a0,0x1f
67010010:	00801021 	move	v0,a0
67010014:	00a01821 	move	v1,a1
67010018:	afa00010 	sw	zero,16(sp)
6701001c:	8fc400b8 	lw	a0,184(s8)
67010020:	00403021 	move	a2,v0
67010024:	00603821 	move	a3,v1
67010028:	0dc04803 	jal	6701200c <sys_lseek>
6701002c:	00000000 	nop
67010030:	afc20070 	sw	v0,112(s8)
67010034:	8fc40074 	lw	a0,116(s8)
67010038:	00002821 	move	a1,zero
6701003c:	24062000 	li	a2,8192
67010040:	0dc04748 	jal	67011d20 <memset>
67010044:	00000000 	nop
67010048:	8fc30074 	lw	v1,116(s8)
6701004c:	3c020fff 	lui	v0,0xfff
67010050:	3442fff8 	ori	v0,v0,0xfff8
67010054:	ac620000 	sw	v0,0(v1)
67010058:	8fc30074 	lw	v1,116(s8)
6701005c:	2402ffff 	li	v0,-1
67010060:	ac620004 	sw	v0,4(v1)
67010064:	8fc30074 	lw	v1,116(s8)
67010068:	3c020fff 	lui	v0,0xfff
6701006c:	3442ffff 	ori	v0,v0,0xffff
67010070:	ac620008 	sw	v0,8(v1)
67010074:	8fc30084 	lw	v1,132(s8)
67010078:	8fc20064 	lw	v0,100(s8)
6701007c:	00622021 	addu	a0,v1,v0
67010080:	24032000 	li	v1,8192
67010084:	8fc20078 	lw	v0,120(s8)
67010088:	0062001a 	div	zero,v1,v0
6701008c:	004001f4 	teq	v0,zero,0x7
67010090:	00001012 	mflo	v0
67010094:	2442ffff 	addiu	v0,v0,-1
67010098:	00821024 	and	v0,a0,v0
6701009c:	10400029 	beqz	v0,67010144 <fs_os_formatfat32+0xbcc>
670100a0:	00000000 	nop
670100a4:	24032000 	li	v1,8192
670100a8:	8fc20078 	lw	v0,120(s8)
670100ac:	0062001a 	div	zero,v1,v0
670100b0:	004001f4 	teq	v0,zero,0x7
670100b4:	00002812 	mflo	a1
670100b8:	8fc30084 	lw	v1,132(s8)
670100bc:	8fc20064 	lw	v0,100(s8)
670100c0:	00622021 	addu	a0,v1,v0
670100c4:	24032000 	li	v1,8192
670100c8:	8fc20078 	lw	v0,120(s8)
670100cc:	0062001a 	div	zero,v1,v0
670100d0:	004001f4 	teq	v0,zero,0x7
670100d4:	00001012 	mflo	v0
670100d8:	2442ffff 	addiu	v0,v0,-1
670100dc:	00821024 	and	v0,a0,v0
670100e0:	00a21023 	subu	v0,a1,v0
670100e4:	afc20068 	sw	v0,104(s8)
670100e8:	8fc30068 	lw	v1,104(s8)
670100ec:	8fc20078 	lw	v0,120(s8)
670100f0:	70621002 	mul	v0,v1,v0
670100f4:	8fc400b8 	lw	a0,184(s8)
670100f8:	8fc50074 	lw	a1,116(s8)
670100fc:	00403021 	move	a2,v0
67010100:	0dc04800 	jal	67012000 <sys_write>
67010104:	00000000 	nop
67010108:	afc20070 	sw	v0,112(s8)
6701010c:	8fc30068 	lw	v1,104(s8)
67010110:	8fc20078 	lw	v0,120(s8)
67010114:	70621802 	mul	v1,v1,v0
67010118:	8fc20070 	lw	v0,112(s8)
6701011c:	10620003 	beq	v1,v0,6701012c <fs_os_formatfat32+0xbb4>
67010120:	00000000 	nop
67010124:	100000cc 	b	67010458 <fs_os_formatfat32+0xee0>
67010128:	00000000 	nop
6701012c:	8fc20064 	lw	v0,100(s8)
67010130:	8fc30068 	lw	v1,104(s8)
67010134:	00431023 	subu	v0,v0,v1
67010138:	afc2007c 	sw	v0,124(s8)
6701013c:	10000015 	b	67010194 <fs_os_formatfat32+0xc1c>
67010140:	00000000 	nop
67010144:	8fc400b8 	lw	a0,184(s8)
67010148:	8fc50074 	lw	a1,116(s8)
6701014c:	24062000 	li	a2,8192
67010150:	0dc04800 	jal	67012000 <sys_write>
67010154:	00000000 	nop
67010158:	afc20070 	sw	v0,112(s8)
6701015c:	8fc30070 	lw	v1,112(s8)
67010160:	24022000 	li	v0,8192
67010164:	10620003 	beq	v1,v0,67010174 <fs_os_formatfat32+0xbfc>
67010168:	00000000 	nop
6701016c:	100000ba 	b	67010458 <fs_os_formatfat32+0xee0>
67010170:	00000000 	nop
67010174:	24032000 	li	v1,8192
67010178:	8fc20078 	lw	v0,120(s8)
6701017c:	0062001a 	div	zero,v1,v0
67010180:	004001f4 	teq	v0,zero,0x7
67010184:	00001812 	mflo	v1
67010188:	8fc20064 	lw	v0,100(s8)
6701018c:	00431023 	subu	v0,v0,v1
67010190:	afc2007c 	sw	v0,124(s8)
67010194:	8fc40074 	lw	a0,116(s8)
67010198:	00002821 	move	a1,zero
6701019c:	24062000 	li	a2,8192
670101a0:	0dc04748 	jal	67011d20 <memset>
670101a4:	00000000 	nop
670101a8:	24032000 	li	v1,8192
670101ac:	8fc20078 	lw	v0,120(s8)
670101b0:	0062001a 	div	zero,v1,v0
670101b4:	004001f4 	teq	v0,zero,0x7
670101b8:	00001812 	mflo	v1
670101bc:	8fc2007c 	lw	v0,124(s8)
670101c0:	0043001a 	div	zero,v0,v1
670101c4:	006001f4 	teq	v1,zero,0x7
670101c8:	00001012 	mflo	v0
670101cc:	afc20080 	sw	v0,128(s8)
670101d0:	afc00068 	sw	zero,104(s8)
670101d4:	8fc20068 	lw	v0,104(s8)
670101d8:	8fc30080 	lw	v1,128(s8)
670101dc:	0043102a 	slt	v0,v0,v1
670101e0:	10400012 	beqz	v0,6701022c <fs_os_formatfat32+0xcb4>
670101e4:	00000000 	nop
670101e8:	8fc400b8 	lw	a0,184(s8)
670101ec:	8fc50074 	lw	a1,116(s8)
670101f0:	24062000 	li	a2,8192
670101f4:	0dc04800 	jal	67012000 <sys_write>
670101f8:	00000000 	nop
670101fc:	afc20070 	sw	v0,112(s8)
67010200:	8fc30070 	lw	v1,112(s8)
67010204:	24022000 	li	v0,8192
67010208:	10620003 	beq	v1,v0,67010218 <fs_os_formatfat32+0xca0>
6701020c:	00000000 	nop
67010210:	10000091 	b	67010458 <fs_os_formatfat32+0xee0>
67010214:	00000000 	nop
67010218:	8fc20068 	lw	v0,104(s8)
6701021c:	24420001 	addiu	v0,v0,1
67010220:	afc20068 	sw	v0,104(s8)
67010224:	1000ffeb 	b	670101d4 <fs_os_formatfat32+0xc5c>
67010228:	00000000 	nop
6701022c:	8fc40074 	lw	a0,116(s8)
67010230:	00002821 	move	a1,zero
67010234:	24062000 	li	a2,8192
67010238:	0dc04748 	jal	67011d20 <memset>
6701023c:	00000000 	nop
67010240:	24032000 	li	v1,8192
67010244:	8fc20078 	lw	v0,120(s8)
67010248:	0062001a 	div	zero,v1,v0
6701024c:	004001f4 	teq	v0,zero,0x7
67010250:	00001012 	mflo	v0
67010254:	2443ffff 	addiu	v1,v0,-1
67010258:	8fc2007c 	lw	v0,124(s8)
6701025c:	00621024 	and	v0,v1,v0
67010260:	afc20068 	sw	v0,104(s8)
67010264:	8fc30068 	lw	v1,104(s8)
67010268:	8fc20078 	lw	v0,120(s8)
6701026c:	70621002 	mul	v0,v1,v0
67010270:	8fc400b8 	lw	a0,184(s8)
67010274:	8fc50074 	lw	a1,116(s8)
67010278:	00403021 	move	a2,v0
6701027c:	0dc04800 	jal	67012000 <sys_write>
67010280:	00000000 	nop
67010284:	afc20070 	sw	v0,112(s8)
67010288:	8fc30068 	lw	v1,104(s8)
6701028c:	8fc20078 	lw	v0,120(s8)
67010290:	70621802 	mul	v1,v1,v0
67010294:	8fc20070 	lw	v0,112(s8)
67010298:	10620003 	beq	v1,v0,670102a8 <fs_os_formatfat32+0xd30>
6701029c:	00000000 	nop
670102a0:	1000006d 	b	67010458 <fs_os_formatfat32+0xee0>
670102a4:	00000000 	nop
670102a8:	8fc40074 	lw	a0,116(s8)
670102ac:	00002821 	move	a1,zero
670102b0:	24062000 	li	a2,8192
670102b4:	0dc04748 	jal	67011d20 <memset>
670102b8:	00000000 	nop
670102bc:	8fc30084 	lw	v1,132(s8)
670102c0:	8fc20064 	lw	v0,100(s8)
670102c4:	00621821 	addu	v1,v1,v0
670102c8:	8fc20064 	lw	v0,100(s8)
670102cc:	00621821 	addu	v1,v1,v0
670102d0:	8fc20078 	lw	v0,120(s8)
670102d4:	70622002 	mul	a0,v1,v0
670102d8:	00042fc3 	sra	a1,a0,0x1f
670102dc:	00801021 	move	v0,a0
670102e0:	00a01821 	move	v1,a1
670102e4:	afa00010 	sw	zero,16(sp)
670102e8:	8fc400b8 	lw	a0,184(s8)
670102ec:	00403021 	move	a2,v0
670102f0:	00603821 	move	a3,v1
670102f4:	0dc04803 	jal	6701200c <sys_lseek>
670102f8:	00000000 	nop
670102fc:	afc20070 	sw	v0,112(s8)
67010300:	8fc20060 	lw	v0,96(s8)
67010304:	afc20088 	sw	v0,136(s8)
67010308:	24032000 	li	v1,8192
6701030c:	8fc20078 	lw	v0,120(s8)
67010310:	0062001a 	div	zero,v1,v0
67010314:	004001f4 	teq	v0,zero,0x7
67010318:	00001812 	mflo	v1
6701031c:	8fc20088 	lw	v0,136(s8)
67010320:	0062102a 	slt	v0,v1,v0
67010324:	10400033 	beqz	v0,670103f4 <fs_os_formatfat32+0xe7c>
67010328:	00000000 	nop
6701032c:	24032000 	li	v1,8192
67010330:	8fc20078 	lw	v0,120(s8)
67010334:	0062001a 	div	zero,v1,v0
67010338:	004001f4 	teq	v0,zero,0x7
6701033c:	00001812 	mflo	v1
67010340:	8fc20088 	lw	v0,136(s8)
67010344:	0043001a 	div	zero,v0,v1
67010348:	006001f4 	teq	v1,zero,0x7
6701034c:	00001012 	mflo	v0
67010350:	afc20080 	sw	v0,128(s8)
67010354:	24032000 	li	v1,8192
67010358:	8fc20078 	lw	v0,120(s8)
6701035c:	0062001a 	div	zero,v1,v0
67010360:	004001f4 	teq	v0,zero,0x7
67010364:	00001012 	mflo	v0
67010368:	2443ffff 	addiu	v1,v0,-1
6701036c:	8fc20088 	lw	v0,136(s8)
67010370:	00621024 	and	v0,v1,v0
67010374:	10400008 	beqz	v0,67010398 <fs_os_formatfat32+0xe20>
67010378:	00000000 	nop
6701037c:	3c026701 	lui	v0,0x6701
67010380:	24442950 	addiu	a0,v0,10576
67010384:	3c026701 	lui	v0,0x6701
67010388:	24452978 	addiu	a1,v0,10616
6701038c:	240605f3 	li	a2,1523
67010390:	0dc047e8 	jal	67011fa0 <printf>
67010394:	00000000 	nop
67010398:	afc00068 	sw	zero,104(s8)
6701039c:	8fc20068 	lw	v0,104(s8)
670103a0:	8fc30080 	lw	v1,128(s8)
670103a4:	0043102a 	slt	v0,v0,v1
670103a8:	10400023 	beqz	v0,67010438 <fs_os_formatfat32+0xec0>
670103ac:	00000000 	nop
670103b0:	8fc400b8 	lw	a0,184(s8)
670103b4:	8fc50074 	lw	a1,116(s8)
670103b8:	24062000 	li	a2,8192
670103bc:	0dc04800 	jal	67012000 <sys_write>
670103c0:	00000000 	nop
670103c4:	afc20070 	sw	v0,112(s8)
670103c8:	8fc30070 	lw	v1,112(s8)
670103cc:	24022000 	li	v0,8192
670103d0:	10620003 	beq	v1,v0,670103e0 <fs_os_formatfat32+0xe68>
670103d4:	00000000 	nop
670103d8:	1000001f 	b	67010458 <fs_os_formatfat32+0xee0>
670103dc:	00000000 	nop
670103e0:	8fc20068 	lw	v0,104(s8)
670103e4:	24420001 	addiu	v0,v0,1
670103e8:	afc20068 	sw	v0,104(s8)
670103ec:	1000ffeb 	b	6701039c <fs_os_formatfat32+0xe24>
670103f0:	00000000 	nop
670103f4:	8fc30088 	lw	v1,136(s8)
670103f8:	8fc20078 	lw	v0,120(s8)
670103fc:	70621002 	mul	v0,v1,v0
67010400:	8fc400b8 	lw	a0,184(s8)
67010404:	8fc50074 	lw	a1,116(s8)
67010408:	00403021 	move	a2,v0
6701040c:	0dc04800 	jal	67012000 <sys_write>
67010410:	00000000 	nop
67010414:	afc20070 	sw	v0,112(s8)
67010418:	8fc30088 	lw	v1,136(s8)
6701041c:	8fc20078 	lw	v0,120(s8)
67010420:	70621802 	mul	v1,v1,v0
67010424:	8fc20070 	lw	v0,112(s8)
67010428:	10620003 	beq	v1,v0,67010438 <fs_os_formatfat32+0xec0>
6701042c:	00000000 	nop
67010430:	10000009 	b	67010458 <fs_os_formatfat32+0xee0>
67010434:	00000000 	nop
67010438:	afc00070 	sw	zero,112(s8)
6701043c:	8fc40074 	lw	a0,116(s8)
67010440:	0dc0481b 	jal	6701206c <kfree>
67010444:	00000000 	nop
67010448:	8fc20070 	lw	v0,112(s8)
6701044c:	afc20090 	sw	v0,144(s8)
67010450:	10000006 	b	6701046c <fs_os_formatfat32+0xef4>
67010454:	00000000 	nop
67010458:	8fc40074 	lw	a0,116(s8)
6701045c:	0dc0481b 	jal	6701206c <kfree>
67010460:	00000000 	nop
67010464:	2402fffb 	li	v0,-5
67010468:	afc20090 	sw	v0,144(s8)
6701046c:	8fc20090 	lw	v0,144(s8)
67010470:	03c0e821 	move	sp,s8
67010474:	8fbf00b4 	lw	ra,180(sp)
67010478:	8fbe00b0 	lw	s8,176(sp)
6701047c:	27bd00b8 	addiu	sp,sp,184
67010480:	03e00008 	jr	ra
67010484:	00000000 	nop

67010488 <format>:
67010488:	27bdffd8 	addiu	sp,sp,-40
6701048c:	afbf0024 	sw	ra,36(sp)
67010490:	afbe0020 	sw	s8,32(sp)
67010494:	03a0f021 	move	s8,sp
67010498:	afc40028 	sw	a0,40(s8)
6701049c:	afc5002c 	sw	a1,44(s8)
670104a0:	afc00010 	sw	zero,16(s8)
670104a4:	8fc40028 	lw	a0,40(s8)
670104a8:	24050002 	li	a1,2
670104ac:	00003021 	move	a2,zero
670104b0:	0dc047f7 	jal	67011fdc <sys_open>
670104b4:	00000000 	nop
670104b8:	afc20014 	sw	v0,20(s8)
670104bc:	8fc20014 	lw	v0,20(s8)
670104c0:	04410005 	bgez	v0,670104d8 <format+0x50>
670104c4:	00000000 	nop
670104c8:	8fc20014 	lw	v0,20(s8)
670104cc:	afc20018 	sw	v0,24(s8)
670104d0:	10000049 	b	670105f8 <format+0x170>
670104d4:	00000000 	nop
670104d8:	8fc4002c 	lw	a0,44(s8)
670104dc:	3c026701 	lui	v0,0x6701
670104e0:	24452984 	addiu	a1,v0,10628
670104e4:	0dc045d5 	jal	67011754 <strcasecmp>
670104e8:	00000000 	nop
670104ec:	14400013 	bnez	v0,6701053c <format+0xb4>
670104f0:	00000000 	nop
670104f4:	8fc40014 	lw	a0,20(s8)
670104f8:	8fc50028 	lw	a1,40(s8)
670104fc:	0dc03d5e 	jal	6700f578 <fs_os_formatfat32>
67010500:	00000000 	nop
67010504:	afc20010 	sw	v0,16(s8)
67010508:	8fc20010 	lw	v0,16(s8)
6701050c:	10400032 	beqz	v0,670105d8 <format+0x150>
67010510:	00000000 	nop
67010514:	0dc042c8 	jal	67010b20 <__errno>
67010518:	00000000 	nop
6701051c:	00401821 	move	v1,v0
67010520:	8fc20010 	lw	v0,16(s8)
67010524:	00021023 	negu	v0,v0
67010528:	ac620000 	sw	v0,0(v1)
6701052c:	2402ffff 	li	v0,-1
67010530:	afc20010 	sw	v0,16(s8)
67010534:	10000028 	b	670105d8 <format+0x150>
67010538:	00000000 	nop
6701053c:	8fc4002c 	lw	a0,44(s8)
67010540:	3c026701 	lui	v0,0x6701
67010544:	2445298c 	addiu	a1,v0,10636
67010548:	0dc045d5 	jal	67011754 <strcasecmp>
6701054c:	00000000 	nop
67010550:	14400012 	bnez	v0,6701059c <format+0x114>
67010554:	00000000 	nop
67010558:	8fc40014 	lw	a0,20(s8)
6701055c:	0dc03ade 	jal	6700eb78 <fs_os_formatfat16>
67010560:	00000000 	nop
67010564:	afc20010 	sw	v0,16(s8)
67010568:	8fc20010 	lw	v0,16(s8)
6701056c:	1040001a 	beqz	v0,670105d8 <format+0x150>
67010570:	00000000 	nop
67010574:	0dc042c8 	jal	67010b20 <__errno>
67010578:	00000000 	nop
6701057c:	00401821 	move	v1,v0
67010580:	8fc20010 	lw	v0,16(s8)
67010584:	00021023 	negu	v0,v0
67010588:	ac620000 	sw	v0,0(v1)
6701058c:	2402ffff 	li	v0,-1
67010590:	afc20010 	sw	v0,16(s8)
67010594:	10000010 	b	670105d8 <format+0x150>
67010598:	00000000 	nop
6701059c:	8fc4002c 	lw	a0,44(s8)
670105a0:	3c026701 	lui	v0,0x6701
670105a4:	24452994 	addiu	a1,v0,10644
670105a8:	0dc045d5 	jal	67011754 <strcasecmp>
670105ac:	00000000 	nop
670105b0:	14400007 	bnez	v0,670105d0 <format+0x148>
670105b4:	00000000 	nop
670105b8:	8fc40014 	lw	a0,20(s8)
670105bc:	0dc03807 	jal	6700e01c <exfat_format>
670105c0:	00000000 	nop
670105c4:	afc20010 	sw	v0,16(s8)
670105c8:	10000003 	b	670105d8 <format+0x150>
670105cc:	00000000 	nop
670105d0:	2402ffff 	li	v0,-1
670105d4:	afc20010 	sw	v0,16(s8)
670105d8:	8fc40014 	lw	a0,20(s8)
670105dc:	0dc04809 	jal	67012024 <sys_fsync>
670105e0:	00000000 	nop
670105e4:	8fc40014 	lw	a0,20(s8)
670105e8:	0dc047fa 	jal	67011fe8 <sys_close>
670105ec:	00000000 	nop
670105f0:	8fc20010 	lw	v0,16(s8)
670105f4:	afc20018 	sw	v0,24(s8)
670105f8:	8fc20018 	lw	v0,24(s8)
670105fc:	03c0e821 	move	sp,s8
67010600:	8fbf0024 	lw	ra,36(sp)
67010604:	8fbe0020 	lw	s8,32(sp)
67010608:	27bd0028 	addiu	sp,sp,40
6701060c:	03e00008 	jr	ra
67010610:	00000000 	nop

67010614 <is_block_dev_format>:
67010614:	27bdfdd8 	addiu	sp,sp,-552
67010618:	afbf0224 	sw	ra,548(sp)
6701061c:	afbe0220 	sw	s8,544(sp)
67010620:	03a0f021 	move	s8,sp
67010624:	afc40228 	sw	a0,552(s8)
67010628:	8fc40228 	lw	a0,552(s8)
6701062c:	00002821 	move	a1,zero
67010630:	00003021 	move	a2,zero
67010634:	0dc047f7 	jal	67011fdc <sys_open>
67010638:	00000000 	nop
6701063c:	afc20210 	sw	v0,528(s8)
67010640:	8fc20210 	lw	v0,528(s8)
67010644:	1c400008 	bgtz	v0,67010668 <is_block_dev_format+0x54>
67010648:	00000000 	nop
6701064c:	3c026701 	lui	v0,0x6701
67010650:	24442950 	addiu	a0,v0,10576
67010654:	3c026701 	lui	v0,0x6701
67010658:	24452978 	addiu	a1,v0,10616
6701065c:	24060650 	li	a2,1616
67010660:	0dc047e8 	jal	67011fa0 <printf>
67010664:	00000000 	nop
67010668:	8fc40210 	lw	a0,528(s8)
6701066c:	27c50010 	addiu	a1,s8,16
67010670:	24060200 	li	a2,512
67010674:	0dc047fd 	jal	67011ff4 <sys_read>
67010678:	00000000 	nop
6701067c:	afc20214 	sw	v0,532(s8)
67010680:	8fc30214 	lw	v1,532(s8)
67010684:	24020200 	li	v0,512
67010688:	10620008 	beq	v1,v0,670106ac <is_block_dev_format+0x98>
6701068c:	00000000 	nop
67010690:	3c026701 	lui	v0,0x6701
67010694:	24442950 	addiu	a0,v0,10576
67010698:	3c026701 	lui	v0,0x6701
6701069c:	24452978 	addiu	a1,v0,10616
670106a0:	24060653 	li	a2,1619
670106a4:	0dc047e8 	jal	67011fa0 <printf>
670106a8:	00000000 	nop
670106ac:	8fc40210 	lw	a0,528(s8)
670106b0:	0dc047fa 	jal	67011fe8 <sys_close>
670106b4:	00000000 	nop
670106b8:	93c3020e 	lbu	v1,526(s8)
670106bc:	24020055 	li	v0,85
670106c0:	14620009 	bne	v1,v0,670106e8 <is_block_dev_format+0xd4>
670106c4:	00000000 	nop
670106c8:	93c3020f 	lbu	v1,527(s8)
670106cc:	240200aa 	li	v0,170
670106d0:	14620005 	bne	v1,v0,670106e8 <is_block_dev_format+0xd4>
670106d4:	00000000 	nop
670106d8:	24020001 	li	v0,1
670106dc:	afc20218 	sw	v0,536(s8)
670106e0:	10000002 	b	670106ec <is_block_dev_format+0xd8>
670106e4:	00000000 	nop
670106e8:	afc00218 	sw	zero,536(s8)
670106ec:	8fc20218 	lw	v0,536(s8)
670106f0:	03c0e821 	move	sp,s8
670106f4:	8fbf0224 	lw	ra,548(sp)
670106f8:	8fbe0220 	lw	s8,544(sp)
670106fc:	27bd0228 	addiu	sp,sp,552
67010700:	03e00008 	jr	ra
67010704:	00000000 	nop

67010708 <__do_global_dtors_aux>:
67010708:	27bdffe0 	addiu	sp,sp,-32
6701070c:	afbf001c 	sw	ra,28(sp)
67010710:	afbe0018 	sw	s8,24(sp)
67010714:	03a0f021 	move	s8,sp
67010718:	3c026701 	lui	v0,0x6701
6701071c:	2442500c 	addiu	v0,v0,20492
67010720:	afc20010 	sw	v0,16(s8)
67010724:	8fc20010 	lw	v0,16(s8)
67010728:	8c420000 	lw	v0,0(v0)
6701072c:	1040000a 	beqz	v0,67010758 <__do_global_dtors_aux+0x50>
67010730:	00000000 	nop
67010734:	8fc20010 	lw	v0,16(s8)
67010738:	8c420000 	lw	v0,0(v0)
6701073c:	0040f809 	jalr	v0
67010740:	00000000 	nop
67010744:	8fc20010 	lw	v0,16(s8)
67010748:	24420004 	addiu	v0,v0,4
6701074c:	afc20010 	sw	v0,16(s8)
67010750:	1000fff4 	b	67010724 <__do_global_dtors_aux+0x1c>
67010754:	00000000 	nop
67010758:	03c0e821 	move	sp,s8
6701075c:	8fbf001c 	lw	ra,28(sp)
67010760:	8fbe0018 	lw	s8,24(sp)
67010764:	27bd0020 	addiu	sp,sp,32
67010768:	03e00008 	jr	ra
6701076c:	00000000 	nop

67010770 <exec_release>:
67010770:	03e00008 	jr	ra
67010774:	00001021 	move	v0,zero

67010778 <process_start>:
67010778:	27bdffe0 	addiu	sp,sp,-32
6701077c:	afbf001c 	sw	ra,28(sp)
67010780:	afb10014 	sw	s1,20(sp)
67010784:	afb20018 	sw	s2,24(sp)
67010788:	0dc042bf 	jal	67010afc <getpid>
6701078c:	afb00010 	sw	s0,16(sp)
67010790:	0dc042c5 	jal	67010b14 <__kernel_get_process_struct>
67010794:	00402021 	move	a0,v0
67010798:	1040002b 	beqz	v0,67010848 <process_start+0xd0>
6701079c:	00008821 	move	s1,zero
670107a0:	8c520060 	lw	s2,96(v0)
670107a4:	12400009 	beqz	s2,670107cc <process_start+0x54>
670107a8:	3c036701 	lui	v1,0x6701
670107ac:	8e420000 	lw	v0,0(s2)
670107b0:	10400005 	beqz	v0,670107c8 <process_start+0x50>
670107b4:	02401821 	move	v1,s2
670107b8:	24630004 	addiu	v1,v1,4
670107bc:	8c660000 	lw	a2,0(v1)
670107c0:	14c0fffd 	bnez	a2,670107b8 <process_start+0x40>
670107c4:	26310001 	addiu	s1,s1,1
670107c8:	3c036701 	lui	v1,0x6701
670107cc:	24704750 	addiu	s0,v1,18256
670107d0:	02002021 	move	a0,s0
670107d4:	0dc0480f 	jal	6701203c <dlopen>
670107d8:	24050002 	li	a1,2
670107dc:	5040000c 	beqzl	v0,67010810 <process_start+0x98>
670107e0:	02002021 	move	a0,s0
670107e4:	02202021 	move	a0,s1
670107e8:	0dc02d4f 	jal	6700b53c <main>
670107ec:	02402821 	move	a1,s2
670107f0:	0dc042f2 	jal	67010bc8 <exit>
670107f4:	00002021 	move	a0,zero
670107f8:	8fbf001c 	lw	ra,28(sp)
670107fc:	8fb20018 	lw	s2,24(sp)
67010800:	8fb10014 	lw	s1,20(sp)
67010804:	8fb00010 	lw	s0,16(sp)
67010808:	03e00008 	jr	ra
6701080c:	27bd0020 	addiu	sp,sp,32
67010810:	0dc0480f 	jal	6701203c <dlopen>
67010814:	24050002 	li	a1,2
67010818:	5440fff3 	bnezl	v0,670107e8 <process_start+0x70>
6701081c:	02202021 	move	a0,s1
67010820:	0dc0481e 	jal	67012078 <os_cpu_save_sr>
67010824:	00000000 	nop
67010828:	3c076701 	lui	a3,0x6701
6701082c:	00408021 	move	s0,v0
67010830:	0dc047e8 	jal	67011fa0 <printf>
67010834:	24e4475c 	addiu	a0,a3,18268
67010838:	0dc04815 	jal	67012054 <os_cpu_store_sr>
6701083c:	02002021 	move	a0,s0
67010840:	1000ffe9 	b	670107e8 <process_start+0x70>
67010844:	02202021 	move	a0,s1
67010848:	0dc0481e 	jal	67012078 <os_cpu_save_sr>
6701084c:	00000000 	nop
67010850:	0dc042bf 	jal	67010afc <getpid>
67010854:	00408021 	move	s0,v0
67010858:	3c046701 	lui	a0,0x6701
6701085c:	3c056701 	lui	a1,0x6701
67010860:	24844774 	addiu	a0,a0,18292
67010864:	24a5299c 	addiu	a1,a1,10652
67010868:	00403821 	move	a3,v0
6701086c:	0dc047e8 	jal	67011fa0 <printf>
67010870:	2406004d 	li	a2,77
67010874:	0dc04815 	jal	67012054 <os_cpu_store_sr>
67010878:	02002021 	move	a0,s0
6701087c:	1000ffde 	b	670107f8 <process_start+0x80>
67010880:	00001021 	move	v0,zero

67010884 <__start>:
67010884:	27bdffb0 	addiu	sp,sp,-80
67010888:	afbf004c 	sw	ra,76(sp)
6701088c:	afb20048 	sw	s2,72(sp)
67010890:	afb10044 	sw	s1,68(sp)
67010894:	afb00040 	sw	s0,64(sp)
67010898:	00808821 	move	s1,a0
6701089c:	00c09021 	move	s2,a2
670108a0:	00a08021 	move	s0,a1
670108a4:	0dc00000 	jal	67000000 <_init>
670108a8:	afa00038 	sw	zero,56(sp)
670108ac:	0dc047e2 	jal	67011f88 <os_sched_lock>
670108b0:	00000000 	nop
670108b4:	0dc042dd 	jal	67010b74 <__kernel_get_pid>
670108b8:	27a40038 	addiu	a0,sp,56
670108bc:	14400055 	bnez	v0,67010a14 <__start+0x190>
670108c0:	00000000 	nop
670108c4:	0dc042cb 	jal	67010b2c <__current_pid>
670108c8:	00000000 	nop
670108cc:	8fa40038 	lw	a0,56(sp)
670108d0:	0dc042ce 	jal	67010b38 <__kernel_insert_sub_to_parent>
670108d4:	00402821 	move	a1,v0
670108d8:	0dc042cb 	jal	67010b2c <__current_pid>
670108dc:	00000000 	nop
670108e0:	8fa40038 	lw	a0,56(sp)
670108e4:	02202821 	move	a1,s1
670108e8:	02003021 	move	a2,s0
670108ec:	0dc042c2 	jal	67010b08 <__kernel_set_envp>
670108f0:	02403821 	move	a3,s2
670108f4:	14400026 	bnez	v0,67010990 <__start+0x10c>
670108f8:	00408821 	move	s1,v0
670108fc:	0dc042c5 	jal	67010b14 <__kernel_get_process_struct>
67010900:	8fa40038 	lw	a0,56(sp)
67010904:	10400052 	beqz	v0,67010a50 <__start+0x1cc>
67010908:	27a40010 	addiu	a0,sp,16
6701090c:	3c086701 	lui	t0,0x6701
67010910:	25070770 	addiu	a3,t0,1904
67010914:	0dc042e0 	jal	67010b80 <pthread_attr_init>
67010918:	ac470008 	sw	a3,8(v0)
6701091c:	27a40010 	addiu	a0,sp,16
67010920:	0dc042e6 	jal	67010b98 <pthread_attr_setinheritsched>
67010924:	24050002 	li	a1,2
67010928:	00002821 	move	a1,zero
6701092c:	0dc042e9 	jal	67010ba4 <pthread_attr_setdetachstate>
67010930:	27a40010 	addiu	a0,sp,16
67010934:	0dc042f5 	jal	67010bd4 <_kernel_change_thread_pid>
67010938:	8fa40038 	lw	a0,56(sp)
6701093c:	3c066701 	lui	a2,0x6701
67010940:	00409021 	move	s2,v0
67010944:	24c60778 	addiu	a2,a2,1912
67010948:	00003821 	move	a3,zero
6701094c:	27a50010 	addiu	a1,sp,16
67010950:	0dc042d7 	jal	67010b5c <pthread_create>
67010954:	27a4003c 	addiu	a0,sp,60
67010958:	02402021 	move	a0,s2
6701095c:	0dc042f5 	jal	67010bd4 <_kernel_change_thread_pid>
67010960:	00408821 	move	s1,v0
67010964:	0dc042e3 	jal	67010b8c <pthread_attr_destroy>
67010968:	27a40010 	addiu	a0,sp,16
6701096c:	12200020 	beqz	s1,670109f0 <__start+0x16c>
67010970:	00000000 	nop
67010974:	0dc042cb 	jal	67010b2c <__current_pid>
67010978:	00000000 	nop
6701097c:	8fa40038 	lw	a0,56(sp)
67010980:	0dc042d1 	jal	67010b44 <__kernel_remove_sub_from_parent>
67010984:	00402821 	move	a1,v0
67010988:	0dc042bc 	jal	67010af0 <__kernel_release_pid>
6701098c:	8fa40038 	lw	a0,56(sp)
67010990:	0dc042c8 	jal	67010b20 <__errno>
67010994:	00000000 	nop
67010998:	0dc0481e 	jal	67012078 <os_cpu_save_sr>
6701099c:	ac510000 	sw	s1,0(v0)
670109a0:	0dc042c8 	jal	67010b20 <__errno>
670109a4:	00408021 	move	s0,v0
670109a8:	8c470000 	lw	a3,0(v0)
670109ac:	3c0a6701 	lui	t2,0x6701
670109b0:	3c096701 	lui	t1,0x6701
670109b4:	252447a0 	addiu	a0,t1,18336
670109b8:	254529ac 	addiu	a1,t2,10668
670109bc:	0dc047e8 	jal	67011fa0 <printf>
670109c0:	240600ba 	li	a2,186
670109c4:	0dc04815 	jal	67012054 <os_cpu_store_sr>
670109c8:	02002021 	move	a0,s0
670109cc:	0dc047e5 	jal	67011f94 <os_sched_unlock>
670109d0:	00000000 	nop
670109d4:	8fbf004c 	lw	ra,76(sp)
670109d8:	8fb20048 	lw	s2,72(sp)
670109dc:	8fb10044 	lw	s1,68(sp)
670109e0:	8fb00040 	lw	s0,64(sp)
670109e4:	2402ffff 	li	v0,-1
670109e8:	03e00008 	jr	ra
670109ec:	27bd0050 	addiu	sp,sp,80
670109f0:	0dc047e5 	jal	67011f94 <os_sched_unlock>
670109f4:	00000000 	nop
670109f8:	8fbf004c 	lw	ra,76(sp)
670109fc:	8fb20048 	lw	s2,72(sp)
67010a00:	8fb10044 	lw	s1,68(sp)
67010a04:	8fb00040 	lw	s0,64(sp)
67010a08:	00001021 	move	v0,zero
67010a0c:	03e00008 	jr	ra
67010a10:	27bd0050 	addiu	sp,sp,80
67010a14:	0dc0481e 	jal	67012078 <os_cpu_save_sr>
67010a18:	00000000 	nop
67010a1c:	3c056701 	lui	a1,0x6701
67010a20:	3c046701 	lui	a0,0x6701
67010a24:	00408021 	move	s0,v0
67010a28:	24a529ac 	addiu	a1,a1,10668
67010a2c:	2406007c 	li	a2,124
67010a30:	0dc047e8 	jal	67011fa0 <printf>
67010a34:	248447c4 	addiu	a0,a0,18372
67010a38:	0dc04815 	jal	67012054 <os_cpu_store_sr>
67010a3c:	02002021 	move	a0,s0
67010a40:	0dc047e5 	jal	67011f94 <os_sched_unlock>
67010a44:	00000000 	nop
67010a48:	1000ffe3 	b	670109d8 <__start+0x154>
67010a4c:	8fbf004c 	lw	ra,76(sp)
67010a50:	0dc0481e 	jal	67012078 <os_cpu_save_sr>
67010a54:	00000000 	nop
67010a58:	00408021 	move	s0,v0
67010a5c:	3c036701 	lui	v1,0x6701
67010a60:	8fa70038 	lw	a3,56(sp)
67010a64:	3c026701 	lui	v0,0x6701
67010a68:	24644774 	addiu	a0,v1,18292
67010a6c:	244529ac 	addiu	a1,v0,10668
67010a70:	0dc047e8 	jal	67011fa0 <printf>
67010a74:	24060095 	li	a2,149
67010a78:	0dc04815 	jal	67012054 <os_cpu_store_sr>
67010a7c:	02002021 	move	a0,s0
67010a80:	1000ffd5 	b	670109d8 <__start+0x154>
67010a84:	8fbf004c 	lw	ra,76(sp)

67010a88 <__do_global_ctors_aux>:
67010a88:	27bdffe0 	addiu	sp,sp,-32
67010a8c:	afbf001c 	sw	ra,28(sp)
67010a90:	afbe0018 	sw	s8,24(sp)
67010a94:	03a0f021 	move	s8,sp
67010a98:	3c026701 	lui	v0,0x6701
67010a9c:	24425004 	addiu	v0,v0,20484
67010aa0:	afc20010 	sw	v0,16(s8)
67010aa4:	8fc20010 	lw	v0,16(s8)
67010aa8:	8c420000 	lw	v0,0(v0)
67010aac:	1040000a 	beqz	v0,67010ad8 <__do_global_ctors_aux+0x50>
67010ab0:	00000000 	nop
67010ab4:	8fc20010 	lw	v0,16(s8)
67010ab8:	8c420000 	lw	v0,0(v0)
67010abc:	0040f809 	jalr	v0
67010ac0:	00000000 	nop
67010ac4:	8fc20010 	lw	v0,16(s8)
67010ac8:	24420004 	addiu	v0,v0,4
67010acc:	afc20010 	sw	v0,16(s8)
67010ad0:	1000fff4 	b	67010aa4 <__do_global_ctors_aux+0x1c>
67010ad4:	00000000 	nop
67010ad8:	03c0e821 	move	sp,s8
67010adc:	8fbf001c 	lw	ra,28(sp)
67010ae0:	8fbe0018 	lw	s8,24(sp)
67010ae4:	27bd0020 	addiu	sp,sp,32
67010ae8:	03e00008 	jr	ra
67010aec:	00000000 	nop

67010af0 <__kernel_release_pid>:
67010af0:	3c030007 	lui	v1,0x7
67010af4:	34630005 	ori	v1,v1,0x5
67010af8:	0000000c 	syscall	# syscall 0x00070005 __kernel_release_pid

67010afc <getpid>:
67010afc:	3c030007 	lui	v1,0x7
67010b00:	34630016 	ori	v1,v1,0x16
67010b04:	0000000c 	syscall	# syscall 0x00070016 libc_sys_api_16

67010b08 <__kernel_set_envp>:
67010b08:	3c030007 	lui	v1,0x7
67010b0c:	3463001d 	ori	v1,v1,0x1d
67010b10:	0000000c 	syscall	# syscall 0x0007001d __kernel_set_envp

67010b14 <__kernel_get_process_struct>:
67010b14:	3c030007 	lui	v1,0x7
67010b18:	34630006 	ori	v1,v1,0x6
67010b1c:	0000000c 	syscall	# syscall 0x00070006 libc_sys_api_06

67010b20 <__errno>:
67010b20:	3c030007 	lui	v1,0x7
67010b24:	34630024 	ori	v1,v1,0x24
67010b28:	0000000c 	syscall	# syscall 0x00070024 libc_sys_api_24

67010b2c <__current_pid>:
67010b2c:	3c030007 	lui	v1,0x7
67010b30:	34630025 	ori	v1,v1,0x25
67010b34:	0000000c 	syscall	# syscall 0x00070025 libc_sys_api_25

67010b38 <__kernel_insert_sub_to_parent>:
67010b38:	3c030007 	lui	v1,0x7
67010b3c:	34630027 	ori	v1,v1,0x27
67010b40:	0000000c 	syscall	# syscall 0x00070027 __kernel_insert_sub_to_parent

67010b44 <__kernel_remove_sub_from_parent>:
67010b44:	3c030007 	lui	v1,0x7
67010b48:	34630028 	ori	v1,v1,0x28
67010b4c:	0000000c 	syscall	# syscall 0x00070028 __kernel_remove_sub_from_parent

67010b50 <pthread_getschedparam>:
67010b50:	3c030007 	lui	v1,0x7
67010b54:	3463005d 	ori	v1,v1,0x5d
67010b58:	0000000c 	syscall	# syscall 0x0007005d pthread_getschedparam

67010b5c <pthread_create>:
67010b5c:	3c030007 	lui	v1,0x7
67010b60:	34630060 	ori	v1,v1,0x60
67010b64:	0000000c 	syscall	# syscall 0x00070060 pthread_create

67010b68 <pthread_self>:
67010b68:	3c030007 	lui	v1,0x7
67010b6c:	34630063 	ori	v1,v1,0x63
67010b70:	0000000c 	syscall	# syscall 0x00070063 libc_sys_api_63

67010b74 <__kernel_get_pid>:
67010b74:	3c030007 	lui	v1,0x7
67010b78:	34630004 	ori	v1,v1,0x4
67010b7c:	0000000c 	syscall	# syscall 0x00070004 __kernel_get_pid

67010b80 <pthread_attr_init>:
67010b80:	3c030007 	lui	v1,0x7
67010b84:	34630070 	ori	v1,v1,0x70
67010b88:	0000000c 	syscall	# syscall 0x00070070 pthread_attr_init

67010b8c <pthread_attr_destroy>:
67010b8c:	3c030007 	lui	v1,0x7
67010b90:	34630071 	ori	v1,v1,0x71
67010b94:	0000000c 	syscall	# syscall 0x00070071 pthread_attr_destroy

67010b98 <pthread_attr_setinheritsched>:
67010b98:	3c030007 	lui	v1,0x7
67010b9c:	34630072 	ori	v1,v1,0x72
67010ba0:	0000000c 	syscall	# syscall 0x00070072 pthread_attr_setinheritsched

67010ba4 <pthread_attr_setdetachstate>:
67010ba4:	3c030007 	lui	v1,0x7
67010ba8:	34630074 	ori	v1,v1,0x74
67010bac:	0000000c 	syscall	# syscall 0x00070074 pthread_attr_setdetachstate

67010bb0 <pthread_attr_setscope>:
67010bb0:	3c030007 	lui	v1,0x7
67010bb4:	34630078 	ori	v1,v1,0x78
67010bb8:	0000000c 	syscall	# syscall 0x00070078 pthread_attr_setscope

67010bbc <pthread_attr_setschedparam>:
67010bbc:	3c030007 	lui	v1,0x7
67010bc0:	3463007c 	ori	v1,v1,0x7c
67010bc4:	0000000c 	syscall	# syscall 0x0007007c pthread_attr_setschedparam

67010bc8 <exit>:
67010bc8:	3c030007 	lui	v1,0x7
67010bcc:	34630082 	ori	v1,v1,0x82
67010bd0:	0000000c 	syscall	# syscall 0x00070082 exit

67010bd4 <_kernel_change_thread_pid>:
67010bd4:	3c030007 	lui	v1,0x7
67010bd8:	3463000e 	ori	v1,v1,0xe
67010bdc:	0000000c 	syscall	# syscall 0x0007000e libc_sys_api_0e

67010be0 <close>:
67010be0:	3c030006 	lui	v1,0x6
67010be4:	34630001 	ori	v1,v1,0x1
67010be8:	0000000c 	syscall	# syscall 0x00060001 close

67010bec <stat>:
67010bec:	3c030006 	lui	v1,0x6
67010bf0:	34630012 	ori	v1,v1,0x12
67010bf4:	0000000c 	syscall	# syscall 0x00060012 stat

67010bf8 <fopen>:
67010bf8:	3c030006 	lui	v1,0x6
67010bfc:	34630014 	ori	v1,v1,0x14
67010c00:	0000000c 	syscall	# syscall 0x00060014 fopen

67010c04 <fclose>:
67010c04:	3c030006 	lui	v1,0x6
67010c08:	34630015 	ori	v1,v1,0x15
67010c0c:	0000000c 	syscall	# syscall 0x00060015 fclose

67010c10 <fgets>:
67010c10:	3c030006 	lui	v1,0x6
67010c14:	3463001e 	ori	v1,v1,0x1e
67010c18:	0000000c 	syscall	# syscall 0x0006001e fgets

67010c1c <opendir>:
67010c1c:	3c030006 	lui	v1,0x6
67010c20:	3463002a 	ori	v1,v1,0x2a
67010c24:	0000000c 	syscall	# syscall 0x0006002a opendir

67010c28 <readdir>:
67010c28:	3c030006 	lui	v1,0x6
67010c2c:	3463002b 	ori	v1,v1,0x2b
67010c30:	0000000c 	syscall	# syscall 0x0006002b readdir

67010c34 <closedir>:
67010c34:	3c030006 	lui	v1,0x6
67010c38:	34630030 	ori	v1,v1,0x30
67010c3c:	0000000c 	syscall	# syscall 0x00060030 closedir

67010c40 <statfs>:
67010c40:	3c030006 	lui	v1,0x6
67010c44:	34630033 	ori	v1,v1,0x33
67010c48:	0000000c 	syscall	# syscall 0x00060033 statfs

67010c4c <fcntl>:
67010c4c:	3c030006 	lui	v1,0x6
67010c50:	34630005 	ori	v1,v1,0x5
67010c54:	0000000c 	syscall	# syscall 0x00060005 fcntl

67010c58 <ioctl>:
67010c58:	3c030006 	lui	v1,0x6
67010c5c:	3463003f 	ori	v1,v1,0x3f
67010c60:	0000000c 	syscall	# syscall 0x0006003f ioctl

67010c64 <open>:
67010c64:	3c030006 	lui	v1,0x6
67010c68:	0000000c 	syscall	# syscall 0x00060000 open

67010c6c <snprintf>:
67010c6c:	27bdffe8 	addiu	sp,sp,-24
67010c70:	afa70024 	sw	a3,36(sp)
67010c74:	27a70024 	addiu	a3,sp,36
67010c78:	afbf0010 	sw	ra,16(sp)
67010c7c:	0dc0432e 	jal	67010cb8 <vsnprintf>
67010c80:	afa60020 	sw	a2,32(sp)
67010c84:	8fbf0010 	lw	ra,16(sp)
67010c88:	03e00008 	jr	ra
67010c8c:	27bd0018 	addiu	sp,sp,24

67010c90 <sprintf>:
67010c90:	27bdffe8 	addiu	sp,sp,-24
67010c94:	afa60020 	sw	a2,32(sp)
67010c98:	27a60020 	addiu	a2,sp,32
67010c9c:	afbf0010 	sw	ra,16(sp)
67010ca0:	afa70024 	sw	a3,36(sp)
67010ca4:	0dc04405 	jal	67011014 <vsprintf>
67010ca8:	afa5001c 	sw	a1,28(sp)
67010cac:	8fbf0010 	lw	ra,16(sp)
67010cb0:	03e00008 	jr	ra
67010cb4:	27bd0018 	addiu	sp,sp,24

67010cb8 <vsnprintf>:
67010cb8:	27bdfee0 	addiu	sp,sp,-288
67010cbc:	afb10114 	sw	s1,276(sp)
67010cc0:	00a08821 	move	s1,a1
67010cc4:	afb00110 	sw	s0,272(sp)
67010cc8:	00918021 	addu	s0,a0,s1
67010ccc:	00c01821 	move	v1,a2
67010cd0:	00c02821 	move	a1,a2
67010cd4:	afbf0118 	sw	ra,280(sp)
67010cd8:	00e03021 	move	a2,a3
67010cdc:	1220000e 	beqz	s1,67010d18 <vsnprintf+0x60>
67010ce0:	2602ffff 	addiu	v0,s0,-1
67010ce4:	10820013 	beq	a0,v0,67010d34 <vsnprintf+0x7c>
67010ce8:	00602821 	move	a1,v1
67010cec:	0dc04405 	jal	67011014 <vsprintf>
67010cf0:	00000000 	nop
67010cf4:	0051182a 	slt	v1,v0,s1
67010cf8:	14600003 	bnez	v1,67010d08 <vsnprintf+0x50>
67010cfc:	8fbf0118 	lw	ra,280(sp)
67010d00:	a200ffff 	sb	zero,-1(s0)
67010d04:	2622ffff 	addiu	v0,s1,-1
67010d08:	8fb10114 	lw	s1,276(sp)
67010d0c:	8fb00110 	lw	s0,272(sp)
67010d10:	03e00008 	jr	ra
67010d14:	27bd0120 	addiu	sp,sp,288
67010d18:	0dc04405 	jal	67011014 <vsprintf>
67010d1c:	27a40010 	addiu	a0,sp,16
67010d20:	8fbf0118 	lw	ra,280(sp)
67010d24:	8fb10114 	lw	s1,276(sp)
67010d28:	8fb00110 	lw	s0,272(sp)
67010d2c:	03e00008 	jr	ra
67010d30:	27bd0120 	addiu	sp,sp,288
67010d34:	0dc04405 	jal	67011014 <vsprintf>
67010d38:	27a40010 	addiu	a0,sp,16
67010d3c:	a200ffff 	sb	zero,-1(s0)
67010d40:	8fbf0118 	lw	ra,280(sp)
67010d44:	8fb10114 	lw	s1,276(sp)
67010d48:	8fb00110 	lw	s0,272(sp)
67010d4c:	03e00008 	jr	ra
67010d50:	27bd0120 	addiu	sp,sp,288

67010d54 <skip_atoi>:
67010d54:	8c870000 	lw	a3,0(a0)
67010d58:	00804821 	move	t1,a0
67010d5c:	90e50000 	lbu	a1,0(a3)
67010d60:	00004021 	move	t0,zero
67010d64:	24a4ffd0 	addiu	a0,a1,-48
67010d68:	308300ff 	andi	v1,a0,0xff
67010d6c:	2c62000a 	sltiu	v0,v1,10
67010d70:	1040000f 	beqz	v0,67010db0 <skip_atoi+0x5c>
67010d74:	00e03021 	move	a2,a3
67010d78:	24c60001 	addiu	a2,a2,1
67010d7c:	ad260000 	sw	a2,0(t1)
67010d80:	24e70001 	addiu	a3,a3,1
67010d84:	7c056c20 	seb	t5,a1
67010d88:	90e50000 	lbu	a1,0(a3)
67010d8c:	0008c080 	sll	t8,t0,0x2
67010d90:	03087821 	addu	t7,t8,t0
67010d94:	24aeffd0 	addiu	t6,a1,-48
67010d98:	31c800ff 	andi	t0,t6,0xff
67010d9c:	000f6040 	sll	t4,t7,0x1
67010da0:	018d5821 	addu	t3,t4,t5
67010da4:	2d0a000a 	sltiu	t2,t0,10
67010da8:	1540fff3 	bnez	t2,67010d78 <skip_atoi+0x24>
67010dac:	2568ffd0 	addiu	t0,t3,-48
67010db0:	03e00008 	jr	ra
67010db4:	01001021 	move	v0,t0

67010db8 <number_signed>:
67010db8:	27bdffb8 	addiu	sp,sp,-72
67010dbc:	8fab005c 	lw	t3,92(sp)
67010dc0:	3c026701 	lui	v0,0x6701
67010dc4:	31630040 	andi	v1,t3,0x40
67010dc8:	00804021 	move	t0,a0
67010dcc:	244d47f0 	addiu	t5,v0,18416
67010dd0:	10600003 	beqz	v1,67010de0 <number_signed+0x28>
67010dd4:	8fb80058 	lw	t8,88(sp)
67010dd8:	3c046701 	lui	a0,0x6701
67010ddc:	248d4818 	addiu	t5,a0,18456
67010de0:	31690010 	andi	t1,t3,0x10
67010de4:	11200003 	beqz	t1,67010df4 <number_signed+0x3c>
67010de8:	24cefffe 	addiu	t6,a2,-2
67010dec:	240afffe 	li	t2,-2
67010df0:	016a5824 	and	t3,t3,t2
67010df4:	2dcc0023 	sltiu	t4,t6,35
67010df8:	11800050 	beqz	t4,67010f3c <number_signed+0x184>
67010dfc:	00001821 	move	v1,zero
67010e00:	240f0020 	li	t7,32
67010e04:	31630001 	andi	v1,t3,0x1
67010e08:	240c0030 	li	t4,48
67010e0c:	31790002 	andi	t9,t3,0x2
67010e10:	01e3600a 	movz	t4,t7,v1
67010e14:	17200064 	bnez	t9,67010fa8 <number_signed+0x1f0>
67010e18:	00007821 	move	t7,zero
67010e1c:	316e0020 	andi	t6,t3,0x20
67010e20:	11c00007 	beqz	t6,67010e40 <number_signed+0x88>
67010e24:	00005021 	move	t2,zero
67010e28:	24090010 	li	t1,16
67010e2c:	10c9006e 	beq	a2,t1,67010fe8 <number_signed+0x230>
67010e30:	38d90008 	xori	t9,a2,0x8
67010e34:	2f2a0001 	sltiu	t2,t9,1
67010e38:	00ea3823 	subu	a3,a3,t2
67010e3c:	00005021 	move	t2,zero
67010e40:	14a00041 	bnez	a1,67010f48 <number_signed+0x190>
67010e44:	03a04821 	move	t1,sp
67010e48:	24050030 	li	a1,48
67010e4c:	240a0001 	li	t2,1
67010e50:	a3a50000 	sb	a1,0(sp)
67010e54:	030a482a 	slt	t1,t8,t2
67010e58:	01402021 	move	a0,t2
67010e5c:	0309200a 	movz	a0,t8,t1
67010e60:	31780011 	andi	t8,t3,0x11
67010e64:	17000008 	bnez	t8,67010e88 <number_signed+0xd0>
67010e68:	00e43823 	subu	a3,a3,a0
67010e6c:	18e00006 	blez	a3,67010e88 <number_signed+0xd0>
67010e70:	00000000 	nop
67010e74:	24020020 	li	v0,32
67010e78:	24e7ffff 	addiu	a3,a3,-1
67010e7c:	a1020000 	sb	v0,0(t0)
67010e80:	1ce0fffd 	bgtz	a3,67010e78 <number_signed+0xc0>
67010e84:	25080001 	addiu	t0,t0,1
67010e88:	11e00003 	beqz	t7,67010e98 <number_signed+0xe0>
67010e8c:	00000000 	nop
67010e90:	a10f0000 	sb	t7,0(t0)
67010e94:	25080001 	addiu	t0,t0,1
67010e98:	51c00007 	beqzl	t6,67010eb8 <number_signed+0x100>
67010e9c:	316d0010 	andi	t5,t3,0x10
67010ea0:	240e0008 	li	t6,8
67010ea4:	10ce004c 	beq	a2,t6,67010fd8 <number_signed+0x220>
67010ea8:	240f0010 	li	t7,16
67010eac:	10cf0054 	beq	a2,t7,67011000 <number_signed+0x248>
67010eb0:	24030030 	li	v1,48
67010eb4:	316d0010 	andi	t5,t3,0x10
67010eb8:	15a00008 	bnez	t5,67010edc <number_signed+0x124>
67010ebc:	0144582a 	slt	t3,t2,a0
67010ec0:	10000003 	b	67010ed0 <number_signed+0x118>
67010ec4:	00000000 	nop
67010ec8:	24e7ffff 	addiu	a3,a3,-1
67010ecc:	25080001 	addiu	t0,t0,1
67010ed0:	5ce0fffd 	bgtzl	a3,67010ec8 <number_signed+0x110>
67010ed4:	a10c0000 	sb	t4,0(t0)
67010ed8:	0144582a 	slt	t3,t2,a0
67010edc:	11600007 	beqz	t3,67010efc <number_signed+0x144>
67010ee0:	00000000 	nop
67010ee4:	24030030 	li	v1,48
67010ee8:	2484ffff 	addiu	a0,a0,-1
67010eec:	0144602a 	slt	t4,t2,a0
67010ef0:	a1030000 	sb	v1,0(t0)
67010ef4:	1580fffc 	bnez	t4,67010ee8 <number_signed+0x130>
67010ef8:	25080001 	addiu	t0,t0,1
67010efc:	19400008 	blez	t2,67010f20 <number_signed+0x168>
67010f00:	00000000 	nop
67010f04:	015d1821 	addu	v1,t2,sp
67010f08:	2463ffff 	addiu	v1,v1,-1
67010f0c:	90640000 	lbu	a0,0(v1)
67010f10:	254affff 	addiu	t2,t2,-1
67010f14:	a1040000 	sb	a0,0(t0)
67010f18:	1d40fffb 	bgtz	t2,67010f08 <number_signed+0x150>
67010f1c:	25080001 	addiu	t0,t0,1
67010f20:	18e00005 	blez	a3,67010f38 <number_signed+0x180>
67010f24:	24020020 	li	v0,32
67010f28:	24e7ffff 	addiu	a3,a3,-1
67010f2c:	a1020000 	sb	v0,0(t0)
67010f30:	1ce0fffd 	bgtz	a3,67010f28 <number_signed+0x170>
67010f34:	25080001 	addiu	t0,t0,1
67010f38:	01001821 	move	v1,t0
67010f3c:	00601021 	move	v0,v1
67010f40:	03e00008 	jr	ra
67010f44:	27bd0048 	addiu	sp,sp,72
67010f48:	00a6001a 	div	zero,a1,a2
67010f4c:	00c001f4 	teq	a2,zero,0x7
67010f50:	254a0001 	addiu	t2,t2,1
67010f54:	0000c810 	mfhi	t9
67010f58:	00002012 	mflo	a0
67010f5c:	032d1021 	addu	v0,t9,t5
67010f60:	90430000 	lbu	v1,0(v0)
67010f64:	00002812 	mflo	a1
67010f68:	a1230000 	sb	v1,0(t1)
67010f6c:	1080ffb9 	beqz	a0,67010e54 <number_signed+0x9c>
67010f70:	25290001 	addiu	t1,t1,1
67010f74:	00a6001a 	div	zero,a1,a2
67010f78:	00c001f4 	teq	a2,zero,0x7
67010f7c:	254a0001 	addiu	t2,t2,1
67010f80:	0000c810 	mfhi	t9
67010f84:	00002012 	mflo	a0
67010f88:	032d1021 	addu	v0,t9,t5
67010f8c:	90430000 	lbu	v1,0(v0)
67010f90:	00002812 	mflo	a1
67010f94:	a1230000 	sb	v1,0(t1)
67010f98:	1480ffeb 	bnez	a0,67010f48 <number_signed+0x190>
67010f9c:	25290001 	addiu	t1,t1,1
67010fa0:	1000ffad 	b	67010e58 <number_signed+0xa0>
67010fa4:	030a482a 	slt	t1,t8,t2
67010fa8:	04a00011 	bltz	a1,67010ff0 <number_signed+0x238>
67010fac:	31620004 	andi	v0,t3,0x4
67010fb0:	54400007 	bnezl	v0,67010fd0 <number_signed+0x218>
67010fb4:	24e7ffff 	addiu	a3,a3,-1
67010fb8:	31640008 	andi	a0,t3,0x8
67010fbc:	1080ff98 	beqz	a0,67010e20 <number_signed+0x68>
67010fc0:	316e0020 	andi	t6,t3,0x20
67010fc4:	24e7ffff 	addiu	a3,a3,-1
67010fc8:	1000ff95 	b	67010e20 <number_signed+0x68>
67010fcc:	240f0020 	li	t7,32
67010fd0:	1000ff92 	b	67010e1c <number_signed+0x64>
67010fd4:	240f002b 	li	t7,43
67010fd8:	24060030 	li	a2,48
67010fdc:	a1060000 	sb	a2,0(t0)
67010fe0:	1000ffb4 	b	67010eb4 <number_signed+0xfc>
67010fe4:	25080001 	addiu	t0,t0,1
67010fe8:	1000ff94 	b	67010e3c <number_signed+0x84>
67010fec:	24e7fffe 	addiu	a3,a3,-2
67010ff0:	00052823 	negu	a1,a1
67010ff4:	24e7ffff 	addiu	a3,a3,-1
67010ff8:	1000ff88 	b	67010e1c <number_signed+0x64>
67010ffc:	240f002d 	li	t7,45
67011000:	a1030000 	sb	v1,0(t0)
67011004:	91a50021 	lbu	a1,33(t5)
67011008:	a1050001 	sb	a1,1(t0)
6701100c:	1000ffa9 	b	67010eb4 <number_signed+0xfc>
67011010:	25080002 	addiu	t0,t0,2

67011014 <vsprintf>:
67011014:	27bdff80 	addiu	sp,sp,-128
67011018:	2ca20001 	sltiu	v0,a1,1
6701101c:	afb40070 	sw	s4,112(sp)
67011020:	0080a021 	move	s4,a0
67011024:	2c840001 	sltiu	a0,a0,1
67011028:	00821825 	or	v1,a0,v0
6701102c:	afb50074 	sw	s5,116(sp)
67011030:	afb3006c 	sw	s3,108(sp)
67011034:	afbf0078 	sw	ra,120(sp)
67011038:	afb20068 	sw	s2,104(sp)
6701103c:	afb10064 	sw	s1,100(sp)
67011040:	afb00060 	sw	s0,96(sp)
67011044:	00a04021 	move	t0,a1
67011048:	afa50084 	sw	a1,132(sp)
6701104c:	00c09821 	move	s3,a2
67011050:	0000a821 	move	s5,zero
67011054:	14600013 	bnez	v1,670110a4 <vsprintf+0x90>
67011058:	00001021 	move	v0,zero
6701105c:	91040000 	lbu	a0,0(t0)
67011060:	7c041c20 	seb	v1,a0
67011064:	1060000d 	beqz	v1,6701109c <vsprintf+0x88>
67011068:	02808021 	move	s0,s4
6701106c:	24050025 	li	a1,37
67011070:	10650016 	beq	v1,a1,670110cc <vsprintf+0xb8>
67011074:	00008821 	move	s1,zero
67011078:	a2040000 	sb	a0,0(s0)
6701107c:	8fa80084 	lw	t0,132(sp)
67011080:	26100001 	addiu	s0,s0,1
67011084:	25080001 	addiu	t0,t0,1
67011088:	afa80084 	sw	t0,132(sp)
6701108c:	91040000 	lbu	a0,0(t0)
67011090:	7c041c20 	seb	v1,a0
67011094:	1460fff6 	bnez	v1,67011070 <vsprintf+0x5c>
67011098:	24050025 	li	a1,37
6701109c:	02141023 	subu	v0,s0,s4
670110a0:	a2000000 	sb	zero,0(s0)
670110a4:	8fbf0078 	lw	ra,120(sp)
670110a8:	8fb50074 	lw	s5,116(sp)
670110ac:	8fb40070 	lw	s4,112(sp)
670110b0:	8fb3006c 	lw	s3,108(sp)
670110b4:	8fb20068 	lw	s2,104(sp)
670110b8:	8fb10064 	lw	s1,100(sp)
670110bc:	8fb00060 	lw	s0,96(sp)
670110c0:	03e00008 	jr	ra
670110c4:	27bd0080 	addiu	sp,sp,128
670110c8:	36310001 	ori	s1,s1,0x1
670110cc:	25080001 	addiu	t0,t0,1
670110d0:	afa80084 	sw	t0,132(sp)
670110d4:	91070000 	lbu	a3,0(t0)
670110d8:	7c072420 	seb	a0,a3
670110dc:	388d002d 	xori	t5,a0,0x2d
670110e0:	388c002b 	xori	t4,a0,0x2b
670110e4:	2daa0001 	sltiu	t2,t5,1
670110e8:	2d8b0001 	sltiu	t3,t4,1
670110ec:	014b4825 	or	t1,t2,t3
670110f0:	15200008 	bnez	t1,67011114 <vsprintf+0x100>
670110f4:	01003021 	move	a2,t0
670110f8:	240e0023 	li	t6,35
670110fc:	108e0005 	beq	a0,t6,67011114 <vsprintf+0x100>
67011100:	240f0030 	li	t7,48
67011104:	108f0003 	beq	a0,t7,67011114 <vsprintf+0x100>
67011108:	24120020 	li	s2,32
6701110c:	14920015 	bne	a0,s2,67011164 <vsprintf+0x150>
67011110:	24eaffd0 	addiu	t2,a3,-48
67011114:	80c70000 	lb	a3,0(a2)
67011118:	24e2ffe0 	addiu	v0,a3,-32
6701111c:	2c460011 	sltiu	a2,v0,17
67011120:	50c0ffeb 	beqzl	a2,670110d0 <vsprintf+0xbc>
67011124:	25080001 	addiu	t0,t0,1
67011128:	3c046701 	lui	a0,0x6701
6701112c:	0002f880 	sll	ra,v0,0x2
67011130:	248329b4 	addiu	v1,a0,10676
67011134:	03e3c821 	addu	t9,ra,v1
67011138:	8f380000 	lw	t8,0(t9)
6701113c:	03000008 	jr	t8
67011140:	00000000 	nop
67011144:	1000ffe1 	b	670110cc <vsprintf+0xb8>
67011148:	36310010 	ori	s1,s1,0x10
6701114c:	1000ffdf 	b	670110cc <vsprintf+0xb8>
67011150:	36310004 	ori	s1,s1,0x4
67011154:	1000ffdd 	b	670110cc <vsprintf+0xb8>
67011158:	36310020 	ori	s1,s1,0x20
6701115c:	1000ffdb 	b	670110cc <vsprintf+0xb8>
67011160:	36310008 	ori	s1,s1,0x8
67011164:	314900ff 	andi	t1,t2,0xff
67011168:	2d22000a 	sltiu	v0,t1,10
6701116c:	14400030 	bnez	v0,67011230 <vsprintf+0x21c>
67011170:	2412ffff 	li	s2,-1
67011174:	240b002a 	li	t3,42
67011178:	508b004b 	beql	a0,t3,670112a8 <vsprintf+0x294>
6701117c:	26730004 	addiu	s3,s3,4
67011180:	91050000 	lbu	a1,0(t0)
67011184:	240d002e 	li	t5,46
67011188:	7c057420 	seb	t6,a1
6701118c:	11cd0031 	beq	t6,t5,67011254 <vsprintf+0x240>
67011190:	240cffff 	li	t4,-1
67011194:	7c052420 	seb	a0,a1
67011198:	38830068 	xori	v1,a0,0x68
6701119c:	3889006c 	xori	t1,a0,0x6c
670111a0:	2c7f0001 	sltiu	ra,v1,1
670111a4:	2d220001 	sltiu	v0,t1,1
670111a8:	03e2c825 	or	t9,ra,v0
670111ac:	17200010 	bnez	t9,670111f0 <vsprintf+0x1dc>
670111b0:	2407ffff 	li	a3,-1
670111b4:	240a0071 	li	t2,113
670111b8:	108a000d 	beq	a0,t2,670111f0 <vsprintf+0x1dc>
670111bc:	2482ffdb 	addiu	v0,a0,-37
670111c0:	2c450054 	sltiu	a1,v0,84
670111c4:	14a00013 	bnez	a1,67011214 <vsprintf+0x200>
670111c8:	2406000a 	li	a2,10
670111cc:	240a0025 	li	t2,37
670111d0:	a20a0000 	sb	t2,0(s0)
670111d4:	8fa30084 	lw	v1,132(sp)
670111d8:	26100001 	addiu	s0,s0,1
670111dc:	90640000 	lbu	a0,0(v1)
670111e0:	1080ffa8 	beqz	a0,67011084 <vsprintf+0x70>
670111e4:	2468ffff 	addiu	t0,v1,-1
670111e8:	1000ffa4 	b	6701107c <vsprintf+0x68>
670111ec:	a2040000 	sb	a0,0(s0)
670111f0:	25080001 	addiu	t0,t0,1
670111f4:	afa80084 	sw	t0,132(sp)
670111f8:	91050000 	lbu	a1,0(t0)
670111fc:	00803821 	move	a3,a0
67011200:	7c052420 	seb	a0,a1
67011204:	2482ffdb 	addiu	v0,a0,-37
67011208:	2c450054 	sltiu	a1,v0,84
6701120c:	10a0ffef 	beqz	a1,670111cc <vsprintf+0x1b8>
67011210:	2406000a 	li	a2,10
67011214:	3c186701 	lui	t8,0x6701
67011218:	00027080 	sll	t6,v0,0x2
6701121c:	270f29f8 	addiu	t7,t8,10744
67011220:	01cf6821 	addu	t5,t6,t7
67011224:	8dab0000 	lw	t3,0(t5)
67011228:	01600008 	jr	t3
6701122c:	00000000 	nop
67011230:	0dc04355 	jal	67010d54 <skip_atoi>
67011234:	27a40084 	addiu	a0,sp,132
67011238:	8fa80084 	lw	t0,132(sp)
6701123c:	240d002e 	li	t5,46
67011240:	91050000 	lbu	a1,0(t0)
67011244:	00409021 	move	s2,v0
67011248:	7c057420 	seb	t6,a1
6701124c:	15cdffd1 	bne	t6,t5,67011194 <vsprintf+0x180>
67011250:	240cffff 	li	t4,-1
67011254:	25080001 	addiu	t0,t0,1
67011258:	afa80084 	sw	t0,132(sp)
6701125c:	91030000 	lbu	v1,0(t0)
67011260:	2466ffd0 	addiu	a2,v1,-48
67011264:	30cf00ff 	andi	t7,a2,0xff
67011268:	2dec000a 	sltiu	t4,t7,10
6701126c:	15800015 	bnez	t4,670112c4 <vsprintf+0x2b0>
67011270:	7c03c420 	seb	t8,v1
67011274:	2407002a 	li	a3,42
67011278:	53070004 	beql	t8,a3,6701128c <vsprintf+0x278>
6701127c:	26730004 	addiu	s3,s3,4
67011280:	91050000 	lbu	a1,0(t0)
67011284:	1000ffc3 	b	67011194 <vsprintf+0x180>
67011288:	00006021 	move	t4,zero
6701128c:	25080001 	addiu	t0,t0,1
67011290:	8e6cfffc 	lw	t4,-4(s3)
67011294:	afa80084 	sw	t0,132(sp)
67011298:	0580fffa 	bltz	t4,67011284 <vsprintf+0x270>
6701129c:	91050000 	lbu	a1,0(t0)
670112a0:	1000ffbd 	b	67011198 <vsprintf+0x184>
670112a4:	7c052420 	seb	a0,a1
670112a8:	8e72fffc 	lw	s2,-4(s3)
670112ac:	25080001 	addiu	t0,t0,1
670112b0:	0641ffb3 	bgez	s2,67011180 <vsprintf+0x16c>
670112b4:	afa80084 	sw	t0,132(sp)
670112b8:	00129023 	negu	s2,s2
670112bc:	1000ffb0 	b	67011180 <vsprintf+0x16c>
670112c0:	36310010 	ori	s1,s1,0x10
670112c4:	0dc04355 	jal	67010d54 <skip_atoi>
670112c8:	27a40084 	addiu	a0,sp,132
670112cc:	8fa80084 	lw	t0,132(sp)
670112d0:	1000fff1 	b	67011298 <vsprintf+0x284>
670112d4:	00406021 	move	t4,v0
670112d8:	36310040 	ori	s1,s1,0x40
670112dc:	24060010 	li	a2,16
670112e0:	2405006c 	li	a1,108
670112e4:	10e50003 	beq	a3,a1,670112f4 <vsprintf+0x2e0>
670112e8:	24040068 	li	a0,104
670112ec:	10e400fb 	beq	a3,a0,670116dc <vsprintf+0x6c8>
670112f0:	32220002 	andi	v0,s1,0x2
670112f4:	32220002 	andi	v0,s1,0x2
670112f8:	104000f6 	beqz	v0,670116d4 <vsprintf+0x6c0>
670112fc:	26730004 	addiu	s3,s3,4
67011300:	8e65fffc 	lw	a1,-4(s3)
67011304:	144000f9 	bnez	v0,670116ec <vsprintf+0x6d8>
67011308:	02002021 	move	a0,s0
6701130c:	02002821 	move	a1,s0
67011310:	322e0040 	andi	t6,s1,0x40
67011314:	3c106701 	lui	s0,0x6701
67011318:	260d47f0 	addiu	t5,s0,18416
6701131c:	02205821 	move	t3,s1
67011320:	02403821 	move	a3,s2
67011324:	02a05021 	move	t2,s5
67011328:	11c00003 	beqz	t6,67011338 <vsprintf+0x324>
6701132c:	01808021 	move	s0,t4
67011330:	3c0f6701 	lui	t7,0x6701
67011334:	25ed4818 	addiu	t5,t7,18456
67011338:	31780010 	andi	t8,t3,0x10
6701133c:	13000003 	beqz	t8,6701134c <vsprintf+0x338>
67011340:	24dffffe 	addiu	ra,a2,-2
67011344:	2411fffe 	li	s1,-2
67011348:	01715824 	and	t3,t3,s1
6701134c:	2ff90023 	sltiu	t9,ra,35
67011350:	13200057 	beqz	t9,670114b0 <vsprintf+0x49c>
67011354:	00002021 	move	a0,zero
67011358:	31620001 	andi	v0,t3,0x1
6701135c:	240e0030 	li	t6,48
67011360:	24120020 	li	s2,32
67011364:	31680002 	andi	t0,t3,0x2
67011368:	0242700a 	movz	t6,s2,v0
6701136c:	11000006 	beqz	t0,67011388 <vsprintf+0x374>
67011370:	00008821 	move	s1,zero
67011374:	31690004 	andi	t1,t3,0x4
67011378:	112000e4 	beqz	t1,6701170c <vsprintf+0x6f8>
6701137c:	31630008 	andi	v1,t3,0x8
67011380:	24e7ffff 	addiu	a3,a3,-1
67011384:	2411002b 	li	s1,43
67011388:	316f0020 	andi	t7,t3,0x20
6701138c:	11e00007 	beqz	t7,670113ac <vsprintf+0x398>
67011390:	00004821 	move	t1,zero
67011394:	24040010 	li	a0,16
67011398:	10c400e1 	beq	a2,a0,67011720 <vsprintf+0x70c>
6701139c:	38d90008 	xori	t9,a2,0x8
670113a0:	2f380001 	sltiu	t8,t9,1
670113a4:	00f83823 	subu	a3,a3,t8
670113a8:	00004821 	move	t1,zero
670113ac:	16a00044 	bnez	s5,670114c0 <vsprintf+0x4ac>
670113b0:	27a80018 	addiu	t0,sp,24
670113b4:	240a0030 	li	t2,48
670113b8:	24090001 	li	t1,1
670113bc:	a3aa0018 	sb	t2,24(sp)
670113c0:	0189402a 	slt	t0,t4,t1
670113c4:	01202021 	move	a0,t1
670113c8:	0208200a 	movz	a0,s0,t0
670113cc:	316c0011 	andi	t4,t3,0x11
670113d0:	15800008 	bnez	t4,670113f4 <vsprintf+0x3e0>
670113d4:	00e43823 	subu	a3,a3,a0
670113d8:	18e00006 	blez	a3,670113f4 <vsprintf+0x3e0>
670113dc:	00000000 	nop
670113e0:	24020020 	li	v0,32
670113e4:	24e7ffff 	addiu	a3,a3,-1
670113e8:	a0a20000 	sb	v0,0(a1)
670113ec:	1ce0fffd 	bgtz	a3,670113e4 <vsprintf+0x3d0>
670113f0:	24a50001 	addiu	a1,a1,1
670113f4:	12200003 	beqz	s1,67011404 <vsprintf+0x3f0>
670113f8:	00000000 	nop
670113fc:	a0b10000 	sb	s1,0(a1)
67011400:	24a50001 	addiu	a1,a1,1
67011404:	11e00007 	beqz	t7,67011424 <vsprintf+0x410>
67011408:	31780010 	andi	t8,t3,0x10
6701140c:	24100008 	li	s0,8
67011410:	10d000c5 	beq	a2,s0,67011728 <vsprintf+0x714>
67011414:	240f0010 	li	t7,16
67011418:	10cf00c9 	beq	a2,t7,67011740 <vsprintf+0x72c>
6701141c:	24110030 	li	s1,48
67011420:	31780010 	andi	t8,t3,0x10
67011424:	17000008 	bnez	t8,67011448 <vsprintf+0x434>
67011428:	0124582a 	slt	t3,t1,a0
6701142c:	10000003 	b	6701143c <vsprintf+0x428>
67011430:	00000000 	nop
67011434:	24e7ffff 	addiu	a3,a3,-1
67011438:	24a50001 	addiu	a1,a1,1
6701143c:	5ce0fffd 	bgtzl	a3,67011434 <vsprintf+0x420>
67011440:	a0ae0000 	sb	t6,0(a1)
67011444:	0124582a 	slt	t3,t1,a0
67011448:	11600007 	beqz	t3,67011468 <vsprintf+0x454>
6701144c:	00000000 	nop
67011450:	24030030 	li	v1,48
67011454:	2484ffff 	addiu	a0,a0,-1
67011458:	0124702a 	slt	t6,t1,a0
6701145c:	a0a30000 	sb	v1,0(a1)
67011460:	15c0fffc 	bnez	t6,67011454 <vsprintf+0x440>
67011464:	24a50001 	addiu	a1,a1,1
67011468:	19200008 	blez	t1,6701148c <vsprintf+0x478>
6701146c:	27a40018 	addiu	a0,sp,24
67011470:	01241821 	addu	v1,t1,a0
67011474:	2463ffff 	addiu	v1,v1,-1
67011478:	90790000 	lbu	t9,0(v1)
6701147c:	2529ffff 	addiu	t1,t1,-1
67011480:	a0b90000 	sb	t9,0(a1)
67011484:	1d20fffb 	bgtz	t1,67011474 <vsprintf+0x460>
67011488:	24a50001 	addiu	a1,a1,1
6701148c:	18e00007 	blez	a3,670114ac <vsprintf+0x498>
67011490:	8fa80084 	lw	t0,132(sp)
67011494:	24020020 	li	v0,32
67011498:	24e7ffff 	addiu	a3,a3,-1
6701149c:	a0a20000 	sb	v0,0(a1)
670114a0:	1ce0fffd 	bgtz	a3,67011498 <vsprintf+0x484>
670114a4:	24a50001 	addiu	a1,a1,1
670114a8:	8fa80084 	lw	t0,132(sp)
670114ac:	00a02021 	move	a0,a1
670114b0:	25080001 	addiu	t0,t0,1
670114b4:	00808021 	move	s0,a0
670114b8:	1000fef4 	b	6701108c <vsprintf+0x78>
670114bc:	afa80084 	sw	t0,132(sp)
670114c0:	0146001b 	divu	zero,t2,a2
670114c4:	00c001f4 	teq	a2,zero,0x7
670114c8:	25290001 	addiu	t1,t1,1
670114cc:	00001810 	mfhi	v1
670114d0:	0000f812 	mflo	ra
670114d4:	006d1021 	addu	v0,v1,t5
670114d8:	90520000 	lbu	s2,0(v0)
670114dc:	00005012 	mflo	t2
670114e0:	a1120000 	sb	s2,0(t0)
670114e4:	13e0ffb6 	beqz	ra,670113c0 <vsprintf+0x3ac>
670114e8:	25080001 	addiu	t0,t0,1
670114ec:	0146001b 	divu	zero,t2,a2
670114f0:	00c001f4 	teq	a2,zero,0x7
670114f4:	25290001 	addiu	t1,t1,1
670114f8:	00001810 	mfhi	v1
670114fc:	0000f812 	mflo	ra
67011500:	006d1021 	addu	v0,v1,t5
67011504:	90520000 	lbu	s2,0(v0)
67011508:	00005012 	mflo	t2
6701150c:	a1120000 	sb	s2,0(t0)
67011510:	17e0ffeb 	bnez	ra,670114c0 <vsprintf+0x4ac>
67011514:	25080001 	addiu	t0,t0,1
67011518:	1000ffaa 	b	670113c4 <vsprintf+0x3b0>
6701151c:	0189402a 	slt	t0,t4,t1
67011520:	26730004 	addiu	s3,s3,4
67011524:	8e64fffc 	lw	a0,-4(s3)
67011528:	10800083 	beqz	a0,67011738 <vsprintf+0x724>
6701152c:	3c066701 	lui	a2,0x6701
67011530:	01802821 	move	a1,t4
67011534:	1180000a 	beqz	t4,67011560 <vsprintf+0x54c>
67011538:	00801821 	move	v1,a0
6701153c:	80820000 	lb	v0,0(a0)
67011540:	10400008 	beqz	v0,67011564 <vsprintf+0x550>
67011544:	00643023 	subu	a2,v1,a0
67011548:	24a5ffff 	addiu	a1,a1,-1
6701154c:	10a00004 	beqz	a1,67011560 <vsprintf+0x54c>
67011550:	24630001 	addiu	v1,v1,1
67011554:	80620000 	lb	v0,0(v1)
67011558:	1440fffc 	bnez	v0,6701154c <vsprintf+0x538>
6701155c:	24a5ffff 	addiu	a1,a1,-1
67011560:	00643023 	subu	a2,v1,a0
67011564:	322c0010 	andi	t4,s1,0x10
67011568:	15800009 	bnez	t4,67011590 <vsprintf+0x57c>
6701156c:	00d2282a 	slt	a1,a2,s2
67011570:	10a00007 	beqz	a1,67011590 <vsprintf+0x57c>
67011574:	00000000 	nop
67011578:	24020020 	li	v0,32
6701157c:	2652ffff 	addiu	s2,s2,-1
67011580:	00d2282a 	slt	a1,a2,s2
67011584:	a2020000 	sb	v0,0(s0)
67011588:	14a0fffc 	bnez	a1,6701157c <vsprintf+0x568>
6701158c:	26100001 	addiu	s0,s0,1
67011590:	18c00007 	blez	a2,670115b0 <vsprintf+0x59c>
67011594:	00c01821 	move	v1,a2
67011598:	90870000 	lbu	a3,0(a0)
6701159c:	2463ffff 	addiu	v1,v1,-1
670115a0:	a2070000 	sb	a3,0(s0)
670115a4:	24840001 	addiu	a0,a0,1
670115a8:	1460fffb 	bnez	v1,67011598 <vsprintf+0x584>
670115ac:	26100001 	addiu	s0,s0,1
670115b0:	10a00006 	beqz	a1,670115cc <vsprintf+0x5b8>
670115b4:	24030020 	li	v1,32
670115b8:	2652ffff 	addiu	s2,s2,-1
670115bc:	00d2c82a 	slt	t9,a2,s2
670115c0:	a2030000 	sb	v1,0(s0)
670115c4:	1720fffc 	bnez	t9,670115b8 <vsprintf+0x5a4>
670115c8:	26100001 	addiu	s0,s0,1
670115cc:	8fa80084 	lw	t0,132(sp)
670115d0:	25080001 	addiu	t0,t0,1
670115d4:	1000fead 	b	6701108c <vsprintf+0x78>
670115d8:	afa80084 	sw	t0,132(sp)
670115dc:	241fffff 	li	ra,-1
670115e0:	125f0035 	beq	s2,ra,670116b8 <vsprintf+0x6a4>
670115e4:	26730004 	addiu	s3,s3,4
670115e8:	8e65fffc 	lw	a1,-4(s3)
670115ec:	02002021 	move	a0,s0
670115f0:	02403821 	move	a3,s2
670115f4:	24060010 	li	a2,16
670115f8:	afac0010 	sw	t4,16(sp)
670115fc:	0dc0436e 	jal	67010db8 <number_signed>
67011600:	afb10014 	sw	s1,20(sp)
67011604:	00408021 	move	s0,v0
67011608:	1000fff1 	b	670115d0 <vsprintf+0x5bc>
6701160c:	8fa80084 	lw	t0,132(sp)
67011610:	1000ff33 	b	670112e0 <vsprintf+0x2cc>
67011614:	24060008 	li	a2,8
67011618:	26730004 	addiu	s3,s3,4
6701161c:	8e72fffc 	lw	s2,-4(s3)
67011620:	02141023 	subu	v0,s0,s4
67011624:	25080001 	addiu	t0,t0,1
67011628:	ae420000 	sw	v0,0(s2)
6701162c:	1000fe97 	b	6701108c <vsprintf+0x78>
67011630:	afa80084 	sw	t0,132(sp)
67011634:	1000ff2a 	b	670112e0 <vsprintf+0x2cc>
67011638:	36310080 	ori	s1,s1,0x80
6701163c:	1000ff28 	b	670112e0 <vsprintf+0x2cc>
67011640:	36310002 	ori	s1,s1,0x2
67011644:	32280010 	andi	t0,s1,0x10
67011648:	5500000a 	bnezl	t0,67011674 <vsprintf+0x660>
6701164c:	26730004 	addiu	s3,s3,4
67011650:	2652ffff 	addiu	s2,s2,-1
67011654:	5a400007 	blezl	s2,67011674 <vsprintf+0x660>
67011658:	26730004 	addiu	s3,s3,4
6701165c:	24020020 	li	v0,32
67011660:	2652ffff 	addiu	s2,s2,-1
67011664:	a2020000 	sb	v0,0(s0)
67011668:	1e40fffd 	bgtz	s2,67011660 <vsprintf+0x64c>
6701166c:	26100001 	addiu	s0,s0,1
67011670:	26730004 	addiu	s3,s3,4
67011674:	8e71fffc 	lw	s1,-4(s3)
67011678:	2647ffff 	addiu	a3,s2,-1
6701167c:	a2110000 	sb	s1,0(s0)
67011680:	18e0ffd2 	blez	a3,670115cc <vsprintf+0x5b8>
67011684:	26100001 	addiu	s0,s0,1
67011688:	24020020 	li	v0,32
6701168c:	24e7ffff 	addiu	a3,a3,-1
67011690:	a2020000 	sb	v0,0(s0)
67011694:	1ce0fffd 	bgtz	a3,6701168c <vsprintf+0x678>
67011698:	26100001 	addiu	s0,s0,1
6701169c:	1000ffcc 	b	670115d0 <vsprintf+0x5bc>
670116a0:	8fa80084 	lw	t0,132(sp)
670116a4:	24090025 	li	t1,37
670116a8:	a2090000 	sb	t1,0(s0)
670116ac:	8fa80084 	lw	t0,132(sp)
670116b0:	1000fe74 	b	67011084 <vsprintf+0x70>
670116b4:	26100001 	addiu	s0,s0,1
670116b8:	24120008 	li	s2,8
670116bc:	8e65fffc 	lw	a1,-4(s3)
670116c0:	36310001 	ori	s1,s1,0x1
670116c4:	02002021 	move	a0,s0
670116c8:	02403821 	move	a3,s2
670116cc:	1000ffca 	b	670115f8 <vsprintf+0x5e4>
670116d0:	24060010 	li	a2,16
670116d4:	1000ff0d 	b	6701130c <vsprintf+0x2f8>
670116d8:	8e75fffc 	lw	s5,-4(s3)
670116dc:	10400009 	beqz	v0,67011704 <vsprintf+0x6f0>
670116e0:	26730004 	addiu	s3,s3,4
670116e4:	1000ff07 	b	67011304 <vsprintf+0x2f0>
670116e8:	8665fffc 	lh	a1,-4(s3)
670116ec:	02403821 	move	a3,s2
670116f0:	afac0010 	sw	t4,16(sp)
670116f4:	0dc0436e 	jal	67010db8 <number_signed>
670116f8:	afb10014 	sw	s1,20(sp)
670116fc:	1000ffc2 	b	67011608 <vsprintf+0x5f4>
67011700:	00408021 	move	s0,v0
67011704:	1000ff01 	b	6701130c <vsprintf+0x2f8>
67011708:	9675fffc 	lhu	s5,-4(s3)
6701170c:	1060ff1f 	beqz	v1,6701138c <vsprintf+0x378>
67011710:	316f0020 	andi	t7,t3,0x20
67011714:	24e7ffff 	addiu	a3,a3,-1
67011718:	1000ff1c 	b	6701138c <vsprintf+0x378>
6701171c:	24110020 	li	s1,32
67011720:	1000ff21 	b	670113a8 <vsprintf+0x394>
67011724:	24e7fffe 	addiu	a3,a3,-2
67011728:	240d0030 	li	t5,48
6701172c:	a0ad0000 	sb	t5,0(a1)
67011730:	1000ff3b 	b	67011420 <vsprintf+0x40c>
67011734:	24a50001 	addiu	a1,a1,1
67011738:	1000ff7d 	b	67011530 <vsprintf+0x51c>
6701173c:	24c44840 	addiu	a0,a2,18496
67011740:	a0b10000 	sb	s1,0(a1)
67011744:	91a60021 	lbu	a2,33(t5)
67011748:	a0a60001 	sb	a2,1(a1)
6701174c:	1000ff34 	b	67011420 <vsprintf+0x40c>
67011750:	24a50002 	addiu	a1,a1,2

67011754 <strcasecmp>:
67011754:	10850018 	beq	a0,a1,670117b8 <strcasecmp+0x64>
67011758:	00001021 	move	v0,zero
6701175c:	90860000 	lbu	a2,0(a0)
67011760:	24840001 	addiu	a0,a0,1
67011764:	24c8ffbf 	addiu	t0,a2,-65
67011768:	310700ff 	andi	a3,t0,0xff
6701176c:	2ce2001a 	sltiu	v0,a3,26
67011770:	24c30020 	addiu	v1,a2,32
67011774:	14400002 	bnez	v0,67011780 <strcasecmp+0x2c>
67011778:	306700ff 	andi	a3,v1,0xff
6701177c:	30c700ff 	andi	a3,a2,0xff
67011780:	90a60000 	lbu	a2,0(a1)
67011784:	24a50001 	addiu	a1,a1,1
67011788:	24ccffbf 	addiu	t4,a2,-65
6701178c:	318b00ff 	andi	t3,t4,0xff
67011790:	24ca0020 	addiu	t2,a2,32
67011794:	2d69001a 	sltiu	t1,t3,26
67011798:	15200002 	bnez	t1,670117a4 <strcasecmp+0x50>
6701179c:	314300ff 	andi	v1,t2,0xff
670117a0:	30c300ff 	andi	v1,a2,0xff
670117a4:	10e00004 	beqz	a3,670117b8 <strcasecmp+0x64>
670117a8:	00e31023 	subu	v0,a3,v1
670117ac:	50e3ffec 	beql	a3,v1,67011760 <strcasecmp+0xc>
670117b0:	90860000 	lbu	a2,0(a0)
670117b4:	00e31023 	subu	v0,a3,v1
670117b8:	03e00008 	jr	ra
670117bc:	00000000 	nop

670117c0 <strncasecmp>:
670117c0:	00854026 	xor	t0,a0,a1
670117c4:	2cc30001 	sltiu	v1,a2,1
670117c8:	2d070001 	sltiu	a3,t0,1
670117cc:	00e31025 	or	v0,a3,v1
670117d0:	1440001d 	bnez	v0,67011848 <strncasecmp+0x88>
670117d4:	00001821 	move	v1,zero
670117d8:	90870000 	lbu	a3,0(a0)
670117dc:	24c6ffff 	addiu	a2,a2,-1
670117e0:	24ecffbf 	addiu	t4,a3,-65
670117e4:	318b00ff 	andi	t3,t4,0xff
670117e8:	24ea0020 	addiu	t2,a3,32
670117ec:	2d69001a 	sltiu	t1,t3,26
670117f0:	15200002 	bnez	t1,670117fc <strncasecmp+0x3c>
670117f4:	314800ff 	andi	t0,t2,0xff
670117f8:	30e800ff 	andi	t0,a3,0xff
670117fc:	90a70000 	lbu	a3,0(a1)
67011800:	2d090001 	sltiu	t1,t0,1
67011804:	24f8ffbf 	addiu	t8,a3,-65
67011808:	330f00ff 	andi	t7,t8,0xff
6701180c:	24ee0020 	addiu	t6,a3,32
67011810:	2ded001a 	sltiu	t5,t7,26
67011814:	24840001 	addiu	a0,a0,1
67011818:	24a50001 	addiu	a1,a1,1
6701181c:	15a00002 	bnez	t5,67011828 <strncasecmp+0x68>
67011820:	31c300ff 	andi	v1,t6,0xff
67011824:	30e300ff 	andi	v1,a3,0xff
67011828:	01033826 	xor	a3,t0,v1
6701182c:	0007102b 	sltu	v0,zero,a3
67011830:	0122c825 	or	t9,t1,v0
67011834:	57200004 	bnezl	t9,67011848 <strncasecmp+0x88>
67011838:	01031823 	subu	v1,t0,v1
6701183c:	54c0ffe7 	bnezl	a2,670117dc <strncasecmp+0x1c>
67011840:	90870000 	lbu	a3,0(a0)
67011844:	01031823 	subu	v1,t0,v1
67011848:	03e00008 	jr	ra
6701184c:	00601021 	move	v0,v1

67011850 <strcmp>:
67011850:	90820000 	lbu	v0,0(a0)
67011854:	90a30000 	lbu	v1,0(a1)
67011858:	24840001 	addiu	a0,a0,1
6701185c:	10400005 	beqz	v0,67011874 <strcmp+0x24>
67011860:	24a50001 	addiu	a1,a1,1
67011864:	5043fffb 	beql	v0,v1,67011854 <strcmp+0x4>
67011868:	90820000 	lbu	v0,0(a0)
6701186c:	03e00008 	jr	ra
67011870:	00431023 	subu	v0,v0,v1
67011874:	03e00008 	jr	ra
67011878:	00031023 	negu	v0,v1

6701187c <strcpy>:
6701187c:	90a20000 	lbu	v0,0(a1)
67011880:	00801821 	move	v1,a0
67011884:	10000004 	b	67011898 <strcpy+0x1c>
67011888:	a0820000 	sb	v0,0(a0)
6701188c:	90a20000 	lbu	v0,0(a1)
67011890:	24840001 	addiu	a0,a0,1
67011894:	a0820000 	sb	v0,0(a0)
67011898:	5440fffc 	bnezl	v0,6701188c <strcpy+0x10>
6701189c:	24a50001 	addiu	a1,a1,1
670118a0:	03e00008 	jr	ra
670118a4:	00601021 	move	v0,v1

670118a8 <strlen>:
670118a8:	80820000 	lb	v0,0(a0)
670118ac:	10000002 	b	670118b8 <strlen+0x10>
670118b0:	00801821 	move	v1,a0
670118b4:	80620000 	lb	v0,0(v1)
670118b8:	5440fffe 	bnezl	v0,670118b4 <strlen+0xc>
670118bc:	24630001 	addiu	v1,v1,1
670118c0:	03e00008 	jr	ra
670118c4:	00641023 	subu	v0,v1,a0

670118c8 <strncpy>:
670118c8:	10c00008 	beqz	a2,670118ec <strncpy+0x24>
670118cc:	00801821 	move	v1,a0
670118d0:	90a20000 	lbu	v0,0(a1)
670118d4:	24a50001 	addiu	a1,a1,1
670118d8:	10400006 	beqz	v0,670118f4 <strncpy+0x2c>
670118dc:	a0820000 	sb	v0,0(a0)
670118e0:	24c6ffff 	addiu	a2,a2,-1
670118e4:	14c0fffa 	bnez	a2,670118d0 <strncpy+0x8>
670118e8:	24840001 	addiu	a0,a0,1
670118ec:	03e00008 	jr	ra
670118f0:	00601021 	move	v0,v1
670118f4:	10c0fffd 	beqz	a2,670118ec <strncpy+0x24>
670118f8:	00000000 	nop
670118fc:	10000003 	b	6701190c <strncpy+0x44>
67011900:	24c6ffff 	addiu	a2,a2,-1
67011904:	24c6ffff 	addiu	a2,a2,-1
67011908:	a0800000 	sb	zero,0(a0)
6701190c:	14c0fffd 	bnez	a2,67011904 <strncpy+0x3c>
67011910:	24840001 	addiu	a0,a0,1
67011914:	03e00008 	jr	ra
67011918:	00601021 	move	v0,v1

6701191c <strrchr>:
6701191c:	27bdffe0 	addiu	sp,sp,-32
67011920:	afb10014 	sw	s1,20(sp)
67011924:	afb00010 	sw	s0,16(sp)
67011928:	afbf0018 	sw	ra,24(sp)
6701192c:	00a08021 	move	s0,a1
67011930:	0dc0462a 	jal	670118a8 <strlen>
67011934:	00808821 	move	s1,a0
67011938:	00511821 	addu	v1,v0,s1
6701193c:	7c108420 	seb	s0,s0
67011940:	80620000 	lb	v0,0(v1)
67011944:	1050000b 	beq	v0,s0,67011974 <strrchr+0x58>
67011948:	8fbf0018 	lw	ra,24(sp)
6701194c:	2463ffff 	addiu	v1,v1,-1
67011950:	0071202b 	sltu	a0,v1,s1
67011954:	5080fffb 	beqzl	a0,67011944 <strrchr+0x28>
67011958:	80620000 	lb	v0,0(v1)
6701195c:	8fbf0018 	lw	ra,24(sp)
67011960:	8fb10014 	lw	s1,20(sp)
67011964:	8fb00010 	lw	s0,16(sp)
67011968:	00001021 	move	v0,zero
6701196c:	03e00008 	jr	ra
67011970:	27bd0020 	addiu	sp,sp,32
67011974:	8fb10014 	lw	s1,20(sp)
67011978:	8fb00010 	lw	s0,16(sp)
6701197c:	00601021 	move	v0,v1
67011980:	03e00008 	jr	ra
67011984:	27bd0020 	addiu	sp,sp,32

67011988 <strstr>:
67011988:	27bdffd8 	addiu	sp,sp,-40
6701198c:	afb3001c 	sw	s3,28(sp)
67011990:	afb20018 	sw	s2,24(sp)
67011994:	afb10014 	sw	s1,20(sp)
67011998:	afbf0020 	sw	ra,32(sp)
6701199c:	00808821 	move	s1,a0
670119a0:	afb00010 	sw	s0,16(sp)
670119a4:	00a02021 	move	a0,a1
670119a8:	0dc0462a 	jal	670118a8 <strlen>
670119ac:	00a09821 	move	s3,a1
670119b0:	00409021 	move	s2,v0
670119b4:	12400011 	beqz	s2,670119fc <strstr+0x74>
670119b8:	02201021 	move	v0,s1
670119bc:	0dc0462a 	jal	670118a8 <strlen>
670119c0:	02202021 	move	a0,s1
670119c4:	00408021 	move	s0,v0
670119c8:	0052102a 	slt	v0,v0,s2
670119cc:	1440000b 	bnez	v0,670119fc <strstr+0x74>
670119d0:	00001021 	move	v0,zero
670119d4:	02202021 	move	a0,s1
670119d8:	02602821 	move	a1,s3
670119dc:	02403021 	move	a2,s2
670119e0:	0dc04790 	jal	67011e40 <memcmp>
670119e4:	2610ffff 	addiu	s0,s0,-1
670119e8:	1040000b 	beqz	v0,67011a18 <strstr+0x90>
670119ec:	0212182a 	slt	v1,s0,s2
670119f0:	1060fff8 	beqz	v1,670119d4 <strstr+0x4c>
670119f4:	26310001 	addiu	s1,s1,1
670119f8:	00001021 	move	v0,zero
670119fc:	8fbf0020 	lw	ra,32(sp)
67011a00:	8fb3001c 	lw	s3,28(sp)
67011a04:	8fb20018 	lw	s2,24(sp)
67011a08:	8fb10014 	lw	s1,20(sp)
67011a0c:	8fb00010 	lw	s0,16(sp)
67011a10:	03e00008 	jr	ra
67011a14:	27bd0028 	addiu	sp,sp,40
67011a18:	02201021 	move	v0,s1
67011a1c:	8fbf0020 	lw	ra,32(sp)
67011a20:	8fb3001c 	lw	s3,28(sp)
67011a24:	8fb20018 	lw	s2,24(sp)
67011a28:	8fb10014 	lw	s1,20(sp)
67011a2c:	8fb00010 	lw	s0,16(sp)
67011a30:	03e00008 	jr	ra
67011a34:	27bd0028 	addiu	sp,sp,40

67011a38 <atoi>:
67011a38:	00803021 	move	a2,a0
67011a3c:	90840000 	lbu	a0,0(a0)
67011a40:	00004021 	move	t0,zero
67011a44:	248afff7 	addiu	t2,a0,-9
67011a48:	7c042c20 	seb	a1,a0
67011a4c:	38a70020 	xori	a3,a1,0x20
67011a50:	314900ff 	andi	t1,t2,0xff
67011a54:	2ce30001 	sltiu	v1,a3,1
67011a58:	2d220005 	sltiu	v0,t1,5
67011a5c:	00431025 	or	v0,v0,v1
67011a60:	10000009 	b	67011a88 <atoi+0x50>
67011a64:	00003821 	move	a3,zero
67011a68:	90c40000 	lbu	a0,0(a2)
67011a6c:	248ffff7 	addiu	t7,a0,-9
67011a70:	7c042c20 	seb	a1,a0
67011a74:	31ee00ff 	andi	t6,t7,0xff
67011a78:	38ad0020 	xori	t5,a1,0x20
67011a7c:	2dcb0005 	sltiu	t3,t6,5
67011a80:	2dac0001 	sltiu	t4,t5,1
67011a84:	016c1025 	or	v0,t3,t4
67011a88:	5440fff7 	bnezl	v0,67011a68 <atoi+0x30>
67011a8c:	24c60001 	addiu	a2,a2,1
67011a90:	38a3002d 	xori	v1,a1,0x2d
67011a94:	38a9002b 	xori	t1,a1,0x2b
67011a98:	2c790001 	sltiu	t9,v1,1
67011a9c:	2d220001 	sltiu	v0,t1,1
67011aa0:	0322c025 	or	t8,t9,v0
67011aa4:	53000005 	beqzl	t8,67011abc <atoi+0x84>
67011aa8:	00802821 	move	a1,a0
67011aac:	24c60001 	addiu	a2,a2,1
67011ab0:	90c40000 	lbu	a0,0(a2)
67011ab4:	00a04021 	move	t0,a1
67011ab8:	00802821 	move	a1,a0
67011abc:	24abffd0 	addiu	t3,a1,-48
67011ac0:	316a00ff 	andi	t2,t3,0xff
67011ac4:	2d44000a 	sltiu	a0,t2,10
67011ac8:	5080000e 	beqzl	a0,67011b04 <atoi+0xcc>
67011acc:	3905002d 	xori	a1,t0,0x2d
67011ad0:	24c60001 	addiu	a2,a2,1
67011ad4:	7c057c20 	seb	t7,a1
67011ad8:	90c50000 	lbu	a1,0(a2)
67011adc:	00071080 	sll	v0,a3,0x2
67011ae0:	0047c821 	addu	t9,v0,a3
67011ae4:	24b8ffd0 	addiu	t8,a1,-48
67011ae8:	330700ff 	andi	a3,t8,0xff
67011aec:	00197040 	sll	t6,t9,0x1
67011af0:	01cf6821 	addu	t5,t6,t7
67011af4:	2cec000a 	sltiu	t4,a3,10
67011af8:	1580fff5 	bnez	t4,67011ad0 <atoi+0x98>
67011afc:	25a7ffd0 	addiu	a3,t5,-48
67011b00:	3905002d 	xori	a1,t0,0x2d
67011b04:	00071023 	negu	v0,a3
67011b08:	03e00008 	jr	ra
67011b0c:	00e5100b 	movn	v0,a3,a1
67011b10:	00000000 	nop
67011b14:	00000000 	nop
67011b18:	00000000 	nop
67011b1c:	00000000 	nop

67011b20 <memcpy>:
67011b20:	00801021 	move	v0,a0

67011b24 <__memcpy>:
67011b24:	cca00000 	pref	0x0,0(a1)
67011b28:	cc810000 	pref	0x1,0(a0)
67011b2c:	2cca0004 	sltiu	t2,a2,4
67011b30:	30890003 	andi	t1,a0,0x3
67011b34:	cca00010 	pref	0x0,16(a1)
67011b38:	cc810010 	pref	0x1,16(a0)
67011b3c:	15400066 	bnez	t2,67011cd8 <copy_bytes_checklen>
67011b40:	30a80003 	andi	t0,a1,0x3
67011b44:	cca00020 	pref	0x0,32(a1)
67011b48:	cc810020 	pref	0x1,32(a0)
67011b4c:	15200035 	bnez	t1,67011c24 <dst_unaligned>
67011b50:	00000000 	nop
67011b54:	1500003e 	bnez	t0,67011c50 <src_unaligned_dst_aligned>

67011b58 <both_aligned>:
67011b58:	00064102 	srl	t0,a2,0x4
67011b5c:	11000013 	beqz	t0,67011bac <cleanup_both_aligned>
67011b60:	30d8000f 	andi	t8,a2,0xf
67011b64:	cca00030 	pref	0x0,48(a1)
67011b68:	cc810030 	pref	0x1,48(a0)
67011b6c:	00000000 	nop
67011b70:	8ca80000 	lw	t0,0(a1)
67011b74:	8ca90004 	lw	t1,4(a1)
67011b78:	8caa0008 	lw	t2,8(a1)
67011b7c:	8cab000c 	lw	t3,12(a1)
67011b80:	ac880000 	sw	t0,0(a0)
67011b84:	ac890004 	sw	t1,4(a0)
67011b88:	ac8a0008 	sw	t2,8(a0)
67011b8c:	ac8b000c 	sw	t3,12(a0)
67011b90:	20c6fff0 	addi	a2,a2,-16
67011b94:	24a50010 	addiu	a1,a1,16
67011b98:	24840010 	addiu	a0,a0,16
67011b9c:	cca00030 	pref	0x0,48(a1)
67011ba0:	cc810030 	pref	0x1,48(a0)
67011ba4:	14d8fff2 	bne	a2,t8,67011b70 <both_aligned+0x18>
67011ba8:	00000000 	nop

67011bac <cleanup_both_aligned>:
67011bac:	10c00057 	beqz	a2,67011d0c <done>
67011bb0:	2cc80008 	sltiu	t0,a2,8
67011bb4:	15000009 	bnez	t0,67011bdc <less_than_2units>
67011bb8:	30d80003 	andi	t8,a2,0x3
67011bbc:	8ca80000 	lw	t0,0(a1)
67011bc0:	8ca90004 	lw	t1,4(a1)
67011bc4:	20c6fff8 	addi	a2,a2,-8
67011bc8:	20a50008 	addi	a1,a1,8
67011bcc:	ac880000 	sw	t0,0(a0)
67011bd0:	ac890004 	sw	t1,4(a0)
67011bd4:	10c0004d 	beqz	a2,67011d0c <done>
67011bd8:	20840008 	addi	a0,a0,8

67011bdc <less_than_2units>:
67011bdc:	13060040 	beq	t8,a2,67011ce0 <copy_bytes>
67011be0:	00000000 	nop
67011be4:	8ca80000 	lw	t0,0(a1)
67011be8:	24a50004 	addiu	a1,a1,4
67011bec:	20c6fffc 	addi	a2,a2,-4
67011bf0:	ac880000 	sw	t0,0(a0)
67011bf4:	1706fffb 	bne	t8,a2,67011be4 <less_than_2units+0x8>
67011bf8:	24840004 	addiu	a0,a0,4
67011bfc:	10c00043 	beqz	a2,67011d0c <done>
67011c00:	00864820 	add	t1,a0,a2
67011c04:	240a0020 	li	t2,32
67011c08:	0006c0c0 	sll	t8,a2,0x3
67011c0c:	8ca80000 	lw	t0,0(a1)
67011c10:	01585022 	sub	t2,t2,t8
67011c14:	01484004 	sllv	t0,t0,t2
67011c18:	a928ffff 	swl	t0,-1(t1)
67011c1c:	03e00008 	jr	ra
67011c20:	00003021 	move	a2,zero

67011c24 <dst_unaligned>:
67011c24:	98ab0000 	lwr	t3,0(a1)
67011c28:	240a0004 	li	t2,4
67011c2c:	88ab0003 	lwl	t3,3(a1)
67011c30:	01495022 	sub	t2,t2,t1
67011c34:	0109c026 	xor	t8,t0,t1
67011c38:	b88b0000 	swr	t3,0(a0)
67011c3c:	10ca0033 	beq	a2,t2,67011d0c <done>
67011c40:	00ca3022 	sub	a2,a2,t2
67011c44:	008a2020 	add	a0,a0,t2
67011c48:	1300ffc3 	beqz	t8,67011b58 <both_aligned>
67011c4c:	00aa2820 	add	a1,a1,t2

67011c50 <src_unaligned_dst_aligned>:
67011c50:	00064102 	srl	t0,a2,0x4
67011c54:	cca00030 	pref	0x0,48(a1)
67011c58:	11000014 	beqz	t0,67011cac <cleanup_src_unaligned>
67011c5c:	30d8000f 	andi	t8,a2,0xf
67011c60:	cc800030 	pref	0x0,48(a0)
67011c64:	98a80000 	lwr	t0,0(a1)
67011c68:	98a90004 	lwr	t1,4(a1)
67011c6c:	20c6fff0 	addi	a2,a2,-16
67011c70:	88a80003 	lwl	t0,3(a1)
67011c74:	88a90007 	lwl	t1,7(a1)
67011c78:	98aa0008 	lwr	t2,8(a1)
67011c7c:	98ab000c 	lwr	t3,12(a1)
67011c80:	88aa000b 	lwl	t2,11(a1)
67011c84:	88ab000f 	lwl	t3,15(a1)
67011c88:	cca00050 	pref	0x0,80(a1)
67011c8c:	20a50010 	addi	a1,a1,16
67011c90:	ac880000 	sw	t0,0(a0)
67011c94:	ac890004 	sw	t1,4(a0)
67011c98:	ac8a0008 	sw	t2,8(a0)
67011c9c:	ac8b000c 	sw	t3,12(a0)
67011ca0:	cc810050 	pref	0x1,80(a0)
67011ca4:	14d8ffef 	bne	a2,t8,67011c64 <src_unaligned_dst_aligned+0x14>
67011ca8:	20840010 	addi	a0,a0,16

67011cac <cleanup_src_unaligned>:
67011cac:	10c00017 	beqz	a2,67011d0c <done>
67011cb0:	30d80003 	andi	t8,a2,0x3
67011cb4:	1306000a 	beq	t8,a2,67011ce0 <copy_bytes>
67011cb8:	00000000 	nop
67011cbc:	98a80000 	lwr	t0,0(a1)
67011cc0:	88a80003 	lwl	t0,3(a1)
67011cc4:	20a50004 	addi	a1,a1,4
67011cc8:	20c6fffc 	addi	a2,a2,-4
67011ccc:	ac880000 	sw	t0,0(a0)
67011cd0:	14d8fffa 	bne	a2,t8,67011cbc <cleanup_src_unaligned+0x10>
67011cd4:	20840004 	addi	a0,a0,4

67011cd8 <copy_bytes_checklen>:
67011cd8:	10c0000c 	beqz	a2,67011d0c <done>
67011cdc:	00000000 	nop

67011ce0 <copy_bytes>:
67011ce0:	80a80000 	lb	t0,0(a1)
67011ce4:	20c6ffff 	addi	a2,a2,-1
67011ce8:	10c00008 	beqz	a2,67011d0c <done>
67011cec:	a0880000 	sb	t0,0(a0)
67011cf0:	80a80001 	lb	t0,1(a1)
67011cf4:	20c6ffff 	addi	a2,a2,-1
67011cf8:	10c00004 	beqz	a2,67011d0c <done>
67011cfc:	a0880001 	sb	t0,1(a0)
67011d00:	80a80002 	lb	t0,2(a1)
67011d04:	20c6ffff 	addi	a2,a2,-1
67011d08:	a0880002 	sb	t0,2(a0)

67011d0c <done>:
67011d0c:	03e00008 	jr	ra
67011d10:	00000000 	nop
67011d14:	00000000 	nop
67011d18:	00000000 	nop
67011d1c:	00000000 	nop

67011d20 <memset>:
67011d20:	10a00004 	beqz	a1,67011d34 <memset+0x14>
67011d24:	00801021 	move	v0,a0
67011d28:	30a500ff 	andi	a1,a1,0xff
67011d2c:	7ca57a04 	ins	a1,a1,0x8,0x8
67011d30:	7ca5fc04 	ins	a1,a1,0x10,0x10
67011d34:	2cc80004 	sltiu	t0,a2,4
67011d38:	15000039 	bnez	t0,67011e20 <small_memset>
67011d3c:	30880003 	andi	t0,a0,0x3
67011d40:	11000004 	beqz	t0,67011d54 <memset+0x34>
67011d44:	2508fffc 	addiu	t0,t0,-4
67011d48:	b8850000 	swr	a1,0(a0)
67011d4c:	00882023 	subu	a0,a0,t0
67011d50:	00c83021 	addu	a2,a2,t0
67011d54:	34c9003f 	ori	t1,a2,0x3f
67011d58:	3929003f 	xori	t1,t1,0x3f
67011d5c:	11200015 	beqz	t1,67011db4 <memset_partial>
67011d60:	30c8003c 	andi	t0,a2,0x3c
67011d64:	01244821 	addu	t1,t1,a0
67011d68:	24840040 	addiu	a0,a0,64
67011d6c:	ac85ffc0 	sw	a1,-64(a0)
67011d70:	ac85ffc4 	sw	a1,-60(a0)
67011d74:	ac85ffc8 	sw	a1,-56(a0)
67011d78:	ac85ffcc 	sw	a1,-52(a0)
67011d7c:	ac85ffd0 	sw	a1,-48(a0)
67011d80:	ac85ffd4 	sw	a1,-44(a0)
67011d84:	ac85ffd8 	sw	a1,-40(a0)
67011d88:	ac85ffdc 	sw	a1,-36(a0)
67011d8c:	ac85ffe0 	sw	a1,-32(a0)
67011d90:	ac85ffe4 	sw	a1,-28(a0)
67011d94:	ac85ffe8 	sw	a1,-24(a0)
67011d98:	ac85ffec 	sw	a1,-20(a0)
67011d9c:	ac85fff0 	sw	a1,-16(a0)
67011da0:	ac85fff4 	sw	a1,-12(a0)
67011da4:	ac85fff8 	sw	a1,-8(a0)
67011da8:	ac85fffc 	sw	a1,-4(a0)
67011dac:	1524ffee 	bne	t1,a0,67011d68 <memset+0x48>
67011db0:	00000000 	nop

67011db4 <memset_partial>:
67011db4:	3c096701 	lui	t1,0x6701
67011db8:	25291e08 	addiu	t1,t1,7688
67011dbc:	01284823 	subu	t1,t1,t0
67011dc0:	01200008 	jr	t1
67011dc4:	00882021 	addu	a0,a0,t0
67011dc8:	ac85ffc0 	sw	a1,-64(a0)
67011dcc:	ac85ffc4 	sw	a1,-60(a0)
67011dd0:	ac85ffc8 	sw	a1,-56(a0)
67011dd4:	ac85ffcc 	sw	a1,-52(a0)
67011dd8:	ac85ffd0 	sw	a1,-48(a0)
67011ddc:	ac85ffd4 	sw	a1,-44(a0)
67011de0:	ac85ffd8 	sw	a1,-40(a0)
67011de4:	ac85ffdc 	sw	a1,-36(a0)
67011de8:	ac85ffe0 	sw	a1,-32(a0)
67011dec:	ac85ffe4 	sw	a1,-28(a0)
67011df0:	ac85ffe8 	sw	a1,-24(a0)
67011df4:	ac85ffec 	sw	a1,-20(a0)
67011df8:	ac85fff0 	sw	a1,-16(a0)
67011dfc:	ac85fff4 	sw	a1,-12(a0)
67011e00:	ac85fff8 	sw	a1,-8(a0)
67011e04:	ac85fffc 	sw	a1,-4(a0)
67011e08:	30c60003 	andi	a2,a2,0x3
67011e0c:	10c00002 	beqz	a2,67011e18 <memset_partial+0x64>
67011e10:	00862021 	addu	a0,a0,a2
67011e14:	a885ffff 	swl	a1,-1(a0)
67011e18:	03e00008 	jr	ra
67011e1c:	00003021 	move	a2,zero

67011e20 <small_memset>:
67011e20:	10c00004 	beqz	a2,67011e34 <small_memset+0x14>
67011e24:	00864821 	addu	t1,a0,a2
67011e28:	24840001 	addiu	a0,a0,1
67011e2c:	1524fffe 	bne	t1,a0,67011e28 <small_memset+0x8>
67011e30:	a085ffff 	sb	a1,-1(a0)
67011e34:	03e00008 	jr	ra
67011e38:	00003021 	move	a2,zero
67011e3c:	00000000 	nop

67011e40 <memcmp>:
67011e40:	00001021 	move	v0,zero
67011e44:	10c00008 	beqz	a2,67011e68 <memcmp+0x28>
67011e48:	00000000 	nop
67011e4c:	90830000 	lbu	v1,0(a0)
67011e50:	90a20000 	lbu	v0,0(a1)
67011e54:	24c6ffff 	addiu	a2,a2,-1
67011e58:	00621023 	subu	v0,v1,v0
67011e5c:	24840001 	addiu	a0,a0,1
67011e60:	1040fff8 	beqz	v0,67011e44 <memcmp+0x4>
67011e64:	24a50001 	addiu	a1,a1,1
67011e68:	03e00008 	jr	ra
67011e6c:	00000000 	nop

67011e70 <bcmp>:
67011e70:	00001021 	move	v0,zero
67011e74:	10c00008 	beqz	a2,67011e98 <bcmp+0x28>
67011e78:	00000000 	nop
67011e7c:	90830000 	lbu	v1,0(a0)
67011e80:	90a20000 	lbu	v0,0(a1)
67011e84:	24c6ffff 	addiu	a2,a2,-1
67011e88:	00621023 	subu	v0,v1,v0
67011e8c:	24840001 	addiu	a0,a0,1
67011e90:	1040fff8 	beqz	v0,67011e74 <bcmp+0x4>
67011e94:	24a50001 	addiu	a1,a1,1
67011e98:	03e00008 	jr	ra
67011e9c:	00000000 	nop

67011ea0 <gui_set_language_mode>:
67011ea0:	3c030003 	lui	v1,0x3
67011ea4:	34630021 	ori	v1,v1,0x21
67011ea8:	0000000c 	syscall	# syscall 0x00030021 gui_set_language_mode

67011eac <gui_create_font>:
67011eac:	3c030003 	lui	v1,0x3
67011eb0:	3463002b 	ori	v1,v1,0x2b
67011eb4:	0000000c 	syscall	# syscall 0x0003002b gui_create_font

67011eb8 <gui_destroy_font>:
67011eb8:	3c030003 	lui	v1,0x3
67011ebc:	3463002c 	ori	v1,v1,0x2c
67011ec0:	0000000c 	syscall	# syscall 0x0003002c gui_destroy_font

67011ec4 <gui_screen_update>:
67011ec4:	3c030003 	lui	v1,0x3
67011ec8:	3463003c 	ori	v1,v1,0x3c
67011ecc:	0000000c 	syscall	# syscall 0x0003003c gui_screen_update

67011ed0 <gui_wm_default_callback>:
67011ed0:	3c030003 	lui	v1,0x3
67011ed4:	34630040 	ori	v1,v1,0x40
67011ed8:	0000000c 	syscall	# syscall 0x00030040 gui_wm_default_callback

67011edc <gui_wm_create_window>:
67011edc:	3c030003 	lui	v1,0x3
67011ee0:	34630048 	ori	v1,v1,0x48
67011ee4:	0000000c 	syscall	# syscall 0x00030048 gui_wm_create_window

67011ee8 <gui_wm_set_focus>:
67011ee8:	3c030003 	lui	v1,0x3
67011eec:	3463004a 	ori	v1,v1,0x4a
67011ef0:	0000000c 	syscall	# syscall 0x0003004a gui_wm_set_focus

67011ef4 <gui_wm_delete_window>:
67011ef4:	3c030003 	lui	v1,0x3
67011ef8:	3463004b 	ori	v1,v1,0x4b
67011efc:	0000000c 	syscall	# syscall 0x0003004b gui_wm_delete_window

67011f00 <gui_wm_set_size>:
67011f00:	3c030003 	lui	v1,0x3
67011f04:	34630050 	ori	v1,v1,0x50
67011f08:	0000000c 	syscall	# syscall 0x00030050 gui_wm_set_size

67011f0c <gui_wm_send_key_message>:
67011f0c:	3c030003 	lui	v1,0x3
67011f10:	34630053 	ori	v1,v1,0x53
67011f14:	0000000c 	syscall	# syscall 0x00030053 gui_wm_send_key_message

67011f18 <gui_dc_get>:
67011f18:	3c030003 	lui	v1,0x3
67011f1c:	34630056 	ori	v1,v1,0x56
67011f20:	0000000c 	syscall	# syscall 0x00030056 gui_dc_get

67011f24 <gui_dc_set_default_fontface>:
67011f24:	3c030003 	lui	v1,0x3
67011f28:	34630058 	ori	v1,v1,0x58
67011f2c:	0000000c 	syscall	# syscall 0x00030058 gui_dc_set_default_fontface

67011f30 <set_config>:
67011f30:	3c030011 	lui	v1,0x11
67011f34:	34630001 	ori	v1,v1,0x1
67011f38:	0000000c 	syscall	# syscall 0x00110001 set_config
67011f3c:	00000000 	nop

67011f40 <reset_all_config>:
67011f40:	3c030011 	lui	v1,0x11
67011f44:	34630003 	ori	v1,v1,0x3
67011f48:	0000000c 	syscall	# syscall 0x00110003 reset_all_config
67011f4c:	00000000 	nop

67011f50 <clear_hds>:
67011f50:	3c030011 	lui	v1,0x11
67011f54:	34630004 	ori	v1,v1,0x4
67011f58:	0000000c 	syscall	# syscall 0x00110004 clear_hds
67011f5c:	00000000 	nop

67011f60 <get_config>:
67011f60:	3c030011 	lui	v1,0x11
67011f64:	0000000c 	syscall	# syscall 0x00110000 get_config
67011f68:	00000000 	nop

67011f6c <sync_config>:
67011f6c:	3c030011 	lui	v1,0x11
67011f70:	34630006 	ori	v1,v1,0x6
67011f74:	0000000c 	syscall	# syscall 0x00110006 sync_config
67011f78:	00000000 	nop

67011f7c <system_codecheck>:
67011f7c:	3c030001 	lui	v1,0x1
67011f80:	3463007d 	ori	v1,v1,0x7d
67011f84:	0000000c 	syscall	# syscall 0x0001007d system_codecheck

67011f88 <os_sched_lock>:
67011f88:	3c030001 	lui	v1,0x1
67011f8c:	34630002 	ori	v1,v1,0x2
67011f90:	0000000c 	syscall	# syscall 0x00010002 OSSchedLock

67011f94 <os_sched_unlock>:
67011f94:	3c030001 	lui	v1,0x1
67011f98:	34630003 	ori	v1,v1,0x3
67011f9c:	0000000c 	syscall	# syscall 0x00010003 OSSchedUnlock

67011fa0 <printf>:
67011fa0:	3c030001 	lui	v1,0x1
67011fa4:	34630032 	ori	v1,v1,0x32
67011fa8:	0000000c 	syscall	# syscall 0x00010032 printf

67011fac <malloc>:
67011fac:	3c030001 	lui	v1,0x1
67011fb0:	3463003a 	ori	v1,v1,0x3a
67011fb4:	0000000c 	syscall	# syscall 0x0001003a malloc

67011fb8 <free>:
67011fb8:	3c030001 	lui	v1,0x1
67011fbc:	3463003b 	ori	v1,v1,0x3b
67011fc0:	0000000c 	syscall	# syscall 0x0001003b free

67011fc4 <sys_mount>:
67011fc4:	3c030001 	lui	v1,0x1
67011fc8:	34630041 	ori	v1,v1,0x41
67011fcc:	0000000c 	syscall	# syscall 0x00010041 sys_mount

67011fd0 <sys_umount>:
67011fd0:	3c030001 	lui	v1,0x1
67011fd4:	34630042 	ori	v1,v1,0x42
67011fd8:	0000000c 	syscall	# syscall 0x00010042 sys_umount

67011fdc <sys_open>:
67011fdc:	3c030001 	lui	v1,0x1
67011fe0:	34630044 	ori	v1,v1,0x44
67011fe4:	0000000c 	syscall	# syscall 0x00010044 sys_open

67011fe8 <sys_close>:
67011fe8:	3c030001 	lui	v1,0x1
67011fec:	34630045 	ori	v1,v1,0x45
67011ff0:	0000000c 	syscall	# syscall 0x00010045 sys_close

67011ff4 <sys_read>:
67011ff4:	3c030001 	lui	v1,0x1
67011ff8:	34630046 	ori	v1,v1,0x46
67011ffc:	0000000c 	syscall	# syscall 0x00010046 sys_read

67012000 <sys_write>:
67012000:	3c030001 	lui	v1,0x1
67012004:	34630047 	ori	v1,v1,0x47
67012008:	0000000c 	syscall	# syscall 0x00010047 sys_write

6701200c <sys_lseek>:
6701200c:	3c030001 	lui	v1,0x1
67012010:	34630048 	ori	v1,v1,0x48
67012014:	0000000c 	syscall	# syscall 0x00010048 sys_lseek

67012018 <sys_fstat>:
67012018:	3c030001 	lui	v1,0x1
6701201c:	34630050 	ori	v1,v1,0x50
67012020:	0000000c 	syscall	# syscall 0x00010050 sys_fstat

67012024 <sys_fsync>:
67012024:	3c030001 	lui	v1,0x1
67012028:	34630056 	ori	v1,v1,0x56
6701202c:	0000000c 	syscall	# syscall 0x00010056 sys_fsync

67012030 <sys_ioctl>:
67012030:	3c030001 	lui	v1,0x1
67012034:	34630061 	ori	v1,v1,0x61
67012038:	0000000c 	syscall	# syscall 0x00010061 sys_ioctl

6701203c <dlopen>:
6701203c:	3c030001 	lui	v1,0x1
67012040:	3463006c 	ori	v1,v1,0x6c
67012044:	0000000c 	syscall	# syscall 0x0001006c dlopen

67012048 <dlclose>:
67012048:	3c030001 	lui	v1,0x1
6701204c:	3463006d 	ori	v1,v1,0x6d
67012050:	0000000c 	syscall	# syscall 0x0001006d dlclose

67012054 <os_cpu_store_sr>:
67012054:	3c030002 	lui	v1,0x2
67012058:	34630001 	ori	v1,v1,0x1
6701205c:	0000000c 	syscall	# syscall 0x00020001 os_cpu_store_sr

67012060 <kmalloc>:
67012060:	3c030002 	lui	v1,0x2
67012064:	34630023 	ori	v1,v1,0x23
67012068:	0000000c 	syscall	# syscall 0x00020023 kmalloc

6701206c <kfree>:
6701206c:	3c030002 	lui	v1,0x2
67012070:	34630024 	ori	v1,v1,0x24
67012074:	0000000c 	syscall	# syscall 0x00020024 kfree

67012078 <os_cpu_save_sr>:
67012078:	3c030002 	lui	v1,0x2
6701207c:	0000000c 	syscall	# syscall 0x00020000 os_cpu_save_sr

67012080 <__func__.5>:
67012080:	74746573 5f676e69 5f676663 74696e69     setting_cfg_init
67012090:	00000000                                ....

67012094 <__func__.4>:
67012094:	74746573 5f676e69 5f676663 6e696564     setting_cfg_dein
670120a4:	00007469                                it..

670120a8 <__func__.3>:
670120a8:	74746573 5f676e69 5f676663 64616572     setting_cfg_read
670120b8:	00000000                                ....

670120bc <__func__.2>:
670120bc:	74746573 5f676e69 5f676663 64616572     setting_cfg_read
670120cc:	6c6c615f 00000000                       _all....

670120d4 <__func__.1>:
670120d4:	74746573 5f676e69 5f676663 74697277     setting_cfg_writ
670120e4:	00000065                                e...

670120e8 <__func__.0>:
670120e8:	74746573 5f676e69 5f676663 74697277     setting_cfg_writ
670120f8:	6c615f65 0000006c                       e_all...

67012100 <__func__.0>:
67012100:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
67012110:	64615f75 636e6176 655f6465 7265746e     u_advanced_enter
67012120:	00000000                                ....

67012124 <__func__.1>:
67012124:	6e656d5f 6e695f75 00007469              _menu_init..

67012130 <__func__.6>:
67012130:	6f72705f 73657267 6f625f73 69775f78     _progress_box_wi
67012140:	74656764 0062635f                       dget_cb.

67012148 <__func__.9>:
67012148:	656c635f 645f7261 635f6d72 00000062     _clear_drm_cb...

67012158 <__func__.10>:
67012158:	6572635f 5f657461 74666f73 6279656b     _create_softkeyb
67012168:	6472616f 6469775f 00746567              oard_widget.

67012174 <__func__.15>:
67012174:	6572635f 5f657461 6e657367 5f726f73     _create_gsensor_
67012184:	70707573 5f74726f 756a6461 775f7473     support_adjust_w
67012194:	65676469 00000074                       idget...

6701219c <__func__.16>:
6701219c:	6572635f 5f657461 72616573 665f6863     _create_search_f
670121ac:	65646c6f 64615f72 7473756a 6469775f     older_adjust_wid
670121bc:	00746567                                get.

670121c0 <__func__.7>:
670121c0:	6265725f 5f746f6f 74737973 00006d65     _reboot_system..

670121d0 <__func__.11>:
670121d0:	6572635f 5f657461 64616f6c 62676e69     _create_loadingb
670121e0:	775f786f 65676469 00000074              ox_widget...

670121ec <__func__.14>:
670121ec:	7268745f 5f646165 6d726f66 695f7461     _thread_format_i
670121fc:	7265746e 006c616e 00000000              nternal.....

67012208 <__func__.13>:
67012208:	7268745f 5f646165 6d726f66 635f7461     _thread_format_c
67012218:	00647261                                ard.

6701221c <__func__.12>:
6701221c:	7268745f 5f646165 6d726f66 655f7461     _thread_format_e
6701222c:	72657478 006c616e                       xternal.

67012234 <__func__.8>:
67012234:	6572635f 5f657461 65726874 00006461     _create_thread..

67012244 <__func__.5>:
67012244:	6572635f 5f657461 676f7270 73736572     _create_progress
67012254:	786f625f 6469775f 00746567              _box_widget.

67012260 <__func__.4>:
67012260:	6572635f 5f657461 6f666e69 6169645f     _create_info_dia
67012270:	5f676f6c 67646977 00007465              log_widget..

6701227c <__func__.2>:
6701227c:	7365725f 635f7465 00000062              _reset_cb...

67012288 <__func__.3>:
67012288:	5f70745f 696c6163 74617262 7365725f     _tp_calibrat_res
67012298:	65726f74 00000000                       tore....

670122a0 <__func__.0>:
670122a0:	6e656d5f 6e695f75 00007469              _menu_init..

670122ac <__func__.1>:
670122ac:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
670122bc:	6f635f75 63656e6e 79745f74 655f6570     u_connect_type_e
670122cc:	7265746e 00000000                       nter....

670122d4 <__func__.2>:
670122d4:	6572635f 5f657461 656d6974 6a64615f     _create_time_adj
670122e4:	5f747375 67646977 00007465              ust_widget..

670122f0 <__func__.3>:
670122f0:	6572635f 5f657461 65746164 6a64615f     _create_date_adj
67012300:	5f747375 67646977 00007465              ust_widget..

6701230c <__func__.0>:
6701230c:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
6701231c:	61645f75 745f6574 5f656d69 65746e65     u_date_time_ente
6701232c:	00000072                                r...

67012330 <__func__.1>:
67012330:	6e656d5f 6e695f75 00007469              _menu_init..

6701233c <__func__.0>:
6701233c:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
6701234c:	69645f75 616c7073 6e655f79 00726574     u_display_enter.

6701235c <__func__.1>:
6701235c:	6e656d5f 6e695f75 00007469              _menu_init..

67012368 <__func__.2>:
67012368:	6572635f 5f657461 6b636162 6867696c     _create_backligh
67012378:	64615f74 7473756a 6469775f 00746567     t_adjust_widget.

67012388 <__func__.3>:
67012388:	6572635f 5f657461 67697262 656e7468     _create_brightne
67012398:	615f7373 73756a64 69775f74 74656764     ss_adjust_widget
670123a8:	00000000                                ....

670123ac <__func__.4>:
670123ac:	6972625f 6e746867 5f737365 756a6461     _brightness_adju
670123bc:	775f7473 65676469 62635f74 00000000     st_widget_cb....

670123cc <__func__.3>:
670123cc:	6574695f 62635f6d 00000000 00000000     _item_cb........

670123dc <__func__.0>:
670123dc:	6e656d5f 6e695f75 00007469              _menu_init..

670123e8 <__func__.2>:
670123e8:	7465675f 6e6f665f 69665f74 6c5f656c     _get_font_file_l
670123f8:	00747369                                ist.

670123fc <__func__.4>:
670123fc:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
6701240c:	6f665f75 735f746e 63656c65 6e655f74     u_font_select_en
6701241c:	00726574                                ter.

67012420 <__func__.2>:
67012420:	7465675f 6f74735f 65676172 666e695f     _get_storage_inf
67012430:	0000006f                                o...

67012434 <__func__.0>:
67012434:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
67012444:	6e695f75 655f6f66 7265746e 00000000     u_info_enter....

67012454 <__func__.1>:
67012454:	6e656d5f 6e695f75 00007469              _menu_init..

67012460 <__func__.0>:
67012460:	6e656d5f 6e695f75 00007469              _menu_init..

6701246c <__func__.2>:
6701246c:	7465675f 79656b5f 6e6f745f 696c5f65     _get_key_tone_li
6701247c:	00007473                                st..

67012480 <__func__.4>:
67012480:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
67012490:	656b5f75 6f745f79 655f656e 7265746e     u_key_tone_enter
670124a0:	00000000                                ....

670124a4 <__func__.3>:
670124a4:	6574695f 62635f6d 00000000              _item_cb....

670124b0 <__func__.0>:
670124b0:	6e656d5f 6e695f75 00007469              _menu_init..

670124bc <__func__.2>:
670124bc:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
670124cc:	616c5f75 6175676e 655f6567 7265746e     u_language_enter
670124dc:	00000000                                ....

670124e0 <__func__.0>:
670124e0:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
670124f0:	616d5f75 655f6e69 7265746e 00000000     u_main_enter....

67012500 <__func__.1>:
67012500:	6e656d5f 6e695f75 00007469              _menu_init..

6701250c <__func__.0>:
6701250c:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
6701251c:	6f705f75 5f726577 65746e65 00000072     u_power_enter...

6701252c <__func__.1>:
6701252c:	6e656d5f 6e695f75 00007469              _menu_init..

67012538 <__func__.2>:
67012538:	6572635f 5f657461 65656c73 69745f70     _create_sleep_ti
67012548:	615f656d 73756a64 69775f74 74656764     me_adjust_widget
67012558:	00000000                                ....

6701255c <__func__.3>:
6701255c:	6572635f 5f657461 656c6469 6d69745f     _create_idle_tim
6701256c:	64615f65 7473756a 6469775f 00746567     e_adjust_widget.

6701257c <__func__.0>:
6701257c:	6e656d5f 6e695f75 00007469              _menu_init..

67012588 <__func__.1>:
67012588:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
67012598:	63735f75 6e656572 646f6d5f 6e655f65     u_screen_mode_en
670125a8:	00726574                                ter.

670125ac <__func__.0>:
670125ac:	6e656d5f 6e695f75 00007469              _menu_init..

670125b8 <__func__.1>:
670125b8:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
670125c8:	68735f75 655f776f 63656666 6e655f74     u_show_effect_en
670125d8:	00726574                                ter.

670125dc <__func__.0>:
670125dc:	6e656d5f 6e695f75 00007469              _menu_init..

670125e8 <__func__.2>:
670125e8:	7465675f 6568745f 6c5f656d 00747369     _get_theme_list.

670125f8 <__func__.3>:
670125f8:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
67012608:	68745f75 5f656d65 65746e65 00000072     u_theme_enter...

67012618 <__func__.0>:
67012618:	6e656d5f 6e695f75 00007469              _menu_init..

67012624 <__func__.1>:
67012624:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
67012634:	76745f75 5f74756f 65746e65 00000072     u_tvout_enter...

67012644 <__func__.4>:
67012644:	74746573 5f676e69 7473696c 6469775f     setting_list_wid
67012654:	5f746567 756e656d 6572635f 00657461     get_menu_create.

67012664 <__func__.3>:
67012664:	74746573 5f676e69 7473696c 6469775f     setting_list_wid
67012674:	5f746567 756e656d 6c65645f 00657465     get_menu_delete.

67012684 <__func__.1>:
67012684:	74746573 5f676e69 7473696c 6469775f     setting_list_wid
67012694:	5f746567 756e656d 6765725f 65747369     get_menu_registe
670126a4:	75735f72 656d5f62 0000756e              r_sub_menu..

670126b0 <__func__.0>:
670126b0:	74746573 5f676e69 7473696c 6469775f     setting_list_wid
670126c0:	5f746567 756e656d 6470755f 5f657461     get_menu_update_
670126d0:	6f6e696d 6e695f72 00006f66              minor_info..

670126dc <s_clk_domain_high>:
670126dc:	00000000 00000014                       ........

670126e4 <__func__.0>:
670126e4:	6e69616d 00000000                       main....

670126ec <__func__.1>:
670126ec:	62696c5f 696e695f 00000074              _lib_init...

670126f8 <__func__.2>:
670126f8:	6563735f 6c5f656e 5f747369 6e65706f     _scene_list_open
67012708:	7974735f 665f656c 73656c69 00000000     _style_files....

67012718 <__func__.13>:
67012718:	6563735f 6c5f656e 5f747369 736f6c63     _scene_list_clos
67012728:	74735f65 5f656c79 656c6966 00000073     e_style_files...

67012738 <__func__.3>:
67012738:	6563735f 6c5f656e 5f747369 6e65706f     _scene_list_open
67012748:	6568745f 0000656d                       _theme..

67012750 <__func__.4>:
67012750:	6563735f 6c5f656e 5f747369 6e65706f     _scene_list_open
67012760:	7274735f 7365725f 00000000              _str_res....

6701276c <__func__.12>:
6701276c:	6563735f 6c5f656e 5f747369 736f6c63     _scene_list_clos
6701277c:	74735f65 65725f72 00000073              e_str_res...

67012788 <__func__.6>:
67012788:	6563735f 6c5f656e 5f747369 64616f6c     _scene_list_load
67012798:	7365725f 6372756f 00007365              _resources..

670127a4 <__func__.7>:
670127a4:	6563735f 6c5f656e 5f747369 5f746567     _scene_list_get_
670127b4:	625f6762 616d7469 00000070              bg_bitmap...

670127c0 <__func__.5>:
670127c0:	6563735f 6c5f656e 5f747369 5f746573     _scene_list_set_
670127d0:	61666564 5f746c75 746e6f66 00000000     default_font....

670127e0 <__func__.14>:
670127e0:	6572635f 5f657461 756c6f76 6162656d     _create_volumeba
670127f0:	00000072                                r...

670127f4 <__func__.10>:
670127f4:	6469775f 5f746567 756e656d 0062635f     _widget_menu_cb.
67012804:	6700d08c 6700d0b4 6700cf1c 6700d0f0     ...g...g...g...g
67012814:	6700cf5c                                \..g

67012818 <__func__.0>:
67012818:	74746573 5f676e69 6e656373 696c5f65     setting_scene_li
67012828:	00007473                                st..

6701282c <__func__.1>:
6701282c:	6563735f 6c5f656e 5f747369 74696e69     _scene_list_init
6701283c:	00000000                                ....

67012840 <__func__.8>:
67012840:	6572635f 5f657461 64616568 00726162     _create_headbar.

67012850 <__func__.9>:
67012850:	6572635f 5f657461 67646977 6d5f7465     _create_widget_m
67012860:	00756e65                                enu.

67012864 <__func__.11>:
67012864:	6572635f 5f657461 6267736d 0000786f     _create_msgbox..
67012874:	41465845 20202054 00000000              EXFAT   ....

67012880 <__FUNCTION__.0>:
67012880:	6f5f7366 6f665f73 74616d72 31746166     fs_os_formatfat1
67012890:	00000036 202c7325 202c6425 65736572     6...%s, %d, rese
670128a0:	3a657672 202c7825 5f746166 657a6973     rve:%x, fat_size
670128b0:	2c78253a 746f7420 253a6c61 00000a78     :%x, total:%x...

670128c0 <__FUNCTION__.1>:
670128c0:	6f5f7366 6f665f73 74616d72 33746166     fs_os_formatfat3
670128d0:	00000032 7665642f 616c662f 00006873     2.../dev/flash..
670128e0:	202c7325 202c6425 65676170 7a69735f     %s, %d, page_siz
670128f0:	64253a65 0000000a 202c7325 202c6425     e:%d....%s, %d, 
67012900:	64253a6e 6166202c 69735f74 253a657a     n:%d, fat_size:%
67012910:	72202c64 72657365 253a6576 00000a64     d, reserve:%d...
67012920:	202c7325 202c6425 5f746166 657a6973     %s, %d, fat_size
67012930:	2c64253a 73657220 65767265 0a64253a     :%d, reserve:%d.
67012940:	00000000 33544146 20202032 00000000     ....FAT32   ....
67012950:	65737361 66207472 656c6961 6e692064     assert failed in
67012960:	6c696620 73252065 20746120 656e696c      file %s at line
67012970:	0a642520 00000000 6d726f66 632e7461      %d.....format.c
67012980:	00000000 33746166 00000032 31746166     ....fat32...fat1
67012990:	00000036 61667865 00000074              6...exfat...

6701299c <__FUNCTION__.1>:
6701299c:	636f7270 5f737365 72617473 00000074     process_start...

670129ac <__FUNCTION__.0>:
670129ac:	74735f5f 00747261 6701115c 670110cc     __start.\..g...g
670129bc:	670110cc 67011154 670110cc 670110cc     ...gT..g...g...g
670129cc:	670110cc 670110cc 670110cc 670110cc     ...g...g...g...g
670129dc:	670110cc 6701114c 670110cc 67011144     ...gL..g...gD..g
670129ec:	670110cc 670110cc 670110c8 670116a4     ...g...g...g...g
670129fc:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012a0c:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012a1c:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012a2c:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012a3c:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012a4c:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012a5c:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012a6c:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012a7c:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012a8c:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012a9c:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012aac:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012abc:	670111cc 670111cc 670112d8 670111cc     ...g...g...g...g
67012acc:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012adc:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012aec:	670111cc 67011644 6701163c 670111cc     ...gD..g<..g...g
67012afc:	670111cc 670111cc 670111cc 6701163c     ...g...g...g<..g
67012b0c:	670111cc 670111cc 670111cc 670111cc     ...g...g...g...g
67012b1c:	67011618 67011610 670115dc 670111cc     ...g...g...g...g
67012b2c:	670111cc 67011520 670111cc 67011634     ...g ..g...g4..g
67012b3c:	670111cc 670111cc 670112dc 4f525245     ...g...g...gERRO
67012b4c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
67012b5c:	252d6425 64252c73 2d73252c 6d202d2d     %d-%s,%d,%s--- m
67012b6c:	6f6c6c61 61662063 64656c69 00000a21     alloc failed!...
67012b7c:	74746573 5f676e69 666e6f63 632e6769     setting_config.c
67012b8c:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
67012b9c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
67012bac:	2d73252c 69202d2d 7475706e 72617020     ,%s--- input par
67012bbc:	6574656d 66632872 20297367 61207369     meter(cfgs) is a
67012bcc:	4c554e20 6f70204c 65746e69 000a2172      NULL pointer!..
67012bdc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
67012bec:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
67012bfc:	69202d2d 7475706e 72617020 6574656d     -- input parmete
67012c0c:	66632872 69202967 20612073 4c4c554e     r(cfg) is a NULL
67012c1c:	696f7020 7265746e 00000a21 4f525245      pointer!...ERRO
67012c2c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
67012c3c:	252d6425 64252c73 2d73252c 73202d2d     %d-%s,%d,%s--- s
67012c4c:	635f7465 69666e6f 73252867 61662029     et_config(%s) fa
67012c5c:	64656c69 00000a21 4f525245 72652852     iled!...ERROR(er
67012c6c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
67012c7c:	64252c73 2d73252c 63202d2d 74616572     s,%d,%s--- creat
67012c8c:	656d2065 6620756e 656c6961 000a2164     e menu failed!..
67012c9c:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
67012cac:	64615f75 636e6176 632e6465 00000000     u_advanced.c....
67012cbc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
67012ccc:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
67012cdc:	67202d2d 61207465 73207070 656e6563     -- get app scene
67012cec:	69616620 2164656c 0000000a 4f525245      failed!....ERRO
67012cfc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
67012d0c:	252d6425 64252c73 2d73252c 69202d2d     %d-%s,%d,%s--- i
67012d1c:	2074696e 756e656d 74616420 61662061     nit menu data fa
67012d2c:	64656c69 00000a21 4f525245 72652852     iled!...ERROR(er
67012d3c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
67012d4c:	64252c73 2d73252c 67202d2d 72207465     s,%d,%s--- get r
67012d5c:	756f7365 20656372 756f7267 45522070     esource group RE
67012d6c:	44415f47 434e4156 000a4445 00006e6f     G_ADVANCED..on..
67012d7c:	0066666f 746e6d2f 7369642f 612f616b     off./mnt/diska/a
67012d8c:	2f737070 5f67736d 76726573 7070612e     pps/msg_serv.app
67012d9c:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
67012dac:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
67012dbc:	2d73252c 69202d2d 6b6f766e 79732065     ,%s--- invoke sy
67012dcc:	635f636e 69666e6f 20292867 6c696166     nc_config() fail
67012ddc:	0a216465 00000000 746e6d2f 7369642f     ed!...../mnt/dis
67012dec:	612f616b 2f737070 696c6163 74617262     ka/apps/calibrat
67012dfc:	6c61632f 61726269 70612e74 00000070     /calibrat.app...
67012e0c:	746e6d2f 7369642f 612f616b 2f737070     /mnt/diska/apps/
67012e1c:	616e616d 2e726567 00707061 7665642f     manager.app./dev
67012e2c:	6172762f 0000006d 746e6d2f 6964732f     /vram.../mnt/sdi
67012e3c:	482f6b73 72465344 2e656d61 00736468     sk/HDSFrame.hds.
67012e4c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
67012e5c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
67012e6c:	43202d2d 7261656c 53444820 67657220     -- Clear HDS reg
67012e7c:	206e6f69 6c696166 0a216465 00000000     ion failed!.....
67012e8c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
67012e9c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
67012eac:	63202d2d 74616572 6f732065 656b7466     -- create softke
67012ebc:	616f6279 77206472 65676469 61662074     yboard widget fa
67012ecc:	64656c69 00000a21 4f525245 72652852     iled!...ERROR(er
67012edc:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
67012eec:	64252c73 2d73252c 63202d2d 74616572     s,%d,%s--- creat
67012efc:	64612065 7473756a 69616620 2164656c     e adjust failed!
67012f0c:	0000000a 7665642f 0064772f 4f525245     ..../dev/wd.ERRO
67012f1c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
67012f2c:	252d6425 64252c73 2d73252c 45202d2d     %d-%s,%d,%s--- E
67012f3c:	726f7272 706f203a 77206e65 68637461     rror: open watch
67012f4c:	20676f64 69766564 0a0a6563 0000000a     dog device......
67012f5c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
67012f6c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
67012f7c:	6c202d2d 6964616f 6f62676e 72635f78     -- loadingbox_cr
67012f8c:	65746165 69616620 0a64656c 00000a0a     eate failed.....
67012f9c:	746e6d2f 7369642f 0000306b 7665642f     /mnt/disk0../dev
67012fac:	616c662f 00756873 33746166 00000032     /flashu.fat32...
67012fbc:	00746166 4f525245 72652852 3d6f6e72     fat.ERROR(errno=
67012fcc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
67012fdc:	2d73252c 66202d2d 616d726f 73252074     ,%s--- format %s
67012fec:	69616620 2164656c 0000000a 4f525245      failed!....ERRO
67012ffc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6701300c:	252d6425 64252c73 2d73252c 73202d2d     %d-%s,%d,%s--- s
6701301c:	6d5f7379 746e756f 2c732528 29732520     ys_mount(%s, %s)
6701302c:	72726520 0a21726f 00000000 6465656e      error!.....need
6701303c:	6e65675f 696c705f 00007473 4f525245     _gen_plist..ERRO
6701304c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6701305c:	252d6425 64252c73 2d73252c 73202d2d     %d-%s,%d,%s--- s
6701306c:	755f7379 6e756f6d 73252874 72652029     ys_umount(%s) er
6701307c:	21726f72 0000000a 746e6d2f 7261632f     ror!..../mnt/car
6701308c:	00000064 7665642f 7261632f 00000064     d.../dev/card...
6701309c:	31746166 00000036 746e6d2f 7478652f     fat16.../mnt/ext
670130ac:	616e7265 0000006c 7665642f 7473752f     ernal.../dev/ust
670130bc:	0000726f 4f525245 72652852 3d6f6e72     or..ERROR(errno=
670130cc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
670130dc:	2d73252c 63202d2d 74616572 68742065     ,%s--- create th
670130ec:	64616572 69616620 2164656c 0000000a     read failed!....
670130fc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6701310c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6701311c:	63202d2d 74616572 72702065 6572676f     -- create progre
6701312c:	62207373 6620786f 656c6961 000a2164     ss box failed!..
6701313c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6701314c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6701315c:	63202d2d 74616572 6e692065 64206f66     -- create info d
6701316c:	6f6c6169 69772067 74656764 69616620     ialog widget fai
6701317c:	2164656c 0000000a 435f5054 42494c41     led!....TP_CALIB
6701318c:	49544152 465f4e4f 0047414c 435f5054     RATION_FLAG.TP_C
6701319c:	42494c41 49544152 495f4e4f 004f464e     ALIBRATION_INFO.
670131ac:	6d5f6762 63697375 6e69622e 5f67623b     bg_music.bin;bg_
670131bc:	746f6870 69622e6f 67623b6e 6469765f     photo.bin;bg_vid
670131cc:	622e6f65 623b6e69 62655f67 2e6b6f6f     eo.bin;bg_ebook.
670131dc:	3b6e6962 665f6762 6873616c 6e69622e     bin;bg_flash.bin
670131ec:	5f67623b 656d6163 622e6172 623b6e69     ;bg_camera.bin;b
670131fc:	61725f67 2e6f6964 3b6e6962 725f6762     g_radio.bin;bg_r
6701320c:	726f6365 2e726564 3b6e6962 745f6762     ecorder.bin;bg_t
6701321c:	2e6e6976 3b6e6962 735f6762 69747465     vin.bin;bg_setti
6701322c:	622e676e 623b6e69 616c5f67 68636e75     ng.bin;bg_launch
6701323c:	622e7265 623b6e69 61635f67 6c75636c     er.bin;bg_calcul
6701324c:	726f7461 6e69622e 5f67623b 656c6163     ator.bin;bg_cale
6701325c:	7261646e 6e69622e 5f67623b 706f7473     ndar.bin;bg_stop
6701326c:	63746177 69622e68 67623b6e 6369645f     watch.bin;bg_dic
6701327c:	69622e74 67623b6e 756d655f 6f74616c     t.bin;bg_emulato
6701328c:	69622e72 67623b6e 6f72625f 72657377     r.bin;bg_browser
6701329c:	6e69622e 5f67623b 65776f70 2e6e6f72     .bin;bg_poweron.
670132ac:	3b6e6962 705f6762 7265776f 2e66666f     bin;bg_poweroff.
670132bc:	3b6e6962 00000000 454d4954 00000000     bin;....TIME....
670132cc:	2d73250a 64252d2d 6164203a 66206574     .%s---%d: date f
670132dc:	616d726f 72652074 21726f72 0000000a     ormat error!....
670132ec:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
670132fc:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6701330c:	67202d2d 645f7465 75616665 745f746c     -- get_default_t
6701331c:	20656d69 6420726f 20657461 6c696166     ime or date fail
6701332c:	0a216465 00000000 4f525245 72652852     ed!.....ERROR(er
6701333c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6701334c:	64252c73 2d73252c 72202d2d 74657365     s,%d,%s--- reset
6701335c:	776f7020 6f207265 6e61206e 6f702064      power on and po
6701336c:	20726577 2066666f 6d696e61 6f697461     wer off animatio
6701337c:	6166206e 64656c69 00000a21 4f525245     n failed!...ERRO
6701338c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6701339c:	252d6425 64252c73 2d73252c 72202d2d     %d-%s,%d,%s--- r
670133ac:	74657365 6c6c6120 63616220 6f72676b     eset all backgro
670133bc:	70206475 66206369 656c6961 000a2164     ud pic failed!..
670133cc:	65737361 66207472 656c6961 6e692064     assert failed in
670133dc:	6c696620 73252065 20746120 656e696c      file %s at line
670133ec:	0a642520 00000000 45544144 00000000      %d.....DATE....
670133fc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6701340c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6701341c:	72202d2d 74657365 6c6c6120 6e6f6320     -- reset all con
6701342c:	20676966 6c696166 0a216465 00000000     fig failed!.....
6701343c:	2d73250a 64252d2d 6567203a 6f632074     .%s---%d: get co
6701344c:	6769666e 72726520 0a21726f 00000000     nfig error!.....
6701345c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6701346c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6701347c:	0a202d2d 00000000 73696455 6c6f566b     -- .....UdiskVol
6701348c:	00656d75 67013198 0050544d 74746573     ume..1.gMTP.sett
6701349c:	5f676e69 7473696c 6e656d5f 6f635f75     ing_list_menu_co
670134ac:	63656e6e 79745f74 632e6570 00000000     nnect_type.c....
670134bc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
670134cc:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
670134dc:	67202d2d 72207465 756f7365 20656372     -- get resource 
670134ec:	756f7267 45522070 4f435f47 43454e4e     group REG_CONNEC
670134fc:	59545f54 000a4550 53494455 0000004b     T_TYPE..UDISK...
6701350c:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
6701351c:	61645f75 745f6574 2e656d69 00000063     u_date_time.c...
6701352c:	2d643425 64323025 3230252d 00000064     %4d-%02d-%02d...
6701353c:	64323025 3230253a 00000064 64323025     %02d:%02d...%02d
6701354c:	3230253a 4d502064 00000000 64323025     :%02d PM....%02d
6701355c:	3230253a 4d412064 00000000 252f7325     :%02d AM....%s/%
6701356c:	00000073 454d4954 524f465f 0054414d     s...TIME_FORMAT.
6701357c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6701358c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6701359c:	67202d2d 635f7465 69666e6f 46432867     -- get_config(CF
670135ac:	49545f47 465f454d 414d524f 66202954     G_TIME_FORMAT) f
670135bc:	656c6961 000a2164 4f525245 72652852     ailed!..ERROR(er
670135cc:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
670135dc:	64252c73 2d73252c 67202d2d 72207465     s,%d,%s--- get r
670135ec:	756f7365 20656372 756f7267 45522070     esource group RE
670135fc:	41445f47 545f4554 0a454d49 00000000     G_DATE_TIME.....
6701360c:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
6701361c:	69645f75 616c7073 00632e79 4f525245     u_display.c.ERRO
6701362c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6701363c:	252d6425 64252c73 2d73252c 67202d2d     %d-%s,%d,%s--- g
6701364c:	72207465 756f7365 20656372 756f7267     et resource grou
6701365c:	45522070 49445f47 414c5053 00000a59     p REG_DISPLAY...
6701366c:	00006425 73257325 00000000 4f525245     %d..%s%s....ERRO
6701367c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6701368c:	252d6425 64252c73 2d73252c 20202d2d     %d-%s,%d,%s---  
6701369c:	75736e75 726f7070 6f662074 0a21746e     unsupport font!.
670136ac:	00000000 74746573 5f676e69 7473696c     ....setting_list
670136bc:	6e656d5f 6f665f75 735f746e 63656c65     _menu_font_selec
670136cc:	00632e74 6674742e 00000000 4f525245     t.c..ttf....ERRO
670136dc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
670136ec:	252d6425 64252c73 2d73252c 67202d2d     %d-%s,%d,%s--- g
670136fc:	72207465 756f7365 20656372 756f7267     et resource grou
6701370c:	45522070 4f465f47 000a544e 4f525245     p REG_FONT..ERRO
6701371c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6701372c:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
6701373c:	65736f6c 72696420 6f746365 203a7972     lose directory: 
6701374c:	20207325 6c696166 0a216465 00000000     %s  failed!.....
6701375c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6701376c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6701377c:	6f202d2d 646e6570 25287269 66202973     -- opendir(%s) f
6701378c:	656c6961 000a2164 746e6d2f 7369642f     ailed!../mnt/dis
6701379c:	612f616b 2f737070 74746573 2f676e69     ka/apps/setting/
670137ac:	65746164 7365642e 706f746b 00000000     date.desktop....
670137bc:	00000072 76207766 69737265 203a6e6f     r...fw version: 
670137cc:	000a7325 20766f4e 32203920 20373130     %s..Nov  9 2017 
670137dc:	343a3331 33343a35 00000000 20646c25     13:45:43....%ld 
670137ec:	00000042 20646c25 0000424b 20646c25     B...%ld KB..%ld 
670137fc:	0000424d 4f525245 72652852 3d6f6e72     MB..ERROR(errno=
6701380c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6701381c:	2d73252c 70202d2d 6d617261 20726574     ,%s--- paramter 
6701382c:	726f7473 20656761 61207369 4c554e20     storage is a NUL
6701383c:	6f70204c 65746e69 000a2172 74746573     L pointer!..sett
6701384c:	5f676e69 7473696c 6e656d5f 6e695f75     ing_list_menu_in
6701385c:	632e6f66 00000000 4f525245 72652852     fo.c....ERROR(er
6701386c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6701387c:	64252c73 2d73252c 69202d2d 6b6f766e     s,%d,%s--- invok
6701388c:	74732065 73667461 29732528 72726520     e statfs(%s) err
6701389c:	0a21726f 00000000 4f525245 72652852     or!.....ERROR(er
670138ac:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
670138bc:	64252c73 2d73252c 67202d2d 72207465     s,%d,%s--- get r
670138cc:	756f7365 20656372 756f7267 45522070     esource group RE
670138dc:	4e495f47 000a4f46 74746573 5f676e69     G_INFO..setting_
670138ec:	7473696c 6e656d5f 656b5f75 6f745f79     list_menu_key_to
670138fc:	632e656e 00000000 4f525245 72652852     ne.c....ERROR(er
6701390c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6701391c:	64252c73 2d73252c 67202d2d 72207465     s,%d,%s--- get r
6701392c:	756f7365 20656372 756f7267 45522070     esource group RE
6701393c:	454b5f47 4f545f59 000a454e 5f59454b     G_KEY_TONE..KEY_
6701394c:	454e4f54 00000053 6c6c616d 6620636f     TONES...malloc f
6701395c:	656c6961 000a2164 4f525245 72652852     ailed!..ERROR(er
6701396c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6701397c:	64252c73 2d73252c 67202d2d 635f7465     s,%d,%s--- get_c
6701398c:	69666e6f 46432867 48545f47 53454d45     onfig(CFG_THEMES
6701399c:	61662029 64656c69 00000a21 5f59454b     ) failed!...KEY_
670139ac:	454e4f54 4c55465f 5441504c 00000048     TONE_FULLPATH...
670139bc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
670139cc:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
670139dc:	73202d2d 63207465 69666e6f 25203a67     -- set config: %
670139ec:	61662073 64656c69 00000a21 4f525245     s failed!...ERRO
670139fc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
67013a0c:	252d6425 64252c73 2d73252c 67202d2d     %d-%s,%d,%s--- g
67013a1c:	63207465 69666e6f 25203a67 61662073     et config: %s fa
67013a2c:	64656c69 00000a21 74746573 5f676e69     iled!...setting_
67013a3c:	7473696c 6e656d5f 616c5f75 6175676e     list_menu_langua
67013a4c:	632e6567 00000000 4f525245 72652852     ge.c....ERROR(er
67013a5c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
67013a6c:	64252c73 2d73252c 67202d2d 72207465     s,%d,%s--- get r
67013a7c:	756f7365 20656372 756f7267 45522070     esource group RE
67013a8c:	414c5f47 000a474e 74746573 5f676e69     G_LANG..setting_
67013a9c:	7473696c 6e656d5f 616d5f75 632e6e69     list_menu_main.c
67013aac:	00000000 74697865 69616d20 6e656d6e     ....exit mainmen
67013abc:	00000a75 4f525245 72652852 3d6f6e72     u...ERROR(errno=
67013acc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
67013adc:	2d73252c 67202d2d 72207465 756f7365     ,%s--- get resou
67013aec:	20656372 756f7267 45522070 414d5f47     rce group REG_MA
67013afc:	4d5f4e49 0a554e45 00000000 746e6d2f     IN_MENU...../mnt
67013b0c:	7369642f 612f616b 2f737070 675f6c70     /diska/apps/pl_g
67013b1c:	72656e65 5f6c702f 656e6567 70612e72     ener/pl_gener.ap
67013b2c:	00000070 746e6d2f 7369642f 612f616b     p.../mnt/diska/a
67013b3c:	2f737070 666f7674 74657366 6f76742f     pps/tvoffset/tvo
67013b4c:	65736666 70612e74 00000070 74746573     ffset.app...sett
67013b5c:	5f676e69 7473696c 6e656d5f 6f705f75     ing_list_menu_po
67013b6c:	2e726577 00000063 4f525245 72652852     wer.c...ERROR(er
67013b7c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
67013b8c:	64252c73 2d73252c 67202d2d 72207465     s,%d,%s--- get r
67013b9c:	756f7365 20656372 756f7267 45522070     esource group RE
67013bac:	4f505f47 0a524557 00000000 69726f48     G_POWER.....Hori
67013bbc:	746e6f7a 00006c61 74726556 6c616369     zontal..Vertical
67013bcc:	00000000 74746573 5f676e69 7473696c     ....setting_list
67013bdc:	6e656d5f 63735f75 6e656572 646f6d5f     _menu_screen_mod
67013bec:	00632e65 4f525245 72652852 3d6f6e72     e.c.ERROR(errno=
67013bfc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
67013c0c:	2d73252c 67202d2d 72207465 756f7365     ,%s--- get resou
67013c1c:	20656372 756f7267 45522070 43535f47     rce group REG_SC
67013c2c:	4f4d5f52 000a4544 6f747541 00000000     R_MODE..Auto....
67013c3c:	74746573 5f676e69 7473696c 6e656d5f     setting_list_men
67013c4c:	68735f75 655f776f 63656666 00632e74     u_show_effect.c.
67013c5c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
67013c6c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
67013c7c:	67202d2d 72207465 756f7365 20656372     -- get resource 
67013c8c:	756f7267 45522070 48535f47 455f574f     group REG_SHOW_E
67013c9c:	43454646 00000a54 74746573 5f676e69     FFECT...setting_
67013cac:	7473696c 6e656d5f 68745f75 2e656d65     list_menu_theme.
67013cbc:	00000063 4f525245 72652852 3d6f6e72     c...ERROR(errno=
67013ccc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
67013cdc:	2d73252c 67202d2d 72207465 756f7365     ,%s--- get resou
67013cec:	20656372 756f7267 45522070 48545f47     rce group REG_TH
67013cfc:	0a454d45 00000000 4d454854 00005345     EME.....THEMES..
67013d0c:	004c4150 4353544e 00000000 494d4448     PAL.NTSC....HDMI
67013d1c:	00000000 50425059 00000052 74746573     ....YPBPR...sett
67013d2c:	5f676e69 7473696c 6e656d5f 76745f75     ing_list_menu_tv
67013d3c:	2e74756f 00000063 4f525245 72652852     out.c...ERROR(er
67013d4c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
67013d5c:	64252c73 2d73252c 67202d2d 72207465     s,%d,%s--- get r
67013d6c:	756f7365 20656372 756f7267 45522070     esource group RE
67013d7c:	56545f47 0a54554f 00000000 4f525245     G_TVOUT.....ERRO
67013d8c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
67013d9c:	252d6425 64252c73 2d73252c 6d202d2d     %d-%s,%d,%s--- m
67013dac:	76756e65 20776569 61657263 66206574     enuview create f
67013dbc:	656c6961 000a2164 74746573 5f676e69     ailed!..setting_
67013dcc:	7473696c 6469775f 5f746567 756e656d     list_widget_menu
67013ddc:	0000632e 4f525245 72652852 3d6f6e72     .c..ERROR(errno=
67013dec:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
67013dfc:	2d73252c 6d202d2d 76756e65 20776569     ,%s--- menuview 
67013e0c:	656c6564 66206574 216c6961 0000000a     delete fail!....
67013e1c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
67013e2c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
67013e3c:	6d202d2d 6f6c6c61 72652063 21726f72     -- malloc error!
67013e4c:	0000000a 746e6d2f 7369642f 6c2f616b     ..../mnt/diska/l
67013e5c:	612f6269 696c7070 6f732e62 00000000     ib/applib.so....
67013e6c:	746e6d2f 7369642f 6c2f616b 632f6269     /mnt/diska/lib/c
67013e7c:	6f6d6d6f 2f69756e 6d6d6f63 69756e6f     ommonui/commonui
67013e8c:	006f732e 746e6d2f 7369642f 6c2f616b     .so./mnt/diska/l
67013e9c:	662f6269 6f697375 6f732e6e 00000000     ib/fusion.so....
67013eac:	2e697567 00006f73 746e6d2f 7369642f     gui.so../mnt/dis
67013ebc:	6c2f616b 732f6269 656c7974 006f732e     ka/lib/style.so.
67013ecc:	6f637061 6769666e 006f732e 4f525245     apconfig.so.ERRO
67013edc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
67013eec:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
67013efc:	206e6570 6d6d6f63 69756e6f 62696c20     pen commonui lib
67013f0c:	72726520 00000a21 74746573 5f676e69      err!...setting_
67013f1c:	6e69616d 0000632e 4f525245 72652852     main.c..ERROR(er
67013f2c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
67013f3c:	64252c73 2d73252c 61202d2d 69207070     s,%d,%s--- app i
67013f4c:	2074696e 6f727265 000a2172 4f525245     nit error!..ERRO
67013f5c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
67013f6c:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
67013f7c:	206e6570 6c707061 6c206269 65206269     pen applib lib e
67013f8c:	0a217272 00000000 4f525245 72652852     rr!.....ERROR(er
67013f9c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
67013fac:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
67013fbc:	6c797473 696c2065 72652062 000a2172     style lib err!..
67013fcc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
67013fdc:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
67013fec:	6f202d2d 206e6570 69737566 6c206e6f     -- open fusion l
67013ffc:	65206269 0a217272 00000000 4f525245     ib err!.....ERRO
6701400c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6701401c:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
6701402c:	206e6570 20697567 2062696c 21727265     pen gui lib err!
6701403c:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
6701404c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6701405c:	2d73252c 6f202d2d 206e6570 6f637061     ,%s--- open apco
6701406c:	6769666e 62696c20 72726520 00000a21     nfig lib err!...
6701407c:	7473696c 00000000 4f525245 72652852     list....ERROR(er
6701408c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6701409c:	64252c73 2d73252c 61202d2d 696c7070     s,%d,%s--- appli
670140ac:	6e692062 65207469 726f7272 00000a21     b init error!...
670140bc:	252f7325 74732e73 00000079 6d6d6f63     %s/%s.sty...comm
670140cc:	69756e6f 00000000 74746573 00676e69     onui....setting.
670140dc:	252f7325 65722e73 00000073 74746573     %s/%s.res...sett
670140ec:	5f676e69 6e656373 696c5f65 632e7473     ing_scene_list.c
670140fc:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
6701410c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6701411c:	2d73252c 6f202d2d 206e6570 6c797473     ,%s--- open styl
6701412c:	69662065 2520656c 61662073 64656c69     e file %s failed
6701413c:	00000a21 4f525245 72652852 3d6f6e72     !...ERROR(errno=
6701414c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6701415c:	2d73252c 6f202d2d 206e6570 66207325     ,%s--- open %s f
6701416c:	656c6961 000a2164 4f525245 72652852     ailed!..ERROR(er
6701417c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6701418c:	64252c73 2d73252c 63202d2d 65736f6c     s,%d,%s--- close
6701419c:	6d6f6320 206e6f6d 74636970 20657275      common picture 
670141ac:	6f736572 65637275 72726520 0a21726f     resource error!.
670141bc:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
670141cc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
670141dc:	2d73252c 63202d2d 65736f6c 70706120     ,%s--- close app
670141ec:	63697020 65727574 73657220 6372756f      picture resourc
670141fc:	72652065 21726f72 0000000a 4f525245     e error!....ERRO
6701420c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6701421c:	252d6425 64252c73 2d73252c 6c202d2d     %d-%s,%d,%s--- l
6701422c:	2064616f 6d6d6f63 69756e6f 646e6120     oad commonui and
6701423c:	70706120 6163696c 6e6f6974 65637320      application sce
6701424c:	6620656e 656c6961 00000a64 252f7325     ne failed...%s/%
6701425c:	73255f73 7274732e 00000000 4f525245     s_%s.str....ERRO
6701426c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6701427c:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
6701428c:	65736f6c 6d6f6320 206e6f6d 69727473     lose common stri
6701429c:	7220676e 756f7365 20656372 6f727265     ng resource erro
670142ac:	000a2172 4f525245 72652852 3d6f6e72     r!..ERROR(errno=
670142bc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
670142cc:	2d73252c 63202d2d 65736f6c 70706120     ,%s--- close app
670142dc:	72747320 20676e69 6f736572 65637275      string resource
670142ec:	72726520 0a21726f 00000000 735f6762      error!.....bg_s
670142fc:	69747465 622e676e 00006e69 4f525245     etting.bin..ERRO
6701430c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6701431c:	252d6425 64252c73 2d73252c 6c202d2d     %d-%s,%d,%s--- l
6701432c:	2064616f 6f736572 73656375 69616620     oad resouces fai
6701433c:	2164656c 0000000a 4f525245 72652852     led!....ERROR(er
6701434c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6701435c:	64252c73 2d73252c 67202d2d 62207465     s,%d,%s--- get b
6701436c:	676b6361 64756f72 74696220 2070616d     ackgroud bitmap 
6701437c:	6c696166 0a216465 00000000 4f525245     failed!.....ERRO
6701438c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6701439c:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
670143ac:	206e6570 6d6d6f63 50206e6f 425f4349     pen common PIC_B
670143bc:	61662047 64656c69 00000a0a 4f525245     G failed....ERRO
670143cc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
670143dc:	252d6425 64252c73 2d73252c 67202d2d     %d-%s,%d,%s--- g
670143ec:	645f6975 65735f63 65645f74 6c756166     ui_dc_set_defaul
670143fc:	6f665f74 6166746e 66206563 656c6961     t_fontface faile
6701440c:	00000a64 4f525245 72652852 3d6f6e72     d...ERROR(errno=
6701441c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6701442c:	2d73252c 63202d2d 206c6c61 5f697567     ,%s--- call gui_
6701443c:	61657263 665f6574 20746e6f 6c696166     create_font fail
6701444c:	000a6465 52455355 4e4f465f 41565f54     ed..USER_FONT_VA
6701445c:	0044494c 4f525245 72652852 3d6f6e72     LID.ERROR(errno=
6701446c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6701447c:	2d73252c 63202d2d 74616572 6f762065     ,%s--- create vo
6701448c:	656d756c 20726162 6f727265 00000a72     lumebar error...
6701449c:	746e6d2f 7369642f 612f616b 2f737070     /mnt/diska/apps/
670144ac:	666e6f63 612e6769 00007070 4f525245     config.app..ERRO
670144bc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
670144cc:	252d6425 64252c73 2d73252c 73202d2d     %d-%s,%d,%s--- s
670144dc:	20646e65 636e7973 67736d20 206f7420     end sync msg to 
670144ec:	666e6f63 74206769 6e75206f 20746573     config to unset 
670144fc:	61666564 20746c75 746e6f66 69616620     default font fai
6701450c:	2164656c 0000000a 4f525245 72652852     led!....ERROR(er
6701451c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6701452c:	64252c73 2d73252c 73202d2d 20646e65     s,%d,%s--- send 
6701453c:	636e7973 67736d20 206f7420 666e6f63     sync msg to conf
6701454c:	74206769 6572206f 20746573 61666564     ig to reset defa
6701455c:	20746c75 746e6f66 69616620 2164656c     ult font failed!
6701456c:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
6701457c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6701458c:	2d73252c 73202d2d 656e6563 696e6920     ,%s--- scene ini
6701459c:	72652074 21726f72 00000a0a 4f525245     t error!....ERRO
670145ac:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
670145bc:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
670145cc:	74616572 65682065 61626461 61662072     reate headbar fa
670145dc:	64656c69 00000a21 4f525245 72652852     iled!...ERROR(er
670145ec:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
670145fc:	64252c73 2d73252c 63202d2d 206c6c61     s,%d,%s--- call 
6701460c:	5f697567 635f6d77 74616572 69775f65     gui_wm_create_wi
6701461c:	776f646e 69616620 0a64656c 00000000     ndow failed.....
6701462c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6701463c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6701464c:	72202d2d 20646165 666e6f63 66206769     -- read config f
6701465c:	656c6961 000a2164 4f525245 72652852     ailed!..ERROR(er
6701466c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6701467c:	64252c73 2d73252c 63202d2d 74616572     s,%d,%s--- creat
6701468c:	69772065 74656764 6e656d20 61662075     e widget menu fa
6701469c:	64656c69 00000a21 4f525245 72652852     iled!...ERROR(er
670146ac:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
670146bc:	64252c73 2d73252c 63202d2d 74616572     s,%d,%s--- creat
670146cc:	736d2065 786f6267 69616620 2164656c     e msgbox failed!
670146dc:	0000000a 54495845 74657320 676e6974     ....EXIT setting
670146ec:	50504120 000a3220 4f525245 72652852      APP 2..ERROR(er
670146fc:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6701470c:	64252c73 2d73252c 73202d2d 656e6563     s,%d,%s--- scene
6701471c:	6e656d20 78652075 65207469 726f7272      menu exit error
6701472c:	00000a21 6f746e69 7070615f 616c665f     !...into_app_fla
6701473c:	2c303d67 72746e65 61705f79 253d6d72     g=0,entry_parm=%
6701474c:	00000a64 6362696c 2e73665f 00006f73     d...libc_fs.so..
6701475c:	6362696c 2e73665f 6f206f73 206e6570     libc_fs.so open 
6701476c:	6f727265 00000a72 6f727265 25202172     error...error! %
6701477c:	64252c73 b7dece3a b5d2d5a8 697028bd     s,%d:........(pi
6701478c:	253d3d64 c4b52964 ccb3f8bd b9b9e1bd     d==%d)..........
6701479c:	000ae5cc 6f727265 25202172 64252c73     ....error! %s,%d
670147ac:	b3f8bd3a bdb4b4cc b0a7caa8 727265dc     :............err
670147bc:	253d6f6e 00000a64 6f727265 25202172     no=%d...error! %
670147cc:	64252c73 b4d1d23a cfbdb5ef d6b3cdb5     s,%d:...........
670147dc:	b5d6b3a7 b4eed7c4 b3f8bdf3 0afdcacc     ................
670147ec:	00000000 33323130 37363534 62613938     ....0123456789ab
670147fc:	66656463 6a696867 6e6d6c6b 7271706f     cdefghijklmnopqr
6701480c:	76757473 7a797877 00000000 33323130     stuvwxyz....0123
6701481c:	37363534 42413938 46454443 4a494847     456789ABCDEFGHIJ
6701482c:	4e4d4c4b 5251504f 56555453 5a595857     KLMNOPQRSTUVWXYZ
6701483c:	00000000 4c554e3c                        ....<NULL>.

Disassembly of section .fini:

67014848 <_fini>:
67014848:	27bdffe0 	addiu	sp,sp,-32
6701484c:	afbf0014 	sw	ra,20(sp)
67014850:	0dc041c2 	jal	67010708 <__do_global_dtors_aux>
67014854:	00000000 	nop
67014858:	8fbf0014 	lw	ra,20(sp)
6701485c:	27bd0020 	addiu	sp,sp,32
67014860:	03e00008 	jr	ra
67014864:	00000000 	nop
