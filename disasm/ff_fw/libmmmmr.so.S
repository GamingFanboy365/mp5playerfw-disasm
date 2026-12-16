# libmmmmr.so
# sha256 f31da3241c4e0f01136e5e7b347eae40019306a20c74002b3639a3c476843cf1
# architecture: mips:isa32r2, flags 0x00000002:
# EXEC_P
# start address 0x4fc00000
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  4fc00000  4fc00000  00000080  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         00004bcd  4fc00020  4fc00020  000000a0  2**5
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  4fc04bf0  4fc04bf0  00004c70  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        0000000c  4fc05000  4fc05000  00004c90  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  4fc0500c  4fc0500c  00004c9c  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         0000000c  4fc05018  4fc05018  00004ca8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .eh_frame     00000030  4fc05024  4fc05024  00004cb4  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   7 .sbss         0000000c  4fc05054  4fc05054  00004ce4  2**2
#                   ALLOC
#   8 .bss          00000004  4fc05060  4fc05060  00004ce4  2**2
#                   ALLOC
#   9 .reginfo      00000018  00000000  00000000  00004ce4  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#  10 .mdebug.abi32 00000000  00000000  00000000  00004cfc  2**0
#                   CONTENTS, READONLY



Disassembly of section .init:

4fc00000 <.init>:
4fc00000:	27bdffe0 	addiu	sp,sp,-32
4fc00004:	afbf0014 	sw	ra,20(sp)
4fc00008:	0ff010b7 	jal	0x4fc042dc <crt_run_ctors>
4fc0000c:	00000000 	nop
4fc00010:	8fbf0014 	lw	ra,20(sp)
4fc00014:	27bd0020 	addiu	sp,sp,32
4fc00018:	03e00008 	jr	ra
4fc0001c:	00000000 	nop

Disassembly of section .text:

4fc00020 <.text>:
4fc00020:	27bdffb0 	addiu	sp,sp,-80
4fc00024:	afb1003c 	sw	s1,60(sp)
4fc00028:	00808821 	move	s1,a0
4fc0002c:	27a40018 	addiu	a0,sp,24
4fc00030:	afbf0048 	sw	ra,72(sp)
4fc00034:	afb30044 	sw	s3,68(sp)
4fc00038:	afb20040 	sw	s2,64(sp)
4fc0003c:	afb00038 	sw	s0,56(sp)
4fc00040:	0ff01041 	jal	0x4fc04104 <libc_sys_api_63>
4fc00044:	afa0002c 	sw	zero,44(sp)
4fc00048:	8fa40018 	lw	a0,24(sp)
4fc0004c:	27a5001c 	addiu	a1,sp,28
4fc00050:	0ff01038 	jal	0x4fc040e0 <pthread_getschedparam>
4fc00054:	27a60020 	addiu	a2,sp,32
4fc00058:	3c034fc0 	lui	v1,0x4fc0
4fc0005c:	247345e0 	addiu	s3,v1,17888
4fc00060:	8fa60020 	lw	a2,32(sp)
4fc00064:	3c044fc0 	lui	a0,0x4fc0
4fc00068:	248445f0 	addiu	a0,a0,17904
4fc0006c:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc00070:	02602821 	move	a1,s3
4fc00074:	ae20002c 	sw	zero,44(s1)
4fc00078:	0ff01035 	jal	0x4fc040d4 <sem_post>
4fc0007c:	26240088 	addiu	a0,s1,136
4fc00080:	8e220080 	lw	v0,128(s1)
4fc00084:	5040001a 	beqzl	v0,0x4fc000f0
4fc00088:	8e23002c 	lw	v1,44(s1)
4fc0008c:	8e26007c 	lw	a2,124(s1)
4fc00090:	3c08ffbe 	lui	t0,0xffbe
4fc00094:	3507baff 	ori	a3,t0,0xbaff
4fc00098:	00c71021 	addu	v0,a2,a3
4fc0009c:	2c450006 	sltiu	a1,v0,6
4fc000a0:	50a00010 	beqzl	a1,0x4fc000e4
4fc000a4:	ae200080 	sw	zero,128(s1)
4fc000a8:	3c0c4fc0 	lui	t4,0x4fc0
4fc000ac:	00025080 	sll	t2,v0,0x2
4fc000b0:	258b4378 	addiu	t3,t4,17272
4fc000b4:	7d4b480a 	lwx	t1,t3(t2)
4fc000b8:	01200008 	jr	t1
4fc000bc:	00000000 	nop
4fc000c0:	8e23002c 	lw	v1,44(s1)
4fc000c4:	24050002 	li	a1,2
4fc000c8:	10650005 	beq	v1,a1,0x4fc000e0
4fc000cc:	24060001 	li	a2,1
4fc000d0:	8e230084 	lw	v1,132(s1)
4fc000d4:	546600d9 	bnel	v1,a2,0x4fc0043c
4fc000d8:	8e240014 	lw	a0,20(s1)
4fc000dc:	ae23002c 	sw	v1,44(s1)
4fc000e0:	ae200080 	sw	zero,128(s1)
4fc000e4:	0ff01035 	jal	0x4fc040d4 <sem_post>
4fc000e8:	26240088 	addiu	a0,s1,136
4fc000ec:	8e23002c 	lw	v1,44(s1)
4fc000f0:	24070004 	li	a3,4
4fc000f4:	106700ab 	beq	v1,a3,0x4fc003a4
4fc000f8:	3c080131 	lui	t0,0x131
4fc000fc:	10600074 	beqz	v1,0x4fc002d0
4fc00100:	35022d00 	ori	v0,t0,0x2d00
4fc00104:	24090003 	li	t1,3
4fc00108:	1069006f 	beq	v1,t1,0x4fc002c8
4fc0010c:	26300040 	addiu	s0,s1,64
4fc00110:	8e240014 	lw	a0,20(s1)
4fc00114:	0ff00c4f 	jal	0x4fc0313c <syscall_00150002>
4fc00118:	02002821 	move	a1,s0
4fc0011c:	0440009a 	bltz	v0,0x4fc00388
4fc00120:	00403021 	move	a2,v0
4fc00124:	240c00ff 	li	t4,255
4fc00128:	104cffd5 	beq	v0,t4,0x4fc00080
4fc0012c:	240d0001 	li	t5,1
4fc00130:	8e23009c 	lw	v1,156(s1)
4fc00134:	106d006d 	beq	v1,t5,0x4fc002ec
4fc00138:	26320050 	addiu	s2,s1,80
4fc0013c:	8e27002c 	lw	a3,44(s1)
4fc00140:	24120002 	li	s2,2
4fc00144:	54f2ffcf 	bnel	a3,s2,0x4fc00084
4fc00148:	8e220080 	lw	v0,128(s1)
4fc0014c:	8e280078 	lw	t0,120(s1)
4fc00150:	5500000a 	bnezl	t0,0x4fc0017c
4fc00154:	8e24004c 	lw	a0,76(s1)
4fc00158:	8e2c0010 	lw	t4,16(s1)
4fc0015c:	26250078 	addiu	a1,s1,120
4fc00160:	8d820000 	lw	v0,0(t4)
4fc00164:	0040f809 	jalr	v0
4fc00168:	01802021 	move	a0,t4
4fc0016c:	8e2b0078 	lw	t3,120(s1)
4fc00170:	5160ffc4 	beqzl	t3,0x4fc00084
4fc00174:	8e220080 	lw	v0,128(s1)
4fc00178:	8e24004c 	lw	a0,76(s1)
4fc0017c:	8e2a0030 	lw	t2,48(s1)
4fc00180:	8e3f0034 	lw	ra,52(s1)
4fc00184:	01447821 	addu	t7,t2,a0
4fc00188:	00041fc3 	sra	v1,a0,0x1f
4fc0018c:	01e4c82b 	sltu	t9,t7,a0
4fc00190:	03e3c021 	addu	t8,ra,v1
4fc00194:	03197021 	addu	t6,t8,t9
4fc00198:	ae2f0030 	sw	t7,48(s1)
4fc0019c:	0ff00c7b 	jal	0x4fc031ec <syscall_0016000a>
4fc001a0:	ae2e0034 	sw	t6,52(s1)
4fc001a4:	8e2d0020 	lw	t5,32(s1)
4fc001a8:	00409021 	move	s2,v0
4fc001ac:	8e240024 	lw	a0,36(s1)
4fc001b0:	8e260078 	lw	a2,120(s1)
4fc001b4:	8da20014 	lw	v0,20(t5)
4fc001b8:	02002821 	move	a1,s0
4fc001bc:	0040f809 	jalr	v0
4fc001c0:	27a7002c 	addiu	a3,sp,44
4fc001c4:	54400076 	bnezl	v0,0x4fc003a0
4fc001c8:	2413fffc 	li	s3,-4
4fc001cc:	0ff00c7b 	jal	0x4fc031ec <syscall_0016000a>
4fc001d0:	00000000 	nop
4fc001d4:	8e260094 	lw	a2,148(s1)
4fc001d8:	00523823 	subu	a3,v0,s2
4fc001dc:	8fa5002c 	lw	a1,44(sp)
4fc001e0:	00c78021 	addu	s0,a2,a3
4fc001e4:	14a000a3 	bnez	a1,0x4fc00474
4fc001e8:	ae300094 	sw	s0,148(s1)
4fc001ec:	3c1f4fc0 	lui	ra,0x4fc0
4fc001f0:	27e54600 	addiu	a1,ra,17920
4fc001f4:	0ff00c91 	jal	0x4fc03244 <strcmp>
4fc001f8:	8e240020 	lw	a0,32(s1)
4fc001fc:	10400099 	beqz	v0,0x4fc00464
4fc00200:	00000000 	nop
4fc00204:	8e230028 	lw	v1,40(s1)
4fc00208:	0463ff9e 	bgezl	v1,0x4fc00084
4fc0020c:	8e220080 	lw	v0,128(s1)
4fc00210:	24090003 	li	t1,3
4fc00214:	1000ff9a 	b	0x4fc00080
4fc00218:	ae29002c 	sw	t1,44(s1)
4fc0021c:	8e2e000c 	lw	t6,12(s1)
4fc00220:	51c00020 	beqzl	t6,0x4fc002a4
4fc00224:	8e3f009c 	lw	ra,156(s1)
4fc00228:	8e380020 	lw	t8,32(s1)
4fc0022c:	afa00024 	sw	zero,36(sp)
4fc00230:	afa00028 	sw	zero,40(sp)
4fc00234:	8f120010 	lw	s2,16(t8)
4fc00238:	8e240024 	lw	a0,36(s1)
4fc0023c:	27a50024 	addiu	a1,sp,36
4fc00240:	0240f809 	jalr	s2
4fc00244:	27a60028 	addiu	a2,sp,40
4fc00248:	3c104fc0 	lui	s0,0x4fc0
4fc0024c:	8fa60024 	lw	a2,36(sp)
4fc00250:	8fa70028 	lw	a3,40(sp)
4fc00254:	26044604 	addiu	a0,s0,17924
4fc00258:	0ff0108e 	jal	0x4fc04238 <printf>
4fc0025c:	02602821 	move	a1,s3
4fc00260:	8faf0028 	lw	t7,40(sp)
4fc00264:	51e0000f 	beqzl	t7,0x4fc002a4
4fc00268:	8e3f009c 	lw	ra,156(s1)
4fc0026c:	8e39000c 	lw	t9,12(s1)
4fc00270:	afa00010 	sw	zero,16(sp)
4fc00274:	03202021 	move	a0,t9
4fc00278:	8f300008 	lw	s0,8(t9)
4fc0027c:	00003021 	move	a2,zero
4fc00280:	0200f809 	jalr	s0
4fc00284:	00003821 	move	a3,zero
4fc00288:	8e27000c 	lw	a3,12(s1)
4fc0028c:	8fa40024 	lw	a0,36(sp)
4fc00290:	8fa60028 	lw	a2,40(sp)
4fc00294:	8ce20004 	lw	v0,4(a3)
4fc00298:	0040f809 	jalr	v0
4fc0029c:	24050001 	li	a1,1
4fc002a0:	8e3f009c 	lw	ra,156(s1)
4fc002a4:	3be40001 	xori	a0,ra,0x1
4fc002a8:	0004f80b 	movn	ra,zero,a0
4fc002ac:	1000ff8c 	b	0x4fc000e0
4fc002b0:	ae3f002c 	sw	ra,44(s1)
4fc002b4:	240d0002 	li	t5,2
4fc002b8:	ae2d002c 	sw	t5,44(s1)
4fc002bc:	1000ff88 	b	0x4fc000e0
4fc002c0:	ae200028 	sw	zero,40(s1)
4fc002c4:	00000000 	nop
4fc002c8:	3c0a3b8b 	lui	t2,0x3b8b
4fc002cc:	354287c0 	ori	v0,t2,0x87c0
4fc002d0:	ae220008 	sw	v0,8(s1)
4fc002d4:	ae200004 	sw	zero,4(s1)
4fc002d8:	26240004 	addiu	a0,s1,4
4fc002dc:	0ff0105c 	jal	0x4fc04170 <nanosleep>
4fc002e0:	00002821 	move	a1,zero
4fc002e4:	1000ff67 	b	0x4fc00084
4fc002e8:	8e220080 	lw	v0,128(s1)
4fc002ec:	8e040008 	lw	a0,8(s0)
4fc002f0:	00004021 	move	t0,zero
4fc002f4:	8e2a0050 	lw	t2,80(s1)
4fc002f8:	8e460004 	lw	a2,4(s2)
4fc002fc:	8e290040 	lw	t1,64(s1)
4fc00300:	1083003a 	beq	a0,v1,0x4fc003ec
4fc00304:	8e050004 	lw	a1,4(s0)
4fc00308:	24020002 	li	v0,2
4fc0030c:	5482002f 	bnel	a0,v0,0x4fc003cc
4fc00310:	8e05000c 	lw	a1,12(s0)
4fc00314:	8e03000c 	lw	v1,12(s0)
4fc00318:	18600011 	blez	v1,0x4fc00360
4fc0031c:	01402021 	move	a0,t2
4fc00320:	00a03821 	move	a3,a1
4fc00324:	01202821 	move	a1,t1
4fc00328:	84aa0000 	lh	t2,0(a1)
4fc0032c:	25080001 	addiu	t0,t0,1
4fc00330:	000a4a00 	sll	t1,t2,0x8
4fc00334:	ac890000 	sw	t1,0(a0)
4fc00338:	84e30000 	lh	v1,0(a3)
4fc0033c:	24840004 	addiu	a0,a0,4
4fc00340:	0003fa00 	sll	ra,v1,0x8
4fc00344:	acdf0000 	sw	ra,0(a2)
4fc00348:	8e03000c 	lw	v1,12(s0)
4fc0034c:	24a50002 	addiu	a1,a1,2
4fc00350:	0103c82a 	slt	t9,t0,v1
4fc00354:	24c60004 	addiu	a2,a2,4
4fc00358:	1720fff3 	bnez	t9,0x4fc00328
4fc0035c:	24e70002 	addiu	a3,a3,2
4fc00360:	24060008 	li	a2,8
4fc00364:	ae43001c 	sw	v1,28(s2)
4fc00368:	ae460020 	sw	a2,32(s2)
4fc0036c:	8e050008 	lw	a1,8(s0)
4fc00370:	ae450018 	sw	a1,24(s2)
4fc00374:	8e240018 	lw	a0,24(s1)
4fc00378:	0ff00c5b 	jal	0x4fc0316c <mmm_ao_data>
4fc0037c:	02402821 	move	a1,s2
4fc00380:	1000ff6f 	b	0x4fc00140
4fc00384:	8e27002c 	lw	a3,44(s1)
4fc00388:	3c0b4fc0 	lui	t3,0x4fc0
4fc0038c:	2564462c 	addiu	a0,t3,17964
4fc00390:	0ff0108e 	jal	0x4fc04238 <printf>
4fc00394:	02602821 	move	a1,s3
4fc00398:	1000ff39 	b	0x4fc00080
4fc0039c:	ae20002c 	sw	zero,44(s1)
4fc003a0:	ae330028 	sw	s3,40(s1)
4fc003a4:	0ff0103e 	jal	0x4fc040f8 <pthread_exit>
4fc003a8:	00002021 	move	a0,zero
4fc003ac:	8fbf0048 	lw	ra,72(sp)
4fc003b0:	8fb30044 	lw	s3,68(sp)
4fc003b4:	8fb20040 	lw	s2,64(sp)
4fc003b8:	8fb1003c 	lw	s1,60(sp)
4fc003bc:	8fb00038 	lw	s0,56(sp)
4fc003c0:	00001021 	move	v0,zero
4fc003c4:	03e00008 	jr	ra
4fc003c8:	27bd0050 	addiu	sp,sp,80
4fc003cc:	3c044fc0 	lui	a0,0x4fc0
4fc003d0:	0ff0108e 	jal	0x4fc04238 <printf>
4fc003d4:	24844648 	addiu	a0,a0,17992
4fc003d8:	8e240018 	lw	a0,24(s1)
4fc003dc:	0ff00c5b 	jal	0x4fc0316c <mmm_ao_data>
4fc003e0:	02402821 	move	a1,s2
4fc003e4:	1000ff56 	b	0x4fc00140
4fc003e8:	8e27002c 	lw	a3,44(s1)
4fc003ec:	8e03000c 	lw	v1,12(s0)
4fc003f0:	1860ffdb 	blez	v1,0x4fc00360
4fc003f4:	01402021 	move	a0,t2
4fc003f8:	01202821 	move	a1,t1
4fc003fc:	00000000 	nop
4fc00400:	84b80000 	lh	t8,0(a1)
4fc00404:	25080001 	addiu	t0,t0,1
4fc00408:	00187a00 	sll	t7,t8,0x8
4fc0040c:	ac8f0000 	sw	t7,0(a0)
4fc00410:	8e03000c 	lw	v1,12(s0)
4fc00414:	24840004 	addiu	a0,a0,4
4fc00418:	0103702a 	slt	t6,t0,v1
4fc0041c:	15c0fff8 	bnez	t6,0x4fc00400
4fc00420:	24a50002 	addiu	a1,a1,2
4fc00424:	24060008 	li	a2,8
4fc00428:	ae43001c 	sw	v1,28(s2)
4fc0042c:	ae460020 	sw	a2,32(s2)
4fc00430:	8e050008 	lw	a1,8(s0)
4fc00434:	1000ffcf 	b	0x4fc00374
4fc00438:	ae450018 	sw	a1,24(s2)
4fc0043c:	3c124d41 	lui	s2,0x4d41
4fc00440:	36454903 	ori	a1,s2,0x4903
4fc00444:	0ff00c4c 	jal	0x4fc03130 <mmm_ai_cmd>
4fc00448:	00003021 	move	a2,zero
4fc0044c:	8e240018 	lw	a0,24(s1)
4fc00450:	36454f03 	ori	a1,s2,0x4f03
4fc00454:	0ff00c58 	jal	0x4fc03160 <mmm_ao_cmd>
4fc00458:	00003021 	move	a2,zero
4fc0045c:	1000ff20 	b	0x4fc000e0
4fc00460:	ae20002c 	sw	zero,44(s1)
4fc00464:	0ff00c67 	jal	0x4fc0319c <syscall_00160010>
4fc00468:	2404000c 	li	a0,12
4fc0046c:	1000ff66 	b	0x4fc00208
4fc00470:	8e230028 	lw	v1,40(s1)
4fc00474:	8e280010 	lw	t0,16(s1)
4fc00478:	8d120004 	lw	s2,4(t0)
4fc0047c:	0240f809 	jalr	s2
4fc00480:	01002021 	move	a0,t0
4fc00484:	8e25000c 	lw	a1,12(s1)
4fc00488:	10a0ff58 	beqz	a1,0x4fc001ec
4fc0048c:	ae200078 	sw	zero,120(s1)
4fc00490:	8e2d0010 	lw	t5,16(s1)
4fc00494:	afa00030 	sw	zero,48(sp)
4fc00498:	01a02021 	move	a0,t5
4fc0049c:	8db20008 	lw	s2,8(t5)
4fc004a0:	0240f809 	jalr	s2
4fc004a4:	27a50030 	addiu	a1,sp,48
4fc004a8:	8fa60030 	lw	a2,48(sp)
4fc004ac:	3c0c4fc0 	lui	t4,0x4fc0
4fc004b0:	2584465c 	addiu	a0,t4,18012
4fc004b4:	02602821 	move	a1,s3
4fc004b8:	00403821 	move	a3,v0
4fc004bc:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc004c0:	00408021 	move	s0,v0
4fc004c4:	8e2b000c 	lw	t3,12(s1)
4fc004c8:	8fa40030 	lw	a0,48(sp)
4fc004cc:	01603821 	move	a3,t3
4fc004d0:	8d620004 	lw	v0,4(t3)
4fc004d4:	24050001 	li	a1,1
4fc004d8:	0040f809 	jalr	v0
4fc004dc:	02003021 	move	a2,s0
4fc004e0:	10500005 	beq	v0,s0,0x4fc004f8
4fc004e4:	3c0f4fc0 	lui	t7,0x4fc0
4fc004e8:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc004ec:	25e44680 	addiu	a0,t7,18048
4fc004f0:	240efffc 	li	t6,-4
4fc004f4:	ae2e0028 	sw	t6,40(s1)
4fc004f8:	8e390010 	lw	t9,16(s1)
4fc004fc:	8f38000c 	lw	t8,12(t9)
4fc00500:	0300f809 	jalr	t8
4fc00504:	03202021 	move	a0,t9
4fc00508:	1000ff39 	b	0x4fc001f0
4fc0050c:	3c1f4fc0 	lui	ra,0x4fc0

4fc00510 <audio_encoder_cmd>:
4fc00510:	27bdff20 	addiu	sp,sp,-224
4fc00514:	afb600d8 	sw	s6,216(sp)
4fc00518:	00a0b021 	move	s6,a1
4fc0051c:	3c05ffbe 	lui	a1,0xffbe
4fc00520:	34a2bb00 	ori	v0,a1,0xbb00
4fc00524:	02c21021 	addu	v0,s6,v0
4fc00528:	2c43000b 	sltiu	v1,v0,11
4fc0052c:	afb500d4 	sw	s5,212(sp)
4fc00530:	afb400d0 	sw	s4,208(sp)
4fc00534:	afb300cc 	sw	s3,204(sp)
4fc00538:	afbf00dc 	sw	ra,220(sp)
4fc0053c:	afb200c8 	sw	s2,200(sp)
4fc00540:	afb100c4 	sw	s1,196(sp)
4fc00544:	afb000c0 	sw	s0,192(sp)
4fc00548:	00809821 	move	s3,a0
4fc0054c:	00c0a821 	move	s5,a2
4fc00550:	10600007 	beqz	v1,0x4fc00570
4fc00554:	0000a021 	move	s4,zero
4fc00558:	3c084fc0 	lui	t0,0x4fc0
4fc0055c:	00023080 	sll	a2,v0,0x2
4fc00560:	250743f4 	addiu	a3,t0,17396
4fc00564:	7cc7200a 	lwx	a0,a3(a2)
4fc00568:	00800008 	jr	a0
4fc0056c:	00000000 	nop
4fc00570:	3c0e4fc0 	lui	t6,0x4fc0
4fc00574:	3c134fc0 	lui	s3,0x4fc0
4fc00578:	25c44698 	addiu	a0,t6,18072
4fc0057c:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc00580:	266545e0 	addiu	a1,s3,17888
4fc00584:	2414ffff 	li	s4,-1
4fc00588:	02801021 	move	v0,s4
4fc0058c:	8fbf00dc 	lw	ra,220(sp)
4fc00590:	8fb600d8 	lw	s6,216(sp)
4fc00594:	8fb500d4 	lw	s5,212(sp)
4fc00598:	8fb400d0 	lw	s4,208(sp)
4fc0059c:	8fb300cc 	lw	s3,204(sp)
4fc005a0:	8fb200c8 	lw	s2,200(sp)
4fc005a4:	8fb100c4 	lw	s1,196(sp)
4fc005a8:	8fb000c0 	lw	s0,192(sp)
4fc005ac:	03e00008 	jr	ra
4fc005b0:	27bd00e0 	addiu	sp,sp,224
4fc005b4:	3c0f4fc0 	lui	t7,0x4fc0
4fc005b8:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc005bc:	25e446a8 	addiu	a0,t7,18088
4fc005c0:	8e66000c 	lw	a2,12(s3)
4fc005c4:	10c0001f 	beqz	a2,0x4fc00644
4fc005c8:	3c054fc0 	lui	a1,0x4fc0
4fc005cc:	8e780020 	lw	t8,32(s3)
4fc005d0:	afa000b8 	sw	zero,184(sp)
4fc005d4:	afa000bc 	sw	zero,188(sp)
4fc005d8:	8f120010 	lw	s2,16(t8)
4fc005dc:	8e640024 	lw	a0,36(s3)
4fc005e0:	27a500b8 	addiu	a1,sp,184
4fc005e4:	0240f809 	jalr	s2
4fc005e8:	27a600bc 	addiu	a2,sp,188
4fc005ec:	8fb100bc 	lw	s1,188(sp)
4fc005f0:	1220000f 	beqz	s1,0x4fc00630
4fc005f4:	00004821 	move	t1,zero
4fc005f8:	8e79000c 	lw	t9,12(s3)
4fc005fc:	afa00010 	sw	zero,16(sp)
4fc00600:	03202021 	move	a0,t9
4fc00604:	8f340008 	lw	s4,8(t9)
4fc00608:	00003021 	move	a2,zero
4fc0060c:	0280f809 	jalr	s4
4fc00610:	00003821 	move	a3,zero
4fc00614:	8e67000c 	lw	a3,12(s3)
4fc00618:	8fa400b8 	lw	a0,184(sp)
4fc0061c:	8fa600bc 	lw	a2,188(sp)
4fc00620:	8ce20004 	lw	v0,4(a3)
4fc00624:	0040f809 	jalr	v0
4fc00628:	24050001 	li	a1,1
4fc0062c:	00004821 	move	t1,zero
4fc00630:	0000f821 	move	ra,zero
4fc00634:	ae690030 	sw	t1,48(s3)
4fc00638:	ae7f0034 	sw	ra,52(s3)
4fc0063c:	ae600094 	sw	zero,148(s3)
4fc00640:	3c054fc0 	lui	a1,0x4fc0
4fc00644:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc00648:	24a446bc 	addiu	a0,a1,18108
4fc0064c:	8e640014 	lw	a0,20(s3)
4fc00650:	3c034d41 	lui	v1,0x4d41
4fc00654:	34654902 	ori	a1,v1,0x4902
4fc00658:	0ff00c4c 	jal	0x4fc03130 <mmm_ai_cmd>
4fc0065c:	00003021 	move	a2,zero
4fc00660:	2404000a 	li	a0,10
4fc00664:	0ff00c67 	jal	0x4fc0319c <syscall_00160010>
4fc00668:	0040a021 	move	s4,v0
4fc0066c:	1680ffc7 	bnez	s4,0x4fc0058c
4fc00670:	02801021 	move	v0,s4
4fc00674:	00000000 	nop
4fc00678:	240f0001 	li	t7,1
4fc0067c:	ae76007c 	sw	s6,124(s3)
4fc00680:	ae750084 	sw	s5,132(s3)
4fc00684:	ae6f0080 	sw	t7,128(s3)
4fc00688:	0ff01032 	jal	0x4fc040c8 <sem_wait>
4fc0068c:	26640088 	addiu	a0,s3,136
4fc00690:	02801021 	move	v0,s4
4fc00694:	8fbf00dc 	lw	ra,220(sp)
4fc00698:	8fb600d8 	lw	s6,216(sp)
4fc0069c:	8fb500d4 	lw	s5,212(sp)
4fc006a0:	8fb400d0 	lw	s4,208(sp)
4fc006a4:	8fb300cc 	lw	s3,204(sp)
4fc006a8:	8fb200c8 	lw	s2,200(sp)
4fc006ac:	8fb100c4 	lw	s1,196(sp)
4fc006b0:	8fb000c0 	lw	s0,192(sp)
4fc006b4:	03e00008 	jr	ra
4fc006b8:	27bd00e0 	addiu	sp,sp,224
4fc006bc:	3c0f4fc0 	lui	t7,0x4fc0
4fc006c0:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc006c4:	25e446d0 	addiu	a0,t7,18128
4fc006c8:	3c0e4fc0 	lui	t6,0x4fc0
4fc006cc:	25cd4390 	addiu	t5,t6,17296
4fc006d0:	95cc4390 	lhu	t4,17296(t6)
4fc006d4:	91b40002 	lbu	s4,2(t5)
4fc006d8:	27a40023 	addiu	a0,sp,35
4fc006dc:	00002821 	move	a1,zero
4fc006e0:	24060061 	li	a2,97
4fc006e4:	a7ac0020 	sh	t4,32(sp)
4fc006e8:	0ff00ca8 	jal	0x4fc032a0 <memset>
4fc006ec:	a3b40022 	sb	s4,34(sp)
4fc006f0:	8e620020 	lw	v0,32(s3)
4fc006f4:	544000cb 	bnezl	v0,0x4fc00a24
4fc006f8:	8c500018 	lw	s0,24(v0)
4fc006fc:	27b10020 	addiu	s1,sp,32
4fc00700:	02202021 	move	a0,s1
4fc00704:	02a02821 	move	a1,s5
4fc00708:	0ff00c7e 	jal	0x4fc031f8 <strcat>
4fc0070c:	3c124fc0 	lui	s2,0x4fc0
4fc00710:	264546e0 	addiu	a1,s2,18144
4fc00714:	0ff00c7e 	jal	0x4fc031f8 <strcat>
4fc00718:	02202021 	move	a0,s1
4fc0071c:	3c184fc0 	lui	t8,0x4fc0
4fc00720:	271245e0 	addiu	s2,t8,17888
4fc00724:	3c164fc0 	lui	s6,0x4fc0
4fc00728:	26c446e4 	addiu	a0,s6,18148
4fc0072c:	02402821 	move	a1,s2
4fc00730:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc00734:	02203021 	move	a2,s1
4fc00738:	02202021 	move	a0,s1
4fc0073c:	0ff01091 	jal	0x4fc04244 <dlopen>
4fc00740:	24050001 	li	a1,1
4fc00744:	104000a3 	beqz	v0,0x4fc009d4
4fc00748:	ae62001c 	sw	v0,28(s3)
4fc0074c:	3c1f4fc0 	lui	ra,0x4fc0
4fc00750:	27e546f8 	addiu	a1,ra,18168
4fc00754:	0ff01097 	jal	0x4fc0425c <dlsym>
4fc00758:	00402021 	move	a0,v0
4fc0075c:	504000ac 	beqzl	v0,0x4fc00a10
4fc00760:	8e64001c 	lw	a0,28(s3)
4fc00764:	0040f809 	jalr	v0
4fc00768:	00000000 	nop
4fc0076c:	104000a7 	beqz	v0,0x4fc00a0c
4fc00770:	ae620020 	sw	v0,32(s3)
4fc00774:	ae600078 	sw	zero,120(s3)
4fc00778:	8c420008 	lw	v0,8(v0)
4fc0077c:	0040f809 	jalr	v0
4fc00780:	26a40008 	addiu	a0,s5,8
4fc00784:	144000b9 	bnez	v0,0x4fc00a6c
4fc00788:	ae620024 	sw	v0,36(s3)
4fc0078c:	8e64001c 	lw	a0,28(s3)
4fc00790:	ae600020 	sw	zero,32(s3)
4fc00794:	0ff01094 	jal	0x4fc04250 <dlclose>
4fc00798:	3c154fc0 	lui	s5,0x4fc0
4fc0079c:	26a44708 	addiu	a0,s5,18184
4fc007a0:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc007a4:	02402821 	move	a1,s2
4fc007a8:	2402ffff 	li	v0,-1
4fc007ac:	2410ffff 	li	s0,-1
4fc007b0:	ae620028 	sw	v0,40(s3)
4fc007b4:	0200a021 	move	s4,s0
4fc007b8:	00006821 	move	t5,zero
4fc007bc:	0000a821 	move	s5,zero
4fc007c0:	ae6d0030 	sw	t5,48(s3)
4fc007c4:	ae750034 	sw	s5,52(s3)
4fc007c8:	02801021 	move	v0,s4
4fc007cc:	8fbf00dc 	lw	ra,220(sp)
4fc007d0:	8fb600d8 	lw	s6,216(sp)
4fc007d4:	8fb500d4 	lw	s5,212(sp)
4fc007d8:	8fb400d0 	lw	s4,208(sp)
4fc007dc:	8fb300cc 	lw	s3,204(sp)
4fc007e0:	8fb200c8 	lw	s2,200(sp)
4fc007e4:	8fb100c4 	lw	s1,196(sp)
4fc007e8:	8fb000c0 	lw	s0,192(sp)
4fc007ec:	03e00008 	jr	ra
4fc007f0:	27bd00e0 	addiu	sp,sp,224
4fc007f4:	8e700030 	lw	s0,48(s3)
4fc007f8:	8e710034 	lw	s1,52(s3)
4fc007fc:	001056c2 	srl	t2,s0,0x1b
4fc00800:	00114140 	sll	t0,s1,0x5
4fc00804:	010a5825 	or	t3,t0,t2
4fc00808:	00102140 	sll	a0,s0,0x5
4fc0080c:	0090182b 	sltu	v1,a0,s0
4fc00810:	01712823 	subu	a1,t3,s1
4fc00814:	0090c823 	subu	t9,a0,s0
4fc00818:	00a34823 	subu	t1,a1,v1
4fc0081c:	0009f880 	sll	ra,t1,0x2
4fc00820:	00191782 	srl	v0,t9,0x1e
4fc00824:	0019c080 	sll	t8,t9,0x2
4fc00828:	03105821 	addu	t3,t8,s0
4fc0082c:	03e27825 	or	t7,ra,v0
4fc00830:	0170702b 	sltu	t6,t3,s0
4fc00834:	01f16821 	addu	t5,t7,s1
4fc00838:	8e72003c 	lw	s2,60(s3)
4fc0083c:	01ae6021 	addu	t4,t5,t6
4fc00840:	000c40c0 	sll	t0,t4,0x3
4fc00844:	000b5742 	srl	t2,t3,0x1d
4fc00848:	02403021 	move	a2,s2
4fc0084c:	00003821 	move	a3,zero
4fc00850:	010a2825 	or	a1,t0,t2
4fc00854:	0ff00cf0 	jal	0x4fc033c0 <__divdi3>
4fc00858:	000b20c0 	sll	a0,t3,0x3
4fc0085c:	3c044fc0 	lui	a0,0x4fc0
4fc00860:	24844720 	addiu	a0,a0,18208
4fc00864:	00402821 	move	a1,v0
4fc00868:	02003021 	move	a2,s0
4fc0086c:	02203821 	move	a3,s1
4fc00870:	0ff0108e 	jal	0x4fc04238 <printf>
4fc00874:	afb20010 	sw	s2,16(sp)
4fc00878:	8e66009c 	lw	a2,156(s3)
4fc0087c:	54c0ff7f 	bnezl	a2,0x4fc0067c
4fc00880:	240f0001 	li	t7,1
4fc00884:	3c124d41 	lui	s2,0x4d41
4fc00888:	8e640014 	lw	a0,20(s3)
4fc0088c:	36454903 	ori	a1,s2,0x4903
4fc00890:	0ff00c4c 	jal	0x4fc03130 <mmm_ai_cmd>
4fc00894:	00003021 	move	a2,zero
4fc00898:	1000ff78 	b	0x4fc0067c
4fc0089c:	240f0001 	li	t7,1
4fc008a0:	3c074fc0 	lui	a3,0x4fc0
4fc008a4:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc008a8:	24e4473c 	addiu	a0,a3,18236
4fc008ac:	1000fff3 	b	0x4fc0087c
4fc008b0:	8e66009c 	lw	a2,156(s3)
4fc008b4:	3c114fc0 	lui	s1,0x4fc0
4fc008b8:	26244750 	addiu	a0,s1,18256
4fc008bc:	02a02821 	move	a1,s5
4fc008c0:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc008c4:	24140001 	li	s4,1
4fc008c8:	12b4005d 	beq	s5,s4,0x4fc00a40
4fc008cc:	ae75009c 	sw	s5,156(s3)
4fc008d0:	3c0c4d41 	lui	t4,0x4d41
4fc008d4:	8e640018 	lw	a0,24(s3)
4fc008d8:	35854f04 	ori	a1,t4,0x4f04
4fc008dc:	0ff00c58 	jal	0x4fc03160 <mmm_ao_cmd>
4fc008e0:	00003021 	move	a2,zero
4fc008e4:	1000ff64 	b	0x4fc00678
4fc008e8:	0040a021 	move	s4,v0
4fc008ec:	8e63002c 	lw	v1,44(s3)
4fc008f0:	2c760003 	sltiu	s6,v1,3
4fc008f4:	12c00041 	beqz	s6,0x4fc009fc
4fc008f8:	24190004 	li	t9,4
4fc008fc:	aea30004 	sw	v1,4(s5)
4fc00900:	aea0000c 	sw	zero,12(s5)
4fc00904:	8e6a0038 	lw	t2,56(s3)
4fc00908:	8e660030 	lw	a2,48(s3)
4fc0090c:	8e670034 	lw	a3,52(s3)
4fc00910:	01460019 	multu	t2,a2
4fc00914:	00005810 	mfhi	t3
4fc00918:	00004821 	move	t1,zero
4fc0091c:	71474002 	mul	t0,t2,a3
4fc00920:	70c92802 	mul	a1,a2,t1
4fc00924:	3c1f4d41 	lui	ra,0x4d41
4fc00928:	27a60018 	addiu	a2,sp,24
4fc0092c:	010b2021 	addu	a0,t0,t3
4fc00930:	00a41021 	addu	v0,a1,a0
4fc00934:	aea20000 	sw	v0,0(s5)
4fc00938:	37e54941 	ori	a1,ra,0x4941
4fc0093c:	0ff00c4c 	jal	0x4fc03130 <mmm_ai_cmd>
4fc00940:	8e640014 	lw	a0,20(s3)
4fc00944:	8fb30018 	lw	s3,24(sp)
4fc00948:	8ea50000 	lw	a1,0(s5)
4fc0094c:	a2b30008 	sb	s3,8(s5)
4fc00950:	3c154fc0 	lui	s5,0x4fc0
4fc00954:	26a44770 	addiu	a0,s5,18288
4fc00958:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc0095c:	326600ff 	andi	a2,s3,0xff
4fc00960:	1000ff0a 	b	0x4fc0058c
4fc00964:	02801021 	move	v0,s4
4fc00968:	02a02021 	move	a0,s5
4fc0096c:	26650094 	addiu	a1,s3,148
4fc00970:	0ff00c61 	jal	0x4fc03184 <syscall_0016000d>
4fc00974:	24060004 	li	a2,4
4fc00978:	1000ff40 	b	0x4fc0067c
4fc0097c:	240f0001 	li	t7,1
4fc00980:	3c164fc0 	lui	s6,0x4fc0
4fc00984:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc00988:	26c44784 	addiu	a0,s6,18308
4fc0098c:	0000a821 	move	s5,zero
4fc00990:	00006821 	move	t5,zero
4fc00994:	ae600094 	sw	zero,148(s3)
4fc00998:	ae6d0030 	sw	t5,48(s3)
4fc0099c:	1000ff8a 	b	0x4fc007c8
4fc009a0:	ae750034 	sw	s5,52(s3)
4fc009a4:	8e720038 	lw	s2,56(s3)
4fc009a8:	8e6e0030 	lw	t6,48(s3)
4fc009ac:	8e710034 	lw	s1,52(s3)
4fc009b0:	024e0019 	multu	s2,t6
4fc009b4:	00007810 	mfhi	t7
4fc009b8:	00006821 	move	t5,zero
4fc009bc:	72518002 	mul	s0,s2,s1
4fc009c0:	71cd6002 	mul	t4,t6,t5
4fc009c4:	020f5021 	addu	t2,s0,t7
4fc009c8:	018a5821 	addu	t3,t4,t2
4fc009cc:	1000feee 	b	0x4fc00588
4fc009d0:	aeab0000 	sw	t3,0(s5)
4fc009d4:	0ff0109a 	jal	0x4fc04268 <dlerror>
4fc009d8:	2410ffff 	li	s0,-1
4fc009dc:	3c194fc0 	lui	t9,0x4fc0
4fc009e0:	27244798 	addiu	a0,t9,18328
4fc009e4:	02402821 	move	a1,s2
4fc009e8:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc009ec:	00403021 	move	a2,v0
4fc009f0:	2402fffa 	li	v0,-6
4fc009f4:	1000ff6f 	b	0x4fc007b4
4fc009f8:	ae620028 	sw	v0,40(s3)
4fc009fc:	aeb90004 	sw	t9,4(s5)
4fc00a00:	8e780028 	lw	t8,40(s3)
4fc00a04:	1000ffbf 	b	0x4fc00904
4fc00a08:	aeb8000c 	sw	t8,12(s5)
4fc00a0c:	8e64001c 	lw	a0,28(s3)
4fc00a10:	0ff01094 	jal	0x4fc04250 <dlclose>
4fc00a14:	2410ffff 	li	s0,-1
4fc00a18:	2402fffb 	li	v0,-5
4fc00a1c:	1000ff65 	b	0x4fc007b4
4fc00a20:	ae620028 	sw	v0,40(s3)
4fc00a24:	0200f809 	jalr	s0
4fc00a28:	8e640024 	lw	a0,36(s3)
4fc00a2c:	8e64001c 	lw	a0,28(s3)
4fc00a30:	0ff01094 	jal	0x4fc04250 <dlclose>
4fc00a34:	ae600024 	sw	zero,36(s3)
4fc00a38:	1000ff30 	b	0x4fc006fc
4fc00a3c:	ae600020 	sw	zero,32(s3)
4fc00a40:	8e640014 	lw	a0,20(s3)
4fc00a44:	3c104d41 	lui	s0,0x4d41
4fc00a48:	36054902 	ori	a1,s0,0x4902
4fc00a4c:	0ff00c4c 	jal	0x4fc03130 <mmm_ai_cmd>
4fc00a50:	00003021 	move	a2,zero
4fc00a54:	8e640018 	lw	a0,24(s3)
4fc00a58:	36054f02 	ori	a1,s0,0x4f02
4fc00a5c:	0ff00c58 	jal	0x4fc03160 <mmm_ao_cmd>
4fc00a60:	00003021 	move	a2,zero
4fc00a64:	1000ff01 	b	0x4fc0066c
4fc00a68:	0040a021 	move	s4,v0
4fc00a6c:	8e630020 	lw	v1,32(s3)
4fc00a70:	00402021 	move	a0,v0
4fc00a74:	8c74000c 	lw	s4,12(v1)
4fc00a78:	0280f809 	jalr	s4
4fc00a7c:	27a500a8 	addiu	a1,sp,168
4fc00a80:	0440ff49 	bltz	v0,0x4fc007a8
4fc00a84:	8fa600ac 	lw	a2,172(sp)
4fc00a88:	8fa700a8 	lw	a3,168(sp)
4fc00a8c:	3c044fc0 	lui	a0,0x4fc0
4fc00a90:	248447a0 	addiu	a0,a0,18336
4fc00a94:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc00a98:	02402821 	move	a1,s2
4fc00a9c:	8fa400a8 	lw	a0,168(sp)
4fc00aa0:	8e690074 	lw	t1,116(s3)
4fc00aa4:	0124282a 	slt	a1,t1,a0
4fc00aa8:	10a00032 	beqz	a1,0x4fc00b74
4fc00aac:	0240b021 	move	s6,s2
4fc00ab0:	8e620040 	lw	v0,64(s3)
4fc00ab4:	1440007c 	bnez	v0,0x4fc00ca8
4fc00ab8:	ae640074 	sw	a0,116(s3)
4fc00abc:	0ff00c76 	jal	0x4fc031d8
4fc00ac0:	00042040 	sll	a0,a0,0x1
4fc00ac4:	10400013 	beqz	v0,0x4fc00b14
4fc00ac8:	ae620040 	sw	v0,64(s3)
4fc00acc:	8e640044 	lw	a0,68(s3)
4fc00ad0:	14800079 	bnez	a0,0x4fc00cb8
4fc00ad4:	00000000 	nop
4fc00ad8:	8e660074 	lw	a2,116(s3)
4fc00adc:	0ff00c76 	jal	0x4fc031d8
4fc00ae0:	00062040 	sll	a0,a2,0x1
4fc00ae4:	1040000b 	beqz	v0,0x4fc00b14
4fc00ae8:	ae620044 	sw	v0,68(s3)
4fc00aec:	8e640050 	lw	a0,80(s3)
4fc00af0:	50800004 	beqzl	a0,0x4fc00b04
4fc00af4:	8e6b0074 	lw	t3,116(s3)
4fc00af8:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc00afc:	00000000 	nop
4fc00b00:	8e6b0074 	lw	t3,116(s3)
4fc00b04:	0ff00c76 	jal	0x4fc031d8
4fc00b08:	000b2040 	sll	a0,t3,0x1
4fc00b0c:	14400005 	bnez	v0,0x4fc00b24
4fc00b10:	ae620050 	sw	v0,80(s3)
4fc00b14:	2402fffe 	li	v0,-2
4fc00b18:	2410ffff 	li	s0,-1
4fc00b1c:	1000ff25 	b	0x4fc007b4
4fc00b20:	ae620028 	sw	v0,40(s3)
4fc00b24:	8e680074 	lw	t0,116(s3)
4fc00b28:	00402021 	move	a0,v0
4fc00b2c:	00083080 	sll	a2,t0,0x2
4fc00b30:	0ff00c64 	jal	0x4fc03190 <syscall_0016000e>
4fc00b34:	00002821 	move	a1,zero
4fc00b38:	8e640054 	lw	a0,84(s3)
4fc00b3c:	50800004 	beqzl	a0,0x4fc00b50
4fc00b40:	8e670074 	lw	a3,116(s3)
4fc00b44:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc00b48:	00000000 	nop
4fc00b4c:	8e670074 	lw	a3,116(s3)
4fc00b50:	0ff00c76 	jal	0x4fc031d8
4fc00b54:	00072040 	sll	a0,a3,0x1
4fc00b58:	1040ffee 	beqz	v0,0x4fc00b14
4fc00b5c:	ae620054 	sw	v0,84(s3)
4fc00b60:	8e6a0074 	lw	t2,116(s3)
4fc00b64:	00402021 	move	a0,v0
4fc00b68:	000a3080 	sll	a2,t2,0x2
4fc00b6c:	0ff00c64 	jal	0x4fc03190 <syscall_0016000e>
4fc00b70:	00002821 	move	a1,zero
4fc00b74:	3c124fc0 	lui	s2,0x4fc0
4fc00b78:	265447d0 	addiu	s4,s2,18384
4fc00b7c:	02c02821 	move	a1,s6
4fc00b80:	240601bf 	li	a2,447
4fc00b84:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc00b88:	02802021 	move	a0,s4
4fc00b8c:	8eaf0008 	lw	t7,8(s5)
4fc00b90:	3c181062 	lui	t8,0x1062
4fc00b94:	37114dd3 	ori	s1,t8,0x4dd3
4fc00b98:	01f10018 	mult	t7,s1
4fc00b9c:	00008010 	mfhi	s0
4fc00ba0:	3c054fc0 	lui	a1,0x4fc0
4fc00ba4:	000f6fc3 	sra	t5,t7,0x1f
4fc00ba8:	80ac436c 	lb	t4,17260(a1)
4fc00bac:	00107183 	sra	t6,s0,0x6
4fc00bb0:	01cd8023 	subu	s0,t6,t5
4fc00bb4:	1190000a 	beq	t4,s0,0x4fc00be0
4fc00bb8:	00003021 	move	a2,zero
4fc00bbc:	24a3436c 	addiu	v1,a1,17260
4fc00bc0:	24bf436c 	addiu	ra,a1,17260
4fc00bc4:	7cdfc98a 	lbux	t9,ra(a2)
4fc00bc8:	13200042 	beqz	t9,0x4fc00cd4
4fc00bcc:	24630001 	addiu	v1,v1,1
4fc00bd0:	24c60001 	addiu	a2,a2,1
4fc00bd4:	80620000 	lb	v0,0(v1)
4fc00bd8:	1450fff9 	bne	v0,s0,0x4fc00bc0
4fc00bdc:	3c054fc0 	lui	a1,0x4fc0
4fc00be0:	3c0c4fc0 	lui	t4,0x4fc0
4fc00be4:	00063880 	sll	a3,a2,0x2
4fc00be8:	258a4344 	addiu	t2,t4,17220
4fc00bec:	3c084fc0 	lui	t0,0x4fc0
4fc00bf0:	7cea580a 	lwx	t3,t2(a3)
4fc00bf4:	250447d8 	addiu	a0,t0,18392
4fc00bf8:	01603821 	move	a3,t3
4fc00bfc:	ae6b0038 	sw	t3,56(s3)
4fc00c00:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc00c04:	02c02821 	move	a1,s6
4fc00c08:	8ea40008 	lw	a0,8(s5)
4fc00c0c:	8fa900a8 	lw	t1,168(sp)
4fc00c10:	ae64003c 	sw	a0,60(s3)
4fc00c14:	8ea50008 	lw	a1,8(s5)
4fc00c18:	8e640014 	lw	a0,20(s3)
4fc00c1c:	afa5008c 	sw	a1,140(sp)
4fc00c20:	8ea3000c 	lw	v1,12(s5)
4fc00c24:	3c124d41 	lui	s2,0x4d41
4fc00c28:	36454901 	ori	a1,s2,0x4901
4fc00c2c:	27a60088 	addiu	a2,sp,136
4fc00c30:	2a15000d 	slti	s5,s0,13
4fc00c34:	afa30090 	sw	v1,144(sp)
4fc00c38:	0ff00c4c 	jal	0x4fc03130 <mmm_ai_cmd>
4fc00c3c:	afa90088 	sw	t1,136(sp)
4fc00c40:	12a00021 	beqz	s5,0x4fc00cc8
4fc00c44:	8e640018 	lw	a0,24(s3)
4fc00c48:	36454f32 	ori	a1,s2,0x4f32
4fc00c4c:	24060240 	li	a2,576
4fc00c50:	0ff00c58 	jal	0x4fc03160 <mmm_ao_cmd>
4fc00c54:	3c104d41 	lui	s0,0x4d41
4fc00c58:	8e640018 	lw	a0,24(s3)
4fc00c5c:	36054f33 	ori	a1,s0,0x4f33
4fc00c60:	0ff00c58 	jal	0x4fc03160 <mmm_ao_cmd>
4fc00c64:	24060005 	li	a2,5
4fc00c68:	8e640018 	lw	a0,24(s3)
4fc00c6c:	8fae0090 	lw	t6,144(sp)
4fc00c70:	8fad008c 	lw	t5,140(sp)
4fc00c74:	36054f01 	ori	a1,s0,0x4f01
4fc00c78:	27a60098 	addiu	a2,sp,152
4fc00c7c:	afae0098 	sw	t6,152(sp)
4fc00c80:	afad009c 	sw	t5,156(sp)
4fc00c84:	0ff00c58 	jal	0x4fc03160 <mmm_ao_cmd>
4fc00c88:	afa000a0 	sw	zero,160(sp)
4fc00c8c:	00408021 	move	s0,v0
4fc00c90:	02802021 	move	a0,s4
4fc00c94:	02c02821 	move	a1,s6
4fc00c98:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc00c9c:	240601e9 	li	a2,489
4fc00ca0:	1000fec5 	b	0x4fc007b8
4fc00ca4:	0200a021 	move	s4,s0
4fc00ca8:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc00cac:	00402021 	move	a0,v0
4fc00cb0:	1000ff82 	b	0x4fc00abc
4fc00cb4:	8e640074 	lw	a0,116(s3)
4fc00cb8:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc00cbc:	00000000 	nop
4fc00cc0:	1000ff86 	b	0x4fc00adc
4fc00cc4:	8e660074 	lw	a2,116(s3)
4fc00cc8:	36454f32 	ori	a1,s2,0x4f32
4fc00ccc:	1000ffe0 	b	0x4fc00c50
4fc00cd0:	24060c00 	li	a2,3072
4fc00cd4:	3c144fc0 	lui	s4,0x4fc0
4fc00cd8:	02003021 	move	a2,s0
4fc00cdc:	26844800 	addiu	a0,s4,18432
4fc00ce0:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc00ce4:	02c02821 	move	a1,s6
4fc00ce8:	2410ffff 	li	s0,-1
4fc00cec:	2402fffd 	li	v0,-3
4fc00cf0:	1000feb0 	b	0x4fc007b4
4fc00cf4:	ae620028 	sw	v0,40(s3)

