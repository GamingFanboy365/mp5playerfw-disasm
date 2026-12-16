# alarm.ko
# sha256 82d20967d85de66a5ea87bcc6a631734a3e4f92e1b6c9563cda703d1ca21cfe2
# architecture: mips:isa32r2, flags 0x00000002:
# EXEC_P
# start address 0xca4047f4
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         000047f4  ca400000  ca400000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .init         00000154  ca4047f4  ca4047f4  00004868  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000074  ca404948  ca404948  000049bc  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 __ksymtab_strings 00000090  ca4049bc  ca4049bc  00004a30  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   4 __ksymtab     00000038  ca404a4c  ca404a4c  00004ac0  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   5 .data         00000074  ca405000  ca405000  00004af8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .gnu.linkonce.this_module 0000008c  ca405074  ca405074  00004b6c  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   7 .bss          000000a0  ca405100  ca405100  00004bf8  2**2
#                   ALLOC
#   8 .reginfo      00000018  00000000  00000000  00004bf8  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   9 .mdebug.abi32 00000000  00000000  00000000  00004c10  2**0
#                   CONTENTS, READONLY



Disassembly of section .text:

ca400000 <.text>:
ca400000:	27bdffb8 	addiu	sp,sp,-72
ca400004:	afbf0044 	sw	ra,68(sp)
ca400008:	afbe0040 	sw	s8,64(sp)
ca40000c:	03a0f021 	move	s8,sp
ca400010:	afc40048 	sw	a0,72(s8)
ca400014:	8fc30048 	lw	v1,72(s8)
ca400018:	8fc60048 	lw	a2,72(s8)
ca40001c:	8fc70048 	lw	a3,72(s8)
ca400020:	8fc20048 	lw	v0,72(s8)
ca400024:	8c420020 	lw	v0,32(v0)
ca400028:	afa20010 	sw	v0,16(sp)
ca40002c:	8fc20048 	lw	v0,72(s8)
ca400030:	80420010 	lb	v0,16(v0)
ca400034:	afa20014 	sw	v0,20(sp)
ca400038:	8fc20048 	lw	v0,72(s8)
ca40003c:	80420011 	lb	v0,17(v0)
ca400040:	afa20018 	sw	v0,24(sp)
ca400044:	8fc20048 	lw	v0,72(s8)
ca400048:	80420012 	lb	v0,18(v0)
ca40004c:	afa2001c 	sw	v0,28(sp)
ca400050:	8fc20048 	lw	v0,72(s8)
ca400054:	80420013 	lb	v0,19(v0)
ca400058:	afa20020 	sw	v0,32(sp)
ca40005c:	8fc20048 	lw	v0,72(s8)
ca400060:	80420014 	lb	v0,20(v0)
ca400064:	afa20024 	sw	v0,36(sp)
ca400068:	8fc20048 	lw	v0,72(s8)
ca40006c:	80420015 	lb	v0,21(v0)
ca400070:	afa20028 	sw	v0,40(sp)
ca400074:	8fc20048 	lw	v0,72(s8)
ca400078:	80420016 	lb	v0,22(v0)
ca40007c:	afa2002c 	sw	v0,44(sp)
ca400080:	8fc20048 	lw	v0,72(s8)
ca400084:	8c420004 	lw	v0,4(v0)
ca400088:	afa20030 	sw	v0,48(sp)
ca40008c:	8fc20048 	lw	v0,72(s8)
ca400090:	8c420008 	lw	v0,8(v0)
ca400094:	afa20034 	sw	v0,52(sp)
ca400098:	8fc20048 	lw	v0,72(s8)
ca40009c:	8c42000c 	lw	v0,12(v0)
ca4000a0:	afa20038 	sw	v0,56(sp)
ca4000a4:	3c02ca40 	lui	v0,0xca40
ca4000a8:	2444454c 	addiu	a0,v0,17740
ca4000ac:	8c650000 	lw	a1,0(v1)
ca4000b0:	8cc60018 	lw	a2,24(a2)
ca4000b4:	8ce7001c 	lw	a3,28(a3)
ca4000b8:	0e901150 	jal	0xca404540 <printk>
ca4000bc:	00000000 	nop
ca4000c0:	03c0e821 	move	sp,s8
ca4000c4:	8fbf0044 	lw	ra,68(sp)
ca4000c8:	8fbe0040 	lw	s8,64(sp)
ca4000cc:	27bd0048 	addiu	sp,sp,72
ca4000d0:	03e00008 	jr	ra
ca4000d4:	00000000 	nop

ca4000d8 <alarm_open>:
ca4000d8:	27bdfff8 	addiu	sp,sp,-8
ca4000dc:	afbe0000 	sw	s8,0(sp)
ca4000e0:	03a0f021 	move	s8,sp
ca4000e4:	afc40008 	sw	a0,8(s8)
ca4000e8:	afc5000c 	sw	a1,12(s8)
ca4000ec:	00001021 	move	v0,zero
ca4000f0:	03c0e821 	move	sp,s8
ca4000f4:	8fbe0000 	lw	s8,0(sp)
ca4000f8:	27bd0008 	addiu	sp,sp,8
ca4000fc:	03e00008 	jr	ra
ca400100:	00000000 	nop

ca400104 <alarm_release>:
ca400104:	27bdfff8 	addiu	sp,sp,-8
ca400108:	afbe0000 	sw	s8,0(sp)
ca40010c:	03a0f021 	move	s8,sp
ca400110:	afc40008 	sw	a0,8(s8)
ca400114:	afc5000c 	sw	a1,12(s8)
ca400118:	00001021 	move	v0,zero
ca40011c:	03c0e821 	move	sp,s8
ca400120:	8fbe0000 	lw	s8,0(sp)
ca400124:	27bd0008 	addiu	sp,sp,8
ca400128:	03e00008 	jr	ra
ca40012c:	00000000 	nop

ca400130 <alarm_ioctl>:
ca400130:	27bdffe0 	addiu	sp,sp,-32
ca400134:	afbf001c 	sw	ra,28(sp)
ca400138:	afbe0018 	sw	s8,24(sp)
ca40013c:	03a0f021 	move	s8,sp
ca400140:	afc40020 	sw	a0,32(s8)
ca400144:	afc50024 	sw	a1,36(s8)
ca400148:	afc60028 	sw	a2,40(s8)
ca40014c:	afc7002c 	sw	a3,44(s8)
ca400150:	0e90114e 	jal	0xca404538
ca400154:	00000000 	nop
ca400158:	afc20010 	sw	v0,16(s8)
ca40015c:	8fc20028 	lw	v0,40(s8)
ca400160:	2c420008 	sltiu	v0,v0,8
ca400164:	104000af 	beqz	v0,0xca400424
ca400168:	00000000 	nop
ca40016c:	8fc20028 	lw	v0,40(s8)
ca400170:	00021880 	sll	v1,v0,0x2
ca400174:	3c02ca40 	lui	v0,0xca40
ca400178:	244246a8 	addiu	v0,v0,18088
ca40017c:	00621021 	addu	v0,v1,v0
ca400180:	8c420000 	lw	v0,0(v0)
ca400184:	00400008 	jr	v0
ca400188:	00000000 	nop
ca40018c:	8fc3002c 	lw	v1,44(s8)
ca400190:	8fc2002c 	lw	v0,44(s8)
ca400194:	24420030 	addiu	v0,v0,48
ca400198:	8fc4002c 	lw	a0,44(s8)
ca40019c:	8c65002c 	lw	a1,44(v1)
ca4001a0:	00403021 	move	a2,v0
ca4001a4:	0e900329 	jal	0xca400ca4
ca4001a8:	00000000 	nop
ca4001ac:	afc20014 	sw	v0,20(s8)
ca4001b0:	8fc20014 	lw	v0,20(s8)
ca4001b4:	10400005 	beqz	v0,0xca4001cc
ca4001b8:	00000000 	nop
ca4001bc:	3c02ca40 	lui	v0,0xca40
ca4001c0:	24444594 	addiu	a0,v0,17812
ca4001c4:	0e901150 	jal	0xca404540 <printk>
ca4001c8:	00000000 	nop
ca4001cc:	8fc4002c 	lw	a0,44(s8)
ca4001d0:	0e900000 	jal	0xca400000
ca4001d4:	00000000 	nop
ca4001d8:	8fc2002c 	lw	v0,44(s8)
ca4001dc:	8fc6002c 	lw	a2,44(s8)
ca4001e0:	3c03ca40 	lui	v1,0xca40
ca4001e4:	246445a8 	addiu	a0,v1,17832
ca4001e8:	8c45002c 	lw	a1,44(v0)
ca4001ec:	8cc60030 	lw	a2,48(a2)
ca4001f0:	0e901150 	jal	0xca404540 <printk>
ca4001f4:	00000000 	nop
ca4001f8:	1000008c 	b	0xca40042c
ca4001fc:	00000000 	nop
ca400200:	8fc2002c 	lw	v0,44(s8)
ca400204:	24420008 	addiu	v0,v0,8
ca400208:	8fc3002c 	lw	v1,44(s8)
ca40020c:	8fc6002c 	lw	a2,44(s8)
ca400210:	00402021 	move	a0,v0
ca400214:	8c650000 	lw	a1,0(v1)
ca400218:	8cc60004 	lw	a2,4(a2)
ca40021c:	0e900380 	jal	0xca400e00
ca400220:	00000000 	nop
ca400224:	afc20014 	sw	v0,20(s8)
ca400228:	8fc20014 	lw	v0,20(s8)
ca40022c:	10400005 	beqz	v0,0xca400244
ca400230:	00000000 	nop
ca400234:	3c02ca40 	lui	v0,0xca40
ca400238:	244445c4 	addiu	a0,v0,17860
ca40023c:	0e901150 	jal	0xca404540 <printk>
ca400240:	00000000 	nop
ca400244:	8fc2002c 	lw	v0,44(s8)
ca400248:	24420008 	addiu	v0,v0,8
ca40024c:	00402021 	move	a0,v0
ca400250:	0e900000 	jal	0xca400000
ca400254:	00000000 	nop
ca400258:	8fc3002c 	lw	v1,44(s8)
ca40025c:	8fc6002c 	lw	a2,44(s8)
ca400260:	3c02ca40 	lui	v0,0xca40
ca400264:	244445d8 	addiu	a0,v0,17880
ca400268:	8c650000 	lw	a1,0(v1)
ca40026c:	8cc60004 	lw	a2,4(a2)
ca400270:	0e901150 	jal	0xca404540 <printk>
ca400274:	00000000 	nop
ca400278:	1000006c 	b	0xca40042c
ca40027c:	00000000 	nop
ca400280:	8fc2002c 	lw	v0,44(s8)
ca400284:	8fc3002c 	lw	v1,44(s8)
ca400288:	8c440000 	lw	a0,0(v0)
ca40028c:	8c650004 	lw	a1,4(v1)
ca400290:	0e9003c3 	jal	0xca400f0c
ca400294:	00000000 	nop
ca400298:	afc20014 	sw	v0,20(s8)
ca40029c:	8fc20014 	lw	v0,20(s8)
ca4002a0:	10400005 	beqz	v0,0xca4002b8
ca4002a4:	00000000 	nop
ca4002a8:	3c02ca40 	lui	v0,0xca40
ca4002ac:	244445f8 	addiu	a0,v0,17912
ca4002b0:	0e901150 	jal	0xca404540 <printk>
ca4002b4:	00000000 	nop
ca4002b8:	8fc2002c 	lw	v0,44(s8)
ca4002bc:	8fc6002c 	lw	a2,44(s8)
ca4002c0:	3c03ca40 	lui	v1,0xca40
ca4002c4:	2464460c 	addiu	a0,v1,17932
ca4002c8:	8c450000 	lw	a1,0(v0)
ca4002cc:	8cc60004 	lw	a2,4(a2)
ca4002d0:	0e901150 	jal	0xca404540 <printk>
ca4002d4:	00000000 	nop
ca4002d8:	10000054 	b	0xca40042c
ca4002dc:	00000000 	nop
ca4002e0:	8fc2002c 	lw	v0,44(s8)
ca4002e4:	24420004 	addiu	v0,v0,4
ca4002e8:	8fc4002c 	lw	a0,44(s8)
ca4002ec:	00402821 	move	a1,v0
ca4002f0:	0e900421 	jal	0xca401084
ca4002f4:	00000000 	nop
ca4002f8:	afc20014 	sw	v0,20(s8)
ca4002fc:	8fc20014 	lw	v0,20(s8)
ca400300:	10400005 	beqz	v0,0xca400318
ca400304:	00000000 	nop
ca400308:	3c02ca40 	lui	v0,0xca40
ca40030c:	2444462c 	addiu	a0,v0,17964
ca400310:	0e901150 	jal	0xca404540 <printk>
ca400314:	00000000 	nop
ca400318:	8fc2002c 	lw	v0,44(s8)
ca40031c:	8fc6002c 	lw	a2,44(s8)
ca400320:	3c03ca40 	lui	v1,0xca40
ca400324:	24644640 	addiu	a0,v1,17984
ca400328:	8c450000 	lw	a1,0(v0)
ca40032c:	8cc60004 	lw	a2,4(a2)
ca400330:	0e901150 	jal	0xca404540 <printk>
ca400334:	00000000 	nop
ca400338:	1000003c 	b	0xca40042c
ca40033c:	00000000 	nop
ca400340:	8fc2002c 	lw	v0,44(s8)
ca400344:	24430008 	addiu	v1,v0,8
ca400348:	8fc2002c 	lw	v0,44(s8)
ca40034c:	24420034 	addiu	v0,v0,52
ca400350:	8fc6002c 	lw	a2,44(s8)
ca400354:	8fc7002c 	lw	a3,44(s8)
ca400358:	00602021 	move	a0,v1
ca40035c:	00402821 	move	a1,v0
ca400360:	8cc60000 	lw	a2,0(a2)
ca400364:	8ce70004 	lw	a3,4(a3)
ca400368:	0e9003f8 	jal	0xca400fe0
ca40036c:	00000000 	nop
ca400370:	afc20014 	sw	v0,20(s8)
ca400374:	8fc20014 	lw	v0,20(s8)
ca400378:	10400005 	beqz	v0,0xca400390
ca40037c:	00000000 	nop
ca400380:	3c02ca40 	lui	v0,0xca40
ca400384:	2444465c 	addiu	a0,v0,18012
ca400388:	0e901150 	jal	0xca404540 <printk>
ca40038c:	00000000 	nop
ca400390:	8fc2002c 	lw	v0,44(s8)
ca400394:	24420008 	addiu	v0,v0,8
ca400398:	00402021 	move	a0,v0
ca40039c:	0e900000 	jal	0xca400000
ca4003a0:	00000000 	nop
ca4003a4:	8fc3002c 	lw	v1,44(s8)
ca4003a8:	8fc6002c 	lw	a2,44(s8)
ca4003ac:	8fc7002c 	lw	a3,44(s8)
ca4003b0:	3c02ca40 	lui	v0,0xca40
ca4003b4:	24444670 	addiu	a0,v0,18032
ca4003b8:	8c650000 	lw	a1,0(v1)
ca4003bc:	8cc60004 	lw	a2,4(a2)
ca4003c0:	8ce70034 	lw	a3,52(a3)
ca4003c4:	0e901150 	jal	0xca404540 <printk>
ca4003c8:	00000000 	nop
ca4003cc:	10000017 	b	0xca40042c
ca4003d0:	00000000 	nop
ca4003d4:	0e90043b 	jal	0xca4010ec
ca4003d8:	00000000 	nop
ca4003dc:	3c02ca40 	lui	v0,0xca40
ca4003e0:	24444698 	addiu	a0,v0,18072
ca4003e4:	0e901150 	jal	0xca404540 <printk>
ca4003e8:	00000000 	nop
ca4003ec:	afc00014 	sw	zero,20(s8)
ca4003f0:	1000000e 	b	0xca40042c
ca4003f4:	00000000 	nop
ca4003f8:	8fc4002c 	lw	a0,44(s8)
ca4003fc:	0e900447 	jal	0xca40111c
ca400400:	00000000 	nop
ca400404:	afc20014 	sw	v0,20(s8)
ca400408:	10000008 	b	0xca40042c
ca40040c:	00000000 	nop
ca400410:	0e900456 	jal	0xca401158
ca400414:	00000000 	nop
ca400418:	afc20014 	sw	v0,20(s8)
ca40041c:	10000003 	b	0xca40042c
ca400420:	00000000 	nop
ca400424:	2402ffff 	li	v0,-1
ca400428:	afc20014 	sw	v0,20(s8)
ca40042c:	8fc40010 	lw	a0,16(s8)
ca400430:	0e901130 	jal	0xca4044c0 <os_cpu_store_sr>
ca400434:	00000000 	nop
ca400438:	8fc20014 	lw	v0,20(s8)
ca40043c:	03c0e821 	move	sp,s8
ca400440:	8fbf001c 	lw	ra,28(sp)
ca400444:	8fbe0018 	lw	s8,24(sp)
ca400448:	27bd0020 	addiu	sp,sp,32
ca40044c:	03e00008 	jr	ra
ca400450:	00000000 	nop

ca400454 <alarm_load_info_and_init>:
ca400454:	27bdffe0 	addiu	sp,sp,-32
ca400458:	afbf001c 	sw	ra,28(sp)
ca40045c:	afbe0018 	sw	s8,24(sp)
ca400460:	03a0f021 	move	s8,sp
ca400464:	0e90096f 	jal	0xca4025bc
ca400468:	00000000 	nop
ca40046c:	0e90114e 	jal	0xca404538
ca400470:	00000000 	nop
ca400474:	afc20010 	sw	v0,16(s8)
ca400478:	0e90019a 	jal	0xca400668
ca40047c:	00000000 	nop
ca400480:	0e900b28 	jal	0xca402ca0
ca400484:	00000000 	nop
ca400488:	0e9001a9 	jal	0xca4006a4
ca40048c:	00000000 	nop
ca400490:	00401821 	move	v1,v0
ca400494:	24020001 	li	v0,1
ca400498:	14620005 	bne	v1,v0,0xca4004b0
ca40049c:	00000000 	nop
ca4004a0:	0e900a10 	jal	0xca402840
ca4004a4:	00000000 	nop
ca4004a8:	10000003 	b	0xca4004b8
ca4004ac:	00000000 	nop
ca4004b0:	0e900a7b 	jal	0xca4029ec
ca4004b4:	00000000 	nop
ca4004b8:	8fc40010 	lw	a0,16(s8)
ca4004bc:	0e901130 	jal	0xca4044c0 <os_cpu_store_sr>
ca4004c0:	00000000 	nop
ca4004c4:	03c0e821 	move	sp,s8
ca4004c8:	8fbf001c 	lw	ra,28(sp)
ca4004cc:	8fbe0018 	lw	s8,24(sp)
ca4004d0:	27bd0020 	addiu	sp,sp,32
ca4004d4:	03e00008 	jr	ra
ca4004d8:	00000000 	nop

ca4004dc <alarm_store_info_and_release>:
ca4004dc:	27bdffe0 	addiu	sp,sp,-32
ca4004e0:	afbf001c 	sw	ra,28(sp)
ca4004e4:	afbe0018 	sw	s8,24(sp)
ca4004e8:	03a0f021 	move	s8,sp
ca4004ec:	0e90091d 	jal	0xca402474
ca4004f0:	00000000 	nop
ca4004f4:	0e90114e 	jal	0xca404538
ca4004f8:	00000000 	nop
ca4004fc:	afc20010 	sw	v0,16(s8)
ca400500:	0e900abc 	jal	0xca402af0
ca400504:	00000000 	nop
ca400508:	0e900456 	jal	0xca401158
ca40050c:	00000000 	nop
ca400510:	0e900b49 	jal	0xca402d24
ca400514:	00000000 	nop
ca400518:	8fc40010 	lw	a0,16(s8)
ca40051c:	0e901130 	jal	0xca4044c0 <os_cpu_store_sr>
ca400520:	00000000 	nop
ca400524:	03c0e821 	move	sp,s8
ca400528:	8fbf001c 	lw	ra,28(sp)
ca40052c:	8fbe0018 	lw	s8,24(sp)
ca400530:	27bd0020 	addiu	sp,sp,32
ca400534:	03e00008 	jr	ra
ca400538:	00000000 	nop

ca40053c <alarm_suspend>:
ca40053c:	27bdffe0 	addiu	sp,sp,-32
ca400540:	afbf001c 	sw	ra,28(sp)
ca400544:	afbe0018 	sw	s8,24(sp)
ca400548:	03a0f021 	move	s8,sp
ca40054c:	afc40020 	sw	a0,32(s8)
ca400550:	afc50024 	sw	a1,36(s8)
ca400554:	afc60028 	sw	a2,40(s8)
ca400558:	0e90091d 	jal	0xca402474
ca40055c:	00000000 	nop
ca400560:	afc20010 	sw	v0,16(s8)
ca400564:	8fc20010 	lw	v0,16(s8)
ca400568:	03c0e821 	move	sp,s8
ca40056c:	8fbf001c 	lw	ra,28(sp)
ca400570:	8fbe0018 	lw	s8,24(sp)
ca400574:	27bd0020 	addiu	sp,sp,32
ca400578:	03e00008 	jr	ra
ca40057c:	00000000 	nop

ca400580 <alarm_resume>:
ca400580:	27bdfff8 	addiu	sp,sp,-8
ca400584:	afbe0000 	sw	s8,0(sp)
ca400588:	03a0f021 	move	s8,sp
ca40058c:	afc40008 	sw	a0,8(s8)
ca400590:	afc5000c 	sw	a1,12(s8)
ca400594:	00001021 	move	v0,zero
ca400598:	03c0e821 	move	sp,s8
ca40059c:	8fbe0000 	lw	s8,0(sp)
ca4005a0:	27bd0008 	addiu	sp,sp,8
ca4005a4:	03e00008 	jr	ra
ca4005a8:	00000000 	nop

