# charge.ko
# sha256 e6c66777925ca48828dd7909c393f7f006e8a752e6ff8bd038a904c21a366d15
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0xd5c00584
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         00001733  d5c00000  d5c00000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .data         00000104  d5c02000  d5c02000  000017a8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   2 .gnu.linkonce.this_module 0000008c  d5c02104  d5c02104  000018ac  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   3 .bss          0000009d  d5c02190  d5c02190  00001938  2**2
#                   ALLOC
#   4 .reginfo      00000018  00000000  00000000  00001938  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   5 .pdr          000005a0  00000000  00000000  00001950  2**2
#                   CONTENTS, READONLY
#   6 .mdebug.abi32 00000000  00000000  00000000  00001ef0  2**0
#                   CONTENTS, READONLY
#   7 .debug_abbrev 000009f0  00000000  00000000  00001ef0  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#   8 .debug_info   00002b91  00000000  00000000  000028e0  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#   9 .debug_line   00000c66  00000000  00000000  00005471  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  10 .debug_frame  00000304  00000000  00000000  000060d8  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_pubnames 0000049e  00000000  00000000  000063dc  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_aranges 000000a0  00000000  00000000  0000687a  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_ranges 00000180  00000000  00000000  0000691a  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_str    0000121b  00000000  00000000  00006a9a  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .comment      00000102  00000000  00000000  00007cb5  2**0
#                   CONTENTS, READONLY



Disassembly of section .text:

d5c00000 <charge_adapter_monitor_proc>:
d5c00000:	27bdffe0 	addiu	sp,sp,-32
d5c00004:	afb00010 	sw	s0,16(sp)
d5c00008:	afbf0018 	sw	ra,24(sp)
d5c0000c:	afb10014 	sw	s1,20(sp)
d5c00010:	3c10d5c0 	lui	s0,0xd5c0
d5c00014:	8e192198 	lw	t9,8600(s0)
d5c00018:	53200026 	beqzl	t9,d5c000b4 <charge_adapter_monitor_proc+0xb4>
d5c0001c:	8fbf0018 	lw	ra,24(sp)
d5c00020:	3c11d5c0 	lui	s1,0xd5c0
d5c00024:	8e222194 	lw	v0,8596(s1)
d5c00028:	50400022 	beqzl	v0,d5c000b4 <charge_adapter_monitor_proc+0xb4>
d5c0002c:	8fbf0018 	lw	ra,24(sp)
d5c00030:	3c04d5c0 	lui	a0,0xd5c0
d5c00034:	8c832190 	lw	v1,8592(a0)
d5c00038:	10600022 	beqz	v1,d5c000c4 <charge_adapter_monitor_proc+0xc4>
d5c0003c:	3c07d5c0 	lui	a3,0xd5c0
d5c00040:	8ce52000 	lw	a1,8192(a3)
d5c00044:	2ca60020 	sltiu	a2,a1,32
d5c00048:	10c0000f 	beqz	a2,d5c00088 <charge_adapter_monitor_proc+0x88>
d5c0004c:	2404ffff 	li	a0,-1
d5c00050:	24060001 	li	a2,1
d5c00054:	10660051 	beq	v1,a2,d5c0019c <charge_adapter_monitor_proc+0x19c>
d5c00058:	240a0002 	li	t2,2
d5c0005c:	106a0045 	beq	v1,t2,d5c00174 <charge_adapter_monitor_proc+0x174>
d5c00060:	240c0003 	li	t4,3
d5c00064:	146c0009 	bne	v1,t4,d5c0008c <charge_adapter_monitor_proc+0x8c>
d5c00068:	00801821 	move	v1,a0
d5c0006c:	14a00007 	bnez	a1,d5c0008c <charge_adapter_monitor_proc+0x8c>
d5c00070:	00000000 	nop
d5c00074:	3c0eb002 	lui	t6,0xb002
d5c00078:	35cd0018 	ori	t5,t6,0x18
d5c0007c:	8da50000 	lw	a1,0(t5)
d5c00080:	7ca20080 	ext	v0,a1,0x2,0x1
d5c00084:	0002202b 	sltu	a0,zero,v0
d5c00088:	00801821 	move	v1,a0
d5c0008c:	24040001 	li	a0,1
d5c00090:	50640029 	beql	v1,a0,d5c00138 <charge_adapter_monitor_proc+0x138>
d5c00094:	3c04d5c0 	lui	a0,0xd5c0
d5c00098:	14600006 	bnez	v1,d5c000b4 <charge_adapter_monitor_proc+0xb4>
d5c0009c:	8fbf0018 	lw	ra,24(sp)
d5c000a0:	3c03d5c0 	lui	v1,0xd5c0
d5c000a4:	8c7021a0 	lw	s0,8608(v1)
d5c000a8:	52040039 	beql	s0,a0,d5c00190 <charge_adapter_monitor_proc+0x190>
d5c000ac:	ac6021a0 	sw	zero,8608(v1)
d5c000b0:	8fbf0018 	lw	ra,24(sp)
d5c000b4:	8fb10014 	lw	s1,20(sp)
d5c000b8:	8fb00010 	lw	s0,16(sp)
d5c000bc:	03e00008 	jr	ra
d5c000c0:	27bd0020 	addiu	sp,sp,32
d5c000c4:	0d7001d6 	jal	d5c00758 <charge_external_power_connect>
d5c000c8:	00000000 	nop
d5c000cc:	1440001f 	bnez	v0,d5c0014c <charge_adapter_monitor_proc+0x14c>
d5c000d0:	3c05d5c0 	lui	a1,0xd5c0
d5c000d4:	3c19d5c0 	lui	t9,0xd5c0
d5c000d8:	8f22219c 	lw	v0,8604(t9)
d5c000dc:	245f0001 	addiu	ra,v0,1
d5c000e0:	33f80001 	andi	t8,ra,0x1
d5c000e4:	1700fff2 	bnez	t8,d5c000b0 <charge_adapter_monitor_proc+0xb0>
d5c000e8:	af3f219c 	sw	ra,8604(t9)
d5c000ec:	8e222194 	lw	v0,8596(s1)
d5c000f0:	0040f809 	jalr	v0
d5c000f4:	24110003 	li	s1,3
d5c000f8:	1051ffed 	beq	v0,s1,d5c000b0 <charge_adapter_monitor_proc+0xb0>
d5c000fc:	24040001 	li	a0,1
d5c00100:	1044002c 	beq	v0,a0,d5c001b4 <charge_adapter_monitor_proc+0x1b4>
d5c00104:	3c03d5c0 	lui	v1,0xd5c0
d5c00108:	8c6621a0 	lw	a2,8608(v1)
d5c0010c:	14c0ffe9 	bnez	a2,d5c000b4 <charge_adapter_monitor_proc+0xb4>
d5c00110:	8fbf0018 	lw	ra,24(sp)
d5c00114:	8e192198 	lw	t9,8600(s0)
d5c00118:	ac6421a0 	sw	a0,8608(v1)
d5c0011c:	3c040400 	lui	a0,0x400
d5c00120:	34840006 	ori	a0,a0,0x6
d5c00124:	8fbf0018 	lw	ra,24(sp)
d5c00128:	8fb10014 	lw	s1,20(sp)
d5c0012c:	8fb00010 	lw	s0,16(sp)
d5c00130:	03200008 	jr	t9
d5c00134:	27bd0020 	addiu	sp,sp,32
d5c00138:	8c8f21a0 	lw	t7,8608(a0)
d5c0013c:	15e0ffdd 	bnez	t7,d5c000b4 <charge_adapter_monitor_proc+0xb4>
d5c00140:	8fbf0018 	lw	ra,24(sp)
d5c00144:	1000fff5 	b	d5c0011c <charge_adapter_monitor_proc+0x11c>
d5c00148:	ac8321a0 	sw	v1,8608(a0)
d5c0014c:	8ca921a0 	lw	t1,8608(a1)
d5c00150:	3c0ad5c0 	lui	t2,0xd5c0
d5c00154:	24080001 	li	t0,1
d5c00158:	1528ffd5 	bne	t1,t0,d5c000b0 <charge_adapter_monitor_proc+0xb0>
d5c0015c:	ad40219c 	sw	zero,8604(t2)
d5c00160:	3c030400 	lui	v1,0x400
d5c00164:	8e192198 	lw	t9,8600(s0)
d5c00168:	34640007 	ori	a0,v1,0x7
d5c0016c:	1000ffed 	b	d5c00124 <charge_adapter_monitor_proc+0x124>
d5c00170:	aca021a0 	sw	zero,8608(a1)
d5c00174:	3c0bb01c 	lui	t3,0xb01c
d5c00178:	35630014 	ori	v1,t3,0x14
d5c0017c:	8c640000 	lw	a0,0(v1)
d5c00180:	00a61804 	sllv	v1,a2,a1
d5c00184:	00831024 	and	v0,a0,v1
d5c00188:	1000ffbf 	b	d5c00088 <charge_adapter_monitor_proc+0x88>
d5c0018c:	0002202b 	sltu	a0,zero,v0
d5c00190:	3c030400 	lui	v1,0x400
d5c00194:	1000ffe3 	b	d5c00124 <charge_adapter_monitor_proc+0x124>
d5c00198:	34640007 	ori	a0,v1,0x7
d5c0019c:	3c09b01c 	lui	t1,0xb01c
d5c001a0:	35280008 	ori	t0,t1,0x8
d5c001a4:	8d040000 	lw	a0,0(t0)
d5c001a8:	00a31804 	sllv	v1,v1,a1
d5c001ac:	1000fff6 	b	d5c00188 <charge_adapter_monitor_proc+0x188>
d5c001b0:	00831024 	and	v0,a0,v1
d5c001b4:	3c04d5c0 	lui	a0,0xd5c0
d5c001b8:	8c8721a0 	lw	a3,8608(a0)
d5c001bc:	50e2ffbc 	beql	a3,v0,d5c000b0 <charge_adapter_monitor_proc+0xb0>
d5c001c0:	ac8021a0 	sw	zero,8608(a0)
d5c001c4:	1000ffbb 	b	d5c000b4 <charge_adapter_monitor_proc+0xb4>
d5c001c8:	8fbf0018 	lw	ra,24(sp)

