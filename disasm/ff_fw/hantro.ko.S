# hantro.ko
# sha256 c4a881aae4ffa05ea19f9f6eda3b7ead80fad2023f24d915e9f7a0c5730135eb
# architecture: mips:isa32r2, flags 0x00000002:
# EXEC_P
# start address 0xcb400a88
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         00001040  cb400000  cb400000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .data         00000044  cb402000  cb402000  000010b4  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   2 .gnu.linkonce.this_module 0000008c  cb402044  cb402044  000010f8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   3 .bss          000000b0  cb4020d0  cb4020d0  00001184  2**2
#                   ALLOC
#   4 .reginfo      00000018  00000000  00000000  00001184  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   5 .mdebug.abi32 00000000  00000000  00000000  0000119c  2**0
#                   CONTENTS, READONLY



Disassembly of section .text:

cb400000 <.text>:
cb400000:	27bdffd8 	addiu	sp,sp,-40
cb400004:	afbf0024 	sw	ra,36(sp)
cb400008:	afbe0020 	sw	s8,32(sp)
cb40000c:	03a0f021 	move	s8,sp
cb400010:	3c02b001 	lui	v0,0xb001
cb400014:	34420080 	ori	v0,v0,0x80
cb400018:	afc20010 	sw	v0,16(s8)
cb40001c:	8fc20010 	lw	v0,16(s8)
cb400020:	8c420000 	lw	v0,0(v0)
cb400024:	afc20014 	sw	v0,20(s8)
cb400028:	240200c8 	li	v0,200
cb40002c:	afc20018 	sw	v0,24(s8)
cb400030:	3c03cb40 	lui	v1,0xcb40
cb400034:	3c02cb40 	lui	v0,0xcb40
cb400038:	8c4220dc 	lw	v0,8412(v0)
cb40003c:	24420001 	addiu	v0,v0,1
cb400040:	ac6220dc 	sw	v0,8412(v1)
cb400044:	3c02cb40 	lui	v0,0xcb40
cb400048:	8c432000 	lw	v1,8192(v0)
cb40004c:	24021391 	li	v0,5009
cb400050:	14620007 	bne	v1,v0,0xcb400070
cb400054:	00000000 	nop
cb400058:	0ed0034a 	jal	0xcb400d28 <mfp_module_reset>
cb40005c:	2404001d 	li	a0,29
cb400060:	0ed00344 	jal	0xcb400d10 <enable_module_clk>
cb400064:	2404001d 	li	a0,29
cb400068:	1000002d 	b	0xcb400120
cb40006c:	00000000 	nop
cb400070:	3c02b001 	lui	v0,0xb001
cb400074:	34420088 	ori	v0,v0,0x88
cb400078:	afc2001c 	sw	v0,28(s8)
cb40007c:	8fc4001c 	lw	a0,28(s8)
cb400080:	8fc2001c 	lw	v0,28(s8)
cb400084:	8c430000 	lw	v1,0(v0)
cb400088:	3c02ffef 	lui	v0,0xffef
cb40008c:	3442ffff 	ori	v0,v0,0xffff
cb400090:	00621024 	and	v0,v1,v0
cb400094:	ac820000 	sw	v0,0(a0)
cb400098:	27c20018 	addiu	v0,s8,24
cb40009c:	8c430000 	lw	v1,0(v0)
cb4000a0:	00602021 	move	a0,v1
cb4000a4:	2463ffff 	addiu	v1,v1,-1
cb4000a8:	18800003 	blez	a0,0xcb4000b8
cb4000ac:	ac430000 	sw	v1,0(v0)
cb4000b0:	1000fff9 	b	0xcb400098
cb4000b4:	00000000 	nop
cb4000b8:	8fc4001c 	lw	a0,28(s8)
cb4000bc:	8fc2001c 	lw	v0,28(s8)
cb4000c0:	8c430000 	lw	v1,0(v0)
cb4000c4:	3c020010 	lui	v0,0x10
cb4000c8:	00621025 	or	v0,v1,v0
cb4000cc:	ac820000 	sw	v0,0(a0)
cb4000d0:	27c20018 	addiu	v0,s8,24
cb4000d4:	8c430000 	lw	v1,0(v0)
cb4000d8:	00602021 	move	a0,v1
cb4000dc:	2463ffff 	addiu	v1,v1,-1
cb4000e0:	18800003 	blez	a0,0xcb4000f0
cb4000e4:	ac430000 	sw	v1,0(v0)
cb4000e8:	1000fff9 	b	0xcb4000d0
cb4000ec:	00000000 	nop
cb4000f0:	8fc20014 	lw	v0,20(s8)
cb4000f4:	3c032000 	lui	v1,0x2000
cb4000f8:	00431024 	and	v0,v0,v1
cb4000fc:	14400008 	bnez	v0,0xcb400120
cb400100:	00000000 	nop
cb400104:	8fc30014 	lw	v1,20(s8)
cb400108:	3c022000 	lui	v0,0x2000
cb40010c:	00621025 	or	v0,v1,v0
cb400110:	afc20014 	sw	v0,20(s8)
cb400114:	8fc30010 	lw	v1,16(s8)
cb400118:	8fc20014 	lw	v0,20(s8)
cb40011c:	ac620000 	sw	v0,0(v1)
cb400120:	03c0e821 	move	sp,s8
cb400124:	8fbf0024 	lw	ra,36(sp)
cb400128:	8fbe0020 	lw	s8,32(sp)
cb40012c:	03e00008 	jr	ra
cb400130:	27bd0028 	addiu	sp,sp,40

cb400134 <hantro_clk_off>:
cb400134:	27bdffe0 	addiu	sp,sp,-32
cb400138:	afbf001c 	sw	ra,28(sp)
cb40013c:	afbe0018 	sw	s8,24(sp)
cb400140:	03a0f021 	move	s8,sp
cb400144:	3c02b001 	lui	v0,0xb001
cb400148:	34420080 	ori	v0,v0,0x80
cb40014c:	afc20010 	sw	v0,16(s8)
cb400150:	8fc20010 	lw	v0,16(s8)
cb400154:	8c420000 	lw	v0,0(v0)
cb400158:	afc20014 	sw	v0,20(s8)
cb40015c:	3c03cb40 	lui	v1,0xcb40
cb400160:	3c02cb40 	lui	v0,0xcb40
cb400164:	8c4220dc 	lw	v0,8412(v0)
cb400168:	2442ffff 	addiu	v0,v0,-1
cb40016c:	ac6220dc 	sw	v0,8412(v1)
cb400170:	3c02cb40 	lui	v0,0xcb40
cb400174:	8c4220dc 	lw	v0,8412(v0)
cb400178:	18400003 	blez	v0,0xcb400188
cb40017c:	00000000 	nop
cb400180:	10000028 	b	0xcb400224
cb400184:	00000000 	nop
cb400188:	3c02b02d 	lui	v0,0xb02d
cb40018c:	34420004 	ori	v0,v0,0x4
cb400190:	8c420000 	lw	v0,0(v0)
cb400194:	30420001 	andi	v0,v0,0x1
cb400198:	1040000b 	beqz	v0,0xcb4001c8
cb40019c:	00000000 	nop
cb4001a0:	3c02cb40 	lui	v0,0xcb40
cb4001a4:	24440d34 	addiu	a0,v0,3380
cb4001a8:	0ed00341 	jal	0xcb400d04 <printk>
cb4001ac:	00000000 	nop
cb4001b0:	3c02b02d 	lui	v0,0xb02d
cb4001b4:	34420004 	ori	v0,v0,0x4
cb4001b8:	8c420000 	lw	v0,0(v0)
cb4001bc:	30420100 	andi	v0,v0,0x100
cb4001c0:	1040fff1 	beqz	v0,0xcb400188
cb4001c4:	00000000 	nop
cb4001c8:	3c02cb40 	lui	v0,0xcb40
cb4001cc:	8c432000 	lw	v1,8192(v0)
cb4001d0:	24021391 	li	v0,5009
cb4001d4:	14620006 	bne	v1,v0,0xcb4001f0
cb4001d8:	00000000 	nop
cb4001dc:	2404001d 	li	a0,29
cb4001e0:	0ed00347 	jal	0xcb400d1c <disable_module_clk>
cb4001e4:	00000000 	nop
cb4001e8:	1000000e 	b	0xcb400224
cb4001ec:	00000000 	nop
cb4001f0:	8fc20014 	lw	v0,20(s8)
cb4001f4:	3c032000 	lui	v1,0x2000
cb4001f8:	00431024 	and	v0,v0,v1
cb4001fc:	10400009 	beqz	v0,0xcb400224
cb400200:	00000000 	nop
cb400204:	8fc30014 	lw	v1,20(s8)
cb400208:	3c02dfff 	lui	v0,0xdfff
cb40020c:	3442ffff 	ori	v0,v0,0xffff
cb400210:	00621024 	and	v0,v1,v0
cb400214:	afc20014 	sw	v0,20(s8)
cb400218:	8fc30010 	lw	v1,16(s8)
cb40021c:	8fc20014 	lw	v0,20(s8)
cb400220:	ac620000 	sw	v0,0(v1)
cb400224:	03c0e821 	move	sp,s8
cb400228:	8fbf001c 	lw	ra,28(sp)
cb40022c:	8fbe0018 	lw	s8,24(sp)
cb400230:	27bd0020 	addiu	sp,sp,32
cb400234:	03e00008 	jr	ra
cb400238:	00000000 	nop