ca4005ac <alarm_shutdown>:
ca4005ac:	27bdffe8 	addiu	sp,sp,-24
ca4005b0:	afbf0014 	sw	ra,20(sp)
ca4005b4:	afbe0010 	sw	s8,16(sp)
ca4005b8:	03a0f021 	move	s8,sp
ca4005bc:	afc40018 	sw	a0,24(s8)
ca4005c0:	0e90091d 	jal	0xca402474
ca4005c4:	00000000 	nop
ca4005c8:	03c0e821 	move	sp,s8
ca4005cc:	8fbf0014 	lw	ra,20(sp)
ca4005d0:	8fbe0010 	lw	s8,16(sp)
ca4005d4:	27bd0018 	addiu	sp,sp,24
ca4005d8:	03e00008 	jr	ra
ca4005dc:	00000000 	nop
ca4005e0:	27bdffe0 	addiu	sp,sp,-32
ca4005e4:	afbf001c 	sw	ra,28(sp)
ca4005e8:	afbe0018 	sw	s8,24(sp)
ca4005ec:	03a0f021 	move	s8,sp
ca4005f0:	3c02b001 	lui	v0,0xb001
ca4005f4:	34448010 	ori	a0,v0,0x8010
ca4005f8:	0e90018f 	jal	0xca40063c
ca4005fc:	00000000 	nop
ca400600:	30420004 	andi	v0,v0,0x4
ca400604:	10400005 	beqz	v0,0xca40061c
ca400608:	00000000 	nop
ca40060c:	24020001 	li	v0,1
ca400610:	afc20010 	sw	v0,16(s8)
ca400614:	10000002 	b	0xca400620
ca400618:	00000000 	nop
ca40061c:	afc00010 	sw	zero,16(s8)
ca400620:	8fc20010 	lw	v0,16(s8)
ca400624:	03c0e821 	move	sp,s8
ca400628:	8fbf001c 	lw	ra,28(sp)
ca40062c:	8fbe0018 	lw	s8,24(sp)
ca400630:	27bd0020 	addiu	sp,sp,32
ca400634:	03e00008 	jr	ra
ca400638:	00000000 	nop
ca40063c:	27bdfff8 	addiu	sp,sp,-8
ca400640:	afbe0000 	sw	s8,0(sp)
ca400644:	03a0f021 	move	s8,sp
ca400648:	afc40008 	sw	a0,8(s8)
ca40064c:	8fc20008 	lw	v0,8(s8)
ca400650:	8c420000 	lw	v0,0(v0)
ca400654:	03c0e821 	move	sp,s8
ca400658:	8fbe0000 	lw	s8,0(sp)
ca40065c:	27bd0008 	addiu	sp,sp,8
ca400660:	03e00008 	jr	ra
ca400664:	00000000 	nop
ca400668:	27bdffe8 	addiu	sp,sp,-24
ca40066c:	afbf0014 	sw	ra,20(sp)
ca400670:	afbe0010 	sw	s8,16(sp)
ca400674:	03a0f021 	move	s8,sp
ca400678:	0e900178 	jal	0xca4005e0
ca40067c:	00000000 	nop
ca400680:	3c03ca40 	lui	v1,0xca40
ca400684:	ac625100 	sw	v0,20736(v1)
ca400688:	00001021 	move	v0,zero
ca40068c:	03c0e821 	move	sp,s8
ca400690:	8fbf0014 	lw	ra,20(sp)
ca400694:	8fbe0010 	lw	s8,16(sp)
ca400698:	27bd0018 	addiu	sp,sp,24
ca40069c:	03e00008 	jr	ra
ca4006a0:	00000000 	nop
ca4006a4:	27bdfff8 	addiu	sp,sp,-8
ca4006a8:	afbe0000 	sw	s8,0(sp)
ca4006ac:	03a0f021 	move	s8,sp
ca4006b0:	3c02ca40 	lui	v0,0xca40
ca4006b4:	8c425100 	lw	v0,20736(v0)
ca4006b8:	03c0e821 	move	sp,s8
ca4006bc:	8fbe0000 	lw	s8,0(sp)
ca4006c0:	27bd0008 	addiu	sp,sp,8
ca4006c4:	03e00008 	jr	ra
ca4006c8:	00000000 	nop
ca4006cc:	27bdfff8 	addiu	sp,sp,-8
ca4006d0:	afbe0000 	sw	s8,0(sp)
ca4006d4:	03a0f021 	move	s8,sp
ca4006d8:	3c02ca40 	lui	v0,0xca40
ca4006dc:	ac405100 	sw	zero,20736(v0)
ca4006e0:	03c0e821 	move	sp,s8
ca4006e4:	8fbe0000 	lw	s8,0(sp)
ca4006e8:	27bd0008 	addiu	sp,sp,8
ca4006ec:	03e00008 	jr	ra
ca4006f0:	00000000 	nop
ca4006f4:	27bdffd8 	addiu	sp,sp,-40
ca4006f8:	afbf0024 	sw	ra,36(sp)
ca4006fc:	afbe0020 	sw	s8,32(sp)
ca400700:	03a0f021 	move	s8,sp
ca400704:	0e90114e 	jal	0xca404538
ca400708:	00000000 	nop
ca40070c:	afc20010 	sw	v0,16(s8)
ca400710:	3c02b001 	lui	v0,0xb001
ca400714:	34448018 	ori	a0,v0,0x8018
ca400718:	0e90018f 	jal	0xca40063c
ca40071c:	00000000 	nop
ca400720:	afc20014 	sw	v0,20(s8)
ca400724:	3c02b001 	lui	v0,0xb001
ca400728:	34448014 	ori	a0,v0,0x8014
ca40072c:	0e90018f 	jal	0xca40063c
ca400730:	00000000 	nop
ca400734:	afc20018 	sw	v0,24(s8)
ca400738:	3c02b001 	lui	v0,0xb001
ca40073c:	34448000 	ori	a0,v0,0x8000
ca400740:	0e90018f 	jal	0xca40063c
ca400744:	00000000 	nop
ca400748:	00401821 	move	v1,v0
ca40074c:	2402f7ef 	li	v0,-2065
ca400750:	00621024 	and	v0,v1,v0
ca400754:	00402021 	move	a0,v0
ca400758:	3c02b001 	lui	v0,0xb001
ca40075c:	34458000 	ori	a1,v0,0x8000
ca400760:	0e9001fa 	jal	0xca4007e8
ca400764:	00000000 	nop
ca400768:	3c02b001 	lui	v0,0xb001
ca40076c:	34448000 	ori	a0,v0,0x8000
ca400770:	0e90018f 	jal	0xca40063c
ca400774:	00000000 	nop
ca400778:	00401821 	move	v1,v0
ca40077c:	2402ffef 	li	v0,-17
ca400780:	00621024 	and	v0,v1,v0
ca400784:	34420800 	ori	v0,v0,0x800
ca400788:	00402021 	move	a0,v0
ca40078c:	3c02b001 	lui	v0,0xb001
ca400790:	34458000 	ori	a1,v0,0x8000
ca400794:	0e9001fa 	jal	0xca4007e8
ca400798:	00000000 	nop
ca40079c:	8fc40014 	lw	a0,20(s8)
ca4007a0:	3c02b001 	lui	v0,0xb001
ca4007a4:	34458018 	ori	a1,v0,0x8018
ca4007a8:	0e9001fa 	jal	0xca4007e8
ca4007ac:	00000000 	nop
ca4007b0:	8fc40018 	lw	a0,24(s8)
ca4007b4:	3c02b001 	lui	v0,0xb001
ca4007b8:	34458014 	ori	a1,v0,0x8014
ca4007bc:	0e9001fa 	jal	0xca4007e8
ca4007c0:	00000000 	nop
ca4007c4:	8fc40010 	lw	a0,16(s8)
ca4007c8:	0e901130 	jal	0xca4044c0 <os_cpu_store_sr>
ca4007cc:	00000000 	nop
ca4007d0:	03c0e821 	move	sp,s8
ca4007d4:	8fbf0024 	lw	ra,36(sp)
ca4007d8:	8fbe0020 	lw	s8,32(sp)
ca4007dc:	27bd0028 	addiu	sp,sp,40
ca4007e0:	03e00008 	jr	ra
ca4007e4:	00000000 	nop
ca4007e8:	27bdfff8 	addiu	sp,sp,-8
ca4007ec:	afbe0000 	sw	s8,0(sp)
ca4007f0:	03a0f021 	move	s8,sp
ca4007f4:	afc40008 	sw	a0,8(s8)
ca4007f8:	afc5000c 	sw	a1,12(s8)
ca4007fc:	8fc3000c 	lw	v1,12(s8)
ca400800:	8fc20008 	lw	v0,8(s8)
ca400804:	ac620000 	sw	v0,0(v1)
ca400808:	03c0e821 	move	sp,s8
ca40080c:	8fbe0000 	lw	s8,0(sp)
ca400810:	27bd0008 	addiu	sp,sp,8
ca400814:	03e00008 	jr	ra
ca400818:	00000000 	nop
ca40081c:	27bdffe8 	addiu	sp,sp,-24
ca400820:	afbf0014 	sw	ra,20(sp)
ca400824:	afbe0010 	sw	s8,16(sp)
ca400828:	03a0f021 	move	s8,sp
ca40082c:	3c02b001 	lui	v0,0xb001
ca400830:	34448000 	ori	a0,v0,0x8000
ca400834:	0e90018f 	jal	0xca40063c
ca400838:	00000000 	nop
ca40083c:	34420810 	ori	v0,v0,0x810
ca400840:	00402021 	move	a0,v0
ca400844:	3c02b001 	lui	v0,0xb001
ca400848:	34458000 	ori	a1,v0,0x8000
ca40084c:	0e9001fa 	jal	0xca4007e8
ca400850:	00000000 	nop
ca400854:	03c0e821 	move	sp,s8
ca400858:	8fbf0014 	lw	ra,20(sp)
ca40085c:	8fbe0010 	lw	s8,16(sp)
ca400860:	27bd0018 	addiu	sp,sp,24
ca400864:	03e00008 	jr	ra
ca400868:	00000000 	nop
ca40086c:	27bdffb8 	addiu	sp,sp,-72
ca400870:	afbf0044 	sw	ra,68(sp)
ca400874:	afbe0040 	sw	s8,64(sp)
ca400878:	03a0f021 	move	s8,sp
ca40087c:	afc40048 	sw	a0,72(s8)
ca400880:	afc5004c 	sw	a1,76(s8)
ca400884:	3c02b001 	lui	v0,0xb001
ca400888:	34448004 	ori	a0,v0,0x8004
ca40088c:	0e90018f 	jal	0xca40063c
ca400890:	00000000 	nop
ca400894:	afc2003c 	sw	v0,60(s8)
ca400898:	3c02b001 	lui	v0,0xb001
ca40089c:	34448008 	ori	a0,v0,0x8008
ca4008a0:	0e90018f 	jal	0xca40063c
ca4008a4:	00000000 	nop
ca4008a8:	afc20038 	sw	v0,56(s8)
ca4008ac:	3c02ca40 	lui	v0,0xca40
ca4008b0:	27c30020 	addiu	v1,s8,32
ca4008b4:	8c425190 	lw	v0,20880(v0)
ca4008b8:	27c40010 	addiu	a0,s8,16
ca4008bc:	00602821 	move	a1,v1
ca4008c0:	0040f809 	jalr	v0
ca4008c4:	00000000 	nop
ca4008c8:	8fc50048 	lw	a1,72(s8)
ca4008cc:	8fc30020 	lw	v1,32(s8)
ca4008d0:	3c0251eb 	lui	v0,0x51eb
ca4008d4:	3442851f 	ori	v0,v0,0x851f
ca4008d8:	00620019 	multu	v1,v0
ca4008dc:	00001010 	mfhi	v0
ca4008e0:	00021942 	srl	v1,v0,0x5
ca4008e4:	24020064 	li	v0,100
ca4008e8:	70622002 	mul	a0,v1,v0
ca4008ec:	8fc30038 	lw	v1,56(s8)
ca4008f0:	3c02007f 	lui	v0,0x7f
ca4008f4:	00621024 	and	v0,v1,v0
ca4008f8:	00021402 	srl	v0,v0,0x10
ca4008fc:	00821021 	addu	v0,a0,v0
ca400900:	aca20000 	sw	v0,0(a1)
ca400904:	8fc30048 	lw	v1,72(s8)
ca400908:	8fc20038 	lw	v0,56(s8)
ca40090c:	30420f00 	andi	v0,v0,0xf00
ca400910:	00021202 	srl	v0,v0,0x8
ca400914:	ac620004 	sw	v0,4(v1)
ca400918:	8fc30048 	lw	v1,72(s8)
ca40091c:	8fc20038 	lw	v0,56(s8)
ca400920:	3042001f 	andi	v0,v0,0x1f
ca400924:	ac620008 	sw	v0,8(v1)
ca400928:	8fc4004c 	lw	a0,76(s8)
ca40092c:	8fc3003c 	lw	v1,60(s8)
ca400930:	3c02001f 	lui	v0,0x1f
ca400934:	00621024 	and	v0,v1,v0
ca400938:	00021402 	srl	v0,v0,0x10
ca40093c:	ac820000 	sw	v0,0(a0)
ca400940:	8fc3004c 	lw	v1,76(s8)
ca400944:	8fc2003c 	lw	v0,60(s8)
ca400948:	30423f00 	andi	v0,v0,0x3f00
ca40094c:	00021202 	srl	v0,v0,0x8
ca400950:	ac620004 	sw	v0,4(v1)
ca400954:	8fc3004c 	lw	v1,76(s8)
ca400958:	8fc2003c 	lw	v0,60(s8)
ca40095c:	3042003f 	andi	v0,v0,0x3f
ca400960:	ac620008 	sw	v0,8(v1)
ca400964:	03c0e821 	move	sp,s8
ca400968:	8fbf0044 	lw	ra,68(sp)
ca40096c:	8fbe0040 	lw	s8,64(sp)
ca400970:	27bd0048 	addiu	sp,sp,72
ca400974:	03e00008 	jr	ra
ca400978:	00000000 	nop
ca40097c:	27bdffe0 	addiu	sp,sp,-32
ca400980:	afbf001c 	sw	ra,28(sp)
ca400984:	afbe0018 	sw	s8,24(sp)
ca400988:	03a0f021 	move	s8,sp
ca40098c:	afc40020 	sw	a0,32(s8)
ca400990:	3c02b001 	lui	v0,0xb001
ca400994:	34448010 	ori	a0,v0,0x8010
ca400998:	0e90018f 	jal	0xca40063c
ca40099c:	00000000 	nop
ca4009a0:	30420004 	andi	v0,v0,0x4
ca4009a4:	14400005 	bnez	v0,0xca4009bc
ca4009a8:	00000000 	nop
ca4009ac:	2402fffe 	li	v0,-2
ca4009b0:	afc20010 	sw	v0,16(s8)
ca4009b4:	1000000a 	b	0xca4009e0
ca4009b8:	00000000 	nop
ca4009bc:	8fc20020 	lw	v0,32(s8)
ca4009c0:	24430018 	addiu	v1,v0,24
ca4009c4:	8fc20020 	lw	v0,32(s8)
ca4009c8:	24420004 	addiu	v0,v0,4
ca4009cc:	00602021 	move	a0,v1
ca4009d0:	00402821 	move	a1,v0
ca4009d4:	0e90021b 	jal	0xca40086c
ca4009d8:	00000000 	nop
ca4009dc:	afc00010 	sw	zero,16(s8)
ca4009e0:	8fc20010 	lw	v0,16(s8)
ca4009e4:	03c0e821 	move	sp,s8
ca4009e8:	8fbf001c 	lw	ra,28(sp)
ca4009ec:	8fbe0018 	lw	s8,24(sp)
ca4009f0:	27bd0020 	addiu	sp,sp,32
ca4009f4:	03e00008 	jr	ra
ca4009f8:	00000000 	nop
ca4009fc:	27bdffb8 	addiu	sp,sp,-72
ca400a00:	afbf0044 	sw	ra,68(sp)
ca400a04:	afbe0040 	sw	s8,64(sp)
ca400a08:	03a0f021 	move	s8,sp
ca400a0c:	afc40048 	sw	a0,72(s8)
ca400a10:	8fc20048 	lw	v0,72(s8)
ca400a14:	8c430018 	lw	v1,24(v0)
ca400a18:	8c44001c 	lw	a0,28(v0)
ca400a1c:	8c450020 	lw	a1,32(v0)
ca400a20:	8c460024 	lw	a2,36(v0)
ca400a24:	8c420028 	lw	v0,40(v0)
ca400a28:	afc30010 	sw	v1,16(s8)
ca400a2c:	afc40014 	sw	a0,20(s8)
ca400a30:	afc50018 	sw	a1,24(s8)
ca400a34:	afc6001c 	sw	a2,28(s8)
ca400a38:	afc20020 	sw	v0,32(s8)
ca400a3c:	8fc20048 	lw	v0,72(s8)
ca400a40:	8c430004 	lw	v1,4(v0)
ca400a44:	8c440008 	lw	a0,8(v0)
ca400a48:	8c42000c 	lw	v0,12(v0)
ca400a4c:	afc30028 	sw	v1,40(s8)
ca400a50:	afc4002c 	sw	a0,44(s8)
ca400a54:	afc20030 	sw	v0,48(s8)
ca400a58:	8fc40010 	lw	a0,16(s8)
ca400a5c:	3c0251eb 	lui	v0,0x51eb
ca400a60:	3442851f 	ori	v0,v0,0x851f
ca400a64:	00820018 	mult	a0,v0
ca400a68:	00001010 	mfhi	v0
ca400a6c:	00021943 	sra	v1,v0,0x5
ca400a70:	000417c3 	sra	v0,a0,0x1f
ca400a74:	00621023 	subu	v0,v1,v0
ca400a78:	00022e00 	sll	a1,v0,0x18
ca400a7c:	8fc40010 	lw	a0,16(s8)
ca400a80:	3c0251eb 	lui	v0,0x51eb
ca400a84:	3442851f 	ori	v0,v0,0x851f
ca400a88:	00820018 	mult	a0,v0
ca400a8c:	00001010 	mfhi	v0
ca400a90:	00021943 	sra	v1,v0,0x5
ca400a94:	000417c3 	sra	v0,a0,0x1f
ca400a98:	00621823 	subu	v1,v1,v0
ca400a9c:	24020064 	li	v0,100
ca400aa0:	70621002 	mul	v0,v1,v0
ca400aa4:	00821023 	subu	v0,a0,v0
ca400aa8:	00021400 	sll	v0,v0,0x10
ca400aac:	00a21825 	or	v1,a1,v0
ca400ab0:	8fc20014 	lw	v0,20(s8)
ca400ab4:	00021200 	sll	v0,v0,0x8
ca400ab8:	00621825 	or	v1,v1,v0
ca400abc:	8fc20018 	lw	v0,24(s8)
ca400ac0:	00621025 	or	v0,v1,v0
ca400ac4:	afc20038 	sw	v0,56(s8)
ca400ac8:	8fc20028 	lw	v0,40(s8)
ca400acc:	00021c00 	sll	v1,v0,0x10
ca400ad0:	8fc2002c 	lw	v0,44(s8)
ca400ad4:	00021200 	sll	v0,v0,0x8
ca400ad8:	00621825 	or	v1,v1,v0
ca400adc:	8fc20030 	lw	v0,48(s8)
ca400ae0:	00621025 	or	v0,v1,v0
ca400ae4:	afc2003c 	sw	v0,60(s8)
ca400ae8:	0e9001bd 	jal	0xca4006f4
ca400aec:	00000000 	nop
ca400af0:	8fc4003c 	lw	a0,60(s8)
ca400af4:	3c02b001 	lui	v0,0xb001
ca400af8:	34458004 	ori	a1,v0,0x8004
ca400afc:	0e9001fa 	jal	0xca4007e8
ca400b00:	00000000 	nop
ca400b04:	8fc40038 	lw	a0,56(s8)
ca400b08:	3c02b001 	lui	v0,0xb001
ca400b0c:	34458008 	ori	a1,v0,0x8008
ca400b10:	0e9001fa 	jal	0xca4007e8
ca400b14:	00000000 	nop
ca400b18:	0e900207 	jal	0xca40081c
ca400b1c:	00000000 	nop
ca400b20:	3c02b001 	lui	v0,0xb001
ca400b24:	34448010 	ori	a0,v0,0x8010
ca400b28:	0e90018f 	jal	0xca40063c
ca400b2c:	00000000 	nop
ca400b30:	00401821 	move	v1,v0
ca400b34:	2402fffe 	li	v0,-2
ca400b38:	00621024 	and	v0,v1,v0
ca400b3c:	34420004 	ori	v0,v0,0x4
ca400b40:	00402021 	move	a0,v0
ca400b44:	3c02b001 	lui	v0,0xb001
ca400b48:	34458010 	ori	a1,v0,0x8010
ca400b4c:	0e9001fa 	jal	0xca4007e8
ca400b50:	00000000 	nop
ca400b54:	00001021 	move	v0,zero
ca400b58:	03c0e821 	move	sp,s8
ca400b5c:	8fbf0044 	lw	ra,68(sp)
ca400b60:	8fbe0040 	lw	s8,64(sp)
ca400b64:	27bd0048 	addiu	sp,sp,72
ca400b68:	03e00008 	jr	ra
ca400b6c:	00000000 	nop
ca400b70:	27bdff78 	addiu	sp,sp,-136
ca400b74:	afbf0084 	sw	ra,132(sp)
ca400b78:	afbe0080 	sw	s8,128(sp)
ca400b7c:	03a0f021 	move	s8,sp
ca400b80:	afc40088 	sw	a0,136(s8)
ca400b84:	27c20048 	addiu	v0,s8,72
ca400b88:	00402021 	move	a0,v0
ca400b8c:	0e900891 	jal	0xca402244
ca400b90:	00000000 	nop
ca400b94:	27c20018 	addiu	v0,s8,24
ca400b98:	00402021 	move	a0,v0
ca400b9c:	0e90025f 	jal	0xca40097c
ca400ba0:	00000000 	nop
ca400ba4:	afc20010 	sw	v0,16(s8)
ca400ba8:	8fc20010 	lw	v0,16(s8)
ca400bac:	10400012 	beqz	v0,0xca400bf8
ca400bb0:	00000000 	nop
ca400bb4:	27c20048 	addiu	v0,s8,72
ca400bb8:	8fc40088 	lw	a0,136(s8)
ca400bbc:	00402821 	move	a1,v0
ca400bc0:	0e9008b4 	jal	0xca4022d0
ca400bc4:	00000000 	nop
ca400bc8:	18400007 	blez	v0,0xca400be8
ca400bcc:	00000000 	nop
ca400bd0:	8fc40088 	lw	a0,136(s8)
ca400bd4:	0e90027f 	jal	0xca4009fc
ca400bd8:	00000000 	nop
ca400bdc:	afc00078 	sw	zero,120(s8)
ca400be0:	10000029 	b	0xca400c88
ca400be4:	00000000 	nop
ca400be8:	2402ffc2 	li	v0,-62
ca400bec:	afc20078 	sw	v0,120(s8)
ca400bf0:	10000025 	b	0xca400c88
ca400bf4:	00000000 	nop
ca400bf8:	27c20048 	addiu	v0,s8,72
ca400bfc:	27c30018 	addiu	v1,s8,24
ca400c00:	00402021 	move	a0,v0
ca400c04:	00602821 	move	a1,v1
ca400c08:	0e9008b4 	jal	0xca4022d0
ca400c0c:	00000000 	nop
ca400c10:	1c40001c 	bgtz	v0,0xca400c84
ca400c14:	00000000 	nop
ca400c18:	27c20048 	addiu	v0,s8,72
ca400c1c:	8fc40088 	lw	a0,136(s8)
ca400c20:	00402821 	move	a1,v0
ca400c24:	0e9008b4 	jal	0xca4022d0
ca400c28:	00000000 	nop
ca400c2c:	1c400005 	bgtz	v0,0xca400c44
ca400c30:	00000000 	nop
ca400c34:	2402ffc2 	li	v0,-62
ca400c38:	afc20078 	sw	v0,120(s8)
ca400c3c:	10000012 	b	0xca400c88
ca400c40:	00000000 	nop
ca400c44:	27c20018 	addiu	v0,s8,24
ca400c48:	8fc40088 	lw	a0,136(s8)
ca400c4c:	00402821 	move	a1,v0
ca400c50:	0e9008b4 	jal	0xca4022d0
ca400c54:	00000000 	nop
ca400c58:	04410007 	bgez	v0,0xca400c78
ca400c5c:	00000000 	nop
ca400c60:	8fc40088 	lw	a0,136(s8)
ca400c64:	0e90027f 	jal	0xca4009fc
ca400c68:	00000000 	nop
ca400c6c:	afc00078 	sw	zero,120(s8)
ca400c70:	10000005 	b	0xca400c88
ca400c74:	00000000 	nop
ca400c78:	afc00078 	sw	zero,120(s8)
ca400c7c:	10000002 	b	0xca400c88
ca400c80:	00000000 	nop
ca400c84:	afc00078 	sw	zero,120(s8)
ca400c88:	8fc20078 	lw	v0,120(s8)
ca400c8c:	03c0e821 	move	sp,s8
ca400c90:	8fbf0084 	lw	ra,132(sp)
ca400c94:	8fbe0080 	lw	s8,128(sp)
ca400c98:	27bd0088 	addiu	sp,sp,136
ca400c9c:	03e00008 	jr	ra
ca400ca0:	00000000 	nop
ca400ca4:	27bdffd8 	addiu	sp,sp,-40
ca400ca8:	afbf0024 	sw	ra,36(sp)
ca400cac:	afbe0020 	sw	s8,32(sp)
ca400cb0:	03a0f021 	move	s8,sp
ca400cb4:	afc40028 	sw	a0,40(s8)
ca400cb8:	afc5002c 	sw	a1,44(s8)
ca400cbc:	afc60030 	sw	a2,48(s8)
ca400cc0:	24040040 	li	a0,64
ca400cc4:	0e90112a 	jal	0xca4044a8 <malloc>
ca400cc8:	00000000 	nop
ca400ccc:	afc20010 	sw	v0,16(s8)
ca400cd0:	8fc20010 	lw	v0,16(s8)
ca400cd4:	14400005 	bnez	v0,0xca400cec
ca400cd8:	00000000 	nop
ca400cdc:	2402fff4 	li	v0,-12
ca400ce0:	afc20018 	sw	v0,24(s8)
ca400ce4:	1000003f 	b	0xca400de4
ca400ce8:	00000000 	nop
ca400cec:	8fc20010 	lw	v0,16(s8)
ca400cf0:	8fc30028 	lw	v1,40(s8)
ca400cf4:	2442000c 	addiu	v0,v0,12
ca400cf8:	2406002c 	li	a2,44
ca400cfc:	00402021 	move	a0,v0
ca400d00:	00602821 	move	a1,v1
ca400d04:	0e901139 	jal	0xca4044e4 <memcpy>
ca400d08:	00000000 	nop
ca400d0c:	8fc20010 	lw	v0,16(s8)
ca400d10:	ac400008 	sw	zero,8(v0)
ca400d14:	8fc40010 	lw	a0,16(s8)
ca400d18:	8fc5002c 	lw	a1,44(s8)
ca400d1c:	8fc60030 	lw	a2,48(s8)
ca400d20:	0e900c30 	jal	0xca4030c0
ca400d24:	00000000 	nop
ca400d28:	afc20014 	sw	v0,20(s8)
ca400d2c:	8fc20014 	lw	v0,20(s8)
ca400d30:	10400008 	beqz	v0,0xca400d54
ca400d34:	00000000 	nop
ca400d38:	8fc40010 	lw	a0,16(s8)
ca400d3c:	0e90112d 	jal	0xca4044b4 <free>
ca400d40:	00000000 	nop
ca400d44:	8fc20014 	lw	v0,20(s8)
ca400d48:	afc20018 	sw	v0,24(s8)
ca400d4c:	10000025 	b	0xca400de4
ca400d50:	00000000 	nop
ca400d54:	0e900843 	jal	0xca40210c
ca400d58:	00000000 	nop
ca400d5c:	8fc20010 	lw	v0,16(s8)
ca400d60:	8c43000c 	lw	v1,12(v0)
ca400d64:	24020001 	li	v0,1
ca400d68:	14620006 	bne	v1,v0,0xca400d84
ca400d6c:	00000000 	nop
ca400d70:	8fc20010 	lw	v0,16(s8)
ca400d74:	2442000c 	addiu	v0,v0,12
ca400d78:	00402021 	move	a0,v0
ca400d7c:	0e9007de 	jal	0xca401f78
ca400d80:	00000000 	nop
ca400d84:	8fc40010 	lw	a0,16(s8)
ca400d88:	0e900e9f 	jal	0xca403a7c
ca400d8c:	00000000 	nop
ca400d90:	afc20014 	sw	v0,20(s8)
ca400d94:	8fc20014 	lw	v0,20(s8)
ca400d98:	1040000c 	beqz	v0,0xca400dcc
ca400d9c:	00000000 	nop
ca400da0:	8fc40010 	lw	a0,16(s8)
ca400da4:	8fc5002c 	lw	a1,44(s8)
ca400da8:	0e900cdd 	jal	0xca403374
ca400dac:	00000000 	nop
ca400db0:	8fc40010 	lw	a0,16(s8)
ca400db4:	0e90112d 	jal	0xca4044b4 <free>
ca400db8:	00000000 	nop
ca400dbc:	8fc20014 	lw	v0,20(s8)
ca400dc0:	afc20018 	sw	v0,24(s8)
ca400dc4:	10000007 	b	0xca400de4
ca400dc8:	00000000 	nop
ca400dcc:	8fc20010 	lw	v0,16(s8)
ca400dd0:	2442000c 	addiu	v0,v0,12
ca400dd4:	00402021 	move	a0,v0
ca400dd8:	0e9002dc 	jal	0xca400b70
ca400ddc:	00000000 	nop
ca400de0:	afc00018 	sw	zero,24(s8)
ca400de4:	8fc20018 	lw	v0,24(s8)
ca400de8:	03c0e821 	move	sp,s8
ca400dec:	8fbf0024 	lw	ra,36(sp)
ca400df0:	8fbe0020 	lw	s8,32(sp)
ca400df4:	27bd0028 	addiu	sp,sp,40
ca400df8:	03e00008 	jr	ra
ca400dfc:	00000000 	nop
ca400e00:	27bdffd8 	addiu	sp,sp,-40
ca400e04:	afbf0024 	sw	ra,36(sp)
ca400e08:	afbe0020 	sw	s8,32(sp)
ca400e0c:	03a0f021 	move	s8,sp
ca400e10:	afc40028 	sw	a0,40(s8)
ca400e14:	afc5002c 	sw	a1,44(s8)
ca400e18:	afc60030 	sw	a2,48(s8)
ca400e1c:	27c40010 	addiu	a0,s8,16
ca400e20:	8fc5002c 	lw	a1,44(s8)
ca400e24:	8fc60030 	lw	a2,48(s8)
ca400e28:	0e900d25 	jal	0xca403494
ca400e2c:	00000000 	nop
ca400e30:	afc20014 	sw	v0,20(s8)
ca400e34:	8fc20014 	lw	v0,20(s8)
ca400e38:	10400005 	beqz	v0,0xca400e50
ca400e3c:	00000000 	nop
ca400e40:	8fc20014 	lw	v0,20(s8)
ca400e44:	afc20018 	sw	v0,24(s8)
ca400e48:	10000029 	b	0xca400ef0
ca400e4c:	00000000 	nop
ca400e50:	8fc40010 	lw	a0,16(s8)
ca400e54:	0e900f2a 	jal	0xca403ca8
ca400e58:	00000000 	nop
ca400e5c:	afc20014 	sw	v0,20(s8)
ca400e60:	8fc20014 	lw	v0,20(s8)
ca400e64:	10400005 	beqz	v0,0xca400e7c
ca400e68:	00000000 	nop
ca400e6c:	8fc20014 	lw	v0,20(s8)
ca400e70:	afc20018 	sw	v0,24(s8)
ca400e74:	1000001e 	b	0xca400ef0
ca400e78:	00000000 	nop
ca400e7c:	8fc20010 	lw	v0,16(s8)
ca400e80:	8fc30028 	lw	v1,40(s8)
ca400e84:	2442000c 	addiu	v0,v0,12
ca400e88:	2406002c 	li	a2,44
ca400e8c:	00402021 	move	a0,v0
ca400e90:	00602821 	move	a1,v1
ca400e94:	0e901139 	jal	0xca4044e4 <memcpy>
ca400e98:	00000000 	nop
ca400e9c:	0e900843 	jal	0xca40210c
ca400ea0:	00000000 	nop
ca400ea4:	8fc20010 	lw	v0,16(s8)
ca400ea8:	8c43000c 	lw	v1,12(v0)
ca400eac:	24020001 	li	v0,1
ca400eb0:	14620006 	bne	v1,v0,0xca400ecc
ca400eb4:	00000000 	nop
ca400eb8:	8fc20010 	lw	v0,16(s8)
ca400ebc:	2442000c 	addiu	v0,v0,12
ca400ec0:	00402021 	move	a0,v0
ca400ec4:	0e9007de 	jal	0xca401f78
ca400ec8:	00000000 	nop
ca400ecc:	8fc40010 	lw	a0,16(s8)
ca400ed0:	0e900e9f 	jal	0xca403a7c
ca400ed4:	00000000 	nop
ca400ed8:	8fc20010 	lw	v0,16(s8)
ca400edc:	2442000c 	addiu	v0,v0,12
ca400ee0:	00402021 	move	a0,v0
ca400ee4:	0e9002dc 	jal	0xca400b70
ca400ee8:	00000000 	nop
ca400eec:	afc00018 	sw	zero,24(s8)
ca400ef0:	8fc20018 	lw	v0,24(s8)
ca400ef4:	03c0e821 	move	sp,s8
ca400ef8:	8fbf0024 	lw	ra,36(sp)
ca400efc:	8fbe0020 	lw	s8,32(sp)
ca400f00:	27bd0028 	addiu	sp,sp,40
ca400f04:	03e00008 	jr	ra
ca400f08:	00000000 	nop
ca400f0c:	27bdffd8 	addiu	sp,sp,-40
ca400f10:	afbf0024 	sw	ra,36(sp)
ca400f14:	afbe0020 	sw	s8,32(sp)
ca400f18:	03a0f021 	move	s8,sp
ca400f1c:	afc40028 	sw	a0,40(s8)
ca400f20:	afc5002c 	sw	a1,44(s8)
ca400f24:	27c40010 	addiu	a0,s8,16
ca400f28:	8fc50028 	lw	a1,40(s8)
ca400f2c:	8fc6002c 	lw	a2,44(s8)
ca400f30:	0e900d25 	jal	0xca403494
ca400f34:	00000000 	nop
ca400f38:	afc20014 	sw	v0,20(s8)
ca400f3c:	8fc20014 	lw	v0,20(s8)
ca400f40:	10400005 	beqz	v0,0xca400f58
ca400f44:	00000000 	nop
ca400f48:	8fc20014 	lw	v0,20(s8)
ca400f4c:	afc20018 	sw	v0,24(s8)
ca400f50:	1000001c 	b	0xca400fc4
ca400f54:	00000000 	nop
ca400f58:	8fc40010 	lw	a0,16(s8)
ca400f5c:	0e900f2a 	jal	0xca403ca8
ca400f60:	00000000 	nop
ca400f64:	afc20014 	sw	v0,20(s8)
ca400f68:	8fc20014 	lw	v0,20(s8)
ca400f6c:	10400005 	beqz	v0,0xca400f84
ca400f70:	00000000 	nop
ca400f74:	8fc20014 	lw	v0,20(s8)
ca400f78:	afc20018 	sw	v0,24(s8)
ca400f7c:	10000011 	b	0xca400fc4
ca400f80:	00000000 	nop
ca400f84:	8fc40010 	lw	a0,16(s8)
ca400f88:	8fc50028 	lw	a1,40(s8)
ca400f8c:	0e900cdd 	jal	0xca403374
ca400f90:	00000000 	nop
ca400f94:	afc20014 	sw	v0,20(s8)
ca400f98:	8fc20014 	lw	v0,20(s8)
ca400f9c:	10400005 	beqz	v0,0xca400fb4
ca400fa0:	00000000 	nop
ca400fa4:	8fc20014 	lw	v0,20(s8)
ca400fa8:	afc20018 	sw	v0,24(s8)
ca400fac:	10000005 	b	0xca400fc4
ca400fb0:	00000000 	nop
ca400fb4:	8fc40010 	lw	a0,16(s8)
ca400fb8:	0e90112d 	jal	0xca4044b4 <free>
ca400fbc:	00000000 	nop
ca400fc0:	afc00018 	sw	zero,24(s8)
ca400fc4:	8fc20018 	lw	v0,24(s8)
ca400fc8:	03c0e821 	move	sp,s8
ca400fcc:	8fbf0024 	lw	ra,36(sp)
ca400fd0:	8fbe0020 	lw	s8,32(sp)
ca400fd4:	27bd0028 	addiu	sp,sp,40
ca400fd8:	03e00008 	jr	ra
ca400fdc:	00000000 	nop
ca400fe0:	27bdffd8 	addiu	sp,sp,-40
ca400fe4:	afbf0024 	sw	ra,36(sp)
ca400fe8:	afbe0020 	sw	s8,32(sp)
ca400fec:	03a0f021 	move	s8,sp
ca400ff0:	afc40028 	sw	a0,40(s8)
ca400ff4:	afc5002c 	sw	a1,44(s8)
ca400ff8:	afc60030 	sw	a2,48(s8)
ca400ffc:	afc70034 	sw	a3,52(s8)
ca401000:	27c40010 	addiu	a0,s8,16
ca401004:	8fc50030 	lw	a1,48(s8)
ca401008:	8fc60034 	lw	a2,52(s8)
ca40100c:	0e900d25 	jal	0xca403494
ca401010:	00000000 	nop
ca401014:	afc20014 	sw	v0,20(s8)
ca401018:	8fc20014 	lw	v0,20(s8)
ca40101c:	10400005 	beqz	v0,0xca401034
ca401020:	00000000 	nop
ca401024:	8fc20014 	lw	v0,20(s8)
ca401028:	afc20018 	sw	v0,24(s8)
ca40102c:	1000000e 	b	0xca401068
ca401030:	00000000 	nop
ca401034:	8fc20028 	lw	v0,40(s8)
ca401038:	8fc30010 	lw	v1,16(s8)
ca40103c:	2463000c 	addiu	v1,v1,12
ca401040:	2406002c 	li	a2,44
ca401044:	00402021 	move	a0,v0
ca401048:	00602821 	move	a1,v1
ca40104c:	0e901139 	jal	0xca4044e4 <memcpy>
ca401050:	00000000 	nop
ca401054:	8fc3002c 	lw	v1,44(s8)
ca401058:	8fc20010 	lw	v0,16(s8)
ca40105c:	8c420008 	lw	v0,8(v0)
ca401060:	ac620000 	sw	v0,0(v1)
ca401064:	afc00018 	sw	zero,24(s8)
ca401068:	8fc20018 	lw	v0,24(s8)
ca40106c:	03c0e821 	move	sp,s8
ca401070:	8fbf0024 	lw	ra,36(sp)
ca401074:	8fbe0020 	lw	s8,32(sp)
ca401078:	27bd0028 	addiu	sp,sp,40
ca40107c:	03e00008 	jr	ra
ca401080:	00000000 	nop
ca401084:	27bdffe0 	addiu	sp,sp,-32
ca401088:	afbf001c 	sw	ra,28(sp)
ca40108c:	afbe0018 	sw	s8,24(sp)
ca401090:	03a0f021 	move	s8,sp
ca401094:	afc40020 	sw	a0,32(s8)
ca401098:	afc50024 	sw	a1,36(s8)
ca40109c:	8fc40020 	lw	a0,32(s8)
ca4010a0:	8fc50024 	lw	a1,36(s8)
ca4010a4:	0e900dd3 	jal	0xca40374c
ca4010a8:	00000000 	nop
ca4010ac:	afc20010 	sw	v0,16(s8)
ca4010b0:	8fc20010 	lw	v0,16(s8)
ca4010b4:	10400005 	beqz	v0,0xca4010cc
ca4010b8:	00000000 	nop
ca4010bc:	8fc20010 	lw	v0,16(s8)
ca4010c0:	afc20014 	sw	v0,20(s8)
ca4010c4:	10000002 	b	0xca4010d0
ca4010c8:	00000000 	nop
ca4010cc:	afc00014 	sw	zero,20(s8)
ca4010d0:	8fc20014 	lw	v0,20(s8)
ca4010d4:	03c0e821 	move	sp,s8
ca4010d8:	8fbf001c 	lw	ra,28(sp)
ca4010dc:	8fbe0018 	lw	s8,24(sp)
ca4010e0:	27bd0020 	addiu	sp,sp,32
ca4010e4:	03e00008 	jr	ra
ca4010e8:	00000000 	nop
ca4010ec:	27bdffe8 	addiu	sp,sp,-24
ca4010f0:	afbf0014 	sw	ra,20(sp)
ca4010f4:	afbe0010 	sw	s8,16(sp)
ca4010f8:	03a0f021 	move	s8,sp
ca4010fc:	0e9010a8 	jal	0xca4042a0 <alarm_reset_next>
ca401100:	00000000 	nop
ca401104:	03c0e821 	move	sp,s8
ca401108:	8fbf0014 	lw	ra,20(sp)
ca40110c:	8fbe0010 	lw	s8,16(sp)
ca401110:	27bd0018 	addiu	sp,sp,24
ca401114:	03e00008 	jr	ra
ca401118:	00000000 	nop
ca40111c:	27bdffe8 	addiu	sp,sp,-24
ca401120:	afbf0014 	sw	ra,20(sp)
ca401124:	afbe0010 	sw	s8,16(sp)
ca401128:	03a0f021 	move	s8,sp
ca40112c:	afc40018 	sw	a0,24(s8)
ca401130:	8fc40018 	lw	a0,24(s8)
ca401134:	0e900d81 	jal	0xca403604 <alarm_delete_mode>
ca401138:	00000000 	nop
ca40113c:	00001021 	move	v0,zero
ca401140:	03c0e821 	move	sp,s8
ca401144:	8fbf0014 	lw	ra,20(sp)
ca401148:	8fbe0010 	lw	s8,16(sp)
ca40114c:	27bd0018 	addiu	sp,sp,24
ca401150:	03e00008 	jr	ra
ca401154:	00000000 	nop
ca401158:	27bdffe8 	addiu	sp,sp,-24
ca40115c:	afbf0014 	sw	ra,20(sp)
ca401160:	afbe0010 	sw	s8,16(sp)
ca401164:	03a0f021 	move	s8,sp
ca401168:	0e900d65 	jal	0xca403594
ca40116c:	00000000 	nop
ca401170:	0e900e83 	jal	0xca403a0c
ca401174:	00000000 	nop
ca401178:	00001021 	move	v0,zero
ca40117c:	03c0e821 	move	sp,s8
ca401180:	8fbf0014 	lw	ra,20(sp)
ca401184:	8fbe0010 	lw	s8,16(sp)
ca401188:	27bd0018 	addiu	sp,sp,24
ca40118c:	03e00008 	jr	ra
ca401190:	00000000 	nop
ca401194:	27bdfff0 	addiu	sp,sp,-16
ca401198:	afbe0008 	sw	s8,8(sp)
ca40119c:	03a0f021 	move	s8,sp
ca4011a0:	afc40010 	sw	a0,16(s8)
ca4011a4:	8fc20010 	lw	v0,16(s8)
ca4011a8:	8c440000 	lw	a0,0(v0)
ca4011ac:	3c022492 	lui	v0,0x2492
ca4011b0:	34424925 	ori	v0,v0,0x4925
ca4011b4:	00820019 	multu	a0,v0
ca4011b8:	00001810 	mfhi	v1
ca4011bc:	00831023 	subu	v0,a0,v1
ca4011c0:	00021042 	srl	v0,v0,0x1
ca4011c4:	00621021 	addu	v0,v1,v0
ca4011c8:	00021082 	srl	v0,v0,0x2
ca4011cc:	afc20000 	sw	v0,0(s8)
ca4011d0:	8fc20000 	lw	v0,0(s8)
ca4011d4:	000210c0 	sll	v0,v0,0x3
ca4011d8:	8fc30000 	lw	v1,0(s8)
ca4011dc:	00431023 	subu	v0,v0,v1
ca4011e0:	00822023 	subu	a0,a0,v0
ca4011e4:	afc40000 	sw	a0,0(s8)
ca4011e8:	8fc20000 	lw	v0,0(s8)
ca4011ec:	24420001 	addiu	v0,v0,1
ca4011f0:	afc20000 	sw	v0,0(s8)
ca4011f4:	8fc20000 	lw	v0,0(s8)
ca4011f8:	03c0e821 	move	sp,s8
ca4011fc:	8fbe0008 	lw	s8,8(sp)
ca401200:	27bd0010 	addiu	sp,sp,16
ca401204:	03e00008 	jr	ra
ca401208:	00000000 	nop
ca40120c:	27bdfff0 	addiu	sp,sp,-16
ca401210:	afbe0008 	sw	s8,8(sp)
ca401214:	03a0f021 	move	s8,sp
ca401218:	afc40010 	sw	a0,16(s8)
ca40121c:	afc00000 	sw	zero,0(s8)
ca401220:	8fc20010 	lw	v0,16(s8)
ca401224:	30420003 	andi	v0,v0,0x3
ca401228:	1440000e 	bnez	v0,0xca401264
ca40122c:	00000000 	nop
ca401230:	8fc40010 	lw	a0,16(s8)
ca401234:	3c0251eb 	lui	v0,0x51eb
ca401238:	3442851f 	ori	v0,v0,0x851f
ca40123c:	00820018 	mult	a0,v0
ca401240:	00001010 	mfhi	v0
ca401244:	00021943 	sra	v1,v0,0x5
ca401248:	000417c3 	sra	v0,a0,0x1f
ca40124c:	00621823 	subu	v1,v1,v0
ca401250:	24020064 	li	v0,100
ca401254:	70621002 	mul	v0,v1,v0
ca401258:	00821023 	subu	v0,a0,v0
ca40125c:	1440000e 	bnez	v0,0xca401298
ca401260:	00000000 	nop
ca401264:	8fc40010 	lw	a0,16(s8)
ca401268:	3c0251eb 	lui	v0,0x51eb
ca40126c:	3442851f 	ori	v0,v0,0x851f
ca401270:	00820018 	mult	a0,v0
ca401274:	00001010 	mfhi	v0
ca401278:	000219c3 	sra	v1,v0,0x7
ca40127c:	000417c3 	sra	v0,a0,0x1f
ca401280:	00621823 	subu	v1,v1,v0
ca401284:	24020190 	li	v0,400
ca401288:	70621002 	mul	v0,v1,v0
ca40128c:	00821023 	subu	v0,a0,v0
ca401290:	14400003 	bnez	v0,0xca4012a0
ca401294:	00000000 	nop
ca401298:	24020001 	li	v0,1
ca40129c:	afc20000 	sw	v0,0(s8)
ca4012a0:	8fc20000 	lw	v0,0(s8)
ca4012a4:	03c0e821 	move	sp,s8
ca4012a8:	8fbe0008 	lw	s8,8(sp)
ca4012ac:	27bd0010 	addiu	sp,sp,16
ca4012b0:	03e00008 	jr	ra
ca4012b4:	00000000 	nop
ca4012b8:	27bdfff8 	addiu	sp,sp,-8
ca4012bc:	afbe0000 	sw	s8,0(sp)
ca4012c0:	03a0f021 	move	s8,sp
ca4012c4:	afc40008 	sw	a0,8(s8)
ca4012c8:	8fc20008 	lw	v0,8(s8)
ca4012cc:	8c430000 	lw	v1,0(v0)
ca4012d0:	3c020024 	lui	v0,0x24
ca4012d4:	34420785 	ori	v0,v0,0x785
ca4012d8:	0043102b 	sltu	v0,v0,v1
ca4012dc:	03c0e821 	move	sp,s8
ca4012e0:	8fbe0000 	lw	s8,0(sp)
ca4012e4:	27bd0008 	addiu	sp,sp,8
ca4012e8:	03e00008 	jr	ra
ca4012ec:	00000000 	nop
ca4012f0:	27bdffe0 	addiu	sp,sp,-32
ca4012f4:	afbf001c 	sw	ra,28(sp)
ca4012f8:	afbe0018 	sw	s8,24(sp)
ca4012fc:	03a0f021 	move	s8,sp
ca401300:	afc40020 	sw	a0,32(s8)
ca401304:	afc50024 	sw	a1,36(s8)
ca401308:	afc60028 	sw	a2,40(s8)
ca40130c:	8fc20020 	lw	v0,32(s8)
ca401310:	0440000a 	bltz	v0,0xca40133c
ca401314:	00000000 	nop
ca401318:	8fc20020 	lw	v0,32(s8)
ca40131c:	28420064 	slti	v0,v0,100
ca401320:	10400006 	beqz	v0,0xca40133c
ca401324:	00000000 	nop
ca401328:	8fc20020 	lw	v0,32(s8)
ca40132c:	2442076c 	addiu	v0,v0,1900
ca401330:	afc20020 	sw	v0,32(s8)
ca401334:	1000001a 	b	0xca4013a0
ca401338:	00000000 	nop
ca40133c:	8fc20020 	lw	v0,32(s8)
ca401340:	284206d8 	slti	v0,v0,1752
ca401344:	14400013 	bnez	v0,0xca401394
ca401348:	00000000 	nop
ca40134c:	8fc30020 	lw	v1,32(s8)
ca401350:	240206d8 	li	v0,1752
ca401354:	14620012 	bne	v1,v0,0xca4013a0
ca401358:	00000000 	nop
ca40135c:	8fc20024 	lw	v0,36(s8)
ca401360:	28420009 	slti	v0,v0,9
ca401364:	1440000b 	bnez	v0,0xca401394
ca401368:	00000000 	nop
ca40136c:	8fc30024 	lw	v1,36(s8)
ca401370:	24020009 	li	v0,9
ca401374:	1462000a 	bne	v1,v0,0xca4013a0
ca401378:	00000000 	nop
ca40137c:	8fc20028 	lw	v0,40(s8)
ca401380:	2842000e 	slti	v0,v0,14
ca401384:	14400003 	bnez	v0,0xca401394
ca401388:	00000000 	nop
ca40138c:	10000004 	b	0xca4013a0
ca401390:	00000000 	nop
ca401394:	afc00010 	sw	zero,16(s8)
ca401398:	10000029 	b	0xca401440
ca40139c:	00000000 	nop
ca4013a0:	afc00014 	sw	zero,20(s8)
ca4013a4:	8fc20028 	lw	v0,40(s8)
ca4013a8:	18400023 	blez	v0,0xca401438
ca4013ac:	00000000 	nop
ca4013b0:	8fc20024 	lw	v0,36(s8)
ca4013b4:	18400020 	blez	v0,0xca401438
ca4013b8:	00000000 	nop
ca4013bc:	8fc20024 	lw	v0,36(s8)
ca4013c0:	2842000d 	slti	v0,v0,13
ca4013c4:	1040001c 	beqz	v0,0xca401438
ca4013c8:	00000000 	nop
ca4013cc:	3c04ca40 	lui	a0,0xca40
ca4013d0:	8fc20024 	lw	v0,36(s8)
ca4013d4:	00021880 	sll	v1,v0,0x2
ca4013d8:	24825040 	addiu	v0,a0,20544
ca4013dc:	00621021 	addu	v0,v1,v0
ca4013e0:	8c430000 	lw	v1,0(v0)
ca4013e4:	8fc20028 	lw	v0,40(s8)
ca4013e8:	0062102a 	slt	v0,v1,v0
ca4013ec:	10400010 	beqz	v0,0xca401430
ca4013f0:	00000000 	nop
ca4013f4:	8fc30028 	lw	v1,40(s8)
ca4013f8:	2402001d 	li	v0,29
ca4013fc:	1462000e 	bne	v1,v0,0xca401438
ca401400:	00000000 	nop
ca401404:	8fc30024 	lw	v1,36(s8)
ca401408:	24020002 	li	v0,2
ca40140c:	1462000a 	bne	v1,v0,0xca401438
ca401410:	00000000 	nop
ca401414:	8fc40020 	lw	a0,32(s8)
ca401418:	0e900483 	jal	0xca40120c
ca40141c:	00000000 	nop
ca401420:	14400003 	bnez	v0,0xca401430
ca401424:	00000000 	nop
ca401428:	10000003 	b	0xca401438
ca40142c:	00000000 	nop
ca401430:	24020001 	li	v0,1
ca401434:	afc20014 	sw	v0,20(s8)
ca401438:	8fc20014 	lw	v0,20(s8)
ca40143c:	afc20010 	sw	v0,16(s8)
ca401440:	8fc20010 	lw	v0,16(s8)
ca401444:	03c0e821 	move	sp,s8
ca401448:	8fbf001c 	lw	ra,28(sp)
ca40144c:	8fbe0018 	lw	s8,24(sp)
ca401450:	27bd0020 	addiu	sp,sp,32
ca401454:	03e00008 	jr	ra
ca401458:	00000000 	nop
ca40145c:	27bdffe8 	addiu	sp,sp,-24
ca401460:	afbe0010 	sw	s8,16(sp)
ca401464:	03a0f021 	move	s8,sp
ca401468:	afc40018 	sw	a0,24(s8)
ca40146c:	afc5001c 	sw	a1,28(s8)
ca401470:	afc60020 	sw	a2,32(s8)
ca401474:	8fc20018 	lw	v0,24(s8)
ca401478:	28420064 	slti	v0,v0,100
ca40147c:	10400004 	beqz	v0,0xca401490
ca401480:	00000000 	nop
ca401484:	8fc20018 	lw	v0,24(s8)
ca401488:	2442076c 	addiu	v0,v0,1900
ca40148c:	afc20018 	sw	v0,24(s8)
ca401490:	8fc2001c 	lw	v0,28(s8)
ca401494:	28420003 	slti	v0,v0,3
ca401498:	14400006 	bnez	v0,0xca4014b4
ca40149c:	00000000 	nop
ca4014a0:	8fc2001c 	lw	v0,28(s8)
ca4014a4:	2442fffd 	addiu	v0,v0,-3
ca4014a8:	afc2001c 	sw	v0,28(s8)
ca4014ac:	10000007 	b	0xca4014cc
ca4014b0:	00000000 	nop
ca4014b4:	8fc2001c 	lw	v0,28(s8)
ca4014b8:	24420009 	addiu	v0,v0,9
ca4014bc:	afc2001c 	sw	v0,28(s8)
ca4014c0:	8fc20018 	lw	v0,24(s8)
ca4014c4:	2442ffff 	addiu	v0,v0,-1
ca4014c8:	afc20018 	sw	v0,24(s8)
ca4014cc:	8fc20018 	lw	v0,24(s8)
ca4014d0:	afc20000 	sw	v0,0(s8)
ca4014d4:	8fc30000 	lw	v1,0(s8)
ca4014d8:	3c0251eb 	lui	v0,0x51eb
ca4014dc:	3442851f 	ori	v0,v0,0x851f
ca4014e0:	00620019 	multu	v1,v0
ca4014e4:	00001010 	mfhi	v0
ca4014e8:	00021142 	srl	v0,v0,0x5
ca4014ec:	afc20000 	sw	v0,0(s8)
ca4014f0:	8fc30000 	lw	v1,0(s8)
ca4014f4:	24020064 	li	v0,100
ca4014f8:	70621802 	mul	v1,v1,v0
ca4014fc:	8fc20018 	lw	v0,24(s8)
ca401500:	00431023 	subu	v0,v0,v1
ca401504:	afc20004 	sw	v0,4(s8)
ca401508:	8fc30000 	lw	v1,0(s8)
ca40150c:	3c020002 	lui	v0,0x2
ca401510:	34423ab1 	ori	v0,v0,0x3ab1
ca401514:	00620018 	mult	v1,v0
ca401518:	00002012 	mflo	a0
ca40151c:	afc40008 	sw	a0,8(s8)
ca401520:	8fc20008 	lw	v0,8(s8)
ca401524:	00021882 	srl	v1,v0,0x2
ca401528:	8fc20020 	lw	v0,32(s8)
ca40152c:	00621821 	addu	v1,v1,v0
ca401530:	afc30008 	sw	v1,8(s8)
ca401534:	8fc30004 	lw	v1,4(s8)
ca401538:	240205b5 	li	v0,1461
ca40153c:	70621002 	mul	v0,v1,v0
ca401540:	00021082 	srl	v0,v0,0x2
ca401544:	8fc30008 	lw	v1,8(s8)
ca401548:	00621821 	addu	v1,v1,v0
ca40154c:	afc30008 	sw	v1,8(s8)
ca401550:	8fc3001c 	lw	v1,28(s8)
ca401554:	00601021 	move	v0,v1
ca401558:	000210c0 	sll	v0,v0,0x3
ca40155c:	00431021 	addu	v0,v0,v1
ca401560:	00021900 	sll	v1,v0,0x4
ca401564:	00431021 	addu	v0,v0,v1
ca401568:	24430002 	addiu	v1,v0,2
ca40156c:	3c02cccc 	lui	v0,0xcccc
ca401570:	3442cccd 	ori	v0,v0,0xcccd
ca401574:	00620019 	multu	v1,v0
ca401578:	00001010 	mfhi	v0
ca40157c:	00021082 	srl	v0,v0,0x2
ca401580:	8fc30008 	lw	v1,8(s8)
ca401584:	00621821 	addu	v1,v1,v0
ca401588:	afc30008 	sw	v1,8(s8)
ca40158c:	3c02001a 	lui	v0,0x1a
ca401590:	3442431f 	ori	v0,v0,0x431f
ca401594:	8fc40008 	lw	a0,8(s8)
ca401598:	00822021 	addu	a0,a0,v0
ca40159c:	afc40008 	sw	a0,8(s8)
ca4015a0:	8fc20008 	lw	v0,8(s8)
ca4015a4:	03c0e821 	move	sp,s8
ca4015a8:	8fbe0010 	lw	s8,16(sp)
ca4015ac:	27bd0018 	addiu	sp,sp,24
ca4015b0:	03e00008 	jr	ra
ca4015b4:	00000000 	nop
ca4015b8:	27bdfff0 	addiu	sp,sp,-16
ca4015bc:	afbe0008 	sw	s8,8(sp)
ca4015c0:	03a0f021 	move	s8,sp
ca4015c4:	afc40010 	sw	a0,16(s8)
ca4015c8:	afc50014 	sw	a1,20(s8)
ca4015cc:	afc60018 	sw	a2,24(s8)
ca4015d0:	afc7001c 	sw	a3,28(s8)
ca4015d4:	8fc30010 	lw	v1,16(s8)
ca4015d8:	3c02ffe5 	lui	v0,0xffe5
ca4015dc:	3442bce1 	ori	v0,v0,0xbce1
ca4015e0:	00621021 	addu	v0,v1,v0
ca4015e4:	afc20004 	sw	v0,4(s8)
ca4015e8:	8fc40014 	lw	a0,20(s8)
ca4015ec:	8fc20004 	lw	v0,4(s8)
ca4015f0:	00021080 	sll	v0,v0,0x2
ca4015f4:	2443ffff 	addiu	v1,v0,-1
ca4015f8:	3c02396b 	lui	v0,0x396b
ca4015fc:	344206bd 	ori	v0,v0,0x6bd
ca401600:	00620019 	multu	v1,v0
ca401604:	00001010 	mfhi	v0
ca401608:	000213c2 	srl	v0,v0,0xf
ca40160c:	ac820000 	sw	v0,0(a0)
ca401610:	8fc20004 	lw	v0,4(s8)
ca401614:	00022080 	sll	a0,v0,0x2
ca401618:	8fc20014 	lw	v0,20(s8)
ca40161c:	8c430000 	lw	v1,0(v0)
ca401620:	3c020002 	lui	v0,0x2
ca401624:	34423ab1 	ori	v0,v0,0x3ab1
ca401628:	70621002 	mul	v0,v1,v0
ca40162c:	00821023 	subu	v0,a0,v0
ca401630:	2442ffff 	addiu	v0,v0,-1
ca401634:	afc20004 	sw	v0,4(s8)
ca401638:	8fc20004 	lw	v0,4(s8)
ca40163c:	00021082 	srl	v0,v0,0x2
ca401640:	afc20000 	sw	v0,0(s8)
ca401644:	8fc20000 	lw	v0,0(s8)
ca401648:	00021080 	sll	v0,v0,0x2
ca40164c:	24430003 	addiu	v1,v0,3
ca401650:	3c02166d 	lui	v0,0x166d
ca401654:	3442b073 	ori	v0,v0,0xb073
ca401658:	00620019 	multu	v1,v0
ca40165c:	00001010 	mfhi	v0
ca401660:	000211c2 	srl	v0,v0,0x7
ca401664:	afc20004 	sw	v0,4(s8)
ca401668:	8fc40014 	lw	a0,20(s8)
ca40166c:	8fc20014 	lw	v0,20(s8)
ca401670:	8c430000 	lw	v1,0(v0)
ca401674:	24020064 	li	v0,100
ca401678:	70621802 	mul	v1,v1,v0
ca40167c:	8fc20004 	lw	v0,4(s8)
ca401680:	00621021 	addu	v0,v1,v0
ca401684:	ac820000 	sw	v0,0(a0)
ca401688:	8fc20000 	lw	v0,0(s8)
ca40168c:	00022080 	sll	a0,v0,0x2
ca401690:	8fc30004 	lw	v1,4(s8)
ca401694:	240205b5 	li	v0,1461
ca401698:	70621002 	mul	v0,v1,v0
ca40169c:	00821023 	subu	v0,a0,v0
ca4016a0:	24420003 	addiu	v0,v0,3
ca4016a4:	afc20000 	sw	v0,0(s8)
ca4016a8:	8fc20000 	lw	v0,0(s8)
ca4016ac:	24420004 	addiu	v0,v0,4
ca4016b0:	00021082 	srl	v0,v0,0x2
ca4016b4:	afc20000 	sw	v0,0(s8)
ca4016b8:	8fc40018 	lw	a0,24(s8)
ca4016bc:	8fc30000 	lw	v1,0(s8)
ca4016c0:	00601021 	move	v0,v1
ca4016c4:	00021080 	sll	v0,v0,0x2
ca4016c8:	00431021 	addu	v0,v0,v1
ca4016cc:	2443fffd 	addiu	v1,v0,-3
ca4016d0:	3c02d62b 	lui	v0,0xd62b
ca4016d4:	344280d7 	ori	v0,v0,0x80d7
ca4016d8:	00620019 	multu	v1,v0
ca4016dc:	00001010 	mfhi	v0
ca4016e0:	000211c2 	srl	v0,v0,0x7
ca4016e4:	ac820000 	sw	v0,0(a0)
ca4016e8:	8fc30000 	lw	v1,0(s8)
ca4016ec:	00601021 	move	v0,v1
ca4016f0:	00022080 	sll	a0,v0,0x2
ca4016f4:	00832021 	addu	a0,a0,v1
ca4016f8:	8fc20018 	lw	v0,24(s8)
ca4016fc:	8c430000 	lw	v1,0(v0)
ca401700:	00601021 	move	v0,v1
ca401704:	000210c0 	sll	v0,v0,0x3
ca401708:	00431021 	addu	v0,v0,v1
ca40170c:	00021900 	sll	v1,v0,0x4
ca401710:	00431021 	addu	v0,v0,v1
ca401714:	00821023 	subu	v0,a0,v0
ca401718:	2442fffd 	addiu	v0,v0,-3
ca40171c:	afc20000 	sw	v0,0(s8)
ca401720:	8fc4001c 	lw	a0,28(s8)
ca401724:	8fc20000 	lw	v0,0(s8)
ca401728:	24430005 	addiu	v1,v0,5
ca40172c:	3c02cccc 	lui	v0,0xcccc
ca401730:	3442cccd 	ori	v0,v0,0xcccd
ca401734:	00620019 	multu	v1,v0
ca401738:	00001010 	mfhi	v0
ca40173c:	00021082 	srl	v0,v0,0x2
ca401740:	ac820000 	sw	v0,0(a0)
ca401744:	8fc20018 	lw	v0,24(s8)
ca401748:	8c420000 	lw	v0,0(v0)
ca40174c:	2842000a 	slti	v0,v0,10
ca401750:	10400008 	beqz	v0,0xca401774
ca401754:	00000000 	nop
ca401758:	8fc30018 	lw	v1,24(s8)
ca40175c:	8fc20018 	lw	v0,24(s8)
ca401760:	8c420000 	lw	v0,0(v0)
ca401764:	24420003 	addiu	v0,v0,3
ca401768:	ac620000 	sw	v0,0(v1)
ca40176c:	10000009 	b	0xca401794
ca401770:	00000000 	nop
ca401774:	8fc30018 	lw	v1,24(s8)
ca401778:	8fc20018 	lw	v0,24(s8)
ca40177c:	8c420000 	lw	v0,0(v0)
ca401780:	2442fff7 	addiu	v0,v0,-9
ca401784:	ac620000 	sw	v0,0(v1)
ca401788:	8fc20014 	lw	v0,20(s8)
ca40178c:	24420004 	addiu	v0,v0,4
ca401790:	afc20014 	sw	v0,20(s8)
ca401794:	03c0e821 	move	sp,s8
ca401798:	8fbe0008 	lw	s8,8(sp)
ca40179c:	27bd0010 	addiu	sp,sp,16
ca4017a0:	03e00008 	jr	ra
ca4017a4:	00000000 	nop
ca4017a8:	27bdffd8 	addiu	sp,sp,-40
ca4017ac:	afbf0024 	sw	ra,36(sp)
ca4017b0:	afbe0020 	sw	s8,32(sp)
ca4017b4:	03a0f021 	move	s8,sp
ca4017b8:	afc40028 	sw	a0,40(s8)
ca4017bc:	8fc20028 	lw	v0,40(s8)
ca4017c0:	27c30014 	addiu	v1,s8,20
ca4017c4:	27c70018 	addiu	a3,s8,24
ca4017c8:	8c440000 	lw	a0,0(v0)
ca4017cc:	27c50010 	addiu	a1,s8,16
ca4017d0:	00603021 	move	a2,v1
ca4017d4:	0e90056e 	jal	0xca4015b8
ca4017d8:	00000000 	nop
ca4017dc:	8fc20010 	lw	v0,16(s8)
ca4017e0:	03c0e821 	move	sp,s8
ca4017e4:	8fbf0024 	lw	ra,36(sp)
ca4017e8:	8fbe0020 	lw	s8,32(sp)
ca4017ec:	27bd0028 	addiu	sp,sp,40
ca4017f0:	03e00008 	jr	ra
ca4017f4:	00000000 	nop
ca4017f8:	27bdffd8 	addiu	sp,sp,-40
ca4017fc:	afbf0024 	sw	ra,36(sp)
ca401800:	afbe0020 	sw	s8,32(sp)
ca401804:	03a0f021 	move	s8,sp
ca401808:	afc40028 	sw	a0,40(s8)
ca40180c:	8fc20028 	lw	v0,40(s8)
ca401810:	27c30014 	addiu	v1,s8,20
ca401814:	27c70018 	addiu	a3,s8,24
ca401818:	8c440000 	lw	a0,0(v0)
ca40181c:	27c50010 	addiu	a1,s8,16
ca401820:	00603021 	move	a2,v1
ca401824:	0e90056e 	jal	0xca4015b8
ca401828:	00000000 	nop
ca40182c:	8fc20014 	lw	v0,20(s8)
ca401830:	03c0e821 	move	sp,s8
ca401834:	8fbf0024 	lw	ra,36(sp)
ca401838:	8fbe0020 	lw	s8,32(sp)
ca40183c:	27bd0028 	addiu	sp,sp,40
ca401840:	03e00008 	jr	ra
ca401844:	00000000 	nop
ca401848:	27bdffd8 	addiu	sp,sp,-40
ca40184c:	afbf0024 	sw	ra,36(sp)
ca401850:	afbe0020 	sw	s8,32(sp)
ca401854:	03a0f021 	move	s8,sp
ca401858:	afc40028 	sw	a0,40(s8)
ca40185c:	8fc20028 	lw	v0,40(s8)
ca401860:	27c30014 	addiu	v1,s8,20
ca401864:	27c70018 	addiu	a3,s8,24
ca401868:	8c440000 	lw	a0,0(v0)
ca40186c:	27c50010 	addiu	a1,s8,16
ca401870:	00603021 	move	a2,v1
ca401874:	0e90056e 	jal	0xca4015b8
ca401878:	00000000 	nop
ca40187c:	8fc20018 	lw	v0,24(s8)
ca401880:	03c0e821 	move	sp,s8
ca401884:	8fbf0024 	lw	ra,36(sp)
ca401888:	8fbe0020 	lw	s8,32(sp)
ca40188c:	27bd0028 	addiu	sp,sp,40
ca401890:	03e00008 	jr	ra
ca401894:	00000000 	nop
ca401898:	27bdffe0 	addiu	sp,sp,-32
ca40189c:	afbf001c 	sw	ra,28(sp)
ca4018a0:	afbe0018 	sw	s8,24(sp)
ca4018a4:	03a0f021 	move	s8,sp
ca4018a8:	afc40020 	sw	a0,32(s8)
ca4018ac:	afc50024 	sw	a1,36(s8)
ca4018b0:	afc60028 	sw	a2,40(s8)
ca4018b4:	afc7002c 	sw	a3,44(s8)
ca4018b8:	8fc4002c 	lw	a0,44(s8)
ca4018bc:	0e9005ea 	jal	0xca4017a8
ca4018c0:	00000000 	nop
ca4018c4:	00401821 	move	v1,v0
ca4018c8:	8fc20020 	lw	v0,32(s8)
ca4018cc:	14620015 	bne	v1,v0,0xca401924
ca4018d0:	00000000 	nop
ca4018d4:	8fc4002c 	lw	a0,44(s8)
ca4018d8:	0e9005fe 	jal	0xca4017f8
ca4018dc:	00000000 	nop
ca4018e0:	00401821 	move	v1,v0
ca4018e4:	8fc20024 	lw	v0,36(s8)
ca4018e8:	1462000e 	bne	v1,v0,0xca401924
ca4018ec:	00000000 	nop
ca4018f0:	8fc4002c 	lw	a0,44(s8)
ca4018f4:	0e900612 	jal	0xca401848
ca4018f8:	00000000 	nop
ca4018fc:	00401821 	move	v1,v0
ca401900:	8fc20028 	lw	v0,40(s8)
ca401904:	14620007 	bne	v1,v0,0xca401924
ca401908:	00000000 	nop
ca40190c:	8fc4002c 	lw	a0,44(s8)
ca401910:	0e9004ae 	jal	0xca4012b8
ca401914:	00000000 	nop
ca401918:	afc20010 	sw	v0,16(s8)
ca40191c:	10000016 	b	0xca401978
ca401920:	00000000 	nop
ca401924:	8fc40020 	lw	a0,32(s8)
ca401928:	8fc50024 	lw	a1,36(s8)
ca40192c:	8fc60028 	lw	a2,40(s8)
ca401930:	0e9004bc 	jal	0xca4012f0
ca401934:	00000000 	nop
ca401938:	14400005 	bnez	v0,0xca401950
ca40193c:	00000000 	nop
ca401940:	afc0002c 	sw	zero,44(s8)
ca401944:	afc00010 	sw	zero,16(s8)
ca401948:	1000000b 	b	0xca401978
ca40194c:	00000000 	nop
ca401950:	8fc40020 	lw	a0,32(s8)
ca401954:	8fc50024 	lw	a1,36(s8)
ca401958:	8fc60028 	lw	a2,40(s8)
ca40195c:	0e900517 	jal	0xca40145c
ca401960:	00000000 	nop
ca401964:	00401821 	move	v1,v0
ca401968:	8fc2002c 	lw	v0,44(s8)
ca40196c:	ac430000 	sw	v1,0(v0)
ca401970:	24020001 	li	v0,1
ca401974:	afc20010 	sw	v0,16(s8)
ca401978:	8fc20010 	lw	v0,16(s8)
ca40197c:	03c0e821 	move	sp,s8
ca401980:	8fbf001c 	lw	ra,28(sp)
ca401984:	8fbe0018 	lw	s8,24(sp)
ca401988:	27bd0020 	addiu	sp,sp,32
ca40198c:	03e00008 	jr	ra
ca401990:	00000000 	nop
ca401994:	27bdffe8 	addiu	sp,sp,-24
ca401998:	afbf0014 	sw	ra,20(sp)
ca40199c:	afbe0010 	sw	s8,16(sp)
ca4019a0:	03a0f021 	move	s8,sp
ca4019a4:	afc40018 	sw	a0,24(s8)
ca4019a8:	afc5001c 	sw	a1,28(s8)
ca4019ac:	afc60020 	sw	a2,32(s8)
ca4019b0:	afc70024 	sw	a3,36(s8)
ca4019b4:	8fc20024 	lw	v0,36(s8)
ca4019b8:	ac400000 	sw	zero,0(v0)
ca4019bc:	8fc40018 	lw	a0,24(s8)
ca4019c0:	8fc5001c 	lw	a1,28(s8)
ca4019c4:	8fc60020 	lw	a2,32(s8)
ca4019c8:	8fc70024 	lw	a3,36(s8)
ca4019cc:	0e900626 	jal	0xca401898
ca4019d0:	00000000 	nop
ca4019d4:	03c0e821 	move	sp,s8
ca4019d8:	8fbf0014 	lw	ra,20(sp)
ca4019dc:	8fbe0010 	lw	s8,16(sp)
ca4019e0:	27bd0018 	addiu	sp,sp,24
ca4019e4:	03e00008 	jr	ra
ca4019e8:	00000000 	nop
ca4019ec:	27bdfff8 	addiu	sp,sp,-8
ca4019f0:	afbe0000 	sw	s8,0(sp)
ca4019f4:	03a0f021 	move	s8,sp
ca4019f8:	afc40008 	sw	a0,8(s8)
ca4019fc:	8fc20008 	lw	v0,8(s8)
ca401a00:	8c420000 	lw	v0,0(v0)
ca401a04:	00021c00 	sll	v1,v0,0x10
ca401a08:	8fc20008 	lw	v0,8(s8)
ca401a0c:	8c420004 	lw	v0,4(v0)
ca401a10:	00021200 	sll	v0,v0,0x8
ca401a14:	00621821 	addu	v1,v1,v0
ca401a18:	8fc20008 	lw	v0,8(s8)
ca401a1c:	8c420008 	lw	v0,8(v0)
ca401a20:	00621821 	addu	v1,v1,v0
ca401a24:	00601021 	move	v0,v1
ca401a28:	03c0e821 	move	sp,s8
ca401a2c:	8fbe0000 	lw	s8,0(sp)
ca401a30:	27bd0008 	addiu	sp,sp,8
ca401a34:	03e00008 	jr	ra
ca401a38:	00000000 	nop
ca401a3c:	27bdfff8 	addiu	sp,sp,-8
ca401a40:	afbe0000 	sw	s8,0(sp)
ca401a44:	03a0f021 	move	s8,sp
ca401a48:	afc40008 	sw	a0,8(s8)
ca401a4c:	8fc20008 	lw	v0,8(s8)
ca401a50:	8c420000 	lw	v0,0(v0)
ca401a54:	00021c00 	sll	v1,v0,0x10
ca401a58:	8fc20008 	lw	v0,8(s8)
ca401a5c:	8c420004 	lw	v0,4(v0)
ca401a60:	00021200 	sll	v0,v0,0x8
ca401a64:	00621821 	addu	v1,v1,v0
ca401a68:	8fc20008 	lw	v0,8(s8)
ca401a6c:	8c420008 	lw	v0,8(v0)
ca401a70:	00621821 	addu	v1,v1,v0
ca401a74:	00601021 	move	v0,v1
ca401a78:	03c0e821 	move	sp,s8
ca401a7c:	8fbe0000 	lw	s8,0(sp)
ca401a80:	27bd0008 	addiu	sp,sp,8
ca401a84:	03e00008 	jr	ra
ca401a88:	00000000 	nop
ca401a8c:	27bdfff0 	addiu	sp,sp,-16
ca401a90:	afbe0008 	sw	s8,8(sp)
ca401a94:	03a0f021 	move	s8,sp
ca401a98:	afc40010 	sw	a0,16(s8)
ca401a9c:	afc50014 	sw	a1,20(s8)
ca401aa0:	afc00000 	sw	zero,0(s8)
ca401aa4:	3c04ca40 	lui	a0,0xca40
ca401aa8:	8fc20010 	lw	v0,16(s8)
ca401aac:	8c420004 	lw	v0,4(v0)
ca401ab0:	00021880 	sll	v1,v0,0x2
ca401ab4:	24825040 	addiu	v0,a0,20544
ca401ab8:	00621021 	addu	v0,v1,v0
ca401abc:	8c420000 	lw	v0,0(v0)
ca401ac0:	afc20000 	sw	v0,0(s8)
ca401ac4:	8fc20010 	lw	v0,16(s8)
ca401ac8:	8c420000 	lw	v0,0(v0)
ca401acc:	30420003 	andi	v0,v0,0x3
ca401ad0:	1440000f 	bnez	v0,0xca401b10
ca401ad4:	00000000 	nop
ca401ad8:	8fc20010 	lw	v0,16(s8)
ca401adc:	8c440000 	lw	a0,0(v0)
ca401ae0:	3c0251eb 	lui	v0,0x51eb
ca401ae4:	3442851f 	ori	v0,v0,0x851f
ca401ae8:	00820018 	mult	a0,v0
ca401aec:	00001010 	mfhi	v0
ca401af0:	00021943 	sra	v1,v0,0x5
ca401af4:	000417c3 	sra	v0,a0,0x1f
ca401af8:	00621823 	subu	v1,v1,v0
ca401afc:	24020064 	li	v0,100
ca401b00:	70621002 	mul	v0,v1,v0
ca401b04:	00821023 	subu	v0,a0,v0
ca401b08:	1440000f 	bnez	v0,0xca401b48
ca401b0c:	00000000 	nop
ca401b10:	8fc20010 	lw	v0,16(s8)
ca401b14:	8c440000 	lw	a0,0(v0)
ca401b18:	3c0251eb 	lui	v0,0x51eb
ca401b1c:	3442851f 	ori	v0,v0,0x851f
ca401b20:	00820018 	mult	a0,v0
ca401b24:	00001010 	mfhi	v0
ca401b28:	000219c3 	sra	v1,v0,0x7
ca401b2c:	000417c3 	sra	v0,a0,0x1f
ca401b30:	00621823 	subu	v1,v1,v0
ca401b34:	24020190 	li	v0,400
ca401b38:	70621002 	mul	v0,v1,v0
ca401b3c:	00821023 	subu	v0,a0,v0
ca401b40:	14400008 	bnez	v0,0xca401b64
ca401b44:	00000000 	nop
ca401b48:	8fc30000 	lw	v1,0(s8)
ca401b4c:	2402001c 	li	v0,28
ca401b50:	14620004 	bne	v1,v0,0xca401b64
ca401b54:	00000000 	nop
ca401b58:	8fc20000 	lw	v0,0(s8)
ca401b5c:	24420001 	addiu	v0,v0,1
ca401b60:	afc20000 	sw	v0,0(s8)
ca401b64:	8fc20010 	lw	v0,16(s8)
ca401b68:	8c430008 	lw	v1,8(v0)
ca401b6c:	8fc20014 	lw	v0,20(s8)
ca401b70:	00621821 	addu	v1,v1,v0
ca401b74:	8fc20000 	lw	v0,0(s8)
ca401b78:	0043102a 	slt	v0,v0,v1
ca401b7c:	1040000b 	beqz	v0,0xca401bac
ca401b80:	00000000 	nop
ca401b84:	8fc40010 	lw	a0,16(s8)
ca401b88:	8fc20010 	lw	v0,16(s8)
ca401b8c:	8c430008 	lw	v1,8(v0)
ca401b90:	8fc20014 	lw	v0,20(s8)
ca401b94:	00621821 	addu	v1,v1,v0
ca401b98:	8fc20000 	lw	v0,0(s8)
ca401b9c:	00621023 	subu	v0,v1,v0
ca401ba0:	ac820008 	sw	v0,8(a0)
ca401ba4:	10000009 	b	0xca401bcc
ca401ba8:	00000000 	nop
ca401bac:	8fc40010 	lw	a0,16(s8)
ca401bb0:	8fc20010 	lw	v0,16(s8)
ca401bb4:	8c430008 	lw	v1,8(v0)
ca401bb8:	8fc20014 	lw	v0,20(s8)
ca401bbc:	00621021 	addu	v0,v1,v0
ca401bc0:	ac820008 	sw	v0,8(a0)
ca401bc4:	1000001b 	b	0xca401c34
ca401bc8:	00000000 	nop
ca401bcc:	8fc30010 	lw	v1,16(s8)
ca401bd0:	8fc20010 	lw	v0,16(s8)
ca401bd4:	8c420004 	lw	v0,4(v0)
ca401bd8:	24420001 	addiu	v0,v0,1
ca401bdc:	ac620004 	sw	v0,4(v1)
ca401be0:	8fc20010 	lw	v0,16(s8)
ca401be4:	8c420004 	lw	v0,4(v0)
ca401be8:	2842000d 	slti	v0,v0,13
ca401bec:	14400011 	bnez	v0,0xca401c34
ca401bf0:	00000000 	nop
ca401bf4:	8fc30010 	lw	v1,16(s8)
ca401bf8:	24020001 	li	v0,1
ca401bfc:	ac620008 	sw	v0,8(v1)
ca401c00:	8fc30010 	lw	v1,16(s8)
ca401c04:	8fc20010 	lw	v0,16(s8)
ca401c08:	8c420000 	lw	v0,0(v0)
ca401c0c:	24420001 	addiu	v0,v0,1
ca401c10:	ac620000 	sw	v0,0(v1)
ca401c14:	8fc20010 	lw	v0,16(s8)
ca401c18:	8c420000 	lw	v0,0(v0)
ca401c1c:	28420834 	slti	v0,v0,2100
ca401c20:	14400004 	bnez	v0,0xca401c34
ca401c24:	00000000 	nop
ca401c28:	8fc30010 	lw	v1,16(s8)
ca401c2c:	240207d0 	li	v0,2000
ca401c30:	ac620000 	sw	v0,0(v1)
ca401c34:	03c0e821 	move	sp,s8
ca401c38:	8fbe0008 	lw	s8,8(sp)
ca401c3c:	27bd0010 	addiu	sp,sp,16
ca401c40:	03e00008 	jr	ra
ca401c44:	00000000 	nop
ca401c48:	27bdffe8 	addiu	sp,sp,-24
ca401c4c:	afbf0014 	sw	ra,20(sp)
ca401c50:	afbe0010 	sw	s8,16(sp)
ca401c54:	03a0f021 	move	s8,sp
ca401c58:	afc40018 	sw	a0,24(s8)
ca401c5c:	8fc30018 	lw	v1,24(s8)
ca401c60:	8fc20018 	lw	v0,24(s8)
ca401c64:	8c42000c 	lw	v0,12(v0)
ca401c68:	24420001 	addiu	v0,v0,1
ca401c6c:	ac62000c 	sw	v0,12(v1)
ca401c70:	8fc20018 	lw	v0,24(s8)
ca401c74:	8c42000c 	lw	v0,12(v0)
ca401c78:	2842003c 	slti	v0,v0,60
ca401c7c:	14400021 	bnez	v0,0xca401d04
ca401c80:	00000000 	nop
ca401c84:	8fc20018 	lw	v0,24(s8)
ca401c88:	ac40000c 	sw	zero,12(v0)
ca401c8c:	8fc30018 	lw	v1,24(s8)
ca401c90:	8fc20018 	lw	v0,24(s8)
ca401c94:	8c420008 	lw	v0,8(v0)
ca401c98:	24420001 	addiu	v0,v0,1
ca401c9c:	ac620008 	sw	v0,8(v1)
ca401ca0:	8fc20018 	lw	v0,24(s8)
ca401ca4:	8c420008 	lw	v0,8(v0)
ca401ca8:	2842003c 	slti	v0,v0,60
ca401cac:	14400015 	bnez	v0,0xca401d04
ca401cb0:	00000000 	nop
ca401cb4:	8fc20018 	lw	v0,24(s8)
ca401cb8:	ac400008 	sw	zero,8(v0)
ca401cbc:	8fc30018 	lw	v1,24(s8)
ca401cc0:	8fc20018 	lw	v0,24(s8)
ca401cc4:	8c420004 	lw	v0,4(v0)
ca401cc8:	24420001 	addiu	v0,v0,1
ca401ccc:	ac620004 	sw	v0,4(v1)
ca401cd0:	8fc20018 	lw	v0,24(s8)
ca401cd4:	8c420004 	lw	v0,4(v0)
ca401cd8:	28420018 	slti	v0,v0,24
ca401cdc:	14400009 	bnez	v0,0xca401d04
ca401ce0:	00000000 	nop
ca401ce4:	8fc20018 	lw	v0,24(s8)
ca401ce8:	ac400004 	sw	zero,4(v0)
ca401cec:	8fc20018 	lw	v0,24(s8)
ca401cf0:	24420018 	addiu	v0,v0,24
ca401cf4:	00402021 	move	a0,v0
ca401cf8:	24050001 	li	a1,1
ca401cfc:	0e9006a3 	jal	0xca401a8c
ca401d00:	00000000 	nop
ca401d04:	03c0e821 	move	sp,s8
ca401d08:	8fbf0014 	lw	ra,20(sp)
ca401d0c:	8fbe0010 	lw	s8,16(sp)
ca401d10:	27bd0018 	addiu	sp,sp,24
ca401d14:	03e00008 	jr	ra
ca401d18:	00000000 	nop
ca401d1c:	27bdfff0 	addiu	sp,sp,-16
ca401d20:	afbe0008 	sw	s8,8(sp)
ca401d24:	03a0f021 	move	s8,sp
ca401d28:	afc40010 	sw	a0,16(s8)
ca401d2c:	afc50014 	sw	a1,20(s8)
ca401d30:	afc00000 	sw	zero,0(s8)
ca401d34:	8fc20010 	lw	v0,16(s8)
ca401d38:	8c430008 	lw	v1,8(v0)
ca401d3c:	8fc20014 	lw	v0,20(s8)
ca401d40:	00621023 	subu	v0,v1,v0
ca401d44:	1c40004c 	bgtz	v0,0xca401e78
ca401d48:	00000000 	nop
ca401d4c:	8fc30010 	lw	v1,16(s8)
ca401d50:	8fc20010 	lw	v0,16(s8)
ca401d54:	8c420004 	lw	v0,4(v0)
ca401d58:	2442ffff 	addiu	v0,v0,-1
ca401d5c:	ac620004 	sw	v0,4(v1)
ca401d60:	8fc20010 	lw	v0,16(s8)
ca401d64:	8c420004 	lw	v0,4(v0)
ca401d68:	1c400009 	bgtz	v0,0xca401d90
ca401d6c:	00000000 	nop
ca401d70:	8fc30010 	lw	v1,16(s8)
ca401d74:	2402000c 	li	v0,12
ca401d78:	ac620004 	sw	v0,4(v1)
ca401d7c:	8fc30010 	lw	v1,16(s8)
ca401d80:	8fc20010 	lw	v0,16(s8)
ca401d84:	8c420000 	lw	v0,0(v0)
ca401d88:	2442ffff 	addiu	v0,v0,-1
ca401d8c:	ac620000 	sw	v0,0(v1)
ca401d90:	3c04ca40 	lui	a0,0xca40
ca401d94:	8fc20010 	lw	v0,16(s8)
ca401d98:	8c420004 	lw	v0,4(v0)
ca401d9c:	00021880 	sll	v1,v0,0x2
ca401da0:	24825040 	addiu	v0,a0,20544
ca401da4:	00621021 	addu	v0,v1,v0
ca401da8:	8c420000 	lw	v0,0(v0)
ca401dac:	afc20000 	sw	v0,0(s8)
ca401db0:	8fc20010 	lw	v0,16(s8)
ca401db4:	8c420000 	lw	v0,0(v0)
ca401db8:	30420003 	andi	v0,v0,0x3
ca401dbc:	1440000f 	bnez	v0,0xca401dfc
ca401dc0:	00000000 	nop
ca401dc4:	8fc20010 	lw	v0,16(s8)
ca401dc8:	8c440000 	lw	a0,0(v0)
ca401dcc:	3c0251eb 	lui	v0,0x51eb
ca401dd0:	3442851f 	ori	v0,v0,0x851f
ca401dd4:	00820018 	mult	a0,v0
ca401dd8:	00001010 	mfhi	v0
ca401ddc:	00021943 	sra	v1,v0,0x5
ca401de0:	000417c3 	sra	v0,a0,0x1f
ca401de4:	00621823 	subu	v1,v1,v0
ca401de8:	24020064 	li	v0,100
ca401dec:	70621002 	mul	v0,v1,v0
ca401df0:	00821023 	subu	v0,a0,v0
ca401df4:	1440000f 	bnez	v0,0xca401e34
ca401df8:	00000000 	nop
ca401dfc:	8fc20010 	lw	v0,16(s8)
ca401e00:	8c440000 	lw	a0,0(v0)
ca401e04:	3c0251eb 	lui	v0,0x51eb
ca401e08:	3442851f 	ori	v0,v0,0x851f
ca401e0c:	00820018 	mult	a0,v0
ca401e10:	00001010 	mfhi	v0
ca401e14:	000219c3 	sra	v1,v0,0x7
ca401e18:	000417c3 	sra	v0,a0,0x1f
ca401e1c:	00621823 	subu	v1,v1,v0
ca401e20:	24020190 	li	v0,400
ca401e24:	70621002 	mul	v0,v1,v0
ca401e28:	00821023 	subu	v0,a0,v0
ca401e2c:	14400008 	bnez	v0,0xca401e50
ca401e30:	00000000 	nop
ca401e34:	8fc30000 	lw	v1,0(s8)
ca401e38:	2402001c 	li	v0,28
ca401e3c:	14620004 	bne	v1,v0,0xca401e50
ca401e40:	00000000 	nop
ca401e44:	8fc20000 	lw	v0,0(s8)
ca401e48:	24420001 	addiu	v0,v0,1
ca401e4c:	afc20000 	sw	v0,0(s8)
ca401e50:	8fc40010 	lw	a0,16(s8)
ca401e54:	8fc20010 	lw	v0,16(s8)
ca401e58:	8c430008 	lw	v1,8(v0)
ca401e5c:	8fc20014 	lw	v0,20(s8)
ca401e60:	00621823 	subu	v1,v1,v0
ca401e64:	8fc20000 	lw	v0,0(s8)
ca401e68:	00621021 	addu	v0,v1,v0
ca401e6c:	ac820008 	sw	v0,8(a0)
ca401e70:	10000007 	b	0xca401e90
ca401e74:	00000000 	nop
ca401e78:	8fc40010 	lw	a0,16(s8)
ca401e7c:	8fc20010 	lw	v0,16(s8)
ca401e80:	8c430008 	lw	v1,8(v0)
ca401e84:	8fc20014 	lw	v0,20(s8)
ca401e88:	00621023 	subu	v0,v1,v0
ca401e8c:	ac820008 	sw	v0,8(a0)
ca401e90:	03c0e821 	move	sp,s8
ca401e94:	8fbe0008 	lw	s8,8(sp)
ca401e98:	27bd0010 	addiu	sp,sp,16
ca401e9c:	03e00008 	jr	ra
ca401ea0:	00000000 	nop
ca401ea4:	27bdffe8 	addiu	sp,sp,-24
ca401ea8:	afbf0014 	sw	ra,20(sp)
ca401eac:	afbe0010 	sw	s8,16(sp)
ca401eb0:	03a0f021 	move	s8,sp
ca401eb4:	afc40018 	sw	a0,24(s8)
ca401eb8:	8fc30018 	lw	v1,24(s8)
ca401ebc:	8fc20018 	lw	v0,24(s8)
ca401ec0:	8c42000c 	lw	v0,12(v0)
ca401ec4:	2442ffff 	addiu	v0,v0,-1
ca401ec8:	ac62000c 	sw	v0,12(v1)
ca401ecc:	8fc20018 	lw	v0,24(s8)
ca401ed0:	8c42000c 	lw	v0,12(v0)
ca401ed4:	04410022 	bgez	v0,0xca401f60
ca401ed8:	00000000 	nop
ca401edc:	8fc30018 	lw	v1,24(s8)
ca401ee0:	2402003b 	li	v0,59
ca401ee4:	ac62000c 	sw	v0,12(v1)
ca401ee8:	8fc30018 	lw	v1,24(s8)
ca401eec:	8fc20018 	lw	v0,24(s8)
ca401ef0:	8c420008 	lw	v0,8(v0)
ca401ef4:	2442ffff 	addiu	v0,v0,-1
ca401ef8:	ac620008 	sw	v0,8(v1)
ca401efc:	8fc20018 	lw	v0,24(s8)
ca401f00:	8c420008 	lw	v0,8(v0)
ca401f04:	04410016 	bgez	v0,0xca401f60
ca401f08:	00000000 	nop
ca401f0c:	8fc30018 	lw	v1,24(s8)
ca401f10:	2402003b 	li	v0,59
ca401f14:	ac620008 	sw	v0,8(v1)
ca401f18:	8fc30018 	lw	v1,24(s8)
ca401f1c:	8fc20018 	lw	v0,24(s8)
ca401f20:	8c420004 	lw	v0,4(v0)
ca401f24:	2442ffff 	addiu	v0,v0,-1
ca401f28:	ac620004 	sw	v0,4(v1)
ca401f2c:	8fc20018 	lw	v0,24(s8)
ca401f30:	8c420004 	lw	v0,4(v0)
ca401f34:	0441000a 	bgez	v0,0xca401f60
ca401f38:	00000000 	nop
ca401f3c:	8fc30018 	lw	v1,24(s8)
ca401f40:	24020017 	li	v0,23
ca401f44:	ac620004 	sw	v0,4(v1)
ca401f48:	8fc20018 	lw	v0,24(s8)
ca401f4c:	24420018 	addiu	v0,v0,24
ca401f50:	00402021 	move	a0,v0
ca401f54:	24050001 	li	a1,1
ca401f58:	0e900747 	jal	0xca401d1c
ca401f5c:	00000000 	nop
ca401f60:	03c0e821 	move	sp,s8
ca401f64:	8fbf0014 	lw	ra,20(sp)
ca401f68:	8fbe0010 	lw	s8,16(sp)
ca401f6c:	27bd0018 	addiu	sp,sp,24
ca401f70:	03e00008 	jr	ra
ca401f74:	00000000 	nop
ca401f78:	27bdffd0 	addiu	sp,sp,-48
ca401f7c:	afbf002c 	sw	ra,44(sp)
ca401f80:	afbe0028 	sw	s8,40(sp)
ca401f84:	03a0f021 	move	s8,sp
ca401f88:	afc40030 	sw	a0,48(s8)
ca401f8c:	afc00014 	sw	zero,20(s8)
ca401f90:	8fc20014 	lw	v0,20(s8)
ca401f94:	28420007 	slti	v0,v0,7
ca401f98:	10400020 	beqz	v0,0xca40201c
ca401f9c:	00000000 	nop
ca401fa0:	3c02ca40 	lui	v0,0xca40
ca401fa4:	8fc30014 	lw	v1,20(s8)
ca401fa8:	8c425124 	lw	v0,20772(v0)
ca401fac:	00622021 	addu	a0,v1,v0
ca401fb0:	3c029249 	lui	v0,0x9249
ca401fb4:	34422493 	ori	v0,v0,0x2493
ca401fb8:	00820018 	mult	a0,v0
ca401fbc:	00001010 	mfhi	v0
ca401fc0:	00441021 	addu	v0,v0,a0
ca401fc4:	00021883 	sra	v1,v0,0x2
ca401fc8:	000417c3 	sra	v0,a0,0x1f
ca401fcc:	00621823 	subu	v1,v1,v0
ca401fd0:	00601021 	move	v0,v1
ca401fd4:	000210c0 	sll	v0,v0,0x3
ca401fd8:	00431023 	subu	v0,v0,v1
ca401fdc:	00821023 	subu	v0,a0,v0
ca401fe0:	afc20010 	sw	v0,16(s8)
ca401fe4:	8fc30030 	lw	v1,48(s8)
ca401fe8:	8fc20010 	lw	v0,16(s8)
ca401fec:	00621021 	addu	v0,v1,v0
ca401ff0:	80430010 	lb	v1,16(v0)
ca401ff4:	24020001 	li	v0,1
ca401ff8:	14620003 	bne	v1,v0,0xca402008
ca401ffc:	00000000 	nop
ca402000:	10000006 	b	0xca40201c
ca402004:	00000000 	nop
ca402008:	8fc20014 	lw	v0,20(s8)
ca40200c:	24420001 	addiu	v0,v0,1
ca402010:	afc20014 	sw	v0,20(s8)
ca402014:	1000ffde 	b	0xca401f90
ca402018:	00000000 	nop
ca40201c:	8fc30014 	lw	v1,20(s8)
ca402020:	24020007 	li	v0,7
ca402024:	14620005 	bne	v1,v0,0xca40203c
ca402028:	00000000 	nop
ca40202c:	2402fffe 	li	v0,-2
ca402030:	afc20020 	sw	v0,32(s8)
ca402034:	1000002e 	b	0xca4020f0
ca402038:	00000000 	nop
ca40203c:	8fc20014 	lw	v0,20(s8)
ca402040:	14400014 	bnez	v0,0xca402094
ca402044:	00000000 	nop
ca402048:	3c02ca40 	lui	v0,0xca40
ca40204c:	24445118 	addiu	a0,v0,20760
ca402050:	0e90068f 	jal	0xca401a3c
ca402054:	00000000 	nop
ca402058:	afc20018 	sw	v0,24(s8)
ca40205c:	8fc20030 	lw	v0,48(s8)
ca402060:	24420004 	addiu	v0,v0,4
ca402064:	00402021 	move	a0,v0
ca402068:	0e90068f 	jal	0xca401a3c
ca40206c:	00000000 	nop
ca402070:	afc2001c 	sw	v0,28(s8)
ca402074:	8fc3001c 	lw	v1,28(s8)
ca402078:	8fc20018 	lw	v0,24(s8)
ca40207c:	0062102b 	sltu	v0,v1,v0
ca402080:	10400004 	beqz	v0,0xca402094
ca402084:	00000000 	nop
ca402088:	8fc20014 	lw	v0,20(s8)
ca40208c:	24420001 	addiu	v0,v0,1
ca402090:	afc20014 	sw	v0,20(s8)
ca402094:	8fc40030 	lw	a0,48(s8)
ca402098:	3c03ca40 	lui	v1,0xca40
ca40209c:	8c655104 	lw	a1,20740(v1)
ca4020a0:	24625104 	addiu	v0,v1,20740
ca4020a4:	8c460004 	lw	a2,4(v0)
ca4020a8:	24625104 	addiu	v0,v1,20740
ca4020ac:	8c470008 	lw	a3,8(v0)
ca4020b0:	24625104 	addiu	v0,v1,20740
ca4020b4:	8c48000c 	lw	t0,12(v0)
ca4020b8:	24625104 	addiu	v0,v1,20740
ca4020bc:	8c420010 	lw	v0,16(v0)
ca4020c0:	ac850018 	sw	a1,24(a0)
ca4020c4:	ac86001c 	sw	a2,28(a0)
ca4020c8:	ac870020 	sw	a3,32(a0)
ca4020cc:	ac880024 	sw	t0,36(a0)
ca4020d0:	ac820028 	sw	v0,40(a0)
ca4020d4:	8fc20030 	lw	v0,48(s8)
ca4020d8:	24420018 	addiu	v0,v0,24
ca4020dc:	00402021 	move	a0,v0
ca4020e0:	8fc50014 	lw	a1,20(s8)
ca4020e4:	0e9006a3 	jal	0xca401a8c
ca4020e8:	00000000 	nop
ca4020ec:	afc00020 	sw	zero,32(s8)
ca4020f0:	8fc20020 	lw	v0,32(s8)
ca4020f4:	03c0e821 	move	sp,s8
ca4020f8:	8fbf002c 	lw	ra,44(sp)
ca4020fc:	8fbe0028 	lw	s8,40(sp)
ca402100:	27bd0030 	addiu	sp,sp,48
ca402104:	03e00008 	jr	ra
ca402108:	00000000 	nop
ca40210c:	27bdffa8 	addiu	sp,sp,-88
ca402110:	afbf0050 	sw	ra,80(sp)
ca402114:	afbe004c 	sw	s8,76(sp)
ca402118:	afb00048 	sw	s0,72(sp)
ca40211c:	03a0f021 	move	s8,sp
ca402120:	3c03ca40 	lui	v1,0xca40
ca402124:	27c20018 	addiu	v0,s8,24
ca402128:	24440004 	addiu	a0,v0,4
ca40212c:	27c20018 	addiu	v0,s8,24
ca402130:	24420018 	addiu	v0,v0,24
ca402134:	8c635190 	lw	v1,20880(v1)
ca402138:	00402821 	move	a1,v0
ca40213c:	0060f809 	jalr	v1
ca402140:	00000000 	nop
ca402144:	27c20018 	addiu	v0,s8,24
ca402148:	00402021 	move	a0,v0
ca40214c:	0e900712 	jal	0xca401c48
ca402150:	00000000 	nop
ca402154:	3c03ca40 	lui	v1,0xca40
ca402158:	8fc20030 	lw	v0,48(s8)
ca40215c:	8fc40034 	lw	a0,52(s8)
ca402160:	8fc50038 	lw	a1,56(s8)
ca402164:	8fc6003c 	lw	a2,60(s8)
ca402168:	8fc70040 	lw	a3,64(s8)
ca40216c:	ac625104 	sw	v0,20740(v1)
ca402170:	24625104 	addiu	v0,v1,20740
ca402174:	ac440004 	sw	a0,4(v0)
ca402178:	24625104 	addiu	v0,v1,20740
ca40217c:	ac450008 	sw	a1,8(v0)
ca402180:	24625104 	addiu	v0,v1,20740
ca402184:	ac46000c 	sw	a2,12(v0)
ca402188:	24625104 	addiu	v0,v1,20740
ca40218c:	ac470010 	sw	a3,16(v0)
ca402190:	3c03ca40 	lui	v1,0xca40
ca402194:	8fc2001c 	lw	v0,28(s8)
ca402198:	8fc40020 	lw	a0,32(s8)
ca40219c:	8fc50024 	lw	a1,36(s8)
ca4021a0:	ac625118 	sw	v0,20760(v1)
ca4021a4:	24625118 	addiu	v0,v1,20760
ca4021a8:	ac440004 	sw	a0,4(v0)
ca4021ac:	24625118 	addiu	v0,v1,20760
ca4021b0:	ac450008 	sw	a1,8(v0)
ca4021b4:	3c03ca40 	lui	v1,0xca40
ca4021b8:	3c02ca40 	lui	v0,0xca40
ca4021bc:	24455104 	addiu	a1,v0,20740
ca4021c0:	3c02ca40 	lui	v0,0xca40
ca4021c4:	24425104 	addiu	v0,v0,20740
ca4021c8:	8c645104 	lw	a0,20740(v1)
ca4021cc:	8ca50004 	lw	a1,4(a1)
ca4021d0:	8c460008 	lw	a2,8(v0)
ca4021d4:	27c70010 	addiu	a3,s8,16
ca4021d8:	0e900665 	jal	0xca401994
ca4021dc:	00000000 	nop
ca4021e0:	3c10ca40 	lui	s0,0xca40
ca4021e4:	27c40010 	addiu	a0,s8,16
ca4021e8:	0e900465 	jal	0xca401194
ca4021ec:	00000000 	nop
ca4021f0:	00402021 	move	a0,v0
ca4021f4:	3c029249 	lui	v0,0x9249
ca4021f8:	34422493 	ori	v0,v0,0x2493
ca4021fc:	00820018 	mult	a0,v0
ca402200:	00001010 	mfhi	v0
ca402204:	00441021 	addu	v0,v0,a0
ca402208:	00021883 	sra	v1,v0,0x2
ca40220c:	000417c3 	sra	v0,a0,0x1f
ca402210:	00621823 	subu	v1,v1,v0
ca402214:	00601021 	move	v0,v1
ca402218:	000210c0 	sll	v0,v0,0x3
ca40221c:	00431023 	subu	v0,v0,v1
ca402220:	00821023 	subu	v0,a0,v0
ca402224:	ae025124 	sw	v0,20772(s0)
ca402228:	03c0e821 	move	sp,s8
ca40222c:	8fbf0050 	lw	ra,80(sp)
ca402230:	8fbe004c 	lw	s8,76(sp)
ca402234:	8fb00048 	lw	s0,72(sp)
ca402238:	27bd0058 	addiu	sp,sp,88
ca40223c:	03e00008 	jr	ra
ca402240:	00000000 	nop
ca402244:	27bdfff8 	addiu	sp,sp,-8
ca402248:	afbe0000 	sw	s8,0(sp)
ca40224c:	03a0f021 	move	s8,sp
ca402250:	afc40008 	sw	a0,8(s8)
ca402254:	8fc40008 	lw	a0,8(s8)
ca402258:	3c03ca40 	lui	v1,0xca40
ca40225c:	8c655104 	lw	a1,20740(v1)
ca402260:	24625104 	addiu	v0,v1,20740
ca402264:	8c460004 	lw	a2,4(v0)
ca402268:	24625104 	addiu	v0,v1,20740
ca40226c:	8c470008 	lw	a3,8(v0)
ca402270:	24625104 	addiu	v0,v1,20740
ca402274:	8c48000c 	lw	t0,12(v0)
ca402278:	24625104 	addiu	v0,v1,20740
ca40227c:	8c420010 	lw	v0,16(v0)
ca402280:	ac850018 	sw	a1,24(a0)
ca402284:	ac86001c 	sw	a2,28(a0)
ca402288:	ac870020 	sw	a3,32(a0)
ca40228c:	ac880024 	sw	t0,36(a0)
ca402290:	ac820028 	sw	v0,40(a0)
ca402294:	8fc40008 	lw	a0,8(s8)
ca402298:	3c02ca40 	lui	v0,0xca40
ca40229c:	8c455118 	lw	a1,20760(v0)
ca4022a0:	24435118 	addiu	v1,v0,20760
ca4022a4:	8c630004 	lw	v1,4(v1)
ca4022a8:	24425118 	addiu	v0,v0,20760
ca4022ac:	8c420008 	lw	v0,8(v0)
ca4022b0:	ac850004 	sw	a1,4(a0)
ca4022b4:	ac830008 	sw	v1,8(a0)
ca4022b8:	ac82000c 	sw	v0,12(a0)
ca4022bc:	03c0e821 	move	sp,s8
ca4022c0:	8fbe0000 	lw	s8,0(sp)
ca4022c4:	27bd0008 	addiu	sp,sp,8
ca4022c8:	03e00008 	jr	ra
ca4022cc:	00000000 	nop
ca4022d0:	27bdffd0 	addiu	sp,sp,-48
ca4022d4:	afbf002c 	sw	ra,44(sp)
ca4022d8:	afbe0028 	sw	s8,40(sp)
ca4022dc:	03a0f021 	move	s8,sp
ca4022e0:	afc40030 	sw	a0,48(s8)
ca4022e4:	afc50034 	sw	a1,52(s8)
ca4022e8:	8fc20030 	lw	v0,48(s8)
ca4022ec:	24420018 	addiu	v0,v0,24
ca4022f0:	00402021 	move	a0,v0
ca4022f4:	0e90067b 	jal	0xca4019ec
ca4022f8:	00000000 	nop
ca4022fc:	afc20010 	sw	v0,16(s8)
ca402300:	8fc20034 	lw	v0,52(s8)
ca402304:	24420018 	addiu	v0,v0,24
ca402308:	00402021 	move	a0,v0
ca40230c:	0e90067b 	jal	0xca4019ec
ca402310:	00000000 	nop
ca402314:	afc20014 	sw	v0,20(s8)
ca402318:	8fc30010 	lw	v1,16(s8)
ca40231c:	8fc20014 	lw	v0,20(s8)
ca402320:	0062102b 	sltu	v0,v1,v0
ca402324:	10400005 	beqz	v0,0xca40233c
ca402328:	00000000 	nop
ca40232c:	2402ffff 	li	v0,-1
ca402330:	afc20020 	sw	v0,32(s8)
ca402334:	10000029 	b	0xca4023dc
ca402338:	00000000 	nop
ca40233c:	8fc20010 	lw	v0,16(s8)
ca402340:	8fc30014 	lw	v1,20(s8)
ca402344:	0062102b 	sltu	v0,v1,v0
ca402348:	10400005 	beqz	v0,0xca402360
ca40234c:	00000000 	nop
ca402350:	24020001 	li	v0,1
ca402354:	afc20020 	sw	v0,32(s8)
ca402358:	10000020 	b	0xca4023dc
ca40235c:	00000000 	nop
ca402360:	8fc20030 	lw	v0,48(s8)
ca402364:	24420004 	addiu	v0,v0,4
ca402368:	00402021 	move	a0,v0
ca40236c:	0e90068f 	jal	0xca401a3c
ca402370:	00000000 	nop
ca402374:	afc20018 	sw	v0,24(s8)
ca402378:	8fc20034 	lw	v0,52(s8)
ca40237c:	24420004 	addiu	v0,v0,4
ca402380:	00402021 	move	a0,v0
ca402384:	0e90068f 	jal	0xca401a3c
ca402388:	00000000 	nop
ca40238c:	afc2001c 	sw	v0,28(s8)
ca402390:	8fc30018 	lw	v1,24(s8)
ca402394:	8fc2001c 	lw	v0,28(s8)
ca402398:	0062102b 	sltu	v0,v1,v0
ca40239c:	10400005 	beqz	v0,0xca4023b4
ca4023a0:	00000000 	nop
ca4023a4:	2402ffff 	li	v0,-1
ca4023a8:	afc20020 	sw	v0,32(s8)
ca4023ac:	1000000b 	b	0xca4023dc
ca4023b0:	00000000 	nop
ca4023b4:	8fc20018 	lw	v0,24(s8)
ca4023b8:	8fc3001c 	lw	v1,28(s8)
ca4023bc:	0062102b 	sltu	v0,v1,v0
ca4023c0:	10400005 	beqz	v0,0xca4023d8
ca4023c4:	00000000 	nop
ca4023c8:	24020001 	li	v0,1
ca4023cc:	afc20020 	sw	v0,32(s8)
ca4023d0:	10000002 	b	0xca4023dc
ca4023d4:	00000000 	nop
ca4023d8:	afc00020 	sw	zero,32(s8)
ca4023dc:	8fc20020 	lw	v0,32(s8)
ca4023e0:	03c0e821 	move	sp,s8
ca4023e4:	8fbf002c 	lw	ra,44(sp)
ca4023e8:	8fbe0028 	lw	s8,40(sp)
ca4023ec:	27bd0030 	addiu	sp,sp,48
ca4023f0:	03e00008 	jr	ra
ca4023f4:	00000000 	nop
ca4023f8:	27bdfff0 	addiu	sp,sp,-16
ca4023fc:	afbe0008 	sw	s8,8(sp)
ca402400:	03a0f021 	move	s8,sp
ca402404:	afc40010 	sw	a0,16(s8)
ca402408:	afc50014 	sw	a1,20(s8)
ca40240c:	afc00004 	sw	zero,4(s8)
ca402410:	afc00000 	sw	zero,0(s8)
ca402414:	8fc20000 	lw	v0,0(s8)
ca402418:	8fc30014 	lw	v1,20(s8)
ca40241c:	0043102a 	slt	v0,v0,v1
ca402420:	1040000e 	beqz	v0,0xca40245c
ca402424:	00000000 	nop
ca402428:	8fc20010 	lw	v0,16(s8)
ca40242c:	8fc30004 	lw	v1,4(s8)
ca402430:	8c420000 	lw	v0,0(v0)
ca402434:	00621021 	addu	v0,v1,v0
ca402438:	afc20004 	sw	v0,4(s8)
ca40243c:	8fc20010 	lw	v0,16(s8)
ca402440:	24420004 	addiu	v0,v0,4
ca402444:	afc20010 	sw	v0,16(s8)
ca402448:	8fc20000 	lw	v0,0(s8)
ca40244c:	24420001 	addiu	v0,v0,1
ca402450:	afc20000 	sw	v0,0(s8)
ca402454:	1000ffef 	b	0xca402414
ca402458:	00000000 	nop
ca40245c:	8fc20004 	lw	v0,4(s8)
ca402460:	03c0e821 	move	sp,s8
ca402464:	8fbe0008 	lw	s8,8(sp)
ca402468:	27bd0010 	addiu	sp,sp,16
ca40246c:	03e00008 	jr	ra
ca402470:	00000000 	nop
ca402474:	27bdffb0 	addiu	sp,sp,-80
ca402478:	afbf004c 	sw	ra,76(sp)
ca40247c:	afbe0048 	sw	s8,72(sp)
ca402480:	03a0f021 	move	s8,sp
ca402484:	27c40010 	addiu	a0,s8,16
ca402488:	00002821 	move	a1,zero
ca40248c:	24060018 	li	a2,24
ca402490:	0e90113c 	jal	0xca4044f0 <memset>
ca402494:	00000000 	nop
ca402498:	afc00038 	sw	zero,56(s8)
ca40249c:	afc0003c 	sw	zero,60(s8)
ca4024a0:	afc00040 	sw	zero,64(s8)
ca4024a4:	27c20038 	addiu	v0,s8,56
ca4024a8:	00402021 	move	a0,v0
ca4024ac:	0e900e61 	jal	0xca403984
ca4024b0:	00000000 	nop
ca4024b4:	00401821 	move	v1,v0
ca4024b8:	2402fffe 	li	v0,-2
ca4024bc:	14620003 	bne	v1,v0,0xca4024cc
ca4024c0:	00000000 	nop
ca4024c4:	1000001d 	b	0xca40253c
ca4024c8:	00000000 	nop
ca4024cc:	8fc40038 	lw	a0,56(s8)
ca4024d0:	24050010 	li	a1,16
ca4024d4:	0e9008fe 	jal	0xca4023f8
ca4024d8:	00000000 	nop
ca4024dc:	00401821 	move	v1,v0
ca4024e0:	8fc20040 	lw	v0,64(s8)
ca4024e4:	00431021 	addu	v0,v0,v1
ca4024e8:	afc20040 	sw	v0,64(s8)
ca4024ec:	8fc20038 	lw	v0,56(s8)
ca4024f0:	afc20010 	sw	v0,16(s8)
ca4024f4:	8fc2003c 	lw	v0,60(s8)
ca4024f8:	00021180 	sll	v0,v0,0x6
ca4024fc:	24420614 	addiu	v0,v0,1556
ca402500:	afc20014 	sw	v0,20(s8)
ca402504:	24020040 	li	v0,64
ca402508:	afc20018 	sw	v0,24(s8)
ca40250c:	24020009 	li	v0,9
ca402510:	afc2001c 	sw	v0,28(s8)
ca402514:	3c02ca40 	lui	v0,0xca40
ca402518:	8c425198 	lw	v0,20888(v0)
ca40251c:	27c40010 	addiu	a0,s8,16
ca402520:	0040f809 	jalr	v0
ca402524:	00000000 	nop
ca402528:	8fc2003c 	lw	v0,60(s8)
ca40252c:	24420001 	addiu	v0,v0,1
ca402530:	afc2003c 	sw	v0,60(s8)
ca402534:	1000ffdb 	b	0xca4024a4
ca402538:	00000000 	nop
ca40253c:	3c02414c 	lui	v0,0x414c
ca402540:	34424152 	ori	v0,v0,0x4152
ca402544:	afc20028 	sw	v0,40(s8)
ca402548:	8fc2003c 	lw	v0,60(s8)
ca40254c:	afc2002c 	sw	v0,44(s8)
ca402550:	8fc3002c 	lw	v1,44(s8)
ca402554:	3c0200ca 	lui	v0,0xca
ca402558:	34421d48 	ori	v0,v0,0x1d48
ca40255c:	00621021 	addu	v0,v1,v0
ca402560:	afc20030 	sw	v0,48(s8)
ca402564:	8fc20040 	lw	v0,64(s8)
ca402568:	afc20034 	sw	v0,52(s8)
ca40256c:	27c20028 	addiu	v0,s8,40
ca402570:	afc20010 	sw	v0,16(s8)
ca402574:	24020604 	li	v0,1540
ca402578:	afc20014 	sw	v0,20(s8)
ca40257c:	24020010 	li	v0,16
ca402580:	afc20018 	sw	v0,24(s8)
ca402584:	24020009 	li	v0,9
ca402588:	afc2001c 	sw	v0,28(s8)
ca40258c:	3c02ca40 	lui	v0,0xca40
ca402590:	8c425198 	lw	v0,20888(v0)
ca402594:	27c40010 	addiu	a0,s8,16
ca402598:	0040f809 	jalr	v0
ca40259c:	00000000 	nop
ca4025a0:	00001021 	move	v0,zero
ca4025a4:	03c0e821 	move	sp,s8
ca4025a8:	8fbf004c 	lw	ra,76(sp)
ca4025ac:	8fbe0048 	lw	s8,72(sp)
ca4025b0:	27bd0050 	addiu	sp,sp,80
ca4025b4:	03e00008 	jr	ra
ca4025b8:	00000000 	nop
ca4025bc:	27bdffa0 	addiu	sp,sp,-96
ca4025c0:	afbf005c 	sw	ra,92(sp)
ca4025c4:	afbe0058 	sw	s8,88(sp)
ca4025c8:	03a0f021 	move	s8,sp
ca4025cc:	afc00010 	sw	zero,16(s8)
ca4025d0:	27c20018 	addiu	v0,s8,24
ca4025d4:	00402021 	move	a0,v0
ca4025d8:	00002821 	move	a1,zero
ca4025dc:	24060018 	li	a2,24
ca4025e0:	0e90113c 	jal	0xca4044f0 <memset>
ca4025e4:	00000000 	nop
ca4025e8:	27c20038 	addiu	v0,s8,56
ca4025ec:	afc20018 	sw	v0,24(s8)
ca4025f0:	24020604 	li	v0,1540
ca4025f4:	afc2001c 	sw	v0,28(s8)
ca4025f8:	24020010 	li	v0,16
ca4025fc:	afc20020 	sw	v0,32(s8)
ca402600:	24020009 	li	v0,9
ca402604:	afc20024 	sw	v0,36(s8)
ca402608:	3c02ca40 	lui	v0,0xca40
ca40260c:	27c30018 	addiu	v1,s8,24
ca402610:	8c425194 	lw	v0,20884(v0)
ca402614:	00602021 	move	a0,v1
ca402618:	0040f809 	jalr	v0
ca40261c:	00000000 	nop
ca402620:	8fc30038 	lw	v1,56(s8)
ca402624:	3c02414c 	lui	v0,0x414c
ca402628:	34424152 	ori	v0,v0,0x4152
ca40262c:	1462000a 	bne	v1,v0,0xca402658
ca402630:	00000000 	nop
ca402634:	8fc3003c 	lw	v1,60(s8)
ca402638:	3c0200ca 	lui	v0,0xca
ca40263c:	34421d48 	ori	v0,v0,0x1d48
ca402640:	00621821 	addu	v1,v1,v0
ca402644:	8fc20040 	lw	v0,64(s8)
ca402648:	14620003 	bne	v1,v0,0xca402658
ca40264c:	00000000 	nop
ca402650:	10000005 	b	0xca402668
ca402654:	00000000 	nop
ca402658:	2402ffff 	li	v0,-1
ca40265c:	afc20050 	sw	v0,80(s8)
ca402660:	1000004e 	b	0xca40279c
ca402664:	00000000 	nop
ca402668:	afc0004c 	sw	zero,76(s8)
ca40266c:	8fc2003c 	lw	v0,60(s8)
ca402670:	2442ffff 	addiu	v0,v0,-1
ca402674:	afc20048 	sw	v0,72(s8)
ca402678:	8fc20048 	lw	v0,72(s8)
ca40267c:	0440002f 	bltz	v0,0xca40273c
ca402680:	00000000 	nop
ca402684:	24040040 	li	a0,64
ca402688:	0e90112a 	jal	0xca4044a8 <malloc>
ca40268c:	00000000 	nop
ca402690:	afc20030 	sw	v0,48(s8)
ca402694:	8fc20030 	lw	v0,48(s8)
ca402698:	14400005 	bnez	v0,0xca4026b0
ca40269c:	00000000 	nop
ca4026a0:	2402fff4 	li	v0,-12
ca4026a4:	afc20010 	sw	v0,16(s8)
ca4026a8:	10000024 	b	0xca40273c
ca4026ac:	00000000 	nop
ca4026b0:	8fc20030 	lw	v0,48(s8)
ca4026b4:	afc20018 	sw	v0,24(s8)
ca4026b8:	8fc20048 	lw	v0,72(s8)
ca4026bc:	00021180 	sll	v0,v0,0x6
ca4026c0:	24420614 	addiu	v0,v0,1556
ca4026c4:	afc2001c 	sw	v0,28(s8)
ca4026c8:	24020040 	li	v0,64
ca4026cc:	afc20020 	sw	v0,32(s8)
ca4026d0:	24020009 	li	v0,9
ca4026d4:	afc20024 	sw	v0,36(s8)
ca4026d8:	3c02ca40 	lui	v0,0xca40
ca4026dc:	27c30018 	addiu	v1,s8,24
ca4026e0:	8c425194 	lw	v0,20884(v0)
ca4026e4:	00602021 	move	a0,v1
ca4026e8:	0040f809 	jalr	v0
ca4026ec:	00000000 	nop
ca4026f0:	8fc40030 	lw	a0,48(s8)
ca4026f4:	24050010 	li	a1,16
ca4026f8:	0e9008fe 	jal	0xca4023f8
ca4026fc:	00000000 	nop
ca402700:	00401821 	move	v1,v0
ca402704:	8fc2004c 	lw	v0,76(s8)
ca402708:	00431021 	addu	v0,v0,v1
ca40270c:	afc2004c 	sw	v0,76(s8)
ca402710:	8fc40030 	lw	a0,48(s8)
ca402714:	0e900e40 	jal	0xca403900
ca402718:	00000000 	nop
ca40271c:	8fc40030 	lw	a0,48(s8)
ca402720:	0e900bc5 	jal	0xca402f14
ca402724:	00000000 	nop
ca402728:	8fc20048 	lw	v0,72(s8)
ca40272c:	2442ffff 	addiu	v0,v0,-1
ca402730:	afc20048 	sw	v0,72(s8)
ca402734:	1000ffd0 	b	0xca402678
ca402738:	00000000 	nop
ca40273c:	8fc20010 	lw	v0,16(s8)
ca402740:	10400009 	beqz	v0,0xca402768
ca402744:	00000000 	nop
ca402748:	0e900e83 	jal	0xca403a0c
ca40274c:	00000000 	nop
ca402750:	0e900d65 	jal	0xca403594
ca402754:	00000000 	nop
ca402758:	8fc20010 	lw	v0,16(s8)
ca40275c:	afc20050 	sw	v0,80(s8)
ca402760:	1000000e 	b	0xca40279c
ca402764:	00000000 	nop
ca402768:	8fc30044 	lw	v1,68(s8)
ca40276c:	8fc2004c 	lw	v0,76(s8)
ca402770:	10620009 	beq	v1,v0,0xca402798
ca402774:	00000000 	nop
ca402778:	0e900e83 	jal	0xca403a0c
ca40277c:	00000000 	nop
ca402780:	0e900d65 	jal	0xca403594
ca402784:	00000000 	nop
ca402788:	2402fffb 	li	v0,-5
ca40278c:	afc20050 	sw	v0,80(s8)
ca402790:	10000002 	b	0xca40279c
ca402794:	00000000 	nop
ca402798:	afc00050 	sw	zero,80(s8)
ca40279c:	8fc20050 	lw	v0,80(s8)
ca4027a0:	03c0e821 	move	sp,s8
ca4027a4:	8fbf005c 	lw	ra,92(sp)
ca4027a8:	8fbe0058 	lw	s8,88(sp)
ca4027ac:	27bd0060 	addiu	sp,sp,96
ca4027b0:	03e00008 	jr	ra
ca4027b4:	00000000 	nop
ca4027b8:	27bdffe0 	addiu	sp,sp,-32
ca4027bc:	afbf0018 	sw	ra,24(sp)
ca4027c0:	afbe0014 	sw	s8,20(sp)
ca4027c4:	afb00010 	sw	s0,16(sp)
ca4027c8:	03a0f021 	move	s8,sp
ca4027cc:	afc40020 	sw	a0,32(s8)
ca4027d0:	8fd00020 	lw	s0,32(s8)
ca4027d4:	0e9001a9 	jal	0xca4006a4
ca4027d8:	00000000 	nop
ca4027dc:	ae020008 	sw	v0,8(s0)
ca4027e0:	0e9001b3 	jal	0xca4006cc
ca4027e4:	00000000 	nop
ca4027e8:	8fc20020 	lw	v0,32(s8)
ca4027ec:	8fc30020 	lw	v1,32(s8)
ca4027f0:	8c440000 	lw	a0,0(v0)
ca4027f4:	8c650004 	lw	a1,4(v1)
ca4027f8:	0e900e07 	jal	0xca40381c
ca4027fc:	00000000 	nop
ca402800:	3c02ca40 	lui	v0,0xca40
ca402804:	8c42519c 	lw	v0,20892(v0)
ca402808:	3c041000 	lui	a0,0x1000
ca40280c:	0040f809 	jalr	v0
ca402810:	00000000 	nop
ca402814:	3c02ca40 	lui	v0,0xca40
ca402818:	244447ac 	addiu	a0,v0,18348
ca40281c:	0e901150 	jal	0xca404540 <printk>
ca402820:	00000000 	nop
ca402824:	03c0e821 	move	sp,s8
ca402828:	8fbf0018 	lw	ra,24(sp)
ca40282c:	8fbe0014 	lw	s8,20(sp)
ca402830:	8fb00010 	lw	s0,16(sp)
ca402834:	27bd0020 	addiu	sp,sp,32
ca402838:	03e00008 	jr	ra
ca40283c:	00000000 	nop
ca402840:	27bdff80 	addiu	sp,sp,-128
ca402844:	afbf007c 	sw	ra,124(sp)
ca402848:	afbe0078 	sw	s8,120(sp)
ca40284c:	03a0f021 	move	s8,sp
ca402850:	27c40010 	addiu	a0,s8,16
ca402854:	0e90025f 	jal	0xca40097c
ca402858:	00000000 	nop
ca40285c:	10400005 	beqz	v0,0xca402874
ca402860:	00000000 	nop
ca402864:	2402ffff 	li	v0,-1
ca402868:	afc20070 	sw	v0,112(s8)
ca40286c:	10000040 	b	0xca402970
ca402870:	00000000 	nop
ca402874:	0e900843 	jal	0xca40210c
ca402878:	00000000 	nop
ca40287c:	27c20040 	addiu	v0,s8,64
ca402880:	00402021 	move	a0,v0
ca402884:	0e900891 	jal	0xca402244
ca402888:	00000000 	nop
ca40288c:	27c20040 	addiu	v0,s8,64
ca402890:	27c40010 	addiu	a0,s8,16
ca402894:	00402821 	move	a1,v0
ca402898:	3c02ca40 	lui	v0,0xca40
ca40289c:	244627b8 	addiu	a2,v0,10168
ca4028a0:	0e9010d3 	jal	0xca40434c
ca4028a4:	00000000 	nop
ca4028a8:	3c02b001 	lui	v0,0xb001
ca4028ac:	34448010 	ori	a0,v0,0x8010
ca4028b0:	0e900a70 	jal	0xca4029c0
ca4028b4:	00000000 	nop
ca4028b8:	00401821 	move	v1,v0
ca4028bc:	2402fffa 	li	v0,-6
ca4028c0:	00621024 	and	v0,v1,v0
ca4028c4:	00402021 	move	a0,v0
ca4028c8:	3c02b001 	lui	v0,0xb001
ca4028cc:	34458010 	ori	a1,v0,0x8010
ca4028d0:	0e900a63 	jal	0xca40298c
ca4028d4:	00000000 	nop
ca4028d8:	27c20040 	addiu	v0,s8,64
ca4028dc:	00402021 	move	a0,v0
ca4028e0:	0e901087 	jal	0xca40421c
ca4028e4:	00000000 	nop
ca4028e8:	14400010 	bnez	v0,0xca40292c
ca4028ec:	00000000 	nop
ca4028f0:	3c02b001 	lui	v0,0xb001
ca4028f4:	34448010 	ori	a0,v0,0x8010
ca4028f8:	0e900a70 	jal	0xca4029c0
ca4028fc:	00000000 	nop
ca402900:	00401821 	move	v1,v0
ca402904:	2402fffe 	li	v0,-2
ca402908:	00621024 	and	v0,v1,v0
ca40290c:	34420004 	ori	v0,v0,0x4
ca402910:	00402021 	move	a0,v0
ca402914:	3c02b001 	lui	v0,0xb001
ca402918:	34458010 	ori	a1,v0,0x8010
ca40291c:	0e900a63 	jal	0xca40298c
ca402920:	00000000 	nop
ca402924:	10000011 	b	0xca40296c
ca402928:	00000000 	nop
ca40292c:	24020833 	li	v0,2099
ca402930:	afc20058 	sw	v0,88(s8)
ca402934:	2402000c 	li	v0,12
ca402938:	afc2005c 	sw	v0,92(s8)
ca40293c:	2402001f 	li	v0,31
ca402940:	afc20060 	sw	v0,96(s8)
ca402944:	24020017 	li	v0,23
ca402948:	afc20044 	sw	v0,68(s8)
ca40294c:	2402003b 	li	v0,59
ca402950:	afc20048 	sw	v0,72(s8)
ca402954:	2402003b 	li	v0,59
ca402958:	afc2004c 	sw	v0,76(s8)
ca40295c:	27c20040 	addiu	v0,s8,64
ca402960:	00402021 	move	a0,v0
ca402964:	0e90027f 	jal	0xca4009fc
ca402968:	00000000 	nop
ca40296c:	afc00070 	sw	zero,112(s8)
ca402970:	8fc20070 	lw	v0,112(s8)
ca402974:	03c0e821 	move	sp,s8
ca402978:	8fbf007c 	lw	ra,124(sp)
ca40297c:	8fbe0078 	lw	s8,120(sp)
ca402980:	27bd0080 	addiu	sp,sp,128
ca402984:	03e00008 	jr	ra
ca402988:	00000000 	nop
ca40298c:	27bdfff8 	addiu	sp,sp,-8
ca402990:	afbe0000 	sw	s8,0(sp)
ca402994:	03a0f021 	move	s8,sp
ca402998:	afc40008 	sw	a0,8(s8)
ca40299c:	afc5000c 	sw	a1,12(s8)
ca4029a0:	8fc3000c 	lw	v1,12(s8)
ca4029a4:	8fc20008 	lw	v0,8(s8)
ca4029a8:	ac620000 	sw	v0,0(v1)
ca4029ac:	03c0e821 	move	sp,s8
ca4029b0:	8fbe0000 	lw	s8,0(sp)
ca4029b4:	27bd0008 	addiu	sp,sp,8
ca4029b8:	03e00008 	jr	ra
ca4029bc:	00000000 	nop
ca4029c0:	27bdfff8 	addiu	sp,sp,-8
ca4029c4:	afbe0000 	sw	s8,0(sp)
ca4029c8:	03a0f021 	move	s8,sp
ca4029cc:	afc40008 	sw	a0,8(s8)
ca4029d0:	8fc20008 	lw	v0,8(s8)
ca4029d4:	8c420000 	lw	v0,0(v0)
ca4029d8:	03c0e821 	move	sp,s8
ca4029dc:	8fbe0000 	lw	s8,0(sp)
ca4029e0:	27bd0008 	addiu	sp,sp,8
ca4029e4:	03e00008 	jr	ra
ca4029e8:	00000000 	nop
ca4029ec:	27bdffb0 	addiu	sp,sp,-80
ca4029f0:	afbf004c 	sw	ra,76(sp)
ca4029f4:	afbe0048 	sw	s8,72(sp)
ca4029f8:	03a0f021 	move	s8,sp
ca4029fc:	3c02b001 	lui	v0,0xb001
ca402a00:	34448010 	ori	a0,v0,0x8010
ca402a04:	0e900a70 	jal	0xca4029c0
ca402a08:	00000000 	nop
ca402a0c:	00401821 	move	v1,v0
ca402a10:	2402fffe 	li	v0,-2
ca402a14:	00621024 	and	v0,v1,v0
ca402a18:	34420004 	ori	v0,v0,0x4
ca402a1c:	00402021 	move	a0,v0
ca402a20:	3c02b001 	lui	v0,0xb001
ca402a24:	34458010 	ori	a1,v0,0x8010
ca402a28:	0e900a63 	jal	0xca40298c
ca402a2c:	00000000 	nop
ca402a30:	27c40010 	addiu	a0,s8,16
ca402a34:	0e90025f 	jal	0xca40097c
ca402a38:	00000000 	nop
ca402a3c:	27c40010 	addiu	a0,s8,16
ca402a40:	0e9007a9 	jal	0xca401ea4
ca402a44:	00000000 	nop
ca402a48:	27c40010 	addiu	a0,s8,16
ca402a4c:	0e9007a9 	jal	0xca401ea4
ca402a50:	00000000 	nop
ca402a54:	27c40010 	addiu	a0,s8,16
ca402a58:	0e9007a9 	jal	0xca401ea4
ca402a5c:	00000000 	nop
ca402a60:	27c20040 	addiu	v0,s8,64
ca402a64:	27c40010 	addiu	a0,s8,16
ca402a68:	00402821 	move	a1,v0
ca402a6c:	0e900f04 	jal	0xca403c10
ca402a70:	00000000 	nop
ca402a74:	10400014 	beqz	v0,0xca402ac8
ca402a78:	00000000 	nop
ca402a7c:	0e90043b 	jal	0xca4010ec
ca402a80:	00000000 	nop
ca402a84:	1040000d 	beqz	v0,0xca402abc
ca402a88:	00000000 	nop
ca402a8c:	3c02b001 	lui	v0,0xb001
ca402a90:	34448010 	ori	a0,v0,0x8010
ca402a94:	0e900a70 	jal	0xca4029c0
ca402a98:	00000000 	nop
ca402a9c:	00401821 	move	v1,v0
ca402aa0:	2402fffa 	li	v0,-6
ca402aa4:	00621024 	and	v0,v1,v0
ca402aa8:	00402021 	move	a0,v0
ca402aac:	3c02b001 	lui	v0,0xb001
ca402ab0:	34458010 	ori	a1,v0,0x8010
ca402ab4:	0e900a63 	jal	0xca40298c
ca402ab8:	00000000 	nop
ca402abc:	afc00044 	sw	zero,68(s8)
ca402ac0:	10000004 	b	0xca402ad4
ca402ac4:	00000000 	nop
ca402ac8:	0e900a10 	jal	0xca402840
ca402acc:	00000000 	nop
ca402ad0:	afc20044 	sw	v0,68(s8)
ca402ad4:	8fc20044 	lw	v0,68(s8)
ca402ad8:	03c0e821 	move	sp,s8
ca402adc:	8fbf004c 	lw	ra,76(sp)
ca402ae0:	8fbe0048 	lw	s8,72(sp)
ca402ae4:	27bd0050 	addiu	sp,sp,80
ca402ae8:	03e00008 	jr	ra
ca402aec:	00000000 	nop
ca402af0:	27bdff70 	addiu	sp,sp,-144
ca402af4:	afbf008c 	sw	ra,140(sp)
ca402af8:	afbe0088 	sw	s8,136(sp)
ca402afc:	03a0f021 	move	s8,sp
ca402b00:	afc0007c 	sw	zero,124(s8)
ca402b04:	27c20018 	addiu	v0,s8,24
ca402b08:	00402021 	move	a0,v0
ca402b0c:	0e90025f 	jal	0xca40097c
ca402b10:	00000000 	nop
ca402b14:	14400024 	bnez	v0,0xca402ba8
ca402b18:	00000000 	nop
ca402b1c:	27c20018 	addiu	v0,s8,24
ca402b20:	27c30078 	addiu	v1,s8,120
ca402b24:	27c6007c 	addiu	a2,s8,124
ca402b28:	00402021 	move	a0,v0
ca402b2c:	00602821 	move	a1,v1
ca402b30:	0e900f72 	jal	0xca403dc8
ca402b34:	00000000 	nop
ca402b38:	afc20010 	sw	v0,16(s8)
ca402b3c:	8fc30010 	lw	v1,16(s8)
ca402b40:	2402fff5 	li	v0,-11
ca402b44:	10620004 	beq	v1,v0,0xca402b58
ca402b48:	00000000 	nop
ca402b4c:	8fc20010 	lw	v0,16(s8)
ca402b50:	14400015 	bnez	v0,0xca402ba8
ca402b54:	00000000 	nop
ca402b58:	3c03ca40 	lui	v1,0xca40
ca402b5c:	27c20048 	addiu	v0,s8,72
ca402b60:	24440004 	addiu	a0,v0,4
ca402b64:	27c20048 	addiu	v0,s8,72
ca402b68:	24420018 	addiu	v0,v0,24
ca402b6c:	8c635190 	lw	v1,20880(v1)
ca402b70:	00402821 	move	a1,v0
ca402b74:	0060f809 	jalr	v1
ca402b78:	00000000 	nop
ca402b7c:	27c20018 	addiu	v0,s8,24
ca402b80:	27c30048 	addiu	v1,s8,72
ca402b84:	00402021 	move	a0,v0
ca402b88:	00602821 	move	a1,v1
ca402b8c:	0e9008b4 	jal	0xca4022d0
ca402b90:	00000000 	nop
ca402b94:	04400004 	bltz	v0,0xca402ba8
ca402b98:	00000000 	nop
ca402b9c:	afc00080 	sw	zero,128(s8)
ca402ba0:	1000000f 	b	0xca402be0
ca402ba4:	00000000 	nop
ca402ba8:	3c02b001 	lui	v0,0xb001
ca402bac:	34448010 	ori	a0,v0,0x8010
ca402bb0:	0e900a70 	jal	0xca4029c0
ca402bb4:	00000000 	nop
ca402bb8:	00401821 	move	v1,v0
ca402bbc:	2402fffa 	li	v0,-6
ca402bc0:	00621024 	and	v0,v1,v0
ca402bc4:	00402021 	move	a0,v0
ca402bc8:	3c02b001 	lui	v0,0xb001
ca402bcc:	34458010 	ori	a1,v0,0x8010
ca402bd0:	0e900a63 	jal	0xca40298c
ca402bd4:	00000000 	nop
ca402bd8:	2402ffff 	li	v0,-1
ca402bdc:	afc20080 	sw	v0,128(s8)
ca402be0:	8fc20080 	lw	v0,128(s8)
ca402be4:	03c0e821 	move	sp,s8
ca402be8:	8fbf008c 	lw	ra,140(sp)
ca402bec:	8fbe0088 	lw	s8,136(sp)
ca402bf0:	27bd0090 	addiu	sp,sp,144
ca402bf4:	03e00008 	jr	ra
ca402bf8:	00000000 	nop