d5c001cc <charge_adapter_monitor_init>:
d5c001cc:	27bdffd8 	addiu	sp,sp,-40
d5c001d0:	3c05d5c0 	lui	a1,0xd5c0
d5c001d4:	24a51474 	addiu	a1,a1,5236
d5c001d8:	2404001a 	li	a0,26
d5c001dc:	27a60010 	addiu	a2,sp,16
d5c001e0:	afbf0024 	sw	ra,36(sp)
d5c001e4:	0d7004e9 	jal	d5c013a4 <get_gpio>
d5c001e8:	afb00020 	sw	s0,32(sp)
d5c001ec:	1440002a 	bnez	v0,d5c00298 <charge_adapter_monitor_init+0xcc>
d5c001f0:	3c06d5c0 	lui	a2,0xd5c0
d5c001f4:	8fa50010 	lw	a1,16(sp)
d5c001f8:	83a20014 	lb	v0,20(sp)
d5c001fc:	3c03d5c0 	lui	v1,0xd5c0
d5c00200:	3c04d5c0 	lui	a0,0xd5c0
d5c00204:	ac622000 	sw	v0,8192(v1)
d5c00208:	ac852190 	sw	a1,8592(a0)
d5c0020c:	10a00007 	beqz	a1,d5c0022c <charge_adapter_monitor_init+0x60>
d5c00210:	3c0fd5c0 	lui	t7,0xd5c0
d5c00214:	3c08d5c0 	lui	t0,0xd5c0
d5c00218:	8d062000 	lw	a2,8192(t0)
d5c0021c:	2cc70020 	sltiu	a3,a2,32
d5c00220:	14e0001f 	bnez	a3,d5c002a0 <charge_adapter_monitor_init+0xd4>
d5c00224:	24030001 	li	v1,1
d5c00228:	3c0fd5c0 	lui	t7,0xd5c0
d5c0022c:	0d7004dd 	jal	d5c01374 <kernel_sym>
d5c00230:	25e41480 	addiu	a0,t7,5248
d5c00234:	3c0ed5c0 	lui	t6,0xd5c0
d5c00238:	25c41494 	addiu	a0,t6,5268
d5c0023c:	3c10d5c0 	lui	s0,0xd5c0
d5c00240:	0d7004dd 	jal	d5c01374 <kernel_sym>
d5c00244:	ae022198 	sw	v0,8600(s0)
d5c00248:	8e0c2198 	lw	t4,8600(s0)
d5c0024c:	3c0dd5c0 	lui	t5,0xd5c0
d5c00250:	00402021 	move	a0,v0
d5c00254:	11800003 	beqz	t4,d5c00264 <charge_adapter_monitor_init+0x98>
d5c00258:	ada22194 	sw	v0,8596(t5)
d5c0025c:	1480000a 	bnez	a0,d5c00288 <charge_adapter_monitor_init+0xbc>
d5c00260:	00001021 	move	v0,zero
d5c00264:	3c1fd5c0 	lui	ra,0xd5c0
d5c00268:	3c19d5c0 	lui	t9,0xd5c0
d5c0026c:	3c18d5c0 	lui	t8,0xd5c0
d5c00270:	27e414a8 	addiu	a0,ra,5288
d5c00274:	272514f8 	addiu	a1,t9,5368
d5c00278:	270713b0 	addiu	a3,t8,5040
d5c0027c:	0d7004cb 	jal	d5c0132c <printf>
d5c00280:	240600a4 	li	a2,164
d5c00284:	2402ffff 	li	v0,-1
d5c00288:	8fbf0024 	lw	ra,36(sp)
d5c0028c:	8fb00020 	lw	s0,32(sp)
d5c00290:	03e00008 	jr	ra
d5c00294:	27bd0028 	addiu	sp,sp,40
d5c00298:	1000ffdc 	b	d5c0020c <charge_adapter_monitor_init+0x40>
d5c0029c:	8cc52190 	lw	a1,8592(a2)
d5c002a0:	10a30010 	beq	a1,v1,d5c002e4 <charge_adapter_monitor_init+0x118>
d5c002a4:	3c0bb01c 	lui	t3,0xb01c
d5c002a8:	240f0002 	li	t7,2
d5c002ac:	10af0018 	beq	a1,t7,d5c00310 <charge_adapter_monitor_init+0x144>
d5c002b0:	24020003 	li	v0,3
d5c002b4:	14a2ffdd 	bne	a1,v0,d5c0022c <charge_adapter_monitor_init+0x60>
d5c002b8:	3c0fd5c0 	lui	t7,0xd5c0
d5c002bc:	14c0ffdb 	bnez	a2,d5c0022c <charge_adapter_monitor_init+0x60>
d5c002c0:	3c0bb002 	lui	t3,0xb002
d5c002c4:	35660018 	ori	a2,t3,0x18
d5c002c8:	8cc90000 	lw	t1,0(a2)
d5c002cc:	240aff9f 	li	t2,-97
d5c002d0:	012a4024 	and	t0,t1,t2
d5c002d4:	35070028 	ori	a3,t0,0x28
d5c002d8:	acc70000 	sw	a3,0(a2)
d5c002dc:	1000ffd3 	b	d5c0022c <charge_adapter_monitor_init+0x60>
d5c002e0:	3c0fd5c0 	lui	t7,0xd5c0
d5c002e4:	8d6d0000 	lw	t5,0(t3)
d5c002e8:	00c55004 	sllv	t2,a1,a2
d5c002ec:	000a7027 	nor	t6,zero,t2
d5c002f0:	01ae6024 	and	t4,t5,t6
d5c002f4:	ad6c0000 	sw	t4,0(t3)
d5c002f8:	35640004 	ori	a0,t3,0x4
d5c002fc:	8c890000 	lw	t1,0(a0)
d5c00300:	012a1025 	or	v0,t1,t2
d5c00304:	ac820000 	sw	v0,0(a0)
d5c00308:	1000ffc8 	b	d5c0022c <charge_adapter_monitor_init+0x60>
d5c0030c:	3c0fd5c0 	lui	t7,0xd5c0
d5c00310:	3c19b01c 	lui	t9,0xb01c
d5c00314:	373f000c 	ori	ra,t9,0xc
d5c00318:	8fe40000 	lw	a0,0(ra)
d5c0031c:	00c3c004 	sllv	t8,v1,a2
d5c00320:	00181827 	nor	v1,zero,t8
d5c00324:	00832824 	and	a1,a0,v1
d5c00328:	afe50000 	sw	a1,0(ra)
d5c0032c:	37240010 	ori	a0,t9,0x10
d5c00330:	8c900000 	lw	s0,0(a0)
d5c00334:	02181025 	or	v0,s0,t8
d5c00338:	ac820000 	sw	v0,0(a0)
d5c0033c:	1000ffbb 	b	d5c0022c <charge_adapter_monitor_init+0x60>
d5c00340:	3c0fd5c0 	lui	t7,0xd5c0

d5c00344 <charge_adapter_monitor_exit>:
d5c00344:	3c02d5c0 	lui	v0,0xd5c0
d5c00348:	8c442190 	lw	a0,8592(v0)
d5c0034c:	10800013 	beqz	a0,d5c0039c <charge_adapter_monitor_exit+0x58>
d5c00350:	3c06d5c0 	lui	a2,0xd5c0
d5c00354:	8cc52000 	lw	a1,8192(a2)
d5c00358:	2ca30020 	sltiu	v1,a1,32
d5c0035c:	1060000f 	beqz	v1,d5c0039c <charge_adapter_monitor_exit+0x58>
d5c00360:	24060001 	li	a2,1
d5c00364:	3c09b01c 	lui	t1,0xb01c
d5c00368:	00a44004 	sllv	t0,a0,a1
d5c0036c:	35270004 	ori	a3,t1,0x4
d5c00370:	1086000c 	beq	a0,a2,d5c003a4 <charge_adapter_monitor_exit+0x60>
d5c00374:	00081827 	nor	v1,zero,t0
d5c00378:	3c0cb01c 	lui	t4,0xb01c
d5c0037c:	00a65804 	sllv	t3,a2,a1
d5c00380:	240a0002 	li	t2,2
d5c00384:	35870010 	ori	a3,t4,0x10
d5c00388:	108a0006 	beq	a0,t2,d5c003a4 <charge_adapter_monitor_exit+0x60>
d5c0038c:	000b1827 	nor	v1,zero,t3
d5c00390:	24070003 	li	a3,3
d5c00394:	50870009 	beql	a0,a3,d5c003bc <charge_adapter_monitor_exit+0x78>
d5c00398:	3c0db002 	lui	t5,0xb002
d5c0039c:	03e00008 	jr	ra
d5c003a0:	00001021 	move	v0,zero
d5c003a4:	8ce50000 	lw	a1,0(a3)
d5c003a8:	00001021 	move	v0,zero
d5c003ac:	00a32024 	and	a0,a1,v1
d5c003b0:	ace40000 	sw	a0,0(a3)
d5c003b4:	03e00008 	jr	ra
d5c003b8:	00000000 	nop
d5c003bc:	14a0fff7 	bnez	a1,d5c0039c <charge_adapter_monitor_exit+0x58>
d5c003c0:	35a40018 	ori	a0,t5,0x18
d5c003c4:	8c820000 	lw	v0,0(a0)
d5c003c8:	2403ff9f 	li	v1,-97
d5c003cc:	0043c824 	and	t9,v0,v1
d5c003d0:	372f0020 	ori	t7,t9,0x20
d5c003d4:	2418fff7 	li	t8,-9
d5c003d8:	01f87024 	and	t6,t7,t8
d5c003dc:	00001021 	move	v0,zero
d5c003e0:	ac8e0000 	sw	t6,0(a0)
d5c003e4:	03e00008 	jr	ra
d5c003e8:	00000000 	nop

d5c003ec <get_bat_percentage_by_val>:
d5c003ec:	3c02d5c0 	lui	v0,0xd5c0
d5c003f0:	24462004 	addiu	a2,v0,8196
d5c003f4:	10000003 	b	d5c00404 <get_bat_percentage_by_val+0x18>
d5c003f8:	00002821 	move	a1,zero
d5c003fc:	10600009 	beqz	v1,d5c00424 <get_bat_percentage_by_val+0x38>
d5c00400:	24c60008 	addiu	a2,a2,8
d5c00404:	8cc80000 	lw	t0,0(a2)
d5c00408:	24a50001 	addiu	a1,a1,1
d5c0040c:	0104382b 	sltu	a3,t0,a0
d5c00410:	14e0fffa 	bnez	a3,d5c003fc <get_bat_percentage_by_val+0x10>
d5c00414:	28a30015 	slti	v1,a1,21
d5c00418:	8cc20004 	lw	v0,4(a2)
d5c0041c:	14400002 	bnez	v0,d5c00428 <get_bat_percentage_by_val+0x3c>
d5c00420:	00000000 	nop
d5c00424:	240200ff 	li	v0,255
d5c00428:	03e00008 	jr	ra
d5c0042c:	00000000 	nop

d5c00430 <charge_battery_proc>:
d5c00430:	27bdffe0 	addiu	sp,sp,-32
d5c00434:	afb10014 	sw	s1,20(sp)
d5c00438:	afb00010 	sw	s0,16(sp)
d5c0043c:	afbf0018 	sw	ra,24(sp)
d5c00440:	0d7001d6 	jal	d5c00758 <charge_external_power_connect>
d5c00444:	3c10d5c0 	lui	s0,0xd5c0
d5c00448:	3c05d5c0 	lui	a1,0xd5c0
d5c0044c:	8ca821b0 	lw	t0,8624(a1)
d5c00450:	00023827 	nor	a3,zero,v0
d5c00454:	00402021 	move	a0,v0
d5c00458:	2d060001 	sltiu	a2,t0,1
d5c0045c:	2ce20001 	sltiu	v0,a3,1
d5c00460:	00c21824 	and	v1,a2,v0
d5c00464:	10600003 	beqz	v1,d5c00474 <charge_battery_proc+0x44>
d5c00468:	3c11d5c0 	lui	s1,0xd5c0
d5c0046c:	a20021ad 	sb	zero,8621(s0)
d5c00470:	a22021ac 	sb	zero,8620(s1)
d5c00474:	0d7001a7 	jal	d5c0069c <charge_get_battery_voltage>
d5c00478:	aca421b0 	sw	a0,8624(a1)
d5c0047c:	920c21ad 	lbu	t4,8621(s0)
d5c00480:	3c0dd5c0 	lui	t5,0xd5c0
d5c00484:	25860001 	addiu	a2,t4,1
d5c00488:	25a721b4 	addiu	a3,t5,8628
d5c0048c:	318b00ff 	andi	t3,t4,0xff
d5c00490:	30ca00ff 	andi	t2,a2,0xff
d5c00494:	01674821 	addu	t1,t3,a3
d5c00498:	3c04d5c0 	lui	a0,0xd5c0
d5c0049c:	2d45000a 	sltiu	a1,t2,10
d5c004a0:	a1220000 	sb	v0,0(t1)
d5c004a4:	14a00027 	bnez	a1,d5c00544 <charge_battery_proc+0x114>
d5c004a8:	a082222c 	sb	v0,8748(a0)
d5c004ac:	a20021ad 	sb	zero,8621(s0)
d5c004b0:	922621ac 	lbu	a2,8620(s1)
d5c004b4:	30c300ff 	andi	v1,a2,0xff
d5c004b8:	2c6e000a 	sltiu	t6,v1,10
d5c004bc:	11c00004 	beqz	t6,d5c004d0 <charge_battery_proc+0xa0>
d5c004c0:	24cf0001 	addiu	t7,a2,1
d5c004c4:	01e03021 	move	a2,t7
d5c004c8:	a22f21ac 	sb	t7,8620(s1)
d5c004cc:	31e300ff 	andi	v1,t7,0xff
d5c004d0:	10600008 	beqz	v1,d5c004f4 <charge_battery_proc+0xc4>
d5c004d4:	00002821 	move	a1,zero
d5c004d8:	00e01821 	move	v1,a3
d5c004dc:	30c400ff 	andi	a0,a2,0xff
d5c004e0:	90700000 	lbu	s0,0(v1)
d5c004e4:	2484ffff 	addiu	a0,a0,-1
d5c004e8:	00b02821 	addu	a1,a1,s0
d5c004ec:	1480fffc 	bnez	a0,d5c004e0 <charge_battery_proc+0xb0>
d5c004f0:	24630001 	addiu	v1,v1,1
d5c004f4:	30d900ff 	andi	t9,a2,0xff
d5c004f8:	00b9001b 	divu	zero,a1,t9
d5c004fc:	032001f4 	teq	t9,zero,0x7
d5c00500:	3c06d5c0 	lui	a2,0xd5c0
d5c00504:	8cc521a4 	lw	a1,8612(a2)
d5c00508:	3c18d5c0 	lui	t8,0xd5c0
d5c0050c:	00002012 	mflo	a0
d5c00510:	0085882b 	sltu	s1,a0,a1
d5c00514:	16200005 	bnez	s1,d5c0052c <charge_battery_proc+0xfc>
d5c00518:	af0421a8 	sw	a0,8616(t8)
d5c0051c:	00851823 	subu	v1,a0,a1
d5c00520:	2c7f0004 	sltiu	ra,v1,4
d5c00524:	17e00003 	bnez	ra,d5c00534 <charge_battery_proc+0x104>
d5c00528:	8fbf0018 	lw	ra,24(sp)
d5c0052c:	acc421a4 	sw	a0,8612(a2)
d5c00530:	8fbf0018 	lw	ra,24(sp)
d5c00534:	8fb10014 	lw	s1,20(sp)
d5c00538:	8fb00010 	lw	s0,16(sp)
d5c0053c:	03e00008 	jr	ra
d5c00540:	27bd0020 	addiu	sp,sp,32
d5c00544:	1000ffda 	b	d5c004b0 <charge_battery_proc+0x80>
d5c00548:	a20621ad 	sb	a2,8621(s0)