cb40023c <hantro_irq_mask>:
cb40023c:	27bdfff0 	addiu	sp,sp,-16
cb400240:	afbe0008 	sw	s8,8(sp)
cb400244:	03a0f021 	move	s8,sp
cb400248:	3c02b002 	lui	v0,0xb002
cb40024c:	34420004 	ori	v0,v0,0x4
cb400250:	8c420000 	lw	v0,0(v0)
cb400254:	afc20000 	sw	v0,0(s8)
cb400258:	8fc30000 	lw	v1,0(s8)
cb40025c:	2402fffe 	li	v0,-2
cb400260:	00621024 	and	v0,v1,v0
cb400264:	afc20000 	sw	v0,0(s8)
cb400268:	3c02b002 	lui	v0,0xb002
cb40026c:	34430004 	ori	v1,v0,0x4
cb400270:	8fc20000 	lw	v0,0(s8)
cb400274:	ac620000 	sw	v0,0(v1)
cb400278:	03c0e821 	move	sp,s8
cb40027c:	8fbe0008 	lw	s8,8(sp)
cb400280:	27bd0010 	addiu	sp,sp,16
cb400284:	03e00008 	jr	ra
cb400288:	00000000 	nop

cb40028c <hantro_isr>:
cb40028c:	27bdffe8 	addiu	sp,sp,-24
cb400290:	afbf0014 	sw	ra,20(sp)
cb400294:	afbe0010 	sw	s8,16(sp)
cb400298:	03a0f021 	move	s8,sp
cb40029c:	afc40018 	sw	a0,24(s8)
cb4002a0:	afc5001c 	sw	a1,28(s8)
cb4002a4:	0ed0008f 	jal	0xcb40023c <hantro_irq_mask>
cb4002a8:	00000000 	nop
cb4002ac:	3c02cb40 	lui	v0,0xcb40
cb4002b0:	8c4420d4 	lw	a0,8404(v0)
cb4002b4:	0ed0032c 	jal	0xcb400cb0 <OSSemPost>
cb4002b8:	00000000 	nop
cb4002bc:	00001021 	move	v0,zero
cb4002c0:	03c0e821 	move	sp,s8
cb4002c4:	8fbf0014 	lw	ra,20(sp)
cb4002c8:	8fbe0010 	lw	s8,16(sp)
cb4002cc:	27bd0018 	addiu	sp,sp,24
cb4002d0:	03e00008 	jr	ra
cb4002d4:	00000000 	nop

cb4002d8 <hantro_open>:
cb4002d8:	27bdffe0 	addiu	sp,sp,-32
cb4002dc:	afbf001c 	sw	ra,28(sp)
cb4002e0:	afbe0018 	sw	s8,24(sp)
cb4002e4:	03a0f021 	move	s8,sp
cb4002e8:	afc40020 	sw	a0,32(s8)
cb4002ec:	afc50024 	sw	a1,36(s8)
cb4002f0:	3c03cb40 	lui	v1,0xcb40
cb4002f4:	3c02cb40 	lui	v0,0xcb40
cb4002f8:	8c4220d0 	lw	v0,8400(v0)
cb4002fc:	24420001 	addiu	v0,v0,1
cb400300:	ac6220d0 	sw	v0,8400(v1)
cb400304:	3c02cb40 	lui	v0,0xcb40
cb400308:	8c4220d4 	lw	v0,8404(v0)
cb40030c:	10400004 	beqz	v0,0xcb400320
cb400310:	00000000 	nop
cb400314:	afc00010 	sw	zero,16(s8)
cb400318:	10000018 	b	0xcb40037c
cb40031c:	00000000 	nop
cb400320:	3c02cb40 	lui	v0,0xcb40
cb400324:	ac4020dc 	sw	zero,8412(v0)
cb400328:	00002021 	move	a0,zero
cb40032c:	0ed00323 	jal	0xcb400c8c <OSSemCreate>
cb400330:	00000000 	nop
cb400334:	00401821 	move	v1,v0
cb400338:	3c02cb40 	lui	v0,0xcb40
cb40033c:	ac4320d4 	sw	v1,8404(v0)
cb400340:	3c02cb40 	lui	v0,0xcb40
cb400344:	8c4220d4 	lw	v0,8404(v0)
cb400348:	14400009 	bnez	v0,0xcb400370
cb40034c:	00000000 	nop
cb400350:	3c02cb40 	lui	v0,0xcb40
cb400354:	24440d54 	addiu	a0,v0,3412
cb400358:	0ed00341 	jal	0xcb400d04 <printk>
cb40035c:	00000000 	nop
cb400360:	2402fff2 	li	v0,-14
cb400364:	afc20010 	sw	v0,16(s8)
cb400368:	10000004 	b	0xcb40037c
cb40036c:	00000000 	nop
cb400370:	0ed0008f 	jal	0xcb40023c <hantro_irq_mask>
cb400374:	00000000 	nop
cb400378:	afc00010 	sw	zero,16(s8)
cb40037c:	8fc20010 	lw	v0,16(s8)
cb400380:	03c0e821 	move	sp,s8
cb400384:	8fbf001c 	lw	ra,28(sp)
cb400388:	8fbe0018 	lw	s8,24(sp)
cb40038c:	27bd0020 	addiu	sp,sp,32
cb400390:	03e00008 	jr	ra
cb400394:	00000000 	nop