4fc00cf8 <audio_encoder_close>:
4fc00cf8:	27bdffe0 	addiu	sp,sp,-32
4fc00cfc:	afb10014 	sw	s1,20(sp)
4fc00d00:	afb00010 	sw	s0,16(sp)
4fc00d04:	afbf0018 	sw	ra,24(sp)
4fc00d08:	00808821 	move	s1,a0
4fc00d0c:	10800022 	beqz	a0,0x4fc00d98
4fc00d10:	00808021 	move	s0,a0
4fc00d14:	8c820020 	lw	v0,32(a0)
4fc00d18:	54400025 	bnezl	v0,0x4fc00db0
4fc00d1c:	8c840024 	lw	a0,36(a0)
4fc00d20:	8e24001c 	lw	a0,28(s1)
4fc00d24:	14800028 	bnez	a0,0x4fc00dc8
4fc00d28:	00000000 	nop
4fc00d2c:	8e240000 	lw	a0,0(s1)
4fc00d30:	24030004 	li	v1,4
4fc00d34:	ae23002c 	sw	v1,44(s1)
4fc00d38:	0ff01044 	jal	0x4fc04110 <pthread_join>
4fc00d3c:	00002821 	move	a1,zero
4fc00d40:	8e240044 	lw	a0,68(s1)
4fc00d44:	1480002c 	bnez	a0,0x4fc00df8
4fc00d48:	00000000 	nop
4fc00d4c:	8e240040 	lw	a0,64(s1)
4fc00d50:	1480002f 	bnez	a0,0x4fc00e10
4fc00d54:	00000000 	nop
4fc00d58:	8e240054 	lw	a0,84(s1)
4fc00d5c:	14800032 	bnez	a0,0x4fc00e28
4fc00d60:	00000000 	nop
4fc00d64:	8e240050 	lw	a0,80(s1)
4fc00d68:	14800035 	bnez	a0,0x4fc00e40
4fc00d6c:	00000000 	nop
4fc00d70:	8e240014 	lw	a0,20(s1)
4fc00d74:	14800038 	bnez	a0,0x4fc00e58
4fc00d78:	00000000 	nop
4fc00d7c:	8e240018 	lw	a0,24(s1)
4fc00d80:	1480003b 	bnez	a0,0x4fc00e70
4fc00d84:	00000000 	nop
4fc00d88:	0ff0102f 	jal	0x4fc040bc <sem_destroy>
4fc00d8c:	26240088 	addiu	a0,s1,136
4fc00d90:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc00d94:	02202021 	move	a0,s1
4fc00d98:	8fbf0018 	lw	ra,24(sp)
4fc00d9c:	8fb10014 	lw	s1,20(sp)
4fc00da0:	8fb00010 	lw	s0,16(sp)
4fc00da4:	03e00008 	jr	ra
4fc00da8:	27bd0020 	addiu	sp,sp,32
4fc00dac:	00000000 	nop
4fc00db0:	54800033 	bnezl	a0,0x4fc00e80
4fc00db4:	8c420018 	lw	v0,24(v0)
4fc00db8:	ae000020 	sw	zero,32(s0)
4fc00dbc:	8e24001c 	lw	a0,28(s1)
4fc00dc0:	5080ffdb 	beqzl	a0,0x4fc00d30
4fc00dc4:	8e240000 	lw	a0,0(s1)
4fc00dc8:	0ff01094 	jal	0x4fc04250 <dlclose>
4fc00dcc:	00000000 	nop
4fc00dd0:	8e240000 	lw	a0,0(s1)
4fc00dd4:	24030004 	li	v1,4
4fc00dd8:	ae20001c 	sw	zero,28(s1)
4fc00ddc:	ae23002c 	sw	v1,44(s1)
4fc00de0:	0ff01044 	jal	0x4fc04110 <pthread_join>
4fc00de4:	00002821 	move	a1,zero
4fc00de8:	8e240044 	lw	a0,68(s1)
4fc00dec:	5080ffd8 	beqzl	a0,0x4fc00d50
4fc00df0:	8e240040 	lw	a0,64(s1)
4fc00df4:	00000000 	nop
4fc00df8:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc00dfc:	00000000 	nop
4fc00e00:	8e240040 	lw	a0,64(s1)
4fc00e04:	1080ffd4 	beqz	a0,0x4fc00d58
4fc00e08:	ae200044 	sw	zero,68(s1)
4fc00e0c:	00000000 	nop
4fc00e10:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc00e14:	00000000 	nop
4fc00e18:	8e240054 	lw	a0,84(s1)
4fc00e1c:	1080ffd1 	beqz	a0,0x4fc00d64
4fc00e20:	ae200040 	sw	zero,64(s1)
4fc00e24:	00000000 	nop
4fc00e28:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc00e2c:	00000000 	nop
4fc00e30:	8e240050 	lw	a0,80(s1)
4fc00e34:	1080ffce 	beqz	a0,0x4fc00d70
4fc00e38:	ae200054 	sw	zero,84(s1)
4fc00e3c:	00000000 	nop
4fc00e40:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc00e44:	00000000 	nop
4fc00e48:	8e240014 	lw	a0,20(s1)
4fc00e4c:	1080ffcb 	beqz	a0,0x4fc00d7c
4fc00e50:	ae200050 	sw	zero,80(s1)
4fc00e54:	00000000 	nop
4fc00e58:	0ff00c52 	jal	0x4fc03148 <mmm_ai_close>
4fc00e5c:	00000000 	nop
4fc00e60:	8e240018 	lw	a0,24(s1)
4fc00e64:	1080ffc8 	beqz	a0,0x4fc00d88
4fc00e68:	ae200014 	sw	zero,20(s1)
4fc00e6c:	00000000 	nop
4fc00e70:	0ff00c5e 	jal	0x4fc03178 <mmm_ao_close>
4fc00e74:	00000000 	nop
4fc00e78:	1000ffc3 	b	0x4fc00d88
4fc00e7c:	ae200018 	sw	zero,24(s1)
4fc00e80:	0040f809 	jalr	v0
4fc00e84:	00000000 	nop
4fc00e88:	ae200024 	sw	zero,36(s1)
4fc00e8c:	1000ffcb 	b	0x4fc00dbc
4fc00e90:	ae000020 	sw	zero,32(s0)
4fc00e94:	00000000 	nop

4fc00e98 <audio_encoder_open>:
4fc00e98:	27bdffa8 	addiu	sp,sp,-88
4fc00e9c:	afb20048 	sw	s2,72(sp)
4fc00ea0:	00809021 	move	s2,a0
4fc00ea4:	240400a0 	li	a0,160
4fc00ea8:	afb10044 	sw	s1,68(sp)
4fc00eac:	afb00040 	sw	s0,64(sp)
4fc00eb0:	afbf0050 	sw	ra,80(sp)
4fc00eb4:	0ff00c76 	jal	0x4fc031d8
4fc00eb8:	afb3004c 	sw	s3,76(sp)
4fc00ebc:	00408821 	move	s1,v0
4fc00ec0:	10400074 	beqz	v0,0x4fc01094
4fc00ec4:	00008021 	move	s0,zero
4fc00ec8:	00402021 	move	a0,v0
4fc00ecc:	00002821 	move	a1,zero
4fc00ed0:	0ff00c64 	jal	0x4fc03190 <syscall_0016000e>
4fc00ed4:	240600a0 	li	a2,160
4fc00ed8:	8e430000 	lw	v1,0(s2)
4fc00edc:	24020800 	li	v0,2048
4fc00ee0:	ae23000c 	sw	v1,12(s1)
4fc00ee4:	8e440004 	lw	a0,4(s2)
4fc00ee8:	ae220074 	sw	v0,116(s1)
4fc00eec:	ae240010 	sw	a0,16(s1)
4fc00ef0:	0ff00c76 	jal	0x4fc031d8
4fc00ef4:	24041000 	li	a0,4096
4fc00ef8:	10400063 	beqz	v0,0x4fc01088
4fc00efc:	ae220040 	sw	v0,64(s1)
4fc00f00:	8e250074 	lw	a1,116(s1)
4fc00f04:	0ff00c76 	jal	0x4fc031d8
4fc00f08:	00052040 	sll	a0,a1,0x1
4fc00f0c:	1040005b 	beqz	v0,0x4fc0107c
4fc00f10:	ae220044 	sw	v0,68(s1)
4fc00f14:	8e260074 	lw	a2,116(s1)
4fc00f18:	0ff00c76 	jal	0x4fc031d8
4fc00f1c:	00062080 	sll	a0,a2,0x2
4fc00f20:	10400053 	beqz	v0,0x4fc01070
4fc00f24:	ae220050 	sw	v0,80(s1)
4fc00f28:	8e280074 	lw	t0,116(s1)
4fc00f2c:	00402021 	move	a0,v0
4fc00f30:	00083080 	sll	a2,t0,0x2
4fc00f34:	0ff00c64 	jal	0x4fc03190 <syscall_0016000e>
4fc00f38:	00002821 	move	a1,zero
4fc00f3c:	8e270074 	lw	a3,116(s1)
4fc00f40:	0ff00c76 	jal	0x4fc031d8
4fc00f44:	00072080 	sll	a0,a3,0x2
4fc00f48:	10400046 	beqz	v0,0x4fc01064
4fc00f4c:	ae220054 	sw	v0,84(s1)
4fc00f50:	8e290074 	lw	t1,116(s1)
4fc00f54:	00402021 	move	a0,v0
4fc00f58:	00093080 	sll	a2,t1,0x2
4fc00f5c:	0ff00c64 	jal	0x4fc03190 <syscall_0016000e>
4fc00f60:	00002821 	move	a1,zero
4fc00f64:	0ff00c4a 	jal	0x4fc03128
4fc00f68:	00000000 	nop
4fc00f6c:	1040003a 	beqz	v0,0x4fc01058
4fc00f70:	ae220014 	sw	v0,20(s1)
4fc00f74:	0ff00c55 	jal	0x4fc03154 <mmm_ao_open>
4fc00f78:	00000000 	nop
4fc00f7c:	10400033 	beqz	v0,0x4fc0104c
4fc00f80:	ae220018 	sw	v0,24(s1)
4fc00f84:	26330088 	addiu	s3,s1,136
4fc00f88:	02602021 	move	a0,s3
4fc00f8c:	00002821 	move	a1,zero
4fc00f90:	0ff0102c 	jal	0x4fc040b0 <sem_init>
4fc00f94:	00003021 	move	a2,zero
4fc00f98:	14400029 	bnez	v0,0x4fc01040
4fc00f9c:	27a40010 	addiu	a0,sp,16
4fc00fa0:	0ff01047 	jal	0x4fc0411c <pthread_attr_init>
4fc00fa4:	8e520008 	lw	s2,8(s2)
4fc00fa8:	27a40010 	addiu	a0,sp,16
4fc00fac:	0ff01053 	jal	0x4fc0414c <pthread_attr_setschedpolicy>
4fc00fb0:	24050002 	li	a1,2
4fc00fb4:	27a40010 	addiu	a0,sp,16
4fc00fb8:	0ff0104d 	jal	0x4fc04134 <pthread_attr_setinheritsched>
4fc00fbc:	24050002 	li	a1,2
4fc00fc0:	27a50038 	addiu	a1,sp,56
4fc00fc4:	0ff01059 	jal	0x4fc04164 <pthread_attr_getschedparam>
4fc00fc8:	27a40010 	addiu	a0,sp,16
4fc00fcc:	0ff0105f 	jal	0x4fc0417c <libc_sys_api_91>
4fc00fd0:	24040002 	li	a0,2
4fc00fd4:	00526021 	addu	t4,v0,s2
4fc00fd8:	258bffff 	addiu	t3,t4,-1
4fc00fdc:	27a40010 	addiu	a0,sp,16
4fc00fe0:	27a50038 	addiu	a1,sp,56
4fc00fe4:	0ff01056 	jal	0x4fc04158 <pthread_attr_setschedparam>
4fc00fe8:	afab0038 	sw	t3,56(sp)
4fc00fec:	27a40010 	addiu	a0,sp,16
4fc00ff0:	0ff01050 	jal	0x4fc04140 <pthread_attr_setscope>
4fc00ff4:	24050001 	li	a1,1
4fc00ff8:	3c0a4fc0 	lui	t2,0x4fc0
4fc00ffc:	02202021 	move	a0,s1
4fc01000:	25460020 	addiu	a2,t2,32
4fc01004:	27a50010 	addiu	a1,sp,16
4fc01008:	0ff0103b 	jal	0x4fc040ec <pthread_create>
4fc0100c:	02203821 	move	a3,s1
4fc01010:	00408021 	move	s0,v0
4fc01014:	0ff0104a 	jal	0x4fc04128 <pthread_attr_destroy>
4fc01018:	27a40010 	addiu	a0,sp,16
4fc0101c:	1200002b 	beqz	s0,0x4fc010cc
4fc01020:	3c0d4fc0 	lui	t5,0x4fc0
4fc01024:	25a44814 	addiu	a0,t5,18452
4fc01028:	02402821 	move	a1,s2
4fc0102c:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc01030:	24060001 	li	a2,1
4fc01034:	24100001 	li	s0,1
4fc01038:	0ff0102f 	jal	0x4fc040bc <sem_destroy>
4fc0103c:	02602021 	move	a0,s3
4fc01040:	8e240018 	lw	a0,24(s1)
4fc01044:	0ff00c5e 	jal	0x4fc03178 <mmm_ao_close>
4fc01048:	26100001 	addiu	s0,s0,1
4fc0104c:	8e240014 	lw	a0,20(s1)
4fc01050:	0ff00c52 	jal	0x4fc03148 <mmm_ai_close>
4fc01054:	26100001 	addiu	s0,s0,1
4fc01058:	8e240054 	lw	a0,84(s1)
4fc0105c:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc01060:	26100001 	addiu	s0,s0,1
4fc01064:	8e240050 	lw	a0,80(s1)
4fc01068:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc0106c:	26100001 	addiu	s0,s0,1
4fc01070:	8e240044 	lw	a0,68(s1)
4fc01074:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc01078:	26100001 	addiu	s0,s0,1
4fc0107c:	8e240040 	lw	a0,64(s1)
4fc01080:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc01084:	26100001 	addiu	s0,s0,1
4fc01088:	02202021 	move	a0,s1
4fc0108c:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc01090:	26100001 	addiu	s0,s0,1
4fc01094:	3c0f4fc0 	lui	t7,0x4fc0
4fc01098:	3c0e4fc0 	lui	t6,0x4fc0
4fc0109c:	25e44840 	addiu	a0,t7,18496
4fc010a0:	25c545e0 	addiu	a1,t6,17888
4fc010a4:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc010a8:	02003021 	move	a2,s0
4fc010ac:	00001021 	move	v0,zero
4fc010b0:	8fbf0050 	lw	ra,80(sp)
4fc010b4:	8fb3004c 	lw	s3,76(sp)
4fc010b8:	8fb20048 	lw	s2,72(sp)
4fc010bc:	8fb10044 	lw	s1,68(sp)
4fc010c0:	8fb00040 	lw	s0,64(sp)
4fc010c4:	03e00008 	jr	ra
4fc010c8:	27bd0058 	addiu	sp,sp,88
4fc010cc:	0ff01032 	jal	0x4fc040c8 <sem_wait>
4fc010d0:	02602021 	move	a0,s3
4fc010d4:	1000fff6 	b	0x4fc010b0
4fc010d8:	02201021 	move	v0,s1
4fc010dc:	00000000 	nop

4fc010e0 <mmm_mr_module_init>:
4fc010e0:	27bdffe8 	addiu	sp,sp,-24
4fc010e4:	3c044fc0 	lui	a0,0x4fc0
4fc010e8:	2484485c 	addiu	a0,a0,18524
4fc010ec:	afbf0010 	sw	ra,16(sp)
4fc010f0:	0ff01091 	jal	0x4fc04244 <dlopen>
4fc010f4:	24050001 	li	a1,1
4fc010f8:	3c034fc0 	lui	v1,0x4fc0
4fc010fc:	3c054fc0 	lui	a1,0x4fc0
4fc01100:	24a55018 	addiu	a1,a1,20504
4fc01104:	24040007 	li	a0,7
4fc01108:	10400007 	beqz	v0,0x4fc01128
4fc0110c:	ac625060 	sw	v0,20576(v1)
4fc01110:	0ff01088 	jal	0x4fc04220 <api_install>
4fc01114:	00000000 	nop
4fc01118:	8fbf0010 	lw	ra,16(sp)
4fc0111c:	00001021 	move	v0,zero
4fc01120:	03e00008 	jr	ra
4fc01124:	27bd0018 	addiu	sp,sp,24
4fc01128:	0ff0109a 	jal	0x4fc04268 <dlerror>
4fc0112c:	00000000 	nop
4fc01130:	3c074fc0 	lui	a3,0x4fc0
4fc01134:	3c064fc0 	lui	a2,0x4fc0
4fc01138:	24c54868 	addiu	a1,a2,18536
4fc0113c:	24e44798 	addiu	a0,a3,18328
4fc01140:	0ff0108e 	jal	0x4fc04238 <printf>
4fc01144:	00403021 	move	a2,v0
4fc01148:	8fbf0010 	lw	ra,16(sp)
4fc0114c:	2402ffff 	li	v0,-1
4fc01150:	03e00008 	jr	ra
4fc01154:	27bd0018 	addiu	sp,sp,24

4fc01158 <mmm_mr_module_exit>:
4fc01158:	27bdffe8 	addiu	sp,sp,-24
4fc0115c:	24040007 	li	a0,7
4fc01160:	afb00010 	sw	s0,16(sp)
4fc01164:	afbf0014 	sw	ra,20(sp)
4fc01168:	0ff0108b 	jal	0x4fc0422c <api_uninstall>
4fc0116c:	3c104fc0 	lui	s0,0x4fc0
4fc01170:	8e035060 	lw	v1,20576(s0)
4fc01174:	14600006 	bnez	v1,0x4fc01190
4fc01178:	00602021 	move	a0,v1
4fc0117c:	8fbf0014 	lw	ra,20(sp)
4fc01180:	8fb00010 	lw	s0,16(sp)
4fc01184:	00001021 	move	v0,zero
4fc01188:	03e00008 	jr	ra
4fc0118c:	27bd0018 	addiu	sp,sp,24
4fc01190:	0ff01094 	jal	0x4fc04250 <dlclose>
4fc01194:	00000000 	nop
4fc01198:	ae005060 	sw	zero,20576(s0)
4fc0119c:	8fbf0014 	lw	ra,20(sp)
4fc011a0:	8fb00010 	lw	s0,16(sp)
4fc011a4:	00001021 	move	v0,zero
4fc011a8:	03e00008 	jr	ra
4fc011ac:	27bd0018 	addiu	sp,sp,24

4fc011b0 <music_recorder_stop>:
4fc011b0:	27bdffe8 	addiu	sp,sp,-24
4fc011b4:	3c050041 	lui	a1,0x41
4fc011b8:	afb00010 	sw	s0,16(sp)
4fc011bc:	afbf0014 	sw	ra,20(sp)
4fc011c0:	00808021 	move	s0,a0
4fc011c4:	8c84001c 	lw	a0,28(a0)
4fc011c8:	34a54502 	ori	a1,a1,0x4502
4fc011cc:	2483ffff 	addiu	v1,a0,-1
4fc011d0:	2c620002 	sltiu	v0,v1,2
4fc011d4:	14400008 	bnez	v0,0x4fc011f8
4fc011d8:	00003021 	move	a2,zero
4fc011dc:	24070003 	li	a3,3
4fc011e0:	ae07001c 	sw	a3,28(s0)
4fc011e4:	8fbf0014 	lw	ra,20(sp)
4fc011e8:	8fb00010 	lw	s0,16(sp)
4fc011ec:	03e00008 	jr	ra
4fc011f0:	27bd0018 	addiu	sp,sp,24
4fc011f4:	00000000 	nop
4fc011f8:	0ff00144 	jal	0x4fc00510 <audio_encoder_cmd>
4fc011fc:	8e040008 	lw	a0,8(s0)
4fc01200:	8e060000 	lw	a2,0(s0)
4fc01204:	10c0fff5 	beqz	a2,0x4fc011dc
4fc01208:	00c02021 	move	a0,a2
4fc0120c:	0ff0097a 	jal	0x4fc025e8 <storage_io_close_file>
4fc01210:	00000000 	nop
4fc01214:	1000fff2 	b	0x4fc011e0
4fc01218:	24070003 	li	a3,3
4fc0121c:	00000000 	nop

