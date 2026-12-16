# libc_sys.ko
# sha256 1acebd6a067c54ba05081477ce8956450b9278cb069cb300820254e61a83df9d
# architecture: mips:isa32r2, flags 0x00000002:
# EXEC_P
# start address 0xc3c0da74
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         0000da73  c3c00000  c3c00000  00000080  2**5
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .init         00000068  c3c0da74  c3c0da74  0000daf4  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000044  c3c0dadc  c3c0dadc  0000db5c  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 __ksymtab_strings 0000001c  c3c0db20  c3c0db20  0000dba0  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   4 __ksymtab     00000008  c3c0db3c  c3c0db3c  0000dbbc  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   5 .data         0000004c  c3c0e000  c3c0e000  0000dbc4  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .ctors        00000008  c3c0e04c  c3c0e04c  0000dc10  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   7 .dtors        00000008  c3c0e054  c3c0e054  0000dc18  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   8 .gnu.linkonce.this_module 0000008c  c3c0e05c  c3c0e05c  0000dc20  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   9 .bss          00000218  c3c0e0e8  c3c0e0e8  0000dcac  2**2
#                   ALLOC
#  10 .reginfo      00000018  00000000  00000000  0000dcac  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#  11 .mdebug.abi32 00000000  00000000  00000000  0000dcc4  2**0
#                   CONTENTS, READONLY



Disassembly of section .text:

c3c00000 <.text>:
c3c00000:	27bdffd8 	addiu	sp,sp,-40
c3c00004:	8faa0038 	lw	t2,56(sp)
c3c00008:	8fa80040 	lw	t0,64(sp)
c3c0000c:	8fa90044 	lw	t1,68(sp)
c3c00010:	afb00020 	sw	s0,32(sp)
c3c00014:	afbf0024 	sw	ra,36(sp)
c3c00018:	afaa0010 	sw	t2,16(sp)
c3c0001c:	afa80018 	sw	t0,24(sp)
c3c00020:	0cf0305b 	jal	0xc3c0c16c <stub_sys_mmap>
c3c00024:	afa9001c 	sw	t1,28(sp)
c3c00028:	2c43b1e1 	sltiu	v1,v0,-19999
c3c0002c:	00408021 	move	s0,v0
c3c00030:	38620001 	xori	v0,v1,0x1
c3c00034:	14400006 	bnez	v0,0xc3c00050
c3c00038:	02001821 	move	v1,s0
c3c0003c:	8fbf0024 	lw	ra,36(sp)
c3c00040:	8fb00020 	lw	s0,32(sp)
c3c00044:	00601021 	move	v0,v1
c3c00048:	03e00008 	jr	ra
c3c0004c:	27bd0028 	addiu	sp,sp,40
c3c00050:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00054:	00000000 	nop
c3c00058:	00102023 	negu	a0,s0
c3c0005c:	2403ffff 	li	v1,-1
c3c00060:	8fbf0024 	lw	ra,36(sp)
c3c00064:	8fb00020 	lw	s0,32(sp)
c3c00068:	ac440000 	sw	a0,0(v0)
c3c0006c:	27bd0028 	addiu	sp,sp,40
c3c00070:	03e00008 	jr	ra
c3c00074:	00601021 	move	v0,v1

c3c00078 <msync>:
c3c00078:	27bdffe8 	addiu	sp,sp,-24
c3c0007c:	afb00010 	sw	s0,16(sp)
c3c00080:	afbf0014 	sw	ra,20(sp)
c3c00084:	0cf03061 	jal	0xc3c0c184 <stub_sys_msync>
c3c00088:	00000000 	nop
c3c0008c:	2c43b1e1 	sltiu	v1,v0,-19999
c3c00090:	00408021 	move	s0,v0
c3c00094:	38620001 	xori	v0,v1,0x1
c3c00098:	14400006 	bnez	v0,0xc3c000b4
c3c0009c:	02001821 	move	v1,s0
c3c000a0:	8fbf0014 	lw	ra,20(sp)
c3c000a4:	8fb00010 	lw	s0,16(sp)
c3c000a8:	00601021 	move	v0,v1
c3c000ac:	03e00008 	jr	ra
c3c000b0:	27bd0018 	addiu	sp,sp,24
c3c000b4:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c000b8:	00000000 	nop
c3c000bc:	00102023 	negu	a0,s0
c3c000c0:	2403ffff 	li	v1,-1
c3c000c4:	1000fff6 	b	0xc3c000a0
c3c000c8:	ac440000 	sw	a0,0(v0)

c3c000cc <munmap>:
c3c000cc:	27bdffe8 	addiu	sp,sp,-24
c3c000d0:	afb00010 	sw	s0,16(sp)
c3c000d4:	afbf0014 	sw	ra,20(sp)
c3c000d8:	0cf0305e 	jal	0xc3c0c178 <stub_sys_munmap>
c3c000dc:	00000000 	nop
c3c000e0:	2c43b1e1 	sltiu	v1,v0,-19999
c3c000e4:	00408021 	move	s0,v0
c3c000e8:	38620001 	xori	v0,v1,0x1
c3c000ec:	14400006 	bnez	v0,0xc3c00108
c3c000f0:	02001821 	move	v1,s0
c3c000f4:	8fbf0014 	lw	ra,20(sp)
c3c000f8:	8fb00010 	lw	s0,16(sp)
c3c000fc:	00601021 	move	v0,v1
c3c00100:	03e00008 	jr	ra
c3c00104:	27bd0018 	addiu	sp,sp,24
c3c00108:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0010c:	00000000 	nop
c3c00110:	00102023 	negu	a0,s0
c3c00114:	2403ffff 	li	v1,-1
c3c00118:	1000fff6 	b	0xc3c000f4
c3c0011c:	ac440000 	sw	a0,0(v0)

c3c00120 <shm_open>:
c3c00120:	27bdffe8 	addiu	sp,sp,-24
c3c00124:	afb00010 	sw	s0,16(sp)
c3c00128:	afbf0014 	sw	ra,20(sp)
c3c0012c:	0cf0306a 	jal	0xc3c0c1a8 <stub_sys_shm_open>
c3c00130:	00000000 	nop
c3c00134:	2c43b1e1 	sltiu	v1,v0,-19999
c3c00138:	00408021 	move	s0,v0
c3c0013c:	38620001 	xori	v0,v1,0x1
c3c00140:	14400006 	bnez	v0,0xc3c0015c
c3c00144:	02001821 	move	v1,s0
c3c00148:	8fbf0014 	lw	ra,20(sp)
c3c0014c:	8fb00010 	lw	s0,16(sp)
c3c00150:	00601021 	move	v0,v1
c3c00154:	03e00008 	jr	ra
c3c00158:	27bd0018 	addiu	sp,sp,24
c3c0015c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00160:	00000000 	nop
c3c00164:	00102023 	negu	a0,s0
c3c00168:	2403ffff 	li	v1,-1
c3c0016c:	1000fff6 	b	0xc3c00148
c3c00170:	ac440000 	sw	a0,0(v0)

c3c00174 <shm_unlink>:
c3c00174:	27bdffe8 	addiu	sp,sp,-24
c3c00178:	afb00010 	sw	s0,16(sp)
c3c0017c:	afbf0014 	sw	ra,20(sp)
c3c00180:	0cf0306d 	jal	0xc3c0c1b4 <stub_sys_shm_unlink>
c3c00184:	00000000 	nop
c3c00188:	2c43b1e1 	sltiu	v1,v0,-19999
c3c0018c:	00408021 	move	s0,v0
c3c00190:	38620001 	xori	v0,v1,0x1
c3c00194:	14400006 	bnez	v0,0xc3c001b0
c3c00198:	02001821 	move	v1,s0
c3c0019c:	8fbf0014 	lw	ra,20(sp)
c3c001a0:	8fb00010 	lw	s0,16(sp)
c3c001a4:	00601021 	move	v0,v1
c3c001a8:	03e00008 	jr	ra
c3c001ac:	27bd0018 	addiu	sp,sp,24
c3c001b0:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c001b4:	00000000 	nop
c3c001b8:	00102023 	negu	a0,s0
c3c001bc:	2403ffff 	li	v1,-1
c3c001c0:	1000fff6 	b	0xc3c0019c
c3c001c4:	ac440000 	sw	a0,0(v0)

c3c001c8 <mq_close>:
c3c001c8:	27bdffd8 	addiu	sp,sp,-40
c3c001cc:	afb00018 	sw	s0,24(sp)
c3c001d0:	00808021 	move	s0,a0
c3c001d4:	afbf0020 	sw	ra,32(sp)
c3c001d8:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c001dc:	afb1001c 	sw	s1,28(sp)
c3c001e0:	00102827 	nor	a1,zero,s0
c3c001e4:	0005182b 	sltu	v1,zero,a1
c3c001e8:	0010202b 	sltu	a0,zero,s0
c3c001ec:	00831024 	and	v0,a0,v1
c3c001f0:	10400004 	beqz	v0,0xc3c00204
c3c001f4:	00000000 	nop
c3c001f8:	8e040000 	lw	a0,0(s0)
c3c001fc:	14800018 	bnez	a0,0xc3c00260
c3c00200:	3c06c3c1 	lui	a2,0xc3c1
c3c00204:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00208:	00000000 	nop
c3c0020c:	24060009 	li	a2,9
c3c00210:	0cf03085 	jal	0xc3c0c214
c3c00214:	ac460000 	sw	a2,0(v0)
c3c00218:	3c03c3c1 	lui	v1,0xc3c1
c3c0021c:	3c05c3c1 	lui	a1,0xc3c1
c3c00220:	00408021 	move	s0,v0
c3c00224:	24a4d1fc 	addiu	a0,a1,-11780
c3c00228:	2406006f 	li	a2,111
c3c0022c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c00230:	2465c2ec 	addiu	a1,v1,-15636
c3c00234:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c00238:	02002021 	move	a0,s0
c3c0023c:	2410ffff 	li	s0,-1
c3c00240:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c00244:	00000000 	nop
c3c00248:	02001021 	move	v0,s0
c3c0024c:	8fbf0020 	lw	ra,32(sp)
c3c00250:	8fb1001c 	lw	s1,28(sp)
c3c00254:	8fb00018 	lw	s0,24(sp)
c3c00258:	03e00008 	jr	ra
c3c0025c:	27bd0028 	addiu	sp,sp,40
c3c00260:	24c5d1f8 	addiu	a1,a2,-11784
c3c00264:	0cf02e95 	jal	0xc3c0ba54
c3c00268:	24060002 	li	a2,2
c3c0026c:	1440ffe5 	bnez	v0,0xc3c00204
c3c00270:	00000000 	nop
c3c00274:	8e080000 	lw	t0,0(s0)
c3c00278:	8d0a0004 	lw	t2,4(t0)
c3c0027c:	8d040024 	lw	a0,36(t0)
c3c00280:	2549ffff 	addiu	t1,t2,-1
c3c00284:	0cf01ac9 	jal	0xc3c06b24
c3c00288:	ad090004 	sw	t1,4(t0)
c3c0028c:	8e040000 	lw	a0,0(s0)
c3c00290:	8c870004 	lw	a3,4(a0)
c3c00294:	54e00025 	bnezl	a3,0xc3c0032c
c3c00298:	3c04c3c0 	lui	a0,0xc3c0
c3c0029c:	8c8b0020 	lw	t3,32(a0)
c3c002a0:	51600022 	beqzl	t3,0xc3c0032c
c3c002a4:	3c04c3c0 	lui	a0,0xc3c0
c3c002a8:	00002821 	move	a1,zero
c3c002ac:	0cf02fc8 	jal	0xc3c0bf20
c3c002b0:	24060002 	li	a2,2
c3c002b4:	8e030000 	lw	v1,0(s0)
c3c002b8:	8c6c0010 	lw	t4,16(v1)
c3c002bc:	1980000c 	blez	t4,0xc3c002f0
c3c002c0:	00008821 	move	s1,zero
c3c002c4:	8c790008 	lw	t9,8(v1)
c3c002c8:	0011c0c0 	sll	t8,s1,0x3
c3c002cc:	03197821 	addu	t7,t8,t9
c3c002d0:	8de40004 	lw	a0,4(t7)
c3c002d4:	0cf00999 	jal	0xc3c02664
c3c002d8:	26310001 	addiu	s1,s1,1
c3c002dc:	8e030000 	lw	v1,0(s0)
c3c002e0:	8c6e0010 	lw	t6,16(v1)
c3c002e4:	022e682a 	slt	t5,s1,t6
c3c002e8:	55a0fff7 	bnezl	t5,0xc3c002c8
c3c002ec:	8c790008 	lw	t9,8(v1)
c3c002f0:	0cf00999 	jal	0xc3c02664
c3c002f4:	8c640008 	lw	a0,8(v1)
c3c002f8:	8e020000 	lw	v0,0(s0)
c3c002fc:	8c45001c 	lw	a1,28(v0)
c3c00300:	0cf01a87 	jal	0xc3c06a1c
c3c00304:	8c440024 	lw	a0,36(v0)
c3c00308:	8e1f0000 	lw	ra,0(s0)
c3c0030c:	24050001 	li	a1,1
c3c00310:	8fe4001c 	lw	a0,28(ra)
c3c00314:	0cf0301f 	jal	0xc3c0c07c <stub_OSQDel>
c3c00318:	27a60010 	addiu	a2,sp,16
c3c0031c:	8e110000 	lw	s1,0(s0)
c3c00320:	0cf019fe 	jal	0xc3c067f8
c3c00324:	8e240020 	lw	a0,32(s1)
c3c00328:	3c04c3c0 	lui	a0,0xc3c0
c3c0032c:	02002821 	move	a1,s0
c3c00330:	248401c8 	addiu	a0,a0,456
c3c00334:	0cf025cd 	jal	0xc3c09734 <_get_out_process_cleanup>
c3c00338:	ae000000 	sw	zero,0(s0)
c3c0033c:	0cf00999 	jal	0xc3c02664
c3c00340:	02002021 	move	a0,s0
c3c00344:	1000ffbe 	b	0xc3c00240
c3c00348:	00008021 	move	s0,zero

c3c0034c <mq_getattr>:
c3c0034c:	27bdffe0 	addiu	sp,sp,-32
c3c00350:	afb00010 	sw	s0,16(sp)
c3c00354:	00808021 	move	s0,a0
c3c00358:	afbf001c 	sw	ra,28(sp)
c3c0035c:	afb20018 	sw	s2,24(sp)
c3c00360:	afb10014 	sw	s1,20(sp)
c3c00364:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c00368:	00a08821 	move	s1,a1
c3c0036c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00370:	2412ffff 	li	s2,-1
c3c00374:	00103027 	nor	a2,zero,s0
c3c00378:	0006182b 	sltu	v1,zero,a2
c3c0037c:	0010282b 	sltu	a1,zero,s0
c3c00380:	00a32024 	and	a0,a1,v1
c3c00384:	10800007 	beqz	a0,0xc3c003a4
c3c00388:	ac400000 	sw	zero,0(v0)
c3c0038c:	8e020000 	lw	v0,0(s0)
c3c00390:	3c07c3c1 	lui	a3,0xc3c1
c3c00394:	24e5d1f8 	addiu	a1,a3,-11784
c3c00398:	24060002 	li	a2,2
c3c0039c:	14400017 	bnez	v0,0xc3c003fc
c3c003a0:	00402021 	move	a0,v0
c3c003a4:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c003a8:	3c11c3c1 	lui	s1,0xc3c1
c3c003ac:	24180009 	li	t8,9
c3c003b0:	0cf03085 	jal	0xc3c0c214
c3c003b4:	ac580000 	sw	t8,0(v0)
c3c003b8:	3c0fc3c1 	lui	t7,0xc3c1
c3c003bc:	00408021 	move	s0,v0
c3c003c0:	2624d1fc 	addiu	a0,s1,-11780
c3c003c4:	25e5c2f8 	addiu	a1,t7,-15624
c3c003c8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c003cc:	2406005b 	li	a2,91
c3c003d0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c003d4:	02002021 	move	a0,s0
c3c003d8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c003dc:	00000000 	nop
c3c003e0:	02401021 	move	v0,s2
c3c003e4:	8fbf001c 	lw	ra,28(sp)
c3c003e8:	8fb20018 	lw	s2,24(sp)
c3c003ec:	8fb10014 	lw	s1,20(sp)
c3c003f0:	8fb00010 	lw	s0,16(sp)
c3c003f4:	03e00008 	jr	ra
c3c003f8:	27bd0020 	addiu	sp,sp,32
c3c003fc:	0cf02e95 	jal	0xc3c0ba54
c3c00400:	00000000 	nop
c3c00404:	1440ffe7 	bnez	v0,0xc3c003a4
c3c00408:	00000000 	nop
c3c0040c:	8e0d0000 	lw	t5,0(s0)
c3c00410:	8e080004 	lw	t0,4(s0)
c3c00414:	8dae001c 	lw	t6,28(t5)
c3c00418:	8daa0010 	lw	t2,16(t5)
c3c0041c:	8dcc0004 	lw	t4,4(t6)
c3c00420:	8da90014 	lw	t1,20(t5)
c3c00424:	958b0016 	lhu	t3,22(t4)
c3c00428:	00009021 	move	s2,zero
c3c0042c:	ae2b000c 	sw	t3,12(s1)
c3c00430:	ae2a0004 	sw	t2,4(s1)
c3c00434:	ae290008 	sw	t1,8(s1)
c3c00438:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0043c:	ae280000 	sw	t0,0(s1)
c3c00440:	02401021 	move	v0,s2
c3c00444:	8fbf001c 	lw	ra,28(sp)
c3c00448:	8fb20018 	lw	s2,24(sp)
c3c0044c:	8fb10014 	lw	s1,20(sp)
c3c00450:	8fb00010 	lw	s0,16(sp)
c3c00454:	03e00008 	jr	ra
c3c00458:	27bd0020 	addiu	sp,sp,32

c3c0045c <mq_open>:
c3c0045c:	27bdffc0 	addiu	sp,sp,-64
c3c00460:	afb10024 	sw	s1,36(sp)
c3c00464:	afbf0038 	sw	ra,56(sp)
c3c00468:	afb50034 	sw	s5,52(sp)
c3c0046c:	afb40030 	sw	s4,48(sp)
c3c00470:	afb3002c 	sw	s3,44(sp)
c3c00474:	afb20028 	sw	s2,40(sp)
c3c00478:	afb00020 	sw	s0,32(sp)
c3c0047c:	afa60048 	sw	a2,72(sp)
c3c00480:	afa7004c 	sw	a3,76(sp)
c3c00484:	afa50044 	sw	a1,68(sp)
c3c00488:	0cf02f13 	jal	0xc3c0bc4c
c3c0048c:	00808821 	move	s1,a0
c3c00490:	2c420401 	sltiu	v0,v0,1025
c3c00494:	104000c1 	beqz	v0,0xc3c0079c
c3c00498:	00000000 	nop
c3c0049c:	0cf00988 	jal	0xc3c02620
c3c004a0:	24040008 	li	a0,8
c3c004a4:	104000ce 	beqz	v0,0xc3c007e0
c3c004a8:	00409021 	move	s2,v0
c3c004ac:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c004b0:	00000000 	nop
c3c004b4:	8faa0044 	lw	t2,68(sp)
c3c004b8:	31490200 	andi	t1,t2,0x200
c3c004bc:	1120001c 	beqz	t1,0xc3c00530
c3c004c0:	00000000 	nop
c3c004c4:	0cf0194d 	jal	0xc3c06534
c3c004c8:	02202021 	move	a0,s1
c3c004cc:	10400064 	beqz	v0,0xc3c00660
c3c004d0:	00408021 	move	s0,v0
c3c004d4:	8fa50044 	lw	a1,68(sp)
c3c004d8:	30b50800 	andi	s5,a1,0x800
c3c004dc:	52a00030 	beqzl	s5,0xc3c005a0
c3c004e0:	8c440060 	lw	a0,96(v0)
c3c004e4:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c004e8:	00000000 	nop
c3c004ec:	24030011 	li	v1,17
c3c004f0:	ac430000 	sw	v1,0(v0)
c3c004f4:	0cf00999 	jal	0xc3c02664
c3c004f8:	02402021 	move	a0,s2
c3c004fc:	2412ffff 	li	s2,-1
c3c00500:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c00504:	00000000 	nop
c3c00508:	02401021 	move	v0,s2
c3c0050c:	8fbf0038 	lw	ra,56(sp)
c3c00510:	8fb50034 	lw	s5,52(sp)
c3c00514:	8fb40030 	lw	s4,48(sp)
c3c00518:	8fb3002c 	lw	s3,44(sp)
c3c0051c:	8fb20028 	lw	s2,40(sp)
c3c00520:	8fb10024 	lw	s1,36(sp)
c3c00524:	8fb00020 	lw	s0,32(sp)
c3c00528:	03e00008 	jr	ra
c3c0052c:	27bd0040 	addiu	sp,sp,64
c3c00530:	0cf0194d 	jal	0xc3c06534
c3c00534:	02202021 	move	a0,s1
c3c00538:	10400040 	beqz	v0,0xc3c0063c
c3c0053c:	00408021 	move	s0,v0
c3c00540:	3c06c3c1 	lui	a2,0xc3c1
c3c00544:	8c440060 	lw	a0,96(v0)
c3c00548:	24c5d1f8 	addiu	a1,a2,-11784
c3c0054c:	0cf02e95 	jal	0xc3c0ba54
c3c00550:	24060002 	li	a2,2
c3c00554:	14400028 	bnez	v0,0xc3c005f8
c3c00558:	00000000 	nop
c3c0055c:	02002021 	move	a0,s0
c3c00560:	0cf01aa1 	jal	0xc3c06a84
c3c00564:	8e100060 	lw	s0,96(s0)
c3c00568:	1200ffe2 	beqz	s0,0xc3c004f4
c3c0056c:	8fad0044 	lw	t5,68(sp)
c3c00570:	ae500000 	sw	s0,0(s2)
c3c00574:	31b14003 	andi	s1,t5,0x4003
c3c00578:	ae510004 	sw	s1,4(s2)
c3c0057c:	8e0c0004 	lw	t4,4(s0)
c3c00580:	02402821 	move	a1,s2
c3c00584:	258b0001 	addiu	t3,t4,1
c3c00588:	ae0b0004 	sw	t3,4(s0)
c3c0058c:	3c10c3c0 	lui	s0,0xc3c0
c3c00590:	0cf0266e 	jal	0xc3c099b8 <_put_to_process_cleanup>
c3c00594:	260401c8 	addiu	a0,s0,456
c3c00598:	1000ffd9 	b	0xc3c00500
c3c0059c:	00000000 	nop
c3c005a0:	3c02c3c1 	lui	v0,0xc3c1
c3c005a4:	2445d1f8 	addiu	a1,v0,-11784
c3c005a8:	0cf02e95 	jal	0xc3c0ba54
c3c005ac:	24060002 	li	a2,2
c3c005b0:	5040ffeb 	beqzl	v0,0xc3c00560
c3c005b4:	02002021 	move	a0,s0
c3c005b8:	0cf03085 	jal	0xc3c0c214
c3c005bc:	00000000 	nop
c3c005c0:	3c03c3c1 	lui	v1,0xc3c1
c3c005c4:	3c04c3c1 	lui	a0,0xc3c1
c3c005c8:	2465c304 	addiu	a1,v1,-15612
c3c005cc:	2406013c 	li	a2,316
c3c005d0:	0040a021 	move	s4,v0
c3c005d4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c005d8:	2484d218 	addiu	a0,a0,-11752
c3c005dc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c005e0:	02802021 	move	a0,s4
c3c005e4:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c005e8:	00000000 	nop
c3c005ec:	2403000d 	li	v1,13
c3c005f0:	1000ffc0 	b	0xc3c004f4
c3c005f4:	ac430000 	sw	v1,0(v0)
c3c005f8:	0cf03085 	jal	0xc3c0c214
c3c005fc:	00000000 	nop
c3c00600:	3c08c3c1 	lui	t0,0xc3c1
c3c00604:	3c07c3c1 	lui	a3,0xc3c1
c3c00608:	00408021 	move	s0,v0
c3c0060c:	2505c304 	addiu	a1,t0,-15612
c3c00610:	24e4d218 	addiu	a0,a3,-11752
c3c00614:	24060154 	li	a2,340
c3c00618:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0061c:	00000000 	nop
c3c00620:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c00624:	02002021 	move	a0,s0
c3c00628:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0062c:	00000000 	nop
c3c00630:	24030002 	li	v1,2
c3c00634:	1000ffaf 	b	0xc3c004f4
c3c00638:	ac430000 	sw	v1,0(v0)
c3c0063c:	0cf03085 	jal	0xc3c0c214
c3c00640:	00000000 	nop
c3c00644:	3c0ac3c1 	lui	t2,0xc3c1
c3c00648:	3c09c3c1 	lui	t1,0xc3c1
c3c0064c:	00408021 	move	s0,v0
c3c00650:	2545c304 	addiu	a1,t2,-15612
c3c00654:	2524d244 	addiu	a0,t1,-11708
c3c00658:	1000ffef 	b	0xc3c00618
c3c0065c:	2406015b 	li	a2,347
c3c00660:	02202021 	move	a0,s1
c3c00664:	0cf0197c 	jal	0xc3c065f0
c3c00668:	24050028 	li	a1,40
c3c0066c:	1040ffa1 	beqz	v0,0xc3c004f4
c3c00670:	0040a021 	move	s4,v0
c3c00674:	8fa2004c 	lw	v0,76(sp)
c3c00678:	10400078 	beqz	v0,0xc3c0085c
c3c0067c:	0000a821 	move	s5,zero
c3c00680:	8c440004 	lw	a0,4(v0)
c3c00684:	18800062 	blez	a0,0xc3c00810
c3c00688:	00000000 	nop
c3c0068c:	8c450008 	lw	a1,8(v0)
c3c00690:	18a0005f 	blez	a1,0xc3c00810
c3c00694:	00000000 	nop
c3c00698:	8c50000c 	lw	s0,12(v0)
c3c0069c:	8c510000 	lw	s1,0(v0)
c3c006a0:	afa40014 	sw	a0,20(sp)
c3c006a4:	afb10010 	sw	s1,16(sp)
c3c006a8:	afa50018 	sw	a1,24(sp)
c3c006ac:	afb0001c 	sw	s0,28(sp)
c3c006b0:	3c18c3c1 	lui	t8,0xc3c1
c3c006b4:	8e840060 	lw	a0,96(s4)
c3c006b8:	2705d1f8 	addiu	a1,t8,-11784
c3c006bc:	0cf02f48 	jal	0xc3c0bd20
c3c006c0:	24060002 	li	a2,2
c3c006c4:	8fb30014 	lw	s3,20(sp)
c3c006c8:	0cf00988 	jal	0xc3c02620
c3c006cc:	001320c0 	sll	a0,s3,0x3
c3c006d0:	1040006b 	beqz	v0,0xc3c00880
c3c006d4:	00409821 	move	s3,v0
c3c006d8:	00402021 	move	a0,v0
c3c006dc:	8fa20014 	lw	v0,20(sp)
c3c006e0:	00002821 	move	a1,zero
c3c006e4:	0cf02fc8 	jal	0xc3c0bf20
c3c006e8:	000230c0 	sll	a2,v0,0x3
c3c006ec:	8fa30014 	lw	v1,20(sp)
c3c006f0:	1860000c 	blez	v1,0xc3c00724
c3c006f4:	00008821 	move	s1,zero
c3c006f8:	02608021 	move	s0,s3
c3c006fc:	0cf00988 	jal	0xc3c02620
c3c00700:	8fa40018 	lw	a0,24(sp)
c3c00704:	ae020004 	sw	v0,4(s0)
c3c00708:	1040005b 	beqz	v0,0xc3c00878
c3c0070c:	26100008 	addiu	s0,s0,8
c3c00710:	8fa30014 	lw	v1,20(sp)
c3c00714:	26310001 	addiu	s1,s1,1
c3c00718:	0223202a 	slt	a0,s1,v1
c3c0071c:	1480fff7 	bnez	a0,0xc3c006fc
c3c00720:	00000000 	nop
c3c00724:	50710062 	beql	v1,s1,0xc3c008b0
c3c00728:	8e900060 	lw	s0,96(s4)
c3c0072c:	1a200007 	blez	s1,0xc3c0074c
c3c00730:	00000000 	nop
c3c00734:	02608021 	move	s0,s3
c3c00738:	8e040004 	lw	a0,4(s0)
c3c0073c:	0cf00999 	jal	0xc3c02664
c3c00740:	2631ffff 	addiu	s1,s1,-1
c3c00744:	1620fffc 	bnez	s1,0xc3c00738
c3c00748:	26100008 	addiu	s0,s0,8
c3c0074c:	0cf00999 	jal	0xc3c02664
c3c00750:	02602021 	move	a0,s3
c3c00754:	0cf019fe 	jal	0xc3c067f8
c3c00758:	02802021 	move	a0,s4
c3c0075c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00760:	02a08021 	move	s0,s5
c3c00764:	2407001c 	li	a3,28
c3c00768:	0cf03085 	jal	0xc3c0c214
c3c0076c:	ac470000 	sw	a3,0(v0)
c3c00770:	3c03c3c1 	lui	v1,0xc3c1
c3c00774:	3c06c3c1 	lui	a2,0xc3c1
c3c00778:	24c4d264 	addiu	a0,a2,-11676
c3c0077c:	0040a021 	move	s4,v0
c3c00780:	2465c30c 	addiu	a1,v1,-15604
c3c00784:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c00788:	2406006a 	li	a2,106
c3c0078c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c00790:	02802021 	move	a0,s4
c3c00794:	1000ff74 	b	0xc3c00568
c3c00798:	00000000 	nop
c3c0079c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c007a0:	00000000 	nop
c3c007a4:	2403004e 	li	v1,78
c3c007a8:	0cf03085 	jal	0xc3c0c214
c3c007ac:	ac430000 	sw	v1,0(v0)
c3c007b0:	3c04c3c1 	lui	a0,0xc3c1
c3c007b4:	3c05c3c1 	lui	a1,0xc3c1
c3c007b8:	00408021 	move	s0,v0
c3c007bc:	2484d280 	addiu	a0,a0,-11648
c3c007c0:	24a5c304 	addiu	a1,a1,-15612
c3c007c4:	24060100 	li	a2,256
c3c007c8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c007cc:	00000000 	nop
c3c007d0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c007d4:	02002021 	move	a0,s0
c3c007d8:	1000ff4c 	b	0xc3c0050c
c3c007dc:	2402ffff 	li	v0,-1
c3c007e0:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c007e4:	00000000 	nop
c3c007e8:	2408001c 	li	t0,28
c3c007ec:	0cf03085 	jal	0xc3c0c214
c3c007f0:	ac480000 	sw	t0,0(v0)
c3c007f4:	3c06c3c1 	lui	a2,0xc3c1
c3c007f8:	3c07c3c1 	lui	a3,0xc3c1
c3c007fc:	24c5c304 	addiu	a1,a2,-15612
c3c00800:	00408021 	move	s0,v0
c3c00804:	24e4d264 	addiu	a0,a3,-11676
c3c00808:	1000ffef 	b	0xc3c007c8
c3c0080c:	24060108 	li	a2,264
c3c00810:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00814:	00000000 	nop
c3c00818:	240d0016 	li	t5,22
c3c0081c:	0cf03085 	jal	0xc3c0c214
c3c00820:	ac4d0000 	sw	t5,0(v0)
c3c00824:	3c0cc3c1 	lui	t4,0xc3c1
c3c00828:	3c0bc3c1 	lui	t3,0xc3c1
c3c0082c:	00408021 	move	s0,v0
c3c00830:	2584d1fc 	addiu	a0,t4,-11780
c3c00834:	2565c30c 	addiu	a1,t3,-15604
c3c00838:	2406002c 	li	a2,44
c3c0083c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c00840:	00000000 	nop
c3c00844:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c00848:	02002021 	move	a0,s0
c3c0084c:	0cf019fe 	jal	0xc3c067f8
c3c00850:	02802021 	move	a0,s4
c3c00854:	1000ff44 	b	0xc3c00568
c3c00858:	02a08021 	move	s0,s5
c3c0085c:	240f0008 	li	t7,8
c3c00860:	240e0040 	li	t6,64
c3c00864:	afaf0014 	sw	t7,20(sp)
c3c00868:	afae0018 	sw	t6,24(sp)
c3c0086c:	afa00010 	sw	zero,16(sp)
c3c00870:	1000ff8f 	b	0xc3c006b0
c3c00874:	afa0001c 	sw	zero,28(sp)
c3c00878:	1000ffaa 	b	0xc3c00724
c3c0087c:	8fa30014 	lw	v1,20(sp)
c3c00880:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00884:	00000000 	nop
c3c00888:	2405001c 	li	a1,28
c3c0088c:	0cf03085 	jal	0xc3c0c214
c3c00890:	ac450000 	sw	a1,0(v0)
c3c00894:	3c1fc3c1 	lui	ra,0xc3c1
c3c00898:	3c19c3c1 	lui	t9,0xc3c1
c3c0089c:	00408021 	move	s0,v0
c3c008a0:	27e4d264 	addiu	a0,ra,-11676
c3c008a4:	2725c30c 	addiu	a1,t9,-15604
c3c008a8:	1000ffe4 	b	0xc3c0083c
c3c008ac:	2406004a 	li	a2,74
c3c008b0:	3225ffff 	andi	a1,s1,0xffff
c3c008b4:	0cf0301c 	jal	0xc3c0c070 <stub_OSQCreate>
c3c008b8:	02602021 	move	a0,s3
c3c008bc:	8e870060 	lw	a3,96(s4)
c3c008c0:	ae02001c 	sw	v0,28(s0)
c3c008c4:	8ce8001c 	lw	t0,28(a3)
c3c008c8:	15000021 	bnez	t0,0xc3c00950
c3c008cc:	8fa90014 	lw	t1,20(sp)
c3c008d0:	19200009 	blez	t1,0xc3c008f8
c3c008d4:	00008821 	move	s1,zero
c3c008d8:	02608021 	move	s0,s3
c3c008dc:	8e040004 	lw	a0,4(s0)
c3c008e0:	0cf00999 	jal	0xc3c02664
c3c008e4:	26310001 	addiu	s1,s1,1
c3c008e8:	8fab0014 	lw	t3,20(sp)
c3c008ec:	022b502a 	slt	t2,s1,t3
c3c008f0:	1540fffa 	bnez	t2,0xc3c008dc
c3c008f4:	26100008 	addiu	s0,s0,8
c3c008f8:	0cf00999 	jal	0xc3c02664
c3c008fc:	02602021 	move	a0,s3
c3c00900:	0cf019fe 	jal	0xc3c067f8
c3c00904:	02802021 	move	a0,s4
c3c00908:	0cf03085 	jal	0xc3c0c214
c3c0090c:	02a08021 	move	s0,s5
c3c00910:	3c0ec3c1 	lui	t6,0xc3c1
c3c00914:	3c0dc3c1 	lui	t5,0xc3c1
c3c00918:	25a4d2a4 	addiu	a0,t5,-11612
c3c0091c:	25c5c30c 	addiu	a1,t6,-15604
c3c00920:	2406007b 	li	a2,123
c3c00924:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c00928:	00408821 	move	s1,v0
c3c0092c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c00930:	02202021 	move	a0,s1
c3c00934:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00938:	00000000 	nop
c3c0093c:	240c0017 	li	t4,23
c3c00940:	0cf01ae3 	jal	0xc3c06b8c
c3c00944:	ac4c0000 	sw	t4,0(v0)
c3c00948:	1000ff07 	b	0xc3c00568
c3c0094c:	00000000 	nop
c3c00950:	ace00020 	sw	zero,32(a3)
c3c00954:	8e9f0060 	lw	ra,96(s4)
c3c00958:	8fb90014 	lw	t9,20(sp)
c3c0095c:	8fb80018 	lw	t8,24(sp)
c3c00960:	8faf001c 	lw	t7,28(sp)
c3c00964:	acf30008 	sw	s3,8(a3)
c3c00968:	8fb30010 	lw	s3,16(sp)
c3c0096c:	8fe5001c 	lw	a1,28(ra)
c3c00970:	00e0a821 	move	s5,a3
c3c00974:	acf3000c 	sw	s3,12(a3)
c3c00978:	acf90010 	sw	t9,16(a3)
c3c0097c:	acf80014 	sw	t8,20(a3)
c3c00980:	acef0018 	sw	t7,24(a3)
c3c00984:	ace00004 	sw	zero,4(a3)
c3c00988:	0cf01a68 	jal	0xc3c069a0
c3c0098c:	02802021 	move	a0,s4
c3c00990:	02a08021 	move	s0,s5
c3c00994:	1000fef4 	b	0xc3c00568
c3c00998:	aeb40024 	sw	s4,36(s5)

c3c0099c <mq_receive>:
c3c0099c:	27bdffc8 	addiu	sp,sp,-56
c3c009a0:	afb00018 	sw	s0,24(sp)
c3c009a4:	00808021 	move	s0,a0
c3c009a8:	afbf0030 	sw	ra,48(sp)
c3c009ac:	afb40028 	sw	s4,40(sp)
c3c009b0:	afb30024 	sw	s3,36(sp)
c3c009b4:	afb20020 	sw	s2,32(sp)
c3c009b8:	00a09821 	move	s3,a1
c3c009bc:	afb1001c 	sw	s1,28(sp)
c3c009c0:	00e0a021 	move	s4,a3
c3c009c4:	00c08821 	move	s1,a2
c3c009c8:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c009cc:	afb5002c 	sw	s5,44(sp)
c3c009d0:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c009d4:	2412ffff 	li	s2,-1
c3c009d8:	00103027 	nor	a2,zero,s0
c3c009dc:	0006182b 	sltu	v1,zero,a2
c3c009e0:	0010282b 	sltu	a1,zero,s0
c3c009e4:	00a32024 	and	a0,a1,v1
c3c009e8:	10800004 	beqz	a0,0xc3c009fc
c3c009ec:	ac400000 	sw	zero,0(v0)
c3c009f0:	8e040000 	lw	a0,0(s0)
c3c009f4:	1480001d 	bnez	a0,0xc3c00a6c
c3c009f8:	3c02c3c1 	lui	v0,0xc3c1
c3c009fc:	0cf03085 	jal	0xc3c0c214
c3c00a00:	00000000 	nop
c3c00a04:	3c05c3c1 	lui	a1,0xc3c1
c3c00a08:	3c04c3c1 	lui	a0,0xc3c1
c3c00a0c:	00408021 	move	s0,v0
c3c00a10:	24a5c318 	addiu	a1,a1,-15592
c3c00a14:	2484d1fc 	addiu	a0,a0,-11780
c3c00a18:	2406009e 	li	a2,158
c3c00a1c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c00a20:	00000000 	nop
c3c00a24:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c00a28:	02002021 	move	a0,s0
c3c00a2c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00a30:	00000000 	nop
c3c00a34:	24030009 	li	v1,9
c3c00a38:	ac430000 	sw	v1,0(v0)
c3c00a3c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c00a40:	00000000 	nop
c3c00a44:	02401021 	move	v0,s2
c3c00a48:	8fbf0030 	lw	ra,48(sp)
c3c00a4c:	8fb5002c 	lw	s5,44(sp)
c3c00a50:	8fb40028 	lw	s4,40(sp)
c3c00a54:	8fb30024 	lw	s3,36(sp)
c3c00a58:	8fb20020 	lw	s2,32(sp)
c3c00a5c:	8fb1001c 	lw	s1,28(sp)
c3c00a60:	8fb00018 	lw	s0,24(sp)
c3c00a64:	03e00008 	jr	ra
c3c00a68:	27bd0038 	addiu	sp,sp,56
c3c00a6c:	2445d1f8 	addiu	a1,v0,-11784
c3c00a70:	0cf02e95 	jal	0xc3c0ba54
c3c00a74:	24060002 	li	a2,2
c3c00a78:	1440ffe0 	bnez	v0,0xc3c009fc
c3c00a7c:	00000000 	nop
c3c00a80:	8e050004 	lw	a1,4(s0)
c3c00a84:	30a70003 	andi	a3,a1,0x3
c3c00a88:	50e00005 	beqzl	a3,0xc3c00aa0
c3c00a8c:	8e030000 	lw	v1,0(s0)
c3c00a90:	30a80002 	andi	t0,a1,0x2
c3c00a94:	11000027 	beqz	t0,0xc3c00b34
c3c00a98:	00000000 	nop
c3c00a9c:	8e030000 	lw	v1,0(s0)
c3c00aa0:	8c6a0014 	lw	t2,20(v1)
c3c00aa4:	0151482b 	sltu	t1,t2,s1
c3c00aa8:	1520002b 	bnez	t1,0xc3c00b58
c3c00aac:	30ad4000 	andi	t5,a1,0x4000
c3c00ab0:	11a0000b 	beqz	t5,0xc3c00ae0
c3c00ab4:	00000000 	nop
c3c00ab8:	8c64001c 	lw	a0,28(v1)
c3c00abc:	0cf03019 	jal	0xc3c0c064 <stub_OSQAccept>
c3c00ac0:	27a50010 	addiu	a1,sp,16
c3c00ac4:	240e0001 	li	t6,1
c3c00ac8:	104e0010 	beq	v0,t6,0xc3c00b0c
c3c00acc:	97b00012 	lhu	s0,18(sp)
c3c00ad0:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00ad4:	00000000 	nop
c3c00ad8:	1000ffd7 	b	0xc3c00a38
c3c00adc:	2403000b 	li	v1,11
c3c00ae0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c00ae4:	8c75001c 	lw	s5,28(v1)
c3c00ae8:	02a02021 	move	a0,s5
c3c00aec:	27a50010 	addiu	a1,sp,16
c3c00af0:	0cf03022 	jal	0xc3c0c088 <stub_OSQPend>
c3c00af4:	00003021 	move	a2,zero
c3c00af8:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c00afc:	0040a821 	move	s5,v0
c3c00b00:	240f0001 	li	t7,1
c3c00b04:	16af0023 	bne	s5,t7,0xc3c00b94
c3c00b08:	97b00012 	lhu	s0,18(sp)
c3c00b0c:	8fa50014 	lw	a1,20(sp)
c3c00b10:	0230902b 	sltu	s2,s1,s0
c3c00b14:	0232800b 	movn	s0,s1,s2
c3c00b18:	02602021 	move	a0,s3
c3c00b1c:	0cf02f48 	jal	0xc3c0bd20
c3c00b20:	02003021 	move	a2,s0
c3c00b24:	97b10010 	lhu	s1,16(sp)
c3c00b28:	02009021 	move	s2,s0
c3c00b2c:	1000ffc3 	b	0xc3c00a3c
c3c00b30:	ae910000 	sw	s1,0(s4)
c3c00b34:	0cf03085 	jal	0xc3c0c214
c3c00b38:	00000000 	nop
c3c00b3c:	3c1fc3c1 	lui	ra,0xc3c1
c3c00b40:	3c19c3c1 	lui	t9,0xc3c1
c3c00b44:	00408021 	move	s0,v0
c3c00b48:	27e5c318 	addiu	a1,ra,-15592
c3c00b4c:	2724d2c8 	addiu	a0,t9,-11576
c3c00b50:	1000ffb2 	b	0xc3c00a1c
c3c00b54:	24060098 	li	a2,152
c3c00b58:	0cf03085 	jal	0xc3c0c214
c3c00b5c:	00000000 	nop
c3c00b60:	3c0cc3c1 	lui	t4,0xc3c1
c3c00b64:	3c0bc3c1 	lui	t3,0xc3c1
c3c00b68:	2564d2e4 	addiu	a0,t3,-11548
c3c00b6c:	2585c318 	addiu	a1,t4,-15592
c3c00b70:	24060067 	li	a2,103
c3c00b74:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c00b78:	00408021 	move	s0,v0
c3c00b7c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c00b80:	02002021 	move	a0,s0
c3c00b84:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00b88:	00000000 	nop
c3c00b8c:	1000ffaa 	b	0xc3c00a38
c3c00b90:	24030061 	li	v1,97
c3c00b94:	0cf03085 	jal	0xc3c0c214
c3c00b98:	3c14c3c1 	lui	s4,0xc3c1
c3c00b9c:	3c18c3c1 	lui	t8,0xc3c1
c3c00ba0:	2705c318 	addiu	a1,t8,-15592
c3c00ba4:	02a03821 	move	a3,s5
c3c00ba8:	24060090 	li	a2,144
c3c00bac:	00409821 	move	s3,v0
c3c00bb0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c00bb4:	2684d318 	addiu	a0,s4,-11496
c3c00bb8:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c00bbc:	02602021 	move	a0,s3
c3c00bc0:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00bc4:	00000000 	nop
c3c00bc8:	1000ff9b 	b	0xc3c00a38
c3c00bcc:	24030004 	li	v1,4

c3c00bd0 <mq_send>:
c3c00bd0:	27bdffd0 	addiu	sp,sp,-48
c3c00bd4:	afb00018 	sw	s0,24(sp)
c3c00bd8:	00808021 	move	s0,a0
c3c00bdc:	afbf002c 	sw	ra,44(sp)
c3c00be0:	afb40028 	sw	s4,40(sp)
c3c00be4:	afb30024 	sw	s3,36(sp)
c3c00be8:	afb20020 	sw	s2,32(sp)
c3c00bec:	00a09821 	move	s3,a1
c3c00bf0:	00c09021 	move	s2,a2
c3c00bf4:	afb1001c 	sw	s1,28(sp)
c3c00bf8:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c00bfc:	00e08821 	move	s1,a3
c3c00c00:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00c04:	2414ffff 	li	s4,-1
c3c00c08:	00103027 	nor	a2,zero,s0
c3c00c0c:	2cc30001 	sltiu	v1,a2,1
c3c00c10:	2e050001 	sltiu	a1,s0,1
c3c00c14:	00a32025 	or	a0,a1,v1
c3c00c18:	14800004 	bnez	a0,0xc3c00c2c
c3c00c1c:	ac400000 	sw	zero,0(v0)
c3c00c20:	8e040000 	lw	a0,0(s0)
c3c00c24:	1480001b 	bnez	a0,0xc3c00c94
c3c00c28:	3c02c3c1 	lui	v0,0xc3c1
c3c00c2c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00c30:	00000000 	nop
c3c00c34:	24090009 	li	t1,9
c3c00c38:	0cf03085 	jal	0xc3c0c214
c3c00c3c:	ac490000 	sw	t1,0(v0)
c3c00c40:	3c08c3c1 	lui	t0,0xc3c1
c3c00c44:	3c07c3c1 	lui	a3,0xc3c1
c3c00c48:	00408021 	move	s0,v0
c3c00c4c:	2505c324 	addiu	a1,t0,-15580
c3c00c50:	24e4d1fc 	addiu	a0,a3,-11780
c3c00c54:	24060070 	li	a2,112
c3c00c58:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c00c5c:	00000000 	nop
c3c00c60:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c00c64:	02002021 	move	a0,s0
c3c00c68:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c00c6c:	00000000 	nop
c3c00c70:	2402ffff 	li	v0,-1
c3c00c74:	8fbf002c 	lw	ra,44(sp)
c3c00c78:	8fb40028 	lw	s4,40(sp)
c3c00c7c:	8fb30024 	lw	s3,36(sp)
c3c00c80:	8fb20020 	lw	s2,32(sp)
c3c00c84:	8fb1001c 	lw	s1,28(sp)
c3c00c88:	8fb00018 	lw	s0,24(sp)
c3c00c8c:	03e00008 	jr	ra
c3c00c90:	27bd0030 	addiu	sp,sp,48
c3c00c94:	2445d1f8 	addiu	a1,v0,-11784
c3c00c98:	0cf02e95 	jal	0xc3c0ba54
c3c00c9c:	24060002 	li	a2,2
c3c00ca0:	1440ffe2 	bnez	v0,0xc3c00c2c
c3c00ca4:	00000000 	nop
c3c00ca8:	8e040004 	lw	a0,4(s0)
c3c00cac:	308a0003 	andi	t2,a0,0x3
c3c00cb0:	11400039 	beqz	t2,0xc3c00d98
c3c00cb4:	2e2e000b 	sltiu	t6,s1,11
c3c00cb8:	11c00043 	beqz	t6,0xc3c00dc8
c3c00cbc:	00000000 	nop
c3c00cc0:	8e030000 	lw	v1,0(s0)
c3c00cc4:	8c790014 	lw	t9,20(v1)
c3c00cc8:	0332c02b 	sltu	t8,t9,s2
c3c00ccc:	17000027 	bnez	t8,0xc3c00d6c
c3c00cd0:	309f4000 	andi	ra,a0,0x4000
c3c00cd4:	a7b10010 	sh	s1,16(sp)
c3c00cd8:	a7b20012 	sh	s2,18(sp)
c3c00cdc:	13e00049 	beqz	ra,0xc3c00e04
c3c00ce0:	afb30014 	sw	s3,20(sp)
c3c00ce4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c00ce8:	8c71001c 	lw	s1,28(v1)
c3c00cec:	02202021 	move	a0,s1
c3c00cf0:	27a50010 	addiu	a1,sp,16
c3c00cf4:	00003021 	move	a2,zero
c3c00cf8:	0cf03025 	jal	0xc3c0c094 <stub_OSQPostByPrio>
c3c00cfc:	00003821 	move	a3,zero
c3c00d00:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c00d04:	00408821 	move	s1,v0
c3c00d08:	1220003a 	beqz	s1,0xc3c00df4
c3c00d0c:	2404001e 	li	a0,30
c3c00d10:	12240051 	beq	s1,a0,0xc3c00e58
c3c00d14:	00000000 	nop
c3c00d18:	0cf03085 	jal	0xc3c0c214
c3c00d1c:	00000000 	nop
c3c00d20:	3c05c3c1 	lui	a1,0xc3c1
c3c00d24:	3c03c3c1 	lui	v1,0xc3c1
c3c00d28:	00408021 	move	s0,v0
c3c00d2c:	24a5c324 	addiu	a1,a1,-15580
c3c00d30:	02203821 	move	a3,s1
c3c00d34:	2464d34c 	addiu	a0,v1,-11444
c3c00d38:	240600a8 	li	a2,168
c3c00d3c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c00d40:	00000000 	nop
c3c00d44:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c00d48:	02002021 	move	a0,s0
c3c00d4c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00d50:	00000000 	nop
c3c00d54:	24030004 	li	v1,4
c3c00d58:	ac430000 	sw	v1,0(v0)
c3c00d5c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c00d60:	00000000 	nop
c3c00d64:	1000ffc3 	b	0xc3c00c74
c3c00d68:	02801021 	move	v0,s4
c3c00d6c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00d70:	24140061 	li	s4,97
c3c00d74:	0cf03085 	jal	0xc3c0c214
c3c00d78:	ac540000 	sw	s4,0(v0)
c3c00d7c:	3c13c3c1 	lui	s3,0xc3c1
c3c00d80:	3c12c3c1 	lui	s2,0xc3c1
c3c00d84:	00408021 	move	s0,v0
c3c00d88:	2665c324 	addiu	a1,s3,-15580
c3c00d8c:	2644d2e4 	addiu	a0,s2,-11548
c3c00d90:	1000ffb1 	b	0xc3c00c58
c3c00d94:	2406008b 	li	a2,139
c3c00d98:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00d9c:	00000000 	nop
c3c00da0:	240d0009 	li	t5,9
c3c00da4:	0cf03085 	jal	0xc3c0c214
c3c00da8:	ac4d0000 	sw	t5,0(v0)
c3c00dac:	3c0cc3c1 	lui	t4,0xc3c1
c3c00db0:	3c0bc3c1 	lui	t3,0xc3c1
c3c00db4:	00408021 	move	s0,v0
c3c00db8:	2585c324 	addiu	a1,t4,-15580
c3c00dbc:	2564d2c8 	addiu	a0,t3,-11576
c3c00dc0:	1000ffa5 	b	0xc3c00c58
c3c00dc4:	24060079 	li	a2,121
c3c00dc8:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00dcc:	24100016 	li	s0,22
c3c00dd0:	0cf03085 	jal	0xc3c0c214
c3c00dd4:	ac500000 	sw	s0,0(v0)
c3c00dd8:	3c11c3c1 	lui	s1,0xc3c1
c3c00ddc:	3c0fc3c1 	lui	t7,0xc3c1
c3c00de0:	00408021 	move	s0,v0
c3c00de4:	2625c324 	addiu	a1,s1,-15580
c3c00de8:	25e4d380 	addiu	a0,t7,-11392
c3c00dec:	1000ff9a 	b	0xc3c00c58
c3c00df0:	24060082 	li	a2,130
c3c00df4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c00df8:	0000a021 	move	s4,zero
c3c00dfc:	1000ff9d 	b	0xc3c00c74
c3c00e00:	02801021 	move	v0,s4
c3c00e04:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c00e08:	8c70001c 	lw	s0,28(v1)
c3c00e0c:	02002021 	move	a0,s0
c3c00e10:	27a50010 	addiu	a1,sp,16
c3c00e14:	24060001 	li	a2,1
c3c00e18:	0cf03025 	jal	0xc3c0c094 <stub_OSQPostByPrio>
c3c00e1c:	00003821 	move	a3,zero
c3c00e20:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c00e24:	00408821 	move	s1,v0
c3c00e28:	1220fff2 	beqz	s1,0xc3c00df4
c3c00e2c:	00000000 	nop
c3c00e30:	0cf03085 	jal	0xc3c0c214
c3c00e34:	00000000 	nop
c3c00e38:	00408021 	move	s0,v0
c3c00e3c:	3c06c3c1 	lui	a2,0xc3c1
c3c00e40:	3c02c3c1 	lui	v0,0xc3c1
c3c00e44:	24c4d34c 	addiu	a0,a2,-11444
c3c00e48:	2445c324 	addiu	a1,v0,-15580
c3c00e4c:	02203821 	move	a3,s1
c3c00e50:	1000ffba 	b	0xc3c00d3c
c3c00e54:	240600bc 	li	a2,188
c3c00e58:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00e5c:	00000000 	nop
c3c00e60:	2403000b 	li	v1,11
c3c00e64:	1000ffbd 	b	0xc3c00d5c
c3c00e68:	ac430000 	sw	v1,0(v0)

c3c00e6c <mq_setattr>:
c3c00e6c:	27bdffd8 	addiu	sp,sp,-40
c3c00e70:	afb3001c 	sw	s3,28(sp)
c3c00e74:	afb20018 	sw	s2,24(sp)
c3c00e78:	afb10014 	sw	s1,20(sp)
c3c00e7c:	afb00010 	sw	s0,16(sp)
c3c00e80:	afbf0020 	sw	ra,32(sp)
c3c00e84:	00a09021 	move	s2,a1
c3c00e88:	00808021 	move	s0,a0
c3c00e8c:	00c08821 	move	s1,a2
c3c00e90:	10a00039 	beqz	a1,0xc3c00f78
c3c00e94:	2413ffff 	li	s3,-1
c3c00e98:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c00e9c:	00000000 	nop
c3c00ea0:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00ea4:	00000000 	nop
c3c00ea8:	00104827 	nor	t1,zero,s0
c3c00eac:	0009402b 	sltu	t0,zero,t1
c3c00eb0:	0010382b 	sltu	a3,zero,s0
c3c00eb4:	00e83024 	and	a2,a3,t0
c3c00eb8:	10c00004 	beqz	a2,0xc3c00ecc
c3c00ebc:	ac400000 	sw	zero,0(v0)
c3c00ec0:	8e040000 	lw	a0,0(s0)
c3c00ec4:	14800018 	bnez	a0,0xc3c00f28
c3c00ec8:	3c02c3c1 	lui	v0,0xc3c1
c3c00ecc:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00ed0:	3c12c3c1 	lui	s2,0xc3c1
c3c00ed4:	24190009 	li	t9,9
c3c00ed8:	0cf03085 	jal	0xc3c0c214
c3c00edc:	ac590000 	sw	t9,0(v0)
c3c00ee0:	3c18c3c1 	lui	t8,0xc3c1
c3c00ee4:	00408821 	move	s1,v0
c3c00ee8:	2704d1fc 	addiu	a0,t8,-11780
c3c00eec:	2645c32c 	addiu	a1,s2,-15572
c3c00ef0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c00ef4:	2406006a 	li	a2,106
c3c00ef8:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c00efc:	02202021 	move	a0,s1
c3c00f00:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c00f04:	00000000 	nop
c3c00f08:	02601021 	move	v0,s3
c3c00f0c:	8fbf0020 	lw	ra,32(sp)
c3c00f10:	8fb3001c 	lw	s3,28(sp)
c3c00f14:	8fb20018 	lw	s2,24(sp)
c3c00f18:	8fb10014 	lw	s1,20(sp)
c3c00f1c:	8fb00010 	lw	s0,16(sp)
c3c00f20:	03e00008 	jr	ra
c3c00f24:	27bd0028 	addiu	sp,sp,40
c3c00f28:	2445d1f8 	addiu	a1,v0,-11784
c3c00f2c:	0cf02e95 	jal	0xc3c0ba54
c3c00f30:	24060002 	li	a2,2
c3c00f34:	1440ffe5 	bnez	v0,0xc3c00ecc
c3c00f38:	00000000 	nop
c3c00f3c:	5220000b 	beqzl	s1,0xc3c00f6c
c3c00f40:	8e4f0000 	lw	t7,0(s2)
c3c00f44:	8e0e0000 	lw	t6,0(s0)
c3c00f48:	8e0d0004 	lw	t5,4(s0)
c3c00f4c:	8dca0018 	lw	t2,24(t6)
c3c00f50:	8dcc0010 	lw	t4,16(t6)
c3c00f54:	8dcb0014 	lw	t3,20(t6)
c3c00f58:	ae2d0000 	sw	t5,0(s1)
c3c00f5c:	ae2c0004 	sw	t4,4(s1)
c3c00f60:	ae2b0008 	sw	t3,8(s1)
c3c00f64:	ae2a000c 	sw	t2,12(s1)
c3c00f68:	8e4f0000 	lw	t7,0(s2)
c3c00f6c:	00009821 	move	s3,zero
c3c00f70:	1000ffe3 	b	0xc3c00f00
c3c00f74:	ae0f0004 	sw	t7,4(s0)
c3c00f78:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c00f7c:	00000000 	nop
c3c00f80:	24030016 	li	v1,22
c3c00f84:	0cf03085 	jal	0xc3c0c214
c3c00f88:	ac430000 	sw	v1,0(v0)
c3c00f8c:	3c04c3c1 	lui	a0,0xc3c1
c3c00f90:	3c05c3c1 	lui	a1,0xc3c1
c3c00f94:	00408021 	move	s0,v0
c3c00f98:	2484d1fc 	addiu	a0,a0,-11780
c3c00f9c:	24a5c32c 	addiu	a1,a1,-15572
c3c00fa0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c00fa4:	24060053 	li	a2,83
c3c00fa8:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c00fac:	02002021 	move	a0,s0
c3c00fb0:	8fbf0020 	lw	ra,32(sp)
c3c00fb4:	8fb3001c 	lw	s3,28(sp)
c3c00fb8:	8fb20018 	lw	s2,24(sp)
c3c00fbc:	8fb10014 	lw	s1,20(sp)
c3c00fc0:	8fb00010 	lw	s0,16(sp)
c3c00fc4:	2402ffff 	li	v0,-1
c3c00fc8:	03e00008 	jr	ra
c3c00fcc:	27bd0028 	addiu	sp,sp,40

c3c00fd0 <mq_timedreceive>:
c3c00fd0:	27bdffc8 	addiu	sp,sp,-56
c3c00fd4:	afb00018 	sw	s0,24(sp)
c3c00fd8:	00808021 	move	s0,a0
c3c00fdc:	afbf0034 	sw	ra,52(sp)
c3c00fe0:	afb60030 	sw	s6,48(sp)
c3c00fe4:	afb5002c 	sw	s5,44(sp)
c3c00fe8:	afb40028 	sw	s4,40(sp)
c3c00fec:	00a0a821 	move	s5,a1
c3c00ff0:	afb30024 	sw	s3,36(sp)
c3c00ff4:	afb1001c 	sw	s1,28(sp)
c3c00ff8:	00c09821 	move	s3,a2
c3c00ffc:	00e0b021 	move	s6,a3
c3c01000:	afb20020 	sw	s2,32(sp)
c3c01004:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c01008:	8fb10048 	lw	s1,72(sp)
c3c0100c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c01010:	2414ffff 	li	s4,-1
c3c01014:	00103027 	nor	a2,zero,s0
c3c01018:	2cc30001 	sltiu	v1,a2,1
c3c0101c:	2e050001 	sltiu	a1,s0,1
c3c01020:	00a32025 	or	a0,a1,v1
c3c01024:	14800004 	bnez	a0,0xc3c01038
c3c01028:	ac400000 	sw	zero,0(v0)
c3c0102c:	8e040000 	lw	a0,0(s0)
c3c01030:	1480001d 	bnez	a0,0xc3c010a8
c3c01034:	3c02c3c1 	lui	v0,0xc3c1
c3c01038:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0103c:	00000000 	nop
c3c01040:	24090009 	li	t1,9
c3c01044:	0cf03085 	jal	0xc3c0c214
c3c01048:	ac490000 	sw	t1,0(v0)
c3c0104c:	3c08c3c1 	lui	t0,0xc3c1
c3c01050:	3c07c3c1 	lui	a3,0xc3c1
c3c01054:	00408021 	move	s0,v0
c3c01058:	2505c338 	addiu	a1,t0,-15560
c3c0105c:	24e4d1fc 	addiu	a0,a3,-11780
c3c01060:	2406007b 	li	a2,123
c3c01064:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01068:	00000000 	nop
c3c0106c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01070:	02002021 	move	a0,s0
c3c01074:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01078:	00000000 	nop
c3c0107c:	2402ffff 	li	v0,-1
c3c01080:	8fbf0034 	lw	ra,52(sp)
c3c01084:	8fb60030 	lw	s6,48(sp)
c3c01088:	8fb5002c 	lw	s5,44(sp)
c3c0108c:	8fb40028 	lw	s4,40(sp)
c3c01090:	8fb30024 	lw	s3,36(sp)
c3c01094:	8fb20020 	lw	s2,32(sp)
c3c01098:	8fb1001c 	lw	s1,28(sp)
c3c0109c:	8fb00018 	lw	s0,24(sp)
c3c010a0:	03e00008 	jr	ra
c3c010a4:	27bd0038 	addiu	sp,sp,56
c3c010a8:	2445d1f8 	addiu	a1,v0,-11784
c3c010ac:	0cf02e95 	jal	0xc3c0ba54
c3c010b0:	24060002 	li	a2,2
c3c010b4:	1440ffe0 	bnez	v0,0xc3c01038
c3c010b8:	00000000 	nop
c3c010bc:	8e030004 	lw	v1,4(s0)
c3c010c0:	306a0003 	andi	t2,v1,0x3
c3c010c4:	51400005 	beqzl	t2,0xc3c010dc
c3c010c8:	8e040000 	lw	a0,0(s0)
c3c010cc:	306b0002 	andi	t3,v1,0x2
c3c010d0:	1160001b 	beqz	t3,0xc3c01140
c3c010d4:	00000000 	nop
c3c010d8:	8e040000 	lw	a0,0(s0)
c3c010dc:	8c900014 	lw	s0,20(a0)
c3c010e0:	0213782b 	sltu	t7,s0,s3
c3c010e4:	15e00050 	bnez	t7,0xc3c01228
c3c010e8:	30784000 	andi	t8,v1,0x4000
c3c010ec:	57000007 	bnezl	t8,0xc3c0110c
c3c010f0:	8c84001c 	lw	a0,28(a0)
c3c010f4:	8e250000 	lw	a1,0(s1)
c3c010f8:	14a0001d 	bnez	a1,0xc3c01170
c3c010fc:	8e220004 	lw	v0,4(s1)
c3c01100:	1440001c 	bnez	v0,0xc3c01174
c3c01104:	3c0c6b5f 	lui	t4,0x6b5f
c3c01108:	8c84001c 	lw	a0,28(a0)
c3c0110c:	0cf03019 	jal	0xc3c0c064 <stub_OSQAccept>
c3c01110:	27a50010 	addiu	a1,sp,16
c3c01114:	24190001 	li	t9,1
c3c01118:	1059004e 	beq	v0,t9,0xc3c01254
c3c0111c:	97b20012 	lhu	s2,18(sp)
c3c01120:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c01124:	00000000 	nop
c3c01128:	2403000b 	li	v1,11
c3c0112c:	ac430000 	sw	v1,0(v0)
c3c01130:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01134:	00000000 	nop
c3c01138:	1000ffd1 	b	0xc3c01080
c3c0113c:	02801021 	move	v0,s4
c3c01140:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c01144:	00000000 	nop
c3c01148:	240e0009 	li	t6,9
c3c0114c:	0cf03085 	jal	0xc3c0c214
c3c01150:	ac4e0000 	sw	t6,0(v0)
c3c01154:	3c0dc3c1 	lui	t5,0xc3c1
c3c01158:	3c0cc3c1 	lui	t4,0xc3c1
c3c0115c:	00408021 	move	s0,v0
c3c01160:	25a5c338 	addiu	a1,t5,-15560
c3c01164:	2584d2c8 	addiu	a0,t4,-11576
c3c01168:	1000ffbe 	b	0xc3c01064
c3c0116c:	24060084 	li	a2,132
c3c01170:	3c0c6b5f 	lui	t4,0x6b5f
c3c01174:	358bca6b 	ori	t3,t4,0xca6b
c3c01178:	004b0019 	multu	v0,t3
c3c0117c:	24060064 	li	a2,100
c3c01180:	00005010 	mfhi	t2
c3c01184:	3c0851eb 	lui	t0,0x51eb
c3c01188:	000a4d82 	srl	t1,t2,0x16
c3c0118c:	71263802 	mul	a3,t1,a2
c3c01190:	3502851f 	ori	v0,t0,0x851f
c3c01194:	00e20019 	multu	a3,v0
c3c01198:	8c91001c 	lw	s1,28(a0)
c3c0119c:	00001810 	mfhi	v1
c3c011a0:	70a62002 	mul	a0,a1,a2
c3c011a4:	0003f942 	srl	ra,v1,0x5
c3c011a8:	009f8021 	addu	s0,a0,ra
c3c011ac:	24120001 	li	s2,1
c3c011b0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c011b4:	0250800a 	movz	s0,s2,s0
c3c011b8:	02202021 	move	a0,s1
c3c011bc:	3206ffff 	andi	a2,s0,0xffff
c3c011c0:	0cf03022 	jal	0xc3c0c088 <stub_OSQPend>
c3c011c4:	27a50010 	addiu	a1,sp,16
c3c011c8:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c011cc:	00408821 	move	s1,v0
c3c011d0:	12320020 	beq	s1,s2,0xc3c01254
c3c011d4:	97b20012 	lhu	s2,18(sp)
c3c011d8:	2416000a 	li	s6,10
c3c011dc:	12360029 	beq	s1,s6,0xc3c01284
c3c011e0:	00000000 	nop
c3c011e4:	0cf03085 	jal	0xc3c0c214
c3c011e8:	00000000 	nop
c3c011ec:	3c0dc3c1 	lui	t5,0xc3c1
c3c011f0:	3c05c3c1 	lui	a1,0xc3c1
c3c011f4:	25a4d318 	addiu	a0,t5,-11496
c3c011f8:	24a5c338 	addiu	a1,a1,-15560
c3c011fc:	02203821 	move	a3,s1
c3c01200:	240600ce 	li	a2,206
c3c01204:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01208:	00409821 	move	s3,v0
c3c0120c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01210:	02602021 	move	a0,s3
c3c01214:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c01218:	00000000 	nop
c3c0121c:	24030004 	li	v1,4
c3c01220:	1000ffc3 	b	0xc3c01130
c3c01224:	ac430000 	sw	v1,0(v0)
c3c01228:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0122c:	24130061 	li	s3,97
c3c01230:	0cf03085 	jal	0xc3c0c214
c3c01234:	ac530000 	sw	s3,0(v0)
c3c01238:	3c12c3c1 	lui	s2,0xc3c1
c3c0123c:	3c11c3c1 	lui	s1,0xc3c1
c3c01240:	00408021 	move	s0,v0
c3c01244:	2645c338 	addiu	a1,s2,-15560
c3c01248:	2624d2e4 	addiu	a0,s1,-11548
c3c0124c:	1000ff85 	b	0xc3c01064
c3c01250:	2406008d 	li	a2,141
c3c01254:	8fa50014 	lw	a1,20(sp)
c3c01258:	0272a02b 	sltu	s4,s3,s2
c3c0125c:	0274900b 	movn	s2,s3,s4
c3c01260:	02a02021 	move	a0,s5
c3c01264:	0cf02f48 	jal	0xc3c0bd20
c3c01268:	02403021 	move	a2,s2
c3c0126c:	97b50010 	lhu	s5,16(sp)
c3c01270:	0240a021 	move	s4,s2
c3c01274:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01278:	aed50000 	sw	s5,0(s6)
c3c0127c:	1000ff80 	b	0xc3c01080
c3c01280:	02801021 	move	v0,s4
c3c01284:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c01288:	00000000 	nop
c3c0128c:	24030091 	li	v1,145
c3c01290:	1000ffa7 	b	0xc3c01130
c3c01294:	ac430000 	sw	v1,0(v0)

c3c01298 <mq_timedsend>:
c3c01298:	27bdffc8 	addiu	sp,sp,-56
c3c0129c:	afb00018 	sw	s0,24(sp)
c3c012a0:	00808021 	move	s0,a0
c3c012a4:	afbf0030 	sw	ra,48(sp)
c3c012a8:	afb5002c 	sw	s5,44(sp)
c3c012ac:	afb40028 	sw	s4,40(sp)
c3c012b0:	afb30024 	sw	s3,36(sp)
c3c012b4:	00a0a021 	move	s4,a1
c3c012b8:	00c09821 	move	s3,a2
c3c012bc:	afb20020 	sw	s2,32(sp)
c3c012c0:	afb1001c 	sw	s1,28(sp)
c3c012c4:	00e09021 	move	s2,a3
c3c012c8:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c012cc:	8fb10048 	lw	s1,72(sp)
c3c012d0:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c012d4:	2415ffff 	li	s5,-1
c3c012d8:	00103027 	nor	a2,zero,s0
c3c012dc:	2cc30001 	sltiu	v1,a2,1
c3c012e0:	2e050001 	sltiu	a1,s0,1
c3c012e4:	00a32025 	or	a0,a1,v1
c3c012e8:	14800004 	bnez	a0,0xc3c012fc
c3c012ec:	ac400000 	sw	zero,0(v0)
c3c012f0:	8e040000 	lw	a0,0(s0)
c3c012f4:	1480001c 	bnez	a0,0xc3c01368
c3c012f8:	3c02c3c1 	lui	v0,0xc3c1
c3c012fc:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c01300:	00000000 	nop
c3c01304:	24090009 	li	t1,9
c3c01308:	0cf03085 	jal	0xc3c0c214
c3c0130c:	ac490000 	sw	t1,0(v0)
c3c01310:	3c08c3c1 	lui	t0,0xc3c1
c3c01314:	3c07c3c1 	lui	a3,0xc3c1
c3c01318:	00408021 	move	s0,v0
c3c0131c:	2505c348 	addiu	a1,t0,-15544
c3c01320:	24e4d1fc 	addiu	a0,a3,-11780
c3c01324:	24060088 	li	a2,136
c3c01328:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0132c:	00000000 	nop
c3c01330:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01334:	02002021 	move	a0,s0
c3c01338:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0133c:	00000000 	nop
c3c01340:	2402ffff 	li	v0,-1
c3c01344:	8fbf0030 	lw	ra,48(sp)
c3c01348:	8fb5002c 	lw	s5,44(sp)
c3c0134c:	8fb40028 	lw	s4,40(sp)
c3c01350:	8fb30024 	lw	s3,36(sp)
c3c01354:	8fb20020 	lw	s2,32(sp)
c3c01358:	8fb1001c 	lw	s1,28(sp)
c3c0135c:	8fb00018 	lw	s0,24(sp)
c3c01360:	03e00008 	jr	ra
c3c01364:	27bd0038 	addiu	sp,sp,56
c3c01368:	2445d1f8 	addiu	a1,v0,-11784
c3c0136c:	0cf02e95 	jal	0xc3c0ba54
c3c01370:	24060002 	li	a2,2
c3c01374:	1440ffe1 	bnez	v0,0xc3c012fc
c3c01378:	00000000 	nop
c3c0137c:	8e030004 	lw	v1,4(s0)
c3c01380:	306a0003 	andi	t2,v1,0x3
c3c01384:	1140003d 	beqz	t2,0xc3c0147c
c3c01388:	2e4e000b 	sltiu	t6,s2,11
c3c0138c:	11c00047 	beqz	t6,0xc3c014ac
c3c01390:	00000000 	nop
c3c01394:	8e050000 	lw	a1,0(s0)
c3c01398:	8cb90014 	lw	t9,20(a1)
c3c0139c:	0333c02b 	sltu	t8,t9,s3
c3c013a0:	1700002b 	bnez	t8,0xc3c01450
c3c013a4:	307f4000 	andi	ra,v1,0x4000
c3c013a8:	a7b20010 	sh	s2,16(sp)
c3c013ac:	a7b30012 	sh	s3,18(sp)
c3c013b0:	17e00006 	bnez	ra,0xc3c013cc
c3c013b4:	afb40014 	sw	s4,20(sp)
c3c013b8:	8e260000 	lw	a2,0(s1)
c3c013bc:	14c00046 	bnez	a2,0xc3c014d8
c3c013c0:	8e220004 	lw	v0,4(s1)
c3c013c4:	14400045 	bnez	v0,0xc3c014dc
c3c013c8:	3c186b5f 	lui	t8,0x6b5f
c3c013cc:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c013d0:	8cb1001c 	lw	s1,28(a1)
c3c013d4:	02202021 	move	a0,s1
c3c013d8:	27a50010 	addiu	a1,sp,16
c3c013dc:	00003021 	move	a2,zero
c3c013e0:	0cf03025 	jal	0xc3c0c094 <stub_OSQPostByPrio>
c3c013e4:	00003821 	move	a3,zero
c3c013e8:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c013ec:	00408821 	move	s1,v0
c3c013f0:	12200068 	beqz	s1,0xc3c01594
c3c013f4:	2404001e 	li	a0,30
c3c013f8:	1224006f 	beq	s1,a0,0xc3c015b8
c3c013fc:	00000000 	nop
c3c01400:	0cf03085 	jal	0xc3c0c214
c3c01404:	00000000 	nop
c3c01408:	3c03c3c1 	lui	v1,0xc3c1
c3c0140c:	3c05c3c1 	lui	a1,0xc3c1
c3c01410:	2464d34c 	addiu	a0,v1,-11444
c3c01414:	24a5c348 	addiu	a1,a1,-15544
c3c01418:	02203821 	move	a3,s1
c3c0141c:	240600c1 	li	a2,193
c3c01420:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01424:	00408021 	move	s0,v0
c3c01428:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0142c:	02002021 	move	a0,s0
c3c01430:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c01434:	00000000 	nop
c3c01438:	24030004 	li	v1,4
c3c0143c:	ac430000 	sw	v1,0(v0)
c3c01440:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01444:	00000000 	nop
c3c01448:	1000ffbe 	b	0xc3c01344
c3c0144c:	02a01021 	move	v0,s5
c3c01450:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c01454:	24140061 	li	s4,97
c3c01458:	0cf03085 	jal	0xc3c0c214
c3c0145c:	ac540000 	sw	s4,0(v0)
c3c01460:	3c13c3c1 	lui	s3,0xc3c1
c3c01464:	3c12c3c1 	lui	s2,0xc3c1
c3c01468:	00408021 	move	s0,v0
c3c0146c:	2665c348 	addiu	a1,s3,-15544
c3c01470:	2644d2e4 	addiu	a0,s2,-11548
c3c01474:	1000ffac 	b	0xc3c01328
c3c01478:	240600a3 	li	a2,163
c3c0147c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c01480:	00000000 	nop
c3c01484:	240d0009 	li	t5,9
c3c01488:	0cf03085 	jal	0xc3c0c214
c3c0148c:	ac4d0000 	sw	t5,0(v0)
c3c01490:	3c0cc3c1 	lui	t4,0xc3c1
c3c01494:	3c0bc3c1 	lui	t3,0xc3c1
c3c01498:	00408021 	move	s0,v0
c3c0149c:	2585c348 	addiu	a1,t4,-15544
c3c014a0:	2564d2c8 	addiu	a0,t3,-11576
c3c014a4:	1000ffa0 	b	0xc3c01328
c3c014a8:	24060091 	li	a2,145
c3c014ac:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c014b0:	24100016 	li	s0,22
c3c014b4:	0cf03085 	jal	0xc3c0c214
c3c014b8:	ac500000 	sw	s0,0(v0)
c3c014bc:	3c11c3c1 	lui	s1,0xc3c1
c3c014c0:	3c0fc3c1 	lui	t7,0xc3c1
c3c014c4:	00408021 	move	s0,v0
c3c014c8:	2625c348 	addiu	a1,s1,-15544
c3c014cc:	25e4d380 	addiu	a0,t7,-11392
c3c014d0:	1000ff95 	b	0xc3c01328
c3c014d4:	2406009a 	li	a2,154
c3c014d8:	3c186b5f 	lui	t8,0x6b5f
c3c014dc:	370fca6b 	ori	t7,t8,0xca6b
c3c014e0:	004f0019 	multu	v0,t7
c3c014e4:	24080064 	li	t0,100
c3c014e8:	00007010 	mfhi	t6
c3c014ec:	3c0c51eb 	lui	t4,0x51eb
c3c014f0:	000e6d82 	srl	t5,t6,0x16
c3c014f4:	71a85802 	mul	t3,t5,t0
c3c014f8:	358a851f 	ori	t2,t4,0x851f
c3c014fc:	016a0019 	multu	t3,t2
c3c01500:	8cb3001c 	lw	s3,28(a1)
c3c01504:	00004810 	mfhi	t1
c3c01508:	70c81002 	mul	v0,a2,t0
c3c0150c:	00093942 	srl	a3,t1,0x5
c3c01510:	00473021 	addu	a2,v0,a3
c3c01514:	24120001 	li	s2,1
c3c01518:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0151c:	00c6900b 	movn	s2,a2,a2
c3c01520:	02602021 	move	a0,s3
c3c01524:	3247ffff 	andi	a3,s2,0xffff
c3c01528:	27a50010 	addiu	a1,sp,16
c3c0152c:	0cf03025 	jal	0xc3c0c094 <stub_OSQPostByPrio>
c3c01530:	24060001 	li	a2,1
c3c01534:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c01538:	00408821 	move	s1,v0
c3c0153c:	12200015 	beqz	s1,0xc3c01594
c3c01540:	2419000a 	li	t9,10
c3c01544:	12390017 	beq	s1,t9,0xc3c015a4
c3c01548:	00000000 	nop
c3c0154c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c01550:	24100004 	li	s0,4
c3c01554:	0cf03085 	jal	0xc3c0c214
c3c01558:	ac500000 	sw	s0,0(v0)
c3c0155c:	3c1fc3c1 	lui	ra,0xc3c1
c3c01560:	3c04c3c1 	lui	a0,0xc3c1
c3c01564:	27e5c348 	addiu	a1,ra,-15544
c3c01568:	02203821 	move	a3,s1
c3c0156c:	240600ee 	li	a2,238
c3c01570:	0040a021 	move	s4,v0
c3c01574:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01578:	2484d34c 	addiu	a0,a0,-11444
c3c0157c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01580:	02802021 	move	a0,s4
c3c01584:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01588:	00000000 	nop
c3c0158c:	1000ff6d 	b	0xc3c01344
c3c01590:	02a01021 	move	v0,s5
c3c01594:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01598:	0000a821 	move	s5,zero
c3c0159c:	1000ff69 	b	0xc3c01344
c3c015a0:	02a01021 	move	v0,s5
c3c015a4:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c015a8:	00000000 	nop
c3c015ac:	24030091 	li	v1,145
c3c015b0:	1000ffa3 	b	0xc3c01440
c3c015b4:	ac430000 	sw	v1,0(v0)
c3c015b8:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c015bc:	00000000 	nop
c3c015c0:	2403000b 	li	v1,11
c3c015c4:	1000ff9e 	b	0xc3c01440
c3c015c8:	ac430000 	sw	v1,0(v0)

c3c015cc <mq_unlink>:
c3c015cc:	27bdffd8 	addiu	sp,sp,-40
c3c015d0:	afb1001c 	sw	s1,28(sp)
c3c015d4:	afb00018 	sw	s0,24(sp)
c3c015d8:	afbf0020 	sw	ra,32(sp)
c3c015dc:	0cf02f13 	jal	0xc3c0bc4c
c3c015e0:	00808021 	move	s0,a0
c3c015e4:	2c420401 	sltiu	v0,v0,1025
c3c015e8:	10400063 	beqz	v0,0xc3c01778
c3c015ec:	2411ffff 	li	s1,-1
c3c015f0:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c015f4:	00000000 	nop
c3c015f8:	0cf0194d 	jal	0xc3c06534
c3c015fc:	02002021 	move	a0,s0
c3c01600:	1040004e 	beqz	v0,0xc3c0173c
c3c01604:	00408021 	move	s0,v0
c3c01608:	3c06c3c1 	lui	a2,0xc3c1
c3c0160c:	8c440060 	lw	a0,96(v0)
c3c01610:	24c5d1f8 	addiu	a1,a2,-11784
c3c01614:	0cf02e95 	jal	0xc3c0ba54
c3c01618:	24060002 	li	a2,2
c3c0161c:	14400011 	bnez	v0,0xc3c01664
c3c01620:	00000000 	nop
c3c01624:	8e040060 	lw	a0,96(s0)
c3c01628:	8c870004 	lw	a3,4(a0)
c3c0162c:	10e0001d 	beqz	a3,0xc3c016a4
c3c01630:	00002821 	move	a1,zero
c3c01634:	8c980020 	lw	t8,32(a0)
c3c01638:	1300003b 	beqz	t8,0xc3c01728
c3c0163c:	00008821 	move	s1,zero
c3c01640:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01644:	00000000 	nop
c3c01648:	02202021 	move	a0,s1
c3c0164c:	8fbf0020 	lw	ra,32(sp)
c3c01650:	8fb1001c 	lw	s1,28(sp)
c3c01654:	8fb00018 	lw	s0,24(sp)
c3c01658:	00801021 	move	v0,a0
c3c0165c:	03e00008 	jr	ra
c3c01660:	27bd0028 	addiu	sp,sp,40
c3c01664:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c01668:	00000000 	nop
c3c0166c:	24030002 	li	v1,2
c3c01670:	0cf03085 	jal	0xc3c0c214
c3c01674:	ac430000 	sw	v1,0(v0)
c3c01678:	3c1fc3c1 	lui	ra,0xc3c1
c3c0167c:	3c19c3c1 	lui	t9,0xc3c1
c3c01680:	00408021 	move	s0,v0
c3c01684:	27e4d218 	addiu	a0,ra,-11752
c3c01688:	2725c358 	addiu	a1,t9,-15528
c3c0168c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01690:	2406009d 	li	a2,157
c3c01694:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01698:	02002021 	move	a0,s0
c3c0169c:	1000ffe8 	b	0xc3c01640
c3c016a0:	00000000 	nop
c3c016a4:	0cf02fc8 	jal	0xc3c0bf20
c3c016a8:	24060002 	li	a2,2
c3c016ac:	8e030060 	lw	v1,96(s0)
c3c016b0:	8c680010 	lw	t0,16(v1)
c3c016b4:	1900000c 	blez	t0,0xc3c016e8
c3c016b8:	00008821 	move	s1,zero
c3c016bc:	8c6d0008 	lw	t5,8(v1)
c3c016c0:	001160c0 	sll	t4,s1,0x3
c3c016c4:	018d5821 	addu	t3,t4,t5
c3c016c8:	8d640004 	lw	a0,4(t3)
c3c016cc:	0cf00999 	jal	0xc3c02664
c3c016d0:	26310001 	addiu	s1,s1,1
c3c016d4:	8e030060 	lw	v1,96(s0)
c3c016d8:	8c6a0010 	lw	t2,16(v1)
c3c016dc:	022a482a 	slt	t1,s1,t2
c3c016e0:	5520fff7 	bnezl	t1,0xc3c016c0
c3c016e4:	8c6d0008 	lw	t5,8(v1)
c3c016e8:	8c640008 	lw	a0,8(v1)
c3c016ec:	0cf00999 	jal	0xc3c02664
c3c016f0:	00008821 	move	s1,zero
c3c016f4:	8e0f0060 	lw	t7,96(s0)
c3c016f8:	02002021 	move	a0,s0
c3c016fc:	0cf01a87 	jal	0xc3c06a1c
c3c01700:	8de5001c 	lw	a1,28(t7)
c3c01704:	8e0e0060 	lw	t6,96(s0)
c3c01708:	24050001 	li	a1,1
c3c0170c:	8dc4001c 	lw	a0,28(t6)
c3c01710:	0cf0301f 	jal	0xc3c0c07c <stub_OSQDel>
c3c01714:	27a60010 	addiu	a2,sp,16
c3c01718:	0cf019fe 	jal	0xc3c067f8
c3c0171c:	02002021 	move	a0,s0
c3c01720:	1000ffc7 	b	0xc3c01640
c3c01724:	00000000 	nop
c3c01728:	ac900020 	sw	s0,32(a0)
c3c0172c:	0cf01a3c 	jal	0xc3c068f0
c3c01730:	02002021 	move	a0,s0
c3c01734:	1000ffc2 	b	0xc3c01640
c3c01738:	00408821 	move	s1,v0
c3c0173c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c01740:	24100002 	li	s0,2
c3c01744:	0cf03085 	jal	0xc3c0c214
c3c01748:	ac500000 	sw	s0,0(v0)
c3c0174c:	00408021 	move	s0,v0
c3c01750:	3c04c3c1 	lui	a0,0xc3c1
c3c01754:	3c02c3c1 	lui	v0,0xc3c1
c3c01758:	2484d244 	addiu	a0,a0,-11708
c3c0175c:	2445c358 	addiu	a1,v0,-15528
c3c01760:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01764:	240600a4 	li	a2,164
c3c01768:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0176c:	02002021 	move	a0,s0
c3c01770:	1000ffb3 	b	0xc3c01640
c3c01774:	00000000 	nop
c3c01778:	0cf03085 	jal	0xc3c0c214
c3c0177c:	00000000 	nop
c3c01780:	3c05c3c1 	lui	a1,0xc3c1
c3c01784:	3c04c3c1 	lui	a0,0xc3c1
c3c01788:	24a5c358 	addiu	a1,a1,-15528
c3c0178c:	24060068 	li	a2,104
c3c01790:	00408021 	move	s0,v0
c3c01794:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01798:	2484d280 	addiu	a0,a0,-11648
c3c0179c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c017a0:	02002021 	move	a0,s0
c3c017a4:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c017a8:	00000000 	nop
c3c017ac:	2403004e 	li	v1,78
c3c017b0:	2404ffff 	li	a0,-1
c3c017b4:	1000ffa5 	b	0xc3c0164c
c3c017b8:	ac430000 	sw	v1,0(v0)

c3c017bc <pthread_cond_broadcast>:
c3c017bc:	27bdffe0 	addiu	sp,sp,-32
c3c017c0:	afb10014 	sw	s1,20(sp)
c3c017c4:	00808821 	move	s1,a0
c3c017c8:	afb20018 	sw	s2,24(sp)
c3c017cc:	afbf001c 	sw	ra,28(sp)
c3c017d0:	afb00010 	sw	s0,16(sp)
c3c017d4:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c017d8:	00009021 	move	s2,zero
c3c017dc:	1220001e 	beqz	s1,0xc3c01858
c3c017e0:	3c05c3c1 	lui	a1,0xc3c1
c3c017e4:	24a5d3ac 	addiu	a1,a1,-11348
c3c017e8:	02202021 	move	a0,s1
c3c017ec:	0cf02e95 	jal	0xc3c0ba54
c3c017f0:	24060004 	li	a2,4
c3c017f4:	14400018 	bnez	v0,0xc3c01858
c3c017f8:	00000000 	nop
c3c017fc:	8e300028 	lw	s0,40(s1)
c3c01800:	5600000a 	bnezl	s0,0xc3c0182c
c3c01804:	8e22002c 	lw	v0,44(s1)
c3c01808:	10000020 	b	0xc3c0188c
c3c0180c:	00000000 	nop
c3c01810:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01814:	ae27002c 	sw	a3,44(s1)
c3c01818:	0cf03037 	jal	0xc3c0c0dc <stub_OSSemPost>
c3c0181c:	02002021 	move	a0,s0
c3c01820:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c01824:	00000000 	nop
c3c01828:	8e22002c 	lw	v0,44(s1)
c3c0182c:	1c40fff8 	bgtz	v0,0xc3c01810
c3c01830:	2447ffff 	addiu	a3,v0,-1
c3c01834:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01838:	00000000 	nop
c3c0183c:	02401021 	move	v0,s2
c3c01840:	8fbf001c 	lw	ra,28(sp)
c3c01844:	8fb20018 	lw	s2,24(sp)
c3c01848:	8fb10014 	lw	s1,20(sp)
c3c0184c:	8fb00010 	lw	s0,16(sp)
c3c01850:	03e00008 	jr	ra
c3c01854:	27bd0020 	addiu	sp,sp,32
c3c01858:	0cf03085 	jal	0xc3c0c214
c3c0185c:	24120016 	li	s2,22
c3c01860:	00408021 	move	s0,v0
c3c01864:	3c04c3c1 	lui	a0,0xc3c1
c3c01868:	3c02c3c1 	lui	v0,0xc3c1
c3c0186c:	2484d1fc 	addiu	a0,a0,-11780
c3c01870:	2445c364 	addiu	a1,v0,-15516
c3c01874:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01878:	2406004d 	li	a2,77
c3c0187c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01880:	02002021 	move	a0,s0
c3c01884:	1000ffeb 	b	0xc3c01834
c3c01888:	00000000 	nop
c3c0188c:	0cf0302e 	jal	0xc3c0c0b8 <stub_OSSemCreate>
c3c01890:	24040001 	li	a0,1
c3c01894:	10400013 	beqz	v0,0xc3c018e4
c3c01898:	ae220028 	sw	v0,40(s1)
c3c0189c:	00403821 	move	a3,v0
c3c018a0:	26260004 	addiu	a2,s1,4
c3c018a4:	26280024 	addiu	t0,s1,36
c3c018a8:	8ccc0000 	lw	t4,0(a2)
c3c018ac:	8ccb0004 	lw	t3,4(a2)
c3c018b0:	8cca0008 	lw	t2,8(a2)
c3c018b4:	8cc9000c 	lw	t1,12(a2)
c3c018b8:	24c60010 	addiu	a2,a2,16
c3c018bc:	acec0000 	sw	t4,0(a3)
c3c018c0:	aceb0004 	sw	t3,4(a3)
c3c018c4:	acea0008 	sw	t2,8(a3)
c3c018c8:	ace9000c 	sw	t1,12(a3)
c3c018cc:	14c8fff6 	bne	a2,t0,0xc3c018a8
c3c018d0:	24e70010 	addiu	a3,a3,16
c3c018d4:	8cc80000 	lw	t0,0(a2)
c3c018d8:	ace80000 	sw	t0,0(a3)
c3c018dc:	1000ffd2 	b	0xc3c01828
c3c018e0:	8e300028 	lw	s0,40(s1)
c3c018e4:	0cf03085 	jal	0xc3c0c214
c3c018e8:	00000000 	nop
c3c018ec:	3c03c3c1 	lui	v1,0xc3c1
c3c018f0:	3c06c3c1 	lui	a2,0xc3c1
c3c018f4:	24c5c364 	addiu	a1,a2,-15516
c3c018f8:	2464d3b4 	addiu	a0,v1,-11340
c3c018fc:	2406005a 	li	a2,90
c3c01900:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01904:	00408821 	move	s1,v0
c3c01908:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0190c:	02202021 	move	a0,s1
c3c01910:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01914:	00000000 	nop
c3c01918:	1000ffc9 	b	0xc3c01840
c3c0191c:	2402000b 	li	v0,11

c3c01920 <pthread_cond_destroy>:
c3c01920:	27bdffd8 	addiu	sp,sp,-40
c3c01924:	afb1001c 	sw	s1,28(sp)
c3c01928:	afb00018 	sw	s0,24(sp)
c3c0192c:	afbf0020 	sw	ra,32(sp)
c3c01930:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c01934:	00808021 	move	s0,a0
c3c01938:	3c05c3c1 	lui	a1,0xc3c1
c3c0193c:	00008821 	move	s1,zero
c3c01940:	24a5d3ac 	addiu	a1,a1,-11348
c3c01944:	02002021 	move	a0,s0
c3c01948:	12000011 	beqz	s0,0xc3c01990
c3c0194c:	24060004 	li	a2,4
c3c01950:	0cf02e95 	jal	0xc3c0ba54
c3c01954:	00000000 	nop
c3c01958:	1440000d 	bnez	v0,0xc3c01990
c3c0195c:	00002821 	move	a1,zero
c3c01960:	8e030028 	lw	v1,40(s0)
c3c01964:	27a60010 	addiu	a2,sp,16
c3c01968:	1460001c 	bnez	v1,0xc3c019dc
c3c0196c:	00602021 	move	a0,v1
c3c01970:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01974:	00000000 	nop
c3c01978:	8fbf0020 	lw	ra,32(sp)
c3c0197c:	8fb1001c 	lw	s1,28(sp)
c3c01980:	8fb00018 	lw	s0,24(sp)
c3c01984:	00001021 	move	v0,zero
c3c01988:	03e00008 	jr	ra
c3c0198c:	27bd0028 	addiu	sp,sp,40
c3c01990:	0cf03085 	jal	0xc3c0c214
c3c01994:	24110016 	li	s1,22
c3c01998:	00408021 	move	s0,v0
c3c0199c:	3c04c3c1 	lui	a0,0xc3c1
c3c019a0:	3c02c3c1 	lui	v0,0xc3c1
c3c019a4:	2484d1fc 	addiu	a0,a0,-11780
c3c019a8:	2445c37c 	addiu	a1,v0,-15492
c3c019ac:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c019b0:	2406004f 	li	a2,79
c3c019b4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c019b8:	02002021 	move	a0,s0
c3c019bc:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c019c0:	00000000 	nop
c3c019c4:	02201021 	move	v0,s1
c3c019c8:	8fbf0020 	lw	ra,32(sp)
c3c019cc:	8fb1001c 	lw	s1,28(sp)
c3c019d0:	8fb00018 	lw	s0,24(sp)
c3c019d4:	03e00008 	jr	ra
c3c019d8:	27bd0028 	addiu	sp,sp,40
c3c019dc:	0cf03031 	jal	0xc3c0c0c4 <stub_OSSemDel>
c3c019e0:	00000000 	nop
c3c019e4:	93a80010 	lbu	t0,16(sp)
c3c019e8:	24070008 	li	a3,8
c3c019ec:	02002021 	move	a0,s0
c3c019f0:	00002821 	move	a1,zero
c3c019f4:	11070005 	beq	t0,a3,0xc3c01a0c
c3c019f8:	24060004 	li	a2,4
c3c019fc:	0cf02fc8 	jal	0xc3c0bf20
c3c01a00:	00000000 	nop
c3c01a04:	1000ffed 	b	0xc3c019bc
c3c01a08:	00000000 	nop
c3c01a0c:	1000ffeb 	b	0xc3c019bc
c3c01a10:	24110010 	li	s1,16

c3c01a14 <pthread_cond_init>:
c3c01a14:	27bdffa0 	addiu	sp,sp,-96
c3c01a18:	3c02c3c1 	lui	v0,0xc3c1
c3c01a1c:	afb20058 	sw	s2,88(sp)
c3c01a20:	2446c3a8 	addiu	a2,v0,-15448
c3c01a24:	27b20010 	addiu	s2,sp,16
c3c01a28:	afb10054 	sw	s1,84(sp)
c3c01a2c:	afb00050 	sw	s0,80(sp)
c3c01a30:	afbf005c 	sw	ra,92(sp)
c3c01a34:	00808821 	move	s1,a0
c3c01a38:	00a08021 	move	s0,a1
c3c01a3c:	02403821 	move	a3,s2
c3c01a40:	24c80030 	addiu	t0,a2,48
c3c01a44:	8cc90000 	lw	t1,0(a2)
c3c01a48:	8cc30004 	lw	v1,4(a2)
c3c01a4c:	8cc40008 	lw	a0,8(a2)
c3c01a50:	8cc5000c 	lw	a1,12(a2)
c3c01a54:	24c60010 	addiu	a2,a2,16
c3c01a58:	ace90000 	sw	t1,0(a3)
c3c01a5c:	ace30004 	sw	v1,4(a3)
c3c01a60:	ace40008 	sw	a0,8(a3)
c3c01a64:	ace5000c 	sw	a1,12(a3)
c3c01a68:	14c8fff6 	bne	a2,t0,0xc3c01a44
c3c01a6c:	24e70010 	addiu	a3,a3,16
c3c01a70:	8cca0004 	lw	t2,4(a2)
c3c01a74:	8cc80000 	lw	t0,0(a2)
c3c01a78:	acea0004 	sw	t2,4(a3)
c3c01a7c:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c01a80:	ace80000 	sw	t0,0(a3)
c3c01a84:	12200032 	beqz	s1,0xc3c01b50
c3c01a88:	3c0bc3c1 	lui	t3,0xc3c1
c3c01a8c:	2565d3ac 	addiu	a1,t3,-11348
c3c01a90:	02202021 	move	a0,s1
c3c01a94:	0cf02e95 	jal	0xc3c0ba54
c3c01a98:	24060004 	li	a2,4
c3c01a9c:	10400060 	beqz	v0,0xc3c01c20
c3c01aa0:	02403821 	move	a3,s2
c3c01aa4:	02203021 	move	a2,s1
c3c01aa8:	27a80040 	addiu	t0,sp,64
c3c01aac:	8cf80000 	lw	t8,0(a3)
c3c01ab0:	8cf20004 	lw	s2,4(a3)
c3c01ab4:	8cef0008 	lw	t7,8(a3)
c3c01ab8:	8cee000c 	lw	t6,12(a3)
c3c01abc:	24e70010 	addiu	a3,a3,16
c3c01ac0:	acd80000 	sw	t8,0(a2)
c3c01ac4:	acd20004 	sw	s2,4(a2)
c3c01ac8:	accf0008 	sw	t7,8(a2)
c3c01acc:	acce000c 	sw	t6,12(a2)
c3c01ad0:	14e8fff6 	bne	a3,t0,0xc3c01aac
c3c01ad4:	24c60010 	addiu	a2,a2,16
c3c01ad8:	8cff0004 	lw	ra,4(a3)
c3c01adc:	8cf90000 	lw	t9,0(a3)
c3c01ae0:	acdf0004 	sw	ra,4(a2)
c3c01ae4:	1200002e 	beqz	s0,0xc3c01ba0
c3c01ae8:	acd90000 	sw	t9,0(a2)
c3c01aec:	3c04636f 	lui	a0,0x636f
c3c01af0:	8e050000 	lw	a1,0(s0)
c3c01af4:	34826174 	ori	v0,a0,0x6174
c3c01af8:	14a20020 	bne	a1,v0,0xc3c01b7c
c3c01afc:	00000000 	nop
c3c01b00:	8e030004 	lw	v1,4(s0)
c3c01b04:	28690002 	slti	t1,v1,2
c3c01b08:	1120002a 	beqz	t1,0xc3c01bb4
c3c01b0c:	00000000 	nop
c3c01b10:	8e080000 	lw	t0,0(s0)
c3c01b14:	24040001 	li	a0,1
c3c01b18:	ae230034 	sw	v1,52(s1)
c3c01b1c:	0cf0302e 	jal	0xc3c0c0b8 <stub_OSSemCreate>
c3c01b20:	ae280030 	sw	t0,48(s1)
c3c01b24:	1040002f 	beqz	v0,0xc3c01be4
c3c01b28:	ae220028 	sw	v0,40(s1)
c3c01b2c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01b30:	ae20002c 	sw	zero,44(s1)
c3c01b34:	00001021 	move	v0,zero
c3c01b38:	8fbf005c 	lw	ra,92(sp)
c3c01b3c:	8fb20058 	lw	s2,88(sp)
c3c01b40:	8fb10054 	lw	s1,84(sp)
c3c01b44:	8fb00050 	lw	s0,80(sp)
c3c01b48:	03e00008 	jr	ra
c3c01b4c:	27bd0060 	addiu	sp,sp,96
c3c01b50:	0cf03085 	jal	0xc3c0c214
c3c01b54:	00000000 	nop
c3c01b58:	3c07c3c1 	lui	a3,0xc3c1
c3c01b5c:	3c06c3c1 	lui	a2,0xc3c1
c3c01b60:	24c4d1fc 	addiu	a0,a2,-11780
c3c01b64:	00408021 	move	s0,v0
c3c01b68:	24e5c394 	addiu	a1,a3,-15468
c3c01b6c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01b70:	2406009e 	li	a2,158
c3c01b74:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01b78:	02002021 	move	a0,s0
c3c01b7c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01b80:	00000000 	nop
c3c01b84:	8fbf005c 	lw	ra,92(sp)
c3c01b88:	8fb20058 	lw	s2,88(sp)
c3c01b8c:	8fb10054 	lw	s1,84(sp)
c3c01b90:	8fb00050 	lw	s0,80(sp)
c3c01b94:	24020016 	li	v0,22
c3c01b98:	03e00008 	jr	ra
c3c01b9c:	27bd0060 	addiu	sp,sp,96
c3c01ba0:	27b00048 	addiu	s0,sp,72
c3c01ba4:	0cf008c2 	jal	0xc3c02308 <pthread_condattr_init>
c3c01ba8:	02002021 	move	a0,s0
c3c01bac:	1000ffd5 	b	0xc3c01b04
c3c01bb0:	8e030004 	lw	v1,4(s0)
c3c01bb4:	0cf03085 	jal	0xc3c0c214
c3c01bb8:	3c11c3c1 	lui	s1,0xc3c1
c3c01bbc:	3c03c3c1 	lui	v1,0xc3c1
c3c01bc0:	00408021 	move	s0,v0
c3c01bc4:	2624d1fc 	addiu	a0,s1,-11780
c3c01bc8:	2465c394 	addiu	a1,v1,-15468
c3c01bcc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01bd0:	240600bc 	li	a2,188
c3c01bd4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01bd8:	02002021 	move	a0,s0
c3c01bdc:	1000ffe7 	b	0xc3c01b7c
c3c01be0:	00000000 	nop
c3c01be4:	0cf03085 	jal	0xc3c0c214
c3c01be8:	00000000 	nop
c3c01bec:	3c0ac3c1 	lui	t2,0xc3c1
c3c01bf0:	3c06c3c1 	lui	a2,0xc3c1
c3c01bf4:	24c5c394 	addiu	a1,a2,-15468
c3c01bf8:	2544d3b4 	addiu	a0,t2,-11340
c3c01bfc:	240600cb 	li	a2,203
c3c01c00:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01c04:	00408021 	move	s0,v0
c3c01c08:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01c0c:	02002021 	move	a0,s0
c3c01c10:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01c14:	00000000 	nop
c3c01c18:	1000ffc7 	b	0xc3c01b38
c3c01c1c:	2402000b 	li	v0,11
c3c01c20:	0cf03085 	jal	0xc3c0c214
c3c01c24:	00000000 	nop
c3c01c28:	3c0dc3c1 	lui	t5,0xc3c1
c3c01c2c:	3c0cc3c1 	lui	t4,0xc3c1
c3c01c30:	2584d3d8 	addiu	a0,t4,-11304
c3c01c34:	25a5c394 	addiu	a1,t5,-15468
c3c01c38:	240600a5 	li	a2,165
c3c01c3c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01c40:	00408021 	move	s0,v0
c3c01c44:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01c48:	02002021 	move	a0,s0
c3c01c4c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01c50:	00000000 	nop
c3c01c54:	1000ffb8 	b	0xc3c01b38
c3c01c58:	24020010 	li	v0,16

c3c01c5c <pthread_cond_signal>:
c3c01c5c:	27bdffe0 	addiu	sp,sp,-32
c3c01c60:	afb10014 	sw	s1,20(sp)
c3c01c64:	00808821 	move	s1,a0
c3c01c68:	afb20018 	sw	s2,24(sp)
c3c01c6c:	afbf001c 	sw	ra,28(sp)
c3c01c70:	afb00010 	sw	s0,16(sp)
c3c01c74:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c01c78:	00009021 	move	s2,zero
c3c01c7c:	1220001c 	beqz	s1,0xc3c01cf0
c3c01c80:	3c05c3c1 	lui	a1,0xc3c1
c3c01c84:	24a5d3ac 	addiu	a1,a1,-11348
c3c01c88:	02202021 	move	a0,s1
c3c01c8c:	0cf02e95 	jal	0xc3c0ba54
c3c01c90:	24060004 	li	a2,4
c3c01c94:	14400016 	bnez	v0,0xc3c01cf0
c3c01c98:	00000000 	nop
c3c01c9c:	8e300028 	lw	s0,40(s1)
c3c01ca0:	12000020 	beqz	s0,0xc3c01d24
c3c01ca4:	00000000 	nop
c3c01ca8:	8e22002c 	lw	v0,44(s1)
c3c01cac:	18400007 	blez	v0,0xc3c01ccc
c3c01cb0:	2447ffff 	addiu	a3,v0,-1
c3c01cb4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01cb8:	ae27002c 	sw	a3,44(s1)
c3c01cbc:	0cf03037 	jal	0xc3c0c0dc <stub_OSSemPost>
c3c01cc0:	02002021 	move	a0,s0
c3c01cc4:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c01cc8:	00000000 	nop
c3c01ccc:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01cd0:	00000000 	nop
c3c01cd4:	02401021 	move	v0,s2
c3c01cd8:	8fbf001c 	lw	ra,28(sp)
c3c01cdc:	8fb20018 	lw	s2,24(sp)
c3c01ce0:	8fb10014 	lw	s1,20(sp)
c3c01ce4:	8fb00010 	lw	s0,16(sp)
c3c01ce8:	03e00008 	jr	ra
c3c01cec:	27bd0020 	addiu	sp,sp,32
c3c01cf0:	0cf03085 	jal	0xc3c0c214
c3c01cf4:	24120016 	li	s2,22
c3c01cf8:	00408021 	move	s0,v0
c3c01cfc:	3c04c3c1 	lui	a0,0xc3c1
c3c01d00:	3c02c3c1 	lui	v0,0xc3c1
c3c01d04:	2484d1fc 	addiu	a0,a0,-11780
c3c01d08:	2445c3e0 	addiu	a1,v0,-15392
c3c01d0c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01d10:	2406004d 	li	a2,77
c3c01d14:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01d18:	02002021 	move	a0,s0
c3c01d1c:	1000ffeb 	b	0xc3c01ccc
c3c01d20:	00000000 	nop
c3c01d24:	0cf0302e 	jal	0xc3c0c0b8 <stub_OSSemCreate>
c3c01d28:	24040001 	li	a0,1
c3c01d2c:	10400013 	beqz	v0,0xc3c01d7c
c3c01d30:	ae220028 	sw	v0,40(s1)
c3c01d34:	00403821 	move	a3,v0
c3c01d38:	26260004 	addiu	a2,s1,4
c3c01d3c:	26280024 	addiu	t0,s1,36
c3c01d40:	8ccc0000 	lw	t4,0(a2)
c3c01d44:	8ccb0004 	lw	t3,4(a2)
c3c01d48:	8cca0008 	lw	t2,8(a2)
c3c01d4c:	8cc9000c 	lw	t1,12(a2)
c3c01d50:	24c60010 	addiu	a2,a2,16
c3c01d54:	acec0000 	sw	t4,0(a3)
c3c01d58:	aceb0004 	sw	t3,4(a3)
c3c01d5c:	acea0008 	sw	t2,8(a3)
c3c01d60:	ace9000c 	sw	t1,12(a3)
c3c01d64:	14c8fff6 	bne	a2,t0,0xc3c01d40
c3c01d68:	24e70010 	addiu	a3,a3,16
c3c01d6c:	8cc80000 	lw	t0,0(a2)
c3c01d70:	ace80000 	sw	t0,0(a3)
c3c01d74:	1000ffcc 	b	0xc3c01ca8
c3c01d78:	8e300028 	lw	s0,40(s1)
c3c01d7c:	0cf03085 	jal	0xc3c0c214
c3c01d80:	00000000 	nop
c3c01d84:	3c03c3c1 	lui	v1,0xc3c1
c3c01d88:	3c06c3c1 	lui	a2,0xc3c1
c3c01d8c:	24c5c3e0 	addiu	a1,a2,-15392
c3c01d90:	2464d3b4 	addiu	a0,v1,-11340
c3c01d94:	2406005a 	li	a2,90
c3c01d98:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01d9c:	00408821 	move	s1,v0
c3c01da0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01da4:	02202021 	move	a0,s1
c3c01da8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01dac:	00000000 	nop
c3c01db0:	1000ffc9 	b	0xc3c01cd8
c3c01db4:	2402000b 	li	v0,11

c3c01db8 <pthread_cond_timedwait>:
c3c01db8:	27bdffd0 	addiu	sp,sp,-48
c3c01dbc:	afb1001c 	sw	s1,28(sp)
c3c01dc0:	00808821 	move	s1,a0
c3c01dc4:	afb30024 	sw	s3,36(sp)
c3c01dc8:	afb00018 	sw	s0,24(sp)
c3c01dcc:	afbf0028 	sw	ra,40(sp)
c3c01dd0:	afb20020 	sw	s2,32(sp)
c3c01dd4:	00a09821 	move	s3,a1
c3c01dd8:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c01ddc:	00c08021 	move	s0,a2
c3c01de0:	12200045 	beqz	s1,0xc3c01ef8
c3c01de4:	3c05c3c1 	lui	a1,0xc3c1
c3c01de8:	24a5d3ac 	addiu	a1,a1,-11348
c3c01dec:	02202021 	move	a0,s1
c3c01df0:	0cf02e95 	jal	0xc3c0ba54
c3c01df4:	24060004 	li	a2,4
c3c01df8:	1440003f 	bnez	v0,0xc3c01ef8
c3c01dfc:	00000000 	nop
c3c01e00:	1260003d 	beqz	s3,0xc3c01ef8
c3c01e04:	3c02c3c1 	lui	v0,0xc3c1
c3c01e08:	2445d3f4 	addiu	a1,v0,-11276
c3c01e0c:	02602021 	move	a0,s3
c3c01e10:	0cf02e95 	jal	0xc3c0ba54
c3c01e14:	24060004 	li	a2,4
c3c01e18:	14400037 	bnez	v0,0xc3c01ef8
c3c01e1c:	00000000 	nop
c3c01e20:	8e68003c 	lw	t0,60(s3)
c3c01e24:	2507ffff 	addiu	a3,t0,-1
c3c01e28:	2ce60002 	sltiu	a2,a3,2
c3c01e2c:	14c0003f 	bnez	a2,0xc3c01f2c
c3c01e30:	00000000 	nop
c3c01e34:	8e320028 	lw	s2,40(s1)
c3c01e38:	12400051 	beqz	s2,0xc3c01f80
c3c01e3c:	00000000 	nop
c3c01e40:	8e040004 	lw	a0,4(s0)
c3c01e44:	3c026b5f 	lui	v0,0x6b5f
c3c01e48:	3445ca6b 	ori	a1,v0,0xca6b
c3c01e4c:	00850019 	multu	a0,a1
c3c01e50:	240b0064 	li	t3,100
c3c01e54:	0000f810 	mfhi	ra
c3c01e58:	3c1851eb 	lui	t8,0x51eb
c3c01e5c:	001fcd82 	srl	t9,ra,0x16
c3c01e60:	732b7802 	mul	t7,t9,t3
c3c01e64:	370e851f 	ori	t6,t8,0x851f
c3c01e68:	8e0c0000 	lw	t4,0(s0)
c3c01e6c:	01ee0019 	multu	t7,t6
c3c01e70:	8e28002c 	lw	t0,44(s1)
c3c01e74:	00006810 	mfhi	t5
c3c01e78:	718b5002 	mul	t2,t4,t3
c3c01e7c:	000d4942 	srl	t1,t5,0x5
c3c01e80:	01498021 	addu	s0,t2,t1
c3c01e84:	25070001 	addiu	a3,t0,1
c3c01e88:	0004182b 	sltu	v1,zero,a0
c3c01e8c:	ae27002c 	sw	a3,44(s1)
c3c01e90:	3a060000 	xori	a2,s0,0x0
c3c01e94:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01e98:	0066800a 	movz	s0,v1,a2
c3c01e9c:	0cf00bb9 	jal	0xc3c02ee4 <pthread_mutex_unlock>
c3c01ea0:	02602021 	move	a0,s3
c3c01ea4:	3205ffff 	andi	a1,s0,0xffff
c3c01ea8:	27a60010 	addiu	a2,sp,16
c3c01eac:	0cf03034 	jal	0xc3c0c0d0 <stub_OSSemPend>
c3c01eb0:	02402021 	move	a0,s2
c3c01eb4:	0cf00aaf 	jal	0xc3c02abc <pthread_mutex_lock>
c3c01eb8:	02602021 	move	a0,s3
c3c01ebc:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c01ec0:	24100091 	li	s0,145
c3c01ec4:	93a20010 	lbu	v0,16(sp)
c3c01ec8:	3853000a 	xori	s3,v0,0xa
c3c01ecc:	0013800b 	movn	s0,zero,s3
c3c01ed0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01ed4:	00000000 	nop
c3c01ed8:	02001021 	move	v0,s0
c3c01edc:	8fbf0028 	lw	ra,40(sp)
c3c01ee0:	8fb30024 	lw	s3,36(sp)
c3c01ee4:	8fb20020 	lw	s2,32(sp)
c3c01ee8:	8fb1001c 	lw	s1,28(sp)
c3c01eec:	8fb00018 	lw	s0,24(sp)
c3c01ef0:	03e00008 	jr	ra
c3c01ef4:	27bd0030 	addiu	sp,sp,48
c3c01ef8:	0cf03085 	jal	0xc3c0c214
c3c01efc:	00000000 	nop
c3c01f00:	3c03c3c1 	lui	v1,0xc3c1
c3c01f04:	3c04c3c1 	lui	a0,0xc3c1
c3c01f08:	00408021 	move	s0,v0
c3c01f0c:	2484d1fc 	addiu	a0,a0,-11780
c3c01f10:	2465c3f4 	addiu	a1,v1,-15372
c3c01f14:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01f18:	24060062 	li	a2,98
c3c01f1c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01f20:	02002021 	move	a0,s0
c3c01f24:	1000ffea 	b	0xc3c01ed0
c3c01f28:	24100016 	li	s0,22
c3c01f2c:	0cf01397 	jal	0xc3c04e5c <libc_sys_api_63>
c3c01f30:	27a40014 	addiu	a0,sp,20
c3c01f34:	8e6a0030 	lw	t2,48(s3)
c3c01f38:	8fa90014 	lw	t1,20(sp)
c3c01f3c:	5149ffbe 	beql	t2,t1,0xc3c01e38
c3c01f40:	8e320028 	lw	s2,40(s1)
c3c01f44:	0cf03085 	jal	0xc3c0c214
c3c01f48:	00000000 	nop
c3c01f4c:	3c0cc3c1 	lui	t4,0xc3c1
c3c01f50:	3c0bc3c1 	lui	t3,0xc3c1
c3c01f54:	2564d3fc 	addiu	a0,t3,-11268
c3c01f58:	2585c3f4 	addiu	a1,t4,-15372
c3c01f5c:	24060078 	li	a2,120
c3c01f60:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01f64:	00408821 	move	s1,v0
c3c01f68:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c01f6c:	02202021 	move	a0,s1
c3c01f70:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c01f74:	00000000 	nop
c3c01f78:	1000ffd8 	b	0xc3c01edc
c3c01f7c:	24020001 	li	v0,1
c3c01f80:	0cf0302e 	jal	0xc3c0c0b8 <stub_OSSemCreate>
c3c01f84:	24040001 	li	a0,1
c3c01f88:	10400013 	beqz	v0,0xc3c01fd8
c3c01f8c:	ae220028 	sw	v0,40(s1)
c3c01f90:	00403821 	move	a3,v0
c3c01f94:	26260004 	addiu	a2,s1,4
c3c01f98:	26280024 	addiu	t0,s1,36
c3c01f9c:	8cdf0000 	lw	ra,0(a2)
c3c01fa0:	8cd90004 	lw	t9,4(a2)
c3c01fa4:	8cd80008 	lw	t8,8(a2)
c3c01fa8:	8ccf000c 	lw	t7,12(a2)
c3c01fac:	24c60010 	addiu	a2,a2,16
c3c01fb0:	acff0000 	sw	ra,0(a3)
c3c01fb4:	acf90004 	sw	t9,4(a3)
c3c01fb8:	acf80008 	sw	t8,8(a3)
c3c01fbc:	acef000c 	sw	t7,12(a3)
c3c01fc0:	14c8fff6 	bne	a2,t0,0xc3c01f9c
c3c01fc4:	24e70010 	addiu	a3,a3,16
c3c01fc8:	8cc50000 	lw	a1,0(a2)
c3c01fcc:	ace50000 	sw	a1,0(a3)
c3c01fd0:	1000ff9b 	b	0xc3c01e40
c3c01fd4:	8e320028 	lw	s2,40(s1)
c3c01fd8:	0cf03085 	jal	0xc3c0c214
c3c01fdc:	00000000 	nop
c3c01fe0:	3c0ec3c1 	lui	t6,0xc3c1
c3c01fe4:	3c0dc3c1 	lui	t5,0xc3c1
c3c01fe8:	25a4d3b4 	addiu	a0,t5,-11340
c3c01fec:	25c5c3f4 	addiu	a1,t6,-15372
c3c01ff0:	24060084 	li	a2,132
c3c01ff4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c01ff8:	00409021 	move	s2,v0
c3c01ffc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02000:	02402021 	move	a0,s2
c3c02004:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c02008:	00000000 	nop
c3c0200c:	1000ffb3 	b	0xc3c01edc
c3c02010:	2402000b 	li	v0,11

c3c02014 <pthread_cond_wait>:
c3c02014:	27bdffd0 	addiu	sp,sp,-48
c3c02018:	afb00018 	sw	s0,24(sp)
c3c0201c:	00808021 	move	s0,a0
c3c02020:	afb30024 	sw	s3,36(sp)
c3c02024:	afb20020 	sw	s2,32(sp)
c3c02028:	afbf0028 	sw	ra,40(sp)
c3c0202c:	afb1001c 	sw	s1,28(sp)
c3c02030:	00a09021 	move	s2,a1
c3c02034:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c02038:	00009821 	move	s3,zero
c3c0203c:	12000044 	beqz	s0,0xc3c02150
c3c02040:	3c05c3c1 	lui	a1,0xc3c1
c3c02044:	24a5d3ac 	addiu	a1,a1,-11348
c3c02048:	02002021 	move	a0,s0
c3c0204c:	0cf02e95 	jal	0xc3c0ba54
c3c02050:	24060004 	li	a2,4
c3c02054:	1440003e 	bnez	v0,0xc3c02150
c3c02058:	00000000 	nop
c3c0205c:	1240003c 	beqz	s2,0xc3c02150
c3c02060:	3c02c3c1 	lui	v0,0xc3c1
c3c02064:	2445d3f4 	addiu	a1,v0,-11276
c3c02068:	02402021 	move	a0,s2
c3c0206c:	0cf02e95 	jal	0xc3c0ba54
c3c02070:	24060004 	li	a2,4
c3c02074:	14400036 	bnez	v0,0xc3c02150
c3c02078:	00000000 	nop
c3c0207c:	8e48003c 	lw	t0,60(s2)
c3c02080:	2507ffff 	addiu	a3,t0,-1
c3c02084:	2ce60002 	sltiu	a2,a3,2
c3c02088:	14c0003e 	bnez	a2,0xc3c02184
c3c0208c:	00000000 	nop
c3c02090:	8e110028 	lw	s1,40(s0)
c3c02094:	56200017 	bnezl	s1,0xc3c020f4
c3c02098:	8e03002c 	lw	v1,44(s0)
c3c0209c:	0cf0302e 	jal	0xc3c0c0b8 <stub_OSSemCreate>
c3c020a0:	24040001 	li	a0,1
c3c020a4:	1040004c 	beqz	v0,0xc3c021d8
c3c020a8:	ae020028 	sw	v0,40(s0)
c3c020ac:	00403821 	move	a3,v0
c3c020b0:	26060004 	addiu	a2,s0,4
c3c020b4:	26080024 	addiu	t0,s0,36
c3c020b8:	8cdf0000 	lw	ra,0(a2)
c3c020bc:	8cd90004 	lw	t9,4(a2)
c3c020c0:	8cd80008 	lw	t8,8(a2)
c3c020c4:	8ccf000c 	lw	t7,12(a2)
c3c020c8:	24c60010 	addiu	a2,a2,16
c3c020cc:	acff0000 	sw	ra,0(a3)
c3c020d0:	acf90004 	sw	t9,4(a3)
c3c020d4:	acf80008 	sw	t8,8(a3)
c3c020d8:	acef000c 	sw	t7,12(a3)
c3c020dc:	14c8fff6 	bne	a2,t0,0xc3c020b8
c3c020e0:	24e70010 	addiu	a3,a3,16
c3c020e4:	8cc50000 	lw	a1,0(a2)
c3c020e8:	ace50000 	sw	a1,0(a3)
c3c020ec:	8e110028 	lw	s1,40(s0)
c3c020f0:	8e03002c 	lw	v1,44(s0)
c3c020f4:	24620001 	addiu	v0,v1,1
c3c020f8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c020fc:	ae02002c 	sw	v0,44(s0)
c3c02100:	0cf00bb9 	jal	0xc3c02ee4 <pthread_mutex_unlock>
c3c02104:	02402021 	move	a0,s2
c3c02108:	02202021 	move	a0,s1
c3c0210c:	00002821 	move	a1,zero
c3c02110:	0cf03034 	jal	0xc3c0c0d0 <stub_OSSemPend>
c3c02114:	27a60010 	addiu	a2,sp,16
c3c02118:	0cf00aaf 	jal	0xc3c02abc <pthread_mutex_lock>
c3c0211c:	02402021 	move	a0,s2
c3c02120:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c02124:	00000000 	nop
c3c02128:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0212c:	00000000 	nop
c3c02130:	02601021 	move	v0,s3
c3c02134:	8fbf0028 	lw	ra,40(sp)
c3c02138:	8fb30024 	lw	s3,36(sp)
c3c0213c:	8fb20020 	lw	s2,32(sp)
c3c02140:	8fb1001c 	lw	s1,28(sp)
c3c02144:	8fb00018 	lw	s0,24(sp)
c3c02148:	03e00008 	jr	ra
c3c0214c:	27bd0030 	addiu	sp,sp,48
c3c02150:	0cf03085 	jal	0xc3c0c214
c3c02154:	24130016 	li	s3,22
c3c02158:	3c03c3c1 	lui	v1,0xc3c1
c3c0215c:	3c04c3c1 	lui	a0,0xc3c1
c3c02160:	00408021 	move	s0,v0
c3c02164:	2484d1fc 	addiu	a0,a0,-11780
c3c02168:	2465c40c 	addiu	a1,v1,-15348
c3c0216c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02170:	24060051 	li	a2,81
c3c02174:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02178:	02002021 	move	a0,s0
c3c0217c:	1000ffea 	b	0xc3c02128
c3c02180:	00000000 	nop
c3c02184:	0cf01397 	jal	0xc3c04e5c <libc_sys_api_63>
c3c02188:	27a40014 	addiu	a0,sp,20
c3c0218c:	8e4a0030 	lw	t2,48(s2)
c3c02190:	8fa90014 	lw	t1,20(sp)
c3c02194:	5149ffbf 	beql	t2,t1,0xc3c02094
c3c02198:	8e110028 	lw	s1,40(s0)
c3c0219c:	0cf03085 	jal	0xc3c0c214
c3c021a0:	00000000 	nop
c3c021a4:	3c0cc3c1 	lui	t4,0xc3c1
c3c021a8:	3c0bc3c1 	lui	t3,0xc3c1
c3c021ac:	2564d3fc 	addiu	a0,t3,-11268
c3c021b0:	2585c40c 	addiu	a1,t4,-15348
c3c021b4:	2406005e 	li	a2,94
c3c021b8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c021bc:	00408821 	move	s1,v0
c3c021c0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c021c4:	02202021 	move	a0,s1
c3c021c8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c021cc:	00000000 	nop
c3c021d0:	1000ffd8 	b	0xc3c02134
c3c021d4:	24020001 	li	v0,1
c3c021d8:	0cf03085 	jal	0xc3c0c214
c3c021dc:	00000000 	nop
c3c021e0:	3c0ec3c1 	lui	t6,0xc3c1
c3c021e4:	3c0dc3c1 	lui	t5,0xc3c1
c3c021e8:	25a4d3b4 	addiu	a0,t5,-11340
c3c021ec:	25c5c40c 	addiu	a1,t6,-15348
c3c021f0:	2406006a 	li	a2,106
c3c021f4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c021f8:	00409021 	move	s2,v0
c3c021fc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02200:	02402021 	move	a0,s2
c3c02204:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c02208:	00000000 	nop
c3c0220c:	1000ffc9 	b	0xc3c02134
c3c02210:	2402000b 	li	v0,11

c3c02214 <pthread_condattr_destroy>:
c3c02214:	27bdffe8 	addiu	sp,sp,-24
c3c02218:	afbf0014 	sw	ra,20(sp)
c3c0221c:	10800006 	beqz	a0,0xc3c02238
c3c02220:	afb00010 	sw	s0,16(sp)
c3c02224:	8c830000 	lw	v1,0(a0)
c3c02228:	3c05636f 	lui	a1,0x636f
c3c0222c:	34a26174 	ori	v0,a1,0x6174
c3c02230:	1062000d 	beq	v1,v0,0xc3c02268
c3c02234:	00002021 	move	a0,zero
c3c02238:	0cf03085 	jal	0xc3c0c214
c3c0223c:	00000000 	nop
c3c02240:	3c06c3c1 	lui	a2,0xc3c1
c3c02244:	3c04c3c1 	lui	a0,0xc3c1
c3c02248:	24c5c420 	addiu	a1,a2,-15328
c3c0224c:	00408021 	move	s0,v0
c3c02250:	2484d1fc 	addiu	a0,a0,-11780
c3c02254:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02258:	24060048 	li	a2,72
c3c0225c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02260:	02002021 	move	a0,s0
c3c02264:	24040016 	li	a0,22
c3c02268:	8fbf0014 	lw	ra,20(sp)
c3c0226c:	8fb00010 	lw	s0,16(sp)
c3c02270:	00801021 	move	v0,a0
c3c02274:	03e00008 	jr	ra
c3c02278:	27bd0018 	addiu	sp,sp,24

c3c0227c <pthread_condattr_getpshared>:
c3c0227c:	27bdffe8 	addiu	sp,sp,-24
c3c02280:	afbf0014 	sw	ra,20(sp)
c3c02284:	10800006 	beqz	a0,0xc3c022a0
c3c02288:	afb00010 	sw	s0,16(sp)
c3c0228c:	3c06636f 	lui	a2,0x636f
c3c02290:	8c830000 	lw	v1,0(a0)
c3c02294:	34c26174 	ori	v0,a2,0x6174
c3c02298:	50620012 	beql	v1,v0,0xc3c022e4
c3c0229c:	8c830004 	lw	v1,4(a0)
c3c022a0:	0cf03085 	jal	0xc3c0c214
c3c022a4:	00000000 	nop
c3c022a8:	3c07c3c1 	lui	a3,0xc3c1
c3c022ac:	3c05c3c1 	lui	a1,0xc3c1
c3c022b0:	00408021 	move	s0,v0
c3c022b4:	24e4d1fc 	addiu	a0,a3,-11780
c3c022b8:	24060053 	li	a2,83
c3c022bc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c022c0:	24a5c43c 	addiu	a1,a1,-15300
c3c022c4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c022c8:	02002021 	move	a0,s0
c3c022cc:	24060016 	li	a2,22
c3c022d0:	8fbf0014 	lw	ra,20(sp)
c3c022d4:	8fb00010 	lw	s0,16(sp)
c3c022d8:	00c01021 	move	v0,a2
c3c022dc:	03e00008 	jr	ra
c3c022e0:	27bd0018 	addiu	sp,sp,24
c3c022e4:	2c640002 	sltiu	a0,v1,2
c3c022e8:	1080ffed 	beqz	a0,0xc3c022a0
c3c022ec:	00003021 	move	a2,zero
c3c022f0:	8fbf0014 	lw	ra,20(sp)
c3c022f4:	8fb00010 	lw	s0,16(sp)
c3c022f8:	00c01021 	move	v0,a2
c3c022fc:	27bd0018 	addiu	sp,sp,24
c3c02300:	03e00008 	jr	ra
c3c02304:	aca30000 	sw	v1,0(a1)

c3c02308 <pthread_condattr_init>:
c3c02308:	10800006 	beqz	a0,0xc3c02324
c3c0230c:	24020016 	li	v0,22
c3c02310:	3c03636f 	lui	v1,0x636f
c3c02314:	34626174 	ori	v0,v1,0x6174
c3c02318:	ac820000 	sw	v0,0(a0)
c3c0231c:	ac800004 	sw	zero,4(a0)
c3c02320:	00001021 	move	v0,zero
c3c02324:	03e00008 	jr	ra
c3c02328:	00000000 	nop

c3c0232c <pthread_condattr_setpshared>:
c3c0232c:	27bdffe8 	addiu	sp,sp,-24
c3c02330:	2ca20002 	sltiu	v0,a1,2
c3c02334:	afbf0014 	sw	ra,20(sp)
c3c02338:	afb00010 	sw	s0,16(sp)
c3c0233c:	10800009 	beqz	a0,0xc3c02364
c3c02340:	38460001 	xori	a2,v0,0x1
c3c02344:	8c8a0000 	lw	t2,0(a0)
c3c02348:	3c0c636f 	lui	t4,0x636f
c3c0234c:	358b6174 	ori	t3,t4,0x6174
c3c02350:	014b4826 	xor	t1,t2,t3
c3c02354:	0009402b 	sltu	t0,zero,t1
c3c02358:	01061825 	or	v1,t0,a2
c3c0235c:	10600012 	beqz	v1,0xc3c023a8
c3c02360:	00003821 	move	a3,zero
c3c02364:	0cf03085 	jal	0xc3c0c214
c3c02368:	00000000 	nop
c3c0236c:	3c04c3c1 	lui	a0,0xc3c1
c3c02370:	3c05c3c1 	lui	a1,0xc3c1
c3c02374:	00408021 	move	s0,v0
c3c02378:	2484d1fc 	addiu	a0,a0,-11780
c3c0237c:	24a5c458 	addiu	a1,a1,-15272
c3c02380:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02384:	24060053 	li	a2,83
c3c02388:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0238c:	02002021 	move	a0,s0
c3c02390:	24070016 	li	a3,22
c3c02394:	8fbf0014 	lw	ra,20(sp)
c3c02398:	8fb00010 	lw	s0,16(sp)
c3c0239c:	00e01021 	move	v0,a3
c3c023a0:	03e00008 	jr	ra
c3c023a4:	27bd0018 	addiu	sp,sp,24
c3c023a8:	8fbf0014 	lw	ra,20(sp)
c3c023ac:	8fb00010 	lw	s0,16(sp)
c3c023b0:	00e01021 	move	v0,a3
c3c023b4:	27bd0018 	addiu	sp,sp,24
c3c023b8:	03e00008 	jr	ra
c3c023bc:	ac850004 	sw	a1,4(a0)
c3c023c0:	27bdffe0 	addiu	sp,sp,-32
c3c023c4:	afbf001c 	sw	ra,28(sp)
c3c023c8:	afb20018 	sw	s2,24(sp)
c3c023cc:	afb10014 	sw	s1,20(sp)
c3c023d0:	afb00010 	sw	s0,16(sp)
c3c023d4:	10800031 	beqz	a0,0xc3c0249c
c3c023d8:	00001021 	move	v0,zero
c3c023dc:	2485000f 	addiu	a1,a0,15
c3c023e0:	3c03c3c1 	lui	v1,0xc3c1
c3c023e4:	00051102 	srl	v0,a1,0x4
c3c023e8:	2470e0ec 	addiu	s0,v1,-7956
c3c023ec:	0cf03085 	jal	0xc3c0c214
c3c023f0:	00029100 	sll	s2,v0,0x4
c3c023f4:	8e050008 	lw	a1,8(s0)
c3c023f8:	14a00008 	bnez	a1,0xc3c0241c
c3c023fc:	00403021 	move	a2,v0
c3c02400:	10000012 	b	0xc3c0244c
c3c02404:	00000000 	nop
c3c02408:	10a0002a 	beqz	a1,0xc3c024b4
c3c0240c:	00a08021 	move	s0,a1
c3c02410:	8cad0008 	lw	t5,8(a1)
c3c02414:	11a0000a 	beqz	t5,0xc3c02440
c3c02418:	01a02821 	move	a1,t5
c3c0241c:	8e0b0000 	lw	t3,0(s0)
c3c02420:	8e0c0004 	lw	t4,4(s0)
c3c02424:	8ca70000 	lw	a3,0(a1)
c3c02428:	016c5021 	addu	t2,t3,t4
c3c0242c:	01524821 	addu	t1,t2,s2
c3c02430:	25280020 	addiu	t0,t1,32
c3c02434:	00e8202b 	sltu	a0,a3,t0
c3c02438:	1480fff3 	bnez	a0,0xc3c02408
c3c0243c:	00000000 	nop
c3c02440:	1200001c 	beqz	s0,0xc3c024b4
c3c02444:	00000000 	nop
c3c02448:	8e050008 	lw	a1,8(s0)
c3c0244c:	10a00019 	beqz	a1,0xc3c024b4
c3c02450:	00000000 	nop
c3c02454:	8e0f0000 	lw	t7,0(s0)
c3c02458:	8e0e0004 	lw	t6,4(s0)
c3c0245c:	01ee8821 	addu	s1,t7,t6
c3c02460:	12200014 	beqz	s1,0xc3c024b4
c3c02464:	26220010 	addiu	v0,s1,16
c3c02468:	ae220000 	sw	v0,0(s1)
c3c0246c:	3c03c3c1 	lui	v1,0xc3c1
c3c02470:	8c79e0fc 	lw	t9,-7940(v1)
c3c02474:	0052f821 	addu	ra,v0,s2
c3c02478:	033fc02b 	sltu	t8,t9,ra
c3c0247c:	1700000d 	bnez	t8,0xc3c024b4
c3c02480:	00000000 	nop
c3c02484:	ae250008 	sw	a1,8(s1)
c3c02488:	ae320004 	sw	s2,4(s1)
c3c0248c:	ae110008 	sw	s1,8(s0)
c3c02490:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02494:	00c02021 	move	a0,a2
c3c02498:	8e220000 	lw	v0,0(s1)
c3c0249c:	8fbf001c 	lw	ra,28(sp)
c3c024a0:	8fb20018 	lw	s2,24(sp)
c3c024a4:	8fb10014 	lw	s1,20(sp)
c3c024a8:	8fb00010 	lw	s0,16(sp)
c3c024ac:	03e00008 	jr	ra
c3c024b0:	27bd0020 	addiu	sp,sp,32
c3c024b4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c024b8:	00c02021 	move	a0,a2
c3c024bc:	8fbf001c 	lw	ra,28(sp)
c3c024c0:	8fb20018 	lw	s2,24(sp)
c3c024c4:	8fb10014 	lw	s1,20(sp)
c3c024c8:	8fb00010 	lw	s0,16(sp)
c3c024cc:	00001021 	move	v0,zero
c3c024d0:	03e00008 	jr	ra
c3c024d4:	27bd0020 	addiu	sp,sp,32
c3c024d8:	27bdffe0 	addiu	sp,sp,-32
c3c024dc:	3c02c3c1 	lui	v0,0xc3c1
c3c024e0:	afb00010 	sw	s0,16(sp)
c3c024e4:	2450e0ec 	addiu	s0,v0,-7956
c3c024e8:	afb10014 	sw	s1,20(sp)
c3c024ec:	afbf0018 	sw	ra,24(sp)
c3c024f0:	0cf03085 	jal	0xc3c0c214
c3c024f4:	00808821 	move	s1,a0
c3c024f8:	8e030008 	lw	v1,8(s0)
c3c024fc:	14600006 	bnez	v1,0xc3c02518
c3c02500:	00402821 	move	a1,v0
c3c02504:	10000008 	b	0xc3c02528
c3c02508:	3c07c3c1 	lui	a3,0xc3c1
c3c0250c:	10400005 	beqz	v0,0xc3c02524
c3c02510:	00608021 	move	s0,v1
c3c02514:	00401821 	move	v1,v0
c3c02518:	8c640000 	lw	a0,0(v1)
c3c0251c:	5491fffb 	bnel	a0,s1,0xc3c0250c
c3c02520:	8c620008 	lw	v0,8(v1)
c3c02524:	3c07c3c1 	lui	a3,0xc3c1
c3c02528:	8ce6e0fc 	lw	a2,-7940(a3)
c3c0252c:	8e030000 	lw	v1,0(s0)
c3c02530:	10660004 	beq	v1,a2,0xc3c02544
c3c02534:	00000000 	nop
c3c02538:	8e020008 	lw	v0,8(s0)
c3c0253c:	54400009 	bnezl	v0,0xc3c02564
c3c02540:	8c480008 	lw	t0,8(v0)
c3c02544:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02548:	00a02021 	move	a0,a1
c3c0254c:	8fbf0018 	lw	ra,24(sp)
c3c02550:	8fb10014 	lw	s1,20(sp)
c3c02554:	8fb00010 	lw	s0,16(sp)
c3c02558:	2402ffff 	li	v0,-1
c3c0255c:	03e00008 	jr	ra
c3c02560:	27bd0020 	addiu	sp,sp,32
c3c02564:	00a02021 	move	a0,a1
c3c02568:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0256c:	ae080008 	sw	t0,8(s0)
c3c02570:	8fbf0018 	lw	ra,24(sp)
c3c02574:	8fb10014 	lw	s1,20(sp)
c3c02578:	8fb00010 	lw	s0,16(sp)
c3c0257c:	00001021 	move	v0,zero
c3c02580:	03e00008 	jr	ra
c3c02584:	27bd0020 	addiu	sp,sp,32
c3c02588:	27bdffe8 	addiu	sp,sp,-24
c3c0258c:	afb00010 	sw	s0,16(sp)
c3c02590:	3c100002 	lui	s0,0x2
c3c02594:	36043000 	ori	a0,s0,0x3000
c3c02598:	240500d0 	li	a1,208
c3c0259c:	afbf0014 	sw	ra,20(sp)
c3c025a0:	0cf0307c 	jal	0xc3c0c1f0 <stub_kmalloc>
c3c025a4:	36103000 	ori	s0,s0,0x3000
c3c025a8:	00401821 	move	v1,v0
c3c025ac:	3c07c3c1 	lui	a3,0xc3c1
c3c025b0:	3c06c3c1 	lui	a2,0xc3c1
c3c025b4:	00502821 	addu	a1,v0,s0
c3c025b8:	3c02c3c1 	lui	v0,0xc3c1
c3c025bc:	ac43e0e8 	sw	v1,-7960(v0)
c3c025c0:	24c4e0fc 	addiu	a0,a2,-7940
c3c025c4:	24e8e0ec 	addiu	t0,a3,-7956
c3c025c8:	10600008 	beqz	v1,0xc3c025ec
c3c025cc:	2402ffff 	li	v0,-1
c3c025d0:	acc5e0fc 	sw	a1,-7940(a2)
c3c025d4:	ace3e0ec 	sw	v1,-7956(a3)
c3c025d8:	ad040008 	sw	a0,8(t0)
c3c025dc:	ac800008 	sw	zero,8(a0)
c3c025e0:	ac800004 	sw	zero,4(a0)
c3c025e4:	ad000004 	sw	zero,4(t0)
c3c025e8:	00001021 	move	v0,zero
c3c025ec:	8fbf0014 	lw	ra,20(sp)
c3c025f0:	8fb00010 	lw	s0,16(sp)
c3c025f4:	03e00008 	jr	ra
c3c025f8:	27bd0018 	addiu	sp,sp,24
c3c025fc:	27bdffe8 	addiu	sp,sp,-24
c3c02600:	afbf0010 	sw	ra,16(sp)
c3c02604:	3c02c3c1 	lui	v0,0xc3c1
c3c02608:	0cf0307f 	jal	0xc3c0c1fc <stub_kfree>
c3c0260c:	8c44e0e8 	lw	a0,-7960(v0)
c3c02610:	8fbf0010 	lw	ra,16(sp)
c3c02614:	00001021 	move	v0,zero
c3c02618:	03e00008 	jr	ra
c3c0261c:	27bd0018 	addiu	sp,sp,24
c3c02620:	27bdffe8 	addiu	sp,sp,-24
c3c02624:	afb00010 	sw	s0,16(sp)
c3c02628:	afbf0014 	sw	ra,20(sp)
c3c0262c:	0cf008f0 	jal	0xc3c023c0
c3c02630:	00808021 	move	s0,a0
c3c02634:	10400005 	beqz	v0,0xc3c0264c
c3c02638:	02002021 	move	a0,s0
c3c0263c:	8fbf0014 	lw	ra,20(sp)
c3c02640:	8fb00010 	lw	s0,16(sp)
c3c02644:	03e00008 	jr	ra
c3c02648:	27bd0018 	addiu	sp,sp,24
c3c0264c:	0cf0304c 	jal	0xc3c0c130 <stub_malloc>
c3c02650:	00000000 	nop
c3c02654:	8fbf0014 	lw	ra,20(sp)
c3c02658:	8fb00010 	lw	s0,16(sp)
c3c0265c:	03e00008 	jr	ra
c3c02660:	27bd0018 	addiu	sp,sp,24
c3c02664:	27bdffe8 	addiu	sp,sp,-24
c3c02668:	afb00010 	sw	s0,16(sp)
c3c0266c:	afbf0014 	sw	ra,20(sp)
c3c02670:	0cf00936 	jal	0xc3c024d8
c3c02674:	00808021 	move	s0,a0
c3c02678:	04400005 	bltz	v0,0xc3c02690
c3c0267c:	02002021 	move	a0,s0
c3c02680:	8fbf0014 	lw	ra,20(sp)
c3c02684:	8fb00010 	lw	s0,16(sp)
c3c02688:	03e00008 	jr	ra
c3c0268c:	27bd0018 	addiu	sp,sp,24
c3c02690:	8fbf0014 	lw	ra,20(sp)
c3c02694:	8fb00010 	lw	s0,16(sp)
c3c02698:	08f0304f 	j	0xc3c0c13c <stub_free>
c3c0269c:	27bd0018 	addiu	sp,sp,24
c3c026a0:	27bdffd8 	addiu	sp,sp,-40
c3c026a4:	afb3001c 	sw	s3,28(sp)
c3c026a8:	afb10014 	sw	s1,20(sp)
c3c026ac:	afbf0020 	sw	ra,32(sp)
c3c026b0:	afb20018 	sw	s2,24(sp)
c3c026b4:	afb00010 	sw	s0,16(sp)
c3c026b8:	00808821 	move	s1,a0
c3c026bc:	10800025 	beqz	a0,0xc3c02754
c3c026c0:	00a09821 	move	s3,a1
c3c026c4:	3c02c3c1 	lui	v0,0xc3c1
c3c026c8:	0cf03085 	jal	0xc3c0c214
c3c026cc:	2450e0ec 	addiu	s0,v0,-7956
c3c026d0:	8e030008 	lw	v1,8(s0)
c3c026d4:	14600006 	bnez	v1,0xc3c026f0
c3c026d8:	00402821 	move	a1,v0
c3c026dc:	10000008 	b	0xc3c02700
c3c026e0:	3c07c3c1 	lui	a3,0xc3c1
c3c026e4:	10400005 	beqz	v0,0xc3c026fc
c3c026e8:	00608021 	move	s0,v1
c3c026ec:	00401821 	move	v1,v0
c3c026f0:	8c640000 	lw	a0,0(v1)
c3c026f4:	5491fffb 	bnel	a0,s1,0xc3c026e4
c3c026f8:	8c620008 	lw	v0,8(v1)
c3c026fc:	3c07c3c1 	lui	a3,0xc3c1
c3c02700:	8ce6e0fc 	lw	a2,-7940(a3)
c3c02704:	8e030000 	lw	v1,0(s0)
c3c02708:	10660004 	beq	v1,a2,0xc3c0271c
c3c0270c:	00000000 	nop
c3c02710:	8e020008 	lw	v0,8(s0)
c3c02714:	1440000d 	bnez	v0,0xc3c0274c
c3c02718:	00a02021 	move	a0,a1
c3c0271c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02720:	00a02021 	move	a0,a1
c3c02724:	02202021 	move	a0,s1
c3c02728:	0cf03052 	jal	0xc3c0c148 <stub_realloc>
c3c0272c:	02602821 	move	a1,s3
c3c02730:	8fbf0020 	lw	ra,32(sp)
c3c02734:	8fb3001c 	lw	s3,28(sp)
c3c02738:	8fb20018 	lw	s2,24(sp)
c3c0273c:	8fb10014 	lw	s1,20(sp)
c3c02740:	8fb00010 	lw	s0,16(sp)
c3c02744:	03e00008 	jr	ra
c3c02748:	27bd0028 	addiu	sp,sp,40
c3c0274c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02750:	8c520004 	lw	s2,4(v0)
c3c02754:	0cf008f0 	jal	0xc3c023c0
c3c02758:	02602021 	move	a0,s3
c3c0275c:	1040fff1 	beqz	v0,0xc3c02724
c3c02760:	00408021 	move	s0,v0
c3c02764:	12200006 	beqz	s1,0xc3c02780
c3c02768:	02403021 	move	a2,s2
c3c0276c:	00402021 	move	a0,v0
c3c02770:	0cf02f48 	jal	0xc3c0bd20
c3c02774:	02202821 	move	a1,s1
c3c02778:	0cf00936 	jal	0xc3c024d8
c3c0277c:	02202021 	move	a0,s1
c3c02780:	02001021 	move	v0,s0
c3c02784:	8fbf0020 	lw	ra,32(sp)
c3c02788:	8fb3001c 	lw	s3,28(sp)
c3c0278c:	8fb20018 	lw	s2,24(sp)
c3c02790:	8fb10014 	lw	s1,20(sp)
c3c02794:	8fb00010 	lw	s0,16(sp)
c3c02798:	03e00008 	jr	ra
c3c0279c:	27bd0028 	addiu	sp,sp,40

c3c027a0 <libc_sys_api_91>:
c3c027a0:	03e00008 	jr	ra
c3c027a4:	2402000a 	li	v0,10

c3c027a8 <libc_sys_api_90>:
c3c027a8:	03e00008 	jr	ra
c3c027ac:	24020001 	li	v0,1

c3c027b0 <pthread_mutex_destroy>:
c3c027b0:	27bdffe0 	addiu	sp,sp,-32
c3c027b4:	afb00018 	sw	s0,24(sp)
c3c027b8:	afbf001c 	sw	ra,28(sp)
c3c027bc:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c027c0:	00808021 	move	s0,a0
c3c027c4:	3c05c3c1 	lui	a1,0xc3c1
c3c027c8:	24a5d3f4 	addiu	a1,a1,-11276
c3c027cc:	02002021 	move	a0,s0
c3c027d0:	12000005 	beqz	s0,0xc3c027e8
c3c027d4:	24060004 	li	a2,4
c3c027d8:	0cf02e95 	jal	0xc3c0ba54
c3c027dc:	00000000 	nop
c3c027e0:	50400013 	beqzl	v0,0xc3c02830
c3c027e4:	8e030028 	lw	v1,40(s0)
c3c027e8:	0cf03085 	jal	0xc3c0c214
c3c027ec:	00000000 	nop
c3c027f0:	00408021 	move	s0,v0
c3c027f4:	3c04c3c1 	lui	a0,0xc3c1
c3c027f8:	3c02c3c1 	lui	v0,0xc3c1
c3c027fc:	2484d1fc 	addiu	a0,a0,-11780
c3c02800:	2445c474 	addiu	a1,v0,-15244
c3c02804:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02808:	24060058 	li	a2,88
c3c0280c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02810:	02002021 	move	a0,s0
c3c02814:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c02818:	00000000 	nop
c3c0281c:	8fbf001c 	lw	ra,28(sp)
c3c02820:	8fb00018 	lw	s0,24(sp)
c3c02824:	00001021 	move	v0,zero
c3c02828:	03e00008 	jr	ra
c3c0282c:	27bd0020 	addiu	sp,sp,32
c3c02830:	00002821 	move	a1,zero
c3c02834:	27a60010 	addiu	a2,sp,16
c3c02838:	1060fff6 	beqz	v1,0xc3c02814
c3c0283c:	00602021 	move	a0,v1
c3c02840:	0cf03031 	jal	0xc3c0c0c4 <stub_OSSemDel>
c3c02844:	00000000 	nop
c3c02848:	93a80010 	lbu	t0,16(sp)
c3c0284c:	24070008 	li	a3,8
c3c02850:	02002021 	move	a0,s0
c3c02854:	00002821 	move	a1,zero
c3c02858:	1107ffee 	beq	t0,a3,0xc3c02814
c3c0285c:	24060004 	li	a2,4
c3c02860:	0cf02fc8 	jal	0xc3c0bf20
c3c02864:	00000000 	nop
c3c02868:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0286c:	00000000 	nop
c3c02870:	8fbf001c 	lw	ra,28(sp)
c3c02874:	8fb00018 	lw	s0,24(sp)
c3c02878:	00001021 	move	v0,zero
c3c0287c:	03e00008 	jr	ra
c3c02880:	27bd0020 	addiu	sp,sp,32

c3c02884 <pthread_mutex_init>:
c3c02884:	27bdff90 	addiu	sp,sp,-112
c3c02888:	3c02c3c1 	lui	v0,0xc3c1
c3c0288c:	afb00060 	sw	s0,96(sp)
c3c02890:	2446c4a0 	addiu	a2,v0,-15200
c3c02894:	27b00010 	addiu	s0,sp,16
c3c02898:	afb20068 	sw	s2,104(sp)
c3c0289c:	afb10064 	sw	s1,100(sp)
c3c028a0:	afbf006c 	sw	ra,108(sp)
c3c028a4:	00809021 	move	s2,a0
c3c028a8:	00a08821 	move	s1,a1
c3c028ac:	02003821 	move	a3,s0
c3c028b0:	24c80040 	addiu	t0,a2,64
c3c028b4:	8cc90000 	lw	t1,0(a2)
c3c028b8:	8cc30004 	lw	v1,4(a2)
c3c028bc:	8cc40008 	lw	a0,8(a2)
c3c028c0:	8cc5000c 	lw	a1,12(a2)
c3c028c4:	24c60010 	addiu	a2,a2,16
c3c028c8:	ace90000 	sw	t1,0(a3)
c3c028cc:	ace30004 	sw	v1,4(a3)
c3c028d0:	ace40008 	sw	a0,8(a3)
c3c028d4:	ace5000c 	sw	a1,12(a3)
c3c028d8:	14c8fff6 	bne	a2,t0,0xc3c028b4
c3c028dc:	24e70010 	addiu	a3,a3,16
c3c028e0:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c028e4:	00000000 	nop
c3c028e8:	12400067 	beqz	s2,0xc3c02a88
c3c028ec:	3c08c3c1 	lui	t0,0xc3c1
c3c028f0:	2505d3f4 	addiu	a1,t0,-11276
c3c028f4:	02402021 	move	a0,s2
c3c028f8:	0cf02e95 	jal	0xc3c0ba54
c3c028fc:	24060004 	li	a2,4
c3c02900:	10400043 	beqz	v0,0xc3c02a10
c3c02904:	02003821 	move	a3,s0
c3c02908:	02403021 	move	a2,s2
c3c0290c:	27b00050 	addiu	s0,sp,80
c3c02910:	8cef0000 	lw	t7,0(a3)
c3c02914:	8cee0004 	lw	t6,4(a3)
c3c02918:	8ced0008 	lw	t5,8(a3)
c3c0291c:	8cec000c 	lw	t4,12(a3)
c3c02920:	24e70010 	addiu	a3,a3,16
c3c02924:	accf0000 	sw	t7,0(a2)
c3c02928:	acce0004 	sw	t6,4(a2)
c3c0292c:	accd0008 	sw	t5,8(a2)
c3c02930:	accc000c 	sw	t4,12(a2)
c3c02934:	14f0fff6 	bne	a3,s0,0xc3c02910
c3c02938:	24c60010 	addiu	a2,a2,16
c3c0293c:	12200030 	beqz	s1,0xc3c02a00
c3c02940:	3c1f6d75 	lui	ra,0x6d75
c3c02944:	8e390000 	lw	t9,0(s1)
c3c02948:	37f86174 	ori	t8,ra,0x6174
c3c0294c:	17380013 	bne	t9,t8,0xc3c0299c
c3c02950:	00000000 	nop
c3c02954:	8e260004 	lw	a2,4(s1)
c3c02958:	28c20002 	slti	v0,a2,2
c3c0295c:	10400005 	beqz	v0,0xc3c02974
c3c02960:	00000000 	nop
c3c02964:	8e240008 	lw	a0,8(s1)
c3c02968:	28850003 	slti	a1,a0,3
c3c0296c:	54a00014 	bnezl	a1,0xc3c029c0
c3c02970:	8e230000 	lw	v1,0(s1)
c3c02974:	0cf03085 	jal	0xc3c0c214
c3c02978:	3c12c3c1 	lui	s2,0xc3c1
c3c0297c:	3c11c3c1 	lui	s1,0xc3c1
c3c02980:	00408021 	move	s0,v0
c3c02984:	2624d1fc 	addiu	a0,s1,-11780
c3c02988:	2645c48c 	addiu	a1,s2,-15220
c3c0298c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02990:	2406008b 	li	a2,139
c3c02994:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02998:	02002021 	move	a0,s0
c3c0299c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c029a0:	00000000 	nop
c3c029a4:	8fbf006c 	lw	ra,108(sp)
c3c029a8:	8fb20068 	lw	s2,104(sp)
c3c029ac:	8fb10064 	lw	s1,100(sp)
c3c029b0:	8fb00060 	lw	s0,96(sp)
c3c029b4:	24020016 	li	v0,22
c3c029b8:	03e00008 	jr	ra
c3c029bc:	27bd0070 	addiu	sp,sp,112
c3c029c0:	ae44003c 	sw	a0,60(s2)
c3c029c4:	ae460038 	sw	a2,56(s2)
c3c029c8:	ae430034 	sw	v1,52(s2)
c3c029cc:	0cf0302e 	jal	0xc3c0c0b8 <stub_OSSemCreate>
c3c029d0:	24040001 	li	a0,1
c3c029d4:	1040001d 	beqz	v0,0xc3c02a4c
c3c029d8:	ae420028 	sw	v0,40(s2)
c3c029dc:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c029e0:	00000000 	nop
c3c029e4:	00001021 	move	v0,zero
c3c029e8:	8fbf006c 	lw	ra,108(sp)
c3c029ec:	8fb20068 	lw	s2,104(sp)
c3c029f0:	8fb10064 	lw	s1,100(sp)
c3c029f4:	8fb00060 	lw	s0,96(sp)
c3c029f8:	03e00008 	jr	ra
c3c029fc:	27bd0070 	addiu	sp,sp,112
c3c02a00:	0cf00c99 	jal	0xc3c03264 <pthread_mutexattr_init>
c3c02a04:	02002021 	move	a0,s0
c3c02a08:	1000ffd2 	b	0xc3c02954
c3c02a0c:	02008821 	move	s1,s0
c3c02a10:	0cf03085 	jal	0xc3c0c214
c3c02a14:	00000000 	nop
c3c02a18:	3c0bc3c1 	lui	t3,0xc3c1
c3c02a1c:	3c0ac3c1 	lui	t2,0xc3c1
c3c02a20:	2544d3d8 	addiu	a0,t2,-11304
c3c02a24:	2565c48c 	addiu	a1,t3,-15220
c3c02a28:	24060074 	li	a2,116
c3c02a2c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02a30:	00408021 	move	s0,v0
c3c02a34:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02a38:	02002021 	move	a0,s0
c3c02a3c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c02a40:	00000000 	nop
c3c02a44:	1000ffe8 	b	0xc3c029e8
c3c02a48:	24020010 	li	v0,16
c3c02a4c:	0cf03085 	jal	0xc3c0c214
c3c02a50:	00000000 	nop
c3c02a54:	3c09c3c1 	lui	t1,0xc3c1
c3c02a58:	3c04c3c1 	lui	a0,0xc3c1
c3c02a5c:	2525c48c 	addiu	a1,t1,-15220
c3c02a60:	2406009a 	li	a2,154
c3c02a64:	00408021 	move	s0,v0
c3c02a68:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02a6c:	2484d3b4 	addiu	a0,a0,-11340
c3c02a70:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02a74:	02002021 	move	a0,s0
c3c02a78:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c02a7c:	00000000 	nop
c3c02a80:	1000ffd9 	b	0xc3c029e8
c3c02a84:	2402000b 	li	v0,11
c3c02a88:	0cf03085 	jal	0xc3c0c214
c3c02a8c:	00000000 	nop
c3c02a90:	3c07c3c1 	lui	a3,0xc3c1
c3c02a94:	3c06c3c1 	lui	a2,0xc3c1
c3c02a98:	00408021 	move	s0,v0
c3c02a9c:	24c4d1fc 	addiu	a0,a2,-11780
c3c02aa0:	24e5c48c 	addiu	a1,a3,-15220
c3c02aa4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02aa8:	2406006d 	li	a2,109
c3c02aac:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02ab0:	02002021 	move	a0,s0
c3c02ab4:	1000ffb9 	b	0xc3c0299c
c3c02ab8:	00000000 	nop

c3c02abc <pthread_mutex_lock>:
c3c02abc:	27bdffd0 	addiu	sp,sp,-48
c3c02ac0:	afb1001c 	sw	s1,28(sp)
c3c02ac4:	00808821 	move	s1,a0
c3c02ac8:	afb30024 	sw	s3,36(sp)
c3c02acc:	afb20020 	sw	s2,32(sp)
c3c02ad0:	afbf0028 	sw	ra,40(sp)
c3c02ad4:	afb00018 	sw	s0,24(sp)
c3c02ad8:	00009021 	move	s2,zero
c3c02adc:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c02ae0:	2413ffff 	li	s3,-1
c3c02ae4:	12200038 	beqz	s1,0xc3c02bc8
c3c02ae8:	3c05c3c1 	lui	a1,0xc3c1
c3c02aec:	24a5d3f4 	addiu	a1,a1,-11276
c3c02af0:	02202021 	move	a0,s1
c3c02af4:	0cf02e95 	jal	0xc3c0ba54
c3c02af8:	24060004 	li	a2,4
c3c02afc:	14400032 	bnez	v0,0xc3c02bc8
c3c02b00:	00000000 	nop
c3c02b04:	8e27003c 	lw	a3,60(s1)
c3c02b08:	24e6ffff 	addiu	a2,a3,-1
c3c02b0c:	2cc30002 	sltiu	v1,a2,2
c3c02b10:	1460003a 	bnez	v1,0xc3c02bfc
c3c02b14:	00000000 	nop
c3c02b18:	8e300028 	lw	s0,40(s1)
c3c02b1c:	16000016 	bnez	s0,0xc3c02b78
c3c02b20:	00000000 	nop
c3c02b24:	0cf0302e 	jal	0xc3c0c0b8 <stub_OSSemCreate>
c3c02b28:	24040001 	li	a0,1
c3c02b2c:	1040004e 	beqz	v0,0xc3c02c68
c3c02b30:	ae220028 	sw	v0,40(s1)
c3c02b34:	00403821 	move	a3,v0
c3c02b38:	26260004 	addiu	a2,s1,4
c3c02b3c:	26280024 	addiu	t0,s1,36
c3c02b40:	8cc20000 	lw	v0,0(a2)
c3c02b44:	8cc30004 	lw	v1,4(a2)
c3c02b48:	8cc40008 	lw	a0,8(a2)
c3c02b4c:	8cc5000c 	lw	a1,12(a2)
c3c02b50:	24c60010 	addiu	a2,a2,16
c3c02b54:	ace20000 	sw	v0,0(a3)
c3c02b58:	ace30004 	sw	v1,4(a3)
c3c02b5c:	ace40008 	sw	a0,8(a3)
c3c02b60:	ace5000c 	sw	a1,12(a3)
c3c02b64:	14c8fff6 	bne	a2,t0,0xc3c02b40
c3c02b68:	24e70010 	addiu	a3,a3,16
c3c02b6c:	8cc80000 	lw	t0,0(a2)
c3c02b70:	ace80000 	sw	t0,0(a3)
c3c02b74:	8e300028 	lw	s0,40(s1)
c3c02b78:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c02b7c:	00000000 	nop
c3c02b80:	02002021 	move	a0,s0
c3c02b84:	00002821 	move	a1,zero
c3c02b88:	0cf03034 	jal	0xc3c0c0d0 <stub_OSSemPend>
c3c02b8c:	27a60010 	addiu	a2,sp,16
c3c02b90:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c02b94:	00000000 	nop
c3c02b98:	ae330030 	sw	s3,48(s1)
c3c02b9c:	ae20002c 	sw	zero,44(s1)
c3c02ba0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c02ba4:	00000000 	nop
c3c02ba8:	02401021 	move	v0,s2
c3c02bac:	8fbf0028 	lw	ra,40(sp)
c3c02bb0:	8fb30024 	lw	s3,36(sp)
c3c02bb4:	8fb20020 	lw	s2,32(sp)
c3c02bb8:	8fb1001c 	lw	s1,28(sp)
c3c02bbc:	8fb00018 	lw	s0,24(sp)
c3c02bc0:	03e00008 	jr	ra
c3c02bc4:	27bd0030 	addiu	sp,sp,48
c3c02bc8:	0cf03085 	jal	0xc3c0c214
c3c02bcc:	24120016 	li	s2,22
c3c02bd0:	00408021 	move	s0,v0
c3c02bd4:	3c04c3c1 	lui	a0,0xc3c1
c3c02bd8:	3c02c3c1 	lui	v0,0xc3c1
c3c02bdc:	2484d1fc 	addiu	a0,a0,-11780
c3c02be0:	2445c4e0 	addiu	a1,v0,-15136
c3c02be4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02be8:	240600d4 	li	a2,212
c3c02bec:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02bf0:	02002021 	move	a0,s0
c3c02bf4:	1000ffea 	b	0xc3c02ba0
c3c02bf8:	00000000 	nop
c3c02bfc:	0cf01397 	jal	0xc3c04e5c <libc_sys_api_63>
c3c02c00:	27a40014 	addiu	a0,sp,20
c3c02c04:	8fb30014 	lw	s3,20(sp)
c3c02c08:	8e280030 	lw	t0,48(s1)
c3c02c0c:	5513ffc3 	bnel	t0,s3,0xc3c02b1c
c3c02c10:	8e300028 	lw	s0,40(s1)
c3c02c14:	8e2a003c 	lw	t2,60(s1)
c3c02c18:	24090002 	li	t1,2
c3c02c1c:	11490021 	beq	t2,t1,0xc3c02ca4
c3c02c20:	00000000 	nop
c3c02c24:	8e2f002c 	lw	t7,44(s1)
c3c02c28:	25ee0001 	addiu	t6,t7,1
c3c02c2c:	29cd0100 	slti	t5,t6,256
c3c02c30:	15a0ffdb 	bnez	t5,0xc3c02ba0
c3c02c34:	ae2e002c 	sw	t6,44(s1)
c3c02c38:	0cf03085 	jal	0xc3c0c214
c3c02c3c:	3c13c3c1 	lui	s3,0xc3c1
c3c02c40:	3c18c3c1 	lui	t8,0xc3c1
c3c02c44:	00409021 	move	s2,v0
c3c02c48:	2704d424 	addiu	a0,t8,-11228
c3c02c4c:	2665c4e0 	addiu	a1,s3,-15136
c3c02c50:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02c54:	240600eb 	li	a2,235
c3c02c58:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02c5c:	02402021 	move	a0,s2
c3c02c60:	1000ffcf 	b	0xc3c02ba0
c3c02c64:	2412000b 	li	s2,11
c3c02c68:	0cf03085 	jal	0xc3c0c214
c3c02c6c:	00000000 	nop
c3c02c70:	3c1fc3c1 	lui	ra,0xc3c1
c3c02c74:	3c19c3c1 	lui	t9,0xc3c1
c3c02c78:	2724d3b4 	addiu	a0,t9,-11340
c3c02c7c:	27e5c4e0 	addiu	a1,ra,-15136
c3c02c80:	240600ff 	li	a2,255
c3c02c84:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02c88:	00408021 	move	s0,v0
c3c02c8c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02c90:	02002021 	move	a0,s0
c3c02c94:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c02c98:	00000000 	nop
c3c02c9c:	1000ffc3 	b	0xc3c02bac
c3c02ca0:	2402000b 	li	v0,11
c3c02ca4:	0cf03085 	jal	0xc3c0c214
c3c02ca8:	00000000 	nop
c3c02cac:	3c0cc3c1 	lui	t4,0xc3c1
c3c02cb0:	3c0bc3c1 	lui	t3,0xc3c1
c3c02cb4:	2564d454 	addiu	a0,t3,-11180
c3c02cb8:	2585c4e0 	addiu	a1,t4,-15136
c3c02cbc:	240600e2 	li	a2,226
c3c02cc0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02cc4:	00408821 	move	s1,v0
c3c02cc8:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02ccc:	02202021 	move	a0,s1
c3c02cd0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c02cd4:	00000000 	nop
c3c02cd8:	1000ffb4 	b	0xc3c02bac
c3c02cdc:	2402002d 	li	v0,45

c3c02ce0 <pthread_mutex_trylock>:
c3c02ce0:	27bdffd8 	addiu	sp,sp,-40
c3c02ce4:	afb1001c 	sw	s1,28(sp)
c3c02ce8:	00808821 	move	s1,a0
c3c02cec:	afb20020 	sw	s2,32(sp)
c3c02cf0:	afb00018 	sw	s0,24(sp)
c3c02cf4:	afbf0024 	sw	ra,36(sp)
c3c02cf8:	00008021 	move	s0,zero
c3c02cfc:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c02d00:	2412ffff 	li	s2,-1
c3c02d04:	1220001c 	beqz	s1,0xc3c02d78
c3c02d08:	3c05c3c1 	lui	a1,0xc3c1
c3c02d0c:	24a5d3f4 	addiu	a1,a1,-11276
c3c02d10:	02202021 	move	a0,s1
c3c02d14:	0cf02e95 	jal	0xc3c0ba54
c3c02d18:	24060004 	li	a2,4
c3c02d1c:	14400016 	bnez	v0,0xc3c02d78
c3c02d20:	00000000 	nop
c3c02d24:	8e27003c 	lw	a3,60(s1)
c3c02d28:	24e6ffff 	addiu	a2,a3,-1
c3c02d2c:	2cc30002 	sltiu	v1,a2,2
c3c02d30:	14600022 	bnez	v1,0xc3c02dbc
c3c02d34:	00000000 	nop
c3c02d38:	8e390028 	lw	t9,40(s1)
c3c02d3c:	1320003a 	beqz	t9,0xc3c02e28
c3c02d40:	26280004 	addiu	t0,s1,4
c3c02d44:	0cf0302b 	jal	0xc3c0c0ac <stub_OSSemAccept>
c3c02d48:	01002021 	move	a0,t0
c3c02d4c:	14400017 	bnez	v0,0xc3c02dac
c3c02d50:	24100010 	li	s0,16
c3c02d54:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c02d58:	00000000 	nop
c3c02d5c:	02001021 	move	v0,s0
c3c02d60:	8fbf0024 	lw	ra,36(sp)
c3c02d64:	8fb20020 	lw	s2,32(sp)
c3c02d68:	8fb1001c 	lw	s1,28(sp)
c3c02d6c:	8fb00018 	lw	s0,24(sp)
c3c02d70:	03e00008 	jr	ra
c3c02d74:	27bd0028 	addiu	sp,sp,40
c3c02d78:	0cf03085 	jal	0xc3c0c214
c3c02d7c:	00000000 	nop
c3c02d80:	00408021 	move	s0,v0
c3c02d84:	3c04c3c1 	lui	a0,0xc3c1
c3c02d88:	3c02c3c1 	lui	v0,0xc3c1
c3c02d8c:	2484d1fc 	addiu	a0,a0,-11780
c3c02d90:	2445c4f4 	addiu	a1,v0,-15116
c3c02d94:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02d98:	24060077 	li	a2,119
c3c02d9c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02da0:	02002021 	move	a0,s0
c3c02da4:	1000ffeb 	b	0xc3c02d54
c3c02da8:	24100016 	li	s0,22
c3c02dac:	00008021 	move	s0,zero
c3c02db0:	ae320030 	sw	s2,48(s1)
c3c02db4:	1000ffe7 	b	0xc3c02d54
c3c02db8:	ae20002c 	sw	zero,44(s1)
c3c02dbc:	0cf01397 	jal	0xc3c04e5c <libc_sys_api_63>
c3c02dc0:	27a40010 	addiu	a0,sp,16
c3c02dc4:	8fb20010 	lw	s2,16(sp)
c3c02dc8:	8e280030 	lw	t0,48(s1)
c3c02dcc:	5512ffdb 	bnel	t0,s2,0xc3c02d3c
c3c02dd0:	8e390028 	lw	t9,40(s1)
c3c02dd4:	8e2a003c 	lw	t2,60(s1)
c3c02dd8:	24090002 	li	t1,2
c3c02ddc:	11490038 	beq	t2,t1,0xc3c02ec0
c3c02de0:	00000000 	nop
c3c02de4:	8e2f002c 	lw	t7,44(s1)
c3c02de8:	25ee0001 	addiu	t6,t7,1
c3c02dec:	29cd0100 	slti	t5,t6,256
c3c02df0:	15a0ffd8 	bnez	t5,0xc3c02d54
c3c02df4:	ae2e002c 	sw	t6,44(s1)
c3c02df8:	0cf03085 	jal	0xc3c0c214
c3c02dfc:	3c12c3c1 	lui	s2,0xc3c1
c3c02e00:	3c18c3c1 	lui	t8,0xc3c1
c3c02e04:	2704d424 	addiu	a0,t8,-11228
c3c02e08:	00408821 	move	s1,v0
c3c02e0c:	2645c4f4 	addiu	a1,s2,-15116
c3c02e10:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02e14:	2406008e 	li	a2,142
c3c02e18:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02e1c:	02202021 	move	a0,s1
c3c02e20:	1000ffcc 	b	0xc3c02d54
c3c02e24:	2410000b 	li	s0,11
c3c02e28:	0cf0302e 	jal	0xc3c0c0b8 <stub_OSSemCreate>
c3c02e2c:	24040001 	li	a0,1
c3c02e30:	10400013 	beqz	v0,0xc3c02e80
c3c02e34:	ae220028 	sw	v0,40(s1)
c3c02e38:	26280004 	addiu	t0,s1,4
c3c02e3c:	00403821 	move	a3,v0
c3c02e40:	01003021 	move	a2,t0
c3c02e44:	26290024 	addiu	t1,s1,36
c3c02e48:	8cc20000 	lw	v0,0(a2)
c3c02e4c:	8cc30004 	lw	v1,4(a2)
c3c02e50:	8cc40008 	lw	a0,8(a2)
c3c02e54:	8cd0000c 	lw	s0,12(a2)
c3c02e58:	24c60010 	addiu	a2,a2,16
c3c02e5c:	ace20000 	sw	v0,0(a3)
c3c02e60:	ace30004 	sw	v1,4(a3)
c3c02e64:	ace40008 	sw	a0,8(a3)
c3c02e68:	acf0000c 	sw	s0,12(a3)
c3c02e6c:	14c9fff6 	bne	a2,t1,0xc3c02e48
c3c02e70:	24e70010 	addiu	a3,a3,16
c3c02e74:	8cc90000 	lw	t1,0(a2)
c3c02e78:	1000ffb2 	b	0xc3c02d44
c3c02e7c:	ace90000 	sw	t1,0(a3)
c3c02e80:	0cf03085 	jal	0xc3c0c214
c3c02e84:	00000000 	nop
c3c02e88:	3c05c3c1 	lui	a1,0xc3c1
c3c02e8c:	3c1fc3c1 	lui	ra,0xc3c1
c3c02e90:	00408021 	move	s0,v0
c3c02e94:	24a5c4f4 	addiu	a1,a1,-15116
c3c02e98:	27e4d3b4 	addiu	a0,ra,-11340
c3c02e9c:	240600a2 	li	a2,162
c3c02ea0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02ea4:	00000000 	nop
c3c02ea8:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c02eac:	02002021 	move	a0,s0
c3c02eb0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c02eb4:	00000000 	nop
c3c02eb8:	1000ffa9 	b	0xc3c02d60
c3c02ebc:	2402000b 	li	v0,11
c3c02ec0:	0cf03085 	jal	0xc3c0c214
c3c02ec4:	00000000 	nop
c3c02ec8:	3c0cc3c1 	lui	t4,0xc3c1
c3c02ecc:	3c0bc3c1 	lui	t3,0xc3c1
c3c02ed0:	00408021 	move	s0,v0
c3c02ed4:	2585c4f4 	addiu	a1,t4,-15116
c3c02ed8:	2564d454 	addiu	a0,t3,-11180
c3c02edc:	1000fff0 	b	0xc3c02ea0
c3c02ee0:	24060085 	li	a2,133

c3c02ee4 <pthread_mutex_unlock>:
c3c02ee4:	27bdffd8 	addiu	sp,sp,-40
c3c02ee8:	afb1001c 	sw	s1,28(sp)
c3c02eec:	00808821 	move	s1,a0
c3c02ef0:	afb20020 	sw	s2,32(sp)
c3c02ef4:	afbf0024 	sw	ra,36(sp)
c3c02ef8:	afb00018 	sw	s0,24(sp)
c3c02efc:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c02f00:	00009021 	move	s2,zero
c3c02f04:	12200034 	beqz	s1,0xc3c02fd8
c3c02f08:	3c05c3c1 	lui	a1,0xc3c1
c3c02f0c:	24a5d3f4 	addiu	a1,a1,-11276
c3c02f10:	02202021 	move	a0,s1
c3c02f14:	0cf02e95 	jal	0xc3c0ba54
c3c02f18:	24060004 	li	a2,4
c3c02f1c:	1440002e 	bnez	v0,0xc3c02fd8
c3c02f20:	00000000 	nop
c3c02f24:	8e27003c 	lw	a3,60(s1)
c3c02f28:	24e6ffff 	addiu	a2,a3,-1
c3c02f2c:	2cc30002 	sltiu	v1,a2,2
c3c02f30:	14600036 	bnez	v1,0xc3c0300c
c3c02f34:	00000000 	nop
c3c02f38:	8e300028 	lw	s0,40(s1)
c3c02f3c:	16000017 	bnez	s0,0xc3c02f9c
c3c02f40:	2404ffff 	li	a0,-1
c3c02f44:	0cf0302e 	jal	0xc3c0c0b8 <stub_OSSemCreate>
c3c02f48:	24040001 	li	a0,1
c3c02f4c:	1040004e 	beqz	v0,0xc3c03088
c3c02f50:	ae220028 	sw	v0,40(s1)
c3c02f54:	00403821 	move	a3,v0
c3c02f58:	26260004 	addiu	a2,s1,4
c3c02f5c:	26280024 	addiu	t0,s1,36
c3c02f60:	8cd00000 	lw	s0,0(a2)
c3c02f64:	8cc50004 	lw	a1,4(a2)
c3c02f68:	8cdf0008 	lw	ra,8(a2)
c3c02f6c:	8cd9000c 	lw	t9,12(a2)
c3c02f70:	24c60010 	addiu	a2,a2,16
c3c02f74:	acf00000 	sw	s0,0(a3)
c3c02f78:	ace50004 	sw	a1,4(a3)
c3c02f7c:	acff0008 	sw	ra,8(a3)
c3c02f80:	acf9000c 	sw	t9,12(a3)
c3c02f84:	14c8fff6 	bne	a2,t0,0xc3c02f60
c3c02f88:	24e70010 	addiu	a3,a3,16
c3c02f8c:	8cc20000 	lw	v0,0(a2)
c3c02f90:	ace20000 	sw	v0,0(a3)
c3c02f94:	8e300028 	lw	s0,40(s1)
c3c02f98:	2404ffff 	li	a0,-1
c3c02f9c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c02fa0:	ae240030 	sw	a0,48(s1)
c3c02fa4:	0cf03037 	jal	0xc3c0c0dc <stub_OSSemPost>
c3c02fa8:	02002021 	move	a0,s0
c3c02fac:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c02fb0:	00000000 	nop
c3c02fb4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c02fb8:	00000000 	nop
c3c02fbc:	02401021 	move	v0,s2
c3c02fc0:	8fbf0024 	lw	ra,36(sp)
c3c02fc4:	8fb20020 	lw	s2,32(sp)
c3c02fc8:	8fb1001c 	lw	s1,28(sp)
c3c02fcc:	8fb00018 	lw	s0,24(sp)
c3c02fd0:	03e00008 	jr	ra
c3c02fd4:	27bd0028 	addiu	sp,sp,40
c3c02fd8:	0cf03085 	jal	0xc3c0c214
c3c02fdc:	24120016 	li	s2,22
c3c02fe0:	00408021 	move	s0,v0
c3c02fe4:	3c04c3c1 	lui	a0,0xc3c1
c3c02fe8:	3c02c3c1 	lui	v0,0xc3c1
c3c02fec:	2484d1fc 	addiu	a0,a0,-11780
c3c02ff0:	2445c50c 	addiu	a1,v0,-15092
c3c02ff4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c02ff8:	2406005c 	li	a2,92
c3c02ffc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03000:	02002021 	move	a0,s0
c3c03004:	1000ffeb 	b	0xc3c02fb4
c3c03008:	00000000 	nop
c3c0300c:	0cf01397 	jal	0xc3c04e5c <libc_sys_api_63>
c3c03010:	27a40010 	addiu	a0,sp,16
c3c03014:	8e290030 	lw	t1,48(s1)
c3c03018:	8fa80010 	lw	t0,16(sp)
c3c0301c:	51280010 	beql	t1,t0,0xc3c03060
c3c03020:	8e2d003c 	lw	t5,60(s1)
c3c03024:	0cf03085 	jal	0xc3c0c214
c3c03028:	00000000 	nop
c3c0302c:	3c0bc3c1 	lui	t3,0xc3c1
c3c03030:	3c0ac3c1 	lui	t2,0xc3c1
c3c03034:	2544d3fc 	addiu	a0,t2,-11268
c3c03038:	2565c50c 	addiu	a1,t3,-15092
c3c0303c:	24060067 	li	a2,103
c3c03040:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03044:	00408821 	move	s1,v0
c3c03048:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0304c:	02202021 	move	a0,s1
c3c03050:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c03054:	00000000 	nop
c3c03058:	1000ffd9 	b	0xc3c02fc0
c3c0305c:	24020001 	li	v0,1
c3c03060:	240c0001 	li	t4,1
c3c03064:	55acffb5 	bnel	t5,t4,0xc3c02f3c
c3c03068:	8e300028 	lw	s0,40(s1)
c3c0306c:	8e22002c 	lw	v0,44(s1)
c3c03070:	1840ffb1 	blez	v0,0xc3c02f38
c3c03074:	244effff 	addiu	t6,v0,-1
c3c03078:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0307c:	ae2e002c 	sw	t6,44(s1)
c3c03080:	1000ffcf 	b	0xc3c02fc0
c3c03084:	00001021 	move	v0,zero
c3c03088:	0cf03085 	jal	0xc3c0c214
c3c0308c:	00000000 	nop
c3c03090:	3c18c3c1 	lui	t8,0xc3c1
c3c03094:	3c0fc3c1 	lui	t7,0xc3c1
c3c03098:	25e4d3b4 	addiu	a0,t7,-11340
c3c0309c:	2705c50c 	addiu	a1,t8,-15092
c3c030a0:	24060080 	li	a2,128
c3c030a4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c030a8:	00409021 	move	s2,v0
c3c030ac:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c030b0:	02402021 	move	a0,s2
c3c030b4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c030b8:	00000000 	nop
c3c030bc:	1000ffc0 	b	0xc3c02fc0
c3c030c0:	2402000b 	li	v0,11

c3c030c4 <pthread_mutexattr_destroy>:
c3c030c4:	27bdffe8 	addiu	sp,sp,-24
c3c030c8:	afbf0014 	sw	ra,20(sp)
c3c030cc:	10800006 	beqz	a0,0xc3c030e8
c3c030d0:	afb00010 	sw	s0,16(sp)
c3c030d4:	8c830000 	lw	v1,0(a0)
c3c030d8:	3c056d75 	lui	a1,0x6d75
c3c030dc:	34a26174 	ori	v0,a1,0x6174
c3c030e0:	1062000d 	beq	v1,v0,0xc3c03118
c3c030e4:	00002021 	move	a0,zero
c3c030e8:	0cf03085 	jal	0xc3c0c214
c3c030ec:	00000000 	nop
c3c030f0:	3c06c3c1 	lui	a2,0xc3c1
c3c030f4:	3c04c3c1 	lui	a0,0xc3c1
c3c030f8:	24c5c524 	addiu	a1,a2,-15068
c3c030fc:	00408021 	move	s0,v0
c3c03100:	2484d1fc 	addiu	a0,a0,-11780
c3c03104:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03108:	2406004b 	li	a2,75
c3c0310c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03110:	02002021 	move	a0,s0
c3c03114:	24040016 	li	a0,22
c3c03118:	8fbf0014 	lw	ra,20(sp)
c3c0311c:	8fb00010 	lw	s0,16(sp)
c3c03120:	00801021 	move	v0,a0
c3c03124:	03e00008 	jr	ra
c3c03128:	27bd0018 	addiu	sp,sp,24

c3c0312c <pthread_mutexattr_getpshared>:
c3c0312c:	27bdffe8 	addiu	sp,sp,-24
c3c03130:	afbf0014 	sw	ra,20(sp)
c3c03134:	10800006 	beqz	a0,0xc3c03150
c3c03138:	afb00010 	sw	s0,16(sp)
c3c0313c:	3c066d75 	lui	a2,0x6d75
c3c03140:	8c830000 	lw	v1,0(a0)
c3c03144:	34c26174 	ori	v0,a2,0x6174
c3c03148:	50620012 	beql	v1,v0,0xc3c03194
c3c0314c:	8c830004 	lw	v1,4(a0)
c3c03150:	0cf03085 	jal	0xc3c0c214
c3c03154:	00000000 	nop
c3c03158:	3c07c3c1 	lui	a3,0xc3c1
c3c0315c:	3c05c3c1 	lui	a1,0xc3c1
c3c03160:	00408021 	move	s0,v0
c3c03164:	24e4d1fc 	addiu	a0,a3,-11780
c3c03168:	2406004a 	li	a2,74
c3c0316c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03170:	24a5c540 	addiu	a1,a1,-15040
c3c03174:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03178:	02002021 	move	a0,s0
c3c0317c:	24060016 	li	a2,22
c3c03180:	8fbf0014 	lw	ra,20(sp)
c3c03184:	8fb00010 	lw	s0,16(sp)
c3c03188:	00c01021 	move	v0,a2
c3c0318c:	03e00008 	jr	ra
c3c03190:	27bd0018 	addiu	sp,sp,24
c3c03194:	2c640002 	sltiu	a0,v1,2
c3c03198:	1080ffed 	beqz	a0,0xc3c03150
c3c0319c:	00003021 	move	a2,zero
c3c031a0:	8fbf0014 	lw	ra,20(sp)
c3c031a4:	8fb00010 	lw	s0,16(sp)
c3c031a8:	00c01021 	move	v0,a2
c3c031ac:	27bd0018 	addiu	sp,sp,24
c3c031b0:	03e00008 	jr	ra
c3c031b4:	aca30000 	sw	v1,0(a1)

c3c031b8 <pthread_mutexattr_gettype>:
c3c031b8:	27bdffe8 	addiu	sp,sp,-24
c3c031bc:	afbf0014 	sw	ra,20(sp)
c3c031c0:	10800006 	beqz	a0,0xc3c031dc
c3c031c4:	afb00010 	sw	s0,16(sp)
c3c031c8:	3c076d75 	lui	a3,0x6d75
c3c031cc:	8c830000 	lw	v1,0(a0)
c3c031d0:	34e26174 	ori	v0,a3,0x6174
c3c031d4:	10620012 	beq	v1,v0,0xc3c03220
c3c031d8:	00003021 	move	a2,zero
c3c031dc:	0cf03085 	jal	0xc3c0c214
c3c031e0:	00000000 	nop
c3c031e4:	3c04c3c1 	lui	a0,0xc3c1
c3c031e8:	3c05c3c1 	lui	a1,0xc3c1
c3c031ec:	00408021 	move	s0,v0
c3c031f0:	24060065 	li	a2,101
c3c031f4:	2484d1fc 	addiu	a0,a0,-11780
c3c031f8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c031fc:	24a5c560 	addiu	a1,a1,-15008
c3c03200:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03204:	02002021 	move	a0,s0
c3c03208:	24060016 	li	a2,22
c3c0320c:	8fbf0014 	lw	ra,20(sp)
c3c03210:	8fb00010 	lw	s0,16(sp)
c3c03214:	00c01021 	move	v0,a2
c3c03218:	03e00008 	jr	ra
c3c0321c:	27bd0018 	addiu	sp,sp,24
c3c03220:	8c840008 	lw	a0,8(a0)
c3c03224:	388b0002 	xori	t3,a0,0x2
c3c03228:	000b502b 	sltu	t2,zero,t3
c3c0322c:	0004482b 	sltu	t1,zero,a0
c3c03230:	012a4024 	and	t0,t1,t2
c3c03234:	11000006 	beqz	t0,0xc3c03250
c3c03238:	8fbf0014 	lw	ra,20(sp)
c3c0323c:	240c0001 	li	t4,1
c3c03240:	108c0004 	beq	a0,t4,0xc3c03254
c3c03244:	8fb00010 	lw	s0,16(sp)
c3c03248:	1480ffe4 	bnez	a0,0xc3c031dc
c3c0324c:	00000000 	nop
c3c03250:	8fb00010 	lw	s0,16(sp)
c3c03254:	00c01021 	move	v0,a2
c3c03258:	27bd0018 	addiu	sp,sp,24
c3c0325c:	03e00008 	jr	ra
c3c03260:	aca40000 	sw	a0,0(a1)

c3c03264 <pthread_mutexattr_init>:
c3c03264:	10800007 	beqz	a0,0xc3c03284
c3c03268:	24020016 	li	v0,22
c3c0326c:	3c036d75 	lui	v1,0x6d75
c3c03270:	34626174 	ori	v0,v1,0x6174
c3c03274:	ac820000 	sw	v0,0(a0)
c3c03278:	ac800008 	sw	zero,8(a0)
c3c0327c:	ac800004 	sw	zero,4(a0)
c3c03280:	00001021 	move	v0,zero
c3c03284:	03e00008 	jr	ra
c3c03288:	00000000 	nop

c3c0328c <pthread_mutexattr_setpshared>:
c3c0328c:	27bdffe8 	addiu	sp,sp,-24
c3c03290:	2ca20002 	sltiu	v0,a1,2
c3c03294:	afbf0014 	sw	ra,20(sp)
c3c03298:	afb00010 	sw	s0,16(sp)
c3c0329c:	10800009 	beqz	a0,0xc3c032c4
c3c032a0:	38460001 	xori	a2,v0,0x1
c3c032a4:	8c8a0000 	lw	t2,0(a0)
c3c032a8:	3c0c6d75 	lui	t4,0x6d75
c3c032ac:	358b6174 	ori	t3,t4,0x6174
c3c032b0:	014b4826 	xor	t1,t2,t3
c3c032b4:	0009402b 	sltu	t0,zero,t1
c3c032b8:	01061825 	or	v1,t0,a2
c3c032bc:	10600012 	beqz	v1,0xc3c03308
c3c032c0:	00003821 	move	a3,zero
c3c032c4:	0cf03085 	jal	0xc3c0c214
c3c032c8:	00000000 	nop
c3c032cc:	3c04c3c1 	lui	a0,0xc3c1
c3c032d0:	3c05c3c1 	lui	a1,0xc3c1
c3c032d4:	00408021 	move	s0,v0
c3c032d8:	2484d1fc 	addiu	a0,a0,-11780
c3c032dc:	24a5c57c 	addiu	a1,a1,-14980
c3c032e0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c032e4:	2406004b 	li	a2,75
c3c032e8:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c032ec:	02002021 	move	a0,s0
c3c032f0:	24070016 	li	a3,22
c3c032f4:	8fbf0014 	lw	ra,20(sp)
c3c032f8:	8fb00010 	lw	s0,16(sp)
c3c032fc:	00e01021 	move	v0,a3
c3c03300:	03e00008 	jr	ra
c3c03304:	27bd0018 	addiu	sp,sp,24
c3c03308:	8fbf0014 	lw	ra,20(sp)
c3c0330c:	8fb00010 	lw	s0,16(sp)
c3c03310:	00e01021 	move	v0,a3
c3c03314:	27bd0018 	addiu	sp,sp,24
c3c03318:	03e00008 	jr	ra
c3c0331c:	ac850004 	sw	a1,4(a0)

c3c03320 <pthread_mutexattr_settype>:
c3c03320:	27bdffe8 	addiu	sp,sp,-24
c3c03324:	afbf0014 	sw	ra,20(sp)
c3c03328:	afb00010 	sw	s0,16(sp)
c3c0332c:	10800009 	beqz	a0,0xc3c03354
c3c03330:	00804021 	move	t0,a0
c3c03334:	38a60002 	xori	a2,a1,0x2
c3c03338:	3c026d75 	lui	v0,0x6d75
c3c0333c:	8c840000 	lw	a0,0(a0)
c3c03340:	0006482b 	sltu	t1,zero,a2
c3c03344:	34436174 	ori	v1,v0,0x6174
c3c03348:	0005302b 	sltu	a2,zero,a1
c3c0334c:	10830011 	beq	a0,v1,0xc3c03394
c3c03350:	00c93824 	and	a3,a2,t1
c3c03354:	0cf03085 	jal	0xc3c0c214
c3c03358:	00000000 	nop
c3c0335c:	3c07c3c1 	lui	a3,0xc3c1
c3c03360:	3c05c3c1 	lui	a1,0xc3c1
c3c03364:	00408021 	move	s0,v0
c3c03368:	24e4d1fc 	addiu	a0,a3,-11780
c3c0336c:	24a5c59c 	addiu	a1,a1,-14948
c3c03370:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03374:	24060069 	li	a2,105
c3c03378:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0337c:	02002021 	move	a0,s0
c3c03380:	8fbf0014 	lw	ra,20(sp)
c3c03384:	8fb00010 	lw	s0,16(sp)
c3c03388:	24020016 	li	v0,22
c3c0338c:	03e00008 	jr	ra
c3c03390:	27bd0018 	addiu	sp,sp,24
c3c03394:	38ab0001 	xori	t3,a1,0x1
c3c03398:	000b502b 	sltu	t2,zero,t3
c3c0339c:	10e00003 	beqz	a3,0xc3c033ac
c3c033a0:	01461024 	and	v0,t2,a2
c3c033a4:	1440ffeb 	bnez	v0,0xc3c03354
c3c033a8:	00000000 	nop
c3c033ac:	8fbf0014 	lw	ra,20(sp)
c3c033b0:	8fb00010 	lw	s0,16(sp)
c3c033b4:	00001021 	move	v0,zero
c3c033b8:	27bd0018 	addiu	sp,sp,24
c3c033bc:	03e00008 	jr	ra
c3c033c0:	ad050008 	sw	a1,8(t0)

c3c033c4 <pthread_attr_destroy>:
c3c033c4:	27bdffe8 	addiu	sp,sp,-24
c3c033c8:	3c05c3c1 	lui	a1,0xc3c1
c3c033cc:	afb00010 	sw	s0,16(sp)
c3c033d0:	afbf0014 	sw	ra,20(sp)
c3c033d4:	24a5d47c 	addiu	a1,a1,-11140
c3c033d8:	24060004 	li	a2,4
c3c033dc:	10800007 	beqz	a0,0xc3c033fc
c3c033e0:	00808021 	move	s0,a0
c3c033e4:	0cf02e95 	jal	0xc3c0ba54
c3c033e8:	00000000 	nop
c3c033ec:	02002021 	move	a0,s0
c3c033f0:	00002821 	move	a1,zero
c3c033f4:	10400011 	beqz	v0,0xc3c0343c
c3c033f8:	24060004 	li	a2,4
c3c033fc:	0cf03085 	jal	0xc3c0c214
c3c03400:	00000000 	nop
c3c03404:	00408021 	move	s0,v0
c3c03408:	3c04c3c1 	lui	a0,0xc3c1
c3c0340c:	3c02c3c1 	lui	v0,0xc3c1
c3c03410:	2484d1fc 	addiu	a0,a0,-11780
c3c03414:	2445c5b8 	addiu	a1,v0,-14920
c3c03418:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0341c:	2406004b 	li	a2,75
c3c03420:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03424:	02002021 	move	a0,s0
c3c03428:	8fbf0014 	lw	ra,20(sp)
c3c0342c:	8fb00010 	lw	s0,16(sp)
c3c03430:	24020016 	li	v0,22
c3c03434:	03e00008 	jr	ra
c3c03438:	27bd0018 	addiu	sp,sp,24
c3c0343c:	0cf02fc8 	jal	0xc3c0bf20
c3c03440:	00000000 	nop
c3c03444:	8fbf0014 	lw	ra,20(sp)
c3c03448:	8fb00010 	lw	s0,16(sp)
c3c0344c:	00001021 	move	v0,zero
c3c03450:	03e00008 	jr	ra
c3c03454:	27bd0018 	addiu	sp,sp,24

c3c03458 <pthread_attr_getdetachstate>:
c3c03458:	27bdffe0 	addiu	sp,sp,-32
c3c0345c:	afb10014 	sw	s1,20(sp)
c3c03460:	00a08821 	move	s1,a1
c3c03464:	2c870001 	sltiu	a3,a0,1
c3c03468:	2e230001 	sltiu	v1,s1,1
c3c0346c:	3c05c3c1 	lui	a1,0xc3c1
c3c03470:	00e31025 	or	v0,a3,v1
c3c03474:	afb00010 	sw	s0,16(sp)
c3c03478:	afbf0018 	sw	ra,24(sp)
c3c0347c:	00808021 	move	s0,a0
c3c03480:	24a5d47c 	addiu	a1,a1,-11140
c3c03484:	14400005 	bnez	v0,0xc3c0349c
c3c03488:	24060004 	li	a2,4
c3c0348c:	0cf02e95 	jal	0xc3c0ba54
c3c03490:	00000000 	nop
c3c03494:	50400013 	beqzl	v0,0xc3c034e4
c3c03498:	8e080020 	lw	t0,32(s0)
c3c0349c:	0cf03085 	jal	0xc3c0c214
c3c034a0:	00000000 	nop
c3c034a4:	3c06c3c1 	lui	a2,0xc3c1
c3c034a8:	3c04c3c1 	lui	a0,0xc3c1
c3c034ac:	00408021 	move	s0,v0
c3c034b0:	24c5c5d0 	addiu	a1,a2,-14896
c3c034b4:	2484d1fc 	addiu	a0,a0,-11780
c3c034b8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c034bc:	24060049 	li	a2,73
c3c034c0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c034c4:	02002021 	move	a0,s0
c3c034c8:	24030016 	li	v1,22
c3c034cc:	8fbf0018 	lw	ra,24(sp)
c3c034d0:	8fb10014 	lw	s1,20(sp)
c3c034d4:	8fb00010 	lw	s0,16(sp)
c3c034d8:	00601021 	move	v0,v1
c3c034dc:	03e00008 	jr	ra
c3c034e0:	27bd0020 	addiu	sp,sp,32
c3c034e4:	00001821 	move	v1,zero
c3c034e8:	ae280000 	sw	t0,0(s1)
c3c034ec:	8fbf0018 	lw	ra,24(sp)
c3c034f0:	8fb10014 	lw	s1,20(sp)
c3c034f4:	8fb00010 	lw	s0,16(sp)
c3c034f8:	00601021 	move	v0,v1
c3c034fc:	03e00008 	jr	ra
c3c03500:	27bd0020 	addiu	sp,sp,32

c3c03504 <pthread_attr_getinheritsched>:
c3c03504:	27bdffe0 	addiu	sp,sp,-32
c3c03508:	afb10014 	sw	s1,20(sp)
c3c0350c:	00a08821 	move	s1,a1
c3c03510:	2c870001 	sltiu	a3,a0,1
c3c03514:	2e230001 	sltiu	v1,s1,1
c3c03518:	3c05c3c1 	lui	a1,0xc3c1
c3c0351c:	00e31025 	or	v0,a3,v1
c3c03520:	afb00010 	sw	s0,16(sp)
c3c03524:	afbf0018 	sw	ra,24(sp)
c3c03528:	00808021 	move	s0,a0
c3c0352c:	24a5d47c 	addiu	a1,a1,-11140
c3c03530:	14400005 	bnez	v0,0xc3c03548
c3c03534:	24060004 	li	a2,4
c3c03538:	0cf02e95 	jal	0xc3c0ba54
c3c0353c:	00000000 	nop
c3c03540:	50400013 	beqzl	v0,0xc3c03590
c3c03544:	8e080010 	lw	t0,16(s0)
c3c03548:	0cf03085 	jal	0xc3c0c214
c3c0354c:	00000000 	nop
c3c03550:	3c06c3c1 	lui	a2,0xc3c1
c3c03554:	3c04c3c1 	lui	a0,0xc3c1
c3c03558:	00408021 	move	s0,v0
c3c0355c:	24c5c5ec 	addiu	a1,a2,-14868
c3c03560:	2484d1fc 	addiu	a0,a0,-11780
c3c03564:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03568:	24060041 	li	a2,65
c3c0356c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03570:	02002021 	move	a0,s0
c3c03574:	24030016 	li	v1,22
c3c03578:	8fbf0018 	lw	ra,24(sp)
c3c0357c:	8fb10014 	lw	s1,20(sp)
c3c03580:	8fb00010 	lw	s0,16(sp)
c3c03584:	00601021 	move	v0,v1
c3c03588:	03e00008 	jr	ra
c3c0358c:	27bd0020 	addiu	sp,sp,32
c3c03590:	00001821 	move	v1,zero
c3c03594:	ae280000 	sw	t0,0(s1)
c3c03598:	8fbf0018 	lw	ra,24(sp)
c3c0359c:	8fb10014 	lw	s1,20(sp)
c3c035a0:	8fb00010 	lw	s0,16(sp)
c3c035a4:	00601021 	move	v0,v1
c3c035a8:	03e00008 	jr	ra
c3c035ac:	27bd0020 	addiu	sp,sp,32

c3c035b0 <pthread_attr_getschedparam>:
c3c035b0:	27bdffe0 	addiu	sp,sp,-32
c3c035b4:	afb10014 	sw	s1,20(sp)
c3c035b8:	00a08821 	move	s1,a1
c3c035bc:	2c870001 	sltiu	a3,a0,1
c3c035c0:	2e230001 	sltiu	v1,s1,1
c3c035c4:	3c05c3c1 	lui	a1,0xc3c1
c3c035c8:	00e31025 	or	v0,a3,v1
c3c035cc:	afb00010 	sw	s0,16(sp)
c3c035d0:	afbf0018 	sw	ra,24(sp)
c3c035d4:	00808021 	move	s0,a0
c3c035d8:	24a5d47c 	addiu	a1,a1,-11140
c3c035dc:	14400005 	bnez	v0,0xc3c035f4
c3c035e0:	24060004 	li	a2,4
c3c035e4:	0cf02e95 	jal	0xc3c0ba54
c3c035e8:	00000000 	nop
c3c035ec:	50400013 	beqzl	v0,0xc3c0363c
c3c035f0:	8e080018 	lw	t0,24(s0)
c3c035f4:	0cf03085 	jal	0xc3c0c214
c3c035f8:	00000000 	nop
c3c035fc:	3c06c3c1 	lui	a2,0xc3c1
c3c03600:	3c04c3c1 	lui	a0,0xc3c1
c3c03604:	00408021 	move	s0,v0
c3c03608:	24c5c60c 	addiu	a1,a2,-14836
c3c0360c:	2484d1fc 	addiu	a0,a0,-11780
c3c03610:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03614:	2406004f 	li	a2,79
c3c03618:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0361c:	02002021 	move	a0,s0
c3c03620:	24030016 	li	v1,22
c3c03624:	8fbf0018 	lw	ra,24(sp)
c3c03628:	8fb10014 	lw	s1,20(sp)
c3c0362c:	8fb00010 	lw	s0,16(sp)
c3c03630:	00601021 	move	v0,v1
c3c03634:	03e00008 	jr	ra
c3c03638:	27bd0020 	addiu	sp,sp,32
c3c0363c:	00001821 	move	v1,zero
c3c03640:	ae280000 	sw	t0,0(s1)
c3c03644:	8fbf0018 	lw	ra,24(sp)
c3c03648:	8fb10014 	lw	s1,20(sp)
c3c0364c:	8fb00010 	lw	s0,16(sp)
c3c03650:	00601021 	move	v0,v1
c3c03654:	03e00008 	jr	ra
c3c03658:	27bd0020 	addiu	sp,sp,32

c3c0365c <pthread_attr_getschedpolicy>:
c3c0365c:	27bdffe0 	addiu	sp,sp,-32
c3c03660:	afb10014 	sw	s1,20(sp)
c3c03664:	00a08821 	move	s1,a1
c3c03668:	2c870001 	sltiu	a3,a0,1
c3c0366c:	2e230001 	sltiu	v1,s1,1
c3c03670:	3c05c3c1 	lui	a1,0xc3c1
c3c03674:	00e31025 	or	v0,a3,v1
c3c03678:	afb00010 	sw	s0,16(sp)
c3c0367c:	afbf0018 	sw	ra,24(sp)
c3c03680:	00808021 	move	s0,a0
c3c03684:	24a5d47c 	addiu	a1,a1,-11140
c3c03688:	14400005 	bnez	v0,0xc3c036a0
c3c0368c:	24060004 	li	a2,4
c3c03690:	0cf02e95 	jal	0xc3c0ba54
c3c03694:	00000000 	nop
c3c03698:	50400013 	beqzl	v0,0xc3c036e8
c3c0369c:	8e08001c 	lw	t0,28(s0)
c3c036a0:	0cf03085 	jal	0xc3c0c214
c3c036a4:	00000000 	nop
c3c036a8:	3c06c3c1 	lui	a2,0xc3c1
c3c036ac:	3c04c3c1 	lui	a0,0xc3c1
c3c036b0:	00408021 	move	s0,v0
c3c036b4:	24c5c628 	addiu	a1,a2,-14808
c3c036b8:	2484d1fc 	addiu	a0,a0,-11780
c3c036bc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c036c0:	24060047 	li	a2,71
c3c036c4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c036c8:	02002021 	move	a0,s0
c3c036cc:	24030016 	li	v1,22
c3c036d0:	8fbf0018 	lw	ra,24(sp)
c3c036d4:	8fb10014 	lw	s1,20(sp)
c3c036d8:	8fb00010 	lw	s0,16(sp)
c3c036dc:	00601021 	move	v0,v1
c3c036e0:	03e00008 	jr	ra
c3c036e4:	27bd0020 	addiu	sp,sp,32
c3c036e8:	00001821 	move	v1,zero
c3c036ec:	ae280000 	sw	t0,0(s1)
c3c036f0:	8fbf0018 	lw	ra,24(sp)
c3c036f4:	8fb10014 	lw	s1,20(sp)
c3c036f8:	8fb00010 	lw	s0,16(sp)
c3c036fc:	00601021 	move	v0,v1
c3c03700:	03e00008 	jr	ra
c3c03704:	27bd0020 	addiu	sp,sp,32

c3c03708 <pthread_attr_getscope>:
c3c03708:	27bdffe0 	addiu	sp,sp,-32
c3c0370c:	afb10014 	sw	s1,20(sp)
c3c03710:	00a08821 	move	s1,a1
c3c03714:	2c870001 	sltiu	a3,a0,1
c3c03718:	2e230001 	sltiu	v1,s1,1
c3c0371c:	3c05c3c1 	lui	a1,0xc3c1
c3c03720:	00e31025 	or	v0,a3,v1
c3c03724:	afb00010 	sw	s0,16(sp)
c3c03728:	afbf0018 	sw	ra,24(sp)
c3c0372c:	00808021 	move	s0,a0
c3c03730:	24a5d47c 	addiu	a1,a1,-11140
c3c03734:	14400005 	bnez	v0,0xc3c0374c
c3c03738:	24060004 	li	a2,4
c3c0373c:	0cf02e95 	jal	0xc3c0ba54
c3c03740:	00000000 	nop
c3c03744:	50400013 	beqzl	v0,0xc3c03794
c3c03748:	8e080014 	lw	t0,20(s0)
c3c0374c:	0cf03085 	jal	0xc3c0c214
c3c03750:	00000000 	nop
c3c03754:	3c06c3c1 	lui	a2,0xc3c1
c3c03758:	3c04c3c1 	lui	a0,0xc3c1
c3c0375c:	00408021 	move	s0,v0
c3c03760:	24c5c644 	addiu	a1,a2,-14780
c3c03764:	2484d1fc 	addiu	a0,a0,-11780
c3c03768:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0376c:	2406004e 	li	a2,78
c3c03770:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03774:	02002021 	move	a0,s0
c3c03778:	24030016 	li	v1,22
c3c0377c:	8fbf0018 	lw	ra,24(sp)
c3c03780:	8fb10014 	lw	s1,20(sp)
c3c03784:	8fb00010 	lw	s0,16(sp)
c3c03788:	00601021 	move	v0,v1
c3c0378c:	03e00008 	jr	ra
c3c03790:	27bd0020 	addiu	sp,sp,32
c3c03794:	00001821 	move	v1,zero
c3c03798:	ae280000 	sw	t0,0(s1)
c3c0379c:	8fbf0018 	lw	ra,24(sp)
c3c037a0:	8fb10014 	lw	s1,20(sp)
c3c037a4:	8fb00010 	lw	s0,16(sp)
c3c037a8:	00601021 	move	v0,v1
c3c037ac:	03e00008 	jr	ra
c3c037b0:	27bd0020 	addiu	sp,sp,32

c3c037b4 <pthread_attr_getstack>:
c3c037b4:	27bdffe0 	addiu	sp,sp,-32
c3c037b8:	afb20018 	sw	s2,24(sp)
c3c037bc:	00a09021 	move	s2,a1
c3c037c0:	2e430001 	sltiu	v1,s2,1
c3c037c4:	2c850001 	sltiu	a1,a0,1
c3c037c8:	00a31025 	or	v0,a1,v1
c3c037cc:	afb10014 	sw	s1,20(sp)
c3c037d0:	afb00010 	sw	s0,16(sp)
c3c037d4:	afbf001c 	sw	ra,28(sp)
c3c037d8:	00808021 	move	s0,a0
c3c037dc:	14400009 	bnez	v0,0xc3c03804
c3c037e0:	00c08821 	move	s1,a2
c3c037e4:	3c06c3c1 	lui	a2,0xc3c1
c3c037e8:	24c5d47c 	addiu	a1,a2,-11140
c3c037ec:	12200005 	beqz	s1,0xc3c03804
c3c037f0:	24060004 	li	a2,4
c3c037f4:	0cf02e95 	jal	0xc3c0ba54
c3c037f8:	00000000 	nop
c3c037fc:	50400013 	beqzl	v0,0xc3c0384c
c3c03800:	8e090008 	lw	t1,8(s0)
c3c03804:	0cf03085 	jal	0xc3c0c214
c3c03808:	00000000 	nop
c3c0380c:	3c07c3c1 	lui	a3,0xc3c1
c3c03810:	3c04c3c1 	lui	a0,0xc3c1
c3c03814:	00408021 	move	s0,v0
c3c03818:	2484d1fc 	addiu	a0,a0,-11780
c3c0381c:	24e5c65c 	addiu	a1,a3,-14756
c3c03820:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03824:	24060043 	li	a2,67
c3c03828:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0382c:	02002021 	move	a0,s0
c3c03830:	8fbf001c 	lw	ra,28(sp)
c3c03834:	8fb20018 	lw	s2,24(sp)
c3c03838:	8fb10014 	lw	s1,20(sp)
c3c0383c:	8fb00010 	lw	s0,16(sp)
c3c03840:	24020016 	li	v0,22
c3c03844:	03e00008 	jr	ra
c3c03848:	27bd0020 	addiu	sp,sp,32
c3c0384c:	8e080004 	lw	t0,4(s0)
c3c03850:	ae290000 	sw	t1,0(s1)
c3c03854:	ae480000 	sw	t0,0(s2)
c3c03858:	8fbf001c 	lw	ra,28(sp)
c3c0385c:	8fb20018 	lw	s2,24(sp)
c3c03860:	8fb10014 	lw	s1,20(sp)
c3c03864:	8fb00010 	lw	s0,16(sp)
c3c03868:	00001021 	move	v0,zero
c3c0386c:	03e00008 	jr	ra
c3c03870:	27bd0020 	addiu	sp,sp,32

c3c03874 <pthread_attr_getstacksize>:
c3c03874:	27bdffe0 	addiu	sp,sp,-32
c3c03878:	afb10014 	sw	s1,20(sp)
c3c0387c:	00a08821 	move	s1,a1
c3c03880:	2c870001 	sltiu	a3,a0,1
c3c03884:	2e230001 	sltiu	v1,s1,1
c3c03888:	3c05c3c1 	lui	a1,0xc3c1
c3c0388c:	00e31025 	or	v0,a3,v1
c3c03890:	afb00010 	sw	s0,16(sp)
c3c03894:	afbf0018 	sw	ra,24(sp)
c3c03898:	00808021 	move	s0,a0
c3c0389c:	24a5d47c 	addiu	a1,a1,-11140
c3c038a0:	14400005 	bnez	v0,0xc3c038b8
c3c038a4:	24060004 	li	a2,4
c3c038a8:	0cf02e95 	jal	0xc3c0ba54
c3c038ac:	00000000 	nop
c3c038b0:	50400013 	beqzl	v0,0xc3c03900
c3c038b4:	8e080008 	lw	t0,8(s0)
c3c038b8:	0cf03085 	jal	0xc3c0c214
c3c038bc:	00000000 	nop
c3c038c0:	3c06c3c1 	lui	a2,0xc3c1
c3c038c4:	3c04c3c1 	lui	a0,0xc3c1
c3c038c8:	00408021 	move	s0,v0
c3c038cc:	24c5c674 	addiu	a1,a2,-14732
c3c038d0:	2484d1fc 	addiu	a0,a0,-11780
c3c038d4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c038d8:	24060041 	li	a2,65
c3c038dc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c038e0:	02002021 	move	a0,s0
c3c038e4:	24030016 	li	v1,22
c3c038e8:	8fbf0018 	lw	ra,24(sp)
c3c038ec:	8fb10014 	lw	s1,20(sp)
c3c038f0:	8fb00010 	lw	s0,16(sp)
c3c038f4:	00601021 	move	v0,v1
c3c038f8:	03e00008 	jr	ra
c3c038fc:	27bd0020 	addiu	sp,sp,32
c3c03900:	00001821 	move	v1,zero
c3c03904:	ae280000 	sw	t0,0(s1)
c3c03908:	8fbf0018 	lw	ra,24(sp)
c3c0390c:	8fb10014 	lw	s1,20(sp)
c3c03910:	8fb00010 	lw	s0,16(sp)
c3c03914:	00601021 	move	v0,v1
c3c03918:	03e00008 	jr	ra
c3c0391c:	27bd0020 	addiu	sp,sp,32

c3c03920 <pthread_attr_init>:
c3c03920:	27bdffe8 	addiu	sp,sp,-24
c3c03924:	3c05c3c1 	lui	a1,0xc3c1
c3c03928:	afb00010 	sw	s0,16(sp)
c3c0392c:	afbf0014 	sw	ra,20(sp)
c3c03930:	24a5d47c 	addiu	a1,a1,-11140
c3c03934:	24060004 	li	a2,4
c3c03938:	10800012 	beqz	a0,0xc3c03984
c3c0393c:	00808021 	move	s0,a0
c3c03940:	0cf02f48 	jal	0xc3c0bd20
c3c03944:	00000000 	nop
c3c03948:	24030001 	li	v1,1
c3c0394c:	24060006 	li	a2,6
c3c03950:	ae060018 	sw	a2,24(s0)
c3c03954:	ae030020 	sw	v1,32(s0)
c3c03958:	ae000004 	sw	zero,4(s0)
c3c0395c:	ae000008 	sw	zero,8(s0)
c3c03960:	ae00000c 	sw	zero,12(s0)
c3c03964:	ae030010 	sw	v1,16(s0)
c3c03968:	ae030014 	sw	v1,20(s0)
c3c0396c:	ae03001c 	sw	v1,28(s0)
c3c03970:	8fbf0014 	lw	ra,20(sp)
c3c03974:	8fb00010 	lw	s0,16(sp)
c3c03978:	00001021 	move	v0,zero
c3c0397c:	03e00008 	jr	ra
c3c03980:	27bd0018 	addiu	sp,sp,24
c3c03984:	0cf03085 	jal	0xc3c0c214
c3c03988:	00000000 	nop
c3c0398c:	00408021 	move	s0,v0
c3c03990:	3c04c3c1 	lui	a0,0xc3c1
c3c03994:	3c02c3c1 	lui	v0,0xc3c1
c3c03998:	2484d1fc 	addiu	a0,a0,-11780
c3c0399c:	2445c690 	addiu	a1,v0,-14704
c3c039a0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c039a4:	24060088 	li	a2,136
c3c039a8:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c039ac:	02002021 	move	a0,s0
c3c039b0:	8fbf0014 	lw	ra,20(sp)
c3c039b4:	8fb00010 	lw	s0,16(sp)
c3c039b8:	24020016 	li	v0,22
c3c039bc:	03e00008 	jr	ra
c3c039c0:	27bd0018 	addiu	sp,sp,24

c3c039c4 <pthread_attr_setdetachstate>:
c3c039c4:	27bdffe0 	addiu	sp,sp,-32
c3c039c8:	afb00010 	sw	s0,16(sp)
c3c039cc:	00a08021 	move	s0,a1
c3c039d0:	3c05c3c1 	lui	a1,0xc3c1
c3c039d4:	afb10014 	sw	s1,20(sp)
c3c039d8:	afbf0018 	sw	ra,24(sp)
c3c039dc:	24060004 	li	a2,4
c3c039e0:	00808821 	move	s1,a0
c3c039e4:	1080000d 	beqz	a0,0xc3c03a1c
c3c039e8:	24a5d47c 	addiu	a1,a1,-11140
c3c039ec:	0cf02e95 	jal	0xc3c0ba54
c3c039f0:	00000000 	nop
c3c039f4:	14400009 	bnez	v0,0xc3c03a1c
c3c039f8:	2e030002 	sltiu	v1,s0,2
c3c039fc:	10600007 	beqz	v1,0xc3c03a1c
c3c03a00:	8fbf0018 	lw	ra,24(sp)
c3c03a04:	ae300020 	sw	s0,32(s1)
c3c03a08:	8fb10014 	lw	s1,20(sp)
c3c03a0c:	8fb00010 	lw	s0,16(sp)
c3c03a10:	00001021 	move	v0,zero
c3c03a14:	03e00008 	jr	ra
c3c03a18:	27bd0020 	addiu	sp,sp,32
c3c03a1c:	0cf03085 	jal	0xc3c0c214
c3c03a20:	00000000 	nop
c3c03a24:	00408021 	move	s0,v0
c3c03a28:	3c04c3c1 	lui	a0,0xc3c1
c3c03a2c:	3c02c3c1 	lui	v0,0xc3c1
c3c03a30:	2484d1fc 	addiu	a0,a0,-11780
c3c03a34:	2445c6a4 	addiu	a1,v0,-14684
c3c03a38:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03a3c:	24060069 	li	a2,105
c3c03a40:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03a44:	02002021 	move	a0,s0
c3c03a48:	8fbf0018 	lw	ra,24(sp)
c3c03a4c:	8fb10014 	lw	s1,20(sp)
c3c03a50:	8fb00010 	lw	s0,16(sp)
c3c03a54:	24020016 	li	v0,22
c3c03a58:	03e00008 	jr	ra
c3c03a5c:	27bd0020 	addiu	sp,sp,32

c3c03a60 <pthread_attr_setinheritsched>:
c3c03a60:	27bdffe0 	addiu	sp,sp,-32
c3c03a64:	afb00010 	sw	s0,16(sp)
c3c03a68:	00a08021 	move	s0,a1
c3c03a6c:	3c05c3c1 	lui	a1,0xc3c1
c3c03a70:	afb10014 	sw	s1,20(sp)
c3c03a74:	afbf0018 	sw	ra,24(sp)
c3c03a78:	24060004 	li	a2,4
c3c03a7c:	00808821 	move	s1,a0
c3c03a80:	1080000e 	beqz	a0,0xc3c03abc
c3c03a84:	24a5d47c 	addiu	a1,a1,-11140
c3c03a88:	0cf02e95 	jal	0xc3c0ba54
c3c03a8c:	00000000 	nop
c3c03a90:	2603ffff 	addiu	v1,s0,-1
c3c03a94:	14400009 	bnez	v0,0xc3c03abc
c3c03a98:	2c630002 	sltiu	v1,v1,2
c3c03a9c:	10600007 	beqz	v1,0xc3c03abc
c3c03aa0:	8fbf0018 	lw	ra,24(sp)
c3c03aa4:	ae300010 	sw	s0,16(s1)
c3c03aa8:	8fb10014 	lw	s1,20(sp)
c3c03aac:	8fb00010 	lw	s0,16(sp)
c3c03ab0:	00001021 	move	v0,zero
c3c03ab4:	03e00008 	jr	ra
c3c03ab8:	27bd0020 	addiu	sp,sp,32
c3c03abc:	0cf03085 	jal	0xc3c0c214
c3c03ac0:	00000000 	nop
c3c03ac4:	00408021 	move	s0,v0
c3c03ac8:	3c04c3c1 	lui	a0,0xc3c1
c3c03acc:	3c02c3c1 	lui	v0,0xc3c1
c3c03ad0:	2484d1fc 	addiu	a0,a0,-11780
c3c03ad4:	2445c6c0 	addiu	a1,v0,-14656
c3c03ad8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03adc:	2406004c 	li	a2,76
c3c03ae0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03ae4:	02002021 	move	a0,s0
c3c03ae8:	8fbf0018 	lw	ra,24(sp)
c3c03aec:	8fb10014 	lw	s1,20(sp)
c3c03af0:	8fb00010 	lw	s0,16(sp)
c3c03af4:	24020016 	li	v0,22
c3c03af8:	03e00008 	jr	ra
c3c03afc:	27bd0020 	addiu	sp,sp,32

c3c03b00 <pthread_attr_setschedparam>:
c3c03b00:	27bdffe0 	addiu	sp,sp,-32
c3c03b04:	afb10014 	sw	s1,20(sp)
c3c03b08:	00a08821 	move	s1,a1
c3c03b0c:	3c05c3c1 	lui	a1,0xc3c1
c3c03b10:	afb00010 	sw	s0,16(sp)
c3c03b14:	afbf0018 	sw	ra,24(sp)
c3c03b18:	24060004 	li	a2,4
c3c03b1c:	00808021 	move	s0,a0
c3c03b20:	10800005 	beqz	a0,0xc3c03b38
c3c03b24:	24a5d47c 	addiu	a1,a1,-11140
c3c03b28:	0cf02e95 	jal	0xc3c0ba54
c3c03b2c:	00000000 	nop
c3c03b30:	10400013 	beqz	v0,0xc3c03b80
c3c03b34:	00000000 	nop
c3c03b38:	0cf03085 	jal	0xc3c0c214
c3c03b3c:	00000000 	nop
c3c03b40:	3c07c3c1 	lui	a3,0xc3c1
c3c03b44:	3c06c3c1 	lui	a2,0xc3c1
c3c03b48:	24e4d1fc 	addiu	a0,a3,-11780
c3c03b4c:	24c5c6e0 	addiu	a1,a2,-14624
c3c03b50:	00408021 	move	s0,v0
c3c03b54:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03b58:	24060063 	li	a2,99
c3c03b5c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03b60:	02002021 	move	a0,s0
c3c03b64:	24040016 	li	a0,22
c3c03b68:	8fbf0018 	lw	ra,24(sp)
c3c03b6c:	8fb10014 	lw	s1,20(sp)
c3c03b70:	8fb00010 	lw	s0,16(sp)
c3c03b74:	00801021 	move	v0,a0
c3c03b78:	03e00008 	jr	ra
c3c03b7c:	27bd0020 	addiu	sp,sp,32
c3c03b80:	0cf009ea 	jal	0xc3c027a8 <libc_sys_api_90>
c3c03b84:	8e04001c 	lw	a0,28(s0)
c3c03b88:	8e240000 	lw	a0,0(s1)
c3c03b8c:	0082182a 	slt	v1,a0,v0
c3c03b90:	1460ffe9 	bnez	v1,0xc3c03b38
c3c03b94:	00000000 	nop
c3c03b98:	0cf009e8 	jal	0xc3c027a0 <libc_sys_api_91>
c3c03b9c:	8e04001c 	lw	a0,28(s0)
c3c03ba0:	8e230000 	lw	v1,0(s1)
c3c03ba4:	0043102a 	slt	v0,v0,v1
c3c03ba8:	1440ffe3 	bnez	v0,0xc3c03b38
c3c03bac:	00002021 	move	a0,zero
c3c03bb0:	1000ffed 	b	0xc3c03b68
c3c03bb4:	ae030018 	sw	v1,24(s0)

c3c03bb8 <pthread_attr_setschedpolicy>:
c3c03bb8:	27bdffe0 	addiu	sp,sp,-32
c3c03bbc:	afb00010 	sw	s0,16(sp)
c3c03bc0:	00a08021 	move	s0,a1
c3c03bc4:	3c05c3c1 	lui	a1,0xc3c1
c3c03bc8:	afb10014 	sw	s1,20(sp)
c3c03bcc:	afbf0018 	sw	ra,24(sp)
c3c03bd0:	24060004 	li	a2,4
c3c03bd4:	00808821 	move	s1,a0
c3c03bd8:	1080000e 	beqz	a0,0xc3c03c14
c3c03bdc:	24a5d47c 	addiu	a1,a1,-11140
c3c03be0:	0cf02e95 	jal	0xc3c0ba54
c3c03be4:	00000000 	nop
c3c03be8:	2603ffff 	addiu	v1,s0,-1
c3c03bec:	14400009 	bnez	v0,0xc3c03c14
c3c03bf0:	2c630002 	sltiu	v1,v1,2
c3c03bf4:	10600007 	beqz	v1,0xc3c03c14
c3c03bf8:	8fbf0018 	lw	ra,24(sp)
c3c03bfc:	ae30001c 	sw	s0,28(s1)
c3c03c00:	8fb10014 	lw	s1,20(sp)
c3c03c04:	8fb00010 	lw	s0,16(sp)
c3c03c08:	00001021 	move	v0,zero
c3c03c0c:	03e00008 	jr	ra
c3c03c10:	27bd0020 	addiu	sp,sp,32
c3c03c14:	0cf03085 	jal	0xc3c0c214
c3c03c18:	00000000 	nop
c3c03c1c:	00408021 	move	s0,v0
c3c03c20:	3c04c3c1 	lui	a0,0xc3c1
c3c03c24:	3c02c3c1 	lui	v0,0xc3c1
c3c03c28:	2484d1fc 	addiu	a0,a0,-11780
c3c03c2c:	2445c6fc 	addiu	a1,v0,-14596
c3c03c30:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03c34:	2406005c 	li	a2,92
c3c03c38:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03c3c:	02002021 	move	a0,s0
c3c03c40:	8fbf0018 	lw	ra,24(sp)
c3c03c44:	8fb10014 	lw	s1,20(sp)
c3c03c48:	8fb00010 	lw	s0,16(sp)
c3c03c4c:	24020016 	li	v0,22
c3c03c50:	03e00008 	jr	ra
c3c03c54:	27bd0020 	addiu	sp,sp,32

c3c03c58 <pthread_attr_setscope>:
c3c03c58:	27bdffe0 	addiu	sp,sp,-32
c3c03c5c:	afb00010 	sw	s0,16(sp)
c3c03c60:	00a08021 	move	s0,a1
c3c03c64:	3c05c3c1 	lui	a1,0xc3c1
c3c03c68:	afb10014 	sw	s1,20(sp)
c3c03c6c:	afbf0018 	sw	ra,24(sp)
c3c03c70:	24060004 	li	a2,4
c3c03c74:	00808821 	move	s1,a0
c3c03c78:	1080000d 	beqz	a0,0xc3c03cb0
c3c03c7c:	24a5d47c 	addiu	a1,a1,-11140
c3c03c80:	0cf02e95 	jal	0xc3c0ba54
c3c03c84:	00000000 	nop
c3c03c88:	14400009 	bnez	v0,0xc3c03cb0
c3c03c8c:	2e030002 	sltiu	v1,s0,2
c3c03c90:	10600007 	beqz	v1,0xc3c03cb0
c3c03c94:	8fbf0018 	lw	ra,24(sp)
c3c03c98:	ae300014 	sw	s0,20(s1)
c3c03c9c:	8fb10014 	lw	s1,20(sp)
c3c03ca0:	8fb00010 	lw	s0,16(sp)
c3c03ca4:	00001021 	move	v0,zero
c3c03ca8:	03e00008 	jr	ra
c3c03cac:	27bd0020 	addiu	sp,sp,32
c3c03cb0:	0cf03085 	jal	0xc3c0c214
c3c03cb4:	00000000 	nop
c3c03cb8:	00408021 	move	s0,v0
c3c03cbc:	3c04c3c1 	lui	a0,0xc3c1
c3c03cc0:	3c02c3c1 	lui	v0,0xc3c1
c3c03cc4:	2484d1fc 	addiu	a0,a0,-11780
c3c03cc8:	2445c718 	addiu	a1,v0,-14568
c3c03ccc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03cd0:	24060069 	li	a2,105
c3c03cd4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03cd8:	02002021 	move	a0,s0
c3c03cdc:	8fbf0018 	lw	ra,24(sp)
c3c03ce0:	8fb10014 	lw	s1,20(sp)
c3c03ce4:	8fb00010 	lw	s0,16(sp)
c3c03ce8:	24020016 	li	v0,22
c3c03cec:	03e00008 	jr	ra
c3c03cf0:	27bd0020 	addiu	sp,sp,32

c3c03cf4 <pthread_attr_setstack>:
c3c03cf4:	27bdffe0 	addiu	sp,sp,-32
c3c03cf8:	afb10014 	sw	s1,20(sp)
c3c03cfc:	00a08821 	move	s1,a1
c3c03d00:	3c05c3c1 	lui	a1,0xc3c1
c3c03d04:	afb20018 	sw	s2,24(sp)
c3c03d08:	afb00010 	sw	s0,16(sp)
c3c03d0c:	00c09021 	move	s2,a2
c3c03d10:	afbf001c 	sw	ra,28(sp)
c3c03d14:	00808021 	move	s0,a0
c3c03d18:	24a5d47c 	addiu	a1,a1,-11140
c3c03d1c:	10800009 	beqz	a0,0xc3c03d44
c3c03d20:	24060004 	li	a2,4
c3c03d24:	0cf02e95 	jal	0xc3c0ba54
c3c03d28:	00000000 	nop
c3c03d2c:	14400005 	bnez	v0,0xc3c03d44
c3c03d30:	32230003 	andi	v1,s1,0x3
c3c03d34:	14600003 	bnez	v1,0xc3c03d44
c3c03d38:	32420003 	andi	v0,s2,0x3
c3c03d3c:	50400013 	beqzl	v0,0xc3c03d8c
c3c03d40:	ae120008 	sw	s2,8(s0)
c3c03d44:	0cf03085 	jal	0xc3c0c214
c3c03d48:	00000000 	nop
c3c03d4c:	00408021 	move	s0,v0
c3c03d50:	3c04c3c1 	lui	a0,0xc3c1
c3c03d54:	3c02c3c1 	lui	v0,0xc3c1
c3c03d58:	2484d1fc 	addiu	a0,a0,-11780
c3c03d5c:	2445c730 	addiu	a1,v0,-14544
c3c03d60:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03d64:	24060050 	li	a2,80
c3c03d68:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03d6c:	02002021 	move	a0,s0
c3c03d70:	8fbf001c 	lw	ra,28(sp)
c3c03d74:	8fb20018 	lw	s2,24(sp)
c3c03d78:	8fb10014 	lw	s1,20(sp)
c3c03d7c:	8fb00010 	lw	s0,16(sp)
c3c03d80:	24020016 	li	v0,22
c3c03d84:	03e00008 	jr	ra
c3c03d88:	27bd0020 	addiu	sp,sp,32
c3c03d8c:	ae110004 	sw	s1,4(s0)
c3c03d90:	8fbf001c 	lw	ra,28(sp)
c3c03d94:	8fb20018 	lw	s2,24(sp)
c3c03d98:	8fb10014 	lw	s1,20(sp)
c3c03d9c:	8fb00010 	lw	s0,16(sp)
c3c03da0:	00001021 	move	v0,zero
c3c03da4:	03e00008 	jr	ra
c3c03da8:	27bd0020 	addiu	sp,sp,32

c3c03dac <pthread_attr_setstacksize>:
c3c03dac:	27bdffe0 	addiu	sp,sp,-32
c3c03db0:	afb10014 	sw	s1,20(sp)
c3c03db4:	00a08821 	move	s1,a1
c3c03db8:	3c05c3c1 	lui	a1,0xc3c1
c3c03dbc:	afb00010 	sw	s0,16(sp)
c3c03dc0:	afbf0018 	sw	ra,24(sp)
c3c03dc4:	24060004 	li	a2,4
c3c03dc8:	00808021 	move	s0,a0
c3c03dcc:	10800005 	beqz	a0,0xc3c03de4
c3c03dd0:	24a5d47c 	addiu	a1,a1,-11140
c3c03dd4:	0cf02e95 	jal	0xc3c0ba54
c3c03dd8:	00000000 	nop
c3c03ddc:	50400012 	beqzl	v0,0xc3c03e28
c3c03de0:	ae110008 	sw	s1,8(s0)
c3c03de4:	0cf03085 	jal	0xc3c0c214
c3c03de8:	00000000 	nop
c3c03dec:	00408021 	move	s0,v0
c3c03df0:	3c04c3c1 	lui	a0,0xc3c1
c3c03df4:	3c02c3c1 	lui	v0,0xc3c1
c3c03df8:	2484d1fc 	addiu	a0,a0,-11780
c3c03dfc:	2445c748 	addiu	a1,v0,-14520
c3c03e00:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03e04:	24060046 	li	a2,70
c3c03e08:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03e0c:	02002021 	move	a0,s0
c3c03e10:	8fbf0018 	lw	ra,24(sp)
c3c03e14:	8fb10014 	lw	s1,20(sp)
c3c03e18:	8fb00010 	lw	s0,16(sp)
c3c03e1c:	24020016 	li	v0,22
c3c03e20:	03e00008 	jr	ra
c3c03e24:	27bd0020 	addiu	sp,sp,32
c3c03e28:	8fbf0018 	lw	ra,24(sp)
c3c03e2c:	8fb10014 	lw	s1,20(sp)
c3c03e30:	8fb00010 	lw	s0,16(sp)
c3c03e34:	00001021 	move	v0,zero
c3c03e38:	03e00008 	jr	ra
c3c03e3c:	27bd0020 	addiu	sp,sp,32

c3c03e40 <libc_sys_api_6d>:
c3c03e40:	27bdffe8 	addiu	sp,sp,-24
c3c03e44:	afb00010 	sw	s0,16(sp)
c3c03e48:	afbf0014 	sw	ra,20(sp)
c3c03e4c:	0cf024ae 	jal	0xc3c092b8 <libc_sys_api_22>
c3c03e50:	00808021 	move	s0,a0
c3c03e54:	0cf02617 	jal	0xc3c0985c <libc_sys_api_21>
c3c03e58:	24440018 	addiu	a0,v0,24
c3c03e5c:	10400003 	beqz	v0,0xc3c03e6c
c3c03e60:	8fbf0014 	lw	ra,20(sp)
c3c03e64:	56000004 	bnezl	s0,0xc3c03e78
c3c03e68:	8c440008 	lw	a0,8(v0)
c3c03e6c:	8fb00010 	lw	s0,16(sp)
c3c03e70:	03e00008 	jr	ra
c3c03e74:	27bd0018 	addiu	sp,sp,24
c3c03e78:	8c590004 	lw	t9,4(v0)
c3c03e7c:	8fbf0014 	lw	ra,20(sp)
c3c03e80:	8fb00010 	lw	s0,16(sp)
c3c03e84:	03200008 	jr	t9
c3c03e88:	27bd0018 	addiu	sp,sp,24

c3c03e8c <pthread_cleanup_push>:
c3c03e8c:	27bdffe0 	addiu	sp,sp,-32
c3c03e90:	afb20018 	sw	s2,24(sp)
c3c03e94:	00809021 	move	s2,a0
c3c03e98:	2404000c 	li	a0,12
c3c03e9c:	afb10014 	sw	s1,20(sp)
c3c03ea0:	afb00010 	sw	s0,16(sp)
c3c03ea4:	afbf001c 	sw	ra,28(sp)
c3c03ea8:	0cf00988 	jal	0xc3c02620
c3c03eac:	00a08821 	move	s1,a1
c3c03eb0:	1040000d 	beqz	v0,0xc3c03ee8
c3c03eb4:	00408021 	move	s0,v0
c3c03eb8:	ac520004 	sw	s2,4(v0)
c3c03ebc:	ac510008 	sw	s1,8(v0)
c3c03ec0:	0cf024ae 	jal	0xc3c092b8 <libc_sys_api_22>
c3c03ec4:	ac400000 	sw	zero,0(v0)
c3c03ec8:	24440018 	addiu	a0,v0,24
c3c03ecc:	02002821 	move	a1,s0
c3c03ed0:	8fbf001c 	lw	ra,28(sp)
c3c03ed4:	8fb20018 	lw	s2,24(sp)
c3c03ed8:	8fb10014 	lw	s1,20(sp)
c3c03edc:	8fb00010 	lw	s0,16(sp)
c3c03ee0:	08f0264d 	j	0xc3c09934 <libc_sys_api_20>
c3c03ee4:	27bd0020 	addiu	sp,sp,32
c3c03ee8:	0cf03085 	jal	0xc3c0c214
c3c03eec:	00000000 	nop
c3c03ef0:	3c04c3c1 	lui	a0,0xc3c1
c3c03ef4:	3c05c3c1 	lui	a1,0xc3c1
c3c03ef8:	00408021 	move	s0,v0
c3c03efc:	2484d264 	addiu	a0,a0,-11676
c3c03f00:	24a5c764 	addiu	a1,a1,-14492
c3c03f04:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03f08:	2406005b 	li	a2,91
c3c03f0c:	02002021 	move	a0,s0
c3c03f10:	8fbf001c 	lw	ra,28(sp)
c3c03f14:	8fb20018 	lw	s2,24(sp)
c3c03f18:	8fb10014 	lw	s1,20(sp)
c3c03f1c:	8fb00010 	lw	s0,16(sp)
c3c03f20:	08f03079 	j	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03f24:	27bd0020 	addiu	sp,sp,32
c3c03f28:	27bdffd8 	addiu	sp,sp,-40
c3c03f2c:	afbf0020 	sw	ra,32(sp)
c3c03f30:	afb1001c 	sw	s1,28(sp)
c3c03f34:	afb00018 	sw	s0,24(sp)
c3c03f38:	0cf024ae 	jal	0xc3c092b8 <libc_sys_api_22>
c3c03f3c:	00808021 	move	s0,a0
c3c03f40:	00408821 	move	s1,v0
c3c03f44:	27a20010 	addiu	v0,sp,16
c3c03f48:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c03f4c:	ae220078 	sw	v0,120(s1)
c3c03f50:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c03f54:	96240008 	lhu	a0,8(s1)
c3c03f58:	10400013 	beqz	v0,0xc3c03fa8
c3c03f5c:	00000000 	nop
c3c03f60:	8c470014 	lw	a3,20(v0)
c3c03f64:	24e60001 	addiu	a2,a3,1
c3c03f68:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c03f6c:	ac460014 	sw	a2,20(v0)
c3c03f70:	320500ff 	andi	a1,s0,0xff
c3c03f74:	0cf03058 	jal	0xc3c0c160 <stub_OSTaskChangePrio>
c3c03f78:	24040006 	li	a0,6
c3c03f7c:	8e22006c 	lw	v0,108(s1)
c3c03f80:	0040f809 	jalr	v0
c3c03f84:	8e240070 	lw	a0,112(s1)
c3c03f88:	00402021 	move	a0,v0
c3c03f8c:	0cf0112f 	jal	0xc3c044bc <pthread_exit>
c3c03f90:	afa20010 	sw	v0,16(sp)
c3c03f94:	8fbf0020 	lw	ra,32(sp)
c3c03f98:	8fb1001c 	lw	s1,28(sp)
c3c03f9c:	8fb00018 	lw	s0,24(sp)
c3c03fa0:	03e00008 	jr	ra
c3c03fa4:	27bd0028 	addiu	sp,sp,40
c3c03fa8:	0cf03085 	jal	0xc3c0c214
c3c03fac:	00000000 	nop
c3c03fb0:	96270008 	lhu	a3,8(s1)
c3c03fb4:	3c04c3c1 	lui	a0,0xc3c1
c3c03fb8:	3c05c3c1 	lui	a1,0xc3c1
c3c03fbc:	00408021 	move	s0,v0
c3c03fc0:	24a5c77c 	addiu	a1,a1,-14468
c3c03fc4:	24060058 	li	a2,88
c3c03fc8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c03fcc:	2484d484 	addiu	a0,a0,-11132
c3c03fd0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c03fd4:	02002021 	move	a0,s0
c3c03fd8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c03fdc:	00000000 	nop
c3c03fe0:	8fbf0020 	lw	ra,32(sp)
c3c03fe4:	8fb1001c 	lw	s1,28(sp)
c3c03fe8:	8fb00018 	lw	s0,24(sp)
c3c03fec:	03e00008 	jr	ra
c3c03ff0:	27bd0028 	addiu	sp,sp,40

c3c03ff4 <pthread_create>:
c3c03ff4:	27bdffb0 	addiu	sp,sp,-80
c3c03ff8:	afb20038 	sw	s2,56(sp)
c3c03ffc:	00a09021 	move	s2,a1
c3c04000:	afb50044 	sw	s5,68(sp)
c3c04004:	afb40040 	sw	s4,64(sp)
c3c04008:	afb00030 	sw	s0,48(sp)
c3c0400c:	afbf0048 	sw	ra,72(sp)
c3c04010:	afb3003c 	sw	s3,60(sp)
c3c04014:	afb10034 	sw	s1,52(sp)
c3c04018:	0080a821 	move	s5,a0
c3c0401c:	00c0a021 	move	s4,a2
c3c04020:	0cf025bf 	jal	0xc3c096fc
c3c04024:	00e08021 	move	s0,a3
c3c04028:	12400007 	beqz	s2,0xc3c04048
c3c0402c:	3c05c3c1 	lui	a1,0xc3c1
c3c04030:	24a5d47c 	addiu	a1,a1,-11140
c3c04034:	02402021 	move	a0,s2
c3c04038:	0cf02e95 	jal	0xc3c0ba54
c3c0403c:	24060004 	li	a2,4
c3c04040:	144000d0 	bnez	v0,0xc3c04384
c3c04044:	00000000 	nop
c3c04048:	2e870001 	sltiu	a3,s4,1
c3c0404c:	2ea30001 	sltiu	v1,s5,1
c3c04050:	00e33025 	or	a2,a3,v1
c3c04054:	14c000af 	bnez	a2,0xc3c04314
c3c04058:	00000000 	nop
c3c0405c:	0cf00988 	jal	0xc3c02620
c3c04060:	24040080 	li	a0,128
c3c04064:	104000d8 	beqz	v0,0xc3c043c8
c3c04068:	00408821 	move	s1,v0
c3c0406c:	12400095 	beqz	s2,0xc3c042c4
c3c04070:	02403021 	move	a2,s2
c3c04074:	24530048 	addiu	s3,v0,72
c3c04078:	02603821 	move	a3,s3
c3c0407c:	26480020 	addiu	t0,s2,32
c3c04080:	8ccf0000 	lw	t7,0(a2)
c3c04084:	8cce0004 	lw	t6,4(a2)
c3c04088:	8ccd0008 	lw	t5,8(a2)
c3c0408c:	8ccc000c 	lw	t4,12(a2)
c3c04090:	24c60010 	addiu	a2,a2,16
c3c04094:	acef0000 	sw	t7,0(a3)
c3c04098:	acee0004 	sw	t6,4(a3)
c3c0409c:	aced0008 	sw	t5,8(a3)
c3c040a0:	acec000c 	sw	t4,12(a3)
c3c040a4:	14c8fff6 	bne	a2,t0,0xc3c04080
c3c040a8:	24e70010 	addiu	a3,a3,16
c3c040ac:	8cd80000 	lw	t8,0(a2)
c3c040b0:	acf80000 	sw	t8,0(a3)
c3c040b4:	8e3f0058 	lw	ra,88(s1)
c3c040b8:	24190001 	li	t9,1
c3c040bc:	ae200050 	sw	zero,80(s1)
c3c040c0:	13f9004c 	beq	ra,t9,0xc3c041f4
c3c040c4:	ae20004c 	sw	zero,76(s1)
c3c040c8:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c040cc:	00000000 	nop
c3c040d0:	00402021 	move	a0,v0
c3c040d4:	0cf01cc5 	jal	0xc3c07314 <__kernel_get_tid>
c3c040d8:	26250008 	addiu	a1,s1,8
c3c040dc:	14400053 	bnez	v0,0xc3c0422c
c3c040e0:	00000000 	nop
c3c040e4:	8e240008 	lw	a0,8(s1)
c3c040e8:	8e25005c 	lw	a1,92(s1)
c3c040ec:	8e260060 	lw	a2,96(s1)
c3c040f0:	27a70028 	addiu	a3,sp,40
c3c040f4:	0cf01e1a 	jal	0xc3c07868 <_kernel_alloc_sysprio>
c3c040f8:	afb40010 	sw	s4,16(sp)
c3c040fc:	14400065 	bnez	v0,0xc3c04294
c3c04100:	2624001c 	addiu	a0,s1,28
c3c04104:	00002821 	move	a1,zero
c3c04108:	24060028 	li	a2,40
c3c0410c:	ae200000 	sw	zero,0(s1)
c3c04110:	ae310004 	sw	s1,4(s1)
c3c04114:	a220000c 	sb	zero,12(s1)
c3c04118:	a220000d 	sb	zero,13(s1)
c3c0411c:	ae200010 	sw	zero,16(s1)
c3c04120:	ae200014 	sw	zero,20(s1)
c3c04124:	0cf02fc8 	jal	0xc3c0bf20
c3c04128:	ae200018 	sw	zero,24(s1)
c3c0412c:	ae300070 	sw	s0,112(s1)
c3c04130:	ae200044 	sw	zero,68(s1)
c3c04134:	ae200074 	sw	zero,116(s1)
c3c04138:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c0413c:	ae34006c 	sw	s4,108(s1)
c3c04140:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c04144:	00000000 	nop
c3c04148:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c0414c:	00402021 	move	a0,v0
c3c04150:	10400061 	beqz	v0,0xc3c042d8
c3c04154:	00000000 	nop
c3c04158:	8c430000 	lw	v1,0(v0)
c3c0415c:	54600001 	bnezl	v1,0xc3c04164
c3c04160:	ae230000 	sw	v1,0(s1)
c3c04164:	ac510000 	sw	s1,0(v0)
c3c04168:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0416c:	00000000 	nop
c3c04170:	96220008 	lhu	v0,8(s1)
c3c04174:	3c08c3c0 	lui	t0,0xc3c0
c3c04178:	8fa50028 	lw	a1,40(sp)
c3c0417c:	25043f28 	addiu	a0,t0,16168
c3c04180:	02803021 	move	a2,s4
c3c04184:	24070006 	li	a3,6
c3c04188:	afa20010 	sw	v0,16(sp)
c3c0418c:	afa00014 	sw	zero,20(sp)
c3c04190:	afa00018 	sw	zero,24(sp)
c3c04194:	afb1001c 	sw	s1,28(sp)
c3c04198:	0cf03049 	jal	0xc3c0c124 <stub_0001_0005>
c3c0419c:	afa00020 	sw	zero,32(sp)
c3c041a0:	1440006a 	bnez	v0,0xc3c0434c
c3c041a4:	00000000 	nop
c3c041a8:	1240000e 	beqz	s2,0xc3c041e4
c3c041ac:	00000000 	nop
c3c041b0:	8e2a0008 	lw	t2,8(s1)
c3c041b4:	00001821 	move	v1,zero
c3c041b8:	aeaa0000 	sw	t2,0(s5)
c3c041bc:	8fbf0048 	lw	ra,72(sp)
c3c041c0:	8fb50044 	lw	s5,68(sp)
c3c041c4:	8fb40040 	lw	s4,64(sp)
c3c041c8:	8fb3003c 	lw	s3,60(sp)
c3c041cc:	8fb20038 	lw	s2,56(sp)
c3c041d0:	8fb10034 	lw	s1,52(sp)
c3c041d4:	8fb00030 	lw	s0,48(sp)
c3c041d8:	00601021 	move	v0,v1
c3c041dc:	03e00008 	jr	ra
c3c041e0:	27bd0050 	addiu	sp,sp,80
c3c041e4:	0cf00cf1 	jal	0xc3c033c4 <pthread_attr_destroy>
c3c041e8:	02602021 	move	a0,s3
c3c041ec:	1000fff1 	b	0xc3c041b4
c3c041f0:	8e2a0008 	lw	t2,8(s1)
c3c041f4:	0cf024ae 	jal	0xc3c092b8 <libc_sys_api_22>
c3c041f8:	00000000 	nop
c3c041fc:	8c450064 	lw	a1,100(v0)
c3c04200:	8c440060 	lw	a0,96(v0)
c3c04204:	8c46005c 	lw	a2,92(v0)
c3c04208:	ae240060 	sw	a0,96(s1)
c3c0420c:	ae250064 	sw	a1,100(s1)
c3c04210:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c04214:	ae26005c 	sw	a2,92(s1)
c3c04218:	00402021 	move	a0,v0
c3c0421c:	0cf01cc5 	jal	0xc3c07314 <__kernel_get_tid>
c3c04220:	26250008 	addiu	a1,s1,8
c3c04224:	5040ffb0 	beqzl	v0,0xc3c040e8
c3c04228:	8e240008 	lw	a0,8(s1)
c3c0422c:	1240005e 	beqz	s2,0xc3c043a8
c3c04230:	00000000 	nop
c3c04234:	0cf00999 	jal	0xc3c02664
c3c04238:	02202021 	move	a0,s1
c3c0423c:	0cf03085 	jal	0xc3c0c214
c3c04240:	3c12c3c1 	lui	s2,0xc3c1
c3c04244:	3c11c3c1 	lui	s1,0xc3c1
c3c04248:	00408021 	move	s0,v0
c3c0424c:	2644d4b0 	addiu	a0,s2,-11088
c3c04250:	2625c78c 	addiu	a1,s1,-14452
c3c04254:	24060199 	li	a2,409
c3c04258:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0425c:	00000000 	nop
c3c04260:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04264:	02002021 	move	a0,s0
c3c04268:	2403000b 	li	v1,11
c3c0426c:	8fbf0048 	lw	ra,72(sp)
c3c04270:	8fb50044 	lw	s5,68(sp)
c3c04274:	8fb40040 	lw	s4,64(sp)
c3c04278:	8fb3003c 	lw	s3,60(sp)
c3c0427c:	8fb20038 	lw	s2,56(sp)
c3c04280:	8fb10034 	lw	s1,52(sp)
c3c04284:	8fb00030 	lw	s0,48(sp)
c3c04288:	00601021 	move	v0,v1
c3c0428c:	03e00008 	jr	ra
c3c04290:	27bd0050 	addiu	sp,sp,80
c3c04294:	12400048 	beqz	s2,0xc3c043b8
c3c04298:	00000000 	nop
c3c0429c:	0cf00999 	jal	0xc3c02664
c3c042a0:	02202021 	move	a0,s1
c3c042a4:	0cf03085 	jal	0xc3c0c214
c3c042a8:	3c14c3c1 	lui	s4,0xc3c1
c3c042ac:	3c13c3c1 	lui	s3,0xc3c1
c3c042b0:	00408021 	move	s0,v0
c3c042b4:	2684d4dc 	addiu	a0,s4,-11044
c3c042b8:	2665c78c 	addiu	a1,s3,-14452
c3c042bc:	1000ffe6 	b	0xc3c04258
c3c042c0:	240601ab 	li	a2,427
c3c042c4:	24530048 	addiu	s3,v0,72
c3c042c8:	0cf00e48 	jal	0xc3c03920 <pthread_attr_init>
c3c042cc:	02602021 	move	a0,s3
c3c042d0:	1000ff79 	b	0xc3c040b8
c3c042d4:	8e3f0058 	lw	ra,88(s1)
c3c042d8:	0cf03085 	jal	0xc3c0c214
c3c042dc:	00000000 	nop
c3c042e0:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c042e4:	00408021 	move	s0,v0
c3c042e8:	3c03c3c1 	lui	v1,0xc3c1
c3c042ec:	3c07c3c1 	lui	a3,0xc3c1
c3c042f0:	2464d484 	addiu	a0,v1,-11132
c3c042f4:	24e5c79c 	addiu	a1,a3,-14436
c3c042f8:	24060024 	li	a2,36
c3c042fc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04300:	00403821 	move	a3,v0
c3c04304:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04308:	02002021 	move	a0,s0
c3c0430c:	1000ff96 	b	0xc3c04168
c3c04310:	00000000 	nop
c3c04314:	0cf03085 	jal	0xc3c0c214
c3c04318:	00000000 	nop
c3c0431c:	3c09c3c1 	lui	t1,0xc3c1
c3c04320:	3c08c3c1 	lui	t0,0xc3c1
c3c04324:	00408021 	move	s0,v0
c3c04328:	2524d1fc 	addiu	a0,t1,-11780
c3c0432c:	2505c78c 	addiu	a1,t0,-14452
c3c04330:	2406013d 	li	a2,317
c3c04334:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04338:	00000000 	nop
c3c0433c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04340:	02002021 	move	a0,s0
c3c04344:	1000ff9d 	b	0xc3c041bc
c3c04348:	24030016 	li	v1,22
c3c0434c:	0cf0286c 	jal	0xc3c0a1b0
c3c04350:	8e240008 	lw	a0,8(s1)
c3c04354:	12400029 	beqz	s2,0xc3c043fc
c3c04358:	00000000 	nop
c3c0435c:	0cf00999 	jal	0xc3c02664
c3c04360:	02202021 	move	a0,s1
c3c04364:	0cf03085 	jal	0xc3c0c214
c3c04368:	3c15c3c1 	lui	s5,0xc3c1
c3c0436c:	3c09c3c1 	lui	t1,0xc3c1
c3c04370:	00408021 	move	s0,v0
c3c04374:	2524d500 	addiu	a0,t1,-11008
c3c04378:	26a5c78c 	addiu	a1,s5,-14452
c3c0437c:	1000ffb6 	b	0xc3c04258
c3c04380:	240601de 	li	a2,478
c3c04384:	0cf03085 	jal	0xc3c0c214
c3c04388:	00000000 	nop
c3c0438c:	00408021 	move	s0,v0
c3c04390:	3c04c3c1 	lui	a0,0xc3c1
c3c04394:	3c02c3c1 	lui	v0,0xc3c1
c3c04398:	2484d1fc 	addiu	a0,a0,-11780
c3c0439c:	2445c78c 	addiu	a1,v0,-14452
c3c043a0:	1000ffe4 	b	0xc3c04334
c3c043a4:	24060138 	li	a2,312
c3c043a8:	0cf00cf1 	jal	0xc3c033c4 <pthread_attr_destroy>
c3c043ac:	02602021 	move	a0,s3
c3c043b0:	1000ffa0 	b	0xc3c04234
c3c043b4:	00000000 	nop
c3c043b8:	0cf00cf1 	jal	0xc3c033c4 <pthread_attr_destroy>
c3c043bc:	02602021 	move	a0,s3
c3c043c0:	1000ffb6 	b	0xc3c0429c
c3c043c4:	00000000 	nop
c3c043c8:	0cf03085 	jal	0xc3c0c214
c3c043cc:	00000000 	nop
c3c043d0:	3c0bc3c1 	lui	t3,0xc3c1
c3c043d4:	3c0ac3c1 	lui	t2,0xc3c1
c3c043d8:	2564d264 	addiu	a0,t3,-11676
c3c043dc:	00408021 	move	s0,v0
c3c043e0:	2545c78c 	addiu	a1,t2,-14452
c3c043e4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c043e8:	2406014c 	li	a2,332
c3c043ec:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c043f0:	02002021 	move	a0,s0
c3c043f4:	1000ff71 	b	0xc3c041bc
c3c043f8:	2403000c 	li	v1,12
c3c043fc:	0cf00cf1 	jal	0xc3c033c4 <pthread_attr_destroy>
c3c04400:	02602021 	move	a0,s3
c3c04404:	1000ffd5 	b	0xc3c0435c
c3c04408:	00000000 	nop

c3c0440c <pthread_detach>:
c3c0440c:	27bdffe8 	addiu	sp,sp,-24
c3c04410:	afb00010 	sw	s0,16(sp)
c3c04414:	afbf0014 	sw	ra,20(sp)
c3c04418:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c0441c:	00808021 	move	s0,a0
c3c04420:	0cf024b7 	jal	0xc3c092dc <__thread_special>
c3c04424:	02002021 	move	a0,s0
c3c04428:	00401821 	move	v1,v0
c3c0442c:	10400013 	beqz	v0,0xc3c0447c
c3c04430:	00008021 	move	s0,zero
c3c04434:	8c420068 	lw	v0,104(v0)
c3c04438:	10400009 	beqz	v0,0xc3c04460
c3c0443c:	00000000 	nop
c3c04440:	ac600068 	sw	zero,104(v1)
c3c04444:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04448:	00000000 	nop
c3c0444c:	02001021 	move	v0,s0
c3c04450:	8fbf0014 	lw	ra,20(sp)
c3c04454:	8fb00010 	lw	s0,16(sp)
c3c04458:	03e00008 	jr	ra
c3c0445c:	27bd0018 	addiu	sp,sp,24
c3c04460:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04464:	24100016 	li	s0,22
c3c04468:	02001021 	move	v0,s0
c3c0446c:	8fbf0014 	lw	ra,20(sp)
c3c04470:	8fb00010 	lw	s0,16(sp)
c3c04474:	03e00008 	jr	ra
c3c04478:	27bd0018 	addiu	sp,sp,24
c3c0447c:	0cf03085 	jal	0xc3c0c214
c3c04480:	00000000 	nop
c3c04484:	3c04c3c1 	lui	a0,0xc3c1
c3c04488:	3c05c3c1 	lui	a1,0xc3c1
c3c0448c:	00408021 	move	s0,v0
c3c04490:	2484d51c 	addiu	a0,a0,-10980
c3c04494:	24a5c7b8 	addiu	a1,a1,-14408
c3c04498:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0449c:	24060054 	li	a2,84
c3c044a0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c044a4:	02002021 	move	a0,s0
c3c044a8:	1000ffe6 	b	0xc3c04444
c3c044ac:	24100003 	li	s0,3

c3c044b0 <libc_sys_api_62>:
c3c044b0:	00851026 	xor	v0,a0,a1
c3c044b4:	03e00008 	jr	ra
c3c044b8:	2c420001 	sltiu	v0,v0,1

c3c044bc <pthread_exit>:
c3c044bc:	27bdff20 	addiu	sp,sp,-224
c3c044c0:	afbf00dc 	sw	ra,220(sp)
c3c044c4:	afbe00d8 	sw	s8,216(sp)
c3c044c8:	afb500cc 	sw	s5,204(sp)
c3c044cc:	afb100bc 	sw	s1,188(sp)
c3c044d0:	afb700d4 	sw	s7,212(sp)
c3c044d4:	00808821 	move	s1,a0
c3c044d8:	afb600d0 	sw	s6,208(sp)
c3c044dc:	afb400c8 	sw	s4,200(sp)
c3c044e0:	afb300c4 	sw	s3,196(sp)
c3c044e4:	afb200c0 	sw	s2,192(sp)
c3c044e8:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c044ec:	afb000b8 	sw	s0,184(sp)
c3c044f0:	0cf024ae 	jal	0xc3c092b8 <libc_sys_api_22>
c3c044f4:	00000000 	nop
c3c044f8:	0040a821 	move	s5,v0
c3c044fc:	94440008 	lhu	a0,8(v0)
c3c04500:	24020001 	li	v0,1
c3c04504:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c04508:	a2a2000c 	sb	v0,12(s5)
c3c0450c:	104000b6 	beqz	v0,0xc3c047e8
c3c04510:	0040f021 	move	s8,v0
c3c04514:	8c460014 	lw	a2,20(v0)
c3c04518:	24c3ffff 	addiu	v1,a2,-1
c3c0451c:	1860009e 	blez	v1,0xc3c04798
c3c04520:	ac430014 	sw	v1,20(v0)
c3c04524:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04528:	00000000 	nop
c3c0452c:	8eaa0068 	lw	t2,104(s5)
c3c04530:	24090001 	li	t1,1
c3c04534:	11490061 	beq	t2,t1,0xc3c046bc
c3c04538:	8ea20014 	lw	v0,20(s5)
c3c0453c:	5440006a 	bnezl	v0,0xc3c046e8
c3c04540:	8ea30010 	lw	v1,16(s5)
c3c04544:	10000003 	b	0xc3c04554
c3c04548:	26b00018 	addiu	s0,s5,24
c3c0454c:	01c0f809 	jalr	t6
c3c04550:	8c440008 	lw	a0,8(v0)
c3c04554:	0cf02617 	jal	0xc3c0985c <libc_sys_api_21>
c3c04558:	02002021 	move	a0,s0
c3c0455c:	5440fffb 	bnezl	v0,0xc3c0454c
c3c04560:	8c4e0004 	lw	t6,4(v0)
c3c04564:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c04568:	0000b021 	move	s6,zero
c3c0456c:	27a40060 	addiu	a0,sp,96
c3c04570:	27c5006c 	addiu	a1,s8,108
c3c04574:	0cf02f48 	jal	0xc3c0bd20
c3c04578:	24060050 	li	a2,80
c3c0457c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04580:	24130001 	li	s3,1
c3c04584:	27b70010 	addiu	s7,sp,16
c3c04588:	0000a021 	move	s4,zero
c3c0458c:	02a08821 	move	s1,s5
c3c04590:	02e08021 	move	s0,s7
c3c04594:	10000004 	b	0xc3c045a8
c3c04598:	24120009 	li	s2,9
c3c0459c:	26100008 	addiu	s0,s0,8
c3c045a0:	06400011 	bltz	s2,0xc3c045e8
c3c045a4:	26310004 	addiu	s1,s1,4
c3c045a8:	8e0f0050 	lw	t7,80(s0)
c3c045ac:	15f3fffb 	bne	t7,s3,0xc3c0459c
c3c045b0:	2652ffff 	addiu	s2,s2,-1
c3c045b4:	8e030054 	lw	v1,84(s0)
c3c045b8:	5060fff9 	beqzl	v1,0xc3c045a0
c3c045bc:	26100008 	addiu	s0,s0,8
c3c045c0:	8e38001c 	lw	t8,28(s1)
c3c045c4:	1300fff5 	beqz	t8,0xc3c0459c
c3c045c8:	26a4001c 	addiu	a0,s5,28
c3c045cc:	0060f809 	jalr	v1
c3c045d0:	26100008 	addiu	s0,s0,8
c3c045d4:	8e3f001c 	lw	ra,28(s1)
c3c045d8:	36990001 	ori	t9,s4,0x1
c3c045dc:	033fa00b 	movn	s4,t9,ra
c3c045e0:	0641fff1 	bgez	s2,0xc3c045a8
c3c045e4:	26310004 	addiu	s1,s1,4
c3c045e8:	16800005 	bnez	s4,0xc3c04600
c3c045ec:	00000000 	nop
c3c045f0:	26d60001 	addiu	s6,s6,1
c3c045f4:	2ad0000a 	slti	s0,s6,10
c3c045f8:	1600ffe4 	bnez	s0,0xc3c0458c
c3c045fc:	0000a021 	move	s4,zero
c3c04600:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c04604:	00000000 	nop
c3c04608:	8fc30000 	lw	v1,0(s8)
c3c0460c:	1060004a 	beqz	v1,0xc3c04738
c3c04610:	00000000 	nop
c3c04614:	8eb30014 	lw	s3,20(s5)
c3c04618:	1660006f 	bnez	s3,0xc3c047d8
c3c0461c:	00000000 	nop
c3c04620:	8c740000 	lw	s4,0(v1)
c3c04624:	12800066 	beqz	s4,0xc3c047c0
c3c04628:	00000000 	nop
c3c0462c:	0cf0286c 	jal	0xc3c0a1b0
c3c04630:	8ea40008 	lw	a0,8(s5)
c3c04634:	27a50010 	addiu	a1,sp,16
c3c04638:	0cf03010 	jal	0xc3c0c040 <stub_OSTaskQuery>
c3c0463c:	240400ff 	li	a0,255
c3c04640:	0cf01fcb 	jal	0xc3c07f2c
c3c04644:	8ea40008 	lw	a0,8(s5)
c3c04648:	96a40008 	lhu	a0,8(s5)
c3c0464c:	8ea5004c 	lw	a1,76(s5)
c3c04650:	0cf026f8 	jal	0xc3c09be0
c3c04654:	8ea60008 	lw	a2,8(s5)
c3c04658:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0465c:	8eb70078 	lw	s7,120(s5)
c3c04660:	41766000 	di	s6
c3c04664:	000000c0 	ehb
c3c04668:	0cf00999 	jal	0xc3c02664
c3c0466c:	02a02021 	move	a0,s5
c3c04670:	02e02821 	move	a1,s7
c3c04674:	0cf03055 	jal	0xc3c0c154 <stub_0001_0007>
c3c04678:	240400ff 	li	a0,255
c3c0467c:	40016000 	mfc0	at,c0_status
c3c04680:	7ec10004 	ins	at,s6,0x0,0x1
c3c04684:	40816000 	mtc0	at,c0_status
c3c04688:	000000c0 	ehb
c3c0468c:	8fbf00dc 	lw	ra,220(sp)
c3c04690:	8fbe00d8 	lw	s8,216(sp)
c3c04694:	8fb700d4 	lw	s7,212(sp)
c3c04698:	8fb600d0 	lw	s6,208(sp)
c3c0469c:	8fb500cc 	lw	s5,204(sp)
c3c046a0:	8fb400c8 	lw	s4,200(sp)
c3c046a4:	8fb300c4 	lw	s3,196(sp)
c3c046a8:	8fb200c0 	lw	s2,192(sp)
c3c046ac:	8fb100bc 	lw	s1,188(sp)
c3c046b0:	8fb000b8 	lw	s0,184(sp)
c3c046b4:	03e00008 	jr	ra
c3c046b8:	27bd00e0 	addiu	sp,sp,224
c3c046bc:	5440000a 	bnezl	v0,0xc3c046e8
c3c046c0:	8ea30010 	lw	v1,16(s5)
c3c046c4:	24100001 	li	s0,1
c3c046c8:	0cf03013 	jal	0xc3c0c04c <stub_OSTimeDly>
c3c046cc:	24040001 	li	a0,1
c3c046d0:	8eab0068 	lw	t3,104(s5)
c3c046d4:	1570ff99 	bne	t3,s0,0xc3c0453c
c3c046d8:	8ea20014 	lw	v0,20(s5)
c3c046dc:	1040fffa 	beqz	v0,0xc3c046c8
c3c046e0:	00000000 	nop
c3c046e4:	8ea30010 	lw	v1,16(s5)
c3c046e8:	54600001 	bnezl	v1,0xc3c046f0
c3c046ec:	ac710000 	sw	s1,0(v1)
c3c046f0:	8c440008 	lw	a0,8(v0)
c3c046f4:	0cf01e0f 	jal	0xc3c0783c <libc_sys_api_0b>
c3c046f8:	27a500b0 	addiu	a1,sp,176
c3c046fc:	10000008 	b	0xc3c04720
c3c04700:	93a400b0 	lbu	a0,176(sp)
c3c04704:	93ad0040 	lbu	t5,64(sp)
c3c04708:	31ac0008 	andi	t4,t5,0x8
c3c0470c:	1580ff91 	bnez	t4,0xc3c04554
c3c04710:	26b00018 	addiu	s0,s5,24
c3c04714:	0cf03013 	jal	0xc3c0c04c <stub_OSTimeDly>
c3c04718:	00000000 	nop
c3c0471c:	93a400b0 	lbu	a0,176(sp)
c3c04720:	0cf03010 	jal	0xc3c0c040 <stub_OSTaskQuery>
c3c04724:	27a50010 	addiu	a1,sp,16
c3c04728:	1040fff6 	beqz	v0,0xc3c04704
c3c0472c:	24040001 	li	a0,1
c3c04730:	1000ff88 	b	0xc3c04554
c3c04734:	26b00018 	addiu	s0,s5,24
c3c04738:	0cf03085 	jal	0xc3c0c214
c3c0473c:	3c12c3c1 	lui	s2,0xc3c1
c3c04740:	3c11c3c1 	lui	s1,0xc3c1
c3c04744:	00408021 	move	s0,v0
c3c04748:	2644d538 	addiu	a0,s2,-10952
c3c0474c:	2625c7c8 	addiu	a1,s1,-14392
c3c04750:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04754:	240600bd 	li	a2,189
c3c04758:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0475c:	02002021 	move	a0,s0
c3c04760:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04764:	00000000 	nop
c3c04768:	8fbf00dc 	lw	ra,220(sp)
c3c0476c:	8fbe00d8 	lw	s8,216(sp)
c3c04770:	8fb700d4 	lw	s7,212(sp)
c3c04774:	8fb600d0 	lw	s6,208(sp)
c3c04778:	8fb500cc 	lw	s5,204(sp)
c3c0477c:	8fb400c8 	lw	s4,200(sp)
c3c04780:	8fb300c4 	lw	s3,196(sp)
c3c04784:	8fb200c0 	lw	s2,192(sp)
c3c04788:	8fb100bc 	lw	s1,188(sp)
c3c0478c:	8fb000b8 	lw	s0,184(sp)
c3c04790:	03e00008 	jr	ra
c3c04794:	27bd00e0 	addiu	sp,sp,224
c3c04798:	8ea80068 	lw	t0,104(s5)
c3c0479c:	24070001 	li	a3,1
c3c047a0:	1507ff60 	bne	t0,a3,0xc3c04524
c3c047a4:	00000000 	nop
c3c047a8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c047ac:	00000000 	nop
c3c047b0:	0cf0221a 	jal	0xc3c08868 <exit>
c3c047b4:	00002021 	move	a0,zero
c3c047b8:	1000ff5a 	b	0xc3c04524
c3c047bc:	00000000 	nop
c3c047c0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c047c4:	00000000 	nop
c3c047c8:	0cf0221a 	jal	0xc3c08868 <exit>
c3c047cc:	00002021 	move	a0,zero
c3c047d0:	1000ff96 	b	0xc3c0462c
c3c047d4:	00000000 	nop
c3c047d8:	0cf03070 	jal	0xc3c0c1c0 <stub_OSTaskResume>
c3c047dc:	93a400b0 	lbu	a0,176(sp)
c3c047e0:	1000ff8f 	b	0xc3c04620
c3c047e4:	8fc30000 	lw	v1,0(s8)
c3c047e8:	0cf03085 	jal	0xc3c0c214
c3c047ec:	00000000 	nop
c3c047f0:	96a70008 	lhu	a3,8(s5)
c3c047f4:	3c04c3c1 	lui	a0,0xc3c1
c3c047f8:	3c05c3c1 	lui	a1,0xc3c1
c3c047fc:	00408021 	move	s0,v0
c3c04800:	24a5c7c8 	addiu	a1,a1,-14392
c3c04804:	24060059 	li	a2,89
c3c04808:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0480c:	2484d484 	addiu	a0,a0,-11132
c3c04810:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04814:	02002021 	move	a0,s0
c3c04818:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0481c:	00000000 	nop
c3c04820:	1000ffd2 	b	0xc3c0476c
c3c04824:	8fbf00dc 	lw	ra,220(sp)

c3c04828 <pthread_getschedparam>:
c3c04828:	27bdffd8 	addiu	sp,sp,-40
c3c0482c:	afb20020 	sw	s2,32(sp)
c3c04830:	2cc30001 	sltiu	v1,a2,1
c3c04834:	00a09021 	move	s2,a1
c3c04838:	2ca50001 	sltiu	a1,a1,1
c3c0483c:	00a31025 	or	v0,a1,v1
c3c04840:	afb1001c 	sw	s1,28(sp)
c3c04844:	afb00018 	sw	s0,24(sp)
c3c04848:	afbf0024 	sw	ra,36(sp)
c3c0484c:	00c08021 	move	s0,a2
c3c04850:	14400013 	bnez	v0,0xc3c048a0
c3c04854:	00808821 	move	s1,a0
c3c04858:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c0485c:	00000000 	nop
c3c04860:	0cf024b7 	jal	0xc3c092dc <__thread_special>
c3c04864:	02202021 	move	a0,s1
c3c04868:	1040001a 	beqz	v0,0xc3c048d4
c3c0486c:	00000000 	nop
c3c04870:	8c4b0060 	lw	t3,96(v0)
c3c04874:	ae0b0000 	sw	t3,0(s0)
c3c04878:	8c4a0064 	lw	t2,100(v0)
c3c0487c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04880:	ae4a0000 	sw	t2,0(s2)
c3c04884:	00001021 	move	v0,zero
c3c04888:	8fbf0024 	lw	ra,36(sp)
c3c0488c:	8fb20020 	lw	s2,32(sp)
c3c04890:	8fb1001c 	lw	s1,28(sp)
c3c04894:	8fb00018 	lw	s0,24(sp)
c3c04898:	03e00008 	jr	ra
c3c0489c:	27bd0028 	addiu	sp,sp,40
c3c048a0:	0cf03085 	jal	0xc3c0c214
c3c048a4:	00000000 	nop
c3c048a8:	3c06c3c1 	lui	a2,0xc3c1
c3c048ac:	3c04c3c1 	lui	a0,0xc3c1
c3c048b0:	24c5c7d8 	addiu	a1,a2,-14376
c3c048b4:	00408021 	move	s0,v0
c3c048b8:	2484d1fc 	addiu	a0,a0,-11780
c3c048bc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c048c0:	24060049 	li	a2,73
c3c048c4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c048c8:	02002021 	move	a0,s0
c3c048cc:	1000ffee 	b	0xc3c04888
c3c048d0:	24020016 	li	v0,22
c3c048d4:	0cf03085 	jal	0xc3c0c214
c3c048d8:	00000000 	nop
c3c048dc:	3c09c3c1 	lui	t1,0xc3c1
c3c048e0:	3c07c3c1 	lui	a3,0xc3c1
c3c048e4:	24e5c7d8 	addiu	a1,a3,-14376
c3c048e8:	2524d55c 	addiu	a0,t1,-10916
c3c048ec:	00114402 	srl	t0,s1,0x10
c3c048f0:	3227ffff 	andi	a3,s1,0xffff
c3c048f4:	24060052 	li	a2,82
c3c048f8:	00409021 	move	s2,v0
c3c048fc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04900:	afa80010 	sw	t0,16(sp)
c3c04904:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04908:	02402021 	move	a0,s2
c3c0490c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04910:	00000000 	nop
c3c04914:	1000ffdc 	b	0xc3c04888
c3c04918:	24020003 	li	v0,3

c3c0491c <pthread_getspecific>:
c3c0491c:	27bdffc8 	addiu	sp,sp,-56
c3c04920:	afb3002c 	sw	s3,44(sp)
c3c04924:	00809821 	move	s3,a0
c3c04928:	27a40018 	addiu	a0,sp,24
c3c0492c:	afbf0030 	sw	ra,48(sp)
c3c04930:	afb20028 	sw	s2,40(sp)
c3c04934:	afb10024 	sw	s1,36(sp)
c3c04938:	0cf01397 	jal	0xc3c04e5c <libc_sys_api_63>
c3c0493c:	afb00020 	sw	s0,32(sp)
c3c04940:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c04944:	8fb10018 	lw	s1,24(sp)
c3c04948:	3232ffff 	andi	s2,s1,0xffff
c3c0494c:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c04950:	02402021 	move	a0,s2
c3c04954:	001318c0 	sll	v1,s3,0x3
c3c04958:	10400038 	beqz	v0,0xc3c04a3c
c3c0495c:	00621821 	addu	v1,v1,v0
c3c04960:	8c62006c 	lw	v0,108(v1)
c3c04964:	10400010 	beqz	v0,0xc3c049a8
c3c04968:	02202021 	move	a0,s1
c3c0496c:	0cf024b7 	jal	0xc3c092dc <__thread_special>
c3c04970:	00000000 	nop
c3c04974:	00134080 	sll	t0,s3,0x2
c3c04978:	10400022 	beqz	v0,0xc3c04a04
c3c0497c:	01021821 	addu	v1,t0,v0
c3c04980:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04984:	8c70001c 	lw	s0,28(v1)
c3c04988:	02001021 	move	v0,s0
c3c0498c:	8fbf0030 	lw	ra,48(sp)
c3c04990:	8fb3002c 	lw	s3,44(sp)
c3c04994:	8fb20028 	lw	s2,40(sp)
c3c04998:	8fb10024 	lw	s1,36(sp)
c3c0499c:	8fb00020 	lw	s0,32(sp)
c3c049a0:	03e00008 	jr	ra
c3c049a4:	27bd0038 	addiu	sp,sp,56
c3c049a8:	0cf03085 	jal	0xc3c0c214
c3c049ac:	00000000 	nop
c3c049b0:	3c07c3c1 	lui	a3,0xc3c1
c3c049b4:	3c06c3c1 	lui	a2,0xc3c1
c3c049b8:	24e5c7f0 	addiu	a1,a3,-14352
c3c049bc:	24c4d590 	addiu	a0,a2,-10864
c3c049c0:	00408021 	move	s0,v0
c3c049c4:	02603821 	move	a3,s3
c3c049c8:	2406004f 	li	a2,79
c3c049cc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c049d0:	00000000 	nop
c3c049d4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c049d8:	02002021 	move	a0,s0
c3c049dc:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c049e0:	00000000 	nop
c3c049e4:	8fbf0030 	lw	ra,48(sp)
c3c049e8:	8fb3002c 	lw	s3,44(sp)
c3c049ec:	8fb20028 	lw	s2,40(sp)
c3c049f0:	8fb10024 	lw	s1,36(sp)
c3c049f4:	8fb00020 	lw	s0,32(sp)
c3c049f8:	00001021 	move	v0,zero
c3c049fc:	03e00008 	jr	ra
c3c04a00:	27bd0038 	addiu	sp,sp,56
c3c04a04:	0cf03085 	jal	0xc3c0c214
c3c04a08:	00000000 	nop
c3c04a0c:	3c0bc3c1 	lui	t3,0xc3c1
c3c04a10:	3c0ac3c1 	lui	t2,0xc3c1
c3c04a14:	00114c02 	srl	t1,s1,0x10
c3c04a18:	2565c7f0 	addiu	a1,t3,-14352
c3c04a1c:	02403821 	move	a3,s2
c3c04a20:	2544d55c 	addiu	a0,t2,-10916
c3c04a24:	24060057 	li	a2,87
c3c04a28:	00408021 	move	s0,v0
c3c04a2c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04a30:	afa90010 	sw	t1,16(sp)
c3c04a34:	1000ffe7 	b	0xc3c049d4
c3c04a38:	00000000 	nop
c3c04a3c:	0cf03085 	jal	0xc3c0c214
c3c04a40:	00000000 	nop
c3c04a44:	3c05c3c1 	lui	a1,0xc3c1
c3c04a48:	3c04c3c1 	lui	a0,0xc3c1
c3c04a4c:	00408021 	move	s0,v0
c3c04a50:	24a5c7f0 	addiu	a1,a1,-14352
c3c04a54:	02403821 	move	a3,s2
c3c04a58:	2484d484 	addiu	a0,a0,-11132
c3c04a5c:	1000ffdb 	b	0xc3c049cc
c3c04a60:	24060049 	li	a2,73

c3c04a64 <pthread_join>:
c3c04a64:	27bdffc8 	addiu	sp,sp,-56
c3c04a68:	afb10024 	sw	s1,36(sp)
c3c04a6c:	00808821 	move	s1,a0
c3c04a70:	27a40018 	addiu	a0,sp,24
c3c04a74:	afbf0030 	sw	ra,48(sp)
c3c04a78:	afb3002c 	sw	s3,44(sp)
c3c04a7c:	afb20028 	sw	s2,40(sp)
c3c04a80:	00a09821 	move	s3,a1
c3c04a84:	0cf01397 	jal	0xc3c04e5c <libc_sys_api_63>
c3c04a88:	afb00020 	sw	s0,32(sp)
c3c04a8c:	8fa40018 	lw	a0,24(sp)
c3c04a90:	0cf0112c 	jal	0xc3c044b0 <libc_sys_api_62>
c3c04a94:	02202821 	move	a1,s1
c3c04a98:	10400014 	beqz	v0,0xc3c04aec
c3c04a9c:	2412002d 	li	s2,45
c3c04aa0:	0cf03085 	jal	0xc3c0c214
c3c04aa4:	00000000 	nop
c3c04aa8:	3c04c3c1 	lui	a0,0xc3c1
c3c04aac:	3c05c3c1 	lui	a1,0xc3c1
c3c04ab0:	00408021 	move	s0,v0
c3c04ab4:	2484d5b4 	addiu	a0,a0,-10828
c3c04ab8:	24a5c804 	addiu	a1,a1,-14332
c3c04abc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04ac0:	2406009e 	li	a2,158
c3c04ac4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04ac8:	02002021 	move	a0,s0
c3c04acc:	02401021 	move	v0,s2
c3c04ad0:	8fbf0030 	lw	ra,48(sp)
c3c04ad4:	8fb3002c 	lw	s3,44(sp)
c3c04ad8:	8fb20028 	lw	s2,40(sp)
c3c04adc:	8fb10024 	lw	s1,36(sp)
c3c04ae0:	8fb00020 	lw	s0,32(sp)
c3c04ae4:	03e00008 	jr	ra
c3c04ae8:	27bd0038 	addiu	sp,sp,56
c3c04aec:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c04af0:	24120003 	li	s2,3
c3c04af4:	0cf024b7 	jal	0xc3c092dc <__thread_special>
c3c04af8:	02202021 	move	a0,s1
c3c04afc:	10400027 	beqz	v0,0xc3c04b9c
c3c04b00:	00408021 	move	s0,v0
c3c04b04:	8c480068 	lw	t0,104(v0)
c3c04b08:	24070001 	li	a3,1
c3c04b0c:	15070004 	bne	t0,a3,0xc3c04b20
c3c04b10:	24120016 	li	s2,22
c3c04b14:	8c490014 	lw	t1,20(v0)
c3c04b18:	11200017 	beqz	t1,0xc3c04b78
c3c04b1c:	00000000 	nop
c3c04b20:	0cf03085 	jal	0xc3c0c214
c3c04b24:	00000000 	nop
c3c04b28:	3c0bc3c1 	lui	t3,0xc3c1
c3c04b2c:	3c0ac3c1 	lui	t2,0xc3c1
c3c04b30:	2564d5dc 	addiu	a0,t3,-10788
c3c04b34:	00408021 	move	s0,v0
c3c04b38:	2545c804 	addiu	a1,t2,-14332
c3c04b3c:	02203821 	move	a3,s1
c3c04b40:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04b44:	240600b3 	li	a2,179
c3c04b48:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04b4c:	02002021 	move	a0,s0
c3c04b50:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04b54:	00000000 	nop
c3c04b58:	02401021 	move	v0,s2
c3c04b5c:	8fbf0030 	lw	ra,48(sp)
c3c04b60:	8fb3002c 	lw	s3,44(sp)
c3c04b64:	8fb20028 	lw	s2,40(sp)
c3c04b68:	8fb10024 	lw	s1,36(sp)
c3c04b6c:	8fb00020 	lw	s0,32(sp)
c3c04b70:	03e00008 	jr	ra
c3c04b74:	27bd0038 	addiu	sp,sp,56
c3c04b78:	0cf024ae 	jal	0xc3c092b8 <libc_sys_api_22>
c3c04b7c:	00009021 	move	s2,zero
c3c04b80:	ae020014 	sw	v0,20(s0)
c3c04b84:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04b88:	ae130010 	sw	s3,16(s0)
c3c04b8c:	0cf03076 	jal	0xc3c0c1d8 <stub_OSTaskSuspend>
c3c04b90:	240400ff 	li	a0,255
c3c04b94:	1000ffce 	b	0xc3c04ad0
c3c04b98:	02401021 	move	v0,s2
c3c04b9c:	0cf03085 	jal	0xc3c0c214
c3c04ba0:	00000000 	nop
c3c04ba4:	3c03c3c1 	lui	v1,0xc3c1
c3c04ba8:	3c06c3c1 	lui	a2,0xc3c1
c3c04bac:	00408021 	move	s0,v0
c3c04bb0:	24c4d55c 	addiu	a0,a2,-10916
c3c04bb4:	2465c804 	addiu	a1,v1,-14332
c3c04bb8:	3227ffff 	andi	a3,s1,0xffff
c3c04bbc:	240600ab 	li	a2,171
c3c04bc0:	00111402 	srl	v0,s1,0x10
c3c04bc4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04bc8:	afa20010 	sw	v0,16(sp)
c3c04bcc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04bd0:	02002021 	move	a0,s0
c3c04bd4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04bd8:	00000000 	nop
c3c04bdc:	1000ffdf 	b	0xc3c04b5c
c3c04be0:	02401021 	move	v0,s2

c3c04be4 <pthread_key_create>:
c3c04be4:	27bdffd0 	addiu	sp,sp,-48
c3c04be8:	afb30024 	sw	s3,36(sp)
c3c04bec:	00809821 	move	s3,a0
c3c04bf0:	27a40010 	addiu	a0,sp,16
c3c04bf4:	afbf0028 	sw	ra,40(sp)
c3c04bf8:	afb20020 	sw	s2,32(sp)
c3c04bfc:	afb1001c 	sw	s1,28(sp)
c3c04c00:	00a09021 	move	s2,a1
c3c04c04:	0cf01397 	jal	0xc3c04e5c <libc_sys_api_63>
c3c04c08:	afb00018 	sw	s0,24(sp)
c3c04c0c:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c04c10:	8fb00010 	lw	s0,16(sp)
c3c04c14:	3211ffff 	andi	s1,s0,0xffff
c3c04c18:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c04c1c:	02202021 	move	a0,s1
c3c04c20:	00401821 	move	v1,v0
c3c04c24:	10400029 	beqz	v0,0xc3c04ccc
c3c04c28:	00002021 	move	a0,zero
c3c04c2c:	8c66006c 	lw	a2,108(v1)
c3c04c30:	10c0001a 	beqz	a2,0xc3c04c9c
c3c04c34:	24020001 	li	v0,1
c3c04c38:	24840001 	addiu	a0,a0,1
c3c04c3c:	2887000a 	slti	a3,a0,10
c3c04c40:	14e0fffa 	bnez	a3,0xc3c04c2c
c3c04c44:	24630008 	addiu	v1,v1,8
c3c04c48:	0cf03085 	jal	0xc3c0c214
c3c04c4c:	00000000 	nop
c3c04c50:	3c08c3c1 	lui	t0,0xc3c1
c3c04c54:	3c03c3c1 	lui	v1,0xc3c1
c3c04c58:	2464d60c 	addiu	a0,v1,-10740
c3c04c5c:	2505c814 	addiu	a1,t0,-14316
c3c04c60:	240600af 	li	a2,175
c3c04c64:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04c68:	00408821 	move	s1,v0
c3c04c6c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04c70:	02202021 	move	a0,s1
c3c04c74:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04c78:	00000000 	nop
c3c04c7c:	2402000b 	li	v0,11
c3c04c80:	8fbf0028 	lw	ra,40(sp)
c3c04c84:	8fb30024 	lw	s3,36(sp)
c3c04c88:	8fb20020 	lw	s2,32(sp)
c3c04c8c:	8fb1001c 	lw	s1,28(sp)
c3c04c90:	8fb00018 	lw	s0,24(sp)
c3c04c94:	03e00008 	jr	ra
c3c04c98:	27bd0030 	addiu	sp,sp,48
c3c04c9c:	ac62006c 	sw	v0,108(v1)
c3c04ca0:	ac720070 	sw	s2,112(v1)
c3c04ca4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04ca8:	ae640000 	sw	a0,0(s3)
c3c04cac:	8fbf0028 	lw	ra,40(sp)
c3c04cb0:	8fb30024 	lw	s3,36(sp)
c3c04cb4:	8fb20020 	lw	s2,32(sp)
c3c04cb8:	8fb1001c 	lw	s1,28(sp)
c3c04cbc:	8fb00018 	lw	s0,24(sp)
c3c04cc0:	00001021 	move	v0,zero
c3c04cc4:	03e00008 	jr	ra
c3c04cc8:	27bd0030 	addiu	sp,sp,48
c3c04ccc:	0cf03085 	jal	0xc3c0c214
c3c04cd0:	00000000 	nop
c3c04cd4:	3c05c3c1 	lui	a1,0xc3c1
c3c04cd8:	3c04c3c1 	lui	a0,0xc3c1
c3c04cdc:	24a5c814 	addiu	a1,a1,-14316
c3c04ce0:	02203821 	move	a3,s1
c3c04ce4:	2406009d 	li	a2,157
c3c04ce8:	00409021 	move	s2,v0
c3c04cec:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04cf0:	2484d484 	addiu	a0,a0,-11132
c3c04cf4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04cf8:	02402021 	move	a0,s2
c3c04cfc:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04d00:	00000000 	nop
c3c04d04:	1000ffde 	b	0xc3c04c80
c3c04d08:	24020003 	li	v0,3

c3c04d0c <pthread_key_delete>:
c3c04d0c:	27bdffd8 	addiu	sp,sp,-40
c3c04d10:	afb20020 	sw	s2,32(sp)
c3c04d14:	00809021 	move	s2,a0
c3c04d18:	27a40010 	addiu	a0,sp,16
c3c04d1c:	afbf0024 	sw	ra,36(sp)
c3c04d20:	afb1001c 	sw	s1,28(sp)
c3c04d24:	0cf01397 	jal	0xc3c04e5c <libc_sys_api_63>
c3c04d28:	afb00018 	sw	s0,24(sp)
c3c04d2c:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c04d30:	8fb00010 	lw	s0,16(sp)
c3c04d34:	3211ffff 	andi	s1,s0,0xffff
c3c04d38:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c04d3c:	02202021 	move	a0,s1
c3c04d40:	001218c0 	sll	v1,s2,0x3
c3c04d44:	1040001d 	beqz	v0,0xc3c04dbc
c3c04d48:	00621821 	addu	v1,v1,v0
c3c04d4c:	8c62006c 	lw	v0,108(v1)
c3c04d50:	1040000a 	beqz	v0,0xc3c04d7c
c3c04d54:	00000000 	nop
c3c04d58:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04d5c:	ac60006c 	sw	zero,108(v1)
c3c04d60:	00001021 	move	v0,zero
c3c04d64:	8fbf0024 	lw	ra,36(sp)
c3c04d68:	8fb20020 	lw	s2,32(sp)
c3c04d6c:	8fb1001c 	lw	s1,28(sp)
c3c04d70:	8fb00018 	lw	s0,24(sp)
c3c04d74:	03e00008 	jr	ra
c3c04d78:	27bd0028 	addiu	sp,sp,40
c3c04d7c:	0cf03085 	jal	0xc3c0c214
c3c04d80:	00000000 	nop
c3c04d84:	3c07c3c1 	lui	a3,0xc3c1
c3c04d88:	3c06c3c1 	lui	a2,0xc3c1
c3c04d8c:	24e5c828 	addiu	a1,a3,-14296
c3c04d90:	24c4d634 	addiu	a0,a2,-10700
c3c04d94:	02403821 	move	a3,s2
c3c04d98:	2406005d 	li	a2,93
c3c04d9c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04da0:	00408821 	move	s1,v0
c3c04da4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04da8:	02202021 	move	a0,s1
c3c04dac:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04db0:	00000000 	nop
c3c04db4:	1000ffeb 	b	0xc3c04d64
c3c04db8:	24020016 	li	v0,22
c3c04dbc:	0cf03085 	jal	0xc3c0c214
c3c04dc0:	00000000 	nop
c3c04dc4:	3c05c3c1 	lui	a1,0xc3c1
c3c04dc8:	3c04c3c1 	lui	a0,0xc3c1
c3c04dcc:	24a5c828 	addiu	a1,a1,-14296
c3c04dd0:	02203821 	move	a3,s1
c3c04dd4:	24060056 	li	a2,86
c3c04dd8:	00409021 	move	s2,v0
c3c04ddc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04de0:	2484d484 	addiu	a0,a0,-11132
c3c04de4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04de8:	02402021 	move	a0,s2
c3c04dec:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04df0:	00000000 	nop
c3c04df4:	1000ffdb 	b	0xc3c04d64
c3c04df8:	24020003 	li	v0,3

c3c04dfc <libc_sys_api_67>:
c3c04dfc:	27bdffe0 	addiu	sp,sp,-32
c3c04e00:	afb00010 	sw	s0,16(sp)
c3c04e04:	00808021 	move	s0,a0
c3c04e08:	afb10014 	sw	s1,20(sp)
c3c04e0c:	afbf0018 	sw	ra,24(sp)
c3c04e10:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c04e14:	00a08821 	move	s1,a1
c3c04e18:	8e020000 	lw	v0,0(s0)
c3c04e1c:	1440000b 	bnez	v0,0xc3c04e4c
c3c04e20:	24030001 	li	v1,1
c3c04e24:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04e28:	ae030000 	sw	v1,0(s0)
c3c04e2c:	0220f809 	jalr	s1
c3c04e30:	00000000 	nop
c3c04e34:	00001021 	move	v0,zero
c3c04e38:	8fbf0018 	lw	ra,24(sp)
c3c04e3c:	8fb10014 	lw	s1,20(sp)
c3c04e40:	8fb00010 	lw	s0,16(sp)
c3c04e44:	03e00008 	jr	ra
c3c04e48:	27bd0020 	addiu	sp,sp,32
c3c04e4c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04e50:	00000000 	nop
c3c04e54:	1000fff8 	b	0xc3c04e38
c3c04e58:	24020016 	li	v0,22

c3c04e5c <libc_sys_api_63>:
c3c04e5c:	27bdffe8 	addiu	sp,sp,-24
c3c04e60:	afbf0014 	sw	ra,20(sp)
c3c04e64:	afb00010 	sw	s0,16(sp)
c3c04e68:	0cf024ae 	jal	0xc3c092b8 <libc_sys_api_22>
c3c04e6c:	00808021 	move	s0,a0
c3c04e70:	8c430008 	lw	v1,8(v0)
c3c04e74:	8fbf0014 	lw	ra,20(sp)
c3c04e78:	02001021 	move	v0,s0
c3c04e7c:	ae030000 	sw	v1,0(s0)
c3c04e80:	8fb00010 	lw	s0,16(sp)
c3c04e84:	03e00008 	jr	ra
c3c04e88:	27bd0018 	addiu	sp,sp,24

c3c04e8c <pthread_setschedparam>:
c3c04e8c:	27bdffd0 	addiu	sp,sp,-48
c3c04e90:	24a2ffff 	addiu	v0,a1,-1
c3c04e94:	afb30024 	sw	s3,36(sp)
c3c04e98:	afb20020 	sw	s2,32(sp)
c3c04e9c:	afb1001c 	sw	s1,28(sp)
c3c04ea0:	afbf0028 	sw	ra,40(sp)
c3c04ea4:	afb00018 	sw	s0,24(sp)
c3c04ea8:	00c08821 	move	s1,a2
c3c04eac:	00809021 	move	s2,a0
c3c04eb0:	00a09821 	move	s3,a1
c3c04eb4:	2c420002 	sltiu	v0,v0,2
c3c04eb8:	10c00014 	beqz	a2,0xc3c04f0c
c3c04ebc:	24030016 	li	v1,22
c3c04ec0:	10400025 	beqz	v0,0xc3c04f58
c3c04ec4:	00000000 	nop
c3c04ec8:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c04ecc:	00000000 	nop
c3c04ed0:	8e250000 	lw	a1,0(s1)
c3c04ed4:	0cf013f5 	jal	0xc3c04fd4 <pthread_setschedprio>
c3c04ed8:	02402021 	move	a0,s2
c3c04edc:	00408021 	move	s0,v0
c3c04ee0:	14400012 	bnez	v0,0xc3c04f2c
c3c04ee4:	02402021 	move	a0,s2
c3c04ee8:	0cf024b7 	jal	0xc3c092dc <__thread_special>
c3c04eec:	00000000 	nop
c3c04ef0:	10400026 	beqz	v0,0xc3c04f8c
c3c04ef4:	00000000 	nop
c3c04ef8:	ac530064 	sw	s3,100(v0)
c3c04efc:	8e280000 	lw	t0,0(s1)
c3c04f00:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04f04:	ac480060 	sw	t0,96(v0)
c3c04f08:	00001821 	move	v1,zero
c3c04f0c:	8fbf0028 	lw	ra,40(sp)
c3c04f10:	8fb30024 	lw	s3,36(sp)
c3c04f14:	8fb20020 	lw	s2,32(sp)
c3c04f18:	8fb1001c 	lw	s1,28(sp)
c3c04f1c:	8fb00018 	lw	s0,24(sp)
c3c04f20:	00601021 	move	v0,v1
c3c04f24:	03e00008 	jr	ra
c3c04f28:	27bd0030 	addiu	sp,sp,48
c3c04f2c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04f30:	00000000 	nop
c3c04f34:	02001821 	move	v1,s0
c3c04f38:	8fbf0028 	lw	ra,40(sp)
c3c04f3c:	8fb30024 	lw	s3,36(sp)
c3c04f40:	8fb20020 	lw	s2,32(sp)
c3c04f44:	8fb1001c 	lw	s1,28(sp)
c3c04f48:	8fb00018 	lw	s0,24(sp)
c3c04f4c:	00601021 	move	v0,v1
c3c04f50:	03e00008 	jr	ra
c3c04f54:	27bd0030 	addiu	sp,sp,48
c3c04f58:	0cf03085 	jal	0xc3c0c214
c3c04f5c:	00000000 	nop
c3c04f60:	3c04c3c1 	lui	a0,0xc3c1
c3c04f64:	3c05c3c1 	lui	a1,0xc3c1
c3c04f68:	00408021 	move	s0,v0
c3c04f6c:	2484d1fc 	addiu	a0,a0,-11780
c3c04f70:	24a5c83c 	addiu	a1,a1,-14276
c3c04f74:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04f78:	24060054 	li	a2,84
c3c04f7c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04f80:	02002021 	move	a0,s0
c3c04f84:	1000ffe1 	b	0xc3c04f0c
c3c04f88:	24030016 	li	v1,22
c3c04f8c:	0cf03085 	jal	0xc3c0c214
c3c04f90:	00000000 	nop
c3c04f94:	3c07c3c1 	lui	a3,0xc3c1
c3c04f98:	3c06c3c1 	lui	a2,0xc3c1
c3c04f9c:	00121c02 	srl	v1,s2,0x10
c3c04fa0:	24e5c83c 	addiu	a1,a3,-14276
c3c04fa4:	24c4d55c 	addiu	a0,a2,-10916
c3c04fa8:	3247ffff 	andi	a3,s2,0xffff
c3c04fac:	24060064 	li	a2,100
c3c04fb0:	00408821 	move	s1,v0
c3c04fb4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c04fb8:	afa30010 	sw	v1,16(sp)
c3c04fbc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c04fc0:	02202021 	move	a0,s1
c3c04fc4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c04fc8:	00000000 	nop
c3c04fcc:	1000ffcf 	b	0xc3c04f0c
c3c04fd0:	24030003 	li	v1,3

c3c04fd4 <pthread_setschedprio>:
c3c04fd4:	27bdffc8 	addiu	sp,sp,-56
c3c04fd8:	afb20028 	sw	s2,40(sp)
c3c04fdc:	00809021 	move	s2,a0
c3c04fe0:	afbf0030 	sw	ra,48(sp)
c3c04fe4:	afb10024 	sw	s1,36(sp)
c3c04fe8:	afb00020 	sw	s0,32(sp)
c3c04fec:	00a08821 	move	s1,a1
c3c04ff0:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c04ff4:	afb3002c 	sw	s3,44(sp)
c3c04ff8:	0cf024b7 	jal	0xc3c092dc <__thread_special>
c3c04ffc:	02402021 	move	a0,s2
c3c05000:	1040006a 	beqz	v0,0xc3c051ac
c3c05004:	00408021 	move	s0,v0
c3c05008:	0cf009e8 	jal	0xc3c027a0 <libc_sys_api_91>
c3c0500c:	8c440064 	lw	a0,100(v0)
c3c05010:	0051102a 	slt	v0,v0,s1
c3c05014:	14400006 	bnez	v0,0xc3c05030
c3c05018:	00000000 	nop
c3c0501c:	0cf009ea 	jal	0xc3c027a8 <libc_sys_api_90>
c3c05020:	8e040064 	lw	a0,100(s0)
c3c05024:	0222182a 	slt	v1,s1,v0
c3c05028:	10600016 	beqz	v1,0xc3c05084
c3c0502c:	3253ffff 	andi	s3,s2,0xffff
c3c05030:	0cf03085 	jal	0xc3c0c214
c3c05034:	00000000 	nop
c3c05038:	3c07c3c1 	lui	a3,0xc3c1
c3c0503c:	3c06c3c1 	lui	a2,0xc3c1
c3c05040:	24e5c854 	addiu	a1,a3,-14252
c3c05044:	24c4d1fc 	addiu	a0,a2,-11780
c3c05048:	00408021 	move	s0,v0
c3c0504c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05050:	24060061 	li	a2,97
c3c05054:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05058:	02002021 	move	a0,s0
c3c0505c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05060:	00000000 	nop
c3c05064:	24020016 	li	v0,22
c3c05068:	8fbf0030 	lw	ra,48(sp)
c3c0506c:	8fb3002c 	lw	s3,44(sp)
c3c05070:	8fb20028 	lw	s2,40(sp)
c3c05074:	8fb10024 	lw	s1,36(sp)
c3c05078:	8fb00020 	lw	s0,32(sp)
c3c0507c:	03e00008 	jr	ra
c3c05080:	27bd0038 	addiu	sp,sp,56
c3c05084:	02602021 	move	a0,s3
c3c05088:	0cf01cc5 	jal	0xc3c07314 <__kernel_get_tid>
c3c0508c:	27a50018 	addiu	a1,sp,24
c3c05090:	14400024 	bnez	v0,0xc3c05124
c3c05094:	00000000 	nop
c3c05098:	0cf024b7 	jal	0xc3c092dc <__thread_special>
c3c0509c:	02402021 	move	a0,s2
c3c050a0:	10400067 	beqz	v0,0xc3c05240
c3c050a4:	00000000 	nop
c3c050a8:	8c45005c 	lw	a1,92(v0)
c3c050ac:	8fa40018 	lw	a0,24(sp)
c3c050b0:	02203021 	move	a2,s1
c3c050b4:	27a7001c 	addiu	a3,sp,28
c3c050b8:	0cf01e1a 	jal	0xc3c07868 <_kernel_alloc_sysprio>
c3c050bc:	afa00010 	sw	zero,16(sp)
c3c050c0:	10400027 	beqz	v0,0xc3c05160
c3c050c4:	8fa50018 	lw	a1,24(sp)
c3c050c8:	0cf03085 	jal	0xc3c0c214
c3c050cc:	00000000 	nop
c3c050d0:	3c0dc3c1 	lui	t5,0xc3c1
c3c050d4:	3c0cc3c1 	lui	t4,0xc3c1
c3c050d8:	2584d4dc 	addiu	a0,t4,-11044
c3c050dc:	25a5c854 	addiu	a1,t5,-14252
c3c050e0:	2406007c 	li	a2,124
c3c050e4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c050e8:	00409021 	move	s2,v0
c3c050ec:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c050f0:	02402021 	move	a0,s2
c3c050f4:	0cf01d29 	jal	0xc3c074a4 <__kernel_release_tid>
c3c050f8:	8fa40018 	lw	a0,24(sp)
c3c050fc:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05100:	00000000 	nop
c3c05104:	24020001 	li	v0,1
c3c05108:	8fbf0030 	lw	ra,48(sp)
c3c0510c:	8fb3002c 	lw	s3,44(sp)
c3c05110:	8fb20028 	lw	s2,40(sp)
c3c05114:	8fb10024 	lw	s1,36(sp)
c3c05118:	8fb00020 	lw	s0,32(sp)
c3c0511c:	03e00008 	jr	ra
c3c05120:	27bd0038 	addiu	sp,sp,56
c3c05124:	0cf03085 	jal	0xc3c0c214
c3c05128:	00000000 	nop
c3c0512c:	3c09c3c1 	lui	t1,0xc3c1
c3c05130:	3c08c3c1 	lui	t0,0xc3c1
c3c05134:	2504d660 	addiu	a0,t0,-10656
c3c05138:	2525c854 	addiu	a1,t1,-14252
c3c0513c:	24060069 	li	a2,105
c3c05140:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05144:	00408821 	move	s1,v0
c3c05148:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0514c:	02202021 	move	a0,s1
c3c05150:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05154:	00000000 	nop
c3c05158:	1000ffeb 	b	0xc3c05108
c3c0515c:	24020001 	li	v0,1
c3c05160:	0cf01ff7 	jal	0xc3c07fdc
c3c05164:	02402021 	move	a0,s2
c3c05168:	14400022 	bnez	v0,0xc3c051f4
c3c0516c:	00000000 	nop
c3c05170:	8fa40018 	lw	a0,24(sp)
c3c05174:	0cf01e0f 	jal	0xc3c0783c <libc_sys_api_0b>
c3c05178:	27a5001c 	addiu	a1,sp,28
c3c0517c:	0cf01f7d 	jal	0xc3c07df4 <_kernel_free_sysprio>
c3c05180:	8fa4001c 	lw	a0,28(sp)
c3c05184:	0cf01d29 	jal	0xc3c074a4 <__kernel_release_tid>
c3c05188:	8fa40018 	lw	a0,24(sp)
c3c0518c:	0cf024b7 	jal	0xc3c092dc <__thread_special>
c3c05190:	02402021 	move	a0,s2
c3c05194:	10400035 	beqz	v0,0xc3c0526c
c3c05198:	00000000 	nop
c3c0519c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c051a0:	ac510060 	sw	s1,96(v0)
c3c051a4:	1000ffb0 	b	0xc3c05068
c3c051a8:	00001021 	move	v0,zero
c3c051ac:	0cf03085 	jal	0xc3c0c214
c3c051b0:	00000000 	nop
c3c051b4:	3c05c3c1 	lui	a1,0xc3c1
c3c051b8:	3c04c3c1 	lui	a0,0xc3c1
c3c051bc:	00408021 	move	s0,v0
c3c051c0:	24a5c854 	addiu	a1,a1,-14252
c3c051c4:	3247ffff 	andi	a3,s2,0xffff
c3c051c8:	2484d55c 	addiu	a0,a0,-10916
c3c051cc:	24060059 	li	a2,89
c3c051d0:	00121402 	srl	v0,s2,0x10
c3c051d4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c051d8:	afa20010 	sw	v0,16(sp)
c3c051dc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c051e0:	02002021 	move	a0,s0
c3c051e4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c051e8:	00000000 	nop
c3c051ec:	1000ff9e 	b	0xc3c05068
c3c051f0:	24020003 	li	v0,3
c3c051f4:	0cf03085 	jal	0xc3c0c214
c3c051f8:	00000000 	nop
c3c051fc:	3c0fc3c1 	lui	t7,0xc3c1
c3c05200:	3c0ec3c1 	lui	t6,0xc3c1
c3c05204:	25c4d690 	addiu	a0,t6,-10608
c3c05208:	25e5c854 	addiu	a1,t7,-14252
c3c0520c:	24060085 	li	a2,133
c3c05210:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05214:	00409821 	move	s3,v0
c3c05218:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0521c:	02602021 	move	a0,s3
c3c05220:	0cf01f7d 	jal	0xc3c07df4 <_kernel_free_sysprio>
c3c05224:	8fa4001c 	lw	a0,28(sp)
c3c05228:	0cf01d29 	jal	0xc3c074a4 <__kernel_release_tid>
c3c0522c:	8fa40018 	lw	a0,24(sp)
c3c05230:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05234:	00000000 	nop
c3c05238:	1000ff8b 	b	0xc3c05068
c3c0523c:	24020003 	li	v0,3
c3c05240:	0cf03085 	jal	0xc3c0c214
c3c05244:	00000000 	nop
c3c05248:	3c0bc3c1 	lui	t3,0xc3c1
c3c0524c:	3c0ac3c1 	lui	t2,0xc3c1
c3c05250:	00408021 	move	s0,v0
c3c05254:	2565c854 	addiu	a1,t3,-14252
c3c05258:	02603821 	move	a3,s3
c3c0525c:	2544d55c 	addiu	a0,t2,-10916
c3c05260:	00121402 	srl	v0,s2,0x10
c3c05264:	1000ffdb 	b	0xc3c051d4
c3c05268:	24060073 	li	a2,115
c3c0526c:	0cf03085 	jal	0xc3c0c214
c3c05270:	00000000 	nop
c3c05274:	3c19c3c1 	lui	t9,0xc3c1
c3c05278:	3c18c3c1 	lui	t8,0xc3c1
c3c0527c:	00408021 	move	s0,v0
c3c05280:	2725c854 	addiu	a1,t9,-14252
c3c05284:	02603821 	move	a3,s3
c3c05288:	2704d55c 	addiu	a0,t8,-10916
c3c0528c:	00121402 	srl	v0,s2,0x10
c3c05290:	1000ffd0 	b	0xc3c051d4
c3c05294:	24060097 	li	a2,151

c3c05298 <pthread_setspecific>:
c3c05298:	27bdffc8 	addiu	sp,sp,-56
c3c0529c:	afb3002c 	sw	s3,44(sp)
c3c052a0:	00809821 	move	s3,a0
c3c052a4:	27a40018 	addiu	a0,sp,24
c3c052a8:	afbf0030 	sw	ra,48(sp)
c3c052ac:	afb20028 	sw	s2,40(sp)
c3c052b0:	afb10024 	sw	s1,36(sp)
c3c052b4:	afb00020 	sw	s0,32(sp)
c3c052b8:	0cf01397 	jal	0xc3c04e5c <libc_sys_api_63>
c3c052bc:	00a08021 	move	s0,a1
c3c052c0:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c052c4:	8fb10018 	lw	s1,24(sp)
c3c052c8:	3232ffff 	andi	s2,s1,0xffff
c3c052cc:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c052d0:	02402021 	move	a0,s2
c3c052d4:	001318c0 	sll	v1,s3,0x3
c3c052d8:	10400035 	beqz	v0,0xc3c053b0
c3c052dc:	00621821 	addu	v1,v1,v0
c3c052e0:	8c62006c 	lw	v0,108(v1)
c3c052e4:	10400010 	beqz	v0,0xc3c05328
c3c052e8:	02202021 	move	a0,s1
c3c052ec:	0cf024b7 	jal	0xc3c092dc <__thread_special>
c3c052f0:	00000000 	nop
c3c052f4:	00134080 	sll	t0,s3,0x2
c3c052f8:	1040001b 	beqz	v0,0xc3c05368
c3c052fc:	01021821 	addu	v1,t0,v0
c3c05300:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05304:	ac70001c 	sw	s0,28(v1)
c3c05308:	00001021 	move	v0,zero
c3c0530c:	8fbf0030 	lw	ra,48(sp)
c3c05310:	8fb3002c 	lw	s3,44(sp)
c3c05314:	8fb20028 	lw	s2,40(sp)
c3c05318:	8fb10024 	lw	s1,36(sp)
c3c0531c:	8fb00020 	lw	s0,32(sp)
c3c05320:	03e00008 	jr	ra
c3c05324:	27bd0038 	addiu	sp,sp,56
c3c05328:	0cf03085 	jal	0xc3c0c214
c3c0532c:	00000000 	nop
c3c05330:	3c07c3c1 	lui	a3,0xc3c1
c3c05334:	3c06c3c1 	lui	a2,0xc3c1
c3c05338:	24e5c86c 	addiu	a1,a3,-14228
c3c0533c:	24c4d6b0 	addiu	a0,a2,-10576
c3c05340:	02603821 	move	a3,s3
c3c05344:	24060056 	li	a2,86
c3c05348:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0534c:	00408021 	move	s0,v0
c3c05350:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05354:	02002021 	move	a0,s0
c3c05358:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0535c:	00000000 	nop
c3c05360:	1000ffea 	b	0xc3c0530c
c3c05364:	24020016 	li	v0,22
c3c05368:	0cf03085 	jal	0xc3c0c214
c3c0536c:	00000000 	nop
c3c05370:	3c0bc3c1 	lui	t3,0xc3c1
c3c05374:	3c0ac3c1 	lui	t2,0xc3c1
c3c05378:	00114c02 	srl	t1,s1,0x10
c3c0537c:	2565c86c 	addiu	a1,t3,-14228
c3c05380:	02403821 	move	a3,s2
c3c05384:	2544d55c 	addiu	a0,t2,-10916
c3c05388:	2406005e 	li	a2,94
c3c0538c:	00408021 	move	s0,v0
c3c05390:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05394:	afa90010 	sw	t1,16(sp)
c3c05398:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0539c:	02002021 	move	a0,s0
c3c053a0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c053a4:	00000000 	nop
c3c053a8:	1000ffd8 	b	0xc3c0530c
c3c053ac:	24020003 	li	v0,3
c3c053b0:	0cf03085 	jal	0xc3c0c214
c3c053b4:	00000000 	nop
c3c053b8:	3c05c3c1 	lui	a1,0xc3c1
c3c053bc:	3c04c3c1 	lui	a0,0xc3c1
c3c053c0:	24a5c86c 	addiu	a1,a1,-14228
c3c053c4:	02403821 	move	a3,s2
c3c053c8:	2484d484 	addiu	a0,a0,-11132
c3c053cc:	2406004f 	li	a2,79
c3c053d0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c053d4:	00408021 	move	s0,v0
c3c053d8:	1000ffef 	b	0xc3c05398
c3c053dc:	00000000 	nop

c3c053e0 <sem_close>:
c3c053e0:	27bdffe0 	addiu	sp,sp,-32
c3c053e4:	afb00018 	sw	s0,24(sp)
c3c053e8:	afbf001c 	sw	ra,28(sp)
c3c053ec:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c053f0:	00808021 	move	s0,a0
c3c053f4:	00102827 	nor	a1,zero,s0
c3c053f8:	2ca40001 	sltiu	a0,a1,1
c3c053fc:	2e030001 	sltiu	v1,s0,1
c3c05400:	00831025 	or	v0,a0,v1
c3c05404:	14400006 	bnez	v0,0xc3c05420
c3c05408:	3c06c3c1 	lui	a2,0xc3c1
c3c0540c:	8e070000 	lw	a3,0(s0)
c3c05410:	24c5d6d4 	addiu	a1,a2,-10540
c3c05414:	00e02021 	move	a0,a3
c3c05418:	14e00016 	bnez	a3,0xc3c05474
c3c0541c:	24060004 	li	a2,4
c3c05420:	0cf03085 	jal	0xc3c0c214
c3c05424:	00000000 	nop
c3c05428:	3c0ac3c1 	lui	t2,0xc3c1
c3c0542c:	3c09c3c1 	lui	t1,0xc3c1
c3c05430:	2524d1fc 	addiu	a0,t1,-11780
c3c05434:	2545c880 	addiu	a1,t2,-14208
c3c05438:	2406004e 	li	a2,78
c3c0543c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05440:	00408021 	move	s0,v0
c3c05444:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05448:	02002021 	move	a0,s0
c3c0544c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c05450:	00000000 	nop
c3c05454:	24080016 	li	t0,22
c3c05458:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0545c:	ac480000 	sw	t0,0(v0)
c3c05460:	8fbf001c 	lw	ra,28(sp)
c3c05464:	8fb00018 	lw	s0,24(sp)
c3c05468:	2402ffff 	li	v0,-1
c3c0546c:	03e00008 	jr	ra
c3c05470:	27bd0020 	addiu	sp,sp,32
c3c05474:	0cf02e95 	jal	0xc3c0ba54
c3c05478:	00000000 	nop
c3c0547c:	1440ffe8 	bnez	v0,0xc3c05420
c3c05480:	00000000 	nop
c3c05484:	8e0c0000 	lw	t4,0(s0)
c3c05488:	8d8e0004 	lw	t6,4(t4)
c3c0548c:	8d840038 	lw	a0,56(t4)
c3c05490:	25cdffff 	addiu	t5,t6,-1
c3c05494:	0cf01ac9 	jal	0xc3c06b24
c3c05498:	ad8d0004 	sw	t5,4(t4)
c3c0549c:	8e030000 	lw	v1,0(s0)
c3c054a0:	8c6b0004 	lw	t3,4(v1)
c3c054a4:	15600014 	bnez	t3,0xc3c054f8
c3c054a8:	3c1fc3c0 	lui	ra,0xc3c0
c3c054ac:	8c6f0034 	lw	t7,52(v1)
c3c054b0:	51e00012 	beqzl	t7,0xc3c054fc
c3c054b4:	27e453e0 	addiu	a0,ra,21472
c3c054b8:	8c650030 	lw	a1,48(v1)
c3c054bc:	0cf01a87 	jal	0xc3c06a1c
c3c054c0:	8c640038 	lw	a0,56(v1)
c3c054c4:	8e040000 	lw	a0,0(s0)
c3c054c8:	00002821 	move	a1,zero
c3c054cc:	0cf02fc8 	jal	0xc3c0bf20
c3c054d0:	24060003 	li	a2,3
c3c054d4:	8e190000 	lw	t9,0(s0)
c3c054d8:	27a60010 	addiu	a2,sp,16
c3c054dc:	8f240030 	lw	a0,48(t9)
c3c054e0:	0cf03031 	jal	0xc3c0c0c4 <stub_OSSemDel>
c3c054e4:	24050001 	li	a1,1
c3c054e8:	8e180000 	lw	t8,0(s0)
c3c054ec:	0cf019fe 	jal	0xc3c067f8
c3c054f0:	8f040034 	lw	a0,52(t8)
c3c054f4:	3c1fc3c0 	lui	ra,0xc3c0
c3c054f8:	27e453e0 	addiu	a0,ra,21472
c3c054fc:	02002821 	move	a1,s0
c3c05500:	0cf025cd 	jal	0xc3c09734 <_get_out_process_cleanup>
c3c05504:	ae000000 	sw	zero,0(s0)
c3c05508:	0cf00999 	jal	0xc3c02664
c3c0550c:	02002021 	move	a0,s0
c3c05510:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05514:	00000000 	nop
c3c05518:	8fbf001c 	lw	ra,28(sp)
c3c0551c:	8fb00018 	lw	s0,24(sp)
c3c05520:	00001021 	move	v0,zero
c3c05524:	03e00008 	jr	ra
c3c05528:	27bd0020 	addiu	sp,sp,32

c3c0552c <sem_destroy>:
c3c0552c:	27bdffe0 	addiu	sp,sp,-32
c3c05530:	afb00018 	sw	s0,24(sp)
c3c05534:	afbf001c 	sw	ra,28(sp)
c3c05538:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c0553c:	00808021 	move	s0,a0
c3c05540:	00102827 	nor	a1,zero,s0
c3c05544:	2ca40001 	sltiu	a0,a1,1
c3c05548:	2e030001 	sltiu	v1,s0,1
c3c0554c:	00831025 	or	v0,a0,v1
c3c05550:	14400006 	bnez	v0,0xc3c0556c
c3c05554:	3c06c3c1 	lui	a2,0xc3c1
c3c05558:	8e070000 	lw	a3,0(s0)
c3c0555c:	24c5d6dc 	addiu	a1,a2,-10532
c3c05560:	00e02021 	move	a0,a3
c3c05564:	14e00016 	bnez	a3,0xc3c055c0
c3c05568:	24060004 	li	a2,4
c3c0556c:	0cf03085 	jal	0xc3c0c214
c3c05570:	00000000 	nop
c3c05574:	3c09c3c1 	lui	t1,0xc3c1
c3c05578:	3c08c3c1 	lui	t0,0xc3c1
c3c0557c:	2504d1fc 	addiu	a0,t0,-11780
c3c05580:	2525c88c 	addiu	a1,t1,-14196
c3c05584:	2406004b 	li	a2,75
c3c05588:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0558c:	00408021 	move	s0,v0
c3c05590:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05594:	02002021 	move	a0,s0
c3c05598:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0559c:	00000000 	nop
c3c055a0:	24030016 	li	v1,22
c3c055a4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c055a8:	ac430000 	sw	v1,0(v0)
c3c055ac:	2402ffff 	li	v0,-1
c3c055b0:	8fbf001c 	lw	ra,28(sp)
c3c055b4:	8fb00018 	lw	s0,24(sp)
c3c055b8:	03e00008 	jr	ra
c3c055bc:	27bd0020 	addiu	sp,sp,32
c3c055c0:	0cf02e95 	jal	0xc3c0ba54
c3c055c4:	00000000 	nop
c3c055c8:	27a60010 	addiu	a2,sp,16
c3c055cc:	1440ffe7 	bnez	v0,0xc3c0556c
c3c055d0:	00002821 	move	a1,zero
c3c055d4:	8e0c0000 	lw	t4,0(s0)
c3c055d8:	0cf03031 	jal	0xc3c0c0c4 <stub_OSSemDel>
c3c055dc:	8d840030 	lw	a0,48(t4)
c3c055e0:	93ab0010 	lbu	t3,16(sp)
c3c055e4:	240a0008 	li	t2,8
c3c055e8:	116a000c 	beq	t3,t2,0xc3c0561c
c3c055ec:	00000000 	nop
c3c055f0:	8e0f0000 	lw	t7,0(s0)
c3c055f4:	01e02021 	move	a0,t7
c3c055f8:	0cf00999 	jal	0xc3c02664
c3c055fc:	ade00030 	sw	zero,48(t7)
c3c05600:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05604:	00000000 	nop
c3c05608:	8fbf001c 	lw	ra,28(sp)
c3c0560c:	8fb00018 	lw	s0,24(sp)
c3c05610:	00001021 	move	v0,zero
c3c05614:	03e00008 	jr	ra
c3c05618:	27bd0020 	addiu	sp,sp,32
c3c0561c:	0cf03085 	jal	0xc3c0c214
c3c05620:	00000000 	nop
c3c05624:	3c0ec3c1 	lui	t6,0xc3c1
c3c05628:	3c0dc3c1 	lui	t5,0xc3c1
c3c0562c:	25a4d6e4 	addiu	a0,t5,-10524
c3c05630:	25c5c88c 	addiu	a1,t6,-14196
c3c05634:	2406005a 	li	a2,90
c3c05638:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0563c:	00408021 	move	s0,v0
c3c05640:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05644:	02002021 	move	a0,s0
c3c05648:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0564c:	00000000 	nop
c3c05650:	24030010 	li	v1,16
c3c05654:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05658:	ac430000 	sw	v1,0(v0)
c3c0565c:	1000ffd4 	b	0xc3c055b0
c3c05660:	2402ffff 	li	v0,-1

c3c05664 <sem_getvalue>:
c3c05664:	27bdffd8 	addiu	sp,sp,-40
c3c05668:	afb00018 	sw	s0,24(sp)
c3c0566c:	00808021 	move	s0,a0
c3c05670:	afb1001c 	sw	s1,28(sp)
c3c05674:	afbf0020 	sw	ra,32(sp)
c3c05678:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c0567c:	00a08821 	move	s1,a1
c3c05680:	00102827 	nor	a1,zero,s0
c3c05684:	2ca40001 	sltiu	a0,a1,1
c3c05688:	2e030001 	sltiu	v1,s0,1
c3c0568c:	00831025 	or	v0,a0,v1
c3c05690:	14400006 	bnez	v0,0xc3c056ac
c3c05694:	3c06c3c1 	lui	a2,0xc3c1
c3c05698:	8e070000 	lw	a3,0(s0)
c3c0569c:	24c5d70c 	addiu	a1,a2,-10484
c3c056a0:	00e02021 	move	a0,a3
c3c056a4:	14e00017 	bnez	a3,0xc3c05704
c3c056a8:	24060003 	li	a2,3
c3c056ac:	0cf03085 	jal	0xc3c0c214
c3c056b0:	00000000 	nop
c3c056b4:	3c0ac3c1 	lui	t2,0xc3c1
c3c056b8:	3c09c3c1 	lui	t1,0xc3c1
c3c056bc:	2524d1fc 	addiu	a0,t1,-11780
c3c056c0:	2545c898 	addiu	a1,t2,-14184
c3c056c4:	24060061 	li	a2,97
c3c056c8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c056cc:	00408021 	move	s0,v0
c3c056d0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c056d4:	02002021 	move	a0,s0
c3c056d8:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c056dc:	00000000 	nop
c3c056e0:	24080016 	li	t0,22
c3c056e4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c056e8:	ac480000 	sw	t0,0(v0)
c3c056ec:	2402ffff 	li	v0,-1
c3c056f0:	8fbf0020 	lw	ra,32(sp)
c3c056f4:	8fb1001c 	lw	s1,28(sp)
c3c056f8:	8fb00018 	lw	s0,24(sp)
c3c056fc:	03e00008 	jr	ra
c3c05700:	27bd0028 	addiu	sp,sp,40
c3c05704:	0cf02e95 	jal	0xc3c0ba54
c3c05708:	00000000 	nop
c3c0570c:	1440ffe7 	bnez	v0,0xc3c056ac
c3c05710:	27a50010 	addiu	a1,sp,16
c3c05714:	8e0c0000 	lw	t4,0(s0)
c3c05718:	0cf0303a 	jal	0xc3c0c0e8 <stub_OSSemQuery>
c3c0571c:	8d840030 	lw	a0,48(t4)
c3c05720:	97ab0010 	lhu	t3,16(sp)
c3c05724:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05728:	ae2b0000 	sw	t3,0(s1)
c3c0572c:	1000fff0 	b	0xc3c056f0
c3c05730:	00001021 	move	v0,zero

c3c05734 <sem_init>:
c3c05734:	27bdffe0 	addiu	sp,sp,-32
c3c05738:	afb00010 	sw	s0,16(sp)
c3c0573c:	00c08021 	move	s0,a2
c3c05740:	afbf001c 	sw	ra,28(sp)
c3c05744:	afb20018 	sw	s2,24(sp)
c3c05748:	afb10014 	sw	s1,20(sp)
c3c0574c:	00a09021 	move	s2,a1
c3c05750:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c05754:	00808821 	move	s1,a0
c3c05758:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0575c:	00000000 	nop
c3c05760:	2e030100 	sltiu	v1,s0,256
c3c05764:	2404003c 	li	a0,60
c3c05768:	1060001c 	beqz	v1,0xc3c057dc
c3c0576c:	ac400000 	sw	zero,0(v0)
c3c05770:	0cf00988 	jal	0xc3c02620
c3c05774:	00000000 	nop
c3c05778:	3c06c3c1 	lui	a2,0xc3c1
c3c0577c:	24c5d6dc 	addiu	a1,a2,-10532
c3c05780:	00402021 	move	a0,v0
c3c05784:	24060004 	li	a2,4
c3c05788:	1040002c 	beqz	v0,0xc3c0583c
c3c0578c:	ae220000 	sw	v0,0(s1)
c3c05790:	0cf02f48 	jal	0xc3c0bd20
c3c05794:	00000000 	nop
c3c05798:	3204ffff 	andi	a0,s0,0xffff
c3c0579c:	0cf0302e 	jal	0xc3c0c0b8 <stub_OSSemCreate>
c3c057a0:	8e300000 	lw	s0,0(s1)
c3c057a4:	8e230000 	lw	v1,0(s1)
c3c057a8:	ae020030 	sw	v0,48(s0)
c3c057ac:	8c680030 	lw	t0,48(v1)
c3c057b0:	11000032 	beqz	t0,0xc3c0587c
c3c057b4:	00000000 	nop
c3c057b8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c057bc:	ac720008 	sw	s2,8(v1)
c3c057c0:	8fbf001c 	lw	ra,28(sp)
c3c057c4:	8fb20018 	lw	s2,24(sp)
c3c057c8:	8fb10014 	lw	s1,20(sp)
c3c057cc:	8fb00010 	lw	s0,16(sp)
c3c057d0:	00001021 	move	v0,zero
c3c057d4:	03e00008 	jr	ra
c3c057d8:	27bd0020 	addiu	sp,sp,32
c3c057dc:	0cf03085 	jal	0xc3c0c214
c3c057e0:	00000000 	nop
c3c057e4:	3c05c3c1 	lui	a1,0xc3c1
c3c057e8:	3c04c3c1 	lui	a0,0xc3c1
c3c057ec:	24a5c8a8 	addiu	a1,a1,-14168
c3c057f0:	24060089 	li	a2,137
c3c057f4:	00408021 	move	s0,v0
c3c057f8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c057fc:	2484d1fc 	addiu	a0,a0,-11780
c3c05800:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05804:	02002021 	move	a0,s0
c3c05808:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0580c:	00000000 	nop
c3c05810:	24030016 	li	v1,22
c3c05814:	ac430000 	sw	v1,0(v0)
c3c05818:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0581c:	00000000 	nop
c3c05820:	2402ffff 	li	v0,-1
c3c05824:	8fbf001c 	lw	ra,28(sp)
c3c05828:	8fb20018 	lw	s2,24(sp)
c3c0582c:	8fb10014 	lw	s1,20(sp)
c3c05830:	8fb00010 	lw	s0,16(sp)
c3c05834:	03e00008 	jr	ra
c3c05838:	27bd0020 	addiu	sp,sp,32
c3c0583c:	0cf03085 	jal	0xc3c0c214
c3c05840:	00000000 	nop
c3c05844:	00408821 	move	s1,v0
c3c05848:	3c07c3c1 	lui	a3,0xc3c1
c3c0584c:	3c02c3c1 	lui	v0,0xc3c1
c3c05850:	24e5c8a8 	addiu	a1,a3,-14168
c3c05854:	24060093 	li	a2,147
c3c05858:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0585c:	2444d264 	addiu	a0,v0,-11676
c3c05860:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05864:	02202021 	move	a0,s1
c3c05868:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0586c:	00000000 	nop
c3c05870:	2403001c 	li	v1,28
c3c05874:	1000ffe8 	b	0xc3c05818
c3c05878:	ac430000 	sw	v1,0(v0)
c3c0587c:	0cf03085 	jal	0xc3c0c214
c3c05880:	00000000 	nop
c3c05884:	3c0bc3c1 	lui	t3,0xc3c1
c3c05888:	3c0ac3c1 	lui	t2,0xc3c1
c3c0588c:	2544d3b4 	addiu	a0,t2,-11340
c3c05890:	2565c8a8 	addiu	a1,t3,-14168
c3c05894:	240600a3 	li	a2,163
c3c05898:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0589c:	00409021 	move	s2,v0
c3c058a0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c058a4:	02402021 	move	a0,s2
c3c058a8:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c058ac:	00000000 	nop
c3c058b0:	24090001 	li	t1,1
c3c058b4:	8e240000 	lw	a0,0(s1)
c3c058b8:	0cf00999 	jal	0xc3c02664
c3c058bc:	ac490000 	sw	t1,0(v0)
c3c058c0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c058c4:	00000000 	nop
c3c058c8:	1000ffd6 	b	0xc3c05824
c3c058cc:	2402ffff 	li	v0,-1

c3c058d0 <sem_open>:
c3c058d0:	27bdffe0 	addiu	sp,sp,-32
c3c058d4:	afb10014 	sw	s1,20(sp)
c3c058d8:	afbf001c 	sw	ra,28(sp)
c3c058dc:	afb20018 	sw	s2,24(sp)
c3c058e0:	afb00010 	sw	s0,16(sp)
c3c058e4:	afa60028 	sw	a2,40(sp)
c3c058e8:	afa7002c 	sw	a3,44(sp)
c3c058ec:	afa50024 	sw	a1,36(sp)
c3c058f0:	0cf02f13 	jal	0xc3c0bc4c
c3c058f4:	00808821 	move	s1,a0
c3c058f8:	2c420401 	sltiu	v0,v0,1025
c3c058fc:	14400018 	bnez	v0,0xc3c05960
c3c05900:	00000000 	nop
c3c05904:	0cf03085 	jal	0xc3c0c214
c3c05908:	00000000 	nop
c3c0590c:	3c05c3c1 	lui	a1,0xc3c1
c3c05910:	3c04c3c1 	lui	a0,0xc3c1
c3c05914:	24a5c8b4 	addiu	a1,a1,-14156
c3c05918:	24060094 	li	a2,148
c3c0591c:	00408021 	move	s0,v0
c3c05920:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05924:	2484d280 	addiu	a0,a0,-11648
c3c05928:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0592c:	02002021 	move	a0,s0
c3c05930:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c05934:	00000000 	nop
c3c05938:	2404ffff 	li	a0,-1
c3c0593c:	2403004e 	li	v1,78
c3c05940:	8fbf001c 	lw	ra,28(sp)
c3c05944:	8fb20018 	lw	s2,24(sp)
c3c05948:	8fb10014 	lw	s1,20(sp)
c3c0594c:	8fb00010 	lw	s0,16(sp)
c3c05950:	ac430000 	sw	v1,0(v0)
c3c05954:	27bd0020 	addiu	sp,sp,32
c3c05958:	03e00008 	jr	ra
c3c0595c:	00801021 	move	v0,a0
c3c05960:	0cf00988 	jal	0xc3c02620
c3c05964:	24040004 	li	a0,4
c3c05968:	1040003b 	beqz	v0,0xc3c05a58
c3c0596c:	00409021 	move	s2,v0
c3c05970:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c05974:	00000000 	nop
c3c05978:	8fa80024 	lw	t0,36(sp)
c3c0597c:	31070200 	andi	a3,t0,0x200
c3c05980:	10e0001a 	beqz	a3,0xc3c059ec
c3c05984:	00000000 	nop
c3c05988:	0cf0194d 	jal	0xc3c06534
c3c0598c:	02202021 	move	a0,s1
c3c05990:	10400073 	beqz	v0,0xc3c05b60
c3c05994:	00408021 	move	s0,v0
c3c05998:	8fb80024 	lw	t8,36(sp)
c3c0599c:	330f0800 	andi	t7,t8,0x800
c3c059a0:	11e0004d 	beqz	t7,0xc3c05ad8
c3c059a4:	3c19c3c1 	lui	t9,0xc3c1
c3c059a8:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c059ac:	00000000 	nop
c3c059b0:	24030011 	li	v1,17
c3c059b4:	ac430000 	sw	v1,0(v0)
c3c059b8:	0cf00999 	jal	0xc3c02664
c3c059bc:	02402021 	move	a0,s2
c3c059c0:	2412ffff 	li	s2,-1
c3c059c4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c059c8:	00000000 	nop
c3c059cc:	02402021 	move	a0,s2
c3c059d0:	8fbf001c 	lw	ra,28(sp)
c3c059d4:	8fb20018 	lw	s2,24(sp)
c3c059d8:	8fb10014 	lw	s1,20(sp)
c3c059dc:	8fb00010 	lw	s0,16(sp)
c3c059e0:	00801021 	move	v0,a0
c3c059e4:	03e00008 	jr	ra
c3c059e8:	27bd0020 	addiu	sp,sp,32
c3c059ec:	0cf0194d 	jal	0xc3c06534
c3c059f0:	02202021 	move	a0,s1
c3c059f4:	1040004e 	beqz	v0,0xc3c05b30
c3c059f8:	00408021 	move	s0,v0
c3c059fc:	3c05c3c1 	lui	a1,0xc3c1
c3c05a00:	8c440060 	lw	a0,96(v0)
c3c05a04:	24a5d6d4 	addiu	a1,a1,-10540
c3c05a08:	0cf02e95 	jal	0xc3c0ba54
c3c05a0c:	24060004 	li	a2,4
c3c05a10:	14400021 	bnez	v0,0xc3c05a98
c3c05a14:	00000000 	nop
c3c05a18:	02002021 	move	a0,s0
c3c05a1c:	0cf01aa1 	jal	0xc3c06a84
c3c05a20:	8e100060 	lw	s0,96(s0)
c3c05a24:	1200ffe4 	beqz	s0,0xc3c059b8
c3c05a28:	3c08c3c0 	lui	t0,0xc3c0
c3c05a2c:	8e0a0004 	lw	t2,4(s0)
c3c05a30:	25490001 	addiu	t1,t2,1
c3c05a34:	250453e0 	addiu	a0,t0,21472
c3c05a38:	ae090004 	sw	t1,4(s0)
c3c05a3c:	02402821 	move	a1,s2
c3c05a40:	0cf0266e 	jal	0xc3c099b8 <_put_to_process_cleanup>
c3c05a44:	ae500000 	sw	s0,0(s2)
c3c05a48:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05a4c:	00000000 	nop
c3c05a50:	1000ffdf 	b	0xc3c059d0
c3c05a54:	02402021 	move	a0,s2
c3c05a58:	0cf03085 	jal	0xc3c0c214
c3c05a5c:	00000000 	nop
c3c05a60:	3c03c3c1 	lui	v1,0xc3c1
c3c05a64:	3c06c3c1 	lui	a2,0xc3c1
c3c05a68:	2464d264 	addiu	a0,v1,-11676
c3c05a6c:	24c5c8b4 	addiu	a1,a2,-14156
c3c05a70:	00408821 	move	s1,v0
c3c05a74:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05a78:	2406009c 	li	a2,156
c3c05a7c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05a80:	02202021 	move	a0,s1
c3c05a84:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c05a88:	00000000 	nop
c3c05a8c:	2404ffff 	li	a0,-1
c3c05a90:	1000ffab 	b	0xc3c05940
c3c05a94:	2403001c 	li	v1,28
c3c05a98:	0cf03085 	jal	0xc3c0c214
c3c05a9c:	00000000 	nop
c3c05aa0:	3c03c3c1 	lui	v1,0xc3c1
c3c05aa4:	3c04c3c1 	lui	a0,0xc3c1
c3c05aa8:	2465c8b4 	addiu	a1,v1,-14156
c3c05aac:	2484d218 	addiu	a0,a0,-11752
c3c05ab0:	2406010c 	li	a2,268
c3c05ab4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05ab8:	00408021 	move	s0,v0
c3c05abc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05ac0:	02002021 	move	a0,s0
c3c05ac4:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c05ac8:	00000000 	nop
c3c05acc:	24030002 	li	v1,2
c3c05ad0:	1000ffb9 	b	0xc3c059b8
c3c05ad4:	ac430000 	sw	v1,0(v0)
c3c05ad8:	8c440060 	lw	a0,96(v0)
c3c05adc:	2725d6d4 	addiu	a1,t9,-10540
c3c05ae0:	0cf02e95 	jal	0xc3c0ba54
c3c05ae4:	24060004 	li	a2,4
c3c05ae8:	5040ffcc 	beqzl	v0,0xc3c05a1c
c3c05aec:	02002021 	move	a0,s0
c3c05af0:	0cf03085 	jal	0xc3c0c214
c3c05af4:	00000000 	nop
c3c05af8:	00408821 	move	s1,v0
c3c05afc:	3c1fc3c1 	lui	ra,0xc3c1
c3c05b00:	3c02c3c1 	lui	v0,0xc3c1
c3c05b04:	27e4d218 	addiu	a0,ra,-11752
c3c05b08:	2445c8b4 	addiu	a1,v0,-14156
c3c05b0c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05b10:	240600f4 	li	a2,244
c3c05b14:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05b18:	02202021 	move	a0,s1
c3c05b1c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c05b20:	00000000 	nop
c3c05b24:	2403000d 	li	v1,13
c3c05b28:	1000ffa3 	b	0xc3c059b8
c3c05b2c:	ac430000 	sw	v1,0(v0)
c3c05b30:	0cf03085 	jal	0xc3c0c214
c3c05b34:	00000000 	nop
c3c05b38:	3c07c3c1 	lui	a3,0xc3c1
c3c05b3c:	3c06c3c1 	lui	a2,0xc3c1
c3c05b40:	24e5c8b4 	addiu	a1,a3,-14156
c3c05b44:	24c4d710 	addiu	a0,a2,-10480
c3c05b48:	02203821 	move	a3,s1
c3c05b4c:	24060113 	li	a2,275
c3c05b50:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05b54:	00408021 	move	s0,v0
c3c05b58:	1000ffd8 	b	0xc3c05abc
c3c05b5c:	00000000 	nop
c3c05b60:	02202021 	move	a0,s1
c3c05b64:	0cf0197c 	jal	0xc3c065f0
c3c05b68:	2405003c 	li	a1,60
c3c05b6c:	1040ff92 	beqz	v0,0xc3c059b8
c3c05b70:	00408821 	move	s1,v0
c3c05b74:	8fb0002c 	lw	s0,44(sp)
c3c05b78:	2e090100 	sltiu	t1,s0,256
c3c05b7c:	1520000b 	bnez	t1,0xc3c05bac
c3c05b80:	3c0cc3c1 	lui	t4,0xc3c1
c3c05b84:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c05b88:	00000000 	nop
c3c05b8c:	240a0016 	li	t2,22
c3c05b90:	ac4a0000 	sw	t2,0(v0)
c3c05b94:	0cf019fe 	jal	0xc3c067f8
c3c05b98:	02202021 	move	a0,s1
c3c05b9c:	0cf00999 	jal	0xc3c02664
c3c05ba0:	02402021 	move	a0,s2
c3c05ba4:	1000ff87 	b	0xc3c059c4
c3c05ba8:	2412ffff 	li	s2,-1
c3c05bac:	8c440060 	lw	a0,96(v0)
c3c05bb0:	2585d6d4 	addiu	a1,t4,-10540
c3c05bb4:	0cf02f48 	jal	0xc3c0bd20
c3c05bb8:	24060004 	li	a2,4
c3c05bbc:	3204ffff 	andi	a0,s0,0xffff
c3c05bc0:	0cf0302e 	jal	0xc3c0c0b8 <stub_OSSemCreate>
c3c05bc4:	8e300060 	lw	s0,96(s1)
c3c05bc8:	8e230060 	lw	v1,96(s1)
c3c05bcc:	ae020030 	sw	v0,48(s0)
c3c05bd0:	8c6b0030 	lw	t3,48(v1)
c3c05bd4:	5560000d 	bnezl	t3,0xc3c05c0c
c3c05bd8:	ac600034 	sw	zero,52(v1)
c3c05bdc:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c05be0:	00000000 	nop
c3c05be4:	240d0017 	li	t5,23
c3c05be8:	ac4d0000 	sw	t5,0(v0)
c3c05bec:	0cf019fe 	jal	0xc3c067f8
c3c05bf0:	02202021 	move	a0,s1
c3c05bf4:	0cf01ae3 	jal	0xc3c06b8c
c3c05bf8:	00000000 	nop
c3c05bfc:	0cf00999 	jal	0xc3c02664
c3c05c00:	02402021 	move	a0,s2
c3c05c04:	1000ff6f 	b	0xc3c059c4
c3c05c08:	2412ffff 	li	s2,-1
c3c05c0c:	8e2e0060 	lw	t6,96(s1)
c3c05c10:	ac600004 	sw	zero,4(v1)
c3c05c14:	8dc50030 	lw	a1,48(t6)
c3c05c18:	02202021 	move	a0,s1
c3c05c1c:	0cf01a68 	jal	0xc3c069a0
c3c05c20:	00608021 	move	s0,v1
c3c05c24:	1000ff7f 	b	0xc3c05a24
c3c05c28:	ae110038 	sw	s1,56(s0)

c3c05c2c <sem_post>:
c3c05c2c:	27bdffe8 	addiu	sp,sp,-24
c3c05c30:	afb00010 	sw	s0,16(sp)
c3c05c34:	afbf0014 	sw	ra,20(sp)
c3c05c38:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c05c3c:	00808021 	move	s0,a0
c3c05c40:	00102827 	nor	a1,zero,s0
c3c05c44:	2ca40001 	sltiu	a0,a1,1
c3c05c48:	2e030001 	sltiu	v1,s0,1
c3c05c4c:	00831025 	or	v0,a0,v1
c3c05c50:	14400006 	bnez	v0,0xc3c05c6c
c3c05c54:	3c06c3c1 	lui	a2,0xc3c1
c3c05c58:	8e070000 	lw	a3,0(s0)
c3c05c5c:	24c5d70c 	addiu	a1,a2,-10484
c3c05c60:	00e02021 	move	a0,a3
c3c05c64:	14e00016 	bnez	a3,0xc3c05cc0
c3c05c68:	24060003 	li	a2,3
c3c05c6c:	0cf03085 	jal	0xc3c0c214
c3c05c70:	00000000 	nop
c3c05c74:	3c0ac3c1 	lui	t2,0xc3c1
c3c05c78:	3c09c3c1 	lui	t1,0xc3c1
c3c05c7c:	2524d1fc 	addiu	a0,t1,-11780
c3c05c80:	2545c8c0 	addiu	a1,t2,-14144
c3c05c84:	24060060 	li	a2,96
c3c05c88:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05c8c:	00408021 	move	s0,v0
c3c05c90:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05c94:	02002021 	move	a0,s0
c3c05c98:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c05c9c:	00000000 	nop
c3c05ca0:	24080016 	li	t0,22
c3c05ca4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05ca8:	ac480000 	sw	t0,0(v0)
c3c05cac:	8fbf0014 	lw	ra,20(sp)
c3c05cb0:	8fb00010 	lw	s0,16(sp)
c3c05cb4:	2402ffff 	li	v0,-1
c3c05cb8:	03e00008 	jr	ra
c3c05cbc:	27bd0018 	addiu	sp,sp,24
c3c05cc0:	0cf02e95 	jal	0xc3c0ba54
c3c05cc4:	00000000 	nop
c3c05cc8:	1440ffe8 	bnez	v0,0xc3c05c6c
c3c05ccc:	00000000 	nop
c3c05cd0:	8e0b0000 	lw	t3,0(s0)
c3c05cd4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05cd8:	8d700030 	lw	s0,48(t3)
c3c05cdc:	0cf03037 	jal	0xc3c0c0dc <stub_OSSemPost>
c3c05ce0:	02002021 	move	a0,s0
c3c05ce4:	8fbf0014 	lw	ra,20(sp)
c3c05ce8:	8fb00010 	lw	s0,16(sp)
c3c05cec:	00001021 	move	v0,zero
c3c05cf0:	03e00008 	jr	ra
c3c05cf4:	27bd0018 	addiu	sp,sp,24

c3c05cf8 <sem_timedwait>:
c3c05cf8:	27bdffd8 	addiu	sp,sp,-40
c3c05cfc:	afb1001c 	sw	s1,28(sp)
c3c05d00:	00808821 	move	s1,a0
c3c05d04:	afb00018 	sw	s0,24(sp)
c3c05d08:	afbf0020 	sw	ra,32(sp)
c3c05d0c:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c05d10:	00a08021 	move	s0,a1
c3c05d14:	00112827 	nor	a1,zero,s1
c3c05d18:	2ca40001 	sltiu	a0,a1,1
c3c05d1c:	2e230001 	sltiu	v1,s1,1
c3c05d20:	00831025 	or	v0,a0,v1
c3c05d24:	14400006 	bnez	v0,0xc3c05d40
c3c05d28:	3c06c3c1 	lui	a2,0xc3c1
c3c05d2c:	8e270000 	lw	a3,0(s1)
c3c05d30:	24c5d70c 	addiu	a1,a2,-10484
c3c05d34:	00e02021 	move	a0,a3
c3c05d38:	14e00017 	bnez	a3,0xc3c05d98
c3c05d3c:	24060003 	li	a2,3
c3c05d40:	0cf03085 	jal	0xc3c0c214
c3c05d44:	00000000 	nop
c3c05d48:	3c0ac3c1 	lui	t2,0xc3c1
c3c05d4c:	3c09c3c1 	lui	t1,0xc3c1
c3c05d50:	2524d1fc 	addiu	a0,t1,-11780
c3c05d54:	2545c8cc 	addiu	a1,t2,-14132
c3c05d58:	24060088 	li	a2,136
c3c05d5c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05d60:	00408021 	move	s0,v0
c3c05d64:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05d68:	02002021 	move	a0,s0
c3c05d6c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c05d70:	00000000 	nop
c3c05d74:	24080016 	li	t0,22
c3c05d78:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05d7c:	ac480000 	sw	t0,0(v0)
c3c05d80:	2402ffff 	li	v0,-1
c3c05d84:	8fbf0020 	lw	ra,32(sp)
c3c05d88:	8fb1001c 	lw	s1,28(sp)
c3c05d8c:	8fb00018 	lw	s0,24(sp)
c3c05d90:	03e00008 	jr	ra
c3c05d94:	27bd0028 	addiu	sp,sp,40
c3c05d98:	0cf02e95 	jal	0xc3c0ba54
c3c05d9c:	00000000 	nop
c3c05da0:	1440ffe7 	bnez	v0,0xc3c05d40
c3c05da4:	24060064 	li	a2,100
c3c05da8:	8e190004 	lw	t9,4(s0)
c3c05dac:	3c096b5f 	lui	t1,0x6b5f
c3c05db0:	3528ca6b 	ori	t0,t1,0xca6b
c3c05db4:	03280019 	multu	t9,t0
c3c05db8:	3c0251eb 	lui	v0,0x51eb
c3c05dbc:	00003810 	mfhi	a3
c3c05dc0:	345f851f 	ori	ra,v0,0x851f
c3c05dc4:	00072d82 	srl	a1,a3,0x16
c3c05dc8:	70a61802 	mul	v1,a1,a2
c3c05dcc:	8e0f0000 	lw	t7,0(s0)
c3c05dd0:	007f0019 	multu	v1,ra
c3c05dd4:	8e240000 	lw	a0,0(s1)
c3c05dd8:	0000c010 	mfhi	t8
c3c05ddc:	71e67002 	mul	t6,t7,a2
c3c05de0:	00186942 	srl	t5,t8,0x5
c3c05de4:	01cd8021 	addu	s0,t6,t5
c3c05de8:	0019582b 	sltu	t3,zero,t9
c3c05dec:	3a0c0000 	xori	t4,s0,0x0
c3c05df0:	8c910030 	lw	s1,48(a0)
c3c05df4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05df8:	016c800a 	movz	s0,t3,t4
c3c05dfc:	02202021 	move	a0,s1
c3c05e00:	3205ffff 	andi	a1,s0,0xffff
c3c05e04:	0cf03034 	jal	0xc3c0c0d0 <stub_OSSemPend>
c3c05e08:	27a60010 	addiu	a2,sp,16
c3c05e0c:	93a30010 	lbu	v1,16(sp)
c3c05e10:	1060ffdc 	beqz	v1,0xc3c05d84
c3c05e14:	00001021 	move	v0,zero
c3c05e18:	2406000a 	li	a2,10
c3c05e1c:	10660011 	beq	v1,a2,0xc3c05e64
c3c05e20:	00000000 	nop
c3c05e24:	0cf03085 	jal	0xc3c0c214
c3c05e28:	3c11c3c1 	lui	s1,0xc3c1
c3c05e2c:	3c0ac3c1 	lui	t2,0xc3c1
c3c05e30:	93a70010 	lbu	a3,16(sp)
c3c05e34:	2544d734 	addiu	a0,t2,-10444
c3c05e38:	2625c8cc 	addiu	a1,s1,-14132
c3c05e3c:	240600b7 	li	a2,183
c3c05e40:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05e44:	00408021 	move	s0,v0
c3c05e48:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05e4c:	02002021 	move	a0,s0
c3c05e50:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c05e54:	00000000 	nop
c3c05e58:	24030004 	li	v1,4
c3c05e5c:	1000ffc8 	b	0xc3c05d80
c3c05e60:	ac430000 	sw	v1,0(v0)
c3c05e64:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c05e68:	00000000 	nop
c3c05e6c:	24030091 	li	v1,145
c3c05e70:	1000ffc3 	b	0xc3c05d80
c3c05e74:	ac430000 	sw	v1,0(v0)

c3c05e78 <sem_trywait>:
c3c05e78:	27bdffe8 	addiu	sp,sp,-24
c3c05e7c:	afb00010 	sw	s0,16(sp)
c3c05e80:	afbf0014 	sw	ra,20(sp)
c3c05e84:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c05e88:	00808021 	move	s0,a0
c3c05e8c:	00102827 	nor	a1,zero,s0
c3c05e90:	2ca40001 	sltiu	a0,a1,1
c3c05e94:	2e030001 	sltiu	v1,s0,1
c3c05e98:	00831025 	or	v0,a0,v1
c3c05e9c:	14400006 	bnez	v0,0xc3c05eb8
c3c05ea0:	3c06c3c1 	lui	a2,0xc3c1
c3c05ea4:	8e070000 	lw	a3,0(s0)
c3c05ea8:	24c5d70c 	addiu	a1,a2,-10484
c3c05eac:	00e02021 	move	a0,a3
c3c05eb0:	14e00016 	bnez	a3,0xc3c05f0c
c3c05eb4:	24060003 	li	a2,3
c3c05eb8:	0cf03085 	jal	0xc3c0c214
c3c05ebc:	00000000 	nop
c3c05ec0:	3c09c3c1 	lui	t1,0xc3c1
c3c05ec4:	3c08c3c1 	lui	t0,0xc3c1
c3c05ec8:	2504d1fc 	addiu	a0,t0,-11780
c3c05ecc:	2525c8dc 	addiu	a1,t1,-14116
c3c05ed0:	2406007b 	li	a2,123
c3c05ed4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c05ed8:	00408021 	move	s0,v0
c3c05edc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c05ee0:	02002021 	move	a0,s0
c3c05ee4:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c05ee8:	00000000 	nop
c3c05eec:	24030016 	li	v1,22
c3c05ef0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05ef4:	ac430000 	sw	v1,0(v0)
c3c05ef8:	2402ffff 	li	v0,-1
c3c05efc:	8fbf0014 	lw	ra,20(sp)
c3c05f00:	8fb00010 	lw	s0,16(sp)
c3c05f04:	03e00008 	jr	ra
c3c05f08:	27bd0018 	addiu	sp,sp,24
c3c05f0c:	0cf02e95 	jal	0xc3c0ba54
c3c05f10:	00000000 	nop
c3c05f14:	1440ffe8 	bnez	v0,0xc3c05eb8
c3c05f18:	00000000 	nop
c3c05f1c:	8e0a0000 	lw	t2,0(s0)
c3c05f20:	0cf0302b 	jal	0xc3c0c0ac <stub_OSSemAccept>
c3c05f24:	8d440030 	lw	a0,48(t2)
c3c05f28:	10400008 	beqz	v0,0xc3c05f4c
c3c05f2c:	00000000 	nop
c3c05f30:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05f34:	00000000 	nop
c3c05f38:	8fbf0014 	lw	ra,20(sp)
c3c05f3c:	8fb00010 	lw	s0,16(sp)
c3c05f40:	00001021 	move	v0,zero
c3c05f44:	03e00008 	jr	ra
c3c05f48:	27bd0018 	addiu	sp,sp,24
c3c05f4c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c05f50:	00000000 	nop
c3c05f54:	2403000b 	li	v1,11
c3c05f58:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05f5c:	ac430000 	sw	v1,0(v0)
c3c05f60:	1000ffe6 	b	0xc3c05efc
c3c05f64:	2402ffff 	li	v0,-1

c3c05f68 <sem_unlink>:
c3c05f68:	27bdffd8 	addiu	sp,sp,-40
c3c05f6c:	afb1001c 	sw	s1,28(sp)
c3c05f70:	afb00018 	sw	s0,24(sp)
c3c05f74:	afbf0020 	sw	ra,32(sp)
c3c05f78:	0cf02f13 	jal	0xc3c0bc4c
c3c05f7c:	00808021 	move	s0,a0
c3c05f80:	2c420401 	sltiu	v0,v0,1025
c3c05f84:	1040004d 	beqz	v0,0xc3c060bc
c3c05f88:	2411ffff 	li	s1,-1
c3c05f8c:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c05f90:	00000000 	nop
c3c05f94:	0cf0194d 	jal	0xc3c06534
c3c05f98:	02002021 	move	a0,s0
c3c05f9c:	1040003e 	beqz	v0,0xc3c06098
c3c05fa0:	00408021 	move	s0,v0
c3c05fa4:	3c06c3c1 	lui	a2,0xc3c1
c3c05fa8:	8c440060 	lw	a0,96(v0)
c3c05fac:	24c5d6d4 	addiu	a1,a2,-10540
c3c05fb0:	0cf02e95 	jal	0xc3c0ba54
c3c05fb4:	24060004 	li	a2,4
c3c05fb8:	14400011 	bnez	v0,0xc3c06000
c3c05fbc:	00000000 	nop
c3c05fc0:	8e040060 	lw	a0,96(s0)
c3c05fc4:	8c870004 	lw	a3,4(a0)
c3c05fc8:	10e0001e 	beqz	a3,0xc3c06044
c3c05fcc:	24060003 	li	a2,3
c3c05fd0:	8c8a0034 	lw	t2,52(a0)
c3c05fd4:	1140002b 	beqz	t2,0xc3c06084
c3c05fd8:	00008821 	move	s1,zero
c3c05fdc:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c05fe0:	00000000 	nop
c3c05fe4:	02202021 	move	a0,s1
c3c05fe8:	8fbf0020 	lw	ra,32(sp)
c3c05fec:	8fb1001c 	lw	s1,28(sp)
c3c05ff0:	8fb00018 	lw	s0,24(sp)
c3c05ff4:	00801021 	move	v0,a0
c3c05ff8:	03e00008 	jr	ra
c3c05ffc:	27bd0028 	addiu	sp,sp,40
c3c06000:	0cf03085 	jal	0xc3c0c214
c3c06004:	00000000 	nop
c3c06008:	3c0cc3c1 	lui	t4,0xc3c1
c3c0600c:	3c0bc3c1 	lui	t3,0xc3c1
c3c06010:	00408021 	move	s0,v0
c3c06014:	2585c8e8 	addiu	a1,t4,-14104
c3c06018:	2564d218 	addiu	a0,t3,-11752
c3c0601c:	24060097 	li	a2,151
c3c06020:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c06024:	00000000 	nop
c3c06028:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0602c:	02002021 	move	a0,s0
c3c06030:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c06034:	00000000 	nop
c3c06038:	240f0002 	li	t7,2
c3c0603c:	1000ffe7 	b	0xc3c05fdc
c3c06040:	ac4f0000 	sw	t7,0(v0)
c3c06044:	0cf02fc8 	jal	0xc3c0bf20
c3c06048:	00002821 	move	a1,zero
c3c0604c:	8e090060 	lw	t1,96(s0)
c3c06050:	02002021 	move	a0,s0
c3c06054:	8d250030 	lw	a1,48(t1)
c3c06058:	0cf01a87 	jal	0xc3c06a1c
c3c0605c:	00008821 	move	s1,zero
c3c06060:	8e080060 	lw	t0,96(s0)
c3c06064:	24050001 	li	a1,1
c3c06068:	8d040030 	lw	a0,48(t0)
c3c0606c:	0cf03031 	jal	0xc3c0c0c4 <stub_OSSemDel>
c3c06070:	27a60010 	addiu	a2,sp,16
c3c06074:	0cf019fe 	jal	0xc3c067f8
c3c06078:	02002021 	move	a0,s0
c3c0607c:	1000ffd7 	b	0xc3c05fdc
c3c06080:	00000000 	nop
c3c06084:	ac900034 	sw	s0,52(a0)
c3c06088:	0cf01a3c 	jal	0xc3c068f0
c3c0608c:	02002021 	move	a0,s0
c3c06090:	1000ffd2 	b	0xc3c05fdc
c3c06094:	00408821 	move	s1,v0
c3c06098:	0cf03085 	jal	0xc3c0c214
c3c0609c:	00000000 	nop
c3c060a0:	3c0ec3c1 	lui	t6,0xc3c1
c3c060a4:	3c0dc3c1 	lui	t5,0xc3c1
c3c060a8:	00408021 	move	s0,v0
c3c060ac:	25c5c8e8 	addiu	a1,t6,-14104
c3c060b0:	25a4d244 	addiu	a0,t5,-11708
c3c060b4:	1000ffda 	b	0xc3c06020
c3c060b8:	2406009e 	li	a2,158
c3c060bc:	0cf03085 	jal	0xc3c0c214
c3c060c0:	00000000 	nop
c3c060c4:	3c05c3c1 	lui	a1,0xc3c1
c3c060c8:	3c04c3c1 	lui	a0,0xc3c1
c3c060cc:	24a5c8e8 	addiu	a1,a1,-14104
c3c060d0:	24060069 	li	a2,105
c3c060d4:	00408021 	move	s0,v0
c3c060d8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c060dc:	2484d280 	addiu	a0,a0,-11648
c3c060e0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c060e4:	02002021 	move	a0,s0
c3c060e8:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c060ec:	00000000 	nop
c3c060f0:	2403004e 	li	v1,78
c3c060f4:	2404ffff 	li	a0,-1
c3c060f8:	1000ffbb 	b	0xc3c05fe8
c3c060fc:	ac430000 	sw	v1,0(v0)

c3c06100 <sem_wait>:
c3c06100:	27bdffe0 	addiu	sp,sp,-32
c3c06104:	afb00018 	sw	s0,24(sp)
c3c06108:	afbf001c 	sw	ra,28(sp)
c3c0610c:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c06110:	00808021 	move	s0,a0
c3c06114:	00102827 	nor	a1,zero,s0
c3c06118:	2ca40001 	sltiu	a0,a1,1
c3c0611c:	2e030001 	sltiu	v1,s0,1
c3c06120:	00831025 	or	v0,a0,v1
c3c06124:	14400006 	bnez	v0,0xc3c06140
c3c06128:	3c06c3c1 	lui	a2,0xc3c1
c3c0612c:	8e070000 	lw	a3,0(s0)
c3c06130:	24c5d70c 	addiu	a1,a2,-10484
c3c06134:	00e02021 	move	a0,a3
c3c06138:	14e00017 	bnez	a3,0xc3c06198
c3c0613c:	24060003 	li	a2,3
c3c06140:	0cf03085 	jal	0xc3c0c214
c3c06144:	00000000 	nop
c3c06148:	3c0ac3c1 	lui	t2,0xc3c1
c3c0614c:	3c09c3c1 	lui	t1,0xc3c1
c3c06150:	2524d1fc 	addiu	a0,t1,-11780
c3c06154:	2545c8f4 	addiu	a1,t2,-14092
c3c06158:	24060077 	li	a2,119
c3c0615c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c06160:	00408021 	move	s0,v0
c3c06164:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c06168:	02002021 	move	a0,s0
c3c0616c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c06170:	00000000 	nop
c3c06174:	24080016 	li	t0,22
c3c06178:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0617c:	ac480000 	sw	t0,0(v0)
c3c06180:	2403ffff 	li	v1,-1
c3c06184:	8fbf001c 	lw	ra,28(sp)
c3c06188:	8fb00018 	lw	s0,24(sp)
c3c0618c:	00601021 	move	v0,v1
c3c06190:	03e00008 	jr	ra
c3c06194:	27bd0020 	addiu	sp,sp,32
c3c06198:	0cf02e95 	jal	0xc3c0ba54
c3c0619c:	00000000 	nop
c3c061a0:	1440ffe7 	bnez	v0,0xc3c06140
c3c061a4:	00000000 	nop
c3c061a8:	8e0c0000 	lw	t4,0(s0)
c3c061ac:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c061b0:	8d900030 	lw	s0,48(t4)
c3c061b4:	02002021 	move	a0,s0
c3c061b8:	00002821 	move	a1,zero
c3c061bc:	0cf03034 	jal	0xc3c0c0d0 <stub_OSSemPend>
c3c061c0:	27a60010 	addiu	a2,sp,16
c3c061c4:	93ab0010 	lbu	t3,16(sp)
c3c061c8:	1160ffee 	beqz	t3,0xc3c06184
c3c061cc:	00001821 	move	v1,zero
c3c061d0:	0cf03085 	jal	0xc3c0c214
c3c061d4:	00000000 	nop
c3c061d8:	3c0fc3c1 	lui	t7,0xc3c1
c3c061dc:	3c0ec3c1 	lui	t6,0xc3c1
c3c061e0:	93a70010 	lbu	a3,16(sp)
c3c061e4:	25c4d734 	addiu	a0,t6,-10444
c3c061e8:	25e5c8f4 	addiu	a1,t7,-14092
c3c061ec:	2406008d 	li	a2,141
c3c061f0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c061f4:	00408021 	move	s0,v0
c3c061f8:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c061fc:	02002021 	move	a0,s0
c3c06200:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c06204:	00000000 	nop
c3c06208:	240d0004 	li	t5,4
c3c0620c:	1000ffdc 	b	0xc3c06180
c3c06210:	ac4d0000 	sw	t5,0(v0)

c3c06214 <clock_gettime>:
c3c06214:	27bdffe8 	addiu	sp,sp,-24
c3c06218:	24020001 	li	v0,1
c3c0621c:	afbf0014 	sw	ra,20(sp)
c3c06220:	afb00010 	sw	s0,16(sp)
c3c06224:	1482000d 	bne	a0,v0,0xc3c0625c
c3c06228:	00a01821 	move	v1,a1
c3c0622c:	00a02021 	move	a0,a1
c3c06230:	24060008 	li	a2,8
c3c06234:	1060001a 	beqz	v1,0xc3c062a0
c3c06238:	00002821 	move	a1,zero
c3c0623c:	0cf02fc8 	jal	0xc3c0bf20
c3c06240:	00000000 	nop
c3c06244:	00002021 	move	a0,zero
c3c06248:	8fbf0014 	lw	ra,20(sp)
c3c0624c:	8fb00010 	lw	s0,16(sp)
c3c06250:	00801021 	move	v0,a0
c3c06254:	03e00008 	jr	ra
c3c06258:	27bd0018 	addiu	sp,sp,24
c3c0625c:	0cf03085 	jal	0xc3c0c214
c3c06260:	00000000 	nop
c3c06264:	3c05c3c1 	lui	a1,0xc3c1
c3c06268:	3c04c3c1 	lui	a0,0xc3c1
c3c0626c:	24a5c900 	addiu	a1,a1,-14080
c3c06270:	2406005a 	li	a2,90
c3c06274:	00408021 	move	s0,v0
c3c06278:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0627c:	2484d1fc 	addiu	a0,a0,-11780
c3c06280:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c06284:	02002021 	move	a0,s0
c3c06288:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0628c:	00000000 	nop
c3c06290:	24030016 	li	v1,22
c3c06294:	2404ffff 	li	a0,-1
c3c06298:	1000ffeb 	b	0xc3c06248
c3c0629c:	ac430000 	sw	v1,0(v0)
c3c062a0:	0cf03085 	jal	0xc3c0c214
c3c062a4:	00000000 	nop
c3c062a8:	3c03c3c1 	lui	v1,0xc3c1
c3c062ac:	3c06c3c1 	lui	a2,0xc3c1
c3c062b0:	2464d1fc 	addiu	a0,v1,-11780
c3c062b4:	24c5c900 	addiu	a1,a2,-14080
c3c062b8:	00408021 	move	s0,v0
c3c062bc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c062c0:	24060061 	li	a2,97
c3c062c4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c062c8:	02002021 	move	a0,s0
c3c062cc:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c062d0:	00000000 	nop
c3c062d4:	2403000e 	li	v1,14
c3c062d8:	2404ffff 	li	a0,-1
c3c062dc:	1000ffda 	b	0xc3c06248
c3c062e0:	ac430000 	sw	v1,0(v0)

c3c062e4 <libc_sys_api_86>:
c3c062e4:	27bdffe8 	addiu	sp,sp,-24
c3c062e8:	afbf0010 	sw	ra,16(sp)
c3c062ec:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c062f0:	00000000 	nop
c3c062f4:	24030059 	li	v1,89
c3c062f8:	8fbf0010 	lw	ra,16(sp)
c3c062fc:	ac430000 	sw	v1,0(v0)
c3c06300:	27bd0018 	addiu	sp,sp,24
c3c06304:	03e00008 	jr	ra
c3c06308:	2402ffff 	li	v0,-1
c3c0630c:	8c8f0004 	lw	t7,4(a0)
c3c06310:	3c031062 	lui	v1,0x1062
c3c06314:	34624dd3 	ori	v0,v1,0x4dd3
c3c06318:	8ca60004 	lw	a2,4(a1)
c3c0631c:	01e20018 	mult	t7,v0
c3c06320:	8c8b0000 	lw	t3,0(a0)
c3c06324:	0000c810 	mfhi	t9
c3c06328:	8caa0000 	lw	t2,0(a1)
c3c0632c:	00c20018 	mult	a2,v0
c3c06330:	240403e8 	li	a0,1000
c3c06334:	0000c010 	mfhi	t8
c3c06338:	71644002 	mul	t0,t3,a0
c3c0633c:	71442802 	mul	a1,t2,a0
c3c06340:	00064fc3 	sra	t1,a2,0x1f
c3c06344:	00196183 	sra	t4,t9,0x6
c3c06348:	00187183 	sra	t6,t8,0x6
c3c0634c:	000f6fc3 	sra	t5,t7,0x1f
c3c06350:	01c91823 	subu	v1,t6,t1
c3c06354:	018d3823 	subu	a3,t4,t5
c3c06358:	01071021 	addu	v0,t0,a3
c3c0635c:	00a33021 	addu	a2,a1,v1
c3c06360:	03e00008 	jr	ra
c3c06364:	00c21023 	subu	v0,a2,v0

c3c06368 <nanosleep>:
c3c06368:	27bdffc8 	addiu	sp,sp,-56
c3c0636c:	afb3002c 	sw	s3,44(sp)
c3c06370:	afb00020 	sw	s0,32(sp)
c3c06374:	afbf0030 	sw	ra,48(sp)
c3c06378:	afb20028 	sw	s2,40(sp)
c3c0637c:	afb10024 	sw	s1,36(sp)
c3c06380:	00a09821 	move	s3,a1
c3c06384:	10800039 	beqz	a0,0xc3c0646c
c3c06388:	00008021 	move	s0,zero
c3c0638c:	8c8e0004 	lw	t6,4(a0)
c3c06390:	3c0f431b 	lui	t7,0x431b
c3c06394:	35edde83 	ori	t5,t7,0xde83
c3c06398:	01cd0019 	multu	t6,t5
c3c0639c:	8c8b0000 	lw	t3,0(a0)
c3c063a0:	240a03e8 	li	t2,1000
c3c063a4:	00006010 	mfhi	t4
c3c063a8:	716a4802 	mul	t1,t3,t2
c3c063ac:	000c4482 	srl	t0,t4,0x12
c3c063b0:	01283021 	addu	a2,t1,t0
c3c063b4:	2cc70005 	sltiu	a3,a2,5
c3c063b8:	24120005 	li	s2,5
c3c063bc:	00c7900a 	movz	s2,a2,a3
c3c063c0:	0cf03073 	jal	0xc3c0c1cc <stub_0001_0070>
c3c063c4:	27a40010 	addiu	a0,sp,16
c3c063c8:	2e420280 	sltiu	v0,s2,640
c3c063cc:	1440000c 	bnez	v0,0xc3c06400
c3c063d0:	27b10018 	addiu	s1,sp,24
c3c063d4:	0cf03013 	jal	0xc3c0c04c <stub_OSTimeDly>
c3c063d8:	24040020 	li	a0,32
c3c063dc:	0cf03073 	jal	0xc3c0c1cc <stub_0001_0070>
c3c063e0:	02202021 	move	a0,s1
c3c063e4:	27a40010 	addiu	a0,sp,16
c3c063e8:	0cf018c3 	jal	0xc3c0630c
c3c063ec:	02202821 	move	a1,s1
c3c063f0:	24590280 	addiu	t9,v0,640
c3c063f4:	0259c02b 	sltu	t8,s2,t9
c3c063f8:	1300fff6 	beqz	t8,0xc3c063d4
c3c063fc:	00408021 	move	s0,v0
c3c06400:	261f0005 	addiu	ra,s0,5
c3c06404:	025f882b 	sltu	s1,s2,ra
c3c06408:	1620000c 	bnez	s1,0xc3c0643c
c3c0640c:	27b00018 	addiu	s0,sp,24
c3c06410:	0cf03013 	jal	0xc3c0c04c <stub_OSTimeDly>
c3c06414:	24040001 	li	a0,1
c3c06418:	0cf03073 	jal	0xc3c0c1cc <stub_0001_0070>
c3c0641c:	02002021 	move	a0,s0
c3c06420:	27a40010 	addiu	a0,sp,16
c3c06424:	0cf018c3 	jal	0xc3c0630c
c3c06428:	02002821 	move	a1,s0
c3c0642c:	24440005 	addiu	a0,v0,5
c3c06430:	0244182b 	sltu	v1,s2,a0
c3c06434:	1060fff6 	beqz	v1,0xc3c06410
c3c06438:	00000000 	nop
c3c0643c:	12600003 	beqz	s3,0xc3c0644c
c3c06440:	00002021 	move	a0,zero
c3c06444:	ae600004 	sw	zero,4(s3)
c3c06448:	ae600000 	sw	zero,0(s3)
c3c0644c:	8fbf0030 	lw	ra,48(sp)
c3c06450:	8fb3002c 	lw	s3,44(sp)
c3c06454:	8fb20028 	lw	s2,40(sp)
c3c06458:	8fb10024 	lw	s1,36(sp)
c3c0645c:	8fb00020 	lw	s0,32(sp)
c3c06460:	00801021 	move	v0,a0
c3c06464:	03e00008 	jr	ra
c3c06468:	27bd0038 	addiu	sp,sp,56
c3c0646c:	0cf03085 	jal	0xc3c0c214
c3c06470:	00000000 	nop
c3c06474:	3c05c3c1 	lui	a1,0xc3c1
c3c06478:	3c04c3c1 	lui	a0,0xc3c1
c3c0647c:	24a5c910 	addiu	a1,a1,-14064
c3c06480:	24060068 	li	a2,104
c3c06484:	00408021 	move	s0,v0
c3c06488:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0648c:	2484d1fc 	addiu	a0,a0,-11780
c3c06490:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c06494:	02002021 	move	a0,s0
c3c06498:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0649c:	00000000 	nop
c3c064a0:	2403000e 	li	v1,14
c3c064a4:	2404ffff 	li	a0,-1
c3c064a8:	1000ffe8 	b	0xc3c0644c
c3c064ac:	ac430000 	sw	v1,0(v0)

c3c064b0 <sleep>:
c3c064b0:	27bdffe0 	addiu	sp,sp,-32
c3c064b4:	afa40010 	sw	a0,16(sp)
c3c064b8:	00002821 	move	a1,zero
c3c064bc:	27a40010 	addiu	a0,sp,16
c3c064c0:	afbf0018 	sw	ra,24(sp)
c3c064c4:	0cf018da 	jal	0xc3c06368 <nanosleep>
c3c064c8:	afa00014 	sw	zero,20(sp)
c3c064cc:	8fbf0018 	lw	ra,24(sp)
c3c064d0:	00001021 	move	v0,zero
c3c064d4:	03e00008 	jr	ra
c3c064d8:	27bd0020 	addiu	sp,sp,32

c3c064dc <usleep>:
c3c064dc:	3c0c431b 	lui	t4,0x431b
c3c064e0:	358bde83 	ori	t3,t4,0xde83
c3c064e4:	008b0019 	multu	a0,t3
c3c064e8:	3c09000f 	lui	t1,0xf
c3c064ec:	00005010 	mfhi	t2
c3c064f0:	35284240 	ori	t0,t1,0x4240
c3c064f4:	000a1c82 	srl	v1,t2,0x12
c3c064f8:	70683802 	mul	a3,v1,t0
c3c064fc:	27bdffe0 	addiu	sp,sp,-32
c3c06500:	00871023 	subu	v0,a0,a3
c3c06504:	240403e8 	li	a0,1000
c3c06508:	70443002 	mul	a2,v0,a0
c3c0650c:	00002821 	move	a1,zero
c3c06510:	27a40010 	addiu	a0,sp,16
c3c06514:	afbf0018 	sw	ra,24(sp)
c3c06518:	afa60014 	sw	a2,20(sp)
c3c0651c:	0cf018da 	jal	0xc3c06368 <nanosleep>
c3c06520:	afa30010 	sw	v1,16(sp)
c3c06524:	8fbf0018 	lw	ra,24(sp)
c3c06528:	00001021 	move	v0,zero
c3c0652c:	03e00008 	jr	ra
c3c06530:	27bd0020 	addiu	sp,sp,32
c3c06534:	27bdffe0 	addiu	sp,sp,-32
c3c06538:	afb10014 	sw	s1,20(sp)
c3c0653c:	afb00010 	sw	s0,16(sp)
c3c06540:	afbf0018 	sw	ra,24(sp)
c3c06544:	3c10c3c1 	lui	s0,0xc3c1
c3c06548:	8e05e10c 	lw	a1,-7924(s0)
c3c0654c:	10a0000a 	beqz	a1,0xc3c06578
c3c06550:	00808821 	move	s1,a0
c3c06554:	80830000 	lb	v1,0(a0)
c3c06558:	24020023 	li	v0,35
c3c0655c:	10620007 	beq	v1,v0,0xc3c0657c
c3c06560:	3c04c3c1 	lui	a0,0xc3c1
c3c06564:	8ca40004 	lw	a0,4(a1)
c3c06568:	0cf02ebe 	jal	0xc3c0baf8
c3c0656c:	02202821 	move	a1,s1
c3c06570:	1040001a 	beqz	v0,0xc3c065dc
c3c06574:	8e02e10c 	lw	v0,-7924(s0)
c3c06578:	3c04c3c1 	lui	a0,0xc3c1
c3c0657c:	10000006 	b	0xc3c06598
c3c06580:	8c90e110 	lw	s0,-7920(a0)
c3c06584:	0cf02ebe 	jal	0xc3c0baf8
c3c06588:	02202821 	move	a1,s1
c3c0658c:	1040000e 	beqz	v0,0xc3c065c8
c3c06590:	02001021 	move	v0,s0
c3c06594:	8e100000 	lw	s0,0(s0)
c3c06598:	5600fffa 	bnezl	s0,0xc3c06584
c3c0659c:	8e040004 	lw	a0,4(s0)
c3c065a0:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c065a4:	00000000 	nop
c3c065a8:	24050002 	li	a1,2
c3c065ac:	8fbf0018 	lw	ra,24(sp)
c3c065b0:	8fb10014 	lw	s1,20(sp)
c3c065b4:	8fb00010 	lw	s0,16(sp)
c3c065b8:	ac450000 	sw	a1,0(v0)
c3c065bc:	27bd0020 	addiu	sp,sp,32
c3c065c0:	03e00008 	jr	ra
c3c065c4:	00001021 	move	v0,zero
c3c065c8:	8fbf0018 	lw	ra,24(sp)
c3c065cc:	8fb10014 	lw	s1,20(sp)
c3c065d0:	8fb00010 	lw	s0,16(sp)
c3c065d4:	03e00008 	jr	ra
c3c065d8:	27bd0020 	addiu	sp,sp,32
c3c065dc:	8fbf0018 	lw	ra,24(sp)
c3c065e0:	8fb10014 	lw	s1,20(sp)
c3c065e4:	8fb00010 	lw	s0,16(sp)
c3c065e8:	03e00008 	jr	ra
c3c065ec:	27bd0020 	addiu	sp,sp,32
c3c065f0:	27bdffd8 	addiu	sp,sp,-40
c3c065f4:	afb20018 	sw	s2,24(sp)
c3c065f8:	afb00010 	sw	s0,16(sp)
c3c065fc:	afbf0020 	sw	ra,32(sp)
c3c06600:	afb3001c 	sw	s3,28(sp)
c3c06604:	afb10014 	sw	s1,20(sp)
c3c06608:	80830000 	lb	v1,0(a0)
c3c0660c:	24020023 	li	v0,35
c3c06610:	00808021 	move	s0,a0
c3c06614:	10620042 	beq	v1,v0,0xc3c06720
c3c06618:	00a09021 	move	s2,a1
c3c0661c:	0cf0194d 	jal	0xc3c06534
c3c06620:	00000000 	nop
c3c06624:	10400009 	beqz	v0,0xc3c0664c
c3c06628:	00402021 	move	a0,v0
c3c0662c:	8fbf0020 	lw	ra,32(sp)
c3c06630:	8fb3001c 	lw	s3,28(sp)
c3c06634:	8fb20018 	lw	s2,24(sp)
c3c06638:	8fb10014 	lw	s1,20(sp)
c3c0663c:	8fb00010 	lw	s0,16(sp)
c3c06640:	00801021 	move	v0,a0
c3c06644:	03e00008 	jr	ra
c3c06648:	27bd0028 	addiu	sp,sp,40
c3c0664c:	0cf00988 	jal	0xc3c02620
c3c06650:	24040068 	li	a0,104
c3c06654:	10400043 	beqz	v0,0xc3c06764
c3c06658:	00408821 	move	s1,v0
c3c0665c:	00002821 	move	a1,zero
c3c06660:	24060068 	li	a2,104
c3c06664:	0cf02fc8 	jal	0xc3c0bf20
c3c06668:	00402021 	move	a0,v0
c3c0666c:	0cf02f13 	jal	0xc3c0bc4c
c3c06670:	02002021 	move	a0,s0
c3c06674:	24530001 	addiu	s3,v0,1
c3c06678:	0cf00988 	jal	0xc3c02620
c3c0667c:	02602021 	move	a0,s3
c3c06680:	ae220004 	sw	v0,4(s1)
c3c06684:	0cf00988 	jal	0xc3c02620
c3c06688:	02402021 	move	a0,s2
c3c0668c:	8e240004 	lw	a0,4(s1)
c3c06690:	ae320064 	sw	s2,100(s1)
c3c06694:	10800003 	beqz	a0,0xc3c066a4
c3c06698:	ae220060 	sw	v0,96(s1)
c3c0669c:	14400026 	bnez	v0,0xc3c06738
c3c066a0:	02002821 	move	a1,s0
c3c066a4:	0cf00999 	jal	0xc3c02664
c3c066a8:	00000000 	nop
c3c066ac:	0cf00999 	jal	0xc3c02664
c3c066b0:	8e240060 	lw	a0,96(s1)
c3c066b4:	0cf00999 	jal	0xc3c02664
c3c066b8:	02202021 	move	a0,s1
c3c066bc:	0cf03085 	jal	0xc3c0c214
c3c066c0:	00000000 	nop
c3c066c4:	3c06c3c1 	lui	a2,0xc3c1
c3c066c8:	3c07c3c1 	lui	a3,0xc3c1
c3c066cc:	24c4d264 	addiu	a0,a2,-11676
c3c066d0:	00408021 	move	s0,v0
c3c066d4:	24e5c91c 	addiu	a1,a3,-14052
c3c066d8:	24060071 	li	a2,113
c3c066dc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c066e0:	00000000 	nop
c3c066e4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c066e8:	02002021 	move	a0,s0
c3c066ec:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c066f0:	00000000 	nop
c3c066f4:	2403000c 	li	v1,12
c3c066f8:	00002021 	move	a0,zero
c3c066fc:	ac430000 	sw	v1,0(v0)
c3c06700:	8fbf0020 	lw	ra,32(sp)
c3c06704:	8fb3001c 	lw	s3,28(sp)
c3c06708:	8fb20018 	lw	s2,24(sp)
c3c0670c:	8fb10014 	lw	s1,20(sp)
c3c06710:	8fb00010 	lw	s0,16(sp)
c3c06714:	00801021 	move	v0,a0
c3c06718:	03e00008 	jr	ra
c3c0671c:	27bd0028 	addiu	sp,sp,40
c3c06720:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c06724:	00000000 	nop
c3c06728:	24030016 	li	v1,22
c3c0672c:	00002021 	move	a0,zero
c3c06730:	1000fff3 	b	0xc3c06700
c3c06734:	ac430000 	sw	v1,0(v0)
c3c06738:	0cf02ef9 	jal	0xc3c0bbe4
c3c0673c:	02603021 	move	a2,s3
c3c06740:	3c03c3c1 	lui	v1,0xc3c1
c3c06744:	8c62e110 	lw	v0,-7920(v1)
c3c06748:	54400001 	bnezl	v0,0xc3c06750
c3c0674c:	ae220000 	sw	v0,0(s1)
c3c06750:	3c08c3c1 	lui	t0,0xc3c1
c3c06754:	02202021 	move	a0,s1
c3c06758:	ac71e110 	sw	s1,-7920(v1)
c3c0675c:	1000ffb3 	b	0xc3c0662c
c3c06760:	ad11e10c 	sw	s1,-7924(t0)
c3c06764:	0cf03085 	jal	0xc3c0c214
c3c06768:	00000000 	nop
c3c0676c:	3c05c3c1 	lui	a1,0xc3c1
c3c06770:	3c04c3c1 	lui	a0,0xc3c1
c3c06774:	00408021 	move	s0,v0
c3c06778:	24a5c91c 	addiu	a1,a1,-14052
c3c0677c:	2484d264 	addiu	a0,a0,-11676
c3c06780:	1000ffd6 	b	0xc3c066dc
c3c06784:	24060060 	li	a2,96
c3c06788:	27bdffe8 	addiu	sp,sp,-24
c3c0678c:	afb00010 	sw	s0,16(sp)
c3c06790:	afbf0014 	sw	ra,20(sp)
c3c06794:	3c05c3c1 	lui	a1,0xc3c1
c3c06798:	8ca2e10c 	lw	v0,-7924(a1)
c3c0679c:	10440012 	beq	v0,a0,0xc3c067e8
c3c067a0:	00808021 	move	s0,a0
c3c067a4:	0cf00999 	jal	0xc3c02664
c3c067a8:	8e040004 	lw	a0,4(s0)
c3c067ac:	8e050060 	lw	a1,96(s0)
c3c067b0:	14a00006 	bnez	a1,0xc3c067cc
c3c067b4:	00a02021 	move	a0,a1
c3c067b8:	02002021 	move	a0,s0
c3c067bc:	8fbf0014 	lw	ra,20(sp)
c3c067c0:	8fb00010 	lw	s0,16(sp)
c3c067c4:	08f00999 	j	0xc3c02664
c3c067c8:	27bd0018 	addiu	sp,sp,24
c3c067cc:	0cf00999 	jal	0xc3c02664
c3c067d0:	00000000 	nop
c3c067d4:	02002021 	move	a0,s0
c3c067d8:	8fbf0014 	lw	ra,20(sp)
c3c067dc:	8fb00010 	lw	s0,16(sp)
c3c067e0:	08f00999 	j	0xc3c02664
c3c067e4:	27bd0018 	addiu	sp,sp,24
c3c067e8:	3c04c3c1 	lui	a0,0xc3c1
c3c067ec:	8c83e110 	lw	v1,-7920(a0)
c3c067f0:	1000ffec 	b	0xc3c067a4
c3c067f4:	aca3e10c 	sw	v1,-7924(a1)
c3c067f8:	27bdffe8 	addiu	sp,sp,-24
c3c067fc:	afbf0010 	sw	ra,16(sp)
c3c06800:	10800021 	beqz	a0,0xc3c06888
c3c06804:	00802821 	move	a1,a0
c3c06808:	3c03c3c1 	lui	v1,0xc3c1
c3c0680c:	8c62e110 	lw	v0,-7920(v1)
c3c06810:	50440019 	beql	v0,a0,0xc3c06878
c3c06814:	8c820000 	lw	v0,0(a0)
c3c06818:	10000004 	b	0xc3c0682c
c3c0681c:	00401821 	move	v1,v0
c3c06820:	5085000e 	beql	a0,a1,0xc3c0685c
c3c06824:	8c850000 	lw	a1,0(a0)
c3c06828:	00801821 	move	v1,a0
c3c0682c:	8c640000 	lw	a0,0(v1)
c3c06830:	1480fffb 	bnez	a0,0xc3c06820
c3c06834:	00000000 	nop
c3c06838:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0683c:	00000000 	nop
c3c06840:	24060002 	li	a2,2
c3c06844:	2404ffff 	li	a0,-1
c3c06848:	8fbf0010 	lw	ra,16(sp)
c3c0684c:	ac460000 	sw	a2,0(v0)
c3c06850:	27bd0018 	addiu	sp,sp,24
c3c06854:	03e00008 	jr	ra
c3c06858:	00801021 	move	v0,a0
c3c0685c:	0cf019e2 	jal	0xc3c06788
c3c06860:	ac650000 	sw	a1,0(v1)
c3c06864:	00002021 	move	a0,zero
c3c06868:	8fbf0010 	lw	ra,16(sp)
c3c0686c:	00801021 	move	v0,a0
c3c06870:	03e00008 	jr	ra
c3c06874:	27bd0018 	addiu	sp,sp,24
c3c06878:	0cf019e2 	jal	0xc3c06788
c3c0687c:	ac62e110 	sw	v0,-7920(v1)
c3c06880:	1000fff9 	b	0xc3c06868
c3c06884:	00002021 	move	a0,zero
c3c06888:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0688c:	00000000 	nop
c3c06890:	2404ffff 	li	a0,-1
c3c06894:	24030016 	li	v1,22
c3c06898:	8fbf0010 	lw	ra,16(sp)
c3c0689c:	ac430000 	sw	v1,0(v0)
c3c068a0:	27bd0018 	addiu	sp,sp,24
c3c068a4:	03e00008 	jr	ra
c3c068a8:	00801021 	move	v0,a0
c3c068ac:	27bdffe8 	addiu	sp,sp,-24
c3c068b0:	afb00010 	sw	s0,16(sp)
c3c068b4:	3c10c3c1 	lui	s0,0xc3c1
c3c068b8:	8e02e110 	lw	v0,-7920(s0)
c3c068bc:	10400008 	beqz	v0,0xc3c068e0
c3c068c0:	afbf0014 	sw	ra,20(sp)
c3c068c4:	8e04e110 	lw	a0,-7920(s0)
c3c068c8:	8c830000 	lw	v1,0(a0)
c3c068cc:	0cf019e2 	jal	0xc3c06788
c3c068d0:	ae03e110 	sw	v1,-7920(s0)
c3c068d4:	8e02e110 	lw	v0,-7920(s0)
c3c068d8:	1440fffb 	bnez	v0,0xc3c068c8
c3c068dc:	8e04e110 	lw	a0,-7920(s0)
c3c068e0:	8fbf0014 	lw	ra,20(sp)
c3c068e4:	8fb00010 	lw	s0,16(sp)
c3c068e8:	03e00008 	jr	ra
c3c068ec:	27bd0018 	addiu	sp,sp,24
c3c068f0:	27bdffe8 	addiu	sp,sp,-24
c3c068f4:	10800024 	beqz	a0,0xc3c06988
c3c068f8:	afbf0010 	sw	ra,16(sp)
c3c068fc:	3c02c3c1 	lui	v0,0xc3c1
c3c06900:	8c43e10c 	lw	v1,-7924(v0)
c3c06904:	10640018 	beq	v1,a0,0xc3c06968
c3c06908:	3c05c3c1 	lui	a1,0xc3c1
c3c0690c:	10000004 	b	0xc3c06920
c3c06910:	8ca2e110 	lw	v0,-7920(a1)
c3c06914:	5044000d 	beql	v0,a0,0xc3c0694c
c3c06918:	8c860004 	lw	a2,4(a0)
c3c0691c:	8c420000 	lw	v0,0(v0)
c3c06920:	1440fffc 	bnez	v0,0xc3c06914
c3c06924:	00000000 	nop
c3c06928:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0692c:	00000000 	nop
c3c06930:	24030002 	li	v1,2
c3c06934:	2404ffff 	li	a0,-1
c3c06938:	ac430000 	sw	v1,0(v0)
c3c0693c:	8fbf0010 	lw	ra,16(sp)
c3c06940:	00801021 	move	v0,a0
c3c06944:	03e00008 	jr	ra
c3c06948:	27bd0018 	addiu	sp,sp,24
c3c0694c:	8fbf0010 	lw	ra,16(sp)
c3c06950:	00002021 	move	a0,zero
c3c06954:	24070023 	li	a3,35
c3c06958:	00801021 	move	v0,a0
c3c0695c:	27bd0018 	addiu	sp,sp,24
c3c06960:	03e00008 	jr	ra
c3c06964:	a0c70000 	sb	a3,0(a2)
c3c06968:	8c880004 	lw	t0,4(a0)
c3c0696c:	24040023 	li	a0,35
c3c06970:	a1040000 	sb	a0,0(t0)
c3c06974:	8fbf0010 	lw	ra,16(sp)
c3c06978:	00002021 	move	a0,zero
c3c0697c:	00801021 	move	v0,a0
c3c06980:	03e00008 	jr	ra
c3c06984:	27bd0018 	addiu	sp,sp,24
c3c06988:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0698c:	00000000 	nop
c3c06990:	24030016 	li	v1,22
c3c06994:	2404ffff 	li	a0,-1
c3c06998:	1000ffe8 	b	0xc3c0693c
c3c0699c:	ac430000 	sw	v1,0(v0)
c3c069a0:	27bdffe0 	addiu	sp,sp,-32
c3c069a4:	afb10014 	sw	s1,20(sp)
c3c069a8:	afb00010 	sw	s0,16(sp)
c3c069ac:	00a08821 	move	s1,a1
c3c069b0:	afbf0018 	sw	ra,24(sp)
c3c069b4:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c069b8:	00808021 	move	s0,a0
c3c069bc:	ae020008 	sw	v0,8(s0)
c3c069c0:	ae11000c 	sw	s1,12(s0)
c3c069c4:	00002021 	move	a0,zero
c3c069c8:	8e020010 	lw	v0,16(s0)
c3c069cc:	24840001 	addiu	a0,a0,1
c3c069d0:	10400008 	beqz	v0,0xc3c069f4
c3c069d4:	2883000a 	slti	v1,a0,10
c3c069d8:	1460fffb 	bnez	v1,0xc3c069c8
c3c069dc:	26100008 	addiu	s0,s0,8
c3c069e0:	8fbf0018 	lw	ra,24(sp)
c3c069e4:	8fb10014 	lw	s1,20(sp)
c3c069e8:	8fb00010 	lw	s0,16(sp)
c3c069ec:	03e00008 	jr	ra
c3c069f0:	27bd0020 	addiu	sp,sp,32
c3c069f4:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c069f8:	00000000 	nop
c3c069fc:	24030001 	li	v1,1
c3c06a00:	ae030014 	sw	v1,20(s0)
c3c06a04:	ae020010 	sw	v0,16(s0)
c3c06a08:	8fbf0018 	lw	ra,24(sp)
c3c06a0c:	8fb10014 	lw	s1,20(sp)
c3c06a10:	8fb00010 	lw	s0,16(sp)
c3c06a14:	03e00008 	jr	ra
c3c06a18:	27bd0020 	addiu	sp,sp,32
c3c06a1c:	27bdffe0 	addiu	sp,sp,-32
c3c06a20:	afb10014 	sw	s1,20(sp)
c3c06a24:	afb00010 	sw	s0,16(sp)
c3c06a28:	00808821 	move	s1,a0
c3c06a2c:	afbf0018 	sw	ra,24(sp)
c3c06a30:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c06a34:	00a08021 	move	s0,a1
c3c06a38:	00403021 	move	a2,v0
c3c06a3c:	8e22000c 	lw	v0,12(s1)
c3c06a40:	10500006 	beq	v0,s0,0xc3c06a5c
c3c06a44:	02202021 	move	a0,s1
c3c06a48:	8fbf0018 	lw	ra,24(sp)
c3c06a4c:	8fb10014 	lw	s1,20(sp)
c3c06a50:	8fb00010 	lw	s0,16(sp)
c3c06a54:	03e00008 	jr	ra
c3c06a58:	27bd0020 	addiu	sp,sp,32
c3c06a5c:	10000003 	b	0xc3c06a6c
c3c06a60:	00002821 	move	a1,zero
c3c06a64:	1060fff8 	beqz	v1,0xc3c06a48
c3c06a68:	24840008 	addiu	a0,a0,8
c3c06a6c:	8c870010 	lw	a3,16(a0)
c3c06a70:	24a50001 	addiu	a1,a1,1
c3c06a74:	14e6fffb 	bne	a3,a2,0xc3c06a64
c3c06a78:	28a3000a 	slti	v1,a1,10
c3c06a7c:	1000fff2 	b	0xc3c06a48
c3c06a80:	ac800010 	sw	zero,16(a0)
c3c06a84:	27bdffe8 	addiu	sp,sp,-24
c3c06a88:	afb00010 	sw	s0,16(sp)
c3c06a8c:	afbf0014 	sw	ra,20(sp)
c3c06a90:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c06a94:	00808021 	move	s0,a0
c3c06a98:	00403021 	move	a2,v0
c3c06a9c:	00002821 	move	a1,zero
c3c06aa0:	02001821 	move	v1,s0
c3c06aa4:	8c620010 	lw	v0,16(v1)
c3c06aa8:	24a50001 	addiu	a1,a1,1
c3c06aac:	1046000d 	beq	v0,a2,0xc3c06ae4
c3c06ab0:	28a4000a 	slti	a0,a1,10
c3c06ab4:	1480fffb 	bnez	a0,0xc3c06aa4
c3c06ab8:	24630008 	addiu	v1,v1,8
c3c06abc:	8e060010 	lw	a2,16(s0)
c3c06ac0:	24840001 	addiu	a0,a0,1
c3c06ac4:	10c0000e 	beqz	a2,0xc3c06b00
c3c06ac8:	2883000a 	slti	v1,a0,10
c3c06acc:	1460fffb 	bnez	v1,0xc3c06abc
c3c06ad0:	26100008 	addiu	s0,s0,8
c3c06ad4:	8fbf0014 	lw	ra,20(sp)
c3c06ad8:	8fb00010 	lw	s0,16(sp)
c3c06adc:	03e00008 	jr	ra
c3c06ae0:	27bd0018 	addiu	sp,sp,24
c3c06ae4:	8c650014 	lw	a1,20(v1)
c3c06ae8:	8fbf0014 	lw	ra,20(sp)
c3c06aec:	8fb00010 	lw	s0,16(sp)
c3c06af0:	24a40001 	addiu	a0,a1,1
c3c06af4:	27bd0018 	addiu	sp,sp,24
c3c06af8:	03e00008 	jr	ra
c3c06afc:	ac640014 	sw	a0,20(v1)
c3c06b00:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c06b04:	00000000 	nop
c3c06b08:	24030001 	li	v1,1
c3c06b0c:	ae030014 	sw	v1,20(s0)
c3c06b10:	ae020010 	sw	v0,16(s0)
c3c06b14:	8fbf0014 	lw	ra,20(sp)
c3c06b18:	8fb00010 	lw	s0,16(sp)
c3c06b1c:	03e00008 	jr	ra
c3c06b20:	27bd0018 	addiu	sp,sp,24
c3c06b24:	27bdffe8 	addiu	sp,sp,-24
c3c06b28:	afb00010 	sw	s0,16(sp)
c3c06b2c:	afbf0014 	sw	ra,20(sp)
c3c06b30:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c06b34:	00808021 	move	s0,a0
c3c06b38:	00402821 	move	a1,v0
c3c06b3c:	00002021 	move	a0,zero
c3c06b40:	8e020010 	lw	v0,16(s0)
c3c06b44:	24840001 	addiu	a0,a0,1
c3c06b48:	10450007 	beq	v0,a1,0xc3c06b68
c3c06b4c:	2883000a 	slti	v1,a0,10
c3c06b50:	1460fffb 	bnez	v1,0xc3c06b40
c3c06b54:	26100008 	addiu	s0,s0,8
c3c06b58:	8fbf0014 	lw	ra,20(sp)
c3c06b5c:	8fb00010 	lw	s0,16(sp)
c3c06b60:	03e00008 	jr	ra
c3c06b64:	27bd0018 	addiu	sp,sp,24
c3c06b68:	8e040014 	lw	a0,20(s0)
c3c06b6c:	2483ffff 	addiu	v1,a0,-1
c3c06b70:	1460fff9 	bnez	v1,0xc3c06b58
c3c06b74:	ae030014 	sw	v1,20(s0)
c3c06b78:	ae000010 	sw	zero,16(s0)
c3c06b7c:	8fbf0014 	lw	ra,20(sp)
c3c06b80:	8fb00010 	lw	s0,16(sp)
c3c06b84:	03e00008 	jr	ra
c3c06b88:	27bd0018 	addiu	sp,sp,24
c3c06b8c:	3c02c3c1 	lui	v0,0xc3c1
c3c06b90:	8c43e110 	lw	v1,-7920(v0)
c3c06b94:	10600008 	beqz	v1,0xc3c06bb8
c3c06b98:	00000000 	nop
c3c06b9c:	24020009 	li	v0,9
c3c06ba0:	2442ffff 	addiu	v0,v0,-1
c3c06ba4:	0443ffff 	bgezl	v0,0xc3c06ba4
c3c06ba8:	2442ffff 	addiu	v0,v0,-1
c3c06bac:	8c630000 	lw	v1,0(v1)
c3c06bb0:	5460fffb 	bnezl	v1,0xc3c06ba0
c3c06bb4:	24020009 	li	v0,9
c3c06bb8:	03e00008 	jr	ra
c3c06bbc:	00000000 	nop

c3c06bc0 <__kernel_get_pid>:
c3c06bc0:	27bdffd8 	addiu	sp,sp,-40
c3c06bc4:	afbf0020 	sw	ra,32(sp)
c3c06bc8:	afb3001c 	sw	s3,28(sp)
c3c06bcc:	afb00010 	sw	s0,16(sp)
c3c06bd0:	00809821 	move	s3,a0
c3c06bd4:	afb20018 	sw	s2,24(sp)
c3c06bd8:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c06bdc:	afb10014 	sw	s1,20(sp)
c3c06be0:	0cf00988 	jal	0xc3c02620
c3c06be4:	240400f8 	li	a0,248
c3c06be8:	104000bb 	beqz	v0,0xc3c06ed8
c3c06bec:	00408021 	move	s0,v0
c3c06bf0:	00402021 	move	a0,v0
c3c06bf4:	00002821 	move	a1,zero
c3c06bf8:	0cf02fc8 	jal	0xc3c0bf20
c3c06bfc:	240600f8 	li	a2,248
c3c06c00:	3c08c3c1 	lui	t0,0xc3c1
c3c06c04:	8d04e114 	lw	a0,-7916(t0)
c3c06c08:	14800028 	bnez	a0,0xc3c06cac
c3c06c0c:	ae00000c 	sw	zero,12(s0)
c3c06c10:	3c12c3c1 	lui	s2,0xc3c1
c3c06c14:	9643e000 	lhu	v1,-8192(s2)
c3c06c18:	3c02c3c1 	lui	v0,0xc3c1
c3c06c1c:	ae000000 	sw	zero,0(s0)
c3c06c20:	02002821 	move	a1,s0
c3c06c24:	a6030004 	sh	v1,4(s0)
c3c06c28:	ad10e114 	sw	s0,-7916(t0)
c3c06c2c:	ac50e118 	sw	s0,-7912(v0)
c3c06c30:	964fe000 	lhu	t7,-8192(s2)
c3c06c34:	3c06c3c1 	lui	a2,0xc3c1
c3c06c38:	25e70001 	addiu	a3,t7,1
c3c06c3c:	30f8ffff 	andi	t8,a3,0xffff
c3c06c40:	31f0ffff 	andi	s0,t7,0xffff
c3c06c44:	2f11001a 	sltiu	s1,t8,26
c3c06c48:	ae700000 	sw	s0,0(s3)
c3c06c4c:	16200003 	bnez	s1,0xc3c06c5c
c3c06c50:	a647e000 	sh	a3,-8192(s2)
c3c06c54:	2413000a 	li	s3,10
c3c06c58:	a653e000 	sh	s3,-8192(s2)
c3c06c5c:	94d9e000 	lhu	t9,-8192(a2)
c3c06c60:	2f32000a 	sltiu	s2,t9,10
c3c06c64:	12400002 	beqz	s2,0xc3c06c70
c3c06c68:	241f000a 	li	ra,10
c3c06c6c:	a4dfe000 	sh	ra,-8192(a2)
c3c06c70:	10a00004 	beqz	a1,0xc3c06c84
c3c06c74:	00000000 	nop
c3c06c78:	8ca20000 	lw	v0,0(a1)
c3c06c7c:	1045004b 	beq	v0,a1,0xc3c06dac
c3c06c80:	3c03c3c1 	lui	v1,0xc3c1
c3c06c84:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c06c88:	00000000 	nop
c3c06c8c:	00001021 	move	v0,zero
c3c06c90:	8fbf0020 	lw	ra,32(sp)
c3c06c94:	8fb3001c 	lw	s3,28(sp)
c3c06c98:	8fb20018 	lw	s2,24(sp)
c3c06c9c:	8fb10014 	lw	s1,20(sp)
c3c06ca0:	8fb00010 	lw	s0,16(sp)
c3c06ca4:	03e00008 	jr	ra
c3c06ca8:	27bd0028 	addiu	sp,sp,40
c3c06cac:	3c11c3c1 	lui	s1,0xc3c1
c3c06cb0:	8e25e118 	lw	a1,-7912(s1)
c3c06cb4:	10850060 	beq	a0,a1,0xc3c06e38
c3c06cb8:	3c12c3c1 	lui	s2,0xc3c1
c3c06cbc:	9646e000 	lhu	a2,-8192(s2)
c3c06cc0:	94990004 	lhu	t9,4(a0)
c3c06cc4:	30c3ffff 	andi	v1,a2,0xffff
c3c06cc8:	0079c02b 	sltu	t8,v1,t9
c3c06ccc:	53000006 	beqzl	t8,0xc3c06ce8
c3c06cd0:	94a20004 	lhu	v0,4(a1)
c3c06cd4:	8e25e118 	lw	a1,-7912(s1)
c3c06cd8:	a6060004 	sh	a2,4(s0)
c3c06cdc:	ae040000 	sw	a0,0(s0)
c3c06ce0:	1000ffd3 	b	0xc3c06c30
c3c06ce4:	ad10e114 	sw	s0,-7916(t0)
c3c06ce8:	0043f82b 	sltu	ra,v0,v1
c3c06cec:	57e00021 	bnezl	ra,0xc3c06d74
c3c06cf0:	ae000000 	sw	zero,0(s0)
c3c06cf4:	8c830000 	lw	v1,0(a0)
c3c06cf8:	00803821 	move	a3,a0
c3c06cfc:	10600069 	beqz	v1,0xc3c06ea4
c3c06d00:	00602821 	move	a1,v1
c3c06d04:	3c09c3c1 	lui	t1,0xc3c1
c3c06d08:	10000004 	b	0xc3c06d1c
c3c06d0c:	240b000a 	li	t3,10
c3c06d10:	8ca50000 	lw	a1,0(a1)
c3c06d14:	50a00064 	beqzl	a1,0xc3c06ea8
c3c06d18:	8e28e118 	lw	t0,-7912(s1)
c3c06d1c:	94a20004 	lhu	v0,4(a1)
c3c06d20:	30c4ffff 	andi	a0,a2,0xffff
c3c06d24:	10440028 	beq	v0,a0,0xc3c06dc8
c3c06d28:	0044102b 	sltu	v0,v0,a0
c3c06d2c:	5440fff8 	bnezl	v0,0xc3c06d10
c3c06d30:	00a03821 	move	a3,a1
c3c06d34:	8d0ae114 	lw	t2,-7916(t0)
c3c06d38:	95430004 	lhu	v1,4(t2)
c3c06d3c:	14640059 	bne	v1,a0,0xc3c06ea4
c3c06d40:	24cc0001 	addiu	t4,a2,1
c3c06d44:	3186ffff 	andi	a2,t4,0xffff
c3c06d48:	2cc4001a 	sltiu	a0,a2,26
c3c06d4c:	14800002 	bnez	a0,0xc3c06d58
c3c06d50:	a52ce000 	sh	t4,-8192(t1)
c3c06d54:	a52be000 	sh	t3,-8192(t1)
c3c06d58:	952ee000 	lhu	t6,-8192(t1)
c3c06d5c:	2dcd000a 	sltiu	t5,t6,10
c3c06d60:	11a0ffec 	beqz	t5,0xc3c06d14
c3c06d64:	01c03021 	move	a2,t6
c3c06d68:	a52be000 	sh	t3,-8192(t1)
c3c06d6c:	1000ffe9 	b	0xc3c06d14
c3c06d70:	9646e000 	lhu	a2,-8192(s2)
c3c06d74:	acb00000 	sw	s0,0(a1)
c3c06d78:	8e080000 	lw	t0,0(s0)
c3c06d7c:	02002821 	move	a1,s0
c3c06d80:	a6060004 	sh	a2,4(s0)
c3c06d84:	1510ffaa 	bne	t0,s0,0xc3c06c30
c3c06d88:	ae30e118 	sw	s0,-7912(s1)
c3c06d8c:	3c04c3c1 	lui	a0,0xc3c1
c3c06d90:	3c10c3c1 	lui	s0,0xc3c1
c3c06d94:	2605d788 	addiu	a1,s0,-10360
c3c06d98:	2484d760 	addiu	a0,a0,-10400
c3c06d9c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c06da0:	240600e6 	li	a2,230
c3c06da4:	1000ffa2 	b	0xc3c06c30
c3c06da8:	8e25e118 	lw	a1,-7912(s1)
c3c06dac:	3c05c3c1 	lui	a1,0xc3c1
c3c06db0:	2464d760 	addiu	a0,v1,-10400
c3c06db4:	24a5d788 	addiu	a1,a1,-10360
c3c06db8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c06dbc:	24060104 	li	a2,260
c3c06dc0:	1000ffb0 	b	0xc3c06c84
c3c06dc4:	00000000 	nop
c3c06dc8:	24ca0001 	addiu	t2,a2,1
c3c06dcc:	314cffff 	andi	t4,t2,0xffff
c3c06dd0:	2d86001a 	sltiu	a2,t4,26
c3c06dd4:	14c00002 	bnez	a2,0xc3c06de0
c3c06dd8:	a64ae000 	sh	t2,-8192(s2)
c3c06ddc:	a64be000 	sh	t3,-8192(s2)
c3c06de0:	952ee000 	lhu	t6,-8192(t1)
c3c06de4:	2dcd000b 	sltiu	t5,t6,11
c3c06de8:	11a0ffca 	beqz	t5,0xc3c06d14
c3c06dec:	01c03021 	move	a2,t6
c3c06df0:	8d03e114 	lw	v1,-7916(t0)
c3c06df4:	240a000a 	li	t2,10
c3c06df8:	946f0004 	lhu	t7,4(v1)
c3c06dfc:	014f282b 	sltu	a1,t2,t7
c3c06e00:	14a00021 	bnez	a1,0xc3c06e88
c3c06e04:	a52be000 	sh	t3,-8192(t1)
c3c06e08:	8e24e118 	lw	a0,-7912(s1)
c3c06e0c:	949f0004 	lhu	ra,4(a0)
c3c06e10:	2ff9000a 	sltiu	t9,ra,10
c3c06e14:	5320002d 	beqzl	t9,0xc3c06ecc
c3c06e18:	8c650000 	lw	a1,0(v1)
c3c06e1c:	ae000000 	sw	zero,0(s0)
c3c06e20:	ac900000 	sw	s0,0(a0)
c3c06e24:	8ce50000 	lw	a1,0(a3)
c3c06e28:	9646e000 	lhu	a2,-8192(s2)
c3c06e2c:	ae30e118 	sw	s0,-7912(s1)
c3c06e30:	1000ffb8 	b	0xc3c06d14
c3c06e34:	a60a0004 	sh	t2,4(s0)
c3c06e38:	9646e000 	lhu	a2,-8192(s2)
c3c06e3c:	94a90004 	lhu	t1,4(a1)
c3c06e40:	30c7ffff 	andi	a3,a2,0xffff
c3c06e44:	5527ff9f 	bnel	t1,a3,0xc3c06cc4
c3c06e48:	94990004 	lhu	t9,4(a0)
c3c06e4c:	24ca0001 	addiu	t2,a2,1
c3c06e50:	314bffff 	andi	t3,t2,0xffff
c3c06e54:	2d66001a 	sltiu	a2,t3,26
c3c06e58:	14c00003 	bnez	a2,0xc3c06e68
c3c06e5c:	a64ae000 	sh	t2,-8192(s2)
c3c06e60:	240c000a 	li	t4,10
c3c06e64:	a64ce000 	sh	t4,-8192(s2)
c3c06e68:	964ee000 	lhu	t6,-8192(s2)
c3c06e6c:	2dcd000a 	sltiu	t5,t6,10
c3c06e70:	11a0ff93 	beqz	t5,0xc3c06cc0
c3c06e74:	01c03021 	move	a2,t6
c3c06e78:	240f000a 	li	t7,10
c3c06e7c:	2406000a 	li	a2,10
c3c06e80:	1000ff8f 	b	0xc3c06cc0
c3c06e84:	a64fe000 	sh	t7,-8192(s2)
c3c06e88:	8c780000 	lw	t8,0(v1)
c3c06e8c:	9646e000 	lhu	a2,-8192(s2)
c3c06e90:	ae180000 	sw	t8,0(s0)
c3c06e94:	8ce50000 	lw	a1,0(a3)
c3c06e98:	a60a0004 	sh	t2,4(s0)
c3c06e9c:	1000ff9d 	b	0xc3c06d14
c3c06ea0:	ad10e114 	sw	s0,-7916(t0)
c3c06ea4:	8e28e118 	lw	t0,-7912(s1)
c3c06ea8:	ae050000 	sw	a1,0(s0)
c3c06eac:	01004821 	move	t1,t0
c3c06eb0:	00e85826 	xor	t3,a3,t0
c3c06eb4:	020b480a 	movz	t1,s0,t3
c3c06eb8:	01202821 	move	a1,t1
c3c06ebc:	ae29e118 	sw	t1,-7912(s1)
c3c06ec0:	a6060004 	sh	a2,4(s0)
c3c06ec4:	1000ff5a 	b	0xc3c06c30
c3c06ec8:	acf00000 	sw	s0,0(a3)
c3c06ecc:	9646e000 	lhu	a2,-8192(s2)
c3c06ed0:	1000ff90 	b	0xc3c06d14
c3c06ed4:	00603821 	move	a3,v1
c3c06ed8:	0cf03085 	jal	0xc3c0c214
c3c06edc:	00000000 	nop
c3c06ee0:	3c05c3c1 	lui	a1,0xc3c1
c3c06ee4:	3c04c3c1 	lui	a0,0xc3c1
c3c06ee8:	24a5c928 	addiu	a1,a1,-14040
c3c06eec:	240600ad 	li	a2,173
c3c06ef0:	00408021 	move	s0,v0
c3c06ef4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c06ef8:	2484d264 	addiu	a0,a0,-11676
c3c06efc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c06f00:	02002021 	move	a0,s0
c3c06f04:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c06f08:	00000000 	nop
c3c06f0c:	1000ff60 	b	0xc3c06c90
c3c06f10:	2402000c 	li	v0,12

c3c06f14 <libc_sys_api_06>:
c3c06f14:	27bdffe0 	addiu	sp,sp,-32
c3c06f18:	afb10014 	sw	s1,20(sp)
c3c06f1c:	afb00010 	sw	s0,16(sp)
c3c06f20:	afbf0018 	sw	ra,24(sp)
c3c06f24:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c06f28:	00808821 	move	s1,a0
c3c06f2c:	3c02c3c1 	lui	v0,0xc3c1
c3c06f30:	10000004 	b	0xc3c06f44
c3c06f34:	8c50e114 	lw	s0,-7916(v0)
c3c06f38:	1071000c 	beq	v1,s1,0xc3c06f6c
c3c06f3c:	00000000 	nop
c3c06f40:	8e100000 	lw	s0,0(s0)
c3c06f44:	5600fffc 	bnezl	s0,0xc3c06f38
c3c06f48:	96030004 	lhu	v1,4(s0)
c3c06f4c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c06f50:	00000000 	nop
c3c06f54:	8fbf0018 	lw	ra,24(sp)
c3c06f58:	8fb10014 	lw	s1,20(sp)
c3c06f5c:	8fb00010 	lw	s0,16(sp)
c3c06f60:	00001021 	move	v0,zero
c3c06f64:	03e00008 	jr	ra
c3c06f68:	27bd0020 	addiu	sp,sp,32
c3c06f6c:	1200fff7 	beqz	s0,0xc3c06f4c
c3c06f70:	00000000 	nop
c3c06f74:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c06f78:	00000000 	nop
c3c06f7c:	26020008 	addiu	v0,s0,8
c3c06f80:	8fbf0018 	lw	ra,24(sp)
c3c06f84:	8fb10014 	lw	s1,20(sp)
c3c06f88:	8fb00010 	lw	s0,16(sp)
c3c06f8c:	03e00008 	jr	ra
c3c06f90:	27bd0020 	addiu	sp,sp,32

c3c06f94 <__kernel_insert_sub_to_parent>:
c3c06f94:	27bdffe0 	addiu	sp,sp,-32
c3c06f98:	afb10014 	sw	s1,20(sp)
c3c06f9c:	afb00010 	sw	s0,16(sp)
c3c06fa0:	afbf0018 	sw	ra,24(sp)
c3c06fa4:	00a08821 	move	s1,a1
c3c06fa8:	00808021 	move	s0,a0
c3c06fac:	14a00006 	bnez	a1,0xc3c06fc8
c3c06fb0:	00001021 	move	v0,zero
c3c06fb4:	8fbf0018 	lw	ra,24(sp)
c3c06fb8:	8fb10014 	lw	s1,20(sp)
c3c06fbc:	8fb00010 	lw	s0,16(sp)
c3c06fc0:	03e00008 	jr	ra
c3c06fc4:	27bd0020 	addiu	sp,sp,32
c3c06fc8:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c06fcc:	00000000 	nop
c3c06fd0:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c06fd4:	02202021 	move	a0,s1
c3c06fd8:	1040000e 	beqz	v0,0xc3c07014
c3c06fdc:	00402021 	move	a0,v0
c3c06fe0:	8c460058 	lw	a2,88(v0)
c3c06fe4:	00063880 	sll	a3,a2,0x2
c3c06fe8:	00e21021 	addu	v0,a3,v0
c3c06fec:	24c30001 	addiu	v1,a2,1
c3c06ff0:	ac500018 	sw	s0,24(v0)
c3c06ff4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c06ff8:	ac830058 	sw	v1,88(a0)
c3c06ffc:	8fbf0018 	lw	ra,24(sp)
c3c07000:	8fb10014 	lw	s1,20(sp)
c3c07004:	8fb00010 	lw	s0,16(sp)
c3c07008:	00001021 	move	v0,zero
c3c0700c:	03e00008 	jr	ra
c3c07010:	27bd0020 	addiu	sp,sp,32
c3c07014:	0cf03085 	jal	0xc3c0c214
c3c07018:	00000000 	nop
c3c0701c:	3c05c3c1 	lui	a1,0xc3c1
c3c07020:	3c04c3c1 	lui	a0,0xc3c1
c3c07024:	24a5c93c 	addiu	a1,a1,-14020
c3c07028:	02203821 	move	a3,s1
c3c0702c:	24060127 	li	a2,295
c3c07030:	00408021 	move	s0,v0
c3c07034:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c07038:	2484d484 	addiu	a0,a0,-11132
c3c0703c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c07040:	02002021 	move	a0,s0
c3c07044:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07048:	00000000 	nop
c3c0704c:	1000ffd9 	b	0xc3c06fb4
c3c07050:	2402ffff 	li	v0,-1

c3c07054 <__kernel_remove_sub_from_parent>:
c3c07054:	27bdffe0 	addiu	sp,sp,-32
c3c07058:	afb10014 	sw	s1,20(sp)
c3c0705c:	afb00010 	sw	s0,16(sp)
c3c07060:	afbf0018 	sw	ra,24(sp)
c3c07064:	00a08821 	move	s1,a1
c3c07068:	00808021 	move	s0,a0
c3c0706c:	14a00006 	bnez	a1,0xc3c07088
c3c07070:	00001021 	move	v0,zero
c3c07074:	8fbf0018 	lw	ra,24(sp)
c3c07078:	8fb10014 	lw	s1,20(sp)
c3c0707c:	8fb00010 	lw	s0,16(sp)
c3c07080:	03e00008 	jr	ra
c3c07084:	27bd0020 	addiu	sp,sp,32
c3c07088:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c0708c:	00000000 	nop
c3c07090:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c07094:	02202021 	move	a0,s1
c3c07098:	10400025 	beqz	v0,0xc3c07130
c3c0709c:	00403821 	move	a3,v0
c3c070a0:	8c460058 	lw	a2,88(v0)
c3c070a4:	18c0000a 	blez	a2,0xc3c070d0
c3c070a8:	00002821 	move	a1,zero
c3c070ac:	00051080 	sll	v0,a1,0x2
c3c070b0:	00472021 	addu	a0,v0,a3
c3c070b4:	8c830018 	lw	v1,24(a0)
c3c070b8:	5070000d 	beql	v1,s0,0xc3c070f0
c3c070bc:	24c6ffff 	addiu	a2,a2,-1
c3c070c0:	24a50001 	addiu	a1,a1,1
c3c070c4:	00a6602a 	slt	t4,a1,a2
c3c070c8:	1580fff9 	bnez	t4,0xc3c070b0
c3c070cc:	00051080 	sll	v0,a1,0x2
c3c070d0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c070d4:	00000000 	nop
c3c070d8:	00001021 	move	v0,zero
c3c070dc:	8fbf0018 	lw	ra,24(sp)
c3c070e0:	8fb10014 	lw	s1,20(sp)
c3c070e4:	8fb00010 	lw	s0,16(sp)
c3c070e8:	03e00008 	jr	ra
c3c070ec:	27bd0020 	addiu	sp,sp,32
c3c070f0:	00a6402a 	slt	t0,a1,a2
c3c070f4:	5100000a 	beqzl	t0,0xc3c07120
c3c070f8:	ace60058 	sw	a2,88(a3)
c3c070fc:	8c8a001c 	lw	t2,28(a0)
c3c07100:	24a50001 	addiu	a1,a1,1
c3c07104:	00a6482a 	slt	t1,a1,a2
c3c07108:	ac8a0018 	sw	t2,24(a0)
c3c0710c:	1520fffb 	bnez	t1,0xc3c070fc
c3c07110:	24840004 	addiu	a0,a0,4
c3c07114:	00055880 	sll	t3,a1,0x2
c3c07118:	01672021 	addu	a0,t3,a3
c3c0711c:	ace60058 	sw	a2,88(a3)
c3c07120:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07124:	ac800018 	sw	zero,24(a0)
c3c07128:	1000ffec 	b	0xc3c070dc
c3c0712c:	00001021 	move	v0,zero
c3c07130:	0cf03085 	jal	0xc3c0c214
c3c07134:	00000000 	nop
c3c07138:	3c05c3c1 	lui	a1,0xc3c1
c3c0713c:	3c04c3c1 	lui	a0,0xc3c1
c3c07140:	24a5c95c 	addiu	a1,a1,-13988
c3c07144:	02203821 	move	a3,s1
c3c07148:	24060157 	li	a2,343
c3c0714c:	00408021 	move	s0,v0
c3c07150:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c07154:	2484d484 	addiu	a0,a0,-11132
c3c07158:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0715c:	02002021 	move	a0,s0
c3c07160:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07164:	00000000 	nop
c3c07168:	1000ffc2 	b	0xc3c07074
c3c0716c:	2402ffff 	li	v0,-1

c3c07170 <__kernel_release_pid>:
c3c07170:	27bdffe0 	addiu	sp,sp,-32
c3c07174:	afb10014 	sw	s1,20(sp)
c3c07178:	afbf0018 	sw	ra,24(sp)
c3c0717c:	00808821 	move	s1,a0
c3c07180:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c07184:	afb00010 	sw	s0,16(sp)
c3c07188:	3c05c3c1 	lui	a1,0xc3c1
c3c0718c:	8ca4e114 	lw	a0,-7916(a1)
c3c07190:	10800005 	beqz	a0,0xc3c071a8
c3c07194:	00000000 	nop
c3c07198:	94830004 	lhu	v1,4(a0)
c3c0719c:	0223102a 	slt	v0,s1,v1
c3c071a0:	10400014 	beqz	v0,0xc3c071f4
c3c071a4:	3c10c3c1 	lui	s0,0xc3c1
c3c071a8:	0cf03085 	jal	0xc3c0c214
c3c071ac:	00000000 	nop
c3c071b0:	3c05c3c1 	lui	a1,0xc3c1
c3c071b4:	3c04c3c1 	lui	a0,0xc3c1
c3c071b8:	24a5c97c 	addiu	a1,a1,-13956
c3c071bc:	2484d1fc 	addiu	a0,a0,-11780
c3c071c0:	24060192 	li	a2,402
c3c071c4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c071c8:	00408021 	move	s0,v0
c3c071cc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c071d0:	02002021 	move	a0,s0
c3c071d4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c071d8:	00000000 	nop
c3c071dc:	8fbf0018 	lw	ra,24(sp)
c3c071e0:	8fb10014 	lw	s1,20(sp)
c3c071e4:	8fb00010 	lw	s0,16(sp)
c3c071e8:	24020003 	li	v0,3
c3c071ec:	03e00008 	jr	ra
c3c071f0:	27bd0020 	addiu	sp,sp,32
c3c071f4:	8e07e118 	lw	a3,-7912(s0)
c3c071f8:	94e80004 	lhu	t0,4(a3)
c3c071fc:	0111302a 	slt	a2,t0,s1
c3c07200:	14c0ffe9 	bnez	a2,0xc3c071a8
c3c07204:	00000000 	nop
c3c07208:	1471001e 	bne	v1,s1,0xc3c07284
c3c0720c:	00803021 	move	a2,a0
c3c07210:	8c890000 	lw	t1,0(a0)
c3c07214:	00001821 	move	v1,zero
c3c07218:	00e9180b 	movn	v1,a3,t1
c3c0721c:	ae03e118 	sw	v1,-7912(s0)
c3c07220:	0cf00999 	jal	0xc3c02664
c3c07224:	aca9e114 	sw	t1,-7916(a1)
c3c07228:	8e03e118 	lw	v1,-7912(s0)
c3c0722c:	10600009 	beqz	v1,0xc3c07254
c3c07230:	00000000 	nop
c3c07234:	8c670000 	lw	a3,0(v1)
c3c07238:	14e30006 	bne	a3,v1,0xc3c07254
c3c0723c:	3c0bc3c1 	lui	t3,0xc3c1
c3c07240:	3c0ac3c1 	lui	t2,0xc3c1
c3c07244:	2564d760 	addiu	a0,t3,-10400
c3c07248:	2545d788 	addiu	a1,t2,-10360
c3c0724c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c07250:	240601ad 	li	a2,429
c3c07254:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07258:	00000000 	nop
c3c0725c:	8fbf0018 	lw	ra,24(sp)
c3c07260:	8fb10014 	lw	s1,20(sp)
c3c07264:	8fb00010 	lw	s0,16(sp)
c3c07268:	00001021 	move	v0,zero
c3c0726c:	03e00008 	jr	ra
c3c07270:	27bd0020 	addiu	sp,sp,32
c3c07274:	94ad0004 	lhu	t5,4(a1)
c3c07278:	51b10011 	beql	t5,s1,0xc3c072c0
c3c0727c:	8e11e118 	lw	s1,-7912(s0)
c3c07280:	00a03021 	move	a2,a1
c3c07284:	8ccc0000 	lw	t4,0(a2)
c3c07288:	5580fffa 	bnezl	t4,0xc3c07274
c3c0728c:	8cc50000 	lw	a1,0(a2)
c3c07290:	0cf03085 	jal	0xc3c0c214
c3c07294:	00000000 	nop
c3c07298:	00408021 	move	s0,v0
c3c0729c:	3c06c3c1 	lui	a2,0xc3c1
c3c072a0:	3c02c3c1 	lui	v0,0xc3c1
c3c072a4:	24c5c97c 	addiu	a1,a2,-13956
c3c072a8:	02203821 	move	a3,s1
c3c072ac:	2444d484 	addiu	a0,v0,-11132
c3c072b0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c072b4:	240601cf 	li	a2,463
c3c072b8:	1000ffc4 	b	0xc3c071cc
c3c072bc:	00000000 	nop
c3c072c0:	8caf0000 	lw	t7,0(a1)
c3c072c4:	00a7c026 	xor	t8,a1,a3
c3c072c8:	00d8880a 	movz	s1,a2,t8
c3c072cc:	ae11e118 	sw	s1,-7912(s0)
c3c072d0:	00a02021 	move	a0,a1
c3c072d4:	0cf00999 	jal	0xc3c02664
c3c072d8:	accf0000 	sw	t7,0(a2)
c3c072dc:	3c0ec3c1 	lui	t6,0xc3c1
c3c072e0:	8dc3e118 	lw	v1,-7912(t6)
c3c072e4:	1060ffdb 	beqz	v1,0xc3c07254
c3c072e8:	00000000 	nop
c3c072ec:	8c700000 	lw	s0,0(v1)
c3c072f0:	1603ffd8 	bne	s0,v1,0xc3c07254
c3c072f4:	3c1fc3c1 	lui	ra,0xc3c1
c3c072f8:	3c19c3c1 	lui	t9,0xc3c1
c3c072fc:	27e4d760 	addiu	a0,ra,-10400
c3c07300:	2725d788 	addiu	a1,t9,-10360
c3c07304:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c07308:	240601c7 	li	a2,455
c3c0730c:	1000ffd1 	b	0xc3c07254
c3c07310:	00000000 	nop

c3c07314 <__kernel_get_tid>:
c3c07314:	27bdffe0 	addiu	sp,sp,-32
c3c07318:	afb20018 	sw	s2,24(sp)
c3c0731c:	afb10014 	sw	s1,20(sp)
c3c07320:	afbf001c 	sw	ra,28(sp)
c3c07324:	afb00010 	sw	s0,16(sp)
c3c07328:	3c02c3c1 	lui	v0,0xc3c1
c3c0732c:	8c50e114 	lw	s0,-7916(v0)
c3c07330:	00808821 	move	s1,a0
c3c07334:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c07338:	00a09021 	move	s2,a1
c3c0733c:	10000004 	b	0xc3c07350
c3c07340:	00000000 	nop
c3c07344:	10710019 	beq	v1,s1,0xc3c073ac
c3c07348:	00000000 	nop
c3c0734c:	8e100000 	lw	s0,0(s0)
c3c07350:	5600fffc 	bnezl	s0,0xc3c07344
c3c07354:	96030004 	lhu	v1,4(s0)
c3c07358:	0cf03085 	jal	0xc3c0c214
c3c0735c:	00000000 	nop
c3c07360:	3c05c3c1 	lui	a1,0xc3c1
c3c07364:	3c04c3c1 	lui	a0,0xc3c1
c3c07368:	24a5c994 	addiu	a1,a1,-13932
c3c0736c:	02203821 	move	a3,s1
c3c07370:	2406022b 	li	a2,555
c3c07374:	00408021 	move	s0,v0
c3c07378:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0737c:	2484d484 	addiu	a0,a0,-11132
c3c07380:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c07384:	02002021 	move	a0,s0
c3c07388:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0738c:	00000000 	nop
c3c07390:	24020003 	li	v0,3
c3c07394:	8fbf001c 	lw	ra,28(sp)
c3c07398:	8fb20018 	lw	s2,24(sp)
c3c0739c:	8fb10014 	lw	s1,20(sp)
c3c073a0:	8fb00010 	lw	s0,16(sp)
c3c073a4:	03e00008 	jr	ra
c3c073a8:	27bd0020 	addiu	sp,sp,32
c3c073ac:	1200ffea 	beqz	s0,0xc3c07358
c3c073b0:	00000000 	nop
c3c073b4:	8e0600f4 	lw	a2,244(s0)
c3c073b8:	00063827 	nor	a3,zero,a2
c3c073bc:	10e00030 	beqz	a3,0xc3c07480
c3c073c0:	2ce60001 	sltiu	a2,a3,1
c3c073c4:	00066880 	sll	t5,a2,0x2
c3c073c8:	01b02821 	addu	a1,t5,s0
c3c073cc:	8ca400f4 	lw	a0,244(a1)
c3c073d0:	10000004 	b	0xc3c073e4
c3c073d4:	00001821 	move	v1,zero
c3c073d8:	2c780020 	sltiu	t8,v1,32
c3c073dc:	1300000a 	beqz	t8,0xc3c07408
c3c073e0:	00061140 	sll	v0,a2,0x5
c3c073e4:	00647806 	srlv	t7,a0,v1
c3c073e8:	31ee0001 	andi	t6,t7,0x1
c3c073ec:	55c0fffa 	bnezl	t6,0xc3c073d8
c3c073f0:	24630001 	addiu	v1,v1,1
c3c073f4:	240c0001 	li	t4,1
c3c073f8:	006c5804 	sllv	t3,t4,v1
c3c073fc:	008b5025 	or	t2,a0,t3
c3c07400:	acaa00f4 	sw	t2,244(a1)
c3c07404:	00061140 	sll	v0,a2,0x5
c3c07408:	0043f821 	addu	ra,v0,v1
c3c0740c:	27e20001 	addiu	v0,ra,1
c3c07410:	2c590017 	sltiu	t9,v0,23
c3c07414:	1320000b 	beqz	t9,0xc3c07444
c3c07418:	00000000 	nop
c3c0741c:	a6420002 	sh	v0,2(s2)
c3c07420:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07424:	a6510000 	sh	s1,0(s2)
c3c07428:	8fbf001c 	lw	ra,28(sp)
c3c0742c:	8fb20018 	lw	s2,24(sp)
c3c07430:	8fb10014 	lw	s1,20(sp)
c3c07434:	8fb00010 	lw	s0,16(sp)
c3c07438:	00001021 	move	v0,zero
c3c0743c:	03e00008 	jr	ra
c3c07440:	27bd0020 	addiu	sp,sp,32
c3c07444:	0cf03085 	jal	0xc3c0c214
c3c07448:	3c12c3c1 	lui	s2,0xc3c1
c3c0744c:	3c11c3c1 	lui	s1,0xc3c1
c3c07450:	00408021 	move	s0,v0
c3c07454:	2645c994 	addiu	a1,s2,-13932
c3c07458:	2624d660 	addiu	a0,s1,-10656
c3c0745c:	24060248 	li	a2,584
c3c07460:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c07464:	00000000 	nop
c3c07468:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0746c:	02002021 	move	a0,s0
c3c07470:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07474:	00000000 	nop
c3c07478:	1000ffc6 	b	0xc3c07394
c3c0747c:	2402000b 	li	v0,11
c3c07480:	0cf03085 	jal	0xc3c0c214
c3c07484:	00000000 	nop
c3c07488:	3c09c3c1 	lui	t1,0xc3c1
c3c0748c:	3c08c3c1 	lui	t0,0xc3c1
c3c07490:	00408021 	move	s0,v0
c3c07494:	2525c994 	addiu	a1,t1,-13932
c3c07498:	2504d4b0 	addiu	a0,t0,-11088
c3c0749c:	1000fff0 	b	0xc3c07460
c3c074a0:	24060239 	li	a2,569

c3c074a4 <__kernel_release_tid>:
c3c074a4:	27bdffe0 	addiu	sp,sp,-32
c3c074a8:	afb10014 	sw	s1,20(sp)
c3c074ac:	afbf0018 	sw	ra,24(sp)
c3c074b0:	afb00010 	sw	s0,16(sp)
c3c074b4:	3c02c3c1 	lui	v0,0xc3c1
c3c074b8:	8c50e114 	lw	s0,-7916(v0)
c3c074bc:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c074c0:	00808821 	move	s1,a0
c3c074c4:	12000007 	beqz	s0,0xc3c074e4
c3c074c8:	3223ffff 	andi	v1,s1,0xffff
c3c074cc:	96040004 	lhu	a0,4(s0)
c3c074d0:	10830018 	beq	a0,v1,0xc3c07534
c3c074d4:	00000000 	nop
c3c074d8:	8e100000 	lw	s0,0(s0)
c3c074dc:	5600fffc 	bnezl	s0,0xc3c074d0
c3c074e0:	96040004 	lhu	a0,4(s0)
c3c074e4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c074e8:	00000000 	nop
c3c074ec:	0cf03085 	jal	0xc3c0c214
c3c074f0:	00000000 	nop
c3c074f4:	3c03c3c1 	lui	v1,0xc3c1
c3c074f8:	3c05c3c1 	lui	a1,0xc3c1
c3c074fc:	2464d484 	addiu	a0,v1,-11132
c3c07500:	24a5c9a8 	addiu	a1,a1,-13912
c3c07504:	3227ffff 	andi	a3,s1,0xffff
c3c07508:	2406027f 	li	a2,639
c3c0750c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c07510:	00408021 	move	s0,v0
c3c07514:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c07518:	02002021 	move	a0,s0
c3c0751c:	8fbf0018 	lw	ra,24(sp)
c3c07520:	8fb10014 	lw	s1,20(sp)
c3c07524:	8fb00010 	lw	s0,16(sp)
c3c07528:	24020003 	li	v0,3
c3c0752c:	03e00008 	jr	ra
c3c07530:	27bd0020 	addiu	sp,sp,32
c3c07534:	1200ffeb 	beqz	s0,0xc3c074e4
c3c07538:	00113c02 	srl	a3,s1,0x10
c3c0753c:	2ce60017 	sltiu	a2,a3,23
c3c07540:	10c00015 	beqz	a2,0xc3c07598
c3c07544:	0011fc02 	srl	ra,s1,0x10
c3c07548:	00112402 	srl	a0,s1,0x10
c3c0754c:	2482ffff 	addiu	v0,a0,-1
c3c07550:	0002c942 	srl	t9,v0,0x5
c3c07554:	27f1ffff 	addiu	s1,ra,-1
c3c07558:	0019c080 	sll	t8,t9,0x2
c3c0755c:	03105021 	addu	t2,t8,s0
c3c07560:	240f0001 	li	t7,1
c3c07564:	3230001f 	andi	s0,s1,0x1f
c3c07568:	020f7004 	sllv	t6,t7,s0
c3c0756c:	8d4c00f4 	lw	t4,244(t2)
c3c07570:	000e6827 	nor	t5,zero,t6
c3c07574:	018d5824 	and	t3,t4,t5
c3c07578:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0757c:	ad4b00f4 	sw	t3,244(t2)
c3c07580:	8fbf0018 	lw	ra,24(sp)
c3c07584:	8fb10014 	lw	s1,20(sp)
c3c07588:	8fb00010 	lw	s0,16(sp)
c3c0758c:	00001021 	move	v0,zero
c3c07590:	03e00008 	jr	ra
c3c07594:	27bd0020 	addiu	sp,sp,32
c3c07598:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0759c:	00000000 	nop
c3c075a0:	0cf03085 	jal	0xc3c0c214
c3c075a4:	00000000 	nop
c3c075a8:	3c09c3c1 	lui	t1,0xc3c1
c3c075ac:	3c08c3c1 	lui	t0,0xc3c1
c3c075b0:	2524d1fc 	addiu	a0,t1,-11780
c3c075b4:	2505c9a8 	addiu	a1,t0,-13912
c3c075b8:	24060286 	li	a2,646
c3c075bc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c075c0:	00408021 	move	s0,v0
c3c075c4:	1000ffd3 	b	0xc3c07514
c3c075c8:	00000000 	nop
c3c075cc:	3c02c3c1 	lui	v0,0xc3c1
c3c075d0:	2447e2c0 	addiu	a3,v0,-7488
c3c075d4:	00002821 	move	a1,zero
c3c075d8:	24060001 	li	a2,1
c3c075dc:	00e02021 	move	a0,a3
c3c075e0:	24a80007 	addiu	t0,a1,7
c3c075e4:	24a50001 	addiu	a1,a1,1
c3c075e8:	28a30013 	slti	v1,a1,19
c3c075ec:	a0880000 	sb	t0,0(a0)
c3c075f0:	a0860001 	sb	a2,1(a0)
c3c075f4:	a0860002 	sb	a2,2(a0)
c3c075f8:	1460fff9 	bnez	v1,0xc3c075e0
c3c075fc:	24840003 	addiu	a0,a0,3
c3c07600:	24e40039 	addiu	a0,a3,57
c3c07604:	24050003 	li	a1,3
c3c07608:	2406001a 	li	a2,26
c3c0760c:	a0e60039 	sb	a2,57(a3)
c3c07610:	a0850002 	sb	a1,2(a0)
c3c07614:	03e00008 	jr	ra
c3c07618:	a0850001 	sb	a1,1(a0)

c3c0761c <libc_sys_api_0e>:
c3c0761c:	27bdff98 	addiu	sp,sp,-104
c3c07620:	afb00060 	sw	s0,96(sp)
c3c07624:	27a50010 	addiu	a1,sp,16
c3c07628:	00808021 	move	s0,a0
c3c0762c:	afbf0064 	sw	ra,100(sp)
c3c07630:	0cf03010 	jal	0xc3c0c040 <stub_OSTaskQuery>
c3c07634:	240400ff 	li	a0,255
c3c07638:	93a80041 	lbu	t0,65(sp)
c3c0763c:	3c05c3c1 	lui	a1,0xc3c1
c3c07640:	00083840 	sll	a3,t0,0x1
c3c07644:	00e83021 	addu	a2,a3,t0
c3c07648:	24a2e11c 	addiu	v0,a1,-7908
c3c0764c:	00062080 	sll	a0,a2,0x2
c3c07650:	00821821 	addu	v1,a0,v0
c3c07654:	94620000 	lhu	v0,0(v1)
c3c07658:	8fbf0064 	lw	ra,100(sp)
c3c0765c:	a4700000 	sh	s0,0(v1)
c3c07660:	8fb00060 	lw	s0,96(sp)
c3c07664:	03e00008 	jr	ra
c3c07668:	27bd0068 	addiu	sp,sp,104
c3c0766c:	27bdff98 	addiu	sp,sp,-104
c3c07670:	afb00060 	sw	s0,96(sp)
c3c07674:	ac800000 	sw	zero,0(a0)
c3c07678:	00808021 	move	s0,a0
c3c0767c:	30a400ff 	andi	a0,a1,0xff
c3c07680:	afbf0064 	sw	ra,100(sp)
c3c07684:	0cf03010 	jal	0xc3c0c040 <stub_OSTaskQuery>
c3c07688:	27a50010 	addiu	a1,sp,16
c3c0768c:	14400007 	bnez	v0,0xc3c076ac
c3c07690:	8fbf0064 	lw	ra,100(sp)
c3c07694:	8fa20014 	lw	v0,20(sp)
c3c07698:	50400005 	beqzl	v0,0xc3c076b0
c3c0769c:	8fb00060 	lw	s0,96(sp)
c3c076a0:	94420008 	lhu	v0,8(v0)
c3c076a4:	ae020000 	sw	v0,0(s0)
c3c076a8:	8fbf0064 	lw	ra,100(sp)
c3c076ac:	8fb00060 	lw	s0,96(sp)
c3c076b0:	00001021 	move	v0,zero
c3c076b4:	03e00008 	jr	ra
c3c076b8:	27bd0068 	addiu	sp,sp,104

c3c076bc <libc_sys_api_09>:
c3c076bc:	27bdff98 	addiu	sp,sp,-104
c3c076c0:	afb00060 	sw	s0,96(sp)
c3c076c4:	27a50010 	addiu	a1,sp,16
c3c076c8:	00808021 	move	s0,a0
c3c076cc:	afbf0064 	sw	ra,100(sp)
c3c076d0:	0cf03010 	jal	0xc3c0c040 <stub_OSTaskQuery>
c3c076d4:	240400ff 	li	a0,255
c3c076d8:	93a90041 	lbu	t1,65(sp)
c3c076dc:	3c06c3c1 	lui	a2,0xc3c1
c3c076e0:	00094040 	sll	t0,t1,0x1
c3c076e4:	01093821 	addu	a3,t0,t1
c3c076e8:	00072880 	sll	a1,a3,0x2
c3c076ec:	24c3e11c 	addiu	v1,a2,-7908
c3c076f0:	00a31021 	addu	v0,a1,v1
c3c076f4:	94440000 	lhu	a0,0(v0)
c3c076f8:	8fbf0064 	lw	ra,100(sp)
c3c076fc:	ae040000 	sw	a0,0(s0)
c3c07700:	8fb00060 	lw	s0,96(sp)
c3c07704:	00001021 	move	v0,zero
c3c07708:	03e00008 	jr	ra
c3c0770c:	27bd0068 	addiu	sp,sp,104

c3c07710 <libc_sys_api_0a>:
c3c07710:	27bdff98 	addiu	sp,sp,-104
c3c07714:	afb00060 	sw	s0,96(sp)
c3c07718:	27a50010 	addiu	a1,sp,16
c3c0771c:	00808021 	move	s0,a0
c3c07720:	afbf0064 	sw	ra,100(sp)
c3c07724:	0cf03010 	jal	0xc3c0c040 <stub_OSTaskQuery>
c3c07728:	240400ff 	li	a0,255
c3c0772c:	93a90041 	lbu	t1,65(sp)
c3c07730:	3c06c3c1 	lui	a2,0xc3c1
c3c07734:	00094040 	sll	t0,t1,0x1
c3c07738:	01093821 	addu	a3,t0,t1
c3c0773c:	00072880 	sll	a1,a3,0x2
c3c07740:	24c3e11c 	addiu	v1,a2,-7908
c3c07744:	00a31021 	addu	v0,a1,v1
c3c07748:	8c440000 	lw	a0,0(v0)
c3c0774c:	8fbf0064 	lw	ra,100(sp)
c3c07750:	ae040000 	sw	a0,0(s0)
c3c07754:	8fb00060 	lw	s0,96(sp)
c3c07758:	00001021 	move	v0,zero
c3c0775c:	03e00008 	jr	ra
c3c07760:	27bd0068 	addiu	sp,sp,104
c3c07764:	27bdffd8 	addiu	sp,sp,-40
c3c07768:	afb20020 	sw	s2,32(sp)
c3c0776c:	afb1001c 	sw	s1,28(sp)
c3c07770:	afb00018 	sw	s0,24(sp)
c3c07774:	00808821 	move	s1,a0
c3c07778:	afbf0024 	sw	ra,36(sp)
c3c0777c:	00a08021 	move	s0,a1
c3c07780:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c07784:	00c09021 	move	s2,a2
c3c07788:	3c03c3c1 	lui	v1,0xc3c1
c3c0778c:	2462e11c 	addiu	v0,v1,-7908
c3c07790:	24440054 	addiu	a0,v0,84
c3c07794:	10000004 	b	0xc3c077a8
c3c07798:	24030007 	li	v1,7
c3c0779c:	2867001d 	slti	a3,v1,29
c3c077a0:	10e0000f 	beqz	a3,0xc3c077e0
c3c077a4:	2484000c 	addiu	a0,a0,12
c3c077a8:	8c850000 	lw	a1,0(a0)
c3c077ac:	54b1fffb 	bnel	a1,s1,0xc3c0779c
c3c077b0:	24630001 	addiu	v1,v1,1
c3c077b4:	ae030000 	sw	v1,0(s0)
c3c077b8:	8c860008 	lw	a2,8(a0)
c3c077bc:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c077c0:	ae460000 	sw	a2,0(s2)
c3c077c4:	8fbf0024 	lw	ra,36(sp)
c3c077c8:	8fb20020 	lw	s2,32(sp)
c3c077cc:	8fb1001c 	lw	s1,28(sp)
c3c077d0:	8fb00018 	lw	s0,24(sp)
c3c077d4:	00001021 	move	v0,zero
c3c077d8:	03e00008 	jr	ra
c3c077dc:	27bd0028 	addiu	sp,sp,40
c3c077e0:	0cf03085 	jal	0xc3c0c214
c3c077e4:	00000000 	nop
c3c077e8:	3c09c3c1 	lui	t1,0xc3c1
c3c077ec:	3c04c3c1 	lui	a0,0xc3c1
c3c077f0:	00114402 	srl	t0,s1,0x10
c3c077f4:	3227ffff 	andi	a3,s1,0xffff
c3c077f8:	00408021 	move	s0,v0
c3c077fc:	2525c9c0 	addiu	a1,t1,-13888
c3c07800:	240600d0 	li	a2,208
c3c07804:	2484d55c 	addiu	a0,a0,-10916
c3c07808:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0780c:	afa80010 	sw	t0,16(sp)
c3c07810:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c07814:	02002021 	move	a0,s0
c3c07818:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0781c:	00000000 	nop
c3c07820:	8fbf0024 	lw	ra,36(sp)
c3c07824:	8fb20020 	lw	s2,32(sp)
c3c07828:	8fb1001c 	lw	s1,28(sp)
c3c0782c:	8fb00018 	lw	s0,24(sp)
c3c07830:	2402ffff 	li	v0,-1
c3c07834:	03e00008 	jr	ra
c3c07838:	27bd0028 	addiu	sp,sp,40

c3c0783c <libc_sys_api_0b>:
c3c0783c:	27bdffe0 	addiu	sp,sp,-32
c3c07840:	afbf0018 	sw	ra,24(sp)
c3c07844:	0cf01dd9 	jal	0xc3c07764
c3c07848:	27a60010 	addiu	a2,sp,16
c3c0784c:	8fa50010 	lw	a1,16(sp)
c3c07850:	2404ffff 	li	a0,-1
c3c07854:	38a30001 	xori	v1,a1,0x1
c3c07858:	8fbf0018 	lw	ra,24(sp)
c3c0785c:	0083100a 	movz	v0,a0,v1
c3c07860:	03e00008 	jr	ra
c3c07864:	27bd0020 	addiu	sp,sp,32

c3c07868 <_kernel_alloc_sysprio>:
c3c07868:	27bdffc8 	addiu	sp,sp,-56
c3c0786c:	afb10014 	sw	s1,20(sp)
c3c07870:	00c08821 	move	s1,a2
c3c07874:	afbe0030 	sw	s8,48(sp)
c3c07878:	afb7002c 	sw	s7,44(sp)
c3c0787c:	afb00010 	sw	s0,16(sp)
c3c07880:	0080b821 	move	s7,a0
c3c07884:	00a08021 	move	s0,a1
c3c07888:	00e0f021 	move	s8,a3
c3c0788c:	afbf0034 	sw	ra,52(sp)
c3c07890:	afb60028 	sw	s6,40(sp)
c3c07894:	afb50024 	sw	s5,36(sp)
c3c07898:	afb40020 	sw	s4,32(sp)
c3c0789c:	afb3001c 	sw	s3,28(sp)
c3c078a0:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c078a4:	afb20018 	sw	s2,24(sp)
c3c078a8:	2627ffff 	addiu	a3,s1,-1
c3c078ac:	2ce6000a 	sltiu	a2,a3,10
c3c078b0:	2e050002 	sltiu	a1,s0,2
c3c078b4:	38c40001 	xori	a0,a2,0x1
c3c078b8:	38a30001 	xori	v1,a1,0x1
c3c078bc:	00831025 	or	v0,a0,v1
c3c078c0:	1440011e 	bnez	v0,0xc3c07d3c
c3c078c4:	3c09c3c1 	lui	t1,0xc3c1
c3c078c8:	8d27e004 	lw	a3,-8188(t1)
c3c078cc:	10e0012a 	beqz	a3,0xc3c07d78
c3c078d0:	0010a880 	sll	s5,s0,0x2
c3c078d4:	02b0a021 	addu	s4,s5,s0
c3c078d8:	00149840 	sll	s3,s4,0x1
c3c078dc:	02719023 	subu	s2,s3,s1
c3c078e0:	2646000a 	addiu	a2,s2,10
c3c078e4:	3c08c3c1 	lui	t0,0xc3c1
c3c078e8:	00067840 	sll	t7,a2,0x1
c3c078ec:	01e6a821 	addu	s5,t7,a2
c3c078f0:	250ee2c0 	addiu	t6,t0,-7488
c3c078f4:	02ae2821 	addu	a1,s5,t6
c3c078f8:	90ac0001 	lbu	t4,1(a1)
c3c078fc:	24edffff 	addiu	t5,a3,-1
c3c07900:	ad2de004 	sw	t5,-8188(t1)
c3c07904:	1580003f 	bnez	t4,0xc3c07a04
c3c07908:	01004821 	move	t1,t0
c3c0790c:	90aa0000 	lbu	t2,0(a1)
c3c07910:	90a40002 	lbu	a0,2(a1)
c3c07914:	2550ffff 	addiu	s0,t2,-1
c3c07918:	2a08001d 	slti	t0,s0,29
c3c0791c:	1100011f 	beqz	t0,0xc3c07d9c
c3c07920:	01442821 	addu	a1,t2,a0
c3c07924:	00107040 	sll	t6,s0,0x1
c3c07928:	00056840 	sll	t5,a1,0x1
c3c0792c:	01d06021 	addu	t4,t6,s0
c3c07930:	01a55821 	addu	t3,t5,a1
c3c07934:	000c4080 	sll	t0,t4,0x2
c3c07938:	000b1880 	sll	v1,t3,0x2
c3c0793c:	28a7001d 	slti	a3,a1,29
c3c07940:	3c0fc3c1 	lui	t7,0xc3c1
c3c07944:	25f2e11c 	addiu	s2,t7,-7908
c3c07948:	00721021 	addu	v0,v1,s2
c3c0794c:	10e00005 	beqz	a3,0xc3c07964
c3c07950:	2a040007 	slti	a0,s0,7
c3c07954:	8c530000 	lw	s3,0(v0)
c3c07958:	1260006e 	beqz	s3,0xc3c07b14
c3c0795c:	2463000c 	addiu	v1,v1,12
c3c07960:	24a50001 	addiu	a1,a1,1
c3c07964:	3c14c3c1 	lui	s4,0xc3c1
c3c07968:	2692e11c 	addiu	s2,s4,-7908
c3c0796c:	28a7001d 	slti	a3,a1,29
c3c07970:	14800006 	bnez	a0,0xc3c0798c
c3c07974:	01121021 	addu	v0,t0,s2
c3c07978:	8c510000 	lw	s1,0(v0)
c3c0797c:	122000c2 	beqz	s1,0xc3c07c88
c3c07980:	2508fff4 	addiu	t0,t0,-12
c3c07984:	2610ffff 	addiu	s0,s0,-1
c3c07988:	2a040007 	slti	a0,s0,7
c3c0798c:	38f60001 	xori	s6,a3,0x1
c3c07990:	00969024 	and	s2,a0,s6
c3c07994:	1240ffeb 	beqz	s2,0xc3c07944
c3c07998:	3c0fc3c1 	lui	t7,0xc3c1
c3c0799c:	0cf03085 	jal	0xc3c0c214
c3c079a0:	3c15c3c1 	lui	s5,0xc3c1
c3c079a4:	3c18c3c1 	lui	t8,0xc3c1
c3c079a8:	00408021 	move	s0,v0
c3c079ac:	2705c9dc 	addiu	a1,t8,-13860
c3c079b0:	26a4d538 	addiu	a0,s5,-10952
c3c079b4:	2406015c 	li	a2,348
c3c079b8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c079bc:	00000000 	nop
c3c079c0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c079c4:	02002021 	move	a0,s0
c3c079c8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c079cc:	00000000 	nop
c3c079d0:	2402000b 	li	v0,11
c3c079d4:	8fbf0034 	lw	ra,52(sp)
c3c079d8:	8fbe0030 	lw	s8,48(sp)
c3c079dc:	8fb7002c 	lw	s7,44(sp)
c3c079e0:	8fb60028 	lw	s6,40(sp)
c3c079e4:	8fb50024 	lw	s5,36(sp)
c3c079e8:	8fb40020 	lw	s4,32(sp)
c3c079ec:	8fb3001c 	lw	s3,28(sp)
c3c079f0:	8fb20018 	lw	s2,24(sp)
c3c079f4:	8fb10014 	lw	s1,20(sp)
c3c079f8:	8fb00010 	lw	s0,16(sp)
c3c079fc:	03e00008 	jr	ra
c3c07a00:	27bd0038 	addiu	sp,sp,56
c3c07a04:	90a40000 	lbu	a0,0(a1)
c3c07a08:	90b60002 	lbu	s6,2(a1)
c3c07a0c:	02c43021 	addu	a2,s6,a0
c3c07a10:	0086882a 	slt	s1,a0,a2
c3c07a14:	1220000e 	beqz	s1,0xc3c07a50
c3c07a18:	00041840 	sll	v1,a0,0x1
c3c07a1c:	00641021 	addu	v0,v1,a0
c3c07a20:	3c1fc3c1 	lui	ra,0xc3c1
c3c07a24:	0002c880 	sll	t9,v0,0x2
c3c07a28:	27f8e11c 	addiu	t8,ra,-7908
c3c07a2c:	03382821 	addu	a1,t9,t8
c3c07a30:	00c01821 	move	v1,a2
c3c07a34:	8ca60000 	lw	a2,0(a1)
c3c07a38:	10c0001f 	beqz	a2,0xc3c07ab8
c3c07a3c:	2513e2c0 	addiu	s3,t0,-7488
c3c07a40:	24840001 	addiu	a0,a0,1
c3c07a44:	0083382a 	slt	a3,a0,v1
c3c07a48:	14e0fffa 	bnez	a3,0xc3c07a34
c3c07a4c:	24a5000c 	addiu	a1,a1,12
c3c07a50:	0cf03085 	jal	0xc3c0c214
c3c07a54:	3c1ec3c1 	lui	s8,0xc3c1
c3c07a58:	3c17c3c1 	lui	s7,0xc3c1
c3c07a5c:	00408021 	move	s0,v0
c3c07a60:	27c5c9dc 	addiu	a1,s8,-13860
c3c07a64:	26e4d538 	addiu	a0,s7,-10952
c3c07a68:	24060128 	li	a2,296
c3c07a6c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c07a70:	00000000 	nop
c3c07a74:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c07a78:	02002021 	move	a0,s0
c3c07a7c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07a80:	00000000 	nop
c3c07a84:	24020003 	li	v0,3
c3c07a88:	8fbf0034 	lw	ra,52(sp)
c3c07a8c:	8fbe0030 	lw	s8,48(sp)
c3c07a90:	8fb7002c 	lw	s7,44(sp)
c3c07a94:	8fb60028 	lw	s6,40(sp)
c3c07a98:	8fb50024 	lw	s5,36(sp)
c3c07a9c:	8fb40020 	lw	s4,32(sp)
c3c07aa0:	8fb3001c 	lw	s3,28(sp)
c3c07aa4:	8fb20018 	lw	s2,24(sp)
c3c07aa8:	8fb10014 	lw	s1,20(sp)
c3c07aac:	8fb00010 	lw	s0,16(sp)
c3c07ab0:	03e00008 	jr	ra
c3c07ab4:	27bd0038 	addiu	sp,sp,56
c3c07ab8:	acb70000 	sw	s7,0(a1)
c3c07abc:	aca00008 	sw	zero,8(a1)
c3c07ac0:	02b34021 	addu	t0,s5,s3
c3c07ac4:	afc40000 	sw	a0,0(s8)
c3c07ac8:	91120001 	lbu	s2,1(t0)
c3c07acc:	8fb60048 	lw	s6,72(sp)
c3c07ad0:	265effff 	addiu	s8,s2,-1
c3c07ad4:	acb60004 	sw	s6,4(a1)
c3c07ad8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07adc:	a11e0001 	sb	s8,1(t0)
c3c07ae0:	00001021 	move	v0,zero
c3c07ae4:	8fbf0034 	lw	ra,52(sp)
c3c07ae8:	8fbe0030 	lw	s8,48(sp)
c3c07aec:	8fb7002c 	lw	s7,44(sp)
c3c07af0:	8fb60028 	lw	s6,40(sp)
c3c07af4:	8fb50024 	lw	s5,36(sp)
c3c07af8:	8fb40020 	lw	s4,32(sp)
c3c07afc:	8fb3001c 	lw	s3,28(sp)
c3c07b00:	8fb20018 	lw	s2,24(sp)
c3c07b04:	8fb10014 	lw	s1,20(sp)
c3c07b08:	8fb00010 	lw	s0,16(sp)
c3c07b0c:	03e00008 	jr	ra
c3c07b10:	27bd0038 	addiu	sp,sp,56
c3c07b14:	00a04021 	move	t0,a1
c3c07b18:	00003821 	move	a3,zero
c3c07b1c:	2524e2c0 	addiu	a0,t1,-7488
c3c07b20:	50e6000b 	beql	a3,a2,0xc3c07b50
c3c07b24:	24e70001 	addiu	a3,a3,1
c3c07b28:	90830000 	lbu	v1,0(a0)
c3c07b2c:	0103802a 	slt	s0,t0,v1
c3c07b30:	56000007 	bnezl	s0,0xc3c07b50
c3c07b34:	24e70001 	addiu	a3,a3,1
c3c07b38:	90820002 	lbu	v0,2(a0)
c3c07b3c:	0062f821 	addu	ra,v1,v0
c3c07b40:	011fc82a 	slt	t9,t0,ra
c3c07b44:	57200006 	bnezl	t9,0xc3c07b60
c3c07b48:	24040014 	li	a0,20
c3c07b4c:	24e70001 	addiu	a3,a3,1
c3c07b50:	28e30014 	slti	v1,a3,20
c3c07b54:	1460fff2 	bnez	v1,0xc3c07b20
c3c07b58:	24840003 	addiu	a0,a0,3
c3c07b5c:	24040014 	li	a0,20
c3c07b60:	10e40097 	beq	a3,a0,0xc3c07dc0
c3c07b64:	00077840 	sll	t7,a3,0x1
c3c07b68:	2536e2c0 	addiu	s6,t1,-7488
c3c07b6c:	01e74821 	addu	t1,t7,a3
c3c07b70:	01362821 	addu	a1,t1,s6
c3c07b74:	90ae0002 	lbu	t6,2(a1)
c3c07b78:	90ad0001 	lbu	t5,1(a1)
c3c07b7c:	25cbffff 	addiu	t3,t6,-1
c3c07b80:	25acffff 	addiu	t4,t5,-1
c3c07b84:	00e6502a 	slt	t2,a3,a2
c3c07b88:	a0ac0001 	sb	t4,1(a1)
c3c07b8c:	11400040 	beqz	t2,0xc3c07c90
c3c07b90:	a0ab0002 	sb	t3,2(a1)
c3c07b94:	24e50001 	addiu	a1,a3,1
c3c07b98:	00c5482a 	slt	t1,a2,a1
c3c07b9c:	1520000a 	bnez	t1,0xc3c07bc8
c3c07ba0:	0005a040 	sll	s4,a1,0x1
c3c07ba4:	02859821 	addu	s3,s4,a1
c3c07ba8:	02762021 	addu	a0,s3,s6
c3c07bac:	90900000 	lbu	s0,0(a0)
c3c07bb0:	24a50001 	addiu	a1,a1,1
c3c07bb4:	2618ffff 	addiu	t8,s0,-1
c3c07bb8:	00c5882a 	slt	s1,a2,a1
c3c07bbc:	a0980000 	sb	t8,0(a0)
c3c07bc0:	1220fffa 	beqz	s1,0xc3c07bac
c3c07bc4:	24840003 	addiu	a0,a0,3
c3c07bc8:	02b62021 	addu	a0,s5,s6
c3c07bcc:	90870000 	lbu	a3,0(a0)
c3c07bd0:	2903001d 	slti	v1,t0,29
c3c07bd4:	24e6ffff 	addiu	a2,a3,-1
c3c07bd8:	00c8102a 	slt	v0,a2,t0
c3c07bdc:	385f0001 	xori	ra,v0,0x1
c3c07be0:	03e3c824 	and	t9,ra,v1
c3c07be4:	13200018 	beqz	t9,0xc3c07c48
c3c07be8:	00085840 	sll	t3,t0,0x1
c3c07bec:	01682821 	addu	a1,t3,t0
c3c07bf0:	00055080 	sll	t2,a1,0x2
c3c07bf4:	00809821 	move	s3,a0
c3c07bf8:	01528821 	addu	s1,t2,s2
c3c07bfc:	8e39000c 	lw	t9,12(s1)
c3c07c00:	8e300010 	lw	s0,16(s1)
c3c07c04:	8e380014 	lw	t8,20(s1)
c3c07c08:	25140001 	addiu	s4,t0,1
c3c07c0c:	ae390000 	sw	t9,0(s1)
c3c07c10:	ae300004 	sw	s0,4(s1)
c3c07c14:	ae380008 	sw	t8,8(s1)
c3c07c18:	310500ff 	andi	a1,t0,0xff
c3c07c1c:	0cf03058 	jal	0xc3c0c160 <stub_OSTaskChangePrio>
c3c07c20:	328400ff 	andi	a0,s4,0xff
c3c07c24:	92690000 	lbu	t1,0(s3)
c3c07c28:	2a8d001d 	slti	t5,s4,29
c3c07c2c:	252fffff 	addiu	t7,t1,-1
c3c07c30:	01f4702a 	slt	t6,t7,s4
c3c07c34:	39cc0001 	xori	t4,t6,0x1
c3c07c38:	018d2024 	and	a0,t4,t5
c3c07c3c:	02804021 	move	t0,s4
c3c07c40:	1480ffee 	bnez	a0,0xc3c07bfc
c3c07c44:	2631000c 	addiu	s1,s1,12
c3c07c48:	02b6a021 	addu	s4,s5,s6
c3c07c4c:	92960002 	lbu	s6,2(s4)
c3c07c50:	00081040 	sll	v0,t0,0x1
c3c07c54:	00488821 	addu	s1,v0,t0
c3c07c58:	00119880 	sll	s3,s1,0x2
c3c07c5c:	26d00001 	addiu	s0,s6,1
c3c07c60:	a2900002 	sb	s0,2(s4)
c3c07c64:	0272a821 	addu	s5,s3,s2
c3c07c68:	aeb70000 	sw	s7,0(s5)
c3c07c6c:	8fb70048 	lw	s7,72(sp)
c3c07c70:	aea00008 	sw	zero,8(s5)
c3c07c74:	aeb70004 	sw	s7,4(s5)
c3c07c78:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07c7c:	afc80000 	sw	t0,0(s8)
c3c07c80:	1000ff98 	b	0xc3c07ae4
c3c07c84:	00001021 	move	v0,zero
c3c07c88:	1000ffa3 	b	0xc3c07b18
c3c07c8c:	02004021 	move	t0,s0
c3c07c90:	00c7882a 	slt	s1,a2,a3
c3c07c94:	56200005 	bnezl	s1,0xc3c07cac
c3c07c98:	01361021 	addu	v0,t1,s6
c3c07c9c:	1000000c 	b	0xc3c07cd0
c3c07ca0:	00085840 	sll	t3,t0,0x1
c3c07ca4:	00a74821 	addu	t1,a1,a3
c3c07ca8:	01361021 	addu	v0,t1,s6
c3c07cac:	904a0000 	lbu	t2,0(v0)
c3c07cb0:	24e7ffff 	addiu	a3,a3,-1
c3c07cb4:	25430001 	addiu	v1,t2,1
c3c07cb8:	00c7f82a 	slt	ra,a2,a3
c3c07cbc:	00072840 	sll	a1,a3,0x1
c3c07cc0:	17e0fff8 	bnez	ra,0xc3c07ca4
c3c07cc4:	a0430000 	sb	v1,0(v0)
c3c07cc8:	00a74821 	addu	t1,a1,a3
c3c07ccc:	00085840 	sll	t3,t0,0x1
c3c07cd0:	01682821 	addu	a1,t3,t0
c3c07cd4:	00053880 	sll	a3,a1,0x2
c3c07cd8:	0136a021 	addu	s4,t1,s6
c3c07cdc:	00f28021 	addu	s0,a3,s2
c3c07ce0:	1000000a 	b	0xc3c07d0c
c3c07ce4:	02b69821 	addu	s3,s5,s6
c3c07ce8:	8e0efff4 	lw	t6,-12(s0)
c3c07cec:	8e0dfff8 	lw	t5,-8(s0)
c3c07cf0:	8e0cfffc 	lw	t4,-4(s0)
c3c07cf4:	ae0e0000 	sw	t6,0(s0)
c3c07cf8:	ae0d0004 	sw	t5,4(s0)
c3c07cfc:	0cf03058 	jal	0xc3c0c160 <stub_OSTaskChangePrio>
c3c07d00:	ae0c0008 	sw	t4,8(s0)
c3c07d04:	2610fff4 	addiu	s0,s0,-12
c3c07d08:	02204021 	move	t0,s1
c3c07d0c:	92790000 	lbu	t9,0(s3)
c3c07d10:	929f0002 	lbu	ra,2(s4)
c3c07d14:	2918001d 	slti	t8,t0,29
c3c07d18:	033f2021 	addu	a0,t9,ra
c3c07d1c:	0088482a 	slt	t1,a0,t0
c3c07d20:	2511ffff 	addiu	s1,t0,-1
c3c07d24:	01387824 	and	t7,t1,t8
c3c07d28:	310500ff 	andi	a1,t0,0xff
c3c07d2c:	15e0ffee 	bnez	t7,0xc3c07ce8
c3c07d30:	322400ff 	andi	a0,s1,0xff
c3c07d34:	1000ffc5 	b	0xc3c07c4c
c3c07d38:	02b6a021 	addu	s4,s5,s6
c3c07d3c:	0cf03085 	jal	0xc3c0c214
c3c07d40:	00000000 	nop
c3c07d44:	3c09c3c1 	lui	t1,0xc3c1
c3c07d48:	3c08c3c1 	lui	t0,0xc3c1
c3c07d4c:	2504d1fc 	addiu	a0,t0,-11780
c3c07d50:	2525c9dc 	addiu	a1,t1,-13860
c3c07d54:	24060100 	li	a2,256
c3c07d58:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c07d5c:	00408021 	move	s0,v0
c3c07d60:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c07d64:	02002021 	move	a0,s0
c3c07d68:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07d6c:	00000000 	nop
c3c07d70:	1000ff18 	b	0xc3c079d4
c3c07d74:	24020016 	li	v0,22
c3c07d78:	0cf03085 	jal	0xc3c0c214
c3c07d7c:	00000000 	nop
c3c07d80:	3c0bc3c1 	lui	t3,0xc3c1
c3c07d84:	3c0ac3c1 	lui	t2,0xc3c1
c3c07d88:	00408021 	move	s0,v0
c3c07d8c:	2565c9dc 	addiu	a1,t3,-13860
c3c07d90:	2544d660 	addiu	a0,t2,-10656
c3c07d94:	1000ff08 	b	0xc3c079b8
c3c07d98:	24060106 	li	a2,262
c3c07d9c:	0cf03085 	jal	0xc3c0c214
c3c07da0:	00000000 	nop
c3c07da4:	3c05c3c1 	lui	a1,0xc3c1
c3c07da8:	3c09c3c1 	lui	t1,0xc3c1
c3c07dac:	00408021 	move	s0,v0
c3c07db0:	24a5c9dc 	addiu	a1,a1,-13860
c3c07db4:	2524d538 	addiu	a0,t1,-10952
c3c07db8:	1000ff2c 	b	0xc3c07a6c
c3c07dbc:	24060135 	li	a2,309
c3c07dc0:	0cf03085 	jal	0xc3c0c214
c3c07dc4:	00000000 	nop
c3c07dc8:	3c07c3c1 	lui	a3,0xc3c1
c3c07dcc:	3c06c3c1 	lui	a2,0xc3c1
c3c07dd0:	24e4d538 	addiu	a0,a3,-10952
c3c07dd4:	24c5c9dc 	addiu	a1,a2,-13860
c3c07dd8:	0040b821 	move	s7,v0
c3c07ddc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c07de0:	24060174 	li	a2,372
c3c07de4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c07de8:	02e02021 	move	a0,s7
c3c07dec:	1000ff26 	b	0xc3c07a88
c3c07df0:	24020003 	li	v0,3

c3c07df4 <_kernel_free_sysprio>:
c3c07df4:	27bdffe8 	addiu	sp,sp,-24
c3c07df8:	afb00010 	sw	s0,16(sp)
c3c07dfc:	afbf0014 	sw	ra,20(sp)
c3c07e00:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c07e04:	00808021 	move	s0,a0
c3c07e08:	2603fff9 	addiu	v1,s0,-7
c3c07e0c:	2c620016 	sltiu	v0,v1,22
c3c07e10:	10400034 	beqz	v0,0xc3c07ee4
c3c07e14:	3c1fc3c1 	lui	ra,0xc3c1
c3c07e18:	27e7e2c0 	addiu	a3,ra,-7488
c3c07e1c:	00002021 	move	a0,zero
c3c07e20:	90e30000 	lbu	v1,0(a3)
c3c07e24:	24840001 	addiu	a0,a0,1
c3c07e28:	0203102a 	slt	v0,s0,v1
c3c07e2c:	14400006 	bnez	v0,0xc3c07e48
c3c07e30:	28850014 	slti	a1,a0,20
c3c07e34:	90e60002 	lbu	a2,2(a3)
c3c07e38:	00664021 	addu	t0,v1,a2
c3c07e3c:	0208182a 	slt	v1,s0,t0
c3c07e40:	14600015 	bnez	v1,0xc3c07e98
c3c07e44:	3c06c3c1 	lui	a2,0xc3c1
c3c07e48:	14a0fff5 	bnez	a1,0xc3c07e20
c3c07e4c:	24e70003 	addiu	a3,a3,3
c3c07e50:	0cf03085 	jal	0xc3c0c214
c3c07e54:	00000000 	nop
c3c07e58:	3c07c3c1 	lui	a3,0xc3c1
c3c07e5c:	3c04c3c1 	lui	a0,0xc3c1
c3c07e60:	2485c9f4 	addiu	a1,a0,-13836
c3c07e64:	00408021 	move	s0,v0
c3c07e68:	24e4d538 	addiu	a0,a3,-10952
c3c07e6c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c07e70:	240601e2 	li	a2,482
c3c07e74:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c07e78:	02002021 	move	a0,s0
c3c07e7c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07e80:	00000000 	nop
c3c07e84:	8fbf0014 	lw	ra,20(sp)
c3c07e88:	8fb00010 	lw	s0,16(sp)
c3c07e8c:	24020003 	li	v0,3
c3c07e90:	03e00008 	jr	ra
c3c07e94:	27bd0018 	addiu	sp,sp,24
c3c07e98:	0010c840 	sll	t9,s0,0x1
c3c07e9c:	90ec0001 	lbu	t4,1(a3)
c3c07ea0:	8ccbe004 	lw	t3,-8188(a2)
c3c07ea4:	0330c021 	addu	t8,t9,s0
c3c07ea8:	3c0fc3c1 	lui	t7,0xc3c1
c3c07eac:	00186880 	sll	t5,t8,0x2
c3c07eb0:	25eee11c 	addiu	t6,t7,-7908
c3c07eb4:	01ae4021 	addu	t0,t5,t6
c3c07eb8:	258a0001 	addiu	t2,t4,1
c3c07ebc:	25690001 	addiu	t1,t3,1
c3c07ec0:	a0ea0001 	sb	t2,1(a3)
c3c07ec4:	acc9e004 	sw	t1,-8188(a2)
c3c07ec8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07ecc:	ad000000 	sw	zero,0(t0)
c3c07ed0:	8fbf0014 	lw	ra,20(sp)
c3c07ed4:	8fb00010 	lw	s0,16(sp)
c3c07ed8:	00001021 	move	v0,zero
c3c07edc:	03e00008 	jr	ra
c3c07ee0:	27bd0018 	addiu	sp,sp,24
c3c07ee4:	0cf03085 	jal	0xc3c0c214
c3c07ee8:	00000000 	nop
c3c07eec:	3c05c3c1 	lui	a1,0xc3c1
c3c07ef0:	3c04c3c1 	lui	a0,0xc3c1
c3c07ef4:	00408021 	move	s0,v0
c3c07ef8:	24a5c9f4 	addiu	a1,a1,-13836
c3c07efc:	240601cc 	li	a2,460
c3c07f00:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c07f04:	2484d1fc 	addiu	a0,a0,-11780
c3c07f08:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c07f0c:	02002021 	move	a0,s0
c3c07f10:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07f14:	00000000 	nop
c3c07f18:	8fbf0014 	lw	ra,20(sp)
c3c07f1c:	8fb00010 	lw	s0,16(sp)
c3c07f20:	24020016 	li	v0,22
c3c07f24:	03e00008 	jr	ra
c3c07f28:	27bd0018 	addiu	sp,sp,24
c3c07f2c:	27bdffd0 	addiu	sp,sp,-48
c3c07f30:	afb10024 	sw	s1,36(sp)
c3c07f34:	00808821 	move	s1,a0
c3c07f38:	afbf0028 	sw	ra,40(sp)
c3c07f3c:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c07f40:	afb00020 	sw	s0,32(sp)
c3c07f44:	02202021 	move	a0,s1
c3c07f48:	0cf01e0f 	jal	0xc3c0783c <libc_sys_api_0b>
c3c07f4c:	27a50018 	addiu	a1,sp,24
c3c07f50:	14400010 	bnez	v0,0xc3c07f94
c3c07f54:	8fac0018 	lw	t4,24(sp)
c3c07f58:	3c09c3c1 	lui	t1,0xc3c1
c3c07f5c:	000c5840 	sll	t3,t4,0x1
c3c07f60:	016c5021 	addu	t2,t3,t4
c3c07f64:	000a3880 	sll	a3,t2,0x2
c3c07f68:	2528e11c 	addiu	t0,t1,-7908
c3c07f6c:	00e81821 	addu	v1,a3,t0
c3c07f70:	24060001 	li	a2,1
c3c07f74:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07f78:	ac660008 	sw	a2,8(v1)
c3c07f7c:	00001021 	move	v0,zero
c3c07f80:	8fbf0028 	lw	ra,40(sp)
c3c07f84:	8fb10024 	lw	s1,36(sp)
c3c07f88:	8fb00020 	lw	s0,32(sp)
c3c07f8c:	03e00008 	jr	ra
c3c07f90:	27bd0030 	addiu	sp,sp,48
c3c07f94:	0cf03085 	jal	0xc3c0c214
c3c07f98:	00000000 	nop
c3c07f9c:	3c05c3c1 	lui	a1,0xc3c1
c3c07fa0:	3c04c3c1 	lui	a0,0xc3c1
c3c07fa4:	24a5ca0c 	addiu	a1,a1,-13812
c3c07fa8:	3227ffff 	andi	a3,s1,0xffff
c3c07fac:	240601ef 	li	a2,495
c3c07fb0:	00408021 	move	s0,v0
c3c07fb4:	2484d55c 	addiu	a0,a0,-10916
c3c07fb8:	00111402 	srl	v0,s1,0x10
c3c07fbc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c07fc0:	afa20010 	sw	v0,16(sp)
c3c07fc4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c07fc8:	02002021 	move	a0,s0
c3c07fcc:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c07fd0:	00000000 	nop
c3c07fd4:	1000ffea 	b	0xc3c07f80
c3c07fd8:	2402ffff 	li	v0,-1
c3c07fdc:	27bdffc0 	addiu	sp,sp,-64
c3c07fe0:	afb10034 	sw	s1,52(sp)
c3c07fe4:	00808821 	move	s1,a0
c3c07fe8:	afbf003c 	sw	ra,60(sp)
c3c07fec:	afb20038 	sw	s2,56(sp)
c3c07ff0:	afb00030 	sw	s0,48(sp)
c3c07ff4:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c07ff8:	00a09021 	move	s2,a1
c3c07ffc:	02202021 	move	a0,s1
c3c08000:	0cf01e0f 	jal	0xc3c0783c <libc_sys_api_0b>
c3c08004:	27a50028 	addiu	a1,sp,40
c3c08008:	02402021 	move	a0,s2
c3c0800c:	1440002b 	bnez	v0,0xc3c080bc
c3c08010:	27a5002c 	addiu	a1,sp,44
c3c08014:	0cf01e0f 	jal	0xc3c0783c <libc_sys_api_0b>
c3c08018:	00000000 	nop
c3c0801c:	14400039 	bnez	v0,0xc3c08104
c3c08020:	00000000 	nop
c3c08024:	93a40028 	lbu	a0,40(sp)
c3c08028:	0cf03058 	jal	0xc3c0c160 <stub_OSTaskChangePrio>
c3c0802c:	93a5002c 	lbu	a1,44(sp)
c3c08030:	8fa50028 	lw	a1,40(sp)
c3c08034:	8fbf002c 	lw	ra,44(sp)
c3c08038:	00052040 	sll	a0,a1,0x1
c3c0803c:	001fc840 	sll	t9,ra,0x1
c3c08040:	00859021 	addu	s2,a0,a1
c3c08044:	033f8821 	addu	s1,t9,ra
c3c08048:	3c18c3c1 	lui	t8,0xc3c1
c3c0804c:	270fe11c 	addiu	t7,t8,-7908
c3c08050:	00127080 	sll	t6,s2,0x2
c3c08054:	00118080 	sll	s0,s1,0x2
c3c08058:	020f5021 	addu	t2,s0,t7
c3c0805c:	01cf5821 	addu	t3,t6,t7
c3c08060:	8d670000 	lw	a3,0(t3)
c3c08064:	8d680004 	lw	t0,4(t3)
c3c08068:	8d690008 	lw	t1,8(t3)
c3c0806c:	8d4d0000 	lw	t5,0(t2)
c3c08070:	8d460004 	lw	a2,4(t2)
c3c08074:	8d4c0008 	lw	t4,8(t2)
c3c08078:	ad6d0000 	sw	t5,0(t3)
c3c0807c:	ad6c0008 	sw	t4,8(t3)
c3c08080:	ad660004 	sw	a2,4(t3)
c3c08084:	ad490008 	sw	t1,8(t2)
c3c08088:	ad470000 	sw	a3,0(t2)
c3c0808c:	ad480004 	sw	t0,4(t2)
c3c08090:	afa70018 	sw	a3,24(sp)
c3c08094:	afa8001c 	sw	t0,28(sp)
c3c08098:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0809c:	afa90020 	sw	t1,32(sp)
c3c080a0:	00001021 	move	v0,zero
c3c080a4:	8fbf003c 	lw	ra,60(sp)
c3c080a8:	8fb20038 	lw	s2,56(sp)
c3c080ac:	8fb10034 	lw	s1,52(sp)
c3c080b0:	8fb00030 	lw	s0,48(sp)
c3c080b4:	03e00008 	jr	ra
c3c080b8:	27bd0040 	addiu	sp,sp,64
c3c080bc:	0cf03085 	jal	0xc3c0c214
c3c080c0:	00000000 	nop
c3c080c4:	3c05c3c1 	lui	a1,0xc3c1
c3c080c8:	3c04c3c1 	lui	a0,0xc3c1
c3c080cc:	00408021 	move	s0,v0
c3c080d0:	24a5ca24 	addiu	a1,a1,-13788
c3c080d4:	3227ffff 	andi	a3,s1,0xffff
c3c080d8:	2484d55c 	addiu	a0,a0,-10916
c3c080dc:	24060201 	li	a2,513
c3c080e0:	00111402 	srl	v0,s1,0x10
c3c080e4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c080e8:	afa20010 	sw	v0,16(sp)
c3c080ec:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c080f0:	02002021 	move	a0,s0
c3c080f4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c080f8:	00000000 	nop
c3c080fc:	1000ffe9 	b	0xc3c080a4
c3c08100:	2402ffff 	li	v0,-1
c3c08104:	0cf03085 	jal	0xc3c0c214
c3c08108:	00000000 	nop
c3c0810c:	00408021 	move	s0,v0
c3c08110:	3c03c3c1 	lui	v1,0xc3c1
c3c08114:	3c02c3c1 	lui	v0,0xc3c1
c3c08118:	2444d55c 	addiu	a0,v0,-10916
c3c0811c:	2465ca24 	addiu	a1,v1,-13788
c3c08120:	3247ffff 	andi	a3,s2,0xffff
c3c08124:	24060208 	li	a2,520
c3c08128:	1000ffee 	b	0xc3c080e4
c3c0812c:	00121402 	srl	v0,s2,0x10

c3c08130 <atexit>:
c3c08130:	27bdffd8 	addiu	sp,sp,-40
c3c08134:	afb20020 	sw	s2,32(sp)
c3c08138:	00809021 	move	s2,a0
c3c0813c:	27a40010 	addiu	a0,sp,16
c3c08140:	afbf0024 	sw	ra,36(sp)
c3c08144:	afb1001c 	sw	s1,28(sp)
c3c08148:	0cf01397 	jal	0xc3c04e5c <libc_sys_api_63>
c3c0814c:	afb00018 	sw	s0,24(sp)
c3c08150:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c08154:	8fb00010 	lw	s0,16(sp)
c3c08158:	3211ffff 	andi	s1,s0,0xffff
c3c0815c:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c08160:	02202021 	move	a0,s1
c3c08164:	10400027 	beqz	v0,0xc3c08204
c3c08168:	00402021 	move	a0,v0
c3c0816c:	8c4300e8 	lw	v1,232(v0)
c3c08170:	2862000a 	slti	v0,v1,10
c3c08174:	10400005 	beqz	v0,0xc3c0818c
c3c08178:	00033880 	sll	a3,v1,0x2
c3c0817c:	8c860004 	lw	a2,4(a0)
c3c08180:	00e42821 	addu	a1,a3,a0
c3c08184:	10c00015 	beqz	a2,0xc3c081dc
c3c08188:	24630001 	addiu	v1,v1,1
c3c0818c:	0cf03085 	jal	0xc3c0c214
c3c08190:	00000000 	nop
c3c08194:	3c08c3c1 	lui	t0,0xc3c1
c3c08198:	3c03c3c1 	lui	v1,0xc3c1
c3c0819c:	2464d7c4 	addiu	a0,v1,-10300
c3c081a0:	2505ca3c 	addiu	a1,t0,-13764
c3c081a4:	24060044 	li	a2,68
c3c081a8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c081ac:	00408821 	move	s1,v0
c3c081b0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c081b4:	02202021 	move	a0,s1
c3c081b8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c081bc:	00000000 	nop
c3c081c0:	2402ffff 	li	v0,-1
c3c081c4:	8fbf0024 	lw	ra,36(sp)
c3c081c8:	8fb20020 	lw	s2,32(sp)
c3c081cc:	8fb1001c 	lw	s1,28(sp)
c3c081d0:	8fb00018 	lw	s0,24(sp)
c3c081d4:	03e00008 	jr	ra
c3c081d8:	27bd0028 	addiu	sp,sp,40
c3c081dc:	acb200c0 	sw	s2,192(a1)
c3c081e0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c081e4:	ac8300e8 	sw	v1,232(a0)
c3c081e8:	8fbf0024 	lw	ra,36(sp)
c3c081ec:	8fb20020 	lw	s2,32(sp)
c3c081f0:	8fb1001c 	lw	s1,28(sp)
c3c081f4:	8fb00018 	lw	s0,24(sp)
c3c081f8:	00001021 	move	v0,zero
c3c081fc:	03e00008 	jr	ra
c3c08200:	27bd0028 	addiu	sp,sp,40
c3c08204:	0cf03085 	jal	0xc3c0c214
c3c08208:	00000000 	nop
c3c0820c:	3c05c3c1 	lui	a1,0xc3c1
c3c08210:	3c04c3c1 	lui	a0,0xc3c1
c3c08214:	24a5ca3c 	addiu	a1,a1,-13764
c3c08218:	02203821 	move	a3,s1
c3c0821c:	2406003e 	li	a2,62
c3c08220:	00409021 	move	s2,v0
c3c08224:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c08228:	2484d484 	addiu	a0,a0,-11132
c3c0822c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c08230:	02402021 	move	a0,s2
c3c08234:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c08238:	00000000 	nop
c3c0823c:	1000ffe1 	b	0xc3c081c4
c3c08240:	24020003 	li	v0,3

c3c08244 <execl>:
c3c08244:	27bdffc0 	addiu	sp,sp,-64
c3c08248:	afb00038 	sw	s0,56(sp)
c3c0824c:	afbf003c 	sw	ra,60(sp)
c3c08250:	00808021 	move	s0,a0
c3c08254:	afa60048 	sw	a2,72(sp)
c3c08258:	afa7004c 	sw	a3,76(sp)
c3c0825c:	afa50010 	sw	a1,16(sp)
c3c08260:	afa50044 	sw	a1,68(sp)
c3c08264:	27a40048 	addiu	a0,sp,72
c3c08268:	27a30014 	addiu	v1,sp,20
c3c0826c:	24840004 	addiu	a0,a0,4
c3c08270:	8c82fffc 	lw	v0,-4(a0)
c3c08274:	ac620000 	sw	v0,0(v1)
c3c08278:	1440fffc 	bnez	v0,0xc3c0826c
c3c0827c:	24630004 	addiu	v1,v1,4
c3c08280:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c08284:	00000000 	nop
c3c08288:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c0828c:	00402021 	move	a0,v0
c3c08290:	10400009 	beqz	v0,0xc3c082b8
c3c08294:	00000000 	nop
c3c08298:	8c46005c 	lw	a2,92(v0)
c3c0829c:	02002021 	move	a0,s0
c3c082a0:	0cf0210a 	jal	0xc3c08428 <execve>
c3c082a4:	27a50010 	addiu	a1,sp,16
c3c082a8:	8fbf003c 	lw	ra,60(sp)
c3c082ac:	8fb00038 	lw	s0,56(sp)
c3c082b0:	03e00008 	jr	ra
c3c082b4:	27bd0040 	addiu	sp,sp,64
c3c082b8:	0cf03085 	jal	0xc3c0c214
c3c082bc:	00000000 	nop
c3c082c0:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c082c4:	00408021 	move	s0,v0
c3c082c8:	3c04c3c1 	lui	a0,0xc3c1
c3c082cc:	3c05c3c1 	lui	a1,0xc3c1
c3c082d0:	2484d484 	addiu	a0,a0,-11132
c3c082d4:	24a5ca44 	addiu	a1,a1,-13756
c3c082d8:	00403821 	move	a3,v0
c3c082dc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c082e0:	2406006d 	li	a2,109
c3c082e4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c082e8:	02002021 	move	a0,s0
c3c082ec:	8fbf003c 	lw	ra,60(sp)
c3c082f0:	8fb00038 	lw	s0,56(sp)
c3c082f4:	24020003 	li	v0,3
c3c082f8:	03e00008 	jr	ra
c3c082fc:	27bd0040 	addiu	sp,sp,64

c3c08300 <execle>:
c3c08300:	27bdffc0 	addiu	sp,sp,-64
c3c08304:	afa60048 	sw	a2,72(sp)
c3c08308:	afbf0038 	sw	ra,56(sp)
c3c0830c:	afa7004c 	sw	a3,76(sp)
c3c08310:	afa50010 	sw	a1,16(sp)
c3c08314:	afa50044 	sw	a1,68(sp)
c3c08318:	27a60048 	addiu	a2,sp,72
c3c0831c:	27a30014 	addiu	v1,sp,20
c3c08320:	24c60004 	addiu	a2,a2,4
c3c08324:	8cc2fffc 	lw	v0,-4(a2)
c3c08328:	ac620000 	sw	v0,0(v1)
c3c0832c:	1440fffc 	bnez	v0,0xc3c08320
c3c08330:	24630004 	addiu	v1,v1,4
c3c08334:	8cc60000 	lw	a2,0(a2)
c3c08338:	0cf0210a 	jal	0xc3c08428 <execve>
c3c0833c:	27a50010 	addiu	a1,sp,16
c3c08340:	8fbf0038 	lw	ra,56(sp)
c3c08344:	03e00008 	jr	ra
c3c08348:	27bd0040 	addiu	sp,sp,64

c3c0834c <execlp>:
c3c0834c:	27bdffc0 	addiu	sp,sp,-64
c3c08350:	afa50010 	sw	a1,16(sp)
c3c08354:	afa50044 	sw	a1,68(sp)
c3c08358:	afbf0038 	sw	ra,56(sp)
c3c0835c:	afa60048 	sw	a2,72(sp)
c3c08360:	afa7004c 	sw	a3,76(sp)
c3c08364:	27a50048 	addiu	a1,sp,72
c3c08368:	27a30014 	addiu	v1,sp,20
c3c0836c:	24a50004 	addiu	a1,a1,4
c3c08370:	8ca2fffc 	lw	v0,-4(a1)
c3c08374:	ac620000 	sw	v0,0(v1)
c3c08378:	1440fffc 	bnez	v0,0xc3c0836c
c3c0837c:	24630004 	addiu	v1,v1,4
c3c08380:	0cf0211f 	jal	0xc3c0847c <execvp>
c3c08384:	27a50010 	addiu	a1,sp,16
c3c08388:	8fbf0038 	lw	ra,56(sp)
c3c0838c:	03e00008 	jr	ra
c3c08390:	27bd0040 	addiu	sp,sp,64

c3c08394 <execv>:
c3c08394:	27bdffe0 	addiu	sp,sp,-32
c3c08398:	afbf0018 	sw	ra,24(sp)
c3c0839c:	afb10014 	sw	s1,20(sp)
c3c083a0:	afb00010 	sw	s0,16(sp)
c3c083a4:	00a08821 	move	s1,a1
c3c083a8:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c083ac:	00808021 	move	s0,a0
c3c083b0:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c083b4:	00402021 	move	a0,v0
c3c083b8:	02002021 	move	a0,s0
c3c083bc:	10400007 	beqz	v0,0xc3c083dc
c3c083c0:	02202821 	move	a1,s1
c3c083c4:	8c46005c 	lw	a2,92(v0)
c3c083c8:	8fbf0018 	lw	ra,24(sp)
c3c083cc:	8fb10014 	lw	s1,20(sp)
c3c083d0:	8fb00010 	lw	s0,16(sp)
c3c083d4:	08f0210a 	j	0xc3c08428 <execve>
c3c083d8:	27bd0020 	addiu	sp,sp,32
c3c083dc:	0cf03085 	jal	0xc3c0c214
c3c083e0:	00000000 	nop
c3c083e4:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c083e8:	00408821 	move	s1,v0
c3c083ec:	3c04c3c1 	lui	a0,0xc3c1
c3c083f0:	3c05c3c1 	lui	a1,0xc3c1
c3c083f4:	2484d484 	addiu	a0,a0,-11132
c3c083f8:	24a5ca4c 	addiu	a1,a1,-13748
c3c083fc:	00403821 	move	a3,v0
c3c08400:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c08404:	24060059 	li	a2,89
c3c08408:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0840c:	02202021 	move	a0,s1
c3c08410:	8fbf0018 	lw	ra,24(sp)
c3c08414:	8fb10014 	lw	s1,20(sp)
c3c08418:	8fb00010 	lw	s0,16(sp)
c3c0841c:	24020003 	li	v0,3
c3c08420:	03e00008 	jr	ra
c3c08424:	27bd0020 	addiu	sp,sp,32

c3c08428 <execve>:
c3c08428:	27bdffe8 	addiu	sp,sp,-24
c3c0842c:	afb00010 	sw	s0,16(sp)
c3c08430:	afbf0014 	sw	ra,20(sp)
c3c08434:	0cf03064 	jal	0xc3c0c190 <stub__execve>
c3c08438:	00000000 	nop
c3c0843c:	00408021 	move	s0,v0
c3c08440:	06000005 	bltz	s0,0xc3c08458
c3c08444:	00001021 	move	v0,zero
c3c08448:	8fbf0014 	lw	ra,20(sp)
c3c0844c:	8fb00010 	lw	s0,16(sp)
c3c08450:	03e00008 	jr	ra
c3c08454:	27bd0018 	addiu	sp,sp,24
c3c08458:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0845c:	00000000 	nop
c3c08460:	00101823 	negu	v1,s0
c3c08464:	8fbf0014 	lw	ra,20(sp)
c3c08468:	8fb00010 	lw	s0,16(sp)
c3c0846c:	ac430000 	sw	v1,0(v0)
c3c08470:	27bd0018 	addiu	sp,sp,24
c3c08474:	03e00008 	jr	ra
c3c08478:	2402ffff 	li	v0,-1

c3c0847c <execvp>:
c3c0847c:	27bdfbd0 	addiu	sp,sp,-1072
c3c08480:	afb3041c 	sw	s3,1052(sp)
c3c08484:	00809821 	move	s3,a0
c3c08488:	3c04c3c1 	lui	a0,0xc3c1
c3c0848c:	2484d7f0 	addiu	a0,a0,-10256
c3c08490:	afb40420 	sw	s4,1056(sp)
c3c08494:	afb00410 	sw	s0,1040(sp)
c3c08498:	afbf0428 	sw	ra,1064(sp)
c3c0849c:	afb50424 	sw	s5,1060(sp)
c3c084a0:	afb20418 	sw	s2,1048(sp)
c3c084a4:	afb10414 	sw	s1,1044(sp)
c3c084a8:	0cf02255 	jal	0xc3c08954 <libc_sys_api_19>
c3c084ac:	00a0a021 	move	s4,a1
c3c084b0:	10400085 	beqz	v0,0xc3c086c8
c3c084b4:	00408021 	move	s0,v0
c3c084b8:	02602021 	move	a0,s3
c3c084bc:	0cf02ead 	jal	0xc3c0bab4
c3c084c0:	2405002f 	li	a1,47
c3c084c4:	1440006f 	bnez	v0,0xc3c08684
c3c084c8:	3c05c3c1 	lui	a1,0xc3c1
c3c084cc:	92050000 	lbu	a1,0(s0)
c3c084d0:	7c051420 	seb	v0,a1
c3c084d4:	10400032 	beqz	v0,0xc3c085a0
c3c084d8:	27b20010 	addiu	s2,sp,16
c3c084dc:	2411003a 	li	s1,58
c3c084e0:	3c15c3c1 	lui	s5,0xc3c1
c3c084e4:	02403021 	move	a2,s2
c3c084e8:	1040000b 	beqz	v0,0xc3c08518
c3c084ec:	02002021 	move	a0,s0
c3c084f0:	10510009 	beq	v0,s1,0xc3c08518
c3c084f4:	00a01821 	move	v1,a1
c3c084f8:	a0c30000 	sb	v1,0(a2)
c3c084fc:	24840001 	addiu	a0,a0,1
c3c08500:	90830000 	lbu	v1,0(a0)
c3c08504:	7c031420 	seb	v0,v1
c3c08508:	10400003 	beqz	v0,0xc3c08518
c3c0850c:	24c60001 	addiu	a2,a2,1
c3c08510:	5451fffa 	bnel	v0,s1,0xc3c084fc
c3c08514:	a0c30000 	sb	v1,0(a2)
c3c08518:	a0c00000 	sb	zero,0(a2)
c3c0851c:	83a20010 	lb	v0,16(sp)
c3c08520:	14400037 	bnez	v0,0xc3c08600
c3c08524:	00000000 	nop
c3c08528:	27a40010 	addiu	a0,sp,16
c3c0852c:	02602821 	move	a1,s3
c3c08530:	0cf02ec9 	jal	0xc3c0bb24
c3c08534:	24060400 	li	a2,1024
c3c08538:	27a40010 	addiu	a0,sp,16
c3c0853c:	0cf020e5 	jal	0xc3c08394 <execv>
c3c08540:	02802821 	move	a1,s4
c3c08544:	2409ffff 	li	t1,-1
c3c08548:	14490041 	bne	v0,t1,0xc3c08650
c3c0854c:	00002021 	move	a0,zero
c3c08550:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c08554:	00000000 	nop
c3c08558:	8c4b0000 	lw	t3,0(v0)
c3c0855c:	240a0002 	li	t2,2
c3c08560:	516a0004 	beql	t3,t2,0xc3c08574
c3c08564:	92050000 	lbu	a1,0(s0)
c3c08568:	10000065 	b	0xc3c08700
c3c0856c:	00000000 	nop
c3c08570:	92050000 	lbu	a1,0(s0)
c3c08574:	7c052420 	seb	a0,a1
c3c08578:	3899003a 	xori	t9,a0,0x3a
c3c0857c:	0019c02b 	sltu	t8,zero,t9
c3c08580:	0004782b 	sltu	t7,zero,a0
c3c08584:	01f87024 	and	t6,t7,t8
c3c08588:	55c0fff9 	bnezl	t6,0xc3c08570
c3c0858c:	26100001 	addiu	s0,s0,1
c3c08590:	50910039 	beql	a0,s1,0xc3c08678
c3c08594:	26100001 	addiu	s0,s0,1
c3c08598:	1480ffd2 	bnez	a0,0xc3c084e4
c3c0859c:	00801021 	move	v0,a0
c3c085a0:	0cf03085 	jal	0xc3c0c214
c3c085a4:	3c12c3c1 	lui	s2,0xc3c1
c3c085a8:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c085ac:	00408021 	move	s0,v0
c3c085b0:	3c11c3c1 	lui	s1,0xc3c1
c3c085b4:	8c470000 	lw	a3,0(v0)
c3c085b8:	2644d80c 	addiu	a0,s2,-10228
c3c085bc:	2625ca54 	addiu	a1,s1,-13740
c3c085c0:	240600aa 	li	a2,170
c3c085c4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c085c8:	00000000 	nop
c3c085cc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c085d0:	02002021 	move	a0,s0
c3c085d4:	2404ffff 	li	a0,-1
c3c085d8:	8fbf0428 	lw	ra,1064(sp)
c3c085dc:	8fb50424 	lw	s5,1060(sp)
c3c085e0:	8fb40420 	lw	s4,1056(sp)
c3c085e4:	8fb3041c 	lw	s3,1052(sp)
c3c085e8:	8fb20418 	lw	s2,1048(sp)
c3c085ec:	8fb10414 	lw	s1,1044(sp)
c3c085f0:	8fb00410 	lw	s0,1040(sp)
c3c085f4:	00801021 	move	v0,a0
c3c085f8:	03e00008 	jr	ra
c3c085fc:	27bd0430 	addiu	sp,sp,1072
c3c08600:	0cf02f13 	jal	0xc3c0bc4c
c3c08604:	27a40010 	addiu	a0,sp,16
c3c08608:	00524021 	addu	t0,v0,s2
c3c0860c:	8107ffff 	lb	a3,-1(t0)
c3c08610:	2406002f 	li	a2,47
c3c08614:	10e6ffc4 	beq	a3,a2,0xc3c08528
c3c08618:	02402021 	move	a0,s2
c3c0861c:	26a5d808 	addiu	a1,s5,-10232
c3c08620:	0cf02ec9 	jal	0xc3c0bb24
c3c08624:	24060400 	li	a2,1024
c3c08628:	27a40010 	addiu	a0,sp,16
c3c0862c:	02602821 	move	a1,s3
c3c08630:	0cf02ec9 	jal	0xc3c0bb24
c3c08634:	24060400 	li	a2,1024
c3c08638:	27a40010 	addiu	a0,sp,16
c3c0863c:	0cf020e5 	jal	0xc3c08394 <execv>
c3c08640:	02802821 	move	a1,s4
c3c08644:	2409ffff 	li	t1,-1
c3c08648:	1049ffc1 	beq	v0,t1,0xc3c08550
c3c0864c:	00002021 	move	a0,zero
c3c08650:	8fbf0428 	lw	ra,1064(sp)
c3c08654:	8fb50424 	lw	s5,1060(sp)
c3c08658:	8fb40420 	lw	s4,1056(sp)
c3c0865c:	8fb3041c 	lw	s3,1052(sp)
c3c08660:	8fb20418 	lw	s2,1048(sp)
c3c08664:	8fb10414 	lw	s1,1044(sp)
c3c08668:	8fb00410 	lw	s0,1040(sp)
c3c0866c:	00801021 	move	v0,a0
c3c08670:	03e00008 	jr	ra
c3c08674:	27bd0430 	addiu	sp,sp,1072
c3c08678:	92050000 	lbu	a1,0(s0)
c3c0867c:	1000ffc6 	b	0xc3c08598
c3c08680:	7c052420 	seb	a0,a1
c3c08684:	24a5d7f8 	addiu	a1,a1,-10248
c3c08688:	27a40010 	addiu	a0,sp,16
c3c0868c:	0cf02ef9 	jal	0xc3c0bbe4
c3c08690:	24060400 	li	a2,1024
c3c08694:	02602021 	move	a0,s3
c3c08698:	0cf02f2c 	jal	0xc3c0bcb0
c3c0869c:	2405002f 	li	a1,47
c3c086a0:	10400022 	beqz	v0,0xc3c0872c
c3c086a4:	00402821 	move	a1,v0
c3c086a8:	27a40010 	addiu	a0,sp,16
c3c086ac:	0cf02ec9 	jal	0xc3c0bb24
c3c086b0:	24060400 	li	a2,1024
c3c086b4:	27a40010 	addiu	a0,sp,16
c3c086b8:	0cf020e5 	jal	0xc3c08394 <execv>
c3c086bc:	02802821 	move	a1,s4
c3c086c0:	1040ffc5 	beqz	v0,0xc3c085d8
c3c086c4:	00002021 	move	a0,zero
c3c086c8:	02602021 	move	a0,s3
c3c086cc:	0cf020e5 	jal	0xc3c08394 <execv>
c3c086d0:	02802821 	move	a1,s4
c3c086d4:	00402021 	move	a0,v0
c3c086d8:	8fbf0428 	lw	ra,1064(sp)
c3c086dc:	8fb50424 	lw	s5,1060(sp)
c3c086e0:	8fb40420 	lw	s4,1056(sp)
c3c086e4:	8fb3041c 	lw	s3,1052(sp)
c3c086e8:	8fb20418 	lw	s2,1048(sp)
c3c086ec:	8fb10414 	lw	s1,1044(sp)
c3c086f0:	8fb00410 	lw	s0,1040(sp)
c3c086f4:	00801021 	move	v0,a0
c3c086f8:	03e00008 	jr	ra
c3c086fc:	27bd0430 	addiu	sp,sp,1072
c3c08700:	0cf03085 	jal	0xc3c0c214
c3c08704:	00000000 	nop
c3c08708:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0870c:	00408021 	move	s0,v0
c3c08710:	8c470000 	lw	a3,0(v0)
c3c08714:	3c0dc3c1 	lui	t5,0xc3c1
c3c08718:	3c0cc3c1 	lui	t4,0xc3c1
c3c0871c:	25a4d80c 	addiu	a0,t5,-10228
c3c08720:	2585ca54 	addiu	a1,t4,-13740
c3c08724:	1000ffa7 	b	0xc3c085c4
c3c08728:	24060098 	li	a2,152
c3c0872c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c08730:	00000000 	nop
c3c08734:	24030002 	li	v1,2
c3c08738:	2404ffff 	li	a0,-1
c3c0873c:	1000ffa6 	b	0xc3c085d8
c3c08740:	ac430000 	sw	v1,0(v0)
c3c08744:	27bdffc8 	addiu	sp,sp,-56
c3c08748:	27a40010 	addiu	a0,sp,16
c3c0874c:	afbf0030 	sw	ra,48(sp)
c3c08750:	afb5002c 	sw	s5,44(sp)
c3c08754:	afb40028 	sw	s4,40(sp)
c3c08758:	afb30024 	sw	s3,36(sp)
c3c0875c:	afb1001c 	sw	s1,28(sp)
c3c08760:	afb20020 	sw	s2,32(sp)
c3c08764:	0cf01397 	jal	0xc3c04e5c <libc_sys_api_63>
c3c08768:	afb00018 	sw	s0,24(sp)
c3c0876c:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c08770:	8fb40010 	lw	s4,16(sp)
c3c08774:	3295ffff 	andi	s5,s4,0xffff
c3c08778:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c0877c:	02a02021 	move	a0,s5
c3c08780:	00408821 	move	s1,v0
c3c08784:	1040002d 	beqz	v0,0xc3c0883c
c3c08788:	00009821 	move	s3,zero
c3c0878c:	8c4200e8 	lw	v0,232(v0)
c3c08790:	18400010 	blez	v0,0xc3c087d4
c3c08794:	00009021 	move	s2,zero
c3c08798:	8e2300c0 	lw	v1,192(s1)
c3c0879c:	1060000d 	beqz	v1,0xc3c087d4
c3c087a0:	02201821 	move	v1,s1
c3c087a4:	02208021 	move	s0,s1
c3c087a8:	8c6600c0 	lw	a2,192(v1)
c3c087ac:	00c0f809 	jalr	a2
c3c087b0:	26520001 	addiu	s2,s2,1
c3c087b4:	8e2500e8 	lw	a1,232(s1)
c3c087b8:	26100004 	addiu	s0,s0,4
c3c087bc:	0245202a 	slt	a0,s2,a1
c3c087c0:	10800004 	beqz	a0,0xc3c087d4
c3c087c4:	02001821 	move	v1,s0
c3c087c8:	8e0700c0 	lw	a3,192(s0)
c3c087cc:	54e0fff7 	bnezl	a3,0xc3c087ac
c3c087d0:	8c6600c0 	lw	a2,192(v1)
c3c087d4:	8e230000 	lw	v1,0(s1)
c3c087d8:	54600008 	bnezl	v1,0xc3c087fc
c3c087dc:	8c680008 	lw	t0,8(v1)
c3c087e0:	10000010 	b	0xc3c08824
c3c087e4:	02a02021 	move	a0,s5
c3c087e8:	00609821 	move	s3,v1
c3c087ec:	8c630000 	lw	v1,0(v1)
c3c087f0:	10600009 	beqz	v1,0xc3c08818
c3c087f4:	ae230000 	sw	v1,0(s1)
c3c087f8:	8c680008 	lw	t0,8(v1)
c3c087fc:	1114fffa 	beq	t0,s4,0xc3c087e8
c3c08800:	01002021 	move	a0,t0
c3c08804:	0cf02831 	jal	0xc3c0a0c4
c3c08808:	00000000 	nop
c3c0880c:	8e230000 	lw	v1,0(s1)
c3c08810:	5460fffa 	bnezl	v1,0xc3c087fc
c3c08814:	8c680008 	lw	t0,8(v1)
c3c08818:	56600001 	bnezl	s3,0xc3c08820
c3c0881c:	ae600000 	sw	zero,0(s3)
c3c08820:	02a02021 	move	a0,s5
c3c08824:	0cf02622 	jal	0xc3c09888
c3c08828:	ae330000 	sw	s3,0(s1)
c3c0882c:	0cf01ae3 	jal	0xc3c06b8c
c3c08830:	00000000 	nop
c3c08834:	0cf0239e 	jal	0xc3c08e78 <__kernel_release_envp>
c3c08838:	02a02021 	move	a0,s5
c3c0883c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c08840:	00000000 	nop
c3c08844:	8fbf0030 	lw	ra,48(sp)
c3c08848:	8fb5002c 	lw	s5,44(sp)
c3c0884c:	8fb40028 	lw	s4,40(sp)
c3c08850:	8fb30024 	lw	s3,36(sp)
c3c08854:	8fb20020 	lw	s2,32(sp)
c3c08858:	8fb1001c 	lw	s1,28(sp)
c3c0885c:	8fb00018 	lw	s0,24(sp)
c3c08860:	03e00008 	jr	ra
c3c08864:	27bd0038 	addiu	sp,sp,56

c3c08868 <exit>:
c3c08868:	27bdffd0 	addiu	sp,sp,-48
c3c0886c:	afb30024 	sw	s3,36(sp)
c3c08870:	00809821 	move	s3,a0
c3c08874:	27a40010 	addiu	a0,sp,16
c3c08878:	afbf0028 	sw	ra,40(sp)
c3c0887c:	afb20020 	sw	s2,32(sp)
c3c08880:	afb1001c 	sw	s1,28(sp)
c3c08884:	0cf01397 	jal	0xc3c04e5c <libc_sys_api_63>
c3c08888:	afb00018 	sw	s0,24(sp)
c3c0888c:	8fb20010 	lw	s2,16(sp)
c3c08890:	3251ffff 	andi	s1,s2,0xffff
c3c08894:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c08898:	02202021 	move	a0,s1
c3c0889c:	1040001f 	beqz	v0,0xc3c0891c
c3c088a0:	00408021 	move	s0,v0
c3c088a4:	3c02c3c1 	lui	v0,0xc3c1
c3c088a8:	24458744 	addiu	a1,v0,-30908
c3c088ac:	0cf0137f 	jal	0xc3c04dfc <libc_sys_api_67>
c3c088b0:	26040004 	addiu	a0,s0,4
c3c088b4:	14400013 	bnez	v0,0xc3c08904
c3c088b8:	3c0bc3c1 	lui	t3,0xc3c1
c3c088bc:	8d6ae2fc 	lw	t2,-7428(t3)
c3c088c0:	0140f809 	jalr	t2
c3c088c4:	02202021 	move	a0,s1
c3c088c8:	8e070068 	lw	a3,104(s0)
c3c088cc:	326900ff 	andi	t1,s3,0xff
c3c088d0:	00094200 	sll	t0,t1,0x8
c3c088d4:	00e83025 	or	a2,a3,t0
c3c088d8:	34c3007f 	ori	v1,a2,0x7f
c3c088dc:	ae030068 	sw	v1,104(s0)
c3c088e0:	0cf02831 	jal	0xc3c0a0c4
c3c088e4:	02402021 	move	a0,s2
c3c088e8:	8fbf0028 	lw	ra,40(sp)
c3c088ec:	8fb30024 	lw	s3,36(sp)
c3c088f0:	8fb20020 	lw	s2,32(sp)
c3c088f4:	8fb1001c 	lw	s1,28(sp)
c3c088f8:	8fb00018 	lw	s0,24(sp)
c3c088fc:	03e00008 	jr	ra
c3c08900:	27bd0030 	addiu	sp,sp,48
c3c08904:	0cf03013 	jal	0xc3c0c04c <stub_OSTimeDly>
c3c08908:	24040001 	li	a0,1
c3c0890c:	0cf03013 	jal	0xc3c0c04c <stub_OSTimeDly>
c3c08910:	24040001 	li	a0,1
c3c08914:	1000fffb 	b	0xc3c08904
c3c08918:	00000000 	nop
c3c0891c:	0cf03085 	jal	0xc3c0c214
c3c08920:	00000000 	nop
c3c08924:	3c04c3c1 	lui	a0,0xc3c1
c3c08928:	3c05c3c1 	lui	a1,0xc3c1
c3c0892c:	00408021 	move	s0,v0
c3c08930:	2484d484 	addiu	a0,a0,-11132
c3c08934:	24a5ca5c 	addiu	a1,a1,-13732
c3c08938:	02203821 	move	a3,s1
c3c0893c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c08940:	24060095 	li	a2,149
c3c08944:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c08948:	02002021 	move	a0,s0
c3c0894c:	1000ffe7 	b	0xc3c088ec
c3c08950:	8fbf0028 	lw	ra,40(sp)

c3c08954 <libc_sys_api_19>:
c3c08954:	27bdffe0 	addiu	sp,sp,-32
c3c08958:	00802821 	move	a1,a0
c3c0895c:	27a60010 	addiu	a2,sp,16
c3c08960:	afbf0018 	sw	ra,24(sp)
c3c08964:	0cf024dc 	jal	0xc3c09370
c3c08968:	00002021 	move	a0,zero
c3c0896c:	8fbf0018 	lw	ra,24(sp)
c3c08970:	03e00008 	jr	ra
c3c08974:	27bd0020 	addiu	sp,sp,32

c3c08978 <libc_sys_api_16>:
c3c08978:	08f02388 	j	0xc3c08e20 <libc_sys_api_25>
c3c0897c:	00000000 	nop

c3c08980 <libc_sys_api_1a>:
c3c08980:	00802821 	move	a1,a0
c3c08984:	08f026b3 	j	0xc3c09acc
c3c08988:	00002021 	move	a0,zero

c3c0898c <libc_sys_api_1b>:
c3c0898c:	27bdffe0 	addiu	sp,sp,-32
c3c08990:	afbf001c 	sw	ra,28(sp)
c3c08994:	afb20018 	sw	s2,24(sp)
c3c08998:	afb10014 	sw	s1,20(sp)
c3c0899c:	00c09021 	move	s2,a2
c3c089a0:	00a08821 	move	s1,a1
c3c089a4:	afb00010 	sw	s0,16(sp)
c3c089a8:	0cf02390 	jal	0xc3c08e40 <libc_sys_api_23>
c3c089ac:	00808021 	move	s0,a0
c3c089b0:	00402021 	move	a0,v0
c3c089b4:	02002821 	move	a1,s0
c3c089b8:	02203021 	move	a2,s1
c3c089bc:	02403821 	move	a3,s2
c3c089c0:	8fbf001c 	lw	ra,28(sp)
c3c089c4:	8fb20018 	lw	s2,24(sp)
c3c089c8:	8fb10014 	lw	s1,20(sp)
c3c089cc:	8fb00010 	lw	s0,16(sp)
c3c089d0:	08f0273c 	j	0xc3c09cf0
c3c089d4:	27bd0020 	addiu	sp,sp,32

c3c089d8 <libc_sys_api_1c>:
c3c089d8:	27bdffe8 	addiu	sp,sp,-24
c3c089dc:	afbf0014 	sw	ra,20(sp)
c3c089e0:	afb00010 	sw	s0,16(sp)
c3c089e4:	0cf02390 	jal	0xc3c08e40 <libc_sys_api_23>
c3c089e8:	00808021 	move	s0,a0
c3c089ec:	00402021 	move	a0,v0
c3c089f0:	02002821 	move	a1,s0
c3c089f4:	8fbf0014 	lw	ra,20(sp)
c3c089f8:	8fb00010 	lw	s0,16(sp)
c3c089fc:	08f0289d 	j	0xc3c0a274
c3c08a00:	27bd0018 	addiu	sp,sp,24

c3c08a04 <libc_sys_api_17>:
c3c08a04:	00802821 	move	a1,a0
c3c08a08:	00003021 	move	a2,zero
c3c08a0c:	08f02285 	j	0xc3c08a14 <waitpid>
c3c08a10:	2404ffff 	li	a0,-1

c3c08a14 <waitpid>:
c3c08a14:	27bdffc8 	addiu	sp,sp,-56
c3c08a18:	afb3001c 	sw	s3,28(sp)
c3c08a1c:	00809821 	move	s3,a0
c3c08a20:	afb20018 	sw	s2,24(sp)
c3c08a24:	2e620001 	sltiu	v0,s3,1
c3c08a28:	00809021 	move	s2,a0
c3c08a2c:	2884ffff 	slti	a0,a0,-1
c3c08a30:	00821825 	or	v1,a0,v0
c3c08a34:	afbe0030 	sw	s8,48(sp)
c3c08a38:	afb60028 	sw	s6,40(sp)
c3c08a3c:	afb40020 	sw	s4,32(sp)
c3c08a40:	afb00010 	sw	s0,16(sp)
c3c08a44:	afbf0034 	sw	ra,52(sp)
c3c08a48:	afb7002c 	sw	s7,44(sp)
c3c08a4c:	afb50024 	sw	s5,36(sp)
c3c08a50:	afb10014 	sw	s1,20(sp)
c3c08a54:	00a0f021 	move	s8,a1
c3c08a58:	00c08021 	move	s0,a2
c3c08a5c:	0000a021 	move	s4,zero
c3c08a60:	146000a6 	bnez	v1,0xc3c08cfc
c3c08a64:	0000b021 	move	s6,zero
c3c08a68:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c08a6c:	00000000 	nop
c3c08a70:	2408ffff 	li	t0,-1
c3c08a74:	52680037 	beql	s3,t0,0xc3c08b54
c3c08a78:	32150001 	andi	s5,s0,0x1
c3c08a7c:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c08a80:	00000000 	nop
c3c08a84:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c08a88:	00402021 	move	a0,v0
c3c08a8c:	104000d3 	beqz	v0,0xc3c08ddc
c3c08a90:	00408821 	move	s1,v0
c3c08a94:	8c440058 	lw	a0,88(v0)
c3c08a98:	18800009 	blez	a0,0xc3c08ac0
c3c08a9c:	00008021 	move	s0,zero
c3c08aa0:	00401821 	move	v1,v0
c3c08aa4:	8c750018 	lw	s5,24(v1)
c3c08aa8:	12b3008f 	beq	s5,s3,0xc3c08ce8
c3c08aac:	24630004 	addiu	v1,v1,4
c3c08ab0:	26100001 	addiu	s0,s0,1
c3c08ab4:	0204b02a 	slt	s6,s0,a0
c3c08ab8:	56c0fffb 	bnezl	s6,0xc3c08aa8
c3c08abc:	8c750018 	lw	s5,24(v1)
c3c08ac0:	109000b6 	beq	a0,s0,0xc3c08d9c
c3c08ac4:	00000000 	nop
c3c08ac8:	1280000f 	beqz	s4,0xc3c08b08
c3c08acc:	00000000 	nop
c3c08ad0:	8e980000 	lw	t8,0(s4)
c3c08ad4:	13000046 	beqz	t8,0xc3c08bf0
c3c08ad8:	00000000 	nop
c3c08adc:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c08ae0:	00000000 	nop
c3c08ae4:	0cf03013 	jal	0xc3c0c04c <stub_OSTimeDly>
c3c08ae8:	24040005 	li	a0,5
c3c08aec:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c08af0:	00000000 	nop
c3c08af4:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c08af8:	02602021 	move	a0,s3
c3c08afc:	0040a021 	move	s4,v0
c3c08b00:	5680fff4 	bnezl	s4,0xc3c08ad4
c3c08b04:	8e980000 	lw	t8,0(s4)
c3c08b08:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c08b0c:	00000000 	nop
c3c08b10:	241f000a 	li	ra,10
c3c08b14:	ac5f0000 	sw	ra,0(v0)
c3c08b18:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c08b1c:	00000000 	nop
c3c08b20:	2402ffff 	li	v0,-1
c3c08b24:	8fbf0034 	lw	ra,52(sp)
c3c08b28:	8fbe0030 	lw	s8,48(sp)
c3c08b2c:	8fb7002c 	lw	s7,44(sp)
c3c08b30:	8fb60028 	lw	s6,40(sp)
c3c08b34:	8fb50024 	lw	s5,36(sp)
c3c08b38:	8fb40020 	lw	s4,32(sp)
c3c08b3c:	8fb3001c 	lw	s3,28(sp)
c3c08b40:	8fb20018 	lw	s2,24(sp)
c3c08b44:	8fb10014 	lw	s1,20(sp)
c3c08b48:	8fb00010 	lw	s0,16(sp)
c3c08b4c:	03e00008 	jr	ra
c3c08b50:	27bd0038 	addiu	sp,sp,56
c3c08b54:	24170001 	li	s7,1
c3c08b58:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c08b5c:	00000000 	nop
c3c08b60:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c08b64:	00402021 	move	a0,v0
c3c08b68:	10400074 	beqz	v0,0xc3c08d3c
c3c08b6c:	00409021 	move	s2,v0
c3c08b70:	8c420058 	lw	v0,88(v0)
c3c08b74:	1040ffe4 	beqz	v0,0xc3c08b08
c3c08b78:	00000000 	nop
c3c08b7c:	18400010 	blez	v0,0xc3c08bc0
c3c08b80:	00008821 	move	s1,zero
c3c08b84:	02408021 	move	s0,s2
c3c08b88:	8e130018 	lw	s3,24(s0)
c3c08b8c:	26100004 	addiu	s0,s0,4
c3c08b90:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c08b94:	02602021 	move	a0,s3
c3c08b98:	10400041 	beqz	v0,0xc3c08ca0
c3c08b9c:	0040a021 	move	s4,v0
c3c08ba0:	8c490000 	lw	t1,0(v0)
c3c08ba4:	51200006 	beqzl	t1,0xc3c08bc0
c3c08ba8:	24160001 	li	s6,1
c3c08bac:	8e4b0058 	lw	t3,88(s2)
c3c08bb0:	26310001 	addiu	s1,s1,1
c3c08bb4:	022b502a 	slt	t2,s1,t3
c3c08bb8:	5540fff4 	bnezl	t2,0xc3c08b8c
c3c08bbc:	8e130018 	lw	s3,24(s0)
c3c08bc0:	12d7006f 	beq	s6,s7,0xc3c08d80
c3c08bc4:	00116880 	sll	t5,s1,0x2
c3c08bc8:	16a00070 	bnez	s5,0xc3c08d8c
c3c08bcc:	00000000 	nop
c3c08bd0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c08bd4:	00000000 	nop
c3c08bd8:	0cf03013 	jal	0xc3c0c04c <stub_OSTimeDly>
c3c08bdc:	24040005 	li	a0,5
c3c08be0:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c08be4:	00000000 	nop
c3c08be8:	1000ffdb 	b	0xc3c08b58
c3c08bec:	00000000 	nop
c3c08bf0:	1280ffc5 	beqz	s4,0xc3c08b08
c3c08bf4:	00000000 	nop
c3c08bf8:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c08bfc:	8e930008 	lw	s3,8(s4)
c3c08c00:	00402821 	move	a1,v0
c3c08c04:	0cf01c15 	jal	0xc3c07054 <__kernel_remove_sub_from_parent>
c3c08c08:	02402021 	move	a0,s2
c3c08c0c:	8e820058 	lw	v0,88(s4)
c3c08c10:	1840000a 	blez	v0,0xc3c08c3c
c3c08c14:	00008821 	move	s1,zero
c3c08c18:	02808021 	move	s0,s4
c3c08c1c:	8e040018 	lw	a0,24(s0)
c3c08c20:	0cf01be5 	jal	0xc3c06f94 <__kernel_insert_sub_to_parent>
c3c08c24:	2405000a 	li	a1,10
c3c08c28:	8e860058 	lw	a2,88(s4)
c3c08c2c:	26310001 	addiu	s1,s1,1
c3c08c30:	0226282a 	slt	a1,s1,a2
c3c08c34:	14a0fff9 	bnez	a1,0xc3c08c1c
c3c08c38:	26100004 	addiu	s0,s0,4
c3c08c3c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c08c40:	00000000 	nop
c3c08c44:	13c00003 	beqz	s8,0xc3c08c54
c3c08c48:	00000000 	nop
c3c08c4c:	8e870068 	lw	a3,104(s4)
c3c08c50:	afc70000 	sw	a3,0(s8)
c3c08c54:	0cf02547 	jal	0xc3c0951c
c3c08c58:	02402021 	move	a0,s2
c3c08c5c:	0cf01c5c 	jal	0xc3c07170 <__kernel_release_pid>
c3c08c60:	02402021 	move	a0,s2
c3c08c64:	0cf03067 	jal	0xc3c0c19c <stub__exit>
c3c08c68:	02602021 	move	a0,s3
c3c08c6c:	02401021 	move	v0,s2
c3c08c70:	8fbf0034 	lw	ra,52(sp)
c3c08c74:	8fbe0030 	lw	s8,48(sp)
c3c08c78:	8fb7002c 	lw	s7,44(sp)
c3c08c7c:	8fb60028 	lw	s6,40(sp)
c3c08c80:	8fb50024 	lw	s5,36(sp)
c3c08c84:	8fb40020 	lw	s4,32(sp)
c3c08c88:	8fb3001c 	lw	s3,28(sp)
c3c08c8c:	8fb20018 	lw	s2,24(sp)
c3c08c90:	8fb10014 	lw	s1,20(sp)
c3c08c94:	8fb00010 	lw	s0,16(sp)
c3c08c98:	03e00008 	jr	ra
c3c08c9c:	27bd0038 	addiu	sp,sp,56
c3c08ca0:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c08ca4:	24100003 	li	s0,3
c3c08ca8:	0cf03085 	jal	0xc3c0c214
c3c08cac:	ac500000 	sw	s0,0(v0)
c3c08cb0:	3c04c3c1 	lui	a0,0xc3c1
c3c08cb4:	3c03c3c1 	lui	v1,0xc3c1
c3c08cb8:	00408021 	move	s0,v0
c3c08cbc:	2485ca64 	addiu	a1,a0,-13724
c3c08cc0:	02603821 	move	a3,s3
c3c08cc4:	2464d484 	addiu	a0,v1,-11132
c3c08cc8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c08ccc:	24060106 	li	a2,262
c3c08cd0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c08cd4:	02002021 	move	a0,s0
c3c08cd8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c08cdc:	00000000 	nop
c3c08ce0:	1000ff90 	b	0xc3c08b24
c3c08ce4:	2402ffff 	li	v0,-1
c3c08ce8:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c08cec:	02602021 	move	a0,s3
c3c08cf0:	8e240058 	lw	a0,88(s1)
c3c08cf4:	1000ff72 	b	0xc3c08ac0
c3c08cf8:	0040a021 	move	s4,v0
c3c08cfc:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c08d00:	00000000 	nop
c3c08d04:	24070001 	li	a3,1
c3c08d08:	0cf03085 	jal	0xc3c0c214
c3c08d0c:	ac470000 	sw	a3,0(v0)
c3c08d10:	3c06c3c1 	lui	a2,0xc3c1
c3c08d14:	3c05c3c1 	lui	a1,0xc3c1
c3c08d18:	00408021 	move	s0,v0
c3c08d1c:	24c4d830 	addiu	a0,a2,-10192
c3c08d20:	24a5ca64 	addiu	a1,a1,-13724
c3c08d24:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c08d28:	240600d7 	li	a2,215
c3c08d2c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c08d30:	02002021 	move	a0,s0
c3c08d34:	1000ff7b 	b	0xc3c08b24
c3c08d38:	2402ffff 	li	v0,-1
c3c08d3c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c08d40:	241e0003 	li	s8,3
c3c08d44:	0cf03085 	jal	0xc3c0c214
c3c08d48:	ac5e0000 	sw	s8,0(v0)
c3c08d4c:	00408021 	move	s0,v0
c3c08d50:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c08d54:	3c13c3c1 	lui	s3,0xc3c1
c3c08d58:	3c19c3c1 	lui	t9,0xc3c1
c3c08d5c:	2664d484 	addiu	a0,s3,-11132
c3c08d60:	2725ca64 	addiu	a1,t9,-13724
c3c08d64:	00403821 	move	a3,v0
c3c08d68:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c08d6c:	240600e9 	li	a2,233
c3c08d70:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c08d74:	02002021 	move	a0,s0
c3c08d78:	1000ffd7 	b	0xc3c08cd8
c3c08d7c:	00000000 	nop
c3c08d80:	01b26021 	addu	t4,t5,s2
c3c08d84:	1000ff9c 	b	0xc3c08bf8
c3c08d88:	8d920018 	lw	s2,24(t4)
c3c08d8c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c08d90:	00000000 	nop
c3c08d94:	1000ff63 	b	0xc3c08b24
c3c08d98:	00001021 	move	v0,zero
c3c08d9c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c08da0:	2417000a 	li	s7,10
c3c08da4:	0cf03085 	jal	0xc3c0c214
c3c08da8:	ac570000 	sw	s7,0(v0)
c3c08dac:	3c14c3c1 	lui	s4,0xc3c1
c3c08db0:	3c12c3c1 	lui	s2,0xc3c1
c3c08db4:	00408021 	move	s0,v0
c3c08db8:	2644d854 	addiu	a0,s2,-10156
c3c08dbc:	2685ca64 	addiu	a1,s4,-13724
c3c08dc0:	02603821 	move	a3,s3
c3c08dc4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c08dc8:	24060146 	li	a2,326
c3c08dcc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c08dd0:	02002021 	move	a0,s0
c3c08dd4:	1000ffc0 	b	0xc3c08cd8
c3c08dd8:	00000000 	nop
c3c08ddc:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c08de0:	24110003 	li	s1,3
c3c08de4:	0cf03085 	jal	0xc3c0c214
c3c08de8:	ac510000 	sw	s1,0(v0)
c3c08dec:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c08df0:	00408021 	move	s0,v0
c3c08df4:	3c0fc3c1 	lui	t7,0xc3c1
c3c08df8:	3c0ec3c1 	lui	t6,0xc3c1
c3c08dfc:	25c4d484 	addiu	a0,t6,-11132
c3c08e00:	25e5ca64 	addiu	a1,t7,-13724
c3c08e04:	00403821 	move	a3,v0
c3c08e08:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c08e0c:	24060133 	li	a2,307
c3c08e10:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c08e14:	02002021 	move	a0,s0
c3c08e18:	1000ffaf 	b	0xc3c08cd8
c3c08e1c:	00000000 	nop

c3c08e20 <libc_sys_api_25>:
c3c08e20:	27bdffe0 	addiu	sp,sp,-32
c3c08e24:	afbf0018 	sw	ra,24(sp)
c3c08e28:	0cf01daf 	jal	0xc3c076bc <libc_sys_api_09>
c3c08e2c:	27a40010 	addiu	a0,sp,16
c3c08e30:	8fa20010 	lw	v0,16(sp)
c3c08e34:	8fbf0018 	lw	ra,24(sp)
c3c08e38:	03e00008 	jr	ra
c3c08e3c:	27bd0020 	addiu	sp,sp,32

c3c08e40 <libc_sys_api_23>:
c3c08e40:	27bdffe8 	addiu	sp,sp,-24
c3c08e44:	afbf0010 	sw	ra,16(sp)
c3c08e48:	0cf024ae 	jal	0xc3c092b8 <libc_sys_api_22>
c3c08e4c:	00000000 	nop
c3c08e50:	00401821 	move	v1,v0
c3c08e54:	3c02c3c1 	lui	v0,0xc3c1
c3c08e58:	10600002 	beqz	v1,0xc3c08e64
c3c08e5c:	2442e2a8 	addiu	v0,v0,-7512
c3c08e60:	24620044 	addiu	v0,v1,68
c3c08e64:	8fbf0010 	lw	ra,16(sp)
c3c08e68:	03e00008 	jr	ra
c3c08e6c:	27bd0018 	addiu	sp,sp,24

c3c08e70 <libc_sys_api_24>:
c3c08e70:	08f02390 	j	0xc3c08e40 <libc_sys_api_23>
c3c08e74:	00000000 	nop

c3c08e78 <__kernel_release_envp>:
c3c08e78:	27bdffe0 	addiu	sp,sp,-32
c3c08e7c:	afb20018 	sw	s2,24(sp)
c3c08e80:	00809021 	move	s2,a0
c3c08e84:	afbf001c 	sw	ra,28(sp)
c3c08e88:	afb10014 	sw	s1,20(sp)
c3c08e8c:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c08e90:	afb00010 	sw	s0,16(sp)
c3c08e94:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c08e98:	02402021 	move	a0,s2
c3c08e9c:	1040002e 	beqz	v0,0xc3c08f58
c3c08ea0:	00408821 	move	s1,v0
c3c08ea4:	0cf00999 	jal	0xc3c02664
c3c08ea8:	8c440064 	lw	a0,100(v0)
c3c08eac:	8e240060 	lw	a0,96(s1)
c3c08eb0:	54800019 	bnezl	a0,0xc3c08f18
c3c08eb4:	8c820000 	lw	v0,0(a0)
c3c08eb8:	8e24005c 	lw	a0,92(s1)
c3c08ebc:	10800011 	beqz	a0,0xc3c08f04
c3c08ec0:	8fbf001c 	lw	ra,28(sp)
c3c08ec4:	8c870000 	lw	a3,0(a0)
c3c08ec8:	10e0000b 	beqz	a3,0xc3c08ef8
c3c08ecc:	00008021 	move	s0,zero
c3c08ed0:	00801021 	move	v0,a0
c3c08ed4:	8c440000 	lw	a0,0(v0)
c3c08ed8:	0cf00999 	jal	0xc3c02664
c3c08edc:	26100001 	addiu	s0,s0,1
c3c08ee0:	8e24005c 	lw	a0,92(s1)
c3c08ee4:	00104880 	sll	t1,s0,0x2
c3c08ee8:	01241021 	addu	v0,t1,a0
c3c08eec:	8c480000 	lw	t0,0(v0)
c3c08ef0:	5500fff9 	bnezl	t0,0xc3c08ed8
c3c08ef4:	8c440000 	lw	a0,0(v0)
c3c08ef8:	0cf00999 	jal	0xc3c02664
c3c08efc:	00000000 	nop
c3c08f00:	8fbf001c 	lw	ra,28(sp)
c3c08f04:	8fb20018 	lw	s2,24(sp)
c3c08f08:	8fb10014 	lw	s1,20(sp)
c3c08f0c:	8fb00010 	lw	s0,16(sp)
c3c08f10:	08f0303d 	j	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c08f14:	27bd0020 	addiu	sp,sp,32
c3c08f18:	1040000b 	beqz	v0,0xc3c08f48
c3c08f1c:	00008021 	move	s0,zero
c3c08f20:	00801021 	move	v0,a0
c3c08f24:	8c440000 	lw	a0,0(v0)
c3c08f28:	0cf00999 	jal	0xc3c02664
c3c08f2c:	26100001 	addiu	s0,s0,1
c3c08f30:	8e240060 	lw	a0,96(s1)
c3c08f34:	00103080 	sll	a2,s0,0x2
c3c08f38:	00c41021 	addu	v0,a2,a0
c3c08f3c:	8c430000 	lw	v1,0(v0)
c3c08f40:	5460fff9 	bnezl	v1,0xc3c08f28
c3c08f44:	8c440000 	lw	a0,0(v0)
c3c08f48:	0cf00999 	jal	0xc3c02664
c3c08f4c:	00000000 	nop
c3c08f50:	1000ffda 	b	0xc3c08ebc
c3c08f54:	8e24005c 	lw	a0,92(s1)
c3c08f58:	0cf03085 	jal	0xc3c0c214
c3c08f5c:	00000000 	nop
c3c08f60:	3c04c3c1 	lui	a0,0xc3c1
c3c08f64:	3c05c3c1 	lui	a1,0xc3c1
c3c08f68:	00408021 	move	s0,v0
c3c08f6c:	02403821 	move	a3,s2
c3c08f70:	2484d484 	addiu	a0,a0,-11132
c3c08f74:	24a5ca6c 	addiu	a1,a1,-13716
c3c08f78:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c08f7c:	24060026 	li	a2,38
c3c08f80:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c08f84:	02002021 	move	a0,s0
c3c08f88:	8fbf001c 	lw	ra,28(sp)
c3c08f8c:	8fb20018 	lw	s2,24(sp)
c3c08f90:	8fb10014 	lw	s1,20(sp)
c3c08f94:	8fb00010 	lw	s0,16(sp)
c3c08f98:	08f0303d 	j	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c08f9c:	27bd0020 	addiu	sp,sp,32
c3c08fa0:	27bdffe0 	addiu	sp,sp,-32
c3c08fa4:	afb10014 	sw	s1,20(sp)
c3c08fa8:	afbf0018 	sw	ra,24(sp)
c3c08fac:	afb00010 	sw	s0,16(sp)
c3c08fb0:	00808821 	move	s1,a0
c3c08fb4:	8c840000 	lw	a0,0(a0)
c3c08fb8:	5080000e 	beqzl	a0,0xc3c08ff4
c3c08fbc:	ae200000 	sw	zero,0(s1)
c3c08fc0:	8c820000 	lw	v0,0(a0)
c3c08fc4:	10400008 	beqz	v0,0xc3c08fe8
c3c08fc8:	00808021 	move	s0,a0
c3c08fcc:	00402021 	move	a0,v0
c3c08fd0:	0cf00999 	jal	0xc3c02664
c3c08fd4:	26100004 	addiu	s0,s0,4
c3c08fd8:	8e040000 	lw	a0,0(s0)
c3c08fdc:	1480fffc 	bnez	a0,0xc3c08fd0
c3c08fe0:	00000000 	nop
c3c08fe4:	8e240000 	lw	a0,0(s1)
c3c08fe8:	0cf00999 	jal	0xc3c02664
c3c08fec:	00000000 	nop
c3c08ff0:	ae200000 	sw	zero,0(s1)
c3c08ff4:	8fbf0018 	lw	ra,24(sp)
c3c08ff8:	8fb10014 	lw	s1,20(sp)
c3c08ffc:	8fb00010 	lw	s0,16(sp)
c3c09000:	03e00008 	jr	ra
c3c09004:	27bd0020 	addiu	sp,sp,32
c3c09008:	27bdffd8 	addiu	sp,sp,-40
c3c0900c:	afb3001c 	sw	s3,28(sp)
c3c09010:	afb10014 	sw	s1,20(sp)
c3c09014:	afb00010 	sw	s0,16(sp)
c3c09018:	afbf0020 	sw	ra,32(sp)
c3c0901c:	afb20018 	sw	s2,24(sp)
c3c09020:	00a08021 	move	s0,a1
c3c09024:	00808821 	move	s1,a0
c3c09028:	10a00022 	beqz	a1,0xc3c090b4
c3c0902c:	00009821 	move	s3,zero
c3c09030:	8ca20000 	lw	v0,0(a1)
c3c09034:	00a01821 	move	v1,a1
c3c09038:	10000003 	b	0xc3c09048
c3c0903c:	00002021 	move	a0,zero
c3c09040:	8c620000 	lw	v0,0(v1)
c3c09044:	24840001 	addiu	a0,a0,1
c3c09048:	1440fffd 	bnez	v0,0xc3c09040
c3c0904c:	24630004 	addiu	v1,v1,4
c3c09050:	00042080 	sll	a0,a0,0x2
c3c09054:	0cf00988 	jal	0xc3c02620
c3c09058:	24840004 	addiu	a0,a0,4
c3c0905c:	1040002a 	beqz	v0,0xc3c09108
c3c09060:	ae220000 	sw	v0,0(s1)
c3c09064:	8e040000 	lw	a0,0(s0)
c3c09068:	02008821 	move	s1,s0
c3c0906c:	10800010 	beqz	a0,0xc3c090b0
c3c09070:	00409021 	move	s2,v0
c3c09074:	0cf02f13 	jal	0xc3c0bc4c
c3c09078:	00000000 	nop
c3c0907c:	24500001 	addiu	s0,v0,1
c3c09080:	0cf00988 	jal	0xc3c02620
c3c09084:	02002021 	move	a0,s0
c3c09088:	00402021 	move	a0,v0
c3c0908c:	02003021 	move	a2,s0
c3c09090:	10400010 	beqz	v0,0xc3c090d4
c3c09094:	ae420000 	sw	v0,0(s2)
c3c09098:	8e250000 	lw	a1,0(s1)
c3c0909c:	0cf02ef9 	jal	0xc3c0bbe4
c3c090a0:	26310004 	addiu	s1,s1,4
c3c090a4:	8e240000 	lw	a0,0(s1)
c3c090a8:	1480fff2 	bnez	a0,0xc3c09074
c3c090ac:	26520004 	addiu	s2,s2,4
c3c090b0:	ae400000 	sw	zero,0(s2)
c3c090b4:	02601021 	move	v0,s3
c3c090b8:	8fbf0020 	lw	ra,32(sp)
c3c090bc:	8fb3001c 	lw	s3,28(sp)
c3c090c0:	8fb20018 	lw	s2,24(sp)
c3c090c4:	8fb10014 	lw	s1,20(sp)
c3c090c8:	8fb00010 	lw	s0,16(sp)
c3c090cc:	03e00008 	jr	ra
c3c090d0:	27bd0028 	addiu	sp,sp,40
c3c090d4:	0cf03085 	jal	0xc3c0c214
c3c090d8:	2413000c 	li	s3,12
c3c090dc:	3c03c3c1 	lui	v1,0xc3c1
c3c090e0:	3c06c3c1 	lui	a2,0xc3c1
c3c090e4:	24c4d264 	addiu	a0,a2,-11676
c3c090e8:	00408821 	move	s1,v0
c3c090ec:	2465ca84 	addiu	a1,v1,-13692
c3c090f0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c090f4:	24060047 	li	a2,71
c3c090f8:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c090fc:	02202021 	move	a0,s1
c3c09100:	1000ffec 	b	0xc3c090b4
c3c09104:	ae400000 	sw	zero,0(s2)
c3c09108:	0cf03085 	jal	0xc3c0c214
c3c0910c:	00000000 	nop
c3c09110:	00408021 	move	s0,v0
c3c09114:	3c05c3c1 	lui	a1,0xc3c1
c3c09118:	3c02c3c1 	lui	v0,0xc3c1
c3c0911c:	2444d264 	addiu	a0,v0,-11676
c3c09120:	24a5ca84 	addiu	a1,a1,-13692
c3c09124:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c09128:	2406003d 	li	a2,61
c3c0912c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c09130:	02002021 	move	a0,s0
c3c09134:	1000ffe0 	b	0xc3c090b8
c3c09138:	2402000c 	li	v0,12

c3c0913c <__kernel_set_envp>:
c3c0913c:	27bdffd0 	addiu	sp,sp,-48
c3c09140:	afb3001c 	sw	s3,28(sp)
c3c09144:	00809821 	move	s3,a0
c3c09148:	afbf002c 	sw	ra,44(sp)
c3c0914c:	afb60028 	sw	s6,40(sp)
c3c09150:	afb50024 	sw	s5,36(sp)
c3c09154:	afb20018 	sw	s2,24(sp)
c3c09158:	00c0a821 	move	s5,a2
c3c0915c:	00a09021 	move	s2,a1
c3c09160:	afb10014 	sw	s1,20(sp)
c3c09164:	00e0b021 	move	s6,a3
c3c09168:	afb40020 	sw	s4,32(sp)
c3c0916c:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c09170:	afb00010 	sw	s0,16(sp)
c3c09174:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c09178:	02602021 	move	a0,s3
c3c0917c:	00408821 	move	s1,v0
c3c09180:	00002821 	move	a1,zero
c3c09184:	240600ec 	li	a2,236
c3c09188:	1040003b 	beqz	v0,0xc3c09278
c3c0918c:	00402021 	move	a0,v0
c3c09190:	0cf02fc8 	jal	0xc3c0bf20
c3c09194:	26330060 	addiu	s3,s1,96
c3c09198:	0cf02f13 	jal	0xc3c0bc4c
c3c0919c:	02402021 	move	a0,s2
c3c091a0:	24540001 	addiu	s4,v0,1
c3c091a4:	0cf00988 	jal	0xc3c02620
c3c091a8:	02802021 	move	a0,s4
c3c091ac:	02803021 	move	a2,s4
c3c091b0:	02402821 	move	a1,s2
c3c091b4:	00402021 	move	a0,v0
c3c091b8:	2414000c 	li	s4,12
c3c091bc:	2632005c 	addiu	s2,s1,92
c3c091c0:	1440001f 	bnez	v0,0xc3c09240
c3c091c4:	ae220064 	sw	v0,100(s1)
c3c091c8:	0cf03085 	jal	0xc3c0c214
c3c091cc:	00000000 	nop
c3c091d0:	0040a821 	move	s5,v0
c3c091d4:	3c03c3c1 	lui	v1,0xc3c1
c3c091d8:	3c02c3c1 	lui	v0,0xc3c1
c3c091dc:	2464d264 	addiu	a0,v1,-11676
c3c091e0:	2445ca94 	addiu	a1,v0,-13676
c3c091e4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c091e8:	24060070 	li	a2,112
c3c091ec:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c091f0:	02a02021 	move	a0,s5
c3c091f4:	0cf00999 	jal	0xc3c02664
c3c091f8:	8e240064 	lw	a0,100(s1)
c3c091fc:	0cf023e8 	jal	0xc3c08fa0
c3c09200:	02602021 	move	a0,s3
c3c09204:	0cf023e8 	jal	0xc3c08fa0
c3c09208:	02402021 	move	a0,s2
c3c0920c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c09210:	00000000 	nop
c3c09214:	02801021 	move	v0,s4
c3c09218:	8fbf002c 	lw	ra,44(sp)
c3c0921c:	8fb60028 	lw	s6,40(sp)
c3c09220:	8fb50024 	lw	s5,36(sp)
c3c09224:	8fb40020 	lw	s4,32(sp)
c3c09228:	8fb3001c 	lw	s3,28(sp)
c3c0922c:	8fb20018 	lw	s2,24(sp)
c3c09230:	8fb10014 	lw	s1,20(sp)
c3c09234:	8fb00010 	lw	s0,16(sp)
c3c09238:	03e00008 	jr	ra
c3c0923c:	27bd0030 	addiu	sp,sp,48
c3c09240:	0cf02ef9 	jal	0xc3c0bbe4
c3c09244:	2632005c 	addiu	s2,s1,92
c3c09248:	02a02821 	move	a1,s5
c3c0924c:	0cf02402 	jal	0xc3c09008
c3c09250:	02602021 	move	a0,s3
c3c09254:	0040a021 	move	s4,v0
c3c09258:	1440ffe6 	bnez	v0,0xc3c091f4
c3c0925c:	02c02821 	move	a1,s6
c3c09260:	0cf02402 	jal	0xc3c09008
c3c09264:	02402021 	move	a0,s2
c3c09268:	1040ffe8 	beqz	v0,0xc3c0920c
c3c0926c:	0040a021 	move	s4,v0
c3c09270:	1000ffe0 	b	0xc3c091f4
c3c09274:	00000000 	nop
c3c09278:	0cf03085 	jal	0xc3c0c214
c3c0927c:	00000000 	nop
c3c09280:	3c05c3c1 	lui	a1,0xc3c1
c3c09284:	3c04c3c1 	lui	a0,0xc3c1
c3c09288:	24a5ca94 	addiu	a1,a1,-13676
c3c0928c:	02603821 	move	a3,s3
c3c09290:	24060062 	li	a2,98
c3c09294:	00408021 	move	s0,v0
c3c09298:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0929c:	2484d484 	addiu	a0,a0,-11132
c3c092a0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c092a4:	02002021 	move	a0,s0
c3c092a8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c092ac:	00000000 	nop
c3c092b0:	1000ffd9 	b	0xc3c09218
c3c092b4:	24020003 	li	v0,3

c3c092b8 <libc_sys_api_22>:
c3c092b8:	27bdff98 	addiu	sp,sp,-104
c3c092bc:	27a50010 	addiu	a1,sp,16
c3c092c0:	afbf0060 	sw	ra,96(sp)
c3c092c4:	0cf03010 	jal	0xc3c0c040 <stub_OSTaskQuery>
c3c092c8:	240400ff 	li	a0,255
c3c092cc:	8fa20014 	lw	v0,20(sp)
c3c092d0:	8fbf0060 	lw	ra,96(sp)
c3c092d4:	03e00008 	jr	ra
c3c092d8:	27bd0068 	addiu	sp,sp,104

c3c092dc <__thread_special>:
c3c092dc:	27bdff80 	addiu	sp,sp,-128
c3c092e0:	27a50068 	addiu	a1,sp,104
c3c092e4:	afb10074 	sw	s1,116(sp)
c3c092e8:	afbf0078 	sw	ra,120(sp)
c3c092ec:	afb00070 	sw	s0,112(sp)
c3c092f0:	0cf01e0f 	jal	0xc3c0783c <libc_sys_api_0b>
c3c092f4:	00808821 	move	s1,a0
c3c092f8:	14400009 	bnez	v0,0xc3c09320
c3c092fc:	27a50018 	addiu	a1,sp,24
c3c09300:	0cf03010 	jal	0xc3c0c040 <stub_OSTaskQuery>
c3c09304:	93a40068 	lbu	a0,104(sp)
c3c09308:	8fa2001c 	lw	v0,28(sp)
c3c0930c:	8fbf0078 	lw	ra,120(sp)
c3c09310:	8fb10074 	lw	s1,116(sp)
c3c09314:	8fb00070 	lw	s0,112(sp)
c3c09318:	03e00008 	jr	ra
c3c0931c:	27bd0080 	addiu	sp,sp,128
c3c09320:	0cf03085 	jal	0xc3c0c214
c3c09324:	00000000 	nop
c3c09328:	3c04c3c1 	lui	a0,0xc3c1
c3c0932c:	3c05c3c1 	lui	a1,0xc3c1
c3c09330:	00408021 	move	s0,v0
c3c09334:	3227ffff 	andi	a3,s1,0xffff
c3c09338:	00111402 	srl	v0,s1,0x10
c3c0933c:	2484d55c 	addiu	a0,a0,-10916
c3c09340:	24a5caa8 	addiu	a1,a1,-13656
c3c09344:	24060026 	li	a2,38
c3c09348:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0934c:	afa20010 	sw	v0,16(sp)
c3c09350:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c09354:	02002021 	move	a0,s0
c3c09358:	8fbf0078 	lw	ra,120(sp)
c3c0935c:	8fb10074 	lw	s1,116(sp)
c3c09360:	8fb00070 	lw	s0,112(sp)
c3c09364:	00001021 	move	v0,zero
c3c09368:	03e00008 	jr	ra
c3c0936c:	27bd0080 	addiu	sp,sp,128
c3c09370:	27bdffd0 	addiu	sp,sp,-48
c3c09374:	afb60028 	sw	s6,40(sp)
c3c09378:	afb3001c 	sw	s3,28(sp)
c3c0937c:	afbf002c 	sw	ra,44(sp)
c3c09380:	afb50024 	sw	s5,36(sp)
c3c09384:	afb40020 	sw	s4,32(sp)
c3c09388:	afb20018 	sw	s2,24(sp)
c3c0938c:	afb10014 	sw	s1,20(sp)
c3c09390:	afb00010 	sw	s0,16(sp)
c3c09394:	00a09821 	move	s3,a1
c3c09398:	10a00004 	beqz	a1,0xc3c093ac
c3c0939c:	00c0b021 	move	s6,a2
c3c093a0:	80a20000 	lb	v0,0(a1)
c3c093a4:	14400017 	bnez	v0,0xc3c09404
c3c093a8:	00000000 	nop
c3c093ac:	0cf03085 	jal	0xc3c0c214
c3c093b0:	00000000 	nop
c3c093b4:	3c04c3c1 	lui	a0,0xc3c1
c3c093b8:	3c05c3c1 	lui	a1,0xc3c1
c3c093bc:	00408021 	move	s0,v0
c3c093c0:	2484d1fc 	addiu	a0,a0,-11780
c3c093c4:	24a5cabc 	addiu	a1,a1,-13636
c3c093c8:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c093cc:	2406002c 	li	a2,44
c3c093d0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c093d4:	02002021 	move	a0,s0
c3c093d8:	00001021 	move	v0,zero
c3c093dc:	8fbf002c 	lw	ra,44(sp)
c3c093e0:	8fb60028 	lw	s6,40(sp)
c3c093e4:	8fb50024 	lw	s5,36(sp)
c3c093e8:	8fb40020 	lw	s4,32(sp)
c3c093ec:	8fb3001c 	lw	s3,28(sp)
c3c093f0:	8fb20018 	lw	s2,24(sp)
c3c093f4:	8fb10014 	lw	s1,20(sp)
c3c093f8:	8fb00010 	lw	s0,16(sp)
c3c093fc:	03e00008 	jr	ra
c3c09400:	27bd0030 	addiu	sp,sp,48
c3c09404:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c09408:	00000000 	nop
c3c0940c:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c09410:	00000000 	nop
c3c09414:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c09418:	00402021 	move	a0,v0
c3c0941c:	2454005c 	addiu	s4,v0,92
c3c09420:	12800029 	beqz	s4,0xc3c094c8
c3c09424:	00000000 	nop
c3c09428:	8c43005c 	lw	v1,92(v0)
c3c0942c:	10600026 	beqz	v1,0xc3c094c8
c3c09430:	00008821 	move	s1,zero
c3c09434:	826d0000 	lb	t5,0(s3)
c3c09438:	02602021 	move	a0,s3
c3c0943c:	39ae003d 	xori	t6,t5,0x3d
c3c09440:	000e602b 	sltu	t4,zero,t6
c3c09444:	000d582b 	sltu	t3,zero,t5
c3c09448:	10000007 	b	0xc3c09468
c3c0944c:	016c1824 	and	v1,t3,t4
c3c09450:	80950000 	lb	s5,0(a0)
c3c09454:	26310001 	addiu	s1,s1,1
c3c09458:	3ab8003d 	xori	t8,s5,0x3d
c3c0945c:	0018902b 	sltu	s2,zero,t8
c3c09460:	0015782b 	sltu	t7,zero,s5
c3c09464:	01f21824 	and	v1,t7,s2
c3c09468:	1460fff9 	bnez	v1,0xc3c09450
c3c0946c:	24840001 	addiu	a0,a0,1
c3c09470:	8e900000 	lw	s0,0(s4)
c3c09474:	8e040000 	lw	a0,0(s0)
c3c09478:	1080000f 	beqz	a0,0xc3c094b8
c3c0947c:	2415003d 	li	s5,61
c3c09480:	02602821 	move	a1,s3
c3c09484:	0cf02f1b 	jal	0xc3c0bc6c
c3c09488:	02203021 	move	a2,s1
c3c0948c:	54400007 	bnezl	v0,0xc3c094ac
c3c09490:	26100004 	addiu	s0,s0,4
c3c09494:	8e1f0000 	lw	ra,0(s0)
c3c09498:	03f19021 	addu	s2,ra,s1
c3c0949c:	82590000 	lb	t9,0(s2)
c3c094a0:	53350018 	beql	t9,s5,0xc3c09504
c3c094a4:	8e8a0000 	lw	t2,0(s4)
c3c094a8:	26100004 	addiu	s0,s0,4
c3c094ac:	8e040000 	lw	a0,0(s0)
c3c094b0:	1480fff4 	bnez	a0,0xc3c09484
c3c094b4:	02602821 	move	a1,s3
c3c094b8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c094bc:	00000000 	nop
c3c094c0:	1000ffc6 	b	0xc3c093dc
c3c094c4:	00001021 	move	v0,zero
c3c094c8:	0cf03085 	jal	0xc3c0c214
c3c094cc:	00000000 	nop
c3c094d0:	3c07c3c1 	lui	a3,0xc3c1
c3c094d4:	3c06c3c1 	lui	a2,0xc3c1
c3c094d8:	00408821 	move	s1,v0
c3c094dc:	24e5cabc 	addiu	a1,a3,-13636
c3c094e0:	24c4d884 	addiu	a0,a2,-10108
c3c094e4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c094e8:	24060038 	li	a2,56
c3c094ec:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c094f0:	02202021 	move	a0,s1
c3c094f4:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c094f8:	00000000 	nop
c3c094fc:	1000ffb7 	b	0xc3c093dc
c3c09500:	00001021 	move	v0,zero
c3c09504:	020a4823 	subu	t1,s0,t2
c3c09508:	00094083 	sra	t0,t1,0x2
c3c0950c:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c09510:	aec80000 	sw	t0,0(s6)
c3c09514:	1000ffb1 	b	0xc3c093dc
c3c09518:	26420001 	addiu	v0,s2,1
c3c0951c:	27bdff80 	addiu	sp,sp,-128
c3c09520:	afb20070 	sw	s2,112(sp)
c3c09524:	afbf007c 	sw	ra,124(sp)
c3c09528:	afb40078 	sw	s4,120(sp)
c3c0952c:	afb30074 	sw	s3,116(sp)
c3c09530:	afb1006c 	sw	s1,108(sp)
c3c09534:	afb00068 	sw	s0,104(sp)
c3c09538:	14800014 	bnez	a0,0xc3c0958c
c3c0953c:	00809021 	move	s2,a0
c3c09540:	0cf03085 	jal	0xc3c0c214
c3c09544:	00000000 	nop
c3c09548:	3c04c3c1 	lui	a0,0xc3c1
c3c0954c:	3c05c3c1 	lui	a1,0xc3c1
c3c09550:	00408021 	move	s0,v0
c3c09554:	2484d8ac 	addiu	a0,a0,-10068
c3c09558:	24a5cac8 	addiu	a1,a1,-13624
c3c0955c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c09560:	24060023 	li	a2,35
c3c09564:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c09568:	02002021 	move	a0,s0
c3c0956c:	8fbf007c 	lw	ra,124(sp)
c3c09570:	8fb40078 	lw	s4,120(sp)
c3c09574:	8fb30074 	lw	s3,116(sp)
c3c09578:	8fb20070 	lw	s2,112(sp)
c3c0957c:	8fb1006c 	lw	s1,108(sp)
c3c09580:	8fb00068 	lw	s0,104(sp)
c3c09584:	03e00008 	jr	ra
c3c09588:	27bd0080 	addiu	sp,sp,128
c3c0958c:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c09590:	00000000 	nop
c3c09594:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c09598:	02402021 	move	a0,s2
c3c0959c:	10400036 	beqz	v0,0xc3c09678
c3c095a0:	00408821 	move	s1,v0
c3c095a4:	8c420010 	lw	v0,16(v0)
c3c095a8:	18400033 	blez	v0,0xc3c09678
c3c095ac:	3c14c3c1 	lui	s4,0xc3c1
c3c095b0:	1000000f 	b	0xc3c095f0
c3c095b4:	3c13c3c1 	lui	s3,0xc3c1
c3c095b8:	8e280010 	lw	t0,16(s1)
c3c095bc:	2507ffff 	addiu	a3,t0,-1
c3c095c0:	0cf03085 	jal	0xc3c0c214
c3c095c4:	ae270010 	sw	a3,16(s1)
c3c095c8:	00408021 	move	s0,v0
c3c095cc:	2664d8c4 	addiu	a0,s3,-10044
c3c095d0:	2685cac8 	addiu	a1,s4,-13624
c3c095d4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c095d8:	2406003b 	li	a2,59
c3c095dc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c095e0:	02002021 	move	a0,s0
c3c095e4:	8e230010 	lw	v1,16(s1)
c3c095e8:	18600039 	blez	v1,0xc3c096d0
c3c095ec:	00601021 	move	v0,v1
c3c095f0:	8e23000c 	lw	v1,12(s1)
c3c095f4:	000230c0 	sll	a2,v0,0x3
c3c095f8:	00c31021 	addu	v0,a2,v1
c3c095fc:	8c44fff8 	lw	a0,-8(v0)
c3c09600:	27a50060 	addiu	a1,sp,96
c3c09604:	0cf01dd9 	jal	0xc3c07764
c3c09608:	27a60064 	addiu	a2,sp,100
c3c0960c:	1440ffea 	bnez	v0,0xc3c095b8
c3c09610:	27a50010 	addiu	a1,sp,16
c3c09614:	0cf03010 	jal	0xc3c0c040 <stub_OSTaskQuery>
c3c09618:	93a40060 	lbu	a0,96(sp)
c3c0961c:	54400020 	bnezl	v0,0xc3c096a0
c3c09620:	8e2e0010 	lw	t6,16(s1)
c3c09624:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c09628:	00000000 	nop
c3c0962c:	0cf03013 	jal	0xc3c0c04c <stub_OSTimeDly>
c3c09630:	24040001 	li	a0,1
c3c09634:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c09638:	00000000 	nop
c3c0963c:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c09640:	02402021 	move	a0,s2
c3c09644:	1440ffe7 	bnez	v0,0xc3c095e4
c3c09648:	00408821 	move	s1,v0
c3c0964c:	0cf03085 	jal	0xc3c0c214
c3c09650:	00000000 	nop
c3c09654:	3c09c3c1 	lui	t1,0xc3c1
c3c09658:	00408821 	move	s1,v0
c3c0965c:	2524d484 	addiu	a0,t1,-11132
c3c09660:	2685cac8 	addiu	a1,s4,-13624
c3c09664:	02403821 	move	a3,s2
c3c09668:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0966c:	24060049 	li	a2,73
c3c09670:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c09674:	02202021 	move	a0,s1
c3c09678:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0967c:	00000000 	nop
c3c09680:	8fbf007c 	lw	ra,124(sp)
c3c09684:	8fb40078 	lw	s4,120(sp)
c3c09688:	8fb30074 	lw	s3,116(sp)
c3c0968c:	8fb20070 	lw	s2,112(sp)
c3c09690:	8fb1006c 	lw	s1,108(sp)
c3c09694:	8fb00068 	lw	s0,104(sp)
c3c09698:	03e00008 	jr	ra
c3c0969c:	27bd0080 	addiu	sp,sp,128
c3c096a0:	8e2d000c 	lw	t5,12(s1)
c3c096a4:	25cbffff 	addiu	t3,t6,-1
c3c096a8:	000b60c0 	sll	t4,t3,0x3
c3c096ac:	018d5021 	addu	t2,t4,t5
c3c096b0:	ae2b0010 	sw	t3,16(s1)
c3c096b4:	0cf01d29 	jal	0xc3c074a4 <__kernel_release_tid>
c3c096b8:	8d440000 	lw	a0,0(t2)
c3c096bc:	0cf01f7d 	jal	0xc3c07df4 <_kernel_free_sysprio>
c3c096c0:	8fa40060 	lw	a0,96(sp)
c3c096c4:	8e230010 	lw	v1,16(s1)
c3c096c8:	1c60ffc9 	bgtz	v1,0xc3c095f0
c3c096cc:	00601021 	move	v0,v1
c3c096d0:	1460ffe9 	bnez	v1,0xc3c09678
c3c096d4:	00000000 	nop
c3c096d8:	8e24000c 	lw	a0,12(s1)
c3c096dc:	1080ffe6 	beqz	a0,0xc3c09678
c3c096e0:	00000000 	nop
c3c096e4:	0cf00999 	jal	0xc3c02664
c3c096e8:	00000000 	nop
c3c096ec:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c096f0:	ae20000c 	sw	zero,12(s1)
c3c096f4:	1000ffe3 	b	0xc3c09684
c3c096f8:	8fbf007c 	lw	ra,124(sp)
c3c096fc:	27bdffe8 	addiu	sp,sp,-24
c3c09700:	afb00010 	sw	s0,16(sp)
c3c09704:	afbf0014 	sw	ra,20(sp)
c3c09708:	2410000a 	li	s0,10
c3c0970c:	02002021 	move	a0,s0
c3c09710:	0cf02547 	jal	0xc3c0951c
c3c09714:	26100001 	addiu	s0,s0,1
c3c09718:	2a02001a 	slti	v0,s0,26
c3c0971c:	1440fffc 	bnez	v0,0xc3c09710
c3c09720:	02002021 	move	a0,s0
c3c09724:	8fbf0014 	lw	ra,20(sp)
c3c09728:	8fb00010 	lw	s0,16(sp)
c3c0972c:	03e00008 	jr	ra
c3c09730:	27bd0018 	addiu	sp,sp,24

c3c09734 <_get_out_process_cleanup>:
c3c09734:	27bdffe0 	addiu	sp,sp,-32
c3c09738:	afbf0018 	sw	ra,24(sp)
c3c0973c:	afb10014 	sw	s1,20(sp)
c3c09740:	afb00010 	sw	s0,16(sp)
c3c09744:	00a08821 	move	s1,a1
c3c09748:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c0974c:	00808021 	move	s0,a0
c3c09750:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c09754:	00402021 	move	a0,v0
c3c09758:	10400031 	beqz	v0,0xc3c09820
c3c0975c:	00401821 	move	v1,v0
c3c09760:	8c4400bc 	lw	a0,188(v0)
c3c09764:	1080001b 	beqz	a0,0xc3c097d4
c3c09768:	2402ffff 	li	v0,-1
c3c0976c:	8c820004 	lw	v0,4(a0)
c3c09770:	50500024 	beql	v0,s0,0xc3c09804
c3c09774:	8c860008 	lw	a2,8(a0)
c3c09778:	00801821 	move	v1,a0
c3c0977c:	8c840000 	lw	a0,0(a0)
c3c09780:	10800008 	beqz	a0,0xc3c097a4
c3c09784:	00000000 	nop
c3c09788:	8c890004 	lw	t1,4(a0)
c3c0978c:	51300016 	beql	t1,s0,0xc3c097e8
c3c09790:	8c8a0008 	lw	t2,8(a0)
c3c09794:	00801821 	move	v1,a0
c3c09798:	8c840000 	lw	a0,0(a0)
c3c0979c:	5480fffb 	bnezl	a0,0xc3c0978c
c3c097a0:	8c890004 	lw	t1,4(a0)
c3c097a4:	0cf03085 	jal	0xc3c0c214
c3c097a8:	00000000 	nop
c3c097ac:	3c0bc3c1 	lui	t3,0xc3c1
c3c097b0:	3c03c3c1 	lui	v1,0xc3c1
c3c097b4:	2564d538 	addiu	a0,t3,-10952
c3c097b8:	00408021 	move	s0,v0
c3c097bc:	2465cae8 	addiu	a1,v1,-13592
c3c097c0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c097c4:	2406003f 	li	a2,63
c3c097c8:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c097cc:	02002021 	move	a0,s0
c3c097d0:	2402ffff 	li	v0,-1
c3c097d4:	8fbf0018 	lw	ra,24(sp)
c3c097d8:	8fb10014 	lw	s1,20(sp)
c3c097dc:	8fb00010 	lw	s0,16(sp)
c3c097e0:	03e00008 	jr	ra
c3c097e4:	27bd0020 	addiu	sp,sp,32
c3c097e8:	5551ffeb 	bnel	t2,s1,0xc3c09798
c3c097ec:	00801821 	move	v1,a0
c3c097f0:	8c880000 	lw	t0,0(a0)
c3c097f4:	0cf00999 	jal	0xc3c02664
c3c097f8:	ac680000 	sw	t0,0(v1)
c3c097fc:	1000fff5 	b	0xc3c097d4
c3c09800:	00001021 	move	v0,zero
c3c09804:	54d1ffdd 	bnel	a2,s1,0xc3c0977c
c3c09808:	00801821 	move	v1,a0
c3c0980c:	8c870000 	lw	a3,0(a0)
c3c09810:	0cf00999 	jal	0xc3c02664
c3c09814:	ac6700bc 	sw	a3,188(v1)
c3c09818:	1000ffee 	b	0xc3c097d4
c3c0981c:	00001021 	move	v0,zero
c3c09820:	0cf03085 	jal	0xc3c0c214
c3c09824:	00000000 	nop
c3c09828:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c0982c:	00408021 	move	s0,v0
c3c09830:	3c04c3c1 	lui	a0,0xc3c1
c3c09834:	3c05c3c1 	lui	a1,0xc3c1
c3c09838:	2484d484 	addiu	a0,a0,-11132
c3c0983c:	24a5cae8 	addiu	a1,a1,-13592
c3c09840:	00403821 	move	a3,v0
c3c09844:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c09848:	24060020 	li	a2,32
c3c0984c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c09850:	02002021 	move	a0,s0
c3c09854:	1000ffdf 	b	0xc3c097d4
c3c09858:	2402ffff 	li	v0,-1

c3c0985c <libc_sys_api_21>:
c3c0985c:	10800004 	beqz	a0,0xc3c09870
c3c09860:	00002821 	move	a1,zero
c3c09864:	8c830000 	lw	v1,0(a0)
c3c09868:	54600003 	bnezl	v1,0xc3c09878
c3c0986c:	8c620000 	lw	v0,0(v1)
c3c09870:	03e00008 	jr	ra
c3c09874:	00a01021 	move	v0,a1
c3c09878:	00602821 	move	a1,v1
c3c0987c:	ac820000 	sw	v0,0(a0)
c3c09880:	03e00008 	jr	ra
c3c09884:	00a01021 	move	v0,a1
c3c09888:	27bdffe0 	addiu	sp,sp,-32
c3c0988c:	afbf0018 	sw	ra,24(sp)
c3c09890:	afb10014 	sw	s1,20(sp)
c3c09894:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c09898:	afb00010 	sw	s0,16(sp)
c3c0989c:	10400016 	beqz	v0,0xc3c098f8
c3c098a0:	00000000 	nop
c3c098a4:	8c5000bc 	lw	s0,188(v0)
c3c098a8:	1200000d 	beqz	s0,0xc3c098e0
c3c098ac:	2403ffff 	li	v1,-1
c3c098b0:	ac4000bc 	sw	zero,188(v0)
c3c098b4:	02008821 	move	s1,s0
c3c098b8:	8e240008 	lw	a0,8(s1)
c3c098bc:	8e220004 	lw	v0,4(s1)
c3c098c0:	02208021 	move	s0,s1
c3c098c4:	0040f809 	jalr	v0
c3c098c8:	8e310000 	lw	s1,0(s1)
c3c098cc:	0cf00999 	jal	0xc3c02664
c3c098d0:	02002021 	move	a0,s0
c3c098d4:	5620fff9 	bnezl	s1,0xc3c098bc
c3c098d8:	8e240008 	lw	a0,8(s1)
c3c098dc:	00001821 	move	v1,zero
c3c098e0:	8fbf0018 	lw	ra,24(sp)
c3c098e4:	8fb10014 	lw	s1,20(sp)
c3c098e8:	8fb00010 	lw	s0,16(sp)
c3c098ec:	00601021 	move	v0,v1
c3c098f0:	03e00008 	jr	ra
c3c098f4:	27bd0020 	addiu	sp,sp,32
c3c098f8:	0cf03085 	jal	0xc3c0c214
c3c098fc:	00000000 	nop
c3c09900:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c09904:	00408021 	move	s0,v0
c3c09908:	3c04c3c1 	lui	a0,0xc3c1
c3c0990c:	3c05c3c1 	lui	a1,0xc3c1
c3c09910:	2484d484 	addiu	a0,a0,-11132
c3c09914:	24a5cb04 	addiu	a1,a1,-13564
c3c09918:	00403821 	move	a3,v0
c3c0991c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c09920:	24060021 	li	a2,33
c3c09924:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c09928:	02002021 	move	a0,s0
c3c0992c:	1000ffec 	b	0xc3c098e0
c3c09930:	2403ffff 	li	v1,-1

c3c09934 <libc_sys_api_20>:
c3c09934:	2c860001 	sltiu	a2,a0,1
c3c09938:	2ca30001 	sltiu	v1,a1,1
c3c0993c:	27bdffe8 	addiu	sp,sp,-24
c3c09940:	00c31025 	or	v0,a2,v1
c3c09944:	afbf0014 	sw	ra,20(sp)
c3c09948:	1440000d 	bnez	v0,0xc3c09980
c3c0994c:	afb00010 	sw	s0,16(sp)
c3c09950:	8c820000 	lw	v0,0(a0)
c3c09954:	14400005 	bnez	v0,0xc3c0996c
c3c09958:	8fbf0014 	lw	ra,20(sp)
c3c0995c:	8fb00010 	lw	s0,16(sp)
c3c09960:	27bd0018 	addiu	sp,sp,24
c3c09964:	03e00008 	jr	ra
c3c09968:	ac850000 	sw	a1,0(a0)
c3c0996c:	8fb00010 	lw	s0,16(sp)
c3c09970:	27bd0018 	addiu	sp,sp,24
c3c09974:	aca20000 	sw	v0,0(a1)
c3c09978:	03e00008 	jr	ra
c3c0997c:	ac850000 	sw	a1,0(a0)
c3c09980:	0cf03085 	jal	0xc3c0c214
c3c09984:	00000000 	nop
c3c09988:	3c04c3c1 	lui	a0,0xc3c1
c3c0998c:	3c05c3c1 	lui	a1,0xc3c1
c3c09990:	00408021 	move	s0,v0
c3c09994:	2484d1fc 	addiu	a0,a0,-11780
c3c09998:	24a5cb18 	addiu	a1,a1,-13544
c3c0999c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c099a0:	2406001c 	li	a2,28
c3c099a4:	02002021 	move	a0,s0
c3c099a8:	8fbf0014 	lw	ra,20(sp)
c3c099ac:	8fb00010 	lw	s0,16(sp)
c3c099b0:	08f03079 	j	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c099b4:	27bd0018 	addiu	sp,sp,24

c3c099b8 <_put_to_process_cleanup>:
c3c099b8:	27bdffe0 	addiu	sp,sp,-32
c3c099bc:	afbf001c 	sw	ra,28(sp)
c3c099c0:	afb20018 	sw	s2,24(sp)
c3c099c4:	afb10014 	sw	s1,20(sp)
c3c099c8:	afb00010 	sw	s0,16(sp)
c3c099cc:	00a09021 	move	s2,a1
c3c099d0:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c099d4:	00808821 	move	s1,a0
c3c099d8:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c099dc:	00402021 	move	a0,v0
c3c099e0:	00408021 	move	s0,v0
c3c099e4:	1040001d 	beqz	v0,0xc3c09a5c
c3c099e8:	2404000c 	li	a0,12
c3c099ec:	0cf00988 	jal	0xc3c02620
c3c099f0:	00000000 	nop
c3c099f4:	10400028 	beqz	v0,0xc3c09a98
c3c099f8:	00000000 	nop
c3c099fc:	ac400000 	sw	zero,0(v0)
c3c09a00:	8e0300bc 	lw	v1,188(s0)
c3c09a04:	00002021 	move	a0,zero
c3c09a08:	ac510004 	sw	s1,4(v0)
c3c09a0c:	1060000b 	beqz	v1,0xc3c09a3c
c3c09a10:	ac520008 	sw	s2,8(v0)
c3c09a14:	ac430000 	sw	v1,0(v0)
c3c09a18:	00002021 	move	a0,zero
c3c09a1c:	ae0200bc 	sw	v0,188(s0)
c3c09a20:	8fbf001c 	lw	ra,28(sp)
c3c09a24:	8fb20018 	lw	s2,24(sp)
c3c09a28:	8fb10014 	lw	s1,20(sp)
c3c09a2c:	8fb00010 	lw	s0,16(sp)
c3c09a30:	00801021 	move	v0,a0
c3c09a34:	03e00008 	jr	ra
c3c09a38:	27bd0020 	addiu	sp,sp,32
c3c09a3c:	ae0200bc 	sw	v0,188(s0)
c3c09a40:	8fbf001c 	lw	ra,28(sp)
c3c09a44:	8fb20018 	lw	s2,24(sp)
c3c09a48:	8fb10014 	lw	s1,20(sp)
c3c09a4c:	8fb00010 	lw	s0,16(sp)
c3c09a50:	00801021 	move	v0,a0
c3c09a54:	03e00008 	jr	ra
c3c09a58:	27bd0020 	addiu	sp,sp,32
c3c09a5c:	0cf03085 	jal	0xc3c0c214
c3c09a60:	00000000 	nop
c3c09a64:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c09a68:	00408021 	move	s0,v0
c3c09a6c:	3c04c3c1 	lui	a0,0xc3c1
c3c09a70:	3c05c3c1 	lui	a1,0xc3c1
c3c09a74:	2484d484 	addiu	a0,a0,-11132
c3c09a78:	24a5cb28 	addiu	a1,a1,-13528
c3c09a7c:	00403821 	move	a3,v0
c3c09a80:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c09a84:	24060020 	li	a2,32
c3c09a88:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c09a8c:	02002021 	move	a0,s0
c3c09a90:	1000ffe3 	b	0xc3c09a20
c3c09a94:	2404ffff 	li	a0,-1
c3c09a98:	0cf03085 	jal	0xc3c0c214
c3c09a9c:	00000000 	nop
c3c09aa0:	00408021 	move	s0,v0
c3c09aa4:	3c03c3c1 	lui	v1,0xc3c1
c3c09aa8:	3c02c3c1 	lui	v0,0xc3c1
c3c09aac:	2464d264 	addiu	a0,v1,-11676
c3c09ab0:	2445cb28 	addiu	a1,v0,-13528
c3c09ab4:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c09ab8:	24060027 	li	a2,39
c3c09abc:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c09ac0:	02002021 	move	a0,s0
c3c09ac4:	1000ffd6 	b	0xc3c09a20
c3c09ac8:	2404ffff 	li	a0,-1
c3c09acc:	27bdffe0 	addiu	sp,sp,-32
c3c09ad0:	afb20018 	sw	s2,24(sp)
c3c09ad4:	afb00010 	sw	s0,16(sp)
c3c09ad8:	afbf001c 	sw	ra,28(sp)
c3c09adc:	afb10014 	sw	s1,20(sp)
c3c09ae0:	00a08021 	move	s0,a1
c3c09ae4:	10a00005 	beqz	a1,0xc3c09afc
c3c09ae8:	00809021 	move	s2,a0
c3c09aec:	80a20000 	lb	v0,0(a1)
c3c09af0:	00a02021 	move	a0,a1
c3c09af4:	14400014 	bnez	v0,0xc3c09b48
c3c09af8:	2405003d 	li	a1,61
c3c09afc:	0cf03085 	jal	0xc3c0c214
c3c09b00:	00000000 	nop
c3c09b04:	3c04c3c1 	lui	a0,0xc3c1
c3c09b08:	3c05c3c1 	lui	a1,0xc3c1
c3c09b0c:	00408021 	move	s0,v0
c3c09b10:	2484d1fc 	addiu	a0,a0,-11780
c3c09b14:	24a5cb40 	addiu	a1,a1,-13504
c3c09b18:	2406002a 	li	a2,42
c3c09b1c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c09b20:	00000000 	nop
c3c09b24:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c09b28:	02002021 	move	a0,s0
c3c09b2c:	24020001 	li	v0,1
c3c09b30:	8fbf001c 	lw	ra,28(sp)
c3c09b34:	8fb20018 	lw	s2,24(sp)
c3c09b38:	8fb10014 	lw	s1,20(sp)
c3c09b3c:	8fb00010 	lw	s0,16(sp)
c3c09b40:	03e00008 	jr	ra
c3c09b44:	27bd0020 	addiu	sp,sp,32
c3c09b48:	0cf02ead 	jal	0xc3c0bab4
c3c09b4c:	00000000 	nop
c3c09b50:	02002821 	move	a1,s0
c3c09b54:	1040ffe9 	beqz	v0,0xc3c09afc
c3c09b58:	02402021 	move	a0,s2
c3c09b5c:	0cf02818 	jal	0xc3c0a060
c3c09b60:	00000000 	nop
c3c09b64:	00408821 	move	s1,v0
c3c09b68:	00402021 	move	a0,v0
c3c09b6c:	2405003d 	li	a1,61
c3c09b70:	1220ffef 	beqz	s1,0xc3c09b30
c3c09b74:	24020001 	li	v0,1
c3c09b78:	0cf02ead 	jal	0xc3c0bab4
c3c09b7c:	00000000 	nop
c3c09b80:	24460001 	addiu	a2,v0,1
c3c09b84:	02202021 	move	a0,s1
c3c09b88:	02202821 	move	a1,s1
c3c09b8c:	10400009 	beqz	v0,0xc3c09bb4
c3c09b90:	24070001 	li	a3,1
c3c09b94:	02402021 	move	a0,s2
c3c09b98:	0cf0273c 	jal	0xc3c09cf0
c3c09b9c:	a0400000 	sb	zero,0(v0)
c3c09ba0:	00408021 	move	s0,v0
c3c09ba4:	0cf00999 	jal	0xc3c02664
c3c09ba8:	02202021 	move	a0,s1
c3c09bac:	1000ffe0 	b	0xc3c09b30
c3c09bb0:	02001021 	move	v0,s0
c3c09bb4:	0cf00999 	jal	0xc3c02664
c3c09bb8:	00000000 	nop
c3c09bbc:	0cf03085 	jal	0xc3c0c214
c3c09bc0:	00000000 	nop
c3c09bc4:	3c06c3c1 	lui	a2,0xc3c1
c3c09bc8:	3c03c3c1 	lui	v1,0xc3c1
c3c09bcc:	24c4d1fc 	addiu	a0,a2,-11780
c3c09bd0:	00408021 	move	s0,v0
c3c09bd4:	2465cb40 	addiu	a1,v1,-13504
c3c09bd8:	1000ffd0 	b	0xc3c09b1c
c3c09bdc:	2406003d 	li	a2,61
c3c09be0:	27bdffd8 	addiu	sp,sp,-40
c3c09be4:	afb10014 	sw	s1,20(sp)
c3c09be8:	00808821 	move	s1,a0
c3c09bec:	afbf0020 	sw	ra,32(sp)
c3c09bf0:	afb3001c 	sw	s3,28(sp)
c3c09bf4:	afb20018 	sw	s2,24(sp)
c3c09bf8:	afb00010 	sw	s0,16(sp)
c3c09bfc:	00c09021 	move	s2,a2
c3c09c00:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c09c04:	00a09821 	move	s3,a1
c3c09c08:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c09c0c:	02202021 	move	a0,s1
c3c09c10:	1040001a 	beqz	v0,0xc3c09c7c
c3c09c14:	00408021 	move	s0,v0
c3c09c18:	8c430010 	lw	v1,16(v0)
c3c09c1c:	8c44000c 	lw	a0,12(v0)
c3c09c20:	000310c0 	sll	v0,v1,0x3
c3c09c24:	0cf009a8 	jal	0xc3c026a0
c3c09c28:	24450008 	addiu	a1,v0,8
c3c09c2c:	10400021 	beqz	v0,0xc3c09cb4
c3c09c30:	00000000 	nop
c3c09c34:	8e0c0010 	lw	t4,16(s0)
c3c09c38:	ae02000c 	sw	v0,12(s0)
c3c09c3c:	000c58c0 	sll	t3,t4,0x3
c3c09c40:	01625021 	addu	t2,t3,v0
c3c09c44:	ad520000 	sw	s2,0(t2)
c3c09c48:	8e090010 	lw	t1,16(s0)
c3c09c4c:	ad530004 	sw	s3,4(t2)
c3c09c50:	25280001 	addiu	t0,t1,1
c3c09c54:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c09c58:	ae080010 	sw	t0,16(s0)
c3c09c5c:	00001021 	move	v0,zero
c3c09c60:	8fbf0020 	lw	ra,32(sp)
c3c09c64:	8fb3001c 	lw	s3,28(sp)
c3c09c68:	8fb20018 	lw	s2,24(sp)
c3c09c6c:	8fb10014 	lw	s1,20(sp)
c3c09c70:	8fb00010 	lw	s0,16(sp)
c3c09c74:	03e00008 	jr	ra
c3c09c78:	27bd0028 	addiu	sp,sp,40
c3c09c7c:	0cf03085 	jal	0xc3c0c214
c3c09c80:	00000000 	nop
c3c09c84:	3c04c3c1 	lui	a0,0xc3c1
c3c09c88:	3c05c3c1 	lui	a1,0xc3c1
c3c09c8c:	00408021 	move	s0,v0
c3c09c90:	2484d484 	addiu	a0,a0,-11132
c3c09c94:	24a5cb4c 	addiu	a1,a1,-13492
c3c09c98:	02203821 	move	a3,s1
c3c09c9c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c09ca0:	24060026 	li	a2,38
c3c09ca4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c09ca8:	02002021 	move	a0,s0
c3c09cac:	1000ffec 	b	0xc3c09c60
c3c09cb0:	2402ffff 	li	v0,-1
c3c09cb4:	0cf03085 	jal	0xc3c0c214
c3c09cb8:	00000000 	nop
c3c09cbc:	3c07c3c1 	lui	a3,0xc3c1
c3c09cc0:	3c06c3c1 	lui	a2,0xc3c1
c3c09cc4:	24e5cb4c 	addiu	a1,a3,-13492
c3c09cc8:	24c4d264 	addiu	a0,a2,-11676
c3c09ccc:	00408821 	move	s1,v0
c3c09cd0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c09cd4:	2406002e 	li	a2,46
c3c09cd8:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c09cdc:	02202021 	move	a0,s1
c3c09ce0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c09ce4:	00000000 	nop
c3c09ce8:	1000ffdd 	b	0xc3c09c60
c3c09cec:	2402ffff 	li	v0,-1
c3c09cf0:	27bdffc0 	addiu	sp,sp,-64
c3c09cf4:	afb5002c 	sw	s5,44(sp)
c3c09cf8:	afb40028 	sw	s4,40(sp)
c3c09cfc:	afb1001c 	sw	s1,28(sp)
c3c09d00:	afb00018 	sw	s0,24(sp)
c3c09d04:	afbf0038 	sw	ra,56(sp)
c3c09d08:	afb70034 	sw	s7,52(sp)
c3c09d0c:	afb60030 	sw	s6,48(sp)
c3c09d10:	afb30024 	sw	s3,36(sp)
c3c09d14:	afb20020 	sw	s2,32(sp)
c3c09d18:	00a08821 	move	s1,a1
c3c09d1c:	0080a021 	move	s4,a0
c3c09d20:	00c08021 	move	s0,a2
c3c09d24:	10a00004 	beqz	a1,0xc3c09d38
c3c09d28:	00e0a821 	move	s5,a3
c3c09d2c:	80a20000 	lb	v0,0(a1)
c3c09d30:	5440001c 	bnezl	v0,0xc3c09da4
c3c09d34:	00a02021 	move	a0,a1
c3c09d38:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c09d3c:	00000000 	nop
c3c09d40:	24030016 	li	v1,22
c3c09d44:	0cf03085 	jal	0xc3c0c214
c3c09d48:	ac430000 	sw	v1,0(v0)
c3c09d4c:	3c04c3c1 	lui	a0,0xc3c1
c3c09d50:	3c05c3c1 	lui	a1,0xc3c1
c3c09d54:	00408021 	move	s0,v0
c3c09d58:	2484d1fc 	addiu	a0,a0,-11780
c3c09d5c:	24a5cb68 	addiu	a1,a1,-13464
c3c09d60:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c09d64:	24060048 	li	a2,72
c3c09d68:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c09d6c:	02002021 	move	a0,s0
c3c09d70:	2404ffff 	li	a0,-1
c3c09d74:	8fbf0038 	lw	ra,56(sp)
c3c09d78:	8fb70034 	lw	s7,52(sp)
c3c09d7c:	8fb60030 	lw	s6,48(sp)
c3c09d80:	8fb5002c 	lw	s5,44(sp)
c3c09d84:	8fb40028 	lw	s4,40(sp)
c3c09d88:	8fb30024 	lw	s3,36(sp)
c3c09d8c:	8fb20020 	lw	s2,32(sp)
c3c09d90:	8fb1001c 	lw	s1,28(sp)
c3c09d94:	8fb00018 	lw	s0,24(sp)
c3c09d98:	00801021 	move	v0,a0
c3c09d9c:	03e00008 	jr	ra
c3c09da0:	27bd0040 	addiu	sp,sp,64
c3c09da4:	0cf02ead 	jal	0xc3c0bab4
c3c09da8:	2405003d 	li	a1,61
c3c09dac:	1440ffe2 	bnez	v0,0xc3c09d38
c3c09db0:	00000000 	nop
c3c09db4:	1200ffe0 	beqz	s0,0xc3c09d38
c3c09db8:	00000000 	nop
c3c09dbc:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c09dc0:	00000000 	nop
c3c09dc4:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c09dc8:	00000000 	nop
c3c09dcc:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c09dd0:	00402021 	move	a0,v0
c3c09dd4:	10400082 	beqz	v0,0xc3c09fe0
c3c09dd8:	00409821 	move	s3,v0
c3c09ddc:	820b0000 	lb	t3,0(s0)
c3c09de0:	2456005c 	addiu	s6,v0,92
c3c09de4:	396a003d 	xori	t2,t3,0x3d
c3c09de8:	2d490001 	sltiu	t1,t2,1
c3c09dec:	02099021 	addu	s2,s0,t1
c3c09df0:	0cf02f13 	jal	0xc3c0bc4c
c3c09df4:	02402021 	move	a0,s2
c3c09df8:	02802021 	move	a0,s4
c3c09dfc:	02202821 	move	a1,s1
c3c09e00:	27a60010 	addiu	a2,sp,16
c3c09e04:	0cf024dc 	jal	0xc3c09370
c3c09e08:	0040b821 	move	s7,v0
c3c09e0c:	1040004d 	beqz	v0,0xc3c09f44
c3c09e10:	00408021 	move	s0,v0
c3c09e14:	12a00010 	beqz	s5,0xc3c09e58
c3c09e18:	00000000 	nop
c3c09e1c:	0cf02f13 	jal	0xc3c0bc4c
c3c09e20:	00402021 	move	a0,v0
c3c09e24:	0057602b 	sltu	t4,v0,s7
c3c09e28:	5580000f 	bnezl	t4,0xc3c09e68
c3c09e2c:	8e65005c 	lw	a1,92(s3)
c3c09e30:	924e0000 	lbu	t6,0(s2)
c3c09e34:	a20e0000 	sb	t6,0(s0)
c3c09e38:	26100001 	addiu	s0,s0,1
c3c09e3c:	820d0000 	lb	t5,0(s0)
c3c09e40:	15a0fffb 	bnez	t5,0xc3c09e30
c3c09e44:	26520001 	addiu	s2,s2,1
c3c09e48:	3c12c3c1 	lui	s2,0xc3c1
c3c09e4c:	02202021 	move	a0,s1
c3c09e50:	0cf02ebe 	jal	0xc3c0baf8
c3c09e54:	2645d8f4 	addiu	a1,s2,-9996
c3c09e58:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c09e5c:	00000000 	nop
c3c09e60:	1000ffc4 	b	0xc3c09d74
c3c09e64:	00002021 	move	a0,zero
c3c09e68:	8fb00010 	lw	s0,16(sp)
c3c09e6c:	823f0000 	lb	ra,0(s1)
c3c09e70:	3be2003d 	xori	v0,ra,0x3d
c3c09e74:	0002c82b 	sltu	t9,zero,v0
c3c09e78:	001fc02b 	sltu	t8,zero,ra
c3c09e7c:	0319a824 	and	s5,t8,t9
c3c09e80:	12a00009 	beqz	s5,0xc3c09ea8
c3c09e84:	02202021 	move	a0,s1
c3c09e88:	24840001 	addiu	a0,a0,1
c3c09e8c:	80870000 	lb	a3,0(a0)
c3c09e90:	38e9003d 	xori	t1,a3,0x3d
c3c09e94:	0009182b 	sltu	v1,zero,t1
c3c09e98:	0007402b 	sltu	t0,zero,a3
c3c09e9c:	01033024 	and	a2,t0,v1
c3c09ea0:	54c0fffa 	bnezl	a2,0xc3c09e8c
c3c09ea4:	24840001 	addiu	a0,a0,1
c3c09ea8:	00916823 	subu	t5,a0,s1
c3c09eac:	01b76021 	addu	t4,t5,s7
c3c09eb0:	00105880 	sll	t3,s0,0x2
c3c09eb4:	25840002 	addiu	a0,t4,2
c3c09eb8:	0cf00988 	jal	0xc3c02620
c3c09ebc:	01658021 	addu	s0,t3,a1
c3c09ec0:	8faa0010 	lw	t2,16(sp)
c3c09ec4:	8ec40000 	lw	a0,0(s6)
c3c09ec8:	000a2880 	sll	a1,t2,0x2
c3c09ecc:	00a4b821 	addu	s7,a1,a0
c3c09ed0:	ae020000 	sw	v0,0(s0)
c3c09ed4:	8ef60000 	lw	s6,0(s7)
c3c09ed8:	16c00004 	bnez	s6,0xc3c09eec
c3c09edc:	02c02821 	move	a1,s6
c3c09ee0:	1000002d 	b	0xc3c09f98
c3c09ee4:	00000000 	nop
c3c09ee8:	24a50001 	addiu	a1,a1,1
c3c09eec:	82340000 	lb	s4,0(s1)
c3c09ef0:	26310001 	addiu	s1,s1,1
c3c09ef4:	3a9f003d 	xori	ra,s4,0x3d
c3c09ef8:	2ff80001 	sltiu	t8,ra,1
c3c09efc:	2e950001 	sltiu	s5,s4,1
c3c09f00:	02b89825 	or	s3,s5,t8
c3c09f04:	1260fff8 	beqz	s3,0xc3c09ee8
c3c09f08:	a0b40000 	sb	s4,0(a1)
c3c09f0c:	2402003d 	li	v0,61
c3c09f10:	a0a20000 	sb	v0,0(a1)
c3c09f14:	24a30001 	addiu	v1,a1,1
c3c09f18:	92460000 	lbu	a2,0(s2)
c3c09f1c:	26520001 	addiu	s2,s2,1
c3c09f20:	a0660000 	sb	a2,0(v1)
c3c09f24:	14c0fffc 	bnez	a2,0xc3c09f18
c3c09f28:	24630001 	addiu	v1,v1,1
c3c09f2c:	3c12c3c1 	lui	s2,0xc3c1
c3c09f30:	02202021 	move	a0,s1
c3c09f34:	0cf02ebe 	jal	0xc3c0baf8
c3c09f38:	2645d8f4 	addiu	a1,s2,-9996
c3c09f3c:	1000ffc6 	b	0xc3c09e58
c3c09f40:	00000000 	nop
c3c09f44:	8e62005c 	lw	v0,92(s3)
c3c09f48:	10400008 	beqz	v0,0xc3c09f6c
c3c09f4c:	00008021 	move	s0,zero
c3c09f50:	00401821 	move	v1,v0
c3c09f54:	10000003 	b	0xc3c09f64
c3c09f58:	8c420000 	lw	v0,0(v0)
c3c09f5c:	8c620000 	lw	v0,0(v1)
c3c09f60:	26100001 	addiu	s0,s0,1
c3c09f64:	1440fffd 	bnez	v0,0xc3c09f5c
c3c09f68:	24630004 	addiu	v1,v1,4
c3c09f6c:	00109880 	sll	s3,s0,0x2
c3c09f70:	8ec40000 	lw	a0,0(s6)
c3c09f74:	0cf009a8 	jal	0xc3c026a0
c3c09f78:	26650008 	addiu	a1,s3,8
c3c09f7c:	1040002d 	beqz	v0,0xc3c0a034
c3c09f80:	0262a021 	addu	s4,s3,v0
c3c09f84:	00402821 	move	a1,v0
c3c09f88:	ae800004 	sw	zero,4(s4)
c3c09f8c:	aec20000 	sw	v0,0(s6)
c3c09f90:	1000ffb6 	b	0xc3c09e6c
c3c09f94:	afb00010 	sw	s0,16(sp)
c3c09f98:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c09f9c:	3c11c3c1 	lui	s1,0xc3c1
c3c09fa0:	240f000c 	li	t7,12
c3c09fa4:	0cf03085 	jal	0xc3c0c214
c3c09fa8:	ac4f0000 	sw	t7,0(v0)
c3c09fac:	3c0ec3c1 	lui	t6,0xc3c1
c3c09fb0:	00408021 	move	s0,v0
c3c09fb4:	25c5cb68 	addiu	a1,t6,-13464
c3c09fb8:	2624d264 	addiu	a0,s1,-11676
c3c09fbc:	240600b3 	li	a2,179
c3c09fc0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c09fc4:	00000000 	nop
c3c09fc8:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c09fcc:	02002021 	move	a0,s0
c3c09fd0:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c09fd4:	00000000 	nop
c3c09fd8:	1000ff66 	b	0xc3c09d74
c3c09fdc:	2404ffff 	li	a0,-1
c3c09fe0:	0cf03085 	jal	0xc3c0c214
c3c09fe4:	00000000 	nop
c3c09fe8:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c09fec:	00408821 	move	s1,v0
c3c09ff0:	3c08c3c1 	lui	t0,0xc3c1
c3c09ff4:	3c07c3c1 	lui	a3,0xc3c1
c3c09ff8:	24e5cb68 	addiu	a1,a3,-13464
c3c09ffc:	2504d484 	addiu	a0,t0,-11132
c3c0a000:	24060050 	li	a2,80
c3c0a004:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0a008:	00403821 	move	a3,v0
c3c0a00c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0a010:	02202021 	move	a0,s1
c3c0a014:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0a018:	00000000 	nop
c3c0a01c:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0a020:	00000000 	nop
c3c0a024:	24060003 	li	a2,3
c3c0a028:	2404ffff 	li	a0,-1
c3c0a02c:	1000ff51 	b	0xc3c09d74
c3c0a030:	ac460000 	sw	a2,0(v0)
c3c0a034:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0a038:	2413000c 	li	s3,12
c3c0a03c:	0cf03085 	jal	0xc3c0c214
c3c0a040:	ac530000 	sw	s3,0(v0)
c3c0a044:	3c12c3c1 	lui	s2,0xc3c1
c3c0a048:	3c0fc3c1 	lui	t7,0xc3c1
c3c0a04c:	00408021 	move	s0,v0
c3c0a050:	2645cb68 	addiu	a1,s2,-13464
c3c0a054:	25e4d264 	addiu	a0,t7,-11676
c3c0a058:	1000ffd9 	b	0xc3c09fc0
c3c0a05c:	2406009c 	li	a2,156
c3c0a060:	27bdffe0 	addiu	sp,sp,-32
c3c0a064:	00a02021 	move	a0,a1
c3c0a068:	afbf001c 	sw	ra,28(sp)
c3c0a06c:	afb20018 	sw	s2,24(sp)
c3c0a070:	afb10014 	sw	s1,20(sp)
c3c0a074:	afb00010 	sw	s0,16(sp)
c3c0a078:	0cf02f13 	jal	0xc3c0bc4c
c3c0a07c:	00a08821 	move	s1,a1
c3c0a080:	24500001 	addiu	s0,v0,1
c3c0a084:	0cf00988 	jal	0xc3c02620
c3c0a088:	02002021 	move	a0,s0
c3c0a08c:	00409021 	move	s2,v0
c3c0a090:	02202821 	move	a1,s1
c3c0a094:	02003021 	move	a2,s0
c3c0a098:	10400003 	beqz	v0,0xc3c0a0a8
c3c0a09c:	00402021 	move	a0,v0
c3c0a0a0:	0cf02f48 	jal	0xc3c0bd20
c3c0a0a4:	00000000 	nop
c3c0a0a8:	02401021 	move	v0,s2
c3c0a0ac:	8fbf001c 	lw	ra,28(sp)
c3c0a0b0:	8fb20018 	lw	s2,24(sp)
c3c0a0b4:	8fb10014 	lw	s1,20(sp)
c3c0a0b8:	8fb00010 	lw	s0,16(sp)
c3c0a0bc:	03e00008 	jr	ra
c3c0a0c0:	27bd0020 	addiu	sp,sp,32
c3c0a0c4:	27bdffd0 	addiu	sp,sp,-48
c3c0a0c8:	afb20028 	sw	s2,40(sp)
c3c0a0cc:	afb10024 	sw	s1,36(sp)
c3c0a0d0:	afbf002c 	sw	ra,44(sp)
c3c0a0d4:	afb00020 	sw	s0,32(sp)
c3c0a0d8:	0cf024b7 	jal	0xc3c092dc <__thread_special>
c3c0a0dc:	00808821 	move	s1,a0
c3c0a0e0:	10400023 	beqz	v0,0xc3c0a170
c3c0a0e4:	00409021 	move	s2,v0
c3c0a0e8:	24030001 	li	v1,1
c3c0a0ec:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c0a0f0:	a043000c 	sb	v1,12(v0)
c3c0a0f4:	0cf0286c 	jal	0xc3c0a1b0
c3c0a0f8:	8e440008 	lw	a0,8(s2)
c3c0a0fc:	8e440008 	lw	a0,8(s2)
c3c0a100:	0cf01e0f 	jal	0xc3c0783c <libc_sys_api_0b>
c3c0a104:	27a50018 	addiu	a1,sp,24
c3c0a108:	8e45004c 	lw	a1,76(s2)
c3c0a10c:	8e460008 	lw	a2,8(s2)
c3c0a110:	0cf026f8 	jal	0xc3c09be0
c3c0a114:	96440008 	lhu	a0,8(s2)
c3c0a118:	0cf01fcb 	jal	0xc3c07f2c
c3c0a11c:	8e440008 	lw	a0,8(s2)
c3c0a120:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0a124:	8e510078 	lw	s1,120(s2)
c3c0a128:	41706000 	di	s0
c3c0a12c:	000000c0 	ehb
c3c0a130:	0cf00999 	jal	0xc3c02664
c3c0a134:	02402021 	move	a0,s2
c3c0a138:	93a40018 	lbu	a0,24(sp)
c3c0a13c:	0cf03055 	jal	0xc3c0c154 <stub_0001_0007>
c3c0a140:	02202821 	move	a1,s1
c3c0a144:	40016000 	mfc0	at,c0_status
c3c0a148:	7e010004 	ins	at,s0,0x0,0x1
c3c0a14c:	40816000 	mtc0	at,c0_status
c3c0a150:	000000c0 	ehb
c3c0a154:	00001021 	move	v0,zero
c3c0a158:	8fbf002c 	lw	ra,44(sp)
c3c0a15c:	8fb20028 	lw	s2,40(sp)
c3c0a160:	8fb10024 	lw	s1,36(sp)
c3c0a164:	8fb00020 	lw	s0,32(sp)
c3c0a168:	03e00008 	jr	ra
c3c0a16c:	27bd0030 	addiu	sp,sp,48
c3c0a170:	0cf03085 	jal	0xc3c0c214
c3c0a174:	00000000 	nop
c3c0a178:	3c04c3c1 	lui	a0,0xc3c1
c3c0a17c:	3c05c3c1 	lui	a1,0xc3c1
c3c0a180:	00408021 	move	s0,v0
c3c0a184:	2484d55c 	addiu	a0,a0,-10916
c3c0a188:	24a5cb74 	addiu	a1,a1,-13452
c3c0a18c:	3227ffff 	andi	a3,s1,0xffff
c3c0a190:	24060027 	li	a2,39
c3c0a194:	00111402 	srl	v0,s1,0x10
c3c0a198:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0a19c:	afa20010 	sw	v0,16(sp)
c3c0a1a0:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0a1a4:	02002021 	move	a0,s0
c3c0a1a8:	1000ffeb 	b	0xc3c0a158
c3c0a1ac:	24020003 	li	v0,3
c3c0a1b0:	27bdffe0 	addiu	sp,sp,-32
c3c0a1b4:	afb10014 	sw	s1,20(sp)
c3c0a1b8:	3091ffff 	andi	s1,a0,0xffff
c3c0a1bc:	afbf001c 	sw	ra,28(sp)
c3c0a1c0:	afb20018 	sw	s2,24(sp)
c3c0a1c4:	afb00010 	sw	s0,16(sp)
c3c0a1c8:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c0a1cc:	00808021 	move	s0,a0
c3c0a1d0:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c0a1d4:	02202021 	move	a0,s1
c3c0a1d8:	00402021 	move	a0,v0
c3c0a1dc:	10400015 	beqz	v0,0xc3c0a234
c3c0a1e0:	2412ffff 	li	s2,-1
c3c0a1e4:	8c830000 	lw	v1,0(a0)
c3c0a1e8:	8c620008 	lw	v0,8(v1)
c3c0a1ec:	5050000e 	beql	v0,s0,0xc3c0a228
c3c0a1f0:	8c660000 	lw	a2,0(v1)
c3c0a1f4:	00602021 	move	a0,v1
c3c0a1f8:	8c630000 	lw	v1,0(v1)
c3c0a1fc:	5460fffa 	bnezl	v1,0xc3c0a1e8
c3c0a200:	8c830000 	lw	v1,0(a0)
c3c0a204:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0a208:	00000000 	nop
c3c0a20c:	02401021 	move	v0,s2
c3c0a210:	8fbf001c 	lw	ra,28(sp)
c3c0a214:	8fb20018 	lw	s2,24(sp)
c3c0a218:	8fb10014 	lw	s1,20(sp)
c3c0a21c:	8fb00010 	lw	s0,16(sp)
c3c0a220:	03e00008 	jr	ra
c3c0a224:	27bd0020 	addiu	sp,sp,32
c3c0a228:	00009021 	move	s2,zero
c3c0a22c:	1000fff5 	b	0xc3c0a204
c3c0a230:	ac860000 	sw	a2,0(a0)
c3c0a234:	0cf03085 	jal	0xc3c0c214
c3c0a238:	00000000 	nop
c3c0a23c:	3c05c3c1 	lui	a1,0xc3c1
c3c0a240:	3c04c3c1 	lui	a0,0xc3c1
c3c0a244:	24a5cb84 	addiu	a1,a1,-13436
c3c0a248:	02203821 	move	a3,s1
c3c0a24c:	24060024 	li	a2,36
c3c0a250:	00408021 	move	s0,v0
c3c0a254:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0a258:	2484d484 	addiu	a0,a0,-11132
c3c0a25c:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0a260:	02002021 	move	a0,s0
c3c0a264:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0a268:	00000000 	nop
c3c0a26c:	1000ffe8 	b	0xc3c0a210
c3c0a270:	2402ffff 	li	v0,-1
c3c0a274:	27bdffd8 	addiu	sp,sp,-40
c3c0a278:	afb20020 	sw	s2,32(sp)
c3c0a27c:	afb00018 	sw	s0,24(sp)
c3c0a280:	afbf0024 	sw	ra,36(sp)
c3c0a284:	afb1001c 	sw	s1,28(sp)
c3c0a288:	00a08021 	move	s0,a1
c3c0a28c:	10a00004 	beqz	a1,0xc3c0a2a0
c3c0a290:	00809021 	move	s2,a0
c3c0a294:	80a20000 	lb	v0,0(a1)
c3c0a298:	54400018 	bnezl	v0,0xc3c0a2fc
c3c0a29c:	00a02021 	move	a0,a1
c3c0a2a0:	0cf03085 	jal	0xc3c0c214
c3c0a2a4:	00000000 	nop
c3c0a2a8:	3c05c3c1 	lui	a1,0xc3c1
c3c0a2ac:	3c04c3c1 	lui	a0,0xc3c1
c3c0a2b0:	24a5cba0 	addiu	a1,a1,-13408
c3c0a2b4:	2406003d 	li	a2,61
c3c0a2b8:	00408021 	move	s0,v0
c3c0a2bc:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0a2c0:	2484d1fc 	addiu	a0,a0,-11780
c3c0a2c4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0a2c8:	02002021 	move	a0,s0
c3c0a2cc:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0a2d0:	00000000 	nop
c3c0a2d4:	24030016 	li	v1,22
c3c0a2d8:	2404ffff 	li	a0,-1
c3c0a2dc:	ac430000 	sw	v1,0(v0)
c3c0a2e0:	8fbf0024 	lw	ra,36(sp)
c3c0a2e4:	8fb20020 	lw	s2,32(sp)
c3c0a2e8:	8fb1001c 	lw	s1,28(sp)
c3c0a2ec:	8fb00018 	lw	s0,24(sp)
c3c0a2f0:	00801021 	move	v0,a0
c3c0a2f4:	03e00008 	jr	ra
c3c0a2f8:	27bd0028 	addiu	sp,sp,40
c3c0a2fc:	0cf02ead 	jal	0xc3c0bab4
c3c0a300:	2405003d 	li	a1,61
c3c0a304:	1440ffe6 	bnez	v0,0xc3c0a2a0
c3c0a308:	00000000 	nop
c3c0a30c:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c0a310:	00000000 	nop
c3c0a314:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c0a318:	00000000 	nop
c3c0a31c:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c0a320:	00402021 	move	a0,v0
c3c0a324:	1440000a 	bnez	v0,0xc3c0a350
c3c0a328:	2451005c 	addiu	s1,v0,92
c3c0a32c:	10000012 	b	0xc3c0a378
c3c0a330:	00000000 	nop
c3c0a334:	8e290000 	lw	t1,0(s1)
c3c0a338:	000b5080 	sll	t2,t3,0x2
c3c0a33c:	012a1821 	addu	v1,t1,t2
c3c0a340:	8c6c0004 	lw	t4,4(v1)
c3c0a344:	ac6c0000 	sw	t4,0(v1)
c3c0a348:	1580fffd 	bnez	t4,0xc3c0a340
c3c0a34c:	24630004 	addiu	v1,v1,4
c3c0a350:	02402021 	move	a0,s2
c3c0a354:	02002821 	move	a1,s0
c3c0a358:	0cf024dc 	jal	0xc3c09370
c3c0a35c:	27a60010 	addiu	a2,sp,16
c3c0a360:	1440fff4 	bnez	v0,0xc3c0a334
c3c0a364:	8fab0010 	lw	t3,16(sp)
c3c0a368:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0a36c:	00000000 	nop
c3c0a370:	1000ffdb 	b	0xc3c0a2e0
c3c0a374:	00002021 	move	a0,zero
c3c0a378:	0cf03085 	jal	0xc3c0c214
c3c0a37c:	00000000 	nop
c3c0a380:	0cf02388 	jal	0xc3c08e20 <libc_sys_api_25>
c3c0a384:	00408821 	move	s1,v0
c3c0a388:	3c08c3c1 	lui	t0,0xc3c1
c3c0a38c:	3c07c3c1 	lui	a3,0xc3c1
c3c0a390:	24e5cba0 	addiu	a1,a3,-13408
c3c0a394:	2504d484 	addiu	a0,t0,-11132
c3c0a398:	00403821 	move	a3,v0
c3c0a39c:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0a3a0:	24060046 	li	a2,70
c3c0a3a4:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0a3a8:	02202021 	move	a0,s1
c3c0a3ac:	0cf0239c 	jal	0xc3c08e70 <libc_sys_api_24>
c3c0a3b0:	00000000 	nop
c3c0a3b4:	24060003 	li	a2,3
c3c0a3b8:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0a3bc:	ac460000 	sw	a2,0(v0)
c3c0a3c0:	1000ffc7 	b	0xc3c0a2e0
c3c0a3c4:	2404ffff 	li	a0,-1

c3c0a3c8 <kill>:
c3c0a3c8:	27bdffd8 	addiu	sp,sp,-40
c3c0a3cc:	afb3001c 	sw	s3,28(sp)
c3c0a3d0:	00809821 	move	s3,a0
c3c0a3d4:	afbf0020 	sw	ra,32(sp)
c3c0a3d8:	afb10014 	sw	s1,20(sp)
c3c0a3dc:	afb20018 	sw	s2,24(sp)
c3c0a3e0:	0cf03028 	jal	0xc3c0c0a0 <stub_OSSchedLock>
c3c0a3e4:	afb00010 	sw	s0,16(sp)
c3c0a3e8:	0cf01bc5 	jal	0xc3c06f14 <libc_sys_api_06>
c3c0a3ec:	02602021 	move	a0,s3
c3c0a3f0:	1040002f 	beqz	v0,0xc3c0a4b0
c3c0a3f4:	00408821 	move	s1,v0
c3c0a3f8:	8c4200e8 	lw	v0,232(v0)
c3c0a3fc:	18400010 	blez	v0,0xc3c0a440
c3c0a400:	00009021 	move	s2,zero
c3c0a404:	8e2300c0 	lw	v1,192(s1)
c3c0a408:	1060000d 	beqz	v1,0xc3c0a440
c3c0a40c:	02201821 	move	v1,s1
c3c0a410:	02208021 	move	s0,s1
c3c0a414:	8c6800c0 	lw	t0,192(v1)
c3c0a418:	0100f809 	jalr	t0
c3c0a41c:	26520001 	addiu	s2,s2,1
c3c0a420:	8e2700e8 	lw	a3,232(s1)
c3c0a424:	26100004 	addiu	s0,s0,4
c3c0a428:	0247302a 	slt	a2,s2,a3
c3c0a42c:	10c00004 	beqz	a2,0xc3c0a440
c3c0a430:	02001821 	move	v1,s0
c3c0a434:	8e0900c0 	lw	t1,192(s0)
c3c0a438:	5520fff7 	bnezl	t1,0xc3c0a418
c3c0a43c:	8c6800c0 	lw	t0,192(v1)
c3c0a440:	8e220000 	lw	v0,0(s1)
c3c0a444:	10400006 	beqz	v0,0xc3c0a460
c3c0a448:	00000000 	nop
c3c0a44c:	0cf02831 	jal	0xc3c0a0c4
c3c0a450:	8c440008 	lw	a0,8(v0)
c3c0a454:	8e220000 	lw	v0,0(s1)
c3c0a458:	1440fffc 	bnez	v0,0xc3c0a44c
c3c0a45c:	00000000 	nop
c3c0a460:	0cf02622 	jal	0xc3c09888
c3c0a464:	02602021 	move	a0,s3
c3c0a468:	0cf01ae3 	jal	0xc3c06b8c
c3c0a46c:	00000000 	nop
c3c0a470:	3c0bc3c1 	lui	t3,0xc3c1
c3c0a474:	8d6ae2fc 	lw	t2,-7428(t3)
c3c0a478:	0140f809 	jalr	t2
c3c0a47c:	02602021 	move	a0,s3
c3c0a480:	0cf0239e 	jal	0xc3c08e78 <__kernel_release_envp>
c3c0a484:	02602021 	move	a0,s3
c3c0a488:	0cf0303d 	jal	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0a48c:	00000000 	nop
c3c0a490:	8fbf0020 	lw	ra,32(sp)
c3c0a494:	8fb3001c 	lw	s3,28(sp)
c3c0a498:	8fb20018 	lw	s2,24(sp)
c3c0a49c:	8fb10014 	lw	s1,20(sp)
c3c0a4a0:	8fb00010 	lw	s0,16(sp)
c3c0a4a4:	00001021 	move	v0,zero
c3c0a4a8:	03e00008 	jr	ra
c3c0a4ac:	27bd0028 	addiu	sp,sp,40
c3c0a4b0:	0cf03085 	jal	0xc3c0c214
c3c0a4b4:	00000000 	nop
c3c0a4b8:	3c04c3c1 	lui	a0,0xc3c1
c3c0a4bc:	3c05c3c1 	lui	a1,0xc3c1
c3c0a4c0:	00408021 	move	s0,v0
c3c0a4c4:	2484d484 	addiu	a0,a0,-11132
c3c0a4c8:	24a5cbac 	addiu	a1,a1,-13396
c3c0a4cc:	02603821 	move	a3,s3
c3c0a4d0:	0cf03046 	jal	0xc3c0c118 <stub_printf>
c3c0a4d4:	24060028 	li	a2,40
c3c0a4d8:	0cf03079 	jal	0xc3c0c1e4 <stub_os_cpu_store_sr>
c3c0a4dc:	02002021 	move	a0,s0
c3c0a4e0:	1000ffe9 	b	0xc3c0a488
c3c0a4e4:	00000000 	nop

c3c0a4e8 <libc_sys_api_77>:
c3c0a4e8:	27bdffe0 	addiu	sp,sp,-32
c3c0a4ec:	afb10014 	sw	s1,20(sp)
c3c0a4f0:	00a08821 	move	s1,a1
c3c0a4f4:	2c870001 	sltiu	a3,a0,1
c3c0a4f8:	2e230001 	sltiu	v1,s1,1
c3c0a4fc:	3c05c3c1 	lui	a1,0xc3c1
c3c0a500:	00e31025 	or	v0,a3,v1
c3c0a504:	afb00010 	sw	s0,16(sp)
c3c0a508:	afbf0018 	sw	ra,24(sp)
c3c0a50c:	00808021 	move	s0,a0
c3c0a510:	24a5d47c 	addiu	a1,a1,-11140
c3c0a514:	14400005 	bnez	v0,0xc3c0a52c
c3c0a518:	24060004 	li	a2,4
c3c0a51c:	0cf02e95 	jal	0xc3c0ba54
c3c0a520:	00000000 	nop
c3c0a524:	50400008 	beqzl	v0,0xc3c0a548
c3c0a528:	8e04000c 	lw	a0,12(s0)
c3c0a52c:	24030016 	li	v1,22
c3c0a530:	8fbf0018 	lw	ra,24(sp)
c3c0a534:	8fb10014 	lw	s1,20(sp)
c3c0a538:	8fb00010 	lw	s0,16(sp)
c3c0a53c:	00601021 	move	v0,v1
c3c0a540:	03e00008 	jr	ra
c3c0a544:	27bd0020 	addiu	sp,sp,32
c3c0a548:	00001821 	move	v1,zero
c3c0a54c:	ae240000 	sw	a0,0(s1)
c3c0a550:	8fbf0018 	lw	ra,24(sp)
c3c0a554:	8fb10014 	lw	s1,20(sp)
c3c0a558:	8fb00010 	lw	s0,16(sp)
c3c0a55c:	00601021 	move	v0,v1
c3c0a560:	03e00008 	jr	ra
c3c0a564:	27bd0020 	addiu	sp,sp,32

c3c0a568 <libc_sys_api_76>:
c3c0a568:	27bdffe0 	addiu	sp,sp,-32
c3c0a56c:	afb10014 	sw	s1,20(sp)
c3c0a570:	00a08821 	move	s1,a1
c3c0a574:	3c05c3c1 	lui	a1,0xc3c1
c3c0a578:	afb00010 	sw	s0,16(sp)
c3c0a57c:	afbf0018 	sw	ra,24(sp)
c3c0a580:	24060004 	li	a2,4
c3c0a584:	00808021 	move	s0,a0
c3c0a588:	10800005 	beqz	a0,0xc3c0a5a0
c3c0a58c:	24a5d47c 	addiu	a1,a1,-11140
c3c0a590:	0cf02e95 	jal	0xc3c0ba54
c3c0a594:	00000000 	nop
c3c0a598:	50400007 	beqzl	v0,0xc3c0a5b8
c3c0a59c:	ae11000c 	sw	s1,12(s0)
c3c0a5a0:	8fbf0018 	lw	ra,24(sp)
c3c0a5a4:	8fb10014 	lw	s1,20(sp)
c3c0a5a8:	8fb00010 	lw	s0,16(sp)
c3c0a5ac:	24020016 	li	v0,22
c3c0a5b0:	03e00008 	jr	ra
c3c0a5b4:	27bd0020 	addiu	sp,sp,32
c3c0a5b8:	8fbf0018 	lw	ra,24(sp)
c3c0a5bc:	8fb10014 	lw	s1,20(sp)
c3c0a5c0:	8fb00010 	lw	s0,16(sp)
c3c0a5c4:	00001021 	move	v0,zero
c3c0a5c8:	03e00008 	jr	ra
c3c0a5cc:	27bd0020 	addiu	sp,sp,32

c3c0a5d0 <libc_sys_api_66>:
c3c0a5d0:	27bdffe8 	addiu	sp,sp,-24
c3c0a5d4:	afbf0010 	sw	ra,16(sp)
c3c0a5d8:	0cf024b7 	jal	0xc3c092dc <__thread_special>
c3c0a5dc:	00000000 	nop
c3c0a5e0:	00401821 	move	v1,v0
c3c0a5e4:	10600004 	beqz	v1,0xc3c0a5f8
c3c0a5e8:	24020003 	li	v0,3
c3c0a5ec:	24020001 	li	v0,1
c3c0a5f0:	a062000c 	sb	v0,12(v1)
c3c0a5f4:	00001021 	move	v0,zero
c3c0a5f8:	8fbf0010 	lw	ra,16(sp)
c3c0a5fc:	03e00008 	jr	ra
c3c0a600:	27bd0018 	addiu	sp,sp,24

c3c0a604 <libc_sys_api_6f>:
c3c0a604:	27bdffe8 	addiu	sp,sp,-24
c3c0a608:	afbf0010 	sw	ra,16(sp)
c3c0a60c:	0cf024ae 	jal	0xc3c092b8 <libc_sys_api_22>
c3c0a610:	00000000 	nop
c3c0a614:	10400002 	beqz	v0,0xc3c0a620
c3c0a618:	00001821 	move	v1,zero
c3c0a61c:	8c430074 	lw	v1,116(v0)
c3c0a620:	8fbf0010 	lw	ra,16(sp)
c3c0a624:	00601021 	move	v0,v1
c3c0a628:	03e00008 	jr	ra
c3c0a62c:	27bd0018 	addiu	sp,sp,24

c3c0a630 <libc_sys_api_6e>:
c3c0a630:	27bdffe8 	addiu	sp,sp,-24
c3c0a634:	afb00010 	sw	s0,16(sp)
c3c0a638:	afbf0014 	sw	ra,20(sp)
c3c0a63c:	00808021 	move	s0,a0
c3c0a640:	04800007 	bltz	a0,0xc3c0a660
c3c0a644:	24030016 	li	v1,22
c3c0a648:	0cf024ae 	jal	0xc3c092b8 <libc_sys_api_22>
c3c0a64c:	00000000 	nop
c3c0a650:	10400003 	beqz	v0,0xc3c0a660
c3c0a654:	24030004 	li	v1,4
c3c0a658:	ac500074 	sw	s0,116(v0)
c3c0a65c:	00001821 	move	v1,zero
c3c0a660:	8fbf0014 	lw	ra,20(sp)
c3c0a664:	8fb00010 	lw	s0,16(sp)
c3c0a668:	00601021 	move	v0,v1
c3c0a66c:	03e00008 	jr	ra
c3c0a670:	27bd0018 	addiu	sp,sp,24

c3c0a674 <sched_yield>:
c3c0a674:	27bdffe8 	addiu	sp,sp,-24
c3c0a678:	24040104 	li	a0,260
c3c0a67c:	afbf0010 	sw	ra,16(sp)
c3c0a680:	0cf03016 	jal	0xc3c0c058 <stub_OS_Sched>
c3c0a684:	00002821 	move	a1,zero
c3c0a688:	8fbf0010 	lw	ra,16(sp)
c3c0a68c:	00001021 	move	v0,zero
c3c0a690:	03e00008 	jr	ra
c3c0a694:	27bd0018 	addiu	sp,sp,24

c3c0a698 <libc_sys_api_88>:
c3c0a698:	27bdffc0 	addiu	sp,sp,-64
c3c0a69c:	afb50034 	sw	s5,52(sp)
c3c0a6a0:	afb40030 	sw	s4,48(sp)
c3c0a6a4:	afb3002c 	sw	s3,44(sp)
c3c0a6a8:	afb00020 	sw	s0,32(sp)
c3c0a6ac:	afbf0038 	sw	ra,56(sp)
c3c0a6b0:	afb20028 	sw	s2,40(sp)
c3c0a6b4:	afb10024 	sw	s1,36(sp)
c3c0a6b8:	0080a021 	move	s4,a0
c3c0a6bc:	00a09821 	move	s3,a1
c3c0a6c0:	00e0a821 	move	s5,a3
c3c0a6c4:	00008021 	move	s0,zero
c3c0a6c8:	90c70000 	lbu	a3,0(a2)
c3c0a6cc:	7c072420 	seb	a0,a3
c3c0a6d0:	38880025 	xori	t0,a0,0x25
c3c0a6d4:	0008182b 	sltu	v1,zero,t0
c3c0a6d8:	0004282b 	sltu	a1,zero,a0
c3c0a6dc:	00a31024 	and	v0,a1,v1
c3c0a6e0:	10400010 	beqz	v0,0xc3c0a724
c3c0a6e4:	00000000 	nop
c3c0a6e8:	2668ffff 	addiu	t0,s3,-1
c3c0a6ec:	02142821 	addu	a1,s0,s4
c3c0a6f0:	0208202b 	sltu	a0,s0,t0
c3c0a6f4:	1080002a 	beqz	a0,0xc3c0a7a0
c3c0a6f8:	24c60001 	addiu	a2,a2,1
c3c0a6fc:	a0a70000 	sb	a3,0(a1)
c3c0a700:	90c70000 	lbu	a3,0(a2)
c3c0a704:	26100001 	addiu	s0,s0,1
c3c0a708:	7c072420 	seb	a0,a3
c3c0a70c:	388c0025 	xori	t4,a0,0x25
c3c0a710:	000c582b 	sltu	t3,zero,t4
c3c0a714:	0004502b 	sltu	t2,zero,a0
c3c0a718:	014b4824 	and	t1,t2,t3
c3c0a71c:	1520fff4 	bnez	t1,0xc3c0a6f0
c3c0a720:	24a50001 	addiu	a1,a1,1
c3c0a724:	10800211 	beqz	a0,0xc3c0af6c
c3c0a728:	24d10001 	addiu	s1,a2,1
c3c0a72c:	80c70001 	lb	a3,1(a2)
c3c0a730:	24e3ffdb 	addiu	v1,a3,-37
c3c0a734:	2c660055 	sltiu	a2,v1,85
c3c0a738:	10c00013 	beqz	a2,0xc3c0a788
c3c0a73c:	3c18c3c1 	lui	t8,0xc3c1
c3c0a740:	00037880 	sll	t7,v1,0x2
c3c0a744:	2712cc4c 	addiu	s2,t8,-13236
c3c0a748:	01f27021 	addu	t6,t7,s2
c3c0a74c:	8dcd0000 	lw	t5,0(t6)
c3c0a750:	01a00008 	jr	t5
c3c0a754:	00000000 	nop
c3c0a758:	2664fffc 	addiu	a0,s3,-4
c3c0a75c:	0204302b 	sltu	a2,s0,a0
c3c0a760:	10c0000f 	beqz	a2,0xc3c0a7a0
c3c0a764:	3c1fc3c1 	lui	ra,0xc3c1
c3c0a768:	8eb90014 	lw	t9,20(s5)
c3c0a76c:	2727076c 	addiu	a3,t9,1900
c3c0a770:	02902021 	addu	a0,s4,s0
c3c0a774:	27e6d9e8 	addiu	a2,ra,-9752
c3c0a778:	0cf02be5 	jal	0xc3c0af94
c3c0a77c:	02702823 	subu	a1,s3,s0
c3c0a780:	82270000 	lb	a3,0(s1)
c3c0a784:	26100004 	addiu	s0,s0,4
c3c0a788:	10e001f8 	beqz	a3,0xc3c0af6c
c3c0a78c:	26260001 	addiu	a2,s1,1
c3c0a790:	1000ffce 	b	0xc3c0a6cc
c3c0a794:	90c70000 	lbu	a3,0(a2)
c3c0a798:	0cf02be1 	jal	0xc3c0af84
c3c0a79c:	00000000 	nop
c3c0a7a0:	00001021 	move	v0,zero
c3c0a7a4:	8fbf0038 	lw	ra,56(sp)
c3c0a7a8:	8fb50034 	lw	s5,52(sp)
c3c0a7ac:	8fb40030 	lw	s4,48(sp)
c3c0a7b0:	8fb3002c 	lw	s3,44(sp)
c3c0a7b4:	8fb20028 	lw	s2,40(sp)
c3c0a7b8:	8fb10024 	lw	s1,36(sp)
c3c0a7bc:	8fb00020 	lw	s0,32(sp)
c3c0a7c0:	03e00008 	jr	ra
c3c0a7c4:	27bd0040 	addiu	sp,sp,64
c3c0a7c8:	2666fffe 	addiu	a2,s3,-2
c3c0a7cc:	0206c02b 	sltu	t8,s0,a2
c3c0a7d0:	1300fff3 	beqz	t8,0xc3c0a7a0
c3c0a7d4:	3c0f51eb 	lui	t7,0x51eb
c3c0a7d8:	8ea50014 	lw	a1,20(s5)
c3c0a7dc:	35eb851f 	ori	t3,t7,0x851f
c3c0a7e0:	00ab0018 	mult	a1,t3
c3c0a7e4:	00056fc3 	sra	t5,a1,0x1f
c3c0a7e8:	00007010 	mfhi	t6
c3c0a7ec:	241f0064 	li	ra,100
c3c0a7f0:	000e9143 	sra	s2,t6,0x5
c3c0a7f4:	024d4023 	subu	t0,s2,t5
c3c0a7f8:	711f6002 	mul	t4,t0,ra
c3c0a7fc:	3c18c3c1 	lui	t8,0xc3c1
c3c0a800:	00ac1823 	subu	v1,a1,t4
c3c0a804:	24790064 	addiu	t9,v1,100
c3c0a808:	032b0018 	mult	t9,t3
c3c0a80c:	001917c3 	sra	v0,t9,0x1f
c3c0a810:	00004810 	mfhi	t1
c3c0a814:	2706d9fc 	addiu	a2,t8,-9732
c3c0a818:	00095143 	sra	t2,t1,0x5
c3c0a81c:	01423823 	subu	a3,t2,v0
c3c0a820:	70ff2002 	mul	a0,a3,ra
c3c0a824:	03243823 	subu	a3,t9,a0
c3c0a828:	02902021 	addu	a0,s4,s0
c3c0a82c:	02702823 	subu	a1,s3,s0
c3c0a830:	0cf02be5 	jal	0xc3c0af94
c3c0a834:	00000000 	nop
c3c0a838:	82270000 	lb	a3,0(s1)
c3c0a83c:	1000ffd2 	b	0xc3c0a788
c3c0a840:	26100002 	addiu	s0,s0,2
c3c0a844:	266bfff1 	addiu	t3,s3,-15
c3c0a848:	020b482b 	sltu	t1,s0,t3
c3c0a84c:	1120ffd4 	beqz	t1,0xc3c0a7a0
c3c0a850:	3c03c3c1 	lui	v1,0xc3c1
c3c0a854:	2466cc30 	addiu	a2,v1,-13264
c3c0a858:	00002821 	move	a1,zero
c3c0a85c:	02142021 	addu	a0,s0,s4
c3c0a860:	8eb80018 	lw	t8,24(s5)
c3c0a864:	26100001 	addiu	s0,s0,1
c3c0a868:	00187880 	sll	t7,t8,0x2
c3c0a86c:	01e67021 	addu	t6,t7,a2
c3c0a870:	8dcd0000 	lw	t5,0(t6)
c3c0a874:	01a59021 	addu	s2,t5,a1
c3c0a878:	92480000 	lbu	t0,0(s2)
c3c0a87c:	24a50001 	addiu	a1,a1,1
c3c0a880:	28ac0003 	slti	t4,a1,3
c3c0a884:	a0880000 	sb	t0,0(a0)
c3c0a888:	1580fff5 	bnez	t4,0xc3c0a860
c3c0a88c:	24840001 	addiu	a0,a0,1
c3c0a890:	02903021 	addu	a2,s4,s0
c3c0a894:	26120001 	addiu	s2,s0,1
c3c0a898:	24040020 	li	a0,32
c3c0a89c:	3c10c3c1 	lui	s0,0xc3c1
c3c0a8a0:	a0c40000 	sb	a0,0(a2)
c3c0a8a4:	02542821 	addu	a1,s2,s4
c3c0a8a8:	2604cbe4 	addiu	a0,s0,-13340
c3c0a8ac:	00003021 	move	a2,zero
c3c0a8b0:	8eab0010 	lw	t3,16(s5)
c3c0a8b4:	26520001 	addiu	s2,s2,1
c3c0a8b8:	000b4880 	sll	t1,t3,0x2
c3c0a8bc:	01245021 	addu	t2,t1,a0
c3c0a8c0:	8d420000 	lw	v0,0(t2)
c3c0a8c4:	00463821 	addu	a3,v0,a2
c3c0a8c8:	90ff0000 	lbu	ra,0(a3)
c3c0a8cc:	24c60001 	addiu	a2,a2,1
c3c0a8d0:	28d90003 	slti	t9,a2,3
c3c0a8d4:	a0bf0000 	sb	ra,0(a1)
c3c0a8d8:	1720fff5 	bnez	t9,0xc3c0a8b0
c3c0a8dc:	24a50001 	addiu	a1,a1,1
c3c0a8e0:	8eac0014 	lw	t4,20(s5)
c3c0a8e4:	8ea7000c 	lw	a3,12(s5)
c3c0a8e8:	3c05c3c1 	lui	a1,0xc3c1
c3c0a8ec:	2583076c 	addiu	v1,t4,1900
c3c0a8f0:	24a6d9a8 	addiu	a2,a1,-9816
c3c0a8f4:	02922021 	addu	a0,s4,s2
c3c0a8f8:	02722823 	subu	a1,s3,s2
c3c0a8fc:	0cf02be5 	jal	0xc3c0af94
c3c0a900:	afa30010 	sw	v1,16(sp)
c3c0a904:	82270000 	lb	a3,0(s1)
c3c0a908:	1000ff9f 	b	0xc3c0a788
c3c0a90c:	26500008 	addiu	s0,s2,8
c3c0a910:	2663ffff 	addiu	v1,s3,-1
c3c0a914:	0203582b 	sltu	t3,s0,v1
c3c0a918:	1160ffa1 	beqz	t3,0xc3c0a7a0
c3c0a91c:	3c0cc3c1 	lui	t4,0xc3c1
c3c0a920:	8ea70018 	lw	a3,24(s5)
c3c0a924:	02902021 	addu	a0,s4,s0
c3c0a928:	02702823 	subu	a1,s3,s0
c3c0a92c:	0cf02be5 	jal	0xc3c0af94
c3c0a930:	2586d9b4 	addiu	a2,t4,-9804
c3c0a934:	82270000 	lb	a3,0(s1)
c3c0a938:	1000ff93 	b	0xc3c0a788
c3c0a93c:	26100001 	addiu	s0,s0,1
c3c0a940:	2667fffe 	addiu	a3,s3,-2
c3c0a944:	0207f82b 	sltu	ra,s0,a3
c3c0a948:	13e0ff96 	beqz	ra,0xc3c0a7a4
c3c0a94c:	00001021 	move	v0,zero
c3c0a950:	8eaa0008 	lw	t2,8(s5)
c3c0a954:	2942000c 	slti	v0,t2,12
c3c0a958:	1040017b 	beqz	v0,0xc3c0af48
c3c0a95c:	26040001 	addiu	a0,s0,1
c3c0a960:	02904821 	addu	t1,s4,s0
c3c0a964:	02846021 	addu	t4,s4,a0
c3c0a968:	24100041 	li	s0,65
c3c0a96c:	2406004d 	li	a2,77
c3c0a970:	a1300000 	sb	s0,0(t1)
c3c0a974:	a1860000 	sb	a2,0(t4)
c3c0a978:	82270000 	lb	a3,0(s1)
c3c0a97c:	1000ff82 	b	0xc3c0a788
c3c0a980:	24900001 	addiu	s0,a0,1
c3c0a984:	266efffe 	addiu	t6,s3,-2
c3c0a988:	020e682b 	sltu	t5,s0,t6
c3c0a98c:	11a0ff84 	beqz	t5,0xc3c0a7a0
c3c0a990:	3c05c3c1 	lui	a1,0xc3c1
c3c0a994:	8eaf0010 	lw	t7,16(s5)
c3c0a998:	24a6d9bc 	addiu	a2,a1,-9796
c3c0a99c:	25e70001 	addiu	a3,t7,1
c3c0a9a0:	02902021 	addu	a0,s4,s0
c3c0a9a4:	1000ffa2 	b	0xc3c0a830
c3c0a9a8:	02702823 	subu	a1,s3,s0
c3c0a9ac:	266afffe 	addiu	t2,s3,-2
c3c0a9b0:	020a102b 	sltu	v0,s0,t2
c3c0a9b4:	5040ff7b 	beqzl	v0,0xc3c0a7a4
c3c0a9b8:	00001021 	move	v0,zero
c3c0a9bc:	8ea80008 	lw	t0,8(s5)
c3c0a9c0:	3904000c 	xori	a0,t0,0xc
c3c0a9c4:	2c830001 	sltiu	v1,a0,1
c3c0a9c8:	2d0b0001 	sltiu	t3,t0,1
c3c0a9cc:	01634825 	or	t1,t3,v1
c3c0a9d0:	15200155 	bnez	t1,0xc3c0af28
c3c0a9d4:	02906821 	addu	t5,s4,s0
c3c0a9d8:	3c05c3c1 	lui	a1,0xc3c1
c3c0a9dc:	240f0049 	li	t7,73
c3c0a9e0:	24a6d9bc 	addiu	a2,a1,-9796
c3c0a9e4:	02902021 	addu	a0,s4,s0
c3c0a9e8:	10ef0003 	beq	a3,t7,0xc3c0a9f8
c3c0a9ec:	02702823 	subu	a1,s3,s0
c3c0a9f0:	3c18c3c1 	lui	t8,0xc3c1
c3c0a9f4:	2706d9c4 	addiu	a2,t8,-9788
c3c0a9f8:	3c0c2aaa 	lui	t4,0x2aaa
c3c0a9fc:	3583aaab 	ori	v1,t4,0xaaab
c3c0aa00:	01030018 	mult	t0,v1
c3c0aa04:	00084fc3 	sra	t1,t0,0x1f
c3c0aa08:	00005810 	mfhi	t3
c3c0aa0c:	000b5043 	sra	t2,t3,0x1
c3c0aa10:	01491023 	subu	v0,t2,t1
c3c0aa14:	00023840 	sll	a3,v0,0x1
c3c0aa18:	00e2f821 	addu	ra,a3,v0
c3c0aa1c:	001fc880 	sll	t9,ra,0x2
c3c0aa20:	0cf02be5 	jal	0xc3c0af94
c3c0aa24:	01193823 	subu	a3,t0,t9
c3c0aa28:	1000ff84 	b	0xc3c0a83c
c3c0aa2c:	82270000 	lb	a3,0(s1)
c3c0aa30:	2679fffe 	addiu	t9,s3,-2
c3c0aa34:	0219c02b 	sltu	t8,s0,t9
c3c0aa38:	1300ff59 	beqz	t8,0xc3c0a7a0
c3c0aa3c:	3c08c3c1 	lui	t0,0xc3c1
c3c0aa40:	241f006b 	li	ra,107
c3c0aa44:	2506d9c4 	addiu	a2,t0,-9788
c3c0aa48:	02902021 	addu	a0,s4,s0
c3c0aa4c:	10ff0003 	beq	a3,ra,0xc3c0aa5c
c3c0aa50:	02702823 	subu	a1,s3,s0
c3c0aa54:	3c07c3c1 	lui	a3,0xc3c1
c3c0aa58:	24e6d9fc 	addiu	a2,a3,-9732
c3c0aa5c:	0cf02be5 	jal	0xc3c0af94
c3c0aa60:	8ea70008 	lw	a3,8(s5)
c3c0aa64:	1000ff75 	b	0xc3c0a83c
c3c0aa68:	82270000 	lb	a3,0(s1)
c3c0aa6c:	2668fffd 	addiu	t0,s3,-3
c3c0aa70:	0208302b 	sltu	a2,s0,t0
c3c0aa74:	10c0ff4a 	beqz	a2,0xc3c0a7a0
c3c0aa78:	3c12c3c1 	lui	s2,0xc3c1
c3c0aa7c:	8ea4001c 	lw	a0,28(s5)
c3c0aa80:	24870001 	addiu	a3,a0,1
c3c0aa84:	02702823 	subu	a1,s3,s0
c3c0aa88:	02902021 	addu	a0,s4,s0
c3c0aa8c:	0cf02be5 	jal	0xc3c0af94
c3c0aa90:	2646d9c8 	addiu	a2,s2,-9784
c3c0aa94:	82270000 	lb	a3,0(s1)
c3c0aa98:	1000ff3b 	b	0xc3c0a788
c3c0aa9c:	26100003 	addiu	s0,s0,3
c3c0aaa0:	00003021 	move	a2,zero
c3c0aaa4:	2667ffff 	addiu	a3,s3,-1
c3c0aaa8:	02142821 	addu	a1,s0,s4
c3c0aaac:	0207402b 	sltu	t0,s0,a3
c3c0aab0:	1100ff3b 	beqz	t0,0xc3c0a7a0
c3c0aab4:	3c1fc3c1 	lui	ra,0xc3c1
c3c0aab8:	8ea20010 	lw	v0,16(s5)
c3c0aabc:	0002c080 	sll	t8,v0,0x2
c3c0aac0:	27f9cbe4 	addiu	t9,ra,-13340
c3c0aac4:	03199021 	addu	s2,t8,t9
c3c0aac8:	8e4f0000 	lw	t7,0(s2)
c3c0aacc:	26100001 	addiu	s0,s0,1
c3c0aad0:	01e67021 	addu	t6,t7,a2
c3c0aad4:	91cd0000 	lbu	t5,0(t6)
c3c0aad8:	24c60001 	addiu	a2,a2,1
c3c0aadc:	28c40003 	slti	a0,a2,3
c3c0aae0:	a0ad0000 	sb	t5,0(a1)
c3c0aae4:	1480fff1 	bnez	a0,0xc3c0aaac
c3c0aae8:	24a50001 	addiu	a1,a1,1
c3c0aaec:	1000ff26 	b	0xc3c0a788
c3c0aaf0:	82270000 	lb	a3,0(s1)
c3c0aaf4:	2666fffe 	addiu	a2,s3,-2
c3c0aaf8:	0206282b 	sltu	a1,s0,a2
c3c0aafc:	10a0ff28 	beqz	a1,0xc3c0a7a0
c3c0ab00:	3c0fc3c1 	lui	t7,0xc3c1
c3c0ab04:	8ea7000c 	lw	a3,12(s5)
c3c0ab08:	25e6d9c4 	addiu	a2,t7,-9788
c3c0ab0c:	02902021 	addu	a0,s4,s0
c3c0ab10:	1000ff47 	b	0xc3c0a830
c3c0ab14:	02702823 	subu	a1,s3,s0
c3c0ab18:	266dfffe 	addiu	t5,s3,-2
c3c0ab1c:	020d902b 	sltu	s2,s0,t5
c3c0ab20:	1240ff1f 	beqz	s2,0xc3c0a7a0
c3c0ab24:	3c0ec3c1 	lui	t6,0xc3c1
c3c0ab28:	8ea7000c 	lw	a3,12(s5)
c3c0ab2c:	25c6d9bc 	addiu	a2,t6,-9796
c3c0ab30:	02902021 	addu	a0,s4,s0
c3c0ab34:	1000ff3e 	b	0xc3c0a830
c3c0ab38:	02702823 	subu	a1,s3,s0
c3c0ab3c:	2668ffe8 	addiu	t0,s3,-24
c3c0ab40:	0208382b 	sltu	a3,s0,t0
c3c0ab44:	10e0ff16 	beqz	a3,0xc3c0a7a0
c3c0ab48:	3c02c3c1 	lui	v0,0xc3c1
c3c0ab4c:	2444cc30 	addiu	a0,v0,-13264
c3c0ab50:	00003021 	move	a2,zero
c3c0ab54:	02142821 	addu	a1,s0,s4
c3c0ab58:	8eae0018 	lw	t6,24(s5)
c3c0ab5c:	26100001 	addiu	s0,s0,1
c3c0ab60:	000e6880 	sll	t5,t6,0x2
c3c0ab64:	01a46021 	addu	t4,t5,a0
c3c0ab68:	8d8b0000 	lw	t3,0(t4)
c3c0ab6c:	01665021 	addu	t2,t3,a2
c3c0ab70:	91430000 	lbu	v1,0(t2)
c3c0ab74:	24c60001 	addiu	a2,a2,1
c3c0ab78:	28c90003 	slti	t1,a2,3
c3c0ab7c:	a0a30000 	sb	v1,0(a1)
c3c0ab80:	1520fff5 	bnez	t1,0xc3c0ab58
c3c0ab84:	24a50001 	addiu	a1,a1,1
c3c0ab88:	02902821 	addu	a1,s4,s0
c3c0ab8c:	26120001 	addiu	s2,s0,1
c3c0ab90:	24060020 	li	a2,32
c3c0ab94:	3c10c3c1 	lui	s0,0xc3c1
c3c0ab98:	a0a60000 	sb	a2,0(a1)
c3c0ab9c:	2604cbe4 	addiu	a0,s0,-13340
c3c0aba0:	00003021 	move	a2,zero
c3c0aba4:	02542821 	addu	a1,s2,s4
c3c0aba8:	8ea20010 	lw	v0,16(s5)
c3c0abac:	26520001 	addiu	s2,s2,1
c3c0abb0:	00024080 	sll	t0,v0,0x2
c3c0abb4:	01043821 	addu	a3,t0,a0
c3c0abb8:	8cff0000 	lw	ra,0(a3)
c3c0abbc:	03e6c821 	addu	t9,ra,a2
c3c0abc0:	93380000 	lbu	t8,0(t9)
c3c0abc4:	24c60001 	addiu	a2,a2,1
c3c0abc8:	28cf0003 	slti	t7,a2,3
c3c0abcc:	a0b80000 	sb	t8,0(a1)
c3c0abd0:	15e0fff5 	bnez	t7,0xc3c0aba8
c3c0abd4:	24a50001 	addiu	a1,a1,1
c3c0abd8:	8eac0014 	lw	t4,20(s5)
c3c0abdc:	8ea7000c 	lw	a3,12(s5)
c3c0abe0:	8ea30008 	lw	v1,8(s5)
c3c0abe4:	8eab0004 	lw	t3,4(s5)
c3c0abe8:	8ea90000 	lw	t1,0(s5)
c3c0abec:	3c04c3c1 	lui	a0,0xc3c1
c3c0abf0:	258a076c 	addiu	t2,t4,1900
c3c0abf4:	2486d9d0 	addiu	a2,a0,-9776
c3c0abf8:	02722823 	subu	a1,s3,s2
c3c0abfc:	02922021 	addu	a0,s4,s2
c3c0ac00:	afa30010 	sw	v1,16(sp)
c3c0ac04:	afab0014 	sw	t3,20(sp)
c3c0ac08:	afa90018 	sw	t1,24(sp)
c3c0ac0c:	0cf02be5 	jal	0xc3c0af94
c3c0ac10:	afaa001c 	sw	t2,28(sp)
c3c0ac14:	82270000 	lb	a3,0(s1)
c3c0ac18:	1000fedb 	b	0xc3c0a788
c3c0ac1c:	26500011 	addiu	s0,s2,17
c3c0ac20:	00003021 	move	a2,zero
c3c0ac24:	2667ffff 	addiu	a3,s3,-1
c3c0ac28:	02142821 	addu	a1,s0,s4
c3c0ac2c:	0207c82b 	sltu	t9,s0,a3
c3c0ac30:	1320fedb 	beqz	t9,0xc3c0a7a0
c3c0ac34:	3c0bc3c1 	lui	t3,0xc3c1
c3c0ac38:	8eac0018 	lw	t4,24(s5)
c3c0ac3c:	000c5080 	sll	t2,t4,0x2
c3c0ac40:	2564cc30 	addiu	a0,t3,-13264
c3c0ac44:	01444821 	addu	t1,t2,a0
c3c0ac48:	8d280000 	lw	t0,0(t1)
c3c0ac4c:	26100001 	addiu	s0,s0,1
c3c0ac50:	01061021 	addu	v0,t0,a2
c3c0ac54:	90430000 	lbu	v1,0(v0)
c3c0ac58:	24c60001 	addiu	a2,a2,1
c3c0ac5c:	28df0003 	slti	ra,a2,3
c3c0ac60:	a0a30000 	sb	v1,0(a1)
c3c0ac64:	17e0fff1 	bnez	ra,0xc3c0ac2c
c3c0ac68:	24a50001 	addiu	a1,a1,1
c3c0ac6c:	1000fec6 	b	0xc3c0a788
c3c0ac70:	82270000 	lb	a3,0(s1)
c3c0ac74:	8eaa0020 	lw	t2,32(s5)
c3c0ac78:	0540fec3 	bltz	t2,0xc3c0a788
c3c0ac7c:	00000000 	nop
c3c0ac80:	0cf02bdf 	jal	0xc3c0af7c
c3c0ac84:	00000000 	nop
c3c0ac88:	8eab0020 	lw	t3,32(s5)
c3c0ac8c:	3c09c3c1 	lui	t1,0xc3c1
c3c0ac90:	000b1080 	sll	v0,t3,0x2
c3c0ac94:	2532e044 	addiu	s2,t1,-8124
c3c0ac98:	00523821 	addu	a3,v0,s2
c3c0ac9c:	0cf02f13 	jal	0xc3c0bc4c
c3c0aca0:	8ce40000 	lw	a0,0(a3)
c3c0aca4:	00403821 	move	a3,v0
c3c0aca8:	18400011 	blez	v0,0xc3c0acf0
c3c0acac:	00002821 	move	a1,zero
c3c0acb0:	2666ffff 	addiu	a2,s3,-1
c3c0acb4:	02142021 	addu	a0,s0,s4
c3c0acb8:	0206182b 	sltu	v1,s0,a2
c3c0acbc:	1060feb6 	beqz	v1,0xc3c0a798
c3c0acc0:	26100001 	addiu	s0,s0,1
c3c0acc4:	8eb90020 	lw	t9,32(s5)
c3c0acc8:	0019c080 	sll	t8,t9,0x2
c3c0accc:	03127821 	addu	t7,t8,s2
c3c0acd0:	8dee0000 	lw	t6,0(t7)
c3c0acd4:	01c56821 	addu	t5,t6,a1
c3c0acd8:	91a80000 	lbu	t0,0(t5)
c3c0acdc:	24a50001 	addiu	a1,a1,1
c3c0ace0:	00a7602a 	slt	t4,a1,a3
c3c0ace4:	a0880000 	sb	t0,0(a0)
c3c0ace8:	1580fff3 	bnez	t4,0xc3c0acb8
c3c0acec:	24840001 	addiu	a0,a0,1
c3c0acf0:	0cf02be1 	jal	0xc3c0af84
c3c0acf4:	00000000 	nop
c3c0acf8:	1000fea3 	b	0xc3c0a788
c3c0acfc:	82270000 	lb	a3,0(s1)
c3c0ad00:	2672fff8 	addiu	s2,s3,-8
c3c0ad04:	0212402b 	sltu	t0,s0,s2
c3c0ad08:	1100fea5 	beqz	t0,0xc3c0a7a0
c3c0ad0c:	3c0fc3c1 	lui	t7,0xc3c1
c3c0ad10:	8ea70008 	lw	a3,8(s5)
c3c0ad14:	8eae0004 	lw	t6,4(s5)
c3c0ad18:	8ead0000 	lw	t5,0(s5)
c3c0ad1c:	02902021 	addu	a0,s4,s0
c3c0ad20:	02702823 	subu	a1,s3,s0
c3c0ad24:	25e6d9f0 	addiu	a2,t7,-9744
c3c0ad28:	afae0010 	sw	t6,16(sp)
c3c0ad2c:	0cf02be5 	jal	0xc3c0af94
c3c0ad30:	afad0014 	sw	t5,20(sp)
c3c0ad34:	82270000 	lb	a3,0(s1)
c3c0ad38:	1000fe93 	b	0xc3c0a788
c3c0ad3c:	26100008 	addiu	s0,s0,8
c3c0ad40:	2668fffe 	addiu	t0,s3,-2
c3c0ad44:	0208302b 	sltu	a2,s0,t0
c3c0ad48:	10c0fe95 	beqz	a2,0xc3c0a7a0
c3c0ad4c:	24070006 	li	a3,6
c3c0ad50:	8eaa0018 	lw	t2,24(s5)
c3c0ad54:	8ebf001c 	lw	ra,28(s5)
c3c0ad58:	2542ffff 	addiu	v0,t2,-1
c3c0ad5c:	004a380b 	movn	a3,v0,t2
c3c0ad60:	03e7c823 	subu	t9,ra,a3
c3c0ad64:	3c189249 	lui	t8,0x9249
c3c0ad68:	272f0007 	addiu	t7,t9,7
c3c0ad6c:	37052493 	ori	a1,t8,0x2493
c3c0ad70:	01e50018 	mult	t7,a1
c3c0ad74:	000f97c3 	sra	s2,t7,0x1f
c3c0ad78:	00007010 	mfhi	t6
c3c0ad7c:	3c18c3c1 	lui	t8,0xc3c1
c3c0ad80:	01cf6821 	addu	t5,t6,t7
c3c0ad84:	000d2083 	sra	a0,t5,0x2
c3c0ad88:	00923823 	subu	a3,a0,s2
c3c0ad8c:	1000fea6 	b	0xc3c0a828
c3c0ad90:	2706d9fc 	addiu	a2,t8,-9732
c3c0ad94:	266dfffe 	addiu	t5,s3,-2
c3c0ad98:	020d902b 	sltu	s2,s0,t5
c3c0ad9c:	1240fe80 	beqz	s2,0xc3c0a7a0
c3c0ada0:	3c079249 	lui	a3,0x9249
c3c0ada4:	8eaa001c 	lw	t2,28(s5)
c3c0ada8:	8ea90018 	lw	t1,24(s5)
c3c0adac:	01491023 	subu	v0,t2,t1
c3c0adb0:	24590007 	addiu	t9,v0,7
c3c0adb4:	34ff2493 	ori	ra,a3,0x2493
c3c0adb8:	033f0018 	mult	t9,ra
c3c0adbc:	00197fc3 	sra	t7,t9,0x1f
c3c0adc0:	0000c010 	mfhi	t8
c3c0adc4:	03192821 	addu	a1,t8,t9
c3c0adc8:	00057083 	sra	t6,a1,0x2
c3c0adcc:	3c18c3c1 	lui	t8,0xc3c1
c3c0add0:	01cf3823 	subu	a3,t6,t7
c3c0add4:	1000fe94 	b	0xc3c0a828
c3c0add8:	2706d9fc 	addiu	a2,t8,-9732
c3c0addc:	2664fffe 	addiu	a0,s3,-2
c3c0ade0:	0204402b 	sltu	t0,s0,a0
c3c0ade4:	1100fe6e 	beqz	t0,0xc3c0a7a0
c3c0ade8:	3c18c3c1 	lui	t8,0xc3c1
c3c0adec:	8ea70000 	lw	a3,0(s5)
c3c0adf0:	1000fe8d 	b	0xc3c0a828
c3c0adf4:	2706d9fc 	addiu	a2,t8,-9732
c3c0adf8:	2679fffe 	addiu	t9,s3,-2
c3c0adfc:	0219c02b 	sltu	t8,s0,t9
c3c0ae00:	1300fe67 	beqz	t8,0xc3c0a7a0
c3c0ae04:	3c18c3c1 	lui	t8,0xc3c1
c3c0ae08:	8ea70004 	lw	a3,4(s5)
c3c0ae0c:	1000fe86 	b	0xc3c0a828
c3c0ae10:	2706d9fc 	addiu	a2,t8,-9732
c3c0ae14:	8ea90010 	lw	t1,16(s5)
c3c0ae18:	3c03c3c1 	lui	v1,0xc3c1
c3c0ae1c:	00092080 	sll	a0,t1,0x2
c3c0ae20:	2468cbb4 	addiu	t0,v1,-13388
c3c0ae24:	00883021 	addu	a2,a0,t0
c3c0ae28:	8cc50000 	lw	a1,0(a2)
c3c0ae2c:	18a0fe56 	blez	a1,0xc3c0a788
c3c0ae30:	00003021 	move	a2,zero
c3c0ae34:	2667ffff 	addiu	a3,s3,-1
c3c0ae38:	02142821 	addu	a1,s0,s4
c3c0ae3c:	0207502b 	sltu	t2,s0,a3
c3c0ae40:	1140fe57 	beqz	t2,0xc3c0a7a0
c3c0ae44:	3c1fc3c1 	lui	ra,0xc3c1
c3c0ae48:	27f9cbe4 	addiu	t9,ra,-13340
c3c0ae4c:	0099c021 	addu	t8,a0,t9
c3c0ae50:	8f120000 	lw	s2,0(t8)
c3c0ae54:	26100001 	addiu	s0,s0,1
c3c0ae58:	02467821 	addu	t7,s2,a2
c3c0ae5c:	91ee0000 	lbu	t6,0(t7)
c3c0ae60:	24c60001 	addiu	a2,a2,1
c3c0ae64:	a0ae0000 	sb	t6,0(a1)
c3c0ae68:	8ea40010 	lw	a0,16(s5)
c3c0ae6c:	00042080 	sll	a0,a0,0x2
c3c0ae70:	00886821 	addu	t5,a0,t0
c3c0ae74:	8dac0000 	lw	t4,0(t5)
c3c0ae78:	00cc582a 	slt	t3,a2,t4
c3c0ae7c:	1560ffef 	bnez	t3,0xc3c0ae3c
c3c0ae80:	24a50001 	addiu	a1,a1,1
c3c0ae84:	1000fe40 	b	0xc3c0a788
c3c0ae88:	82270000 	lb	a3,0(s1)
c3c0ae8c:	8eae0018 	lw	t6,24(s5)
c3c0ae90:	3c0dc3c1 	lui	t5,0xc3c1
c3c0ae94:	000e2080 	sll	a0,t6,0x2
c3c0ae98:	25a8cc14 	addiu	t0,t5,-13292
c3c0ae9c:	00883021 	addu	a2,a0,t0
c3c0aea0:	8cc50000 	lw	a1,0(a2)
c3c0aea4:	18a0fe38 	blez	a1,0xc3c0a788
c3c0aea8:	00003021 	move	a2,zero
c3c0aeac:	2667ffff 	addiu	a3,s3,-1
c3c0aeb0:	02142821 	addu	a1,s0,s4
c3c0aeb4:	0207782b 	sltu	t7,s0,a3
c3c0aeb8:	11e0fe39 	beqz	t7,0xc3c0a7a0
c3c0aebc:	3c0cc3c1 	lui	t4,0xc3c1
c3c0aec0:	258bcc30 	addiu	t3,t4,-13264
c3c0aec4:	008b5021 	addu	t2,a0,t3
c3c0aec8:	8d490000 	lw	t1,0(t2)
c3c0aecc:	26100001 	addiu	s0,s0,1
c3c0aed0:	01261821 	addu	v1,t1,a2
c3c0aed4:	90620000 	lbu	v0,0(v1)
c3c0aed8:	24c60001 	addiu	a2,a2,1
c3c0aedc:	a0a20000 	sb	v0,0(a1)
c3c0aee0:	8ebf0018 	lw	ra,24(s5)
c3c0aee4:	001f2080 	sll	a0,ra,0x2
c3c0aee8:	0088c821 	addu	t9,a0,t0
c3c0aeec:	8f380000 	lw	t8,0(t9)
c3c0aef0:	00d8902a 	slt	s2,a2,t8
c3c0aef4:	1640ffef 	bnez	s2,0xc3c0aeb4
c3c0aef8:	24a50001 	addiu	a1,a1,1
c3c0aefc:	1000fe22 	b	0xc3c0a788
c3c0af00:	82270000 	lb	a3,0(s1)
c3c0af04:	2672ffff 	addiu	s2,s3,-1
c3c0af08:	0212282b 	sltu	a1,s0,s2
c3c0af0c:	10a0fe24 	beqz	a1,0xc3c0a7a0
c3c0af10:	02903021 	addu	a2,s4,s0
c3c0af14:	24040025 	li	a0,37
c3c0af18:	a0c40000 	sb	a0,0(a2)
c3c0af1c:	82270000 	lb	a3,0(s1)
c3c0af20:	1000fe19 	b	0xc3c0a788
c3c0af24:	26100001 	addiu	s0,s0,1
c3c0af28:	02146021 	addu	t4,s0,s4
c3c0af2c:	240e0031 	li	t6,49
c3c0af30:	24120032 	li	s2,50
c3c0af34:	a1ae0000 	sb	t6,0(t5)
c3c0af38:	a1920001 	sb	s2,1(t4)
c3c0af3c:	82270000 	lb	a3,0(s1)
c3c0af40:	1000fe11 	b	0xc3c0a788
c3c0af44:	26100002 	addiu	s0,s0,2
c3c0af48:	02905821 	addu	t3,s4,s0
c3c0af4c:	24030050 	li	v1,80
c3c0af50:	02846021 	addu	t4,s4,a0
c3c0af54:	2406004d 	li	a2,77
c3c0af58:	a1630000 	sb	v1,0(t3)
c3c0af5c:	a1860000 	sb	a2,0(t4)
c3c0af60:	82270000 	lb	a3,0(s1)
c3c0af64:	1000fe08 	b	0xc3c0a788
c3c0af68:	24900001 	addiu	s0,a0,1
c3c0af6c:	02908821 	addu	s1,s4,s0
c3c0af70:	02001021 	move	v0,s0
c3c0af74:	1000fe0b 	b	0xc3c0a7a4
c3c0af78:	a2200000 	sb	zero,0(s1)
c3c0af7c:	08f03028 	j	0xc3c0c0a0 <stub_OSSchedLock>
c3c0af80:	00000000 	nop
c3c0af84:	08f0303d 	j	0xc3c0c0f4 <stub_OSSchedUnlock>
c3c0af88:	00000000 	nop
c3c0af8c:	03e00008 	jr	ra
c3c0af90:	00000000 	nop
c3c0af94:	27bdffe8 	addiu	sp,sp,-24
c3c0af98:	afa70024 	sw	a3,36(sp)
c3c0af9c:	27a70024 	addiu	a3,sp,36
c3c0afa0:	afbf0010 	sw	ra,16(sp)
c3c0afa4:	0cf02bee 	jal	0xc3c0afb8
c3c0afa8:	afa60020 	sw	a2,32(sp)
c3c0afac:	8fbf0010 	lw	ra,16(sp)
c3c0afb0:	03e00008 	jr	ra
c3c0afb4:	27bd0018 	addiu	sp,sp,24
c3c0afb8:	27bdfee0 	addiu	sp,sp,-288
c3c0afbc:	afb10114 	sw	s1,276(sp)
c3c0afc0:	00a08821 	move	s1,a1
c3c0afc4:	afb00110 	sw	s0,272(sp)
c3c0afc8:	00918021 	addu	s0,a0,s1
c3c0afcc:	00c01821 	move	v1,a2
c3c0afd0:	00c02821 	move	a1,a2
c3c0afd4:	afbf0118 	sw	ra,280(sp)
c3c0afd8:	00e03021 	move	a2,a3
c3c0afdc:	1220000e 	beqz	s1,0xc3c0b018
c3c0afe0:	2602ffff 	addiu	v0,s0,-1
c3c0afe4:	10820013 	beq	a0,v0,0xc3c0b034
c3c0afe8:	00602821 	move	a1,v1
c3c0afec:	0cf02cc5 	jal	0xc3c0b314
c3c0aff0:	00000000 	nop
c3c0aff4:	0051182a 	slt	v1,v0,s1
c3c0aff8:	14600003 	bnez	v1,0xc3c0b008
c3c0affc:	8fbf0118 	lw	ra,280(sp)
c3c0b000:	a200ffff 	sb	zero,-1(s0)
c3c0b004:	2622ffff 	addiu	v0,s1,-1
c3c0b008:	8fb10114 	lw	s1,276(sp)
c3c0b00c:	8fb00110 	lw	s0,272(sp)
c3c0b010:	03e00008 	jr	ra
c3c0b014:	27bd0120 	addiu	sp,sp,288
c3c0b018:	0cf02cc5 	jal	0xc3c0b314
c3c0b01c:	27a40010 	addiu	a0,sp,16
c3c0b020:	8fbf0118 	lw	ra,280(sp)
c3c0b024:	8fb10114 	lw	s1,276(sp)
c3c0b028:	8fb00110 	lw	s0,272(sp)
c3c0b02c:	03e00008 	jr	ra
c3c0b030:	27bd0120 	addiu	sp,sp,288
c3c0b034:	0cf02cc5 	jal	0xc3c0b314
c3c0b038:	27a40010 	addiu	a0,sp,16
c3c0b03c:	a200ffff 	sb	zero,-1(s0)
c3c0b040:	8fbf0118 	lw	ra,280(sp)
c3c0b044:	8fb10114 	lw	s1,276(sp)
c3c0b048:	8fb00110 	lw	s0,272(sp)
c3c0b04c:	03e00008 	jr	ra
c3c0b050:	27bd0120 	addiu	sp,sp,288
c3c0b054:	8c870000 	lw	a3,0(a0)
c3c0b058:	00804821 	move	t1,a0
c3c0b05c:	90e50000 	lbu	a1,0(a3)
c3c0b060:	00004021 	move	t0,zero
c3c0b064:	24a4ffd0 	addiu	a0,a1,-48
c3c0b068:	308300ff 	andi	v1,a0,0xff
c3c0b06c:	2c62000a 	sltiu	v0,v1,10
c3c0b070:	1040000f 	beqz	v0,0xc3c0b0b0
c3c0b074:	00e03021 	move	a2,a3
c3c0b078:	24c60001 	addiu	a2,a2,1
c3c0b07c:	ad260000 	sw	a2,0(t1)
c3c0b080:	24e70001 	addiu	a3,a3,1
c3c0b084:	7c056c20 	seb	t5,a1
c3c0b088:	90e50000 	lbu	a1,0(a3)
c3c0b08c:	0008c080 	sll	t8,t0,0x2
c3c0b090:	03087821 	addu	t7,t8,t0
c3c0b094:	24aeffd0 	addiu	t6,a1,-48
c3c0b098:	31c800ff 	andi	t0,t6,0xff
c3c0b09c:	000f6040 	sll	t4,t7,0x1
c3c0b0a0:	018d5821 	addu	t3,t4,t5
c3c0b0a4:	2d0a000a 	sltiu	t2,t0,10
c3c0b0a8:	1540fff3 	bnez	t2,0xc3c0b078
c3c0b0ac:	2568ffd0 	addiu	t0,t3,-48
c3c0b0b0:	03e00008 	jr	ra
c3c0b0b4:	01001021 	move	v0,t0
c3c0b0b8:	27bdffb8 	addiu	sp,sp,-72
c3c0b0bc:	8fab005c 	lw	t3,92(sp)
c3c0b0c0:	3c02c3c1 	lui	v0,0xc3c1
c3c0b0c4:	31630040 	andi	v1,t3,0x40
c3c0b0c8:	00804021 	move	t0,a0
c3c0b0cc:	244dda1c 	addiu	t5,v0,-9700
c3c0b0d0:	10600003 	beqz	v1,0xc3c0b0e0
c3c0b0d4:	8fb80058 	lw	t8,88(sp)
c3c0b0d8:	3c04c3c1 	lui	a0,0xc3c1
c3c0b0dc:	248dda44 	addiu	t5,a0,-9660
c3c0b0e0:	31690010 	andi	t1,t3,0x10
c3c0b0e4:	11200003 	beqz	t1,0xc3c0b0f4
c3c0b0e8:	24cefffe 	addiu	t6,a2,-2
c3c0b0ec:	240afffe 	li	t2,-2
c3c0b0f0:	016a5824 	and	t3,t3,t2
c3c0b0f4:	2dcc0023 	sltiu	t4,t6,35
c3c0b0f8:	11800050 	beqz	t4,0xc3c0b23c
c3c0b0fc:	00001821 	move	v1,zero
c3c0b100:	240f0020 	li	t7,32
c3c0b104:	31630001 	andi	v1,t3,0x1
c3c0b108:	240c0030 	li	t4,48
c3c0b10c:	31790002 	andi	t9,t3,0x2
c3c0b110:	01e3600a 	movz	t4,t7,v1
c3c0b114:	17200064 	bnez	t9,0xc3c0b2a8
c3c0b118:	00007821 	move	t7,zero
c3c0b11c:	316e0020 	andi	t6,t3,0x20
c3c0b120:	11c00007 	beqz	t6,0xc3c0b140
c3c0b124:	00005021 	move	t2,zero
c3c0b128:	24090010 	li	t1,16
c3c0b12c:	10c9006e 	beq	a2,t1,0xc3c0b2e8
c3c0b130:	38d90008 	xori	t9,a2,0x8
c3c0b134:	2f2a0001 	sltiu	t2,t9,1
c3c0b138:	00ea3823 	subu	a3,a3,t2
c3c0b13c:	00005021 	move	t2,zero
c3c0b140:	14a00041 	bnez	a1,0xc3c0b248
c3c0b144:	03a04821 	move	t1,sp
c3c0b148:	24050030 	li	a1,48
c3c0b14c:	240a0001 	li	t2,1
c3c0b150:	a3a50000 	sb	a1,0(sp)
c3c0b154:	030a482a 	slt	t1,t8,t2
c3c0b158:	01402021 	move	a0,t2
c3c0b15c:	0309200a 	movz	a0,t8,t1
c3c0b160:	31780011 	andi	t8,t3,0x11
c3c0b164:	17000008 	bnez	t8,0xc3c0b188
c3c0b168:	00e43823 	subu	a3,a3,a0
c3c0b16c:	18e00006 	blez	a3,0xc3c0b188
c3c0b170:	00000000 	nop
c3c0b174:	24020020 	li	v0,32
c3c0b178:	24e7ffff 	addiu	a3,a3,-1
c3c0b17c:	a1020000 	sb	v0,0(t0)
c3c0b180:	1ce0fffd 	bgtz	a3,0xc3c0b178
c3c0b184:	25080001 	addiu	t0,t0,1
c3c0b188:	11e00003 	beqz	t7,0xc3c0b198
c3c0b18c:	00000000 	nop
c3c0b190:	a10f0000 	sb	t7,0(t0)
c3c0b194:	25080001 	addiu	t0,t0,1
c3c0b198:	51c00007 	beqzl	t6,0xc3c0b1b8
c3c0b19c:	316d0010 	andi	t5,t3,0x10
c3c0b1a0:	240e0008 	li	t6,8
c3c0b1a4:	10ce004c 	beq	a2,t6,0xc3c0b2d8
c3c0b1a8:	240f0010 	li	t7,16
c3c0b1ac:	10cf0054 	beq	a2,t7,0xc3c0b300
c3c0b1b0:	24030030 	li	v1,48
c3c0b1b4:	316d0010 	andi	t5,t3,0x10
c3c0b1b8:	15a00008 	bnez	t5,0xc3c0b1dc
c3c0b1bc:	0144582a 	slt	t3,t2,a0
c3c0b1c0:	10000003 	b	0xc3c0b1d0
c3c0b1c4:	00000000 	nop
c3c0b1c8:	24e7ffff 	addiu	a3,a3,-1
c3c0b1cc:	25080001 	addiu	t0,t0,1
c3c0b1d0:	5ce0fffd 	bgtzl	a3,0xc3c0b1c8
c3c0b1d4:	a10c0000 	sb	t4,0(t0)
c3c0b1d8:	0144582a 	slt	t3,t2,a0
c3c0b1dc:	11600007 	beqz	t3,0xc3c0b1fc
c3c0b1e0:	00000000 	nop
c3c0b1e4:	24030030 	li	v1,48
c3c0b1e8:	2484ffff 	addiu	a0,a0,-1
c3c0b1ec:	0144602a 	slt	t4,t2,a0
c3c0b1f0:	a1030000 	sb	v1,0(t0)
c3c0b1f4:	1580fffc 	bnez	t4,0xc3c0b1e8
c3c0b1f8:	25080001 	addiu	t0,t0,1
c3c0b1fc:	19400008 	blez	t2,0xc3c0b220
c3c0b200:	00000000 	nop
c3c0b204:	015d1821 	addu	v1,t2,sp
c3c0b208:	2463ffff 	addiu	v1,v1,-1
c3c0b20c:	90640000 	lbu	a0,0(v1)
c3c0b210:	254affff 	addiu	t2,t2,-1
c3c0b214:	a1040000 	sb	a0,0(t0)
c3c0b218:	1d40fffb 	bgtz	t2,0xc3c0b208
c3c0b21c:	25080001 	addiu	t0,t0,1
c3c0b220:	18e00005 	blez	a3,0xc3c0b238
c3c0b224:	24020020 	li	v0,32
c3c0b228:	24e7ffff 	addiu	a3,a3,-1
c3c0b22c:	a1020000 	sb	v0,0(t0)
c3c0b230:	1ce0fffd 	bgtz	a3,0xc3c0b228
c3c0b234:	25080001 	addiu	t0,t0,1
c3c0b238:	01001821 	move	v1,t0
c3c0b23c:	00601021 	move	v0,v1
c3c0b240:	03e00008 	jr	ra
c3c0b244:	27bd0048 	addiu	sp,sp,72
c3c0b248:	00a6001a 	div	zero,a1,a2
c3c0b24c:	00c001f4 	teq	a2,zero,0x7
c3c0b250:	254a0001 	addiu	t2,t2,1
c3c0b254:	0000c810 	mfhi	t9
c3c0b258:	00002012 	mflo	a0
c3c0b25c:	032d1021 	addu	v0,t9,t5
c3c0b260:	90430000 	lbu	v1,0(v0)
c3c0b264:	00002812 	mflo	a1
c3c0b268:	a1230000 	sb	v1,0(t1)
c3c0b26c:	1080ffb9 	beqz	a0,0xc3c0b154
c3c0b270:	25290001 	addiu	t1,t1,1
c3c0b274:	00a6001a 	div	zero,a1,a2
c3c0b278:	00c001f4 	teq	a2,zero,0x7
c3c0b27c:	254a0001 	addiu	t2,t2,1
c3c0b280:	0000c810 	mfhi	t9
c3c0b284:	00002012 	mflo	a0
c3c0b288:	032d1021 	addu	v0,t9,t5
c3c0b28c:	90430000 	lbu	v1,0(v0)
c3c0b290:	00002812 	mflo	a1
c3c0b294:	a1230000 	sb	v1,0(t1)
c3c0b298:	1480ffeb 	bnez	a0,0xc3c0b248
c3c0b29c:	25290001 	addiu	t1,t1,1
c3c0b2a0:	1000ffad 	b	0xc3c0b158
c3c0b2a4:	030a482a 	slt	t1,t8,t2
c3c0b2a8:	04a00011 	bltz	a1,0xc3c0b2f0
c3c0b2ac:	31620004 	andi	v0,t3,0x4
c3c0b2b0:	54400007 	bnezl	v0,0xc3c0b2d0
c3c0b2b4:	24e7ffff 	addiu	a3,a3,-1
c3c0b2b8:	31640008 	andi	a0,t3,0x8
c3c0b2bc:	1080ff98 	beqz	a0,0xc3c0b120
c3c0b2c0:	316e0020 	andi	t6,t3,0x20
c3c0b2c4:	24e7ffff 	addiu	a3,a3,-1
c3c0b2c8:	1000ff95 	b	0xc3c0b120
c3c0b2cc:	240f0020 	li	t7,32
c3c0b2d0:	1000ff92 	b	0xc3c0b11c
c3c0b2d4:	240f002b 	li	t7,43
c3c0b2d8:	24060030 	li	a2,48
c3c0b2dc:	a1060000 	sb	a2,0(t0)
c3c0b2e0:	1000ffb4 	b	0xc3c0b1b4
c3c0b2e4:	25080001 	addiu	t0,t0,1
c3c0b2e8:	1000ff94 	b	0xc3c0b13c
c3c0b2ec:	24e7fffe 	addiu	a3,a3,-2
c3c0b2f0:	00052823 	negu	a1,a1
c3c0b2f4:	24e7ffff 	addiu	a3,a3,-1
c3c0b2f8:	1000ff88 	b	0xc3c0b11c
c3c0b2fc:	240f002d 	li	t7,45
c3c0b300:	a1030000 	sb	v1,0(t0)
c3c0b304:	91a50021 	lbu	a1,33(t5)
c3c0b308:	a1050001 	sb	a1,1(t0)
c3c0b30c:	1000ffa9 	b	0xc3c0b1b4
c3c0b310:	25080002 	addiu	t0,t0,2
c3c0b314:	27bdff80 	addiu	sp,sp,-128
c3c0b318:	2ca20001 	sltiu	v0,a1,1
c3c0b31c:	afb40070 	sw	s4,112(sp)
c3c0b320:	0080a021 	move	s4,a0
c3c0b324:	2c840001 	sltiu	a0,a0,1
c3c0b328:	00821825 	or	v1,a0,v0
c3c0b32c:	afb50074 	sw	s5,116(sp)
c3c0b330:	afb3006c 	sw	s3,108(sp)
c3c0b334:	afbf0078 	sw	ra,120(sp)
c3c0b338:	afb20068 	sw	s2,104(sp)
c3c0b33c:	afb10064 	sw	s1,100(sp)
c3c0b340:	afb00060 	sw	s0,96(sp)
c3c0b344:	00a04021 	move	t0,a1
c3c0b348:	afa50084 	sw	a1,132(sp)
c3c0b34c:	00c09821 	move	s3,a2
c3c0b350:	0000a821 	move	s5,zero
c3c0b354:	14600013 	bnez	v1,0xc3c0b3a4
c3c0b358:	00001021 	move	v0,zero
c3c0b35c:	91040000 	lbu	a0,0(t0)
c3c0b360:	7c041c20 	seb	v1,a0
c3c0b364:	1060000d 	beqz	v1,0xc3c0b39c
c3c0b368:	02808021 	move	s0,s4
c3c0b36c:	24050025 	li	a1,37
c3c0b370:	10650016 	beq	v1,a1,0xc3c0b3cc
c3c0b374:	00008821 	move	s1,zero
c3c0b378:	a2040000 	sb	a0,0(s0)
c3c0b37c:	8fa80084 	lw	t0,132(sp)
c3c0b380:	26100001 	addiu	s0,s0,1
c3c0b384:	25080001 	addiu	t0,t0,1
c3c0b388:	afa80084 	sw	t0,132(sp)
c3c0b38c:	91040000 	lbu	a0,0(t0)
c3c0b390:	7c041c20 	seb	v1,a0
c3c0b394:	1460fff6 	bnez	v1,0xc3c0b370
c3c0b398:	24050025 	li	a1,37
c3c0b39c:	02141023 	subu	v0,s0,s4
c3c0b3a0:	a2000000 	sb	zero,0(s0)
c3c0b3a4:	8fbf0078 	lw	ra,120(sp)
c3c0b3a8:	8fb50074 	lw	s5,116(sp)
c3c0b3ac:	8fb40070 	lw	s4,112(sp)
c3c0b3b0:	8fb3006c 	lw	s3,108(sp)
c3c0b3b4:	8fb20068 	lw	s2,104(sp)
c3c0b3b8:	8fb10064 	lw	s1,100(sp)
c3c0b3bc:	8fb00060 	lw	s0,96(sp)
c3c0b3c0:	03e00008 	jr	ra
c3c0b3c4:	27bd0080 	addiu	sp,sp,128
c3c0b3c8:	36310001 	ori	s1,s1,0x1
c3c0b3cc:	25080001 	addiu	t0,t0,1
c3c0b3d0:	afa80084 	sw	t0,132(sp)
c3c0b3d4:	91070000 	lbu	a3,0(t0)
c3c0b3d8:	7c072420 	seb	a0,a3
c3c0b3dc:	388d002d 	xori	t5,a0,0x2d
c3c0b3e0:	388c002b 	xori	t4,a0,0x2b
c3c0b3e4:	2daa0001 	sltiu	t2,t5,1
c3c0b3e8:	2d8b0001 	sltiu	t3,t4,1
c3c0b3ec:	014b4825 	or	t1,t2,t3
c3c0b3f0:	15200008 	bnez	t1,0xc3c0b414
c3c0b3f4:	01003021 	move	a2,t0
c3c0b3f8:	240e0023 	li	t6,35
c3c0b3fc:	108e0005 	beq	a0,t6,0xc3c0b414
c3c0b400:	240f0030 	li	t7,48
c3c0b404:	108f0003 	beq	a0,t7,0xc3c0b414
c3c0b408:	24120020 	li	s2,32
c3c0b40c:	14920015 	bne	a0,s2,0xc3c0b464
c3c0b410:	24eaffd0 	addiu	t2,a3,-48
c3c0b414:	80c70000 	lb	a3,0(a2)
c3c0b418:	24e2ffe0 	addiu	v0,a3,-32
c3c0b41c:	2c460011 	sltiu	a2,v0,17
c3c0b420:	50c0ffeb 	beqzl	a2,0xc3c0b3d0
c3c0b424:	25080001 	addiu	t0,t0,1
c3c0b428:	3c04c3c1 	lui	a0,0xc3c1
c3c0b42c:	0002f880 	sll	ra,v0,0x2
c3c0b430:	2483d064 	addiu	v1,a0,-12188
c3c0b434:	03e3c821 	addu	t9,ra,v1
c3c0b438:	8f380000 	lw	t8,0(t9)
c3c0b43c:	03000008 	jr	t8
c3c0b440:	00000000 	nop
c3c0b444:	1000ffe1 	b	0xc3c0b3cc
c3c0b448:	36310010 	ori	s1,s1,0x10
c3c0b44c:	1000ffdf 	b	0xc3c0b3cc
c3c0b450:	36310004 	ori	s1,s1,0x4
c3c0b454:	1000ffdd 	b	0xc3c0b3cc
c3c0b458:	36310020 	ori	s1,s1,0x20
c3c0b45c:	1000ffdb 	b	0xc3c0b3cc
c3c0b460:	36310008 	ori	s1,s1,0x8
c3c0b464:	314900ff 	andi	t1,t2,0xff
c3c0b468:	2d22000a 	sltiu	v0,t1,10
c3c0b46c:	14400030 	bnez	v0,0xc3c0b530
c3c0b470:	2412ffff 	li	s2,-1
c3c0b474:	240b002a 	li	t3,42
c3c0b478:	508b004b 	beql	a0,t3,0xc3c0b5a8
c3c0b47c:	26730004 	addiu	s3,s3,4
c3c0b480:	91050000 	lbu	a1,0(t0)
c3c0b484:	240d002e 	li	t5,46
c3c0b488:	7c057420 	seb	t6,a1
c3c0b48c:	11cd0031 	beq	t6,t5,0xc3c0b554
c3c0b490:	240cffff 	li	t4,-1
c3c0b494:	7c052420 	seb	a0,a1
c3c0b498:	38830068 	xori	v1,a0,0x68
c3c0b49c:	3889006c 	xori	t1,a0,0x6c
c3c0b4a0:	2c7f0001 	sltiu	ra,v1,1
c3c0b4a4:	2d220001 	sltiu	v0,t1,1
c3c0b4a8:	03e2c825 	or	t9,ra,v0
c3c0b4ac:	17200010 	bnez	t9,0xc3c0b4f0
c3c0b4b0:	2407ffff 	li	a3,-1
c3c0b4b4:	240a0071 	li	t2,113
c3c0b4b8:	108a000d 	beq	a0,t2,0xc3c0b4f0
c3c0b4bc:	2482ffdb 	addiu	v0,a0,-37
c3c0b4c0:	2c450054 	sltiu	a1,v0,84
c3c0b4c4:	14a00013 	bnez	a1,0xc3c0b514
c3c0b4c8:	2406000a 	li	a2,10
c3c0b4cc:	240a0025 	li	t2,37
c3c0b4d0:	a20a0000 	sb	t2,0(s0)
c3c0b4d4:	8fa30084 	lw	v1,132(sp)
c3c0b4d8:	26100001 	addiu	s0,s0,1
c3c0b4dc:	90640000 	lbu	a0,0(v1)
c3c0b4e0:	1080ffa8 	beqz	a0,0xc3c0b384
c3c0b4e4:	2468ffff 	addiu	t0,v1,-1
c3c0b4e8:	1000ffa4 	b	0xc3c0b37c
c3c0b4ec:	a2040000 	sb	a0,0(s0)
c3c0b4f0:	25080001 	addiu	t0,t0,1
c3c0b4f4:	afa80084 	sw	t0,132(sp)
c3c0b4f8:	91050000 	lbu	a1,0(t0)
c3c0b4fc:	00803821 	move	a3,a0
c3c0b500:	7c052420 	seb	a0,a1
c3c0b504:	2482ffdb 	addiu	v0,a0,-37
c3c0b508:	2c450054 	sltiu	a1,v0,84
c3c0b50c:	10a0ffef 	beqz	a1,0xc3c0b4cc
c3c0b510:	2406000a 	li	a2,10
c3c0b514:	3c18c3c1 	lui	t8,0xc3c1
c3c0b518:	00027080 	sll	t6,v0,0x2
c3c0b51c:	270fd0a8 	addiu	t7,t8,-12120
c3c0b520:	01cf6821 	addu	t5,t6,t7
c3c0b524:	8dab0000 	lw	t3,0(t5)
c3c0b528:	01600008 	jr	t3
c3c0b52c:	00000000 	nop
c3c0b530:	0cf02c15 	jal	0xc3c0b054
c3c0b534:	27a40084 	addiu	a0,sp,132
c3c0b538:	8fa80084 	lw	t0,132(sp)
c3c0b53c:	240d002e 	li	t5,46
c3c0b540:	91050000 	lbu	a1,0(t0)
c3c0b544:	00409021 	move	s2,v0
c3c0b548:	7c057420 	seb	t6,a1
c3c0b54c:	15cdffd1 	bne	t6,t5,0xc3c0b494
c3c0b550:	240cffff 	li	t4,-1
c3c0b554:	25080001 	addiu	t0,t0,1
c3c0b558:	afa80084 	sw	t0,132(sp)
c3c0b55c:	91030000 	lbu	v1,0(t0)
c3c0b560:	2466ffd0 	addiu	a2,v1,-48
c3c0b564:	30cf00ff 	andi	t7,a2,0xff
c3c0b568:	2dec000a 	sltiu	t4,t7,10
c3c0b56c:	15800015 	bnez	t4,0xc3c0b5c4
c3c0b570:	7c03c420 	seb	t8,v1
c3c0b574:	2407002a 	li	a3,42
c3c0b578:	53070004 	beql	t8,a3,0xc3c0b58c
c3c0b57c:	26730004 	addiu	s3,s3,4
c3c0b580:	91050000 	lbu	a1,0(t0)
c3c0b584:	1000ffc3 	b	0xc3c0b494
c3c0b588:	00006021 	move	t4,zero
c3c0b58c:	25080001 	addiu	t0,t0,1
c3c0b590:	8e6cfffc 	lw	t4,-4(s3)
c3c0b594:	afa80084 	sw	t0,132(sp)
c3c0b598:	0580fffa 	bltz	t4,0xc3c0b584
c3c0b59c:	91050000 	lbu	a1,0(t0)
c3c0b5a0:	1000ffbd 	b	0xc3c0b498
c3c0b5a4:	7c052420 	seb	a0,a1
c3c0b5a8:	8e72fffc 	lw	s2,-4(s3)
c3c0b5ac:	25080001 	addiu	t0,t0,1
c3c0b5b0:	0641ffb3 	bgez	s2,0xc3c0b480
c3c0b5b4:	afa80084 	sw	t0,132(sp)
c3c0b5b8:	00129023 	negu	s2,s2
c3c0b5bc:	1000ffb0 	b	0xc3c0b480
c3c0b5c0:	36310010 	ori	s1,s1,0x10
c3c0b5c4:	0cf02c15 	jal	0xc3c0b054
c3c0b5c8:	27a40084 	addiu	a0,sp,132
c3c0b5cc:	8fa80084 	lw	t0,132(sp)
c3c0b5d0:	1000fff1 	b	0xc3c0b598
c3c0b5d4:	00406021 	move	t4,v0
c3c0b5d8:	36310040 	ori	s1,s1,0x40
c3c0b5dc:	24060010 	li	a2,16
c3c0b5e0:	2405006c 	li	a1,108
c3c0b5e4:	10e50003 	beq	a3,a1,0xc3c0b5f4
c3c0b5e8:	24040068 	li	a0,104
c3c0b5ec:	10e400fb 	beq	a3,a0,0xc3c0b9dc
c3c0b5f0:	32220002 	andi	v0,s1,0x2
c3c0b5f4:	32220002 	andi	v0,s1,0x2
c3c0b5f8:	104000f6 	beqz	v0,0xc3c0b9d4
c3c0b5fc:	26730004 	addiu	s3,s3,4
c3c0b600:	8e65fffc 	lw	a1,-4(s3)
c3c0b604:	144000f9 	bnez	v0,0xc3c0b9ec
c3c0b608:	02002021 	move	a0,s0
c3c0b60c:	02002821 	move	a1,s0
c3c0b610:	322e0040 	andi	t6,s1,0x40
c3c0b614:	3c10c3c1 	lui	s0,0xc3c1
c3c0b618:	260dda1c 	addiu	t5,s0,-9700
c3c0b61c:	02205821 	move	t3,s1
c3c0b620:	02403821 	move	a3,s2
c3c0b624:	02a05021 	move	t2,s5
c3c0b628:	11c00003 	beqz	t6,0xc3c0b638
c3c0b62c:	01808021 	move	s0,t4
c3c0b630:	3c0fc3c1 	lui	t7,0xc3c1
c3c0b634:	25edda44 	addiu	t5,t7,-9660
c3c0b638:	31780010 	andi	t8,t3,0x10
c3c0b63c:	13000003 	beqz	t8,0xc3c0b64c
c3c0b640:	24dffffe 	addiu	ra,a2,-2
c3c0b644:	2411fffe 	li	s1,-2
c3c0b648:	01715824 	and	t3,t3,s1
c3c0b64c:	2ff90023 	sltiu	t9,ra,35
c3c0b650:	13200057 	beqz	t9,0xc3c0b7b0
c3c0b654:	00002021 	move	a0,zero
c3c0b658:	31620001 	andi	v0,t3,0x1
c3c0b65c:	240e0030 	li	t6,48
c3c0b660:	24120020 	li	s2,32
c3c0b664:	31680002 	andi	t0,t3,0x2
c3c0b668:	0242700a 	movz	t6,s2,v0
c3c0b66c:	11000006 	beqz	t0,0xc3c0b688
c3c0b670:	00008821 	move	s1,zero
c3c0b674:	31690004 	andi	t1,t3,0x4
c3c0b678:	112000e4 	beqz	t1,0xc3c0ba0c
c3c0b67c:	31630008 	andi	v1,t3,0x8
c3c0b680:	24e7ffff 	addiu	a3,a3,-1
c3c0b684:	2411002b 	li	s1,43
c3c0b688:	316f0020 	andi	t7,t3,0x20
c3c0b68c:	11e00007 	beqz	t7,0xc3c0b6ac
c3c0b690:	00004821 	move	t1,zero
c3c0b694:	24040010 	li	a0,16
c3c0b698:	10c400e1 	beq	a2,a0,0xc3c0ba20
c3c0b69c:	38d90008 	xori	t9,a2,0x8
c3c0b6a0:	2f380001 	sltiu	t8,t9,1
c3c0b6a4:	00f83823 	subu	a3,a3,t8
c3c0b6a8:	00004821 	move	t1,zero
c3c0b6ac:	16a00044 	bnez	s5,0xc3c0b7c0
c3c0b6b0:	27a80018 	addiu	t0,sp,24
c3c0b6b4:	240a0030 	li	t2,48
c3c0b6b8:	24090001 	li	t1,1
c3c0b6bc:	a3aa0018 	sb	t2,24(sp)
c3c0b6c0:	0189402a 	slt	t0,t4,t1
c3c0b6c4:	01202021 	move	a0,t1
c3c0b6c8:	0208200a 	movz	a0,s0,t0
c3c0b6cc:	316c0011 	andi	t4,t3,0x11
c3c0b6d0:	15800008 	bnez	t4,0xc3c0b6f4
c3c0b6d4:	00e43823 	subu	a3,a3,a0
c3c0b6d8:	18e00006 	blez	a3,0xc3c0b6f4
c3c0b6dc:	00000000 	nop
c3c0b6e0:	24020020 	li	v0,32
c3c0b6e4:	24e7ffff 	addiu	a3,a3,-1
c3c0b6e8:	a0a20000 	sb	v0,0(a1)
c3c0b6ec:	1ce0fffd 	bgtz	a3,0xc3c0b6e4
c3c0b6f0:	24a50001 	addiu	a1,a1,1
c3c0b6f4:	12200003 	beqz	s1,0xc3c0b704
c3c0b6f8:	00000000 	nop
c3c0b6fc:	a0b10000 	sb	s1,0(a1)
c3c0b700:	24a50001 	addiu	a1,a1,1
c3c0b704:	11e00007 	beqz	t7,0xc3c0b724
c3c0b708:	31780010 	andi	t8,t3,0x10
c3c0b70c:	24100008 	li	s0,8
c3c0b710:	10d000c5 	beq	a2,s0,0xc3c0ba28
c3c0b714:	240f0010 	li	t7,16
c3c0b718:	10cf00c9 	beq	a2,t7,0xc3c0ba40
c3c0b71c:	24110030 	li	s1,48
c3c0b720:	31780010 	andi	t8,t3,0x10
c3c0b724:	17000008 	bnez	t8,0xc3c0b748
c3c0b728:	0124582a 	slt	t3,t1,a0
c3c0b72c:	10000003 	b	0xc3c0b73c
c3c0b730:	00000000 	nop
c3c0b734:	24e7ffff 	addiu	a3,a3,-1
c3c0b738:	24a50001 	addiu	a1,a1,1
c3c0b73c:	5ce0fffd 	bgtzl	a3,0xc3c0b734
c3c0b740:	a0ae0000 	sb	t6,0(a1)
c3c0b744:	0124582a 	slt	t3,t1,a0
c3c0b748:	11600007 	beqz	t3,0xc3c0b768
c3c0b74c:	00000000 	nop
c3c0b750:	24030030 	li	v1,48
c3c0b754:	2484ffff 	addiu	a0,a0,-1
c3c0b758:	0124702a 	slt	t6,t1,a0
c3c0b75c:	a0a30000 	sb	v1,0(a1)
c3c0b760:	15c0fffc 	bnez	t6,0xc3c0b754
c3c0b764:	24a50001 	addiu	a1,a1,1
c3c0b768:	19200008 	blez	t1,0xc3c0b78c
c3c0b76c:	27a40018 	addiu	a0,sp,24
c3c0b770:	01241821 	addu	v1,t1,a0
c3c0b774:	2463ffff 	addiu	v1,v1,-1
c3c0b778:	90790000 	lbu	t9,0(v1)
c3c0b77c:	2529ffff 	addiu	t1,t1,-1
c3c0b780:	a0b90000 	sb	t9,0(a1)
c3c0b784:	1d20fffb 	bgtz	t1,0xc3c0b774
c3c0b788:	24a50001 	addiu	a1,a1,1
c3c0b78c:	18e00007 	blez	a3,0xc3c0b7ac
c3c0b790:	8fa80084 	lw	t0,132(sp)
c3c0b794:	24020020 	li	v0,32
c3c0b798:	24e7ffff 	addiu	a3,a3,-1
c3c0b79c:	a0a20000 	sb	v0,0(a1)
c3c0b7a0:	1ce0fffd 	bgtz	a3,0xc3c0b798
c3c0b7a4:	24a50001 	addiu	a1,a1,1
c3c0b7a8:	8fa80084 	lw	t0,132(sp)
c3c0b7ac:	00a02021 	move	a0,a1
c3c0b7b0:	25080001 	addiu	t0,t0,1
c3c0b7b4:	00808021 	move	s0,a0
c3c0b7b8:	1000fef4 	b	0xc3c0b38c
c3c0b7bc:	afa80084 	sw	t0,132(sp)
c3c0b7c0:	0146001b 	divu	zero,t2,a2
c3c0b7c4:	00c001f4 	teq	a2,zero,0x7
c3c0b7c8:	25290001 	addiu	t1,t1,1
c3c0b7cc:	00001810 	mfhi	v1
c3c0b7d0:	0000f812 	mflo	ra
c3c0b7d4:	006d1021 	addu	v0,v1,t5
c3c0b7d8:	90520000 	lbu	s2,0(v0)
c3c0b7dc:	00005012 	mflo	t2
c3c0b7e0:	a1120000 	sb	s2,0(t0)
c3c0b7e4:	13e0ffb6 	beqz	ra,0xc3c0b6c0
c3c0b7e8:	25080001 	addiu	t0,t0,1
c3c0b7ec:	0146001b 	divu	zero,t2,a2
c3c0b7f0:	00c001f4 	teq	a2,zero,0x7
c3c0b7f4:	25290001 	addiu	t1,t1,1
c3c0b7f8:	00001810 	mfhi	v1
c3c0b7fc:	0000f812 	mflo	ra
c3c0b800:	006d1021 	addu	v0,v1,t5
c3c0b804:	90520000 	lbu	s2,0(v0)
c3c0b808:	00005012 	mflo	t2
c3c0b80c:	a1120000 	sb	s2,0(t0)
c3c0b810:	17e0ffeb 	bnez	ra,0xc3c0b7c0
c3c0b814:	25080001 	addiu	t0,t0,1
c3c0b818:	1000ffaa 	b	0xc3c0b6c4
c3c0b81c:	0189402a 	slt	t0,t4,t1
c3c0b820:	26730004 	addiu	s3,s3,4
c3c0b824:	8e64fffc 	lw	a0,-4(s3)
c3c0b828:	10800083 	beqz	a0,0xc3c0ba38
c3c0b82c:	3c06c3c1 	lui	a2,0xc3c1
c3c0b830:	01802821 	move	a1,t4
c3c0b834:	1180000a 	beqz	t4,0xc3c0b860
c3c0b838:	00801821 	move	v1,a0
c3c0b83c:	80820000 	lb	v0,0(a0)
c3c0b840:	10400008 	beqz	v0,0xc3c0b864
c3c0b844:	00643023 	subu	a2,v1,a0
c3c0b848:	24a5ffff 	addiu	a1,a1,-1
c3c0b84c:	10a00004 	beqz	a1,0xc3c0b860
c3c0b850:	24630001 	addiu	v1,v1,1
c3c0b854:	80620000 	lb	v0,0(v1)
c3c0b858:	1440fffc 	bnez	v0,0xc3c0b84c
c3c0b85c:	24a5ffff 	addiu	a1,a1,-1
c3c0b860:	00643023 	subu	a2,v1,a0
c3c0b864:	322c0010 	andi	t4,s1,0x10
c3c0b868:	15800009 	bnez	t4,0xc3c0b890
c3c0b86c:	00d2282a 	slt	a1,a2,s2
c3c0b870:	10a00007 	beqz	a1,0xc3c0b890
c3c0b874:	00000000 	nop
c3c0b878:	24020020 	li	v0,32
c3c0b87c:	2652ffff 	addiu	s2,s2,-1
c3c0b880:	00d2282a 	slt	a1,a2,s2
c3c0b884:	a2020000 	sb	v0,0(s0)
c3c0b888:	14a0fffc 	bnez	a1,0xc3c0b87c
c3c0b88c:	26100001 	addiu	s0,s0,1
c3c0b890:	18c00007 	blez	a2,0xc3c0b8b0
c3c0b894:	00c01821 	move	v1,a2
c3c0b898:	90870000 	lbu	a3,0(a0)
c3c0b89c:	2463ffff 	addiu	v1,v1,-1
c3c0b8a0:	a2070000 	sb	a3,0(s0)
c3c0b8a4:	24840001 	addiu	a0,a0,1
c3c0b8a8:	1460fffb 	bnez	v1,0xc3c0b898
c3c0b8ac:	26100001 	addiu	s0,s0,1
c3c0b8b0:	10a00006 	beqz	a1,0xc3c0b8cc
c3c0b8b4:	24030020 	li	v1,32
c3c0b8b8:	2652ffff 	addiu	s2,s2,-1
c3c0b8bc:	00d2c82a 	slt	t9,a2,s2
c3c0b8c0:	a2030000 	sb	v1,0(s0)
c3c0b8c4:	1720fffc 	bnez	t9,0xc3c0b8b8
c3c0b8c8:	26100001 	addiu	s0,s0,1
c3c0b8cc:	8fa80084 	lw	t0,132(sp)
c3c0b8d0:	25080001 	addiu	t0,t0,1
c3c0b8d4:	1000fead 	b	0xc3c0b38c
c3c0b8d8:	afa80084 	sw	t0,132(sp)
c3c0b8dc:	241fffff 	li	ra,-1
c3c0b8e0:	125f0035 	beq	s2,ra,0xc3c0b9b8
c3c0b8e4:	26730004 	addiu	s3,s3,4
c3c0b8e8:	8e65fffc 	lw	a1,-4(s3)
c3c0b8ec:	02002021 	move	a0,s0
c3c0b8f0:	02403821 	move	a3,s2
c3c0b8f4:	24060010 	li	a2,16
c3c0b8f8:	afac0010 	sw	t4,16(sp)
c3c0b8fc:	0cf02c2e 	jal	0xc3c0b0b8
c3c0b900:	afb10014 	sw	s1,20(sp)
c3c0b904:	00408021 	move	s0,v0
c3c0b908:	1000fff1 	b	0xc3c0b8d0
c3c0b90c:	8fa80084 	lw	t0,132(sp)
c3c0b910:	1000ff33 	b	0xc3c0b5e0
c3c0b914:	24060008 	li	a2,8
c3c0b918:	26730004 	addiu	s3,s3,4
c3c0b91c:	8e72fffc 	lw	s2,-4(s3)
c3c0b920:	02141023 	subu	v0,s0,s4
c3c0b924:	25080001 	addiu	t0,t0,1
c3c0b928:	ae420000 	sw	v0,0(s2)
c3c0b92c:	1000fe97 	b	0xc3c0b38c
c3c0b930:	afa80084 	sw	t0,132(sp)
c3c0b934:	1000ff2a 	b	0xc3c0b5e0
c3c0b938:	36310080 	ori	s1,s1,0x80
c3c0b93c:	1000ff28 	b	0xc3c0b5e0
c3c0b940:	36310002 	ori	s1,s1,0x2
c3c0b944:	32280010 	andi	t0,s1,0x10
c3c0b948:	5500000a 	bnezl	t0,0xc3c0b974
c3c0b94c:	26730004 	addiu	s3,s3,4
c3c0b950:	2652ffff 	addiu	s2,s2,-1
c3c0b954:	5a400007 	blezl	s2,0xc3c0b974
c3c0b958:	26730004 	addiu	s3,s3,4
c3c0b95c:	24020020 	li	v0,32
c3c0b960:	2652ffff 	addiu	s2,s2,-1
c3c0b964:	a2020000 	sb	v0,0(s0)
c3c0b968:	1e40fffd 	bgtz	s2,0xc3c0b960
c3c0b96c:	26100001 	addiu	s0,s0,1
c3c0b970:	26730004 	addiu	s3,s3,4
c3c0b974:	8e71fffc 	lw	s1,-4(s3)
c3c0b978:	2647ffff 	addiu	a3,s2,-1
c3c0b97c:	a2110000 	sb	s1,0(s0)
c3c0b980:	18e0ffd2 	blez	a3,0xc3c0b8cc
c3c0b984:	26100001 	addiu	s0,s0,1
c3c0b988:	24020020 	li	v0,32
c3c0b98c:	24e7ffff 	addiu	a3,a3,-1
c3c0b990:	a2020000 	sb	v0,0(s0)
c3c0b994:	1ce0fffd 	bgtz	a3,0xc3c0b98c
c3c0b998:	26100001 	addiu	s0,s0,1
c3c0b99c:	1000ffcc 	b	0xc3c0b8d0
c3c0b9a0:	8fa80084 	lw	t0,132(sp)
c3c0b9a4:	24090025 	li	t1,37
c3c0b9a8:	a2090000 	sb	t1,0(s0)
c3c0b9ac:	8fa80084 	lw	t0,132(sp)
c3c0b9b0:	1000fe74 	b	0xc3c0b384
c3c0b9b4:	26100001 	addiu	s0,s0,1
c3c0b9b8:	24120008 	li	s2,8
c3c0b9bc:	8e65fffc 	lw	a1,-4(s3)
c3c0b9c0:	36310001 	ori	s1,s1,0x1
c3c0b9c4:	02002021 	move	a0,s0
c3c0b9c8:	02403821 	move	a3,s2
c3c0b9cc:	1000ffca 	b	0xc3c0b8f8
c3c0b9d0:	24060010 	li	a2,16
c3c0b9d4:	1000ff0d 	b	0xc3c0b60c
c3c0b9d8:	8e75fffc 	lw	s5,-4(s3)
c3c0b9dc:	10400009 	beqz	v0,0xc3c0ba04
c3c0b9e0:	26730004 	addiu	s3,s3,4
c3c0b9e4:	1000ff07 	b	0xc3c0b604
c3c0b9e8:	8665fffc 	lh	a1,-4(s3)
c3c0b9ec:	02403821 	move	a3,s2
c3c0b9f0:	afac0010 	sw	t4,16(sp)
c3c0b9f4:	0cf02c2e 	jal	0xc3c0b0b8
c3c0b9f8:	afb10014 	sw	s1,20(sp)
c3c0b9fc:	1000ffc2 	b	0xc3c0b908
c3c0ba00:	00408021 	move	s0,v0
c3c0ba04:	1000ff01 	b	0xc3c0b60c
c3c0ba08:	9675fffc 	lhu	s5,-4(s3)
c3c0ba0c:	1060ff1f 	beqz	v1,0xc3c0b68c
c3c0ba10:	316f0020 	andi	t7,t3,0x20
c3c0ba14:	24e7ffff 	addiu	a3,a3,-1
c3c0ba18:	1000ff1c 	b	0xc3c0b68c
c3c0ba1c:	24110020 	li	s1,32
c3c0ba20:	1000ff21 	b	0xc3c0b6a8
c3c0ba24:	24e7fffe 	addiu	a3,a3,-2
c3c0ba28:	240d0030 	li	t5,48
c3c0ba2c:	a0ad0000 	sb	t5,0(a1)
c3c0ba30:	1000ff3b 	b	0xc3c0b720
c3c0ba34:	24a50001 	addiu	a1,a1,1
c3c0ba38:	1000ff7d 	b	0xc3c0b830
c3c0ba3c:	24c4da6c 	addiu	a0,a2,-9620
c3c0ba40:	a0b10000 	sb	s1,0(a1)
c3c0ba44:	91a60021 	lbu	a2,33(t5)
c3c0ba48:	a0a60001 	sb	a2,1(a1)
c3c0ba4c:	1000ff34 	b	0xc3c0b720
c3c0ba50:	24a50002 	addiu	a1,a1,2
c3c0ba54:	00001021 	move	v0,zero
c3c0ba58:	10c00008 	beqz	a2,0xc3c0ba7c
c3c0ba5c:	00000000 	nop
c3c0ba60:	90830000 	lbu	v1,0(a0)
c3c0ba64:	90a20000 	lbu	v0,0(a1)
c3c0ba68:	24c6ffff 	addiu	a2,a2,-1
c3c0ba6c:	00621023 	subu	v0,v1,v0
c3c0ba70:	24840001 	addiu	a0,a0,1
c3c0ba74:	1040fff8 	beqz	v0,0xc3c0ba58
c3c0ba78:	24a50001 	addiu	a1,a1,1
c3c0ba7c:	03e00008 	jr	ra
c3c0ba80:	00000000 	nop
c3c0ba84:	00001021 	move	v0,zero
c3c0ba88:	10c00008 	beqz	a2,0xc3c0baac
c3c0ba8c:	00000000 	nop
c3c0ba90:	90830000 	lbu	v1,0(a0)
c3c0ba94:	90a20000 	lbu	v0,0(a1)
c3c0ba98:	24c6ffff 	addiu	a2,a2,-1
c3c0ba9c:	00621023 	subu	v0,v1,v0
c3c0baa0:	24840001 	addiu	a0,a0,1
c3c0baa4:	1040fff8 	beqz	v0,0xc3c0ba88
c3c0baa8:	24a50001 	addiu	a1,a1,1
c3c0baac:	03e00008 	jr	ra
c3c0bab0:	00000000 	nop
c3c0bab4:	80830000 	lb	v1,0(a0)
c3c0bab8:	1060000b 	beqz	v1,0xc3c0bae8
c3c0babc:	7c052c20 	seb	a1,a1
c3c0bac0:	10000004 	b	0xc3c0bad4
c3c0bac4:	00000000 	nop
c3c0bac8:	80830000 	lb	v1,0(a0)
c3c0bacc:	10600006 	beqz	v1,0xc3c0bae8
c3c0bad0:	00000000 	nop
c3c0bad4:	5465fffc 	bnel	v1,a1,0xc3c0bac8
c3c0bad8:	24840001 	addiu	a0,a0,1
c3c0badc:	00801021 	move	v0,a0
c3c0bae0:	03e00008 	jr	ra
c3c0bae4:	00000000 	nop
c3c0bae8:	1465fffd 	bne	v1,a1,0xc3c0bae0
c3c0baec:	00001021 	move	v0,zero
c3c0baf0:	03e00008 	jr	ra
c3c0baf4:	00801021 	move	v0,a0
c3c0baf8:	90820000 	lbu	v0,0(a0)
c3c0bafc:	90a30000 	lbu	v1,0(a1)
c3c0bb00:	24840001 	addiu	a0,a0,1
c3c0bb04:	10400005 	beqz	v0,0xc3c0bb1c
c3c0bb08:	24a50001 	addiu	a1,a1,1
c3c0bb0c:	5043fffb 	beql	v0,v1,0xc3c0bafc
c3c0bb10:	90820000 	lbu	v0,0(a0)
c3c0bb14:	03e00008 	jr	ra
c3c0bb18:	00431023 	subu	v0,v0,v1
c3c0bb1c:	03e00008 	jr	ra
c3c0bb20:	00031023 	negu	v0,v1
c3c0bb24:	27bdffe8 	addiu	sp,sp,-24
c3c0bb28:	00805021 	move	t2,a0
c3c0bb2c:	afbf0014 	sw	ra,20(sp)
c3c0bb30:	afb00010 	sw	s0,16(sp)
c3c0bb34:	00a02021 	move	a0,a1
c3c0bb38:	01403821 	move	a3,t2
c3c0bb3c:	00a04021 	move	t0,a1
c3c0bb40:	10c0000b 	beqz	a2,0xc3c0bb70
c3c0bb44:	24c3ffff 	addiu	v1,a2,-1
c3c0bb48:	81420000 	lb	v0,0(t2)
c3c0bb4c:	10400009 	beqz	v0,0xc3c0bb74
c3c0bb50:	00ea8023 	subu	s0,a3,t2
c3c0bb54:	2409ffff 	li	t1,-1
c3c0bb58:	2463ffff 	addiu	v1,v1,-1
c3c0bb5c:	10690004 	beq	v1,t1,0xc3c0bb70
c3c0bb60:	24e70001 	addiu	a3,a3,1
c3c0bb64:	80e50000 	lb	a1,0(a3)
c3c0bb68:	54a0fffc 	bnezl	a1,0xc3c0bb5c
c3c0bb6c:	2463ffff 	addiu	v1,v1,-1
c3c0bb70:	00ea8023 	subu	s0,a3,t2
c3c0bb74:	00d03023 	subu	a2,a2,s0
c3c0bb78:	54c00008 	bnezl	a2,0xc3c0bb9c
c3c0bb7c:	90820000 	lbu	v0,0(a0)
c3c0bb80:	0cf02f13 	jal	0xc3c0bc4c
c3c0bb84:	00000000 	nop
c3c0bb88:	00501021 	addu	v0,v0,s0
c3c0bb8c:	8fbf0014 	lw	ra,20(sp)
c3c0bb90:	8fb00010 	lw	s0,16(sp)
c3c0bb94:	03e00008 	jr	ra
c3c0bb98:	27bd0018 	addiu	sp,sp,24
c3c0bb9c:	5040000b 	beqzl	v0,0xc3c0bbcc
c3c0bba0:	01041023 	subu	v0,t0,a0
c3c0bba4:	24030001 	li	v1,1
c3c0bba8:	10c30004 	beq	a2,v1,0xc3c0bbbc
c3c0bbac:	25080001 	addiu	t0,t0,1
c3c0bbb0:	a0e20000 	sb	v0,0(a3)
c3c0bbb4:	24c6ffff 	addiu	a2,a2,-1
c3c0bbb8:	24e70001 	addiu	a3,a3,1
c3c0bbbc:	91020000 	lbu	v0,0(t0)
c3c0bbc0:	1440fff9 	bnez	v0,0xc3c0bba8
c3c0bbc4:	00000000 	nop
c3c0bbc8:	01041023 	subu	v0,t0,a0
c3c0bbcc:	00501021 	addu	v0,v0,s0
c3c0bbd0:	8fbf0014 	lw	ra,20(sp)
c3c0bbd4:	8fb00010 	lw	s0,16(sp)
c3c0bbd8:	27bd0018 	addiu	sp,sp,24
c3c0bbdc:	03e00008 	jr	ra
c3c0bbe0:	a0e00000 	sb	zero,0(a3)
c3c0bbe4:	10c0000e 	beqz	a2,0xc3c0bc20
c3c0bbe8:	00a01821 	move	v1,a1
c3c0bbec:	24c7ffff 	addiu	a3,a2,-1
c3c0bbf0:	10e00009 	beqz	a3,0xc3c0bc18
c3c0bbf4:	00000000 	nop
c3c0bbf8:	90620000 	lbu	v0,0(v1)
c3c0bbfc:	24630001 	addiu	v1,v1,1
c3c0bc00:	a0820000 	sb	v0,0(a0)
c3c0bc04:	1040000c 	beqz	v0,0xc3c0bc38
c3c0bc08:	24840001 	addiu	a0,a0,1
c3c0bc0c:	24e7ffff 	addiu	a3,a3,-1
c3c0bc10:	54e0fffa 	bnezl	a3,0xc3c0bbfc
c3c0bc14:	90620000 	lbu	v0,0(v1)
c3c0bc18:	54c00001 	bnezl	a2,0xc3c0bc20
c3c0bc1c:	a0800000 	sb	zero,0(a0)
c3c0bc20:	90640000 	lbu	a0,0(v1)
c3c0bc24:	1480fffe 	bnez	a0,0xc3c0bc20
c3c0bc28:	24630001 	addiu	v1,v1,1
c3c0bc2c:	00653023 	subu	a2,v1,a1
c3c0bc30:	03e00008 	jr	ra
c3c0bc34:	24c2ffff 	addiu	v0,a2,-1
c3c0bc38:	10e0fff7 	beqz	a3,0xc3c0bc18
c3c0bc3c:	00000000 	nop
c3c0bc40:	00653023 	subu	a2,v1,a1
c3c0bc44:	03e00008 	jr	ra
c3c0bc48:	24c2ffff 	addiu	v0,a2,-1
c3c0bc4c:	80820000 	lb	v0,0(a0)
c3c0bc50:	10000002 	b	0xc3c0bc5c
c3c0bc54:	00801821 	move	v1,a0
c3c0bc58:	80620000 	lb	v0,0(v1)
c3c0bc5c:	5440fffe 	bnezl	v0,0xc3c0bc58
c3c0bc60:	24630001 	addiu	v1,v1,1
c3c0bc64:	03e00008 	jr	ra
c3c0bc68:	00641023 	subu	v0,v1,a0
c3c0bc6c:	00003821 	move	a3,zero
c3c0bc70:	00004021 	move	t0,zero
c3c0bc74:	10c0000c 	beqz	a2,0xc3c0bca8
c3c0bc78:	24c6ffff 	addiu	a2,a2,-1
c3c0bc7c:	90870000 	lbu	a3,0(a0)
c3c0bc80:	90a80000 	lbu	t0,0(a1)
c3c0bc84:	2ce90001 	sltiu	t1,a3,1
c3c0bc88:	00e85026 	xor	t2,a3,t0
c3c0bc8c:	000a102b 	sltu	v0,zero,t2
c3c0bc90:	01221825 	or	v1,t1,v0
c3c0bc94:	24840001 	addiu	a0,a0,1
c3c0bc98:	1060fff6 	beqz	v1,0xc3c0bc74
c3c0bc9c:	24a50001 	addiu	a1,a1,1
c3c0bca0:	03e00008 	jr	ra
c3c0bca4:	00e81023 	subu	v0,a3,t0
c3c0bca8:	03e00008 	jr	ra
c3c0bcac:	00e81023 	subu	v0,a3,t0
c3c0bcb0:	27bdffe0 	addiu	sp,sp,-32
c3c0bcb4:	afb10014 	sw	s1,20(sp)
c3c0bcb8:	afb00010 	sw	s0,16(sp)
c3c0bcbc:	afbf0018 	sw	ra,24(sp)
c3c0bcc0:	00a08021 	move	s0,a1
c3c0bcc4:	0cf02f13 	jal	0xc3c0bc4c
c3c0bcc8:	00808821 	move	s1,a0
c3c0bccc:	00511821 	addu	v1,v0,s1
c3c0bcd0:	7c108420 	seb	s0,s0
c3c0bcd4:	80620000 	lb	v0,0(v1)
c3c0bcd8:	1050000b 	beq	v0,s0,0xc3c0bd08
c3c0bcdc:	8fbf0018 	lw	ra,24(sp)
c3c0bce0:	2463ffff 	addiu	v1,v1,-1
c3c0bce4:	0071202b 	sltu	a0,v1,s1
c3c0bce8:	5080fffb 	beqzl	a0,0xc3c0bcd8
c3c0bcec:	80620000 	lb	v0,0(v1)
c3c0bcf0:	8fbf0018 	lw	ra,24(sp)
c3c0bcf4:	8fb10014 	lw	s1,20(sp)
c3c0bcf8:	8fb00010 	lw	s0,16(sp)
c3c0bcfc:	00001021 	move	v0,zero
c3c0bd00:	03e00008 	jr	ra
c3c0bd04:	27bd0020 	addiu	sp,sp,32
c3c0bd08:	8fb10014 	lw	s1,20(sp)
c3c0bd0c:	8fb00010 	lw	s0,16(sp)
c3c0bd10:	00601021 	move	v0,v1
c3c0bd14:	03e00008 	jr	ra
c3c0bd18:	27bd0020 	addiu	sp,sp,32
c3c0bd1c:	00000000 	nop
c3c0bd20:	00801021 	move	v0,a0
c3c0bd24:	cca00000 	pref	0x0,0(a1)
c3c0bd28:	cc810000 	pref	0x1,0(a0)
c3c0bd2c:	2cca0004 	sltiu	t2,a2,4
c3c0bd30:	30890003 	andi	t1,a0,0x3
c3c0bd34:	cca00010 	pref	0x0,16(a1)
c3c0bd38:	cc810010 	pref	0x1,16(a0)
c3c0bd3c:	15400066 	bnez	t2,0xc3c0bed8
c3c0bd40:	30a80003 	andi	t0,a1,0x3
c3c0bd44:	cca00020 	pref	0x0,32(a1)
c3c0bd48:	cc810020 	pref	0x1,32(a0)
c3c0bd4c:	15200035 	bnez	t1,0xc3c0be24
c3c0bd50:	00000000 	nop
c3c0bd54:	1500003e 	bnez	t0,0xc3c0be50
c3c0bd58:	00064102 	srl	t0,a2,0x4
c3c0bd5c:	11000013 	beqz	t0,0xc3c0bdac
c3c0bd60:	30d8000f 	andi	t8,a2,0xf
c3c0bd64:	cca00030 	pref	0x0,48(a1)
c3c0bd68:	cc810030 	pref	0x1,48(a0)
c3c0bd6c:	00000000 	nop
c3c0bd70:	8ca80000 	lw	t0,0(a1)
c3c0bd74:	8ca90004 	lw	t1,4(a1)
c3c0bd78:	8caa0008 	lw	t2,8(a1)
c3c0bd7c:	8cab000c 	lw	t3,12(a1)
c3c0bd80:	ac880000 	sw	t0,0(a0)
c3c0bd84:	ac890004 	sw	t1,4(a0)
c3c0bd88:	ac8a0008 	sw	t2,8(a0)
c3c0bd8c:	ac8b000c 	sw	t3,12(a0)
c3c0bd90:	20c6fff0 	addi	a2,a2,-16
c3c0bd94:	24a50010 	addiu	a1,a1,16
c3c0bd98:	24840010 	addiu	a0,a0,16
c3c0bd9c:	cca00030 	pref	0x0,48(a1)
c3c0bda0:	cc810030 	pref	0x1,48(a0)
c3c0bda4:	14d8fff2 	bne	a2,t8,0xc3c0bd70
c3c0bda8:	00000000 	nop
c3c0bdac:	10c00057 	beqz	a2,0xc3c0bf0c
c3c0bdb0:	2cc80008 	sltiu	t0,a2,8
c3c0bdb4:	15000009 	bnez	t0,0xc3c0bddc
c3c0bdb8:	30d80003 	andi	t8,a2,0x3
c3c0bdbc:	8ca80000 	lw	t0,0(a1)
c3c0bdc0:	8ca90004 	lw	t1,4(a1)
c3c0bdc4:	20c6fff8 	addi	a2,a2,-8
c3c0bdc8:	20a50008 	addi	a1,a1,8
c3c0bdcc:	ac880000 	sw	t0,0(a0)
c3c0bdd0:	ac890004 	sw	t1,4(a0)
c3c0bdd4:	10c0004d 	beqz	a2,0xc3c0bf0c
c3c0bdd8:	20840008 	addi	a0,a0,8
c3c0bddc:	13060040 	beq	t8,a2,0xc3c0bee0
c3c0bde0:	00000000 	nop
c3c0bde4:	8ca80000 	lw	t0,0(a1)
c3c0bde8:	24a50004 	addiu	a1,a1,4
c3c0bdec:	20c6fffc 	addi	a2,a2,-4
c3c0bdf0:	ac880000 	sw	t0,0(a0)
c3c0bdf4:	1706fffb 	bne	t8,a2,0xc3c0bde4
c3c0bdf8:	24840004 	addiu	a0,a0,4
c3c0bdfc:	10c00043 	beqz	a2,0xc3c0bf0c
c3c0be00:	00864820 	add	t1,a0,a2
c3c0be04:	240a0020 	li	t2,32
c3c0be08:	0006c0c0 	sll	t8,a2,0x3
c3c0be0c:	8ca80000 	lw	t0,0(a1)
c3c0be10:	01585022 	sub	t2,t2,t8
c3c0be14:	01484004 	sllv	t0,t0,t2
c3c0be18:	a928ffff 	swl	t0,-1(t1)
c3c0be1c:	03e00008 	jr	ra
c3c0be20:	00003021 	move	a2,zero
c3c0be24:	98ab0000 	lwr	t3,0(a1)
c3c0be28:	240a0004 	li	t2,4
c3c0be2c:	88ab0003 	lwl	t3,3(a1)
c3c0be30:	01495022 	sub	t2,t2,t1
c3c0be34:	0109c026 	xor	t8,t0,t1
c3c0be38:	b88b0000 	swr	t3,0(a0)
c3c0be3c:	10ca0033 	beq	a2,t2,0xc3c0bf0c
c3c0be40:	00ca3022 	sub	a2,a2,t2
c3c0be44:	008a2020 	add	a0,a0,t2
c3c0be48:	1300ffc3 	beqz	t8,0xc3c0bd58
c3c0be4c:	00aa2820 	add	a1,a1,t2
c3c0be50:	00064102 	srl	t0,a2,0x4
c3c0be54:	cca00030 	pref	0x0,48(a1)
c3c0be58:	11000014 	beqz	t0,0xc3c0beac
c3c0be5c:	30d8000f 	andi	t8,a2,0xf
c3c0be60:	cc800030 	pref	0x0,48(a0)
c3c0be64:	98a80000 	lwr	t0,0(a1)
c3c0be68:	98a90004 	lwr	t1,4(a1)
c3c0be6c:	20c6fff0 	addi	a2,a2,-16
c3c0be70:	88a80003 	lwl	t0,3(a1)
c3c0be74:	88a90007 	lwl	t1,7(a1)
c3c0be78:	98aa0008 	lwr	t2,8(a1)
c3c0be7c:	98ab000c 	lwr	t3,12(a1)
c3c0be80:	88aa000b 	lwl	t2,11(a1)
c3c0be84:	88ab000f 	lwl	t3,15(a1)
c3c0be88:	cca00050 	pref	0x0,80(a1)
c3c0be8c:	20a50010 	addi	a1,a1,16
c3c0be90:	ac880000 	sw	t0,0(a0)
c3c0be94:	ac890004 	sw	t1,4(a0)
c3c0be98:	ac8a0008 	sw	t2,8(a0)
c3c0be9c:	ac8b000c 	sw	t3,12(a0)
c3c0bea0:	cc810050 	pref	0x1,80(a0)
c3c0bea4:	14d8ffef 	bne	a2,t8,0xc3c0be64
c3c0bea8:	20840010 	addi	a0,a0,16
c3c0beac:	10c00017 	beqz	a2,0xc3c0bf0c
c3c0beb0:	30d80003 	andi	t8,a2,0x3
c3c0beb4:	1306000a 	beq	t8,a2,0xc3c0bee0
c3c0beb8:	00000000 	nop
c3c0bebc:	98a80000 	lwr	t0,0(a1)
c3c0bec0:	88a80003 	lwl	t0,3(a1)
c3c0bec4:	20a50004 	addi	a1,a1,4
c3c0bec8:	20c6fffc 	addi	a2,a2,-4
c3c0becc:	ac880000 	sw	t0,0(a0)
c3c0bed0:	14d8fffa 	bne	a2,t8,0xc3c0bebc
c3c0bed4:	20840004 	addi	a0,a0,4
c3c0bed8:	10c0000c 	beqz	a2,0xc3c0bf0c
c3c0bedc:	00000000 	nop
c3c0bee0:	80a80000 	lb	t0,0(a1)
c3c0bee4:	20c6ffff 	addi	a2,a2,-1
c3c0bee8:	10c00008 	beqz	a2,0xc3c0bf0c
c3c0beec:	a0880000 	sb	t0,0(a0)
c3c0bef0:	80a80001 	lb	t0,1(a1)
c3c0bef4:	20c6ffff 	addi	a2,a2,-1
c3c0bef8:	10c00004 	beqz	a2,0xc3c0bf0c
c3c0befc:	a0880001 	sb	t0,1(a0)
c3c0bf00:	80a80002 	lb	t0,2(a1)
c3c0bf04:	20c6ffff 	addi	a2,a2,-1
c3c0bf08:	a0880002 	sb	t0,2(a0)
c3c0bf0c:	03e00008 	jr	ra
c3c0bf10:	00000000 	nop
c3c0bf14:	00000000 	nop
c3c0bf18:	00000000 	nop
c3c0bf1c:	00000000 	nop
c3c0bf20:	10a00004 	beqz	a1,0xc3c0bf34
c3c0bf24:	00801021 	move	v0,a0
c3c0bf28:	30a500ff 	andi	a1,a1,0xff
c3c0bf2c:	7ca57a04 	ins	a1,a1,0x8,0x8
c3c0bf30:	7ca5fc04 	ins	a1,a1,0x10,0x10
c3c0bf34:	2cc80004 	sltiu	t0,a2,4
c3c0bf38:	15000039 	bnez	t0,0xc3c0c020
c3c0bf3c:	30880003 	andi	t0,a0,0x3
c3c0bf40:	11000004 	beqz	t0,0xc3c0bf54
c3c0bf44:	2508fffc 	addiu	t0,t0,-4
c3c0bf48:	b8850000 	swr	a1,0(a0)
c3c0bf4c:	00882023 	subu	a0,a0,t0
c3c0bf50:	00c83021 	addu	a2,a2,t0
c3c0bf54:	34c9003f 	ori	t1,a2,0x3f
c3c0bf58:	3929003f 	xori	t1,t1,0x3f
c3c0bf5c:	11200015 	beqz	t1,0xc3c0bfb4
c3c0bf60:	30c8003c 	andi	t0,a2,0x3c
c3c0bf64:	01244821 	addu	t1,t1,a0
c3c0bf68:	24840040 	addiu	a0,a0,64
c3c0bf6c:	ac85ffc0 	sw	a1,-64(a0)
c3c0bf70:	ac85ffc4 	sw	a1,-60(a0)
c3c0bf74:	ac85ffc8 	sw	a1,-56(a0)
c3c0bf78:	ac85ffcc 	sw	a1,-52(a0)
c3c0bf7c:	ac85ffd0 	sw	a1,-48(a0)
c3c0bf80:	ac85ffd4 	sw	a1,-44(a0)
c3c0bf84:	ac85ffd8 	sw	a1,-40(a0)
c3c0bf88:	ac85ffdc 	sw	a1,-36(a0)
c3c0bf8c:	ac85ffe0 	sw	a1,-32(a0)
c3c0bf90:	ac85ffe4 	sw	a1,-28(a0)
c3c0bf94:	ac85ffe8 	sw	a1,-24(a0)
c3c0bf98:	ac85ffec 	sw	a1,-20(a0)
c3c0bf9c:	ac85fff0 	sw	a1,-16(a0)
c3c0bfa0:	ac85fff4 	sw	a1,-12(a0)
c3c0bfa4:	ac85fff8 	sw	a1,-8(a0)
c3c0bfa8:	ac85fffc 	sw	a1,-4(a0)
c3c0bfac:	1524ffee 	bne	t1,a0,0xc3c0bf68
c3c0bfb0:	00000000 	nop
c3c0bfb4:	3c09c3c1 	lui	t1,0xc3c1
c3c0bfb8:	2529c008 	addiu	t1,t1,-16376
c3c0bfbc:	01284823 	subu	t1,t1,t0
c3c0bfc0:	01200008 	jr	t1
c3c0bfc4:	00882021 	addu	a0,a0,t0
c3c0bfc8:	ac85ffc0 	sw	a1,-64(a0)
c3c0bfcc:	ac85ffc4 	sw	a1,-60(a0)
c3c0bfd0:	ac85ffc8 	sw	a1,-56(a0)
c3c0bfd4:	ac85ffcc 	sw	a1,-52(a0)
c3c0bfd8:	ac85ffd0 	sw	a1,-48(a0)
c3c0bfdc:	ac85ffd4 	sw	a1,-44(a0)
c3c0bfe0:	ac85ffd8 	sw	a1,-40(a0)
c3c0bfe4:	ac85ffdc 	sw	a1,-36(a0)
c3c0bfe8:	ac85ffe0 	sw	a1,-32(a0)
c3c0bfec:	ac85ffe4 	sw	a1,-28(a0)
c3c0bff0:	ac85ffe8 	sw	a1,-24(a0)
c3c0bff4:	ac85ffec 	sw	a1,-20(a0)
c3c0bff8:	ac85fff0 	sw	a1,-16(a0)
c3c0bffc:	ac85fff4 	sw	a1,-12(a0)
c3c0c000:	ac85fff8 	sw	a1,-8(a0)
c3c0c004:	ac85fffc 	sw	a1,-4(a0)
c3c0c008:	30c60003 	andi	a2,a2,0x3
c3c0c00c:	10c00002 	beqz	a2,0xc3c0c018
c3c0c010:	00862021 	addu	a0,a0,a2
c3c0c014:	a885ffff 	swl	a1,-1(a0)
c3c0c018:	03e00008 	jr	ra
c3c0c01c:	00003021 	move	a2,zero
c3c0c020:	10c00004 	beqz	a2,0xc3c0c034
c3c0c024:	00864821 	addu	t1,a0,a2
c3c0c028:	24840001 	addiu	a0,a0,1
c3c0c02c:	1524fffe 	bne	t1,a0,0xc3c0c028
c3c0c030:	a085ffff 	sb	a1,-1(a0)
c3c0c034:	03e00008 	jr	ra
c3c0c038:	00003021 	move	a2,zero
c3c0c03c:	00000000 	nop

c3c0c040 <stub_OSTaskQuery>:
c3c0c040:	3c030001 	lui	v1,0x1
c3c0c044:	3463000d 	ori	v1,v1,0xd
c3c0c048:	0000000c 	syscall	# syscall 0x0001000d OSTaskQuery

c3c0c04c <stub_OSTimeDly>:
c3c0c04c:	3c030001 	lui	v1,0x1
c3c0c050:	34630010 	ori	v1,v1,0x10
c3c0c054:	0000000c 	syscall	# syscall 0x00010010 OSTimeDly

c3c0c058 <stub_OS_Sched>:
c3c0c058:	3c030001 	lui	v1,0x1
c3c0c05c:	34630001 	ori	v1,v1,0x1
c3c0c060:	0000000c 	syscall	# syscall 0x00010001 OS_Sched

c3c0c064 <stub_OSQAccept>:
c3c0c064:	3c030001 	lui	v1,0x1
c3c0c068:	34630014 	ori	v1,v1,0x14
c3c0c06c:	0000000c 	syscall	# syscall 0x00010014 OSQAccept

c3c0c070 <stub_OSQCreate>:
c3c0c070:	3c030001 	lui	v1,0x1
c3c0c074:	34630015 	ori	v1,v1,0x15
c3c0c078:	0000000c 	syscall	# syscall 0x00010015 OSQCreate

c3c0c07c <stub_OSQDel>:
c3c0c07c:	3c030001 	lui	v1,0x1
c3c0c080:	34630016 	ori	v1,v1,0x16
c3c0c084:	0000000c 	syscall	# syscall 0x00010016 OSQDel

c3c0c088 <stub_OSQPend>:
c3c0c088:	3c030001 	lui	v1,0x1
c3c0c08c:	34630018 	ori	v1,v1,0x18
c3c0c090:	0000000c 	syscall	# syscall 0x00010018 OSQPend

c3c0c094 <stub_OSQPostByPrio>:
c3c0c094:	3c030001 	lui	v1,0x1
c3c0c098:	3463001a 	ori	v1,v1,0x1a
c3c0c09c:	0000000c 	syscall	# syscall 0x0001001a OSQPostByPrio

c3c0c0a0 <stub_OSSchedLock>:
c3c0c0a0:	3c030001 	lui	v1,0x1
c3c0c0a4:	34630002 	ori	v1,v1,0x2
c3c0c0a8:	0000000c 	syscall	# syscall 0x00010002 OSSchedLock

c3c0c0ac <stub_OSSemAccept>:
c3c0c0ac:	3c030001 	lui	v1,0x1
c3c0c0b0:	3463001c 	ori	v1,v1,0x1c
c3c0c0b4:	0000000c 	syscall	# syscall 0x0001001c OSSemAccept

c3c0c0b8 <stub_OSSemCreate>:
c3c0c0b8:	3c030001 	lui	v1,0x1
c3c0c0bc:	3463001d 	ori	v1,v1,0x1d
c3c0c0c0:	0000000c 	syscall	# syscall 0x0001001d OSSemCreate

c3c0c0c4 <stub_OSSemDel>:
c3c0c0c4:	3c030001 	lui	v1,0x1
c3c0c0c8:	3463001e 	ori	v1,v1,0x1e
c3c0c0cc:	0000000c 	syscall	# syscall 0x0001001e OSSemDel

c3c0c0d0 <stub_OSSemPend>:
c3c0c0d0:	3c030001 	lui	v1,0x1
c3c0c0d4:	3463001f 	ori	v1,v1,0x1f
c3c0c0d8:	0000000c 	syscall	# syscall 0x0001001f OSSemPend

c3c0c0dc <stub_OSSemPost>:
c3c0c0dc:	3c030001 	lui	v1,0x1
c3c0c0e0:	34630020 	ori	v1,v1,0x20
c3c0c0e4:	0000000c 	syscall	# syscall 0x00010020 OSSemPost

c3c0c0e8 <stub_OSSemQuery>:
c3c0c0e8:	3c030001 	lui	v1,0x1
c3c0c0ec:	34630021 	ori	v1,v1,0x21
c3c0c0f0:	0000000c 	syscall	# syscall 0x00010021 OSSemQuery

c3c0c0f4 <stub_OSSchedUnlock>:
c3c0c0f4:	3c030001 	lui	v1,0x1
c3c0c0f8:	34630003 	ori	v1,v1,0x3
c3c0c0fc:	0000000c 	syscall	# syscall 0x00010003 OSSchedUnlock

c3c0c100 <stub_api_install>:
c3c0c100:	3c030001 	lui	v1,0x1
c3c0c104:	34630028 	ori	v1,v1,0x28
c3c0c108:	0000000c 	syscall	# syscall 0x00010028 api_install

c3c0c10c <stub_api_uninstall>:
c3c0c10c:	3c030001 	lui	v1,0x1
c3c0c110:	34630029 	ori	v1,v1,0x29
c3c0c114:	0000000c 	syscall	# syscall 0x00010029 api_uninstall

c3c0c118 <stub_printf>:
c3c0c118:	3c030001 	lui	v1,0x1
c3c0c11c:	34630032 	ori	v1,v1,0x32
c3c0c120:	0000000c 	syscall	# syscall 0x00010032 printf

c3c0c124 <stub_0001_0005>:
c3c0c124:	3c030001 	lui	v1,0x1
c3c0c128:	34630005 	ori	v1,v1,0x5
c3c0c12c:	0000000c 	syscall	# syscall 0x00010005 OSTaskCreateForLibC

c3c0c130 <stub_malloc>:
c3c0c130:	3c030001 	lui	v1,0x1
c3c0c134:	3463003a 	ori	v1,v1,0x3a
c3c0c138:	0000000c 	syscall	# syscall 0x0001003a malloc

c3c0c13c <stub_free>:
c3c0c13c:	3c030001 	lui	v1,0x1
c3c0c140:	3463003b 	ori	v1,v1,0x3b
c3c0c144:	0000000c 	syscall	# syscall 0x0001003b free

c3c0c148 <stub_realloc>:
c3c0c148:	3c030001 	lui	v1,0x1
c3c0c14c:	3463003e 	ori	v1,v1,0x3e
c3c0c150:	0000000c 	syscall	# syscall 0x0001003e realloc

c3c0c154 <stub_0001_0007>:
c3c0c154:	3c030001 	lui	v1,0x1
c3c0c158:	34630007 	ori	v1,v1,0x7
c3c0c15c:	0000000c 	syscall	# syscall 0x00010007 OSTaskDelForLibC

c3c0c160 <stub_OSTaskChangePrio>:
c3c0c160:	3c030001 	lui	v1,0x1
c3c0c164:	34630009 	ori	v1,v1,0x9
c3c0c168:	0000000c 	syscall	# syscall 0x00010009 OSTaskChangePrio

c3c0c16c <stub_sys_mmap>:
c3c0c16c:	3c030001 	lui	v1,0x1
c3c0c170:	34630062 	ori	v1,v1,0x62
c3c0c174:	0000000c 	syscall	# syscall 0x00010062 sys_mmap

c3c0c178 <stub_sys_munmap>:
c3c0c178:	3c030001 	lui	v1,0x1
c3c0c17c:	34630063 	ori	v1,v1,0x63
c3c0c180:	0000000c 	syscall	# syscall 0x00010063 sys_munmap

c3c0c184 <stub_sys_msync>:
c3c0c184:	3c030001 	lui	v1,0x1
c3c0c188:	34630064 	ori	v1,v1,0x64
c3c0c18c:	0000000c 	syscall	# syscall 0x00010064 sys_msync

c3c0c190 <stub__execve>:
c3c0c190:	3c030001 	lui	v1,0x1
c3c0c194:	34630066 	ori	v1,v1,0x66
c3c0c198:	0000000c 	syscall	# syscall 0x00010066 _execve

c3c0c19c <stub__exit>:
c3c0c19c:	3c030001 	lui	v1,0x1
c3c0c1a0:	34630067 	ori	v1,v1,0x67
c3c0c1a4:	0000000c 	syscall	# syscall 0x00010067 _exit

c3c0c1a8 <stub_sys_shm_open>:
c3c0c1a8:	3c030001 	lui	v1,0x1
c3c0c1ac:	34630068 	ori	v1,v1,0x68
c3c0c1b0:	0000000c 	syscall	# syscall 0x00010068 sys_shm_open

c3c0c1b4 <stub_sys_shm_unlink>:
c3c0c1b4:	3c030001 	lui	v1,0x1
c3c0c1b8:	34630069 	ori	v1,v1,0x69
c3c0c1bc:	0000000c 	syscall	# syscall 0x00010069 sys_shm_unlink

c3c0c1c0 <stub_OSTaskResume>:
c3c0c1c0:	3c030001 	lui	v1,0x1
c3c0c1c4:	3463000a 	ori	v1,v1,0xa
c3c0c1c8:	0000000c 	syscall	# syscall 0x0001000a OSTaskResume

c3c0c1cc <stub_0001_0070>:
c3c0c1cc:	3c030001 	lui	v1,0x1
c3c0c1d0:	34630070 	ori	v1,v1,0x70
c3c0c1d4:	0000000c 	syscall	# syscall 0x00010070 do_gettimeofday

c3c0c1d8 <stub_OSTaskSuspend>:
c3c0c1d8:	3c030001 	lui	v1,0x1
c3c0c1dc:	3463000b 	ori	v1,v1,0xb
c3c0c1e0:	0000000c 	syscall	# syscall 0x0001000b OSTaskSuspend

c3c0c1e4 <stub_os_cpu_store_sr>:
c3c0c1e4:	3c030002 	lui	v1,0x2
c3c0c1e8:	34630001 	ori	v1,v1,0x1
c3c0c1ec:	0000000c 	syscall	# syscall 0x00020001 os_cpu_store_sr

c3c0c1f0 <stub_kmalloc>:
c3c0c1f0:	3c030002 	lui	v1,0x2
c3c0c1f4:	34630023 	ori	v1,v1,0x23
c3c0c1f8:	0000000c 	syscall	# syscall 0x00020023 kmalloc

c3c0c1fc <stub_kfree>:
c3c0c1fc:	3c030002 	lui	v1,0x2
c3c0c200:	34630024 	ori	v1,v1,0x24
c3c0c204:	0000000c 	syscall	# syscall 0x00020024 kfree

c3c0c208 <stub_kernel_sym>:
c3c0c208:	3c030002 	lui	v1,0x2
c3c0c20c:	3463003e 	ori	v1,v1,0x3e
c3c0c210:	0000000c 	syscall	# syscall 0x0002003e kernel_sym
c3c0c214:	3c030002 	lui	v1,0x2
c3c0c218:	0000000c 	syscall	# syscall 0x00020000 os_cpu_save_sr
c3c0c21c:	27bdffe0 	addiu	sp,sp,-32
c3c0c220:	afbf001c 	sw	ra,28(sp)
c3c0c224:	afbe0018 	sw	s8,24(sp)
c3c0c228:	03a0f021 	move	s8,sp
c3c0c22c:	3c02c3c1 	lui	v0,0xc3c1
c3c0c230:	2442e058 	addiu	v0,v0,-8104
c3c0c234:	afc20010 	sw	v0,16(s8)
c3c0c238:	8fc20010 	lw	v0,16(s8)
c3c0c23c:	8c420000 	lw	v0,0(v0)
c3c0c240:	1040000a 	beqz	v0,0xc3c0c26c
c3c0c244:	00000000 	nop
c3c0c248:	8fc20010 	lw	v0,16(s8)
c3c0c24c:	8c420000 	lw	v0,0(v0)
c3c0c250:	0040f809 	jalr	v0
c3c0c254:	00000000 	nop
c3c0c258:	8fc20010 	lw	v0,16(s8)
c3c0c25c:	24420004 	addiu	v0,v0,4
c3c0c260:	afc20010 	sw	v0,16(s8)
c3c0c264:	1000fff4 	b	0xc3c0c238
c3c0c268:	00000000 	nop
c3c0c26c:	03c0e821 	move	sp,s8
c3c0c270:	8fbf001c 	lw	ra,28(sp)
c3c0c274:	8fbe0018 	lw	s8,24(sp)
c3c0c278:	27bd0020 	addiu	sp,sp,32
c3c0c27c:	03e00008 	jr	ra
c3c0c280:	00000000 	nop
c3c0c284:	27bdffe0 	addiu	sp,sp,-32
c3c0c288:	afbf001c 	sw	ra,28(sp)
c3c0c28c:	afbe0018 	sw	s8,24(sp)
c3c0c290:	03a0f021 	move	s8,sp
c3c0c294:	3c02c3c1 	lui	v0,0xc3c1
c3c0c298:	2442e050 	addiu	v0,v0,-8112
c3c0c29c:	afc20010 	sw	v0,16(s8)
c3c0c2a0:	8fc20010 	lw	v0,16(s8)
c3c0c2a4:	8c420000 	lw	v0,0(v0)
c3c0c2a8:	1040000a 	beqz	v0,0xc3c0c2d4
c3c0c2ac:	00000000 	nop
c3c0c2b0:	8fc20010 	lw	v0,16(s8)
c3c0c2b4:	8c420000 	lw	v0,0(v0)
c3c0c2b8:	0040f809 	jalr	v0
c3c0c2bc:	00000000 	nop
c3c0c2c0:	8fc20010 	lw	v0,16(s8)
c3c0c2c4:	24420004 	addiu	v0,v0,4
c3c0c2c8:	afc20010 	sw	v0,16(s8)
c3c0c2cc:	1000fff4 	b	0xc3c0c2a0
c3c0c2d0:	00000000 	nop
c3c0c2d4:	03c0e821 	move	sp,s8
c3c0c2d8:	8fbf001c 	lw	ra,28(sp)
c3c0c2dc:	8fbe0018 	lw	s8,24(sp)
c3c0c2e0:	27bd0020 	addiu	sp,sp,32
c3c0c2e4:	03e00008 	jr	ra
c3c0c2e8:	00000000 	nop
c3c0c2ec:	635f716d 	.word	0x635f716d
c3c0c2f0:	65736f6c 	.word	0x65736f6c
c3c0c2f4:	00000000 	nop
c3c0c2f8:	675f716d 	.word	0x675f716d
c3c0c2fc:	74617465 	jalx	0xc185d194
c3c0c300:	00007274 	teq	zero,zero,0x1c9
c3c0c304:	6f5f716d 	.word	0x6f5f716d
c3c0c308:	006e6570 	tge	v1,t6,0x195
c3c0c30c:	635f716d 	.word	0x635f716d
c3c0c310:	74616572 	jalx	0xc18595c8
c3c0c314:	00000065 	.word	0x65
c3c0c318:	725f716d 	.word	0x725f716d
c3c0c31c:	69656365 	.word	0x69656365
c3c0c320:	00006576 	tne	zero,zero,0x195
c3c0c324:	735f716d 	.word	0x735f716d
c3c0c328:	00646e65 	.word	0x646e65
c3c0c32c:	735f716d 	.word	0x735f716d
c3c0c330:	74617465 	jalx	0xc185d194
c3c0c334:	00007274 	teq	zero,zero,0x1c9
c3c0c338:	745f716d 	jalx	0xc17dc5b4
c3c0c33c:	64656d69 	.word	0x64656d69
c3c0c340:	65636572 	.word	0x65636572
c3c0c344:	00657669 	.word	0x657669
c3c0c348:	745f716d 	jalx	0xc17dc5b4
c3c0c34c:	64656d69 	.word	0x64656d69
c3c0c350:	646e6573 	.word	0x646e6573
c3c0c354:	00000000 	nop
c3c0c358:	755f716d 	jalx	0xc57dc5b4
c3c0c35c:	6e696c6e 	.word	0x6e696c6e
c3c0c360:	0000006b 	.word	0x6b
c3c0c364:	72687470 	.word	0x72687470
c3c0c368:	5f646165 	.word	0x5f646165
c3c0c36c:	646e6f63 	.word	0x646e6f63
c3c0c370:	6f72625f 	.word	0x6f72625f
c3c0c374:	61636461 	.word	0x61636461
c3c0c378:	00007473 	tltu	zero,zero,0x1d1
c3c0c37c:	72687470 	.word	0x72687470
c3c0c380:	5f646165 	.word	0x5f646165
c3c0c384:	646e6f63 	.word	0x646e6f63
c3c0c388:	7365645f 	udi15	k1,a1,t4,0x11
c3c0c38c:	796f7274 	.word	0x796f7274
c3c0c390:	00000000 	nop
c3c0c394:	72687470 	.word	0x72687470
c3c0c398:	5f646165 	.word	0x5f646165
c3c0c39c:	646e6f63 	.word	0x646e6f63
c3c0c3a0:	696e695f 	.word	0x696e695f
c3c0c3a4:	00000074 	teq	zero,zero,0x1
c3c0c3a8:	444e4f43 	.word	0x444e4f43
c3c0c3ac:	00000003 	sra	zero,zero,0x0
c3c0c3b0:	00000000 	nop
c3c0c3b4:	00000000 	nop
c3c0c3b8:	6d657300 	.word	0x6d657300
c3c0c3bc:	7268745f 	udi15	s3,t0,t6,0x11
c3c0c3c0:	00646165 	.word	0x646165
c3c0c3c4:	00000000 	nop
c3c0c3c8:	00000000 	nop
c3c0c3cc:	00000000 	nop
c3c0c3d0:	00000000 	nop
c3c0c3d4:	00000000 	nop
c3c0c3d8:	636f6174 	.word	0x636f6174
c3c0c3dc:	00000000 	nop
c3c0c3e0:	72687470 	.word	0x72687470
c3c0c3e4:	5f646165 	.word	0x5f646165
c3c0c3e8:	646e6f63 	.word	0x646e6f63
c3c0c3ec:	6769735f 	.word	0x6769735f
c3c0c3f0:	006c616e 	.word	0x6c616e
c3c0c3f4:	72687470 	.word	0x72687470
c3c0c3f8:	5f646165 	.word	0x5f646165
c3c0c3fc:	646e6f63 	.word	0x646e6f63
c3c0c400:	6d69745f 	.word	0x6d69745f
c3c0c404:	61776465 	.word	0x61776465
c3c0c408:	00007469 	.word	0x7469
c3c0c40c:	72687470 	.word	0x72687470
c3c0c410:	5f646165 	.word	0x5f646165
c3c0c414:	646e6f63 	.word	0x646e6f63
c3c0c418:	6961775f 	.word	0x6961775f
c3c0c41c:	00000074 	teq	zero,zero,0x1
c3c0c420:	72687470 	.word	0x72687470
c3c0c424:	5f646165 	.word	0x5f646165
c3c0c428:	646e6f63 	.word	0x646e6f63
c3c0c42c:	72747461 	.word	0x72747461
c3c0c430:	7365645f 	udi15	k1,a1,t4,0x11
c3c0c434:	796f7274 	.word	0x796f7274
c3c0c438:	00000000 	nop
c3c0c43c:	72687470 	.word	0x72687470
c3c0c440:	5f646165 	.word	0x5f646165
c3c0c444:	646e6f63 	.word	0x646e6f63
c3c0c448:	72747461 	.word	0x72747461
c3c0c44c:	7465675f 	jalx	0xc1959d7c
c3c0c450:	61687370 	.word	0x61687370
c3c0c454:	00646572 	tlt	v1,a0,0x195
c3c0c458:	72687470 	.word	0x72687470
c3c0c45c:	5f646165 	.word	0x5f646165
c3c0c460:	646e6f63 	.word	0x646e6f63
c3c0c464:	72747461 	.word	0x72747461
c3c0c468:	7465735f 	jalx	0xc195cd7c
c3c0c46c:	61687370 	.word	0x61687370
c3c0c470:	00646572 	tlt	v1,a0,0x195
c3c0c474:	72687470 	.word	0x72687470
c3c0c478:	5f646165 	.word	0x5f646165
c3c0c47c:	6574756d 	.word	0x6574756d
c3c0c480:	65645f78 	.word	0x65645f78
c3c0c484:	6f727473 	.word	0x6f727473
c3c0c488:	00000079 	.word	0x79
c3c0c48c:	72687470 	.word	0x72687470
c3c0c490:	5f646165 	.word	0x5f646165
c3c0c494:	6574756d 	.word	0x6574756d
c3c0c498:	6e695f78 	.word	0x6e695f78
c3c0c49c:	00007469 	.word	0x7469
c3c0c4a0:	4554554d 	bc1any4f	$fcc5,0xc3c219d8
c3c0c4a4:	00010003 	sra	zero,at,0x0
c3c0c4a8:	00000000 	nop
c3c0c4ac:	00000000 	nop
c3c0c4b0:	6d657300 	.word	0x6d657300
c3c0c4b4:	7268745f 	udi15	s3,t0,t6,0x11
c3c0c4b8:	00646165 	.word	0x646165
c3c0c4bc:	00000000 	nop
c3c0c4c0:	00000000 	nop
c3c0c4c4:	00000000 	nop
c3c0c4c8:	00000000 	nop
c3c0c4cc:	00000000 	nop
c3c0c4d0:	ffffffff 	.word	0xffffffff
c3c0c4d4:	6d756174 	.word	0x6d756174
c3c0c4d8:	00000000 	nop
c3c0c4dc:	00000000 	nop
c3c0c4e0:	72687470 	.word	0x72687470
c3c0c4e4:	5f646165 	.word	0x5f646165
c3c0c4e8:	6574756d 	.word	0x6574756d
c3c0c4ec:	6f6c5f78 	.word	0x6f6c5f78
c3c0c4f0:	00006b63 	.word	0x6b63
c3c0c4f4:	72687470 	.word	0x72687470
c3c0c4f8:	5f646165 	.word	0x5f646165
c3c0c4fc:	6574756d 	.word	0x6574756d
c3c0c500:	72745f78 	.word	0x72745f78
c3c0c504:	636f6c79 	.word	0x636f6c79
c3c0c508:	0000006b 	.word	0x6b
c3c0c50c:	72687470 	.word	0x72687470
c3c0c510:	5f646165 	.word	0x5f646165
c3c0c514:	6574756d 	.word	0x6574756d
c3c0c518:	6e755f78 	.word	0x6e755f78
c3c0c51c:	6b636f6c 	.word	0x6b636f6c
c3c0c520:	00000000 	nop
c3c0c524:	72687470 	.word	0x72687470
c3c0c528:	5f646165 	.word	0x5f646165
c3c0c52c:	6574756d 	.word	0x6574756d
c3c0c530:	74746178 	jalx	0xc1d185e0
c3c0c534:	65645f72 	.word	0x65645f72
c3c0c538:	6f727473 	.word	0x6f727473
c3c0c53c:	00000079 	.word	0x79
c3c0c540:	72687470 	.word	0x72687470
c3c0c544:	5f646165 	.word	0x5f646165
c3c0c548:	6574756d 	.word	0x6574756d
c3c0c54c:	74746178 	jalx	0xc1d185e0
c3c0c550:	65675f72 	.word	0x65675f72
c3c0c554:	68737074 	.word	0x68737074
c3c0c558:	64657261 	.word	0x64657261
c3c0c55c:	00000000 	nop
c3c0c560:	72687470 	.word	0x72687470
c3c0c564:	5f646165 	.word	0x5f646165
c3c0c568:	6574756d 	.word	0x6574756d
c3c0c56c:	74746178 	jalx	0xc1d185e0
c3c0c570:	65675f72 	.word	0x65675f72
c3c0c574:	70797474 	.word	0x70797474
c3c0c578:	00000065 	.word	0x65
c3c0c57c:	72687470 	.word	0x72687470
c3c0c580:	5f646165 	.word	0x5f646165
c3c0c584:	6574756d 	.word	0x6574756d
c3c0c588:	74746178 	jalx	0xc1d185e0
c3c0c58c:	65735f72 	.word	0x65735f72
c3c0c590:	68737074 	.word	0x68737074
c3c0c594:	64657261 	.word	0x64657261
c3c0c598:	00000000 	nop
c3c0c59c:	72687470 	.word	0x72687470
c3c0c5a0:	5f646165 	.word	0x5f646165
c3c0c5a4:	6574756d 	.word	0x6574756d
c3c0c5a8:	74746178 	jalx	0xc1d185e0
c3c0c5ac:	65735f72 	.word	0x65735f72
c3c0c5b0:	70797474 	.word	0x70797474
c3c0c5b4:	00000065 	.word	0x65
c3c0c5b8:	72687470 	.word	0x72687470
c3c0c5bc:	5f646165 	.word	0x5f646165
c3c0c5c0:	72747461 	.word	0x72747461
c3c0c5c4:	7365645f 	udi15	k1,a1,t4,0x11
c3c0c5c8:	796f7274 	.word	0x796f7274
c3c0c5cc:	00000000 	nop
c3c0c5d0:	72687470 	.word	0x72687470
c3c0c5d4:	5f646165 	.word	0x5f646165
c3c0c5d8:	72747461 	.word	0x72747461
c3c0c5dc:	7465675f 	jalx	0xc1959d7c
c3c0c5e0:	61746564 	.word	0x61746564
c3c0c5e4:	74736863 	jalx	0xc1cda18c
c3c0c5e8:	00657461 	.word	0x657461
c3c0c5ec:	72687470 	.word	0x72687470
c3c0c5f0:	5f646165 	.word	0x5f646165
c3c0c5f4:	72747461 	.word	0x72747461
c3c0c5f8:	7465675f 	jalx	0xc1959d7c
c3c0c5fc:	65686e69 	.word	0x65686e69
c3c0c600:	73746972 	.word	0x73746972
c3c0c604:	64656863 	.word	0x64656863
c3c0c608:	00000000 	nop
c3c0c60c:	72687470 	.word	0x72687470
c3c0c610:	5f646165 	.word	0x5f646165
c3c0c614:	72747461 	.word	0x72747461
c3c0c618:	7465675f 	jalx	0xc1959d7c
c3c0c61c:	65686373 	.word	0x65686373
c3c0c620:	72617064 	.word	0x72617064
c3c0c624:	00006d61 	.word	0x6d61
c3c0c628:	72687470 	.word	0x72687470
c3c0c62c:	5f646165 	.word	0x5f646165
c3c0c630:	72747461 	.word	0x72747461
c3c0c634:	7465675f 	jalx	0xc1959d7c
c3c0c638:	65686373 	.word	0x65686373
c3c0c63c:	6c6f7064 	.word	0x6c6f7064
c3c0c640:	00796369 	.word	0x796369
c3c0c644:	72687470 	.word	0x72687470
c3c0c648:	5f646165 	.word	0x5f646165
c3c0c64c:	72747461 	.word	0x72747461
c3c0c650:	7465675f 	jalx	0xc1959d7c
c3c0c654:	706f6373 	.word	0x706f6373
c3c0c658:	00000065 	.word	0x65
c3c0c65c:	72687470 	.word	0x72687470
c3c0c660:	5f646165 	.word	0x5f646165
c3c0c664:	72747461 	.word	0x72747461
c3c0c668:	7465675f 	jalx	0xc1959d7c
c3c0c66c:	63617473 	.word	0x63617473
c3c0c670:	0000006b 	.word	0x6b
c3c0c674:	72687470 	.word	0x72687470
c3c0c678:	5f646165 	.word	0x5f646165
c3c0c67c:	72747461 	.word	0x72747461
c3c0c680:	7465675f 	jalx	0xc1959d7c
c3c0c684:	63617473 	.word	0x63617473
c3c0c688:	7a69736b 	.word	0x7a69736b
c3c0c68c:	00000065 	.word	0x65
c3c0c690:	72687470 	.word	0x72687470
c3c0c694:	5f646165 	.word	0x5f646165
c3c0c698:	72747461 	.word	0x72747461
c3c0c69c:	696e695f 	.word	0x696e695f
c3c0c6a0:	00000074 	teq	zero,zero,0x1
c3c0c6a4:	72687470 	.word	0x72687470
c3c0c6a8:	5f646165 	.word	0x5f646165
c3c0c6ac:	72747461 	.word	0x72747461
c3c0c6b0:	7465735f 	jalx	0xc195cd7c
c3c0c6b4:	61746564 	.word	0x61746564
c3c0c6b8:	74736863 	jalx	0xc1cda18c
c3c0c6bc:	00657461 	.word	0x657461
c3c0c6c0:	72687470 	.word	0x72687470
c3c0c6c4:	5f646165 	.word	0x5f646165
c3c0c6c8:	72747461 	.word	0x72747461
c3c0c6cc:	7465735f 	jalx	0xc195cd7c
c3c0c6d0:	65686e69 	.word	0x65686e69
c3c0c6d4:	73746972 	.word	0x73746972
c3c0c6d8:	64656863 	.word	0x64656863
c3c0c6dc:	00000000 	nop
c3c0c6e0:	72687470 	.word	0x72687470
c3c0c6e4:	5f646165 	.word	0x5f646165
c3c0c6e8:	72747461 	.word	0x72747461
c3c0c6ec:	7465735f 	jalx	0xc195cd7c
c3c0c6f0:	65686373 	.word	0x65686373
c3c0c6f4:	72617064 	.word	0x72617064
c3c0c6f8:	00006d61 	.word	0x6d61
c3c0c6fc:	72687470 	.word	0x72687470
c3c0c700:	5f646165 	.word	0x5f646165
c3c0c704:	72747461 	.word	0x72747461
c3c0c708:	7465735f 	jalx	0xc195cd7c
c3c0c70c:	65686373 	.word	0x65686373
c3c0c710:	6c6f7064 	.word	0x6c6f7064
c3c0c714:	00796369 	.word	0x796369
c3c0c718:	72687470 	.word	0x72687470
c3c0c71c:	5f646165 	.word	0x5f646165
c3c0c720:	72747461 	.word	0x72747461
c3c0c724:	7465735f 	jalx	0xc195cd7c
c3c0c728:	706f6373 	.word	0x706f6373
c3c0c72c:	00000065 	.word	0x65
c3c0c730:	72687470 	.word	0x72687470
c3c0c734:	5f646165 	.word	0x5f646165
c3c0c738:	72747461 	.word	0x72747461
c3c0c73c:	7465735f 	jalx	0xc195cd7c
c3c0c740:	63617473 	.word	0x63617473
c3c0c744:	0000006b 	.word	0x6b
c3c0c748:	72687470 	.word	0x72687470
c3c0c74c:	5f646165 	.word	0x5f646165
c3c0c750:	72747461 	.word	0x72747461
c3c0c754:	7465735f 	jalx	0xc195cd7c
c3c0c758:	63617473 	.word	0x63617473
c3c0c75c:	7a69736b 	.word	0x7a69736b
c3c0c760:	00000065 	.word	0x65
c3c0c764:	72687470 	.word	0x72687470
c3c0c768:	5f646165 	.word	0x5f646165
c3c0c76c:	61656c63 	.word	0x61656c63
c3c0c770:	5f70756e 	.word	0x5f70756e
c3c0c774:	68737570 	.word	0x68737570
c3c0c778:	00000000 	nop
c3c0c77c:	65726874 	.word	0x65726874
c3c0c780:	655f6461 	.word	0x655f6461
c3c0c784:	7972746e 	.word	0x7972746e
c3c0c788:	00000000 	nop
c3c0c78c:	72687470 	.word	0x72687470
c3c0c790:	5f646165 	.word	0x5f646165
c3c0c794:	61657263 	.word	0x61657263
c3c0c798:	00006574 	teq	zero,zero,0x195
c3c0c79c:	65726874 	.word	0x65726874
c3c0c7a0:	695f6461 	.word	0x695f6461
c3c0c7a4:	7265736e 	.word	0x7265736e
c3c0c7a8:	6f745f74 	.word	0x6f745f74
c3c0c7ac:	6f72705f 	.word	0x6f72705f
c3c0c7b0:	73736563 	.word	0x73736563
c3c0c7b4:	00000000 	nop
c3c0c7b8:	72687470 	.word	0x72687470
c3c0c7bc:	5f646165 	.word	0x5f646165
c3c0c7c0:	61746564 	.word	0x61746564
c3c0c7c4:	00006863 	.word	0x6863
c3c0c7c8:	72687470 	.word	0x72687470
c3c0c7cc:	5f646165 	.word	0x5f646165
c3c0c7d0:	74697865 	jalx	0xc1a5e194
c3c0c7d4:	00000000 	nop
c3c0c7d8:	72687470 	.word	0x72687470
c3c0c7dc:	5f646165 	.word	0x5f646165
c3c0c7e0:	73746567 	.word	0x73746567
c3c0c7e4:	64656863 	.word	0x64656863
c3c0c7e8:	61726170 	.word	0x61726170
c3c0c7ec:	0000006d 	.word	0x6d
c3c0c7f0:	72687470 	.word	0x72687470
c3c0c7f4:	5f646165 	.word	0x5f646165
c3c0c7f8:	73746567 	.word	0x73746567
c3c0c7fc:	69636570 	.word	0x69636570
c3c0c800:	00636966 	.word	0x636966
c3c0c804:	72687470 	.word	0x72687470
c3c0c808:	5f646165 	.word	0x5f646165
c3c0c80c:	6e696f6a 	.word	0x6e696f6a
c3c0c810:	00000000 	nop
c3c0c814:	72687470 	.word	0x72687470
c3c0c818:	5f646165 	.word	0x5f646165
c3c0c81c:	5f79656b 	.word	0x5f79656b
c3c0c820:	61657263 	.word	0x61657263
c3c0c824:	00006574 	teq	zero,zero,0x195
c3c0c828:	72687470 	.word	0x72687470
c3c0c82c:	5f646165 	.word	0x5f646165
c3c0c830:	5f79656b 	.word	0x5f79656b
c3c0c834:	656c6564 	.word	0x656c6564
c3c0c838:	00006574 	teq	zero,zero,0x195
c3c0c83c:	72687470 	.word	0x72687470
c3c0c840:	5f646165 	.word	0x5f646165
c3c0c844:	73746573 	.word	0x73746573
c3c0c848:	64656863 	.word	0x64656863
c3c0c84c:	61726170 	.word	0x61726170
c3c0c850:	0000006d 	.word	0x6d
c3c0c854:	72687470 	.word	0x72687470
c3c0c858:	5f646165 	.word	0x5f646165
c3c0c85c:	73746573 	.word	0x73746573
c3c0c860:	64656863 	.word	0x64656863
c3c0c864:	6f697270 	.word	0x6f697270
c3c0c868:	00000000 	nop
c3c0c86c:	72687470 	.word	0x72687470
c3c0c870:	5f646165 	.word	0x5f646165
c3c0c874:	73746573 	.word	0x73746573
c3c0c878:	69636570 	.word	0x69636570
c3c0c87c:	00636966 	.word	0x636966
c3c0c880:	5f6d6573 	.word	0x5f6d6573
c3c0c884:	736f6c63 	.word	0x736f6c63
c3c0c888:	00000065 	.word	0x65
c3c0c88c:	5f6d6573 	.word	0x5f6d6573
c3c0c890:	74736564 	jalx	0xc1cd9590
c3c0c894:	00796f72 	tlt	v1,t9,0x1bd
c3c0c898:	5f6d6573 	.word	0x5f6d6573
c3c0c89c:	76746567 	jalx	0xc9d1959c
c3c0c8a0:	65756c61 	.word	0x65756c61
c3c0c8a4:	00000000 	nop
c3c0c8a8:	5f6d6573 	.word	0x5f6d6573
c3c0c8ac:	74696e69 	jalx	0xc1a5b9a4
c3c0c8b0:	00000000 	nop
c3c0c8b4:	5f6d6573 	.word	0x5f6d6573
c3c0c8b8:	6e65706f 	.word	0x6e65706f
c3c0c8bc:	00000000 	nop
c3c0c8c0:	5f6d6573 	.word	0x5f6d6573
c3c0c8c4:	74736f70 	jalx	0xc1cdbdc0
c3c0c8c8:	00000000 	nop
c3c0c8cc:	5f6d6573 	.word	0x5f6d6573
c3c0c8d0:	656d6974 	.word	0x656d6974
c3c0c8d4:	69617764 	.word	0x69617764
c3c0c8d8:	00000074 	teq	zero,zero,0x1
c3c0c8dc:	5f6d6573 	.word	0x5f6d6573
c3c0c8e0:	77797274 	jalx	0xcde5c9d0
c3c0c8e4:	00746961 	.word	0x746961
c3c0c8e8:	5f6d6573 	.word	0x5f6d6573
c3c0c8ec:	696c6e75 	.word	0x696c6e75
c3c0c8f0:	00006b6e 	.word	0x6b6e
c3c0c8f4:	5f6d6573 	.word	0x5f6d6573
c3c0c8f8:	74696177 	jalx	0xc1a585dc
c3c0c8fc:	00000000 	nop
c3c0c900:	636f6c63 	.word	0x636f6c63
c3c0c904:	65675f6b 	.word	0x65675f6b
c3c0c908:	6d697474 	.word	0x6d697474
c3c0c90c:	00000065 	.word	0x65
c3c0c910:	6f6e616e 	.word	0x6f6e616e
c3c0c914:	65656c73 	.word	0x65656c73
c3c0c918:	00000070 	tge	zero,zero,0x1
c3c0c91c:	6e5f736e 	.word	0x6e5f736e
c3c0c920:	6e5f7765 	.word	0x6e5f7765
c3c0c924:	0065646f 	.word	0x65646f
c3c0c928:	656b5f5f 	.word	0x656b5f5f
c3c0c92c:	6c656e72 	.word	0x6c656e72
c3c0c930:	7465675f 	jalx	0xc1959d7c
c3c0c934:	6469705f 	.word	0x6469705f
c3c0c938:	00000000 	nop
c3c0c93c:	656b5f5f 	.word	0x656b5f5f
c3c0c940:	6c656e72 	.word	0x6c656e72
c3c0c944:	736e695f 	udi15	k1,t6,t5,0x5
c3c0c948:	5f747265 	.word	0x5f747265
c3c0c94c:	5f627573 	.word	0x5f627573
c3c0c950:	705f6f74 	.word	0x705f6f74
c3c0c954:	6e657261 	.word	0x6e657261
c3c0c958:	00000074 	teq	zero,zero,0x1
c3c0c95c:	656b5f5f 	.word	0x656b5f5f
c3c0c960:	6c656e72 	.word	0x6c656e72
c3c0c964:	6d65725f 	.word	0x6d65725f
c3c0c968:	5f65766f 	.word	0x5f65766f
c3c0c96c:	5f627573 	.word	0x5f627573
c3c0c970:	6d6f7266 	.word	0x6d6f7266
c3c0c974:	7261705f 	udi15	s3,at,t6,0x1
c3c0c978:	00746e65 	.word	0x746e65
c3c0c97c:	656b5f5f 	.word	0x656b5f5f
c3c0c980:	6c656e72 	.word	0x6c656e72
c3c0c984:	6c65725f 	.word	0x6c65725f
c3c0c988:	65736165 	.word	0x65736165
c3c0c98c:	6469705f 	.word	0x6469705f
c3c0c990:	00000000 	nop
c3c0c994:	656b5f5f 	.word	0x656b5f5f
c3c0c998:	6c656e72 	.word	0x6c656e72
c3c0c99c:	7465675f 	jalx	0xc1959d7c
c3c0c9a0:	6469745f 	.word	0x6469745f
c3c0c9a4:	00000000 	nop
c3c0c9a8:	656b5f5f 	.word	0x656b5f5f
c3c0c9ac:	6c656e72 	.word	0x6c656e72
c3c0c9b0:	6c65725f 	.word	0x6c65725f
c3c0c9b4:	65736165 	.word	0x65736165
c3c0c9b8:	6469745f 	.word	0x6469745f
c3c0c9bc:	00000000 	nop
c3c0c9c0:	72656b5f 	udi15	s3,a1,t5,0xd
c3c0c9c4:	5f6c656e 	.word	0x5f6c656e
c3c0c9c8:	656e6e69 	.word	0x656e6e69
c3c0c9cc:	65675f72 	.word	0x65675f72
c3c0c9d0:	79735f74 	.word	0x79735f74
c3c0c9d4:	69727073 	.word	0x69727073
c3c0c9d8:	0000006f 	.word	0x6f
c3c0c9dc:	72656b5f 	udi15	s3,a1,t5,0xd
c3c0c9e0:	5f6c656e 	.word	0x5f6c656e
c3c0c9e4:	6f6c6c61 	.word	0x6f6c6c61
c3c0c9e8:	79735f63 	ld.d	$w29,2968(t3)
c3c0c9ec:	69727073 	.word	0x69727073
c3c0c9f0:	0000006f 	.word	0x6f
c3c0c9f4:	72656b5f 	udi15	s3,a1,t5,0xd
c3c0c9f8:	5f6c656e 	.word	0x5f6c656e
c3c0c9fc:	65657266 	.word	0x65657266
c3c0ca00:	7379735f 	udi15	k1,t9,t6,0xd
c3c0ca04:	6f697270 	.word	0x6f697270
c3c0ca08:	00000000 	nop
c3c0ca0c:	72656b5f 	udi15	s3,a1,t5,0xd
c3c0ca10:	5f6c656e 	.word	0x5f6c656e
c3c0ca14:	61766e69 	.word	0x61766e69
c3c0ca18:	5f64696c 	.word	0x5f64696c
c3c0ca1c:	70737973 	.word	0x70737973
c3c0ca20:	006f6972 	tlt	v1,t7,0x1a5
c3c0ca24:	72656b5f 	udi15	s3,a1,t5,0xd
c3c0ca28:	5f6c656e 	.word	0x5f6c656e
c3c0ca2c:	6e616863 	.word	0x6e616863
c3c0ca30:	735f6567 	.word	0x735f6567
c3c0ca34:	72707379 	.word	0x72707379
c3c0ca38:	00006f69 	.word	0x6f69
c3c0ca3c:	78657461 	ld.h	$w17,202(t6)
c3c0ca40:	00007469 	.word	0x7469
c3c0ca44:	63657865 	.word	0x63657865
c3c0ca48:	0000006c 	.word	0x6c
c3c0ca4c:	63657865 	.word	0x63657865
c3c0ca50:	00000076 	tne	zero,zero,0x1
c3c0ca54:	63657865 	.word	0x63657865
c3c0ca58:	00007076 	tne	zero,zero,0x1c1
c3c0ca5c:	74697865 	jalx	0xc1a5e194
c3c0ca60:	00000000 	nop
c3c0ca64:	74696177 	jalx	0xc1a585dc
c3c0ca68:	00646970 	tge	v1,a0,0x1a5
c3c0ca6c:	656b5f5f 	.word	0x656b5f5f
c3c0ca70:	6c656e72 	.word	0x6c656e72
c3c0ca74:	6c65725f 	.word	0x6c65725f
c3c0ca78:	65736165 	.word	0x65736165
c3c0ca7c:	766e655f 	jalx	0xc9b9957c
c3c0ca80:	00000070 	tge	zero,zero,0x1
c3c0ca84:	7075645f 	udi15	v1,s5,t4,0x11
c3c0ca88:	7274735f 	udi15	s3,s4,t6,0xd
c3c0ca8c:	7272615f 	udi15	s3,s2,t4,0x5
c3c0ca90:	00007961 	.word	0x7961
c3c0ca94:	656b5f5f 	.word	0x656b5f5f
c3c0ca98:	6c656e72 	.word	0x6c656e72
c3c0ca9c:	7465735f 	jalx	0xc195cd7c
c3c0caa0:	766e655f 	jalx	0xc9b9957c
c3c0caa4:	00000070 	tge	zero,zero,0x1
c3c0caa8:	68745f5f 	.word	0x68745f5f
c3c0caac:	64616572 	.word	0x64616572
c3c0cab0:	6570735f 	.word	0x6570735f
c3c0cab4:	6c616963 	.word	0x6c616963
c3c0cab8:	00000000 	nop
c3c0cabc:	6e69665f 	.word	0x6e69665f
c3c0cac0:	766e6564 	jalx	0xc9b99590
c3c0cac4:	0000725f 	.word	0x725f
c3c0cac8:	6572665f 	.word	0x6572665f
c3c0cacc:	72705f65 	.word	0x72705f65
c3c0cad0:	7365636f 	.word	0x7365636f
c3c0cad4:	74735f73 	jalx	0xc1cd7dcc
c3c0cad8:	5f6b6361 	.word	0x5f6b6361
c3c0cadc:	6f697270 	.word	0x6f697270
c3c0cae0:	6b61625f 	.word	0x6b61625f
c3c0cae4:	00000065 	.word	0x65
c3c0cae8:	7465675f 	jalx	0xc1959d7c
c3c0caec:	74756f5f 	jalx	0xc1d5bd7c
c3c0caf0:	6f72705f 	.word	0x6f72705f
c3c0caf4:	73736563 	.word	0x73736563
c3c0caf8:	656c635f 	.word	0x656c635f
c3c0cafc:	70756e61 	.word	0x70756e61
c3c0cb00:	00000000 	nop
c3c0cb04:	6f72705f 	.word	0x6f72705f
c3c0cb08:	73736563 	.word	0x73736563
c3c0cb0c:	5f6f645f 	.word	0x5f6f645f
c3c0cb10:	61656c63 	.word	0x61656c63
c3c0cb14:	0070756e 	.word	0x70756e
c3c0cb18:	7375705f 	udi15	k1,s5,t6,0x1
c3c0cb1c:	6f745f68 	.word	0x6f745f68
c3c0cb20:	6174735f 	.word	0x6174735f
c3c0cb24:	00006b63 	.word	0x6b63
c3c0cb28:	7475705f 	jalx	0xc1d5c17c
c3c0cb2c:	5f6f745f 	.word	0x5f6f745f
c3c0cb30:	636f7270 	.word	0x636f7270
c3c0cb34:	5f737365 	.word	0x5f737365
c3c0cb38:	61656c63 	.word	0x61656c63
c3c0cb3c:	0070756e 	.word	0x70756e
c3c0cb40:	7475705f 	jalx	0xc1d5c17c
c3c0cb44:	5f766e65 	.word	0x5f766e65
c3c0cb48:	00000072 	tlt	zero,zero,0x1
c3c0cb4c:	7661735f 	jalx	0xc985cd7c
c3c0cb50:	74735f65 	jalx	0xc1cd7d94
c3c0cb54:	5f6b6361 	.word	0x5f6b6361
c3c0cb58:	6f697270 	.word	0x6f697270
c3c0cb5c:	5f6f745f 	.word	0x5f6f745f
c3c0cb60:	636f7270 	.word	0x636f7270
c3c0cb64:	00737365 	.word	0x737365
c3c0cb68:	7465735f 	jalx	0xc195cd7c
c3c0cb6c:	5f766e65 	.word	0x5f766e65
c3c0cb70:	00000072 	tlt	zero,zero,0x1
c3c0cb74:	7268745f 	udi15	s3,t0,t6,0x11
c3c0cb78:	5f646165 	.word	0x5f646165
c3c0cb7c:	6c6c696b 	.word	0x6c6c696b
c3c0cb80:	00000000 	nop
c3c0cb84:	7268745f 	udi15	s3,t0,t6,0x11
c3c0cb88:	5f646165 	.word	0x5f646165
c3c0cb8c:	6f6d6572 	.word	0x6f6d6572
c3c0cb90:	665f6576 	.word	0x665f6576
c3c0cb94:	5f6d6f72 	.word	0x5f6d6f72
c3c0cb98:	636f7270 	.word	0x636f7270
c3c0cb9c:	00737365 	.word	0x737365
c3c0cba0:	736e755f 	udi15	k1,t6,t6,0x15
c3c0cba4:	6e657465 	.word	0x6e657465
c3c0cba8:	00725f76 	tne	v1,s2,0x17d
c3c0cbac:	6c6c696b 	.word	0x6c6c696b
c3c0cbb0:	00000000 	nop
c3c0cbb4:	00000007 	srav	zero,zero,zero
c3c0cbb8:	00000008 	jr	zero
c3c0cbbc:	00000005 	lsa	zero,zero,zero,0x1
c3c0cbc0:	00000005 	lsa	zero,zero,zero,0x1
c3c0cbc4:	00000003 	sra	zero,zero,0x0
c3c0cbc8:	00000004 	sllv	zero,zero,zero
c3c0cbcc:	00000004 	sllv	zero,zero,zero
c3c0cbd0:	00000006 	srlv	zero,zero,zero
c3c0cbd4:	00000009 	jalr	zero,zero
c3c0cbd8:	00000007 	srav	zero,zero,zero
c3c0cbdc:	00000008 	jr	zero
c3c0cbe0:	00000008 	jr	zero
c3c0cbe4:	c3c0d8f8 	ll	zero,-9992(s8)
c3c0cbe8:	c3c0d900 	ll	zero,-9984(s8)
c3c0cbec:	c3c0d90c 	ll	zero,-9972(s8)
c3c0cbf0:	c3c0d914 	ll	zero,-9964(s8)
c3c0cbf4:	c3c0d91c 	ll	zero,-9956(s8)
c3c0cbf8:	c3c0d920 	ll	zero,-9952(s8)
c3c0cbfc:	c3c0d928 	ll	zero,-9944(s8)
c3c0cc00:	c3c0d930 	ll	zero,-9936(s8)
c3c0cc04:	c3c0d938 	ll	zero,-9928(s8)
c3c0cc08:	c3c0d944 	ll	zero,-9916(s8)
c3c0cc0c:	c3c0d94c 	ll	zero,-9908(s8)
c3c0cc10:	c3c0d958 	ll	zero,-9896(s8)
c3c0cc14:	00000006 	srlv	zero,zero,zero
c3c0cc18:	00000006 	srlv	zero,zero,zero
c3c0cc1c:	00000007 	srav	zero,zero,zero
c3c0cc20:	00000009 	jalr	zero,zero
c3c0cc24:	00000008 	jr	zero
c3c0cc28:	00000006 	srlv	zero,zero,zero
c3c0cc2c:	00000008 	jr	zero
c3c0cc30:	c3c0d964 	ll	zero,-9884(s8)
c3c0cc34:	c3c0d96c 	ll	zero,-9876(s8)
c3c0cc38:	c3c0d974 	ll	zero,-9868(s8)
c3c0cc3c:	c3c0d97c 	ll	zero,-9860(s8)
c3c0cc40:	c3c0d988 	ll	zero,-9848(s8)
c3c0cc44:	c3c0d994 	ll	zero,-9836(s8)
c3c0cc48:	c3c0d99c 	ll	zero,-9828(s8)
c3c0cc4c:	c3c0af04 	ll	zero,-20732(s8)
c3c0cc50:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc54:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc58:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc5c:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc60:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc64:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc68:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc6c:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc70:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc74:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc78:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc7c:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc80:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc84:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc88:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc8c:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc90:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc94:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc98:	c3c0a788 	ll	zero,-22648(s8)
c3c0cc9c:	c3c0a788 	ll	zero,-22648(s8)
c3c0cca0:	c3c0a788 	ll	zero,-22648(s8)
c3c0cca4:	c3c0a788 	ll	zero,-22648(s8)
c3c0cca8:	c3c0a788 	ll	zero,-22648(s8)
c3c0ccac:	c3c0a788 	ll	zero,-22648(s8)
c3c0ccb0:	c3c0a788 	ll	zero,-22648(s8)
c3c0ccb4:	c3c0a788 	ll	zero,-22648(s8)
c3c0ccb8:	c3c0a788 	ll	zero,-22648(s8)
c3c0ccbc:	c3c0ae8c 	ll	zero,-20852(s8)
c3c0ccc0:	c3c0ae14 	ll	zero,-20972(s8)
c3c0ccc4:	c3c0a788 	ll	zero,-22648(s8)
c3c0ccc8:	c3c0a788 	ll	zero,-22648(s8)
c3c0cccc:	c3c0a788 	ll	zero,-22648(s8)
c3c0ccd0:	c3c0a788 	ll	zero,-22648(s8)
c3c0ccd4:	c3c0a788 	ll	zero,-22648(s8)
c3c0ccd8:	c3c0aa30 	ll	zero,-21968(s8)
c3c0ccdc:	c3c0a9ac 	ll	zero,-22100(s8)
c3c0cce0:	c3c0a788 	ll	zero,-22648(s8)
c3c0cce4:	c3c0a788 	ll	zero,-22648(s8)
c3c0cce8:	c3c0a788 	ll	zero,-22648(s8)
c3c0ccec:	c3c0adf8 	ll	zero,-21000(s8)
c3c0ccf0:	c3c0a788 	ll	zero,-22648(s8)
c3c0ccf4:	c3c0a788 	ll	zero,-22648(s8)
c3c0ccf8:	c3c0a788 	ll	zero,-22648(s8)
c3c0ccfc:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd00:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd04:	c3c0addc 	ll	zero,-21028(s8)
c3c0cd08:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd0c:	c3c0ad94 	ll	zero,-21100(s8)
c3c0cd10:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd14:	c3c0ad40 	ll	zero,-21184(s8)
c3c0cd18:	c3c0ad00 	ll	zero,-21248(s8)
c3c0cd1c:	c3c0a758 	ll	zero,-22696(s8)
c3c0cd20:	c3c0ac74 	ll	zero,-21388(s8)
c3c0cd24:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd28:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd2c:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd30:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd34:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd38:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd3c:	c3c0ac20 	ll	zero,-21472(s8)
c3c0cd40:	c3c0aaa0 	ll	zero,-21856(s8)
c3c0cd44:	c3c0ab3c 	ll	zero,-21700(s8)
c3c0cd48:	c3c0ab18 	ll	zero,-21736(s8)
c3c0cd4c:	c3c0aaf4 	ll	zero,-21772(s8)
c3c0cd50:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd54:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd58:	c3c0aaa0 	ll	zero,-21856(s8)
c3c0cd5c:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd60:	c3c0aa6c 	ll	zero,-21908(s8)
c3c0cd64:	c3c0aa30 	ll	zero,-21968(s8)
c3c0cd68:	c3c0a9ac 	ll	zero,-22100(s8)
c3c0cd6c:	c3c0a984 	ll	zero,-22140(s8)
c3c0cd70:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd74:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd78:	c3c0a940 	ll	zero,-22208(s8)
c3c0cd7c:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd80:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd84:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd88:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd8c:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd90:	c3c0a788 	ll	zero,-22648(s8)
c3c0cd94:	c3c0a910 	ll	zero,-22256(s8)
c3c0cd98:	c3c0a844 	ll	zero,-22460(s8)
c3c0cd9c:	c3c0a7c8 	ll	zero,-22584(s8)

c3c0cda0 <libc_sys_api_table>:
c3c0cda0:	00000000 	nop
c3c0cda4:	00000001 	movf	zero,zero,$fcc0
c3c0cda8:	00000002 	srl	zero,zero,0x0
c3c0cdac:	00000003 	sra	zero,zero,0x0
c3c0cdb0:	c3c06bc0 	ll	zero,27584(s8)
c3c0cdb4:	c3c07170 	ll	zero,29040(s8)
c3c0cdb8:	c3c06f14 	ll	zero,28436(s8)
c3c0cdbc:	c3c07314 	ll	zero,29460(s8)
c3c0cdc0:	c3c074a4 	ll	zero,29860(s8)
c3c0cdc4:	c3c076bc 	ll	zero,30396(s8)
c3c0cdc8:	c3c07710 	ll	zero,30480(s8)
c3c0cdcc:	c3c0783c 	ll	zero,30780(s8)
c3c0cdd0:	c3c07868 	ll	zero,30824(s8)
c3c0cdd4:	c3c07df4 	ll	zero,32244(s8)
c3c0cdd8:	c3c0761c 	ll	zero,30236(s8)
c3c0cddc:	c3c08428 	ll	zero,-31704(s8)
c3c0cde0:	c3c08244 	ll	zero,-32188(s8)
c3c0cde4:	c3c08300 	ll	zero,-32000(s8)
c3c0cde8:	c3c0834c 	ll	zero,-31924(s8)
c3c0cdec:	c3c08394 	ll	zero,-31852(s8)
c3c0cdf0:	c3c0847c 	ll	zero,-31620(s8)
c3c0cdf4:	c3c0a3c8 	ll	zero,-23608(s8)
c3c0cdf8:	c3c08978 	ll	zero,-30344(s8)
c3c0cdfc:	c3c08a04 	ll	zero,-30204(s8)
c3c0ce00:	c3c08a14 	ll	zero,-30188(s8)
c3c0ce04:	c3c08954 	ll	zero,-30380(s8)
c3c0ce08:	c3c08980 	ll	zero,-30336(s8)
c3c0ce0c:	c3c0898c 	ll	zero,-30324(s8)
c3c0ce10:	c3c089d8 	ll	zero,-30248(s8)
c3c0ce14:	c3c0913c 	ll	zero,-28356(s8)
c3c0ce18:	c3c08e78 	ll	zero,-29064(s8)
c3c0ce1c:	0000001f 	.word	0x1f
c3c0ce20:	c3c09934 	ll	zero,-26316(s8)
c3c0ce24:	c3c0985c 	ll	zero,-26532(s8)
c3c0ce28:	c3c092b8 	ll	zero,-27976(s8)
c3c0ce2c:	c3c08e40 	ll	zero,-29120(s8)
c3c0ce30:	c3c08e70 	ll	zero,-29072(s8)
c3c0ce34:	c3c08e20 	ll	zero,-29152(s8)
c3c0ce38:	c3c092dc 	ll	zero,-27940(s8)
c3c0ce3c:	c3c06f94 	ll	zero,28564(s8)
c3c0ce40:	c3c07054 	ll	zero,28756(s8)
c3c0ce44:	c3c099b8 	ll	zero,-26184(s8)
c3c0ce48:	c3c09734 	ll	zero,-26828(s8)
c3c0ce4c:	0000002b 	sltu	zero,zero,zero
c3c0ce50:	0000002c 	.word	0x2c
c3c0ce54:	0000002d 	.word	0x2d
c3c0ce58:	0000002e 	.word	0x2e
c3c0ce5c:	0000002f 	.word	0x2f
c3c0ce60:	c3c0045c 	ll	zero,1116(s8)
c3c0ce64:	c3c001c8 	ll	zero,456(s8)
c3c0ce68:	c3c015cc 	ll	zero,5580(s8)
c3c0ce6c:	c3c00bd0 	ll	zero,3024(s8)
c3c0ce70:	c3c01298 	ll	zero,4760(s8)
c3c0ce74:	c3c0099c 	ll	zero,2460(s8)
c3c0ce78:	c3c00fd0 	ll	zero,4048(s8)
c3c0ce7c:	c3c00e6c 	ll	zero,3692(s8)
c3c0ce80:	c3c0034c 	ll	zero,844(s8)
c3c0ce84:	00000039 	.word	0x39
c3c0ce88:	0000003a 	.word	0x3a
c3c0ce8c:	0000003b 	.word	0x3b
c3c0ce90:	0000003c 	.word	0x3c
c3c0ce94:	0000003d 	.word	0x3d
c3c0ce98:	0000003e 	.word	0x3e
c3c0ce9c:	0000003f 	.word	0x3f
c3c0cea0:	c3c01a14 	ll	zero,6676(s8)
c3c0cea4:	c3c01920 	ll	zero,6432(s8)
c3c0cea8:	c3c02014 	ll	zero,8212(s8)
c3c0ceac:	c3c01db8 	ll	zero,7608(s8)
c3c0ceb0:	c3c01c5c 	ll	zero,7260(s8)
c3c0ceb4:	c3c017bc 	ll	zero,6076(s8)
c3c0ceb8:	c3c02308 	ll	zero,8968(s8)
c3c0cebc:	c3c02214 	ll	zero,8724(s8)
c3c0cec0:	c3c0227c 	ll	zero,8828(s8)
c3c0cec4:	c3c0232c 	ll	zero,9004(s8)
c3c0cec8:	0000004a 	.word	0x4a
c3c0cecc:	0000004b 	.word	0x4b
c3c0ced0:	0000004c 	syscall	0x1
c3c0ced4:	0000004d 	break	0x0,0x1
c3c0ced8:	0000004e 	.word	0x4e
c3c0cedc:	0000004f 	sync	0x1
c3c0cee0:	c3c02884 	ll	zero,10372(s8)
c3c0cee4:	c3c027b0 	ll	zero,10160(s8)
c3c0cee8:	c3c02abc 	ll	zero,10940(s8)
c3c0ceec:	c3c02ce0 	ll	zero,11488(s8)
c3c0cef0:	c3c02ee4 	ll	zero,12004(s8)
c3c0cef4:	c3c03264 	ll	zero,12900(s8)
c3c0cef8:	c3c030c4 	ll	zero,12484(s8)
c3c0cefc:	c3c0328c 	ll	zero,12940(s8)
c3c0cf00:	c3c0312c 	ll	zero,12588(s8)
c3c0cf04:	c3c03320 	ll	zero,13088(s8)
c3c0cf08:	c3c031b8 	ll	zero,12728(s8)
c3c0cf0c:	0000005b 	.word	0x5b
c3c0cf10:	0000005c 	.word	0x5c
c3c0cf14:	c3c04828 	ll	zero,18472(s8)
c3c0cf18:	c3c04e8c 	ll	zero,20108(s8)
c3c0cf1c:	c3c04fd4 	ll	zero,20436(s8)
c3c0cf20:	c3c03ff4 	ll	zero,16372(s8)
c3c0cf24:	c3c044bc 	ll	zero,17596(s8)
c3c0cf28:	c3c044b0 	ll	zero,17584(s8)
c3c0cf2c:	c3c04e5c 	ll	zero,20060(s8)
c3c0cf30:	c3c04a64 	ll	zero,19044(s8)
c3c0cf34:	c3c0440c 	ll	zero,17420(s8)
c3c0cf38:	c3c0a5d0 	ll	zero,-23088(s8)
c3c0cf3c:	c3c04dfc 	ll	zero,19964(s8)
c3c0cf40:	c3c04be4 	ll	zero,19428(s8)
c3c0cf44:	c3c04d0c 	ll	zero,19724(s8)
c3c0cf48:	c3c0491c 	ll	zero,18716(s8)
c3c0cf4c:	c3c05298 	ll	zero,21144(s8)
c3c0cf50:	c3c03e8c 	ll	zero,16012(s8)
c3c0cf54:	c3c03e40 	ll	zero,15936(s8)
c3c0cf58:	c3c0a630 	ll	zero,-22992(s8)
c3c0cf5c:	c3c0a604 	ll	zero,-23036(s8)
c3c0cf60:	c3c03920 	ll	zero,14624(s8)
c3c0cf64:	c3c033c4 	ll	zero,13252(s8)
c3c0cf68:	c3c03a60 	ll	zero,14944(s8)
c3c0cf6c:	c3c03504 	ll	zero,13572(s8)
c3c0cf70:	c3c039c4 	ll	zero,14788(s8)
c3c0cf74:	c3c03458 	ll	zero,13400(s8)
c3c0cf78:	c3c0a568 	ll	zero,-23192(s8)
c3c0cf7c:	c3c0a4e8 	ll	zero,-23320(s8)
c3c0cf80:	c3c03c58 	ll	zero,15448(s8)
c3c0cf84:	c3c03708 	ll	zero,14088(s8)
c3c0cf88:	c3c03bb8 	ll	zero,15288(s8)
c3c0cf8c:	c3c0365c 	ll	zero,13916(s8)
c3c0cf90:	c3c03b00 	ll	zero,15104(s8)
c3c0cf94:	c3c035b0 	ll	zero,13744(s8)
c3c0cf98:	c3c03dac 	ll	zero,15788(s8)
c3c0cf9c:	c3c03874 	ll	zero,14452(s8)
c3c0cfa0:	c3c03cf4 	ll	zero,15604(s8)
c3c0cfa4:	c3c037b4 	ll	zero,14260(s8)
c3c0cfa8:	c3c08868 	ll	zero,-30616(s8)
c3c0cfac:	c3c064b0 	ll	zero,25776(s8)
c3c0cfb0:	c3c064dc 	ll	zero,25820(s8)
c3c0cfb4:	c3c06214 	ll	zero,25108(s8)
c3c0cfb8:	c3c062e4 	ll	zero,25316(s8)
c3c0cfbc:	c3c06368 	ll	zero,25448(s8)
c3c0cfc0:	c3c0a698 	ll	zero,-22888(s8)
c3c0cfc4:	c3c08130 	ll	zero,-32464(s8)
c3c0cfc8:	0000008a 	.word	0x8a
c3c0cfcc:	0000008b 	.word	0x8b
c3c0cfd0:	0000008c 	syscall	0x2
c3c0cfd4:	0000008d 	break	0x0,0x2
c3c0cfd8:	0000008e 	.word	0x8e
c3c0cfdc:	0000008f 	sync	0x2
c3c0cfe0:	c3c027a8 	ll	zero,10152(s8)
c3c0cfe4:	c3c027a0 	ll	zero,10144(s8)
c3c0cfe8:	c3c0a674 	ll	zero,-22924(s8)
c3c0cfec:	00000093 	.word	0x93
c3c0cff0:	00000094 	.word	0x94
c3c0cff4:	c3c00000 	ll	zero,0(s8)
c3c0cff8:	c3c000cc 	ll	zero,204(s8)
c3c0cffc:	c3c00078 	ll	zero,120(s8)
c3c0d000:	c3c00120 	ll	zero,288(s8)
c3c0d004:	c3c00174 	ll	zero,372(s8)
c3c0d008:	0000009a 	.word	0x9a
c3c0d00c:	0000009b 	.word	0x9b
c3c0d010:	0000009c 	.word	0x9c
c3c0d014:	0000009d 	.word	0x9d
c3c0d018:	0000009e 	.word	0x9e
c3c0d01c:	0000009f 	.word	0x9f
c3c0d020:	c3c058d0 	ll	zero,22736(s8)
c3c0d024:	c3c053e0 	ll	zero,21472(s8)
c3c0d028:	c3c05f68 	ll	zero,24424(s8)
c3c0d02c:	c3c05734 	ll	zero,22324(s8)
c3c0d030:	c3c0552c 	ll	zero,21804(s8)
c3c0d034:	c3c05664 	ll	zero,22116(s8)
c3c0d038:	c3c06100 	ll	zero,24832(s8)
c3c0d03c:	c3c05e78 	ll	zero,24184(s8)
c3c0d040:	c3c05cf8 	ll	zero,23800(s8)
c3c0d044:	c3c05c2c 	ll	zero,23596(s8)
c3c0d048:	000000aa 	.word	0xaa
c3c0d04c:	000000ab 	.word	0xab
c3c0d050:	000000ac 	.word	0xac
c3c0d054:	000000ad 	.word	0xad
c3c0d058:	000000ae 	.word	0xae
c3c0d05c:	c3c0af8c 	ll	zero,-20596(s8)
c3c0d060:	c3c06b8c 	ll	zero,27532(s8)
c3c0d064:	c3c0b45c 	ll	zero,-19364(s8)
c3c0d068:	c3c0b3cc 	ll	zero,-19508(s8)
c3c0d06c:	c3c0b3cc 	ll	zero,-19508(s8)
c3c0d070:	c3c0b454 	ll	zero,-19372(s8)
c3c0d074:	c3c0b3cc 	ll	zero,-19508(s8)
c3c0d078:	c3c0b3cc 	ll	zero,-19508(s8)
c3c0d07c:	c3c0b3cc 	ll	zero,-19508(s8)
c3c0d080:	c3c0b3cc 	ll	zero,-19508(s8)
c3c0d084:	c3c0b3cc 	ll	zero,-19508(s8)
c3c0d088:	c3c0b3cc 	ll	zero,-19508(s8)
c3c0d08c:	c3c0b3cc 	ll	zero,-19508(s8)
c3c0d090:	c3c0b44c 	ll	zero,-19380(s8)
c3c0d094:	c3c0b3cc 	ll	zero,-19508(s8)
c3c0d098:	c3c0b444 	ll	zero,-19388(s8)
c3c0d09c:	c3c0b3cc 	ll	zero,-19508(s8)
c3c0d0a0:	c3c0b3cc 	ll	zero,-19508(s8)
c3c0d0a4:	c3c0b3c8 	ll	zero,-19512(s8)
c3c0d0a8:	c3c0b9a4 	ll	zero,-18012(s8)
c3c0d0ac:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0b0:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0b4:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0b8:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0bc:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0c0:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0c4:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0c8:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0cc:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0d0:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0d4:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0d8:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0dc:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0e0:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0e4:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0e8:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0ec:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0f0:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0f4:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0f8:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d0fc:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d100:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d104:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d108:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d10c:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d110:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d114:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d118:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d11c:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d120:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d124:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d128:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d12c:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d130:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d134:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d138:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d13c:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d140:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d144:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d148:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d14c:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d150:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d154:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d158:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d15c:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d160:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d164:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d168:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d16c:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d170:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d174:	c3c0b5d8 	ll	zero,-18984(s8)
c3c0d178:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d17c:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d180:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d184:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d188:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d18c:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d190:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d194:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d198:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d19c:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1a0:	c3c0b944 	ll	zero,-18108(s8)
c3c0d1a4:	c3c0b93c 	ll	zero,-18116(s8)
c3c0d1a8:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1ac:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1b0:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1b4:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1b8:	c3c0b93c 	ll	zero,-18116(s8)
c3c0d1bc:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1c0:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1c4:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1c8:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1cc:	c3c0b918 	ll	zero,-18152(s8)
c3c0d1d0:	c3c0b910 	ll	zero,-18160(s8)
c3c0d1d4:	c3c0b8dc 	ll	zero,-18212(s8)
c3c0d1d8:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1dc:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1e0:	c3c0b820 	ll	zero,-18400(s8)
c3c0d1e4:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1e8:	c3c0b934 	ll	zero,-18124(s8)
c3c0d1ec:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1f0:	c3c0b4cc 	ll	zero,-19252(s8)
c3c0d1f4:	c3c0b5dc 	ll	zero,-18980(s8)
c3c0d1f8:	0000716d 	.word	0x716d
c3c0d1fc:	6f727265 	.word	0x6f727265
c3c0d200:	25202172 	addiu	zero,t1,8562
c3c0d204:	64252c73 	.word	0x64252c73
c3c0d208:	caceb23a 	lwc2	$14,-19910(s6)
c3c0d20c:	d5bbb2fd 	ldc1	$f27,-19715(t5)
c3c0d210:	0ab7c8fd 	j	0xcadf23f4
c3c0d214:	00000000 	nop
c3c0d218:	6f727265 	.word	0x6f727265
c3c0d21c:	25202172 	addiu	zero,t1,8562
c3c0d220:	64252c73 	.word	0x64252c73
c3c0d224:	c3fcc33a 	ll	gp,-15558(ra)
c3c0d228:	b1d1d2fb 	.word	0xb1d1d2fb
c3c0d22c:	d3bcd5bb 	.word	0xd3bcd5bb
c3c0d230:	d3d2c7c3 	.word	0xd3d2c7c3
c3c0d234:	c0e4c9b3 	ll	a0,-13901(a3)
c3c0d238:	b2cdd0e0 	.word	0xb2cdd0e0
c3c0d23c:	0aaccdbb 	j	0xcab336ec
c3c0d240:	00000000 	nop
c3c0d244:	6f727265 	.word	0x6f727265
c3c0d248:	25202172 	addiu	zero,t1,8562
c3c0d24c:	64252c73 	.word	0x64252c73
c3c0d250:	b4bbb23a 	.word	0xb4bbb23a
c3c0d254:	b4dad4e6 	.word	0xb4dad4e6
c3c0d258:	c3fcc3cb 	ll	gp,-15413(ra)
c3c0d25c:	b5dcb9fb 	.word	0xb5dcb9fb
c3c0d260:	00000ac0 	sll	at,zero,0xb
c3c0d264:	6f727265 	.word	0x6f727265
c3c0d268:	25202172 	addiu	zero,t1,8562
c3c0d26c:	64252c73 	.word	0x64252c73
c3c0d270:	b4dac43a 	.word	0xb4dac43a
c3c0d274:	bcd5bfe6 	cache	0x15,-16410(a2)
c3c0d278:	d7bbb2e4 	ldc1	$f27,-19740(sp)
c3c0d27c:	00000ae3 	.word	0xae3
c3c0d280:	6f727265 	.word	0x6f727265
c3c0d284:	25202172 	addiu	zero,t1,8562
c3c0d288:	64252c73 	.word	0x64252c73
c3c0d28c:	c3fcc33a 	ll	gp,-15558(ra)
c3c0d290:	b6a4b3fb 	.word	0xb6a4b3fb
c3c0d294:	b9acb3c8 	swr	t4,-19512(t5)
c3c0d298:	cdb5cffd 	pref	0x15,-12291(t5)
c3c0d29c:	d6decfb3 	ldc1	$f30,-12365(s6)
c3c0d2a0:	00000ac6 	.word	0xac6
c3c0d2a4:	6f727265 	.word	0x6f727265
c3c0d2a8:	25202172 	addiu	zero,t1,8562
c3c0d2ac:	64252c73 	.word	0x64252c73
c3c0d2b0:	cdb5cf3a 	pref	0x15,-12486(t5)
c3c0d2b4:	cffbcfb3 	pref	0x1b,-12365(ra)
c3c0d2b8:	c1d3b6a2 	ll	s3,-18782(t6)
c3c0d2bc:	bdb4b4d0 	cache	0x14,-19248(t5)
c3c0d2c0:	b0a7caa8 	.word	0xb0a7caa8
c3c0d2c4:	00000adc 	.word	0xadc
c3c0d2c8:	6f727265 	.word	0x6f727265
c3c0d2cc:	25202172 	addiu	zero,t1,8562
c3c0d2d0:	64252c73 	.word	0x64252c73
c3c0d2d4:	b2dece3a 	.word	0xb2dece3a
c3c0d2d8:	c8f7d7d9 	lwc2	$23,-10279(a3)
c3c0d2dc:	0adecfa8 	j	0xcb7b3ea0
c3c0d2e0:	00000000 	nop
c3c0d2e4:	6f727265 	.word	0x6f727265
c3c0d2e8:	25202172 	addiu	zero,t1,8562
c3c0d2ec:	64252c73 	.word	0x64252c73
c3c0d2f0:	cffbcf3a 	pref	0x1b,-12486(ra)
c3c0d2f4:	b6a4b3a2 	.word	0xb6a4b3a2
c3c0d2f8:	b3acb3c8 	.word	0xb3acb3c8
c3c0d2fc:	cfc3b8f6 	pref	0x3,-18186(s8)
c3c0d300:	b6a2cffb 	.word	0xb6a2cffb
c3c0d304:	b6d0c1d3 	.word	0xb6d0c1d3
c3c0d308:	b5e5d2a8 	.word	0xb5e5d2a8
c3c0d30c:	b6a4b3c4 	.word	0xb6a4b3c4
c3c0d310:	d0f4cac8 	.word	0xd0f4cac8
c3c0d314:	00000ad4 	.word	0xad4
c3c0d318:	6f727265 	.word	0x6f727265
c3c0d31c:	25202172 	addiu	zero,t1,8562
c3c0d320:	64252c73 	.word	0x64252c73
c3c0d324:	cdb5cf3a 	pref	0x15,-12486(t5)
c3c0d328:	cffbcfb3 	pref	0x1b,-12365(ra)
c3c0d32c:	c1d3b6a2 	ll	s3,-18782(t6)
c3c0d330:	b5f1bbd0 	.word	0xb5f1bbd0
c3c0d334:	cffbcfc3 	pref	0x1b,-12349(ra)
c3c0d338:	b0a7caa2 	.word	0xb0a7caa2
c3c0d33c:	b5b72cdc 	.word	0xb5b72cdc
c3c0d340:	b5d6d8bb 	.word	0xb5d6d8bb
c3c0d344:	64253d3d 	.word	0x64253d3d
c3c0d348:	0000000a 	movz	zero,zero,zero
c3c0d34c:	6f727265 	.word	0x6f727265
c3c0d350:	25202172 	addiu	zero,t1,8562
c3c0d354:	64252c73 	.word	0x64252c73
c3c0d358:	cdb5cf3a 	pref	0x15,-12486(t5)
c3c0d35c:	cffbcfb3 	pref	0x1b,-12365(ra)
c3c0d360:	c1d3b6a2 	ll	s3,-18782(t6)
c3c0d364:	cba2b7d0 	lwc2	$2,-18480(sp)
c3c0d368:	cffbcfcd 	pref	0x1b,-12339(ra)
c3c0d36c:	b0a7caa2 	.word	0xb0a7caa2
c3c0d370:	b5b72cdc 	.word	0xb5b72cdc
c3c0d374:	b5d6d8bb 	.word	0xb5d6d8bb
c3c0d378:	64253d3d 	.word	0x64253d3d
c3c0d37c:	0000000a 	movz	zero,zero,zero
c3c0d380:	6f727265 	.word	0x6f727265
c3c0d384:	25202172 	addiu	zero,t1,8562
c3c0d388:	64252c73 	.word	0x64252c73
c3c0d38c:	cfc5d33a 	pref	0x5,-11462(s8)
c3c0d390:	b3b6bcc8 	.word	0xb3b6bcc8
c3c0d394:	cff6b3ac 	pref	0x16,-19540(ra)
c3c0d398:	b6a2cffb 	.word	0xb6a2cffb
c3c0d39c:	b6d0c1d3 	.word	0xb6d0c1d3
c3c0d3a0:	b5e5d2a8 	.word	0xb5e5d2a8
c3c0d3a4:	d0f4cac4 	.word	0xd0f4cac4
c3c0d3a8:	00000ad4 	.word	0xad4
c3c0d3ac:	444e4f43 	.word	0x444e4f43
c3c0d3b0:	00000000 	nop
c3c0d3b4:	6f727265 	.word	0x6f727265
c3c0d3b8:	25202172 	addiu	zero,t1,8562
c3c0d3bc:	64252c73 	.word	0x64252c73
c3c0d3c0:	cdb5cf3a 	pref	0x15,-12486(t5)
c3c0d3c4:	bac5d0b3 	swr	a1,-12109(s6)
c3c0d3c8:	b4bfc1c5 	.word	0xb4bfc1c5
c3c0d3cc:	caa8bdb4 	lwc2	$8,-16972(s5)
c3c0d3d0:	0adcb0a7 	j	0xcb72c29c
c3c0d3d4:	00000000 	nop
c3c0d3d8:	6f727265 	.word	0x6f727265
c3c0d3dc:	25202172 	addiu	zero,t1,8562
c3c0d3e0:	64252c73 	.word	0x64252c73
c3c0d3e4:	b8d8d63a 	swr	t8,-10694(a2)
c3c0d3e8:	caf5b3b4 	lwc2	$21,-19532(s7)
c3c0d3ec:	0aafbbbc 	j	0xcabeeef0
c3c0d3f0:	00000000 	nop
c3c0d3f4:	4554554d 	bc1any4f	$fcc5,0xc3c2292c
c3c0d3f8:	00000000 	nop
c3c0d3fc:	6f727265 	.word	0x6f727265
c3c0d400:	25202172 	addiu	zero,t1,8562
c3c0d404:	64252c73 	.word	0x64252c73
c3c0d408:	c7b1b53a 	lwc1	$f17,-19142(sp)
c3c0d40c:	d3f7b5b0 	.word	0xd3f7b5b0
c3c0d410:	b2dfd5c3 	.word	0xb2dfd5c3
c3c0d414:	cbc7cabb 	lwc2	$7,-13637(s8)
c3c0d418:	d3c4b5f8 	.word	0xd3c4b5f8
c3c0d41c:	d5d0d3b5 	ldc1	$f16,-11339(t6)
c3c0d420:	00000adf 	.word	0xadf
c3c0d424:	6f727265 	.word	0x6f727265
c3c0d428:	25202172 	addiu	zero,t1,8562
c3c0d42c:	64252c73 	.word	0x64252c73
c3c0d430:	d3f7b53a 	.word	0xd3f7b53a
c3c0d434:	ccb6c7c3 	pref	0x16,-14397(a1)
c3c0d438:	b4e3b2d7 	.word	0xb4e3b2d7
c3c0d43c:	b9acb3ce 	swr	t4,-19506(t5)
c3c0d440:	d6decffd 	ldc1	$f30,-12291(s6)
c3c0d444:	dece2cc6 	.word	0xdece2cc6
c3c0d448:	f1bba8b7 	.word	0xf1bba8b7
c3c0d44c:	f8cba1c8 	sdc2	$11,-24120(a2)
c3c0d450:	0000000a 	movz	zero,zero,zero
c3c0d454:	6f727265 	.word	0x6f727265
c3c0d458:	25202172 	addiu	zero,t1,8562
c3c0d45c:	64252c73 	.word	0x64252c73
c3c0d460:	caa2b33a 	lwc2	$2,-19654(s5)
c3c0d464:	b6f8cbd4 	.word	0xb6f8cbd4
c3c0d468:	b8bbd2a8 	swr	k1,-11608(a1)
c3c0d46c:	bed1d2f6 	cache	0x11,-11530(s6)
c3c0d470:	d3b5d3ad 	.word	0xd3b5d3ad
c3c0d474:	cbc4b5d0 	lwc2	$4,-18992(s8)
c3c0d478:	00000af8 	.word	0xaf8
c3c0d47c:	74615f70 	jalx	0xc1857dc0
c3c0d480:	00000000 	nop
c3c0d484:	6f727265 	.word	0x6f727265
c3c0d488:	25202172 	addiu	zero,t1,8562
c3c0d48c:	64252c73 	.word	0x64252c73
c3c0d490:	b7dece3a 	.word	0xb7dece3a
c3c0d494:	b5d2d5a8 	.word	0xb5d2d5a8
c3c0d498:	697028bd 	.word	0x697028bd
c3c0d49c:	253d3d64 	addiu	sp,t1,15716
c3c0d4a0:	c4b52964 	lwc1	$f21,10596(a1)
c3c0d4a4:	ccb3f8bd 	pref	0x13,-1859(a1)
c3c0d4a8:	b9b9e1bd 	swr	t9,-7747(t5)
c3c0d4ac:	000ae5cc 	syscall	0x2b97
c3c0d4b0:	6f727265 	.word	0x6f727265
c3c0d4b4:	25202172 	addiu	zero,t1,8562
c3c0d4b8:	64252c73 	.word	0x64252c73
c3c0d4bc:	b4d1d23a 	.word	0xb4d1d23a
c3c0d4c0:	bdbdb5ef 	cache	0x1d,-18961(t5)
c3c0d4c4:	d6ccb3f8 	ldc1	$f12,-19464(s6)
c3c0d4c8:	b5d6b3a7 	.word	0xb5d6b3a7
c3c0d4cc:	b4eed7c4 	.word	0xb4eed7c4
c3c0d4d0:	b3dfcff3 	.word	0xb3dfcff3
c3c0d4d4:	0afdcacc 	j	0xcbf72b30
c3c0d4d8:	00000000 	nop
c3c0d4dc:	6f727265 	.word	0x6f727265
c3c0d4e0:	25202172 	addiu	zero,t1,8562
c3c0d4e4:	64252c73 	.word	0x64252c73
c3c0d4e8:	c7eac93a 	lwc1	$f10,-14022(ra)
c3c0d4ec:	b3dfcfeb 	.word	0xb3dfcfeb
c3c0d4f0:	cfc5d3cc 	pref	0x5,-11316(s8)
c3c0d4f4:	cab6bcc8 	lwc2	$22,-17208(s5)
c3c0d4f8:	0adcb0a7 	j	0xcb72c29c
c3c0d4fc:	00000000 	nop
c3c0d500:	6f727265 	.word	0x6f727265
c3c0d504:	25202172 	addiu	zero,t1,8562
c3c0d508:	64252c73 	.word	0x64252c73
c3c0d50c:	b3dfcf3a 	.word	0xb3dfcf3a
c3c0d510:	bdb4b4cc 	cache	0x14,-19252(t5)
c3c0d514:	b0a7caa8 	.word	0xb0a7caa8
c3c0d518:	00000adc 	.word	0xadc
c3c0d51c:	6f727265 	.word	0x6f727265
c3c0d520:	25202172 	addiu	zero,t1,8562
c3c0d524:	64252c73 	.word	0x64252c73
c3c0d528:	b4bbb23a 	.word	0xb4bbb23a
c3c0d52c:	b4dad4e6 	.word	0xb4dad4e6
c3c0d530:	b3dfcfcb 	.word	0xb3dfcfcb
c3c0d534:	00000acc 	syscall	0x2b
c3c0d538:	6f727265 	.word	0x6f727265
c3c0d53c:	25202172 	addiu	zero,t1,8562
c3c0d540:	64252c73 	.word	0x64252c73
c3c0d544:	cdb5cf3a 	pref	0x15,-12486(t5)
c3c0d548:	bcd5bfb3 	cache	0x15,-16461(a2)
c3c0d54c:	d2bbb1e4 	.word	0xd2bbb1e4
c3c0d550:	d0e2cde2 	.word	0xd0e2cde2
c3c0d554:	0ac4b8de 	j	0xcb12e378
c3c0d558:	00000000 	nop
c3c0d55c:	6f727265 	.word	0x6f727265
c3c0d560:	25202172 	addiu	zero,t1,8562
c3c0d564:	64252c73 	.word	0x64252c73
c3c0d568:	b7dece3a 	.word	0xb7dece3a
c3c0d56c:	b5d2d5a8 	.word	0xb5d2d5a8
c3c0d570:	697028bd 	.word	0x697028bd
c3c0d574:	253d3d64 	addiu	sp,t1,15716
c3c0d578:	74202c64 	jalx	0xc080b190
c3c0d57c:	253d6469 	addiu	sp,t1,25705
c3c0d580:	c4b52964 	lwc1	$f21,10596(a1)
c3c0d584:	ccb3dfcf 	pref	0x13,-8241(a1)
c3c0d588:	f6cae8c3 	sdc1	$f10,-5949(s6)
c3c0d58c:	000ae5cc 	syscall	0x2b97
c3c0d590:	6f727265 	.word	0x6f727265
c3c0d594:	25202172 	addiu	zero,t1,8562
c3c0d598:	64252c73 	.word	0x64252c73
c3c0d59c:	b4bbb23a 	.word	0xb4bbb23a
c3c0d5a0:	6bdad4e6 	.word	0x6bdad4e6
c3c0d5a4:	3d3d7965 	.word	0x3d3d7965
c3c0d5a8:	c4b56425 	lwc1	$f21,25637(a1)
c3c0d5ac:	d0d3bdcb 	.word	0xd0d3bdcb
c3c0d5b0:	0000fcbc 	.word	0xfcbc
c3c0d5b4:	6f727265 	.word	0x6f727265
c3c0d5b8:	25202172 	addiu	zero,t1,8562
c3c0d5bc:	64252c73 	.word	0x64252c73
c3c0d5c0:	bdacc13a 	cache	0xc,-16070(t5)
c3c0d5c4:	c4c4b5d3 	lwc1	$f4,-18989(a2)
c3c0d5c8:	cfeab1bf 	pref	0xa,-20033(ra)
c3c0d5cc:	b2ccb3df 	.word	0xb2ccb3df
c3c0d5d0:	cedcc4bb 	pref	0x1c,-15173(s6)
c3c0d5d4:	bcd4d7aa 	cache	0x14,-10326(a2)
c3c0d5d8:	00000aba 	.word	0xaba
c3c0d5dc:	6f727265 	.word	0x6f727265
c3c0d5e0:	25202172 	addiu	zero,t1,8562
c3c0d5e4:	64252c73 	.word	0x64252c73
c3c0d5e8:	b7dece3a 	.word	0xb7dece3a
c3c0d5ec:	bdacc1a8 	cache	0xc,-15960(t5)
c3c0d5f0:	c0d6b7d3 	ll	s6,-18477(a2)
c3c0d5f4:	b3dfcfeb 	.word	0xb3dfcfeb
c3c0d5f8:	b8f2bbcc 	swr	s2,-17460(a3)
c3c0d5fc:	b3dfcfc3 	.word	0xb3dfcfc3
c3c0d600:	b1d1d2cc 	.word	0xb1d1d2cc
c3c0d604:	bdacc1bb 	cache	0xc,-15941(t5)
c3c0d608:	00000ad3 	.word	0xad3
c3c0d60c:	6f727265 	.word	0x6f727265
c3c0d610:	25202172 	addiu	zero,t1,8562
c3c0d614:	64252c73 	.word	0x64252c73
c3c0d618:	d3bdcb3a 	.word	0xd3bdcb3a
c3c0d61c:	cafcbcd0 	lwc2	$28,-17200(s7)
c3c0d620:	d2bfc1fd 	.word	0xd2bfc1fd
c3c0d624:	b4adbed1 	.word	0xb4adbed1
c3c0d628:	d7bdb5ef 	ldc1	$f29,-18961(sp)
c3c0d62c:	d6f3b4ee 	ldc1	$f19,-19218(s7)
c3c0d630:	00000ab5 	.word	0xab5
c3c0d634:	6f727265 	.word	0x6f727265
c3c0d638:	25202172 	addiu	zero,t1,8562
c3c0d63c:	64252c73 	.word	0x64252c73
c3c0d640:	b3bec93a 	.word	0xb3bec93a
c3c0d644:	b8bbd2fd 	swr	k1,-11523(a1)
c3c0d648:	b4bbb2f6 	.word	0xb4bbb2f6
c3c0d64c:	b5dad4e6 	.word	0xb5dad4e6
c3c0d650:	d3bdcbc4 	.word	0xd3bdcbc4
c3c0d654:	6bfcbcd0 	.word	0x6bfcbcd0
c3c0d658:	3d3d7965 	.word	0x3d3d7965
c3c0d65c:	000a6425 	.word	0xa6425
c3c0d660:	6f727265 	.word	0x6f727265
c3c0d664:	25202172 	addiu	zero,t1,8562
c3c0d668:	64252c73 	.word	0x64252c73
c3c0d66c:	cdb5cf3a 	pref	0x15,-12486(t5)
c3c0d670:	d4cad7b3 	ldc1	$f10,-10317(a2)
c3c0d674:	d7bbb2b4 	ldc1	$f27,-19788(sp)
c3c0d678:	dcd72ce3 	.word	0xdcd72ce3
c3c0d67c:	ccb3dfcf 	pref	0x13,-8241(a1)
c3c0d680:	d1d2fdca 	.word	0xd1d2fdca
c3c0d684:	bdb5efb4 	cache	0x15,-4172(t5)
c3c0d688:	f3b4eed7 	.word	0xf3b4eed7
c3c0d68c:	000ab5d6 	.word	0xab5d6
c3c0d690:	6f727265 	.word	0x6f727265
c3c0d694:	25202172 	addiu	zero,t1,8562
c3c0d698:	64252c73 	.word	0x64252c73
c3c0d69c:	b7dece3a 	.word	0xb7dece3a
c3c0d6a0:	b1c4b8a8 	.word	0xb1c4b8a8
c3c0d6a4:	b3dfcfe4 	.word	0xb3dfcfe4
c3c0d6a8:	cfc5d3cc 	pref	0x5,-11316(s8)
c3c0d6ac:	00b6bcc8 	.word	0xb6bcc8
c3c0d6b0:	6f727265 	.word	0x6f727265
c3c0d6b4:	25202172 	addiu	zero,t1,8562
c3c0d6b8:	64252c73 	.word	0x64252c73
c3c0d6bc:	b4bbb23a 	.word	0xb4bbb23a
c3c0d6c0:	b5dad4e6 	.word	0xb5dad4e6
c3c0d6c4:	d3bdcbc4 	.word	0xd3bdcbc4
c3c0d6c8:	6bfcbcd0 	.word	0x6bfcbcd0
c3c0d6cc:	3d3d7965 	.word	0x3d3d7965
c3c0d6d0:	000a6425 	.word	0xa6425
c3c0d6d4:	4e4d4553 	.word	0x4e4d4553
c3c0d6d8:	00000000 	nop
c3c0d6dc:	574d4553 	bnel	k0,t5,0xc3c1ec2c
c3c0d6e0:	00000000 	nop
c3c0d6e4:	6f727265 	.word	0x6f727265
c3c0d6e8:	25202172 	addiu	zero,t1,8562
c3c0d6ec:	64252c73 	.word	0x64252c73
c3c0d6f0:	b3bec93a 	.word	0xb3bec93a
c3c0d6f4:	b8bbd2fd 	swr	k1,-11523(a1)
c3c0d6f8:	b1d0c9f6 	.word	0xb1d0c9f6
c3c0d6fc:	c8e8d7bb 	lwc2	$8,-10309(a3)
c3c0d700:	d0c4b5fb 	.word	0xd0c4b5fb
c3c0d704:	c1c5bac5 	ll	a1,-17723(t6)
c3c0d708:	00000abf 	.word	0xabf
c3c0d70c:	004d4553 	.word	0x4d4553
c3c0d710:	6f727265 	.word	0x6f727265
c3c0d714:	25202172 	addiu	zero,t1,8562
c3c0d718:	64252c73 	.word	0x64252c73
c3c0d71c:	b4bbb23a 	.word	0xb4bbb23a
c3c0d720:	b4dad4e6 	.word	0xb4dad4e6
c3c0d724:	c3fcc3cb 	ll	gp,-15413(ra)
c3c0d728:	b5dcb9fb 	.word	0xb5dcb9fb
c3c0d72c:	0a7325c0 	j	0xc9cc9700
c3c0d730:	00000000 	nop
c3c0d734:	6f727265 	.word	0x6f727265
c3c0d738:	25202172 	addiu	zero,t1,8562
c3c0d73c:	64252c73 	.word	0x64252c73
c3c0d740:	cdb5cf3a 	pref	0x15,-12486(t5)
c3c0d744:	bac5d0b3 	swr	a1,-12109(s6)
c3c0d748:	bbbfc1c5 	swr	ra,-15931(sp)
c3c0d74c:	cac3b5f1 	lwc2	$3,-18959(s6)
c3c0d750:	2cdcb0a7 	sltiu	gp,a2,-20313
c3c0d754:	d8bbb5b7 	ldc2	$27,-19017(a1)
c3c0d758:	3d3db5d6 	.word	0x3d3db5d6
c3c0d75c:	000a6425 	.word	0xa6425
c3c0d760:	65737361 	.word	0x65737361
c3c0d764:	66207472 	.word	0x66207472
c3c0d768:	656c6961 	.word	0x656c6961
c3c0d76c:	6e692064 	.word	0x6e692064
c3c0d770:	6c696620 	.word	0x6c696620
c3c0d774:	73252065 	.word	0x73252065
c3c0d778:	20746120 	addi	s4,v1,24864
c3c0d77c:	656e696c 	.word	0x656e696c
c3c0d780:	0a642520 	j	0xc9909480
c3c0d784:	00000000 	nop
c3c0d788:	2e2e2f2e 	sltiu	t6,s1,12078
c3c0d78c:	2f2e2e2f 	sltiu	t6,t9,11823
c3c0d790:	2e2f2e2e 	sltiu	t7,s1,11822
c3c0d794:	696c2f2e 	.word	0x696c2f2e
c3c0d798:	63727362 	.word	0x63727362
c3c0d79c:	62696c2f 	.word	0x62696c2f
c3c0d7a0:	65672f63 	.word	0x65672f63
c3c0d7a4:	6172656e 	.word	0x6172656e
c3c0d7a8:	6e2f2f6c 	.word	0x6e2f2f6c
c3c0d7ac:	73656d61 	.word	0x73656d61
c3c0d7b0:	65636170 	.word	0x65636170
c3c0d7b4:	6f72702f 	.word	0x6f72702f
c3c0d7b8:	73736563 	.word	0x73736563
c3c0d7bc:	2e64695f 	sltiu	a0,s3,26975
c3c0d7c0:	00000063 	.word	0x63
c3c0d7c4:	6f727265 	.word	0x6f727265
c3c0d7c8:	25202172 	addiu	zero,t1,8562
c3c0d7cc:	64252c73 	.word	0x64252c73
c3c0d7d0:	6574613a 	.word	0x6574613a
c3c0d7d4:	b5746978 	.word	0xb5746978
c3c0d7d8:	c1fdcac4 	ll	sp,-13628(t7)
c3c0d7dc:	bed1d2bf 	cache	0x11,-11585(s6)
c3c0d7e0:	b5efb4ad 	.word	0xb5efb4ad
c3c0d7e4:	b4eed7bd 	.word	0xb4eed7bd
c3c0d7e8:	0ab5d6f3 	j	0xcad75bcc
c3c0d7ec:	00000000 	nop
c3c0d7f0:	48544150 	.word	0x48544150
c3c0d7f4:	00000000 	nop
c3c0d7f8:	746e6d2f 	jalx	0xc1b9b4bc
c3c0d7fc:	6d65722f 	.word	0x6d65722f
c3c0d800:	6465746f 	.word	0x6465746f
c3c0d804:	006b7369 	.word	0x6b7369
c3c0d808:	0000002f 	.word	0x2f
c3c0d80c:	6f727265 	.word	0x6f727265
c3c0d810:	25202172 	addiu	zero,t1,8562
c3c0d814:	64252c73 	.word	0x64252c73
c3c0d818:	b3f8bd3a 	.word	0xb3f8bd3a
c3c0d81c:	bdb4b4cc 	cache	0x14,-19252(t5)
c3c0d820:	b0a7caa8 	.word	0xb0a7caa8
c3c0d824:	727265dc 	udi12	s3,s2,t4,0x17
c3c0d828:	253d6f6e 	addiu	sp,t1,28526
c3c0d82c:	00000a64 	.word	0xa64
c3c0d830:	6f727265 	.word	0x6f727265
c3c0d834:	25202172 	addiu	zero,t1,8562
c3c0d838:	64252c73 	.word	0x64252c73
c3c0d83c:	cdb5cf3a 	pref	0x15,-12486(t5)
c3c0d840:	d6bbb2b3 	ldc1	$f27,-19789(s5)
c3c0d844:	bdd6b3a7 	cache	0x16,-19545(t6)
c3c0d848:	d7ccb3f8 	ldc1	$f12,-19464(s8)
c3c0d84c:	d0a3c4e9 	.word	0xd0a3c4e9
c3c0d850:	000000cd 	break	0x0,0x3
c3c0d854:	6f727265 	.word	0x6f727265
c3c0d858:	25202172 	addiu	zero,t1,8562
c3c0d85c:	64252c73 	.word	0x64252c73
c3c0d860:	6469703a 	.word	0x6469703a
c3c0d864:	b564253d 	.word	0xb564253d
c3c0d868:	b3f8bdc4 	.word	0xb3f8bdc4
c3c0d86c:	cabbb2cc 	lwc2	$27,-19764(s5)
c3c0d870:	c7b1b5c7 	lwc1	$f17,-19001(sp)
c3c0d874:	b3f8bdb0 	.word	0xb3f8bdb0
c3c0d878:	d7c4b5cc 	ldc1	$f4,-18996(s8)
c3c0d87c:	b3f8bdd3 	.word	0xb3f8bdd3
c3c0d880:	000000cc 	syscall	0x3
c3c0d884:	6f727265 	.word	0x6f727265
c3c0d888:	25202172 	addiu	zero,t1,8562
c3c0d88c:	64252c73 	.word	0x64252c73
c3c0d890:	c7b1b53a 	lwc1	$f17,-19142(sp)
c3c0d894:	b3f8bdb0 	.word	0xb3f8bdb0
c3c0d898:	b4bbb2cc 	.word	0xb4bbb2cc
c3c0d89c:	bbdad4e6 	swr	k0,-11034(s8)
c3c0d8a0:	b1b3beb7 	.word	0xb1b3beb7
c3c0d8a4:	0abfc1e4 	j	0xcaff0790
c3c0d8a8:	00000000 	nop
c3c0d8ac:	6f727265 	.word	0x6f727265
c3c0d8b0:	25202172 	addiu	zero,t1,8562
c3c0d8b4:	64252c73 	.word	0x64252c73
c3c0d8b8:	b3f8bd3a 	.word	0xb3f8bd3a
c3c0d8bc:	cec5bacc 	pref	0x5,-17716(s6)
c3c0d8c0:	000a30aa 	.word	0xa30aa
c3c0d8c4:	6f727265 	.word	0x6f727265
c3c0d8c8:	25202172 	addiu	zero,t1,8562
c3c0d8cc:	64252c73 	.word	0x64252c73
c3c0d8d0:	cdb5cf3a 	pref	0x15,-12486(t5)
c3c0d8d4:	cfc5d3b3 	pref	0x5,-11341(s8)
c3c0d8d8:	d3b6bcc8 	.word	0xd3b6bcc8
c3c0d8dc:	b3dfcfeb 	.word	0xb3dfcfeb
c3c0d8e0:	b6c5bacc 	.word	0xb6c5bacc
c3c0d8e4:	b9a6d3d4 	swr	a2,-11308(t5)
c3c0d8e8:	b5b5cfd8 	.word	0xb5b5cfd8
c3c0d8ec:	ceedb4c4 	pref	0xd,-19260(s7)
c3c0d8f0:	00000af3 	tltu	zero,zero,0x2b
c3c0d8f4:	00005a54 	.word	0x5a54
c3c0d8f8:	756e614a 	jalx	0xc5b98528
c3c0d8fc:	00797261 	.word	0x797261
c3c0d900:	72626546 	.word	0x72626546
c3c0d904:	79726175 	.word	0x79726175
c3c0d908:	00000000 	nop
c3c0d90c:	6372614d 	.word	0x6372614d
c3c0d910:	00000068 	.word	0x68
c3c0d914:	69727041 	.word	0x69727041
c3c0d918:	0000006c 	.word	0x6c
c3c0d91c:	0079614d 	break	0x79,0x185
c3c0d920:	656e754a 	.word	0x656e754a
c3c0d924:	00000000 	nop
c3c0d928:	796c754a 	srari.h	$w21,$w14,0xc
c3c0d92c:	00000000 	nop
c3c0d930:	75677541 	jalx	0xc59dd504
c3c0d934:	00007473 	tltu	zero,zero,0x1d1
c3c0d938:	74706553 	jalx	0xc1c1954c
c3c0d93c:	65626d65 	.word	0x65626d65
c3c0d940:	00000072 	tlt	zero,zero,0x1
c3c0d944:	6f74634f 	.word	0x6f74634f
c3c0d948:	00726562 	.word	0x726562
c3c0d94c:	65766f4e 	.word	0x65766f4e
c3c0d950:	7265626d 	.word	0x7265626d
c3c0d954:	00000000 	nop
c3c0d958:	65636544 	.word	0x65636544
c3c0d95c:	7265626d 	.word	0x7265626d
c3c0d960:	00000000 	nop
c3c0d964:	646e7553 	.word	0x646e7553
c3c0d968:	00007961 	.word	0x7961
c3c0d96c:	646e6f4d 	.word	0x646e6f4d
c3c0d970:	00007961 	.word	0x7961
c3c0d974:	73657554 	udi4	k1,a1,t6,0x15
c3c0d978:	00796164 	.word	0x796164
c3c0d97c:	6e646557 	.word	0x6e646557
c3c0d980:	61647365 	.word	0x61647365
c3c0d984:	00000079 	.word	0x79
c3c0d988:	72756854 	udi4	s3,s5,t5,0x1
c3c0d98c:	79616473 	.word	0x79616473
c3c0d990:	00000000 	nop
c3c0d994:	64697246 	.word	0x64697246
c3c0d998:	00007961 	.word	0x7961
c3c0d99c:	75746153 	jalx	0xc5d1854c
c3c0d9a0:	79616472 	.word	0x79616472
c3c0d9a4:	00000000 	nop
c3c0d9a8:	322e2520 	andi	t6,s1,0x2520
c3c0d9ac:	2e252064 	sltiu	a1,s1,8292
c3c0d9b0:	00006434 	teq	zero,zero,0x190
c3c0d9b4:	312e3125 	andi	t6,t1,0x3125
c3c0d9b8:	00000064 	.word	0x64
c3c0d9bc:	64322e25 	.word	0x64322e25
c3c0d9c0:	00000000 	nop
c3c0d9c4:	00643225 	.word	0x643225
c3c0d9c8:	64332e25 	.word	0x64332e25
c3c0d9cc:	00000000 	nop
c3c0d9d0:	322e2520 	andi	t6,s1,0x2520
c3c0d9d4:	32252064 	andi	a1,s1,0x2064
c3c0d9d8:	3a64322e 	xori	a0,s3,0x322e
c3c0d9dc:	322e3225 	andi	t6,s1,0x3225
c3c0d9e0:	32253a64 	andi	a1,s1,0x3a64
c3c0d9e4:	2064322e 	addi	a0,v1,12846
c3c0d9e8:	64342e25 	.word	0x64342e25
c3c0d9ec:	00000000 	nop
c3c0d9f0:	322e3225 	andi	t6,s1,0x3225
c3c0d9f4:	32253a64 	andi	a1,s1,0x3a64
c3c0d9f8:	3a64322e 	xori	a0,s3,0x322e
c3c0d9fc:	322e3225 	andi	t6,s1,0x3225
c3c0da00:	00000064 	.word	0x64
c3c0da04:	47544d47 	bz.w	$w20,0xc3c20f24
c3c0da08:	0000544d 	break	0x0,0x151
c3c0da0c:	65657266 	.word	0x65657266
c3c0da10:	6c6c645f 	.word	0x6c6c645f
c3c0da14:	5f79625f 	.word	0x5f79625f
c3c0da18:	00646970 	tge	v1,a0,0x1a5
c3c0da1c:	33323130 	andi	s2,t9,0x3130
c3c0da20:	37363534 	ori	s6,t9,0x3534
c3c0da24:	62613938 	.word	0x62613938
c3c0da28:	66656463 	.word	0x66656463
c3c0da2c:	6a696867 	.word	0x6a696867
c3c0da30:	6e6d6c6b 	.word	0x6e6d6c6b
c3c0da34:	7271706f 	.word	0x7271706f
c3c0da38:	76757473 	jalx	0xc9d5d1cc
c3c0da3c:	7a797877 	.word	0x7a797877
c3c0da40:	00000000 	nop
c3c0da44:	33323130 	andi	s2,t9,0x3130
c3c0da48:	37363534 	ori	s6,t9,0x3534
c3c0da4c:	42413938 	c0	0x413938
c3c0da50:	46454443 	c1	0x454443
c3c0da54:	4a494847 	c2	0x494847
c3c0da58:	4e4d4c4b 	.word	0x4e4d4c4b
c3c0da5c:	5251504f 	beql	s2,s1,0xc3c21b9c
c3c0da60:	56555453 	bnel	s2,s5,0xc3c22bb0
c3c0da64:	5a595857 	.word	0x5a595857
c3c0da68:	00000000 	nop
c3c0da6c:	4c554e3c 	.word	0x4c554e3c
c3c0da70:	Address 0xffffffffc3c0da70 is out of bounds.


Disassembly of section .init:

c3c0da74 <.init>:
c3c0da74:	27bdffe8 	addiu	sp,sp,-24
c3c0da78:	afbf0010 	sw	ra,16(sp)
c3c0da7c:	0cf00962 	jal	0xc3c02588
c3c0da80:	00000000 	nop
c3c0da84:	3c04c3c1 	lui	a0,0xc3c1
c3c0da88:	0cf03082 	jal	0xc3c0c208 <stub_kernel_sym>
c3c0da8c:	2484da0c 	addiu	a0,a0,-9716
c3c0da90:	3c03c3c1 	lui	v1,0xc3c1
c3c0da94:	0cf01d73 	jal	0xc3c075cc
c3c0da98:	ac62e2fc 	sw	v0,-7428(v1)
c3c0da9c:	3c05c3c1 	lui	a1,0xc3c1
c3c0daa0:	24a5cda0 	addiu	a1,a1,-12896
c3c0daa4:	0cf03040 	jal	0xc3c0c100 <stub_api_install>
c3c0daa8:	24040006 	li	a0,6
c3c0daac:	8fbf0010 	lw	ra,16(sp)
c3c0dab0:	00001021 	move	v0,zero
c3c0dab4:	03e00008 	jr	ra
c3c0dab8:	27bd0018 	addiu	sp,sp,24

c3c0dabc <libc_sys_exit>:
c3c0dabc:	27bdffe0 	addiu	sp,sp,-32
c3c0dac0:	afbf0014 	sw	ra,20(sp)
c3c0dac4:	0cf030a1 	jal	0xc3c0c284
c3c0dac8:	00000000 	nop
c3c0dacc:	8fbf0014 	lw	ra,20(sp)
c3c0dad0:	27bd0020 	addiu	sp,sp,32
c3c0dad4:	03e00008 	jr	ra
c3c0dad8:	00000000 	nop

Disassembly of section .fini:

c3c0dadc <.fini>:
c3c0dadc:	27bdffe8 	addiu	sp,sp,-24
c3c0dae0:	afbf0010 	sw	ra,16(sp)
c3c0dae4:	0cf01a2b 	jal	0xc3c068ac
c3c0dae8:	00000000 	nop
c3c0daec:	0cf03043 	jal	0xc3c0c10c <stub_api_uninstall>
c3c0daf0:	24040006 	li	a0,6
c3c0daf4:	8fbf0010 	lw	ra,16(sp)
c3c0daf8:	08f0097f 	j	0xc3c025fc
c3c0dafc:	27bd0018 	addiu	sp,sp,24
c3c0db00:	27bdffe0 	addiu	sp,sp,-32
c3c0db04:	afbf0014 	sw	ra,20(sp)
c3c0db08:	0cf03087 	jal	0xc3c0c21c
c3c0db0c:	00000000 	nop
c3c0db10:	8fbf0014 	lw	ra,20(sp)
c3c0db14:	27bd0020 	addiu	sp,sp,32
c3c0db18:	03e00008 	jr	ra
c3c0db1c:	00000000 	nop