cb400398 <hantro_release>:
cb400398:	27bdffe0 	addiu	sp,sp,-32
cb40039c:	afbf001c 	sw	ra,28(sp)
cb4003a0:	afbe0018 	sw	s8,24(sp)
cb4003a4:	03a0f021 	move	s8,sp
cb4003a8:	afc40020 	sw	a0,32(s8)
cb4003ac:	afc50024 	sw	a1,36(s8)
cb4003b0:	3c03cb40 	lui	v1,0xcb40
cb4003b4:	3c02cb40 	lui	v0,0xcb40
cb4003b8:	8c4220d0 	lw	v0,8400(v0)
cb4003bc:	2442ffff 	addiu	v0,v0,-1
cb4003c0:	ac6220d0 	sw	v0,8400(v1)
cb4003c4:	3c02cb40 	lui	v0,0xcb40
cb4003c8:	8c4220d0 	lw	v0,8400(v0)
cb4003cc:	10400004 	beqz	v0,0xcb4003e0
cb4003d0:	00000000 	nop
cb4003d4:	afc00014 	sw	zero,20(s8)
cb4003d8:	1000001e 	b	0xcb400454
cb4003dc:	00000000 	nop
cb4003e0:	3c02cb40 	lui	v0,0xcb40
cb4003e4:	8c4220d4 	lw	v0,8404(v0)
cb4003e8:	14400008 	bnez	v0,0xcb40040c
cb4003ec:	00000000 	nop
cb4003f0:	3c02cb40 	lui	v0,0xcb40
cb4003f4:	24440d74 	addiu	a0,v0,3444
cb4003f8:	0ed00341 	jal	0xcb400d04 <printk>
cb4003fc:	00000000 	nop
cb400400:	afc00014 	sw	zero,20(s8)
cb400404:	10000013 	b	0xcb400454
cb400408:	00000000 	nop
cb40040c:	3c02cb40 	lui	v0,0xcb40
cb400410:	8c4420d4 	lw	a0,8404(v0)
cb400414:	24050001 	li	a1,1
cb400418:	27c60010 	addiu	a2,s8,16
cb40041c:	0ed00326 	jal	0xcb400c98 <OSSemDel>
cb400420:	00000000 	nop
cb400424:	93c20010 	lbu	v0,16(s8)
cb400428:	10400005 	beqz	v0,0xcb400440
cb40042c:	00000000 	nop
cb400430:	3c02cb40 	lui	v0,0xcb40
cb400434:	24440d94 	addiu	a0,v0,3476
cb400438:	0ed00341 	jal	0xcb400d04 <printk>
cb40043c:	00000000 	nop
cb400440:	3c02cb40 	lui	v0,0xcb40
cb400444:	ac4020d4 	sw	zero,8404(v0)
cb400448:	3c02cb40 	lui	v0,0xcb40
cb40044c:	ac4020dc 	sw	zero,8412(v0)
cb400450:	afc00014 	sw	zero,20(s8)
cb400454:	8fc20014 	lw	v0,20(s8)
cb400458:	03c0e821 	move	sp,s8
cb40045c:	8fbf001c 	lw	ra,28(sp)
cb400460:	8fbe0018 	lw	s8,24(sp)
cb400464:	27bd0020 	addiu	sp,sp,32
cb400468:	03e00008 	jr	ra
cb40046c:	00000000 	nop

cb400470 <hantro_wait>:
cb400470:	27bdffe0 	addiu	sp,sp,-32
cb400474:	afbf001c 	sw	ra,28(sp)
cb400478:	afbe0018 	sw	s8,24(sp)
cb40047c:	03a0f021 	move	s8,sp
cb400480:	afc40020 	sw	a0,32(s8)
cb400484:	3c02b002 	lui	v0,0xb002
cb400488:	34420004 	ori	v0,v0,0x4
cb40048c:	8c420000 	lw	v0,0(v0)
cb400490:	afc20010 	sw	v0,16(s8)
cb400494:	8fc20010 	lw	v0,16(s8)
cb400498:	34420001 	ori	v0,v0,0x1
cb40049c:	afc20010 	sw	v0,16(s8)
cb4004a0:	3c02b002 	lui	v0,0xb002
cb4004a4:	34430004 	ori	v1,v0,0x4
cb4004a8:	8fc20010 	lw	v0,16(s8)
cb4004ac:	ac620000 	sw	v0,0(v1)
cb4004b0:	3c02cb40 	lui	v0,0xcb40
cb4004b4:	8c4420d4 	lw	a0,8404(v0)
cb4004b8:	24050032 	li	a1,50
cb4004bc:	8fc60020 	lw	a2,32(s8)
cb4004c0:	0ed00329 	jal	0xcb400ca4 <OSSemPend>
cb4004c4:	00000000 	nop
cb4004c8:	0ed0008f 	jal	0xcb40023c <hantro_irq_mask>
cb4004cc:	00000000 	nop
cb4004d0:	03c0e821 	move	sp,s8
cb4004d4:	8fbf001c 	lw	ra,28(sp)
cb4004d8:	8fbe0018 	lw	s8,24(sp)
cb4004dc:	27bd0020 	addiu	sp,sp,32
cb4004e0:	03e00008 	jr	ra
cb4004e4:	00000000 	nop

cb4004e8 <hantro_check_reg>:
cb4004e8:	27bdfff0 	addiu	sp,sp,-16
cb4004ec:	afbe0008 	sw	s8,8(sp)
cb4004f0:	03a0f021 	move	s8,sp
cb4004f4:	afc00000 	sw	zero,0(s8)
cb4004f8:	8fc20000 	lw	v0,0(s8)
cb4004fc:	28420028 	slti	v0,v0,40
cb400500:	10400012 	beqz	v0,0xcb40054c
cb400504:	00000000 	nop
cb400508:	3c04cb40 	lui	a0,0xcb40
cb40050c:	8fc20000 	lw	v0,0(s8)
cb400510:	00021880 	sll	v1,v0,0x2
cb400514:	248220e0 	addiu	v0,a0,8416
cb400518:	00622021 	addu	a0,v1,v0
cb40051c:	8fc20000 	lw	v0,0(s8)
cb400520:	00021080 	sll	v0,v0,0x2
cb400524:	00401821 	move	v1,v0
cb400528:	3c02b02d 	lui	v0,0xb02d
cb40052c:	00431021 	addu	v0,v0,v1
cb400530:	8c420000 	lw	v0,0(v0)
cb400534:	ac820000 	sw	v0,0(a0)
cb400538:	8fc20000 	lw	v0,0(s8)
cb40053c:	24420001 	addiu	v0,v0,1
cb400540:	afc20000 	sw	v0,0(s8)
cb400544:	1000ffec 	b	0xcb4004f8
cb400548:	00000000 	nop
cb40054c:	03c0e821 	move	sp,s8
cb400550:	8fbe0008 	lw	s8,8(sp)
cb400554:	27bd0010 	addiu	sp,sp,16
cb400558:	03e00008 	jr	ra
cb40055c:	00000000 	nop