d5c0054c <charge_llseek>:
d5c0054c:	00001021 	move	v0,zero
d5c00550:	03e00008 	jr	ra
d5c00554:	00001821 	move	v1,zero

d5c00558 <charge_read>:
d5c00558:	03e00008 	jr	ra
d5c0055c:	00001021 	move	v0,zero

d5c00560 <charge_write>:
d5c00560:	03e00008 	jr	ra
d5c00564:	00001021 	move	v0,zero

d5c00568 <charge_ioctl>:
d5c00568:	00c02021 	move	a0,a2
d5c0056c:	097003ec 	j	d5c00fb0 <charge_ioctl_inner>
d5c00570:	00e02821 	move	a1,a3

d5c00574 <charge_open>:
d5c00574:	09700463 	j	d5c0118c <charge_open_inner>
d5c00578:	00000000 	nop

d5c0057c <charge_release>:
d5c0057c:	097004a8 	j	d5c012a0 <charge_release_inner>
d5c00580:	00000000 	nop

d5c00584 <charge_module_init>:
d5c00584:	3c02d5c0 	lui	v0,0xd5c0
d5c00588:	3c06d5c0 	lui	a2,0xd5c0
d5c0058c:	27bdffd8 	addiu	sp,sp,-40
d5c00590:	24451514 	addiu	a1,v0,5396
d5c00594:	24c620cc 	addiu	a2,a2,8396
d5c00598:	240400ec 	li	a0,236
d5c0059c:	afb1001c 	sw	s1,28(sp)
d5c005a0:	afbf0020 	sw	ra,32(sp)
d5c005a4:	afb00018 	sw	s0,24(sp)
d5c005a8:	0d7004d1 	jal	d5c01344 <register_chrdev>
d5c005ac:	3c11d5c0 	lui	s1,0xd5c0
d5c005b0:	3c05d5c0 	lui	a1,0xd5c0
d5c005b4:	3c07d5c0 	lui	a3,0xd5c0
d5c005b8:	262420ac 	addiu	a0,s1,8364
d5c005bc:	24a5151c 	addiu	a1,a1,5404
d5c005c0:	24e713cc 	addiu	a3,a3,5068
d5c005c4:	0440001b 	bltz	v0,d5c00634 <charge_module_init+0xb0>
d5c005c8:	24060153 	li	a2,339
d5c005cc:	0d7004d7 	jal	d5c0135c <driver_register>
d5c005d0:	00000000 	nop
d5c005d4:	00408021 	move	s0,v0
d5c005d8:	3c0ad5c0 	lui	t2,0xd5c0
d5c005dc:	3c09d5c0 	lui	t1,0xd5c0
d5c005e0:	3c08d5c0 	lui	t0,0xd5c0
d5c005e4:	2544152c 	addiu	a0,t2,5420
d5c005e8:	2525151c 	addiu	a1,t1,5404
d5c005ec:	250713cc 	addiu	a3,t0,5068
d5c005f0:	24060159 	li	a2,345
d5c005f4:	06000006 	bltz	s0,d5c00610 <charge_module_init+0x8c>
d5c005f8:	00001021 	move	v0,zero
d5c005fc:	8fbf0020 	lw	ra,32(sp)
d5c00600:	8fb1001c 	lw	s1,28(sp)
d5c00604:	8fb00018 	lw	s0,24(sp)
d5c00608:	03e00008 	jr	ra
d5c0060c:	27bd0028 	addiu	sp,sp,40
d5c00610:	8e2b20ac 	lw	t3,8364(s1)
d5c00614:	0d7004cb 	jal	d5c0132c <printf>
d5c00618:	afab0010 	sw	t3,16(sp)
d5c0061c:	02001021 	move	v0,s0
d5c00620:	8fbf0020 	lw	ra,32(sp)
d5c00624:	8fb1001c 	lw	s1,28(sp)
d5c00628:	8fb00018 	lw	s0,24(sp)
d5c0062c:	03e00008 	jr	ra
d5c00630:	27bd0028 	addiu	sp,sp,40
d5c00634:	3c04d5c0 	lui	a0,0xd5c0
d5c00638:	240300ec 	li	v1,236
d5c0063c:	24841560 	addiu	a0,a0,5472
d5c00640:	0d7004cb 	jal	d5c0132c <printf>
d5c00644:	afa30010 	sw	v1,16(sp)
d5c00648:	1000ffec 	b	d5c005fc <charge_module_init+0x78>
d5c0064c:	2402ffff 	li	v0,-1

d5c00650 <charge_module_exit>:
d5c00650:	3c04d5c0 	lui	a0,0xd5c0
d5c00654:	27bdffe8 	addiu	sp,sp,-24
d5c00658:	afbf0010 	sw	ra,16(sp)
d5c0065c:	0d7004da 	jal	d5c01368 <driver_unregister>
d5c00660:	248420ac 	addiu	a0,a0,8364
d5c00664:	3c05d5c0 	lui	a1,0xd5c0
d5c00668:	8fbf0010 	lw	ra,16(sp)
d5c0066c:	24a51514 	addiu	a1,a1,5396
d5c00670:	240400ec 	li	a0,236
d5c00674:	097004d4 	j	d5c01350 <unregister_chrdev>
d5c00678:	27bd0018 	addiu	sp,sp,24

d5c0067c <charge_suspend>:
d5c0067c:	3c041018 	lui	a0,0x1018
d5c00680:	34840002 	ori	a0,a0,0x2
d5c00684:	097003ec 	j	d5c00fb0 <charge_ioctl_inner>
d5c00688:	00002821 	move	a1,zero

d5c0068c <charge_resume>:
d5c0068c:	03e00008 	jr	ra
d5c00690:	00001021 	move	v0,zero

d5c00694 <charge_shutdown>:
d5c00694:	097001cd 	j	d5c00734 <charge_stop>
d5c00698:	00000000 	nop

d5c0069c <charge_get_battery_voltage>:
d5c0069c:	3c04b000 	lui	a0,0xb000
d5c006a0:	34830014 	ori	v1,a0,0x14
d5c006a4:	8c620000 	lw	v0,0(v1)
d5c006a8:	03e00008 	jr	ra
d5c006ac:	7c423200 	ext	v0,v0,0x8,0x7

d5c006b0 <charge_is_bat_connect>:
d5c006b0:	03e00008 	jr	ra
d5c006b4:	00001021 	move	v0,zero

d5c006b8 <charge_reset_mos>:
d5c006b8:	3c06b000 	lui	a2,0xb000
d5c006bc:	34c50028 	ori	a1,a2,0x28
d5c006c0:	8ca70000 	lw	a3,0(a1)
d5c006c4:	3c030004 	lui	v1,0x4
d5c006c8:	34c20024 	ori	v0,a2,0x24
d5c006cc:	00e32024 	and	a0,a3,v1
d5c006d0:	8c420000 	lw	v0,0(v0)
d5c006d4:	1480000c 	bnez	a0,d5c00708 <charge_reset_mos+0x50>
d5c006d8:	30482000 	andi	t0,v0,0x2000
d5c006dc:	1100000a 	beqz	t0,d5c00708 <charge_reset_mos+0x50>
d5c006e0:	00000000 	nop
d5c006e4:	8cae0000 	lw	t6,0(a1)
d5c006e8:	3c0f0010 	lui	t7,0x10
d5c006ec:	01cf6825 	or	t5,t6,t7
d5c006f0:	acad0000 	sw	t5,0(a1)
d5c006f4:	8caa0000 	lw	t2,0(a1)
d5c006f8:	3c0cffef 	lui	t4,0xffef
d5c006fc:	358bffff 	ori	t3,t4,0xffff
d5c00700:	014b4824 	and	t1,t2,t3
d5c00704:	aca90000 	sw	t1,0(a1)
d5c00708:	03e00008 	jr	ra
d5c0070c:	00000000 	nop

d5c00710 <charge_start>:
d5c00710:	3c07b000 	lui	a3,0xb000
d5c00714:	34e20028 	ori	v0,a3,0x28
d5c00718:	8c460000 	lw	a2,0(v0)
d5c0071c:	3c048000 	lui	a0,0x8000
d5c00720:	00c42825 	or	a1,a2,a0
d5c00724:	34a3da00 	ori	v1,a1,0xda00
d5c00728:	ac430000 	sw	v1,0(v0)
d5c0072c:	03e00008 	jr	ra
d5c00730:	00000000 	nop

d5c00734 <charge_stop>:
d5c00734:	3c07b000 	lui	a3,0xb000
d5c00738:	34e40028 	ori	a0,a3,0x28
d5c0073c:	8c850000 	lw	a1,0(a0)
d5c00740:	3c067fff 	lui	a2,0x7fff
d5c00744:	34c2ffff 	ori	v0,a2,0xffff
d5c00748:	00a21824 	and	v1,a1,v0
d5c0074c:	ac830000 	sw	v1,0(a0)
d5c00750:	03e00008 	jr	ra
d5c00754:	00000000 	nop

d5c00758 <charge_external_power_connect>:
d5c00758:	3c09b000 	lui	t1,0xb000
d5c0075c:	3c07b01c 	lui	a3,0xb01c
d5c00760:	35280028 	ori	t0,t1,0x28
d5c00764:	34e30008 	ori	v1,a3,0x8
d5c00768:	8d050000 	lw	a1,0(t0)
d5c0076c:	8c660000 	lw	a2,0(v1)
d5c00770:	3c020084 	lui	v0,0x84
d5c00774:	30c48000 	andi	a0,a2,0x8000
d5c00778:	00a22824 	and	a1,a1,v0
d5c0077c:	14800003 	bnez	a0,d5c0078c <charge_external_power_connect+0x34>
d5c00780:	00001021 	move	v0,zero
d5c00784:	2402ffff 	li	v0,-1
d5c00788:	0005100b 	movn	v0,zero,a1
d5c0078c:	03e00008 	jr	ra
d5c00790:	00000000 	nop