ca402bfc <alarm_irq>:
ca402bfc:	27bdffe0 	addiu	sp,sp,-32
ca402c00:	afbf001c 	sw	ra,28(sp)
ca402c04:	afbe0018 	sw	s8,24(sp)
ca402c08:	03a0f021 	move	s8,sp
ca402c0c:	afc40020 	sw	a0,32(s8)
ca402c10:	afc50024 	sw	a1,36(s8)
ca402c14:	afc60028 	sw	a2,40(s8)
ca402c18:	3c02b001 	lui	v0,0xb001
ca402c1c:	34448010 	ori	a0,v0,0x8010
ca402c20:	0e900a70 	jal	0xca4029c0
ca402c24:	00000000 	nop
ca402c28:	30420001 	andi	v0,v0,0x1
ca402c2c:	14400004 	bnez	v0,0xca402c40
ca402c30:	00000000 	nop
ca402c34:	afc00010 	sw	zero,16(s8)
ca402c38:	10000012 	b	0xca402c84
ca402c3c:	00000000 	nop
ca402c40:	3c02ca40 	lui	v0,0xca40
ca402c44:	244447bc 	addiu	a0,v0,18364
ca402c48:	0e901150 	jal	0xca404540 <printk>
ca402c4c:	00000000 	nop
ca402c50:	0e900a10 	jal	0xca402840
ca402c54:	00000000 	nop
ca402c58:	3c02b001 	lui	v0,0xb001
ca402c5c:	34448010 	ori	a0,v0,0x8010
ca402c60:	0e900a70 	jal	0xca4029c0
ca402c64:	00000000 	nop
ca402c68:	00402021 	move	a0,v0
ca402c6c:	3c02b001 	lui	v0,0xb001
ca402c70:	34458010 	ori	a1,v0,0x8010
ca402c74:	0e900a63 	jal	0xca40298c
ca402c78:	00000000 	nop
ca402c7c:	24020001 	li	v0,1
ca402c80:	afc20010 	sw	v0,16(s8)
ca402c84:	8fc20010 	lw	v0,16(s8)
ca402c88:	03c0e821 	move	sp,s8
ca402c8c:	8fbf001c 	lw	ra,28(sp)
ca402c90:	8fbe0018 	lw	s8,24(sp)
ca402c94:	27bd0020 	addiu	sp,sp,32
ca402c98:	03e00008 	jr	ra
ca402c9c:	00000000 	nop
ca402ca0:	27bdffd8 	addiu	sp,sp,-40
ca402ca4:	afbf0024 	sw	ra,36(sp)
ca402ca8:	afbe0020 	sw	s8,32(sp)
ca402cac:	03a0f021 	move	s8,sp
ca402cb0:	3c02ca40 	lui	v0,0xca40
ca402cb4:	24422bfc 	addiu	v0,v0,11260
ca402cb8:	afa20010 	sw	v0,16(sp)
ca402cbc:	2404000a 	li	a0,10
ca402cc0:	3c02ca40 	lui	v0,0xca40
ca402cc4:	24452bfc 	addiu	a1,v0,11260
ca402cc8:	3c060400 	lui	a2,0x400
ca402ccc:	3c02ca40 	lui	v0,0xca40
ca402cd0:	244747d0 	addiu	a3,v0,18384
ca402cd4:	0e901133 	jal	0xca4044cc <request_irq>
ca402cd8:	00000000 	nop
ca402cdc:	10400009 	beqz	v0,0xca402d04
ca402ce0:	00000000 	nop
ca402ce4:	3c02ca40 	lui	v0,0xca40
ca402ce8:	244447d8 	addiu	a0,v0,18392
ca402cec:	0e901150 	jal	0xca404540 <printk>
ca402cf0:	00000000 	nop
ca402cf4:	2402ffff 	li	v0,-1
ca402cf8:	afc20018 	sw	v0,24(s8)
ca402cfc:	10000002 	b	0xca402d08
ca402d00:	00000000 	nop
ca402d04:	afc00018 	sw	zero,24(s8)
ca402d08:	8fc20018 	lw	v0,24(s8)
ca402d0c:	03c0e821 	move	sp,s8
ca402d10:	8fbf0024 	lw	ra,36(sp)
ca402d14:	8fbe0020 	lw	s8,32(sp)
ca402d18:	27bd0028 	addiu	sp,sp,40
ca402d1c:	03e00008 	jr	ra
ca402d20:	00000000 	nop
ca402d24:	27bdffe8 	addiu	sp,sp,-24
ca402d28:	afbf0014 	sw	ra,20(sp)
ca402d2c:	afbe0010 	sw	s8,16(sp)
ca402d30:	03a0f021 	move	s8,sp
ca402d34:	2404000a 	li	a0,10
ca402d38:	3c02ca40 	lui	v0,0xca40
ca402d3c:	24452bfc 	addiu	a1,v0,11260
ca402d40:	0e901136 	jal	0xca4044d8 <free_irq>
ca402d44:	00000000 	nop
ca402d48:	00001021 	move	v0,zero
ca402d4c:	03c0e821 	move	sp,s8
ca402d50:	8fbf0014 	lw	ra,20(sp)
ca402d54:	8fbe0010 	lw	s8,16(sp)
ca402d58:	27bd0018 	addiu	sp,sp,24
ca402d5c:	03e00008 	jr	ra
ca402d60:	00000000 	nop
ca402d64:	27bdffd8 	addiu	sp,sp,-40
ca402d68:	afbf0020 	sw	ra,32(sp)
ca402d6c:	afbe001c 	sw	s8,28(sp)
ca402d70:	afb00018 	sw	s0,24(sp)
ca402d74:	03a0f021 	move	s8,sp
ca402d78:	afc40028 	sw	a0,40(s8)
ca402d7c:	afc5002c 	sw	a1,44(s8)
ca402d80:	3c02ca40 	lui	v0,0xca40
ca402d84:	8c425128 	lw	v0,20776(v0)
ca402d88:	14400022 	bnez	v0,0xca402e14
ca402d8c:	00000000 	nop
ca402d90:	3c10ca40 	lui	s0,0xca40
ca402d94:	24040010 	li	a0,16
ca402d98:	0e90112a 	jal	0xca4044a8 <malloc>
ca402d9c:	00000000 	nop
ca402da0:	ae025128 	sw	v0,20776(s0)
ca402da4:	3c02ca40 	lui	v0,0xca40
ca402da8:	8c425128 	lw	v0,20776(v0)
ca402dac:	14400005 	bnez	v0,0xca402dc4
ca402db0:	00000000 	nop
ca402db4:	2402fff4 	li	v0,-12
ca402db8:	afc20014 	sw	v0,20(s8)
ca402dbc:	1000004d 	b	0xca402ef4
ca402dc0:	00000000 	nop
ca402dc4:	3c02ca40 	lui	v0,0xca40
ca402dc8:	8c435128 	lw	v1,20776(v0)
ca402dcc:	8fc2002c 	lw	v0,44(s8)
ca402dd0:	ac620000 	sw	v0,0(v1)
ca402dd4:	3c02ca40 	lui	v0,0xca40
ca402dd8:	8c425128 	lw	v0,20776(v0)
ca402ddc:	ac400004 	sw	zero,4(v0)
ca402de0:	3c02ca40 	lui	v0,0xca40
ca402de4:	8c425128 	lw	v0,20776(v0)
ca402de8:	ac400008 	sw	zero,8(v0)
ca402dec:	3c02ca40 	lui	v0,0xca40
ca402df0:	8c425128 	lw	v0,20776(v0)
ca402df4:	ac40000c 	sw	zero,12(v0)
ca402df8:	8fc30028 	lw	v1,40(s8)
ca402dfc:	3c02ca40 	lui	v0,0xca40
ca402e00:	8c425128 	lw	v0,20776(v0)
ca402e04:	ac620000 	sw	v0,0(v1)
ca402e08:	afc00014 	sw	zero,20(s8)
ca402e0c:	10000039 	b	0xca402ef4
ca402e10:	00000000 	nop
ca402e14:	3c02ca40 	lui	v0,0xca40
ca402e18:	8c425128 	lw	v0,20776(v0)
ca402e1c:	afc20010 	sw	v0,16(s8)
ca402e20:	8fc20010 	lw	v0,16(s8)
ca402e24:	8c430000 	lw	v1,0(v0)
ca402e28:	8fc2002c 	lw	v0,44(s8)
ca402e2c:	14620007 	bne	v1,v0,0xca402e4c
ca402e30:	00000000 	nop
ca402e34:	8fc30028 	lw	v1,40(s8)
ca402e38:	8fc20010 	lw	v0,16(s8)
ca402e3c:	ac620000 	sw	v0,0(v1)
ca402e40:	afc00014 	sw	zero,20(s8)
ca402e44:	1000002b 	b	0xca402ef4
ca402e48:	00000000 	nop
ca402e4c:	8fc20010 	lw	v0,16(s8)
ca402e50:	8c420008 	lw	v0,8(v0)
ca402e54:	14400003 	bnez	v0,0xca402e64
ca402e58:	00000000 	nop
ca402e5c:	10000006 	b	0xca402e78
ca402e60:	00000000 	nop
ca402e64:	8fc20010 	lw	v0,16(s8)
ca402e68:	8c420008 	lw	v0,8(v0)
ca402e6c:	afc20010 	sw	v0,16(s8)
ca402e70:	1000ffeb 	b	0xca402e20
ca402e74:	00000000 	nop
ca402e78:	8fd00010 	lw	s0,16(s8)
ca402e7c:	24040010 	li	a0,16
ca402e80:	0e90112a 	jal	0xca4044a8 <malloc>
ca402e84:	00000000 	nop
ca402e88:	ae020008 	sw	v0,8(s0)
ca402e8c:	8fc20010 	lw	v0,16(s8)
ca402e90:	8c420008 	lw	v0,8(v0)
ca402e94:	14400005 	bnez	v0,0xca402eac
ca402e98:	00000000 	nop
ca402e9c:	2402fff4 	li	v0,-12
ca402ea0:	afc20014 	sw	v0,20(s8)
ca402ea4:	10000013 	b	0xca402ef4
ca402ea8:	00000000 	nop
ca402eac:	8fc20010 	lw	v0,16(s8)
ca402eb0:	8c430008 	lw	v1,8(v0)
ca402eb4:	8fc2002c 	lw	v0,44(s8)
ca402eb8:	ac620000 	sw	v0,0(v1)
ca402ebc:	8fc20010 	lw	v0,16(s8)
ca402ec0:	8c420008 	lw	v0,8(v0)
ca402ec4:	ac400004 	sw	zero,4(v0)
ca402ec8:	8fc20010 	lw	v0,16(s8)
ca402ecc:	8c420008 	lw	v0,8(v0)
ca402ed0:	ac400008 	sw	zero,8(v0)
ca402ed4:	8fc20010 	lw	v0,16(s8)
ca402ed8:	8c420008 	lw	v0,8(v0)
ca402edc:	ac40000c 	sw	zero,12(v0)
ca402ee0:	8fc30028 	lw	v1,40(s8)
ca402ee4:	8fc20010 	lw	v0,16(s8)
ca402ee8:	8c420008 	lw	v0,8(v0)
ca402eec:	ac620000 	sw	v0,0(v1)
ca402ef0:	afc00014 	sw	zero,20(s8)
ca402ef4:	8fc20014 	lw	v0,20(s8)
ca402ef8:	03c0e821 	move	sp,s8
ca402efc:	8fbf0020 	lw	ra,32(sp)
ca402f00:	8fbe001c 	lw	s8,28(sp)
ca402f04:	8fb00018 	lw	s0,24(sp)
ca402f08:	27bd0028 	addiu	sp,sp,40
ca402f0c:	03e00008 	jr	ra
ca402f10:	00000000 	nop
ca402f14:	27bdffd8 	addiu	sp,sp,-40
ca402f18:	afbf0024 	sw	ra,36(sp)
ca402f1c:	afbe0020 	sw	s8,32(sp)
ca402f20:	03a0f021 	move	s8,sp
ca402f24:	afc40028 	sw	a0,40(s8)
ca402f28:	27c20014 	addiu	v0,s8,20
ca402f2c:	8fc30028 	lw	v1,40(s8)
ca402f30:	00402021 	move	a0,v0
ca402f34:	8c650000 	lw	a1,0(v1)
ca402f38:	0e900b59 	jal	0xca402d64
ca402f3c:	00000000 	nop
ca402f40:	afc20010 	sw	v0,16(s8)
ca402f44:	8fc20010 	lw	v0,16(s8)
ca402f48:	10400005 	beqz	v0,0xca402f60
ca402f4c:	00000000 	nop
ca402f50:	8fc20010 	lw	v0,16(s8)
ca402f54:	afc2001c 	sw	v0,28(s8)
ca402f58:	10000052 	b	0xca4030a4
ca402f5c:	00000000 	nop
ca402f60:	8fc20014 	lw	v0,20(s8)
ca402f64:	8c42000c 	lw	v0,12(v0)
ca402f68:	14400009 	bnez	v0,0xca402f90
ca402f6c:	00000000 	nop
ca402f70:	8fc20028 	lw	v0,40(s8)
ca402f74:	ac40003c 	sw	zero,60(v0)
ca402f78:	8fc30014 	lw	v1,20(s8)
ca402f7c:	8fc20028 	lw	v0,40(s8)
ca402f80:	ac62000c 	sw	v0,12(v1)
ca402f84:	afc0001c 	sw	zero,28(s8)
ca402f88:	10000046 	b	0xca4030a4
ca402f8c:	00000000 	nop
ca402f90:	8fc30028 	lw	v1,40(s8)
ca402f94:	8fc20014 	lw	v0,20(s8)
ca402f98:	8c42000c 	lw	v0,12(v0)
ca402f9c:	8c630004 	lw	v1,4(v1)
ca402fa0:	8c420004 	lw	v0,4(v0)
ca402fa4:	0062102a 	slt	v0,v1,v0
ca402fa8:	1040000b 	beqz	v0,0xca402fd8
ca402fac:	00000000 	nop
ca402fb0:	8fc30028 	lw	v1,40(s8)
ca402fb4:	8fc20014 	lw	v0,20(s8)
ca402fb8:	8c42000c 	lw	v0,12(v0)
ca402fbc:	ac62003c 	sw	v0,60(v1)
ca402fc0:	8fc30014 	lw	v1,20(s8)
ca402fc4:	8fc20028 	lw	v0,40(s8)
ca402fc8:	ac62000c 	sw	v0,12(v1)
ca402fcc:	afc0001c 	sw	zero,28(s8)
ca402fd0:	10000034 	b	0xca4030a4
ca402fd4:	00000000 	nop
ca402fd8:	8fc20014 	lw	v0,20(s8)
ca402fdc:	8c42000c 	lw	v0,12(v0)
ca402fe0:	afc20018 	sw	v0,24(s8)
ca402fe4:	8fc20018 	lw	v0,24(s8)
ca402fe8:	8c42003c 	lw	v0,60(v0)
ca402fec:	14400009 	bnez	v0,0xca403014
ca402ff0:	00000000 	nop
ca402ff4:	8fc20028 	lw	v0,40(s8)
ca402ff8:	ac40003c 	sw	zero,60(v0)
ca402ffc:	8fc30018 	lw	v1,24(s8)
ca403000:	8fc20028 	lw	v0,40(s8)
ca403004:	ac62003c 	sw	v0,60(v1)
ca403008:	afc0001c 	sw	zero,28(s8)
ca40300c:	10000025 	b	0xca4030a4
ca403010:	00000000 	nop
ca403014:	8fc30028 	lw	v1,40(s8)
ca403018:	8fc20018 	lw	v0,24(s8)
ca40301c:	8c42003c 	lw	v0,60(v0)
ca403020:	8c630004 	lw	v1,4(v1)
ca403024:	8c420004 	lw	v0,4(v0)
ca403028:	0062102a 	slt	v0,v1,v0
ca40302c:	1040000b 	beqz	v0,0xca40305c
ca403030:	00000000 	nop
ca403034:	8fc30028 	lw	v1,40(s8)
ca403038:	8fc20018 	lw	v0,24(s8)
ca40303c:	8c42003c 	lw	v0,60(v0)
ca403040:	ac62003c 	sw	v0,60(v1)
ca403044:	8fc30018 	lw	v1,24(s8)
ca403048:	8fc20028 	lw	v0,40(s8)
ca40304c:	ac62003c 	sw	v0,60(v1)
ca403050:	afc0001c 	sw	zero,28(s8)
ca403054:	10000013 	b	0xca4030a4
ca403058:	00000000 	nop
ca40305c:	8fc20018 	lw	v0,24(s8)
ca403060:	8c42003c 	lw	v0,60(v0)
ca403064:	8c42003c 	lw	v0,60(v0)
ca403068:	14400003 	bnez	v0,0xca403078
ca40306c:	00000000 	nop
ca403070:	10000006 	b	0xca40308c
ca403074:	00000000 	nop
ca403078:	8fc20018 	lw	v0,24(s8)
ca40307c:	8c42003c 	lw	v0,60(v0)
ca403080:	afc20018 	sw	v0,24(s8)
ca403084:	1000ffe3 	b	0xca403014
ca403088:	00000000 	nop
ca40308c:	8fc20028 	lw	v0,40(s8)
ca403090:	ac40003c 	sw	zero,60(v0)
ca403094:	8fc30018 	lw	v1,24(s8)
ca403098:	8fc20028 	lw	v0,40(s8)
ca40309c:	ac62003c 	sw	v0,60(v1)
ca4030a0:	afc0001c 	sw	zero,28(s8)
ca4030a4:	8fc2001c 	lw	v0,28(s8)
ca4030a8:	03c0e821 	move	sp,s8
ca4030ac:	8fbf0024 	lw	ra,36(sp)
ca4030b0:	8fbe0020 	lw	s8,32(sp)
ca4030b4:	27bd0028 	addiu	sp,sp,40
ca4030b8:	03e00008 	jr	ra
ca4030bc:	00000000 	nop
ca4030c0:	27bdffd8 	addiu	sp,sp,-40
ca4030c4:	afbf0024 	sw	ra,36(sp)
ca4030c8:	afbe0020 	sw	s8,32(sp)
ca4030cc:	03a0f021 	move	s8,sp
ca4030d0:	afc40028 	sw	a0,40(s8)
ca4030d4:	afc5002c 	sw	a1,44(s8)
ca4030d8:	afc60030 	sw	a2,48(s8)
ca4030dc:	27c20014 	addiu	v0,s8,20
ca4030e0:	00402021 	move	a0,v0
ca4030e4:	8fc5002c 	lw	a1,44(s8)
ca4030e8:	0e900b59 	jal	0xca402d64
ca4030ec:	00000000 	nop
ca4030f0:	afc20010 	sw	v0,16(s8)
ca4030f4:	8fc20010 	lw	v0,16(s8)
ca4030f8:	10400005 	beqz	v0,0xca403110
ca4030fc:	00000000 	nop
ca403100:	8fc20010 	lw	v0,16(s8)
ca403104:	afc2001c 	sw	v0,28(s8)
ca403108:	10000093 	b	0xca403358
ca40310c:	00000000 	nop
ca403110:	8fc30028 	lw	v1,40(s8)
ca403114:	8fc2002c 	lw	v0,44(s8)
ca403118:	ac620000 	sw	v0,0(v1)
ca40311c:	8fc30014 	lw	v1,20(s8)
ca403120:	8fc20014 	lw	v0,20(s8)
ca403124:	8c420004 	lw	v0,4(v0)
ca403128:	24420001 	addiu	v0,v0,1
ca40312c:	ac620004 	sw	v0,4(v1)
ca403130:	8fc20014 	lw	v0,20(s8)
ca403134:	8c42000c 	lw	v0,12(v0)
ca403138:	1440000f 	bnez	v0,0xca403178
ca40313c:	00000000 	nop
ca403140:	8fc20028 	lw	v0,40(s8)
ca403144:	ac40003c 	sw	zero,60(v0)
ca403148:	8fc40030 	lw	a0,48(s8)
ca40314c:	8fc30028 	lw	v1,40(s8)
ca403150:	8fc20014 	lw	v0,20(s8)
ca403154:	8c420004 	lw	v0,4(v0)
ca403158:	ac620004 	sw	v0,4(v1)
ca40315c:	ac820000 	sw	v0,0(a0)
ca403160:	8fc30014 	lw	v1,20(s8)
ca403164:	8fc20028 	lw	v0,40(s8)
ca403168:	ac62000c 	sw	v0,12(v1)
ca40316c:	afc0001c 	sw	zero,28(s8)
ca403170:	10000079 	b	0xca403358
ca403174:	00000000 	nop
ca403178:	8fc30014 	lw	v1,20(s8)
ca40317c:	8fc20014 	lw	v0,20(s8)
ca403180:	8c42000c 	lw	v0,12(v0)
ca403184:	8c630004 	lw	v1,4(v1)
ca403188:	8c420004 	lw	v0,4(v0)
ca40318c:	0062102a 	slt	v0,v1,v0
ca403190:	10400011 	beqz	v0,0xca4031d8
ca403194:	00000000 	nop
ca403198:	8fc40030 	lw	a0,48(s8)
ca40319c:	8fc30028 	lw	v1,40(s8)
ca4031a0:	8fc20014 	lw	v0,20(s8)
ca4031a4:	8c420004 	lw	v0,4(v0)
ca4031a8:	ac620004 	sw	v0,4(v1)
ca4031ac:	ac820000 	sw	v0,0(a0)
ca4031b0:	8fc30028 	lw	v1,40(s8)
ca4031b4:	8fc20014 	lw	v0,20(s8)
ca4031b8:	8c42000c 	lw	v0,12(v0)
ca4031bc:	ac62003c 	sw	v0,60(v1)
ca4031c0:	8fc30014 	lw	v1,20(s8)
ca4031c4:	8fc20028 	lw	v0,40(s8)
ca4031c8:	ac62000c 	sw	v0,12(v1)
ca4031cc:	afc0001c 	sw	zero,28(s8)
ca4031d0:	10000061 	b	0xca403358
ca4031d4:	00000000 	nop
ca4031d8:	8fc30014 	lw	v1,20(s8)
ca4031dc:	8fc20014 	lw	v0,20(s8)
ca4031e0:	8c42000c 	lw	v0,12(v0)
ca4031e4:	8c630004 	lw	v1,4(v1)
ca4031e8:	8c420004 	lw	v0,4(v0)
ca4031ec:	14620006 	bne	v1,v0,0xca403208
ca4031f0:	00000000 	nop
ca4031f4:	8fc30014 	lw	v1,20(s8)
ca4031f8:	8fc20014 	lw	v0,20(s8)
ca4031fc:	8c420004 	lw	v0,4(v0)
ca403200:	24420001 	addiu	v0,v0,1
ca403204:	ac620004 	sw	v0,4(v1)
ca403208:	8fc20014 	lw	v0,20(s8)
ca40320c:	8c42000c 	lw	v0,12(v0)
ca403210:	afc20018 	sw	v0,24(s8)
ca403214:	8fc20018 	lw	v0,24(s8)
ca403218:	8c42003c 	lw	v0,60(v0)
ca40321c:	1440000f 	bnez	v0,0xca40325c
ca403220:	00000000 	nop
ca403224:	8fc40030 	lw	a0,48(s8)
ca403228:	8fc30028 	lw	v1,40(s8)
ca40322c:	8fc20014 	lw	v0,20(s8)
ca403230:	8c420004 	lw	v0,4(v0)
ca403234:	ac620004 	sw	v0,4(v1)
ca403238:	ac820000 	sw	v0,0(a0)
ca40323c:	8fc20028 	lw	v0,40(s8)
ca403240:	ac40003c 	sw	zero,60(v0)
ca403244:	8fc30018 	lw	v1,24(s8)
ca403248:	8fc20028 	lw	v0,40(s8)
ca40324c:	ac62003c 	sw	v0,60(v1)
ca403250:	afc0001c 	sw	zero,28(s8)
ca403254:	10000040 	b	0xca403358
ca403258:	00000000 	nop
ca40325c:	8fc30014 	lw	v1,20(s8)
ca403260:	8fc20018 	lw	v0,24(s8)
ca403264:	8c42003c 	lw	v0,60(v0)
ca403268:	8c630004 	lw	v1,4(v1)
ca40326c:	8c420004 	lw	v0,4(v0)
ca403270:	0062102a 	slt	v0,v1,v0
ca403274:	10400011 	beqz	v0,0xca4032bc
ca403278:	00000000 	nop
ca40327c:	8fc40030 	lw	a0,48(s8)
ca403280:	8fc30028 	lw	v1,40(s8)
ca403284:	8fc20014 	lw	v0,20(s8)
ca403288:	8c420004 	lw	v0,4(v0)
ca40328c:	ac620004 	sw	v0,4(v1)
ca403290:	ac820000 	sw	v0,0(a0)
ca403294:	8fc30028 	lw	v1,40(s8)
ca403298:	8fc20018 	lw	v0,24(s8)
ca40329c:	8c42003c 	lw	v0,60(v0)
ca4032a0:	ac62003c 	sw	v0,60(v1)
ca4032a4:	8fc30018 	lw	v1,24(s8)
ca4032a8:	8fc20028 	lw	v0,40(s8)
ca4032ac:	ac62003c 	sw	v0,60(v1)
ca4032b0:	afc0001c 	sw	zero,28(s8)
ca4032b4:	10000028 	b	0xca403358
ca4032b8:	00000000 	nop
ca4032bc:	8fc30014 	lw	v1,20(s8)
ca4032c0:	8fc20018 	lw	v0,24(s8)
ca4032c4:	8c42003c 	lw	v0,60(v0)
ca4032c8:	8c630004 	lw	v1,4(v1)
ca4032cc:	8c420004 	lw	v0,4(v0)
ca4032d0:	14620008 	bne	v1,v0,0xca4032f4
ca4032d4:	00000000 	nop
ca4032d8:	8fc30014 	lw	v1,20(s8)
ca4032dc:	8fc20014 	lw	v0,20(s8)
ca4032e0:	8c420004 	lw	v0,4(v0)
ca4032e4:	24420001 	addiu	v0,v0,1
ca4032e8:	ac620004 	sw	v0,4(v1)
ca4032ec:	1000ffdb 	b	0xca40325c
ca4032f0:	00000000 	nop
ca4032f4:	8fc20018 	lw	v0,24(s8)
ca4032f8:	8c42003c 	lw	v0,60(v0)
ca4032fc:	8c42003c 	lw	v0,60(v0)
ca403300:	14400003 	bnez	v0,0xca403310
ca403304:	00000000 	nop
ca403308:	10000006 	b	0xca403324
ca40330c:	00000000 	nop
ca403310:	8fc20018 	lw	v0,24(s8)
ca403314:	8c42003c 	lw	v0,60(v0)
ca403318:	afc20018 	sw	v0,24(s8)
ca40331c:	1000ffcf 	b	0xca40325c
ca403320:	00000000 	nop
ca403324:	8fc40030 	lw	a0,48(s8)
ca403328:	8fc30028 	lw	v1,40(s8)
ca40332c:	8fc20014 	lw	v0,20(s8)
ca403330:	8c420004 	lw	v0,4(v0)
ca403334:	ac620004 	sw	v0,4(v1)
ca403338:	ac820000 	sw	v0,0(a0)
ca40333c:	8fc20028 	lw	v0,40(s8)
ca403340:	ac40003c 	sw	zero,60(v0)
ca403344:	8fc20018 	lw	v0,24(s8)
ca403348:	8c43003c 	lw	v1,60(v0)
ca40334c:	8fc20028 	lw	v0,40(s8)
ca403350:	ac62003c 	sw	v0,60(v1)
ca403354:	afc0001c 	sw	zero,28(s8)
ca403358:	8fc2001c 	lw	v0,28(s8)
ca40335c:	03c0e821 	move	sp,s8
ca403360:	8fbf0024 	lw	ra,36(sp)
ca403364:	8fbe0020 	lw	s8,32(sp)
ca403368:	27bd0028 	addiu	sp,sp,40
ca40336c:	03e00008 	jr	ra
ca403370:	00000000 	nop
ca403374:	27bdffd8 	addiu	sp,sp,-40
ca403378:	afbf0024 	sw	ra,36(sp)
ca40337c:	afbe0020 	sw	s8,32(sp)
ca403380:	03a0f021 	move	s8,sp
ca403384:	afc40028 	sw	a0,40(s8)
ca403388:	afc5002c 	sw	a1,44(s8)
ca40338c:	27c20014 	addiu	v0,s8,20
ca403390:	00402021 	move	a0,v0
ca403394:	8fc5002c 	lw	a1,44(s8)
ca403398:	0e900b59 	jal	0xca402d64
ca40339c:	00000000 	nop
ca4033a0:	afc20010 	sw	v0,16(s8)
ca4033a4:	8fc20010 	lw	v0,16(s8)
ca4033a8:	10400005 	beqz	v0,0xca4033c0
ca4033ac:	00000000 	nop
ca4033b0:	8fc20010 	lw	v0,16(s8)
ca4033b4:	afc2001c 	sw	v0,28(s8)
ca4033b8:	1000002f 	b	0xca403478
ca4033bc:	00000000 	nop
ca4033c0:	8fc20014 	lw	v0,20(s8)
ca4033c4:	8c42000c 	lw	v0,12(v0)
ca4033c8:	14400005 	bnez	v0,0xca4033e0
ca4033cc:	00000000 	nop
ca4033d0:	2402fffe 	li	v0,-2
ca4033d4:	afc2001c 	sw	v0,28(s8)
ca4033d8:	10000027 	b	0xca403478
ca4033dc:	00000000 	nop
ca4033e0:	8fc20014 	lw	v0,20(s8)
ca4033e4:	8c43000c 	lw	v1,12(v0)
ca4033e8:	8fc20028 	lw	v0,40(s8)
ca4033ec:	14620009 	bne	v1,v0,0xca403414
ca4033f0:	00000000 	nop
ca4033f4:	8fc30014 	lw	v1,20(s8)
ca4033f8:	8fc20014 	lw	v0,20(s8)
ca4033fc:	8c42000c 	lw	v0,12(v0)
ca403400:	8c42003c 	lw	v0,60(v0)
ca403404:	ac62000c 	sw	v0,12(v1)
ca403408:	afc0001c 	sw	zero,28(s8)
ca40340c:	1000001a 	b	0xca403478
ca403410:	00000000 	nop
ca403414:	8fc20014 	lw	v0,20(s8)
ca403418:	8c42000c 	lw	v0,12(v0)
ca40341c:	afc20018 	sw	v0,24(s8)
ca403420:	8fc20018 	lw	v0,24(s8)
ca403424:	8c43003c 	lw	v1,60(v0)
ca403428:	8fc20028 	lw	v0,40(s8)
ca40342c:	14620009 	bne	v1,v0,0xca403454
ca403430:	00000000 	nop
ca403434:	8fc30018 	lw	v1,24(s8)
ca403438:	8fc20018 	lw	v0,24(s8)
ca40343c:	8c42003c 	lw	v0,60(v0)
ca403440:	8c42003c 	lw	v0,60(v0)
ca403444:	ac62003c 	sw	v0,60(v1)
ca403448:	afc0001c 	sw	zero,28(s8)
ca40344c:	1000000a 	b	0xca403478
ca403450:	00000000 	nop
ca403454:	8fc20018 	lw	v0,24(s8)
ca403458:	8c42003c 	lw	v0,60(v0)
ca40345c:	afc20018 	sw	v0,24(s8)
ca403460:	8fc20018 	lw	v0,24(s8)
ca403464:	8c42003c 	lw	v0,60(v0)
ca403468:	1440ffed 	bnez	v0,0xca403420
ca40346c:	00000000 	nop
ca403470:	2402fffe 	li	v0,-2
ca403474:	afc2001c 	sw	v0,28(s8)
ca403478:	8fc2001c 	lw	v0,28(s8)
ca40347c:	03c0e821 	move	sp,s8
ca403480:	8fbf0024 	lw	ra,36(sp)
ca403484:	8fbe0020 	lw	s8,32(sp)
ca403488:	27bd0028 	addiu	sp,sp,40
ca40348c:	03e00008 	jr	ra
ca403490:	00000000 	nop
ca403494:	27bdffd8 	addiu	sp,sp,-40
ca403498:	afbf0024 	sw	ra,36(sp)
ca40349c:	afbe0020 	sw	s8,32(sp)
ca4034a0:	03a0f021 	move	s8,sp
ca4034a4:	afc40028 	sw	a0,40(s8)
ca4034a8:	afc5002c 	sw	a1,44(s8)
ca4034ac:	afc60030 	sw	a2,48(s8)
ca4034b0:	8fc20028 	lw	v0,40(s8)
ca4034b4:	14400005 	bnez	v0,0xca4034cc
ca4034b8:	00000000 	nop
ca4034bc:	2402ffea 	li	v0,-22
ca4034c0:	afc2001c 	sw	v0,28(s8)
ca4034c4:	1000002c 	b	0xca403578
ca4034c8:	00000000 	nop
ca4034cc:	27c20014 	addiu	v0,s8,20
ca4034d0:	00402021 	move	a0,v0
ca4034d4:	8fc5002c 	lw	a1,44(s8)
ca4034d8:	0e900b59 	jal	0xca402d64
ca4034dc:	00000000 	nop
ca4034e0:	afc20010 	sw	v0,16(s8)
ca4034e4:	8fc20010 	lw	v0,16(s8)
ca4034e8:	10400005 	beqz	v0,0xca403500
ca4034ec:	00000000 	nop
ca4034f0:	8fc20010 	lw	v0,16(s8)
ca4034f4:	afc2001c 	sw	v0,28(s8)
ca4034f8:	1000001f 	b	0xca403578
ca4034fc:	00000000 	nop
ca403500:	8fc20014 	lw	v0,20(s8)
ca403504:	8c42000c 	lw	v0,12(v0)
ca403508:	14400005 	bnez	v0,0xca403520
ca40350c:	00000000 	nop
ca403510:	2402fffe 	li	v0,-2
ca403514:	afc2001c 	sw	v0,28(s8)
ca403518:	10000017 	b	0xca403578
ca40351c:	00000000 	nop
ca403520:	8fc20014 	lw	v0,20(s8)
ca403524:	8c42000c 	lw	v0,12(v0)
ca403528:	afc20018 	sw	v0,24(s8)
ca40352c:	8fc20018 	lw	v0,24(s8)
ca403530:	8c430004 	lw	v1,4(v0)
ca403534:	8fc20030 	lw	v0,48(s8)
ca403538:	14620007 	bne	v1,v0,0xca403558
ca40353c:	00000000 	nop
ca403540:	8fc30028 	lw	v1,40(s8)
ca403544:	8fc20018 	lw	v0,24(s8)
ca403548:	ac620000 	sw	v0,0(v1)
ca40354c:	afc0001c 	sw	zero,28(s8)
ca403550:	10000009 	b	0xca403578
ca403554:	00000000 	nop
ca403558:	8fc20018 	lw	v0,24(s8)
ca40355c:	8c42003c 	lw	v0,60(v0)
ca403560:	afc20018 	sw	v0,24(s8)
ca403564:	8fc20018 	lw	v0,24(s8)
ca403568:	1440fff0 	bnez	v0,0xca40352c
ca40356c:	00000000 	nop
ca403570:	2402fffe 	li	v0,-2
ca403574:	afc2001c 	sw	v0,28(s8)
ca403578:	8fc2001c 	lw	v0,28(s8)
ca40357c:	03c0e821 	move	sp,s8
ca403580:	8fbf0024 	lw	ra,36(sp)
ca403584:	8fbe0020 	lw	s8,32(sp)
ca403588:	27bd0028 	addiu	sp,sp,40
ca40358c:	03e00008 	jr	ra
ca403590:	00000000 	nop
ca403594:	27bdffe0 	addiu	sp,sp,-32
ca403598:	afbf001c 	sw	ra,28(sp)
ca40359c:	afbe0018 	sw	s8,24(sp)
ca4035a0:	03a0f021 	move	s8,sp
ca4035a4:	3c02ca40 	lui	v0,0xca40
ca4035a8:	8c425128 	lw	v0,20776(v0)
ca4035ac:	1040000e 	beqz	v0,0xca4035e8
ca4035b0:	00000000 	nop
ca4035b4:	3c02ca40 	lui	v0,0xca40
ca4035b8:	8c425128 	lw	v0,20776(v0)
ca4035bc:	8c420008 	lw	v0,8(v0)
ca4035c0:	afc20010 	sw	v0,16(s8)
ca4035c4:	3c02ca40 	lui	v0,0xca40
ca4035c8:	8c445128 	lw	a0,20776(v0)
ca4035cc:	0e90112d 	jal	0xca4044b4 <free>
ca4035d0:	00000000 	nop
ca4035d4:	3c03ca40 	lui	v1,0xca40
ca4035d8:	8fc20010 	lw	v0,16(s8)
ca4035dc:	ac625128 	sw	v0,20776(v1)
ca4035e0:	1000fff0 	b	0xca4035a4
ca4035e4:	00000000 	nop
ca4035e8:	00001021 	move	v0,zero
ca4035ec:	03c0e821 	move	sp,s8
ca4035f0:	8fbf001c 	lw	ra,28(sp)
ca4035f4:	8fbe0018 	lw	s8,24(sp)
ca4035f8:	27bd0020 	addiu	sp,sp,32
ca4035fc:	03e00008 	jr	ra
ca403600:	00000000 	nop

