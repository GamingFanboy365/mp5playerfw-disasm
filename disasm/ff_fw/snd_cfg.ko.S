# snd_cfg.ko
# sha256 00e1015e9e2f69c3e6e11b4898083a82df0a4a4a034c563246cfa2b63399c828
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0xcb00101c
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         0000101a  cb000000  cb000000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .init         0000007c  cb00101c  cb00101c  00001090  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         0000002c  cb001098  cb001098  0000110c  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 __ksymtab_strings 0000005c  cb0010c4  cb0010c4  00001138  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   4 __ksymtab     00000028  cb001120  cb001120  00001194  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   5 .data         00000058  cb002000  cb002000  000011bc  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .gnu.linkonce.this_module 0000008c  cb002058  cb002058  00001214  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   7 .bss          00000034  cb0020e4  cb0020e4  000012a0  2**2
#                   ALLOC
#   8 .reginfo      00000018  00000000  00000000  000012a0  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   9 .pdr          000003e0  00000000  00000000  000012b8  2**2
#                   CONTENTS, READONLY
#  10 .mdebug.abi32 00000000  00000000  00000000  00001698  2**0
#                   CONTENTS, READONLY
#  11 .debug_abbrev 0000063b  00000000  00000000  00001698  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_info   00002a1b  00000000  00000000  00001cd3  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_line   00000acb  00000000  00000000  000046ee  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_pubnames 000002ad  00000000  00000000  000051b9  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_str    00000aad  00000000  00000000  00005466  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .comment      000000d7  00000000  00000000  00005f13  2**0
#                   CONTENTS, READONLY
#  17 .debug_frame  000001bc  00000000  00000000  00005fec  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  18 .debug_aranges 00000090  00000000  00000000  000061a8  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  19 .debug_ranges 000001e8  00000000  00000000  00006238  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS



Disassembly of section .text:

cb000000 <snd_cfg_open>:
cb000000:	0ac00108 	j	cb000420 <act_snd_cfg_open>
cb000004:	00000000 	nop

cb000008 <snd_cfg_release>:
cb000008:	0ac00142 	j	cb000508 <act_snd_cfg_release>
cb00000c:	00000000 	nop

cb000010 <snd_cfg_ioctl>:
cb000010:	00c02021 	move	a0,a2
cb000014:	0ac0011a 	j	cb000468 <act_snd_cfg_ioctl>
cb000018:	00e02821 	move	a1,a3

cb00001c <spi0_write_reg>:
cb00001c:	27bdfff8 	addiu	sp,sp,-8
cb000020:	afa00000 	sw	zero,0(sp)
cb000024:	3c05b025 	lui	a1,0xb025
cb000028:	8ca60000 	lw	a2,0(a1)
cb00002c:	3c080fff 	lui	t0,0xfff
cb000030:	3507ffef 	ori	a3,t0,0xffef
cb000034:	00c71824 	and	v1,a2,a3
cb000038:	34a20010 	ori	v0,a1,0x10
cb00003c:	3c06b025 	lui	a2,0xb025
cb000040:	aca30000 	sw	v1,0(a1)
cb000044:	ac440000 	sw	a0,0(v0)
cb000048:	34c40008 	ori	a0,a2,0x8
cb00004c:	8c8b0000 	lw	t3,0(a0)
cb000050:	afab0000 	sw	t3,0(sp)
cb000054:	8faa0000 	lw	t2,0(sp)
cb000058:	31490004 	andi	t1,t2,0x4
cb00005c:	1120fffb 	beqz	t1,cb00004c <spi0_write_reg+0x30>
cb000060:	00000000 	nop
cb000064:	8c8d0000 	lw	t5,0(a0)
cb000068:	27bd0008 	addiu	sp,sp,8
cb00006c:	ac8d0000 	sw	t5,0(a0)
cb000070:	8ccc0000 	lw	t4,0(a2)
cb000074:	35840010 	ori	a0,t4,0x10
cb000078:	acc40000 	sw	a0,0(a2)
cb00007c:	03e00008 	jr	ra
cb000080:	00000000 	nop

cb000084 <spi1_write_reg>:
cb000084:	3c08b025 	lui	t0,0xb025
cb000088:	27bdfff8 	addiu	sp,sp,-8
cb00008c:	afa00000 	sw	zero,0(sp)
cb000090:	350e8000 	ori	t6,t0,0x8000
cb000094:	8dd80000 	lw	t8,0(t6)
cb000098:	3c070fff 	lui	a3,0xfff
cb00009c:	34f9ffef 	ori	t9,a3,0xffef
cb0000a0:	03197824 	and	t7,t8,t9
cb0000a4:	adcf0000 	sw	t7,0(t6)
cb0000a8:	3c0ab01c 	lui	t2,0xb01c
cb0000ac:	8d4c0000 	lw	t4,0(t2)
cb0000b0:	3c0d0200 	lui	t5,0x200
cb0000b4:	018d5825 	or	t3,t4,t5
cb0000b8:	ad4b0000 	sw	t3,0(t2)
cb0000bc:	35450008 	ori	a1,t2,0x8
cb0000c0:	8ca60000 	lw	a2,0(a1)
cb0000c4:	3c09fdff 	lui	t1,0xfdff
cb0000c8:	3522ffff 	ori	v0,t1,0xffff
cb0000cc:	00c21824 	and	v1,a2,v0
cb0000d0:	35078010 	ori	a3,t0,0x8010
cb0000d4:	3c06b025 	lui	a2,0xb025
cb0000d8:	aca30000 	sw	v1,0(a1)
cb0000dc:	ace40000 	sw	a0,0(a3)
cb0000e0:	34c48008 	ori	a0,a2,0x8008
cb0000e4:	8c880000 	lw	t0,0(a0)
cb0000e8:	afa80000 	sw	t0,0(sp)
cb0000ec:	8fa30000 	lw	v1,0(sp)
cb0000f0:	30650004 	andi	a1,v1,0x4
cb0000f4:	10a0fffb 	beqz	a1,cb0000e4 <spi1_write_reg+0x60>
cb0000f8:	00000000 	nop
cb0000fc:	8c8e0000 	lw	t6,0(a0)
cb000100:	3c0db01c 	lui	t5,0xb01c
cb000104:	ac8e0000 	sw	t6,0(a0)
cb000108:	35a90008 	ori	t1,t5,0x8
cb00010c:	8d2b0000 	lw	t3,0(t1)
cb000110:	3c0c0200 	lui	t4,0x200
cb000114:	016c5025 	or	t2,t3,t4
cb000118:	34c48000 	ori	a0,a2,0x8000
cb00011c:	ad2a0000 	sw	t2,0(t1)
cb000120:	8c820000 	lw	v0,0(a0)
cb000124:	27bd0008 	addiu	sp,sp,8
cb000128:	34460010 	ori	a2,v0,0x10
cb00012c:	ac860000 	sw	a2,0(a0)
cb000130:	03e00008 	jr	ra
cb000134:	00000000 	nop

