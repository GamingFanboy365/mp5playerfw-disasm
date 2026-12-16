# lcd.ko
# sha256 9c6ce083ecc3f18c8459aa6297f961587e0003c825556bf91a87952085ec7d2f
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0xd4401404
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         00001865  d4400000  d4400000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 __ksymtab_strings 00000088  d4401868  d4401868  000018dc  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   2 __ksymtab     00000040  d44018f0  d44018f0  00001964  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   3 .data         000000f0  d4402000  d4402000  000019a4  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .gnu.linkonce.this_module 0000008c  d44020f0  d44020f0  00001a94  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   5 .bss          00000058  d440217c  d440217c  00001b20  2**2
#                   ALLOC
#   6 .reginfo      00000018  00000000  00000000  00001b20  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   7 .pdr          00000640  00000000  00000000  00001b38  2**2
#                   CONTENTS, READONLY
#   8 .mdebug.abi32 00000000  00000000  00000000  00002178  2**0
#                   CONTENTS, READONLY
#   9 .debug_abbrev 0000095b  00000000  00000000  00002178  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  10 .debug_info   000031ad  00000000  00000000  00002ad3  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_line   00000ecf  00000000  00000000  00005c80  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_frame  00000340  00000000  00000000  00006b50  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_pubnames 000004bd  00000000  00000000  00006e90  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_aranges 00000080  00000000  00000000  0000734d  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_ranges 000001a0  00000000  00000000  000073cd  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .debug_str    00000ea3  00000000  00000000  0000756d  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  17 .comment      0000012d  00000000  00000000  00008410  2**0
#                   CONTENTS, READONLY



Disassembly of section .text:

d4400000 <set_display_pin_status>:
d4400000:	27bdffd0 	addiu	sp,sp,-48
d4400004:	afb10024 	sw	s1,36(sp)
d4400008:	afb00020 	sw	s0,32(sp)
d440000c:	afbf0028 	sw	ra,40(sp)
d4400010:	3c10d440 	lui	s0,0xd440
d4400014:	8e07217c 	lw	a3,8572(s0)
d4400018:	10e0001b 	beqz	a3,d4400088 <set_display_pin_status+0x88>
d440001c:	00808821 	move	s1,a0
d4400020:	3c03d440 	lui	v1,0xd440
d4400024:	8c682000 	lw	t0,8192(v1)
d4400028:	2d040020 	sltiu	a0,t0,32
d440002c:	10800009 	beqz	a0,d4400054 <set_display_pin_status+0x54>
d4400030:	2d0c0020 	sltiu	t4,t0,32
d4400034:	24060001 	li	a2,1
d4400038:	10e60020 	beq	a3,a2,d44000bc <set_display_pin_status+0xbc>
d440003c:	240d0002 	li	t5,2
d4400040:	10ed0062 	beq	a3,t5,d44001cc <set_display_pin_status+0x1cc>
d4400044:	3c0eb01c 	lui	t6,0xb01c
d4400048:	24060003 	li	a2,3
d440004c:	10e6003b 	beq	a3,a2,d440013c <set_display_pin_status+0x13c>
d4400050:	00000000 	nop
d4400054:	11800008 	beqz	t4,d4400078 <set_display_pin_status+0x78>
d4400058:	8fbf0028 	lw	ra,40(sp)
d440005c:	24040001 	li	a0,1
d4400060:	10e40041 	beq	a3,a0,d4400168 <set_display_pin_status+0x168>
d4400064:	240e0002 	li	t6,2
d4400068:	10ee004d 	beq	a3,t6,d44001a0 <set_display_pin_status+0x1a0>
d440006c:	24190003 	li	t9,3
d4400070:	10f90021 	beq	a3,t9,d44000f8 <set_display_pin_status+0xf8>
d4400074:	8fbf0028 	lw	ra,40(sp)
d4400078:	8fb10024 	lw	s1,36(sp)
d440007c:	8fb00020 	lw	s0,32(sp)
d4400080:	03e00008 	jr	ra
d4400084:	27bd0030 	addiu	sp,sp,48
d4400088:	3c05d440 	lui	a1,0xd440
d440008c:	24a51704 	addiu	a1,a1,5892
d4400090:	24040003 	li	a0,3
d4400094:	0d10059f 	jal	d440167c <get_gpio>
d4400098:	27a60010 	addiu	a2,sp,16
d440009c:	5440ffe0 	bnezl	v0,d4400020 <set_display_pin_status+0x20>
d44000a0:	8e07217c 	lw	a3,8572(s0)
d44000a4:	8fa70010 	lw	a3,16(sp)
d44000a8:	83a80014 	lb	t0,20(sp)
d44000ac:	3c02d440 	lui	v0,0xd440
d44000b0:	ae07217c 	sw	a3,8572(s0)
d44000b4:	1000ffdc 	b	d4400028 <set_display_pin_status+0x28>
d44000b8:	ac482000 	sw	t0,8192(v0)
d44000bc:	3c04b01c 	lui	a0,0xb01c
d44000c0:	34890004 	ori	t1,a0,0x4
d44000c4:	8d2b0000 	lw	t3,0(t1)
d44000c8:	01073004 	sllv	a2,a3,t0
d44000cc:	00066027 	nor	t4,zero,a2
d44000d0:	016c5024 	and	t2,t3,t4
d44000d4:	ad2a0000 	sw	t2,0(t1)
d44000d8:	8c850000 	lw	a1,0(a0)
d44000dc:	00a6f825 	or	ra,a1,a2
d44000e0:	ac9f0000 	sw	ra,0(a0)
d44000e4:	2d0c0020 	sltiu	t4,t0,32
d44000e8:	1180ffe3 	beqz	t4,d4400078 <set_display_pin_status+0x78>
d44000ec:	8fbf0028 	lw	ra,40(sp)
d44000f0:	1000ffdb 	b	d4400060 <set_display_pin_status+0x60>
d44000f4:	24040001 	li	a0,1
d44000f8:	1500ffdf 	bnez	t0,d4400078 <set_display_pin_status+0x78>
d44000fc:	00000000 	nop
d4400100:	3c06b002 	lui	a2,0xb002
d4400104:	34c50018 	ori	a1,a2,0x18
d4400108:	8ca20000 	lw	v0,0(a1)
d440010c:	241ffffb 	li	ra,-5
d4400110:	12200002 	beqz	s1,d440011c <set_display_pin_status+0x11c>
d4400114:	005f1824 	and	v1,v0,ra
d4400118:	34430004 	ori	v1,v0,0x4
d440011c:	3c02b002 	lui	v0,0xb002
d4400120:	34420018 	ori	v0,v0,0x18
d4400124:	ac430000 	sw	v1,0(v0)
d4400128:	8fbf0028 	lw	ra,40(sp)
d440012c:	8fb10024 	lw	s1,36(sp)
d4400130:	8fb00020 	lw	s0,32(sp)
d4400134:	03e00008 	jr	ra
d4400138:	27bd0030 	addiu	sp,sp,48
d440013c:	1500ffc5 	bnez	t0,d4400054 <set_display_pin_status+0x54>
d4400140:	2d0c0020 	sltiu	t4,t0,32
d4400144:	3c0bb002 	lui	t3,0xb002
d4400148:	35620018 	ori	v0,t3,0x18
d440014c:	8c4a0000 	lw	t2,0(v0)
d4400150:	2404ff9f 	li	a0,-97
d4400154:	01444824 	and	t1,t2,a0
d4400158:	35230030 	ori	v1,t1,0x30
d440015c:	ac430000 	sw	v1,0(v0)
d4400160:	1000ffbf 	b	d4400060 <set_display_pin_status+0x60>
d4400164:	24040001 	li	a0,1
d4400168:	16200024 	bnez	s1,d44001fc <set_display_pin_status+0x1fc>
d440016c:	3c0db01c 	lui	t5,0xb01c
d4400170:	3c11b01c 	lui	s1,0xb01c
d4400174:	36220008 	ori	v0,s1,0x8
d4400178:	01071804 	sllv	v1,a3,t0
d440017c:	8c4f0000 	lw	t7,0(v0)
d4400180:	00038027 	nor	s0,zero,v1
d4400184:	01f04024 	and	t0,t7,s0
d4400188:	ac480000 	sw	t0,0(v0)
d440018c:	8fbf0028 	lw	ra,40(sp)
d4400190:	8fb10024 	lw	s1,36(sp)
d4400194:	8fb00020 	lw	s0,32(sp)
d4400198:	03e00008 	jr	ra
d440019c:	27bd0030 	addiu	sp,sp,48
d44001a0:	1620001d 	bnez	s1,d4400218 <set_display_pin_status+0x218>
d44001a4:	3c18b01c 	lui	t8,0xb01c
d44001a8:	3c07b01c 	lui	a3,0xb01c
d44001ac:	34e20014 	ori	v0,a3,0x14
d44001b0:	01041804 	sllv	v1,a0,t0
d44001b4:	8c4f0000 	lw	t7,0(v0)
d44001b8:	00038027 	nor	s0,zero,v1
d44001bc:	01f04024 	and	t0,t7,s0
d44001c0:	ac480000 	sw	t0,0(v0)
d44001c4:	1000fff2 	b	d4400190 <set_display_pin_status+0x190>
d44001c8:	8fbf0028 	lw	ra,40(sp)
d44001cc:	35cf0010 	ori	t7,t6,0x10
d44001d0:	8df80000 	lw	t8,0(t7)
d44001d4:	01063004 	sllv	a2,a2,t0
d44001d8:	0006c827 	nor	t9,zero,a2
d44001dc:	03198024 	and	s0,t8,t9
d44001e0:	adf00000 	sw	s0,0(t7)
d44001e4:	35c4000c 	ori	a0,t6,0xc
d44001e8:	8c850000 	lw	a1,0(a0)
d44001ec:	00a6f825 	or	ra,a1,a2
d44001f0:	ac9f0000 	sw	ra,0(a0)
d44001f4:	1000ffbc 	b	d44000e8 <set_display_pin_status+0xe8>
d44001f8:	2d0c0020 	sltiu	t4,t0,32
d44001fc:	35a20008 	ori	v0,t5,0x8
d4400200:	8c430000 	lw	v1,0(v0)
d4400204:	01072004 	sllv	a0,a3,t0
d4400208:	00641825 	or	v1,v1,a0
d440020c:	ac430000 	sw	v1,0(v0)
d4400210:	1000ffc6 	b	d440012c <set_display_pin_status+0x12c>
d4400214:	8fbf0028 	lw	ra,40(sp)
d4400218:	37020014 	ori	v0,t8,0x14
d440021c:	8c430000 	lw	v1,0(v0)
d4400220:	01042004 	sllv	a0,a0,t0
d4400224:	1000fff9 	b	d440020c <set_display_pin_status+0x20c>
d4400228:	00641825 	or	v1,v1,a0

d440022c <lcd_enable_halfclk>:
d440022c:	3c04d440 	lui	a0,0xd440
d4400230:	24030001 	li	v1,1
d4400234:	3c02d440 	lui	v0,0xd440
d4400238:	8c9921d0 	lw	t9,8656(a0)
d440023c:	03200008 	jr	t9
d4400240:	ac432188 	sw	v1,8584(v0)

d4400244 <lcd_disable_halfclk>:
d4400244:	3c02d440 	lui	v0,0xd440
d4400248:	3c03d440 	lui	v1,0xd440
d440024c:	8c5921d0 	lw	t9,8656(v0)
d4400250:	03200008 	jr	t9
d4400254:	ac602188 	sw	zero,8584(v1)