d5c00794 <charge_is_charging>:
d5c00794:	3c09b000 	lui	t1,0xb000
d5c00798:	3c07b01c 	lui	a3,0xb01c
d5c0079c:	35280028 	ori	t0,t1,0x28
d5c007a0:	34e30008 	ori	v1,a3,0x8
d5c007a4:	8d050000 	lw	a1,0(t0)
d5c007a8:	8c660000 	lw	a2,0(v1)
d5c007ac:	3c020080 	lui	v0,0x80
d5c007b0:	30c48000 	andi	a0,a2,0x8000
d5c007b4:	00a22824 	and	a1,a1,v0
d5c007b8:	14800003 	bnez	a0,d5c007c8 <charge_is_charging+0x34>
d5c007bc:	00001021 	move	v0,zero
d5c007c0:	2402ffff 	li	v0,-1
d5c007c4:	0005100b 	movn	v0,zero,a1
d5c007c8:	03e00008 	jr	ra
d5c007cc:	00000000 	nop

d5c007d0 <charge_get_current_scale>:
d5c007d0:	3c04b000 	lui	a0,0xb000
d5c007d4:	34830028 	ori	v1,a0,0x28
d5c007d8:	8c620000 	lw	v0,0(v1)
d5c007dc:	03e00008 	jr	ra
d5c007e0:	7c421040 	ext	v0,v0,0x1,0x3

d5c007e4 <charge_is_prefull>:
d5c007e4:	3c08d5c0 	lui	t0,0xd5c0
d5c007e8:	3c07b000 	lui	a3,0xb000
d5c007ec:	9105222c 	lbu	a1,8748(t0)
d5c007f0:	34e60028 	ori	a2,a3,0x28
d5c007f4:	8cc30000 	lw	v1,0(a2)
d5c007f8:	3c020800 	lui	v0,0x800
d5c007fc:	2ca40078 	sltiu	a0,a1,120
d5c00800:	00621824 	and	v1,v1,v0
d5c00804:	10800003 	beqz	a0,d5c00814 <charge_is_prefull+0x30>
d5c00808:	00001021 	move	v0,zero
d5c0080c:	2402ffff 	li	v0,-1
d5c00810:	0003100b 	movn	v0,zero,v1
d5c00814:	03e00008 	jr	ra
d5c00818:	00000000 	nop

d5c0081c <charge_set_charging_current>:
d5c0081c:	3c02b000 	lui	v0,0xb000
d5c00820:	00042900 	sll	a1,a0,0x4
d5c00824:	2c840008 	sltiu	a0,a0,8
d5c00828:	10800008 	beqz	a0,d5c0084c <charge_set_charging_current+0x30>
d5c0082c:	34460028 	ori	a2,v0,0x28
d5c00830:	8cca0000 	lw	t2,0(a2)
d5c00834:	240bfbff 	li	t3,-1025
d5c00838:	014b4024 	and	t0,t2,t3
d5c0083c:	2409ff8f 	li	t1,-113
d5c00840:	01093824 	and	a3,t0,t1
d5c00844:	00e51825 	or	v1,a3,a1
d5c00848:	acc30000 	sw	v1,0(a2)
d5c0084c:	03e00008 	jr	ra
d5c00850:	00000000 	nop

d5c00854 <charge_get_charging_current>:
d5c00854:	3c02b000 	lui	v0,0xb000
d5c00858:	34460028 	ori	a2,v0,0x28
d5c0085c:	8cc20000 	lw	v0,0(a2)
d5c00860:	30450400 	andi	a1,v0,0x400
d5c00864:	38a40000 	xori	a0,a1,0x0
d5c00868:	7c431100 	ext	v1,v0,0x4,0x3
d5c0086c:	03e00008 	jr	ra
d5c00870:	0064100a 	movz	v0,v1,a0

d5c00874 <charge_get_lcd_backlight>:
d5c00874:	3c04d5c0 	lui	a0,0xd5c0
d5c00878:	27bdffd8 	addiu	sp,sp,-40
d5c0087c:	248415a0 	addiu	a0,a0,5536
d5c00880:	afbf0020 	sw	ra,32(sp)
d5c00884:	0d7004dd 	jal	d5c01374 <kernel_sym>
d5c00888:	afa00018 	sw	zero,24(sp)
d5c0088c:	3c07d5c0 	lui	a3,0xd5c0
d5c00890:	27a50018 	addiu	a1,sp,24
d5c00894:	24044712 	li	a0,18194
d5c00898:	24e713e0 	addiu	a3,a3,5088
d5c0089c:	10400010 	beqz	v0,d5c008e0 <charge_get_lcd_backlight+0x6c>
d5c008a0:	24060184 	li	a2,388
d5c008a4:	0040f809 	jalr	v0
d5c008a8:	00000000 	nop
d5c008ac:	3c06d5c0 	lui	a2,0xd5c0
d5c008b0:	3c08d5c0 	lui	t0,0xd5c0
d5c008b4:	3c03d5c0 	lui	v1,0xd5c0
d5c008b8:	24c515b0 	addiu	a1,a2,5552
d5c008bc:	250415bc 	addiu	a0,t0,5564
d5c008c0:	246713e0 	addiu	a3,v1,5088
d5c008c4:	04400010 	bltz	v0,d5c00908 <charge_get_lcd_backlight+0x94>
d5c008c8:	2406018b 	li	a2,395
d5c008cc:	8fa90018 	lw	t1,24(sp)
d5c008d0:	8fbf0020 	lw	ra,32(sp)
d5c008d4:	0009102b 	sltu	v0,zero,t1
d5c008d8:	03e00008 	jr	ra
d5c008dc:	27bd0028 	addiu	sp,sp,40
d5c008e0:	3c02d5c0 	lui	v0,0xd5c0
d5c008e4:	3c05d5c0 	lui	a1,0xd5c0
d5c008e8:	24441604 	addiu	a0,v0,5636
d5c008ec:	24a515b0 	addiu	a1,a1,5552
d5c008f0:	0d7004cb 	jal	d5c0132c <printf>
d5c008f4:	afa00010 	sw	zero,16(sp)
d5c008f8:	24020001 	li	v0,1
d5c008fc:	8fbf0020 	lw	ra,32(sp)
d5c00900:	03e00008 	jr	ra
d5c00904:	27bd0028 	addiu	sp,sp,40
d5c00908:	0d7004cb 	jal	d5c0132c <printf>
d5c0090c:	afa20010 	sw	v0,16(sp)
d5c00910:	1000fffa 	b	d5c008fc <charge_get_lcd_backlight+0x88>
d5c00914:	24020001 	li	v0,1

d5c00918 <_set_charge_led_on>:
d5c00918:	3c02d5c0 	lui	v0,0xd5c0
d5c0091c:	8c4721cc 	lw	a3,8652(v0)
d5c00920:	10e0001a 	beqz	a3,d5c0098c <_set_charge_led_on+0x74>
d5c00924:	00804821 	move	t1,a0
d5c00928:	3c04d5c0 	lui	a0,0xd5c0
d5c0092c:	8c8320ec 	lw	v1,8428(a0)
d5c00930:	10600018 	beqz	v1,d5c00994 <_set_charge_led_on+0x7c>
d5c00934:	39250001 	xori	a1,t1,0x1
d5c00938:	3c0ad5c0 	lui	t2,0xd5c0
d5c0093c:	8d4820f0 	lw	t0,8432(t2)
d5c00940:	2d060020 	sltiu	a2,t0,32
d5c00944:	10c00009 	beqz	a2,d5c0096c <_set_charge_led_on+0x54>
d5c00948:	2d190020 	sltiu	t9,t0,32
d5c0094c:	24060001 	li	a2,1
d5c00950:	10e6001d 	beq	a3,a2,d5c009c8 <_set_charge_led_on+0xb0>
d5c00954:	240f0002 	li	t7,2
d5c00958:	10ef002d 	beq	a3,t7,d5c00a10 <_set_charge_led_on+0xf8>
d5c0095c:	3c18b01c 	lui	t8,0xb01c
d5c00960:	24060003 	li	a2,3
d5c00964:	10e6004a 	beq	a3,a2,d5c00a90 <_set_charge_led_on+0x178>
d5c00968:	00000000 	nop
d5c0096c:	13200007 	beqz	t9,d5c0098c <_set_charge_led_on+0x74>
d5c00970:	24040001 	li	a0,1
d5c00974:	10e40009 	beq	a3,a0,d5c0099c <_set_charge_led_on+0x84>
d5c00978:	24030002 	li	v1,2
d5c0097c:	10e3001e 	beq	a3,v1,d5c009f8 <_set_charge_led_on+0xe0>
d5c00980:	240b0003 	li	t3,3
d5c00984:	10eb002e 	beq	a3,t3,d5c00a40 <_set_charge_led_on+0x128>
d5c00988:	00000000 	nop
d5c0098c:	03e00008 	jr	ra
d5c00990:	00000000 	nop
d5c00994:	1000ffe8 	b	d5c00938 <_set_charge_led_on+0x20>
d5c00998:	0005482b 	sltu	t1,zero,a1
d5c0099c:	15200035 	bnez	t1,d5c00a74 <_set_charge_led_on+0x15c>
d5c009a0:	3c02b01c 	lui	v0,0xb01c
d5c009a4:	3c09b01c 	lui	t1,0xb01c
d5c009a8:	35220008 	ori	v0,t1,0x8
d5c009ac:	01071804 	sllv	v1,a3,t0
d5c009b0:	8c440000 	lw	a0,0(v0)
d5c009b4:	00032827 	nor	a1,zero,v1
d5c009b8:	00854024 	and	t0,a0,a1
d5c009bc:	ac480000 	sw	t0,0(v0)
d5c009c0:	03e00008 	jr	ra
d5c009c4:	00000000 	nop
d5c009c8:	3c04b01c 	lui	a0,0xb01c
d5c009cc:	348b0004 	ori	t3,a0,0x4
d5c009d0:	8d6d0000 	lw	t5,0(t3)
d5c009d4:	01073004 	sllv	a2,a3,t0
d5c009d8:	00067027 	nor	t6,zero,a2
d5c009dc:	01ae6024 	and	t4,t5,t6
d5c009e0:	ad6c0000 	sw	t4,0(t3)
d5c009e4:	8c8a0000 	lw	t2,0(a0)
d5c009e8:	01462825 	or	a1,t2,a2
d5c009ec:	ac850000 	sw	a1,0(a0)
d5c009f0:	1000ffde 	b	d5c0096c <_set_charge_led_on+0x54>
d5c009f4:	2d190020 	sltiu	t9,t0,32
d5c009f8:	15200030 	bnez	t1,d5c00abc <_set_charge_led_on+0x1a4>
d5c009fc:	3c0ab01c 	lui	t2,0xb01c
d5c00a00:	3c07b01c 	lui	a3,0xb01c
d5c00a04:	34e20014 	ori	v0,a3,0x14
d5c00a08:	1000ffe9 	b	d5c009b0 <_set_charge_led_on+0x98>
d5c00a0c:	01041804 	sllv	v1,a0,t0
d5c00a10:	37190010 	ori	t9,t8,0x10
d5c00a14:	8f240000 	lw	a0,0(t9)
d5c00a18:	01063004 	sllv	a2,a2,t0
d5c00a1c:	00061827 	nor	v1,zero,a2
d5c00a20:	00831024 	and	v0,a0,v1
d5c00a24:	af220000 	sw	v0,0(t9)
d5c00a28:	3704000c 	ori	a0,t8,0xc
d5c00a2c:	8c8a0000 	lw	t2,0(a0)
d5c00a30:	01462825 	or	a1,t2,a2
d5c00a34:	ac850000 	sw	a1,0(a0)
d5c00a38:	1000ffcc 	b	d5c0096c <_set_charge_led_on+0x54>
d5c00a3c:	2d190020 	sltiu	t9,t0,32
d5c00a40:	1500ffd2 	bnez	t0,d5c0098c <_set_charge_led_on+0x74>
d5c00a44:	3c0eb002 	lui	t6,0xb002
d5c00a48:	35cd0018 	ori	t5,t6,0x18
d5c00a4c:	8da20000 	lw	v0,0(t5)
d5c00a50:	240cfffb 	li	t4,-5
d5c00a54:	11200002 	beqz	t1,d5c00a60 <_set_charge_led_on+0x148>
d5c00a58:	004c1824 	and	v1,v0,t4
d5c00a5c:	34430004 	ori	v1,v0,0x4
d5c00a60:	3c18b002 	lui	t8,0xb002
d5c00a64:	370f0018 	ori	t7,t8,0x18
d5c00a68:	ade30000 	sw	v1,0(t7)
d5c00a6c:	03e00008 	jr	ra
d5c00a70:	00000000 	nop
d5c00a74:	34420008 	ori	v0,v0,0x8
d5c00a78:	8c430000 	lw	v1,0(v0)
d5c00a7c:	01072004 	sllv	a0,a3,t0
d5c00a80:	00643025 	or	a2,v1,a0
d5c00a84:	ac460000 	sw	a2,0(v0)
d5c00a88:	03e00008 	jr	ra
d5c00a8c:	00000000 	nop
d5c00a90:	1500ffb6 	bnez	t0,d5c0096c <_set_charge_led_on+0x54>
d5c00a94:	2d190020 	sltiu	t9,t0,32
d5c00a98:	3c18b002 	lui	t8,0xb002
d5c00a9c:	370b0018 	ori	t3,t8,0x18
d5c00aa0:	8d6e0000 	lw	t6,0(t3)
d5c00aa4:	240fff9f 	li	t7,-97
d5c00aa8:	01cf6824 	and	t5,t6,t7
d5c00aac:	35ac0030 	ori	t4,t5,0x30
d5c00ab0:	ad6c0000 	sw	t4,0(t3)
d5c00ab4:	1000ffaf 	b	d5c00974 <_set_charge_led_on+0x5c>
d5c00ab8:	24040001 	li	a0,1
d5c00abc:	35420014 	ori	v0,t2,0x14
d5c00ac0:	8c430000 	lw	v1,0(v0)
d5c00ac4:	01042004 	sllv	a0,a0,t0
d5c00ac8:	00643025 	or	a2,v1,a0
d5c00acc:	ac460000 	sw	a2,0(v0)
d5c00ad0:	03e00008 	jr	ra
d5c00ad4:	00000000 	nop