cb000138 <snd_cfg_i2s>:
cb000138:	27bdffe8 	addiu	sp,sp,-24
cb00013c:	afb00010 	sw	s0,16(sp)
cb000140:	afbf0014 	sw	ra,20(sp)
cb000144:	3c02cb00 	lui	v0,0xcb00
cb000148:	8c432020 	lw	v1,8224(v0)
cb00014c:	14600012 	bnez	v1,cb000198 <snd_cfg_i2s+0x60>
cb000150:	00808021 	move	s0,a0
cb000154:	0ec003b4 	jal	cb000ed0 <enable_module_clk>
cb000158:	24040020 	li	a0,32
cb00015c:	24040020 	li	a0,32
cb000160:	00002821 	move	a1,zero
cb000164:	00003021 	move	a2,zero
cb000168:	0ec003ae 	jal	cb000eb8 <multip_get_pinowner>
cb00016c:	00003821 	move	a3,zero
cb000170:	10400015 	beqz	v0,cb0001c8 <snd_cfg_i2s+0x90>
cb000174:	3c08b025 	lui	t0,0xb025
cb000178:	3c04cb00 	lui	a0,0xcb00
cb00017c:	0ec00397 	jal	cb000e5c <printf>
cb000180:	24840f38 	addiu	a0,a0,3896
cb000184:	8fbf0014 	lw	ra,20(sp)
cb000188:	8fb00010 	lw	s0,16(sp)
cb00018c:	2402ffff 	li	v0,-1
cb000190:	03e00008 	jr	ra
cb000194:	27bd0018 	addiu	sp,sp,24
cb000198:	24040021 	li	a0,33
cb00019c:	00002821 	move	a1,zero
cb0001a0:	00003021 	move	a2,zero
cb0001a4:	0ec003ae 	jal	cb000eb8 <multip_get_pinowner>
cb0001a8:	00003821 	move	a3,zero
cb0001ac:	10400022 	beqz	v0,cb000238 <snd_cfg_i2s+0x100>
cb0001b0:	2403ffff 	li	v1,-1
cb0001b4:	00601021 	move	v0,v1
cb0001b8:	8fbf0014 	lw	ra,20(sp)
cb0001bc:	8fb00010 	lw	s0,16(sp)
cb0001c0:	03e00008 	jr	ra
cb0001c4:	27bd0018 	addiu	sp,sp,24
cb0001c8:	3c0a0004 	lui	t2,0x4
cb0001cc:	350b0004 	ori	t3,t0,0x4
cb0001d0:	240c0005 	li	t4,5
cb0001d4:	354901d0 	ori	t1,t2,0x1d0
cb0001d8:	ad6c0000 	sw	t4,0(t3)
cb0001dc:	35060008 	ori	a2,t0,0x8
cb0001e0:	ad090000 	sw	t1,0(t0)
cb0001e4:	8cc70000 	lw	a3,0(a2)
cb0001e8:	24043e1f 	li	a0,15903
cb0001ec:	acc70000 	sw	a3,0(a2)
cb0001f0:	0ec00007 	jal	cb00001c <spi0_write_reg>
cb0001f4:	00000000 	nop
cb0001f8:	24050007 	li	a1,7
cb0001fc:	12050002 	beq	s0,a1,cb000208 <snd_cfg_i2s+0xd0>
cb000200:	24040632 	li	a0,1586
cb000204:	24040633 	li	a0,1587
cb000208:	0ec00007 	jal	cb00001c <spi0_write_reg>
cb00020c:	00000000 	nop
cb000210:	0ec003b7 	jal	cb000edc <disable_module_clk>
cb000214:	24040020 	li	a0,32
cb000218:	24040020 	li	a0,32
cb00021c:	0ec003b1 	jal	cb000ec4 <multip_release_pinowner>
cb000220:	00002821 	move	a1,zero
cb000224:	8fbf0014 	lw	ra,20(sp)
cb000228:	8fb00010 	lw	s0,16(sp)
cb00022c:	00001021 	move	v0,zero
cb000230:	03e00008 	jr	ra
cb000234:	27bd0018 	addiu	sp,sp,24
cb000238:	0ec003a9 	jal	cb000ea4 <os_cpu_save_sr>
cb00023c:	00000000 	nop
cb000240:	3c09b01c 	lui	t1,0xb01c
cb000244:	352a000c 	ori	t2,t1,0xc
cb000248:	8d4c0000 	lw	t4,0(t2)
cb00024c:	3c0dff3f 	lui	t5,0xff3f
cb000250:	35a5ffff 	ori	a1,t5,0xffff
cb000254:	01855824 	and	t3,t4,a1
cb000258:	ad4b0000 	sw	t3,0(t2)
cb00025c:	35260014 	ori	a2,t1,0x14
cb000260:	8cc80000 	lw	t0,0(a2)
cb000264:	00402021 	move	a0,v0
cb000268:	01053824 	and	a3,t0,a1
cb00026c:	acc70000 	sw	a3,0(a2)
cb000270:	0ec0039a 	jal	cb000e68 <os_cpu_store_sr>
cb000274:	00000000 	nop
cb000278:	0ec003b4 	jal	cb000ed0 <enable_module_clk>
cb00027c:	24040021 	li	a0,33
cb000280:	3c18b025 	lui	t8,0xb025
cb000284:	3c030004 	lui	v1,0x4
cb000288:	37028004 	ori	v0,t8,0x8004
cb00028c:	37198000 	ori	t9,t8,0x8000
cb000290:	24040005 	li	a0,5
cb000294:	347f01d0 	ori	ra,v1,0x1d0
cb000298:	ac440000 	sw	a0,0(v0)
cb00029c:	370e8008 	ori	t6,t8,0x8008
cb0002a0:	af3f0000 	sw	ra,0(t9)
cb0002a4:	8dcf0000 	lw	t7,0(t6)
cb0002a8:	24043e1f 	li	a0,15903
cb0002ac:	adcf0000 	sw	t7,0(t6)
cb0002b0:	0ec00021 	jal	cb000084 <spi1_write_reg>
cb0002b4:	00000000 	nop
cb0002b8:	240d0007 	li	t5,7
cb0002bc:	120d0002 	beq	s0,t5,cb0002c8 <snd_cfg_i2s+0x190>
cb0002c0:	24040632 	li	a0,1586
cb0002c4:	24040633 	li	a0,1587
cb0002c8:	0ec00021 	jal	cb000084 <spi1_write_reg>
cb0002cc:	00000000 	nop
cb0002d0:	24040021 	li	a0,33
cb0002d4:	0ec003b1 	jal	cb000ec4 <multip_release_pinowner>
cb0002d8:	00002821 	move	a1,zero
cb0002dc:	0ec003b7 	jal	cb000edc <disable_module_clk>
cb0002e0:	24040021 	li	a0,33
cb0002e4:	00001821 	move	v1,zero
cb0002e8:	1000ffb3 	b	cb0001b8 <snd_cfg_i2s+0x80>
cb0002ec:	00601021 	move	v0,v1

cb0002f0 <_set_speaker_gpio>:
cb0002f0:	03e00008 	jr	ra
cb0002f4:	00000000 	nop

cb0002f8 <_get_gpio_from_cfg>:
cb0002f8:	27bdffd8 	addiu	sp,sp,-40
cb0002fc:	afbf0020 	sw	ra,32(sp)
cb000300:	3c03cb00 	lui	v1,0xcb00
cb000304:	8c6220fc 	lw	v0,8444(v1)
cb000308:	10400004 	beqz	v0,cb00031c <_get_gpio_from_cfg+0x24>
cb00030c:	3c05cb00 	lui	a1,0xcb00
cb000310:	8fbf0020 	lw	ra,32(sp)
cb000314:	03e00008 	jr	ra
cb000318:	27bd0028 	addiu	sp,sp,40
cb00031c:	24070001 	li	a3,1
cb000320:	24a50f68 	addiu	a1,a1,3944
cb000324:	2404001a 	li	a0,26
cb000328:	27a60010 	addiu	a2,sp,16
cb00032c:	0ec003ba 	jal	cb000ee8 <get_gpio>
cb000330:	ac6720fc 	sw	a3,8444(v1)
cb000334:	10400034 	beqz	v0,cb000408 <_get_gpio_from_cfg+0x110>
cb000338:	83a60014 	lb	a2,20(sp)
cb00033c:	3c09cb00 	lui	t1,0xcb00
cb000340:	25250f74 	addiu	a1,t1,3956
cb000344:	2404001a 	li	a0,26
cb000348:	0ec003ba 	jal	cb000ee8 <get_gpio>
cb00034c:	27a60010 	addiu	a2,sp,16
cb000350:	14400007 	bnez	v0,cb000370 <_get_gpio_from_cfg+0x78>
cb000354:	3c0ecb00 	lui	t6,0xcb00
cb000358:	83ab0014 	lb	t3,20(sp)
cb00035c:	8fad0010 	lw	t5,16(sp)
cb000360:	3c0ccb00 	lui	t4,0xcb00
cb000364:	3c0acb00 	lui	t2,0xcb00
cb000368:	ad8d20f0 	sw	t5,8432(t4)
cb00036c:	ad4b2050 	sw	t3,8272(t2)
cb000370:	25c50f80 	addiu	a1,t6,3968
cb000374:	2404001a 	li	a0,26
cb000378:	0ec003ba 	jal	cb000ee8 <get_gpio>
cb00037c:	27a60010 	addiu	a2,sp,16
cb000380:	14400007 	bnez	v0,cb0003a0 <_get_gpio_from_cfg+0xa8>
cb000384:	3c02cb00 	lui	v0,0xcb00
cb000388:	83b80014 	lb	t8,20(sp)
cb00038c:	8fbf0010 	lw	ra,16(sp)
cb000390:	3c19cb00 	lui	t9,0xcb00
cb000394:	3c0fcb00 	lui	t7,0xcb00
cb000398:	af3f20ec 	sw	ra,8428(t9)
cb00039c:	adf8204c 	sw	t8,8268(t7)
cb0003a0:	24450f8c 	addiu	a1,v0,3980
cb0003a4:	2404001a 	li	a0,26
cb0003a8:	0ec003ba 	jal	cb000ee8 <get_gpio>
cb0003ac:	27a60010 	addiu	a2,sp,16
cb0003b0:	14400007 	bnez	v0,cb0003d0 <_get_gpio_from_cfg+0xd8>
cb0003b4:	3c08cb00 	lui	t0,0xcb00
cb0003b8:	83a50014 	lb	a1,20(sp)
cb0003bc:	8fa60010 	lw	a2,16(sp)
cb0003c0:	3c03cb00 	lui	v1,0xcb00
cb0003c4:	3c07cb00 	lui	a3,0xcb00
cb0003c8:	ac6620e8 	sw	a2,8424(v1)
cb0003cc:	ace52048 	sw	a1,8264(a3)
cb0003d0:	25050f98 	addiu	a1,t0,3992
cb0003d4:	2404001a 	li	a0,26
cb0003d8:	0ec003ba 	jal	cb000ee8 <get_gpio>
cb0003dc:	27a60010 	addiu	a2,sp,16
cb0003e0:	1440ffcc 	bnez	v0,cb000314 <_get_gpio_from_cfg+0x1c>
cb0003e4:	8fbf0020 	lw	ra,32(sp)
cb0003e8:	83a90014 	lb	t1,20(sp)
cb0003ec:	8fab0010 	lw	t3,16(sp)
cb0003f0:	3c0acb00 	lui	t2,0xcb00
cb0003f4:	3c04cb00 	lui	a0,0xcb00
cb0003f8:	27bd0028 	addiu	sp,sp,40
cb0003fc:	ad4b20e4 	sw	t3,8420(t2)
cb000400:	03e00008 	jr	ra
cb000404:	ac892044 	sw	t1,8260(a0)
cb000408:	8fa40010 	lw	a0,16(sp)
cb00040c:	3c08cb00 	lui	t0,0xcb00
cb000410:	3c03cb00 	lui	v1,0xcb00
cb000414:	ad0420f8 	sw	a0,8440(t0)
cb000418:	1000ffc8 	b	cb00033c <_get_gpio_from_cfg+0x44>
cb00041c:	ac662054 	sw	a2,8276(v1)