d4400258 <lcd_set_lcdclk>:
d4400258:	3c08d41d 	lui	t0,0xd41d
d440025c:	350741d5 	ori	a3,t0,0x41d5
d4400260:	00870019 	multu	a0,a3
d4400264:	00002810 	mfhi	a1
d4400268:	00853023 	subu	a2,a0,a1
d440026c:	00061842 	srl	v1,a2,0x1
d4400270:	00a31021 	addu	v0,a1,v1
d4400274:	00022942 	srl	a1,v0,0x5
d4400278:	14a00008 	bnez	a1,d440029c <lcd_set_lcdclk+0x44>
d440027c:	3c0ab001 	lui	t2,0xb001
d4400280:	35420018 	ori	v0,t2,0x18
d4400284:	8c490000 	lw	t1,0(v0)
d4400288:	2404ff60 	li	a0,-160
d440028c:	01241824 	and	v1,t1,a0
d4400290:	ac430000 	sw	v1,0(v0)
d4400294:	03e00008 	jr	ra
d4400298:	00000000 	nop
d440029c:	0085001b 	divu	zero,a0,a1
d44002a0:	00a001f4 	teq	a1,zero,0x7
d44002a4:	00001812 	mflo	v1
d44002a8:	2c6b0025 	sltiu	t3,v1,37
d44002ac:	15600007 	bnez	t3,d44002cc <lcd_set_lcdclk+0x74>
d44002b0:	2c620022 	sltiu	v0,v1,34
d44002b4:	24a50001 	addiu	a1,a1,1
d44002b8:	14a0fff8 	bnez	a1,d440029c <lcd_set_lcdclk+0x44>
d44002bc:	2c6b0025 	sltiu	t3,v1,37
d44002c0:	5160fffd 	beqzl	t3,d44002b8 <lcd_set_lcdclk+0x60>
d44002c4:	24a50001 	addiu	a1,a1,1
d44002c8:	2c620022 	sltiu	v0,v1,34
d44002cc:	1040000b 	beqz	v0,d44002fc <lcd_set_lcdclk+0xa4>
d44002d0:	3c18d440 	lui	t8,0xd440
d44002d4:	24a5ffff 	addiu	a1,a1,-1
d44002d8:	10a0fffc 	beqz	a1,d44002cc <lcd_set_lcdclk+0x74>
d44002dc:	00000000 	nop
d44002e0:	0085001b 	divu	zero,a0,a1
d44002e4:	00a001f4 	teq	a1,zero,0x7
d44002e8:	00006012 	mflo	t4
d44002ec:	2d820022 	sltiu	v0,t4,34
d44002f0:	5440fff9 	bnezl	v0,d44002d8 <lcd_set_lcdclk+0x80>
d44002f4:	24a5ffff 	addiu	a1,a1,-1
d44002f8:	3c18d440 	lui	t8,0xd440
d44002fc:	8f0e2188 	lw	t6,8584(t8)
d4400300:	0005782b 	sltu	t7,zero,a1
d4400304:	240d0001 	li	t5,1
d4400308:	11cd000d 	beq	t6,t5,d4400340 <lcd_set_lcdclk+0xe8>
d440030c:	00af1823 	subu	v1,a1,t7
d4400310:	2c790020 	sltiu	t9,v1,32
d4400314:	2405001f 	li	a1,31
d4400318:	0079280b 	movn	a1,v1,t9
d440031c:	3c02b001 	lui	v0,0xb001
d4400320:	34420018 	ori	v0,v0,0x18
d4400324:	8c460000 	lw	a2,0(v0)
d4400328:	2407ff60 	li	a3,-160
d440032c:	00c71824 	and	v1,a2,a3
d4400330:	00651825 	or	v1,v1,a1
d4400334:	ac430000 	sw	v1,0(v0)
d4400338:	03e00008 	jr	ra
d440033c:	00000000 	nop
d4400340:	1060fff6 	beqz	v1,d440031c <lcd_set_lcdclk+0xc4>
d4400344:	24050001 	li	a1,1
d4400348:	1000fff1 	b	d4400310 <lcd_set_lcdclk+0xb8>
d440034c:	00031840 	sll	v1,v1,0x1

d4400350 <lcd_hw_get_pin>:
d4400350:	3c02d440 	lui	v0,0xd440
d4400354:	8c452184 	lw	a1,8580(v0)
d4400358:	24040003 	li	a0,3
d440035c:	24a30001 	addiu	v1,a1,1
d4400360:	28680002 	slti	t0,v1,2
d4400364:	24050001 	li	a1,1
d4400368:	00003021 	move	a2,zero
d440036c:	00003821 	move	a3,zero
d4400370:	15000003 	bnez	t0,d4400380 <lcd_hw_get_pin+0x30>
d4400374:	ac432184 	sw	v1,8580(v0)
d4400378:	03e00008 	jr	ra
d440037c:	00001021 	move	v0,zero
d4400380:	09100593 	j	d440164c <multip_get_pinowner>
d4400384:	00000000 	nop

d4400388 <lcd_hw_release_pin>:
d4400388:	3c03d440 	lui	v1,0xd440
d440038c:	8c622184 	lw	v0,8580(v1)
d4400390:	24040003 	li	a0,3
d4400394:	2442ffff 	addiu	v0,v0,-1
d4400398:	04400003 	bltz	v0,d44003a8 <lcd_hw_release_pin+0x20>
d440039c:	24050001 	li	a1,1
d44003a0:	09100596 	j	d4401658 <multip_release_pinowner>
d44003a4:	ac622184 	sw	v0,8580(v1)
d44003a8:	00001021 	move	v0,zero
d44003ac:	03e00008 	jr	ra
d44003b0:	ac602184 	sw	zero,8580(v1)