ca403604 <alarm_delete_mode>:
ca403604:	27bdffd0 	addiu	sp,sp,-48
ca403608:	afbf002c 	sw	ra,44(sp)
ca40360c:	afbe0028 	sw	s8,40(sp)
ca403610:	03a0f021 	move	s8,sp
ca403614:	afc40030 	sw	a0,48(s8)
ca403618:	27c20014 	addiu	v0,s8,20
ca40361c:	00402021 	move	a0,v0
ca403620:	8fc50030 	lw	a1,48(s8)
ca403624:	0e900b59 	jal	0xca402d64
ca403628:	00000000 	nop
ca40362c:	afc20010 	sw	v0,16(s8)
ca403630:	8fc20010 	lw	v0,16(s8)
ca403634:	10400005 	beqz	v0,0xca40364c
ca403638:	00000000 	nop
ca40363c:	8fc20010 	lw	v0,16(s8)
ca403640:	afc20024 	sw	v0,36(s8)
ca403644:	1000003a 	b	0xca403730
ca403648:	00000000 	nop
ca40364c:	8fc20014 	lw	v0,20(s8)
ca403650:	8c42000c 	lw	v0,12(v0)
ca403654:	afc2001c 	sw	v0,28(s8)
ca403658:	8fc2001c 	lw	v0,28(s8)
ca40365c:	1040000e 	beqz	v0,0xca403698
ca403660:	00000000 	nop
ca403664:	8fc2001c 	lw	v0,28(s8)
ca403668:	8c42003c 	lw	v0,60(v0)
ca40366c:	afc20020 	sw	v0,32(s8)
ca403670:	8fc4001c 	lw	a0,28(s8)
ca403674:	0e900f2a 	jal	0xca403ca8
ca403678:	00000000 	nop
ca40367c:	8fc4001c 	lw	a0,28(s8)
ca403680:	0e90112d 	jal	0xca4044b4 <free>
ca403684:	00000000 	nop
ca403688:	8fc20020 	lw	v0,32(s8)
ca40368c:	afc2001c 	sw	v0,28(s8)
ca403690:	1000fff1 	b	0xca403658
ca403694:	00000000 	nop
ca403698:	3c02ca40 	lui	v0,0xca40
ca40369c:	8c435128 	lw	v1,20776(v0)
ca4036a0:	8fc20014 	lw	v0,20(s8)
ca4036a4:	14620009 	bne	v1,v0,0xca4036cc
ca4036a8:	00000000 	nop
ca4036ac:	3c03ca40 	lui	v1,0xca40
ca4036b0:	3c02ca40 	lui	v0,0xca40
ca4036b4:	8c425128 	lw	v0,20776(v0)
ca4036b8:	8c420008 	lw	v0,8(v0)
ca4036bc:	ac625128 	sw	v0,20776(v1)
ca4036c0:	afc00024 	sw	zero,36(s8)
ca4036c4:	1000001a 	b	0xca403730
ca4036c8:	00000000 	nop
ca4036cc:	3c02ca40 	lui	v0,0xca40
ca4036d0:	8c425128 	lw	v0,20776(v0)
ca4036d4:	afc20018 	sw	v0,24(s8)
ca4036d8:	8fc20018 	lw	v0,24(s8)
ca4036dc:	8c420008 	lw	v0,8(v0)
ca4036e0:	10400012 	beqz	v0,0xca40372c
ca4036e4:	00000000 	nop
ca4036e8:	8fc20018 	lw	v0,24(s8)
ca4036ec:	8c430008 	lw	v1,8(v0)
ca4036f0:	8fc20014 	lw	v0,20(s8)
ca4036f4:	14620008 	bne	v1,v0,0xca403718
ca4036f8:	00000000 	nop
ca4036fc:	8fc30018 	lw	v1,24(s8)
ca403700:	8fc20018 	lw	v0,24(s8)
ca403704:	8c420008 	lw	v0,8(v0)
ca403708:	8c420008 	lw	v0,8(v0)
ca40370c:	ac620008 	sw	v0,8(v1)
ca403710:	10000006 	b	0xca40372c
ca403714:	00000000 	nop
ca403718:	8fc20018 	lw	v0,24(s8)
ca40371c:	8c420008 	lw	v0,8(v0)
ca403720:	afc20018 	sw	v0,24(s8)
ca403724:	1000ffec 	b	0xca4036d8
ca403728:	00000000 	nop
ca40372c:	afc00024 	sw	zero,36(s8)
ca403730:	8fc20024 	lw	v0,36(s8)
ca403734:	03c0e821 	move	sp,s8
ca403738:	8fbf002c 	lw	ra,44(sp)
ca40373c:	8fbe0028 	lw	s8,40(sp)
ca403740:	27bd0030 	addiu	sp,sp,48
ca403744:	03e00008 	jr	ra
ca403748:	00000000 	nop
ca40374c:	27bdfff0 	addiu	sp,sp,-16
ca403750:	afbe0008 	sw	s8,8(sp)
ca403754:	03a0f021 	move	s8,sp
ca403758:	afc40010 	sw	a0,16(s8)
ca40375c:	afc50014 	sw	a1,20(s8)
ca403760:	3c02ca40 	lui	v0,0xca40
ca403764:	3c03ca40 	lui	v1,0xca40
ca403768:	8c44512c 	lw	a0,20780(v0)
ca40376c:	8c625130 	lw	v0,20784(v1)
ca403770:	14820005 	bne	a0,v0,0xca403788
ca403774:	00000000 	nop
ca403778:	2402fff5 	li	v0,-11
ca40377c:	afc20000 	sw	v0,0(s8)
ca403780:	10000020 	b	0xca403804
ca403784:	00000000 	nop
ca403788:	8fc50010 	lw	a1,16(s8)
ca40378c:	3c04ca40 	lui	a0,0xca40
ca403790:	3c02ca40 	lui	v0,0xca40
ca403794:	8c425130 	lw	v0,20784(v0)
ca403798:	000218c0 	sll	v1,v0,0x3
ca40379c:	24825134 	addiu	v0,a0,20788
ca4037a0:	00621021 	addu	v0,v1,v0
ca4037a4:	8c420000 	lw	v0,0(v0)
ca4037a8:	aca20000 	sw	v0,0(a1)
ca4037ac:	8fc40014 	lw	a0,20(s8)
ca4037b0:	3c03ca40 	lui	v1,0xca40
ca4037b4:	3c02ca40 	lui	v0,0xca40
ca4037b8:	8c425130 	lw	v0,20784(v0)
ca4037bc:	24635134 	addiu	v1,v1,20788
ca4037c0:	000210c0 	sll	v0,v0,0x3
ca4037c4:	00431021 	addu	v0,v0,v1
ca4037c8:	8c420004 	lw	v0,4(v0)
ca4037cc:	ac820000 	sw	v0,0(a0)
ca4037d0:	3c03ca40 	lui	v1,0xca40
ca4037d4:	3c02ca40 	lui	v0,0xca40
ca4037d8:	8c425130 	lw	v0,20784(v0)
ca4037dc:	24420001 	addiu	v0,v0,1
ca4037e0:	ac625130 	sw	v0,20784(v1)
ca4037e4:	3c02ca40 	lui	v0,0xca40
ca4037e8:	8c425130 	lw	v0,20784(v0)
ca4037ec:	2842000a 	slti	v0,v0,10
ca4037f0:	14400003 	bnez	v0,0xca403800
ca4037f4:	00000000 	nop
ca4037f8:	3c02ca40 	lui	v0,0xca40
ca4037fc:	ac405130 	sw	zero,20784(v0)
ca403800:	afc00000 	sw	zero,0(s8)
ca403804:	8fc20000 	lw	v0,0(s8)
ca403808:	03c0e821 	move	sp,s8
ca40380c:	8fbe0008 	lw	s8,8(sp)
ca403810:	27bd0010 	addiu	sp,sp,16
ca403814:	03e00008 	jr	ra
ca403818:	00000000 	nop
ca40381c:	27bdfff8 	addiu	sp,sp,-8
ca403820:	afbe0000 	sw	s8,0(sp)
ca403824:	03a0f021 	move	s8,sp
ca403828:	afc40008 	sw	a0,8(s8)
ca40382c:	afc5000c 	sw	a1,12(s8)
ca403830:	3c04ca40 	lui	a0,0xca40
ca403834:	3c02ca40 	lui	v0,0xca40
ca403838:	8c42512c 	lw	v0,20780(v0)
ca40383c:	000218c0 	sll	v1,v0,0x3
ca403840:	24825134 	addiu	v0,a0,20788
ca403844:	00621821 	addu	v1,v1,v0
ca403848:	8fc20008 	lw	v0,8(s8)
ca40384c:	ac620000 	sw	v0,0(v1)
ca403850:	3c03ca40 	lui	v1,0xca40
ca403854:	3c02ca40 	lui	v0,0xca40
ca403858:	8c42512c 	lw	v0,20780(v0)
ca40385c:	24635134 	addiu	v1,v1,20788
ca403860:	000210c0 	sll	v0,v0,0x3
ca403864:	00431821 	addu	v1,v0,v1
ca403868:	8fc2000c 	lw	v0,12(s8)
ca40386c:	ac620004 	sw	v0,4(v1)
ca403870:	3c03ca40 	lui	v1,0xca40
ca403874:	3c02ca40 	lui	v0,0xca40
ca403878:	8c42512c 	lw	v0,20780(v0)
ca40387c:	24420001 	addiu	v0,v0,1
ca403880:	ac62512c 	sw	v0,20780(v1)
ca403884:	3c02ca40 	lui	v0,0xca40
ca403888:	8c42512c 	lw	v0,20780(v0)
ca40388c:	2842000a 	slti	v0,v0,10
ca403890:	14400003 	bnez	v0,0xca4038a0
ca403894:	00000000 	nop
ca403898:	3c02ca40 	lui	v0,0xca40
ca40389c:	ac40512c 	sw	zero,20780(v0)
ca4038a0:	3c02ca40 	lui	v0,0xca40
ca4038a4:	3c03ca40 	lui	v1,0xca40
ca4038a8:	8c44512c 	lw	a0,20780(v0)
ca4038ac:	8c625130 	lw	v0,20784(v1)
ca4038b0:	1482000d 	bne	a0,v0,0xca4038e8
ca4038b4:	00000000 	nop
ca4038b8:	3c03ca40 	lui	v1,0xca40
ca4038bc:	3c02ca40 	lui	v0,0xca40
ca4038c0:	8c425130 	lw	v0,20784(v0)
ca4038c4:	24420001 	addiu	v0,v0,1
ca4038c8:	ac625130 	sw	v0,20784(v1)
ca4038cc:	3c02ca40 	lui	v0,0xca40
ca4038d0:	8c425130 	lw	v0,20784(v0)
ca4038d4:	2842000a 	slti	v0,v0,10
ca4038d8:	14400003 	bnez	v0,0xca4038e8
ca4038dc:	00000000 	nop
ca4038e0:	3c02ca40 	lui	v0,0xca40
ca4038e4:	ac405130 	sw	zero,20784(v0)
ca4038e8:	00001021 	move	v0,zero
ca4038ec:	03c0e821 	move	sp,s8
ca4038f0:	8fbe0000 	lw	s8,0(sp)
ca4038f4:	27bd0008 	addiu	sp,sp,8
ca4038f8:	03e00008 	jr	ra
ca4038fc:	00000000 	nop
ca403900:	27bdfff0 	addiu	sp,sp,-16
ca403904:	afbe0008 	sw	s8,8(sp)
ca403908:	03a0f021 	move	s8,sp
ca40390c:	afc40010 	sw	a0,16(s8)
ca403910:	8fc20010 	lw	v0,16(s8)
ca403914:	ac400038 	sw	zero,56(v0)
ca403918:	3c02ca40 	lui	v0,0xca40
ca40391c:	8c425184 	lw	v0,20868(v0)
ca403920:	14400007 	bnez	v0,0xca403940
ca403924:	00000000 	nop
ca403928:	3c03ca40 	lui	v1,0xca40
ca40392c:	8fc20010 	lw	v0,16(s8)
ca403930:	ac625184 	sw	v0,20868(v1)
ca403934:	afc00004 	sw	zero,4(s8)
ca403938:	1000000c 	b	0xca40396c
ca40393c:	00000000 	nop
ca403940:	3c02ca40 	lui	v0,0xca40
ca403944:	8c425184 	lw	v0,20868(v0)
ca403948:	afc20000 	sw	v0,0(s8)
ca40394c:	3c03ca40 	lui	v1,0xca40
ca403950:	8fc20010 	lw	v0,16(s8)
ca403954:	ac625184 	sw	v0,20868(v1)
ca403958:	3c02ca40 	lui	v0,0xca40
ca40395c:	8c435184 	lw	v1,20868(v0)
ca403960:	8fc20000 	lw	v0,0(s8)
ca403964:	ac620038 	sw	v0,56(v1)
ca403968:	afc00004 	sw	zero,4(s8)
ca40396c:	8fc20004 	lw	v0,4(s8)
ca403970:	03c0e821 	move	sp,s8
ca403974:	8fbe0008 	lw	s8,8(sp)
ca403978:	27bd0010 	addiu	sp,sp,16
ca40397c:	03e00008 	jr	ra
ca403980:	00000000 	nop
ca403984:	27bdfff0 	addiu	sp,sp,-16
ca403988:	afbe0008 	sw	s8,8(sp)
ca40398c:	03a0f021 	move	s8,sp
ca403990:	afc40010 	sw	a0,16(s8)
ca403994:	8fc20010 	lw	v0,16(s8)
ca403998:	8c420000 	lw	v0,0(v0)
ca40399c:	14400007 	bnez	v0,0xca4039bc
ca4039a0:	00000000 	nop
ca4039a4:	8fc20010 	lw	v0,16(s8)
ca4039a8:	3c03ca40 	lui	v1,0xca40
ca4039ac:	8c635184 	lw	v1,20868(v1)
ca4039b0:	ac430000 	sw	v1,0(v0)
ca4039b4:	10000006 	b	0xca4039d0
ca4039b8:	00000000 	nop
ca4039bc:	8fc30010 	lw	v1,16(s8)
ca4039c0:	8fc20010 	lw	v0,16(s8)
ca4039c4:	8c420000 	lw	v0,0(v0)
ca4039c8:	8c420038 	lw	v0,56(v0)
ca4039cc:	ac620000 	sw	v0,0(v1)
ca4039d0:	8fc20010 	lw	v0,16(s8)
ca4039d4:	8c420000 	lw	v0,0(v0)
ca4039d8:	14400005 	bnez	v0,0xca4039f0
ca4039dc:	00000000 	nop
ca4039e0:	2402fffe 	li	v0,-2
ca4039e4:	afc20000 	sw	v0,0(s8)
ca4039e8:	10000002 	b	0xca4039f4
ca4039ec:	00000000 	nop
ca4039f0:	afc00000 	sw	zero,0(s8)
ca4039f4:	8fc20000 	lw	v0,0(s8)
ca4039f8:	03c0e821 	move	sp,s8
ca4039fc:	8fbe0008 	lw	s8,8(sp)
ca403a00:	27bd0010 	addiu	sp,sp,16
ca403a04:	03e00008 	jr	ra
ca403a08:	00000000 	nop
ca403a0c:	27bdffe0 	addiu	sp,sp,-32
ca403a10:	afbf001c 	sw	ra,28(sp)
ca403a14:	afbe0018 	sw	s8,24(sp)
ca403a18:	03a0f021 	move	s8,sp
ca403a1c:	3c02ca40 	lui	v0,0xca40
ca403a20:	8c425184 	lw	v0,20868(v0)
ca403a24:	1040000e 	beqz	v0,0xca403a60
ca403a28:	00000000 	nop
ca403a2c:	3c02ca40 	lui	v0,0xca40
ca403a30:	8c425184 	lw	v0,20868(v0)
ca403a34:	8c420038 	lw	v0,56(v0)
ca403a38:	afc20010 	sw	v0,16(s8)
ca403a3c:	3c02ca40 	lui	v0,0xca40
ca403a40:	8c445184 	lw	a0,20868(v0)
ca403a44:	0e90112d 	jal	0xca4044b4 <free>
ca403a48:	00000000 	nop
ca403a4c:	3c03ca40 	lui	v1,0xca40
ca403a50:	8fc20010 	lw	v0,16(s8)
ca403a54:	ac625184 	sw	v0,20868(v1)
ca403a58:	1000fff0 	b	0xca403a1c
ca403a5c:	00000000 	nop
ca403a60:	00001021 	move	v0,zero
ca403a64:	03c0e821 	move	sp,s8
ca403a68:	8fbf001c 	lw	ra,28(sp)
ca403a6c:	8fbe0018 	lw	s8,24(sp)
ca403a70:	27bd0020 	addiu	sp,sp,32
ca403a74:	03e00008 	jr	ra
ca403a78:	00000000 	nop
ca403a7c:	27bdffe0 	addiu	sp,sp,-32
ca403a80:	afbf001c 	sw	ra,28(sp)
ca403a84:	afbe0018 	sw	s8,24(sp)
ca403a88:	03a0f021 	move	s8,sp
ca403a8c:	afc40020 	sw	a0,32(s8)
ca403a90:	8fc20020 	lw	v0,32(s8)
ca403a94:	14400005 	bnez	v0,0xca403aac
ca403a98:	00000000 	nop
ca403a9c:	2402ffea 	li	v0,-22
ca403aa0:	afc20014 	sw	v0,20(s8)
ca403aa4:	10000053 	b	0xca403bf4
ca403aa8:	00000000 	nop
ca403aac:	3c02ca40 	lui	v0,0xca40
ca403ab0:	8c425184 	lw	v0,20868(v0)
ca403ab4:	14400009 	bnez	v0,0xca403adc
ca403ab8:	00000000 	nop
ca403abc:	8fc20020 	lw	v0,32(s8)
ca403ac0:	ac400038 	sw	zero,56(v0)
ca403ac4:	3c03ca40 	lui	v1,0xca40
ca403ac8:	8fc20020 	lw	v0,32(s8)
ca403acc:	ac625184 	sw	v0,20868(v1)
ca403ad0:	afc00014 	sw	zero,20(s8)
ca403ad4:	10000047 	b	0xca403bf4
ca403ad8:	00000000 	nop
ca403adc:	8fc20020 	lw	v0,32(s8)
ca403ae0:	2443000c 	addiu	v1,v0,12
ca403ae4:	3c02ca40 	lui	v0,0xca40
ca403ae8:	8c425184 	lw	v0,20868(v0)
ca403aec:	2442000c 	addiu	v0,v0,12
ca403af0:	00602021 	move	a0,v1
ca403af4:	00402821 	move	a1,v0
ca403af8:	0e9008b4 	jal	0xca4022d0
ca403afc:	00000000 	nop
ca403b00:	0441000b 	bgez	v0,0xca403b30
ca403b04:	00000000 	nop
ca403b08:	8fc30020 	lw	v1,32(s8)
ca403b0c:	3c02ca40 	lui	v0,0xca40
ca403b10:	8c425184 	lw	v0,20868(v0)
ca403b14:	ac620038 	sw	v0,56(v1)
ca403b18:	3c03ca40 	lui	v1,0xca40
ca403b1c:	8fc20020 	lw	v0,32(s8)
ca403b20:	ac625184 	sw	v0,20868(v1)
ca403b24:	afc00014 	sw	zero,20(s8)
ca403b28:	10000032 	b	0xca403bf4
ca403b2c:	00000000 	nop
ca403b30:	3c02ca40 	lui	v0,0xca40
ca403b34:	8c425184 	lw	v0,20868(v0)
ca403b38:	afc20010 	sw	v0,16(s8)
ca403b3c:	8fc20010 	lw	v0,16(s8)
ca403b40:	8c420038 	lw	v0,56(v0)
ca403b44:	14400009 	bnez	v0,0xca403b6c
ca403b48:	00000000 	nop
ca403b4c:	8fc20020 	lw	v0,32(s8)
ca403b50:	ac400038 	sw	zero,56(v0)
ca403b54:	8fc30010 	lw	v1,16(s8)
ca403b58:	8fc20020 	lw	v0,32(s8)
ca403b5c:	ac620038 	sw	v0,56(v1)
ca403b60:	afc00014 	sw	zero,20(s8)
ca403b64:	10000023 	b	0xca403bf4
ca403b68:	00000000 	nop
ca403b6c:	8fc20020 	lw	v0,32(s8)
ca403b70:	2443000c 	addiu	v1,v0,12
ca403b74:	8fc20010 	lw	v0,16(s8)
ca403b78:	8c420038 	lw	v0,56(v0)
ca403b7c:	2442000c 	addiu	v0,v0,12
ca403b80:	00602021 	move	a0,v1
ca403b84:	00402821 	move	a1,v0
ca403b88:	0e9008b4 	jal	0xca4022d0
ca403b8c:	00000000 	nop
ca403b90:	0441000b 	bgez	v0,0xca403bc0
ca403b94:	00000000 	nop
ca403b98:	8fc30020 	lw	v1,32(s8)
ca403b9c:	8fc20010 	lw	v0,16(s8)
ca403ba0:	8c420038 	lw	v0,56(v0)
ca403ba4:	ac620038 	sw	v0,56(v1)
ca403ba8:	8fc30010 	lw	v1,16(s8)
ca403bac:	8fc20020 	lw	v0,32(s8)
ca403bb0:	ac620038 	sw	v0,56(v1)
ca403bb4:	afc00014 	sw	zero,20(s8)
ca403bb8:	1000000e 	b	0xca403bf4
ca403bbc:	00000000 	nop
ca403bc0:	8fc20010 	lw	v0,16(s8)
ca403bc4:	8c420038 	lw	v0,56(v0)
ca403bc8:	afc20010 	sw	v0,16(s8)
ca403bcc:	8fc20010 	lw	v0,16(s8)
ca403bd0:	8c420038 	lw	v0,56(v0)
ca403bd4:	1440ffe5 	bnez	v0,0xca403b6c
ca403bd8:	00000000 	nop
ca403bdc:	8fc20020 	lw	v0,32(s8)
ca403be0:	ac400038 	sw	zero,56(v0)
ca403be4:	8fc30010 	lw	v1,16(s8)
ca403be8:	8fc20020 	lw	v0,32(s8)
ca403bec:	ac620038 	sw	v0,56(v1)
ca403bf0:	afc00014 	sw	zero,20(s8)
ca403bf4:	8fc20014 	lw	v0,20(s8)
ca403bf8:	03c0e821 	move	sp,s8
ca403bfc:	8fbf001c 	lw	ra,28(sp)
ca403c00:	8fbe0018 	lw	s8,24(sp)
ca403c04:	27bd0020 	addiu	sp,sp,32
ca403c08:	03e00008 	jr	ra
ca403c0c:	00000000 	nop
ca403c10:	27bdffa0 	addiu	sp,sp,-96
ca403c14:	afbf005c 	sw	ra,92(sp)
ca403c18:	afbe0058 	sw	s8,88(sp)
ca403c1c:	03a0f021 	move	s8,sp
ca403c20:	afc40060 	sw	a0,96(s8)
ca403c24:	afc50064 	sw	a1,100(s8)
ca403c28:	8fc20060 	lw	v0,96(s8)
ca403c2c:	27c3001c 	addiu	v1,s8,28
ca403c30:	2406002c 	li	a2,44
ca403c34:	00602021 	move	a0,v1
ca403c38:	00402821 	move	a1,v0
ca403c3c:	0e901139 	jal	0xca4044e4 <memcpy>
ca403c40:	00000000 	nop
ca403c44:	27c40010 	addiu	a0,s8,16
ca403c48:	0e900e9f 	jal	0xca403a7c
ca403c4c:	00000000 	nop
ca403c50:	8fc30064 	lw	v1,100(s8)
ca403c54:	8fc20048 	lw	v0,72(s8)
ca403c58:	ac620000 	sw	v0,0(v1)
ca403c5c:	27c40010 	addiu	a0,s8,16
ca403c60:	0e900f2a 	jal	0xca403ca8
ca403c64:	00000000 	nop
ca403c68:	8fc20064 	lw	v0,100(s8)
ca403c6c:	8c420000 	lw	v0,0(v0)
ca403c70:	14400005 	bnez	v0,0xca403c88
ca403c74:	00000000 	nop
ca403c78:	2402fffe 	li	v0,-2
ca403c7c:	afc20050 	sw	v0,80(s8)
ca403c80:	10000002 	b	0xca403c8c
ca403c84:	00000000 	nop
ca403c88:	afc00050 	sw	zero,80(s8)
ca403c8c:	8fc20050 	lw	v0,80(s8)
ca403c90:	03c0e821 	move	sp,s8
ca403c94:	8fbf005c 	lw	ra,92(sp)
ca403c98:	8fbe0058 	lw	s8,88(sp)
ca403c9c:	27bd0060 	addiu	sp,sp,96
ca403ca0:	03e00008 	jr	ra
ca403ca4:	00000000 	nop
ca403ca8:	27bdfff0 	addiu	sp,sp,-16
ca403cac:	afbe0008 	sw	s8,8(sp)
ca403cb0:	03a0f021 	move	s8,sp
ca403cb4:	afc40010 	sw	a0,16(s8)
ca403cb8:	8fc20010 	lw	v0,16(s8)
ca403cbc:	14400005 	bnez	v0,0xca403cd4
ca403cc0:	00000000 	nop
ca403cc4:	2402ffea 	li	v0,-22
ca403cc8:	afc20004 	sw	v0,4(s8)
ca403ccc:	10000038 	b	0xca403db0
ca403cd0:	00000000 	nop
ca403cd4:	3c02ca40 	lui	v0,0xca40
ca403cd8:	8c425184 	lw	v0,20868(v0)
ca403cdc:	14400005 	bnez	v0,0xca403cf4
ca403ce0:	00000000 	nop
ca403ce4:	2402fffe 	li	v0,-2
ca403ce8:	afc20004 	sw	v0,4(s8)
ca403cec:	10000030 	b	0xca403db0
ca403cf0:	00000000 	nop
ca403cf4:	3c02ca40 	lui	v0,0xca40
ca403cf8:	8c435184 	lw	v1,20868(v0)
ca403cfc:	8fc20010 	lw	v0,16(s8)
ca403d00:	14620009 	bne	v1,v0,0xca403d28
ca403d04:	00000000 	nop
ca403d08:	3c03ca40 	lui	v1,0xca40
ca403d0c:	3c02ca40 	lui	v0,0xca40
ca403d10:	8c425184 	lw	v0,20868(v0)
ca403d14:	8c420038 	lw	v0,56(v0)
ca403d18:	ac625184 	sw	v0,20868(v1)
ca403d1c:	afc00004 	sw	zero,4(s8)
ca403d20:	10000023 	b	0xca403db0
ca403d24:	00000000 	nop
ca403d28:	3c02ca40 	lui	v0,0xca40
ca403d2c:	8c425184 	lw	v0,20868(v0)
ca403d30:	8c420038 	lw	v0,56(v0)
ca403d34:	14400005 	bnez	v0,0xca403d4c
ca403d38:	00000000 	nop
ca403d3c:	2402fffe 	li	v0,-2
ca403d40:	afc20004 	sw	v0,4(s8)
ca403d44:	1000001a 	b	0xca403db0
ca403d48:	00000000 	nop
ca403d4c:	3c02ca40 	lui	v0,0xca40
ca403d50:	8c425184 	lw	v0,20868(v0)
ca403d54:	afc20000 	sw	v0,0(s8)
ca403d58:	8fc20000 	lw	v0,0(s8)
ca403d5c:	8c430038 	lw	v1,56(v0)
ca403d60:	8fc20010 	lw	v0,16(s8)
ca403d64:	14620009 	bne	v1,v0,0xca403d8c
ca403d68:	00000000 	nop
ca403d6c:	8fc30000 	lw	v1,0(s8)
ca403d70:	8fc20000 	lw	v0,0(s8)
ca403d74:	8c420038 	lw	v0,56(v0)
ca403d78:	8c420038 	lw	v0,56(v0)
ca403d7c:	ac620038 	sw	v0,56(v1)
ca403d80:	afc00004 	sw	zero,4(s8)
ca403d84:	1000000a 	b	0xca403db0
ca403d88:	00000000 	nop
ca403d8c:	8fc20000 	lw	v0,0(s8)
ca403d90:	8c420038 	lw	v0,56(v0)
ca403d94:	afc20000 	sw	v0,0(s8)
ca403d98:	8fc20000 	lw	v0,0(s8)
ca403d9c:	8c420038 	lw	v0,56(v0)
ca403da0:	1440ffed 	bnez	v0,0xca403d58
ca403da4:	00000000 	nop
ca403da8:	2402fffe 	li	v0,-2
ca403dac:	afc20004 	sw	v0,4(s8)
ca403db0:	8fc20004 	lw	v0,4(s8)
ca403db4:	03c0e821 	move	sp,s8
ca403db8:	8fbe0008 	lw	s8,8(sp)
ca403dbc:	27bd0010 	addiu	sp,sp,16
ca403dc0:	03e00008 	jr	ra
ca403dc4:	00000000 	nop
ca403dc8:	27bdffe0 	addiu	sp,sp,-32
ca403dcc:	afbf001c 	sw	ra,28(sp)
ca403dd0:	afbe0018 	sw	s8,24(sp)
ca403dd4:	03a0f021 	move	s8,sp
ca403dd8:	afc40020 	sw	a0,32(s8)
ca403ddc:	afc50024 	sw	a1,36(s8)
ca403de0:	afc60028 	sw	a2,40(s8)
ca403de4:	8fc20024 	lw	v0,36(s8)
ca403de8:	10400004 	beqz	v0,0xca403dfc
ca403dec:	00000000 	nop
ca403df0:	8fc20028 	lw	v0,40(s8)
ca403df4:	14400005 	bnez	v0,0xca403e0c
ca403df8:	00000000 	nop
ca403dfc:	2402ffea 	li	v0,-22
ca403e00:	afc20014 	sw	v0,20(s8)
ca403e04:	1000005a 	b	0xca403f70
ca403e08:	00000000 	nop
ca403e0c:	8fc20028 	lw	v0,40(s8)
ca403e10:	8c420000 	lw	v0,0(v0)
ca403e14:	14400039 	bnez	v0,0xca403efc
ca403e18:	00000000 	nop
ca403e1c:	3c02ca40 	lui	v0,0xca40
ca403e20:	8c425184 	lw	v0,20868(v0)
ca403e24:	14400005 	bnez	v0,0xca403e3c
ca403e28:	00000000 	nop
ca403e2c:	2402fffe 	li	v0,-2
ca403e30:	afc20014 	sw	v0,20(s8)
ca403e34:	1000004e 	b	0xca403f70
ca403e38:	00000000 	nop
ca403e3c:	3c02ca40 	lui	v0,0xca40
ca403e40:	8c425184 	lw	v0,20868(v0)
ca403e44:	afc20010 	sw	v0,16(s8)
ca403e48:	8fc20010 	lw	v0,16(s8)
ca403e4c:	2442000c 	addiu	v0,v0,12
ca403e50:	00402021 	move	a0,v0
ca403e54:	8fc50020 	lw	a1,32(s8)
ca403e58:	0e9008b4 	jal	0xca4022d0
ca403e5c:	00000000 	nop
ca403e60:	1440001c 	bnez	v0,0xca403ed4
ca403e64:	00000000 	nop
ca403e68:	8fc30024 	lw	v1,36(s8)
ca403e6c:	8fc20010 	lw	v0,16(s8)
ca403e70:	ac620000 	sw	v0,0(v1)
ca403e74:	8fc20010 	lw	v0,16(s8)
ca403e78:	8c420038 	lw	v0,56(v0)
ca403e7c:	10400012 	beqz	v0,0xca403ec8
ca403e80:	00000000 	nop
ca403e84:	8fc20010 	lw	v0,16(s8)
ca403e88:	8c420038 	lw	v0,56(v0)
ca403e8c:	2442000c 	addiu	v0,v0,12
ca403e90:	00402021 	move	a0,v0
ca403e94:	8fc50020 	lw	a1,32(s8)
ca403e98:	0e9008b4 	jal	0xca4022d0
ca403e9c:	00000000 	nop
ca403ea0:	14400009 	bnez	v0,0xca403ec8
ca403ea4:	00000000 	nop
ca403ea8:	8fc20028 	lw	v0,40(s8)
ca403eac:	8fc30010 	lw	v1,16(s8)
ca403eb0:	8c630038 	lw	v1,56(v1)
ca403eb4:	ac430000 	sw	v1,0(v0)
ca403eb8:	2402fff5 	li	v0,-11
ca403ebc:	afc20014 	sw	v0,20(s8)
ca403ec0:	1000002b 	b	0xca403f70
ca403ec4:	00000000 	nop
ca403ec8:	afc00014 	sw	zero,20(s8)
ca403ecc:	10000028 	b	0xca403f70
ca403ed0:	00000000 	nop
ca403ed4:	8fc20010 	lw	v0,16(s8)
ca403ed8:	8c420038 	lw	v0,56(v0)
ca403edc:	afc20010 	sw	v0,16(s8)
ca403ee0:	8fc20010 	lw	v0,16(s8)
ca403ee4:	1440ffd8 	bnez	v0,0xca403e48
ca403ee8:	00000000 	nop
ca403eec:	2402fffe 	li	v0,-2
ca403ef0:	afc20014 	sw	v0,20(s8)
ca403ef4:	1000001e 	b	0xca403f70
ca403ef8:	00000000 	nop
ca403efc:	8fc20028 	lw	v0,40(s8)
ca403f00:	8c420000 	lw	v0,0(v0)
ca403f04:	afc20010 	sw	v0,16(s8)
ca403f08:	8fc30024 	lw	v1,36(s8)
ca403f0c:	8fc20010 	lw	v0,16(s8)
ca403f10:	ac620000 	sw	v0,0(v1)
ca403f14:	8fc20010 	lw	v0,16(s8)
ca403f18:	8c420038 	lw	v0,56(v0)
ca403f1c:	afc20010 	sw	v0,16(s8)
ca403f20:	8fc20010 	lw	v0,16(s8)
ca403f24:	10400011 	beqz	v0,0xca403f6c
ca403f28:	00000000 	nop
ca403f2c:	3c02ca40 	lui	v0,0xca40
ca403f30:	8c425184 	lw	v0,20868(v0)
ca403f34:	2442000c 	addiu	v0,v0,12
ca403f38:	00402021 	move	a0,v0
ca403f3c:	8fc50020 	lw	a1,32(s8)
ca403f40:	0e9008b4 	jal	0xca4022d0
ca403f44:	00000000 	nop
ca403f48:	14400008 	bnez	v0,0xca403f6c
ca403f4c:	00000000 	nop
ca403f50:	8fc30028 	lw	v1,40(s8)
ca403f54:	8fc20010 	lw	v0,16(s8)
ca403f58:	ac620000 	sw	v0,0(v1)
ca403f5c:	2402fff5 	li	v0,-11
ca403f60:	afc20014 	sw	v0,20(s8)
ca403f64:	10000002 	b	0xca403f70
ca403f68:	00000000 	nop
ca403f6c:	afc00014 	sw	zero,20(s8)
ca403f70:	8fc20014 	lw	v0,20(s8)
ca403f74:	03c0e821 	move	sp,s8
ca403f78:	8fbf001c 	lw	ra,28(sp)
ca403f7c:	8fbe0018 	lw	s8,24(sp)
ca403f80:	27bd0020 	addiu	sp,sp,32
ca403f84:	03e00008 	jr	ra
ca403f88:	00000000 	nop
ca403f8c:	27bdffe8 	addiu	sp,sp,-24
ca403f90:	afbe0010 	sw	s8,16(sp)
ca403f94:	03a0f021 	move	s8,sp
ca403f98:	afc40018 	sw	a0,24(s8)
ca403f9c:	8fc20018 	lw	v0,24(s8)
ca403fa0:	ac400000 	sw	zero,0(v0)
ca403fa4:	3c02ca40 	lui	v0,0xca40
ca403fa8:	8c425184 	lw	v0,20868(v0)
ca403fac:	afc20004 	sw	v0,4(s8)
ca403fb0:	3c02ca40 	lui	v0,0xca40
ca403fb4:	8c425184 	lw	v0,20868(v0)
ca403fb8:	14400005 	bnez	v0,0xca403fd0
ca403fbc:	00000000 	nop
ca403fc0:	2402fffe 	li	v0,-2
ca403fc4:	afc20008 	sw	v0,8(s8)
ca403fc8:	10000057 	b	0xca404128
ca403fcc:	00000000 	nop
ca403fd0:	3c02ca40 	lui	v0,0xca40
ca403fd4:	8c425184 	lw	v0,20868(v0)
ca403fd8:	8c43000c 	lw	v1,12(v0)
ca403fdc:	24020001 	li	v0,1
ca403fe0:	14620014 	bne	v1,v0,0xca404034
ca403fe4:	00000000 	nop
ca403fe8:	8fc30018 	lw	v1,24(s8)
ca403fec:	3c02ca40 	lui	v0,0xca40
ca403ff0:	8c425184 	lw	v0,20868(v0)
ca403ff4:	ac620000 	sw	v0,0(v1)
ca403ff8:	8fc20018 	lw	v0,24(s8)
ca403ffc:	8c420000 	lw	v0,0(v0)
ca404000:	afc20004 	sw	v0,4(s8)
ca404004:	3c03ca40 	lui	v1,0xca40
ca404008:	3c02ca40 	lui	v0,0xca40
ca40400c:	8c425184 	lw	v0,20868(v0)
ca404010:	8c420038 	lw	v0,56(v0)
ca404014:	ac625184 	sw	v0,20868(v1)
ca404018:	3c02ca40 	lui	v0,0xca40
ca40401c:	8c425184 	lw	v0,20868(v0)
ca404020:	14400004 	bnez	v0,0xca404034
ca404024:	00000000 	nop
ca404028:	afc00008 	sw	zero,8(s8)
ca40402c:	1000003e 	b	0xca404128
ca404030:	00000000 	nop
ca404034:	3c02ca40 	lui	v0,0xca40
ca404038:	8c425184 	lw	v0,20868(v0)
ca40403c:	8c420038 	lw	v0,56(v0)
ca404040:	14400005 	bnez	v0,0xca404058
ca404044:	00000000 	nop
ca404048:	2402fffe 	li	v0,-2
ca40404c:	afc20008 	sw	v0,8(s8)
ca404050:	10000035 	b	0xca404128
ca404054:	00000000 	nop
ca404058:	3c02ca40 	lui	v0,0xca40
ca40405c:	8c425184 	lw	v0,20868(v0)
ca404060:	afc20000 	sw	v0,0(s8)
ca404064:	8fc20000 	lw	v0,0(s8)
ca404068:	8c420038 	lw	v0,56(v0)
ca40406c:	8c43000c 	lw	v1,12(v0)
ca404070:	24020001 	li	v0,1
ca404074:	1462001c 	bne	v1,v0,0xca4040e8
ca404078:	00000000 	nop
ca40407c:	8fc20018 	lw	v0,24(s8)
ca404080:	8c420000 	lw	v0,0(v0)
ca404084:	1440000a 	bnez	v0,0xca4040b0
ca404088:	00000000 	nop
ca40408c:	8fc30018 	lw	v1,24(s8)
ca404090:	8fc20000 	lw	v0,0(s8)
ca404094:	8c420038 	lw	v0,56(v0)
ca404098:	ac620000 	sw	v0,0(v1)
ca40409c:	8fc20018 	lw	v0,24(s8)
ca4040a0:	8c420000 	lw	v0,0(v0)
ca4040a4:	afc20004 	sw	v0,4(s8)
ca4040a8:	10000008 	b	0xca4040cc
ca4040ac:	00000000 	nop
ca4040b0:	8fc30004 	lw	v1,4(s8)
ca4040b4:	8fc20000 	lw	v0,0(s8)
ca4040b8:	8c420038 	lw	v0,56(v0)
ca4040bc:	ac620038 	sw	v0,56(v1)
ca4040c0:	8fc20004 	lw	v0,4(s8)
ca4040c4:	8c420038 	lw	v0,56(v0)
ca4040c8:	afc20004 	sw	v0,4(s8)
ca4040cc:	8fc30000 	lw	v1,0(s8)
ca4040d0:	8fc20000 	lw	v0,0(s8)
ca4040d4:	8c420038 	lw	v0,56(v0)
ca4040d8:	8c420038 	lw	v0,56(v0)
ca4040dc:	ac620038 	sw	v0,56(v1)
ca4040e0:	10000004 	b	0xca4040f4
ca4040e4:	00000000 	nop
ca4040e8:	8fc20000 	lw	v0,0(s8)
ca4040ec:	8c420038 	lw	v0,56(v0)
ca4040f0:	afc20000 	sw	v0,0(s8)
ca4040f4:	8fc20000 	lw	v0,0(s8)
ca4040f8:	8c420038 	lw	v0,56(v0)
ca4040fc:	1440ffd9 	bnez	v0,0xca404064
ca404100:	00000000 	nop
ca404104:	8fc20018 	lw	v0,24(s8)
ca404108:	8c420000 	lw	v0,0(v0)
ca40410c:	14400005 	bnez	v0,0xca404124
ca404110:	00000000 	nop
ca404114:	2402fffe 	li	v0,-2
ca404118:	afc20008 	sw	v0,8(s8)
ca40411c:	10000002 	b	0xca404128
ca404120:	00000000 	nop
ca404124:	afc00008 	sw	zero,8(s8)
ca404128:	8fc20008 	lw	v0,8(s8)
ca40412c:	03c0e821 	move	sp,s8
ca404130:	8fbe0010 	lw	s8,16(sp)
ca404134:	27bd0018 	addiu	sp,sp,24
ca404138:	03e00008 	jr	ra
ca40413c:	00000000 	nop
ca404140:	27bdffd8 	addiu	sp,sp,-40
ca404144:	afbf0024 	sw	ra,36(sp)
ca404148:	afbe0020 	sw	s8,32(sp)
ca40414c:	03a0f021 	move	s8,sp
ca404150:	afc40028 	sw	a0,40(s8)
ca404154:	8fc20028 	lw	v0,40(s8)
ca404158:	14400005 	bnez	v0,0xca404170
ca40415c:	00000000 	nop
ca404160:	2402ffea 	li	v0,-22
ca404164:	afc20018 	sw	v0,24(s8)
ca404168:	10000025 	b	0xca404200
ca40416c:	00000000 	nop
ca404170:	8fc20028 	lw	v0,40(s8)
ca404174:	14400003 	bnez	v0,0xca404184
ca404178:	00000000 	nop
ca40417c:	1000001f 	b	0xca4041fc
ca404180:	00000000 	nop
ca404184:	8fc20028 	lw	v0,40(s8)
ca404188:	2442000c 	addiu	v0,v0,12
ca40418c:	00402021 	move	a0,v0
ca404190:	0e9007de 	jal	0xca401f78
ca404194:	00000000 	nop
ca404198:	10400006 	beqz	v0,0xca4041b4
ca40419c:	00000000 	nop
ca4041a0:	8fc20028 	lw	v0,40(s8)
ca4041a4:	8c420038 	lw	v0,56(v0)
ca4041a8:	afc20028 	sw	v0,40(s8)
ca4041ac:	1000fff0 	b	0xca404170
ca4041b0:	00000000 	nop
ca4041b4:	8fc20028 	lw	v0,40(s8)
ca4041b8:	8c420038 	lw	v0,56(v0)
ca4041bc:	afc20014 	sw	v0,20(s8)
ca4041c0:	8fc40028 	lw	a0,40(s8)
ca4041c4:	0e900e9f 	jal	0xca403a7c
ca4041c8:	00000000 	nop
ca4041cc:	afc20010 	sw	v0,16(s8)
ca4041d0:	8fc20010 	lw	v0,16(s8)
ca4041d4:	10400005 	beqz	v0,0xca4041ec
ca4041d8:	00000000 	nop
ca4041dc:	8fc20010 	lw	v0,16(s8)
ca4041e0:	afc20018 	sw	v0,24(s8)
ca4041e4:	10000006 	b	0xca404200
ca4041e8:	00000000 	nop
ca4041ec:	8fc20014 	lw	v0,20(s8)
ca4041f0:	afc20028 	sw	v0,40(s8)
ca4041f4:	1000ffde 	b	0xca404170
ca4041f8:	00000000 	nop
ca4041fc:	afc00018 	sw	zero,24(s8)
ca404200:	8fc20018 	lw	v0,24(s8)
ca404204:	03c0e821 	move	sp,s8
ca404208:	8fbf0024 	lw	ra,36(sp)
ca40420c:	8fbe0020 	lw	s8,32(sp)
ca404210:	27bd0028 	addiu	sp,sp,40
ca404214:	03e00008 	jr	ra
ca404218:	00000000 	nop
ca40421c:	27bdffd8 	addiu	sp,sp,-40
ca404220:	afbf0024 	sw	ra,36(sp)
ca404224:	afbe0020 	sw	s8,32(sp)
ca404228:	03a0f021 	move	s8,sp
ca40422c:	afc40028 	sw	a0,40(s8)
ca404230:	27c20014 	addiu	v0,s8,20
ca404234:	8fc40028 	lw	a0,40(s8)
ca404238:	00402821 	move	a1,v0
ca40423c:	0e900f04 	jal	0xca403c10
ca404240:	00000000 	nop
ca404244:	afc20010 	sw	v0,16(s8)
ca404248:	8fc20010 	lw	v0,16(s8)
ca40424c:	10400005 	beqz	v0,0xca404264
ca404250:	00000000 	nop
ca404254:	8fc20010 	lw	v0,16(s8)
ca404258:	afc20018 	sw	v0,24(s8)
ca40425c:	10000009 	b	0xca404284
ca404260:	00000000 	nop
ca404264:	8fc20014 	lw	v0,20(s8)
ca404268:	2442000c 	addiu	v0,v0,12
ca40426c:	00402021 	move	a0,v0
ca404270:	0e9002dc 	jal	0xca400b70
ca404274:	00000000 	nop
ca404278:	afc20010 	sw	v0,16(s8)
ca40427c:	8fc20010 	lw	v0,16(s8)
ca404280:	afc20018 	sw	v0,24(s8)
ca404284:	8fc20018 	lw	v0,24(s8)
ca404288:	03c0e821 	move	sp,s8
ca40428c:	8fbf0024 	lw	ra,36(sp)
ca404290:	8fbe0020 	lw	s8,32(sp)
ca404294:	27bd0028 	addiu	sp,sp,40
ca404298:	03e00008 	jr	ra
ca40429c:	00000000 	nop