cb000420 <act_snd_cfg_open>:
cb000420:	27bdffe8 	addiu	sp,sp,-24
cb000424:	3c02cb00 	lui	v0,0xcb00
cb000428:	afbf0010 	sw	ra,16(sp)
cb00042c:	8c4520f4 	lw	a1,8436(v0)
cb000430:	24040001 	li	a0,1
cb000434:	24a30001 	addiu	v1,a1,1
cb000438:	10640005 	beq	v1,a0,cb000450 <act_snd_cfg_open+0x30>
cb00043c:	ac4320f4 	sw	v1,8436(v0)
cb000440:	8fbf0010 	lw	ra,16(sp)
cb000444:	00001021 	move	v0,zero
cb000448:	03e00008 	jr	ra
cb00044c:	27bd0018 	addiu	sp,sp,24
cb000450:	0ec000be 	jal	cb0002f8 <_get_gpio_from_cfg>
cb000454:	00000000 	nop
cb000458:	8fbf0010 	lw	ra,16(sp)
cb00045c:	00001021 	move	v0,zero
cb000460:	03e00008 	jr	ra
cb000464:	27bd0018 	addiu	sp,sp,24

cb000468 <act_snd_cfg_ioctl>:
cb000468:	27bdffd8 	addiu	sp,sp,-40
cb00046c:	afb1001c 	sw	s1,28(sp)
cb000470:	afb00018 	sw	s0,24(sp)
cb000474:	00a08821 	move	s1,a1
cb000478:	00808021 	move	s0,a0
cb00047c:	3c05cb00 	lui	a1,0xcb00
cb000480:	3c04cb00 	lui	a0,0xcb00
cb000484:	24840fb4 	addiu	a0,a0,4020
cb000488:	24a50fa4 	addiu	a1,a1,4004
cb00048c:	24060080 	li	a2,128
cb000490:	02003821 	move	a3,s0
cb000494:	afbf0020 	sw	ra,32(sp)
cb000498:	0ec00397 	jal	cb000e5c <printf>
cb00049c:	afb10010 	sw	s1,16(sp)
cb0004a0:	24024801 	li	v0,18433
cb0004a4:	1602000e 	bne	s0,v0,cb0004e0 <act_snd_cfg_ioctl+0x78>
cb0004a8:	2404ffff 	li	a0,-1
cb0004ac:	2623fffd 	addiu	v1,s1,-3
cb0004b0:	2c660007 	sltiu	a2,v1,7
cb0004b4:	10c0000a 	beqz	a2,cb0004e0 <act_snd_cfg_ioctl+0x78>
cb0004b8:	3c0acb00 	lui	t2,0xcb00
cb0004bc:	00034080 	sll	t0,v1,0x2
cb0004c0:	25490ef4 	addiu	t1,t2,3828
cb0004c4:	01093821 	addu	a3,t0,t1
cb0004c8:	8ce30000 	lw	v1,0(a3)
cb0004cc:	00600008 	jr	v1
cb0004d0:	00000000 	nop
cb0004d4:	0ec00392 	jal	cb000e48 <snd_cfg_spdif>
cb0004d8:	00000000 	nop
cb0004dc:	00002021 	move	a0,zero
cb0004e0:	8fbf0020 	lw	ra,32(sp)
cb0004e4:	8fb1001c 	lw	s1,28(sp)
cb0004e8:	8fb00018 	lw	s0,24(sp)
cb0004ec:	00801021 	move	v0,a0
cb0004f0:	03e00008 	jr	ra
cb0004f4:	27bd0028 	addiu	sp,sp,40
cb0004f8:	0ec0004e 	jal	cb000138 <snd_cfg_i2s>
cb0004fc:	02202021 	move	a0,s1
cb000500:	1000fff7 	b	cb0004e0 <act_snd_cfg_ioctl+0x78>
cb000504:	00002021 	move	a0,zero

cb000508 <act_snd_cfg_release>:
cb000508:	27bdffe8 	addiu	sp,sp,-24
cb00050c:	3c03cb00 	lui	v1,0xcb00
cb000510:	afbf0010 	sw	ra,16(sp)
cb000514:	8c6520f4 	lw	a1,8436(v1)
cb000518:	3c04cb00 	lui	a0,0xcb00
cb00051c:	24a2ffff 	addiu	v0,a1,-1
cb000520:	ac6220f4 	sw	v0,8436(v1)
cb000524:	24840fcc 	addiu	a0,a0,4044
cb000528:	04400005 	bltz	v0,cb000540 <act_snd_cfg_release+0x38>
cb00052c:	00001821 	move	v1,zero
cb000530:	8fbf0010 	lw	ra,16(sp)
cb000534:	00601021 	move	v0,v1
cb000538:	03e00008 	jr	ra
cb00053c:	27bd0018 	addiu	sp,sp,24
cb000540:	0ec00397 	jal	cb000e5c <printf>
cb000544:	00000000 	nop
cb000548:	2403ffff 	li	v1,-1
cb00054c:	8fbf0010 	lw	ra,16(sp)
cb000550:	00601021 	move	v0,v1
cb000554:	03e00008 	jr	ra
cb000558:	27bd0018 	addiu	sp,sp,24

cb00055c <snd_cfg_suspend>:
cb00055c:	03e00008 	jr	ra
cb000560:	00001021 	move	v0,zero

cb000564 <snd_cfg_resume>:
cb000564:	03e00008 	jr	ra
cb000568:	00001021 	move	v0,zero

cb00056c <set_extpa_state>:
cb00056c:	3c0ab01c 	lui	t2,0xb01c
cb000570:	3545000c 	ori	a1,t2,0xc
cb000574:	8cac0000 	lw	t4,0(a1)
cb000578:	3c090010 	lui	t1,0x10
cb00057c:	00093027 	nor	a2,zero,t1
cb000580:	01865824 	and	t3,t4,a2
cb000584:	acab0000 	sw	t3,0(a1)
cb000588:	35440010 	ori	a0,t2,0x10
cb00058c:	8c880000 	lw	t0,0(a0)
cb000590:	01093825 	or	a3,t0,t1
cb000594:	ac870000 	sw	a3,0(a0)
cb000598:	8ca20000 	lw	v0,0(a1)
cb00059c:	00461824 	and	v1,v0,a2
cb0005a0:	aca30000 	sw	v1,0(a1)
cb0005a4:	03e00008 	jr	ra
cb0005a8:	00000000 	nop