d44003b4 <lcd_hw_init>:
d44003b4:	27bdffd0 	addiu	sp,sp,-48
d44003b8:	3c05d440 	lui	a1,0xd440
d44003bc:	24a51704 	addiu	a1,a1,5892
d44003c0:	24040003 	li	a0,3
d44003c4:	27a60010 	addiu	a2,sp,16
d44003c8:	afbf002c 	sw	ra,44(sp)
d44003cc:	afb20028 	sw	s2,40(sp)
d44003d0:	afb10024 	sw	s1,36(sp)
d44003d4:	0d10059f 	jal	d440167c <get_gpio>
d44003d8:	afb00020 	sw	s0,32(sp)
d44003dc:	14400007 	bnez	v0,d44003fc <lcd_hw_init+0x48>
d44003e0:	3c07d440 	lui	a3,0xd440
d44003e4:	83a60014 	lb	a2,20(sp)
d44003e8:	8fa40010 	lw	a0,16(sp)
d44003ec:	3c02d440 	lui	v0,0xd440
d44003f0:	3c03d440 	lui	v1,0xd440
d44003f4:	ac44217c 	sw	a0,8572(v0)
d44003f8:	ac662000 	sw	a2,8192(v1)
d44003fc:	24e5170c 	addiu	a1,a3,5900
d4400400:	24040003 	li	a0,3
d4400404:	0d10059f 	jal	d440167c <get_gpio>
d4400408:	27a60010 	addiu	a2,sp,16
d440040c:	14400006 	bnez	v0,d4400428 <lcd_hw_init+0x74>
d4400410:	3c12d440 	lui	s2,0xd440
d4400414:	83aa0014 	lb	t2,20(sp)
d4400418:	8fa80010 	lw	t0,16(sp)
d440041c:	3c09d440 	lui	t1,0xd440
d4400420:	ad2a2004 	sw	t2,8196(t1)
d4400424:	ae482180 	sw	t0,8576(s2)
d4400428:	3c10b001 	lui	s0,0xb001
d440042c:	36060010 	ori	a2,s0,0x10
d4400430:	8e1f0000 	lw	ra,0(s0)
d4400434:	8cc30000 	lw	v1,0(a2)
d4400438:	8cc50000 	lw	a1,0(a2)
d440043c:	7c790900 	ext	t9,v1,0x4,0x2
d4400440:	7cb80980 	ext	t8,a1,0x6,0x2
d4400444:	33f1007f 	andi	s1,ra,0x7f
d4400448:	27270001 	addiu	a3,t9,1
d440044c:	27060001 	addiu	a2,t8,1
d4400450:	00117840 	sll	t7,s1,0x1
d4400454:	0007682b 	sltu	t5,zero,a3
d4400458:	0006702b 	sltu	t6,zero,a2
d440045c:	01f16021 	addu	t4,t7,s1
d4400460:	01ae5824 	and	t3,t5,t6
d4400464:	000c2840 	sll	a1,t4,0x1
d4400468:	11600005 	beqz	t3,d4400480 <lcd_hw_init+0xcc>
d440046c:	00002021 	move	a0,zero
d4400470:	70e61002 	mul	v0,a3,a2
d4400474:	00a2001b 	divu	zero,a1,v0
d4400478:	004001f4 	teq	v0,zero,0x7
d440047c:	00002012 	mflo	a0
d4400480:	0d100096 	jal	d4400258 <lcd_set_lcdclk>
d4400484:	3c11b01c 	lui	s1,0xb01c
d4400488:	0d100599 	jal	d4401664 <enable_module_clk>
d440048c:	24040003 	li	a0,3
d4400490:	0d1000d4 	jal	d4400350 <lcd_hw_get_pin>
d4400494:	00000000 	nop
d4400498:	3627008c 	ori	a3,s1,0x8c
d440049c:	8ce20000 	lw	v0,0(a3)
d44004a0:	3c0803c0 	lui	t0,0x3c0
d44004a4:	00482025 	or	a0,v0,t0
d44004a8:	ace40000 	sw	a0,0(a3)
d44004ac:	36180088 	ori	t8,s0,0x88
d44004b0:	8f050000 	lw	a1,0(t8)
d44004b4:	3c06efff 	lui	a2,0xefff
d44004b8:	34c3ffff 	ori	v1,a2,0xffff
d44004bc:	00a3f824 	and	ra,a1,v1
d44004c0:	3c101000 	lui	s0,0x1000
d44004c4:	03f0c825 	or	t9,ra,s0
d44004c8:	3c10b02a 	lui	s0,0xb02a
d44004cc:	af1f0000 	sw	ra,0(t8)
d44004d0:	36080004 	ori	t0,s0,0x4
d44004d4:	af190000 	sw	t9,0(t8)
d44004d8:	8d0d0000 	lw	t5,0(t0)
d44004dc:	3c0ffc00 	lui	t7,0xfc00
d44004e0:	35eefc00 	ori	t6,t7,0xfc00
d44004e4:	3c0c01df 	lui	t4,0x1df
d44004e8:	01ae5024 	and	t2,t5,t6
d44004ec:	358b031f 	ori	t3,t4,0x31f
d44004f0:	014b4825 	or	t1,t2,t3
d44004f4:	ad090000 	sw	t1,0(t0)
d44004f8:	3606000c 	ori	a2,s0,0xc
d44004fc:	8cc40000 	lw	a0,0(a2)
d4400500:	2402ff0f 	li	v0,-241
d4400504:	3c030631 	lui	v1,0x631
d4400508:	3c190130 	lui	t9,0x130
d440050c:	00823824 	and	a3,a0,v0
d4400510:	361f0010 	ori	ra,s0,0x10
d4400514:	360f0014 	ori	t7,s0,0x14
d4400518:	360d0018 	ori	t5,s0,0x18
d440051c:	34653c6f 	ori	a1,v1,0x3c6f
d4400520:	37382427 	ori	t8,t9,0x2427
d4400524:	3c0e00ff 	lui	t6,0xff
d4400528:	acc70000 	sw	a3,0(a2)
d440052c:	afe50000 	sw	a1,0(ra)
d4400530:	adf80000 	sw	t8,0(t7)
d4400534:	adae0000 	sw	t6,0(t5)
d4400538:	8e0a0000 	lw	t2,0(s0)
d440053c:	3c0c7ff8 	lui	t4,0x7ff8
d4400540:	358b003f 	ori	t3,t4,0x3f
d4400544:	3c090002 	lui	t1,0x2
d4400548:	014b2024 	and	a0,t2,t3
d440054c:	35280081 	ori	t0,t1,0x81
d4400550:	00883825 	or	a3,a0,t0
d4400554:	ae070000 	sw	a3,0(s0)
d4400558:	0d100000 	jal	d4400000 <set_display_pin_status>
d440055c:	00002021 	move	a0,zero
d4400560:	0d10057b 	jal	d44015ec <mdelay>
d4400564:	240400c8 	li	a0,200
d4400568:	0d10057b 	jal	d44015ec <mdelay>
d440056c:	2404000a 	li	a0,10
d4400570:	8e462180 	lw	a2,8576(s2)
d4400574:	10c0002b 	beqz	a2,d4400624 <lcd_hw_init+0x270>
d4400578:	3c10d440 	lui	s0,0xd440
d440057c:	8e072004 	lw	a3,8196(s0)
d4400580:	2ce90020 	sltiu	t1,a3,32
d4400584:	15200030 	bnez	t1,d4400648 <lcd_hw_init+0x294>
d4400588:	24050001 	li	a1,1
d440058c:	2cf90020 	sltiu	t9,a3,32
d4400590:	13200008 	beqz	t9,d44005b4 <lcd_hw_init+0x200>
d4400594:	24040001 	li	a0,1
d4400598:	10c40059 	beq	a2,a0,d4400700 <lcd_hw_init+0x34c>
d440059c:	24110002 	li	s1,2
d44005a0:	50d10074 	beql	a2,s1,d4400774 <lcd_hw_init+0x3c0>
d44005a4:	3c06b01c 	lui	a2,0xb01c
d44005a8:	24030003 	li	v1,3
d44005ac:	10c30080 	beq	a2,v1,d44007b0 <lcd_hw_init+0x3fc>
d44005b0:	00000000 	nop
d44005b4:	0d10057b 	jal	d44015ec <mdelay>
d44005b8:	24040001 	li	a0,1
d44005bc:	8e042004 	lw	a0,8196(s0)
d44005c0:	2c890020 	sltiu	t1,a0,32
d44005c4:	11200008 	beqz	t1,d44005e8 <lcd_hw_init+0x234>
d44005c8:	8e432180 	lw	v1,8576(s2)
d44005cc:	24050001 	li	a1,1
d44005d0:	10650038 	beq	v1,a1,d44006b4 <lcd_hw_init+0x300>
d44005d4:	240b0002 	li	t3,2
d44005d8:	106b0051 	beq	v1,t3,d4400720 <lcd_hw_init+0x36c>
d44005dc:	24180003 	li	t8,3
d44005e0:	1078007b 	beq	v1,t8,d44007d0 <lcd_hw_init+0x41c>
d44005e4:	00000000 	nop
d44005e8:	0d10057b 	jal	d44015ec <mdelay>
d44005ec:	24040003 	li	a0,3
d44005f0:	8e052004 	lw	a1,8196(s0)
d44005f4:	8e442180 	lw	a0,8576(s2)
d44005f8:	2cb20020 	sltiu	s2,a1,32
d44005fc:	12400007 	beqz	s2,d440061c <lcd_hw_init+0x268>
d4400600:	24060001 	li	a2,1
d4400604:	10860021 	beq	a0,a2,d440068c <lcd_hw_init+0x2d8>
d4400608:	24030002 	li	v1,2
d440060c:	10830060 	beq	a0,v1,d4400790 <lcd_hw_init+0x3dc>
d4400610:	24020003 	li	v0,3
d4400614:	10820077 	beq	a0,v0,d44007f4 <lcd_hw_init+0x440>
d4400618:	00000000 	nop
d440061c:	0d10057b 	jal	d44015ec <mdelay>
d4400620:	24040005 	li	a0,5
d4400624:	0d100000 	jal	d4400000 <set_display_pin_status>
d4400628:	24040001 	li	a0,1
d440062c:	8fbf002c 	lw	ra,44(sp)
d4400630:	8fb20028 	lw	s2,40(sp)
d4400634:	8fb10024 	lw	s1,36(sp)
d4400638:	8fb00020 	lw	s0,32(sp)
d440063c:	00001021 	move	v0,zero
d4400640:	03e00008 	jr	ra
d4400644:	27bd0030 	addiu	sp,sp,48
d4400648:	10c50023 	beq	a2,a1,d44006d8 <lcd_hw_init+0x324>
d440064c:	362d0004 	ori	t5,s1,0x4
d4400650:	24190002 	li	t9,2
d4400654:	10d9003b 	beq	a2,t9,d4400744 <lcd_hw_init+0x390>
d4400658:	240a0003 	li	t2,3
d440065c:	14caffcc 	bne	a2,t2,d4400590 <lcd_hw_init+0x1dc>
d4400660:	2cf90020 	sltiu	t9,a3,32
d4400664:	14e0ffca 	bnez	a3,d4400590 <lcd_hw_init+0x1dc>
d4400668:	3c18b002 	lui	t8,0xb002
d440066c:	370b0018 	ori	t3,t8,0x18
d4400670:	8d6e0000 	lw	t6,0(t3)
d4400674:	240fff9f 	li	t7,-97
d4400678:	01cf6824 	and	t5,t6,t7
d440067c:	35ac0030 	ori	t4,t5,0x30
d4400680:	ad6c0000 	sw	t4,0(t3)
d4400684:	1000ffc2 	b	d4400590 <lcd_hw_init+0x1dc>
d4400688:	2cf90020 	sltiu	t9,a3,32
d440068c:	3c10b01c 	lui	s0,0xb01c
d4400690:	36020008 	ori	v0,s0,0x8
d4400694:	8c430000 	lw	v1,0(v0)
d4400698:	00a42004 	sllv	a0,a0,a1
d440069c:	00642825 	or	a1,v1,a0
d44006a0:	ac450000 	sw	a1,0(v0)
d44006a4:	0d10057b 	jal	d44015ec <mdelay>
d44006a8:	24040005 	li	a0,5
d44006ac:	1000ffdd 	b	d4400624 <lcd_hw_init+0x270>
d44006b0:	00000000 	nop
d44006b4:	3c0ab01c 	lui	t2,0xb01c
d44006b8:	35420008 	ori	v0,t2,0x8
d44006bc:	8c4e0000 	lw	t6,0(v0)
d44006c0:	00831804 	sllv	v1,v1,a0
d44006c4:	00037827 	nor	t7,zero,v1
d44006c8:	01cf6824 	and	t5,t6,t7
d44006cc:	ac4d0000 	sw	t5,0(v0)
d44006d0:	1000ffc5 	b	d44005e8 <lcd_hw_init+0x234>
d44006d4:	00000000 	nop
d44006d8:	8daf0000 	lw	t7,0(t5)
d44006dc:	00e66004 	sllv	t4,a2,a3
d44006e0:	000cc027 	nor	t8,zero,t4
d44006e4:	01f87024 	and	t6,t7,t8
d44006e8:	adae0000 	sw	t6,0(t5)
d44006ec:	8e2b0000 	lw	t3,0(s1)
d44006f0:	016c5025 	or	t2,t3,t4
d44006f4:	ae2a0000 	sw	t2,0(s1)
d44006f8:	1000ffa5 	b	d4400590 <lcd_hw_init+0x1dc>
d44006fc:	2cf90020 	sltiu	t9,a3,32
d4400700:	3c1fb01c 	lui	ra,0xb01c
d4400704:	37e20008 	ori	v0,ra,0x8
d4400708:	8c430000 	lw	v1,0(v0)
d440070c:	00e62004 	sllv	a0,a2,a3
d4400710:	00643825 	or	a3,v1,a0
d4400714:	ac470000 	sw	a3,0(v0)
d4400718:	1000ffa6 	b	d44005b4 <lcd_hw_init+0x200>
d440071c:	00000000 	nop
d4400720:	3c0cb01c 	lui	t4,0xb01c
d4400724:	35820014 	ori	v0,t4,0x14
d4400728:	8c4e0000 	lw	t6,0(v0)
d440072c:	00851804 	sllv	v1,a1,a0
d4400730:	00037827 	nor	t7,zero,v1
d4400734:	01cf6824 	and	t5,t6,t7
d4400738:	ac4d0000 	sw	t5,0(v0)
d440073c:	1000ffaa 	b	d44005e8 <lcd_hw_init+0x234>
d4400740:	00000000 	nop
d4400744:	36240010 	ori	a0,s1,0x10
d4400748:	8c880000 	lw	t0,0(a0)
d440074c:	00e52804 	sllv	a1,a1,a3
d4400750:	00054827 	nor	t1,zero,a1
d4400754:	01091024 	and	v0,t0,t1
d4400758:	363f000c 	ori	ra,s1,0xc
d440075c:	ac820000 	sw	v0,0(a0)
d4400760:	8fe30000 	lw	v1,0(ra)
d4400764:	00658825 	or	s1,v1,a1
d4400768:	aff10000 	sw	s1,0(ra)
d440076c:	1000ff88 	b	d4400590 <lcd_hw_init+0x1dc>
d4400770:	2cf90020 	sltiu	t9,a3,32
d4400774:	34c20014 	ori	v0,a2,0x14
d4400778:	8c430000 	lw	v1,0(v0)
d440077c:	00e42004 	sllv	a0,a0,a3
d4400780:	00643825 	or	a3,v1,a0
d4400784:	ac470000 	sw	a3,0(v0)
d4400788:	1000ff8a 	b	d44005b4 <lcd_hw_init+0x200>
d440078c:	00000000 	nop
d4400790:	3c04b01c 	lui	a0,0xb01c
d4400794:	34820014 	ori	v0,a0,0x14
d4400798:	8c430000 	lw	v1,0(v0)
d440079c:	00a62004 	sllv	a0,a2,a1
d44007a0:	00642825 	or	a1,v1,a0
d44007a4:	ac450000 	sw	a1,0(v0)
d44007a8:	1000ffbe 	b	d44006a4 <lcd_hw_init+0x2f0>
d44007ac:	00000000 	nop
d44007b0:	14e0ff80 	bnez	a3,d44005b4 <lcd_hw_init+0x200>
d44007b4:	3c08b002 	lui	t0,0xb002
d44007b8:	35050018 	ori	a1,t0,0x18
d44007bc:	8ca20000 	lw	v0,0(a1)
d44007c0:	34440004 	ori	a0,v0,0x4
d44007c4:	aca40000 	sw	a0,0(a1)
d44007c8:	1000ff7a 	b	d44005b4 <lcd_hw_init+0x200>
d44007cc:	00000000 	nop
d44007d0:	1480ff85 	bnez	a0,d44005e8 <lcd_hw_init+0x234>
d44007d4:	3c07b002 	lui	a3,0xb002
d44007d8:	34f90018 	ori	t9,a3,0x18
d44007dc:	8f310000 	lw	s1,0(t9)
d44007e0:	2406fffb 	li	a2,-5
d44007e4:	0226f824 	and	ra,s1,a2
d44007e8:	af3f0000 	sw	ra,0(t9)
d44007ec:	1000ff7e 	b	d44005e8 <lcd_hw_init+0x234>
d44007f0:	00000000 	nop
d44007f4:	14a0ff89 	bnez	a1,d440061c <lcd_hw_init+0x268>
d44007f8:	3c0bb002 	lui	t3,0xb002
d44007fc:	35680018 	ori	t0,t3,0x18
d4400800:	8d0a0000 	lw	t2,0(t0)
d4400804:	24040005 	li	a0,5
d4400808:	35490004 	ori	t1,t2,0x4
d440080c:	ad090000 	sw	t1,0(t0)
d4400810:	0d10057b 	jal	d44015ec <mdelay>
d4400814:	00000000 	nop
d4400818:	1000ff82 	b	d4400624 <lcd_hw_init+0x270>
d440081c:	00000000 	nop

d4400820 <lcd_hw_exit>:
d4400820:	27bdffe8 	addiu	sp,sp,-24
d4400824:	afbf0010 	sw	ra,16(sp)
d4400828:	0d100000 	jal	d4400000 <set_display_pin_status>
d440082c:	00002021 	move	a0,zero
d4400830:	0d10057b 	jal	d44015ec <mdelay>
d4400834:	240400c8 	li	a0,200
d4400838:	3c05b02a 	lui	a1,0xb02a
d440083c:	3c03b001 	lui	v1,0xb001
d4400840:	34a6000c 	ori	a2,a1,0xc
d4400844:	34a70020 	ori	a3,a1,0x20
d4400848:	240800c0 	li	t0,192
d440084c:	34620018 	ori	v0,v1,0x18
d4400850:	acc80000 	sw	t0,0(a2)
d4400854:	24040003 	li	a0,3
d4400858:	ac400000 	sw	zero,0(v0)
d440085c:	ace00000 	sw	zero,0(a3)
d4400860:	aca00000 	sw	zero,0(a1)
d4400864:	0d10059c 	jal	d4401670 <disable_module_clk>
d4400868:	00000000 	nop
d440086c:	8fbf0010 	lw	ra,16(sp)
d4400870:	00001021 	move	v0,zero
d4400874:	03e00008 	jr	ra
d4400878:	27bd0018 	addiu	sp,sp,24

d440087c <lcd_update_in_boot>:
d440087c:	03e00008 	jr	ra
d4400880:	00001021 	move	v0,zero

d4400884 <lcd_get_disp_attr>:
d4400884:	3c02d440 	lui	v0,0xd440
d4400888:	03e00008 	jr	ra
d440088c:	24422048 	addiu	v0,v0,8264