cb400560 <hantro_check_reg2>:
cb400560:	27bdffd8 	addiu	sp,sp,-40
cb400564:	afbf0024 	sw	ra,36(sp)
cb400568:	afbe0020 	sw	s8,32(sp)
cb40056c:	03a0f021 	move	s8,sp
cb400570:	afc00014 	sw	zero,20(s8)
cb400574:	afc00018 	sw	zero,24(s8)
cb400578:	240200c8 	li	v0,200
cb40057c:	afc20018 	sw	v0,24(s8)
cb400580:	8fc20018 	lw	v0,24(s8)
cb400584:	2442ffff 	addiu	v0,v0,-1
cb400588:	00401821 	move	v1,v0
cb40058c:	afc30018 	sw	v1,24(s8)
cb400590:	2402ffff 	li	v0,-1
cb400594:	10620003 	beq	v1,v0,0xcb4005a4
cb400598:	00000000 	nop
cb40059c:	1000fff8 	b	0xcb400580
cb4005a0:	00000000 	nop
cb4005a4:	afc00010 	sw	zero,16(s8)
cb4005a8:	8fc20010 	lw	v0,16(s8)
cb4005ac:	28420028 	slti	v0,v0,40
cb4005b0:	10400011 	beqz	v0,0xcb4005f8
cb4005b4:	00000000 	nop
cb4005b8:	8fc20010 	lw	v0,16(s8)
cb4005bc:	00021080 	sll	v0,v0,0x2
cb4005c0:	00401821 	move	v1,v0
cb4005c4:	3c02b02d 	lui	v0,0xb02d
cb4005c8:	00432821 	addu	a1,v0,v1
cb4005cc:	3c04cb40 	lui	a0,0xcb40
cb4005d0:	8fc20010 	lw	v0,16(s8)
cb4005d4:	00021880 	sll	v1,v0,0x2
cb4005d8:	248220e0 	addiu	v0,a0,8416
cb4005dc:	00621021 	addu	v0,v1,v0
cb4005e0:	8c420000 	lw	v0,0(v0)
cb4005e4:	aca20000 	sw	v0,0(a1)
cb4005e8:	8fc20010 	lw	v0,16(s8)
cb4005ec:	24420001 	addiu	v0,v0,1
cb4005f0:	1000ffed 	b	0xcb4005a8
cb4005f4:	afc20010 	sw	v0,16(s8)
cb4005f8:	240200c8 	li	v0,200
cb4005fc:	afc20018 	sw	v0,24(s8)
cb400600:	8fc20018 	lw	v0,24(s8)
cb400604:	2442ffff 	addiu	v0,v0,-1
cb400608:	00401821 	move	v1,v0
cb40060c:	afc30018 	sw	v1,24(s8)
cb400610:	2402ffff 	li	v0,-1
cb400614:	10620003 	beq	v1,v0,0xcb400624
cb400618:	00000000 	nop
cb40061c:	1000fff8 	b	0xcb400600
cb400620:	00000000 	nop
cb400624:	3c02b02d 	lui	v0,0xb02d
cb400628:	34430004 	ori	v1,v0,0x4
cb40062c:	3c02cb40 	lui	v0,0xcb40
cb400630:	244220e0 	addiu	v0,v0,8416
cb400634:	8c630000 	lw	v1,0(v1)
cb400638:	8c420004 	lw	v0,4(v0)
cb40063c:	1062001a 	beq	v1,v0,0xcb4006a8
cb400640:	00000000 	nop
cb400644:	3c02cb40 	lui	v0,0xcb40
cb400648:	244320e0 	addiu	v1,v0,8416
cb40064c:	3c02b02d 	lui	v0,0xb02d
cb400650:	34460004 	ori	a2,v0,0x4
cb400654:	3c02cb40 	lui	v0,0xcb40
cb400658:	24440dc8 	addiu	a0,v0,3528
cb40065c:	8c650004 	lw	a1,4(v1)
cb400660:	0ed00341 	jal	0xcb400d04 <printk>
cb400664:	8cc60000 	lw	a2,0(a2)
cb400668:	3c02b02d 	lui	v0,0xb02d
cb40066c:	34430004 	ori	v1,v0,0x4
cb400670:	3c02cb40 	lui	v0,0xcb40
cb400674:	244220e0 	addiu	v0,v0,8416
cb400678:	8c420004 	lw	v0,4(v0)
cb40067c:	ac620000 	sw	v0,0(v1)
cb400680:	8fc20014 	lw	v0,20(s8)
cb400684:	24420001 	addiu	v0,v0,1
cb400688:	afc20014 	sw	v0,20(s8)
cb40068c:	8fc20014 	lw	v0,20(s8)
cb400690:	28420006 	slti	v0,v0,6
cb400694:	1440ffe3 	bnez	v0,0xcb400624
cb400698:	00000000 	nop
cb40069c:	3c02cb40 	lui	v0,0xcb40
cb4006a0:	0ed00341 	jal	0xcb400d04 <printk>
cb4006a4:	24440e20 	addiu	a0,v0,3616
cb4006a8:	03c0e821 	move	sp,s8
cb4006ac:	8fbf0024 	lw	ra,36(sp)
cb4006b0:	8fbe0020 	lw	s8,32(sp)
cb4006b4:	03e00008 	jr	ra
cb4006b8:	27bd0028 	addiu	sp,sp,40

cb4006bc <hantro_reset>:
cb4006bc:	27bdffe0 	addiu	sp,sp,-32
cb4006c0:	afbf001c 	sw	ra,28(sp)
cb4006c4:	afbe0018 	sw	s8,24(sp)
cb4006c8:	03a0f021 	move	s8,sp
cb4006cc:	3c02b02d 	lui	v0,0xb02d
cb4006d0:	34420010 	ori	v0,v0,0x10
cb4006d4:	8c420000 	lw	v0,0(v0)
cb4006d8:	afc20010 	sw	v0,16(s8)
cb4006dc:	8fc20010 	lw	v0,16(s8)
cb4006e0:	30433000 	andi	v1,v0,0x3000
cb4006e4:	24023000 	li	v0,12288
cb4006e8:	10620015 	beq	v1,v0,0xcb400740
cb4006ec:	00000000 	nop
cb4006f0:	3c02cb40 	lui	v0,0xcb40
cb4006f4:	8c4220d8 	lw	v0,8408(v0)
cb4006f8:	2c420065 	sltiu	v0,v0,101
cb4006fc:	1440000b 	bnez	v0,0xcb40072c
cb400700:	00000000 	nop
cb400704:	3c02cb40 	lui	v0,0xcb40
cb400708:	ac4020d8 	sw	zero,8408(v0)
cb40070c:	0ed0013a 	jal	0xcb4004e8 <hantro_check_reg>
cb400710:	00000000 	nop
cb400714:	0ed0004d 	jal	0xcb400134 <hantro_clk_off>
cb400718:	00000000 	nop
cb40071c:	0ed00000 	jal	0xcb400000 <hantro_clk_on>
cb400720:	00000000 	nop
cb400724:	0ed00158 	jal	0xcb400560 <hantro_check_reg2>
cb400728:	00000000 	nop
cb40072c:	3c03cb40 	lui	v1,0xcb40
cb400730:	3c02cb40 	lui	v0,0xcb40
cb400734:	8c4220d8 	lw	v0,8408(v0)
cb400738:	24420001 	addiu	v0,v0,1
cb40073c:	ac6220d8 	sw	v0,8408(v1)
cb400740:	03c0e821 	move	sp,s8
cb400744:	8fbf001c 	lw	ra,28(sp)
cb400748:	8fbe0018 	lw	s8,24(sp)
cb40074c:	27bd0020 	addiu	sp,sp,32
cb400750:	03e00008 	jr	ra
cb400754:	00000000 	nop