4fc01220 <mmm_mr_cmd>:
4fc01220:	00a03821 	move	a3,a1
4fc01224:	3c05b2b2 	lui	a1,0xb2b2
4fc01228:	34a2adff 	ori	v0,a1,0xadff
4fc0122c:	27bdfd78 	addiu	sp,sp,-648
4fc01230:	00e21021 	addu	v0,a3,v0
4fc01234:	2c430023 	sltiu	v1,v0,35
4fc01238:	afb20280 	sw	s2,640(sp)
4fc0123c:	afb1027c 	sw	s1,636(sp)
4fc01240:	afb00278 	sw	s0,632(sp)
4fc01244:	afbf0284 	sw	ra,644(sp)
4fc01248:	00809021 	move	s2,a0
4fc0124c:	00c08821 	move	s1,a2
4fc01250:	10600007 	beqz	v1,0x4fc01270
4fc01254:	00008021 	move	s0,zero
4fc01258:	3c094fc0 	lui	t1,0x4fc0
4fc0125c:	00023080 	sll	a2,v0,0x2
4fc01260:	25284440 	addiu	t0,t1,17472
4fc01264:	7cc8200a 	lwx	a0,t0(a2)
4fc01268:	00800008 	jr	a0
4fc0126c:	00000000 	nop
4fc01270:	3c0e4fc0 	lui	t6,0x4fc0
4fc01274:	3c0d4fc0 	lui	t5,0x4fc0
4fc01278:	25c44874 	addiu	a0,t6,18548
4fc0127c:	25a54894 	addiu	a1,t5,18580
4fc01280:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc01284:	00e03021 	move	a2,a3
4fc01288:	02001021 	move	v0,s0
4fc0128c:	8fbf0284 	lw	ra,644(sp)
4fc01290:	8fb20280 	lw	s2,640(sp)
4fc01294:	8fb1027c 	lw	s1,636(sp)
4fc01298:	8fb00278 	lw	s0,632(sp)
4fc0129c:	03e00008 	jr	ra
4fc012a0:	27bd0288 	addiu	sp,sp,648
4fc012a4:	8e440000 	lw	a0,0(s2)
4fc012a8:	0ff00a90 	jal	0x4fc02a40 <storage_io_get_elapsed>
4fc012ac:	27a50270 	addiu	a1,sp,624
4fc012b0:	8fac0270 	lw	t4,624(sp)
4fc012b4:	3c0b0041 	lui	t3,0x41
4fc012b8:	ae2c0004 	sw	t4,4(s1)
4fc012bc:	8e440008 	lw	a0,8(s2)
4fc012c0:	35654509 	ori	a1,t3,0x4509
4fc012c4:	0ff00144 	jal	0x4fc00510 <audio_encoder_cmd>
4fc012c8:	02203021 	move	a2,s1
4fc012cc:	3c124fc0 	lui	s2,0x4fc0
4fc012d0:	3c0a4fc0 	lui	t2,0x4fc0
4fc012d4:	8e270000 	lw	a3,0(s1)
4fc012d8:	8e260004 	lw	a2,4(s1)
4fc012dc:	254448a8 	addiu	a0,t2,18600
4fc012e0:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc012e4:	26454420 	addiu	a1,s2,17440
4fc012e8:	1000ffe8 	b	0x4fc0128c
4fc012ec:	02001021 	move	v0,s0
4fc012f0:	8e45001c 	lw	a1,28(s2)
4fc012f4:	14a00090 	bnez	a1,0x4fc01538
4fc012f8:	3c084fc0 	lui	t0,0x4fc0
4fc012fc:	27b00050 	addiu	s0,sp,80
4fc01300:	24060200 	li	a2,512
4fc01304:	0ff00ca8 	jal	0x4fc032a0 <memset>
4fc01308:	02002021 	move	a0,s0
4fc0130c:	8e45000c 	lw	a1,12(s2)
4fc01310:	0ff00c9c 	jal	0x4fc03270 <strcpy>
4fc01314:	02002021 	move	a0,s0
4fc01318:	02002021 	move	a0,s0
4fc0131c:	0ff00c7e 	jal	0x4fc031f8 <strcat>
4fc01320:	02202821 	move	a1,s1
4fc01324:	3c024fc0 	lui	v0,0x4fc0
4fc01328:	02002021 	move	a0,s0
4fc0132c:	0ff00c7e 	jal	0x4fc031f8 <strcat>
4fc01330:	244548ec 	addiu	a1,v0,18668
4fc01334:	02002021 	move	a0,s0
4fc01338:	0ff00c7e 	jal	0x4fc031f8 <strcat>
4fc0133c:	26450024 	addiu	a1,s2,36
4fc01340:	3c034fc0 	lui	v1,0x4fc0
4fc01344:	246448f0 	addiu	a0,v1,18672
4fc01348:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc0134c:	02002821 	move	a1,s0
4fc01350:	3c1f4fc0 	lui	ra,0x4fc0
4fc01354:	8e460000 	lw	a2,0(s2)
4fc01358:	27e44904 	addiu	a0,ra,18692
4fc0135c:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc01360:	02402821 	move	a1,s2
4fc01364:	8e440000 	lw	a0,0(s2)
4fc01368:	02002821 	move	a1,s0
4fc0136c:	0ff009ee 	jal	0x4fc027b8 <storage_io_open>
4fc01370:	24060001 	li	a2,1
4fc01374:	00408021 	move	s0,v0
4fc01378:	2403ffff 	li	v1,-1
4fc0137c:	120000c6 	beqz	s0,0x4fc01698
4fc01380:	2402d8eb 	li	v0,-10005
4fc01384:	ae420020 	sw	v0,32(s2)
4fc01388:	00608021 	move	s0,v1
4fc0138c:	00000000 	nop
4fc01390:	02001021 	move	v0,s0
4fc01394:	8fbf0284 	lw	ra,644(sp)
4fc01398:	8fb20280 	lw	s2,640(sp)
4fc0139c:	8fb1027c 	lw	s1,636(sp)
4fc013a0:	8fb00278 	lw	s0,632(sp)
4fc013a4:	03e00008 	jr	ra
4fc013a8:	27bd0288 	addiu	sp,sp,648
4fc013ac:	0ff0046c 	jal	0x4fc011b0 <music_recorder_stop>
4fc013b0:	02402021 	move	a0,s2
4fc013b4:	1000ffb5 	b	0x4fc0128c
4fc013b8:	02001021 	move	v0,s0
4fc013bc:	8e45001c 	lw	a1,28(s2)
4fc013c0:	3c0c4fc0 	lui	t4,0x4fc0
4fc013c4:	240b0001 	li	t3,1
4fc013c8:	10ab008d 	beq	a1,t3,0x4fc01600
4fc013cc:	25844928 	addiu	a0,t4,18728
4fc013d0:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc013d4:	00000000 	nop
4fc013d8:	2403ffff 	li	v1,-1
4fc013dc:	240ed8ec 	li	t6,-10004
4fc013e0:	00608021 	move	s0,v1
4fc013e4:	1000ffea 	b	0x4fc01390
4fc013e8:	ae4e0020 	sw	t6,32(s2)
4fc013ec:	8e45001c 	lw	a1,28(s2)
4fc013f0:	3c074fc0 	lui	a3,0x4fc0
4fc013f4:	24090002 	li	t1,2
4fc013f8:	14a9fff5 	bne	a1,t1,0x4fc013d0
4fc013fc:	24e4494c 	addiu	a0,a3,18764
4fc01400:	3c0a0041 	lui	t2,0x41
4fc01404:	8e440008 	lw	a0,8(s2)
4fc01408:	35454504 	ori	a1,t2,0x4504
4fc0140c:	0ff00144 	jal	0x4fc00510 <audio_encoder_cmd>
4fc01410:	00003021 	move	a2,zero
4fc01414:	00401821 	move	v1,v0
4fc01418:	24020001 	li	v0,1
4fc0141c:	ae42001c 	sw	v0,28(s2)
4fc01420:	1000ffdb 	b	0x4fc01390
4fc01424:	00608021 	move	s0,v1
4fc01428:	1000ff97 	b	0x4fc01288
4fc0142c:	ae51000c 	sw	s1,12(s2)
4fc01430:	8e300004 	lw	s0,4(s1)
4fc01434:	8e390000 	lw	t9,0(s1)
4fc01438:	afb00258 	sw	s0,600(sp)
4fc0143c:	8e240008 	lw	a0,8(s1)
4fc01440:	afb9025c 	sw	t9,604(sp)
4fc01444:	afa40260 	sw	a0,608(sp)
4fc01448:	8e38000c 	lw	t8,12(s1)
4fc0144c:	afa00268 	sw	zero,616(sp)
4fc01450:	afb80264 	sw	t8,612(sp)
4fc01454:	ae440010 	sw	a0,16(s2)
4fc01458:	8e23000c 	lw	v1,12(s1)
4fc0145c:	2c6f0005 	sltiu	t7,v1,5
4fc01460:	11e00046 	beqz	t7,0x4fc0157c
4fc01464:	3c054fc0 	lui	a1,0x4fc0
4fc01468:	00031880 	sll	v1,v1,0x2
4fc0146c:	24a244cc 	addiu	v0,a1,17612
4fc01470:	7c62f80a 	lwx	ra,v0(v1)
4fc01474:	03e00008 	jr	ra
4fc01478:	00000000 	nop
4fc0147c:	3c0b0041 	lui	t3,0x41
4fc01480:	8e440008 	lw	a0,8(s2)
4fc01484:	35654508 	ori	a1,t3,0x4508
4fc01488:	0ff00144 	jal	0x4fc00510 <audio_encoder_cmd>
4fc0148c:	02203021 	move	a2,s1
4fc01490:	8e2a0004 	lw	t2,4(s1)
4fc01494:	24070004 	li	a3,4
4fc01498:	1147ff7b 	beq	t2,a3,0x4fc01288
4fc0149c:	00408021 	move	s0,v0
4fc014a0:	8e4d001c 	lw	t5,28(s2)
4fc014a4:	ae2d0004 	sw	t5,4(s1)
4fc014a8:	8e4c0020 	lw	t4,32(s2)
4fc014ac:	1000ff76 	b	0x4fc01288
4fc014b0:	ae2c000c 	sw	t4,12(s1)
4fc014b4:	8e44000c 	lw	a0,12(s2)
4fc014b8:	0ff01077 	jal	0x4fc041dc <statfs>
4fc014bc:	27a50018 	addiu	a1,sp,24
4fc014c0:	14400048 	bnez	v0,0x4fc015e4
4fc014c4:	8faf001c 	lw	t7,28(sp)
4fc014c8:	8fae002c 	lw	t6,44(sp)
4fc014cc:	01ee0019 	multu	t7,t6
4fc014d0:	00002012 	mflo	a0
4fc014d4:	ae240000 	sw	a0,0(s1)
4fc014d8:	8e420010 	lw	v0,16(s2)
4fc014dc:	14400003 	bnez	v0,0x4fc014ec
4fc014e0:	00002810 	mfhi	a1
4fc014e4:	24020080 	li	v0,128
4fc014e8:	ae420010 	sw	v0,16(s2)
4fc014ec:	0004cf42 	srl	t9,a0,0x1d
4fc014f0:	0005c0c0 	sll	t8,a1,0x3
4fc014f4:	03192825 	or	a1,t8,t9
4fc014f8:	00403021 	move	a2,v0
4fc014fc:	00023fc3 	sra	a3,v0,0x1f
4fc01500:	0ff00e97 	jal	0x4fc03a5c <__udivdi3>
4fc01504:	000420c0 	sll	a0,a0,0x3
4fc01508:	ae220004 	sw	v0,4(s1)
4fc0150c:	8e260000 	lw	a2,0(s1)
4fc01510:	8e470010 	lw	a3,16(s2)
4fc01514:	3c114fc0 	lui	s1,0x4fc0
4fc01518:	3c124fc0 	lui	s2,0x4fc0
4fc0151c:	26444970 	addiu	a0,s2,18800
4fc01520:	2625442c 	addiu	a1,s1,17452
4fc01524:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc01528:	afa20010 	sw	v0,16(sp)
4fc0152c:	00001021 	move	v0,zero
4fc01530:	1000ff55 	b	0x4fc01288
4fc01534:	00408021 	move	s0,v0
4fc01538:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc0153c:	250448c8 	addiu	a0,t0,18632
4fc01540:	2410ffff 	li	s0,-1
4fc01544:	2404d8ec 	li	a0,-10004
4fc01548:	ae440020 	sw	a0,32(s2)
4fc0154c:	02001821 	move	v1,s0
4fc01550:	1000ff8f 	b	0x4fc01390
4fc01554:	00608021 	move	s0,v1
4fc01558:	8e2e0004 	lw	t6,4(s1)
4fc0155c:	340c9c40 	li	t4,0x9c40
4fc01560:	25cde0c0 	addiu	t5,t6,-8000
4fc01564:	018d582b 	sltu	t3,t4,t5
4fc01568:	15600037 	bnez	t3,0x4fc01648
4fc0156c:	2403ffff 	li	v1,-1
4fc01570:	288f0141 	slti	t7,a0,321
4fc01574:	11e00019 	beqz	t7,0x4fc015dc
4fc01578:	2402ffff 	li	v0,-1
4fc0157c:	3c064fc0 	lui	a2,0x4fc0
4fc01580:	27b00250 	addiu	s0,sp,592
4fc01584:	24c54994 	addiu	a1,a2,18836
4fc01588:	0ff00c9c 	jal	0x4fc03270 <strcpy>
4fc0158c:	02002021 	move	a0,s0
4fc01590:	8fa30260 	lw	v1,608(sp)
4fc01594:	3c074fc0 	lui	a3,0x4fc0
4fc01598:	24e54894 	addiu	a1,a3,18580
4fc0159c:	8fa9025c 	lw	t1,604(sp)
4fc015a0:	3c044fc0 	lui	a0,0x4fc0
4fc015a4:	8fa70258 	lw	a3,600(sp)
4fc015a8:	24844998 	addiu	a0,a0,18840
4fc015ac:	02003021 	move	a2,s0
4fc015b0:	afa30010 	sw	v1,16(sp)
4fc015b4:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc015b8:	afa90014 	sw	t1,20(sp)
4fc015bc:	3c080041 	lui	t0,0x41
4fc015c0:	8e440008 	lw	a0,8(s2)
4fc015c4:	35054500 	ori	a1,t0,0x4500
4fc015c8:	0ff00144 	jal	0x4fc00510 <audio_encoder_cmd>
4fc015cc:	02003021 	move	a2,s0
4fc015d0:	10400049 	beqz	v0,0x4fc016f8
4fc015d4:	00401821 	move	v1,v0
4fc015d8:	2402ffff 	li	v0,-1
4fc015dc:	1000ff6a 	b	0x4fc01388
4fc015e0:	ae420020 	sw	v0,32(s2)
4fc015e4:	3c104fc0 	lui	s0,0x4fc0
4fc015e8:	8e45000c 	lw	a1,12(s2)
4fc015ec:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc015f0:	260449d8 	addiu	a0,s0,18904
4fc015f4:	2402ffff 	li	v0,-1
4fc015f8:	1000ff23 	b	0x4fc01288
4fc015fc:	00408021 	move	s0,v0
4fc01600:	3c0d0041 	lui	t5,0x41
4fc01604:	8e440008 	lw	a0,8(s2)
4fc01608:	35a54503 	ori	a1,t5,0x4503
4fc0160c:	0ff00144 	jal	0x4fc00510 <audio_encoder_cmd>
4fc01610:	00003021 	move	a2,zero
4fc01614:	00401821 	move	v1,v0
4fc01618:	24020002 	li	v0,2
4fc0161c:	1000ff80 	b	0x4fc01420
4fc01620:	ae42001c 	sw	v0,28(s2)
4fc01624:	3c114fc0 	lui	s1,0x4fc0
4fc01628:	27b00250 	addiu	s0,sp,592
4fc0162c:	1000ffd6 	b	0x4fc01588
4fc01630:	26254a00 	addiu	a1,s1,18944
4fc01634:	8e390004 	lw	t9,4(s1)
4fc01638:	3418ac44 	li	t8,0xac44
4fc0163c:	5338001f 	beql	t9,t8,0x4fc016bc
4fc01640:	8e3f0000 	lw	ra,0(s1)
4fc01644:	2403ffff 	li	v1,-1
4fc01648:	1000ffe4 	b	0x4fc015dc
4fc0164c:	2402ffff 	li	v0,-1
4fc01650:	8e290004 	lw	t1,4(s1)
4fc01654:	3c080001 	lui	t0,0x1
4fc01658:	2524e0c0 	addiu	a0,t1,-8000
4fc0165c:	350657c0 	ori	a2,t0,0x57c0
4fc01660:	00c4882b 	sltu	s1,a2,a0
4fc01664:	1620fff8 	bnez	s1,0x4fc01648
4fc01668:	2403ffff 	li	v1,-1
4fc0166c:	3c0a4fc0 	lui	t2,0x4fc0
4fc01670:	27b00250 	addiu	s0,sp,592
4fc01674:	25454600 	addiu	a1,t2,17920
4fc01678:	0ff00c9c 	jal	0x4fc03270 <strcpy>
4fc0167c:	02002021 	move	a0,s0
4fc01680:	8fa30260 	lw	v1,608(sp)
4fc01684:	24070040 	li	a3,64
4fc01688:	1067002b 	beq	v1,a3,0x4fc01738
4fc0168c:	24620002 	addiu	v0,v1,2
4fc01690:	1000ffc0 	b	0x4fc01594
4fc01694:	ae420010 	sw	v0,16(s2)
4fc01698:	3c060041 	lui	a2,0x41
4fc0169c:	8e440008 	lw	a0,8(s2)
4fc016a0:	34c54501 	ori	a1,a2,0x4501
4fc016a4:	0ff00144 	jal	0x4fc00510 <audio_encoder_cmd>
4fc016a8:	00003021 	move	a2,zero
4fc016ac:	24050001 	li	a1,1
4fc016b0:	02001821 	move	v1,s0
4fc016b4:	1000ffa6 	b	0x4fc01550
4fc016b8:	ae45001c 	sw	a1,28(s2)
4fc016bc:	24100002 	li	s0,2
4fc016c0:	17f0ffe1 	bne	ra,s0,0x4fc01648
4fc016c4:	2403ffff 	li	v1,-1
4fc016c8:	3c034fc0 	lui	v1,0x4fc0
4fc016cc:	27b00250 	addiu	s0,sp,592
4fc016d0:	24654a04 	addiu	a1,v1,18948
4fc016d4:	0ff00c9c 	jal	0x4fc03270 <strcpy>
4fc016d8:	02002021 	move	a0,s0
4fc016dc:	8fa30260 	lw	v1,608(sp)
4fc016e0:	28620040 	slti	v0,v1,64
4fc016e4:	10400017 	beqz	v0,0x4fc01744
4fc016e8:	286500c1 	slti	a1,v1,193
4fc016ec:	24030040 	li	v1,64
4fc016f0:	1000ffa8 	b	0x4fc01594
4fc016f4:	afa30260 	sw	v1,608(sp)
4fc016f8:	8e440004 	lw	a0,4(s2)
4fc016fc:	0ff00c12 	jal	0x4fc03048 <mem_buf_reserve>
4fc01700:	3c050004 	lui	a1,0x4
4fc01704:	10400004 	beqz	v0,0x4fc01718
4fc01708:	2402fffe 	li	v0,-2
4fc0170c:	2403ffff 	li	v1,-1
4fc01710:	1000ff1d 	b	0x4fc01388
4fc01714:	ae420020 	sw	v0,32(s2)
4fc01718:	02002821 	move	a1,s0
4fc0171c:	26440024 	addiu	a0,s2,36
4fc01720:	0ff00c61 	jal	0x4fc03184 <syscall_0016000d>
4fc01724:	24060004 	li	a2,4
4fc01728:	00001821 	move	v1,zero
4fc0172c:	00608021 	move	s0,v1
4fc01730:	1000ff17 	b	0x4fc01390
4fc01734:	ae40001c 	sw	zero,28(s2)
4fc01738:	24020041 	li	v0,65
4fc0173c:	1000ff95 	b	0x4fc01594
4fc01740:	ae420010 	sw	v0,16(s2)
4fc01744:	14a0ff94 	bnez	a1,0x4fc01598
4fc01748:	3c074fc0 	lui	a3,0x4fc0
4fc0174c:	240300c0 	li	v1,192
4fc01750:	1000ff91 	b	0x4fc01598
4fc01754:	afa30260 	sw	v1,608(sp)

4fc01758 <mmm_mr_close>:
4fc01758:	27bdffe0 	addiu	sp,sp,-32
4fc0175c:	afb10014 	sw	s1,20(sp)
4fc01760:	afb00010 	sw	s0,16(sp)
4fc01764:	afbf0018 	sw	ra,24(sp)
4fc01768:	00808821 	move	s1,a0
4fc0176c:	1080000f 	beqz	a0,0x4fc017ac
4fc01770:	00808021 	move	s0,a0
4fc01774:	8c83001c 	lw	v1,28(a0)
4fc01778:	24020001 	li	v0,1
4fc0177c:	1062001a 	beq	v1,v0,0x4fc017e8
4fc01780:	00000000 	nop
4fc01784:	0ff0033e 	jal	0x4fc00cf8 <audio_encoder_close>
4fc01788:	8e040008 	lw	a0,8(s0)
4fc0178c:	8e050004 	lw	a1,4(s0)
4fc01790:	14a00011 	bnez	a1,0x4fc017d8
4fc01794:	00a02021 	move	a0,a1
4fc01798:	8e060000 	lw	a2,0(s0)
4fc0179c:	14c0000a 	bnez	a2,0x4fc017c8
4fc017a0:	00c02021 	move	a0,a2
4fc017a4:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc017a8:	02202021 	move	a0,s1
4fc017ac:	8fbf0018 	lw	ra,24(sp)
4fc017b0:	8fb10014 	lw	s1,20(sp)
4fc017b4:	8fb00010 	lw	s0,16(sp)
4fc017b8:	00001021 	move	v0,zero
4fc017bc:	03e00008 	jr	ra
4fc017c0:	27bd0020 	addiu	sp,sp,32
4fc017c4:	00000000 	nop
4fc017c8:	0ff00a6c 	jal	0x4fc029b0 <storage_io_dispose>
4fc017cc:	00000000 	nop
4fc017d0:	1000fff4 	b	0x4fc017a4
4fc017d4:	00000000 	nop
4fc017d8:	0ff00c36 	jal	0x4fc030d8 <mem_buf_dispose>
4fc017dc:	00000000 	nop
4fc017e0:	1000ffee 	b	0x4fc0179c
4fc017e4:	8e060000 	lw	a2,0(s0)
4fc017e8:	0ff0046c 	jal	0x4fc011b0 <music_recorder_stop>
4fc017ec:	00000000 	nop
4fc017f0:	1000ffe4 	b	0x4fc01784
4fc017f4:	00000000 	nop

4fc017f8 <mmm_mr_open>:
4fc017f8:	27bdffd0 	addiu	sp,sp,-48
4fc017fc:	afb10024 	sw	s1,36(sp)
4fc01800:	afb00020 	sw	s0,32(sp)
4fc01804:	afbf0028 	sw	ra,40(sp)
4fc01808:	0ff00c76 	jal	0x4fc031d8
4fc0180c:	2404002c 	li	a0,44
4fc01810:	00408021 	move	s0,v0
4fc01814:	2406002c 	li	a2,44
4fc01818:	00402021 	move	a0,v0
4fc0181c:	00002821 	move	a1,zero
4fc01820:	1040002d 	beqz	v0,0x4fc018d8
4fc01824:	00008821 	move	s1,zero
4fc01828:	0ff00c64 	jal	0x4fc03190 <syscall_0016000e>
4fc0182c:	00000000 	nop
4fc01830:	24030003 	li	v1,3
4fc01834:	00002021 	move	a0,zero
4fc01838:	ae03001c 	sw	v1,28(s0)
4fc0183c:	0ff00932 	jal	0x4fc024c8 <storage_io_create>
4fc01840:	3c050001 	lui	a1,0x1
4fc01844:	ae020000 	sw	v0,0(s0)
4fc01848:	10400020 	beqz	v0,0x4fc018cc
4fc0184c:	3c040004 	lui	a0,0x4
4fc01850:	0ff00be6 	jal	0x4fc02f98 <mem_buf_create>
4fc01854:	00000000 	nop
4fc01858:	ae020004 	sw	v0,4(s0)
4fc0185c:	00002821 	move	a1,zero
4fc01860:	2406000c 	li	a2,12
4fc01864:	10400016 	beqz	v0,0x4fc018c0
4fc01868:	27a40010 	addiu	a0,sp,16
4fc0186c:	0ff00c64 	jal	0x4fc03190 <syscall_0016000e>
4fc01870:	00000000 	nop
4fc01874:	8e050004 	lw	a1,4(s0)
4fc01878:	27a40010 	addiu	a0,sp,16
4fc0187c:	afa50014 	sw	a1,20(sp)
4fc01880:	8e020000 	lw	v0,0(s0)
4fc01884:	afa00018 	sw	zero,24(sp)
4fc01888:	0ff003a6 	jal	0x4fc00e98 <audio_encoder_open>
4fc0188c:	afa20010 	sw	v0,16(sp)
4fc01890:	ae020008 	sw	v0,8(s0)
4fc01894:	10400007 	beqz	v0,0x4fc018b4
4fc01898:	02001821 	move	v1,s0
4fc0189c:	8fbf0028 	lw	ra,40(sp)
4fc018a0:	8fb10024 	lw	s1,36(sp)
4fc018a4:	8fb00020 	lw	s0,32(sp)
4fc018a8:	00601021 	move	v0,v1
4fc018ac:	03e00008 	jr	ra
4fc018b0:	27bd0030 	addiu	sp,sp,48
4fc018b4:	8e040004 	lw	a0,4(s0)
4fc018b8:	0ff00c36 	jal	0x4fc030d8 <mem_buf_dispose>
4fc018bc:	24110001 	li	s1,1
4fc018c0:	8e040000 	lw	a0,0(s0)
4fc018c4:	0ff00a6c 	jal	0x4fc029b0 <storage_io_dispose>
4fc018c8:	26310001 	addiu	s1,s1,1
4fc018cc:	02002021 	move	a0,s0
4fc018d0:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc018d4:	26310001 	addiu	s1,s1,1
4fc018d8:	3c074fc0 	lui	a3,0x4fc0
4fc018dc:	3c044fc0 	lui	a0,0x4fc0
4fc018e0:	02203021 	move	a2,s1
4fc018e4:	24844a08 	addiu	a0,a0,18952
4fc018e8:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc018ec:	24e54894 	addiu	a1,a3,18580
4fc018f0:	00001821 	move	v1,zero
4fc018f4:	8fbf0028 	lw	ra,40(sp)
4fc018f8:	8fb10024 	lw	s1,36(sp)
4fc018fc:	8fb00020 	lw	s0,32(sp)
4fc01900:	00601021 	move	v0,v1
4fc01904:	03e00008 	jr	ra
4fc01908:	27bd0030 	addiu	sp,sp,48
4fc0190c:	00000000 	nop

4fc01910 <storage_io_tell>:
4fc01910:	27bdffd8 	addiu	sp,sp,-40
4fc01914:	afb20018 	sw	s2,24(sp)
4fc01918:	00809021 	move	s2,a0
4fc0191c:	afbf0020 	sw	ra,32(sp)
4fc01920:	afb3001c 	sw	s3,28(sp)
4fc01924:	afb10014 	sw	s1,20(sp)
4fc01928:	0ff00c7b 	jal	0x4fc031ec <syscall_0016000a>
4fc0192c:	afb00010 	sw	s0,16(sp)
4fc01930:	8e440040 	lw	a0,64(s2)
4fc01934:	0ff01083 	jal	0x4fc0420c <syscall_00060048>
4fc01938:	00409821 	move	s3,v0
4fc0193c:	8e4f0024 	lw	t7,36(s2)
4fc01940:	8e4a0048 	lw	t2,72(s2)
4fc01944:	000f6fc3 	sra	t5,t7,0x1f
4fc01948:	8e48004c 	lw	t0,76(s2)
4fc0194c:	004f602b 	sltu	t4,v0,t7
4fc01950:	006d5823 	subu	t3,v1,t5
4fc01954:	004f4823 	subu	t1,v0,t7
4fc01958:	016c3823 	subu	a3,t3,t4
4fc0195c:	012a302b 	sltu	a2,t1,t2
4fc01960:	00e82823 	subu	a1,a3,t0
4fc01964:	012a8023 	subu	s0,t1,t2
4fc01968:	0ff00c7b 	jal	0x4fc031ec <syscall_0016000a>
4fc0196c:	00a68823 	subu	s1,a1,a2
4fc01970:	8e43003c 	lw	v1,60(s2)
4fc01974:	00531023 	subu	v0,v0,s3
4fc01978:	00622021 	addu	a0,v1,v0
4fc0197c:	ae44003c 	sw	a0,60(s2)
4fc01980:	02001021 	move	v0,s0
4fc01984:	02201821 	move	v1,s1
4fc01988:	8fbf0020 	lw	ra,32(sp)
4fc0198c:	8fb3001c 	lw	s3,28(sp)
4fc01990:	8fb20018 	lw	s2,24(sp)
4fc01994:	8fb10014 	lw	s1,20(sp)
4fc01998:	8fb00010 	lw	s0,16(sp)
4fc0199c:	03e00008 	jr	ra
4fc019a0:	27bd0028 	addiu	sp,sp,40
4fc019a4:	00000000 	nop

4fc019a8 <storage_io_fill_buf>:
4fc019a8:	27bdffd0 	addiu	sp,sp,-48
4fc019ac:	afb00018 	sw	s0,24(sp)
4fc019b0:	afbf0028 	sw	ra,40(sp)
4fc019b4:	afb30024 	sw	s3,36(sp)
4fc019b8:	afb20020 	sw	s2,32(sp)
4fc019bc:	afb1001c 	sw	s1,28(sp)
4fc019c0:	8c820038 	lw	v0,56(a0)
4fc019c4:	1040000e 	beqz	v0,0x4fc01a00
4fc019c8:	00808021 	move	s0,a0
4fc019cc:	8e110018 	lw	s1,24(s0)
4fc019d0:	00003021 	move	a2,zero
4fc019d4:	ae110020 	sw	s1,32(s0)
4fc019d8:	ae060024 	sw	a2,36(s0)
4fc019dc:	ae060028 	sw	a2,40(s0)
4fc019e0:	8fbf0028 	lw	ra,40(sp)
4fc019e4:	8fb30024 	lw	s3,36(sp)
4fc019e8:	8fb20020 	lw	s2,32(sp)
4fc019ec:	8fb1001c 	lw	s1,28(sp)
4fc019f0:	8fb00018 	lw	s0,24(sp)
4fc019f4:	03e00008 	jr	ra
4fc019f8:	27bd0030 	addiu	sp,sp,48
4fc019fc:	00000000 	nop
4fc01a00:	0ff01083 	jal	0x4fc0420c <syscall_00060048>
4fc01a04:	8c840040 	lw	a0,64(a0)
4fc01a08:	00609821 	move	s3,v1
4fc01a0c:	8e03004c 	lw	v1,76(s0)
4fc01a10:	0263202a 	slt	a0,s3,v1
4fc01a14:	14800030 	bnez	a0,0x4fc01ad8
4fc01a18:	00409021 	move	s2,v0
4fc01a1c:	5073002b 	beql	v1,s3,0x4fc01acc
4fc01a20:	8e050048 	lw	a1,72(s0)
4fc01a24:	8e040018 	lw	a0,24(s0)
4fc01a28:	8e06001c 	lw	a2,28(s0)
4fc01a2c:	8e070040 	lw	a3,64(s0)
4fc01a30:	0ff0106b 	jal	0x4fc041ac <fread>
4fc01a34:	24050001 	li	a1,1
4fc01a38:	8e080054 	lw	t0,84(s0)
4fc01a3c:	1900002f 	blez	t0,0x4fc01afc
4fc01a40:	00408821 	move	s1,v0
4fc01a44:	00115fc3 	sra	t3,s1,0x1f
4fc01a48:	02323021 	addu	a2,s1,s2
4fc01a4c:	00d2502b 	sltu	t2,a2,s2
4fc01a50:	01733821 	addu	a3,t3,s3
4fc01a54:	00ea3821 	addu	a3,a3,t2
4fc01a58:	00e8482a 	slt	t1,a3,t0
4fc01a5c:	55200009 	bnezl	t1,0x4fc01a84
4fc01a60:	8e180048 	lw	t8,72(s0)
4fc01a64:	1107003b 	beq	t0,a3,0x4fc01b54
4fc01a68:	0268782a 	slt	t7,s3,t0
4fc01a6c:	55e0002a 	bnezl	t7,0x4fc01b18
4fc01a70:	8e060050 	lw	a2,80(s0)
4fc01a74:	1113002a 	beq	t0,s3,0x4fc01b20
4fc01a78:	00008821 	move	s1,zero
4fc01a7c:	00000000 	nop
4fc01a80:	8e180048 	lw	t8,72(s0)
4fc01a84:	8e130044 	lw	s3,68(s0)
4fc01a88:	02584023 	subu	t0,s2,t8
4fc01a8c:	24120001 	li	s2,1
4fc01a90:	12720029 	beq	s3,s2,0x4fc01b38
4fc01a94:	3c1f4fc0 	lui	ra,0x4fc0
4fc01a98:	0620ffcc 	bltz	s1,0x4fc019cc
4fc01a9c:	02203021 	move	a2,s1
4fc01aa0:	8e110018 	lw	s1,24(s0)
4fc01aa4:	ae060024 	sw	a2,36(s0)
4fc01aa8:	ae110020 	sw	s1,32(s0)
4fc01aac:	ae060028 	sw	a2,40(s0)
4fc01ab0:	8fbf0028 	lw	ra,40(sp)
4fc01ab4:	8fb30024 	lw	s3,36(sp)
4fc01ab8:	8fb20020 	lw	s2,32(sp)
4fc01abc:	8fb1001c 	lw	s1,28(sp)
4fc01ac0:	8fb00018 	lw	s0,24(sp)
4fc01ac4:	03e00008 	jr	ra
4fc01ac8:	27bd0030 	addiu	sp,sp,48
4fc01acc:	0245182b 	sltu	v1,s2,a1
4fc01ad0:	5060ffd5 	beqzl	v1,0x4fc01a28
4fc01ad4:	8e040018 	lw	a0,24(s0)
4fc01ad8:	8e120048 	lw	s2,72(s0)
4fc01adc:	8e13004c 	lw	s3,76(s0)
4fc01ae0:	8e040040 	lw	a0,64(s0)
4fc01ae4:	02403021 	move	a2,s2
4fc01ae8:	02603821 	move	a3,s3
4fc01aec:	0ff01080 	jal	0x4fc04200 <syscall_00060047>
4fc01af0:	afa00010 	sw	zero,16(sp)
4fc01af4:	1000ffcc 	b	0x4fc01a28
4fc01af8:	8e040018 	lw	a0,24(s0)
4fc01afc:	5500ffe1 	bnezl	t0,0x4fc01a84
4fc01b00:	8e180048 	lw	t8,72(s0)
4fc01b04:	8e060050 	lw	a2,80(s0)
4fc01b08:	50c0ffde 	beqzl	a2,0x4fc01a84
4fc01b0c:	8e180048 	lw	t8,72(s0)
4fc01b10:	1000ffcd 	b	0x4fc01a48
4fc01b14:	00115fc3 	sra	t3,s1,0x1f
4fc01b18:	1000ffd9 	b	0x4fc01a80
4fc01b1c:	00d28823 	subu	s1,a2,s2
4fc01b20:	8e060050 	lw	a2,80(s0)
4fc01b24:	0246402b 	sltu	t0,s2,a2
4fc01b28:	5500ffd5 	bnezl	t0,0x4fc01a80
4fc01b2c:	00d28823 	subu	s1,a2,s2
4fc01b30:	1000ffd3 	b	0x4fc01a80
4fc01b34:	00008821 	move	s1,zero
4fc01b38:	8e050018 	lw	a1,24(s0)
4fc01b3c:	8ff9505c 	lw	t9,20572(ra)
4fc01b40:	01002021 	move	a0,t0
4fc01b44:	0320f809 	jalr	t9
4fc01b48:	02203021 	move	a2,s1
4fc01b4c:	1000ffd2 	b	0x4fc01a98
4fc01b50:	00000000 	nop
4fc01b54:	8e0e0050 	lw	t6,80(s0)
4fc01b58:	00ce682b 	sltu	t5,a2,t6
4fc01b5c:	55a0ffc9 	bnezl	t5,0x4fc01a84
4fc01b60:	8e180048 	lw	t8,72(s0)
4fc01b64:	1000ffc1 	b	0x4fc01a6c
4fc01b68:	0268782a 	slt	t7,s3,t0
4fc01b6c:	00000000 	nop