cb0005ac <set_sdm_state>:
cb0005ac:	27bdffe8 	addiu	sp,sp,-24
cb0005b0:	afb00010 	sw	s0,16(sp)
cb0005b4:	afbf0014 	sw	ra,20(sp)
cb0005b8:	0ec000be 	jal	cb0002f8 <_get_gpio_from_cfg>
cb0005bc:	00808021 	move	s0,a0
cb0005c0:	12000006 	beqz	s0,cb0005dc <set_sdm_state+0x30>
cb0005c4:	24070001 	li	a3,1
cb0005c8:	1207005e 	beq	s0,a3,cb000744 <set_sdm_state+0x198>
cb0005cc:	8fbf0014 	lw	ra,20(sp)
cb0005d0:	8fb00010 	lw	s0,16(sp)
cb0005d4:	03e00008 	jr	ra
cb0005d8:	27bd0018 	addiu	sp,sp,24
cb0005dc:	0ec003a9 	jal	cb000ea4 <os_cpu_save_sr>
cb0005e0:	00000000 	nop
cb0005e4:	3c04cb00 	lui	a0,0xcb00
cb0005e8:	8c862050 	lw	a2,8272(a0)
cb0005ec:	00403821 	move	a3,v0
cb0005f0:	2cc30020 	sltiu	v1,a2,32
cb0005f4:	3c02cb00 	lui	v0,0xcb00
cb0005f8:	146000a7 	bnez	v1,cb000898 <set_sdm_state+0x2ec>
cb0005fc:	8c4520f0 	lw	a1,8432(v0)
cb000600:	2ccf0020 	sltiu	t7,a2,32
cb000604:	11e00008 	beqz	t7,cb000628 <set_sdm_state+0x7c>
cb000608:	3c03cb00 	lui	v1,0xcb00
cb00060c:	24030001 	li	v1,1
cb000610:	10a300f0 	beq	a1,v1,cb0009d4 <set_sdm_state+0x428>
cb000614:	24040002 	li	a0,2
cb000618:	10a4014d 	beq	a1,a0,cb000b50 <set_sdm_state+0x5a4>
cb00061c:	240e0003 	li	t6,3
cb000620:	10ae01aa 	beq	a1,t6,cb000ccc <set_sdm_state+0x720>
cb000624:	3c03cb00 	lui	v1,0xcb00
cb000628:	8c66204c 	lw	a2,8268(v1)
cb00062c:	3c02cb00 	lui	v0,0xcb00
cb000630:	2cc40020 	sltiu	a0,a2,32
cb000634:	10800008 	beqz	a0,cb000658 <set_sdm_state+0xac>
cb000638:	8c4520ec 	lw	a1,8428(v0)
cb00063c:	24030001 	li	v1,1
cb000640:	10a3012e 	beq	a1,v1,cb000afc <set_sdm_state+0x550>
cb000644:	240d0002 	li	t5,2
cb000648:	10ad0178 	beq	a1,t5,cb000c2c <set_sdm_state+0x680>
cb00064c:	24020003 	li	v0,3
cb000650:	10a201c3 	beq	a1,v0,cb000d60 <set_sdm_state+0x7b4>
cb000654:	00000000 	nop
cb000658:	2ccf0020 	sltiu	t7,a2,32
cb00065c:	11e00008 	beqz	t7,cb000680 <set_sdm_state+0xd4>
cb000660:	3c08cb00 	lui	t0,0xcb00
cb000664:	24030001 	li	v1,1
cb000668:	10a300f4 	beq	a1,v1,cb000a3c <set_sdm_state+0x490>
cb00066c:	24020002 	li	v0,2
cb000670:	10a2012a 	beq	a1,v0,cb000b1c <set_sdm_state+0x570>
cb000674:	240e0003 	li	t6,3
cb000678:	10ae0189 	beq	a1,t6,cb000ca0 <set_sdm_state+0x6f4>
cb00067c:	3c08cb00 	lui	t0,0xcb00
cb000680:	8d062048 	lw	a2,8264(t0)
cb000684:	3c02cb00 	lui	v0,0xcb00
cb000688:	2cc40020 	sltiu	a0,a2,32
cb00068c:	10800008 	beqz	a0,cb0006b0 <set_sdm_state+0x104>
cb000690:	8c4520e8 	lw	a1,8424(v0)
cb000694:	24030001 	li	v1,1
cb000698:	10a30100 	beq	a1,v1,cb000a9c <set_sdm_state+0x4f0>
cb00069c:	240e0002 	li	t6,2
cb0006a0:	10ae016b 	beq	a1,t6,cb000c50 <set_sdm_state+0x6a4>
cb0006a4:	24020003 	li	v0,3
cb0006a8:	10a20193 	beq	a1,v0,cb000cf8 <set_sdm_state+0x74c>
cb0006ac:	00000000 	nop
cb0006b0:	2cd80020 	sltiu	t8,a2,32
cb0006b4:	13000008 	beqz	t8,cb0006d8 <set_sdm_state+0x12c>
cb0006b8:	3c08cb00 	lui	t0,0xcb00
cb0006bc:	24030001 	li	v1,1
cb0006c0:	10a300ea 	beq	a1,v1,cb000a6c <set_sdm_state+0x4c0>
cb0006c4:	24020002 	li	v0,2
cb0006c8:	10a2013b 	beq	a1,v0,cb000bb8 <set_sdm_state+0x60c>
cb0006cc:	240f0003 	li	t7,3
cb0006d0:	10af0168 	beq	a1,t7,cb000c74 <set_sdm_state+0x6c8>
cb0006d4:	3c08cb00 	lui	t0,0xcb00
cb0006d8:	8d062044 	lw	a2,8260(t0)
cb0006dc:	3c02cb00 	lui	v0,0xcb00
cb0006e0:	2cc30020 	sltiu	v1,a2,32
cb0006e4:	10600009 	beqz	v1,cb00070c <set_sdm_state+0x160>
cb0006e8:	8c4520e4 	lw	a1,8420(v0)
cb0006ec:	24030001 	li	v1,1
cb0006f0:	10a300f2 	beq	a1,v1,cb000abc <set_sdm_state+0x510>
cb0006f4:	240e0002 	li	t6,2
cb0006f8:	50ae013c 	beql	a1,t6,cb000bec <set_sdm_state+0x640>
cb0006fc:	3c02b01c 	lui	v0,0xb01c
cb000700:	24030003 	li	v1,3
cb000704:	10a30189 	beq	a1,v1,cb000d2c <set_sdm_state+0x780>
cb000708:	00000000 	nop
cb00070c:	2cd80020 	sltiu	t8,a2,32
cb000710:	13000007 	beqz	t8,cb000730 <set_sdm_state+0x184>
cb000714:	24030001 	li	v1,1
cb000718:	10a300ba 	beq	a1,v1,cb000a04 <set_sdm_state+0x458>
cb00071c:	24080002 	li	t0,2
cb000720:	10a80118 	beq	a1,t0,cb000b84 <set_sdm_state+0x5d8>
cb000724:	240f0003 	li	t7,3
cb000728:	10af006f 	beq	a1,t7,cb0008e8 <set_sdm_state+0x33c>
cb00072c:	00000000 	nop
cb000730:	0ec0039a 	jal	cb000e68 <os_cpu_store_sr>
cb000734:	00e02021 	move	a0,a3
cb000738:	24070001 	li	a3,1
cb00073c:	1607ffa4 	bne	s0,a3,cb0005d0 <set_sdm_state+0x24>
cb000740:	8fbf0014 	lw	ra,20(sp)
cb000744:	0ec003a9 	jal	cb000ea4 <os_cpu_save_sr>
cb000748:	00000000 	nop
cb00074c:	3c03cb00 	lui	v1,0xcb00
cb000750:	8c642050 	lw	a0,8272(v1)
cb000754:	00403021 	move	a2,v0
cb000758:	2c880020 	sltiu	t0,a0,32
cb00075c:	3c02cb00 	lui	v0,0xcb00
cb000760:	11000012 	beqz	t0,cb0007ac <set_sdm_state+0x200>
cb000764:	8c4520f0 	lw	a1,8432(v0)
cb000768:	10b00193 	beq	a1,s0,cb000db8 <set_sdm_state+0x80c>
cb00076c:	24090002 	li	t1,2
cb000770:	10a9007b 	beq	a1,t1,cb000960 <set_sdm_state+0x3b4>
cb000774:	240e0003 	li	t6,3
cb000778:	14ae000d 	bne	a1,t6,cb0007b0 <set_sdm_state+0x204>
cb00077c:	3c10cb00 	lui	s0,0xcb00
cb000780:	1480000c 	bnez	a0,cb0007b4 <set_sdm_state+0x208>
cb000784:	8e05204c 	lw	a1,8268(s0)
cb000788:	3c04b002 	lui	a0,0xb002
cb00078c:	348f0018 	ori	t7,a0,0x18
cb000790:	8de70000 	lw	a3,0(t7)
cb000794:	2408ff9f 	li	t0,-97
cb000798:	00e8f824 	and	ra,a3,t0
cb00079c:	37e50020 	ori	a1,ra,0x20
cb0007a0:	2419fff7 	li	t9,-9
cb0007a4:	00b9c024 	and	t8,a1,t9
cb0007a8:	adf80000 	sw	t8,0(t7)
cb0007ac:	3c10cb00 	lui	s0,0xcb00
cb0007b0:	8e05204c 	lw	a1,8268(s0)
cb0007b4:	3c02cb00 	lui	v0,0xcb00
cb0007b8:	2ca30020 	sltiu	v1,a1,32
cb0007bc:	10600013 	beqz	v1,cb00080c <set_sdm_state+0x260>
cb0007c0:	8c4420ec 	lw	a0,8428(v0)
cb0007c4:	24030001 	li	v1,1
cb0007c8:	10830172 	beq	a0,v1,cb000d94 <set_sdm_state+0x7e8>
cb0007cc:	240a0002 	li	t2,2
cb0007d0:	108a005a 	beq	a0,t2,cb00093c <set_sdm_state+0x390>
cb0007d4:	240f0003 	li	t7,3
cb0007d8:	148f000d 	bne	a0,t7,cb000810 <set_sdm_state+0x264>
cb0007dc:	3c09cb00 	lui	t1,0xcb00
cb0007e0:	14a0000c 	bnez	a1,cb000814 <set_sdm_state+0x268>
cb0007e4:	8d252048 	lw	a1,8264(t1)
cb0007e8:	3c04b002 	lui	a0,0xb002
cb0007ec:	34980018 	ori	t8,a0,0x18
cb0007f0:	8f080000 	lw	t0,0(t8)
cb0007f4:	2403ff9f 	li	v1,-97
cb0007f8:	01033824 	and	a3,t0,v1
cb0007fc:	34f90020 	ori	t9,a3,0x20
cb000800:	241ffff7 	li	ra,-9
cb000804:	033f2824 	and	a1,t9,ra
cb000808:	af050000 	sw	a1,0(t8)
cb00080c:	3c09cb00 	lui	t1,0xcb00
cb000810:	8d252048 	lw	a1,8264(t1)
cb000814:	3c02cb00 	lui	v0,0xcb00
cb000818:	2cb00020 	sltiu	s0,a1,32
cb00081c:	12000013 	beqz	s0,cb00086c <set_sdm_state+0x2c0>
cb000820:	8c4420e8 	lw	a0,8424(v0)
cb000824:	24030001 	li	v1,1
cb000828:	1083016c 	beq	a0,v1,cb000ddc <set_sdm_state+0x830>
cb00082c:	240b0002 	li	t3,2
cb000830:	108b0039 	beq	a0,t3,cb000918 <set_sdm_state+0x36c>
cb000834:	24180003 	li	t8,3
cb000838:	1498000d 	bne	a0,t8,cb000870 <set_sdm_state+0x2c4>
cb00083c:	3c0acb00 	lui	t2,0xcb00
cb000840:	14a0000c 	bnez	a1,cb000874 <set_sdm_state+0x2c8>
cb000844:	8d452044 	lw	a1,8260(t2)
cb000848:	3c04b002 	lui	a0,0xb002
cb00084c:	34850018 	ori	a1,a0,0x18
cb000850:	8cb00000 	lw	s0,0(a1)
cb000854:	2403ff9f 	li	v1,-97
cb000858:	02034024 	and	t0,s0,v1
cb00085c:	351f0020 	ori	ra,t0,0x20
cb000860:	2407fff7 	li	a3,-9
cb000864:	03e7c824 	and	t9,ra,a3
cb000868:	acb90000 	sw	t9,0(a1)
cb00086c:	3c0acb00 	lui	t2,0xcb00
cb000870:	8d452044 	lw	a1,8260(t2)
cb000874:	3c02cb00 	lui	v0,0xcb00
cb000878:	2ca90020 	sltiu	t1,a1,32
cb00087c:	15200041 	bnez	t1,cb000984 <set_sdm_state+0x3d8>
cb000880:	8c4420e4 	lw	a0,8420(v0)
cb000884:	8fbf0014 	lw	ra,20(sp)
cb000888:	8fb00010 	lw	s0,16(sp)
cb00088c:	00c02021 	move	a0,a2
cb000890:	0ac0039a 	j	cb000e68 <os_cpu_store_sr>
cb000894:	27bd0018 	addiu	sp,sp,24
cb000898:	24030001 	li	v1,1
cb00089c:	10a3008f 	beq	a1,v1,cb000adc <set_sdm_state+0x530>
cb0008a0:	240d0002 	li	t5,2
cb0008a4:	10ad00d9 	beq	a1,t5,cb000c0c <set_sdm_state+0x660>
cb0008a8:	3c02b01c 	lui	v0,0xb01c
cb0008ac:	24030003 	li	v1,3
cb0008b0:	14a3ff54 	bne	a1,v1,cb000604 <set_sdm_state+0x58>
cb0008b4:	2ccf0020 	sltiu	t7,a2,32
cb0008b8:	14c0ff52 	bnez	a2,cb000604 <set_sdm_state+0x58>
cb0008bc:	3c0eb002 	lui	t6,0xb002
cb0008c0:	35c40018 	ori	a0,t6,0x18
cb0008c4:	8c8c0000 	lw	t4,0(a0)
cb0008c8:	240dff9f 	li	t5,-97
cb0008cc:	018d5824 	and	t3,t4,t5
cb0008d0:	35690020 	ori	t1,t3,0x20
cb0008d4:	240affef 	li	t2,-17
cb0008d8:	012a4024 	and	t0,t1,t2
cb0008dc:	ac880000 	sw	t0,0(a0)
cb0008e0:	1000ff4b 	b	cb000610 <set_sdm_state+0x64>
cb0008e4:	24030001 	li	v1,1
cb0008e8:	14c0ff91 	bnez	a2,cb000730 <set_sdm_state+0x184>
cb0008ec:	3c04b002 	lui	a0,0xb002
cb0008f0:	34980018 	ori	t8,a0,0x18
cb0008f4:	8f190000 	lw	t9,0(t8)
cb0008f8:	241fff9f 	li	ra,-97
cb0008fc:	033f2824 	and	a1,t9,ra
cb000900:	34a60028 	ori	a2,a1,0x28
cb000904:	af060000 	sw	a2,0(t8)
cb000908:	0ec0039a 	jal	cb000e68 <os_cpu_store_sr>
cb00090c:	00e02021 	move	a0,a3
cb000910:	1000ff8a 	b	cb00073c <set_sdm_state+0x190>
cb000914:	24070001 	li	a3,1
cb000918:	3c0cb01c 	lui	t4,0xb01c
cb00091c:	35820010 	ori	v0,t4,0x10
cb000920:	8c4e0000 	lw	t6,0(v0)
cb000924:	00a31804 	sllv	v1,v1,a1
cb000928:	00037827 	nor	t7,zero,v1
cb00092c:	01cf6824 	and	t5,t6,t7
cb000930:	ac4d0000 	sw	t5,0(v0)
cb000934:	1000ffce 	b	cb000870 <set_sdm_state+0x2c4>
cb000938:	3c0acb00 	lui	t2,0xcb00
cb00093c:	3c0bb01c 	lui	t3,0xb01c
cb000940:	35620010 	ori	v0,t3,0x10
cb000944:	8c4d0000 	lw	t5,0(v0)
cb000948:	00a31804 	sllv	v1,v1,a1
cb00094c:	00037027 	nor	t6,zero,v1
cb000950:	01ae6024 	and	t4,t5,t6
cb000954:	ac4c0000 	sw	t4,0(v0)
cb000958:	1000ffad 	b	cb000810 <set_sdm_state+0x264>
cb00095c:	3c09cb00 	lui	t1,0xcb00
cb000960:	3c0ab01c 	lui	t2,0xb01c
cb000964:	35420010 	ori	v0,t2,0x10
cb000968:	8c4c0000 	lw	t4,0(v0)
cb00096c:	00901804 	sllv	v1,s0,a0
cb000970:	00036827 	nor	t5,zero,v1
cb000974:	018d5824 	and	t3,t4,t5
cb000978:	ac4b0000 	sw	t3,0(v0)
cb00097c:	1000ff8c 	b	cb0007b0 <set_sdm_state+0x204>
cb000980:	3c10cb00 	lui	s0,0xcb00
cb000984:	24030001 	li	v1,1
cb000988:	1083011d 	beq	a0,v1,cb000e00 <set_sdm_state+0x854>
cb00098c:	240c0002 	li	t4,2
cb000990:	108c0124 	beq	a0,t4,cb000e24 <set_sdm_state+0x878>
cb000994:	24190003 	li	t9,3
cb000998:	1499ffbb 	bne	a0,t9,cb000888 <set_sdm_state+0x2dc>
cb00099c:	8fbf0014 	lw	ra,20(sp)
cb0009a0:	14a0ffba 	bnez	a1,cb00088c <set_sdm_state+0x2e0>
cb0009a4:	8fb00010 	lw	s0,16(sp)
cb0009a8:	3c04b002 	lui	a0,0xb002
cb0009ac:	34850018 	ori	a1,a0,0x18
cb0009b0:	8ca90000 	lw	t1,0(a1)
cb0009b4:	2403ff9f 	li	v1,-97
cb0009b8:	01238024 	and	s0,t1,v1
cb0009bc:	36070020 	ori	a3,s0,0x20
cb0009c0:	2408fff7 	li	t0,-9
cb0009c4:	00e8f824 	and	ra,a3,t0
cb0009c8:	acbf0000 	sw	ra,0(a1)
cb0009cc:	1000ffae 	b	cb000888 <set_sdm_state+0x2dc>
cb0009d0:	8fbf0014 	lw	ra,20(sp)
cb0009d4:	3c18b01c 	lui	t8,0xb01c
cb0009d8:	8f1f0000 	lw	ra,0(t8)
cb0009dc:	00c52804 	sllv	a1,a1,a2
cb0009e0:	00051027 	nor	v0,zero,a1
cb0009e4:	03e2c824 	and	t9,ra,v0
cb0009e8:	af190000 	sw	t9,0(t8)
cb0009ec:	37040004 	ori	a0,t8,0x4
cb0009f0:	8c860000 	lw	a2,0(a0)
cb0009f4:	00c51025 	or	v0,a2,a1
cb0009f8:	ac820000 	sw	v0,0(a0)
cb0009fc:	1000ff0a 	b	cb000628 <set_sdm_state+0x7c>
cb000a00:	3c03cb00 	lui	v1,0xcb00
cb000a04:	3c19b01c 	lui	t9,0xb01c
cb000a08:	8f240000 	lw	a0,0(t9)
cb000a0c:	00c52804 	sllv	a1,a1,a2
cb000a10:	00051027 	nor	v0,zero,a1
cb000a14:	0082f824 	and	ra,a0,v0
cb000a18:	af3f0000 	sw	ra,0(t9)
cb000a1c:	37240004 	ori	a0,t9,0x4
cb000a20:	8c860000 	lw	a2,0(a0)
cb000a24:	00c51025 	or	v0,a2,a1
cb000a28:	ac820000 	sw	v0,0(a0)
cb000a2c:	0ec0039a 	jal	cb000e68 <os_cpu_store_sr>
cb000a30:	00e02021 	move	a0,a3
cb000a34:	1000ff41 	b	cb00073c <set_sdm_state+0x190>
cb000a38:	24070001 	li	a3,1
cb000a3c:	3c18b01c 	lui	t8,0xb01c
cb000a40:	8f1f0000 	lw	ra,0(t8)
cb000a44:	00c52804 	sllv	a1,a1,a2
cb000a48:	00052027 	nor	a0,zero,a1
cb000a4c:	03e4c824 	and	t9,ra,a0
cb000a50:	af190000 	sw	t9,0(t8)
cb000a54:	37040004 	ori	a0,t8,0x4
cb000a58:	8c860000 	lw	a2,0(a0)
cb000a5c:	00c51025 	or	v0,a2,a1
cb000a60:	ac820000 	sw	v0,0(a0)
cb000a64:	1000ff06 	b	cb000680 <set_sdm_state+0xd4>
cb000a68:	3c08cb00 	lui	t0,0xcb00
cb000a6c:	3c19b01c 	lui	t9,0xb01c
cb000a70:	8f240000 	lw	a0,0(t9)
cb000a74:	00c52804 	sllv	a1,a1,a2
cb000a78:	00051827 	nor	v1,zero,a1
cb000a7c:	0083f824 	and	ra,a0,v1
cb000a80:	af3f0000 	sw	ra,0(t9)
cb000a84:	37240004 	ori	a0,t9,0x4
cb000a88:	8c860000 	lw	a2,0(a0)
cb000a8c:	00c51025 	or	v0,a2,a1
cb000a90:	ac820000 	sw	v0,0(a0)
cb000a94:	1000ff10 	b	cb0006d8 <set_sdm_state+0x12c>
cb000a98:	3c08cb00 	lui	t0,0xcb00
cb000a9c:	3c09b01c 	lui	t1,0xb01c
cb000aa0:	8d2b0000 	lw	t3,0(t1)
cb000aa4:	00c56804 	sllv	t5,a1,a2
cb000aa8:	000d6027 	nor	t4,zero,t5
cb000aac:	016c5024 	and	t2,t3,t4
cb000ab0:	ad2a0000 	sw	t2,0(t1)
cb000ab4:	1000feff 	b	cb0006b4 <set_sdm_state+0x108>
cb000ab8:	2cd80020 	sltiu	t8,a2,32
cb000abc:	3c09b01c 	lui	t1,0xb01c
cb000ac0:	8d2b0000 	lw	t3,0(t1)
cb000ac4:	00c56804 	sllv	t5,a1,a2
cb000ac8:	000d6027 	nor	t4,zero,t5
cb000acc:	016c5024 	and	t2,t3,t4
cb000ad0:	ad2a0000 	sw	t2,0(t1)
cb000ad4:	1000ff0e 	b	cb000710 <set_sdm_state+0x164>
cb000ad8:	2cd80020 	sltiu	t8,a2,32
cb000adc:	3c08b01c 	lui	t0,0xb01c
cb000ae0:	8d0a0000 	lw	t2,0(t0)
cb000ae4:	00c56004 	sllv	t4,a1,a2
cb000ae8:	000c5827 	nor	t3,zero,t4
cb000aec:	014b4824 	and	t1,t2,t3
cb000af0:	ad090000 	sw	t1,0(t0)
cb000af4:	1000fec3 	b	cb000604 <set_sdm_state+0x58>
cb000af8:	2ccf0020 	sltiu	t7,a2,32
cb000afc:	3c08b01c 	lui	t0,0xb01c
cb000b00:	8d0a0000 	lw	t2,0(t0)
cb000b04:	00c56004 	sllv	t4,a1,a2
cb000b08:	000c5827 	nor	t3,zero,t4
cb000b0c:	014b4824 	and	t1,t2,t3
cb000b10:	ad090000 	sw	t1,0(t0)
cb000b14:	1000fed1 	b	cb00065c <set_sdm_state+0xb0>
cb000b18:	2ccf0020 	sltiu	t7,a2,32
cb000b1c:	3c0ab01c 	lui	t2,0xb01c
cb000b20:	354b000c 	ori	t3,t2,0xc
cb000b24:	8d6d0000 	lw	t5,0(t3)
cb000b28:	00c34804 	sllv	t1,v1,a2
cb000b2c:	00091827 	nor	v1,zero,t1
cb000b30:	01a36024 	and	t4,t5,v1
cb000b34:	ad6c0000 	sw	t4,0(t3)
cb000b38:	35440010 	ori	a0,t2,0x10
cb000b3c:	8c880000 	lw	t0,0(a0)
cb000b40:	01091025 	or	v0,t0,t1
cb000b44:	ac820000 	sw	v0,0(a0)
cb000b48:	1000fecd 	b	cb000680 <set_sdm_state+0xd4>
cb000b4c:	3c08cb00 	lui	t0,0xcb00
cb000b50:	3c09b01c 	lui	t1,0xb01c
cb000b54:	352a000c 	ori	t2,t1,0xc
cb000b58:	8d4c0000 	lw	t4,0(t2)
cb000b5c:	00c34004 	sllv	t0,v1,a2
cb000b60:	00086827 	nor	t5,zero,t0
cb000b64:	018d5824 	and	t3,t4,t5
cb000b68:	ad4b0000 	sw	t3,0(t2)
cb000b6c:	35240010 	ori	a0,t1,0x10
cb000b70:	8c830000 	lw	v1,0(a0)
cb000b74:	00681025 	or	v0,v1,t0
cb000b78:	ac820000 	sw	v0,0(a0)
cb000b7c:	1000feaa 	b	cb000628 <set_sdm_state+0x7c>
cb000b80:	3c03cb00 	lui	v1,0xcb00
cb000b84:	3c0ab01c 	lui	t2,0xb01c
cb000b88:	354b000c 	ori	t3,t2,0xc
cb000b8c:	8d6d0000 	lw	t5,0(t3)
cb000b90:	00c34804 	sllv	t1,v1,a2
cb000b94:	00097027 	nor	t6,zero,t1
cb000b98:	01ae6024 	and	t4,t5,t6
cb000b9c:	ad6c0000 	sw	t4,0(t3)
cb000ba0:	35440010 	ori	a0,t2,0x10
cb000ba4:	8c830000 	lw	v1,0(a0)
cb000ba8:	00691025 	or	v0,v1,t1
cb000bac:	ac820000 	sw	v0,0(a0)
cb000bb0:	1000ff9e 	b	cb000a2c <set_sdm_state+0x480>
cb000bb4:	00000000 	nop
cb000bb8:	3c0ab01c 	lui	t2,0xb01c
cb000bbc:	354b000c 	ori	t3,t2,0xc
cb000bc0:	8d6d0000 	lw	t5,0(t3)
cb000bc4:	00c34804 	sllv	t1,v1,a2
cb000bc8:	00097027 	nor	t6,zero,t1
cb000bcc:	01ae6024 	and	t4,t5,t6
cb000bd0:	ad6c0000 	sw	t4,0(t3)
cb000bd4:	35440010 	ori	a0,t2,0x10
cb000bd8:	8c880000 	lw	t0,0(a0)
cb000bdc:	01091025 	or	v0,t0,t1
cb000be0:	ac820000 	sw	v0,0(a0)
cb000be4:	1000febc 	b	cb0006d8 <set_sdm_state+0x12c>
cb000be8:	3c08cb00 	lui	t0,0xcb00
cb000bec:	344f000c 	ori	t7,v0,0xc
cb000bf0:	8df90000 	lw	t9,0(t7)
cb000bf4:	00c32004 	sllv	a0,v1,a2
cb000bf8:	0004f827 	nor	ra,zero,a0
cb000bfc:	033fc024 	and	t8,t9,ra
cb000c00:	adf80000 	sw	t8,0(t7)
cb000c04:	1000fec2 	b	cb000710 <set_sdm_state+0x164>
cb000c08:	2cd80020 	sltiu	t8,a2,32
cb000c0c:	344e000c 	ori	t6,v0,0xc
cb000c10:	8dd80000 	lw	t8,0(t6)
cb000c14:	00c3f804 	sllv	ra,v1,a2
cb000c18:	001fc827 	nor	t9,zero,ra
cb000c1c:	03197824 	and	t7,t8,t9
cb000c20:	adcf0000 	sw	t7,0(t6)
cb000c24:	1000fe77 	b	cb000604 <set_sdm_state+0x58>
cb000c28:	2ccf0020 	sltiu	t7,a2,32
cb000c2c:	3c04b01c 	lui	a0,0xb01c
cb000c30:	348e000c 	ori	t6,a0,0xc
cb000c34:	8dd80000 	lw	t8,0(t6)
cb000c38:	00c3f804 	sllv	ra,v1,a2
cb000c3c:	001fc827 	nor	t9,zero,ra
cb000c40:	03197824 	and	t7,t8,t9
cb000c44:	adcf0000 	sw	t7,0(t6)
cb000c48:	1000fe84 	b	cb00065c <set_sdm_state+0xb0>
cb000c4c:	2ccf0020 	sltiu	t7,a2,32
cb000c50:	3c04b01c 	lui	a0,0xb01c
cb000c54:	348f000c 	ori	t7,a0,0xc
cb000c58:	8df90000 	lw	t9,0(t7)
cb000c5c:	00c3f804 	sllv	ra,v1,a2
cb000c60:	001f1827 	nor	v1,zero,ra
cb000c64:	0323c024 	and	t8,t9,v1
cb000c68:	adf80000 	sw	t8,0(t7)
cb000c6c:	1000fe91 	b	cb0006b4 <set_sdm_state+0x108>
cb000c70:	2cd80020 	sltiu	t8,a2,32
cb000c74:	54c0fe98 	bnezl	a2,cb0006d8 <set_sdm_state+0x12c>
cb000c78:	3c08cb00 	lui	t0,0xcb00
cb000c7c:	3c04b002 	lui	a0,0xb002
cb000c80:	34980018 	ori	t8,a0,0x18
cb000c84:	8f190000 	lw	t9,0(t8)
cb000c88:	241fff9f 	li	ra,-97
cb000c8c:	033f2824 	and	a1,t9,ra
cb000c90:	34a60028 	ori	a2,a1,0x28
cb000c94:	af060000 	sw	a2,0(t8)
cb000c98:	1000fe8f 	b	cb0006d8 <set_sdm_state+0x12c>
cb000c9c:	3c08cb00 	lui	t0,0xcb00
cb000ca0:	54c0fe77 	bnezl	a2,cb000680 <set_sdm_state+0xd4>
cb000ca4:	3c08cb00 	lui	t0,0xcb00
cb000ca8:	3c1fb002 	lui	ra,0xb002
cb000cac:	37ef0018 	ori	t7,ra,0x18
cb000cb0:	8df80000 	lw	t8,0(t7)
cb000cb4:	2419ff9f 	li	t9,-97
cb000cb8:	03192824 	and	a1,t8,t9
cb000cbc:	34a60028 	ori	a2,a1,0x28
cb000cc0:	ade60000 	sw	a2,0(t7)
cb000cc4:	1000fe6e 	b	cb000680 <set_sdm_state+0xd4>
cb000cc8:	3c08cb00 	lui	t0,0xcb00
cb000ccc:	54c0fe56 	bnezl	a2,cb000628 <set_sdm_state+0x7c>
cb000cd0:	3c03cb00 	lui	v1,0xcb00
cb000cd4:	3c1fb002 	lui	ra,0xb002
cb000cd8:	37ef0018 	ori	t7,ra,0x18
cb000cdc:	8df80000 	lw	t8,0(t7)
cb000ce0:	2419ff9f 	li	t9,-97
cb000ce4:	03192824 	and	a1,t8,t9
cb000ce8:	34a60028 	ori	a2,a1,0x28
cb000cec:	ade60000 	sw	a2,0(t7)
cb000cf0:	1000fe4d 	b	cb000628 <set_sdm_state+0x7c>
cb000cf4:	3c03cb00 	lui	v1,0xcb00
cb000cf8:	14c0fe6e 	bnez	a2,cb0006b4 <set_sdm_state+0x108>
cb000cfc:	2cd80020 	sltiu	t8,a2,32
cb000d00:	3c0fb002 	lui	t7,0xb002
cb000d04:	35e80018 	ori	t0,t7,0x18
cb000d08:	8d0d0000 	lw	t5,0(t0)
cb000d0c:	240eff9f 	li	t6,-97
cb000d10:	01ae6024 	and	t4,t5,t6
cb000d14:	358a0020 	ori	t2,t4,0x20
cb000d18:	240bffef 	li	t3,-17
cb000d1c:	014b4824 	and	t1,t2,t3
cb000d20:	ad090000 	sw	t1,0(t0)
cb000d24:	1000fe66 	b	cb0006c0 <set_sdm_state+0x114>
cb000d28:	24030001 	li	v1,1
cb000d2c:	14c0fe78 	bnez	a2,cb000710 <set_sdm_state+0x164>
cb000d30:	2cd80020 	sltiu	t8,a2,32
cb000d34:	3c0fb002 	lui	t7,0xb002
cb000d38:	35e80018 	ori	t0,t7,0x18
cb000d3c:	8d0d0000 	lw	t5,0(t0)
cb000d40:	240eff9f 	li	t6,-97
cb000d44:	01ae6024 	and	t4,t5,t6
cb000d48:	358a0020 	ori	t2,t4,0x20
cb000d4c:	240bffef 	li	t3,-17
cb000d50:	014b4824 	and	t1,t2,t3
cb000d54:	ad090000 	sw	t1,0(t0)
cb000d58:	1000fe6f 	b	cb000718 <set_sdm_state+0x16c>
cb000d5c:	24030001 	li	v1,1
cb000d60:	14c0fe3e 	bnez	a2,cb00065c <set_sdm_state+0xb0>
cb000d64:	2ccf0020 	sltiu	t7,a2,32
cb000d68:	3c0eb002 	lui	t6,0xb002
cb000d6c:	35c80018 	ori	t0,t6,0x18
cb000d70:	8d0c0000 	lw	t4,0(t0)
cb000d74:	240dff9f 	li	t5,-97
cb000d78:	018d5824 	and	t3,t4,t5
cb000d7c:	356a0020 	ori	t2,t3,0x20
cb000d80:	2403ffef 	li	v1,-17
cb000d84:	01434824 	and	t1,t2,v1
cb000d88:	ad090000 	sw	t1,0(t0)
cb000d8c:	1000fe36 	b	cb000668 <set_sdm_state+0xbc>
cb000d90:	24030001 	li	v1,1
cb000d94:	3c09b01c 	lui	t1,0xb01c
cb000d98:	35220004 	ori	v0,t1,0x4
cb000d9c:	8c4d0000 	lw	t5,0(v0)
cb000da0:	00a41804 	sllv	v1,a0,a1
cb000da4:	00037027 	nor	t6,zero,v1
cb000da8:	01ae6024 	and	t4,t5,t6
cb000dac:	ac4c0000 	sw	t4,0(v0)
cb000db0:	1000fe97 	b	cb000810 <set_sdm_state+0x264>
cb000db4:	3c09cb00 	lui	t1,0xcb00
cb000db8:	3c10b01c 	lui	s0,0xb01c
cb000dbc:	36020004 	ori	v0,s0,0x4
cb000dc0:	8c4c0000 	lw	t4,0(v0)
cb000dc4:	00851804 	sllv	v1,a1,a0
cb000dc8:	00036827 	nor	t5,zero,v1
cb000dcc:	018d5824 	and	t3,t4,t5
cb000dd0:	ac4b0000 	sw	t3,0(v0)
cb000dd4:	1000fe76 	b	cb0007b0 <set_sdm_state+0x204>
cb000dd8:	3c10cb00 	lui	s0,0xcb00
cb000ddc:	3c0ab01c 	lui	t2,0xb01c
cb000de0:	35420004 	ori	v0,t2,0x4
cb000de4:	8c4e0000 	lw	t6,0(v0)
cb000de8:	00a41804 	sllv	v1,a0,a1
cb000dec:	00037827 	nor	t7,zero,v1
cb000df0:	01cf6824 	and	t5,t6,t7
cb000df4:	ac4d0000 	sw	t5,0(v0)
cb000df8:	1000fe9d 	b	cb000870 <set_sdm_state+0x2c4>
cb000dfc:	3c0acb00 	lui	t2,0xcb00
cb000e00:	3c0bb01c 	lui	t3,0xb01c
cb000e04:	35620004 	ori	v0,t3,0x4
cb000e08:	8c4f0000 	lw	t7,0(v0)
cb000e0c:	00a41804 	sllv	v1,a0,a1
cb000e10:	0003c027 	nor	t8,zero,v1
cb000e14:	01f87024 	and	t6,t7,t8
cb000e18:	ac4e0000 	sw	t6,0(v0)
cb000e1c:	1000fe9a 	b	cb000888 <set_sdm_state+0x2dc>
cb000e20:	8fbf0014 	lw	ra,20(sp)
cb000e24:	3c0db01c 	lui	t5,0xb01c
cb000e28:	35a20010 	ori	v0,t5,0x10
cb000e2c:	8c4f0000 	lw	t7,0(v0)
cb000e30:	00a31804 	sllv	v1,v1,a1
cb000e34:	0003c027 	nor	t8,zero,v1
cb000e38:	01f87024 	and	t6,t7,t8
cb000e3c:	ac4e0000 	sw	t6,0(v0)
cb000e40:	1000fe91 	b	cb000888 <set_sdm_state+0x2dc>
cb000e44:	8fbf0014 	lw	ra,20(sp)