d5c00ad8 <timer_handle>:
d5c00ad8:	27bdffd0 	addiu	sp,sp,-48
d5c00adc:	afb00018 	sw	s0,24(sp)
d5c00ae0:	3c10d5c0 	lui	s0,0xd5c0
d5c00ae4:	afbf0028 	sw	ra,40(sp)
d5c00ae8:	afb30024 	sw	s3,36(sp)
d5c00aec:	afb20020 	sw	s2,32(sp)
d5c00af0:	afb1001c 	sw	s1,28(sp)
d5c00af4:	0d700000 	jal	d5c00000 <charge_adapter_monitor_proc>
d5c00af8:	3c12d5c0 	lui	s2,0xd5c0
d5c00afc:	0d70010c 	jal	d5c00430 <charge_battery_proc>
d5c00b00:	24110001 	li	s1,1
d5c00b04:	8e0421e0 	lw	a0,8672(s0)
d5c00b08:	8e4321c4 	lw	v1,8644(s2)
d5c00b0c:	24820001 	addiu	v0,a0,1
d5c00b10:	ae0221e0 	sw	v0,8672(s0)
d5c00b14:	1071002d 	beq	v1,s1,d5c00bcc <timer_handle+0xf4>
d5c00b18:	02409821 	move	s3,s2
d5c00b1c:	5060001b 	beqzl	v1,d5c00b8c <timer_handle+0xb4>
d5c00b20:	3c10d5c0 	lui	s0,0xd5c0
d5c00b24:	24050002 	li	a1,2
d5c00b28:	1065004e 	beq	v1,a1,d5c00c64 <timer_handle+0x18c>
d5c00b2c:	24060004 	li	a2,4
d5c00b30:	1066003e 	beq	v1,a2,d5c00c2c <timer_handle+0x154>
d5c00b34:	3c0bd5c0 	lui	t3,0xd5c0
d5c00b38:	3c0ad5c0 	lui	t2,0xd5c0
d5c00b3c:	3c12d5c0 	lui	s2,0xd5c0
d5c00b40:	25641644 	addiu	a0,t3,5700
d5c00b44:	25451684 	addiu	a1,t2,5764
d5c00b48:	264713fc 	addiu	a3,s2,5116
d5c00b4c:	240601d8 	li	a2,472
d5c00b50:	0d7004cb 	jal	d5c0132c <printf>
d5c00b54:	afa30010 	sw	v1,16(sp)
d5c00b58:	3c0ed5c0 	lui	t6,0xd5c0
d5c00b5c:	8dcd2220 	lw	t5,8736(t6)
d5c00b60:	3c10d5c0 	lui	s0,0xd5c0
d5c00b64:	8dac0000 	lw	t4,0(t5)
d5c00b68:	26042208 	addiu	a0,s0,8712
d5c00b6c:	8fbf0028 	lw	ra,40(sp)
d5c00b70:	8fb30024 	lw	s3,36(sp)
d5c00b74:	8fb20020 	lw	s2,32(sp)
d5c00b78:	8fb1001c 	lw	s1,28(sp)
d5c00b7c:	8fb00018 	lw	s0,24(sp)
d5c00b80:	25850032 	addiu	a1,t4,50
d5c00b84:	097004e3 	j	d5c0138c <mod_timer>
d5c00b88:	27bd0030 	addiu	sp,sp,48
d5c00b8c:	8e0321dc 	lw	v1,8668(s0)
d5c00b90:	1071003d 	beq	v1,s1,d5c00c88 <timer_handle+0x1b0>
d5c00b94:	3c07d5c0 	lui	a3,0xd5c0
d5c00b98:	3c0ed5c0 	lui	t6,0xd5c0
d5c00b9c:	8dcd2220 	lw	t5,8736(t6)
d5c00ba0:	3c10d5c0 	lui	s0,0xd5c0
d5c00ba4:	8dac0000 	lw	t4,0(t5)
d5c00ba8:	26042208 	addiu	a0,s0,8712
d5c00bac:	8fbf0028 	lw	ra,40(sp)
d5c00bb0:	8fb30024 	lw	s3,36(sp)
d5c00bb4:	8fb20020 	lw	s2,32(sp)
d5c00bb8:	8fb1001c 	lw	s1,28(sp)
d5c00bbc:	8fb00018 	lw	s0,24(sp)
d5c00bc0:	25850032 	addiu	a1,t4,50
d5c00bc4:	097004e3 	j	d5c0138c <mod_timer>
d5c00bc8:	27bd0030 	addiu	sp,sp,48
d5c00bcc:	3c08d5c0 	lui	t0,0xd5c0
d5c00bd0:	0d7001ac 	jal	d5c006b0 <charge_is_bat_connect>
d5c00bd4:	ad0321dc 	sw	v1,8668(t0)
d5c00bd8:	14400028 	bnez	v0,d5c00c7c <timer_handle+0x1a4>
d5c00bdc:	241f2000 	li	ra,8192
d5c00be0:	3c0dd5c0 	lui	t5,0xd5c0
d5c00be4:	3c0cd5c0 	lui	t4,0xd5c0
d5c00be8:	91aa222c 	lbu	t2,8748(t5)
d5c00bec:	8d8b20f4 	lw	t3,8436(t4)
d5c00bf0:	014b482b 	sltu	t1,t2,t3
d5c00bf4:	1120006a 	beqz	t1,d5c00da0 <timer_handle+0x2c8>
d5c00bf8:	8e1121e0 	lw	s1,8672(s0)
d5c00bfc:	2a300010 	slti	s0,s1,16
d5c00c00:	5600ffe6 	bnezl	s0,d5c00b9c <timer_handle+0xc4>
d5c00c04:	3c0ed5c0 	lui	t6,0xd5c0
d5c00c08:	3c18d5c0 	lui	t8,0xd5c0
d5c00c0c:	8f042204 	lw	a0,8708(t8)
d5c00c10:	24130002 	li	s3,2
d5c00c14:	0d700207 	jal	d5c0081c <charge_set_charging_current>
d5c00c18:	ae5321c4 	sw	s3,8644(s2)
d5c00c1c:	0d7001c4 	jal	d5c00710 <charge_start>
d5c00c20:	00000000 	nop
d5c00c24:	1000ffdd 	b	d5c00b9c <timer_handle+0xc4>
d5c00c28:	3c0ed5c0 	lui	t6,0xd5c0
d5c00c2c:	3c10d5c0 	lui	s0,0xd5c0
d5c00c30:	8e0221dc 	lw	v0,8668(s0)
d5c00c34:	10510061 	beq	v0,s1,d5c00dbc <timer_handle+0x2e4>
d5c00c38:	3c06d5c0 	lui	a2,0xd5c0
d5c00c3c:	3c09d5c0 	lui	t1,0xd5c0
d5c00c40:	8d2520f4 	lw	a1,8436(t1)
d5c00c44:	3c03d5c0 	lui	v1,0xd5c0
d5c00c48:	9067222c 	lbu	a3,8748(v1)
d5c00c4c:	24a8fffd 	addiu	t0,a1,-3
d5c00c50:	00e8202b 	sltu	a0,a3,t0
d5c00c54:	5480ffd0 	bnezl	a0,d5c00b98 <timer_handle+0xc0>
d5c00c58:	ae5121c4 	sw	s1,8644(s2)
d5c00c5c:	1000ffcf 	b	d5c00b9c <timer_handle+0xc4>
d5c00c60:	3c0ed5c0 	lui	t6,0xd5c0
d5c00c64:	3c19d5c0 	lui	t9,0xd5c0
d5c00c68:	0d7001ac 	jal	d5c006b0 <charge_is_bat_connect>
d5c00c6c:	af3121dc 	sw	s1,8668(t9)
d5c00c70:	04410009 	bgez	v0,d5c00c98 <timer_handle+0x1c0>
d5c00c74:	241f2000 	li	ra,8192
d5c00c78:	ae5121c4 	sw	s1,8644(s2)
d5c00c7c:	3c12d5c0 	lui	s2,0xd5c0
d5c00c80:	1000ffc5 	b	d5c00b98 <timer_handle+0xc0>
d5c00c84:	ae5f21c0 	sw	ra,8640(s2)
d5c00c88:	0d700246 	jal	d5c00918 <_set_charge_led_on>
d5c00c8c:	8ce421d8 	lw	a0,8664(a3)
d5c00c90:	1000ffc1 	b	d5c00b98 <timer_handle+0xc0>
d5c00c94:	ae0021dc 	sw	zero,8668(s0)
d5c00c98:	0d7001e5 	jal	d5c00794 <charge_is_charging>
d5c00c9c:	3c10d5c0 	lui	s0,0xd5c0
d5c00ca0:	8e0421f8 	lw	a0,8696(s0)
d5c00ca4:	00409021 	move	s2,v0
d5c00ca8:	24820001 	addiu	v0,a0,1
d5c00cac:	0d70021d 	jal	d5c00874 <charge_get_lcd_backlight>
d5c00cb0:	ae0221f8 	sw	v0,8696(s0)
d5c00cb4:	1051005d 	beq	v0,s1,d5c00e2c <timer_handle+0x354>
d5c00cb8:	8e0621f8 	lw	a2,8696(s0)
d5c00cbc:	2405003c 	li	a1,60
d5c00cc0:	10c50093 	beq	a2,a1,d5c00f10 <timer_handle+0x438>
d5c00cc4:	3c08d5c0 	lui	t0,0xd5c0
d5c00cc8:	06400042 	bltz	s2,d5c00dd4 <timer_handle+0x2fc>
d5c00ccc:	3c0ed5c0 	lui	t6,0xd5c0
d5c00cd0:	0d7001f4 	jal	d5c007d0 <charge_get_current_scale>
d5c00cd4:	adc021e4 	sw	zero,8676(t6)
d5c00cd8:	284d0004 	slti	t5,v0,4
d5c00cdc:	15a00051 	bnez	t5,d5c00e24 <timer_handle+0x34c>
d5c00ce0:	3c04d5c0 	lui	a0,0xd5c0
d5c00ce4:	3c05d5c0 	lui	a1,0xd5c0
d5c00ce8:	8cb121e8 	lw	s1,8680(a1)
d5c00cec:	3c10d5c0 	lui	s0,0xd5c0
d5c00cf0:	26240001 	addiu	a0,s1,1
d5c00cf4:	288f0078 	slti	t7,a0,120
d5c00cf8:	15e00008 	bnez	t7,d5c00d1c <timer_handle+0x244>
d5c00cfc:	ae0021ec 	sw	zero,8684(s0)
d5c00d00:	3c06d5c0 	lui	a2,0xd5c0
d5c00d04:	3c1fd5c0 	lui	ra,0xd5c0
d5c00d08:	8ff920f8 	lw	t9,8440(ra)
d5c00d0c:	8cc32204 	lw	v1,8708(a2)
d5c00d10:	0079c02b 	sltu	t8,v1,t9
d5c00d14:	1700001c 	bnez	t8,d5c00d88 <timer_handle+0x2b0>
d5c00d18:	24620001 	addiu	v0,v1,1
d5c00d1c:	aca421e8 	sw	a0,8680(a1)
d5c00d20:	06400066 	bltz	s2,d5c00ebc <timer_handle+0x3e4>
d5c00d24:	3c10d5c0 	lui	s0,0xd5c0
d5c00d28:	8e0421f4 	lw	a0,8692(s0)
d5c00d2c:	3c1fd5c0 	lui	ra,0xd5c0
d5c00d30:	afe021f0 	sw	zero,8688(ra)
d5c00d34:	0d700246 	jal	d5c00918 <_set_charge_led_on>
d5c00d38:	00000000 	nop
d5c00d3c:	8e1921f4 	lw	t9,8692(s0)
d5c00d40:	272d0001 	addiu	t5,t9,1
d5c00d44:	000dc7c2 	srl	t8,t5,0x1f
d5c00d48:	01b88821 	addu	s1,t5,t8
d5c00d4c:	00117843 	sra	t7,s1,0x1
d5c00d50:	000f7040 	sll	t6,t7,0x1
d5c00d54:	01ae6023 	subu	t4,t5,t6
d5c00d58:	0d7001f9 	jal	d5c007e4 <charge_is_prefull>
d5c00d5c:	ae0c21f4 	sw	t4,8692(s0)
d5c00d60:	1440001a 	bnez	v0,d5c00dcc <timer_handle+0x2f4>
d5c00d64:	3c04d5c0 	lui	a0,0xd5c0
d5c00d68:	24030001 	li	v1,1
d5c00d6c:	3c02d5c0 	lui	v0,0xd5c0
d5c00d70:	ac4321d4 	sw	v1,8660(v0)
d5c00d74:	24120001 	li	s2,1
d5c00d78:	1072002e 	beq	v1,s2,d5c00e34 <timer_handle+0x35c>
d5c00d7c:	3c1fd5c0 	lui	ra,0xd5c0
d5c00d80:	1000ff85 	b	d5c00b98 <timer_handle+0xc0>
d5c00d84:	afe021c0 	sw	zero,8640(ra)
d5c00d88:	00402021 	move	a0,v0
d5c00d8c:	aca021e8 	sw	zero,8680(a1)
d5c00d90:	0d700207 	jal	d5c0081c <charge_set_charging_current>
d5c00d94:	acc22204 	sw	v0,8708(a2)
d5c00d98:	1000ffe1 	b	d5c00d20 <timer_handle+0x248>
d5c00d9c:	00000000 	nop
d5c00da0:	0d7001cd 	jal	d5c00734 <charge_stop>
d5c00da4:	00000000 	nop
d5c00da8:	240f0004 	li	t7,4
d5c00dac:	3c0ed5c0 	lui	t6,0xd5c0
d5c00db0:	ae4f21c4 	sw	t7,8644(s2)
d5c00db4:	1000ff78 	b	d5c00b98 <timer_handle+0xc0>
d5c00db8:	adc021c0 	sw	zero,8640(t6)
d5c00dbc:	0d700246 	jal	d5c00918 <_set_charge_led_on>
d5c00dc0:	8cc421d8 	lw	a0,8664(a2)
d5c00dc4:	1000ff9d 	b	d5c00c3c <timer_handle+0x164>
d5c00dc8:	ae0021dc 	sw	zero,8668(s0)
d5c00dcc:	1000ffe9 	b	d5c00d74 <timer_handle+0x29c>
d5c00dd0:	8c8321d4 	lw	v1,8660(a0)
d5c00dd4:	3c05d5c0 	lui	a1,0xd5c0
d5c00dd8:	8cab21e4 	lw	t3,8676(a1)
d5c00ddc:	3c0ad5c0 	lui	t2,0xd5c0
d5c00de0:	3c09d5c0 	lui	t1,0xd5c0
d5c00de4:	25640001 	addiu	a0,t3,1
d5c00de8:	ad4021ec 	sw	zero,8684(t2)
d5c00dec:	18800005 	blez	a0,d5c00e04 <timer_handle+0x32c>
d5c00df0:	ad2021e8 	sw	zero,8680(t1)
d5c00df4:	3c03d5c0 	lui	v1,0xd5c0
d5c00df8:	8c622204 	lw	v0,8708(v1)
d5c00dfc:	14400003 	bnez	v0,d5c00e0c <timer_handle+0x334>
d5c00e00:	244cffff 	addiu	t4,v0,-1
d5c00e04:	1000ffc6 	b	d5c00d20 <timer_handle+0x248>
d5c00e08:	aca421e4 	sw	a0,8676(a1)
d5c00e0c:	01802021 	move	a0,t4
d5c00e10:	aca021e4 	sw	zero,8676(a1)
d5c00e14:	0d700207 	jal	d5c0081c <charge_set_charging_current>
d5c00e18:	ac6c2204 	sw	t4,8708(v1)
d5c00e1c:	1000ffc0 	b	d5c00d20 <timer_handle+0x248>
d5c00e20:	00000000 	nop
d5c00e24:	1000ffbe 	b	d5c00d20 <timer_handle+0x248>
d5c00e28:	ac8021e8 	sw	zero,8680(a0)
d5c00e2c:	1000ffa6 	b	d5c00cc8 <timer_handle+0x1f0>
d5c00e30:	ae0021f8 	sw	zero,8696(s0)
d5c00e34:	3c11d5c0 	lui	s1,0xd5c0
d5c00e38:	263020f4 	addiu	s0,s1,8436
d5c00e3c:	8e0c0008 	lw	t4,8(s0)
d5c00e40:	3c10d5c0 	lui	s0,0xd5c0
d5c00e44:	8e0a2100 	lw	t2,8448(s0)
d5c00e48:	000c5900 	sll	t3,t4,0x4
d5c00e4c:	016c4823 	subu	t1,t3,t4
d5c00e50:	25470001 	addiu	a3,t2,1
d5c00e54:	000918c0 	sll	v1,t1,0x3
d5c00e58:	24050100 	li	a1,256
d5c00e5c:	3c08d5c0 	lui	t0,0xd5c0
d5c00e60:	00e3302a 	slt	a2,a3,v1
d5c00e64:	ad0521c0 	sw	a1,8640(t0)
d5c00e68:	14c0ff4b 	bnez	a2,d5c00b98 <timer_handle+0xc0>
d5c00e6c:	ae072100 	sw	a3,8448(s0)
d5c00e70:	0d7001cd 	jal	d5c00734 <charge_stop>
d5c00e74:	3c12d5c0 	lui	s2,0xd5c0
d5c00e78:	8e432200 	lw	v1,8704(s2)
d5c00e7c:	286d0003 	slti	t5,v1,3
d5c00e80:	55a0000c 	bnezl	t5,d5c00eb4 <timer_handle+0x3dc>
d5c00e84:	24730001 	addiu	s3,v1,1
d5c00e88:	3c19d5c0 	lui	t9,0xd5c0
d5c00e8c:	932f222c 	lbu	t7,8748(t9)
d5c00e90:	8e3820f4 	lw	t8,8436(s1)
d5c00e94:	ae002100 	sw	zero,8448(s0)
d5c00e98:	01f8702b 	sltu	t6,t7,t8
d5c00e9c:	15c00025 	bnez	t6,d5c00f34 <timer_handle+0x45c>
d5c00ea0:	ae402200 	sw	zero,8704(s2)
d5c00ea4:	24110004 	li	s1,4
d5c00ea8:	00001821 	move	v1,zero
d5c00eac:	ae7121c4 	sw	s1,8644(s3)
d5c00eb0:	24730001 	addiu	s3,v1,1
d5c00eb4:	1000ff38 	b	d5c00b98 <timer_handle+0xc0>
d5c00eb8:	ae532200 	sw	s3,8704(s2)
d5c00ebc:	24060001 	li	a2,1
d5c00ec0:	24051000 	li	a1,4096
d5c00ec4:	3c10d5c0 	lui	s0,0xd5c0
d5c00ec8:	3c12d5c0 	lui	s2,0xd5c0
d5c00ecc:	ae6621c4 	sw	a2,8644(s3)
d5c00ed0:	0d7001cd 	jal	d5c00734 <charge_stop>
d5c00ed4:	ae0521c0 	sw	a1,8640(s0)
d5c00ed8:	0d7001ae 	jal	d5c006b8 <charge_reset_mos>
d5c00edc:	00000000 	nop
d5c00ee0:	8e532204 	lw	s3,8708(s2)
d5c00ee4:	16600011 	bnez	s3,d5c00f2c <timer_handle+0x454>
d5c00ee8:	3c0bd5c0 	lui	t3,0xd5c0
d5c00eec:	3c08d5c0 	lui	t0,0xd5c0
d5c00ef0:	8d0921f0 	lw	t1,8688(t0)
d5c00ef4:	25230001 	addiu	v1,t1,1
d5c00ef8:	2867000b 	slti	a3,v1,11
d5c00efc:	14e0ff26 	bnez	a3,d5c00b98 <timer_handle+0xc0>
d5c00f00:	ad0321f0 	sw	v1,8688(t0)
d5c00f04:	240a0400 	li	t2,1024
d5c00f08:	1000ff23 	b	d5c00b98 <timer_handle+0xc0>
d5c00f0c:	ae0a21c0 	sw	t2,8640(s0)
d5c00f10:	8d0320f8 	lw	v1,8440(t0)
d5c00f14:	3c07d5c0 	lui	a3,0xd5c0
d5c00f18:	00602021 	move	a0,v1
d5c00f1c:	0d700207 	jal	d5c0081c <charge_set_charging_current>
d5c00f20:	ace32204 	sw	v1,8708(a3)
d5c00f24:	1000ff68 	b	d5c00cc8 <timer_handle+0x1f0>
d5c00f28:	00000000 	nop
d5c00f2c:	1000ff1a 	b	d5c00b98 <timer_handle+0xc0>
d5c00f30:	ad6021f0 	sw	zero,8688(t3)
d5c00f34:	0d7001c4 	jal	d5c00710 <charge_start>
d5c00f38:	00000000 	nop
d5c00f3c:	8e432200 	lw	v1,8704(s2)
d5c00f40:	24730001 	addiu	s3,v1,1
d5c00f44:	1000ff14 	b	d5c00b98 <timer_handle+0xc0>
d5c00f48:	ae532200 	sw	s3,8704(s2)