4fc01b70 <storage_io_read>:
4fc01b70:	70a64002 	mul	t0,a1,a2
4fc01b74:	27bdffb8 	addiu	sp,sp,-72
4fc01b78:	afbe0040 	sw	s8,64(sp)
4fc01b7c:	afb60038 	sw	s6,56(sp)
4fc01b80:	afb3002c 	sw	s3,44(sp)
4fc01b84:	0080b021 	move	s6,a0
4fc01b88:	afb20028 	sw	s2,40(sp)
4fc01b8c:	00e09821 	move	s3,a3
4fc01b90:	afbf0044 	sw	ra,68(sp)
4fc01b94:	afb7003c 	sw	s7,60(sp)
4fc01b98:	afb50034 	sw	s5,52(sp)
4fc01b9c:	afb40030 	sw	s4,48(sp)
4fc01ba0:	afb10024 	sw	s1,36(sp)
4fc01ba4:	afb00020 	sw	s0,32(sp)
4fc01ba8:	afa5004c 	sw	a1,76(sp)
4fc01bac:	afa80018 	sw	t0,24(sp)
4fc01bb0:	0ff00c7b 	jal	0x4fc031ec <syscall_0016000a>
4fc01bb4:	afa60010 	sw	a2,16(sp)
4fc01bb8:	afa20014 	sw	v0,20(sp)
4fc01bbc:	8e630038 	lw	v1,56(s3)
4fc01bc0:	24020001 	li	v0,1
4fc01bc4:	02c0f021 	move	s8,s6
4fc01bc8:	8fb20018 	lw	s2,24(sp)
4fc01bcc:	10620029 	beq	v1,v0,0x4fc01c74
4fc01bd0:	00002021 	move	a0,zero
4fc01bd4:	00122fc3 	sra	a1,s2,0x1f
4fc01bd8:	02602021 	move	a0,s3
4fc01bdc:	0ff00644 	jal	0x4fc01910 <storage_io_tell>
4fc01be0:	00a0a821 	move	s5,a1
4fc01be4:	00608821 	move	s1,v1
4fc01be8:	8e630054 	lw	v1,84(s3)
4fc01bec:	0240a021 	move	s4,s2
4fc01bf0:	1860003f 	blez	v1,0x4fc01cf0
4fc01bf4:	00408021 	move	s0,v0
4fc01bf8:	0071382a 	slt	a3,v1,s1
4fc01bfc:	14e0002e 	bnez	a3,0x4fc01cb8
4fc01c00:	00002021 	move	a0,zero
4fc01c04:	50710028 	beql	v1,s1,0x4fc01ca8
4fc01c08:	8e6a0050 	lw	t2,80(s3)
4fc01c0c:	0075582a 	slt	t3,v1,s5
4fc01c10:	5560003e 	bnezl	t3,0x4fc01d0c
4fc01c14:	8e770050 	lw	s7,80(s3)
4fc01c18:	5075005c 	beql	v1,s5,0x4fc01d8c
4fc01c1c:	8e770050 	lw	s7,80(s3)
4fc01c20:	8e660024 	lw	a2,36(s3)
4fc01c24:	0246682a 	slt	t5,s2,a2
4fc01c28:	51a00040 	beqzl	t5,0x4fc01d2c
4fc01c2c:	8e650020 	lw	a1,32(s3)
4fc01c30:	8e650020 	lw	a1,32(s3)
4fc01c34:	03c02021 	move	a0,s8
4fc01c38:	0ff00c61 	jal	0x4fc03184 <syscall_0016000d>
4fc01c3c:	02403021 	move	a2,s2
4fc01c40:	8e700020 	lw	s0,32(s3)
4fc01c44:	8e6f0024 	lw	t7,36(s3)
4fc01c48:	02127021 	addu	t6,s0,s2
4fc01c4c:	01f26823 	subu	t5,t7,s2
4fc01c50:	ae6e0020 	sw	t6,32(s3)
4fc01c54:	0ff00c7b 	jal	0x4fc031ec <syscall_0016000a>
4fc01c58:	ae6d0024 	sw	t5,36(s3)
4fc01c5c:	8fac0014 	lw	t4,20(sp)
4fc01c60:	8e64003c 	lw	a0,60(s3)
4fc01c64:	004c5823 	subu	t3,v0,t4
4fc01c68:	008bf021 	addu	s8,a0,t3
4fc01c6c:	ae7e003c 	sw	s8,60(s3)
4fc01c70:	8fa40010 	lw	a0,16(sp)
4fc01c74:	8fbf0044 	lw	ra,68(sp)
4fc01c78:	8fbe0040 	lw	s8,64(sp)
4fc01c7c:	8fb7003c 	lw	s7,60(sp)
4fc01c80:	8fb60038 	lw	s6,56(sp)
4fc01c84:	8fb50034 	lw	s5,52(sp)
4fc01c88:	8fb40030 	lw	s4,48(sp)
4fc01c8c:	8fb3002c 	lw	s3,44(sp)
4fc01c90:	8fb20028 	lw	s2,40(sp)
4fc01c94:	8fb10024 	lw	s1,36(sp)
4fc01c98:	8fb00020 	lw	s0,32(sp)
4fc01c9c:	00801021 	move	v0,a0
4fc01ca0:	03e00008 	jr	ra
4fc01ca4:	27bd0048 	addiu	sp,sp,72
4fc01ca8:	0150482b 	sltu	t1,t2,s0
4fc01cac:	1120ffd8 	beqz	t1,0x4fc01c10
4fc01cb0:	0075582a 	slt	t3,v1,s5
4fc01cb4:	00002021 	move	a0,zero
4fc01cb8:	8fbf0044 	lw	ra,68(sp)
4fc01cbc:	8fbe0040 	lw	s8,64(sp)
4fc01cc0:	8fb7003c 	lw	s7,60(sp)
4fc01cc4:	8fb60038 	lw	s6,56(sp)
4fc01cc8:	8fb50034 	lw	s5,52(sp)
4fc01ccc:	8fb40030 	lw	s4,48(sp)
4fc01cd0:	8fb3002c 	lw	s3,44(sp)
4fc01cd4:	8fb20028 	lw	s2,40(sp)
4fc01cd8:	8fb10024 	lw	s1,36(sp)
4fc01cdc:	8fb00020 	lw	s0,32(sp)
4fc01ce0:	00801021 	move	v0,a0
4fc01ce4:	03e00008 	jr	ra
4fc01ce8:	27bd0048 	addiu	sp,sp,72
4fc01cec:	00000000 	nop
4fc01cf0:	5460ffcc 	bnezl	v1,0x4fc01c24
4fc01cf4:	8e660024 	lw	a2,36(s3)
4fc01cf8:	8e640050 	lw	a0,80(s3)
4fc01cfc:	5080ffc9 	beqzl	a0,0x4fc01c24
4fc01d00:	8e660024 	lw	a2,36(s3)
4fc01d04:	1000ffbd 	b	0x4fc01bfc
4fc01d08:	0071382a 	slt	a3,v1,s1
4fc01d0c:	8fa6004c 	lw	a2,76(sp)
4fc01d10:	02802021 	move	a0,s4
4fc01d14:	00063fc3 	sra	a3,a2,0x1f
4fc01d18:	0ff00cf0 	jal	0x4fc033c0 <__divdi3>
4fc01d1c:	02a02821 	move	a1,s5
4fc01d20:	02f09023 	subu	s2,s7,s0
4fc01d24:	1000ffbe 	b	0x4fc01c20
4fc01d28:	afa20010 	sw	v0,16(sp)
4fc01d2c:	0ff00c61 	jal	0x4fc03184 <syscall_0016000d>
4fc01d30:	02c02021 	move	a0,s6
4fc01d34:	8e6f0024 	lw	t7,36(s3)
4fc01d38:	8e68001c 	lw	t0,28(s3)
4fc01d3c:	024f9023 	subu	s2,s2,t7
4fc01d40:	0248702a 	slt	t6,s2,t0
4fc01d44:	11c00016 	beqz	t6,0x4fc01da0
4fc01d48:	02cff021 	addu	s8,s6,t7
4fc01d4c:	0ff0066a 	jal	0x4fc019a8 <storage_io_fill_buf>
4fc01d50:	02602021 	move	a0,s3
4fc01d54:	8e640024 	lw	a0,36(s3)
4fc01d58:	0092282a 	slt	a1,a0,s2
4fc01d5c:	50a0ffb5 	beqzl	a1,0x4fc01c34
4fc01d60:	8e650020 	lw	a1,32(s3)
4fc01d64:	8faa0018 	lw	t2,24(sp)
4fc01d68:	02444823 	subu	t1,s2,a0
4fc01d6c:	8fa6004c 	lw	a2,76(sp)
4fc01d70:	01493823 	subu	a3,t2,t1
4fc01d74:	00e6001a 	div	zero,a3,a2
4fc01d78:	00c001f4 	teq	a2,zero,0x7
4fc01d7c:	00009012 	mflo	s2
4fc01d80:	afb20010 	sw	s2,16(sp)
4fc01d84:	1000ffaa 	b	0x4fc01c30
4fc01d88:	00809021 	move	s2,a0
4fc01d8c:	02f4602b 	sltu	t4,s7,s4
4fc01d90:	5180ffa4 	beqzl	t4,0x4fc01c24
4fc01d94:	8e660024 	lw	a2,36(s3)
4fc01d98:	1000ffdd 	b	0x4fc01d10
4fc01d9c:	8fa6004c 	lw	a2,76(sp)
4fc01da0:	0248001a 	div	zero,s2,t0
4fc01da4:	010001f4 	teq	t0,zero,0x7
4fc01da8:	8e670040 	lw	a3,64(s3)
4fc01dac:	03c02021 	move	a0,s8
4fc01db0:	24050001 	li	a1,1
4fc01db4:	00008012 	mflo	s0
4fc01db8:	0ff0106b 	jal	0x4fc041ac <fread>
4fc01dbc:	71103002 	mul	a2,t0,s0
4fc01dc0:	1840ffe2 	blez	v0,0x4fc01d4c
4fc01dc4:	00408021 	move	s0,v0
4fc01dc8:	0ff01083 	jal	0x4fc0420c <syscall_00060048>
4fc01dcc:	8e640040 	lw	a0,64(s3)
4fc01dd0:	00602821 	move	a1,v1
4fc01dd4:	8e630054 	lw	v1,84(s3)
4fc01dd8:	1860001b 	blez	v1,0x4fc01e48
4fc01ddc:	00402021 	move	a0,v0
4fc01de0:	00a3a02a 	slt	s4,a1,v1
4fc01de4:	56800007 	bnezl	s4,0x4fc01e04
4fc01de8:	8e7f0048 	lw	ra,72(s3)
4fc01dec:	1065001d 	beq	v1,a1,0x4fc01e64
4fc01df0:	8e630050 	lw	v1,80(s3)
4fc01df4:	0083b023 	subu	s6,a0,v1
4fc01df8:	8e640050 	lw	a0,80(s3)
4fc01dfc:	02168023 	subu	s0,s0,s6
4fc01e00:	8e7f0048 	lw	ra,72(s3)
4fc01e04:	8e780044 	lw	t8,68(s3)
4fc01e08:	0090c823 	subu	t9,a0,s0
4fc01e0c:	24170001 	li	s7,1
4fc01e10:	13170004 	beq	t8,s7,0x4fc01e24
4fc01e14:	033f1023 	subu	v0,t9,ra
4fc01e18:	03d0f021 	addu	s8,s8,s0
4fc01e1c:	1000ffcb 	b	0x4fc01d4c
4fc01e20:	02509023 	subu	s2,s2,s0
4fc01e24:	3c084fc0 	lui	t0,0x4fc0
4fc01e28:	03c02821 	move	a1,s8
4fc01e2c:	8d03505c 	lw	v1,20572(t0)
4fc01e30:	00402021 	move	a0,v0
4fc01e34:	0060f809 	jalr	v1
4fc01e38:	02003021 	move	a2,s0
4fc01e3c:	03d0f021 	addu	s8,s8,s0
4fc01e40:	1000ffc2 	b	0x4fc01d4c
4fc01e44:	02509023 	subu	s2,s2,s0
4fc01e48:	5460ffee 	bnezl	v1,0x4fc01e04
4fc01e4c:	8e7f0048 	lw	ra,72(s3)
4fc01e50:	8e710050 	lw	s1,80(s3)
4fc01e54:	5220ffeb 	beqzl	s1,0x4fc01e04
4fc01e58:	8e7f0048 	lw	ra,72(s3)
4fc01e5c:	1000ffe1 	b	0x4fc01de4
4fc01e60:	00a3a02a 	slt	s4,a1,v1
4fc01e64:	0083a82b 	sltu	s5,a0,v1
4fc01e68:	56a0ffe6 	bnezl	s5,0x4fc01e04
4fc01e6c:	8e7f0048 	lw	ra,72(s3)
4fc01e70:	1000ffe1 	b	0x4fc01df8
4fc01e74:	0083b023 	subu	s6,a0,v1

4fc01e78 <storage_io_write>:
4fc01e78:	27bdffd0 	addiu	sp,sp,-48
4fc01e7c:	afb00010 	sw	s0,16(sp)
4fc01e80:	70a68002 	mul	s0,a1,a2
4fc01e84:	afb10014 	sw	s1,20(sp)
4fc01e88:	00e08821 	move	s1,a3
4fc01e8c:	afb50024 	sw	s5,36(sp)
4fc01e90:	afb40020 	sw	s4,32(sp)
4fc01e94:	afb3001c 	sw	s3,28(sp)
4fc01e98:	afb20018 	sw	s2,24(sp)
4fc01e9c:	00c09821 	move	s3,a2
4fc01ea0:	afbf0028 	sw	ra,40(sp)
4fc01ea4:	00a0a821 	move	s5,a1
4fc01ea8:	0ff00c7b 	jal	0x4fc031ec <syscall_0016000a>
4fc01eac:	00809021 	move	s2,a0
4fc01eb0:	8e260024 	lw	a2,36(s1)
4fc01eb4:	0040a021 	move	s4,v0
4fc01eb8:	0206102a 	slt	v0,s0,a2
4fc01ebc:	5040001c 	beqzl	v0,0x4fc01f30
4fc01ec0:	8e240020 	lw	a0,32(s1)
4fc01ec4:	1a00000a 	blez	s0,0x4fc01ef0
4fc01ec8:	02402821 	move	a1,s2
4fc01ecc:	8e240020 	lw	a0,32(s1)
4fc01ed0:	0ff00c61 	jal	0x4fc03184 <syscall_0016000d>
4fc01ed4:	02003021 	move	a2,s0
4fc01ed8:	8e280020 	lw	t0,32(s1)
4fc01edc:	8e270024 	lw	a3,36(s1)
4fc01ee0:	01103021 	addu	a2,t0,s0
4fc01ee4:	00f02823 	subu	a1,a3,s0
4fc01ee8:	ae260020 	sw	a2,32(s1)
4fc01eec:	ae250024 	sw	a1,36(s1)
4fc01ef0:	0ff00c7b 	jal	0x4fc031ec <syscall_0016000a>
4fc01ef4:	00000000 	nop
4fc01ef8:	8e2a003c 	lw	t2,60(s1)
4fc01efc:	00545823 	subu	t3,v0,s4
4fc01f00:	014b4821 	addu	t1,t2,t3
4fc01f04:	02601021 	move	v0,s3
4fc01f08:	ae29003c 	sw	t1,60(s1)
4fc01f0c:	8fbf0028 	lw	ra,40(sp)
4fc01f10:	8fb50024 	lw	s5,36(sp)
4fc01f14:	8fb40020 	lw	s4,32(sp)
4fc01f18:	8fb3001c 	lw	s3,28(sp)
4fc01f1c:	8fb20018 	lw	s2,24(sp)
4fc01f20:	8fb10014 	lw	s1,20(sp)
4fc01f24:	8fb00010 	lw	s0,16(sp)
4fc01f28:	03e00008 	jr	ra
4fc01f2c:	27bd0030 	addiu	sp,sp,48
4fc01f30:	0ff00c61 	jal	0x4fc03184 <syscall_0016000d>
4fc01f34:	02402821 	move	a1,s2
4fc01f38:	8e26001c 	lw	a2,28(s1)
4fc01f3c:	8e240018 	lw	a0,24(s1)
4fc01f40:	8e270040 	lw	a3,64(s1)
4fc01f44:	0ff0106e 	jal	0x4fc041b8 <fwrite>
4fc01f48:	24050001 	li	a1,1
4fc01f4c:	8e26001c 	lw	a2,28(s1)
4fc01f50:	54c20010 	bnel	a2,v0,0x4fc01f94
4fc01f54:	8e2e0018 	lw	t6,24(s1)
4fc01f58:	8e240024 	lw	a0,36(s1)
4fc01f5c:	02048023 	subu	s0,s0,a0
4fc01f60:	0206182a 	slt	v1,s0,a2
4fc01f64:	02449021 	addu	s2,s2,a0
4fc01f68:	14600015 	bnez	v1,0x4fc01fc0
4fc01f6c:	02402021 	move	a0,s2
4fc01f70:	8e270040 	lw	a3,64(s1)
4fc01f74:	0ff0106e 	jal	0x4fc041b8 <fwrite>
4fc01f78:	24050001 	li	a1,1
4fc01f7c:	8e26001c 	lw	a2,28(s1)
4fc01f80:	02068023 	subu	s0,s0,a2
4fc01f84:	0206182a 	slt	v1,s0,a2
4fc01f88:	10c2fff7 	beq	a2,v0,0x4fc01f68
4fc01f8c:	02469021 	addu	s2,s2,a2
4fc01f90:	8e2e0018 	lw	t6,24(s1)
4fc01f94:	3c0d4fc0 	lui	t5,0x4fc0
4fc01f98:	3c0c4fc0 	lui	t4,0x4fc0
4fc01f9c:	ae260024 	sw	a2,36(s1)
4fc01fa0:	ae2e0020 	sw	t6,32(s1)
4fc01fa4:	25a44a24 	addiu	a0,t5,18980
4fc01fa8:	25854a4c 	addiu	a1,t4,19020
4fc01fac:	02a03021 	move	a2,s5
4fc01fb0:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc01fb4:	02603821 	move	a3,s3
4fc01fb8:	1000ffd4 	b	0x4fc01f0c
4fc01fbc:	2402ffff 	li	v0,-1
4fc01fc0:	8e230018 	lw	v1,24(s1)
4fc01fc4:	ae260024 	sw	a2,36(s1)
4fc01fc8:	1000ffbe 	b	0x4fc01ec4
4fc01fcc:	ae230020 	sw	v1,32(s1)

4fc01fd0 <storage_io_seek>:
4fc01fd0:	27bdffb0 	addiu	sp,sp,-80
4fc01fd4:	afb40038 	sw	s4,56(sp)
4fc01fd8:	0080a021 	move	s4,a0
4fc01fdc:	afbe0048 	sw	s8,72(sp)
4fc01fe0:	afb70044 	sw	s7,68(sp)
4fc01fe4:	afb60040 	sw	s6,64(sp)
4fc01fe8:	afb5003c 	sw	s5,60(sp)
4fc01fec:	afb00028 	sw	s0,40(sp)
4fc01ff0:	00c0b021 	move	s6,a2
4fc01ff4:	afbf004c 	sw	ra,76(sp)
4fc01ff8:	afb30034 	sw	s3,52(sp)
4fc01ffc:	afb20030 	sw	s2,48(sp)
4fc02000:	afb1002c 	sw	s1,44(sp)
4fc02004:	00e0b821 	move	s7,a3
4fc02008:	0ff00c7b 	jal	0x4fc031ec <syscall_0016000a>
4fc0200c:	8fb50060 	lw	s5,96(sp)
4fc02010:	0040f021 	move	s8,v0
4fc02014:	8e820014 	lw	v0,20(s4)
4fc02018:	24040001 	li	a0,1
4fc0201c:	104400bc 	beq	v0,a0,0x4fc02310
4fc02020:	02c08021 	move	s0,s6
4fc02024:	12a40020 	beq	s5,a0,0x4fc020a8
4fc02028:	2aa40002 	slti	a0,s5,2
4fc0202c:	14800096 	bnez	a0,0x4fc02288
4fc02030:	24070002 	li	a3,2
4fc02034:	12a70054 	beq	s5,a3,0x4fc02188
4fc02038:	00000000 	nop
4fc0203c:	0ff00c7b 	jal	0x4fc031ec <syscall_0016000a>
4fc02040:	00000000 	nop
4fc02044:	8e8d003c 	lw	t5,60(s4)
4fc02048:	8e8b0020 	lw	t3,32(s4)
4fc0204c:	8e830024 	lw	v1,36(s4)
4fc02050:	005e5023 	subu	t2,v0,s8
4fc02054:	01aa6021 	addu	t4,t5,t2
4fc02058:	0070f023 	subu	s8,v1,s0
4fc0205c:	01709021 	addu	s2,t3,s0
4fc02060:	ae8c003c 	sw	t4,60(s4)
4fc02064:	ae920020 	sw	s2,32(s4)
4fc02068:	07c000f4 	bltz	s8,0x4fc0243c
4fc0206c:	ae9e0024 	sw	s8,36(s4)
4fc02070:	00001021 	move	v0,zero
4fc02074:	ae800038 	sw	zero,56(s4)
4fc02078:	8fbf004c 	lw	ra,76(sp)
4fc0207c:	8fbe0048 	lw	s8,72(sp)
4fc02080:	8fb70044 	lw	s7,68(sp)
4fc02084:	8fb60040 	lw	s6,64(sp)
4fc02088:	8fb5003c 	lw	s5,60(sp)
4fc0208c:	8fb40038 	lw	s4,56(sp)
4fc02090:	8fb30034 	lw	s3,52(sp)
4fc02094:	8fb20030 	lw	s2,48(sp)
4fc02098:	8fb1002c 	lw	s1,44(sp)
4fc0209c:	8fb00028 	lw	s0,40(sp)
4fc020a0:	03e00008 	jr	ra
4fc020a4:	27bd0050 	addiu	sp,sp,80
4fc020a8:	06e200ab 	bltzl	s7,0x4fc02358
4fc020ac:	8e830028 	lw	v1,40(s4)
4fc020b0:	8e8c0024 	lw	t4,36(s4)
4fc020b4:	000c2fc3 	sra	a1,t4,0x1f
4fc020b8:	02e5382a 	slt	a3,s7,a1
4fc020bc:	14e0ffdf 	bnez	a3,0x4fc0203c
4fc020c0:	01802021 	move	a0,t4
4fc020c4:	54b70005 	bnel	a1,s7,0x4fc020dc
4fc020c8:	8e93001c 	lw	s3,28(s4)
4fc020cc:	02cc582b 	sltu	t3,s6,t4
4fc020d0:	1560ffda 	bnez	t3,0x4fc0203c
4fc020d4:	00000000 	nop
4fc020d8:	8e93001c 	lw	s3,28(s4)
4fc020dc:	02c4f82b 	sltu	ra,s6,a0
4fc020e0:	02e5c823 	subu	t9,s7,a1
4fc020e4:	00138fc3 	sra	s1,s3,0x1f
4fc020e8:	02c49023 	subu	s2,s6,a0
4fc020ec:	033fc023 	subu	t8,t9,ra
4fc020f0:	02603021 	move	a2,s3
4fc020f4:	02203821 	move	a3,s1
4fc020f8:	02402021 	move	a0,s2
4fc020fc:	0ff00cf0 	jal	0x4fc033c0 <__divdi3>
4fc02100:	03002821 	move	a1,t8
4fc02104:	00530019 	multu	v0,s3
4fc02108:	00005012 	mflo	t2
4fc0210c:	00007810 	mfhi	t7
4fc02110:	70514802 	mul	t1,v0,s1
4fc02114:	72637002 	mul	t6,s3,v1
4fc02118:	8e840040 	lw	a0,64(s4)
4fc0211c:	01403021 	move	a2,t2
4fc02120:	afb50010 	sw	s5,16(sp)
4fc02124:	012f6821 	addu	t5,t1,t7
4fc02128:	01cd8021 	addu	s0,t6,t5
4fc0212c:	02003821 	move	a3,s0
4fc02130:	024a8023 	subu	s0,s2,t2
4fc02134:	0ff01080 	jal	0x4fc04200 <syscall_00060047>
4fc02138:	00000000 	nop
4fc0213c:	ae820038 	sw	v0,56(s4)
4fc02140:	0ff0066a 	jal	0x4fc019a8 <storage_io_fill_buf>
4fc02144:	02802021 	move	a0,s4
4fc02148:	0ff00c7b 	jal	0x4fc031ec <syscall_0016000a>
4fc0214c:	00000000 	nop
4fc02150:	8e8d003c 	lw	t5,60(s4)
4fc02154:	8e8b0020 	lw	t3,32(s4)
4fc02158:	8e830024 	lw	v1,36(s4)
4fc0215c:	005e5023 	subu	t2,v0,s8
4fc02160:	01aa6021 	addu	t4,t5,t2
4fc02164:	0070f023 	subu	s8,v1,s0
4fc02168:	01709021 	addu	s2,t3,s0
4fc0216c:	ae8c003c 	sw	t4,60(s4)
4fc02170:	ae920020 	sw	s2,32(s4)
4fc02174:	07c1ffbe 	bgez	s8,0x4fc02070
4fc02178:	ae9e0024 	sw	s8,36(s4)
4fc0217c:	100000b0 	b	0x4fc02440
4fc02180:	3c0f4fc0 	lui	t7,0x4fc0
4fc02184:	00000000 	nop
4fc02188:	1ee0ffac 	bgtz	s7,0x4fc0203c
4fc0218c:	00000000 	nop
4fc02190:	56e00004 	bnezl	s7,0x4fc021a4
4fc02194:	8e88001c 	lw	t0,28(s4)
4fc02198:	16c0ffa8 	bnez	s6,0x4fc0203c
4fc0219c:	00000000 	nop
4fc021a0:	8e88001c 	lw	t0,28(s4)
4fc021a4:	8e860030 	lw	a2,48(s4)
4fc021a8:	8e870034 	lw	a3,52(s4)
4fc021ac:	2512ffff 	addiu	s2,t0,-1
4fc021b0:	00128fc3 	sra	s1,s2,0x1f
4fc021b4:	00f19824 	and	s3,a3,s1
4fc021b8:	00d29024 	and	s2,a2,s2
4fc021bc:	00d2782b 	sltu	t7,a2,s2
4fc021c0:	00f37023 	subu	t6,a3,s3
4fc021c4:	00162023 	negu	a0,s6
4fc021c8:	00172823 	negu	a1,s7
4fc021cc:	0004182b 	sltu	v1,zero,a0
4fc021d0:	00a32823 	subu	a1,a1,v1
4fc021d4:	00d25023 	subu	t2,a2,s2
4fc021d8:	01cf6823 	subu	t5,t6,t7
4fc021dc:	0265802a 	slt	s0,s3,a1
4fc021e0:	afaa0020 	sw	t2,32(sp)
4fc021e4:	16000006 	bnez	s0,0x4fc02200
4fc021e8:	afad0024 	sw	t5,36(sp)
4fc021ec:	54b300a0 	bnel	a1,s3,0x4fc02470
4fc021f0:	8e910048 	lw	s1,72(s4)
4fc021f4:	0244c02b 	sltu	t8,s2,a0
4fc021f8:	5300009d 	beqzl	t8,0x4fc02470
4fc021fc:	8e910048 	lw	s1,72(s4)
4fc02200:	0092c02b 	sltu	t8,a0,s2
4fc02204:	00929023 	subu	s2,a0,s2
4fc02208:	00b32023 	subu	a0,a1,s3
4fc0220c:	00088fc3 	sra	s1,t0,0x1f
4fc02210:	00989823 	subu	s3,a0,t8
4fc02214:	01003021 	move	a2,t0
4fc02218:	02203821 	move	a3,s1
4fc0221c:	02402021 	move	a0,s2
4fc02220:	02602821 	move	a1,s3
4fc02224:	0ff00cf0 	jal	0x4fc033c0 <__divdi3>
4fc02228:	01008021 	move	s0,t0
4fc0222c:	00500019 	multu	v0,s0
4fc02230:	0000f812 	mflo	ra
4fc02234:	00007010 	mfhi	t6
4fc02238:	70517802 	mul	t7,v0,s1
4fc0223c:	72035002 	mul	t2,s0,v1
4fc02240:	8fab0020 	lw	t3,32(sp)
4fc02244:	8fac0024 	lw	t4,36(sp)
4fc02248:	017f102b 	sltu	v0,t3,ra
4fc0224c:	01ee6821 	addu	t5,t7,t6
4fc02250:	014d1821 	addu	v1,t2,t5
4fc02254:	01834023 	subu	t0,t4,v1
4fc02258:	017f3023 	subu	a2,t3,ra
4fc0225c:	01022823 	subu	a1,t0,v0
4fc02260:	00d0482b 	sltu	t1,a2,s0
4fc02264:	8e840040 	lw	a0,64(s4)
4fc02268:	00b13823 	subu	a3,a1,s1
4fc0226c:	025fc823 	subu	t9,s2,ra
4fc02270:	00d03023 	subu	a2,a2,s0
4fc02274:	00e93823 	subu	a3,a3,t1
4fc02278:	02198023 	subu	s0,s0,t9
4fc0227c:	1000ffad 	b	0x4fc02134
4fc02280:	afa00010 	sw	zero,16(sp)
4fc02284:	00000000 	nop
4fc02288:	16a0ff6c 	bnez	s5,0x4fc0203c
4fc0228c:	001727c3 	sra	a0,s7,0x1f
4fc02290:	8e82001c 	lw	v0,28(s4)
4fc02294:	00044027 	nor	t0,zero,a0
4fc02298:	000837c3 	sra	a2,t0,0x1f
4fc0229c:	00082fc3 	sra	a1,t0,0x1f
4fc022a0:	00029fc3 	sra	s3,v0,0x1f
4fc022a4:	02c68024 	and	s0,s6,a2
4fc022a8:	02e51824 	and	v1,s7,a1
4fc022ac:	02002021 	move	a0,s0
4fc022b0:	02603821 	move	a3,s3
4fc022b4:	00403021 	move	a2,v0
4fc022b8:	00602821 	move	a1,v1
4fc022bc:	0ff00cf0 	jal	0x4fc033c0 <__divdi3>
4fc022c0:	00409021 	move	s2,v0
4fc022c4:	00520019 	multu	v0,s2
4fc022c8:	00006012 	mflo	t4
4fc022cc:	0000c810 	mfhi	t9
4fc022d0:	7053f802 	mul	ra,v0,s3
4fc022d4:	7243c002 	mul	t8,s2,v1
4fc022d8:	8e910048 	lw	s1,72(s4)
4fc022dc:	8e8f004c 	lw	t7,76(s4)
4fc022e0:	01915021 	addu	t2,t4,s1
4fc022e4:	03f99821 	addu	s3,ra,t9
4fc022e8:	03134821 	addu	t1,t8,s3
4fc022ec:	0151702b 	sltu	t6,t2,s1
4fc022f0:	012f6821 	addu	t5,t1,t7
4fc022f4:	8e840040 	lw	a0,64(s4)
4fc022f8:	01ae5821 	addu	t3,t5,t6
4fc022fc:	01403021 	move	a2,t2
4fc02300:	01603821 	move	a3,t3
4fc02304:	020c8023 	subu	s0,s0,t4
4fc02308:	1000ff8a 	b	0x4fc02134
4fc0230c:	afa00010 	sw	zero,16(sp)
4fc02310:	8e88001c 	lw	t0,28(s4)
4fc02314:	8e860024 	lw	a2,36(s4)
4fc02318:	8e840018 	lw	a0,24(s4)
4fc0231c:	8e870040 	lw	a3,64(s4)
4fc02320:	01063023 	subu	a2,t0,a2
4fc02324:	0ff0106e 	jal	0x4fc041b8 <fwrite>
4fc02328:	24050001 	li	a1,1
4fc0232c:	8e830018 	lw	v1,24(s4)
4fc02330:	8e85001c 	lw	a1,28(s4)
4fc02334:	8e840040 	lw	a0,64(s4)
4fc02338:	ae830020 	sw	v1,32(s4)
4fc0233c:	ae850024 	sw	a1,36(s4)
4fc02340:	02c03021 	move	a2,s6
4fc02344:	02e03821 	move	a3,s7
4fc02348:	0ff01080 	jal	0x4fc04200 <syscall_00060047>
4fc0234c:	afb50010 	sw	s5,16(sp)
4fc02350:	1000ff48 	b	0x4fc02074
4fc02354:	00001021 	move	v0,zero
4fc02358:	afa30018 	sw	v1,24(sp)
4fc0235c:	8fa80018 	lw	t0,24(sp)
4fc02360:	8e850024 	lw	a1,36(s4)
4fc02364:	00163023 	negu	a2,s6
4fc02368:	00173823 	negu	a3,s7
4fc0236c:	0006182b 	sltu	v1,zero,a2
4fc02370:	00e33823 	subu	a3,a3,v1
4fc02374:	01051823 	subu	v1,t0,a1
4fc02378:	000347c3 	sra	t0,v1,0x1f
4fc0237c:	0107102a 	slt	v0,t0,a3
4fc02380:	54400008 	bnezl	v0,0x4fc023a4
4fc02384:	8e8b001c 	lw	t3,28(s4)
4fc02388:	10e80003 	beq	a3,t0,0x4fc02398
4fc0238c:	0066602b 	sltu	t4,v1,a2
4fc02390:	1000ff2a 	b	0x4fc0203c
4fc02394:	02c08021 	move	s0,s6
4fc02398:	5180ff28 	beqzl	t4,0x4fc0203c
4fc0239c:	02c08021 	move	s0,s6
4fc023a0:	8e8b001c 	lw	t3,28(s4)
4fc023a4:	00606021 	move	t4,v1
4fc023a8:	00cc102b 	sltu	v0,a2,t4
4fc023ac:	00e82023 	subu	a0,a3,t0
4fc023b0:	000b9fc3 	sra	s3,t3,0x1f
4fc023b4:	00cc8023 	subu	s0,a2,t4
4fc023b8:	00824023 	subu	t0,a0,v0
4fc023bc:	01603021 	move	a2,t3
4fc023c0:	02002021 	move	a0,s0
4fc023c4:	01002821 	move	a1,t0
4fc023c8:	02603821 	move	a3,s3
4fc023cc:	0ff00cf0 	jal	0x4fc033c0 <__divdi3>
4fc023d0:	01609021 	move	s2,t3
4fc023d4:	00520019 	multu	v0,s2
4fc023d8:	00004810 	mfhi	t1
4fc023dc:	00004012 	mflo	t0
4fc023e0:	70532802 	mul	a1,v0,s3
4fc023e4:	7243f802 	mul	ra,s2,v1
4fc023e8:	8fb80018 	lw	t8,24(sp)
4fc023ec:	8e840040 	lw	a0,64(s4)
4fc023f0:	00188fc3 	sra	s1,t8,0x1f
4fc023f4:	00a9c821 	addu	t9,a1,t1
4fc023f8:	03f94821 	addu	t1,ra,t9
4fc023fc:	00084023 	negu	t0,t0
4fc02400:	00094823 	negu	t1,t1
4fc02404:	0008102b 	sltu	v0,zero,t0
4fc02408:	01224823 	subu	t1,t1,v0
4fc0240c:	0118782b 	sltu	t7,t0,t8
4fc02410:	01317023 	subu	t6,t1,s1
4fc02414:	01183023 	subu	a2,t0,t8
4fc02418:	01cf6823 	subu	t5,t6,t7
4fc0241c:	00d2502b 	sltu	t2,a2,s2
4fc02420:	01b33823 	subu	a3,t5,s3
4fc02424:	02085821 	addu	t3,s0,t0
4fc02428:	00d23023 	subu	a2,a2,s2
4fc0242c:	00ea3823 	subu	a3,a3,t2
4fc02430:	024b8023 	subu	s0,s2,t3
4fc02434:	1000ff3f 	b	0x4fc02134
4fc02438:	afb50010 	sw	s5,16(sp)
4fc0243c:	3c0f4fc0 	lui	t7,0x4fc0
4fc02440:	3c134fc0 	lui	s3,0x4fc0
4fc02444:	02a03021 	move	a2,s5
4fc02448:	26644a58 	addiu	a0,s3,19032
4fc0244c:	25e54a4c 	addiu	a1,t7,19020
4fc02450:	02e03821 	move	a3,s7
4fc02454:	afb60010 	sw	s6,16(sp)
4fc02458:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc0245c:	24150001 	li	s5,1
4fc02460:	2402ffff 	li	v0,-1
4fc02464:	ae950038 	sw	s5,56(s4)
4fc02468:	1000ff03 	b	0x4fc02078
4fc0246c:	ae800024 	sw	zero,36(s4)
4fc02470:	8e85004c 	lw	a1,76(s4)
4fc02474:	00d2102b 	sltu	v0,a2,s2
4fc02478:	00f34023 	subu	t0,a3,s3
4fc0247c:	00d23023 	subu	a2,a2,s2
4fc02480:	01023823 	subu	a3,t0,v0
4fc02484:	00d13021 	addu	a2,a2,s1
4fc02488:	8e840040 	lw	a0,64(s4)
4fc0248c:	00d1482b 	sltu	t1,a2,s1
4fc02490:	00e5f821 	addu	ra,a3,a1
4fc02494:	03e93821 	addu	a3,ra,t1
4fc02498:	0ff01080 	jal	0x4fc04200 <syscall_00060047>
4fc0249c:	afa00010 	sw	zero,16(sp)
4fc024a0:	ae820038 	sw	v0,56(s4)
4fc024a4:	0ff0066a 	jal	0x4fc019a8 <storage_io_fill_buf>
4fc024a8:	02802021 	move	a0,s4
4fc024ac:	8e990020 	lw	t9,32(s4)
4fc024b0:	ae800024 	sw	zero,36(s4)
4fc024b4:	03328021 	addu	s0,t9,s2
4fc024b8:	ae900020 	sw	s0,32(s4)
4fc024bc:	1000fedf 	b	0x4fc0203c
4fc024c0:	02c08021 	move	s0,s6
4fc024c4:	00000000 	nop

4fc024c8 <storage_io_create>:
4fc024c8:	27bdffd8 	addiu	sp,sp,-40
4fc024cc:	afb20020 	sw	s2,32(sp)
4fc024d0:	00809021 	move	s2,a0
4fc024d4:	24040060 	li	a0,96
4fc024d8:	afb1001c 	sw	s1,28(sp)
4fc024dc:	afb00018 	sw	s0,24(sp)
4fc024e0:	afbf0024 	sw	ra,36(sp)
4fc024e4:	0ff00c76 	jal	0x4fc031d8
4fc024e8:	00a08821 	move	s1,a1
4fc024ec:	00408021 	move	s0,v0
4fc024f0:	00402021 	move	a0,v0
4fc024f4:	24060060 	li	a2,96
4fc024f8:	00002821 	move	a1,zero
4fc024fc:	12000027 	beqz	s0,0x4fc0259c
4fc02500:	00001021 	move	v0,zero
4fc02504:	0ff00c64 	jal	0x4fc03190 <syscall_0016000e>
4fc02508:	00000000 	nop
4fc0250c:	02202021 	move	a0,s1
4fc02510:	27a50010 	addiu	a1,sp,16
4fc02514:	ae000040 	sw	zero,64(s0)
4fc02518:	ae120010 	sw	s2,16(s0)
4fc0251c:	ae11001c 	sw	s1,28(s0)
4fc02520:	1640001e 	bnez	s2,0x4fc0259c
4fc02524:	00001021 	move	v0,zero
4fc02528:	3c0b4fc0 	lui	t3,0x4fc0
4fc0252c:	3c094fc0 	lui	t1,0x4fc0
4fc02530:	3c074fc0 	lui	a3,0x4fc0
4fc02534:	3c024fc0 	lui	v0,0x4fc0
4fc02538:	256a1b70 	addiu	t2,t3,7024
4fc0253c:	25281e78 	addiu	t0,t1,7800
4fc02540:	24e61fd0 	addiu	a2,a3,8144
4fc02544:	24431910 	addiu	v1,v0,6416
4fc02548:	ae0a0000 	sw	t2,0(s0)
4fc0254c:	ae080004 	sw	t0,4(s0)
4fc02550:	ae060008 	sw	a2,8(s0)
4fc02554:	0ff00c70 	jal	0x4fc031c0 <syscall_00160002>
4fc02558:	ae03000c 	sw	v1,12(s0)
4fc0255c:	3c044fc0 	lui	a0,0x4fc0
4fc02560:	24844a88 	addiu	a0,a0,19080
4fc02564:	24050001 	li	a1,1
4fc02568:	1040001b 	beqz	v0,0x4fc025d8
4fc0256c:	ae020018 	sw	v0,24(s0)
4fc02570:	ae020020 	sw	v0,32(s0)
4fc02574:	0ff01091 	jal	0x4fc04244 <dlopen>
4fc02578:	ae000024 	sw	zero,36(s0)
4fc0257c:	3c054fc0 	lui	a1,0x4fc0
4fc02580:	00402021 	move	a0,v0
4fc02584:	24a54a94 	addiu	a1,a1,19092
4fc02588:	1440000b 	bnez	v0,0x4fc025b8
4fc0258c:	ae02005c 	sw	v0,92(s0)
4fc02590:	240dffff 	li	t5,-1
4fc02594:	ae0d0044 	sw	t5,68(s0)
4fc02598:	02001021 	move	v0,s0
4fc0259c:	8fbf0024 	lw	ra,36(sp)
4fc025a0:	8fb20020 	lw	s2,32(sp)
4fc025a4:	8fb1001c 	lw	s1,28(sp)
4fc025a8:	8fb00018 	lw	s0,24(sp)
4fc025ac:	03e00008 	jr	ra
4fc025b0:	27bd0028 	addiu	sp,sp,40
4fc025b4:	00000000 	nop
4fc025b8:	0ff01097 	jal	0x4fc0425c <dlsym>
4fc025bc:	00000000 	nop
4fc025c0:	3c0c4fc0 	lui	t4,0x4fc0
4fc025c4:	1440fff4 	bnez	v0,0x4fc02598
4fc025c8:	ad82505c 	sw	v0,20572(t4)
4fc025cc:	240dffff 	li	t5,-1
4fc025d0:	1000fff1 	b	0x4fc02598
4fc025d4:	ae0d0044 	sw	t5,68(s0)
4fc025d8:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc025dc:	02002021 	move	a0,s0
4fc025e0:	1000ffee 	b	0x4fc0259c
4fc025e4:	00001021 	move	v0,zero

