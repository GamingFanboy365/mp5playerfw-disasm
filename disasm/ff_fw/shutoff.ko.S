# shutoff.ko
# sha256 e84f1c99edc83f224afb81ca57c4fbe0fd7279a4d3045cb3c90c7737800f2005
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0xd6c0002c
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         000006f4  d6c00000  d6c00000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .data         00000040  d6c01000  d6c01000  00000768  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   2 .gnu.linkonce.this_module 0000008c  d6c01040  d6c01040  000007a8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   3 .bss          0000000c  d6c010cc  d6c010cc  00000834  2**2
#                   ALLOC
#   4 .reginfo      00000018  00000000  00000000  00000834  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   5 .pdr          000002e0  00000000  00000000  0000084c  2**2
#                   CONTENTS, READONLY
#   6 .mdebug.abi32 00000000  00000000  00000000  00000b2c  2**0
#                   CONTENTS, READONLY
#   7 .debug_abbrev 00000492  00000000  00000000  00000b2c  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#   8 .debug_info   00001907  00000000  00000000  00000fbe  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#   9 .debug_line   0000052f  00000000  00000000  000028c5  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  10 .comment      0000012d  00000000  00000000  00002df4  2**0
#                   CONTENTS, READONLY
#  11 .debug_pubnames 00000266  00000000  00000000  00002f21  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_str    000008b6  00000000  00000000  00003187  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_frame  00000184  00000000  00000000  00003a40  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_aranges 00000060  00000000  00000000  00003bc4  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_ranges 00000088  00000000  00000000  00003c24  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS



Disassembly of section .text:

d6c00000 <shutoff_read>:
d6c00000:	03e00008 	jr	ra
d6c00004:	00001021 	move	v0,zero

d6c00008 <shutoff_write>:
d6c00008:	03e00008 	jr	ra
d6c0000c:	00001021 	move	v0,zero

d6c00010 <shutoff_ioctl>:
d6c00010:	00c02021 	move	a0,a2
d6c00014:	09b0013c 	j	d6c004f0 <shutoff_ioctl_inner>
d6c00018:	00e02821 	move	a1,a3

d6c0001c <shutoff_open>:
d6c0001c:	09b0013e 	j	d6c004f8 <shutoff_open_inner>
d6c00020:	00000000 	nop

d6c00024 <shutoff_release>:
d6c00024:	09b00148 	j	d6c00520 <shutoff_release_inner>
d6c00028:	00000000 	nop

d6c0002c <init_module>:
d6c0002c:	3c02d6c0 	lui	v0,0xd6c0
d6c00030:	3c06d6c0 	lui	a2,0xd6c0
d6c00034:	27bdffd8 	addiu	sp,sp,-40
d6c00038:	244505f4 	addiu	a1,v0,1524
d6c0003c:	24c61020 	addiu	a2,a2,4128
d6c00040:	240400f2 	li	a0,242
d6c00044:	afb1001c 	sw	s1,28(sp)
d6c00048:	afbf0020 	sw	ra,32(sp)
d6c0004c:	afb00018 	sw	s0,24(sp)
d6c00050:	0db00163 	jal	d6c0058c <register_chrdev>
d6c00054:	3c11d6c0 	lui	s1,0xd6c0
d6c00058:	3c05d6c0 	lui	a1,0xd6c0
d6c0005c:	3c07d6c0 	lui	a3,0xd6c0
d6c00060:	26241000 	addiu	a0,s1,4096
d6c00064:	24a505fc 	addiu	a1,a1,1532
d6c00068:	24e705c8 	addiu	a3,a3,1480
d6c0006c:	0440001b 	bltz	v0,d6c000dc <init_module+0xb0>
d6c00070:	240600a5 	li	a2,165
d6c00074:	0db00169 	jal	d6c005a4 <driver_register>
d6c00078:	00000000 	nop
d6c0007c:	00408021 	move	s0,v0
d6c00080:	3c0ad6c0 	lui	t2,0xd6c0
d6c00084:	3c09d6c0 	lui	t1,0xd6c0
d6c00088:	3c08d6c0 	lui	t0,0xd6c0
d6c0008c:	2544060c 	addiu	a0,t2,1548
d6c00090:	252505fc 	addiu	a1,t1,1532
d6c00094:	250705c8 	addiu	a3,t0,1480
d6c00098:	240600ab 	li	a2,171
d6c0009c:	06000006 	bltz	s0,d6c000b8 <init_module+0x8c>
d6c000a0:	00001021 	move	v0,zero
d6c000a4:	8fbf0020 	lw	ra,32(sp)
d6c000a8:	8fb1001c 	lw	s1,28(sp)
d6c000ac:	8fb00018 	lw	s0,24(sp)
d6c000b0:	03e00008 	jr	ra
d6c000b4:	27bd0028 	addiu	sp,sp,40
d6c000b8:	8e2b1000 	lw	t3,4096(s1)
d6c000bc:	0db00160 	jal	d6c00580 <printf>
d6c000c0:	afab0010 	sw	t3,16(sp)
d6c000c4:	02001021 	move	v0,s0
d6c000c8:	8fbf0020 	lw	ra,32(sp)
d6c000cc:	8fb1001c 	lw	s1,28(sp)
d6c000d0:	8fb00018 	lw	s0,24(sp)
d6c000d4:	03e00008 	jr	ra
d6c000d8:	27bd0028 	addiu	sp,sp,40
d6c000dc:	3c04d6c0 	lui	a0,0xd6c0
d6c000e0:	240300f2 	li	v1,242
d6c000e4:	24840640 	addiu	a0,a0,1600
d6c000e8:	0db00160 	jal	d6c00580 <printf>
d6c000ec:	afa30010 	sw	v1,16(sp)
d6c000f0:	1000ffec 	b	d6c000a4 <init_module+0x78>
d6c000f4:	2402ffff 	li	v0,-1

