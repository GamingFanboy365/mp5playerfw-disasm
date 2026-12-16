# lib_applib.so
# sha256 095388f81fc8ccc3ec5d589e6ab8d65ab58142ad9c0d3cd0a83b9e5936cc9d65
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0x47400000
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  47400000  47400000  00000080  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         00016203  47400020  47400020  000000a0  2**5
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  47416224  47416224  000162a4  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        0000000c  47417000  47417000  000162c4  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  4741700c  4741700c  000162d0  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         000015bc  47417018  47417018  000162dc  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .bss          000008b0  474185d4  474185d4  00017898  2**2
#                   ALLOC
#   7 .reginfo      00000018  00000000  00000000  00017898  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   8 .pdr          00002be0  00000000  00000000  000178b0  2**2
#                   CONTENTS, READONLY
#   9 .mdebug.abi32 00000000  00000000  00000000  0001a490  2**0
#                   CONTENTS, READONLY
#  10 .debug_abbrev 00002001  00000000  00000000  0001a490  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_info   0000de98  00000000  00000000  0001c491  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_line   00003b51  00000000  00000000  0002a329  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_frame  00001e30  00000000  00000000  0002de7c  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_pubnames 000019cb  00000000  00000000  0002fcac  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_aranges 00000310  00000000  00000000  00031678  2**3
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .debug_str    00004a2a  00000000  00000000  00031988  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  17 .comment      000004b4  00000000  00000000  000363b2  2**0
#                   CONTENTS, READONLY
#  18 .debug_ranges 000003f0  00000000  00000000  00036866  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS



Disassembly of section .init:

47400000 <_init>:
47400000:	27bdffe0 	addiu	sp,sp,-32
47400004:	afbf0014 	sw	ra,20(sp)
47400008:	0dd041d0 	jal	47410740 <__do_global_ctors_aux>
4740000c:	00000000 	nop
47400010:	8fbf0014 	lw	ra,20(sp)
47400014:	27bd0020 	addiu	sp,sp,32
47400018:	03e00008 	jr	ra
4740001c:	00000000 	nop

Disassembly of section .text:

47400020 <find_by_pid>:
47400020:	3c024742 	lui	v0,0x4742
47400024:	10000005 	b	4740003c <find_by_pid+0x1c>
47400028:	8c4585d8 	lw	a1,-31272(v0)
4740002c:	8cc30000 	lw	v1,0(a2)
47400030:	10640006 	beq	v1,a0,4740004c <find_by_pid+0x2c>
47400034:	00000000 	nop
47400038:	8ca50004 	lw	a1,4(a1)
4740003c:	54a0fffb 	bnezl	a1,4740002c <find_by_pid+0xc>
47400040:	8ca60000 	lw	a2,0(a1)
47400044:	03e00008 	jr	ra
47400048:	00001021 	move	v0,zero
4740004c:	03e00008 	jr	ra
47400050:	00a01021 	move	v0,a1

47400054 <get_app_name>:
47400054:	27bdffe8 	addiu	sp,sp,-24
47400058:	afbf0010 	sw	ra,16(sp)
4740005c:	3c024742 	lui	v0,0x4742
47400060:	8c4385dc 	lw	v1,-31268(v0)
47400064:	14600005 	bnez	v1,4740007c <get_app_name+0x28>
47400068:	00002821 	move	a1,zero
4740006c:	8fbf0010 	lw	ra,16(sp)
47400070:	00a01021 	move	v0,a1
47400074:	03e00008 	jr	ra
47400078:	27bd0018 	addiu	sp,sp,24
4740007c:	0dd00008 	jal	47400020 <find_by_pid>
47400080:	00000000 	nop
47400084:	1040fff9 	beqz	v0,4740006c <get_app_name+0x18>
47400088:	00002821 	move	a1,zero
4740008c:	8c440000 	lw	a0,0(v0)
47400090:	8fbf0010 	lw	ra,16(sp)
47400094:	24850004 	addiu	a1,a0,4
47400098:	00a01021 	move	v0,a1
4740009c:	03e00008 	jr	ra
474000a0:	27bd0018 	addiu	sp,sp,24

474000a4 <app_running_list_get_this_app_info>:
474000a4:	27bdffe8 	addiu	sp,sp,-24
474000a8:	afbf0010 	sw	ra,16(sp)
474000ac:	3c024742 	lui	v0,0x4742
474000b0:	8c4385dc 	lw	v1,-31268(v0)
474000b4:	14600005 	bnez	v1,474000cc <app_running_list_get_this_app_info+0x28>
474000b8:	00002021 	move	a0,zero
474000bc:	8fbf0010 	lw	ra,16(sp)
474000c0:	00801021 	move	v0,a0
474000c4:	03e00008 	jr	ra
474000c8:	27bd0018 	addiu	sp,sp,24
474000cc:	0dd041ff 	jal	474107fc <getpid>
474000d0:	00000000 	nop
474000d4:	0dd00008 	jal	47400020 <find_by_pid>
474000d8:	00402021 	move	a0,v0
474000dc:	1040fff7 	beqz	v0,474000bc <app_running_list_get_this_app_info+0x18>
474000e0:	00002021 	move	a0,zero
474000e4:	8c440000 	lw	a0,0(v0)
474000e8:	8fbf0010 	lw	ra,16(sp)
474000ec:	00801021 	move	v0,a0
474000f0:	03e00008 	jr	ra
474000f4:	27bd0018 	addiu	sp,sp,24

474000f8 <app_running_list_set_this_app_info>:
474000f8:	27bdffe0 	addiu	sp,sp,-32
474000fc:	afb10014 	sw	s1,20(sp)
47400100:	3c024742 	lui	v0,0x4742
47400104:	afbf0018 	sw	ra,24(sp)
47400108:	afb00010 	sw	s0,16(sp)
4740010c:	8c4385dc 	lw	v1,-31268(v0)
47400110:	00808821 	move	s1,a0
47400114:	10600013 	beqz	v1,47400164 <app_running_list_set_this_app_info+0x6c>
47400118:	00001021 	move	v0,zero
4740011c:	10800012 	beqz	a0,47400168 <app_running_list_set_this_app_info+0x70>
47400120:	8fbf0018 	lw	ra,24(sp)
47400124:	0dd041ff 	jal	474107fc <getpid>
47400128:	00000000 	nop
4740012c:	0dd00008 	jal	47400020 <find_by_pid>
47400130:	00402021 	move	a0,v0
47400134:	00408021 	move	s0,v0
47400138:	1200000a 	beqz	s0,47400164 <app_running_list_set_this_app_info+0x6c>
4740013c:	00001021 	move	v0,zero
47400140:	0dd046bb 	jal	47411aec <os_sched_lock>
47400144:	00000000 	nop
47400148:	8e040000 	lw	a0,0(s0)
4740014c:	02202821 	move	a1,s1
47400150:	0dd04570 	jal	474115c0 <memcpy>
47400154:	24060a8c 	li	a2,2700
47400158:	0dd046be 	jal	47411af8 <os_sched_unlock>
4740015c:	00000000 	nop
47400160:	24020001 	li	v0,1
47400164:	8fbf0018 	lw	ra,24(sp)
47400168:	8fb10014 	lw	s1,20(sp)
4740016c:	8fb00010 	lw	s0,16(sp)
47400170:	03e00008 	jr	ra
47400174:	27bd0020 	addiu	sp,sp,32

47400178 <app_running_list_get_list>:
47400178:	3c024742 	lui	v0,0x4742
4740017c:	8c4385dc 	lw	v1,-31268(v0)
47400180:	10600003 	beqz	v1,47400190 <app_running_list_get_list+0x18>
47400184:	00001021 	move	v0,zero
47400188:	3c044742 	lui	a0,0x4742
4740018c:	8c8285d8 	lw	v0,-31272(a0)
47400190:	03e00008 	jr	ra
47400194:	00000000 	nop

47400198 <app_running_list_add>:
47400198:	27bdffd0 	addiu	sp,sp,-48
4740019c:	afb20020 	sw	s2,32(sp)
474001a0:	3c024742 	lui	v0,0x4742
474001a4:	afbf0028 	sw	ra,40(sp)
474001a8:	afb30024 	sw	s3,36(sp)
474001ac:	afb1001c 	sw	s1,28(sp)
474001b0:	afb00018 	sw	s0,24(sp)
474001b4:	8c4385dc 	lw	v1,-31268(v0)
474001b8:	00809021 	move	s2,a0
474001bc:	10600026 	beqz	v1,47400258 <app_running_list_add+0xc0>
474001c0:	00001021 	move	v0,zero
474001c4:	10800025 	beqz	a0,4740025c <app_running_list_add+0xc4>
474001c8:	8fbf0028 	lw	ra,40(sp)
474001cc:	0dd046bb 	jal	47411aec <os_sched_lock>
474001d0:	3c114742 	lui	s1,0x4742
474001d4:	8e2585d4 	lw	a1,-31276(s1)
474001d8:	8ca60000 	lw	a2,0(a1)
474001dc:	2cc4000b 	sltiu	a0,a2,11
474001e0:	10800024 	beqz	a0,47400274 <app_running_list_add+0xdc>
474001e4:	00008021 	move	s0,zero
474001e8:	02209821 	move	s3,s1
474001ec:	00a01821 	move	v1,a1
474001f0:	90690054 	lbu	t1,84(v1)
474001f4:	1120002b 	beqz	t1,474002a4 <app_running_list_add+0x10c>
474001f8:	24630001 	addiu	v1,v1,1
474001fc:	26100001 	addiu	s0,s0,1
47400200:	2a0a000a 	slti	t2,s0,10
47400204:	5540fffb 	bnezl	t2,474001f4 <app_running_list_add+0x5c>
47400208:	90690054 	lbu	t1,84(v1)
4740020c:	0dd04202 	jal	47410808 <__errno>
47400210:	00000000 	nop
47400214:	0dd041ff 	jal	474107fc <getpid>
47400218:	00408821 	move	s1,v0
4740021c:	3c0d4741 	lui	t5,0x4741
47400220:	3c0c4741 	lui	t4,0x4741
47400224:	8e250000 	lw	a1,0(s1)
47400228:	25a429b4 	addiu	a0,t5,10676
4740022c:	00403021 	move	a2,v0
47400230:	258729f4 	addiu	a3,t4,10740
47400234:	24030140 	li	v1,320
47400238:	3c0f4741 	lui	t7,0x4741
4740023c:	25ee1be8 	addiu	t6,t7,7144
47400240:	afa30010 	sw	v1,16(sp)
47400244:	0dd046c7 	jal	47411b1c <printf>
47400248:	afae0014 	sw	t6,20(sp)
4740024c:	0dd046be 	jal	47411af8 <os_sched_unlock>
47400250:	00000000 	nop
47400254:	00001021 	move	v0,zero
47400258:	8fbf0028 	lw	ra,40(sp)
4740025c:	8fb30024 	lw	s3,36(sp)
47400260:	8fb20020 	lw	s2,32(sp)
47400264:	8fb1001c 	lw	s1,28(sp)
47400268:	8fb00018 	lw	s0,24(sp)
4740026c:	03e00008 	jr	ra
47400270:	27bd0030 	addiu	sp,sp,48
47400274:	0dd04202 	jal	47410808 <__errno>
47400278:	00000000 	nop
4740027c:	0dd041ff 	jal	474107fc <getpid>
47400280:	00408021 	move	s0,v0
47400284:	3c084741 	lui	t0,0x4741
47400288:	3c074741 	lui	a3,0x4741
4740028c:	8e050000 	lw	a1,0(s0)
47400290:	25042a08 	addiu	a0,t0,10760
47400294:	00403021 	move	a2,v0
47400298:	24e729f4 	addiu	a3,a3,10740
4740029c:	1000ffe6 	b	47400238 <app_running_list_add+0xa0>
474002a0:	2403012e 	li	v1,302
474002a4:	2a0b000a 	slti	t3,s0,10
474002a8:	1160ffd8 	beqz	t3,4740020c <app_running_list_add+0x74>
474002ac:	24020a8c 	li	v0,2700
474002b0:	72021802 	mul	v1,s0,v0
474002b4:	24060a8c 	li	a2,2700
474002b8:	0065f821 	addu	ra,v1,a1
474002bc:	27e40060 	addiu	a0,ra,96
474002c0:	0dd04570 	jal	474115c0 <memcpy>
474002c4:	02402821 	move	a1,s2
474002c8:	8e7285d4 	lw	s2,-31276(s3)
474002cc:	24190001 	li	t9,1
474002d0:	0212c021 	addu	t8,s0,s2
474002d4:	8e530000 	lw	s3,0(s2)
474002d8:	a3190054 	sb	t9,84(t8)
474002dc:	8e2885d4 	lw	t0,-31276(s1)
474002e0:	26650001 	addiu	a1,s3,1
474002e4:	ae450000 	sw	a1,0(s2)
474002e8:	00003821 	move	a3,zero
474002ec:	24090001 	li	t1,1
474002f0:	25040060 	addiu	a0,t0,96
474002f4:	01001821 	move	v1,t0
474002f8:	01002821 	move	a1,t0
474002fc:	10000003 	b	4740030c <app_running_list_add+0x174>
47400300:	24060009 	li	a2,9
47400304:	04c0000d 	bltz	a2,4740033c <app_running_list_add+0x1a4>
47400308:	24840a8c 	addiu	a0,a0,2700
4740030c:	90700054 	lbu	s0,84(v1)
47400310:	24c6ffff 	addiu	a2,a2,-1
47400314:	1609fffb 	bne	s0,t1,47400304 <app_running_list_add+0x16c>
47400318:	24630001 	addiu	v1,v1,1
4740031c:	24a20004 	addiu	v0,a1,4
47400320:	aca40004 	sw	a0,4(a1)
47400324:	18e00002 	blez	a3,47400330 <app_running_list_add+0x198>
47400328:	aca00008 	sw	zero,8(a1)
4740032c:	aca20000 	sw	v0,0(a1)
47400330:	24e70001 	addiu	a3,a3,1
47400334:	1000fff3 	b	47400304 <app_running_list_add+0x16c>
47400338:	24a50008 	addiu	a1,a1,8
4740033c:	3c034742 	lui	v1,0x4742
47400340:	8c6485d8 	lw	a0,-31272(v1)
47400344:	14800002 	bnez	a0,47400350 <app_running_list_add+0x1b8>
47400348:	25060004 	addiu	a2,t0,4
4740034c:	ac6685d8 	sw	a2,-31272(v1)
47400350:	0dd046be 	jal	47411af8 <os_sched_unlock>
47400354:	00000000 	nop
47400358:	1000ffbf 	b	47400258 <app_running_list_add+0xc0>
4740035c:	24020001 	li	v0,1

47400360 <find_by_name>:
47400360:	27bdffe0 	addiu	sp,sp,-32
47400364:	afb10014 	sw	s1,20(sp)
47400368:	afbf0018 	sw	ra,24(sp)
4740036c:	afb00010 	sw	s0,16(sp)
47400370:	00808821 	move	s1,a0
47400374:	1080000d 	beqz	a0,474003ac <find_by_name+0x4c>
47400378:	00001021 	move	v0,zero
4740037c:	3c024742 	lui	v0,0x4742
47400380:	10000007 	b	474003a0 <find_by_name+0x40>
47400384:	8c5085d8 	lw	s0,-31272(v0)
47400388:	02202821 	move	a1,s1
4740038c:	0dd044ef 	jal	474113bc <strcmp>
47400390:	24840004 	addiu	a0,a0,4
47400394:	1040000a 	beqz	v0,474003c0 <find_by_name+0x60>
47400398:	02001021 	move	v0,s0
4740039c:	8e100004 	lw	s0,4(s0)
474003a0:	5600fff9 	bnezl	s0,47400388 <find_by_name+0x28>
474003a4:	8e040000 	lw	a0,0(s0)
474003a8:	00001021 	move	v0,zero
474003ac:	8fbf0018 	lw	ra,24(sp)
474003b0:	8fb10014 	lw	s1,20(sp)
474003b4:	8fb00010 	lw	s0,16(sp)
474003b8:	03e00008 	jr	ra
474003bc:	27bd0020 	addiu	sp,sp,32
474003c0:	8fbf0018 	lw	ra,24(sp)
474003c4:	8fb10014 	lw	s1,20(sp)
474003c8:	8fb00010 	lw	s0,16(sp)
474003cc:	03e00008 	jr	ra
474003d0:	27bd0020 	addiu	sp,sp,32

474003d4 <app_running_list_set_app_info>:
474003d4:	27bdffe0 	addiu	sp,sp,-32
474003d8:	afb10014 	sw	s1,20(sp)
474003dc:	afb00010 	sw	s0,16(sp)
474003e0:	3c024742 	lui	v0,0x4742
474003e4:	afbf0018 	sw	ra,24(sp)
474003e8:	8c4385dc 	lw	v1,-31268(v0)
474003ec:	00a08821 	move	s1,a1
474003f0:	00808021 	move	s0,a0
474003f4:	10600011 	beqz	v1,4740043c <app_running_list_set_app_info+0x68>
474003f8:	00001021 	move	v0,zero
474003fc:	10800010 	beqz	a0,47400440 <app_running_list_set_app_info+0x6c>
47400400:	8fbf0018 	lw	ra,24(sp)
47400404:	50a0000f 	beqzl	a1,47400444 <app_running_list_set_app_info+0x70>
47400408:	8fb10014 	lw	s1,20(sp)
4740040c:	0dd046bb 	jal	47411aec <os_sched_lock>
47400410:	00000000 	nop
47400414:	0dd000d8 	jal	47400360 <find_by_name>
47400418:	02002021 	move	a0,s0
4740041c:	02202821 	move	a1,s1
47400420:	1040000b 	beqz	v0,47400450 <app_running_list_set_app_info+0x7c>
47400424:	24060a8c 	li	a2,2700
47400428:	0dd04570 	jal	474115c0 <memcpy>
4740042c:	8c440000 	lw	a0,0(v0)
47400430:	0dd046be 	jal	47411af8 <os_sched_unlock>
47400434:	00000000 	nop
47400438:	24020001 	li	v0,1
4740043c:	8fbf0018 	lw	ra,24(sp)
47400440:	8fb10014 	lw	s1,20(sp)
47400444:	8fb00010 	lw	s0,16(sp)
47400448:	03e00008 	jr	ra
4740044c:	27bd0020 	addiu	sp,sp,32
47400450:	0dd046be 	jal	47411af8 <os_sched_unlock>
47400454:	00000000 	nop
47400458:	1000fff8 	b	4740043c <app_running_list_set_app_info+0x68>
4740045c:	00001021 	move	v0,zero

47400460 <app_running_list_get_app_info>:
47400460:	27bdffe8 	addiu	sp,sp,-24
47400464:	afbf0010 	sw	ra,16(sp)
47400468:	3c024742 	lui	v0,0x4742
4740046c:	8c4385dc 	lw	v1,-31268(v0)
47400470:	14600005 	bnez	v1,47400488 <app_running_list_get_app_info+0x28>
47400474:	00002821 	move	a1,zero
47400478:	8fbf0010 	lw	ra,16(sp)
4740047c:	00a01021 	move	v0,a1
47400480:	03e00008 	jr	ra
47400484:	27bd0018 	addiu	sp,sp,24
47400488:	0dd000d8 	jal	47400360 <find_by_name>
4740048c:	00000000 	nop
47400490:	1040fff9 	beqz	v0,47400478 <app_running_list_get_app_info+0x18>
47400494:	00002821 	move	a1,zero
47400498:	8c450000 	lw	a1,0(v0)
4740049c:	8fbf0010 	lw	ra,16(sp)
474004a0:	00a01021 	move	v0,a1
474004a4:	03e00008 	jr	ra
474004a8:	27bd0018 	addiu	sp,sp,24

474004ac <get_app_pid>:
474004ac:	27bdffe8 	addiu	sp,sp,-24
474004b0:	afbf0010 	sw	ra,16(sp)
474004b4:	3c024742 	lui	v0,0x4742
474004b8:	8c4385dc 	lw	v1,-31268(v0)
474004bc:	14600005 	bnez	v1,474004d4 <get_app_pid+0x28>
474004c0:	2405ffff 	li	a1,-1
474004c4:	8fbf0010 	lw	ra,16(sp)
474004c8:	00a01021 	move	v0,a1
474004cc:	03e00008 	jr	ra
474004d0:	27bd0018 	addiu	sp,sp,24
474004d4:	0dd000d8 	jal	47400360 <find_by_name>
474004d8:	00000000 	nop
474004dc:	1040fff9 	beqz	v0,474004c4 <get_app_pid+0x18>
474004e0:	2405ffff 	li	a1,-1
474004e4:	8c440000 	lw	a0,0(v0)
474004e8:	8fbf0010 	lw	ra,16(sp)
474004ec:	8c850000 	lw	a1,0(a0)
474004f0:	27bd0018 	addiu	sp,sp,24
474004f4:	03e00008 	jr	ra
474004f8:	00a01021 	move	v0,a1

474004fc <get_app_type>:
474004fc:	27bdffe8 	addiu	sp,sp,-24
47400500:	afb00010 	sw	s0,16(sp)
47400504:	afbf0014 	sw	ra,20(sp)
47400508:	3c024742 	lui	v0,0x4742
4740050c:	8c4385dc 	lw	v1,-31268(v0)
47400510:	00a08021 	move	s0,a1
47400514:	14600006 	bnez	v1,47400530 <get_app_type+0x34>
47400518:	00002821 	move	a1,zero
4740051c:	8fbf0014 	lw	ra,20(sp)
47400520:	8fb00010 	lw	s0,16(sp)
47400524:	00a01021 	move	v0,a1
47400528:	03e00008 	jr	ra
4740052c:	27bd0018 	addiu	sp,sp,24
47400530:	0dd000d8 	jal	47400360 <find_by_name>
47400534:	00000000 	nop
47400538:	1040fff8 	beqz	v0,4740051c <get_app_type+0x20>
4740053c:	00002821 	move	a1,zero
47400540:	8c460000 	lw	a2,0(v0)
47400544:	24050001 	li	a1,1
47400548:	8cc40068 	lw	a0,104(a2)
4740054c:	8fbf0014 	lw	ra,20(sp)
47400550:	ae040000 	sw	a0,0(s0)
47400554:	8fb00010 	lw	s0,16(sp)
47400558:	00a01021 	move	v0,a1
4740055c:	03e00008 	jr	ra
47400560:	27bd0018 	addiu	sp,sp,24

47400564 <is_app_exist>:
47400564:	27bdffe8 	addiu	sp,sp,-24
47400568:	3c024742 	lui	v0,0x4742
4740056c:	afbf0010 	sw	ra,16(sp)
47400570:	8c4385dc 	lw	v1,-31268(v0)
47400574:	14600004 	bnez	v1,47400588 <is_app_exist+0x24>
47400578:	00001021 	move	v0,zero
4740057c:	8fbf0010 	lw	ra,16(sp)
47400580:	03e00008 	jr	ra
47400584:	27bd0018 	addiu	sp,sp,24
47400588:	0dd000d8 	jal	47400360 <find_by_name>
4740058c:	00000000 	nop
47400590:	8fbf0010 	lw	ra,16(sp)
47400594:	0002102b 	sltu	v0,zero,v0
47400598:	03e00008 	jr	ra
4740059c:	27bd0018 	addiu	sp,sp,24

474005a0 <app_running_list_delete>:
474005a0:	27bdffd8 	addiu	sp,sp,-40
474005a4:	afb3001c 	sw	s3,28(sp)
474005a8:	afbf0020 	sw	ra,32(sp)
474005ac:	afb20018 	sw	s2,24(sp)
474005b0:	afb10014 	sw	s1,20(sp)
474005b4:	afb00010 	sw	s0,16(sp)
474005b8:	3c024742 	lui	v0,0x4742
474005bc:	8c4385dc 	lw	v1,-31268(v0)
474005c0:	10600038 	beqz	v1,474006a4 <app_running_list_delete+0x104>
474005c4:	00809821 	move	s3,a0
474005c8:	10800037 	beqz	a0,474006a8 <app_running_list_delete+0x108>
474005cc:	8fbf0020 	lw	ra,32(sp)
474005d0:	0dd046bb 	jal	47411aec <os_sched_lock>
474005d4:	00008821 	move	s1,zero
474005d8:	3c124742 	lui	s2,0x4742
474005dc:	10000005 	b	474005f4 <app_running_list_delete+0x54>
474005e0:	00008021 	move	s0,zero
474005e4:	26310001 	addiu	s1,s1,1
474005e8:	2a25000a 	slti	a1,s1,10
474005ec:	10a0002b 	beqz	a1,4740069c <app_running_list_delete+0xfc>
474005f0:	00000000 	nop
474005f4:	8e4885d4 	lw	t0,-31276(s2)
474005f8:	02602821 	move	a1,s3
474005fc:	02283821 	addu	a3,s1,t0
47400600:	90e60054 	lbu	a2,84(a3)
47400604:	02082021 	addu	a0,s0,t0
47400608:	24840064 	addiu	a0,a0,100
4740060c:	10c0fff5 	beqz	a2,474005e4 <app_running_list_delete+0x44>
47400610:	26100a8c 	addiu	s0,s0,2700
47400614:	0dd044ef 	jal	474113bc <strcmp>
47400618:	00000000 	nop
4740061c:	5440fff2 	bnezl	v0,474005e8 <app_running_list_delete+0x48>
47400620:	26310001 	addiu	s1,s1,1
47400624:	2a29000a 	slti	t1,s1,10
47400628:	1120001c 	beqz	t1,4740069c <app_running_list_delete+0xfc>
4740062c:	8e4e85d4 	lw	t6,-31276(s2)
47400630:	00003821 	move	a3,zero
47400634:	022e6821 	addu	t5,s1,t6
47400638:	a1a00054 	sb	zero,84(t5)
4740063c:	8e4a85d4 	lw	t2,-31276(s2)
47400640:	24080001 	li	t0,1
47400644:	8d4c0000 	lw	t4,0(t2)
47400648:	01402021 	move	a0,t2
4740064c:	258bffff 	addiu	t3,t4,-1
47400650:	25430060 	addiu	v1,t2,96
47400654:	01402821 	move	a1,t2
47400658:	24060009 	li	a2,9
4740065c:	10000003 	b	4740066c <app_running_list_delete+0xcc>
47400660:	ad4b0000 	sw	t3,0(t2)
47400664:	04c0000d 	bltz	a2,4740069c <app_running_list_delete+0xfc>
47400668:	24630a8c 	addiu	v1,v1,2700
4740066c:	908f0054 	lbu	t7,84(a0)
47400670:	24c6ffff 	addiu	a2,a2,-1
47400674:	15e8fffb 	bne	t7,t0,47400664 <app_running_list_delete+0xc4>
47400678:	24840001 	addiu	a0,a0,1
4740067c:	24a20004 	addiu	v0,a1,4
47400680:	aca30004 	sw	v1,4(a1)
47400684:	18e00002 	blez	a3,47400690 <app_running_list_delete+0xf0>
47400688:	aca00008 	sw	zero,8(a1)
4740068c:	aca20000 	sw	v0,0(a1)
47400690:	24e70001 	addiu	a3,a3,1
47400694:	1000fff3 	b	47400664 <app_running_list_delete+0xc4>
47400698:	24a50008 	addiu	a1,a1,8
4740069c:	0dd046be 	jal	47411af8 <os_sched_unlock>
474006a0:	00000000 	nop
474006a4:	8fbf0020 	lw	ra,32(sp)
474006a8:	8fb3001c 	lw	s3,28(sp)
474006ac:	8fb20018 	lw	s2,24(sp)
474006b0:	8fb10014 	lw	s1,20(sp)
474006b4:	8fb00010 	lw	s0,16(sp)
474006b8:	00001021 	move	v0,zero
474006bc:	03e00008 	jr	ra
474006c0:	27bd0028 	addiu	sp,sp,40

474006c4 <print_app_running_list>:
474006c4:	03e00008 	jr	ra
474006c8:	00000000 	nop

474006cc <app_running_list_init>:
474006cc:	27bdffc8 	addiu	sp,sp,-56
474006d0:	afb3002c 	sw	s3,44(sp)
474006d4:	afb00020 	sw	s0,32(sp)
474006d8:	afbf0034 	sw	ra,52(sp)
474006dc:	afb40030 	sw	s4,48(sp)
474006e0:	afb20028 	sw	s2,40(sp)
474006e4:	afb10024 	sw	s1,36(sp)
474006e8:	3c134742 	lui	s3,0x4742
474006ec:	8e6385dc 	lw	v1,-31268(s3)
474006f0:	24020001 	li	v0,1
474006f4:	00008021 	move	s0,zero
474006f8:	10620026 	beq	v1,v0,47400794 <app_running_list_init+0xc8>
474006fc:	00002021 	move	a0,zero
47400700:	3c044741 	lui	a0,0x4741
47400704:	24942a48 	addiu	s4,a0,10824
47400708:	02802021 	move	a0,s4
4740070c:	24050002 	li	a1,2
47400710:	0dd0421d 	jal	47410874 <shm_open>
47400714:	240601b6 	li	a2,438
47400718:	0440002a 	bltz	v0,474007c4 <app_running_list_init+0xf8>
4740071c:	00408821 	move	s1,v0
47400720:	00002021 	move	a0,zero
47400724:	240569d8 	li	a1,27096
47400728:	00006021 	move	t4,zero
4740072c:	00005821 	move	t3,zero
47400730:	24060003 	li	a2,3
47400734:	24070001 	li	a3,1
47400738:	afb10010 	sw	s1,16(sp)
4740073c:	afac0018 	sw	t4,24(sp)
47400740:	afab001c 	sw	t3,28(sp)
47400744:	0dd046dc 	jal	47411b70 <sys_mmap>
47400748:	3c124742 	lui	s2,0x4742
4740074c:	2405ffff 	li	a1,-1
47400750:	00402021 	move	a0,v0
47400754:	10450027 	beq	v0,a1,474007f4 <app_running_list_init+0x128>
47400758:	ae4285d4 	sw	v0,-31276(s2)
4740075c:	24140001 	li	s4,1
47400760:	1214003b 	beq	s0,s4,47400850 <app_running_list_init+0x184>
47400764:	00002821 	move	a1,zero
47400768:	8e4385d4 	lw	v1,-31276(s2)
4740076c:	8c720000 	lw	s2,0(v1)
47400770:	56400011 	bnezl	s2,474007b8 <app_running_list_init+0xec>
47400774:	24630004 	addiu	v1,v1,4
47400778:	3c1f4742 	lui	ra,0x4742
4740077c:	afe085d8 	sw	zero,-31272(ra)
47400780:	3c044741 	lui	a0,0x4741
47400784:	ac917018 	sw	s1,28696(a0)
47400788:	24110001 	li	s1,1
4740078c:	ae7185dc 	sw	s1,-31268(s3)
47400790:	24040001 	li	a0,1
47400794:	8fbf0034 	lw	ra,52(sp)
47400798:	8fb40030 	lw	s4,48(sp)
4740079c:	8fb3002c 	lw	s3,44(sp)
474007a0:	8fb20028 	lw	s2,40(sp)
474007a4:	8fb10024 	lw	s1,36(sp)
474007a8:	8fb00020 	lw	s0,32(sp)
474007ac:	00801021 	move	v0,a0
474007b0:	03e00008 	jr	ra
474007b4:	27bd0038 	addiu	sp,sp,56
474007b8:	3c024742 	lui	v0,0x4742
474007bc:	1000fff0 	b	47400780 <app_running_list_init+0xb4>
474007c0:	ac4385d8 	sw	v1,-31272(v0)
474007c4:	02802021 	move	a0,s4
474007c8:	24050202 	li	a1,514
474007cc:	0dd0421d 	jal	47410874 <shm_open>
474007d0:	240601b6 	li	a2,438
474007d4:	04400022 	bltz	v0,47400860 <app_running_list_init+0x194>
474007d8:	00408821 	move	s1,v0
474007dc:	00402021 	move	a0,v0
474007e0:	240669d8 	li	a2,27096
474007e4:	0dd046d6 	jal	47411b58 <sys_ftruncate>
474007e8:	00003821 	move	a3,zero
474007ec:	1000ffcc 	b	47400720 <app_running_list_init+0x54>
474007f0:	24100001 	li	s0,1
474007f4:	0dd04202 	jal	47410808 <__errno>
474007f8:	241301f8 	li	s3,504
474007fc:	0dd041ff 	jal	474107fc <getpid>
47400800:	00408021 	move	s0,v0
47400804:	8e050000 	lw	a1,0(s0)
47400808:	3c194741 	lui	t9,0x4741
4740080c:	3c184741 	lui	t8,0x4741
47400810:	3c0f4741 	lui	t7,0x4741
47400814:	27242a60 	addiu	a0,t9,10848
47400818:	25ee1c00 	addiu	t6,t7,7168
4740081c:	00403021 	move	a2,v0
47400820:	270729f4 	addiu	a3,t8,10740
47400824:	afae0014 	sw	t6,20(sp)
47400828:	afb30010 	sw	s3,16(sp)
4740082c:	0dd046c7 	jal	47411b1c <printf>
47400830:	afb40018 	sw	s4,24(sp)
47400834:	0dd0422c 	jal	474108b0 <close>
47400838:	02202021 	move	a0,s1
4740083c:	3c0d4742 	lui	t5,0x4742
47400840:	00002021 	move	a0,zero
47400844:	ae4085d4 	sw	zero,-31276(s2)
47400848:	1000ffd2 	b	47400794 <app_running_list_init+0xc8>
4740084c:	ada085d8 	sw	zero,-31272(t5)
47400850:	0dd045f0 	jal	474117c0 <memset>
47400854:	240669d8 	li	a2,27096
47400858:	1000ffc4 	b	4740076c <app_running_list_init+0xa0>
4740085c:	8e4385d4 	lw	v1,-31276(s2)
47400860:	0dd04202 	jal	47410808 <__errno>
47400864:	00000000 	nop
47400868:	0dd041ff 	jal	474107fc <getpid>
4740086c:	00408021 	move	s0,v0
47400870:	8e050000 	lw	a1,0(s0)
47400874:	3c064741 	lui	a2,0x4741
47400878:	3c094741 	lui	t1,0x4741
4740087c:	3c074741 	lui	a3,0x4741
47400880:	24c42a98 	addiu	a0,a2,10904
47400884:	240a01e1 	li	t2,481
47400888:	25281c00 	addiu	t0,t1,7168
4740088c:	00403021 	move	a2,v0
47400890:	24e729f4 	addiu	a3,a3,10740
47400894:	afaa0010 	sw	t2,16(sp)
47400898:	afa80014 	sw	t0,20(sp)
4740089c:	0dd046c7 	jal	47411b1c <printf>
474008a0:	afb40018 	sw	s4,24(sp)
474008a4:	1000ffbb 	b	47400794 <app_running_list_init+0xc8>
474008a8:	00002021 	move	a0,zero

474008ac <app_running_list_deinit>:
474008ac:	27bdffe0 	addiu	sp,sp,-32
474008b0:	afb10014 	sw	s1,20(sp)
474008b4:	3c114742 	lui	s1,0x4742
474008b8:	8e2285dc 	lw	v0,-31268(s1)
474008bc:	afb00010 	sw	s0,16(sp)
474008c0:	afbf0018 	sw	ra,24(sp)
474008c4:	3c104741 	lui	s0,0x4741
474008c8:	1040000e 	beqz	v0,47400904 <app_running_list_deinit+0x58>
474008cc:	00001821 	move	v1,zero
474008d0:	8e037018 	lw	v1,28696(s0)
474008d4:	18600005 	blez	v1,474008ec <app_running_list_deinit+0x40>
474008d8:	00602021 	move	a0,v1
474008dc:	0dd0422c 	jal	474108b0 <close>
474008e0:	00000000 	nop
474008e4:	2404ffff 	li	a0,-1
474008e8:	ae047018 	sw	a0,28696(s0)
474008ec:	3c064742 	lui	a2,0x4742
474008f0:	3c054742 	lui	a1,0x4742
474008f4:	acc085d8 	sw	zero,-31272(a2)
474008f8:	aca085d4 	sw	zero,-31276(a1)
474008fc:	ae2085dc 	sw	zero,-31268(s1)
47400900:	24030001 	li	v1,1
47400904:	8fbf0018 	lw	ra,24(sp)
47400908:	8fb10014 	lw	s1,20(sp)
4740090c:	8fb00010 	lw	s0,16(sp)
47400910:	00601021 	move	v0,v1
47400914:	03e00008 	jr	ra
47400918:	27bd0020 	addiu	sp,sp,32

4740091c <stop_timer>:
4740091c:	27bdffe8 	addiu	sp,sp,-24
47400920:	afb00010 	sw	s0,16(sp)
47400924:	afbf0014 	sw	ra,20(sp)
47400928:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740092c:	00808021 	move	s0,a0
47400930:	1040000b 	beqz	v0,47400960 <stop_timer+0x44>
47400934:	00001821 	move	v1,zero
47400938:	3c044742 	lui	a0,0x4742
4740093c:	10000004 	b	47400950 <stop_timer+0x34>
47400940:	8c8385e0 	lw	v1,-31264(a0)
47400944:	10b0000b 	beq	a1,s0,47400974 <stop_timer+0x58>
47400948:	24040001 	li	a0,1
4740094c:	8c63001c 	lw	v1,28(v1)
47400950:	5460fffc 	bnezl	v1,47400944 <stop_timer+0x28>
47400954:	8c650000 	lw	a1,0(v1)
47400958:	00002021 	move	a0,zero
4740095c:	00801821 	move	v1,a0
47400960:	8fbf0014 	lw	ra,20(sp)
47400964:	8fb00010 	lw	s0,16(sp)
47400968:	00601021 	move	v0,v1
4740096c:	03e00008 	jr	ra
47400970:	27bd0018 	addiu	sp,sp,24
47400974:	24020001 	li	v0,1
47400978:	ac620018 	sw	v0,24(v1)
4740097c:	1000fff8 	b	47400960 <stop_timer+0x44>
47400980:	00801821 	move	v1,a0

47400984 <stop_inner_timer>:
47400984:	27bdffe8 	addiu	sp,sp,-24
47400988:	afb00010 	sw	s0,16(sp)
4740098c:	afbf0014 	sw	ra,20(sp)
47400990:	0dd0056a 	jal	474015a8 <is_applib_inited>
47400994:	00808021 	move	s0,a0
47400998:	1040000b 	beqz	v0,474009c8 <stop_inner_timer+0x44>
4740099c:	00001821 	move	v1,zero
474009a0:	3c044742 	lui	a0,0x4742
474009a4:	10000004 	b	474009b8 <stop_inner_timer+0x34>
474009a8:	8c8385e4 	lw	v1,-31260(a0)
474009ac:	10b0000b 	beq	a1,s0,474009dc <stop_inner_timer+0x58>
474009b0:	24040001 	li	a0,1
474009b4:	8c63001c 	lw	v1,28(v1)
474009b8:	5460fffc 	bnezl	v1,474009ac <stop_inner_timer+0x28>
474009bc:	8c650000 	lw	a1,0(v1)
474009c0:	00002021 	move	a0,zero
474009c4:	00801821 	move	v1,a0
474009c8:	8fbf0014 	lw	ra,20(sp)
474009cc:	8fb00010 	lw	s0,16(sp)
474009d0:	00601021 	move	v0,v1
474009d4:	03e00008 	jr	ra
474009d8:	27bd0018 	addiu	sp,sp,24
474009dc:	24020001 	li	v0,1
474009e0:	ac620018 	sw	v0,24(v1)
474009e4:	1000fff8 	b	474009c8 <stop_inner_timer+0x44>
474009e8:	00801821 	move	v1,a0

474009ec <kill_timer>:
474009ec:	27bdffe8 	addiu	sp,sp,-24
474009f0:	afb00010 	sw	s0,16(sp)
474009f4:	afbf0014 	sw	ra,20(sp)
474009f8:	0dd0056a 	jal	474015a8 <is_applib_inited>
474009fc:	00808021 	move	s0,a0
47400a00:	1040000b 	beqz	v0,47400a30 <kill_timer+0x44>
47400a04:	00001821 	move	v1,zero
47400a08:	3c044742 	lui	a0,0x4742
47400a0c:	10000004 	b	47400a20 <kill_timer+0x34>
47400a10:	8c8385e0 	lw	v1,-31264(a0)
47400a14:	10b0000b 	beq	a1,s0,47400a44 <kill_timer+0x58>
47400a18:	24040001 	li	a0,1
47400a1c:	8c63001c 	lw	v1,28(v1)
47400a20:	5460fffc 	bnezl	v1,47400a14 <kill_timer+0x28>
47400a24:	8c650000 	lw	a1,0(v1)
47400a28:	00002021 	move	a0,zero
47400a2c:	00801821 	move	v1,a0
47400a30:	8fbf0014 	lw	ra,20(sp)
47400a34:	8fb00010 	lw	s0,16(sp)
47400a38:	00601021 	move	v0,v1
47400a3c:	03e00008 	jr	ra
47400a40:	27bd0018 	addiu	sp,sp,24
47400a44:	24020002 	li	v0,2
47400a48:	ac620018 	sw	v0,24(v1)
47400a4c:	1000fff8 	b	47400a30 <kill_timer+0x44>
47400a50:	00801821 	move	v1,a0

47400a54 <kill_inner_timer>:
47400a54:	27bdffe8 	addiu	sp,sp,-24
47400a58:	afb00010 	sw	s0,16(sp)
47400a5c:	afbf0014 	sw	ra,20(sp)
47400a60:	0dd0056a 	jal	474015a8 <is_applib_inited>
47400a64:	00808021 	move	s0,a0
47400a68:	1040000b 	beqz	v0,47400a98 <kill_inner_timer+0x44>
47400a6c:	00001821 	move	v1,zero
47400a70:	3c044742 	lui	a0,0x4742
47400a74:	10000004 	b	47400a88 <kill_inner_timer+0x34>
47400a78:	8c8385e4 	lw	v1,-31260(a0)
47400a7c:	10b0000b 	beq	a1,s0,47400aac <kill_inner_timer+0x58>
47400a80:	24040001 	li	a0,1
47400a84:	8c63001c 	lw	v1,28(v1)
47400a88:	5460fffc 	bnezl	v1,47400a7c <kill_inner_timer+0x28>
47400a8c:	8c650000 	lw	a1,0(v1)
47400a90:	00002021 	move	a0,zero
47400a94:	00801821 	move	v1,a0
47400a98:	8fbf0014 	lw	ra,20(sp)
47400a9c:	8fb00010 	lw	s0,16(sp)
47400aa0:	00601021 	move	v0,v1
47400aa4:	03e00008 	jr	ra
47400aa8:	27bd0018 	addiu	sp,sp,24
47400aac:	24020002 	li	v0,2
47400ab0:	ac620018 	sw	v0,24(v1)
47400ab4:	1000fff8 	b	47400a98 <kill_inner_timer+0x44>
47400ab8:	00801821 	move	v1,a0

47400abc <kill_timers>:
47400abc:	27bdffe8 	addiu	sp,sp,-24
47400ac0:	afbf0010 	sw	ra,16(sp)
47400ac4:	0dd0056a 	jal	474015a8 <is_applib_inited>
47400ac8:	00000000 	nop
47400acc:	1040000b 	beqz	v0,47400afc <kill_timers+0x40>
47400ad0:	8fbf0010 	lw	ra,16(sp)
47400ad4:	3c024742 	lui	v0,0x4742
47400ad8:	8c4285e0 	lw	v0,-31264(v0)
47400adc:	10400007 	beqz	v0,47400afc <kill_timers+0x40>
47400ae0:	00000000 	nop
47400ae4:	24030002 	li	v1,2
47400ae8:	ac430018 	sw	v1,24(v0)
47400aec:	8c42001c 	lw	v0,28(v0)
47400af0:	5440fffe 	bnezl	v0,47400aec <kill_timers+0x30>
47400af4:	ac430018 	sw	v1,24(v0)
47400af8:	8fbf0010 	lw	ra,16(sp)
47400afc:	03e00008 	jr	ra
47400b00:	27bd0018 	addiu	sp,sp,24

47400b04 <kill_inner_timers>:
47400b04:	27bdffe8 	addiu	sp,sp,-24
47400b08:	afbf0010 	sw	ra,16(sp)
47400b0c:	0dd0056a 	jal	474015a8 <is_applib_inited>
47400b10:	00000000 	nop
47400b14:	1040000b 	beqz	v0,47400b44 <kill_inner_timers+0x40>
47400b18:	8fbf0010 	lw	ra,16(sp)
47400b1c:	3c024742 	lui	v0,0x4742
47400b20:	8c4285e4 	lw	v0,-31260(v0)
47400b24:	10400007 	beqz	v0,47400b44 <kill_inner_timers+0x40>
47400b28:	00000000 	nop
47400b2c:	24030002 	li	v1,2
47400b30:	ac430018 	sw	v1,24(v0)
47400b34:	8c42001c 	lw	v0,28(v0)
47400b38:	5440fffe 	bnezl	v0,47400b34 <kill_inner_timers+0x30>
47400b3c:	ac430018 	sw	v1,24(v0)
47400b40:	8fbf0010 	lw	ra,16(sp)
47400b44:	03e00008 	jr	ra
47400b48:	27bd0018 	addiu	sp,sp,24

47400b4c <get_tick_time_ms>:
47400b4c:	09d046ee 	j	47411bb8 <get_ab_timer>
47400b50:	00000000 	nop

47400b54 <restart_inner_timer>:
47400b54:	27bdffe0 	addiu	sp,sp,-32
47400b58:	afb10014 	sw	s1,20(sp)
47400b5c:	afbf0018 	sw	ra,24(sp)
47400b60:	afb00010 	sw	s0,16(sp)
47400b64:	0dd0056a 	jal	474015a8 <is_applib_inited>
47400b68:	00808821 	move	s1,a0
47400b6c:	1040000b 	beqz	v0,47400b9c <restart_inner_timer+0x48>
47400b70:	00001821 	move	v1,zero
47400b74:	3c044742 	lui	a0,0x4742
47400b78:	10000004 	b	47400b8c <restart_inner_timer+0x38>
47400b7c:	8c9085e4 	lw	s0,-31260(a0)
47400b80:	10b1000c 	beq	a1,s1,47400bb4 <restart_inner_timer+0x60>
47400b84:	00000000 	nop
47400b88:	8e10001c 	lw	s0,28(s0)
47400b8c:	5600fffc 	bnezl	s0,47400b80 <restart_inner_timer+0x2c>
47400b90:	8e050000 	lw	a1,0(s0)
47400b94:	00002021 	move	a0,zero
47400b98:	00801821 	move	v1,a0
47400b9c:	8fbf0018 	lw	ra,24(sp)
47400ba0:	8fb10014 	lw	s1,20(sp)
47400ba4:	8fb00010 	lw	s0,16(sp)
47400ba8:	00601021 	move	v0,v1
47400bac:	03e00008 	jr	ra
47400bb0:	27bd0020 	addiu	sp,sp,32
47400bb4:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
47400bb8:	ae000018 	sw	zero,24(s0)
47400bbc:	8e030004 	lw	v1,4(s0)
47400bc0:	24040001 	li	a0,1
47400bc4:	00431021 	addu	v0,v0,v1
47400bc8:	00801821 	move	v1,a0
47400bcc:	1000fff3 	b	47400b9c <restart_inner_timer+0x48>
47400bd0:	ae020008 	sw	v0,8(s0)

47400bd4 <restart_timer>:
47400bd4:	27bdffe0 	addiu	sp,sp,-32
47400bd8:	afb10014 	sw	s1,20(sp)
47400bdc:	afbf0018 	sw	ra,24(sp)
47400be0:	afb00010 	sw	s0,16(sp)
47400be4:	0dd0056a 	jal	474015a8 <is_applib_inited>
47400be8:	00808821 	move	s1,a0
47400bec:	1040000b 	beqz	v0,47400c1c <restart_timer+0x48>
47400bf0:	00001821 	move	v1,zero
47400bf4:	3c044742 	lui	a0,0x4742
47400bf8:	10000004 	b	47400c0c <restart_timer+0x38>
47400bfc:	8c9085e0 	lw	s0,-31264(a0)
47400c00:	10b1000c 	beq	a1,s1,47400c34 <restart_timer+0x60>
47400c04:	00000000 	nop
47400c08:	8e10001c 	lw	s0,28(s0)
47400c0c:	5600fffc 	bnezl	s0,47400c00 <restart_timer+0x2c>
47400c10:	8e050000 	lw	a1,0(s0)
47400c14:	00002021 	move	a0,zero
47400c18:	00801821 	move	v1,a0
47400c1c:	8fbf0018 	lw	ra,24(sp)
47400c20:	8fb10014 	lw	s1,20(sp)
47400c24:	8fb00010 	lw	s0,16(sp)
47400c28:	00601021 	move	v0,v1
47400c2c:	03e00008 	jr	ra
47400c30:	27bd0020 	addiu	sp,sp,32
47400c34:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
47400c38:	ae000018 	sw	zero,24(s0)
47400c3c:	8e030004 	lw	v1,4(s0)
47400c40:	24040001 	li	a0,1
47400c44:	00431021 	addu	v0,v0,v1
47400c48:	00801821 	move	v1,a0
47400c4c:	1000fff3 	b	47400c1c <restart_timer+0x48>
47400c50:	ae020008 	sw	v0,8(s0)

47400c54 <modify_inner_timer>:
47400c54:	27bdffe0 	addiu	sp,sp,-32
47400c58:	afb20018 	sw	s2,24(sp)
47400c5c:	afb10014 	sw	s1,20(sp)
47400c60:	afbf001c 	sw	ra,28(sp)
47400c64:	afb00010 	sw	s0,16(sp)
47400c68:	00809021 	move	s2,a0
47400c6c:	0dd0056a 	jal	474015a8 <is_applib_inited>
47400c70:	00a08821 	move	s1,a1
47400c74:	1040000c 	beqz	v0,47400ca8 <modify_inner_timer+0x54>
47400c78:	00001821 	move	v1,zero
47400c7c:	3c024742 	lui	v0,0x4742
47400c80:	12200009 	beqz	s1,47400ca8 <modify_inner_timer+0x54>
47400c84:	8c4285e4 	lw	v0,-31260(v0)
47400c88:	10000004 	b	47400c9c <modify_inner_timer+0x48>
47400c8c:	00408021 	move	s0,v0
47400c90:	1072000c 	beq	v1,s2,47400cc4 <modify_inner_timer+0x70>
47400c94:	00000000 	nop
47400c98:	8e10001c 	lw	s0,28(s0)
47400c9c:	5600fffc 	bnezl	s0,47400c90 <modify_inner_timer+0x3c>
47400ca0:	8e030000 	lw	v1,0(s0)
47400ca4:	00001821 	move	v1,zero
47400ca8:	8fbf001c 	lw	ra,28(sp)
47400cac:	8fb20018 	lw	s2,24(sp)
47400cb0:	8fb10014 	lw	s1,20(sp)
47400cb4:	8fb00010 	lw	s0,16(sp)
47400cb8:	00601021 	move	v0,v1
47400cbc:	03e00008 	jr	ra
47400cc0:	27bd0020 	addiu	sp,sp,32
47400cc4:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
47400cc8:	ae110004 	sw	s1,4(s0)
47400ccc:	00512021 	addu	a0,v0,s1
47400cd0:	24030001 	li	v1,1
47400cd4:	1000fff4 	b	47400ca8 <modify_inner_timer+0x54>
47400cd8:	ae040008 	sw	a0,8(s0)

47400cdc <modify_timer>:
47400cdc:	27bdffe0 	addiu	sp,sp,-32
47400ce0:	afb20018 	sw	s2,24(sp)
47400ce4:	afb10014 	sw	s1,20(sp)
47400ce8:	afbf001c 	sw	ra,28(sp)
47400cec:	afb00010 	sw	s0,16(sp)
47400cf0:	00809021 	move	s2,a0
47400cf4:	0dd0056a 	jal	474015a8 <is_applib_inited>
47400cf8:	00a08821 	move	s1,a1
47400cfc:	1040000c 	beqz	v0,47400d30 <modify_timer+0x54>
47400d00:	00001821 	move	v1,zero
47400d04:	3c024742 	lui	v0,0x4742
47400d08:	12200009 	beqz	s1,47400d30 <modify_timer+0x54>
47400d0c:	8c4285e0 	lw	v0,-31264(v0)
47400d10:	10000004 	b	47400d24 <modify_timer+0x48>
47400d14:	00408021 	move	s0,v0
47400d18:	1072000c 	beq	v1,s2,47400d4c <modify_timer+0x70>
47400d1c:	00000000 	nop
47400d20:	8e10001c 	lw	s0,28(s0)
47400d24:	5600fffc 	bnezl	s0,47400d18 <modify_timer+0x3c>
47400d28:	8e030000 	lw	v1,0(s0)
47400d2c:	00001821 	move	v1,zero
47400d30:	8fbf001c 	lw	ra,28(sp)
47400d34:	8fb20018 	lw	s2,24(sp)
47400d38:	8fb10014 	lw	s1,20(sp)
47400d3c:	8fb00010 	lw	s0,16(sp)
47400d40:	00601021 	move	v0,v1
47400d44:	03e00008 	jr	ra
47400d48:	27bd0020 	addiu	sp,sp,32
47400d4c:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
47400d50:	ae110004 	sw	s1,4(s0)
47400d54:	00512021 	addu	a0,v0,s1
47400d58:	24030001 	li	v1,1
47400d5c:	1000fff4 	b	47400d30 <modify_timer+0x54>
47400d60:	ae040008 	sw	a0,8(s0)

47400d64 <set_inner_single_shot_timer>:
47400d64:	27bdffd0 	addiu	sp,sp,-48
47400d68:	afb40028 	sw	s4,40(sp)
47400d6c:	afb20020 	sw	s2,32(sp)
47400d70:	afb1001c 	sw	s1,28(sp)
47400d74:	afbf002c 	sw	ra,44(sp)
47400d78:	afb30024 	sw	s3,36(sp)
47400d7c:	afb00018 	sw	s0,24(sp)
47400d80:	00a09021 	move	s2,a1
47400d84:	00c0a021 	move	s4,a2
47400d88:	0dd0056a 	jal	474015a8 <is_applib_inited>
47400d8c:	00808821 	move	s1,a0
47400d90:	10400007 	beqz	v0,47400db0 <set_inner_single_shot_timer+0x4c>
47400d94:	2403ffff 	li	v1,-1
47400d98:	3c134742 	lui	s3,0x4742
47400d9c:	12400003 	beqz	s2,47400dac <set_inner_single_shot_timer+0x48>
47400da0:	2402ffff 	li	v0,-1
47400da4:	1620000b 	bnez	s1,47400dd4 <set_inner_single_shot_timer+0x70>
47400da8:	24040020 	li	a0,32
47400dac:	00401821 	move	v1,v0
47400db0:	8fbf002c 	lw	ra,44(sp)
47400db4:	8fb40028 	lw	s4,40(sp)
47400db8:	8fb30024 	lw	s3,36(sp)
47400dbc:	8fb20020 	lw	s2,32(sp)
47400dc0:	8fb1001c 	lw	s1,28(sp)
47400dc4:	8fb00018 	lw	s0,24(sp)
47400dc8:	00601021 	move	v0,v1
47400dcc:	03e00008 	jr	ra
47400dd0:	27bd0030 	addiu	sp,sp,48
47400dd4:	0dd046ca 	jal	47411b28 <malloc>
47400dd8:	00000000 	nop
47400ddc:	00408021 	move	s0,v0
47400de0:	10400015 	beqz	v0,47400e38 <set_inner_single_shot_timer+0xd4>
47400de4:	3c044741 	lui	a0,0x4741
47400de8:	8c8b701c 	lw	t3,28700(a0)
47400dec:	ac510004 	sw	s1,4(v0)
47400df0:	256a0001 	addiu	t2,t3,1
47400df4:	ac4b0000 	sw	t3,0(v0)
47400df8:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
47400dfc:	ac8a701c 	sw	t2,28700(a0)
47400e00:	00514821 	addu	t1,v0,s1
47400e04:	24060001 	li	a2,1
47400e08:	ae090008 	sw	t1,8(s0)
47400e0c:	ae060014 	sw	a2,20(s0)
47400e10:	ae14000c 	sw	s4,12(s0)
47400e14:	ae120010 	sw	s2,16(s0)
47400e18:	0dd046bb 	jal	47411aec <os_sched_lock>
47400e1c:	ae000018 	sw	zero,24(s0)
47400e20:	8e6585e4 	lw	a1,-31260(s3)
47400e24:	ae05001c 	sw	a1,28(s0)
47400e28:	0dd046be 	jal	47411af8 <os_sched_unlock>
47400e2c:	ae7085e4 	sw	s0,-31260(s3)
47400e30:	1000ffde 	b	47400dac <set_inner_single_shot_timer+0x48>
47400e34:	8e020000 	lw	v0,0(s0)
47400e38:	0dd04202 	jal	47410808 <__errno>
47400e3c:	00000000 	nop
47400e40:	0dd041ff 	jal	474107fc <getpid>
47400e44:	00408021 	move	s0,v0
47400e48:	8e050000 	lw	a1,0(s0)
47400e4c:	3c034741 	lui	v1,0x4741
47400e50:	3c044741 	lui	a0,0x4741
47400e54:	3c074741 	lui	a3,0x4741
47400e58:	00403021 	move	a2,v0
47400e5c:	24080113 	li	t0,275
47400e60:	24621c18 	addiu	v0,v1,7192
47400e64:	24842adc 	addiu	a0,a0,10972
47400e68:	24e72b10 	addiu	a3,a3,11024
47400e6c:	afa80010 	sw	t0,16(sp)
47400e70:	0dd046c7 	jal	47411b1c <printf>
47400e74:	afa20014 	sw	v0,20(sp)
47400e78:	1000ffcc 	b	47400dac <set_inner_single_shot_timer+0x48>
47400e7c:	2402ffff 	li	v0,-1

47400e80 <set_single_shot_timer>:
47400e80:	27bdffd0 	addiu	sp,sp,-48
47400e84:	afb40028 	sw	s4,40(sp)
47400e88:	afb20020 	sw	s2,32(sp)
47400e8c:	afb1001c 	sw	s1,28(sp)
47400e90:	afbf002c 	sw	ra,44(sp)
47400e94:	afb30024 	sw	s3,36(sp)
47400e98:	afb00018 	sw	s0,24(sp)
47400e9c:	00a09021 	move	s2,a1
47400ea0:	00c0a021 	move	s4,a2
47400ea4:	0dd0056a 	jal	474015a8 <is_applib_inited>
47400ea8:	00808821 	move	s1,a0
47400eac:	10400007 	beqz	v0,47400ecc <set_single_shot_timer+0x4c>
47400eb0:	2403ffff 	li	v1,-1
47400eb4:	3c134742 	lui	s3,0x4742
47400eb8:	12400003 	beqz	s2,47400ec8 <set_single_shot_timer+0x48>
47400ebc:	2402ffff 	li	v0,-1
47400ec0:	1620000b 	bnez	s1,47400ef0 <set_single_shot_timer+0x70>
47400ec4:	24040020 	li	a0,32
47400ec8:	00401821 	move	v1,v0
47400ecc:	8fbf002c 	lw	ra,44(sp)
47400ed0:	8fb40028 	lw	s4,40(sp)
47400ed4:	8fb30024 	lw	s3,36(sp)
47400ed8:	8fb20020 	lw	s2,32(sp)
47400edc:	8fb1001c 	lw	s1,28(sp)
47400ee0:	8fb00018 	lw	s0,24(sp)
47400ee4:	00601021 	move	v0,v1
47400ee8:	03e00008 	jr	ra
47400eec:	27bd0030 	addiu	sp,sp,48
47400ef0:	0dd046ca 	jal	47411b28 <malloc>
47400ef4:	00000000 	nop
47400ef8:	00408021 	move	s0,v0
47400efc:	10400015 	beqz	v0,47400f54 <set_single_shot_timer+0xd4>
47400f00:	3c044741 	lui	a0,0x4741
47400f04:	8c8b701c 	lw	t3,28700(a0)
47400f08:	ac510004 	sw	s1,4(v0)
47400f0c:	256a0001 	addiu	t2,t3,1
47400f10:	ac4b0000 	sw	t3,0(v0)
47400f14:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
47400f18:	ac8a701c 	sw	t2,28700(a0)
47400f1c:	00514821 	addu	t1,v0,s1
47400f20:	24060001 	li	a2,1
47400f24:	ae090008 	sw	t1,8(s0)
47400f28:	ae060014 	sw	a2,20(s0)
47400f2c:	ae14000c 	sw	s4,12(s0)
47400f30:	ae120010 	sw	s2,16(s0)
47400f34:	0dd046bb 	jal	47411aec <os_sched_lock>
47400f38:	ae000018 	sw	zero,24(s0)
47400f3c:	8e6585e0 	lw	a1,-31264(s3)
47400f40:	ae05001c 	sw	a1,28(s0)
47400f44:	0dd046be 	jal	47411af8 <os_sched_unlock>
47400f48:	ae7085e0 	sw	s0,-31264(s3)
47400f4c:	1000ffde 	b	47400ec8 <set_single_shot_timer+0x48>
47400f50:	8e020000 	lw	v0,0(s0)
47400f54:	0dd04202 	jal	47410808 <__errno>
47400f58:	00000000 	nop
47400f5c:	0dd041ff 	jal	474107fc <getpid>
47400f60:	00408021 	move	s0,v0
47400f64:	8e050000 	lw	a1,0(s0)
47400f68:	3c034741 	lui	v1,0x4741
47400f6c:	3c044741 	lui	a0,0x4741
47400f70:	3c074741 	lui	a3,0x4741
47400f74:	00403021 	move	a2,v0
47400f78:	24080113 	li	t0,275
47400f7c:	24621c18 	addiu	v0,v1,7192
47400f80:	24842adc 	addiu	a0,a0,10972
47400f84:	24e72b10 	addiu	a3,a3,11024
47400f88:	afa80010 	sw	t0,16(sp)
47400f8c:	0dd046c7 	jal	47411b1c <printf>
47400f90:	afa20014 	sw	v0,20(sp)
47400f94:	1000ffcc 	b	47400ec8 <set_single_shot_timer+0x48>
47400f98:	2402ffff 	li	v0,-1

47400f9c <set_inner_timer>:
47400f9c:	27bdffd0 	addiu	sp,sp,-48
47400fa0:	afb40028 	sw	s4,40(sp)
47400fa4:	afb20020 	sw	s2,32(sp)
47400fa8:	afb1001c 	sw	s1,28(sp)
47400fac:	afbf002c 	sw	ra,44(sp)
47400fb0:	afb30024 	sw	s3,36(sp)
47400fb4:	afb00018 	sw	s0,24(sp)
47400fb8:	00a09021 	move	s2,a1
47400fbc:	00c0a021 	move	s4,a2
47400fc0:	0dd0056a 	jal	474015a8 <is_applib_inited>
47400fc4:	00808821 	move	s1,a0
47400fc8:	10400007 	beqz	v0,47400fe8 <set_inner_timer+0x4c>
47400fcc:	2403ffff 	li	v1,-1
47400fd0:	3c134742 	lui	s3,0x4742
47400fd4:	12400003 	beqz	s2,47400fe4 <set_inner_timer+0x48>
47400fd8:	2402ffff 	li	v0,-1
47400fdc:	1620000b 	bnez	s1,4740100c <set_inner_timer+0x70>
47400fe0:	24040020 	li	a0,32
47400fe4:	00401821 	move	v1,v0
47400fe8:	8fbf002c 	lw	ra,44(sp)
47400fec:	8fb40028 	lw	s4,40(sp)
47400ff0:	8fb30024 	lw	s3,36(sp)
47400ff4:	8fb20020 	lw	s2,32(sp)
47400ff8:	8fb1001c 	lw	s1,28(sp)
47400ffc:	8fb00018 	lw	s0,24(sp)
47401000:	00601021 	move	v0,v1
47401004:	03e00008 	jr	ra
47401008:	27bd0030 	addiu	sp,sp,48
4740100c:	0dd046ca 	jal	47411b28 <malloc>
47401010:	00000000 	nop
47401014:	00408021 	move	s0,v0
47401018:	10400014 	beqz	v0,4740106c <set_inner_timer+0xd0>
4740101c:	3c044741 	lui	a0,0x4741
47401020:	8c8a701c 	lw	t2,28700(a0)
47401024:	ac510004 	sw	s1,4(v0)
47401028:	25490001 	addiu	t1,t2,1
4740102c:	ac4a0000 	sw	t2,0(v0)
47401030:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
47401034:	ac89701c 	sw	t1,28700(a0)
47401038:	00513021 	addu	a2,v0,s1
4740103c:	ae060008 	sw	a2,8(s0)
47401040:	ae14000c 	sw	s4,12(s0)
47401044:	ae120010 	sw	s2,16(s0)
47401048:	ae000014 	sw	zero,20(s0)
4740104c:	0dd046bb 	jal	47411aec <os_sched_lock>
47401050:	ae000018 	sw	zero,24(s0)
47401054:	8e6585e4 	lw	a1,-31260(s3)
47401058:	ae05001c 	sw	a1,28(s0)
4740105c:	0dd046be 	jal	47411af8 <os_sched_unlock>
47401060:	ae7085e4 	sw	s0,-31260(s3)
47401064:	1000ffdf 	b	47400fe4 <set_inner_timer+0x48>
47401068:	8e020000 	lw	v0,0(s0)
4740106c:	0dd04202 	jal	47410808 <__errno>
47401070:	00000000 	nop
47401074:	0dd041ff 	jal	474107fc <getpid>
47401078:	00408021 	move	s0,v0
4740107c:	8e050000 	lw	a1,0(s0)
47401080:	3c034741 	lui	v1,0x4741
47401084:	3c044741 	lui	a0,0x4741
47401088:	3c074741 	lui	a3,0x4741
4740108c:	00403021 	move	a2,v0
47401090:	24080113 	li	t0,275
47401094:	24621c18 	addiu	v0,v1,7192
47401098:	24842adc 	addiu	a0,a0,10972
4740109c:	24e72b10 	addiu	a3,a3,11024
474010a0:	afa80010 	sw	t0,16(sp)
474010a4:	0dd046c7 	jal	47411b1c <printf>
474010a8:	afa20014 	sw	v0,20(sp)
474010ac:	1000ffcd 	b	47400fe4 <set_inner_timer+0x48>
474010b0:	2402ffff 	li	v0,-1

474010b4 <set_timer>:
474010b4:	27bdffd0 	addiu	sp,sp,-48
474010b8:	afb40028 	sw	s4,40(sp)
474010bc:	afb20020 	sw	s2,32(sp)
474010c0:	afb1001c 	sw	s1,28(sp)
474010c4:	afbf002c 	sw	ra,44(sp)
474010c8:	afb30024 	sw	s3,36(sp)
474010cc:	afb00018 	sw	s0,24(sp)
474010d0:	00a09021 	move	s2,a1
474010d4:	00c0a021 	move	s4,a2
474010d8:	0dd0056a 	jal	474015a8 <is_applib_inited>
474010dc:	00808821 	move	s1,a0
474010e0:	10400007 	beqz	v0,47401100 <set_timer+0x4c>
474010e4:	2403ffff 	li	v1,-1
474010e8:	3c134742 	lui	s3,0x4742
474010ec:	12400003 	beqz	s2,474010fc <set_timer+0x48>
474010f0:	2402ffff 	li	v0,-1
474010f4:	1620000b 	bnez	s1,47401124 <set_timer+0x70>
474010f8:	24040020 	li	a0,32
474010fc:	00401821 	move	v1,v0
47401100:	8fbf002c 	lw	ra,44(sp)
47401104:	8fb40028 	lw	s4,40(sp)
47401108:	8fb30024 	lw	s3,36(sp)
4740110c:	8fb20020 	lw	s2,32(sp)
47401110:	8fb1001c 	lw	s1,28(sp)
47401114:	8fb00018 	lw	s0,24(sp)
47401118:	00601021 	move	v0,v1
4740111c:	03e00008 	jr	ra
47401120:	27bd0030 	addiu	sp,sp,48
47401124:	0dd046ca 	jal	47411b28 <malloc>
47401128:	00000000 	nop
4740112c:	00408021 	move	s0,v0
47401130:	10400014 	beqz	v0,47401184 <set_timer+0xd0>
47401134:	3c044741 	lui	a0,0x4741
47401138:	8c8a701c 	lw	t2,28700(a0)
4740113c:	ac510004 	sw	s1,4(v0)
47401140:	25490001 	addiu	t1,t2,1
47401144:	ac4a0000 	sw	t2,0(v0)
47401148:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
4740114c:	ac89701c 	sw	t1,28700(a0)
47401150:	00513021 	addu	a2,v0,s1
47401154:	ae060008 	sw	a2,8(s0)
47401158:	ae14000c 	sw	s4,12(s0)
4740115c:	ae120010 	sw	s2,16(s0)
47401160:	ae000014 	sw	zero,20(s0)
47401164:	0dd046bb 	jal	47411aec <os_sched_lock>
47401168:	ae000018 	sw	zero,24(s0)
4740116c:	8e6585e0 	lw	a1,-31264(s3)
47401170:	ae05001c 	sw	a1,28(s0)
47401174:	0dd046be 	jal	47411af8 <os_sched_unlock>
47401178:	ae7085e0 	sw	s0,-31264(s3)
4740117c:	1000ffdf 	b	474010fc <set_timer+0x48>
47401180:	8e020000 	lw	v0,0(s0)
47401184:	0dd04202 	jal	47410808 <__errno>
47401188:	00000000 	nop
4740118c:	0dd041ff 	jal	474107fc <getpid>
47401190:	00408021 	move	s0,v0
47401194:	8e050000 	lw	a1,0(s0)
47401198:	3c034741 	lui	v1,0x4741
4740119c:	3c044741 	lui	a0,0x4741
474011a0:	3c074741 	lui	a3,0x4741
474011a4:	00403021 	move	a2,v0
474011a8:	24080113 	li	t0,275
474011ac:	24621c18 	addiu	v0,v1,7192
474011b0:	24842adc 	addiu	a0,a0,10972
474011b4:	24e72b10 	addiu	a3,a3,11024
474011b8:	afa80010 	sw	t0,16(sp)
474011bc:	0dd046c7 	jal	47411b1c <printf>
474011c0:	afa20014 	sw	v0,20(sp)
474011c4:	1000ffcd 	b	474010fc <set_timer+0x48>
474011c8:	2402ffff 	li	v0,-1

474011cc <handle_timers>:
474011cc:	27bdffd8 	addiu	sp,sp,-40
474011d0:	afb40020 	sw	s4,32(sp)
474011d4:	afb3001c 	sw	s3,28(sp)
474011d8:	afb20018 	sw	s2,24(sp)
474011dc:	afb10014 	sw	s1,20(sp)
474011e0:	afbf0024 	sw	ra,36(sp)
474011e4:	afb00010 	sw	s0,16(sp)
474011e8:	3c124742 	lui	s2,0x4742
474011ec:	3c034742 	lui	v1,0x4742
474011f0:	8e4285e8 	lw	v0,-31256(s2)
474011f4:	8c7085e4 	lw	s0,-31260(v1)
474011f8:	24460001 	addiu	a2,v0,1
474011fc:	ae4685e8 	sw	a2,-31256(s2)
47401200:	247485e4 	addiu	s4,v1,-31260
47401204:	00008821 	move	s1,zero
47401208:	12000030 	beqz	s0,474012cc <handle_timers+0x100>
4740120c:	24130001 	li	s3,1
47401210:	14d30004 	bne	a2,s3,47401224 <handle_timers+0x58>
47401214:	24040002 	li	a0,2
47401218:	8e050018 	lw	a1,24(s0)
4740121c:	10a4003a 	beq	a1,a0,47401308 <handle_timers+0x13c>
47401220:	00000000 	nop
47401224:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
47401228:	00000000 	nop
4740122c:	8e040008 	lw	a0,8(s0)
47401230:	0044402b 	sltu	t0,v0,a0
47401234:	1500001a 	bnez	t0,474012a0 <handle_timers+0xd4>
47401238:	00408821 	move	s1,v0
4740123c:	8e030010 	lw	v1,16(s0)
47401240:	50600018 	beqzl	v1,474012a4 <handle_timers+0xd8>
47401244:	8e030004 	lw	v1,4(s0)
47401248:	8e090018 	lw	t1,24(s0)
4740124c:	55200015 	bnezl	t1,474012a4 <handle_timers+0xd8>
47401250:	8e030004 	lw	v1,4(s0)
47401254:	8e020014 	lw	v0,20(s0)
47401258:	50530001 	beql	v0,s3,47401260 <handle_timers+0x94>
4740125c:	ae020018 	sw	v0,24(s0)
47401260:	0060f809 	jalr	v1
47401264:	8e04000c 	lw	a0,12(s0)
47401268:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
4740126c:	00000000 	nop
47401270:	8e030004 	lw	v1,4(s0)
47401274:	00432021 	addu	a0,v0,v1
47401278:	00835823 	subu	t3,a0,v1
4740127c:	0171502b 	sltu	t2,t3,s1
47401280:	1140000c 	beqz	t2,474012b4 <handle_timers+0xe8>
47401284:	ae040008 	sw	a0,8(s0)
47401288:	02008821 	move	s1,s0
4740128c:	8e10001c 	lw	s0,28(s0)
47401290:	1200000e 	beqz	s0,474012cc <handle_timers+0x100>
47401294:	8e4685e8 	lw	a2,-31256(s2)
47401298:	1000ffdd 	b	47401210 <handle_timers+0x44>
4740129c:	00000000 	nop
474012a0:	8e030004 	lw	v1,4(s0)
474012a4:	00835823 	subu	t3,a0,v1
474012a8:	0171502b 	sltu	t2,t3,s1
474012ac:	5540fff7 	bnezl	t2,4740128c <handle_timers+0xc0>
474012b0:	02008821 	move	s1,s0
474012b4:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
474012b8:	02008821 	move	s1,s0
474012bc:	8e0d0004 	lw	t5,4(s0)
474012c0:	004d6021 	addu	t4,v0,t5
474012c4:	1000fff1 	b	4740128c <handle_timers+0xc0>
474012c8:	ae0c0008 	sw	t4,8(s0)
474012cc:	3c134742 	lui	s3,0x4742
474012d0:	8e7185f0 	lw	s1,-31248(s3)
474012d4:	24d0ffff 	addiu	s0,a2,-1
474012d8:	8e2f0104 	lw	t7,260(s1)
474012dc:	240e0001 	li	t6,1
474012e0:	11ee0015 	beq	t7,t6,47401338 <handle_timers+0x16c>
474012e4:	ae5085e8 	sw	s0,-31256(s2)
474012e8:	8fbf0024 	lw	ra,36(sp)
474012ec:	8fb40020 	lw	s4,32(sp)
474012f0:	8fb3001c 	lw	s3,28(sp)
474012f4:	8fb20018 	lw	s2,24(sp)
474012f8:	8fb10014 	lw	s1,20(sp)
474012fc:	8fb00010 	lw	s0,16(sp)
47401300:	03e00008 	jr	ra
47401304:	27bd0028 	addiu	sp,sp,40
47401308:	0dd046bb 	jal	47411aec <os_sched_lock>
4740130c:	00000000 	nop
47401310:	52200053 	beqzl	s1,47401460 <handle_timers+0x294>
47401314:	8e07001c 	lw	a3,28(s0)
47401318:	8e06001c 	lw	a2,28(s0)
4740131c:	02002021 	move	a0,s0
47401320:	0dd046cd 	jal	47411b34 <free>
47401324:	ae26001c 	sw	a2,28(s1)
47401328:	0dd046be 	jal	47411af8 <os_sched_unlock>
4740132c:	8e30001c 	lw	s0,28(s1)
47401330:	1000ffd7 	b	47401290 <handle_timers+0xc4>
47401334:	00000000 	nop
47401338:	3c184742 	lui	t8,0x4742
4740133c:	8f1085e0 	lw	s0,-31264(t8)
47401340:	00c02021 	move	a0,a2
47401344:	ae4685e8 	sw	a2,-31256(s2)
47401348:	271485e0 	addiu	s4,t8,-31264
4740134c:	00008821 	move	s1,zero
47401350:	1200002e 	beqz	s0,4740140c <handle_timers+0x240>
47401354:	24130001 	li	s3,1
47401358:	14930004 	bne	a0,s3,4740136c <handle_timers+0x1a0>
4740135c:	24190002 	li	t9,2
47401360:	8e1f0018 	lw	ra,24(s0)
47401364:	13f90033 	beq	ra,t9,47401434 <handle_timers+0x268>
47401368:	00000000 	nop
4740136c:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
47401370:	00000000 	nop
47401374:	8e040008 	lw	a0,8(s0)
47401378:	0044282b 	sltu	a1,v0,a0
4740137c:	14a00021 	bnez	a1,47401404 <handle_timers+0x238>
47401380:	00408821 	move	s1,v0
47401384:	8e030010 	lw	v1,16(s0)
47401388:	5060000e 	beqzl	v1,474013c4 <handle_timers+0x1f8>
4740138c:	8e030004 	lw	v1,4(s0)
47401390:	8e060018 	lw	a2,24(s0)
47401394:	54c0000b 	bnezl	a2,474013c4 <handle_timers+0x1f8>
47401398:	8e030004 	lw	v1,4(s0)
4740139c:	8e020014 	lw	v0,20(s0)
474013a0:	50530001 	beql	v0,s3,474013a8 <handle_timers+0x1dc>
474013a4:	ae020018 	sw	v0,24(s0)
474013a8:	0060f809 	jalr	v1
474013ac:	8e04000c 	lw	a0,12(s0)
474013b0:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
474013b4:	00000000 	nop
474013b8:	8e030004 	lw	v1,4(s0)
474013bc:	00432021 	addu	a0,v0,v1
474013c0:	ae040008 	sw	a0,8(s0)
474013c4:	00833823 	subu	a3,a0,v1
474013c8:	00f1202b 	sltu	a0,a3,s1
474013cc:	10800007 	beqz	a0,474013ec <handle_timers+0x220>
474013d0:	00000000 	nop
474013d4:	02008821 	move	s1,s0
474013d8:	8e10001c 	lw	s0,28(s0)
474013dc:	1200000b 	beqz	s0,4740140c <handle_timers+0x240>
474013e0:	8e4485e8 	lw	a0,-31256(s2)
474013e4:	1000ffdc 	b	47401358 <handle_timers+0x18c>
474013e8:	00000000 	nop
474013ec:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
474013f0:	02008821 	move	s1,s0
474013f4:	8e090004 	lw	t1,4(s0)
474013f8:	00494021 	addu	t0,v0,t1
474013fc:	1000fff6 	b	474013d8 <handle_timers+0x20c>
47401400:	ae080008 	sw	t0,8(s0)
47401404:	1000ffef 	b	474013c4 <handle_timers+0x1f8>
47401408:	8e030004 	lw	v1,4(s0)
4740140c:	2494ffff 	addiu	s4,a0,-1
47401410:	ae5485e8 	sw	s4,-31256(s2)
47401414:	8fbf0024 	lw	ra,36(sp)
47401418:	8fb40020 	lw	s4,32(sp)
4740141c:	8fb3001c 	lw	s3,28(sp)
47401420:	8fb20018 	lw	s2,24(sp)
47401424:	8fb10014 	lw	s1,20(sp)
47401428:	8fb00010 	lw	s0,16(sp)
4740142c:	03e00008 	jr	ra
47401430:	27bd0028 	addiu	sp,sp,40
47401434:	0dd046bb 	jal	47411aec <os_sched_lock>
47401438:	00000000 	nop
4740143c:	1220000f 	beqz	s1,4740147c <handle_timers+0x2b0>
47401440:	02002021 	move	a0,s0
47401444:	8e03001c 	lw	v1,28(s0)
47401448:	0dd046cd 	jal	47411b34 <free>
4740144c:	ae23001c 	sw	v1,28(s1)
47401450:	0dd046be 	jal	47411af8 <os_sched_unlock>
47401454:	8e30001c 	lw	s0,28(s1)
47401458:	1000ffe0 	b	474013dc <handle_timers+0x210>
4740145c:	00000000 	nop
47401460:	02002021 	move	a0,s0
47401464:	0dd046cd 	jal	47411b34 <free>
47401468:	ae870000 	sw	a3,0(s4)
4740146c:	0dd046be 	jal	47411af8 <os_sched_unlock>
47401470:	8e900000 	lw	s0,0(s4)
47401474:	1000ff86 	b	47401290 <handle_timers+0xc4>
47401478:	00000000 	nop
4740147c:	8e02001c 	lw	v0,28(s0)
47401480:	0dd046cd 	jal	47411b34 <free>
47401484:	ae820000 	sw	v0,0(s4)
47401488:	0dd046be 	jal	47411af8 <os_sched_unlock>
4740148c:	8e900000 	lw	s0,0(s4)
47401490:	1000ffd2 	b	474013dc <handle_timers+0x210>
47401494:	00000000 	nop

47401498 <delete_inner_timers>:
47401498:	27bdffe0 	addiu	sp,sp,-32
4740149c:	afbf0018 	sw	ra,24(sp)
474014a0:	afb10014 	sw	s1,20(sp)
474014a4:	0dd0056a 	jal	474015a8 <is_applib_inited>
474014a8:	afb00010 	sw	s0,16(sp)
474014ac:	14400005 	bnez	v0,474014c4 <delete_inner_timers+0x2c>
474014b0:	8fbf0018 	lw	ra,24(sp)
474014b4:	8fb10014 	lw	s1,20(sp)
474014b8:	8fb00010 	lw	s0,16(sp)
474014bc:	03e00008 	jr	ra
474014c0:	27bd0020 	addiu	sp,sp,32
474014c4:	3c024742 	lui	v0,0x4742
474014c8:	8c5085e4 	lw	s0,-31260(v0)
474014cc:	0dd046bb 	jal	47411aec <os_sched_lock>
474014d0:	245185e4 	addiu	s1,v0,-31260
474014d4:	10000005 	b	474014ec <delete_inner_timers+0x54>
474014d8:	00000000 	nop
474014dc:	02002021 	move	a0,s0
474014e0:	0dd046cd 	jal	47411b34 <free>
474014e4:	ae230000 	sw	v1,0(s1)
474014e8:	8e300000 	lw	s0,0(s1)
474014ec:	5600fffb 	bnezl	s0,474014dc <delete_inner_timers+0x44>
474014f0:	8e03001c 	lw	v1,28(s0)
474014f4:	8fbf0018 	lw	ra,24(sp)
474014f8:	8fb10014 	lw	s1,20(sp)
474014fc:	8fb00010 	lw	s0,16(sp)
47401500:	09d046be 	j	47411af8 <os_sched_unlock>
47401504:	27bd0020 	addiu	sp,sp,32

47401508 <delete_timers>:
47401508:	27bdffe0 	addiu	sp,sp,-32
4740150c:	afbf0018 	sw	ra,24(sp)
47401510:	afb10014 	sw	s1,20(sp)
47401514:	0dd0056a 	jal	474015a8 <is_applib_inited>
47401518:	afb00010 	sw	s0,16(sp)
4740151c:	14400005 	bnez	v0,47401534 <delete_timers+0x2c>
47401520:	8fbf0018 	lw	ra,24(sp)
47401524:	8fb10014 	lw	s1,20(sp)
47401528:	8fb00010 	lw	s0,16(sp)
4740152c:	03e00008 	jr	ra
47401530:	27bd0020 	addiu	sp,sp,32
47401534:	3c024742 	lui	v0,0x4742
47401538:	8c5085e0 	lw	s0,-31264(v0)
4740153c:	0dd046bb 	jal	47411aec <os_sched_lock>
47401540:	245185e0 	addiu	s1,v0,-31264
47401544:	10000005 	b	4740155c <delete_timers+0x54>
47401548:	00000000 	nop
4740154c:	02002021 	move	a0,s0
47401550:	0dd046cd 	jal	47411b34 <free>
47401554:	ae230000 	sw	v1,0(s1)
47401558:	8e300000 	lw	s0,0(s1)
4740155c:	5600fffb 	bnezl	s0,4740154c <delete_timers+0x44>
47401560:	8e03001c 	lw	v1,28(s0)
47401564:	8fbf0018 	lw	ra,24(sp)
47401568:	8fb10014 	lw	s1,20(sp)
4740156c:	8fb00010 	lw	s0,16(sp)
47401570:	09d046be 	j	47411af8 <os_sched_unlock>
47401574:	27bd0020 	addiu	sp,sp,32

47401578 <applib_api_init>:
47401578:	3c054741 	lui	a1,0x4741
4740157c:	27bdffe8 	addiu	sp,sp,-24
47401580:	24a51c24 	addiu	a1,a1,7204
47401584:	afbf0010 	sw	ra,16(sp)
47401588:	0dd046c1 	jal	47411b04 <api_install>
4740158c:	24040011 	li	a0,17
47401590:	8fbf0010 	lw	ra,16(sp)
47401594:	00001021 	move	v0,zero
47401598:	03e00008 	jr	ra
4740159c:	27bd0018 	addiu	sp,sp,24

474015a0 <api_api_exit>:
474015a0:	09d046c4 	j	47411b10 <api_uninstall>
474015a4:	24040011 	li	a0,17

474015a8 <is_applib_inited>:
474015a8:	3c034742 	lui	v1,0x4742
474015ac:	8c6285ec 	lw	v0,-31252(v1)
474015b0:	03e00008 	jr	ra
474015b4:	0002102b 	sltu	v0,zero,v0

474015b8 <applib_dir_cfg_init>:
474015b8:	27bdffa0 	addiu	sp,sp,-96
474015bc:	afb30044 	sw	s3,68(sp)
474015c0:	afb00038 	sw	s0,56(sp)
474015c4:	afbf005c 	sw	ra,92(sp)
474015c8:	afbe0058 	sw	s8,88(sp)
474015cc:	afb70054 	sw	s7,84(sp)
474015d0:	afb60050 	sw	s6,80(sp)
474015d4:	afb5004c 	sw	s5,76(sp)
474015d8:	afb40048 	sw	s4,72(sp)
474015dc:	afb20040 	sw	s2,64(sp)
474015e0:	afb1003c 	sw	s1,60(sp)
474015e4:	3c134742 	lui	s3,0x4742
474015e8:	8e6385f4 	lw	v1,-31244(s3)
474015ec:	24020001 	li	v0,1
474015f0:	00008021 	move	s0,zero
474015f4:	10620026 	beq	v1,v0,47401690 <applib_dir_cfg_init+0xd8>
474015f8:	00002021 	move	a0,zero
474015fc:	3c044741 	lui	a0,0x4741
47401600:	24912b1c 	addiu	s1,a0,11036
47401604:	02202021 	move	a0,s1
47401608:	24050002 	li	a1,2
4740160c:	0dd0421d 	jal	47410874 <shm_open>
47401610:	240601b6 	li	a2,438
47401614:	0440002b 	bltz	v0,474016c4 <applib_dir_cfg_init+0x10c>
47401618:	0040b821 	move	s7,v0
4740161c:	24051fe4 	li	a1,8164
47401620:	00006021 	move	t4,zero
47401624:	00005821 	move	t3,zero
47401628:	00002021 	move	a0,zero
4740162c:	24060003 	li	a2,3
47401630:	24070001 	li	a3,1
47401634:	afb70010 	sw	s7,16(sp)
47401638:	afac0018 	sw	t4,24(sp)
4740163c:	afab001c 	sw	t3,28(sp)
47401640:	0dd0421a 	jal	47410868 <mmap>
47401644:	3c1e4742 	lui	s8,0x4742
47401648:	2405ffff 	li	a1,-1
4740164c:	104502a5 	beq	v0,a1,474020e4 <applib_dir_cfg_init+0xb2c>
47401650:	afc28e78 	sw	v0,-29064(s8)
47401654:	3c164742 	lui	s6,0x4742
47401658:	2458094c 	addiu	t8,v0,2380
4740165c:	3c154742 	lui	s5,0x4742
47401660:	24511298 	addiu	s1,v0,4760
47401664:	245f1be4 	addiu	ra,v0,7140
47401668:	3c194742 	lui	t9,0x4742
4740166c:	24140001 	li	s4,1
47401670:	af3f8e80 	sw	ra,-29056(t9)
47401674:	aed88e74 	sw	t8,-29068(s6)
47401678:	1214001e 	beq	s0,s4,474016f4 <applib_dir_cfg_init+0x13c>
4740167c:	aeb18e7c 	sw	s1,-29060(s5)
47401680:	3c154741 	lui	s5,0x4741
47401684:	aeb77020 	sw	s7,28704(s5)
47401688:	ae7485f4 	sw	s4,-31244(s3)
4740168c:	24040001 	li	a0,1
47401690:	8fbf005c 	lw	ra,92(sp)
47401694:	8fbe0058 	lw	s8,88(sp)
47401698:	8fb70054 	lw	s7,84(sp)
4740169c:	8fb60050 	lw	s6,80(sp)
474016a0:	8fb5004c 	lw	s5,76(sp)
474016a4:	8fb40048 	lw	s4,72(sp)
474016a8:	8fb30044 	lw	s3,68(sp)
474016ac:	8fb20040 	lw	s2,64(sp)
474016b0:	8fb1003c 	lw	s1,60(sp)
474016b4:	8fb00038 	lw	s0,56(sp)
474016b8:	00801021 	move	v0,a0
474016bc:	03e00008 	jr	ra
474016c0:	27bd0060 	addiu	sp,sp,96
474016c4:	02202021 	move	a0,s1
474016c8:	24050202 	li	a1,514
474016cc:	0dd0421d 	jal	47410874 <shm_open>
474016d0:	240601b6 	li	a2,438
474016d4:	0440029c 	bltz	v0,47402148 <applib_dir_cfg_init+0xb90>
474016d8:	0040b821 	move	s7,v0
474016dc:	00402021 	move	a0,v0
474016e0:	24061fe4 	li	a2,8164
474016e4:	0dd04226 	jal	47410898 <ftruncate>
474016e8:	00003821 	move	a3,zero
474016ec:	1000ffcb 	b	4740161c <applib_dir_cfg_init+0x64>
474016f0:	24100001 	li	s0,1
474016f4:	00402021 	move	a0,v0
474016f8:	00002821 	move	a1,zero
474016fc:	0dd045f0 	jal	474117c0 <memset>
47401700:	24061fe4 	li	a2,8164
47401704:	8fd18e78 	lw	s1,-29064(s8)
47401708:	3c0c4741 	lui	t4,0x4741
4740170c:	3c024741 	lui	v0,0x4741
47401710:	25852b30 	addiu	a1,t4,11056
47401714:	244b3384 	addiu	t3,v0,13188
47401718:	ae250000 	sw	a1,0(s1)
4740171c:	8d650000 	lw	a1,0(t3)
47401720:	26240004 	addiu	a0,s1,4
47401724:	0dd0453e 	jal	474114f8 <strncpy>
47401728:	24060080 	li	a2,128
4740172c:	3c0a4741 	lui	t2,0x4741
47401730:	25493388 	addiu	t1,t2,13192
47401734:	8fd28e78 	lw	s2,-29064(s8)
47401738:	3c064741 	lui	a2,0x4741
4740173c:	24c72b58 	addiu	a3,a2,11096
47401740:	8d250000 	lw	a1,0(t1)
47401744:	ae47008c 	sw	a3,140(s2)
47401748:	26440090 	addiu	a0,s2,144
4740174c:	ae400084 	sw	zero,132(s2)
47401750:	0dd0453e 	jal	474114f8 <strncpy>
47401754:	24060080 	li	a2,128
47401758:	3c194741 	lui	t9,0x4741
4740175c:	8fdf8e78 	lw	ra,-29064(s8)
47401760:	2738338c 	addiu	t8,t9,13196
47401764:	3c034741 	lui	v1,0x4741
47401768:	24682b7c 	addiu	t0,v1,11132
4740176c:	8f050000 	lw	a1,0(t8)
47401770:	afe80118 	sw	t0,280(ra)
47401774:	27e4011c 	addiu	a0,ra,284
47401778:	aff40110 	sw	s4,272(ra)
4740177c:	0dd0453e 	jal	474114f8 <strncpy>
47401780:	24060080 	li	a2,128
47401784:	3c0d4741 	lui	t5,0x4741
47401788:	8fce8e78 	lw	t6,-29064(s8)
4740178c:	25ac3390 	addiu	t4,t5,13200
47401790:	3c104741 	lui	s0,0x4741
47401794:	8d850000 	lw	a1,0(t4)
47401798:	240f0002 	li	t7,2
4740179c:	26042b9c 	addiu	a0,s0,11164
474017a0:	adc401a4 	sw	a0,420(t6)
474017a4:	adcf019c 	sw	t7,412(t6)
474017a8:	25c401a8 	addiu	a0,t6,424
474017ac:	0dd0453e 	jal	474114f8 <strncpy>
474017b0:	24060080 	li	a2,128
474017b4:	3c064741 	lui	a2,0x4741
474017b8:	8fcb8e78 	lw	t3,-29064(s8)
474017bc:	24c73394 	addiu	a3,a2,13204
474017c0:	3c054741 	lui	a1,0x4741
474017c4:	24b12bc4 	addiu	s1,a1,11204
474017c8:	24020003 	li	v0,3
474017cc:	8ce50000 	lw	a1,0(a3)
474017d0:	ad710230 	sw	s1,560(t3)
474017d4:	25640234 	addiu	a0,t3,564
474017d8:	ad620228 	sw	v0,552(t3)
474017dc:	0dd0453e 	jal	474114f8 <strncpy>
474017e0:	24060080 	li	a2,128
474017e4:	3c124741 	lui	s2,0x4741
474017e8:	8fc88e78 	lw	t0,-29064(s8)
474017ec:	3c0a4741 	lui	t2,0x4741
474017f0:	25492bf8 	addiu	t1,t2,11256
474017f4:	24030004 	li	v1,4
474017f8:	26522be4 	addiu	s2,s2,11236
474017fc:	ad0902bc 	sw	t1,700(t0)
47401800:	250402c0 	addiu	a0,t0,704
47401804:	ad0302b4 	sw	v1,692(t0)
47401808:	02402821 	move	a1,s2
4740180c:	0dd0453e 	jal	474114f8 <strncpy>
47401810:	24060080 	li	a2,128
47401814:	3c0f4741 	lui	t7,0x4741
47401818:	25ee3398 	addiu	t6,t7,13208
4740181c:	8fd08e78 	lw	s0,-29064(s8)
47401820:	3c1f4741 	lui	ra,0x4741
47401824:	27f92c20 	addiu	t9,ra,11296
47401828:	8dc50000 	lw	a1,0(t6)
4740182c:	24180005 	li	t8,5
47401830:	ae190348 	sw	t9,840(s0)
47401834:	ae180340 	sw	t8,832(s0)
47401838:	2604034c 	addiu	a0,s0,844
4740183c:	0dd0453e 	jal	474114f8 <strncpy>
47401840:	24060080 	li	a2,128
47401844:	3c114741 	lui	s1,0x4741
47401848:	8fc58e78 	lw	a1,-29064(s8)
4740184c:	3c044741 	lui	a0,0x4741
47401850:	262b339c 	addiu	t3,s1,13212
47401854:	248d2c40 	addiu	t5,a0,11328
47401858:	240c0007 	li	t4,7
4740185c:	acad03d4 	sw	t5,980(a1)
47401860:	acac03cc 	sw	t4,972(a1)
47401864:	24a403d8 	addiu	a0,a1,984
47401868:	8d650000 	lw	a1,0(t3)
4740186c:	0dd0453e 	jal	474114f8 <strncpy>
47401870:	24060080 	li	a2,128
47401874:	3c094741 	lui	t1,0x4741
47401878:	8fca8e78 	lw	t2,-29064(s8)
4740187c:	252333a0 	addiu	v1,t1,13216
47401880:	3c024741 	lui	v0,0x4741
47401884:	8c650000 	lw	a1,0(v1)
47401888:	24070006 	li	a3,6
4740188c:	24462c64 	addiu	a2,v0,11364
47401890:	ad460460 	sw	a2,1120(t2)
47401894:	25440464 	addiu	a0,t2,1124
47401898:	ad470458 	sw	a3,1112(t2)
4740189c:	24060080 	li	a2,128
474018a0:	0dd0453e 	jal	474114f8 <strncpy>
474018a4:	3c104741 	lui	s0,0x4741
474018a8:	8fd88e78 	lw	t8,-29064(s8)
474018ac:	260f33a4 	addiu	t7,s0,13220
474018b0:	3c084741 	lui	t0,0x4741
474018b4:	251f2c8c 	addiu	ra,t0,11404
474018b8:	8de50000 	lw	a1,0(t7)
474018bc:	24190008 	li	t9,8
474018c0:	af1f04ec 	sw	ra,1260(t8)
474018c4:	270404f0 	addiu	a0,t8,1264
474018c8:	af1904e4 	sw	t9,1252(t8)
474018cc:	0dd0453e 	jal	474114f8 <strncpy>
474018d0:	24060080 	li	a2,128
474018d4:	3c054741 	lui	a1,0x4741
474018d8:	8fcc8e78 	lw	t4,-29064(s8)
474018dc:	3c0e4741 	lui	t6,0x4741
474018e0:	24b133a8 	addiu	s1,a1,13224
474018e4:	25c42cbc 	addiu	a0,t6,11452
474018e8:	240d0009 	li	t5,9
474018ec:	8e250000 	lw	a1,0(s1)
474018f0:	ad840578 	sw	a0,1400(t4)
474018f4:	ad8d0570 	sw	t5,1392(t4)
474018f8:	2584057c 	addiu	a0,t4,1404
474018fc:	0dd0453e 	jal	474114f8 <strncpy>
47401900:	24060080 	li	a2,128
47401904:	3c0a4741 	lui	t2,0x4741
47401908:	8fc78e78 	lw	a3,-29064(s8)
4740190c:	254933ac 	addiu	t1,t2,13228
47401910:	3c0b4741 	lui	t3,0x4741
47401914:	8d250000 	lw	a1,0(t1)
47401918:	25622cec 	addiu	v0,t3,11500
4740191c:	2406000a 	li	a2,10
47401920:	24e40608 	addiu	a0,a3,1544
47401924:	ace605fc 	sw	a2,1532(a3)
47401928:	ace20604 	sw	v0,1540(a3)
4740192c:	0dd0453e 	jal	474114f8 <strncpy>
47401930:	24060080 	li	a2,128
47401934:	3c184741 	lui	t8,0x4741
47401938:	8fd98e78 	lw	t9,-29064(s8)
4740193c:	271033b0 	addiu	s0,t8,13232
47401940:	3c034741 	lui	v1,0x4741
47401944:	24682d1c 	addiu	t0,v1,11548
47401948:	241f000b 	li	ra,11
4740194c:	8e050000 	lw	a1,0(s0)
47401950:	af280690 	sw	t0,1680(t9)
47401954:	27240694 	addiu	a0,t9,1684
47401958:	af3f0688 	sw	ra,1672(t9)
4740195c:	0dd0453e 	jal	474114f8 <strncpy>
47401960:	24060080 	li	a2,128
47401964:	3c054741 	lui	a1,0x4741
47401968:	8fcc8e78 	lw	t4,-29064(s8)
4740196c:	3c0f4741 	lui	t7,0x4741
47401970:	24b133b4 	addiu	s1,a1,13236
47401974:	25ee2d40 	addiu	t6,t7,11584
47401978:	240d000c 	li	t5,12
4740197c:	8e250000 	lw	a1,0(s1)
47401980:	ad8e071c 	sw	t6,1820(t4)
47401984:	25840720 	addiu	a0,t4,1824
47401988:	ad8d0714 	sw	t5,1812(t4)
4740198c:	0dd0453e 	jal	474114f8 <strncpy>
47401990:	24060080 	li	a2,128
47401994:	3c074741 	lui	a3,0x4741
47401998:	24ea33b8 	addiu	t2,a3,13240
4740199c:	8fc68e78 	lw	a2,-29064(s8)
474019a0:	3c044741 	lui	a0,0x4741
474019a4:	248b2d64 	addiu	t3,a0,11620
474019a8:	8d450000 	lw	a1,0(t2)
474019ac:	2402000d 	li	v0,13
474019b0:	accb07a8 	sw	t3,1960(a2)
474019b4:	24c407ac 	addiu	a0,a2,1964
474019b8:	acc207a0 	sw	v0,1952(a2)
474019bc:	0dd0453e 	jal	474114f8 <strncpy>
474019c0:	24060080 	li	a2,128
474019c4:	3c194741 	lui	t9,0x4741
474019c8:	8fdf8e78 	lw	ra,-29064(s8)
474019cc:	273833bc 	addiu	t8,t9,13244
474019d0:	3c094741 	lui	t1,0x4741
474019d4:	25232d90 	addiu	v1,t1,11664
474019d8:	8f050000 	lw	a1,0(t8)
474019dc:	2408000e 	li	t0,14
474019e0:	afe30834 	sw	v1,2100(ra)
474019e4:	27e40838 	addiu	a0,ra,2104
474019e8:	afe8082c 	sw	t0,2092(ra)
474019ec:	0dd0453e 	jal	474114f8 <strncpy>
474019f0:	24060080 	li	a2,128
474019f4:	3c104741 	lui	s0,0x4741
474019f8:	8fcc8e78 	lw	t4,-29064(s8)
474019fc:	3c0f4741 	lui	t7,0x4741
47401a00:	25ee2dc0 	addiu	t6,t7,11712
47401a04:	240d000f 	li	t5,15
47401a08:	26102dac 	addiu	s0,s0,11692
47401a0c:	ad8e08c0 	sw	t6,2240(t4)
47401a10:	258408c4 	addiu	a0,t4,2244
47401a14:	ad8d08b8 	sw	t5,2232(t4)
47401a18:	02002821 	move	a1,s0
47401a1c:	0dd0453e 	jal	474114f8 <strncpy>
47401a20:	24060080 	li	a2,128
47401a24:	3c114741 	lui	s1,0x4741
47401a28:	8fc68e78 	lw	a2,-29064(s8)
47401a2c:	3c054741 	lui	a1,0x4741
47401a30:	240b0010 	li	t3,16
47401a34:	26312de0 	addiu	s1,s1,11744
47401a38:	24a42df0 	addiu	a0,a1,11760
47401a3c:	accb0944 	sw	t3,2372(a2)
47401a40:	acc4094c 	sw	a0,2380(a2)
47401a44:	02202821 	move	a1,s1
47401a48:	24c40950 	addiu	a0,a2,2384
47401a4c:	0dd0453e 	jal	474114f8 <strncpy>
47401a50:	24060080 	li	a2,128
47401a54:	3c034741 	lui	v1,0x4741
47401a58:	8ec98e74 	lw	t1,-29068(s6)
47401a5c:	24683384 	addiu	t0,v1,13188
47401a60:	3c074741 	lui	a3,0x4741
47401a64:	8fc28e78 	lw	v0,-29064(s8)
47401a68:	24ea2e0c 	addiu	t2,a3,11788
47401a6c:	8d050000 	lw	a1,0(t0)
47401a70:	241e0011 	li	s8,17
47401a74:	ad2a0000 	sw	t2,0(t1)
47401a78:	25240004 	addiu	a0,t1,4
47401a7c:	24060080 	li	a2,128
47401a80:	0dd0453e 	jal	474114f8 <strncpy>
47401a84:	ac5e09d0 	sw	s8,2512(v0)
47401a88:	3c0f4741 	lui	t7,0x4741
47401a8c:	8ed88e74 	lw	t8,-29068(s6)
47401a90:	25ee3388 	addiu	t6,t7,13192
47401a94:	3c1f4741 	lui	ra,0x4741
47401a98:	27f92e24 	addiu	t9,ra,11812
47401a9c:	8dc50000 	lw	a1,0(t6)
47401aa0:	af19008c 	sw	t9,140(t8)
47401aa4:	27040090 	addiu	a0,t8,144
47401aa8:	af000084 	sw	zero,132(t8)
47401aac:	0dd0453e 	jal	474114f8 <strncpy>
47401ab0:	24060080 	li	a2,128
47401ab4:	8ec58e74 	lw	a1,-29068(s6)
47401ab8:	3c0d4741 	lui	t5,0x4741
47401abc:	3c0b4741 	lui	t3,0x4741
47401ac0:	25ac2e3c 	addiu	t4,t5,11836
47401ac4:	2566338c 	addiu	a2,t3,13196
47401ac8:	acac0118 	sw	t4,280(a1)
47401acc:	24a4011c 	addiu	a0,a1,284
47401ad0:	acb40110 	sw	s4,272(a1)
47401ad4:	8cc50000 	lw	a1,0(a2)
47401ad8:	0dd0453e 	jal	474114f8 <strncpy>
47401adc:	24060080 	li	a2,128
47401ae0:	3c094741 	lui	t1,0x4741
47401ae4:	8eca8e74 	lw	t2,-29068(s6)
47401ae8:	25233390 	addiu	v1,t1,13200
47401aec:	3c044741 	lui	a0,0x4741
47401af0:	8c650000 	lw	a1,0(v1)
47401af4:	24070002 	li	a3,2
47401af8:	24822e54 	addiu	v0,a0,11860
47401afc:	ad47019c 	sw	a3,412(t2)
47401b00:	254401a8 	addiu	a0,t2,424
47401b04:	ad4201a4 	sw	v0,420(t2)
47401b08:	0dd0453e 	jal	474114f8 <strncpy>
47401b0c:	24060080 	li	a2,128
47401b10:	3c0f4741 	lui	t7,0x4741
47401b14:	8ed88e74 	lw	t8,-29068(s6)
47401b18:	25ee3394 	addiu	t6,t7,13204
47401b1c:	3c084741 	lui	t0,0x4741
47401b20:	251f2e6c 	addiu	ra,t0,11884
47401b24:	8dc50000 	lw	a1,0(t6)
47401b28:	24190003 	li	t9,3
47401b2c:	af1f0230 	sw	ra,560(t8)
47401b30:	27040234 	addiu	a0,t8,564
47401b34:	af190228 	sw	t9,552(t8)
47401b38:	0dd0453e 	jal	474114f8 <strncpy>
47401b3c:	24060080 	li	a2,128
47401b40:	8ecb8e74 	lw	t3,-29068(s6)
47401b44:	3c0d4741 	lui	t5,0x4741
47401b48:	25ac2e88 	addiu	t4,t5,11912
47401b4c:	24050004 	li	a1,4
47401b50:	ad6c02bc 	sw	t4,700(t3)
47401b54:	256402c0 	addiu	a0,t3,704
47401b58:	ad6502b4 	sw	a1,692(t3)
47401b5c:	24060080 	li	a2,128
47401b60:	0dd0453e 	jal	474114f8 <strncpy>
47401b64:	02402821 	move	a1,s2
47401b68:	3c0a4741 	lui	t2,0x4741
47401b6c:	8ec78e74 	lw	a3,-29068(s6)
47401b70:	25493398 	addiu	t1,t2,13208
47401b74:	3c064741 	lui	a2,0x4741
47401b78:	8d250000 	lw	a1,0(t1)
47401b7c:	24c42ea4 	addiu	a0,a2,11940
47401b80:	24020005 	li	v0,5
47401b84:	ace40348 	sw	a0,840(a3)
47401b88:	ace20340 	sw	v0,832(a3)
47401b8c:	24e4034c 	addiu	a0,a3,844
47401b90:	0dd0453e 	jal	474114f8 <strncpy>
47401b94:	24060080 	li	a2,128
47401b98:	3c184741 	lui	t8,0x4741
47401b9c:	8ed98e74 	lw	t9,-29068(s6)
47401ba0:	270f339c 	addiu	t7,t8,13212
47401ba4:	3c034741 	lui	v1,0x4741
47401ba8:	24682ebc 	addiu	t0,v1,11964
47401bac:	241f0007 	li	ra,7
47401bb0:	8de50000 	lw	a1,0(t7)
47401bb4:	af2803d4 	sw	t0,980(t9)
47401bb8:	272403d8 	addiu	a0,t9,984
47401bbc:	af3f03cc 	sw	ra,972(t9)
47401bc0:	0dd0453e 	jal	474114f8 <strncpy>
47401bc4:	24060080 	li	a2,128
47401bc8:	8ec58e74 	lw	a1,-29068(s6)
47401bcc:	3c0b4741 	lui	t3,0x4741
47401bd0:	3c0e4741 	lui	t6,0x4741
47401bd4:	25cd2ed0 	addiu	t5,t6,11984
47401bd8:	256633a0 	addiu	a2,t3,13216
47401bdc:	240c0006 	li	t4,6
47401be0:	acad0460 	sw	t5,1120(a1)
47401be4:	acac0458 	sw	t4,1112(a1)
47401be8:	24a40464 	addiu	a0,a1,1124
47401bec:	8cc50000 	lw	a1,0(a2)
47401bf0:	0dd0453e 	jal	474114f8 <strncpy>
47401bf4:	24060080 	li	a2,128
47401bf8:	3c094741 	lui	t1,0x4741
47401bfc:	8eca8e74 	lw	t2,-29068(s6)
47401c00:	252333a4 	addiu	v1,t1,13220
47401c04:	3c074741 	lui	a3,0x4741
47401c08:	24e42ee8 	addiu	a0,a3,12008
47401c0c:	8c650000 	lw	a1,0(v1)
47401c10:	24020008 	li	v0,8
47401c14:	ad4404ec 	sw	a0,1260(t2)
47401c18:	ad4204e4 	sw	v0,1252(t2)
47401c1c:	254404f0 	addiu	a0,t2,1264
47401c20:	0dd0453e 	jal	474114f8 <strncpy>
47401c24:	24060080 	li	a2,128
47401c28:	3c0f4741 	lui	t7,0x4741
47401c2c:	8ed88e74 	lw	t8,-29068(s6)
47401c30:	25ee33a8 	addiu	t6,t7,13224
47401c34:	3c084741 	lui	t0,0x4741
47401c38:	251f2f04 	addiu	ra,t0,12036
47401c3c:	24190009 	li	t9,9
47401c40:	8dc50000 	lw	a1,0(t6)
47401c44:	af1f0578 	sw	ra,1400(t8)
47401c48:	2704057c 	addiu	a0,t8,1404
47401c4c:	af190570 	sw	t9,1392(t8)
47401c50:	0dd0453e 	jal	474114f8 <strncpy>
47401c54:	24060080 	li	a2,128
47401c58:	8ecb8e74 	lw	t3,-29068(s6)
47401c5c:	3c064741 	lui	a2,0x4741
47401c60:	24c733ac 	addiu	a3,a2,13228
47401c64:	3c0d4741 	lui	t5,0x4741
47401c68:	2405000a 	li	a1,10
47401c6c:	25ac2f20 	addiu	t4,t5,12064
47401c70:	ad6505fc 	sw	a1,1532(t3)
47401c74:	8ce50000 	lw	a1,0(a3)
47401c78:	ad6c0604 	sw	t4,1540(t3)
47401c7c:	25640608 	addiu	a0,t3,1544
47401c80:	0dd0453e 	jal	474114f8 <strncpy>
47401c84:	24060080 	li	a2,128
47401c88:	3c034741 	lui	v1,0x4741
47401c8c:	8ec98e74 	lw	t1,-29068(s6)
47401c90:	246833b0 	addiu	t0,v1,13232
47401c94:	3c0a4741 	lui	t2,0x4741
47401c98:	25442f40 	addiu	a0,t2,12096
47401c9c:	8d050000 	lw	a1,0(t0)
47401ca0:	2402000b 	li	v0,11
47401ca4:	ad240690 	sw	a0,1680(t1)
47401ca8:	ad220688 	sw	v0,1672(t1)
47401cac:	25240694 	addiu	a0,t1,1684
47401cb0:	0dd0453e 	jal	474114f8 <strncpy>
47401cb4:	24060080 	li	a2,128
47401cb8:	3c0e4741 	lui	t6,0x4741
47401cbc:	8ecf8e74 	lw	t7,-29068(s6)
47401cc0:	25cd33b4 	addiu	t5,t6,13236
47401cc4:	3c1f4741 	lui	ra,0x4741
47401cc8:	27f92f54 	addiu	t9,ra,12116
47401ccc:	8da50000 	lw	a1,0(t5)
47401cd0:	2418000c 	li	t8,12
47401cd4:	adf9071c 	sw	t9,1820(t7)
47401cd8:	25e40720 	addiu	a0,t7,1824
47401cdc:	adf80714 	sw	t8,1812(t7)
47401ce0:	0dd0453e 	jal	474114f8 <strncpy>
47401ce4:	24060080 	li	a2,128
47401ce8:	8ec68e74 	lw	a2,-29068(s6)
47401cec:	3c074741 	lui	a3,0x4741
47401cf0:	3c0c4741 	lui	t4,0x4741
47401cf4:	24ea33b8 	addiu	t2,a3,13240
47401cf8:	25852f6c 	addiu	a1,t4,12140
47401cfc:	240b000d 	li	t3,13
47401d00:	acc507a8 	sw	a1,1960(a2)
47401d04:	8d450000 	lw	a1,0(t2)
47401d08:	accb07a0 	sw	t3,1952(a2)
47401d0c:	24c407ac 	addiu	a0,a2,1964
47401d10:	0dd0453e 	jal	474114f8 <strncpy>
47401d14:	24060080 	li	a2,128
47401d18:	3c084741 	lui	t0,0x4741
47401d1c:	8ec38e74 	lw	v1,-29068(s6)
47401d20:	251f33bc 	addiu	ra,t0,13244
47401d24:	3c044741 	lui	a0,0x4741
47401d28:	24892f88 	addiu	t1,a0,12168
47401d2c:	8fe50000 	lw	a1,0(ra)
47401d30:	2402000e 	li	v0,14
47401d34:	ac690834 	sw	t1,2100(v1)
47401d38:	24640838 	addiu	a0,v1,2104
47401d3c:	ac62082c 	sw	v0,2092(v1)
47401d40:	0dd0453e 	jal	474114f8 <strncpy>
47401d44:	24060080 	li	a2,128
47401d48:	8ece8e74 	lw	t6,-29068(s6)
47401d4c:	3c194741 	lui	t9,0x4741
47401d50:	27382fa4 	addiu	t8,t9,12196
47401d54:	240f000f 	li	t7,15
47401d58:	add808c0 	sw	t8,2240(t6)
47401d5c:	25c408c4 	addiu	a0,t6,2244
47401d60:	adcf08b8 	sw	t7,2232(t6)
47401d64:	02002821 	move	a1,s0
47401d68:	0dd0453e 	jal	474114f8 <strncpy>
47401d6c:	24060080 	li	a2,128
47401d70:	8ecb8e74 	lw	t3,-29068(s6)
47401d74:	3c0d4741 	lui	t5,0x4741
47401d78:	25ac2fc4 	addiu	t4,t5,12228
47401d7c:	24050010 	li	a1,16
47401d80:	ad6c094c 	sw	t4,2380(t3)
47401d84:	25640950 	addiu	a0,t3,2384
47401d88:	ad650944 	sw	a1,2372(t3)
47401d8c:	24060080 	li	a2,128
47401d90:	0dd0453e 	jal	474114f8 <strncpy>
47401d94:	02202821 	move	a1,s1
47401d98:	3c094741 	lui	t1,0x4741
47401d9c:	25233384 	addiu	v1,t1,13188
47401da0:	3c074741 	lui	a3,0x4741
47401da4:	8ec68e74 	lw	a2,-29068(s6)
47401da8:	8ea48e7c 	lw	a0,-29060(s5)
47401dac:	24ea2fe0 	addiu	t2,a3,12256
47401db0:	8c650000 	lw	a1,0(v1)
47401db4:	ac8a0000 	sw	t2,0(a0)
47401db8:	acde09d0 	sw	s8,2512(a2)
47401dbc:	24840004 	addiu	a0,a0,4
47401dc0:	0dd0453e 	jal	474114f8 <strncpy>
47401dc4:	24060080 	li	a2,128
47401dc8:	3c1f4741 	lui	ra,0x4741
47401dcc:	8eb88e7c 	lw	t8,-29060(s5)
47401dd0:	27f93388 	addiu	t9,ra,13192
47401dd4:	3c024741 	lui	v0,0x4741
47401dd8:	24482ffc 	addiu	t0,v0,12284
47401ddc:	8f250000 	lw	a1,0(t9)
47401de0:	af08008c 	sw	t0,140(t8)
47401de4:	27040090 	addiu	a0,t8,144
47401de8:	af000084 	sw	zero,132(t8)
47401dec:	0dd0453e 	jal	474114f8 <strncpy>
47401df0:	24060080 	li	a2,128
47401df4:	3c0e4741 	lui	t6,0x4741
47401df8:	8eac8e7c 	lw	t4,-29060(s5)
47401dfc:	25cd338c 	addiu	t5,t6,13196
47401e00:	3c164741 	lui	s6,0x4741
47401e04:	26cf3018 	addiu	t7,s6,12312
47401e08:	8da50000 	lw	a1,0(t5)
47401e0c:	ad8f0118 	sw	t7,280(t4)
47401e10:	2584011c 	addiu	a0,t4,284
47401e14:	ad940110 	sw	s4,272(t4)
47401e18:	0dd0453e 	jal	474114f8 <strncpy>
47401e1c:	24060080 	li	a2,128
47401e20:	8ea78e7c 	lw	a3,-29060(s5)
47401e24:	3c0a4741 	lui	t2,0x4741
47401e28:	25493390 	addiu	t1,t2,13200
47401e2c:	3c0b4741 	lui	t3,0x4741
47401e30:	24050002 	li	a1,2
47401e34:	25663034 	addiu	a2,t3,12340
47401e38:	ace5019c 	sw	a1,412(a3)
47401e3c:	8d250000 	lw	a1,0(t1)
47401e40:	ace601a4 	sw	a2,420(a3)
47401e44:	24e401a8 	addiu	a0,a3,424
47401e48:	0dd0453e 	jal	474114f8 <strncpy>
47401e4c:	24060080 	li	a2,128
47401e50:	3c1f4741 	lui	ra,0x4741
47401e54:	8ea88e7c 	lw	t0,-29060(s5)
47401e58:	27f93394 	addiu	t9,ra,13204
47401e5c:	3c034741 	lui	v1,0x4741
47401e60:	8f250000 	lw	a1,0(t9)
47401e64:	24623050 	addiu	v0,v1,12368
47401e68:	24040003 	li	a0,3
47401e6c:	ad040228 	sw	a0,552(t0)
47401e70:	ad020230 	sw	v0,560(t0)
47401e74:	25040234 	addiu	a0,t0,564
47401e78:	0dd0453e 	jal	474114f8 <strncpy>
47401e7c:	24060080 	li	a2,128
47401e80:	3c164741 	lui	s6,0x4741
47401e84:	8eae8e7c 	lw	t6,-29060(s5)
47401e88:	26cf3070 	addiu	t7,s6,12400
47401e8c:	24180004 	li	t8,4
47401e90:	add802b4 	sw	t8,692(t6)
47401e94:	adcf02bc 	sw	t7,700(t6)
47401e98:	25c402c0 	addiu	a0,t6,704
47401e9c:	02402821 	move	a1,s2
47401ea0:	0dd0453e 	jal	474114f8 <strncpy>
47401ea4:	24060080 	li	a2,128
47401ea8:	8eab8e7c 	lw	t3,-29060(s5)
47401eac:	3c0c4741 	lui	t4,0x4741
47401eb0:	3c064741 	lui	a2,0x4741
47401eb4:	24c73398 	addiu	a3,a2,13208
47401eb8:	25853090 	addiu	a1,t4,12432
47401ebc:	240d0005 	li	t5,5
47401ec0:	ad650348 	sw	a1,840(t3)
47401ec4:	8ce50000 	lw	a1,0(a3)
47401ec8:	ad6d0340 	sw	t5,832(t3)
47401ecc:	2564034c 	addiu	a0,t3,844
47401ed0:	0dd0453e 	jal	474114f8 <strncpy>
47401ed4:	24060080 	li	a2,128
47401ed8:	3c034741 	lui	v1,0x4741
47401edc:	8ea88e7c 	lw	t0,-29060(s5)
47401ee0:	3c094741 	lui	t1,0x4741
47401ee4:	2462339c 	addiu	v0,v1,13212
47401ee8:	252430ac 	addiu	a0,t1,12460
47401eec:	240a0007 	li	t2,7
47401ef0:	8c450000 	lw	a1,0(v0)
47401ef4:	ad0a03cc 	sw	t2,972(t0)
47401ef8:	ad0403d4 	sw	a0,980(t0)
47401efc:	24060080 	li	a2,128
47401f00:	250403d8 	addiu	a0,t0,984
47401f04:	0dd0453e 	jal	474114f8 <strncpy>
47401f08:	3c124741 	lui	s2,0x4741
47401f0c:	264f33a0 	addiu	t7,s2,13216
47401f10:	8eb68e7c 	lw	s6,-29060(s5)
47401f14:	3c194741 	lui	t9,0x4741
47401f18:	273830c4 	addiu	t8,t9,12484
47401f1c:	8de50000 	lw	a1,0(t7)
47401f20:	241f0006 	li	ra,6
47401f24:	aedf0458 	sw	ra,1112(s6)
47401f28:	aed80460 	sw	t8,1120(s6)
47401f2c:	26c40464 	addiu	a0,s6,1124
47401f30:	0dd0453e 	jal	474114f8 <strncpy>
47401f34:	24060080 	li	a2,128
47401f38:	8ea58e7c 	lw	a1,-29060(s5)
47401f3c:	3c0d4741 	lui	t5,0x4741
47401f40:	3c0b4741 	lui	t3,0x4741
47401f44:	25ac30e0 	addiu	t4,t5,12512
47401f48:	256633a4 	addiu	a2,t3,13220
47401f4c:	240e0008 	li	t6,8
47401f50:	acae04e4 	sw	t6,1252(a1)
47401f54:	acac04ec 	sw	t4,1260(a1)
47401f58:	24a404f0 	addiu	a0,a1,1264
47401f5c:	8cc50000 	lw	a1,0(a2)
47401f60:	0dd0453e 	jal	474114f8 <strncpy>
47401f64:	24060080 	li	a2,128
47401f68:	3c084741 	lui	t0,0x4741
47401f6c:	250333a8 	addiu	v1,t0,13224
47401f70:	3c0a4741 	lui	t2,0x4741
47401f74:	8ea48e7c 	lw	a0,-29060(s5)
47401f78:	25493100 	addiu	t1,t2,12544
47401f7c:	24070009 	li	a3,9
47401f80:	8c650000 	lw	a1,0(v1)
47401f84:	ac870570 	sw	a3,1392(a0)
47401f88:	ac890578 	sw	t1,1400(a0)
47401f8c:	24060080 	li	a2,128
47401f90:	2484057c 	addiu	a0,a0,1404
47401f94:	0dd0453e 	jal	474114f8 <strncpy>
47401f98:	3c164741 	lui	s6,0x4741
47401f9c:	26d233ac 	addiu	s2,s6,13228
47401fa0:	8eb88e7c 	lw	t8,-29060(s5)
47401fa4:	3c1f4741 	lui	ra,0x4741
47401fa8:	27f93120 	addiu	t9,ra,12576
47401fac:	8e450000 	lw	a1,0(s2)
47401fb0:	2402000a 	li	v0,10
47401fb4:	af190604 	sw	t9,1540(t8)
47401fb8:	27040608 	addiu	a0,t8,1544
47401fbc:	af0205fc 	sw	v0,1532(t8)
47401fc0:	0dd0453e 	jal	474114f8 <strncpy>
47401fc4:	24060080 	li	a2,128
47401fc8:	3c054741 	lui	a1,0x4741
47401fcc:	8eac8e7c 	lw	t4,-29060(s5)
47401fd0:	3c0e4741 	lui	t6,0x4741
47401fd4:	24ab33b0 	addiu	t3,a1,13232
47401fd8:	25cd3144 	addiu	t5,t6,12612
47401fdc:	240f000b 	li	t7,11
47401fe0:	8d650000 	lw	a1,0(t3)
47401fe4:	ad8f0688 	sw	t7,1672(t4)
47401fe8:	ad8d0690 	sw	t5,1680(t4)
47401fec:	25840694 	addiu	a0,t4,1684
47401ff0:	0dd0453e 	jal	474114f8 <strncpy>
47401ff4:	24060080 	li	a2,128
47401ff8:	3c084741 	lui	t0,0x4741
47401ffc:	8ea98e7c 	lw	t1,-29060(s5)
47402000:	250333b4 	addiu	v1,t0,13236
47402004:	3c074741 	lui	a3,0x4741
47402008:	24ea315c 	addiu	t2,a3,12636
4740200c:	8c650000 	lw	a1,0(v1)
47402010:	2406000c 	li	a2,12
47402014:	ad260714 	sw	a2,1812(t1)
47402018:	ad2a071c 	sw	t2,1820(t1)
4740201c:	25240720 	addiu	a0,t1,1824
47402020:	0dd0453e 	jal	474114f8 <strncpy>
47402024:	24060080 	li	a2,128
47402028:	3c184741 	lui	t8,0x4741
4740202c:	8eb98e7c 	lw	t9,-29060(s5)
47402030:	271633b8 	addiu	s6,t8,13240
47402034:	3c024741 	lui	v0,0x4741
47402038:	245f3178 	addiu	ra,v0,12664
4740203c:	2404000d 	li	a0,13
47402040:	8ec50000 	lw	a1,0(s6)
47402044:	af2407a0 	sw	a0,1952(t9)
47402048:	af3f07a8 	sw	ra,1960(t9)
4740204c:	272407ac 	addiu	a0,t9,1964
47402050:	0dd0453e 	jal	474114f8 <strncpy>
47402054:	24060080 	li	a2,128
47402058:	3c0c4741 	lui	t4,0x4741
4740205c:	8ead8e7c 	lw	t5,-29060(s5)
47402060:	3c0f4741 	lui	t7,0x4741
47402064:	258b33bc 	addiu	t3,t4,13244
47402068:	25ee3198 	addiu	t6,t7,12696
4740206c:	8d650000 	lw	a1,0(t3)
47402070:	2412000e 	li	s2,14
47402074:	25a40838 	addiu	a0,t5,2104
47402078:	adb2082c 	sw	s2,2092(t5)
4740207c:	adae0834 	sw	t6,2100(t5)
47402080:	0dd0453e 	jal	474114f8 <strncpy>
47402084:	24060080 	li	a2,128
47402088:	8eaa8e7c 	lw	t2,-29060(s5)
4740208c:	3c064741 	lui	a2,0x4741
47402090:	24c731b8 	addiu	a3,a2,12728
47402094:	2405000f 	li	a1,15
47402098:	ad4508b8 	sw	a1,2232(t2)
4740209c:	254408c4 	addiu	a0,t2,2244
474020a0:	ad4708c0 	sw	a3,2240(t2)
474020a4:	02002821 	move	a1,s0
474020a8:	0dd0453e 	jal	474114f8 <strncpy>
474020ac:	24060080 	li	a2,128
474020b0:	8ea48e7c 	lw	a0,-29060(s5)
474020b4:	3c084741 	lui	t0,0x4741
474020b8:	24090010 	li	t1,16
474020bc:	250331dc 	addiu	v1,t0,12764
474020c0:	ac890944 	sw	t1,2372(a0)
474020c4:	ac83094c 	sw	v1,2380(a0)
474020c8:	02202821 	move	a1,s1
474020cc:	24840950 	addiu	a0,a0,2384
474020d0:	0dd0453e 	jal	474114f8 <strncpy>
474020d4:	24060080 	li	a2,128
474020d8:	8ea28e7c 	lw	v0,-29060(s5)
474020dc:	1000fd68 	b	47401680 <applib_dir_cfg_init+0xc8>
474020e0:	ac5e09d0 	sw	s8,2512(v0)
474020e4:	0dd04202 	jal	47410808 <__errno>
474020e8:	3c154741 	lui	s5,0x4741
474020ec:	0dd041ff 	jal	474107fc <getpid>
474020f0:	0040b021 	move	s6,v0
474020f4:	3c144741 	lui	s4,0x4741
474020f8:	8ec50000 	lw	a1,0(s6)
474020fc:	3c124741 	lui	s2,0x4741
47402100:	264f1f34 	addiu	t7,s2,7988
47402104:	26a42a60 	addiu	a0,s5,10848
47402108:	00403021 	move	a2,v0
4740210c:	268731fc 	addiu	a3,s4,12796
47402110:	24130047 	li	s3,71
47402114:	afaf0014 	sw	t7,20(sp)
47402118:	afb30010 	sw	s3,16(sp)
4740211c:	0dd046c7 	jal	47411b1c <printf>
47402120:	afb10018 	sw	s1,24(sp)
47402124:	0dd0422c 	jal	474108b0 <close>
47402128:	02e02021 	move	a0,s7
4740212c:	3c0e4742 	lui	t6,0x4742
47402130:	3c0d4742 	lui	t5,0x4742
47402134:	00002021 	move	a0,zero
47402138:	afc08e78 	sw	zero,-29064(s8)
4740213c:	adc08e74 	sw	zero,-29068(t6)
47402140:	1000fd53 	b	47401690 <applib_dir_cfg_init+0xd8>
47402144:	ada08e7c 	sw	zero,-29060(t5)
47402148:	0dd04202 	jal	47410808 <__errno>
4740214c:	00000000 	nop
47402150:	0dd041ff 	jal	474107fc <getpid>
47402154:	00408021 	move	s0,v0
47402158:	8e050000 	lw	a1,0(s0)
4740215c:	3c064741 	lui	a2,0x4741
47402160:	3c094741 	lui	t1,0x4741
47402164:	3c074741 	lui	a3,0x4741
47402168:	24c42a98 	addiu	a0,a2,10904
4740216c:	240a0030 	li	t2,48
47402170:	25281f34 	addiu	t0,t1,7988
47402174:	00403021 	move	a2,v0
47402178:	24e731fc 	addiu	a3,a3,12796
4740217c:	afaa0010 	sw	t2,16(sp)
47402180:	afa80014 	sw	t0,20(sp)
47402184:	0dd046c7 	jal	47411b1c <printf>
47402188:	afb10018 	sw	s1,24(sp)
4740218c:	1000fd40 	b	47401690 <applib_dir_cfg_init+0xd8>
47402190:	00002021 	move	a0,zero

47402194 <applib_dir_cfg_deinit>:
47402194:	27bdffe0 	addiu	sp,sp,-32
47402198:	afb10014 	sw	s1,20(sp)
4740219c:	3c114742 	lui	s1,0x4742
474021a0:	8e2285f4 	lw	v0,-31244(s1)
474021a4:	afb00010 	sw	s0,16(sp)
474021a8:	afbf0018 	sw	ra,24(sp)
474021ac:	3c104741 	lui	s0,0x4741
474021b0:	10400012 	beqz	v0,474021fc <applib_dir_cfg_deinit+0x68>
474021b4:	00001821 	move	v1,zero
474021b8:	8e037020 	lw	v1,28704(s0)
474021bc:	18600005 	blez	v1,474021d4 <applib_dir_cfg_deinit+0x40>
474021c0:	00602021 	move	a0,v1
474021c4:	0dd0422c 	jal	474108b0 <close>
474021c8:	00000000 	nop
474021cc:	2404ffff 	li	a0,-1
474021d0:	ae047020 	sw	a0,28704(s0)
474021d4:	3c084742 	lui	t0,0x4742
474021d8:	3c074742 	lui	a3,0x4742
474021dc:	3c064742 	lui	a2,0x4742
474021e0:	3c054742 	lui	a1,0x4742
474021e4:	ad008e78 	sw	zero,-29064(t0)
474021e8:	ace08e74 	sw	zero,-29068(a3)
474021ec:	acc08e7c 	sw	zero,-29060(a2)
474021f0:	aca08e80 	sw	zero,-29056(a1)
474021f4:	ae2085f4 	sw	zero,-31244(s1)
474021f8:	24030001 	li	v1,1
474021fc:	8fbf0018 	lw	ra,24(sp)
47402200:	8fb10014 	lw	s1,20(sp)
47402204:	8fb00010 	lw	s0,16(sp)
47402208:	00601021 	move	v0,v1
4740220c:	03e00008 	jr	ra
47402210:	27bd0020 	addiu	sp,sp,32

47402214 <applib_dir_cfg_read>:
47402214:	27bdff40 	addiu	sp,sp,-192
47402218:	afb300ac 	sw	s3,172(sp)
4740221c:	afb100a4 	sw	s1,164(sp)
47402220:	afb000a0 	sw	s0,160(sp)
47402224:	00808821 	move	s1,a0
47402228:	00a09821 	move	s3,a1
4740222c:	00c08021 	move	s0,a2
47402230:	27a40020 	addiu	a0,sp,32
47402234:	00002821 	move	a1,zero
47402238:	24060080 	li	a2,128
4740223c:	afbf00b8 	sw	ra,184(sp)
47402240:	afb500b4 	sw	s5,180(sp)
47402244:	afb400b0 	sw	s4,176(sp)
47402248:	0dd045f0 	jal	474117c0 <memset>
4740224c:	afb200a8 	sw	s2,168(sp)
47402250:	12200028 	beqz	s1,474022f4 <applib_dir_cfg_read+0xe0>
47402254:	3c064742 	lui	a2,0x4742
47402258:	8cc585f4 	lw	a1,-31244(a2)
4740225c:	10a0001b 	beqz	a1,474022cc <applib_dir_cfg_read+0xb8>
47402260:	00002021 	move	a0,zero
47402264:	16000004 	bnez	s0,47402278 <applib_dir_cfg_read+0x64>
47402268:	24090001 	li	t1,1
4740226c:	8e2a0088 	lw	t2,136(s1)
47402270:	11490016 	beq	t2,t1,474022cc <applib_dir_cfg_read+0xb8>
47402274:	24040001 	li	a0,1
47402278:	8e240000 	lw	a0,0(s1)
4740227c:	27a50020 	addiu	a1,sp,32
47402280:	0dd046b8 	jal	47411ae0 <get_config>
47402284:	24060080 	li	a2,128
47402288:	0440002c 	bltz	v0,4740233c <applib_dir_cfg_read+0x128>
4740228c:	26320004 	addiu	s2,s1,4
47402290:	0dd046bb 	jal	47411aec <os_sched_lock>
47402294:	00000000 	nop
47402298:	12600004 	beqz	s3,474022ac <applib_dir_cfg_read+0x98>
4740229c:	02602821 	move	a1,s3
474022a0:	02402021 	move	a0,s2
474022a4:	0dd0453e 	jal	474114f8 <strncpy>
474022a8:	24060080 	li	a2,128
474022ac:	02402021 	move	a0,s2
474022b0:	27a50020 	addiu	a1,sp,32
474022b4:	24060080 	li	a2,128
474022b8:	0dd04526 	jal	47411498 <strncat>
474022bc:	24120001 	li	s2,1
474022c0:	0dd046be 	jal	47411af8 <os_sched_unlock>
474022c4:	ae320088 	sw	s2,136(s1)
474022c8:	24040001 	li	a0,1
474022cc:	8fbf00b8 	lw	ra,184(sp)
474022d0:	8fb500b4 	lw	s5,180(sp)
474022d4:	8fb400b0 	lw	s4,176(sp)
474022d8:	8fb300ac 	lw	s3,172(sp)
474022dc:	8fb200a8 	lw	s2,168(sp)
474022e0:	8fb100a4 	lw	s1,164(sp)
474022e4:	8fb000a0 	lw	s0,160(sp)
474022e8:	00801021 	move	v0,a0
474022ec:	03e00008 	jr	ra
474022f0:	27bd00c0 	addiu	sp,sp,192
474022f4:	0dd04202 	jal	47410808 <__errno>
474022f8:	00000000 	nop
474022fc:	0dd041ff 	jal	474107fc <getpid>
47402300:	00408021 	move	s0,v0
47402304:	8e050000 	lw	a1,0(s0)
47402308:	3c034741 	lui	v1,0x4741
4740230c:	3c044741 	lui	a0,0x4741
47402310:	3c074741 	lui	a3,0x4741
47402314:	2484320c 	addiu	a0,a0,12812
47402318:	00403021 	move	a2,v0
4740231c:	24080159 	li	t0,345
47402320:	24621f48 	addiu	v0,v1,8008
47402324:	24e731fc 	addiu	a3,a3,12796
47402328:	afa80010 	sw	t0,16(sp)
4740232c:	0dd046c7 	jal	47411b1c <printf>
47402330:	afa20014 	sw	v0,20(sp)
47402334:	1000ffe5 	b	474022cc <applib_dir_cfg_read+0xb8>
47402338:	00002021 	move	a0,zero
4740233c:	0dd04202 	jal	47410808 <__errno>
47402340:	00000000 	nop
47402344:	0dd041ff 	jal	474107fc <getpid>
47402348:	0040a021 	move	s4,v0
4740234c:	3c0f4741 	lui	t7,0x4741
47402350:	8e850000 	lw	a1,0(s4)
47402354:	8e2b0000 	lw	t3,0(s1)
47402358:	25f531fc 	addiu	s5,t7,12796
4740235c:	3c0e4741 	lui	t6,0x4741
47402360:	3c0d4741 	lui	t5,0x4741
47402364:	25d41f48 	addiu	s4,t6,8008
47402368:	25a43258 	addiu	a0,t5,12888
4740236c:	240c016a 	li	t4,362
47402370:	02a03821 	move	a3,s5
47402374:	00403021 	move	a2,v0
47402378:	afac0010 	sw	t4,16(sp)
4740237c:	afab0018 	sw	t3,24(sp)
47402380:	0dd046c7 	jal	47411b1c <printf>
47402384:	afb40014 	sw	s4,20(sp)
47402388:	02402821 	move	a1,s2
4740238c:	24060080 	li	a2,128
47402390:	0dd0453e 	jal	474114f8 <strncpy>
47402394:	27a40020 	addiu	a0,sp,32
47402398:	0dd0451e 	jal	47411478 <strlen>
4740239c:	02402021 	move	a0,s2
474023a0:	8e240000 	lw	a0,0(s1)
474023a4:	24460001 	addiu	a2,v0,1
474023a8:	0dd046b0 	jal	47411ac0 <set_config>
474023ac:	02402821 	move	a1,s2
474023b0:	0441ffb7 	bgez	v0,47402290 <applib_dir_cfg_read+0x7c>
474023b4:	00000000 	nop
474023b8:	0dd04202 	jal	47410808 <__errno>
474023bc:	00000000 	nop
474023c0:	0dd041ff 	jal	474107fc <getpid>
474023c4:	00408021 	move	s0,v0
474023c8:	8e050000 	lw	a1,0(s0)
474023cc:	8e380000 	lw	t8,0(s1)
474023d0:	3c194741 	lui	t9,0x4741
474023d4:	02a03821 	move	a3,s5
474023d8:	272432b0 	addiu	a0,t9,12976
474023dc:	2415016e 	li	s5,366
474023e0:	00403021 	move	a2,v0
474023e4:	afb50010 	sw	s5,16(sp)
474023e8:	afb40014 	sw	s4,20(sp)
474023ec:	0dd046c7 	jal	47411b1c <printf>
474023f0:	afb80018 	sw	t8,24(sp)
474023f4:	1000ffa6 	b	47402290 <applib_dir_cfg_read+0x7c>
474023f8:	00000000 	nop

474023fc <applib_dir_cfg_read_all>:
474023fc:	27bdffd0 	addiu	sp,sp,-48
47402400:	afb40028 	sw	s4,40(sp)
47402404:	afb30024 	sw	s3,36(sp)
47402408:	afb20020 	sw	s2,32(sp)
4740240c:	afbf002c 	sw	ra,44(sp)
47402410:	afb1001c 	sw	s1,28(sp)
47402414:	afb00018 	sw	s0,24(sp)
47402418:	00a09021 	move	s2,a1
4740241c:	00c0a021 	move	s4,a2
47402420:	1080001b 	beqz	a0,47402490 <applib_dir_cfg_read_all+0x94>
47402424:	00e09821 	move	s3,a3
47402428:	3c064742 	lui	a2,0x4742
4740242c:	8cc585f4 	lw	a1,-31244(a2)
47402430:	10a0000f 	beqz	a1,47402470 <applib_dir_cfg_read_all+0x74>
47402434:	00001021 	move	v0,zero
47402438:	1a40000c 	blez	s2,4740246c <applib_dir_cfg_read_all+0x70>
4740243c:	00008821 	move	s1,zero
47402440:	00808021 	move	s0,a0
47402444:	02002021 	move	a0,s0
47402448:	02802821 	move	a1,s4
4740244c:	02603021 	move	a2,s3
47402450:	0dd00885 	jal	47402214 <applib_dir_cfg_read>
47402454:	26310001 	addiu	s1,s1,1
47402458:	2610008c 	addiu	s0,s0,140
4740245c:	1040001c 	beqz	v0,474024d0 <applib_dir_cfg_read_all+0xd4>
47402460:	0232182a 	slt	v1,s1,s2
47402464:	1460fff8 	bnez	v1,47402448 <applib_dir_cfg_read_all+0x4c>
47402468:	02002021 	move	a0,s0
4740246c:	24020001 	li	v0,1
47402470:	8fbf002c 	lw	ra,44(sp)
47402474:	8fb40028 	lw	s4,40(sp)
47402478:	8fb30024 	lw	s3,36(sp)
4740247c:	8fb20020 	lw	s2,32(sp)
47402480:	8fb1001c 	lw	s1,28(sp)
47402484:	8fb00018 	lw	s0,24(sp)
47402488:	03e00008 	jr	ra
4740248c:	27bd0030 	addiu	sp,sp,48
47402490:	0dd04202 	jal	47410808 <__errno>
47402494:	00000000 	nop
47402498:	0dd041ff 	jal	474107fc <getpid>
4740249c:	00408021 	move	s0,v0
474024a0:	8e050000 	lw	a1,0(s0)
474024a4:	3c044741 	lui	a0,0x4741
474024a8:	3c074741 	lui	a3,0x4741
474024ac:	3c034741 	lui	v1,0x4741
474024b0:	00403021 	move	a2,v0
474024b4:	24080187 	li	t0,391
474024b8:	24621f5c 	addiu	v0,v1,8028
474024bc:	248432ec 	addiu	a0,a0,13036
474024c0:	24e731fc 	addiu	a3,a3,12796
474024c4:	afa80010 	sw	t0,16(sp)
474024c8:	0dd046c7 	jal	47411b1c <printf>
474024cc:	afa20014 	sw	v0,20(sp)
474024d0:	8fbf002c 	lw	ra,44(sp)
474024d4:	8fb40028 	lw	s4,40(sp)
474024d8:	8fb30024 	lw	s3,36(sp)
474024dc:	8fb20020 	lw	s2,32(sp)
474024e0:	8fb1001c 	lw	s1,28(sp)
474024e4:	8fb00018 	lw	s0,24(sp)
474024e8:	00001021 	move	v0,zero
474024ec:	03e00008 	jr	ra
474024f0:	27bd0030 	addiu	sp,sp,48

474024f4 <applib_dir_cfg_find>:
474024f4:	27bdffd0 	addiu	sp,sp,-48
474024f8:	afb10024 	sw	s1,36(sp)
474024fc:	afbf0028 	sw	ra,40(sp)
47402500:	afb00020 	sw	s0,32(sp)
47402504:	1080002a 	beqz	a0,474025b0 <applib_dir_cfg_find+0xbc>
47402508:	00c08821 	move	s1,a2
4740250c:	3c094742 	lui	t1,0x4742
47402510:	8d2685f4 	lw	a2,-31244(t1)
47402514:	10c0001b 	beqz	a2,47402584 <applib_dir_cfg_find+0x90>
47402518:	00001021 	move	v0,zero
4740251c:	18a00007 	blez	a1,4740253c <applib_dir_cfg_find+0x48>
47402520:	00003021 	move	a2,zero
47402524:	8c8a0084 	lw	t2,132(a0)
47402528:	24c60001 	addiu	a2,a2,1
4740252c:	1151001a 	beq	t2,s1,47402598 <applib_dir_cfg_find+0xa4>
47402530:	00c5182a 	slt	v1,a2,a1
47402534:	1460fffb 	bnez	v1,47402524 <applib_dir_cfg_find+0x30>
47402538:	2484008c 	addiu	a0,a0,140
4740253c:	0dd04202 	jal	47410808 <__errno>
47402540:	00000000 	nop
47402544:	0dd041ff 	jal	474107fc <getpid>
47402548:	00408021 	move	s0,v0
4740254c:	8e050000 	lw	a1,0(s0)
47402550:	3c0f4741 	lui	t7,0x4741
47402554:	3c0e4741 	lui	t6,0x4741
47402558:	3c0c4741 	lui	t4,0x4741
4740255c:	240d01b4 	li	t5,436
47402560:	258b1f74 	addiu	t3,t4,8052
47402564:	25e43338 	addiu	a0,t7,13112
47402568:	00403021 	move	a2,v0
4740256c:	25c731fc 	addiu	a3,t6,12796
47402570:	afad0010 	sw	t5,16(sp)
47402574:	afab0014 	sw	t3,20(sp)
47402578:	0dd046c7 	jal	47411b1c <printf>
4740257c:	afb10018 	sw	s1,24(sp)
47402580:	00001021 	move	v0,zero
47402584:	8fbf0028 	lw	ra,40(sp)
47402588:	8fb10024 	lw	s1,36(sp)
4740258c:	8fb00020 	lw	s0,32(sp)
47402590:	03e00008 	jr	ra
47402594:	27bd0030 	addiu	sp,sp,48
47402598:	8fbf0028 	lw	ra,40(sp)
4740259c:	8fb10024 	lw	s1,36(sp)
474025a0:	8fb00020 	lw	s0,32(sp)
474025a4:	00801021 	move	v0,a0
474025a8:	03e00008 	jr	ra
474025ac:	27bd0030 	addiu	sp,sp,48
474025b0:	0dd04202 	jal	47410808 <__errno>
474025b4:	00000000 	nop
474025b8:	0dd041ff 	jal	474107fc <getpid>
474025bc:	00408021 	move	s0,v0
474025c0:	8e050000 	lw	a1,0(s0)
474025c4:	3c034741 	lui	v1,0x4741
474025c8:	3c044741 	lui	a0,0x4741
474025cc:	3c074741 	lui	a3,0x4741
474025d0:	00403021 	move	a2,v0
474025d4:	240801a2 	li	t0,418
474025d8:	24621f74 	addiu	v0,v1,8052
474025dc:	248432ec 	addiu	a0,a0,13036
474025e0:	24e731fc 	addiu	a3,a3,12796
474025e4:	afa80010 	sw	t0,16(sp)
474025e8:	0dd046c7 	jal	47411b1c <printf>
474025ec:	afa20014 	sw	v0,20(sp)
474025f0:	1000ffe4 	b	47402584 <applib_dir_cfg_find+0x90>
474025f4:	00001021 	move	v0,zero

474025f8 <_make_dir>:
474025f8:	27bdfbd8 	addiu	sp,sp,-1064
474025fc:	afb3041c 	sw	s3,1052(sp)
47402600:	00002821 	move	a1,zero
47402604:	00809821 	move	s3,a0
47402608:	24060400 	li	a2,1024
4740260c:	27a40010 	addiu	a0,sp,16
47402610:	afb10414 	sw	s1,1044(sp)
47402614:	afbf0424 	sw	ra,1060(sp)
47402618:	afb40420 	sw	s4,1056(sp)
4740261c:	afb20418 	sw	s2,1048(sp)
47402620:	0dd045f0 	jal	474117c0 <memset>
47402624:	afb00410 	sw	s0,1040(sp)
47402628:	82620000 	lb	v0,0(s3)
4740262c:	3843002f 	xori	v1,v0,0x2f
47402630:	2c710001 	sltiu	s1,v1,1
47402634:	02711821 	addu	v1,s3,s1
47402638:	80620000 	lb	v0,0(v1)
4740263c:	10400016 	beqz	v0,47402698 <_make_dir+0xa0>
47402640:	00003821 	move	a3,zero
47402644:	00608021 	move	s0,v1
47402648:	2414002f 	li	s4,47
4740264c:	10000004 	b	47402660 <_make_dir+0x68>
47402650:	27b20010 	addiu	s2,sp,16
47402654:	82020000 	lb	v0,0(s0)
47402658:	1040000f 	beqz	v0,47402698 <_make_dir+0xa0>
4740265c:	26310001 	addiu	s1,s1,1
47402660:	26100001 	addiu	s0,s0,1
47402664:	02273023 	subu	a2,s1,a3
47402668:	02472021 	addu	a0,s2,a3
4740266c:	1454fff9 	bne	v0,s4,47402654 <_make_dir+0x5c>
47402670:	02672821 	addu	a1,s3,a3
47402674:	0dd04570 	jal	474115c0 <memcpy>
47402678:	00000000 	nop
4740267c:	02402021 	move	a0,s2
47402680:	0dd04229 	jal	474108a4 <mkdir>
47402684:	24050309 	li	a1,777
47402688:	82020000 	lb	v0,0(s0)
4740268c:	02203821 	move	a3,s1
47402690:	1440fff3 	bnez	v0,47402660 <_make_dir+0x68>
47402694:	26310001 	addiu	s1,s1,1
47402698:	02273023 	subu	a2,s1,a3
4740269c:	24c5fffe 	addiu	a1,a2,-2
474026a0:	2ca403fe 	sltiu	a0,a1,1022
474026a4:	1480000b 	bnez	a0,474026d4 <_make_dir+0xdc>
474026a8:	8fbf0424 	lw	ra,1060(sp)
474026ac:	8fb40420 	lw	s4,1056(sp)
474026b0:	8fb3041c 	lw	s3,1052(sp)
474026b4:	8fb20418 	lw	s2,1048(sp)
474026b8:	8fb10414 	lw	s1,1044(sp)
474026bc:	8fb00410 	lw	s0,1040(sp)
474026c0:	24070001 	li	a3,1
474026c4:	3c064742 	lui	a2,0x4742
474026c8:	27bd0428 	addiu	sp,sp,1064
474026cc:	03e00008 	jr	ra
474026d0:	acc785f8 	sw	a3,-31240(a2)
474026d4:	27b00010 	addiu	s0,sp,16
474026d8:	02672821 	addu	a1,s3,a3
474026dc:	0dd04570 	jal	474115c0 <memcpy>
474026e0:	02072021 	addu	a0,s0,a3
474026e4:	02002021 	move	a0,s0
474026e8:	0dd04229 	jal	474108a4 <mkdir>
474026ec:	24050309 	li	a1,777
474026f0:	8fbf0424 	lw	ra,1060(sp)
474026f4:	8fb40420 	lw	s4,1056(sp)
474026f8:	8fb3041c 	lw	s3,1052(sp)
474026fc:	8fb20418 	lw	s2,1048(sp)
47402700:	8fb10414 	lw	s1,1044(sp)
47402704:	8fb00410 	lw	s0,1040(sp)
47402708:	24070001 	li	a3,1
4740270c:	3c064742 	lui	a2,0x4742
47402710:	27bd0428 	addiu	sp,sp,1064
47402714:	03e00008 	jr	ra
47402718:	acc785f8 	sw	a3,-31240(a2)

4740271c <set_user_bg_pic>:
4740271c:	27bdf758 	addiu	sp,sp,-2216
47402720:	afb20888 	sw	s2,2184(sp)
47402724:	afbf08a4 	sw	ra,2212(sp)
47402728:	afbe08a0 	sw	s8,2208(sp)
4740272c:	afb7089c 	sw	s7,2204(sp)
47402730:	afb60898 	sw	s6,2200(sp)
47402734:	afb50894 	sw	s5,2196(sp)
47402738:	afb40890 	sw	s4,2192(sp)
4740273c:	afb3088c 	sw	s3,2188(sp)
47402740:	afb10884 	sw	s1,2180(sp)
47402744:	afb00880 	sw	s0,2176(sp)
47402748:	00809021 	move	s2,a0
4740274c:	0dd02bfd 	jal	4740aff4 <sty_get_screen_rotation>
47402750:	afa608b0 	sw	a2,2224(sp)
47402754:	afa20874 	sw	v0,2164(sp)
47402758:	3c024742 	lui	v0,0x4742
4740275c:	8c4385f8 	lw	v1,-31240(v0)
47402760:	106000f2 	beqz	v1,47402b2c <set_user_bg_pic+0x410>
47402764:	27a40818 	addiu	a0,sp,2072
47402768:	02402821 	move	a1,s2
4740276c:	0dd04570 	jal	474115c0 <memcpy>
47402770:	24060044 	li	a2,68
47402774:	8fb508b0 	lw	s5,2224(sp)
47402778:	8fb10874 	lw	s1,2164(sp)
4740277c:	12b10021 	beq	s5,s1,47402804 <set_user_bg_pic+0xe8>
47402780:	8fa40830 	lw	a0,2096(sp)
47402784:	0dd046e8 	jal	47411ba0 <sys_mem_allocate>
47402788:	24050011 	li	a1,17
4740278c:	00407021 	move	t6,v0
47402790:	10400116 	beqz	v0,47402bec <set_user_bg_pic+0x4d0>
47402794:	afa2082c 	sw	v0,2092(sp)
47402798:	8e4a0004 	lw	t2,4(s2)
4740279c:	8e4b0008 	lw	t3,8(s2)
474027a0:	8e440014 	lw	a0,20(s2)
474027a4:	afaa0820 	sw	t2,2080(sp)
474027a8:	afab081c 	sw	t3,2076(sp)
474027ac:	19400015 	blez	t2,47402804 <set_user_bg_pic+0xe8>
474027b0:	00006821 	move	t5,zero
474027b4:	000b782a 	slt	t7,zero,t3
474027b8:	00006021 	move	t4,zero
474027bc:	000a4840 	sll	t1,t2,0x1
474027c0:	11e0000b 	beqz	t7,474027f0 <set_user_bg_pic+0xd4>
474027c4:	000cf840 	sll	ra,t4,0x1
474027c8:	03ee3821 	addu	a3,ra,t6
474027cc:	01243021 	addu	a2,t1,a0
474027d0:	000a4040 	sll	t0,t2,0x1
474027d4:	01601821 	move	v1,t3
474027d8:	94c2fffe 	lhu	v0,-2(a2)
474027dc:	2463ffff 	addiu	v1,v1,-1
474027e0:	a4e20000 	sh	v0,0(a3)
474027e4:	00c83021 	addu	a2,a2,t0
474027e8:	1460fffb 	bnez	v1,474027d8 <set_user_bg_pic+0xbc>
474027ec:	24e70002 	addiu	a3,a3,2
474027f0:	25ad0001 	addiu	t5,t5,1
474027f4:	01aa182a 	slt	v1,t5,t2
474027f8:	2529fffe 	addiu	t1,t1,-2
474027fc:	1460fff0 	bnez	v1,474027c0 <set_user_bg_pic+0xa4>
47402800:	018b6021 	addu	t4,t4,t3
47402804:	3c084741 	lui	t0,0x4741
47402808:	250433c0 	addiu	a0,t0,13248
4740280c:	afa40870 	sw	a0,2160(sp)
47402810:	80820000 	lb	v0,0(a0)
47402814:	104000b2 	beqz	v0,47402ae0 <set_user_bg_pic+0x3c4>
47402818:	3c094741 	lui	t1,0x4741
4740281c:	00402821 	move	a1,v0
47402820:	afa90878 	sw	t1,2168(sp)
47402824:	38b0003b 	xori	s0,a1,0x3b
47402828:	0005382b 	sltu	a3,zero,a1
4740282c:	0010302b 	sltu	a2,zero,s0
47402830:	00e65024 	and	t2,a3,a2
47402834:	1140000b 	beqz	t2,47402864 <set_user_bg_pic+0x148>
47402838:	8fa50870 	lw	a1,2160(sp)
4740283c:	8fb40870 	lw	s4,2160(sp)
47402840:	26930001 	addiu	s3,s4,1
47402844:	afb30870 	sw	s3,2160(sp)
47402848:	826e0000 	lb	t6,0(s3)
4740284c:	39cf003b 	xori	t7,t6,0x3b
47402850:	000f682b 	sltu	t5,zero,t7
47402854:	000e602b 	sltu	t4,zero,t6
47402858:	018d5824 	and	t3,t4,t5
4740285c:	1560fff8 	bnez	t3,47402840 <set_user_bg_pic+0x124>
47402860:	8fb40870 	lw	s4,2160(sp)
47402864:	8fb70870 	lw	s7,2160(sp)
47402868:	27a40418 	addiu	a0,sp,1048
4740286c:	02e59023 	subu	s2,s7,a1
47402870:	02403021 	move	a2,s2
47402874:	0dd04570 	jal	474115c0 <memcpy>
47402878:	3c154741 	lui	s5,0x4741
4740287c:	27b60018 	addiu	s6,sp,24
47402880:	26a537f0 	addiu	a1,s5,14320
47402884:	02d28821 	addu	s1,s6,s2
47402888:	8ca40000 	lw	a0,0(a1)
4740288c:	24060400 	li	a2,1024
47402890:	27a50018 	addiu	a1,sp,24
47402894:	0dd046b8 	jal	47411ae0 <get_config>
47402898:	a2200400 	sb	zero,1024(s1)
4740289c:	044000ef 	bltz	v0,47402c5c <set_user_bg_pic+0x540>
474028a0:	8faa08b0 	lw	t2,2224(sp)
474028a4:	3c044741 	lui	a0,0x4741
474028a8:	394700b4 	xori	a3,t2,0xb4
474028ac:	2ce90001 	sltiu	t1,a3,1
474028b0:	2d480001 	sltiu	t0,t2,1
474028b4:	01091025 	or	v0,t0,t1
474028b8:	14400003 	bnez	v0,474028c8 <set_user_bg_pic+0x1ac>
474028bc:	248533dc 	addiu	a1,a0,13276
474028c0:	3c064741 	lui	a2,0x4741
474028c4:	24c533e8 	addiu	a1,a2,13288
474028c8:	0dd044dc 	jal	47411370 <strcat>
474028cc:	27a40018 	addiu	a0,sp,24
474028d0:	27a40018 	addiu	a0,sp,24
474028d4:	0dd044dc 	jal	47411370 <strcat>
474028d8:	27a50418 	addiu	a1,sp,1048
474028dc:	27a40018 	addiu	a0,sp,24
474028e0:	0dd04250 	jal	47410940 <open>
474028e4:	24050601 	li	a1,1537
474028e8:	240bffff 	li	t3,-1
474028ec:	104b00f7 	beq	v0,t3,47402ccc <set_user_bg_pic+0x5b0>
474028f0:	00409821 	move	s3,v0
474028f4:	8fb80818 	lw	t8,2072(sp)
474028f8:	00002821 	move	a1,zero
474028fc:	27a40860 	addiu	a0,sp,2144
47402900:	24060010 	li	a2,16
47402904:	3b170001 	xori	s7,t8,0x1
47402908:	0dd045f0 	jal	474117c0 <memset>
4740290c:	24150002 	li	s5,2
47402910:	24140003 	li	s4,3
47402914:	8fa50820 	lw	a1,2080(sp)
47402918:	8fb2081c 	lw	s2,2076(sp)
4740291c:	02b7a00b 	movn	s4,s5,s7
47402920:	02602021 	move	a0,s3
47402924:	24060010 	li	a2,16
47402928:	00003821 	move	a3,zero
4740292c:	24160025 	li	s6,37
47402930:	a7a5086a 	sh	a1,2154(sp)
47402934:	afb60860 	sw	s6,2144(sp)
47402938:	a7b20868 	sh	s2,2152(sp)
4740293c:	0dd04226 	jal	47410898 <ftruncate>
47402940:	a3b4086c 	sb	s4,2156(sp)
47402944:	02602021 	move	a0,s3
47402948:	00003021 	move	a2,zero
4740294c:	00003821 	move	a3,zero
47402950:	0dd04247 	jal	4741091c <lseek>
47402954:	afb50010 	sw	s5,16(sp)
47402958:	8fb1081c 	lw	s1,2076(sp)
4740295c:	24050011 	li	a1,17
47402960:	7234b002 	mul	s6,s1,s4
47402964:	0dd046e8 	jal	47411ba0 <sys_mem_allocate>
47402968:	02c02021 	move	a0,s6
4740296c:	104000e8 	beqz	v0,47402d10 <set_user_bg_pic+0x5f4>
47402970:	00408821 	move	s1,v0
47402974:	00402021 	move	a0,v0
47402978:	00002821 	move	a1,zero
4740297c:	0dd045f0 	jal	474117c0 <memset>
47402980:	02c03021 	move	a2,s6
47402984:	97ab0868 	lhu	t3,2152(sp)
47402988:	8fa6081c 	lw	a2,2076(sp)
4740298c:	93a4086c 	lbu	a0,2156(sp)
47402990:	01665023 	subu	t2,t3,a2
47402994:	000a4042 	srl	t0,t2,0x1
47402998:	97a7086a 	lhu	a3,2154(sp)
4740299c:	8fa50820 	lw	a1,2080(sp)
474029a0:	71041002 	mul	v0,t0,a0
474029a4:	00e54823 	subu	t1,a3,a1
474029a8:	0009a842 	srl	s5,t1,0x1
474029ac:	afa2087c 	sw	v0,2172(sp)
474029b0:	12a0000c 	beqz	s5,474029e4 <set_user_bg_pic+0x2c8>
474029b4:	00009021 	move	s2,zero
474029b8:	02a08021 	move	s0,s5
474029bc:	2610ffff 	addiu	s0,s0,-1
474029c0:	02602021 	move	a0,s3
474029c4:	02202821 	move	a1,s1
474029c8:	0dd04244 	jal	47410910 <write>
474029cc:	02c03021 	move	a2,s6
474029d0:	1600fffb 	bnez	s0,474029c0 <set_user_bg_pic+0x2a4>
474029d4:	2610ffff 	addiu	s0,s0,-1
474029d8:	8fa6081c 	lw	a2,2076(sp)
474029dc:	8fa50820 	lw	a1,2080(sp)
474029e0:	02a09021 	move	s2,s5
474029e4:	00b56821 	addu	t5,a1,s5
474029e8:	024d602a 	slt	t4,s2,t5
474029ec:	70d4a002 	mul	s4,a2,s4
474029f0:	11800024 	beqz	t4,47402a84 <set_user_bg_pic+0x368>
474029f4:	00008021 	move	s0,zero
474029f8:	8fa6087c 	lw	a2,2172(sp)
474029fc:	02d47023 	subu	t6,s6,s4
47402a00:	01c6f023 	subu	s8,t6,a2
47402a04:	0014b82a 	slt	s7,zero,s4
47402a08:	8fa6087c 	lw	a2,2172(sp)
47402a0c:	02602021 	move	a0,s3
47402a10:	0dd04244 	jal	47410910 <write>
47402a14:	02202821 	move	a1,s1
47402a18:	8faf082c 	lw	t7,2092(sp)
47402a1c:	02602021 	move	a0,s3
47402a20:	01f02821 	addu	a1,t7,s0
47402a24:	0dd04244 	jal	47410910 <write>
47402a28:	02803021 	move	a2,s4
47402a2c:	02602021 	move	a0,s3
47402a30:	02202821 	move	a1,s1
47402a34:	0dd04244 	jal	47410910 <write>
47402a38:	03c03021 	move	a2,s8
47402a3c:	12e0000b 	beqz	s7,47402a6c <set_user_bg_pic+0x350>
47402a40:	8fb8082c 	lw	t8,2092(sp)
47402a44:	8fa60864 	lw	a2,2148(sp)
47402a48:	02182821 	addu	a1,s0,t8
47402a4c:	02802021 	move	a0,s4
47402a50:	90bf0000 	lbu	ra,0(a1)
47402a54:	2484ffff 	addiu	a0,a0,-1
47402a58:	00df3021 	addu	a2,a2,ra
47402a5c:	afa60864 	sw	a2,2148(sp)
47402a60:	26100001 	addiu	s0,s0,1
47402a64:	1480fffa 	bnez	a0,47402a50 <set_user_bg_pic+0x334>
47402a68:	24a50001 	addiu	a1,a1,1
47402a6c:	8fa50820 	lw	a1,2080(sp)
47402a70:	26520001 	addiu	s2,s2,1
47402a74:	00b51021 	addu	v0,a1,s5
47402a78:	0242182a 	slt	v1,s2,v0
47402a7c:	5460ffe3 	bnezl	v1,47402a0c <set_user_bg_pic+0x2f0>
47402a80:	8fa6087c 	lw	a2,2172(sp)
47402a84:	0245a82a 	slt	s5,s2,a1
47402a88:	16a00043 	bnez	s5,47402b98 <set_user_bg_pic+0x47c>
47402a8c:	02202821 	move	a1,s1
47402a90:	00003821 	move	a3,zero
47402a94:	02602021 	move	a0,s3
47402a98:	00003021 	move	a2,zero
47402a9c:	0dd04247 	jal	4741091c <lseek>
47402aa0:	afa00010 	sw	zero,16(sp)
47402aa4:	02602021 	move	a0,s3
47402aa8:	27a50860 	addiu	a1,sp,2144
47402aac:	0dd04244 	jal	47410910 <write>
47402ab0:	24060010 	li	a2,16
47402ab4:	0dd046eb 	jal	47411bac <sys_mem_free>
47402ab8:	02202021 	move	a0,s1
47402abc:	0dd0422c 	jal	474108b0 <close>
47402ac0:	02602021 	move	a0,s3
47402ac4:	8fa40870 	lw	a0,2160(sp)
47402ac8:	2413003b 	li	s3,59
47402acc:	80830000 	lb	v1,0(a0)
47402ad0:	50730043 	beql	v1,s3,47402be0 <set_user_bg_pic+0x4c4>
47402ad4:	24910001 	addiu	s1,a0,1
47402ad8:	1460ff52 	bnez	v1,47402824 <set_user_bg_pic+0x108>
47402adc:	00602821 	move	a1,v1
47402ae0:	8fb608b0 	lw	s6,2224(sp)
47402ae4:	8fb20874 	lw	s2,2164(sp)
47402ae8:	12d20004 	beq	s6,s2,47402afc <set_user_bg_pic+0x3e0>
47402aec:	8fbf08a4 	lw	ra,2212(sp)
47402af0:	0dd046eb 	jal	47411bac <sys_mem_free>
47402af4:	8fa4082c 	lw	a0,2092(sp)
47402af8:	8fbf08a4 	lw	ra,2212(sp)
47402afc:	8fbe08a0 	lw	s8,2208(sp)
47402b00:	8fb7089c 	lw	s7,2204(sp)
47402b04:	8fb60898 	lw	s6,2200(sp)
47402b08:	8fb50894 	lw	s5,2196(sp)
47402b0c:	8fb40890 	lw	s4,2192(sp)
47402b10:	8fb3088c 	lw	s3,2188(sp)
47402b14:	8fb20888 	lw	s2,2184(sp)
47402b18:	8fb10884 	lw	s1,2180(sp)
47402b1c:	8fb00880 	lw	s0,2176(sp)
47402b20:	24020001 	li	v0,1
47402b24:	03e00008 	jr	ra
47402b28:	27bd08a8 	addiu	sp,sp,2216
47402b2c:	3c044741 	lui	a0,0x4741
47402b30:	249334e8 	addiu	s3,a0,13544
47402b34:	27b10018 	addiu	s1,sp,24
47402b38:	02602021 	move	a0,s3
47402b3c:	02202821 	move	a1,s1
47402b40:	0dd046b8 	jal	47411ae0 <get_config>
47402b44:	24060400 	li	a2,1024
47402b48:	04400084 	bltz	v0,47402d5c <set_user_bg_pic+0x640>
47402b4c:	3c054741 	lui	a1,0x4741
47402b50:	24a533e8 	addiu	a1,a1,13288
47402b54:	0dd044dc 	jal	47411370 <strcat>
47402b58:	02202021 	move	a0,s1
47402b5c:	0dd0097e 	jal	474025f8 <_make_dir>
47402b60:	02202021 	move	a0,s1
47402b64:	02602021 	move	a0,s3
47402b68:	02202821 	move	a1,s1
47402b6c:	0dd046b8 	jal	47411ae0 <get_config>
47402b70:	24060400 	li	a2,1024
47402b74:	0440008f 	bltz	v0,47402db4 <set_user_bg_pic+0x698>
47402b78:	3c144741 	lui	s4,0x4741
47402b7c:	02202021 	move	a0,s1
47402b80:	0dd044dc 	jal	47411370 <strcat>
47402b84:	268533dc 	addiu	a1,s4,13276
47402b88:	0dd0097e 	jal	474025f8 <_make_dir>
47402b8c:	02202021 	move	a0,s1
47402b90:	1000fef5 	b	47402768 <set_user_bg_pic+0x4c>
47402b94:	27a40818 	addiu	a0,sp,2072
47402b98:	02602021 	move	a0,s3
47402b9c:	0dd04244 	jal	47410910 <write>
47402ba0:	02c03021 	move	a2,s6
47402ba4:	8fb70820 	lw	s7,2080(sp)
47402ba8:	26520001 	addiu	s2,s2,1
47402bac:	0257282a 	slt	a1,s2,s7
47402bb0:	10a0ffb7 	beqz	a1,47402a90 <set_user_bg_pic+0x374>
47402bb4:	02202821 	move	a1,s1
47402bb8:	02602021 	move	a0,s3
47402bbc:	0dd04244 	jal	47410910 <write>
47402bc0:	02c03021 	move	a2,s6
47402bc4:	8fb70820 	lw	s7,2080(sp)
47402bc8:	26520001 	addiu	s2,s2,1
47402bcc:	0257282a 	slt	a1,s2,s7
47402bd0:	14a0fff1 	bnez	a1,47402b98 <set_user_bg_pic+0x47c>
47402bd4:	02202821 	move	a1,s1
47402bd8:	1000ffae 	b	47402a94 <set_user_bg_pic+0x378>
47402bdc:	00003821 	move	a3,zero
47402be0:	afb10870 	sw	s1,2160(sp)
47402be4:	1000ffbc 	b	47402ad8 <set_user_bg_pic+0x3bc>
47402be8:	82230000 	lb	v1,0(s1)
47402bec:	0dd04202 	jal	47410808 <__errno>
47402bf0:	3c164741 	lui	s6,0x4741
47402bf4:	0dd041ff 	jal	474107fc <getpid>
47402bf8:	0040f021 	move	s8,v0
47402bfc:	8fc50000 	lw	a1,0(s8)
47402c00:	3c194741 	lui	t9,0x4741
47402c04:	3c184741 	lui	t8,0x4741
47402c08:	241700f5 	li	s7,245
47402c0c:	26d21f88 	addiu	s2,s6,8072
47402c10:	272433f4 	addiu	a0,t9,13300
47402c14:	00403021 	move	a2,v0
47402c18:	270733d0 	addiu	a3,t8,13264
47402c1c:	afb70010 	sw	s7,16(sp)
47402c20:	0dd046c7 	jal	47411b1c <printf>
47402c24:	afb20014 	sw	s2,20(sp)
47402c28:	00001021 	move	v0,zero
47402c2c:	8fbf08a4 	lw	ra,2212(sp)
47402c30:	8fbe08a0 	lw	s8,2208(sp)
47402c34:	8fb7089c 	lw	s7,2204(sp)
47402c38:	8fb60898 	lw	s6,2200(sp)
47402c3c:	8fb50894 	lw	s5,2196(sp)
47402c40:	8fb40890 	lw	s4,2192(sp)
47402c44:	8fb3088c 	lw	s3,2188(sp)
47402c48:	8fb20888 	lw	s2,2184(sp)
47402c4c:	8fb10884 	lw	s1,2180(sp)
47402c50:	8fb00880 	lw	s0,2176(sp)
47402c54:	03e00008 	jr	ra
47402c58:	27bd08a8 	addiu	sp,sp,2216
47402c5c:	0dd04202 	jal	47410808 <__errno>
47402c60:	241e0040 	li	s8,64
47402c64:	0dd041ff 	jal	474107fc <getpid>
47402c68:	00408021 	move	s0,v0
47402c6c:	8fbf0878 	lw	ra,2168(sp)
47402c70:	3c034741 	lui	v1,0x4741
47402c74:	3c194741 	lui	t9,0x4741
47402c78:	8e050000 	lw	a1,0(s0)
47402c7c:	24643424 	addiu	a0,v1,13348
47402c80:	27381f98 	addiu	t8,t9,8088
47402c84:	27e733d0 	addiu	a3,ra,13264
47402c88:	00403021 	move	a2,v0
47402c8c:	afb80014 	sw	t8,20(sp)
47402c90:	0dd046c7 	jal	47411b1c <printf>
47402c94:	afbe0010 	sw	s8,16(sp)
47402c98:	24060400 	li	a2,1024
47402c9c:	27a40018 	addiu	a0,sp,24
47402ca0:	0dd045f0 	jal	474117c0 <memset>
47402ca4:	00002821 	move	a1,zero
47402ca8:	27a40018 	addiu	a0,sp,24
47402cac:	0dd044dc 	jal	47411370 <strcat>
47402cb0:	27a50418 	addiu	a1,sp,1048
47402cb4:	27a40018 	addiu	a0,sp,24
47402cb8:	0dd04250 	jal	47410940 <open>
47402cbc:	24050601 	li	a1,1537
47402cc0:	240bffff 	li	t3,-1
47402cc4:	144bff0b 	bne	v0,t3,474028f4 <set_user_bg_pic+0x1d8>
47402cc8:	00409821 	move	s3,v0
47402ccc:	0dd04202 	jal	47410808 <__errno>
47402cd0:	3c134741 	lui	s3,0x4741
47402cd4:	0dd041ff 	jal	474107fc <getpid>
47402cd8:	0040a021 	move	s4,v0
47402cdc:	8faf0878 	lw	t7,2168(sp)
47402ce0:	8e850000 	lw	a1,0(s4)
47402ce4:	3c0d4741 	lui	t5,0x4741
47402ce8:	240e0088 	li	t6,136
47402cec:	25ac1fac 	addiu	t4,t5,8108
47402cf0:	2664346c 	addiu	a0,s3,13420
47402cf4:	00403021 	move	a2,v0
47402cf8:	25e733d0 	addiu	a3,t7,13264
47402cfc:	afae0010 	sw	t6,16(sp)
47402d00:	0dd046c7 	jal	47411b1c <printf>
47402d04:	afac0014 	sw	t4,20(sp)
47402d08:	1000ffc8 	b	47402c2c <set_user_bg_pic+0x510>
47402d0c:	00001021 	move	v0,zero
47402d10:	0dd04202 	jal	47410808 <__errno>
47402d14:	3c104741 	lui	s0,0x4741
47402d18:	0dd041ff 	jal	474107fc <getpid>
47402d1c:	0040a021 	move	s4,v0
47402d20:	8fa30878 	lw	v1,2168(sp)
47402d24:	8e850000 	lw	a1,0(s4)
47402d28:	3c1e4741 	lui	s8,0x4741
47402d2c:	241f0098 	li	ra,152
47402d30:	27d91fac 	addiu	t9,s8,8108
47402d34:	260434a4 	addiu	a0,s0,13476
47402d38:	00403021 	move	a2,v0
47402d3c:	246733d0 	addiu	a3,v1,13264
47402d40:	afbf0010 	sw	ra,16(sp)
47402d44:	0dd046c7 	jal	47411b1c <printf>
47402d48:	afb90014 	sw	t9,20(sp)
47402d4c:	0dd0422c 	jal	474108b0 <close>
47402d50:	02602021 	move	a0,s3
47402d54:	1000ffb5 	b	47402c2c <set_user_bg_pic+0x510>
47402d58:	00001021 	move	v0,zero
47402d5c:	0dd04202 	jal	47410808 <__errno>
47402d60:	00000000 	nop
47402d64:	0dd041ff 	jal	474107fc <getpid>
47402d68:	00408021 	move	s0,v0
47402d6c:	8e050000 	lw	a1,0(s0)
47402d70:	3c094741 	lui	t1,0x4741
47402d74:	3c064741 	lui	a2,0x4741
47402d78:	3c074741 	lui	a3,0x4741
47402d7c:	24c43424 	addiu	a0,a2,13348
47402d80:	240a0040 	li	t2,64
47402d84:	25281f98 	addiu	t0,t1,8088
47402d88:	00403021 	move	a2,v0
47402d8c:	24e733d0 	addiu	a3,a3,13264
47402d90:	afaa0010 	sw	t2,16(sp)
47402d94:	0dd046c7 	jal	47411b1c <printf>
47402d98:	afa80014 	sw	t0,20(sp)
47402d9c:	02202021 	move	a0,s1
47402da0:	00002821 	move	a1,zero
47402da4:	0dd045f0 	jal	474117c0 <memset>
47402da8:	24060400 	li	a2,1024
47402dac:	1000ff6b 	b	47402b5c <set_user_bg_pic+0x440>
47402db0:	00000000 	nop
47402db4:	0dd04202 	jal	47410808 <__errno>
47402db8:	00000000 	nop
47402dbc:	0dd041ff 	jal	474107fc <getpid>
47402dc0:	00409821 	move	s3,v0
47402dc4:	8e650000 	lw	a1,0(s3)
47402dc8:	3c0f4741 	lui	t7,0x4741
47402dcc:	3c0e4741 	lui	t6,0x4741
47402dd0:	3c0c4741 	lui	t4,0x4741
47402dd4:	25e43424 	addiu	a0,t7,13348
47402dd8:	240d0040 	li	t5,64
47402ddc:	258b1f98 	addiu	t3,t4,8088
47402de0:	25c733d0 	addiu	a3,t6,13264
47402de4:	00403021 	move	a2,v0
47402de8:	afad0010 	sw	t5,16(sp)
47402dec:	0dd046c7 	jal	47411b1c <printf>
47402df0:	afab0014 	sw	t3,20(sp)
47402df4:	02202021 	move	a0,s1
47402df8:	00002821 	move	a1,zero
47402dfc:	0dd045f0 	jal	474117c0 <memset>
47402e00:	24060400 	li	a2,1024
47402e04:	0dd0097e 	jal	474025f8 <_make_dir>
47402e08:	02202021 	move	a0,s1
47402e0c:	1000fe56 	b	47402768 <set_user_bg_pic+0x4c>
47402e10:	27a40818 	addiu	a0,sp,2072

47402e14 <set_boot_logo_pic>:
47402e14:	27bdff98 	addiu	sp,sp,-104
47402e18:	afbf0064 	sw	ra,100(sp)
47402e1c:	afb7005c 	sw	s7,92(sp)
47402e20:	afb20048 	sw	s2,72(sp)
47402e24:	afbe0060 	sw	s8,96(sp)
47402e28:	afb60058 	sw	s6,88(sp)
47402e2c:	afb50054 	sw	s5,84(sp)
47402e30:	afb40050 	sw	s4,80(sp)
47402e34:	afb3004c 	sw	s3,76(sp)
47402e38:	afb10044 	sw	s1,68(sp)
47402e3c:	afb00040 	sw	s0,64(sp)
47402e40:	8c860000 	lw	a2,0(a0)
47402e44:	0080b821 	move	s7,a0
47402e48:	38c80001 	xori	t0,a2,0x1
47402e4c:	24070002 	li	a3,2
47402e50:	27a40018 	addiu	a0,sp,24
47402e54:	00002821 	move	a1,zero
47402e58:	24060020 	li	a2,32
47402e5c:	24120003 	li	s2,3
47402e60:	0dd045f0 	jal	474117c0 <memset>
47402e64:	00e8900b 	movn	s2,a3,t0
47402e68:	8ee50004 	lw	a1,4(s7)
47402e6c:	8ee20008 	lw	v0,8(s7)
47402e70:	afa50018 	sw	a1,24(sp)
47402e74:	70a22002 	mul	a0,a1,v0
47402e78:	afa2001c 	sw	v0,28(sp)
47402e7c:	00041840 	sll	v1,a0,0x1
47402e80:	24640020 	addiu	a0,v1,32
47402e84:	afb20020 	sw	s2,32(sp)
47402e88:	0dd046ca 	jal	47411b28 <malloc>
47402e8c:	afa30024 	sw	v1,36(sp)
47402e90:	1040004d 	beqz	v0,47402fc8 <set_boot_logo_pic+0x1b4>
47402e94:	afa20038 	sw	v0,56(sp)
47402e98:	8fa40038 	lw	a0,56(sp)
47402e9c:	27a50018 	addiu	a1,sp,24
47402ea0:	0dd04570 	jal	474115c0 <memcpy>
47402ea4:	24060020 	li	a2,32
47402ea8:	8eff0004 	lw	ra,4(s7)
47402eac:	8fb6001c 	lw	s6,28(sp)
47402eb0:	73f29802 	mul	s3,ra,s2
47402eb4:	8ee30008 	lw	v1,8(s7)
47402eb8:	8fbe0018 	lw	s8,24(sp)
47402ebc:	02c32023 	subu	a0,s6,v1
47402ec0:	0004b042 	srl	s6,a0,0x1
47402ec4:	72768802 	mul	s1,s3,s6
47402ec8:	8fb90038 	lw	t9,56(sp)
47402ecc:	03dfa023 	subu	s4,s8,ra
47402ed0:	27350020 	addiu	s5,t9,32
47402ed4:	02203021 	move	a2,s1
47402ed8:	0014c042 	srl	t8,s4,0x1
47402edc:	02a02021 	move	a0,s5
47402ee0:	00002821 	move	a1,zero
47402ee4:	0dd045f0 	jal	474117c0 <memset>
47402ee8:	7312a002 	mul	s4,t8,s2
47402eec:	8ee60008 	lw	a2,8(s7)
47402ef0:	02b18821 	addu	s1,s5,s1
47402ef4:	00d67821 	addu	t7,a2,s6
47402ef8:	02cf702b 	sltu	t6,s6,t7
47402efc:	02c09021 	move	s2,s6
47402f00:	11c00017 	beqz	t6,47402f60 <set_boot_logo_pic+0x14c>
47402f04:	0000a821 	move	s5,zero
47402f08:	0014f023 	negu	s8,s4
47402f0c:	02202021 	move	a0,s1
47402f10:	00002821 	move	a1,zero
47402f14:	0dd045f0 	jal	474117c0 <memset>
47402f18:	02803021 	move	a2,s4
47402f1c:	8ee70014 	lw	a3,20(s7)
47402f20:	02348021 	addu	s0,s1,s4
47402f24:	00f52821 	addu	a1,a3,s5
47402f28:	02002021 	move	a0,s0
47402f2c:	0dd04570 	jal	474115c0 <memcpy>
47402f30:	02603021 	move	a2,s3
47402f34:	00002821 	move	a1,zero
47402f38:	03c03021 	move	a2,s8
47402f3c:	0dd045f0 	jal	474117c0 <memset>
47402f40:	02132021 	addu	a0,s0,s3
47402f44:	8ee60008 	lw	a2,8(s7)
47402f48:	26520001 	addiu	s2,s2,1
47402f4c:	00d62821 	addu	a1,a2,s6
47402f50:	0245102b 	sltu	v0,s2,a1
47402f54:	02338821 	addu	s1,s1,s3
47402f58:	1440ffec 	bnez	v0,47402f0c <set_boot_logo_pic+0xf8>
47402f5c:	02b3a821 	addu	s5,s5,s3
47402f60:	00d2b823 	subu	s7,a2,s2
47402f64:	72f33002 	mul	a2,s7,s3
47402f68:	02202021 	move	a0,s1
47402f6c:	0dd045f0 	jal	474117c0 <memset>
47402f70:	00002821 	move	a1,zero
47402f74:	8fb20024 	lw	s2,36(sp)
47402f78:	8fa50038 	lw	a1,56(sp)
47402f7c:	3c134741 	lui	s3,0x4741
47402f80:	266434d8 	addiu	a0,s3,13528
47402f84:	0dd046b0 	jal	47411ac0 <set_config>
47402f88:	26460020 	addiu	a2,s2,32
47402f8c:	0dd046cd 	jal	47411b34 <free>
47402f90:	8fa40038 	lw	a0,56(sp)
47402f94:	8fbf0064 	lw	ra,100(sp)
47402f98:	8fbe0060 	lw	s8,96(sp)
47402f9c:	8fb7005c 	lw	s7,92(sp)
47402fa0:	8fb60058 	lw	s6,88(sp)
47402fa4:	8fb50054 	lw	s5,84(sp)
47402fa8:	8fb40050 	lw	s4,80(sp)
47402fac:	8fb3004c 	lw	s3,76(sp)
47402fb0:	8fb20048 	lw	s2,72(sp)
47402fb4:	8fb10044 	lw	s1,68(sp)
47402fb8:	8fb00040 	lw	s0,64(sp)
47402fbc:	24020001 	li	v0,1
47402fc0:	03e00008 	jr	ra
47402fc4:	27bd0068 	addiu	sp,sp,104
47402fc8:	0dd04202 	jal	47410808 <__errno>
47402fcc:	00000000 	nop
47402fd0:	0dd041ff 	jal	474107fc <getpid>
47402fd4:	00408021 	move	s0,v0
47402fd8:	8e050000 	lw	a1,0(s0)
47402fdc:	3c0d4741 	lui	t5,0x4741
47402fe0:	3c0c4741 	lui	t4,0x4741
47402fe4:	3c0a4741 	lui	t2,0x4741
47402fe8:	240b0135 	li	t3,309
47402fec:	25491fbc 	addiu	t1,t2,8124
47402ff0:	25a433f4 	addiu	a0,t5,13300
47402ff4:	00403021 	move	a2,v0
47402ff8:	258733d0 	addiu	a3,t4,13264
47402ffc:	afab0010 	sw	t3,16(sp)
47403000:	0dd046c7 	jal	47411b1c <printf>
47403004:	afa90014 	sw	t1,20(sp)
47403008:	8fbf0064 	lw	ra,100(sp)
4740300c:	8fbe0060 	lw	s8,96(sp)
47403010:	8fb7005c 	lw	s7,92(sp)
47403014:	8fb60058 	lw	s6,88(sp)
47403018:	8fb50054 	lw	s5,84(sp)
4740301c:	8fb40050 	lw	s4,80(sp)
47403020:	8fb3004c 	lw	s3,76(sp)
47403024:	8fb20048 	lw	s2,72(sp)
47403028:	8fb10044 	lw	s1,68(sp)
4740302c:	8fb00040 	lw	s0,64(sp)
47403030:	00001021 	move	v0,zero
47403034:	03e00008 	jr	ra
47403038:	27bd0068 	addiu	sp,sp,104

4740303c <restore_default_bg_pic>:
4740303c:	27bdf7b8 	addiu	sp,sp,-2120
47403040:	afb10824 	sw	s1,2084(sp)
47403044:	afbf0844 	sw	ra,2116(sp)
47403048:	afbe0840 	sw	s8,2112(sp)
4740304c:	afb7083c 	sw	s7,2108(sp)
47403050:	afb60838 	sw	s6,2104(sp)
47403054:	afb50834 	sw	s5,2100(sp)
47403058:	afb40830 	sw	s4,2096(sp)
4740305c:	afb3082c 	sw	s3,2092(sp)
47403060:	afb20828 	sw	s2,2088(sp)
47403064:	afb00820 	sw	s0,2080(sp)
47403068:	80820000 	lb	v0,0(a0)
4740306c:	10400062 	beqz	v0,474031f8 <restore_default_bg_pic+0x1bc>
47403070:	00808821 	move	s1,a0
47403074:	00402821 	move	a1,v0
47403078:	3c064741 	lui	a2,0x4741
4740307c:	3c044741 	lui	a0,0x4741
47403080:	3c034741 	lui	v1,0x4741
47403084:	3c024741 	lui	v0,0x4741
47403088:	24d634e4 	addiu	s6,a2,13540
4740308c:	249734f4 	addiu	s7,a0,13556
47403090:	27b30418 	addiu	s3,sp,1048
47403094:	27b20018 	addiu	s2,sp,24
47403098:	3c1e4741 	lui	s8,0x4741
4740309c:	3c144741 	lui	s4,0x4741
474030a0:	24150040 	li	s5,64
474030a4:	afa30818 	sw	v1,2072(sp)
474030a8:	afa2081c 	sw	v0,2076(sp)
474030ac:	38aa003b 	xori	t2,a1,0x3b
474030b0:	0005402b 	sltu	t0,zero,a1
474030b4:	000a482b 	sltu	t1,zero,t2
474030b8:	01093824 	and	a3,t0,t1
474030bc:	10e00009 	beqz	a3,474030e4 <restore_default_bg_pic+0xa8>
474030c0:	02202821 	move	a1,s1
474030c4:	26310001 	addiu	s1,s1,1
474030c8:	822e0000 	lb	t6,0(s1)
474030cc:	39cf003b 	xori	t7,t6,0x3b
474030d0:	000f682b 	sltu	t5,zero,t7
474030d4:	000e602b 	sltu	t4,zero,t6
474030d8:	018d5824 	and	t3,t4,t5
474030dc:	5560fffa 	bnezl	t3,474030c8 <restore_default_bg_pic+0x8c>
474030e0:	26310001 	addiu	s1,s1,1
474030e4:	02258023 	subu	s0,s1,a1
474030e8:	02003021 	move	a2,s0
474030ec:	02602021 	move	a0,s3
474030f0:	0dd04570 	jal	474115c0 <memcpy>
474030f4:	02508021 	addu	s0,s2,s0
474030f8:	02c02021 	move	a0,s6
474030fc:	02402821 	move	a1,s2
47403100:	24060400 	li	a2,1024
47403104:	0dd046b8 	jal	47411ae0 <get_config>
47403108:	a2000400 	sb	zero,1024(s0)
4740310c:	04400082 	bltz	v0,47403318 <restore_default_bg_pic+0x2dc>
47403110:	8fbf0818 	lw	ra,2072(sp)
47403114:	27e533dc 	addiu	a1,ra,13276
47403118:	0dd044dc 	jal	47411370 <strcat>
4740311c:	02402021 	move	a0,s2
47403120:	02602821 	move	a1,s3
47403124:	0dd044dc 	jal	47411370 <strcat>
47403128:	27a40018 	addiu	a0,sp,24
4740312c:	0dd0424d 	jal	47410934 <remove>
47403130:	27a40018 	addiu	a0,sp,24
47403134:	02c02021 	move	a0,s6
47403138:	02402821 	move	a1,s2
4740313c:	0dd046b8 	jal	47411ae0 <get_config>
47403140:	24060400 	li	a2,1024
47403144:	04400061 	bltz	v0,474032cc <restore_default_bg_pic+0x290>
47403148:	00000000 	nop
4740314c:	8fa6081c 	lw	a2,2076(sp)
47403150:	02402021 	move	a0,s2
47403154:	0dd044dc 	jal	47411370 <strcat>
47403158:	24c533e8 	addiu	a1,a2,13288
4740315c:	02602821 	move	a1,s3
47403160:	0dd044dc 	jal	47411370 <strcat>
47403164:	27a40018 	addiu	a0,sp,24
47403168:	0dd0424d 	jal	47410934 <remove>
4740316c:	27a40018 	addiu	a0,sp,24
47403170:	02e02021 	move	a0,s7
47403174:	02402821 	move	a1,s2
47403178:	0dd046b8 	jal	47411ae0 <get_config>
4740317c:	24060400 	li	a2,1024
47403180:	0440003f 	bltz	v0,47403280 <restore_default_bg_pic+0x244>
47403184:	8fa70818 	lw	a3,2072(sp)
47403188:	02402021 	move	a0,s2
4740318c:	0dd044dc 	jal	47411370 <strcat>
47403190:	24e533dc 	addiu	a1,a3,13276
47403194:	02602821 	move	a1,s3
47403198:	0dd044dc 	jal	47411370 <strcat>
4740319c:	27a40018 	addiu	a0,sp,24
474031a0:	0dd0424d 	jal	47410934 <remove>
474031a4:	27a40018 	addiu	a0,sp,24
474031a8:	02e02021 	move	a0,s7
474031ac:	02402821 	move	a1,s2
474031b0:	0dd046b8 	jal	47411ae0 <get_config>
474031b4:	24060400 	li	a2,1024
474031b8:	0440001e 	bltz	v0,47403234 <restore_default_bg_pic+0x1f8>
474031bc:	8fac081c 	lw	t4,2076(sp)
474031c0:	02402021 	move	a0,s2
474031c4:	0dd044dc 	jal	47411370 <strcat>
474031c8:	258533e8 	addiu	a1,t4,13288
474031cc:	02602821 	move	a1,s3
474031d0:	0dd044dc 	jal	47411370 <strcat>
474031d4:	27a40018 	addiu	a0,sp,24
474031d8:	0dd0424d 	jal	47410934 <remove>
474031dc:	27a40018 	addiu	a0,sp,24
474031e0:	82230000 	lb	v1,0(s1)
474031e4:	2405003b 	li	a1,59
474031e8:	50650010 	beql	v1,a1,4740322c <restore_default_bg_pic+0x1f0>
474031ec:	26310001 	addiu	s1,s1,1
474031f0:	1460ffae 	bnez	v1,474030ac <restore_default_bg_pic+0x70>
474031f4:	00602821 	move	a1,v1
474031f8:	8fbf0844 	lw	ra,2116(sp)
474031fc:	8fbe0840 	lw	s8,2112(sp)
47403200:	8fb7083c 	lw	s7,2108(sp)
47403204:	8fb60838 	lw	s6,2104(sp)
47403208:	8fb50834 	lw	s5,2100(sp)
4740320c:	8fb40830 	lw	s4,2096(sp)
47403210:	8fb3082c 	lw	s3,2092(sp)
47403214:	8fb20828 	lw	s2,2088(sp)
47403218:	8fb10824 	lw	s1,2084(sp)
4740321c:	8fb00820 	lw	s0,2080(sp)
47403220:	24020001 	li	v0,1
47403224:	03e00008 	jr	ra
47403228:	27bd0848 	addiu	sp,sp,2120
4740322c:	1000fff0 	b	474031f0 <restore_default_bg_pic+0x1b4>
47403230:	82230000 	lb	v1,0(s1)
47403234:	0dd04202 	jal	47410808 <__errno>
47403238:	00000000 	nop
4740323c:	0dd041ff 	jal	474107fc <getpid>
47403240:	00408021 	move	s0,v0
47403244:	8e050000 	lw	a1,0(s0)
47403248:	3c0b4741 	lui	t3,0x4741
4740324c:	27c43424 	addiu	a0,s8,13348
47403250:	256a1f98 	addiu	t2,t3,8088
47403254:	00403021 	move	a2,v0
47403258:	268733d0 	addiu	a3,s4,13264
4740325c:	afb50010 	sw	s5,16(sp)
47403260:	0dd046c7 	jal	47411b1c <printf>
47403264:	afaa0014 	sw	t2,20(sp)
47403268:	02402021 	move	a0,s2
4740326c:	00002821 	move	a1,zero
47403270:	0dd045f0 	jal	474117c0 <memset>
47403274:	24060400 	li	a2,1024
47403278:	1000ffd5 	b	474031d0 <restore_default_bg_pic+0x194>
4740327c:	02602821 	move	a1,s3
47403280:	0dd04202 	jal	47410808 <__errno>
47403284:	00000000 	nop
47403288:	0dd041ff 	jal	474107fc <getpid>
4740328c:	00408021 	move	s0,v0
47403290:	8e050000 	lw	a1,0(s0)
47403294:	3c094741 	lui	t1,0x4741
47403298:	27c43424 	addiu	a0,s8,13348
4740329c:	25281f98 	addiu	t0,t1,8088
474032a0:	00403021 	move	a2,v0
474032a4:	268733d0 	addiu	a3,s4,13264
474032a8:	afb50010 	sw	s5,16(sp)
474032ac:	0dd046c7 	jal	47411b1c <printf>
474032b0:	afa80014 	sw	t0,20(sp)
474032b4:	02402021 	move	a0,s2
474032b8:	00002821 	move	a1,zero
474032bc:	0dd045f0 	jal	474117c0 <memset>
474032c0:	24060400 	li	a2,1024
474032c4:	1000ffb4 	b	47403198 <restore_default_bg_pic+0x15c>
474032c8:	02602821 	move	a1,s3
474032cc:	0dd04202 	jal	47410808 <__errno>
474032d0:	00000000 	nop
474032d4:	0dd041ff 	jal	474107fc <getpid>
474032d8:	00408021 	move	s0,v0
474032dc:	8e050000 	lw	a1,0(s0)
474032e0:	3c034741 	lui	v1,0x4741
474032e4:	00403021 	move	a2,v0
474032e8:	27c43424 	addiu	a0,s8,13348
474032ec:	24621f98 	addiu	v0,v1,8088
474032f0:	268733d0 	addiu	a3,s4,13264
474032f4:	afb50010 	sw	s5,16(sp)
474032f8:	0dd046c7 	jal	47411b1c <printf>
474032fc:	afa20014 	sw	v0,20(sp)
47403300:	02402021 	move	a0,s2
47403304:	00002821 	move	a1,zero
47403308:	0dd045f0 	jal	474117c0 <memset>
4740330c:	24060400 	li	a2,1024
47403310:	1000ff93 	b	47403160 <restore_default_bg_pic+0x124>
47403314:	02602821 	move	a1,s3
47403318:	0dd04202 	jal	47410808 <__errno>
4740331c:	00000000 	nop
47403320:	0dd041ff 	jal	474107fc <getpid>
47403324:	00408021 	move	s0,v0
47403328:	8e050000 	lw	a1,0(s0)
4740332c:	3c194741 	lui	t9,0x4741
47403330:	27c43424 	addiu	a0,s8,13348
47403334:	27381f98 	addiu	t8,t9,8088
47403338:	00403021 	move	a2,v0
4740333c:	268733d0 	addiu	a3,s4,13264
47403340:	afb50010 	sw	s5,16(sp)
47403344:	0dd046c7 	jal	47411b1c <printf>
47403348:	afb80014 	sw	t8,20(sp)
4740334c:	02402021 	move	a0,s2
47403350:	00002821 	move	a1,zero
47403354:	0dd045f0 	jal	474117c0 <memset>
47403358:	24060400 	li	a2,1024
4740335c:	1000ff71 	b	47403124 <restore_default_bg_pic+0xe8>
47403360:	02602821 	move	a1,s3

47403364 <get_user_bg_pic>:
47403364:	3c054741 	lui	a1,0x4741
47403368:	27bdfbc8 	addiu	sp,sp,-1080
4740336c:	24a53504 	addiu	a1,a1,13572
47403370:	afbf0434 	sw	ra,1076(sp)
47403374:	afb20430 	sw	s2,1072(sp)
47403378:	afb1042c 	sw	s1,1068(sp)
4740337c:	0dd044ef 	jal	474113bc <strcmp>
47403380:	afb00428 	sw	s0,1064(sp)
47403384:	10400051 	beqz	v0,474034cc <get_user_bg_pic+0x168>
47403388:	00002021 	move	a0,zero
4740338c:	0dd046ca 	jal	47411b28 <malloc>
47403390:	2404000c 	li	a0,12
47403394:	10400082 	beqz	v0,474035a0 <get_user_bg_pic+0x23c>
47403398:	00408821 	move	s1,v0
4740339c:	0dd02bfd 	jal	4740aff4 <sty_get_screen_rotation>
474033a0:	00000000 	nop
474033a4:	27b20018 	addiu	s2,sp,24
474033a8:	3c064741 	lui	a2,0x4741
474033ac:	24c434e8 	addiu	a0,a2,13544
474033b0:	02402821 	move	a1,s2
474033b4:	24060400 	li	a2,1024
474033b8:	0dd046b8 	jal	47411ae0 <get_config>
474033bc:	00408021 	move	s0,v0
474033c0:	04400061 	bltz	v0,47403548 <get_user_bg_pic+0x1e4>
474033c4:	3a1f00b4 	xori	ra,s0,0xb4
474033c8:	2ff90001 	sltiu	t9,ra,1
474033cc:	2e180001 	sltiu	t8,s0,1
474033d0:	3c0f4741 	lui	t7,0x4741
474033d4:	03197025 	or	t6,t8,t9
474033d8:	11c00043 	beqz	t6,474034e8 <get_user_bg_pic+0x184>
474033dc:	25e533dc 	addiu	a1,t7,13276
474033e0:	0dd044dc 	jal	47411370 <strcat>
474033e4:	02402021 	move	a0,s2
474033e8:	3c034741 	lui	v1,0x4741
474033ec:	246533c0 	addiu	a1,v1,13248
474033f0:	0dd044dc 	jal	47411370 <strcat>
474033f4:	02402021 	move	a0,s2
474033f8:	02402021 	move	a0,s2
474033fc:	0dd04250 	jal	47410940 <open>
47403400:	00002821 	move	a1,zero
47403404:	00409021 	move	s2,v0
47403408:	2402ffff 	li	v0,-1
4740340c:	1242002c 	beq	s2,v0,474034c0 <get_user_bg_pic+0x15c>
47403410:	02402021 	move	a0,s2
47403414:	24060010 	li	a2,16
47403418:	0dd0423b 	jal	474108ec <read>
4740341c:	27a50418 	addiu	a1,sp,1048
47403420:	97ae0420 	lhu	t6,1056(sp)
47403424:	3c06007f 	lui	a2,0x7f
47403428:	a62e0000 	sh	t6,0(s1)
4740342c:	97b00422 	lhu	s0,1058(sp)
47403430:	34c7fffe 	ori	a3,a2,0xfffe
47403434:	a6300002 	sh	s0,2(s1)
47403438:	93ad0424 	lbu	t5,1060(sp)
4740343c:	a62d0004 	sh	t5,4(s1)
47403440:	97ab0420 	lhu	t3,1056(sp)
47403444:	97ac0422 	lhu	t4,1058(sp)
47403448:	93a90424 	lbu	t1,1060(sp)
4740344c:	716c5002 	mul	t2,t3,t4
47403450:	71498002 	mul	s0,t2,t1
47403454:	2604ffff 	addiu	a0,s0,-1
47403458:	00e4402b 	sltu	t0,a3,a0
4740345c:	15000033 	bnez	t0,4740352c <get_user_bg_pic+0x1c8>
47403460:	3c184741 	lui	t8,0x4741
47403464:	02002021 	move	a0,s0
47403468:	0dd046e8 	jal	47411ba0 <sys_mem_allocate>
4740346c:	24050011 	li	a1,17
47403470:	14400020 	bnez	v0,474034f4 <get_user_bg_pic+0x190>
47403474:	ae220008 	sw	v0,8(s1)
47403478:	0dd04202 	jal	47410808 <__errno>
4740347c:	00000000 	nop
47403480:	0dd041ff 	jal	474107fc <getpid>
47403484:	00408021 	move	s0,v0
47403488:	8e050000 	lw	a1,0(s0)
4740348c:	3c084741 	lui	t0,0x4741
47403490:	3c034741 	lui	v1,0x4741
47403494:	3c1f4741 	lui	ra,0x4741
47403498:	250433f4 	addiu	a0,t0,13300
4740349c:	00403021 	move	a2,v0
474034a0:	27f91fe0 	addiu	t9,ra,8160
474034a4:	24020031 	li	v0,49
474034a8:	246733d0 	addiu	a3,v1,13264
474034ac:	afa20010 	sw	v0,16(sp)
474034b0:	0dd046c7 	jal	47411b1c <printf>
474034b4:	afb90014 	sw	t9,20(sp)
474034b8:	0dd0422c 	jal	474108b0 <close>
474034bc:	02402021 	move	a0,s2
474034c0:	0dd046cd 	jal	47411b34 <free>
474034c4:	02202021 	move	a0,s1
474034c8:	00002021 	move	a0,zero
474034cc:	8fbf0434 	lw	ra,1076(sp)
474034d0:	8fb20430 	lw	s2,1072(sp)
474034d4:	8fb1042c 	lw	s1,1068(sp)
474034d8:	8fb00428 	lw	s0,1064(sp)
474034dc:	00801021 	move	v0,a0
474034e0:	03e00008 	jr	ra
474034e4:	27bd0438 	addiu	sp,sp,1080
474034e8:	3c054741 	lui	a1,0x4741
474034ec:	1000ffbc 	b	474033e0 <get_user_bg_pic+0x7c>
474034f0:	24a533e8 	addiu	a1,a1,13288
474034f4:	02003021 	move	a2,s0
474034f8:	02402021 	move	a0,s2
474034fc:	0dd0423b 	jal	474108ec <read>
47403500:	00402821 	move	a1,v0
47403504:	0dd0422c 	jal	474108b0 <close>
47403508:	02402021 	move	a0,s2
4740350c:	02202021 	move	a0,s1
47403510:	8fbf0434 	lw	ra,1076(sp)
47403514:	8fb20430 	lw	s2,1072(sp)
47403518:	8fb1042c 	lw	s1,1068(sp)
4740351c:	8fb00428 	lw	s0,1064(sp)
47403520:	00801021 	move	v0,a0
47403524:	03e00008 	jr	ra
47403528:	27bd0438 	addiu	sp,sp,1080
4740352c:	3c0f4741 	lui	t7,0x4741
47403530:	2704361c 	addiu	a0,t8,13852
47403534:	25e533d0 	addiu	a1,t7,13264
47403538:	0dd046c7 	jal	47411b1c <printf>
4740353c:	2406002c 	li	a2,44
47403540:	1000ffc9 	b	47403468 <get_user_bg_pic+0x104>
47403544:	02002021 	move	a0,s0
47403548:	0dd04202 	jal	47410808 <__errno>
4740354c:	00000000 	nop
47403550:	0dd041ff 	jal	474107fc <getpid>
47403554:	00408021 	move	s0,v0
47403558:	8e050000 	lw	a1,0(s0)
4740355c:	3c0d4741 	lui	t5,0x4741
47403560:	3c0c4741 	lui	t4,0x4741
47403564:	3c0a4741 	lui	t2,0x4741
47403568:	25a43424 	addiu	a0,t5,13348
4740356c:	240b0040 	li	t3,64
47403570:	25491f98 	addiu	t1,t2,8088
47403574:	00403021 	move	a2,v0
47403578:	258733d0 	addiu	a3,t4,13264
4740357c:	afab0010 	sw	t3,16(sp)
47403580:	0dd046c7 	jal	47411b1c <printf>
47403584:	afa90014 	sw	t1,20(sp)
47403588:	02402021 	move	a0,s2
4740358c:	00002821 	move	a1,zero
47403590:	0dd045f0 	jal	474117c0 <memset>
47403594:	24060400 	li	a2,1024
47403598:	1000ff94 	b	474033ec <get_user_bg_pic+0x88>
4740359c:	3c034741 	lui	v1,0x4741
474035a0:	0dd04202 	jal	47410808 <__errno>
474035a4:	00000000 	nop
474035a8:	0dd041ff 	jal	474107fc <getpid>
474035ac:	00408021 	move	s0,v0
474035b0:	8e050000 	lw	a1,0(s0)
474035b4:	3c034741 	lui	v1,0x4741
474035b8:	3c044741 	lui	a0,0x4741
474035bc:	3c074741 	lui	a3,0x4741
474035c0:	00403021 	move	a2,v0
474035c4:	24080192 	li	t0,402
474035c8:	24621fd0 	addiu	v0,v1,8144
474035cc:	248433f4 	addiu	a0,a0,13300
474035d0:	24e733d0 	addiu	a3,a3,13264
474035d4:	afa80010 	sw	t0,16(sp)
474035d8:	0dd046c7 	jal	47411b1c <printf>
474035dc:	afa20014 	sw	v0,20(sp)
474035e0:	1000ffba 	b	474034cc <get_user_bg_pic+0x168>
474035e4:	00002021 	move	a0,zero

474035e8 <restore_default_all_animation>:
474035e8:	27bdfbe0 	addiu	sp,sp,-1056
474035ec:	3c044741 	lui	a0,0x4741
474035f0:	24843644 	addiu	a0,a0,13892
474035f4:	27a50018 	addiu	a1,sp,24
474035f8:	24060400 	li	a2,1024
474035fc:	afbf041c 	sw	ra,1052(sp)
47403600:	0dd046b8 	jal	47411ae0 <get_config>
47403604:	afb00418 	sw	s0,1048(sp)
47403608:	0440003a 	bltz	v0,474036f4 <restore_default_all_animation+0x10c>
4740360c:	00000000 	nop
47403610:	0dd0451e 	jal	47411478 <strlen>
47403614:	27a40018 	addiu	a0,sp,24
47403618:	3c054741 	lui	a1,0x4741
4740361c:	24a43648 	addiu	a0,a1,13896
47403620:	24460001 	addiu	a2,v0,1
47403624:	0dd046b0 	jal	47411ac0 <set_config>
47403628:	27a50018 	addiu	a1,sp,24
4740362c:	3c024741 	lui	v0,0x4741
47403630:	24443664 	addiu	a0,v0,13924
47403634:	27a50018 	addiu	a1,sp,24
47403638:	0dd046b8 	jal	47411ae0 <get_config>
4740363c:	24060400 	li	a2,1024
47403640:	0440004d 	bltz	v0,47403778 <restore_default_all_animation+0x190>
47403644:	00000000 	nop
47403648:	0dd0451e 	jal	47411478 <strlen>
4740364c:	27a40018 	addiu	a0,sp,24
47403650:	3c0a4741 	lui	t2,0x4741
47403654:	25443668 	addiu	a0,t2,13928
47403658:	24460001 	addiu	a2,v0,1
4740365c:	0dd046b0 	jal	47411ac0 <set_config>
47403660:	27a50018 	addiu	a1,sp,24
47403664:	3c094741 	lui	t1,0x4741
47403668:	25243684 	addiu	a0,t1,13956
4740366c:	27a50018 	addiu	a1,sp,24
47403670:	0dd046b8 	jal	47411ae0 <get_config>
47403674:	24060400 	li	a2,1024
47403678:	04400033 	bltz	v0,47403748 <restore_default_all_animation+0x160>
4740367c:	00000000 	nop
47403680:	0dd0451e 	jal	47411478 <strlen>
47403684:	27a40018 	addiu	a0,sp,24
47403688:	3c0e4741 	lui	t6,0x4741
4740368c:	25c43688 	addiu	a0,t6,13960
47403690:	24460001 	addiu	a2,v0,1
47403694:	0dd046b0 	jal	47411ac0 <set_config>
47403698:	27a50018 	addiu	a1,sp,24
4740369c:	3c0d4741 	lui	t5,0x4741
474036a0:	25a436a4 	addiu	a0,t5,13988
474036a4:	27a50018 	addiu	a1,sp,24
474036a8:	0dd046b8 	jal	47411ae0 <get_config>
474036ac:	24060400 	li	a2,1024
474036b0:	0440003d 	bltz	v0,474037a8 <restore_default_all_animation+0x1c0>
474036b4:	00000000 	nop
474036b8:	0dd0451e 	jal	47411478 <strlen>
474036bc:	27a40018 	addiu	a0,sp,24
474036c0:	3c074741 	lui	a3,0x4741
474036c4:	24e436a8 	addiu	a0,a3,13992
474036c8:	27a50018 	addiu	a1,sp,24
474036cc:	0dd046b0 	jal	47411ac0 <set_config>
474036d0:	24460001 	addiu	a2,v0,1
474036d4:	3c044741 	lui	a0,0x4741
474036d8:	0dd046b4 	jal	47411ad0 <reset_config>
474036dc:	248434d8 	addiu	a0,a0,13528
474036e0:	8fbf041c 	lw	ra,1052(sp)
474036e4:	8fb00418 	lw	s0,1048(sp)
474036e8:	24020001 	li	v0,1
474036ec:	03e00008 	jr	ra
474036f0:	27bd0420 	addiu	sp,sp,1056
474036f4:	0dd04202 	jal	47410808 <__errno>
474036f8:	00000000 	nop
474036fc:	0dd041ff 	jal	474107fc <getpid>
47403700:	00408021 	move	s0,v0
47403704:	3c034741 	lui	v1,0x4741
47403708:	3c074741 	lui	a3,0x4741
4740370c:	8e050000 	lw	a1,0(s0)
47403710:	246436c4 	addiu	a0,v1,14020
47403714:	00403021 	move	a2,v0
47403718:	24e733d0 	addiu	a3,a3,13264
4740371c:	240301a7 	li	v1,423
47403720:	3c1f4741 	lui	ra,0x4741
47403724:	27f91ff0 	addiu	t9,ra,8176
47403728:	afa30010 	sw	v1,16(sp)
4740372c:	0dd046c7 	jal	47411b1c <printf>
47403730:	afb90014 	sw	t9,20(sp)
47403734:	8fbf041c 	lw	ra,1052(sp)
47403738:	8fb00418 	lw	s0,1048(sp)
4740373c:	00001021 	move	v0,zero
47403740:	03e00008 	jr	ra
47403744:	27bd0420 	addiu	sp,sp,1056
47403748:	0dd04202 	jal	47410808 <__errno>
4740374c:	00000000 	nop
47403750:	0dd041ff 	jal	474107fc <getpid>
47403754:	00408021 	move	s0,v0
47403758:	3c0c4741 	lui	t4,0x4741
4740375c:	3c0b4741 	lui	t3,0x4741
47403760:	8e050000 	lw	a1,0(s0)
47403764:	258436c4 	addiu	a0,t4,14020
47403768:	00403021 	move	a2,v0
4740376c:	256733d0 	addiu	a3,t3,13264
47403770:	1000ffeb 	b	47403720 <restore_default_all_animation+0x138>
47403774:	240301b5 	li	v1,437
47403778:	0dd04202 	jal	47410808 <__errno>
4740377c:	00000000 	nop
47403780:	0dd041ff 	jal	474107fc <getpid>
47403784:	00408021 	move	s0,v0
47403788:	3c064741 	lui	a2,0x4741
4740378c:	3c084741 	lui	t0,0x4741
47403790:	8e050000 	lw	a1,0(s0)
47403794:	24c43728 	addiu	a0,a2,14120
47403798:	250733d0 	addiu	a3,t0,13264
4740379c:	00403021 	move	a2,v0
474037a0:	1000ffdf 	b	47403720 <restore_default_all_animation+0x138>
474037a4:	240301ae 	li	v1,430
474037a8:	0dd04202 	jal	47410808 <__errno>
474037ac:	00000000 	nop
474037b0:	0dd041ff 	jal	474107fc <getpid>
474037b4:	00408021 	move	s0,v0
474037b8:	3c184741 	lui	t8,0x4741
474037bc:	3c0f4741 	lui	t7,0x4741
474037c0:	8e050000 	lw	a1,0(s0)
474037c4:	2704378c 	addiu	a0,t8,14220
474037c8:	00403021 	move	a2,v0
474037cc:	25e733d0 	addiu	a3,t7,13264
474037d0:	1000ffd3 	b	47403720 <restore_default_all_animation+0x138>
474037d4:	240301bc 	li	v1,444

474037d8 <canvas_get_layer>:
474037d8:	1880000d 	blez	a0,47403810 <canvas_get_layer+0x38>
474037dc:	00001021 	move	v0,zero
474037e0:	3c034742 	lui	v1,0x4742
474037e4:	24628610 	addiu	v0,v1,-31216
474037e8:	244302e0 	addiu	v1,v0,736
474037ec:	10000004 	b	47403800 <canvas_get_layer+0x28>
474037f0:	24050017 	li	a1,23
474037f4:	24a5ffff 	addiu	a1,a1,-1
474037f8:	04a00005 	bltz	a1,47403810 <canvas_get_layer+0x38>
474037fc:	00a01021 	move	v0,a1
47403800:	8c660000 	lw	a2,0(v1)
47403804:	14c4fffb 	bne	a2,a0,474037f4 <canvas_get_layer+0x1c>
47403808:	2463ffe0 	addiu	v1,v1,-32
4740380c:	00a01021 	move	v0,a1
47403810:	03e00008 	jr	ra
47403814:	00000000 	nop

47403818 <canvas_create>:
47403818:	24a3fffe 	addiu	v1,a1,-2
4740381c:	27bdffc8 	addiu	sp,sp,-56
47403820:	2c620002 	sltiu	v0,v1,2
47403824:	afb20028 	sw	s2,40(sp)
47403828:	00a03821 	move	a3,a1
4740382c:	00809021 	move	s2,a0
47403830:	afbf0034 	sw	ra,52(sp)
47403834:	afb40030 	sw	s4,48(sp)
47403838:	afb3002c 	sw	s3,44(sp)
4740383c:	afb10024 	sw	s1,36(sp)
47403840:	afb00020 	sw	s0,32(sp)
47403844:	24050010 	li	a1,16
47403848:	14400003 	bnez	v0,47403858 <canvas_create+0x40>
4740384c:	24040017 	li	a0,23
47403850:	24050001 	li	a1,1
47403854:	2404000f 	li	a0,15
47403858:	3c0a4742 	lui	t2,0x4742
4740385c:	25488610 	addiu	t0,t2,-31216
47403860:	00044940 	sll	t1,a0,0x5
47403864:	01281821 	addu	v1,t1,t0
47403868:	8c660000 	lw	a2,0(v1)
4740386c:	18c0001a 	blez	a2,474038d8 <canvas_create+0xc0>
47403870:	0085602a 	slt	t4,a0,a1
47403874:	0dd04202 	jal	47410808 <__errno>
47403878:	00000000 	nop
4740387c:	0dd041ff 	jal	474107fc <getpid>
47403880:	00408021 	move	s0,v0
47403884:	8e050000 	lw	a1,0(s0)
47403888:	3c044741 	lui	a0,0x4741
4740388c:	3c074741 	lui	a3,0x4741
47403890:	3c084741 	lui	t0,0x4741
47403894:	00403021 	move	a2,v0
47403898:	240b0075 	li	t3,117
4740389c:	25022020 	addiu	v0,t0,8224
474038a0:	248437f4 	addiu	a0,a0,14324
474038a4:	24e73828 	addiu	a3,a3,14376
474038a8:	afab0010 	sw	t3,16(sp)
474038ac:	0dd046c7 	jal	47411b1c <printf>
474038b0:	afa20014 	sw	v0,20(sp)
474038b4:	8fbf0034 	lw	ra,52(sp)
474038b8:	8fb40030 	lw	s4,48(sp)
474038bc:	8fb3002c 	lw	s3,44(sp)
474038c0:	8fb20028 	lw	s2,40(sp)
474038c4:	8fb10024 	lw	s1,36(sp)
474038c8:	8fb00020 	lw	s0,32(sp)
474038cc:	2402ffff 	li	v0,-1
474038d0:	03e00008 	jr	ra
474038d4:	27bd0038 	addiu	sp,sp,56
474038d8:	15800009 	bnez	t4,47403900 <canvas_create+0xe8>
474038dc:	24930001 	addiu	s3,a0,1
474038e0:	8c6d0000 	lw	t5,0(v1)
474038e4:	1da00005 	bgtz	t5,474038fc <canvas_create+0xe4>
474038e8:	2463ffe0 	addiu	v1,v1,-32
474038ec:	2484ffff 	addiu	a0,a0,-1
474038f0:	0085602a 	slt	t4,a0,a1
474038f4:	5180fffb 	beqzl	t4,474038e4 <canvas_create+0xcc>
474038f8:	8c6d0000 	lw	t5,0(v1)
474038fc:	24930001 	addiu	s3,a0,1
47403900:	1a60ffec 	blez	s3,474038b4 <canvas_create+0x9c>
47403904:	00131140 	sll	v0,s3,0x5
47403908:	8e450000 	lw	a1,0(s2)
4740390c:	8e4e0004 	lw	t6,4(s2)
47403910:	8e430008 	lw	v1,8(s2)
47403914:	8e5f000c 	lw	ra,12(s2)
47403918:	00488821 	addu	s1,v0,t0
4740391c:	00a3c821 	addu	t9,a1,v1
47403920:	01dfc021 	addu	t8,t6,ra
47403924:	26300008 	addiu	s0,s1,8
47403928:	24020001 	li	v0,1
4740392c:	2734ffff 	addiu	s4,t9,-1
47403930:	270fffff 	addiu	t7,t8,-1
47403934:	a614000c 	sh	s4,12(s0)
47403938:	a60f000e 	sh	t7,14(s0)
4740393c:	ae270004 	sw	a3,4(s1)
47403940:	ae220018 	sw	v0,24(s1)
47403944:	ae22001c 	sw	v0,28(s1)
47403948:	a6050008 	sh	a1,8(s0)
4740394c:	14e00032 	bnez	a3,47403a18 <canvas_create+0x200>
47403950:	a60e000a 	sh	t6,10(s0)
47403954:	24140002 	li	s4,2
47403958:	ae000004 	sw	zero,4(s0)
4740395c:	3c084742 	lui	t0,0x4742
47403960:	8d0a85fc 	lw	t2,-31236(t0)
47403964:	24090001 	li	t1,1
47403968:	51490034 	beql	t2,t1,47403a3c <canvas_create+0x224>
4740396c:	8e440008 	lw	a0,8(s2)
47403970:	8e440008 	lw	a0,8(s2)
47403974:	8e42000c 	lw	v0,12(s2)
47403978:	24050011 	li	a1,17
4740397c:	70825802 	mul	t3,a0,v0
47403980:	0dd046e8 	jal	47411ba0 <sys_mem_allocate>
47403984:	71742002 	mul	a0,t3,s4
47403988:	00402021 	move	a0,v0
4740398c:	10400031 	beqz	v0,47403a54 <canvas_create+0x23c>
47403990:	ae020000 	sw	v0,0(s0)
47403994:	8e4c0008 	lw	t4,8(s2)
47403998:	8e4d000c 	lw	t5,12(s2)
4740399c:	00002821 	move	a1,zero
474039a0:	718d3802 	mul	a3,t4,t5
474039a4:	0dd045f0 	jal	474117c0 <memset>
474039a8:	70f43002 	mul	a2,a3,s4
474039ac:	02003021 	move	a2,s0
474039b0:	02602021 	move	a0,s3
474039b4:	0dd0465f 	jal	4741197c <gui_fb_device_control>
474039b8:	00002821 	move	a1,zero
474039bc:	0dd04662 	jal	47411988 <gui_select_layer>
474039c0:	02602021 	move	a0,s3
474039c4:	8e47000c 	lw	a3,12(s2)
474039c8:	8e440000 	lw	a0,0(s2)
474039cc:	8e450004 	lw	a1,4(s2)
474039d0:	8e460008 	lw	a2,8(s2)
474039d4:	24120002 	li	s2,2
474039d8:	afb20010 	sw	s2,16(sp)
474039dc:	afa00014 	sw	zero,20(sp)
474039e0:	0dd0466e 	jal	474119b8 <gui_wm_create_window>
474039e4:	afa00018 	sw	zero,24(sp)
474039e8:	ae220000 	sw	v0,0(s1)
474039ec:	0dd04662 	jal	47411988 <gui_select_layer>
474039f0:	00002021 	move	a0,zero
474039f4:	8e220000 	lw	v0,0(s1)
474039f8:	8fbf0034 	lw	ra,52(sp)
474039fc:	8fb40030 	lw	s4,48(sp)
47403a00:	8fb3002c 	lw	s3,44(sp)
47403a04:	8fb20028 	lw	s2,40(sp)
47403a08:	8fb10024 	lw	s1,36(sp)
47403a0c:	8fb00020 	lw	s0,32(sp)
47403a10:	03e00008 	jr	ra
47403a14:	27bd0038 	addiu	sp,sp,56
47403a18:	10e2000b 	beq	a3,v0,47403a48 <canvas_create+0x230>
47403a1c:	3c084742 	lui	t0,0x4742
47403a20:	8d0a85fc 	lw	t2,-31236(t0)
47403a24:	24060001 	li	a2,1
47403a28:	24090001 	li	t1,1
47403a2c:	ae060004 	sw	a2,4(s0)
47403a30:	1549ffcf 	bne	t2,t1,47403970 <canvas_create+0x158>
47403a34:	24140003 	li	s4,3
47403a38:	8e440008 	lw	a0,8(s2)
47403a3c:	8e42000c 	lw	v0,12(s2)
47403a40:	1000ffce 	b	4740397c <canvas_create+0x164>
47403a44:	2405000a 	li	a1,10
47403a48:	24140003 	li	s4,3
47403a4c:	1000ffc3 	b	4740395c <canvas_create+0x144>
47403a50:	ae070004 	sw	a3,4(s0)
47403a54:	02202021 	move	a0,s1
47403a58:	00002821 	move	a1,zero
47403a5c:	0dd045f0 	jal	474117c0 <memset>
47403a60:	24060020 	li	a2,32
47403a64:	0dd04202 	jal	47410808 <__errno>
47403a68:	3c104741 	lui	s0,0x4741
47403a6c:	0dd041ff 	jal	474107fc <getpid>
47403a70:	0040a021 	move	s4,v0
47403a74:	3c114741 	lui	s1,0x4741
47403a78:	8e850000 	lw	a1,0(s4)
47403a7c:	3c044741 	lui	a0,0x4741
47403a80:	00403021 	move	a2,v0
47403a84:	241300e9 	li	s3,233
47403a88:	26222010 	addiu	v0,s1,8208
47403a8c:	24843834 	addiu	a0,a0,14388
47403a90:	26073828 	addiu	a3,s0,14376
47403a94:	afb30010 	sw	s3,16(sp)
47403a98:	0dd046c7 	jal	47411b1c <printf>
47403a9c:	afa20014 	sw	v0,20(sp)
47403aa0:	1000ff85 	b	474038b8 <canvas_create+0xa0>
47403aa4:	8fbf0034 	lw	ra,52(sp)

47403aa8 <canvas_delete>:
47403aa8:	27bdffe0 	addiu	sp,sp,-32
47403aac:	afb10014 	sw	s1,20(sp)
47403ab0:	afb00010 	sw	s0,16(sp)
47403ab4:	afbf0018 	sw	ra,24(sp)
47403ab8:	0dd00df6 	jal	474037d8 <canvas_get_layer>
47403abc:	00000000 	nop
47403ac0:	3c044742 	lui	a0,0x4742
47403ac4:	00021940 	sll	v1,v0,0x5
47403ac8:	00408021 	move	s0,v0
47403acc:	24828610 	addiu	v0,a0,-31216
47403ad0:	00628821 	addu	s1,v1,v0
47403ad4:	1a00001b 	blez	s0,47403b44 <canvas_delete+0x9c>
47403ad8:	00001021 	move	v0,zero
47403adc:	0dd04671 	jal	474119c4 <gui_wm_delete_window>
47403ae0:	8e240000 	lw	a0,0(s1)
47403ae4:	24050002 	li	a1,2
47403ae8:	02002021 	move	a0,s0
47403aec:	00003021 	move	a2,zero
47403af0:	ae200000 	sw	zero,0(s1)
47403af4:	ae200018 	sw	zero,24(s1)
47403af8:	0dd0465f 	jal	4741197c <gui_fb_device_control>
47403afc:	ae20001c 	sw	zero,28(s1)
47403b00:	8e250008 	lw	a1,8(s1)
47403b04:	10a0000b 	beqz	a1,47403b34 <canvas_delete+0x8c>
47403b08:	02202021 	move	a0,s1
47403b0c:	3c084742 	lui	t0,0x4742
47403b10:	8d0785fc 	lw	a3,-31236(t0)
47403b14:	24060001 	li	a2,1
47403b18:	10e60002 	beq	a3,a2,47403b24 <canvas_delete+0x7c>
47403b1c:	00a02021 	move	a0,a1
47403b20:	00a02021 	move	a0,a1
47403b24:	0dd046eb 	jal	47411bac <sys_mem_free>
47403b28:	00000000 	nop
47403b2c:	ae200008 	sw	zero,8(s1)
47403b30:	02202021 	move	a0,s1
47403b34:	00002821 	move	a1,zero
47403b38:	0dd045f0 	jal	474117c0 <memset>
47403b3c:	24060020 	li	a2,32
47403b40:	24020001 	li	v0,1
47403b44:	8fbf0018 	lw	ra,24(sp)
47403b48:	8fb10014 	lw	s1,20(sp)
47403b4c:	8fb00010 	lw	s0,16(sp)
47403b50:	03e00008 	jr	ra
47403b54:	27bd0020 	addiu	sp,sp,32

47403b58 <canvas_show>:
47403b58:	27bdffe8 	addiu	sp,sp,-24
47403b5c:	afb00010 	sw	s0,16(sp)
47403b60:	afbf0014 	sw	ra,20(sp)
47403b64:	0dd00df6 	jal	474037d8 <canvas_get_layer>
47403b68:	00000000 	nop
47403b6c:	00408021 	move	s0,v0
47403b70:	00402021 	move	a0,v0
47403b74:	24050003 	li	a1,3
47403b78:	24060001 	li	a2,1
47403b7c:	1a00000a 	blez	s0,47403ba8 <canvas_show+0x50>
47403b80:	00001021 	move	v0,zero
47403b84:	0dd0465f 	jal	4741197c <gui_fb_device_control>
47403b88:	00000000 	nop
47403b8c:	3c064742 	lui	a2,0x4742
47403b90:	24c28610 	addiu	v0,a2,-31216
47403b94:	00102940 	sll	a1,s0,0x5
47403b98:	00a21821 	addu	v1,a1,v0
47403b9c:	24040001 	li	a0,1
47403ba0:	ac640018 	sw	a0,24(v1)
47403ba4:	24020001 	li	v0,1
47403ba8:	8fbf0014 	lw	ra,20(sp)
47403bac:	8fb00010 	lw	s0,16(sp)
47403bb0:	03e00008 	jr	ra
47403bb4:	27bd0018 	addiu	sp,sp,24

47403bb8 <canvas_hide>:
47403bb8:	27bdffe8 	addiu	sp,sp,-24
47403bbc:	afb00010 	sw	s0,16(sp)
47403bc0:	afbf0014 	sw	ra,20(sp)
47403bc4:	0dd00df6 	jal	474037d8 <canvas_get_layer>
47403bc8:	00000000 	nop
47403bcc:	00408021 	move	s0,v0
47403bd0:	00402021 	move	a0,v0
47403bd4:	24050003 	li	a1,3
47403bd8:	00003021 	move	a2,zero
47403bdc:	1a000009 	blez	s0,47403c04 <canvas_hide+0x4c>
47403be0:	00001021 	move	v0,zero
47403be4:	0dd0465f 	jal	4741197c <gui_fb_device_control>
47403be8:	00000000 	nop
47403bec:	3c054742 	lui	a1,0x4742
47403bf0:	24a28610 	addiu	v0,a1,-31216
47403bf4:	00102140 	sll	a0,s0,0x5
47403bf8:	00821821 	addu	v1,a0,v0
47403bfc:	ac600018 	sw	zero,24(v1)
47403c00:	24020001 	li	v0,1
47403c04:	8fbf0014 	lw	ra,20(sp)
47403c08:	8fb00010 	lw	s0,16(sp)
47403c0c:	03e00008 	jr	ra
47403c10:	27bd0018 	addiu	sp,sp,24

47403c14 <canvas_set_region>:
47403c14:	27bdffd0 	addiu	sp,sp,-48
47403c18:	afb30024 	sw	s3,36(sp)
47403c1c:	afb1001c 	sw	s1,28(sp)
47403c20:	afbf002c 	sw	ra,44(sp)
47403c24:	afb40028 	sw	s4,40(sp)
47403c28:	afb20020 	sw	s2,32(sp)
47403c2c:	afb00018 	sw	s0,24(sp)
47403c30:	0dd00df6 	jal	474037d8 <canvas_get_layer>
47403c34:	00a08821 	move	s1,a1
47403c38:	00409821 	move	s3,v0
47403c3c:	1a60003c 	blez	s3,47403d30 <canvas_set_region+0x11c>
47403c40:	00001021 	move	v0,zero
47403c44:	3c0e4742 	lui	t6,0x4742
47403c48:	25c88610 	addiu	t0,t6,-31216
47403c4c:	00136940 	sll	t5,s3,0x5
47403c50:	01a89021 	addu	s2,t5,t0
47403c54:	26500008 	addiu	s0,s2,8
47403c58:	8e270008 	lw	a3,8(s1)
47403c5c:	8e2c000c 	lw	t4,12(s1)
47403c60:	860b000e 	lh	t3,14(s0)
47403c64:	8608000a 	lh	t0,10(s0)
47403c68:	70ec2002 	mul	a0,a3,t4
47403c6c:	860a000c 	lh	t2,12(s0)
47403c70:	86070008 	lh	a3,8(s0)
47403c74:	01684823 	subu	t1,t3,t0
47403c78:	25230001 	addiu	v1,t1,1
47403c7c:	01473023 	subu	a2,t2,a3
47403c80:	70c32802 	mul	a1,a2,v1
47403c84:	00a31021 	addu	v0,a1,v1
47403c88:	5082006b 	beql	a0,v0,47403e38 <canvas_set_region+0x224>
47403c8c:	8e250000 	lw	a1,0(s1)
47403c90:	8e440008 	lw	a0,8(s2)
47403c94:	1480002e 	bnez	a0,47403d50 <canvas_set_region+0x13c>
47403c98:	3c144742 	lui	s4,0x4742
47403c9c:	8e430004 	lw	v1,4(s2)
47403ca0:	10600031 	beqz	v1,47403d68 <canvas_set_region+0x154>
47403ca4:	24060002 	li	a2,2
47403ca8:	240f0001 	li	t7,1
47403cac:	106f0066 	beq	v1,t7,47403e48 <canvas_set_region+0x234>
47403cb0:	8e9985fc 	lw	t9,-31236(s4)
47403cb4:	24180001 	li	t8,1
47403cb8:	24140001 	li	s4,1
47403cbc:	ae180004 	sw	t8,4(s0)
47403cc0:	1734002e 	bne	t9,s4,47403d7c <canvas_set_region+0x168>
47403cc4:	24060003 	li	a2,3
47403cc8:	8e240008 	lw	a0,8(s1)
47403ccc:	8e22000c 	lw	v0,12(s1)
47403cd0:	2405000a 	li	a1,10
47403cd4:	70822002 	mul	a0,a0,v0
47403cd8:	0dd046e8 	jal	47411ba0 <sys_mem_allocate>
47403cdc:	70862002 	mul	a0,a0,a2
47403ce0:	ae020000 	sw	v0,0(s0)
47403ce4:	8e1f0000 	lw	ra,0(s0)
47403ce8:	57e0002f 	bnezl	ra,47403da8 <canvas_set_region+0x194>
47403cec:	8e250000 	lw	a1,0(s1)
47403cf0:	0dd04202 	jal	47410808 <__errno>
47403cf4:	3c134741 	lui	s3,0x4741
47403cf8:	0dd041ff 	jal	474107fc <getpid>
47403cfc:	0040a021 	move	s4,v0
47403d00:	3c114741 	lui	s1,0x4741
47403d04:	8e850000 	lw	a1,0(s4)
47403d08:	3c034741 	lui	v1,0x4741
47403d0c:	24643868 	addiu	a0,v1,14440
47403d10:	00403021 	move	a2,v0
47403d14:	26673828 	addiu	a3,s3,14376
47403d18:	241201cc 	li	s2,460
47403d1c:	26302038 	addiu	s0,s1,8248
47403d20:	afb20010 	sw	s2,16(sp)
47403d24:	0dd046c7 	jal	47411b1c <printf>
47403d28:	afb00014 	sw	s0,20(sp)
47403d2c:	00001021 	move	v0,zero
47403d30:	8fbf002c 	lw	ra,44(sp)
47403d34:	8fb40028 	lw	s4,40(sp)
47403d38:	8fb30024 	lw	s3,36(sp)
47403d3c:	8fb20020 	lw	s2,32(sp)
47403d40:	8fb1001c 	lw	s1,28(sp)
47403d44:	8fb00018 	lw	s0,24(sp)
47403d48:	03e00008 	jr	ra
47403d4c:	27bd0030 	addiu	sp,sp,48
47403d50:	0dd046eb 	jal	47411bac <sys_mem_free>
47403d54:	00000000 	nop
47403d58:	8e430004 	lw	v1,4(s2)
47403d5c:	1460ffd2 	bnez	v1,47403ca8 <canvas_set_region+0x94>
47403d60:	ae000000 	sw	zero,0(s0)
47403d64:	24060002 	li	a2,2
47403d68:	ae000004 	sw	zero,4(s0)
47403d6c:	8e9985fc 	lw	t9,-31236(s4)
47403d70:	24140001 	li	s4,1
47403d74:	5334ffd5 	beql	t9,s4,47403ccc <canvas_set_region+0xb8>
47403d78:	8e240008 	lw	a0,8(s1)
47403d7c:	8e240008 	lw	a0,8(s1)
47403d80:	8e22000c 	lw	v0,12(s1)
47403d84:	24050011 	li	a1,17
47403d88:	70822002 	mul	a0,a0,v0
47403d8c:	0dd046e8 	jal	47411ba0 <sys_mem_allocate>
47403d90:	70862002 	mul	a0,a0,a2
47403d94:	ae020000 	sw	v0,0(s0)
47403d98:	8e1f0000 	lw	ra,0(s0)
47403d9c:	13e0ffd4 	beqz	ra,47403cf0 <canvas_set_region+0xdc>
47403da0:	00000000 	nop
47403da4:	8e250000 	lw	a1,0(s1)
47403da8:	8e260004 	lw	a2,4(s1)
47403dac:	86070008 	lh	a3,8(s0)
47403db0:	8608000a 	lh	t0,10(s0)
47403db4:	8e440000 	lw	a0,0(s2)
47403db8:	00a72823 	subu	a1,a1,a3
47403dbc:	0dd0466b 	jal	474119ac <gui_wm_move_window>
47403dc0:	00c83023 	subu	a2,a2,t0
47403dc4:	8e440000 	lw	a0,0(s2)
47403dc8:	8e250008 	lw	a1,8(s1)
47403dcc:	0dd04677 	jal	474119dc <gui_wm_set_size>
47403dd0:	8e26000c 	lw	a2,12(s1)
47403dd4:	8e2a0000 	lw	t2,0(s1)
47403dd8:	8e290004 	lw	t1,4(s1)
47403ddc:	8e2c000c 	lw	t4,12(s1)
47403de0:	8e270008 	lw	a3,8(s1)
47403de4:	012c2821 	addu	a1,t1,t4
47403de8:	01473021 	addu	a2,t2,a3
47403dec:	24c2ffff 	addiu	v0,a2,-1
47403df0:	24abffff 	addiu	t3,a1,-1
47403df4:	02602021 	move	a0,s3
47403df8:	02003021 	move	a2,s0
47403dfc:	a602000c 	sh	v0,12(s0)
47403e00:	a60b000e 	sh	t3,14(s0)
47403e04:	a60a0008 	sh	t2,8(s0)
47403e08:	a609000a 	sh	t1,10(s0)
47403e0c:	0dd0465f 	jal	4741197c <gui_fb_device_control>
47403e10:	24050001 	li	a1,1
47403e14:	8fbf002c 	lw	ra,44(sp)
47403e18:	8fb40028 	lw	s4,40(sp)
47403e1c:	8fb30024 	lw	s3,36(sp)
47403e20:	8fb20020 	lw	s2,32(sp)
47403e24:	8fb1001c 	lw	s1,28(sp)
47403e28:	8fb00018 	lw	s0,24(sp)
47403e2c:	24020001 	li	v0,1
47403e30:	03e00008 	jr	ra
47403e34:	27bd0030 	addiu	sp,sp,48
47403e38:	10a70006 	beq	a1,a3,47403e54 <canvas_set_region+0x240>
47403e3c:	8e260004 	lw	a2,4(s1)
47403e40:	1000ffdd 	b	47403db8 <canvas_set_region+0x1a4>
47403e44:	8e440000 	lw	a0,0(s2)
47403e48:	24060003 	li	a2,3
47403e4c:	1000ffc7 	b	47403d6c <canvas_set_region+0x158>
47403e50:	ae030004 	sw	v1,4(s0)
47403e54:	14c8ffd7 	bne	a2,t0,47403db4 <canvas_set_region+0x1a0>
47403e58:	24020001 	li	v0,1
47403e5c:	1000ffb5 	b	47403d34 <canvas_set_region+0x120>
47403e60:	8fbf002c 	lw	ra,44(sp)

47403e64 <canvas_erase>:
47403e64:	27bdffb0 	addiu	sp,sp,-80
47403e68:	afb20048 	sw	s2,72(sp)
47403e6c:	afb10044 	sw	s1,68(sp)
47403e70:	afbf004c 	sw	ra,76(sp)
47403e74:	afb00040 	sw	s0,64(sp)
47403e78:	00a08821 	move	s1,a1
47403e7c:	10a00064 	beqz	a1,47404010 <canvas_erase+0x1ac>
47403e80:	00809021 	move	s2,a0
47403e84:	8ca50000 	lw	a1,0(a1)
47403e88:	04a00041 	bltz	a1,47403f90 <canvas_erase+0x12c>
47403e8c:	00000000 	nop
47403e90:	8e260004 	lw	a2,4(s1)
47403e94:	04c0003e 	bltz	a2,47403f90 <canvas_erase+0x12c>
47403e98:	00000000 	nop
47403e9c:	0dd00df6 	jal	474037d8 <canvas_get_layer>
47403ea0:	02402021 	move	a0,s2
47403ea4:	00404021 	move	t0,v0
47403ea8:	19000031 	blez	t0,47403f70 <canvas_erase+0x10c>
47403eac:	00001021 	move	v0,zero
47403eb0:	3c104742 	lui	s0,0x4742
47403eb4:	0008c940 	sll	t9,t0,0x5
47403eb8:	261f8620 	addiu	ra,s0,-31200
47403ebc:	033f3821 	addu	a3,t9,ra
47403ec0:	94e60004 	lhu	a2,4(a3)
47403ec4:	94f80000 	lhu	t8,0(a3)
47403ec8:	94ee0002 	lhu	t6,2(a3)
47403ecc:	00d87823 	subu	t7,a2,t8
47403ed0:	94ed0006 	lhu	t5,6(a3)
47403ed4:	8e260000 	lw	a2,0(s1)
47403ed8:	8e270008 	lw	a3,8(s1)
47403edc:	25ec0001 	addiu	t4,t7,1
47403ee0:	7c0c5e20 	seh	t3,t4
47403ee4:	00c72021 	addu	a0,a2,a3
47403ee8:	01ae5023 	subu	t2,t5,t6
47403eec:	25490001 	addiu	t1,t2,1
47403ef0:	01662823 	subu	a1,t3,a2
47403ef4:	0164182a 	slt	v1,t3,a0
47403ef8:	7c092620 	seh	a0,t1
47403efc:	10600022 	beqz	v1,47403f88 <canvas_erase+0x124>
47403f00:	7c054e20 	seh	t1,a1
47403f04:	8e250004 	lw	a1,4(s1)
47403f08:	8e27000c 	lw	a3,12(s1)
47403f0c:	00851823 	subu	v1,a0,a1
47403f10:	00a71021 	addu	v0,a1,a3
47403f14:	0082882a 	slt	s1,a0,v0
47403f18:	16200002 	bnez	s1,47403f24 <canvas_erase+0xc0>
47403f1c:	7c031e20 	seh	v1,v1
47403f20:	7c071e20 	seh	v1,a3
47403f24:	01266021 	addu	t4,t1,a2
47403f28:	00655021 	addu	t2,v1,a1
47403f2c:	2584ffff 	addiu	a0,t4,-1
47403f30:	254bffff 	addiu	t3,t2,-1
47403f34:	a7a4002c 	sh	a0,44(sp)
47403f38:	a7a60028 	sh	a2,40(sp)
47403f3c:	a7a5002a 	sh	a1,42(sp)
47403f40:	a7ab002e 	sh	t3,46(sp)
47403f44:	afb20034 	sw	s2,52(sp)
47403f48:	8fa90028 	lw	t1,40(sp)
47403f4c:	8fb2002c 	lw	s2,44(sp)
47403f50:	01002021 	move	a0,t0
47403f54:	24050006 	li	a1,6
47403f58:	27a60030 	addiu	a2,sp,48
47403f5c:	afa90038 	sw	t1,56(sp)
47403f60:	afb2003c 	sw	s2,60(sp)
47403f64:	0dd0465f 	jal	4741197c <gui_fb_device_control>
47403f68:	afa80030 	sw	t0,48(sp)
47403f6c:	24020001 	li	v0,1
47403f70:	8fbf004c 	lw	ra,76(sp)
47403f74:	8fb20048 	lw	s2,72(sp)
47403f78:	8fb10044 	lw	s1,68(sp)
47403f7c:	8fb00040 	lw	s0,64(sp)
47403f80:	03e00008 	jr	ra
47403f84:	27bd0050 	addiu	sp,sp,80
47403f88:	1000ffde 	b	47403f04 <canvas_erase+0xa0>
47403f8c:	7c074e20 	seh	t1,a3
47403f90:	0dd04202 	jal	47410808 <__errno>
47403f94:	00000000 	nop
47403f98:	0dd041ff 	jal	474107fc <getpid>
47403f9c:	00408021 	move	s0,v0
47403fa0:	8e050000 	lw	a1,0(s0)
47403fa4:	8e2d0000 	lw	t5,0(s1)
47403fa8:	8e2c0004 	lw	t4,4(s1)
47403fac:	8e2a0008 	lw	t2,8(s1)
47403fb0:	8e2b000c 	lw	t3,12(s1)
47403fb4:	3c1f4741 	lui	ra,0x4741
47403fb8:	3c194741 	lui	t9,0x4741
47403fbc:	3c0f4741 	lui	t7,0x4741
47403fc0:	24180214 	li	t8,532
47403fc4:	25ee204c 	addiu	t6,t7,8268
47403fc8:	27e43890 	addiu	a0,ra,14480
47403fcc:	00403021 	move	a2,v0
47403fd0:	27273828 	addiu	a3,t9,14376
47403fd4:	afb80010 	sw	t8,16(sp)
47403fd8:	afae0014 	sw	t6,20(sp)
47403fdc:	afad0018 	sw	t5,24(sp)
47403fe0:	afac001c 	sw	t4,28(sp)
47403fe4:	afaa0020 	sw	t2,32(sp)
47403fe8:	0dd046c7 	jal	47411b1c <printf>
47403fec:	afab0024 	sw	t3,36(sp)
47403ff0:	8e290000 	lw	t1,0(s1)
47403ff4:	05220001 	bltzl	t1,47403ffc <canvas_erase+0x198>
47403ff8:	ae200000 	sw	zero,0(s1)
47403ffc:	8e220004 	lw	v0,4(s1)
47404000:	0442ffa6 	bltzl	v0,47403e9c <canvas_erase+0x38>
47404004:	ae200004 	sw	zero,4(s1)
47404008:	1000ffa4 	b	47403e9c <canvas_erase+0x38>
4740400c:	00000000 	nop
47404010:	0dd04202 	jal	47410808 <__errno>
47404014:	00000000 	nop
47404018:	0dd041ff 	jal	474107fc <getpid>
4740401c:	00408021 	move	s0,v0
47404020:	8e050000 	lw	a1,0(s0)
47404024:	3c034741 	lui	v1,0x4741
47404028:	3c044741 	lui	a0,0x4741
4740402c:	3c074741 	lui	a3,0x4741
47404030:	00403021 	move	a2,v0
47404034:	2408020e 	li	t0,526
47404038:	2462204c 	addiu	v0,v1,8268
4740403c:	248438d0 	addiu	a0,a0,14544
47404040:	24e73828 	addiu	a3,a3,14376
47404044:	afa80010 	sw	t0,16(sp)
47404048:	0dd046c7 	jal	47411b1c <printf>
4740404c:	afa20014 	sw	v0,20(sp)
47404050:	1000ffc7 	b	47403f70 <canvas_erase+0x10c>
47404054:	00001021 	move	v0,zero

47404058 <canvas_erase_all>:
47404058:	27bdffd8 	addiu	sp,sp,-40
4740405c:	afb00020 	sw	s0,32(sp)
47404060:	afbf0024 	sw	ra,36(sp)
47404064:	0dd00df6 	jal	474037d8 <canvas_get_layer>
47404068:	00808021 	move	s0,a0
4740406c:	3c044742 	lui	a0,0x4742
47404070:	00405021 	move	t2,v0
47404074:	00021940 	sll	v1,v0,0x5
47404078:	24828620 	addiu	v0,a0,-31200
4740407c:	00624821 	addu	t1,v1,v0
47404080:	01402021 	move	a0,t2
47404084:	24050006 	li	a1,6
47404088:	27a60010 	addiu	a2,sp,16
4740408c:	1940000f 	blez	t2,474040cc <canvas_erase_all+0x74>
47404090:	00001021 	move	v0,zero
47404094:	95280002 	lhu	t0,2(t1)
47404098:	952b0006 	lhu	t3,6(t1)
4740409c:	952c0004 	lhu	t4,4(t1)
474040a0:	952d0000 	lhu	t5,0(t1)
474040a4:	01683823 	subu	a3,t3,t0
474040a8:	018d4823 	subu	t1,t4,t5
474040ac:	afb00014 	sw	s0,20(sp)
474040b0:	a7a9001c 	sh	t1,28(sp)
474040b4:	a7a7001e 	sh	a3,30(sp)
474040b8:	afaa0010 	sw	t2,16(sp)
474040bc:	a7a00018 	sh	zero,24(sp)
474040c0:	0dd0465f 	jal	4741197c <gui_fb_device_control>
474040c4:	a7a0001a 	sh	zero,26(sp)
474040c8:	24020001 	li	v0,1
474040cc:	8fbf0024 	lw	ra,36(sp)
474040d0:	8fb00020 	lw	s0,32(sp)
474040d4:	03e00008 	jr	ra
474040d8:	27bd0028 	addiu	sp,sp,40

474040dc <canvas_set_alpha>:
474040dc:	27bdffe8 	addiu	sp,sp,-24
474040e0:	afb00010 	sw	s0,16(sp)
474040e4:	afbf0014 	sw	ra,20(sp)
474040e8:	0dd00df6 	jal	474037d8 <canvas_get_layer>
474040ec:	00a08021 	move	s0,a1
474040f0:	00402021 	move	a0,v0
474040f4:	02003021 	move	a2,s0
474040f8:	24050005 	li	a1,5
474040fc:	18400004 	blez	v0,47404110 <canvas_set_alpha+0x34>
47404100:	00001821 	move	v1,zero
47404104:	0dd0465f 	jal	4741197c <gui_fb_device_control>
47404108:	00000000 	nop
4740410c:	24030001 	li	v1,1
47404110:	8fbf0014 	lw	ra,20(sp)
47404114:	8fb00010 	lw	s0,16(sp)
47404118:	00601021 	move	v0,v1
4740411c:	03e00008 	jr	ra
47404120:	27bd0018 	addiu	sp,sp,24

47404124 <canvas_get_top>:
47404124:	3c034742 	lui	v1,0x4742
47404128:	24628610 	addiu	v0,v1,-31216
4740412c:	244502e0 	addiu	a1,v0,736
47404130:	2407fffd 	li	a3,-3
47404134:	24040017 	li	a0,23
47404138:	10000003 	b	47404148 <canvas_get_top+0x24>
4740413c:	24060001 	li	a2,1
47404140:	18800008 	blez	a0,47404164 <canvas_get_top+0x40>
47404144:	24a5ffe0 	addiu	a1,a1,-32
47404148:	8ca30018 	lw	v1,24(a1)
4740414c:	1466fffc 	bne	v1,a2,47404140 <canvas_get_top+0x1c>
47404150:	2484ffff 	addiu	a0,a0,-1
47404154:	8ca8001c 	lw	t0,28(a1)
47404158:	1503fff9 	bne	t0,v1,47404140 <canvas_get_top+0x1c>
4740415c:	00000000 	nop
47404160:	8ca70000 	lw	a3,0(a1)
47404164:	03e00008 	jr	ra
47404168:	00e01021 	move	v0,a3

4740416c <canvas_set_top>:
4740416c:	03e00008 	jr	ra
47404170:	00001021 	move	v0,zero

47404174 <canvas_get_info>:
47404174:	27bdff98 	addiu	sp,sp,-104
47404178:	afb20058 	sw	s2,88(sp)
4740417c:	afbf0060 	sw	ra,96(sp)
47404180:	afb3005c 	sw	s3,92(sp)
47404184:	afb10054 	sw	s1,84(sp)
47404188:	afb00050 	sw	s0,80(sp)
4740418c:	00a09021 	move	s2,a1
47404190:	afa00020 	sw	zero,32(sp)
47404194:	afa00024 	sw	zero,36(sp)
47404198:	afa00028 	sw	zero,40(sp)
4740419c:	afa0002c 	sw	zero,44(sp)
474041a0:	afa00030 	sw	zero,48(sp)
474041a4:	afa00034 	sw	zero,52(sp)
474041a8:	afa00038 	sw	zero,56(sp)
474041ac:	afa0003c 	sw	zero,60(sp)
474041b0:	afa00040 	sw	zero,64(sp)
474041b4:	afa00044 	sw	zero,68(sp)
474041b8:	14800023 	bnez	a0,47404248 <canvas_get_info+0xd4>
474041bc:	afa00048 	sw	zero,72(sp)
474041c0:	3c044741 	lui	a0,0x4741
474041c4:	24843904 	addiu	a0,a0,14596
474041c8:	24050002 	li	a1,2
474041cc:	0dd046d0 	jal	47411b40 <sys_open>
474041d0:	00003021 	move	a2,zero
474041d4:	04400037 	bltz	v0,474042b4 <canvas_get_info+0x140>
474041d8:	00408821 	move	s1,v0
474041dc:	27a60020 	addiu	a2,sp,32
474041e0:	00402021 	move	a0,v0
474041e4:	0dd046d9 	jal	47411b64 <sys_ioctl>
474041e8:	24054662 	li	a1,18018
474041ec:	04400043 	bltz	v0,474042fc <canvas_get_info+0x188>
474041f0:	00409821 	move	s3,v0
474041f4:	0dd046d3 	jal	47411b4c <sys_close>
474041f8:	02202021 	move	a0,s1
474041fc:	87a50024 	lh	a1,36(sp)
47404200:	87ae0020 	lh	t6,32(sp)
47404204:	ae400000 	sw	zero,0(s2)
47404208:	ae450010 	sw	a1,16(s2)
4740420c:	ae4e000c 	sw	t6,12(s2)
47404210:	ae400004 	sw	zero,4(s2)
47404214:	ae400008 	sw	zero,8(s2)
47404218:	26460014 	addiu	a2,s2,20
4740421c:	00002021 	move	a0,zero
47404220:	0dd0465f 	jal	4741197c <gui_fb_device_control>
47404224:	24050007 	li	a1,7
47404228:	24020001 	li	v0,1
4740422c:	8fbf0060 	lw	ra,96(sp)
47404230:	8fb3005c 	lw	s3,92(sp)
47404234:	8fb20058 	lw	s2,88(sp)
47404238:	8fb10054 	lw	s1,84(sp)
4740423c:	8fb00050 	lw	s0,80(sp)
47404240:	03e00008 	jr	ra
47404244:	27bd0068 	addiu	sp,sp,104
47404248:	0dd00df6 	jal	474037d8 <canvas_get_layer>
4740424c:	00000000 	nop
47404250:	00402021 	move	a0,v0
47404254:	1880fff5 	blez	a0,4740422c <canvas_get_info+0xb8>
47404258:	00001021 	move	v0,zero
4740425c:	3c0b4742 	lui	t3,0x4742
47404260:	00044940 	sll	t1,a0,0x5
47404264:	256a8610 	addiu	t2,t3,-31216
47404268:	012a2021 	addu	a0,t1,t2
4740426c:	24860010 	addiu	a2,a0,16
47404270:	84910010 	lh	s1,16(a0)
47404274:	84cf0002 	lh	t7,2(a2)
47404278:	84c70006 	lh	a3,6(a2)
4740427c:	84c80004 	lh	t0,4(a2)
47404280:	00ef1823 	subu	v1,a3,t7
47404284:	01111023 	subu	v0,t0,s1
47404288:	8c9f0008 	lw	ra,8(a0)
4740428c:	8c990004 	lw	t9,4(a0)
47404290:	24580001 	addiu	t8,v0,1
47404294:	24730001 	addiu	s3,v1,1
47404298:	ae5f0014 	sw	ra,20(s2)
4740429c:	ae590000 	sw	t9,0(s2)
474042a0:	ae58000c 	sw	t8,12(s2)
474042a4:	ae530010 	sw	s3,16(s2)
474042a8:	ae510004 	sw	s1,4(s2)
474042ac:	1000ffde 	b	47404228 <canvas_get_info+0xb4>
474042b0:	ae4f0008 	sw	t7,8(s2)
474042b4:	0dd04202 	jal	47410808 <__errno>
474042b8:	00000000 	nop
474042bc:	0dd041ff 	jal	474107fc <getpid>
474042c0:	00408021 	move	s0,v0
474042c4:	8e050000 	lw	a1,0(s0)
474042c8:	3c064741 	lui	a2,0x4741
474042cc:	3c034741 	lui	v1,0x4741
474042d0:	3c074741 	lui	a3,0x4741
474042d4:	24c4390c 	addiu	a0,a2,14604
474042d8:	240802e1 	li	t0,737
474042dc:	00403021 	move	a2,v0
474042e0:	24e73828 	addiu	a3,a3,14376
474042e4:	2462205c 	addiu	v0,v1,8284
474042e8:	afa80010 	sw	t0,16(sp)
474042ec:	0dd046c7 	jal	47411b1c <printf>
474042f0:	afa20014 	sw	v0,20(sp)
474042f4:	1000ffc2 	b	47404200 <canvas_get_info+0x8c>
474042f8:	87a50024 	lh	a1,36(sp)
474042fc:	0dd04202 	jal	47410808 <__errno>
47404300:	00000000 	nop
47404304:	0dd041ff 	jal	474107fc <getpid>
47404308:	00408021 	move	s0,v0
4740430c:	8e050000 	lw	a1,0(s0)
47404310:	3c0d4741 	lui	t5,0x4741
47404314:	3c0c4741 	lui	t4,0x4741
47404318:	3c0a4741 	lui	t2,0x4741
4740431c:	240b02ed 	li	t3,749
47404320:	2549205c 	addiu	t1,t2,8284
47404324:	25a43948 	addiu	a0,t5,14664
47404328:	00403021 	move	a2,v0
4740432c:	25873828 	addiu	a3,t4,14376
47404330:	afab0010 	sw	t3,16(sp)
47404334:	afa90014 	sw	t1,20(sp)
47404338:	0dd046c7 	jal	47411b1c <printf>
4740433c:	afb30018 	sw	s3,24(sp)
47404340:	1000ffac 	b	474041f4 <canvas_get_info+0x80>
47404344:	00000000 	nop

47404348 <canvas_get_blending_top>:
47404348:	3c034742 	lui	v1,0x4742
4740434c:	24628610 	addiu	v0,v1,-31216
47404350:	244402e0 	addiu	a0,v0,736
47404354:	2406fffd 	li	a2,-3
47404358:	24030017 	li	v1,23
4740435c:	10000003 	b	4740436c <canvas_get_blending_top+0x24>
47404360:	24050001 	li	a1,1
47404364:	18600005 	blez	v1,4740437c <canvas_get_blending_top+0x34>
47404368:	2484ffe0 	addiu	a0,a0,-32
4740436c:	8c87001c 	lw	a3,28(a0)
47404370:	14e5fffc 	bne	a3,a1,47404364 <canvas_get_blending_top+0x1c>
47404374:	2463ffff 	addiu	v1,v1,-1
47404378:	8c860000 	lw	a2,0(a0)
4740437c:	03e00008 	jr	ra
47404380:	00c01021 	move	v0,a2

47404384 <canvas_set_blending_mode>:
47404384:	27bdffe8 	addiu	sp,sp,-24
47404388:	24020001 	li	v0,1
4740438c:	10820002 	beq	a0,v0,47404398 <canvas_set_blending_mode+0x14>
47404390:	afbf0010 	sw	ra,16(sp)
47404394:	00002021 	move	a0,zero
47404398:	0dd0463b 	jal	474118ec <gui_set_display_mode>
4740439c:	00000000 	nop
474043a0:	8fbf0010 	lw	ra,16(sp)
474043a4:	24020001 	li	v0,1
474043a8:	03e00008 	jr	ra
474043ac:	27bd0018 	addiu	sp,sp,24

474043b0 <canvas_disable_focus>:
474043b0:	27bdffe8 	addiu	sp,sp,-24
474043b4:	afbf0010 	sw	ra,16(sp)
474043b8:	0dd00df6 	jal	474037d8 <canvas_get_layer>
474043bc:	00000000 	nop
474043c0:	3c054742 	lui	a1,0x4742
474043c4:	24a38610 	addiu	v1,a1,-31216
474043c8:	00022140 	sll	a0,v0,0x5
474043cc:	00832021 	addu	a0,a0,v1
474043d0:	18400003 	blez	v0,474043e0 <canvas_disable_focus+0x30>
474043d4:	00001821 	move	v1,zero
474043d8:	ac80001c 	sw	zero,28(a0)
474043dc:	24030001 	li	v1,1
474043e0:	8fbf0010 	lw	ra,16(sp)
474043e4:	00601021 	move	v0,v1
474043e8:	03e00008 	jr	ra
474043ec:	27bd0018 	addiu	sp,sp,24

474043f0 <canvas_enable_focus>:
474043f0:	27bdffe8 	addiu	sp,sp,-24
474043f4:	afbf0010 	sw	ra,16(sp)
474043f8:	0dd00df6 	jal	474037d8 <canvas_get_layer>
474043fc:	00000000 	nop
47404400:	3c054742 	lui	a1,0x4742
47404404:	24a38610 	addiu	v1,a1,-31216
47404408:	00022140 	sll	a0,v0,0x5
4740440c:	00832021 	addu	a0,a0,v1
47404410:	18400004 	blez	v0,47404424 <canvas_enable_focus+0x34>
47404414:	00001821 	move	v1,zero
47404418:	24020001 	li	v0,1
4740441c:	ac82001c 	sw	v0,28(a0)
47404420:	24030001 	li	v1,1
47404424:	8fbf0010 	lw	ra,16(sp)
47404428:	00601021 	move	v0,v1
4740442c:	03e00008 	jr	ra
47404430:	27bd0018 	addiu	sp,sp,24

47404434 <canvas_get_tp_top>:
47404434:	27bdffe8 	addiu	sp,sp,-24
47404438:	afb00010 	sw	s0,16(sp)
4740443c:	2403fffd 	li	v1,-3
47404440:	10800042 	beqz	a0,4740454c <canvas_get_tp_top+0x118>
47404444:	2410fffd 	li	s0,-3
47404448:	3c054742 	lui	a1,0x4742
4740444c:	3c034742 	lui	v1,0x4742
47404450:	24aa8610 	addiu	t2,a1,-31216
47404454:	24798620 	addiu	t9,v1,-31200
47404458:	24070017 	li	a3,23
4740445c:	240b0001 	li	t3,1
47404460:	10000003 	b	47404470 <canvas_get_tp_top+0x3c>
47404464:	24180002 	li	t8,2
47404468:	04e20027 	bltzl	a3,47404508 <canvas_get_tp_top+0xd4>
4740446c:	2404fffd 	li	a0,-3
47404470:	00073140 	sll	a2,a3,0x5
47404474:	00ca1821 	addu	v1,a2,t2
47404478:	8c680018 	lw	t0,24(v1)
4740447c:	150bfffa 	bne	t0,t3,47404468 <canvas_get_tp_top+0x34>
47404480:	24e7ffff 	addiu	a3,a3,-1
47404484:	8c690004 	lw	t1,4(v1)
47404488:	00d92821 	addu	a1,a2,t9
4740448c:	1538fff6 	bne	t1,t8,47404468 <canvas_get_tp_top+0x34>
47404490:	00007821 	move	t7,zero
47404494:	84a80000 	lh	t0,0(a1)
47404498:	84ad0006 	lh	t5,6(a1)
4740449c:	84a90002 	lh	t1,2(a1)
474044a0:	84a30004 	lh	v1,4(a1)
474044a4:	8c8c0000 	lw	t4,0(a0)
474044a8:	00687023 	subu	t6,v1,t0
474044ac:	01a91023 	subu	v0,t5,t1
474044b0:	25c50001 	addiu	a1,t6,1
474044b4:	0188682a 	slt	t5,t4,t0
474044b8:	244e0001 	addiu	t6,v0,1
474044bc:	afa80000 	sw	t0,0(sp)
474044c0:	afa90004 	sw	t1,4(sp)
474044c4:	afa50008 	sw	a1,8(sp)
474044c8:	15a0000b 	bnez	t5,474044f8 <canvas_get_tp_top+0xc4>
474044cc:	afae000c 	sw	t6,12(sp)
474044d0:	8c8d0004 	lw	t5,4(a0)
474044d4:	01051021 	addu	v0,t0,a1
474044d8:	004c282a 	slt	a1,v0,t4
474044dc:	01a9602a 	slt	t4,t5,t1
474044e0:	15800005 	bnez	t4,474044f8 <canvas_get_tp_top+0xc4>
474044e4:	00000000 	nop
474044e8:	012e4021 	addu	t0,t1,t6
474044ec:	14a00002 	bnez	a1,474044f8 <canvas_get_tp_top+0xc4>
474044f0:	010d102a 	slt	v0,t0,t5
474044f4:	2c4f0001 	sltiu	t7,v0,1
474044f8:	15ebffdb 	bne	t7,t3,47404468 <canvas_get_tp_top+0x34>
474044fc:	00ca1021 	addu	v0,a2,t2
47404500:	8c500000 	lw	s0,0(v0)
47404504:	2404fffd 	li	a0,-3
47404508:	16040010 	bne	s0,a0,4740454c <canvas_get_tp_top+0x118>
4740450c:	02001821 	move	v1,s0
47404510:	254402e0 	addiu	a0,t2,736
47404514:	24030017 	li	v1,23
47404518:	24050001 	li	a1,1
4740451c:	10000003 	b	4740452c <canvas_get_tp_top+0xf8>
47404520:	24060002 	li	a2,2
47404524:	04600008 	bltz	v1,47404548 <canvas_get_tp_top+0x114>
47404528:	2484ffe0 	addiu	a0,a0,-32
4740452c:	8c870018 	lw	a3,24(a0)
47404530:	14e5fffc 	bne	a3,a1,47404524 <canvas_get_tp_top+0xf0>
47404534:	2463ffff 	addiu	v1,v1,-1
47404538:	8c8a0004 	lw	t2,4(a0)
4740453c:	1146fff9 	beq	t2,a2,47404524 <canvas_get_tp_top+0xf0>
47404540:	00000000 	nop
47404544:	8c900000 	lw	s0,0(a0)
47404548:	02001821 	move	v1,s0
4740454c:	8fb00010 	lw	s0,16(sp)
47404550:	00601021 	move	v0,v1
47404554:	03e00008 	jr	ra
47404558:	27bd0018 	addiu	sp,sp,24

4740455c <canvas_get_focus>:
4740455c:	27bdffe0 	addiu	sp,sp,-32
47404560:	afbf0018 	sw	ra,24(sp)
47404564:	afb10014 	sw	s1,20(sp)
47404568:	10800007 	beqz	a0,47404588 <canvas_get_focus+0x2c>
4740456c:	afb00010 	sw	s0,16(sp)
47404570:	8c830000 	lw	v1,0(a0)
47404574:	2402000c 	li	v0,12
47404578:	1062000a 	beq	v1,v0,474045a4 <canvas_get_focus+0x48>
4740457c:	2405000d 	li	a1,13
47404580:	5065001a 	beql	v1,a1,474045ec <canvas_get_focus+0x90>
47404584:	8c860008 	lw	a2,8(a0)
47404588:	3c044741 	lui	a0,0x4741
4740458c:	8c827028 	lw	v0,28712(a0)
47404590:	8fbf0018 	lw	ra,24(sp)
47404594:	8fb10014 	lw	s1,20(sp)
47404598:	8fb00010 	lw	s0,16(sp)
4740459c:	03e00008 	jr	ra
474045a0:	27bd0020 	addiu	sp,sp,32
474045a4:	8c840008 	lw	a0,8(a0)
474045a8:	24100001 	li	s0,1
474045ac:	8c830008 	lw	v1,8(a0)
474045b0:	50700021 	beql	v1,s0,47404638 <canvas_get_focus+0xdc>
474045b4:	3c104742 	lui	s0,0x4742
474045b8:	10600039 	beqz	v1,474046a0 <canvas_get_focus+0x144>
474045bc:	00000000 	nop
474045c0:	24020002 	li	v0,2
474045c4:	1062003f 	beq	v1,v0,474046c4 <canvas_get_focus+0x168>
474045c8:	3c114742 	lui	s1,0x4742
474045cc:	3c0b4741 	lui	t3,0x4741
474045d0:	8d647024 	lw	a0,28708(t3)
474045d4:	00801021 	move	v0,a0
474045d8:	8fbf0018 	lw	ra,24(sp)
474045dc:	8fb10014 	lw	s1,20(sp)
474045e0:	8fb00010 	lw	s0,16(sp)
474045e4:	03e00008 	jr	ra
474045e8:	27bd0020 	addiu	sp,sp,32
474045ec:	3c030400 	lui	v1,0x400
474045f0:	8cc40004 	lw	a0,4(a2)
474045f4:	10830045 	beq	a0,v1,4740470c <canvas_get_focus+0x1b0>
474045f8:	0064382b 	sltu	a3,v1,a0
474045fc:	14e00015 	bnez	a3,47404654 <canvas_get_focus+0xf8>
47404600:	3c021000 	lui	v0,0x1000
47404604:	3c030100 	lui	v1,0x100
47404608:	10830040 	beq	a0,v1,4740470c <canvas_get_focus+0x1b0>
4740460c:	3c080200 	lui	t0,0x200
47404610:	1088003f 	beq	a0,t0,47404710 <canvas_get_focus+0x1b4>
47404614:	3c104742 	lui	s0,0x4742
47404618:	3c104741 	lui	s0,0x4741
4740461c:	8e057028 	lw	a1,28712(s0)
47404620:	00a01021 	move	v0,a1
47404624:	8fbf0018 	lw	ra,24(sp)
47404628:	8fb10014 	lw	s1,20(sp)
4740462c:	8fb00010 	lw	s0,16(sp)
47404630:	03e00008 	jr	ra
47404634:	27bd0020 	addiu	sp,sp,32
47404638:	8e088604 	lw	t0,-31228(s0)
4740463c:	1100002c 	beqz	t0,474046f0 <canvas_get_focus+0x194>
47404640:	3c0a4741 	lui	t2,0x4741
47404644:	8d447024 	lw	a0,28708(t2)
47404648:	ae008604 	sw	zero,-31228(s0)
4740464c:	1000ffe2 	b	474045d8 <canvas_get_focus+0x7c>
47404650:	00801021 	move	v0,a0
47404654:	10820006 	beq	a0,v0,47404670 <canvas_get_focus+0x114>
47404658:	0044482b 	sltu	t1,v0,a0
4740465c:	1520003a 	bnez	t1,47404748 <canvas_get_focus+0x1ec>
47404660:	3c0b2000 	lui	t3,0x2000
47404664:	3c0a0800 	lui	t2,0x800
47404668:	148affec 	bne	a0,t2,4740461c <canvas_get_focus+0xc0>
4740466c:	3c104741 	lui	s0,0x4741
47404670:	3c104742 	lui	s0,0x4742
47404674:	8e0e8600 	lw	t6,-31232(s0)
47404678:	55c0ffe8 	bnezl	t6,4740461c <canvas_get_focus+0xc0>
4740467c:	3c104741 	lui	s0,0x4741
47404680:	0dd01049 	jal	47404124 <canvas_get_top>
47404684:	24110001 	li	s1,1
47404688:	00402821 	move	a1,v0
4740468c:	3c0f4741 	lui	t7,0x4741
47404690:	ade27028 	sw	v0,28712(t7)
47404694:	00a01021 	move	v0,a1
47404698:	1000ffe2 	b	47404624 <canvas_get_focus+0xc8>
4740469c:	ae118600 	sw	s1,-31232(s0)
474046a0:	0dd0110d 	jal	47404434 <canvas_get_tp_top>
474046a4:	00000000 	nop
474046a8:	00402021 	move	a0,v0
474046ac:	3c054741 	lui	a1,0x4741
474046b0:	3c064742 	lui	a2,0x4742
474046b4:	aca27024 	sw	v0,28708(a1)
474046b8:	00801021 	move	v0,a0
474046bc:	1000ffc6 	b	474045d8 <canvas_get_focus+0x7c>
474046c0:	acd08604 	sw	s0,-31228(a2)
474046c4:	8e278604 	lw	a3,-31228(s1)
474046c8:	14e0ffc1 	bnez	a3,474045d0 <canvas_get_focus+0x74>
474046cc:	3c0b4741 	lui	t3,0x4741
474046d0:	0dd0110d 	jal	47404434 <canvas_get_tp_top>
474046d4:	00000000 	nop
474046d8:	00402021 	move	a0,v0
474046dc:	3c034741 	lui	v1,0x4741
474046e0:	ac627024 	sw	v0,28708(v1)
474046e4:	00801021 	move	v0,a0
474046e8:	1000ffbb 	b	474045d8 <canvas_get_focus+0x7c>
474046ec:	ae308604 	sw	s0,-31228(s1)
474046f0:	0dd0110d 	jal	47404434 <canvas_get_tp_top>
474046f4:	00000000 	nop
474046f8:	00402021 	move	a0,v0
474046fc:	3c094741 	lui	t1,0x4741
47404700:	ad227024 	sw	v0,28708(t1)
47404704:	1000ffd1 	b	4740464c <canvas_get_focus+0xf0>
47404708:	ae008604 	sw	zero,-31228(s0)
4740470c:	3c104742 	lui	s0,0x4742
47404710:	8e188600 	lw	t8,-31232(s0)
47404714:	13000005 	beqz	t8,4740472c <canvas_get_focus+0x1d0>
47404718:	3c1f4741 	lui	ra,0x4741
4740471c:	8fe57028 	lw	a1,28712(ra)
47404720:	ae008600 	sw	zero,-31232(s0)
47404724:	1000ffbf 	b	47404624 <canvas_get_focus+0xc8>
47404728:	00a01021 	move	v0,a1
4740472c:	0dd01049 	jal	47404124 <canvas_get_top>
47404730:	00000000 	nop
47404734:	00402821 	move	a1,v0
47404738:	3c194741 	lui	t9,0x4741
4740473c:	af227028 	sw	v0,28712(t9)
47404740:	1000fff8 	b	47404724 <canvas_get_focus+0x1c8>
47404744:	ae008600 	sw	zero,-31232(s0)
47404748:	148bffb4 	bne	a0,t3,4740461c <canvas_get_focus+0xc0>
4740474c:	3c104741 	lui	s0,0x4741
47404750:	0dd01049 	jal	47404124 <canvas_get_top>
47404754:	00000000 	nop
47404758:	00402821 	move	a1,v0
4740475c:	3c044741 	lui	a0,0x4741
47404760:	240d0001 	li	t5,1
47404764:	3c0c4742 	lui	t4,0x4742
47404768:	ac827028 	sw	v0,28712(a0)
4740476c:	00a01021 	move	v0,a1
47404770:	1000ffac 	b	47404624 <canvas_get_focus+0xc8>
47404774:	ad8d8600 	sw	t5,-31232(t4)

47404778 <canvas_get_blending_focus>:
47404778:	27bdffe8 	addiu	sp,sp,-24
4740477c:	afbf0014 	sw	ra,20(sp)
47404780:	10800007 	beqz	a0,474047a0 <canvas_get_blending_focus+0x28>
47404784:	afb00010 	sw	s0,16(sp)
47404788:	8c830000 	lw	v1,0(a0)
4740478c:	2402000c 	li	v0,12
47404790:	10620025 	beq	v1,v0,47404828 <canvas_get_blending_focus+0xb0>
47404794:	2405000d 	li	a1,13
47404798:	50650008 	beql	v1,a1,474047bc <canvas_get_blending_focus+0x44>
4740479c:	8c860008 	lw	a2,8(a0)
474047a0:	3c084741 	lui	t0,0x4741
474047a4:	8d067028 	lw	a2,28712(t0)
474047a8:	8fbf0014 	lw	ra,20(sp)
474047ac:	8fb00010 	lw	s0,16(sp)
474047b0:	00c01021 	move	v0,a2
474047b4:	03e00008 	jr	ra
474047b8:	27bd0018 	addiu	sp,sp,24
474047bc:	3c030400 	lui	v1,0x400
474047c0:	8cc40004 	lw	a0,4(a2)
474047c4:	10830010 	beq	a0,v1,47404808 <canvas_get_blending_focus+0x90>
474047c8:	0064382b 	sltu	a3,v1,a0
474047cc:	14e00023 	bnez	a3,4740485c <canvas_get_blending_focus+0xe4>
474047d0:	3c021000 	lui	v0,0x1000
474047d4:	3c030100 	lui	v1,0x100
474047d8:	1083000b 	beq	a0,v1,47404808 <canvas_get_blending_focus+0x90>
474047dc:	3c080200 	lui	t0,0x200
474047e0:	1088000a 	beq	a0,t0,4740480c <canvas_get_blending_focus+0x94>
474047e4:	3c104742 	lui	s0,0x4742
474047e8:	3c104741 	lui	s0,0x4741
474047ec:	8e057028 	lw	a1,28712(s0)
474047f0:	00a03021 	move	a2,a1
474047f4:	8fbf0014 	lw	ra,20(sp)
474047f8:	8fb00010 	lw	s0,16(sp)
474047fc:	00c01021 	move	v0,a2
47404800:	03e00008 	jr	ra
47404804:	27bd0018 	addiu	sp,sp,24
47404808:	3c104742 	lui	s0,0x4742
4740480c:	8e198608 	lw	t9,-31224(s0)
47404810:	13200032 	beqz	t9,474048dc <canvas_get_blending_focus+0x164>
47404814:	3c024741 	lui	v0,0x4741
47404818:	8c457028 	lw	a1,28712(v0)
4740481c:	ae008608 	sw	zero,-31224(s0)
47404820:	1000fff4 	b	474047f4 <canvas_get_blending_focus+0x7c>
47404824:	00a03021 	move	a2,a1
47404828:	0dd010d2 	jal	47404348 <canvas_get_blending_top>
4740482c:	00000000 	nop
47404830:	00403021 	move	a2,v0
47404834:	3c054741 	lui	a1,0x4741
47404838:	8fbf0014 	lw	ra,20(sp)
4740483c:	8fb00010 	lw	s0,16(sp)
47404840:	24030001 	li	v1,1
47404844:	3c074742 	lui	a3,0x4742
47404848:	aca27024 	sw	v0,28708(a1)
4740484c:	27bd0018 	addiu	sp,sp,24
47404850:	00c01021 	move	v0,a2
47404854:	03e00008 	jr	ra
47404858:	ace3860c 	sw	v1,-31220(a3)
4740485c:	10820006 	beq	a0,v0,47404878 <canvas_get_blending_focus+0x100>
47404860:	0044482b 	sltu	t1,v0,a0
47404864:	15200011 	bnez	t1,474048ac <canvas_get_blending_focus+0x134>
47404868:	3c0b2000 	lui	t3,0x2000
4740486c:	3c0a0800 	lui	t2,0x800
47404870:	148affde 	bne	a0,t2,474047ec <canvas_get_blending_focus+0x74>
47404874:	3c104741 	lui	s0,0x4741
47404878:	3c104742 	lui	s0,0x4742
4740487c:	8e0e8608 	lw	t6,-31224(s0)
47404880:	55c0ffda 	bnezl	t6,474047ec <canvas_get_blending_focus+0x74>
47404884:	3c104741 	lui	s0,0x4741
47404888:	0dd010d2 	jal	47404348 <canvas_get_blending_top>
4740488c:	00000000 	nop
47404890:	00402821 	move	a1,v0
47404894:	24180001 	li	t8,1
47404898:	3c0f4741 	lui	t7,0x4741
4740489c:	00a03021 	move	a2,a1
474048a0:	ae188608 	sw	t8,-31224(s0)
474048a4:	1000ffd3 	b	474047f4 <canvas_get_blending_focus+0x7c>
474048a8:	ade27028 	sw	v0,28712(t7)
474048ac:	148bffcf 	bne	a0,t3,474047ec <canvas_get_blending_focus+0x74>
474048b0:	3c104741 	lui	s0,0x4741
474048b4:	0dd010d2 	jal	47404348 <canvas_get_blending_top>
474048b8:	00000000 	nop
474048bc:	00402821 	move	a1,v0
474048c0:	240d0001 	li	t5,1
474048c4:	3c0c4742 	lui	t4,0x4742
474048c8:	3c044741 	lui	a0,0x4741
474048cc:	00a03021 	move	a2,a1
474048d0:	ad8d8608 	sw	t5,-31224(t4)
474048d4:	1000ffc7 	b	474047f4 <canvas_get_blending_focus+0x7c>
474048d8:	ac827028 	sw	v0,28712(a0)
474048dc:	0dd010d2 	jal	47404348 <canvas_get_blending_top>
474048e0:	00000000 	nop
474048e4:	00402821 	move	a1,v0
474048e8:	3c1f4741 	lui	ra,0x4741
474048ec:	afe27028 	sw	v0,28712(ra)
474048f0:	1000ffcb 	b	47404820 <canvas_get_blending_focus+0xa8>
474048f4:	ae008608 	sw	zero,-31224(s0)

474048f8 <strndup>:
474048f8:	27bdffe0 	addiu	sp,sp,-32
474048fc:	afb00010 	sw	s0,16(sp)
47404900:	00808021 	move	s0,a0
47404904:	24a40001 	addiu	a0,a1,1
47404908:	afb20018 	sw	s2,24(sp)
4740490c:	afb10014 	sw	s1,20(sp)
47404910:	afbf001c 	sw	ra,28(sp)
47404914:	0dd046ca 	jal	47411b28 <malloc>
47404918:	00a09021 	move	s2,a1
4740491c:	00408821 	move	s1,v0
47404920:	02002821 	move	a1,s0
47404924:	00402021 	move	a0,v0
47404928:	10400005 	beqz	v0,47404940 <strndup+0x48>
4740492c:	02403021 	move	a2,s2
47404930:	0dd0453e 	jal	474114f8 <strncpy>
47404934:	00000000 	nop
47404938:	02321821 	addu	v1,s1,s2
4740493c:	a0600000 	sb	zero,0(v1)
47404940:	02201021 	move	v0,s1
47404944:	8fbf001c 	lw	ra,28(sp)
47404948:	8fb20018 	lw	s2,24(sp)
4740494c:	8fb10014 	lw	s1,20(sp)
47404950:	8fb00010 	lw	s0,16(sp)
47404954:	03e00008 	jr	ra
47404958:	27bd0020 	addiu	sp,sp,32

4740495c <desktop_parse_group>:
4740495c:	80850000 	lb	a1,0(a0)
47404960:	38a7005d 	xori	a3,a1,0x5d
47404964:	0007302b 	sltu	a2,zero,a3
47404968:	0005182b 	sltu	v1,zero,a1
4740496c:	00c31024 	and	v0,a2,v1
47404970:	10400005 	beqz	v0,47404988 <desktop_parse_group+0x2c>
47404974:	38ab000a 	xori	t3,a1,0xa
47404978:	1000fff8 	b	4740495c <desktop_parse_group>
4740497c:	24840001 	addiu	a0,a0,1
47404980:	80850000 	lb	a1,0(a0)
47404984:	38ab000a 	xori	t3,a1,0xa
47404988:	000b502b 	sltu	t2,zero,t3
4740498c:	0005482b 	sltu	t1,zero,a1
47404990:	012a4024 	and	t0,t1,t2
47404994:	5500fffa 	bnezl	t0,47404980 <desktop_parse_group+0x24>
47404998:	24840001 	addiu	a0,a0,1
4740499c:	38a3000a 	xori	v1,a1,0xa
474049a0:	10000004 	b	474049b4 <desktop_parse_group+0x58>
474049a4:	38a2000d 	xori	v0,a1,0xd
474049a8:	808e0000 	lb	t6,0(a0)
474049ac:	39c3000a 	xori	v1,t6,0xa
474049b0:	39c2000d 	xori	v0,t6,0xd
474049b4:	2c4c0001 	sltiu	t4,v0,1
474049b8:	2c6d0001 	sltiu	t5,v1,1
474049bc:	018d2825 	or	a1,t4,t5
474049c0:	54a0fff9 	bnezl	a1,474049a8 <desktop_parse_group+0x4c>
474049c4:	24840001 	addiu	a0,a0,1
474049c8:	03e00008 	jr	ra
474049cc:	00801021 	move	v0,a0

474049d0 <desktop_parse_comment>:
474049d0:	80850000 	lb	a1,0(a0)
474049d4:	38a7000a 	xori	a3,a1,0xa
474049d8:	0007182b 	sltu	v1,zero,a3
474049dc:	0005302b 	sltu	a2,zero,a1
474049e0:	00c31024 	and	v0,a2,v1
474049e4:	1040000a 	beqz	v0,47404a10 <desktop_parse_comment+0x40>
474049e8:	38a3000a 	xori	v1,a1,0xa
474049ec:	24840001 	addiu	a0,a0,1
474049f0:	80850000 	lb	a1,0(a0)
474049f4:	38a7000a 	xori	a3,a1,0xa
474049f8:	0007182b 	sltu	v1,zero,a3
474049fc:	0005302b 	sltu	a2,zero,a1
47404a00:	00c31024 	and	v0,a2,v1
47404a04:	5440fffa 	bnezl	v0,474049f0 <desktop_parse_comment+0x20>
47404a08:	24840001 	addiu	a0,a0,1
47404a0c:	38a3000a 	xori	v1,a1,0xa
47404a10:	10000004 	b	47404a24 <desktop_parse_comment+0x54>
47404a14:	38a2000d 	xori	v0,a1,0xd
47404a18:	808a0000 	lb	t2,0(a0)
47404a1c:	3943000a 	xori	v1,t2,0xa
47404a20:	3942000d 	xori	v0,t2,0xd
47404a24:	2c480001 	sltiu	t0,v0,1
47404a28:	2c690001 	sltiu	t1,v1,1
47404a2c:	01092825 	or	a1,t0,t1
47404a30:	54a0fff9 	bnezl	a1,47404a18 <desktop_parse_comment+0x48>
47404a34:	24840001 	addiu	a0,a0,1
47404a38:	03e00008 	jr	ra
47404a3c:	00801021 	move	v0,a0

47404a40 <desktop_parse_key>:
47404a40:	27bdffe0 	addiu	sp,sp,-32
47404a44:	afb10014 	sw	s1,20(sp)
47404a48:	afb00010 	sw	s0,16(sp)
47404a4c:	afbf0018 	sw	ra,24(sp)
47404a50:	80860000 	lb	a2,0(a0)
47404a54:	00a08821 	move	s1,a1
47404a58:	38c70020 	xori	a3,a2,0x20
47404a5c:	38c50009 	xori	a1,a2,0x9
47404a60:	00808021 	move	s0,a0
47404a64:	2ca20001 	sltiu	v0,a1,1
47404a68:	2ce40001 	sltiu	a0,a3,1
47404a6c:	00821825 	or	v1,a0,v0
47404a70:	1060000c 	beqz	v1,47404aa4 <desktop_parse_key+0x64>
47404a74:	38cc000a 	xori	t4,a2,0xa
47404a78:	10c0000a 	beqz	a2,47404aa4 <desktop_parse_key+0x64>
47404a7c:	38cc000a 	xori	t4,a2,0xa
47404a80:	26100001 	addiu	s0,s0,1
47404a84:	82060000 	lb	a2,0(s0)
47404a88:	38c70020 	xori	a3,a2,0x20
47404a8c:	38c50009 	xori	a1,a2,0x9
47404a90:	2ce40001 	sltiu	a0,a3,1
47404a94:	2ca20001 	sltiu	v0,a1,1
47404a98:	00821825 	or	v1,a0,v0
47404a9c:	1460fff6 	bnez	v1,47404a78 <desktop_parse_key+0x38>
47404aa0:	38cc000a 	xori	t4,a2,0xa
47404aa4:	38cb003d 	xori	t3,a2,0x3d
47404aa8:	000c482b 	sltu	t1,zero,t4
47404aac:	000b502b 	sltu	t2,zero,t3
47404ab0:	012a4024 	and	t0,t1,t2
47404ab4:	1100000e 	beqz	t0,47404af0 <desktop_parse_key+0xb0>
47404ab8:	02002021 	move	a0,s0
47404abc:	50c0000d 	beqzl	a2,47404af4 <desktop_parse_key+0xb4>
47404ac0:	8208ffff 	lb	t0,-1(s0)
47404ac4:	26100001 	addiu	s0,s0,1
47404ac8:	82050000 	lb	a1,0(s0)
47404acc:	38b8000a 	xori	t8,a1,0xa
47404ad0:	38af003d 	xori	t7,a1,0x3d
47404ad4:	0018682b 	sltu	t5,zero,t8
47404ad8:	000f702b 	sltu	t6,zero,t7
47404adc:	01ae3024 	and	a2,t5,t6
47404ae0:	50c00004 	beqzl	a2,47404af4 <desktop_parse_key+0xb4>
47404ae4:	8208ffff 	lb	t0,-1(s0)
47404ae8:	54a0fff7 	bnezl	a1,47404ac8 <desktop_parse_key+0x88>
47404aec:	26100001 	addiu	s0,s0,1
47404af0:	8208ffff 	lb	t0,-1(s0)
47404af4:	39070009 	xori	a3,t0,0x9
47404af8:	39020020 	xori	v0,t0,0x20
47404afc:	2c5f0001 	sltiu	ra,v0,1
47404b00:	2ce30001 	sltiu	v1,a3,1
47404b04:	03e3c825 	or	t9,ra,v1
47404b08:	1320000f 	beqz	t9,47404b48 <desktop_parse_key+0x108>
47404b0c:	2605ffff 	addiu	a1,s0,-1
47404b10:	0085482b 	sltu	t1,a0,a1
47404b14:	5120000d 	beqzl	t1,47404b4c <desktop_parse_key+0x10c>
47404b18:	00a42823 	subu	a1,a1,a0
47404b1c:	24a5ffff 	addiu	a1,a1,-1
47404b20:	80af0000 	lb	t7,0(a1)
47404b24:	39ed0009 	xori	t5,t7,0x9
47404b28:	39ee0020 	xori	t6,t7,0x20
47404b2c:	2dcb0001 	sltiu	t3,t6,1
47404b30:	2dac0001 	sltiu	t4,t5,1
47404b34:	016c5025 	or	t2,t3,t4
47404b38:	11400003 	beqz	t2,47404b48 <desktop_parse_key+0x108>
47404b3c:	0085302b 	sltu	a2,a0,a1
47404b40:	54c0fff7 	bnezl	a2,47404b20 <desktop_parse_key+0xe0>
47404b44:	24a5ffff 	addiu	a1,a1,-1
47404b48:	00a42823 	subu	a1,a1,a0
47404b4c:	0dd0123e 	jal	474048f8 <strndup>
47404b50:	24a50001 	addiu	a1,a1,1
47404b54:	ae220000 	sw	v0,0(s1)
47404b58:	82040000 	lb	a0,0(s0)
47404b5c:	10800044 	beqz	a0,47404c70 <desktop_parse_key+0x230>
47404b60:	3c044741 	lui	a0,0x4741
47404b64:	26100001 	addiu	s0,s0,1
47404b68:	82050000 	lb	a1,0(s0)
47404b6c:	38a30020 	xori	v1,a1,0x20
47404b70:	38bf0009 	xori	ra,a1,0x9
47404b74:	2c780001 	sltiu	t8,v1,1
47404b78:	2ff90001 	sltiu	t9,ra,1
47404b7c:	03193025 	or	a2,t8,t9
47404b80:	10c00004 	beqz	a2,47404b94 <desktop_parse_key+0x154>
47404b84:	38aa000d 	xori	t2,a1,0xd
47404b88:	54a0fff7 	bnezl	a1,47404b68 <desktop_parse_key+0x128>
47404b8c:	26100001 	addiu	s0,s0,1
47404b90:	38aa000d 	xori	t2,a1,0xd
47404b94:	38a9000a 	xori	t1,a1,0xa
47404b98:	000a402b 	sltu	t0,zero,t2
47404b9c:	0009102b 	sltu	v0,zero,t1
47404ba0:	01023824 	and	a3,t0,v0
47404ba4:	10e00012 	beqz	a3,47404bf0 <desktop_parse_key+0x1b0>
47404ba8:	02002021 	move	a0,s0
47404bac:	10a00010 	beqz	a1,47404bf0 <desktop_parse_key+0x1b0>
47404bb0:	240b0023 	li	t3,35
47404bb4:	10ab000e 	beq	a1,t3,47404bf0 <desktop_parse_key+0x1b0>
47404bb8:	24060023 	li	a2,35
47404bbc:	26100001 	addiu	s0,s0,1
47404bc0:	82050000 	lb	a1,0(s0)
47404bc4:	38b8000d 	xori	t8,a1,0xd
47404bc8:	38af000a 	xori	t7,a1,0xa
47404bcc:	0018682b 	sltu	t5,zero,t8
47404bd0:	000f702b 	sltu	t6,zero,t7
47404bd4:	01ae6024 	and	t4,t5,t6
47404bd8:	51800006 	beqzl	t4,47404bf4 <desktop_parse_key+0x1b4>
47404bdc:	8208ffff 	lb	t0,-1(s0)
47404be0:	50a00004 	beqzl	a1,47404bf4 <desktop_parse_key+0x1b4>
47404be4:	8208ffff 	lb	t0,-1(s0)
47404be8:	54a6fff5 	bnel	a1,a2,47404bc0 <desktop_parse_key+0x180>
47404bec:	26100001 	addiu	s0,s0,1
47404bf0:	8208ffff 	lb	t0,-1(s0)
47404bf4:	39030009 	xori	v1,t0,0x9
47404bf8:	39070020 	xori	a3,t0,0x20
47404bfc:	2cf90001 	sltiu	t9,a3,1
47404c00:	2c7f0001 	sltiu	ra,v1,1
47404c04:	033f3025 	or	a2,t9,ra
47404c08:	10c0000f 	beqz	a2,47404c48 <desktop_parse_key+0x208>
47404c0c:	2605ffff 	addiu	a1,s0,-1
47404c10:	0085102b 	sltu	v0,a0,a1
47404c14:	5040000d 	beqzl	v0,47404c4c <desktop_parse_key+0x20c>
47404c18:	00a42823 	subu	a1,a1,a0
47404c1c:	24a5ffff 	addiu	a1,a1,-1
47404c20:	80ae0000 	lb	t6,0(a1)
47404c24:	39cc0009 	xori	t4,t6,0x9
47404c28:	39cd0020 	xori	t5,t6,0x20
47404c2c:	2daa0001 	sltiu	t2,t5,1
47404c30:	2d8b0001 	sltiu	t3,t4,1
47404c34:	014b4825 	or	t1,t2,t3
47404c38:	11200003 	beqz	t1,47404c48 <desktop_parse_key+0x208>
47404c3c:	0085302b 	sltu	a2,a0,a1
47404c40:	54c0fff7 	bnezl	a2,47404c20 <desktop_parse_key+0x1e0>
47404c44:	24a5ffff 	addiu	a1,a1,-1
47404c48:	00a42823 	subu	a1,a1,a0
47404c4c:	0dd0123e 	jal	474048f8 <strndup>
47404c50:	24a50001 	addiu	a1,a1,1
47404c54:	ae220004 	sw	v0,4(s1)
47404c58:	8fbf0018 	lw	ra,24(sp)
47404c5c:	02001021 	move	v0,s0
47404c60:	8fb10014 	lw	s1,20(sp)
47404c64:	8fb00010 	lw	s0,16(sp)
47404c68:	03e00008 	jr	ra
47404c6c:	27bd0020 	addiu	sp,sp,32
47404c70:	24842074 	addiu	a0,a0,8308
47404c74:	0dd0123e 	jal	474048f8 <strndup>
47404c78:	00002821 	move	a1,zero
47404c7c:	ae220004 	sw	v0,4(s1)
47404c80:	8fbf0018 	lw	ra,24(sp)
47404c84:	02001021 	move	v0,s0
47404c88:	8fb10014 	lw	s1,20(sp)
47404c8c:	8fb00010 	lw	s0,16(sp)
47404c90:	03e00008 	jr	ra
47404c94:	27bd0020 	addiu	sp,sp,32

47404c98 <desktop_parse_buffer>:
47404c98:	27bdffc8 	addiu	sp,sp,-56
47404c9c:	afb30024 	sw	s3,36(sp)
47404ca0:	afb20020 	sw	s2,32(sp)
47404ca4:	afbf0034 	sw	ra,52(sp)
47404ca8:	afb60030 	sw	s6,48(sp)
47404cac:	afb5002c 	sw	s5,44(sp)
47404cb0:	afb40028 	sw	s4,40(sp)
47404cb4:	afb1001c 	sw	s1,28(sp)
47404cb8:	afb00018 	sw	s0,24(sp)
47404cbc:	00009021 	move	s2,zero
47404cc0:	00009821 	move	s3,zero
47404cc4:	1080003f 	beqz	a0,47404dc4 <desktop_parse_buffer+0x12c>
47404cc8:	00001021 	move	v0,zero
47404ccc:	80820000 	lb	v0,0(a0)
47404cd0:	1040003b 	beqz	v0,47404dc0 <desktop_parse_buffer+0x128>
47404cd4:	00808821 	move	s1,a0
47404cd8:	00402821 	move	a1,v0
47404cdc:	3c024741 	lui	v0,0x4741
47404ce0:	24562078 	addiu	s6,v0,8312
47404ce4:	3c144741 	lui	s4,0x4741
47404ce8:	3c154741 	lui	s5,0x4741
47404cec:	38a4000a 	xori	a0,a1,0xa
47404cf0:	38a8000d 	xori	t0,a1,0xd
47404cf4:	2d030001 	sltiu	v1,t0,1
47404cf8:	2c870001 	sltiu	a3,a0,1
47404cfc:	00e33025 	or	a2,a3,v1
47404d00:	10c00018 	beqz	a2,47404d64 <desktop_parse_buffer+0xcc>
47404d04:	241f005b 	li	ra,91
47404d08:	0005482b 	sltu	t1,zero,a1
47404d0c:	0004282b 	sltu	a1,zero,a0
47404d10:	01252024 	and	a0,t1,a1
47404d14:	50800009 	beqzl	a0,47404d3c <desktop_parse_buffer+0xa4>
47404d18:	82240000 	lb	a0,0(s1)
47404d1c:	26310001 	addiu	s1,s1,1
47404d20:	82240000 	lb	a0,0(s1)
47404d24:	388d000a 	xori	t5,a0,0xa
47404d28:	000d602b 	sltu	t4,zero,t5
47404d2c:	0004582b 	sltu	t3,zero,a0
47404d30:	016c5024 	and	t2,t3,t4
47404d34:	5540fffa 	bnezl	t2,47404d20 <desktop_parse_buffer+0x88>
47404d38:	26310001 	addiu	s1,s1,1
47404d3c:	3899000d 	xori	t9,a0,0xd
47404d40:	3898000a 	xori	t8,a0,0xa
47404d44:	2f2f0001 	sltiu	t7,t9,1
47404d48:	2f100001 	sltiu	s0,t8,1
47404d4c:	01f07025 	or	t6,t7,s0
47404d50:	11c00019 	beqz	t6,47404db8 <desktop_parse_buffer+0x120>
47404d54:	00000000 	nop
47404d58:	26310001 	addiu	s1,s1,1
47404d5c:	1000fff7 	b	47404d3c <desktop_parse_buffer+0xa4>
47404d60:	82240000 	lb	a0,0(s1)
47404d64:	10bf0026 	beq	a1,ra,47404e00 <desktop_parse_buffer+0x168>
47404d68:	00000000 	nop
47404d6c:	24020023 	li	v0,35
47404d70:	10a2001e 	beq	a1,v0,47404dec <desktop_parse_buffer+0x154>
47404d74:	00000000 	nop
47404d78:	0dd046ca 	jal	47411b28 <malloc>
47404d7c:	2404000c 	li	a0,12
47404d80:	10400023 	beqz	v0,47404e10 <desktop_parse_buffer+0x178>
47404d84:	00408021 	move	s0,v0
47404d88:	00402021 	move	a0,v0
47404d8c:	00002821 	move	a1,zero
47404d90:	0dd045f0 	jal	474117c0 <memset>
47404d94:	2406000c 	li	a2,12
47404d98:	02202021 	move	a0,s1
47404d9c:	0dd01290 	jal	47404a40 <desktop_parse_key>
47404da0:	02002821 	move	a1,s0
47404da4:	12400028 	beqz	s2,47404e48 <desktop_parse_buffer+0x1b0>
47404da8:	00408821 	move	s1,v0
47404dac:	ae700008 	sw	s0,8(s3)
47404db0:	82240000 	lb	a0,0(s1)
47404db4:	02009821 	move	s3,s0
47404db8:	1480ffcc 	bnez	a0,47404cec <desktop_parse_buffer+0x54>
47404dbc:	00802821 	move	a1,a0
47404dc0:	02401021 	move	v0,s2
47404dc4:	8fbf0034 	lw	ra,52(sp)
47404dc8:	8fb60030 	lw	s6,48(sp)
47404dcc:	8fb5002c 	lw	s5,44(sp)
47404dd0:	8fb40028 	lw	s4,40(sp)
47404dd4:	8fb30024 	lw	s3,36(sp)
47404dd8:	8fb20020 	lw	s2,32(sp)
47404ddc:	8fb1001c 	lw	s1,28(sp)
47404de0:	8fb00018 	lw	s0,24(sp)
47404de4:	03e00008 	jr	ra
47404de8:	27bd0038 	addiu	sp,sp,56
47404dec:	0dd01274 	jal	474049d0 <desktop_parse_comment>
47404df0:	02202021 	move	a0,s1
47404df4:	00408821 	move	s1,v0
47404df8:	1000ffef 	b	47404db8 <desktop_parse_buffer+0x120>
47404dfc:	82240000 	lb	a0,0(s1)
47404e00:	0dd01257 	jal	4740495c <desktop_parse_group>
47404e04:	02202021 	move	a0,s1
47404e08:	1000fffb 	b	47404df8 <desktop_parse_buffer+0x160>
47404e0c:	00408821 	move	s1,v0
47404e10:	0dd04202 	jal	47410808 <__errno>
47404e14:	00000000 	nop
47404e18:	0dd041ff 	jal	474107fc <getpid>
47404e1c:	00408021 	move	s0,v0
47404e20:	8e050000 	lw	a1,0(s0)
47404e24:	2684398c 	addiu	a0,s4,14732
47404e28:	240300b2 	li	v1,178
47404e2c:	00403021 	move	a2,v0
47404e30:	26a739c0 	addiu	a3,s5,14784
47404e34:	afa30010 	sw	v1,16(sp)
47404e38:	0dd046c7 	jal	47411b1c <printf>
47404e3c:	afb60014 	sw	s6,20(sp)
47404e40:	1000ffdd 	b	47404db8 <desktop_parse_buffer+0x120>
47404e44:	82240000 	lb	a0,0(s1)
47404e48:	1000ffd9 	b	47404db0 <desktop_parse_buffer+0x118>
47404e4c:	02009021 	move	s2,s0

47404e50 <desktop_parser_create>:
47404e50:	27bdffc8 	addiu	sp,sp,-56
47404e54:	afb10024 	sw	s1,36(sp)
47404e58:	afbf0030 	sw	ra,48(sp)
47404e5c:	afb3002c 	sw	s3,44(sp)
47404e60:	afb20028 	sw	s2,40(sp)
47404e64:	afb00020 	sw	s0,32(sp)
47404e68:	00808821 	move	s1,a0
47404e6c:	1080002f 	beqz	a0,47404f2c <desktop_parser_create+0xdc>
47404e70:	00001021 	move	v0,zero
47404e74:	3c054741 	lui	a1,0x4741
47404e78:	0dd04232 	jal	474108c8 <fopen>
47404e7c:	24a539d4 	addiu	a1,a1,14804
47404e80:	1040006a 	beqz	v0,4740502c <desktop_parser_create+0x1dc>
47404e84:	00409021 	move	s2,v0
47404e88:	0dd046ca 	jal	47411b28 <malloc>
47404e8c:	24040008 	li	a0,8
47404e90:	10400079 	beqz	v0,47405078 <desktop_parser_create+0x228>
47404e94:	00409821 	move	s3,v0
47404e98:	0dd0451e 	jal	47411478 <strlen>
47404e9c:	02202021 	move	a0,s1
47404ea0:	00402821 	move	a1,v0
47404ea4:	0dd0123e 	jal	474048f8 <strndup>
47404ea8:	02202021 	move	a0,s1
47404eac:	ae620000 	sw	v0,0(s3)
47404eb0:	00002821 	move	a1,zero
47404eb4:	24060002 	li	a2,2
47404eb8:	0dd0423e 	jal	474108f8 <fseek>
47404ebc:	02402021 	move	a0,s2
47404ec0:	0dd04241 	jal	47410904 <ftell>
47404ec4:	02402021 	move	a0,s2
47404ec8:	00408021 	move	s0,v0
47404ecc:	02402021 	move	a0,s2
47404ed0:	00002821 	move	a1,zero
47404ed4:	0dd0423e 	jal	474108f8 <fseek>
47404ed8:	00003021 	move	a2,zero
47404edc:	0dd046ca 	jal	47411b28 <malloc>
47404ee0:	26040001 	addiu	a0,s0,1
47404ee4:	1040003f 	beqz	v0,47404fe4 <desktop_parser_create+0x194>
47404ee8:	00408821 	move	s1,v0
47404eec:	00402021 	move	a0,v0
47404ef0:	02002821 	move	a1,s0
47404ef4:	24060001 	li	a2,1
47404ef8:	0dd04238 	jal	474108e0 <fread>
47404efc:	02403821 	move	a3,s2
47404f00:	0230f821 	addu	ra,s1,s0
47404f04:	a3e00000 	sb	zero,0(ra)
47404f08:	0dd01326 	jal	47404c98 <desktop_parse_buffer>
47404f0c:	02202021 	move	a0,s1
47404f10:	1040000d 	beqz	v0,47404f48 <desktop_parser_create+0xf8>
47404f14:	ae620004 	sw	v0,4(s3)
47404f18:	0dd046cd 	jal	47411b34 <free>
47404f1c:	02202021 	move	a0,s1
47404f20:	0dd04235 	jal	474108d4 <fclose>
47404f24:	02402021 	move	a0,s2
47404f28:	02601021 	move	v0,s3
47404f2c:	8fbf0030 	lw	ra,48(sp)
47404f30:	8fb3002c 	lw	s3,44(sp)
47404f34:	8fb20028 	lw	s2,40(sp)
47404f38:	8fb10024 	lw	s1,36(sp)
47404f3c:	8fb00020 	lw	s0,32(sp)
47404f40:	03e00008 	jr	ra
47404f44:	27bd0038 	addiu	sp,sp,56
47404f48:	0dd04202 	jal	47410808 <__errno>
47404f4c:	00000000 	nop
47404f50:	0dd041ff 	jal	474107fc <getpid>
47404f54:	00408021 	move	s0,v0
47404f58:	8e050000 	lw	a1,0(s0)
47404f5c:	3c034741 	lui	v1,0x4741
47404f60:	3c044741 	lui	a0,0x4741
47404f64:	3c074741 	lui	a3,0x4741
47404f68:	00403021 	move	a2,v0
47404f6c:	240800fb 	li	t0,251
47404f70:	24622090 	addiu	v0,v1,8336
47404f74:	248439d8 	addiu	a0,a0,14808
47404f78:	24e739c0 	addiu	a3,a3,14784
47404f7c:	afa80010 	sw	t0,16(sp)
47404f80:	0dd046c7 	jal	47411b1c <printf>
47404f84:	afa20014 	sw	v0,20(sp)
47404f88:	0dd046cd 	jal	47411b34 <free>
47404f8c:	02202021 	move	a0,s1
47404f90:	8e640000 	lw	a0,0(s3)
47404f94:	1480000d 	bnez	a0,47404fcc <desktop_parser_create+0x17c>
47404f98:	00000000 	nop
47404f9c:	0dd046cd 	jal	47411b34 <free>
47404fa0:	02602021 	move	a0,s3
47404fa4:	0dd04235 	jal	474108d4 <fclose>
47404fa8:	02402021 	move	a0,s2
47404fac:	00001021 	move	v0,zero
47404fb0:	8fbf0030 	lw	ra,48(sp)
47404fb4:	8fb3002c 	lw	s3,44(sp)
47404fb8:	8fb20028 	lw	s2,40(sp)
47404fbc:	8fb10024 	lw	s1,36(sp)
47404fc0:	8fb00020 	lw	s0,32(sp)
47404fc4:	03e00008 	jr	ra
47404fc8:	27bd0038 	addiu	sp,sp,56
47404fcc:	0dd046cd 	jal	47411b34 <free>
47404fd0:	00000000 	nop
47404fd4:	0dd046cd 	jal	47411b34 <free>
47404fd8:	02602021 	move	a0,s3
47404fdc:	1000fff1 	b	47404fa4 <desktop_parser_create+0x154>
47404fe0:	00000000 	nop
47404fe4:	0dd04202 	jal	47410808 <__errno>
47404fe8:	00000000 	nop
47404fec:	0dd041ff 	jal	474107fc <getpid>
47404ff0:	00408021 	move	s0,v0
47404ff4:	8e050000 	lw	a1,0(s0)
47404ff8:	3c194741 	lui	t9,0x4741
47404ffc:	3c184741 	lui	t8,0x4741
47405000:	3c0e4741 	lui	t6,0x4741
47405004:	240f00f0 	li	t7,240
47405008:	25cd2090 	addiu	t5,t6,8336
4740500c:	27243a14 	addiu	a0,t9,14868
47405010:	00403021 	move	a2,v0
47405014:	270739c0 	addiu	a3,t8,14784
47405018:	afaf0010 	sw	t7,16(sp)
4740501c:	0dd046c7 	jal	47411b1c <printf>
47405020:	afad0014 	sw	t5,20(sp)
47405024:	1000ffdb 	b	47404f94 <desktop_parser_create+0x144>
47405028:	8e640000 	lw	a0,0(s3)
4740502c:	0dd04202 	jal	47410808 <__errno>
47405030:	00000000 	nop
47405034:	0dd041ff 	jal	474107fc <getpid>
47405038:	00408021 	move	s0,v0
4740503c:	8e050000 	lw	a1,0(s0)
47405040:	3c034741 	lui	v1,0x4741
47405044:	3c044741 	lui	a0,0x4741
47405048:	3c074741 	lui	a3,0x4741
4740504c:	00403021 	move	a2,v0
47405050:	240800dd 	li	t0,221
47405054:	24622090 	addiu	v0,v1,8336
47405058:	24843a48 	addiu	a0,a0,14920
4740505c:	24e739c0 	addiu	a3,a3,14784
47405060:	afa80010 	sw	t0,16(sp)
47405064:	afa20014 	sw	v0,20(sp)
47405068:	0dd046c7 	jal	47411b1c <printf>
4740506c:	afb10018 	sw	s1,24(sp)
47405070:	1000ffcf 	b	47404fb0 <desktop_parser_create+0x160>
47405074:	00001021 	move	v0,zero
47405078:	0dd04202 	jal	47410808 <__errno>
4740507c:	00000000 	nop
47405080:	0dd041ff 	jal	474107fc <getpid>
47405084:	00408821 	move	s1,v0
47405088:	8e250000 	lw	a1,0(s1)
4740508c:	3c0c4741 	lui	t4,0x4741
47405090:	3c0a4741 	lui	t2,0x4741
47405094:	3c064741 	lui	a2,0x4741
47405098:	24c43a14 	addiu	a0,a2,14868
4740509c:	240b00e4 	li	t3,228
474050a0:	25492090 	addiu	t1,t2,8336
474050a4:	00403021 	move	a2,v0
474050a8:	258739c0 	addiu	a3,t4,14784
474050ac:	afab0010 	sw	t3,16(sp)
474050b0:	0dd046c7 	jal	47411b1c <printf>
474050b4:	afa90014 	sw	t1,20(sp)
474050b8:	0dd04235 	jal	474108d4 <fclose>
474050bc:	02402021 	move	a0,s2
474050c0:	1000ffbb 	b	47404fb0 <desktop_parser_create+0x160>
474050c4:	00001021 	move	v0,zero

474050c8 <desktop_parser_get_key>:
474050c8:	27bdffd0 	addiu	sp,sp,-48
474050cc:	3c024741 	lui	v0,0x4741
474050d0:	afb30024 	sw	s3,36(sp)
474050d4:	afb20020 	sw	s2,32(sp)
474050d8:	afb1001c 	sw	s1,28(sp)
474050dc:	afbf0028 	sw	ra,40(sp)
474050e0:	afb00018 	sw	s0,24(sp)
474050e4:	00808821 	move	s1,a0
474050e8:	00a09821 	move	s3,a1
474050ec:	10800037 	beqz	a0,474051cc <desktop_parser_get_key+0x104>
474050f0:	24523a80 	addiu	s2,v0,14976
474050f4:	0dd0451e 	jal	47411478 <strlen>
474050f8:	8c840000 	lw	a0,0(a0)
474050fc:	02402021 	move	a0,s2
47405100:	0dd0451e 	jal	47411478 <strlen>
47405104:	00408021 	move	s0,v0
47405108:	8e230000 	lw	v1,0(s1)
4740510c:	02022823 	subu	a1,s0,v0
47405110:	00652021 	addu	a0,v1,a1
47405114:	0dd044ef 	jal	474113bc <strcmp>
47405118:	02402821 	move	a1,s2
4740511c:	14400012 	bnez	v0,47405168 <desktop_parser_get_key+0xa0>
47405120:	00000000 	nop
47405124:	10000006 	b	47405140 <desktop_parser_get_key+0x78>
47405128:	8e300004 	lw	s0,4(s1)
4740512c:	0dd044ef 	jal	474113bc <strcmp>
47405130:	02602821 	move	a1,s3
47405134:	5040001e 	beqzl	v0,474051b0 <desktop_parser_get_key+0xe8>
47405138:	8e020004 	lw	v0,4(s0)
4740513c:	8e100008 	lw	s0,8(s0)
47405140:	5600fffa 	bnezl	s0,4740512c <desktop_parser_get_key+0x64>
47405144:	8e040000 	lw	a0,0(s0)
47405148:	8fbf0028 	lw	ra,40(sp)
4740514c:	8fb30024 	lw	s3,36(sp)
47405150:	8fb20020 	lw	s2,32(sp)
47405154:	8fb1001c 	lw	s1,28(sp)
47405158:	8fb00018 	lw	s0,24(sp)
4740515c:	00001021 	move	v0,zero
47405160:	03e00008 	jr	ra
47405164:	27bd0030 	addiu	sp,sp,48
47405168:	0dd04202 	jal	47410808 <__errno>
4740516c:	00000000 	nop
47405170:	0dd041ff 	jal	474107fc <getpid>
47405174:	00408821 	move	s1,v0
47405178:	3c064741 	lui	a2,0x4741
4740517c:	3c084741 	lui	t0,0x4741
47405180:	8e250000 	lw	a1,0(s1)
47405184:	24c43a8c 	addiu	a0,a2,14988
47405188:	250739c0 	addiu	a3,t0,14784
4740518c:	00403021 	move	a2,v0
47405190:	24030129 	li	v1,297
47405194:	3c0a4741 	lui	t2,0x4741
47405198:	254920a8 	addiu	t1,t2,8360
4740519c:	afa30010 	sw	v1,16(sp)
474051a0:	0dd046c7 	jal	47411b1c <printf>
474051a4:	afa90014 	sw	t1,20(sp)
474051a8:	1000ffe8 	b	4740514c <desktop_parser_get_key+0x84>
474051ac:	8fbf0028 	lw	ra,40(sp)
474051b0:	8fbf0028 	lw	ra,40(sp)
474051b4:	8fb30024 	lw	s3,36(sp)
474051b8:	8fb20020 	lw	s2,32(sp)
474051bc:	8fb1001c 	lw	s1,28(sp)
474051c0:	8fb00018 	lw	s0,24(sp)
474051c4:	03e00008 	jr	ra
474051c8:	27bd0030 	addiu	sp,sp,48
474051cc:	0dd04202 	jal	47410808 <__errno>
474051d0:	00000000 	nop
474051d4:	0dd041ff 	jal	474107fc <getpid>
474051d8:	00408021 	move	s0,v0
474051dc:	3c044741 	lui	a0,0x4741
474051e0:	3c074741 	lui	a3,0x4741
474051e4:	8e050000 	lw	a1,0(s0)
474051e8:	24843ac8 	addiu	a0,a0,15048
474051ec:	00403021 	move	a2,v0
474051f0:	24e739c0 	addiu	a3,a3,14784
474051f4:	1000ffe7 	b	47405194 <desktop_parser_get_key+0xcc>
474051f8:	24030121 	li	v1,289

474051fc <desktop_parser_delete>:
474051fc:	27bdffd8 	addiu	sp,sp,-40
47405200:	afb20020 	sw	s2,32(sp)
47405204:	afb1001c 	sw	s1,28(sp)
47405208:	afbf0024 	sw	ra,36(sp)
4740520c:	afb00018 	sw	s0,24(sp)
47405210:	00808821 	move	s1,a0
47405214:	10800034 	beqz	a0,474052e8 <desktop_parser_delete+0xec>
47405218:	00009021 	move	s2,zero
4740521c:	8c830004 	lw	v1,4(a0)
47405220:	5460000c 	bnezl	v1,47405254 <desktop_parser_delete+0x58>
47405224:	8c650000 	lw	a1,0(v1)
47405228:	1000001f 	b	474052a8 <desktop_parser_delete+0xac>
4740522c:	8e240000 	lw	a0,0(s1)
47405230:	8c660004 	lw	a2,4(v1)
47405234:	14c00011 	bnez	a2,4740527c <desktop_parser_delete+0x80>
47405238:	00c02021 	move	a0,a2
4740523c:	14600015 	bnez	v1,47405294 <desktop_parser_delete+0x98>
47405240:	00602021 	move	a0,v1
47405244:	12000017 	beqz	s0,474052a4 <desktop_parser_delete+0xa8>
47405248:	ae300004 	sw	s0,4(s1)
4740524c:	02001821 	move	v1,s0
47405250:	8c650000 	lw	a1,0(v1)
47405254:	8c700008 	lw	s0,8(v1)
47405258:	10a0fff5 	beqz	a1,47405230 <desktop_parser_delete+0x34>
4740525c:	00a02021 	move	a0,a1
47405260:	0dd046cd 	jal	47411b34 <free>
47405264:	00000000 	nop
47405268:	8e230004 	lw	v1,4(s1)
4740526c:	8c660004 	lw	a2,4(v1)
47405270:	ac600000 	sw	zero,0(v1)
47405274:	10c0fff1 	beqz	a2,4740523c <desktop_parser_delete+0x40>
47405278:	00c02021 	move	a0,a2
4740527c:	0dd046cd 	jal	47411b34 <free>
47405280:	00000000 	nop
47405284:	8e230004 	lw	v1,4(s1)
47405288:	ac600004 	sw	zero,4(v1)
4740528c:	1060ffed 	beqz	v1,47405244 <desktop_parser_delete+0x48>
47405290:	00602021 	move	a0,v1
47405294:	0dd046cd 	jal	47411b34 <free>
47405298:	00000000 	nop
4740529c:	1600ffeb 	bnez	s0,4740524c <desktop_parser_delete+0x50>
474052a0:	ae300004 	sw	s0,4(s1)
474052a4:	8e240000 	lw	a0,0(s1)
474052a8:	1480000b 	bnez	a0,474052d8 <desktop_parser_delete+0xdc>
474052ac:	02208021 	move	s0,s1
474052b0:	0dd046cd 	jal	47411b34 <free>
474052b4:	02002021 	move	a0,s0
474052b8:	24120001 	li	s2,1
474052bc:	02401021 	move	v0,s2
474052c0:	8fbf0024 	lw	ra,36(sp)
474052c4:	8fb20020 	lw	s2,32(sp)
474052c8:	8fb1001c 	lw	s1,28(sp)
474052cc:	8fb00018 	lw	s0,24(sp)
474052d0:	03e00008 	jr	ra
474052d4:	27bd0028 	addiu	sp,sp,40
474052d8:	0dd046cd 	jal	47411b34 <free>
474052dc:	00000000 	nop
474052e0:	1000fff3 	b	474052b0 <desktop_parser_delete+0xb4>
474052e4:	ae200000 	sw	zero,0(s1)
474052e8:	0dd04202 	jal	47410808 <__errno>
474052ec:	00000000 	nop
474052f0:	0dd041ff 	jal	474107fc <getpid>
474052f4:	00408021 	move	s0,v0
474052f8:	8e050000 	lw	a1,0(s0)
474052fc:	3c034741 	lui	v1,0x4741
47405300:	3c044741 	lui	a0,0x4741
47405304:	3c074741 	lui	a3,0x4741
47405308:	00403021 	move	a2,v0
4740530c:	24080147 	li	t0,327
47405310:	246220c0 	addiu	v0,v1,8384
47405314:	24843b04 	addiu	a0,a0,15108
47405318:	24e739c0 	addiu	a3,a3,14784
4740531c:	afa80010 	sw	t0,16(sp)
47405320:	0dd046c7 	jal	47411b1c <printf>
47405324:	afa20014 	sw	v0,20(sp)
47405328:	1000ffe5 	b	474052c0 <desktop_parser_delete+0xc4>
4740532c:	02401021 	move	v0,s2

47405330 <applib_register_app>:
47405330:	27bdf528 	addiu	sp,sp,-2776
47405334:	afb30acc 	sw	s3,2764(sp)
47405338:	27b30020 	addiu	s3,sp,32
4740533c:	afb10ac4 	sw	s1,2756(sp)
47405340:	00002821 	move	a1,zero
47405344:	00808821 	move	s1,a0
47405348:	24060a8c 	li	a2,2700
4740534c:	02602021 	move	a0,s3
47405350:	afbf0ad4 	sw	ra,2772(sp)
47405354:	afb40ad0 	sw	s4,2768(sp)
47405358:	afb20ac8 	sw	s2,2760(sp)
4740535c:	0dd045f0 	jal	474117c0 <memset>
47405360:	afb00ac0 	sw	s0,2752(sp)
47405364:	12200045 	beqz	s1,4740547c <applib_register_app+0x14c>
47405368:	00001821 	move	v1,zero
4740536c:	0dd001b3 	jal	474006cc <app_running_list_init>
47405370:	24120001 	li	s2,1
47405374:	0dd00159 	jal	47400564 <is_app_exist>
47405378:	02202021 	move	a0,s1
4740537c:	1052003f 	beq	v0,s2,4740547c <applib_register_app+0x14c>
47405380:	00001821 	move	v1,zero
47405384:	27b00024 	addiu	s0,sp,36
47405388:	02202821 	move	a1,s1
4740538c:	02002021 	move	a0,s0
47405390:	2411ffff 	li	s1,-1
47405394:	24060020 	li	a2,32
47405398:	afb10020 	sw	s1,32(sp)
4740539c:	0dd0453e 	jal	474114f8 <strncpy>
474053a0:	27b40044 	addiu	s4,sp,68
474053a4:	3c054741 	lui	a1,0x4741
474053a8:	02003021 	move	a2,s0
474053ac:	24a53b48 	addiu	a1,a1,15176
474053b0:	0dd04252 	jal	47410948 <sprintf>
474053b4:	02802021 	move	a0,s4
474053b8:	27a400a4 	addiu	a0,sp,164
474053bc:	2405ffff 	li	a1,-1
474053c0:	24060080 	li	a2,128
474053c4:	afb10084 	sw	s1,132(sp)
474053c8:	afb20124 	sw	s2,292(sp)
474053cc:	afa0008c 	sw	zero,140(sp)
474053d0:	afa00094 	sw	zero,148(sp)
474053d4:	afa00090 	sw	zero,144(sp)
474053d8:	afa00098 	sw	zero,152(sp)
474053dc:	afa0009c 	sw	zero,156(sp)
474053e0:	0dd045f0 	jal	474117c0 <memset>
474053e4:	afa000a0 	sw	zero,160(sp)
474053e8:	27a40128 	addiu	a0,sp,296
474053ec:	2405ffff 	li	a1,-1
474053f0:	0dd045f0 	jal	474117c0 <memset>
474053f4:	24060080 	li	a2,128
474053f8:	02608021 	move	s0,s3
474053fc:	2412ffff 	li	s2,-1
47405400:	2411001f 	li	s1,31
47405404:	2604018c 	addiu	a0,s0,396
47405408:	00002821 	move	a1,zero
4740540c:	24060040 	li	a2,64
47405410:	0dd045f0 	jal	474117c0 <memset>
47405414:	2631ffff 	addiu	s1,s1,-1
47405418:	ae1201cc 	sw	s2,460(s0)
4740541c:	ae0001d0 	sw	zero,464(s0)
47405420:	0621fff8 	bgez	s1,47405404 <applib_register_app+0xd4>
47405424:	26100048 	addiu	s0,s0,72
47405428:	24020005 	li	v0,5
4740542c:	2403048e 	li	v1,1166
47405430:	02802021 	move	a0,s4
47405434:	24050a00 	li	a1,2560
47405438:	240601b6 	li	a2,438
4740543c:	27a70ab0 	addiu	a3,sp,2736
47405440:	afa20ab4 	sw	v0,2740(sp)
47405444:	afa30ab8 	sw	v1,2744(sp)
47405448:	afa001a8 	sw	zero,424(sp)
4740544c:	afa00ab0 	sw	zero,2736(sp)
47405450:	0dd04205 	jal	47410814 <mq_open>
47405454:	afa00abc 	sw	zero,2748(sp)
47405458:	10520011 	beq	v0,s2,474054a0 <applib_register_app+0x170>
4740545c:	00000000 	nop
47405460:	0dd04208 	jal	47410820 <mq_close>
47405464:	00402021 	move	a0,v0
47405468:	04400028 	bltz	v0,4740550c <applib_register_app+0x1dc>
4740546c:	00000000 	nop
47405470:	0dd00066 	jal	47400198 <app_running_list_add>
47405474:	27a40020 	addiu	a0,sp,32
47405478:	24030001 	li	v1,1
4740547c:	8fbf0ad4 	lw	ra,2772(sp)
47405480:	8fb40ad0 	lw	s4,2768(sp)
47405484:	8fb30acc 	lw	s3,2764(sp)
47405488:	8fb20ac8 	lw	s2,2760(sp)
4740548c:	8fb10ac4 	lw	s1,2756(sp)
47405490:	8fb00ac0 	lw	s0,2752(sp)
47405494:	00601021 	move	v0,v1
47405498:	03e00008 	jr	ra
4740549c:	27bd0ad8 	addiu	sp,sp,2776
474054a0:	0dd04202 	jal	47410808 <__errno>
474054a4:	00000000 	nop
474054a8:	0dd041ff 	jal	474107fc <getpid>
474054ac:	00409021 	move	s2,v0
474054b0:	3c044741 	lui	a0,0x4741
474054b4:	3c074741 	lui	a3,0x4741
474054b8:	8e450000 	lw	a1,0(s2)
474054bc:	24843b54 	addiu	a0,a0,15188
474054c0:	00403021 	move	a2,v0
474054c4:	24e73b94 	addiu	a3,a3,15252
474054c8:	240300bd 	li	v1,189
474054cc:	3c0a4741 	lui	t2,0x4741
474054d0:	254920d8 	addiu	t1,t2,8408
474054d4:	afa30010 	sw	v1,16(sp)
474054d8:	afb40018 	sw	s4,24(sp)
474054dc:	0dd046c7 	jal	47411b1c <printf>
474054e0:	afa90014 	sw	t1,20(sp)
474054e4:	00001821 	move	v1,zero
474054e8:	8fbf0ad4 	lw	ra,2772(sp)
474054ec:	8fb40ad0 	lw	s4,2768(sp)
474054f0:	8fb30acc 	lw	s3,2764(sp)
474054f4:	8fb20ac8 	lw	s2,2760(sp)
474054f8:	8fb10ac4 	lw	s1,2756(sp)
474054fc:	8fb00ac0 	lw	s0,2752(sp)
47405500:	00601021 	move	v0,v1
47405504:	03e00008 	jr	ra
47405508:	27bd0ad8 	addiu	sp,sp,2776
4740550c:	0dd04202 	jal	47410808 <__errno>
47405510:	00000000 	nop
47405514:	0dd041ff 	jal	474107fc <getpid>
47405518:	00409821 	move	s3,v0
4740551c:	3c064741 	lui	a2,0x4741
47405520:	3c084741 	lui	t0,0x4741
47405524:	8e650000 	lw	a1,0(s3)
47405528:	24c43ba0 	addiu	a0,a2,15264
4740552c:	25073b94 	addiu	a3,t0,15252
47405530:	00403021 	move	a2,v0
47405534:	1000ffe5 	b	474054cc <applib_register_app+0x19c>
47405538:	240300c5 	li	v1,197

4740553c <applib_unregister_app>:
4740553c:	27bdf6f8 	addiu	sp,sp,-2312
47405540:	afbe0900 	sw	s8,2304(sp)
47405544:	27be04c0 	addiu	s8,sp,1216
47405548:	afb608f8 	sw	s6,2296(sp)
4740554c:	00002821 	move	a1,zero
47405550:	0080b021 	move	s6,a0
47405554:	24060404 	li	a2,1028
47405558:	03c02021 	move	a0,s8
4740555c:	afbf0904 	sw	ra,2308(sp)
47405560:	afb708fc 	sw	s7,2300(sp)
47405564:	afb508f4 	sw	s5,2292(sp)
47405568:	afb408f0 	sw	s4,2288(sp)
4740556c:	afb308ec 	sw	s3,2284(sp)
47405570:	afb208e8 	sw	s2,2280(sp)
47405574:	afb108e4 	sw	s1,2276(sp)
47405578:	0dd045f0 	jal	474117c0 <memset>
4740557c:	afb008e0 	sw	s0,2272(sp)
47405580:	12c0005c 	beqz	s6,474056f4 <applib_unregister_app+0x1b8>
47405584:	00001821 	move	v1,zero
47405588:	0dd00118 	jal	47400460 <app_running_list_get_app_info>
4740558c:	02c02021 	move	a0,s6
47405590:	10400058 	beqz	v0,474056f4 <applib_unregister_app+0x1b8>
47405594:	00001821 	move	v1,zero
47405598:	24550024 	addiu	s5,v0,36
4740559c:	02a02021 	move	a0,s5
474055a0:	0dd04205 	jal	47410814 <mq_open>
474055a4:	24054002 	li	a1,16386
474055a8:	00409821 	move	s3,v0
474055ac:	2402ffff 	li	v0,-1
474055b0:	1262005d 	beq	s3,v0,47405728 <applib_unregister_app+0x1ec>
474055b4:	27a50020 	addiu	a1,sp,32
474055b8:	0dd04214 	jal	47410850 <mq_getattr>
474055bc:	02602021 	move	a0,s3
474055c0:	8fa5002c 	lw	a1,44(sp)
474055c4:	18a00042 	blez	a1,474056d0 <applib_unregister_app+0x194>
474055c8:	00009021 	move	s2,zero
474055cc:	3c0c4741 	lui	t4,0x4741
474055d0:	3c0b4741 	lui	t3,0x4741
474055d4:	3c0a4741 	lui	t2,0x4741
474055d8:	3c064741 	lui	a2,0x4741
474055dc:	27b70030 	addiu	s7,sp,48
474055e0:	27b40074 	addiu	s4,sp,116
474055e4:	afac08d0 	sw	t4,2256(sp)
474055e8:	afab08cc 	sw	t3,2252(sp)
474055ec:	afaa08d4 	sw	t2,2260(sp)
474055f0:	10000006 	b	4740560c <applib_unregister_app+0xd0>
474055f4:	afa608d8 	sw	a2,2264(sp)
474055f8:	8fa6002c 	lw	a2,44(sp)
474055fc:	26520001 	addiu	s2,s2,1
47405600:	0246202a 	slt	a0,s2,a2
47405604:	10800032 	beqz	a0,474056d0 <applib_unregister_app+0x194>
47405608:	00000000 	nop
4740560c:	02602021 	move	a0,s3
47405610:	02e02821 	move	a1,s7
47405614:	2406048c 	li	a2,1164
47405618:	0dd04211 	jal	47410844 <mq_receive>
4740561c:	27a708c8 	addiu	a3,sp,2248
47405620:	8fae0030 	lw	t6,48(sp)
47405624:	240d0001 	li	t5,1
47405628:	02802021 	move	a0,s4
4740562c:	24050002 	li	a1,2
47405630:	15cdfff1 	bne	t6,t5,474055f8 <applib_unregister_app+0xbc>
47405634:	240601b6 	li	a2,438
47405638:	0dd0421d 	jal	47410874 <shm_open>
4740563c:	afa004c0 	sw	zero,1216(sp)
47405640:	00408821 	move	s1,v0
47405644:	24070001 	li	a3,1
47405648:	00002021 	move	a0,zero
4740564c:	24050404 	li	a1,1028
47405650:	0440006f 	bltz	v0,47405810 <applib_unregister_app+0x2d4>
47405654:	24060003 	li	a2,3
47405658:	afa20010 	sw	v0,16(sp)
4740565c:	00004021 	move	t0,zero
47405660:	00001021 	move	v0,zero
47405664:	afa20018 	sw	v0,24(sp)
47405668:	0dd046dc 	jal	47411b70 <sys_mmap>
4740566c:	afa8001c 	sw	t0,28(sp)
47405670:	2403ffff 	li	v1,-1
47405674:	00402021 	move	a0,v0
47405678:	24060404 	li	a2,1028
4740567c:	10430076 	beq	v0,v1,47405858 <applib_unregister_app+0x31c>
47405680:	03c02821 	move	a1,s8
47405684:	0dd04570 	jal	474115c0 <memcpy>
47405688:	00000000 	nop
4740568c:	0dd0422c 	jal	474108b0 <close>
47405690:	02202021 	move	a0,s1
47405694:	00002821 	move	a1,zero
47405698:	0dd04223 	jal	4741088c <sem_open>
4740569c:	27a40034 	addiu	a0,sp,52
474056a0:	2405ffff 	li	a1,-1
474056a4:	00408021 	move	s0,v0
474056a8:	10450046 	beq	v0,a1,474057c4 <applib_unregister_app+0x288>
474056ac:	00402021 	move	a0,v0
474056b0:	0dd041fc 	jal	474107f0 <sem_post>
474056b4:	26520001 	addiu	s2,s2,1
474056b8:	0dd041ea 	jal	474107a8 <sem_close>
474056bc:	02002021 	move	a0,s0
474056c0:	8fa6002c 	lw	a2,44(sp)
474056c4:	0246202a 	slt	a0,s2,a2
474056c8:	1480ffd1 	bnez	a0,47405610 <applib_unregister_app+0xd4>
474056cc:	02602021 	move	a0,s3
474056d0:	0dd04208 	jal	47410820 <mq_close>
474056d4:	02602021 	move	a0,s3
474056d8:	0dd0420b 	jal	4741082c <mq_unlink>
474056dc:	02a02021 	move	a0,s5
474056e0:	04400024 	bltz	v0,47405774 <applib_unregister_app+0x238>
474056e4:	00000000 	nop
474056e8:	0dd00168 	jal	474005a0 <app_running_list_delete>
474056ec:	02c02021 	move	a0,s6
474056f0:	24030001 	li	v1,1
474056f4:	8fbf0904 	lw	ra,2308(sp)
474056f8:	8fbe0900 	lw	s8,2304(sp)
474056fc:	8fb708fc 	lw	s7,2300(sp)
47405700:	8fb608f8 	lw	s6,2296(sp)
47405704:	8fb508f4 	lw	s5,2292(sp)
47405708:	8fb408f0 	lw	s4,2288(sp)
4740570c:	8fb308ec 	lw	s3,2284(sp)
47405710:	8fb208e8 	lw	s2,2280(sp)
47405714:	8fb108e4 	lw	s1,2276(sp)
47405718:	8fb008e0 	lw	s0,2272(sp)
4740571c:	00601021 	move	v0,v1
47405720:	03e00008 	jr	ra
47405724:	27bd0908 	addiu	sp,sp,2312
47405728:	0dd04202 	jal	47410808 <__errno>
4740572c:	00000000 	nop
47405730:	0dd041ff 	jal	474107fc <getpid>
47405734:	00408021 	move	s0,v0
47405738:	8e050000 	lw	a1,0(s0)
4740573c:	3c084741 	lui	t0,0x4741
47405740:	3c044741 	lui	a0,0x4741
47405744:	3c074741 	lui	a3,0x4741
47405748:	240900ed 	li	t1,237
4740574c:	250320ec 	addiu	v1,t0,8428
47405750:	24843c6c 	addiu	a0,a0,15468
47405754:	00403021 	move	a2,v0
47405758:	24e73b94 	addiu	a3,a3,15252
4740575c:	afa90010 	sw	t1,16(sp)
47405760:	afa30014 	sw	v1,20(sp)
47405764:	0dd046c7 	jal	47411b1c <printf>
47405768:	afb50018 	sw	s5,24(sp)
4740576c:	1000ffda 	b	474056d8 <applib_unregister_app+0x19c>
47405770:	00000000 	nop
47405774:	0dd04202 	jal	47410808 <__errno>
47405778:	3c1e4741 	lui	s8,0x4741
4740577c:	0dd041ff 	jal	474107fc <getpid>
47405780:	00408821 	move	s1,v0
47405784:	3c174741 	lui	s7,0x4741
47405788:	8e250000 	lw	a1,0(s1)
4740578c:	3c134741 	lui	s3,0x4741
47405790:	27c43cac 	addiu	a0,s8,15532
47405794:	00403021 	move	a2,v0
47405798:	26e73b94 	addiu	a3,s7,15252
4740579c:	2414012c 	li	s4,300
474057a0:	267220ec 	addiu	s2,s3,8428
474057a4:	afb40010 	sw	s4,16(sp)
474057a8:	afb20014 	sw	s2,20(sp)
474057ac:	0dd046c7 	jal	47411b1c <printf>
474057b0:	afb50018 	sw	s5,24(sp)
474057b4:	0dd00168 	jal	474005a0 <app_running_list_delete>
474057b8:	02c02021 	move	a0,s6
474057bc:	1000ffcd 	b	474056f4 <applib_unregister_app+0x1b8>
474057c0:	00001821 	move	v1,zero
474057c4:	0dd04202 	jal	47410808 <__errno>
474057c8:	24110120 	li	s1,288
474057cc:	0dd041ff 	jal	474107fc <getpid>
474057d0:	00408021 	move	s0,v0
474057d4:	8fb908d8 	lw	t9,2264(sp)
474057d8:	8fb808d0 	lw	t8,2256(sp)
474057dc:	8e050000 	lw	a1,0(s0)
474057e0:	3c0f4741 	lui	t7,0x4741
474057e4:	25ee20ec 	addiu	t6,t7,8428
474057e8:	27ad0034 	addiu	t5,sp,52
474057ec:	00403021 	move	a2,v0
474057f0:	27243c24 	addiu	a0,t9,15396
474057f4:	27073b94 	addiu	a3,t8,15252
474057f8:	afb10010 	sw	s1,16(sp)
474057fc:	afae0014 	sw	t6,20(sp)
47405800:	0dd046c7 	jal	47411b1c <printf>
47405804:	afad0018 	sw	t5,24(sp)
47405808:	1000ff7c 	b	474055fc <applib_unregister_app+0xc0>
4740580c:	8fa6002c 	lw	a2,44(sp)
47405810:	0dd04202 	jal	47410808 <__errno>
47405814:	3c114741 	lui	s1,0x4741
47405818:	0dd041ff 	jal	474107fc <getpid>
4740581c:	00408021 	move	s0,v0
47405820:	8fbf08cc 	lw	ra,2252(sp)
47405824:	8fb908d0 	lw	t9,2256(sp)
47405828:	8e050000 	lw	a1,0(s0)
4740582c:	241800fe 	li	t8,254
47405830:	262f20ec 	addiu	t7,s1,8428
47405834:	00403021 	move	a2,v0
47405838:	27e43be0 	addiu	a0,ra,15328
4740583c:	27273b94 	addiu	a3,t9,15252
47405840:	afb80010 	sw	t8,16(sp)
47405844:	afaf0014 	sw	t7,20(sp)
47405848:	0dd046c7 	jal	47411b1c <printf>
4740584c:	afb40018 	sw	s4,24(sp)
47405850:	1000ff91 	b	47405698 <applib_unregister_app+0x15c>
47405854:	00002821 	move	a1,zero
47405858:	0dd04202 	jal	47410808 <__errno>
4740585c:	00000000 	nop
47405860:	0dd041ff 	jal	474107fc <getpid>
47405864:	00408021 	move	s0,v0
47405868:	8fa708d4 	lw	a3,2260(sp)
4740586c:	8fac08d0 	lw	t4,2256(sp)
47405870:	8e050000 	lw	a1,0(s0)
47405874:	3c0a4741 	lui	t2,0x4741
47405878:	24e42a60 	addiu	a0,a3,10848
4740587c:	240b010b 	li	t3,267
47405880:	254920ec 	addiu	t1,t2,8428
47405884:	00403021 	move	a2,v0
47405888:	25873b94 	addiu	a3,t4,15252
4740588c:	afab0010 	sw	t3,16(sp)
47405890:	afa90014 	sw	t1,20(sp)
47405894:	0dd046c7 	jal	47411b1c <printf>
47405898:	afb40018 	sw	s4,24(sp)
4740589c:	1000ff7b 	b	4740568c <applib_unregister_app+0x150>
474058a0:	00000000 	nop

474058a4 <_deinit_global_mq_manage_shm>:
474058a4:	27bdffe8 	addiu	sp,sp,-24
474058a8:	afb00010 	sw	s0,16(sp)
474058ac:	3c104741 	lui	s0,0x4741
474058b0:	8e027030 	lw	v0,28720(s0)
474058b4:	afbf0014 	sw	ra,20(sp)
474058b8:	18400005 	blez	v0,474058d0 <_deinit_global_mq_manage_shm+0x2c>
474058bc:	00402021 	move	a0,v0
474058c0:	0dd0422c 	jal	474108b0 <close>
474058c4:	00000000 	nop
474058c8:	2403ffff 	li	v1,-1
474058cc:	ae037030 	sw	v1,28720(s0)
474058d0:	8fbf0014 	lw	ra,20(sp)
474058d4:	8fb00010 	lw	s0,16(sp)
474058d8:	24020001 	li	v0,1
474058dc:	3c044742 	lui	a0,0x4742
474058e0:	27bd0018 	addiu	sp,sp,24
474058e4:	03e00008 	jr	ra
474058e8:	ac808910 	sw	zero,-30448(a0)

474058ec <disconnect_all_global_msg_queue>:
474058ec:	27bdf520 	addiu	sp,sp,-2784
474058f0:	afbf0adc 	sw	ra,2780(sp)
474058f4:	afbe0ad8 	sw	s8,2776(sp)
474058f8:	afb70ad4 	sw	s7,2772(sp)
474058fc:	afb60ad0 	sw	s6,2768(sp)
47405900:	afb50acc 	sw	s5,2764(sp)
47405904:	afb40ac8 	sw	s4,2760(sp)
47405908:	afb30ac4 	sw	s3,2756(sp)
4740590c:	afb20ac0 	sw	s2,2752(sp)
47405910:	afb10abc 	sw	s1,2748(sp)
47405914:	0dd0056a 	jal	474015a8 <is_applib_inited>
47405918:	afb00ab8 	sw	s0,2744(sp)
4740591c:	10400038 	beqz	v0,47405a00 <disconnect_all_global_msg_queue+0x114>
47405920:	00001821 	move	v1,zero
47405924:	27b40020 	addiu	s4,sp,32
47405928:	3c024741 	lui	v0,0x4741
4740592c:	00009821 	move	s3,zero
47405930:	3c154742 	lui	s5,0x4742
47405934:	27b70024 	addiu	s7,sp,36
47405938:	2416ffff 	li	s6,-1
4740593c:	02808821 	move	s1,s4
47405940:	00009021 	move	s2,zero
47405944:	3c1e4741 	lui	s8,0x4741
47405948:	afa20ab0 	sw	v0,2736(sp)
4740594c:	8ea385f0 	lw	v1,-31248(s5)
47405950:	02432821 	addu	a1,s2,v1
47405954:	8ca401cc 	lw	a0,460(a1)
47405958:	10960007 	beq	a0,s6,47405978 <disconnect_all_global_msg_queue+0x8c>
4740595c:	00603021 	move	a2,v1
47405960:	0dd04208 	jal	47410820 <mq_close>
47405964:	00000000 	nop
47405968:	04400032 	bltz	v0,47405a34 <disconnect_all_global_msg_queue+0x148>
4740596c:	00000000 	nop
47405970:	8ea385f0 	lw	v1,-31248(s5)
47405974:	00603021 	move	a2,v1
47405978:	02804021 	move	t0,s4
4740597c:	24670a80 	addiu	a3,v1,2688
47405980:	8ccf0000 	lw	t7,0(a2)
47405984:	8cce0004 	lw	t6,4(a2)
47405988:	8ccd0008 	lw	t5,8(a2)
4740598c:	8ccc000c 	lw	t4,12(a2)
47405990:	24c60010 	addiu	a2,a2,16
47405994:	ad0f0000 	sw	t7,0(t0)
47405998:	ad0e0004 	sw	t6,4(t0)
4740599c:	ad0d0008 	sw	t5,8(t0)
474059a0:	ad0c000c 	sw	t4,12(t0)
474059a4:	14c7fff6 	bne	a2,a3,47405980 <disconnect_all_global_msg_queue+0x94>
474059a8:	25080010 	addiu	t0,t0,16
474059ac:	8cdf0008 	lw	ra,8(a2)
474059b0:	8cd90000 	lw	t9,0(a2)
474059b4:	8cd80004 	lw	t8,4(a2)
474059b8:	2624018c 	addiu	a0,s1,396
474059bc:	00002821 	move	a1,zero
474059c0:	24060040 	li	a2,64
474059c4:	ad1f0008 	sw	ra,8(t0)
474059c8:	ad190000 	sw	t9,0(t0)
474059cc:	0dd045f0 	jal	474117c0 <memset>
474059d0:	ad180004 	sw	t8,4(t0)
474059d4:	26730001 	addiu	s3,s3,1
474059d8:	ae3601cc 	sw	s6,460(s1)
474059dc:	ae2001d0 	sw	zero,464(s1)
474059e0:	02e02021 	move	a0,s7
474059e4:	0dd000f5 	jal	474003d4 <app_running_list_set_app_info>
474059e8:	02802821 	move	a1,s4
474059ec:	2a670020 	slti	a3,s3,32
474059f0:	26520048 	addiu	s2,s2,72
474059f4:	14e0ffd5 	bnez	a3,4740594c <disconnect_all_global_msg_queue+0x60>
474059f8:	26310048 	addiu	s1,s1,72
474059fc:	24030001 	li	v1,1
47405a00:	8fbf0adc 	lw	ra,2780(sp)
47405a04:	8fbe0ad8 	lw	s8,2776(sp)
47405a08:	8fb70ad4 	lw	s7,2772(sp)
47405a0c:	8fb60ad0 	lw	s6,2768(sp)
47405a10:	8fb50acc 	lw	s5,2764(sp)
47405a14:	8fb40ac8 	lw	s4,2760(sp)
47405a18:	8fb30ac4 	lw	s3,2756(sp)
47405a1c:	8fb20ac0 	lw	s2,2752(sp)
47405a20:	8fb10abc 	lw	s1,2748(sp)
47405a24:	8fb00ab8 	lw	s0,2744(sp)
47405a28:	00601021 	move	v0,v1
47405a2c:	03e00008 	jr	ra
47405a30:	27bd0ae0 	addiu	sp,sp,2784
47405a34:	0dd04202 	jal	47410808 <__errno>
47405a38:	00000000 	nop
47405a3c:	0dd041ff 	jal	474107fc <getpid>
47405a40:	00408021 	move	s0,v0
47405a44:	8ea685f0 	lw	a2,-31248(s5)
47405a48:	8fab0ab0 	lw	t3,2736(sp)
47405a4c:	8e050000 	lw	a1,0(s0)
47405a50:	02462021 	addu	a0,s2,a2
47405a54:	3c084741 	lui	t0,0x4741
47405a58:	2489018c 	addiu	t1,a0,396
47405a5c:	25032104 	addiu	v1,t0,8452
47405a60:	240a0723 	li	t2,1827
47405a64:	00403021 	move	a2,v0
47405a68:	27c43ba0 	addiu	a0,s8,15264
47405a6c:	25673b94 	addiu	a3,t3,15252
47405a70:	afa30014 	sw	v1,20(sp)
47405a74:	afaa0010 	sw	t2,16(sp)
47405a78:	0dd046c7 	jal	47411b1c <printf>
47405a7c:	afa90018 	sw	t1,24(sp)
47405a80:	1000ffbc 	b	47405974 <disconnect_all_global_msg_queue+0x88>
47405a84:	8ea385f0 	lw	v1,-31248(s5)

47405a88 <unregister_sys_dispatcher>:
47405a88:	27bdffe8 	addiu	sp,sp,-24
47405a8c:	afbf0010 	sw	ra,16(sp)
47405a90:	0dd0056a 	jal	474015a8 <is_applib_inited>
47405a94:	00000000 	nop
47405a98:	10400004 	beqz	v0,47405aac <unregister_sys_dispatcher+0x24>
47405a9c:	00001821 	move	v1,zero
47405aa0:	3c024742 	lui	v0,0x4742
47405aa4:	ac408914 	sw	zero,-30444(v0)
47405aa8:	24030001 	li	v1,1
47405aac:	8fbf0010 	lw	ra,16(sp)
47405ab0:	00601021 	move	v0,v1
47405ab4:	03e00008 	jr	ra
47405ab8:	27bd0018 	addiu	sp,sp,24

47405abc <get_msg>:
47405abc:	27bdfba0 	addiu	sp,sp,-1120
47405ac0:	afbf045c 	sw	ra,1116(sp)
47405ac4:	afbe0458 	sw	s8,1112(sp)
47405ac8:	afb70454 	sw	s7,1108(sp)
47405acc:	afb60450 	sw	s6,1104(sp)
47405ad0:	afb5044c 	sw	s5,1100(sp)
47405ad4:	afb40448 	sw	s4,1096(sp)
47405ad8:	afb30444 	sw	s3,1092(sp)
47405adc:	afb20440 	sw	s2,1088(sp)
47405ae0:	afb1043c 	sw	s1,1084(sp)
47405ae4:	afb00438 	sw	s0,1080(sp)
47405ae8:	0dd0056a 	jal	474015a8 <is_applib_inited>
47405aec:	afa40460 	sw	a0,1120(sp)
47405af0:	10400050 	beqz	v0,47405c34 <get_msg+0x178>
47405af4:	00001821 	move	v1,zero
47405af8:	3c034741 	lui	v1,0x4741
47405afc:	afa30434 	sw	v1,1076(sp)
47405b00:	8fa60434 	lw	a2,1076(sp)
47405b04:	8cc5702c 	lw	a1,28716(a2)
47405b08:	10a00047 	beqz	a1,47405c28 <get_msg+0x16c>
47405b0c:	8fa40434 	lw	a0,1076(sp)
47405b10:	3c134742 	lui	s3,0x4742
47405b14:	8e6885f0 	lw	t0,-31248(s3)
47405b18:	8d070068 	lw	a3,104(t0)
47405b1c:	10e000b0 	beqz	a3,47405de0 <get_msg+0x324>
47405b20:	00000000 	nop
47405b24:	27a40020 	addiu	a0,sp,32
47405b28:	00002821 	move	a1,zero
47405b2c:	0dd045f0 	jal	474117c0 <memset>
47405b30:	24060408 	li	a2,1032
47405b34:	3c0d4741 	lui	t5,0x4741
47405b38:	3c0b4741 	lui	t3,0x4741
47405b3c:	25ac40cc 	addiu	t4,t5,16588
47405b40:	256a40d0 	addiu	t2,t3,16592
47405b44:	3c094741 	lui	t1,0x4741
47405b48:	8d960000 	lw	s6,0(t4)
47405b4c:	8d570000 	lw	s7,0(t2)
47405b50:	3c144742 	lui	s4,0x4742
47405b54:	0260a821 	move	s5,s3
47405b58:	00008821 	move	s1,zero
47405b5c:	3c1e4741 	lui	s8,0x4741
47405b60:	afa90430 	sw	t1,1072(sp)
47405b64:	2412001f 	li	s2,31
47405b68:	8e6f85f0 	lw	t7,-31248(s3)
47405b6c:	240effff 	li	t6,-1
47405b70:	022f1821 	addu	v1,s1,t7
47405b74:	8c6401cc 	lw	a0,460(v1)
47405b78:	508e001d 	beql	a0,t6,47405bf0 <get_msg+0x134>
47405b7c:	2652ffff 	addiu	s2,s2,-1
47405b80:	8c7001d0 	lw	s0,464(v1)
47405b84:	16000003 	bnez	s0,47405b94 <get_msg+0xd8>
47405b88:	8e988914 	lw	t8,-30444(s4)
47405b8c:	53000018 	beqzl	t8,47405bf0 <get_msg+0x134>
47405b90:	2652ffff 	addiu	s2,s2,-1
47405b94:	3c104742 	lui	s0,0x4742
47405b98:	26058964 	addiu	a1,s0,-30364
47405b9c:	2406048c 	li	a2,1164
47405ba0:	0dd04211 	jal	47410844 <mq_receive>
47405ba4:	27a70428 	addiu	a3,sp,1064
47405ba8:	04400067 	bltz	v0,47405d48 <get_msg+0x28c>
47405bac:	3c054742 	lui	a1,0x4742
47405bb0:	24a589e8 	addiu	a1,a1,-30232
47405bb4:	27a40020 	addiu	a0,sp,32
47405bb8:	0dd04570 	jal	474115c0 <memcpy>
47405bbc:	24060408 	li	a2,1032
47405bc0:	8e058964 	lw	a1,-30364(s0)
47405bc4:	24090001 	li	t1,1
47405bc8:	10a9005d 	beq	a1,t1,47405d40 <get_msg+0x284>
47405bcc:	3c0a4742 	lui	t2,0x4742
47405bd0:	8eac85f0 	lw	t4,-31248(s5)
47405bd4:	022c5821 	addu	t3,s1,t4
47405bd8:	8d6201d0 	lw	v0,464(t3)
47405bdc:	50400001 	beqzl	v0,47405be4 <get_msg+0x128>
47405be0:	8e828914 	lw	v0,-30444(s4)
47405be4:	0040f809 	jalr	v0
47405be8:	27a40020 	addiu	a0,sp,32
47405bec:	2652ffff 	addiu	s2,s2,-1
47405bf0:	0641ffdd 	bgez	s2,47405b68 <get_msg+0xac>
47405bf4:	26310048 	addiu	s1,s1,72
47405bf8:	0dd00473 	jal	474011cc <handle_timers>
47405bfc:	00000000 	nop
47405c00:	8e918914 	lw	s1,-30444(s4)
47405c04:	56200018 	bnezl	s1,47405c68 <get_msg+0x1ac>
47405c08:	8e7285f0 	lw	s2,-31248(s3)
47405c0c:	0dd04217 	jal	4741085c <usleep>
47405c10:	240400c8 	li	a0,200
47405c14:	8fa60434 	lw	a2,1076(sp)
47405c18:	8cc5702c 	lw	a1,28716(a2)
47405c1c:	14a0ffbd 	bnez	a1,47405b14 <get_msg+0x58>
47405c20:	3c134742 	lui	s3,0x4742
47405c24:	8fa40434 	lw	a0,1076(sp)
47405c28:	24020001 	li	v0,1
47405c2c:	00001821 	move	v1,zero
47405c30:	ac82702c 	sw	v0,28716(a0)
47405c34:	8fbf045c 	lw	ra,1116(sp)
47405c38:	8fbe0458 	lw	s8,1112(sp)
47405c3c:	8fb70454 	lw	s7,1108(sp)
47405c40:	8fb60450 	lw	s6,1104(sp)
47405c44:	8fb5044c 	lw	s5,1100(sp)
47405c48:	8fb40448 	lw	s4,1096(sp)
47405c4c:	8fb30444 	lw	s3,1092(sp)
47405c50:	8fb20440 	lw	s2,1088(sp)
47405c54:	8fb1043c 	lw	s1,1084(sp)
47405c58:	8fb00438 	lw	s0,1080(sp)
47405c5c:	00601021 	move	v0,v1
47405c60:	03e00008 	jr	ra
47405c64:	27bd0460 	addiu	sp,sp,1120
47405c68:	3c104742 	lui	s0,0x4742
47405c6c:	8e440064 	lw	a0,100(s2)
47405c70:	26058964 	addiu	a1,s0,-30364
47405c74:	2406048c 	li	a2,1164
47405c78:	0dd04211 	jal	47410844 <mq_receive>
47405c7c:	27a7042c 	addiu	a3,sp,1068
47405c80:	0441005b 	bgez	v0,47405df0 <get_msg+0x334>
47405c84:	3c094742 	lui	t1,0x4742
47405c88:	0dd04202 	jal	47410808 <__errno>
47405c8c:	2414000b 	li	s4,11
47405c90:	8c550000 	lw	s5,0(v0)
47405c94:	12b4ffdd 	beq	s5,s4,47405c0c <get_msg+0x150>
47405c98:	00000000 	nop
47405c9c:	0dd04202 	jal	47410808 <__errno>
47405ca0:	3c174741 	lui	s7,0x4741
47405ca4:	0dd041ff 	jal	474107fc <getpid>
47405ca8:	00408821 	move	s1,v0
47405cac:	3c074741 	lui	a3,0x4741
47405cb0:	24e840cc 	addiu	t0,a3,16588
47405cb4:	8e250000 	lw	a1,0(s1)
47405cb8:	8d070000 	lw	a3,0(t0)
47405cbc:	3c034741 	lui	v1,0x4741
47405cc0:	3c044741 	lui	a0,0x4741
47405cc4:	247f2124 	addiu	ra,v1,8484
47405cc8:	00403021 	move	a2,v0
47405ccc:	24843d24 	addiu	a0,a0,15652
47405cd0:	24020200 	li	v0,512
47405cd4:	afbf0014 	sw	ra,20(sp)
47405cd8:	0dd046c7 	jal	47411b1c <printf>
47405cdc:	afa20010 	sw	v0,16(sp)
47405ce0:	0dd04202 	jal	47410808 <__errno>
47405ce4:	26f640cc 	addiu	s6,s7,16588
47405ce8:	0dd041ff 	jal	474107fc <getpid>
47405cec:	00408021 	move	s0,v0
47405cf0:	8e6d85f0 	lw	t5,-31248(s3)
47405cf4:	3c0f4741 	lui	t7,0x4741
47405cf8:	25b80024 	addiu	t8,t5,36
47405cfc:	24190201 	li	t9,513
47405d00:	25ee2124 	addiu	t6,t7,8484
47405d04:	8e050000 	lw	a1,0(s0)
47405d08:	afb90010 	sw	t9,16(sp)
47405d0c:	afb80018 	sw	t8,24(sp)
47405d10:	afae0014 	sw	t6,20(sp)
47405d14:	8db30064 	lw	s3,100(t5)
47405d18:	3c1e4741 	lui	s8,0x4741
47405d1c:	8ec70000 	lw	a3,0(s6)
47405d20:	27c43cec 	addiu	a0,s8,15596
47405d24:	00403021 	move	a2,v0
47405d28:	0dd046c7 	jal	47411b1c <printf>
47405d2c:	afb3001c 	sw	s3,28(sp)
47405d30:	0dd04217 	jal	4741085c <usleep>
47405d34:	240400c8 	li	a0,200
47405d38:	1000ffb7 	b	47405c18 <get_msg+0x15c>
47405d3c:	8fa60434 	lw	a2,1076(sp)
47405d40:	1000ffa3 	b	47405bd0 <get_msg+0x114>
47405d44:	ad458918 	sw	a1,-30440(t2)
47405d48:	0dd04202 	jal	47410808 <__errno>
47405d4c:	00000000 	nop
47405d50:	8c5f0000 	lw	ra,0(v0)
47405d54:	2419000b 	li	t9,11
47405d58:	13f9ffa5 	beq	ra,t9,47405bf0 <get_msg+0x134>
47405d5c:	2652ffff 	addiu	s2,s2,-1
47405d60:	0dd04202 	jal	47410808 <__errno>
47405d64:	00000000 	nop
47405d68:	0dd041ff 	jal	474107fc <getpid>
47405d6c:	00408021 	move	s0,v0
47405d70:	8e050000 	lw	a1,0(s0)
47405d74:	27c43d24 	addiu	a0,s8,15652
47405d78:	02c03821 	move	a3,s6
47405d7c:	24080229 	li	t0,553
47405d80:	00403021 	move	a2,v0
47405d84:	afa80010 	sw	t0,16(sp)
47405d88:	0dd046c7 	jal	47411b1c <printf>
47405d8c:	afb70014 	sw	s7,20(sp)
47405d90:	0dd04202 	jal	47410808 <__errno>
47405d94:	00000000 	nop
47405d98:	0dd041ff 	jal	474107fc <getpid>
47405d9c:	00408021 	move	s0,v0
47405da0:	8ea685f0 	lw	a2,-31248(s5)
47405da4:	8fa70430 	lw	a3,1072(sp)
47405da8:	8e050000 	lw	a1,0(s0)
47405dac:	02262021 	addu	a0,s1,a2
47405db0:	2483018c 	addiu	v1,a0,396
47405db4:	00403021 	move	a2,v0
47405db8:	24e43cec 	addiu	a0,a3,15596
47405dbc:	2402022b 	li	v0,555
47405dc0:	02c03821 	move	a3,s6
47405dc4:	afa20010 	sw	v0,16(sp)
47405dc8:	afa3001c 	sw	v1,28(sp)
47405dcc:	afb70014 	sw	s7,20(sp)
47405dd0:	0dd046c7 	jal	47411b1c <printf>
47405dd4:	afa30018 	sw	v1,24(sp)
47405dd8:	1000ff85 	b	47405bf0 <get_msg+0x134>
47405ddc:	00000000 	nop
47405de0:	0dd04674 	jal	474119d0 <gui_exec>
47405de4:	00000000 	nop
47405de8:	1000ff4f 	b	47405b28 <get_msg+0x6c>
47405dec:	27a40020 	addiu	a0,sp,32
47405df0:	8fa40460 	lw	a0,1120(sp)
47405df4:	252589e8 	addiu	a1,t1,-30232
47405df8:	0dd04570 	jal	474115c0 <memcpy>
47405dfc:	24060408 	li	a2,1032
47405e00:	8e058964 	lw	a1,-30364(s0)
47405e04:	24060001 	li	a2,1
47405e08:	10a6000f 	beq	a1,a2,47405e48 <get_msg+0x38c>
47405e0c:	3c0a4742 	lui	t2,0x4742
47405e10:	24030001 	li	v1,1
47405e14:	8fbf045c 	lw	ra,1116(sp)
47405e18:	8fbe0458 	lw	s8,1112(sp)
47405e1c:	8fb70454 	lw	s7,1108(sp)
47405e20:	8fb60450 	lw	s6,1104(sp)
47405e24:	8fb5044c 	lw	s5,1100(sp)
47405e28:	8fb40448 	lw	s4,1096(sp)
47405e2c:	8fb30444 	lw	s3,1092(sp)
47405e30:	8fb20440 	lw	s2,1088(sp)
47405e34:	8fb1043c 	lw	s1,1084(sp)
47405e38:	8fb00438 	lw	s0,1080(sp)
47405e3c:	00601021 	move	v0,v1
47405e40:	03e00008 	jr	ra
47405e44:	27bd0460 	addiu	sp,sp,1120
47405e48:	24030001 	li	v1,1
47405e4c:	1000fff1 	b	47405e14 <get_msg+0x358>
47405e50:	ad458918 	sw	a1,-30440(t2)

47405e54 <send_sync_msg>:
47405e54:	27bdfb28 	addiu	sp,sp,-1240
47405e58:	afb704cc 	sw	s7,1228(sp)
47405e5c:	afb204b8 	sw	s2,1208(sp)
47405e60:	afb004b0 	sw	s0,1200(sp)
47405e64:	00a09021 	move	s2,a1
47405e68:	00808021 	move	s0,a0
47405e6c:	00002821 	move	a1,zero
47405e70:	27a40020 	addiu	a0,sp,32
47405e74:	00c0b821 	move	s7,a2
47405e78:	2406048c 	li	a2,1164
47405e7c:	afbf04d4 	sw	ra,1236(sp)
47405e80:	afb504c4 	sw	s5,1220(sp)
47405e84:	afb304bc 	sw	s3,1212(sp)
47405e88:	00e0a821 	move	s5,a3
47405e8c:	afbe04d0 	sw	s8,1232(sp)
47405e90:	afb604c8 	sw	s6,1224(sp)
47405e94:	afb404c0 	sw	s4,1216(sp)
47405e98:	0dd045f0 	jal	474117c0 <memset>
47405e9c:	afb104b4 	sw	s1,1204(sp)
47405ea0:	0dd0056a 	jal	474015a8 <is_applib_inited>
47405ea4:	24130001 	li	s3,1
47405ea8:	1440000e 	bnez	v0,47405ee4 <send_sync_msg+0x90>
47405eac:	00001821 	move	v1,zero
47405eb0:	8fbf04d4 	lw	ra,1236(sp)
47405eb4:	8fbe04d0 	lw	s8,1232(sp)
47405eb8:	8fb704cc 	lw	s7,1228(sp)
47405ebc:	8fb604c8 	lw	s6,1224(sp)
47405ec0:	8fb504c4 	lw	s5,1220(sp)
47405ec4:	8fb404c0 	lw	s4,1216(sp)
47405ec8:	8fb304bc 	lw	s3,1212(sp)
47405ecc:	8fb204b8 	lw	s2,1208(sp)
47405ed0:	8fb104b4 	lw	s1,1204(sp)
47405ed4:	8fb004b0 	lw	s0,1200(sp)
47405ed8:	00601021 	move	v0,v1
47405edc:	03e00008 	jr	ra
47405ee0:	27bd04d8 	addiu	sp,sp,1240
47405ee4:	3c024742 	lui	v0,0x4742
47405ee8:	24568df0 	addiu	s6,v0,-29200
47405eec:	0dd041f6 	jal	474107d8 <sem_wait>
47405ef0:	02c02021 	move	a0,s6
47405ef4:	1200001b 	beqz	s0,47405f64 <send_sync_msg+0x110>
47405ef8:	02002021 	move	a0,s0
47405efc:	0dd04182 	jal	47410608 <basename>
47405f00:	3c144742 	lui	s4,0x4742
47405f04:	8e8485f0 	lw	a0,-31248(s4)
47405f08:	00402821 	move	a1,v0
47405f0c:	24840004 	addiu	a0,a0,4
47405f10:	0dd044ef 	jal	474113bc <strcmp>
47405f14:	00408821 	move	s1,v0
47405f18:	10400022 	beqz	v0,47405fa4 <send_sync_msg+0x150>
47405f1c:	00000000 	nop
47405f20:	0dd00118 	jal	47400460 <app_running_list_get_app_info>
47405f24:	02202021 	move	a0,s1
47405f28:	1040000e 	beqz	v0,47405f64 <send_sync_msg+0x110>
47405f2c:	00408021 	move	s0,v0
47405f30:	8c450188 	lw	a1,392(v0)
47405f34:	10b3000b 	beq	a1,s3,47405f64 <send_sync_msg+0x110>
47405f38:	00002821 	move	a1,zero
47405f3c:	8e460000 	lw	a2,0(s2)
47405f40:	10000003 	b	47405f50 <send_sync_msg+0xfc>
47405f44:	00401821 	move	v1,v0
47405f48:	1080001e 	beqz	a0,47405fc4 <send_sync_msg+0x170>
47405f4c:	27a400a4 	addiu	a0,sp,164
47405f50:	8c670108 	lw	a3,264(v1)
47405f54:	24a50001 	addiu	a1,a1,1
47405f58:	28a40020 	slti	a0,a1,32
47405f5c:	14e6fffa 	bne	a3,a2,47405f48 <send_sync_msg+0xf4>
47405f60:	24630004 	addiu	v1,v1,4
47405f64:	0dd041fc 	jal	474107f0 <sem_post>
47405f68:	02c02021 	move	a0,s6
47405f6c:	00001821 	move	v1,zero
47405f70:	8fbf04d4 	lw	ra,1236(sp)
47405f74:	8fbe04d0 	lw	s8,1232(sp)
47405f78:	8fb704cc 	lw	s7,1228(sp)
47405f7c:	8fb604c8 	lw	s6,1224(sp)
47405f80:	8fb504c4 	lw	s5,1220(sp)
47405f84:	8fb404c0 	lw	s4,1216(sp)
47405f88:	8fb304bc 	lw	s3,1212(sp)
47405f8c:	8fb204b8 	lw	s2,1208(sp)
47405f90:	8fb104b4 	lw	s1,1204(sp)
47405f94:	8fb004b0 	lw	s0,1200(sp)
47405f98:	00601021 	move	v0,v1
47405f9c:	03e00008 	jr	ra
47405fa0:	27bd04d8 	addiu	sp,sp,1240
47405fa4:	0dd04202 	jal	47410808 <__errno>
47405fa8:	00000000 	nop
47405fac:	2403002d 	li	v1,45
47405fb0:	ac430000 	sw	v1,0(v0)
47405fb4:	0dd041fc 	jal	474107f0 <sem_post>
47405fb8:	02c02021 	move	a0,s6
47405fbc:	1000ffec 	b	47405f70 <send_sync_msg+0x11c>
47405fc0:	00001821 	move	v1,zero
47405fc4:	02402821 	move	a1,s2
47405fc8:	0dd04570 	jal	474115c0 <memcpy>
47405fcc:	24060408 	li	a2,1032
47405fd0:	0dd041ff 	jal	474107fc <getpid>
47405fd4:	00000000 	nop
47405fd8:	8e8685f0 	lw	a2,-31248(s4)
47405fdc:	3c094741 	lui	t1,0x4741
47405fe0:	8e470000 	lw	a3,0(s2)
47405fe4:	25253d5c 	addiu	a1,t1,15708
47405fe8:	24080001 	li	t0,1
47405fec:	24c60004 	addiu	a2,a2,4
47405ff0:	26140024 	addiu	s4,s0,36
47405ff4:	27a40024 	addiu	a0,sp,36
47405ff8:	afa80020 	sw	t0,32(sp)
47405ffc:	0dd04252 	jal	47410948 <sprintf>
47406000:	afa204a8 	sw	v0,1192(sp)
47406004:	02802021 	move	a0,s4
47406008:	0dd04205 	jal	47410814 <mq_open>
4740600c:	24054001 	li	a1,16385
47406010:	2410ffff 	li	s0,-1
47406014:	10500028 	beq	v0,s0,474060b8 <send_sync_msg+0x264>
47406018:	0040f021 	move	s8,v0
4740601c:	27a40024 	addiu	a0,sp,36
47406020:	24050a00 	li	a1,2560
47406024:	240601b6 	li	a2,438
47406028:	0dd04223 	jal	4741088c <sem_open>
4740602c:	00003821 	move	a3,zero
47406030:	1050003d 	beq	v0,s0,47406128 <send_sync_msg+0x2d4>
47406034:	0040a021 	move	s4,v0
47406038:	3c194741 	lui	t9,0x4741
4740603c:	273840d4 	addiu	t8,t9,16596
47406040:	8f050000 	lw	a1,0(t8)
47406044:	27a40064 	addiu	a0,sp,100
47406048:	0dd0453e 	jal	474114f8 <strncpy>
4740604c:	24060020 	li	a2,32
47406050:	03c02021 	move	a0,s8
47406054:	27a50020 	addiu	a1,sp,32
47406058:	2406048c 	li	a2,1164
4740605c:	0dd0420e 	jal	47410838 <mq_send>
47406060:	24070008 	li	a3,8
47406064:	0440005d 	bltz	v0,474061dc <send_sync_msg+0x388>
47406068:	00000000 	nop
4740606c:	12a00045 	beqz	s5,47406184 <send_sync_msg+0x330>
47406070:	02a02821 	move	a1,s5
47406074:	0dd041f9 	jal	474107e4 <sem_timedwait>
47406078:	02802021 	move	a0,s4
4740607c:	04400072 	bltz	v0,47406248 <send_sync_msg+0x3f4>
47406080:	0017102b 	sltu	v0,zero,s7
47406084:	0262f824 	and	ra,s3,v0
47406088:	17e00020 	bnez	ra,4740610c <send_sync_msg+0x2b8>
4740608c:	3c044742 	lui	a0,0x4742
47406090:	0dd04208 	jal	47410820 <mq_close>
47406094:	03c02021 	move	a0,s8
47406098:	0dd041ea 	jal	474107a8 <sem_close>
4740609c:	02802021 	move	a0,s4
474060a0:	0dd041ed 	jal	474107b4 <sem_unlink>
474060a4:	27a40024 	addiu	a0,sp,36
474060a8:	0dd041fc 	jal	474107f0 <sem_post>
474060ac:	02c02021 	move	a0,s6
474060b0:	1000ff7f 	b	47405eb0 <send_sync_msg+0x5c>
474060b4:	02601821 	move	v1,s3
474060b8:	0dd04202 	jal	47410808 <__errno>
474060bc:	00000000 	nop
474060c0:	0dd041ff 	jal	474107fc <getpid>
474060c4:	00408021 	move	s0,v0
474060c8:	8e050000 	lw	a1,0(s0)
474060cc:	3c0e4741 	lui	t6,0x4741
474060d0:	3c0d4741 	lui	t5,0x4741
474060d4:	3c0b4741 	lui	t3,0x4741
474060d8:	25c43c6c 	addiu	a0,t6,15468
474060dc:	240c0292 	li	t4,658
474060e0:	256a2148 	addiu	t2,t3,8520
474060e4:	00403021 	move	a2,v0
474060e8:	25a73b94 	addiu	a3,t5,15252
474060ec:	afac0010 	sw	t4,16(sp)
474060f0:	afaa0014 	sw	t2,20(sp)
474060f4:	0dd046c7 	jal	47411b1c <printf>
474060f8:	afb40018 	sw	s4,24(sp)
474060fc:	0dd041fc 	jal	474107f0 <sem_post>
47406100:	02c02021 	move	a0,s6
47406104:	1000ff9a 	b	47405f70 <send_sync_msg+0x11c>
47406108:	00001821 	move	v1,zero
4740610c:	2483891c 	addiu	v1,a0,-30436
47406110:	8c650044 	lw	a1,68(v1)
47406114:	02e02021 	move	a0,s7
47406118:	0dd04570 	jal	474115c0 <memcpy>
4740611c:	24060404 	li	a2,1028
47406120:	1000ffdb 	b	47406090 <send_sync_msg+0x23c>
47406124:	00000000 	nop
47406128:	0dd04202 	jal	47410808 <__errno>
4740612c:	3c154741 	lui	s5,0x4741
47406130:	0dd041ff 	jal	474107fc <getpid>
47406134:	0040b821 	move	s7,v0
47406138:	3c144741 	lui	s4,0x4741
4740613c:	8ee50000 	lw	a1,0(s7)
47406140:	3c124741 	lui	s2,0x4741
47406144:	27af0024 	addiu	t7,sp,36
47406148:	00403021 	move	a2,v0
4740614c:	26a73b94 	addiu	a3,s5,15252
47406150:	26843d74 	addiu	a0,s4,15732
47406154:	2413029c 	li	s3,668
47406158:	26512148 	addiu	s1,s2,8520
4740615c:	afaf0018 	sw	t7,24(sp)
47406160:	afb30010 	sw	s3,16(sp)
47406164:	0dd046c7 	jal	47411b1c <printf>
47406168:	afb10014 	sw	s1,20(sp)
4740616c:	0dd04208 	jal	47410820 <mq_close>
47406170:	03c02021 	move	a0,s8
47406174:	0dd041fc 	jal	474107f0 <sem_post>
47406178:	02c02021 	move	a0,s6
4740617c:	1000ff7c 	b	47405f70 <send_sync_msg+0x11c>
47406180:	00001821 	move	v1,zero
47406184:	0dd041f6 	jal	474107d8 <sem_wait>
47406188:	02802021 	move	a0,s4
4740618c:	0443ffbd 	bgezl	v0,47406084 <send_sync_msg+0x230>
47406190:	0017102b 	sltu	v0,zero,s7
47406194:	0dd04202 	jal	47410808 <__errno>
47406198:	3c154741 	lui	s5,0x4741
4740619c:	0dd041ff 	jal	474107fc <getpid>
474061a0:	00408021 	move	s0,v0
474061a4:	3c134741 	lui	s3,0x4741
474061a8:	8e050000 	lw	a1,0(s0)
474061ac:	26a43db4 	addiu	a0,s5,15796
474061b0:	00403021 	move	a2,v0
474061b4:	26673b94 	addiu	a3,s3,15252
474061b8:	240302cb 	li	v1,715
474061bc:	3c194741 	lui	t9,0x4741
474061c0:	27382148 	addiu	t8,t9,8520
474061c4:	afa30010 	sw	v1,16(sp)
474061c8:	afb80014 	sw	t8,20(sp)
474061cc:	0dd046c7 	jal	47411b1c <printf>
474061d0:	00009821 	move	s3,zero
474061d4:	1000ffab 	b	47406084 <send_sync_msg+0x230>
474061d8:	0017102b 	sltu	v0,zero,s7
474061dc:	0dd04202 	jal	47410808 <__errno>
474061e0:	00000000 	nop
474061e4:	0dd041ff 	jal	474107fc <getpid>
474061e8:	00408021 	move	s0,v0
474061ec:	00403021 	move	a2,v0
474061f0:	8e050000 	lw	a1,0(s0)
474061f4:	3c024741 	lui	v0,0x4741
474061f8:	3c074741 	lui	a3,0x4741
474061fc:	3c044741 	lui	a0,0x4741
47406200:	240302a9 	li	v1,681
47406204:	245f2148 	addiu	ra,v0,8520
47406208:	24e73b94 	addiu	a3,a3,15252
4740620c:	24843df0 	addiu	a0,a0,15856
47406210:	afa30010 	sw	v1,16(sp)
47406214:	afbf0014 	sw	ra,20(sp)
47406218:	0dd046c7 	jal	47411b1c <printf>
4740621c:	afb10018 	sw	s1,24(sp)
47406220:	0dd04208 	jal	47410820 <mq_close>
47406224:	03c02021 	move	a0,s8
47406228:	0dd041ea 	jal	474107a8 <sem_close>
4740622c:	02802021 	move	a0,s4
47406230:	0dd041ed 	jal	474107b4 <sem_unlink>
47406234:	27a40024 	addiu	a0,sp,36
47406238:	0dd041fc 	jal	474107f0 <sem_post>
4740623c:	02c02021 	move	a0,s6
47406240:	1000ff4b 	b	47405f70 <send_sync_msg+0x11c>
47406244:	00001821 	move	v1,zero
47406248:	0dd04202 	jal	47410808 <__errno>
4740624c:	00000000 	nop
47406250:	8c480000 	lw	t0,0(v0)
47406254:	24050091 	li	a1,145
47406258:	1105000d 	beq	t0,a1,47406290 <send_sync_msg+0x43c>
4740625c:	00000000 	nop
47406260:	0dd04202 	jal	47410808 <__errno>
47406264:	00000000 	nop
47406268:	0dd041ff 	jal	474107fc <getpid>
4740626c:	00409021 	move	s2,v0
47406270:	3c0f4741 	lui	t7,0x4741
47406274:	3c0e4741 	lui	t6,0x4741
47406278:	8e450000 	lw	a1,0(s2)
4740627c:	25e43e30 	addiu	a0,t7,15920
47406280:	00403021 	move	a2,v0
47406284:	25c73b94 	addiu	a3,t6,15252
47406288:	1000ffcc 	b	474061bc <send_sync_msg+0x368>
4740628c:	240302c0 	li	v1,704
47406290:	0dd04202 	jal	47410808 <__errno>
47406294:	00009821 	move	s3,zero
47406298:	0dd041ff 	jal	474107fc <getpid>
4740629c:	00408821 	move	s1,v0
474062a0:	8e250000 	lw	a1,0(s1)
474062a4:	8e490000 	lw	t1,0(s2)
474062a8:	3c064741 	lui	a2,0x4741
474062ac:	3c0d4741 	lui	t5,0x4741
474062b0:	3c0b4741 	lui	t3,0x4741
474062b4:	24c43e70 	addiu	a0,a2,15984
474062b8:	240c02bc 	li	t4,700
474062bc:	256a2148 	addiu	t2,t3,8520
474062c0:	00403021 	move	a2,v0
474062c4:	25a73b94 	addiu	a3,t5,15252
474062c8:	afac0010 	sw	t4,16(sp)
474062cc:	afaa0014 	sw	t2,20(sp)
474062d0:	0dd046c7 	jal	47411b1c <printf>
474062d4:	afa90018 	sw	t1,24(sp)
474062d8:	1000ff6a 	b	47406084 <send_sync_msg+0x230>
474062dc:	0017102b 	sltu	v0,zero,s7

474062e0 <send_async_msg>:
474062e0:	27bdfb38 	addiu	sp,sp,-1224
474062e4:	afb104b4 	sw	s1,1204(sp)
474062e8:	afb004b0 	sw	s0,1200(sp)
474062ec:	2406048c 	li	a2,1164
474062f0:	00808021 	move	s0,a0
474062f4:	00a08821 	move	s1,a1
474062f8:	27a40020 	addiu	a0,sp,32
474062fc:	00002821 	move	a1,zero
47406300:	afbf04c0 	sw	ra,1216(sp)
47406304:	afb304bc 	sw	s3,1212(sp)
47406308:	0dd045f0 	jal	474117c0 <memset>
4740630c:	afb204b8 	sw	s2,1208(sp)
47406310:	0dd0056a 	jal	474015a8 <is_applib_inited>
47406314:	00000000 	nop
47406318:	14400009 	bnez	v0,47406340 <send_async_msg+0x60>
4740631c:	00002821 	move	a1,zero
47406320:	8fbf04c0 	lw	ra,1216(sp)
47406324:	8fb304bc 	lw	s3,1212(sp)
47406328:	8fb204b8 	lw	s2,1208(sp)
4740632c:	8fb104b4 	lw	s1,1204(sp)
47406330:	8fb004b0 	lw	s0,1200(sp)
47406334:	00a01021 	move	v0,a1
47406338:	03e00008 	jr	ra
4740633c:	27bd04c8 	addiu	sp,sp,1224
47406340:	0dd04182 	jal	47410608 <basename>
47406344:	02002021 	move	a0,s0
47406348:	00402021 	move	a0,v0
4740634c:	0dd00118 	jal	47400460 <app_running_list_get_app_info>
47406350:	00409021 	move	s2,v0
47406354:	00402021 	move	a0,v0
47406358:	1040fff1 	beqz	v0,47406320 <send_async_msg+0x40>
4740635c:	00002821 	move	a1,zero
47406360:	8c430188 	lw	v1,392(v0)
47406364:	24020001 	li	v0,1
47406368:	1062ffed 	beq	v1,v0,47406320 <send_async_msg+0x40>
4740636c:	00003021 	move	a2,zero
47406370:	8e270000 	lw	a3,0(s1)
47406374:	10000003 	b	47406384 <send_async_msg+0xa4>
47406378:	00801821 	move	v1,a0
4740637c:	10a0000f 	beqz	a1,474063bc <send_async_msg+0xdc>
47406380:	02202821 	move	a1,s1
47406384:	8c680108 	lw	t0,264(v1)
47406388:	24c60001 	addiu	a2,a2,1
4740638c:	28c50020 	slti	a1,a2,32
47406390:	1507fffa 	bne	t0,a3,4740637c <send_async_msg+0x9c>
47406394:	24630004 	addiu	v1,v1,4
47406398:	00002821 	move	a1,zero
4740639c:	8fbf04c0 	lw	ra,1216(sp)
474063a0:	8fb304bc 	lw	s3,1212(sp)
474063a4:	8fb204b8 	lw	s2,1208(sp)
474063a8:	8fb104b4 	lw	s1,1204(sp)
474063ac:	8fb004b0 	lw	s0,1200(sp)
474063b0:	00a01021 	move	v0,a1
474063b4:	03e00008 	jr	ra
474063b8:	27bd04c8 	addiu	sp,sp,1224
474063bc:	38e903e9 	xori	t1,a3,0x3e9
474063c0:	24060408 	li	a2,1032
474063c4:	24930024 	addiu	s3,a0,36
474063c8:	2410000a 	li	s0,10
474063cc:	27a400a4 	addiu	a0,sp,164
474063d0:	0dd04570 	jal	474115c0 <memcpy>
474063d4:	0009800b 	movn	s0,zero,t1
474063d8:	0dd041ff 	jal	474107fc <getpid>
474063dc:	00000000 	nop
474063e0:	02602021 	move	a0,s3
474063e4:	24054001 	li	a1,16385
474063e8:	afa204a8 	sw	v0,1192(sp)
474063ec:	0dd04205 	jal	47410814 <mq_open>
474063f0:	afa00020 	sw	zero,32(sp)
474063f4:	2404ffff 	li	a0,-1
474063f8:	1044000c 	beq	v0,a0,4740642c <send_async_msg+0x14c>
474063fc:	00408821 	move	s1,v0
47406400:	02003821 	move	a3,s0
47406404:	00402021 	move	a0,v0
47406408:	27a50020 	addiu	a1,sp,32
4740640c:	0dd0420e 	jal	47410838 <mq_send>
47406410:	2406048c 	li	a2,1164
47406414:	04400018 	bltz	v0,47406478 <send_async_msg+0x198>
47406418:	00000000 	nop
4740641c:	0dd04208 	jal	47410820 <mq_close>
47406420:	02202021 	move	a0,s1
47406424:	1000ffbe 	b	47406320 <send_async_msg+0x40>
47406428:	24050001 	li	a1,1
4740642c:	0dd04202 	jal	47410808 <__errno>
47406430:	00000000 	nop
47406434:	0dd041ff 	jal	474107fc <getpid>
47406438:	00408021 	move	s0,v0
4740643c:	8e050000 	lw	a1,0(s0)
47406440:	3c064741 	lui	a2,0x4741
47406444:	3c0b4741 	lui	t3,0x4741
47406448:	3c074741 	lui	a3,0x4741
4740644c:	24c43c6c 	addiu	a0,a2,15468
47406450:	240c0318 	li	t4,792
47406454:	256a2158 	addiu	t2,t3,8536
47406458:	00403021 	move	a2,v0
4740645c:	24e73b94 	addiu	a3,a3,15252
47406460:	afac0010 	sw	t4,16(sp)
47406464:	afaa0014 	sw	t2,20(sp)
47406468:	0dd046c7 	jal	47411b1c <printf>
4740646c:	afb30018 	sw	s3,24(sp)
47406470:	1000ffca 	b	4740639c <send_async_msg+0xbc>
47406474:	00002821 	move	a1,zero
47406478:	0dd04202 	jal	47410808 <__errno>
4740647c:	3c134741 	lui	s3,0x4741
47406480:	0dd041ff 	jal	474107fc <getpid>
47406484:	00408021 	move	s0,v0
47406488:	8e050000 	lw	a1,0(s0)
4740648c:	3c184741 	lui	t8,0x4741
47406490:	3c0e4741 	lui	t6,0x4741
47406494:	27043ea4 	addiu	a0,t8,16036
47406498:	240f031f 	li	t7,799
4740649c:	25cd2158 	addiu	t5,t6,8536
474064a0:	00403021 	move	a2,v0
474064a4:	26673b94 	addiu	a3,s3,15252
474064a8:	afaf0010 	sw	t7,16(sp)
474064ac:	afad0014 	sw	t5,20(sp)
474064b0:	0dd046c7 	jal	47411b1c <printf>
474064b4:	afb20018 	sw	s2,24(sp)
474064b8:	0dd04208 	jal	47410820 <mq_close>
474064bc:	02202021 	move	a0,s1
474064c0:	1000ffb6 	b	4740639c <send_async_msg+0xbc>
474064c4:	00002821 	move	a1,zero

474064c8 <broadcast_msg>:
474064c8:	27bdffe0 	addiu	sp,sp,-32
474064cc:	afb10014 	sw	s1,20(sp)
474064d0:	afb00010 	sw	s0,16(sp)
474064d4:	afbf0018 	sw	ra,24(sp)
474064d8:	0dd0056a 	jal	474015a8 <is_applib_inited>
474064dc:	00808821 	move	s1,a0
474064e0:	00008021 	move	s0,zero
474064e4:	14400007 	bnez	v0,47406504 <broadcast_msg+0x3c>
474064e8:	00001821 	move	v1,zero
474064ec:	8fbf0018 	lw	ra,24(sp)
474064f0:	8fb10014 	lw	s1,20(sp)
474064f4:	8fb00010 	lw	s0,16(sp)
474064f8:	00601021 	move	v0,v1
474064fc:	03e00008 	jr	ra
47406500:	27bd0020 	addiu	sp,sp,32
47406504:	0dd0005e 	jal	47400178 <app_running_list_get_list>
47406508:	00000000 	nop
4740650c:	1040001d 	beqz	v0,47406584 <broadcast_msg+0xbc>
47406510:	00403821 	move	a3,v0
47406514:	8e260000 	lw	a2,0(s1)
47406518:	8ce30000 	lw	v1,0(a3)
4740651c:	00002821 	move	a1,zero
47406520:	10000003 	b	47406530 <broadcast_msg+0x68>
47406524:	00604021 	move	t0,v1
47406528:	50800008 	beqzl	a0,4740654c <broadcast_msg+0x84>
4740652c:	8ce70004 	lw	a3,4(a3)
47406530:	8c620084 	lw	v0,132(v1)
47406534:	24a50001 	addiu	a1,a1,1
47406538:	28a40020 	slti	a0,a1,32
4740653c:	1446fffa 	bne	v0,a2,47406528 <broadcast_msg+0x60>
47406540:	24630004 	addiu	v1,v1,4
47406544:	01008021 	move	s0,t0
47406548:	8ce70004 	lw	a3,4(a3)
4740654c:	54e0fff3 	bnezl	a3,4740651c <broadcast_msg+0x54>
47406550:	8ce30000 	lw	v1,0(a3)
47406554:	1200000b 	beqz	s0,47406584 <broadcast_msg+0xbc>
47406558:	00000000 	nop
4740655c:	26040004 	addiu	a0,s0,4
47406560:	0dd018b8 	jal	474062e0 <send_async_msg>
47406564:	02202821 	move	a1,s1
47406568:	24030001 	li	v1,1
4740656c:	8fbf0018 	lw	ra,24(sp)
47406570:	8fb10014 	lw	s1,20(sp)
47406574:	8fb00010 	lw	s0,16(sp)
47406578:	00601021 	move	v0,v1
4740657c:	03e00008 	jr	ra
47406580:	27bd0020 	addiu	sp,sp,32
47406584:	0dd0005e 	jal	47400178 <app_running_list_get_list>
47406588:	00000000 	nop
4740658c:	10000005 	b	474065a4 <broadcast_msg+0xdc>
47406590:	00408021 	move	s0,v0
47406594:	02202821 	move	a1,s1
47406598:	0dd018b8 	jal	474062e0 <send_async_msg>
4740659c:	24840004 	addiu	a0,a0,4
474065a0:	8e100004 	lw	s0,4(s0)
474065a4:	5600fffb 	bnezl	s0,47406594 <broadcast_msg+0xcc>
474065a8:	8e040000 	lw	a0,0(s0)
474065ac:	1000ffef 	b	4740656c <broadcast_msg+0xa4>
474065b0:	24030001 	li	v1,1

474065b4 <release_msg>:
474065b4:	27bdf548 	addiu	sp,sp,-2744
474065b8:	afb30aac 	sw	s3,2732(sp)
474065bc:	afbf0ab0 	sw	ra,2736(sp)
474065c0:	afb20aa8 	sw	s2,2728(sp)
474065c4:	afb10aa4 	sw	s1,2724(sp)
474065c8:	afb00aa0 	sw	s0,2720(sp)
474065cc:	0dd0056a 	jal	474015a8 <is_applib_inited>
474065d0:	00809821 	move	s3,a0
474065d4:	14400009 	bnez	v0,474065fc <release_msg+0x48>
474065d8:	00001821 	move	v1,zero
474065dc:	8fbf0ab0 	lw	ra,2736(sp)
474065e0:	8fb30aac 	lw	s3,2732(sp)
474065e4:	8fb20aa8 	lw	s2,2728(sp)
474065e8:	8fb10aa4 	lw	s1,2724(sp)
474065ec:	8fb00aa0 	lw	s0,2720(sp)
474065f0:	00601021 	move	v0,v1
474065f4:	03e00008 	jr	ra
474065f8:	27bd0ab8 	addiu	sp,sp,2744
474065fc:	0dd0005e 	jal	47400178 <app_running_list_get_list>
47406600:	00000000 	nop
47406604:	1040002e 	beqz	v0,474066c0 <release_msg+0x10c>
47406608:	00408821 	move	s1,v0
4740660c:	27b20010 	addiu	s2,sp,16
47406610:	10000004 	b	47406624 <release_msg+0x70>
47406614:	00008021 	move	s0,zero
47406618:	2a080020 	slti	t0,s0,32
4740661c:	51000026 	beqzl	t0,474066b8 <release_msg+0x104>
47406620:	8e310004 	lw	s1,4(s1)
47406624:	8e240000 	lw	a0,0(s1)
47406628:	00103880 	sll	a3,s0,0x2
4740662c:	00e41021 	addu	v0,a3,a0
47406630:	8c430084 	lw	v1,132(v0)
47406634:	5473fff8 	bnel	v1,s3,47406618 <release_msg+0x64>
47406638:	26100001 	addiu	s0,s0,1
4740663c:	00803021 	move	a2,a0
47406640:	02404021 	move	t0,s2
47406644:	24890a80 	addiu	t1,a0,2688
47406648:	8ccb0000 	lw	t3,0(a2)
4740664c:	8cca0004 	lw	t2,4(a2)
47406650:	8cc40008 	lw	a0,8(a2)
47406654:	8cc5000c 	lw	a1,12(a2)
47406658:	24c60010 	addiu	a2,a2,16
4740665c:	ad0b0000 	sw	t3,0(t0)
47406660:	ad0a0004 	sw	t2,4(t0)
47406664:	ad040008 	sw	a0,8(t0)
47406668:	ad05000c 	sw	a1,12(t0)
4740666c:	14c9fff6 	bne	a2,t1,47406648 <release_msg+0x94>
47406670:	25080010 	addiu	t0,t0,16
47406674:	8ccd0008 	lw	t5,8(a2)
47406678:	8ccc0000 	lw	t4,0(a2)
4740667c:	8cc90004 	lw	t1,4(a2)
47406680:	00f23821 	addu	a3,a3,s2
47406684:	2406ffff 	li	a2,-1
47406688:	ad0d0008 	sw	t5,8(t0)
4740668c:	ad0c0000 	sw	t4,0(t0)
47406690:	ad090004 	sw	t1,4(t0)
47406694:	27a40014 	addiu	a0,sp,20
47406698:	02402821 	move	a1,s2
4740669c:	ace60084 	sw	a2,132(a3)
474066a0:	0dd000f5 	jal	474003d4 <app_running_list_set_app_info>
474066a4:	26100001 	addiu	s0,s0,1
474066a8:	2a080020 	slti	t0,s0,32
474066ac:	5500ffde 	bnezl	t0,47406628 <release_msg+0x74>
474066b0:	8e240000 	lw	a0,0(s1)
474066b4:	8e310004 	lw	s1,4(s1)
474066b8:	1620ffda 	bnez	s1,47406624 <release_msg+0x70>
474066bc:	00008021 	move	s0,zero
474066c0:	1000ffc6 	b	474065dc <release_msg+0x28>
474066c4:	24030001 	li	v1,1

474066c8 <grab_msg>:
474066c8:	27bdf558 	addiu	sp,sp,-2728
474066cc:	afb00aa0 	sw	s0,2720(sp)
474066d0:	afbf0aa4 	sw	ra,2724(sp)
474066d4:	0dd0056a 	jal	474015a8 <is_applib_inited>
474066d8:	00808021 	move	s0,a0
474066dc:	14400006 	bnez	v0,474066f8 <grab_msg+0x30>
474066e0:	00001821 	move	v1,zero
474066e4:	8fbf0aa4 	lw	ra,2724(sp)
474066e8:	8fb00aa0 	lw	s0,2720(sp)
474066ec:	00601021 	move	v0,v1
474066f0:	03e00008 	jr	ra
474066f4:	27bd0aa8 	addiu	sp,sp,2728
474066f8:	0dd0196d 	jal	474065b4 <release_msg>
474066fc:	02002021 	move	a0,s0
47406700:	3c034742 	lui	v1,0x4742
47406704:	8c6885f0 	lw	t0,-31248(v1)
47406708:	00003021 	move	a2,zero
4740670c:	27aa0010 	addiu	t2,sp,16
47406710:	10000003 	b	47406720 <grab_msg+0x58>
47406714:	01002821 	move	a1,t0
47406718:	10800027 	beqz	a0,474067b8 <grab_msg+0xf0>
4740671c:	00001821 	move	v1,zero
47406720:	8ca90084 	lw	t1,132(a1)
47406724:	00063880 	sll	a3,a2,0x2
47406728:	2402ffff 	li	v0,-1
4740672c:	24c60001 	addiu	a2,a2,1
47406730:	24a50004 	addiu	a1,a1,4
47406734:	1522fff8 	bne	t1,v0,47406718 <grab_msg+0x50>
47406738:	28c40020 	slti	a0,a2,32
4740673c:	01003021 	move	a2,t0
47406740:	24c90a80 	addiu	t1,a2,2688
47406744:	01404021 	move	t0,t2
47406748:	8ccc0000 	lw	t4,0(a2)
4740674c:	8ccb0004 	lw	t3,4(a2)
47406750:	8cc40008 	lw	a0,8(a2)
47406754:	8cc5000c 	lw	a1,12(a2)
47406758:	24c60010 	addiu	a2,a2,16
4740675c:	ad0c0000 	sw	t4,0(t0)
47406760:	ad0b0004 	sw	t3,4(t0)
47406764:	ad040008 	sw	a0,8(t0)
47406768:	ad05000c 	sw	a1,12(t0)
4740676c:	14c9fff6 	bne	a2,t1,47406748 <grab_msg+0x80>
47406770:	25080010 	addiu	t0,t0,16
47406774:	8cce0008 	lw	t6,8(a2)
47406778:	8ccd0000 	lw	t5,0(a2)
4740677c:	8cc60004 	lw	a2,4(a2)
47406780:	00ea3821 	addu	a3,a3,t2
47406784:	27a40014 	addiu	a0,sp,20
47406788:	ad0e0008 	sw	t6,8(t0)
4740678c:	ad0d0000 	sw	t5,0(t0)
47406790:	ad060004 	sw	a2,4(t0)
47406794:	01402821 	move	a1,t2
47406798:	0dd000f5 	jal	474003d4 <app_running_list_set_app_info>
4740679c:	acf00084 	sw	s0,132(a3)
474067a0:	24030001 	li	v1,1
474067a4:	8fbf0aa4 	lw	ra,2724(sp)
474067a8:	8fb00aa0 	lw	s0,2720(sp)
474067ac:	00601021 	move	v0,v1
474067b0:	03e00008 	jr	ra
474067b4:	27bd0aa8 	addiu	sp,sp,2728
474067b8:	8fbf0aa4 	lw	ra,2724(sp)
474067bc:	8fb00aa0 	lw	s0,2720(sp)
474067c0:	00601021 	move	v0,v1
474067c4:	03e00008 	jr	ra
474067c8:	27bd0aa8 	addiu	sp,sp,2728

474067cc <unfilter_msg>:
474067cc:	27bdf558 	addiu	sp,sp,-2728
474067d0:	afb00aa0 	sw	s0,2720(sp)
474067d4:	afbf0aa4 	sw	ra,2724(sp)
474067d8:	0dd0056a 	jal	474015a8 <is_applib_inited>
474067dc:	00808021 	move	s0,a0
474067e0:	1040002a 	beqz	v0,4740688c <unfilter_msg+0xc0>
474067e4:	00001821 	move	v1,zero
474067e8:	3c024742 	lui	v0,0x4742
474067ec:	8c4385f0 	lw	v1,-31248(v0)
474067f0:	00003021 	move	a2,zero
474067f4:	27aa0010 	addiu	t2,sp,16
474067f8:	10000003 	b	47406808 <unfilter_msg+0x3c>
474067fc:	00602021 	move	a0,v1
47406800:	50a00027 	beqzl	a1,474068a0 <unfilter_msg+0xd4>
47406804:	00001821 	move	v1,zero
47406808:	8c880108 	lw	t0,264(a0)
4740680c:	00063880 	sll	a3,a2,0x2
47406810:	24c60001 	addiu	a2,a2,1
47406814:	24840004 	addiu	a0,a0,4
47406818:	1510fff9 	bne	t0,s0,47406800 <unfilter_msg+0x34>
4740681c:	28c50020 	slti	a1,a2,32
47406820:	00603021 	move	a2,v1
47406824:	01404021 	move	t0,t2
47406828:	24690a80 	addiu	t1,v1,2688
4740682c:	8ccb0000 	lw	t3,0(a2)
47406830:	8cc30004 	lw	v1,4(a2)
47406834:	8cc40008 	lw	a0,8(a2)
47406838:	8cc5000c 	lw	a1,12(a2)
4740683c:	24c60010 	addiu	a2,a2,16
47406840:	ad0b0000 	sw	t3,0(t0)
47406844:	ad030004 	sw	v1,4(t0)
47406848:	ad040008 	sw	a0,8(t0)
4740684c:	ad05000c 	sw	a1,12(t0)
47406850:	14c9fff6 	bne	a2,t1,4740682c <unfilter_msg+0x60>
47406854:	25080010 	addiu	t0,t0,16
47406858:	8ccd0008 	lw	t5,8(a2)
4740685c:	8ccc0000 	lw	t4,0(a2)
47406860:	8cc90004 	lw	t1,4(a2)
47406864:	00ea3821 	addu	a3,a3,t2
47406868:	2406ffff 	li	a2,-1
4740686c:	ad0d0008 	sw	t5,8(t0)
47406870:	ad0c0000 	sw	t4,0(t0)
47406874:	ad090004 	sw	t1,4(t0)
47406878:	01402821 	move	a1,t2
4740687c:	27a40014 	addiu	a0,sp,20
47406880:	0dd000f5 	jal	474003d4 <app_running_list_set_app_info>
47406884:	ace60108 	sw	a2,264(a3)
47406888:	24030001 	li	v1,1
4740688c:	8fbf0aa4 	lw	ra,2724(sp)
47406890:	8fb00aa0 	lw	s0,2720(sp)
47406894:	00601021 	move	v0,v1
47406898:	03e00008 	jr	ra
4740689c:	27bd0aa8 	addiu	sp,sp,2728
474068a0:	8fbf0aa4 	lw	ra,2724(sp)
474068a4:	8fb00aa0 	lw	s0,2720(sp)
474068a8:	00601021 	move	v0,v1
474068ac:	03e00008 	jr	ra
474068b0:	27bd0aa8 	addiu	sp,sp,2728

474068b4 <filter_msg>:
474068b4:	27bdf558 	addiu	sp,sp,-2728
474068b8:	afb00aa0 	sw	s0,2720(sp)
474068bc:	afbf0aa4 	sw	ra,2724(sp)
474068c0:	0dd0056a 	jal	474015a8 <is_applib_inited>
474068c4:	00808021 	move	s0,a0
474068c8:	14400006 	bnez	v0,474068e4 <filter_msg+0x30>
474068cc:	00001821 	move	v1,zero
474068d0:	8fbf0aa4 	lw	ra,2724(sp)
474068d4:	8fb00aa0 	lw	s0,2720(sp)
474068d8:	00601021 	move	v0,v1
474068dc:	03e00008 	jr	ra
474068e0:	27bd0aa8 	addiu	sp,sp,2728
474068e4:	0dd019f3 	jal	474067cc <unfilter_msg>
474068e8:	02002021 	move	a0,s0
474068ec:	3c034742 	lui	v1,0x4742
474068f0:	8c6885f0 	lw	t0,-31248(v1)
474068f4:	00003021 	move	a2,zero
474068f8:	27aa0010 	addiu	t2,sp,16
474068fc:	10000003 	b	4740690c <filter_msg+0x58>
47406900:	01002821 	move	a1,t0
47406904:	10800027 	beqz	a0,474069a4 <filter_msg+0xf0>
47406908:	00001821 	move	v1,zero
4740690c:	8ca90108 	lw	t1,264(a1)
47406910:	00063880 	sll	a3,a2,0x2
47406914:	2402ffff 	li	v0,-1
47406918:	24c60001 	addiu	a2,a2,1
4740691c:	24a50004 	addiu	a1,a1,4
47406920:	1522fff8 	bne	t1,v0,47406904 <filter_msg+0x50>
47406924:	28c40020 	slti	a0,a2,32
47406928:	01003021 	move	a2,t0
4740692c:	24c90a80 	addiu	t1,a2,2688
47406930:	01404021 	move	t0,t2
47406934:	8ccc0000 	lw	t4,0(a2)
47406938:	8ccb0004 	lw	t3,4(a2)
4740693c:	8cc40008 	lw	a0,8(a2)
47406940:	8cc5000c 	lw	a1,12(a2)
47406944:	24c60010 	addiu	a2,a2,16
47406948:	ad0c0000 	sw	t4,0(t0)
4740694c:	ad0b0004 	sw	t3,4(t0)
47406950:	ad040008 	sw	a0,8(t0)
47406954:	ad05000c 	sw	a1,12(t0)
47406958:	14c9fff6 	bne	a2,t1,47406934 <filter_msg+0x80>
4740695c:	25080010 	addiu	t0,t0,16
47406960:	8cce0008 	lw	t6,8(a2)
47406964:	8ccd0000 	lw	t5,0(a2)
47406968:	8cc60004 	lw	a2,4(a2)
4740696c:	00ea3821 	addu	a3,a3,t2
47406970:	27a40014 	addiu	a0,sp,20
47406974:	ad0e0008 	sw	t6,8(t0)
47406978:	ad0d0000 	sw	t5,0(t0)
4740697c:	ad060004 	sw	a2,4(t0)
47406980:	01402821 	move	a1,t2
47406984:	0dd000f5 	jal	474003d4 <app_running_list_set_app_info>
47406988:	acf00108 	sw	s0,264(a3)
4740698c:	24030001 	li	v1,1
47406990:	8fbf0aa4 	lw	ra,2724(sp)
47406994:	8fb00aa0 	lw	s0,2720(sp)
47406998:	00601021 	move	v0,v1
4740699c:	03e00008 	jr	ra
474069a0:	27bd0aa8 	addiu	sp,sp,2728
474069a4:	8fbf0aa4 	lw	ra,2724(sp)
474069a8:	8fb00aa0 	lw	s0,2720(sp)
474069ac:	00601021 	move	v0,v1
474069b0:	03e00008 	jr	ra
474069b4:	27bd0aa8 	addiu	sp,sp,2728

474069b8 <filter_all_msg>:
474069b8:	27bdf558 	addiu	sp,sp,-2728
474069bc:	afbf0aa0 	sw	ra,2720(sp)
474069c0:	0dd0056a 	jal	474015a8 <is_applib_inited>
474069c4:	00000000 	nop
474069c8:	1040001c 	beqz	v0,47406a3c <filter_all_msg+0x84>
474069cc:	00001821 	move	v1,zero
474069d0:	3c024742 	lui	v0,0x4742
474069d4:	8c4685f0 	lw	a2,-31248(v0)
474069d8:	27a70010 	addiu	a3,sp,16
474069dc:	24c80a80 	addiu	t0,a2,2688
474069e0:	8cc90000 	lw	t1,0(a2)
474069e4:	8cc30004 	lw	v1,4(a2)
474069e8:	8cc40008 	lw	a0,8(a2)
474069ec:	8cc5000c 	lw	a1,12(a2)
474069f0:	24c60010 	addiu	a2,a2,16
474069f4:	ace90000 	sw	t1,0(a3)
474069f8:	ace30004 	sw	v1,4(a3)
474069fc:	ace40008 	sw	a0,8(a3)
47406a00:	ace5000c 	sw	a1,12(a3)
47406a04:	14c8fff6 	bne	a2,t0,474069e0 <filter_all_msg+0x28>
47406a08:	24e70010 	addiu	a3,a3,16
47406a0c:	8ccb0008 	lw	t3,8(a2)
47406a10:	8cca0000 	lw	t2,0(a2)
47406a14:	8cc80004 	lw	t0,4(a2)
47406a18:	27a40014 	addiu	a0,sp,20
47406a1c:	aceb0008 	sw	t3,8(a3)
47406a20:	acea0000 	sw	t2,0(a3)
47406a24:	ace80004 	sw	t0,4(a3)
47406a28:	24060001 	li	a2,1
47406a2c:	27a50010 	addiu	a1,sp,16
47406a30:	0dd000f5 	jal	474003d4 <app_running_list_set_app_info>
47406a34:	afa60198 	sw	a2,408(sp)
47406a38:	24030001 	li	v1,1
47406a3c:	8fbf0aa0 	lw	ra,2720(sp)
47406a40:	00601021 	move	v0,v1
47406a44:	03e00008 	jr	ra
47406a48:	27bd0aa8 	addiu	sp,sp,2728

47406a4c <unfilter_all_msg>:
47406a4c:	27bdf558 	addiu	sp,sp,-2728
47406a50:	afbf0aa0 	sw	ra,2720(sp)
47406a54:	0dd0056a 	jal	474015a8 <is_applib_inited>
47406a58:	00000000 	nop
47406a5c:	1040001f 	beqz	v0,47406adc <unfilter_all_msg+0x90>
47406a60:	00001821 	move	v1,zero
47406a64:	3c024742 	lui	v0,0x4742
47406a68:	8c4685f0 	lw	a2,-31248(v0)
47406a6c:	27a80010 	addiu	t0,sp,16
47406a70:	24c70a80 	addiu	a3,a2,2688
47406a74:	8cc90000 	lw	t1,0(a2)
47406a78:	8cc30004 	lw	v1,4(a2)
47406a7c:	8cc40008 	lw	a0,8(a2)
47406a80:	8cc5000c 	lw	a1,12(a2)
47406a84:	24c60010 	addiu	a2,a2,16
47406a88:	ad090000 	sw	t1,0(t0)
47406a8c:	ad030004 	sw	v1,4(t0)
47406a90:	ad040008 	sw	a0,8(t0)
47406a94:	ad05000c 	sw	a1,12(t0)
47406a98:	14c7fff6 	bne	a2,a3,47406a74 <unfilter_all_msg+0x28>
47406a9c:	25080010 	addiu	t0,t0,16
47406aa0:	8ccb0008 	lw	t3,8(a2)
47406aa4:	8cca0000 	lw	t2,0(a2)
47406aa8:	8cc70004 	lw	a3,4(a2)
47406aac:	27a40118 	addiu	a0,sp,280
47406ab0:	2405ffff 	li	a1,-1
47406ab4:	24060080 	li	a2,128
47406ab8:	ad0b0008 	sw	t3,8(t0)
47406abc:	ad0a0000 	sw	t2,0(t0)
47406ac0:	ad070004 	sw	a3,4(t0)
47406ac4:	0dd045f0 	jal	474117c0 <memset>
47406ac8:	afa00198 	sw	zero,408(sp)
47406acc:	27a40014 	addiu	a0,sp,20
47406ad0:	0dd000f5 	jal	474003d4 <app_running_list_set_app_info>
47406ad4:	27a50010 	addiu	a1,sp,16
47406ad8:	24030001 	li	v1,1
47406adc:	8fbf0aa0 	lw	ra,2720(sp)
47406ae0:	00601021 	move	v0,v1
47406ae4:	03e00008 	jr	ra
47406ae8:	27bd0aa8 	addiu	sp,sp,2728

47406aec <send_async_msg_to_global_mq>:
47406aec:	27bdfb38 	addiu	sp,sp,-1224
47406af0:	afb404c0 	sw	s4,1216(sp)
47406af4:	afb304bc 	sw	s3,1212(sp)
47406af8:	2406048c 	li	a2,1164
47406afc:	00809821 	move	s3,a0
47406b00:	00a0a021 	move	s4,a1
47406b04:	27a40020 	addiu	a0,sp,32
47406b08:	00002821 	move	a1,zero
47406b0c:	afbf04c4 	sw	ra,1220(sp)
47406b10:	afb204b8 	sw	s2,1208(sp)
47406b14:	afb104b4 	sw	s1,1204(sp)
47406b18:	0dd045f0 	jal	474117c0 <memset>
47406b1c:	afb004b0 	sw	s0,1200(sp)
47406b20:	0dd0056a 	jal	474015a8 <is_applib_inited>
47406b24:	00000000 	nop
47406b28:	10400033 	beqz	v0,47406bf8 <send_async_msg_to_global_mq+0x10c>
47406b2c:	00001821 	move	v1,zero
47406b30:	00008021 	move	s0,zero
47406b34:	3c124742 	lui	s2,0x4742
47406b38:	10000005 	b	47406b50 <send_async_msg_to_global_mq+0x64>
47406b3c:	24110001 	li	s1,1
47406b40:	26100001 	addiu	s0,s0,1
47406b44:	2a070020 	slti	a3,s0,32
47406b48:	10e00034 	beqz	a3,47406c1c <send_async_msg_to_global_mq+0x130>
47406b4c:	00000000 	nop
47406b50:	8e458910 	lw	a1,-30448(s2)
47406b54:	00103180 	sll	a2,s0,0x6
47406b58:	00b01021 	addu	v0,a1,s0
47406b5c:	90430000 	lbu	v1,0(v0)
47406b60:	00c52021 	addu	a0,a2,a1
47406b64:	24840020 	addiu	a0,a0,32
47406b68:	1471fff5 	bne	v1,s1,47406b40 <send_async_msg_to_global_mq+0x54>
47406b6c:	02602821 	move	a1,s3
47406b70:	0dd044ef 	jal	474113bc <strcmp>
47406b74:	00000000 	nop
47406b78:	5440fff2 	bnezl	v0,47406b44 <send_async_msg_to_global_mq+0x58>
47406b7c:	26100001 	addiu	s0,s0,1
47406b80:	2a080020 	slti	t0,s0,32
47406b84:	11000025 	beqz	t0,47406c1c <send_async_msg_to_global_mq+0x130>
47406b88:	02802821 	move	a1,s4
47406b8c:	8e8d0000 	lw	t5,0(s4)
47406b90:	39ac03e9 	xori	t4,t5,0x3e9
47406b94:	27a400a4 	addiu	a0,sp,164
47406b98:	24060408 	li	a2,1032
47406b9c:	2410000a 	li	s0,10
47406ba0:	0dd04570 	jal	474115c0 <memcpy>
47406ba4:	000c800b 	movn	s0,zero,t4
47406ba8:	0dd041ff 	jal	474107fc <getpid>
47406bac:	00000000 	nop
47406bb0:	02602021 	move	a0,s3
47406bb4:	24054001 	li	a1,16385
47406bb8:	afa204a8 	sw	v0,1192(sp)
47406bbc:	0dd04205 	jal	47410814 <mq_open>
47406bc0:	afa00020 	sw	zero,32(sp)
47406bc4:	240bffff 	li	t3,-1
47406bc8:	104b002e 	beq	v0,t3,47406c84 <send_async_msg_to_global_mq+0x198>
47406bcc:	00408821 	move	s1,v0
47406bd0:	02003821 	move	a3,s0
47406bd4:	00402021 	move	a0,v0
47406bd8:	27a50020 	addiu	a1,sp,32
47406bdc:	0dd0420e 	jal	47410838 <mq_send>
47406be0:	2406048c 	li	a2,1164
47406be4:	04400033 	bltz	v0,47406cb4 <send_async_msg_to_global_mq+0x1c8>
47406be8:	00000000 	nop
47406bec:	0dd04208 	jal	47410820 <mq_close>
47406bf0:	02202021 	move	a0,s1
47406bf4:	24030001 	li	v1,1
47406bf8:	8fbf04c4 	lw	ra,1220(sp)
47406bfc:	8fb404c0 	lw	s4,1216(sp)
47406c00:	8fb304bc 	lw	s3,1212(sp)
47406c04:	8fb204b8 	lw	s2,1208(sp)
47406c08:	8fb104b4 	lw	s1,1204(sp)
47406c0c:	8fb004b0 	lw	s0,1200(sp)
47406c10:	00601021 	move	v0,v1
47406c14:	03e00008 	jr	ra
47406c18:	27bd04c8 	addiu	sp,sp,1224
47406c1c:	0dd04202 	jal	47410808 <__errno>
47406c20:	3c144741 	lui	s4,0x4741
47406c24:	0dd041ff 	jal	474107fc <getpid>
47406c28:	00408021 	move	s0,v0
47406c2c:	3c0a4741 	lui	t2,0x4741
47406c30:	3c094741 	lui	t1,0x4741
47406c34:	8e050000 	lw	a1,0(s0)
47406c38:	25443ee8 	addiu	a0,t2,16104
47406c3c:	00403021 	move	a2,v0
47406c40:	25273b94 	addiu	a3,t1,15252
47406c44:	240303fa 	li	v1,1018
47406c48:	26922168 	addiu	s2,s4,8552
47406c4c:	afa30010 	sw	v1,16(sp)
47406c50:	afb20014 	sw	s2,20(sp)
47406c54:	0dd046c7 	jal	47411b1c <printf>
47406c58:	afb30018 	sw	s3,24(sp)
47406c5c:	00001821 	move	v1,zero
47406c60:	8fbf04c4 	lw	ra,1220(sp)
47406c64:	8fb404c0 	lw	s4,1216(sp)
47406c68:	8fb304bc 	lw	s3,1212(sp)
47406c6c:	8fb204b8 	lw	s2,1208(sp)
47406c70:	8fb104b4 	lw	s1,1204(sp)
47406c74:	8fb004b0 	lw	s0,1200(sp)
47406c78:	00601021 	move	v0,v1
47406c7c:	03e00008 	jr	ra
47406c80:	27bd04c8 	addiu	sp,sp,1224
47406c84:	0dd04202 	jal	47410808 <__errno>
47406c88:	3c144741 	lui	s4,0x4741
47406c8c:	0dd041ff 	jal	474107fc <getpid>
47406c90:	00408821 	move	s1,v0
47406c94:	3c0f4741 	lui	t7,0x4741
47406c98:	3c0e4741 	lui	t6,0x4741
47406c9c:	8e250000 	lw	a1,0(s1)
47406ca0:	25e43c6c 	addiu	a0,t7,15468
47406ca4:	00403021 	move	a2,v0
47406ca8:	25c73b94 	addiu	a3,t6,15252
47406cac:	1000ffe6 	b	47406c48 <send_async_msg_to_global_mq+0x15c>
47406cb0:	2403040d 	li	v1,1037
47406cb4:	0dd04202 	jal	47410808 <__errno>
47406cb8:	00000000 	nop
47406cbc:	0dd041ff 	jal	474107fc <getpid>
47406cc0:	00408021 	move	s0,v0
47406cc4:	8e050000 	lw	a1,0(s0)
47406cc8:	3c034741 	lui	v1,0x4741
47406ccc:	3c194741 	lui	t9,0x4741
47406cd0:	3c044741 	lui	a0,0x4741
47406cd4:	24673b94 	addiu	a3,v1,15252
47406cd8:	241f0413 	li	ra,1043
47406cdc:	27382168 	addiu	t8,t9,8552
47406ce0:	24843ea4 	addiu	a0,a0,16036
47406ce4:	00403021 	move	a2,v0
47406ce8:	afbf0010 	sw	ra,16(sp)
47406cec:	afb80014 	sw	t8,20(sp)
47406cf0:	0dd046c7 	jal	47411b1c <printf>
47406cf4:	afb30018 	sw	s3,24(sp)
47406cf8:	0dd04208 	jal	47410820 <mq_close>
47406cfc:	02202021 	move	a0,s1
47406d00:	1000ffd7 	b	47406c60 <send_async_msg_to_global_mq+0x174>
47406d04:	00001821 	move	v1,zero

47406d08 <reply_sync_msg>:
47406d08:	27bdffc0 	addiu	sp,sp,-64
47406d0c:	afb00020 	sw	s0,32(sp)
47406d10:	afbf0038 	sw	ra,56(sp)
47406d14:	afb50034 	sw	s5,52(sp)
47406d18:	afb40030 	sw	s4,48(sp)
47406d1c:	afb3002c 	sw	s3,44(sp)
47406d20:	afb20028 	sw	s2,40(sp)
47406d24:	afb10024 	sw	s1,36(sp)
47406d28:	0dd0056a 	jal	474015a8 <is_applib_inited>
47406d2c:	00808021 	move	s0,a0
47406d30:	10400005 	beqz	v0,47406d48 <reply_sync_msg+0x40>
47406d34:	00001821 	move	v1,zero
47406d38:	3c134742 	lui	s3,0x4742
47406d3c:	8e628918 	lw	v0,-30440(s3)
47406d40:	5440000b 	bnezl	v0,47406d70 <reply_sync_msg+0x68>
47406d44:	3c034742 	lui	v1,0x4742
47406d48:	8fbf0038 	lw	ra,56(sp)
47406d4c:	8fb50034 	lw	s5,52(sp)
47406d50:	8fb40030 	lw	s4,48(sp)
47406d54:	8fb3002c 	lw	s3,44(sp)
47406d58:	8fb20028 	lw	s2,40(sp)
47406d5c:	8fb10024 	lw	s1,36(sp)
47406d60:	8fb00020 	lw	s0,32(sp)
47406d64:	00601021 	move	v0,v1
47406d68:	03e00008 	jr	ra
47406d6c:	27bd0040 	addiu	sp,sp,64
47406d70:	24728968 	addiu	s2,v1,-30360
47406d74:	02402021 	move	a0,s2
47406d78:	0dd04223 	jal	4741088c <sem_open>
47406d7c:	00002821 	move	a1,zero
47406d80:	2414ffff 	li	s4,-1
47406d84:	10540057 	beq	v0,s4,47406ee4 <reply_sync_msg+0x1dc>
47406d88:	00408821 	move	s1,v0
47406d8c:	12000019 	beqz	s0,47406df4 <reply_sync_msg+0xec>
47406d90:	3c044742 	lui	a0,0x4742
47406d94:	249589a8 	addiu	s5,a0,-30296
47406d98:	02a02021 	move	a0,s5
47406d9c:	24050002 	li	a1,2
47406da0:	0dd0421d 	jal	47410874 <shm_open>
47406da4:	240601b6 	li	a2,438
47406da8:	04400022 	bltz	v0,47406e34 <reply_sync_msg+0x12c>
47406dac:	00409021 	move	s2,v0
47406db0:	00006821 	move	t5,zero
47406db4:	00006021 	move	t4,zero
47406db8:	00002021 	move	a0,zero
47406dbc:	24050404 	li	a1,1028
47406dc0:	24060003 	li	a2,3
47406dc4:	24070001 	li	a3,1
47406dc8:	afa20010 	sw	v0,16(sp)
47406dcc:	afad0018 	sw	t5,24(sp)
47406dd0:	0dd046dc 	jal	47411b70 <sys_mmap>
47406dd4:	afac001c 	sw	t4,28(sp)
47406dd8:	1054002e 	beq	v0,s4,47406e94 <reply_sync_msg+0x18c>
47406ddc:	02002821 	move	a1,s0
47406de0:	00402021 	move	a0,v0
47406de4:	0dd04570 	jal	474115c0 <memcpy>
47406de8:	24060404 	li	a2,1028
47406dec:	0dd0422c 	jal	474108b0 <close>
47406df0:	02402021 	move	a0,s2
47406df4:	0dd041fc 	jal	474107f0 <sem_post>
47406df8:	02202021 	move	a0,s1
47406dfc:	0dd041ea 	jal	474107a8 <sem_close>
47406e00:	02202021 	move	a0,s1
47406e04:	ae608918 	sw	zero,-30440(s3)
47406e08:	24030001 	li	v1,1
47406e0c:	8fbf0038 	lw	ra,56(sp)
47406e10:	8fb50034 	lw	s5,52(sp)
47406e14:	8fb40030 	lw	s4,48(sp)
47406e18:	8fb3002c 	lw	s3,44(sp)
47406e1c:	8fb20028 	lw	s2,40(sp)
47406e20:	8fb10024 	lw	s1,36(sp)
47406e24:	8fb00020 	lw	s0,32(sp)
47406e28:	00601021 	move	v0,v1
47406e2c:	03e00008 	jr	ra
47406e30:	27bd0040 	addiu	sp,sp,64
47406e34:	0dd04202 	jal	47410808 <__errno>
47406e38:	00000000 	nop
47406e3c:	0dd041ff 	jal	474107fc <getpid>
47406e40:	00408021 	move	s0,v0
47406e44:	8e050000 	lw	a1,0(s0)
47406e48:	3c074741 	lui	a3,0x4741
47406e4c:	3c0b4741 	lui	t3,0x4741
47406e50:	3c094741 	lui	t1,0x4741
47406e54:	240a0458 	li	t2,1112
47406e58:	25282184 	addiu	t0,t1,8580
47406e5c:	00403021 	move	a2,v0
47406e60:	24e73b94 	addiu	a3,a3,15252
47406e64:	25643be0 	addiu	a0,t3,15328
47406e68:	afaa0010 	sw	t2,16(sp)
47406e6c:	afa80014 	sw	t0,20(sp)
47406e70:	0dd046c7 	jal	47411b1c <printf>
47406e74:	afb50018 	sw	s5,24(sp)
47406e78:	0dd041fc 	jal	474107f0 <sem_post>
47406e7c:	02202021 	move	a0,s1
47406e80:	0dd041ea 	jal	474107a8 <sem_close>
47406e84:	02202021 	move	a0,s1
47406e88:	00001821 	move	v1,zero
47406e8c:	1000ffae 	b	47406d48 <reply_sync_msg+0x40>
47406e90:	ae608918 	sw	zero,-30440(s3)
47406e94:	0dd04202 	jal	47410808 <__errno>
47406e98:	24140469 	li	s4,1129
47406e9c:	0dd041ff 	jal	474107fc <getpid>
47406ea0:	00408021 	move	s0,v0
47406ea4:	8e050000 	lw	a1,0(s0)
47406ea8:	3c194741 	lui	t9,0x4741
47406eac:	3c184741 	lui	t8,0x4741
47406eb0:	3c0f4741 	lui	t7,0x4741
47406eb4:	27042a60 	addiu	a0,t8,10848
47406eb8:	25ee2184 	addiu	t6,t7,8580
47406ebc:	00403021 	move	a2,v0
47406ec0:	27273b94 	addiu	a3,t9,15252
47406ec4:	afb40010 	sw	s4,16(sp)
47406ec8:	afae0014 	sw	t6,20(sp)
47406ecc:	0dd046c7 	jal	47411b1c <printf>
47406ed0:	afb50018 	sw	s5,24(sp)
47406ed4:	0dd0422c 	jal	474108b0 <close>
47406ed8:	02402021 	move	a0,s2
47406edc:	1000ffe6 	b	47406e78 <reply_sync_msg+0x170>
47406ee0:	00000000 	nop
47406ee4:	0dd04202 	jal	47410808 <__errno>
47406ee8:	3c154741 	lui	s5,0x4741
47406eec:	0dd041ff 	jal	474107fc <getpid>
47406ef0:	0040a021 	move	s4,v0
47406ef4:	3c064741 	lui	a2,0x4741
47406ef8:	8e850000 	lw	a1,0(s4)
47406efc:	24c43c24 	addiu	a0,a2,15396
47406f00:	00403021 	move	a2,v0
47406f04:	3c024741 	lui	v0,0x4741
47406f08:	241f047b 	li	ra,1147
47406f0c:	24473b94 	addiu	a3,v0,15252
47406f10:	26b12184 	addiu	s1,s5,8580
47406f14:	afbf0010 	sw	ra,16(sp)
47406f18:	afb10014 	sw	s1,20(sp)
47406f1c:	0dd046c7 	jal	47411b1c <printf>
47406f20:	afb20018 	sw	s2,24(sp)
47406f24:	24030001 	li	v1,1
47406f28:	1000ffb8 	b	47406e0c <reply_sync_msg+0x104>
47406f2c:	ae608918 	sw	zero,-30440(s3)

47406f30 <dispatch_msg>:
47406f30:	27bdfbe0 	addiu	sp,sp,-1056
47406f34:	afb00418 	sw	s0,1048(sp)
47406f38:	afbf041c 	sw	ra,1052(sp)
47406f3c:	0dd0056a 	jal	474015a8 <is_applib_inited>
47406f40:	00808021 	move	s0,a0
47406f44:	1040000b 	beqz	v0,47406f74 <dispatch_msg+0x44>
47406f48:	8fbf041c 	lw	ra,1052(sp)
47406f4c:	3c024742 	lui	v0,0x4742
47406f50:	8c428914 	lw	v0,-30444(v0)
47406f54:	1440000a 	bnez	v0,47406f80 <dispatch_msg+0x50>
47406f58:	02002021 	move	a0,s0
47406f5c:	3c044742 	lui	a0,0x4742
47406f60:	8c838918 	lw	v1,-30440(a0)
47406f64:	24050001 	li	a1,1
47406f68:	1065000c 	beq	v1,a1,47406f9c <dispatch_msg+0x6c>
47406f6c:	27a40010 	addiu	a0,sp,16
47406f70:	8fbf041c 	lw	ra,1052(sp)
47406f74:	8fb00418 	lw	s0,1048(sp)
47406f78:	03e00008 	jr	ra
47406f7c:	27bd0420 	addiu	sp,sp,1056
47406f80:	0040f809 	jalr	v0
47406f84:	00000000 	nop
47406f88:	3c044742 	lui	a0,0x4742
47406f8c:	8c838918 	lw	v1,-30440(a0)
47406f90:	24050001 	li	a1,1
47406f94:	1465fff6 	bne	v1,a1,47406f70 <dispatch_msg+0x40>
47406f98:	27a40010 	addiu	a0,sp,16
47406f9c:	0dd01b42 	jal	47406d08 <reply_sync_msg>
47406fa0:	afa00010 	sw	zero,16(sp)
47406fa4:	8fbf041c 	lw	ra,1052(sp)
47406fa8:	8fb00418 	lw	s0,1048(sp)
47406fac:	03e00008 	jr	ra
47406fb0:	27bd0420 	addiu	sp,sp,1056

47406fb4 <register_sys_dispatcher>:
47406fb4:	27bdffe8 	addiu	sp,sp,-24
47406fb8:	afb00010 	sw	s0,16(sp)
47406fbc:	afbf0014 	sw	ra,20(sp)
47406fc0:	0dd0056a 	jal	474015a8 <is_applib_inited>
47406fc4:	00808021 	move	s0,a0
47406fc8:	10400004 	beqz	v0,47406fdc <register_sys_dispatcher+0x28>
47406fcc:	00001821 	move	v1,zero
47406fd0:	3c024742 	lui	v0,0x4742
47406fd4:	ac508914 	sw	s0,-30444(v0)
47406fd8:	24030001 	li	v1,1
47406fdc:	8fbf0014 	lw	ra,20(sp)
47406fe0:	8fb00010 	lw	s0,16(sp)
47406fe4:	00601021 	move	v0,v1
47406fe8:	03e00008 	jr	ra
47406fec:	27bd0018 	addiu	sp,sp,24

47406ff0 <get_sys_dispatcher>:
47406ff0:	27bdffe8 	addiu	sp,sp,-24
47406ff4:	afbf0010 	sw	ra,16(sp)
47406ff8:	0dd0056a 	jal	474015a8 <is_applib_inited>
47406ffc:	00000000 	nop
47407000:	10400003 	beqz	v0,47407010 <get_sys_dispatcher+0x20>
47407004:	00001821 	move	v1,zero
47407008:	3c024742 	lui	v0,0x4742
4740700c:	8c438914 	lw	v1,-30444(v0)
47407010:	8fbf0010 	lw	ra,16(sp)
47407014:	00601021 	move	v0,v1
47407018:	03e00008 	jr	ra
4740701c:	27bd0018 	addiu	sp,sp,24

47407020 <exit_msg_loop>:
47407020:	27bdffe8 	addiu	sp,sp,-24
47407024:	afbf0010 	sw	ra,16(sp)
47407028:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740702c:	00000000 	nop
47407030:	10400008 	beqz	v0,47407054 <exit_msg_loop+0x34>
47407034:	8fbf0010 	lw	ra,16(sp)
47407038:	3c024742 	lui	v0,0x4742
4740703c:	8c4385f0 	lw	v1,-31248(v0)
47407040:	8c640068 	lw	a0,104(v1)
47407044:	10800005 	beqz	a0,4740705c <exit_msg_loop+0x3c>
47407048:	3c054741 	lui	a1,0x4741
4740704c:	aca0702c 	sw	zero,28716(a1)
47407050:	8fbf0010 	lw	ra,16(sp)
47407054:	03e00008 	jr	ra
47407058:	27bd0018 	addiu	sp,sp,24
4740705c:	0dd04668 	jal	474119a0 <gui_screen_update>
47407060:	00000000 	nop
47407064:	3c054741 	lui	a1,0x4741
47407068:	1000fff9 	b	47407050 <exit_msg_loop+0x30>
4740706c:	aca0702c 	sw	zero,28716(a1)

47407070 <_close_msg_queue>:
47407070:	27bdf540 	addiu	sp,sp,-2752
47407074:	afb10ab4 	sw	s1,2740(sp)
47407078:	afbf0ab8 	sw	ra,2744(sp)
4740707c:	afb00ab0 	sw	s0,2736(sp)
47407080:	3c114742 	lui	s1,0x4742
47407084:	8e2985f0 	lw	t1,-31248(s1)
47407088:	27a70020 	addiu	a3,sp,32
4740708c:	01203021 	move	a2,t1
47407090:	25280a80 	addiu	t0,t1,2688
47407094:	8cc20000 	lw	v0,0(a2)
47407098:	8cc30004 	lw	v1,4(a2)
4740709c:	8cc40008 	lw	a0,8(a2)
474070a0:	8cc5000c 	lw	a1,12(a2)
474070a4:	24c60010 	addiu	a2,a2,16
474070a8:	ace20000 	sw	v0,0(a3)
474070ac:	ace30004 	sw	v1,4(a3)
474070b0:	ace40008 	sw	a0,8(a3)
474070b4:	ace5000c 	sw	a1,12(a3)
474070b8:	14c8fff6 	bne	a2,t0,47407094 <_close_msg_queue+0x24>
474070bc:	24e70010 	addiu	a3,a3,16
474070c0:	8ccb0008 	lw	t3,8(a2)
474070c4:	8cca0000 	lw	t2,0(a2)
474070c8:	8cc80004 	lw	t0,4(a2)
474070cc:	aceb0008 	sw	t3,8(a3)
474070d0:	acea0000 	sw	t2,0(a3)
474070d4:	ace80004 	sw	t0,4(a3)
474070d8:	8d240064 	lw	a0,100(t1)
474070dc:	2410ffff 	li	s0,-1
474070e0:	10900008 	beq	a0,s0,47407104 <_close_msg_queue+0x94>
474070e4:	00001021 	move	v0,zero
474070e8:	0dd04208 	jal	47410820 <mq_close>
474070ec:	00000000 	nop
474070f0:	04400009 	bltz	v0,47407118 <_close_msg_queue+0xa8>
474070f4:	27a40020 	addiu	a0,sp,32
474070f8:	0dd0003e 	jal	474000f8 <app_running_list_set_this_app_info>
474070fc:	afb00084 	sw	s0,132(sp)
47407100:	24020001 	li	v0,1
47407104:	8fbf0ab8 	lw	ra,2744(sp)
47407108:	8fb10ab4 	lw	s1,2740(sp)
4740710c:	8fb00ab0 	lw	s0,2736(sp)
47407110:	03e00008 	jr	ra
47407114:	27bd0ac0 	addiu	sp,sp,2752
47407118:	0dd04202 	jal	47410808 <__errno>
4740711c:	00000000 	nop
47407120:	0dd041ff 	jal	474107fc <getpid>
47407124:	00408021 	move	s0,v0
47407128:	8e2f85f0 	lw	t7,-31248(s1)
4740712c:	8e050000 	lw	a1,0(s0)
47407130:	3c064741 	lui	a2,0x4741
47407134:	3c0d4741 	lui	t5,0x4741
47407138:	3c074741 	lui	a3,0x4741
4740713c:	25e90024 	addiu	t1,t7,36
47407140:	24c43ba0 	addiu	a0,a2,15264
47407144:	240e04db 	li	t6,1243
47407148:	25ac2194 	addiu	t4,t5,8596
4740714c:	00403021 	move	a2,v0
47407150:	24e73b94 	addiu	a3,a3,15252
47407154:	afae0010 	sw	t6,16(sp)
47407158:	afac0014 	sw	t4,20(sp)
4740715c:	0dd046c7 	jal	47411b1c <printf>
47407160:	afa90018 	sw	t1,24(sp)
47407164:	8fbf0ab8 	lw	ra,2744(sp)
47407168:	8fb10ab4 	lw	s1,2740(sp)
4740716c:	8fb00ab0 	lw	s0,2736(sp)
47407170:	00001021 	move	v0,zero
47407174:	03e00008 	jr	ra
47407178:	27bd0ac0 	addiu	sp,sp,2752

4740717c <_deinit_sync_msg_reply_shm>:
4740717c:	27bdffe8 	addiu	sp,sp,-24
47407180:	3c024742 	lui	v0,0x4742
47407184:	afb00010 	sw	s0,16(sp)
47407188:	2450891c 	addiu	s0,v0,-30436
4740718c:	8e030040 	lw	v1,64(s0)
47407190:	afbf0014 	sw	ra,20(sp)
47407194:	18600009 	blez	v1,474071bc <_deinit_sync_msg_reply_shm+0x40>
47407198:	24050404 	li	a1,1028
4740719c:	0dd046df 	jal	47411b7c <sys_munmap>
474071a0:	8e040044 	lw	a0,68(s0)
474071a4:	0dd0422c 	jal	474108b0 <close>
474071a8:	8e040040 	lw	a0,64(s0)
474071ac:	2405ffff 	li	a1,-1
474071b0:	02002021 	move	a0,s0
474071b4:	0dd04220 	jal	47410880 <shm_unlink>
474071b8:	ae050040 	sw	a1,64(s0)
474071bc:	ae000044 	sw	zero,68(s0)
474071c0:	8fbf0014 	lw	ra,20(sp)
474071c4:	8fb00010 	lw	s0,16(sp)
474071c8:	24020001 	li	v0,1
474071cc:	03e00008 	jr	ra
474071d0:	27bd0018 	addiu	sp,sp,24

474071d4 <applib_quit>:
474071d4:	27bdffe8 	addiu	sp,sp,-24
474071d8:	afb00010 	sw	s0,16(sp)
474071dc:	afbf0014 	sw	ra,20(sp)
474071e0:	3c104742 	lui	s0,0x4742
474071e4:	8e0285ec 	lw	v0,-31252(s0)
474071e8:	14400006 	bnez	v0,47407204 <applib_quit+0x30>
474071ec:	00001821 	move	v1,zero
474071f0:	8fbf0014 	lw	ra,20(sp)
474071f4:	8fb00010 	lw	s0,16(sp)
474071f8:	00601021 	move	v0,v1
474071fc:	03e00008 	jr	ra
47407200:	27bd0018 	addiu	sp,sp,24
47407204:	0dd01c1c 	jal	47407070 <_close_msg_queue>
47407208:	00000000 	nop
4740720c:	0dd0163b 	jal	474058ec <disconnect_all_global_msg_queue>
47407210:	00000000 	nop
47407214:	0dd016a2 	jal	47405a88 <unregister_sys_dispatcher>
47407218:	00000000 	nop
4740721c:	0dd002af 	jal	47400abc <kill_timers>
47407220:	00000000 	nop
47407224:	0dd002c1 	jal	47400b04 <kill_inner_timers>
47407228:	00000000 	nop
4740722c:	0dd00542 	jal	47401508 <delete_timers>
47407230:	00000000 	nop
47407234:	0dd00526 	jal	47401498 <delete_inner_timers>
47407238:	00000000 	nop
4740723c:	0dd039d4 	jal	4740e750 <sys_close_rtc_dev>
47407240:	00000000 	nop
47407244:	0dd0022b 	jal	474008ac <app_running_list_deinit>
47407248:	00000000 	nop
4740724c:	3c034742 	lui	v1,0x4742
47407250:	0dd01c5f 	jal	4740717c <_deinit_sync_msg_reply_shm>
47407254:	ac6085f0 	sw	zero,-31248(v1)
47407258:	3c044742 	lui	a0,0x4742
4740725c:	0dd041f3 	jal	474107cc <sem_destroy>
47407260:	24848df0 	addiu	a0,a0,-29200
47407264:	0dd00865 	jal	47402194 <applib_dir_cfg_deinit>
47407268:	00000000 	nop
4740726c:	0dd01629 	jal	474058a4 <_deinit_global_mq_manage_shm>
47407270:	00000000 	nop
47407274:	ae0085ec 	sw	zero,-31252(s0)
47407278:	24030001 	li	v1,1
4740727c:	8fbf0014 	lw	ra,20(sp)
47407280:	8fb00010 	lw	s0,16(sp)
47407284:	00601021 	move	v0,v1
47407288:	03e00008 	jr	ra
4740728c:	27bd0018 	addiu	sp,sp,24

47407290 <applib_init>:
47407290:	27bdea98 	addiu	sp,sp,-5480
47407294:	afb5155c 	sw	s5,5468(sp)
47407298:	afb1154c 	sw	s1,5452(sp)
4740729c:	afb01548 	sw	s0,5448(sp)
474072a0:	afbf1560 	sw	ra,5472(sp)
474072a4:	afb41558 	sw	s4,5464(sp)
474072a8:	afb31554 	sw	s3,5460(sp)
474072ac:	afb21550 	sw	s2,5456(sp)
474072b0:	3c154742 	lui	s5,0x4742
474072b4:	8ea385ec 	lw	v1,-31252(s5)
474072b8:	24020001 	li	v0,1
474072bc:	00a08021 	move	s0,a1
474072c0:	00c08821 	move	s1,a2
474072c4:	afa01540 	sw	zero,5440(sp)
474072c8:	1062009e 	beq	v1,v0,47407544 <applib_init+0x2b4>
474072cc:	00002821 	move	a1,zero
474072d0:	1880009d 	blez	a0,47407548 <applib_init+0x2b8>
474072d4:	8fbf1560 	lw	ra,5472(sp)
474072d8:	0dd001b3 	jal	474006cc <app_running_list_init>
474072dc:	00000000 	nop
474072e0:	0dd0005e 	jal	47400178 <app_running_list_get_list>
474072e4:	00000000 	nop
474072e8:	1040012c 	beqz	v0,4740779c <applib_init+0x50c>
474072ec:	00000000 	nop
474072f0:	0dd04182 	jal	47410608 <basename>
474072f4:	8e040000 	lw	a0,0(s0)
474072f8:	0dd00118 	jal	47400460 <app_running_list_get_app_info>
474072fc:	00402021 	move	a0,v0
47407300:	104000ac 	beqz	v0,474075b4 <applib_init+0x324>
47407304:	00408021 	move	s0,v0
47407308:	00403021 	move	a2,v0
4740730c:	27a70020 	addiu	a3,sp,32
47407310:	24480a80 	addiu	t0,v0,2688
47407314:	8cca0000 	lw	t2,0(a2)
47407318:	8cc90004 	lw	t1,4(a2)
4740731c:	8cc40008 	lw	a0,8(a2)
47407320:	8cc5000c 	lw	a1,12(a2)
47407324:	24c60010 	addiu	a2,a2,16
47407328:	acea0000 	sw	t2,0(a3)
4740732c:	ace90004 	sw	t1,4(a3)
47407330:	ace40008 	sw	a0,8(a3)
47407334:	ace5000c 	sw	a1,12(a3)
47407338:	14c8fff6 	bne	a2,t0,47407314 <applib_init+0x84>
4740733c:	24e70010 	addiu	a3,a3,16
47407340:	8ccc0008 	lw	t4,8(a2)
47407344:	8ccb0000 	lw	t3,0(a2)
47407348:	8cc80004 	lw	t0,4(a2)
4740734c:	acec0008 	sw	t4,8(a3)
47407350:	aceb0000 	sw	t3,0(a3)
47407354:	0dd041ff 	jal	474107fc <getpid>
47407358:	ace80004 	sw	t0,4(a3)
4740735c:	26040004 	addiu	a0,s0,4
47407360:	27a50020 	addiu	a1,sp,32
47407364:	afb10088 	sw	s1,136(sp)
47407368:	0dd000f5 	jal	474003d4 <app_running_list_set_app_info>
4740736c:	afa20020 	sw	v0,32(sp)
47407370:	0dd00029 	jal	474000a4 <app_running_list_get_this_app_info>
47407374:	3c114742 	lui	s1,0x4742
47407378:	24440024 	addiu	a0,v0,36
4740737c:	24054000 	li	a1,16384
47407380:	0dd04205 	jal	47410814 <mq_open>
47407384:	ae2285f0 	sw	v0,-31248(s1)
47407388:	2406ffff 	li	a2,-1
4740738c:	10460077 	beq	v0,a2,4740756c <applib_init+0x2dc>
47407390:	00404821 	move	t1,v0
47407394:	8e2685f0 	lw	a2,-31248(s1)
47407398:	27aa0ab0 	addiu	t2,sp,2736
4740739c:	01403821 	move	a3,t2
474073a0:	24c80a80 	addiu	t0,a2,2688
474073a4:	8cdf0000 	lw	ra,0(a2)
474073a8:	8cd90004 	lw	t9,4(a2)
474073ac:	8cd80008 	lw	t8,8(a2)
474073b0:	8cd4000c 	lw	s4,12(a2)
474073b4:	24c60010 	addiu	a2,a2,16
474073b8:	acff0000 	sw	ra,0(a3)
474073bc:	acf90004 	sw	t9,4(a3)
474073c0:	acf80008 	sw	t8,8(a3)
474073c4:	acf4000c 	sw	s4,12(a3)
474073c8:	14c8fff6 	bne	a2,t0,474073a4 <applib_init+0x114>
474073cc:	24e70010 	addiu	a3,a3,16
474073d0:	8ccc0008 	lw	t4,8(a2)
474073d4:	8ccb0000 	lw	t3,0(a2)
474073d8:	8cc80004 	lw	t0,4(a2)
474073dc:	01402021 	move	a0,t2
474073e0:	acec0008 	sw	t4,8(a3)
474073e4:	aceb0000 	sw	t3,0(a3)
474073e8:	ace80004 	sw	t0,4(a3)
474073ec:	0dd0003e 	jal	474000f8 <app_running_list_set_this_app_info>
474073f0:	afa90b14 	sw	t1,2836(sp)
474073f4:	8e2385f0 	lw	v1,-31248(s1)
474073f8:	3c054742 	lui	a1,0x4742
474073fc:	24b2891c 	addiu	s2,a1,-30436
47407400:	3c024741 	lui	v0,0x4741
47407404:	24660004 	addiu	a2,v1,4
47407408:	24453f20 	addiu	a1,v0,16160
4740740c:	0dd04252 	jal	47410948 <sprintf>
47407410:	02402021 	move	a0,s2
47407414:	02402021 	move	a0,s2
47407418:	24050002 	li	a1,2
4740741c:	0dd0421d 	jal	47410874 <shm_open>
47407420:	240601b6 	li	a2,438
47407424:	04400091 	bltz	v0,4740766c <applib_init+0x3dc>
47407428:	00408821 	move	s1,v0
4740742c:	00007821 	move	t7,zero
47407430:	00007021 	move	t6,zero
47407434:	00002021 	move	a0,zero
47407438:	24050404 	li	a1,1028
4740743c:	24060003 	li	a2,3
47407440:	24070001 	li	a3,1
47407444:	afb10010 	sw	s1,16(sp)
47407448:	afaf0018 	sw	t7,24(sp)
4740744c:	afae001c 	sw	t6,28(sp)
47407450:	0dd046dc 	jal	47411b70 <sys_mmap>
47407454:	2410ffff 	li	s0,-1
47407458:	105000aa 	beq	v0,s0,47407704 <applib_init+0x474>
4740745c:	3c1f4741 	lui	ra,0x4741
47407460:	27f43f34 	addiu	s4,ra,16180
47407464:	ae510040 	sw	s1,64(s2)
47407468:	02802021 	move	a0,s4
4740746c:	24050002 	li	a1,2
47407470:	240601b6 	li	a2,438
47407474:	0dd0421d 	jal	47410874 <shm_open>
47407478:	ae420044 	sw	v0,68(s2)
4740747c:	00408821 	move	s1,v0
47407480:	044000b6 	bltz	v0,4740775c <applib_init+0x4cc>
47407484:	00009821 	move	s3,zero
47407488:	24050820 	li	a1,2080
4740748c:	00006021 	move	t4,zero
47407490:	00005821 	move	t3,zero
47407494:	00002021 	move	a0,zero
47407498:	24060003 	li	a2,3
4740749c:	24070001 	li	a3,1
474074a0:	afb10010 	sw	s1,16(sp)
474074a4:	afac0018 	sw	t4,24(sp)
474074a8:	0dd046dc 	jal	47411b70 <sys_mmap>
474074ac:	afab001c 	sw	t3,28(sp)
474074b0:	2405ffff 	li	a1,-1
474074b4:	104500ec 	beq	v0,a1,47407868 <applib_init+0x5d8>
474074b8:	00409021 	move	s2,v0
474074bc:	3c184741 	lui	t8,0x4741
474074c0:	3c144742 	lui	s4,0x4742
474074c4:	24100001 	li	s0,1
474074c8:	af117030 	sw	s1,28720(t8)
474074cc:	127000b9 	beq	s3,s0,474077b4 <applib_init+0x524>
474074d0:	ae828910 	sw	v0,-30448(s4)
474074d4:	0dd0056e 	jal	474015b8 <applib_dir_cfg_init>
474074d8:	00000000 	nop
474074dc:	10400070 	beqz	v0,474076a0 <applib_init+0x410>
474074e0:	3c074741 	lui	a3,0x4741
474074e4:	24e43f4c 	addiu	a0,a3,16204
474074e8:	24050001 	li	a1,1
474074ec:	0dd046e2 	jal	47411b88 <dlopen>
474074f0:	aeb085ec 	sw	s0,-31252(s5)
474074f4:	104000b5 	beqz	v0,474077cc <applib_init+0x53c>
474074f8:	00408821 	move	s1,v0
474074fc:	3c194741 	lui	t9,0x4741
47407500:	27243f58 	addiu	a0,t9,16216
47407504:	27a51540 	addiu	a1,sp,5440
47407508:	0dd046b8 	jal	47411ae0 <get_config>
4740750c:	24060004 	li	a2,4
47407510:	04400044 	bltz	v0,47407624 <applib_init+0x394>
47407514:	00000000 	nop
47407518:	0dd046e5 	jal	47411b94 <dlclose>
4740751c:	02202021 	move	a0,s1
47407520:	8fa41540 	lw	a0,5440(sp)
47407524:	14800099 	bnez	a0,4740778c <applib_init+0x4fc>
47407528:	00000000 	nop
4740752c:	3c054742 	lui	a1,0x4742
47407530:	24a48df0 	addiu	a0,a1,-29200
47407534:	24060001 	li	a2,1
47407538:	0dd041f0 	jal	474107c0 <sem_init>
4740753c:	00002821 	move	a1,zero
47407540:	24050001 	li	a1,1
47407544:	8fbf1560 	lw	ra,5472(sp)
47407548:	8fb5155c 	lw	s5,5468(sp)
4740754c:	8fb41558 	lw	s4,5464(sp)
47407550:	8fb31554 	lw	s3,5460(sp)
47407554:	8fb21550 	lw	s2,5456(sp)
47407558:	8fb1154c 	lw	s1,5452(sp)
4740755c:	8fb01548 	lw	s0,5448(sp)
47407560:	00a01021 	move	v0,a1
47407564:	03e00008 	jr	ra
47407568:	27bd1568 	addiu	sp,sp,5480
4740756c:	0dd04202 	jal	47410808 <__errno>
47407570:	241004c4 	li	s0,1220
47407574:	0dd041ff 	jal	474107fc <getpid>
47407578:	00409821 	move	s3,v0
4740757c:	8e3285f0 	lw	s2,-31248(s1)
47407580:	8e650000 	lw	a1,0(s3)
47407584:	3c114741 	lui	s1,0x4741
47407588:	3c074741 	lui	a3,0x4741
4740758c:	3c0f4741 	lui	t7,0x4741
47407590:	264d0024 	addiu	t5,s2,36
47407594:	25ee21b4 	addiu	t6,t7,8628
47407598:	26243c6c 	addiu	a0,s1,15468
4740759c:	00403021 	move	a2,v0
474075a0:	24e73b94 	addiu	a3,a3,15252
474075a4:	afb00010 	sw	s0,16(sp)
474075a8:	afae0014 	sw	t6,20(sp)
474075ac:	0dd046c7 	jal	47411b1c <printf>
474075b0:	afad0018 	sw	t5,24(sp)
474075b4:	0dd0022b 	jal	474008ac <app_running_list_deinit>
474075b8:	3c144741 	lui	s4,0x4741
474075bc:	0dd04202 	jal	47410808 <__errno>
474075c0:	00000000 	nop
474075c4:	0dd041ff 	jal	474107fc <getpid>
474075c8:	0040a821 	move	s5,v0
474075cc:	8ea50000 	lw	a1,0(s5)
474075d0:	3c064741 	lui	a2,0x4741
474075d4:	3c0e4741 	lui	t6,0x4741
474075d8:	24c43f68 	addiu	a0,a2,16232
474075dc:	240f01ab 	li	t7,427
474075e0:	25cd21a8 	addiu	t5,t6,8616
474075e4:	00403021 	move	a2,v0
474075e8:	26873b94 	addiu	a3,s4,15252
474075ec:	afaf0010 	sw	t7,16(sp)
474075f0:	0dd046c7 	jal	47411b1c <printf>
474075f4:	afad0014 	sw	t5,20(sp)
474075f8:	00002821 	move	a1,zero
474075fc:	8fbf1560 	lw	ra,5472(sp)
47407600:	8fb5155c 	lw	s5,5468(sp)
47407604:	8fb41558 	lw	s4,5464(sp)
47407608:	8fb31554 	lw	s3,5460(sp)
4740760c:	8fb21550 	lw	s2,5456(sp)
47407610:	8fb1154c 	lw	s1,5452(sp)
47407614:	8fb01548 	lw	s0,5448(sp)
47407618:	00a01021 	move	v0,a1
4740761c:	03e00008 	jr	ra
47407620:	27bd1568 	addiu	sp,sp,5480
47407624:	0dd04202 	jal	47410808 <__errno>
47407628:	3c124741 	lui	s2,0x4741
4740762c:	0dd041ff 	jal	474107fc <getpid>
47407630:	00408021 	move	s0,v0
47407634:	00403021 	move	a2,v0
47407638:	8e050000 	lw	a1,0(s0)
4740763c:	3c084741 	lui	t0,0x4741
47407640:	3c024741 	lui	v0,0x4741
47407644:	24030184 	li	v1,388
47407648:	265f21a8 	addiu	ra,s2,8616
4740764c:	25043fa0 	addiu	a0,t0,16288
47407650:	24473b94 	addiu	a3,v0,15252
47407654:	afa30010 	sw	v1,16(sp)
47407658:	afbf0014 	sw	ra,20(sp)
4740765c:	0dd046c7 	jal	47411b1c <printf>
47407660:	24151388 	li	s5,5000
47407664:	1000ffac 	b	47407518 <applib_init+0x288>
47407668:	afb51540 	sw	s5,5440(sp)
4740766c:	02402021 	move	a0,s2
47407670:	24050202 	li	a1,514
47407674:	0dd0421d 	jal	47410874 <shm_open>
47407678:	240601b6 	li	a2,438
4740767c:	2404ffff 	li	a0,-1
47407680:	10440064 	beq	v0,a0,47407814 <applib_init+0x584>
47407684:	00408821 	move	s1,v0
47407688:	00402021 	move	a0,v0
4740768c:	24060404 	li	a2,1028
47407690:	0dd046d6 	jal	47411b58 <sys_ftruncate>
47407694:	00003821 	move	a3,zero
47407698:	1000ff65 	b	47407430 <applib_init+0x1a0>
4740769c:	00007821 	move	t7,zero
474076a0:	0dd01629 	jal	474058a4 <_deinit_global_mq_manage_shm>
474076a4:	00000000 	nop
474076a8:	0dd01c5f 	jal	4740717c <_deinit_sync_msg_reply_shm>
474076ac:	00000000 	nop
474076b0:	0dd01c1c 	jal	47407070 <_close_msg_queue>
474076b4:	00000000 	nop
474076b8:	0dd0022b 	jal	474008ac <app_running_list_deinit>
474076bc:	3c144741 	lui	s4,0x4741
474076c0:	0dd04202 	jal	47410808 <__errno>
474076c4:	00000000 	nop
474076c8:	0dd041ff 	jal	474107fc <getpid>
474076cc:	0040a821 	move	s5,v0
474076d0:	8ea50000 	lw	a1,0(s5)
474076d4:	3c064741 	lui	a2,0x4741
474076d8:	3c0e4741 	lui	t6,0x4741
474076dc:	24c43f68 	addiu	a0,a2,16232
474076e0:	240f01ab 	li	t7,427
474076e4:	25cd21a8 	addiu	t5,t6,8616
474076e8:	00403021 	move	a2,v0
474076ec:	26873b94 	addiu	a3,s4,15252
474076f0:	afaf0010 	sw	t7,16(sp)
474076f4:	0dd046c7 	jal	47411b1c <printf>
474076f8:	afad0014 	sw	t5,20(sp)
474076fc:	1000ffbf 	b	474075fc <applib_init+0x36c>
47407700:	00002821 	move	a1,zero
47407704:	0dd04202 	jal	47410808 <__errno>
47407708:	3c144741 	lui	s4,0x4741
4740770c:	0dd041ff 	jal	474107fc <getpid>
47407710:	0040a821 	move	s5,v0
47407714:	8ea50000 	lw	a1,0(s5)
47407718:	3c194741 	lui	t9,0x4741
4740771c:	3c074741 	lui	a3,0x4741
47407720:	27242a60 	addiu	a0,t9,10848
47407724:	24180519 	li	t8,1305
47407728:	00403021 	move	a2,v0
4740772c:	24e73b94 	addiu	a3,a3,15252
47407730:	269321c4 	addiu	s3,s4,8644
47407734:	afb80010 	sw	t8,16(sp)
47407738:	afb30014 	sw	s3,20(sp)
4740773c:	0dd046c7 	jal	47411b1c <printf>
47407740:	afb20018 	sw	s2,24(sp)
47407744:	0dd0422c 	jal	474108b0 <close>
47407748:	02202021 	move	a0,s1
4740774c:	0dd01c1c 	jal	47407070 <_close_msg_queue>
47407750:	00000000 	nop
47407754:	1000ffd8 	b	474076b8 <applib_init+0x428>
47407758:	00000000 	nop
4740775c:	02802021 	move	a0,s4
47407760:	24050202 	li	a1,514
47407764:	0dd0421d 	jal	47410874 <shm_open>
47407768:	240601b6 	li	a2,438
4740776c:	10500058 	beq	v0,s0,474078d0 <applib_init+0x640>
47407770:	00408821 	move	s1,v0
47407774:	00402021 	move	a0,v0
47407778:	24060820 	li	a2,2080
4740777c:	0dd046d6 	jal	47411b58 <sys_ftruncate>
47407780:	00003821 	move	a3,zero
47407784:	1000ff40 	b	47407488 <applib_init+0x1f8>
47407788:	24130001 	li	s3,1
4740778c:	0dd021ed 	jal	474087b4 <set_soft_watchdog_timeout>
47407790:	00000000 	nop
47407794:	1000ff66 	b	47407530 <applib_init+0x2a0>
47407798:	3c054742 	lui	a1,0x4742
4740779c:	0dd04182 	jal	47410608 <basename>
474077a0:	8e040000 	lw	a0,0(s0)
474077a4:	0dd014cc 	jal	47405330 <applib_register_app>
474077a8:	00402021 	move	a0,v0
474077ac:	1000fed0 	b	474072f0 <applib_init+0x60>
474077b0:	00000000 	nop
474077b4:	00402021 	move	a0,v0
474077b8:	00002821 	move	a1,zero
474077bc:	0dd045f0 	jal	474117c0 <memset>
474077c0:	24060820 	li	a2,2080
474077c4:	1000ff43 	b	474074d4 <applib_init+0x244>
474077c8:	00000000 	nop
474077cc:	0dd04202 	jal	47410808 <__errno>
474077d0:	24111388 	li	s1,5000
474077d4:	0dd041ff 	jal	474107fc <getpid>
474077d8:	00409821 	move	s3,v0
474077dc:	8e650000 	lw	a1,0(s3)
474077e0:	3c0a4741 	lui	t2,0x4741
474077e4:	3c0c4741 	lui	t4,0x4741
474077e8:	3c044741 	lui	a0,0x4741
474077ec:	2409017d 	li	t1,381
474077f0:	258b21a8 	addiu	t3,t4,8616
474077f4:	24843ff0 	addiu	a0,a0,16368
474077f8:	00403021 	move	a2,v0
474077fc:	25473b94 	addiu	a3,t2,15252
47407800:	afa90010 	sw	t1,16(sp)
47407804:	0dd046c7 	jal	47411b1c <printf>
47407808:	afab0014 	sw	t3,20(sp)
4740780c:	1000ff44 	b	47407520 <applib_init+0x290>
47407810:	afb11540 	sw	s1,5440(sp)
47407814:	0dd04202 	jal	47410808 <__errno>
47407818:	00000000 	nop
4740781c:	0dd041ff 	jal	474107fc <getpid>
47407820:	00408021 	move	s0,v0
47407824:	8e050000 	lw	a1,0(s0)
47407828:	3c0d4741 	lui	t5,0x4741
4740782c:	3c094741 	lui	t1,0x4741
47407830:	3c064741 	lui	a2,0x4741
47407834:	24c42a98 	addiu	a0,a2,10904
47407838:	240a0503 	li	t2,1283
4740783c:	253521c4 	addiu	s5,t1,8644
47407840:	00403021 	move	a2,v0
47407844:	25a73b94 	addiu	a3,t5,15252
47407848:	afaa0010 	sw	t2,16(sp)
4740784c:	afb50014 	sw	s5,20(sp)
47407850:	0dd046c7 	jal	47411b1c <printf>
47407854:	afb20018 	sw	s2,24(sp)
47407858:	0dd01c1c 	jal	47407070 <_close_msg_queue>
4740785c:	00000000 	nop
47407860:	1000ff95 	b	474076b8 <applib_init+0x428>
47407864:	00000000 	nop
47407868:	0dd04202 	jal	47410808 <__errno>
4740786c:	00000000 	nop
47407870:	0dd041ff 	jal	474107fc <getpid>
47407874:	00409821 	move	s3,v0
47407878:	8e650000 	lw	a1,0(s3)
4740787c:	3c0f4741 	lui	t7,0x4741
47407880:	3c0d4741 	lui	t5,0x4741
47407884:	3c064741 	lui	a2,0x4741
47407888:	240e0765 	li	t6,1893
4740788c:	25aa21e0 	addiu	t2,t5,8672
47407890:	24c42a60 	addiu	a0,a2,10848
47407894:	25e73b94 	addiu	a3,t7,15252
47407898:	00403021 	move	a2,v0
4740789c:	afae0010 	sw	t6,16(sp)
474078a0:	afaa0014 	sw	t2,20(sp)
474078a4:	0dd046c7 	jal	47411b1c <printf>
474078a8:	afb40018 	sw	s4,24(sp)
474078ac:	0dd0422c 	jal	474108b0 <close>
474078b0:	02202021 	move	a0,s1
474078b4:	3c094741 	lui	t1,0x4741
474078b8:	3c044742 	lui	a0,0x4742
474078bc:	ad327030 	sw	s2,28720(t1)
474078c0:	0dd01c5f 	jal	4740717c <_deinit_sync_msg_reply_shm>
474078c4:	ac808910 	sw	zero,-30448(a0)
474078c8:	1000ff79 	b	474076b0 <applib_init+0x420>
474078cc:	00000000 	nop
474078d0:	0dd04202 	jal	47410808 <__errno>
474078d4:	3c124741 	lui	s2,0x4741
474078d8:	0dd041ff 	jal	474107fc <getpid>
474078dc:	00408021 	move	s0,v0
474078e0:	00403021 	move	a2,v0
474078e4:	8e050000 	lw	a1,0(s0)
474078e8:	3c084741 	lui	t0,0x4741
474078ec:	3c024741 	lui	v0,0x4741
474078f0:	2403074e 	li	v1,1870
474078f4:	25042a98 	addiu	a0,t0,10904
474078f8:	24473b94 	addiu	a3,v0,15252
474078fc:	265121e0 	addiu	s1,s2,8672
47407900:	afa30010 	sw	v1,16(sp)
47407904:	afb10014 	sw	s1,20(sp)
47407908:	0dd046c7 	jal	47411b1c <printf>
4740790c:	afb40018 	sw	s4,24(sp)
47407910:	0dd01c5f 	jal	4740717c <_deinit_sync_msg_reply_shm>
47407914:	00000000 	nop
47407918:	1000ff65 	b	474076b0 <applib_init+0x420>
4740791c:	00000000 	nop

47407920 <clear_sys_msg_queue>:
47407920:	27bdfb18 	addiu	sp,sp,-1256
47407924:	afb404d8 	sw	s4,1240(sp)
47407928:	afbf04e0 	sw	ra,1248(sp)
4740792c:	afb504dc 	sw	s5,1244(sp)
47407930:	afb304d4 	sw	s3,1236(sp)
47407934:	afb204d0 	sw	s2,1232(sp)
47407938:	afb104cc 	sw	s1,1228(sp)
4740793c:	afb004c8 	sw	s0,1224(sp)
47407940:	0dd0056a 	jal	474015a8 <is_applib_inited>
47407944:	0080a021 	move	s4,a0
47407948:	1440000b 	bnez	v0,47407978 <clear_sys_msg_queue+0x58>
4740794c:	00001821 	move	v1,zero
47407950:	8fbf04e0 	lw	ra,1248(sp)
47407954:	8fb504dc 	lw	s5,1244(sp)
47407958:	8fb404d8 	lw	s4,1240(sp)
4740795c:	8fb304d4 	lw	s3,1236(sp)
47407960:	8fb204d0 	lw	s2,1232(sp)
47407964:	8fb104cc 	lw	s1,1228(sp)
47407968:	8fb004c8 	lw	s0,1224(sp)
4740796c:	00601021 	move	v0,v1
47407970:	03e00008 	jr	ra
47407974:	27bd04e8 	addiu	sp,sp,1256
47407978:	0dd046bb 	jal	47411aec <os_sched_lock>
4740797c:	3c154742 	lui	s5,0x4742
47407980:	8ea485f0 	lw	a0,-31248(s5)
47407984:	24054002 	li	a1,16386
47407988:	0dd04205 	jal	47410814 <mq_open>
4740798c:	24840024 	addiu	a0,a0,36
47407990:	2411ffff 	li	s1,-1
47407994:	10510041 	beq	v0,s1,47407a9c <clear_sys_msg_queue+0x17c>
47407998:	00408021 	move	s0,v0
4740799c:	00402021 	move	a0,v0
474079a0:	0dd04214 	jal	47410850 <mq_getattr>
474079a4:	27a50020 	addiu	a1,sp,32
474079a8:	12910022 	beq	s4,s1,47407a34 <clear_sys_msg_queue+0x114>
474079ac:	8faa002c 	lw	t2,44(sp)
474079b0:	1940005a 	blez	t2,47407b1c <clear_sys_msg_queue+0x1fc>
474079b4:	00009021 	move	s2,zero
474079b8:	27b10030 	addiu	s1,sp,48
474079bc:	1000000d 	b	474079f4 <clear_sys_msg_queue+0xd4>
474079c0:	24130001 	li	s3,1
474079c4:	8fac00b4 	lw	t4,180(sp)
474079c8:	02002021 	move	a0,s0
474079cc:	02202821 	move	a1,s1
474079d0:	2406048c 	li	a2,1164
474079d4:	128c0003 	beq	s4,t4,474079e4 <clear_sys_msg_queue+0xc4>
474079d8:	00003821 	move	a3,zero
474079dc:	0dd0420e 	jal	47410838 <mq_send>
474079e0:	00000000 	nop
474079e4:	8fae002c 	lw	t6,44(sp)
474079e8:	024e682a 	slt	t5,s2,t6
474079ec:	11a0004b 	beqz	t5,47407b1c <clear_sys_msg_queue+0x1fc>
474079f0:	00000000 	nop
474079f4:	02002021 	move	a0,s0
474079f8:	02202821 	move	a1,s1
474079fc:	2406048c 	li	a2,1164
47407a00:	0dd04211 	jal	47410844 <mq_receive>
47407a04:	27a704c0 	addiu	a3,sp,1216
47407a08:	8fab0030 	lw	t3,48(sp)
47407a0c:	26520001 	addiu	s2,s2,1
47407a10:	02002021 	move	a0,s0
47407a14:	02202821 	move	a1,s1
47407a18:	2406048c 	li	a2,1164
47407a1c:	1573ffe9 	bne	t3,s3,474079c4 <clear_sys_msg_queue+0xa4>
47407a20:	00003821 	move	a3,zero
47407a24:	0dd0420e 	jal	47410838 <mq_send>
47407a28:	00000000 	nop
47407a2c:	1000ffe6 	b	474079c8 <clear_sys_msg_queue+0xa8>
47407a30:	8fac00b4 	lw	t4,180(sp)
47407a34:	8fa2002c 	lw	v0,44(sp)
47407a38:	18400038 	blez	v0,47407b1c <clear_sys_msg_queue+0x1fc>
47407a3c:	00008821 	move	s1,zero
47407a40:	27b20030 	addiu	s2,sp,48
47407a44:	10000005 	b	47407a5c <clear_sys_msg_queue+0x13c>
47407a48:	24130001 	li	s3,1
47407a4c:	8fa6002c 	lw	a2,44(sp)
47407a50:	0226282a 	slt	a1,s1,a2
47407a54:	10a00031 	beqz	a1,47407b1c <clear_sys_msg_queue+0x1fc>
47407a58:	00000000 	nop
47407a5c:	02002021 	move	a0,s0
47407a60:	02402821 	move	a1,s2
47407a64:	2406048c 	li	a2,1164
47407a68:	0dd04211 	jal	47410844 <mq_receive>
47407a6c:	27a704c0 	addiu	a3,sp,1216
47407a70:	8fa90030 	lw	t1,48(sp)
47407a74:	26310001 	addiu	s1,s1,1
47407a78:	02002021 	move	a0,s0
47407a7c:	02402821 	move	a1,s2
47407a80:	2406048c 	li	a2,1164
47407a84:	1533fff1 	bne	t1,s3,47407a4c <clear_sys_msg_queue+0x12c>
47407a88:	00003821 	move	a3,zero
47407a8c:	0dd0420e 	jal	47410838 <mq_send>
47407a90:	00000000 	nop
47407a94:	1000ffee 	b	47407a50 <clear_sys_msg_queue+0x130>
47407a98:	8fa6002c 	lw	a2,44(sp)
47407a9c:	0dd04202 	jal	47410808 <__errno>
47407aa0:	00000000 	nop
47407aa4:	0dd041ff 	jal	474107fc <getpid>
47407aa8:	00408021 	move	s0,v0
47407aac:	8ea885f0 	lw	t0,-31248(s5)
47407ab0:	3c034741 	lui	v1,0x4741
47407ab4:	3c074741 	lui	a3,0x4741
47407ab8:	8e050000 	lw	a1,0(s0)
47407abc:	24643c6c 	addiu	a0,v1,15468
47407ac0:	25080024 	addiu	t0,t0,36
47407ac4:	00403021 	move	a2,v0
47407ac8:	24e73b94 	addiu	a3,a3,15252
47407acc:	2403054e 	li	v1,1358
47407ad0:	3c154741 	lui	s5,0x4741
47407ad4:	26b421fc 	addiu	s4,s5,8700
47407ad8:	afa30010 	sw	v1,16(sp)
47407adc:	afb40014 	sw	s4,20(sp)
47407ae0:	0dd046c7 	jal	47411b1c <printf>
47407ae4:	afa80018 	sw	t0,24(sp)
47407ae8:	0dd046be 	jal	47411af8 <os_sched_unlock>
47407aec:	00000000 	nop
47407af0:	00001821 	move	v1,zero
47407af4:	8fbf04e0 	lw	ra,1248(sp)
47407af8:	8fb504dc 	lw	s5,1244(sp)
47407afc:	8fb404d8 	lw	s4,1240(sp)
47407b00:	8fb304d4 	lw	s3,1236(sp)
47407b04:	8fb204d0 	lw	s2,1232(sp)
47407b08:	8fb104cc 	lw	s1,1228(sp)
47407b0c:	8fb004c8 	lw	s0,1224(sp)
47407b10:	00601021 	move	v0,v1
47407b14:	03e00008 	jr	ra
47407b18:	27bd04e8 	addiu	sp,sp,1256
47407b1c:	0dd04208 	jal	47410820 <mq_close>
47407b20:	02002021 	move	a0,s0
47407b24:	0440000e 	bltz	v0,47407b60 <clear_sys_msg_queue+0x240>
47407b28:	00000000 	nop
47407b2c:	0dd046be 	jal	47411af8 <os_sched_unlock>
47407b30:	00000000 	nop
47407b34:	24030001 	li	v1,1
47407b38:	8fbf04e0 	lw	ra,1248(sp)
47407b3c:	8fb504dc 	lw	s5,1244(sp)
47407b40:	8fb404d8 	lw	s4,1240(sp)
47407b44:	8fb304d4 	lw	s3,1236(sp)
47407b48:	8fb204d0 	lw	s2,1232(sp)
47407b4c:	8fb104cc 	lw	s1,1228(sp)
47407b50:	8fb004c8 	lw	s0,1224(sp)
47407b54:	00601021 	move	v0,v1
47407b58:	03e00008 	jr	ra
47407b5c:	27bd04e8 	addiu	sp,sp,1256
47407b60:	0dd04202 	jal	47410808 <__errno>
47407b64:	3c114741 	lui	s1,0x4741
47407b68:	0dd041ff 	jal	474107fc <getpid>
47407b6c:	00409821 	move	s3,v0
47407b70:	8eb285f0 	lw	s2,-31248(s5)
47407b74:	3c0f4741 	lui	t7,0x4741
47407b78:	8e650000 	lw	a1,0(s3)
47407b7c:	26480024 	addiu	t0,s2,36
47407b80:	26243ba0 	addiu	a0,s1,15264
47407b84:	00403021 	move	a2,v0
47407b88:	25e73b94 	addiu	a3,t7,15252
47407b8c:	1000ffd0 	b	47407ad0 <clear_sys_msg_queue+0x1b0>
47407b90:	2403057a 	li	v1,1402

47407b94 <clear_key_msg_queue>:
47407b94:	27bdff98 	addiu	sp,sp,-104
47407b98:	afb40058 	sw	s4,88(sp)
47407b9c:	afb30054 	sw	s3,84(sp)
47407ba0:	afbf0060 	sw	ra,96(sp)
47407ba4:	afb5005c 	sw	s5,92(sp)
47407ba8:	afb20050 	sw	s2,80(sp)
47407bac:	afb1004c 	sw	s1,76(sp)
47407bb0:	afb00048 	sw	s0,72(sp)
47407bb4:	0080a021 	move	s4,a0
47407bb8:	0dd0056a 	jal	474015a8 <is_applib_inited>
47407bbc:	00a09821 	move	s3,a1
47407bc0:	1440000b 	bnez	v0,47407bf0 <clear_key_msg_queue+0x5c>
47407bc4:	00001821 	move	v1,zero
47407bc8:	8fbf0060 	lw	ra,96(sp)
47407bcc:	8fb5005c 	lw	s5,92(sp)
47407bd0:	8fb40058 	lw	s4,88(sp)
47407bd4:	8fb30054 	lw	s3,84(sp)
47407bd8:	8fb20050 	lw	s2,80(sp)
47407bdc:	8fb1004c 	lw	s1,76(sp)
47407be0:	8fb00048 	lw	s0,72(sp)
47407be4:	00601021 	move	v0,v1
47407be8:	03e00008 	jr	ra
47407bec:	27bd0068 	addiu	sp,sp,104
47407bf0:	0dd046bb 	jal	47411aec <os_sched_lock>
47407bf4:	2411ffff 	li	s1,-1
47407bf8:	3c024741 	lui	v0,0x4741
47407bfc:	2455402c 	addiu	s5,v0,16428
47407c00:	02a02021 	move	a0,s5
47407c04:	0dd04205 	jal	47410814 <mq_open>
47407c08:	24054002 	li	a1,16386
47407c0c:	10510065 	beq	v0,s1,47407da4 <clear_key_msg_queue+0x210>
47407c10:	00408021 	move	s0,v0
47407c14:	00402021 	move	a0,v0
47407c18:	0dd04214 	jal	47410850 <mq_getattr>
47407c1c:	27a50020 	addiu	a1,sp,32
47407c20:	12910036 	beq	s4,s1,47407cfc <clear_key_msg_queue+0x168>
47407c24:	8fab002c 	lw	t3,44(sp)
47407c28:	19600023 	blez	t3,47407cb8 <clear_key_msg_queue+0x124>
47407c2c:	00009021 	move	s2,zero
47407c30:	27b10030 	addiu	s1,sp,48
47407c34:	02002021 	move	a0,s0
47407c38:	02202821 	move	a1,s1
47407c3c:	27a70040 	addiu	a3,sp,64
47407c40:	0dd04211 	jal	47410844 <mq_receive>
47407c44:	24060010 	li	a2,16
47407c48:	8fac0030 	lw	t4,48(sp)
47407c4c:	02002021 	move	a0,s0
47407c50:	02202821 	move	a1,s1
47407c54:	24060010 	li	a2,16
47407c58:	15800010 	bnez	t4,47407c9c <clear_key_msg_queue+0x108>
47407c5c:	24070001 	li	a3,1
47407c60:	8fad0034 	lw	t5,52(sp)
47407c64:	02002021 	move	a0,s0
47407c68:	02202821 	move	a1,s1
47407c6c:	11b40003 	beq	t5,s4,47407c7c <clear_key_msg_queue+0xe8>
47407c70:	00000000 	nop
47407c74:	0dd0420e 	jal	47410838 <mq_send>
47407c78:	00000000 	nop
47407c7c:	240effff 	li	t6,-1
47407c80:	126e0008 	beq	s3,t6,47407ca4 <clear_key_msg_queue+0x110>
47407c84:	8faf0038 	lw	t7,56(sp)
47407c88:	02002021 	move	a0,s0
47407c8c:	02202821 	move	a1,s1
47407c90:	24060010 	li	a2,16
47407c94:	126f0003 	beq	s3,t7,47407ca4 <clear_key_msg_queue+0x110>
47407c98:	24070001 	li	a3,1
47407c9c:	0dd0420e 	jal	47410838 <mq_send>
47407ca0:	00000000 	nop
47407ca4:	8fb9002c 	lw	t9,44(sp)
47407ca8:	26520001 	addiu	s2,s2,1
47407cac:	0259c02a 	slt	t8,s2,t9
47407cb0:	1700ffe1 	bnez	t8,47407c38 <clear_key_msg_queue+0xa4>
47407cb4:	02002021 	move	a0,s0
47407cb8:	0dd04208 	jal	47410820 <mq_close>
47407cbc:	02002021 	move	a0,s0
47407cc0:	0440005f 	bltz	v0,47407e40 <clear_key_msg_queue+0x2ac>
47407cc4:	00000000 	nop
47407cc8:	0dd046be 	jal	47411af8 <os_sched_unlock>
47407ccc:	00000000 	nop
47407cd0:	24030001 	li	v1,1
47407cd4:	8fbf0060 	lw	ra,96(sp)
47407cd8:	8fb5005c 	lw	s5,92(sp)
47407cdc:	8fb40058 	lw	s4,88(sp)
47407ce0:	8fb30054 	lw	s3,84(sp)
47407ce4:	8fb20050 	lw	s2,80(sp)
47407ce8:	8fb1004c 	lw	s1,76(sp)
47407cec:	8fb00048 	lw	s0,72(sp)
47407cf0:	00601021 	move	v0,v1
47407cf4:	03e00008 	jr	ra
47407cf8:	27bd0068 	addiu	sp,sp,104
47407cfc:	8fa3002c 	lw	v1,44(sp)
47407d00:	1860ffed 	blez	v1,47407cb8 <clear_key_msg_queue+0x124>
47407d04:	00008821 	move	s1,zero
47407d08:	27b20030 	addiu	s2,sp,48
47407d0c:	2414ffff 	li	s4,-1
47407d10:	02002021 	move	a0,s0
47407d14:	02402821 	move	a1,s2
47407d18:	27a70040 	addiu	a3,sp,64
47407d1c:	0dd04211 	jal	47410844 <mq_receive>
47407d20:	24060010 	li	a2,16
47407d24:	8fa50030 	lw	a1,48(sp)
47407d28:	10a00017 	beqz	a1,47407d88 <clear_key_msg_queue+0x1f4>
47407d2c:	00000000 	nop
47407d30:	1274003a 	beq	s3,s4,47407e1c <clear_key_msg_queue+0x288>
47407d34:	8fa2003c 	lw	v0,60(sp)
47407d38:	02002021 	move	a0,s0
47407d3c:	02402821 	move	a1,s2
47407d40:	24060010 	li	a2,16
47407d44:	24070001 	li	a3,1
47407d48:	10530004 	beq	v0,s3,47407d5c <clear_key_msg_queue+0x1c8>
47407d4c:	8faa002c 	lw	t2,44(sp)
47407d50:	0dd0420e 	jal	47410838 <mq_send>
47407d54:	00000000 	nop
47407d58:	8faa002c 	lw	t2,44(sp)
47407d5c:	26310001 	addiu	s1,s1,1
47407d60:	022a302a 	slt	a2,s1,t2
47407d64:	10c0ffd4 	beqz	a2,47407cb8 <clear_key_msg_queue+0x124>
47407d68:	02402821 	move	a1,s2
47407d6c:	02002021 	move	a0,s0
47407d70:	27a70040 	addiu	a3,sp,64
47407d74:	0dd04211 	jal	47410844 <mq_receive>
47407d78:	24060010 	li	a2,16
47407d7c:	8fa50030 	lw	a1,48(sp)
47407d80:	14a0ffeb 	bnez	a1,47407d30 <clear_key_msg_queue+0x19c>
47407d84:	00000000 	nop
47407d88:	1274fff3 	beq	s3,s4,47407d58 <clear_key_msg_queue+0x1c4>
47407d8c:	8fa20038 	lw	v0,56(sp)
47407d90:	02002021 	move	a0,s0
47407d94:	02402821 	move	a1,s2
47407d98:	24060010 	li	a2,16
47407d9c:	1000ffea 	b	47407d48 <clear_key_msg_queue+0x1b4>
47407da0:	24070001 	li	a3,1
47407da4:	0dd04202 	jal	47410808 <__errno>
47407da8:	00000000 	nop
47407dac:	0dd041ff 	jal	474107fc <getpid>
47407db0:	00408021 	move	s0,v0
47407db4:	3c044741 	lui	a0,0x4741
47407db8:	3c074741 	lui	a3,0x4741
47407dbc:	8e050000 	lw	a1,0(s0)
47407dc0:	24843c6c 	addiu	a0,a0,15468
47407dc4:	00403021 	move	a2,v0
47407dc8:	24e73b94 	addiu	a3,a3,15252
47407dcc:	24030597 	li	v1,1431
47407dd0:	3c1f4741 	lui	ra,0x4741
47407dd4:	27f42210 	addiu	s4,ra,8720
47407dd8:	afa30010 	sw	v1,16(sp)
47407ddc:	afb40014 	sw	s4,20(sp)
47407de0:	0dd046c7 	jal	47411b1c <printf>
47407de4:	afb50018 	sw	s5,24(sp)
47407de8:	0dd046be 	jal	47411af8 <os_sched_unlock>
47407dec:	00000000 	nop
47407df0:	00001821 	move	v1,zero
47407df4:	8fbf0060 	lw	ra,96(sp)
47407df8:	8fb5005c 	lw	s5,92(sp)
47407dfc:	8fb40058 	lw	s4,88(sp)
47407e00:	8fb30054 	lw	s3,84(sp)
47407e04:	8fb20050 	lw	s2,80(sp)
47407e08:	8fb1004c 	lw	s1,76(sp)
47407e0c:	8fb00048 	lw	s0,72(sp)
47407e10:	00601021 	move	v0,v1
47407e14:	03e00008 	jr	ra
47407e18:	27bd0068 	addiu	sp,sp,104
47407e1c:	8fa9003c 	lw	t1,60(sp)
47407e20:	24080002 	li	t0,2
47407e24:	02002021 	move	a0,s0
47407e28:	02402821 	move	a1,s2
47407e2c:	24060010 	li	a2,16
47407e30:	1528ffc7 	bne	t1,t0,47407d50 <clear_key_msg_queue+0x1bc>
47407e34:	24070001 	li	a3,1
47407e38:	1000ffc8 	b	47407d5c <clear_key_msg_queue+0x1c8>
47407e3c:	8faa002c 	lw	t2,44(sp)
47407e40:	0dd04202 	jal	47410808 <__errno>
47407e44:	3c124741 	lui	s2,0x4741
47407e48:	0dd041ff 	jal	474107fc <getpid>
47407e4c:	00409821 	move	s3,v0
47407e50:	3c114741 	lui	s1,0x4741
47407e54:	8e650000 	lw	a1,0(s3)
47407e58:	26443ba0 	addiu	a0,s2,15264
47407e5c:	00403021 	move	a2,v0
47407e60:	26273b94 	addiu	a3,s1,15252
47407e64:	1000ffda 	b	47407dd0 <clear_key_msg_queue+0x23c>
47407e68:	240305ea 	li	v1,1514

47407e6c <enter_background_mode>:
47407e6c:	27bdf558 	addiu	sp,sp,-2728
47407e70:	afbf0aa0 	sw	ra,2720(sp)
47407e74:	3c024742 	lui	v0,0x4742
47407e78:	8c4685f0 	lw	a2,-31248(v0)
47407e7c:	27a70010 	addiu	a3,sp,16
47407e80:	24c80a80 	addiu	t0,a2,2688
47407e84:	8cc90000 	lw	t1,0(a2)
47407e88:	8cc30004 	lw	v1,4(a2)
47407e8c:	8cc40008 	lw	a0,8(a2)
47407e90:	8cc5000c 	lw	a1,12(a2)
47407e94:	24c60010 	addiu	a2,a2,16
47407e98:	ace90000 	sw	t1,0(a3)
47407e9c:	ace30004 	sw	v1,4(a3)
47407ea0:	ace40008 	sw	a0,8(a3)
47407ea4:	ace5000c 	sw	a1,12(a3)
47407ea8:	14c8fff6 	bne	a2,t0,47407e84 <enter_background_mode+0x18>
47407eac:	24e70010 	addiu	a3,a3,16
47407eb0:	8ccb0008 	lw	t3,8(a2)
47407eb4:	8cca0000 	lw	t2,0(a2)
47407eb8:	8cc80004 	lw	t0,4(a2)
47407ebc:	aceb0008 	sw	t3,8(a3)
47407ec0:	acea0000 	sw	t2,0(a3)
47407ec4:	0dd0056a 	jal	474015a8 <is_applib_inited>
47407ec8:	ace80004 	sw	t0,4(a3)
47407ecc:	14400005 	bnez	v0,47407ee4 <enter_background_mode+0x78>
47407ed0:	00001821 	move	v1,zero
47407ed4:	8fbf0aa0 	lw	ra,2720(sp)
47407ed8:	00601021 	move	v0,v1
47407edc:	03e00008 	jr	ra
47407ee0:	27bd0aa8 	addiu	sp,sp,2728
47407ee4:	27a40010 	addiu	a0,sp,16
47407ee8:	24060001 	li	a2,1
47407eec:	0dd0003e 	jal	474000f8 <app_running_list_set_this_app_info>
47407ef0:	afa60078 	sw	a2,120(sp)
47407ef4:	00401821 	move	v1,v0
47407ef8:	8fbf0aa0 	lw	ra,2720(sp)
47407efc:	00601021 	move	v0,v1
47407f00:	03e00008 	jr	ra
47407f04:	27bd0aa8 	addiu	sp,sp,2728

47407f08 <enter_foreground_mode>:
47407f08:	27bdf558 	addiu	sp,sp,-2728
47407f0c:	afbf0aa0 	sw	ra,2720(sp)
47407f10:	3c024742 	lui	v0,0x4742
47407f14:	8c4685f0 	lw	a2,-31248(v0)
47407f18:	27a70010 	addiu	a3,sp,16
47407f1c:	24c80a80 	addiu	t0,a2,2688
47407f20:	8cc90000 	lw	t1,0(a2)
47407f24:	8cc30004 	lw	v1,4(a2)
47407f28:	8cc40008 	lw	a0,8(a2)
47407f2c:	8cc5000c 	lw	a1,12(a2)
47407f30:	24c60010 	addiu	a2,a2,16
47407f34:	ace90000 	sw	t1,0(a3)
47407f38:	ace30004 	sw	v1,4(a3)
47407f3c:	ace40008 	sw	a0,8(a3)
47407f40:	ace5000c 	sw	a1,12(a3)
47407f44:	14c8fff6 	bne	a2,t0,47407f20 <enter_foreground_mode+0x18>
47407f48:	24e70010 	addiu	a3,a3,16
47407f4c:	8ccb0008 	lw	t3,8(a2)
47407f50:	8cca0000 	lw	t2,0(a2)
47407f54:	8cc80004 	lw	t0,4(a2)
47407f58:	aceb0008 	sw	t3,8(a3)
47407f5c:	acea0000 	sw	t2,0(a3)
47407f60:	0dd0056a 	jal	474015a8 <is_applib_inited>
47407f64:	ace80004 	sw	t0,4(a3)
47407f68:	14400005 	bnez	v0,47407f80 <enter_foreground_mode+0x78>
47407f6c:	00001821 	move	v1,zero
47407f70:	8fbf0aa0 	lw	ra,2720(sp)
47407f74:	00601021 	move	v0,v1
47407f78:	03e00008 	jr	ra
47407f7c:	27bd0aa8 	addiu	sp,sp,2728
47407f80:	27a40010 	addiu	a0,sp,16
47407f84:	0dd0003e 	jal	474000f8 <app_running_list_set_this_app_info>
47407f88:	afa00078 	sw	zero,120(sp)
47407f8c:	00401821 	move	v1,v0
47407f90:	8fbf0aa0 	lw	ra,2720(sp)
47407f94:	00601021 	move	v0,v1
47407f98:	03e00008 	jr	ra
47407f9c:	27bd0aa8 	addiu	sp,sp,2728

47407fa0 <create_global_msg_queue>:
47407fa0:	27bdffb8 	addiu	sp,sp,-72
47407fa4:	afb10034 	sw	s1,52(sp)
47407fa8:	afbf0040 	sw	ra,64(sp)
47407fac:	afb3003c 	sw	s3,60(sp)
47407fb0:	afb20038 	sw	s2,56(sp)
47407fb4:	afb00030 	sw	s0,48(sp)
47407fb8:	00808821 	move	s1,a0
47407fbc:	10800005 	beqz	a0,47407fd4 <create_global_msg_queue+0x34>
47407fc0:	00001821 	move	v1,zero
47407fc4:	0dd0056a 	jal	474015a8 <is_applib_inited>
47407fc8:	00000000 	nop
47407fcc:	14400009 	bnez	v0,47407ff4 <create_global_msg_queue+0x54>
47407fd0:	00001821 	move	v1,zero
47407fd4:	8fbf0040 	lw	ra,64(sp)
47407fd8:	8fb3003c 	lw	s3,60(sp)
47407fdc:	8fb20038 	lw	s2,56(sp)
47407fe0:	8fb10034 	lw	s1,52(sp)
47407fe4:	8fb00030 	lw	s0,48(sp)
47407fe8:	00601021 	move	v0,v1
47407fec:	03e00008 	jr	ra
47407ff0:	27bd0048 	addiu	sp,sp,72
47407ff4:	0dd046bb 	jal	47411aec <os_sched_lock>
47407ff8:	00008021 	move	s0,zero
47407ffc:	3c024742 	lui	v0,0x4742
47408000:	8c448910 	lw	a0,-30448(v0)
47408004:	00409821 	move	s3,v0
47408008:	10000005 	b	47408020 <create_global_msg_queue+0x80>
4740800c:	00801821 	move	v1,a0
47408010:	26100001 	addiu	s0,s0,1
47408014:	2a060020 	slti	a2,s0,32
47408018:	10c00007 	beqz	a2,47408038 <create_global_msg_queue+0x98>
4740801c:	00000000 	nop
47408020:	90650000 	lbu	a1,0(v1)
47408024:	14a0fffa 	bnez	a1,47408010 <create_global_msg_queue+0x70>
47408028:	24630001 	addiu	v1,v1,1
4740802c:	2a030020 	slti	v1,s0,32
47408030:	1460001c 	bnez	v1,474080a4 <create_global_msg_queue+0x104>
47408034:	00109180 	sll	s2,s0,0x6
47408038:	0dd04202 	jal	47410808 <__errno>
4740803c:	00000000 	nop
47408040:	0dd041ff 	jal	474107fc <getpid>
47408044:	00408021 	move	s0,v0
47408048:	8e050000 	lw	a1,0(s0)
4740804c:	3c094741 	lui	t1,0x4741
47408050:	3c044741 	lui	a0,0x4741
47408054:	3c074741 	lui	a3,0x4741
47408058:	240a062d 	li	t2,1581
4740805c:	25282224 	addiu	t0,t1,8740
47408060:	248429b4 	addiu	a0,a0,10676
47408064:	00403021 	move	a2,v0
47408068:	24e73b94 	addiu	a3,a3,15252
4740806c:	afaa0010 	sw	t2,16(sp)
47408070:	0dd046c7 	jal	47411b1c <printf>
47408074:	afa80014 	sw	t0,20(sp)
47408078:	0dd046be 	jal	47411af8 <os_sched_unlock>
4740807c:	00000000 	nop
47408080:	00001821 	move	v1,zero
47408084:	8fbf0040 	lw	ra,64(sp)
47408088:	8fb3003c 	lw	s3,60(sp)
4740808c:	8fb20038 	lw	s2,56(sp)
47408090:	8fb10034 	lw	s1,52(sp)
47408094:	8fb00030 	lw	s0,48(sp)
47408098:	00601021 	move	v0,v1
4740809c:	03e00008 	jr	ra
474080a0:	27bd0048 	addiu	sp,sp,72
474080a4:	0244c821 	addu	t9,s2,a0
474080a8:	27240020 	addiu	a0,t9,32
474080ac:	02202821 	move	a1,s1
474080b0:	0dd0453e 	jal	474114f8 <strncpy>
474080b4:	2406003f 	li	a2,63
474080b8:	8e788910 	lw	t8,-30448(s3)
474080bc:	240d0005 	li	t5,5
474080c0:	02588821 	addu	s1,s2,t8
474080c4:	a220005f 	sb	zero,95(s1)
474080c8:	8e6f8910 	lw	t7,-30448(s3)
474080cc:	240c048e 	li	t4,1166
474080d0:	024f7021 	addu	t6,s2,t7
474080d4:	25c40020 	addiu	a0,t6,32
474080d8:	24050a00 	li	a1,2560
474080dc:	240601b6 	li	a2,438
474080e0:	27a70020 	addiu	a3,sp,32
474080e4:	afad0024 	sw	t5,36(sp)
474080e8:	afac0028 	sw	t4,40(sp)
474080ec:	afa00020 	sw	zero,32(sp)
474080f0:	0dd04205 	jal	47410814 <mq_open>
474080f4:	afa0002c 	sw	zero,44(sp)
474080f8:	240bffff 	li	t3,-1
474080fc:	104b000c 	beq	v0,t3,47408130 <create_global_msg_queue+0x190>
47408100:	00402021 	move	a0,v0
47408104:	0dd04208 	jal	47410820 <mq_close>
47408108:	00000000 	nop
4740810c:	04400020 	bltz	v0,47408190 <create_global_msg_queue+0x1f0>
47408110:	00000000 	nop
47408114:	8e648910 	lw	a0,-30448(s3)
47408118:	24070001 	li	a3,1
4740811c:	00902821 	addu	a1,a0,s0
47408120:	0dd046be 	jal	47411af8 <os_sched_unlock>
47408124:	a0a70000 	sb	a3,0(a1)
47408128:	1000ffaa 	b	47407fd4 <create_global_msg_queue+0x34>
4740812c:	24030001 	li	v1,1
47408130:	0dd04202 	jal	47410808 <__errno>
47408134:	00000000 	nop
47408138:	0dd041ff 	jal	474107fc <getpid>
4740813c:	00408021 	move	s0,v0
47408140:	8e668910 	lw	a2,-30448(s3)
47408144:	8e050000 	lw	a1,0(s0)
47408148:	0246f821 	addu	ra,s2,a2
4740814c:	3c134741 	lui	s3,0x4741
47408150:	3c124741 	lui	s2,0x4741
47408154:	27e80020 	addiu	t0,ra,32
47408158:	26643b54 	addiu	a0,s3,15188
4740815c:	00403021 	move	a2,v0
47408160:	26473b94 	addiu	a3,s2,15252
47408164:	2403063f 	li	v1,1599
47408168:	3c0b4741 	lui	t3,0x4741
4740816c:	256a2224 	addiu	t2,t3,8740
47408170:	afa30010 	sw	v1,16(sp)
47408174:	afaa0014 	sw	t2,20(sp)
47408178:	0dd046c7 	jal	47411b1c <printf>
4740817c:	afa80018 	sw	t0,24(sp)
47408180:	0dd046be 	jal	47411af8 <os_sched_unlock>
47408184:	00000000 	nop
47408188:	1000ffbe 	b	47408084 <create_global_msg_queue+0xe4>
4740818c:	00001821 	move	v1,zero
47408190:	0dd04202 	jal	47410808 <__errno>
47408194:	00000000 	nop
47408198:	0dd041ff 	jal	474107fc <getpid>
4740819c:	00408821 	move	s1,v0
474081a0:	8e698910 	lw	t1,-30448(s3)
474081a4:	3c034741 	lui	v1,0x4741
474081a8:	02494021 	addu	t0,s2,t1
474081ac:	00403021 	move	a2,v0
474081b0:	8e250000 	lw	a1,0(s1)
474081b4:	3c024741 	lui	v0,0x4741
474081b8:	24643ba0 	addiu	a0,v1,15264
474081bc:	25080020 	addiu	t0,t0,32
474081c0:	24473b94 	addiu	a3,v0,15252
474081c4:	1000ffe8 	b	47408168 <create_global_msg_queue+0x1c8>
474081c8:	24030647 	li	v1,1607

474081cc <delete_global_msg_queue>:
474081cc:	27bdffc8 	addiu	sp,sp,-56
474081d0:	afb3002c 	sw	s3,44(sp)
474081d4:	afbf0030 	sw	ra,48(sp)
474081d8:	afb20028 	sw	s2,40(sp)
474081dc:	afb10024 	sw	s1,36(sp)
474081e0:	afb00020 	sw	s0,32(sp)
474081e4:	0dd0056a 	jal	474015a8 <is_applib_inited>
474081e8:	00809821 	move	s3,a0
474081ec:	10400007 	beqz	v0,4740820c <delete_global_msg_queue+0x40>
474081f0:	00001821 	move	v1,zero
474081f4:	12600006 	beqz	s3,47408210 <delete_global_msg_queue+0x44>
474081f8:	8fbf0030 	lw	ra,48(sp)
474081fc:	0dd0056a 	jal	474015a8 <is_applib_inited>
47408200:	00000000 	nop
47408204:	14400009 	bnez	v0,4740822c <delete_global_msg_queue+0x60>
47408208:	00001821 	move	v1,zero
4740820c:	8fbf0030 	lw	ra,48(sp)
47408210:	8fb3002c 	lw	s3,44(sp)
47408214:	8fb20028 	lw	s2,40(sp)
47408218:	8fb10024 	lw	s1,36(sp)
4740821c:	8fb00020 	lw	s0,32(sp)
47408220:	00601021 	move	v0,v1
47408224:	03e00008 	jr	ra
47408228:	27bd0038 	addiu	sp,sp,56
4740822c:	0dd046bb 	jal	47411aec <os_sched_lock>
47408230:	00008021 	move	s0,zero
47408234:	3c114742 	lui	s1,0x4742
47408238:	10000005 	b	47408250 <delete_global_msg_queue+0x84>
4740823c:	24120001 	li	s2,1
47408240:	26100001 	addiu	s0,s0,1
47408244:	2a070020 	slti	a3,s0,32
47408248:	10e00010 	beqz	a3,4740828c <delete_global_msg_queue+0xc0>
4740824c:	00000000 	nop
47408250:	8e258910 	lw	a1,-30448(s1)
47408254:	00103180 	sll	a2,s0,0x6
47408258:	00b01021 	addu	v0,a1,s0
4740825c:	90430000 	lbu	v1,0(v0)
47408260:	00c52021 	addu	a0,a2,a1
47408264:	24840020 	addiu	a0,a0,32
47408268:	1472fff5 	bne	v1,s2,47408240 <delete_global_msg_queue+0x74>
4740826c:	02602821 	move	a1,s3
47408270:	0dd044ef 	jal	474113bc <strcmp>
47408274:	00000000 	nop
47408278:	5440fff2 	bnezl	v0,47408244 <delete_global_msg_queue+0x78>
4740827c:	26100001 	addiu	s0,s0,1
47408280:	2a080020 	slti	t0,s0,32
47408284:	15000016 	bnez	t0,474082e0 <delete_global_msg_queue+0x114>
47408288:	8e2f8910 	lw	t7,-30448(s1)
4740828c:	0dd04202 	jal	47410808 <__errno>
47408290:	00000000 	nop
47408294:	0dd041ff 	jal	474107fc <getpid>
47408298:	00408021 	move	s0,v0
4740829c:	8e050000 	lw	a1,0(s0)
474082a0:	3c0d4741 	lui	t5,0x4741
474082a4:	3c0c4741 	lui	t4,0x4741
474082a8:	3c0a4741 	lui	t2,0x4741
474082ac:	240b068a 	li	t3,1674
474082b0:	2549223c 	addiu	t1,t2,8764
474082b4:	25a44048 	addiu	a0,t5,16456
474082b8:	00403021 	move	a2,v0
474082bc:	25873b94 	addiu	a3,t4,15252
474082c0:	afab0010 	sw	t3,16(sp)
474082c4:	afa90014 	sw	t1,20(sp)
474082c8:	0dd046c7 	jal	47411b1c <printf>
474082cc:	afb30018 	sw	s3,24(sp)
474082d0:	0dd046be 	jal	47411af8 <os_sched_unlock>
474082d4:	00000000 	nop
474082d8:	1000ffcc 	b	4740820c <delete_global_msg_queue+0x40>
474082dc:	00001821 	move	v1,zero
474082e0:	00109180 	sll	s2,s0,0x6
474082e4:	024f7021 	addu	t6,s2,t7
474082e8:	0dd0420b 	jal	4741082c <mq_unlink>
474082ec:	25c40020 	addiu	a0,t6,32
474082f0:	04400007 	bltz	v0,47408310 <delete_global_msg_queue+0x144>
474082f4:	3c064742 	lui	a2,0x4742
474082f8:	8cc58910 	lw	a1,-30448(a2)
474082fc:	00b01021 	addu	v0,a1,s0
47408300:	0dd046be 	jal	47411af8 <os_sched_unlock>
47408304:	a0400000 	sb	zero,0(v0)
47408308:	1000ffc0 	b	4740820c <delete_global_msg_queue+0x40>
4740830c:	24030001 	li	v1,1
47408310:	0dd04202 	jal	47410808 <__errno>
47408314:	3c134741 	lui	s3,0x4741
47408318:	0dd041ff 	jal	474107fc <getpid>
4740831c:	00408021 	move	s0,v0
47408320:	8e248910 	lw	a0,-30448(s1)
47408324:	8e050000 	lw	a1,0(s0)
47408328:	02441821 	addu	v1,s2,a0
4740832c:	3c1f4741 	lui	ra,0x4741
47408330:	3c194741 	lui	t9,0x4741
47408334:	24710020 	addiu	s1,v1,32
47408338:	24180691 	li	t8,1681
4740833c:	27e43cac 	addiu	a0,ra,15532
47408340:	00403021 	move	a2,v0
47408344:	27273b94 	addiu	a3,t9,15252
47408348:	2672223c 	addiu	s2,s3,8764
4740834c:	afb80010 	sw	t8,16(sp)
47408350:	afb20014 	sw	s2,20(sp)
47408354:	0dd046c7 	jal	47411b1c <printf>
47408358:	afb10018 	sw	s1,24(sp)
4740835c:	0dd046be 	jal	47411af8 <os_sched_unlock>
47408360:	00000000 	nop
47408364:	1000ffa9 	b	4740820c <delete_global_msg_queue+0x40>
47408368:	00001821 	move	v1,zero

4740836c <_is_connected_to_global_msg_queue>:
4740836c:	27bdffd8 	addiu	sp,sp,-40
47408370:	afb3001c 	sw	s3,28(sp)
47408374:	afb20018 	sw	s2,24(sp)
47408378:	afb10014 	sw	s1,20(sp)
4740837c:	afb00010 	sw	s0,16(sp)
47408380:	00809821 	move	s3,a0
47408384:	00008821 	move	s1,zero
47408388:	3c124742 	lui	s2,0x4742
4740838c:	00008021 	move	s0,zero
47408390:	10000003 	b	474083a0 <_is_connected_to_global_msg_queue+0x34>
47408394:	afbf0020 	sw	ra,32(sp)
47408398:	10600012 	beqz	v1,474083e4 <_is_connected_to_global_msg_queue+0x78>
4740839c:	8fbf0020 	lw	ra,32(sp)
474083a0:	8e4285f0 	lw	v0,-31248(s2)
474083a4:	02602821 	move	a1,s3
474083a8:	02022021 	addu	a0,s0,v0
474083ac:	2484018c 	addiu	a0,a0,396
474083b0:	0dd044ef 	jal	474113bc <strcmp>
474083b4:	26310001 	addiu	s1,s1,1
474083b8:	26100048 	addiu	s0,s0,72
474083bc:	1440fff6 	bnez	v0,47408398 <_is_connected_to_global_msg_queue+0x2c>
474083c0:	2a230020 	slti	v1,s1,32
474083c4:	8fbf0020 	lw	ra,32(sp)
474083c8:	8fb3001c 	lw	s3,28(sp)
474083cc:	8fb20018 	lw	s2,24(sp)
474083d0:	8fb10014 	lw	s1,20(sp)
474083d4:	8fb00010 	lw	s0,16(sp)
474083d8:	24020001 	li	v0,1
474083dc:	03e00008 	jr	ra
474083e0:	27bd0028 	addiu	sp,sp,40
474083e4:	8fb3001c 	lw	s3,28(sp)
474083e8:	8fb20018 	lw	s2,24(sp)
474083ec:	8fb10014 	lw	s1,20(sp)
474083f0:	8fb00010 	lw	s0,16(sp)
474083f4:	00001021 	move	v0,zero
474083f8:	03e00008 	jr	ra
474083fc:	27bd0028 	addiu	sp,sp,40

47408400 <connect_global_msg_queue>:
47408400:	27bdf530 	addiu	sp,sp,-2768
47408404:	afb60ac8 	sw	s6,2760(sp)
47408408:	afb30abc 	sw	s3,2748(sp)
4740840c:	afbf0acc 	sw	ra,2764(sp)
47408410:	00809821 	move	s3,a0
47408414:	afb50ac4 	sw	s5,2756(sp)
47408418:	afb40ac0 	sw	s4,2752(sp)
4740841c:	afb20ab8 	sw	s2,2744(sp)
47408420:	afb10ab4 	sw	s1,2740(sp)
47408424:	afb00ab0 	sw	s0,2736(sp)
47408428:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740842c:	00a0b021 	move	s6,a1
47408430:	1040003a 	beqz	v0,4740851c <connect_global_msg_queue+0x11c>
47408434:	00002021 	move	a0,zero
47408438:	12600039 	beqz	s3,47408520 <connect_global_msg_queue+0x120>
4740843c:	8fbf0acc 	lw	ra,2764(sp)
47408440:	0dd020db 	jal	4740836c <_is_connected_to_global_msg_queue>
47408444:	02602021 	move	a0,s3
47408448:	24030001 	li	v1,1
4740844c:	10430033 	beq	v0,v1,4740851c <connect_global_msg_queue+0x11c>
47408450:	24040001 	li	a0,1
47408454:	3c144742 	lui	s4,0x4742
47408458:	00008021 	move	s0,zero
4740845c:	02809021 	move	s2,s4
47408460:	27b50020 	addiu	s5,sp,32
47408464:	10000003 	b	47408474 <connect_global_msg_queue+0x74>
47408468:	00008821 	move	s1,zero
4740846c:	10600036 	beqz	v1,47408548 <connect_global_msg_queue+0x148>
47408470:	26310048 	addiu	s1,s1,72
47408474:	8e4685f0 	lw	a2,-31248(s2)
47408478:	26100001 	addiu	s0,s0,1
4740847c:	02262821 	addu	a1,s1,a2
47408480:	0dd0451e 	jal	47411478 <strlen>
47408484:	24a4018c 	addiu	a0,a1,396
47408488:	1440fff8 	bnez	v0,4740846c <connect_global_msg_queue+0x6c>
4740848c:	2a030020 	slti	v1,s0,32
47408490:	02602021 	move	a0,s3
47408494:	0dd04205 	jal	47410814 <mq_open>
47408498:	24054000 	li	a1,16384
4740849c:	240affff 	li	t2,-1
474084a0:	104a0046 	beq	v0,t2,474085bc <connect_global_msg_queue+0x1bc>
474084a4:	00409021 	move	s2,v0
474084a8:	8e8785f0 	lw	a3,-31248(s4)
474084ac:	02a04021 	move	t0,s5
474084b0:	24e60a80 	addiu	a2,a3,2688
474084b4:	8cee0000 	lw	t6,0(a3)
474084b8:	8ced0004 	lw	t5,4(a3)
474084bc:	8cec0008 	lw	t4,8(a3)
474084c0:	8ceb000c 	lw	t3,12(a3)
474084c4:	24e70010 	addiu	a3,a3,16
474084c8:	ad0e0000 	sw	t6,0(t0)
474084cc:	ad0d0004 	sw	t5,4(t0)
474084d0:	ad0c0008 	sw	t4,8(t0)
474084d4:	ad0b000c 	sw	t3,12(t0)
474084d8:	14e6fff6 	bne	a3,a2,474084b4 <connect_global_msg_queue+0xb4>
474084dc:	25080010 	addiu	t0,t0,16
474084e0:	8cf80008 	lw	t8,8(a3)
474084e4:	8cef0004 	lw	t7,4(a3)
474084e8:	02b1a021 	addu	s4,s5,s1
474084ec:	8cf10000 	lw	s1,0(a3)
474084f0:	02602821 	move	a1,s3
474084f4:	2684018c 	addiu	a0,s4,396
474084f8:	ad180008 	sw	t8,8(t0)
474084fc:	ad110000 	sw	s1,0(t0)
47408500:	0dd044fa 	jal	474113e8 <strcpy>
47408504:	ad0f0004 	sw	t7,4(t0)
47408508:	02a02021 	move	a0,s5
4740850c:	ae9601d0 	sw	s6,464(s4)
47408510:	0dd0003e 	jal	474000f8 <app_running_list_set_this_app_info>
47408514:	ae9201cc 	sw	s2,460(s4)
47408518:	24040001 	li	a0,1
4740851c:	8fbf0acc 	lw	ra,2764(sp)
47408520:	8fb60ac8 	lw	s6,2760(sp)
47408524:	8fb50ac4 	lw	s5,2756(sp)
47408528:	8fb40ac0 	lw	s4,2752(sp)
4740852c:	8fb30abc 	lw	s3,2748(sp)
47408530:	8fb20ab8 	lw	s2,2744(sp)
47408534:	8fb10ab4 	lw	s1,2740(sp)
47408538:	8fb00ab0 	lw	s0,2736(sp)
4740853c:	00801021 	move	v0,a0
47408540:	03e00008 	jr	ra
47408544:	27bd0ad0 	addiu	sp,sp,2768
47408548:	0dd04202 	jal	47410808 <__errno>
4740854c:	3c154741 	lui	s5,0x4741
47408550:	0dd041ff 	jal	474107fc <getpid>
47408554:	00408021 	move	s0,v0
47408558:	8e050000 	lw	a1,0(s0)
4740855c:	3c1f4741 	lui	ra,0x4741
47408560:	3c194741 	lui	t9,0x4741
47408564:	27e4407c 	addiu	a0,ra,16508
47408568:	00403021 	move	a2,v0
4740856c:	27273b94 	addiu	a3,t9,15252
47408570:	241606cc 	li	s6,1740
47408574:	26b32254 	addiu	s3,s5,8788
47408578:	24120020 	li	s2,32
4740857c:	afb60010 	sw	s6,16(sp)
47408580:	afb30014 	sw	s3,20(sp)
47408584:	0dd046c7 	jal	47411b1c <printf>
47408588:	afb20018 	sw	s2,24(sp)
4740858c:	00002021 	move	a0,zero
47408590:	8fbf0acc 	lw	ra,2764(sp)
47408594:	8fb60ac8 	lw	s6,2760(sp)
47408598:	8fb50ac4 	lw	s5,2756(sp)
4740859c:	8fb40ac0 	lw	s4,2752(sp)
474085a0:	8fb30abc 	lw	s3,2748(sp)
474085a4:	8fb20ab8 	lw	s2,2744(sp)
474085a8:	8fb10ab4 	lw	s1,2740(sp)
474085ac:	8fb00ab0 	lw	s0,2736(sp)
474085b0:	00801021 	move	v0,a0
474085b4:	03e00008 	jr	ra
474085b8:	27bd0ad0 	addiu	sp,sp,2768
474085bc:	0dd04202 	jal	47410808 <__errno>
474085c0:	00000000 	nop
474085c4:	0dd041ff 	jal	474107fc <getpid>
474085c8:	00408021 	move	s0,v0
474085cc:	8e050000 	lw	a1,0(s0)
474085d0:	3c084741 	lui	t0,0x4741
474085d4:	3c044741 	lui	a0,0x4741
474085d8:	3c074741 	lui	a3,0x4741
474085dc:	24843c6c 	addiu	a0,a0,15468
474085e0:	00403021 	move	a2,v0
474085e4:	240906ba 	li	t1,1722
474085e8:	25022254 	addiu	v0,t0,8788
474085ec:	24e73b94 	addiu	a3,a3,15252
474085f0:	afa90010 	sw	t1,16(sp)
474085f4:	afa20014 	sw	v0,20(sp)
474085f8:	0dd046c7 	jal	47411b1c <printf>
474085fc:	afb30018 	sw	s3,24(sp)
47408600:	1000ffe3 	b	47408590 <connect_global_msg_queue+0x190>
47408604:	00002021 	move	a0,zero

47408608 <disconnect_global_msg_queue>:
47408608:	27bdf530 	addiu	sp,sp,-2768
4740860c:	afb20ab8 	sw	s2,2744(sp)
47408610:	afbf0ac8 	sw	ra,2760(sp)
47408614:	afb50ac4 	sw	s5,2756(sp)
47408618:	afb40ac0 	sw	s4,2752(sp)
4740861c:	afb30abc 	sw	s3,2748(sp)
47408620:	afb10ab4 	sw	s1,2740(sp)
47408624:	afb00ab0 	sw	s0,2736(sp)
47408628:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740862c:	00809021 	move	s2,a0
47408630:	10400040 	beqz	v0,47408734 <disconnect_global_msg_queue+0x12c>
47408634:	00001821 	move	v1,zero
47408638:	1240003f 	beqz	s2,47408738 <disconnect_global_msg_queue+0x130>
4740863c:	8fbf0ac8 	lw	ra,2760(sp)
47408640:	0dd020db 	jal	4740836c <_is_connected_to_global_msg_queue>
47408644:	02402021 	move	a0,s2
47408648:	1040003a 	beqz	v0,47408734 <disconnect_global_msg_queue+0x12c>
4740864c:	24030001 	li	v1,1
47408650:	00008021 	move	s0,zero
47408654:	3c134742 	lui	s3,0x4742
47408658:	2415ffff 	li	s5,-1
4740865c:	27b40020 	addiu	s4,sp,32
47408660:	10000003 	b	47408670 <disconnect_global_msg_queue+0x68>
47408664:	00008821 	move	s1,zero
47408668:	10600031 	beqz	v1,47408730 <disconnect_global_msg_queue+0x128>
4740866c:	26310048 	addiu	s1,s1,72
47408670:	8e6b85f0 	lw	t3,-31248(s3)
47408674:	26100001 	addiu	s0,s0,1
47408678:	022b2821 	addu	a1,s1,t3
4740867c:	24a4018c 	addiu	a0,a1,396
47408680:	0dd044ef 	jal	474113bc <strcmp>
47408684:	02402821 	move	a1,s2
47408688:	1440fff7 	bnez	v0,47408668 <disconnect_global_msg_queue+0x60>
4740868c:	2a030020 	slti	v1,s0,32
47408690:	8e6385f0 	lw	v1,-31248(s3)
47408694:	02236021 	addu	t4,s1,v1
47408698:	8d8401cc 	lw	a0,460(t4)
4740869c:	10950007 	beq	a0,s5,474086bc <disconnect_global_msg_queue+0xb4>
474086a0:	00603021 	move	a2,v1
474086a4:	0dd04208 	jal	47410820 <mq_close>
474086a8:	00000000 	nop
474086ac:	0440002b 	bltz	v0,4740875c <disconnect_global_msg_queue+0x154>
474086b0:	00000000 	nop
474086b4:	8e6385f0 	lw	v1,-31248(s3)
474086b8:	00603021 	move	a2,v1
474086bc:	02804021 	move	t0,s4
474086c0:	24670a80 	addiu	a3,v1,2688
474086c4:	8cd20000 	lw	s2,0(a2)
474086c8:	8ccf0004 	lw	t7,4(a2)
474086cc:	8cce0008 	lw	t6,8(a2)
474086d0:	8ccd000c 	lw	t5,12(a2)
474086d4:	24c60010 	addiu	a2,a2,16
474086d8:	ad120000 	sw	s2,0(t0)
474086dc:	ad0f0004 	sw	t7,4(t0)
474086e0:	ad0e0008 	sw	t6,8(t0)
474086e4:	ad0d000c 	sw	t5,12(t0)
474086e8:	14c7fff6 	bne	a2,a3,474086c4 <disconnect_global_msg_queue+0xbc>
474086ec:	25080010 	addiu	t0,t0,16
474086f0:	8cd90008 	lw	t9,8(a2)
474086f4:	8cd80000 	lw	t8,0(a2)
474086f8:	02919821 	addu	s3,s4,s1
474086fc:	8cd10004 	lw	s1,4(a2)
47408700:	2664018c 	addiu	a0,s3,396
47408704:	00002821 	move	a1,zero
47408708:	24060040 	li	a2,64
4740870c:	ad190008 	sw	t9,8(t0)
47408710:	ad180000 	sw	t8,0(t0)
47408714:	0dd045f0 	jal	474117c0 <memset>
47408718:	ad110004 	sw	s1,4(t0)
4740871c:	02802821 	move	a1,s4
47408720:	27a40024 	addiu	a0,sp,36
47408724:	ae7501cc 	sw	s5,460(s3)
47408728:	0dd000f5 	jal	474003d4 <app_running_list_set_app_info>
4740872c:	ae6001d0 	sw	zero,464(s3)
47408730:	24030001 	li	v1,1
47408734:	8fbf0ac8 	lw	ra,2760(sp)
47408738:	8fb50ac4 	lw	s5,2756(sp)
4740873c:	8fb40ac0 	lw	s4,2752(sp)
47408740:	8fb30abc 	lw	s3,2748(sp)
47408744:	8fb20ab8 	lw	s2,2744(sp)
47408748:	8fb10ab4 	lw	s1,2740(sp)
4740874c:	8fb00ab0 	lw	s0,2736(sp)
47408750:	00601021 	move	v0,v1
47408754:	03e00008 	jr	ra
47408758:	27bd0ad0 	addiu	sp,sp,2768
4740875c:	0dd04202 	jal	47410808 <__errno>
47408760:	00000000 	nop
47408764:	0dd041ff 	jal	474107fc <getpid>
47408768:	00408021 	move	s0,v0
4740876c:	8e6a85f0 	lw	t2,-31248(s3)
47408770:	8e050000 	lw	a1,0(s0)
47408774:	022a3021 	addu	a2,s1,t2
47408778:	3c034741 	lui	v1,0x4741
4740877c:	3c044741 	lui	a0,0x4741
47408780:	3c074741 	lui	a3,0x4741
47408784:	24c8018c 	addiu	t0,a2,396
47408788:	240906fb 	li	t1,1787
4740878c:	00403021 	move	a2,v0
47408790:	24843ba0 	addiu	a0,a0,15264
47408794:	24622270 	addiu	v0,v1,8816
47408798:	24e73b94 	addiu	a3,a3,15252
4740879c:	afa90010 	sw	t1,16(sp)
474087a0:	afa20014 	sw	v0,20(sp)
474087a4:	0dd046c7 	jal	47411b1c <printf>
474087a8:	afa80018 	sw	t0,24(sp)
474087ac:	1000ffe1 	b	47408734 <disconnect_global_msg_queue+0x12c>
474087b0:	00001821 	move	v1,zero

474087b4 <set_soft_watchdog_timeout>:
474087b4:	27bdf550 	addiu	sp,sp,-2736
474087b8:	afb10aa4 	sw	s1,2724(sp)
474087bc:	afbf0aa8 	sw	ra,2728(sp)
474087c0:	afb00aa0 	sw	s0,2720(sp)
474087c4:	3c024742 	lui	v0,0x4742
474087c8:	8c4685f0 	lw	a2,-31248(v0)
474087cc:	00808821 	move	s1,a0
474087d0:	27a70010 	addiu	a3,sp,16
474087d4:	24c80a80 	addiu	t0,a2,2688
474087d8:	8cc90000 	lw	t1,0(a2)
474087dc:	8cc30004 	lw	v1,4(a2)
474087e0:	8cc40008 	lw	a0,8(a2)
474087e4:	8cc5000c 	lw	a1,12(a2)
474087e8:	24c60010 	addiu	a2,a2,16
474087ec:	ace90000 	sw	t1,0(a3)
474087f0:	ace30004 	sw	v1,4(a3)
474087f4:	ace40008 	sw	a0,8(a3)
474087f8:	ace5000c 	sw	a1,12(a3)
474087fc:	14c8fff6 	bne	a2,t0,474087d8 <set_soft_watchdog_timeout+0x24>
47408800:	24e70010 	addiu	a3,a3,16
47408804:	8ccb0008 	lw	t3,8(a2)
47408808:	8cca0000 	lw	t2,0(a2)
4740880c:	8cc80004 	lw	t0,4(a2)
47408810:	aceb0008 	sw	t3,8(a3)
47408814:	acea0000 	sw	t2,0(a3)
47408818:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740881c:	ace80004 	sw	t0,4(a3)
47408820:	1040000b 	beqz	v0,47408850 <set_soft_watchdog_timeout+0x9c>
47408824:	8fbf0aa8 	lw	ra,2728(sp)
47408828:	3c104741 	lui	s0,0x4741
4740882c:	1620000c 	bnez	s1,47408860 <set_soft_watchdog_timeout+0xac>
47408830:	ae117034 	sw	s1,28724(s0)
47408834:	27a40010 	addiu	a0,sp,16
47408838:	0dd0003e 	jal	474000f8 <app_running_list_set_this_app_info>
4740883c:	afa00080 	sw	zero,128(sp)
47408840:	3c064742 	lui	a2,0x4742
47408844:	0dd00295 	jal	47400a54 <kill_inner_timer>
47408848:	8cc48df4 	lw	a0,-29196(a2)
4740884c:	8fbf0aa8 	lw	ra,2728(sp)
47408850:	8fb10aa4 	lw	s1,2724(sp)
47408854:	8fb00aa0 	lw	s0,2720(sp)
47408858:	03e00008 	jr	ra
4740885c:	27bd0ab0 	addiu	sp,sp,2736
47408860:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
47408864:	00000000 	nop
47408868:	8e0e7034 	lw	t6,28724(s0)
4740886c:	27a40010 	addiu	a0,sp,16
47408870:	004e6821 	addu	t5,v0,t6
47408874:	0dd0003e 	jal	474000f8 <app_running_list_set_this_app_info>
47408878:	afad0080 	sw	t5,128(sp)
4740887c:	3c0c4741 	lui	t4,0x4741
47408880:	25858bb8 	addiu	a1,t4,-29768
47408884:	240403e8 	li	a0,1000
47408888:	0dd003e7 	jal	47400f9c <set_inner_timer>
4740888c:	00003021 	move	a2,zero
47408890:	8fbf0aa8 	lw	ra,2728(sp)
47408894:	8fb10aa4 	lw	s1,2724(sp)
47408898:	8fb00aa0 	lw	s0,2720(sp)
4740889c:	3c074742 	lui	a3,0x4742
474088a0:	27bd0ab0 	addiu	sp,sp,2736
474088a4:	03e00008 	jr	ra
474088a8:	ace28df4 	sw	v0,-29196(a3)

474088ac <sys_is_soft_watchdog_forbid>:
474088ac:	27bdffe8 	addiu	sp,sp,-24
474088b0:	afbf0010 	sw	ra,16(sp)
474088b4:	0dd0056a 	jal	474015a8 <is_applib_inited>
474088b8:	00000000 	nop
474088bc:	14400005 	bnez	v0,474088d4 <sys_is_soft_watchdog_forbid+0x28>
474088c0:	00001821 	move	v1,zero
474088c4:	8fbf0010 	lw	ra,16(sp)
474088c8:	00601021 	move	v0,v1
474088cc:	03e00008 	jr	ra
474088d0:	27bd0018 	addiu	sp,sp,24
474088d4:	0dd0005e 	jal	47400178 <app_running_list_get_list>
474088d8:	00000000 	nop
474088dc:	10400009 	beqz	v0,47408904 <sys_is_soft_watchdog_forbid+0x58>
474088e0:	00402021 	move	a0,v0
474088e4:	24050001 	li	a1,1
474088e8:	8c820000 	lw	v0,0(a0)
474088ec:	8c430074 	lw	v1,116(v0)
474088f0:	10650009 	beq	v1,a1,47408918 <sys_is_soft_watchdog_forbid+0x6c>
474088f4:	24030001 	li	v1,1
474088f8:	8c840004 	lw	a0,4(a0)
474088fc:	5480fffb 	bnezl	a0,474088ec <sys_is_soft_watchdog_forbid+0x40>
47408900:	8c820000 	lw	v0,0(a0)
47408904:	00001821 	move	v1,zero
47408908:	8fbf0010 	lw	ra,16(sp)
4740890c:	00601021 	move	v0,v1
47408910:	03e00008 	jr	ra
47408914:	27bd0018 	addiu	sp,sp,24
47408918:	8fbf0010 	lw	ra,16(sp)
4740891c:	00601021 	move	v0,v1
47408920:	03e00008 	jr	ra
47408924:	27bd0018 	addiu	sp,sp,24

47408928 <sys_forbid_soft_watchdog>:
47408928:	27bded18 	addiu	sp,sp,-4840
4740892c:	afb212c8 	sw	s2,4808(sp)
47408930:	afb112c4 	sw	s1,4804(sp)
47408934:	00002821 	move	a1,zero
47408938:	24060408 	li	a2,1032
4740893c:	00808821 	move	s1,a0
47408940:	27b20428 	addiu	s2,sp,1064
47408944:	27a40020 	addiu	a0,sp,32
47408948:	afbf12e0 	sw	ra,4832(sp)
4740894c:	afb312cc 	sw	s3,4812(sp)
47408950:	afb712dc 	sw	s7,4828(sp)
47408954:	afb612d8 	sw	s6,4824(sp)
47408958:	afb512d4 	sw	s5,4820(sp)
4740895c:	afb412d0 	sw	s4,4816(sp)
47408960:	0dd045f0 	jal	474117c0 <memset>
47408964:	afb012c0 	sw	s0,4800(sp)
47408968:	24060404 	li	a2,1028
4740896c:	02402021 	move	a0,s2
47408970:	0dd045f0 	jal	474117c0 <memset>
47408974:	00002821 	move	a1,zero
47408978:	3c034742 	lui	v1,0x4742
4740897c:	8c6685f0 	lw	a2,-31248(v1)
47408980:	27b30830 	addiu	s3,sp,2096
47408984:	02603821 	move	a3,s3
47408988:	24c80a80 	addiu	t0,a2,2688
4740898c:	8cc20000 	lw	v0,0(a2)
47408990:	8cc90004 	lw	t1,4(a2)
47408994:	8cc40008 	lw	a0,8(a2)
47408998:	8cc5000c 	lw	a1,12(a2)
4740899c:	24c60010 	addiu	a2,a2,16
474089a0:	ace20000 	sw	v0,0(a3)
474089a4:	ace90004 	sw	t1,4(a3)
474089a8:	ace40008 	sw	a0,8(a3)
474089ac:	ace5000c 	sw	a1,12(a3)
474089b0:	14c8fff6 	bne	a2,t0,4740898c <sys_forbid_soft_watchdog+0x64>
474089b4:	24e70010 	addiu	a3,a3,16
474089b8:	8ccb0008 	lw	t3,8(a2)
474089bc:	8cca0000 	lw	t2,0(a2)
474089c0:	8cc80004 	lw	t0,4(a2)
474089c4:	aceb0008 	sw	t3,8(a3)
474089c8:	acea0000 	sw	t2,0(a3)
474089cc:	0dd0056a 	jal	474015a8 <is_applib_inited>
474089d0:	ace80004 	sw	t0,4(a3)
474089d4:	1440000b 	bnez	v0,47408a04 <sys_forbid_soft_watchdog+0xdc>
474089d8:	8fbf12e0 	lw	ra,4832(sp)
474089dc:	8fb712dc 	lw	s7,4828(sp)
474089e0:	8fb612d8 	lw	s6,4824(sp)
474089e4:	8fb512d4 	lw	s5,4820(sp)
474089e8:	8fb412d0 	lw	s4,4816(sp)
474089ec:	8fb312cc 	lw	s3,4812(sp)
474089f0:	8fb212c8 	lw	s2,4808(sp)
474089f4:	8fb112c4 	lw	s1,4804(sp)
474089f8:	8fb012c0 	lw	s0,4800(sp)
474089fc:	03e00008 	jr	ra
47408a00:	27bd12e8 	addiu	sp,sp,4840
47408a04:	0dd0222b 	jal	474088ac <sys_is_soft_watchdog_forbid>
47408a08:	00000000 	nop
47408a0c:	02602021 	move	a0,s3
47408a10:	00408021 	move	s0,v0
47408a14:	0dd0003e 	jal	474000f8 <app_running_list_set_this_app_info>
47408a18:	afb108a4 	sw	s1,2212(sp)
47408a1c:	0dd0222b 	jal	474088ac <sys_is_soft_watchdog_forbid>
47408a20:	00000000 	nop
47408a24:	384d0001 	xori	t5,v0,0x1
47408a28:	2dac0001 	sltiu	t4,t5,1
47408a2c:	2e070001 	sltiu	a3,s0,1
47408a30:	00ec3024 	and	a2,a3,t4
47408a34:	14c0003c 	bnez	a2,47408b28 <sys_forbid_soft_watchdog+0x200>
47408a38:	3a140001 	xori	s4,s0,0x1
47408a3c:	2e900001 	sltiu	s0,s4,1
47408a40:	2c510001 	sltiu	s1,v0,1
47408a44:	02117824 	and	t7,s0,s1
47408a48:	11e0ffe4 	beqz	t7,474089dc <sys_forbid_soft_watchdog+0xb4>
47408a4c:	8fbf12e0 	lw	ra,4832(sp)
47408a50:	0dd0005e 	jal	47400178 <app_running_list_get_list>
47408a54:	00000000 	nop
47408a58:	10400020 	beqz	v0,47408adc <sys_forbid_soft_watchdog+0x1b4>
47408a5c:	00408821 	move	s1,v0
47408a60:	3c154741 	lui	s5,0x4741
47408a64:	26b7228c 	addiu	s7,s5,8844
47408a68:	27b40834 	addiu	s4,sp,2100
47408a6c:	3c154741 	lui	s5,0x4741
47408a70:	3c164741 	lui	s6,0x4741
47408a74:	8e260000 	lw	a2,0(s1)
47408a78:	02603821 	move	a3,s3
47408a7c:	24c80a80 	addiu	t0,a2,2688
47408a80:	8cc30000 	lw	v1,0(a2)
47408a84:	8cdf0004 	lw	ra,4(a2)
47408a88:	8cd90008 	lw	t9,8(a2)
47408a8c:	8cd8000c 	lw	t8,12(a2)
47408a90:	24c60010 	addiu	a2,a2,16
47408a94:	ace30000 	sw	v1,0(a3)
47408a98:	acff0004 	sw	ra,4(a3)
47408a9c:	acf90008 	sw	t9,8(a3)
47408aa0:	acf8000c 	sw	t8,12(a3)
47408aa4:	14c8fff6 	bne	a2,t0,47408a80 <sys_forbid_soft_watchdog+0x158>
47408aa8:	24e70010 	addiu	a3,a3,16
47408aac:	8cc20008 	lw	v0,8(a2)
47408ab0:	8cc90000 	lw	t1,0(a2)
47408ab4:	8cc40004 	lw	a0,4(a2)
47408ab8:	ace20008 	sw	v0,8(a3)
47408abc:	ace90000 	sw	t1,0(a3)
47408ac0:	ace40004 	sw	a0,4(a3)
47408ac4:	8fa508a0 	lw	a1,2208(sp)
47408ac8:	14a00021 	bnez	a1,47408b50 <sys_forbid_soft_watchdog+0x228>
47408acc:	00000000 	nop
47408ad0:	8e310004 	lw	s1,4(s1)
47408ad4:	5620ffe8 	bnezl	s1,47408a78 <sys_forbid_soft_watchdog+0x150>
47408ad8:	8e260000 	lw	a2,0(s1)
47408adc:	3c134741 	lui	s3,0x4741
47408ae0:	240207e4 	li	v0,2020
47408ae4:	26644148 	addiu	a0,s3,16712
47408ae8:	02403021 	move	a2,s2
47408aec:	27a50020 	addiu	a1,sp,32
47408af0:	00003821 	move	a3,zero
47408af4:	0dd01795 	jal	47405e54 <send_sync_msg>
47408af8:	afa20020 	sw	v0,32(sp)
47408afc:	8fbf12e0 	lw	ra,4832(sp)
47408b00:	8fb712dc 	lw	s7,4828(sp)
47408b04:	8fb612d8 	lw	s6,4824(sp)
47408b08:	8fb512d4 	lw	s5,4820(sp)
47408b0c:	8fb412d0 	lw	s4,4816(sp)
47408b10:	8fb312cc 	lw	s3,4812(sp)
47408b14:	8fb212c8 	lw	s2,4808(sp)
47408b18:	8fb112c4 	lw	s1,4804(sp)
47408b1c:	8fb012c0 	lw	s0,4800(sp)
47408b20:	03e00008 	jr	ra
47408b24:	27bd12e8 	addiu	sp,sp,4840
47408b28:	3c0e4741 	lui	t6,0x4741
47408b2c:	25c44148 	addiu	a0,t6,16712
47408b30:	02403021 	move	a2,s2
47408b34:	27a50020 	addiu	a1,sp,32
47408b38:	00003821 	move	a3,zero
47408b3c:	240207e3 	li	v0,2019
47408b40:	0dd01795 	jal	47405e54 <send_sync_msg>
47408b44:	afa20020 	sw	v0,32(sp)
47408b48:	1000ffed 	b	47408b00 <sys_forbid_soft_watchdog+0x1d8>
47408b4c:	8fbf12e0 	lw	ra,4832(sp)
47408b50:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
47408b54:	00000000 	nop
47408b58:	3c074741 	lui	a3,0x4741
47408b5c:	8ce67034 	lw	a2,28724(a3)
47408b60:	02802021 	move	a0,s4
47408b64:	00465821 	addu	t3,v0,a2
47408b68:	02602821 	move	a1,s3
47408b6c:	0dd000f5 	jal	474003d4 <app_running_list_set_app_info>
47408b70:	afab08a0 	sw	t3,2208(sp)
47408b74:	0dd04202 	jal	47410808 <__errno>
47408b78:	00000000 	nop
47408b7c:	0dd041ff 	jal	474107fc <getpid>
47408b80:	00408021 	move	s0,v0
47408b84:	8e050000 	lw	a1,0(s0)
47408b88:	8fa808a0 	lw	t0,2208(sp)
47408b8c:	240a007e 	li	t2,126
47408b90:	00403021 	move	a2,v0
47408b94:	26a440d8 	addiu	a0,s5,16600
47408b98:	26c74134 	addiu	a3,s6,16692
47408b9c:	afaa0010 	sw	t2,16(sp)
47408ba0:	afa8001c 	sw	t0,28(sp)
47408ba4:	afb70014 	sw	s7,20(sp)
47408ba8:	0dd046c7 	jal	47411b1c <printf>
47408bac:	afb40018 	sw	s4,24(sp)
47408bb0:	1000ffc8 	b	47408ad4 <sys_forbid_soft_watchdog+0x1ac>
47408bb4:	8e310004 	lw	s1,4(s1)

47408bb8 <_feed_soft_watchdog>:
47408bb8:	27bdf558 	addiu	sp,sp,-2728
47408bbc:	afbf0aa0 	sw	ra,2720(sp)
47408bc0:	3c024742 	lui	v0,0x4742
47408bc4:	8c4685f0 	lw	a2,-31248(v0)
47408bc8:	27a70010 	addiu	a3,sp,16
47408bcc:	24c80a80 	addiu	t0,a2,2688
47408bd0:	8cc90000 	lw	t1,0(a2)
47408bd4:	8cc30004 	lw	v1,4(a2)
47408bd8:	8cc40008 	lw	a0,8(a2)
47408bdc:	8cc5000c 	lw	a1,12(a2)
47408be0:	24c60010 	addiu	a2,a2,16
47408be4:	ace90000 	sw	t1,0(a3)
47408be8:	ace30004 	sw	v1,4(a3)
47408bec:	ace40008 	sw	a0,8(a3)
47408bf0:	ace5000c 	sw	a1,12(a3)
47408bf4:	14c8fff6 	bne	a2,t0,47408bd0 <_feed_soft_watchdog+0x18>
47408bf8:	24e70010 	addiu	a3,a3,16
47408bfc:	8ccc0008 	lw	t4,8(a2)
47408c00:	8ccb0000 	lw	t3,0(a2)
47408c04:	8cca0004 	lw	t2,4(a2)
47408c08:	acec0008 	sw	t4,8(a3)
47408c0c:	aceb0000 	sw	t3,0(a3)
47408c10:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
47408c14:	acea0004 	sw	t2,4(a3)
47408c18:	3c084741 	lui	t0,0x4741
47408c1c:	8d077034 	lw	a3,28724(t0)
47408c20:	27a40010 	addiu	a0,sp,16
47408c24:	00473021 	addu	a2,v0,a3
47408c28:	0dd0003e 	jal	474000f8 <app_running_list_set_this_app_info>
47408c2c:	afa60080 	sw	a2,128(sp)
47408c30:	8fbf0aa0 	lw	ra,2720(sp)
47408c34:	00001021 	move	v0,zero
47408c38:	03e00008 	jr	ra
47408c3c:	27bd0aa8 	addiu	sp,sp,2728

47408c40 <check_soft_watchdogs>:
47408c40:	27bdfbc8 	addiu	sp,sp,-1080
47408c44:	27a40020 	addiu	a0,sp,32
47408c48:	00002821 	move	a1,zero
47408c4c:	24060408 	li	a2,1032
47408c50:	afbf0430 	sw	ra,1072(sp)
47408c54:	afb1042c 	sw	s1,1068(sp)
47408c58:	0dd045f0 	jal	474117c0 <memset>
47408c5c:	afb00428 	sw	s0,1064(sp)
47408c60:	0dd0056a 	jal	474015a8 <is_applib_inited>
47408c64:	00000000 	nop
47408c68:	14400006 	bnez	v0,47408c84 <check_soft_watchdogs+0x44>
47408c6c:	00000000 	nop
47408c70:	8fbf0430 	lw	ra,1072(sp)
47408c74:	8fb1042c 	lw	s1,1068(sp)
47408c78:	8fb00428 	lw	s0,1064(sp)
47408c7c:	03e00008 	jr	ra
47408c80:	27bd0438 	addiu	sp,sp,1080
47408c84:	0dd0005e 	jal	47400178 <app_running_list_get_list>
47408c88:	00000000 	nop
47408c8c:	00408021 	move	s0,v0
47408c90:	1040fff7 	beqz	v0,47408c70 <check_soft_watchdogs+0x30>
47408c94:	00402021 	move	a0,v0
47408c98:	24050001 	li	a1,1
47408c9c:	8c820000 	lw	v0,0(a0)
47408ca0:	8c430074 	lw	v1,116(v0)
47408ca4:	1065fff3 	beq	v1,a1,47408c74 <check_soft_watchdogs+0x34>
47408ca8:	8fbf0430 	lw	ra,1072(sp)
47408cac:	8c840004 	lw	a0,4(a0)
47408cb0:	5480fffb 	bnezl	a0,47408ca0 <check_soft_watchdogs+0x60>
47408cb4:	8c820000 	lw	v0,0(a0)
47408cb8:	1200ffee 	beqz	s0,47408c74 <check_soft_watchdogs+0x34>
47408cbc:	3c044741 	lui	a0,0x4741
47408cc0:	10000003 	b	47408cd0 <check_soft_watchdogs+0x90>
47408cc4:	24914148 	addiu	s1,a0,16712
47408cc8:	1200ffea 	beqz	s0,47408c74 <check_soft_watchdogs+0x34>
47408ccc:	8fbf0430 	lw	ra,1072(sp)
47408cd0:	0dd04182 	jal	47410608 <basename>
47408cd4:	02202021 	move	a0,s1
47408cd8:	8e060000 	lw	a2,0(s0)
47408cdc:	00402821 	move	a1,v0
47408ce0:	0dd044ef 	jal	474113bc <strcmp>
47408ce4:	24c40004 	addiu	a0,a2,4
47408ce8:	5040fff7 	beqzl	v0,47408cc8 <check_soft_watchdogs+0x88>
47408cec:	8e100004 	lw	s0,4(s0)
47408cf0:	8e070000 	lw	a3,0(s0)
47408cf4:	8ce50070 	lw	a1,112(a3)
47408cf8:	50a0fff3 	beqzl	a1,47408cc8 <check_soft_watchdogs+0x88>
47408cfc:	8e100004 	lw	s0,4(s0)
47408d00:	0dd002d3 	jal	47400b4c <get_tick_time_ms>
47408d04:	00000000 	nop
47408d08:	8e0a0000 	lw	t2,0(s0)
47408d0c:	8d490070 	lw	t1,112(t2)
47408d10:	0049402b 	sltu	t0,v0,t1
47408d14:	5500ffec 	bnezl	t0,47408cc8 <check_soft_watchdogs+0x88>
47408d18:	8e100004 	lw	s0,4(s0)
47408d1c:	3c0c4741 	lui	t4,0x4741
47408d20:	0dd046c7 	jal	47411b1c <printf>
47408d24:	25844164 	addiu	a0,t4,16740
47408d28:	3c0b4741 	lui	t3,0x4741
47408d2c:	25644178 	addiu	a0,t3,16760
47408d30:	24050002 	li	a1,2
47408d34:	0dd04250 	jal	47410940 <open>
47408d38:	00003021 	move	a2,zero
47408d3c:	04400007 	bltz	v0,47408d5c <check_soft_watchdogs+0x11c>
47408d40:	00408821 	move	s1,v0
47408d44:	02202021 	move	a0,s1
47408d48:	00002821 	move	a1,zero
47408d4c:	0dd0424a 	jal	47410928 <ioctl>
47408d50:	240603e8 	li	a2,1000
47408d54:	1000ffff 	b	47408d54 <check_soft_watchdogs+0x114>
47408d58:	00000000 	nop
47408d5c:	0dd04202 	jal	47410808 <__errno>
47408d60:	00000000 	nop
47408d64:	0dd041ff 	jal	474107fc <getpid>
47408d68:	00408021 	move	s0,v0
47408d6c:	8e050000 	lw	a1,0(s0)
47408d70:	3c184741 	lui	t8,0x4741
47408d74:	3c0e4741 	lui	t6,0x4741
47408d78:	3c104741 	lui	s0,0x4741
47408d7c:	27044180 	addiu	a0,t8,16768
47408d80:	240f00f2 	li	t7,242
47408d84:	25cd22c0 	addiu	t5,t6,8896
47408d88:	00403021 	move	a2,v0
47408d8c:	26074134 	addiu	a3,s0,16692
47408d90:	afaf0010 	sw	t7,16(sp)
47408d94:	0dd046c7 	jal	47411b1c <printf>
47408d98:	afad0014 	sw	t5,20(sp)
47408d9c:	02202021 	move	a0,s1
47408da0:	00002821 	move	a1,zero
47408da4:	0dd0424a 	jal	47410928 <ioctl>
47408da8:	240603e8 	li	a2,1000
47408dac:	1000ffe9 	b	47408d54 <check_soft_watchdogs+0x114>
47408db0:	00000000 	nop

47408db4 <sty_open_common_pic_res>:
47408db4:	27bdffe8 	addiu	sp,sp,-24
47408db8:	afbf0010 	sw	ra,16(sp)
47408dbc:	0dd04641 	jal	47411904 <gui_set_common_ui_res>
47408dc0:	00000000 	nop
47408dc4:	00021027 	nor	v0,zero,v0
47408dc8:	8fbf0010 	lw	ra,16(sp)
47408dcc:	000217c2 	srl	v0,v0,0x1f
47408dd0:	03e00008 	jr	ra
47408dd4:	27bd0018 	addiu	sp,sp,24

47408dd8 <sty_open_common_str_res>:
47408dd8:	27bdffe8 	addiu	sp,sp,-24
47408ddc:	afbf0010 	sw	ra,16(sp)
47408de0:	0dd04644 	jal	47411910 <gui_set_common_string_res>
47408de4:	00000000 	nop
47408de8:	00021027 	nor	v0,zero,v0
47408dec:	8fbf0010 	lw	ra,16(sp)
47408df0:	000217c2 	srl	v0,v0,0x1f
47408df4:	03e00008 	jr	ra
47408df8:	27bd0018 	addiu	sp,sp,24

47408dfc <sty_close_common_pic_res>:
47408dfc:	03e00008 	jr	ra
47408e00:	24020001 	li	v0,1

47408e04 <sty_close_common_str_res>:
47408e04:	03e00008 	jr	ra
47408e08:	24020001 	li	v0,1

47408e0c <sty_open_app_pic_res>:
47408e0c:	27bdffe0 	addiu	sp,sp,-32
47408e10:	afb10014 	sw	s1,20(sp)
47408e14:	afb00010 	sw	s0,16(sp)
47408e18:	afbf0018 	sw	ra,24(sp)
47408e1c:	3c104742 	lui	s0,0x4742
47408e20:	8e028df8 	lw	v0,-29192(s0)
47408e24:	00808821 	move	s1,a0
47408e28:	1440000a 	bnez	v0,47408e54 <sty_open_app_pic_res+0x48>
47408e2c:	00402021 	move	a0,v0
47408e30:	0dd04647 	jal	4741191c <gui_open_ui_res>
47408e34:	02202021 	move	a0,s1
47408e38:	ae028df8 	sw	v0,-29192(s0)
47408e3c:	8fbf0018 	lw	ra,24(sp)
47408e40:	8fb10014 	lw	s1,20(sp)
47408e44:	8fb00010 	lw	s0,16(sp)
47408e48:	0002102b 	sltu	v0,zero,v0
47408e4c:	03e00008 	jr	ra
47408e50:	27bd0020 	addiu	sp,sp,32
47408e54:	0dd0464d 	jal	47411934 <gui_close_resource_file>
47408e58:	00000000 	nop
47408e5c:	02202021 	move	a0,s1
47408e60:	0dd04647 	jal	4741191c <gui_open_ui_res>
47408e64:	ae008df8 	sw	zero,-29192(s0)
47408e68:	ae028df8 	sw	v0,-29192(s0)
47408e6c:	8fbf0018 	lw	ra,24(sp)
47408e70:	8fb10014 	lw	s1,20(sp)
47408e74:	8fb00010 	lw	s0,16(sp)
47408e78:	0002102b 	sltu	v0,zero,v0
47408e7c:	03e00008 	jr	ra
47408e80:	27bd0020 	addiu	sp,sp,32

47408e84 <sty_open_app_str_res>:
47408e84:	27bdffe0 	addiu	sp,sp,-32
47408e88:	afb10014 	sw	s1,20(sp)
47408e8c:	afb00010 	sw	s0,16(sp)
47408e90:	afbf0018 	sw	ra,24(sp)
47408e94:	3c104742 	lui	s0,0x4742
47408e98:	8e028e00 	lw	v0,-29184(s0)
47408e9c:	00808821 	move	s1,a0
47408ea0:	1440000a 	bnez	v0,47408ecc <sty_open_app_str_res+0x48>
47408ea4:	00402021 	move	a0,v0
47408ea8:	0dd0464a 	jal	47411928 <gui_open_string_res>
47408eac:	02202021 	move	a0,s1
47408eb0:	ae028e00 	sw	v0,-29184(s0)
47408eb4:	8fbf0018 	lw	ra,24(sp)
47408eb8:	8fb10014 	lw	s1,20(sp)
47408ebc:	8fb00010 	lw	s0,16(sp)
47408ec0:	0002102b 	sltu	v0,zero,v0
47408ec4:	03e00008 	jr	ra
47408ec8:	27bd0020 	addiu	sp,sp,32
47408ecc:	0dd0464d 	jal	47411934 <gui_close_resource_file>
47408ed0:	00000000 	nop
47408ed4:	02202021 	move	a0,s1
47408ed8:	0dd0464a 	jal	47411928 <gui_open_string_res>
47408edc:	ae008e00 	sw	zero,-29184(s0)
47408ee0:	ae028e00 	sw	v0,-29184(s0)
47408ee4:	8fbf0018 	lw	ra,24(sp)
47408ee8:	8fb10014 	lw	s1,20(sp)
47408eec:	8fb00010 	lw	s0,16(sp)
47408ef0:	0002102b 	sltu	v0,zero,v0
47408ef4:	03e00008 	jr	ra
47408ef8:	27bd0020 	addiu	sp,sp,32

47408efc <sty_close_app_pic_res>:
47408efc:	27bdffe8 	addiu	sp,sp,-24
47408f00:	afb00010 	sw	s0,16(sp)
47408f04:	afbf0014 	sw	ra,20(sp)
47408f08:	3c104742 	lui	s0,0x4742
47408f0c:	8e028df8 	lw	v0,-29192(s0)
47408f10:	14400006 	bnez	v0,47408f2c <sty_close_app_pic_res+0x30>
47408f14:	00402021 	move	a0,v0
47408f18:	8fbf0014 	lw	ra,20(sp)
47408f1c:	8fb00010 	lw	s0,16(sp)
47408f20:	24020001 	li	v0,1
47408f24:	03e00008 	jr	ra
47408f28:	27bd0018 	addiu	sp,sp,24
47408f2c:	0dd0464d 	jal	47411934 <gui_close_resource_file>
47408f30:	00000000 	nop
47408f34:	ae008df8 	sw	zero,-29192(s0)
47408f38:	8fbf0014 	lw	ra,20(sp)
47408f3c:	8fb00010 	lw	s0,16(sp)
47408f40:	24020001 	li	v0,1
47408f44:	03e00008 	jr	ra
47408f48:	27bd0018 	addiu	sp,sp,24

47408f4c <sty_close_app_str_res>:
47408f4c:	27bdffe8 	addiu	sp,sp,-24
47408f50:	afb00010 	sw	s0,16(sp)
47408f54:	afbf0014 	sw	ra,20(sp)
47408f58:	3c104742 	lui	s0,0x4742
47408f5c:	8e028e00 	lw	v0,-29184(s0)
47408f60:	14400006 	bnez	v0,47408f7c <sty_close_app_str_res+0x30>
47408f64:	00402021 	move	a0,v0
47408f68:	8fbf0014 	lw	ra,20(sp)
47408f6c:	8fb00010 	lw	s0,16(sp)
47408f70:	24020001 	li	v0,1
47408f74:	03e00008 	jr	ra
47408f78:	27bd0018 	addiu	sp,sp,24
47408f7c:	0dd0464d 	jal	47411934 <gui_close_resource_file>
47408f80:	00000000 	nop
47408f84:	ae008e00 	sw	zero,-29184(s0)
47408f88:	8fbf0014 	lw	ra,20(sp)
47408f8c:	8fb00010 	lw	s0,16(sp)
47408f90:	24020001 	li	v0,1
47408f94:	03e00008 	jr	ra
47408f98:	27bd0018 	addiu	sp,sp,24

47408f9c <sty_set_app_scene>:
47408f9c:	3c024742 	lui	v0,0x4742
47408fa0:	ac448e08 	sw	a0,-29176(v0)
47408fa4:	03e00008 	jr	ra
47408fa8:	24020001 	li	v0,1

47408fac <sty_get_app_scene>:
47408fac:	3c034742 	lui	v1,0x4742
47408fb0:	03e00008 	jr	ra
47408fb4:	8c628e08 	lw	v0,-29176(v1)

47408fb8 <sty_set_common_scene>:
47408fb8:	3c024742 	lui	v0,0x4742
47408fbc:	ac448e04 	sw	a0,-29180(v0)
47408fc0:	03e00008 	jr	ra
47408fc4:	24020001 	li	v0,1

47408fc8 <sty_get_common_scene>:
47408fc8:	3c034742 	lui	v1,0x4742
47408fcc:	03e00008 	jr	ra
47408fd0:	8c628e04 	lw	v0,-29180(v1)

47408fd4 <sty_set_text_encoding>:
47408fd4:	3c024742 	lui	v0,0x4742
47408fd8:	ac448dfc 	sw	a0,-29188(v0)
47408fdc:	03e00008 	jr	ra
47408fe0:	24020001 	li	v0,1

47408fe4 <sty_get_text_encoding>:
47408fe4:	3c034742 	lui	v1,0x4742
47408fe8:	03e00008 	jr	ra
47408fec:	8c628dfc 	lw	v0,-29188(v1)

47408ff0 <_set_string_format>:
47408ff0:	27bdffe0 	addiu	sp,sp,-32
47408ff4:	afb20018 	sw	s2,24(sp)
47408ff8:	afb10014 	sw	s1,20(sp)
47408ffc:	afb00010 	sw	s0,16(sp)
47409000:	afbf001c 	sw	ra,28(sp)
47409004:	00a08821 	move	s1,a1
47409008:	00c08021 	move	s0,a2
4740900c:	10a00005 	beqz	a1,47409024 <_set_string_format+0x34>
47409010:	00809021 	move	s2,a0
47409014:	90a30019 	lbu	v1,25(a1)
47409018:	24020001 	li	v0,1
4740901c:	10620008 	beq	v1,v0,47409040 <_set_string_format+0x50>
47409020:	00000000 	nop
47409024:	8fbf001c 	lw	ra,28(sp)
47409028:	8fb20018 	lw	s2,24(sp)
4740902c:	8fb10014 	lw	s1,20(sp)
47409030:	8fb00010 	lw	s0,16(sp)
47409034:	00001021 	move	v0,zero
47409038:	03e00008 	jr	ra
4740903c:	27bd0020 	addiu	sp,sp,32
47409040:	0dd04689 	jal	47411a24 <gui_dc_get_text_mode>
47409044:	00000000 	nop
47409048:	a202001b 	sb	v0,27(s0)
4740904c:	0dd04695 	jal	47411a54 <gui_dc_get_text_align>
47409050:	02402021 	move	a0,s2
47409054:	a202001a 	sb	v0,26(s0)
47409058:	0dd0468c 	jal	47411a30 <gui_dc_get_color>
4740905c:	02402021 	move	a0,s2
47409060:	aa020014 	swl	v0,20(s0)
47409064:	02402021 	move	a0,s2
47409068:	0dd0468f 	jal	47411a3c <gui_dc_get_background_color>
4740906c:	ba020011 	swr	v0,17(s0)
47409070:	aa020018 	swl	v0,24(s0)
47409074:	02402021 	move	a0,s2
47409078:	0dd04692 	jal	47411a48 <gui_dc_get_fontsize>
4740907c:	ba020015 	swr	v0,21(s0)
47409080:	9225001b 	lbu	a1,27(s1)
47409084:	02402021 	move	a0,s2
47409088:	0dd0467a 	jal	474119e8 <gui_dc_set_text_mode>
4740908c:	a202001c 	sb	v0,28(s0)
47409090:	9225001a 	lbu	a1,26(s1)
47409094:	0dd04686 	jal	47411a18 <gui_dc_set_text_align>
47409098:	02402021 	move	a0,s2
4740909c:	8a250014 	lwl	a1,20(s1)
474090a0:	02402021 	move	a0,s2
474090a4:	0dd0467d 	jal	474119f4 <gui_dc_set_color>
474090a8:	9a250011 	lwr	a1,17(s1)
474090ac:	8a250018 	lwl	a1,24(s1)
474090b0:	02402021 	move	a0,s2
474090b4:	0dd04680 	jal	47411a00 <gui_dc_set_background_color>
474090b8:	9a250015 	lwr	a1,21(s1)
474090bc:	9225001c 	lbu	a1,28(s1)
474090c0:	0dd04683 	jal	47411a0c <gui_dc_set_font_size>
474090c4:	02402021 	move	a0,s2
474090c8:	8fbf001c 	lw	ra,28(sp)
474090cc:	8fb20018 	lw	s2,24(sp)
474090d0:	8fb10014 	lw	s1,20(sp)
474090d4:	8fb00010 	lw	s0,16(sp)
474090d8:	24020001 	li	v0,1
474090dc:	03e00008 	jr	ra
474090e0:	27bd0020 	addiu	sp,sp,32

474090e4 <sty_set_string_format>:
474090e4:	10a00006 	beqz	a1,47409100 <sty_set_string_format+0x1c>
474090e8:	00000000 	nop
474090ec:	90a30019 	lbu	v1,25(a1)
474090f0:	3c064742 	lui	a2,0x4742
474090f4:	24020001 	li	v0,1
474090f8:	10620003 	beq	v1,v0,47409108 <sty_set_string_format+0x24>
474090fc:	24c68e34 	addiu	a2,a2,-29132
47409100:	03e00008 	jr	ra
47409104:	00001021 	move	v0,zero
47409108:	09d023fc 	j	47408ff0 <_set_string_format>
4740910c:	00000000 	nop

47409110 <_restore_string_format>:
47409110:	27bdffe0 	addiu	sp,sp,-32
47409114:	afbf0018 	sw	ra,24(sp)
47409118:	afb10014 	sw	s1,20(sp)
4740911c:	afb00010 	sw	s0,16(sp)
47409120:	00a08021 	move	s0,a1
47409124:	90a5001b 	lbu	a1,27(a1)
47409128:	0dd0467a 	jal	474119e8 <gui_dc_set_text_mode>
4740912c:	00808821 	move	s1,a0
47409130:	9205001a 	lbu	a1,26(s0)
47409134:	0dd04686 	jal	47411a18 <gui_dc_set_text_align>
47409138:	02202021 	move	a0,s1
4740913c:	8a050014 	lwl	a1,20(s0)
47409140:	02202021 	move	a0,s1
47409144:	0dd0467d 	jal	474119f4 <gui_dc_set_color>
47409148:	9a050011 	lwr	a1,17(s0)
4740914c:	8a050018 	lwl	a1,24(s0)
47409150:	02202021 	move	a0,s1
47409154:	0dd04680 	jal	47411a00 <gui_dc_set_background_color>
47409158:	9a050015 	lwr	a1,21(s0)
4740915c:	9205001c 	lbu	a1,28(s0)
47409160:	0dd04683 	jal	47411a0c <gui_dc_set_font_size>
47409164:	02202021 	move	a0,s1
47409168:	8fbf0018 	lw	ra,24(sp)
4740916c:	8fb10014 	lw	s1,20(sp)
47409170:	8fb00010 	lw	s0,16(sp)
47409174:	24020001 	li	v0,1
47409178:	03e00008 	jr	ra
4740917c:	27bd0020 	addiu	sp,sp,32

47409180 <sty_restore_string_format>:
47409180:	3c054742 	lui	a1,0x4742
47409184:	09d02444 	j	47409110 <_restore_string_format>
47409188:	24a58e34 	addiu	a1,a1,-29132

4740918c <_string_is_null>:
4740918c:	00802821 	move	a1,a0
47409190:	00003021 	move	a2,zero
47409194:	10800009 	beqz	a0,474091bc <_string_is_null+0x30>
47409198:	24020001 	li	v0,1
4740919c:	3c024742 	lui	v0,0x4742
474091a0:	8c448dfc 	lw	a0,-29188(v0)
474091a4:	24030002 	li	v1,2
474091a8:	50830006 	beql	a0,v1,474091c4 <_string_is_null+0x38>
474091ac:	80a70000 	lb	a3,0(a1)
474091b0:	80a90000 	lb	t1,0(a1)
474091b4:	2d260001 	sltiu	a2,t1,1
474091b8:	00c01021 	move	v0,a2
474091bc:	03e00008 	jr	ra
474091c0:	00000000 	nop
474091c4:	14e0fffd 	bnez	a3,474091bc <_string_is_null+0x30>
474091c8:	00c01021 	move	v0,a2
474091cc:	80a80001 	lb	t0,1(a1)
474091d0:	1500fffa 	bnez	t0,474091bc <_string_is_null+0x30>
474091d4:	24060001 	li	a2,1
474091d8:	03e00008 	jr	ra
474091dc:	00c01021 	move	v0,a2

474091e0 <sty_truncate_string_by_width>:
474091e0:	27bdfbc8 	addiu	sp,sp,-1080
474091e4:	afbe0430 	sw	s8,1072(sp)
474091e8:	afb40420 	sw	s4,1056(sp)
474091ec:	afb10414 	sw	s1,1044(sp)
474091f0:	afbf0434 	sw	ra,1076(sp)
474091f4:	afb7042c 	sw	s7,1068(sp)
474091f8:	afb60428 	sw	s6,1064(sp)
474091fc:	afb50424 	sw	s5,1060(sp)
47409200:	afb3041c 	sw	s3,1052(sp)
47409204:	afb20418 	sw	s2,1048(sp)
47409208:	afb00410 	sw	s0,1040(sp)
4740920c:	afa5043c 	sw	a1,1084(sp)
47409210:	00a08821 	move	s1,a1
47409214:	afa40438 	sw	a0,1080(sp)
47409218:	afa60440 	sw	a2,1088(sp)
4740921c:	00e0f021 	move	s8,a3
47409220:	0000a021 	move	s4,zero
47409224:	10a00075 	beqz	a1,474093fc <sty_truncate_string_by_width+0x21c>
47409228:	00001021 	move	v0,zero
4740922c:	0dd04650 	jal	47411940 <gui_get_language_mode>
47409230:	00000000 	nop
47409234:	00401821 	move	v1,v0
47409238:	2402004e 	li	v0,78
4740923c:	10620058 	beq	v1,v0,474093a0 <sty_truncate_string_by_width+0x1c0>
47409240:	2864004f 	slti	a0,v1,79
47409244:	14800054 	bnez	a0,47409398 <sty_truncate_string_by_width+0x1b8>
47409248:	24020007 	li	v0,7
4740924c:	240200e7 	li	v0,231
47409250:	10620053 	beq	v1,v0,474093a0 <sty_truncate_string_by_width+0x1c0>
47409254:	00009821 	move	s3,zero
47409258:	27b50010 	addiu	s5,sp,16
4740925c:	3c164742 	lui	s6,0x4742
47409260:	10000028 	b	47409304 <sty_truncate_string_by_width+0x124>
47409264:	24170002 	li	s7,2
47409268:	8ec38dfc 	lw	v1,-29188(s6)
4740926c:	24020001 	li	v0,1
47409270:	10a20039 	beq	a1,v0,47409358 <sty_truncate_string_by_width+0x178>
47409274:	2c650002 	sltiu	a1,v1,2
47409278:	5062006c 	beql	v1,v0,4740942c <sty_truncate_string_by_width+0x24c>
4740927c:	92230000 	lbu	v1,0(s1)
47409280:	10600078 	beqz	v1,47409464 <sty_truncate_string_by_width+0x284>
47409284:	00000000 	nop
47409288:	50770001 	beql	v1,s7,47409290 <sty_truncate_string_by_width+0xb0>
4740928c:	24120002 	li	s2,2
47409290:	12a00007 	beqz	s5,474092b0 <sty_truncate_string_by_width+0xd0>
47409294:	02a02021 	move	a0,s5
47409298:	02202821 	move	a1,s1
4740929c:	0dd04570 	jal	474115c0 <memcpy>
474092a0:	02403021 	move	a2,s2
474092a4:	02b24821 	addu	t1,s5,s2
474092a8:	a1200001 	sb	zero,1(t1)
474092ac:	a1200000 	sb	zero,0(t1)
474092b0:	1a400045 	blez	s2,474093c8 <sty_truncate_string_by_width+0x1e8>
474092b4:	24020001 	li	v0,1
474092b8:	1262003b 	beq	s3,v0,474093a8 <sty_truncate_string_by_width+0x1c8>
474092bc:	001268c0 	sll	t5,s2,0x3
474092c0:	01a26004 	sllv	t4,v0,t5
474092c4:	8fab0010 	lw	t3,16(sp)
474092c8:	258affff 	addiu	t2,t4,-1
474092cc:	8ec68dfc 	lw	a2,-29188(s6)
474092d0:	8fa40438 	lw	a0,1080(sp)
474092d4:	0dd046ad 	jal	47411ab4 <gui_dc_get_char_dist_x>
474092d8:	016a2824 	and	a1,t3,t2
474092dc:	0282a021 	addu	s4,s4,v0
474092e0:	03d4702a 	slt	t6,s8,s4
474092e4:	55c00039 	bnezl	t6,474093cc <sty_truncate_string_by_width+0x1ec>
474092e8:	8fb30440 	lw	s3,1088(sp)
474092ec:	02328821 	addu	s1,s1,s2
474092f0:	0dd02463 	jal	4740918c <_string_is_null>
474092f4:	02202021 	move	a0,s1
474092f8:	24050001 	li	a1,1
474092fc:	50450033 	beql	v0,a1,474093cc <sty_truncate_string_by_width+0x1ec>
47409300:	8fb30440 	lw	s3,1088(sp)
47409304:	24030001 	li	v1,1
47409308:	02602821 	move	a1,s3
4740930c:	02202021 	move	a0,s1
47409310:	02203021 	move	a2,s1
47409314:	1663ffd4 	bne	s3,v1,47409268 <sty_truncate_string_by_width+0x88>
47409318:	00009021 	move	s2,zero
4740931c:	8ec38dfc 	lw	v1,-29188(s6)
47409320:	50730062 	beql	v1,s3,474094ac <sty_truncate_string_by_width+0x2cc>
47409324:	922a0000 	lbu	t2,0(s1)
47409328:	1477ffd1 	bne	v1,s7,47409270 <sty_truncate_string_by_width+0x90>
4740932c:	24020001 	li	v0,1
47409330:	962e0000 	lhu	t6,0(s1)
47409334:	25cdfa00 	addiu	t5,t6,-1536
47409338:	31acffff 	andi	t4,t5,0xffff
4740933c:	2d820100 	sltiu	v0,t4,256
47409340:	1440ffcb 	bnez	v0,47409270 <sty_truncate_string_by_width+0x90>
47409344:	24020001 	li	v0,1
47409348:	00002821 	move	a1,zero
4740934c:	24020001 	li	v0,1
47409350:	14a2ffc9 	bne	a1,v0,47409278 <sty_truncate_string_by_width+0x98>
47409354:	2c650002 	sltiu	a1,v1,2
47409358:	54a00049 	bnezl	a1,47409480 <sty_truncate_string_by_width+0x2a0>
4740935c:	92260000 	lbu	a2,0(s1)
47409360:	1477ffcb 	bne	v1,s7,47409290 <sty_truncate_string_by_width+0xb0>
47409364:	00000000 	nop
47409368:	96380000 	lhu	t8,0(s1)
4740936c:	1300ffc8 	beqz	t8,47409290 <sty_truncate_string_by_width+0xb0>
47409370:	24030020 	li	v1,32
47409374:	24c60002 	addiu	a2,a2,2
47409378:	94d9fffe 	lhu	t9,-2(a2)
4740937c:	1323ffc4 	beq	t9,v1,47409290 <sty_truncate_string_by_width+0xb0>
47409380:	26520002 	addiu	s2,s2,2
47409384:	94df0000 	lhu	ra,0(a2)
47409388:	57e0fffb 	bnezl	ra,47409378 <sty_truncate_string_by_width+0x198>
4740938c:	24c60002 	addiu	a2,a2,2
47409390:	1000ffbf 	b	47409290 <sty_truncate_string_by_width+0xb0>
47409394:	00000000 	nop
47409398:	1462ffaf 	bne	v1,v0,47409258 <sty_truncate_string_by_width+0x78>
4740939c:	00009821 	move	s3,zero
474093a0:	1000ffad 	b	47409258 <sty_truncate_string_by_width+0x78>
474093a4:	24130001 	li	s3,1
474093a8:	8ec68dfc 	lw	a2,-29188(s6)
474093ac:	8fa40438 	lw	a0,1080(sp)
474093b0:	0dd04638 	jal	474118e0 <gui_dc_get_string_dist_x>
474093b4:	27a50010 	addiu	a1,sp,16
474093b8:	0282a021 	addu	s4,s4,v0
474093bc:	03d4702a 	slt	t6,s8,s4
474093c0:	51c0ffcb 	beqzl	t6,474092f0 <sty_truncate_string_by_width+0x110>
474093c4:	02328821 	addu	s1,s1,s2
474093c8:	8fb30440 	lw	s3,1088(sp)
474093cc:	1260000a 	beqz	s3,474093f8 <sty_truncate_string_by_width+0x218>
474093d0:	8fb7043c 	lw	s7,1084(sp)
474093d4:	8fa40440 	lw	a0,1088(sp)
474093d8:	0237a823 	subu	s5,s1,s7
474093dc:	02e02821 	move	a1,s7
474093e0:	0dd04570 	jal	474115c0 <memcpy>
474093e4:	02a03021 	move	a2,s5
474093e8:	8fb60440 	lw	s6,1088(sp)
474093ec:	02d5a021 	addu	s4,s6,s5
474093f0:	a2800001 	sb	zero,1(s4)
474093f4:	a2800000 	sb	zero,0(s4)
474093f8:	02201021 	move	v0,s1
474093fc:	8fbf0434 	lw	ra,1076(sp)
47409400:	8fbe0430 	lw	s8,1072(sp)
47409404:	8fb7042c 	lw	s7,1068(sp)
47409408:	8fb60428 	lw	s6,1064(sp)
4740940c:	8fb50424 	lw	s5,1060(sp)
47409410:	8fb40420 	lw	s4,1056(sp)
47409414:	8fb3041c 	lw	s3,1052(sp)
47409418:	8fb20418 	lw	s2,1048(sp)
4740941c:	8fb10414 	lw	s1,1044(sp)
47409420:	8fb00410 	lw	s0,1040(sp)
47409424:	03e00008 	jr	ra
47409428:	27bd0438 	addiu	sp,sp,1080
4740942c:	7c031420 	seb	v0,v1
47409430:	0441ff97 	bgez	v0,47409290 <sty_truncate_string_by_width+0xb0>
47409434:	24120001 	li	s2,1
47409438:	306400ff 	andi	a0,v1,0xff
4740943c:	308300e0 	andi	v1,a0,0xe0
47409440:	240700c0 	li	a3,192
47409444:	1067ff92 	beq	v1,a3,47409290 <sty_truncate_string_by_width+0xb0>
47409448:	24120002 	li	s2,2
4740944c:	309200f0 	andi	s2,a0,0xf0
47409450:	3a4800e0 	xori	t0,s2,0xe0
47409454:	24040004 	li	a0,4
47409458:	24120003 	li	s2,3
4740945c:	1000ff8c 	b	47409290 <sty_truncate_string_by_width+0xb0>
47409460:	0088900b 	movn	s2,a0,t0
47409464:	0dd04650 	jal	47411940 <gui_get_language_mode>
47409468:	00000000 	nop
4740946c:	00402821 	move	a1,v0
47409470:	0dd04665 	jal	47411994 <gui_get_word_length>
47409474:	02202021 	move	a0,s1
47409478:	1000ff85 	b	47409290 <sty_truncate_string_by_width+0xb0>
4740947c:	00409021 	move	s2,v0
47409480:	10c0ff83 	beqz	a2,47409290 <sty_truncate_string_by_width+0xb0>
47409484:	24030020 	li	v1,32
47409488:	24840001 	addiu	a0,a0,1
4740948c:	908fffff 	lbu	t7,-1(a0)
47409490:	11e3ff7f 	beq	t7,v1,47409290 <sty_truncate_string_by_width+0xb0>
47409494:	26520001 	addiu	s2,s2,1
47409498:	90900000 	lbu	s0,0(a0)
4740949c:	1600fffb 	bnez	s0,4740948c <sty_truncate_string_by_width+0x2ac>
474094a0:	24840001 	addiu	a0,a0,1
474094a4:	1000ff7a 	b	47409290 <sty_truncate_string_by_width+0xb0>
474094a8:	00000000 	nop
474094ac:	25490028 	addiu	t1,t2,40
474094b0:	312800ff 	andi	t0,t1,0xff
474094b4:	2d070004 	sltiu	a3,t0,4
474094b8:	50e0ffa4 	beqzl	a3,4740934c <sty_truncate_string_by_width+0x16c>
474094bc:	00002821 	move	a1,zero
474094c0:	92270001 	lbu	a3,1(s1)
474094c4:	7c075c20 	seb	t3,a3
474094c8:	0563ffa0 	bgezl	t3,4740934c <sty_truncate_string_by_width+0x16c>
474094cc:	00002821 	move	a1,zero
474094d0:	1000ff9b 	b	47409340 <sty_truncate_string_by_width+0x160>
474094d4:	2ce200c0 	sltiu	v0,a3,192

474094d8 <_disp_string_by_cut>:
474094d8:	27bdf778 	addiu	sp,sp,-2184
474094dc:	afb60878 	sw	s6,2168(sp)
474094e0:	afb50874 	sw	s5,2164(sp)
474094e4:	afb40870 	sw	s4,2160(sp)
474094e8:	afbf0884 	sw	ra,2180(sp)
474094ec:	afbe0880 	sw	s8,2176(sp)
474094f0:	afb7087c 	sw	s7,2172(sp)
474094f4:	afb3086c 	sw	s3,2156(sp)
474094f8:	afb20868 	sw	s2,2152(sp)
474094fc:	afb10864 	sw	s1,2148(sp)
47409500:	afb00860 	sw	s0,2144(sp)
47409504:	84c80004 	lh	t0,4(a2)
47409508:	84c90000 	lh	t1,0(a2)
4740950c:	00c0a021 	move	s4,a2
47409510:	8fb50898 	lw	s5,2200(sp)
47409514:	01093023 	subu	a2,t0,t1
47409518:	24c20001 	addiu	v0,a2,1
4740951c:	24030002 	li	v1,2
47409520:	0080b021 	move	s6,a0
47409524:	afa5088c 	sw	a1,2188(sp)
47409528:	afa70894 	sw	a3,2196(sp)
4740952c:	12a3008b 	beq	s5,v1,4740975c <_disp_string_by_cut+0x284>
47409530:	afa20848 	sw	v0,2120(sp)
47409534:	3c0c4741 	lui	t4,0x4741
47409538:	258b7038 	addiu	t3,t4,28728
4740953c:	240a0004 	li	t2,4
47409540:	afab0850 	sw	t3,2128(sp)
47409544:	afaa0854 	sw	t2,2132(sp)
47409548:	8fa50850 	lw	a1,2128(sp)
4740954c:	02c02021 	move	a0,s6
47409550:	0dd04638 	jal	474118e0 <gui_dc_get_string_dist_x>
47409554:	02a03021 	move	a2,s5
47409558:	8fae088c 	lw	t6,2188(sp)
4740955c:	240d0002 	li	t5,2
47409560:	afa2084c 	sw	v0,2124(sp)
47409564:	afae0818 	sw	t6,2072(sp)
47409568:	12ad001d 	beq	s5,t5,474095e0 <_disp_string_by_cut+0x108>
4740956c:	24170001 	li	s7,1
47409570:	8fa5088c 	lw	a1,2188(sp)
47409574:	27a40018 	addiu	a0,sp,24
47409578:	0dd0453e 	jal	474114f8 <strncpy>
4740957c:	24060400 	li	a2,1024
47409580:	83af0018 	lb	t7,24(sp)
47409584:	27b00018 	addiu	s0,sp,24
47409588:	afb00818 	sw	s0,2072(sp)
4740958c:	11e00014 	beqz	t7,474095e0 <_disp_string_by_cut+0x108>
47409590:	02002021 	move	a0,s0
47409594:	24050009 	li	a1,9
47409598:	10000003 	b	474095a8 <_disp_string_by_cut+0xd0>
4740959c:	27a3001c 	addiu	v1,sp,28
474095a0:	1040000f 	beqz	v0,474095e0 <_disp_string_by_cut+0x108>
474095a4:	00000000 	nop
474095a8:	24840001 	addiu	a0,a0,1
474095ac:	80820000 	lb	v0,0(a0)
474095b0:	1445fffb 	bne	v0,a1,474095a0 <_disp_string_by_cut+0xc8>
474095b4:	00000000 	nop
474095b8:	26f70001 	addiu	s7,s7,1
474095bc:	a0800000 	sb	zero,0(a0)
474095c0:	2af1000a 	slti	s1,s7,10
474095c4:	24840001 	addiu	a0,a0,1
474095c8:	ac640800 	sw	a0,2048(v1)
474095cc:	12200004 	beqz	s1,474095e0 <_disp_string_by_cut+0x108>
474095d0:	24630004 	addiu	v1,v1,4
474095d4:	80820000 	lb	v0,0(a0)
474095d8:	5440fff4 	bnezl	v0,474095ac <_disp_string_by_cut+0xd4>
474095dc:	24840001 	addiu	a0,a0,1
474095e0:	1ae0004f 	blez	s7,47409720 <_disp_string_by_cut+0x248>
474095e4:	00009821 	move	s3,zero
474095e8:	0017f7c2 	srl	s8,s7,0x1f
474095ec:	02fec821 	addu	t9,s7,s8
474095f0:	0019c043 	sra	t8,t9,0x1
474095f4:	32f20001 	andi	s2,s7,0x1
474095f8:	00188023 	negu	s0,t8
474095fc:	27be0418 	addiu	s8,sp,1048
47409600:	27b10018 	addiu	s1,sp,24
47409604:	1000000b 	b	47409634 <_disp_string_by_cut+0x15c>
47409608:	afb20858 	sw	s2,2136(sp)
4740960c:	8e250800 	lw	a1,2048(s1)
47409610:	8fa70894 	lw	a3,2196(sp)
47409614:	27a60840 	addiu	a2,sp,2112
47409618:	26730001 	addiu	s3,s3,1
4740961c:	0dd04698 	jal	47411a60 <gui_dc_display_string_in_rect>
47409620:	afb50010 	sw	s5,16(sp)
47409624:	0277c82a 	slt	t9,s3,s7
47409628:	26100001 	addiu	s0,s0,1
4740962c:	1320003c 	beqz	t9,47409720 <_disp_string_by_cut+0x248>
47409630:	26310004 	addiu	s1,s1,4
47409634:	968a0006 	lhu	t2,6(s4)
47409638:	96890002 	lhu	t1,2(s4)
4740963c:	7c0a4620 	seh	t0,t2
47409640:	7c093e20 	seh	a3,t1
47409644:	01072823 	subu	a1,t0,a3
47409648:	00051fc2 	srl	v1,a1,0x1f
4740964c:	8fbf0858 	lw	ra,2136(sp)
47409650:	00a31021 	addu	v0,a1,v1
47409654:	00021843 	sra	v1,v0,0x1
47409658:	02c02021 	move	a0,s6
4740965c:	02a03021 	move	a2,s5
47409660:	17e00003 	bnez	ra,47409670 <_disp_string_by_cut+0x198>
47409664:	72051002 	mul	v0,s0,a1
47409668:	72055802 	mul	t3,s0,a1
4740966c:	01631021 	addu	v0,t3,v1
47409670:	8e250800 	lw	a1,2048(s1)
47409674:	968d0000 	lhu	t5,0(s4)
47409678:	968c0004 	lhu	t4,4(s4)
4740967c:	004a7021 	addu	t6,v0,t2
47409680:	00495021 	addu	t2,v0,t1
47409684:	a7aa0842 	sh	t2,2114(sp)
47409688:	a7ae0846 	sh	t6,2118(sp)
4740968c:	a7ad0840 	sh	t5,2112(sp)
47409690:	0dd04638 	jal	474118e0 <gui_dc_get_string_dist_x>
47409694:	a7ac0844 	sh	t4,2116(sp)
47409698:	8fa50848 	lw	a1,2120(sp)
4740969c:	8fa6084c 	lw	a2,2124(sp)
474096a0:	00a2482a 	slt	t1,a1,v0
474096a4:	00a63823 	subu	a3,a1,a2
474096a8:	02c02021 	move	a0,s6
474096ac:	1120ffd7 	beqz	t1,4740960c <_disp_string_by_cut+0x134>
474096b0:	03c03021 	move	a2,s8
474096b4:	0dd02478 	jal	474091e0 <sty_truncate_string_by_width>
474096b8:	8e250800 	lw	a1,2048(s1)
474096bc:	8fa4088c 	lw	a0,2188(sp)
474096c0:	0dd02463 	jal	4740918c <_string_is_null>
474096c4:	00409021 	move	s2,v0
474096c8:	240f0001 	li	t7,1
474096cc:	8fa50850 	lw	a1,2128(sp)
474096d0:	8fa60854 	lw	a2,2132(sp)
474096d4:	02c02021 	move	a0,s6
474096d8:	104f001d 	beq	v0,t7,47409750 <_disp_string_by_cut+0x278>
474096dc:	8fa70894 	lw	a3,2196(sp)
474096e0:	8e380800 	lw	t8,2048(s1)
474096e4:	26730001 	addiu	s3,s3,1
474096e8:	02582023 	subu	a0,s2,t8
474096ec:	0dd04570 	jal	474115c0 <memcpy>
474096f0:	03c42021 	addu	a0,s8,a0
474096f4:	8fb20894 	lw	s2,2196(sp)
474096f8:	02c02021 	move	a0,s6
474096fc:	03c02821 	move	a1,s8
47409700:	27a60840 	addiu	a2,sp,2112
47409704:	3247000c 	andi	a3,s2,0xc
47409708:	0dd04698 	jal	47411a60 <gui_dc_display_string_in_rect>
4740970c:	afb50010 	sw	s5,16(sp)
47409710:	0277c82a 	slt	t9,s3,s7
47409714:	26100001 	addiu	s0,s0,1
47409718:	1720ffc6 	bnez	t9,47409634 <_disp_string_by_cut+0x15c>
4740971c:	26310004 	addiu	s1,s1,4
47409720:	8fbf0884 	lw	ra,2180(sp)
47409724:	8fbe0880 	lw	s8,2176(sp)
47409728:	8fb7087c 	lw	s7,2172(sp)
4740972c:	8fb60878 	lw	s6,2168(sp)
47409730:	8fb50874 	lw	s5,2164(sp)
47409734:	8fb40870 	lw	s4,2160(sp)
47409738:	8fb3086c 	lw	s3,2156(sp)
4740973c:	8fb20868 	lw	s2,2152(sp)
47409740:	8fb10864 	lw	s1,2148(sp)
47409744:	8fb00860 	lw	s0,2144(sp)
47409748:	03e00008 	jr	ra
4740974c:	27bd0888 	addiu	sp,sp,2184
47409750:	8e250800 	lw	a1,2048(s1)
47409754:	1000ffb0 	b	47409618 <_disp_string_by_cut+0x140>
47409758:	27a60840 	addiu	a2,sp,2112
4740975c:	3c074741 	lui	a3,0x4741
47409760:	24e5703c 	addiu	a1,a3,28732
47409764:	24040008 	li	a0,8
47409768:	afa50850 	sw	a1,2128(sp)
4740976c:	1000ff76 	b	47409548 <_disp_string_by_cut+0x70>
47409770:	afa40854 	sw	a0,2132(sp)

47409774 <sty_get_string>:
47409774:	27bdffe0 	addiu	sp,sp,-32
47409778:	afbf0018 	sw	ra,24(sp)
4740977c:	3c024742 	lui	v0,0x4742
47409780:	00802821 	move	a1,a0
47409784:	8c448e00 	lw	a0,-29184(v0)
47409788:	27a60010 	addiu	a2,sp,16
4740978c:	27a70014 	addiu	a3,sp,20
47409790:	0dd0463e 	jal	474118f8 <gui_get_string_by_id>
47409794:	afa00010 	sw	zero,16(sp)
47409798:	8fbf0018 	lw	ra,24(sp)
4740979c:	03e00008 	jr	ra
474097a0:	27bd0020 	addiu	sp,sp,32

474097a4 <sty_draw_string_buf>:
474097a4:	27bdffd8 	addiu	sp,sp,-40
474097a8:	00c01821 	move	v1,a2
474097ac:	afbf0020 	sw	ra,32(sp)
474097b0:	27a60018 	addiu	a2,sp,24
474097b4:	10a00012 	beqz	a1,47409800 <sty_draw_string_buf+0x5c>
474097b8:	00001021 	move	v0,zero
474097bc:	8c6a0000 	lw	t2,0(v1)
474097c0:	8c6b0004 	lw	t3,4(v1)
474097c4:	8c6f000c 	lw	t7,12(v1)
474097c8:	8c6e0008 	lw	t6,8(v1)
474097cc:	3c024742 	lui	v0,0x4742
474097d0:	8c498dfc 	lw	t1,-29188(v0)
474097d4:	016f6021 	addu	t4,t3,t7
474097d8:	014e6821 	addu	t5,t2,t6
474097dc:	25a3ffff 	addiu	v1,t5,-1
474097e0:	2588ffff 	addiu	t0,t4,-1
474097e4:	a7a3001c 	sh	v1,28(sp)
474097e8:	a7a8001e 	sh	t0,30(sp)
474097ec:	afa90010 	sw	t1,16(sp)
474097f0:	a7aa0018 	sh	t2,24(sp)
474097f4:	0dd02536 	jal	474094d8 <_disp_string_by_cut>
474097f8:	a7ab001a 	sh	t3,26(sp)
474097fc:	24020001 	li	v0,1
47409800:	8fbf0020 	lw	ra,32(sp)
47409804:	03e00008 	jr	ra
47409808:	27bd0028 	addiu	sp,sp,40

4740980c <sty_draw_string_id>:
4740980c:	27bdffd8 	addiu	sp,sp,-40
47409810:	afb20020 	sw	s2,32(sp)
47409814:	afb1001c 	sw	s1,28(sp)
47409818:	afb00018 	sw	s0,24(sp)
4740981c:	00c09021 	move	s2,a2
47409820:	00e08821 	move	s1,a3
47409824:	afbf0024 	sw	ra,36(sp)
47409828:	00808021 	move	s0,a0
4740982c:	27a60010 	addiu	a2,sp,16
47409830:	27a70014 	addiu	a3,sp,20
47409834:	afa00010 	sw	zero,16(sp)
47409838:	14a00007 	bnez	a1,47409858 <sty_draw_string_id+0x4c>
4740983c:	00001021 	move	v0,zero
47409840:	8fbf0024 	lw	ra,36(sp)
47409844:	8fb20020 	lw	s2,32(sp)
47409848:	8fb1001c 	lw	s1,28(sp)
4740984c:	8fb00018 	lw	s0,24(sp)
47409850:	03e00008 	jr	ra
47409854:	27bd0028 	addiu	sp,sp,40
47409858:	3c024742 	lui	v0,0x4742
4740985c:	0dd0463e 	jal	474118f8 <gui_get_string_by_id>
47409860:	8c448e00 	lw	a0,-29184(v0)
47409864:	00402821 	move	a1,v0
47409868:	02002021 	move	a0,s0
4740986c:	02403021 	move	a2,s2
47409870:	0dd025e9 	jal	474097a4 <sty_draw_string_buf>
47409874:	02203821 	move	a3,s1
47409878:	8fbf0024 	lw	ra,36(sp)
4740987c:	8fb20020 	lw	s2,32(sp)
47409880:	8fb1001c 	lw	s1,28(sp)
47409884:	8fb00018 	lw	s0,24(sp)
47409888:	03e00008 	jr	ra
4740988c:	27bd0028 	addiu	sp,sp,40

47409890 <sty_draw_string_res_ext>:
47409890:	27bdff70 	addiu	sp,sp,-144
47409894:	afb20078 	sw	s2,120(sp)
47409898:	afb10074 	sw	s1,116(sp)
4740989c:	afb00070 	sw	s0,112(sp)
474098a0:	afbf0088 	sw	ra,136(sp)
474098a4:	afb50084 	sw	s5,132(sp)
474098a8:	afb40080 	sw	s4,128(sp)
474098ac:	afb3007c 	sw	s3,124(sp)
474098b0:	00a08021 	move	s0,a1
474098b4:	00c08821 	move	s1,a2
474098b8:	afa00068 	sw	zero,104(sp)
474098bc:	10a00005 	beqz	a1,474098d4 <sty_draw_string_res_ext+0x44>
474098c0:	00809021 	move	s2,a0
474098c4:	90a30019 	lbu	v1,25(a1)
474098c8:	24020001 	li	v0,1
474098cc:	1062000b 	beq	v1,v0,474098fc <sty_draw_string_res_ext+0x6c>
474098d0:	3c064742 	lui	a2,0x4742
474098d4:	8fbf0088 	lw	ra,136(sp)
474098d8:	8fb50084 	lw	s5,132(sp)
474098dc:	8fb40080 	lw	s4,128(sp)
474098e0:	8fb3007c 	lw	s3,124(sp)
474098e4:	8fb20078 	lw	s2,120(sp)
474098e8:	8fb10074 	lw	s1,116(sp)
474098ec:	8fb00070 	lw	s0,112(sp)
474098f0:	00001021 	move	v0,zero
474098f4:	03e00008 	jr	ra
474098f8:	27bd0090 	addiu	sp,sp,144
474098fc:	24d58e0c 	addiu	s5,a2,-29172
47409900:	0dd023fc 	jal	47408ff0 <_set_string_format>
47409904:	02a03021 	move	a2,s5
47409908:	1220005c 	beqz	s1,47409a7c <sty_draw_string_res_ext+0x1ec>
4740990c:	02209821 	move	s3,s1
47409910:	820a000a 	lb	t2,10(s0)
47409914:	8209000c 	lb	t1,12(s0)
47409918:	8202000e 	lb	v0,14(s0)
4740991c:	82030010 	lb	v1,16(s0)
47409920:	92060009 	lbu	a2,9(s0)
47409924:	9207000b 	lbu	a3,11(s0)
47409928:	9208000d 	lbu	t0,13(s0)
4740992c:	9219000f 	lbu	t9,15(s0)
47409930:	000a2200 	sll	a0,t2,0x8
47409934:	00092a00 	sll	a1,t1,0x8
47409938:	0002fa00 	sll	ra,v0,0x8
4740993c:	0003c200 	sll	t8,v1,0x8
47409940:	00865825 	or	t3,a0,a2
47409944:	00a75025 	or	t2,a1,a3
47409948:	03198825 	or	s1,t8,t9
4740994c:	03e8a025 	or	s4,ra,t0
47409950:	01517021 	addu	t6,t2,s1
47409954:	01747821 	addu	t7,t3,s4
47409958:	9209001f 	lbu	t1,31(s0)
4740995c:	25edffff 	addiu	t5,t7,-1
47409960:	25ccffff 	addiu	t4,t6,-1
47409964:	a7ad002c 	sh	t5,44(sp)
47409968:	a7ac002e 	sh	t4,46(sp)
4740996c:	a7ab0028 	sh	t3,40(sp)
47409970:	a7aa002a 	sh	t2,42(sp)
47409974:	15200016 	bnez	t1,474099d0 <sty_draw_string_res_ext+0x140>
47409978:	9211001a 	lbu	s1,26(s0)
4740997c:	3c0b4742 	lui	t3,0x4742
47409980:	8d708dfc 	lw	s0,-29188(t3)
47409984:	02602821 	move	a1,s3
47409988:	02203821 	move	a3,s1
4740998c:	02402021 	move	a0,s2
47409990:	27a60028 	addiu	a2,sp,40
47409994:	0dd02536 	jal	474094d8 <_disp_string_by_cut>
47409998:	afb00010 	sw	s0,16(sp)
4740999c:	02402021 	move	a0,s2
474099a0:	0dd02444 	jal	47409110 <_restore_string_format>
474099a4:	02a02821 	move	a1,s5
474099a8:	24020001 	li	v0,1
474099ac:	8fbf0088 	lw	ra,136(sp)
474099b0:	8fb50084 	lw	s5,132(sp)
474099b4:	8fb40080 	lw	s4,128(sp)
474099b8:	8fb3007c 	lw	s3,124(sp)
474099bc:	8fb20078 	lw	s2,120(sp)
474099c0:	8fb10074 	lw	s1,116(sp)
474099c4:	8fb00070 	lw	s0,112(sp)
474099c8:	03e00008 	jr	ra
474099cc:	27bd0090 	addiu	sp,sp,144
474099d0:	3c144742 	lui	s4,0x4742
474099d4:	8e868dfc 	lw	a2,-29188(s4)
474099d8:	02402021 	move	a0,s2
474099dc:	0dd04638 	jal	474118e0 <gui_dc_get_string_dist_x>
474099e0:	02602821 	move	a1,s3
474099e4:	8218000e 	lb	t8,14(s0)
474099e8:	920f000d 	lbu	t7,13(s0)
474099ec:	00187200 	sll	t6,t8,0x8
474099f0:	01cf6825 	or	t5,t6,t7
474099f4:	01a2602a 	slt	t4,t5,v0
474099f8:	5580001b 	bnezl	t4,47409a68 <sty_draw_string_res_ext+0x1d8>
474099fc:	3231000c 	andi	s1,s1,0xc
47409a00:	92060022 	lbu	a2,34(s0)
47409a04:	92030024 	lbu	v1,36(s0)
47409a08:	92040023 	lbu	a0,35(s0)
47409a0c:	92050021 	lbu	a1,33(s0)
47409a10:	8e998dfc 	lw	t9,-29188(s4)
47409a14:	82090020 	lb	t1,32(s0)
47409a18:	00033a00 	sll	a3,v1,0x8
47409a1c:	00064200 	sll	t0,a2,0x8
47409a20:	00e4f825 	or	ra,a3,a0
47409a24:	0105a025 	or	s4,t0,a1
47409a28:	02203821 	move	a3,s1
47409a2c:	02602821 	move	a1,s3
47409a30:	02402021 	move	a0,s2
47409a34:	27a60028 	addiu	a2,sp,40
47409a38:	27b30030 	addiu	s3,sp,48
47409a3c:	afa90014 	sw	t1,20(sp)
47409a40:	afbf0018 	sw	ra,24(sp)
47409a44:	afb90020 	sw	t9,32(sp)
47409a48:	afb30010 	sw	s3,16(sp)
47409a4c:	0dd0469e 	jal	47411a78 <gui_dc_set_scroll_string_in_rect>
47409a50:	afb4001c 	sw	s4,28(sp)
47409a54:	02402021 	move	a0,s2
47409a58:	0dd02444 	jal	47409110 <_restore_string_format>
47409a5c:	02a02821 	move	a1,s5
47409a60:	1000ffd2 	b	474099ac <sty_draw_string_res_ext+0x11c>
47409a64:	24020001 	li	v0,1
47409a68:	02402021 	move	a0,s2
47409a6c:	0dd04686 	jal	47411a18 <gui_dc_set_text_align>
47409a70:	02202821 	move	a1,s1
47409a74:	1000ffe3 	b	47409a04 <sty_draw_string_res_ext+0x174>
47409a78:	92060022 	lbu	a2,34(s0)
47409a7c:	9204001e 	lbu	a0,30(s0)
47409a80:	9207001d 	lbu	a3,29(s0)
47409a84:	3c084742 	lui	t0,0x4742
47409a88:	00042a00 	sll	a1,a0,0x8
47409a8c:	8d048e00 	lw	a0,-29184(t0)
47409a90:	00a72825 	or	a1,a1,a3
47409a94:	27a60068 	addiu	a2,sp,104
47409a98:	0dd0463e 	jal	474118f8 <gui_get_string_by_id>
47409a9c:	27a7006c 	addiu	a3,sp,108
47409aa0:	1000ff9b 	b	47409910 <sty_draw_string_res_ext+0x80>
47409aa4:	00409821 	move	s3,v0

47409aa8 <sty_draw_string_res>:
47409aa8:	09d02624 	j	47409890 <sty_draw_string_res_ext>
47409aac:	00003021 	move	a2,zero

47409ab0 <sty_create_scroll_string>:
47409ab0:	27bdffa8 	addiu	sp,sp,-88
47409ab4:	afb20040 	sw	s2,64(sp)
47409ab8:	afb1003c 	sw	s1,60(sp)
47409abc:	afb00038 	sw	s0,56(sp)
47409ac0:	afbf0054 	sw	ra,84(sp)
47409ac4:	afb60050 	sw	s6,80(sp)
47409ac8:	afb5004c 	sw	s5,76(sp)
47409acc:	afb40048 	sw	s4,72(sp)
47409ad0:	afb30044 	sw	s3,68(sp)
47409ad4:	00a08821 	move	s1,a1
47409ad8:	00c08021 	move	s0,a2
47409adc:	afa00030 	sw	zero,48(sp)
47409ae0:	10a00005 	beqz	a1,47409af8 <sty_create_scroll_string+0x48>
47409ae4:	00809021 	move	s2,a0
47409ae8:	90a30019 	lbu	v1,25(a1)
47409aec:	24020001 	li	v0,1
47409af0:	5062000c 	beql	v1,v0,47409b24 <sty_create_scroll_string+0x74>
47409af4:	90a6001f 	lbu	a2,31(a1)
47409af8:	00001021 	move	v0,zero
47409afc:	8fbf0054 	lw	ra,84(sp)
47409b00:	8fb60050 	lw	s6,80(sp)
47409b04:	8fb5004c 	lw	s5,76(sp)
47409b08:	8fb40048 	lw	s4,72(sp)
47409b0c:	8fb30044 	lw	s3,68(sp)
47409b10:	8fb20040 	lw	s2,64(sp)
47409b14:	8fb1003c 	lw	s1,60(sp)
47409b18:	8fb00038 	lw	s0,56(sp)
47409b1c:	03e00008 	jr	ra
47409b20:	27bd0058 	addiu	sp,sp,88
47409b24:	14c3fff5 	bne	a2,v1,47409afc <sty_create_scroll_string+0x4c>
47409b28:	00001021 	move	v0,zero
47409b2c:	3c034742 	lui	v1,0x4742
47409b30:	24768e0c 	addiu	s6,v1,-29172
47409b34:	0dd023fc 	jal	47408ff0 <_set_string_format>
47409b38:	02c03021 	move	a2,s6
47409b3c:	5200005c 	beqzl	s0,47409cb0 <sty_create_scroll_string+0x200>
47409b40:	9224001e 	lbu	a0,30(s1)
47409b44:	0dd0451e 	jal	47411478 <strlen>
47409b48:	02002021 	move	a0,s0
47409b4c:	afa20030 	sw	v0,48(sp)
47409b50:	3c154742 	lui	s5,0x4742
47409b54:	8ea68dfc 	lw	a2,-29188(s5)
47409b58:	02402021 	move	a0,s2
47409b5c:	0dd04638 	jal	474118e0 <gui_dc_get_string_dist_x>
47409b60:	02002821 	move	a1,s0
47409b64:	822d000e 	lb	t5,14(s1)
47409b68:	922c000d 	lbu	t4,13(s1)
47409b6c:	000d5a00 	sll	t3,t5,0x8
47409b70:	016c5025 	or	t2,t3,t4
47409b74:	0142482a 	slt	t1,t2,v0
47409b78:	1120ffe0 	beqz	t1,47409afc <sty_create_scroll_string+0x4c>
47409b7c:	00001021 	move	v0,zero
47409b80:	0dd046ca 	jal	47411b28 <malloc>
47409b84:	24040034 	li	a0,52
47409b88:	10400066 	beqz	v0,47409d24 <sty_create_scroll_string+0x274>
47409b8c:	0040a021 	move	s4,v0
47409b90:	00402021 	move	a0,v0
47409b94:	00002821 	move	a1,zero
47409b98:	0dd045f0 	jal	474117c0 <memset>
47409b9c:	24060034 	li	a2,52
47409ba0:	8fb80030 	lw	t8,48(sp)
47409ba4:	0dd046ca 	jal	47411b28 <malloc>
47409ba8:	27040002 	addiu	a0,t8,2
47409bac:	1040004a 	beqz	v0,47409cd8 <sty_create_scroll_string+0x228>
47409bb0:	00409821 	move	s3,v0
47409bb4:	8fac0030 	lw	t4,48(sp)
47409bb8:	00402021 	move	a0,v0
47409bbc:	25860002 	addiu	a2,t4,2
47409bc0:	0dd045f0 	jal	474117c0 <memset>
47409bc4:	00002821 	move	a1,zero
47409bc8:	8fa60030 	lw	a2,48(sp)
47409bcc:	02002821 	move	a1,s0
47409bd0:	0dd04570 	jal	474115c0 <memcpy>
47409bd4:	02602021 	move	a0,s3
47409bd8:	8229000a 	lb	t1,10(s1)
47409bdc:	822b000c 	lb	t3,12(s1)
47409be0:	822a000e 	lb	t2,14(s1)
47409be4:	82230010 	lb	v1,16(s1)
47409be8:	92240009 	lbu	a0,9(s1)
47409bec:	9225000b 	lbu	a1,11(s1)
47409bf0:	9228000d 	lbu	t0,13(s1)
47409bf4:	9230000f 	lbu	s0,15(s1)
47409bf8:	922f001a 	lbu	t7,26(s1)
47409bfc:	00093200 	sll	a2,t1,0x8
47409c00:	000b3a00 	sll	a3,t3,0x8
47409c04:	0003fa00 	sll	ra,v1,0x8
47409c08:	000a1200 	sll	v0,t2,0x8
47409c0c:	00c45825 	or	t3,a2,a0
47409c10:	00e55025 	or	t2,a3,a1
47409c14:	03f0c025 	or	t8,ra,s0
47409c18:	0048c825 	or	t9,v0,t0
47409c1c:	01797021 	addu	t6,t3,t9
47409c20:	31f0000c 	andi	s0,t7,0xc
47409c24:	01586821 	addu	t5,t2,t8
47409c28:	25ccffff 	addiu	t4,t6,-1
47409c2c:	25a9ffff 	addiu	t1,t5,-1
47409c30:	02402021 	move	a0,s2
47409c34:	02002821 	move	a1,s0
47409c38:	a7ac002c 	sh	t4,44(sp)
47409c3c:	a7a9002e 	sh	t1,46(sp)
47409c40:	a7ab0028 	sh	t3,40(sp)
47409c44:	0dd04686 	jal	47411a18 <gui_dc_set_text_align>
47409c48:	a7aa002a 	sh	t2,42(sp)
47409c4c:	92230022 	lbu	v1,34(s1)
47409c50:	92240024 	lbu	a0,36(s1)
47409c54:	92270023 	lbu	a3,35(s1)
47409c58:	92250021 	lbu	a1,33(s1)
47409c5c:	8eb98dfc 	lw	t9,-29188(s5)
47409c60:	82280020 	lb	t0,32(s1)
47409c64:	00033200 	sll	a2,v1,0x8
47409c68:	00041200 	sll	v0,a0,0x8
47409c6c:	0047f825 	or	ra,v0,a3
47409c70:	00c5a825 	or	s5,a2,a1
47409c74:	02003821 	move	a3,s0
47409c78:	02602821 	move	a1,s3
47409c7c:	02402021 	move	a0,s2
47409c80:	27a60028 	addiu	a2,sp,40
47409c84:	afa80014 	sw	t0,20(sp)
47409c88:	afbf0018 	sw	ra,24(sp)
47409c8c:	afb90020 	sw	t9,32(sp)
47409c90:	afb5001c 	sw	s5,28(sp)
47409c94:	0dd0469e 	jal	47411a78 <gui_dc_set_scroll_string_in_rect>
47409c98:	afb40010 	sw	s4,16(sp)
47409c9c:	02402021 	move	a0,s2
47409ca0:	0dd02444 	jal	47409110 <_restore_string_format>
47409ca4:	02c02821 	move	a1,s6
47409ca8:	1000ff94 	b	47409afc <sty_create_scroll_string+0x4c>
47409cac:	02801021 	move	v0,s4
47409cb0:	9227001d 	lbu	a3,29(s1)
47409cb4:	3c084742 	lui	t0,0x4742
47409cb8:	00042a00 	sll	a1,a0,0x8
47409cbc:	8d048e00 	lw	a0,-29184(t0)
47409cc0:	00a72825 	or	a1,a1,a3
47409cc4:	27a60030 	addiu	a2,sp,48
47409cc8:	0dd0463e 	jal	474118f8 <gui_get_string_by_id>
47409ccc:	27a70034 	addiu	a3,sp,52
47409cd0:	1000ff9f 	b	47409b50 <sty_create_scroll_string+0xa0>
47409cd4:	00408021 	move	s0,v0
47409cd8:	0dd04202 	jal	47410808 <__errno>
47409cdc:	3c154741 	lui	s5,0x4741
47409ce0:	0dd041ff 	jal	474107fc <getpid>
47409ce4:	00408021 	move	s0,v0
47409ce8:	3c134741 	lui	s3,0x4741
47409cec:	8e050000 	lw	a1,0(s0)
47409cf0:	3c114741 	lui	s1,0x4741
47409cf4:	26a42adc 	addiu	a0,s5,10972
47409cf8:	00403021 	move	a2,v0
47409cfc:	266741c4 	addiu	a3,s3,16836
47409d00:	2412041c 	li	s2,1052
47409d04:	263622d0 	addiu	s6,s1,8912
47409d08:	afb20010 	sw	s2,16(sp)
47409d0c:	0dd046c7 	jal	47411b1c <printf>
47409d10:	afb60014 	sw	s6,20(sp)
47409d14:	0dd046cd 	jal	47411b34 <free>
47409d18:	02802021 	move	a0,s4
47409d1c:	1000ff77 	b	47409afc <sty_create_scroll_string+0x4c>
47409d20:	00001021 	move	v0,zero
47409d24:	0dd04202 	jal	47410808 <__errno>
47409d28:	3c124741 	lui	s2,0x4741
47409d2c:	0dd041ff 	jal	474107fc <getpid>
47409d30:	00409821 	move	s3,v0
47409d34:	3c114741 	lui	s1,0x4741
47409d38:	8e650000 	lw	a1,0(s3)
47409d3c:	3c0f4741 	lui	t7,0x4741
47409d40:	24100410 	li	s0,1040
47409d44:	25ee22d0 	addiu	t6,t7,8912
47409d48:	26442adc 	addiu	a0,s2,10972
47409d4c:	00403021 	move	a2,v0
47409d50:	262741c4 	addiu	a3,s1,16836
47409d54:	afb00010 	sw	s0,16(sp)
47409d58:	0dd046c7 	jal	47411b1c <printf>
47409d5c:	afae0014 	sw	t6,20(sp)
47409d60:	1000ff66 	b	47409afc <sty_create_scroll_string+0x4c>
47409d64:	00001021 	move	v0,zero

47409d68 <sty_draw_scroll_string>:
47409d68:	27bdffd8 	addiu	sp,sp,-40
47409d6c:	afb20018 	sw	s2,24(sp)
47409d70:	00c09021 	move	s2,a2
47409d74:	0012102b 	sltu	v0,zero,s2
47409d78:	3c084742 	lui	t0,0x4742
47409d7c:	0005382b 	sltu	a3,zero,a1
47409d80:	afb3001c 	sw	s3,28(sp)
47409d84:	00e21824 	and	v1,a3,v0
47409d88:	25138e0c 	addiu	s3,t0,-29172
47409d8c:	afb10014 	sw	s1,20(sp)
47409d90:	afb00010 	sw	s0,16(sp)
47409d94:	afbf0020 	sw	ra,32(sp)
47409d98:	02603021 	move	a2,s3
47409d9c:	00a08821 	move	s1,a1
47409da0:	00808021 	move	s0,a0
47409da4:	14600008 	bnez	v1,47409dc8 <sty_draw_scroll_string+0x60>
47409da8:	00001021 	move	v0,zero
47409dac:	8fbf0020 	lw	ra,32(sp)
47409db0:	8fb3001c 	lw	s3,28(sp)
47409db4:	8fb20018 	lw	s2,24(sp)
47409db8:	8fb10014 	lw	s1,20(sp)
47409dbc:	8fb00010 	lw	s0,16(sp)
47409dc0:	03e00008 	jr	ra
47409dc4:	27bd0028 	addiu	sp,sp,40
47409dc8:	0dd023fc 	jal	47408ff0 <_set_string_format>
47409dcc:	00000000 	nop
47409dd0:	9225001a 	lbu	a1,26(s1)
47409dd4:	02002021 	move	a0,s0
47409dd8:	0dd04686 	jal	47411a18 <gui_dc_set_text_align>
47409ddc:	30a5000c 	andi	a1,a1,0xc
47409de0:	3c044742 	lui	a0,0x4742
47409de4:	8c868dfc 	lw	a2,-29188(a0)
47409de8:	02402821 	move	a1,s2
47409dec:	0dd0469b 	jal	47411a6c <gui_dc_scroll_string_in_rect>
47409df0:	02002021 	move	a0,s0
47409df4:	02002021 	move	a0,s0
47409df8:	0dd02444 	jal	47409110 <_restore_string_format>
47409dfc:	02602821 	move	a1,s3
47409e00:	8fbf0020 	lw	ra,32(sp)
47409e04:	8fb3001c 	lw	s3,28(sp)
47409e08:	8fb20018 	lw	s2,24(sp)
47409e0c:	8fb10014 	lw	s1,20(sp)
47409e10:	8fb00010 	lw	s0,16(sp)
47409e14:	24020001 	li	v0,1
47409e18:	03e00008 	jr	ra
47409e1c:	27bd0028 	addiu	sp,sp,40

47409e20 <sty_delete_scroll_string>:
47409e20:	27bdffe8 	addiu	sp,sp,-24
47409e24:	afb00010 	sw	s0,16(sp)
47409e28:	afbf0014 	sw	ra,20(sp)
47409e2c:	00808021 	move	s0,a0
47409e30:	10800006 	beqz	a0,47409e4c <sty_delete_scroll_string+0x2c>
47409e34:	00001021 	move	v0,zero
47409e38:	0dd046cd 	jal	47411b34 <free>
47409e3c:	8c840024 	lw	a0,36(a0)
47409e40:	0dd046cd 	jal	47411b34 <free>
47409e44:	02002021 	move	a0,s0
47409e48:	24020001 	li	v0,1
47409e4c:	8fbf0014 	lw	ra,20(sp)
47409e50:	8fb00010 	lw	s0,16(sp)
47409e54:	03e00008 	jr	ra
47409e58:	27bd0018 	addiu	sp,sp,24

47409e5c <sty_draw_picture_buf>:
47409e5c:	27bdffd8 	addiu	sp,sp,-40
47409e60:	afbf0020 	sw	ra,32(sp)
47409e64:	00e04021 	move	t0,a3
47409e68:	00c04821 	move	t1,a2
47409e6c:	10a0000b 	beqz	a1,47409e9c <sty_draw_picture_buf+0x40>
47409e70:	00001021 	move	v0,zero
47409e74:	8ce60000 	lw	a2,0(a3)
47409e78:	8d03000c 	lw	v1,12(t0)
47409e7c:	8ce70004 	lw	a3,4(a3)
47409e80:	8d0a0008 	lw	t2,8(t0)
47409e84:	afa30014 	sw	v1,20(sp)
47409e88:	afaa0010 	sw	t2,16(sp)
47409e8c:	0dd046a7 	jal	47411a9c <gui_dc_draw_bitmap_ext>
47409e90:	afa90018 	sw	t1,24(sp)
47409e94:	00021027 	nor	v0,zero,v0
47409e98:	000217c2 	srl	v0,v0,0x1f
47409e9c:	8fbf0020 	lw	ra,32(sp)
47409ea0:	03e00008 	jr	ra
47409ea4:	27bd0028 	addiu	sp,sp,40

47409ea8 <sty_draw_picture_id>:
47409ea8:	3c0a4742 	lui	t2,0x4742
47409eac:	8d438df8 	lw	v1,-29192(t2)
47409eb0:	27bdffe0 	addiu	sp,sp,-32
47409eb4:	00a04021 	move	t0,a1
47409eb8:	00c04821 	move	t1,a2
47409ebc:	afa70010 	sw	a3,16(sp)
47409ec0:	00602821 	move	a1,v1
47409ec4:	01003021 	move	a2,t0
47409ec8:	afbf0018 	sw	ra,24(sp)
47409ecc:	0dd046a1 	jal	47411a84 <gui_dc_show_picture>
47409ed0:	01203821 	move	a3,t1
47409ed4:	00021027 	nor	v0,zero,v0
47409ed8:	8fbf0018 	lw	ra,24(sp)
47409edc:	000217c2 	srl	v0,v0,0x1f
47409ee0:	03e00008 	jr	ra
47409ee4:	27bd0020 	addiu	sp,sp,32

47409ee8 <sty_draw_picture_res>:
47409ee8:	10a00005 	beqz	a1,47409f00 <sty_draw_picture_res+0x18>
47409eec:	00000000 	nop
47409ef0:	90a30011 	lbu	v1,17(a1)
47409ef4:	24020001 	li	v0,1
47409ef8:	50620003 	beql	v1,v0,47409f08 <sty_draw_picture_res+0x20>
47409efc:	80ab000c 	lb	t3,12(a1)
47409f00:	03e00008 	jr	ra
47409f04:	00001021 	move	v0,zero
47409f08:	80ac000a 	lb	t4,10(a1)
47409f0c:	90ad0013 	lbu	t5,19(a1)
47409f10:	90aa0012 	lbu	t2,18(a1)
47409f14:	90a90009 	lbu	t1,9(a1)
47409f18:	90a8000b 	lbu	t0,11(a1)
47409f1c:	000c3200 	sll	a2,t4,0x8
47409f20:	000d2a00 	sll	a1,t5,0x8
47409f24:	000b3a00 	sll	a3,t3,0x8
47409f28:	00aa2825 	or	a1,a1,t2
47409f2c:	00c93025 	or	a2,a2,t1
47409f30:	09d027aa 	j	47409ea8 <sty_draw_picture_id>
47409f34:	00e83825 	or	a3,a3,t0

47409f38 <sty_draw_picture_res_ext>:
47409f38:	27bdffd0 	addiu	sp,sp,-48
47409f3c:	afb20028 	sw	s2,40(sp)
47409f40:	afb10024 	sw	s1,36(sp)
47409f44:	afb00020 	sw	s0,32(sp)
47409f48:	afbf002c 	sw	ra,44(sp)
47409f4c:	00a08021 	move	s0,a1
47409f50:	00809021 	move	s2,a0
47409f54:	10a00006 	beqz	a1,47409f70 <sty_draw_picture_res_ext+0x38>
47409f58:	00c08821 	move	s1,a2
47409f5c:	90a30011 	lbu	v1,17(a1)
47409f60:	24020001 	li	v0,1
47409f64:	00c02821 	move	a1,a2
47409f68:	10620008 	beq	v1,v0,47409f8c <sty_draw_picture_res_ext+0x54>
47409f6c:	27a60010 	addiu	a2,sp,16
47409f70:	00001021 	move	v0,zero
47409f74:	8fbf002c 	lw	ra,44(sp)
47409f78:	8fb20028 	lw	s2,40(sp)
47409f7c:	8fb10024 	lw	s1,36(sp)
47409f80:	8fb00020 	lw	s0,32(sp)
47409f84:	03e00008 	jr	ra
47409f88:	27bd0030 	addiu	sp,sp,48
47409f8c:	3c074742 	lui	a3,0x4742
47409f90:	0dd0465c 	jal	47411970 <gui_bitmap_metrics>
47409f94:	8ce48df8 	lw	a0,-29192(a3)
47409f98:	02402021 	move	a0,s2
47409f9c:	04400022 	bltz	v0,4740a028 <sty_draw_picture_res_ext+0xf0>
47409fa0:	02202821 	move	a1,s1
47409fa4:	8211000a 	lb	s1,10(s0)
47409fa8:	820f000c 	lb	t7,12(s0)
47409fac:	820c0010 	lb	t4,16(s0)
47409fb0:	920b0009 	lbu	t3,9(s0)
47409fb4:	820d000e 	lb	t5,14(s0)
47409fb8:	9208000b 	lbu	t0,11(s0)
47409fbc:	00117200 	sll	t6,s1,0x8
47409fc0:	000f3a00 	sll	a3,t7,0x8
47409fc4:	9209000d 	lbu	t1,13(s0)
47409fc8:	920a000f 	lbu	t2,15(s0)
47409fcc:	01cb3025 	or	a2,t6,t3
47409fd0:	00e8f825 	or	ra,a3,t0
47409fd4:	000c1a00 	sll	v1,t4,0x8
47409fd8:	000d1200 	sll	v0,t5,0x8
47409fdc:	0049c825 	or	t9,v0,t1
47409fe0:	006a9025 	or	s2,v1,t2
47409fe4:	0006c040 	sll	t8,a2,0x1
47409fe8:	001f8840 	sll	s1,ra,0x1
47409fec:	97b00010 	lhu	s0,16(sp)
47409ff0:	97ae0012 	lhu	t6,18(sp)
47409ff4:	03197821 	addu	t7,t8,t9
47409ff8:	02326821 	addu	t5,s1,s2
47409ffc:	01f05823 	subu	t3,t7,s0
4740a000:	01ae5023 	subu	t2,t5,t6
4740a004:	000b67c2 	srl	t4,t3,0x1f
4740a008:	000a4fc2 	srl	t1,t2,0x1f
4740a00c:	016c3021 	addu	a2,t3,t4
4740a010:	01494021 	addu	t0,t2,t1
4740a014:	00063043 	sra	a2,a2,0x1
4740a018:	0dd027aa 	jal	47409ea8 <sty_draw_picture_id>
4740a01c:	00083843 	sra	a3,t0,0x1
4740a020:	1000ffd5 	b	47409f78 <sty_draw_picture_res_ext+0x40>
4740a024:	8fbf002c 	lw	ra,44(sp)
4740a028:	0dd027ba 	jal	47409ee8 <sty_draw_picture_res>
4740a02c:	02002821 	move	a1,s0
4740a030:	1000ffd1 	b	47409f78 <sty_draw_picture_res_ext+0x40>
4740a034:	8fbf002c 	lw	ra,44(sp)

4740a038 <sty_draw_picregion_res>:
4740a038:	27bdffd8 	addiu	sp,sp,-40
4740a03c:	00a01021 	move	v0,a1
4740a040:	afb00020 	sw	s0,32(sp)
4740a044:	afbf0024 	sw	ra,36(sp)
4740a048:	00808021 	move	s0,a0
4740a04c:	10400006 	beqz	v0,4740a068 <sty_draw_picregion_res+0x30>
4740a050:	30c5ffff 	andi	a1,a2,0xffff
4740a054:	90430011 	lbu	v1,17(v0)
4740a058:	00402021 	move	a0,v0
4740a05c:	24020001 	li	v0,1
4740a060:	10620007 	beq	v1,v0,4740a080 <sty_draw_picregion_res+0x48>
4740a064:	27a60010 	addiu	a2,sp,16
4740a068:	00001821 	move	v1,zero
4740a06c:	8fbf0024 	lw	ra,36(sp)
4740a070:	8fb00020 	lw	s0,32(sp)
4740a074:	00601021 	move	v0,v1
4740a078:	03e00008 	jr	ra
4740a07c:	27bd0028 	addiu	sp,sp,40
4740a080:	0dd041b2 	jal	474106c8 <get_picregion_frame>
4740a084:	00000000 	nop
4740a088:	02002021 	move	a0,s0
4740a08c:	0440fff7 	bltz	v0,4740a06c <sty_draw_picregion_res+0x34>
4740a090:	00001821 	move	v1,zero
4740a094:	97a5001e 	lhu	a1,30(sp)
4740a098:	87a60016 	lh	a2,22(sp)
4740a09c:	0dd027aa 	jal	47409ea8 <sty_draw_picture_id>
4740a0a0:	87a70018 	lh	a3,24(sp)
4740a0a4:	1000fff1 	b	4740a06c <sty_draw_picregion_res+0x34>
4740a0a8:	00401821 	move	v1,v0

4740a0ac <sty_draw_sub_picture_buf>:
4740a0ac:	00e04821 	move	t1,a3
4740a0b0:	2d220001 	sltiu	v0,t1,1
4740a0b4:	2ca70001 	sltiu	a3,a1,1
4740a0b8:	27bdffc8 	addiu	sp,sp,-56
4740a0bc:	00e21825 	or	v1,a3,v0
4740a0c0:	afbf0030 	sw	ra,48(sp)
4740a0c4:	00001021 	move	v0,zero
4740a0c8:	00c06021 	move	t4,a2
4740a0cc:	14600015 	bnez	v1,4740a124 <sty_draw_sub_picture_buf+0x78>
4740a0d0:	8fa80048 	lw	t0,72(sp)
4740a0d4:	11000014 	beqz	t0,4740a128 <sty_draw_sub_picture_buf+0x7c>
4740a0d8:	8fbf0030 	lw	ra,48(sp)
4740a0dc:	8d060000 	lw	a2,0(t0)
4740a0e0:	8d070004 	lw	a3,4(t0)
4740a0e4:	8d0a000c 	lw	t2,12(t0)
4740a0e8:	8d2b000c 	lw	t3,12(t1)
4740a0ec:	8d0e0008 	lw	t6,8(t0)
4740a0f0:	8d2d0000 	lw	t5,0(t1)
4740a0f4:	8d280004 	lw	t0,4(t1)
4740a0f8:	8d290008 	lw	t1,8(t1)
4740a0fc:	afae0010 	sw	t6,16(sp)
4740a100:	afaa0014 	sw	t2,20(sp)
4740a104:	afad0018 	sw	t5,24(sp)
4740a108:	afa8001c 	sw	t0,28(sp)
4740a10c:	afa90020 	sw	t1,32(sp)
4740a110:	afab0024 	sw	t3,36(sp)
4740a114:	0dd046aa 	jal	47411aa8 <gui_dc_draw_sub_bitmap_ext>
4740a118:	afac0028 	sw	t4,40(sp)
4740a11c:	00022027 	nor	a0,zero,v0
4740a120:	000417c2 	srl	v0,a0,0x1f
4740a124:	8fbf0030 	lw	ra,48(sp)
4740a128:	03e00008 	jr	ra
4740a12c:	27bd0038 	addiu	sp,sp,56

4740a130 <sty_draw_sub_picture_id>:
4740a130:	27bdffd8 	addiu	sp,sp,-40
4740a134:	8fa30038 	lw	v1,56(sp)
4740a138:	00c01021 	move	v0,a2
4740a13c:	00e05821 	move	t3,a3
4740a140:	afbf0020 	sw	ra,32(sp)
4740a144:	00403821 	move	a3,v0
4740a148:	00a03021 	move	a2,a1
4740a14c:	10600015 	beqz	v1,4740a1a4 <sty_draw_sub_picture_id+0x74>
4740a150:	00001021 	move	v0,zero
4740a154:	8c690000 	lw	t1,0(v1)
4740a158:	8c6a0004 	lw	t2,4(v1)
4740a15c:	8c78000c 	lw	t8,12(v1)
4740a160:	8c790008 	lw	t9,8(v1)
4740a164:	3c1f4742 	lui	ra,0x4742
4740a168:	01397821 	addu	t7,t1,t9
4740a16c:	01587021 	addu	t6,t2,t8
4740a170:	8fe58df8 	lw	a1,-29192(ra)
4740a174:	25edffff 	addiu	t5,t7,-1
4740a178:	25ccffff 	addiu	t4,t6,-1
4740a17c:	27a80018 	addiu	t0,sp,24
4740a180:	a7ad001c 	sh	t5,28(sp)
4740a184:	a7ac001e 	sh	t4,30(sp)
4740a188:	afab0010 	sw	t3,16(sp)
4740a18c:	afa80014 	sw	t0,20(sp)
4740a190:	a7a90018 	sh	t1,24(sp)
4740a194:	0dd046a4 	jal	47411a90 <gui_dc_show_sub_picture>
4740a198:	a7aa001a 	sh	t2,26(sp)
4740a19c:	00021827 	nor	v1,zero,v0
4740a1a0:	000317c2 	srl	v0,v1,0x1f
4740a1a4:	8fbf0020 	lw	ra,32(sp)
4740a1a8:	03e00008 	jr	ra
4740a1ac:	27bd0028 	addiu	sp,sp,40

4740a1b0 <sty_draw_bitmap>:
4740a1b0:	27bdffd8 	addiu	sp,sp,-40
4740a1b4:	afbf0020 	sw	ra,32(sp)
4740a1b8:	00a01821 	move	v1,a1
4740a1bc:	10a0000b 	beqz	a1,4740a1ec <sty_draw_bitmap+0x3c>
4740a1c0:	00001021 	move	v0,zero
4740a1c4:	94680004 	lhu	t0,4(v1)
4740a1c8:	94690000 	lhu	t1,0(v1)
4740a1cc:	8ca50008 	lw	a1,8(a1)
4740a1d0:	94630002 	lhu	v1,2(v1)
4740a1d4:	afa90010 	sw	t1,16(sp)
4740a1d8:	afa30014 	sw	v1,20(sp)
4740a1dc:	0dd046a7 	jal	47411a9c <gui_dc_draw_bitmap_ext>
4740a1e0:	afa80018 	sw	t0,24(sp)
4740a1e4:	00021027 	nor	v0,zero,v0
4740a1e8:	000217c2 	srl	v0,v0,0x1f
4740a1ec:	8fbf0020 	lw	ra,32(sp)
4740a1f0:	03e00008 	jr	ra
4740a1f4:	27bd0028 	addiu	sp,sp,40

4740a1f8 <sty_draw_sub_bitmap>:
4740a1f8:	27bdffc8 	addiu	sp,sp,-56
4740a1fc:	8fa90048 	lw	t1,72(sp)
4740a200:	00a04021 	move	t0,a1
4740a204:	2d220001 	sltiu	v0,t1,1
4740a208:	2ca50001 	sltiu	a1,a1,1
4740a20c:	00a21825 	or	v1,a1,v0
4740a210:	afbf0030 	sw	ra,48(sp)
4740a214:	00c06021 	move	t4,a2
4740a218:	00e06821 	move	t5,a3
4740a21c:	1460000f 	bnez	v1,4740a25c <sty_draw_sub_bitmap+0x64>
4740a220:	00002821 	move	a1,zero
4740a224:	8d260000 	lw	a2,0(t1)
4740a228:	04c0000d 	bltz	a2,4740a260 <sty_draw_sub_bitmap+0x68>
4740a22c:	8fbf0030 	lw	ra,48(sp)
4740a230:	950a0000 	lhu	t2,0(t0)
4740a234:	00ca382a 	slt	a3,a2,t2
4740a238:	10e00009 	beqz	a3,4740a260 <sty_draw_sub_bitmap+0x68>
4740a23c:	00000000 	nop
4740a240:	8d220004 	lw	v0,4(t1)
4740a244:	04420007 	bltzl	v0,4740a264 <sty_draw_sub_bitmap+0x6c>
4740a248:	00a01021 	move	v0,a1
4740a24c:	950b0002 	lhu	t3,2(t0)
4740a250:	004b702a 	slt	t6,v0,t3
4740a254:	15c00005 	bnez	t6,4740a26c <sty_draw_sub_bitmap+0x74>
4740a258:	00403821 	move	a3,v0
4740a25c:	8fbf0030 	lw	ra,48(sp)
4740a260:	00a01021 	move	v0,a1
4740a264:	03e00008 	jr	ra
4740a268:	27bd0038 	addiu	sp,sp,56
4740a26c:	8d050008 	lw	a1,8(t0)
4740a270:	8d2f000c 	lw	t7,12(t1)
4740a274:	95080004 	lhu	t0,4(t0)
4740a278:	8d380008 	lw	t8,8(t1)
4740a27c:	afac0018 	sw	t4,24(sp)
4740a280:	afad001c 	sw	t5,28(sp)
4740a284:	afaa0020 	sw	t2,32(sp)
4740a288:	afab0024 	sw	t3,36(sp)
4740a28c:	afb80010 	sw	t8,16(sp)
4740a290:	afaf0014 	sw	t7,20(sp)
4740a294:	0dd046aa 	jal	47411aa8 <gui_dc_draw_sub_bitmap_ext>
4740a298:	afa80028 	sw	t0,40(sp)
4740a29c:	00022027 	nor	a0,zero,v0
4740a2a0:	00042fc2 	srl	a1,a0,0x1f
4740a2a4:	8fbf0030 	lw	ra,48(sp)
4740a2a8:	00a01021 	move	v0,a1
4740a2ac:	03e00008 	jr	ra
4740a2b0:	27bd0038 	addiu	sp,sp,56

4740a2b4 <sty_create_bitmap>:
4740a2b4:	27bdffd0 	addiu	sp,sp,-48
4740a2b8:	afb30024 	sw	s3,36(sp)
4740a2bc:	00809821 	move	s3,a0
4740a2c0:	2404000c 	li	a0,12
4740a2c4:	afb1001c 	sw	s1,28(sp)
4740a2c8:	afbf0028 	sw	ra,40(sp)
4740a2cc:	afb20020 	sw	s2,32(sp)
4740a2d0:	0dd046ca 	jal	47411b28 <malloc>
4740a2d4:	afb00018 	sw	s0,24(sp)
4740a2d8:	1040005f 	beqz	v0,4740a458 <sty_create_bitmap+0x1a4>
4740a2dc:	00408821 	move	s1,v0
4740a2e0:	3c124742 	lui	s2,0x4742
4740a2e4:	8e448df8 	lw	a0,-29192(s2)
4740a2e8:	02602821 	move	a1,s3
4740a2ec:	0dd0465c 	jal	47411970 <gui_bitmap_metrics>
4740a2f0:	00403021 	move	a2,v0
4740a2f4:	04400036 	bltz	v0,4740a3d0 <sty_create_bitmap+0x11c>
4740a2f8:	00000000 	nop
4740a2fc:	96250000 	lhu	a1,0(s1)
4740a300:	96230002 	lhu	v1,2(s1)
4740a304:	96260004 	lhu	a2,4(s1)
4740a308:	70a31002 	mul	v0,a1,v1
4740a30c:	24050011 	li	a1,17
4740a310:	70468002 	mul	s0,v0,a2
4740a314:	0dd046e8 	jal	47411ba0 <sys_mem_allocate>
4740a318:	02002021 	move	a0,s0
4740a31c:	10400011 	beqz	v0,4740a364 <sty_create_bitmap+0xb0>
4740a320:	ae220008 	sw	v0,8(s1)
4740a324:	8e448df8 	lw	a0,-29192(s2)
4740a328:	02602821 	move	a1,s3
4740a32c:	00403021 	move	a2,v0
4740a330:	02003821 	move	a3,s0
4740a334:	0dd04653 	jal	4741194c <gui_load_bitmap_into_buffer>
4740a338:	afb10010 	sw	s1,16(sp)
4740a33c:	04400030 	bltz	v0,4740a400 <sty_create_bitmap+0x14c>
4740a340:	02201821 	move	v1,s1
4740a344:	8fbf0028 	lw	ra,40(sp)
4740a348:	8fb30024 	lw	s3,36(sp)
4740a34c:	8fb20020 	lw	s2,32(sp)
4740a350:	8fb1001c 	lw	s1,28(sp)
4740a354:	8fb00018 	lw	s0,24(sp)
4740a358:	00601021 	move	v0,v1
4740a35c:	03e00008 	jr	ra
4740a360:	27bd0030 	addiu	sp,sp,48
4740a364:	0dd04202 	jal	47410808 <__errno>
4740a368:	00000000 	nop
4740a36c:	0dd041ff 	jal	474107fc <getpid>
4740a370:	00409021 	move	s2,v0
4740a374:	3c094741 	lui	t1,0x4741
4740a378:	3c084741 	lui	t0,0x4741
4740a37c:	8e450000 	lw	a1,0(s2)
4740a380:	25243834 	addiu	a0,t1,14388
4740a384:	00403021 	move	a2,v0
4740a388:	250741c4 	addiu	a3,t0,16836
4740a38c:	240305e3 	li	v1,1507
4740a390:	3c0b4741 	lui	t3,0x4741
4740a394:	256a22ec 	addiu	t2,t3,8940
4740a398:	afa30010 	sw	v1,16(sp)
4740a39c:	0dd046c7 	jal	47411b1c <printf>
4740a3a0:	afaa0014 	sw	t2,20(sp)
4740a3a4:	0dd046cd 	jal	47411b34 <free>
4740a3a8:	02202021 	move	a0,s1
4740a3ac:	00001821 	move	v1,zero
4740a3b0:	8fbf0028 	lw	ra,40(sp)
4740a3b4:	8fb30024 	lw	s3,36(sp)
4740a3b8:	8fb20020 	lw	s2,32(sp)
4740a3bc:	8fb1001c 	lw	s1,28(sp)
4740a3c0:	8fb00018 	lw	s0,24(sp)
4740a3c4:	00601021 	move	v0,v1
4740a3c8:	03e00008 	jr	ra
4740a3cc:	27bd0030 	addiu	sp,sp,48
4740a3d0:	0dd04202 	jal	47410808 <__errno>
4740a3d4:	00000000 	nop
4740a3d8:	0dd041ff 	jal	474107fc <getpid>
4740a3dc:	00408021 	move	s0,v0
4740a3e0:	3c044741 	lui	a0,0x4741
4740a3e4:	3c074741 	lui	a3,0x4741
4740a3e8:	8e050000 	lw	a1,0(s0)
4740a3ec:	248441d0 	addiu	a0,a0,16848
4740a3f0:	00403021 	move	a2,v0
4740a3f4:	24e741c4 	addiu	a3,a3,16836
4740a3f8:	1000ffe5 	b	4740a390 <sty_create_bitmap+0xdc>
4740a3fc:	240305d9 	li	v1,1497
4740a400:	0dd04202 	jal	47410808 <__errno>
4740a404:	00000000 	nop
4740a408:	0dd041ff 	jal	474107fc <getpid>
4740a40c:	00408021 	move	s0,v0
4740a410:	8e050000 	lw	a1,0(s0)
4740a414:	3c194741 	lui	t9,0x4741
4740a418:	3c044741 	lui	a0,0x4741
4740a41c:	3c074741 	lui	a3,0x4741
4740a420:	241f05eb 	li	ra,1515
4740a424:	273822ec 	addiu	t8,t9,8940
4740a428:	2484420c 	addiu	a0,a0,16908
4740a42c:	00403021 	move	a2,v0
4740a430:	24e741c4 	addiu	a3,a3,16836
4740a434:	afbf0010 	sw	ra,16(sp)
4740a438:	0dd046c7 	jal	47411b1c <printf>
4740a43c:	afb80014 	sw	t8,20(sp)
4740a440:	0dd046eb 	jal	47411bac <sys_mem_free>
4740a444:	8e240008 	lw	a0,8(s1)
4740a448:	0dd046cd 	jal	47411b34 <free>
4740a44c:	02202021 	move	a0,s1
4740a450:	1000ffd7 	b	4740a3b0 <sty_create_bitmap+0xfc>
4740a454:	00001821 	move	v1,zero
4740a458:	0dd04202 	jal	47410808 <__errno>
4740a45c:	3c114741 	lui	s1,0x4741
4740a460:	0dd041ff 	jal	474107fc <getpid>
4740a464:	00409821 	move	s3,v0
4740a468:	8e650000 	lw	a1,0(s3)
4740a46c:	3c0f4741 	lui	t7,0x4741
4740a470:	3c0d4741 	lui	t5,0x4741
4740a474:	240e05f3 	li	t6,1523
4740a478:	25ac22ec 	addiu	t4,t5,8940
4740a47c:	26243834 	addiu	a0,s1,14388
4740a480:	00403021 	move	a2,v0
4740a484:	25e741c4 	addiu	a3,t7,16836
4740a488:	afae0010 	sw	t6,16(sp)
4740a48c:	0dd046c7 	jal	47411b1c <printf>
4740a490:	afac0014 	sw	t4,20(sp)
4740a494:	1000ffc6 	b	4740a3b0 <sty_create_bitmap+0xfc>
4740a498:	00001821 	move	v1,zero

4740a49c <sty_create_sub_bitmap>:
4740a49c:	27bdffb8 	addiu	sp,sp,-72
4740a4a0:	afb40040 	sw	s4,64(sp)
4740a4a4:	0080a021 	move	s4,a0
4740a4a8:	2404000c 	li	a0,12
4740a4ac:	afb10034 	sw	s1,52(sp)
4740a4b0:	afb00030 	sw	s0,48(sp)
4740a4b4:	afbf0044 	sw	ra,68(sp)
4740a4b8:	afb3003c 	sw	s3,60(sp)
4740a4bc:	afb20038 	sw	s2,56(sp)
4740a4c0:	0dd046ca 	jal	47411b28 <malloc>
4740a4c4:	00a08021 	move	s0,a1
4740a4c8:	10400074 	beqz	v0,4740a69c <sty_create_sub_bitmap+0x200>
4740a4cc:	00408821 	move	s1,v0
4740a4d0:	3c134742 	lui	s3,0x4742
4740a4d4:	8e648df8 	lw	a0,-29192(s3)
4740a4d8:	02802821 	move	a1,s4
4740a4dc:	0dd0465c 	jal	47411970 <gui_bitmap_metrics>
4740a4e0:	00403021 	move	a2,v0
4740a4e4:	0440004b 	bltz	v0,4740a614 <sty_create_sub_bitmap+0x178>
4740a4e8:	00000000 	nop
4740a4ec:	8e050008 	lw	a1,8(s0)
4740a4f0:	8e06000c 	lw	a2,12(s0)
4740a4f4:	30a8ffff 	andi	t0,a1,0xffff
4740a4f8:	30c9ffff 	andi	t1,a2,0xffff
4740a4fc:	71091802 	mul	v1,t0,t1
4740a500:	96220004 	lhu	v0,4(s1)
4740a504:	a6250000 	sh	a1,0(s1)
4740a508:	70629002 	mul	s2,v1,v0
4740a50c:	a6260002 	sh	a2,2(s1)
4740a510:	02402021 	move	a0,s2
4740a514:	0dd046e8 	jal	47411ba0 <sys_mem_allocate>
4740a518:	24050011 	li	a1,17
4740a51c:	00403021 	move	a2,v0
4740a520:	10400020 	beqz	v0,4740a5a4 <sty_create_sub_bitmap+0x108>
4740a524:	ae220008 	sw	v0,8(s1)
4740a528:	8e03000c 	lw	v1,12(s0)
4740a52c:	8e0f0000 	lw	t7,0(s0)
4740a530:	8e0e0004 	lw	t6,4(s0)
4740a534:	8e020008 	lw	v0,8(s0)
4740a538:	8e648df8 	lw	a0,-29192(s3)
4740a53c:	01e23821 	addu	a3,t7,v0
4740a540:	01c3f821 	addu	ra,t6,v1
4740a544:	24f9ffff 	addiu	t9,a3,-1
4740a548:	27f8ffff 	addiu	t8,ra,-1
4740a54c:	02802821 	move	a1,s4
4740a550:	02403821 	move	a3,s2
4740a554:	27b40018 	addiu	s4,sp,24
4740a558:	27b30028 	addiu	s3,sp,40
4740a55c:	a7b9002c 	sh	t9,44(sp)
4740a560:	a7b8002e 	sh	t8,46(sp)
4740a564:	afb40010 	sw	s4,16(sp)
4740a568:	afb30014 	sw	s3,20(sp)
4740a56c:	a7af0028 	sh	t7,40(sp)
4740a570:	0dd04659 	jal	47411964 <gui_load_sub_bitmap_into_buffer>
4740a574:	a7ae002a 	sh	t6,42(sp)
4740a578:	04400032 	bltz	v0,4740a644 <sty_create_sub_bitmap+0x1a8>
4740a57c:	02201821 	move	v1,s1
4740a580:	8fbf0044 	lw	ra,68(sp)
4740a584:	8fb40040 	lw	s4,64(sp)
4740a588:	8fb3003c 	lw	s3,60(sp)
4740a58c:	8fb20038 	lw	s2,56(sp)
4740a590:	8fb10034 	lw	s1,52(sp)
4740a594:	8fb00030 	lw	s0,48(sp)
4740a598:	00601021 	move	v0,v1
4740a59c:	03e00008 	jr	ra
4740a5a0:	27bd0048 	addiu	sp,sp,72
4740a5a4:	0dd04202 	jal	47410808 <__errno>
4740a5a8:	00000000 	nop
4740a5ac:	0dd041ff 	jal	474107fc <getpid>
4740a5b0:	00409021 	move	s2,v0
4740a5b4:	3c0b4741 	lui	t3,0x4741
4740a5b8:	3c0a4741 	lui	t2,0x4741
4740a5bc:	8e450000 	lw	a1,0(s2)
4740a5c0:	25643834 	addiu	a0,t3,14388
4740a5c4:	00403021 	move	a2,v0
4740a5c8:	254741c4 	addiu	a3,t2,16836
4740a5cc:	24030629 	li	v1,1577
4740a5d0:	3c0d4741 	lui	t5,0x4741
4740a5d4:	25ac2300 	addiu	t4,t5,8960
4740a5d8:	afa30010 	sw	v1,16(sp)
4740a5dc:	0dd046c7 	jal	47411b1c <printf>
4740a5e0:	afac0014 	sw	t4,20(sp)
4740a5e4:	0dd046cd 	jal	47411b34 <free>
4740a5e8:	02202021 	move	a0,s1
4740a5ec:	00001821 	move	v1,zero
4740a5f0:	8fbf0044 	lw	ra,68(sp)
4740a5f4:	8fb40040 	lw	s4,64(sp)
4740a5f8:	8fb3003c 	lw	s3,60(sp)
4740a5fc:	8fb20038 	lw	s2,56(sp)
4740a600:	8fb10034 	lw	s1,52(sp)
4740a604:	8fb00030 	lw	s0,48(sp)
4740a608:	00601021 	move	v0,v1
4740a60c:	03e00008 	jr	ra
4740a610:	27bd0048 	addiu	sp,sp,72
4740a614:	0dd04202 	jal	47410808 <__errno>
4740a618:	00000000 	nop
4740a61c:	0dd041ff 	jal	474107fc <getpid>
4740a620:	00408021 	move	s0,v0
4740a624:	3c044741 	lui	a0,0x4741
4740a628:	3c074741 	lui	a3,0x4741
4740a62c:	8e050000 	lw	a1,0(s0)
4740a630:	248441d0 	addiu	a0,a0,16848
4740a634:	00403021 	move	a2,v0
4740a638:	24e741c4 	addiu	a3,a3,16836
4740a63c:	1000ffe4 	b	4740a5d0 <sty_create_sub_bitmap+0x134>
4740a640:	2403061d 	li	v1,1565
4740a644:	0dd04202 	jal	47410808 <__errno>
4740a648:	00000000 	nop
4740a64c:	0dd041ff 	jal	474107fc <getpid>
4740a650:	00409821 	move	s3,v0
4740a654:	8e650000 	lw	a1,0(s3)
4740a658:	3c0d4741 	lui	t5,0x4741
4740a65c:	3c0b4741 	lui	t3,0x4741
4740a660:	3c064741 	lui	a2,0x4741
4740a664:	24c44244 	addiu	a0,a2,16964
4740a668:	240c0636 	li	t4,1590
4740a66c:	256a2300 	addiu	t2,t3,8960
4740a670:	00403021 	move	a2,v0
4740a674:	25a741c4 	addiu	a3,t5,16836
4740a678:	afac0010 	sw	t4,16(sp)
4740a67c:	0dd046c7 	jal	47411b1c <printf>
4740a680:	afaa0014 	sw	t2,20(sp)
4740a684:	0dd046eb 	jal	47411bac <sys_mem_free>
4740a688:	8e240008 	lw	a0,8(s1)
4740a68c:	0dd046cd 	jal	47411b34 <free>
4740a690:	02202021 	move	a0,s1
4740a694:	1000ffd6 	b	4740a5f0 <sty_create_sub_bitmap+0x154>
4740a698:	00001821 	move	v1,zero
4740a69c:	0dd04202 	jal	47410808 <__errno>
4740a6a0:	3c104741 	lui	s0,0x4741
4740a6a4:	0dd041ff 	jal	474107fc <getpid>
4740a6a8:	00409021 	move	s2,v0
4740a6ac:	8e450000 	lw	a1,0(s2)
4740a6b0:	3c094741 	lui	t1,0x4741
4740a6b4:	3c044741 	lui	a0,0x4741
4740a6b8:	2408063e 	li	t0,1598
4740a6bc:	24843834 	addiu	a0,a0,14388
4740a6c0:	00403021 	move	a2,v0
4740a6c4:	252741c4 	addiu	a3,t1,16836
4740a6c8:	26112300 	addiu	s1,s0,8960
4740a6cc:	afa80010 	sw	t0,16(sp)
4740a6d0:	0dd046c7 	jal	47411b1c <printf>
4740a6d4:	afb10014 	sw	s1,20(sp)
4740a6d8:	1000ffc5 	b	4740a5f0 <sty_create_sub_bitmap+0x154>
4740a6dc:	00001821 	move	v1,zero

4740a6e0 <sty_delete_bitmap>:
4740a6e0:	27bdffe8 	addiu	sp,sp,-24
4740a6e4:	afb00010 	sw	s0,16(sp)
4740a6e8:	afbf0014 	sw	ra,20(sp)
4740a6ec:	00808021 	move	s0,a0
4740a6f0:	10800007 	beqz	a0,4740a710 <sty_delete_bitmap+0x30>
4740a6f4:	00001021 	move	v0,zero
4740a6f8:	8c820008 	lw	v0,8(a0)
4740a6fc:	14400008 	bnez	v0,4740a720 <sty_delete_bitmap+0x40>
4740a700:	00402021 	move	a0,v0
4740a704:	0dd046cd 	jal	47411b34 <free>
4740a708:	02002021 	move	a0,s0
4740a70c:	24020001 	li	v0,1
4740a710:	8fbf0014 	lw	ra,20(sp)
4740a714:	8fb00010 	lw	s0,16(sp)
4740a718:	03e00008 	jr	ra
4740a71c:	27bd0018 	addiu	sp,sp,24
4740a720:	0dd046eb 	jal	47411bac <sys_mem_free>
4740a724:	00000000 	nop
4740a728:	0dd046cd 	jal	47411b34 <free>
4740a72c:	02002021 	move	a0,s0
4740a730:	1000fff7 	b	4740a710 <sty_delete_bitmap+0x30>
4740a734:	24020001 	li	v0,1

4740a738 <sty_save_bitmap>:
4740a738:	27bdffc8 	addiu	sp,sp,-56
4740a73c:	afb20028 	sw	s2,40(sp)
4740a740:	00a09021 	move	s2,a1
4740a744:	2e430001 	sltiu	v1,s2,1
4740a748:	2c850001 	sltiu	a1,a0,1
4740a74c:	00a31025 	or	v0,a1,v1
4740a750:	afb3002c 	sw	s3,44(sp)
4740a754:	afbf0030 	sw	ra,48(sp)
4740a758:	afb10024 	sw	s1,36(sp)
4740a75c:	afb00020 	sw	s0,32(sp)
4740a760:	10400019 	beqz	v0,4740a7c8 <sty_save_bitmap+0x90>
4740a764:	00809821 	move	s3,a0
4740a768:	0dd04202 	jal	47410808 <__errno>
4740a76c:	00000000 	nop
4740a770:	0dd041ff 	jal	474107fc <getpid>
4740a774:	00408021 	move	s0,v0
4740a778:	8e050000 	lw	a1,0(s0)
4740a77c:	3c044741 	lui	a0,0x4741
4740a780:	3c074741 	lui	a3,0x4741
4740a784:	3c094741 	lui	t1,0x4741
4740a788:	240a0688 	li	t2,1672
4740a78c:	25282318 	addiu	t0,t1,8984
4740a790:	24844280 	addiu	a0,a0,17024
4740a794:	00403021 	move	a2,v0
4740a798:	24e741c4 	addiu	a3,a3,16836
4740a79c:	afaa0010 	sw	t2,16(sp)
4740a7a0:	0dd046c7 	jal	47411b1c <printf>
4740a7a4:	afa80014 	sw	t0,20(sp)
4740a7a8:	00001021 	move	v0,zero
4740a7ac:	8fbf0030 	lw	ra,48(sp)
4740a7b0:	8fb3002c 	lw	s3,44(sp)
4740a7b4:	8fb20028 	lw	s2,40(sp)
4740a7b8:	8fb10024 	lw	s1,36(sp)
4740a7bc:	8fb00020 	lw	s0,32(sp)
4740a7c0:	03e00008 	jr	ra
4740a7c4:	27bd0038 	addiu	sp,sp,56
4740a7c8:	0dd04250 	jal	47410940 <open>
4740a7cc:	24050201 	li	a1,513
4740a7d0:	0440001e 	bltz	v0,4740a84c <sty_save_bitmap+0x114>
4740a7d4:	00408821 	move	s1,v0
4740a7d8:	00402021 	move	a0,v0
4740a7dc:	02402821 	move	a1,s2
4740a7e0:	0dd04244 	jal	47410910 <write>
4740a7e4:	2406000c 	li	a2,12
4740a7e8:	240c000c 	li	t4,12
4740a7ec:	104c0028 	beq	v0,t4,4740a890 <sty_save_bitmap+0x158>
4740a7f0:	00409821 	move	s3,v0
4740a7f4:	0dd0422c 	jal	474108b0 <close>
4740a7f8:	02202021 	move	a0,s1
4740a7fc:	0dd04202 	jal	47410808 <__errno>
4740a800:	00000000 	nop
4740a804:	0dd041ff 	jal	474107fc <getpid>
4740a808:	00409021 	move	s2,v0
4740a80c:	3c184741 	lui	t8,0x4741
4740a810:	3c0e4741 	lui	t6,0x4741
4740a814:	3c0d4741 	lui	t5,0x4741
4740a818:	24030699 	li	v1,1689
4740a81c:	270f2318 	addiu	t7,t8,8984
4740a820:	8e450000 	lw	a1,0(s2)
4740a824:	25c442b4 	addiu	a0,t6,17076
4740a828:	00403021 	move	a2,v0
4740a82c:	25a741c4 	addiu	a3,t5,16836
4740a830:	afa30010 	sw	v1,16(sp)
4740a834:	afaf0014 	sw	t7,20(sp)
4740a838:	afb30018 	sw	s3,24(sp)
4740a83c:	0dd046c7 	jal	47411b1c <printf>
4740a840:	00000000 	nop
4740a844:	1000ffd9 	b	4740a7ac <sty_save_bitmap+0x74>
4740a848:	00001021 	move	v0,zero
4740a84c:	0dd04202 	jal	47410808 <__errno>
4740a850:	00000000 	nop
4740a854:	0dd041ff 	jal	474107fc <getpid>
4740a858:	00408821 	move	s1,v0
4740a85c:	8e250000 	lw	a1,0(s1)
4740a860:	3c064741 	lui	a2,0x4741
4740a864:	3c0b4741 	lui	t3,0x4741
4740a868:	3c184741 	lui	t8,0x4741
4740a86c:	24c442f8 	addiu	a0,a2,17144
4740a870:	24030690 	li	v1,1680
4740a874:	270f2318 	addiu	t7,t8,8984
4740a878:	00403021 	move	a2,v0
4740a87c:	256741c4 	addiu	a3,t3,16836
4740a880:	afa30010 	sw	v1,16(sp)
4740a884:	afaf0014 	sw	t7,20(sp)
4740a888:	1000ffec 	b	4740a83c <sty_save_bitmap+0x104>
4740a88c:	afb30018 	sw	s3,24(sp)
4740a890:	96450000 	lhu	a1,0(s2)
4740a894:	96420002 	lhu	v0,2(s2)
4740a898:	965f0004 	lhu	ra,4(s2)
4740a89c:	70a2c802 	mul	t9,a1,v0
4740a8a0:	8e450008 	lw	a1,8(s2)
4740a8a4:	733f9802 	mul	s3,t9,ra
4740a8a8:	02202021 	move	a0,s1
4740a8ac:	0dd04244 	jal	47410910 <write>
4740a8b0:	02603021 	move	a2,s3
4740a8b4:	10530016 	beq	v0,s3,4740a910 <sty_save_bitmap+0x1d8>
4740a8b8:	00409021 	move	s2,v0
4740a8bc:	0dd0422c 	jal	474108b0 <close>
4740a8c0:	02202021 	move	a0,s1
4740a8c4:	0dd04202 	jal	47410808 <__errno>
4740a8c8:	00000000 	nop
4740a8cc:	0dd041ff 	jal	474107fc <getpid>
4740a8d0:	00408021 	move	s0,v0
4740a8d4:	8e050000 	lw	a1,0(s0)
4740a8d8:	3c074741 	lui	a3,0x4741
4740a8dc:	3c0a4741 	lui	t2,0x4741
4740a8e0:	3c084741 	lui	t0,0x4741
4740a8e4:	24e44334 	addiu	a0,a3,17204
4740a8e8:	240906a3 	li	t1,1699
4740a8ec:	25032318 	addiu	v1,t0,8984
4740a8f0:	00403021 	move	a2,v0
4740a8f4:	254741c4 	addiu	a3,t2,16836
4740a8f8:	afa90010 	sw	t1,16(sp)
4740a8fc:	afa30014 	sw	v1,20(sp)
4740a900:	0dd046c7 	jal	47411b1c <printf>
4740a904:	afb20018 	sw	s2,24(sp)
4740a908:	1000ffa8 	b	4740a7ac <sty_save_bitmap+0x74>
4740a90c:	00001021 	move	v0,zero
4740a910:	0dd0422c 	jal	474108b0 <close>
4740a914:	02202021 	move	a0,s1
4740a918:	1000ffa4 	b	4740a7ac <sty_save_bitmap+0x74>
4740a91c:	24020001 	li	v0,1

4740a920 <sty_restore_bitmap>:
4740a920:	27bdffc8 	addiu	sp,sp,-56
4740a924:	afb20028 	sw	s2,40(sp)
4740a928:	afbf0030 	sw	ra,48(sp)
4740a92c:	afb3002c 	sw	s3,44(sp)
4740a930:	afb10024 	sw	s1,36(sp)
4740a934:	afb00020 	sw	s0,32(sp)
4740a938:	108000aa 	beqz	a0,4740abe4 <sty_restore_bitmap+0x2c4>
4740a93c:	00809021 	move	s2,a0
4740a940:	0dd046ca 	jal	47411b28 <malloc>
4740a944:	2404000c 	li	a0,12
4740a948:	10400094 	beqz	v0,4740ab9c <sty_restore_bitmap+0x27c>
4740a94c:	00408821 	move	s1,v0
4740a950:	02402021 	move	a0,s2
4740a954:	0dd04250 	jal	47410940 <open>
4740a958:	00002821 	move	a1,zero
4740a95c:	0440007a 	bltz	v0,4740ab48 <sty_restore_bitmap+0x228>
4740a960:	00409821 	move	s3,v0
4740a964:	02202821 	move	a1,s1
4740a968:	00402021 	move	a0,v0
4740a96c:	0dd0423b 	jal	474108ec <read>
4740a970:	2406000c 	li	a2,12
4740a974:	2405000c 	li	a1,12
4740a978:	14450034 	bne	v0,a1,4740aa4c <sty_restore_bitmap+0x12c>
4740a97c:	00409021 	move	s2,v0
4740a980:	96280000 	lhu	t0,0(s1)
4740a984:	96220002 	lhu	v0,2(s1)
4740a988:	96240004 	lhu	a0,4(s1)
4740a98c:	71021802 	mul	v1,t0,v0
4740a990:	3c070040 	lui	a3,0x40
4740a994:	70648002 	mul	s0,v1,a0
4740a998:	00f0902a 	slt	s2,a3,s0
4740a99c:	16400040 	bnez	s2,4740aaa0 <sty_restore_bitmap+0x180>
4740a9a0:	00000000 	nop
4740a9a4:	02002021 	move	a0,s0
4740a9a8:	0dd046e8 	jal	47411ba0 <sys_mem_allocate>
4740a9ac:	24050011 	li	a1,17
4740a9b0:	10400059 	beqz	v0,4740ab18 <sty_restore_bitmap+0x1f8>
4740a9b4:	ae220008 	sw	v0,8(s1)
4740a9b8:	00402821 	move	a1,v0
4740a9bc:	02602021 	move	a0,s3
4740a9c0:	0dd0423b 	jal	474108ec <read>
4740a9c4:	02003021 	move	a2,s0
4740a9c8:	10500049 	beq	v0,s0,4740aaf0 <sty_restore_bitmap+0x1d0>
4740a9cc:	00409021 	move	s2,v0
4740a9d0:	0dd04202 	jal	47410808 <__errno>
4740a9d4:	00000000 	nop
4740a9d8:	0dd041ff 	jal	474107fc <getpid>
4740a9dc:	00408021 	move	s0,v0
4740a9e0:	8e050000 	lw	a1,0(s0)
4740a9e4:	3c1f4741 	lui	ra,0x4741
4740a9e8:	3c184741 	lui	t8,0x4741
4740a9ec:	3c064741 	lui	a2,0x4741
4740a9f0:	24c44378 	addiu	a0,a2,17272
4740a9f4:	241906f3 	li	t9,1779
4740a9f8:	270f2328 	addiu	t7,t8,9000
4740a9fc:	00403021 	move	a2,v0
4740aa00:	27e741c4 	addiu	a3,ra,16836
4740aa04:	afb90010 	sw	t9,16(sp)
4740aa08:	afaf0014 	sw	t7,20(sp)
4740aa0c:	0dd046c7 	jal	47411b1c <printf>
4740aa10:	afb20018 	sw	s2,24(sp)
4740aa14:	0dd046eb 	jal	47411bac <sys_mem_free>
4740aa18:	8e240008 	lw	a0,8(s1)
4740aa1c:	0dd0422c 	jal	474108b0 <close>
4740aa20:	02602021 	move	a0,s3
4740aa24:	0dd046cd 	jal	47411b34 <free>
4740aa28:	02202021 	move	a0,s1
4740aa2c:	8fbf0030 	lw	ra,48(sp)
4740aa30:	8fb3002c 	lw	s3,44(sp)
4740aa34:	8fb20028 	lw	s2,40(sp)
4740aa38:	8fb10024 	lw	s1,36(sp)
4740aa3c:	8fb00020 	lw	s0,32(sp)
4740aa40:	00001021 	move	v0,zero
4740aa44:	03e00008 	jr	ra
4740aa48:	27bd0038 	addiu	sp,sp,56
4740aa4c:	0dd04202 	jal	47410808 <__errno>
4740aa50:	00000000 	nop
4740aa54:	0dd041ff 	jal	474107fc <getpid>
4740aa58:	00408021 	move	s0,v0
4740aa5c:	8e050000 	lw	a1,0(s0)
4740aa60:	3c1f4741 	lui	ra,0x4741
4740aa64:	3c194741 	lui	t9,0x4741
4740aa68:	3c0f4741 	lui	t7,0x4741
4740aa6c:	27e443bc 	addiu	a0,ra,17340
4740aa70:	241806dc 	li	t8,1756
4740aa74:	25ee2328 	addiu	t6,t7,9000
4740aa78:	00403021 	move	a2,v0
4740aa7c:	272741c4 	addiu	a3,t9,16836
4740aa80:	afb80010 	sw	t8,16(sp)
4740aa84:	afae0014 	sw	t6,20(sp)
4740aa88:	0dd046c7 	jal	47411b1c <printf>
4740aa8c:	afb20018 	sw	s2,24(sp)
4740aa90:	0dd0422c 	jal	474108b0 <close>
4740aa94:	02602021 	move	a0,s3
4740aa98:	1000ffe2 	b	4740aa24 <sty_restore_bitmap+0x104>
4740aa9c:	00000000 	nop
4740aaa0:	0dd04202 	jal	47410808 <__errno>
4740aaa4:	00000000 	nop
4740aaa8:	0dd041ff 	jal	474107fc <getpid>
4740aaac:	00408021 	move	s0,v0
4740aab0:	3c0a4741 	lui	t2,0x4741
4740aab4:	3c094741 	lui	t1,0x4741
4740aab8:	8e050000 	lw	a1,0(s0)
4740aabc:	25444400 	addiu	a0,t2,17408
4740aac0:	00403021 	move	a2,v0
4740aac4:	252741c4 	addiu	a3,t1,16836
4740aac8:	240306e4 	li	v1,1764
4740aacc:	3c0e4741 	lui	t6,0x4741
4740aad0:	25cd2328 	addiu	t5,t6,9000
4740aad4:	afa30010 	sw	v1,16(sp)
4740aad8:	0dd046c7 	jal	47411b1c <printf>
4740aadc:	afad0014 	sw	t5,20(sp)
4740aae0:	0dd0422c 	jal	474108b0 <close>
4740aae4:	02602021 	move	a0,s3
4740aae8:	1000ffce 	b	4740aa24 <sty_restore_bitmap+0x104>
4740aaec:	00000000 	nop
4740aaf0:	0dd0422c 	jal	474108b0 <close>
4740aaf4:	02602021 	move	a0,s3
4740aaf8:	02201021 	move	v0,s1
4740aafc:	8fbf0030 	lw	ra,48(sp)
4740ab00:	8fb3002c 	lw	s3,44(sp)
4740ab04:	8fb20028 	lw	s2,40(sp)
4740ab08:	8fb10024 	lw	s1,36(sp)
4740ab0c:	8fb00020 	lw	s0,32(sp)
4740ab10:	03e00008 	jr	ra
4740ab14:	27bd0038 	addiu	sp,sp,56
4740ab18:	0dd04202 	jal	47410808 <__errno>
4740ab1c:	00000000 	nop
4740ab20:	0dd041ff 	jal	474107fc <getpid>
4740ab24:	00409021 	move	s2,v0
4740ab28:	3c0c4741 	lui	t4,0x4741
4740ab2c:	3c0b4741 	lui	t3,0x4741
4740ab30:	8e450000 	lw	a1,0(s2)
4740ab34:	25843834 	addiu	a0,t4,14388
4740ab38:	00403021 	move	a2,v0
4740ab3c:	256741c4 	addiu	a3,t3,16836
4740ab40:	1000ffe2 	b	4740aacc <sty_restore_bitmap+0x1ac>
4740ab44:	240306eb 	li	v1,1771
4740ab48:	0dd04202 	jal	47410808 <__errno>
4740ab4c:	00000000 	nop
4740ab50:	0dd041ff 	jal	474107fc <getpid>
4740ab54:	00409821 	move	s3,v0
4740ab58:	8e650000 	lw	a1,0(s3)
4740ab5c:	3c0d4741 	lui	t5,0x4741
4740ab60:	3c0b4741 	lui	t3,0x4741
4740ab64:	3c064741 	lui	a2,0x4741
4740ab68:	24c442f8 	addiu	a0,a2,17144
4740ab6c:	240c06d4 	li	t4,1748
4740ab70:	256a2328 	addiu	t2,t3,9000
4740ab74:	00403021 	move	a2,v0
4740ab78:	25a741c4 	addiu	a3,t5,16836
4740ab7c:	afac0010 	sw	t4,16(sp)
4740ab80:	afaa0014 	sw	t2,20(sp)
4740ab84:	0dd046c7 	jal	47411b1c <printf>
4740ab88:	afb20018 	sw	s2,24(sp)
4740ab8c:	0dd046cd 	jal	47411b34 <free>
4740ab90:	02202021 	move	a0,s1
4740ab94:	1000ffa6 	b	4740aa30 <sty_restore_bitmap+0x110>
4740ab98:	8fbf0030 	lw	ra,48(sp)
4740ab9c:	0dd04202 	jal	47410808 <__errno>
4740aba0:	00000000 	nop
4740aba4:	0dd041ff 	jal	474107fc <getpid>
4740aba8:	00408821 	move	s1,v0
4740abac:	00403021 	move	a2,v0
4740abb0:	3c034741 	lui	v1,0x4741
4740abb4:	3c024741 	lui	v0,0x4741
4740abb8:	8e250000 	lw	a1,0(s1)
4740abbc:	24643834 	addiu	a0,v1,14388
4740abc0:	244741c4 	addiu	a3,v0,16836
4740abc4:	240306cc 	li	v1,1740
4740abc8:	3c094741 	lui	t1,0x4741
4740abcc:	25282328 	addiu	t0,t1,9000
4740abd0:	afa30010 	sw	v1,16(sp)
4740abd4:	0dd046c7 	jal	47411b1c <printf>
4740abd8:	afa80014 	sw	t0,20(sp)
4740abdc:	1000ff94 	b	4740aa30 <sty_restore_bitmap+0x110>
4740abe0:	8fbf0030 	lw	ra,48(sp)
4740abe4:	0dd04202 	jal	47410808 <__errno>
4740abe8:	00000000 	nop
4740abec:	0dd041ff 	jal	474107fc <getpid>
4740abf0:	00408021 	move	s0,v0
4740abf4:	3c044741 	lui	a0,0x4741
4740abf8:	3c074741 	lui	a3,0x4741
4740abfc:	8e050000 	lw	a1,0(s0)
4740ac00:	24844280 	addiu	a0,a0,17024
4740ac04:	00403021 	move	a2,v0
4740ac08:	24e741c4 	addiu	a3,a3,16836
4740ac0c:	1000ffee 	b	4740abc8 <sty_restore_bitmap+0x2a8>
4740ac10:	240306c4 	li	v1,1732

4740ac14 <sty_get_view_rotation>:
4740ac14:	27bdf730 	addiu	sp,sp,-2256
4740ac18:	afb108bc 	sw	s1,2236(sp)
4740ac1c:	27b10018 	addiu	s1,sp,24
4740ac20:	afb308c4 	sw	s3,2244(sp)
4740ac24:	02202021 	move	a0,s1
4740ac28:	00002821 	move	a1,zero
4740ac2c:	24060080 	li	a2,128
4740ac30:	27b304a0 	addiu	s3,sp,1184
4740ac34:	afbf08c8 	sw	ra,2248(sp)
4740ac38:	afb208c0 	sw	s2,2240(sp)
4740ac3c:	0dd045f0 	jal	474117c0 <memset>
4740ac40:	afb008b8 	sw	s0,2232(sp)
4740ac44:	02602021 	move	a0,s3
4740ac48:	00002821 	move	a1,zero
4740ac4c:	0dd045f0 	jal	474117c0 <memset>
4740ac50:	24060404 	li	a2,1028
4740ac54:	3c044741 	lui	a0,0x4741
4740ac58:	24120001 	li	s2,1
4740ac5c:	24844434 	addiu	a0,a0,17460
4740ac60:	02202821 	move	a1,s1
4740ac64:	24060080 	li	a2,128
4740ac68:	afb208a8 	sw	s2,2216(sp)
4740ac6c:	0dd046b8 	jal	47411ae0 <get_config>
4740ac70:	afa008ac 	sw	zero,2220(sp)
4740ac74:	04400060 	bltz	v0,4740adf8 <sty_get_view_rotation+0x1e4>
4740ac78:	00000000 	nop
4740ac7c:	3c094741 	lui	t1,0x4741
4740ac80:	25254440 	addiu	a1,t1,17472
4740ac84:	0dd044ef 	jal	474113bc <strcmp>
4740ac88:	02202021 	move	a0,s1
4740ac8c:	5440001a 	bnezl	v0,4740acf8 <sty_get_view_rotation+0xe4>
4740ac90:	3c124741 	lui	s2,0x4741
4740ac94:	3c0b4741 	lui	t3,0x4741
4740ac98:	240a0fbb 	li	t2,4027
4740ac9c:	25644690 	addiu	a0,t3,18064
4740aca0:	02603021 	move	a2,s3
4740aca4:	27a50098 	addiu	a1,sp,152
4740aca8:	27a708a8 	addiu	a3,sp,2216
4740acac:	0dd01795 	jal	47405e54 <send_sync_msg>
4740acb0:	afaa0098 	sw	t2,152(sp)
4740acb4:	10520048 	beq	v0,s2,4740add8 <sty_get_view_rotation+0x1c4>
4740acb8:	8fac04a0 	lw	t4,1184(sp)
4740acbc:	3c0d4741 	lui	t5,0x4741
4740acc0:	25a44454 	addiu	a0,t5,17492
4740acc4:	27a508b0 	addiu	a1,sp,2224
4740acc8:	0dd046b8 	jal	47411ae0 <get_config>
4740accc:	24060004 	li	a2,4
4740acd0:	0440005f 	bltz	v0,4740ae50 <sty_get_view_rotation+0x23c>
4740acd4:	00000000 	nop
4740acd8:	8fa208b0 	lw	v0,2224(sp)
4740acdc:	8fbf08c8 	lw	ra,2248(sp)
4740ace0:	8fb308c4 	lw	s3,2244(sp)
4740ace4:	8fb208c0 	lw	s2,2240(sp)
4740ace8:	8fb108bc 	lw	s1,2236(sp)
4740acec:	8fb008b8 	lw	s0,2232(sp)
4740acf0:	03e00008 	jr	ra
4740acf4:	27bd08d0 	addiu	sp,sp,2256
4740acf8:	02202021 	move	a0,s1
4740acfc:	0dd044ef 	jal	474113bc <strcmp>
4740ad00:	26454448 	addiu	a1,s2,17480
4740ad04:	1440001b 	bnez	v0,4740ad74 <sty_get_view_rotation+0x160>
4740ad08:	3c044741 	lui	a0,0x4741
4740ad0c:	3c134741 	lui	s3,0x4741
4740ad10:	26644474 	addiu	a0,s3,17524
4740ad14:	27a508b0 	addiu	a1,sp,2224
4740ad18:	0dd046b8 	jal	47411ae0 <get_config>
4740ad1c:	24060004 	li	a2,4
4740ad20:	0441ffee 	bgez	v0,4740acdc <sty_get_view_rotation+0xc8>
4740ad24:	8fa208b0 	lw	v0,2224(sp)
4740ad28:	0dd04202 	jal	47410808 <__errno>
4740ad2c:	00000000 	nop
4740ad30:	0dd041ff 	jal	474107fc <getpid>
4740ad34:	00408021 	move	s0,v0
4740ad38:	3c194741 	lui	t9,0x4741
4740ad3c:	3c184741 	lui	t8,0x4741
4740ad40:	8e050000 	lw	a1,0(s0)
4740ad44:	27244484 	addiu	a0,t9,17540
4740ad48:	00403021 	move	a2,v0
4740ad4c:	270741c4 	addiu	a3,t8,16836
4740ad50:	2403074c 	li	v1,1868
4740ad54:	3c024741 	lui	v0,0x4741
4740ad58:	245f233c 	addiu	ra,v0,9020
4740ad5c:	afa30010 	sw	v1,16(sp)
4740ad60:	afbf0014 	sw	ra,20(sp)
4740ad64:	0dd046c7 	jal	47411b1c <printf>
4740ad68:	00000000 	nop
4740ad6c:	1000ffda 	b	4740acd8 <sty_get_view_rotation+0xc4>
4740ad70:	afa008b0 	sw	zero,2224(sp)
4740ad74:	24844464 	addiu	a0,a0,17508
4740ad78:	27a508b0 	addiu	a1,sp,2224
4740ad7c:	0dd046b8 	jal	47411ae0 <get_config>
4740ad80:	24060004 	li	a2,4
4740ad84:	0441ffd5 	bgez	v0,4740acdc <sty_get_view_rotation+0xc8>
4740ad88:	8fa208b0 	lw	v0,2224(sp)
4740ad8c:	0dd04202 	jal	47410808 <__errno>
4740ad90:	00000000 	nop
4740ad94:	0dd041ff 	jal	474107fc <getpid>
4740ad98:	00408821 	move	s1,v0
4740ad9c:	8e250000 	lw	a1,0(s1)
4740ada0:	3c064741 	lui	a2,0x4741
4740ada4:	3c084741 	lui	t0,0x4741
4740ada8:	3c074741 	lui	a3,0x4741
4740adac:	24c444dc 	addiu	a0,a2,17628
4740adb0:	24090755 	li	t1,1877
4740adb4:	2503233c 	addiu	v1,t0,9020
4740adb8:	00403021 	move	a2,v0
4740adbc:	24e741c4 	addiu	a3,a3,16836
4740adc0:	afa90010 	sw	t1,16(sp)
4740adc4:	0dd046c7 	jal	47411b1c <printf>
4740adc8:	afa30014 	sw	v1,20(sp)
4740adcc:	2405005a 	li	a1,90
4740add0:	1000ffc1 	b	4740acd8 <sty_get_view_rotation+0xc4>
4740add4:	afa508b0 	sw	a1,2224(sp)
4740add8:	1582ffb9 	bne	t4,v0,4740acc0 <sty_get_view_rotation+0xac>
4740addc:	3c0d4741 	lui	t5,0x4741
4740ade0:	27a408b0 	addiu	a0,sp,2224
4740ade4:	27a504a4 	addiu	a1,sp,1188
4740ade8:	0dd04570 	jal	474115c0 <memcpy>
4740adec:	24060004 	li	a2,4
4740adf0:	1000ffba 	b	4740acdc <sty_get_view_rotation+0xc8>
4740adf4:	8fa208b0 	lw	v0,2224(sp)
4740adf8:	0dd04202 	jal	47410808 <__errno>
4740adfc:	00000000 	nop
4740ae00:	0dd041ff 	jal	474107fc <getpid>
4740ae04:	00408021 	move	s0,v0
4740ae08:	8e050000 	lw	a1,0(s0)
4740ae0c:	3c034741 	lui	v1,0x4741
4740ae10:	3c064741 	lui	a2,0x4741
4740ae14:	3c074741 	lui	a3,0x4741
4740ae18:	24c44534 	addiu	a0,a2,17716
4740ae1c:	2408072c 	li	t0,1836
4740ae20:	00403021 	move	a2,v0
4740ae24:	24e741c4 	addiu	a3,a3,16836
4740ae28:	2462233c 	addiu	v0,v1,9020
4740ae2c:	afa80010 	sw	t0,16(sp)
4740ae30:	0dd046c7 	jal	47411b1c <printf>
4740ae34:	afa20014 	sw	v0,20(sp)
4740ae38:	3c054741 	lui	a1,0x4741
4740ae3c:	24a54590 	addiu	a1,a1,17808
4740ae40:	0dd044fa 	jal	474113e8 <strcpy>
4740ae44:	02202021 	move	a0,s1
4740ae48:	1000ff8d 	b	4740ac80 <sty_get_view_rotation+0x6c>
4740ae4c:	3c094741 	lui	t1,0x4741
4740ae50:	0dd04202 	jal	47410808 <__errno>
4740ae54:	00000000 	nop
4740ae58:	0dd041ff 	jal	474107fc <getpid>
4740ae5c:	00408821 	move	s1,v0
4740ae60:	3c0f4741 	lui	t7,0x4741
4740ae64:	3c0e4741 	lui	t6,0x4741
4740ae68:	8e250000 	lw	a1,0(s1)
4740ae6c:	25e44484 	addiu	a0,t7,17540
4740ae70:	00403021 	move	a2,v0
4740ae74:	25c741c4 	addiu	a3,t6,16836
4740ae78:	1000ffb6 	b	4740ad54 <sty_get_view_rotation+0x140>
4740ae7c:	24030742 	li	v1,1858

4740ae80 <sty_set_screen_rotation>:
4740ae80:	27bdffa0 	addiu	sp,sp,-96
4740ae84:	3c024741 	lui	v0,0x4741
4740ae88:	afb20058 	sw	s2,88(sp)
4740ae8c:	24523904 	addiu	s2,v0,14596
4740ae90:	afb00050 	sw	s0,80(sp)
4740ae94:	24050002 	li	a1,2
4740ae98:	00808021 	move	s0,a0
4740ae9c:	02402021 	move	a0,s2
4740aea0:	afb10054 	sw	s1,84(sp)
4740aea4:	afbf005c 	sw	ra,92(sp)
4740aea8:	afa00020 	sw	zero,32(sp)
4740aeac:	afa00024 	sw	zero,36(sp)
4740aeb0:	afa00028 	sw	zero,40(sp)
4740aeb4:	afa0002c 	sw	zero,44(sp)
4740aeb8:	afa00030 	sw	zero,48(sp)
4740aebc:	afa00034 	sw	zero,52(sp)
4740aec0:	afa00038 	sw	zero,56(sp)
4740aec4:	afa0003c 	sw	zero,60(sp)
4740aec8:	afa00040 	sw	zero,64(sp)
4740aecc:	afa00044 	sw	zero,68(sp)
4740aed0:	0dd04250 	jal	47410940 <open>
4740aed4:	afa00048 	sw	zero,72(sp)
4740aed8:	00408821 	move	s1,v0
4740aedc:	02003021 	move	a2,s0
4740aee0:	00402021 	move	a0,v0
4740aee4:	04400016 	bltz	v0,4740af40 <sty_set_screen_rotation+0xc0>
4740aee8:	24054673 	li	a1,18035
4740aeec:	0dd0424a 	jal	47410928 <ioctl>
4740aef0:	00000000 	nop
4740aef4:	02202021 	move	a0,s1
4740aef8:	27a60020 	addiu	a2,sp,32
4740aefc:	0dd0424a 	jal	47410928 <ioctl>
4740af00:	24054662 	li	a1,18018
4740af04:	00409021 	move	s2,v0
4740af08:	04400025 	bltz	v0,4740afa0 <sty_set_screen_rotation+0x120>
4740af0c:	02202021 	move	a0,s1
4740af10:	0dd0422c 	jal	474108b0 <close>
4740af14:	00000000 	nop
4740af18:	8fa40020 	lw	a0,32(sp)
4740af1c:	0dd04656 	jal	47411958 <gui_set_dimension>
4740af20:	8fa50024 	lw	a1,36(sp)
4740af24:	8fbf005c 	lw	ra,92(sp)
4740af28:	8fb20058 	lw	s2,88(sp)
4740af2c:	8fb10054 	lw	s1,84(sp)
4740af30:	8fb00050 	lw	s0,80(sp)
4740af34:	24020001 	li	v0,1
4740af38:	03e00008 	jr	ra
4740af3c:	27bd0060 	addiu	sp,sp,96
4740af40:	0dd04202 	jal	47410808 <__errno>
4740af44:	00000000 	nop
4740af48:	0dd041ff 	jal	474107fc <getpid>
4740af4c:	00408821 	move	s1,v0
4740af50:	8e250000 	lw	a1,0(s1)
4740af54:	3c084741 	lui	t0,0x4741
4740af58:	3c044741 	lui	a0,0x4741
4740af5c:	3c074741 	lui	a3,0x4741
4740af60:	24090771 	li	t1,1905
4740af64:	25032354 	addiu	v1,t0,9044
4740af68:	2484459c 	addiu	a0,a0,17820
4740af6c:	00403021 	move	a2,v0
4740af70:	24e741c4 	addiu	a3,a3,16836
4740af74:	afa90010 	sw	t1,16(sp)
4740af78:	afa30014 	sw	v1,20(sp)
4740af7c:	0dd046c7 	jal	47411b1c <printf>
4740af80:	afb20018 	sw	s2,24(sp)
4740af84:	00001021 	move	v0,zero
4740af88:	8fbf005c 	lw	ra,92(sp)
4740af8c:	8fb20058 	lw	s2,88(sp)
4740af90:	8fb10054 	lw	s1,84(sp)
4740af94:	8fb00050 	lw	s0,80(sp)
4740af98:	03e00008 	jr	ra
4740af9c:	27bd0060 	addiu	sp,sp,96
4740afa0:	0dd04202 	jal	47410808 <__errno>
4740afa4:	00000000 	nop
4740afa8:	0dd041ff 	jal	474107fc <getpid>
4740afac:	00408021 	move	s0,v0
4740afb0:	8e050000 	lw	a1,0(s0)
4740afb4:	3c0d4741 	lui	t5,0x4741
4740afb8:	3c0b4741 	lui	t3,0x4741
4740afbc:	3c064741 	lui	a2,0x4741
4740afc0:	24c43948 	addiu	a0,a2,14664
4740afc4:	240c0783 	li	t4,1923
4740afc8:	256a2354 	addiu	t2,t3,9044
4740afcc:	00403021 	move	a2,v0
4740afd0:	25a741c4 	addiu	a3,t5,16836
4740afd4:	afac0010 	sw	t4,16(sp)
4740afd8:	afaa0014 	sw	t2,20(sp)
4740afdc:	0dd046c7 	jal	47411b1c <printf>
4740afe0:	afb20018 	sw	s2,24(sp)
4740afe4:	0dd0422c 	jal	474108b0 <close>
4740afe8:	02202021 	move	a0,s1
4740afec:	1000ffe6 	b	4740af88 <sty_set_screen_rotation+0x108>
4740aff0:	00001021 	move	v0,zero

4740aff4 <sty_get_screen_rotation>:
4740aff4:	27bdffc8 	addiu	sp,sp,-56
4740aff8:	3c034741 	lui	v1,0x4741
4740affc:	afb1002c 	sw	s1,44(sp)
4740b000:	24713904 	addiu	s1,v1,14596
4740b004:	02202021 	move	a0,s1
4740b008:	24050002 	li	a1,2
4740b00c:	2402005a 	li	v0,90
4740b010:	afb00028 	sw	s0,40(sp)
4740b014:	afbf0030 	sw	ra,48(sp)
4740b018:	0dd04250 	jal	47410940 <open>
4740b01c:	afa20020 	sw	v0,32(sp)
4740b020:	00408021 	move	s0,v0
4740b024:	24054683 	li	a1,18051
4740b028:	27a60020 	addiu	a2,sp,32
4740b02c:	0440000e 	bltz	v0,4740b068 <sty_get_screen_rotation+0x74>
4740b030:	00402021 	move	a0,v0
4740b034:	0dd0424a 	jal	47410928 <ioctl>
4740b038:	00000000 	nop
4740b03c:	0440001d 	bltz	v0,4740b0b4 <sty_get_screen_rotation+0xc0>
4740b040:	02002021 	move	a0,s0
4740b044:	0dd0422c 	jal	474108b0 <close>
4740b048:	02002021 	move	a0,s0
4740b04c:	8fa30020 	lw	v1,32(sp)
4740b050:	8fbf0030 	lw	ra,48(sp)
4740b054:	8fb1002c 	lw	s1,44(sp)
4740b058:	8fb00028 	lw	s0,40(sp)
4740b05c:	00601021 	move	v0,v1
4740b060:	03e00008 	jr	ra
4740b064:	27bd0038 	addiu	sp,sp,56
4740b068:	0dd04202 	jal	47410808 <__errno>
4740b06c:	00000000 	nop
4740b070:	0dd041ff 	jal	474107fc <getpid>
4740b074:	00408021 	move	s0,v0
4740b078:	8e050000 	lw	a1,0(s0)
4740b07c:	3c094741 	lui	t1,0x4741
4740b080:	3c044741 	lui	a0,0x4741
4740b084:	3c074741 	lui	a3,0x4741
4740b088:	240a07a1 	li	t2,1953
4740b08c:	2528236c 	addiu	t0,t1,9068
4740b090:	2484459c 	addiu	a0,a0,17820
4740b094:	00403021 	move	a2,v0
4740b098:	24e741c4 	addiu	a3,a3,16836
4740b09c:	afaa0010 	sw	t2,16(sp)
4740b0a0:	afa80014 	sw	t0,20(sp)
4740b0a4:	0dd046c7 	jal	47411b1c <printf>
4740b0a8:	afb10018 	sw	s1,24(sp)
4740b0ac:	1000ffe8 	b	4740b050 <sty_get_screen_rotation+0x5c>
4740b0b0:	8fa30020 	lw	v1,32(sp)
4740b0b4:	0dd0422c 	jal	474108b0 <close>
4740b0b8:	00000000 	nop
4740b0bc:	0dd02b05 	jal	4740ac14 <sty_get_view_rotation>
4740b0c0:	00000000 	nop
4740b0c4:	00401821 	move	v1,v0
4740b0c8:	8fbf0030 	lw	ra,48(sp)
4740b0cc:	8fb1002c 	lw	s1,44(sp)
4740b0d0:	8fb00028 	lw	s0,40(sp)
4740b0d4:	afa20020 	sw	v0,32(sp)
4740b0d8:	00601021 	move	v0,v1
4740b0dc:	03e00008 	jr	ra
4740b0e0:	27bd0038 	addiu	sp,sp,56

4740b0e4 <sty_lcd_update>:
4740b0e4:	3c044741 	lui	a0,0x4741
4740b0e8:	27bdffd0 	addiu	sp,sp,-48
4740b0ec:	24843904 	addiu	a0,a0,14596
4740b0f0:	24050002 	li	a1,2
4740b0f4:	00003021 	move	a2,zero
4740b0f8:	afb10024 	sw	s1,36(sp)
4740b0fc:	afbf002c 	sw	ra,44(sp)
4740b100:	afb20028 	sw	s2,40(sp)
4740b104:	0dd046d0 	jal	47411b40 <sys_open>
4740b108:	afb00020 	sw	s0,32(sp)
4740b10c:	00408821 	move	s1,v0
4740b110:	00402021 	move	a0,v0
4740b114:	24054666 	li	a1,18022
4740b118:	0440000f 	bltz	v0,4740b158 <sty_lcd_update+0x74>
4740b11c:	00003021 	move	a2,zero
4740b120:	0dd046d9 	jal	47411b64 <sys_ioctl>
4740b124:	00000000 	nop
4740b128:	00409021 	move	s2,v0
4740b12c:	04400021 	bltz	v0,4740b1b4 <sty_lcd_update+0xd0>
4740b130:	02202021 	move	a0,s1
4740b134:	0dd046d3 	jal	47411b4c <sys_close>
4740b138:	00000000 	nop
4740b13c:	8fbf002c 	lw	ra,44(sp)
4740b140:	8fb20028 	lw	s2,40(sp)
4740b144:	8fb10024 	lw	s1,36(sp)
4740b148:	8fb00020 	lw	s0,32(sp)
4740b14c:	24020001 	li	v0,1
4740b150:	03e00008 	jr	ra
4740b154:	27bd0030 	addiu	sp,sp,48
4740b158:	0dd04202 	jal	47410808 <__errno>
4740b15c:	00000000 	nop
4740b160:	0dd041ff 	jal	474107fc <getpid>
4740b164:	00408021 	move	s0,v0
4740b168:	8e050000 	lw	a1,0(s0)
4740b16c:	3c064741 	lui	a2,0x4741
4740b170:	3c034741 	lui	v1,0x4741
4740b174:	3c074741 	lui	a3,0x4741
4740b178:	24c4390c 	addiu	a0,a2,14604
4740b17c:	240807c6 	li	t0,1990
4740b180:	00403021 	move	a2,v0
4740b184:	24e741c4 	addiu	a3,a3,16836
4740b188:	24622384 	addiu	v0,v1,9092
4740b18c:	afa80010 	sw	t0,16(sp)
4740b190:	0dd046c7 	jal	47411b1c <printf>
4740b194:	afa20014 	sw	v0,20(sp)
4740b198:	00001021 	move	v0,zero
4740b19c:	8fbf002c 	lw	ra,44(sp)
4740b1a0:	8fb20028 	lw	s2,40(sp)
4740b1a4:	8fb10024 	lw	s1,36(sp)
4740b1a8:	8fb00020 	lw	s0,32(sp)
4740b1ac:	03e00008 	jr	ra
4740b1b0:	27bd0030 	addiu	sp,sp,48
4740b1b4:	0dd04202 	jal	47410808 <__errno>
4740b1b8:	00000000 	nop
4740b1bc:	0dd041ff 	jal	474107fc <getpid>
4740b1c0:	00408021 	move	s0,v0
4740b1c4:	8e050000 	lw	a1,0(s0)
4740b1c8:	3c0d4741 	lui	t5,0x4741
4740b1cc:	3c0c4741 	lui	t4,0x4741
4740b1d0:	3c0a4741 	lui	t2,0x4741
4740b1d4:	25a43948 	addiu	a0,t5,14664
4740b1d8:	240b07d2 	li	t3,2002
4740b1dc:	25492384 	addiu	t1,t2,9092
4740b1e0:	00403021 	move	a2,v0
4740b1e4:	258741c4 	addiu	a3,t4,16836
4740b1e8:	afab0010 	sw	t3,16(sp)
4740b1ec:	afa90014 	sw	t1,20(sp)
4740b1f0:	0dd046c7 	jal	47411b1c <printf>
4740b1f4:	afb20018 	sw	s2,24(sp)
4740b1f8:	0dd046d3 	jal	47411b4c <sys_close>
4740b1fc:	02202021 	move	a0,s1
4740b200:	1000ffe6 	b	4740b19c <sty_lcd_update+0xb8>
4740b204:	00001021 	move	v0,zero

4740b208 <sty_set_screen_size>:
4740b208:	27bdff98 	addiu	sp,sp,-104
4740b20c:	afbf0060 	sw	ra,96(sp)
4740b210:	afb3005c 	sw	s3,92(sp)
4740b214:	afb20058 	sw	s2,88(sp)
4740b218:	afb10054 	sw	s1,84(sp)
4740b21c:	afb00050 	sw	s0,80(sp)
4740b220:	00a09821 	move	s3,a1
4740b224:	00808021 	move	s0,a0
4740b228:	afa00020 	sw	zero,32(sp)
4740b22c:	afa00024 	sw	zero,36(sp)
4740b230:	afa00028 	sw	zero,40(sp)
4740b234:	afa0002c 	sw	zero,44(sp)
4740b238:	afa00030 	sw	zero,48(sp)
4740b23c:	afa00034 	sw	zero,52(sp)
4740b240:	afa00038 	sw	zero,56(sp)
4740b244:	afa0003c 	sw	zero,60(sp)
4740b248:	afa00040 	sw	zero,64(sp)
4740b24c:	afa00044 	sw	zero,68(sp)
4740b250:	0dd040c9 	jal	47410324 <sys_set_default_displayer>
4740b254:	afa00048 	sw	zero,72(sp)
4740b258:	3c034741 	lui	v1,0x4741
4740b25c:	24723904 	addiu	s2,v1,14596
4740b260:	02402021 	move	a0,s2
4740b264:	0dd04250 	jal	47410940 <open>
4740b268:	24050002 	li	a1,2
4740b26c:	04400023 	bltz	v0,4740b2fc <sty_set_screen_size+0xf4>
4740b270:	00408821 	move	s1,v0
4740b274:	00402021 	move	a0,v0
4740b278:	24054662 	li	a1,18018
4740b27c:	0dd0424a 	jal	47410928 <ioctl>
4740b280:	27a60020 	addiu	a2,sp,32
4740b284:	0440004b 	bltz	v0,4740b3b4 <sty_set_screen_size+0x1ac>
4740b288:	00409021 	move	s2,v0
4740b28c:	8fa50028 	lw	a1,40(sp)
4740b290:	02202021 	move	a0,s1
4740b294:	70b06002 	mul	t4,a1,s0
4740b298:	27a60020 	addiu	a2,sp,32
4740b29c:	258d0007 	addiu	t5,t4,7
4740b2a0:	298e0000 	slti	t6,t4,0
4740b2a4:	01ae600b 	movn	t4,t5,t6
4740b2a8:	000c58c3 	sra	t3,t4,0x3
4740b2ac:	24055014 	li	a1,20500
4740b2b0:	afb30024 	sw	s3,36(sp)
4740b2b4:	afab002c 	sw	t3,44(sp)
4740b2b8:	0dd0424a 	jal	47410928 <ioctl>
4740b2bc:	afb00020 	sw	s0,32(sp)
4740b2c0:	04400027 	bltz	v0,4740b360 <sty_set_screen_size+0x158>
4740b2c4:	00409021 	move	s2,v0
4740b2c8:	0dd0422c 	jal	474108b0 <close>
4740b2cc:	02202021 	move	a0,s1
4740b2d0:	8fa40020 	lw	a0,32(sp)
4740b2d4:	0dd04656 	jal	47411958 <gui_set_dimension>
4740b2d8:	8fa50024 	lw	a1,36(sp)
4740b2dc:	8fbf0060 	lw	ra,96(sp)
4740b2e0:	8fb3005c 	lw	s3,92(sp)
4740b2e4:	8fb20058 	lw	s2,88(sp)
4740b2e8:	8fb10054 	lw	s1,84(sp)
4740b2ec:	8fb00050 	lw	s0,80(sp)
4740b2f0:	24020001 	li	v0,1
4740b2f4:	03e00008 	jr	ra
4740b2f8:	27bd0068 	addiu	sp,sp,104
4740b2fc:	0dd04202 	jal	47410808 <__errno>
4740b300:	00000000 	nop
4740b304:	0dd041ff 	jal	474107fc <getpid>
4740b308:	00408021 	move	s0,v0
4740b30c:	8e050000 	lw	a1,0(s0)
4740b310:	3c084741 	lui	t0,0x4741
4740b314:	3c044741 	lui	a0,0x4741
4740b318:	3c074741 	lui	a3,0x4741
4740b31c:	00403021 	move	a2,v0
4740b320:	240907f4 	li	t1,2036
4740b324:	25022394 	addiu	v0,t0,9108
4740b328:	2484459c 	addiu	a0,a0,17820
4740b32c:	24e741c4 	addiu	a3,a3,16836
4740b330:	afa90010 	sw	t1,16(sp)
4740b334:	afa20014 	sw	v0,20(sp)
4740b338:	0dd046c7 	jal	47411b1c <printf>
4740b33c:	afb20018 	sw	s2,24(sp)
4740b340:	00001021 	move	v0,zero
4740b344:	8fbf0060 	lw	ra,96(sp)
4740b348:	8fb3005c 	lw	s3,92(sp)
4740b34c:	8fb20058 	lw	s2,88(sp)
4740b350:	8fb10054 	lw	s1,84(sp)
4740b354:	8fb00050 	lw	s0,80(sp)
4740b358:	03e00008 	jr	ra
4740b35c:	27bd0068 	addiu	sp,sp,104
4740b360:	0dd04202 	jal	47410808 <__errno>
4740b364:	00000000 	nop
4740b368:	0dd041ff 	jal	474107fc <getpid>
4740b36c:	00408021 	move	s0,v0
4740b370:	3c184741 	lui	t8,0x4741
4740b374:	3c0f4741 	lui	t7,0x4741
4740b378:	8e050000 	lw	a1,0(s0)
4740b37c:	27043948 	addiu	a0,t8,14664
4740b380:	00403021 	move	a2,v0
4740b384:	25e741c4 	addiu	a3,t7,16836
4740b388:	2403080a 	li	v1,2058
4740b38c:	3c1f4741 	lui	ra,0x4741
4740b390:	27f92394 	addiu	t9,ra,9108
4740b394:	afa30010 	sw	v1,16(sp)
4740b398:	afb90014 	sw	t9,20(sp)
4740b39c:	0dd046c7 	jal	47411b1c <printf>
4740b3a0:	afb20018 	sw	s2,24(sp)
4740b3a4:	0dd0422c 	jal	474108b0 <close>
4740b3a8:	02202021 	move	a0,s1
4740b3ac:	1000ffe5 	b	4740b344 <sty_set_screen_size+0x13c>
4740b3b0:	00001021 	move	v0,zero
4740b3b4:	0dd04202 	jal	47410808 <__errno>
4740b3b8:	00000000 	nop
4740b3bc:	0dd041ff 	jal	474107fc <getpid>
4740b3c0:	00409821 	move	s3,v0
4740b3c4:	3c064741 	lui	a2,0x4741
4740b3c8:	3c0a4741 	lui	t2,0x4741
4740b3cc:	8e650000 	lw	a1,0(s3)
4740b3d0:	24c43948 	addiu	a0,a2,14664
4740b3d4:	254741c4 	addiu	a3,t2,16836
4740b3d8:	00403021 	move	a2,v0
4740b3dc:	1000ffeb 	b	4740b38c <sty_set_screen_size+0x184>
4740b3e0:	240307fc 	li	v1,2044

4740b3e4 <sty_get_screen_size>:
4740b3e4:	27bdff98 	addiu	sp,sp,-104
4740b3e8:	3c024741 	lui	v0,0x4741
4740b3ec:	afb20058 	sw	s2,88(sp)
4740b3f0:	24523904 	addiu	s2,v0,14596
4740b3f4:	afb3005c 	sw	s3,92(sp)
4740b3f8:	afb00050 	sw	s0,80(sp)
4740b3fc:	00a09821 	move	s3,a1
4740b400:	00808021 	move	s0,a0
4740b404:	24050002 	li	a1,2
4740b408:	02402021 	move	a0,s2
4740b40c:	afb10054 	sw	s1,84(sp)
4740b410:	afbf0060 	sw	ra,96(sp)
4740b414:	afa00020 	sw	zero,32(sp)
4740b418:	afa00024 	sw	zero,36(sp)
4740b41c:	afa00028 	sw	zero,40(sp)
4740b420:	afa0002c 	sw	zero,44(sp)
4740b424:	afa00030 	sw	zero,48(sp)
4740b428:	afa00034 	sw	zero,52(sp)
4740b42c:	afa00038 	sw	zero,56(sp)
4740b430:	afa0003c 	sw	zero,60(sp)
4740b434:	afa00040 	sw	zero,64(sp)
4740b438:	afa00044 	sw	zero,68(sp)
4740b43c:	0dd04250 	jal	47410940 <open>
4740b440:	afa00048 	sw	zero,72(sp)
4740b444:	00408821 	move	s1,v0
4740b448:	00402021 	move	a0,v0
4740b44c:	27a60020 	addiu	a2,sp,32
4740b450:	04400014 	bltz	v0,4740b4a4 <sty_get_screen_size+0xc0>
4740b454:	24054662 	li	a1,18018
4740b458:	0dd0424a 	jal	47410928 <ioctl>
4740b45c:	00000000 	nop
4740b460:	00409021 	move	s2,v0
4740b464:	04400028 	bltz	v0,4740b508 <sty_get_screen_size+0x124>
4740b468:	02202021 	move	a0,s1
4740b46c:	0dd0422c 	jal	474108b0 <close>
4740b470:	00000000 	nop
4740b474:	8fa50024 	lw	a1,36(sp)
4740b478:	8fae0020 	lw	t6,32(sp)
4740b47c:	8fbf0060 	lw	ra,96(sp)
4740b480:	ae0e0000 	sw	t6,0(s0)
4740b484:	8fb20058 	lw	s2,88(sp)
4740b488:	ae650000 	sw	a1,0(s3)
4740b48c:	8fb10054 	lw	s1,84(sp)
4740b490:	8fb3005c 	lw	s3,92(sp)
4740b494:	8fb00050 	lw	s0,80(sp)
4740b498:	24020001 	li	v0,1
4740b49c:	03e00008 	jr	ra
4740b4a0:	27bd0068 	addiu	sp,sp,104
4740b4a4:	0dd04202 	jal	47410808 <__errno>
4740b4a8:	00000000 	nop
4740b4ac:	0dd041ff 	jal	474107fc <getpid>
4740b4b0:	00408021 	move	s0,v0
4740b4b4:	8e050000 	lw	a1,0(s0)
4740b4b8:	3c084741 	lui	t0,0x4741
4740b4bc:	3c044741 	lui	a0,0x4741
4740b4c0:	3c074741 	lui	a3,0x4741
4740b4c4:	2409082c 	li	t1,2092
4740b4c8:	250323a8 	addiu	v1,t0,9128
4740b4cc:	2484459c 	addiu	a0,a0,17820
4740b4d0:	00403021 	move	a2,v0
4740b4d4:	24e741c4 	addiu	a3,a3,16836
4740b4d8:	afa90010 	sw	t1,16(sp)
4740b4dc:	afa30014 	sw	v1,20(sp)
4740b4e0:	0dd046c7 	jal	47411b1c <printf>
4740b4e4:	afb20018 	sw	s2,24(sp)
4740b4e8:	00001021 	move	v0,zero
4740b4ec:	8fbf0060 	lw	ra,96(sp)
4740b4f0:	8fb3005c 	lw	s3,92(sp)
4740b4f4:	8fb20058 	lw	s2,88(sp)
4740b4f8:	8fb10054 	lw	s1,84(sp)
4740b4fc:	8fb00050 	lw	s0,80(sp)
4740b500:	03e00008 	jr	ra
4740b504:	27bd0068 	addiu	sp,sp,104
4740b508:	0dd04202 	jal	47410808 <__errno>
4740b50c:	00000000 	nop
4740b510:	0dd041ff 	jal	474107fc <getpid>
4740b514:	00409821 	move	s3,v0
4740b518:	8e650000 	lw	a1,0(s3)
4740b51c:	3c0d4741 	lui	t5,0x4741
4740b520:	3c0b4741 	lui	t3,0x4741
4740b524:	3c064741 	lui	a2,0x4741
4740b528:	24c43948 	addiu	a0,a2,14664
4740b52c:	240c0834 	li	t4,2100
4740b530:	256a23a8 	addiu	t2,t3,9128
4740b534:	00403021 	move	a2,v0
4740b538:	25a741c4 	addiu	a3,t5,16836
4740b53c:	afac0010 	sw	t4,16(sp)
4740b540:	afaa0014 	sw	t2,20(sp)
4740b544:	0dd046c7 	jal	47411b1c <printf>
4740b548:	afb20018 	sw	s2,24(sp)
4740b54c:	0dd0422c 	jal	474108b0 <close>
4740b550:	02202021 	move	a0,s1
4740b554:	1000ffe5 	b	4740b4ec <sty_get_screen_size+0x108>
4740b558:	00001021 	move	v0,zero

4740b55c <sys_get_hotplugin_dev_info>:
4740b55c:	27bdffc0 	addiu	sp,sp,-64
4740b560:	24030002 	li	v1,2
4740b564:	afb00030 	sw	s0,48(sp)
4740b568:	afbf003c 	sw	ra,60(sp)
4740b56c:	afb20038 	sw	s2,56(sp)
4740b570:	afb10034 	sw	s1,52(sp)
4740b574:	00a08021 	move	s0,a1
4740b578:	afa00020 	sw	zero,32(sp)
4740b57c:	afa00024 	sw	zero,36(sp)
4740b580:	afa00028 	sw	zero,40(sp)
4740b584:	1083000e 	beq	a0,v1,4740b5c0 <sys_get_hotplugin_dev_info+0x64>
4740b588:	afa0002c 	sw	zero,44(sp)
4740b58c:	24020003 	li	v0,3
4740b590:	10820033 	beq	a0,v0,4740b660 <sys_get_hotplugin_dev_info+0x104>
4740b594:	24060001 	li	a2,1
4740b598:	10860008 	beq	a0,a2,4740b5bc <sys_get_hotplugin_dev_info+0x60>
4740b59c:	00002821 	move	a1,zero
4740b5a0:	8fbf003c 	lw	ra,60(sp)
4740b5a4:	8fb20038 	lw	s2,56(sp)
4740b5a8:	8fb10034 	lw	s1,52(sp)
4740b5ac:	8fb00030 	lw	s0,48(sp)
4740b5b0:	00a01021 	move	v0,a1
4740b5b4:	03e00008 	jr	ra
4740b5b8:	27bd0040 	addiu	sp,sp,64
4740b5bc:	afa30028 	sw	v1,40(sp)
4740b5c0:	27a40020 	addiu	a0,sp,32
4740b5c4:	1200002b 	beqz	s0,4740b674 <sys_get_hotplugin_dev_info+0x118>
4740b5c8:	afa4002c 	sw	a0,44(sp)
4740b5cc:	3c054741 	lui	a1,0x4741
4740b5d0:	24b245d0 	addiu	s2,a1,17872
4740b5d4:	02402021 	move	a0,s2
4740b5d8:	0dd04250 	jal	47410940 <open>
4740b5dc:	00002821 	move	a1,zero
4740b5e0:	04400055 	bltz	v0,4740b738 <sys_get_hotplugin_dev_info+0x1dc>
4740b5e4:	00408821 	move	s1,v0
4740b5e8:	00402021 	move	a0,v0
4740b5ec:	24050002 	li	a1,2
4740b5f0:	0dd0424a 	jal	47410928 <ioctl>
4740b5f4:	27a60028 	addiu	a2,sp,40
4740b5f8:	1440003b 	bnez	v0,4740b6e8 <sys_get_hotplugin_dev_info+0x18c>
4740b5fc:	8fa20020 	lw	v0,32(sp)
4740b600:	24030001 	li	v1,1
4740b604:	50430008 	beql	v0,v1,4740b628 <sys_get_hotplugin_dev_info+0xcc>
4740b608:	ae000000 	sw	zero,0(s0)
4740b60c:	24040002 	li	a0,2
4740b610:	50440005 	beql	v0,a0,4740b628 <sys_get_hotplugin_dev_info+0xcc>
4740b614:	ae030000 	sw	v1,0(s0)
4740b618:	54400003 	bnezl	v0,4740b628 <sys_get_hotplugin_dev_info+0xcc>
4740b61c:	ae040000 	sw	a0,0(s0)
4740b620:	24020003 	li	v0,3
4740b624:	ae020000 	sw	v0,0(s0)
4740b628:	8fa60024 	lw	a2,36(sp)
4740b62c:	14c00029 	bnez	a2,4740b6d4 <sys_get_hotplugin_dev_info+0x178>
4740b630:	24040001 	li	a0,1
4740b634:	ae000004 	sw	zero,4(s0)
4740b638:	0dd0422c 	jal	474108b0 <close>
4740b63c:	02202021 	move	a0,s1
4740b640:	24050001 	li	a1,1
4740b644:	8fbf003c 	lw	ra,60(sp)
4740b648:	8fb20038 	lw	s2,56(sp)
4740b64c:	8fb10034 	lw	s1,52(sp)
4740b650:	8fb00030 	lw	s0,48(sp)
4740b654:	00a01021 	move	v0,a1
4740b658:	03e00008 	jr	ra
4740b65c:	27bd0040 	addiu	sp,sp,64
4740b660:	24030001 	li	v1,1
4740b664:	27a40020 	addiu	a0,sp,32
4740b668:	afa30028 	sw	v1,40(sp)
4740b66c:	1600ffd7 	bnez	s0,4740b5cc <sys_get_hotplugin_dev_info+0x70>
4740b670:	afa4002c 	sw	a0,44(sp)
4740b674:	0dd04202 	jal	47410808 <__errno>
4740b678:	00000000 	nop
4740b67c:	0dd041ff 	jal	474107fc <getpid>
4740b680:	00408021 	move	s0,v0
4740b684:	8e050000 	lw	a1,0(s0)
4740b688:	3c0b4741 	lui	t3,0x4741
4740b68c:	3c094741 	lui	t1,0x4741
4740b690:	3c074741 	lui	a3,0x4741
4740b694:	240a0057 	li	t2,87
4740b698:	252823bc 	addiu	t0,t1,9148
4740b69c:	256445e0 	addiu	a0,t3,17888
4740b6a0:	00403021 	move	a2,v0
4740b6a4:	24e74638 	addiu	a3,a3,17976
4740b6a8:	afaa0010 	sw	t2,16(sp)
4740b6ac:	0dd046c7 	jal	47411b1c <printf>
4740b6b0:	afa80014 	sw	t0,20(sp)
4740b6b4:	00002821 	move	a1,zero
4740b6b8:	8fbf003c 	lw	ra,60(sp)
4740b6bc:	8fb20038 	lw	s2,56(sp)
4740b6c0:	8fb10034 	lw	s1,52(sp)
4740b6c4:	8fb00030 	lw	s0,48(sp)
4740b6c8:	00a01021 	move	v0,a1
4740b6cc:	03e00008 	jr	ra
4740b6d0:	27bd0040 	addiu	sp,sp,64
4740b6d4:	ae040004 	sw	a0,4(s0)
4740b6d8:	0dd0422c 	jal	474108b0 <close>
4740b6dc:	02202021 	move	a0,s1
4740b6e0:	1000ffd8 	b	4740b644 <sys_get_hotplugin_dev_info+0xe8>
4740b6e4:	24050001 	li	a1,1
4740b6e8:	0dd04202 	jal	47410808 <__errno>
4740b6ec:	00000000 	nop
4740b6f0:	0dd041ff 	jal	474107fc <getpid>
4740b6f4:	00408021 	move	s0,v0
4740b6f8:	8e050000 	lw	a1,0(s0)
4740b6fc:	3c034741 	lui	v1,0x4741
4740b700:	3c1f4741 	lui	ra,0x4741
4740b704:	3c184741 	lui	t8,0x4741
4740b708:	24644644 	addiu	a0,v1,17988
4740b70c:	24190065 	li	t9,101
4740b710:	271223bc 	addiu	s2,t8,9148
4740b714:	00403021 	move	a2,v0
4740b718:	27e74638 	addiu	a3,ra,17976
4740b71c:	afb90010 	sw	t9,16(sp)
4740b720:	0dd046c7 	jal	47411b1c <printf>
4740b724:	afb20014 	sw	s2,20(sp)
4740b728:	0dd0422c 	jal	474108b0 <close>
4740b72c:	02202021 	move	a0,s1
4740b730:	1000ffe1 	b	4740b6b8 <sys_get_hotplugin_dev_info+0x15c>
4740b734:	00002821 	move	a1,zero
4740b738:	0dd04202 	jal	47410808 <__errno>
4740b73c:	3c114741 	lui	s1,0x4741
4740b740:	0dd041ff 	jal	474107fc <getpid>
4740b744:	00408021 	move	s0,v0
4740b748:	8e050000 	lw	a1,0(s0)
4740b74c:	3c0f4741 	lui	t7,0x4741
4740b750:	3c0d4741 	lui	t5,0x4741
4740b754:	240e005f 	li	t6,95
4740b758:	25ac23bc 	addiu	t4,t5,9148
4740b75c:	2624459c 	addiu	a0,s1,17820
4740b760:	00403021 	move	a2,v0
4740b764:	25e74638 	addiu	a3,t7,17976
4740b768:	afae0010 	sw	t6,16(sp)
4740b76c:	afac0014 	sw	t4,20(sp)
4740b770:	0dd046c7 	jal	47411b1c <printf>
4740b774:	afb20018 	sw	s2,24(sp)
4740b778:	1000ffcf 	b	4740b6b8 <sys_get_hotplugin_dev_info+0x15c>
4740b77c:	00002821 	move	a1,zero

4740b780 <sys_power_threshold_check>:
4740b780:	27bdf798 	addiu	sp,sp,-2152
4740b784:	afb1085c 	sw	s1,2140(sp)
4740b788:	27b10048 	addiu	s1,sp,72
4740b78c:	afb20860 	sw	s2,2144(sp)
4740b790:	afb00858 	sw	s0,2136(sp)
4740b794:	00002821 	move	a1,zero
4740b798:	27b00450 	addiu	s0,sp,1104
4740b79c:	24060408 	li	a2,1032
4740b7a0:	00809021 	move	s2,a0
4740b7a4:	afbf0864 	sw	ra,2148(sp)
4740b7a8:	0dd045f0 	jal	474117c0 <memset>
4740b7ac:	02202021 	move	a0,s1
4740b7b0:	02002021 	move	a0,s0
4740b7b4:	00002821 	move	a1,zero
4740b7b8:	0dd045f0 	jal	474117c0 <memset>
4740b7bc:	24060404 	li	a2,1028
4740b7c0:	3c044741 	lui	a0,0x4741
4740b7c4:	02003021 	move	a2,s0
4740b7c8:	24844680 	addiu	a0,a0,18048
4740b7cc:	02202821 	move	a1,s1
4740b7d0:	24020fb7 	li	v0,4023
4740b7d4:	27a70040 	addiu	a3,sp,64
4740b7d8:	24100001 	li	s0,1
4740b7dc:	afa20048 	sw	v0,72(sp)
4740b7e0:	afb00040 	sw	s0,64(sp)
4740b7e4:	0dd01795 	jal	47405e54 <send_sync_msg>
4740b7e8:	afa00044 	sw	zero,68(sp)
4740b7ec:	27a40018 	addiu	a0,sp,24
4740b7f0:	27a50454 	addiu	a1,sp,1108
4740b7f4:	14400018 	bnez	v0,4740b858 <sys_power_threshold_check+0xd8>
4740b7f8:	24060028 	li	a2,40
4740b7fc:	0dd04202 	jal	47410808 <__errno>
4740b800:	00000000 	nop
4740b804:	0dd041ff 	jal	474107fc <getpid>
4740b808:	00409021 	move	s2,v0
4740b80c:	8e450000 	lw	a1,0(s2)
4740b810:	3c064741 	lui	a2,0x4741
4740b814:	3c084741 	lui	t0,0x4741
4740b818:	3c074741 	lui	a3,0x4741
4740b81c:	24c446a0 	addiu	a0,a2,18080
4740b820:	24090097 	li	t1,151
4740b824:	250323d8 	addiu	v1,t0,9176
4740b828:	00403021 	move	a2,v0
4740b82c:	24e74638 	addiu	a3,a3,17976
4740b830:	afa90010 	sw	t1,16(sp)
4740b834:	0dd046c7 	jal	47411b1c <printf>
4740b838:	afa30014 	sw	v1,20(sp)
4740b83c:	8fbf0864 	lw	ra,2148(sp)
4740b840:	8fb20860 	lw	s2,2144(sp)
4740b844:	8fb1085c 	lw	s1,2140(sp)
4740b848:	8fb00858 	lw	s0,2136(sp)
4740b84c:	00001021 	move	v0,zero
4740b850:	03e00008 	jr	ra
4740b854:	27bd0868 	addiu	sp,sp,2152
4740b858:	0dd04570 	jal	474115c0 <memcpy>
4740b85c:	00000000 	nop
4740b860:	8faf0028 	lw	t7,40(sp)
4740b864:	39ed0003 	xori	t5,t7,0x3
4740b868:	39ee0001 	xori	t6,t7,0x1
4740b86c:	2dcb0001 	sltiu	t3,t6,1
4740b870:	2dac0001 	sltiu	t4,t5,1
4740b874:	016c5025 	or	t2,t3,t4
4740b878:	15400004 	bnez	t2,4740b88c <sys_power_threshold_check+0x10c>
4740b87c:	24050077 	li	a1,119
4740b880:	8fb80020 	lw	t8,32(sp)
4740b884:	57100001 	bnel	t8,s0,4740b88c <sys_power_threshold_check+0x10c>
4740b888:	8fa50038 	lw	a1,56(sp)
4740b88c:	3c044741 	lui	a0,0x4741
4740b890:	00128080 	sll	s0,s2,0x2
4740b894:	2491706c 	addiu	s1,a0,28780
4740b898:	02111021 	addu	v0,s0,s1
4740b89c:	8c5f0000 	lw	ra,0(v0)
4740b8a0:	8fb20860 	lw	s2,2144(sp)
4740b8a4:	00bfc82b 	sltu	t9,a1,ra
4740b8a8:	8fb1085c 	lw	s1,2140(sp)
4740b8ac:	8fbf0864 	lw	ra,2148(sp)
4740b8b0:	8fb00858 	lw	s0,2136(sp)
4740b8b4:	2f220001 	sltiu	v0,t9,1
4740b8b8:	03e00008 	jr	ra
4740b8bc:	27bd0868 	addiu	sp,sp,2152

4740b8c0 <sys_power_compensation_set>:
4740b8c0:	27bdf788 	addiu	sp,sp,-2168
4740b8c4:	afb3086c 	sw	s3,2156(sp)
4740b8c8:	27b30048 	addiu	s3,sp,72
4740b8cc:	afb20868 	sw	s2,2152(sp)
4740b8d0:	afb10864 	sw	s1,2148(sp)
4740b8d4:	27b20450 	addiu	s2,sp,1104
4740b8d8:	00808821 	move	s1,a0
4740b8dc:	00002821 	move	a1,zero
4740b8e0:	02602021 	move	a0,s3
4740b8e4:	24060408 	li	a2,1032
4740b8e8:	afbf0870 	sw	ra,2160(sp)
4740b8ec:	0dd045f0 	jal	474117c0 <memset>
4740b8f0:	afb00860 	sw	s0,2144(sp)
4740b8f4:	02402021 	move	a0,s2
4740b8f8:	00002821 	move	a1,zero
4740b8fc:	0dd045f0 	jal	474117c0 <memset>
4740b900:	24060404 	li	a2,1028
4740b904:	3c084741 	lui	t0,0x4741
4740b908:	25067044 	addiu	a2,t0,28740
4740b90c:	00112880 	sll	a1,s1,0x2
4740b910:	00a68021 	addu	s0,a1,a2
4740b914:	8e070000 	lw	a3,0(s0)
4740b918:	27b1004c 	addiu	s1,sp,76
4740b91c:	24030fb1 	li	v1,4017
4740b920:	02202021 	move	a0,s1
4740b924:	00002821 	move	a1,zero
4740b928:	24060400 	li	a2,1024
4740b92c:	24020001 	li	v0,1
4740b930:	afa30048 	sw	v1,72(sp)
4740b934:	afa70858 	sw	a3,2136(sp)
4740b938:	afa20040 	sw	v0,64(sp)
4740b93c:	afa0085c 	sw	zero,2140(sp)
4740b940:	0dd045f0 	jal	474117c0 <memset>
4740b944:	afa00044 	sw	zero,68(sp)
4740b948:	02202021 	move	a0,s1
4740b94c:	27a50858 	addiu	a1,sp,2136
4740b950:	0dd04570 	jal	474115c0 <memcpy>
4740b954:	24060004 	li	a2,4
4740b958:	3c044741 	lui	a0,0x4741
4740b95c:	24844680 	addiu	a0,a0,18048
4740b960:	02602821 	move	a1,s3
4740b964:	02403021 	move	a2,s2
4740b968:	0dd01795 	jal	47405e54 <send_sync_msg>
4740b96c:	27a70040 	addiu	a3,sp,64
4740b970:	27a4085c 	addiu	a0,sp,2140
4740b974:	27a50454 	addiu	a1,sp,1108
4740b978:	14400019 	bnez	v0,4740b9e0 <sys_power_compensation_set+0x120>
4740b97c:	24060004 	li	a2,4
4740b980:	0dd04202 	jal	47410808 <__errno>
4740b984:	00000000 	nop
4740b988:	0dd041ff 	jal	474107fc <getpid>
4740b98c:	00409021 	move	s2,v0
4740b990:	8e450000 	lw	a1,0(s2)
4740b994:	3c0d4741 	lui	t5,0x4741
4740b998:	3c0c4741 	lui	t4,0x4741
4740b99c:	3c0a4741 	lui	t2,0x4741
4740b9a0:	240b00c4 	li	t3,196
4740b9a4:	254923f4 	addiu	t1,t2,9204
4740b9a8:	25a446a0 	addiu	a0,t5,18080
4740b9ac:	00403021 	move	a2,v0
4740b9b0:	25874638 	addiu	a3,t4,17976
4740b9b4:	afab0010 	sw	t3,16(sp)
4740b9b8:	0dd046c7 	jal	47411b1c <printf>
4740b9bc:	afa90014 	sw	t1,20(sp)
4740b9c0:	8fbf0870 	lw	ra,2160(sp)
4740b9c4:	8fb3086c 	lw	s3,2156(sp)
4740b9c8:	8fb20868 	lw	s2,2152(sp)
4740b9cc:	8fb10864 	lw	s1,2148(sp)
4740b9d0:	8fb00860 	lw	s0,2144(sp)
4740b9d4:	00001021 	move	v0,zero
4740b9d8:	03e00008 	jr	ra
4740b9dc:	27bd0878 	addiu	sp,sp,2168
4740b9e0:	0dd04570 	jal	474115c0 <memcpy>
4740b9e4:	00000000 	nop
4740b9e8:	8fa2085c 	lw	v0,2140(sp)
4740b9ec:	8fbf0870 	lw	ra,2160(sp)
4740b9f0:	8fb3086c 	lw	s3,2156(sp)
4740b9f4:	8fb20868 	lw	s2,2152(sp)
4740b9f8:	8fb10864 	lw	s1,2148(sp)
4740b9fc:	8fb00860 	lw	s0,2144(sp)
4740ba00:	03e00008 	jr	ra
4740ba04:	27bd0878 	addiu	sp,sp,2168

4740ba08 <sys_get_main_disk>:
4740ba08:	27bdffc0 	addiu	sp,sp,-64
4740ba0c:	3c044741 	lui	a0,0x4741
4740ba10:	248446dc 	addiu	a0,a0,18140
4740ba14:	27a50020 	addiu	a1,sp,32
4740ba18:	24060004 	li	a2,4
4740ba1c:	afbf0038 	sw	ra,56(sp)
4740ba20:	afb30034 	sw	s3,52(sp)
4740ba24:	afb20030 	sw	s2,48(sp)
4740ba28:	afb1002c 	sw	s1,44(sp)
4740ba2c:	afb00028 	sw	s0,40(sp)
4740ba30:	0dd046b8 	jal	47411ae0 <get_config>
4740ba34:	afa00020 	sw	zero,32(sp)
4740ba38:	04400055 	bltz	v0,4740bb90 <sys_get_main_disk+0x188>
4740ba3c:	8fa90020 	lw	t1,32(sp)
4740ba40:	24050001 	li	a1,1
4740ba44:	1125000f 	beq	t1,a1,4740ba84 <sys_get_main_disk+0x7c>
4740ba48:	3c134741 	lui	s3,0x4741
4740ba4c:	267146e8 	addiu	s1,s3,18152
4740ba50:	02202021 	move	a0,s1
4740ba54:	27a50020 	addiu	a1,sp,32
4740ba58:	0dd046b8 	jal	47411ae0 <get_config>
4740ba5c:	24060004 	li	a2,4
4740ba60:	04400022 	bltz	v0,4740baec <sys_get_main_disk+0xe4>
4740ba64:	8fa20020 	lw	v0,32(sp)
4740ba68:	8fbf0038 	lw	ra,56(sp)
4740ba6c:	8fb30034 	lw	s3,52(sp)
4740ba70:	8fb20030 	lw	s2,48(sp)
4740ba74:	8fb1002c 	lw	s1,44(sp)
4740ba78:	8fb00028 	lw	s0,40(sp)
4740ba7c:	03e00008 	jr	ra
4740ba80:	27bd0040 	addiu	sp,sp,64
4740ba84:	3c0a4741 	lui	t2,0x4741
4740ba88:	254446e8 	addiu	a0,t2,18152
4740ba8c:	27a50020 	addiu	a1,sp,32
4740ba90:	0dd046b0 	jal	47411ac0 <set_config>
4740ba94:	24060004 	li	a2,4
4740ba98:	0443fff3 	bgezl	v0,4740ba68 <sys_get_main_disk+0x60>
4740ba9c:	8fa20020 	lw	v0,32(sp)
4740baa0:	0dd04202 	jal	47410808 <__errno>
4740baa4:	3c114741 	lui	s1,0x4741
4740baa8:	0dd041ff 	jal	474107fc <getpid>
4740baac:	00409021 	move	s2,v0
4740bab0:	8e450000 	lw	a1,0(s2)
4740bab4:	3c0f4741 	lui	t7,0x4741
4740bab8:	3c0d4741 	lui	t5,0x4741
4740babc:	8fab0020 	lw	t3,32(sp)
4740bac0:	240e00de 	li	t6,222
4740bac4:	25ac2410 	addiu	t4,t5,9232
4740bac8:	262446f4 	addiu	a0,s1,18164
4740bacc:	00403021 	move	a2,v0
4740bad0:	25e74638 	addiu	a3,t7,17976
4740bad4:	afae0010 	sw	t6,16(sp)
4740bad8:	afac0014 	sw	t4,20(sp)
4740badc:	0dd046c7 	jal	47411b1c <printf>
4740bae0:	afab0018 	sw	t3,24(sp)
4740bae4:	1000ffe0 	b	4740ba68 <sys_get_main_disk+0x60>
4740bae8:	8fa20020 	lw	v0,32(sp)
4740baec:	0dd04202 	jal	47410808 <__errno>
4740baf0:	00000000 	nop
4740baf4:	0dd041ff 	jal	474107fc <getpid>
4740baf8:	00408021 	move	s0,v0
4740bafc:	3c044741 	lui	a0,0x4741
4740bb00:	8e050000 	lw	a1,0(s0)
4740bb04:	24924638 	addiu	s2,a0,17976
4740bb08:	3c1f4741 	lui	ra,0x4741
4740bb0c:	3c194741 	lui	t9,0x4741
4740bb10:	27f32410 	addiu	s3,ra,9232
4740bb14:	27244740 	addiu	a0,t9,18240
4740bb18:	00403021 	move	a2,v0
4740bb1c:	241800e8 	li	t8,232
4740bb20:	02403821 	move	a3,s2
4740bb24:	afb80010 	sw	t8,16(sp)
4740bb28:	0dd046c7 	jal	47411b1c <printf>
4740bb2c:	afb30014 	sw	s3,20(sp)
4740bb30:	02202021 	move	a0,s1
4740bb34:	27a50020 	addiu	a1,sp,32
4740bb38:	24060004 	li	a2,4
4740bb3c:	0dd046b0 	jal	47411ac0 <set_config>
4740bb40:	afa00020 	sw	zero,32(sp)
4740bb44:	0443ffc8 	bgezl	v0,4740ba68 <sys_get_main_disk+0x60>
4740bb48:	8fa20020 	lw	v0,32(sp)
4740bb4c:	0dd04202 	jal	47410808 <__errno>
4740bb50:	00000000 	nop
4740bb54:	0dd041ff 	jal	474107fc <getpid>
4740bb58:	00408821 	move	s1,v0
4740bb5c:	00403021 	move	a2,v0
4740bb60:	8e250000 	lw	a1,0(s1)
4740bb64:	3c084741 	lui	t0,0x4741
4740bb68:	8fa20020 	lw	v0,32(sp)
4740bb6c:	240300ed 	li	v1,237
4740bb70:	250446f4 	addiu	a0,t0,18164
4740bb74:	02403821 	move	a3,s2
4740bb78:	afa30010 	sw	v1,16(sp)
4740bb7c:	afb30014 	sw	s3,20(sp)
4740bb80:	0dd046c7 	jal	47411b1c <printf>
4740bb84:	afa20018 	sw	v0,24(sp)
4740bb88:	1000ffb7 	b	4740ba68 <sys_get_main_disk+0x60>
4740bb8c:	8fa20020 	lw	v0,32(sp)
4740bb90:	0dd04202 	jal	47410808 <__errno>
4740bb94:	00000000 	nop
4740bb98:	0dd041ff 	jal	474107fc <getpid>
4740bb9c:	00408021 	move	s0,v0
4740bba0:	8e050000 	lw	a1,0(s0)
4740bba4:	3c064741 	lui	a2,0x4741
4740bba8:	3c034741 	lui	v1,0x4741
4740bbac:	3c074741 	lui	a3,0x4741
4740bbb0:	24c44788 	addiu	a0,a2,18312
4740bbb4:	240800d2 	li	t0,210
4740bbb8:	00403021 	move	a2,v0
4740bbbc:	24e74638 	addiu	a3,a3,17976
4740bbc0:	24622410 	addiu	v0,v1,9232
4740bbc4:	afa80010 	sw	t0,16(sp)
4740bbc8:	0dd046c7 	jal	47411b1c <printf>
4740bbcc:	afa20014 	sw	v0,20(sp)
4740bbd0:	8fbf0038 	lw	ra,56(sp)
4740bbd4:	8fb30034 	lw	s3,52(sp)
4740bbd8:	8fb20030 	lw	s2,48(sp)
4740bbdc:	8fb1002c 	lw	s1,44(sp)
4740bbe0:	8fb00028 	lw	s0,40(sp)
4740bbe4:	00001021 	move	v0,zero
4740bbe8:	03e00008 	jr	ra
4740bbec:	27bd0040 	addiu	sp,sp,64

4740bbf0 <sys_set_main_disk>:
4740bbf0:	27bdffd8 	addiu	sp,sp,-40
4740bbf4:	afa40028 	sw	a0,40(sp)
4740bbf8:	3c044741 	lui	a0,0x4741
4740bbfc:	248446e8 	addiu	a0,a0,18152
4740bc00:	27a50028 	addiu	a1,sp,40
4740bc04:	24060004 	li	a2,4
4740bc08:	afbf0024 	sw	ra,36(sp)
4740bc0c:	0dd046b0 	jal	47411ac0 <set_config>
4740bc10:	afb00020 	sw	s0,32(sp)
4740bc14:	04400006 	bltz	v0,4740bc30 <sys_set_main_disk+0x40>
4740bc18:	24030001 	li	v1,1
4740bc1c:	8fbf0024 	lw	ra,36(sp)
4740bc20:	8fb00020 	lw	s0,32(sp)
4740bc24:	00601021 	move	v0,v1
4740bc28:	03e00008 	jr	ra
4740bc2c:	27bd0028 	addiu	sp,sp,40
4740bc30:	0dd04202 	jal	47410808 <__errno>
4740bc34:	00000000 	nop
4740bc38:	0dd041ff 	jal	474107fc <getpid>
4740bc3c:	00408021 	move	s0,v0
4740bc40:	8e050000 	lw	a1,0(s0)
4740bc44:	8fa30028 	lw	v1,40(sp)
4740bc48:	3c064741 	lui	a2,0x4741
4740bc4c:	3c084741 	lui	t0,0x4741
4740bc50:	3c074741 	lui	a3,0x4741
4740bc54:	24c446f4 	addiu	a0,a2,18164
4740bc58:	240900fa 	li	t1,250
4740bc5c:	00403021 	move	a2,v0
4740bc60:	24e74638 	addiu	a3,a3,17976
4740bc64:	25022424 	addiu	v0,t0,9252
4740bc68:	afa30018 	sw	v1,24(sp)
4740bc6c:	afa90010 	sw	t1,16(sp)
4740bc70:	0dd046c7 	jal	47411b1c <printf>
4740bc74:	afa20014 	sw	v0,20(sp)
4740bc78:	00001821 	move	v1,zero
4740bc7c:	8fbf0024 	lw	ra,36(sp)
4740bc80:	8fb00020 	lw	s0,32(sp)
4740bc84:	00601021 	move	v0,v1
4740bc88:	03e00008 	jr	ra
4740bc8c:	27bd0028 	addiu	sp,sp,40

4740bc90 <_open_dev>:
4740bc90:	27bdffd0 	addiu	sp,sp,-48
4740bc94:	3c024741 	lui	v0,0x4741
4740bc98:	afb10024 	sw	s1,36(sp)
4740bc9c:	245147cc 	addiu	s1,v0,18380
4740bca0:	02202021 	move	a0,s1
4740bca4:	24050002 	li	a1,2
4740bca8:	afbf0028 	sw	ra,40(sp)
4740bcac:	0dd04250 	jal	47410940 <open>
4740bcb0:	afb00020 	sw	s0,32(sp)
4740bcb4:	04400008 	bltz	v0,4740bcd8 <_open_dev+0x48>
4740bcb8:	3c034741 	lui	v1,0x4741
4740bcbc:	8fbf0028 	lw	ra,40(sp)
4740bcc0:	8fb10024 	lw	s1,36(sp)
4740bcc4:	8fb00020 	lw	s0,32(sp)
4740bcc8:	ac627088 	sw	v0,28808(v1)
4740bccc:	27bd0030 	addiu	sp,sp,48
4740bcd0:	03e00008 	jr	ra
4740bcd4:	24020001 	li	v0,1
4740bcd8:	2405ffff 	li	a1,-1
4740bcdc:	0dd04202 	jal	47410808 <__errno>
4740bce0:	ac657088 	sw	a1,28808(v1)
4740bce4:	0dd041ff 	jal	474107fc <getpid>
4740bce8:	00408021 	move	s0,v0
4740bcec:	8e050000 	lw	a1,0(s0)
4740bcf0:	3c084741 	lui	t0,0x4741
4740bcf4:	3c044741 	lui	a0,0x4741
4740bcf8:	3c074741 	lui	a3,0x4741
4740bcfc:	24090064 	li	t1,100
4740bd00:	25032438 	addiu	v1,t0,9272
4740bd04:	2484459c 	addiu	a0,a0,17820
4740bd08:	00403021 	move	a2,v0
4740bd0c:	24e747d4 	addiu	a3,a3,18388
4740bd10:	afb10018 	sw	s1,24(sp)
4740bd14:	afa90010 	sw	t1,16(sp)
4740bd18:	0dd046c7 	jal	47411b1c <printf>
4740bd1c:	afa30014 	sw	v1,20(sp)
4740bd20:	8fbf0028 	lw	ra,40(sp)
4740bd24:	8fb10024 	lw	s1,36(sp)
4740bd28:	8fb00020 	lw	s0,32(sp)
4740bd2c:	00001021 	move	v0,zero
4740bd30:	03e00008 	jr	ra
4740bd34:	27bd0030 	addiu	sp,sp,48

4740bd38 <_close_dev>:
4740bd38:	27bdffd0 	addiu	sp,sp,-48
4740bd3c:	afb10024 	sw	s1,36(sp)
4740bd40:	afb00020 	sw	s0,32(sp)
4740bd44:	afbf0028 	sw	ra,40(sp)
4740bd48:	3c114741 	lui	s1,0x4741
4740bd4c:	8e227088 	lw	v0,28808(s1)
4740bd50:	2410ffff 	li	s0,-1
4740bd54:	00402021 	move	a0,v0
4740bd58:	10500006 	beq	v0,s0,4740bd74 <_close_dev+0x3c>
4740bd5c:	00001821 	move	v1,zero
4740bd60:	0dd0422c 	jal	474108b0 <close>
4740bd64:	00000000 	nop
4740bd68:	14400008 	bnez	v0,4740bd8c <_close_dev+0x54>
4740bd6c:	24030001 	li	v1,1
4740bd70:	ae307088 	sw	s0,28808(s1)
4740bd74:	8fbf0028 	lw	ra,40(sp)
4740bd78:	8fb10024 	lw	s1,36(sp)
4740bd7c:	8fb00020 	lw	s0,32(sp)
4740bd80:	00601021 	move	v0,v1
4740bd84:	03e00008 	jr	ra
4740bd88:	27bd0030 	addiu	sp,sp,48
4740bd8c:	0dd04202 	jal	47410808 <__errno>
4740bd90:	00000000 	nop
4740bd94:	0dd041ff 	jal	474107fc <getpid>
4740bd98:	00408021 	move	s0,v0
4740bd9c:	8e050000 	lw	a1,0(s0)
4740bda0:	3c0a4741 	lui	t2,0x4741
4740bda4:	3c084741 	lui	t0,0x4741
4740bda8:	3c044741 	lui	a0,0x4741
4740bdac:	3c074741 	lui	a3,0x4741
4740bdb0:	250347cc 	addiu	v1,t0,18380
4740bdb4:	240b0071 	li	t3,113
4740bdb8:	25492444 	addiu	t1,t2,9284
4740bdbc:	248447e0 	addiu	a0,a0,18400
4740bdc0:	00403021 	move	a2,v0
4740bdc4:	24e747d4 	addiu	a3,a3,18388
4740bdc8:	afa30018 	sw	v1,24(sp)
4740bdcc:	afab0010 	sw	t3,16(sp)
4740bdd0:	0dd046c7 	jal	47411b1c <printf>
4740bdd4:	afa90014 	sw	t1,20(sp)
4740bdd8:	00001821 	move	v1,zero
4740bddc:	8fbf0028 	lw	ra,40(sp)
4740bde0:	8fb10024 	lw	s1,36(sp)
4740bde4:	8fb00020 	lw	s0,32(sp)
4740bde8:	00601021 	move	v0,v1
4740bdec:	03e00008 	jr	ra
4740bdf0:	27bd0030 	addiu	sp,sp,48

4740bdf4 <sys_pm_get_clk_info>:
4740bdf4:	27bdffb8 	addiu	sp,sp,-72
4740bdf8:	afb3003c 	sw	s3,60(sp)
4740bdfc:	afb00030 	sw	s0,48(sp)
4740be00:	afbf0040 	sw	ra,64(sp)
4740be04:	afb20038 	sw	s2,56(sp)
4740be08:	afb10034 	sw	s1,52(sp)
4740be0c:	00809821 	move	s3,a0
4740be10:	afa00010 	sw	zero,16(sp)
4740be14:	afa00014 	sw	zero,20(sp)
4740be18:	afa00018 	sw	zero,24(sp)
4740be1c:	afa0001c 	sw	zero,28(sp)
4740be20:	afa00020 	sw	zero,32(sp)
4740be24:	afa00028 	sw	zero,40(sp)
4740be28:	0dd02f24 	jal	4740bc90 <_open_dev>
4740be2c:	afa0002c 	sw	zero,44(sp)
4740be30:	00408021 	move	s0,v0
4740be34:	24020001 	li	v0,1
4740be38:	1202000a 	beq	s0,v0,4740be64 <sys_pm_get_clk_info+0x70>
4740be3c:	27b10028 	addiu	s1,sp,40
4740be40:	00003821 	move	a3,zero
4740be44:	8fbf0040 	lw	ra,64(sp)
4740be48:	8fb3003c 	lw	s3,60(sp)
4740be4c:	8fb20038 	lw	s2,56(sp)
4740be50:	8fb10034 	lw	s1,52(sp)
4740be54:	8fb00030 	lw	s0,48(sp)
4740be58:	00e01021 	move	v0,a3
4740be5c:	03e00008 	jr	ra
4740be60:	27bd0048 	addiu	sp,sp,72
4740be64:	3c124741 	lui	s2,0x4741
4740be68:	24050004 	li	a1,4
4740be6c:	1260fff4 	beqz	s3,4740be40 <sys_pm_get_clk_info+0x4c>
4740be70:	02203021 	move	a2,s1
4740be74:	8e447088 	lw	a0,28808(s2)
4740be78:	0dd0424a 	jal	47410928 <ioctl>
4740be7c:	afa00028 	sw	zero,40(sp)
4740be80:	8faf002c 	lw	t7,44(sp)
4740be84:	8e447088 	lw	a0,28808(s2)
4740be88:	02203021 	move	a2,s1
4740be8c:	24050004 	li	a1,4
4740be90:	afaf0010 	sw	t7,16(sp)
4740be94:	0dd0424a 	jal	47410928 <ioctl>
4740be98:	afb00028 	sw	s0,40(sp)
4740be9c:	8fae002c 	lw	t6,44(sp)
4740bea0:	8e447088 	lw	a0,28808(s2)
4740bea4:	240d0002 	li	t5,2
4740bea8:	02203021 	move	a2,s1
4740beac:	24050004 	li	a1,4
4740beb0:	afae0014 	sw	t6,20(sp)
4740beb4:	0dd0424a 	jal	47410928 <ioctl>
4740beb8:	afad0028 	sw	t5,40(sp)
4740bebc:	8fac002c 	lw	t4,44(sp)
4740bec0:	8e447088 	lw	a0,28808(s2)
4740bec4:	240b0003 	li	t3,3
4740bec8:	02203021 	move	a2,s1
4740becc:	24050004 	li	a1,4
4740bed0:	afac0018 	sw	t4,24(sp)
4740bed4:	0dd0424a 	jal	47410928 <ioctl>
4740bed8:	afab0028 	sw	t3,40(sp)
4740bedc:	8e447088 	lw	a0,28808(s2)
4740bee0:	8faa002c 	lw	t2,44(sp)
4740bee4:	02203021 	move	a2,s1
4740bee8:	24050004 	li	a1,4
4740beec:	24090004 	li	t1,4
4740bef0:	afaa001c 	sw	t2,28(sp)
4740bef4:	0dd0424a 	jal	47410928 <ioctl>
4740bef8:	afa90028 	sw	t1,40(sp)
4740befc:	8fa7002c 	lw	a3,44(sp)
4740bf00:	0dd02f4e 	jal	4740bd38 <_close_dev>
4740bf04:	afa70020 	sw	a3,32(sp)
4740bf08:	8fa30010 	lw	v1,16(sp)
4740bf0c:	8fa40014 	lw	a0,20(sp)
4740bf10:	8fa50018 	lw	a1,24(sp)
4740bf14:	8fa6001c 	lw	a2,28(sp)
4740bf18:	8fa80020 	lw	t0,32(sp)
4740bf1c:	24070001 	li	a3,1
4740bf20:	ae680010 	sw	t0,16(s3)
4740bf24:	ae630000 	sw	v1,0(s3)
4740bf28:	ae640004 	sw	a0,4(s3)
4740bf2c:	ae650008 	sw	a1,8(s3)
4740bf30:	ae66000c 	sw	a2,12(s3)
4740bf34:	8fbf0040 	lw	ra,64(sp)
4740bf38:	8fb3003c 	lw	s3,60(sp)
4740bf3c:	8fb20038 	lw	s2,56(sp)
4740bf40:	8fb10034 	lw	s1,52(sp)
4740bf44:	8fb00030 	lw	s0,48(sp)
4740bf48:	00e01021 	move	v0,a3
4740bf4c:	03e00008 	jr	ra
4740bf50:	27bd0048 	addiu	sp,sp,72

4740bf54 <sys_pm_clear_clk_domain>:
4740bf54:	27bdffd8 	addiu	sp,sp,-40
4740bf58:	afb1001c 	sw	s1,28(sp)
4740bf5c:	afb00018 	sw	s0,24(sp)
4740bf60:	afbf0020 	sw	ra,32(sp)
4740bf64:	24100001 	li	s0,1
4740bf68:	0dd02f24 	jal	4740bc90 <_open_dev>
4740bf6c:	00808821 	move	s1,a0
4740bf70:	10500007 	beq	v0,s0,4740bf90 <sys_pm_clear_clk_domain+0x3c>
4740bf74:	02203021 	move	a2,s1
4740bf78:	8fbf0020 	lw	ra,32(sp)
4740bf7c:	8fb1001c 	lw	s1,28(sp)
4740bf80:	8fb00018 	lw	s0,24(sp)
4740bf84:	00001021 	move	v0,zero
4740bf88:	03e00008 	jr	ra
4740bf8c:	27bd0028 	addiu	sp,sp,40
4740bf90:	1220fff9 	beqz	s1,4740bf78 <sys_pm_clear_clk_domain+0x24>
4740bf94:	24050006 	li	a1,6
4740bf98:	3c024741 	lui	v0,0x4741
4740bf9c:	0dd0424a 	jal	47410928 <ioctl>
4740bfa0:	8c447088 	lw	a0,28808(v0)
4740bfa4:	14400009 	bnez	v0,4740bfcc <sys_pm_clear_clk_domain+0x78>
4740bfa8:	00000000 	nop
4740bfac:	0dd02f4e 	jal	4740bd38 <_close_dev>
4740bfb0:	00000000 	nop
4740bfb4:	02001021 	move	v0,s0
4740bfb8:	8fbf0020 	lw	ra,32(sp)
4740bfbc:	8fb1001c 	lw	s1,28(sp)
4740bfc0:	8fb00018 	lw	s0,24(sp)
4740bfc4:	03e00008 	jr	ra
4740bfc8:	27bd0028 	addiu	sp,sp,40
4740bfcc:	0dd04202 	jal	47410808 <__errno>
4740bfd0:	00000000 	nop
4740bfd4:	0dd041ff 	jal	474107fc <getpid>
4740bfd8:	00408021 	move	s0,v0
4740bfdc:	8e050000 	lw	a1,0(s0)
4740bfe0:	3c084741 	lui	t0,0x4741
4740bfe4:	3c044741 	lui	a0,0x4741
4740bfe8:	3c074741 	lui	a3,0x4741
4740bfec:	2409002d 	li	t1,45
4740bff0:	25032450 	addiu	v1,t0,9296
4740bff4:	24844818 	addiu	a0,a0,18456
4740bff8:	00403021 	move	a2,v0
4740bffc:	24e747d4 	addiu	a3,a3,18388
4740c000:	00008021 	move	s0,zero
4740c004:	afa90010 	sw	t1,16(sp)
4740c008:	0dd046c7 	jal	47411b1c <printf>
4740c00c:	afa30014 	sw	v1,20(sp)
4740c010:	0dd02f4e 	jal	4740bd38 <_close_dev>
4740c014:	00000000 	nop
4740c018:	1000ffe7 	b	4740bfb8 <sys_pm_clear_clk_domain+0x64>
4740c01c:	02001021 	move	v0,s0

4740c020 <sys_pm_set_clk_domain>:
4740c020:	27bdffd8 	addiu	sp,sp,-40
4740c024:	afb1001c 	sw	s1,28(sp)
4740c028:	afb00018 	sw	s0,24(sp)
4740c02c:	afbf0020 	sw	ra,32(sp)
4740c030:	24100001 	li	s0,1
4740c034:	0dd02f24 	jal	4740bc90 <_open_dev>
4740c038:	00808821 	move	s1,a0
4740c03c:	10500007 	beq	v0,s0,4740c05c <sys_pm_set_clk_domain+0x3c>
4740c040:	02203021 	move	a2,s1
4740c044:	8fbf0020 	lw	ra,32(sp)
4740c048:	8fb1001c 	lw	s1,28(sp)
4740c04c:	8fb00018 	lw	s0,24(sp)
4740c050:	00001021 	move	v0,zero
4740c054:	03e00008 	jr	ra
4740c058:	27bd0028 	addiu	sp,sp,40
4740c05c:	1220fff9 	beqz	s1,4740c044 <sys_pm_set_clk_domain+0x24>
4740c060:	24050005 	li	a1,5
4740c064:	3c024741 	lui	v0,0x4741
4740c068:	0dd0424a 	jal	47410928 <ioctl>
4740c06c:	8c447088 	lw	a0,28808(v0)
4740c070:	14400009 	bnez	v0,4740c098 <sys_pm_set_clk_domain+0x78>
4740c074:	00000000 	nop
4740c078:	0dd02f4e 	jal	4740bd38 <_close_dev>
4740c07c:	00000000 	nop
4740c080:	02001021 	move	v0,s0
4740c084:	8fbf0020 	lw	ra,32(sp)
4740c088:	8fb1001c 	lw	s1,28(sp)
4740c08c:	8fb00018 	lw	s0,24(sp)
4740c090:	03e00008 	jr	ra
4740c094:	27bd0028 	addiu	sp,sp,40
4740c098:	0dd04202 	jal	47410808 <__errno>
4740c09c:	00000000 	nop
4740c0a0:	0dd041ff 	jal	474107fc <getpid>
4740c0a4:	00408021 	move	s0,v0
4740c0a8:	8e050000 	lw	a1,0(s0)
4740c0ac:	3c084741 	lui	t0,0x4741
4740c0b0:	3c044741 	lui	a0,0x4741
4740c0b4:	3c074741 	lui	a3,0x4741
4740c0b8:	2409001b 	li	t1,27
4740c0bc:	25032468 	addiu	v1,t0,9320
4740c0c0:	24844818 	addiu	a0,a0,18456
4740c0c4:	00403021 	move	a2,v0
4740c0c8:	24e747d4 	addiu	a3,a3,18388
4740c0cc:	00008021 	move	s0,zero
4740c0d0:	afa90010 	sw	t1,16(sp)
4740c0d4:	0dd046c7 	jal	47411b1c <printf>
4740c0d8:	afa30014 	sw	v1,20(sp)
4740c0dc:	0dd02f4e 	jal	4740bd38 <_close_dev>
4740c0e0:	00000000 	nop
4740c0e4:	1000ffe7 	b	4740c084 <sys_pm_set_clk_domain+0x64>
4740c0e8:	02001021 	move	v0,s0

4740c0ec <sys_get_cur_theme_name>:
4740c0ec:	27bdfed0 	addiu	sp,sp,-304
4740c0f0:	afb00118 	sw	s0,280(sp)
4740c0f4:	27b00018 	addiu	s0,sp,24
4740c0f8:	02002021 	move	a0,s0
4740c0fc:	00002821 	move	a1,zero
4740c100:	24060100 	li	a2,256
4740c104:	afbf0128 	sw	ra,296(sp)
4740c108:	afb30124 	sw	s3,292(sp)
4740c10c:	afb20120 	sw	s2,288(sp)
4740c110:	0dd045f0 	jal	474117c0 <memset>
4740c114:	afb1011c 	sw	s1,284(sp)
4740c118:	3c024741 	lui	v0,0x4741
4740c11c:	24524e6c 	addiu	s2,v0,20076
4740c120:	02402021 	move	a0,s2
4740c124:	02002821 	move	a1,s0
4740c128:	0dd046b8 	jal	47411ae0 <get_config>
4740c12c:	24060100 	li	a2,256
4740c130:	3c034741 	lui	v1,0x4741
4740c134:	24737ea4 	addiu	s3,v1,32420
4740c138:	02002021 	move	a0,s0
4740c13c:	02602821 	move	a1,s3
4740c140:	0440000d 	bltz	v0,4740c178 <sys_get_cur_theme_name+0x8c>
4740c144:	24060100 	li	a2,256
4740c148:	02002821 	move	a1,s0
4740c14c:	02602021 	move	a0,s3
4740c150:	0dd04570 	jal	474115c0 <memcpy>
4740c154:	24060100 	li	a2,256
4740c158:	02601021 	move	v0,s3
4740c15c:	8fbf0128 	lw	ra,296(sp)
4740c160:	8fb30124 	lw	s3,292(sp)
4740c164:	8fb20120 	lw	s2,288(sp)
4740c168:	8fb1011c 	lw	s1,284(sp)
4740c16c:	8fb00118 	lw	s0,280(sp)
4740c170:	03e00008 	jr	ra
4740c174:	27bd0130 	addiu	sp,sp,304
4740c178:	0dd04570 	jal	474115c0 <memcpy>
4740c17c:	00000000 	nop
4740c180:	02402021 	move	a0,s2
4740c184:	02002821 	move	a1,s0
4740c188:	0dd046b0 	jal	47411ac0 <set_config>
4740c18c:	24060100 	li	a2,256
4740c190:	04400009 	bltz	v0,4740c1b8 <sys_get_cur_theme_name+0xcc>
4740c194:	00000000 	nop
4740c198:	02601021 	move	v0,s3
4740c19c:	8fbf0128 	lw	ra,296(sp)
4740c1a0:	8fb30124 	lw	s3,292(sp)
4740c1a4:	8fb20120 	lw	s2,288(sp)
4740c1a8:	8fb1011c 	lw	s1,284(sp)
4740c1ac:	8fb00118 	lw	s0,280(sp)
4740c1b0:	03e00008 	jr	ra
4740c1b4:	27bd0130 	addiu	sp,sp,304
4740c1b8:	0dd04202 	jal	47410808 <__errno>
4740c1bc:	00000000 	nop
4740c1c0:	0dd041ff 	jal	474107fc <getpid>
4740c1c4:	00408021 	move	s0,v0
4740c1c8:	8e050000 	lw	a1,0(s0)
4740c1cc:	3c094741 	lui	t1,0x4741
4740c1d0:	3c044741 	lui	a0,0x4741
4740c1d4:	3c074741 	lui	a3,0x4741
4740c1d8:	240a017c 	li	t2,380
4740c1dc:	25282480 	addiu	t0,t1,9344
4740c1e0:	24844e78 	addiu	a0,a0,20088
4740c1e4:	00403021 	move	a2,v0
4740c1e8:	24e74eb0 	addiu	a3,a3,20144
4740c1ec:	afaa0010 	sw	t2,16(sp)
4740c1f0:	0dd046c7 	jal	47411b1c <printf>
4740c1f4:	afa80014 	sw	t0,20(sp)
4740c1f8:	1000ffe8 	b	4740c19c <sys_get_cur_theme_name+0xb0>
4740c1fc:	02601021 	move	v0,s3

4740c200 <sys_get_common_theme_res_dir>:
4740c200:	27bdffe8 	addiu	sp,sp,-24
4740c204:	afbf0014 	sw	ra,20(sp)
4740c208:	0dd0303b 	jal	4740c0ec <sys_get_cur_theme_name>
4740c20c:	afb00010 	sw	s0,16(sp)
4740c210:	3c034741 	lui	v1,0x4741
4740c214:	24707fa4 	addiu	s0,v1,32676
4740c218:	3c054741 	lui	a1,0x4741
4740c21c:	3c064741 	lui	a2,0x4741
4740c220:	02002021 	move	a0,s0
4740c224:	24a54ec0 	addiu	a1,a1,20160
4740c228:	24c64ed0 	addiu	a2,a2,20176
4740c22c:	0dd04252 	jal	47410948 <sprintf>
4740c230:	00403821 	move	a3,v0
4740c234:	02001021 	move	v0,s0
4740c238:	8fbf0014 	lw	ra,20(sp)
4740c23c:	8fb00010 	lw	s0,16(sp)
4740c240:	03e00008 	jr	ra
4740c244:	27bd0018 	addiu	sp,sp,24

4740c248 <sys_get_app_theme_res_dir>:
4740c248:	27bdffc0 	addiu	sp,sp,-64
4740c24c:	afbf003c 	sw	ra,60(sp)
4740c250:	afb00038 	sw	s0,56(sp)
4740c254:	afa00018 	sw	zero,24(sp)
4740c258:	afa0001c 	sw	zero,28(sp)
4740c25c:	afa00020 	sw	zero,32(sp)
4740c260:	afa00024 	sw	zero,36(sp)
4740c264:	afa00028 	sw	zero,40(sp)
4740c268:	afa0002c 	sw	zero,44(sp)
4740c26c:	afa00030 	sw	zero,48(sp)
4740c270:	0dd041ff 	jal	474107fc <getpid>
4740c274:	afa00034 	sw	zero,52(sp)
4740c278:	0dd00015 	jal	47400054 <get_app_name>
4740c27c:	00402021 	move	a0,v0
4740c280:	10400020 	beqz	v0,4740c304 <sys_get_app_theme_res_dir+0xbc>
4740c284:	00402821 	move	a1,v0
4740c288:	27a40018 	addiu	a0,sp,24
4740c28c:	0dd0453e 	jal	474114f8 <strncpy>
4740c290:	24060020 	li	a2,32
4740c294:	2405002e 	li	a1,46
4740c298:	27a30018 	addiu	v1,sp,24
4740c29c:	10000004 	b	4740c2b0 <sys_get_app_theme_res_dir+0x68>
4740c2a0:	27a40038 	addiu	a0,sp,56
4740c2a4:	0064502a 	slt	t2,v1,a0
4740c2a8:	11400005 	beqz	t2,4740c2c0 <sys_get_app_theme_res_dir+0x78>
4740c2ac:	00000000 	nop
4740c2b0:	80660000 	lb	a2,0(v1)
4740c2b4:	54c5fffb 	bnel	a2,a1,4740c2a4 <sys_get_app_theme_res_dir+0x5c>
4740c2b8:	24630001 	addiu	v1,v1,1
4740c2bc:	a0600000 	sb	zero,0(v1)
4740c2c0:	0dd0303b 	jal	4740c0ec <sys_get_cur_theme_name>
4740c2c4:	00000000 	nop
4740c2c8:	3c0c4742 	lui	t4,0x4742
4740c2cc:	259081a4 	addiu	s0,t4,-32348
4740c2d0:	3c0b4741 	lui	t3,0x4741
4740c2d4:	3c054741 	lui	a1,0x4741
4740c2d8:	02002021 	move	a0,s0
4740c2dc:	27a70018 	addiu	a3,sp,24
4740c2e0:	24a54ef0 	addiu	a1,a1,20208
4740c2e4:	25664ee0 	addiu	a2,t3,20192
4740c2e8:	0dd04252 	jal	47410948 <sprintf>
4740c2ec:	afa20010 	sw	v0,16(sp)
4740c2f0:	02001021 	move	v0,s0
4740c2f4:	8fbf003c 	lw	ra,60(sp)
4740c2f8:	8fb00038 	lw	s0,56(sp)
4740c2fc:	03e00008 	jr	ra
4740c300:	27bd0040 	addiu	sp,sp,64
4740c304:	0dd04202 	jal	47410808 <__errno>
4740c308:	00000000 	nop
4740c30c:	0dd041ff 	jal	474107fc <getpid>
4740c310:	00408021 	move	s0,v0
4740c314:	8e050000 	lw	a1,0(s0)
4740c318:	3c084741 	lui	t0,0x4741
4740c31c:	3c044741 	lui	a0,0x4741
4740c320:	3c074741 	lui	a3,0x4741
4740c324:	00403021 	move	a2,v0
4740c328:	24090158 	li	t1,344
4740c32c:	25022498 	addiu	v0,t0,9368
4740c330:	24844efc 	addiu	a0,a0,20220
4740c334:	24e74eb0 	addiu	a3,a3,20144
4740c338:	afa90010 	sw	t1,16(sp)
4740c33c:	0dd046c7 	jal	47411b1c <printf>
4740c340:	afa20014 	sw	v0,20(sp)
4740c344:	3c034742 	lui	v1,0x4742
4740c348:	8fbf003c 	lw	ra,60(sp)
4740c34c:	8fb00038 	lw	s0,56(sp)
4740c350:	246281a4 	addiu	v0,v1,-32348
4740c354:	03e00008 	jr	ra
4740c358:	27bd0040 	addiu	sp,sp,64

4740c35c <sys_get_app_string_res_dir>:
4740c35c:	27bdffc0 	addiu	sp,sp,-64
4740c360:	afbf003c 	sw	ra,60(sp)
4740c364:	afb00038 	sw	s0,56(sp)
4740c368:	afa00018 	sw	zero,24(sp)
4740c36c:	afa0001c 	sw	zero,28(sp)
4740c370:	afa00020 	sw	zero,32(sp)
4740c374:	afa00024 	sw	zero,36(sp)
4740c378:	afa00028 	sw	zero,40(sp)
4740c37c:	afa0002c 	sw	zero,44(sp)
4740c380:	afa00030 	sw	zero,48(sp)
4740c384:	0dd041ff 	jal	474107fc <getpid>
4740c388:	afa00034 	sw	zero,52(sp)
4740c38c:	0dd00015 	jal	47400054 <get_app_name>
4740c390:	00402021 	move	a0,v0
4740c394:	10400020 	beqz	v0,4740c418 <sys_get_app_string_res_dir+0xbc>
4740c398:	00402821 	move	a1,v0
4740c39c:	27a40018 	addiu	a0,sp,24
4740c3a0:	0dd0453e 	jal	474114f8 <strncpy>
4740c3a4:	24060020 	li	a2,32
4740c3a8:	2405002e 	li	a1,46
4740c3ac:	27a30018 	addiu	v1,sp,24
4740c3b0:	10000004 	b	4740c3c4 <sys_get_app_string_res_dir+0x68>
4740c3b4:	27a40038 	addiu	a0,sp,56
4740c3b8:	0064502a 	slt	t2,v1,a0
4740c3bc:	11400005 	beqz	t2,4740c3d4 <sys_get_app_string_res_dir+0x78>
4740c3c0:	00000000 	nop
4740c3c4:	80660000 	lb	a2,0(v1)
4740c3c8:	54c5fffb 	bnel	a2,a1,4740c3b8 <sys_get_app_string_res_dir+0x5c>
4740c3cc:	24630001 	addiu	v1,v1,1
4740c3d0:	a0600000 	sb	zero,0(v1)
4740c3d4:	0dd0303b 	jal	4740c0ec <sys_get_cur_theme_name>
4740c3d8:	00000000 	nop
4740c3dc:	3c0c4741 	lui	t4,0x4741
4740c3e0:	25907ca4 	addiu	s0,t4,31908
4740c3e4:	3c0b4741 	lui	t3,0x4741
4740c3e8:	3c054741 	lui	a1,0x4741
4740c3ec:	02002021 	move	a0,s0
4740c3f0:	27a70018 	addiu	a3,sp,24
4740c3f4:	24a54ef0 	addiu	a1,a1,20208
4740c3f8:	25664ee0 	addiu	a2,t3,20192
4740c3fc:	0dd04252 	jal	47410948 <sprintf>
4740c400:	afa20010 	sw	v0,16(sp)
4740c404:	02001021 	move	v0,s0
4740c408:	8fbf003c 	lw	ra,60(sp)
4740c40c:	8fb00038 	lw	s0,56(sp)
4740c410:	03e00008 	jr	ra
4740c414:	27bd0040 	addiu	sp,sp,64
4740c418:	0dd04202 	jal	47410808 <__errno>
4740c41c:	00000000 	nop
4740c420:	0dd041ff 	jal	474107fc <getpid>
4740c424:	00408021 	move	s0,v0
4740c428:	8e050000 	lw	a1,0(s0)
4740c42c:	3c084741 	lui	t0,0x4741
4740c430:	3c044741 	lui	a0,0x4741
4740c434:	3c074741 	lui	a3,0x4741
4740c438:	00403021 	move	a2,v0
4740c43c:	2409018f 	li	t1,399
4740c440:	250224b4 	addiu	v0,t0,9396
4740c444:	24844efc 	addiu	a0,a0,20220
4740c448:	24e74eb0 	addiu	a3,a3,20144
4740c44c:	afa90010 	sw	t1,16(sp)
4740c450:	0dd046c7 	jal	47411b1c <printf>
4740c454:	afa20014 	sw	v0,20(sp)
4740c458:	3c034741 	lui	v1,0x4741
4740c45c:	8fbf003c 	lw	ra,60(sp)
4740c460:	8fb00038 	lw	s0,56(sp)
4740c464:	24627ca4 	addiu	v0,v1,31908
4740c468:	03e00008 	jr	ra
4740c46c:	27bd0040 	addiu	sp,sp,64

4740c470 <sys_get_common_string_res_dir>:
4740c470:	27bdffe8 	addiu	sp,sp,-24
4740c474:	afbf0014 	sw	ra,20(sp)
4740c478:	0dd0303b 	jal	4740c0ec <sys_get_cur_theme_name>
4740c47c:	afb00010 	sw	s0,16(sp)
4740c480:	3c034741 	lui	v1,0x4741
4740c484:	24707aa4 	addiu	s0,v1,31396
4740c488:	3c054741 	lui	a1,0x4741
4740c48c:	3c064741 	lui	a2,0x4741
4740c490:	02002021 	move	a0,s0
4740c494:	24a54ec0 	addiu	a1,a1,20160
4740c498:	24c64ed0 	addiu	a2,a2,20176
4740c49c:	0dd04252 	jal	47410948 <sprintf>
4740c4a0:	00403821 	move	a3,v0
4740c4a4:	02001021 	move	v0,s0
4740c4a8:	8fbf0014 	lw	ra,20(sp)
4740c4ac:	8fb00010 	lw	s0,16(sp)
4740c4b0:	03e00008 	jr	ra
4740c4b4:	27bd0018 	addiu	sp,sp,24

4740c4b8 <sys_get_cur_language_codes>:
4740c4b8:	27bdffb8 	addiu	sp,sp,-72
4740c4bc:	3c024741 	lui	v0,0x4741
4740c4c0:	afb1003c 	sw	s1,60(sp)
4740c4c4:	24514f40 	addiu	s1,v0,20288
4740c4c8:	02202021 	move	a0,s1
4740c4cc:	27a50018 	addiu	a1,sp,24
4740c4d0:	24060020 	li	a2,32
4740c4d4:	afb20040 	sw	s2,64(sp)
4740c4d8:	afbf0044 	sw	ra,68(sp)
4740c4dc:	afb00038 	sw	s0,56(sp)
4740c4e0:	afa00018 	sw	zero,24(sp)
4740c4e4:	afa0001c 	sw	zero,28(sp)
4740c4e8:	afa00020 	sw	zero,32(sp)
4740c4ec:	afa00024 	sw	zero,36(sp)
4740c4f0:	afa00028 	sw	zero,40(sp)
4740c4f4:	afa0002c 	sw	zero,44(sp)
4740c4f8:	afa00030 	sw	zero,48(sp)
4740c4fc:	0dd046b8 	jal	47411ae0 <get_config>
4740c500:	afa00034 	sw	zero,52(sp)
4740c504:	3c034741 	lui	v1,0x4741
4740c508:	24727a84 	addiu	s2,v1,31364
4740c50c:	27a40018 	addiu	a0,sp,24
4740c510:	02402821 	move	a1,s2
4740c514:	0440000c 	bltz	v0,4740c548 <sys_get_cur_language_codes+0x90>
4740c518:	24060020 	li	a2,32
4740c51c:	02402021 	move	a0,s2
4740c520:	27a50018 	addiu	a1,sp,24
4740c524:	0dd04570 	jal	474115c0 <memcpy>
4740c528:	24060020 	li	a2,32
4740c52c:	02401021 	move	v0,s2
4740c530:	8fbf0044 	lw	ra,68(sp)
4740c534:	8fb20040 	lw	s2,64(sp)
4740c538:	8fb1003c 	lw	s1,60(sp)
4740c53c:	8fb00038 	lw	s0,56(sp)
4740c540:	03e00008 	jr	ra
4740c544:	27bd0048 	addiu	sp,sp,72
4740c548:	0dd04570 	jal	474115c0 <memcpy>
4740c54c:	00000000 	nop
4740c550:	02202021 	move	a0,s1
4740c554:	27a50018 	addiu	a1,sp,24
4740c558:	0dd046b0 	jal	47411ac0 <set_config>
4740c55c:	24060020 	li	a2,32
4740c560:	04400008 	bltz	v0,4740c584 <sys_get_cur_language_codes+0xcc>
4740c564:	00000000 	nop
4740c568:	02401021 	move	v0,s2
4740c56c:	8fbf0044 	lw	ra,68(sp)
4740c570:	8fb20040 	lw	s2,64(sp)
4740c574:	8fb1003c 	lw	s1,60(sp)
4740c578:	8fb00038 	lw	s0,56(sp)
4740c57c:	03e00008 	jr	ra
4740c580:	27bd0048 	addiu	sp,sp,72
4740c584:	0dd04202 	jal	47410808 <__errno>
4740c588:	00000000 	nop
4740c58c:	0dd041ff 	jal	474107fc <getpid>
4740c590:	00408021 	move	s0,v0
4740c594:	8e050000 	lw	a1,0(s0)
4740c598:	3c094741 	lui	t1,0x4741
4740c59c:	3c044741 	lui	a0,0x4741
4740c5a0:	3c074741 	lui	a3,0x4741
4740c5a4:	240a01b6 	li	t2,438
4740c5a8:	252824d0 	addiu	t0,t1,9424
4740c5ac:	24844e78 	addiu	a0,a0,20088
4740c5b0:	00403021 	move	a2,v0
4740c5b4:	24e74eb0 	addiu	a3,a3,20144
4740c5b8:	afaa0010 	sw	t2,16(sp)
4740c5bc:	0dd046c7 	jal	47411b1c <printf>
4740c5c0:	afa80014 	sw	t0,20(sp)
4740c5c4:	1000ffe9 	b	4740c56c <sys_get_cur_language_codes+0xb4>
4740c5c8:	02401021 	move	v0,s2

4740c5cc <sys_get_language_codes>:
4740c5cc:	27bdffe0 	addiu	sp,sp,-32
4740c5d0:	2c8200ff 	sltiu	v0,a0,255
4740c5d4:	afbf001c 	sw	ra,28(sp)
4740c5d8:	10400010 	beqz	v0,4740c61c <sys_get_language_codes+0x50>
4740c5dc:	afb00018 	sw	s0,24(sp)
4740c5e0:	3c054741 	lui	a1,0x4741
4740c5e4:	24a6728c 	addiu	a2,a1,29324
4740c5e8:	10000003 	b	4740c5f8 <sys_get_language_codes+0x2c>
4740c5ec:	00002821 	move	a1,zero
4740c5f0:	1060001a 	beqz	v1,4740c65c <sys_get_language_codes+0x90>
4740c5f4:	24c60008 	addiu	a2,a2,8
4740c5f8:	8cca0004 	lw	t2,4(a2)
4740c5fc:	24a50001 	addiu	a1,a1,1
4740c600:	1544fffb 	bne	t2,a0,4740c5f0 <sys_get_language_codes+0x24>
4740c604:	28a300ff 	slti	v1,a1,255
4740c608:	8cc20000 	lw	v0,0(a2)
4740c60c:	8fbf001c 	lw	ra,28(sp)
4740c610:	8fb00018 	lw	s0,24(sp)
4740c614:	03e00008 	jr	ra
4740c618:	27bd0020 	addiu	sp,sp,32
4740c61c:	0dd04202 	jal	47410808 <__errno>
4740c620:	00000000 	nop
4740c624:	0dd041ff 	jal	474107fc <getpid>
4740c628:	00408021 	move	s0,v0
4740c62c:	8e050000 	lw	a1,0(s0)
4740c630:	3c044741 	lui	a0,0x4741
4740c634:	3c074741 	lui	a3,0x4741
4740c638:	3c084741 	lui	t0,0x4741
4740c63c:	240901cb 	li	t1,459
4740c640:	250324ec 	addiu	v1,t0,9452
4740c644:	24844f4c 	addiu	a0,a0,20300
4740c648:	00403021 	move	a2,v0
4740c64c:	24e74eb0 	addiu	a3,a3,20144
4740c650:	afa90010 	sw	t1,16(sp)
4740c654:	0dd046c7 	jal	47411b1c <printf>
4740c658:	afa30014 	sw	v1,20(sp)
4740c65c:	8fbf001c 	lw	ra,28(sp)
4740c660:	8fb00018 	lw	s0,24(sp)
4740c664:	00001021 	move	v0,zero
4740c668:	03e00008 	jr	ra
4740c66c:	27bd0020 	addiu	sp,sp,32

4740c670 <sys_get_language_id>:
4740c670:	27bdffd8 	addiu	sp,sp,-40
4740c674:	afb20020 	sw	s2,32(sp)
4740c678:	afbf0024 	sw	ra,36(sp)
4740c67c:	afb1001c 	sw	s1,28(sp)
4740c680:	afb00018 	sw	s0,24(sp)
4740c684:	10800014 	beqz	a0,4740c6d8 <sys_get_language_id+0x68>
4740c688:	00809021 	move	s2,a0
4740c68c:	3c054741 	lui	a1,0x4741
4740c690:	24b1728c 	addiu	s1,a1,29324
4740c694:	10000003 	b	4740c6a4 <sys_get_language_id+0x34>
4740c698:	00008021 	move	s0,zero
4740c69c:	1060001e 	beqz	v1,4740c718 <sys_get_language_id+0xa8>
4740c6a0:	26310008 	addiu	s1,s1,8
4740c6a4:	8e240000 	lw	a0,0(s1)
4740c6a8:	02402821 	move	a1,s2
4740c6ac:	0dd044ef 	jal	474113bc <strcmp>
4740c6b0:	26100001 	addiu	s0,s0,1
4740c6b4:	1440fff9 	bnez	v0,4740c69c <sys_get_language_id+0x2c>
4740c6b8:	2a0300ff 	slti	v1,s0,255
4740c6bc:	8e220004 	lw	v0,4(s1)
4740c6c0:	8fbf0024 	lw	ra,36(sp)
4740c6c4:	8fb20020 	lw	s2,32(sp)
4740c6c8:	8fb1001c 	lw	s1,28(sp)
4740c6cc:	8fb00018 	lw	s0,24(sp)
4740c6d0:	03e00008 	jr	ra
4740c6d4:	27bd0028 	addiu	sp,sp,40
4740c6d8:	0dd04202 	jal	47410808 <__errno>
4740c6dc:	00000000 	nop
4740c6e0:	0dd041ff 	jal	474107fc <getpid>
4740c6e4:	00408021 	move	s0,v0
4740c6e8:	8e050000 	lw	a1,0(s0)
4740c6ec:	3c044741 	lui	a0,0x4741
4740c6f0:	3c074741 	lui	a3,0x4741
4740c6f4:	3c034741 	lui	v1,0x4741
4740c6f8:	00403021 	move	a2,v0
4740c6fc:	240801e0 	li	t0,480
4740c700:	24622504 	addiu	v0,v1,9476
4740c704:	24844f8c 	addiu	a0,a0,20364
4740c708:	24e74eb0 	addiu	a3,a3,20144
4740c70c:	afa80010 	sw	t0,16(sp)
4740c710:	0dd046c7 	jal	47411b1c <printf>
4740c714:	afa20014 	sw	v0,20(sp)
4740c718:	1000ffe9 	b	4740c6c0 <sys_get_language_id+0x50>
4740c71c:	2402ffff 	li	v0,-1

4740c720 <sys_get_cur_language_id>:
4740c720:	27bdffe8 	addiu	sp,sp,-24
4740c724:	afbf0010 	sw	ra,16(sp)
4740c728:	0dd0312e 	jal	4740c4b8 <sys_get_cur_language_codes>
4740c72c:	00000000 	nop
4740c730:	00402021 	move	a0,v0
4740c734:	8fbf0010 	lw	ra,16(sp)
4740c738:	09d0319c 	j	4740c670 <sys_get_language_id>
4740c73c:	27bd0018 	addiu	sp,sp,24

4740c740 <_delete_support_language_codes>:
4740c740:	27bdffe0 	addiu	sp,sp,-32
4740c744:	afb10014 	sw	s1,20(sp)
4740c748:	00808821 	move	s1,a0
4740c74c:	afbf0018 	sw	ra,24(sp)
4740c750:	10000006 	b	4740c76c <_delete_support_language_codes+0x2c>
4740c754:	afb00010 	sw	s0,16(sp)
4740c758:	02208021 	move	s0,s1
4740c75c:	0dd046cd 	jal	47411b34 <free>
4740c760:	8e310004 	lw	s1,4(s1)
4740c764:	0dd046cd 	jal	47411b34 <free>
4740c768:	02002021 	move	a0,s0
4740c76c:	5620fffa 	bnezl	s1,4740c758 <_delete_support_language_codes+0x18>
4740c770:	8e240000 	lw	a0,0(s1)
4740c774:	8fbf0018 	lw	ra,24(sp)
4740c778:	8fb10014 	lw	s1,20(sp)
4740c77c:	8fb00010 	lw	s0,16(sp)
4740c780:	03e00008 	jr	ra
4740c784:	27bd0020 	addiu	sp,sp,32

4740c788 <sys_delete_cur_support_language_list>:
4740c788:	27bdffe0 	addiu	sp,sp,-32
4740c78c:	afb10014 	sw	s1,20(sp)
4740c790:	00808821 	move	s1,a0
4740c794:	afbf0018 	sw	ra,24(sp)
4740c798:	10000006 	b	4740c7b4 <sys_delete_cur_support_language_list+0x2c>
4740c79c:	afb00010 	sw	s0,16(sp)
4740c7a0:	02208021 	move	s0,s1
4740c7a4:	0dd046cd 	jal	47411b34 <free>
4740c7a8:	8e31000c 	lw	s1,12(s1)
4740c7ac:	0dd046cd 	jal	47411b34 <free>
4740c7b0:	02002021 	move	a0,s0
4740c7b4:	5620fffa 	bnezl	s1,4740c7a0 <sys_delete_cur_support_language_list+0x18>
4740c7b8:	8e240004 	lw	a0,4(s1)
4740c7bc:	8fbf0018 	lw	ra,24(sp)
4740c7c0:	8fb10014 	lw	s1,20(sp)
4740c7c4:	8fb00010 	lw	s0,16(sp)
4740c7c8:	03e00008 	jr	ra
4740c7cc:	27bd0020 	addiu	sp,sp,32

4740c7d0 <sys_get_media_dir>:
4740c7d0:	27bdffc0 	addiu	sp,sp,-64
4740c7d4:	24020002 	li	v0,2
4740c7d8:	afb1002c 	sw	s1,44(sp)
4740c7dc:	afbf003c 	sw	ra,60(sp)
4740c7e0:	afb40038 	sw	s4,56(sp)
4740c7e4:	afb30034 	sw	s3,52(sp)
4740c7e8:	afb20030 	sw	s2,48(sp)
4740c7ec:	afb00028 	sw	s0,40(sp)
4740c7f0:	00a08821 	move	s1,a1
4740c7f4:	10820018 	beq	a0,v0,4740c858 <sys_get_media_dir+0x88>
4740c7f8:	afa00020 	sw	zero,32(sp)
4740c7fc:	2c830003 	sltiu	v1,a0,3
4740c800:	1060000e 	beqz	v1,4740c83c <sys_get_media_dir+0x6c>
4740c804:	24060003 	li	a2,3
4740c808:	24050001 	li	a1,1
4740c80c:	10850033 	beq	a0,a1,4740c8dc <sys_get_media_dir+0x10c>
4740c810:	3c074742 	lui	a3,0x4742
4740c814:	00008021 	move	s0,zero
4740c818:	02001021 	move	v0,s0
4740c81c:	8fbf003c 	lw	ra,60(sp)
4740c820:	8fb40038 	lw	s4,56(sp)
4740c824:	8fb30034 	lw	s3,52(sp)
4740c828:	8fb20030 	lw	s2,48(sp)
4740c82c:	8fb1002c 	lw	s1,44(sp)
4740c830:	8fb00028 	lw	s0,40(sp)
4740c834:	03e00008 	jr	ra
4740c838:	27bd0040 	addiu	sp,sp,64
4740c83c:	1486fff6 	bne	a0,a2,4740c818 <sys_get_media_dir+0x48>
4740c840:	00008021 	move	s0,zero
4740c844:	3c0b4742 	lui	t3,0x4742
4740c848:	3c0a4741 	lui	t2,0x4741
4740c84c:	8d748e7c 	lw	s4,-29060(t3)
4740c850:	10000005 	b	4740c868 <sys_get_media_dir+0x98>
4740c854:	25534fe0 	addiu	s3,t2,20448
4740c858:	3c094742 	lui	t1,0x4742
4740c85c:	3c084741 	lui	t0,0x4741
4740c860:	8d348e74 	lw	s4,-29068(t1)
4740c864:	25134ff0 	addiu	s3,t0,20464
4740c868:	240c0010 	li	t4,16
4740c86c:	122c0040 	beq	s1,t4,4740c970 <sys_get_media_dir+0x1a0>
4740c870:	3c0d4741 	lui	t5,0x4741
4740c874:	24030012 	li	v1,18
4740c878:	1223ffe7 	beq	s1,v1,4740c818 <sys_get_media_dir+0x48>
4740c87c:	02608021 	move	s0,s3
4740c880:	24050013 	li	a1,19
4740c884:	12250019 	beq	s1,a1,4740c8ec <sys_get_media_dir+0x11c>
4740c888:	02203021 	move	a2,s1
4740c88c:	02802021 	move	a0,s4
4740c890:	0dd0093d 	jal	474024f4 <applib_dir_cfg_find>
4740c894:	24050011 	li	a1,17
4740c898:	00408821 	move	s1,v0
4740c89c:	1040ffde 	beqz	v0,4740c818 <sys_get_media_dir+0x48>
4740c8a0:	00008021 	move	s0,zero
4740c8a4:	26300004 	addiu	s0,s1,4
4740c8a8:	02602821 	move	a1,s3
4740c8ac:	00402021 	move	a0,v0
4740c8b0:	0dd00885 	jal	47402214 <applib_dir_cfg_read>
4740c8b4:	00003021 	move	a2,zero
4740c8b8:	02001021 	move	v0,s0
4740c8bc:	8fbf003c 	lw	ra,60(sp)
4740c8c0:	8fb40038 	lw	s4,56(sp)
4740c8c4:	8fb30034 	lw	s3,52(sp)
4740c8c8:	8fb20030 	lw	s2,48(sp)
4740c8cc:	8fb1002c 	lw	s1,44(sp)
4740c8d0:	8fb00028 	lw	s0,40(sp)
4740c8d4:	03e00008 	jr	ra
4740c8d8:	27bd0040 	addiu	sp,sp,64
4740c8dc:	3c044741 	lui	a0,0x4741
4740c8e0:	8cf48e78 	lw	s4,-29064(a3)
4740c8e4:	1000ffe0 	b	4740c868 <sys_get_media_dir+0x98>
4740c8e8:	24935010 	addiu	s3,a0,20496
4740c8ec:	3c124742 	lui	s2,0x4742
4740c8f0:	8e448e80 	lw	a0,-29056(s2)
4740c8f4:	00002821 	move	a1,zero
4740c8f8:	0dd045f0 	jal	474117c0 <memset>
4740c8fc:	24060400 	li	a2,1024
4740c900:	02603021 	move	a2,s3
4740c904:	02802021 	move	a0,s4
4740c908:	24050011 	li	a1,17
4740c90c:	0dd008ff 	jal	474023fc <applib_dir_cfg_read_all>
4740c910:	00003821 	move	a3,zero
4740c914:	3c064741 	lui	a2,0x4741
4740c918:	24d3501c 	addiu	s3,a2,20508
4740c91c:	26900004 	addiu	s0,s4,4
4740c920:	24110010 	li	s1,16
4740c924:	8e448e80 	lw	a0,-29056(s2)
4740c928:	0dd044dc 	jal	47411370 <strcat>
4740c92c:	02002821 	move	a1,s0
4740c930:	8e448e80 	lw	a0,-29056(s2)
4740c934:	02602821 	move	a1,s3
4740c938:	0dd044dc 	jal	47411370 <strcat>
4740c93c:	2631ffff 	addiu	s1,s1,-1
4740c940:	0621fff8 	bgez	s1,4740c924 <sys_get_media_dir+0x154>
4740c944:	2610008c 	addiu	s0,s0,140
4740c948:	8e508e80 	lw	s0,-29056(s2)
4740c94c:	8fbf003c 	lw	ra,60(sp)
4740c950:	02001021 	move	v0,s0
4740c954:	8fb40038 	lw	s4,56(sp)
4740c958:	8fb30034 	lw	s3,52(sp)
4740c95c:	8fb20030 	lw	s2,48(sp)
4740c960:	8fb1002c 	lw	s1,44(sp)
4740c964:	8fb00028 	lw	s0,40(sp)
4740c968:	03e00008 	jr	ra
4740c96c:	27bd0040 	addiu	sp,sp,64
4740c970:	25b24ffc 	addiu	s2,t5,20476
4740c974:	02402021 	move	a0,s2
4740c978:	27a50020 	addiu	a1,sp,32
4740c97c:	0dd046b8 	jal	47411ae0 <get_config>
4740c980:	24060004 	li	a2,4
4740c984:	04400012 	bltz	v0,4740c9d0 <sys_get_media_dir+0x200>
4740c988:	00000000 	nop
4740c98c:	8fa20020 	lw	v0,32(sp)
4740c990:	24120001 	li	s2,1
4740c994:	1452ffb8 	bne	v0,s2,4740c878 <sys_get_media_dir+0xa8>
4740c998:	24030012 	li	v1,18
4740c99c:	02802021 	move	a0,s4
4740c9a0:	24050011 	li	a1,17
4740c9a4:	0dd0093d 	jal	474024f4 <applib_dir_cfg_find>
4740c9a8:	24060010 	li	a2,16
4740c9ac:	1040ffb1 	beqz	v0,4740c874 <sys_get_media_dir+0xa4>
4740c9b0:	24500004 	addiu	s0,v0,4
4740c9b4:	3c114741 	lui	s1,0x4741
4740c9b8:	26255020 	addiu	a1,s1,20512
4740c9bc:	02002021 	move	a0,s0
4740c9c0:	0dd0453e 	jal	474114f8 <strncpy>
4740c9c4:	24060080 	li	a2,128
4740c9c8:	1000ff94 	b	4740c81c <sys_get_media_dir+0x4c>
4740c9cc:	02001021 	move	v0,s0
4740c9d0:	0dd04202 	jal	47410808 <__errno>
4740c9d4:	00000000 	nop
4740c9d8:	0dd041ff 	jal	474107fc <getpid>
4740c9dc:	00408021 	move	s0,v0
4740c9e0:	8e050000 	lw	a1,0(s0)
4740c9e4:	3c1f4741 	lui	ra,0x4741
4740c9e8:	3c194741 	lui	t9,0x4741
4740c9ec:	3c104741 	lui	s0,0x4741
4740c9f0:	241802bc 	li	t8,700
4740c9f4:	260f2518 	addiu	t7,s0,9496
4740c9f8:	27e45030 	addiu	a0,ra,20528
4740c9fc:	00403021 	move	a2,v0
4740ca00:	27274eb0 	addiu	a3,t9,20144
4740ca04:	afb80010 	sw	t8,16(sp)
4740ca08:	afaf0014 	sw	t7,20(sp)
4740ca0c:	0dd046c7 	jal	47411b1c <printf>
4740ca10:	afb20018 	sw	s2,24(sp)
4740ca14:	240e0001 	li	t6,1
4740ca18:	1000ffdc 	b	4740c98c <sys_get_media_dir+0x1bc>
4740ca1c:	afae0020 	sw	t6,32(sp)

4740ca20 <sys_get_default_font_file>:
4740ca20:	27bdfc90 	addiu	sp,sp,-880
4740ca24:	afb1035c 	sw	s1,860(sp)
4740ca28:	27b10010 	addiu	s1,sp,16
4740ca2c:	afb00358 	sw	s0,856(sp)
4740ca30:	02202021 	move	a0,s1
4740ca34:	27b00210 	addiu	s0,sp,528
4740ca38:	00002821 	move	a1,zero
4740ca3c:	24060200 	li	a2,512
4740ca40:	afbf0368 	sw	ra,872(sp)
4740ca44:	afb30364 	sw	s3,868(sp)
4740ca48:	afb20360 	sw	s2,864(sp)
4740ca4c:	0dd045f0 	jal	474117c0 <memset>
4740ca50:	afa00350 	sw	zero,848(sp)
4740ca54:	02002021 	move	a0,s0
4740ca58:	00002821 	move	a1,zero
4740ca5c:	0dd045f0 	jal	474117c0 <memset>
4740ca60:	24060100 	li	a2,256
4740ca64:	3c054741 	lui	a1,0x4741
4740ca68:	24b3506c 	addiu	s3,a1,20588
4740ca6c:	02602021 	move	a0,s3
4740ca70:	27a50350 	addiu	a1,sp,848
4740ca74:	0dd046b8 	jal	47411ae0 <get_config>
4740ca78:	24060004 	li	a2,4
4740ca7c:	8fa30350 	lw	v1,848(sp)
4740ca80:	28470000 	slti	a3,v0,0
4740ca84:	3c044741 	lui	a0,0x4741
4740ca88:	0007180b 	movn	v1,zero,a3
4740ca8c:	24020001 	li	v0,1
4740ca90:	2484507c 	addiu	a0,a0,20604
4740ca94:	02002821 	move	a1,s0
4740ca98:	24060100 	li	a2,256
4740ca9c:	1062001c 	beq	v1,v0,4740cb10 <sys_get_default_font_file+0xf0>
4740caa0:	afa30350 	sw	v1,848(sp)
4740caa4:	3c0a4741 	lui	t2,0x4741
4740caa8:	02002821 	move	a1,s0
4740caac:	25445088 	addiu	a0,t2,20616
4740cab0:	0dd046b8 	jal	47411ae0 <get_config>
4740cab4:	24060100 	li	a2,256
4740cab8:	3c094741 	lui	t1,0x4741
4740cabc:	25255098 	addiu	a1,t1,20632
4740cac0:	04400039 	bltz	v0,4740cba8 <sys_get_default_font_file+0x188>
4740cac4:	02002021 	move	a0,s0
4740cac8:	3c0c4741 	lui	t4,0x4741
4740cacc:	25854ecc 	addiu	a1,t4,20172
4740cad0:	02003021 	move	a2,s0
4740cad4:	0dd04252 	jal	47410948 <sprintf>
4740cad8:	27a40010 	addiu	a0,sp,16
4740cadc:	3c0b4741 	lui	t3,0x4741
4740cae0:	2570708c 	addiu	s0,t3,28812
4740cae4:	02002021 	move	a0,s0
4740cae8:	0dd044fa 	jal	474113e8 <strcpy>
4740caec:	27a50010 	addiu	a1,sp,16
4740caf0:	02001021 	move	v0,s0
4740caf4:	8fbf0368 	lw	ra,872(sp)
4740caf8:	8fb30364 	lw	s3,868(sp)
4740cafc:	8fb20360 	lw	s2,864(sp)
4740cb00:	8fb1035c 	lw	s1,860(sp)
4740cb04:	8fb00358 	lw	s0,856(sp)
4740cb08:	03e00008 	jr	ra
4740cb0c:	27bd0370 	addiu	sp,sp,880
4740cb10:	0dd046b8 	jal	47411ae0 <get_config>
4740cb14:	00000000 	nop
4740cb18:	24040001 	li	a0,1
4740cb1c:	0440ffe1 	bltz	v0,4740caa4 <sys_get_default_font_file+0x84>
4740cb20:	2405000f 	li	a1,15
4740cb24:	0dd031f4 	jal	4740c7d0 <sys_get_media_dir>
4740cb28:	00000000 	nop
4740cb2c:	3c084741 	lui	t0,0x4741
4740cb30:	00403021 	move	a2,v0
4740cb34:	250550a0 	addiu	a1,t0,20640
4740cb38:	02003821 	move	a3,s0
4740cb3c:	0dd04252 	jal	47410948 <sprintf>
4740cb40:	02202021 	move	a0,s1
4740cb44:	02202021 	move	a0,s1
4740cb48:	0dd0422f 	jal	474108bc <stat>
4740cb4c:	27a50310 	addiu	a1,sp,784
4740cb50:	3c064741 	lui	a2,0x4741
4740cb54:	24d2708c 	addiu	s2,a2,28812
4740cb58:	02202821 	move	a1,s1
4740cb5c:	02402021 	move	a0,s2
4740cb60:	1440000b 	bnez	v0,4740cb90 <sys_get_default_font_file+0x170>
4740cb64:	24060004 	li	a2,4
4740cb68:	0dd044fa 	jal	474113e8 <strcpy>
4740cb6c:	00000000 	nop
4740cb70:	02401021 	move	v0,s2
4740cb74:	8fbf0368 	lw	ra,872(sp)
4740cb78:	8fb30364 	lw	s3,868(sp)
4740cb7c:	8fb20360 	lw	s2,864(sp)
4740cb80:	8fb1035c 	lw	s1,860(sp)
4740cb84:	8fb00358 	lw	s0,856(sp)
4740cb88:	03e00008 	jr	ra
4740cb8c:	27bd0370 	addiu	sp,sp,880
4740cb90:	02602021 	move	a0,s3
4740cb94:	27a50350 	addiu	a1,sp,848
4740cb98:	0dd046b0 	jal	47411ac0 <set_config>
4740cb9c:	afa00350 	sw	zero,848(sp)
4740cba0:	1000ffc1 	b	4740caa8 <sys_get_default_font_file+0x88>
4740cba4:	3c0a4741 	lui	t2,0x4741
4740cba8:	0dd044fa 	jal	474113e8 <strcpy>
4740cbac:	00000000 	nop
4740cbb0:	1000ffc6 	b	4740cacc <sys_get_default_font_file+0xac>
4740cbb4:	3c0c4741 	lui	t4,0x4741

4740cbb8 <_check_dir>:
4740cbb8:	27bdff90 	addiu	sp,sp,-112
4740cbbc:	afb20068 	sw	s2,104(sp)
4740cbc0:	afb00060 	sw	s0,96(sp)
4740cbc4:	afbf006c 	sw	ra,108(sp)
4740cbc8:	afb10064 	sw	s1,100(sp)
4740cbcc:	00809021 	move	s2,a0
4740cbd0:	00a08021 	move	s0,a1
4740cbd4:	82020000 	lb	v0,0(s0)
4740cbd8:	10400008 	beqz	v0,4740cbfc <_check_dir+0x44>
4740cbdc:	00008821 	move	s1,zero
4740cbe0:	2403002f 	li	v1,47
4740cbe4:	5043000e 	beql	v0,v1,4740cc20 <_check_dir+0x68>
4740cbe8:	2403002f 	li	v1,47
4740cbec:	26100001 	addiu	s0,s0,1
4740cbf0:	82020000 	lb	v0,0(s0)
4740cbf4:	1440fffb 	bnez	v0,4740cbe4 <_check_dir+0x2c>
4740cbf8:	00000000 	nop
4740cbfc:	02402021 	move	a0,s2
4740cc00:	0dd04229 	jal	474108a4 <mkdir>
4740cc04:	240501ff 	li	a1,511
4740cc08:	04400010 	bltz	v0,4740cc4c <_check_dir+0x94>
4740cc0c:	00000000 	nop
4740cc10:	12200034 	beqz	s1,4740cce4 <_check_dir+0x12c>
4740cc14:	8fbf006c 	lw	ra,108(sp)
4740cc18:	1000ffee 	b	4740cbd4 <_check_dir+0x1c>
4740cc1c:	a2110000 	sb	s1,0(s0)
4740cc20:	26100001 	addiu	s0,s0,1
4740cc24:	82020000 	lb	v0,0(s0)
4740cc28:	5043fffe 	beql	v0,v1,4740cc24 <_check_dir+0x6c>
4740cc2c:	26100001 	addiu	s0,s0,1
4740cc30:	a2000000 	sb	zero,0(s0)
4740cc34:	02402021 	move	a0,s2
4740cc38:	240501ff 	li	a1,511
4740cc3c:	0dd04229 	jal	474108a4 <mkdir>
4740cc40:	00408821 	move	s1,v0
4740cc44:	0441fff2 	bgez	v0,4740cc10 <_check_dir+0x58>
4740cc48:	00000000 	nop
4740cc4c:	0dd04202 	jal	47410808 <__errno>
4740cc50:	00000000 	nop
4740cc54:	8c430000 	lw	v1,0(v0)
4740cc58:	24020011 	li	v0,17
4740cc5c:	14620009 	bne	v1,v0,4740cc84 <_check_dir+0xcc>
4740cc60:	02402021 	move	a0,s2
4740cc64:	0dd0422f 	jal	474108bc <stat>
4740cc68:	27a50020 	addiu	a1,sp,32
4740cc6c:	04400005 	bltz	v0,4740cc84 <_check_dir+0xcc>
4740cc70:	8fa60028 	lw	a2,40(sp)
4740cc74:	24044000 	li	a0,16384
4740cc78:	30c5f000 	andi	a1,a2,0xf000
4740cc7c:	10a4ffe4 	beq	a1,a0,4740cc10 <_check_dir+0x58>
4740cc80:	00000000 	nop
4740cc84:	0dd04202 	jal	47410808 <__errno>
4740cc88:	00000000 	nop
4740cc8c:	0dd041ff 	jal	474107fc <getpid>
4740cc90:	00408021 	move	s0,v0
4740cc94:	8e050000 	lw	a1,0(s0)
4740cc98:	3c0b4741 	lui	t3,0x4741
4740cc9c:	3c094741 	lui	t1,0x4741
4740cca0:	3c074741 	lui	a3,0x4741
4740cca4:	240a0376 	li	t2,886
4740cca8:	2528252c 	addiu	t0,t1,9516
4740ccac:	256450a8 	addiu	a0,t3,20648
4740ccb0:	00403021 	move	a2,v0
4740ccb4:	24e74eb0 	addiu	a3,a3,20144
4740ccb8:	afb20018 	sw	s2,24(sp)
4740ccbc:	afaa0010 	sw	t2,16(sp)
4740ccc0:	0dd046c7 	jal	47411b1c <printf>
4740ccc4:	afa80014 	sw	t0,20(sp)
4740ccc8:	8fbf006c 	lw	ra,108(sp)
4740cccc:	8fb20068 	lw	s2,104(sp)
4740ccd0:	8fb10064 	lw	s1,100(sp)
4740ccd4:	8fb00060 	lw	s0,96(sp)
4740ccd8:	00001021 	move	v0,zero
4740ccdc:	03e00008 	jr	ra
4740cce0:	27bd0070 	addiu	sp,sp,112
4740cce4:	8fb20068 	lw	s2,104(sp)
4740cce8:	8fb10064 	lw	s1,100(sp)
4740ccec:	8fb00060 	lw	s0,96(sp)
4740ccf0:	24020001 	li	v0,1
4740ccf4:	03e00008 	jr	ra
4740ccf8:	27bd0070 	addiu	sp,sp,112

4740ccfc <sys_check_media_dir>:
4740ccfc:	27bdfdd0 	addiu	sp,sp,-560
4740cd00:	afb3021c 	sw	s3,540(sp)
4740cd04:	27b30010 	addiu	s3,sp,16
4740cd08:	afb50224 	sw	s5,548(sp)
4740cd0c:	afb20218 	sw	s2,536(sp)
4740cd10:	00a0a821 	move	s5,a1
4740cd14:	00809021 	move	s2,a0
4740cd18:	00002821 	move	a1,zero
4740cd1c:	02602021 	move	a0,s3
4740cd20:	24060200 	li	a2,512
4740cd24:	afb40220 	sw	s4,544(sp)
4740cd28:	afbf0228 	sw	ra,552(sp)
4740cd2c:	afb10214 	sw	s1,532(sp)
4740cd30:	0dd045f0 	jal	474117c0 <memset>
4740cd34:	afb00210 	sw	s0,528(sp)
4740cd38:	92430000 	lbu	v1,0(s2)
4740cd3c:	7c031420 	seb	v0,v1
4740cd40:	10400022 	beqz	v0,4740cdcc <sys_check_media_dir+0xd0>
4740cd44:	24140001 	li	s4,1
4740cd48:	10400009 	beqz	v0,4740cd70 <sys_check_media_dir+0x74>
4740cd4c:	02408821 	move	s1,s2
4740cd50:	7c031420 	seb	v0,v1
4740cd54:	2403003b 	li	v1,59
4740cd58:	50430006 	beql	v0,v1,4740cd74 <sys_check_media_dir+0x78>
4740cd5c:	02328023 	subu	s0,s1,s2
4740cd60:	26310001 	addiu	s1,s1,1
4740cd64:	82220000 	lb	v0,0(s1)
4740cd68:	1440fffb 	bnez	v0,4740cd58 <sys_check_media_dir+0x5c>
4740cd6c:	00000000 	nop
4740cd70:	02328023 	subu	s0,s1,s2
4740cd74:	02402821 	move	a1,s2
4740cd78:	02003021 	move	a2,s0
4740cd7c:	27a40010 	addiu	a0,sp,16
4740cd80:	0dd04570 	jal	474115c0 <memcpy>
4740cd84:	02708021 	addu	s0,s3,s0
4740cd88:	a2000000 	sb	zero,0(s0)
4740cd8c:	82230000 	lb	v1,0(s1)
4740cd90:	0003102b 	sltu	v0,zero,v1
4740cd94:	12a00017 	beqz	s5,4740cdf4 <sys_check_media_dir+0xf8>
4740cd98:	02229021 	addu	s2,s1,v0
4740cd9c:	0dd0451e 	jal	47411478 <strlen>
4740cda0:	02a02021 	move	a0,s5
4740cda4:	02622021 	addu	a0,s3,v0
4740cda8:	24850001 	addiu	a1,a0,1
4740cdac:	0dd032ee 	jal	4740cbb8 <_check_dir>
4740cdb0:	02602021 	move	a0,s3
4740cdb4:	50400001 	beqzl	v0,4740cdbc <sys_check_media_dir+0xc0>
4740cdb8:	0000a021 	move	s4,zero
4740cdbc:	92430000 	lbu	v1,0(s2)
4740cdc0:	7c031420 	seb	v0,v1
4740cdc4:	1440ffe0 	bnez	v0,4740cd48 <sys_check_media_dir+0x4c>
4740cdc8:	00000000 	nop
4740cdcc:	02801021 	move	v0,s4
4740cdd0:	8fbf0228 	lw	ra,552(sp)
4740cdd4:	8fb50224 	lw	s5,548(sp)
4740cdd8:	8fb40220 	lw	s4,544(sp)
4740cddc:	8fb3021c 	lw	s3,540(sp)
4740cde0:	8fb20218 	lw	s2,536(sp)
4740cde4:	8fb10214 	lw	s1,532(sp)
4740cde8:	8fb00210 	lw	s0,528(sp)
4740cdec:	03e00008 	jr	ra
4740cdf0:	27bd0230 	addiu	sp,sp,560
4740cdf4:	27a40010 	addiu	a0,sp,16
4740cdf8:	0dd032ee 	jal	4740cbb8 <_check_dir>
4740cdfc:	00802821 	move	a1,a0
4740ce00:	92430000 	lbu	v1,0(s2)
4740ce04:	1000ffee 	b	4740cdc0 <sys_check_media_dir+0xc4>
4740ce08:	0002a00a 	movz	s4,zero,v0

4740ce0c <sys_get_main_disk_dir>:
4740ce0c:	27bdffd8 	addiu	sp,sp,-40
4740ce10:	afbf0020 	sw	ra,32(sp)
4740ce14:	afb1001c 	sw	s1,28(sp)
4740ce18:	afb00018 	sw	s0,24(sp)
4740ce1c:	0dd02e82 	jal	4740ba08 <sys_get_main_disk>
4740ce20:	00808021 	move	s0,a0
4740ce24:	00402021 	move	a0,v0
4740ce28:	02002821 	move	a1,s0
4740ce2c:	0dd031f4 	jal	4740c7d0 <sys_get_media_dir>
4740ce30:	00408821 	move	s1,v0
4740ce34:	00408021 	move	s0,v0
4740ce38:	24030002 	li	v1,2
4740ce3c:	3c024741 	lui	v0,0x4741
4740ce40:	2e240003 	sltiu	a0,s1,3
4740ce44:	12230008 	beq	s1,v1,4740ce68 <sys_get_main_disk_dir+0x5c>
4740ce48:	24424ff0 	addiu	v0,v0,20464
4740ce4c:	14800016 	bnez	a0,4740cea8 <sys_get_main_disk_dir+0x9c>
4740ce50:	3c044741 	lui	a0,0x4741
4740ce54:	3c054741 	lui	a1,0x4741
4740ce58:	24a24fe0 	addiu	v0,a1,20448
4740ce5c:	24030003 	li	v1,3
4740ce60:	56230001 	bnel	s1,v1,4740ce68 <sys_get_main_disk_dir+0x5c>
4740ce64:	00001021 	move	v0,zero
4740ce68:	0002402b 	sltu	t0,zero,v0
4740ce6c:	0010382b 	sltu	a3,zero,s0
4740ce70:	00e83024 	and	a2,a3,t0
4740ce74:	00402821 	move	a1,v0
4740ce78:	10c0000e 	beqz	a2,4740ceb4 <sys_get_main_disk_dir+0xa8>
4740ce7c:	02002021 	move	a0,s0
4740ce80:	0dd0333f 	jal	4740ccfc <sys_check_media_dir>
4740ce84:	00000000 	nop
4740ce88:	38490001 	xori	t1,v0,0x1
4740ce8c:	0009800b 	movn	s0,zero,t1
4740ce90:	02001021 	move	v0,s0
4740ce94:	8fbf0020 	lw	ra,32(sp)
4740ce98:	8fb1001c 	lw	s1,28(sp)
4740ce9c:	8fb00018 	lw	s0,24(sp)
4740cea0:	03e00008 	jr	ra
4740cea4:	27bd0028 	addiu	sp,sp,40
4740cea8:	24825010 	addiu	v0,a0,20496
4740ceac:	1000ffec 	b	4740ce60 <sys_get_main_disk_dir+0x54>
4740ceb0:	24030001 	li	v1,1
4740ceb4:	0dd04202 	jal	47410808 <__errno>
4740ceb8:	00000000 	nop
4740cebc:	0dd041ff 	jal	474107fc <getpid>
4740cec0:	00408821 	move	s1,v0
4740cec4:	8e250000 	lw	a1,0(s1)
4740cec8:	3c0e4741 	lui	t6,0x4741
4740cecc:	3c0d4741 	lui	t5,0x4741
4740ced0:	3c0b4741 	lui	t3,0x4741
4740ced4:	240c031a 	li	t4,794
4740ced8:	256a2538 	addiu	t2,t3,9528
4740cedc:	25c450ec 	addiu	a0,t6,20716
4740cee0:	00403021 	move	a2,v0
4740cee4:	25a74eb0 	addiu	a3,t5,20144
4740cee8:	afac0010 	sw	t4,16(sp)
4740ceec:	0dd046c7 	jal	47411b1c <printf>
4740cef0:	afaa0014 	sw	t2,20(sp)
4740cef4:	8fbf0020 	lw	ra,32(sp)
4740cef8:	8fb1001c 	lw	s1,28(sp)
4740cefc:	8fb00018 	lw	s0,24(sp)
4740cf00:	00001021 	move	v0,zero
4740cf04:	03e00008 	jr	ra
4740cf08:	27bd0028 	addiu	sp,sp,40

4740cf0c <sys_get_cur_support_language_list>:
4740cf0c:	27bdfab8 	addiu	sp,sp,-1352
4740cf10:	afb50534 	sw	s5,1332(sp)
4740cf14:	27b50098 	addiu	s5,sp,152
4740cf18:	afb00520 	sw	s0,1312(sp)
4740cf1c:	02a02021 	move	a0,s5
4740cf20:	00002821 	move	a1,zero
4740cf24:	24060080 	li	a2,128
4740cf28:	27b00118 	addiu	s0,sp,280
4740cf2c:	afbf0544 	sw	ra,1348(sp)
4740cf30:	afb7053c 	sw	s7,1340(sp)
4740cf34:	afb60538 	sw	s6,1336(sp)
4740cf38:	afbe0540 	sw	s8,1344(sp)
4740cf3c:	afb40530 	sw	s4,1328(sp)
4740cf40:	afb3052c 	sw	s3,1324(sp)
4740cf44:	afb20528 	sw	s2,1320(sp)
4740cf48:	0dd045f0 	jal	474117c0 <memset>
4740cf4c:	afb10524 	sw	s1,1316(sp)
4740cf50:	02002021 	move	a0,s0
4740cf54:	00002821 	move	a1,zero
4740cf58:	0dd045f0 	jal	474117c0 <memset>
4740cf5c:	24060400 	li	a2,1024
4740cf60:	3c044741 	lui	a0,0x4741
4740cf64:	24845124 	addiu	a0,a0,20772
4740cf68:	02002821 	move	a1,s0
4740cf6c:	24060400 	li	a2,1024
4740cf70:	afa00518 	sw	zero,1304(sp)
4740cf74:	afa0051c 	sw	zero,1308(sp)
4740cf78:	0000b021 	move	s6,zero
4740cf7c:	0dd046b8 	jal	47411ae0 <get_config>
4740cf80:	0000b821 	move	s7,zero
4740cf84:	044000c9 	bltz	v0,4740d2ac <sys_get_cur_support_language_list+0x3a0>
4740cf88:	83a20118 	lb	v0,280(sp)
4740cf8c:	1040002f 	beqz	v0,4740d04c <sys_get_cur_support_language_list+0x140>
4740cf90:	0200a021 	move	s4,s0
4740cf94:	1040007b 	beqz	v0,4740d184 <sys_get_cur_support_language_list+0x278>
4740cf98:	02808021 	move	s0,s4
4740cf9c:	384b0020 	xori	t3,v0,0x20
4740cfa0:	244cfff7 	addiu	t4,v0,-9
4740cfa4:	2d890005 	sltiu	t1,t4,5
4740cfa8:	2d6a0001 	sltiu	t2,t3,1
4740cfac:	012a2825 	or	a1,t1,t2
4740cfb0:	50a0000b 	beqzl	a1,4740cfe0 <sys_get_cur_support_language_list+0xd4>
4740cfb4:	82840000 	lb	a0,0(s4)
4740cfb8:	26100001 	addiu	s0,s0,1
4740cfbc:	82040000 	lb	a0,0(s0)
4740cfc0:	2491fff7 	addiu	s1,a0,-9
4740cfc4:	388f0020 	xori	t7,a0,0x20
4740cfc8:	2e2d0005 	sltiu	t5,s1,5
4740cfcc:	2dee0001 	sltiu	t6,t7,1
4740cfd0:	1080000c 	beqz	a0,4740d004 <sys_get_cur_support_language_list+0xf8>
4740cfd4:	01ae1825 	or	v1,t5,t6
4740cfd8:	5460fff8 	bnezl	v1,4740cfbc <sys_get_cur_support_language_list+0xb0>
4740cfdc:	26100001 	addiu	s0,s0,1
4740cfe0:	10800008 	beqz	a0,4740d004 <sys_get_cur_support_language_list+0xf8>
4740cfe4:	00801021 	move	v0,a0
4740cfe8:	2403003b 	li	v1,59
4740cfec:	10430005 	beq	v0,v1,4740d004 <sys_get_cur_support_language_list+0xf8>
4740cff0:	00000000 	nop
4740cff4:	26100001 	addiu	s0,s0,1
4740cff8:	82020000 	lb	v0,0(s0)
4740cffc:	1440fffb 	bnez	v0,4740cfec <sys_get_cur_support_language_list+0xe0>
4740d000:	00000000 	nop
4740d004:	0dd046ca 	jal	47411b28 <malloc>
4740d008:	24040008 	li	a0,8
4740d00c:	1040009c 	beqz	v0,4740d280 <sys_get_cur_support_language_list+0x374>
4740d010:	00409021 	move	s2,v0
4740d014:	02149823 	subu	s3,s0,s4
4740d018:	26710001 	addiu	s1,s3,1
4740d01c:	0dd046ca 	jal	47411b28 <malloc>
4740d020:	02202021 	move	a0,s1
4740d024:	14400059 	bnez	v0,4740d18c <sys_get_cur_support_language_list+0x280>
4740d028:	ae420000 	sw	v0,0(s2)
4740d02c:	3c134741 	lui	s3,0x4741
4740d030:	0dd046c7 	jal	47411b1c <printf>
4740d034:	26645134 	addiu	a0,s3,20788
4740d038:	0dd046cd 	jal	47411b34 <free>
4740d03c:	02402021 	move	a0,s2
4740d040:	82820000 	lb	v0,0(s4)
4740d044:	1440ffd3 	bnez	v0,4740cf94 <sys_get_cur_support_language_list+0x88>
4740d048:	00000000 	nop
4740d04c:	12c000a7 	beqz	s6,4740d2ec <sys_get_cur_support_language_list+0x3e0>
4740d050:	02c0f021 	move	s8,s6
4740d054:	3c0e4741 	lui	t6,0x4741
4740d058:	25c55144 	addiu	a1,t6,20804
4740d05c:	27a40018 	addiu	a0,sp,24
4740d060:	0dd044fa 	jal	474113e8 <strcpy>
4740d064:	3c104741 	lui	s0,0x4741
4740d068:	26055160 	addiu	a1,s0,20832
4740d06c:	0dd044dc 	jal	47411370 <strcat>
4740d070:	27a40018 	addiu	a0,sp,24
4740d074:	0dd01394 	jal	47404e50 <desktop_parser_create>
4740d078:	27a40018 	addiu	a0,sp,24
4740d07c:	0040b821 	move	s7,v0
4740d080:	104000df 	beqz	v0,4740d400 <sys_get_cur_support_language_list+0x4f4>
4740d084:	02c09821 	move	s3,s6
4740d088:	8ef20004 	lw	s2,4(s7)
4740d08c:	12400015 	beqz	s2,4740d0e4 <sys_get_cur_support_language_list+0x1d8>
4740d090:	3c084741 	lui	t0,0x4741
4740d094:	25045254 	addiu	a0,t0,21076
4740d098:	10000004 	b	4740d0ac <sys_get_cur_support_language_list+0x1a0>
4740d09c:	8c900000 	lw	s0,0(a0)
4740d0a0:	8e520008 	lw	s2,8(s2)
4740d0a4:	12400010 	beqz	s2,4740d0e8 <sys_get_cur_support_language_list+0x1dc>
4740d0a8:	3c0a4741 	lui	t2,0x4741
4740d0ac:	8e660000 	lw	a2,0(s3)
4740d0b0:	02a02021 	move	a0,s5
4740d0b4:	0dd04252 	jal	47410948 <sprintf>
4740d0b8:	02002821 	move	a1,s0
4740d0bc:	8e440000 	lw	a0,0(s2)
4740d0c0:	5080fff8 	beqzl	a0,4740d0a4 <sys_get_cur_support_language_list+0x198>
4740d0c4:	8e520008 	lw	s2,8(s2)
4740d0c8:	8e470004 	lw	a3,4(s2)
4740d0cc:	10e0fff4 	beqz	a3,4740d0a0 <sys_get_cur_support_language_list+0x194>
4740d0d0:	02a02821 	move	a1,s5
4740d0d4:	0dd044ef 	jal	474113bc <strcmp>
4740d0d8:	00000000 	nop
4740d0dc:	5440fff1 	bnezl	v0,4740d0a4 <sys_get_cur_support_language_list+0x198>
4740d0e0:	8e520008 	lw	s2,8(s2)
4740d0e4:	3c0a4741 	lui	t2,0x4741
4740d0e8:	25495258 	addiu	t1,t2,21080
4740d0ec:	8d360000 	lw	s6,0(t1)
4740d0f0:	00008821 	move	s1,zero
4740d0f4:	10000004 	b	4740d108 <sys_get_cur_support_language_list+0x1fc>
4740d0f8:	02c08021 	move	s0,s6
4740d0fc:	2a2300ff 	slti	v1,s1,255
4740d100:	10600009 	beqz	v1,4740d128 <sys_get_cur_support_language_list+0x21c>
4740d104:	0012582b 	sltu	t3,zero,s2
4740d108:	8e050000 	lw	a1,0(s0)
4740d10c:	8e640000 	lw	a0,0(s3)
4740d110:	0dd044ef 	jal	474113bc <strcmp>
4740d114:	26100008 	addiu	s0,s0,8
4740d118:	5440fff8 	bnezl	v0,4740d0fc <sys_get_cur_support_language_list+0x1f0>
4740d11c:	26310001 	addiu	s1,s1,1
4740d120:	2a2300ff 	slti	v1,s1,255
4740d124:	0012582b 	sltu	t3,zero,s2
4740d128:	01633024 	and	a2,t3,v1
4740d12c:	14c0008b 	bnez	a2,4740d35c <sys_get_cur_support_language_list+0x450>
4740d130:	00000000 	nop
4740d134:	8e730004 	lw	s3,4(s3)
4740d138:	5660ffd4 	bnezl	s3,4740d08c <sys_get_cur_support_language_list+0x180>
4740d13c:	8ef20004 	lw	s2,4(s7)
4740d140:	0dd0147f 	jal	474051fc <desktop_parser_delete>
4740d144:	02e02021 	move	a0,s7
4740d148:	0dd031d0 	jal	4740c740 <_delete_support_language_codes>
4740d14c:	03c02021 	move	a0,s8
4740d150:	8fa20518 	lw	v0,1304(sp)
4740d154:	8fbf0544 	lw	ra,1348(sp)
4740d158:	8fbe0540 	lw	s8,1344(sp)
4740d15c:	8fb7053c 	lw	s7,1340(sp)
4740d160:	8fb60538 	lw	s6,1336(sp)
4740d164:	8fb50534 	lw	s5,1332(sp)
4740d168:	8fb40530 	lw	s4,1328(sp)
4740d16c:	8fb3052c 	lw	s3,1324(sp)
4740d170:	8fb20528 	lw	s2,1320(sp)
4740d174:	8fb10524 	lw	s1,1316(sp)
4740d178:	8fb00520 	lw	s0,1312(sp)
4740d17c:	03e00008 	jr	ra
4740d180:	27bd0548 	addiu	sp,sp,1352
4740d184:	1000ff96 	b	4740cfe0 <sys_get_cur_support_language_list+0xd4>
4740d188:	82840000 	lb	a0,0(s4)
4740d18c:	02203021 	move	a2,s1
4740d190:	00402021 	move	a0,v0
4740d194:	0dd045f0 	jal	474117c0 <memset>
4740d198:	00002821 	move	a1,zero
4740d19c:	8e440000 	lw	a0,0(s2)
4740d1a0:	02802821 	move	a1,s4
4740d1a4:	0dd04570 	jal	474115c0 <memcpy>
4740d1a8:	02603021 	move	a2,s3
4740d1ac:	8e510000 	lw	s1,0(s2)
4740d1b0:	0dd0451e 	jal	47411478 <strlen>
4740d1b4:	02202021 	move	a0,s1
4740d1b8:	0051a021 	addu	s4,v0,s1
4740d1bc:	2684ffff 	addiu	a0,s4,-1
4740d1c0:	10000009 	b	4740d1e8 <sys_get_cur_support_language_list+0x2dc>
4740d1c4:	2625ffff 	addiu	a1,s1,-1
4740d1c8:	387f0020 	xori	ra,v1,0x20
4740d1cc:	2462fff7 	addiu	v0,v1,-9
4740d1d0:	2c590005 	sltiu	t9,v0,5
4740d1d4:	2ffe0001 	sltiu	s8,ra,1
4740d1d8:	033ec025 	or	t8,t9,s8
4740d1dc:	53000004 	beqzl	t8,4740d1f0 <sys_get_cur_support_language_list+0x2e4>
4740d1e0:	a0800001 	sb	zero,1(a0)
4740d1e4:	2484ffff 	addiu	a0,a0,-1
4740d1e8:	54a4fff7 	bnel	a1,a0,4740d1c8 <sys_get_cur_support_language_list+0x2bc>
4740d1ec:	80830000 	lb	v1,0(a0)
4740d1f0:	82260000 	lb	a2,0(s1)
4740d1f4:	10c0000d 	beqz	a2,4740d22c <sys_get_cur_support_language_list+0x320>
4740d1f8:	02202821 	move	a1,s1
4740d1fc:	00c01021 	move	v0,a2
4740d200:	38490020 	xori	t1,v0,0x20
4740d204:	244afff7 	addiu	t2,v0,-9
4740d208:	2d480005 	sltiu	t0,t2,5
4740d20c:	2d270001 	sltiu	a3,t1,1
4740d210:	01072025 	or	a0,t0,a3
4740d214:	10800005 	beqz	a0,4740d22c <sys_get_cur_support_language_list+0x320>
4740d218:	00000000 	nop
4740d21c:	24a50001 	addiu	a1,a1,1
4740d220:	80a20000 	lb	v0,0(a1)
4740d224:	1440fff7 	bnez	v0,4740d204 <sys_get_cur_support_language_list+0x2f8>
4740d228:	38490020 	xori	t1,v0,0x20
4740d22c:	10b1000b 	beq	a1,s1,4740d25c <sys_get_cur_support_language_list+0x350>
4740d230:	00000000 	nop
4740d234:	10c00007 	beqz	a2,4740d254 <sys_get_cur_support_language_list+0x348>
4740d238:	02202021 	move	a0,s1
4740d23c:	90ab0000 	lbu	t3,0(a1)
4740d240:	a08b0000 	sb	t3,0(a0)
4740d244:	24840001 	addiu	a0,a0,1
4740d248:	80860000 	lb	a2,0(a0)
4740d24c:	14c0fffb 	bnez	a2,4740d23c <sys_get_cur_support_language_list+0x330>
4740d250:	24a50001 	addiu	a1,a1,1
4740d254:	90ac0000 	lbu	t4,0(a1)
4740d258:	a08c0000 	sb	t4,0(a0)
4740d25c:	12c0000d 	beqz	s6,4740d294 <sys_get_cur_support_language_list+0x388>
4740d260:	ae400004 	sw	zero,4(s2)
4740d264:	aef20004 	sw	s2,4(s7)
4740d268:	820d0000 	lb	t5,0(s0)
4740d26c:	0240b821 	move	s7,s2
4740d270:	000d282b 	sltu	a1,zero,t5
4740d274:	0205a021 	addu	s4,s0,a1
4740d278:	1000ff72 	b	4740d044 <sys_get_cur_support_language_list+0x138>
4740d27c:	82820000 	lb	v0,0(s4)
4740d280:	3c124741 	lui	s2,0x4741
4740d284:	0dd046c7 	jal	47411b1c <printf>
4740d288:	26445134 	addiu	a0,s2,20788
4740d28c:	1000ff6d 	b	4740d044 <sys_get_cur_support_language_list+0x138>
4740d290:	82820000 	lb	v0,0(s4)
4740d294:	820d0000 	lb	t5,0(s0)
4740d298:	0240b021 	move	s6,s2
4740d29c:	000d282b 	sltu	a1,zero,t5
4740d2a0:	0240b821 	move	s7,s2
4740d2a4:	1000fff4 	b	4740d278 <sys_get_cur_support_language_list+0x36c>
4740d2a8:	0205a021 	addu	s4,s0,a1
4740d2ac:	0dd04202 	jal	47410808 <__errno>
4740d2b0:	00000000 	nop
4740d2b4:	0dd041ff 	jal	474107fc <getpid>
4740d2b8:	00408021 	move	s0,v0
4740d2bc:	8e050000 	lw	a1,0(s0)
4740d2c0:	3c064741 	lui	a2,0x4741
4740d2c4:	3c074741 	lui	a3,0x4741
4740d2c8:	3c034741 	lui	v1,0x4741
4740d2cc:	24c4517c 	addiu	a0,a2,20860
4740d2d0:	24080397 	li	t0,919
4740d2d4:	00403021 	move	a2,v0
4740d2d8:	24e74eb0 	addiu	a3,a3,20144
4740d2dc:	24622574 	addiu	v0,v1,9588
4740d2e0:	afa80010 	sw	t0,16(sp)
4740d2e4:	0dd046c7 	jal	47411b1c <printf>
4740d2e8:	afa20014 	sw	v0,20(sp)
4740d2ec:	0dd04202 	jal	47410808 <__errno>
4740d2f0:	3c164741 	lui	s6,0x4741
4740d2f4:	0dd041ff 	jal	474107fc <getpid>
4740d2f8:	0040b821 	move	s7,v0
4740d2fc:	3c154741 	lui	s5,0x4741
4740d300:	8ee50000 	lw	a1,0(s7)
4740d304:	26c451c8 	addiu	a0,s6,20936
4740d308:	00403021 	move	a2,v0
4740d30c:	26a74eb0 	addiu	a3,s5,20144
4740d310:	24030202 	li	v1,514
4740d314:	3c144741 	lui	s4,0x4741
4740d318:	26932550 	addiu	s3,s4,9552
4740d31c:	afb30014 	sw	s3,20(sp)
4740d320:	0dd046c7 	jal	47411b1c <printf>
4740d324:	afa30010 	sw	v1,16(sp)
4740d328:	8fbf0544 	lw	ra,1348(sp)
4740d32c:	8fbe0540 	lw	s8,1344(sp)
4740d330:	8fb7053c 	lw	s7,1340(sp)
4740d334:	8fb60538 	lw	s6,1336(sp)
4740d338:	8fb50534 	lw	s5,1332(sp)
4740d33c:	8fb40530 	lw	s4,1328(sp)
4740d340:	8fb3052c 	lw	s3,1324(sp)
4740d344:	8fb20528 	lw	s2,1320(sp)
4740d348:	8fb10524 	lw	s1,1316(sp)
4740d34c:	8fb00520 	lw	s0,1312(sp)
4740d350:	00001021 	move	v0,zero
4740d354:	03e00008 	jr	ra
4740d358:	27bd0548 	addiu	sp,sp,1352
4740d35c:	0dd046ca 	jal	47411b28 <malloc>
4740d360:	24040010 	li	a0,16
4740d364:	10400014 	beqz	v0,4740d3b8 <sys_get_cur_support_language_list+0x4ac>
4740d368:	0040a021 	move	s4,v0
4740d36c:	001170c0 	sll	t6,s1,0x3
4740d370:	01d68021 	addu	s0,t6,s6
4740d374:	8e0d0000 	lw	t5,0(s0)
4740d378:	ac40000c 	sw	zero,12(v0)
4740d37c:	ac4d0000 	sw	t5,0(v0)
4740d380:	0dd04505 	jal	47411414 <strdup>
4740d384:	8e440004 	lw	a0,4(s2)
4740d388:	8e050004 	lw	a1,4(s0)
4740d38c:	8fac0518 	lw	t4,1304(sp)
4740d390:	ae820004 	sw	v0,4(s4)
4740d394:	11800005 	beqz	t4,4740d3ac <sys_get_cur_support_language_list+0x4a0>
4740d398:	ae850008 	sw	a1,8(s4)
4740d39c:	8fb6051c 	lw	s6,1308(sp)
4740d3a0:	afb4051c 	sw	s4,1308(sp)
4740d3a4:	1000ff63 	b	4740d134 <sys_get_cur_support_language_list+0x228>
4740d3a8:	aed4000c 	sw	s4,12(s6)
4740d3ac:	afb40518 	sw	s4,1304(sp)
4740d3b0:	1000ff60 	b	4740d134 <sys_get_cur_support_language_list+0x228>
4740d3b4:	afb4051c 	sw	s4,1308(sp)
4740d3b8:	0dd04202 	jal	47410808 <__errno>
4740d3bc:	00000000 	nop
4740d3c0:	0dd041ff 	jal	474107fc <getpid>
4740d3c4:	0040a821 	move	s5,v0
4740d3c8:	00403021 	move	a2,v0
4740d3cc:	8ea50000 	lw	a1,0(s5)
4740d3d0:	3c034741 	lui	v1,0x4741
4740d3d4:	3c194741 	lui	t9,0x4741
4740d3d8:	3c024741 	lui	v0,0x4741
4740d3dc:	241f0233 	li	ra,563
4740d3e0:	27382550 	addiu	t8,t9,9552
4740d3e4:	24642adc 	addiu	a0,v1,10972
4740d3e8:	24474eb0 	addiu	a3,v0,20144
4740d3ec:	afbf0010 	sw	ra,16(sp)
4740d3f0:	0dd046c7 	jal	47411b1c <printf>
4740d3f4:	afb80014 	sw	t8,20(sp)
4740d3f8:	1000ff51 	b	4740d140 <sys_get_cur_support_language_list+0x234>
4740d3fc:	00000000 	nop
4740d400:	0dd031d0 	jal	4740c740 <_delete_support_language_codes>
4740d404:	02c02021 	move	a0,s6
4740d408:	0dd04202 	jal	47410808 <__errno>
4740d40c:	3c114741 	lui	s1,0x4741
4740d410:	0dd041ff 	jal	474107fc <getpid>
4740d414:	00409021 	move	s2,v0
4740d418:	3c0f4741 	lui	t7,0x4741
4740d41c:	8e450000 	lw	a1,0(s2)
4740d420:	26245210 	addiu	a0,s1,21008
4740d424:	00403021 	move	a2,v0
4740d428:	25e74eb0 	addiu	a3,t7,20144
4740d42c:	1000ffb9 	b	4740d314 <sys_get_cur_support_language_list+0x408>
4740d430:	2403020d 	li	v1,525

4740d434 <sys_forbid_screensaver>:
4740d434:	27bded40 	addiu	sp,sp,-4800
4740d438:	afb212b8 	sw	s2,4792(sp)
4740d43c:	afb012b0 	sw	s0,4784(sp)
4740d440:	00002821 	move	a1,zero
4740d444:	24060408 	li	a2,1032
4740d448:	00809021 	move	s2,a0
4740d44c:	27b00418 	addiu	s0,sp,1048
4740d450:	27a40010 	addiu	a0,sp,16
4740d454:	afbf12bc 	sw	ra,4796(sp)
4740d458:	0dd045f0 	jal	474117c0 <memset>
4740d45c:	afb112b4 	sw	s1,4788(sp)
4740d460:	24060404 	li	a2,1028
4740d464:	02002021 	move	a0,s0
4740d468:	0dd045f0 	jal	474117c0 <memset>
4740d46c:	00002821 	move	a1,zero
4740d470:	3c034742 	lui	v1,0x4742
4740d474:	8c6685f0 	lw	a2,-31248(v1)
4740d478:	27b10820 	addiu	s1,sp,2080
4740d47c:	02203821 	move	a3,s1
4740d480:	24c80a80 	addiu	t0,a2,2688
4740d484:	8cc20000 	lw	v0,0(a2)
4740d488:	8cc90004 	lw	t1,4(a2)
4740d48c:	8cc40008 	lw	a0,8(a2)
4740d490:	8cc5000c 	lw	a1,12(a2)
4740d494:	24c60010 	addiu	a2,a2,16
4740d498:	ace20000 	sw	v0,0(a3)
4740d49c:	ace90004 	sw	t1,4(a3)
4740d4a0:	ace40008 	sw	a0,8(a3)
4740d4a4:	ace5000c 	sw	a1,12(a3)
4740d4a8:	14c8fff6 	bne	a2,t0,4740d484 <sys_forbid_screensaver+0x50>
4740d4ac:	24e70010 	addiu	a3,a3,16
4740d4b0:	8ccb0008 	lw	t3,8(a2)
4740d4b4:	8cca0000 	lw	t2,0(a2)
4740d4b8:	8cc80004 	lw	t0,4(a2)
4740d4bc:	aceb0008 	sw	t3,8(a3)
4740d4c0:	acea0000 	sw	t2,0(a3)
4740d4c4:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740d4c8:	ace80004 	sw	t0,4(a3)
4740d4cc:	14400006 	bnez	v0,4740d4e8 <sys_forbid_screensaver+0xb4>
4740d4d0:	8fbf12bc 	lw	ra,4796(sp)
4740d4d4:	8fb212b8 	lw	s2,4792(sp)
4740d4d8:	8fb112b4 	lw	s1,4788(sp)
4740d4dc:	8fb012b0 	lw	s0,4784(sp)
4740d4e0:	03e00008 	jr	ra
4740d4e4:	27bd12c0 	addiu	sp,sp,4800
4740d4e8:	02202021 	move	a0,s1
4740d4ec:	0dd0003e 	jal	474000f8 <app_running_list_set_this_app_info>
4740d4f0:	afb20898 	sw	s2,2200(sp)
4740d4f4:	24060001 	li	a2,1
4740d4f8:	1246000e 	beq	s2,a2,4740d534 <sys_forbid_screensaver+0x100>
4740d4fc:	3c0c4741 	lui	t4,0x4741
4740d500:	24020fc0 	li	v0,4032
4740d504:	25844680 	addiu	a0,t4,18048
4740d508:	02003021 	move	a2,s0
4740d50c:	27a50010 	addiu	a1,sp,16
4740d510:	00003821 	move	a3,zero
4740d514:	0dd01795 	jal	47405e54 <send_sync_msg>
4740d518:	afa20010 	sw	v0,16(sp)
4740d51c:	8fbf12bc 	lw	ra,4796(sp)
4740d520:	8fb212b8 	lw	s2,4792(sp)
4740d524:	8fb112b4 	lw	s1,4788(sp)
4740d528:	8fb012b0 	lw	s0,4784(sp)
4740d52c:	03e00008 	jr	ra
4740d530:	27bd12c0 	addiu	sp,sp,4800
4740d534:	3c074741 	lui	a3,0x4741
4740d538:	24e44680 	addiu	a0,a3,18048
4740d53c:	02003021 	move	a2,s0
4740d540:	27a50010 	addiu	a1,sp,16
4740d544:	00003821 	move	a3,zero
4740d548:	24020fc2 	li	v0,4034
4740d54c:	0dd01795 	jal	47405e54 <send_sync_msg>
4740d550:	afa20010 	sw	v0,16(sp)
4740d554:	1000fff2 	b	4740d520 <sys_forbid_screensaver+0xec>
4740d558:	8fbf12bc 	lw	ra,4796(sp)

4740d55c <sys_set_screensaver_idle_time>:
4740d55c:	27bdf7b8 	addiu	sp,sp,-2120
4740d560:	afb1083c 	sw	s1,2108(sp)
4740d564:	27b10018 	addiu	s1,sp,24
4740d568:	afb20840 	sw	s2,2112(sp)
4740d56c:	afb00838 	sw	s0,2104(sp)
4740d570:	00002821 	move	a1,zero
4740d574:	24060408 	li	a2,1032
4740d578:	00809021 	move	s2,a0
4740d57c:	27b00420 	addiu	s0,sp,1056
4740d580:	afbf0844 	sw	ra,2116(sp)
4740d584:	0dd045f0 	jal	474117c0 <memset>
4740d588:	02202021 	move	a0,s1
4740d58c:	02002021 	move	a0,s0
4740d590:	00002821 	move	a1,zero
4740d594:	0dd045f0 	jal	474117c0 <memset>
4740d598:	24060404 	li	a2,1028
4740d59c:	afa00828 	sw	zero,2088(sp)
4740d5a0:	afa0082c 	sw	zero,2092(sp)
4740d5a4:	afa00830 	sw	zero,2096(sp)
4740d5a8:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740d5ac:	afa00834 	sw	zero,2100(sp)
4740d5b0:	27a4001c 	addiu	a0,sp,28
4740d5b4:	27a50828 	addiu	a1,sp,2088
4740d5b8:	24060010 	li	a2,16
4740d5bc:	14400008 	bnez	v0,4740d5e0 <sys_set_screensaver_idle_time+0x84>
4740d5c0:	00003821 	move	a3,zero
4740d5c4:	8fbf0844 	lw	ra,2116(sp)
4740d5c8:	8fb20840 	lw	s2,2112(sp)
4740d5cc:	8fb1083c 	lw	s1,2108(sp)
4740d5d0:	8fb00838 	lw	s0,2104(sp)
4740d5d4:	00e01021 	move	v0,a3
4740d5d8:	03e00008 	jr	ra
4740d5dc:	27bd0848 	addiu	sp,sp,2120
4740d5e0:	24070fa9 	li	a3,4009
4740d5e4:	afa70018 	sw	a3,24(sp)
4740d5e8:	0dd04570 	jal	474115c0 <memcpy>
4740d5ec:	afb20828 	sw	s2,2088(sp)
4740d5f0:	3c044741 	lui	a0,0x4741
4740d5f4:	00003821 	move	a3,zero
4740d5f8:	24844680 	addiu	a0,a0,18048
4740d5fc:	02202821 	move	a1,s1
4740d600:	0dd01795 	jal	47405e54 <send_sync_msg>
4740d604:	02003021 	move	a2,s0
4740d608:	8fa30420 	lw	v1,1056(sp)
4740d60c:	24020001 	li	v0,1
4740d610:	1062ffec 	beq	v1,v0,4740d5c4 <sys_set_screensaver_idle_time+0x68>
4740d614:	24070001 	li	a3,1
4740d618:	0dd04202 	jal	47410808 <__errno>
4740d61c:	00000000 	nop
4740d620:	0dd041ff 	jal	474107fc <getpid>
4740d624:	00408021 	move	s0,v0
4740d628:	8e050000 	lw	a1,0(s0)
4740d62c:	3c064741 	lui	a2,0x4741
4740d630:	3c0b4741 	lui	t3,0x4741
4740d634:	3c094741 	lui	t1,0x4741
4740d638:	24c459dc 	addiu	a0,a2,23004
4740d63c:	25675a24 	addiu	a3,t3,23076
4740d640:	240a00fa 	li	t2,250
4740d644:	25282598 	addiu	t0,t1,9624
4740d648:	00403021 	move	a2,v0
4740d64c:	afaa0010 	sw	t2,16(sp)
4740d650:	0dd046c7 	jal	47411b1c <printf>
4740d654:	afa80014 	sw	t0,20(sp)
4740d658:	00003821 	move	a3,zero
4740d65c:	8fbf0844 	lw	ra,2116(sp)
4740d660:	8fb20840 	lw	s2,2112(sp)
4740d664:	8fb1083c 	lw	s1,2108(sp)
4740d668:	8fb00838 	lw	s0,2104(sp)
4740d66c:	00e01021 	move	v0,a3
4740d670:	03e00008 	jr	ra
4740d674:	27bd0848 	addiu	sp,sp,2120

4740d678 <sys_is_screensaver_forbidden>:
4740d678:	27bdffe8 	addiu	sp,sp,-24
4740d67c:	afbf0010 	sw	ra,16(sp)
4740d680:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740d684:	00000000 	nop
4740d688:	14400005 	bnez	v0,4740d6a0 <sys_is_screensaver_forbidden+0x28>
4740d68c:	00001821 	move	v1,zero
4740d690:	8fbf0010 	lw	ra,16(sp)
4740d694:	00601021 	move	v0,v1
4740d698:	03e00008 	jr	ra
4740d69c:	27bd0018 	addiu	sp,sp,24
4740d6a0:	0dd0005e 	jal	47400178 <app_running_list_get_list>
4740d6a4:	00000000 	nop
4740d6a8:	10400009 	beqz	v0,4740d6d0 <sys_is_screensaver_forbidden+0x58>
4740d6ac:	00402021 	move	a0,v0
4740d6b0:	24050001 	li	a1,1
4740d6b4:	8c820000 	lw	v0,0(a0)
4740d6b8:	8c430078 	lw	v1,120(v0)
4740d6bc:	10650009 	beq	v1,a1,4740d6e4 <sys_is_screensaver_forbidden+0x6c>
4740d6c0:	24030001 	li	v1,1
4740d6c4:	8c840004 	lw	a0,4(a0)
4740d6c8:	5480fffb 	bnezl	a0,4740d6b8 <sys_is_screensaver_forbidden+0x40>
4740d6cc:	8c820000 	lw	v0,0(a0)
4740d6d0:	00001821 	move	v1,zero
4740d6d4:	8fbf0010 	lw	ra,16(sp)
4740d6d8:	00601021 	move	v0,v1
4740d6dc:	03e00008 	jr	ra
4740d6e0:	27bd0018 	addiu	sp,sp,24
4740d6e4:	8fbf0010 	lw	ra,16(sp)
4740d6e8:	00601021 	move	v0,v1
4740d6ec:	03e00008 	jr	ra
4740d6f0:	27bd0018 	addiu	sp,sp,24

4740d6f4 <sys_is_auto_standby_forbidden>:
4740d6f4:	27bdffe8 	addiu	sp,sp,-24
4740d6f8:	afbf0010 	sw	ra,16(sp)
4740d6fc:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740d700:	00000000 	nop
4740d704:	14400005 	bnez	v0,4740d71c <sys_is_auto_standby_forbidden+0x28>
4740d708:	00001821 	move	v1,zero
4740d70c:	8fbf0010 	lw	ra,16(sp)
4740d710:	00601021 	move	v0,v1
4740d714:	03e00008 	jr	ra
4740d718:	27bd0018 	addiu	sp,sp,24
4740d71c:	0dd0005e 	jal	47400178 <app_running_list_get_list>
4740d720:	00000000 	nop
4740d724:	10400009 	beqz	v0,4740d74c <sys_is_auto_standby_forbidden+0x58>
4740d728:	00402021 	move	a0,v0
4740d72c:	24050001 	li	a1,1
4740d730:	8c820000 	lw	v0,0(a0)
4740d734:	8c43007c 	lw	v1,124(v0)
4740d738:	10650009 	beq	v1,a1,4740d760 <sys_is_auto_standby_forbidden+0x6c>
4740d73c:	24030001 	li	v1,1
4740d740:	8c840004 	lw	a0,4(a0)
4740d744:	5480fffb 	bnezl	a0,4740d734 <sys_is_auto_standby_forbidden+0x40>
4740d748:	8c820000 	lw	v0,0(a0)
4740d74c:	00001821 	move	v1,zero
4740d750:	8fbf0010 	lw	ra,16(sp)
4740d754:	00601021 	move	v0,v1
4740d758:	03e00008 	jr	ra
4740d75c:	27bd0018 	addiu	sp,sp,24
4740d760:	8fbf0010 	lw	ra,16(sp)
4740d764:	00601021 	move	v0,v1
4740d768:	03e00008 	jr	ra
4740d76c:	27bd0018 	addiu	sp,sp,24

4740d770 <sys_forbid_auto_standby>:
4740d770:	27bded18 	addiu	sp,sp,-4840
4740d774:	afb512dc 	sw	s5,4828(sp)
4740d778:	afb312d4 	sw	s3,4820(sp)
4740d77c:	00002821 	move	a1,zero
4740d780:	24060408 	li	a2,1032
4740d784:	00809821 	move	s3,a0
4740d788:	27b50428 	addiu	s5,sp,1064
4740d78c:	27a40020 	addiu	a0,sp,32
4740d790:	afbf12e0 	sw	ra,4832(sp)
4740d794:	afb112cc 	sw	s1,4812(sp)
4740d798:	afb412d8 	sw	s4,4824(sp)
4740d79c:	afb212d0 	sw	s2,4816(sp)
4740d7a0:	0dd045f0 	jal	474117c0 <memset>
4740d7a4:	afb012c8 	sw	s0,4808(sp)
4740d7a8:	24060404 	li	a2,1028
4740d7ac:	02a02021 	move	a0,s5
4740d7b0:	0dd045f0 	jal	474117c0 <memset>
4740d7b4:	00002821 	move	a1,zero
4740d7b8:	3c034742 	lui	v1,0x4742
4740d7bc:	8c6685f0 	lw	a2,-31248(v1)
4740d7c0:	27b10830 	addiu	s1,sp,2096
4740d7c4:	02203821 	move	a3,s1
4740d7c8:	24c80a80 	addiu	t0,a2,2688
4740d7cc:	8cc20000 	lw	v0,0(a2)
4740d7d0:	8cc90004 	lw	t1,4(a2)
4740d7d4:	8cc40008 	lw	a0,8(a2)
4740d7d8:	8cc5000c 	lw	a1,12(a2)
4740d7dc:	24c60010 	addiu	a2,a2,16
4740d7e0:	ace20000 	sw	v0,0(a3)
4740d7e4:	ace90004 	sw	t1,4(a3)
4740d7e8:	ace40008 	sw	a0,8(a3)
4740d7ec:	ace5000c 	sw	a1,12(a3)
4740d7f0:	14c8fff6 	bne	a2,t0,4740d7cc <sys_forbid_auto_standby+0x5c>
4740d7f4:	24e70010 	addiu	a3,a3,16
4740d7f8:	8ccb0008 	lw	t3,8(a2)
4740d7fc:	8cca0000 	lw	t2,0(a2)
4740d800:	8cc80004 	lw	t0,4(a2)
4740d804:	aceb0008 	sw	t3,8(a3)
4740d808:	acea0000 	sw	t2,0(a3)
4740d80c:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740d810:	ace80004 	sw	t0,4(a3)
4740d814:	14400009 	bnez	v0,4740d83c <sys_forbid_auto_standby+0xcc>
4740d818:	8fbf12e0 	lw	ra,4832(sp)
4740d81c:	8fb512dc 	lw	s5,4828(sp)
4740d820:	8fb412d8 	lw	s4,4824(sp)
4740d824:	8fb312d4 	lw	s3,4820(sp)
4740d828:	8fb212d0 	lw	s2,4816(sp)
4740d82c:	8fb112cc 	lw	s1,4812(sp)
4740d830:	8fb012c8 	lw	s0,4808(sp)
4740d834:	03e00008 	jr	ra
4740d838:	27bd12e8 	addiu	sp,sp,4840
4740d83c:	0dd035bd 	jal	4740d6f4 <sys_is_auto_standby_forbidden>
4740d840:	00000000 	nop
4740d844:	02202021 	move	a0,s1
4740d848:	00408021 	move	s0,v0
4740d84c:	0dd0003e 	jal	474000f8 <app_running_list_set_this_app_info>
4740d850:	afb308ac 	sw	s3,2220(sp)
4740d854:	0dd035bd 	jal	4740d6f4 <sys_is_auto_standby_forbidden>
4740d858:	00000000 	nop
4740d85c:	10500013 	beq	v0,s0,4740d8ac <sys_forbid_auto_standby+0x13c>
4740d860:	00408821 	move	s1,v0
4740d864:	3c064741 	lui	a2,0x4741
4740d868:	24d447cc 	addiu	s4,a2,18380
4740d86c:	02802021 	move	a0,s4
4740d870:	0dd04250 	jal	47410940 <open>
4740d874:	24050002 	li	a1,2
4740d878:	0440003e 	bltz	v0,4740d974 <sys_forbid_auto_standby+0x204>
4740d87c:	00409021 	move	s2,v0
4740d880:	24140001 	li	s4,1
4740d884:	12340029 	beq	s1,s4,4740d92c <sys_forbid_auto_standby+0x1bc>
4740d888:	00402021 	move	a0,v0
4740d88c:	00002821 	move	a1,zero
4740d890:	27a612c0 	addiu	a2,sp,4800
4740d894:	0dd0424a 	jal	47410928 <ioctl>
4740d898:	afa012c0 	sw	zero,4800(sp)
4740d89c:	1440000f 	bnez	v0,4740d8dc <sys_forbid_auto_standby+0x16c>
4740d8a0:	00000000 	nop
4740d8a4:	0dd0422c 	jal	474108b0 <close>
4740d8a8:	02402021 	move	a0,s2
4740d8ac:	5660ffdb 	bnezl	s3,4740d81c <sys_forbid_auto_standby+0xac>
4740d8b0:	8fbf12e0 	lw	ra,4832(sp)
4740d8b4:	3c134741 	lui	s3,0x4741
4740d8b8:	24120fbf 	li	s2,4031
4740d8bc:	26644680 	addiu	a0,s3,18048
4740d8c0:	02a03021 	move	a2,s5
4740d8c4:	27a50020 	addiu	a1,sp,32
4740d8c8:	00003821 	move	a3,zero
4740d8cc:	0dd01795 	jal	47405e54 <send_sync_msg>
4740d8d0:	afb20020 	sw	s2,32(sp)
4740d8d4:	1000ffd1 	b	4740d81c <sys_forbid_auto_standby+0xac>
4740d8d8:	8fbf12e0 	lw	ra,4832(sp)
4740d8dc:	0dd04202 	jal	47410808 <__errno>
4740d8e0:	00000000 	nop
4740d8e4:	0dd041ff 	jal	474107fc <getpid>
4740d8e8:	00408821 	move	s1,v0
4740d8ec:	3c034741 	lui	v1,0x4741
4740d8f0:	3c1f4741 	lui	ra,0x4741
4740d8f4:	8e250000 	lw	a1,0(s1)
4740d8f8:	24645a34 	addiu	a0,v1,23092
4740d8fc:	00403021 	move	a2,v0
4740d900:	27e75a24 	addiu	a3,ra,23076
4740d904:	24030144 	li	v1,324
4740d908:	3c024741 	lui	v0,0x4741
4740d90c:	244925b8 	addiu	t1,v0,9656
4740d910:	afa30010 	sw	v1,16(sp)
4740d914:	0dd046c7 	jal	47411b1c <printf>
4740d918:	afa90014 	sw	t1,20(sp)
4740d91c:	0dd0422c 	jal	474108b0 <close>
4740d920:	02402021 	move	a0,s2
4740d924:	1000ffe1 	b	4740d8ac <sys_forbid_auto_standby+0x13c>
4740d928:	00000000 	nop
4740d92c:	00002821 	move	a1,zero
4740d930:	27a612c0 	addiu	a2,sp,4800
4740d934:	0dd0424a 	jal	47410928 <ioctl>
4740d938:	afb112c0 	sw	s1,4800(sp)
4740d93c:	1040ffd9 	beqz	v0,4740d8a4 <sys_forbid_auto_standby+0x134>
4740d940:	00000000 	nop
4740d944:	0dd04202 	jal	47410808 <__errno>
4740d948:	00000000 	nop
4740d94c:	0dd041ff 	jal	474107fc <getpid>
4740d950:	00408021 	move	s0,v0
4740d954:	3c194741 	lui	t9,0x4741
4740d958:	3c184741 	lui	t8,0x4741
4740d95c:	8e050000 	lw	a1,0(s0)
4740d960:	27245a34 	addiu	a0,t9,23092
4740d964:	00403021 	move	a2,v0
4740d968:	27075a24 	addiu	a3,t8,23076
4740d96c:	1000ffe6 	b	4740d908 <sys_forbid_auto_standby+0x198>
4740d970:	2403013c 	li	v1,316
4740d974:	0dd04202 	jal	47410808 <__errno>
4740d978:	00000000 	nop
4740d97c:	0dd041ff 	jal	474107fc <getpid>
4740d980:	00408821 	move	s1,v0
4740d984:	8e250000 	lw	a1,0(s1)
4740d988:	3c0f4741 	lui	t7,0x4741
4740d98c:	3c0d4741 	lui	t5,0x4741
4740d990:	3c074741 	lui	a3,0x4741
4740d994:	240e0133 	li	t6,307
4740d998:	25ac25b8 	addiu	t4,t5,9656
4740d99c:	25e4459c 	addiu	a0,t7,17820
4740d9a0:	00403021 	move	a2,v0
4740d9a4:	24e75a24 	addiu	a3,a3,23076
4740d9a8:	afae0010 	sw	t6,16(sp)
4740d9ac:	afac0014 	sw	t4,20(sp)
4740d9b0:	0dd046c7 	jal	47411b1c <printf>
4740d9b4:	afb40018 	sw	s4,24(sp)
4740d9b8:	1000ffbc 	b	4740d8ac <sys_forbid_auto_standby+0x13c>
4740d9bc:	00000000 	nop

4740d9c0 <sys_is_timed_shutdown_forbidden>:
4740d9c0:	27bdffe8 	addiu	sp,sp,-24
4740d9c4:	afbf0010 	sw	ra,16(sp)
4740d9c8:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740d9cc:	00000000 	nop
4740d9d0:	14400005 	bnez	v0,4740d9e8 <sys_is_timed_shutdown_forbidden+0x28>
4740d9d4:	00001821 	move	v1,zero
4740d9d8:	8fbf0010 	lw	ra,16(sp)
4740d9dc:	00601021 	move	v0,v1
4740d9e0:	03e00008 	jr	ra
4740d9e4:	27bd0018 	addiu	sp,sp,24
4740d9e8:	0dd0005e 	jal	47400178 <app_running_list_get_list>
4740d9ec:	00000000 	nop
4740d9f0:	10400009 	beqz	v0,4740da18 <sys_is_timed_shutdown_forbidden+0x58>
4740d9f4:	00402021 	move	a0,v0
4740d9f8:	24050001 	li	a1,1
4740d9fc:	8c820000 	lw	v0,0(a0)
4740da00:	8c430080 	lw	v1,128(v0)
4740da04:	10650009 	beq	v1,a1,4740da2c <sys_is_timed_shutdown_forbidden+0x6c>
4740da08:	24030001 	li	v1,1
4740da0c:	8c840004 	lw	a0,4(a0)
4740da10:	5480fffb 	bnezl	a0,4740da00 <sys_is_timed_shutdown_forbidden+0x40>
4740da14:	8c820000 	lw	v0,0(a0)
4740da18:	00001821 	move	v1,zero
4740da1c:	8fbf0010 	lw	ra,16(sp)
4740da20:	00601021 	move	v0,v1
4740da24:	03e00008 	jr	ra
4740da28:	27bd0018 	addiu	sp,sp,24
4740da2c:	8fbf0010 	lw	ra,16(sp)
4740da30:	00601021 	move	v0,v1
4740da34:	03e00008 	jr	ra
4740da38:	27bd0018 	addiu	sp,sp,24

4740da3c <sys_forbid_timed_shutdown>:
4740da3c:	27bded40 	addiu	sp,sp,-4800
4740da40:	afb212b8 	sw	s2,4792(sp)
4740da44:	afb112b4 	sw	s1,4788(sp)
4740da48:	00002821 	move	a1,zero
4740da4c:	24060408 	li	a2,1032
4740da50:	00809021 	move	s2,a0
4740da54:	27b10418 	addiu	s1,sp,1048
4740da58:	27a40010 	addiu	a0,sp,16
4740da5c:	afbf12bc 	sw	ra,4796(sp)
4740da60:	0dd045f0 	jal	474117c0 <memset>
4740da64:	afb012b0 	sw	s0,4784(sp)
4740da68:	24060404 	li	a2,1028
4740da6c:	02202021 	move	a0,s1
4740da70:	0dd045f0 	jal	474117c0 <memset>
4740da74:	00002821 	move	a1,zero
4740da78:	3c034742 	lui	v1,0x4742
4740da7c:	8c6685f0 	lw	a2,-31248(v1)
4740da80:	27b00820 	addiu	s0,sp,2080
4740da84:	02003821 	move	a3,s0
4740da88:	24c80a80 	addiu	t0,a2,2688
4740da8c:	8cc20000 	lw	v0,0(a2)
4740da90:	8cc90004 	lw	t1,4(a2)
4740da94:	8cc40008 	lw	a0,8(a2)
4740da98:	8cc5000c 	lw	a1,12(a2)
4740da9c:	24c60010 	addiu	a2,a2,16
4740daa0:	ace20000 	sw	v0,0(a3)
4740daa4:	ace90004 	sw	t1,4(a3)
4740daa8:	ace40008 	sw	a0,8(a3)
4740daac:	ace5000c 	sw	a1,12(a3)
4740dab0:	14c8fff6 	bne	a2,t0,4740da8c <sys_forbid_timed_shutdown+0x50>
4740dab4:	24e70010 	addiu	a3,a3,16
4740dab8:	8ccb0008 	lw	t3,8(a2)
4740dabc:	8cca0000 	lw	t2,0(a2)
4740dac0:	8cc80004 	lw	t0,4(a2)
4740dac4:	aceb0008 	sw	t3,8(a3)
4740dac8:	acea0000 	sw	t2,0(a3)
4740dacc:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740dad0:	ace80004 	sw	t0,4(a3)
4740dad4:	14400007 	bnez	v0,4740daf4 <sys_forbid_timed_shutdown+0xb8>
4740dad8:	02002021 	move	a0,s0
4740dadc:	8fbf12bc 	lw	ra,4796(sp)
4740dae0:	8fb212b8 	lw	s2,4792(sp)
4740dae4:	8fb112b4 	lw	s1,4788(sp)
4740dae8:	8fb012b0 	lw	s0,4784(sp)
4740daec:	03e00008 	jr	ra
4740daf0:	27bd12c0 	addiu	sp,sp,4800
4740daf4:	0dd0003e 	jal	474000f8 <app_running_list_set_this_app_info>
4740daf8:	afb208a0 	sw	s2,2208(sp)
4740dafc:	0dd03670 	jal	4740d9c0 <sys_is_timed_shutdown_forbidden>
4740db00:	00000000 	nop
4740db04:	5440fff6 	bnezl	v0,4740dae0 <sys_forbid_timed_shutdown+0xa4>
4740db08:	8fbf12bc 	lw	ra,4796(sp)
4740db0c:	3c064741 	lui	a2,0x4741
4740db10:	24c44680 	addiu	a0,a2,18048
4740db14:	240c0fc5 	li	t4,4037
4740db18:	02203021 	move	a2,s1
4740db1c:	27a50010 	addiu	a1,sp,16
4740db20:	00003821 	move	a3,zero
4740db24:	0dd01795 	jal	47405e54 <send_sync_msg>
4740db28:	afac0010 	sw	t4,16(sp)
4740db2c:	1000ffec 	b	4740dae0 <sys_forbid_timed_shutdown+0xa4>
4740db30:	8fbf12bc 	lw	ra,4796(sp)

4740db34 <sys_set_auto_standby_idle_time>:
4740db34:	27bdf7b8 	addiu	sp,sp,-2120
4740db38:	afb1083c 	sw	s1,2108(sp)
4740db3c:	27b10018 	addiu	s1,sp,24
4740db40:	afb20840 	sw	s2,2112(sp)
4740db44:	afb00838 	sw	s0,2104(sp)
4740db48:	00002821 	move	a1,zero
4740db4c:	24060408 	li	a2,1032
4740db50:	00809021 	move	s2,a0
4740db54:	27b00420 	addiu	s0,sp,1056
4740db58:	afbf0844 	sw	ra,2116(sp)
4740db5c:	0dd045f0 	jal	474117c0 <memset>
4740db60:	02202021 	move	a0,s1
4740db64:	02002021 	move	a0,s0
4740db68:	00002821 	move	a1,zero
4740db6c:	0dd045f0 	jal	474117c0 <memset>
4740db70:	24060404 	li	a2,1028
4740db74:	afa00828 	sw	zero,2088(sp)
4740db78:	afa0082c 	sw	zero,2092(sp)
4740db7c:	afa00830 	sw	zero,2096(sp)
4740db80:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740db84:	afa00834 	sw	zero,2100(sp)
4740db88:	27a4001c 	addiu	a0,sp,28
4740db8c:	27a50828 	addiu	a1,sp,2088
4740db90:	24060010 	li	a2,16
4740db94:	14400008 	bnez	v0,4740dbb8 <sys_set_auto_standby_idle_time+0x84>
4740db98:	00003821 	move	a3,zero
4740db9c:	8fbf0844 	lw	ra,2116(sp)
4740dba0:	8fb20840 	lw	s2,2112(sp)
4740dba4:	8fb1083c 	lw	s1,2108(sp)
4740dba8:	8fb00838 	lw	s0,2104(sp)
4740dbac:	00e01021 	move	v0,a3
4740dbb0:	03e00008 	jr	ra
4740dbb4:	27bd0848 	addiu	sp,sp,2120
4740dbb8:	24070faa 	li	a3,4010
4740dbbc:	afa70018 	sw	a3,24(sp)
4740dbc0:	0dd04570 	jal	474115c0 <memcpy>
4740dbc4:	afb2082c 	sw	s2,2092(sp)
4740dbc8:	3c044741 	lui	a0,0x4741
4740dbcc:	00003821 	move	a3,zero
4740dbd0:	24844680 	addiu	a0,a0,18048
4740dbd4:	02202821 	move	a1,s1
4740dbd8:	0dd01795 	jal	47405e54 <send_sync_msg>
4740dbdc:	02003021 	move	a2,s0
4740dbe0:	8fa30420 	lw	v1,1056(sp)
4740dbe4:	24020001 	li	v0,1
4740dbe8:	1062ffec 	beq	v1,v0,4740db9c <sys_set_auto_standby_idle_time+0x68>
4740dbec:	24070001 	li	a3,1
4740dbf0:	0dd04202 	jal	47410808 <__errno>
4740dbf4:	00000000 	nop
4740dbf8:	0dd041ff 	jal	474107fc <getpid>
4740dbfc:	00408021 	move	s0,v0
4740dc00:	8e050000 	lw	a1,0(s0)
4740dc04:	3c064741 	lui	a2,0x4741
4740dc08:	3c0b4741 	lui	t3,0x4741
4740dc0c:	3c094741 	lui	t1,0x4741
4740dc10:	24c459dc 	addiu	a0,a2,23004
4740dc14:	25675a24 	addiu	a3,t3,23076
4740dc18:	240a01a9 	li	t2,425
4740dc1c:	252825d0 	addiu	t0,t1,9680
4740dc20:	00403021 	move	a2,v0
4740dc24:	afaa0010 	sw	t2,16(sp)
4740dc28:	0dd046c7 	jal	47411b1c <printf>
4740dc2c:	afa80014 	sw	t0,20(sp)
4740dc30:	00003821 	move	a3,zero
4740dc34:	8fbf0844 	lw	ra,2116(sp)
4740dc38:	8fb20840 	lw	s2,2112(sp)
4740dc3c:	8fb1083c 	lw	s1,2108(sp)
4740dc40:	8fb00838 	lw	s0,2104(sp)
4740dc44:	00e01021 	move	v0,a3
4740dc48:	03e00008 	jr	ra
4740dc4c:	27bd0848 	addiu	sp,sp,2120

4740dc50 <sys_set_timed_shutdown_time>:
4740dc50:	27bdf7b8 	addiu	sp,sp,-2120
4740dc54:	afb1083c 	sw	s1,2108(sp)
4740dc58:	27b10018 	addiu	s1,sp,24
4740dc5c:	afb20840 	sw	s2,2112(sp)
4740dc60:	afb00838 	sw	s0,2104(sp)
4740dc64:	00002821 	move	a1,zero
4740dc68:	24060408 	li	a2,1032
4740dc6c:	00809021 	move	s2,a0
4740dc70:	27b00420 	addiu	s0,sp,1056
4740dc74:	afbf0844 	sw	ra,2116(sp)
4740dc78:	0dd045f0 	jal	474117c0 <memset>
4740dc7c:	02202021 	move	a0,s1
4740dc80:	02002021 	move	a0,s0
4740dc84:	00002821 	move	a1,zero
4740dc88:	0dd045f0 	jal	474117c0 <memset>
4740dc8c:	24060404 	li	a2,1028
4740dc90:	afa00828 	sw	zero,2088(sp)
4740dc94:	afa0082c 	sw	zero,2092(sp)
4740dc98:	afa00830 	sw	zero,2096(sp)
4740dc9c:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740dca0:	afa00834 	sw	zero,2100(sp)
4740dca4:	27a4001c 	addiu	a0,sp,28
4740dca8:	27a50828 	addiu	a1,sp,2088
4740dcac:	24060010 	li	a2,16
4740dcb0:	14400008 	bnez	v0,4740dcd4 <sys_set_timed_shutdown_time+0x84>
4740dcb4:	00003821 	move	a3,zero
4740dcb8:	8fbf0844 	lw	ra,2116(sp)
4740dcbc:	8fb20840 	lw	s2,2112(sp)
4740dcc0:	8fb1083c 	lw	s1,2108(sp)
4740dcc4:	8fb00838 	lw	s0,2104(sp)
4740dcc8:	00e01021 	move	v0,a3
4740dccc:	03e00008 	jr	ra
4740dcd0:	27bd0848 	addiu	sp,sp,2120
4740dcd4:	24070fab 	li	a3,4011
4740dcd8:	afa70018 	sw	a3,24(sp)
4740dcdc:	0dd04570 	jal	474115c0 <memcpy>
4740dce0:	afb20830 	sw	s2,2096(sp)
4740dce4:	3c044741 	lui	a0,0x4741
4740dce8:	00003821 	move	a3,zero
4740dcec:	24844680 	addiu	a0,a0,18048
4740dcf0:	02202821 	move	a1,s1
4740dcf4:	0dd01795 	jal	47405e54 <send_sync_msg>
4740dcf8:	02003021 	move	a2,s0
4740dcfc:	8fa30420 	lw	v1,1056(sp)
4740dd00:	24020001 	li	v0,1
4740dd04:	1062ffec 	beq	v1,v0,4740dcb8 <sys_set_timed_shutdown_time+0x68>
4740dd08:	24070001 	li	a3,1
4740dd0c:	0dd04202 	jal	47410808 <__errno>
4740dd10:	00000000 	nop
4740dd14:	0dd041ff 	jal	474107fc <getpid>
4740dd18:	00408021 	move	s0,v0
4740dd1c:	8e050000 	lw	a1,0(s0)
4740dd20:	3c064741 	lui	a2,0x4741
4740dd24:	3c0b4741 	lui	t3,0x4741
4740dd28:	3c094741 	lui	t1,0x4741
4740dd2c:	24c459dc 	addiu	a0,a2,23004
4740dd30:	25675a24 	addiu	a3,t3,23076
4740dd34:	240a01c5 	li	t2,453
4740dd38:	252825f0 	addiu	t0,t1,9712
4740dd3c:	00403021 	move	a2,v0
4740dd40:	afaa0010 	sw	t2,16(sp)
4740dd44:	0dd046c7 	jal	47411b1c <printf>
4740dd48:	afa80014 	sw	t0,20(sp)
4740dd4c:	00003821 	move	a3,zero
4740dd50:	8fbf0844 	lw	ra,2116(sp)
4740dd54:	8fb20840 	lw	s2,2112(sp)
4740dd58:	8fb1083c 	lw	s1,2108(sp)
4740dd5c:	8fb00838 	lw	s0,2104(sp)
4740dd60:	00e01021 	move	v0,a3
4740dd64:	03e00008 	jr	ra
4740dd68:	27bd0848 	addiu	sp,sp,2120

4740dd6c <sys_set_lcd_backlight>:
4740dd6c:	27bdf7b8 	addiu	sp,sp,-2120
4740dd70:	afb1083c 	sw	s1,2108(sp)
4740dd74:	27b10018 	addiu	s1,sp,24
4740dd78:	afb20840 	sw	s2,2112(sp)
4740dd7c:	afb00838 	sw	s0,2104(sp)
4740dd80:	00002821 	move	a1,zero
4740dd84:	24060408 	li	a2,1032
4740dd88:	00809021 	move	s2,a0
4740dd8c:	27b00420 	addiu	s0,sp,1056
4740dd90:	afbf0844 	sw	ra,2116(sp)
4740dd94:	0dd045f0 	jal	474117c0 <memset>
4740dd98:	02202021 	move	a0,s1
4740dd9c:	02002021 	move	a0,s0
4740dda0:	00002821 	move	a1,zero
4740dda4:	0dd045f0 	jal	474117c0 <memset>
4740dda8:	24060404 	li	a2,1028
4740ddac:	afa00828 	sw	zero,2088(sp)
4740ddb0:	afa0082c 	sw	zero,2092(sp)
4740ddb4:	afa00830 	sw	zero,2096(sp)
4740ddb8:	0dd0056a 	jal	474015a8 <is_applib_inited>
4740ddbc:	afa00834 	sw	zero,2100(sp)
4740ddc0:	27a4001c 	addiu	a0,sp,28
4740ddc4:	27a50828 	addiu	a1,sp,2088
4740ddc8:	24060010 	li	a2,16
4740ddcc:	14400008 	bnez	v0,4740ddf0 <sys_set_lcd_backlight+0x84>
4740ddd0:	00003821 	move	a3,zero
4740ddd4:	8fbf0844 	lw	ra,2116(sp)
4740ddd8:	8fb20840 	lw	s2,2112(sp)
4740dddc:	8fb1083c 	lw	s1,2108(sp)
4740dde0:	8fb00838 	lw	s0,2104(sp)
4740dde4:	00e01021 	move	v0,a3
4740dde8:	03e00008 	jr	ra
4740ddec:	27bd0848 	addiu	sp,sp,2120
4740ddf0:	24070fac 	li	a3,4012
4740ddf4:	afa70018 	sw	a3,24(sp)
4740ddf8:	0dd04570 	jal	474115c0 <memcpy>
4740ddfc:	afb20834 	sw	s2,2100(sp)
4740de00:	3c044741 	lui	a0,0x4741
4740de04:	00003821 	move	a3,zero
4740de08:	24844680 	addiu	a0,a0,18048
4740de0c:	02202821 	move	a1,s1
4740de10:	0dd01795 	jal	47405e54 <send_sync_msg>
4740de14:	02003021 	move	a2,s0
4740de18:	8fa30420 	lw	v1,1056(sp)
4740de1c:	24020001 	li	v0,1
4740de20:	1062ffec 	beq	v1,v0,4740ddd4 <sys_set_lcd_backlight+0x68>
4740de24:	24070001 	li	a3,1
4740de28:	0dd04202 	jal	47410808 <__errno>
4740de2c:	00000000 	nop
4740de30:	0dd041ff 	jal	474107fc <getpid>
4740de34:	00408021 	move	s0,v0
4740de38:	8e050000 	lw	a1,0(s0)
4740de3c:	3c064741 	lui	a2,0x4741
4740de40:	3c0b4741 	lui	t3,0x4741
4740de44:	3c094741 	lui	t1,0x4741
4740de48:	24c45a78 	addiu	a0,a2,23160
4740de4c:	25675a24 	addiu	a3,t3,23076
4740de50:	240a020d 	li	t2,525
4740de54:	2528260c 	addiu	t0,t1,9740
4740de58:	00403021 	move	a2,v0
4740de5c:	afaa0010 	sw	t2,16(sp)
4740de60:	0dd046c7 	jal	47411b1c <printf>
4740de64:	afa80014 	sw	t0,20(sp)
4740de68:	00003821 	move	a3,zero
4740de6c:	8fbf0844 	lw	ra,2116(sp)
4740de70:	8fb20840 	lw	s2,2112(sp)
4740de74:	8fb1083c 	lw	s1,2108(sp)
4740de78:	8fb00838 	lw	s0,2104(sp)
4740de7c:	00e01021 	move	v0,a3
4740de80:	03e00008 	jr	ra
4740de84:	27bd0848 	addiu	sp,sp,2120

4740de88 <sys_open_rtc_dev>:
4740de88:	27bdffd0 	addiu	sp,sp,-48
4740de8c:	afb10024 	sw	s1,36(sp)
4740de90:	afb00020 	sw	s0,32(sp)
4740de94:	afbf0028 	sw	ra,40(sp)
4740de98:	3c104742 	lui	s0,0x4742
4740de9c:	3c034741 	lui	v1,0x4741
4740dea0:	8e028e5c 	lw	v0,-29092(s0)
4740dea4:	24715ab8 	addiu	s1,v1,23224
4740dea8:	02202021 	move	a0,s1
4740deac:	24050002 	li	a1,2
4740deb0:	18400007 	blez	v0,4740ded0 <sys_open_rtc_dev+0x48>
4740deb4:	00001821 	move	v1,zero
4740deb8:	8fbf0028 	lw	ra,40(sp)
4740debc:	8fb10024 	lw	s1,36(sp)
4740dec0:	8fb00020 	lw	s0,32(sp)
4740dec4:	00601021 	move	v0,v1
4740dec8:	03e00008 	jr	ra
4740decc:	27bd0030 	addiu	sp,sp,48
4740ded0:	0dd04250 	jal	47410940 <open>
4740ded4:	00000000 	nop
4740ded8:	04400004 	bltz	v0,4740deec <sys_open_rtc_dev+0x64>
4740dedc:	00000000 	nop
4740dee0:	24030001 	li	v1,1
4740dee4:	1000fff4 	b	4740deb8 <sys_open_rtc_dev+0x30>
4740dee8:	ae028e5c 	sw	v0,-29092(s0)
4740deec:	0dd04202 	jal	47410808 <__errno>
4740def0:	00000000 	nop
4740def4:	0dd041ff 	jal	474107fc <getpid>
4740def8:	00408021 	move	s0,v0
4740defc:	8e050000 	lw	a1,0(s0)
4740df00:	3c094741 	lui	t1,0x4741
4740df04:	3c044741 	lui	a0,0x4741
4740df08:	3c074741 	lui	a3,0x4741
4740df0c:	240a02fa 	li	t2,762
4740df10:	25282624 	addiu	t0,t1,9764
4740df14:	2484459c 	addiu	a0,a0,17820
4740df18:	00403021 	move	a2,v0
4740df1c:	24e75a24 	addiu	a3,a3,23076
4740df20:	afaa0010 	sw	t2,16(sp)
4740df24:	afa80014 	sw	t0,20(sp)
4740df28:	0dd046c7 	jal	47411b1c <printf>
4740df2c:	afb10018 	sw	s1,24(sp)
4740df30:	1000ffe1 	b	4740deb8 <sys_open_rtc_dev+0x30>
4740df34:	00001821 	move	v1,zero

4740df38 <sys_set_rtc_date_time>:
4740df38:	27bdffa8 	addiu	sp,sp,-88
4740df3c:	00851025 	or	v0,a0,a1
4740df40:	afb1004c 	sw	s1,76(sp)
4740df44:	afb00048 	sw	s0,72(sp)
4740df48:	afbf0054 	sw	ra,84(sp)
4740df4c:	afb20050 	sw	s2,80(sp)
4740df50:	00808821 	move	s1,a0
4740df54:	00a08021 	move	s0,a1
4740df58:	afa00040 	sw	zero,64(sp)
4740df5c:	10400043 	beqz	v0,4740e06c <sys_set_rtc_date_time+0x134>
4740df60:	00001821 	move	v1,zero
4740df64:	2c850001 	sltiu	a1,a0,1
4740df68:	2e030001 	sltiu	v1,s0,1
4740df6c:	00a32025 	or	a0,a1,v1
4740df70:	14800080 	bnez	a0,4740e174 <sys_set_rtc_date_time+0x23c>
4740df74:	3c124742 	lui	s2,0x4742
4740df78:	8e498e5c 	lw	t1,-29092(s2)
4740df7c:	11200083 	beqz	t1,4740e18c <sys_set_rtc_date_time+0x254>
4740df80:	00000000 	nop
4740df84:	12200007 	beqz	s1,4740dfa4 <sys_set_rtc_date_time+0x6c>
4740df88:	00000000 	nop
4740df8c:	8e260008 	lw	a2,8(s1)
4740df90:	8e280000 	lw	t0,0(s1)
4740df94:	8e270004 	lw	a3,4(s1)
4740df98:	afa80034 	sw	t0,52(sp)
4740df9c:	afa70038 	sw	a3,56(sp)
4740dfa0:	afa6003c 	sw	a2,60(sp)
4740dfa4:	1200001a 	beqz	s0,4740e010 <sys_set_rtc_date_time+0xd8>
4740dfa8:	3c0a4742 	lui	t2,0x4742
4740dfac:	8e070000 	lw	a3,0(s0)
4740dfb0:	8d4885c0 	lw	t0,-31296(t2)
4740dfb4:	8e060010 	lw	a2,16(s0)
4740dfb8:	00e8582a 	slt	t3,a3,t0
4740dfbc:	8e030004 	lw	v1,4(s0)
4740dfc0:	8e040008 	lw	a0,8(s0)
4740dfc4:	15600030 	bnez	t3,4740e088 <sys_set_rtc_date_time+0x150>
4740dfc8:	8e05000c 	lw	a1,12(s0)
4740dfcc:	afa70020 	sw	a3,32(sp)
4740dfd0:	3c084742 	lui	t0,0x4742
4740dfd4:	8d0785ac 	lw	a3,-31316(t0)
4740dfd8:	8fad0020 	lw	t5,32(sp)
4740dfdc:	00ed502a 	slt	t2,a3,t5
4740dfe0:	51400035 	beqzl	t2,4740e0b8 <sys_set_rtc_date_time+0x180>
4740dfe4:	afa60030 	sw	a2,48(sp)
4740dfe8:	251285ac 	addiu	s2,t0,-31316
4740dfec:	8e4e0010 	lw	t6,16(s2)
4740dff0:	8e510004 	lw	s1,4(s2)
4740dff4:	8e500008 	lw	s0,8(s2)
4740dff8:	8e4f000c 	lw	t7,12(s2)
4740dffc:	afa70020 	sw	a3,32(sp)
4740e000:	afb10024 	sw	s1,36(sp)
4740e004:	afb00028 	sw	s0,40(sp)
4740e008:	afaf002c 	sw	t7,44(sp)
4740e00c:	afae0030 	sw	t6,48(sp)
4740e010:	01202021 	move	a0,t1
4740e014:	24050006 	li	a1,6
4740e018:	0dd0424a 	jal	47410928 <ioctl>
4740e01c:	27a60020 	addiu	a2,sp,32
4740e020:	1040002e 	beqz	v0,4740e0dc <sys_set_rtc_date_time+0x1a4>
4740e024:	3c024741 	lui	v0,0x4741
4740e028:	0dd04202 	jal	47410808 <__errno>
4740e02c:	00000000 	nop
4740e030:	0dd041ff 	jal	474107fc <getpid>
4740e034:	00408021 	move	s0,v0
4740e038:	8e050000 	lw	a1,0(s0)
4740e03c:	3c1f4741 	lui	ra,0x4741
4740e040:	3c184741 	lui	t8,0x4741
4740e044:	3c044741 	lui	a0,0x4741
4740e048:	24190241 	li	t9,577
4740e04c:	27092638 	addiu	t1,t8,9784
4740e050:	24845ad0 	addiu	a0,a0,23248
4740e054:	00403021 	move	a2,v0
4740e058:	27e75a24 	addiu	a3,ra,23076
4740e05c:	afb90010 	sw	t9,16(sp)
4740e060:	0dd046c7 	jal	47411b1c <printf>
4740e064:	afa90014 	sw	t1,20(sp)
4740e068:	00001821 	move	v1,zero
4740e06c:	8fbf0054 	lw	ra,84(sp)
4740e070:	8fb20050 	lw	s2,80(sp)
4740e074:	8fb1004c 	lw	s1,76(sp)
4740e078:	8fb00048 	lw	s0,72(sp)
4740e07c:	00601021 	move	v0,v1
4740e080:	03e00008 	jr	ra
4740e084:	27bd0058 	addiu	sp,sp,88
4740e088:	afa80020 	sw	t0,32(sp)
4740e08c:	3c084742 	lui	t0,0x4742
4740e090:	8d0785ac 	lw	a3,-31316(t0)
4740e094:	8fad0020 	lw	t5,32(sp)
4740e098:	254c85c0 	addiu	t4,t2,-31296
4740e09c:	00ed502a 	slt	t2,a3,t5
4740e0a0:	8d860010 	lw	a2,16(t4)
4740e0a4:	8d830004 	lw	v1,4(t4)
4740e0a8:	8d840008 	lw	a0,8(t4)
4740e0ac:	1540ffce 	bnez	t2,4740dfe8 <sys_set_rtc_date_time+0xb0>
4740e0b0:	8d85000c 	lw	a1,12(t4)
4740e0b4:	afa60030 	sw	a2,48(sp)
4740e0b8:	afa5002c 	sw	a1,44(sp)
4740e0bc:	afa40028 	sw	a0,40(sp)
4740e0c0:	24050006 	li	a1,6
4740e0c4:	01202021 	move	a0,t1
4740e0c8:	27a60020 	addiu	a2,sp,32
4740e0cc:	0dd0424a 	jal	47410928 <ioctl>
4740e0d0:	afa30024 	sw	v1,36(sp)
4740e0d4:	1440ffd4 	bnez	v0,4740e028 <sys_set_rtc_date_time+0xf0>
4740e0d8:	3c024741 	lui	v0,0x4741
4740e0dc:	24525ac4 	addiu	s2,v0,23236
4740e0e0:	02402021 	move	a0,s2
4740e0e4:	0dd04250 	jal	47410940 <open>
4740e0e8:	24050002 	li	a1,2
4740e0ec:	0440002d 	bltz	v0,4740e1a4 <sys_set_rtc_date_time+0x26c>
4740e0f0:	00408821 	move	s1,v0
4740e0f4:	00402021 	move	a0,v0
4740e0f8:	24050005 	li	a1,5
4740e0fc:	0dd0424a 	jal	47410928 <ioctl>
4740e100:	00003021 	move	a2,zero
4740e104:	10400011 	beqz	v0,4740e14c <sys_set_rtc_date_time+0x214>
4740e108:	00000000 	nop
4740e10c:	0dd04202 	jal	47410808 <__errno>
4740e110:	00000000 	nop
4740e114:	0dd041ff 	jal	474107fc <getpid>
4740e118:	00409021 	move	s2,v0
4740e11c:	8e450000 	lw	a1,0(s2)
4740e120:	3c0f4741 	lui	t7,0x4741
4740e124:	3c0e4741 	lui	t6,0x4741
4740e128:	3c0a4741 	lui	t2,0x4741
4740e12c:	240d03ba 	li	t5,954
4740e130:	254c2650 	addiu	t4,t2,9808
4740e134:	25e45b10 	addiu	a0,t7,23312
4740e138:	00403021 	move	a2,v0
4740e13c:	25c75a24 	addiu	a3,t6,23076
4740e140:	afad0010 	sw	t5,16(sp)
4740e144:	0dd046c7 	jal	47411b1c <printf>
4740e148:	afac0014 	sw	t4,20(sp)
4740e14c:	0dd0422c 	jal	474108b0 <close>
4740e150:	02202021 	move	a0,s1
4740e154:	24030001 	li	v1,1
4740e158:	8fbf0054 	lw	ra,84(sp)
4740e15c:	8fb20050 	lw	s2,80(sp)
4740e160:	8fb1004c 	lw	s1,76(sp)
4740e164:	8fb00048 	lw	s0,72(sp)
4740e168:	00601021 	move	v0,v1
4740e16c:	03e00008 	jr	ra
4740e170:	27bd0058 	addiu	sp,sp,88
4740e174:	27a40034 	addiu	a0,sp,52
4740e178:	0dd0387c 	jal	4740e1f0 <sys_get_rtc_date_time>
4740e17c:	27a50020 	addiu	a1,sp,32
4740e180:	8e498e5c 	lw	t1,-29092(s2)
4740e184:	1520ff7f 	bnez	t1,4740df84 <sys_set_rtc_date_time+0x4c>
4740e188:	00000000 	nop
4740e18c:	0dd037a2 	jal	4740de88 <sys_open_rtc_dev>
4740e190:	00000000 	nop
4740e194:	1040ffb5 	beqz	v0,4740e06c <sys_set_rtc_date_time+0x134>
4740e198:	00001821 	move	v1,zero
4740e19c:	1000ff79 	b	4740df84 <sys_set_rtc_date_time+0x4c>
4740e1a0:	8e498e5c 	lw	t1,-29092(s2)
4740e1a4:	0dd04202 	jal	47410808 <__errno>
4740e1a8:	00000000 	nop
4740e1ac:	0dd041ff 	jal	474107fc <getpid>
4740e1b0:	00408821 	move	s1,v0
4740e1b4:	8e250000 	lw	a1,0(s1)
4740e1b8:	3c064741 	lui	a2,0x4741
4740e1bc:	3c084741 	lui	t0,0x4741
4740e1c0:	3c074741 	lui	a3,0x4741
4740e1c4:	25032650 	addiu	v1,t0,9808
4740e1c8:	24c45b48 	addiu	a0,a2,23368
4740e1cc:	240b03b4 	li	t3,948
4740e1d0:	00403021 	move	a2,v0
4740e1d4:	24e75a24 	addiu	a3,a3,23076
4740e1d8:	afa30014 	sw	v1,20(sp)
4740e1dc:	afab0010 	sw	t3,16(sp)
4740e1e0:	0dd046c7 	jal	47411b1c <printf>
4740e1e4:	afb20018 	sw	s2,24(sp)
4740e1e8:	1000ffdb 	b	4740e158 <sys_set_rtc_date_time+0x220>
4740e1ec:	24030001 	li	v1,1

4740e1f0 <sys_get_rtc_date_time>:
4740e1f0:	27bdffb0 	addiu	sp,sp,-80
4740e1f4:	00851025 	or	v0,a0,a1
4740e1f8:	afb20048 	sw	s2,72(sp)
4740e1fc:	afb10044 	sw	s1,68(sp)
4740e200:	afbf004c 	sw	ra,76(sp)
4740e204:	afb00040 	sw	s0,64(sp)
4740e208:	00809021 	move	s2,a0
4740e20c:	00a08821 	move	s1,a1
4740e210:	10400026 	beqz	v0,4740e2ac <sys_get_rtc_date_time+0xbc>
4740e214:	00001821 	move	v1,zero
4740e218:	3c104742 	lui	s0,0x4742
4740e21c:	8e048e5c 	lw	a0,-29092(s0)
4740e220:	10800029 	beqz	a0,4740e2c8 <sys_get_rtc_date_time+0xd8>
4740e224:	24050002 	li	a1,2
4740e228:	0dd0424a 	jal	47410928 <ioctl>
4740e22c:	27a60018 	addiu	a2,sp,24
4740e230:	1440002f 	bnez	v0,4740e2f0 <sys_get_rtc_date_time+0x100>
4740e234:	3c104742 	lui	s0,0x4742
4740e238:	8fa40018 	lw	a0,24(sp)
4740e23c:	8e0985c0 	lw	t1,-31296(s0)
4740e240:	0089282a 	slt	a1,a0,t1
4740e244:	14a00042 	bnez	a1,4740e350 <sys_get_rtc_date_time+0x160>
4740e248:	260d85c0 	addiu	t5,s0,-31296
4740e24c:	3c184742 	lui	t8,0x4742
4740e250:	8f0f85ac 	lw	t7,-31316(t8)
4740e254:	01e4702a 	slt	t6,t7,a0
4740e258:	15c0004b 	bnez	t6,4740e388 <sys_get_rtc_date_time+0x198>
4740e25c:	260285c0 	addiu	v0,s0,-31296
4740e260:	12400006 	beqz	s2,4740e27c <sys_get_rtc_date_time+0x8c>
4740e264:	8fa70030 	lw	a3,48(sp)
4740e268:	8fa40034 	lw	a0,52(sp)
4740e26c:	8fb0002c 	lw	s0,44(sp)
4740e270:	ae440008 	sw	a0,8(s2)
4740e274:	ae500000 	sw	s0,0(s2)
4740e278:	ae470004 	sw	a3,4(s2)
4740e27c:	1220000a 	beqz	s1,4740e2a8 <sys_get_rtc_date_time+0xb8>
4740e280:	8faa001c 	lw	t2,28(sp)
4740e284:	8fa50020 	lw	a1,32(sp)
4740e288:	8fb20024 	lw	s2,36(sp)
4740e28c:	8fab0028 	lw	t3,40(sp)
4740e290:	8fa60018 	lw	a2,24(sp)
4740e294:	ae2b0010 	sw	t3,16(s1)
4740e298:	ae260000 	sw	a2,0(s1)
4740e29c:	ae2a0004 	sw	t2,4(s1)
4740e2a0:	ae250008 	sw	a1,8(s1)
4740e2a4:	ae32000c 	sw	s2,12(s1)
4740e2a8:	24030001 	li	v1,1
4740e2ac:	8fbf004c 	lw	ra,76(sp)
4740e2b0:	8fb20048 	lw	s2,72(sp)
4740e2b4:	8fb10044 	lw	s1,68(sp)
4740e2b8:	8fb00040 	lw	s0,64(sp)
4740e2bc:	00601021 	move	v0,v1
4740e2c0:	03e00008 	jr	ra
4740e2c4:	27bd0050 	addiu	sp,sp,80
4740e2c8:	0dd037a2 	jal	4740de88 <sys_open_rtc_dev>
4740e2cc:	00000000 	nop
4740e2d0:	1040fff6 	beqz	v0,4740e2ac <sys_get_rtc_date_time+0xbc>
4740e2d4:	00001821 	move	v1,zero
4740e2d8:	8e048e5c 	lw	a0,-29092(s0)
4740e2dc:	24050002 	li	a1,2
4740e2e0:	0dd0424a 	jal	47410928 <ioctl>
4740e2e4:	27a60018 	addiu	a2,sp,24
4740e2e8:	1040ffd3 	beqz	v0,4740e238 <sys_get_rtc_date_time+0x48>
4740e2ec:	3c104742 	lui	s0,0x4742
4740e2f0:	0dd04202 	jal	47410808 <__errno>
4740e2f4:	00000000 	nop
4740e2f8:	0dd041ff 	jal	474107fc <getpid>
4740e2fc:	00408021 	move	s0,v0
4740e300:	8e050000 	lw	a1,0(s0)
4740e304:	3c084741 	lui	t0,0x4741
4740e308:	3c044741 	lui	a0,0x4741
4740e30c:	3c074741 	lui	a3,0x4741
4740e310:	25032660 	addiu	v1,t0,9824
4740e314:	2409025d 	li	t1,605
4740e318:	24845b7c 	addiu	a0,a0,23420
4740e31c:	00403021 	move	a2,v0
4740e320:	24e75a24 	addiu	a3,a3,23076
4740e324:	afa30014 	sw	v1,20(sp)
4740e328:	0dd046c7 	jal	47411b1c <printf>
4740e32c:	afa90010 	sw	t1,16(sp)
4740e330:	00001821 	move	v1,zero
4740e334:	8fbf004c 	lw	ra,76(sp)
4740e338:	8fb20048 	lw	s2,72(sp)
4740e33c:	8fb10044 	lw	s1,68(sp)
4740e340:	8fb00040 	lw	s0,64(sp)
4740e344:	00601021 	move	v0,v1
4740e348:	03e00008 	jr	ra
4740e34c:	27bd0050 	addiu	sp,sp,80
4740e350:	8daa0010 	lw	t2,16(t5)
4740e354:	8dac0004 	lw	t4,4(t5)
4740e358:	8da60008 	lw	a2,8(t5)
4740e35c:	8dab000c 	lw	t3,12(t5)
4740e360:	27a4002c 	addiu	a0,sp,44
4740e364:	27a50018 	addiu	a1,sp,24
4740e368:	afa90018 	sw	t1,24(sp)
4740e36c:	afac001c 	sw	t4,28(sp)
4740e370:	afa60020 	sw	a2,32(sp)
4740e374:	afab0024 	sw	t3,36(sp)
4740e378:	0dd037ce 	jal	4740df38 <sys_set_rtc_date_time>
4740e37c:	afaa0028 	sw	t2,40(sp)
4740e380:	1000ffb2 	b	4740e24c <sys_get_rtc_date_time+0x5c>
4740e384:	8fa40018 	lw	a0,24(sp)
4740e388:	8c590010 	lw	t9,16(v0)
4740e38c:	8e0385c0 	lw	v1,-31296(s0)
4740e390:	8c490004 	lw	t1,4(v0)
4740e394:	8c480008 	lw	t0,8(v0)
4740e398:	8c5f000c 	lw	ra,12(v0)
4740e39c:	27a4002c 	addiu	a0,sp,44
4740e3a0:	27a50018 	addiu	a1,sp,24
4740e3a4:	afa30018 	sw	v1,24(sp)
4740e3a8:	afa9001c 	sw	t1,28(sp)
4740e3ac:	afa80020 	sw	t0,32(sp)
4740e3b0:	afbf0024 	sw	ra,36(sp)
4740e3b4:	0dd037ce 	jal	4740df38 <sys_set_rtc_date_time>
4740e3b8:	afb90028 	sw	t9,40(sp)
4740e3bc:	1000ffa8 	b	4740e260 <sys_get_rtc_date_time+0x70>
4740e3c0:	00000000 	nop

4740e3c4 <sys_set_rtc_drm_date_time>:
4740e3c4:	27bdffb0 	addiu	sp,sp,-80
4740e3c8:	00851025 	or	v0,a0,a1
4740e3cc:	afb10044 	sw	s1,68(sp)
4740e3d0:	afb00040 	sw	s0,64(sp)
4740e3d4:	afbf004c 	sw	ra,76(sp)
4740e3d8:	afb20048 	sw	s2,72(sp)
4740e3dc:	00808821 	move	s1,a0
4740e3e0:	00a08021 	move	s0,a1
4740e3e4:	afa00038 	sw	zero,56(sp)
4740e3e8:	10400023 	beqz	v0,4740e478 <sys_set_rtc_drm_date_time+0xb4>
4740e3ec:	00001821 	move	v1,zero
4740e3f0:	3c124742 	lui	s2,0x4742
4740e3f4:	8e448e5c 	lw	a0,-29092(s2)
4740e3f8:	10800026 	beqz	a0,4740e494 <sys_set_rtc_drm_date_time+0xd0>
4740e3fc:	24050003 	li	a1,3
4740e400:	0dd0424a 	jal	47410928 <ioctl>
4740e404:	27a60018 	addiu	a2,sp,24
4740e408:	1440002c 	bnez	v0,4740e4bc <sys_set_rtc_drm_date_time+0xf8>
4740e40c:	00000000 	nop
4740e410:	12200007 	beqz	s1,4740e430 <sys_set_rtc_drm_date_time+0x6c>
4740e414:	00000000 	nop
4740e418:	8e250008 	lw	a1,8(s1)
4740e41c:	8e230000 	lw	v1,0(s1)
4740e420:	8e260004 	lw	a2,4(s1)
4740e424:	afa3002c 	sw	v1,44(sp)
4740e428:	afa60030 	sw	a2,48(sp)
4740e42c:	afa50034 	sw	a1,52(sp)
4740e430:	1200000b 	beqz	s0,4740e460 <sys_set_rtc_drm_date_time+0x9c>
4740e434:	3c0d4742 	lui	t5,0x4742
4740e438:	8e080010 	lw	t0,16(s0)
4740e43c:	8e0c0000 	lw	t4,0(s0)
4740e440:	8e0b0004 	lw	t3,4(s0)
4740e444:	8e0a0008 	lw	t2,8(s0)
4740e448:	8e09000c 	lw	t1,12(s0)
4740e44c:	afac0018 	sw	t4,24(sp)
4740e450:	afab001c 	sw	t3,28(sp)
4740e454:	afaa0020 	sw	t2,32(sp)
4740e458:	afa90024 	sw	t1,36(sp)
4740e45c:	afa80028 	sw	t0,40(sp)
4740e460:	8da48e5c 	lw	a0,-29092(t5)
4740e464:	24050004 	li	a1,4
4740e468:	0dd0424a 	jal	47410928 <ioctl>
4740e46c:	27a60018 	addiu	a2,sp,24
4740e470:	1440001e 	bnez	v0,4740e4ec <sys_set_rtc_drm_date_time+0x128>
4740e474:	24030001 	li	v1,1
4740e478:	8fbf004c 	lw	ra,76(sp)
4740e47c:	8fb20048 	lw	s2,72(sp)
4740e480:	8fb10044 	lw	s1,68(sp)
4740e484:	8fb00040 	lw	s0,64(sp)
4740e488:	00601021 	move	v0,v1
4740e48c:	03e00008 	jr	ra
4740e490:	27bd0050 	addiu	sp,sp,80
4740e494:	0dd037a2 	jal	4740de88 <sys_open_rtc_dev>
4740e498:	00000000 	nop
4740e49c:	1040fff6 	beqz	v0,4740e478 <sys_set_rtc_drm_date_time+0xb4>
4740e4a0:	00001821 	move	v1,zero
4740e4a4:	8e448e5c 	lw	a0,-29092(s2)
4740e4a8:	24050003 	li	a1,3
4740e4ac:	0dd0424a 	jal	47410928 <ioctl>
4740e4b0:	27a60018 	addiu	a2,sp,24
4740e4b4:	1040ffd6 	beqz	v0,4740e410 <sys_set_rtc_drm_date_time+0x4c>
4740e4b8:	00000000 	nop
4740e4bc:	0dd04202 	jal	47410808 <__errno>
4740e4c0:	00000000 	nop
4740e4c4:	0dd041ff 	jal	474107fc <getpid>
4740e4c8:	00408021 	move	s0,v0
4740e4cc:	3c044741 	lui	a0,0x4741
4740e4d0:	3c074741 	lui	a3,0x4741
4740e4d4:	8e050000 	lw	a1,0(s0)
4740e4d8:	24845bc0 	addiu	a0,a0,23488
4740e4dc:	00403021 	move	a2,v0
4740e4e0:	24e75a24 	addiu	a3,a3,23076
4740e4e4:	1000000c 	b	4740e518 <sys_set_rtc_drm_date_time+0x154>
4740e4e8:	24030290 	li	v1,656
4740e4ec:	0dd04202 	jal	47410808 <__errno>
4740e4f0:	00000000 	nop
4740e4f4:	0dd041ff 	jal	474107fc <getpid>
4740e4f8:	00408821 	move	s1,v0
4740e4fc:	3c0f4741 	lui	t7,0x4741
4740e500:	3c0e4741 	lui	t6,0x4741
4740e504:	8e250000 	lw	a1,0(s1)
4740e508:	25e45c08 	addiu	a0,t7,23560
4740e50c:	00403021 	move	a2,v0
4740e510:	25c75a24 	addiu	a3,t6,23076
4740e514:	240302a1 	li	v1,673
4740e518:	3c184741 	lui	t8,0x4741
4740e51c:	27122678 	addiu	s2,t8,9848
4740e520:	afa30010 	sw	v1,16(sp)
4740e524:	0dd046c7 	jal	47411b1c <printf>
4740e528:	afb20014 	sw	s2,20(sp)
4740e52c:	00001821 	move	v1,zero
4740e530:	8fbf004c 	lw	ra,76(sp)
4740e534:	8fb20048 	lw	s2,72(sp)
4740e538:	8fb10044 	lw	s1,68(sp)
4740e53c:	8fb00040 	lw	s0,64(sp)
4740e540:	00601021 	move	v0,v1
4740e544:	03e00008 	jr	ra
4740e548:	27bd0050 	addiu	sp,sp,80

4740e54c <sys_get_rtc_drm_date_time>:
4740e54c:	27bdffb0 	addiu	sp,sp,-80
4740e550:	00851025 	or	v0,a0,a1
4740e554:	afb10044 	sw	s1,68(sp)
4740e558:	afb00040 	sw	s0,64(sp)
4740e55c:	afbf004c 	sw	ra,76(sp)
4740e560:	afb20048 	sw	s2,72(sp)
4740e564:	00808821 	move	s1,a0
4740e568:	00a08021 	move	s0,a1
4740e56c:	1040001c 	beqz	v0,4740e5e0 <sys_get_rtc_drm_date_time+0x94>
4740e570:	00001821 	move	v1,zero
4740e574:	3c124742 	lui	s2,0x4742
4740e578:	8e448e5c 	lw	a0,-29092(s2)
4740e57c:	1080001f 	beqz	a0,4740e5fc <sys_get_rtc_drm_date_time+0xb0>
4740e580:	24050003 	li	a1,3
4740e584:	0dd0424a 	jal	47410928 <ioctl>
4740e588:	27a60018 	addiu	a2,sp,24
4740e58c:	14400025 	bnez	v0,4740e624 <sys_get_rtc_drm_date_time+0xd8>
4740e590:	00000000 	nop
4740e594:	12200006 	beqz	s1,4740e5b0 <sys_get_rtc_drm_date_time+0x64>
4740e598:	8fa50030 	lw	a1,48(sp)
4740e59c:	8fa60034 	lw	a2,52(sp)
4740e5a0:	8faa002c 	lw	t2,44(sp)
4740e5a4:	ae260008 	sw	a2,8(s1)
4740e5a8:	ae2a0000 	sw	t2,0(s1)
4740e5ac:	ae250004 	sw	a1,4(s1)
4740e5b0:	1200000a 	beqz	s0,4740e5dc <sys_get_rtc_drm_date_time+0x90>
4740e5b4:	8fad001c 	lw	t5,28(sp)
4740e5b8:	8fac0020 	lw	t4,32(sp)
4740e5bc:	8fab0024 	lw	t3,36(sp)
4740e5c0:	8fae0028 	lw	t6,40(sp)
4740e5c4:	8faf0018 	lw	t7,24(sp)
4740e5c8:	ae0e0010 	sw	t6,16(s0)
4740e5cc:	ae0f0000 	sw	t7,0(s0)
4740e5d0:	ae0d0004 	sw	t5,4(s0)
4740e5d4:	ae0c0008 	sw	t4,8(s0)
4740e5d8:	ae0b000c 	sw	t3,12(s0)
4740e5dc:	24030001 	li	v1,1
4740e5e0:	8fbf004c 	lw	ra,76(sp)
4740e5e4:	8fb20048 	lw	s2,72(sp)
4740e5e8:	8fb10044 	lw	s1,68(sp)
4740e5ec:	8fb00040 	lw	s0,64(sp)
4740e5f0:	00601021 	move	v0,v1
4740e5f4:	03e00008 	jr	ra
4740e5f8:	27bd0050 	addiu	sp,sp,80
4740e5fc:	0dd037a2 	jal	4740de88 <sys_open_rtc_dev>
4740e600:	00000000 	nop
4740e604:	1040fff6 	beqz	v0,4740e5e0 <sys_get_rtc_drm_date_time+0x94>
4740e608:	00001821 	move	v1,zero
4740e60c:	8e448e5c 	lw	a0,-29092(s2)
4740e610:	24050003 	li	a1,3
4740e614:	0dd0424a 	jal	47410928 <ioctl>
4740e618:	27a60018 	addiu	a2,sp,24
4740e61c:	1040ffdd 	beqz	v0,4740e594 <sys_get_rtc_drm_date_time+0x48>
4740e620:	00000000 	nop
4740e624:	0dd04202 	jal	47410808 <__errno>
4740e628:	00000000 	nop
4740e62c:	0dd041ff 	jal	474107fc <getpid>
4740e630:	00408021 	move	s0,v0
4740e634:	8e050000 	lw	a1,0(s0)
4740e638:	3c084741 	lui	t0,0x4741
4740e63c:	3c044741 	lui	a0,0x4741
4740e640:	3c074741 	lui	a3,0x4741
4740e644:	25032694 	addiu	v1,t0,9876
4740e648:	240902bc 	li	t1,700
4740e64c:	24845bc0 	addiu	a0,a0,23488
4740e650:	00403021 	move	a2,v0
4740e654:	24e75a24 	addiu	a3,a3,23076
4740e658:	afa30014 	sw	v1,20(sp)
4740e65c:	0dd046c7 	jal	47411b1c <printf>
4740e660:	afa90010 	sw	t1,16(sp)
4740e664:	00001821 	move	v1,zero
4740e668:	8fbf004c 	lw	ra,76(sp)
4740e66c:	8fb20048 	lw	s2,72(sp)
4740e670:	8fb10044 	lw	s1,68(sp)
4740e674:	8fb00040 	lw	s0,64(sp)
4740e678:	00601021 	move	v0,v1
4740e67c:	03e00008 	jr	ra
4740e680:	27bd0050 	addiu	sp,sp,80

4740e684 <sys_rtc_change_to_stdsec>:
4740e684:	2c820001 	sltiu	v0,a0,1
4740e688:	2ca50001 	sltiu	a1,a1,1
4740e68c:	27bdffb0 	addiu	sp,sp,-80
4740e690:	00452025 	or	a0,v0,a1
4740e694:	afb10044 	sw	s1,68(sp)
4740e698:	afbf0048 	sw	ra,72(sp)
4740e69c:	afb00040 	sw	s0,64(sp)
4740e6a0:	00001821 	move	v1,zero
4740e6a4:	14800012 	bnez	a0,4740e6f0 <sys_rtc_change_to_stdsec+0x6c>
4740e6a8:	00c08821 	move	s1,a2
4740e6ac:	10c00010 	beqz	a2,4740e6f0 <sys_rtc_change_to_stdsec+0x6c>
4740e6b0:	3c104742 	lui	s0,0x4742
4740e6b4:	8e048e5c 	lw	a0,-29092(s0)
4740e6b8:	14800007 	bnez	a0,4740e6d8 <sys_rtc_change_to_stdsec+0x54>
4740e6bc:	27a60018 	addiu	a2,sp,24
4740e6c0:	0dd037a2 	jal	4740de88 <sys_open_rtc_dev>
4740e6c4:	00000000 	nop
4740e6c8:	10400009 	beqz	v0,4740e6f0 <sys_rtc_change_to_stdsec+0x6c>
4740e6cc:	00001821 	move	v1,zero
4740e6d0:	8e048e5c 	lw	a0,-29092(s0)
4740e6d4:	27a60018 	addiu	a2,sp,24
4740e6d8:	0dd0424a 	jal	47410928 <ioctl>
4740e6dc:	24050005 	li	a1,5
4740e6e0:	14400009 	bnez	v0,4740e708 <sys_rtc_change_to_stdsec+0x84>
4740e6e4:	8faa0038 	lw	t2,56(sp)
4740e6e8:	24030001 	li	v1,1
4740e6ec:	ae2a0000 	sw	t2,0(s1)
4740e6f0:	8fbf0048 	lw	ra,72(sp)
4740e6f4:	8fb10044 	lw	s1,68(sp)
4740e6f8:	8fb00040 	lw	s0,64(sp)
4740e6fc:	00601021 	move	v0,v1
4740e700:	03e00008 	jr	ra
4740e704:	27bd0050 	addiu	sp,sp,80
4740e708:	0dd04202 	jal	47410808 <__errno>
4740e70c:	00000000 	nop
4740e710:	0dd041ff 	jal	474107fc <getpid>
4740e714:	00408021 	move	s0,v0
4740e718:	8e050000 	lw	a1,0(s0)
4740e71c:	3c064741 	lui	a2,0x4741
4740e720:	3c084741 	lui	t0,0x4741
4740e724:	3c074741 	lui	a3,0x4741
4740e728:	250326b0 	addiu	v1,t0,9904
4740e72c:	24c45c50 	addiu	a0,a2,23632
4740e730:	240902e2 	li	t1,738
4740e734:	00403021 	move	a2,v0
4740e738:	24e75a24 	addiu	a3,a3,23076
4740e73c:	afa30014 	sw	v1,20(sp)
4740e740:	0dd046c7 	jal	47411b1c <printf>
4740e744:	afa90010 	sw	t1,16(sp)
4740e748:	1000ffe9 	b	4740e6f0 <sys_rtc_change_to_stdsec+0x6c>
4740e74c:	00001821 	move	v1,zero

4740e750 <sys_close_rtc_dev>:
4740e750:	27bdffd8 	addiu	sp,sp,-40
4740e754:	afb00020 	sw	s0,32(sp)
4740e758:	afbf0024 	sw	ra,36(sp)
4740e75c:	3c104742 	lui	s0,0x4742
4740e760:	8e028e5c 	lw	v0,-29092(s0)
4740e764:	00001821 	move	v1,zero
4740e768:	14400006 	bnez	v0,4740e784 <sys_close_rtc_dev+0x34>
4740e76c:	00402021 	move	a0,v0
4740e770:	8fbf0024 	lw	ra,36(sp)
4740e774:	8fb00020 	lw	s0,32(sp)
4740e778:	00601021 	move	v0,v1
4740e77c:	03e00008 	jr	ra
4740e780:	27bd0028 	addiu	sp,sp,40
4740e784:	0dd0422c 	jal	474108b0 <close>
4740e788:	00000000 	nop
4740e78c:	04400007 	bltz	v0,4740e7ac <sys_close_rtc_dev+0x5c>
4740e790:	8fbf0024 	lw	ra,36(sp)
4740e794:	ae008e5c 	sw	zero,-29092(s0)
4740e798:	24030001 	li	v1,1
4740e79c:	8fb00020 	lw	s0,32(sp)
4740e7a0:	00601021 	move	v0,v1
4740e7a4:	03e00008 	jr	ra
4740e7a8:	27bd0028 	addiu	sp,sp,40
4740e7ac:	0dd04202 	jal	47410808 <__errno>
4740e7b0:	00000000 	nop
4740e7b4:	0dd041ff 	jal	474107fc <getpid>
4740e7b8:	00408021 	move	s0,v0
4740e7bc:	8e050000 	lw	a1,0(s0)
4740e7c0:	3c0a4741 	lui	t2,0x4741
4740e7c4:	3c084741 	lui	t0,0x4741
4740e7c8:	3c044741 	lui	a0,0x4741
4740e7cc:	3c074741 	lui	a3,0x4741
4740e7d0:	25035ab8 	addiu	v1,t0,23224
4740e7d4:	240b030f 	li	t3,783
4740e7d8:	254926cc 	addiu	t1,t2,9932
4740e7dc:	248447e0 	addiu	a0,a0,18400
4740e7e0:	00403021 	move	a2,v0
4740e7e4:	24e75a24 	addiu	a3,a3,23076
4740e7e8:	afa30018 	sw	v1,24(sp)
4740e7ec:	afab0010 	sw	t3,16(sp)
4740e7f0:	0dd046c7 	jal	47411b1c <printf>
4740e7f4:	afa90014 	sw	t1,20(sp)
4740e7f8:	1000ffdd 	b	4740e770 <sys_close_rtc_dev+0x20>
4740e7fc:	00001821 	move	v1,zero

4740e800 <sys_set_key_tone_enable>:
4740e800:	27bdfbe0 	addiu	sp,sp,-1056
4740e804:	afa40420 	sw	a0,1056(sp)
4740e808:	00002821 	move	a1,zero
4740e80c:	27a40010 	addiu	a0,sp,16
4740e810:	afbf0418 	sw	ra,1048(sp)
4740e814:	0dd045f0 	jal	474117c0 <memset>
4740e818:	24060408 	li	a2,1032
4740e81c:	27a40014 	addiu	a0,sp,20
4740e820:	27a50420 	addiu	a1,sp,1056
4740e824:	24060004 	li	a2,4
4740e828:	24020fa2 	li	v0,4002
4740e82c:	0dd04570 	jal	474115c0 <memcpy>
4740e830:	afa20010 	sw	v0,16(sp)
4740e834:	3c044741 	lui	a0,0x4741
4740e838:	27a50010 	addiu	a1,sp,16
4740e83c:	0dd018b8 	jal	474062e0 <send_async_msg>
4740e840:	24844680 	addiu	a0,a0,18048
4740e844:	8fbf0418 	lw	ra,1048(sp)
4740e848:	03e00008 	jr	ra
4740e84c:	27bd0420 	addiu	sp,sp,1056

4740e850 <sys_enable_sys_evt_detect>:
4740e850:	27bdf7c0 	addiu	sp,sp,-2112
4740e854:	afb10834 	sw	s1,2100(sp)
4740e858:	27b10020 	addiu	s1,sp,32
4740e85c:	afb00830 	sw	s0,2096(sp)
4740e860:	afa40840 	sw	a0,2112(sp)
4740e864:	00002821 	move	a1,zero
4740e868:	02202021 	move	a0,s1
4740e86c:	24060408 	li	a2,1032
4740e870:	afbf0838 	sw	ra,2104(sp)
4740e874:	0dd045f0 	jal	474117c0 <memset>
4740e878:	27b00428 	addiu	s0,sp,1064
4740e87c:	02002021 	move	a0,s0
4740e880:	00002821 	move	a1,zero
4740e884:	0dd045f0 	jal	474117c0 <memset>
4740e888:	24060404 	li	a2,1028
4740e88c:	24030fa8 	li	v1,4008
4740e890:	27a40024 	addiu	a0,sp,36
4740e894:	27a50840 	addiu	a1,sp,2112
4740e898:	24060004 	li	a2,4
4740e89c:	0dd04570 	jal	474115c0 <memcpy>
4740e8a0:	afa30020 	sw	v1,32(sp)
4740e8a4:	3c044741 	lui	a0,0x4741
4740e8a8:	02202821 	move	a1,s1
4740e8ac:	24844680 	addiu	a0,a0,18048
4740e8b0:	02003021 	move	a2,s0
4740e8b4:	0dd01795 	jal	47405e54 <send_sync_msg>
4740e8b8:	00003821 	move	a3,zero
4740e8bc:	8fa20428 	lw	v0,1064(sp)
4740e8c0:	24110001 	li	s1,1
4740e8c4:	10510019 	beq	v0,s1,4740e92c <sys_enable_sys_evt_detect+0xdc>
4740e8c8:	24030001 	li	v1,1
4740e8cc:	0dd04202 	jal	47410808 <__errno>
4740e8d0:	00000000 	nop
4740e8d4:	0dd041ff 	jal	474107fc <getpid>
4740e8d8:	00408021 	move	s0,v0
4740e8dc:	3c0c4741 	lui	t4,0x4741
4740e8e0:	8fa80840 	lw	t0,2112(sp)
4740e8e4:	240d033e 	li	t5,830
4740e8e8:	258b26e0 	addiu	t3,t4,9952
4740e8ec:	3c0a4741 	lui	t2,0x4741
4740e8f0:	3c094741 	lui	t1,0x4741
4740e8f4:	3c074741 	lui	a3,0x4741
4740e8f8:	8e050000 	lw	a1,0(s0)
4740e8fc:	00403021 	move	a2,v0
4740e900:	afad0010 	sw	t5,16(sp)
4740e904:	afab0014 	sw	t3,20(sp)
4740e908:	25435c98 	addiu	v1,t2,23704
4740e90c:	25245ca0 	addiu	a0,t1,23712
4740e910:	11110003 	beq	t0,s1,4740e920 <sys_enable_sys_evt_detect+0xd0>
4740e914:	24e75a24 	addiu	a3,a3,23076
4740e918:	3c0e4741 	lui	t6,0x4741
4740e91c:	25c35ce4 	addiu	v1,t6,23780
4740e920:	0dd046c7 	jal	47411b1c <printf>
4740e924:	afa30018 	sw	v1,24(sp)
4740e928:	00001821 	move	v1,zero
4740e92c:	8fbf0838 	lw	ra,2104(sp)
4740e930:	8fb10834 	lw	s1,2100(sp)
4740e934:	8fb00830 	lw	s0,2096(sp)
4740e938:	00601021 	move	v0,v1
4740e93c:	03e00008 	jr	ra
4740e940:	27bd0840 	addiu	sp,sp,2112

4740e944 <sys_forbid_shortcut_key>:
4740e944:	27bdf7c0 	addiu	sp,sp,-2112
4740e948:	afb10834 	sw	s1,2100(sp)
4740e94c:	afb00830 	sw	s0,2096(sp)
4740e950:	00002821 	move	a1,zero
4740e954:	00808021 	move	s0,a0
4740e958:	24060408 	li	a2,1032
4740e95c:	27a40018 	addiu	a0,sp,24
4740e960:	afbf0838 	sw	ra,2104(sp)
4740e964:	0dd045f0 	jal	474117c0 <memset>
4740e968:	27b10420 	addiu	s1,sp,1056
4740e96c:	02202021 	move	a0,s1
4740e970:	00002821 	move	a1,zero
4740e974:	0dd045f0 	jal	474117c0 <memset>
4740e978:	24060404 	li	a2,1028
4740e97c:	2e020001 	sltiu	v0,s0,1
4740e980:	24030001 	li	v1,1
4740e984:	24040069 	li	a0,105
4740e988:	1203002c 	beq	s0,v1,4740ea3c <sys_forbid_shortcut_key+0xf8>
4740e98c:	afa20828 	sw	v0,2088(sp)
4740e990:	0dd019f3 	jal	474067cc <unfilter_msg>
4740e994:	24040069 	li	a0,105
4740e998:	0dd0196d 	jal	474065b4 <release_msg>
4740e99c:	24040069 	li	a0,105
4740e9a0:	24070fc6 	li	a3,4038
4740e9a4:	27a4001c 	addiu	a0,sp,28
4740e9a8:	27a50828 	addiu	a1,sp,2088
4740e9ac:	24060004 	li	a2,4
4740e9b0:	0dd04570 	jal	474115c0 <memcpy>
4740e9b4:	afa70018 	sw	a3,24(sp)
4740e9b8:	3c044741 	lui	a0,0x4741
4740e9bc:	24844680 	addiu	a0,a0,18048
4740e9c0:	02203021 	move	a2,s1
4740e9c4:	27a50018 	addiu	a1,sp,24
4740e9c8:	0dd01795 	jal	47405e54 <send_sync_msg>
4740e9cc:	00003821 	move	a3,zero
4740e9d0:	8fa60420 	lw	a2,1056(sp)
4740e9d4:	24050001 	li	a1,1
4740e9d8:	10c50012 	beq	a2,a1,4740ea24 <sys_forbid_shortcut_key+0xe0>
4740e9dc:	24040001 	li	a0,1
4740e9e0:	0dd04202 	jal	47410808 <__errno>
4740e9e4:	00000000 	nop
4740e9e8:	0dd041ff 	jal	474107fc <getpid>
4740e9ec:	00408821 	move	s1,v0
4740e9f0:	8e250000 	lw	a1,0(s1)
4740e9f4:	3c0c4741 	lui	t4,0x4741
4740e9f8:	3c0b4741 	lui	t3,0x4741
4740e9fc:	3c094741 	lui	t1,0x4741
4740ea00:	25845cec 	addiu	a0,t4,23788
4740ea04:	240a035e 	li	t2,862
4740ea08:	252826fc 	addiu	t0,t1,9980
4740ea0c:	00403021 	move	a2,v0
4740ea10:	25675a24 	addiu	a3,t3,23076
4740ea14:	afaa0010 	sw	t2,16(sp)
4740ea18:	0dd046c7 	jal	47411b1c <printf>
4740ea1c:	afa80014 	sw	t0,20(sp)
4740ea20:	00002021 	move	a0,zero
4740ea24:	8fbf0838 	lw	ra,2104(sp)
4740ea28:	8fb10834 	lw	s1,2100(sp)
4740ea2c:	8fb00830 	lw	s0,2096(sp)
4740ea30:	00801021 	move	v0,a0
4740ea34:	03e00008 	jr	ra
4740ea38:	27bd0840 	addiu	sp,sp,2112
4740ea3c:	0dd019b2 	jal	474066c8 <grab_msg>
4740ea40:	00000000 	nop
4740ea44:	0dd01a2d 	jal	474068b4 <filter_msg>
4740ea48:	24040069 	li	a0,105
4740ea4c:	1000ffd5 	b	4740e9a4 <sys_forbid_shortcut_key+0x60>
4740ea50:	24070fc6 	li	a3,4038

4740ea54 <sys_forbid_key_mapping>:
4740ea54:	27bdf7c0 	addiu	sp,sp,-2112
4740ea58:	afb20838 	sw	s2,2104(sp)
4740ea5c:	27b20018 	addiu	s2,sp,24
4740ea60:	afb10834 	sw	s1,2100(sp)
4740ea64:	afb00830 	sw	s0,2096(sp)
4740ea68:	00002821 	move	a1,zero
4740ea6c:	00808021 	move	s0,a0
4740ea70:	24060408 	li	a2,1032
4740ea74:	02402021 	move	a0,s2
4740ea78:	afbf083c 	sw	ra,2108(sp)
4740ea7c:	0dd045f0 	jal	474117c0 <memset>
4740ea80:	27b10420 	addiu	s1,sp,1056
4740ea84:	02202021 	move	a0,s1
4740ea88:	00002821 	move	a1,zero
4740ea8c:	0dd045f0 	jal	474117c0 <memset>
4740ea90:	24060404 	li	a2,1028
4740ea94:	2e100001 	sltiu	s0,s0,1
4740ea98:	24070fcb 	li	a3,4043
4740ea9c:	27a4001c 	addiu	a0,sp,28
4740eaa0:	27a50828 	addiu	a1,sp,2088
4740eaa4:	24060004 	li	a2,4
4740eaa8:	afa70018 	sw	a3,24(sp)
4740eaac:	0dd04570 	jal	474115c0 <memcpy>
4740eab0:	afb00828 	sw	s0,2088(sp)
4740eab4:	3c044741 	lui	a0,0x4741
4740eab8:	24844680 	addiu	a0,a0,18048
4740eabc:	02402821 	move	a1,s2
4740eac0:	02203021 	move	a2,s1
4740eac4:	0dd01795 	jal	47405e54 <send_sync_msg>
4740eac8:	00003821 	move	a3,zero
4740eacc:	8fa30420 	lw	v1,1056(sp)
4740ead0:	24020001 	li	v0,1
4740ead4:	10620012 	beq	v1,v0,4740eb20 <sys_forbid_key_mapping+0xcc>
4740ead8:	24040001 	li	a0,1
4740eadc:	0dd04202 	jal	47410808 <__errno>
4740eae0:	00000000 	nop
4740eae4:	0dd041ff 	jal	474107fc <getpid>
4740eae8:	00408821 	move	s1,v0
4740eaec:	8e250000 	lw	a1,0(s1)
4740eaf0:	3c064741 	lui	a2,0x4741
4740eaf4:	3c0b4741 	lui	t3,0x4741
4740eaf8:	3c094741 	lui	t1,0x4741
4740eafc:	24c45cec 	addiu	a0,a2,23788
4740eb00:	240a0373 	li	t2,883
4740eb04:	25282714 	addiu	t0,t1,10004
4740eb08:	00403021 	move	a2,v0
4740eb0c:	25675a24 	addiu	a3,t3,23076
4740eb10:	afaa0010 	sw	t2,16(sp)
4740eb14:	0dd046c7 	jal	47411b1c <printf>
4740eb18:	afa80014 	sw	t0,20(sp)
4740eb1c:	00002021 	move	a0,zero
4740eb20:	8fbf083c 	lw	ra,2108(sp)
4740eb24:	8fb20838 	lw	s2,2104(sp)
4740eb28:	8fb10834 	lw	s1,2100(sp)
4740eb2c:	8fb00830 	lw	s0,2096(sp)
4740eb30:	00801021 	move	v0,a0
4740eb34:	03e00008 	jr	ra
4740eb38:	27bd0840 	addiu	sp,sp,2112

4740eb3c <sys_forbid_interrupt_evt>:
4740eb3c:	27bdffe0 	addiu	sp,sp,-32
4740eb40:	afb00010 	sw	s0,16(sp)
4740eb44:	00808021 	move	s0,a0
4740eb48:	2c840001 	sltiu	a0,a0,1
4740eb4c:	afbf0018 	sw	ra,24(sp)
4740eb50:	0dd03a14 	jal	4740e850 <sys_enable_sys_evt_detect>
4740eb54:	afb10014 	sw	s1,20(sp)
4740eb58:	0dd03a51 	jal	4740e944 <sys_forbid_shortcut_key>
4740eb5c:	02002021 	move	a0,s0
4740eb60:	24030001 	li	v1,1
4740eb64:	12030025 	beq	s0,v1,4740ebfc <sys_forbid_interrupt_evt+0xc0>
4740eb68:	3c074742 	lui	a3,0x4742
4740eb6c:	8ce68e60 	lw	a2,-29088(a3)
4740eb70:	10c0000d 	beqz	a2,4740eba8 <sys_forbid_interrupt_evt+0x6c>
4740eb74:	3c094742 	lui	t1,0x4742
4740eb78:	8d288e64 	lw	t0,-29084(t1)
4740eb7c:	11000010 	beqz	t0,4740ebc0 <sys_forbid_interrupt_evt+0x84>
4740eb80:	3c0b4742 	lui	t3,0x4742
4740eb84:	8d6a8e68 	lw	t2,-29080(t3)
4740eb88:	51400014 	beqzl	t2,4740ebdc <sys_forbid_interrupt_evt+0xa0>
4740eb8c:	00002021 	move	a0,zero
4740eb90:	8fbf0018 	lw	ra,24(sp)
4740eb94:	8fb10014 	lw	s1,20(sp)
4740eb98:	8fb00010 	lw	s0,16(sp)
4740eb9c:	24020001 	li	v0,1
4740eba0:	03e00008 	jr	ra
4740eba4:	27bd0020 	addiu	sp,sp,32
4740eba8:	0dd0350d 	jal	4740d434 <sys_forbid_screensaver>
4740ebac:	00002021 	move	a0,zero
4740ebb0:	3c094742 	lui	t1,0x4742
4740ebb4:	8d288e64 	lw	t0,-29084(t1)
4740ebb8:	1500fff2 	bnez	t0,4740eb84 <sys_forbid_interrupt_evt+0x48>
4740ebbc:	3c0b4742 	lui	t3,0x4742
4740ebc0:	0dd035dc 	jal	4740d770 <sys_forbid_auto_standby>
4740ebc4:	00002021 	move	a0,zero
4740ebc8:	3c0b4742 	lui	t3,0x4742
4740ebcc:	8d6a8e68 	lw	t2,-29080(t3)
4740ebd0:	1540fff0 	bnez	t2,4740eb94 <sys_forbid_interrupt_evt+0x58>
4740ebd4:	8fbf0018 	lw	ra,24(sp)
4740ebd8:	00002021 	move	a0,zero
4740ebdc:	0dd0368f 	jal	4740da3c <sys_forbid_timed_shutdown>
4740ebe0:	00000000 	nop
4740ebe4:	8fbf0018 	lw	ra,24(sp)
4740ebe8:	8fb10014 	lw	s1,20(sp)
4740ebec:	8fb00010 	lw	s0,16(sp)
4740ebf0:	24020001 	li	v0,1
4740ebf4:	03e00008 	jr	ra
4740ebf8:	27bd0020 	addiu	sp,sp,32
4740ebfc:	0dd0359e 	jal	4740d678 <sys_is_screensaver_forbidden>
4740ec00:	3c104742 	lui	s0,0x4742
4740ec04:	ae028e60 	sw	v0,-29088(s0)
4740ec08:	0dd035bd 	jal	4740d6f4 <sys_is_auto_standby_forbidden>
4740ec0c:	3c114742 	lui	s1,0x4742
4740ec10:	0dd03670 	jal	4740d9c0 <sys_is_timed_shutdown_forbidden>
4740ec14:	ae228e64 	sw	v0,-29084(s1)
4740ec18:	8e048e60 	lw	a0,-29088(s0)
4740ec1c:	3c104742 	lui	s0,0x4742
4740ec20:	1080000d 	beqz	a0,4740ec58 <sys_forbid_interrupt_evt+0x11c>
4740ec24:	ae028e68 	sw	v0,-29080(s0)
4740ec28:	8e228e64 	lw	v0,-29084(s1)
4740ec2c:	1040000e 	beqz	v0,4740ec68 <sys_forbid_interrupt_evt+0x12c>
4740ec30:	00000000 	nop
4740ec34:	8e058e68 	lw	a1,-29080(s0)
4740ec38:	10a0ffe8 	beqz	a1,4740ebdc <sys_forbid_interrupt_evt+0xa0>
4740ec3c:	24040001 	li	a0,1
4740ec40:	8fbf0018 	lw	ra,24(sp)
4740ec44:	8fb10014 	lw	s1,20(sp)
4740ec48:	8fb00010 	lw	s0,16(sp)
4740ec4c:	24020001 	li	v0,1
4740ec50:	03e00008 	jr	ra
4740ec54:	27bd0020 	addiu	sp,sp,32
4740ec58:	0dd0350d 	jal	4740d434 <sys_forbid_screensaver>
4740ec5c:	24040001 	li	a0,1
4740ec60:	1000fff2 	b	4740ec2c <sys_forbid_interrupt_evt+0xf0>
4740ec64:	8e228e64 	lw	v0,-29084(s1)
4740ec68:	0dd035dc 	jal	4740d770 <sys_forbid_auto_standby>
4740ec6c:	24040001 	li	a0,1
4740ec70:	1000fff1 	b	4740ec38 <sys_forbid_interrupt_evt+0xfc>
4740ec74:	8e058e68 	lw	a1,-29080(s0)

4740ec78 <_set_tp_enable>:
4740ec78:	27bdfbe0 	addiu	sp,sp,-1056
4740ec7c:	afa40420 	sw	a0,1056(sp)
4740ec80:	00002821 	move	a1,zero
4740ec84:	27a40010 	addiu	a0,sp,16
4740ec88:	afbf0418 	sw	ra,1048(sp)
4740ec8c:	0dd045f0 	jal	474117c0 <memset>
4740ec90:	24060408 	li	a2,1032
4740ec94:	27a40014 	addiu	a0,sp,20
4740ec98:	27a50420 	addiu	a1,sp,1056
4740ec9c:	24060004 	li	a2,4
4740eca0:	24020fcc 	li	v0,4044
4740eca4:	0dd04570 	jal	474115c0 <memcpy>
4740eca8:	afa20010 	sw	v0,16(sp)
4740ecac:	3c044741 	lui	a0,0x4741
4740ecb0:	27a50010 	addiu	a1,sp,16
4740ecb4:	0dd018b8 	jal	474062e0 <send_async_msg>
4740ecb8:	24844680 	addiu	a0,a0,18048
4740ecbc:	8fbf0418 	lw	ra,1048(sp)
4740ecc0:	03e00008 	jr	ra
4740ecc4:	27bd0420 	addiu	sp,sp,1056

4740ecc8 <_notify_dual_tvout_switch>:
4740ecc8:	27bdf7d0 	addiu	sp,sp,-2096
4740eccc:	afb00828 	sw	s0,2088(sp)
4740ecd0:	afbf082c 	sw	ra,2092(sp)
4740ecd4:	24100001 	li	s0,1
4740ecd8:	27a50830 	addiu	a1,sp,2096
4740ecdc:	24060004 	li	a2,4
4740ece0:	afa40830 	sw	a0,2096(sp)
4740ece4:	04800010 	bltz	a0,4740ed28 <_notify_dual_tvout_switch+0x60>
4740ece8:	00001821 	move	v1,zero
4740ecec:	27a40014 	addiu	a0,sp,20
4740ecf0:	24020fc3 	li	v0,4035
4740ecf4:	afa20010 	sw	v0,16(sp)
4740ecf8:	afb00820 	sw	s0,2080(sp)
4740ecfc:	0dd04570 	jal	474115c0 <memcpy>
4740ed00:	afa00824 	sw	zero,2084(sp)
4740ed04:	3c044741 	lui	a0,0x4741
4740ed08:	24844680 	addiu	a0,a0,18048
4740ed0c:	27a50010 	addiu	a1,sp,16
4740ed10:	27a60418 	addiu	a2,sp,1048
4740ed14:	0dd01795 	jal	47405e54 <send_sync_msg>
4740ed18:	27a70820 	addiu	a3,sp,2080
4740ed1c:	14400007 	bnez	v0,4740ed3c <_notify_dual_tvout_switch+0x74>
4740ed20:	24030001 	li	v1,1
4740ed24:	00001821 	move	v1,zero
4740ed28:	8fbf082c 	lw	ra,2092(sp)
4740ed2c:	8fb00828 	lw	s0,2088(sp)
4740ed30:	00601021 	move	v0,v1
4740ed34:	03e00008 	jr	ra
4740ed38:	27bd0830 	addiu	sp,sp,2096
4740ed3c:	8fa50418 	lw	a1,1048(sp)
4740ed40:	54b0fff9 	bnel	a1,s0,4740ed28 <_notify_dual_tvout_switch+0x60>
4740ed44:	00001821 	move	v1,zero
4740ed48:	1000fff8 	b	4740ed2c <_notify_dual_tvout_switch+0x64>
4740ed4c:	8fbf082c 	lw	ra,2092(sp)

4740ed50 <get_displayer_num>:
4740ed50:	27bdffe0 	addiu	sp,sp,-32
4740ed54:	3c044741 	lui	a0,0x4741
4740ed58:	afb00018 	sw	s0,24(sp)
4740ed5c:	27a50010 	addiu	a1,sp,16
4740ed60:	24100001 	li	s0,1
4740ed64:	24845d30 	addiu	a0,a0,23856
4740ed68:	24060004 	li	a2,4
4740ed6c:	afbf001c 	sw	ra,28(sp)
4740ed70:	0dd046b8 	jal	47411ae0 <get_config>
4740ed74:	afb00010 	sw	s0,16(sp)
4740ed78:	28430000 	slti	v1,v0,0
4740ed7c:	8fa20010 	lw	v0,16(sp)
4740ed80:	8fbf001c 	lw	ra,28(sp)
4740ed84:	0203100b 	movn	v0,s0,v1
4740ed88:	8fb00018 	lw	s0,24(sp)
4740ed8c:	03e00008 	jr	ra
4740ed90:	27bd0020 	addiu	sp,sp,32

4740ed94 <_get_displayer_src_dimension>:
4740ed94:	27bdffa8 	addiu	sp,sp,-88
4740ed98:	afb20050 	sw	s2,80(sp)
4740ed9c:	afb1004c 	sw	s1,76(sp)
4740eda0:	afbf0054 	sw	ra,84(sp)
4740eda4:	afb00048 	sw	s0,72(sp)
4740eda8:	00c08821 	move	s1,a2
4740edac:	10800014 	beqz	a0,4740ee00 <_get_displayer_src_dimension+0x6c>
4740edb0:	00a09021 	move	s2,a1
4740edb4:	8c830000 	lw	v1,0(a0)
4740edb8:	24020001 	li	v0,1
4740edbc:	10620010 	beq	v1,v0,4740ee00 <_get_displayer_src_dimension+0x6c>
4740edc0:	3c064741 	lui	a2,0x4741
4740edc4:	24c45d44 	addiu	a0,a2,23876
4740edc8:	0dd046b8 	jal	47411ae0 <get_config>
4740edcc:	24060004 	li	a2,4
4740edd0:	3c044741 	lui	a0,0x4741
4740edd4:	24845d54 	addiu	a0,a0,23892
4740edd8:	02202821 	move	a1,s1
4740eddc:	0dd046b8 	jal	47411ae0 <get_config>
4740ede0:	24060004 	li	a2,4
4740ede4:	8fbf0054 	lw	ra,84(sp)
4740ede8:	8fb20050 	lw	s2,80(sp)
4740edec:	8fb1004c 	lw	s1,76(sp)
4740edf0:	8fb00048 	lw	s0,72(sp)
4740edf4:	24020001 	li	v0,1
4740edf8:	03e00008 	jr	ra
4740edfc:	27bd0058 	addiu	sp,sp,88
4740ee00:	2e470001 	sltiu	a3,s2,1
4740ee04:	2e280001 	sltiu	t0,s1,1
4740ee08:	00e82825 	or	a1,a3,t0
4740ee0c:	14a00015 	bnez	a1,4740ee64 <_get_displayer_src_dimension+0xd0>
4740ee10:	3c094741 	lui	t1,0x4741
4740ee14:	25245d64 	addiu	a0,t1,23908
4740ee18:	0dd04250 	jal	47410940 <open>
4740ee1c:	24050002 	li	a1,2
4740ee20:	04400010 	bltz	v0,4740ee64 <_get_displayer_src_dimension+0xd0>
4740ee24:	00408021 	move	s0,v0
4740ee28:	00402021 	move	a0,v0
4740ee2c:	24054702 	li	a1,18178
4740ee30:	0dd0424a 	jal	47410928 <ioctl>
4740ee34:	27a60018 	addiu	a2,sp,24
4740ee38:	04400008 	bltz	v0,4740ee5c <_get_displayer_src_dimension+0xc8>
4740ee3c:	8faa0030 	lw	t2,48(sp)
4740ee40:	8fab002c 	lw	t3,44(sp)
4740ee44:	02002021 	move	a0,s0
4740ee48:	ae4b0000 	sw	t3,0(s2)
4740ee4c:	0dd0422c 	jal	474108b0 <close>
4740ee50:	ae2a0000 	sw	t2,0(s1)
4740ee54:	1000ffe4 	b	4740ede8 <_get_displayer_src_dimension+0x54>
4740ee58:	8fbf0054 	lw	ra,84(sp)
4740ee5c:	0dd0422c 	jal	474108b0 <close>
4740ee60:	02002021 	move	a0,s0
4740ee64:	0dd04202 	jal	47410808 <__errno>
4740ee68:	3c104741 	lui	s0,0x4741
4740ee6c:	0dd041ff 	jal	474107fc <getpid>
4740ee70:	00408821 	move	s1,v0
4740ee74:	8e250000 	lw	a1,0(s1)
4740ee78:	3c0f4741 	lui	t7,0x4741
4740ee7c:	3c0d4741 	lui	t5,0x4741
4740ee80:	26045d70 	addiu	a0,s0,23920
4740ee84:	240e0402 	li	t6,1026
4740ee88:	25ac272c 	addiu	t4,t5,10028
4740ee8c:	00403021 	move	a2,v0
4740ee90:	25e75a24 	addiu	a3,t7,23076
4740ee94:	afae0010 	sw	t6,16(sp)
4740ee98:	0dd046c7 	jal	47411b1c <printf>
4740ee9c:	afac0014 	sw	t4,20(sp)
4740eea0:	8fbf0054 	lw	ra,84(sp)
4740eea4:	8fb20050 	lw	s2,80(sp)
4740eea8:	8fb1004c 	lw	s1,76(sp)
4740eeac:	8fb00048 	lw	s0,72(sp)
4740eeb0:	00001021 	move	v0,zero
4740eeb4:	03e00008 	jr	ra
4740eeb8:	27bd0058 	addiu	sp,sp,88

4740eebc <sys_get_displayer>:
4740eebc:	27bdffd0 	addiu	sp,sp,-48
4740eec0:	3c024741 	lui	v0,0x4741
4740eec4:	afb20028 	sw	s2,40(sp)
4740eec8:	24523904 	addiu	s2,v0,14596
4740eecc:	afb00020 	sw	s0,32(sp)
4740eed0:	24050002 	li	a1,2
4740eed4:	00808021 	move	s0,a0
4740eed8:	afb10024 	sw	s1,36(sp)
4740eedc:	afbf002c 	sw	ra,44(sp)
4740eee0:	0dd04250 	jal	47410940 <open>
4740eee4:	02402021 	move	a0,s2
4740eee8:	00408821 	move	s1,v0
4740eeec:	00402021 	move	a0,v0
4740eef0:	02003021 	move	a2,s0
4740eef4:	0440002c 	bltz	v0,4740efa8 <sys_get_displayer+0xec>
4740eef8:	24054684 	li	a1,18052
4740eefc:	0dd0424a 	jal	47410928 <ioctl>
4740ef00:	00000000 	nop
4740ef04:	3c054741 	lui	a1,0x4741
4740ef08:	24a45dac 	addiu	a0,a1,23980
4740ef0c:	24060004 	li	a2,4
4740ef10:	1440000c 	bnez	v0,4740ef44 <sys_get_displayer+0x88>
4740ef14:	26050004 	addiu	a1,s0,4
4740ef18:	0dd046b8 	jal	47411ae0 <get_config>
4740ef1c:	00000000 	nop
4740ef20:	0dd0422c 	jal	474108b0 <close>
4740ef24:	02202021 	move	a0,s1
4740ef28:	8fbf002c 	lw	ra,44(sp)
4740ef2c:	8fb20028 	lw	s2,40(sp)
4740ef30:	8fb10024 	lw	s1,36(sp)
4740ef34:	8fb00020 	lw	s0,32(sp)
4740ef38:	24020001 	li	v0,1
4740ef3c:	03e00008 	jr	ra
4740ef40:	27bd0030 	addiu	sp,sp,48
4740ef44:	0dd04202 	jal	47410808 <__errno>
4740ef48:	00000000 	nop
4740ef4c:	0dd041ff 	jal	474107fc <getpid>
4740ef50:	00409021 	move	s2,v0
4740ef54:	8e450000 	lw	a1,0(s2)
4740ef58:	3c0d4741 	lui	t5,0x4741
4740ef5c:	3c0b4741 	lui	t3,0x4741
4740ef60:	3c064741 	lui	a2,0x4741
4740ef64:	24c45dc0 	addiu	a0,a2,24000
4740ef68:	240c0587 	li	t4,1415
4740ef6c:	256a274c 	addiu	t2,t3,10060
4740ef70:	00403021 	move	a2,v0
4740ef74:	25a75a24 	addiu	a3,t5,23076
4740ef78:	afac0010 	sw	t4,16(sp)
4740ef7c:	0dd046c7 	jal	47411b1c <printf>
4740ef80:	afaa0014 	sw	t2,20(sp)
4740ef84:	0dd0422c 	jal	474108b0 <close>
4740ef88:	02202021 	move	a0,s1
4740ef8c:	00001021 	move	v0,zero
4740ef90:	8fbf002c 	lw	ra,44(sp)
4740ef94:	8fb20028 	lw	s2,40(sp)
4740ef98:	8fb10024 	lw	s1,36(sp)
4740ef9c:	8fb00020 	lw	s0,32(sp)
4740efa0:	03e00008 	jr	ra
4740efa4:	27bd0030 	addiu	sp,sp,48
4740efa8:	0dd04202 	jal	47410808 <__errno>
4740efac:	00000000 	nop
4740efb0:	0dd041ff 	jal	474107fc <getpid>
4740efb4:	00408021 	move	s0,v0
4740efb8:	8e050000 	lw	a1,0(s0)
4740efbc:	3c084741 	lui	t0,0x4741
4740efc0:	3c044741 	lui	a0,0x4741
4740efc4:	3c074741 	lui	a3,0x4741
4740efc8:	24090581 	li	t1,1409
4740efcc:	2503274c 	addiu	v1,t0,10060
4740efd0:	2484459c 	addiu	a0,a0,17820
4740efd4:	00403021 	move	a2,v0
4740efd8:	24e75a24 	addiu	a3,a3,23076
4740efdc:	afa90010 	sw	t1,16(sp)
4740efe0:	afa30014 	sw	v1,20(sp)
4740efe4:	0dd046c7 	jal	47411b1c <printf>
4740efe8:	afb20018 	sw	s2,24(sp)
4740efec:	1000ffe8 	b	4740ef90 <sys_get_displayer+0xd4>
4740eff0:	00001021 	move	v0,zero

4740eff4 <sys_set_default_gpu_scale>:
4740eff4:	27bdffb0 	addiu	sp,sp,-80
4740eff8:	afbf004c 	sw	ra,76(sp)
4740effc:	afb20048 	sw	s2,72(sp)
4740f000:	afb10044 	sw	s1,68(sp)
4740f004:	0dd03b54 	jal	4740ed50 <get_displayer_num>
4740f008:	afb00040 	sw	s0,64(sp)
4740f00c:	24030002 	li	v1,2
4740f010:	27a40020 	addiu	a0,sp,32
4740f014:	10430008 	beq	v0,v1,4740f038 <sys_set_default_gpu_scale+0x44>
4740f018:	00003821 	move	a3,zero
4740f01c:	8fbf004c 	lw	ra,76(sp)
4740f020:	8fb20048 	lw	s2,72(sp)
4740f024:	8fb10044 	lw	s1,68(sp)
4740f028:	8fb00040 	lw	s0,64(sp)
4740f02c:	00e01021 	move	v0,a3
4740f030:	03e00008 	jr	ra
4740f034:	27bd0050 	addiu	sp,sp,80
4740f038:	0dd03baf 	jal	4740eebc <sys_get_displayer>
4740f03c:	00000000 	nop
4740f040:	8fa80020 	lw	t0,32(sp)
4740f044:	24020001 	li	v0,1
4740f048:	27a6003c 	addiu	a2,sp,60
4740f04c:	27a40020 	addiu	a0,sp,32
4740f050:	27a50038 	addiu	a1,sp,56
4740f054:	1102fff1 	beq	t0,v0,4740f01c <sys_set_default_gpu_scale+0x28>
4740f058:	00003821 	move	a3,zero
4740f05c:	0dd03b65 	jal	4740ed94 <_get_displayer_src_dimension>
4740f060:	00000000 	nop
4740f064:	3c044741 	lui	a0,0x4741
4740f068:	24923904 	addiu	s2,a0,14596
4740f06c:	02402021 	move	a0,s2
4740f070:	10400010 	beqz	v0,4740f0b4 <sys_set_default_gpu_scale+0xc0>
4740f074:	24050002 	li	a1,2
4740f078:	0dd04250 	jal	47410940 <open>
4740f07c:	00000000 	nop
4740f080:	00408821 	move	s1,v0
4740f084:	00402021 	move	a0,v0
4740f088:	27a60028 	addiu	a2,sp,40
4740f08c:	0440001b 	bltz	v0,4740f0fc <sys_set_default_gpu_scale+0x108>
4740f090:	24055107 	li	a1,20743
4740f094:	0dd0424a 	jal	47410928 <ioctl>
4740f098:	00000000 	nop
4740f09c:	04400029 	bltz	v0,4740f144 <sys_set_default_gpu_scale+0x150>
4740f0a0:	02202021 	move	a0,s1
4740f0a4:	0dd0422c 	jal	474108b0 <close>
4740f0a8:	00000000 	nop
4740f0ac:	1000ffdb 	b	4740f01c <sys_set_default_gpu_scale+0x28>
4740f0b0:	24070001 	li	a3,1
4740f0b4:	0dd04202 	jal	47410808 <__errno>
4740f0b8:	00000000 	nop
4740f0bc:	0dd041ff 	jal	474107fc <getpid>
4740f0c0:	00408021 	move	s0,v0
4740f0c4:	8e050000 	lw	a1,0(s0)
4740f0c8:	3c064741 	lui	a2,0x4741
4740f0cc:	3c0a4741 	lui	t2,0x4741
4740f0d0:	3c074741 	lui	a3,0x4741
4740f0d4:	24c45dfc 	addiu	a0,a2,24060
4740f0d8:	24e75a24 	addiu	a3,a3,23076
4740f0dc:	240b04f9 	li	t3,1273
4740f0e0:	25492760 	addiu	t1,t2,10080
4740f0e4:	00403021 	move	a2,v0
4740f0e8:	afab0010 	sw	t3,16(sp)
4740f0ec:	0dd046c7 	jal	47411b1c <printf>
4740f0f0:	afa90014 	sw	t1,20(sp)
4740f0f4:	1000ffc9 	b	4740f01c <sys_set_default_gpu_scale+0x28>
4740f0f8:	00003821 	move	a3,zero
4740f0fc:	0dd04202 	jal	47410808 <__errno>
4740f100:	3c114741 	lui	s1,0x4741
4740f104:	0dd041ff 	jal	474107fc <getpid>
4740f108:	00408021 	move	s0,v0
4740f10c:	8e050000 	lw	a1,0(s0)
4740f110:	3c0f4741 	lui	t7,0x4741
4740f114:	3c0d4741 	lui	t5,0x4741
4740f118:	25e75a24 	addiu	a3,t7,23076
4740f11c:	240e0500 	li	t6,1280
4740f120:	25ac2760 	addiu	t4,t5,10080
4740f124:	2624459c 	addiu	a0,s1,17820
4740f128:	00403021 	move	a2,v0
4740f12c:	afae0010 	sw	t6,16(sp)
4740f130:	afac0014 	sw	t4,20(sp)
4740f134:	0dd046c7 	jal	47411b1c <printf>
4740f138:	afb20018 	sw	s2,24(sp)
4740f13c:	1000ffb7 	b	4740f01c <sys_set_default_gpu_scale+0x28>
4740f140:	00003821 	move	a3,zero
4740f144:	0dd04202 	jal	47410808 <__errno>
4740f148:	00000000 	nop
4740f14c:	0dd041ff 	jal	474107fc <getpid>
4740f150:	00408021 	move	s0,v0
4740f154:	8e050000 	lw	a1,0(s0)
4740f158:	3c034741 	lui	v1,0x4741
4740f15c:	3c1f4741 	lui	ra,0x4741
4740f160:	3c184741 	lui	t8,0x4741
4740f164:	24645dc0 	addiu	a0,v1,24000
4740f168:	27e75a24 	addiu	a3,ra,23076
4740f16c:	24190509 	li	t9,1289
4740f170:	27122760 	addiu	s2,t8,10080
4740f174:	00403021 	move	a2,v0
4740f178:	afb90010 	sw	t9,16(sp)
4740f17c:	0dd046c7 	jal	47411b1c <printf>
4740f180:	afb20014 	sw	s2,20(sp)
4740f184:	0dd0422c 	jal	474108b0 <close>
4740f188:	02202021 	move	a0,s1
4740f18c:	1000ffa3 	b	4740f01c <sys_set_default_gpu_scale+0x28>
4740f190:	00003821 	move	a3,zero

4740f194 <sys_get_displayer_offset>:
4740f194:	27bdffb8 	addiu	sp,sp,-72
4740f198:	2ca20001 	sltiu	v0,a1,1
4740f19c:	afb00030 	sw	s0,48(sp)
4740f1a0:	00808021 	move	s0,a0
4740f1a4:	2c840001 	sltiu	a0,a0,1
4740f1a8:	00821825 	or	v1,a0,v0
4740f1ac:	afb20038 	sw	s2,56(sp)
4740f1b0:	afbf0040 	sw	ra,64(sp)
4740f1b4:	afb3003c 	sw	s3,60(sp)
4740f1b8:	afb10034 	sw	s1,52(sp)
4740f1bc:	00a09021 	move	s2,a1
4740f1c0:	afa00028 	sw	zero,40(sp)
4740f1c4:	afa0002c 	sw	zero,44(sp)
4740f1c8:	10600008 	beqz	v1,4740f1ec <sys_get_displayer_offset+0x58>
4740f1cc:	00001021 	move	v0,zero
4740f1d0:	8fbf0040 	lw	ra,64(sp)
4740f1d4:	8fb3003c 	lw	s3,60(sp)
4740f1d8:	8fb20038 	lw	s2,56(sp)
4740f1dc:	8fb10034 	lw	s1,52(sp)
4740f1e0:	8fb00030 	lw	s0,48(sp)
4740f1e4:	03e00008 	jr	ra
4740f1e8:	27bd0048 	addiu	sp,sp,72
4740f1ec:	3c054741 	lui	a1,0x4741
4740f1f0:	24b33904 	addiu	s3,a1,14596
4740f1f4:	02602021 	move	a0,s3
4740f1f8:	0dd04250 	jal	47410940 <open>
4740f1fc:	24050002 	li	a1,2
4740f200:	04400044 	bltz	v0,4740f314 <sys_get_displayer_offset+0x180>
4740f204:	00408821 	move	s1,v0
4740f208:	00402021 	move	a0,v0
4740f20c:	24054684 	li	a1,18052
4740f210:	0dd0424a 	jal	47410928 <ioctl>
4740f214:	27a60020 	addiu	a2,sp,32
4740f218:	14400017 	bnez	v0,4740f278 <sys_get_displayer_offset+0xe4>
4740f21c:	8fa30020 	lw	v1,32(sp)
4740f220:	24130004 	li	s3,4
4740f224:	1073004e 	beq	v1,s3,4740f360 <sys_get_displayer_offset+0x1cc>
4740f228:	2c780005 	sltiu	t8,v1,5
4740f22c:	1300002c 	beqz	t8,4740f2e0 <sys_get_displayer_offset+0x14c>
4740f230:	241f0008 	li	ra,8
4740f234:	24190002 	li	t9,2
4740f238:	10790055 	beq	v1,t9,4740f390 <sys_get_displayer_offset+0x1fc>
4740f23c:	3c044741 	lui	a0,0x4741
4740f240:	0dd0422c 	jal	474108b0 <close>
4740f244:	02202021 	move	a0,s1
4740f248:	8fb1002c 	lw	s1,44(sp)
4740f24c:	8faa0028 	lw	t2,40(sp)
4740f250:	8fbf0040 	lw	ra,64(sp)
4740f254:	ae0a0000 	sw	t2,0(s0)
4740f258:	8fb3003c 	lw	s3,60(sp)
4740f25c:	ae510000 	sw	s1,0(s2)
4740f260:	8fb00030 	lw	s0,48(sp)
4740f264:	8fb20038 	lw	s2,56(sp)
4740f268:	8fb10034 	lw	s1,52(sp)
4740f26c:	24020001 	li	v0,1
4740f270:	03e00008 	jr	ra
4740f274:	27bd0048 	addiu	sp,sp,72
4740f278:	0dd04202 	jal	47410808 <__errno>
4740f27c:	00000000 	nop
4740f280:	0dd041ff 	jal	474107fc <getpid>
4740f284:	00409021 	move	s2,v0
4740f288:	8e450000 	lw	a1,0(s2)
4740f28c:	3c0f4741 	lui	t7,0x4741
4740f290:	3c0e4741 	lui	t6,0x4741
4740f294:	3c0c4741 	lui	t4,0x4741
4740f298:	25e45dc0 	addiu	a0,t7,24000
4740f29c:	240d07e3 	li	t5,2019
4740f2a0:	258b277c 	addiu	t3,t4,10108
4740f2a4:	00403021 	move	a2,v0
4740f2a8:	25c75a24 	addiu	a3,t6,23076
4740f2ac:	afad0010 	sw	t5,16(sp)
4740f2b0:	0dd046c7 	jal	47411b1c <printf>
4740f2b4:	afab0014 	sw	t3,20(sp)
4740f2b8:	0dd0422c 	jal	474108b0 <close>
4740f2bc:	02202021 	move	a0,s1
4740f2c0:	00001021 	move	v0,zero
4740f2c4:	8fbf0040 	lw	ra,64(sp)
4740f2c8:	8fb3003c 	lw	s3,60(sp)
4740f2cc:	8fb20038 	lw	s2,56(sp)
4740f2d0:	8fb10034 	lw	s1,52(sp)
4740f2d4:	8fb00030 	lw	s0,48(sp)
4740f2d8:	03e00008 	jr	ra
4740f2dc:	27bd0048 	addiu	sp,sp,72
4740f2e0:	147fffd7 	bne	v1,ra,4740f240 <sys_get_displayer_offset+0xac>
4740f2e4:	3c094741 	lui	t1,0x4741
4740f2e8:	25245e5c 	addiu	a0,t1,24156
4740f2ec:	27a50028 	addiu	a1,sp,40
4740f2f0:	0dd046b8 	jal	47411ae0 <get_config>
4740f2f4:	24060004 	li	a2,4
4740f2f8:	3c084741 	lui	t0,0x4741
4740f2fc:	25045e70 	addiu	a0,t0,24176
4740f300:	27a5002c 	addiu	a1,sp,44
4740f304:	0dd046b8 	jal	47411ae0 <get_config>
4740f308:	24060004 	li	a2,4
4740f30c:	1000ffcc 	b	4740f240 <sys_get_displayer_offset+0xac>
4740f310:	00000000 	nop
4740f314:	0dd04202 	jal	47410808 <__errno>
4740f318:	00000000 	nop
4740f31c:	0dd041ff 	jal	474107fc <getpid>
4740f320:	00408021 	move	s0,v0
4740f324:	8e050000 	lw	a1,0(s0)
4740f328:	3c064741 	lui	a2,0x4741
4740f32c:	3c094741 	lui	t1,0x4741
4740f330:	3c074741 	lui	a3,0x4741
4740f334:	24c4459c 	addiu	a0,a2,17820
4740f338:	240a07dc 	li	t2,2012
4740f33c:	2528277c 	addiu	t0,t1,10108
4740f340:	00403021 	move	a2,v0
4740f344:	24e75a24 	addiu	a3,a3,23076
4740f348:	afaa0010 	sw	t2,16(sp)
4740f34c:	afa80014 	sw	t0,20(sp)
4740f350:	0dd046c7 	jal	47411b1c <printf>
4740f354:	afb30018 	sw	s3,24(sp)
4740f358:	1000ffda 	b	4740f2c4 <sys_get_displayer_offset+0x130>
4740f35c:	00001021 	move	v0,zero
4740f360:	3c054741 	lui	a1,0x4741
4740f364:	24a45e84 	addiu	a0,a1,24196
4740f368:	24060004 	li	a2,4
4740f36c:	0dd046b8 	jal	47411ae0 <get_config>
4740f370:	27a50028 	addiu	a1,sp,40
4740f374:	3c024741 	lui	v0,0x4741
4740f378:	24445e9c 	addiu	a0,v0,24220
4740f37c:	27a5002c 	addiu	a1,sp,44
4740f380:	0dd046b8 	jal	47411ae0 <get_config>
4740f384:	24060004 	li	a2,4
4740f388:	1000ffad 	b	4740f240 <sys_get_displayer_offset+0xac>
4740f38c:	00000000 	nop
4740f390:	27a50028 	addiu	a1,sp,40
4740f394:	24845e48 	addiu	a0,a0,24136
4740f398:	0dd046b8 	jal	47411ae0 <get_config>
4740f39c:	24060004 	li	a2,4
4740f3a0:	3c034741 	lui	v1,0x4741
4740f3a4:	24645eb4 	addiu	a0,v1,24244
4740f3a8:	27a5002c 	addiu	a1,sp,44
4740f3ac:	0dd046b8 	jal	47411ae0 <get_config>
4740f3b0:	24060004 	li	a2,4
4740f3b4:	1000ffa2 	b	4740f240 <sys_get_displayer_offset+0xac>
4740f3b8:	00000000 	nop

4740f3bc <sys_set_displayer_offset>:
4740f3bc:	27bdffb8 	addiu	sp,sp,-72
4740f3c0:	3c024741 	lui	v0,0x4741
4740f3c4:	afb20040 	sw	s2,64(sp)
4740f3c8:	24523904 	addiu	s2,v0,14596
4740f3cc:	afa40030 	sw	a0,48(sp)
4740f3d0:	afa50034 	sw	a1,52(sp)
4740f3d4:	02402021 	move	a0,s2
4740f3d8:	24050002 	li	a1,2
4740f3dc:	afb1003c 	sw	s1,60(sp)
4740f3e0:	afbf0044 	sw	ra,68(sp)
4740f3e4:	0dd04250 	jal	47410940 <open>
4740f3e8:	afb00038 	sw	s0,56(sp)
4740f3ec:	0440005d 	bltz	v0,4740f564 <sys_set_displayer_offset+0x1a8>
4740f3f0:	00408821 	move	s1,v0
4740f3f4:	00402021 	move	a0,v0
4740f3f8:	24054684 	li	a1,18052
4740f3fc:	0dd0424a 	jal	47410928 <ioctl>
4740f400:	27a60020 	addiu	a2,sp,32
4740f404:	1440001c 	bnez	v0,4740f478 <sys_set_displayer_offset+0xbc>
4740f408:	8fa30020 	lw	v1,32(sp)
4740f40c:	24050004 	li	a1,4
4740f410:	10650067 	beq	v1,a1,4740f5b0 <sys_set_displayer_offset+0x1f4>
4740f414:	2c6b0005 	sltiu	t3,v1,5
4740f418:	11600030 	beqz	t3,4740f4dc <sys_set_displayer_offset+0x120>
4740f41c:	240d0008 	li	t5,8
4740f420:	240c0002 	li	t4,2
4740f424:	106c006e 	beq	v1,t4,4740f5e0 <sys_set_displayer_offset+0x224>
4740f428:	3c0f4741 	lui	t7,0x4741
4740f42c:	8fa80030 	lw	t0,48(sp)
4740f430:	8fa30034 	lw	v1,52(sp)
4740f434:	02202021 	move	a0,s1
4740f438:	24055302 	li	a1,21250
4740f43c:	27a60028 	addiu	a2,sp,40
4740f440:	afa80028 	sw	t0,40(sp)
4740f444:	0dd0424a 	jal	47410928 <ioctl>
4740f448:	afa3002c 	sw	v1,44(sp)
4740f44c:	04400039 	bltz	v0,4740f534 <sys_set_displayer_offset+0x178>
4740f450:	00000000 	nop
4740f454:	0dd0422c 	jal	474108b0 <close>
4740f458:	02202021 	move	a0,s1
4740f45c:	8fbf0044 	lw	ra,68(sp)
4740f460:	8fb20040 	lw	s2,64(sp)
4740f464:	8fb1003c 	lw	s1,60(sp)
4740f468:	8fb00038 	lw	s0,56(sp)
4740f46c:	24020001 	li	v0,1
4740f470:	03e00008 	jr	ra
4740f474:	27bd0048 	addiu	sp,sp,72
4740f478:	0dd04202 	jal	47410808 <__errno>
4740f47c:	00000000 	nop
4740f480:	0dd041ff 	jal	474107fc <getpid>
4740f484:	00409021 	move	s2,v0
4740f488:	3c064741 	lui	a2,0x4741
4740f48c:	3c0a4741 	lui	t2,0x4741
4740f490:	8e450000 	lw	a1,0(s2)
4740f494:	24c45dc0 	addiu	a0,a2,24000
4740f498:	25475a24 	addiu	a3,t2,23076
4740f49c:	00403021 	move	a2,v0
4740f4a0:	24030797 	li	v1,1943
4740f4a4:	3c124741 	lui	s2,0x4741
4740f4a8:	264a2798 	addiu	t2,s2,10136
4740f4ac:	afa30010 	sw	v1,16(sp)
4740f4b0:	0dd046c7 	jal	47411b1c <printf>
4740f4b4:	afaa0014 	sw	t2,20(sp)
4740f4b8:	0dd0422c 	jal	474108b0 <close>
4740f4bc:	02202021 	move	a0,s1
4740f4c0:	00001021 	move	v0,zero
4740f4c4:	8fbf0044 	lw	ra,68(sp)
4740f4c8:	8fb20040 	lw	s2,64(sp)
4740f4cc:	8fb1003c 	lw	s1,60(sp)
4740f4d0:	8fb00038 	lw	s0,56(sp)
4740f4d4:	03e00008 	jr	ra
4740f4d8:	27bd0048 	addiu	sp,sp,72
4740f4dc:	146dffd4 	bne	v1,t5,4740f430 <sys_set_displayer_offset+0x74>
4740f4e0:	8fa80030 	lw	t0,48(sp)
4740f4e4:	3c024741 	lui	v0,0x4741
4740f4e8:	24445e5c 	addiu	a0,v0,24156
4740f4ec:	27a50030 	addiu	a1,sp,48
4740f4f0:	0dd046b0 	jal	47411ac0 <set_config>
4740f4f4:	24060004 	li	a2,4
4740f4f8:	3c1f4741 	lui	ra,0x4741
4740f4fc:	27e45e70 	addiu	a0,ra,24176
4740f500:	27a50034 	addiu	a1,sp,52
4740f504:	0dd046b0 	jal	47411ac0 <set_config>
4740f508:	24060004 	li	a2,4
4740f50c:	8fa80030 	lw	t0,48(sp)
4740f510:	8fa30034 	lw	v1,52(sp)
4740f514:	02202021 	move	a0,s1
4740f518:	24055302 	li	a1,21250
4740f51c:	27a60028 	addiu	a2,sp,40
4740f520:	afa80028 	sw	t0,40(sp)
4740f524:	0dd0424a 	jal	47410928 <ioctl>
4740f528:	afa3002c 	sw	v1,44(sp)
4740f52c:	0441ffc9 	bgez	v0,4740f454 <sys_set_displayer_offset+0x98>
4740f530:	00000000 	nop
4740f534:	0dd04202 	jal	47410808 <__errno>
4740f538:	3c124741 	lui	s2,0x4741
4740f53c:	0dd041ff 	jal	474107fc <getpid>
4740f540:	00408021 	move	s0,v0
4740f544:	3c074741 	lui	a3,0x4741
4740f548:	3c094741 	lui	t1,0x4741
4740f54c:	8e050000 	lw	a1,0(s0)
4740f550:	24e45ec8 	addiu	a0,a3,24264
4740f554:	00403021 	move	a2,v0
4740f558:	25275a24 	addiu	a3,t1,23076
4740f55c:	1000ffd2 	b	4740f4a8 <sys_set_displayer_offset+0xec>
4740f560:	240307c3 	li	v1,1987
4740f564:	0dd04202 	jal	47410808 <__errno>
4740f568:	00000000 	nop
4740f56c:	0dd041ff 	jal	474107fc <getpid>
4740f570:	00408021 	move	s0,v0
4740f574:	8e050000 	lw	a1,0(s0)
4740f578:	3c084741 	lui	t0,0x4741
4740f57c:	3c044741 	lui	a0,0x4741
4740f580:	3c074741 	lui	a3,0x4741
4740f584:	24090790 	li	t1,1936
4740f588:	25032798 	addiu	v1,t0,10136
4740f58c:	2484459c 	addiu	a0,a0,17820
4740f590:	00403021 	move	a2,v0
4740f594:	24e75a24 	addiu	a3,a3,23076
4740f598:	afa90010 	sw	t1,16(sp)
4740f59c:	afa30014 	sw	v1,20(sp)
4740f5a0:	0dd046c7 	jal	47411b1c <printf>
4740f5a4:	afb20018 	sw	s2,24(sp)
4740f5a8:	1000ffc6 	b	4740f4c4 <sys_set_displayer_offset+0x108>
4740f5ac:	00001021 	move	v0,zero
4740f5b0:	3c194741 	lui	t9,0x4741
4740f5b4:	27245e84 	addiu	a0,t9,24196
4740f5b8:	27a50030 	addiu	a1,sp,48
4740f5bc:	0dd046b0 	jal	47411ac0 <set_config>
4740f5c0:	24060004 	li	a2,4
4740f5c4:	3c184741 	lui	t8,0x4741
4740f5c8:	27045e9c 	addiu	a0,t8,24220
4740f5cc:	27a50034 	addiu	a1,sp,52
4740f5d0:	0dd046b0 	jal	47411ac0 <set_config>
4740f5d4:	24060004 	li	a2,4
4740f5d8:	1000ffcd 	b	4740f510 <sys_set_displayer_offset+0x154>
4740f5dc:	8fa80030 	lw	t0,48(sp)
4740f5e0:	25e45e48 	addiu	a0,t7,24136
4740f5e4:	27a50030 	addiu	a1,sp,48
4740f5e8:	0dd046b0 	jal	47411ac0 <set_config>
4740f5ec:	24060004 	li	a2,4
4740f5f0:	3c0e4741 	lui	t6,0x4741
4740f5f4:	25c45eb4 	addiu	a0,t6,24244
4740f5f8:	27a50034 	addiu	a1,sp,52
4740f5fc:	0dd046b0 	jal	47411ac0 <set_config>
4740f600:	24060004 	li	a2,4
4740f604:	1000ffc2 	b	4740f510 <sys_set_displayer_offset+0x154>
4740f608:	8fa80030 	lw	t0,48(sp)

4740f60c <sys_set_displayer>:
4740f60c:	27bdef40 	addiu	sp,sp,-4288
4740f610:	27a51088 	addiu	a1,sp,4232
4740f614:	27a6108c 	addiu	a2,sp,4236
4740f618:	afb410b0 	sw	s4,4272(sp)
4740f61c:	afbf10bc 	sw	ra,4284(sp)
4740f620:	afb610b8 	sw	s6,4280(sp)
4740f624:	afb510b4 	sw	s5,4276(sp)
4740f628:	afb310ac 	sw	s3,4268(sp)
4740f62c:	afb210a8 	sw	s2,4264(sp)
4740f630:	afb110a4 	sw	s1,4260(sp)
4740f634:	afb010a0 	sw	s0,4256(sp)
4740f638:	afa01098 	sw	zero,4248(sp)
4740f63c:	afa0109c 	sw	zero,4252(sp)
4740f640:	0dd03b65 	jal	4740ed94 <_get_displayer_src_dimension>
4740f644:	0080a021 	move	s4,a0
4740f648:	10400052 	beqz	v0,4740f794 <sys_set_displayer+0x188>
4740f64c:	24020002 	li	v0,2
4740f650:	8e830000 	lw	v1,0(s4)
4740f654:	10620014 	beq	v1,v0,4740f6a8 <sys_set_displayer+0x9c>
4740f658:	2c650003 	sltiu	a1,v1,3
4740f65c:	10a00010 	beqz	a1,4740f6a0 <sys_set_displayer+0x94>
4740f660:	24080004 	li	t0,4
4740f664:	24060001 	li	a2,1
4740f668:	10660010 	beq	v1,a2,4740f6ac <sys_set_displayer+0xa0>
4740f66c:	00009821 	move	s3,zero
4740f670:	00001821 	move	v1,zero
4740f674:	8fbf10bc 	lw	ra,4284(sp)
4740f678:	8fb610b8 	lw	s6,4280(sp)
4740f67c:	8fb510b4 	lw	s5,4276(sp)
4740f680:	8fb410b0 	lw	s4,4272(sp)
4740f684:	8fb310ac 	lw	s3,4268(sp)
4740f688:	8fb210a8 	lw	s2,4264(sp)
4740f68c:	8fb110a4 	lw	s1,4260(sp)
4740f690:	8fb010a0 	lw	s0,4256(sp)
4740f694:	00601021 	move	v0,v1
4740f698:	03e00008 	jr	ra
4740f69c:	27bd10c0 	addiu	sp,sp,4288
4740f6a0:	1468004e 	bne	v1,t0,4740f7dc <sys_set_displayer+0x1d0>
4740f6a4:	24090008 	li	t1,8
4740f6a8:	2413000a 	li	s3,10
4740f6ac:	3c034741 	lui	v1,0x4741
4740f6b0:	24645f08 	addiu	a0,v1,24328
4740f6b4:	0dd046e2 	jal	47411b88 <dlopen>
4740f6b8:	24050002 	li	a1,2
4740f6bc:	00409021 	move	s2,v0
4740f6c0:	10400099 	beqz	v0,4740f928 <sys_set_displayer+0x31c>
4740f6c4:	24150001 	li	s5,1
4740f6c8:	0dd046f1 	jal	47411bc4 <mmm_ao_open>
4740f6cc:	00000000 	nop
4740f6d0:	104000a7 	beqz	v0,4740f970 <sys_set_displayer+0x364>
4740f6d4:	00408821 	move	s1,v0
4740f6d8:	3c184d41 	lui	t8,0x4d41
4740f6dc:	37054f21 	ori	a1,t8,0x4f21
4740f6e0:	00402021 	move	a0,v0
4740f6e4:	0dd046f4 	jal	47411bd0 <mmm_ao_cmd>
4740f6e8:	02603021 	move	a2,s3
4740f6ec:	044000bf 	bltz	v0,4740f9ec <sys_set_displayer+0x3e0>
4740f6f0:	00000000 	nop
4740f6f4:	0dd046f7 	jal	47411bdc <mmm_ao_close>
4740f6f8:	02202021 	move	a0,s1
4740f6fc:	0dd046e5 	jal	47411b94 <dlclose>
4740f700:	02402021 	move	a0,s2
4740f704:	2665fff9 	addiu	a1,s3,-7
4740f708:	2cb20002 	sltiu	s2,a1,2
4740f70c:	16400037 	bnez	s2,4740f7ec <sys_set_displayer+0x1e0>
4740f710:	3c094741 	lui	t1,0x4741
4740f714:	3c0c4741 	lui	t4,0x4741
4740f718:	25845f14 	addiu	a0,t4,24340
4740f71c:	27a51094 	addiu	a1,sp,4244
4740f720:	24060004 	li	a2,4
4740f724:	0dd046b0 	jal	47411ac0 <set_config>
4740f728:	afa01094 	sw	zero,4244(sp)
4740f72c:	3c0b4741 	lui	t3,0x4741
4740f730:	240a0001 	li	t2,1
4740f734:	24030fca 	li	v1,4042
4740f738:	25644680 	addiu	a0,t3,18048
4740f73c:	27a50838 	addiu	a1,sp,2104
4740f740:	27a60c40 	addiu	a2,sp,3136
4740f744:	27a71048 	addiu	a3,sp,4168
4740f748:	afaa1048 	sw	t2,4168(sp)
4740f74c:	afa30838 	sw	v1,2104(sp)
4740f750:	afa0104c 	sw	zero,4172(sp)
4740f754:	0dd01795 	jal	47405e54 <send_sync_msg>
4740f758:	00000000 	nop
4740f75c:	16a00033 	bnez	s5,4740f82c <sys_set_displayer+0x220>
4740f760:	3c104741 	lui	s0,0x4741
4740f764:	0dd04202 	jal	47410808 <__errno>
4740f768:	00000000 	nop
4740f76c:	0dd041ff 	jal	474107fc <getpid>
4740f770:	00409821 	move	s3,v0
4740f774:	3c0f4741 	lui	t7,0x4741
4740f778:	3c0e4741 	lui	t6,0x4741
4740f77c:	8e650000 	lw	a1,0(s3)
4740f780:	25e45f24 	addiu	a0,t7,24356
4740f784:	00403021 	move	a2,v0
4740f788:	25c75a24 	addiu	a3,t6,23076
4740f78c:	1000000c 	b	4740f7c0 <sys_set_displayer+0x1b4>
4740f790:	24030555 	li	v1,1365
4740f794:	0dd04202 	jal	47410808 <__errno>
4740f798:	00000000 	nop
4740f79c:	0dd041ff 	jal	474107fc <getpid>
4740f7a0:	00408021 	move	s0,v0
4740f7a4:	3c044741 	lui	a0,0x4741
4740f7a8:	3c074741 	lui	a3,0x4741
4740f7ac:	8e050000 	lw	a1,0(s0)
4740f7b0:	24845dfc 	addiu	a0,a0,24060
4740f7b4:	00403021 	move	a2,v0
4740f7b8:	24e75a24 	addiu	a3,a3,23076
4740f7bc:	2403052d 	li	v1,1325
4740f7c0:	3c0e4741 	lui	t6,0x4741
4740f7c4:	25cd27b4 	addiu	t5,t6,10164
4740f7c8:	afa30010 	sw	v1,16(sp)
4740f7cc:	0dd046c7 	jal	47411b1c <printf>
4740f7d0:	afad0014 	sw	t5,20(sp)
4740f7d4:	1000ffa7 	b	4740f674 <sys_set_displayer+0x68>
4740f7d8:	00001821 	move	v1,zero
4740f7dc:	1469ffa5 	bne	v1,t1,4740f674 <sys_set_displayer+0x68>
4740f7e0:	00001821 	move	v1,zero
4740f7e4:	1000ffb1 	b	4740f6ac <sys_set_displayer+0xa0>
4740f7e8:	24130007 	li	s3,7
4740f7ec:	25245f14 	addiu	a0,t1,24340
4740f7f0:	24110001 	li	s1,1
4740f7f4:	27a51090 	addiu	a1,sp,4240
4740f7f8:	24060004 	li	a2,4
4740f7fc:	0dd046b0 	jal	47411ac0 <set_config>
4740f800:	afb11090 	sw	s1,4240(sp)
4740f804:	3c064741 	lui	a2,0x4741
4740f808:	24c44680 	addiu	a0,a2,18048
4740f80c:	24080fc9 	li	t0,4041
4740f810:	27a50020 	addiu	a1,sp,32
4740f814:	27a60428 	addiu	a2,sp,1064
4740f818:	27a70830 	addiu	a3,sp,2096
4740f81c:	afb10830 	sw	s1,2096(sp)
4740f820:	afa80020 	sw	t0,32(sp)
4740f824:	1000ffcb 	b	4740f754 <sys_set_displayer+0x148>
4740f828:	afa00834 	sw	zero,2100(sp)
4740f82c:	26133904 	addiu	s3,s0,14596
4740f830:	8fb51088 	lw	s5,4232(sp)
4740f834:	0dd03b54 	jal	4740ed50 <get_displayer_num>
4740f838:	8fb6108c 	lw	s6,4236(sp)
4740f83c:	02602021 	move	a0,s3
4740f840:	24050002 	li	a1,2
4740f844:	0dd04250 	jal	47410940 <open>
4740f848:	00408821 	move	s1,v0
4740f84c:	0440009e 	bltz	v0,4740fac8 <sys_set_displayer+0x4bc>
4740f850:	00409021 	move	s2,v0
4740f854:	00402021 	move	a0,v0
4740f858:	24054684 	li	a1,18052
4740f85c:	0dd0424a 	jal	47410928 <ioctl>
4740f860:	27a61050 	addiu	a2,sp,4176
4740f864:	14400055 	bnez	v0,4740f9bc <sys_set_displayer+0x3b0>
4740f868:	00000000 	nop
4740f86c:	12800089 	beqz	s4,4740fa94 <sys_set_displayer+0x488>
4740f870:	24030001 	li	v1,1
4740f874:	8e840000 	lw	a0,0(s4)
4740f878:	10830086 	beq	a0,v1,4740fa94 <sys_set_displayer+0x488>
4740f87c:	8fb01050 	lw	s0,4176(sp)
4740f880:	120300db 	beq	s0,v1,4740fbf0 <sys_set_displayer+0x5e4>
4740f884:	3c094741 	lui	t1,0x4741
4740f888:	24030002 	li	v1,2
4740f88c:	122300a0 	beq	s1,v1,4740fb10 <sys_set_displayer+0x504>
4740f890:	240c0001 	li	t4,1
4740f894:	522c00b7 	beql	s1,t4,4740fb74 <sys_set_displayer+0x568>
4740f898:	27b01058 	addiu	s0,sp,4184
4740f89c:	02402021 	move	a0,s2
4740f8a0:	24054668 	li	a1,18024
4740f8a4:	0dd0424a 	jal	47410928 <ioctl>
4740f8a8:	02803021 	move	a2,s4
4740f8ac:	50400062 	beqzl	v0,4740fa38 <sys_set_displayer+0x42c>
4740f8b0:	3c064741 	lui	a2,0x4741
4740f8b4:	0dd04202 	jal	47410808 <__errno>
4740f8b8:	00000000 	nop
4740f8bc:	0dd041ff 	jal	474107fc <getpid>
4740f8c0:	00408821 	move	s1,v0
4740f8c4:	00403021 	move	a2,v0
4740f8c8:	3c074741 	lui	a3,0x4741
4740f8cc:	3c024741 	lui	v0,0x4741
4740f8d0:	8e250000 	lw	a1,0(s1)
4740f8d4:	24e45dc0 	addiu	a0,a3,24000
4740f8d8:	2403045d 	li	v1,1117
4740f8dc:	24475a24 	addiu	a3,v0,23076
4740f8e0:	3c094741 	lui	t1,0x4741
4740f8e4:	252827d8 	addiu	t0,t1,10200
4740f8e8:	afa30010 	sw	v1,16(sp)
4740f8ec:	0dd046c7 	jal	47411b1c <printf>
4740f8f0:	afa80014 	sw	t0,20(sp)
4740f8f4:	0dd0422c 	jal	474108b0 <close>
4740f8f8:	02402021 	move	a0,s2
4740f8fc:	0dd04202 	jal	47410808 <__errno>
4740f900:	3c124741 	lui	s2,0x4741
4740f904:	0dd041ff 	jal	474107fc <getpid>
4740f908:	00409821 	move	s3,v0
4740f90c:	3c044741 	lui	a0,0x4741
4740f910:	8e650000 	lw	a1,0(s3)
4740f914:	24845f5c 	addiu	a0,a0,24412
4740f918:	00403021 	move	a2,v0
4740f91c:	26475a24 	addiu	a3,s2,23076
4740f920:	1000ffa7 	b	4740f7c0 <sys_set_displayer+0x1b4>
4740f924:	2403055c 	li	v1,1372
4740f928:	0dd04202 	jal	47410808 <__errno>
4740f92c:	00000000 	nop
4740f930:	0dd041ff 	jal	474107fc <getpid>
4740f934:	00408821 	move	s1,v0
4740f938:	8e250000 	lw	a1,0(s1)
4740f93c:	3c0e4741 	lui	t6,0x4741
4740f940:	3c0d4741 	lui	t5,0x4741
4740f944:	3c0b4741 	lui	t3,0x4741
4740f948:	240c04b7 	li	t4,1207
4740f94c:	256a27c8 	addiu	t2,t3,10184
4740f950:	25c45f98 	addiu	a0,t6,24472
4740f954:	00403021 	move	a2,v0
4740f958:	25a75a24 	addiu	a3,t5,23076
4740f95c:	afac0010 	sw	t4,16(sp)
4740f960:	0dd046c7 	jal	47411b1c <printf>
4740f964:	afaa0014 	sw	t2,20(sp)
4740f968:	1000ff7e 	b	4740f764 <sys_set_displayer+0x158>
4740f96c:	00000000 	nop
4740f970:	0dd04202 	jal	47410808 <__errno>
4740f974:	3c164741 	lui	s6,0x4741
4740f978:	0dd041ff 	jal	474107fc <getpid>
4740f97c:	00408021 	move	s0,v0
4740f980:	3c154741 	lui	s5,0x4741
4740f984:	8e050000 	lw	a1,0(s0)
4740f988:	3c134741 	lui	s3,0x4741
4740f98c:	26c45fd4 	addiu	a0,s6,24532
4740f990:	266f27c8 	addiu	t7,s3,10184
4740f994:	00403021 	move	a2,v0
4740f998:	26a75a24 	addiu	a3,s5,23076
4740f99c:	241404be 	li	s4,1214
4740f9a0:	afb40010 	sw	s4,16(sp)
4740f9a4:	0dd046c7 	jal	47411b1c <printf>
4740f9a8:	afaf0014 	sw	t7,20(sp)
4740f9ac:	0dd046e5 	jal	47411b94 <dlclose>
4740f9b0:	02402021 	move	a0,s2
4740f9b4:	1000ff6b 	b	4740f764 <sys_set_displayer+0x158>
4740f9b8:	00000000 	nop
4740f9bc:	0dd04202 	jal	47410808 <__errno>
4740f9c0:	00000000 	nop
4740f9c4:	0dd041ff 	jal	474107fc <getpid>
4740f9c8:	00408821 	move	s1,v0
4740f9cc:	00403021 	move	a2,v0
4740f9d0:	3c074741 	lui	a3,0x4741
4740f9d4:	3c024741 	lui	v0,0x4741
4740f9d8:	8e250000 	lw	a1,0(s1)
4740f9dc:	24e45dc0 	addiu	a0,a3,24000
4740f9e0:	2403041d 	li	v1,1053
4740f9e4:	1000ffbe 	b	4740f8e0 <sys_set_displayer+0x2d4>
4740f9e8:	24475a24 	addiu	a3,v0,23076
4740f9ec:	0dd04202 	jal	47410808 <__errno>
4740f9f0:	00000000 	nop
4740f9f4:	0dd041ff 	jal	474107fc <getpid>
4740f9f8:	0040a821 	move	s5,v0
4740f9fc:	8ea50000 	lw	a1,0(s5)
4740fa00:	3c1f4741 	lui	ra,0x4741
4740fa04:	3c044741 	lui	a0,0x4741
4740fa08:	3c074741 	lui	a3,0x4741
4740fa0c:	00403021 	move	a2,v0
4740fa10:	27f927c8 	addiu	t9,ra,10184
4740fa14:	240204c6 	li	v0,1222
4740fa18:	24846014 	addiu	a0,a0,24596
4740fa1c:	24e75a24 	addiu	a3,a3,23076
4740fa20:	afa20010 	sw	v0,16(sp)
4740fa24:	afb90014 	sw	t9,20(sp)
4740fa28:	0dd046c7 	jal	47411b1c <printf>
4740fa2c:	0000a821 	move	s5,zero
4740fa30:	1000ff30 	b	4740f6f4 <sys_set_displayer+0xe8>
4740fa34:	00000000 	nop
4740fa38:	26850004 	addiu	a1,s4,4
4740fa3c:	24c45dac 	addiu	a0,a2,23980
4740fa40:	0dd046b0 	jal	47411ac0 <set_config>
4740fa44:	24060004 	li	a2,4
4740fa48:	0dd0422c 	jal	474108b0 <close>
4740fa4c:	02402021 	move	a0,s2
4740fa50:	27a41098 	addiu	a0,sp,4248
4740fa54:	0dd03c65 	jal	4740f194 <sys_get_displayer_offset>
4740fa58:	27a5109c 	addiu	a1,sp,4252
4740fa5c:	54400035 	bnezl	v0,4740fb34 <sys_set_displayer+0x528>
4740fa60:	8fa41098 	lw	a0,4248(sp)
4740fa64:	0dd04202 	jal	47410808 <__errno>
4740fa68:	00000000 	nop
4740fa6c:	0dd041ff 	jal	474107fc <getpid>
4740fa70:	00408021 	move	s0,v0
4740fa74:	3c034741 	lui	v1,0x4741
4740fa78:	3c0a4741 	lui	t2,0x4741
4740fa7c:	8e050000 	lw	a1,0(s0)
4740fa80:	24675a24 	addiu	a3,v1,23076
4740fa84:	25446050 	addiu	a0,t2,24656
4740fa88:	00403021 	move	a2,v0
4740fa8c:	1000ff4c 	b	4740f7c0 <sys_set_displayer+0x1b4>
4740fa90:	24030564 	li	v1,1380
4740fa94:	8fa81050 	lw	t0,4176(sp)
4740fa98:	39050001 	xori	a1,t0,0x1
4740fa9c:	10a0ff7a 	beqz	a1,4740f888 <sys_set_displayer+0x27c>
4740faa0:	0005802b 	sltu	s0,zero,a1
4740faa4:	3c064741 	lui	a2,0x4741
4740faa8:	0dd02fd5 	jal	4740bf54 <sys_pm_clear_clk_domain>
4740faac:	24c42590 	addiu	a0,a2,9616
4740fab0:	1630ff75 	bne	s1,s0,4740f888 <sys_set_displayer+0x27c>
4740fab4:	24040001 	li	a0,1
4740fab8:	0dd03b1e 	jal	4740ec78 <_set_tp_enable>
4740fabc:	00000000 	nop
4740fac0:	1000ff72 	b	4740f88c <sys_set_displayer+0x280>
4740fac4:	24030002 	li	v1,2
4740fac8:	0dd04202 	jal	47410808 <__errno>
4740facc:	3c164741 	lui	s6,0x4741
4740fad0:	0dd041ff 	jal	474107fc <getpid>
4740fad4:	0040a821 	move	s5,v0
4740fad8:	8ea50000 	lw	a1,0(s5)
4740fadc:	3c1f4741 	lui	ra,0x4741
4740fae0:	3c194741 	lui	t9,0x4741
4740fae4:	24180415 	li	t8,1045
4740fae8:	26d427d8 	addiu	s4,s6,10200
4740faec:	27e4459c 	addiu	a0,ra,17820
4740faf0:	00403021 	move	a2,v0
4740faf4:	27275a24 	addiu	a3,t9,23076
4740faf8:	afb80010 	sw	t8,16(sp)
4740fafc:	afb40014 	sw	s4,20(sp)
4740fb00:	0dd046c7 	jal	47411b1c <printf>
4740fb04:	afb30018 	sw	s3,24(sp)
4740fb08:	1000ff7c 	b	4740f8fc <sys_set_displayer+0x2f0>
4740fb0c:	00000000 	nop
4740fb10:	8e8b0000 	lw	t3,0(s4)
4740fb14:	240a0001 	li	t2,1
4740fb18:	116a0002 	beq	t3,t2,4740fb24 <sys_set_displayer+0x518>
4740fb1c:	00002021 	move	a0,zero
4740fb20:	24040001 	li	a0,1
4740fb24:	0dd03b32 	jal	4740ecc8 <_notify_dual_tvout_switch>
4740fb28:	00000000 	nop
4740fb2c:	1000ff5c 	b	4740f8a0 <sys_set_displayer+0x294>
4740fb30:	02402021 	move	a0,s2
4740fb34:	0dd03cef 	jal	4740f3bc <sys_set_displayer_offset>
4740fb38:	8fa5109c 	lw	a1,4252(sp)
4740fb3c:	1440fecd 	bnez	v0,4740f674 <sys_set_displayer+0x68>
4740fb40:	00401821 	move	v1,v0
4740fb44:	0dd04202 	jal	47410808 <__errno>
4740fb48:	00000000 	nop
4740fb4c:	0dd041ff 	jal	474107fc <getpid>
4740fb50:	0040a021 	move	s4,v0
4740fb54:	3c0c4741 	lui	t4,0x4741
4740fb58:	3c0b4741 	lui	t3,0x4741
4740fb5c:	8e850000 	lw	a1,0(s4)
4740fb60:	25846094 	addiu	a0,t4,24724
4740fb64:	00403021 	move	a2,v0
4740fb68:	25675a24 	addiu	a3,t3,23076
4740fb6c:	1000ff14 	b	4740f7c0 <sys_set_displayer+0x1b4>
4740fb70:	2403056c 	li	v1,1388
4740fb74:	02402021 	move	a0,s2
4740fb78:	24054662 	li	a1,18018
4740fb7c:	0dd0424a 	jal	47410928 <ioctl>
4740fb80:	02003021 	move	a2,s0
4740fb84:	14400022 	bnez	v0,4740fc10 <sys_set_displayer+0x604>
4740fb88:	8fbf1060 	lw	ra,4192(sp)
4740fb8c:	02003021 	move	a2,s0
4740fb90:	73f58002 	mul	s0,ra,s5
4740fb94:	02402021 	move	a0,s2
4740fb98:	26180007 	addiu	t8,s0,7
4740fb9c:	2a190000 	slti	t9,s0,0
4740fba0:	0319800b 	movn	s0,t8,t9
4740fba4:	001078c3 	sra	t7,s0,0x3
4740fba8:	24055014 	li	a1,20500
4740fbac:	afb6105c 	sw	s6,4188(sp)
4740fbb0:	afaf1064 	sw	t7,4196(sp)
4740fbb4:	0dd0424a 	jal	47410928 <ioctl>
4740fbb8:	afb51058 	sw	s5,4184(sp)
4740fbbc:	5040ff38 	beqzl	v0,4740f8a0 <sys_set_displayer+0x294>
4740fbc0:	02402021 	move	a0,s2
4740fbc4:	0dd04202 	jal	47410808 <__errno>
4740fbc8:	3c164741 	lui	s6,0x4741
4740fbcc:	0dd041ff 	jal	474107fc <getpid>
4740fbd0:	0040a821 	move	s5,v0
4740fbd4:	3c144741 	lui	s4,0x4741
4740fbd8:	8ea50000 	lw	a1,0(s5)
4740fbdc:	26c45dc0 	addiu	a0,s6,24000
4740fbe0:	00403021 	move	a2,v0
4740fbe4:	26875a24 	addiu	a3,s4,23076
4740fbe8:	1000ff3d 	b	4740f8e0 <sys_set_displayer+0x2d4>
4740fbec:	24030451 	li	v1,1105
4740fbf0:	0dd03008 	jal	4740c020 <sys_pm_set_clk_domain>
4740fbf4:	25242590 	addiu	a0,t1,9616
4740fbf8:	5630ff24 	bnel	s1,s0,4740f88c <sys_set_displayer+0x280>
4740fbfc:	24030002 	li	v1,2
4740fc00:	0dd03b1e 	jal	4740ec78 <_set_tp_enable>
4740fc04:	00002021 	move	a0,zero
4740fc08:	1000ff20 	b	4740f88c <sys_set_displayer+0x280>
4740fc0c:	24030002 	li	v1,2
4740fc10:	0dd04202 	jal	47410808 <__errno>
4740fc14:	00000000 	nop
4740fc18:	0dd041ff 	jal	474107fc <getpid>
4740fc1c:	00409821 	move	s3,v0
4740fc20:	3c0e4741 	lui	t6,0x4741
4740fc24:	3c0d4741 	lui	t5,0x4741
4740fc28:	8e650000 	lw	a1,0(s3)
4740fc2c:	25c45dc0 	addiu	a0,t6,24000
4740fc30:	00403021 	move	a2,v0
4740fc34:	25a75a24 	addiu	a3,t5,23076
4740fc38:	1000ff29 	b	4740f8e0 <sys_set_displayer+0x2d4>
4740fc3c:	24030448 	li	v1,1096

4740fc40 <_load_lcd_configs>:
4740fc40:	3c044741 	lui	a0,0x4741
4740fc44:	3c054741 	lui	a1,0x4741
4740fc48:	27bdfee0 	addiu	sp,sp,-288
4740fc4c:	248460d8 	addiu	a0,a0,24792
4740fc50:	24a560e0 	addiu	a1,a1,24800
4740fc54:	afb10114 	sw	s1,276(sp)
4740fc58:	afb00110 	sw	s0,272(sp)
4740fc5c:	afbf0118 	sw	ra,280(sp)
4740fc60:	0dd046b0 	jal	47411ac0 <set_config>
4740fc64:	24060004 	li	a2,4
4740fc68:	3c034742 	lui	v1,0x4742
4740fc6c:	247083b8 	addiu	s0,v1,-31816
4740fc70:	24110018 	li	s1,24
4740fc74:	8e040004 	lw	a0,4(s0)
4740fc78:	8e060010 	lw	a2,16(s0)
4740fc7c:	0dd046b8 	jal	47411ae0 <get_config>
4740fc80:	27a50010 	addiu	a1,sp,16
4740fc84:	2631ffff 	addiu	s1,s1,-1
4740fc88:	04400004 	bltz	v0,4740fc9c <_load_lcd_configs+0x5c>
4740fc8c:	27a50010 	addiu	a1,sp,16
4740fc90:	8e040000 	lw	a0,0(s0)
4740fc94:	0dd046b0 	jal	47411ac0 <set_config>
4740fc98:	8e060010 	lw	a2,16(s0)
4740fc9c:	0621fff5 	bgez	s1,4740fc74 <_load_lcd_configs+0x34>
4740fca0:	26100014 	addiu	s0,s0,20
4740fca4:	8fbf0118 	lw	ra,280(sp)
4740fca8:	8fb10114 	lw	s1,276(sp)
4740fcac:	8fb00110 	lw	s0,272(sp)
4740fcb0:	03e00008 	jr	ra
4740fcb4:	27bd0120 	addiu	sp,sp,288

4740fcb8 <_load_tv_configs>:
4740fcb8:	27bdfee0 	addiu	sp,sp,-288
4740fcbc:	3c024742 	lui	v0,0x4742
4740fcc0:	afb10114 	sw	s1,276(sp)
4740fcc4:	afb00110 	sw	s0,272(sp)
4740fcc8:	afbf0118 	sw	ra,280(sp)
4740fccc:	245083b8 	addiu	s0,v0,-31816
4740fcd0:	24110018 	li	s1,24
4740fcd4:	8e040008 	lw	a0,8(s0)
4740fcd8:	8e060010 	lw	a2,16(s0)
4740fcdc:	0dd046b8 	jal	47411ae0 <get_config>
4740fce0:	27a50010 	addiu	a1,sp,16
4740fce4:	2631ffff 	addiu	s1,s1,-1
4740fce8:	04400004 	bltz	v0,4740fcfc <_load_tv_configs+0x44>
4740fcec:	27a50010 	addiu	a1,sp,16
4740fcf0:	8e040000 	lw	a0,0(s0)
4740fcf4:	0dd046b0 	jal	47411ac0 <set_config>
4740fcf8:	8e060010 	lw	a2,16(s0)
4740fcfc:	0621fff5 	bgez	s1,4740fcd4 <_load_tv_configs+0x1c>
4740fd00:	26100014 	addiu	s0,s0,20
4740fd04:	8fbf0118 	lw	ra,280(sp)
4740fd08:	8fb10114 	lw	s1,276(sp)
4740fd0c:	8fb00110 	lw	s0,272(sp)
4740fd10:	03e00008 	jr	ra
4740fd14:	27bd0120 	addiu	sp,sp,288

4740fd18 <_save_lcd_configs>:
4740fd18:	27bdfee0 	addiu	sp,sp,-288
4740fd1c:	3c024742 	lui	v0,0x4742
4740fd20:	afb20118 	sw	s2,280(sp)
4740fd24:	afb10114 	sw	s1,276(sp)
4740fd28:	afb00110 	sw	s0,272(sp)
4740fd2c:	24120001 	li	s2,1
4740fd30:	245083b8 	addiu	s0,v0,-31816
4740fd34:	24110018 	li	s1,24
4740fd38:	10000003 	b	4740fd48 <_save_lcd_configs+0x30>
4740fd3c:	afbf011c 	sw	ra,284(sp)
4740fd40:	06200010 	bltz	s1,4740fd84 <_save_lcd_configs+0x6c>
4740fd44:	26100014 	addiu	s0,s0,20
4740fd48:	8e03000c 	lw	v1,12(s0)
4740fd4c:	2631ffff 	addiu	s1,s1,-1
4740fd50:	1472fffb 	bne	v1,s2,4740fd40 <_save_lcd_configs+0x28>
4740fd54:	27a50010 	addiu	a1,sp,16
4740fd58:	8e040000 	lw	a0,0(s0)
4740fd5c:	0dd046b8 	jal	47411ae0 <get_config>
4740fd60:	8e060010 	lw	a2,16(s0)
4740fd64:	0440fff6 	bltz	v0,4740fd40 <_save_lcd_configs+0x28>
4740fd68:	27a50010 	addiu	a1,sp,16
4740fd6c:	8e040004 	lw	a0,4(s0)
4740fd70:	8e060010 	lw	a2,16(s0)
4740fd74:	0dd046b0 	jal	47411ac0 <set_config>
4740fd78:	26100014 	addiu	s0,s0,20
4740fd7c:	0623fff3 	bgezl	s1,4740fd4c <_save_lcd_configs+0x34>
4740fd80:	8e03000c 	lw	v1,12(s0)
4740fd84:	8fbf011c 	lw	ra,284(sp)
4740fd88:	8fb20118 	lw	s2,280(sp)
4740fd8c:	8fb10114 	lw	s1,276(sp)
4740fd90:	8fb00110 	lw	s0,272(sp)
4740fd94:	03e00008 	jr	ra
4740fd98:	27bd0120 	addiu	sp,sp,288

4740fd9c <_save_tv_configs>:
4740fd9c:	27bdfee0 	addiu	sp,sp,-288
4740fda0:	3c024742 	lui	v0,0x4742
4740fda4:	afb20118 	sw	s2,280(sp)
4740fda8:	afb10114 	sw	s1,276(sp)
4740fdac:	afb00110 	sw	s0,272(sp)
4740fdb0:	24120001 	li	s2,1
4740fdb4:	245083b8 	addiu	s0,v0,-31816
4740fdb8:	24110018 	li	s1,24
4740fdbc:	10000003 	b	4740fdcc <_save_tv_configs+0x30>
4740fdc0:	afbf011c 	sw	ra,284(sp)
4740fdc4:	06200010 	bltz	s1,4740fe08 <_save_tv_configs+0x6c>
4740fdc8:	26100014 	addiu	s0,s0,20
4740fdcc:	8e03000c 	lw	v1,12(s0)
4740fdd0:	2631ffff 	addiu	s1,s1,-1
4740fdd4:	1472fffb 	bne	v1,s2,4740fdc4 <_save_tv_configs+0x28>
4740fdd8:	27a50010 	addiu	a1,sp,16
4740fddc:	8e040000 	lw	a0,0(s0)
4740fde0:	0dd046b8 	jal	47411ae0 <get_config>
4740fde4:	8e060010 	lw	a2,16(s0)
4740fde8:	0440fff6 	bltz	v0,4740fdc4 <_save_tv_configs+0x28>
4740fdec:	27a50010 	addiu	a1,sp,16
4740fdf0:	8e040008 	lw	a0,8(s0)
4740fdf4:	8e060010 	lw	a2,16(s0)
4740fdf8:	0dd046b0 	jal	47411ac0 <set_config>
4740fdfc:	26100014 	addiu	s0,s0,20
4740fe00:	0623fff3 	bgezl	s1,4740fdd0 <_save_tv_configs+0x34>
4740fe04:	8e03000c 	lw	v1,12(s0)
4740fe08:	8fbf011c 	lw	ra,284(sp)
4740fe0c:	8fb20118 	lw	s2,280(sp)
4740fe10:	8fb10114 	lw	s1,276(sp)
4740fe14:	8fb00110 	lw	s0,272(sp)
4740fe18:	03e00008 	jr	ra
4740fe1c:	27bd0120 	addiu	sp,sp,288

4740fe20 <sys_load_displayer_config>:
4740fe20:	27bdfee8 	addiu	sp,sp,-280
4740fe24:	24020001 	li	v0,1
4740fe28:	10820025 	beq	a0,v0,4740fec0 <sys_load_displayer_config+0xa0>
4740fe2c:	afbf0110 	sw	ra,272(sp)
4740fe30:	10800006 	beqz	a0,4740fe4c <sys_load_displayer_config+0x2c>
4740fe34:	24030002 	li	v1,2
4740fe38:	1083001b 	beq	a0,v1,4740fea8 <sys_load_displayer_config+0x88>
4740fe3c:	8fbf0110 	lw	ra,272(sp)
4740fe40:	00001021 	move	v0,zero
4740fe44:	03e00008 	jr	ra
4740fe48:	27bd0118 	addiu	sp,sp,280
4740fe4c:	3c044741 	lui	a0,0x4741
4740fe50:	248460e4 	addiu	a0,a0,24804
4740fe54:	27a50010 	addiu	a1,sp,16
4740fe58:	0dd046b8 	jal	47411ae0 <get_config>
4740fe5c:	24060100 	li	a2,256
4740fe60:	04400005 	bltz	v0,4740fe78 <sys_load_displayer_config+0x58>
4740fe64:	3c054741 	lui	a1,0x4741
4740fe68:	24a460d8 	addiu	a0,a1,24792
4740fe6c:	24060100 	li	a2,256
4740fe70:	0dd046b0 	jal	47411ac0 <set_config>
4740fe74:	27a50010 	addiu	a1,sp,16
4740fe78:	3c064741 	lui	a2,0x4741
4740fe7c:	24c560e0 	addiu	a1,a2,24800
4740fe80:	0dd044ef 	jal	474113bc <strcmp>
4740fe84:	27a40010 	addiu	a0,sp,16
4740fe88:	14400009 	bnez	v0,4740feb0 <sys_load_displayer_config+0x90>
4740fe8c:	00000000 	nop
4740fe90:	0dd03f10 	jal	4740fc40 <_load_lcd_configs>
4740fe94:	00000000 	nop
4740fe98:	24020001 	li	v0,1
4740fe9c:	8fbf0110 	lw	ra,272(sp)
4740fea0:	03e00008 	jr	ra
4740fea4:	27bd0118 	addiu	sp,sp,280
4740fea8:	0dd03f46 	jal	4740fd18 <_save_lcd_configs>
4740feac:	00000000 	nop
4740feb0:	0dd03f2e 	jal	4740fcb8 <_load_tv_configs>
4740feb4:	00000000 	nop
4740feb8:	1000fff8 	b	4740fe9c <sys_load_displayer_config+0x7c>
4740febc:	24020001 	li	v0,1
4740fec0:	0dd03f67 	jal	4740fd9c <_save_tv_configs>
4740fec4:	00000000 	nop
4740fec8:	0dd03f10 	jal	4740fc40 <_load_lcd_configs>
4740fecc:	00000000 	nop
4740fed0:	1000fff2 	b	4740fe9c <sys_load_displayer_config+0x7c>
4740fed4:	24020001 	li	v0,1

4740fed8 <sys_save_displayer_config>:
4740fed8:	27bdffe8 	addiu	sp,sp,-24
4740fedc:	24020001 	li	v0,1
4740fee0:	1082000e 	beq	a0,v0,4740ff1c <sys_save_displayer_config+0x44>
4740fee4:	afbf0010 	sw	ra,16(sp)
4740fee8:	1080000a 	beqz	a0,4740ff14 <sys_save_displayer_config+0x3c>
4740feec:	8fbf0010 	lw	ra,16(sp)
4740fef0:	24030002 	li	v1,2
4740fef4:	10830003 	beq	a0,v1,4740ff04 <sys_save_displayer_config+0x2c>
4740fef8:	00001021 	move	v0,zero
4740fefc:	03e00008 	jr	ra
4740ff00:	27bd0018 	addiu	sp,sp,24
4740ff04:	0dd03f67 	jal	4740fd9c <_save_tv_configs>
4740ff08:	00000000 	nop
4740ff0c:	24020001 	li	v0,1
4740ff10:	8fbf0010 	lw	ra,16(sp)
4740ff14:	03e00008 	jr	ra
4740ff18:	27bd0018 	addiu	sp,sp,24
4740ff1c:	0dd03f46 	jal	4740fd18 <_save_lcd_configs>
4740ff20:	00000000 	nop
4740ff24:	1000fffa 	b	4740ff10 <sys_save_displayer_config+0x38>
4740ff28:	24020001 	li	v0,1

4740ff2c <sys_displayer_to_string>:
4740ff2c:	2ca30001 	sltiu	v1,a1,1
4740ff30:	2c860001 	sltiu	a2,a0,1
4740ff34:	27bdffe8 	addiu	sp,sp,-24
4740ff38:	00c31025 	or	v0,a2,v1
4740ff3c:	afbf0010 	sw	ra,16(sp)
4740ff40:	1440000e 	bnez	v0,4740ff7c <sys_displayer_to_string+0x50>
4740ff44:	00001821 	move	v1,zero
4740ff48:	8c830000 	lw	v1,0(a0)
4740ff4c:	24070002 	li	a3,2
4740ff50:	50670019 	beql	v1,a3,4740ffb8 <sys_displayer_to_string+0x8c>
4740ff54:	8c840004 	lw	a0,4(a0)
4740ff58:	2c640003 	sltiu	a0,v1,3
4740ff5c:	1480000b 	bnez	a0,4740ff8c <sys_displayer_to_string+0x60>
4740ff60:	24080001 	li	t0,1
4740ff64:	24090004 	li	t1,4
4740ff68:	10690028 	beq	v1,t1,4741000c <sys_displayer_to_string+0xe0>
4740ff6c:	240a0008 	li	t2,8
4740ff70:	106a001c 	beq	v1,t2,4740ffe4 <sys_displayer_to_string+0xb8>
4740ff74:	3c184741 	lui	t8,0x4741
4740ff78:	00001821 	move	v1,zero
4740ff7c:	8fbf0010 	lw	ra,16(sp)
4740ff80:	00601021 	move	v0,v1
4740ff84:	03e00008 	jr	ra
4740ff88:	27bd0018 	addiu	sp,sp,24
4740ff8c:	1468fffb 	bne	v1,t0,4740ff7c <sys_displayer_to_string+0x50>
4740ff90:	00001821 	move	v1,zero
4740ff94:	00a02021 	move	a0,a1
4740ff98:	3c054741 	lui	a1,0x4741
4740ff9c:	0dd044fa 	jal	474113e8 <strcpy>
4740ffa0:	24a560e0 	addiu	a1,a1,24800
4740ffa4:	24030001 	li	v1,1
4740ffa8:	8fbf0010 	lw	ra,16(sp)
4740ffac:	00601021 	move	v0,v1
4740ffb0:	03e00008 	jr	ra
4740ffb4:	27bd0018 	addiu	sp,sp,24
4740ffb8:	240b0105 	li	t3,261
4740ffbc:	108b0003 	beq	a0,t3,4740ffcc <sys_displayer_to_string+0xa0>
4740ffc0:	240c0109 	li	t4,265
4740ffc4:	108c000c 	beq	a0,t4,4740fff8 <sys_displayer_to_string+0xcc>
4740ffc8:	3c0d4741 	lui	t5,0x4741
4740ffcc:	3c0e4741 	lui	t6,0x4741
4740ffd0:	00a02021 	move	a0,a1
4740ffd4:	0dd044fa 	jal	474113e8 <strcpy>
4740ffd8:	25c56100 	addiu	a1,t6,24832
4740ffdc:	1000fff2 	b	4740ffa8 <sys_displayer_to_string+0x7c>
4740ffe0:	24030001 	li	v1,1
4740ffe4:	00a02021 	move	a0,a1
4740ffe8:	0dd044fa 	jal	474113e8 <strcpy>
4740ffec:	270560f0 	addiu	a1,t8,24816
4740fff0:	1000ffed 	b	4740ffa8 <sys_displayer_to_string+0x7c>
4740fff4:	24030001 	li	v1,1
4740fff8:	00a02021 	move	a0,a1
4740fffc:	0dd044fa 	jal	474113e8 <strcpy>
47410000:	25a560f8 	addiu	a1,t5,24824
47410004:	1000ffe8 	b	4740ffa8 <sys_displayer_to_string+0x7c>
47410008:	24030001 	li	v1,1
4741000c:	3c0f4741 	lui	t7,0x4741
47410010:	00a02021 	move	a0,a1
47410014:	0dd044fa 	jal	474113e8 <strcpy>
47410018:	25e56104 	addiu	a1,t7,24836
4741001c:	1000ffe2 	b	4740ffa8 <sys_displayer_to_string+0x7c>
47410020:	24030001 	li	v1,1

47410024 <sys_string_to_displayer>:
47410024:	27bdffd8 	addiu	sp,sp,-40
47410028:	afb1001c 	sw	s1,28(sp)
4741002c:	afb00018 	sw	s0,24(sp)
47410030:	00808821 	move	s1,a0
47410034:	00a08021 	move	s0,a1
47410038:	afbf0024 	sw	ra,36(sp)
4741003c:	0dd03b54 	jal	4740ed50 <get_displayer_num>
47410040:	afb20020 	sw	s2,32(sp)
47410044:	2e240001 	sltiu	a0,s1,1
47410048:	2e020001 	sltiu	v0,s0,1
4741004c:	00821825 	or	v1,a0,v0
47410050:	10600008 	beqz	v1,47410074 <sys_string_to_displayer+0x50>
47410054:	00002021 	move	a0,zero
47410058:	8fbf0024 	lw	ra,36(sp)
4741005c:	8fb20020 	lw	s2,32(sp)
47410060:	8fb1001c 	lw	s1,28(sp)
47410064:	8fb00018 	lw	s0,24(sp)
47410068:	00801021 	move	v0,a0
4741006c:	03e00008 	jr	ra
47410070:	27bd0028 	addiu	sp,sp,40
47410074:	3c054741 	lui	a1,0x4741
47410078:	24a560e0 	addiu	a1,a1,24800
4741007c:	0dd044ef 	jal	474113bc <strcmp>
47410080:	02002021 	move	a0,s0
47410084:	1440000b 	bnez	v0,474100b4 <sys_string_to_displayer+0x90>
47410088:	24060001 	li	a2,1
4741008c:	24040001 	li	a0,1
47410090:	ae260000 	sw	a2,0(s1)
47410094:	ae200004 	sw	zero,4(s1)
47410098:	8fbf0024 	lw	ra,36(sp)
4741009c:	8fb20020 	lw	s2,32(sp)
474100a0:	8fb1001c 	lw	s1,28(sp)
474100a4:	8fb00018 	lw	s0,24(sp)
474100a8:	00801021 	move	v0,a0
474100ac:	03e00008 	jr	ra
474100b0:	27bd0028 	addiu	sp,sp,40
474100b4:	3c074741 	lui	a3,0x4741
474100b8:	24e56100 	addiu	a1,a3,24832
474100bc:	0dd044ef 	jal	474113bc <strcmp>
474100c0:	02002021 	move	a0,s0
474100c4:	14400006 	bnez	v0,474100e0 <sys_string_to_displayer+0xbc>
474100c8:	24020105 	li	v0,261
474100cc:	24090002 	li	t1,2
474100d0:	24040001 	li	a0,1
474100d4:	ae220004 	sw	v0,4(s1)
474100d8:	1000ffdf 	b	47410058 <sys_string_to_displayer+0x34>
474100dc:	ae290000 	sw	t1,0(s1)
474100e0:	3c084741 	lui	t0,0x4741
474100e4:	250560f8 	addiu	a1,t0,24824
474100e8:	0dd044ef 	jal	474113bc <strcmp>
474100ec:	02002021 	move	a0,s0
474100f0:	14400006 	bnez	v0,4741010c <sys_string_to_displayer+0xe8>
474100f4:	24020109 	li	v0,265
474100f8:	24090002 	li	t1,2
474100fc:	24040001 	li	a0,1
47410100:	ae220004 	sw	v0,4(s1)
47410104:	1000ffd4 	b	47410058 <sys_string_to_displayer+0x34>
47410108:	ae290000 	sw	t1,0(s1)
4741010c:	3c0a4741 	lui	t2,0x4741
47410110:	254560f0 	addiu	a1,t2,24816
47410114:	0dd044ef 	jal	474113bc <strcmp>
47410118:	02002021 	move	a0,s0
4741011c:	14400014 	bnez	v0,47410170 <sys_string_to_displayer+0x14c>
47410120:	02002021 	move	a0,s0
47410124:	3c0b4741 	lui	t3,0x4741
47410128:	2572610c 	addiu	s2,t3,24844
4741012c:	27b00010 	addiu	s0,sp,16
47410130:	02402021 	move	a0,s2
47410134:	02002821 	move	a1,s0
47410138:	0dd046b8 	jal	47411ae0 <get_config>
4741013c:	24060004 	li	a2,4
47410140:	04400035 	bltz	v0,47410218 <sys_string_to_displayer+0x1f4>
47410144:	02402021 	move	a0,s2
47410148:	8fa40010 	lw	a0,16(sp)
4741014c:	240d0008 	li	t5,8
47410150:	288c0002 	slti	t4,a0,2
47410154:	15800025 	bnez	t4,474101ec <sys_string_to_displayer+0x1c8>
47410158:	ae2d0000 	sw	t5,0(s1)
4741015c:	3c0f4742 	lui	t7,0x4742
47410160:	8de383a4 	lw	v1,-31836(t7)
47410164:	24040001 	li	a0,1
47410168:	1000ffbb 	b	47410058 <sys_string_to_displayer+0x34>
4741016c:	ae230004 	sw	v1,4(s1)
47410170:	3c104741 	lui	s0,0x4741
47410174:	0dd044ef 	jal	474113bc <strcmp>
47410178:	2605611c 	addiu	a1,s0,24860
4741017c:	10400005 	beqz	v0,47410194 <sys_string_to_displayer+0x170>
47410180:	24020001 	li	v0,1
47410184:	24040001 	li	a0,1
47410188:	ae220000 	sw	v0,0(s1)
4741018c:	1000ffb2 	b	47410058 <sys_string_to_displayer+0x34>
47410190:	ae200004 	sw	zero,4(s1)
47410194:	3c184741 	lui	t8,0x4741
47410198:	27126124 	addiu	s2,t8,24868
4741019c:	27b00010 	addiu	s0,sp,16
474101a0:	02402021 	move	a0,s2
474101a4:	02002821 	move	a1,s0
474101a8:	0dd046b8 	jal	47411ae0 <get_config>
474101ac:	24060004 	li	a2,4
474101b0:	0440001f 	bltz	v0,47410230 <sys_string_to_displayer+0x20c>
474101b4:	02402021 	move	a0,s2
474101b8:	8fa40010 	lw	a0,16(sp)
474101bc:	24190004 	li	t9,4
474101c0:	28920003 	slti	s2,a0,3
474101c4:	1240000f 	beqz	s2,47410204 <sys_string_to_displayer+0x1e0>
474101c8:	ae390000 	sw	t9,0(s1)
474101cc:	3c1f4742 	lui	ra,0x4742
474101d0:	00041880 	sll	v1,a0,0x2
474101d4:	27e283ac 	addiu	v0,ra,-31828
474101d8:	00621821 	addu	v1,v1,v0
474101dc:	8c630000 	lw	v1,0(v1)
474101e0:	24040001 	li	a0,1
474101e4:	1000ff9c 	b	47410058 <sys_string_to_displayer+0x34>
474101e8:	ae230004 	sw	v1,4(s1)
474101ec:	3c0e4742 	lui	t6,0x4742
474101f0:	00041880 	sll	v1,a0,0x2
474101f4:	25c283a4 	addiu	v0,t6,-31836
474101f8:	00621821 	addu	v1,v1,v0
474101fc:	1000fff8 	b	474101e0 <sys_string_to_displayer+0x1bc>
47410200:	8c630000 	lw	v1,0(v1)
47410204:	3c044742 	lui	a0,0x4742
47410208:	8c8383ac 	lw	v1,-31828(a0)
4741020c:	24040001 	li	a0,1
47410210:	1000ff91 	b	47410058 <sys_string_to_displayer+0x34>
47410214:	ae230004 	sw	v1,4(s1)
47410218:	02002821 	move	a1,s0
4741021c:	24060004 	li	a2,4
47410220:	0dd046b0 	jal	47411ac0 <set_config>
47410224:	afa00010 	sw	zero,16(sp)
47410228:	1000ffc8 	b	4741014c <sys_string_to_displayer+0x128>
4741022c:	8fa40010 	lw	a0,16(sp)
47410230:	02002821 	move	a1,s0
47410234:	24060004 	li	a2,4
47410238:	0dd046b0 	jal	47411ac0 <set_config>
4741023c:	afa00010 	sw	zero,16(sp)
47410240:	1000ffde 	b	474101bc <sys_string_to_displayer+0x198>
47410244:	8fa40010 	lw	a0,16(sp)

47410248 <sys_get_default_displayer>:
47410248:	27bdfed0 	addiu	sp,sp,-304
4741024c:	3c024741 	lui	v0,0x4741
47410250:	afb20128 	sw	s2,296(sp)
47410254:	afb10124 	sw	s1,292(sp)
47410258:	00809021 	move	s2,a0
4741025c:	245160d8 	addiu	s1,v0,24792
47410260:	afbf012c 	sw	ra,300(sp)
47410264:	afb00120 	sw	s0,288(sp)
47410268:	27a50020 	addiu	a1,sp,32
4741026c:	24060100 	li	a2,256
47410270:	02202021 	move	a0,s1
47410274:	12400009 	beqz	s2,4741029c <sys_get_default_displayer+0x54>
47410278:	00001021 	move	v0,zero
4741027c:	0dd046b8 	jal	47411ae0 <get_config>
47410280:	00000000 	nop
47410284:	0440000b 	bltz	v0,474102b4 <sys_get_default_displayer+0x6c>
47410288:	00000000 	nop
4741028c:	02402021 	move	a0,s2
47410290:	0dd04009 	jal	47410024 <sys_string_to_displayer>
47410294:	27a50020 	addiu	a1,sp,32
47410298:	24020001 	li	v0,1
4741029c:	8fbf012c 	lw	ra,300(sp)
474102a0:	8fb20128 	lw	s2,296(sp)
474102a4:	8fb10124 	lw	s1,292(sp)
474102a8:	8fb00120 	lw	s0,288(sp)
474102ac:	03e00008 	jr	ra
474102b0:	27bd0130 	addiu	sp,sp,304
474102b4:	0dd04202 	jal	47410808 <__errno>
474102b8:	00000000 	nop
474102bc:	0dd041ff 	jal	474107fc <getpid>
474102c0:	00408021 	move	s0,v0
474102c4:	8e050000 	lw	a1,0(s0)
474102c8:	3c084741 	lui	t0,0x4741
474102cc:	3c074741 	lui	a3,0x4741
474102d0:	3c044741 	lui	a0,0x4741
474102d4:	24090657 	li	t1,1623
474102d8:	250327e8 	addiu	v1,t0,10216
474102dc:	24e75a24 	addiu	a3,a3,23076
474102e0:	24845030 	addiu	a0,a0,20528
474102e4:	00403021 	move	a2,v0
474102e8:	afa90010 	sw	t1,16(sp)
474102ec:	afa30014 	sw	v1,20(sp)
474102f0:	0dd046c7 	jal	47411b1c <printf>
474102f4:	afb10018 	sw	s1,24(sp)
474102f8:	3c054741 	lui	a1,0x4741
474102fc:	27a40020 	addiu	a0,sp,32
47410300:	24a560e0 	addiu	a1,a1,24800
47410304:	0dd0453e 	jal	474114f8 <strncpy>
47410308:	24060100 	li	a2,256
4741030c:	02202021 	move	a0,s1
47410310:	27a50020 	addiu	a1,sp,32
47410314:	0dd046b0 	jal	47411ac0 <set_config>
47410318:	24060100 	li	a2,256
4741031c:	1000ffdc 	b	47410290 <sys_get_default_displayer+0x48>
47410320:	02402021 	move	a0,s2

47410324 <sys_set_default_displayer>:
47410324:	27bdffd8 	addiu	sp,sp,-40
47410328:	afbf0020 	sw	ra,32(sp)
4741032c:	0dd04092 	jal	47410248 <sys_get_default_displayer>
47410330:	27a40010 	addiu	a0,sp,16
47410334:	0dd03baf 	jal	4740eebc <sys_get_displayer>
47410338:	27a40018 	addiu	a0,sp,24
4741033c:	8fa30010 	lw	v1,16(sp)
47410340:	8fa20018 	lw	v0,24(sp)
47410344:	27a40010 	addiu	a0,sp,16
47410348:	10620008 	beq	v1,v0,4741036c <sys_set_default_displayer+0x48>
4741034c:	24050001 	li	a1,1
47410350:	0dd03d83 	jal	4740f60c <sys_set_displayer>
47410354:	00000000 	nop
47410358:	00402821 	move	a1,v0
4741035c:	8fbf0020 	lw	ra,32(sp)
47410360:	00a01021 	move	v0,a1
47410364:	03e00008 	jr	ra
47410368:	27bd0028 	addiu	sp,sp,40
4741036c:	8fa70014 	lw	a3,20(sp)
47410370:	8fa6001c 	lw	a2,28(sp)
47410374:	10e6fffa 	beq	a3,a2,47410360 <sys_set_default_displayer+0x3c>
47410378:	8fbf0020 	lw	ra,32(sp)
4741037c:	0dd03d83 	jal	4740f60c <sys_set_displayer>
47410380:	00000000 	nop
47410384:	1000fff5 	b	4741035c <sys_set_default_displayer+0x38>
47410388:	00402821 	move	a1,v0

4741038c <sys_detect_displayer>:
4741038c:	27bdffb8 	addiu	sp,sp,-72
47410390:	afb30034 	sw	s3,52(sp)
47410394:	afbf0044 	sw	ra,68(sp)
47410398:	afb60040 	sw	s6,64(sp)
4741039c:	afb5003c 	sw	s5,60(sp)
474103a0:	afb40038 	sw	s4,56(sp)
474103a4:	afb20030 	sw	s2,48(sp)
474103a8:	afb1002c 	sw	s1,44(sp)
474103ac:	afb00028 	sw	s0,40(sp)
474103b0:	00809821 	move	s3,a0
474103b4:	10800040 	beqz	a0,474104b8 <sys_detect_displayer+0x12c>
474103b8:	00001021 	move	v0,zero
474103bc:	3c044741 	lui	a0,0x4741
474103c0:	0dd046c7 	jal	47411b1c <printf>
474103c4:	24846138 	addiu	a0,a0,24888
474103c8:	3c034741 	lui	v1,0x4741
474103cc:	2471615c 	addiu	s1,v1,24924
474103d0:	24020001 	li	v0,1
474103d4:	ae620000 	sw	v0,0(s3)
474103d8:	ae600004 	sw	zero,4(s3)
474103dc:	02202021 	move	a0,s1
474103e0:	0dd04250 	jal	47410940 <open>
474103e4:	24050002 	li	a1,2
474103e8:	0440005b 	bltz	v0,47410558 <sys_detect_displayer+0x1cc>
474103ec:	00409021 	move	s2,v0
474103f0:	3c054741 	lui	a1,0x4741
474103f4:	24b46170 	addiu	s4,a1,24944
474103f8:	02802021 	move	a0,s4
474103fc:	0dd04250 	jal	47410940 <open>
47410400:	24050002 	li	a1,2
47410404:	04400036 	bltz	v0,474104e0 <sys_detect_displayer+0x154>
47410408:	00408821 	move	s1,v0
4741040c:	00008021 	move	s0,zero
47410410:	24160001 	li	s6,1
47410414:	3c154741 	lui	s5,0x4741
47410418:	3c144741 	lui	s4,0x4741
4741041c:	02402021 	move	a0,s2
47410420:	24054706 	li	a1,18182
47410424:	0dd0424a 	jal	47410928 <ioctl>
47410428:	27a60020 	addiu	a2,sp,32
4741042c:	26100001 	addiu	s0,s0,1
47410430:	14400006 	bnez	v0,4741044c <sys_detect_displayer+0xc0>
47410434:	26a4617c 	addiu	a0,s5,24956
47410438:	0dd046c7 	jal	47411b1c <printf>
4741043c:	8fa50020 	lw	a1,32(sp)
47410440:	8fb80020 	lw	t8,32(sp)
47410444:	13160057 	beq	t8,s6,474105a4 <sys_detect_displayer+0x218>
47410448:	24020008 	li	v0,8
4741044c:	02202021 	move	a0,s1
47410450:	24054706 	li	a1,18182
47410454:	0dd0424a 	jal	47410928 <ioctl>
47410458:	27a60020 	addiu	a2,sp,32
4741045c:	14400008 	bnez	v0,47410480 <sys_detect_displayer+0xf4>
47410460:	2684618c 	addiu	a0,s4,24972
47410464:	0dd046c7 	jal	47411b1c <printf>
47410468:	8fa50020 	lw	a1,32(sp)
4741046c:	8fa30020 	lw	v1,32(sp)
47410470:	1076004e 	beq	v1,s6,474105ac <sys_detect_displayer+0x220>
47410474:	24190002 	li	t9,2
47410478:	50790007 	beql	v1,t9,47410498 <sys_detect_displayer+0x10c>
4741047c:	ae630000 	sw	v1,0(s3)
47410480:	3c020003 	lui	v0,0x3
47410484:	0dd04217 	jal	4741085c <usleep>
47410488:	34440d40 	ori	a0,v0,0xd40
4741048c:	2a1f0005 	slti	ra,s0,5
47410490:	57e0ffe3 	bnezl	ra,47410420 <sys_detect_displayer+0x94>
47410494:	02402021 	move	a0,s2
47410498:	0dd0422c 	jal	474108b0 <close>
4741049c:	02202021 	move	a0,s1
474104a0:	02402021 	move	a0,s2
474104a4:	0dd0422c 	jal	474108b0 <close>
474104a8:	3c124741 	lui	s2,0x4741
474104ac:	0dd046c7 	jal	47411b1c <printf>
474104b0:	264461a8 	addiu	a0,s2,25000
474104b4:	24020001 	li	v0,1
474104b8:	8fbf0044 	lw	ra,68(sp)
474104bc:	8fb60040 	lw	s6,64(sp)
474104c0:	8fb5003c 	lw	s5,60(sp)
474104c4:	8fb40038 	lw	s4,56(sp)
474104c8:	8fb30034 	lw	s3,52(sp)
474104cc:	8fb20030 	lw	s2,48(sp)
474104d0:	8fb1002c 	lw	s1,44(sp)
474104d4:	8fb00028 	lw	s0,40(sp)
474104d8:	03e00008 	jr	ra
474104dc:	27bd0048 	addiu	sp,sp,72
474104e0:	0dd04202 	jal	47410808 <__errno>
474104e4:	00000000 	nop
474104e8:	0dd041ff 	jal	474107fc <getpid>
474104ec:	00408821 	move	s1,v0
474104f0:	8e250000 	lw	a1,0(s1)
474104f4:	3c0f4741 	lui	t7,0x4741
474104f8:	3c0e4741 	lui	t6,0x4741
474104fc:	3c0c4741 	lui	t4,0x4741
47410500:	25e4459c 	addiu	a0,t7,17820
47410504:	240d0752 	li	t5,1874
47410508:	258b2804 	addiu	t3,t4,10244
4741050c:	00403021 	move	a2,v0
47410510:	25c75a24 	addiu	a3,t6,23076
47410514:	afad0010 	sw	t5,16(sp)
47410518:	afab0014 	sw	t3,20(sp)
4741051c:	0dd046c7 	jal	47411b1c <printf>
47410520:	afb40018 	sw	s4,24(sp)
47410524:	0dd0422c 	jal	474108b0 <close>
47410528:	02402021 	move	a0,s2
4741052c:	00001021 	move	v0,zero
47410530:	8fbf0044 	lw	ra,68(sp)
47410534:	8fb60040 	lw	s6,64(sp)
47410538:	8fb5003c 	lw	s5,60(sp)
4741053c:	8fb40038 	lw	s4,56(sp)
47410540:	8fb30034 	lw	s3,52(sp)
47410544:	8fb20030 	lw	s2,48(sp)
47410548:	8fb1002c 	lw	s1,44(sp)
4741054c:	8fb00028 	lw	s0,40(sp)
47410550:	03e00008 	jr	ra
47410554:	27bd0048 	addiu	sp,sp,72
47410558:	0dd04202 	jal	47410808 <__errno>
4741055c:	00000000 	nop
47410560:	0dd041ff 	jal	474107fc <getpid>
47410564:	00408021 	move	s0,v0
47410568:	8e050000 	lw	a1,0(s0)
4741056c:	3c064741 	lui	a2,0x4741
47410570:	3c094741 	lui	t1,0x4741
47410574:	3c074741 	lui	a3,0x4741
47410578:	24c4459c 	addiu	a0,a2,17820
4741057c:	240a074b 	li	t2,1867
47410580:	25282804 	addiu	t0,t1,10244
47410584:	00403021 	move	a2,v0
47410588:	24e75a24 	addiu	a3,a3,23076
4741058c:	afaa0010 	sw	t2,16(sp)
47410590:	afa80014 	sw	t0,20(sp)
47410594:	0dd046c7 	jal	47411b1c <printf>
47410598:	afb10018 	sw	s1,24(sp)
4741059c:	1000ffe4 	b	47410530 <sys_detect_displayer+0x1a4>
474105a0:	00001021 	move	v0,zero
474105a4:	1000ffbc 	b	47410498 <sys_detect_displayer+0x10c>
474105a8:	ae620000 	sw	v0,0(s3)
474105ac:	24020004 	li	v0,4
474105b0:	1000ffb9 	b	47410498 <sys_detect_displayer+0x10c>
474105b4:	ae620000 	sw	v0,0(s3)

474105b8 <int_sqrt>:
474105b8:	00802821 	move	a1,a0
474105bc:	00003021 	move	a2,zero
474105c0:	00002021 	move	a0,zero
474105c4:	2407000f 	li	a3,15
474105c8:	00063040 	sll	a2,a2,0x1
474105cc:	00054782 	srl	t0,a1,0x1e
474105d0:	00042080 	sll	a0,a0,0x2
474105d4:	00061840 	sll	v1,a2,0x1
474105d8:	00882021 	addu	a0,a0,t0
474105dc:	24630001 	addiu	v1,v1,1
474105e0:	0083102b 	sltu	v0,a0,v1
474105e4:	24e7ffff 	addiu	a3,a3,-1
474105e8:	14400003 	bnez	v0,474105f8 <int_sqrt+0x40>
474105ec:	00052880 	sll	a1,a1,0x2
474105f0:	00832023 	subu	a0,a0,v1
474105f4:	24c60001 	addiu	a2,a2,1
474105f8:	04e3fff4 	bgezl	a3,474105cc <int_sqrt+0x14>
474105fc:	00063040 	sll	a2,a2,0x1
47410600:	03e00008 	jr	ra
47410604:	30c2ffff 	andi	v0,a2,0xffff

47410608 <basename>:
47410608:	27bdffe8 	addiu	sp,sp,-24
4741060c:	2405002f 	li	a1,47
47410610:	afbf0014 	sw	ra,20(sp)
47410614:	afb00010 	sw	s0,16(sp)
47410618:	0dd04553 	jal	4741154c <strrchr>
4741061c:	00808021 	move	s0,a0
47410620:	24430001 	addiu	v1,v0,1
47410624:	0062800b 	movn	s0,v1,v0
47410628:	02001021 	move	v0,s0
4741062c:	8fbf0014 	lw	ra,20(sp)
47410630:	8fb00010 	lw	s0,16(sp)
47410634:	03e00008 	jr	ra
47410638:	27bd0018 	addiu	sp,sp,24

4741063c <dirname>:
4741063c:	27bdffe8 	addiu	sp,sp,-24
47410640:	afb00010 	sw	s0,16(sp)
47410644:	afbf0014 	sw	ra,20(sp)
47410648:	2405002f 	li	a1,47
4741064c:	00808021 	move	s0,a0
47410650:	10800004 	beqz	a0,47410664 <dirname+0x28>
47410654:	00003021 	move	a2,zero
47410658:	0dd04553 	jal	4741154c <strrchr>
4741065c:	00000000 	nop
47410660:	00403021 	move	a2,v0
47410664:	00d02826 	xor	a1,a2,s0
47410668:	2ca20001 	sltiu	v0,a1,1
4741066c:	0006202b 	sltu	a0,zero,a2
47410670:	00821824 	and	v1,a0,v0
47410674:	14600006 	bnez	v1,47410690 <dirname+0x54>
47410678:	24c20001 	addiu	v0,a2,1
4741067c:	50c0000c 	beqzl	a2,474106b0 <dirname+0x74>
47410680:	3c064741 	lui	a2,0x4741
47410684:	80c80001 	lb	t0,1(a2)
47410688:	2d070001 	sltiu	a3,t0,1
4741068c:	00c71021 	addu	v0,a2,a3
47410690:	10400006 	beqz	v0,474106ac <dirname+0x70>
47410694:	8fbf0014 	lw	ra,20(sp)
47410698:	a0400000 	sb	zero,0(v0)
4741069c:	02001021 	move	v0,s0
474106a0:	8fb00010 	lw	s0,16(sp)
474106a4:	03e00008 	jr	ra
474106a8:	27bd0018 	addiu	sp,sp,24
474106ac:	3c064741 	lui	a2,0x4741
474106b0:	24d0281c 	addiu	s0,a2,10268
474106b4:	02001021 	move	v0,s0
474106b8:	8fbf0014 	lw	ra,20(sp)
474106bc:	8fb00010 	lw	s0,16(sp)
474106c0:	03e00008 	jr	ra
474106c4:	27bd0018 	addiu	sp,sp,24

474106c8 <get_picregion_frame>:
474106c8:	3c03000d 	lui	v1,0xd
474106cc:	34630008 	ori	v1,v1,0x8
474106d0:	0000000c 	syscall	# syscall 0x000d0008 get_picregion_frame
474106d4:	00000000 	nop

474106d8 <__do_global_dtors_aux>:
474106d8:	27bdffe0 	addiu	sp,sp,-32
474106dc:	afbf001c 	sw	ra,28(sp)
474106e0:	afbe0018 	sw	s8,24(sp)
474106e4:	03a0f021 	move	s8,sp
474106e8:	3c024741 	lui	v0,0x4741
474106ec:	24427010 	addiu	v0,v0,28688
474106f0:	afc20010 	sw	v0,16(s8)
474106f4:	8fc20010 	lw	v0,16(s8)
474106f8:	8c420000 	lw	v0,0(v0)
474106fc:	1040000a 	beqz	v0,47410728 <__do_global_dtors_aux+0x50>
47410700:	00000000 	nop
47410704:	8fc20010 	lw	v0,16(s8)
47410708:	8c420000 	lw	v0,0(v0)
4741070c:	0040f809 	jalr	v0
47410710:	00000000 	nop
47410714:	8fc20010 	lw	v0,16(s8)
47410718:	24420004 	addiu	v0,v0,4
4741071c:	afc20010 	sw	v0,16(s8)
47410720:	1000fff4 	b	474106f4 <__do_global_dtors_aux+0x1c>
47410724:	00000000 	nop
47410728:	03c0e821 	move	sp,s8
4741072c:	8fbf001c 	lw	ra,28(sp)
47410730:	8fbe0018 	lw	s8,24(sp)
47410734:	27bd0020 	addiu	sp,sp,32
47410738:	03e00008 	jr	ra
4741073c:	00000000 	nop

47410740 <__do_global_ctors_aux>:
47410740:	27bdffe0 	addiu	sp,sp,-32
47410744:	afbf001c 	sw	ra,28(sp)
47410748:	afbe0018 	sw	s8,24(sp)
4741074c:	03a0f021 	move	s8,sp
47410750:	3c024741 	lui	v0,0x4741
47410754:	24427004 	addiu	v0,v0,28676
47410758:	afc20010 	sw	v0,16(s8)
4741075c:	8fc20010 	lw	v0,16(s8)
47410760:	8c420000 	lw	v0,0(v0)
47410764:	1040000a 	beqz	v0,47410790 <__do_global_ctors_aux+0x50>
47410768:	00000000 	nop
4741076c:	8fc20010 	lw	v0,16(s8)
47410770:	8c420000 	lw	v0,0(v0)
47410774:	0040f809 	jalr	v0
47410778:	00000000 	nop
4741077c:	8fc20010 	lw	v0,16(s8)
47410780:	24420004 	addiu	v0,v0,4
47410784:	afc20010 	sw	v0,16(s8)
47410788:	1000fff4 	b	4741075c <__do_global_ctors_aux+0x1c>
4741078c:	00000000 	nop
47410790:	03c0e821 	move	sp,s8
47410794:	8fbf001c 	lw	ra,28(sp)
47410798:	8fbe0018 	lw	s8,24(sp)
4741079c:	27bd0020 	addiu	sp,sp,32
474107a0:	03e00008 	jr	ra
474107a4:	00000000 	nop

474107a8 <sem_close>:
474107a8:	3c030007 	lui	v1,0x7
474107ac:	346300a1 	ori	v1,v1,0xa1
474107b0:	0000000c 	syscall	# syscall 0x000700a1 sem_close

474107b4 <sem_unlink>:
474107b4:	3c030007 	lui	v1,0x7
474107b8:	346300a2 	ori	v1,v1,0xa2
474107bc:	0000000c 	syscall	# syscall 0x000700a2 sem_unlink

474107c0 <sem_init>:
474107c0:	3c030007 	lui	v1,0x7
474107c4:	346300a3 	ori	v1,v1,0xa3
474107c8:	0000000c 	syscall	# syscall 0x000700a3 sem_init

474107cc <sem_destroy>:
474107cc:	3c030007 	lui	v1,0x7
474107d0:	346300a4 	ori	v1,v1,0xa4
474107d4:	0000000c 	syscall	# syscall 0x000700a4 sem_destroy

474107d8 <sem_wait>:
474107d8:	3c030007 	lui	v1,0x7
474107dc:	346300a6 	ori	v1,v1,0xa6
474107e0:	0000000c 	syscall	# syscall 0x000700a6 sem_wait

474107e4 <sem_timedwait>:
474107e4:	3c030007 	lui	v1,0x7
474107e8:	346300a8 	ori	v1,v1,0xa8
474107ec:	0000000c 	syscall	# syscall 0x000700a8 sem_timedwait

474107f0 <sem_post>:
474107f0:	3c030007 	lui	v1,0x7
474107f4:	346300a9 	ori	v1,v1,0xa9
474107f8:	0000000c 	syscall	# syscall 0x000700a9 sem_post

474107fc <getpid>:
474107fc:	3c030007 	lui	v1,0x7
47410800:	34630016 	ori	v1,v1,0x16
47410804:	0000000c 	syscall	# syscall 0x00070016 libc_sys_api_16

47410808 <__errno>:
47410808:	3c030007 	lui	v1,0x7
4741080c:	34630024 	ori	v1,v1,0x24
47410810:	0000000c 	syscall	# syscall 0x00070024 libc_sys_api_24

47410814 <mq_open>:
47410814:	3c030007 	lui	v1,0x7
47410818:	34630030 	ori	v1,v1,0x30
4741081c:	0000000c 	syscall	# syscall 0x00070030 mq_open

47410820 <mq_close>:
47410820:	3c030007 	lui	v1,0x7
47410824:	34630031 	ori	v1,v1,0x31
47410828:	0000000c 	syscall	# syscall 0x00070031 mq_close

4741082c <mq_unlink>:
4741082c:	3c030007 	lui	v1,0x7
47410830:	34630032 	ori	v1,v1,0x32
47410834:	0000000c 	syscall	# syscall 0x00070032 mq_unlink

47410838 <mq_send>:
47410838:	3c030007 	lui	v1,0x7
4741083c:	34630033 	ori	v1,v1,0x33
47410840:	0000000c 	syscall	# syscall 0x00070033 mq_send

47410844 <mq_receive>:
47410844:	3c030007 	lui	v1,0x7
47410848:	34630035 	ori	v1,v1,0x35
4741084c:	0000000c 	syscall	# syscall 0x00070035 mq_receive

47410850 <mq_getattr>:
47410850:	3c030007 	lui	v1,0x7
47410854:	34630038 	ori	v1,v1,0x38
47410858:	0000000c 	syscall	# syscall 0x00070038 mq_getattr

4741085c <usleep>:
4741085c:	3c030007 	lui	v1,0x7
47410860:	34630084 	ori	v1,v1,0x84
47410864:	0000000c 	syscall	# syscall 0x00070084 usleep

47410868 <mmap>:
47410868:	3c030007 	lui	v1,0x7
4741086c:	34630095 	ori	v1,v1,0x95
47410870:	0000000c 	syscall	# syscall 0x00070095 mmap

47410874 <shm_open>:
47410874:	3c030007 	lui	v1,0x7
47410878:	34630098 	ori	v1,v1,0x98
4741087c:	0000000c 	syscall	# syscall 0x00070098 shm_open

47410880 <shm_unlink>:
47410880:	3c030007 	lui	v1,0x7
47410884:	34630099 	ori	v1,v1,0x99
47410888:	0000000c 	syscall	# syscall 0x00070099 shm_unlink

4741088c <sem_open>:
4741088c:	3c030007 	lui	v1,0x7
47410890:	346300a0 	ori	v1,v1,0xa0
47410894:	0000000c 	syscall	# syscall 0x000700a0 sem_open

47410898 <ftruncate>:
47410898:	3c030006 	lui	v1,0x6
4741089c:	3463000d 	ori	v1,v1,0xd
474108a0:	0000000c 	syscall	# syscall 0x0006000d ftruncate

474108a4 <mkdir>:
474108a4:	3c030006 	lui	v1,0x6
474108a8:	3463000f 	ori	v1,v1,0xf
474108ac:	0000000c 	syscall	# syscall 0x0006000f mkdir

474108b0 <close>:
474108b0:	3c030006 	lui	v1,0x6
474108b4:	34630001 	ori	v1,v1,0x1
474108b8:	0000000c 	syscall	# syscall 0x00060001 close

474108bc <stat>:
474108bc:	3c030006 	lui	v1,0x6
474108c0:	34630012 	ori	v1,v1,0x12
474108c4:	0000000c 	syscall	# syscall 0x00060012 stat

474108c8 <fopen>:
474108c8:	3c030006 	lui	v1,0x6
474108cc:	34630014 	ori	v1,v1,0x14
474108d0:	0000000c 	syscall	# syscall 0x00060014 fopen

474108d4 <fclose>:
474108d4:	3c030006 	lui	v1,0x6
474108d8:	34630015 	ori	v1,v1,0x15
474108dc:	0000000c 	syscall	# syscall 0x00060015 fclose

474108e0 <fread>:
474108e0:	3c030006 	lui	v1,0x6
474108e4:	34630019 	ori	v1,v1,0x19
474108e8:	0000000c 	syscall	# syscall 0x00060019 fread

474108ec <read>:
474108ec:	3c030006 	lui	v1,0x6
474108f0:	34630002 	ori	v1,v1,0x2
474108f4:	0000000c 	syscall	# syscall 0x00060002 read

474108f8 <fseek>:
474108f8:	3c030006 	lui	v1,0x6
474108fc:	34630020 	ori	v1,v1,0x20
47410900:	0000000c 	syscall	# syscall 0x00060020 fseek

47410904 <ftell>:
47410904:	3c030006 	lui	v1,0x6
47410908:	34630022 	ori	v1,v1,0x22
4741090c:	0000000c 	syscall	# syscall 0x00060022 ftell

47410910 <write>:
47410910:	3c030006 	lui	v1,0x6
47410914:	34630003 	ori	v1,v1,0x3
47410918:	0000000c 	syscall	# syscall 0x00060003 write

4741091c <lseek>:
4741091c:	3c030006 	lui	v1,0x6
47410920:	34630004 	ori	v1,v1,0x4
47410924:	0000000c 	syscall	# syscall 0x00060004 lseek

47410928 <ioctl>:
47410928:	3c030006 	lui	v1,0x6
4741092c:	3463003f 	ori	v1,v1,0x3f
47410930:	0000000c 	syscall	# syscall 0x0006003f ioctl

47410934 <remove>:
47410934:	3c030006 	lui	v1,0x6
47410938:	34630007 	ori	v1,v1,0x7
4741093c:	0000000c 	syscall	# syscall 0x00060007 remove

47410940 <open>:
47410940:	3c030006 	lui	v1,0x6
47410944:	0000000c 	syscall	# syscall 0x00060000 open

47410948 <sprintf>:
47410948:	27bdffe8 	addiu	sp,sp,-24
4741094c:	afa60020 	sw	a2,32(sp)
47410950:	27a60020 	addiu	a2,sp,32
47410954:	afbf0010 	sw	ra,16(sp)
47410958:	afa70024 	sw	a3,36(sp)
4741095c:	0dd0430c 	jal	47410c30 <vsprintf>
47410960:	afa5001c 	sw	a1,28(sp)
47410964:	8fbf0010 	lw	ra,16(sp)
47410968:	03e00008 	jr	ra
4741096c:	27bd0018 	addiu	sp,sp,24

47410970 <skip_atoi>:
47410970:	8c870000 	lw	a3,0(a0)
47410974:	00804821 	move	t1,a0
47410978:	90e50000 	lbu	a1,0(a3)
4741097c:	00004021 	move	t0,zero
47410980:	24a4ffd0 	addiu	a0,a1,-48
47410984:	308300ff 	andi	v1,a0,0xff
47410988:	2c62000a 	sltiu	v0,v1,10
4741098c:	1040000f 	beqz	v0,474109cc <skip_atoi+0x5c>
47410990:	00e03021 	move	a2,a3
47410994:	24c60001 	addiu	a2,a2,1
47410998:	ad260000 	sw	a2,0(t1)
4741099c:	24e70001 	addiu	a3,a3,1
474109a0:	7c056c20 	seb	t5,a1
474109a4:	90e50000 	lbu	a1,0(a3)
474109a8:	0008c080 	sll	t8,t0,0x2
474109ac:	03087821 	addu	t7,t8,t0
474109b0:	24aeffd0 	addiu	t6,a1,-48
474109b4:	31c800ff 	andi	t0,t6,0xff
474109b8:	000f6040 	sll	t4,t7,0x1
474109bc:	018d5821 	addu	t3,t4,t5
474109c0:	2d0a000a 	sltiu	t2,t0,10
474109c4:	1540fff3 	bnez	t2,47410994 <skip_atoi+0x24>
474109c8:	2568ffd0 	addiu	t0,t3,-48
474109cc:	03e00008 	jr	ra
474109d0:	01001021 	move	v0,t0

474109d4 <number_signed>:
474109d4:	27bdffb8 	addiu	sp,sp,-72
474109d8:	8fab005c 	lw	t3,92(sp)
474109dc:	3c024741 	lui	v0,0x4741
474109e0:	31630040 	andi	v1,t3,0x40
474109e4:	00804021 	move	t0,a0
474109e8:	244d61cc 	addiu	t5,v0,25036
474109ec:	10600003 	beqz	v1,474109fc <number_signed+0x28>
474109f0:	8fb80058 	lw	t8,88(sp)
474109f4:	3c044741 	lui	a0,0x4741
474109f8:	248d61f4 	addiu	t5,a0,25076
474109fc:	31690010 	andi	t1,t3,0x10
47410a00:	11200003 	beqz	t1,47410a10 <number_signed+0x3c>
47410a04:	24cefffe 	addiu	t6,a2,-2
47410a08:	240afffe 	li	t2,-2
47410a0c:	016a5824 	and	t3,t3,t2
47410a10:	2dcc0023 	sltiu	t4,t6,35
47410a14:	11800050 	beqz	t4,47410b58 <number_signed+0x184>
47410a18:	00001821 	move	v1,zero
47410a1c:	240f0020 	li	t7,32
47410a20:	31630001 	andi	v1,t3,0x1
47410a24:	240c0030 	li	t4,48
47410a28:	31790002 	andi	t9,t3,0x2
47410a2c:	01e3600a 	movz	t4,t7,v1
47410a30:	17200064 	bnez	t9,47410bc4 <number_signed+0x1f0>
47410a34:	00007821 	move	t7,zero
47410a38:	316e0020 	andi	t6,t3,0x20
47410a3c:	11c00007 	beqz	t6,47410a5c <number_signed+0x88>
47410a40:	00005021 	move	t2,zero
47410a44:	24090010 	li	t1,16
47410a48:	10c9006e 	beq	a2,t1,47410c04 <number_signed+0x230>
47410a4c:	38d90008 	xori	t9,a2,0x8
47410a50:	2f2a0001 	sltiu	t2,t9,1
47410a54:	00ea3823 	subu	a3,a3,t2
47410a58:	00005021 	move	t2,zero
47410a5c:	14a00041 	bnez	a1,47410b64 <number_signed+0x190>
47410a60:	03a04821 	move	t1,sp
47410a64:	24050030 	li	a1,48
47410a68:	240a0001 	li	t2,1
47410a6c:	a3a50000 	sb	a1,0(sp)
47410a70:	030a482a 	slt	t1,t8,t2
47410a74:	01402021 	move	a0,t2
47410a78:	0309200a 	movz	a0,t8,t1
47410a7c:	31780011 	andi	t8,t3,0x11
47410a80:	17000008 	bnez	t8,47410aa4 <number_signed+0xd0>
47410a84:	00e43823 	subu	a3,a3,a0
47410a88:	18e00006 	blez	a3,47410aa4 <number_signed+0xd0>
47410a8c:	00000000 	nop
47410a90:	24020020 	li	v0,32
47410a94:	24e7ffff 	addiu	a3,a3,-1
47410a98:	a1020000 	sb	v0,0(t0)
47410a9c:	1ce0fffd 	bgtz	a3,47410a94 <number_signed+0xc0>
47410aa0:	25080001 	addiu	t0,t0,1
47410aa4:	11e00003 	beqz	t7,47410ab4 <number_signed+0xe0>
47410aa8:	00000000 	nop
47410aac:	a10f0000 	sb	t7,0(t0)
47410ab0:	25080001 	addiu	t0,t0,1
47410ab4:	51c00007 	beqzl	t6,47410ad4 <number_signed+0x100>
47410ab8:	316d0010 	andi	t5,t3,0x10
47410abc:	240e0008 	li	t6,8
47410ac0:	10ce004c 	beq	a2,t6,47410bf4 <number_signed+0x220>
47410ac4:	240f0010 	li	t7,16
47410ac8:	10cf0054 	beq	a2,t7,47410c1c <number_signed+0x248>
47410acc:	24030030 	li	v1,48
47410ad0:	316d0010 	andi	t5,t3,0x10
47410ad4:	15a00008 	bnez	t5,47410af8 <number_signed+0x124>
47410ad8:	0144582a 	slt	t3,t2,a0
47410adc:	10000003 	b	47410aec <number_signed+0x118>
47410ae0:	00000000 	nop
47410ae4:	24e7ffff 	addiu	a3,a3,-1
47410ae8:	25080001 	addiu	t0,t0,1
47410aec:	5ce0fffd 	bgtzl	a3,47410ae4 <number_signed+0x110>
47410af0:	a10c0000 	sb	t4,0(t0)
47410af4:	0144582a 	slt	t3,t2,a0
47410af8:	11600007 	beqz	t3,47410b18 <number_signed+0x144>
47410afc:	00000000 	nop
47410b00:	24030030 	li	v1,48
47410b04:	2484ffff 	addiu	a0,a0,-1
47410b08:	0144602a 	slt	t4,t2,a0
47410b0c:	a1030000 	sb	v1,0(t0)
47410b10:	1580fffc 	bnez	t4,47410b04 <number_signed+0x130>
47410b14:	25080001 	addiu	t0,t0,1
47410b18:	19400008 	blez	t2,47410b3c <number_signed+0x168>
47410b1c:	00000000 	nop
47410b20:	015d1821 	addu	v1,t2,sp
47410b24:	2463ffff 	addiu	v1,v1,-1
47410b28:	90640000 	lbu	a0,0(v1)
47410b2c:	254affff 	addiu	t2,t2,-1
47410b30:	a1040000 	sb	a0,0(t0)
47410b34:	1d40fffb 	bgtz	t2,47410b24 <number_signed+0x150>
47410b38:	25080001 	addiu	t0,t0,1
47410b3c:	18e00005 	blez	a3,47410b54 <number_signed+0x180>
47410b40:	24020020 	li	v0,32
47410b44:	24e7ffff 	addiu	a3,a3,-1
47410b48:	a1020000 	sb	v0,0(t0)
47410b4c:	1ce0fffd 	bgtz	a3,47410b44 <number_signed+0x170>
47410b50:	25080001 	addiu	t0,t0,1
47410b54:	01001821 	move	v1,t0
47410b58:	00601021 	move	v0,v1
47410b5c:	03e00008 	jr	ra
47410b60:	27bd0048 	addiu	sp,sp,72
47410b64:	00a6001a 	div	zero,a1,a2
47410b68:	00c001f4 	teq	a2,zero,0x7
47410b6c:	254a0001 	addiu	t2,t2,1
47410b70:	0000c810 	mfhi	t9
47410b74:	00002012 	mflo	a0
47410b78:	032d1021 	addu	v0,t9,t5
47410b7c:	90430000 	lbu	v1,0(v0)
47410b80:	00002812 	mflo	a1
47410b84:	a1230000 	sb	v1,0(t1)
47410b88:	1080ffb9 	beqz	a0,47410a70 <number_signed+0x9c>
47410b8c:	25290001 	addiu	t1,t1,1
47410b90:	00a6001a 	div	zero,a1,a2
47410b94:	00c001f4 	teq	a2,zero,0x7
47410b98:	254a0001 	addiu	t2,t2,1
47410b9c:	0000c810 	mfhi	t9
47410ba0:	00002012 	mflo	a0
47410ba4:	032d1021 	addu	v0,t9,t5
47410ba8:	90430000 	lbu	v1,0(v0)
47410bac:	00002812 	mflo	a1
47410bb0:	a1230000 	sb	v1,0(t1)
47410bb4:	1480ffeb 	bnez	a0,47410b64 <number_signed+0x190>
47410bb8:	25290001 	addiu	t1,t1,1
47410bbc:	1000ffad 	b	47410a74 <number_signed+0xa0>
47410bc0:	030a482a 	slt	t1,t8,t2
47410bc4:	04a00011 	bltz	a1,47410c0c <number_signed+0x238>
47410bc8:	31620004 	andi	v0,t3,0x4
47410bcc:	54400007 	bnezl	v0,47410bec <number_signed+0x218>
47410bd0:	24e7ffff 	addiu	a3,a3,-1
47410bd4:	31640008 	andi	a0,t3,0x8
47410bd8:	1080ff98 	beqz	a0,47410a3c <number_signed+0x68>
47410bdc:	316e0020 	andi	t6,t3,0x20
47410be0:	24e7ffff 	addiu	a3,a3,-1
47410be4:	1000ff95 	b	47410a3c <number_signed+0x68>
47410be8:	240f0020 	li	t7,32
47410bec:	1000ff92 	b	47410a38 <number_signed+0x64>
47410bf0:	240f002b 	li	t7,43
47410bf4:	24060030 	li	a2,48
47410bf8:	a1060000 	sb	a2,0(t0)
47410bfc:	1000ffb4 	b	47410ad0 <number_signed+0xfc>
47410c00:	25080001 	addiu	t0,t0,1
47410c04:	1000ff94 	b	47410a58 <number_signed+0x84>
47410c08:	24e7fffe 	addiu	a3,a3,-2
47410c0c:	00052823 	negu	a1,a1
47410c10:	24e7ffff 	addiu	a3,a3,-1
47410c14:	1000ff88 	b	47410a38 <number_signed+0x64>
47410c18:	240f002d 	li	t7,45
47410c1c:	a1030000 	sb	v1,0(t0)
47410c20:	91a50021 	lbu	a1,33(t5)
47410c24:	a1050001 	sb	a1,1(t0)
47410c28:	1000ffa9 	b	47410ad0 <number_signed+0xfc>
47410c2c:	25080002 	addiu	t0,t0,2

47410c30 <vsprintf>:
47410c30:	27bdff80 	addiu	sp,sp,-128
47410c34:	2ca20001 	sltiu	v0,a1,1
47410c38:	afb40070 	sw	s4,112(sp)
47410c3c:	0080a021 	move	s4,a0
47410c40:	2c840001 	sltiu	a0,a0,1
47410c44:	00821825 	or	v1,a0,v0
47410c48:	afb50074 	sw	s5,116(sp)
47410c4c:	afb3006c 	sw	s3,108(sp)
47410c50:	afbf0078 	sw	ra,120(sp)
47410c54:	afb20068 	sw	s2,104(sp)
47410c58:	afb10064 	sw	s1,100(sp)
47410c5c:	afb00060 	sw	s0,96(sp)
47410c60:	00a04021 	move	t0,a1
47410c64:	afa50084 	sw	a1,132(sp)
47410c68:	00c09821 	move	s3,a2
47410c6c:	0000a821 	move	s5,zero
47410c70:	14600013 	bnez	v1,47410cc0 <vsprintf+0x90>
47410c74:	00001021 	move	v0,zero
47410c78:	91040000 	lbu	a0,0(t0)
47410c7c:	7c041c20 	seb	v1,a0
47410c80:	1060000d 	beqz	v1,47410cb8 <vsprintf+0x88>
47410c84:	02808021 	move	s0,s4
47410c88:	24050025 	li	a1,37
47410c8c:	10650016 	beq	v1,a1,47410ce8 <vsprintf+0xb8>
47410c90:	00008821 	move	s1,zero
47410c94:	a2040000 	sb	a0,0(s0)
47410c98:	8fa80084 	lw	t0,132(sp)
47410c9c:	26100001 	addiu	s0,s0,1
47410ca0:	25080001 	addiu	t0,t0,1
47410ca4:	afa80084 	sw	t0,132(sp)
47410ca8:	91040000 	lbu	a0,0(t0)
47410cac:	7c041c20 	seb	v1,a0
47410cb0:	1460fff6 	bnez	v1,47410c8c <vsprintf+0x5c>
47410cb4:	24050025 	li	a1,37
47410cb8:	02141023 	subu	v0,s0,s4
47410cbc:	a2000000 	sb	zero,0(s0)
47410cc0:	8fbf0078 	lw	ra,120(sp)
47410cc4:	8fb50074 	lw	s5,116(sp)
47410cc8:	8fb40070 	lw	s4,112(sp)
47410ccc:	8fb3006c 	lw	s3,108(sp)
47410cd0:	8fb20068 	lw	s2,104(sp)
47410cd4:	8fb10064 	lw	s1,100(sp)
47410cd8:	8fb00060 	lw	s0,96(sp)
47410cdc:	03e00008 	jr	ra
47410ce0:	27bd0080 	addiu	sp,sp,128
47410ce4:	36310001 	ori	s1,s1,0x1
47410ce8:	25080001 	addiu	t0,t0,1
47410cec:	afa80084 	sw	t0,132(sp)
47410cf0:	91070000 	lbu	a3,0(t0)
47410cf4:	7c072420 	seb	a0,a3
47410cf8:	388d002d 	xori	t5,a0,0x2d
47410cfc:	388c002b 	xori	t4,a0,0x2b
47410d00:	2daa0001 	sltiu	t2,t5,1
47410d04:	2d8b0001 	sltiu	t3,t4,1
47410d08:	014b4825 	or	t1,t2,t3
47410d0c:	15200008 	bnez	t1,47410d30 <vsprintf+0x100>
47410d10:	01003021 	move	a2,t0
47410d14:	240e0023 	li	t6,35
47410d18:	108e0005 	beq	a0,t6,47410d30 <vsprintf+0x100>
47410d1c:	240f0030 	li	t7,48
47410d20:	108f0003 	beq	a0,t7,47410d30 <vsprintf+0x100>
47410d24:	24120020 	li	s2,32
47410d28:	14920015 	bne	a0,s2,47410d80 <vsprintf+0x150>
47410d2c:	24eaffd0 	addiu	t2,a3,-48
47410d30:	80c70000 	lb	a3,0(a2)
47410d34:	24e2ffe0 	addiu	v0,a3,-32
47410d38:	2c460011 	sltiu	a2,v0,17
47410d3c:	50c0ffeb 	beqzl	a2,47410cec <vsprintf+0xbc>
47410d40:	25080001 	addiu	t0,t0,1
47410d44:	3c044741 	lui	a0,0x4741
47410d48:	0002f880 	sll	ra,v0,0x2
47410d4c:	24832820 	addiu	v1,a0,10272
47410d50:	03e3c821 	addu	t9,ra,v1
47410d54:	8f380000 	lw	t8,0(t9)
47410d58:	03000008 	jr	t8
47410d5c:	00000000 	nop
47410d60:	1000ffe1 	b	47410ce8 <vsprintf+0xb8>
47410d64:	36310010 	ori	s1,s1,0x10
47410d68:	1000ffdf 	b	47410ce8 <vsprintf+0xb8>
47410d6c:	36310004 	ori	s1,s1,0x4
47410d70:	1000ffdd 	b	47410ce8 <vsprintf+0xb8>
47410d74:	36310020 	ori	s1,s1,0x20
47410d78:	1000ffdb 	b	47410ce8 <vsprintf+0xb8>
47410d7c:	36310008 	ori	s1,s1,0x8
47410d80:	314900ff 	andi	t1,t2,0xff
47410d84:	2d22000a 	sltiu	v0,t1,10
47410d88:	14400030 	bnez	v0,47410e4c <vsprintf+0x21c>
47410d8c:	2412ffff 	li	s2,-1
47410d90:	240b002a 	li	t3,42
47410d94:	508b004b 	beql	a0,t3,47410ec4 <vsprintf+0x294>
47410d98:	26730004 	addiu	s3,s3,4
47410d9c:	91050000 	lbu	a1,0(t0)
47410da0:	240d002e 	li	t5,46
47410da4:	7c057420 	seb	t6,a1
47410da8:	11cd0031 	beq	t6,t5,47410e70 <vsprintf+0x240>
47410dac:	240cffff 	li	t4,-1
47410db0:	7c052420 	seb	a0,a1
47410db4:	38830068 	xori	v1,a0,0x68
47410db8:	3889006c 	xori	t1,a0,0x6c
47410dbc:	2c7f0001 	sltiu	ra,v1,1
47410dc0:	2d220001 	sltiu	v0,t1,1
47410dc4:	03e2c825 	or	t9,ra,v0
47410dc8:	17200010 	bnez	t9,47410e0c <vsprintf+0x1dc>
47410dcc:	2407ffff 	li	a3,-1
47410dd0:	240a0071 	li	t2,113
47410dd4:	108a000d 	beq	a0,t2,47410e0c <vsprintf+0x1dc>
47410dd8:	2482ffdb 	addiu	v0,a0,-37
47410ddc:	2c450054 	sltiu	a1,v0,84
47410de0:	14a00013 	bnez	a1,47410e30 <vsprintf+0x200>
47410de4:	2406000a 	li	a2,10
47410de8:	240a0025 	li	t2,37
47410dec:	a20a0000 	sb	t2,0(s0)
47410df0:	8fa30084 	lw	v1,132(sp)
47410df4:	26100001 	addiu	s0,s0,1
47410df8:	90640000 	lbu	a0,0(v1)
47410dfc:	1080ffa8 	beqz	a0,47410ca0 <vsprintf+0x70>
47410e00:	2468ffff 	addiu	t0,v1,-1
47410e04:	1000ffa4 	b	47410c98 <vsprintf+0x68>
47410e08:	a2040000 	sb	a0,0(s0)
47410e0c:	25080001 	addiu	t0,t0,1
47410e10:	afa80084 	sw	t0,132(sp)
47410e14:	91050000 	lbu	a1,0(t0)
47410e18:	00803821 	move	a3,a0
47410e1c:	7c052420 	seb	a0,a1
47410e20:	2482ffdb 	addiu	v0,a0,-37
47410e24:	2c450054 	sltiu	a1,v0,84
47410e28:	10a0ffef 	beqz	a1,47410de8 <vsprintf+0x1b8>
47410e2c:	2406000a 	li	a2,10
47410e30:	3c184741 	lui	t8,0x4741
47410e34:	00027080 	sll	t6,v0,0x2
47410e38:	270f2864 	addiu	t7,t8,10340
47410e3c:	01cf6821 	addu	t5,t6,t7
47410e40:	8dab0000 	lw	t3,0(t5)
47410e44:	01600008 	jr	t3
47410e48:	00000000 	nop
47410e4c:	0dd0425c 	jal	47410970 <skip_atoi>
47410e50:	27a40084 	addiu	a0,sp,132
47410e54:	8fa80084 	lw	t0,132(sp)
47410e58:	240d002e 	li	t5,46
47410e5c:	91050000 	lbu	a1,0(t0)
47410e60:	00409021 	move	s2,v0
47410e64:	7c057420 	seb	t6,a1
47410e68:	15cdffd1 	bne	t6,t5,47410db0 <vsprintf+0x180>
47410e6c:	240cffff 	li	t4,-1
47410e70:	25080001 	addiu	t0,t0,1
47410e74:	afa80084 	sw	t0,132(sp)
47410e78:	91030000 	lbu	v1,0(t0)
47410e7c:	2466ffd0 	addiu	a2,v1,-48
47410e80:	30cf00ff 	andi	t7,a2,0xff
47410e84:	2dec000a 	sltiu	t4,t7,10
47410e88:	15800015 	bnez	t4,47410ee0 <vsprintf+0x2b0>
47410e8c:	7c03c420 	seb	t8,v1
47410e90:	2407002a 	li	a3,42
47410e94:	53070004 	beql	t8,a3,47410ea8 <vsprintf+0x278>
47410e98:	26730004 	addiu	s3,s3,4
47410e9c:	91050000 	lbu	a1,0(t0)
47410ea0:	1000ffc3 	b	47410db0 <vsprintf+0x180>
47410ea4:	00006021 	move	t4,zero
47410ea8:	25080001 	addiu	t0,t0,1
47410eac:	8e6cfffc 	lw	t4,-4(s3)
47410eb0:	afa80084 	sw	t0,132(sp)
47410eb4:	0580fffa 	bltz	t4,47410ea0 <vsprintf+0x270>
47410eb8:	91050000 	lbu	a1,0(t0)
47410ebc:	1000ffbd 	b	47410db4 <vsprintf+0x184>
47410ec0:	7c052420 	seb	a0,a1
47410ec4:	8e72fffc 	lw	s2,-4(s3)
47410ec8:	25080001 	addiu	t0,t0,1
47410ecc:	0641ffb3 	bgez	s2,47410d9c <vsprintf+0x16c>
47410ed0:	afa80084 	sw	t0,132(sp)
47410ed4:	00129023 	negu	s2,s2
47410ed8:	1000ffb0 	b	47410d9c <vsprintf+0x16c>
47410edc:	36310010 	ori	s1,s1,0x10
47410ee0:	0dd0425c 	jal	47410970 <skip_atoi>
47410ee4:	27a40084 	addiu	a0,sp,132
47410ee8:	8fa80084 	lw	t0,132(sp)
47410eec:	1000fff1 	b	47410eb4 <vsprintf+0x284>
47410ef0:	00406021 	move	t4,v0
47410ef4:	36310040 	ori	s1,s1,0x40
47410ef8:	24060010 	li	a2,16
47410efc:	2405006c 	li	a1,108
47410f00:	10e50003 	beq	a3,a1,47410f10 <vsprintf+0x2e0>
47410f04:	24040068 	li	a0,104
47410f08:	10e400fb 	beq	a3,a0,474112f8 <vsprintf+0x6c8>
47410f0c:	32220002 	andi	v0,s1,0x2
47410f10:	32220002 	andi	v0,s1,0x2
47410f14:	104000f6 	beqz	v0,474112f0 <vsprintf+0x6c0>
47410f18:	26730004 	addiu	s3,s3,4
47410f1c:	8e65fffc 	lw	a1,-4(s3)
47410f20:	144000f9 	bnez	v0,47411308 <vsprintf+0x6d8>
47410f24:	02002021 	move	a0,s0
47410f28:	02002821 	move	a1,s0
47410f2c:	322e0040 	andi	t6,s1,0x40
47410f30:	3c104741 	lui	s0,0x4741
47410f34:	260d61cc 	addiu	t5,s0,25036
47410f38:	02205821 	move	t3,s1
47410f3c:	02403821 	move	a3,s2
47410f40:	02a05021 	move	t2,s5
47410f44:	11c00003 	beqz	t6,47410f54 <vsprintf+0x324>
47410f48:	01808021 	move	s0,t4
47410f4c:	3c0f4741 	lui	t7,0x4741
47410f50:	25ed61f4 	addiu	t5,t7,25076
47410f54:	31780010 	andi	t8,t3,0x10
47410f58:	13000003 	beqz	t8,47410f68 <vsprintf+0x338>
47410f5c:	24dffffe 	addiu	ra,a2,-2
47410f60:	2411fffe 	li	s1,-2
47410f64:	01715824 	and	t3,t3,s1
47410f68:	2ff90023 	sltiu	t9,ra,35
47410f6c:	13200057 	beqz	t9,474110cc <vsprintf+0x49c>
47410f70:	00002021 	move	a0,zero
47410f74:	31620001 	andi	v0,t3,0x1
47410f78:	240e0030 	li	t6,48
47410f7c:	24120020 	li	s2,32
47410f80:	31680002 	andi	t0,t3,0x2
47410f84:	0242700a 	movz	t6,s2,v0
47410f88:	11000006 	beqz	t0,47410fa4 <vsprintf+0x374>
47410f8c:	00008821 	move	s1,zero
47410f90:	31690004 	andi	t1,t3,0x4
47410f94:	112000e4 	beqz	t1,47411328 <vsprintf+0x6f8>
47410f98:	31630008 	andi	v1,t3,0x8
47410f9c:	24e7ffff 	addiu	a3,a3,-1
47410fa0:	2411002b 	li	s1,43
47410fa4:	316f0020 	andi	t7,t3,0x20
47410fa8:	11e00007 	beqz	t7,47410fc8 <vsprintf+0x398>
47410fac:	00004821 	move	t1,zero
47410fb0:	24040010 	li	a0,16
47410fb4:	10c400e1 	beq	a2,a0,4741133c <vsprintf+0x70c>
47410fb8:	38d90008 	xori	t9,a2,0x8
47410fbc:	2f380001 	sltiu	t8,t9,1
47410fc0:	00f83823 	subu	a3,a3,t8
47410fc4:	00004821 	move	t1,zero
47410fc8:	16a00044 	bnez	s5,474110dc <vsprintf+0x4ac>
47410fcc:	27a80018 	addiu	t0,sp,24
47410fd0:	240a0030 	li	t2,48
47410fd4:	24090001 	li	t1,1
47410fd8:	a3aa0018 	sb	t2,24(sp)
47410fdc:	0189402a 	slt	t0,t4,t1
47410fe0:	01202021 	move	a0,t1
47410fe4:	0208200a 	movz	a0,s0,t0
47410fe8:	316c0011 	andi	t4,t3,0x11
47410fec:	15800008 	bnez	t4,47411010 <vsprintf+0x3e0>
47410ff0:	00e43823 	subu	a3,a3,a0
47410ff4:	18e00006 	blez	a3,47411010 <vsprintf+0x3e0>
47410ff8:	00000000 	nop
47410ffc:	24020020 	li	v0,32
47411000:	24e7ffff 	addiu	a3,a3,-1
47411004:	a0a20000 	sb	v0,0(a1)
47411008:	1ce0fffd 	bgtz	a3,47411000 <vsprintf+0x3d0>
4741100c:	24a50001 	addiu	a1,a1,1
47411010:	12200003 	beqz	s1,47411020 <vsprintf+0x3f0>
47411014:	00000000 	nop
47411018:	a0b10000 	sb	s1,0(a1)
4741101c:	24a50001 	addiu	a1,a1,1
47411020:	11e00007 	beqz	t7,47411040 <vsprintf+0x410>
47411024:	31780010 	andi	t8,t3,0x10
47411028:	24100008 	li	s0,8
4741102c:	10d000c5 	beq	a2,s0,47411344 <vsprintf+0x714>
47411030:	240f0010 	li	t7,16
47411034:	10cf00c9 	beq	a2,t7,4741135c <vsprintf+0x72c>
47411038:	24110030 	li	s1,48
4741103c:	31780010 	andi	t8,t3,0x10
47411040:	17000008 	bnez	t8,47411064 <vsprintf+0x434>
47411044:	0124582a 	slt	t3,t1,a0
47411048:	10000003 	b	47411058 <vsprintf+0x428>
4741104c:	00000000 	nop
47411050:	24e7ffff 	addiu	a3,a3,-1
47411054:	24a50001 	addiu	a1,a1,1
47411058:	5ce0fffd 	bgtzl	a3,47411050 <vsprintf+0x420>
4741105c:	a0ae0000 	sb	t6,0(a1)
47411060:	0124582a 	slt	t3,t1,a0
47411064:	11600007 	beqz	t3,47411084 <vsprintf+0x454>
47411068:	00000000 	nop
4741106c:	24030030 	li	v1,48
47411070:	2484ffff 	addiu	a0,a0,-1
47411074:	0124702a 	slt	t6,t1,a0
47411078:	a0a30000 	sb	v1,0(a1)
4741107c:	15c0fffc 	bnez	t6,47411070 <vsprintf+0x440>
47411080:	24a50001 	addiu	a1,a1,1
47411084:	19200008 	blez	t1,474110a8 <vsprintf+0x478>
47411088:	27a40018 	addiu	a0,sp,24
4741108c:	01241821 	addu	v1,t1,a0
47411090:	2463ffff 	addiu	v1,v1,-1
47411094:	90790000 	lbu	t9,0(v1)
47411098:	2529ffff 	addiu	t1,t1,-1
4741109c:	a0b90000 	sb	t9,0(a1)
474110a0:	1d20fffb 	bgtz	t1,47411090 <vsprintf+0x460>
474110a4:	24a50001 	addiu	a1,a1,1
474110a8:	18e00007 	blez	a3,474110c8 <vsprintf+0x498>
474110ac:	8fa80084 	lw	t0,132(sp)
474110b0:	24020020 	li	v0,32
474110b4:	24e7ffff 	addiu	a3,a3,-1
474110b8:	a0a20000 	sb	v0,0(a1)
474110bc:	1ce0fffd 	bgtz	a3,474110b4 <vsprintf+0x484>
474110c0:	24a50001 	addiu	a1,a1,1
474110c4:	8fa80084 	lw	t0,132(sp)
474110c8:	00a02021 	move	a0,a1
474110cc:	25080001 	addiu	t0,t0,1
474110d0:	00808021 	move	s0,a0
474110d4:	1000fef4 	b	47410ca8 <vsprintf+0x78>
474110d8:	afa80084 	sw	t0,132(sp)
474110dc:	0146001b 	divu	zero,t2,a2
474110e0:	00c001f4 	teq	a2,zero,0x7
474110e4:	25290001 	addiu	t1,t1,1
474110e8:	00001810 	mfhi	v1
474110ec:	0000f812 	mflo	ra
474110f0:	006d1021 	addu	v0,v1,t5
474110f4:	90520000 	lbu	s2,0(v0)
474110f8:	00005012 	mflo	t2
474110fc:	a1120000 	sb	s2,0(t0)
47411100:	13e0ffb6 	beqz	ra,47410fdc <vsprintf+0x3ac>
47411104:	25080001 	addiu	t0,t0,1
47411108:	0146001b 	divu	zero,t2,a2
4741110c:	00c001f4 	teq	a2,zero,0x7
47411110:	25290001 	addiu	t1,t1,1
47411114:	00001810 	mfhi	v1
47411118:	0000f812 	mflo	ra
4741111c:	006d1021 	addu	v0,v1,t5
47411120:	90520000 	lbu	s2,0(v0)
47411124:	00005012 	mflo	t2
47411128:	a1120000 	sb	s2,0(t0)
4741112c:	17e0ffeb 	bnez	ra,474110dc <vsprintf+0x4ac>
47411130:	25080001 	addiu	t0,t0,1
47411134:	1000ffaa 	b	47410fe0 <vsprintf+0x3b0>
47411138:	0189402a 	slt	t0,t4,t1
4741113c:	26730004 	addiu	s3,s3,4
47411140:	8e64fffc 	lw	a0,-4(s3)
47411144:	10800083 	beqz	a0,47411354 <vsprintf+0x724>
47411148:	3c064741 	lui	a2,0x4741
4741114c:	01802821 	move	a1,t4
47411150:	1180000a 	beqz	t4,4741117c <vsprintf+0x54c>
47411154:	00801821 	move	v1,a0
47411158:	80820000 	lb	v0,0(a0)
4741115c:	10400008 	beqz	v0,47411180 <vsprintf+0x550>
47411160:	00643023 	subu	a2,v1,a0
47411164:	24a5ffff 	addiu	a1,a1,-1
47411168:	10a00004 	beqz	a1,4741117c <vsprintf+0x54c>
4741116c:	24630001 	addiu	v1,v1,1
47411170:	80620000 	lb	v0,0(v1)
47411174:	1440fffc 	bnez	v0,47411168 <vsprintf+0x538>
47411178:	24a5ffff 	addiu	a1,a1,-1
4741117c:	00643023 	subu	a2,v1,a0
47411180:	322c0010 	andi	t4,s1,0x10
47411184:	15800009 	bnez	t4,474111ac <vsprintf+0x57c>
47411188:	00d2282a 	slt	a1,a2,s2
4741118c:	10a00007 	beqz	a1,474111ac <vsprintf+0x57c>
47411190:	00000000 	nop
47411194:	24020020 	li	v0,32
47411198:	2652ffff 	addiu	s2,s2,-1
4741119c:	00d2282a 	slt	a1,a2,s2
474111a0:	a2020000 	sb	v0,0(s0)
474111a4:	14a0fffc 	bnez	a1,47411198 <vsprintf+0x568>
474111a8:	26100001 	addiu	s0,s0,1
474111ac:	18c00007 	blez	a2,474111cc <vsprintf+0x59c>
474111b0:	00c01821 	move	v1,a2
474111b4:	90870000 	lbu	a3,0(a0)
474111b8:	2463ffff 	addiu	v1,v1,-1
474111bc:	a2070000 	sb	a3,0(s0)
474111c0:	24840001 	addiu	a0,a0,1
474111c4:	1460fffb 	bnez	v1,474111b4 <vsprintf+0x584>
474111c8:	26100001 	addiu	s0,s0,1
474111cc:	10a00006 	beqz	a1,474111e8 <vsprintf+0x5b8>
474111d0:	24030020 	li	v1,32
474111d4:	2652ffff 	addiu	s2,s2,-1
474111d8:	00d2c82a 	slt	t9,a2,s2
474111dc:	a2030000 	sb	v1,0(s0)
474111e0:	1720fffc 	bnez	t9,474111d4 <vsprintf+0x5a4>
474111e4:	26100001 	addiu	s0,s0,1
474111e8:	8fa80084 	lw	t0,132(sp)
474111ec:	25080001 	addiu	t0,t0,1
474111f0:	1000fead 	b	47410ca8 <vsprintf+0x78>
474111f4:	afa80084 	sw	t0,132(sp)
474111f8:	241fffff 	li	ra,-1
474111fc:	125f0035 	beq	s2,ra,474112d4 <vsprintf+0x6a4>
47411200:	26730004 	addiu	s3,s3,4
47411204:	8e65fffc 	lw	a1,-4(s3)
47411208:	02002021 	move	a0,s0
4741120c:	02403821 	move	a3,s2
47411210:	24060010 	li	a2,16
47411214:	afac0010 	sw	t4,16(sp)
47411218:	0dd04275 	jal	474109d4 <number_signed>
4741121c:	afb10014 	sw	s1,20(sp)
47411220:	00408021 	move	s0,v0
47411224:	1000fff1 	b	474111ec <vsprintf+0x5bc>
47411228:	8fa80084 	lw	t0,132(sp)
4741122c:	1000ff33 	b	47410efc <vsprintf+0x2cc>
47411230:	24060008 	li	a2,8
47411234:	26730004 	addiu	s3,s3,4
47411238:	8e72fffc 	lw	s2,-4(s3)
4741123c:	02141023 	subu	v0,s0,s4
47411240:	25080001 	addiu	t0,t0,1
47411244:	ae420000 	sw	v0,0(s2)
47411248:	1000fe97 	b	47410ca8 <vsprintf+0x78>
4741124c:	afa80084 	sw	t0,132(sp)
47411250:	1000ff2a 	b	47410efc <vsprintf+0x2cc>
47411254:	36310080 	ori	s1,s1,0x80
47411258:	1000ff28 	b	47410efc <vsprintf+0x2cc>
4741125c:	36310002 	ori	s1,s1,0x2
47411260:	32280010 	andi	t0,s1,0x10
47411264:	5500000a 	bnezl	t0,47411290 <vsprintf+0x660>
47411268:	26730004 	addiu	s3,s3,4
4741126c:	2652ffff 	addiu	s2,s2,-1
47411270:	5a400007 	blezl	s2,47411290 <vsprintf+0x660>
47411274:	26730004 	addiu	s3,s3,4
47411278:	24020020 	li	v0,32
4741127c:	2652ffff 	addiu	s2,s2,-1
47411280:	a2020000 	sb	v0,0(s0)
47411284:	1e40fffd 	bgtz	s2,4741127c <vsprintf+0x64c>
47411288:	26100001 	addiu	s0,s0,1
4741128c:	26730004 	addiu	s3,s3,4
47411290:	8e71fffc 	lw	s1,-4(s3)
47411294:	2647ffff 	addiu	a3,s2,-1
47411298:	a2110000 	sb	s1,0(s0)
4741129c:	18e0ffd2 	blez	a3,474111e8 <vsprintf+0x5b8>
474112a0:	26100001 	addiu	s0,s0,1
474112a4:	24020020 	li	v0,32
474112a8:	24e7ffff 	addiu	a3,a3,-1
474112ac:	a2020000 	sb	v0,0(s0)
474112b0:	1ce0fffd 	bgtz	a3,474112a8 <vsprintf+0x678>
474112b4:	26100001 	addiu	s0,s0,1
474112b8:	1000ffcc 	b	474111ec <vsprintf+0x5bc>
474112bc:	8fa80084 	lw	t0,132(sp)
474112c0:	24090025 	li	t1,37
474112c4:	a2090000 	sb	t1,0(s0)
474112c8:	8fa80084 	lw	t0,132(sp)
474112cc:	1000fe74 	b	47410ca0 <vsprintf+0x70>
474112d0:	26100001 	addiu	s0,s0,1
474112d4:	24120008 	li	s2,8
474112d8:	8e65fffc 	lw	a1,-4(s3)
474112dc:	36310001 	ori	s1,s1,0x1
474112e0:	02002021 	move	a0,s0
474112e4:	02403821 	move	a3,s2
474112e8:	1000ffca 	b	47411214 <vsprintf+0x5e4>
474112ec:	24060010 	li	a2,16
474112f0:	1000ff0d 	b	47410f28 <vsprintf+0x2f8>
474112f4:	8e75fffc 	lw	s5,-4(s3)
474112f8:	10400009 	beqz	v0,47411320 <vsprintf+0x6f0>
474112fc:	26730004 	addiu	s3,s3,4
47411300:	1000ff07 	b	47410f20 <vsprintf+0x2f0>
47411304:	8665fffc 	lh	a1,-4(s3)
47411308:	02403821 	move	a3,s2
4741130c:	afac0010 	sw	t4,16(sp)
47411310:	0dd04275 	jal	474109d4 <number_signed>
47411314:	afb10014 	sw	s1,20(sp)
47411318:	1000ffc2 	b	47411224 <vsprintf+0x5f4>
4741131c:	00408021 	move	s0,v0
47411320:	1000ff01 	b	47410f28 <vsprintf+0x2f8>
47411324:	9675fffc 	lhu	s5,-4(s3)
47411328:	1060ff1f 	beqz	v1,47410fa8 <vsprintf+0x378>
4741132c:	316f0020 	andi	t7,t3,0x20
47411330:	24e7ffff 	addiu	a3,a3,-1
47411334:	1000ff1c 	b	47410fa8 <vsprintf+0x378>
47411338:	24110020 	li	s1,32
4741133c:	1000ff21 	b	47410fc4 <vsprintf+0x394>
47411340:	24e7fffe 	addiu	a3,a3,-2
47411344:	240d0030 	li	t5,48
47411348:	a0ad0000 	sb	t5,0(a1)
4741134c:	1000ff3b 	b	4741103c <vsprintf+0x40c>
47411350:	24a50001 	addiu	a1,a1,1
47411354:	1000ff7d 	b	4741114c <vsprintf+0x51c>
47411358:	24c4621c 	addiu	a0,a2,25116
4741135c:	a0b10000 	sb	s1,0(a1)
47411360:	91a60021 	lbu	a2,33(t5)
47411364:	a0a60001 	sb	a2,1(a1)
47411368:	1000ff34 	b	4741103c <vsprintf+0x40c>
4741136c:	24a50002 	addiu	a1,a1,2

47411370 <strcat>:
47411370:	2c870001 	sltiu	a3,a0,1
47411374:	2ca30001 	sltiu	v1,a1,1
47411378:	00e31025 	or	v0,a3,v1
4741137c:	1440000d 	bnez	v0,474113b4 <strcat+0x44>
47411380:	00803021 	move	a2,a0
47411384:	10000002 	b	47411390 <strcat+0x20>
47411388:	80820000 	lb	v0,0(a0)
4741138c:	80820000 	lb	v0,0(a0)
47411390:	5440fffe 	bnezl	v0,4741138c <strcat+0x1c>
47411394:	24840001 	addiu	a0,a0,1
47411398:	10000004 	b	474113ac <strcat+0x3c>
4741139c:	90a20000 	lbu	v0,0(a1)
474113a0:	24a50001 	addiu	a1,a1,1
474113a4:	90a20000 	lbu	v0,0(a1)
474113a8:	24840001 	addiu	a0,a0,1
474113ac:	1440fffc 	bnez	v0,474113a0 <strcat+0x30>
474113b0:	a0820000 	sb	v0,0(a0)
474113b4:	03e00008 	jr	ra
474113b8:	00c01021 	move	v0,a2

474113bc <strcmp>:
474113bc:	90820000 	lbu	v0,0(a0)
474113c0:	90a30000 	lbu	v1,0(a1)
474113c4:	24840001 	addiu	a0,a0,1
474113c8:	10400005 	beqz	v0,474113e0 <strcmp+0x24>
474113cc:	24a50001 	addiu	a1,a1,1
474113d0:	5043fffb 	beql	v0,v1,474113c0 <strcmp+0x4>
474113d4:	90820000 	lbu	v0,0(a0)
474113d8:	03e00008 	jr	ra
474113dc:	00431023 	subu	v0,v0,v1
474113e0:	03e00008 	jr	ra
474113e4:	00031023 	negu	v0,v1

474113e8 <strcpy>:
474113e8:	90a20000 	lbu	v0,0(a1)
474113ec:	00801821 	move	v1,a0
474113f0:	10000004 	b	47411404 <strcpy+0x1c>
474113f4:	a0820000 	sb	v0,0(a0)
474113f8:	90a20000 	lbu	v0,0(a1)
474113fc:	24840001 	addiu	a0,a0,1
47411400:	a0820000 	sb	v0,0(a0)
47411404:	5440fffc 	bnezl	v0,474113f8 <strcpy+0x10>
47411408:	24a50001 	addiu	a1,a1,1
4741140c:	03e00008 	jr	ra
47411410:	00601021 	move	v0,v1

47411414 <strdup>:
47411414:	27bdffe0 	addiu	sp,sp,-32
47411418:	afbf001c 	sw	ra,28(sp)
4741141c:	afb20018 	sw	s2,24(sp)
47411420:	afb10014 	sw	s1,20(sp)
47411424:	afb00010 	sw	s0,16(sp)
47411428:	0dd0451e 	jal	47411478 <strlen>
4741142c:	00808821 	move	s1,a0
47411430:	24500001 	addiu	s0,v0,1
47411434:	0dd046ca 	jal	47411b28 <malloc>
47411438:	02002021 	move	a0,s0
4741143c:	00409021 	move	s2,v0
47411440:	00402021 	move	a0,v0
47411444:	02202821 	move	a1,s1
47411448:	02003021 	move	a2,s0
4741144c:	12400004 	beqz	s2,47411460 <strdup+0x4c>
47411450:	00001021 	move	v0,zero
47411454:	0dd04570 	jal	474115c0 <memcpy>
47411458:	00000000 	nop
4741145c:	02401021 	move	v0,s2
47411460:	8fbf001c 	lw	ra,28(sp)
47411464:	8fb20018 	lw	s2,24(sp)
47411468:	8fb10014 	lw	s1,20(sp)
4741146c:	8fb00010 	lw	s0,16(sp)
47411470:	03e00008 	jr	ra
47411474:	27bd0020 	addiu	sp,sp,32

47411478 <strlen>:
47411478:	80820000 	lb	v0,0(a0)
4741147c:	10000002 	b	47411488 <strlen+0x10>
47411480:	00801821 	move	v1,a0
47411484:	80620000 	lb	v0,0(v1)
47411488:	5440fffe 	bnezl	v0,47411484 <strlen+0xc>
4741148c:	24630001 	addiu	v1,v1,1
47411490:	03e00008 	jr	ra
47411494:	00641023 	subu	v0,v1,a0

47411498 <strncat>:
47411498:	2c880001 	sltiu	t0,a0,1
4741149c:	2ca30001 	sltiu	v1,a1,1
474114a0:	01031025 	or	v0,t0,v1
474114a4:	14400012 	bnez	v0,474114f0 <strncat+0x58>
474114a8:	00803821 	move	a3,a0
474114ac:	10c00010 	beqz	a2,474114f0 <strncat+0x58>
474114b0:	00000000 	nop
474114b4:	10000002 	b	474114c0 <strncat+0x28>
474114b8:	80820000 	lb	v0,0(a0)
474114bc:	80820000 	lb	v0,0(a0)
474114c0:	5440fffe 	bnezl	v0,474114bc <strncat+0x24>
474114c4:	24840001 	addiu	a0,a0,1
474114c8:	90a20000 	lbu	v0,0(a1)
474114cc:	a0820000 	sb	v0,0(a0)
474114d0:	10400007 	beqz	v0,474114f0 <strncat+0x58>
474114d4:	24840001 	addiu	a0,a0,1
474114d8:	24a50001 	addiu	a1,a1,1
474114dc:	90a20000 	lbu	v0,0(a1)
474114e0:	24c6ffff 	addiu	a2,a2,-1
474114e4:	14c0fffa 	bnez	a2,474114d0 <strncat+0x38>
474114e8:	a0820000 	sb	v0,0(a0)
474114ec:	a0800000 	sb	zero,0(a0)
474114f0:	03e00008 	jr	ra
474114f4:	00e01021 	move	v0,a3

474114f8 <strncpy>:
474114f8:	10c00008 	beqz	a2,4741151c <strncpy+0x24>
474114fc:	00801821 	move	v1,a0
47411500:	90a20000 	lbu	v0,0(a1)
47411504:	24a50001 	addiu	a1,a1,1
47411508:	10400006 	beqz	v0,47411524 <strncpy+0x2c>
4741150c:	a0820000 	sb	v0,0(a0)
47411510:	24c6ffff 	addiu	a2,a2,-1
47411514:	14c0fffa 	bnez	a2,47411500 <strncpy+0x8>
47411518:	24840001 	addiu	a0,a0,1
4741151c:	03e00008 	jr	ra
47411520:	00601021 	move	v0,v1
47411524:	10c0fffd 	beqz	a2,4741151c <strncpy+0x24>
47411528:	00000000 	nop
4741152c:	10000003 	b	4741153c <strncpy+0x44>
47411530:	24c6ffff 	addiu	a2,a2,-1
47411534:	24c6ffff 	addiu	a2,a2,-1
47411538:	a0800000 	sb	zero,0(a0)
4741153c:	14c0fffd 	bnez	a2,47411534 <strncpy+0x3c>
47411540:	24840001 	addiu	a0,a0,1
47411544:	03e00008 	jr	ra
47411548:	00601021 	move	v0,v1

4741154c <strrchr>:
4741154c:	27bdffe0 	addiu	sp,sp,-32
47411550:	afb10014 	sw	s1,20(sp)
47411554:	afb00010 	sw	s0,16(sp)
47411558:	afbf0018 	sw	ra,24(sp)
4741155c:	00a08021 	move	s0,a1
47411560:	0dd0451e 	jal	47411478 <strlen>
47411564:	00808821 	move	s1,a0
47411568:	00511821 	addu	v1,v0,s1
4741156c:	7c108420 	seb	s0,s0
47411570:	80620000 	lb	v0,0(v1)
47411574:	1050000b 	beq	v0,s0,474115a4 <strrchr+0x58>
47411578:	8fbf0018 	lw	ra,24(sp)
4741157c:	2463ffff 	addiu	v1,v1,-1
47411580:	0071202b 	sltu	a0,v1,s1
47411584:	5080fffb 	beqzl	a0,47411574 <strrchr+0x28>
47411588:	80620000 	lb	v0,0(v1)
4741158c:	8fbf0018 	lw	ra,24(sp)
47411590:	8fb10014 	lw	s1,20(sp)
47411594:	8fb00010 	lw	s0,16(sp)
47411598:	00001021 	move	v0,zero
4741159c:	03e00008 	jr	ra
474115a0:	27bd0020 	addiu	sp,sp,32
474115a4:	8fb10014 	lw	s1,20(sp)
474115a8:	8fb00010 	lw	s0,16(sp)
474115ac:	00601021 	move	v0,v1
474115b0:	03e00008 	jr	ra
474115b4:	27bd0020 	addiu	sp,sp,32
474115b8:	00000000 	nop
474115bc:	00000000 	nop

474115c0 <memcpy>:
474115c0:	00801021 	move	v0,a0

474115c4 <__memcpy>:
474115c4:	cca00000 	pref	0x0,0(a1)
474115c8:	cc810000 	pref	0x1,0(a0)
474115cc:	2cca0004 	sltiu	t2,a2,4
474115d0:	30890003 	andi	t1,a0,0x3
474115d4:	cca00010 	pref	0x0,16(a1)
474115d8:	cc810010 	pref	0x1,16(a0)
474115dc:	15400066 	bnez	t2,47411778 <copy_bytes_checklen>
474115e0:	30a80003 	andi	t0,a1,0x3
474115e4:	cca00020 	pref	0x0,32(a1)
474115e8:	cc810020 	pref	0x1,32(a0)
474115ec:	15200035 	bnez	t1,474116c4 <dst_unaligned>
474115f0:	00000000 	nop
474115f4:	1500003e 	bnez	t0,474116f0 <src_unaligned_dst_aligned>

474115f8 <both_aligned>:
474115f8:	00064102 	srl	t0,a2,0x4
474115fc:	11000013 	beqz	t0,4741164c <cleanup_both_aligned>
47411600:	30d8000f 	andi	t8,a2,0xf
47411604:	cca00030 	pref	0x0,48(a1)
47411608:	cc810030 	pref	0x1,48(a0)
4741160c:	00000000 	nop
47411610:	8ca80000 	lw	t0,0(a1)
47411614:	8ca90004 	lw	t1,4(a1)
47411618:	8caa0008 	lw	t2,8(a1)
4741161c:	8cab000c 	lw	t3,12(a1)
47411620:	ac880000 	sw	t0,0(a0)
47411624:	ac890004 	sw	t1,4(a0)
47411628:	ac8a0008 	sw	t2,8(a0)
4741162c:	ac8b000c 	sw	t3,12(a0)
47411630:	20c6fff0 	addi	a2,a2,-16
47411634:	24a50010 	addiu	a1,a1,16
47411638:	24840010 	addiu	a0,a0,16
4741163c:	cca00030 	pref	0x0,48(a1)
47411640:	cc810030 	pref	0x1,48(a0)
47411644:	14d8fff2 	bne	a2,t8,47411610 <both_aligned+0x18>
47411648:	00000000 	nop

4741164c <cleanup_both_aligned>:
4741164c:	10c00057 	beqz	a2,474117ac <done>
47411650:	2cc80008 	sltiu	t0,a2,8
47411654:	15000009 	bnez	t0,4741167c <less_than_2units>
47411658:	30d80003 	andi	t8,a2,0x3
4741165c:	8ca80000 	lw	t0,0(a1)
47411660:	8ca90004 	lw	t1,4(a1)
47411664:	20c6fff8 	addi	a2,a2,-8
47411668:	20a50008 	addi	a1,a1,8
4741166c:	ac880000 	sw	t0,0(a0)
47411670:	ac890004 	sw	t1,4(a0)
47411674:	10c0004d 	beqz	a2,474117ac <done>
47411678:	20840008 	addi	a0,a0,8

4741167c <less_than_2units>:
4741167c:	13060040 	beq	t8,a2,47411780 <copy_bytes>
47411680:	00000000 	nop
47411684:	8ca80000 	lw	t0,0(a1)
47411688:	24a50004 	addiu	a1,a1,4
4741168c:	20c6fffc 	addi	a2,a2,-4
47411690:	ac880000 	sw	t0,0(a0)
47411694:	1706fffb 	bne	t8,a2,47411684 <less_than_2units+0x8>
47411698:	24840004 	addiu	a0,a0,4
4741169c:	10c00043 	beqz	a2,474117ac <done>
474116a0:	00864820 	add	t1,a0,a2
474116a4:	240a0020 	li	t2,32
474116a8:	0006c0c0 	sll	t8,a2,0x3
474116ac:	8ca80000 	lw	t0,0(a1)
474116b0:	01585022 	sub	t2,t2,t8
474116b4:	01484004 	sllv	t0,t0,t2
474116b8:	a928ffff 	swl	t0,-1(t1)
474116bc:	03e00008 	jr	ra
474116c0:	00003021 	move	a2,zero

474116c4 <dst_unaligned>:
474116c4:	98ab0000 	lwr	t3,0(a1)
474116c8:	240a0004 	li	t2,4
474116cc:	88ab0003 	lwl	t3,3(a1)
474116d0:	01495022 	sub	t2,t2,t1
474116d4:	0109c026 	xor	t8,t0,t1
474116d8:	b88b0000 	swr	t3,0(a0)
474116dc:	10ca0033 	beq	a2,t2,474117ac <done>
474116e0:	00ca3022 	sub	a2,a2,t2
474116e4:	008a2020 	add	a0,a0,t2
474116e8:	1300ffc3 	beqz	t8,474115f8 <both_aligned>
474116ec:	00aa2820 	add	a1,a1,t2

474116f0 <src_unaligned_dst_aligned>:
474116f0:	00064102 	srl	t0,a2,0x4
474116f4:	cca00030 	pref	0x0,48(a1)
474116f8:	11000014 	beqz	t0,4741174c <cleanup_src_unaligned>
474116fc:	30d8000f 	andi	t8,a2,0xf
47411700:	cc800030 	pref	0x0,48(a0)
47411704:	98a80000 	lwr	t0,0(a1)
47411708:	98a90004 	lwr	t1,4(a1)
4741170c:	20c6fff0 	addi	a2,a2,-16
47411710:	88a80003 	lwl	t0,3(a1)
47411714:	88a90007 	lwl	t1,7(a1)
47411718:	98aa0008 	lwr	t2,8(a1)
4741171c:	98ab000c 	lwr	t3,12(a1)
47411720:	88aa000b 	lwl	t2,11(a1)
47411724:	88ab000f 	lwl	t3,15(a1)
47411728:	cca00050 	pref	0x0,80(a1)
4741172c:	20a50010 	addi	a1,a1,16
47411730:	ac880000 	sw	t0,0(a0)
47411734:	ac890004 	sw	t1,4(a0)
47411738:	ac8a0008 	sw	t2,8(a0)
4741173c:	ac8b000c 	sw	t3,12(a0)
47411740:	cc810050 	pref	0x1,80(a0)
47411744:	14d8ffef 	bne	a2,t8,47411704 <src_unaligned_dst_aligned+0x14>
47411748:	20840010 	addi	a0,a0,16

4741174c <cleanup_src_unaligned>:
4741174c:	10c00017 	beqz	a2,474117ac <done>
47411750:	30d80003 	andi	t8,a2,0x3
47411754:	1306000a 	beq	t8,a2,47411780 <copy_bytes>
47411758:	00000000 	nop
4741175c:	98a80000 	lwr	t0,0(a1)
47411760:	88a80003 	lwl	t0,3(a1)
47411764:	20a50004 	addi	a1,a1,4
47411768:	20c6fffc 	addi	a2,a2,-4
4741176c:	ac880000 	sw	t0,0(a0)
47411770:	14d8fffa 	bne	a2,t8,4741175c <cleanup_src_unaligned+0x10>
47411774:	20840004 	addi	a0,a0,4

47411778 <copy_bytes_checklen>:
47411778:	10c0000c 	beqz	a2,474117ac <done>
4741177c:	00000000 	nop

47411780 <copy_bytes>:
47411780:	80a80000 	lb	t0,0(a1)
47411784:	20c6ffff 	addi	a2,a2,-1
47411788:	10c00008 	beqz	a2,474117ac <done>
4741178c:	a0880000 	sb	t0,0(a0)
47411790:	80a80001 	lb	t0,1(a1)
47411794:	20c6ffff 	addi	a2,a2,-1
47411798:	10c00004 	beqz	a2,474117ac <done>
4741179c:	a0880001 	sb	t0,1(a0)
474117a0:	80a80002 	lb	t0,2(a1)
474117a4:	20c6ffff 	addi	a2,a2,-1
474117a8:	a0880002 	sb	t0,2(a0)

474117ac <done>:
474117ac:	03e00008 	jr	ra
474117b0:	00000000 	nop
474117b4:	00000000 	nop
474117b8:	00000000 	nop
474117bc:	00000000 	nop

474117c0 <memset>:
474117c0:	10a00004 	beqz	a1,474117d4 <memset+0x14>
474117c4:	00801021 	move	v0,a0
474117c8:	30a500ff 	andi	a1,a1,0xff
474117cc:	7ca57a04 	ins	a1,a1,0x8,0x8
474117d0:	7ca5fc04 	ins	a1,a1,0x10,0x10
474117d4:	2cc80004 	sltiu	t0,a2,4
474117d8:	15000039 	bnez	t0,474118c0 <small_memset>
474117dc:	30880003 	andi	t0,a0,0x3
474117e0:	11000004 	beqz	t0,474117f4 <memset+0x34>
474117e4:	2508fffc 	addiu	t0,t0,-4
474117e8:	b8850000 	swr	a1,0(a0)
474117ec:	00882023 	subu	a0,a0,t0
474117f0:	00c83021 	addu	a2,a2,t0
474117f4:	34c9003f 	ori	t1,a2,0x3f
474117f8:	3929003f 	xori	t1,t1,0x3f
474117fc:	11200015 	beqz	t1,47411854 <memset_partial>
47411800:	30c8003c 	andi	t0,a2,0x3c
47411804:	01244821 	addu	t1,t1,a0
47411808:	24840040 	addiu	a0,a0,64
4741180c:	ac85ffc0 	sw	a1,-64(a0)
47411810:	ac85ffc4 	sw	a1,-60(a0)
47411814:	ac85ffc8 	sw	a1,-56(a0)
47411818:	ac85ffcc 	sw	a1,-52(a0)
4741181c:	ac85ffd0 	sw	a1,-48(a0)
47411820:	ac85ffd4 	sw	a1,-44(a0)
47411824:	ac85ffd8 	sw	a1,-40(a0)
47411828:	ac85ffdc 	sw	a1,-36(a0)
4741182c:	ac85ffe0 	sw	a1,-32(a0)
47411830:	ac85ffe4 	sw	a1,-28(a0)
47411834:	ac85ffe8 	sw	a1,-24(a0)
47411838:	ac85ffec 	sw	a1,-20(a0)
4741183c:	ac85fff0 	sw	a1,-16(a0)
47411840:	ac85fff4 	sw	a1,-12(a0)
47411844:	ac85fff8 	sw	a1,-8(a0)
47411848:	ac85fffc 	sw	a1,-4(a0)
4741184c:	1524ffee 	bne	t1,a0,47411808 <memset+0x48>
47411850:	00000000 	nop

47411854 <memset_partial>:
47411854:	3c094741 	lui	t1,0x4741
47411858:	252918a8 	addiu	t1,t1,6312
4741185c:	01284823 	subu	t1,t1,t0
47411860:	01200008 	jr	t1
47411864:	00882021 	addu	a0,a0,t0
47411868:	ac85ffc0 	sw	a1,-64(a0)
4741186c:	ac85ffc4 	sw	a1,-60(a0)
47411870:	ac85ffc8 	sw	a1,-56(a0)
47411874:	ac85ffcc 	sw	a1,-52(a0)
47411878:	ac85ffd0 	sw	a1,-48(a0)
4741187c:	ac85ffd4 	sw	a1,-44(a0)
47411880:	ac85ffd8 	sw	a1,-40(a0)
47411884:	ac85ffdc 	sw	a1,-36(a0)
47411888:	ac85ffe0 	sw	a1,-32(a0)
4741188c:	ac85ffe4 	sw	a1,-28(a0)
47411890:	ac85ffe8 	sw	a1,-24(a0)
47411894:	ac85ffec 	sw	a1,-20(a0)
47411898:	ac85fff0 	sw	a1,-16(a0)
4741189c:	ac85fff4 	sw	a1,-12(a0)
474118a0:	ac85fff8 	sw	a1,-8(a0)
474118a4:	ac85fffc 	sw	a1,-4(a0)
474118a8:	30c60003 	andi	a2,a2,0x3
474118ac:	10c00002 	beqz	a2,474118b8 <memset_partial+0x64>
474118b0:	00862021 	addu	a0,a0,a2
474118b4:	a885ffff 	swl	a1,-1(a0)
474118b8:	03e00008 	jr	ra
474118bc:	00003021 	move	a2,zero

474118c0 <small_memset>:
474118c0:	10c00004 	beqz	a2,474118d4 <small_memset+0x14>
474118c4:	00864821 	addu	t1,a0,a2
474118c8:	24840001 	addiu	a0,a0,1
474118cc:	1524fffe 	bne	t1,a0,474118c8 <small_memset+0x8>
474118d0:	a085ffff 	sb	a1,-1(a0)
474118d4:	03e00008 	jr	ra
474118d8:	00003021 	move	a2,zero
474118dc:	00000000 	nop

474118e0 <gui_dc_get_string_dist_x>:
474118e0:	3c030003 	lui	v1,0x3
474118e4:	3463007d 	ori	v1,v1,0x7d
474118e8:	0000000c 	syscall	# syscall 0x0003007d gui_dc_get_string_dist_x

474118ec <gui_set_display_mode>:
474118ec:	3c030003 	lui	v1,0x3
474118f0:	3463007f 	ori	v1,v1,0x7f
474118f4:	0000000c 	syscall	# syscall 0x0003007f gui_set_display_mode

474118f8 <gui_get_string_by_id>:
474118f8:	3c030003 	lui	v1,0x3
474118fc:	3463000d 	ori	v1,v1,0xd
47411900:	0000000c 	syscall	# syscall 0x0003000d gui_get_string_by_id

47411904 <gui_set_common_ui_res>:
47411904:	3c030003 	lui	v1,0x3
47411908:	34630011 	ori	v1,v1,0x11
4741190c:	0000000c 	syscall	# syscall 0x00030011 gui_set_common_ui_res

47411910 <gui_set_common_string_res>:
47411910:	3c030003 	lui	v1,0x3
47411914:	34630012 	ori	v1,v1,0x12
47411918:	0000000c 	syscall	# syscall 0x00030012 gui_set_common_string_res

4741191c <gui_open_ui_res>:
4741191c:	3c030003 	lui	v1,0x3
47411920:	34630013 	ori	v1,v1,0x13
47411924:	0000000c 	syscall	# syscall 0x00030013 gui_open_ui_res

47411928 <gui_open_string_res>:
47411928:	3c030003 	lui	v1,0x3
4741192c:	34630014 	ori	v1,v1,0x14
47411930:	0000000c 	syscall	# syscall 0x00030014 gui_open_string_res

47411934 <gui_close_resource_file>:
47411934:	3c030003 	lui	v1,0x3
47411938:	34630015 	ori	v1,v1,0x15
4741193c:	0000000c 	syscall	# syscall 0x00030015 gui_close_resource_file

47411940 <gui_get_language_mode>:
47411940:	3c030003 	lui	v1,0x3
47411944:	34630022 	ori	v1,v1,0x22
47411948:	0000000c 	syscall	# syscall 0x00030022 gui_get_language_mode

4741194c <gui_load_bitmap_into_buffer>:
4741194c:	3c030003 	lui	v1,0x3
47411950:	34630023 	ori	v1,v1,0x23
47411954:	0000000c 	syscall	# syscall 0x00030023 gui_load_bitmap_into_buffer

47411958 <gui_set_dimension>:
47411958:	3c030003 	lui	v1,0x3
4741195c:	34630026 	ori	v1,v1,0x26
47411960:	0000000c 	syscall	# syscall 0x00030026 gui_set_dimension

47411964 <gui_load_sub_bitmap_into_buffer>:
47411964:	3c030003 	lui	v1,0x3
47411968:	34630027 	ori	v1,v1,0x27
4741196c:	0000000c 	syscall	# syscall 0x00030027 gui_load_sub_bitmap_into_buffer

47411970 <gui_bitmap_metrics>:
47411970:	3c030003 	lui	v1,0x3
47411974:	34630032 	ori	v1,v1,0x32
47411978:	0000000c 	syscall	# syscall 0x00030032 gui_bitmap_metrics

4741197c <gui_fb_device_control>:
4741197c:	3c030003 	lui	v1,0x3
47411980:	34630036 	ori	v1,v1,0x36
47411984:	0000000c 	syscall	# syscall 0x00030036 gui_fb_device_control

47411988 <gui_select_layer>:
47411988:	3c030003 	lui	v1,0x3
4741198c:	34630037 	ori	v1,v1,0x37
47411990:	0000000c 	syscall	# syscall 0x00030037 gui_select_layer

47411994 <gui_get_word_length>:
47411994:	3c030003 	lui	v1,0x3
47411998:	34630039 	ori	v1,v1,0x39
4741199c:	0000000c 	syscall	# syscall 0x00030039 gui_get_word_length

474119a0 <gui_screen_update>:
474119a0:	3c030003 	lui	v1,0x3
474119a4:	3463003c 	ori	v1,v1,0x3c
474119a8:	0000000c 	syscall	# syscall 0x0003003c gui_screen_update

474119ac <gui_wm_move_window>:
474119ac:	3c030003 	lui	v1,0x3
474119b0:	34630046 	ori	v1,v1,0x46
474119b4:	0000000c 	syscall	# syscall 0x00030046 gui_wm_move_window

474119b8 <gui_wm_create_window>:
474119b8:	3c030003 	lui	v1,0x3
474119bc:	34630048 	ori	v1,v1,0x48
474119c0:	0000000c 	syscall	# syscall 0x00030048 gui_wm_create_window

474119c4 <gui_wm_delete_window>:
474119c4:	3c030003 	lui	v1,0x3
474119c8:	3463004b 	ori	v1,v1,0x4b
474119cc:	0000000c 	syscall	# syscall 0x0003004b gui_wm_delete_window

474119d0 <gui_exec>:
474119d0:	3c030003 	lui	v1,0x3
474119d4:	34630007 	ori	v1,v1,0x7
474119d8:	0000000c 	syscall	# syscall 0x00030007 gui_exec

474119dc <gui_wm_set_size>:
474119dc:	3c030003 	lui	v1,0x3
474119e0:	34630050 	ori	v1,v1,0x50
474119e4:	0000000c 	syscall	# syscall 0x00030050 gui_wm_set_size

474119e8 <gui_dc_set_text_mode>:
474119e8:	3c030003 	lui	v1,0x3
474119ec:	34630059 	ori	v1,v1,0x59
474119f0:	0000000c 	syscall	# syscall 0x00030059 gui_dc_set_text_mode

474119f4 <gui_dc_set_color>:
474119f4:	3c030003 	lui	v1,0x3
474119f8:	3463005a 	ori	v1,v1,0x5a
474119fc:	0000000c 	syscall	# syscall 0x0003005a gui_dc_set_color

47411a00 <gui_dc_set_background_color>:
47411a00:	3c030003 	lui	v1,0x3
47411a04:	3463005b 	ori	v1,v1,0x5b
47411a08:	0000000c 	syscall	# syscall 0x0003005b gui_dc_set_background_color

47411a0c <gui_dc_set_font_size>:
47411a0c:	3c030003 	lui	v1,0x3
47411a10:	3463005e 	ori	v1,v1,0x5e
47411a14:	0000000c 	syscall	# syscall 0x0003005e gui_dc_set_font_size

47411a18 <gui_dc_set_text_align>:
47411a18:	3c030003 	lui	v1,0x3
47411a1c:	3463005f 	ori	v1,v1,0x5f
47411a20:	0000000c 	syscall	# syscall 0x0003005f gui_dc_set_text_align

47411a24 <gui_dc_get_text_mode>:
47411a24:	3c030003 	lui	v1,0x3
47411a28:	34630061 	ori	v1,v1,0x61
47411a2c:	0000000c 	syscall	# syscall 0x00030061 gui_dc_get_text_mode

47411a30 <gui_dc_get_color>:
47411a30:	3c030003 	lui	v1,0x3
47411a34:	34630062 	ori	v1,v1,0x62
47411a38:	0000000c 	syscall	# syscall 0x00030062 gui_dc_get_color

47411a3c <gui_dc_get_background_color>:
47411a3c:	3c030003 	lui	v1,0x3
47411a40:	34630063 	ori	v1,v1,0x63
47411a44:	0000000c 	syscall	# syscall 0x00030063 gui_dc_get_background_color

47411a48 <gui_dc_get_fontsize>:
47411a48:	3c030003 	lui	v1,0x3
47411a4c:	34630066 	ori	v1,v1,0x66
47411a50:	0000000c 	syscall	# syscall 0x00030066 gui_dc_get_fontsize

47411a54 <gui_dc_get_text_align>:
47411a54:	3c030003 	lui	v1,0x3
47411a58:	34630067 	ori	v1,v1,0x67
47411a5c:	0000000c 	syscall	# syscall 0x00030067 gui_dc_get_text_align

47411a60 <gui_dc_display_string_in_rect>:
47411a60:	3c030003 	lui	v1,0x3
47411a64:	3463006b 	ori	v1,v1,0x6b
47411a68:	0000000c 	syscall	# syscall 0x0003006b gui_dc_display_string_in_rect

47411a6c <gui_dc_scroll_string_in_rect>:
47411a6c:	3c030003 	lui	v1,0x3
47411a70:	3463006c 	ori	v1,v1,0x6c
47411a74:	0000000c 	syscall	# syscall 0x0003006c gui_dc_scroll_string_in_rect

47411a78 <gui_dc_set_scroll_string_in_rect>:
47411a78:	3c030003 	lui	v1,0x3
47411a7c:	3463006d 	ori	v1,v1,0x6d
47411a80:	0000000c 	syscall	# syscall 0x0003006d gui_dc_set_scroll_string_in_rect

47411a84 <gui_dc_show_picture>:
47411a84:	3c030003 	lui	v1,0x3
47411a88:	34630071 	ori	v1,v1,0x71
47411a8c:	0000000c 	syscall	# syscall 0x00030071 gui_dc_show_picture

47411a90 <gui_dc_show_sub_picture>:
47411a90:	3c030003 	lui	v1,0x3
47411a94:	34630072 	ori	v1,v1,0x72
47411a98:	0000000c 	syscall	# syscall 0x00030072 gui_dc_show_sub_picture

47411a9c <gui_dc_draw_bitmap_ext>:
47411a9c:	3c030003 	lui	v1,0x3
47411aa0:	34630073 	ori	v1,v1,0x73
47411aa4:	0000000c 	syscall	# syscall 0x00030073 gui_dc_draw_bitmap_ext

47411aa8 <gui_dc_draw_sub_bitmap_ext>:
47411aa8:	3c030003 	lui	v1,0x3
47411aac:	34630074 	ori	v1,v1,0x74
47411ab0:	0000000c 	syscall	# syscall 0x00030074 gui_dc_draw_sub_bitmap_ext

47411ab4 <gui_dc_get_char_dist_x>:
47411ab4:	3c030003 	lui	v1,0x3
47411ab8:	3463007c 	ori	v1,v1,0x7c
47411abc:	0000000c 	syscall	# syscall 0x0003007c gui_dc_get_char_dist_x

47411ac0 <set_config>:
47411ac0:	3c030011 	lui	v1,0x11
47411ac4:	34630001 	ori	v1,v1,0x1
47411ac8:	0000000c 	syscall	# syscall 0x00110001 set_config
47411acc:	00000000 	nop

47411ad0 <reset_config>:
47411ad0:	3c030011 	lui	v1,0x11
47411ad4:	34630002 	ori	v1,v1,0x2
47411ad8:	0000000c 	syscall	# syscall 0x00110002 reset_config
47411adc:	00000000 	nop

47411ae0 <get_config>:
47411ae0:	3c030011 	lui	v1,0x11
47411ae4:	0000000c 	syscall	# syscall 0x00110000 get_config
47411ae8:	00000000 	nop

47411aec <os_sched_lock>:
47411aec:	3c030001 	lui	v1,0x1
47411af0:	34630002 	ori	v1,v1,0x2
47411af4:	0000000c 	syscall	# syscall 0x00010002 OSSchedLock

47411af8 <os_sched_unlock>:
47411af8:	3c030001 	lui	v1,0x1
47411afc:	34630003 	ori	v1,v1,0x3
47411b00:	0000000c 	syscall	# syscall 0x00010003 OSSchedUnlock

47411b04 <api_install>:
47411b04:	3c030001 	lui	v1,0x1
47411b08:	34630028 	ori	v1,v1,0x28
47411b0c:	0000000c 	syscall	# syscall 0x00010028 api_install

47411b10 <api_uninstall>:
47411b10:	3c030001 	lui	v1,0x1
47411b14:	34630029 	ori	v1,v1,0x29
47411b18:	0000000c 	syscall	# syscall 0x00010029 api_uninstall

47411b1c <printf>:
47411b1c:	3c030001 	lui	v1,0x1
47411b20:	34630032 	ori	v1,v1,0x32
47411b24:	0000000c 	syscall	# syscall 0x00010032 printf

47411b28 <malloc>:
47411b28:	3c030001 	lui	v1,0x1
47411b2c:	3463003a 	ori	v1,v1,0x3a
47411b30:	0000000c 	syscall	# syscall 0x0001003a malloc

47411b34 <free>:
47411b34:	3c030001 	lui	v1,0x1
47411b38:	3463003b 	ori	v1,v1,0x3b
47411b3c:	0000000c 	syscall	# syscall 0x0001003b free

47411b40 <sys_open>:
47411b40:	3c030001 	lui	v1,0x1
47411b44:	34630044 	ori	v1,v1,0x44
47411b48:	0000000c 	syscall	# syscall 0x00010044 sys_open

47411b4c <sys_close>:
47411b4c:	3c030001 	lui	v1,0x1
47411b50:	34630045 	ori	v1,v1,0x45
47411b54:	0000000c 	syscall	# syscall 0x00010045 sys_close

47411b58 <sys_ftruncate>:
47411b58:	3c030001 	lui	v1,0x1
47411b5c:	34630055 	ori	v1,v1,0x55
47411b60:	0000000c 	syscall	# syscall 0x00010055 sys_ftruncate

47411b64 <sys_ioctl>:
47411b64:	3c030001 	lui	v1,0x1
47411b68:	34630061 	ori	v1,v1,0x61
47411b6c:	0000000c 	syscall	# syscall 0x00010061 sys_ioctl

47411b70 <sys_mmap>:
47411b70:	3c030001 	lui	v1,0x1
47411b74:	34630062 	ori	v1,v1,0x62
47411b78:	0000000c 	syscall	# syscall 0x00010062 sys_mmap

47411b7c <sys_munmap>:
47411b7c:	3c030001 	lui	v1,0x1
47411b80:	34630063 	ori	v1,v1,0x63
47411b84:	0000000c 	syscall	# syscall 0x00010063 sys_munmap

47411b88 <dlopen>:
47411b88:	3c030001 	lui	v1,0x1
47411b8c:	3463006c 	ori	v1,v1,0x6c
47411b90:	0000000c 	syscall	# syscall 0x0001006c dlopen

47411b94 <dlclose>:
47411b94:	3c030001 	lui	v1,0x1
47411b98:	3463006d 	ori	v1,v1,0x6d
47411b9c:	0000000c 	syscall	# syscall 0x0001006d dlclose

47411ba0 <sys_mem_allocate>:
47411ba0:	3c030001 	lui	v1,0x1
47411ba4:	34630072 	ori	v1,v1,0x72
47411ba8:	0000000c 	syscall	# syscall 0x00010072 sys_mem_allocate

47411bac <sys_mem_free>:
47411bac:	3c030001 	lui	v1,0x1
47411bb0:	34630073 	ori	v1,v1,0x73
47411bb4:	0000000c 	syscall	# syscall 0x00010073 sys_mem_free

47411bb8 <get_ab_timer>:
47411bb8:	3c030002 	lui	v1,0x2
47411bbc:	3463005c 	ori	v1,v1,0x5c
47411bc0:	0000000c 	syscall	# syscall 0x0002005c get_ab_timer

47411bc4 <mmm_ao_open>:
47411bc4:	3c030015 	lui	v1,0x15
47411bc8:	34630004 	ori	v1,v1,0x4
47411bcc:	0000000c 	syscall	# syscall 0x00150004 mmm_ao_open

47411bd0 <mmm_ao_cmd>:
47411bd0:	3c030015 	lui	v1,0x15
47411bd4:	34630005 	ori	v1,v1,0x5
47411bd8:	0000000c 	syscall	# syscall 0x00150005 mmm_ao_cmd

47411bdc <mmm_ao_close>:
47411bdc:	3c030015 	lui	v1,0x15
47411be0:	34630007 	ori	v1,v1,0x7
47411be4:	0000000c 	syscall	# syscall 0x00150007 mmm_ao_close

47411be8 <__func__.1>:
47411be8:	5f707061 6e6e7572 5f676e69 7473696c     app_running_list
47411bf8:	6464615f 00000000                       _add....

47411c00 <__func__.0>:
47411c00:	5f707061 6e6e7572 5f676e69 7473696c     app_running_list
47411c10:	696e695f 00000074                       _init...

47411c18 <__func__.1>:
47411c18:	65735f5f 69745f74 0072656d              __set_timer.

47411c24 <applib_apitbl>:
47411c24:	474006cc 474008ac 47400564 474004fc     ..@G..@Gd.@G..@G
47411c34:	474004ac 47400054 47400460 474000a4     ..@GT.@G`.@G..@G
47411c44:	474003d4 474000f8 47400178 47400198     ..@G..@Gx.@G..@G
47411c54:	474005a0 474006c4 00000000 474010b4     ..@G..@G......@G
47411c64:	47400e80 47400cdc 4740091c 47400bd4     ..@G..@G..@G..@G
47411c74:	474009ec 47400abc 47400f9c 47400d64     ..@G..@G..@Gd.@G
47411c84:	47400c54 47400984 47400b54 47400a54     T.@G..@GT.@GT.@G
47411c94:	47400b04 47401508 47401498 474011cc     ..@G..@G..@G..@G
47411ca4:	47400b4c 4740271c 4740303c 47403364     L.@G.'@G<0@Gd3@G
47411cb4:	47403818 47403aa8 47403b58 47403bb8     .8@G.:@GX;@G.;@G
47411cc4:	47403c14 47403e64 47404058 474040dc     .<@Gd>@GX@@G.@@G
47411cd4:	47404124 4740416c 47404174 47404348     $A@GlA@GtA@GHC@G
47411ce4:	47404384 47404e50 474050c8 474051fc     .C@GPN@G.P@G.Q@G
47411cf4:	47405330 4740553c 47407290 474071d4     0S@G<U@G.r@G.q@G
47411d04:	47405abc 47405e54 47406d08 474062e0     .Z@GT^@G.m@G.b@G
47411d14:	474064c8 47406f30 47406fb4 47405a88     .d@G0o@G.o@G.Z@G
47411d24:	47407020 47407920 47407b94 47407e6c      p@G y@G.{@Gl~@G
47411d34:	47407f08 474087b4 47408c40 47408db4     ..@G..@G@.@G..@G
47411d44:	47408dd8 47408dfc 47408e04 47408e0c     ..@G..@G..@G..@G
47411d54:	47408e84 47408efc 47408f4c 47408f9c     ..@G..@GL.@G..@G
47411d64:	47408fac 47408fb8 47408fc8 47408fd4     ..@G..@G..@G..@G
47411d74:	47408fe4 47409774 474091e0 474090e4     ..@Gt.@G..@G..@G
47411d84:	47409180 474097a4 4740980c 47409aa8     ..@G..@G..@G..@G
47411d94:	47409890 47409ab0 47409d68 47409e20     ..@G..@Gh.@G .@G
47411da4:	47409e5c 47409ea8 47409ee8 4740a038     \.@G..@G..@G8.@G
47411db4:	4740a0ac 4740a130 4740a1b0 4740a1f8     ..@G0.@G..@G..@G
47411dc4:	4740a2b4 4740a49c 4740a6e0 4740a738     ..@G..@G..@G8.@G
47411dd4:	4740a920 4740ac14 4740ae80 4740aff4      .@G..@G..@G..@G
47411de4:	4740b0e4 4740b55c 4740c248 4740c0ec     ..@G\.@GH.@G..@G
47411df4:	4740c35c 4740c4b8 4740c720 4740c5cc     \.@G..@G .@G..@G
47411e04:	4740c670 4740cf0c 4740c788 4740ca20     p.@G..@G..@G .@G
47411e14:	4740ccfc 4740d434 4740d55c 4740d678     ..@G4.@G\.@Gx.@G
47411e24:	4740d770 4740db34 4740d6f4 4740dc50     p.@G4.@G..@GP.@G
47411e34:	4740dd6c 4740df38 4740e1f0 4740e3c4     l.@G8.@G..@G..@G
47411e44:	4740e54c 4740e684 4740de88 4740e750     L.@G..@G..@GP.@G
47411e54:	00000000 474105b8 4740e800 4740c020     ......AG..@G .@G
47411e64:	4740bf54 4740bdf4 47410608 4741063c     T.@G..@G..AG<.AG
47411e74:	4740c200 4740c470 4740b780 474066c8     ..@Gp.@G..@G.f@G
47411e84:	474065b4 474035e8 474043b0 474043f0     .e@G.5@G.C@G.C@G
47411e94:	4740ba08 4740bbf0 4740ce0c 4740455c     ..@G..@G..@G\E@G
47411ea4:	47404778 4740e850 474068b4 474067cc     xG@GP.@G.h@G.g@G
47411eb4:	474069b8 47406a4c 4740c7d0 47407fa0     .i@GLj@G..@G..@G
47411ec4:	474081cc 47408400 47408608 474058ec     ..@G..@G..@G.X@G
47411ed4:	47406ff0 47406aec 4740da3c 4740d9c0     .o@G.j@G<.@G..@G
47411ee4:	47408928 474088ac 4740e944 4740eb3c     (.@G..@GD.@G<.@G
47411ef4:	4740f60c 4740eebc 47409f38 4740b208     ..@G..@G8.@G..@G
47411f04:	4740b3e4 4740ea54 4740fe20 4740fed8     ..@GT.@G .@G..@G
47411f14:	47410248 47410324 4740ff2c 47410024     H.AG$.AG,.@G$.AG
47411f24:	4741038c 4740f194 4740f3bc 4740b8c0     ..AG..@G..@G..@G

47411f34 <__func__.3>:
47411f34:	6c707061 645f6269 635f7269 695f6766     applib_dir_cfg_i
47411f44:	0074696e                                nit.

47411f48 <__func__.2>:
47411f48:	6c707061 645f6269 635f7269 725f6766     applib_dir_cfg_r
47411f58:	00646165                                ead.

47411f5c <__func__.1>:
47411f5c:	6c707061 645f6269 635f7269 725f6766     applib_dir_cfg_r
47411f6c:	5f646165 006c6c61                       ead_all.

47411f74 <__func__.0>:
47411f74:	6c707061 645f6269 635f7269 665f6766     applib_dir_cfg_f
47411f84:	00646e69                                ind.

47411f88 <__func__.5>:
47411f88:	5f746573 72657375 5f67625f 00636970     set_user_bg_pic.

47411f98 <__func__.2>:
47411f98:	7373615f 6c626d65 67625f79 7269645f     _assembly_bg_dir
47411fa8:	00000000                                ....

47411fac <__func__.6>:
47411fac:	7661735f 67625f65 6369705f 00000000     _save_bg_pic....

47411fbc <__func__.4>:
47411fbc:	5f746573 746f6f62 676f6c5f 69705f6f     set_boot_logo_pi
47411fcc:	00000063                                c...

47411fd0 <__func__.1>:
47411fd0:	5f746567 72657375 5f67625f 00636970     get_user_bg_pic.

47411fe0 <__func__.3>:
47411fe0:	6165725f 67625f64 6369705f 00000000     _read_bg_pic....

47411ff0 <__func__.0>:
47411ff0:	74736572 5f65726f 61666564 5f746c75     restore_default_
47412000:	5f6c6c61 6d696e61 6f697461 0000006e     all_animation...

47412010 <__func__.7>:
47412010:	766e6163 635f7361 74616572 00000065     canvas_create...

47412020 <__func__.8>:
47412020:	766e6163 675f7361 665f7465 5f656572     canvas_get_free_
47412030:	6579616c 00000072                       layer...

47412038 <__func__.6>:
47412038:	766e6163 735f7361 725f7465 6f696765     canvas_set_regio
47412048:	0000006e                                n...

4741204c <__func__.5>:
4741204c:	766e6163 655f7361 65736172 00000000     canvas_erase....

4741205c <__func__.4>:
4741205c:	7465675f 6172665f 7562656d 72656666     _get_framebuffer
4741206c:	666e695f 0000006f 00000000              _info.......

47412078 <__func__.3>:
47412078:	6b736564 5f706f74 73726170 75625f65     desktop_parse_bu
47412088:	72656666 00000000                       ffer....

47412090 <__func__.2>:
47412090:	6b736564 5f706f74 73726170 635f7265     desktop_parser_c
474120a0:	74616572 00000065                       reate...

474120a8 <__func__.1>:
474120a8:	6b736564 5f706f74 73726170 675f7265     desktop_parser_g
474120b8:	6b5f7465 00007965                       et_key..

474120c0 <__func__.0>:
474120c0:	6b736564 5f706f74 73726170 645f7265     desktop_parser_d
474120d0:	74656c65 00000065                       elete...

474120d8 <__func__.19>:
474120d8:	6c707061 725f6269 73696765 5f726574     applib_register_
474120e8:	00707061                                app.

474120ec <__func__.18>:
474120ec:	6c707061 755f6269 6765726e 65747369     applib_unregiste
474120fc:	70615f72 00000070                       r_app...

47412104 <__func__.0>:
47412104:	63736964 656e6e6f 615f7463 675f6c6c     disconnect_all_g
47412114:	61626f6c 736d5f6c 75715f67 00657565     lobal_msg_queue.

47412124 <__func__.11>:
47412124:	5f746567 0067736d                       get_msg.

4741212c <__func__.12>:
4741212c:	6f72705f 73736563 6f6c675f 5f6c6162     _process_global_
4741213c:	5f67736d 75657571 00000065              msg_queue...

47412148 <__func__.10>:
47412148:	646e6573 6e79735f 736d5f63 00000067     send_sync_msg...

47412158 <__func__.9>:
47412158:	646e6573 7973615f 6d5f636e 00006773     send_async_msg..

47412168 <__func__.8>:
47412168:	646e6573 7973615f 6d5f636e 745f6773     send_async_msg_t
47412178:	6c675f6f 6c61626f 00716d5f              o_global_mq.

47412184 <__func__.7>:
47412184:	6c706572 79735f79 6d5f636e 00006773     reply_sync_msg..

47412194 <__func__.13>:
47412194:	6f6c635f 6d5f6573 715f6773 65756575     _close_msg_queue
474121a4:	00000000                                ....

474121a8 <__func__.14>:
474121a8:	6c707061 695f6269 0074696e              applib_init.

474121b4 <__func__.15>:
474121b4:	65706f5f 736d5f6e 75715f67 00657565     _open_msg_queue.

474121c4 <__func__.16>:
474121c4:	696e695f 79735f74 6d5f636e 725f6773     _init_sync_msg_r
474121d4:	796c7065 6d68735f 00000000              eply_shm....

474121e0 <__func__.17>:
474121e0:	696e695f 6c675f74 6c61626f 5f716d5f     _init_global_mq_
474121f0:	616e616d 735f6567 00006d68              manage_shm..

474121fc <__func__.6>:
474121fc:	61656c63 79735f72 736d5f73 75715f67     clear_sys_msg_qu
4741220c:	00657565                                eue.

47412210 <__func__.5>:
47412210:	61656c63 656b5f72 736d5f79 75715f67     clear_key_msg_qu
47412220:	00657565                                eue.

47412224 <__func__.4>:
47412224:	61657263 675f6574 61626f6c 736d5f6c     create_global_ms
47412234:	75715f67 00657565                       g_queue.

4741223c <__func__.3>:
4741223c:	656c6564 675f6574 61626f6c 736d5f6c     delete_global_ms
4741224c:	75715f67 00657565                       g_queue.

47412254 <__func__.2>:
47412254:	6e6e6f63 5f746365 626f6c67 6d5f6c61     connect_global_m
47412264:	715f6773 65756575 00000000              sg_queue....

47412270 <__func__.1>:
47412270:	63736964 656e6e6f 675f7463 61626f6c     disconnect_globa
47412280:	736d5f6c 75715f67 00657565              l_msg_queue.

4741228c <__func__.2>:
4741228c:	5f737973 62726f66 735f6469 5f74666f     sys_forbid_soft_
4741229c:	63746177 676f6468 00000000              watchdog....

474122a8 <__func__.0>:
474122a8:	63656863 6f735f6b 775f7466 68637461     check_soft_watch
474122b8:	73676f64 00000000                       dogs....

474122c0 <__func__.1>:
474122c0:	6265725f 5f746f6f 74737973 00006d65     _reboot_system..

474122d0 <__func__.10>:
474122d0:	5f797473 61657263 735f6574 6c6f7263     sty_create_scrol
474122e0:	74735f6c 676e6972 00000000              l_string....

474122ec <__func__.9>:
474122ec:	5f797473 61657263 625f6574 616d7469     sty_create_bitma
474122fc:	00000070                                p...

47412300 <__func__.8>:
47412300:	5f797473 61657263 735f6574 625f6275     sty_create_sub_b
47412310:	616d7469 00000070                       itmap...

47412318 <__func__.7>:
47412318:	5f797473 65766173 7469625f 0070616d     sty_save_bitmap.

47412328 <__func__.6>:
47412328:	5f797473 74736572 5f65726f 6d746962     sty_restore_bitm
47412338:	00007061                                ap..

4741233c <__func__.5>:
4741233c:	5f797473 5f746567 77656976 746f725f     sty_get_view_rot
4741234c:	6f697461 0000006e                       ation...

47412354 <__func__.4>:
47412354:	5f797473 5f746573 65726373 725f6e65     sty_set_screen_r
47412364:	7461746f 006e6f69                       otation.

4741236c <__func__.3>:
4741236c:	5f797473 5f746567 65726373 725f6e65     sty_get_screen_r
4741237c:	7461746f 006e6f69                       otation.

47412384 <__func__.2>:
47412384:	5f797473 5f64636c 61647075 00006574     sty_lcd_update..

47412394 <__func__.1>:
47412394:	5f797473 5f746573 65726373 735f6e65     sty_set_screen_s
474123a4:	00657a69                                ize.

474123a8 <__func__.0>:
474123a8:	5f797473 5f746567 65726373 735f6e65     sty_get_screen_s
474123b8:	00657a69                                ize.

474123bc <__func__.4>:
474123bc:	5f737973 5f746567 70746f68 6967756c     sys_get_hotplugi
474123cc:	65645f6e 6e695f76 00006f66              n_dev_info..

474123d8 <__func__.3>:
474123d8:	5f737973 65776f70 68745f72 68736572     sys_power_thresh
474123e8:	5f646c6f 63656863 0000006b              old_check...

474123f4 <__func__.2>:
474123f4:	5f737973 65776f70 6f635f72 6e65706d     sys_power_compen
47412404:	69746173 735f6e6f 00007465              sation_set..

47412410 <__func__.1>:
47412410:	5f737973 5f746567 6e69616d 7369645f     sys_get_main_dis
47412420:	0000006b                                k...

47412424 <__func__.0>:
47412424:	5f737973 5f746573 6e69616d 7369645f     sys_set_main_dis
47412434:	0000006b                                k...

47412438 <__func__.0>:
47412438:	65706f5f 65645f6e 00000076              _open_dev...

47412444 <__func__.1>:
47412444:	6f6c635f 645f6573 00007665              _close_dev..

47412450 <__func__.2>:
47412450:	5f737973 635f6d70 7261656c 6b6c635f     sys_pm_clear_clk
47412460:	6d6f645f 006e6961                       _domain.

47412468 <__func__.3>:
47412468:	5f737973 735f6d70 635f7465 645f6b6c     sys_pm_set_clk_d
47412478:	69616d6f 0000006e                       omain...

47412480 <__func__.9>:
47412480:	5f737973 5f746567 5f727563 6d656874     sys_get_cur_them
47412490:	616e5f65 0000656d                       e_name..

47412498 <__func__.10>:
47412498:	5f737973 5f746567 5f707061 6d656874     sys_get_app_them
474124a8:	65725f65 69645f73 00000072              e_res_dir...

474124b4 <__func__.8>:
474124b4:	5f737973 5f746567 5f707061 69727473     sys_get_app_stri
474124c4:	725f676e 645f7365 00007269              ng_res_dir..

474124d0 <__func__.7>:
474124d0:	5f737973 5f746567 5f727563 676e616c     sys_get_cur_lang
474124e0:	65676175 646f635f 00007365              uage_codes..

474124ec <__func__.6>:
474124ec:	5f737973 5f746567 676e616c 65676175     sys_get_language
474124fc:	646f635f 00007365                       _codes..

47412504 <__func__.5>:
47412504:	5f737973 5f746567 676e616c 65676175     sys_get_language
47412514:	0064695f                                _id.

47412518 <__func__.2>:
47412518:	5f737973 5f746567 6964656d 69645f61     sys_get_media_di
47412528:	00000072                                r...

4741252c <__func__.0>:
4741252c:	6568635f 645f6b63 00007269              _check_dir..

47412538 <__func__.1>:
47412538:	5f737973 5f746567 6e69616d 7369645f     sys_get_main_dis
47412548:	69645f6b 00000072                       k_dir...

47412550 <__func__.3>:
47412550:	5f737973 5f746567 5f727563 70707573     sys_get_cur_supp
47412560:	5f74726f 676e616c 65676175 73696c5f     ort_language_lis
47412570:	00000074                                t...

47412574 <__func__.4>:
47412574:	7465675f 7075735f 74726f70 6e616c5f     _get_support_lan
47412584:	67617567 6f635f65 00736564              guage_codes.

47412590 <s_clk_domain_tvout>:
47412590:	00000018 0000001b                       ........

47412598 <__func__.28>:
47412598:	5f737973 5f746573 65726373 61736e65     sys_set_screensa
474125a8:	5f726576 656c6469 6d69745f 00000065     ver_idle_time...

474125b8 <__func__.27>:
474125b8:	5f737973 62726f66 615f6469 5f6f7475     sys_forbid_auto_
474125c8:	6e617473 00796264                       standby.

474125d0 <__func__.26>:
474125d0:	5f737973 5f746573 6f747561 6174735f     sys_set_auto_sta
474125e0:	7962646e 6c64695f 69745f65 0000656d     ndby_idle_time..

474125f0 <__func__.25>:
474125f0:	5f737973 5f746573 656d6974 68735f64     sys_set_timed_sh
47412600:	6f647475 745f6e77 00656d69              utdown_time.

4741260c <__func__.24>:
4741260c:	5f737973 5f746573 5f64636c 6b636162     sys_set_lcd_back
4741261c:	6867696c 00000074                       light...

47412624 <__func__.17>:
47412624:	5f737973 6e65706f 6374725f 7665645f     sys_open_rtc_dev
47412634:	00000000                                ....

47412638 <__func__.22>:
47412638:	5f737973 5f746573 5f637472 65746164     sys_set_rtc_date
47412648:	6d69745f 00000065                       _time...

47412650 <__func__.23>:
47412650:	7365725f 615f7465 6d72616c 00000000     _reset_alarm....

47412660 <__func__.21>:
47412660:	5f737973 5f746567 5f637472 65746164     sys_get_rtc_date
47412670:	6d69745f 00000065                       _time...

47412678 <__func__.20>:
47412678:	5f737973 5f746573 5f637472 5f6d7264     sys_set_rtc_drm_
47412688:	65746164 6d69745f 00000065              date_time...

47412694 <__func__.19>:
47412694:	5f737973 5f746567 5f637472 5f6d7264     sys_get_rtc_drm_
474126a4:	65746164 6d69745f 00000065              date_time...

474126b0 <__func__.18>:
474126b0:	5f737973 5f637472 6e616863 745f6567     sys_rtc_change_t
474126c0:	74735f6f 63657364 00000000              o_stdsec....

474126cc <__func__.16>:
474126cc:	5f737973 736f6c63 74725f65 65645f63     sys_close_rtc_de
474126dc:	00000076                                v...

474126e0 <__func__.15>:
474126e0:	5f737973 62616e65 735f656c 655f7379     sys_enable_sys_e
474126f0:	645f7476 63657465 00000074              vt_detect...

474126fc <__func__.14>:
474126fc:	5f737973 62726f66 735f6469 74726f68     sys_forbid_short
4741270c:	5f747563 0079656b                       cut_key.

47412714 <__func__.13>:
47412714:	5f737973 62726f66 6b5f6469 6d5f7965     sys_forbid_key_m
47412724:	69707061 0000676e                       apping..

4741272c <__func__.6>:
4741272c:	7465675f 7369645f 79616c70 735f7265     _get_displayer_s
4741273c:	645f6372 6e656d69 6e6f6973 00000000     rc_dimension....

4741274c <__func__.4>:
4741274c:	5f737973 5f746567 70736964 6579616c     sys_get_displaye
4741275c:	00000072                                r...

47412760 <__func__.9>:
47412760:	5f737973 5f746573 61666564 5f746c75     sys_set_default_
47412770:	5f757067 6c616373 00000065              gpu_scale...

4741277c <__func__.0>:
4741277c:	5f737973 5f746567 70736964 6579616c     sys_get_displaye
4741278c:	666f5f72 74657366 00000000              r_offset....

47412798 <__func__.1>:
47412798:	5f737973 5f746573 70736964 6579616c     sys_set_displaye
474127a8:	666f5f72 74657366 00000000              r_offset....

474127b4 <__func__.5>:
474127b4:	5f737973 5f746573 70736964 6579616c     sys_set_displaye
474127c4:	00000072                                r...

474127c8 <__func__.7>:
474127c8:	7465735f 5f6f615f 65646f6d 00000000     _set_ao_mode....

474127d8 <__func__.8>:
474127d8:	7465735f 7369645f 79616c70 00007265     _set_displayer..

474127e8 <__func__.3>:
474127e8:	5f737973 5f746567 61666564 5f746c75     sys_get_default_
474127f8:	70736964 6579616c 00000072              displayer...

47412804 <__func__.2>:
47412804:	5f737973 65746564 645f7463 6c707369     sys_detect_displ
47412814:	72657961 00000000                       ayer....

4741281c <dot.0>:
4741281c:	0000002e 47410d78 47410ce8 47410ce8     ....x.AG..AG..AG
4741282c:	47410d70 47410ce8 47410ce8 47410ce8     p.AG..AG..AG..AG
4741283c:	47410ce8 47410ce8 47410ce8 47410ce8     ..AG..AG..AG..AG
4741284c:	47410d68 47410ce8 47410d60 47410ce8     h.AG..AG`.AG..AG
4741285c:	47410ce8 47410ce4 474112c0 47410de8     ..AG..AG..AG..AG
4741286c:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
4741287c:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
4741288c:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
4741289c:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
474128ac:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
474128bc:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
474128cc:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
474128dc:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
474128ec:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
474128fc:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
4741290c:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
4741291c:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
4741292c:	47410de8 47410ef4 47410de8 47410de8     ..AG..AG..AG..AG
4741293c:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
4741294c:	47410de8 47410de8 47410de8 47410de8     ..AG..AG..AG..AG
4741295c:	47411260 47411258 47410de8 47410de8     `.AGX.AG..AG..AG
4741296c:	47410de8 47410de8 47411258 47410de8     ..AG..AGX.AG..AG
4741297c:	47410de8 47410de8 47410de8 47411234     ..AG..AG..AG4.AG
4741298c:	4741122c 474111f8 47410de8 47410de8     ,.AG..AG..AG..AG
4741299c:	4741113c 47410de8 47411250 47410de8     <.AG..AGP.AG..AG
474129ac:	47410de8 47410ef8 4f525245 72652852     ..AG..AGERROR(er
474129bc:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
474129cc:	64252c73 2d73252c 63202d2d 6e206e61     s,%d,%s--- can n
474129dc:	6620746f 20646e69 6e752061 64657375     ot find a unused
474129ec:	65746920 000a216d 5f707061 6e6e7572      item!..app_runn
474129fc:	5f676e69 7473696c 0000632e 4f525245     ing_list.c..ERRO
47412a0c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47412a1c:	252d6425 64252c73 2d73252c 61202d2d     %d-%s,%d,%s--- a
47412a2c:	72207070 696e6e75 6c20676e 20747369     pp running list 
47412a3c:	66207369 216c6c75 0000000a 6d68732f     is full!..../shm
47412a4c:	7070612f 6e75725f 676e696e 73696c5f     /app_running_lis
47412a5c:	00000074 4f525245 72652852 3d6f6e72     t...ERROR(errno=
47412a6c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47412a7c:	2d73252c 6d202d2d 74207061 7325206f     ,%s--- map to %s
47412a8c:	69616620 2164656c 0000000a 4f525245      failed!....ERRO
47412a9c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47412aac:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
47412abc:	74616572 68732065 64657261 6d656d20     reate shared mem
47412acc:	2079726f 66207325 656c6961 000a2164     ory %s failed!..
47412adc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47412aec:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47412afc:	6d202d2d 6f6c6c61 61662063 64656c69     -- malloc failed
47412b0c:	00000a21 5f707061 656d6974 00632e72     !...app_timer.c.
47412b1c:	6d68732f 7070612f 5f62696c 5f726964     /shm/applib_dir_
47412b2c:	00676663 6964656d 69645f61 64755f72     cfg.media_dir_ud
47412b3c:	5f6b7369 6973756d 00000063 53554d2f     isk_music.../MUS
47412b4c:	002f4349 4449562f 002f4f45 6964656d     IC/./VIDEO/.medi
47412b5c:	69645f61 64755f72 5f6b7369 65646976     a_dir_udisk_vide
47412b6c:	0000006f 4349502f 45525554 00002f53     o.../PICTURES/..
47412b7c:	6964656d 69645f61 64755f72 5f6b7369     media_dir_udisk_
47412b8c:	746f6870 0000006f 4f42452f 002f4b4f     photo.../EBOOK/.
47412b9c:	6964656d 69645f61 64755f72 5f6b7369     media_dir_udisk_
47412bac:	6f6f6265 0000006b 4449562f 432f4f45     ebook.../VIDEO/C
47412bbc:	52454d41 00002f41 6964656d 69645f61     AMERA/..media_di
47412bcc:	64755f72 5f6b7369 65646976 61635f6f     r_udisk_video_ca
47412bdc:	6172656d 00000000 4349502f 45525554     mera..../PICTURE
47412bec:	41432f53 4152454d 0000002f 6964656d     S/CAMERA/...medi
47412bfc:	69645f61 64755f72 5f6b7369 746f6870     a_dir_udisk_phot
47412c0c:	61635f6f 6172656d 00000000 414c462f     o_camera..../FLA
47412c1c:	002f4853 6964656d 69645f61 64755f72     SH/.media_dir_ud
47412c2c:	5f6b7369 73616c66 00000068 4d41472f     isk_flash.../GAM
47412c3c:	00002f45 6964656d 69645f61 64755f72     E/..media_dir_ud
47412c4c:	5f6b7369 656d6167 00000000 4345522f     isk_game..../REC
47412c5c:	2f44524f 00000000 6964656d 69645f61     ORD/....media_di
47412c6c:	64755f72 5f6b7369 6f636572 72656472     r_udisk_recorder
47412c7c:	00000000 4345522f 2f44524f 002f4d46     ..../RECORD/FM/.
47412c8c:	6964656d 69645f61 64755f72 5f6b7369     media_dir_udisk_
47412c9c:	69646172 65725f6f 64726f63 00000000     radio_record....
47412cac:	4345522f 2f44524f 2f43494d 00000000     /RECORD/MIC/....
47412cbc:	6964656d 69645f61 64755f72 5f6b7369     media_dir_udisk_
47412ccc:	6f636572 72656472 63696d5f 00000000     recorder_mic....
47412cdc:	4345522f 2f44524f 454e494c 002f4e49     /RECORD/LINEIN/.
47412cec:	6964656d 69645f61 64755f72 5f6b7369     media_dir_udisk_
47412cfc:	6f636572 72656472 6e696c5f 006e6965     recorder_linein.
47412d0c:	4449562f 542f4f45 2f4e4956 00000000     /VIDEO/TVIN/....
47412d1c:	6964656d 69645f61 64755f72 5f6b7369     media_dir_udisk_
47412d2c:	6e697674 00000000 5359532f 2f4d4554     tvin..../SYSTEM/
47412d3c:	00000000 6964656d 69645f61 64755f72     ....media_dir_ud
47412d4c:	5f6b7369 74737973 00006d65 5359532f     isk_system../SYS
47412d5c:	2f4d4554 002f4d46 6964656d 69645f61     TEM/FM/.media_di
47412d6c:	64755f72 5f6b7369 74737973 665f6d65     r_udisk_system_f
47412d7c:	0000006d 5359532f 2f4d4554 544e4f46     m.../SYSTEM/FONT
47412d8c:	00002f53 6964656d 69645f61 64755f72     S/..media_dir_ud
47412d9c:	5f6b7369 74737973 665f6d65 00746e6f     isk_system_font.
47412dac:	5359532f 2f4d4554 59414c50 5453494c     /SYSTEM/PLAYLIST
47412dbc:	0000002f 6964656d 69645f61 64755f72     /...media_dir_ud
47412dcc:	5f6b7369 74737973 705f6d65 6c79616c     isk_system_playl
47412ddc:	00747369 5359532f 2f4d4554 454d4147     ist./SYSTEM/GAME
47412dec:	0000002f 6964656d 69645f61 64755f72     /...media_dir_ud
47412dfc:	5f6b7369 74737973 675f6d65 00656d61     isk_system_game.
47412e0c:	6964656d 69645f61 61635f72 6d5f6472     media_dir_card_m
47412e1c:	63697375 00000000 6964656d 69645f61     usic....media_di
47412e2c:	61635f72 765f6472 6f656469 00000000     r_card_video....
47412e3c:	6964656d 69645f61 61635f72 705f6472     media_dir_card_p
47412e4c:	6f746f68 00000000 6964656d 69645f61     hoto....media_di
47412e5c:	61635f72 655f6472 6b6f6f62 00000000     r_card_ebook....
47412e6c:	6964656d 69645f61 61635f72 765f6472     media_dir_card_v
47412e7c:	6f656469 6d61635f 00617265 6964656d     ideo_camera.medi
47412e8c:	69645f61 61635f72 705f6472 6f746f68     a_dir_card_photo
47412e9c:	6d61635f 00617265 6964656d 69645f61     _camera.media_di
47412eac:	61635f72 665f6472 6873616c 00000000     r_card_flash....
47412ebc:	6964656d 69645f61 61635f72 675f6472     media_dir_card_g
47412ecc:	00656d61 6964656d 69645f61 61635f72     ame.media_dir_ca
47412edc:	725f6472 726f6365 00726564 6964656d     rd_recorder.medi
47412eec:	69645f61 61635f72 725f6472 6f696461     a_dir_card_radio
47412efc:	6365725f 0064726f 6964656d 69645f61     _record.media_di
47412f0c:	61635f72 725f6472 726f6365 5f726564     r_card_recorder_
47412f1c:	0063696d 6964656d 69645f61 61635f72     mic.media_dir_ca
47412f2c:	725f6472 726f6365 5f726564 656e696c     rd_recorder_line
47412f3c:	00006e69 6964656d 69645f61 61635f72     in..media_dir_ca
47412f4c:	745f6472 006e6976 6964656d 69645f61     rd_tvin.media_di
47412f5c:	61635f72 735f6472 65747379 0000006d     r_card_system...
47412f6c:	6964656d 69645f61 61635f72 735f6472     media_dir_card_s
47412f7c:	65747379 6d665f6d 00000000 6964656d     ystem_fm....medi
47412f8c:	69645f61 61635f72 735f6472 65747379     a_dir_card_syste
47412f9c:	6f665f6d 0000746e 6964656d 69645f61     m_font..media_di
47412fac:	61635f72 735f6472 65747379 6c705f6d     r_card_system_pl
47412fbc:	696c7961 00007473 6964656d 69645f61     aylist..media_di
47412fcc:	61635f72 735f6472 65747379 61675f6d     r_card_system_ga
47412fdc:	0000656d 6964656d 69645f61 78655f72     me..media_dir_ex
47412fec:	6e726574 6d5f6c61 63697375 00000000     ternal_music....
47412ffc:	6964656d 69645f61 78655f72 6e726574     media_dir_extern
4741300c:	765f6c61 6f656469 00000000 6964656d     al_video....medi
4741301c:	69645f61 78655f72 6e726574 705f6c61     a_dir_external_p
4741302c:	6f746f68 00000000 6964656d 69645f61     hoto....media_di
4741303c:	78655f72 6e726574 655f6c61 6b6f6f62     r_external_ebook
4741304c:	00000000 6964656d 69645f61 78655f72     ....media_dir_ex
4741305c:	6e726574 765f6c61 6f656469 6d61635f     ternal_video_cam
4741306c:	00617265 6964656d 69645f61 78655f72     era.media_dir_ex
4741307c:	6e726574 705f6c61 6f746f68 6d61635f     ternal_photo_cam
4741308c:	00617265 6964656d 69645f61 78655f72     era.media_dir_ex
4741309c:	6e726574 665f6c61 6873616c 00000000     ternal_flash....
474130ac:	6964656d 69645f61 78655f72 6e726574     media_dir_extern
474130bc:	675f6c61 00656d61 6964656d 69645f61     al_game.media_di
474130cc:	78655f72 6e726574 725f6c61 726f6365     r_external_recor
474130dc:	00726564 6964656d 69645f61 78655f72     der.media_dir_ex
474130ec:	6e726574 725f6c61 6f696461 6365725f     ternal_radio_rec
474130fc:	0064726f 6964656d 69645f61 78655f72     ord.media_dir_ex
4741310c:	6e726574 725f6c61 726f6365 5f726564     ternal_recorder_
4741311c:	0063696d 6964656d 69645f61 78655f72     mic.media_dir_ex
4741312c:	6e726574 725f6c61 726f6365 5f726564     ternal_recorder_
4741313c:	656e696c 00006e69 6964656d 69645f61     linein..media_di
4741314c:	78655f72 6e726574 745f6c61 006e6976     r_external_tvin.
4741315c:	6964656d 69645f61 78655f72 6e726574     media_dir_extern
4741316c:	735f6c61 65747379 0000006d 6964656d     al_system...medi
4741317c:	69645f61 78655f72 6e726574 735f6c61     a_dir_external_s
4741318c:	65747379 6d665f6d 00000000 6964656d     ystem_fm....medi
4741319c:	69645f61 78655f72 6e726574 735f6c61     a_dir_external_s
474131ac:	65747379 6f665f6d 0000746e 6964656d     ystem_font..medi
474131bc:	69645f61 78655f72 6e726574 735f6c61     a_dir_external_s
474131cc:	65747379 6c705f6d 696c7961 00007473     ystem_playlist..
474131dc:	6964656d 69645f61 78655f72 6e726574     media_dir_extern
474131ec:	735f6c61 65747379 61675f6d 0000656d     al_system_game..
474131fc:	6c707061 635f6269 69666e6f 00632e67     applib_config.c.
4741320c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
4741321c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
4741322c:	69202d2d 7475706e 72617020 6574656d     -- input parmete
4741323c:	66632872 69202967 20612073 4c4c554e     r(cfg) is a NULL
4741324c:	696f7020 7265746e 00000a21 4f525245      pointer!...ERRO
4741325c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
4741326c:	252d6425 64252c73 2d73252c 67202d2d     %d-%s,%d,%s--- g
4741327c:	635f7465 69666e6f 73252867 61662029     et_config(%s) fa
4741328c:	64656c69 72772021 20657469 61666564     iled! write defa
4741329c:	20746c75 756c6176 6f742065 21746920     ult value to it!
474132ac:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
474132bc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
474132cc:	2d73252c 73202d2d 635f7465 69666e6f     ,%s--- set_confi
474132dc:	73252867 61662029 64656c69 00000a21     g(%s) failed!...
474132ec:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
474132fc:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
4741330c:	69202d2d 7475706e 72617020 6574656d     -- input parmete
4741331c:	66632872 20297367 61207369 4c554e20     r(cfgs) is a NUL
4741332c:	6f70204c 65746e69 000a2172 4f525245     L pointer!..ERRO
4741333c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
4741334c:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
4741335c:	6f6e6e6f 69662074 6120646e 72696420     onnot find a dir
4741336c:	6e6f6320 20676966 72746e65 79622079      config entry by
4741337c:	0a642520 00000000 47412b48 47412b50      %d.....H+AGP+AG
4741338c:	47412b70 47412b94 47412bb4 47412c18     p+AG.+AG.+AG.,AG
4741339c:	47412c38 47412c58 47412c80 47412cac     8,AGX,AG.,AG.,AG
474133ac:	47412cdc 47412d0c 47412d34 47412d58     .,AG.-AG4-AGX-AG
474133bc:	47412d80 6d5f6762 63697375 6e69622e     .-AGbg_music.bin
474133cc:	00000000 705f6762 632e6369 00000000     ....bg_pic.c....
474133dc:	6469732f 6e6f6c65 00002f67 7270752f     /sidelong/../upr
474133ec:	74686769 0000002f 4f525245 72652852     ight/...ERROR(er
474133fc:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
4741340c:	64252c73 2d73252c 6d202d2d 6f6c6c61     s,%d,%s--- mallo
4741341c:	61662063 000a6c69 4f525245 72652852     c fail..ERROR(er
4741342c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
4741343c:	64252c73 2d73252c 67202d2d 63207465     s,%d,%s--- get c
4741344c:	69666e6f 46432067 50415f47 47425f50     onfig CFG_APP_BG
4741345c:	4f4f525f 61662054 72756c69 00000a65     _ROOT failure...
4741346c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
4741347c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
4741348c:	66202d2d 20656c69 6e65706f 72726520     -- file open err
4741349c:	0a21726f 00000000 4f525245 72652852     or!.....ERROR(er
474134ac:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
474134bc:	64252c73 2d73252c 6d202d2d 6f6c6c61     s,%d,%s--- mallo
474134cc:	61662063 0a216c69 00000000 544f4f42     c fail!.....BOOT
474134dc:	474f4c5f 0000004f 5f44434c 5f505041     _LOGO...LCD_APP_
474134ec:	525f4742 00544f4f 415f5654 425f5050     BG_ROOT.TV_APP_B
474134fc:	4f525f47 0000544f 6d5f6762 63697375     G_ROOT..bg_music
4741350c:	6e69622e 5f67623b 746f6870 69622e6f     .bin;bg_photo.bi
4741351c:	67623b6e 6469765f 622e6f65 623b6e69     n;bg_video.bin;b
4741352c:	62655f67 2e6b6f6f 3b6e6962 665f6762     g_ebook.bin;bg_f
4741353c:	6873616c 6e69622e 5f67623b 656d6163     lash.bin;bg_came
4741354c:	622e6172 623b6e69 61725f67 2e6f6964     ra.bin;bg_radio.
4741355c:	3b6e6962 725f6762 726f6365 2e726564     bin;bg_recorder.
4741356c:	3b6e6962 745f6762 2e6e6976 3b6e6962     bin;bg_tvin.bin;
4741357c:	735f6762 69747465 622e676e 623b6e69     bg_setting.bin;b
4741358c:	616c5f67 68636e75 622e7265 623b6e69     g_launcher.bin;b
4741359c:	61635f67 6c75636c 726f7461 6e69622e     g_calculator.bin
474135ac:	5f67623b 656c6163 7261646e 6e69622e     ;bg_calendar.bin
474135bc:	5f67623b 706f7473 63746177 69622e68     ;bg_stopwatch.bi
474135cc:	67623b6e 6369645f 69622e74 67623b6e     n;bg_dict.bin;bg
474135dc:	756d655f 6f74616c 69622e72 67623b6e     _emulator.bin;bg
474135ec:	6f72625f 72657377 6e69622e 5f67623b     _browser.bin;bg_
474135fc:	65776f70 2e6e6f72 3b6e6962 705f6762     poweron.bin;bg_p
4741360c:	7265776f 2e66666f 3b6e6962 00000000     oweroff.bin;....
4741361c:	65737361 66207472 656c6961 6e692064     assert failed in
4741362c:	6c696620 73252065 20746120 656e696c      file %s at line
4741363c:	0a642520 00000000 5f666564 65776f70      %d.....def_powe
4741364c:	5f6e6f72 5f636970 65646973 676e6f6c     ron_pic_sidelong
4741365c:	6d616e5f 00000065 5f666564 65776f70     _name...def_powe
4741366c:	5f6e6f72 5f636970 69727075 5f746867     ron_pic_upright_
4741367c:	656d616e 00000000 5f666564 65776f70     name....def_powe
4741368c:	66666f72 6369705f 6469735f 6e6f6c65     roff_pic_sidelon
4741369c:	616e5f67 0000656d 5f666564 65776f70     g_name..def_powe
474136ac:	66666f72 6369705f 7270755f 74686769     roff_pic_upright
474136bc:	6d616e5f 00000065 4f525245 72652852     _name...ERROR(er
474136cc:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
474136dc:	64252c73 2d73252c 67202d2d 63207465     s,%d,%s--- get c
474136ec:	69666e6f 46432067 45445f47 4e415f46     onfig CFG_DEF_AN
474136fc:	54414d49 5f4e4f49 45574f50 46464f52     IMATION_POWEROFF
4741370c:	4349505f 4449535f 4e4f4c45 414e5f47     _PIC_SIDELONG_NA
4741371c:	6620454d 756c6961 000a6572 4f525245     ME failure..ERRO
4741372c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
4741373c:	252d6425 64252c73 2d73252c 67202d2d     %d-%s,%d,%s--- g
4741374c:	63207465 69666e6f 46432067 45445f47     et config CFG_DE
4741375c:	4e415f46 54414d49 5f4e4f49 45574f50     F_ANIMATION_POWE
4741376c:	5f4e4f52 5f434950 49525055 5f544847     RON_PIC_UPRIGHT_
4741377c:	454d414e 69616620 6572756c 0000000a     NAME failure....
4741378c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
4741379c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
474137ac:	67202d2d 63207465 69666e6f 46432067     -- get config CF
474137bc:	45445f47 4e415f46 54414d49 5f4e4f49     G_DEF_ANIMATION_
474137cc:	45574f50 46464f52 4349505f 5250555f     POWEROFF_PIC_UPR
474137dc:	54484749 4d414e5f 61662045 72756c69     IGHT_NAME failur
474137ec:	00000a65 474134e8 4f525245 72652852     e....4AGERROR(er
474137fc:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
4741380c:	64252c73 2d73252c 63202d2d 61766e61     s,%d,%s--- canva
4741381c:	73692073 6c756620 000a216c 766e6163     s is full!..canv
4741382c:	632e7361 00000000 4f525245 72652852     as.c....ERROR(er
4741383c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
4741384c:	64252c73 2d73252c 6d202d2d 6f6c6c61     s,%d,%s--- mallo
4741385c:	72652063 21726f72 00000a0a 4f525245     c error!....ERRO
4741386c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
4741387c:	252d6425 64252c73 2d73252c 0a202d2d     %d-%s,%d,%s--- .
4741388c:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
4741389c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
474138ac:	2d73252c 72202d2d 28746365 252c6425     ,%s--- rect(%d,%
474138bc:	64252c64 2964252c 766e6920 64696c61     d,%d,%d) invalid
474138cc:	00000a21 4f525245 72652852 3d6f6e72     !...ERROR(errno=
474138dc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
474138ec:	2d73252c 72202d2d 20746365 4e207369     ,%s--- rect is N
474138fc:	0a4c4c55 00000000 7665642f 0062662f     ULL...../dev/fb.
4741390c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
4741391c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
4741392c:	6f202d2d 206e6570 69766564 66206563     -- open device f
4741393c:	61662062 64656c69 000a0a21 4f525245     b failed!...ERRO
4741394c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
4741395c:	252d6425 64252c73 2d73252c 69202d2d     %d-%s,%d,%s--- i
4741396c:	6c74636f 76656420 20656369 66206266     octl device fb f
4741397c:	656c6961 72202164 253d7465 000a0a64     ailed! ret=%d...
4741398c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
4741399c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
474139ac:	6d202d2d 6f6c6c61 61662063 64656c69     -- malloc failed
474139bc:	000a2021 6b736564 5f706f74 73726170     ! ..desktop_pars
474139cc:	632e7265 00000000 00006272 4f525245     er.c....rb..ERRO
474139dc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
474139ec:	252d6425 64252c73 2d73252c 70202d2d     %d-%s,%d,%s--- p
474139fc:	65737261 66756220 20726566 6c696166     arse buffer fail
47413a0c:	0a216465 00000000 4f525245 72652852     ed!.....ERROR(er
47413a1c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
47413a2c:	64252c73 2d73252c 6d202d2d 6f6c6c61     s,%d,%s--- mallo
47413a3c:	61662063 21656c69 0000000a 4f525245     c faile!....ERRO
47413a4c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47413a5c:	252d6425 64252c73 2d73252c 66202d2d     %d-%s,%d,%s--- f
47413a6c:	6e65706f 29732528 69616620 2164656c     open(%s) failed!
47413a7c:	00000a20 7365642e 706f746b 00000000      ....desktop....
47413a8c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47413a9c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47413aac:	49202d2d 6c61766e 70206469 65737261     -- Invalid parse
47413abc:	61682072 656c646e 00000a21 4f525245     r handle!...ERRO
47413acc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47413adc:	252d6425 64252c73 2d73252c 70202d2d     %d-%s,%d,%s--- p
47413aec:	65737261 61682072 656c646e 20736920     arser handle is 
47413afc:	4c4c554e 00000a21 4f525245 72652852     NULL!...ERROR(er
47413b0c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
47413b1c:	64252c73 2d73252c 43202d2d 6e206e61     s,%d,%s--- Can n
47413b2c:	6420746f 72747365 4e20796f 204c4c55     ot destroy NULL 
47413b3c:	646e6168 0a21656c 00000000 6f72702f     handle!...../pro
47413b4c:	73252f63 00716d2f 4f525245 72652852     c/%s/mq.ERROR(er
47413b5c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
47413b6c:	64252c73 2d73252c 63202d2d 74616572     s,%d,%s--- creat
47413b7c:	67736d20 65757120 25206575 61662073      msg queue %s fa
47413b8c:	64656c69 00000a21 5f67736d 706f6f6c     iled!...msg_loop
47413b9c:	0000632e 4f525245 72652852 3d6f6e72     .c..ERROR(errno=
47413bac:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47413bbc:	2d73252c 63202d2d 65736f6c 67736d20     ,%s--- close msg
47413bcc:	65757120 25206575 61662073 64656c69      queue %s failed
47413bdc:	00000a21 4f525245 72652852 3d6f6e72     !...ERROR(errno=
47413bec:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47413bfc:	2d73252c 6f202d2d 206e6570 72616873     ,%s--- open shar
47413c0c:	6d206465 726f6d65 73252079 69616620     ed memory %s fai
47413c1c:	0a64656c 00000000 4f525245 72652852     led.....ERROR(er
47413c2c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
47413c3c:	64252c73 2d73252c 6f202d2d 656e6570     s,%d,%s--- opene
47413c4c:	616e2064 2064656d 616d6573 726f6870     d named semaphor
47413c5c:	25203a65 61662073 64656c69 00000a21     e: %s failed!...
47413c6c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47413c7c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47413c8c:	6f202d2d 206e6570 2067736d 75657571     -- open msg queu
47413c9c:	73252065 69616620 2164656c 0000000a     e %s failed!....
47413cac:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47413cbc:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47413ccc:	75202d2d 6e696c6e 736d206b 75712067     -- unlink msg qu
47413cdc:	20657565 66207325 656c6961 000a2164     eue %s failed!..
47413cec:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47413cfc:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47413d0c:	6d202d2d 616e2071 253a656d 6d202c73     -- mq name:%s, m
47413d1c:	253a6471 00000a64 4f525245 72652852     qd:%d...ERROR(er
47413d2c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
47413d3c:	64252c73 2d73252c 72202d2d 69656365     s,%d,%s--- recei
47413d4c:	6d206576 65206773 726f7272 00000a21     ve msg error!...
47413d5c:	6f72702f 73252f63 6e79732f 65735f63     /proc/%s/sync_se
47413d6c:	64255f6d 00000000 4f525245 72652852     m_%d....ERROR(er
47413d7c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
47413d8c:	64252c73 2d73252c 63202d2d 74616572     s,%d,%s--- creat
47413d9c:	65732065 6870616d 2065726f 66207325     e semaphore %s f
47413dac:	656c6961 000a2164 4f525245 72652852     ailed!..ERROR(er
47413dbc:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
47413dcc:	64252c73 2d73252c 6f202d2d 72756363     s,%d,%s--- occur
47413ddc:	6e6f2073 6d657320 6961775f 21292874     s on sem_wait()!
47413dec:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
47413dfc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47413e0c:	2d73252c 73202d2d 20646e65 636e7973     ,%s--- send sync
47413e1c:	67736d20 206f7420 66207325 656c6961      msg to %s faile
47413e2c:	000a2164 4f525245 72652852 3d6f6e72     d!..ERROR(errno=
47413e3c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47413e4c:	2d73252c 6f202d2d 72756363 6e6f2073     ,%s--- occurs on
47413e5c:	6d657320 6d69745f 61776465 29287469      sem_timedwait()
47413e6c:	00000a21 4f525245 72652852 3d6f6e72     !...ERROR(errno=
47413e7c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47413e8c:	2d73252c 25202d2d 69742c64 6f20656d     ,%s--- %d,time o
47413e9c:	0a217475 00000000 4f525245 72652852     ut!.....ERROR(er
47413eac:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
47413ebc:	64252c73 2d73252c 73202d2d 20646e65     s,%d,%s--- send 
47413ecc:	6e797361 736d2063 6f742067 20732520     async msg to %s 
47413edc:	6c696166 0a216465 00000000 4f525245     failed!.....ERRO
47413eec:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47413efc:	252d6425 64252c73 2d73252c 25202d2d     %d-%s,%d,%s--- %
47413f0c:	61682073 6f6e2073 72632074 65746165     s has not create
47413f1c:	000a2164 6f72702f 73252f63 6e79732f     d!../proc/%s/syn
47413f2c:	68735f63 0000006d 6d68732f 6f6c672f     c_shm.../shm/glo
47413f3c:	5f6c6162 6d5f716d 67616e61 00000065     bal_mq_manage...
47413f4c:	6f637061 6769666e 006f732e 43544157     apconfig.so.WATC
47413f5c:	474f4448 4d49545f 00000045 4f525245     HDOG_TIME...ERRO
47413f6c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47413f7c:	252d6425 64252c73 2d73252c 61202d2d     %d-%s,%d,%s--- a
47413f8c:	696c7070 6e692062 66207469 656c6961     pplib init faile
47413f9c:	000a2164 4f525245 72652852 3d6f6e72     d!..ERROR(errno=
47413fac:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47413fbc:	2d73252c 67202d2d 635f7465 69666e6f     ,%s--- get_confi
47413fcc:	46432867 45445f47 41575f46 44484354     g(CFG_DEF_WATCHD
47413fdc:	545f474f 29454d49 69616620 2164656c     OG_TIME) failed!
47413fec:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
47413ffc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
4741400c:	2d73252c 6c202d2d 2064616f 6f637061     ,%s--- load apco
4741401c:	6769666e 69616620 0a64656c 00000000     nfig failed.....
4741402c:	706d742f 6763752f 2e2f6975 5f697567     /tmp/ucgui/.gui_
4741403c:	5f79656b 6f666966 00000000 4f525245     key_fifo....ERRO
4741404c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
4741405c:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
4741406c:	6e206e61 6620746f 20646e69 000a7325     an not find %s..
4741407c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
4741408c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
4741409c:	6f202d2d 20796c6e 6f6c6c61 20646577     -- only allowed 
474140ac:	63206f74 656e6e6f 25207463 6c672064     to connect %d gl
474140bc:	6c61626f 67736d20 65757120 000a6575     obal msg queue..
474140cc:	47413b94 4741212c 4741891c 4f525245     .;AG,!AG..AGERRO
474140dc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
474140ec:	252d6425 64252c73 2d73252c 20202d2d     %d-%s,%d,%s---  
474140fc:	20776f6e 65736572 73252074 20732720     now reset %s 's 
4741410c:	74666f73 7461775f 6f646863 69742067     soft_watchdog ti
4741411c:	2e72656d 77656e20 70786520 73657269     mer. new expires
4741412c:	0a64253d 00000000 74666f73 65726177     =%d.....software
4741413c:	7461775f 6f646863 00632e67 746e6d2f     _watchdog.c./mnt
4741414c:	7369642f 612f616b 2f737070 616e616d     /diska/apps/mana
4741415c:	2e726567 00707061 6f626572 7320746f     ger.app.reboot s
4741416c:	65747379 2e2e206d 00000a2e 7665642f     ystem ....../dev
4741417c:	0064772f 4f525245 72652852 3d6f6e72     /wd.ERROR(errno=
4741418c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
4741419c:	2d73252c 45202d2d 726f7272 706f203a     ,%s--- Error: op
474141ac:	77206e65 68637461 20676f64 69766564     en watchdog devi
474141bc:	0a0a6563 0000000a 6c797473 63645f65     ce......style_dc
474141cc:	0000632e 4f525245 72652852 3d6f6e72     .c..ERROR(errno=
474141dc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
474141ec:	2d73252c 67202d2d 62207465 6d20706d     ,%s--- get bmp m
474141fc:	69727465 65207363 726f7272 000a0a21     etrics error!...
4741420c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
4741421c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
4741422c:	6c202d2d 2064616f 20706d62 6f727265     -- load bmp erro
4741423c:	0a0a2172 00000000 4f525245 72652852     r!......ERROR(er
4741424c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
4741425c:	64252c73 2d73252c 6c202d2d 2064616f     s,%d,%s--- load 
4741426c:	20627573 20706d62 6f727265 0a0a2172     sub bmp error!..
4741427c:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
4741428c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
4741429c:	2d73252c 70202d2d 6d617261 20736920     ,%s--- param is 
474142ac:	4c4c554e 00000a21 4f525245 72652852     NULL!...ERROR(er
474142bc:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
474142cc:	64252c73 2d73252c 77202d2d 65746972     s,%d,%s--- write
474142dc:	61656820 61662064 64656c69 65722021      head failed! re
474142ec:	746c7573 6425203a 0000000a 4f525245     sult: %d....ERRO
474142fc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
4741430c:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
4741431c:	206e6570 656c6966 20732520 6c696166     pen file %s fail
4741432c:	0a216465 00000000 4f525245 72652852     ed!.....ERROR(er
4741433c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
4741434c:	64252c73 2d73252c 77202d2d 65746972     s,%d,%s--- write
4741435c:	646f6220 61662079 64656c69 65722021      body failed! re
4741436c:	746c7573 6425203a 0000000a 4f525245     sult: %d....ERRO
4741437c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
4741438c:	252d6425 64252c73 2d73252c 72202d2d     %d-%s,%d,%s--- r
4741439c:	20646165 79646f62 69616620 2164656c     ead body failed!
474143ac:	73657220 3a746c75 0a642520 00000000      result: %d.....
474143bc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
474143cc:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
474143dc:	72202d2d 20646165 64616568 69616620     -- read head fai
474143ec:	2164656c 73657220 3a746c75 0a642520     led! result: %d.
474143fc:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
4741440c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
4741441c:	2d73252c 73202d2d 20657a69 6f727265     ,%s--- size erro
4741442c:	0a0a2172 00000000 45524353 4d5f4e45     r!......SCREEN_M
4741443c:	0045444f 6f747541 00000000 69726f48     ODE.Auto....Hori
4741444c:	746e6f7a 00006c61 45524353 415f4e45     zontal..SCREEN_A
4741445c:	474e415f 0000454c 45524353 565f4e45     _ANGLE..SCREEN_V
4741446c:	474e415f 0000454c 45524353 485f4e45     _ANGLE..SCREEN_H
4741447c:	474e415f 0000454c 4f525245 72652852     _ANGLE..ERROR(er
4741448c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
4741449c:	64252c73 2d73252c 72202d2d 20646165     s,%d,%s--- read 
474144ac:	5f474643 45524353 485f4e45 474e415f     CFG_SCREEN_H_ANG
474144bc:	6620454c 656c6961 75202c64 30206573     LE failed, use 0
474144cc:	20736120 61666564 0a746c75 00000000      as default.....
474144dc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
474144ec:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
474144fc:	72202d2d 20646165 5f474643 45524353     -- read CFG_SCRE
4741450c:	565f4e45 474e415f 6620454c 656c6961     EN_V_ANGLE faile
4741451c:	75202c64 30206573 20736120 61666564     d, use 0 as defa
4741452c:	0a746c75 00000000 4f525245 72652852     ult.....ERROR(er
4741453c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
4741454c:	64252c73 2d73252c 72202d2d 20646165     s,%d,%s--- read 
4741455c:	5f474643 45524353 4d5f4e45 2045444f     CFG_SCREEN_MODE 
4741456c:	6c696166 202c6465 20657375 72655622     failed, use "Ver
4741457c:	61636974 6120226c 65642073 6c756166     tical" as defaul
4741458c:	00000a74 74726556 6c616369 00000000     t...Vertical....
4741459c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
474145ac:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
474145bc:	6f202d2d 206e6570 66207325 656c6961     -- open %s faile
474145cc:	000a2164 7665642f 72656b2f 666e696e     d!../dev/kerninf
474145dc:	0000006f 4f525245 72652852 3d6f6e72     o...ERROR(errno=
474145ec:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
474145fc:	2d73252c 69202d2d 7475706e 72617020     ,%s--- input par
4741460c:	74656d61 69287265 296f666e 6e616320     ameter(info) can
4741461c:	746f6e20 20656220 554e2061 70204c4c      not be a NULL p
4741462c:	746e696f 0a217265 00000000 5f737973     ointer!.....sys_
4741463c:	6f666e69 0000632e 4f525245 72652852     info.c..ERROR(er
4741464c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
4741465c:	64252c73 2d73252c 67202d2d 64207465     s,%d,%s--- get d
4741466c:	69207665 206f666e 6c696166 0a216465     ev info failed!.
4741467c:	00000000 746e6d2f 7369642f 612f616b     ..../mnt/diska/a
4741468c:	2f737070 5f67736d 76726573 7070612e     pps/msg_serv.app
4741469c:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
474146ac:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
474146bc:	2d73252c 73202d2d 5f646e65 636e7973     ,%s--- send_sync
474146cc:	67736d5f 69616620 0a64656c 00000000     _msg failed.....
474146dc:	444e414e 45534142 00000000 4e49414d     NANDBASE....MAIN
474146ec:	5349445f 0000004b 4f525245 72652852     _DISK...ERROR(er
474146fc:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
4741470c:	64252c73 2d73252c 73202d2d 635f7465     s,%d,%s--- set_c
4741471c:	69666e6f 46432867 414d5f47 445f4e49     onfig(CFG_MAIN_D
4741472c:	2c4b5349 29642520 72726520 0a21726f     ISK, %d) error!.
4741473c:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
4741474c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
4741475c:	2d73252c 67202d2d 635f7465 69666e6f     ,%s--- get_confi
4741476c:	46432867 414d5f47 445f4e49 294b5349     g(CFG_MAIN_DISK)
4741477c:	72726520 0a21726f 00000000 4f525245      error!.....ERRO
4741478c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
4741479c:	252d6425 64252c73 2d73252c 67202d2d     %d-%s,%d,%s--- g
474147ac:	635f7465 69666e6f 46432867 414e5f47     et_config(CFG_NA
474147bc:	4142444e 20294553 6f727265 000a2172     NDBASE) error!..
474147cc:	7665642f 006d702f 5f737973 632e6d70     /dev/pm.sys_pm.c
474147dc:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
474147ec:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
474147fc:	2d73252c 63202d2d 65736f6c 20732520     ,%s--- close %s 
4741480c:	6c696166 0a216465 00000000 4f525245     failed!.....ERRO
4741481c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
4741482c:	252d6425 64252c73 2d73252c 69202d2d     %d-%s,%d,%s--- i
4741483c:	6c74636f 69616620 2164656c 0000000a     octl failed!....
4741484c:	61766e69 0064696c 445f6161 00000046     invalid.aa_DF...
4741485c:	00006561 315f6661 00000000 00006b61     ae..af_1....ak..
4741486c:	00006d61 00006e61 00007261 00007361     am..an..ar..as..
4741487c:	00007661 00007961 315f7a61 00000000     av..ay..az_1....
4741488c:	325f7a61 00000000 00006162 425f6562     az_2....ba..be_B
4741489c:	00000059 425f6762 00000047 00006862     Y...bg_BG...bh..
474148ac:	00006962 00006d62 00006e62 00006f62     bi..bm..bn..bo..
474148bc:	00007262 425f7362 00000041 415f6163     br..bs_BA...ca_A
474148cc:	00000044 00006563 00006863 00006f63     D...ce..ch..co..
474148dc:	00007263 435f7363 0000005a 00007563     cr..cs_CZ...cu..
474148ec:	00007663 00007963 325f7963 00000000     cv..cy..cy_2....
474148fc:	445f6164 0000004b 415f6564 00000054     da_DK...de_AT...
4741490c:	435f6564 00000048 475f6564 00000045     de_CH...de_GE...
4741491c:	4c5f6564 00000049 4c5f6564 00000055     de_LI...de_LU...
4741492c:	00007664 00007a64 00006565 00006c65     dv..dz..ee..el..
4741493c:	455f6c65 00000047 415f6e65 00000055     el_EG...en_AU...
4741494c:	425f6e65 0000005a 435f6e65 00000041     en_BZ...en_CA...
4741495c:	475f6e65 00000042 495f6e65 00000045     en_GB...en_IE...
4741496c:	4a5f6e65 0000004d 4e5f6e65 0000005a     en_JM...en_NZ...
4741497c:	505f6e65 00000048 545f6e65 00000054     en_PH...en_TT...
4741498c:	555f6e65 00000053 5a5f6e65 00000041     en_US...en_ZA...
4741499c:	5a5f6e65 00000057 00006f65 415f7365     en_ZW...eo..es_A
474149ac:	00000052 425f7365 0000004f 435f7365     R...es_BO...es_C
474149bc:	0000004c 435f7365 0000004f 435f7365     L...es_CO...es_C
474149cc:	00000052 445f7365 0000004d 455f7365     R...es_DM...es_E
474149dc:	00000043 455f7365 00000053 475f7365     C...es_ES...es_G
474149ec:	00000054 485f7365 0000004e 4d5f7365     T...es_HN...es_M
474149fc:	00000058 4e5f7365 00000049 505f7365     X...es_NI...es_P
47414a0c:	00000041 505f7365 00000045 505f7365     A...es_PE...es_P
47414a1c:	00000052 535f7365 00000056 315f7365     R...es_SV...es_1
47414a2c:	00000000 325f7365 00000000 565f7365     ....es_2....es_V
47414a3c:	00000045 455f7465 00000045 315f7565     E...et_EE...eu_1
47414a4c:	00000000 315f6166 00000000 325f6166     ....fa_1....fa_2
47414a5c:	00000000 00006666 465f6966 00000049     ....ff..fi_FI...
47414a6c:	00006a66 465f6f66 0000004f 00007266     fj..fo_FO...fr..
47414a7c:	425f7266 00000045 435f7266 00000041     fr_BE...fr_CA...
47414a8c:	435f7266 00000048 465f7266 00000052     fr_CH...fr_FR...
47414a9c:	4c5f7266 00000055 4d5f7266 00000043     fr_LU...fr_MC...
47414aac:	00007966 00006167 00006467 00006c67     fy..ga..gd..gl..
47414abc:	315f6c67 00000000 00006e67 00007567     gl_1....gn..gu..
47414acc:	00007667 00006168 495f6568 0000004c     gv..ha..he_IL...
47414adc:	485f6968 00000049 00006f68 485f7268     hi_HI...ho..hr_H
47414aec:	00000052 00007468 485f7568 00000055     R...ht..hu_HU...
47414afc:	00007968 00007a68 00006169 495f6469     hy..hz..ia..id_I
47414b0c:	00000044 00006569 00006769 00006b69     D...ie..ig..ik..
47414b1c:	00006f69 495f7369 00000053 435f7469     io..is_IS...it_C
47414b2c:	00000048 495f7469 00000054 00007569     H...it_IT...iu..
47414b3c:	4a5f616a 00000050 0000766a 0000616b     ja_JP...jv..ka..
47414b4c:	435f676b 00000047 0000696b 00006a6b     kg_CG...ki..kj..
47414b5c:	4b5f6b6b 0000005a 00006c6b 00006d6b     kk_KZ...kl..km..
47414b6c:	00006e6b 4b5f6f6b 00000050 0000726b     kn..ko_KP...kr..
47414b7c:	0000736b 0000756b 0000766b 0000776b     ks..ku..kv..kw..
47414b8c:	4b5f796b 00000047 0000616c 0000626c     ky_KG...la..lb..
47414b9c:	0000676c 0000696c 00006e6c 00006f6c     lg..li..ln..lo..
47414bac:	4c5f746c 00000054 0000756c 4c5f766c     lt_LT...lu..lv_L
47414bbc:	00000056 0000676d 0000686d 4e5f696d     V...mg..mh..mi_N
47414bcc:	0000005a 4d5f6b6d 0000004b 00006c6d     Z...mk_MK...ml..
47414bdc:	4d5f6e6d 0000004e 00006f6d 0000726d     mn_MN...mo..mr..
47414bec:	425f736d 0000004e 4d5f736d 00000059     ms_BN...ms_MY...
47414bfc:	4d5f746d 00000054 0000796d 0000616e     mt_MT...my..na..
47414c0c:	0000646e 0000656e 0000676e 425f6c6e     nd..ne..ng..nl_B
47414c1c:	00000045 4e5f6c6e 0000004c 535f6c6e     E...nl_NL...nl_S
47414c2c:	00000041 4e5f6f6e 0000004f 0000726e     A...no_NO...nr..
47414c3c:	0000766e 0000796e 0000636f 00006a6f     nv..ny..oc..oj..
47414c4c:	00006d6f 0000726f 00006170 00006970     om..or..pa..pi..
47414c5c:	505f6c70 0000004c 00007370 425f7470     pl_PL...ps..pt_B
47414c6c:	00000052 505f7470 00000054 425f7571     R...pt_PT...qu_B
47414c7c:	0000004f 455f7571 00000043 505f7571     O...qu_EC...qu_P
47414c8c:	00000045 00006e72 525f6f72 0000004f     E...rn..ro_RO...
47414c9c:	525f7572 00000055 00007772 00006173     ru_RU...rw..sa..
47414cac:	00006373 00006473 315f6573 00000000     sc..sd..se_1....
47414cbc:	325f6573 00000000 335f6573 00000000     se_2....se_3....
47414ccc:	345f6573 00000000 355f6573 00000000     se_4....se_5....
47414cdc:	365f6573 00000000 375f6573 00000000     se_6....se_7....
47414cec:	385f6573 00000000 465f6573 00000049     se_8....se_FI...
47414cfc:	4e5f6573 0000004f 535f6573 00000045     se_NO...se_SE...
47414d0c:	00006773 00006873 00006973 535f6b73     sg..sh..si..sk_S
47414d1c:	0000004b 535f6c73 0000004c 00006e73     K...sl_SL...sn..
47414d2c:	00006f73 415f7173 0000004c 00007273     so..sq_AL...sr..
47414d3c:	525f7273 00000053 00007573 465f7673     sr_RS...su..sv_F
47414d4c:	00000049 535f7673 00000045 00007773     I...sv_SE...sw..
47414d5c:	00006174 00006574 00006774 545f6874     ta..te..tg..th_T
47414d6c:	00000048 00006974 00006b74 00006c74     H...ti..tk..tl..
47414d7c:	00006e74 315f6e74 00000000 00006f74     tn..tn_1....to..
47414d8c:	545f7274 00000052 00007374 315f7474     tr_TR...ts..tt_1
47414d9c:	00000000 00007774 00007974 00006775     ....tw..ty..ug..
47414dac:	555f6b75 00000041 00007275 555f7a75     uk_UA...ur..uz_U
47414dbc:	0000005a 345f7a75 00000000 00006576     Z...uz_4....ve..
47414dcc:	565f6976 00000049 00006f76 00006177     vi_VI...vo..wa..
47414ddc:	00006f77 00006878 00006979 00006f79     wo..xh..yi..yo..
47414dec:	0000617a 315f617a 00000000 435f687a     za..za_1....zh_C
47414dfc:	0000004e 535f687a 00000047 545f687a     N...zh_SG...zh_T
47414e0c:	00000057 5a5f757a 00000041 45534552     W...zu_ZA...RESE
47414e1c:	44455652 0031305f 45534552 44455652     RVED_01.RESERVED
47414e2c:	0032305f 45534552 44455652 0033305f     _02.RESERVED_03.
47414e3c:	45534552 44455652 0034305f 45534552     RESERVED_04.RESE
47414e4c:	44455652 0035305f 45534552 44455652     RVED_05.RESERVED
47414e5c:	0036305f 45534552 44455652 0037305f     _06.RESERVED_07.
47414e6c:	5f525543 4d454854 00000045 4f525245     CUR_THEME...ERRO
47414e7c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47414e8c:	252d6425 64252c73 2d73252c 73202d2d     %d-%s,%d,%s--- s
47414e9c:	635f7465 69666e6f 61662067 64656c69     et_config failed
47414eac:	00000a21 5f737973 6f736572 65637275     !...sys_resource
47414ebc:	0000632e 632f7325 6f6d6d6f 2f69756e     .c..%s/commonui/
47414ecc:	00007325 746e6d2f 7369642f 6c2f616b     %s../mnt/diska/l
47414edc:	00006269 746e6d2f 7369642f 612f616b     ib../mnt/diska/a
47414eec:	00737070 252f7325 73252f73 00000000     pps.%s/%s/%s....
47414efc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47414f0c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47414f1c:	67202d2d 63207465 65727275 6120746e     -- get current a
47414f2c:	6e207070 20656d61 6c696166 0a216465     pp name failed!.
47414f3c:	00000000 474e414c 444f435f 00005345     ....LANG_CODES..
47414f4c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47414f5c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47414f6c:	6c202d2d 5f676e61 69206469 6f6e2073     -- lang_id is no
47414f7c:	6e692074 2c305b20 34353220 000a215d     t in [0, 254]!..
47414f8c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47414f9c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47414fac:	69202d2d 7475706e 72617020 74656d61     -- input paramet
47414fbc:	6c287265 5f676e61 65646f63 69202973     er(lang_codes) i
47414fcc:	20612073 4c4c554e 696f7020 7265746e     s a NULL pointer
47414fdc:	00000a21 746e6d2f 7478652f 616e7265     !.../mnt/externa
47414fec:	0000006c 746e6d2f 7261632f 00000064     l.../mnt/card...
47414ffc:	5f747570 73696c70 6e695f74 6964615f     put_plist_in_adi
4741500c:	00006b73 746e6d2f 7369642f 0000306b     sk../mnt/disk0..
4741501c:	0000003b 746e6d2f 7369642f 732f616b     ;.../mnt/diska/s
4741502c:	002f7379 4f525245 72652852 3d6f6e72     ys/.ERROR(errno=
4741503c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
4741504c:	2d73252c 67202d2d 635f7465 69666e6f     ,%s--- get_confi
4741505c:	73252867 61662029 64656c69 00000a21     g(%s) failed!...
4741506c:	52455355 4e4f465f 41565f54 0044494c     USER_FONT_VALID.
4741507c:	52455355 4e4f465f 00000054 41464544     USER_FONT...DEFA
4741508c:	5f544c55 544e4f46 00000000 59515746     ULT_FONT....FWQY
4741509c:	00000000 73257325 00000000 4f525245     ....%s%s....ERRO
474150ac:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
474150bc:	252d6425 64252c73 2d73252c 43202d2d     %d-%s,%d,%s--- C
474150cc:	6f6e6e61 72632074 65746165 72696420     annot create dir
474150dc:	6f746365 27207972 0a277325 00000000     ectory '%s'.....
474150ec:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
474150fc:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
4741510c:	68202d2d 6e207361 616d206f 64206e69     -- has no main d
4741511c:	0a6b7369 00000000 474e414c 444f435f     isk.....LANG_COD
4741512c:	415f5345 00004c4c 6c6c616d 6620636f     ES_ALL..malloc f
4741513c:	656c6961 000a2164 746e6d2f 7369642f     ailed!../mnt/dis
4741514c:	612f616b 2f737070 6e75616c 72656863     ka/apps/launcher
4741515c:	00000000 6e616c2f 65642e67 6f746b73     ..../lang.deskto
4741516c:	00000070 656d614e 5d73255b 00000000     p...Name[%s]....
4741517c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
4741518c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
4741519c:	67202d2d 635f7465 69666e6f 46432867     -- get_config(CF
474151ac:	414c5f47 435f474e 5345444f 4c4c415f     G_LANG_CODES_ALL
474151bc:	61662029 64656c69 00000a21 4f525245     ) failed!...ERRO
474151cc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
474151dc:	252d6425 64252c73 2d73252c 67202d2d     %d-%s,%d,%s--- g
474151ec:	73207465 6f707075 6c207472 75676e61     et support langu
474151fc:	20656761 65646f63 61662073 64656c69     age codes failed
4741520c:	00000a21 4f525245 72652852 3d6f6e72     !...ERROR(errno=
4741521c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
4741522c:	2d73252c 63202d2d 74616572 65642065     ,%s--- create de
4741523c:	6f746b73 61702070 72657372 69616620     sktop parser fai
4741524c:	2164656c 0000000a 47415170 4741728c     led!....pQAG.rAG
4741525c:	5f44434c 4d454854 00005345 5f525543     LCD_THEMES..CUR_
4741526c:	545f5654 454d4548 00000000 545f5654     TV_THEME....TV_T
4741527c:	454d4548 00000053 5f44434c 6c707041     HEMES...LCD_Appl
4741528c:	74616369 736e6f69 00000000 415f5654     ications....TV_A
4741529c:	696c7070 69746163 00736e6f 65646f6d     pplications.mode
474152ac:	74706f5f 5f6e6f69 00626772 65646f6d     _option_rgb.mode
474152bc:	64636c5f 74706f5f 5f6e6f69 00626772     _lcd_option_rgb.
474152cc:	65646f6d 5f76745f 6974706f 725f6e6f     mode_tv_option_r
474152dc:	00006267 65646f6d 74706f5f 5f6e6f69     gb..mode_option_
474152ec:	00767579 65646f6d 64636c5f 74706f5f     yuv.mode_lcd_opt
474152fc:	5f6e6f69 00767579 65646f6d 5f76745f     ion_yuv.mode_tv_
4741530c:	6974706f 795f6e6f 00007675 65646f6d     option_yuv..mode
4741531c:	6d6f635f 006e6f6d 65646f6d 64636c5f     _common.mode_lcd
4741532c:	6d6f635f 006e6f6d 65646f6d 5f76745f     _common.mode_tv_
4741533c:	6d6d6f63 00006e6f 65646f6d 7070615f     common..mode_app
4741534c:	6168635f 0065676e 65646f6d 64636c5f     _change.mode_lcd
4741535c:	7070615f 6168635f 0065676e 65646f6d     _app_change.mode
4741536c:	5f76745f 5f707061 6e616863 00006567     _tv_app_change..
4741537c:	746f6870 6c735f6f 5f656469 65666665     photo_slide_effe
4741538c:	6d5f7463 0065646f 746f6870 636c5f6f     ct_mode.photo_lc
4741539c:	6c735f64 5f656469 65666665 6d5f7463     d_slide_effect_m
474153ac:	0065646f 746f6870 76745f6f 696c735f     ode.photo_tv_sli
474153bc:	655f6564 63656666 6f6d5f74 00006564     de_effect_mode..
474153cc:	74746573 5f676e69 756e656d 7664615f     setting_menu_adv
474153dc:	65636e61 68735f64 655f776f 63656666     anced_show_effec
474153ec:	69765f74 6c626973 00000065 74746573     t_visible...sett
474153fc:	5f676e69 756e656d 7664615f 65636e61     ing_menu_advance
4741540c:	636c5f64 68735f64 655f776f 63656666     d_lcd_show_effec
4741541c:	69765f74 6c626973 00000065 74746573     t_visible...sett
4741542c:	5f676e69 756e656d 7664615f 65636e61     ing_menu_advance
4741543c:	76745f64 6f68735f 66655f77 74636566     d_tv_show_effect
4741544c:	7369765f 656c6269 00000000 74746573     _visible....sett
4741545c:	5f676e69 756e656d 7664615f 65636e61     ing_menu_advance
4741546c:	70745f64 6c61635f 61726269 69765f74     d_tp_calibrat_vi
4741547c:	6c626973 00000065 74746573 5f676e69     sible...setting_
4741548c:	756e656d 7664615f 65636e61 636c5f64     menu_advanced_lc
4741549c:	70745f64 6c61635f 61726269 69765f74     d_tp_calibrat_vi
474154ac:	6c626973 00000065 74746573 5f676e69     sible...setting_
474154bc:	756e656d 7664615f 65636e61 76745f64     menu_advanced_tv
474154cc:	5f70745f 696c6163 74617262 7369765f     _tp_calibrat_vis
474154dc:	656c6269 00000000 746f6870 6e655f6f     ible....photo_en
474154ec:	656c6261 7465735f 65666665 00007463     able_seteffect..
474154fc:	746f6870 636c5f6f 6e655f64 656c6261     photo_lcd_enable
4741550c:	7465735f 65666665 00007463 746f6870     _seteffect..phot
4741551c:	76745f6f 616e655f 5f656c62 65746573     o_tv_enable_sete
4741552c:	63656666 00000074 746f6870 65735f6f     ffect...photo_se
4741553c:	6f625f74 6f6c746f 00006f67 746f6870     t_bootlogo..phot
4741554c:	636c5f6f 65735f64 6f625f74 6f6c746f     o_lcd_set_bootlo
4741555c:	00006f67 746f6870 76745f6f 7465735f     go..photo_tv_set
4741556c:	6f6f625f 676f6c74 0000006f 746f6870     _bootlogo...phot
4741557c:	65735f6f 74735f74 62646e61 676f6c79     o_set_standbylog
4741558c:	0000006f 746f6870 636c5f6f 65735f64     o...photo_lcd_se
4741559c:	74735f74 62646e61 676f6c79 0000006f     t_standbylogo...
474155ac:	746f6870 76745f6f 7465735f 6174735f     photo_tv_set_sta
474155bc:	7962646e 6f676f6c 00000000 6973756d     ndbylogo....musi
474155cc:	6e655f63 5f726574 75626c61 6f635f6d     c_enter_album_co
474155dc:	66726576 00776f6c 6973756d 636c5f63     verflow.music_lc
474155ec:	6e655f64 5f726574 75626c61 6f635f6d     d_enter_album_co
474155fc:	66726576 00776f6c 6973756d 76745f63     verflow.music_tv
4741560c:	746e655f 615f7265 6d75626c 766f635f     _enter_album_cov
4741561c:	6c667265 0000776f 6973756d 6c615f63     erflow..music_al
4741562c:	5f6d7562 635f6975 676e6168 00000065     bum_ui_change...
4741563c:	6973756d 636c5f63 6c615f64 5f6d7562     music_lcd_album_
4741564c:	635f6975 676e6168 00000065 6973756d     ui_change...musi
4741565c:	76745f63 626c615f 755f6d75 68635f69     c_tv_album_ui_ch
4741566c:	65676e61 00000000 74746573 5f676e69     ange....setting_
4741567c:	756e656d 7369645f 79616c70 7369765f     menu_display_vis
4741568c:	656c6269 00000000 74746573 5f676e69     ible....setting_
4741569c:	5f64636c 756e656d 7369645f 79616c70     lcd_menu_display
474156ac:	7369765f 656c6269 00000000 74746573     _visible....sett
474156bc:	5f676e69 6d5f7674 5f756e65 70736964     ing_tv_menu_disp
474156cc:	5f79616c 69736976 00656c62 74746573     lay_visible.sett
474156dc:	5f676e69 756e656d 776f705f 765f7265     ing_menu_power_v
474156ec:	62697369 0000656c 74746573 5f676e69     isible..setting_
474156fc:	5f64636c 756e656d 776f705f 765f7265     lcd_menu_power_v
4741570c:	62697369 0000656c 74746573 5f676e69     isible..setting_
4741571c:	6d5f7674 5f756e65 65776f70 69765f72     tv_menu_power_vi
4741572c:	6c626973 00000065 74746573 5f676e69     sible...setting_
4741573c:	756e656d 7461645f 69745f65 765f656d     menu_date_time_v
4741574c:	62697369 0000656c 74746573 5f676e69     isible..setting_
4741575c:	5f64636c 756e656d 7461645f 69745f65     lcd_menu_date_ti
4741576c:	765f656d 62697369 0000656c 74746573     me_visible..sett
4741577c:	5f676e69 6d5f7674 5f756e65 65746164     ing_tv_menu_date
4741578c:	6d69745f 69765f65 6c626973 00000065     _time_visible...
4741579c:	74746573 5f676e69 756e656d 6e616c5f     setting_menu_lan
474157ac:	67617567 69765f65 6c626973 00000065     guage_visible...
474157bc:	74746573 5f676e69 5f64636c 756e656d     setting_lcd_menu
474157cc:	6e616c5f 67617567 69765f65 6c626973     _language_visibl
474157dc:	00000065 74746573 5f676e69 6d5f7674     e...setting_tv_m
474157ec:	5f756e65 676e616c 65676175 7369765f     enu_language_vis
474157fc:	656c6269 00000000 74746573 5f676e69     ible....setting_
4741580c:	756e656d 6e79735f 6c705f63 5f747369     menu_sync_plist_
4741581c:	69736976 00656c62 74746573 5f676e69     visible.setting_
4741582c:	5f64636c 756e656d 6e79735f 6c705f63     lcd_menu_sync_pl
4741583c:	5f747369 69736976 00656c62 74746573     ist_visible.sett
4741584c:	5f676e69 6d5f7674 5f756e65 636e7973     ing_tv_menu_sync
4741585c:	696c705f 765f7473 62697369 0000656c     _plist_visible..
4741586c:	74746573 5f676e69 756e656d 7664615f     setting_menu_adv
4741587c:	65636e61 69765f64 6c626973 00000065     anced_visible...
4741588c:	74746573 5f676e69 5f64636c 756e656d     setting_lcd_menu
4741589c:	7664615f 65636e61 69765f64 6c626973     _advanced_visibl
474158ac:	00000065 74746573 5f676e69 6d5f7674     e...setting_tv_m
474158bc:	5f756e65 61766461 6465636e 7369765f     enu_advanced_vis
474158cc:	656c6269 00000000 74746573 5f676e69     ible....setting_
474158dc:	756e656d 6a64615f 5f747375 65726373     menu_adjust_scre
474158ec:	735f6e65 5f657a69 69736976 00656c62     en_size_visible.
474158fc:	74746573 5f676e69 5f64636c 756e656d     setting_lcd_menu
4741590c:	6a64615f 5f747375 65726373 735f6e65     _adjust_screen_s
4741591c:	5f657a69 69736976 00656c62 74746573     ize_visible.sett
4741592c:	5f676e69 6d5f7674 5f756e65 756a6461     ing_tv_menu_adju
4741593c:	735f7473 65657263 69735f6e 765f657a     st_screen_size_v
4741594c:	62697369 0000656c 65776f70 5f6e6f72     isible..poweron_
4741595c:	72617473 6f6d5f74 00006564 65776f70     start_mode..powe
4741596c:	5f6e6f72 5f64636c 72617473 6f6d5f74     ron_lcd_start_mo
4741597c:	00006564 65776f70 5f6e6f72 735f7674     de..poweron_tv_s
4741598c:	74726174 646f6d5f 00000065 65776f70     tart_mode...powe
4741599c:	66666f72 6174735f 6d5f7472 0065646f     roff_start_mode.
474159ac:	65776f70 66666f72 64636c5f 6174735f     poweroff_lcd_sta
474159bc:	6d5f7472 0065646f 65776f70 66666f72     rt_mode.poweroff
474159cc:	5f76745f 72617473 6f6d5f74 00006564     _tv_start_mode..
474159dc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
474159ec:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
474159fc:	73202d2d 61207465 206f7475 6e617473     -- set auto stan
47415a0c:	20796264 656c6469 6d697420 61662065     dby idle time fa
47415a1c:	64656c69 00000a21 5f737973 74746573     iled!...sys_sett
47415a2c:	73676e69 0000632e 4f525245 72652852     ings.c..ERROR(er
47415a3c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
47415a4c:	64252c73 2d73252c 69202d2d 6c74636f     s,%d,%s--- ioctl
47415a5c:	54455328 5050415f 4154535f 29535554     (SET_APP_STATUS)
47415a6c:	69616620 2164656c 0000000a 4f525245      failed!....ERRO
47415a7c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47415a8c:	252d6425 64252c73 2d73252c 73202d2d     %d-%s,%d,%s--- s
47415a9c:	6c207465 62206463 6c6b6361 74686769     et lcd backlight
47415aac:	69616620 2164656c 0000000a 7665642f      failed!..../dev
47415abc:	6374722f 00000000 7665642f 616c612f     /rtc..../dev/ala
47415acc:	00006d72 4f525245 72652852 3d6f6e72     rm..ERROR(errno=
47415adc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47415aec:	2d73252c 73202d2d 72207465 64206374     ,%s--- set rtc d
47415afc:	26657461 656d6974 69616620 2164656c     ate&time failed!
47415b0c:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
47415b1c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47415b2c:	2d73252c 72202d2d 74657365 616c6120     ,%s--- reset ala
47415b3c:	65206d72 726f7272 0000000a 4f525245     rm error....ERRO
47415b4c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47415b5c:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
47415b6c:	206e6570 65207325 726f7272 00000a21     pen %s error!...
47415b7c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47415b8c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47415b9c:	67202d2d 72207465 64206374 20657461     -- get rtc date 
47415bac:	20646e61 656d6974 69616620 2164656c     and time failed!
47415bbc:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
47415bcc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47415bdc:	2d73252c 67202d2d 64207465 72206d72     ,%s--- get drm r
47415bec:	64206374 20657461 20646e61 656d6974     tc date and time
47415bfc:	69616620 2164656c 0000000a 4f525245      failed!....ERRO
47415c0c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47415c1c:	252d6425 64252c73 2d73252c 73202d2d     %d-%s,%d,%s--- s
47415c2c:	64207465 72206d72 64206374 20657461     et drm rtc date 
47415c3c:	20646e61 656d6974 69616620 2164656c     and time failed!
47415c4c:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
47415c5c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47415c6c:	2d73252c 63202d2d 676e6168 6f742065     ,%s--- change to
47415c7c:	61747320 7261646e 65732064 646e6f63      standard second
47415c8c:	69616620 2164656c 0000000a 62616e65      failed!....enab
47415c9c:	0000656c 4f525245 72652852 3d6f6e72     le..ERROR(errno=
47415cac:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47415cbc:	2d73252c 25202d2d 79732073 6d657473     ,%s--- %s system
47415ccc:	65766520 6420746e 63657465 61662074      event detect fa
47415cdc:	64656c69 00000a21 61736964 00656c62     iled!...disable.
47415cec:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47415cfc:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47415d0c:	73202d2d 665f7379 6962726f 68735f64     -- sys_forbid_sh
47415d1c:	6374726f 6b5f7475 66207965 656c6961     ortcut_key faile
47415d2c:	000a2164 554f5654 49445f54 414c5053     d!..TVOUT_DISPLA
47415d3c:	5f524559 004d554e 554f5654 49555f54     YER_NUM.TVOUT_UI
47415d4c:	4449575f 00004854 554f5654 49555f54     _WIDTH..TVOUT_UI
47415d5c:	4945485f 00544847 7665642f 64636c2f     _HEIGHT./dev/lcd
47415d6c:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
47415d7c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47415d8c:	2d73252c 67202d2d 6c207465 72206463     ,%s--- get lcd r
47415d9c:	66207365 756c6961 0a216572 00000000     es failure!.....
47415dac:	5f544553 50534944 5f59414c 45444f4d     SET_DISPLAY_MODE
47415dbc:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
47415dcc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
47415ddc:	2d73252c 69202d2d 6b6f766e 6f692065     ,%s--- invoke io
47415dec:	206c7463 6c696166 0a216465 00000000     ctl failed!.....
47415dfc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47415e0c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47415e1c:	67202d2d 64207465 6c707369 72657961     -- get displayer
47415e2c:	63727320 6d696420 69736e65 66206e6f      src dimension f
47415e3c:	756c6961 0a216572 00000000 554f5654     ailure!.....TVOU
47415e4c:	56435f54 4f5f5342 45534646 00575f54     T_CVBS_OFFSET_W.
47415e5c:	554f5654 44485f54 4f5f494d 45534646     TVOUT_HDMI_OFFSE
47415e6c:	00575f54 554f5654 44485f54 4f5f494d     T_W.TVOUT_HDMI_O
47415e7c:	45534646 00485f54 554f5654 50595f54     FFSET_H.TVOUT_YP
47415e8c:	5f525042 5346464f 575f5445 00000000     BPR_OFFSET_W....
47415e9c:	554f5654 50595f54 5f525042 5346464f     TVOUT_YPBPR_OFFS
47415eac:	485f5445 00000000 554f5654 56435f54     ET_H....TVOUT_CV
47415ebc:	4f5f5342 45534646 00485f54 4f525245     BS_OFFSET_H.ERRO
47415ecc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47415edc:	252d6425 64252c73 2d73252c 73202d2d     %d-%s,%d,%s--- s
47415eec:	64207465 6c707369 6f207961 65736666     et display offse
47415efc:	72652074 2e726f72 0000000a 7362696c     t error.....libs
47415f0c:	646e756f 006f732e 43494f56 44485f45     ound.so.VOICE_HD
47415f1c:	4d5f494d 0045444f 4f525245 72652852     MI_MODE.ERROR(er
47415f2c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
47415f3c:	64252c73 2d73252c 5f202d2d 5f746573     s,%d,%s--- _set_
47415f4c:	6d5f6f61 2065646f 6c696166 00000a21     ao_mode fail!...
47415f5c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
47415f6c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
47415f7c:	5f202d2d 5f746573 70736964 6579616c     -- _set_displaye
47415f8c:	61662072 0a216c69 00000000 4f525245     r fail!.....ERRO
47415f9c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
47415fac:	252d6425 64252c73 2d73252c 64202d2d     %d-%s,%d,%s--- d
47415fbc:	65706f6c 696c206e 756f7362 6620646e     lopen libsound f
47415fcc:	656c6961 000a0a64 4f525245 72652852     ailed...ERROR(er
47415fdc:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
47415fec:	64252c73 2d73252c 73202d2d 646e756f     s,%d,%s--- sound
47415ffc:	5f6f615f 646e6168 6920656c 554e2073     _ao_handle is NU
4741600c:	0a0a4c4c 00000000 4f525245 72652852     LL......ERROR(er
4741601c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
4741602c:	64252c73 2d73252c 73202d2d 4d207465     s,%d,%s--- set M
4741603c:	415f4d4d 4f4d5f4f 65204544 726f7272     MM_AO_MODE error
4741604c:	00000a0a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
4741605c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
4741606c:	2d73252c 73202d2d 675f7379 645f7465     ,%s--- sys_get_d
4741607c:	6c707369 72657961 66666f5f 20746573     isplayer_offset 
4741608c:	6c696166 00000a21 4f525245 72652852     fail!...ERROR(er
4741609c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
474160ac:	64252c73 2d73252c 73202d2d 735f7379     s,%d,%s--- sys_s
474160bc:	645f7465 6c707369 72657961 66666f5f     et_displayer_off
474160cc:	20746573 6c696166 00000a21 554f5654     set fail!...TVOU
474160dc:	00000054 0066664f 554f5654 4e495f54     T...Off.TVOUT_IN
474160ec:	00005449 494d4448 00000000 4353544e     IT..HDMI....NTSC
474160fc:	00000000 004c4150 59425059 00000052     ....PAL.YPBYR...
4741610c:	554f5654 44485f54 535f494d 00455a49     TVOUT_HDMI_SIZE.
4741611c:	50425059 00000052 554f5654 50595f54     YPBPR...TVOUT_YP
4741612c:	5f525042 455a4953 00000000 666e6f63     BPR_SIZE....conf
4741613c:	745f6769 65645f76 74636574 6564203a     ig_tv_detect: de
4741614c:	74636574 61747320 2e207472 000a2e2e     tect start .....
4741615c:	7665642f 6d64682f 6f6d5f69 6f74696e     /dev/hdmi_monito
4741616c:	00000072 7665642f 6f76742f 00007475     r.../dev/tvout..
4741617c:	696d6468 61747320 203a6574 000a6425     hdmi state: %d..
4741618c:	70627079 726f2072 62766320 74732073     ypbpr or cvbs st
4741619c:	3a657461 0a642520 00000000 666e6f63     ate: %d.....conf
474161ac:	745f6769 65645f76 74636574 6564203a     ig_tv_detect: de
474161bc:	74636574 646e6520 2e2e2e20 0000000a     tect end .......
474161cc:	33323130 37363534 62613938 66656463     0123456789abcdef
474161dc:	6a696867 6e6d6c6b 7271706f 76757473     ghijklmnopqrstuv
474161ec:	7a797877 00000000 33323130 37363534     wxyz....01234567
474161fc:	42413938 46454443 4a494847 4e4d4c4b     89ABCDEFGHIJKLMN
4741620c:	5251504f 56555453 5a595857 00000000     OPQRSTUVWXYZ....
4741621c:	4c554e3c                                 <NULL>.

Disassembly of section .fini:

47416224 <_fini>:
47416224:	27bdffe0 	addiu	sp,sp,-32
47416228:	afbf0014 	sw	ra,20(sp)
4741622c:	0dd041b6 	jal	474106d8 <__do_global_dtors_aux>
47416230:	00000000 	nop
47416234:	8fbf0014 	lw	ra,20(sp)
47416238:	27bd0020 	addiu	sp,sp,32
4741623c:	03e00008 	jr	ra
47416240:	00000000 	nop