4fc025e8 <storage_io_close_file>:
4fc025e8:	27bdffe8 	addiu	sp,sp,-24
4fc025ec:	afb00010 	sw	s0,16(sp)
4fc025f0:	afbf0014 	sw	ra,20(sp)
4fc025f4:	8c870040 	lw	a3,64(a0)
4fc025f8:	10e0000b 	beqz	a3,0x4fc02628
4fc025fc:	00808021 	move	s0,a0
4fc02600:	8c820010 	lw	v0,16(a0)
4fc02604:	54400008 	bnezl	v0,0x4fc02628
4fc02608:	ae000040 	sw	zero,64(s0)
4fc0260c:	8c830014 	lw	v1,20(a0)
4fc02610:	24040001 	li	a0,1
4fc02614:	10640011 	beq	v1,a0,0x4fc0265c
4fc02618:	24050001 	li	a1,1
4fc0261c:	0ff01068 	jal	0x4fc041a0 <fclose>
4fc02620:	8e040040 	lw	a0,64(s0)
4fc02624:	ae000040 	sw	zero,64(s0)
4fc02628:	8e070018 	lw	a3,24(s0)
4fc0262c:	00004821 	move	t1,zero
4fc02630:	00002821 	move	a1,zero
4fc02634:	ae000038 	sw	zero,56(s0)
4fc02638:	ae000024 	sw	zero,36(s0)
4fc0263c:	ae090030 	sw	t1,48(s0)
4fc02640:	ae050034 	sw	a1,52(s0)
4fc02644:	ae070020 	sw	a3,32(s0)
4fc02648:	8fbf0014 	lw	ra,20(sp)
4fc0264c:	8fb00010 	lw	s0,16(sp)
4fc02650:	00001021 	move	v0,zero
4fc02654:	03e00008 	jr	ra
4fc02658:	27bd0018 	addiu	sp,sp,24
4fc0265c:	8e08001c 	lw	t0,28(s0)
4fc02660:	8e060024 	lw	a2,36(s0)
4fc02664:	8e040018 	lw	a0,24(s0)
4fc02668:	0ff0106e 	jal	0x4fc041b8 <fwrite>
4fc0266c:	01063023 	subu	a2,t0,a2
4fc02670:	0ff01068 	jal	0x4fc041a0 <fclose>
4fc02674:	8e040040 	lw	a0,64(s0)
4fc02678:	1000ffeb 	b	0x4fc02628
4fc0267c:	ae000040 	sw	zero,64(s0)

4fc02680 <storage_io_reset_pos>:
4fc02680:	27bdffe0 	addiu	sp,sp,-32
4fc02684:	00003021 	move	a2,zero
4fc02688:	afb00018 	sw	s0,24(sp)
4fc0268c:	00808021 	move	s0,a0
4fc02690:	afbf001c 	sw	ra,28(sp)
4fc02694:	8c840030 	lw	a0,48(a0)
4fc02698:	8e030034 	lw	v1,52(s0)
4fc0269c:	00831025 	or	v0,a0,v1
4fc026a0:	10400025 	beqz	v0,0x4fc02738
4fc026a4:	00003821 	move	a3,zero
4fc026a8:	8e020054 	lw	v0,84(s0)
4fc026ac:	18400014 	blez	v0,0x4fc02700
4fc026b0:	00000000 	nop
4fc026b4:	8e070058 	lw	a3,88(s0)
4fc026b8:	50e00017 	beqzl	a3,0x4fc02718
4fc026bc:	8e020030 	lw	v0,48(s0)
4fc026c0:	8e0c0050 	lw	t4,80(s0)
4fc026c4:	8e0d0048 	lw	t5,72(s0)
4fc026c8:	8e0a0054 	lw	t2,84(s0)
4fc026cc:	8e0b004c 	lw	t3,76(s0)
4fc026d0:	018d482b 	sltu	t1,t4,t5
4fc026d4:	014b4023 	subu	t0,t2,t3
4fc026d8:	018d1023 	subu	v0,t4,t5
4fc026dc:	01091823 	subu	v1,t0,t1
4fc026e0:	ae000058 	sw	zero,88(s0)
4fc026e4:	ae020030 	sw	v0,48(s0)
4fc026e8:	ae030034 	sw	v1,52(s0)
4fc026ec:	8fbf001c 	lw	ra,28(sp)
4fc026f0:	8fb00018 	lw	s0,24(sp)
4fc026f4:	03e00008 	jr	ra
4fc026f8:	27bd0020 	addiu	sp,sp,32
4fc026fc:	00000000 	nop
4fc02700:	54400005 	bnezl	v0,0x4fc02718
4fc02704:	8e020030 	lw	v0,48(s0)
4fc02708:	8e060050 	lw	a2,80(s0)
4fc0270c:	54c0ffea 	bnezl	a2,0x4fc026b8
4fc02710:	8e070058 	lw	a3,88(s0)
4fc02714:	8e020030 	lw	v0,48(s0)
4fc02718:	8e030034 	lw	v1,52(s0)
4fc0271c:	ae020050 	sw	v0,80(s0)
4fc02720:	ae030054 	sw	v1,84(s0)
4fc02724:	8fbf001c 	lw	ra,28(sp)
4fc02728:	8fb00018 	lw	s0,24(sp)
4fc0272c:	03e00008 	jr	ra
4fc02730:	27bd0020 	addiu	sp,sp,32
4fc02734:	00000000 	nop
4fc02738:	8e040040 	lw	a0,64(s0)
4fc0273c:	24050002 	li	a1,2
4fc02740:	0ff01080 	jal	0x4fc04200 <syscall_00060047>
4fc02744:	afa50010 	sw	a1,16(sp)
4fc02748:	0ff01083 	jal	0x4fc0420c <syscall_00060048>
4fc0274c:	8e040040 	lw	a0,64(s0)
4fc02750:	ae020030 	sw	v0,48(s0)
4fc02754:	1000ffd4 	b	0x4fc026a8
4fc02758:	ae030034 	sw	v1,52(s0)
4fc0275c:	00000000 	nop
4fc02760:	8c8b0044 	lw	t3,68(a0)
4fc02764:	38a90001 	xori	t1,a1,0x1
4fc02768:	000b5027 	nor	t2,zero,t3
4fc0276c:	2d230001 	sltiu	v1,t1,1
4fc02770:	2d480001 	sltiu	t0,t2,1
4fc02774:	01031024 	and	v0,t0,v1
4fc02778:	1440000d 	bnez	v0,0x4fc027b0
4fc0277c:	2403ffff 	li	v1,-1
4fc02780:	00c07021 	move	t6,a2
4fc02784:	00e06021 	move	t4,a3
4fc02788:	00066fc3 	sra	t5,a2,0x1f
4fc0278c:	000737c3 	sra	a2,a3,0x1f
4fc02790:	24070001 	li	a3,1
4fc02794:	ac870058 	sw	a3,88(a0)
4fc02798:	ac850044 	sw	a1,68(a0)
4fc0279c:	ac8e0048 	sw	t6,72(a0)
4fc027a0:	ac8d004c 	sw	t5,76(a0)
4fc027a4:	ac8c0050 	sw	t4,80(a0)
4fc027a8:	ac860054 	sw	a2,84(a0)
4fc027ac:	00001821 	move	v1,zero
4fc027b0:	03e00008 	jr	ra
4fc027b4:	00601021 	move	v0,v1

4fc027b8 <storage_io_open>:
4fc027b8:	27bdffd0 	addiu	sp,sp,-48
4fc027bc:	afb20028 	sw	s2,40(sp)
4fc027c0:	afb10024 	sw	s1,36(sp)
4fc027c4:	afb00020 	sw	s0,32(sp)
4fc027c8:	afbf002c 	sw	ra,44(sp)
4fc027cc:	8c870044 	lw	a3,68(a0)
4fc027d0:	8c820048 	lw	v0,72(a0)
4fc027d4:	8c8a004c 	lw	t2,76(a0)
4fc027d8:	8c880050 	lw	t0,80(a0)
4fc027dc:	8c890054 	lw	t1,84(a0)
4fc027e0:	00808021 	move	s0,a0
4fc027e4:	3c044fc0 	lui	a0,0x4fc0
4fc027e8:	00c08821 	move	s1,a2
4fc027ec:	24844aa0 	addiu	a0,a0,19104
4fc027f0:	00e03021 	move	a2,a3
4fc027f4:	afa20010 	sw	v0,16(sp)
4fc027f8:	afaa0014 	sw	t2,20(sp)
4fc027fc:	afa80018 	sw	t0,24(sp)
4fc02800:	afa9001c 	sw	t1,28(sp)
4fc02804:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc02808:	00a09021 	move	s2,a1
4fc0280c:	8e030010 	lw	v1,16(s0)
4fc02810:	ae110014 	sw	s1,20(s0)
4fc02814:	14600010 	bnez	v1,0x4fc02858
4fc02818:	ae00003c 	sw	zero,60(s0)
4fc0281c:	12200010 	beqz	s1,0x4fc02860
4fc02820:	240f0001 	li	t7,1
4fc02824:	122f003d 	beq	s1,t7,0x4fc0291c
4fc02828:	3c114fc0 	lui	s1,0x4fc0
4fc0282c:	00000000 	nop
4fc02830:	8e1f0040 	lw	ra,64(s0)
4fc02834:	2403ffff 	li	v1,-1
4fc02838:	001f180b 	movn	v1,zero,ra
4fc0283c:	8fbf002c 	lw	ra,44(sp)
4fc02840:	8fb20028 	lw	s2,40(sp)
4fc02844:	8fb10024 	lw	s1,36(sp)
4fc02848:	8fb00020 	lw	s0,32(sp)
4fc0284c:	00601021 	move	v0,v1
4fc02850:	03e00008 	jr	ra
4fc02854:	27bd0030 	addiu	sp,sp,48
4fc02858:	1000fff5 	b	0x4fc02830
4fc0285c:	ae000040 	sw	zero,64(s0)
4fc02860:	0ff0097a 	jal	0x4fc025e8 <storage_io_close_file>
4fc02864:	02002021 	move	a0,s0
4fc02868:	3c064fc0 	lui	a2,0x4fc0
4fc0286c:	24c54ac4 	addiu	a1,a2,19140
4fc02870:	0ff01065 	jal	0x4fc04194 <fopen>
4fc02874:	02402021 	move	a0,s2
4fc02878:	3c054fc0 	lui	a1,0x4fc0
4fc0287c:	ae020040 	sw	v0,64(s0)
4fc02880:	10400044 	beqz	v0,0x4fc02994
4fc02884:	24a44ac8 	addiu	a0,a1,19144
4fc02888:	0ff01071 	jal	0x4fc041c4 <fileno>
4fc0288c:	00402021 	move	a0,v0
4fc02890:	00402021 	move	a0,v0
4fc02894:	24050025 	li	a1,37
4fc02898:	0ff0107a 	jal	0x4fc041e8 <fcntl>
4fc0289c:	00003021 	move	a2,zero
4fc028a0:	0ff01071 	jal	0x4fc041c4 <fileno>
4fc028a4:	8e040040 	lw	a0,64(s0)
4fc028a8:	00402021 	move	a0,v0
4fc028ac:	00003021 	move	a2,zero
4fc028b0:	0ff0107a 	jal	0x4fc041e8 <fcntl>
4fc028b4:	24050027 	li	a1,39
4fc028b8:	8e040040 	lw	a0,64(s0)
4fc028bc:	0ff01074 	jal	0x4fc041d0 <setbuf>
4fc028c0:	00002821 	move	a1,zero
4fc028c4:	0ff009a0 	jal	0x4fc02680 <storage_io_reset_pos>
4fc028c8:	02002021 	move	a0,s0
4fc028cc:	ae030034 	sw	v1,52(s0)
4fc028d0:	ae020030 	sw	v0,48(s0)
4fc028d4:	8e020034 	lw	v0,52(s0)
4fc028d8:	5c40ffd6 	bgtzl	v0,0x4fc02834
4fc028dc:	8e1f0040 	lw	ra,64(s0)
4fc028e0:	14400006 	bnez	v0,0x4fc028fc
4fc028e4:	3c0e4fc0 	lui	t6,0x4fc0
4fc028e8:	8e0c0030 	lw	t4,48(s0)
4fc028ec:	2d8b0200 	sltiu	t3,t4,512
4fc028f0:	5160ffd0 	beqzl	t3,0x4fc02834
4fc028f4:	8e1f0040 	lw	ra,64(s0)
4fc028f8:	3c0e4fc0 	lui	t6,0x4fc0
4fc028fc:	3c0d4fc0 	lui	t5,0x4fc0
4fc02900:	25c44ae4 	addiu	a0,t6,19172
4fc02904:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc02908:	25a54a4c 	addiu	a1,t5,19020
4fc0290c:	0ff0097a 	jal	0x4fc025e8 <storage_io_close_file>
4fc02910:	02002021 	move	a0,s0
4fc02914:	1000ffc9 	b	0x4fc0283c
4fc02918:	2403ffff 	li	v1,-1
4fc0291c:	26254ac0 	addiu	a1,s1,19136
4fc02920:	0ff01065 	jal	0x4fc04194 <fopen>
4fc02924:	02402021 	move	a0,s2
4fc02928:	00408821 	move	s1,v0
4fc0292c:	0ff0097a 	jal	0x4fc025e8 <storage_io_close_file>
4fc02930:	02002021 	move	a0,s0
4fc02934:	12200015 	beqz	s1,0x4fc0298c
4fc02938:	02202021 	move	a0,s1
4fc0293c:	0ff01071 	jal	0x4fc041c4 <fileno>
4fc02940:	ae110040 	sw	s1,64(s0)
4fc02944:	00402021 	move	a0,v0
4fc02948:	24050025 	li	a1,37
4fc0294c:	0ff0107a 	jal	0x4fc041e8 <fcntl>
4fc02950:	00003021 	move	a2,zero
4fc02954:	0ff01071 	jal	0x4fc041c4 <fileno>
4fc02958:	8e040040 	lw	a0,64(s0)
4fc0295c:	00402021 	move	a0,v0
4fc02960:	24050027 	li	a1,39
4fc02964:	0ff0107a 	jal	0x4fc041e8 <fcntl>
4fc02968:	00003021 	move	a2,zero
4fc0296c:	8e040040 	lw	a0,64(s0)
4fc02970:	0ff01074 	jal	0x4fc041d0 <setbuf>
4fc02974:	00002821 	move	a1,zero
4fc02978:	8e190018 	lw	t9,24(s0)
4fc0297c:	8e12001c 	lw	s2,28(s0)
4fc02980:	ae190020 	sw	t9,32(s0)
4fc02984:	1000ffaa 	b	0x4fc02830
4fc02988:	ae120024 	sw	s2,36(s0)
4fc0298c:	3c104fc0 	lui	s0,0x4fc0
4fc02990:	26044af4 	addiu	a0,s0,19188
4fc02994:	3c184fc0 	lui	t8,0x4fc0
4fc02998:	27054a4c 	addiu	a1,t8,19020
4fc0299c:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc029a0:	02403021 	move	a2,s2
4fc029a4:	1000ffa5 	b	0x4fc0283c
4fc029a8:	2403ffff 	li	v1,-1
4fc029ac:	00000000 	nop

4fc029b0 <storage_io_dispose>:
4fc029b0:	27bdffe0 	addiu	sp,sp,-32
4fc029b4:	afb10014 	sw	s1,20(sp)
4fc029b8:	afb00010 	sw	s0,16(sp)
4fc029bc:	afbf0018 	sw	ra,24(sp)
4fc029c0:	00808821 	move	s1,a0
4fc029c4:	1080000b 	beqz	a0,0x4fc029f4
4fc029c8:	00808021 	move	s0,a0
4fc029cc:	0ff0097a 	jal	0x4fc025e8 <storage_io_close_file>
4fc029d0:	00000000 	nop
4fc029d4:	8e230018 	lw	v1,24(s1)
4fc029d8:	14600011 	bnez	v1,0x4fc02a20
4fc029dc:	00602021 	move	a0,v1
4fc029e0:	8e02005c 	lw	v0,92(s0)
4fc029e4:	1440000a 	bnez	v0,0x4fc02a10
4fc029e8:	00402021 	move	a0,v0
4fc029ec:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc029f0:	02202021 	move	a0,s1
4fc029f4:	8fbf0018 	lw	ra,24(sp)
4fc029f8:	8fb10014 	lw	s1,20(sp)
4fc029fc:	8fb00010 	lw	s0,16(sp)
4fc02a00:	00001021 	move	v0,zero
4fc02a04:	03e00008 	jr	ra
4fc02a08:	27bd0020 	addiu	sp,sp,32
4fc02a0c:	00000000 	nop
4fc02a10:	0ff01094 	jal	0x4fc04250 <dlclose>
4fc02a14:	00000000 	nop
4fc02a18:	1000fff4 	b	0x4fc029ec
4fc02a1c:	ae00005c 	sw	zero,92(s0)
4fc02a20:	0ff00c73 	jal	0x4fc031cc <syscall_00160003>
4fc02a24:	00000000 	nop
4fc02a28:	8e02005c 	lw	v0,92(s0)
4fc02a2c:	ae200018 	sw	zero,24(s1)
4fc02a30:	1040ffee 	beqz	v0,0x4fc029ec
4fc02a34:	00402021 	move	a0,v0
4fc02a38:	1000fff5 	b	0x4fc02a10
4fc02a3c:	00000000 	nop

4fc02a40 <storage_io_get_elapsed>:
4fc02a40:	8c83003c 	lw	v1,60(a0)
4fc02a44:	00001021 	move	v0,zero
4fc02a48:	03e00008 	jr	ra
4fc02a4c:	aca30000 	sw	v1,0(a1)

4fc02a50 <storage_get_space>:
4fc02a50:	27bdffa8 	addiu	sp,sp,-88
4fc02a54:	afb1004c 	sw	s1,76(sp)
4fc02a58:	00a08821 	move	s1,a1
4fc02a5c:	afb00048 	sw	s0,72(sp)
4fc02a60:	afbf0050 	sw	ra,80(sp)
4fc02a64:	0ff01077 	jal	0x4fc041dc <statfs>
4fc02a68:	27a50010 	addiu	a1,sp,16
4fc02a6c:	3c044fc0 	lui	a0,0x4fc0
4fc02a70:	3c054fc0 	lui	a1,0x4fc0
4fc02a74:	00408021 	move	s0,v0
4fc02a78:	24844b10 	addiu	a0,a0,19216
4fc02a7c:	14400014 	bnez	v0,0x4fc02ad0
4fc02a80:	24a54a4c 	addiu	a1,a1,19020
4fc02a84:	8fa30014 	lw	v1,20(sp)
4fc02a88:	8fa20024 	lw	v0,36(sp)
4fc02a8c:	8fa40040 	lw	a0,64(sp)
4fc02a90:	00620019 	multu	v1,v0
4fc02a94:	00003810 	mfhi	a3
4fc02a98:	04e00015 	bltz	a3,0x4fc02af0
4fc02a9c:	00003012 	mflo	a2
4fc02aa0:	00064a82 	srl	t1,a2,0xa
4fc02aa4:	00075580 	sll	t2,a3,0x16
4fc02aa8:	012a3025 	or	a2,t1,t2
4fc02aac:	02001021 	move	v0,s0
4fc02ab0:	ae240004 	sw	a0,4(s1)
4fc02ab4:	ae260000 	sw	a2,0(s1)
4fc02ab8:	8fbf0050 	lw	ra,80(sp)
4fc02abc:	8fb1004c 	lw	s1,76(sp)
4fc02ac0:	8fb00048 	lw	s0,72(sp)
4fc02ac4:	03e00008 	jr	ra
4fc02ac8:	27bd0058 	addiu	sp,sp,88
4fc02acc:	00000000 	nop
4fc02ad0:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc02ad4:	00000000 	nop
4fc02ad8:	02001021 	move	v0,s0
4fc02adc:	8fbf0050 	lw	ra,80(sp)
4fc02ae0:	8fb1004c 	lw	s1,76(sp)
4fc02ae4:	8fb00048 	lw	s0,72(sp)
4fc02ae8:	03e00008 	jr	ra
4fc02aec:	27bd0058 	addiu	sp,sp,88
4fc02af0:	24c603ff 	addiu	a2,a2,1023
4fc02af4:	2cc803ff 	sltiu	t0,a2,1023
4fc02af8:	1000ffe9 	b	0x4fc02aa0
4fc02afc:	00e83821 	addu	a3,a3,t0
4fc02b00:	03e00008 	jr	ra
4fc02b04:	ac85001c 	sw	a1,28(a0)

4fc02b08 <storage_flash_ioctl>:
4fc02b08:	27bdffe8 	addiu	sp,sp,-24
4fc02b0c:	3c044fc0 	lui	a0,0x4fc0
4fc02b10:	24844b24 	addiu	a0,a0,19236
4fc02b14:	afb00010 	sw	s0,16(sp)
4fc02b18:	afbf0014 	sw	ra,20(sp)
4fc02b1c:	0ff01086 	jal	0x4fc04218
4fc02b20:	24050002 	li	a1,2
4fc02b24:	00408021 	move	s0,v0
4fc02b28:	00402021 	move	a0,v0
4fc02b2c:	24050388 	li	a1,904
4fc02b30:	04400009 	bltz	v0,0x4fc02b58
4fc02b34:	00003021 	move	a2,zero
4fc02b38:	0ff0107d 	jal	0x4fc041f4 <ioctl>
4fc02b3c:	00000000 	nop
4fc02b40:	02002021 	move	a0,s0
4fc02b44:	8fbf0014 	lw	ra,20(sp)
4fc02b48:	8fb00010 	lw	s0,16(sp)
4fc02b4c:	0bf01062 	j	0x4fc04188 <close>
4fc02b50:	27bd0018 	addiu	sp,sp,24
4fc02b54:	00000000 	nop
4fc02b58:	3c024fc0 	lui	v0,0x4fc0
4fc02b5c:	3c054fc0 	lui	a1,0x4fc0
4fc02b60:	8fbf0014 	lw	ra,20(sp)
4fc02b64:	8fb00010 	lw	s0,16(sp)
4fc02b68:	24444b30 	addiu	a0,v0,19248
4fc02b6c:	24a54a4c 	addiu	a1,a1,19020
4fc02b70:	0bf00c6a 	j	0x4fc031a8 <syscall_00160011>
4fc02b74:	27bd0018 	addiu	sp,sp,24
4fc02b78:	0bf009d8 	j	0x4fc02760
4fc02b7c:	8c840010 	lw	a0,16(a0)

4fc02b80 <storage_io_reopen>:
4fc02b80:	27bdffe8 	addiu	sp,sp,-24
4fc02b84:	afb00010 	sw	s0,16(sp)
4fc02b88:	00808021 	move	s0,a0
4fc02b8c:	afbf0014 	sw	ra,20(sp)
4fc02b90:	8c840010 	lw	a0,16(a0)
4fc02b94:	0ff009ee 	jal	0x4fc027b8 <storage_io_open>
4fc02b98:	8e060024 	lw	a2,36(s0)
4fc02b9c:	2404ffff 	li	a0,-1
4fc02ba0:	04400008 	bltz	v0,0x4fc02bc4
4fc02ba4:	2405ffff 	li	a1,-1
4fc02ba8:	0ff009a0 	jal	0x4fc02680 <storage_io_reset_pos>
4fc02bac:	8e040010 	lw	a0,16(s0)
4fc02bb0:	ae020018 	sw	v0,24(s0)
4fc02bb4:	ae000020 	sw	zero,32(s0)
4fc02bb8:	ae03001c 	sw	v1,28(s0)
4fc02bbc:	00402021 	move	a0,v0
4fc02bc0:	00602821 	move	a1,v1
4fc02bc4:	8fbf0014 	lw	ra,20(sp)
4fc02bc8:	8fb00010 	lw	s0,16(sp)
4fc02bcc:	00801021 	move	v0,a0
4fc02bd0:	00a01821 	move	v1,a1
4fc02bd4:	03e00008 	jr	ra
4fc02bd8:	27bd0018 	addiu	sp,sp,24
4fc02bdc:	00000000 	nop

4fc02be0 <stream_input_read>:
4fc02be0:	00803821 	move	a3,a0
4fc02be4:	00a04021 	move	t0,a1
4fc02be8:	27bdffe8 	addiu	sp,sp,-24
4fc02bec:	2ce90001 	sltiu	t1,a3,1
4fc02bf0:	2d030001 	sltiu	v1,t0,1
4fc02bf4:	3c044fc0 	lui	a0,0x4fc0
4fc02bf8:	3c054fc0 	lui	a1,0x4fc0
4fc02bfc:	01231025 	or	v0,t1,v1
4fc02c00:	afbf0010 	sw	ra,16(sp)
4fc02c04:	24844b50 	addiu	a0,a0,19280
4fc02c08:	14400011 	bnez	v0,0x4fc02c50
4fc02c0c:	24a54b64 	addiu	a1,a1,19300
4fc02c10:	8ceb0020 	lw	t3,32(a3)
4fc02c14:	3c0d4fc0 	lui	t5,0x4fc0
4fc02c18:	3c0c4fc0 	lui	t4,0x4fc0
4fc02c1c:	240a0001 	li	t2,1
4fc02c20:	25a44b78 	addiu	a0,t5,19320
4fc02c24:	116a0010 	beq	t3,t2,0x4fc02c68
4fc02c28:	25854b64 	addiu	a1,t4,19300
4fc02c2c:	8cee0010 	lw	t6,16(a3)
4fc02c30:	8fbf0010 	lw	ra,16(sp)
4fc02c34:	01002021 	move	a0,t0
4fc02c38:	8dd90000 	lw	t9,0(t6)
4fc02c3c:	24050001 	li	a1,1
4fc02c40:	01c03821 	move	a3,t6
4fc02c44:	03200008 	jr	t9
4fc02c48:	27bd0018 	addiu	sp,sp,24
4fc02c4c:	00000000 	nop
4fc02c50:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc02c54:	00000000 	nop
4fc02c58:	8fbf0010 	lw	ra,16(sp)
4fc02c5c:	00001021 	move	v0,zero
4fc02c60:	03e00008 	jr	ra
4fc02c64:	27bd0018 	addiu	sp,sp,24
4fc02c68:	0ff00c78 	jal	0x4fc031e0 <syscall_00160009>
4fc02c6c:	00000000 	nop
4fc02c70:	8fbf0010 	lw	ra,16(sp)
4fc02c74:	00001021 	move	v0,zero
4fc02c78:	03e00008 	jr	ra
4fc02c7c:	27bd0018 	addiu	sp,sp,24

4fc02c80 <stream_input_write>:
4fc02c80:	00803821 	move	a3,a0
4fc02c84:	2ca20001 	sltiu	v0,a1,1
4fc02c88:	27bdffe8 	addiu	sp,sp,-24
4fc02c8c:	2ce80001 	sltiu	t0,a3,1
4fc02c90:	01021825 	or	v1,t0,v0
4fc02c94:	00a02021 	move	a0,a1
4fc02c98:	afbf0010 	sw	ra,16(sp)
4fc02c9c:	14600008 	bnez	v1,0x4fc02cc0
4fc02ca0:	24050001 	li	a1,1
4fc02ca4:	8cea0010 	lw	t2,16(a3)
4fc02ca8:	8fbf0010 	lw	ra,16(sp)
4fc02cac:	01403821 	move	a3,t2
4fc02cb0:	8d590004 	lw	t9,4(t2)
4fc02cb4:	03200008 	jr	t9
4fc02cb8:	27bd0018 	addiu	sp,sp,24
4fc02cbc:	00000000 	nop
4fc02cc0:	3c044fc0 	lui	a0,0x4fc0
4fc02cc4:	3c054fc0 	lui	a1,0x4fc0
4fc02cc8:	24844b90 	addiu	a0,a0,19344
4fc02ccc:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc02cd0:	24a54b64 	addiu	a1,a1,19300
4fc02cd4:	8fbf0010 	lw	ra,16(sp)
4fc02cd8:	00001021 	move	v0,zero
4fc02cdc:	03e00008 	jr	ra
4fc02ce0:	27bd0018 	addiu	sp,sp,24
4fc02ce4:	00000000 	nop

4fc02ce8 <stream_input_seek>:
4fc02ce8:	27bdffe0 	addiu	sp,sp,-32
4fc02cec:	3c054fc0 	lui	a1,0x4fc0
4fc02cf0:	00805021 	move	t2,a0
4fc02cf4:	3c044fc0 	lui	a0,0x4fc0
4fc02cf8:	afbf0018 	sw	ra,24(sp)
4fc02cfc:	24a54b64 	addiu	a1,a1,19300
4fc02d00:	24844ba4 	addiu	a0,a0,19364
4fc02d04:	00c04021 	move	t0,a2
4fc02d08:	00e04821 	move	t1,a3
4fc02d0c:	11400030 	beqz	t2,0x4fc02dd0
4fc02d10:	8fa30030 	lw	v1,48(sp)
4fc02d14:	24020001 	li	v0,1
4fc02d18:	10620013 	beq	v1,v0,0x4fc02d68
4fc02d1c:	24060003 	li	a2,3
4fc02d20:	1066001b 	beq	v1,a2,0x4fc02d90
4fc02d24:	3c0c4fc0 	lui	t4,0x4fc0
4fc02d28:	3c0b4fc0 	lui	t3,0x4fc0
4fc02d2c:	24070002 	li	a3,2
4fc02d30:	25844bb8 	addiu	a0,t4,19384
4fc02d34:	25654b64 	addiu	a1,t3,19300
4fc02d38:	1467001f 	bne	v1,a3,0x4fc02db8
4fc02d3c:	00603021 	move	a2,v1
4fc02d40:	8d4d0010 	lw	t5,16(t2)
4fc02d44:	afa30030 	sw	v1,48(sp)
4fc02d48:	8fbf0018 	lw	ra,24(sp)
4fc02d4c:	8db90008 	lw	t9,8(t5)
4fc02d50:	01003021 	move	a2,t0
4fc02d54:	01203821 	move	a3,t1
4fc02d58:	01a02021 	move	a0,t5
4fc02d5c:	03200008 	jr	t9
4fc02d60:	27bd0020 	addiu	sp,sp,32
4fc02d64:	00000000 	nop
4fc02d68:	8d4d0010 	lw	t5,16(t2)
4fc02d6c:	00001821 	move	v1,zero
4fc02d70:	afa30030 	sw	v1,48(sp)
4fc02d74:	8db90008 	lw	t9,8(t5)
4fc02d78:	8fbf0018 	lw	ra,24(sp)
4fc02d7c:	01003021 	move	a2,t0
4fc02d80:	01203821 	move	a3,t1
4fc02d84:	01a02021 	move	a0,t5
4fc02d88:	03200008 	jr	t9
4fc02d8c:	27bd0020 	addiu	sp,sp,32
4fc02d90:	8d4d0010 	lw	t5,16(t2)
4fc02d94:	24030001 	li	v1,1
4fc02d98:	afa30030 	sw	v1,48(sp)
4fc02d9c:	8db90008 	lw	t9,8(t5)
4fc02da0:	8fbf0018 	lw	ra,24(sp)
4fc02da4:	01003021 	move	a2,t0
4fc02da8:	01203821 	move	a3,t1
4fc02dac:	01a02021 	move	a0,t5
4fc02db0:	03200008 	jr	t9
4fc02db4:	27bd0020 	addiu	sp,sp,32
4fc02db8:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc02dbc:	00000000 	nop
4fc02dc0:	8fbf0018 	lw	ra,24(sp)
4fc02dc4:	2402ffff 	li	v0,-1
4fc02dc8:	03e00008 	jr	ra
4fc02dcc:	27bd0020 	addiu	sp,sp,32
4fc02dd0:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc02dd4:	00000000 	nop
4fc02dd8:	8fbf0018 	lw	ra,24(sp)
4fc02ddc:	2402ffff 	li	v0,-1
4fc02de0:	03e00008 	jr	ra
4fc02de4:	27bd0020 	addiu	sp,sp,32

4fc02de8 <stream_input_tell>:
4fc02de8:	50800005 	beqzl	a0,0x4fc02e00
4fc02dec:	00001021 	move	v0,zero
4fc02df0:	8c820010 	lw	v0,16(a0)
4fc02df4:	8c59000c 	lw	t9,12(v0)
4fc02df8:	03200008 	jr	t9
4fc02dfc:	00402021 	move	a0,v0
4fc02e00:	03e00008 	jr	ra
4fc02e04:	00001821 	move	v1,zero

4fc02e08 <stream_input_close>:
4fc02e08:	27bdffe8 	addiu	sp,sp,-24
4fc02e0c:	afbf0010 	sw	ra,16(sp)
4fc02e10:	0ff0097a 	jal	0x4fc025e8 <storage_io_close_file>
4fc02e14:	8c840010 	lw	a0,16(a0)
4fc02e18:	8fbf0010 	lw	ra,16(sp)
4fc02e1c:	00001021 	move	v0,zero
4fc02e20:	03e00008 	jr	ra
4fc02e24:	27bd0018 	addiu	sp,sp,24

4fc02e28 <stream_input_dispose>:
4fc02e28:	27bdffe8 	addiu	sp,sp,-24
4fc02e2c:	afbf0014 	sw	ra,20(sp)
4fc02e30:	afb00010 	sw	s0,16(sp)
4fc02e34:	00808021 	move	s0,a0
4fc02e38:	0ff00a6c 	jal	0x4fc029b0 <storage_io_dispose>
4fc02e3c:	8c840010 	lw	a0,16(a0)
4fc02e40:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc02e44:	02002021 	move	a0,s0
4fc02e48:	8fbf0014 	lw	ra,20(sp)
4fc02e4c:	8fb00010 	lw	s0,16(sp)
4fc02e50:	00001021 	move	v0,zero
4fc02e54:	03e00008 	jr	ra
4fc02e58:	27bd0018 	addiu	sp,sp,24
4fc02e5c:	00000000 	nop