d6c000f8 <cleanup_module>:
d6c000f8:	3c04d6c0 	lui	a0,0xd6c0
d6c000fc:	27bdffe8 	addiu	sp,sp,-24
d6c00100:	afbf0010 	sw	ra,16(sp)
d6c00104:	0db0016c 	jal	d6c005b0 <driver_unregister>
d6c00108:	24841000 	addiu	a0,a0,4096
d6c0010c:	3c05d6c0 	lui	a1,0xd6c0
d6c00110:	8fbf0010 	lw	ra,16(sp)
d6c00114:	24a505f4 	addiu	a1,a1,1524
d6c00118:	240400f2 	li	a0,242
d6c0011c:	09b00166 	j	d6c00598 <unregister_chrdev>
d6c00120:	27bd0018 	addiu	sp,sp,24

d6c00124 <shutoff_suspend>:
d6c00124:	03e00008 	jr	ra
d6c00128:	00001021 	move	v0,zero

d6c0012c <shutoff_resume>:
d6c0012c:	03e00008 	jr	ra
d6c00130:	00001021 	move	v0,zero

d6c00134 <shutoff_shutdown>:
d6c00134:	03e00008 	jr	ra
d6c00138:	00000000 	nop

d6c0013c <shutoff_get_extern_power_connect>:
d6c0013c:	27bdffd8 	addiu	sp,sp,-40
d6c00140:	3c08b000 	lui	t0,0xb000
d6c00144:	afb00020 	sw	s0,32(sp)
d6c00148:	afbf0024 	sw	ra,36(sp)
d6c0014c:	35020028 	ori	v0,t0,0x28
d6c00150:	8c460000 	lw	a2,0(v0)
d6c00154:	8c440000 	lw	a0,0(v0)
d6c00158:	3c05d6c0 	lui	a1,0xd6c0
d6c0015c:	7cc705c0 	ext	a3,a2,0x17,0x1
d6c00160:	7c830480 	ext	v1,a0,0x12,0x1
d6c00164:	24a50680 	addiu	a1,a1,1664
d6c00168:	2404001a 	li	a0,26
d6c0016c:	27a60010 	addiu	a2,sp,16
d6c00170:	0db0016f 	jal	d6c005bc <get_gpio>
d6c00174:	00e38025 	or	s0,a3,v1
d6c00178:	8fa70010 	lw	a3,16(sp)
d6c0017c:	10e00013 	beqz	a3,d6c001cc <shutoff_get_extern_power_connect+0x90>
d6c00180:	02001021 	move	v0,s0
d6c00184:	83a30014 	lb	v1,20(sp)
d6c00188:	2c690020 	sltiu	t1,v1,32
d6c0018c:	15200013 	bnez	t1,d6c001dc <shutoff_get_extern_power_connect+0xa0>
d6c00190:	24060001 	li	a2,1
d6c00194:	2c6f0020 	sltiu	t7,v1,32
d6c00198:	11e00008 	beqz	t7,d6c001bc <shutoff_get_extern_power_connect+0x80>
d6c0019c:	2404ffff 	li	a0,-1
d6c001a0:	24080001 	li	t0,1
d6c001a4:	10e8002a 	beq	a3,t0,d6c00250 <shutoff_get_extern_power_connect+0x114>
d6c001a8:	241f0002 	li	ra,2
d6c001ac:	10ff0032 	beq	a3,ra,d6c00278 <shutoff_get_extern_power_connect+0x13c>
d6c001b0:	24050003 	li	a1,3
d6c001b4:	10e50042 	beq	a3,a1,d6c002c0 <shutoff_get_extern_power_connect+0x184>
d6c001b8:	00000000 	nop
d6c001bc:	00044827 	nor	t1,zero,a0
d6c001c0:	02043025 	or	a2,s0,a0
d6c001c4:	00c9800b 	movn	s0,a2,t1
d6c001c8:	02001021 	move	v0,s0
d6c001cc:	8fbf0024 	lw	ra,36(sp)
d6c001d0:	8fb00020 	lw	s0,32(sp)
d6c001d4:	03e00008 	jr	ra
d6c001d8:	27bd0028 	addiu	sp,sp,40
d6c001dc:	10e60010 	beq	a3,a2,d6c00220 <shutoff_get_extern_power_connect+0xe4>
d6c001e0:	24180002 	li	t8,2
d6c001e4:	10f8002a 	beq	a3,t8,d6c00290 <shutoff_get_extern_power_connect+0x154>
d6c001e8:	3c04b01c 	lui	a0,0xb01c
d6c001ec:	24060003 	li	a2,3
d6c001f0:	14e6ffe9 	bne	a3,a2,d6c00198 <shutoff_get_extern_power_connect+0x5c>
d6c001f4:	2c6f0020 	sltiu	t7,v1,32
d6c001f8:	1460ffe7 	bnez	v1,d6c00198 <shutoff_get_extern_power_connect+0x5c>
d6c001fc:	3c0eb002 	lui	t6,0xb002
d6c00200:	35c90018 	ori	t1,t6,0x18
d6c00204:	8d2c0000 	lw	t4,0(t1)
d6c00208:	240dff9f 	li	t5,-97
d6c0020c:	018d5824 	and	t3,t4,t5
d6c00210:	356a0028 	ori	t2,t3,0x28
d6c00214:	ad2a0000 	sw	t2,0(t1)
d6c00218:	1000ffde 	b	d6c00194 <shutoff_get_extern_power_connect+0x58>
d6c0021c:	83a30014 	lb	v1,20(sp)
d6c00220:	3c0cb01c 	lui	t4,0xb01c
d6c00224:	8d8e0000 	lw	t6,0(t4)
d6c00228:	00675804 	sllv	t3,a3,v1
d6c0022c:	000b7827 	nor	t7,zero,t3
d6c00230:	01cf6824 	and	t5,t6,t7
d6c00234:	ad8d0000 	sw	t5,0(t4)
d6c00238:	35840004 	ori	a0,t4,0x4
d6c0023c:	8c8a0000 	lw	t2,0(a0)
d6c00240:	014b1025 	or	v0,t2,t3
d6c00244:	ac820000 	sw	v0,0(a0)
d6c00248:	1000ffd2 	b	d6c00194 <shutoff_get_extern_power_connect+0x58>
d6c0024c:	83a30014 	lb	v1,20(sp)
d6c00250:	3c19b01c 	lui	t9,0xb01c
d6c00254:	37380008 	ori	t8,t9,0x8
d6c00258:	8f040000 	lw	a0,0(t8)
d6c0025c:	00671804 	sllv	v1,a3,v1
d6c00260:	00831024 	and	v0,a0,v1
d6c00264:	0002202b 	sltu	a0,zero,v0
d6c00268:	00044827 	nor	t1,zero,a0
d6c0026c:	02043025 	or	a2,s0,a0
d6c00270:	1000ffd5 	b	d6c001c8 <shutoff_get_extern_power_connect+0x8c>
d6c00274:	00c9800b 	movn	s0,a2,t1
d6c00278:	3c04b01c 	lui	a0,0xb01c
d6c0027c:	34870014 	ori	a3,a0,0x14
d6c00280:	8ce40000 	lw	a0,0(a3)
d6c00284:	00681804 	sllv	v1,t0,v1
d6c00288:	1000fff6 	b	d6c00264 <shutoff_get_extern_power_connect+0x128>
d6c0028c:	00831024 	and	v0,a0,v1
d6c00290:	3485000c 	ori	a1,a0,0xc
d6c00294:	8ca80000 	lw	t0,0(a1)
d6c00298:	0066f804 	sllv	ra,a2,v1
d6c0029c:	001f1827 	nor	v1,zero,ra
d6c002a0:	01031024 	and	v0,t0,v1
d6c002a4:	aca20000 	sw	v0,0(a1)
d6c002a8:	34840010 	ori	a0,a0,0x10
d6c002ac:	8c990000 	lw	t9,0(a0)
d6c002b0:	033f1025 	or	v0,t9,ra
d6c002b4:	ac820000 	sw	v0,0(a0)
d6c002b8:	1000ffb6 	b	d6c00194 <shutoff_get_extern_power_connect+0x58>
d6c002bc:	83a30014 	lb	v1,20(sp)
d6c002c0:	1460ffbf 	bnez	v1,d6c001c0 <shutoff_get_extern_power_connect+0x84>
d6c002c4:	00044827 	nor	t1,zero,a0
d6c002c8:	3c03b002 	lui	v1,0xb002
d6c002cc:	34620018 	ori	v0,v1,0x18
d6c002d0:	8c480000 	lw	t0,0(v0)
d6c002d4:	7d020080 	ext	v0,t0,0x2,0x1
d6c002d8:	1000ffe3 	b	d6c00268 <shutoff_get_extern_power_connect+0x12c>
d6c002dc:	0002202b 	sltu	a0,zero,v0