d5c00f4c <_set_pmu_charge>:
d5c00f4c:	27bdffe8 	addiu	sp,sp,-24
d5c00f50:	24020001 	li	v0,1
d5c00f54:	1082000d 	beq	a0,v0,d5c00f8c <_set_pmu_charge+0x40>
d5c00f58:	afbf0010 	sw	ra,16(sp)
d5c00f5c:	14800008 	bnez	a0,d5c00f80 <_set_pmu_charge+0x34>
d5c00f60:	2402ffff 	li	v0,-1
d5c00f64:	0d7001cd 	jal	d5c00734 <charge_stop>
d5c00f68:	00000000 	nop
d5c00f6c:	3c06d5c0 	lui	a2,0xd5c0
d5c00f70:	3c07d5c0 	lui	a3,0xd5c0
d5c00f74:	acc021c4 	sw	zero,8644(a2)
d5c00f78:	ace021d4 	sw	zero,8660(a3)
d5c00f7c:	00001021 	move	v0,zero
d5c00f80:	8fbf0010 	lw	ra,16(sp)
d5c00f84:	03e00008 	jr	ra
d5c00f88:	27bd0018 	addiu	sp,sp,24
d5c00f8c:	3c05d5c0 	lui	a1,0xd5c0
d5c00f90:	aca421c4 	sw	a0,8644(a1)
d5c00f94:	3c03d5c0 	lui	v1,0xd5c0
d5c00f98:	24040003 	li	a0,3
d5c00f9c:	3c07d5c0 	lui	a3,0xd5c0
d5c00fa0:	00001021 	move	v0,zero
d5c00fa4:	ac642204 	sw	a0,8708(v1)
d5c00fa8:	1000fff5 	b	d5c00f80 <_set_pmu_charge+0x34>
d5c00fac:	ace021d4 	sw	zero,8660(a3)