d4400890 <lcd_ioctl_inner>:
d4400890:	2484b8fe 	addiu	a0,a0,-18178
d4400894:	27bdffd8 	addiu	sp,sp,-40
d4400898:	2c820017 	sltiu	v0,a0,23
d440089c:	afb00010 	sw	s0,16(sp)
d44008a0:	afbf0020 	sw	ra,32(sp)
d44008a4:	afb3001c 	sw	s3,28(sp)
d44008a8:	afb20018 	sw	s2,24(sp)
d44008ac:	afb10014 	sw	s1,20(sp)
d44008b0:	1040001e 	beqz	v0,d440092c <lcd_ioctl_inner+0x9c>
d44008b4:	00a08021 	move	s0,a1
d44008b8:	3c07d440 	lui	a3,0xd440
d44008bc:	00043080 	sll	a2,a0,0x2
d44008c0:	24e31688 	addiu	v1,a3,5768
d44008c4:	00c32821 	addu	a1,a2,v1
d44008c8:	8ca40000 	lw	a0,0(a1)
d44008cc:	00800008 	jr	a0
d44008d0:	00000000 	nop
d44008d4:	12000005 	beqz	s0,d44008ec <lcd_ioctl_inner+0x5c>
d44008d8:	2402ffff 	li	v0,-1
d44008dc:	0d100472 	jal	d44011c8 <backlight_get_level>
d44008e0:	00000000 	nop
d44008e4:	ae020000 	sw	v0,0(s0)
d44008e8:	00001021 	move	v0,zero
d44008ec:	8fbf0020 	lw	ra,32(sp)
d44008f0:	8fb3001c 	lw	s3,28(sp)
d44008f4:	8fb20018 	lw	s2,24(sp)
d44008f8:	8fb10014 	lw	s1,20(sp)
d44008fc:	8fb00010 	lw	s0,16(sp)
d4400900:	03e00008 	jr	ra
d4400904:	27bd0028 	addiu	sp,sp,40
d4400908:	2411005a 	li	s1,90
d440090c:	12110078 	beq	s0,s1,d4400af0 <lcd_ioctl_inner+0x260>
d4400910:	2e1f005b 	sltiu	ra,s0,91
d4400914:	17e0006c 	bnez	ra,d4400ac8 <lcd_ioctl_inner+0x238>
d4400918:	240200b4 	li	v0,180
d440091c:	1202006c 	beq	s0,v0,d4400ad0 <lcd_ioctl_inner+0x240>
d4400920:	2404010e 	li	a0,270
d4400924:	12040073 	beq	s0,a0,d4400af4 <lcd_ioctl_inner+0x264>
d4400928:	3c07d440 	lui	a3,0xd440
d440092c:	8fbf0020 	lw	ra,32(sp)
d4400930:	8fb3001c 	lw	s3,28(sp)
d4400934:	8fb20018 	lw	s2,24(sp)
d4400938:	8fb10014 	lw	s1,20(sp)
d440093c:	8fb00010 	lw	s0,16(sp)
d4400940:	2402ffff 	li	v0,-1
d4400944:	03e00008 	jr	ra
d4400948:	27bd0028 	addiu	sp,sp,40
d440094c:	16000055 	bnez	s0,d4400aa4 <lcd_ioctl_inner+0x214>
d4400950:	00000000 	nop
d4400954:	0d1003a7 	jal	d4400e9c <backlight_set_level>
d4400958:	00002021 	move	a0,zero
d440095c:	00408021 	move	s0,v0
d4400960:	0d100000 	jal	d4400000 <set_display_pin_status>
d4400964:	00002021 	move	a0,zero
d4400968:	1000ffe0 	b	d44008ec <lcd_ioctl_inner+0x5c>
d440096c:	02001021 	move	v0,s0
d4400970:	0d100390 	jal	d4400e40 <backlight_set_low>
d4400974:	02002021 	move	a0,s0
d4400978:	1000ffdc 	b	d44008ec <lcd_ioctl_inner+0x5c>
d440097c:	00001021 	move	v0,zero
d4400980:	3c08d440 	lui	t0,0xd440
d4400984:	8d03218c 	lw	v1,8588(t0)
d4400988:	1000ffd7 	b	d44008e8 <lcd_ioctl_inner+0x58>
d440098c:	ae030000 	sw	v1,0(s0)
d4400990:	3c09d440 	lui	t1,0xd440
d4400994:	8d232190 	lw	v1,8592(t1)
d4400998:	1000ffd3 	b	d44008e8 <lcd_ioctl_inner+0x58>
d440099c:	ae030000 	sw	v1,0(s0)
d44009a0:	0d10008b 	jal	d440022c <lcd_enable_halfclk>
d44009a4:	00000000 	nop
d44009a8:	1000ffd0 	b	d44008ec <lcd_ioctl_inner+0x5c>
d44009ac:	00001021 	move	v0,zero
d44009b0:	0d100091 	jal	d4400244 <lcd_disable_halfclk>
d44009b4:	00000000 	nop
d44009b8:	1000ffcc 	b	d44008ec <lcd_ioctl_inner+0x5c>
d44009bc:	00001021 	move	v0,zero
d44009c0:	3c03d440 	lui	v1,0xd440
d44009c4:	8c69218c 	lw	t1,8588(v1)
d44009c8:	5120ffc8 	beqzl	t1,d44008ec <lcd_ioctl_inner+0x5c>
d44009cc:	00001021 	move	v0,zero
d44009d0:	0d1000ed 	jal	d44003b4 <lcd_hw_init>
d44009d4:	ac60218c 	sw	zero,8588(v1)
d44009d8:	1000ffc4 	b	d44008ec <lcd_ioctl_inner+0x5c>
d44009dc:	00001021 	move	v0,zero
d44009e0:	3c05d440 	lui	a1,0xd440
d44009e4:	8caa218c 	lw	t2,8588(a1)
d44009e8:	24040001 	li	a0,1
d44009ec:	1144ffbe 	beq	t2,a0,d44008e8 <lcd_ioctl_inner+0x58>
d44009f0:	24114e20 	li	s1,20000
d44009f4:	3c18b001 	lui	t8,0xb001
d44009f8:	37130018 	ori	s3,t8,0x18
d44009fc:	8e720000 	lw	s2,0(s3)
d4400a00:	3c10d440 	lui	s0,0xd440
d4400a04:	aca4218c 	sw	a0,8588(a1)
d4400a08:	0d100472 	jal	d44011c8 <backlight_get_level>
d4400a0c:	ae122194 	sw	s2,8596(s0)
d4400a10:	3c0fd440 	lui	t7,0xd440
d4400a14:	00002021 	move	a0,zero
d4400a18:	0d1003a7 	jal	d4400e9c <backlight_set_level>
d4400a1c:	ade22190 	sw	v0,8592(t7)
d4400a20:	0d10057b 	jal	d44015ec <mdelay>
d4400a24:	24040032 	li	a0,50
d4400a28:	3c0eb02a 	lui	t6,0xb02a
d4400a2c:	35c40008 	ori	a0,t6,0x8
d4400a30:	8c8c0000 	lw	t4,0(a0)
d4400a34:	3c0d000f 	lui	t5,0xf
d4400a38:	35a2ffff 	ori	v0,t5,0xffff
d4400a3c:	01825824 	and	t3,t4,v0
d4400a40:	1160000b 	beqz	t3,d4400a70 <lcd_ioctl_inner+0x1e0>
d4400a44:	00809821 	move	s3,a0
d4400a48:	00409021 	move	s2,v0
d4400a4c:	8e790000 	lw	t9,0(s3)
d4400a50:	2631ffff 	addiu	s1,s1,-1
d4400a54:	24040001 	li	a0,1
d4400a58:	0d10057e 	jal	d44015f8 <udelay>
d4400a5c:	03328024 	and	s0,t9,s2
d4400a60:	1a200003 	blez	s1,d4400a70 <lcd_ioctl_inner+0x1e0>
d4400a64:	00000000 	nop
d4400a68:	1600fff8 	bnez	s0,d4400a4c <lcd_ioctl_inner+0x1bc>
d4400a6c:	00000000 	nop
d4400a70:	0d100208 	jal	d4400820 <lcd_hw_exit>
d4400a74:	00000000 	nop
d4400a78:	1000ff9c 	b	d44008ec <lcd_ioctl_inner+0x5c>
d4400a7c:	00001021 	move	v0,zero
d4400a80:	1200ff9a 	beqz	s0,d44008ec <lcd_ioctl_inner+0x5c>
d4400a84:	2402ffff 	li	v0,-1
d4400a88:	3c08d440 	lui	t0,0xd440
d4400a8c:	02002021 	move	a0,s0
d4400a90:	25052048 	addiu	a1,t0,8264
d4400a94:	0d100581 	jal	d4401604 <memcpy>
d4400a98:	2406002c 	li	a2,44
d4400a9c:	1000ff93 	b	d44008ec <lcd_ioctl_inner+0x5c>
d4400aa0:	00001021 	move	v0,zero
d4400aa4:	0d100000 	jal	d4400000 <set_display_pin_status>
d4400aa8:	24040001 	li	a0,1
d4400aac:	0d100575 	jal	d44015d4 <os_time_dly>
d4400ab0:	24040073 	li	a0,115
d4400ab4:	0d1003a7 	jal	d4400e9c <backlight_set_level>
d4400ab8:	02002021 	move	a0,s0
d4400abc:	00408021 	move	s0,v0
d4400ac0:	1000ff8a 	b	d44008ec <lcd_ioctl_inner+0x5c>
d4400ac4:	02001021 	move	v0,s0
d4400ac8:	1600ff99 	bnez	s0,d4400930 <lcd_ioctl_inner+0xa0>
d4400acc:	8fbf0020 	lw	ra,32(sp)
d4400ad0:	3c06d440 	lui	a2,0xd440
d4400ad4:	24c42048 	addiu	a0,a2,8264
d4400ad8:	24050320 	li	a1,800
d4400adc:	240201e0 	li	v0,480
d4400ae0:	ac850014 	sw	a1,20(a0)
d4400ae4:	ac820018 	sw	v0,24(a0)
d4400ae8:	1000ff7f 	b	d44008e8 <lcd_ioctl_inner+0x58>
d4400aec:	ac900010 	sw	s0,16(a0)
d4400af0:	3c07d440 	lui	a3,0xd440
d4400af4:	24e42048 	addiu	a0,a3,8264
d4400af8:	240301e0 	li	v1,480
d4400afc:	24020320 	li	v0,800
d4400b00:	ac830014 	sw	v1,20(a0)
d4400b04:	ac820018 	sw	v0,24(a0)
d4400b08:	1000ff77 	b	d44008e8 <lcd_ioctl_inner+0x58>
d4400b0c:	ac900010 	sw	s0,16(a0)

d4400b10 <lcd_open_inner>:
d4400b10:	27bdffe8 	addiu	sp,sp,-24
d4400b14:	afb00010 	sw	s0,16(sp)
d4400b18:	afbf0014 	sw	ra,20(sp)
d4400b1c:	3c10d440 	lui	s0,0xd440
d4400b20:	8e022198 	lw	v0,8600(s0)
d4400b24:	3c04d440 	lui	a0,0xd440
d4400b28:	24841714 	addiu	a0,a0,5908
d4400b2c:	18400007 	blez	v0,d4400b4c <lcd_open_inner+0x3c>
d4400b30:	24430001 	addiu	v1,v0,1
d4400b34:	ae032198 	sw	v1,8600(s0)
d4400b38:	8fbf0014 	lw	ra,20(sp)
d4400b3c:	8fb00010 	lw	s0,16(sp)
d4400b40:	00001021 	move	v0,zero
d4400b44:	03e00008 	jr	ra
d4400b48:	27bd0018 	addiu	sp,sp,24
d4400b4c:	0d100590 	jal	d4401640 <kernel_sym>
d4400b50:	00000000 	nop
d4400b54:	3c07d440 	lui	a3,0xd440
d4400b58:	8ce5218c 	lw	a1,8588(a3)
d4400b5c:	3c06d440 	lui	a2,0xd440
d4400b60:	24030001 	li	v1,1
d4400b64:	10a3000d 	beq	a1,v1,d4400b9c <lcd_open_inner+0x8c>
d4400b68:	acc221d0 	sw	v0,8656(a2)
d4400b6c:	0d100475 	jal	d44011d4 <backlight_get_pin>
d4400b70:	00000000 	nop
d4400b74:	0d1000d4 	jal	d4400350 <lcd_hw_get_pin>
d4400b78:	00000000 	nop
d4400b7c:	8e082198 	lw	t0,8600(s0)
d4400b80:	25030001 	addiu	v1,t0,1
d4400b84:	ae032198 	sw	v1,8600(s0)
d4400b88:	8fbf0014 	lw	ra,20(sp)
d4400b8c:	8fb00010 	lw	s0,16(sp)
d4400b90:	00001021 	move	v0,zero
d4400b94:	03e00008 	jr	ra
d4400b98:	27bd0018 	addiu	sp,sp,24
d4400b9c:	0d1004be 	jal	d44012f8 <backlight_hw_init>
d4400ba0:	00000000 	nop
d4400ba4:	0d1000d4 	jal	d4400350 <lcd_hw_get_pin>
d4400ba8:	00000000 	nop
d4400bac:	8e082198 	lw	t0,8600(s0)
d4400bb0:	1000fff4 	b	d4400b84 <lcd_open_inner+0x74>
d4400bb4:	25030001 	addiu	v1,t0,1