4fc02e60 <stream_input_create>:
4fc02e60:	27bdffe0 	addiu	sp,sp,-32
4fc02e64:	afb10014 	sw	s1,20(sp)
4fc02e68:	00808821 	move	s1,a0
4fc02e6c:	24040028 	li	a0,40
4fc02e70:	afb20018 	sw	s2,24(sp)
4fc02e74:	afb00010 	sw	s0,16(sp)
4fc02e78:	afbf001c 	sw	ra,28(sp)
4fc02e7c:	0ff00c76 	jal	0x4fc031d8
4fc02e80:	00a09021 	move	s2,a1
4fc02e84:	00408021 	move	s0,v0
4fc02e88:	24060028 	li	a2,40
4fc02e8c:	00402021 	move	a0,v0
4fc02e90:	10400020 	beqz	v0,0x4fc02f14
4fc02e94:	00002821 	move	a1,zero
4fc02e98:	0ff00c64 	jal	0x4fc03190 <syscall_0016000e>
4fc02e9c:	00000000 	nop
4fc02ea0:	3a220001 	xori	v0,s1,0x1
4fc02ea4:	0002182b 	sltu	v1,zero,v0
4fc02ea8:	02402821 	move	a1,s2
4fc02eac:	00002021 	move	a0,zero
4fc02eb0:	0ff00932 	jal	0x4fc024c8 <storage_io_create>
4fc02eb4:	ae030024 	sw	v1,36(s0)
4fc02eb8:	ae020010 	sw	v0,16(s0)
4fc02ebc:	02002821 	move	a1,s0
4fc02ec0:	1040001b 	beqz	v0,0x4fc02f30
4fc02ec4:	02002021 	move	a0,s0
4fc02ec8:	3c0d4fc0 	lui	t5,0x4fc0
4fc02ecc:	3c0b4fc0 	lui	t3,0x4fc0
4fc02ed0:	3c094fc0 	lui	t1,0x4fc0
4fc02ed4:	3c074fc0 	lui	a3,0x4fc0
4fc02ed8:	25ac2be0 	addiu	t4,t5,11232
4fc02edc:	256a2c80 	addiu	t2,t3,11392
4fc02ee0:	25282ce8 	addiu	t0,t1,11496
4fc02ee4:	24e62de8 	addiu	a2,a3,11752
4fc02ee8:	ae0c0000 	sw	t4,0(s0)
4fc02eec:	ae0a0004 	sw	t2,4(s0)
4fc02ef0:	ae080008 	sw	t0,8(s0)
4fc02ef4:	ae06000c 	sw	a2,12(s0)
4fc02ef8:	8fbf001c 	lw	ra,28(sp)
4fc02efc:	8fb20018 	lw	s2,24(sp)
4fc02f00:	8fb10014 	lw	s1,20(sp)
4fc02f04:	8fb00010 	lw	s0,16(sp)
4fc02f08:	00a01021 	move	v0,a1
4fc02f0c:	03e00008 	jr	ra
4fc02f10:	27bd0020 	addiu	sp,sp,32
4fc02f14:	3c044fc0 	lui	a0,0x4fc0
4fc02f18:	3c054fc0 	lui	a1,0x4fc0
4fc02f1c:	24a54b64 	addiu	a1,a1,19300
4fc02f20:	0ff00c6a 	jal	0x4fc031a8 <syscall_00160011>
4fc02f24:	24844bd0 	addiu	a0,a0,19408
4fc02f28:	1000fff3 	b	0x4fc02ef8
4fc02f2c:	00002821 	move	a1,zero
4fc02f30:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc02f34:	00000000 	nop
4fc02f38:	1000ffef 	b	0x4fc02ef8
4fc02f3c:	00002821 	move	a1,zero
4fc02f40:	24020001 	li	v0,1
4fc02f44:	ac820020 	sw	v0,32(a0)
4fc02f48:	03e00008 	jr	ra
4fc02f4c:	00001021 	move	v0,zero
4fc02f50:	00001021 	move	v0,zero
4fc02f54:	03e00008 	jr	ra
4fc02f58:	ac800020 	sw	zero,32(a0)
4fc02f5c:	00000000 	nop
4fc02f60:	03e00008 	jr	ra
4fc02f64:	8c820010 	lw	v0,16(a0)

4fc02f68 <mem_buf_get>:
4fc02f68:	8c830010 	lw	v1,16(a0)
4fc02f6c:	00001021 	move	v0,zero
4fc02f70:	03e00008 	jr	ra
4fc02f74:	aca30000 	sw	v1,0(a1)

4fc02f78 <mem_buf_set_len>:
4fc02f78:	03e00008 	jr	ra
4fc02f7c:	ac850018 	sw	a1,24(a0)

4fc02f80 <mem_buf_get_len>:
4fc02f80:	8c820010 	lw	v0,16(a0)
4fc02f84:	aca20000 	sw	v0,0(a1)
4fc02f88:	03e00008 	jr	ra
4fc02f8c:	8c820018 	lw	v0,24(a0)

4fc02f90 <mem_buf_nop>:
4fc02f90:	03e00008 	jr	ra
4fc02f94:	00000000 	nop

4fc02f98 <mem_buf_create>:
4fc02f98:	27bdffe0 	addiu	sp,sp,-32
4fc02f9c:	afb00010 	sw	s0,16(sp)
4fc02fa0:	00808021 	move	s0,a0
4fc02fa4:	afb10014 	sw	s1,20(sp)
4fc02fa8:	afbf0018 	sw	ra,24(sp)
4fc02fac:	0ff00c76 	jal	0x4fc031d8
4fc02fb0:	2404001c 	li	a0,28
4fc02fb4:	00408821 	move	s1,v0
4fc02fb8:	1040001b 	beqz	v0,0x4fc03028
4fc02fbc:	02002021 	move	a0,s0
4fc02fc0:	0ff00c76 	jal	0x4fc031d8
4fc02fc4:	00000000 	nop
4fc02fc8:	ae220010 	sw	v0,16(s1)
4fc02fcc:	02202821 	move	a1,s1
4fc02fd0:	10400013 	beqz	v0,0x4fc03020
4fc02fd4:	02202021 	move	a0,s1
4fc02fd8:	3c024fc0 	lui	v0,0x4fc0
4fc02fdc:	3c0a4fc0 	lui	t2,0x4fc0
4fc02fe0:	3c084fc0 	lui	t0,0x4fc0
4fc02fe4:	3c064fc0 	lui	a2,0x4fc0
4fc02fe8:	24432f90 	addiu	v1,v0,12176
4fc02fec:	25492f68 	addiu	t1,t2,12136
4fc02ff0:	25072f78 	addiu	a3,t0,12152
4fc02ff4:	24c42f80 	addiu	a0,a2,12160
4fc02ff8:	ae290000 	sw	t1,0(s1)
4fc02ffc:	ae270004 	sw	a3,4(s1)
4fc03000:	ae240008 	sw	a0,8(s1)
4fc03004:	ae23000c 	sw	v1,12(s1)
4fc03008:	8fbf0018 	lw	ra,24(sp)
4fc0300c:	8fb10014 	lw	s1,20(sp)
4fc03010:	8fb00010 	lw	s0,16(sp)
4fc03014:	00a01021 	move	v0,a1
4fc03018:	03e00008 	jr	ra
4fc0301c:	27bd0020 	addiu	sp,sp,32
4fc03020:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc03024:	00000000 	nop
4fc03028:	00002821 	move	a1,zero
4fc0302c:	8fbf0018 	lw	ra,24(sp)
4fc03030:	8fb10014 	lw	s1,20(sp)
4fc03034:	8fb00010 	lw	s0,16(sp)
4fc03038:	00a01021 	move	v0,a1
4fc0303c:	03e00008 	jr	ra
4fc03040:	27bd0020 	addiu	sp,sp,32
4fc03044:	00000000 	nop

4fc03048 <mem_buf_reserve>:
4fc03048:	27bdffe8 	addiu	sp,sp,-24
4fc0304c:	afb00010 	sw	s0,16(sp)
4fc03050:	afbf0014 	sw	ra,20(sp)
4fc03054:	00808021 	move	s0,a0
4fc03058:	8c840010 	lw	a0,16(a0)
4fc0305c:	50800006 	beqzl	a0,0x4fc03078
4fc03060:	8e040010 	lw	a0,16(s0)
4fc03064:	8e030014 	lw	v1,20(s0)
4fc03068:	0065102a 	slt	v0,v1,a1
4fc0306c:	14400012 	bnez	v0,0x4fc030b8
4fc03070:	00000000 	nop
4fc03074:	8e040010 	lw	a0,16(s0)
4fc03078:	10800007 	beqz	a0,0x4fc03098
4fc0307c:	00000000 	nop
4fc03080:	00001821 	move	v1,zero
4fc03084:	8fbf0014 	lw	ra,20(sp)
4fc03088:	8fb00010 	lw	s0,16(sp)
4fc0308c:	00601021 	move	v0,v1
4fc03090:	03e00008 	jr	ra
4fc03094:	27bd0018 	addiu	sp,sp,24
4fc03098:	0ff00c76 	jal	0x4fc031d8
4fc0309c:	8e040014 	lw	a0,20(s0)
4fc030a0:	ae020010 	sw	v0,16(s0)
4fc030a4:	1440fff6 	bnez	v0,0x4fc03080
4fc030a8:	2403ffff 	li	v1,-1
4fc030ac:	1000fff6 	b	0x4fc03088
4fc030b0:	8fbf0014 	lw	ra,20(sp)
4fc030b4:	00000000 	nop
4fc030b8:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc030bc:	ae050014 	sw	a1,20(s0)
4fc030c0:	ae000010 	sw	zero,16(s0)
4fc030c4:	8e040010 	lw	a0,16(s0)
4fc030c8:	1480ffee 	bnez	a0,0x4fc03084
4fc030cc:	00001821 	move	v1,zero
4fc030d0:	1000fff1 	b	0x4fc03098
4fc030d4:	00000000 	nop

4fc030d8 <mem_buf_dispose>:
4fc030d8:	27bdffe0 	addiu	sp,sp,-32
4fc030dc:	afb10014 	sw	s1,20(sp)
4fc030e0:	afbf0018 	sw	ra,24(sp)
4fc030e4:	afb00010 	sw	s0,16(sp)
4fc030e8:	10800006 	beqz	a0,0x4fc03104
4fc030ec:	00808821 	move	s1,a0
4fc030f0:	8c820010 	lw	v0,16(a0)
4fc030f4:	14400008 	bnez	v0,0x4fc03118
4fc030f8:	00402021 	move	a0,v0
4fc030fc:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc03100:	02202021 	move	a0,s1
4fc03104:	8fbf0018 	lw	ra,24(sp)
4fc03108:	8fb10014 	lw	s1,20(sp)
4fc0310c:	8fb00010 	lw	s0,16(sp)
4fc03110:	03e00008 	jr	ra
4fc03114:	27bd0020 	addiu	sp,sp,32
4fc03118:	0ff00c6d 	jal	0x4fc031b4 <syscall_00160001>
4fc0311c:	00000000 	nop
4fc03120:	1000fff6 	b	0x4fc030fc
4fc03124:	ae200010 	sw	zero,16(s1)
4fc03128:	3c030015 	lui	v1,0x15
4fc0312c:	0000000c 	syscall	# syscall 0x00150000 mmm_ai_open
4fc03130:	3c030015 	lui	v1,0x15
4fc03134:	34630001 	ori	v1,v1,0x1
4fc03138:	0000000c 	syscall	# syscall 0x00150001 mmm_ai_cmd
4fc0313c:	3c030015 	lui	v1,0x15
4fc03140:	34630002 	ori	v1,v1,0x2
4fc03144:	0000000c 	syscall	# syscall 0x00150002
4fc03148:	3c030015 	lui	v1,0x15
4fc0314c:	34630003 	ori	v1,v1,0x3
4fc03150:	0000000c 	syscall	# syscall 0x00150003 mmm_ai_close
4fc03154:	3c030015 	lui	v1,0x15
4fc03158:	34630004 	ori	v1,v1,0x4
4fc0315c:	0000000c 	syscall	# syscall 0x00150004 mmm_ao_open
4fc03160:	3c030015 	lui	v1,0x15
4fc03164:	34630005 	ori	v1,v1,0x5
4fc03168:	0000000c 	syscall	# syscall 0x00150005 mmm_ao_cmd
4fc0316c:	3c030015 	lui	v1,0x15
4fc03170:	34630006 	ori	v1,v1,0x6
4fc03174:	0000000c 	syscall	# syscall 0x00150006 mmm_ao_data
4fc03178:	3c030015 	lui	v1,0x15
4fc0317c:	34630007 	ori	v1,v1,0x7
4fc03180:	0000000c 	syscall	# syscall 0x00150007 mmm_ao_close
4fc03184:	3c030016 	lui	v1,0x16
4fc03188:	3463000d 	ori	v1,v1,0xd
4fc0318c:	0000000c 	syscall	# syscall 0x0016000d
4fc03190:	3c030016 	lui	v1,0x16
4fc03194:	3463000e 	ori	v1,v1,0xe
4fc03198:	0000000c 	syscall	# syscall 0x0016000e
4fc0319c:	3c030016 	lui	v1,0x16
4fc031a0:	34630010 	ori	v1,v1,0x10
4fc031a4:	0000000c 	syscall	# syscall 0x00160010
4fc031a8:	3c030016 	lui	v1,0x16
4fc031ac:	34630011 	ori	v1,v1,0x11
4fc031b0:	0000000c 	syscall	# syscall 0x00160011
4fc031b4:	3c030016 	lui	v1,0x16
4fc031b8:	34630001 	ori	v1,v1,0x1
4fc031bc:	0000000c 	syscall	# syscall 0x00160001
4fc031c0:	3c030016 	lui	v1,0x16
4fc031c4:	34630002 	ori	v1,v1,0x2
4fc031c8:	0000000c 	syscall	# syscall 0x00160002
4fc031cc:	3c030016 	lui	v1,0x16
4fc031d0:	34630003 	ori	v1,v1,0x3
4fc031d4:	0000000c 	syscall	# syscall 0x00160003
4fc031d8:	3c030016 	lui	v1,0x16
4fc031dc:	0000000c 	syscall	# syscall 0x00160000
4fc031e0:	3c030016 	lui	v1,0x16
4fc031e4:	34630009 	ori	v1,v1,0x9
4fc031e8:	0000000c 	syscall	# syscall 0x00160009
4fc031ec:	3c030016 	lui	v1,0x16
4fc031f0:	3463000a 	ori	v1,v1,0xa
4fc031f4:	0000000c 	syscall	# syscall 0x0016000a

4fc031f8 <strcat>:
4fc031f8:	2c870001 	sltiu	a3,a0,1
4fc031fc:	2ca30001 	sltiu	v1,a1,1
4fc03200:	00e31025 	or	v0,a3,v1
4fc03204:	1440000d 	bnez	v0,0x4fc0323c
4fc03208:	00803021 	move	a2,a0
4fc0320c:	10000002 	b	0x4fc03218
4fc03210:	80820000 	lb	v0,0(a0)
4fc03214:	80820000 	lb	v0,0(a0)
4fc03218:	5440fffe 	bnezl	v0,0x4fc03214
4fc0321c:	24840001 	addiu	a0,a0,1
4fc03220:	10000004 	b	0x4fc03234
4fc03224:	90a20000 	lbu	v0,0(a1)
4fc03228:	24a50001 	addiu	a1,a1,1
4fc0322c:	90a20000 	lbu	v0,0(a1)
4fc03230:	24840001 	addiu	a0,a0,1
4fc03234:	1440fffc 	bnez	v0,0x4fc03228
4fc03238:	a0820000 	sb	v0,0(a0)
4fc0323c:	03e00008 	jr	ra
4fc03240:	00c01021 	move	v0,a2

4fc03244 <strcmp>:
4fc03244:	90820000 	lbu	v0,0(a0)
4fc03248:	90a30000 	lbu	v1,0(a1)
4fc0324c:	24840001 	addiu	a0,a0,1
4fc03250:	10400005 	beqz	v0,0x4fc03268
4fc03254:	24a50001 	addiu	a1,a1,1
4fc03258:	5043fffb 	beql	v0,v1,0x4fc03248
4fc0325c:	90820000 	lbu	v0,0(a0)
4fc03260:	03e00008 	jr	ra
4fc03264:	00431023 	subu	v0,v0,v1
4fc03268:	03e00008 	jr	ra
4fc0326c:	00031023 	negu	v0,v1

4fc03270 <strcpy>:
4fc03270:	90a20000 	lbu	v0,0(a1)
4fc03274:	00801821 	move	v1,a0
4fc03278:	10000004 	b	0x4fc0328c
4fc0327c:	a0820000 	sb	v0,0(a0)
4fc03280:	90a20000 	lbu	v0,0(a1)
4fc03284:	24840001 	addiu	a0,a0,1
4fc03288:	a0820000 	sb	v0,0(a0)
4fc0328c:	5440fffc 	bnezl	v0,0x4fc03280
4fc03290:	24a50001 	addiu	a1,a1,1
4fc03294:	03e00008 	jr	ra
4fc03298:	00601021 	move	v0,v1
4fc0329c:	00000000 	nop

4fc032a0 <memset>:
4fc032a0:	10a00004 	beqz	a1,0x4fc032b4
4fc032a4:	00801021 	move	v0,a0
4fc032a8:	30a500ff 	andi	a1,a1,0xff
4fc032ac:	7ca57a04 	ins	a1,a1,0x8,0x8
4fc032b0:	7ca5fc04 	ins	a1,a1,0x10,0x10
4fc032b4:	2cc80004 	sltiu	t0,a2,4
4fc032b8:	15000039 	bnez	t0,0x4fc033a0
4fc032bc:	30880003 	andi	t0,a0,0x3
4fc032c0:	11000004 	beqz	t0,0x4fc032d4
4fc032c4:	2508fffc 	addiu	t0,t0,-4
4fc032c8:	b8850000 	swr	a1,0(a0)
4fc032cc:	00882023 	subu	a0,a0,t0
4fc032d0:	00c83021 	addu	a2,a2,t0
4fc032d4:	34c9003f 	ori	t1,a2,0x3f
4fc032d8:	3929003f 	xori	t1,t1,0x3f
4fc032dc:	11200015 	beqz	t1,0x4fc03334
4fc032e0:	30c8003c 	andi	t0,a2,0x3c
4fc032e4:	01244821 	addu	t1,t1,a0
4fc032e8:	24840040 	addiu	a0,a0,64
4fc032ec:	ac85ffc0 	sw	a1,-64(a0)
4fc032f0:	ac85ffc4 	sw	a1,-60(a0)
4fc032f4:	ac85ffc8 	sw	a1,-56(a0)
4fc032f8:	ac85ffcc 	sw	a1,-52(a0)
4fc032fc:	ac85ffd0 	sw	a1,-48(a0)
4fc03300:	ac85ffd4 	sw	a1,-44(a0)
4fc03304:	ac85ffd8 	sw	a1,-40(a0)
4fc03308:	ac85ffdc 	sw	a1,-36(a0)
4fc0330c:	ac85ffe0 	sw	a1,-32(a0)
4fc03310:	ac85ffe4 	sw	a1,-28(a0)
4fc03314:	ac85ffe8 	sw	a1,-24(a0)
4fc03318:	ac85ffec 	sw	a1,-20(a0)
4fc0331c:	ac85fff0 	sw	a1,-16(a0)
4fc03320:	ac85fff4 	sw	a1,-12(a0)
4fc03324:	ac85fff8 	sw	a1,-8(a0)
4fc03328:	ac85fffc 	sw	a1,-4(a0)
4fc0332c:	1524ffee 	bne	t1,a0,0x4fc032e8
4fc03330:	00000000 	nop
4fc03334:	3c094fc0 	lui	t1,0x4fc0
4fc03338:	25293388 	addiu	t1,t1,13192
4fc0333c:	01284823 	subu	t1,t1,t0
4fc03340:	01200008 	jr	t1
4fc03344:	00882021 	addu	a0,a0,t0
4fc03348:	ac85ffc0 	sw	a1,-64(a0)
4fc0334c:	ac85ffc4 	sw	a1,-60(a0)
4fc03350:	ac85ffc8 	sw	a1,-56(a0)
4fc03354:	ac85ffcc 	sw	a1,-52(a0)
4fc03358:	ac85ffd0 	sw	a1,-48(a0)
4fc0335c:	ac85ffd4 	sw	a1,-44(a0)
4fc03360:	ac85ffd8 	sw	a1,-40(a0)
4fc03364:	ac85ffdc 	sw	a1,-36(a0)
4fc03368:	ac85ffe0 	sw	a1,-32(a0)
4fc0336c:	ac85ffe4 	sw	a1,-28(a0)
4fc03370:	ac85ffe8 	sw	a1,-24(a0)
4fc03374:	ac85ffec 	sw	a1,-20(a0)
4fc03378:	ac85fff0 	sw	a1,-16(a0)
4fc0337c:	ac85fff4 	sw	a1,-12(a0)
4fc03380:	ac85fff8 	sw	a1,-8(a0)
4fc03384:	ac85fffc 	sw	a1,-4(a0)
4fc03388:	30c60003 	andi	a2,a2,0x3
4fc0338c:	10c00002 	beqz	a2,0x4fc03398
4fc03390:	00862021 	addu	a0,a0,a2
4fc03394:	a885ffff 	swl	a1,-1(a0)
4fc03398:	03e00008 	jr	ra
4fc0339c:	00003021 	move	a2,zero
4fc033a0:	10c00004 	beqz	a2,0x4fc033b4
4fc033a4:	00864821 	addu	t1,a0,a2
4fc033a8:	24840001 	addiu	a0,a0,1
4fc033ac:	1524fffe 	bne	t1,a0,0x4fc033a8
4fc033b0:	a085ffff 	sb	a1,-1(a0)
4fc033b4:	03e00008 	jr	ra
4fc033b8:	00003021 	move	a2,zero
4fc033bc:	00000000 	nop

4fc033c0 <__divdi3>:
4fc033c0:	04a000dd 	bltz	a1,0x4fc03738
4fc033c4:	0000c821 	move	t9,zero
4fc033c8:	04e000d5 	bltz	a3,0x4fc03720
4fc033cc:	00000000 	nop
4fc033d0:	00e04021 	move	t0,a3
4fc033d4:	00a04821 	move	t1,a1
4fc033d8:	00c05021 	move	t2,a2
4fc033dc:	14e00062 	bnez	a3,0x4fc03568
4fc033e0:	00807021 	move	t6,a0
4fc033e4:	00a6102b 	sltu	v0,a1,a2
4fc033e8:	1040007d 	beqz	v0,0x4fc035e0
4fc033ec:	3402ffff 	li	v0,0xffff
4fc033f0:	0046102b 	sltu	v0,v0,a2
4fc033f4:	10400148 	beqz	v0,0x4fc03918
4fc033f8:	00c01821 	move	v1,a2
4fc033fc:	3c0200ff 	lui	v0,0xff
4fc03400:	3442ffff 	ori	v0,v0,0xffff
4fc03404:	0046102b 	sltu	v0,v0,a2
4fc03408:	10400002 	beqz	v0,0x4fc03414
4fc0340c:	24060010 	li	a2,16
4fc03410:	24060018 	li	a2,24
4fc03414:	00c31006 	srlv	v0,v1,a2
4fc03418:	3c034fc0 	lui	v1,0x4fc0
4fc0341c:	246344e0 	addiu	v1,v1,17632
4fc03420:	00431021 	addu	v0,v0,v1
4fc03424:	90440000 	lbu	a0,0(v0)
4fc03428:	24020020 	li	v0,32
4fc0342c:	00862021 	addu	a0,a0,a2
4fc03430:	00443023 	subu	a2,v0,a0
4fc03434:	10c00008 	beqz	a2,0x4fc03458
4fc03438:	000a4402 	srl	t0,t2,0x10
4fc0343c:	00461023 	subu	v0,v0,a2
4fc03440:	004e1006 	srlv	v0,t6,v0
4fc03444:	00c91804 	sllv	v1,t1,a2
4fc03448:	00624825 	or	t1,v1,v0
4fc0344c:	00ce7004 	sllv	t6,t6,a2
4fc03450:	00ca5004 	sllv	t2,t2,a2
4fc03454:	000a4402 	srl	t0,t2,0x10
4fc03458:	0128001b 	divu	zero,t1,t0
4fc0345c:	15000002 	bnez	t0,0x4fc03468
4fc03460:	00000000 	nop
4fc03464:	0007000d 	break	0x7
4fc03468:	314cffff 	andi	t4,t2,0xffff
4fc0346c:	000e2402 	srl	a0,t6,0x10
4fc03470:	00002812 	mflo	a1
4fc03474:	00003010 	mfhi	a2
4fc03478:	00061400 	sll	v0,a2,0x10
4fc0347c:	00443025 	or	a2,v0,a0
4fc03480:	00ac0018 	mult	a1,t4
4fc03484:	00005812 	mflo	t3
4fc03488:	00cb182b 	sltu	v1,a2,t3
4fc0348c:	00000000 	nop
4fc03490:	0128001b 	divu	zero,t1,t0
4fc03494:	15000002 	bnez	t0,0x4fc034a0
4fc03498:	00000000 	nop
4fc0349c:	0007000d 	break	0x7
4fc034a0:	10600008 	beqz	v1,0x4fc034c4
4fc034a4:	00000000 	nop
4fc034a8:	00ca3021 	addu	a2,a2,t2
4fc034ac:	00ca102b 	sltu	v0,a2,t2
4fc034b0:	14400004 	bnez	v0,0x4fc034c4
4fc034b4:	24a5ffff 	addiu	a1,a1,-1
4fc034b8:	00cb102b 	sltu	v0,a2,t3
4fc034bc:	14400161 	bnez	v0,0x4fc03a44
4fc034c0:	00000000 	nop
4fc034c4:	00cb3023 	subu	a2,a2,t3
4fc034c8:	00c8001b 	divu	zero,a2,t0
4fc034cc:	15000002 	bnez	t0,0x4fc034d8
4fc034d0:	00000000 	nop
4fc034d4:	0007000d 	break	0x7
4fc034d8:	31c4ffff 	andi	a0,t6,0xffff
4fc034dc:	00004812 	mflo	t1
4fc034e0:	00003810 	mfhi	a3
4fc034e4:	00071400 	sll	v0,a3,0x10
4fc034e8:	00443825 	or	a3,v0,a0
4fc034ec:	012c0018 	mult	t1,t4
4fc034f0:	00005812 	mflo	t3
4fc034f4:	00eb182b 	sltu	v1,a3,t3
4fc034f8:	00000000 	nop
4fc034fc:	00c8001b 	divu	zero,a2,t0
4fc03500:	15000002 	bnez	t0,0x4fc0350c
4fc03504:	00000000 	nop
4fc03508:	0007000d 	break	0x7
4fc0350c:	1060000a 	beqz	v1,0x4fc03538
4fc03510:	00051400 	sll	v0,a1,0x10
4fc03514:	00ea3821 	addu	a3,a3,t2
4fc03518:	00ea102b 	sltu	v0,a3,t2
4fc0351c:	14400005 	bnez	v0,0x4fc03534
4fc03520:	2529ffff 	addiu	t1,t1,-1
4fc03524:	00eb102b 	sltu	v0,a3,t3
4fc03528:	10400003 	beqz	v0,0x4fc03538
4fc0352c:	00051400 	sll	v0,a1,0x10
4fc03530:	2529ffff 	addiu	t1,t1,-1
4fc03534:	00051400 	sll	v0,a1,0x10
4fc03538:	00492825 	or	a1,v0,t1
4fc0353c:	00006821 	move	t5,zero
4fc03540:	00a02021 	move	a0,a1
4fc03544:	13200005 	beqz	t9,0x4fc0355c
4fc03548:	01a02821 	move	a1,t5
4fc0354c:	00042023 	negu	a0,a0
4fc03550:	00052823 	negu	a1,a1
4fc03554:	0004102b 	sltu	v0,zero,a0
4fc03558:	00a22823 	subu	a1,a1,v0
4fc0355c:	00801021 	move	v0,a0
4fc03560:	03e00008 	jr	ra
4fc03564:	00a01821 	move	v1,a1
4fc03568:	00a7102b 	sltu	v0,a1,a3
4fc0356c:	1440fff3 	bnez	v0,0x4fc0353c
4fc03570:	00002821 	move	a1,zero
4fc03574:	3402ffff 	li	v0,0xffff
4fc03578:	0047102b 	sltu	v0,v0,a3
4fc0357c:	10400084 	beqz	v0,0x4fc03790
4fc03580:	2ce20100 	sltiu	v0,a3,256
4fc03584:	3c0200ff 	lui	v0,0xff
4fc03588:	3442ffff 	ori	v0,v0,0xffff
4fc0358c:	0047102b 	sltu	v0,v0,a3
4fc03590:	10400002 	beqz	v0,0x4fc0359c
4fc03594:	24050010 	li	a1,16
4fc03598:	24050018 	li	a1,24
4fc0359c:	3c034fc0 	lui	v1,0x4fc0
4fc035a0:	00a81006 	srlv	v0,t0,a1
4fc035a4:	246344e0 	addiu	v1,v1,17632
4fc035a8:	00431021 	addu	v0,v0,v1
4fc035ac:	90440000 	lbu	a0,0(v0)
4fc035b0:	24020020 	li	v0,32
4fc035b4:	00852021 	addu	a0,a0,a1
4fc035b8:	00443023 	subu	a2,v0,a0
4fc035bc:	14c00080 	bnez	a2,0x4fc037c0
4fc035c0:	00462023 	subu	a0,v0,a2
4fc035c4:	0109102b 	sltu	v0,t0,t1
4fc035c8:	14400003 	bnez	v0,0x4fc035d8
4fc035cc:	01ca102b 	sltu	v0,t6,t2
4fc035d0:	1440ffda 	bnez	v0,0x4fc0353c
4fc035d4:	00002821 	move	a1,zero
4fc035d8:	0bf00d4f 	j	0x4fc0353c
4fc035dc:	24050001 	li	a1,1
4fc035e0:	10c0005b 	beqz	a2,0x4fc03750
4fc035e4:	24020001 	li	v0,1
4fc035e8:	3402ffff 	li	v0,0xffff
4fc035ec:	004a102b 	sltu	v0,v0,t2
4fc035f0:	14400061 	bnez	v0,0x4fc03778
4fc035f4:	3c0200ff 	lui	v0,0xff
4fc035f8:	2d420100 	sltiu	v0,t2,256
4fc035fc:	2c450001 	sltiu	a1,v0,1
4fc03600:	000528c0 	sll	a1,a1,0x3
4fc03604:	3c034fc0 	lui	v1,0x4fc0
4fc03608:	00aa1006 	srlv	v0,t2,a1
4fc0360c:	246344e0 	addiu	v1,v1,17632
4fc03610:	00431021 	addu	v0,v0,v1
4fc03614:	90440000 	lbu	a0,0(v0)
4fc03618:	24020020 	li	v0,32
4fc0361c:	00852021 	addu	a0,a0,a1
4fc03620:	00443023 	subu	a2,v0,a0
4fc03624:	14c000c0 	bnez	a2,0x4fc03928
4fc03628:	00462023 	subu	a0,v0,a2
4fc0362c:	012a4823 	subu	t1,t1,t2
4fc03630:	240d0001 	li	t5,1
4fc03634:	000a4402 	srl	t0,t2,0x10
4fc03638:	314fffff 	andi	t7,t2,0xffff
4fc0363c:	0128001b 	divu	zero,t1,t0
4fc03640:	15000002 	bnez	t0,0x4fc0364c
4fc03644:	00000000 	nop
4fc03648:	0007000d 	break	0x7
4fc0364c:	000e2402 	srl	a0,t6,0x10
4fc03650:	00006012 	mflo	t4
4fc03654:	00003010 	mfhi	a2
4fc03658:	00061400 	sll	v0,a2,0x10
4fc0365c:	00443025 	or	a2,v0,a0
4fc03660:	018f0018 	mult	t4,t7
4fc03664:	00005812 	mflo	t3
4fc03668:	00cb182b 	sltu	v1,a2,t3
4fc0366c:	00000000 	nop
4fc03670:	0128001b 	divu	zero,t1,t0
4fc03674:	15000002 	bnez	t0,0x4fc03680
4fc03678:	00000000 	nop
4fc0367c:	0007000d 	break	0x7
4fc03680:	10600008 	beqz	v1,0x4fc036a4
4fc03684:	00000000 	nop
4fc03688:	00ca3021 	addu	a2,a2,t2
4fc0368c:	00ca102b 	sltu	v0,a2,t2
4fc03690:	14400004 	bnez	v0,0x4fc036a4
4fc03694:	258cffff 	addiu	t4,t4,-1
4fc03698:	00cb102b 	sltu	v0,a2,t3
4fc0369c:	144000ec 	bnez	v0,0x4fc03a50
4fc036a0:	00000000 	nop
4fc036a4:	00cb3023 	subu	a2,a2,t3
4fc036a8:	00c8001b 	divu	zero,a2,t0
4fc036ac:	15000002 	bnez	t0,0x4fc036b8
4fc036b0:	00000000 	nop
4fc036b4:	0007000d 	break	0x7
4fc036b8:	31c4ffff 	andi	a0,t6,0xffff
4fc036bc:	00004812 	mflo	t1
4fc036c0:	00003810 	mfhi	a3
4fc036c4:	00071400 	sll	v0,a3,0x10
4fc036c8:	00443825 	or	a3,v0,a0
4fc036cc:	012f0018 	mult	t1,t7
4fc036d0:	00005812 	mflo	t3
4fc036d4:	00eb182b 	sltu	v1,a3,t3
4fc036d8:	00000000 	nop
4fc036dc:	00c8001b 	divu	zero,a2,t0
4fc036e0:	15000002 	bnez	t0,0x4fc036ec
4fc036e4:	00000000 	nop
4fc036e8:	0007000d 	break	0x7
4fc036ec:	1060000a 	beqz	v1,0x4fc03718
4fc036f0:	000c1400 	sll	v0,t4,0x10
4fc036f4:	00ea3821 	addu	a3,a3,t2
4fc036f8:	00ea102b 	sltu	v0,a3,t2
4fc036fc:	14400005 	bnez	v0,0x4fc03714
4fc03700:	2529ffff 	addiu	t1,t1,-1
4fc03704:	00eb102b 	sltu	v0,a3,t3
4fc03708:	10400003 	beqz	v0,0x4fc03718
4fc0370c:	000c1400 	sll	v0,t4,0x10
4fc03710:	2529ffff 	addiu	t1,t1,-1
4fc03714:	000c1400 	sll	v0,t4,0x10
4fc03718:	0bf00d50 	j	0x4fc03540
4fc0371c:	00492825 	or	a1,v0,t1
4fc03720:	00063023 	negu	a2,a2
4fc03724:	00073823 	negu	a3,a3
4fc03728:	0006102b 	sltu	v0,zero,a2
4fc0372c:	00e23823 	subu	a3,a3,v0
4fc03730:	0bf00cf4 	j	0x4fc033d0
4fc03734:	0019c827 	nor	t9,zero,t9
4fc03738:	00042023 	negu	a0,a0
4fc0373c:	00052823 	negu	a1,a1
4fc03740:	0004102b 	sltu	v0,zero,a0
4fc03744:	00a22823 	subu	a1,a1,v0
4fc03748:	0bf00cf2 	j	0x4fc033c8
4fc0374c:	2419ffff 	li	t9,-1
4fc03750:	0047001b 	divu	zero,v0,a3
4fc03754:	14e00002 	bnez	a3,0x4fc03760
4fc03758:	00000000 	nop
4fc0375c:	0007000d 	break	0x7
4fc03760:	3402ffff 	li	v0,0xffff
4fc03764:	00005012 	mflo	t2
4fc03768:	004a102b 	sltu	v0,v0,t2
4fc0376c:	1040ffa3 	beqz	v0,0x4fc035fc
4fc03770:	2d420100 	sltiu	v0,t2,256
4fc03774:	3c0200ff 	lui	v0,0xff
4fc03778:	3442ffff 	ori	v0,v0,0xffff
4fc0377c:	004a102b 	sltu	v0,v0,t2
4fc03780:	1040ffa0 	beqz	v0,0x4fc03604
4fc03784:	24050010 	li	a1,16
4fc03788:	0bf00d81 	j	0x4fc03604
4fc0378c:	24050018 	li	a1,24
4fc03790:	2c450001 	sltiu	a1,v0,1
4fc03794:	000528c0 	sll	a1,a1,0x3
4fc03798:	3c034fc0 	lui	v1,0x4fc0
4fc0379c:	00a81006 	srlv	v0,t0,a1
4fc037a0:	246344e0 	addiu	v1,v1,17632
4fc037a4:	00431021 	addu	v0,v0,v1
4fc037a8:	90440000 	lbu	a0,0(v0)
4fc037ac:	24020020 	li	v0,32
4fc037b0:	00852021 	addu	a0,a0,a1
4fc037b4:	00443023 	subu	a2,v0,a0
4fc037b8:	10c0ff82 	beqz	a2,0x4fc035c4
4fc037bc:	00462023 	subu	a0,v0,a2
4fc037c0:	008a1006 	srlv	v0,t2,a0
4fc037c4:	00c81804 	sllv	v1,t0,a2
4fc037c8:	00624025 	or	t0,v1,v0
4fc037cc:	00895806 	srlv	t3,t1,a0
4fc037d0:	00086402 	srl	t4,t0,0x10
4fc037d4:	016c001b 	divu	zero,t3,t4
4fc037d8:	15800002 	bnez	t4,0x4fc037e4
4fc037dc:	00000000 	nop
4fc037e0:	0007000d 	break	0x7
4fc037e4:	3118ffff 	andi	t8,t0,0xffff
4fc037e8:	008e1806 	srlv	v1,t6,a0
4fc037ec:	00c91004 	sllv	v0,t1,a2
4fc037f0:	00434825 	or	t1,v0,v1
4fc037f4:	00092402 	srl	a0,t1,0x10
4fc037f8:	00ce7004 	sllv	t6,t6,a2
4fc037fc:	00007812 	mflo	t7
4fc03800:	00003810 	mfhi	a3
4fc03804:	00071400 	sll	v0,a3,0x10
4fc03808:	00443825 	or	a3,v0,a0
4fc0380c:	00002812 	mflo	a1
4fc03810:	00000000 	nop
4fc03814:	00000000 	nop
4fc03818:	01f80018 	mult	t7,t8
4fc0381c:	00006812 	mflo	t5
4fc03820:	00ed182b 	sltu	v1,a3,t5
4fc03824:	00000000 	nop
4fc03828:	016c001b 	divu	zero,t3,t4
4fc0382c:	15800002 	bnez	t4,0x4fc03838
4fc03830:	00000000 	nop
4fc03834:	0007000d 	break	0x7
4fc03838:	1060000a 	beqz	v1,0x4fc03864
4fc0383c:	00ca5004 	sllv	t2,t2,a2
4fc03840:	00e83821 	addu	a3,a3,t0
4fc03844:	00e8102b 	sltu	v0,a3,t0
4fc03848:	14400006 	bnez	v0,0x4fc03864
4fc0384c:	24afffff 	addiu	t7,a1,-1
4fc03850:	00ed102b 	sltu	v0,a3,t5
4fc03854:	10400003 	beqz	v0,0x4fc03864
4fc03858:	00000000 	nop
4fc0385c:	25efffff 	addiu	t7,t7,-1
4fc03860:	00e83821 	addu	a3,a3,t0
4fc03864:	00ed3823 	subu	a3,a3,t5
4fc03868:	00ec001b 	divu	zero,a3,t4
4fc0386c:	15800002 	bnez	t4,0x4fc03878
4fc03870:	00000000 	nop
4fc03874:	0007000d 	break	0x7
4fc03878:	3124ffff 	andi	a0,t1,0xffff
4fc0387c:	00002812 	mflo	a1
4fc03880:	00003010 	mfhi	a2
4fc03884:	00061400 	sll	v0,a2,0x10
4fc03888:	00443025 	or	a2,v0,a0
4fc0388c:	00b80018 	mult	a1,t8
4fc03890:	00006812 	mflo	t5
4fc03894:	00cd182b 	sltu	v1,a2,t5
4fc03898:	00000000 	nop
4fc0389c:	00ec001b 	divu	zero,a3,t4
4fc038a0:	15800002 	bnez	t4,0x4fc038ac
4fc038a4:	00000000 	nop
4fc038a8:	0007000d 	break	0x7
4fc038ac:	1060000b 	beqz	v1,0x4fc038dc
4fc038b0:	000f1400 	sll	v0,t7,0x10
4fc038b4:	00c83021 	addu	a2,a2,t0
4fc038b8:	00c8102b 	sltu	v0,a2,t0
4fc038bc:	14400006 	bnez	v0,0x4fc038d8
4fc038c0:	24a5ffff 	addiu	a1,a1,-1
4fc038c4:	00cd102b 	sltu	v0,a2,t5
4fc038c8:	10400004 	beqz	v0,0x4fc038dc
4fc038cc:	000f1400 	sll	v0,t7,0x10
4fc038d0:	00c83021 	addu	a2,a2,t0
4fc038d4:	24a5ffff 	addiu	a1,a1,-1
4fc038d8:	000f1400 	sll	v0,t7,0x10
4fc038dc:	00452825 	or	a1,v0,a1
4fc038e0:	00cd3023 	subu	a2,a2,t5
4fc038e4:	00aa0019 	multu	a1,t2
4fc038e8:	00001810 	mfhi	v1
4fc038ec:	00c3102b 	sltu	v0,a2,v1
4fc038f0:	14400007 	bnez	v0,0x4fc03910
4fc038f4:	00000000 	nop
4fc038f8:	1466ff11 	bne	v1,a2,0x4fc03540
4fc038fc:	00006821 	move	t5,zero
4fc03900:	00001812 	mflo	v1
4fc03904:	01c3102b 	sltu	v0,t6,v1
4fc03908:	1040ff0e 	beqz	v0,0x4fc03544
4fc0390c:	00a02021 	move	a0,a1
4fc03910:	0bf00d4f 	j	0x4fc0353c
4fc03914:	24a5ffff 	addiu	a1,a1,-1
4fc03918:	2cc20100 	sltiu	v0,a2,256
4fc0391c:	2c460001 	sltiu	a2,v0,1
4fc03920:	0bf00d05 	j	0x4fc03414
4fc03924:	000630c0 	sll	a2,a2,0x3
4fc03928:	00ca5004 	sllv	t2,t2,a2
4fc0392c:	00895806 	srlv	t3,t1,a0
4fc03930:	000a4402 	srl	t0,t2,0x10
4fc03934:	0168001b 	divu	zero,t3,t0
4fc03938:	15000002 	bnez	t0,0x4fc03944
4fc0393c:	00000000 	nop
4fc03940:	0007000d 	break	0x7
4fc03944:	314fffff 	andi	t7,t2,0xffff
4fc03948:	008e1806 	srlv	v1,t6,a0
4fc0394c:	00c91004 	sllv	v0,t1,a2
4fc03950:	00434825 	or	t1,v0,v1
4fc03954:	00092402 	srl	a0,t1,0x10
4fc03958:	00006812 	mflo	t5
4fc0395c:	00003810 	mfhi	a3
4fc03960:	00071400 	sll	v0,a3,0x10
4fc03964:	00443825 	or	a3,v0,a0
4fc03968:	00002812 	mflo	a1
4fc0396c:	00000000 	nop
4fc03970:	00000000 	nop
4fc03974:	01af0018 	mult	t5,t7
4fc03978:	00006012 	mflo	t4
4fc0397c:	00ec182b 	sltu	v1,a3,t4
4fc03980:	00000000 	nop
4fc03984:	0168001b 	divu	zero,t3,t0
4fc03988:	15000002 	bnez	t0,0x4fc03994
4fc0398c:	00000000 	nop
4fc03990:	0007000d 	break	0x7
4fc03994:	1060000a 	beqz	v1,0x4fc039c0
4fc03998:	00ce7004 	sllv	t6,t6,a2
4fc0399c:	00ea3821 	addu	a3,a3,t2
4fc039a0:	00ea102b 	sltu	v0,a3,t2
4fc039a4:	14400006 	bnez	v0,0x4fc039c0
4fc039a8:	24adffff 	addiu	t5,a1,-1
4fc039ac:	00ec102b 	sltu	v0,a3,t4
4fc039b0:	10400003 	beqz	v0,0x4fc039c0
4fc039b4:	00000000 	nop
4fc039b8:	25adffff 	addiu	t5,t5,-1
4fc039bc:	00ea3821 	addu	a3,a3,t2
4fc039c0:	00ec3823 	subu	a3,a3,t4
4fc039c4:	00e8001b 	divu	zero,a3,t0
4fc039c8:	15000002 	bnez	t0,0x4fc039d4
4fc039cc:	00000000 	nop
4fc039d0:	0007000d 	break	0x7
4fc039d4:	3124ffff 	andi	a0,t1,0xffff
4fc039d8:	00002812 	mflo	a1
4fc039dc:	00003010 	mfhi	a2
4fc039e0:	00061400 	sll	v0,a2,0x10
4fc039e4:	00443025 	or	a2,v0,a0
4fc039e8:	00af0018 	mult	a1,t7
4fc039ec:	00006012 	mflo	t4
4fc039f0:	00cc182b 	sltu	v1,a2,t4
4fc039f4:	00000000 	nop
4fc039f8:	00e8001b 	divu	zero,a3,t0
4fc039fc:	15000002 	bnez	t0,0x4fc03a08
4fc03a00:	00000000 	nop
4fc03a04:	0007000d 	break	0x7
4fc03a08:	1060000b 	beqz	v1,0x4fc03a38
4fc03a0c:	000d1400 	sll	v0,t5,0x10
4fc03a10:	00ca3021 	addu	a2,a2,t2
4fc03a14:	00ca102b 	sltu	v0,a2,t2
4fc03a18:	14400006 	bnez	v0,0x4fc03a34
4fc03a1c:	24a5ffff 	addiu	a1,a1,-1
4fc03a20:	00cc102b 	sltu	v0,a2,t4
4fc03a24:	10400004 	beqz	v0,0x4fc03a38
4fc03a28:	000d1400 	sll	v0,t5,0x10
4fc03a2c:	24a5ffff 	addiu	a1,a1,-1
4fc03a30:	00ca3021 	addu	a2,a2,t2
4fc03a34:	000d1400 	sll	v0,t5,0x10
4fc03a38:	00456825 	or	t5,v0,a1
4fc03a3c:	0bf00d8f 	j	0x4fc0363c
4fc03a40:	00cc4823 	subu	t1,a2,t4
4fc03a44:	24a5ffff 	addiu	a1,a1,-1
4fc03a48:	0bf00d31 	j	0x4fc034c4
4fc03a4c:	00ca3021 	addu	a2,a2,t2
4fc03a50:	258cffff 	addiu	t4,t4,-1
4fc03a54:	0bf00da9 	j	0x4fc036a4
4fc03a58:	00ca3021 	addu	a2,a2,t2