d5c00fb0 <charge_ioctl_inner>:
d5c00fb0:	3c06efe7 	lui	a2,0xefe7
d5c00fb4:	34c2ffff 	ori	v0,a2,0xffff
d5c00fb8:	00821021 	addu	v0,a0,v0
d5c00fbc:	27bdffe0 	addiu	sp,sp,-32
d5c00fc0:	2c43000d 	sltiu	v1,v0,13
d5c00fc4:	afb10014 	sw	s1,20(sp)
d5c00fc8:	afb00010 	sw	s0,16(sp)
d5c00fcc:	afbf0018 	sw	ra,24(sp)
d5c00fd0:	00a08821 	move	s1,a1
d5c00fd4:	10600008 	beqz	v1,d5c00ff8 <charge_ioctl_inner+0x48>
d5c00fd8:	00008021 	move	s0,zero
d5c00fdc:	3c09d5c0 	lui	t1,0xd5c0
d5c00fe0:	00023880 	sll	a3,v0,0x2
d5c00fe4:	25281414 	addiu	t0,t1,5140
d5c00fe8:	00e82821 	addu	a1,a3,t0
d5c00fec:	8ca40000 	lw	a0,0(a1)
d5c00ff0:	00800008 	jr	a0
d5c00ff4:	00000000 	nop
d5c00ff8:	2410ffff 	li	s0,-1
d5c00ffc:	02001021 	move	v0,s0
d5c01000:	8fbf0018 	lw	ra,24(sp)
d5c01004:	8fb10014 	lw	s1,20(sp)
d5c01008:	8fb00010 	lw	s0,16(sp)
d5c0100c:	03e00008 	jr	ra
d5c01010:	27bd0020 	addiu	sp,sp,32
d5c01014:	3c0dd5c0 	lui	t5,0xd5c0
d5c01018:	1000fff8 	b	d5c00ffc <charge_ioctl_inner+0x4c>
d5c0101c:	adb121d0 	sw	s1,8656(t5)
d5c01020:	1220fff7 	beqz	s1,d5c01000 <charge_ioctl_inner+0x50>
d5c01024:	2402ffff 	li	v0,-1
d5c01028:	3c0cd5c0 	lui	t4,0xd5c0
d5c0102c:	0d7000fb 	jal	d5c003ec <get_bat_percentage_by_val>
d5c01030:	8d8421a4 	lw	a0,8612(t4)
d5c01034:	1000fff1 	b	d5c00ffc <charge_ioctl_inner+0x4c>
d5c01038:	ae220000 	sw	v0,0(s1)
d5c0103c:	12200005 	beqz	s1,d5c01054 <charge_ioctl_inner+0xa4>
d5c01040:	2402ffff 	li	v0,-1
d5c01044:	3c02d5c0 	lui	v0,0xd5c0
d5c01048:	8c4321c0 	lw	v1,8640(v0)
d5c0104c:	00001021 	move	v0,zero
d5c01050:	ae230000 	sw	v1,0(s1)
d5c01054:	1000ffe9 	b	d5c00ffc <charge_ioctl_inner+0x4c>
d5c01058:	00408021 	move	s0,v0
d5c0105c:	1220fffd 	beqz	s1,d5c01054 <charge_ioctl_inner+0xa4>
d5c01060:	2402ffff 	li	v0,-1
d5c01064:	3c19d5c0 	lui	t9,0xd5c0
d5c01068:	273820f4 	addiu	t8,t9,8436
d5c0106c:	8f0f0008 	lw	t7,8(t8)
d5c01070:	8f2e20f4 	lw	t6,8436(t9)
d5c01074:	8f0d0004 	lw	t5,4(t8)
d5c01078:	00001021 	move	v0,zero
d5c0107c:	ae2f0008 	sw	t7,8(s1)
d5c01080:	ae2e0000 	sw	t6,0(s1)
d5c01084:	ae2d0004 	sw	t5,4(s1)
d5c01088:	1000ffdc 	b	d5c00ffc <charge_ioctl_inner+0x4c>
d5c0108c:	00408021 	move	s0,v0
d5c01090:	1220fff0 	beqz	s1,d5c01054 <charge_ioctl_inner+0xa4>
d5c01094:	2402ffff 	li	v0,-1
d5c01098:	3c0cd5c0 	lui	t4,0xd5c0
d5c0109c:	259020f4 	addiu	s0,t4,8436
d5c010a0:	02202821 	move	a1,s1
d5c010a4:	02002021 	move	a0,s0
d5c010a8:	0d7004ce 	jal	d5c01338 <memcpy>
d5c010ac:	2406000c 	li	a2,12
d5c010b0:	8e0b0004 	lw	t3,4(s0)
d5c010b4:	3c0ad5c0 	lui	t2,0xd5c0
d5c010b8:	00001021 	move	v0,zero
d5c010bc:	1000fff2 	b	d5c01088 <charge_ioctl_inner+0xd8>
d5c010c0:	ad4b2204 	sw	t3,8708(t2)
d5c010c4:	1220ffce 	beqz	s1,d5c01000 <charge_ioctl_inner+0x50>
d5c010c8:	2402ffff 	li	v0,-1
d5c010cc:	0d70021d 	jal	d5c00874 <charge_get_lcd_backlight>
d5c010d0:	00000000 	nop
d5c010d4:	24050001 	li	a1,1
d5c010d8:	1045001d 	beq	v0,a1,d5c01150 <charge_ioctl_inner+0x1a0>
d5c010dc:	3c0bd5c0 	lui	t3,0xd5c0
d5c010e0:	8d6321a4 	lw	v1,8612(t3)
d5c010e4:	1000ffc5 	b	d5c00ffc <charge_ioctl_inner+0x4c>
d5c010e8:	ae230000 	sw	v1,0(s1)
d5c010ec:	1220ffc4 	beqz	s1,d5c01000 <charge_ioctl_inner+0x50>
d5c010f0:	2402ffff 	li	v0,-1
d5c010f4:	0d70021d 	jal	d5c00874 <charge_get_lcd_backlight>
d5c010f8:	00000000 	nop
d5c010fc:	24030001 	li	v1,1
d5c01100:	1043001b 	beq	v0,v1,d5c01170 <charge_ioctl_inner+0x1c0>
d5c01104:	3c04d5c0 	lui	a0,0xd5c0
d5c01108:	8c8321a8 	lw	v1,8616(a0)
d5c0110c:	1000ffbb 	b	d5c00ffc <charge_ioctl_inner+0x4c>
d5c01110:	ae230000 	sw	v1,0(s1)
d5c01114:	0d7003d3 	jal	d5c00f4c <_set_pmu_charge>
d5c01118:	00002021 	move	a0,zero
d5c0111c:	1000ffb7 	b	d5c00ffc <charge_ioctl_inner+0x4c>
d5c01120:	00408021 	move	s0,v0
d5c01124:	0d7003d3 	jal	d5c00f4c <_set_pmu_charge>
d5c01128:	24040001 	li	a0,1
d5c0112c:	1000ffb3 	b	d5c00ffc <charge_ioctl_inner+0x4c>
d5c01130:	00408021 	move	s0,v0
d5c01134:	1220ffc7 	beqz	s1,d5c01054 <charge_ioctl_inner+0xa4>
d5c01138:	2402ffff 	li	v0,-1
d5c0113c:	3c1fd5c0 	lui	ra,0xd5c0
d5c01140:	8fe321c4 	lw	v1,8644(ra)
d5c01144:	00001021 	move	v0,zero
d5c01148:	1000ffc2 	b	d5c01054 <charge_ioctl_inner+0xa4>
d5c0114c:	ae230000 	sw	v1,0(s1)
d5c01150:	3c07d5c0 	lui	a3,0xd5c0
d5c01154:	3c0ad5c0 	lui	t2,0xd5c0
d5c01158:	8ce221a4 	lw	v0,8612(a3)
d5c0115c:	8d4921d0 	lw	t1,8656(t2)
d5c01160:	00494021 	addu	t0,v0,t1
d5c01164:	25020002 	addiu	v0,t0,2
d5c01168:	1000ffa4 	b	d5c00ffc <charge_ioctl_inner+0x4c>
d5c0116c:	ae220000 	sw	v0,0(s1)
d5c01170:	3c06d5c0 	lui	a2,0xd5c0
d5c01174:	3c0ad5c0 	lui	t2,0xd5c0
d5c01178:	8cc221a8 	lw	v0,8616(a2)
d5c0117c:	8d4921d0 	lw	t1,8656(t2)
d5c01180:	00494021 	addu	t0,v0,t1
d5c01184:	1000fff8 	b	d5c01168 <charge_ioctl_inner+0x1b8>
d5c01188:	25020002 	addiu	v0,t0,2

d5c0118c <charge_open_inner>:
d5c0118c:	27bdffd0 	addiu	sp,sp,-48
d5c01190:	afb00020 	sw	s0,32(sp)
d5c01194:	3c10d5c0 	lui	s0,0xd5c0
d5c01198:	8e0221c8 	lw	v0,8648(s0)
d5c0119c:	3c04d5c0 	lui	a0,0xd5c0
d5c011a0:	afb10024 	sw	s1,36(sp)
d5c011a4:	afbf002c 	sw	ra,44(sp)
d5c011a8:	afb20028 	sw	s2,40(sp)
d5c011ac:	24841694 	addiu	a0,a0,5780
d5c011b0:	3c11d5c0 	lui	s1,0xd5c0
d5c011b4:	24430001 	addiu	v1,v0,1
d5c011b8:	18400009 	blez	v0,d5c011e0 <charge_open_inner+0x54>
d5c011bc:	00002821 	move	a1,zero
d5c011c0:	ae0321c8 	sw	v1,8648(s0)
d5c011c4:	8fbf002c 	lw	ra,44(sp)
d5c011c8:	8fb20028 	lw	s2,40(sp)
d5c011cc:	8fb10024 	lw	s1,36(sp)
d5c011d0:	8fb00020 	lw	s0,32(sp)
d5c011d4:	00a01021 	move	v0,a1
d5c011d8:	03e00008 	jr	ra
d5c011dc:	27bd0030 	addiu	sp,sp,48
d5c011e0:	0d7004dd 	jal	d5c01374 <kernel_sym>
d5c011e4:	00000000 	nop
d5c011e8:	3c03d5c0 	lui	v1,0xd5c0
d5c011ec:	24722208 	addiu	s2,v1,8712
d5c011f0:	3c05d5c0 	lui	a1,0xd5c0
d5c011f4:	3c07d5c0 	lui	a3,0xd5c0
d5c011f8:	02402021 	move	a0,s2
d5c011fc:	24a51684 	addiu	a1,a1,5764
d5c01200:	24e71448 	addiu	a3,a3,5192
d5c01204:	240602ce 	li	a2,718
d5c01208:	10400020 	beqz	v0,d5c0128c <charge_open_inner+0x100>
d5c0120c:	ae222220 	sw	v0,8736(s1)
d5c01210:	0d7004e0 	jal	d5c01380 <init_timer>
d5c01214:	00000000 	nop
d5c01218:	8e2c2220 	lw	t4,8736(s1)
d5c0121c:	3c0ad5c0 	lui	t2,0xd5c0
d5c01220:	8d8b0000 	lw	t3,0(t4)
d5c01224:	25490ad8 	addiu	t1,t2,2776
d5c01228:	02402021 	move	a0,s2
d5c0122c:	25650032 	addiu	a1,t3,50
d5c01230:	0d7004e3 	jal	d5c0138c <mod_timer>
d5c01234:	ae49000c 	sw	t1,12(s2)
d5c01238:	3c06d5c0 	lui	a2,0xd5c0
d5c0123c:	24c5169c 	addiu	a1,a2,5788
d5c01240:	2404001a 	li	a0,26
d5c01244:	0d7004e9 	jal	d5c013a4 <get_gpio>
d5c01248:	27a60010 	addiu	a2,sp,16
d5c0124c:	14400009 	bnez	v0,d5c01274 <charge_open_inner+0xe8>
d5c01250:	83b10014 	lb	s1,20(sp)
d5c01254:	83ae0016 	lb	t6,22(sp)
d5c01258:	8fb80010 	lw	t8,16(sp)
d5c0125c:	3c12d5c0 	lui	s2,0xd5c0
d5c01260:	3c0fd5c0 	lui	t7,0xd5c0
d5c01264:	3c0dd5c0 	lui	t5,0xd5c0
d5c01268:	ae5821cc 	sw	t8,8652(s2)
d5c0126c:	adf120f0 	sw	s1,8432(t7)
d5c01270:	adae20ec 	sw	t6,8428(t5)
d5c01274:	0d700073 	jal	d5c001cc <charge_adapter_monitor_init>
d5c01278:	00000000 	nop
d5c0127c:	8e1921c8 	lw	t9,8648(s0)
d5c01280:	00002821 	move	a1,zero
d5c01284:	1000ffce 	b	d5c011c0 <charge_open_inner+0x34>
d5c01288:	27230001 	addiu	v1,t9,1
d5c0128c:	3c08d5c0 	lui	t0,0xd5c0
d5c01290:	0d7004cb 	jal	d5c0132c <printf>
d5c01294:	250416a8 	addiu	a0,t0,5800
d5c01298:	1000ffca 	b	d5c011c4 <charge_open_inner+0x38>
d5c0129c:	2405ffff 	li	a1,-1