d4400bb8 <lcd_release_inner>:
d4400bb8:	27bdffe8 	addiu	sp,sp,-24
d4400bbc:	afbf0010 	sw	ra,16(sp)
d4400bc0:	3c06d440 	lui	a2,0xd440
d4400bc4:	8cc22198 	lw	v0,8600(a2)
d4400bc8:	3c04d440 	lui	a0,0xd440
d4400bcc:	24841724 	addiu	a0,a0,5924
d4400bd0:	00002821 	move	a1,zero
d4400bd4:	10400013 	beqz	v0,d4400c24 <lcd_release_inner+0x6c>
d4400bd8:	2443ffff 	addiu	v1,v0,-1
d4400bdc:	18600005 	blez	v1,d4400bf4 <lcd_release_inner+0x3c>
d4400be0:	acc32198 	sw	v1,8600(a2)
d4400be4:	8fbf0010 	lw	ra,16(sp)
d4400be8:	00a01021 	move	v0,a1
d4400bec:	03e00008 	jr	ra
d4400bf0:	27bd0018 	addiu	sp,sp,24
d4400bf4:	0d10049c 	jal	d4401270 <backlight_release_pin>
d4400bf8:	00000000 	nop
d4400bfc:	0d1000e2 	jal	d4400388 <lcd_hw_release_pin>
d4400c00:	00000000 	nop
d4400c04:	3c05d440 	lui	a1,0xd440
d4400c08:	24030001 	li	v1,1
d4400c0c:	aca3218c 	sw	v1,8588(a1)
d4400c10:	8fbf0010 	lw	ra,16(sp)
d4400c14:	00002821 	move	a1,zero
d4400c18:	00a01021 	move	v0,a1
d4400c1c:	03e00008 	jr	ra
d4400c20:	27bd0018 	addiu	sp,sp,24
d4400c24:	0d100578 	jal	d44015e0 <printf>
d4400c28:	00000000 	nop
d4400c2c:	2405ffff 	li	a1,-1
d4400c30:	8fbf0010 	lw	ra,16(sp)
d4400c34:	00a01021 	move	v0,a1
d4400c38:	03e00008 	jr	ra
d4400c3c:	27bd0018 	addiu	sp,sp,24

d4400c40 <bl_get_gpio>:
d4400c40:	27bdffd8 	addiu	sp,sp,-40
d4400c44:	afbf0020 	sw	ra,32(sp)
d4400c48:	3c07d440 	lui	a3,0xd440
d4400c4c:	8ce221bc 	lw	v0,8636(a3)
d4400c50:	3c05d440 	lui	a1,0xd440
d4400c54:	24030001 	li	v1,1
d4400c58:	24a5175c 	addiu	a1,a1,5980
d4400c5c:	24040003 	li	a0,3
d4400c60:	1043000b 	beq	v0,v1,d4400c90 <bl_get_gpio+0x50>
d4400c64:	27a60010 	addiu	a2,sp,16
d4400c68:	0d10059f 	jal	d440167c <get_gpio>
d4400c6c:	ace321bc 	sw	v1,8636(a3)
d4400c70:	14400008 	bnez	v0,d4400c94 <bl_get_gpio+0x54>
d4400c74:	8fbf0020 	lw	ra,32(sp)
d4400c78:	83a60014 	lb	a2,20(sp)
d4400c7c:	8fa40010 	lw	a0,16(sp)
d4400c80:	3c07d440 	lui	a3,0xd440
d4400c84:	3c03d440 	lui	v1,0xd440
d4400c88:	ace421b8 	sw	a0,8632(a3)
d4400c8c:	ac6620a4 	sw	a2,8356(v1)
d4400c90:	8fbf0020 	lw	ra,32(sp)
d4400c94:	03e00008 	jr	ra
d4400c98:	27bd0028 	addiu	sp,sp,40

d4400c9c <_pwm_reg_init>:
d4400c9c:	24020002 	li	v0,2
d4400ca0:	10820021 	beq	a0,v0,d4400d28 <_pwm_reg_init+0x8c>
d4400ca4:	28830003 	slti	v1,a0,3
d4400ca8:	1460000c 	bnez	v1,d4400cdc <_pwm_reg_init+0x40>
d4400cac:	24050001 	li	a1,1
d4400cb0:	24060003 	li	a2,3
d4400cb4:	1086002d 	beq	a0,a2,d4400d6c <_pwm_reg_init+0xd0>
d4400cb8:	3c0cd440 	lui	t4,0xd440
d4400cbc:	3c19d440 	lui	t9,0xd440
d4400cc0:	3c05d440 	lui	a1,0xd440
d4400cc4:	3c18d440 	lui	t8,0xd440
d4400cc8:	27241764 	addiu	a0,t9,5988
d4400ccc:	24a51794 	addiu	a1,a1,6036
d4400cd0:	270716e4 	addiu	a3,t8,5860
d4400cd4:	09100578 	j	d44015e0 <printf>
d4400cd8:	24060086 	li	a2,134
d4400cdc:	1485fff8 	bne	a0,a1,d4400cc0 <_pwm_reg_init+0x24>
d4400ce0:	3c19d440 	lui	t9,0xd440
d4400ce4:	3c0bd440 	lui	t3,0xd440
d4400ce8:	3c09b001 	lui	t1,0xb001
d4400cec:	3c07b01c 	lui	a3,0xb01c
d4400cf0:	2565219c 	addiu	a1,t3,8604
d4400cf4:	240dffff 	li	t5,-1
d4400cf8:	240c0029 	li	t4,41
d4400cfc:	240a0009 	li	t2,9
d4400d00:	35280060 	ori	t0,t1,0x60
d4400d04:	34e40044 	ori	a0,a3,0x44
d4400d08:	3c020020 	lui	v0,0x20
d4400d0c:	acad0010 	sw	t5,16(a1)
d4400d10:	ad6c219c 	sw	t4,8604(t3)
d4400d14:	acaa0004 	sw	t2,4(a1)
d4400d18:	aca80008 	sw	t0,8(a1)
d4400d1c:	aca4000c 	sw	a0,12(a1)
d4400d20:	03e00008 	jr	ra
d4400d24:	aca20014 	sw	v0,20(a1)
d4400d28:	3c06d440 	lui	a2,0xd440
d4400d2c:	24c5219c 	addiu	a1,a2,8604
d4400d30:	2402000a 	li	v0,10
d4400d34:	3c19b001 	lui	t9,0xb001
d4400d38:	3c0fb01c 	lui	t7,0xb01c
d4400d3c:	2404fbff 	li	a0,-1025
d4400d40:	2403002a 	li	v1,42
d4400d44:	aca20004 	sw	v0,4(a1)
d4400d48:	37380064 	ori	t8,t9,0x64
d4400d4c:	35ee0048 	ori	t6,t7,0x48
d4400d50:	24020800 	li	v0,2048
d4400d54:	aca40010 	sw	a0,16(a1)
d4400d58:	acc3219c 	sw	v1,8604(a2)
d4400d5c:	acb80008 	sw	t8,8(a1)
d4400d60:	acae000c 	sw	t6,12(a1)
d4400d64:	03e00008 	jr	ra
d4400d68:	aca20014 	sw	v0,20(a1)
d4400d6c:	3c0ff7ff 	lui	t7,0xf7ff
d4400d70:	3c0ab001 	lui	t2,0xb001
d4400d74:	3c08b01c 	lui	t0,0xb01c
d4400d78:	2585219c 	addiu	a1,t4,8604
d4400d7c:	35eeffff 	ori	t6,t7,0xffff
d4400d80:	240d002b 	li	t5,43
d4400d84:	240b000b 	li	t3,11
d4400d88:	35490068 	ori	t1,t2,0x68
d4400d8c:	3507004c 	ori	a3,t0,0x4c
d4400d90:	3c021000 	lui	v0,0x1000
d4400d94:	acae0010 	sw	t6,16(a1)
d4400d98:	ad8d219c 	sw	t5,8604(t4)
d4400d9c:	acab0004 	sw	t3,4(a1)
d4400da0:	aca90008 	sw	t1,8(a1)
d4400da4:	aca7000c 	sw	a3,12(a1)
d4400da8:	03e00008 	jr	ra
d4400dac:	aca20014 	sw	v0,20(a1)

d4400db0 <_set_pwm_mode>:
d4400db0:	27bdffe0 	addiu	sp,sp,-32
d4400db4:	3c03d440 	lui	v1,0xd440
d4400db8:	2c820040 	sltiu	v0,a0,64
d4400dbc:	afb10014 	sw	s1,20(sp)
d4400dc0:	afb00010 	sw	s0,16(sp)
d4400dc4:	afbf0018 	sw	ra,24(sp)
d4400dc8:	2471219c 	addiu	s1,v1,8604
d4400dcc:	00808021 	move	s0,a0
d4400dd0:	1040000d 	beqz	v0,d4400e08 <_set_pwm_mode+0x58>
d4400dd4:	2405ffff 	li	a1,-1
d4400dd8:	8e22000c 	lw	v0,12(s1)
d4400ddc:	10400014 	beqz	v0,d4400e30 <_set_pwm_mode+0x80>
d4400de0:	24040001 	li	a0,1
d4400de4:	8c440000 	lw	a0,0(v0)
d4400de8:	00002821 	move	a1,zero
d4400dec:	1200000c 	beqz	s0,d4400e20 <_set_pwm_mode+0x70>
d4400df0:	34830100 	ori	v1,a0,0x100
d4400df4:	2409ffc0 	li	t1,-64
d4400df8:	00694024 	and	t0,v1,t1
d4400dfc:	8e24000c 	lw	a0,12(s1)
d4400e00:	01103825 	or	a3,t0,s0
d4400e04:	ac870000 	sw	a3,0(a0)
d4400e08:	8fbf0018 	lw	ra,24(sp)
d4400e0c:	8fb10014 	lw	s1,20(sp)
d4400e10:	8fb00010 	lw	s0,16(sp)
d4400e14:	00a01021 	move	v0,a1
d4400e18:	03e00008 	jr	ra
d4400e1c:	27bd0020 	addiu	sp,sp,32
d4400e20:	2406feff 	li	a2,-257
d4400e24:	00861824 	and	v1,a0,a2
d4400e28:	1000fff2 	b	d4400df4 <_set_pwm_mode+0x44>
d4400e2c:	2410003f 	li	s0,63
d4400e30:	0d100327 	jal	d4400c9c <_pwm_reg_init>
d4400e34:	00000000 	nop
d4400e38:	1000ffea 	b	d4400de4 <_set_pwm_mode+0x34>
d4400e3c:	8e22000c 	lw	v0,12(s1)

d4400e40 <backlight_set_low>:
d4400e40:	27bdffe8 	addiu	sp,sp,-24
d4400e44:	24020001 	li	v0,1
d4400e48:	1082000f 	beq	a0,v0,d4400e88 <backlight_set_low+0x48>
d4400e4c:	afbf0010 	sw	ra,16(sp)
d4400e50:	1480000a 	bnez	a0,d4400e7c <backlight_set_low+0x3c>
d4400e54:	2402ffff 	li	v0,-1
d4400e58:	3c09d440 	lui	t1,0xd440
d4400e5c:	8d282074 	lw	t0,8308(t1)
d4400e60:	3c07d440 	lui	a3,0xd440
d4400e64:	00082080 	sll	a0,t0,0x2
d4400e68:	24e62078 	addiu	a2,a3,8312
d4400e6c:	00862821 	addu	a1,a0,a2
d4400e70:	0d10036c 	jal	d4400db0 <_set_pwm_mode>
d4400e74:	8ca40000 	lw	a0,0(a1)
d4400e78:	00001021 	move	v0,zero
d4400e7c:	8fbf0010 	lw	ra,16(sp)
d4400e80:	03e00008 	jr	ra
d4400e84:	27bd0018 	addiu	sp,sp,24
d4400e88:	3c03d440 	lui	v1,0xd440
d4400e8c:	0d10036c 	jal	d4400db0 <_set_pwm_mode>
d4400e90:	8c6420ac 	lw	a0,8364(v1)
d4400e94:	1000fff9 	b	d4400e7c <backlight_set_low+0x3c>
d4400e98:	00001021 	move	v0,zero