4fc03a5c <__udivdi3>:
4fc03a5c:	00e04021 	move	t0,a3
4fc03a60:	00a04821 	move	t1,a1
4fc03a64:	00c05021 	move	t2,a2
4fc03a68:	14e0005b 	bnez	a3,0x4fc03bd8
4fc03a6c:	00807021 	move	t6,a0
4fc03a70:	00a6102b 	sltu	v0,a1,a2
4fc03a74:	10400078 	beqz	v0,0x4fc03c58
4fc03a78:	3402ffff 	li	v0,0xffff
4fc03a7c:	0046102b 	sltu	v0,v0,a2
4fc03a80:	1040013a 	beqz	v0,0x4fc03f6c
4fc03a84:	00c01821 	move	v1,a2
4fc03a88:	3c0200ff 	lui	v0,0xff
4fc03a8c:	3442ffff 	ori	v0,v0,0xffff
4fc03a90:	0046102b 	sltu	v0,v0,a2
4fc03a94:	10400002 	beqz	v0,0x4fc03aa0
4fc03a98:	24060010 	li	a2,16
4fc03a9c:	24060018 	li	a2,24
4fc03aa0:	00c31006 	srlv	v0,v1,a2
4fc03aa4:	3c034fc0 	lui	v1,0x4fc0
4fc03aa8:	246344e0 	addiu	v1,v1,17632
4fc03aac:	00431021 	addu	v0,v0,v1
4fc03ab0:	90440000 	lbu	a0,0(v0)
4fc03ab4:	24020020 	li	v0,32
4fc03ab8:	00862021 	addu	a0,a0,a2
4fc03abc:	00443023 	subu	a2,v0,a0
4fc03ac0:	10c00008 	beqz	a2,0x4fc03ae4
4fc03ac4:	000a4402 	srl	t0,t2,0x10
4fc03ac8:	00461023 	subu	v0,v0,a2
4fc03acc:	004e1006 	srlv	v0,t6,v0
4fc03ad0:	00c91804 	sllv	v1,t1,a2
4fc03ad4:	00624825 	or	t1,v1,v0
4fc03ad8:	00ce7004 	sllv	t6,t6,a2
4fc03adc:	00ca5004 	sllv	t2,t2,a2
4fc03ae0:	000a4402 	srl	t0,t2,0x10
4fc03ae4:	0128001b 	divu	zero,t1,t0
4fc03ae8:	15000002 	bnez	t0,0x4fc03af4
4fc03aec:	00000000 	nop
4fc03af0:	0007000d 	break	0x7
4fc03af4:	314cffff 	andi	t4,t2,0xffff
4fc03af8:	000e2402 	srl	a0,t6,0x10
4fc03afc:	00002812 	mflo	a1
4fc03b00:	00003010 	mfhi	a2
4fc03b04:	00061400 	sll	v0,a2,0x10
4fc03b08:	00443025 	or	a2,v0,a0
4fc03b0c:	00ac0018 	mult	a1,t4
4fc03b10:	00005812 	mflo	t3
4fc03b14:	00cb182b 	sltu	v1,a2,t3
4fc03b18:	00000000 	nop
4fc03b1c:	0128001b 	divu	zero,t1,t0
4fc03b20:	15000002 	bnez	t0,0x4fc03b2c
4fc03b24:	00000000 	nop
4fc03b28:	0007000d 	break	0x7
4fc03b2c:	10600008 	beqz	v1,0x4fc03b50
4fc03b30:	00000000 	nop
4fc03b34:	00ca3021 	addu	a2,a2,t2
4fc03b38:	00ca102b 	sltu	v0,a2,t2
4fc03b3c:	14400004 	bnez	v0,0x4fc03b50
4fc03b40:	24a5ffff 	addiu	a1,a1,-1
4fc03b44:	00cb102b 	sltu	v0,a2,t3
4fc03b48:	14400153 	bnez	v0,0x4fc04098
4fc03b4c:	00000000 	nop
4fc03b50:	00cb3023 	subu	a2,a2,t3
4fc03b54:	00c8001b 	divu	zero,a2,t0
4fc03b58:	15000002 	bnez	t0,0x4fc03b64
4fc03b5c:	00000000 	nop
4fc03b60:	0007000d 	break	0x7
4fc03b64:	31c4ffff 	andi	a0,t6,0xffff
4fc03b68:	00004812 	mflo	t1
4fc03b6c:	00003810 	mfhi	a3
4fc03b70:	00071400 	sll	v0,a3,0x10
4fc03b74:	00443825 	or	a3,v0,a0
4fc03b78:	012c0018 	mult	t1,t4
4fc03b7c:	00005812 	mflo	t3
4fc03b80:	00eb182b 	sltu	v1,a3,t3
4fc03b84:	00000000 	nop
4fc03b88:	00c8001b 	divu	zero,a2,t0
4fc03b8c:	15000002 	bnez	t0,0x4fc03b98
4fc03b90:	00000000 	nop
4fc03b94:	0007000d 	break	0x7
4fc03b98:	1060000a 	beqz	v1,0x4fc03bc4
4fc03b9c:	00051400 	sll	v0,a1,0x10
4fc03ba0:	00ea3821 	addu	a3,a3,t2
4fc03ba4:	00ea102b 	sltu	v0,a3,t2
4fc03ba8:	14400005 	bnez	v0,0x4fc03bc0
4fc03bac:	2529ffff 	addiu	t1,t1,-1
4fc03bb0:	00eb102b 	sltu	v0,a3,t3
4fc03bb4:	10400002 	beqz	v0,0x4fc03bc0
4fc03bb8:	00000000 	nop
4fc03bbc:	2529ffff 	addiu	t1,t1,-1
4fc03bc0:	00051400 	sll	v0,a1,0x10
4fc03bc4:	00492825 	or	a1,v0,t1
4fc03bc8:	00006821 	move	t5,zero
4fc03bcc:	00a01021 	move	v0,a1
4fc03bd0:	03e00008 	jr	ra
4fc03bd4:	01a01821 	move	v1,t5
4fc03bd8:	00a7102b 	sltu	v0,a1,a3
4fc03bdc:	1440fffa 	bnez	v0,0x4fc03bc8
4fc03be0:	00002821 	move	a1,zero
4fc03be4:	3402ffff 	li	v0,0xffff
4fc03be8:	0047102b 	sltu	v0,v0,a3
4fc03bec:	1040007c 	beqz	v0,0x4fc03de0
4fc03bf0:	2ce20100 	sltiu	v0,a3,256
4fc03bf4:	3c0200ff 	lui	v0,0xff
4fc03bf8:	3442ffff 	ori	v0,v0,0xffff
4fc03bfc:	0047102b 	sltu	v0,v0,a3
4fc03c00:	10400002 	beqz	v0,0x4fc03c0c
4fc03c04:	24050010 	li	a1,16
4fc03c08:	24050018 	li	a1,24
4fc03c0c:	3c034fc0 	lui	v1,0x4fc0
4fc03c10:	00a81006 	srlv	v0,t0,a1
4fc03c14:	246344e0 	addiu	v1,v1,17632
4fc03c18:	00431021 	addu	v0,v0,v1
4fc03c1c:	90440000 	lbu	a0,0(v0)
4fc03c20:	24020020 	li	v0,32
4fc03c24:	00852021 	addu	a0,a0,a1
4fc03c28:	00443023 	subu	a2,v0,a0
4fc03c2c:	14c00078 	bnez	a2,0x4fc03e10
4fc03c30:	00462023 	subu	a0,v0,a2
4fc03c34:	0109102b 	sltu	v0,t0,t1
4fc03c38:	14400005 	bnez	v0,0x4fc03c50
4fc03c3c:	24050001 	li	a1,1
4fc03c40:	01ca102b 	sltu	v0,t6,t2
4fc03c44:	1440ffe0 	bnez	v0,0x4fc03bc8
4fc03c48:	00002821 	move	a1,zero
4fc03c4c:	24050001 	li	a1,1
4fc03c50:	0bf00ef3 	j	0x4fc03bcc
4fc03c54:	00006821 	move	t5,zero
4fc03c58:	10c00051 	beqz	a2,0x4fc03da0
4fc03c5c:	24020001 	li	v0,1
4fc03c60:	3402ffff 	li	v0,0xffff
4fc03c64:	004a102b 	sltu	v0,v0,t2
4fc03c68:	14400057 	bnez	v0,0x4fc03dc8
4fc03c6c:	3c0200ff 	lui	v0,0xff
4fc03c70:	2d420100 	sltiu	v0,t2,256
4fc03c74:	2c450001 	sltiu	a1,v0,1
4fc03c78:	000528c0 	sll	a1,a1,0x3
4fc03c7c:	3c034fc0 	lui	v1,0x4fc0
4fc03c80:	00aa1006 	srlv	v0,t2,a1
4fc03c84:	246344e0 	addiu	v1,v1,17632
4fc03c88:	00431021 	addu	v0,v0,v1
4fc03c8c:	90440000 	lbu	a0,0(v0)
4fc03c90:	24020020 	li	v0,32
4fc03c94:	00852021 	addu	a0,a0,a1
4fc03c98:	00443023 	subu	a2,v0,a0
4fc03c9c:	14c000b7 	bnez	a2,0x4fc03f7c
4fc03ca0:	00462023 	subu	a0,v0,a2
4fc03ca4:	012a4823 	subu	t1,t1,t2
4fc03ca8:	240d0001 	li	t5,1
4fc03cac:	000a4402 	srl	t0,t2,0x10
4fc03cb0:	314fffff 	andi	t7,t2,0xffff
4fc03cb4:	0128001b 	divu	zero,t1,t0
4fc03cb8:	15000002 	bnez	t0,0x4fc03cc4
4fc03cbc:	00000000 	nop
4fc03cc0:	0007000d 	break	0x7
4fc03cc4:	000e2402 	srl	a0,t6,0x10
4fc03cc8:	00006012 	mflo	t4
4fc03ccc:	00003010 	mfhi	a2
4fc03cd0:	00061400 	sll	v0,a2,0x10
4fc03cd4:	00443025 	or	a2,v0,a0
4fc03cd8:	018f0018 	mult	t4,t7
4fc03cdc:	00005812 	mflo	t3
4fc03ce0:	00cb182b 	sltu	v1,a2,t3
4fc03ce4:	00000000 	nop
4fc03ce8:	0128001b 	divu	zero,t1,t0
4fc03cec:	15000002 	bnez	t0,0x4fc03cf8
4fc03cf0:	00000000 	nop
4fc03cf4:	0007000d 	break	0x7
4fc03cf8:	10600008 	beqz	v1,0x4fc03d1c
4fc03cfc:	00000000 	nop
4fc03d00:	00ca3021 	addu	a2,a2,t2
4fc03d04:	00ca102b 	sltu	v0,a2,t2
4fc03d08:	14400004 	bnez	v0,0x4fc03d1c
4fc03d0c:	258cffff 	addiu	t4,t4,-1
4fc03d10:	00cb102b 	sltu	v0,a2,t3
4fc03d14:	144000e3 	bnez	v0,0x4fc040a4
4fc03d18:	00000000 	nop
4fc03d1c:	00cb3023 	subu	a2,a2,t3
4fc03d20:	00c8001b 	divu	zero,a2,t0
4fc03d24:	15000002 	bnez	t0,0x4fc03d30
4fc03d28:	00000000 	nop
4fc03d2c:	0007000d 	break	0x7
4fc03d30:	31c4ffff 	andi	a0,t6,0xffff
4fc03d34:	00004812 	mflo	t1
4fc03d38:	00003810 	mfhi	a3
4fc03d3c:	00071400 	sll	v0,a3,0x10
4fc03d40:	00443825 	or	a3,v0,a0
4fc03d44:	012f0018 	mult	t1,t7
4fc03d48:	00005812 	mflo	t3
4fc03d4c:	00eb182b 	sltu	v1,a3,t3
4fc03d50:	00000000 	nop
4fc03d54:	00c8001b 	divu	zero,a2,t0
4fc03d58:	15000002 	bnez	t0,0x4fc03d64
4fc03d5c:	00000000 	nop
4fc03d60:	0007000d 	break	0x7
4fc03d64:	1060000a 	beqz	v1,0x4fc03d90
4fc03d68:	000c1400 	sll	v0,t4,0x10
4fc03d6c:	00ea3821 	addu	a3,a3,t2
4fc03d70:	00ea102b 	sltu	v0,a3,t2
4fc03d74:	14400005 	bnez	v0,0x4fc03d8c
4fc03d78:	2529ffff 	addiu	t1,t1,-1
4fc03d7c:	00eb102b 	sltu	v0,a3,t3
4fc03d80:	10400002 	beqz	v0,0x4fc03d8c
4fc03d84:	00000000 	nop
4fc03d88:	2529ffff 	addiu	t1,t1,-1
4fc03d8c:	000c1400 	sll	v0,t4,0x10
4fc03d90:	00492825 	or	a1,v0,t1
4fc03d94:	00a01021 	move	v0,a1
4fc03d98:	03e00008 	jr	ra
4fc03d9c:	01a01821 	move	v1,t5
4fc03da0:	0047001b 	divu	zero,v0,a3
4fc03da4:	14e00002 	bnez	a3,0x4fc03db0
4fc03da8:	00000000 	nop
4fc03dac:	0007000d 	break	0x7
4fc03db0:	3402ffff 	li	v0,0xffff
4fc03db4:	00005012 	mflo	t2
4fc03db8:	004a102b 	sltu	v0,v0,t2
4fc03dbc:	1040ffad 	beqz	v0,0x4fc03c74
4fc03dc0:	2d420100 	sltiu	v0,t2,256
4fc03dc4:	3c0200ff 	lui	v0,0xff
4fc03dc8:	3442ffff 	ori	v0,v0,0xffff
4fc03dcc:	004a102b 	sltu	v0,v0,t2
4fc03dd0:	1040ffaa 	beqz	v0,0x4fc03c7c
4fc03dd4:	24050010 	li	a1,16
4fc03dd8:	0bf00f1f 	j	0x4fc03c7c
4fc03ddc:	24050018 	li	a1,24
4fc03de0:	2c450001 	sltiu	a1,v0,1
4fc03de4:	000528c0 	sll	a1,a1,0x3
4fc03de8:	3c034fc0 	lui	v1,0x4fc0
4fc03dec:	00a81006 	srlv	v0,t0,a1
4fc03df0:	246344e0 	addiu	v1,v1,17632
4fc03df4:	00431021 	addu	v0,v0,v1
4fc03df8:	90440000 	lbu	a0,0(v0)
4fc03dfc:	24020020 	li	v0,32
4fc03e00:	00852021 	addu	a0,a0,a1
4fc03e04:	00443023 	subu	a2,v0,a0
4fc03e08:	10c0ff8a 	beqz	a2,0x4fc03c34
4fc03e0c:	00462023 	subu	a0,v0,a2
4fc03e10:	008a1006 	srlv	v0,t2,a0
4fc03e14:	00c81804 	sllv	v1,t0,a2
4fc03e18:	00624025 	or	t0,v1,v0
4fc03e1c:	00895806 	srlv	t3,t1,a0
4fc03e20:	00086402 	srl	t4,t0,0x10
4fc03e24:	016c001b 	divu	zero,t3,t4
4fc03e28:	15800002 	bnez	t4,0x4fc03e34
4fc03e2c:	00000000 	nop
4fc03e30:	0007000d 	break	0x7
4fc03e34:	3118ffff 	andi	t8,t0,0xffff
4fc03e38:	008e1806 	srlv	v1,t6,a0
4fc03e3c:	00c91004 	sllv	v0,t1,a2
4fc03e40:	00434825 	or	t1,v0,v1
4fc03e44:	00092402 	srl	a0,t1,0x10
4fc03e48:	00ce7004 	sllv	t6,t6,a2
4fc03e4c:	00007812 	mflo	t7
4fc03e50:	00003810 	mfhi	a3
4fc03e54:	00071400 	sll	v0,a3,0x10
4fc03e58:	00443825 	or	a3,v0,a0
4fc03e5c:	00002812 	mflo	a1
4fc03e60:	00000000 	nop
4fc03e64:	00000000 	nop
4fc03e68:	01f80018 	mult	t7,t8
4fc03e6c:	00006812 	mflo	t5
4fc03e70:	00ed182b 	sltu	v1,a3,t5
4fc03e74:	00000000 	nop
4fc03e78:	016c001b 	divu	zero,t3,t4
4fc03e7c:	15800002 	bnez	t4,0x4fc03e88
4fc03e80:	00000000 	nop
4fc03e84:	0007000d 	break	0x7
4fc03e88:	1060000a 	beqz	v1,0x4fc03eb4
4fc03e8c:	00ca5004 	sllv	t2,t2,a2
4fc03e90:	00e83821 	addu	a3,a3,t0
4fc03e94:	00e8102b 	sltu	v0,a3,t0
4fc03e98:	14400006 	bnez	v0,0x4fc03eb4
4fc03e9c:	24afffff 	addiu	t7,a1,-1
4fc03ea0:	00ed102b 	sltu	v0,a3,t5
4fc03ea4:	10400003 	beqz	v0,0x4fc03eb4
4fc03ea8:	00000000 	nop
4fc03eac:	25efffff 	addiu	t7,t7,-1
4fc03eb0:	00e83821 	addu	a3,a3,t0
4fc03eb4:	00ed3823 	subu	a3,a3,t5
4fc03eb8:	00ec001b 	divu	zero,a3,t4
4fc03ebc:	15800002 	bnez	t4,0x4fc03ec8
4fc03ec0:	00000000 	nop
4fc03ec4:	0007000d 	break	0x7
4fc03ec8:	3124ffff 	andi	a0,t1,0xffff
4fc03ecc:	00002812 	mflo	a1
4fc03ed0:	00003010 	mfhi	a2
4fc03ed4:	00061400 	sll	v0,a2,0x10
4fc03ed8:	00443025 	or	a2,v0,a0
4fc03edc:	00b80018 	mult	a1,t8
4fc03ee0:	00006812 	mflo	t5
4fc03ee4:	00cd182b 	sltu	v1,a2,t5
4fc03ee8:	00000000 	nop
4fc03eec:	00ec001b 	divu	zero,a3,t4
4fc03ef0:	15800002 	bnez	t4,0x4fc03efc
4fc03ef4:	00000000 	nop
4fc03ef8:	0007000d 	break	0x7
4fc03efc:	1060000b 	beqz	v1,0x4fc03f2c
4fc03f00:	000f1400 	sll	v0,t7,0x10
4fc03f04:	00c83021 	addu	a2,a2,t0
4fc03f08:	00c8102b 	sltu	v0,a2,t0
4fc03f0c:	14400006 	bnez	v0,0x4fc03f28
4fc03f10:	24a5ffff 	addiu	a1,a1,-1
4fc03f14:	00cd102b 	sltu	v0,a2,t5
4fc03f18:	10400004 	beqz	v0,0x4fc03f2c
4fc03f1c:	000f1400 	sll	v0,t7,0x10
4fc03f20:	00c83021 	addu	a2,a2,t0
4fc03f24:	24a5ffff 	addiu	a1,a1,-1
4fc03f28:	000f1400 	sll	v0,t7,0x10
4fc03f2c:	00452825 	or	a1,v0,a1
4fc03f30:	00cd3023 	subu	a2,a2,t5
4fc03f34:	00aa0019 	multu	a1,t2
4fc03f38:	00001810 	mfhi	v1
4fc03f3c:	00c3102b 	sltu	v0,a2,v1
4fc03f40:	14400007 	bnez	v0,0x4fc03f60
4fc03f44:	00000000 	nop
4fc03f48:	1466ff20 	bne	v1,a2,0x4fc03bcc
4fc03f4c:	00006821 	move	t5,zero
4fc03f50:	00001812 	mflo	v1
4fc03f54:	01c3102b 	sltu	v0,t6,v1
4fc03f58:	1040ff1c 	beqz	v0,0x4fc03bcc
4fc03f5c:	00000000 	nop
4fc03f60:	24a5ffff 	addiu	a1,a1,-1
4fc03f64:	0bf00ef3 	j	0x4fc03bcc
4fc03f68:	00006821 	move	t5,zero
4fc03f6c:	2cc20100 	sltiu	v0,a2,256
4fc03f70:	2c460001 	sltiu	a2,v0,1
4fc03f74:	0bf00ea8 	j	0x4fc03aa0
4fc03f78:	000630c0 	sll	a2,a2,0x3
4fc03f7c:	00ca5004 	sllv	t2,t2,a2
4fc03f80:	00895806 	srlv	t3,t1,a0
4fc03f84:	000a4402 	srl	t0,t2,0x10
4fc03f88:	0168001b 	divu	zero,t3,t0
4fc03f8c:	15000002 	bnez	t0,0x4fc03f98
4fc03f90:	00000000 	nop
4fc03f94:	0007000d 	break	0x7
4fc03f98:	314fffff 	andi	t7,t2,0xffff
4fc03f9c:	008e1806 	srlv	v1,t6,a0
4fc03fa0:	00c91004 	sllv	v0,t1,a2
4fc03fa4:	00434825 	or	t1,v0,v1
4fc03fa8:	00092402 	srl	a0,t1,0x10
4fc03fac:	00006812 	mflo	t5
4fc03fb0:	00003810 	mfhi	a3
4fc03fb4:	00071400 	sll	v0,a3,0x10
4fc03fb8:	00443825 	or	a3,v0,a0
4fc03fbc:	00002812 	mflo	a1
4fc03fc0:	00000000 	nop
4fc03fc4:	00000000 	nop
4fc03fc8:	01af0018 	mult	t5,t7
4fc03fcc:	00006012 	mflo	t4
4fc03fd0:	00ec182b 	sltu	v1,a3,t4
4fc03fd4:	00000000 	nop
4fc03fd8:	0168001b 	divu	zero,t3,t0
4fc03fdc:	15000002 	bnez	t0,0x4fc03fe8
4fc03fe0:	00000000 	nop
4fc03fe4:	0007000d 	break	0x7
4fc03fe8:	1060000a 	beqz	v1,0x4fc04014
4fc03fec:	00ce7004 	sllv	t6,t6,a2
4fc03ff0:	00ea3821 	addu	a3,a3,t2
4fc03ff4:	00ea102b 	sltu	v0,a3,t2
4fc03ff8:	14400006 	bnez	v0,0x4fc04014
4fc03ffc:	24adffff 	addiu	t5,a1,-1
4fc04000:	00ec102b 	sltu	v0,a3,t4
4fc04004:	10400003 	beqz	v0,0x4fc04014
4fc04008:	00000000 	nop
4fc0400c:	25adffff 	addiu	t5,t5,-1
4fc04010:	00ea3821 	addu	a3,a3,t2
4fc04014:	00ec3823 	subu	a3,a3,t4
4fc04018:	00e8001b 	divu	zero,a3,t0
4fc0401c:	15000002 	bnez	t0,0x4fc04028
4fc04020:	00000000 	nop
4fc04024:	0007000d 	break	0x7
4fc04028:	3124ffff 	andi	a0,t1,0xffff
4fc0402c:	00002812 	mflo	a1
4fc04030:	00003010 	mfhi	a2
4fc04034:	00061400 	sll	v0,a2,0x10
4fc04038:	00443025 	or	a2,v0,a0
4fc0403c:	00af0018 	mult	a1,t7
4fc04040:	00006012 	mflo	t4
4fc04044:	00cc182b 	sltu	v1,a2,t4
4fc04048:	00000000 	nop
4fc0404c:	00e8001b 	divu	zero,a3,t0
4fc04050:	15000002 	bnez	t0,0x4fc0405c
4fc04054:	00000000 	nop
4fc04058:	0007000d 	break	0x7
4fc0405c:	1060000b 	beqz	v1,0x4fc0408c
4fc04060:	000d1400 	sll	v0,t5,0x10
4fc04064:	00ca3021 	addu	a2,a2,t2
4fc04068:	00ca102b 	sltu	v0,a2,t2
4fc0406c:	14400006 	bnez	v0,0x4fc04088
4fc04070:	24a5ffff 	addiu	a1,a1,-1
4fc04074:	00cc102b 	sltu	v0,a2,t4
4fc04078:	10400004 	beqz	v0,0x4fc0408c
4fc0407c:	000d1400 	sll	v0,t5,0x10
4fc04080:	24a5ffff 	addiu	a1,a1,-1
4fc04084:	00ca3021 	addu	a2,a2,t2
4fc04088:	000d1400 	sll	v0,t5,0x10
4fc0408c:	00456825 	or	t5,v0,a1
4fc04090:	0bf00f2d 	j	0x4fc03cb4
4fc04094:	00cc4823 	subu	t1,a2,t4
4fc04098:	24a5ffff 	addiu	a1,a1,-1
4fc0409c:	0bf00ed4 	j	0x4fc03b50
4fc040a0:	00ca3021 	addu	a2,a2,t2
4fc040a4:	258cffff 	addiu	t4,t4,-1
4fc040a8:	0bf00f47 	j	0x4fc03d1c
4fc040ac:	00ca3021 	addu	a2,a2,t2
4fc040b0:	3c030007 	lui	v1,0x7
4fc040b4:	346300a3 	ori	v1,v1,0xa3
4fc040b8:	0000000c 	syscall	# syscall 0x000700a3 sem_init
4fc040bc:	3c030007 	lui	v1,0x7
4fc040c0:	346300a4 	ori	v1,v1,0xa4
4fc040c4:	0000000c 	syscall	# syscall 0x000700a4 sem_destroy
4fc040c8:	3c030007 	lui	v1,0x7
4fc040cc:	346300a6 	ori	v1,v1,0xa6
4fc040d0:	0000000c 	syscall	# syscall 0x000700a6 sem_wait
4fc040d4:	3c030007 	lui	v1,0x7
4fc040d8:	346300a9 	ori	v1,v1,0xa9
4fc040dc:	0000000c 	syscall	# syscall 0x000700a9 sem_post
4fc040e0:	3c030007 	lui	v1,0x7
4fc040e4:	3463005d 	ori	v1,v1,0x5d
4fc040e8:	0000000c 	syscall	# syscall 0x0007005d pthread_getschedparam
4fc040ec:	3c030007 	lui	v1,0x7
4fc040f0:	34630060 	ori	v1,v1,0x60
4fc040f4:	0000000c 	syscall	# syscall 0x00070060 pthread_create
4fc040f8:	3c030007 	lui	v1,0x7
4fc040fc:	34630061 	ori	v1,v1,0x61
4fc04100:	0000000c 	syscall	# syscall 0x00070061 pthread_exit
4fc04104:	3c030007 	lui	v1,0x7
4fc04108:	34630063 	ori	v1,v1,0x63
4fc0410c:	0000000c 	syscall	# syscall 0x00070063 libc_sys_api_63
4fc04110:	3c030007 	lui	v1,0x7
4fc04114:	34630064 	ori	v1,v1,0x64
4fc04118:	0000000c 	syscall	# syscall 0x00070064 pthread_join
4fc0411c:	3c030007 	lui	v1,0x7
4fc04120:	34630070 	ori	v1,v1,0x70
4fc04124:	0000000c 	syscall	# syscall 0x00070070 pthread_attr_init
4fc04128:	3c030007 	lui	v1,0x7
4fc0412c:	34630071 	ori	v1,v1,0x71
4fc04130:	0000000c 	syscall	# syscall 0x00070071 pthread_attr_destroy
4fc04134:	3c030007 	lui	v1,0x7
4fc04138:	34630072 	ori	v1,v1,0x72
4fc0413c:	0000000c 	syscall	# syscall 0x00070072 pthread_attr_setinheritsched
4fc04140:	3c030007 	lui	v1,0x7
4fc04144:	34630078 	ori	v1,v1,0x78
4fc04148:	0000000c 	syscall	# syscall 0x00070078 pthread_attr_setscope
4fc0414c:	3c030007 	lui	v1,0x7
4fc04150:	3463007a 	ori	v1,v1,0x7a
4fc04154:	0000000c 	syscall	# syscall 0x0007007a pthread_attr_setschedpolicy
4fc04158:	3c030007 	lui	v1,0x7
4fc0415c:	3463007c 	ori	v1,v1,0x7c
4fc04160:	0000000c 	syscall	# syscall 0x0007007c pthread_attr_setschedparam
4fc04164:	3c030007 	lui	v1,0x7
4fc04168:	3463007d 	ori	v1,v1,0x7d
4fc0416c:	0000000c 	syscall	# syscall 0x0007007d pthread_attr_getschedparam
4fc04170:	3c030007 	lui	v1,0x7
4fc04174:	34630087 	ori	v1,v1,0x87
4fc04178:	0000000c 	syscall	# syscall 0x00070087 nanosleep
4fc0417c:	3c030007 	lui	v1,0x7
4fc04180:	34630091 	ori	v1,v1,0x91
4fc04184:	0000000c 	syscall	# syscall 0x00070091 libc_sys_api_91
4fc04188:	3c030006 	lui	v1,0x6
4fc0418c:	34630001 	ori	v1,v1,0x1
4fc04190:	0000000c 	syscall	# syscall 0x00060001 close
4fc04194:	3c030006 	lui	v1,0x6
4fc04198:	34630014 	ori	v1,v1,0x14
4fc0419c:	0000000c 	syscall	# syscall 0x00060014 fopen
4fc041a0:	3c030006 	lui	v1,0x6
4fc041a4:	34630015 	ori	v1,v1,0x15
4fc041a8:	0000000c 	syscall	# syscall 0x00060015 fclose
4fc041ac:	3c030006 	lui	v1,0x6
4fc041b0:	34630019 	ori	v1,v1,0x19
4fc041b4:	0000000c 	syscall	# syscall 0x00060019 fread
4fc041b8:	3c030006 	lui	v1,0x6
4fc041bc:	3463001a 	ori	v1,v1,0x1a
4fc041c0:	0000000c 	syscall	# syscall 0x0006001a fwrite
4fc041c4:	3c030006 	lui	v1,0x6
4fc041c8:	3463001f 	ori	v1,v1,0x1f
4fc041cc:	0000000c 	syscall	# syscall 0x0006001f fileno
4fc041d0:	3c030006 	lui	v1,0x6
4fc041d4:	34630024 	ori	v1,v1,0x24
4fc041d8:	0000000c 	syscall	# syscall 0x00060024 setbuf
4fc041dc:	3c030006 	lui	v1,0x6
4fc041e0:	34630033 	ori	v1,v1,0x33
4fc041e4:	0000000c 	syscall	# syscall 0x00060033 statfs
4fc041e8:	3c030006 	lui	v1,0x6
4fc041ec:	34630005 	ori	v1,v1,0x5
4fc041f0:	0000000c 	syscall	# syscall 0x00060005 fcntl
4fc041f4:	3c030006 	lui	v1,0x6
4fc041f8:	3463003f 	ori	v1,v1,0x3f
4fc041fc:	0000000c 	syscall	# syscall 0x0006003f ioctl
4fc04200:	3c030006 	lui	v1,0x6
4fc04204:	34630047 	ori	v1,v1,0x47
4fc04208:	0000000c 	syscall	# syscall 0x00060047
4fc0420c:	3c030006 	lui	v1,0x6
4fc04210:	34630048 	ori	v1,v1,0x48
4fc04214:	0000000c 	syscall	# syscall 0x00060048
4fc04218:	3c030006 	lui	v1,0x6
4fc0421c:	0000000c 	syscall	# syscall 0x00060000 open
4fc04220:	3c030001 	lui	v1,0x1
4fc04224:	34630028 	ori	v1,v1,0x28
4fc04228:	0000000c 	syscall	# syscall 0x00010028 api_install
4fc0422c:	3c030001 	lui	v1,0x1
4fc04230:	34630029 	ori	v1,v1,0x29
4fc04234:	0000000c 	syscall	# syscall 0x00010029 api_uninstall
4fc04238:	3c030001 	lui	v1,0x1
4fc0423c:	34630032 	ori	v1,v1,0x32
4fc04240:	0000000c 	syscall	# syscall 0x00010032 printf
4fc04244:	3c030001 	lui	v1,0x1
4fc04248:	3463006c 	ori	v1,v1,0x6c
4fc0424c:	0000000c 	syscall	# syscall 0x0001006c dlopen
4fc04250:	3c030001 	lui	v1,0x1
4fc04254:	3463006d 	ori	v1,v1,0x6d
4fc04258:	0000000c 	syscall	# syscall 0x0001006d dlclose
4fc0425c:	3c030001 	lui	v1,0x1
4fc04260:	3463006e 	ori	v1,v1,0x6e
4fc04264:	0000000c 	syscall	# syscall 0x0001006e dlsym
4fc04268:	3c030001 	lui	v1,0x1
4fc0426c:	3463006f 	ori	v1,v1,0x6f
4fc04270:	0000000c 	syscall	# syscall 0x0001006f dlerror