ca4042a0 <alarm_reset_next>:
ca4042a0:	27bdffa8 	addiu	sp,sp,-88
ca4042a4:	afbf0054 	sw	ra,84(sp)
ca4042a8:	afbe0050 	sw	s8,80(sp)
ca4042ac:	03a0f021 	move	s8,sp
ca4042b0:	0e900843 	jal	0xca40210c
ca4042b4:	00000000 	nop
ca4042b8:	27c40010 	addiu	a0,s8,16
ca4042bc:	0e900fe3 	jal	0xca403f8c
ca4042c0:	00000000 	nop
ca4042c4:	afc2004c 	sw	v0,76(s8)
ca4042c8:	8fc2004c 	lw	v0,76(s8)
ca4042cc:	14400004 	bnez	v0,0xca4042e0
ca4042d0:	00000000 	nop
ca4042d4:	8fc40010 	lw	a0,16(s8)
ca4042d8:	0e901050 	jal	0xca404140
ca4042dc:	00000000 	nop
ca4042e0:	27c20018 	addiu	v0,s8,24
ca4042e4:	00402021 	move	a0,v0
ca4042e8:	0e900891 	jal	0xca402244
ca4042ec:	00000000 	nop
ca4042f0:	27c20018 	addiu	v0,s8,24
ca4042f4:	27c30048 	addiu	v1,s8,72
ca4042f8:	00402021 	move	a0,v0
ca4042fc:	00602821 	move	a1,v1
ca404300:	0e900f04 	jal	0xca403c10
ca404304:	00000000 	nop
ca404308:	afc2004c 	sw	v0,76(s8)
ca40430c:	8fc2004c 	lw	v0,76(s8)
ca404310:	14400007 	bnez	v0,0xca404330
ca404314:	00000000 	nop
ca404318:	8fc20048 	lw	v0,72(s8)
ca40431c:	2442000c 	addiu	v0,v0,12
ca404320:	00402021 	move	a0,v0
ca404324:	0e9002dc 	jal	0xca400b70
ca404328:	00000000 	nop
ca40432c:	afc2004c 	sw	v0,76(s8)
ca404330:	8fc2004c 	lw	v0,76(s8)
ca404334:	03c0e821 	move	sp,s8
ca404338:	8fbf0054 	lw	ra,84(sp)
ca40433c:	8fbe0050 	lw	s8,80(sp)
ca404340:	27bd0058 	addiu	sp,sp,88
ca404344:	03e00008 	jr	ra
ca404348:	00000000 	nop
ca40434c:	27bdffc8 	addiu	sp,sp,-56
ca404350:	afbf0034 	sw	ra,52(sp)
ca404354:	afbe0030 	sw	s8,48(sp)
ca404358:	03a0f021 	move	s8,sp
ca40435c:	afc40038 	sw	a0,56(s8)
ca404360:	afc5003c 	sw	a1,60(s8)
ca404364:	afc60040 	sw	a2,64(s8)
ca404368:	afc00014 	sw	zero,20(s8)
ca40436c:	afc00024 	sw	zero,36(s8)
ca404370:	27c2001c 	addiu	v0,s8,28
ca404374:	27c30024 	addiu	v1,s8,36
ca404378:	8fc40038 	lw	a0,56(s8)
ca40437c:	00402821 	move	a1,v0
ca404380:	00603021 	move	a2,v1
ca404384:	0e900f72 	jal	0xca403dc8
ca404388:	00000000 	nop
ca40438c:	afc20010 	sw	v0,16(s8)
ca404390:	8fc30010 	lw	v1,16(s8)
ca404394:	2402fff5 	li	v0,-11
ca404398:	10620008 	beq	v1,v0,0xca4043bc
ca40439c:	00000000 	nop
ca4043a0:	8fc20010 	lw	v0,16(s8)
ca4043a4:	10400005 	beqz	v0,0xca4043bc
ca4043a8:	00000000 	nop
ca4043ac:	8fc20010 	lw	v0,16(s8)
ca4043b0:	afc20028 	sw	v0,40(s8)
ca4043b4:	10000032 	b	0xca404480
ca4043b8:	00000000 	nop
ca4043bc:	27c20020 	addiu	v0,s8,32
ca4043c0:	8fc4003c 	lw	a0,60(s8)
ca4043c4:	00402821 	move	a1,v0
ca4043c8:	0e900f04 	jal	0xca403c10
ca4043cc:	00000000 	nop
ca4043d0:	8fc2001c 	lw	v0,28(s8)
ca4043d4:	10400026 	beqz	v0,0xca404470
ca4043d8:	00000000 	nop
ca4043dc:	8fc3001c 	lw	v1,28(s8)
ca4043e0:	8fc20020 	lw	v0,32(s8)
ca4043e4:	10620022 	beq	v1,v0,0xca404470
ca4043e8:	00000000 	nop
ca4043ec:	8fc20040 	lw	v0,64(s8)
ca4043f0:	8fc4001c 	lw	a0,28(s8)
ca4043f4:	0040f809 	jalr	v0
ca4043f8:	00000000 	nop
ca4043fc:	8fc2001c 	lw	v0,28(s8)
ca404400:	afc20018 	sw	v0,24(s8)
ca404404:	8fc2001c 	lw	v0,28(s8)
ca404408:	8c420038 	lw	v0,56(v0)
ca40440c:	afc2001c 	sw	v0,28(s8)
ca404410:	8fc20018 	lw	v0,24(s8)
ca404414:	8c43000c 	lw	v1,12(v0)
ca404418:	24020001 	li	v0,1
ca40441c:	1462ffec 	bne	v1,v0,0xca4043d0
ca404420:	00000000 	nop
ca404424:	8fc40018 	lw	a0,24(s8)
ca404428:	0e900f2a 	jal	0xca403ca8
ca40442c:	00000000 	nop
ca404430:	8fc20014 	lw	v0,20(s8)
ca404434:	14400007 	bnez	v0,0xca404454
ca404438:	00000000 	nop
ca40443c:	8fc20018 	lw	v0,24(s8)
ca404440:	afc20014 	sw	v0,20(s8)
ca404444:	8fc20014 	lw	v0,20(s8)
ca404448:	ac400038 	sw	zero,56(v0)
ca40444c:	1000ffe0 	b	0xca4043d0
ca404450:	00000000 	nop
ca404454:	8fc20018 	lw	v0,24(s8)
ca404458:	8fc30014 	lw	v1,20(s8)
ca40445c:	ac430038 	sw	v1,56(v0)
ca404460:	8fc20018 	lw	v0,24(s8)
ca404464:	afc20014 	sw	v0,20(s8)
ca404468:	1000ffd9 	b	0xca4043d0
ca40446c:	00000000 	nop
ca404470:	8fc40014 	lw	a0,20(s8)
ca404474:	0e901050 	jal	0xca404140
ca404478:	00000000 	nop
ca40447c:	afc00028 	sw	zero,40(s8)
ca404480:	8fc20028 	lw	v0,40(s8)
ca404484:	03c0e821 	move	sp,s8
ca404488:	8fbf0034 	lw	ra,52(sp)
ca40448c:	8fbe0030 	lw	s8,48(sp)
ca404490:	27bd0038 	addiu	sp,sp,56
ca404494:	03e00008 	jr	ra
ca404498:	00000000 	nop
ca40449c:	3c030001 	lui	v1,0x1
ca4044a0:	34630032 	ori	v1,v1,0x32
ca4044a4:	0000000c 	syscall	# syscall 0x00010032 printf
ca4044a8:	3c030001 	lui	v1,0x1
ca4044ac:	3463003a 	ori	v1,v1,0x3a
ca4044b0:	0000000c 	syscall	# syscall 0x0001003a malloc
ca4044b4:	3c030001 	lui	v1,0x1
ca4044b8:	3463003b 	ori	v1,v1,0x3b
ca4044bc:	0000000c 	syscall	# syscall 0x0001003b free
ca4044c0:	3c030002 	lui	v1,0x2
ca4044c4:	34630001 	ori	v1,v1,0x1
ca4044c8:	0000000c 	syscall	# syscall 0x00020001 os_cpu_store_sr
ca4044cc:	3c030002 	lui	v1,0x2
ca4044d0:	34630017 	ori	v1,v1,0x17
ca4044d4:	0000000c 	syscall	# syscall 0x00020017 request_irq
ca4044d8:	3c030002 	lui	v1,0x2
ca4044dc:	34630018 	ori	v1,v1,0x18
ca4044e0:	0000000c 	syscall	# syscall 0x00020018 free_irq
ca4044e4:	3c030002 	lui	v1,0x2
ca4044e8:	34630002 	ori	v1,v1,0x2
ca4044ec:	0000000c 	syscall	# syscall 0x00020002 memcpy
ca4044f0:	3c030002 	lui	v1,0x2
ca4044f4:	34630003 	ori	v1,v1,0x3
ca4044f8:	0000000c 	syscall	# syscall 0x00020003 memset
ca4044fc:	3c030002 	lui	v1,0x2
ca404500:	34630025 	ori	v1,v1,0x25
ca404504:	0000000c 	syscall	# syscall 0x00020025 register_chrdev
ca404508:	3c030002 	lui	v1,0x2
ca40450c:	34630026 	ori	v1,v1,0x26
ca404510:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev
ca404514:	3c030002 	lui	v1,0x2
ca404518:	34630032 	ori	v1,v1,0x32
ca40451c:	0000000c 	syscall	# syscall 0x00020032 driver_register
ca404520:	3c030002 	lui	v1,0x2
ca404524:	34630033 	ori	v1,v1,0x33
ca404528:	0000000c 	syscall	# syscall 0x00020033 driver_unregister
ca40452c:	3c030002 	lui	v1,0x2
ca404530:	3463003e 	ori	v1,v1,0x3e
ca404534:	0000000c 	syscall	# syscall 0x0002003e kernel_sym
ca404538:	3c030002 	lui	v1,0x2
ca40453c:	0000000c 	syscall	# syscall 0x00020000 os_cpu_save_sr
ca404540:	3c030002 	lui	v1,0x2
ca404544:	34630062 	ori	v1,v1,0x62
ca404548:	0000000c 	syscall	# syscall 0x00020062 printk
ca40454c:	65707974 	.word	0x65707974
ca404550:	2c64253d 	sltiu	a0,v1,9533
ca404554:	74616420 	jalx	0xc1859080
ca404558:	255b3d65 	addiu	k1,t2,15717
ca40455c:	64252c64 	.word	0x64252c64
ca404560:	5d64252c 	.word	0x5d64252c
ca404564:	6577202c 	.word	0x6577202c
ca404568:	5b3d6b65 	.word	0x5b3d6b65
ca40456c:	252c6425 	addiu	t4,t1,25637
ca404570:	64252c64 	.word	0x64252c64
ca404574:	2c64252c 	sltiu	a0,v1,9516
ca404578:	252c6425 	addiu	t4,t1,25637
ca40457c:	64252c64 	.word	0x64252c64
ca404580:	74202c5d 	jalx	0xc080b174
ca404584:	3d656d69 	.word	0x3d656d69
ca404588:	2c64255b 	sltiu	a0,v1,9563
ca40458c:	252c6425 	addiu	t4,t1,25637
ca404590:	000a5d64 	.word	0xa5d64
ca404594:	2077656e 	addi	s7,v1,25966
ca404598:	72616c61 	.word	0x72616c61
ca40459c:	7265206d 	.word	0x7265206d
ca4045a0:	0a726f72 	j	0xc9c9bdc8
ca4045a4:	00000000 	nop
ca4045a8:	2077656e 	addi	s7,v1,25966
ca4045ac:	65646f6d 	.word	0x65646f6d
ca4045b0:	3d6f6e5f 	.word	0x3d6f6e5f
ca4045b4:	632c6425 	.word	0x632c6425
ca4045b8:	6b636f6c 	.word	0x6b636f6c
ca4045bc:	3d6f6e5f 	.word	0x3d6f6e5f
ca4045c0:	000a6425 	.word	0xa6425
ca4045c4:	69646f6d 	.word	0x69646f6d
ca4045c8:	61207966 	.word	0x61207966
ca4045cc:	6d72616c 	.word	0x6d72616c
ca4045d0:	72726520 	.word	0x72726520
ca4045d4:	000a726f 	.word	0xa726f
ca4045d8:	69646f6d 	.word	0x69646f6d
ca4045dc:	6d207966 	.word	0x6d207966
ca4045e0:	5f65646f 	.word	0x5f65646f
ca4045e4:	253d6f6e 	addiu	sp,t1,28526
ca4045e8:	6c632c64 	.word	0x6c632c64
ca4045ec:	5f6b636f 	.word	0x5f6b636f
ca4045f0:	253d6f6e 	addiu	sp,t1,28526
ca4045f4:	00000a64 	.word	0xa64
ca4045f8:	656c6564 	.word	0x656c6564
ca4045fc:	61206574 	.word	0x61206574
ca404600:	6d72616c 	.word	0x6d72616c
ca404604:	72726520 	.word	0x72726520
ca404608:	000a726f 	.word	0xa726f
ca40460c:	656c6564 	.word	0x656c6564
ca404610:	6d206574 	.word	0x6d206574
ca404614:	5f65646f 	.word	0x5f65646f
ca404618:	253d6f6e 	addiu	sp,t1,28526
ca40461c:	6c632c64 	.word	0x6c632c64
ca404620:	5f6b636f 	.word	0x5f6b636f
ca404624:	253d6f6e 	addiu	sp,t1,28526
ca404628:	00000a64 	.word	0xa64
ca40462c:	20746567 	addi	s4,v1,25959
ca404630:	72616c61 	.word	0x72616c61
ca404634:	7265206d 	.word	0x7265206d
ca404638:	0a726f72 	j	0xc9c9bdc8
ca40463c:	00000000 	nop
ca404640:	20746567 	addi	s4,v1,25959
ca404644:	65646f6d 	.word	0x65646f6d
ca404648:	3d6f6e5f 	.word	0x3d6f6e5f
ca40464c:	632c6425 	.word	0x632c6425
ca404650:	6b636f6c 	.word	0x6b636f6c
ca404654:	3d6f6e5f 	.word	0x3d6f6e5f
ca404658:	000a6425 	.word	0xa6425
ca40465c:	72657571 	.word	0x72657571
ca404660:	6c612079 	.word	0x6c612079
ca404664:	206d7261 	addi	t5,v1,29281
ca404668:	6f727265 	.word	0x6f727265
ca40466c:	00000a72 	tlt	zero,zero,0x29
ca404670:	72657571 	.word	0x72657571
ca404674:	6f6d2079 	.word	0x6f6d2079
ca404678:	6e5f6564 	.word	0x6e5f6564
ca40467c:	64253d6f 	.word	0x64253d6f
ca404680:	6f6c632c 	.word	0x6f6c632c
ca404684:	6e5f6b63 	.word	0x6e5f6b63
ca404688:	64253d6f 	.word	0x64253d6f
ca40468c:	6b61772c 	.word	0x6b61772c
ca404690:	3d707565 	.word	0x3d707565
ca404694:	000a6425 	.word	0xa6425
ca404698:	65736572 	.word	0x65736572
ca40469c:	6c612074 	.word	0x6c612074
ca4046a0:	0a6d7261 	j	0xc9b5c984
ca4046a4:	00000000 	nop