d4400e9c <backlight_set_level>:
d4400e9c:	27bdffe0 	addiu	sp,sp,-32
d4400ea0:	afb00010 	sw	s0,16(sp)
d4400ea4:	3c02d440 	lui	v0,0xd440
d4400ea8:	afbf0018 	sw	ra,24(sp)
d4400eac:	afb10014 	sw	s1,20(sp)
d4400eb0:	8c4520a8 	lw	a1,8360(v0)
d4400eb4:	00808021 	move	s0,a0
d4400eb8:	00a4182b 	sltu	v1,a1,a0
d4400ebc:	14600021 	bnez	v1,d4400f44 <backlight_set_level+0xa8>
d4400ec0:	2402ffff 	li	v0,-1
d4400ec4:	0d100310 	jal	d4400c40 <bl_get_gpio>
d4400ec8:	3c11d440 	lui	s1,0xd440
d4400ecc:	8e2721b8 	lw	a3,8632(s1)
d4400ed0:	14e00021 	bnez	a3,d4400f58 <backlight_set_level+0xbc>
d4400ed4:	3c0cd440 	lui	t4,0xd440
d4400ed8:	00105080 	sll	t2,s0,0x2
d4400edc:	258b2078 	addiu	t3,t4,8312
d4400ee0:	014b4821 	addu	t1,t2,t3
d4400ee4:	0d10036c 	jal	d4400db0 <_set_pwm_mode>
d4400ee8:	8d240000 	lw	a0,0(t1)
d4400eec:	8e2721b8 	lw	a3,8632(s1)
d4400ef0:	3c11d440 	lui	s1,0xd440
d4400ef4:	10e00012 	beqz	a3,d4400f40 <backlight_set_level+0xa4>
d4400ef8:	ae302074 	sw	s0,8308(s1)
d4400efc:	12000011 	beqz	s0,d4400f44 <backlight_set_level+0xa8>
d4400f00:	00001021 	move	v0,zero
d4400f04:	3c0dd440 	lui	t5,0xd440
d4400f08:	8da820a4 	lw	t0,8356(t5)
d4400f0c:	2d100020 	sltiu	s0,t0,32
d4400f10:	16000024 	bnez	s0,d4400fa4 <backlight_set_level+0x108>
d4400f14:	24060001 	li	a2,1
d4400f18:	2d180020 	sltiu	t8,t0,32
d4400f1c:	13000008 	beqz	t8,d4400f40 <backlight_set_level+0xa4>
d4400f20:	24040001 	li	a0,1
d4400f24:	10e40060 	beq	a3,a0,d44010a8 <backlight_set_level+0x20c>
d4400f28:	241f0002 	li	ra,2
d4400f2c:	50ff0086 	beql	a3,ra,d4401148 <backlight_set_level+0x2ac>
d4400f30:	3c07b01c 	lui	a3,0xb01c
d4400f34:	24040003 	li	a0,3
d4400f38:	10e40047 	beq	a3,a0,d4401058 <backlight_set_level+0x1bc>
d4400f3c:	00000000 	nop
d4400f40:	00001021 	move	v0,zero
d4400f44:	8fbf0018 	lw	ra,24(sp)
d4400f48:	8fb10014 	lw	s1,20(sp)
d4400f4c:	8fb00010 	lw	s0,16(sp)
d4400f50:	03e00008 	jr	ra
d4400f54:	27bd0020 	addiu	sp,sp,32
d4400f58:	1600000e 	bnez	s0,d4400f94 <backlight_set_level+0xf8>
d4400f5c:	3c06d440 	lui	a2,0xd440
d4400f60:	8cc820a4 	lw	t0,8356(a2)
d4400f64:	2d040020 	sltiu	a0,t0,32
d4400f68:	1480001f 	bnez	a0,d4400fe8 <backlight_set_level+0x14c>
d4400f6c:	24060001 	li	a2,1
d4400f70:	2d0d0020 	sltiu	t5,t0,32
d4400f74:	11a00007 	beqz	t5,d4400f94 <backlight_set_level+0xf8>
d4400f78:	24030001 	li	v1,1
d4400f7c:	10e3003f 	beq	a3,v1,d440107c <backlight_set_level+0x1e0>
d4400f80:	240f0002 	li	t7,2
d4400f84:	10ef0067 	beq	a3,t7,d4401124 <backlight_set_level+0x288>
d4400f88:	241f0003 	li	ra,3
d4400f8c:	10ff0027 	beq	a3,ra,d440102c <backlight_set_level+0x190>
d4400f90:	00000000 	nop
d4400f94:	0d10057b 	jal	d44015ec <mdelay>
d4400f98:	2404000a 	li	a0,10
d4400f9c:	1000ffce 	b	d4400ed8 <backlight_set_level+0x3c>
d4400fa0:	3c0cd440 	lui	t4,0xd440
d4400fa4:	10e60053 	beq	a3,a2,d44010f4 <backlight_set_level+0x258>
d4400fa8:	241f0002 	li	ra,2
d4400fac:	10ff007a 	beq	a3,ra,d4401198 <backlight_set_level+0x2fc>
d4400fb0:	3c04b01c 	lui	a0,0xb01c
d4400fb4:	24060003 	li	a2,3
d4400fb8:	14e6ffd8 	bne	a3,a2,d4400f1c <backlight_set_level+0x80>
d4400fbc:	2d180020 	sltiu	t8,t0,32
d4400fc0:	1500ffd6 	bnez	t0,d4400f1c <backlight_set_level+0x80>
d4400fc4:	3c0fb002 	lui	t7,0xb002
d4400fc8:	35eb0018 	ori	t3,t7,0x18
d4400fcc:	8d6d0000 	lw	t5,0(t3)
d4400fd0:	240eff9f 	li	t6,-97
d4400fd4:	01ae8024 	and	s0,t5,t6
d4400fd8:	360c0030 	ori	t4,s0,0x30
d4400fdc:	ad6c0000 	sw	t4,0(t3)
d4400fe0:	1000ffce 	b	d4400f1c <backlight_set_level+0x80>
d4400fe4:	2d180020 	sltiu	t8,t0,32
d4400fe8:	10e60037 	beq	a3,a2,d44010c8 <backlight_set_level+0x22c>
d4400fec:	3c04b01c 	lui	a0,0xb01c
d4400ff0:	240d0002 	li	t5,2
d4400ff4:	10ed005b 	beq	a3,t5,d4401164 <backlight_set_level+0x2c8>
d4400ff8:	24020003 	li	v0,3
d4400ffc:	14e2ffdd 	bne	a3,v0,d4400f74 <backlight_set_level+0xd8>
d4401000:	2d0d0020 	sltiu	t5,t0,32
d4401004:	1500ffdb 	bnez	t0,d4400f74 <backlight_set_level+0xd8>
d4401008:	3c0cb002 	lui	t4,0xb002
d440100c:	35860018 	ori	a2,t4,0x18
d4401010:	8cca0000 	lw	t2,0(a2)
d4401014:	240bff9f 	li	t3,-97
d4401018:	014b4824 	and	t1,t2,t3
d440101c:	35240030 	ori	a0,t1,0x30
d4401020:	acc40000 	sw	a0,0(a2)
d4401024:	1000ffd5 	b	d4400f7c <backlight_set_level+0xe0>
d4401028:	24030001 	li	v1,1
d440102c:	1500ffd9 	bnez	t0,d4400f94 <backlight_set_level+0xf8>
d4401030:	3c02b002 	lui	v0,0xb002
d4401034:	34450018 	ori	a1,v0,0x18
d4401038:	8ca60000 	lw	a2,0(a1)
d440103c:	2404fffb 	li	a0,-5
d4401040:	00c41824 	and	v1,a2,a0
d4401044:	aca30000 	sw	v1,0(a1)
d4401048:	0d10057b 	jal	d44015ec <mdelay>
d440104c:	2404000a 	li	a0,10
d4401050:	1000ffa1 	b	d4400ed8 <backlight_set_level+0x3c>
d4401054:	3c0cd440 	lui	t4,0xd440
d4401058:	5500ffba 	bnezl	t0,d4400f44 <backlight_set_level+0xa8>
d440105c:	00001021 	move	v0,zero
d4401060:	3c03b002 	lui	v1,0xb002
d4401064:	34650018 	ori	a1,v1,0x18
d4401068:	8cb10000 	lw	s1,0(a1)
d440106c:	36220004 	ori	v0,s1,0x4
d4401070:	aca20000 	sw	v0,0(a1)
d4401074:	1000ffb3 	b	d4400f44 <backlight_set_level+0xa8>
d4401078:	00001021 	move	v0,zero
d440107c:	3c0eb01c 	lui	t6,0xb01c
d4401080:	35c20008 	ori	v0,t6,0x8
d4401084:	01071804 	sllv	v1,a3,t0
d4401088:	8c580000 	lw	t8,0(v0)
d440108c:	0003c827 	nor	t9,zero,v1
d4401090:	03194024 	and	t0,t8,t9
d4401094:	ac480000 	sw	t0,0(v0)
d4401098:	0d10057b 	jal	d44015ec <mdelay>
d440109c:	2404000a 	li	a0,10
d44010a0:	1000ff8d 	b	d4400ed8 <backlight_set_level+0x3c>
d44010a4:	3c0cd440 	lui	t4,0xd440
d44010a8:	3c19b01c 	lui	t9,0xb01c
d44010ac:	37220008 	ori	v0,t9,0x8
d44010b0:	8c430000 	lw	v1,0(v0)
d44010b4:	01072004 	sllv	a0,a3,t0
d44010b8:	00644025 	or	t0,v1,a0
d44010bc:	ac480000 	sw	t0,0(v0)
d44010c0:	1000ffa0 	b	d4400f44 <backlight_set_level+0xa8>
d44010c4:	00001021 	move	v0,zero
d44010c8:	34890004 	ori	t1,a0,0x4
d44010cc:	8d2b0000 	lw	t3,0(t1)
d44010d0:	01073004 	sllv	a2,a3,t0
d44010d4:	00066027 	nor	t4,zero,a2
d44010d8:	016c5024 	and	t2,t3,t4
d44010dc:	ad2a0000 	sw	t2,0(t1)
d44010e0:	8c850000 	lw	a1,0(a0)
d44010e4:	00a61825 	or	v1,a1,a2
d44010e8:	ac830000 	sw	v1,0(a0)
d44010ec:	1000ffa1 	b	d4400f74 <backlight_set_level+0xd8>
d44010f0:	2d0d0020 	sltiu	t5,t0,32
d44010f4:	3c04b01c 	lui	a0,0xb01c
d44010f8:	348e0004 	ori	t6,a0,0x4
d44010fc:	8dd80000 	lw	t8,0(t6)
d4401100:	01073004 	sllv	a2,a3,t0
d4401104:	0006c827 	nor	t9,zero,a2
d4401108:	03197824 	and	t7,t8,t9
d440110c:	adcf0000 	sw	t7,0(t6)
d4401110:	8c8a0000 	lw	t2,0(a0)
d4401114:	01464825 	or	t1,t2,a2
d4401118:	ac890000 	sw	t1,0(a0)
d440111c:	1000ff7f 	b	d4400f1c <backlight_set_level+0x80>
d4401120:	2d180020 	sltiu	t8,t0,32
d4401124:	3c07b01c 	lui	a3,0xb01c
d4401128:	34e20014 	ori	v0,a3,0x14
d440112c:	01031804 	sllv	v1,v1,t0
d4401130:	8c580000 	lw	t8,0(v0)
d4401134:	0003c827 	nor	t9,zero,v1
d4401138:	03194024 	and	t0,t8,t9
d440113c:	ac480000 	sw	t0,0(v0)
d4401140:	1000ffd5 	b	d4401098 <backlight_set_level+0x1fc>
d4401144:	00000000 	nop
d4401148:	34e20014 	ori	v0,a3,0x14
d440114c:	8c430000 	lw	v1,0(v0)
d4401150:	01042004 	sllv	a0,a0,t0
d4401154:	00644025 	or	t0,v1,a0
d4401158:	ac480000 	sw	t0,0(v0)
d440115c:	1000ff79 	b	d4400f44 <backlight_set_level+0xa8>
d4401160:	00001021 	move	v0,zero
d4401164:	3c0eb01c 	lui	t6,0xb01c
d4401168:	35cf0010 	ori	t7,t6,0x10
d440116c:	8df90000 	lw	t9,0(t7)
d4401170:	01063004 	sllv	a2,a2,t0
d4401174:	0006f827 	nor	ra,zero,a2
d4401178:	033fc024 	and	t8,t9,ra
d440117c:	adf80000 	sw	t8,0(t7)
d4401180:	35c4000c 	ori	a0,t6,0xc
d4401184:	8c850000 	lw	a1,0(a0)
d4401188:	00a61825 	or	v1,a1,a2
d440118c:	ac830000 	sw	v1,0(a0)
d4401190:	1000ff78 	b	d4400f74 <backlight_set_level+0xd8>
d4401194:	2d0d0020 	sltiu	t5,t0,32
d4401198:	34850010 	ori	a1,a0,0x10
d440119c:	8cb10000 	lw	s1,0(a1)
d44011a0:	01063004 	sllv	a2,a2,t0
d44011a4:	00061827 	nor	v1,zero,a2
d44011a8:	02231024 	and	v0,s1,v1
d44011ac:	aca20000 	sw	v0,0(a1)
d44011b0:	3484000c 	ori	a0,a0,0xc
d44011b4:	8c8a0000 	lw	t2,0(a0)
d44011b8:	01464825 	or	t1,t2,a2
d44011bc:	ac890000 	sw	t1,0(a0)
d44011c0:	1000ff56 	b	d4400f1c <backlight_set_level+0x80>
d44011c4:	2d180020 	sltiu	t8,t0,32