4fc04274 <crt_run_dtors>:
4fc04274:	27bdffe0 	addiu	sp,sp,-32
4fc04278:	afbf001c 	sw	ra,28(sp)
4fc0427c:	afbe0018 	sw	s8,24(sp)
4fc04280:	03a0f021 	move	s8,sp
4fc04284:	3c024fc0 	lui	v0,0x4fc0
4fc04288:	24425010 	addiu	v0,v0,20496
4fc0428c:	afc20010 	sw	v0,16(s8)
4fc04290:	8fc20010 	lw	v0,16(s8)
4fc04294:	8c420000 	lw	v0,0(v0)
4fc04298:	1040000a 	beqz	v0,0x4fc042c4
4fc0429c:	00000000 	nop
4fc042a0:	8fc20010 	lw	v0,16(s8)
4fc042a4:	8c420000 	lw	v0,0(v0)
4fc042a8:	0040f809 	jalr	v0
4fc042ac:	00000000 	nop
4fc042b0:	8fc20010 	lw	v0,16(s8)
4fc042b4:	24420004 	addiu	v0,v0,4
4fc042b8:	afc20010 	sw	v0,16(s8)
4fc042bc:	1000fff4 	b	0x4fc04290
4fc042c0:	00000000 	nop
4fc042c4:	03c0e821 	move	sp,s8
4fc042c8:	8fbf001c 	lw	ra,28(sp)
4fc042cc:	8fbe0018 	lw	s8,24(sp)
4fc042d0:	27bd0020 	addiu	sp,sp,32
4fc042d4:	03e00008 	jr	ra
4fc042d8:	00000000 	nop

4fc042dc <crt_run_ctors>:
4fc042dc:	27bdffe0 	addiu	sp,sp,-32
4fc042e0:	afbf001c 	sw	ra,28(sp)
4fc042e4:	afbe0018 	sw	s8,24(sp)
4fc042e8:	03a0f021 	move	s8,sp
4fc042ec:	3c024fc0 	lui	v0,0x4fc0
4fc042f0:	24425004 	addiu	v0,v0,20484
4fc042f4:	afc20010 	sw	v0,16(s8)
4fc042f8:	8fc20010 	lw	v0,16(s8)
4fc042fc:	8c420000 	lw	v0,0(v0)
4fc04300:	1040000a 	beqz	v0,0x4fc0432c
4fc04304:	00000000 	nop
4fc04308:	8fc20010 	lw	v0,16(s8)
4fc0430c:	8c420000 	lw	v0,0(v0)
4fc04310:	0040f809 	jalr	v0
4fc04314:	00000000 	nop
4fc04318:	8fc20010 	lw	v0,16(s8)
4fc0431c:	24420004 	addiu	v0,v0,4
4fc04320:	afc20010 	sw	v0,16(s8)
4fc04324:	1000fff4 	b	0x4fc042f8
4fc04328:	00000000 	nop
4fc0432c:	03c0e821 	move	sp,s8
4fc04330:	8fbf001c 	lw	ra,28(sp)
4fc04334:	8fbe0018 	lw	s8,24(sp)
4fc04338:	27bd0020 	addiu	sp,sp,32
4fc0433c:	03e00008 	jr	ra
4fc04340:	00000000 	nop
4fc04344:	02aaaaaa 	.word	0x2aaaaaa
4fc04348:	05555555 	.word	0x5555555
4fc0434c:	05ce13bc 	tnei	t6,5052
4fc04350:	08000000 	j	0x40000000
4fc04354:	0aaaaaaa 	j	0x4aaaaaa8
4fc04358:	0b9c2779 	j	0x4e709de4
4fc0435c:	10000000 	b	0x4fc04360
4fc04360:	15555555 	bne	t2,s5,0x4fc198b8
4fc04364:	17384ef2 	bne	t9,t8,0x4fc17f30
4fc04368:	20000000 	addi	zero,zero,0
4fc0436c:	202c3060 	addi	t4,at,12384
4fc04370:	0c101618 	jal	0x40405860
4fc04374:	0000080b 	movn	at,zero,zero
4fc04378:	4fc002b4 	.word	0x4fc002b4
4fc0437c:	4fc0021c 	.word	0x4fc0021c
4fc04380:	4fc002a0 	madd.s	$f10,$f30,$f0,$f0
4fc04384:	4fc002b4 	.word	0x4fc002b4
4fc04388:	4fc000e0 	madd.s	$f3,$f30,$f0,$f0
4fc0438c:	4fc000c0 	lwxc1	$f3,zero(s8)
4fc04390:	00006561 	.word	0x6561
4fc04394:	00000000 	nop
4fc04398:	00000000 	nop
4fc0439c:	00000000 	nop
4fc043a0:	00000000 	nop
4fc043a4:	00000000 	nop
4fc043a8:	00000000 	nop
4fc043ac:	00000000 	nop
4fc043b0:	00000000 	nop
4fc043b4:	00000000 	nop
4fc043b8:	00000000 	nop
4fc043bc:	00000000 	nop
4fc043c0:	00000000 	nop
4fc043c4:	00000000 	nop
4fc043c8:	00000000 	nop
4fc043cc:	00000000 	nop
4fc043d0:	00000000 	nop
4fc043d4:	00000000 	nop
4fc043d8:	00000000 	nop
4fc043dc:	00000000 	nop
4fc043e0:	00000000 	nop
4fc043e4:	00000000 	nop
4fc043e8:	00000000 	nop
4fc043ec:	00000000 	nop
4fc043f0:	00000000 	nop
4fc043f4:	4fc006bc 	.word	0x4fc006bc
4fc043f8:	4fc005b4 	.word	0x4fc005b4
4fc043fc:	4fc007f4 	.word	0x4fc007f4
4fc04400:	4fc008a0 	madd.s	$f2,$f30,$f1,$f0
4fc04404:	4fc00640 	lwxc1	$f25,zero(s8)
4fc04408:	4fc009a4 	.word	0x4fc009a4
4fc0440c:	4fc008b4 	.word	0x4fc008b4
4fc04410:	4fc00570 	nmadd.s	$f21,$f30,$f0,$f0
4fc04414:	4fc008ec 	.word	0x4fc008ec
4fc04418:	4fc00968 	msub.s	$f5,$f30,$f1,$f0
4fc0441c:	4fc00980 	.word	0x4fc00980
4fc04420:	5f6d6d6d 	.word	0x5f6d6d6d
4fc04424:	635f726d 	.word	0x635f726d
4fc04428:	0000646d 	.word	0x646d
4fc0442c:	675f726d 	.word	0x675f726d
4fc04430:	665f7465 	.word	0x665f7465
4fc04434:	5f656572 	.word	0x5f656572
4fc04438:	63617073 	.word	0x63617073
4fc0443c:	00007365 	.word	0x7365

4fc04440 <mmm_mr_cmd_table>:
4fc04440:	4fc012f0 	nmadd.s	$f11,$f30,$f2,$f0
4fc04444:	4fc013ac 	.word	0x4fc013ac
4fc04448:	4fc013bc 	.word	0x4fc013bc
4fc0444c:	4fc013ec 	.word	0x4fc013ec
4fc04450:	4fc01428 	msub.s	$f16,$f30,$f2,$f0
4fc04454:	4fc01430 	nmadd.s	$f16,$f30,$f2,$f0
4fc04458:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc0445c:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc04460:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc04464:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc04468:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc0446c:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc04470:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc04474:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc04478:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc0447c:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc04480:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc04484:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc04488:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc0448c:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc04490:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc04494:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc04498:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc0449c:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc044a0:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc044a4:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc044a8:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc044ac:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc044b0:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc044b4:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc044b8:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc044bc:	4fc01270 	nmadd.s	$f9,$f30,$f2,$f0
4fc044c0:	4fc0147c 	.word	0x4fc0147c
4fc044c4:	4fc014b4 	.word	0x4fc014b4
4fc044c8:	4fc012a4 	.word	0x4fc012a4

4fc044cc <mmm_mr_format_table>:
4fc044cc:	4fc01650 	.word	0x4fc01650
4fc044d0:	4fc01650 	.word	0x4fc01650
4fc044d4:	4fc01558 	.word	0x4fc01558
4fc044d8:	4fc01634 	.word	0x4fc01634
4fc044dc:	4fc01624 	.word	0x4fc01624
4fc044e0:	02020100 	.word	0x2020100
4fc044e4:	03030303 	.word	0x3030303
4fc044e8:	04040404 	.word	0x4040404
4fc044ec:	04040404 	.word	0x4040404
4fc044f0:	05050505 	.word	0x5050505
4fc044f4:	05050505 	.word	0x5050505
4fc044f8:	05050505 	.word	0x5050505
4fc044fc:	05050505 	.word	0x5050505
4fc04500:	06060606 	.word	0x6060606
4fc04504:	06060606 	.word	0x6060606
4fc04508:	06060606 	.word	0x6060606
4fc0450c:	06060606 	.word	0x6060606
4fc04510:	06060606 	.word	0x6060606
4fc04514:	06060606 	.word	0x6060606
4fc04518:	06060606 	.word	0x6060606
4fc0451c:	06060606 	.word	0x6060606
4fc04520:	07070707 	aclr	0x0,1799(t8)
4fc04524:	07070707 	aclr	0x0,1799(t8)
4fc04528:	07070707 	aclr	0x0,1799(t8)
4fc0452c:	07070707 	aclr	0x0,1799(t8)
4fc04530:	07070707 	aclr	0x0,1799(t8)
4fc04534:	07070707 	aclr	0x0,1799(t8)
4fc04538:	07070707 	aclr	0x0,1799(t8)
4fc0453c:	07070707 	aclr	0x0,1799(t8)
4fc04540:	07070707 	aclr	0x0,1799(t8)
4fc04544:	07070707 	aclr	0x0,1799(t8)
4fc04548:	07070707 	aclr	0x0,1799(t8)
4fc0454c:	07070707 	aclr	0x0,1799(t8)
4fc04550:	07070707 	aclr	0x0,1799(t8)
4fc04554:	07070707 	aclr	0x0,1799(t8)
4fc04558:	07070707 	aclr	0x0,1799(t8)
4fc0455c:	07070707 	aclr	0x0,1799(t8)
4fc04560:	08080808 	j	0x40202020
4fc04564:	08080808 	j	0x40202020
4fc04568:	08080808 	j	0x40202020
4fc0456c:	08080808 	j	0x40202020
4fc04570:	08080808 	j	0x40202020
4fc04574:	08080808 	j	0x40202020
4fc04578:	08080808 	j	0x40202020
4fc0457c:	08080808 	j	0x40202020
4fc04580:	08080808 	j	0x40202020
4fc04584:	08080808 	j	0x40202020
4fc04588:	08080808 	j	0x40202020
4fc0458c:	08080808 	j	0x40202020
4fc04590:	08080808 	j	0x40202020
4fc04594:	08080808 	j	0x40202020
4fc04598:	08080808 	j	0x40202020
4fc0459c:	08080808 	j	0x40202020
4fc045a0:	08080808 	j	0x40202020
4fc045a4:	08080808 	j	0x40202020
4fc045a8:	08080808 	j	0x40202020
4fc045ac:	08080808 	j	0x40202020
4fc045b0:	08080808 	j	0x40202020
4fc045b4:	08080808 	j	0x40202020
4fc045b8:	08080808 	j	0x40202020
4fc045bc:	08080808 	j	0x40202020
4fc045c0:	08080808 	j	0x40202020
4fc045c4:	08080808 	j	0x40202020
4fc045c8:	08080808 	j	0x40202020
4fc045cc:	08080808 	j	0x40202020
4fc045d0:	08080808 	j	0x40202020
4fc045d4:	08080808 	j	0x40202020
4fc045d8:	08080808 	j	0x40202020
4fc045dc:	08080808 	j	0x40202020
4fc045e0:	69647561 	.word	0x69647561
4fc045e4:	6e655f6f 	.word	0x6e655f6f
4fc045e8:	65646f63 	.word	0x65646f63
4fc045ec:	00632e72 	tlt	v1,v1,0xb9
4fc045f0:	203a7325 	addi	k0,at,29477
4fc045f4:	6f697270 	.word	0x6f697270
4fc045f8:	25203d20 	addiu	zero,t1,15648
4fc045fc:	00000a64 	.word	0xa64
4fc04600:	00564157 	.word	0x564157
4fc04604:	203a7325 	addi	k0,at,29477
4fc04608:	64616568 	.word	0x64616568
4fc0460c:	625f7265 	.word	0x625f7265
4fc04610:	3d206675 	.word	0x3d206675
4fc04614:	58232520 	.word	0x58232520
4fc04618:	6568202c 	.word	0x6568202c
4fc0461c:	72656461 	.word	0x72656461
4fc04620:	6e656c5f 	.word	0x6e656c5f
4fc04624:	25203d20 	addiu	zero,t1,15648
4fc04628:	00000a64 	.word	0xa64
4fc0462c:	203a7325 	addi	k0,at,29477
4fc04630:	5f6d6d6d 	.word	0x5f6d6d6d
4fc04634:	645f6961 	.word	0x645f6961
4fc04638:	20617461 	addi	at,v1,29793
4fc0463c:	6f727265 	.word	0x6f727265
4fc04640:	64252e72 	.word	0x64252e72
4fc04644:	0000000a 	movz	zero,zero,zero
4fc04648:	6e616863 	.word	0x6e616863
4fc0464c:	736c656e 	.word	0x736c656e
4fc04650:	72726520 	.word	0x72726520
4fc04654:	78252021 	ld.h	$w0,74(a0)
4fc04658:	00000000 	nop
4fc0465c:	203a7325 	addi	k0,at,29477
4fc04660:	64616572 	.word	0x64616572
4fc04664:	6675625f 	.word	0x6675625f
4fc04668:	25203d20 	addiu	zero,t1,15648
4fc0466c:	202c5823 	addi	t4,at,22563
4fc04670:	64616572 	.word	0x64616572
4fc04674:	6e656c5f 	.word	0x6e656c5f
4fc04678:	25203d20 	addiu	zero,t1,15648
4fc0467c:	000a5823 	negu	t3,t2
4fc04680:	6d62696c 	.word	0x6d62696c
4fc04684:	726d6d6d 	.word	0x726d6d6d
4fc04688:	69727720 	.word	0x69727720
4fc0468c:	66206574 	.word	0x66206574
4fc04690:	656c6961 	.word	0x656c6961
4fc04694:	000a2064 	.word	0xa2064
4fc04698:	203a7325 	addi	k0,at,29477
4fc0469c:	20646d63 	addi	a0,v1,28003
4fc046a0:	6f727265 	.word	0x6f727265
4fc046a4:	00000a72 	tlt	zero,zero,0x29
4fc046a8:	435f4541 	c0	0x15f4541
4fc046ac:	535f444d 	beql	k0,ra,0x4fc157e4
4fc046b0:	54524154 	bnel	v0,s2,0x4fc14c04
4fc046b4:	0a6e6920 	j	0x49b9a480
4fc046b8:	00000000 	nop
4fc046bc:	435f4541 	c0	0x15f4541
4fc046c0:	525f444d 	beql	s2,ra,0x4fc157f8
4fc046c4:	4d555345 	.word	0x4d555345
4fc046c8:	6e692045 	.word	0x6e692045
4fc046cc:	0000000a 	movz	zero,zero,zero
4fc046d0:	435f4541 	c0	0x15f4541
4fc046d4:	495f444d 	.word	0x495f444d
4fc046d8:	2054494e 	addi	s4,v0,18766
4fc046dc:	000a6e69 	.word	0xa6e69
4fc046e0:	006f732e 	.word	0x6f732e
4fc046e4:	203a7325 	addi	k0,at,29477
4fc046e8:	6e62696c 	.word	0x6e62696c
4fc046ec:	20656d61 	addi	a1,v1,28001
4fc046f0:	7325203d 	.word	0x7325203d
4fc046f4:	0000000a 	movz	zero,zero,zero
4fc046f8:	5f746567 	.word	0x5f746567
4fc046fc:	67756c70 	.word	0x67756c70
4fc04700:	695f6e69 	.word	0x695f6e69
4fc04704:	006f666e 	.word	0x6f666e
4fc04708:	203a7325 	addi	k0,at,29477
4fc0470c:	6e65706f 	.word	0x6e65706f
4fc04710:	756c7020 	jalx	0x45b1c080
4fc04714:	206e6967 	addi	t6,v1,26983
4fc04718:	6f727265 	.word	0x6f727265
4fc0471c:	00000a72 	tlt	zero,zero,0x29
4fc04720:	435f4541 	c0	0x15f4541
4fc04724:	535f444d 	beql	k0,ra,0x4fc1585c
4fc04728:	20504f54 	addi	s0,v0,20308
4fc0472c:	25206e69 	addiu	zero,t1,28265
4fc04730:	64252064 	.word	0x64252064
4fc04734:	0a642520 	j	0x49909480
4fc04738:	00000000 	nop
4fc0473c:	435f4541 	c0	0x15f4541
4fc04740:	505f444d 	beql	v0,ra,0x4fc15878
4fc04744:	45535541 	.word	0x45535541
4fc04748:	0a6e6920 	j	0x49b9a480
4fc0474c:	00000000 	nop
4fc04750:	535f4541 	beql	k0,ra,0x4fc15c58
4fc04754:	445f5445 	.word	0x445f5445
4fc04758:	41544749 	.word	0x41544749
4fc0475c:	4f4d5f4c 	.word	0x4f4d5f4c
4fc04760:	4f54494e 	.word	0x4f54494e
4fc04764:	6e692052 	.word	0x6e692052
4fc04768:	0a642520 	j	0x49909480
4fc0476c:	00000000 	nop
4fc04770:	656d6974 	.word	0x656d6974
4fc04774:	6425203a 	.word	0x6425203a
4fc04778:	676e6520 	.word	0x676e6520
4fc0477c:	0a64253a 	j	0x499094e8
4fc04780:	00000000 	nop
4fc04784:	435f4541 	c0	0x15f4541
4fc04788:	525f444d 	beql	s2,ra,0x4fc158c0
4fc0478c:	54455345 	bnel	v0,a1,0x4fc194a4
4fc04790:	0a6e6920 	j	0x49b9a480
4fc04794:	00000000 	nop
4fc04798:	203a7325 	addi	k0,at,29477
4fc0479c:	000a7325 	.word	0xa7325
4fc047a0:	202c7325 	addi	t4,at,29477
4fc047a4:	6e756863 	.word	0x6e756863
4fc047a8:	69735f6b 	.word	0x69735f6b
4fc047ac:	3d20657a 	.word	0x3d20657a
4fc047b0:	58232520 	.word	0x58232520
4fc047b4:	6173202c 	.word	0x6173202c
4fc047b8:	656c706d 	.word	0x656c706d
4fc047bc:	65705f73 	.word	0x65705f73
4fc047c0:	72665f72 	.word	0x72665f72
4fc047c4:	20656d61 	addi	a1,v1,28001
4fc047c8:	2325203d 	addi	a1,t9,8253
4fc047cc:	00000a58 	.word	0xa58
4fc047d0:	202c7325 	addi	t4,at,29477
4fc047d4:	000a6425 	.word	0xa6425
4fc047d8:	203a7325 	addi	k0,at,29477
4fc047dc:	695f7366 	.word	0x695f7366
4fc047e0:	7865646e 	.word	0x7865646e
4fc047e4:	25203d20 	addiu	zero,t1,15648
4fc047e8:	73202c64 	.word	0x73202c64
4fc047ec:	6c706d61 	.word	0x6c706d61
4fc047f0:	65705f65 	.word	0x65705f65
4fc047f4:	646f6972 	.word	0x646f6972
4fc047f8:	25203d20 	addiu	zero,t1,15648
4fc047fc:	00000a64 	.word	0xa64
4fc04800:	203a7325 	addi	k0,at,29477
4fc04804:	6f727265 	.word	0x6f727265
4fc04808:	73662072 	.word	0x73662072
4fc0480c:	25203d20 	addiu	zero,t1,15648
4fc04810:	00000a64 	.word	0xa64
4fc04814:	61657263 	.word	0x61657263
4fc04818:	68742074 	.word	0x68742074
4fc0481c:	64616572 	.word	0x64616572
4fc04820:	72726520 	.word	0x72726520
4fc04824:	202c726f 	addi	t4,at,29295
4fc04828:	6f697270 	.word	0x6f697270
4fc0482c:	25203d20 	addiu	zero,t1,15648
4fc04830:	73202c64 	.word	0x73202c64
4fc04834:	65706f63 	.word	0x65706f63
4fc04838:	25203d20 	addiu	zero,t1,15648
4fc0483c:	00000a64 	.word	0xa64
4fc04840:	3a207325 	xori	zero,s1,0x7325
4fc04844:	65706f20 	.word	0x65706f20
4fc04848:	7265206e 	.word	0x7265206e
4fc0484c:	2c726f72 	sltiu	s2,v1,28530
4fc04850:	206f6e20 	addi	t7,v1,28192
4fc04854:	6425203d 	.word	0x6425203d
4fc04858:	00000a2e 	.word	0xa2e
4fc0485c:	6162696c 	.word	0x6162696c
4fc04860:	732e636c 	.word	0x732e636c
4fc04864:	0000006f 	.word	0x6f
4fc04868:	5f6d6d6d 	.word	0x5f6d6d6d
4fc0486c:	72746e65 	.word	0x72746e65
4fc04870:	00632e79 	.word	0x632e79
4fc04874:	203a7325 	addi	k0,at,29477
4fc04878:	6f727265 	.word	0x6f727265
4fc0487c:	65722072 	.word	0x65722072
4fc04880:	64726f63 	.word	0x64726f63
4fc04884:	63207265 	.word	0x63207265
4fc04888:	3d20646d 	.word	0x3d20646d
4fc0488c:	58232520 	.word	0x58232520
4fc04890:	0000000a 	movz	zero,zero,zero
4fc04894:	6973756d 	.word	0x6973756d
4fc04898:	65725f63 	.word	0x65725f63
4fc0489c:	64726f63 	.word	0x64726f63
4fc048a0:	632e7265 	.word	0x632e7265
4fc048a4:	00000000 	nop
4fc048a8:	65207325 	.word	0x65207325
4fc048ac:	7370616c 	.word	0x7370616c
4fc048b0:	2d2d6465 	sltiu	t5,t1,25701
4fc048b4:	3a6f6920 	xori	t7,s3,0x6920
4fc048b8:	3b642520 	xori	a0,k1,0x2520
4fc048bc:	636e6520 	.word	0x636e6520
4fc048c0:	0a64253a 	j	0x499094e8
4fc048c4:	00000000 	nop
4fc048c8:	5320524d 	beqzl	t9,0x4fc19200
4fc048cc:	74726174 	jalx	0x41c985d0
4fc048d0:	72726520 	.word	0x72726520
4fc048d4:	6f6e203a 	.word	0x6f6e203a
4fc048d8:	74732077 	jalx	0x41cc81dc
4fc048dc:	73757461 	.word	0x73757461
4fc048e0:	20736920 	addi	s3,v1,26912
4fc048e4:	0a3b6425 	j	0x48ed9094
4fc048e8:	00000000 	nop
4fc048ec:	0000002e 	.word	0x2e
4fc048f0:	656c6966 	.word	0x656c6966
4fc048f4:	6d616e20 	.word	0x6d616e20
4fc048f8:	73692065 	.word	0x73692065
4fc048fc:	0a732520 	j	0x49cc9480
4fc04900:	00000000 	nop
4fc04904:	6973756d 	.word	0x6973756d
4fc04908:	65725f63 	.word	0x65725f63
4fc0490c:	64726f63 	.word	0x64726f63
4fc04910:	253a7265 	addiu	k0,t1,29285
4fc04914:	74732078 	jalx	0x41cc81e0
4fc04918:	6761726f 	.word	0x6761726f
4fc0491c:	6f695f65 	.word	0x6f695f65
4fc04920:	0a782520 	j	0x49e09480
4fc04924:	00000000 	nop
4fc04928:	5020524d 	beqzl	at,0x4fc19260
4fc0492c:	65737561 	.word	0x65737561
4fc04930:	72726520 	.word	0x72726520
4fc04934:	6f6e203a 	.word	0x6f6e203a
4fc04938:	74732077 	jalx	0x41cc81dc
4fc0493c:	73757461 	.word	0x73757461
4fc04940:	20736920 	addi	s3,v1,26912
4fc04944:	0a3b6425 	j	0x48ed9094
4fc04948:	00000000 	nop
4fc0494c:	5220524d 	beqzl	s1,0x4fc19284
4fc04950:	6d757365 	.word	0x6d757365
4fc04954:	72652065 	.word	0x72652065
4fc04958:	6e203a72 	.word	0x6e203a72
4fc0495c:	7320776f 	.word	0x7320776f
4fc04960:	75746174 	jalx	0x45d185d0
4fc04964:	73692073 	.word	0x73692073
4fc04968:	3b642520 	xori	a0,k1,0x2520
4fc0496c:	0000000a 	movz	zero,zero,zero
4fc04970:	202c7325 	addi	t4,at,29477
4fc04974:	63617073 	.word	0x63617073
4fc04978:	656c5f65 	.word	0x656c5f65
4fc0497c:	253a7466 	addiu	k0,t1,29798
4fc04980:	69622078 	.word	0x69622078
4fc04984:	74617274 	jalx	0x4185c9d0
4fc04988:	25203a65 	addiu	zero,t1,14949
4fc0498c:	78252064 	st.b	$w1,37(a0)
4fc04990:	0000000a 	movz	zero,zero,zero
4fc04994:	0033504d 	break	0x33,0x141
4fc04998:	203a7325 	addi	k0,at,29477
4fc0499c:	65747865 	.word	0x65747865
4fc049a0:	6f69736e 	.word	0x6f69736e
4fc049a4:	203d206e 	addi	sp,at,8302
4fc049a8:	202c7325 	addi	t4,at,29477
4fc049ac:	706d6173 	.word	0x706d6173
4fc049b0:	725f656c 	.word	0x725f656c
4fc049b4:	20657461 	addi	a1,v1,29793
4fc049b8:	6425203d 	.word	0x6425203d
4fc049bc:	7062202c 	.word	0x7062202c
4fc049c0:	203d2073 	addi	sp,at,8307
4fc049c4:	202c6425 	addi	t4,at,25637
4fc049c8:	6e616863 	.word	0x6e616863
4fc049cc:	736c656e 	.word	0x736c656e
4fc049d0:	25203d20 	addiu	zero,t1,15648
4fc049d4:	00000a64 	.word	0xa64
4fc049d8:	20746547 	addi	s4,v1,25927
4fc049dc:	65657266 	.word	0x65657266
4fc049e0:	61707320 	.word	0x61707320
4fc049e4:	65206563 	.word	0x65206563
4fc049e8:	726f7272 	.word	0x726f7272
4fc049ec:	7461702d 	jalx	0x4185c0b4
4fc049f0:	6c692068 	.word	0x6c692068
4fc049f4:	6167656c 	.word	0x6167656c
4fc049f8:	73253a6c 	.word	0x73253a6c
4fc049fc:	0000000a 	movz	zero,zero,zero
4fc04a00:	00434141 	.word	0x434141
4fc04a04:	00414d57 	.word	0x414d57
4fc04a08:	203a7325 	addi	k0,at,29477
4fc04a0c:	6e65706f 	.word	0x6e65706f
4fc04a10:	72726520 	.word	0x72726520
4fc04a14:	202c726f 	addi	t4,at,29295
4fc04a18:	3d206f6e 	.word	0x3d206f6e
4fc04a1c:	2e642520 	sltiu	a0,s3,9504
4fc04a20:	0000000a 	movz	zero,zero,zero
4fc04a24:	203a7325 	addi	k0,at,29477
4fc04a28:	74697277 	jalx	0x41a5c9dc
4fc04a2c:	61662065 	.word	0x61662065
4fc04a30:	202c6c69 	addi	t4,at,27753
4fc04a34:	657a6973 	.word	0x657a6973
4fc04a38:	25203d20 	addiu	zero,t1,15648
4fc04a3c:	63202c64 	.word	0x63202c64
4fc04a40:	746e756f 	jalx	0x41b9d5bc
4fc04a44:	25203d20 	addiu	zero,t1,15648
4fc04a48:	00000a64 	.word	0xa64
4fc04a4c:	726f7473 	.word	0x726f7473
4fc04a50:	69656761 	.word	0x69656761
4fc04a54:	00632e6f 	.word	0x632e6f
4fc04a58:	203a7325 	addi	k0,at,29477
4fc04a5c:	6b656573 	.word	0x6b656573
4fc04a60:	69616620 	.word	0x69616620
4fc04a64:	77202c6c 	jalx	0x4c80b1b0
4fc04a68:	636e6568 	.word	0x636e6568
4fc04a6c:	203d2065 	addi	sp,at,8293
4fc04a70:	202c6425 	addi	t4,at,25637
4fc04a74:	7366666f 	.word	0x7366666f
4fc04a78:	3d207465 	.word	0x3d207465
4fc04a7c:	25783020 	addiu	t8,t3,12320
4fc04a80:	38302578 	xori	s0,at,0x2578
4fc04a84:	00000a78 	.word	0xa78
4fc04a88:	72636564 	.word	0x72636564
4fc04a8c:	2e747079 	sltiu	s4,s3,28793
4fc04a90:	00006f73 	tltu	zero,zero,0x1bd
4fc04a94:	72636564 	.word	0x72636564
4fc04a98:	42747079 	c0	0x747079
4fc04a9c:	00006675 	.word	0x6675
4fc04aa0:	65706f20 	.word	0x65706f20
4fc04aa4:	7325206e 	.word	0x7325206e
4fc04aa8:	6c66202c 	.word	0x6c66202c
4fc04aac:	203a6761 	addi	k0,at,26465
4fc04ab0:	202c6425 	addi	t4,at,25637
4fc04ab4:	78257830 	.word	0x78257830
4fc04ab8:	78307e7e 	.word	0x78307e7e
4fc04abc:	000a7825 	or	t7,zero,t2
4fc04ac0:	00002b77 	.word	0x2b77
4fc04ac4:	00006272 	tlt	zero,zero,0x189
4fc04ac8:	203a7325 	addi	k0,at,29477
4fc04acc:	656c6966 	.word	0x656c6966
4fc04ad0:	20732520 	addi	s3,v1,9504
4fc04ad4:	6e65706f 	.word	0x6e65706f
4fc04ad8:	61657220 	.word	0x61657220
4fc04adc:	72652064 	.word	0x72652064
4fc04ae0:	00000a72 	tlt	zero,zero,0x29
4fc04ae4:	203a7325 	addi	k0,at,29477
4fc04ae8:	656c6966 	.word	0x656c6966
4fc04aec:	706d6520 	.word	0x706d6520
4fc04af0:	000a7974 	teq	zero,t2,0x1e5
4fc04af4:	203a7325 	addi	k0,at,29477
4fc04af8:	656c6966 	.word	0x656c6966
4fc04afc:	20732520 	addi	s3,v1,9504
4fc04b00:	6e65706f 	.word	0x6e65706f
4fc04b04:	69727720 	.word	0x69727720
4fc04b08:	65206574 	.word	0x65206574
4fc04b0c:	000a7272 	tlt	zero,t2,0x1c9
4fc04b10:	203a7325 	addi	k0,at,29477
4fc04b14:	74617473 	jalx	0x4185d1cc
4fc04b18:	65207366 	.word	0x65207366
4fc04b1c:	726f7272 	.word	0x726f7272
4fc04b20:	0000000a 	movz	zero,zero,zero
4fc04b24:	7665642f 	jalx	0x499590bc
4fc04b28:	616c662f 	.word	0x616c662f
4fc04b2c:	00756873 	tltu	v1,s5,0x1a1
4fc04b30:	203a7325 	addi	k0,at,29477
4fc04b34:	6e65706f 	.word	0x6e65706f
4fc04b38:	616c6620 	.word	0x616c6620
4fc04b3c:	64206873 	.word	0x64206873
4fc04b40:	63697665 	.word	0x63697665
4fc04b44:	72652065 	.word	0x72652065
4fc04b48:	0a726f72 	j	0x49c9bdc8
4fc04b4c:	00000000 	nop
4fc04b50:	203a7325 	addi	k0,at,29477
4fc04b54:	6b736964 	.word	0x6b736964
4fc04b58:	6165725f 	.word	0x6165725f
4fc04b5c:	72652064 	.word	0x72652064
4fc04b60:	00000a72 	tlt	zero,zero,0x29
4fc04b64:	65727473 	.word	0x65727473
4fc04b68:	695f6d61 	.word	0x695f6d61
4fc04b6c:	7475706e 	jalx	0x41d5c1b8
4fc04b70:	2e6f695f 	sltiu	t7,s3,26975
4fc04b74:	00000063 	.word	0x63
4fc04b78:	203a7325 	addi	k0,at,29477
4fc04b7c:	636f6c62 	.word	0x636f6c62
4fc04b80:	6966206b 	.word	0x6966206b
4fc04b84:	7220656c 	.word	0x7220656c
4fc04b88:	0a646165 	j	0x49918594
4fc04b8c:	00000000 	nop
4fc04b90:	203a7325 	addi	k0,at,29477
4fc04b94:	6b736964 	.word	0x6b736964
4fc04b98:	6972775f 	.word	0x6972775f
4fc04b9c:	65206574 	.word	0x65206574
4fc04ba0:	000a7272 	tlt	zero,t2,0x1c9
4fc04ba4:	203a7325 	addi	k0,at,29477
4fc04ba8:	6b736964 	.word	0x6b736964
4fc04bac:	6565735f 	.word	0x6565735f
4fc04bb0:	7265206b 	.word	0x7265206b
4fc04bb4:	00000a72 	tlt	zero,zero,0x29
4fc04bb8:	203a7325 	addi	k0,at,29477
4fc04bbc:	20727265 	addi	s2,v1,29285
4fc04bc0:	6769726f 	.word	0x6769726f
4fc04bc4:	6c616e69 	.word	0x6c616e69
4fc04bc8:	25203d20 	addiu	zero,t1,15648
4fc04bcc:	00000a64 	.word	0xa64
4fc04bd0:	203a7325 	addi	k0,at,29477
4fc04bd4:	6b736964 	.word	0x6b736964
4fc04bd8:	6e616d20 	.word	0x6e616d20
4fc04bdc:	72656761 	.word	0x72656761
4fc04be0:	65706f20 	.word	0x65706f20
4fc04be4:	7265206e 	.word	0x7265206e
4fc04be8:	0a726f72 	j	0x49c9bdc8
4fc04bec:	Address 0x4fc04bec is out of bounds.


Disassembly of section .fini:

4fc04bf0 <.fini>:
4fc04bf0:	27bdffe0 	addiu	sp,sp,-32
4fc04bf4:	afbf0014 	sw	ra,20(sp)
4fc04bf8:	0ff0109d 	jal	0x4fc04274 <crt_run_dtors>
4fc04bfc:	00000000 	nop
4fc04c00:	8fbf0014 	lw	ra,20(sp)
4fc04c04:	27bd0020 	addiu	sp,sp,32
4fc04c08:	03e00008 	jr	ra
4fc04c0c:	00000000 	nop