d6c002e0 <shutoff_get_poweroff_gpio_connect>:
d6c002e0:	27bdffd8 	addiu	sp,sp,-40
d6c002e4:	3c05d6c0 	lui	a1,0xd6c0
d6c002e8:	24a50688 	addiu	a1,a1,1672
d6c002ec:	2404001a 	li	a0,26
d6c002f0:	afbf0020 	sw	ra,32(sp)
d6c002f4:	0db0016f 	jal	d6c005bc <get_gpio>
d6c002f8:	27a60010 	addiu	a2,sp,16
d6c002fc:	8fa70010 	lw	a3,16(sp)
d6c00300:	10e00010 	beqz	a3,d6c00344 <shutoff_get_poweroff_gpio_connect+0x64>
d6c00304:	2402ffff 	li	v0,-1
d6c00308:	83a30014 	lb	v1,20(sp)
d6c0030c:	2c620020 	sltiu	v0,v1,32
d6c00310:	5440000f 	bnezl	v0,d6c00350 <shutoff_get_poweroff_gpio_connect+0x70>
d6c00314:	24060001 	li	a2,1
d6c00318:	2c6a0020 	sltiu	t2,v1,32
d6c0031c:	11400008 	beqz	t2,d6c00340 <shutoff_get_poweroff_gpio_connect+0x60>
d6c00320:	2404ffff 	li	a0,-1
d6c00324:	24080001 	li	t0,1
d6c00328:	10e80025 	beq	a3,t0,d6c003c0 <shutoff_get_poweroff_gpio_connect+0xe0>
d6c0032c:	240d0002 	li	t5,2
d6c00330:	10ed002b 	beq	a3,t5,d6c003e0 <shutoff_get_poweroff_gpio_connect+0x100>
d6c00334:	240f0003 	li	t7,3
d6c00338:	10ef003c 	beq	a3,t7,d6c0042c <shutoff_get_poweroff_gpio_connect+0x14c>
d6c0033c:	00000000 	nop
d6c00340:	00801021 	move	v0,a0
d6c00344:	8fbf0020 	lw	ra,32(sp)
d6c00348:	03e00008 	jr	ra
d6c0034c:	27bd0028 	addiu	sp,sp,40
d6c00350:	10e6000f 	beq	a3,a2,d6c00390 <shutoff_get_poweroff_gpio_connect+0xb0>
d6c00354:	240b0002 	li	t3,2
d6c00358:	10eb0027 	beq	a3,t3,d6c003f8 <shutoff_get_poweroff_gpio_connect+0x118>
d6c0035c:	24050003 	li	a1,3
d6c00360:	14e5ffee 	bne	a3,a1,d6c0031c <shutoff_get_poweroff_gpio_connect+0x3c>
d6c00364:	2c6a0020 	sltiu	t2,v1,32
d6c00368:	1460ffec 	bnez	v1,d6c0031c <shutoff_get_poweroff_gpio_connect+0x3c>
d6c0036c:	3c09b002 	lui	t1,0xb002
d6c00370:	35220018 	ori	v0,t1,0x18
d6c00374:	8c480000 	lw	t0,0(v0)
d6c00378:	2404ff9f 	li	a0,-97
d6c0037c:	01043024 	and	a2,t0,a0
d6c00380:	34c30028 	ori	v1,a2,0x28
d6c00384:	ac430000 	sw	v1,0(v0)
d6c00388:	1000ffe3 	b	d6c00318 <shutoff_get_poweroff_gpio_connect+0x38>
d6c0038c:	83a30014 	lb	v1,20(sp)
d6c00390:	3c04b01c 	lui	a0,0xb01c
d6c00394:	8c890000 	lw	t1,0(a0)
d6c00398:	00673004 	sllv	a2,a3,v1
d6c0039c:	00065027 	nor	t2,zero,a2
d6c003a0:	012a4024 	and	t0,t1,t2
d6c003a4:	ac880000 	sw	t0,0(a0)
d6c003a8:	34840004 	ori	a0,a0,0x4
d6c003ac:	8c830000 	lw	v1,0(a0)
d6c003b0:	00661025 	or	v0,v1,a2
d6c003b4:	ac820000 	sw	v0,0(a0)
d6c003b8:	1000ffd7 	b	d6c00318 <shutoff_get_poweroff_gpio_connect+0x38>
d6c003bc:	83a30014 	lb	v1,20(sp)
d6c003c0:	3c0cb01c 	lui	t4,0xb01c
d6c003c4:	358b0008 	ori	t3,t4,0x8
d6c003c8:	8d640000 	lw	a0,0(t3)
d6c003cc:	00671804 	sllv	v1,a3,v1
d6c003d0:	00831024 	and	v0,a0,v1
d6c003d4:	0002202b 	sltu	a0,zero,v0
d6c003d8:	1000ffda 	b	d6c00344 <shutoff_get_poweroff_gpio_connect+0x64>
d6c003dc:	00801021 	move	v0,a0
d6c003e0:	3c0eb01c 	lui	t6,0xb01c
d6c003e4:	35c70014 	ori	a3,t6,0x14
d6c003e8:	8ce40000 	lw	a0,0(a3)
d6c003ec:	00681804 	sllv	v1,t0,v1
d6c003f0:	1000fff8 	b	d6c003d4 <shutoff_get_poweroff_gpio_connect+0xf4>
d6c003f4:	00831024 	and	v0,a0,v1
d6c003f8:	3c0eb01c 	lui	t6,0xb01c
d6c003fc:	35cf000c 	ori	t7,t6,0xc
d6c00400:	8df90000 	lw	t9,0(t7)
d6c00404:	00666804 	sllv	t5,a2,v1
d6c00408:	000df827 	nor	ra,zero,t5
d6c0040c:	033fc024 	and	t8,t9,ra
d6c00410:	adf80000 	sw	t8,0(t7)
d6c00414:	35c40010 	ori	a0,t6,0x10
d6c00418:	8c8c0000 	lw	t4,0(a0)
d6c0041c:	018d1025 	or	v0,t4,t5
d6c00420:	ac820000 	sw	v0,0(a0)
d6c00424:	1000ffbc 	b	d6c00318 <shutoff_get_poweroff_gpio_connect+0x38>
d6c00428:	83a30014 	lb	v1,20(sp)
d6c0042c:	5460ffc5 	bnezl	v1,d6c00344 <shutoff_get_poweroff_gpio_connect+0x64>
d6c00430:	00801021 	move	v0,a0
d6c00434:	3c1fb002 	lui	ra,0xb002
d6c00438:	37f90018 	ori	t9,ra,0x18
d6c0043c:	8f380000 	lw	t8,0(t9)
d6c00440:	7f020080 	ext	v0,t8,0x2,0x1
d6c00444:	1000ffe4 	b	d6c003d8 <shutoff_get_poweroff_gpio_connect+0xf8>
d6c00448:	0002202b 	sltu	a0,zero,v0