cb000e48 <snd_cfg_spdif>:
cb000e48:	24040042 	li	a0,66
cb000e4c:	00002821 	move	a1,zero
cb000e50:	00003021 	move	a2,zero
cb000e54:	0ac003ae 	j	cb000eb8 <multip_get_pinowner>
cb000e58:	00003821 	move	a3,zero

cb000e5c <printf>:
cb000e5c:	3c030001 	lui	v1,0x1
cb000e60:	34630032 	ori	v1,v1,0x32
cb000e64:	0000000c 	syscall	# syscall 0x00010032 printf

cb000e68 <os_cpu_store_sr>:
cb000e68:	3c030002 	lui	v1,0x2
cb000e6c:	34630001 	ori	v1,v1,0x1
cb000e70:	0000000c 	syscall	# syscall 0x00020001 os_cpu_store_sr

cb000e74 <register_chrdev>:
cb000e74:	3c030002 	lui	v1,0x2
cb000e78:	34630025 	ori	v1,v1,0x25
cb000e7c:	0000000c 	syscall	# syscall 0x00020025 register_chrdev

cb000e80 <unregister_chrdev>:
cb000e80:	3c030002 	lui	v1,0x2
cb000e84:	34630026 	ori	v1,v1,0x26
cb000e88:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev

cb000e8c <driver_register>:
cb000e8c:	3c030002 	lui	v1,0x2
cb000e90:	34630032 	ori	v1,v1,0x32
cb000e94:	0000000c 	syscall	# syscall 0x00020032 driver_register

cb000e98 <driver_unregister>:
cb000e98:	3c030002 	lui	v1,0x2
cb000e9c:	34630033 	ori	v1,v1,0x33
cb000ea0:	0000000c 	syscall	# syscall 0x00020033 driver_unregister

cb000ea4 <os_cpu_save_sr>:
cb000ea4:	3c030002 	lui	v1,0x2
cb000ea8:	0000000c 	syscall	# syscall 0x00020000 os_cpu_save_sr

cb000eac <printk>:
cb000eac:	3c030002 	lui	v1,0x2
cb000eb0:	34630062 	ori	v1,v1,0x62
cb000eb4:	0000000c 	syscall	# syscall 0x00020062 printk

cb000eb8 <multip_get_pinowner>:
cb000eb8:	3c03001a 	lui	v1,0x1a
cb000ebc:	34630002 	ori	v1,v1,0x2
cb000ec0:	0000000c 	syscall	# syscall 0x001a0002 multip_get_pinowner

cb000ec4 <multip_release_pinowner>:
cb000ec4:	3c03001a 	lui	v1,0x1a
cb000ec8:	34630003 	ori	v1,v1,0x3
cb000ecc:	0000000c 	syscall	# syscall 0x001a0003 multip_release_pinowner