ca4046a8 <alarm_ioctl_table>:
ca4046a8:	ca40018c 	lwc2	$0,396(s2)
ca4046ac:	ca400200 	lwc2	$0,512(s2)
ca4046b0:	ca400280 	lwc2	$0,640(s2)
ca4046b4:	ca4002e0 	lwc2	$0,736(s2)
ca4046b8:	ca400340 	lwc2	$0,832(s2)
ca4046bc:	ca4003d4 	lwc2	$0,980(s2)
ca4046c0:	ca4003f8 	lwc2	$0,1016(s2)
ca4046c4:	ca400410 	lwc2	$0,1040(s2)
ca4046c8:	72616c61 	.word	0x72616c61
ca4046cc:	0000006d 	.word	0x6d
ca4046d0:	72616c61 	.word	0x72616c61
ca4046d4:	6e695f6d 	.word	0x6e695f6d
ca4046d8:	6d5f7469 	.word	0x6d5f7469
ca4046dc:	6c75646f 	.word	0x6c75646f
ca4046e0:	00000065 	.word	0x65
ca4046e4:	6d617276 	.word	0x6d617276
ca4046e8:	6165725f 	.word	0x6165725f
ca4046ec:	00000064 	.word	0x64
ca4046f0:	6d617276 	.word	0x6d617276
ca4046f4:	6972775f 	.word	0x6972775f
ca4046f8:	00006574 	teq	zero,zero,0x195
ca4046fc:	6e72656b 	.word	0x6e72656b
ca404700:	6f666e69 	.word	0x6f666e69
ca404704:	7475705f 	jalx	0xc1d5c17c
ca404708:	67736d5f 	.word	0x67736d5f
ca40470c:	00000000 	nop
ca404710:	5f637472 	.word	0x5f637472
ca404714:	5f746567 	.word	0x5f746567
ca404718:	65746164 	.word	0x65746164
ca40471c:	74646e61 	jalx	0xc191b984
ca404720:	00656d69 	.word	0x656d69
ca404724:	613e333c 	.word	0x613e333c
ca404728:	6d72616c 	.word	0x6d72616c
ca40472c:	6e75203a 	.word	0x6e75203a
ca404730:	656c6261 	.word	0x656c6261
ca404734:	206f7420 	addi	t7,v1,29728
ca404738:	20746567 	addi	s4,v1,25959
ca40473c:	6f6a616d 	.word	0x6f6a616d
ca404740:	64252072 	.word	0x64252072
ca404744:	0000000a 	movz	zero,zero,zero
ca404748:	4f525245 	.word	0x4f525245
ca40474c:	72652852 	udi2	s3,a1,a1,0x1
ca404750:	3d6f6e72 	.word	0x3d6f6e72
ca404754:	73252d29 	.word	0x73252d29
ca404758:	2c64252c 	sltiu	a0,v1,9516
ca40475c:	2d2d7325 	sltiu	t5,t1,29477
ca404760:	6163202d 	.word	0x6163202d
ca404764:	2074276e 	addi	s4,v1,10094
ca404768:	69676572 	.word	0x69676572
ca40476c:	72657473 	.word	0x72657473
ca404770:	69726420 	.word	0x69726420
ca404774:	20726576 	addi	s2,v1,25974
ca404778:	000a7325 	.word	0xa7325
ca40477c:	72616c61 	.word	0x72616c61
ca404780:	00632e6d 	.word	0x632e6d
ca404784:	72616c61 	.word	0x72616c61
ca404788:	6c635f6d 	.word	0x6c635f6d
ca40478c:	756e6165 	jalx	0xc5b98594
ca404790:	6f6d5f70 	.word	0x6f6d5f70
ca404794:	656c7564 	.word	0x656c7564
ca404798:	00000000 	nop
ca40479c:	3a74756f 	xori	s4,s3,0x756f
ca4047a0:	2073253a 	addi	s3,v1,9530
ca4047a4:	0a207325 	j	0xc881cc94
ca4047a8:	00000000 	nop
ca4047ac:	72616c61 	.word	0x72616c61
ca4047b0:	736d206d 	.word	0x736d206d
ca4047b4:	65732067 	.word	0x65732067
ca4047b8:	000a646e 	.word	0xa646e
ca4047bc:	72616c61 	.word	0x72616c61
ca4047c0:	7269206d 	.word	0x7269206d
ca4047c4:	65722071 	.word	0x65722071
ca4047c8:	76656963 	jalx	0xc995a58c
ca4047cc:	00000a65 	.word	0xa65
ca4047d0:	72616c61 	.word	0x72616c61
ca4047d4:	0000006d 	.word	0x6d
ca4047d8:	75716572 	jalx	0xc5c595c8
ca4047dc:	20747365 	addi	s4,v1,29541
ca4047e0:	72616c61 	.word	0x72616c61
ca4047e4:	7269206d 	.word	0x7269206d
ca4047e8:	61662071 	.word	0x61662071
ca4047ec:	64656c69 	.word	0x64656c69
ca4047f0:	000a2021 	addu	a0,zero,t2