d44011c8 <backlight_get_level>:
d44011c8:	3c03d440 	lui	v1,0xd440
d44011cc:	03e00008 	jr	ra
d44011d0:	8c622074 	lw	v0,8308(v1)

d44011d4 <backlight_get_pin>:
d44011d4:	27bdffe8 	addiu	sp,sp,-24
d44011d8:	afb00010 	sw	s0,16(sp)
d44011dc:	afbf0014 	sw	ra,20(sp)
d44011e0:	3c10d440 	lui	s0,0xd440
d44011e4:	8e02219c 	lw	v0,8604(s0)
d44011e8:	1040000f 	beqz	v0,d4401228 <backlight_get_pin+0x54>
d44011ec:	24040001 	li	a0,1
d44011f0:	3c08d440 	lui	t0,0xd440
d44011f4:	8d0621b4 	lw	a2,8628(t0)
d44011f8:	24050001 	li	a1,1
d44011fc:	24c30001 	addiu	v1,a2,1
d4401200:	28640002 	slti	a0,v1,2
d4401204:	00003021 	move	a2,zero
d4401208:	00003821 	move	a3,zero
d440120c:	14800011 	bnez	a0,d4401254 <backlight_get_pin+0x80>
d4401210:	ad0321b4 	sw	v1,8628(t0)
d4401214:	8fbf0014 	lw	ra,20(sp)
d4401218:	8fb00010 	lw	s0,16(sp)
d440121c:	00001021 	move	v0,zero
d4401220:	03e00008 	jr	ra
d4401224:	27bd0018 	addiu	sp,sp,24
d4401228:	0d100327 	jal	d4400c9c <_pwm_reg_init>
d440122c:	00000000 	nop
d4401230:	3c08d440 	lui	t0,0xd440
d4401234:	8d0621b4 	lw	a2,8628(t0)
d4401238:	24050001 	li	a1,1
d440123c:	24c30001 	addiu	v1,a2,1
d4401240:	28640002 	slti	a0,v1,2
d4401244:	00003021 	move	a2,zero
d4401248:	00003821 	move	a3,zero
d440124c:	1080fff1 	beqz	a0,d4401214 <backlight_get_pin+0x40>
d4401250:	ad0321b4 	sw	v1,8628(t0)
d4401254:	0d100593 	jal	d440164c <multip_get_pinowner>
d4401258:	8e04219c 	lw	a0,8604(s0)
d440125c:	8fbf0014 	lw	ra,20(sp)
d4401260:	8fb00010 	lw	s0,16(sp)
d4401264:	00001021 	move	v0,zero
d4401268:	03e00008 	jr	ra
d440126c:	27bd0018 	addiu	sp,sp,24

d4401270 <backlight_release_pin>:
d4401270:	27bdffe8 	addiu	sp,sp,-24
d4401274:	afb00010 	sw	s0,16(sp)
d4401278:	afbf0014 	sw	ra,20(sp)
d440127c:	3c10d440 	lui	s0,0xd440
d4401280:	8e02219c 	lw	v0,8604(s0)
d4401284:	10400016 	beqz	v0,d44012e0 <backlight_release_pin+0x70>
d4401288:	24040001 	li	a0,1
d440128c:	3c03d440 	lui	v1,0xd440
d4401290:	8c6421b4 	lw	a0,8628(v1)
d4401294:	2482ffff 	addiu	v0,a0,-1
d4401298:	0440000b 	bltz	v0,d44012c8 <backlight_release_pin+0x58>
d440129c:	8e04219c 	lw	a0,8604(s0)
d44012a0:	0d10059c 	jal	d4401670 <disable_module_clk>
d44012a4:	ac6221b4 	sw	v0,8628(v1)
d44012a8:	8e04219c 	lw	a0,8604(s0)
d44012ac:	0d100596 	jal	d4401658 <multip_release_pinowner>
d44012b0:	24050001 	li	a1,1
d44012b4:	8fbf0014 	lw	ra,20(sp)
d44012b8:	8fb00010 	lw	s0,16(sp)
d44012bc:	00001021 	move	v0,zero
d44012c0:	03e00008 	jr	ra
d44012c4:	27bd0018 	addiu	sp,sp,24
d44012c8:	8fbf0014 	lw	ra,20(sp)
d44012cc:	8fb00010 	lw	s0,16(sp)
d44012d0:	00001021 	move	v0,zero
d44012d4:	27bd0018 	addiu	sp,sp,24
d44012d8:	03e00008 	jr	ra
d44012dc:	ac6021b4 	sw	zero,8628(v1)
d44012e0:	0d100327 	jal	d4400c9c <_pwm_reg_init>
d44012e4:	00000000 	nop
d44012e8:	1000ffe9 	b	d4401290 <backlight_release_pin+0x20>
d44012ec:	3c03d440 	lui	v1,0xd440

d44012f0 <backlight_level_init>:
d44012f0:	03e00008 	jr	ra
d44012f4:	00001021 	move	v0,zero

d44012f8 <backlight_hw_init>:
d44012f8:	27bdffe8 	addiu	sp,sp,-24
d44012fc:	afbf0010 	sw	ra,16(sp)
d4401300:	0d100310 	jal	d4400c40 <bl_get_gpio>
d4401304:	00000000 	nop
d4401308:	0d100327 	jal	d4400c9c <_pwm_reg_init>
d440130c:	24040001 	li	a0,1
d4401310:	0d1003a7 	jal	d4400e9c <backlight_set_level>
d4401314:	00002021 	move	a0,zero
d4401318:	3c05d440 	lui	a1,0xd440
d440131c:	24ab219c 	addiu	t3,a1,8604
d4401320:	8d640008 	lw	a0,8(t3)
d4401324:	240acfff 	li	t2,-12289
d4401328:	8c890000 	lw	t1,0(a0)
d440132c:	2403fc00 	li	v1,-1024
d4401330:	012a4024 	and	t0,t1,t2
d4401334:	35071000 	ori	a3,t0,0x1000
d4401338:	00e33024 	and	a2,a3,v1
d440133c:	34c20010 	ori	v0,a2,0x10
d4401340:	ac820000 	sw	v0,0(a0)
d4401344:	0d100599 	jal	d4401664 <enable_module_clk>
d4401348:	8ca4219c 	lw	a0,8604(a1)
d440134c:	0d10057b 	jal	d44015ec <mdelay>
d4401350:	2404000a 	li	a0,10
d4401354:	0d100475 	jal	d44011d4 <backlight_get_pin>
d4401358:	00000000 	nop
d440135c:	8fbf0010 	lw	ra,16(sp)
d4401360:	00001021 	move	v0,zero
d4401364:	03e00008 	jr	ra
d4401368:	27bd0018 	addiu	sp,sp,24

d440136c <lcd_llseek>:
d440136c:	00001021 	move	v0,zero
d4401370:	03e00008 	jr	ra
d4401374:	00001821 	move	v1,zero

d4401378 <lcd_read>:
d4401378:	03e00008 	jr	ra
d440137c:	00001021 	move	v0,zero

d4401380 <lcd_write>:
d4401380:	03e00008 	jr	ra
d4401384:	00001021 	move	v0,zero

d4401388 <lcd_ioctl>:
d4401388:	00c02021 	move	a0,a2
d440138c:	09100224 	j	d4400890 <lcd_ioctl_inner>
d4401390:	00e02821 	move	a1,a3

d4401394 <lcd_open>:
d4401394:	091002c4 	j	d4400b10 <lcd_open_inner>
d4401398:	00000000 	nop

d440139c <lcd_release>:
d440139c:	091002ee 	j	d4400bb8 <lcd_release_inner>
d44013a0:	00000000 	nop

d44013a4 <get_lcd_inited_in_boot>:
d44013a4:	3c04d440 	lui	a0,0xd440
d44013a8:	27bdffe0 	addiu	sp,sp,-32
d44013ac:	248417a8 	addiu	a0,a0,6056
d44013b0:	24020001 	li	v0,1
d44013b4:	afbf0018 	sw	ra,24(sp)
d44013b8:	0d100590 	jal	d4401640 <kernel_sym>
d44013bc:	a3a20010 	sb	v0,16(sp)
d44013c0:	10400003 	beqz	v0,d44013d0 <get_lcd_inited_in_boot+0x2c>
d44013c4:	27a40010 	addiu	a0,sp,16
d44013c8:	0040f809 	jalr	v0
d44013cc:	00000000 	nop
d44013d0:	93a50010 	lbu	a1,16(sp)
d44013d4:	30a30001 	andi	v1,a1,0x1
d44013d8:	10600005 	beqz	v1,d44013f0 <get_lcd_inited_in_boot+0x4c>
d44013dc:	8fbf0018 	lw	ra,24(sp)
d44013e0:	3c06d440 	lui	a2,0xd440
d44013e4:	27bd0020 	addiu	sp,sp,32
d44013e8:	03e00008 	jr	ra
d44013ec:	acc0218c 	sw	zero,8588(a2)
d44013f0:	24080001 	li	t0,1
d44013f4:	3c07d440 	lui	a3,0xd440
d44013f8:	27bd0020 	addiu	sp,sp,32
d44013fc:	03e00008 	jr	ra
d4401400:	ace8218c 	sw	t0,8588(a3)