cb000ed0 <enable_module_clk>:
cb000ed0:	3c03001a 	lui	v1,0x1a
cb000ed4:	34630004 	ori	v1,v1,0x4
cb000ed8:	0000000c 	syscall	# syscall 0x001a0004 enable_module_clk

cb000edc <disable_module_clk>:
cb000edc:	3c03001a 	lui	v1,0x1a
cb000ee0:	34630005 	ori	v1,v1,0x5
cb000ee4:	0000000c 	syscall	# syscall 0x001a0005 disable_module_clk

cb000ee8 <get_gpio>:
cb000ee8:	3c03001a 	lui	v1,0x1a
cb000eec:	34630009 	ori	v1,v1,0x9
cb000ef0:	0000000c 	syscall	# syscall 0x001a0009 get_gpio
cb000ef4:	cb0004dc 	lwc2	$0,1244(t8)
cb000ef8:	cb0004dc 	lwc2	$0,1244(t8)
cb000efc:	cb0004d4 	lwc2	$0,1236(t8)
cb000f00:	cb0004f8 	lwc2	$0,1272(t8)
cb000f04:	cb0004f8 	lwc2	$0,1272(t8)
cb000f08:	cb0004f8 	lwc2	$0,1272(t8)
cb000f0c:	cb0004f8 	lwc2	$0,1272(t8)
cb000f10:	5f747865 	.word	0x5f747865
cb000f14:	00646e73 	tltu	v1,a0,0x1b9
cb000f18:	653e343c 	.word	0x653e343c
cb000f1c:	735f7478 	.word	0x735f7478
cb000f20:	203a646e 	addi	k0,at,25710
cb000f24:	276e6163 	addiu	t6,k1,24931
cb000f28:	65672074 	.word	0x65672074
cb000f2c:	616d2074 	.word	0x616d2074
cb000f30:	20726f6a 	addi	s2,v1,28522
cb000f34:	000a6425 	.word	0xa6425
cb000f38:	6e73bea1 	.word	0x6e73bea1
cb000f3c:	66635f64 	.word	0x66635f64
cb000f40:	a1202067 	sb	zero,8295(t1)
cb000f44:	6c756dbf 	.word	0x6c756dbf
cb000f48:	5f706974 	.word	0x5f706974
cb000f4c:	5f746567 	.word	0x5f746567
cb000f50:	6f6e6970 	.word	0x6f6e6970
cb000f54:	72656e77 	.word	0x72656e77
cb000f58:	69616620 	.word	0x69616620
cb000f5c:	0000216c 	.word	0x216c
cb000f60:	5f646e73 	.word	0x5f646e73
cb000f64:	00676663 	.word	0x676663
cb000f68:	41455053 	.word	0x41455053
cb000f6c:	5f52454b 	.word	0x5f52454b
cb000f70:	00004e4f 	.word	0x4e4f
cb000f74:	5f4d4453 	.word	0x5f4d4453
cb000f78:	304d554e 	andi	t5,v0,0x554e
cb000f7c:	00000000 	nop
cb000f80:	5f4d4453 	.word	0x5f4d4453
cb000f84:	314d554e 	andi	t5,t2,0x554e
cb000f88:	00000000 	nop
cb000f8c:	5f4d4453 	.word	0x5f4d4453
cb000f90:	324d554e 	andi	t5,s2,0x554e
cb000f94:	00000000 	nop
cb000f98:	5f4d4453 	.word	0x5f4d4453
cb000f9c:	334d554e 	andi	t5,k0,0x554e
cb000fa0:	00000000 	nop
cb000fa4:	5f646e73 	.word	0x5f646e73
cb000fa8:	5f676663 	.word	0x5f676663
cb000fac:	656e6e69 	.word	0x656e6e69
cb000fb0:	00632e72 	tlt	v1,v1,0xb9
cb000fb4:	2d2d7325 	sltiu	t5,t1,29477
cb000fb8:	63206425 	.word	0x63206425
cb000fbc:	253d646d 	addiu	sp,t1,25709
cb000fc0:	72612c78 	.word	0x72612c78
cb000fc4:	64253d67 	.word	0x64253d67
cb000fc8:	0000000a 	movz	zero,zero,zero
cb000fcc:	7264bea1 	.word	0x7264bea1
cb000fd0:	72657669 	.word	0x72657669
cb000fd4:	646e733a 	.word	0x646e733a
cb000fd8:	6766635f 	.word	0x6766635f
cb000fdc:	6d20bfa1 	.word	0x6d20bfa1
cb000fe0:	6c75646f 	.word	0x6c75646f
cb000fe4:	6c632065 	.word	0x6c632065
cb000fe8:	2065736f 	addi	a1,v1,29551
cb000fec:	6e756f63 	.word	0x6e756f63
cb000ff0:	74207374 	jalx	c081cdd0 <snd_cfg_open-0xa7e3230>
cb000ff4:	6d206f6f 	.word	0x6d206f6f
cb000ff8:	21796e61 	addi	t9,t3,28257
cb000ffc:	21212121 	addi	at,t1,8481
cb001000:	21212121 	addi	at,t1,8481
cb001004:	21212121 	addi	at,t1,8481
cb001008:	21212121 	addi	at,t1,8481
cb00100c:	21212121 	addi	at,t1,8481
cb001010:	21212121 	addi	at,t1,8481
cb001014:	21212121 	addi	at,t1,8481
cb001018:	Address 0xffffffffcb001018 is out of bounds.