cb400758 <hantro_ioctl>:
cb400758:	27bdffd8 	addiu	sp,sp,-40
cb40075c:	afbf0024 	sw	ra,36(sp)
cb400760:	afbe0020 	sw	s8,32(sp)
cb400764:	03a0f021 	move	s8,sp
cb400768:	afc40028 	sw	a0,40(s8)
cb40076c:	afc5002c 	sw	a1,44(s8)
cb400770:	afc60030 	sw	a2,48(s8)
cb400774:	afc70034 	sw	a3,52(s8)
cb400778:	3c02cb40 	lui	v0,0xcb40
cb40077c:	8c4220d4 	lw	v0,8404(v0)
cb400780:	14400007 	bnez	v0,0xcb4007a0
cb400784:	00000000 	nop
cb400788:	3c02cb40 	lui	v0,0xcb40
cb40078c:	24440e3c 	addiu	a0,v0,3644
cb400790:	0ed00341 	jal	0xcb400d04 <printk>
cb400794:	00000000 	nop
cb400798:	1000007e 	b	0xcb400994
cb40079c:	00000000 	nop
cb4007a0:	8fc20030 	lw	v0,48(s8)
cb4007a4:	afc2001c 	sw	v0,28(s8)
cb4007a8:	24020102 	li	v0,258
cb4007ac:	8fc3001c 	lw	v1,28(s8)
cb4007b0:	10620061 	beq	v1,v0,0xcb400938
cb4007b4:	00000000 	nop
cb4007b8:	8fc3001c 	lw	v1,28(s8)
cb4007bc:	2c620103 	sltiu	v0,v1,259
cb4007c0:	10400007 	beqz	v0,0xcb4007e0
cb4007c4:	00000000 	nop
cb4007c8:	24020101 	li	v0,257
cb4007cc:	8fc3001c 	lw	v1,28(s8)
cb4007d0:	1062005d 	beq	v1,v0,0xcb400948
cb4007d4:	00000000 	nop
cb4007d8:	1000005f 	b	0xcb400958
cb4007dc:	00000000 	nop
cb4007e0:	24021000 	li	v0,4096
cb4007e4:	8fc3001c 	lw	v1,28(s8)
cb4007e8:	10620003 	beq	v1,v0,0xcb4007f8
cb4007ec:	00000000 	nop
cb4007f0:	10000059 	b	0xcb400958
cb4007f4:	00000000 	nop
cb4007f8:	3c02b02d 	lui	v0,0xb02d
cb4007fc:	34420004 	ori	v0,v0,0x4
cb400800:	8c420000 	lw	v0,0(v0)
cb400804:	afc20014 	sw	v0,20(s8)
cb400808:	3c02b02d 	lui	v0,0xb02d
cb40080c:	34440004 	ori	a0,v0,0x4
cb400810:	8fc30014 	lw	v1,20(s8)
cb400814:	2402ffef 	li	v0,-17
cb400818:	00621024 	and	v0,v1,v0
cb40081c:	ac820000 	sw	v0,0(a0)
cb400820:	3c02b02d 	lui	v0,0xb02d
cb400824:	34420008 	ori	v0,v0,0x8
cb400828:	8c420000 	lw	v0,0(v0)
cb40082c:	afc20014 	sw	v0,20(s8)
cb400830:	3c02b02d 	lui	v0,0xb02d
cb400834:	34440008 	ori	a0,v0,0x8
cb400838:	8fc30014 	lw	v1,20(s8)
cb40083c:	3c020080 	lui	v0,0x80
cb400840:	00621025 	or	v0,v1,v0
cb400844:	ac820000 	sw	v0,0(a0)
cb400848:	3c02b02d 	lui	v0,0xb02d
cb40084c:	34420004 	ori	v0,v0,0x4
cb400850:	8c420000 	lw	v0,0(v0)
cb400854:	afc20014 	sw	v0,20(s8)
cb400858:	8fc30014 	lw	v1,20(s8)
cb40085c:	24021100 	li	v0,4352
cb400860:	14620003 	bne	v1,v0,0xcb400870
cb400864:	00000000 	nop
cb400868:	10000041 	b	0xcb400970
cb40086c:	00000000 	nop
cb400870:	27c40010 	addiu	a0,s8,16
cb400874:	0ed0011c 	jal	0xcb400470 <hantro_wait>
cb400878:	00000000 	nop
cb40087c:	3c02b02d 	lui	v0,0xb02d
cb400880:	34420004 	ori	v0,v0,0x4
cb400884:	8c420000 	lw	v0,0(v0)
cb400888:	afc20014 	sw	v0,20(s8)
cb40088c:	8fc30014 	lw	v1,20(s8)
cb400890:	24021100 	li	v0,4352
cb400894:	14620003 	bne	v1,v0,0xcb4008a4
cb400898:	00000000 	nop
cb40089c:	10000034 	b	0xcb400970
cb4008a0:	00000000 	nop
cb4008a4:	8fc20014 	lw	v0,20(s8)
cb4008a8:	3c030004 	lui	v1,0x4
cb4008ac:	00431024 	and	v0,v0,v1
cb4008b0:	10400006 	beqz	v0,0xcb4008cc
cb4008b4:	00000000 	nop
cb4008b8:	3c02cb40 	lui	v0,0xcb40
cb4008bc:	24440e68 	addiu	a0,v0,3688
cb4008c0:	8fc50014 	lw	a1,20(s8)
cb4008c4:	0ed00341 	jal	0xcb400d04 <printk>
cb4008c8:	00000000 	nop
cb4008cc:	93c30010 	lbu	v1,16(s8)
cb4008d0:	2402000a 	li	v0,10
cb4008d4:	1462000d 	bne	v1,v0,0xcb40090c
cb4008d8:	00000000 	nop
cb4008dc:	3c02cb40 	lui	v0,0xcb40
cb4008e0:	24440e94 	addiu	a0,v0,3732
cb4008e4:	240501f4 	li	a1,500
cb4008e8:	8fc60014 	lw	a2,20(s8)
cb4008ec:	0ed00341 	jal	0xcb400d04 <printk>
cb4008f0:	00000000 	nop
cb4008f4:	8fc20014 	lw	v0,20(s8)
cb4008f8:	30421000 	andi	v0,v0,0x1000
cb4008fc:	10400025 	beqz	v0,0xcb400994
cb400900:	00000000 	nop
cb400904:	1000001a 	b	0xcb400970
cb400908:	00000000 	nop
cb40090c:	93c20010 	lbu	v0,16(s8)
cb400910:	10400017 	beqz	v0,0xcb400970
cb400914:	00000000 	nop
cb400918:	93c30010 	lbu	v1,16(s8)
cb40091c:	3c02cb40 	lui	v0,0xcb40
cb400920:	24440ee0 	addiu	a0,v0,3808
cb400924:	00602821 	move	a1,v1
cb400928:	0ed00341 	jal	0xcb400d04 <printk>
cb40092c:	00000000 	nop
cb400930:	10000018 	b	0xcb400994
cb400934:	00000000 	nop
cb400938:	0ed0004d 	jal	0xcb400134 <hantro_clk_off>
cb40093c:	00000000 	nop
cb400940:	1000000b 	b	0xcb400970
cb400944:	00000000 	nop
cb400948:	0ed00000 	jal	0xcb400000 <hantro_clk_on>
cb40094c:	00000000 	nop
cb400950:	10000007 	b	0xcb400970
cb400954:	00000000 	nop
cb400958:	3c02cb40 	lui	v0,0xcb40
cb40095c:	24440f08 	addiu	a0,v0,3848
cb400960:	0ed00341 	jal	0xcb400d04 <printk>
cb400964:	00000000 	nop
cb400968:	1000000a 	b	0xcb400994
cb40096c:	00000000 	nop
cb400970:	8fc30030 	lw	v1,48(s8)
cb400974:	24020102 	li	v0,258
cb400978:	10620003 	beq	v1,v0,0xcb400988
cb40097c:	00000000 	nop
cb400980:	0ed001af 	jal	0xcb4006bc <hantro_reset>
cb400984:	00000000 	nop
cb400988:	afc00018 	sw	zero,24(s8)
cb40098c:	10000005 	b	0xcb4009a4
cb400990:	00000000 	nop
cb400994:	0ed001af 	jal	0xcb4006bc <hantro_reset>
cb400998:	00000000 	nop
cb40099c:	2402fffb 	li	v0,-5
cb4009a0:	afc20018 	sw	v0,24(s8)
cb4009a4:	8fc20018 	lw	v0,24(s8)
cb4009a8:	03c0e821 	move	sp,s8
cb4009ac:	8fbf0024 	lw	ra,36(sp)
cb4009b0:	8fbe0020 	lw	s8,32(sp)
cb4009b4:	27bd0028 	addiu	sp,sp,40
cb4009b8:	03e00008 	jr	ra
cb4009bc:	00000000 	nop

cb4009c0 <hantro_suspend>:
cb4009c0:	27bdffe8 	addiu	sp,sp,-24
cb4009c4:	afbf0014 	sw	ra,20(sp)
cb4009c8:	afbe0010 	sw	s8,16(sp)
cb4009cc:	03a0f021 	move	s8,sp
cb4009d0:	afc40018 	sw	a0,24(s8)
cb4009d4:	afc5001c 	sw	a1,28(s8)
cb4009d8:	afc60020 	sw	a2,32(s8)
cb4009dc:	0ed0008f 	jal	0xcb40023c <hantro_irq_mask>
cb4009e0:	00000000 	nop
cb4009e4:	0ed0004d 	jal	0xcb400134 <hantro_clk_off>
cb4009e8:	00000000 	nop
cb4009ec:	3c02cb40 	lui	v0,0xcb40
cb4009f0:	24440f24 	addiu	a0,v0,3876
cb4009f4:	0ed00341 	jal	0xcb400d04 <printk>
cb4009f8:	00000000 	nop
cb4009fc:	00001021 	move	v0,zero
cb400a00:	03c0e821 	move	sp,s8
cb400a04:	8fbf0014 	lw	ra,20(sp)
cb400a08:	8fbe0010 	lw	s8,16(sp)
cb400a0c:	27bd0018 	addiu	sp,sp,24
cb400a10:	03e00008 	jr	ra
cb400a14:	00000000 	nop