d4401404 <init_module>:
d4401404:	3c02d440 	lui	v0,0xd440
d4401408:	3c06d440 	lui	a2,0xd440
d440140c:	27bdffd8 	addiu	sp,sp,-40
d4401410:	244517a4 	addiu	a1,v0,6052
d4401414:	24c620d0 	addiu	a2,a2,8400
d4401418:	240400f0 	li	a0,240
d440141c:	afb1001c 	sw	s1,28(sp)
d4401420:	afb00018 	sw	s0,24(sp)
d4401424:	afbf0020 	sw	ra,32(sp)
d4401428:	0d100584 	jal	d4401610 <register_chrdev>
d440142c:	3c11d440 	lui	s1,0xd440
d4401430:	3c05d440 	lui	a1,0xd440
d4401434:	3c07d440 	lui	a3,0xd440
d4401438:	00408021 	move	s0,v0
d440143c:	262420b0 	addiu	a0,s1,8368
d4401440:	24a517c0 	addiu	a1,a1,6080
d4401444:	24e716f4 	addiu	a3,a3,5876
d4401448:	0440001b 	bltz	v0,d44014b8 <init_module+0xb4>
d440144c:	24060179 	li	a2,377
d4401450:	0d10058a 	jal	d4401628 <driver_register>
d4401454:	00000000 	nop
d4401458:	3c09d440 	lui	t1,0xd440
d440145c:	3c08d440 	lui	t0,0xd440
d4401460:	3c03d440 	lui	v1,0xd440
d4401464:	00408021 	move	s0,v0
d4401468:	252417cc 	addiu	a0,t1,6092
d440146c:	250517c0 	addiu	a1,t0,6080
d4401470:	246716f4 	addiu	a3,v1,5876
d4401474:	0440001b 	bltz	v0,d44014e4 <init_module+0xe0>
d4401478:	2406017f 	li	a2,383
d440147c:	0d100590 	jal	d4401640 <kernel_sym>
d4401480:	00000000 	nop
d4401484:	3c0cd440 	lui	t4,0xd440
d4401488:	3c0bd440 	lui	t3,0xd440
d440148c:	ad8221c0 	sw	v0,8640(t4)
d4401490:	0040f809 	jalr	v0
d4401494:	25642008 	addiu	a0,t3,8200
d4401498:	0d1004e9 	jal	d44013a4 <get_lcd_inited_in_boot>
d440149c:	00408021 	move	s0,v0
d44014a0:	02001021 	move	v0,s0
d44014a4:	8fbf0020 	lw	ra,32(sp)
d44014a8:	8fb1001c 	lw	s1,28(sp)
d44014ac:	8fb00018 	lw	s0,24(sp)
d44014b0:	03e00008 	jr	ra
d44014b4:	27bd0028 	addiu	sp,sp,40
d44014b8:	3c04d440 	lui	a0,0xd440
d44014bc:	240200f0 	li	v0,240
d44014c0:	248417e0 	addiu	a0,a0,6112
d44014c4:	0d100578 	jal	d44015e0 <printf>
d44014c8:	afa20010 	sw	v0,16(sp)
d44014cc:	02001021 	move	v0,s0
d44014d0:	8fbf0020 	lw	ra,32(sp)
d44014d4:	8fb1001c 	lw	s1,28(sp)
d44014d8:	8fb00018 	lw	s0,24(sp)
d44014dc:	03e00008 	jr	ra
d44014e0:	27bd0028 	addiu	sp,sp,40
d44014e4:	8e2220b0 	lw	v0,8368(s1)
d44014e8:	3c0ad440 	lui	t2,0xd440
d44014ec:	2544181c 	addiu	a0,t2,6172
d44014f0:	0d100578 	jal	d44015e0 <printf>
d44014f4:	afa20010 	sw	v0,16(sp)
d44014f8:	1000fff5 	b	d44014d0 <init_module+0xcc>
d44014fc:	02001021 	move	v0,s0

d4401500 <cleanup_module>:
d4401500:	3c08d440 	lui	t0,0xd440
d4401504:	27bdffe8 	addiu	sp,sp,-24
d4401508:	afbf0010 	sw	ra,16(sp)
d440150c:	0d100590 	jal	d4401640 <kernel_sym>
d4401510:	25041850 	addiu	a0,t0,6224
d4401514:	3c07d440 	lui	a3,0xd440
d4401518:	3c03d440 	lui	v1,0xd440
d440151c:	ac6221c4 	sw	v0,8644(v1)
d4401520:	8ce621c0 	lw	a2,8640(a3)
d4401524:	3c02d440 	lui	v0,0xd440
d4401528:	00c0f809 	jalr	a2
d440152c:	24442008 	addiu	a0,v0,8200
d4401530:	3c04d440 	lui	a0,0xd440
d4401534:	0d10058d 	jal	d4401634 <driver_unregister>
d4401538:	248420b0 	addiu	a0,a0,8368
d440153c:	3c05d440 	lui	a1,0xd440
d4401540:	8fbf0010 	lw	ra,16(sp)
d4401544:	24a517a4 	addiu	a1,a1,6052
d4401548:	240400f0 	li	a0,240
d440154c:	09100587 	j	d440161c <unregister_chrdev>
d4401550:	27bd0018 	addiu	sp,sp,24

d4401554 <lcd_suspend>:
d4401554:	27bdffe8 	addiu	sp,sp,-24
d4401558:	24030001 	li	v1,1
d440155c:	00002021 	move	a0,zero
d4401560:	3c02d440 	lui	v0,0xd440
d4401564:	afbf0010 	sw	ra,16(sp)
d4401568:	0d1003a7 	jal	d4400e9c <backlight_set_level>
d440156c:	ac43218c 	sw	v1,8588(v0)
d4401570:	0d10049c 	jal	d4401270 <backlight_release_pin>
d4401574:	00000000 	nop
d4401578:	8fbf0010 	lw	ra,16(sp)
d440157c:	00001021 	move	v0,zero
d4401580:	03e00008 	jr	ra
d4401584:	27bd0018 	addiu	sp,sp,24

d4401588 <lcd_resume>:
d4401588:	27bdffe8 	addiu	sp,sp,-24
d440158c:	afbf0010 	sw	ra,16(sp)
d4401590:	0d1000ed 	jal	d44003b4 <lcd_hw_init>
d4401594:	00000000 	nop
d4401598:	3c06d440 	lui	a2,0xd440
d440159c:	8cc42194 	lw	a0,8596(a2)
d44015a0:	3c05b001 	lui	a1,0xb001
d44015a4:	34a20018 	ori	v0,a1,0x18
d44015a8:	ac440000 	sw	a0,0(v0)
d44015ac:	0d1004be 	jal	d44012f8 <backlight_hw_init>
d44015b0:	00000000 	nop
d44015b4:	8fbf0010 	lw	ra,16(sp)
d44015b8:	3c03d440 	lui	v1,0xd440
d44015bc:	00001021 	move	v0,zero
d44015c0:	27bd0018 	addiu	sp,sp,24
d44015c4:	03e00008 	jr	ra
d44015c8:	ac60218c 	sw	zero,8588(v1)

d44015cc <lcd_shutdown>:
d44015cc:	091003a7 	j	d4400e9c <backlight_set_level>
d44015d0:	00002021 	move	a0,zero

d44015d4 <os_time_dly>:
d44015d4:	3c030001 	lui	v1,0x1
d44015d8:	34630010 	ori	v1,v1,0x10
d44015dc:	0000000c 	syscall	# syscall 0x00010010 OSTimeDly

d44015e0 <printf>:
d44015e0:	3c030001 	lui	v1,0x1
d44015e4:	34630032 	ori	v1,v1,0x32
d44015e8:	0000000c 	syscall	# syscall 0x00010032 printf

d44015ec <mdelay>:
d44015ec:	3c030001 	lui	v1,0x1
d44015f0:	34630035 	ori	v1,v1,0x35
d44015f4:	0000000c 	syscall	# syscall 0x00010035 mdelay

d44015f8 <udelay>:
d44015f8:	3c030001 	lui	v1,0x1
d44015fc:	34630036 	ori	v1,v1,0x36
d4401600:	0000000c 	syscall	# syscall 0x00010036 udelay

d4401604 <memcpy>:
d4401604:	3c030002 	lui	v1,0x2
d4401608:	34630002 	ori	v1,v1,0x2
d440160c:	0000000c 	syscall	# syscall 0x00020002 memcpy

d4401610 <register_chrdev>:
d4401610:	3c030002 	lui	v1,0x2
d4401614:	34630025 	ori	v1,v1,0x25
d4401618:	0000000c 	syscall	# syscall 0x00020025 register_chrdev

d440161c <unregister_chrdev>:
d440161c:	3c030002 	lui	v1,0x2
d4401620:	34630026 	ori	v1,v1,0x26
d4401624:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev

d4401628 <driver_register>:
d4401628:	3c030002 	lui	v1,0x2
d440162c:	34630032 	ori	v1,v1,0x32
d4401630:	0000000c 	syscall	# syscall 0x00020032 driver_register

d4401634 <driver_unregister>:
d4401634:	3c030002 	lui	v1,0x2
d4401638:	34630033 	ori	v1,v1,0x33
d440163c:	0000000c 	syscall	# syscall 0x00020033 driver_unregister

d4401640 <kernel_sym>:
d4401640:	3c030002 	lui	v1,0x2
d4401644:	3463003e 	ori	v1,v1,0x3e
d4401648:	0000000c 	syscall	# syscall 0x0002003e kernel_sym

d440164c <multip_get_pinowner>:
d440164c:	3c03001a 	lui	v1,0x1a
d4401650:	34630002 	ori	v1,v1,0x2
d4401654:	0000000c 	syscall	# syscall 0x001a0002 multip_get_pinowner

d4401658 <multip_release_pinowner>:
d4401658:	3c03001a 	lui	v1,0x1a
d440165c:	34630003 	ori	v1,v1,0x3
d4401660:	0000000c 	syscall	# syscall 0x001a0003 multip_release_pinowner

d4401664 <enable_module_clk>:
d4401664:	3c03001a 	lui	v1,0x1a
d4401668:	34630004 	ori	v1,v1,0x4
d440166c:	0000000c 	syscall	# syscall 0x001a0004 enable_module_clk

d4401670 <disable_module_clk>:
d4401670:	3c03001a 	lui	v1,0x1a
d4401674:	34630005 	ori	v1,v1,0x5
d4401678:	0000000c 	syscall	# syscall 0x001a0005 disable_module_clk

d440167c <get_gpio>:
d440167c:	3c03001a 	lui	v1,0x1a
d4401680:	34630009 	ori	v1,v1,0x9
d4401684:	0000000c 	syscall	# syscall 0x001a0009 get_gpio
d4401688:	d4400a80 	ldc1	$f0,2688(v0)
d440168c:	d44009c0 	ldc1	$f0,2496(v0)
d4401690:	d44009e0 	ldc1	$f0,2528(v0)
d4401694:	d44008e8 	ldc1	$f0,2280(v0)
d4401698:	d440092c 	ldc1	$f0,2348(v0)
d440169c:	d440092c 	ldc1	$f0,2348(v0)
d44016a0:	d440092c 	ldc1	$f0,2348(v0)
d44016a4:	d440092c 	ldc1	$f0,2348(v0)
d44016a8:	d440092c 	ldc1	$f0,2348(v0)
d44016ac:	d440092c 	ldc1	$f0,2348(v0)
d44016b0:	d440092c 	ldc1	$f0,2348(v0)
d44016b4:	d440092c 	ldc1	$f0,2348(v0)
d44016b8:	d440092c 	ldc1	$f0,2348(v0)
d44016bc:	d440092c 	ldc1	$f0,2348(v0)
d44016c0:	d4400908 	ldc1	$f0,2312(v0)
d44016c4:	d440094c 	ldc1	$f0,2380(v0)
d44016c8:	d44008d4 	ldc1	$f0,2260(v0)
d44016cc:	d440092c 	ldc1	$f0,2348(v0)
d44016d0:	d4400970 	ldc1	$f0,2416(v0)
d44016d4:	d4400980 	ldc1	$f0,2432(v0)
d44016d8:	d4400990 	ldc1	$f0,2448(v0)
d44016dc:	d44009a0 	ldc1	$f0,2464(v0)
d44016e0:	d44009b0 	ldc1	$f0,2480(v0)

d44016e4 <__func__.0>:
d44016e4:	6d77705f 6765725f 696e695f 00000074     _pwm_reg_init...

d44016f4 <__func__.0>:
d44016f4:	5f64636c 75646f6d 695f656c 0074696e     lcd_module_init.
d4401704:	50534944 004e455f 45534552 00000054     DISP_EN.RESET...
d4401714:	61647075 635f6574 7065726f 00006c6c     update_corepll..
d4401724:	75646f6d 6f5f656c 5f6e6570 6e756f63     module_open_coun
d4401734:	61682074 65622073 72657a20 63202c6f     t has be zero, c
d4401744:	65736f6c 6d202928 2065726f 6e616874     lose() more than
d4401754:	65706f20 0029286e 455f4c42 0000004e      open().BL_EN...
d4401764:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d4401774:	2c64252c 2d2d7325 7770202d 6572206d     ,%d,%s--- pwm re
d4401784:	6e692067 65207469 0a217272 0000000a     g init err!.....
d4401794:	5f64636c 6b636162 6867696c 00632e74     lcd_backlight.c.
d44017a4:	0064636c 5f746567 70736964 696e695f     lcd.get_disp_ini
d44017b4:	5f646574 625f6e69 00746f6f 5f64636c     ted_in_boot.lcd_
d44017c4:	2e767264 00000063 5f766564 69676572     drv.c...dev_regi
d44017d4:	72657473 5f6f745f 00006266 4f525245     ster_to_fb..ERRO
d44017e4:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d44017f4:	2d2d7325 333c202d 64636c3e 6e75203a     %s--- <3>lcd: un
d4401804:	656c6261 206f7420 20746567 6f6a616d     able to get majo
d4401814:	64252072 00000a0a 4f525245 72652852     r %d....ERROR(er
d4401824:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d4401834:	6163202d 2074276e 69676572 72657473     - can't register
d4401844:	69726420 20726576 000a7325 5f766564      driver %s..dev_
d4401854:	65726e75 74736967 745f7265 62665f6f     unregister_to_fb
d4401864:	                                         .