d6c0044c <shutoff_set_power_on_source>:
d6c0044c:	27bdffe0 	addiu	sp,sp,-32
d6c00450:	afbf001c 	sw	ra,28(sp)
d6c00454:	afb20018 	sw	s2,24(sp)
d6c00458:	afb10014 	sw	s1,20(sp)
d6c0045c:	afb00010 	sw	s0,16(sp)
d6c00460:	3c12b000 	lui	s2,0xb000
d6c00464:	8e430000 	lw	v1,0(s2)
d6c00468:	2402ffc0 	li	v0,-64
d6c0046c:	00628024 	and	s0,v1,v0
d6c00470:	0db0004f 	jal	d6c0013c <shutoff_get_extern_power_connect>
d6c00474:	3611000a 	ori	s1,s0,0xa
d6c00478:	3610000b 	ori	s0,s0,0xb
d6c0047c:	0202880a 	movz	s1,s0,v0
d6c00480:	ae510000 	sw	s1,0(s2)
d6c00484:	8fbf001c 	lw	ra,28(sp)
d6c00488:	8fb20018 	lw	s2,24(sp)
d6c0048c:	8fb10014 	lw	s1,20(sp)
d6c00490:	8fb00010 	lw	s0,16(sp)
d6c00494:	03e00008 	jr	ra
d6c00498:	27bd0020 	addiu	sp,sp,32