cb400a18 <hantro_resume>:
cb400a18:	27bdffe8 	addiu	sp,sp,-24
cb400a1c:	afbf0014 	sw	ra,20(sp)
cb400a20:	afbe0010 	sw	s8,16(sp)
cb400a24:	03a0f021 	move	s8,sp
cb400a28:	afc40018 	sw	a0,24(s8)
cb400a2c:	afc5001c 	sw	a1,28(s8)
cb400a30:	0ed00000 	jal	0xcb400000 <hantro_clk_on>
cb400a34:	00000000 	nop
cb400a38:	3c02cb40 	lui	v0,0xcb40
cb400a3c:	24440f44 	addiu	a0,v0,3908
cb400a40:	0ed00341 	jal	0xcb400d04 <printk>
cb400a44:	00000000 	nop
cb400a48:	00001021 	move	v0,zero
cb400a4c:	03c0e821 	move	sp,s8
cb400a50:	8fbf0014 	lw	ra,20(sp)
cb400a54:	8fbe0010 	lw	s8,16(sp)
cb400a58:	27bd0018 	addiu	sp,sp,24
cb400a5c:	03e00008 	jr	ra
cb400a60:	00000000 	nop

cb400a64 <hantro_shutdown>:
cb400a64:	27bdfff8 	addiu	sp,sp,-8
cb400a68:	afbe0000 	sw	s8,0(sp)
cb400a6c:	03a0f021 	move	s8,sp
cb400a70:	afc40008 	sw	a0,8(s8)
cb400a74:	03c0e821 	move	sp,s8
cb400a78:	8fbe0000 	lw	s8,0(sp)
cb400a7c:	27bd0008 	addiu	sp,sp,8
cb400a80:	03e00008 	jr	ra
cb400a84:	00000000 	nop

cb400a88 <hantro_module_init>:
cb400a88:	27bdffd8 	addiu	sp,sp,-40
cb400a8c:	afbf0024 	sw	ra,36(sp)
cb400a90:	afbe0020 	sw	s8,32(sp)
cb400a94:	03a0f021 	move	s8,sp
cb400a98:	24040100 	li	a0,256
cb400a9c:	3c02cb40 	lui	v0,0xcb40
cb400aa0:	24450f60 	addiu	a1,v0,3936
cb400aa4:	3c02cb40 	lui	v0,0xcb40
cb400aa8:	24462004 	addiu	a2,v0,8196
cb400aac:	0ed00335 	jal	0xcb400cd4 <register_chrdev>
cb400ab0:	00000000 	nop
cb400ab4:	afc20018 	sw	v0,24(s8)
cb400ab8:	8fc20018 	lw	v0,24(s8)
cb400abc:	0441000a 	bgez	v0,0xcb400ae8
cb400ac0:	00000000 	nop
cb400ac4:	3c02cb40 	lui	v0,0xcb40
cb400ac8:	24440f68 	addiu	a0,v0,3944
cb400acc:	24050100 	li	a1,256
cb400ad0:	0ed00341 	jal	0xcb400d04 <printk>
cb400ad4:	00000000 	nop
cb400ad8:	8fc20018 	lw	v0,24(s8)
cb400adc:	afc2001c 	sw	v0,28(s8)
cb400ae0:	10000050 	b	0xcb400c24
cb400ae4:	00000000 	nop
cb400ae8:	3c02cb40 	lui	v0,0xcb40
cb400aec:	24442024 	addiu	a0,v0,8228
cb400af0:	0ed0033b 	jal	0xcb400cec <driver_register>
cb400af4:	00000000 	nop
cb400af8:	afc20018 	sw	v0,24(s8)
cb400afc:	8fc20018 	lw	v0,24(s8)
cb400b00:	0441000b 	bgez	v0,0xcb400b30
cb400b04:	00000000 	nop
cb400b08:	3c02cb40 	lui	v0,0xcb40
cb400b0c:	3c03cb40 	lui	v1,0xcb40
cb400b10:	24640f88 	addiu	a0,v1,3976
cb400b14:	8c452024 	lw	a1,8228(v0)
cb400b18:	0ed00341 	jal	0xcb400d04 <printk>
cb400b1c:	00000000 	nop
cb400b20:	8fc20018 	lw	v0,24(s8)
cb400b24:	afc2001c 	sw	v0,28(s8)
cb400b28:	1000003e 	b	0xcb400c24
cb400b2c:	00000000 	nop
cb400b30:	afa00010 	sw	zero,16(sp)
cb400b34:	00002021 	move	a0,zero
cb400b38:	3c02cb40 	lui	v0,0xcb40
cb400b3c:	2445028c 	addiu	a1,v0,652
cb400b40:	00003021 	move	a2,zero
cb400b44:	3c02cb40 	lui	v0,0xcb40
cb400b48:	24470fb0 	addiu	a3,v0,4016
cb400b4c:	0ed00332 	jal	0xcb400cc8 <request_irq>
cb400b50:	00000000 	nop
cb400b54:	afc20018 	sw	v0,24(s8)
cb400b58:	8fc20018 	lw	v0,24(s8)
cb400b5c:	04410009 	bgez	v0,0xcb400b84
cb400b60:	00000000 	nop
cb400b64:	3c02cb40 	lui	v0,0xcb40
cb400b68:	24440fbc 	addiu	a0,v0,4028
cb400b6c:	0ed00341 	jal	0xcb400d04 <printk>
cb400b70:	00000000 	nop
cb400b74:	8fc20018 	lw	v0,24(s8)
cb400b78:	afc2001c 	sw	v0,28(s8)
cb400b7c:	10000029 	b	0xcb400c24
cb400b80:	00000000 	nop
cb400b84:	3c03cb40 	lui	v1,0xcb40
cb400b88:	24021391 	li	v0,5009
cb400b8c:	ac622000 	sw	v0,8192(v1)
cb400b90:	0ed0032f 	jal	0xcb400cbc <get_ic_type>
cb400b94:	00000000 	nop
cb400b98:	00401821 	move	v1,v0
cb400b9c:	24020009 	li	v0,9
cb400ba0:	14620006 	bne	v1,v0,0xcb400bbc
cb400ba4:	00000000 	nop
cb400ba8:	3c03cb40 	lui	v1,0xcb40
cb400bac:	24021391 	li	v0,5009
cb400bb0:	ac622000 	sw	v0,8192(v1)
cb400bb4:	10000014 	b	0xcb400c08
cb400bb8:	00000000 	nop
cb400bbc:	0ed0032f 	jal	0xcb400cbc <get_ic_type>
cb400bc0:	00000000 	nop
cb400bc4:	00401821 	move	v1,v0
cb400bc8:	24020003 	li	v0,3
cb400bcc:	14620006 	bne	v1,v0,0xcb400be8
cb400bd0:	00000000 	nop
cb400bd4:	3c03cb40 	lui	v1,0xcb40
cb400bd8:	2402138b 	li	v0,5003
cb400bdc:	ac622000 	sw	v0,8192(v1)
cb400be0:	10000009 	b	0xcb400c08
cb400be4:	00000000 	nop
cb400be8:	0ed0032f 	jal	0xcb400cbc <get_ic_type>
cb400bec:	00000000 	nop
cb400bf0:	00401821 	move	v1,v0
cb400bf4:	3c02cb40 	lui	v0,0xcb40
cb400bf8:	24440fe8 	addiu	a0,v0,4072
cb400bfc:	00602821 	move	a1,v1
cb400c00:	0ed00341 	jal	0xcb400d04 <printk>
cb400c04:	00000000 	nop
cb400c08:	3c03cb40 	lui	v1,0xcb40
cb400c0c:	3c02cb40 	lui	v0,0xcb40
cb400c10:	24441020 	addiu	a0,v0,4128
cb400c14:	8c652000 	lw	a1,8192(v1)
cb400c18:	0ed00341 	jal	0xcb400d04 <printk>
cb400c1c:	00000000 	nop
cb400c20:	afc0001c 	sw	zero,28(s8)
cb400c24:	8fc2001c 	lw	v0,28(s8)
cb400c28:	03c0e821 	move	sp,s8
cb400c2c:	8fbf0024 	lw	ra,36(sp)
cb400c30:	8fbe0020 	lw	s8,32(sp)
cb400c34:	27bd0028 	addiu	sp,sp,40
cb400c38:	03e00008 	jr	ra
cb400c3c:	00000000 	nop