Disassembly of section .init:

ca4047f4 <.init>:
ca4047f4:	27bdffd0 	addiu	sp,sp,-48
ca4047f8:	afbf0028 	sw	ra,40(sp)
ca4047fc:	afbe0024 	sw	s8,36(sp)
ca404800:	afb00020 	sw	s0,32(sp)
ca404804:	03a0f021 	move	s8,sp
ca404808:	afc00018 	sw	zero,24(s8)
ca40480c:	3c10ca40 	lui	s0,0xca40
ca404810:	3c02ca40 	lui	v0,0xca40
ca404814:	244446e4 	addiu	a0,v0,18148
ca404818:	0e90114b 	jal	0xca40452c <kernel_sym>
ca40481c:	00000000 	nop
ca404820:	ae025194 	sw	v0,20884(s0)
ca404824:	3c10ca40 	lui	s0,0xca40
ca404828:	3c02ca40 	lui	v0,0xca40
ca40482c:	244446f0 	addiu	a0,v0,18160
ca404830:	0e90114b 	jal	0xca40452c <kernel_sym>
ca404834:	00000000 	nop
ca404838:	ae025198 	sw	v0,20888(s0)
ca40483c:	3c10ca40 	lui	s0,0xca40
ca404840:	3c02ca40 	lui	v0,0xca40
ca404844:	244446fc 	addiu	a0,v0,18172
ca404848:	0e90114b 	jal	0xca40452c <kernel_sym>
ca40484c:	00000000 	nop
ca404850:	ae02519c 	sw	v0,20892(s0)
ca404854:	3c10ca40 	lui	s0,0xca40
ca404858:	3c02ca40 	lui	v0,0xca40
ca40485c:	24444710 	addiu	a0,v0,18192
ca404860:	0e90114b 	jal	0xca40452c <kernel_sym>
ca404864:	00000000 	nop
ca404868:	ae025190 	sw	v0,20880(s0)
ca40486c:	240400fe 	li	a0,254
ca404870:	3c02ca40 	lui	v0,0xca40
ca404874:	244546c8 	addiu	a1,v0,18120
ca404878:	3c02ca40 	lui	v0,0xca40
ca40487c:	24465000 	addiu	a2,v0,20480
ca404880:	0e90113f 	jal	0xca4044fc <register_chrdev>
ca404884:	00000000 	nop
ca404888:	afc20018 	sw	v0,24(s8)
ca40488c:	8fc20018 	lw	v0,24(s8)
ca404890:	0441000a 	bgez	v0,0xca4048bc
ca404894:	00000000 	nop
ca404898:	3c02ca40 	lui	v0,0xca40
ca40489c:	24444724 	addiu	a0,v0,18212
ca4048a0:	240500fe 	li	a1,254
ca4048a4:	0e901150 	jal	0xca404540 <printk>
ca4048a8:	00000000 	nop
ca4048ac:	8fc20018 	lw	v0,24(s8)
ca4048b0:	afc2001c 	sw	v0,28(s8)
ca4048b4:	1000001c 	b	0xca404928
ca4048b8:	00000000 	nop
ca4048bc:	3c02ca40 	lui	v0,0xca40
ca4048c0:	24445020 	addiu	a0,v0,20512
ca4048c4:	0e901145 	jal	0xca404514 <driver_register>
ca4048c8:	00000000 	nop
ca4048cc:	afc20018 	sw	v0,24(s8)
ca4048d0:	8fc20018 	lw	v0,24(s8)
ca4048d4:	04410011 	bgez	v0,0xca40491c
ca4048d8:	00000000 	nop
ca4048dc:	3c02ca40 	lui	v0,0xca40
ca4048e0:	8c425020 	lw	v0,20512(v0)
ca4048e4:	afa20010 	sw	v0,16(sp)
ca4048e8:	3c02ca40 	lui	v0,0xca40
ca4048ec:	24444748 	addiu	a0,v0,18248
ca4048f0:	3c02ca40 	lui	v0,0xca40
ca4048f4:	2445477c 	addiu	a1,v0,18300
ca4048f8:	240601cf 	li	a2,463
ca4048fc:	3c02ca40 	lui	v0,0xca40
ca404900:	244746d0 	addiu	a3,v0,18128
ca404904:	0e901150 	jal	0xca404540 <printk>
ca404908:	00000000 	nop
ca40490c:	8fc20018 	lw	v0,24(s8)
ca404910:	afc2001c 	sw	v0,28(s8)
ca404914:	10000004 	b	0xca404928
ca404918:	00000000 	nop
ca40491c:	0e900115 	jal	0xca400454 <alarm_load_info_and_init>
ca404920:	00000000 	nop
ca404924:	afc0001c 	sw	zero,28(s8)
ca404928:	8fc2001c 	lw	v0,28(s8)
ca40492c:	03c0e821 	move	sp,s8
ca404930:	8fbf0028 	lw	ra,40(sp)
ca404934:	8fbe0024 	lw	s8,36(sp)
ca404938:	8fb00020 	lw	s0,32(sp)
ca40493c:	27bd0030 	addiu	sp,sp,48
ca404940:	03e00008 	jr	ra
ca404944:	00000000 	nop