d6c0049c <enter_power_off>:
d6c0049c:	3c07b000 	lui	a3,0xb000
d6c004a0:	34ed0020 	ori	t5,a3,0x20
d6c004a4:	8daf0000 	lw	t7,0(t5)
d6c004a8:	3c19fffe 	lui	t9,0xfffe
d6c004ac:	3738ffff 	ori	t8,t9,0xffff
d6c004b0:	01f87024 	and	t6,t7,t8
d6c004b4:	adae0000 	sw	t6,0(t5)
d6c004b8:	34e8001c 	ori	t0,a3,0x1c
d6c004bc:	8d0a0000 	lw	t2,0(t0)
d6c004c0:	3c0cff7f 	lui	t4,0xff7f
d6c004c4:	358bffff 	ori	t3,t4,0xffff
d6c004c8:	014b4824 	and	t1,t2,t3
d6c004cc:	ad090000 	sw	t1,0(t0)
d6c004d0:	34e40018 	ori	a0,a3,0x18
d6c004d4:	8c850000 	lw	a1,0(a0)
d6c004d8:	3c067fff 	lui	a2,0x7fff
d6c004dc:	34c2ffff 	ori	v0,a2,0xffff
d6c004e0:	00a21824 	and	v1,a1,v0
d6c004e4:	ac830000 	sw	v1,0(a0)
d6c004e8:	03e00008 	jr	ra
d6c004ec:	00000000 	nop