cb400c40 <hantro_module_exit>:
cb400c40:	27bdffe8 	addiu	sp,sp,-24
cb400c44:	afbf0014 	sw	ra,20(sp)
cb400c48:	afbe0010 	sw	s8,16(sp)
cb400c4c:	03a0f021 	move	s8,sp
cb400c50:	3c02cb40 	lui	v0,0xcb40
cb400c54:	24442024 	addiu	a0,v0,8228
cb400c58:	0ed0033e 	jal	0xcb400cf8 <driver_unregister>
cb400c5c:	00000000 	nop
cb400c60:	24040100 	li	a0,256
cb400c64:	3c02cb40 	lui	v0,0xcb40
cb400c68:	24450f60 	addiu	a1,v0,3936
cb400c6c:	0ed00338 	jal	0xcb400ce0 <unregister_chrdev>
cb400c70:	00000000 	nop
cb400c74:	03c0e821 	move	sp,s8
cb400c78:	8fbf0014 	lw	ra,20(sp)
cb400c7c:	8fbe0010 	lw	s8,16(sp)
cb400c80:	27bd0018 	addiu	sp,sp,24
cb400c84:	03e00008 	jr	ra
cb400c88:	00000000 	nop
cb400c8c:	3c030001 	lui	v1,0x1
cb400c90:	3463001d 	ori	v1,v1,0x1d
cb400c94:	0000000c 	syscall	# syscall 0x0001001d OSSemCreate
cb400c98:	3c030001 	lui	v1,0x1
cb400c9c:	3463001e 	ori	v1,v1,0x1e
cb400ca0:	0000000c 	syscall	# syscall 0x0001001e OSSemDel
cb400ca4:	3c030001 	lui	v1,0x1
cb400ca8:	3463001f 	ori	v1,v1,0x1f
cb400cac:	0000000c 	syscall	# syscall 0x0001001f OSSemPend
cb400cb0:	3c030001 	lui	v1,0x1
cb400cb4:	34630020 	ori	v1,v1,0x20
cb400cb8:	0000000c 	syscall	# syscall 0x00010020 OSSemPost
cb400cbc:	3c030001 	lui	v1,0x1
cb400cc0:	34630079 	ori	v1,v1,0x79
cb400cc4:	0000000c 	syscall	# syscall 0x00010079 get_ic_type
cb400cc8:	3c030002 	lui	v1,0x2
cb400ccc:	34630017 	ori	v1,v1,0x17
cb400cd0:	0000000c 	syscall	# syscall 0x00020017 request_irq
cb400cd4:	3c030002 	lui	v1,0x2
cb400cd8:	34630025 	ori	v1,v1,0x25
cb400cdc:	0000000c 	syscall	# syscall 0x00020025 register_chrdev
cb400ce0:	3c030002 	lui	v1,0x2
cb400ce4:	34630026 	ori	v1,v1,0x26
cb400ce8:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev
cb400cec:	3c030002 	lui	v1,0x2
cb400cf0:	34630032 	ori	v1,v1,0x32
cb400cf4:	0000000c 	syscall	# syscall 0x00020032 driver_register
cb400cf8:	3c030002 	lui	v1,0x2
cb400cfc:	34630033 	ori	v1,v1,0x33
cb400d00:	0000000c 	syscall	# syscall 0x00020033 driver_unregister
cb400d04:	3c030002 	lui	v1,0x2
cb400d08:	34630062 	ori	v1,v1,0x62
cb400d0c:	0000000c 	syscall	# syscall 0x00020062 printk
cb400d10:	3c03001a 	lui	v1,0x1a
cb400d14:	34630004 	ori	v1,v1,0x4
cb400d18:	0000000c 	syscall	# syscall 0x001a0004 enable_module_clk
cb400d1c:	3c03001a 	lui	v1,0x1a
cb400d20:	34630005 	ori	v1,v1,0x5
cb400d24:	0000000c 	syscall	# syscall 0x001a0005 disable_module_clk
cb400d28:	3c03001a 	lui	v1,0x1a
cb400d2c:	34630006 	ori	v1,v1,0x6
cb400d30:	0000000c 	syscall	# syscall 0x001a0006 mfp_module_reset
cb400d34:	3d3d3d3d 	.word	0x3d3d3d3d
cb400d38:	56454420 	bnel	s2,a1,0xcb411dbc
cb400d3c:	4444415f 	.word	0x4444415f
cb400d40:	203a2052 	addi	k0,at,8274
cb400d44:	746e6168 	jalx	0xc1b985a0
cb400d48:	6f206f72 	.word	0x6f206f72
cb400d4c:	6961206e 	.word	0x6961206e
cb400d50:	00000a72 	tlt	zero,zero,0x29
cb400d54:	746e6168 	jalx	0xc1b985a0
cb400d58:	645f6f72 	.word	0x645f6f72
cb400d5c:	3a207672 	xori	zero,s1,0x7672
cb400d60:	6d657320 	.word	0x6d657320
cb400d64:	6e695f69 	.word	0x6e695f69
cb400d68:	66207469 	.word	0x66207469
cb400d6c:	656c6961 	.word	0x656c6961
cb400d70:	00000a64 	.word	0xa64
cb400d74:	746e6168 	jalx	0xc1b985a0
cb400d78:	645f6f72 	.word	0x645f6f72
cb400d7c:	3a207672 	xori	zero,s1,0x7672
cb400d80:	6e616820 	.word	0x6e616820
cb400d84:	206f7274 	addi	t7,v1,29300
cb400d88:	6574756d 	.word	0x6574756d
cb400d8c:	756e2078 	jalx	0xc5b881e0
cb400d90:	000a6c6c 	.word	0xa6c6c
cb400d94:	746e6168 	jalx	0xc1b985a0
cb400d98:	645f6f72 	.word	0x645f6f72
cb400d9c:	3a207672 	xori	zero,s1,0x7672
cb400da0:	6d657320 	.word	0x6d657320
cb400da4:	7365645f 	udi15	k1,a1,t4,0x11
cb400da8:	796f7274 	.word	0x796f7274
cb400dac:	69616620 	.word	0x69616620
cb400db0:	2c64656c 	sltiu	a0,v1,25964
cb400db4:	6d6f7320 	.word	0x6d6f7320
cb400db8:	69687465 	.word	0x69687465
cb400dbc:	6520676e 	.word	0x6520676e
cb400dc0:	726f7272 	.word	0x726f7272
cb400dc4:	0000000a 	movz	zero,zero,zero
cb400dc8:	746e6168 	jalx	0xc1b985a0
cb400dcc:	645f6f72 	.word	0x645f6f72
cb400dd0:	3a207672 	xori	zero,s1,0x7672
cb400dd4:	6e616820 	.word	0x6e616820
cb400dd8:	206f7274 	addi	t7,v1,29300
cb400ddc:	20676572 	addi	a3,v1,25970
cb400de0:	6e6e6163 	.word	0x6e6e6163
cb400de4:	6e20746f 	.word	0x6e20746f
cb400de8:	6220746f 	.word	0x6220746f
cb400dec:	616d2065 	.word	0x616d2065
cb400df0:	61756e6e 	.word	0x61756e6e
cb400df4:	20796c6c 	addi	t9,v1,27756
cb400df8:	2c746573 	sltiu	s4,v1,25971
cb400dfc:	65727020 	.word	0x65727020
cb400e00:	6c617620 	.word	0x6c617620
cb400e04:	3d206575 	.word	0x3d206575
cb400e08:	25783020 	addiu	t8,t3,12320
cb400e0c:	63203b78 	.word	0x63203b78
cb400e10:	76207275 	jalx	0xc881c9d4
cb400e14:	65756c61 	.word	0x65756c61
cb400e18:	2578303d 	addiu	t8,t3,12349
cb400e1c:	00000a78 	.word	0xa78
cb400e20:	746e6168 	jalx	0xc1b985a0
cb400e24:	645f6f72 	.word	0x645f6f72
cb400e28:	3a207672 	xori	zero,s1,0x7672
cb400e2c:	74616620 	jalx	0xc1859880
cb400e30:	65206c61 	.word	0x65206c61
cb400e34:	726f7272 	.word	0x726f7272
cb400e38:	0000000a 	movz	zero,zero,zero
cb400e3c:	746e6168 	jalx	0xc1b985a0
cb400e40:	645f6f72 	.word	0x645f6f72
cb400e44:	3a207672 	xori	zero,s1,0x7672
cb400e48:	6e616820 	.word	0x6e616820
cb400e4c:	206f7274 	addi	t7,v1,29300
cb400e50:	76697264 	jalx	0xc9a5c990
cb400e54:	6e207265 	.word	0x6e207265
cb400e58:	6f20746f 	.word	0x6f20746f
cb400e5c:	206e6570 	addi	t6,v1,25968
cb400e60:	0a746579 	j	0xc9d195e4
cb400e64:	00000000 	nop
cb400e68:	746e6168 	jalx	0xc1b985a0
cb400e6c:	645f6f72 	.word	0x645f6f72
cb400e70:	3a207672 	xori	zero,s1,0x7672
cb400e74:	6e616820 	.word	0x6e616820
cb400e78:	206f7274 	addi	t7,v1,29300
cb400e7c:	656d6974 	.word	0x656d6974
cb400e80:	2074756f 	addi	s4,v1,30063
cb400e84:	61747328 	.word	0x61747328
cb400e88:	3d737574 	.word	0x3d737574
cb400e8c:	78257830 	.word	0x78257830
cb400e90:	00000a29 	.word	0xa29
cb400e94:	746e6168 	jalx	0xc1b985a0
cb400e98:	645f6f72 	.word	0x645f6f72
cb400e9c:	3a207672 	xori	zero,s1,0x7672
cb400ea0:	6d642520 	.word	0x6d642520
cb400ea4:	6c652073 	.word	0x6c652073
cb400ea8:	65737061 	.word	0x65737061
cb400eac:	6168202c 	.word	0x6168202c
cb400eb0:	6f72746e 	.word	0x6f72746e
cb400eb4:	74732820 	jalx	0xc1cca080
cb400eb8:	73757461 	.word	0x73757461
cb400ebc:	2578303d 	addiu	t8,t3,12349
cb400ec0:	6d202978 	.word	0x6d202978
cb400ec4:	62207961 	.word	0x62207961
cb400ec8:	6f6e2065 	.word	0x6f6e2065
cb400ecc:	74732074 	jalx	0xc1cc81d0
cb400ed0:	65747261 	.word	0x65747261
cb400ed4:	726f2064 	.word	0x726f2064
cb400ed8:	61656420 	.word	0x61656420
cb400edc:	00000a64 	.word	0xa64
cb400ee0:	746e6168 	jalx	0xc1b985a0
cb400ee4:	645f6f72 	.word	0x645f6f72
cb400ee8:	3a207672 	xori	zero,s1,0x7672
cb400eec:	6d6f7320 	.word	0x6d6f7320
cb400ef0:	69687465 	.word	0x69687465
cb400ef4:	7720676e 	jalx	0xcc819db8
cb400ef8:	676e6f72 	.word	0x676e6f72
cb400efc:	7265202c 	.word	0x7265202c
cb400f00:	3d6f6e72 	.word	0x3d6f6e72
cb400f04:	000a6425 	.word	0xa6425
cb400f08:	746e6168 	jalx	0xc1b985a0
cb400f0c:	645f6f72 	.word	0x645f6f72
cb400f10:	203a7672 	addi	k0,at,30322
cb400f14:	73206f6e 	.word	0x73206f6e
cb400f18:	20686375 	addi	t0,v1,25461
cb400f1c:	0a646d63 	j	0xc991b58c
cb400f20:	00000000 	nop
cb400f24:	746e6168 	jalx	0xc1b985a0
cb400f28:	645f6f72 	.word	0x645f6f72
cb400f2c:	3a207672 	xori	zero,s1,0x7672
cb400f30:	6e616820 	.word	0x6e616820
cb400f34:	5f6f7274 	.word	0x5f6f7274
cb400f38:	70737573 	.word	0x70737573
cb400f3c:	0a646e65 	j	0xc991b994
cb400f40:	00000000 	nop
cb400f44:	746e6168 	jalx	0xc1b985a0
cb400f48:	645f6f72 	.word	0x645f6f72
cb400f4c:	3a207672 	xori	zero,s1,0x7672
cb400f50:	6e616820 	.word	0x6e616820
cb400f54:	206f7274 	addi	t7,v1,29300
cb400f58:	75736572 	jalx	0xc5cd95c8
cb400f5c:	000a656d 	.word	0xa656d
cb400f60:	746e6168 	jalx	0xc1b985a0
cb400f64:	00006f72 	tlt	zero,zero,0x1bd
cb400f68:	6d3e343c 	.word	0x6d3e343c
cb400f6c:	3a637369 	xori	v1,s3,0x7369
cb400f70:	6e616320 	.word	0x6e616320
cb400f74:	67207427 	.word	0x67207427
cb400f78:	6d207465 	.word	0x6d207465
cb400f7c:	726f6a61 	.word	0x726f6a61
cb400f80:	0a642520 	j	0xc9909480
cb400f84:	00000000 	nop
cb400f88:	746e6168 	jalx	0xc1b985a0
cb400f8c:	645f6f72 	.word	0x645f6f72
cb400f90:	3a207672 	xori	zero,s1,0x7672
cb400f94:	6e616320 	.word	0x6e616320
cb400f98:	72207427 	.word	0x72207427
cb400f9c:	73696765 	.word	0x73696765
cb400fa0:	20726574 	addi	s2,v1,25972
cb400fa4:	76697264 	jalx	0xc9a5c990
cb400fa8:	25207265 	addiu	zero,t1,29285
cb400fac:	00000073 	tltu	zero,zero,0x1
cb400fb0:	746e6168 	jalx	0xc1b985a0
cb400fb4:	695f6f72 	.word	0x695f6f72
cb400fb8:	00007273 	tltu	zero,zero,0x1c9
cb400fbc:	746e6168 	jalx	0xc1b985a0
cb400fc0:	645f6f72 	.word	0x645f6f72
cb400fc4:	3a207672 	xori	zero,s1,0x7672
cb400fc8:	67657220 	.word	0x67657220
cb400fcc:	65747369 	.word	0x65747369
cb400fd0:	61682072 	.word	0x61682072
cb400fd4:	6f72746e 	.word	0x6f72746e
cb400fd8:	71726920 	.word	0x71726920
cb400fdc:	69616620 	.word	0x69616620
cb400fe0:	2164656c 	addi	a0,t3,25964
cb400fe4:	0000000a 	movz	zero,zero,zero
cb400fe8:	3d3d3d3d 	.word	0x3d3d3d3d
cb400fec:	6e616820 	.word	0x6e616820
cb400ff0:	5f6f7274 	.word	0x5f6f7274
cb400ff4:	20767264 	addi	s6,v1,29284
cb400ff8:	6e75203a 	.word	0x6e75203a
cb400ffc:	776f6e6b 	jalx	0xcdbdb9ac
cb401000:	20636920 	addi	v1,v1,26912
cb401004:	65707974 	.word	0x65707974
cb401008:	25783020 	addiu	t8,t3,12320
cb40100c:	64202c78 	.word	0x64202c78
cb401010:	75616665 	jalx	0xc5859994
cb401014:	3520746c 	ori	zero,t1,0x746c
cb401018:	0a393030 	j	0xc8e4c0c0
cb40101c:	00000000 	nop
cb401020:	3d3d3d3d 	.word	0x3d3d3d3d
cb401024:	6e616820 	.word	0x6e616820
cb401028:	5f6f7274 	.word	0x5f6f7274
cb40102c:	20767264 	addi	s6,v1,29284
cb401030:	6369203a 	.word	0x6369203a
cb401034:	70797420 	.word	0x70797420
cb401038:	4c472065 	.word	0x4c472065
cb40103c:	000a6425 	.word	0xa6425