Disassembly of section .fini:

ca404948 <.fini>:
ca404948:	27bdffe8 	addiu	sp,sp,-24
ca40494c:	afbf0014 	sw	ra,20(sp)
ca404950:	afbe0010 	sw	s8,16(sp)
ca404954:	03a0f021 	move	s8,sp
ca404958:	3c02ca40 	lui	v0,0xca40
ca40495c:	2444479c 	addiu	a0,v0,18332
ca404960:	3c02ca40 	lui	v0,0xca40
ca404964:	2445477c 	addiu	a1,v0,18300
ca404968:	3c02ca40 	lui	v0,0xca40
ca40496c:	24464784 	addiu	a2,v0,18308
ca404970:	0e901127 	jal	0xca40449c <printf>
ca404974:	00000000 	nop
ca404978:	0e900137 	jal	0xca4004dc <alarm_store_info_and_release>
ca40497c:	00000000 	nop
ca404980:	3c02ca40 	lui	v0,0xca40
ca404984:	24445020 	addiu	a0,v0,20512
ca404988:	0e901148 	jal	0xca404520 <driver_unregister>
ca40498c:	00000000 	nop
ca404990:	240400fe 	li	a0,254
ca404994:	3c02ca40 	lui	v0,0xca40
ca404998:	244546c8 	addiu	a1,v0,18120
ca40499c:	0e901142 	jal	0xca404508 <unregister_chrdev>
ca4049a0:	00000000 	nop
ca4049a4:	03c0e821 	move	sp,s8
ca4049a8:	8fbf0014 	lw	ra,20(sp)
ca4049ac:	8fbe0010 	lw	s8,16(sp)
ca4049b0:	27bd0018 	addiu	sp,sp,24
ca4049b4:	03e00008 	jr	ra
ca4049b8:	00000000 	nop