d6c004f0 <shutoff_ioctl_inner>:
d6c004f0:	03e00008 	jr	ra
d6c004f4:	00001021 	move	v0,zero

d6c004f8 <shutoff_open_inner>:
d6c004f8:	3c04d6c0 	lui	a0,0xd6c0
d6c004fc:	8c8210cc 	lw	v0,4300(a0)
d6c00500:	18400004 	blez	v0,d6c00514 <shutoff_open_inner+0x1c>
d6c00504:	24450001 	addiu	a1,v0,1
d6c00508:	00001021 	move	v0,zero
d6c0050c:	03e00008 	jr	ra
d6c00510:	ac8510cc 	sw	a1,4300(a0)
d6c00514:	00001021 	move	v0,zero
d6c00518:	03e00008 	jr	ra
d6c0051c:	ac8510cc 	sw	a1,4300(a0)

d6c00520 <shutoff_release_inner>:
d6c00520:	3c08d6c0 	lui	t0,0xd6c0
d6c00524:	8d0210cc 	lw	v0,4300(t0)
d6c00528:	27bdffe8 	addiu	sp,sp,-24
d6c0052c:	3c04d6c0 	lui	a0,0xd6c0
d6c00530:	3c05d6c0 	lui	a1,0xd6c0
d6c00534:	3c07d6c0 	lui	a3,0xd6c0
d6c00538:	afbf0010 	sw	ra,16(sp)
d6c0053c:	24840690 	addiu	a0,a0,1680
d6c00540:	24a506e4 	addiu	a1,a1,1764
d6c00544:	24e705dc 	addiu	a3,a3,1500
d6c00548:	24060048 	li	a2,72
d6c0054c:	10400006 	beqz	v0,d6c00568 <shutoff_release_inner+0x48>
d6c00550:	2443ffff 	addiu	v1,v0,-1
d6c00554:	8fbf0010 	lw	ra,16(sp)
d6c00558:	00001021 	move	v0,zero
d6c0055c:	27bd0018 	addiu	sp,sp,24
d6c00560:	03e00008 	jr	ra
d6c00564:	ad0310cc 	sw	v1,4300(t0)
d6c00568:	0db00160 	jal	d6c00580 <printf>
d6c0056c:	00000000 	nop
d6c00570:	8fbf0010 	lw	ra,16(sp)
d6c00574:	2402ffff 	li	v0,-1
d6c00578:	03e00008 	jr	ra
d6c0057c:	27bd0018 	addiu	sp,sp,24