d5c012a0 <charge_release_inner>:
d5c012a0:	3c08d5c0 	lui	t0,0xd5c0
d5c012a4:	8d0221c8 	lw	v0,8648(t0)
d5c012a8:	27bdffe8 	addiu	sp,sp,-24
d5c012ac:	3c04d5c0 	lui	a0,0xd5c0
d5c012b0:	3c05d5c0 	lui	a1,0xd5c0
d5c012b4:	3c07d5c0 	lui	a3,0xd5c0
d5c012b8:	afbf0010 	sw	ra,16(sp)
d5c012bc:	248416e0 	addiu	a0,a0,5856
d5c012c0:	24a51684 	addiu	a1,a1,5764
d5c012c4:	24e7145c 	addiu	a3,a3,5212
d5c012c8:	240602ea 	li	a2,746
d5c012cc:	10400011 	beqz	v0,d5c01314 <charge_release_inner+0x74>
d5c012d0:	2443ffff 	addiu	v1,v0,-1
d5c012d4:	3c06d5c0 	lui	a2,0xd5c0
d5c012d8:	24c42208 	addiu	a0,a2,8712
d5c012dc:	ad0321c8 	sw	v1,8648(t0)
d5c012e0:	18600004 	blez	v1,d5c012f4 <charge_release_inner+0x54>
d5c012e4:	00001021 	move	v0,zero
d5c012e8:	8fbf0010 	lw	ra,16(sp)
d5c012ec:	03e00008 	jr	ra
d5c012f0:	27bd0018 	addiu	sp,sp,24
d5c012f4:	0d7004e6 	jal	d5c01398 <del_timer_sync>
d5c012f8:	00000000 	nop
d5c012fc:	0d7000d1 	jal	d5c00344 <charge_adapter_monitor_exit>
d5c01300:	00000000 	nop
d5c01304:	8fbf0010 	lw	ra,16(sp)
d5c01308:	00001021 	move	v0,zero
d5c0130c:	03e00008 	jr	ra
d5c01310:	27bd0018 	addiu	sp,sp,24
d5c01314:	0d7004cb 	jal	d5c0132c <printf>
d5c01318:	00000000 	nop
d5c0131c:	8fbf0010 	lw	ra,16(sp)
d5c01320:	2402ffff 	li	v0,-1
d5c01324:	03e00008 	jr	ra
d5c01328:	27bd0018 	addiu	sp,sp,24

d5c0132c <printf>:
d5c0132c:	3c030001 	lui	v1,0x1
d5c01330:	34630032 	ori	v1,v1,0x32
d5c01334:	0000000c 	syscall	# syscall 0x00010032 printf

d5c01338 <memcpy>:
d5c01338:	3c030002 	lui	v1,0x2
d5c0133c:	34630002 	ori	v1,v1,0x2
d5c01340:	0000000c 	syscall	# syscall 0x00020002 memcpy

d5c01344 <register_chrdev>:
d5c01344:	3c030002 	lui	v1,0x2
d5c01348:	34630025 	ori	v1,v1,0x25
d5c0134c:	0000000c 	syscall	# syscall 0x00020025 register_chrdev

d5c01350 <unregister_chrdev>:
d5c01350:	3c030002 	lui	v1,0x2
d5c01354:	34630026 	ori	v1,v1,0x26
d5c01358:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev

d5c0135c <driver_register>:
d5c0135c:	3c030002 	lui	v1,0x2
d5c01360:	34630032 	ori	v1,v1,0x32
d5c01364:	0000000c 	syscall	# syscall 0x00020032 driver_register

d5c01368 <driver_unregister>:
d5c01368:	3c030002 	lui	v1,0x2
d5c0136c:	34630033 	ori	v1,v1,0x33
d5c01370:	0000000c 	syscall	# syscall 0x00020033 driver_unregister

d5c01374 <kernel_sym>:
d5c01374:	3c030002 	lui	v1,0x2
d5c01378:	3463003e 	ori	v1,v1,0x3e
d5c0137c:	0000000c 	syscall	# syscall 0x0002003e kernel_sym

d5c01380 <init_timer>:
d5c01380:	3c030002 	lui	v1,0x2
d5c01384:	3463003f 	ori	v1,v1,0x3f
d5c01388:	0000000c 	syscall	# syscall 0x0002003f init_timer

d5c0138c <mod_timer>:
d5c0138c:	3c030002 	lui	v1,0x2
d5c01390:	34630041 	ori	v1,v1,0x41
d5c01394:	0000000c 	syscall	# syscall 0x00020041 mod_timer

d5c01398 <del_timer_sync>:
d5c01398:	3c030002 	lui	v1,0x2
d5c0139c:	34630043 	ori	v1,v1,0x43
d5c013a0:	0000000c 	syscall	# syscall 0x00020043 del_timer_sync

d5c013a4 <get_gpio>:
d5c013a4:	3c03001a 	lui	v1,0x1a
d5c013a8:	34630009 	ori	v1,v1,0x9
d5c013ac:	0000000c 	syscall	# syscall 0x001a0009 get_gpio

d5c013b0 <__func__.0>:
d5c013b0:	72616863 615f6567 74706164 6d5f7265     charge_adapter_m
d5c013c0:	74696e6f 695f726f 0074696e              onitor_init.

d5c013cc <__func__.0>:
d5c013cc:	72616863 6d5f6567 6c75646f 6e695f65     charge_module_in
d5c013dc:	00007469                                it..

d5c013e0 <__func__.0>:
d5c013e0:	72616863 675f6567 6c5f7465 625f6463     charge_get_lcd_b
d5c013f0:	6c6b6361 74686769 00000000              acklight....

d5c013fc <__func__.2>:
d5c013fc:	6168635f 5f656772 74617473 616d5f65     _charge_state_ma
d5c0140c:	6e696863 00000065 d5c01124 d5c01114     chine...$.......
d5c0141c:	d5c01090 d5c0105c d5c00ff8 d5c010ec     ....\...........
d5c0142c:	d5c010c4 d5c00ff8 d5c00ff8 d5c01134     ............4...
d5c0143c:	d5c0103c d5c01020 d5c01014              <... .......

d5c01448 <__func__.1>:
d5c01448:	72616863 6f5f6567 5f6e6570 656e6e69     charge_open_inne
d5c01458:	00000072                                r...

d5c0145c <__func__.0>:
d5c0145c:	72616863 725f6567 61656c65 695f6573     charge_release_i
d5c0146c:	72656e6e 00000000 50414441 5f524554     nner....ADAPTER_
d5c0147c:	00004443 6e72656b 6f666e69 7475705f     CD..kerninfo_put
d5c0148c:	67736d5f 00000000 5f746567 5f627375     _msg....get_usb_
d5c0149c:	74726f70 646f6d5f 00000065 4f525245     port_mode...ERRO
d5c014ac:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d5c014bc:	2d2d7325 656b202d 6c656e72 6d79735f     %s--- kernel_sym
d5c014cc:	656b3a20 6e696e72 705f6f66 6d5f7475      :kerninfo_put_m
d5c014dc:	202c6773 5f746567 5f627375 74726f70     sg, get_usb_port
d5c014ec:	646f6d5f 65202e65 000a7272 72616863     _mode. err..char
d5c014fc:	615f6567 74706164 6d5f7265 74696e6f     ge_adapter_monit
d5c0150c:	632e726f 00000000 72616863 00006567     or.c....charge..
d5c0151c:	72616863 645f6567 632e7672 00000000     charge_drv.c....
d5c0152c:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d5c0153c:	2c64252c 2d2d7325 6163202d 2074276e     ,%d,%s--- can't 
d5c0154c:	69676572 72657473 69726420 20726576     register driver 
d5c0155c:	000a7325 4f525245 72652852 3d6f6e72     %s..ERROR(errno=
d5c0156c:	73252d29 2c64252c 2d2d7325 333c202d     )-%s,%d,%s--- <3
d5c0157c:	6168633e 3a656772 616e7520 20656c62     >charge: unable 
d5c0158c:	67206f74 6d207465 726f6a61 0a642520     to get major %d.
d5c0159c:	0000000a 5f64636c 74636f69 6e695f6c     ....lcd_ioctl_in
d5c015ac:	0072656e 72616863 685f6567 00632e77     ner.charge_hw.c.
d5c015bc:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d5c015cc:	2c64252c 2d2d7325 5f70202d 5f64636c     ,%d,%s--- p_lcd_
d5c015dc:	74636f69 4944286c 45475053 434c5f54     ioctl(DISPGET_LC
d5c015ec:	41425f44 494c4b43 29544847 72726520     D_BACKLIGHT) err
d5c015fc:	0a64253a 00000000 4f525245 72652852     :%d.....ERROR(er
d5c0160c:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d5c0161c:	656b202d 6c656e72 6d79735f 64636c28     - kernel_sym(lcd
d5c0162c:	636f695f 695f6c74 72656e6e 72652029     _ioctl_inner) er
d5c0163c:	64253a72 0000000a 4f525245 72652852     r:%d....ERROR(er
d5c0164c:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d5c0165c:	6863202d 65677261 6174735f 3a737574     - charge_status:
d5c0166c:	69206425 65642073 6c756166 74732074     %d is default st
d5c0167c:	0a657461 00000000 72616863 695f6567     ate.....charge_i
d5c0168c:	72656e6e 0000632e 6666696a 00736569     nner.c..jiffies.
d5c0169c:	5f44454c 52414843 00004547 4f525245     LED_CHARGE..ERRO
d5c016ac:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d5c016bc:	2d2d7325 656b202d 6c656e72 6d79735f     %s--- kernel_sym
d5c016cc:	6a5f6720 69666669 69207365 554e2073      g_jiffies is NU
d5c016dc:	000a4c4c 4f525245 72652852 3d6f6e72     LL..ERROR(errno=
d5c016ec:	73252d29 2c64252c 2d2d7325 6f6d202d     )-%s,%d,%s--- mo
d5c016fc:	656c7564 65706f5f 6f635f6e 20746e75     dule_open_count 
d5c0170c:	20736168 7a206562 2c6f7265 6f6c6320     has be zero, clo
d5c0171c:	29286573 726f6d20 68742065 6f206e61     se() more than o
d5c0172c:	286e6570                                 pen()..