Disassembly of section .init:

cb00101c <init_module>:
cb00101c:	3c05cb00 	lui	a1,0xcb00
cb001020:	3c06cb00 	lui	a2,0xcb00
cb001024:	27bdffe8 	addiu	sp,sp,-24
cb001028:	24a50f10 	addiu	a1,a1,3856
cb00102c:	240400f3 	li	a0,243
cb001030:	afb00010 	sw	s0,16(sp)
cb001034:	afbf0014 	sw	ra,20(sp)
cb001038:	0ec0039d 	jal	cb000e74 <register_chrdev>
cb00103c:	24c62000 	addiu	a2,a2,8192
cb001040:	3c04cb00 	lui	a0,0xcb00
cb001044:	00408021 	move	s0,v0
cb001048:	24840f18 	addiu	a0,a0,3864
cb00104c:	0440000b 	bltz	v0,cb00107c <init_module+0x60>
cb001050:	240500ff 	li	a1,255
cb001054:	3c02cb00 	lui	v0,0xcb00
cb001058:	0ec003a3 	jal	cb000e8c <driver_register>
cb00105c:	24442024 	addiu	a0,v0,8228
cb001060:	2403ffff 	li	v1,-1
cb001064:	0002180a 	movz	v1,zero,v0
cb001068:	8fbf0014 	lw	ra,20(sp)
cb00106c:	8fb00010 	lw	s0,16(sp)
cb001070:	00601021 	move	v0,v1
cb001074:	03e00008 	jr	ra
cb001078:	27bd0018 	addiu	sp,sp,24
cb00107c:	0ec003ab 	jal	cb000eac <printk>
cb001080:	00000000 	nop
cb001084:	02001021 	move	v0,s0
cb001088:	8fbf0014 	lw	ra,20(sp)
cb00108c:	8fb00010 	lw	s0,16(sp)
cb001090:	03e00008 	jr	ra
cb001094:	27bd0018 	addiu	sp,sp,24

Disassembly of section .fini:

cb001098 <cleanup_module>:
cb001098:	3c04cb00 	lui	a0,0xcb00
cb00109c:	27bdffe8 	addiu	sp,sp,-24
cb0010a0:	afbf0010 	sw	ra,16(sp)
cb0010a4:	0ec003a6 	jal	cb000e98 <driver_unregister>
cb0010a8:	24842024 	addiu	a0,a0,8228
cb0010ac:	3c05cb00 	lui	a1,0xcb00
cb0010b0:	8fbf0010 	lw	ra,16(sp)
cb0010b4:	24a50f10 	addiu	a1,a1,3856
cb0010b8:	240400f3 	li	a0,243
cb0010bc:	0ac003a0 	j	cb000e80 <unregister_chrdev>
cb0010c0:	27bd0018 	addiu	sp,sp,24