d6c00580 <printf>:
d6c00580:	3c030001 	lui	v1,0x1
d6c00584:	34630032 	ori	v1,v1,0x32
d6c00588:	0000000c 	syscall	# syscall 0x00010032 printf

d6c0058c <register_chrdev>:
d6c0058c:	3c030002 	lui	v1,0x2
d6c00590:	34630025 	ori	v1,v1,0x25
d6c00594:	0000000c 	syscall	# syscall 0x00020025 register_chrdev

d6c00598 <unregister_chrdev>:
d6c00598:	3c030002 	lui	v1,0x2
d6c0059c:	34630026 	ori	v1,v1,0x26
d6c005a0:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev

d6c005a4 <driver_register>:
d6c005a4:	3c030002 	lui	v1,0x2
d6c005a8:	34630032 	ori	v1,v1,0x32
d6c005ac:	0000000c 	syscall	# syscall 0x00020032 driver_register

d6c005b0 <driver_unregister>:
d6c005b0:	3c030002 	lui	v1,0x2
d6c005b4:	34630033 	ori	v1,v1,0x33
d6c005b8:	0000000c 	syscall	# syscall 0x00020033 driver_unregister

d6c005bc <get_gpio>:
d6c005bc:	3c03001a 	lui	v1,0x1a
d6c005c0:	34630009 	ori	v1,v1,0x9
d6c005c4:	0000000c 	syscall	# syscall 0x001a0009 get_gpio

d6c005c8 <__func__.0>:
d6c005c8:	74756873 5f66666f 75646f6d 695f656c     shutoff_module_i
d6c005d8:	0074696e                                nit.

d6c005dc <__func__.0>:
d6c005dc:	74756873 5f66666f 656c6572 5f657361     shutoff_release_
d6c005ec:	656e6e69 00000072 74756873 0066666f     inner...shutoff.
d6c005fc:	74756873 5f66666f 2e767264 00000063     shutoff_drv.c...
d6c0060c:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6c0061c:	2c64252c 2d2d7325 6163202d 2074276e     ,%d,%s--- can't 
d6c0062c:	69676572 72657473 69726420 20726576     register driver 
d6c0063c:	000a7325 4f525245 72652852 3d6f6e72     %s..ERROR(errno=
d6c0064c:	73252d29 2c64252c 2d2d7325 333c202d     )-%s,%d,%s--- <3
d6c0065c:	7568733e 66666f74 6e75203a 656c6261     >shutoff: unable
d6c0066c:	206f7420 20746567 6f6a616d 64252072      to get major %d
d6c0067c:	00000a0a 53554256 0044435f 5f574f50     ....VBUS_CD.POW_
d6c0068c:	00004e4f 4f525245 72652852 3d6f6e72     ON..ERROR(errno=
d6c0069c:	73252d29 2c64252c 2d2d7325 6f6d202d     )-%s,%d,%s--- mo
d6c006ac:	656c7564 65706f5f 6f635f6e 20746e75     dule_open_count 
d6c006bc:	20736168 7a206562 2c6f7265 6f6c6320     has be zero, clo
d6c006cc:	29286573 726f6d20 68742065 6f206e61     se() more than o
d6c006dc:	286e6570 00000a29 74756873 5f66666f     pen()...shutoff_
d6c006ec:	656e6e69 00632e72                       inner.c.
