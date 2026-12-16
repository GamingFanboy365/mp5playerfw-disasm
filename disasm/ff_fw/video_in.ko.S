# video_in.ko
# sha256 be11d30d030b96e7e110f99b57a85fe3822dcf70c41aafb155314635248571be
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0xd6002830
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .text         000061b4  d6000000  d6000000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 __ksymtab_strings 00000034  d60061b4  d60061b4  00006228  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   2 __ksymtab     00000018  d60061e8  d60061e8  0000625c  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, DATA
#   3 .data         00000318  d6007000  d6007000  00006278  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .gnu.linkonce.this_module 0000008c  d6007318  d6007318  00006590  2**2
#                   CONTENTS, ALLOC, LOAD, DATA, LINK_ONCE_DISCARD
#   5 .bss          00000270  d60073a8  d60073a8  0000661c  2**3
#                   ALLOC
#   6 .reginfo      00000018  00000000  00000000  0000661c  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   7 .pdr          00000cc0  00000000  00000000  00006634  2**2
#                   CONTENTS, READONLY
#   8 .mdebug.abi32 00000000  00000000  00000000  000072f4  2**0
#                   CONTENTS, READONLY
#   9 .debug_abbrev 000010ce  00000000  00000000  000072f4  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  10 .debug_info   00006243  00000000  00000000  000083c2  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_line   00001ef8  00000000  00000000  0000e605  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_frame  00000870  00000000  00000000  00010500  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_pubnames 00000900  00000000  00000000  00010d70  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_aranges 000000e0  00000000  00000000  00011670  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_ranges 000003e8  00000000  00000000  00011750  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .debug_str    00001c1f  00000000  00000000  00011b38  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  17 .comment      00000183  00000000  00000000  00013757  2**0
#                   CONTENTS, READONLY



Disassembly of section .text:

d6000000 <vi_ext_mod_work_on>:
d6000000:	27bdffe0 	addiu	sp,sp,-32
d6000004:	afb00010 	sw	s0,16(sp)
d6000008:	afbf0018 	sw	ra,24(sp)
d600000c:	afb10014 	sw	s1,20(sp)
d6000010:	3c10d600 	lui	s0,0xd600
d6000014:	8e0773b8 	lw	a3,29624(s0)
d6000018:	10e0001f 	beqz	a3,d6000098 <vi_ext_mod_work_on+0x98>
d600001c:	3c08d600 	lui	t0,0xd600
d6000020:	3c11d600 	lui	s1,0xd600
d6000024:	8e28730c 	lw	t0,29452(s1)
d6000028:	2d020020 	sltiu	v0,t0,32
d600002c:	1440004f 	bnez	v0,d600016c <vi_ext_mod_work_on+0x16c>
d6000030:	24060001 	li	a2,1
d6000034:	2d040020 	sltiu	a0,t0,32
d6000038:	10800007 	beqz	a0,d6000058 <vi_ext_mod_work_on+0x58>
d600003c:	24030001 	li	v1,1
d6000040:	10e3005c 	beq	a3,v1,d60001b4 <vi_ext_mod_work_on+0x1b4>
d6000044:	240c0002 	li	t4,2
d6000048:	10ec0084 	beq	a3,t4,d600025c <vi_ext_mod_work_on+0x25c>
d600004c:	240f0003 	li	t7,3
d6000050:	10ef00b4 	beq	a3,t7,d6000324 <vi_ext_mod_work_on+0x324>
d6000054:	00000000 	nop
d6000058:	0d8012f1 	jal	d6004bc4 <mdelay>
d600005c:	2404000a 	li	a0,10
d6000060:	8e25730c 	lw	a1,29452(s1)
d6000064:	8e0473b8 	lw	a0,29624(s0)
d6000068:	2cb00020 	sltiu	s0,a1,32
d600006c:	12000007 	beqz	s0,d600008c <vi_ext_mod_work_on+0x8c>
d6000070:	24060001 	li	a2,1
d6000074:	1086006f 	beq	a0,a2,d6000234 <vi_ext_mod_work_on+0x234>
d6000078:	24030002 	li	v1,2
d600007c:	10830080 	beq	a0,v1,d6000280 <vi_ext_mod_work_on+0x280>
d6000080:	24020003 	li	v0,3
d6000084:	108200b0 	beq	a0,v0,d6000348 <vi_ext_mod_work_on+0x348>
d6000088:	00000000 	nop
d600008c:	0d8012f1 	jal	d6004bc4 <mdelay>
d6000090:	2404000a 	li	a0,10
d6000094:	3c08d600 	lui	t0,0xd600
d6000098:	8d0773bc 	lw	a3,29628(t0)
d600009c:	10e0000f 	beqz	a3,d60000dc <vi_ext_mod_work_on+0xdc>
d60000a0:	8fbf0018 	lw	ra,24(sp)
d60000a4:	3c0ed600 	lui	t6,0xd600
d60000a8:	8dc87310 	lw	t0,29456(t6)
d60000ac:	2d0d0020 	sltiu	t5,t0,32
d60000b0:	15a0000e 	bnez	t5,d60000ec <vi_ext_mod_work_on+0xec>
d60000b4:	24060001 	li	a2,1
d60000b8:	2d190020 	sltiu	t9,t0,32
d60000bc:	1720001b 	bnez	t9,d600012c <vi_ext_mod_work_on+0x12c>
d60000c0:	24030001 	li	v1,1
d60000c4:	8fbf0018 	lw	ra,24(sp)
d60000c8:	8fb10014 	lw	s1,20(sp)
d60000cc:	8fb00010 	lw	s0,16(sp)
d60000d0:	2404000a 	li	a0,10
d60000d4:	098012f1 	j	d6004bc4 <mdelay>
d60000d8:	27bd0020 	addiu	sp,sp,32
d60000dc:	8fb10014 	lw	s1,20(sp)
d60000e0:	8fb00010 	lw	s0,16(sp)
d60000e4:	03e00008 	jr	ra
d60000e8:	27bd0020 	addiu	sp,sp,32
d60000ec:	10e60045 	beq	a3,a2,d6000204 <vi_ext_mod_work_on+0x204>
d60000f0:	24050002 	li	a1,2
d60000f4:	10e50076 	beq	a3,a1,d60002d0 <vi_ext_mod_work_on+0x2d0>
d60000f8:	3c10b01c 	lui	s0,0xb01c
d60000fc:	24060003 	li	a2,3
d6000100:	14e6ffee 	bne	a3,a2,d60000bc <vi_ext_mod_work_on+0xbc>
d6000104:	2d190020 	sltiu	t9,t0,32
d6000108:	1500ffec 	bnez	t0,d60000bc <vi_ext_mod_work_on+0xbc>
d600010c:	3c18b002 	lui	t8,0xb002
d6000110:	370c0018 	ori	t4,t8,0x18
d6000114:	8d8e0000 	lw	t6,0(t4)
d6000118:	240fff9f 	li	t7,-97
d600011c:	01cf6824 	and	t5,t6,t7
d6000120:	35a40030 	ori	a0,t5,0x30
d6000124:	ad840000 	sw	a0,0(t4)
d6000128:	24030001 	li	v1,1
d600012c:	10e30074 	beq	a3,v1,d6000300 <vi_ext_mod_work_on+0x300>
d6000130:	24050002 	li	a1,2
d6000134:	10e5008e 	beq	a3,a1,d6000370 <vi_ext_mod_work_on+0x370>
d6000138:	24090003 	li	t1,3
d600013c:	14e9ffe2 	bne	a3,t1,d60000c8 <vi_ext_mod_work_on+0xc8>
d6000140:	8fbf0018 	lw	ra,24(sp)
d6000144:	1500ffe1 	bnez	t0,d60000cc <vi_ext_mod_work_on+0xcc>
d6000148:	8fb10014 	lw	s1,20(sp)
d600014c:	3c02b002 	lui	v0,0xb002
d6000150:	344a0018 	ori	t2,v0,0x18
d6000154:	8d4b0000 	lw	t3,0(t2)
d6000158:	2406fffb 	li	a2,-5
d600015c:	01661824 	and	v1,t3,a2
d6000160:	ad430000 	sw	v1,0(t2)
d6000164:	1000ffd8 	b	d60000c8 <vi_ext_mod_work_on+0xc8>
d6000168:	8fbf0018 	lw	ra,24(sp)
d600016c:	10e6001a 	beq	a3,a2,d60001d8 <vi_ext_mod_work_on+0x1d8>
d6000170:	3c04b01c 	lui	a0,0xb01c
d6000174:	24040002 	li	a0,2
d6000178:	10e40049 	beq	a3,a0,d60002a0 <vi_ext_mod_work_on+0x2a0>
d600017c:	3c0bb01c 	lui	t3,0xb01c
d6000180:	24060003 	li	a2,3
d6000184:	14e6ffac 	bne	a3,a2,d6000038 <vi_ext_mod_work_on+0x38>
d6000188:	2d040020 	sltiu	a0,t0,32
d600018c:	1500ffaa 	bnez	t0,d6000038 <vi_ext_mod_work_on+0x38>
d6000190:	3c02b002 	lui	v0,0xb002
d6000194:	345f0018 	ori	ra,v0,0x18
d6000198:	8fe90000 	lw	t1,0(ra)
d600019c:	240aff9f 	li	t2,-97
d60001a0:	012a1824 	and	v1,t1,t2
d60001a4:	34650030 	ori	a1,v1,0x30
d60001a8:	afe50000 	sw	a1,0(ra)
d60001ac:	1000ffa4 	b	d6000040 <vi_ext_mod_work_on+0x40>
d60001b0:	24030001 	li	v1,1
d60001b4:	3c0bb01c 	lui	t3,0xb01c
d60001b8:	35620008 	ori	v0,t3,0x8
d60001bc:	01071804 	sllv	v1,a3,t0
d60001c0:	8c4d0000 	lw	t5,0(v0)
d60001c4:	00037027 	nor	t6,zero,v1
d60001c8:	01ae4024 	and	t0,t5,t6
d60001cc:	ac480000 	sw	t0,0(v0)
d60001d0:	1000ffa1 	b	d6000058 <vi_ext_mod_work_on+0x58>
d60001d4:	00000000 	nop
d60001d8:	34850004 	ori	a1,a0,0x4
d60001dc:	8ca90000 	lw	t1,0(a1)
d60001e0:	01073004 	sllv	a2,a3,t0
d60001e4:	00065027 	nor	t2,zero,a2
d60001e8:	012a1824 	and	v1,t1,t2
d60001ec:	aca30000 	sw	v1,0(a1)
d60001f0:	8c990000 	lw	t9,0(a0)
d60001f4:	0326c025 	or	t8,t9,a2
d60001f8:	ac980000 	sw	t8,0(a0)
d60001fc:	1000ff8e 	b	d6000038 <vi_ext_mod_work_on+0x38>
d6000200:	2d040020 	sltiu	a0,t0,32
d6000204:	3c04b01c 	lui	a0,0xb01c
d6000208:	348f0004 	ori	t7,a0,0x4
d600020c:	8df90000 	lw	t9,0(t7)
d6000210:	01073004 	sllv	a2,a3,t0
d6000214:	0006f827 	nor	ra,zero,a2
d6000218:	033fc024 	and	t8,t9,ra
d600021c:	adf80000 	sw	t8,0(t7)
d6000220:	8c8b0000 	lw	t3,0(a0)
d6000224:	01661025 	or	v0,t3,a2
d6000228:	ac820000 	sw	v0,0(a0)
d600022c:	1000ffa3 	b	d60000bc <vi_ext_mod_work_on+0xbc>
d6000230:	2d190020 	sltiu	t9,t0,32
d6000234:	3c11b01c 	lui	s1,0xb01c
d6000238:	36220008 	ori	v0,s1,0x8
d600023c:	8c430000 	lw	v1,0(v0)
d6000240:	00a42004 	sllv	a0,a0,a1
d6000244:	00645025 	or	t2,v1,a0
d6000248:	ac4a0000 	sw	t2,0(v0)
d600024c:	0d8012f1 	jal	d6004bc4 <mdelay>
d6000250:	2404000a 	li	a0,10
d6000254:	1000ff90 	b	d6000098 <vi_ext_mod_work_on+0x98>
d6000258:	3c08d600 	lui	t0,0xd600
d600025c:	3c07b01c 	lui	a3,0xb01c
d6000260:	34e20014 	ori	v0,a3,0x14
d6000264:	01031804 	sllv	v1,v1,t0
d6000268:	8c4d0000 	lw	t5,0(v0)
d600026c:	00037027 	nor	t6,zero,v1
d6000270:	01ae4024 	and	t0,t5,t6
d6000274:	ac480000 	sw	t0,0(v0)
d6000278:	1000ff77 	b	d6000058 <vi_ext_mod_work_on+0x58>
d600027c:	00000000 	nop
d6000280:	3c09b01c 	lui	t1,0xb01c
d6000284:	35220014 	ori	v0,t1,0x14
d6000288:	8c430000 	lw	v1,0(v0)
d600028c:	00a62004 	sllv	a0,a2,a1
d6000290:	00645025 	or	t2,v1,a0
d6000294:	ac4a0000 	sw	t2,0(v0)
d6000298:	1000ffec 	b	d600024c <vi_ext_mod_work_on+0x24c>
d600029c:	00000000 	nop
d60002a0:	356c0010 	ori	t4,t3,0x10
d60002a4:	8d8e0000 	lw	t6,0(t4)
d60002a8:	01063004 	sllv	a2,a2,t0
d60002ac:	00067827 	nor	t7,zero,a2
d60002b0:	01cf6824 	and	t5,t6,t7
d60002b4:	ad8d0000 	sw	t5,0(t4)
d60002b8:	3564000c 	ori	a0,t3,0xc
d60002bc:	8c990000 	lw	t9,0(a0)
d60002c0:	0326c025 	or	t8,t9,a2
d60002c4:	ac980000 	sw	t8,0(a0)
d60002c8:	1000ff5b 	b	d6000038 <vi_ext_mod_work_on+0x38>
d60002cc:	2d040020 	sltiu	a0,t0,32
d60002d0:	36110010 	ori	s1,s0,0x10
d60002d4:	8e2a0000 	lw	t2,0(s1)
d60002d8:	01063004 	sllv	a2,a2,t0
d60002dc:	00061827 	nor	v1,zero,a2
d60002e0:	01434824 	and	t1,t2,v1
d60002e4:	ae290000 	sw	t1,0(s1)
d60002e8:	3604000c 	ori	a0,s0,0xc
d60002ec:	8c8b0000 	lw	t3,0(a0)
d60002f0:	01661025 	or	v0,t3,a2
d60002f4:	ac820000 	sw	v0,0(a0)
d60002f8:	1000ff70 	b	d60000bc <vi_ext_mod_work_on+0xbc>
d60002fc:	2d190020 	sltiu	t9,t0,32
d6000300:	3c1fb01c 	lui	ra,0xb01c
d6000304:	37e20008 	ori	v0,ra,0x8
d6000308:	01071804 	sllv	v1,a3,t0
d600030c:	8c500000 	lw	s0,0(v0)
d6000310:	00038827 	nor	s1,zero,v1
d6000314:	02114024 	and	t0,s0,s1
d6000318:	ac480000 	sw	t0,0(v0)
d600031c:	1000ff6a 	b	d60000c8 <vi_ext_mod_work_on+0xc8>
d6000320:	8fbf0018 	lw	ra,24(sp)
d6000324:	1500ff4c 	bnez	t0,d6000058 <vi_ext_mod_work_on+0x58>
d6000328:	3c05b002 	lui	a1,0xb002
d600032c:	34b80018 	ori	t8,a1,0x18
d6000330:	8f060000 	lw	a2,0(t8)
d6000334:	241ffffb 	li	ra,-5
d6000338:	00dfc824 	and	t9,a2,ra
d600033c:	af190000 	sw	t9,0(t8)
d6000340:	1000ff45 	b	d6000058 <vi_ext_mod_work_on+0x58>
d6000344:	00000000 	nop
d6000348:	14a0ff50 	bnez	a1,d600008c <vi_ext_mod_work_on+0x8c>
d600034c:	3c07b002 	lui	a3,0xb002
d6000350:	34e40018 	ori	a0,a3,0x18
d6000354:	8c8c0000 	lw	t4,0(a0)
d6000358:	358b0004 	ori	t3,t4,0x4
d600035c:	ac8b0000 	sw	t3,0(a0)
d6000360:	0d8012f1 	jal	d6004bc4 <mdelay>
d6000364:	2404000a 	li	a0,10
d6000368:	1000ff4b 	b	d6000098 <vi_ext_mod_work_on+0x98>
d600036c:	3c08d600 	lui	t0,0xd600
d6000370:	3c07b01c 	lui	a3,0xb01c
d6000374:	34e20014 	ori	v0,a3,0x14
d6000378:	01031804 	sllv	v1,v1,t0
d600037c:	8c500000 	lw	s0,0(v0)
d6000380:	00038827 	nor	s1,zero,v1
d6000384:	02114024 	and	t0,s0,s1
d6000388:	ac480000 	sw	t0,0(v0)
d600038c:	1000ff4e 	b	d60000c8 <vi_ext_mod_work_on+0xc8>
d6000390:	8fbf0018 	lw	ra,24(sp)

d6000394 <vi_ext_mod_enter_standby>:
d6000394:	3c02d600 	lui	v0,0xd600
d6000398:	8c4773bc 	lw	a3,29628(v0)
d600039c:	10e00011 	beqz	a3,d60003e4 <vi_ext_mod_enter_standby+0x50>
d60003a0:	00000000 	nop
d60003a4:	3c04d600 	lui	a0,0xd600
d60003a8:	8c887310 	lw	t0,29456(a0)
d60003ac:	2d030020 	sltiu	v1,t0,32
d60003b0:	1460000e 	bnez	v1,d60003ec <vi_ext_mod_enter_standby+0x58>
d60003b4:	24060001 	li	a2,1
d60003b8:	2d0d0020 	sltiu	t5,t0,32
d60003bc:	11a00009 	beqz	t5,d60003e4 <vi_ext_mod_enter_standby+0x50>
d60003c0:	24040001 	li	a0,1
d60003c4:	10e40026 	beq	a3,a0,d6000460 <vi_ext_mod_enter_standby+0xcc>
d60003c8:	3c0eb01c 	lui	t6,0xb01c
d60003cc:	240f0002 	li	t7,2
d60003d0:	50ef002a 	beql	a3,t7,d600047c <vi_ext_mod_enter_standby+0xe8>
d60003d4:	3c07b01c 	lui	a3,0xb01c
d60003d8:	24180003 	li	t8,3
d60003dc:	10f8003a 	beq	a3,t8,d60004c8 <vi_ext_mod_enter_standby+0x134>
d60003e0:	00000000 	nop
d60003e4:	03e00008 	jr	ra
d60003e8:	00001021 	move	v0,zero
d60003ec:	10e60010 	beq	a3,a2,d6000430 <vi_ext_mod_enter_standby+0x9c>
d60003f0:	240c0002 	li	t4,2
d60003f4:	10ec0028 	beq	a3,t4,d6000498 <vi_ext_mod_enter_standby+0x104>
d60003f8:	3c0db01c 	lui	t5,0xb01c
d60003fc:	24060003 	li	a2,3
d6000400:	14e6ffee 	bne	a3,a2,d60003bc <vi_ext_mod_enter_standby+0x28>
d6000404:	2d0d0020 	sltiu	t5,t0,32
d6000408:	1500ffec 	bnez	t0,d60003bc <vi_ext_mod_enter_standby+0x28>
d600040c:	3c0cb002 	lui	t4,0xb002
d6000410:	35850018 	ori	a1,t4,0x18
d6000414:	8caa0000 	lw	t2,0(a1)
d6000418:	240bff9f 	li	t3,-97
d600041c:	014b4824 	and	t1,t2,t3
d6000420:	35240030 	ori	a0,t1,0x30
d6000424:	aca40000 	sw	a0,0(a1)
d6000428:	1000ffe4 	b	d60003bc <vi_ext_mod_enter_standby+0x28>
d600042c:	2d0d0020 	sltiu	t5,t0,32
d6000430:	3c04b01c 	lui	a0,0xb01c
d6000434:	34850004 	ori	a1,a0,0x4
d6000438:	8caa0000 	lw	t2,0(a1)
d600043c:	01073004 	sllv	a2,a3,t0
d6000440:	00065827 	nor	t3,zero,a2
d6000444:	014b4824 	and	t1,t2,t3
d6000448:	aca90000 	sw	t1,0(a1)
d600044c:	8c830000 	lw	v1,0(a0)
d6000450:	00661025 	or	v0,v1,a2
d6000454:	ac820000 	sw	v0,0(a0)
d6000458:	1000ffd8 	b	d60003bc <vi_ext_mod_enter_standby+0x28>
d600045c:	2d0d0020 	sltiu	t5,t0,32
d6000460:	35c20008 	ori	v0,t6,0x8
d6000464:	8c430000 	lw	v1,0(v0)
d6000468:	01072004 	sllv	a0,a3,t0
d600046c:	00644025 	or	t0,v1,a0
d6000470:	ac480000 	sw	t0,0(v0)
d6000474:	03e00008 	jr	ra
d6000478:	00001021 	move	v0,zero
d600047c:	34e20014 	ori	v0,a3,0x14
d6000480:	8c430000 	lw	v1,0(v0)
d6000484:	01042004 	sllv	a0,a0,t0
d6000488:	00644025 	or	t0,v1,a0
d600048c:	ac480000 	sw	t0,0(v0)
d6000490:	1000fff8 	b	d6000474 <vi_ext_mod_enter_standby+0xe0>
d6000494:	00000000 	nop
d6000498:	35ae0010 	ori	t6,t5,0x10
d600049c:	8dd80000 	lw	t8,0(t6)
d60004a0:	01063004 	sllv	a2,a2,t0
d60004a4:	0006c827 	nor	t9,zero,a2
d60004a8:	03197824 	and	t7,t8,t9
d60004ac:	adcf0000 	sw	t7,0(t6)
d60004b0:	35a4000c 	ori	a0,t5,0xc
d60004b4:	8c830000 	lw	v1,0(a0)
d60004b8:	00661025 	or	v0,v1,a2
d60004bc:	ac820000 	sw	v0,0(a0)
d60004c0:	1000ffbe 	b	d60003bc <vi_ext_mod_enter_standby+0x28>
d60004c4:	2d0d0020 	sltiu	t5,t0,32
d60004c8:	1500ffc6 	bnez	t0,d60003e4 <vi_ext_mod_enter_standby+0x50>
d60004cc:	00000000 	nop
d60004d0:	3c03b002 	lui	v1,0xb002
d60004d4:	34790018 	ori	t9,v1,0x18
d60004d8:	8f260000 	lw	a2,0(t9)
d60004dc:	34c20004 	ori	v0,a2,0x4
d60004e0:	af220000 	sw	v0,0(t9)
d60004e4:	03e00008 	jr	ra
d60004e8:	00001021 	move	v0,zero

d60004ec <vi_ext_mod_exit_standby>:
d60004ec:	27bdffe8 	addiu	sp,sp,-24
d60004f0:	afbf0010 	sw	ra,16(sp)
d60004f4:	3c02d600 	lui	v0,0xd600
d60004f8:	8c4773bc 	lw	a3,29628(v0)
d60004fc:	50e00012 	beqzl	a3,d6000548 <vi_ext_mod_exit_standby+0x5c>
d6000500:	8fbf0010 	lw	ra,16(sp)
d6000504:	3c04d600 	lui	a0,0xd600
d6000508:	8c887310 	lw	t0,29456(a0)
d600050c:	2d030020 	sltiu	v1,t0,32
d6000510:	14600010 	bnez	v1,d6000554 <vi_ext_mod_exit_standby+0x68>
d6000514:	24060001 	li	a2,1
d6000518:	2d0c0020 	sltiu	t4,t0,32
d600051c:	11800007 	beqz	t4,d600053c <vi_ext_mod_exit_standby+0x50>
d6000520:	24030001 	li	v1,1
d6000524:	10e3001d 	beq	a3,v1,d600059c <vi_ext_mod_exit_standby+0xb0>
d6000528:	240e0002 	li	t6,2
d600052c:	10ee0031 	beq	a3,t6,d60005f4 <vi_ext_mod_exit_standby+0x108>
d6000530:	24190003 	li	t9,3
d6000534:	10f90044 	beq	a3,t9,d6000648 <vi_ext_mod_exit_standby+0x15c>
d6000538:	00000000 	nop
d600053c:	0d8012f1 	jal	d6004bc4 <mdelay>
d6000540:	2404000a 	li	a0,10
d6000544:	8fbf0010 	lw	ra,16(sp)
d6000548:	00001021 	move	v0,zero
d600054c:	03e00008 	jr	ra
d6000550:	27bd0018 	addiu	sp,sp,24
d6000554:	10e6001c 	beq	a3,a2,d60005c8 <vi_ext_mod_exit_standby+0xdc>
d6000558:	3c04b01c 	lui	a0,0xb01c
d600055c:	240c0002 	li	t4,2
d6000560:	10ec002d 	beq	a3,t4,d6000618 <vi_ext_mod_exit_standby+0x12c>
d6000564:	3c0db01c 	lui	t5,0xb01c
d6000568:	24060003 	li	a2,3
d600056c:	14e6ffeb 	bne	a3,a2,d600051c <vi_ext_mod_exit_standby+0x30>
d6000570:	2d0c0020 	sltiu	t4,t0,32
d6000574:	1500ffe9 	bnez	t0,d600051c <vi_ext_mod_exit_standby+0x30>
d6000578:	3c0bb002 	lui	t3,0xb002
d600057c:	35650018 	ori	a1,t3,0x18
d6000580:	8caa0000 	lw	t2,0(a1)
d6000584:	2404ff9f 	li	a0,-97
d6000588:	01444824 	and	t1,t2,a0
d600058c:	35230030 	ori	v1,t1,0x30
d6000590:	aca30000 	sw	v1,0(a1)
d6000594:	1000ffe3 	b	d6000524 <vi_ext_mod_exit_standby+0x38>
d6000598:	24030001 	li	v1,1
d600059c:	3c0db01c 	lui	t5,0xb01c
d60005a0:	35a20008 	ori	v0,t5,0x8
d60005a4:	01071804 	sllv	v1,a3,t0
d60005a8:	8c4f0000 	lw	t7,0(v0)
d60005ac:	0003c027 	nor	t8,zero,v1
d60005b0:	01f84024 	and	t0,t7,t8
d60005b4:	ac480000 	sw	t0,0(v0)
d60005b8:	0d8012f1 	jal	d6004bc4 <mdelay>
d60005bc:	2404000a 	li	a0,10
d60005c0:	1000ffe1 	b	d6000548 <vi_ext_mod_exit_standby+0x5c>
d60005c4:	8fbf0010 	lw	ra,16(sp)
d60005c8:	34850004 	ori	a1,a0,0x4
d60005cc:	8caa0000 	lw	t2,0(a1)
d60005d0:	01073004 	sllv	a2,a3,t0
d60005d4:	00065827 	nor	t3,zero,a2
d60005d8:	014b4824 	and	t1,t2,t3
d60005dc:	aca90000 	sw	t1,0(a1)
d60005e0:	8c820000 	lw	v0,0(a0)
d60005e4:	0046f825 	or	ra,v0,a2
d60005e8:	ac9f0000 	sw	ra,0(a0)
d60005ec:	1000ffcb 	b	d600051c <vi_ext_mod_exit_standby+0x30>
d60005f0:	2d0c0020 	sltiu	t4,t0,32
d60005f4:	3c07b01c 	lui	a3,0xb01c
d60005f8:	34e20014 	ori	v0,a3,0x14
d60005fc:	01031804 	sllv	v1,v1,t0
d6000600:	8c4f0000 	lw	t7,0(v0)
d6000604:	0003c027 	nor	t8,zero,v1
d6000608:	01f84024 	and	t0,t7,t8
d600060c:	ac480000 	sw	t0,0(v0)
d6000610:	1000ffe9 	b	d60005b8 <vi_ext_mod_exit_standby+0xcc>
d6000614:	00000000 	nop
d6000618:	35ae0010 	ori	t6,t5,0x10
d600061c:	8dd80000 	lw	t8,0(t6)
d6000620:	01063004 	sllv	a2,a2,t0
d6000624:	0006c827 	nor	t9,zero,a2
d6000628:	03197824 	and	t7,t8,t9
d600062c:	adcf0000 	sw	t7,0(t6)
d6000630:	35a4000c 	ori	a0,t5,0xc
d6000634:	8c820000 	lw	v0,0(a0)
d6000638:	0046f825 	or	ra,v0,a2
d600063c:	ac9f0000 	sw	ra,0(a0)
d6000640:	1000ffb6 	b	d600051c <vi_ext_mod_exit_standby+0x30>
d6000644:	2d0c0020 	sltiu	t4,t0,32
d6000648:	1500ffbc 	bnez	t0,d600053c <vi_ext_mod_exit_standby+0x50>
d600064c:	3c02b002 	lui	v0,0xb002
d6000650:	345f0018 	ori	ra,v0,0x18
d6000654:	8fe50000 	lw	a1,0(ra)
d6000658:	2403fffb 	li	v1,-5
d600065c:	00a33024 	and	a2,a1,v1
d6000660:	afe60000 	sw	a2,0(ra)
d6000664:	0d8012f1 	jal	d6004bc4 <mdelay>
d6000668:	2404000a 	li	a0,10
d600066c:	1000ffb6 	b	d6000548 <vi_ext_mod_exit_standby+0x5c>
d6000670:	8fbf0010 	lw	ra,16(sp)

d6000674 <vi_ext_mod_exit>:
d6000674:	27bdffe8 	addiu	sp,sp,-24
d6000678:	afbf0010 	sw	ra,16(sp)
d600067c:	0d8000e5 	jal	d6000394 <vi_ext_mod_enter_standby>
d6000680:	00000000 	nop
d6000684:	8fbf0010 	lw	ra,16(sp)
d6000688:	00001021 	move	v0,zero
d600068c:	03e00008 	jr	ra
d6000690:	27bd0018 	addiu	sp,sp,24

d6000694 <vi_ext_mod_set_work_mode>:
d6000694:	3c02d600 	lui	v0,0xd600
d6000698:	ac447474 	sw	a0,29812(v0)
d600069c:	03e00008 	jr	ra
d60006a0:	00001021 	move	v0,zero

d60006a4 <vi_ext_mod_wait_capture_ready>:
d60006a4:	3c05d600 	lui	a1,0xd600
d60006a8:	8ca273b4 	lw	v0,29620(a1)
d60006ac:	10400010 	beqz	v0,d60006f0 <vi_ext_mod_wait_capture_ready+0x4c>
d60006b0:	3c08d600 	lui	t0,0xd600
d60006b4:	8d0473a8 	lw	a0,29608(t0)
d60006b8:	3c06d600 	lui	a2,0xd600
d60006bc:	8cc773ac 	lw	a3,29612(a2)
d60006c0:	8c860000 	lw	a2,0(a0)
d60006c4:	00c7182b 	sltu	v1,a2,a3
d60006c8:	14600009 	bnez	v1,d60006f0 <vi_ext_mod_wait_capture_ready+0x4c>
d60006cc:	aca073b4 	sw	zero,29620(a1)
d60006d0:	3c0dd600 	lui	t5,0xd600
d60006d4:	8da973b0 	lw	t1,29616(t5)
d60006d8:	01266023 	subu	t4,t1,a2
d60006dc:	000c5880 	sll	t3,t4,0x2
d60006e0:	016c5021 	addu	t2,t3,t4
d60006e4:	00c9282b 	sltu	a1,a2,t1
d60006e8:	14a00003 	bnez	a1,d60006f8 <vi_ext_mod_wait_capture_ready+0x54>
d60006ec:	000a2040 	sll	a0,t2,0x1
d60006f0:	03e00008 	jr	ra
d60006f4:	00000000 	nop
d60006f8:	098012f1 	j	d6004bc4 <mdelay>
d60006fc:	00000000 	nop

d6000700 <vi_ext_mod_set_focus>:
d6000700:	03e00008 	jr	ra
d6000704:	00001021 	move	v0,zero

d6000708 <vi_ext_mod_set_f_rate>:
d6000708:	03e00008 	jr	ra
d600070c:	00001021 	move	v0,zero

d6000710 <vi_ext_mod_get_res_bitmap>:
d6000710:	3c08d600 	lui	t0,0xd600
d6000714:	25057448 	addiu	a1,t0,29768
d6000718:	8ca6002c 	lw	a2,44(a1)
d600071c:	24070001 	li	a3,1
d6000720:	00c71004 	sllv	v0,a3,a2
d6000724:	2cc30007 	sltiu	v1,a2,7
d6000728:	10600003 	beqz	v1,d6000738 <vi_ext_mod_get_res_bitmap+0x28>
d600072c:	3042005f 	andi	v0,v0,0x5f
d6000730:	54400011 	bnezl	v0,d6000778 <vi_ext_mod_get_res_bitmap+0x68>
d6000734:	8ca80018 	lw	t0,24(a1)
d6000738:	00004021 	move	t0,zero
d600073c:	00004821 	move	t1,zero
d6000740:	240a0001 	li	t2,1
d6000744:	508a0004 	beql	a0,t2,d6000758 <vi_ext_mod_get_res_bitmap+0x48>
d6000748:	8cab0024 	lw	t3,36(a1)
d600074c:	01001021 	move	v0,t0
d6000750:	03e00008 	jr	ra
d6000754:	01201821 	move	v1,t1
d6000758:	8cac0020 	lw	t4,32(a1)
d600075c:	012b2025 	or	a0,t1,t3
d6000760:	010c2825 	or	a1,t0,t4
d6000764:	00a04021 	move	t0,a1
d6000768:	00804821 	move	t1,a0
d600076c:	01001021 	move	v0,t0
d6000770:	03e00008 	jr	ra
d6000774:	01201821 	move	v1,t1
d6000778:	1000fff1 	b	d6000740 <vi_ext_mod_get_res_bitmap+0x30>
d600077c:	8ca9001c 	lw	t1,28(a1)

d6000780 <_vi_ext_mod_set_reg>:
d6000780:	27bdffd8 	addiu	sp,sp,-40
d6000784:	afb3001c 	sw	s3,28(sp)
d6000788:	afb20018 	sw	s2,24(sp)
d600078c:	00a09821 	move	s3,a1
d6000790:	00809021 	move	s2,a0
d6000794:	24050064 	li	a1,100
d6000798:	00002021 	move	a0,zero
d600079c:	afb10014 	sw	s1,20(sp)
d60007a0:	afbf0020 	sw	ra,32(sp)
d60007a4:	afb00010 	sw	s0,16(sp)
d60007a8:	0d8006c6 	jal	d6001b18 <i2c_init>
d60007ac:	00008821 	move	s1,zero
d60007b0:	14400034 	bnez	v0,d6000884 <_vi_ext_mod_set_reg+0x104>
d60007b4:	00000000 	nop
d60007b8:	0d8005c3 	jal	d600170c <i2c_start>
d60007bc:	24040060 	li	a0,96
d60007c0:	0440001c 	bltz	v0,d6000834 <_vi_ext_mod_set_reg+0xb4>
d60007c4:	00408021 	move	s0,v0
d60007c8:	001160c0 	sll	t4,s1,0x3
d60007cc:	01925806 	srlv	t3,s2,t4
d60007d0:	0d80061f 	jal	d600187c <i2c_write_byte>
d60007d4:	316400ff 	andi	a0,t3,0xff
d60007d8:	00408021 	move	s0,v0
d60007dc:	0440001f 	bltz	v0,d600085c <_vi_ext_mod_set_reg+0xdc>
d60007e0:	2631ffff 	addiu	s1,s1,-1
d60007e4:	0621fff9 	bgez	s1,d60007cc <_vi_ext_mod_set_reg+0x4c>
d60007e8:	001160c0 	sll	t4,s1,0x3
d60007ec:	0d80061f 	jal	d600187c <i2c_write_byte>
d60007f0:	326400ff 	andi	a0,s3,0xff
d60007f4:	04400027 	bltz	v0,d6000894 <_vi_ext_mod_set_reg+0x114>
d60007f8:	00408021 	move	s0,v0
d60007fc:	0d8005eb 	jal	d60017ac <i2c_stop>
d6000800:	00000000 	nop
d6000804:	0d8012f4 	jal	d6004bd0 <udelay>
d6000808:	24040001 	li	a0,1
d600080c:	0d800733 	jal	d6001ccc <i2c_exit>
d6000810:	00000000 	nop
d6000814:	02001021 	move	v0,s0
d6000818:	8fbf0020 	lw	ra,32(sp)
d600081c:	8fb3001c 	lw	s3,28(sp)
d6000820:	8fb20018 	lw	s2,24(sp)
d6000824:	8fb10014 	lw	s1,20(sp)
d6000828:	8fb00010 	lw	s0,16(sp)
d600082c:	03e00008 	jr	ra
d6000830:	27bd0028 	addiu	sp,sp,40
d6000834:	3c04d600 	lui	a0,0xd600
d6000838:	3c05d600 	lui	a1,0xd600
d600083c:	3c07d600 	lui	a3,0xd600
d6000840:	248453c0 	addiu	a0,a0,21440
d6000844:	24a553e8 	addiu	a1,a1,21480
d6000848:	24e74c90 	addiu	a3,a3,19600
d600084c:	0d8012ee 	jal	d6004bb8 <printf>
d6000850:	24060573 	li	a2,1395
d6000854:	1000ffe9 	b	d60007fc <_vi_ext_mod_set_reg+0x7c>
d6000858:	00000000 	nop
d600085c:	3c06d600 	lui	a2,0xd600
d6000860:	3c03d600 	lui	v1,0xd600
d6000864:	3c02d600 	lui	v0,0xd600
d6000868:	24c45420 	addiu	a0,a2,21536
d600086c:	246553e8 	addiu	a1,v1,21480
d6000870:	24474c90 	addiu	a3,v0,19600
d6000874:	0d8012ee 	jal	d6004bb8 <printf>
d6000878:	2406057c 	li	a2,1404
d600087c:	1000ffdf 	b	d60007fc <_vi_ext_mod_set_reg+0x7c>
d6000880:	00000000 	nop
d6000884:	0d800733 	jal	d6001ccc <i2c_exit>
d6000888:	00000000 	nop
d600088c:	1000ffe2 	b	d6000818 <_vi_ext_mod_set_reg+0x98>
d6000890:	2402ffff 	li	v0,-1
d6000894:	3c0ad600 	lui	t2,0xd600
d6000898:	3c09d600 	lui	t1,0xd600
d600089c:	3c08d600 	lui	t0,0xd600
d60008a0:	25445420 	addiu	a0,t2,21536
d60008a4:	252553e8 	addiu	a1,t1,21480
d60008a8:	25074c90 	addiu	a3,t0,19600
d60008ac:	0d8012ee 	jal	d6004bb8 <printf>
d60008b0:	24060586 	li	a2,1414
d60008b4:	1000ffd1 	b	d60007fc <_vi_ext_mod_set_reg+0x7c>
d60008b8:	00000000 	nop

d60008bc <vi_ext_mod_set_pix_fmt>:
d60008bc:	27bdffe8 	addiu	sp,sp,-24
d60008c0:	24020008 	li	v0,8
d60008c4:	afb00010 	sw	s0,16(sp)
d60008c8:	afbf0014 	sw	ra,20(sp)
d60008cc:	10820026 	beq	a0,v0,d6000968 <vi_ext_mod_set_pix_fmt+0xac>
d60008d0:	00808021 	move	s0,a0
d60008d4:	2c830009 	sltiu	v1,a0,9
d60008d8:	14600011 	bnez	v1,d6000920 <vi_ext_mod_set_pix_fmt+0x64>
d60008dc:	24020002 	li	v0,2
d60008e0:	24020040 	li	v0,64
d60008e4:	12020011 	beq	s0,v0,d600092c <vi_ext_mod_set_pix_fmt+0x70>
d60008e8:	24040003 	li	a0,3
d60008ec:	3c04d600 	lui	a0,0xd600
d60008f0:	3c05d600 	lui	a1,0xd600
d60008f4:	3c07d600 	lui	a3,0xd600
d60008f8:	24845448 	addiu	a0,a0,21576
d60008fc:	24a553e8 	addiu	a1,a1,21480
d6000900:	24e74ca4 	addiu	a3,a3,19620
d6000904:	0d8012ee 	jal	d6004bb8 <printf>
d6000908:	240604d6 	li	a2,1238
d600090c:	8fbf0014 	lw	ra,20(sp)
d6000910:	8fb00010 	lw	s0,16(sp)
d6000914:	2402ffff 	li	v0,-1
d6000918:	03e00008 	jr	ra
d600091c:	27bd0018 	addiu	sp,sp,24
d6000920:	5602fff3 	bnel	s0,v0,d60008f0 <vi_ext_mod_set_pix_fmt+0x34>
d6000924:	3c04d600 	lui	a0,0xd600
d6000928:	24040003 	li	a0,3
d600092c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000930:	24050010 	li	a1,16
d6000934:	24040010 	li	a0,16
d6000938:	24050001 	li	a1,1
d600093c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000940:	00000000 	nop
d6000944:	0d8012f1 	jal	d6004bc4 <mdelay>
d6000948:	2404012c 	li	a0,300
d600094c:	3c06d600 	lui	a2,0xd600
d6000950:	acd07488 	sw	s0,29832(a2)
d6000954:	8fbf0014 	lw	ra,20(sp)
d6000958:	8fb00010 	lw	s0,16(sp)
d600095c:	00001021 	move	v0,zero
d6000960:	03e00008 	jr	ra
d6000964:	27bd0018 	addiu	sp,sp,24
d6000968:	24040003 	li	a0,3
d600096c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000970:	24050010 	li	a1,16
d6000974:	24040010 	li	a0,16
d6000978:	1000fff0 	b	d600093c <vi_ext_mod_set_pix_fmt+0x80>
d600097c:	24050003 	li	a1,3

d6000980 <vi_ext_mod_set_special_mode>:
d6000980:	27bdffe8 	addiu	sp,sp,-24
d6000984:	24020001 	li	v0,1
d6000988:	afb00010 	sw	s0,16(sp)
d600098c:	afbf0014 	sw	ra,20(sp)
d6000990:	1082005c 	beq	a0,v0,d6000b04 <vi_ext_mod_set_special_mode+0x184>
d6000994:	00808021 	move	s0,a0
d6000998:	1080002c 	beqz	a0,d6000a4c <vi_ext_mod_set_special_mode+0xcc>
d600099c:	24030002 	li	v1,2
d60009a0:	50830061 	beql	a0,v1,d6000b28 <vi_ext_mod_set_special_mode+0x1a8>
d60009a4:	24040003 	li	a0,3
d60009a8:	24050003 	li	a1,3
d60009ac:	14850049 	bne	a0,a1,d6000ad4 <vi_ext_mod_set_special_mode+0x154>
d60009b0:	3c06d600 	lui	a2,0xd600
d60009b4:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d60009b8:	24050010 	li	a1,16
d60009bc:	24040011 	li	a0,17
d60009c0:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d60009c4:	24050003 	li	a1,3
d60009c8:	24040012 	li	a0,18
d60009cc:	24050028 	li	a1,40
d60009d0:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d60009d4:	00000000 	nop
d60009d8:	24040013 	li	a0,19
d60009dc:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d60009e0:	00002821 	move	a1,zero
d60009e4:	24040044 	li	a0,68
d60009e8:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d60009ec:	24050080 	li	a1,128
d60009f0:	24040045 	li	a0,69
d60009f4:	24050080 	li	a1,128
d60009f8:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d60009fc:	00000000 	nop
d6000a00:	24040047 	li	a0,71
d6000a04:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000a08:	2405007f 	li	a1,127
d6000a0c:	24040003 	li	a0,3
d6000a10:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000a14:	24050013 	li	a1,19
d6000a18:	24040020 	li	a0,32
d6000a1c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000a20:	24050007 	li	a1,7
d6000a24:	24040021 	li	a0,33
d6000a28:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000a2c:	24050003 	li	a1,3
d6000a30:	3c08d600 	lui	t0,0xd600
d6000a34:	ad1074a0 	sw	s0,29856(t0)
d6000a38:	00001021 	move	v0,zero
d6000a3c:	8fbf0014 	lw	ra,20(sp)
d6000a40:	8fb00010 	lw	s0,16(sp)
d6000a44:	03e00008 	jr	ra
d6000a48:	27bd0018 	addiu	sp,sp,24
d6000a4c:	24040003 	li	a0,3
d6000a50:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000a54:	24050010 	li	a1,16
d6000a58:	24040011 	li	a0,17
d6000a5c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000a60:	24050003 	li	a1,3
d6000a64:	24040012 	li	a0,18
d6000a68:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000a6c:	24050030 	li	a1,48
d6000a70:	24040013 	li	a0,19
d6000a74:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000a78:	00002821 	move	a1,zero
d6000a7c:	24040044 	li	a0,68
d6000a80:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000a84:	24050080 	li	a1,128
d6000a88:	24040045 	li	a0,69
d6000a8c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000a90:	24050080 	li	a1,128
d6000a94:	24040047 	li	a0,71
d6000a98:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000a9c:	2405007f 	li	a1,127
d6000aa0:	24040003 	li	a0,3
d6000aa4:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000aa8:	24050013 	li	a1,19
d6000aac:	24040020 	li	a0,32
d6000ab0:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000ab4:	24050006 	li	a1,6
d6000ab8:	24040021 	li	a0,33
d6000abc:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000ac0:	24050004 	li	a1,4
d6000ac4:	3c08d600 	lui	t0,0xd600
d6000ac8:	00001021 	move	v0,zero
d6000acc:	1000ffdb 	b	d6000a3c <vi_ext_mod_set_special_mode+0xbc>
d6000ad0:	ad1074a0 	sw	s0,29856(t0)
d6000ad4:	3c04d600 	lui	a0,0xd600
d6000ad8:	3c07d600 	lui	a3,0xd600
d6000adc:	24c553e8 	addiu	a1,a2,21480
d6000ae0:	2484548c 	addiu	a0,a0,21644
d6000ae4:	24e74cbc 	addiu	a3,a3,19644
d6000ae8:	0d8012ee 	jal	d6004bb8 <printf>
d6000aec:	240604ac 	li	a2,1196
d6000af0:	8fbf0014 	lw	ra,20(sp)
d6000af4:	8fb00010 	lw	s0,16(sp)
d6000af8:	2402ffff 	li	v0,-1
d6000afc:	03e00008 	jr	ra
d6000b00:	27bd0018 	addiu	sp,sp,24
d6000b04:	24040003 	li	a0,3
d6000b08:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000b0c:	24050010 	li	a1,16
d6000b10:	24040011 	li	a0,17
d6000b14:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000b18:	24050003 	li	a1,3
d6000b1c:	24040012 	li	a0,18
d6000b20:	1000ffab 	b	d60009d0 <vi_ext_mod_set_special_mode+0x50>
d6000b24:	2405002b 	li	a1,43
d6000b28:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000b2c:	24050010 	li	a1,16
d6000b30:	24040011 	li	a0,17
d6000b34:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000b38:	24050003 	li	a1,3
d6000b3c:	24040012 	li	a0,18
d6000b40:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000b44:	24050023 	li	a1,35
d6000b48:	24040013 	li	a0,19
d6000b4c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000b50:	00002821 	move	a1,zero
d6000b54:	24040044 	li	a0,68
d6000b58:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000b5c:	24050070 	li	a1,112
d6000b60:	24040045 	li	a0,69
d6000b64:	1000ffa4 	b	d60009f8 <vi_ext_mod_set_special_mode+0x78>
d6000b68:	24050098 	li	a1,152

d6000b6c <vi_ext_mod_set_expose_mode>:
d6000b6c:	27bdffe8 	addiu	sp,sp,-24
d6000b70:	afb00010 	sw	s0,16(sp)
d6000b74:	24020001 	li	v0,1
d6000b78:	00808021 	move	s0,a0
d6000b7c:	afbf0014 	sw	ra,20(sp)
d6000b80:	2405000a 	li	a1,10
d6000b84:	1202001d 	beq	s0,v0,d6000bfc <vi_ext_mod_set_expose_mode+0x90>
d6000b88:	24040003 	li	a0,3
d6000b8c:	12000011 	beqz	s0,d6000bd4 <vi_ext_mod_set_expose_mode+0x68>
d6000b90:	24030002 	li	v1,2
d6000b94:	16030014 	bne	s0,v1,d6000be8 <vi_ext_mod_set_expose_mode+0x7c>
d6000b98:	2403ffff 	li	v1,-1
d6000b9c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000ba0:	00000000 	nop
d6000ba4:	24040070 	li	a0,112
d6000ba8:	24050032 	li	a1,50
d6000bac:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000bb0:	00000000 	nop
d6000bb4:	3c04d600 	lui	a0,0xd600
d6000bb8:	00001821 	move	v1,zero
d6000bbc:	ac90749c 	sw	s0,29852(a0)
d6000bc0:	8fbf0014 	lw	ra,20(sp)
d6000bc4:	8fb00010 	lw	s0,16(sp)
d6000bc8:	00601021 	move	v0,v1
d6000bcc:	03e00008 	jr	ra
d6000bd0:	27bd0018 	addiu	sp,sp,24
d6000bd4:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000bd8:	00000000 	nop
d6000bdc:	24040070 	li	a0,112
d6000be0:	1000fff2 	b	d6000bac <vi_ext_mod_set_expose_mode+0x40>
d6000be4:	24050042 	li	a1,66
d6000be8:	8fbf0014 	lw	ra,20(sp)
d6000bec:	8fb00010 	lw	s0,16(sp)
d6000bf0:	00601021 	move	v0,v1
d6000bf4:	03e00008 	jr	ra
d6000bf8:	27bd0018 	addiu	sp,sp,24
d6000bfc:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000c00:	00000000 	nop
d6000c04:	24040070 	li	a0,112
d6000c08:	1000ffe8 	b	d6000bac <vi_ext_mod_set_expose_mode+0x40>
d6000c0c:	24050052 	li	a1,82

d6000c10 <vi_ext_mod_set_brightness>:
d6000c10:	27bdffe8 	addiu	sp,sp,-24
d6000c14:	2c820007 	sltiu	v0,a0,7
d6000c18:	afb00010 	sw	s0,16(sp)
d6000c1c:	afbf0014 	sw	ra,20(sp)
d6000c20:	10400051 	beqz	v0,d6000d68 <vi_ext_mod_set_brightness+0x158>
d6000c24:	00808021 	move	s0,a0
d6000c28:	3c07d600 	lui	a3,0xd600
d6000c2c:	00043080 	sll	a2,a0,0x2
d6000c30:	24e34cf4 	addiu	v1,a3,19700
d6000c34:	00c32821 	addu	a1,a2,v1
d6000c38:	8ca40000 	lw	a0,0(a1)
d6000c3c:	00800008 	jr	a0
d6000c40:	00000000 	nop
d6000c44:	24040003 	li	a0,3
d6000c48:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000c4c:	24050010 	li	a1,16
d6000c50:	24040040 	li	a0,64
d6000c54:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000c58:	24050030 	li	a1,48
d6000c5c:	3c0bd600 	lui	t3,0xd600
d6000c60:	ad707498 	sw	s0,29848(t3)
d6000c64:	00001021 	move	v0,zero
d6000c68:	8fbf0014 	lw	ra,20(sp)
d6000c6c:	8fb00010 	lw	s0,16(sp)
d6000c70:	03e00008 	jr	ra
d6000c74:	27bd0018 	addiu	sp,sp,24
d6000c78:	24040003 	li	a0,3
d6000c7c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000c80:	24050010 	li	a1,16
d6000c84:	24040040 	li	a0,64
d6000c88:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000c8c:	240500c0 	li	a1,192
d6000c90:	3c0bd600 	lui	t3,0xd600
d6000c94:	00001021 	move	v0,zero
d6000c98:	1000fff3 	b	d6000c68 <vi_ext_mod_set_brightness+0x58>
d6000c9c:	ad707498 	sw	s0,29848(t3)
d6000ca0:	24040003 	li	a0,3
d6000ca4:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000ca8:	24050010 	li	a1,16
d6000cac:	24040040 	li	a0,64
d6000cb0:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000cb4:	240500a0 	li	a1,160
d6000cb8:	3c0bd600 	lui	t3,0xd600
d6000cbc:	00001021 	move	v0,zero
d6000cc0:	1000ffe9 	b	d6000c68 <vi_ext_mod_set_brightness+0x58>
d6000cc4:	ad707498 	sw	s0,29848(t3)
d6000cc8:	24040003 	li	a0,3
d6000ccc:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000cd0:	24050010 	li	a1,16
d6000cd4:	24040040 	li	a0,64
d6000cd8:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000cdc:	24050090 	li	a1,144
d6000ce0:	3c0bd600 	lui	t3,0xd600
d6000ce4:	00001021 	move	v0,zero
d6000ce8:	1000ffdf 	b	d6000c68 <vi_ext_mod_set_brightness+0x58>
d6000cec:	ad707498 	sw	s0,29848(t3)
d6000cf0:	24040003 	li	a0,3
d6000cf4:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000cf8:	24050010 	li	a1,16
d6000cfc:	24040040 	li	a0,64
d6000d00:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000d04:	00002821 	move	a1,zero
d6000d08:	3c0bd600 	lui	t3,0xd600
d6000d0c:	00001021 	move	v0,zero
d6000d10:	1000ffd5 	b	d6000c68 <vi_ext_mod_set_brightness+0x58>
d6000d14:	ad707498 	sw	s0,29848(t3)
d6000d18:	24040003 	li	a0,3
d6000d1c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000d20:	24050010 	li	a1,16
d6000d24:	24040040 	li	a0,64
d6000d28:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000d2c:	24050010 	li	a1,16
d6000d30:	3c0bd600 	lui	t3,0xd600
d6000d34:	00001021 	move	v0,zero
d6000d38:	1000ffcb 	b	d6000c68 <vi_ext_mod_set_brightness+0x58>
d6000d3c:	ad707498 	sw	s0,29848(t3)
d6000d40:	24040003 	li	a0,3
d6000d44:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000d48:	24050010 	li	a1,16
d6000d4c:	24040040 	li	a0,64
d6000d50:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000d54:	24050020 	li	a1,32
d6000d58:	3c0bd600 	lui	t3,0xd600
d6000d5c:	00001021 	move	v0,zero
d6000d60:	1000ffc1 	b	d6000c68 <vi_ext_mod_set_brightness+0x58>
d6000d64:	ad707498 	sw	s0,29848(t3)
d6000d68:	3c0ad600 	lui	t2,0xd600
d6000d6c:	3c09d600 	lui	t1,0xd600
d6000d70:	3c08d600 	lui	t0,0xd600
d6000d74:	254454c8 	addiu	a0,t2,21704
d6000d78:	252553e8 	addiu	a1,t1,21480
d6000d7c:	25074cd8 	addiu	a3,t0,19672
d6000d80:	0d8012ee 	jal	d6004bb8 <printf>
d6000d84:	2406042b 	li	a2,1067
d6000d88:	8fbf0014 	lw	ra,20(sp)
d6000d8c:	8fb00010 	lw	s0,16(sp)
d6000d90:	2402ffff 	li	v0,-1
d6000d94:	03e00008 	jr	ra
d6000d98:	27bd0018 	addiu	sp,sp,24

d6000d9c <vi_ext_mod_set_white_balance>:
d6000d9c:	27bdffe8 	addiu	sp,sp,-24
d6000da0:	2c820005 	sltiu	v0,a0,5
d6000da4:	afb00010 	sw	s0,16(sp)
d6000da8:	afbf0014 	sw	ra,20(sp)
d6000dac:	1040008a 	beqz	v0,d6000fd8 <vi_ext_mod_set_white_balance+0x23c>
d6000db0:	00808021 	move	s0,a0
d6000db4:	3c07d600 	lui	a3,0xd600
d6000db8:	00043080 	sll	a2,a0,0x2
d6000dbc:	24e34d30 	addiu	v1,a3,19760
d6000dc0:	00c32821 	addu	a1,a2,v1
d6000dc4:	8ca40000 	lw	a0,0(a1)
d6000dc8:	00800008 	jr	a0
d6000dcc:	00000000 	nop
d6000dd0:	24040003 	li	a0,3
d6000dd4:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000dd8:	24050022 	li	a1,34
d6000ddc:	24040010 	li	a0,16
d6000de0:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000de4:	2405006a 	li	a1,106
d6000de8:	24040080 	li	a0,128
d6000dec:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000df0:	24050034 	li	a1,52
d6000df4:	24040081 	li	a0,129
d6000df8:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000dfc:	24050020 	li	a1,32
d6000e00:	24040082 	li	a0,130
d6000e04:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000e08:	24050040 	li	a1,64
d6000e0c:	24040083 	li	a0,131
d6000e10:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000e14:	24050036 	li	a1,54
d6000e18:	24040084 	li	a0,132
d6000e1c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000e20:	24050030 	li	a1,48
d6000e24:	24040085 	li	a0,133
d6000e28:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000e2c:	24050050 	li	a1,80
d6000e30:	24040086 	li	a0,134
d6000e34:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000e38:	24050044 	li	a1,68
d6000e3c:	3c0bd600 	lui	t3,0xd600
d6000e40:	ad707490 	sw	s0,29840(t3)
d6000e44:	00001021 	move	v0,zero
d6000e48:	8fbf0014 	lw	ra,20(sp)
d6000e4c:	8fb00010 	lw	s0,16(sp)
d6000e50:	03e00008 	jr	ra
d6000e54:	27bd0018 	addiu	sp,sp,24
d6000e58:	24040003 	li	a0,3
d6000e5c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000e60:	24050022 	li	a1,34
d6000e64:	24040010 	li	a0,16
d6000e68:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000e6c:	2405006a 	li	a1,106
d6000e70:	24040080 	li	a0,128
d6000e74:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000e78:	24050062 	li	a1,98
d6000e7c:	24040081 	li	a0,129
d6000e80:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000e84:	24050020 	li	a1,32
d6000e88:	24040082 	li	a0,130
d6000e8c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000e90:	2405002e 	li	a1,46
d6000e94:	24040083 	li	a0,131
d6000e98:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000e9c:	2405006d 	li	a1,109
d6000ea0:	24040084 	li	a0,132
d6000ea4:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000ea8:	24050065 	li	a1,101
d6000eac:	24040085 	li	a0,133
d6000eb0:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000eb4:	24050030 	li	a1,48
d6000eb8:	24040086 	li	a0,134
d6000ebc:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000ec0:	24050025 	li	a1,37
d6000ec4:	3c0bd600 	lui	t3,0xd600
d6000ec8:	00001021 	move	v0,zero
d6000ecc:	1000ffde 	b	d6000e48 <vi_ext_mod_set_white_balance+0xac>
d6000ed0:	ad707490 	sw	s0,29840(t3)
d6000ed4:	24040003 	li	a0,3
d6000ed8:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000edc:	24050022 	li	a1,34
d6000ee0:	24040010 	li	a0,16
d6000ee4:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000ee8:	2405006a 	li	a1,106
d6000eec:	24040080 	li	a0,128
d6000ef0:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000ef4:	24050050 	li	a1,80
d6000ef8:	24040081 	li	a0,129
d6000efc:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000f00:	24050020 	li	a1,32
d6000f04:	24040082 	li	a0,130
d6000f08:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000f0c:	2405002d 	li	a1,45
d6000f10:	24040083 	li	a0,131
d6000f14:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000f18:	24050052 	li	a1,82
d6000f1c:	24040084 	li	a0,132
d6000f20:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000f24:	24050040 	li	a1,64
d6000f28:	24040085 	li	a0,133
d6000f2c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000f30:	24050030 	li	a1,48
d6000f34:	24040086 	li	a0,134
d6000f38:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000f3c:	2405001c 	li	a1,28
d6000f40:	3c0bd600 	lui	t3,0xd600
d6000f44:	00001021 	move	v0,zero
d6000f48:	1000ffbf 	b	d6000e48 <vi_ext_mod_set_white_balance+0xac>
d6000f4c:	ad707490 	sw	s0,29840(t3)
d6000f50:	24040003 	li	a0,3
d6000f54:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000f58:	240500e7 	li	a1,231
d6000f5c:	24040010 	li	a0,16
d6000f60:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000f64:	2405006a 	li	a1,106
d6000f68:	24040080 	li	a0,128
d6000f6c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000f70:	24050048 	li	a1,72
d6000f74:	24040081 	li	a0,129
d6000f78:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000f7c:	24050020 	li	a1,32
d6000f80:	24040082 	li	a0,130
d6000f84:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000f88:	24050040 	li	a1,64
d6000f8c:	24040083 	li	a0,131
d6000f90:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000f94:	24050058 	li	a1,88
d6000f98:	24040084 	li	a0,132
d6000f9c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000fa0:	24050010 	li	a1,16
d6000fa4:	24040085 	li	a0,133
d6000fa8:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000fac:	24050007 	li	a1,7
d6000fb0:	24040086 	li	a0,134
d6000fb4:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000fb8:	24050010 	li	a1,16
d6000fbc:	24040010 	li	a0,16
d6000fc0:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6000fc4:	240500ca 	li	a1,202
d6000fc8:	3c0bd600 	lui	t3,0xd600
d6000fcc:	00001021 	move	v0,zero
d6000fd0:	1000ff9d 	b	d6000e48 <vi_ext_mod_set_white_balance+0xac>
d6000fd4:	ad707490 	sw	s0,29840(t3)
d6000fd8:	3c0ad600 	lui	t2,0xd600
d6000fdc:	3c09d600 	lui	t1,0xd600
d6000fe0:	3c08d600 	lui	t0,0xd600
d6000fe4:	25445500 	addiu	a0,t2,21760
d6000fe8:	252553e8 	addiu	a1,t1,21480
d6000fec:	25074d10 	addiu	a3,t0,19728
d6000ff0:	0d8012ee 	jal	d6004bb8 <printf>
d6000ff4:	240603d0 	li	a2,976
d6000ff8:	8fbf0014 	lw	ra,20(sp)
d6000ffc:	8fb00010 	lw	s0,16(sp)
d6001000:	2402ffff 	li	v0,-1
d6001004:	03e00008 	jr	ra
d6001008:	27bd0018 	addiu	sp,sp,24

d600100c <vi_ext_mod_set_contrast>:
d600100c:	27bdffe8 	addiu	sp,sp,-24
d6001010:	2c820007 	sltiu	v0,a0,7
d6001014:	afb00010 	sw	s0,16(sp)
d6001018:	afbf0014 	sw	ra,20(sp)
d600101c:	10400051 	beqz	v0,d6001164 <vi_ext_mod_set_contrast+0x158>
d6001020:	00808021 	move	s0,a0
d6001024:	3c07d600 	lui	a3,0xd600
d6001028:	00043080 	sll	a2,a0,0x2
d600102c:	24e34d5c 	addiu	v1,a3,19804
d6001030:	00c32821 	addu	a1,a2,v1
d6001034:	8ca40000 	lw	a0,0(a1)
d6001038:	00800008 	jr	a0
d600103c:	00000000 	nop
d6001040:	24040003 	li	a0,3
d6001044:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6001048:	24050010 	li	a1,16
d600104c:	24040048 	li	a0,72
d6001050:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6001054:	240500b4 	li	a1,180
d6001058:	3c0bd600 	lui	t3,0xd600
d600105c:	ad70748c 	sw	s0,29836(t3)
d6001060:	00001021 	move	v0,zero
d6001064:	8fbf0014 	lw	ra,20(sp)
d6001068:	8fb00010 	lw	s0,16(sp)
d600106c:	03e00008 	jr	ra
d6001070:	27bd0018 	addiu	sp,sp,24
d6001074:	24040003 	li	a0,3
d6001078:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d600107c:	24050010 	li	a1,16
d6001080:	24040048 	li	a0,72
d6001084:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6001088:	24050054 	li	a1,84
d600108c:	3c0bd600 	lui	t3,0xd600
d6001090:	00001021 	move	v0,zero
d6001094:	1000fff3 	b	d6001064 <vi_ext_mod_set_contrast+0x58>
d6001098:	ad70748c 	sw	s0,29836(t3)
d600109c:	24040003 	li	a0,3
d60010a0:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d60010a4:	24050010 	li	a1,16
d60010a8:	24040048 	li	a0,72
d60010ac:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d60010b0:	24050064 	li	a1,100
d60010b4:	3c0bd600 	lui	t3,0xd600
d60010b8:	00001021 	move	v0,zero
d60010bc:	1000ffe9 	b	d6001064 <vi_ext_mod_set_contrast+0x58>
d60010c0:	ad70748c 	sw	s0,29836(t3)
d60010c4:	24040003 	li	a0,3
d60010c8:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d60010cc:	24050010 	li	a1,16
d60010d0:	24040048 	li	a0,72
d60010d4:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d60010d8:	24050074 	li	a1,116
d60010dc:	3c0bd600 	lui	t3,0xd600
d60010e0:	00001021 	move	v0,zero
d60010e4:	1000ffdf 	b	d6001064 <vi_ext_mod_set_contrast+0x58>
d60010e8:	ad70748c 	sw	s0,29836(t3)
d60010ec:	24040003 	li	a0,3
d60010f0:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d60010f4:	24050010 	li	a1,16
d60010f8:	24040048 	li	a0,72
d60010fc:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6001100:	24050084 	li	a1,132
d6001104:	3c0bd600 	lui	t3,0xd600
d6001108:	00001021 	move	v0,zero
d600110c:	1000ffd5 	b	d6001064 <vi_ext_mod_set_contrast+0x58>
d6001110:	ad70748c 	sw	s0,29836(t3)
d6001114:	24040003 	li	a0,3
d6001118:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d600111c:	24050010 	li	a1,16
d6001120:	24040048 	li	a0,72
d6001124:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6001128:	24050094 	li	a1,148
d600112c:	3c0bd600 	lui	t3,0xd600
d6001130:	00001021 	move	v0,zero
d6001134:	1000ffcb 	b	d6001064 <vi_ext_mod_set_contrast+0x58>
d6001138:	ad70748c 	sw	s0,29836(t3)
d600113c:	24040003 	li	a0,3
d6001140:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6001144:	24050010 	li	a1,16
d6001148:	24040048 	li	a0,72
d600114c:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6001150:	240500a4 	li	a1,164
d6001154:	3c0bd600 	lui	t3,0xd600
d6001158:	00001021 	move	v0,zero
d600115c:	1000ffc1 	b	d6001064 <vi_ext_mod_set_contrast+0x58>
d6001160:	ad70748c 	sw	s0,29836(t3)
d6001164:	3c0ad600 	lui	t2,0xd600
d6001168:	3c09d600 	lui	t1,0xd600
d600116c:	3c08d600 	lui	t0,0xd600
d6001170:	2544553c 	addiu	a0,t2,21820
d6001174:	252553e8 	addiu	a1,t1,21480
d6001178:	25074d44 	addiu	a3,t0,19780
d600117c:	0d8012ee 	jal	d6004bb8 <printf>
d6001180:	2406037e 	li	a2,894
d6001184:	8fbf0014 	lw	ra,20(sp)
d6001188:	8fb00010 	lw	s0,16(sp)
d600118c:	2402ffff 	li	v0,-1
d6001190:	03e00008 	jr	ra
d6001194:	27bd0018 	addiu	sp,sp,24

d6001198 <vi_ext_mod_set_res>:
d6001198:	27bdffc8 	addiu	sp,sp,-56
d600119c:	24020005 	li	v0,5
d60011a0:	afb3001c 	sw	s3,28(sp)
d60011a4:	afbf0030 	sw	ra,48(sp)
d60011a8:	afb7002c 	sw	s7,44(sp)
d60011ac:	afb60028 	sw	s6,40(sp)
d60011b0:	afb50024 	sw	s5,36(sp)
d60011b4:	afb40020 	sw	s4,32(sp)
d60011b8:	afb20018 	sw	s2,24(sp)
d60011bc:	afb10014 	sw	s1,20(sp)
d60011c0:	afb00010 	sw	s0,16(sp)
d60011c4:	10820044 	beq	a0,v0,d60012d8 <vi_ext_mod_set_res+0x140>
d60011c8:	00809821 	move	s3,a0
d60011cc:	2c830006 	sltiu	v1,a0,6
d60011d0:	10600011 	beqz	v1,d6001218 <vi_ext_mod_set_res+0x80>
d60011d4:	2405000b 	li	a1,11
d60011d8:	24040004 	li	a0,4
d60011dc:	12640045 	beq	s3,a0,d60012f4 <vi_ext_mod_set_res+0x15c>
d60011e0:	3c06d600 	lui	a2,0xd600
d60011e4:	2411ffff 	li	s1,-1
d60011e8:	02201021 	move	v0,s1
d60011ec:	8fbf0030 	lw	ra,48(sp)
d60011f0:	8fb7002c 	lw	s7,44(sp)
d60011f4:	8fb60028 	lw	s6,40(sp)
d60011f8:	8fb50024 	lw	s5,36(sp)
d60011fc:	8fb40020 	lw	s4,32(sp)
d6001200:	8fb3001c 	lw	s3,28(sp)
d6001204:	8fb20018 	lw	s2,24(sp)
d6001208:	8fb10014 	lw	s1,20(sp)
d600120c:	8fb00010 	lw	s0,16(sp)
d6001210:	03e00008 	jr	ra
d6001214:	27bd0038 	addiu	sp,sp,56
d6001218:	1485fff3 	bne	a0,a1,d60011e8 <vi_ext_mod_set_res+0x50>
d600121c:	2411ffff 	li	s1,-1
d6001220:	3c08d600 	lui	t0,0xd600
d6001224:	25127000 	addiu	s2,t0,28672
d6001228:	24160280 	li	s6,640
d600122c:	241701e0 	li	s7,480
d6001230:	2414027f 	li	s4,639
d6001234:	241501df 	li	s5,479
d6001238:	00008021 	move	s0,zero
d600123c:	02506021 	addu	t4,s2,s0
d6001240:	91850001 	lbu	a1,1(t4)
d6001244:	91840000 	lbu	a0,0(t4)
d6001248:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d600124c:	26100002 	addiu	s0,s0,2
d6001250:	00408821 	move	s1,v0
d6001254:	0620002d 	bltz	s1,d600130c <vi_ext_mod_set_res+0x174>
d6001258:	2a020014 	slti	v0,s0,20
d600125c:	1440fff8 	bnez	v0,d6001240 <vi_ext_mod_set_res+0xa8>
d6001260:	02506021 	addu	t4,s2,s0
d6001264:	02803021 	move	a2,s4
d6001268:	02c02021 	move	a0,s6
d600126c:	0d80078a 	jal	d6001e28 <vi_bt_con_set_hsync>
d6001270:	00002821 	move	a1,zero
d6001274:	0440ffdc 	bltz	v0,d60011e8 <vi_ext_mod_set_res+0x50>
d6001278:	00408821 	move	s1,v0
d600127c:	02a03021 	move	a2,s5
d6001280:	02e02021 	move	a0,s7
d6001284:	0d8007a4 	jal	d6001e90 <vi_bt_con_set_vsync>
d6001288:	00002821 	move	a1,zero
d600128c:	0440ffd6 	bltz	v0,d60011e8 <vi_ext_mod_set_res+0x50>
d6001290:	00408821 	move	s1,v0
d6001294:	3c0ed600 	lui	t6,0xd600
d6001298:	25cd7448 	addiu	t5,t6,29768
d600129c:	02201021 	move	v0,s1
d60012a0:	adb30030 	sw	s3,48(t5)
d60012a4:	adb60034 	sw	s6,52(t5)
d60012a8:	adb70038 	sw	s7,56(t5)
d60012ac:	8fbf0030 	lw	ra,48(sp)
d60012b0:	8fb7002c 	lw	s7,44(sp)
d60012b4:	8fb60028 	lw	s6,40(sp)
d60012b8:	8fb50024 	lw	s5,36(sp)
d60012bc:	8fb40020 	lw	s4,32(sp)
d60012c0:	8fb3001c 	lw	s3,28(sp)
d60012c4:	8fb20018 	lw	s2,24(sp)
d60012c8:	8fb10014 	lw	s1,20(sp)
d60012cc:	8fb00010 	lw	s0,16(sp)
d60012d0:	03e00008 	jr	ra
d60012d4:	27bd0038 	addiu	sp,sp,56
d60012d8:	3c07d600 	lui	a3,0xd600
d60012dc:	24f27014 	addiu	s2,a3,28692
d60012e0:	24160140 	li	s6,320
d60012e4:	241700f0 	li	s7,240
d60012e8:	2414013f 	li	s4,319
d60012ec:	1000ffd2 	b	d6001238 <vi_ext_mod_set_res+0xa0>
d60012f0:	241500ef 	li	s5,239
d60012f4:	24d27014 	addiu	s2,a2,28692
d60012f8:	241600e0 	li	s6,224
d60012fc:	241700b0 	li	s7,176
d6001300:	241400df 	li	s4,223
d6001304:	1000ffcc 	b	d6001238 <vi_ext_mod_set_res+0xa0>
d6001308:	241500af 	li	s5,175
d600130c:	3c0bd600 	lui	t3,0xd600
d6001310:	3c0ad600 	lui	t2,0xd600
d6001314:	3c09d600 	lui	t1,0xd600
d6001318:	25645574 	addiu	a0,t3,21876
d600131c:	254553e8 	addiu	a1,t2,21480
d6001320:	25274d78 	addiu	a3,t1,19832
d6001324:	0d8012ee 	jal	d6004bb8 <printf>
d6001328:	2406031d 	li	a2,797
d600132c:	02201021 	move	v0,s1
d6001330:	8fbf0030 	lw	ra,48(sp)
d6001334:	8fb7002c 	lw	s7,44(sp)
d6001338:	8fb60028 	lw	s6,40(sp)
d600133c:	8fb50024 	lw	s5,36(sp)
d6001340:	8fb40020 	lw	s4,32(sp)
d6001344:	8fb3001c 	lw	s3,28(sp)
d6001348:	8fb20018 	lw	s2,24(sp)
d600134c:	8fb10014 	lw	s1,20(sp)
d6001350:	8fb00010 	lw	s0,16(sp)
d6001354:	03e00008 	jr	ra
d6001358:	27bd0038 	addiu	sp,sp,56

d600135c <vi_ext_mod_init>:
d600135c:	27bdffd0 	addiu	sp,sp,-48
d6001360:	3c09d600 	lui	t1,0xd600
d6001364:	3c180100 	lui	t8,0x100
d6001368:	370f1000 	ori	t7,t8,0x1000
d600136c:	afb20028 	sw	s2,40(sp)
d6001370:	afb00020 	sw	s0,32(sp)
d6001374:	240b0068 	li	t3,104
d6001378:	25307448 	addiu	s0,t1,29768
d600137c:	240a0078 	li	t2,120
d6001380:	24070037 	li	a3,55
d6001384:	24060034 	li	a2,52
d6001388:	3c124000 	lui	s2,0x4000
d600138c:	24050003 	li	a1,3
d6001390:	24080030 	li	t0,48
d6001394:	00001821 	move	v1,zero
d6001398:	0000c821 	move	t9,zero
d600139c:	01f27025 	or	t6,t7,s2
d60013a0:	240d0004 	li	t5,4
d60013a4:	240c00e0 	li	t4,224
d60013a8:	afbf002c 	sw	ra,44(sp)
d60013ac:	afb10024 	sw	s1,36(sp)
d60013b0:	241f0820 	li	ra,2080
d60013b4:	24110060 	li	s1,96
d60013b8:	a20b0004 	sb	t3,4(s0)
d60013bc:	a20a0005 	sb	t2,5(s0)
d60013c0:	240b00b0 	li	t3,176
d60013c4:	240a0010 	li	t2,16
d60013c8:	a2070006 	sb	a3,6(s0)
d60013cc:	a2060008 	sb	a2,8(s0)
d60013d0:	24070008 	li	a3,8
d60013d4:	2406000c 	li	a2,12
d60013d8:	24020830 	li	v0,2096
d60013dc:	3c04d600 	lui	a0,0xd600
d60013e0:	248455ac 	addiu	a0,a0,21932
d60013e4:	ae050050 	sw	a1,80(s0)
d60013e8:	ae050044 	sw	a1,68(s0)
d60013ec:	ae05004c 	sw	a1,76(s0)
d60013f0:	a2080009 	sb	t0,9(s0)
d60013f4:	ae020018 	sw	v0,24(s0)
d60013f8:	ae03001c 	sw	v1,28(s0)
d60013fc:	ae1f0020 	sw	ra,32(s0)
d6001400:	ae190024 	sw	t9,36(s0)
d6001404:	ae0e0028 	sw	t6,40(s0)
d6001408:	ae0d0030 	sw	t5,48(s0)
d600140c:	ae0c0034 	sw	t4,52(s0)
d6001410:	ae0b0038 	sw	t3,56(s0)
d6001414:	ae0a003c 	sw	t2,60(s0)
d6001418:	ae070040 	sw	a3,64(s0)
d600141c:	ae06005c 	sw	a2,92(s0)
d6001420:	3c02d600 	lui	v0,0xd600
d6001424:	a2080007 	sb	t0,7(s0)
d6001428:	ae110014 	sw	s1,20(s0)
d600142c:	a200000a 	sb	zero,10(s0)
d6001430:	a200000b 	sb	zero,11(s0)
d6001434:	ae00002c 	sw	zero,44(s0)
d6001438:	ae000048 	sw	zero,72(s0)
d600143c:	ae000054 	sw	zero,84(s0)
d6001440:	ae000058 	sw	zero,88(s0)
d6001444:	ad207448 	sw	zero,29768(t1)
d6001448:	0d801312 	jal	d6004c48 <kernel_sym>
d600144c:	ac4073b4 	sw	zero,29620(v0)
d6001450:	3c03d600 	lui	v1,0xd600
d6001454:	0d80013b 	jal	d60004ec <vi_ext_mod_exit_standby>
d6001458:	ac6273a8 	sw	v0,29608(v1)
d600145c:	ae110014 	sw	s1,20(s0)
d6001460:	ae000010 	sw	zero,16(s0)
d6001464:	00002021 	move	a0,zero
d6001468:	24050064 	li	a1,100
d600146c:	0d8006c6 	jal	d6001b18 <i2c_init>
d6001470:	a3a00018 	sb	zero,24(sp)
d6001474:	14400016 	bnez	v0,d60014d0 <vi_ext_mod_init+0x174>
d6001478:	00000000 	nop
d600147c:	0d8005c3 	jal	d600170c <i2c_start>
d6001480:	24040060 	li	a0,96
d6001484:	04400031 	bltz	v0,d600154c <vi_ext_mod_init+0x1f0>
d6001488:	3c05d600 	lui	a1,0xd600
d600148c:	0d80061f 	jal	d600187c <i2c_write_byte>
d6001490:	24040004 	li	a0,4
d6001494:	0440003a 	bltz	v0,d6001580 <vi_ext_mod_init+0x224>
d6001498:	3c19d600 	lui	t9,0xd600
d600149c:	0d8005d7 	jal	d600175c <i2c_restart>
d60014a0:	24040061 	li	a0,97
d60014a4:	0440003f 	bltz	v0,d60015a4 <vi_ext_mod_init+0x248>
d60014a8:	00002821 	move	a1,zero
d60014ac:	27a40018 	addiu	a0,sp,24
d60014b0:	0d800634 	jal	d60018d0 <i2c_read_byte>
d60014b4:	afa0001c 	sw	zero,28(sp)
d60014b8:	04400044 	bltz	v0,d60015cc <vi_ext_mod_init+0x270>
d60014bc:	93a60018 	lbu	a2,24(sp)
d60014c0:	0d8005eb 	jal	d60017ac <i2c_stop>
d60014c4:	afa6001c 	sw	a2,28(sp)
d60014c8:	0d8012f4 	jal	d6004bd0 <udelay>
d60014cc:	24040001 	li	a0,1
d60014d0:	0d800733 	jal	d6001ccc <i2c_exit>
d60014d4:	00008021 	move	s0,zero
d60014d8:	3c07d600 	lui	a3,0xd600
d60014dc:	10000005 	b	d60014f4 <vi_ext_mod_init+0x198>
d60014e0:	24f27028 	addiu	s2,a3,28712
d60014e4:	26100002 	addiu	s0,s0,2
d60014e8:	2e0b029c 	sltiu	t3,s0,668
d60014ec:	11600011 	beqz	t3,d6001534 <vi_ext_mod_init+0x1d8>
d60014f0:	02201021 	move	v0,s1
d60014f4:	02125021 	addu	t2,s0,s2
d60014f8:	91450001 	lbu	a1,1(t2)
d60014fc:	0d8001e0 	jal	d6000780 <_vi_ext_mod_set_reg>
d6001500:	91440000 	lbu	a0,0(t2)
d6001504:	0441fff7 	bgez	v0,d60014e4 <vi_ext_mod_init+0x188>
d6001508:	00408821 	move	s1,v0
d600150c:	3c02d600 	lui	v0,0xd600
d6001510:	3c03d600 	lui	v1,0xd600
d6001514:	3c1fd600 	lui	ra,0xd600
d6001518:	2444560c 	addiu	a0,v0,22028
d600151c:	246553e8 	addiu	a1,v1,21480
d6001520:	27e74d8c 	addiu	a3,ra,19852
d6001524:	2406028f 	li	a2,655
d6001528:	0d8012ee 	jal	d6004bb8 <printf>
d600152c:	afb00010 	sw	s0,16(sp)
d6001530:	02201021 	move	v0,s1
d6001534:	8fbf002c 	lw	ra,44(sp)
d6001538:	8fb20028 	lw	s2,40(sp)
d600153c:	8fb10024 	lw	s1,36(sp)
d6001540:	8fb00020 	lw	s0,32(sp)
d6001544:	03e00008 	jr	ra
d6001548:	27bd0030 	addiu	sp,sp,48
d600154c:	3c11d600 	lui	s1,0xd600
d6001550:	3c10d600 	lui	s0,0xd600
d6001554:	24a455b4 	addiu	a0,a1,21940
d6001558:	26074d9c 	addiu	a3,s0,19868
d600155c:	262553e8 	addiu	a1,s1,21480
d6001560:	0d8012ee 	jal	d6004bb8 <printf>
d6001564:	240605b2 	li	a2,1458
d6001568:	0d8005eb 	jal	d60017ac <i2c_stop>
d600156c:	00000000 	nop
d6001570:	0d8012f4 	jal	d6004bd0 <udelay>
d6001574:	24040001 	li	a0,1
d6001578:	1000ffd5 	b	d60014d0 <vi_ext_mod_init+0x174>
d600157c:	00000000 	nop
d6001580:	3c18d600 	lui	t8,0xd600
d6001584:	3c12d600 	lui	s2,0xd600
d6001588:	272455e0 	addiu	a0,t9,21984
d600158c:	270553e8 	addiu	a1,t8,21480
d6001590:	26474d9c 	addiu	a3,s2,19868
d6001594:	0d8012ee 	jal	d6004bb8 <printf>
d6001598:	240605bb 	li	a2,1467
d600159c:	1000fff2 	b	d6001568 <vi_ext_mod_init+0x20c>
d60015a0:	00000000 	nop
d60015a4:	3c0cd600 	lui	t4,0xd600
d60015a8:	3c09d600 	lui	t1,0xd600
d60015ac:	3c08d600 	lui	t0,0xd600
d60015b0:	2584564c 	addiu	a0,t4,22092
d60015b4:	252553e8 	addiu	a1,t1,21480
d60015b8:	25074d9c 	addiu	a3,t0,19868
d60015bc:	0d8012ee 	jal	d6004bb8 <printf>
d60015c0:	240605c3 	li	a2,1475
d60015c4:	1000ffe8 	b	d6001568 <vi_ext_mod_init+0x20c>
d60015c8:	00000000 	nop
d60015cc:	3c0fd600 	lui	t7,0xd600
d60015d0:	3c0ed600 	lui	t6,0xd600
d60015d4:	3c0dd600 	lui	t5,0xd600
d60015d8:	25e45678 	addiu	a0,t7,22136
d60015dc:	25c553e8 	addiu	a1,t6,21480
d60015e0:	25a74d9c 	addiu	a3,t5,19868
d60015e4:	0d8012ee 	jal	d6004bb8 <printf>
d60015e8:	240605e6 	li	a2,1510
d60015ec:	1000ffde 	b	d6001568 <vi_ext_mod_init+0x20c>
d60015f0:	00000000 	nop

d60015f4 <_wait_tcb>:
d60015f4:	27bdffe0 	addiu	sp,sp,-32
d60015f8:	afb10014 	sw	s1,20(sp)
d60015fc:	afbf0018 	sw	ra,24(sp)
d6001600:	afb00010 	sw	s0,16(sp)
d6001604:	3c02d600 	lui	v0,0xd600
d6001608:	3c03d600 	lui	v1,0xd600
d600160c:	8c5072c8 	lw	s0,29384(v0)
d6001610:	247174ac 	addiu	s1,v1,29868
d6001614:	0d8012f4 	jal	d6004bd0 <udelay>
d6001618:	24040001 	li	a0,1
d600161c:	8e25000c 	lw	a1,12(s1)
d6001620:	2610ffff 	addiu	s0,s0,-1
d6001624:	8ca80000 	lw	t0,0(a1)
d6001628:	0010202b 	sltu	a0,zero,s0
d600162c:	31020080 	andi	v0,t0,0x80
d6001630:	2c470001 	sltiu	a3,v0,1
d6001634:	00e43024 	and	a2,a3,a0
d6001638:	14c0fff6 	bnez	a2,d6001614 <_wait_tcb+0x20>
d600163c:	34490080 	ori	t1,v0,0x80
d6001640:	aca90000 	sw	t1,0(a1)
d6001644:	12000006 	beqz	s0,d6001660 <_wait_tcb+0x6c>
d6001648:	00001021 	move	v0,zero
d600164c:	8fbf0018 	lw	ra,24(sp)
d6001650:	8fb10014 	lw	s1,20(sp)
d6001654:	8fb00010 	lw	s0,16(sp)
d6001658:	03e00008 	jr	ra
d600165c:	27bd0020 	addiu	sp,sp,32
d6001660:	3c0bd600 	lui	t3,0xd600
d6001664:	3c0ad600 	lui	t2,0xd600
d6001668:	3c05d600 	lui	a1,0xd600
d600166c:	256456a4 	addiu	a0,t3,22180
d6001670:	24a556c8 	addiu	a1,a1,22216
d6001674:	25474db0 	addiu	a3,t2,19888
d6001678:	0d8012ee 	jal	d6004bb8 <printf>
d600167c:	2406005e 	li	a2,94
d6001680:	1000fff2 	b	d600164c <_wait_tcb+0x58>
d6001684:	2402ffff 	li	v0,-1

d6001688 <_wait_ack>:
d6001688:	3c05d600 	lui	a1,0xd600
d600168c:	8ca474b8 	lw	a0,29880(a1)
d6001690:	8c820000 	lw	v0,0(a0)
d6001694:	30430001 	andi	v1,v0,0x1
d6001698:	2402ffff 	li	v0,-1
d600169c:	03e00008 	jr	ra
d60016a0:	0003100b 	movn	v0,zero,v1

d60016a4 <i2c_change_clk_div>:
d60016a4:	3c06d600 	lui	a2,0xd600
d60016a8:	8cc574b4 	lw	a1,29876(a2)
d60016ac:	2c830002 	sltiu	v1,a0,2
d60016b0:	24020002 	li	v0,2
d60016b4:	0083100a 	movz	v0,a0,v1
d60016b8:	aca20000 	sw	v0,0(a1)
d60016bc:	03e00008 	jr	ra
d60016c0:	00000000 	nop

d60016c4 <i2c_reset>:
d60016c4:	27bdffe8 	addiu	sp,sp,-24
d60016c8:	3c04d600 	lui	a0,0xd600
d60016cc:	afbf0014 	sw	ra,20(sp)
d60016d0:	afb00010 	sw	s0,16(sp)
d60016d4:	249074ac 	addiu	s0,a0,29868
d60016d8:	8e050004 	lw	a1,4(s0)
d60016dc:	24040001 	li	a0,1
d60016e0:	aca00000 	sw	zero,0(a1)
d60016e4:	0d8012f4 	jal	d6004bd0 <udelay>
d60016e8:	00000000 	nop
d60016ec:	8e030004 	lw	v1,4(s0)
d60016f0:	24020080 	li	v0,128
d60016f4:	8fbf0014 	lw	ra,20(sp)
d60016f8:	8fb00010 	lw	s0,16(sp)
d60016fc:	ac620000 	sw	v0,0(v1)
d6001700:	24040001 	li	a0,1
d6001704:	098012f4 	j	d6004bd0 <udelay>
d6001708:	27bd0018 	addiu	sp,sp,24

d600170c <i2c_start>:
d600170c:	27bdffe8 	addiu	sp,sp,-24
d6001710:	3c06d600 	lui	a2,0xd600
d6001714:	afbf0010 	sw	ra,16(sp)
d6001718:	24c274ac 	addiu	v0,a2,29868
d600171c:	8c450014 	lw	a1,20(v0)
d6001720:	24030086 	li	v1,134
d6001724:	aca40000 	sw	a0,0(a1)
d6001728:	8c440004 	lw	a0,4(v0)
d600172c:	ac830000 	sw	v1,0(a0)
d6001730:	0d80057d 	jal	d60015f4 <_wait_tcb>
d6001734:	00000000 	nop
d6001738:	10400003 	beqz	v0,d6001748 <i2c_start+0x3c>
d600173c:	8fbf0010 	lw	ra,16(sp)
d6001740:	03e00008 	jr	ra
d6001744:	27bd0018 	addiu	sp,sp,24
d6001748:	0d8005a2 	jal	d6001688 <_wait_ack>
d600174c:	00000000 	nop
d6001750:	8fbf0010 	lw	ra,16(sp)
d6001754:	03e00008 	jr	ra
d6001758:	27bd0018 	addiu	sp,sp,24

d600175c <i2c_restart>:
d600175c:	27bdffe8 	addiu	sp,sp,-24
d6001760:	3c06d600 	lui	a2,0xd600
d6001764:	afbf0010 	sw	ra,16(sp)
d6001768:	24c274ac 	addiu	v0,a2,29868
d600176c:	8c450014 	lw	a1,20(v0)
d6001770:	2403008e 	li	v1,142
d6001774:	aca40000 	sw	a0,0(a1)
d6001778:	8c440004 	lw	a0,4(v0)
d600177c:	ac830000 	sw	v1,0(a0)
d6001780:	0d80057d 	jal	d60015f4 <_wait_tcb>
d6001784:	00000000 	nop
d6001788:	10400003 	beqz	v0,d6001798 <i2c_restart+0x3c>
d600178c:	8fbf0010 	lw	ra,16(sp)
d6001790:	03e00008 	jr	ra
d6001794:	27bd0018 	addiu	sp,sp,24
d6001798:	0d8005a2 	jal	d6001688 <_wait_ack>
d600179c:	00000000 	nop
d60017a0:	8fbf0010 	lw	ra,16(sp)
d60017a4:	03e00008 	jr	ra
d60017a8:	27bd0018 	addiu	sp,sp,24

d60017ac <i2c_stop>:
d60017ac:	27bdffe0 	addiu	sp,sp,-32
d60017b0:	3c05d600 	lui	a1,0xd600
d60017b4:	afb20018 	sw	s2,24(sp)
d60017b8:	afbf001c 	sw	ra,28(sp)
d60017bc:	afb10014 	sw	s1,20(sp)
d60017c0:	afb00010 	sw	s0,16(sp)
d60017c4:	24b274ac 	addiu	s2,a1,29868
d60017c8:	8e440004 	lw	a0,4(s2)
d60017cc:	3c02d600 	lui	v0,0xd600
d60017d0:	2403008b 	li	v1,139
d60017d4:	8c5072c4 	lw	s0,29380(v0)
d60017d8:	ac830000 	sw	v1,0(a0)
d60017dc:	0d8012f4 	jal	d6004bd0 <udelay>
d60017e0:	24040001 	li	a0,1
d60017e4:	8e4a000c 	lw	t2,12(s2)
d60017e8:	2610ffff 	addiu	s0,s0,-1
d60017ec:	8d510000 	lw	s1,0(t2)
d60017f0:	0010402b 	sltu	t0,zero,s0
d60017f4:	32290010 	andi	t1,s1,0x10
d60017f8:	2d270001 	sltiu	a3,t1,1
d60017fc:	00e83024 	and	a2,a3,t0
d6001800:	14c0fff6 	bnez	a2,d60017dc <i2c_stop+0x30>
d6001804:	00000000 	nop
d6001808:	1200000a 	beqz	s0,d6001834 <i2c_stop+0x88>
d600180c:	362f0010 	ori	t7,s1,0x10
d6001810:	8e4e000c 	lw	t6,12(s2)
d6001814:	8fbf001c 	lw	ra,28(sp)
d6001818:	8fb20018 	lw	s2,24(sp)
d600181c:	8fb10014 	lw	s1,20(sp)
d6001820:	8fb00010 	lw	s0,16(sp)
d6001824:	27bd0020 	addiu	sp,sp,32
d6001828:	adcf0000 	sw	t7,0(t6)
d600182c:	03e00008 	jr	ra
d6001830:	00000000 	nop
d6001834:	3c0dd600 	lui	t5,0xd600
d6001838:	3c0cd600 	lui	t4,0xd600
d600183c:	3c0bd600 	lui	t3,0xd600
d6001840:	25a456a4 	addiu	a0,t5,22180
d6001844:	258556c8 	addiu	a1,t4,22216
d6001848:	25674dbc 	addiu	a3,t3,19900
d600184c:	0d8012ee 	jal	d6004bb8 <printf>
d6001850:	24060127 	li	a2,295
d6001854:	8e4e000c 	lw	t6,12(s2)
d6001858:	362f0010 	ori	t7,s1,0x10
d600185c:	8fbf001c 	lw	ra,28(sp)
d6001860:	8fb20018 	lw	s2,24(sp)
d6001864:	8fb10014 	lw	s1,20(sp)
d6001868:	8fb00010 	lw	s0,16(sp)
d600186c:	27bd0020 	addiu	sp,sp,32
d6001870:	adcf0000 	sw	t7,0(t6)
d6001874:	03e00008 	jr	ra
d6001878:	00000000 	nop

d600187c <i2c_write_byte>:
d600187c:	27bdffe8 	addiu	sp,sp,-24
d6001880:	3c07d600 	lui	a3,0xd600
d6001884:	afbf0010 	sw	ra,16(sp)
d6001888:	24e274ac 	addiu	v0,a3,29868
d600188c:	8c450014 	lw	a1,20(v0)
d6001890:	308600ff 	andi	a2,a0,0xff
d6001894:	aca60000 	sw	a2,0(a1)
d6001898:	8c440004 	lw	a0,4(v0)
d600189c:	24030082 	li	v1,130
d60018a0:	ac830000 	sw	v1,0(a0)
d60018a4:	0d80057d 	jal	d60015f4 <_wait_tcb>
d60018a8:	00000000 	nop
d60018ac:	10400003 	beqz	v0,d60018bc <i2c_write_byte+0x40>
d60018b0:	8fbf0010 	lw	ra,16(sp)
d60018b4:	03e00008 	jr	ra
d60018b8:	27bd0018 	addiu	sp,sp,24
d60018bc:	0d8005a2 	jal	d6001688 <_wait_ack>
d60018c0:	00000000 	nop
d60018c4:	8fbf0010 	lw	ra,16(sp)
d60018c8:	03e00008 	jr	ra
d60018cc:	27bd0018 	addiu	sp,sp,24

d60018d0 <i2c_read_byte>:
d60018d0:	27bdffe0 	addiu	sp,sp,-32
d60018d4:	3c03d600 	lui	v1,0xd600
d60018d8:	24020001 	li	v0,1
d60018dc:	afb10014 	sw	s1,20(sp)
d60018e0:	afb00010 	sw	s0,16(sp)
d60018e4:	afbf0018 	sw	ra,24(sp)
d60018e8:	247074ac 	addiu	s0,v1,29868
d60018ec:	10a20012 	beq	a1,v0,d6001938 <i2c_read_byte+0x68>
d60018f0:	00808821 	move	s1,a0
d60018f4:	8e030004 	lw	v1,4(s0)
d60018f8:	24020083 	li	v0,131
d60018fc:	ac620000 	sw	v0,0(v1)
d6001900:	0d80057d 	jal	d60015f4 <_wait_tcb>
d6001904:	00000000 	nop
d6001908:	0440000e 	bltz	v0,d6001944 <i2c_read_byte+0x74>
d600190c:	3c04d600 	lui	a0,0xd600
d6001910:	8e080014 	lw	t0,20(s0)
d6001914:	00002021 	move	a0,zero
d6001918:	8d060000 	lw	a2,0(t0)
d600191c:	a2260000 	sb	a2,0(s1)
d6001920:	8fbf0018 	lw	ra,24(sp)
d6001924:	8fb10014 	lw	s1,20(sp)
d6001928:	8fb00010 	lw	s0,16(sp)
d600192c:	00801021 	move	v0,a0
d6001930:	03e00008 	jr	ra
d6001934:	27bd0020 	addiu	sp,sp,32
d6001938:	8e030004 	lw	v1,4(s0)
d600193c:	1000ffef 	b	d60018fc <i2c_read_byte+0x2c>
d6001940:	24020082 	li	v0,130
d6001944:	3c05d600 	lui	a1,0xd600
d6001948:	3c07d600 	lui	a3,0xd600
d600194c:	248456d4 	addiu	a0,a0,22228
d6001950:	24060167 	li	a2,359
d6001954:	24a556c8 	addiu	a1,a1,22216
d6001958:	0d8012ee 	jal	d6004bb8 <printf>
d600195c:	24e74dc8 	addiu	a3,a3,19912
d6001960:	1000ffef 	b	d6001920 <i2c_read_byte+0x50>
d6001964:	2404ffff 	li	a0,-1

d6001968 <i2c_puts>:
d6001968:	27bdffe0 	addiu	sp,sp,-32
d600196c:	afb10014 	sw	s1,20(sp)
d6001970:	afb00010 	sw	s0,16(sp)
d6001974:	afbf001c 	sw	ra,28(sp)
d6001978:	afb20018 	sw	s2,24(sp)
d600197c:	00c08021 	move	s0,a2
d6001980:	00a08821 	move	s1,a1
d6001984:	10c00011 	beqz	a2,d60019cc <i2c_puts+0x64>
d6001988:	2402ffff 	li	v0,-1
d600198c:	0d8005c3 	jal	d600170c <i2c_start>
d6001990:	00000000 	nop
d6001994:	04410008 	bgez	v0,d60019b8 <i2c_puts+0x50>
d6001998:	00409021 	move	s2,v0
d600199c:	1000001b 	b	d6001a0c <i2c_puts+0xa4>
d60019a0:	3c04d600 	lui	a0,0xd600
d60019a4:	0d80061f 	jal	d600187c <i2c_write_byte>
d60019a8:	2610ffff 	addiu	s0,s0,-1
d60019ac:	00409021 	move	s2,v0
d60019b0:	0440000c 	bltz	v0,d60019e4 <i2c_puts+0x7c>
d60019b4:	26310001 	addiu	s1,s1,1
d60019b8:	5e00fffa 	bgtzl	s0,d60019a4 <i2c_puts+0x3c>
d60019bc:	92240000 	lbu	a0,0(s1)
d60019c0:	0d8005eb 	jal	d60017ac <i2c_stop>
d60019c4:	00000000 	nop
d60019c8:	02401021 	move	v0,s2
d60019cc:	8fbf001c 	lw	ra,28(sp)
d60019d0:	8fb20018 	lw	s2,24(sp)
d60019d4:	8fb10014 	lw	s1,20(sp)
d60019d8:	8fb00010 	lw	s0,16(sp)
d60019dc:	03e00008 	jr	ra
d60019e0:	27bd0020 	addiu	sp,sp,32
d60019e4:	3c06d600 	lui	a2,0xd600
d60019e8:	3c03d600 	lui	v1,0xd600
d60019ec:	3c02d600 	lui	v0,0xd600
d60019f0:	24c45420 	addiu	a0,a2,21536
d60019f4:	246556c8 	addiu	a1,v1,22216
d60019f8:	24474dd8 	addiu	a3,v0,19928
d60019fc:	0d8012ee 	jal	d6004bb8 <printf>
d6001a00:	24060190 	li	a2,400
d6001a04:	1000ffee 	b	d60019c0 <i2c_puts+0x58>
d6001a08:	00000000 	nop
d6001a0c:	3c05d600 	lui	a1,0xd600
d6001a10:	3c07d600 	lui	a3,0xd600
d6001a14:	248453c0 	addiu	a0,a0,21440
d6001a18:	24a556c8 	addiu	a1,a1,22216
d6001a1c:	24e74dd8 	addiu	a3,a3,19928
d6001a20:	0d8012ee 	jal	d6004bb8 <printf>
d6001a24:	24060187 	li	a2,391
d6001a28:	1000ffe5 	b	d60019c0 <i2c_puts+0x58>
d6001a2c:	00000000 	nop

d6001a30 <i2c_gets>:
d6001a30:	27bdffd8 	addiu	sp,sp,-40
d6001a34:	afb10014 	sw	s1,20(sp)
d6001a38:	afb00010 	sw	s0,16(sp)
d6001a3c:	afbf0020 	sw	ra,32(sp)
d6001a40:	afb3001c 	sw	s3,28(sp)
d6001a44:	afb20018 	sw	s2,24(sp)
d6001a48:	00c08021 	move	s0,a2
d6001a4c:	00a08821 	move	s1,a1
d6001a50:	10c00016 	beqz	a2,d6001aac <i2c_gets+0x7c>
d6001a54:	2402ffff 	li	v0,-1
d6001a58:	0d8005c3 	jal	d600170c <i2c_start>
d6001a5c:	00000000 	nop
d6001a60:	04400023 	bltz	v0,d6001af0 <i2c_gets+0xc0>
d6001a64:	00409021 	move	s2,v0
d6001a68:	1a00000d 	blez	s0,d6001aa0 <i2c_gets+0x70>
d6001a6c:	24130001 	li	s3,1
d6001a70:	02202021 	move	a0,s1
d6001a74:	12130003 	beq	s0,s3,d6001a84 <i2c_gets+0x54>
d6001a78:	00002821 	move	a1,zero
d6001a7c:	02202021 	move	a0,s1
d6001a80:	24050001 	li	a1,1
d6001a84:	0d800634 	jal	d60018d0 <i2c_read_byte>
d6001a88:	2610ffff 	addiu	s0,s0,-1
d6001a8c:	00409021 	move	s2,v0
d6001a90:	0440000d 	bltz	v0,d6001ac8 <i2c_gets+0x98>
d6001a94:	26310001 	addiu	s1,s1,1
d6001a98:	1e00fff6 	bgtz	s0,d6001a74 <i2c_gets+0x44>
d6001a9c:	02202021 	move	a0,s1
d6001aa0:	0d8005eb 	jal	d60017ac <i2c_stop>
d6001aa4:	00000000 	nop
d6001aa8:	02401021 	move	v0,s2
d6001aac:	8fbf0020 	lw	ra,32(sp)
d6001ab0:	8fb3001c 	lw	s3,28(sp)
d6001ab4:	8fb20018 	lw	s2,24(sp)
d6001ab8:	8fb10014 	lw	s1,20(sp)
d6001abc:	8fb00010 	lw	s0,16(sp)
d6001ac0:	03e00008 	jr	ra
d6001ac4:	27bd0028 	addiu	sp,sp,40
d6001ac8:	3c06d600 	lui	a2,0xd600
d6001acc:	3c03d600 	lui	v1,0xd600
d6001ad0:	3c02d600 	lui	v0,0xd600
d6001ad4:	24c456d4 	addiu	a0,a2,22228
d6001ad8:	246556c8 	addiu	a1,v1,22216
d6001adc:	24474de4 	addiu	a3,v0,19940
d6001ae0:	0d8012ee 	jal	d6004bb8 <printf>
d6001ae4:	240601c7 	li	a2,455
d6001ae8:	1000ffed 	b	d6001aa0 <i2c_gets+0x70>
d6001aec:	00000000 	nop
d6001af0:	3c04d600 	lui	a0,0xd600
d6001af4:	3c05d600 	lui	a1,0xd600
d6001af8:	3c07d600 	lui	a3,0xd600
d6001afc:	248453c0 	addiu	a0,a0,21440
d6001b00:	24a556c8 	addiu	a1,a1,22216
d6001b04:	24e74de4 	addiu	a3,a3,19940
d6001b08:	0d8012ee 	jal	d6004bb8 <printf>
d6001b0c:	240601b6 	li	a2,438
d6001b10:	1000ffe3 	b	d6001aa0 <i2c_gets+0x70>
d6001b14:	00000000 	nop

d6001b18 <i2c_init>:
d6001b18:	27bdffe0 	addiu	sp,sp,-32
d6001b1c:	afb20018 	sw	s2,24(sp)
d6001b20:	afb10014 	sw	s1,20(sp)
d6001b24:	00809021 	move	s2,a0
d6001b28:	00a08821 	move	s1,a1
d6001b2c:	24040017 	li	a0,23
d6001b30:	24050001 	li	a1,1
d6001b34:	00003021 	move	a2,zero
d6001b38:	afb00010 	sw	s0,16(sp)
d6001b3c:	afbf001c 	sw	ra,28(sp)
d6001b40:	0d801315 	jal	d6004c54 <multip_get_pinowner>
d6001b44:	00003821 	move	a3,zero
d6001b48:	14400051 	bnez	v0,d6001c90 <i2c_init+0x178>
d6001b4c:	00408021 	move	s0,v0
d6001b50:	24100064 	li	s0,100
d6001b54:	24040017 	li	a0,23
d6001b58:	0d80131b 	jal	d6004c6c <enable_module_clk>
d6001b5c:	0231800b 	movn	s0,s1,s1
d6001b60:	16400047 	bnez	s2,d6001c80 <i2c_init+0x168>
d6001b64:	24020001 	li	v0,1
d6001b68:	3c09b018 	lui	t1,0xb018
d6001b6c:	3c0cd600 	lui	t4,0xd600
d6001b70:	259174ac 	addiu	s1,t4,29868
d6001b74:	35270010 	ori	a3,t1,0x10
d6001b78:	353f0004 	ori	ra,t1,0x4
d6001b7c:	35390008 	ori	t9,t1,0x8
d6001b80:	3538000c 	ori	t8,t1,0xc
d6001b84:	ae270014 	sw	a3,20(s1)
d6001b88:	ae3f0008 	sw	ra,8(s1)
d6001b8c:	ae39000c 	sw	t9,12(s1)
d6001b90:	ae380010 	sw	t8,16(s1)
d6001b94:	ae290004 	sw	t1,4(s1)
d6001b98:	0d8005b1 	jal	d60016c4 <i2c_reset>
d6001b9c:	ad9274ac 	sw	s2,29868(t4)
d6001ba0:	240c03e8 	li	t4,1000
d6001ba4:	0190001b 	divu	zero,t4,s0
d6001ba8:	020001f4 	teq	s0,zero,0x7
d6001bac:	3c0fb001 	lui	t7,0xb001
d6001bb0:	35ee0010 	ori	t6,t7,0x10
d6001bb4:	8deb0000 	lw	t3,0(t7)
d6001bb8:	8dcd0000 	lw	t5,0(t6)
d6001bbc:	8dc30000 	lw	v1,0(t6)
d6001bc0:	8dc80000 	lw	t0,0(t6)
d6001bc4:	7daa0900 	ext	t2,t5,0x4,0x2
d6001bc8:	7c620980 	ext	v0,v1,0x6,0x2
d6001bcc:	3166007f 	andi	a2,t3,0x7f
d6001bd0:	7d051a00 	ext	a1,t0,0x8,0x4
d6001bd4:	254b0001 	addiu	t3,t2,1
d6001bd8:	244a0001 	addiu	t2,v0,1
d6001bdc:	24b80001 	addiu	t8,a1,1
d6001be0:	00062040 	sll	a0,a2,0x1
d6001be4:	000bf82b 	sltu	ra,zero,t3
d6001be8:	000a382b 	sltu	a3,zero,t2
d6001bec:	00864821 	addu	t1,a0,a2
d6001bf0:	2f190002 	sltiu	t9,t8,2
d6001bf4:	24060002 	li	a2,2
d6001bf8:	3c0ed600 	lui	t6,0xd600
d6001bfc:	3c03d600 	lui	v1,0xd600
d6001c00:	03e74024 	and	t0,ra,a3
d6001c04:	00092840 	sll	a1,t1,0x1
d6001c08:	0319300a 	movz	a2,t8,t9
d6001c0c:	00004821 	move	t1,zero
d6001c10:	00009012 	mflo	s2
d6001c14:	001268c0 	sll	t5,s2,0x3
d6001c18:	01b28821 	addu	s1,t5,s2
d6001c1c:	00117880 	sll	t7,s1,0x2
d6001c20:	adcf72c8 	sw	t7,29384(t6)
d6001c24:	11000006 	beqz	t0,d6001c40 <i2c_init+0x128>
d6001c28:	ac6d72c4 	sw	t5,29380(v1)
d6001c2c:	716a2002 	mul	a0,t3,t2
d6001c30:	70869002 	mul	s2,a0,a2
d6001c34:	00b2001b 	divu	zero,a1,s2
d6001c38:	024001f4 	teq	s2,zero,0x7
d6001c3c:	00004812 	mflo	t1
d6001c40:	712c1002 	mul	v0,t1,t4
d6001c44:	00504021 	addu	t0,v0,s0
d6001c48:	2505ffff 	addiu	a1,t0,-1
d6001c4c:	00b0001b 	divu	zero,a1,s0
d6001c50:	020001f4 	teq	s0,zero,0x7
d6001c54:	00003012 	mflo	a2
d6001c58:	24d0000f 	addiu	s0,a2,15
d6001c5c:	0d8005a9 	jal	d60016a4 <i2c_change_clk_div>
d6001c60:	00102102 	srl	a0,s0,0x4
d6001c64:	00001021 	move	v0,zero
d6001c68:	8fbf001c 	lw	ra,28(sp)
d6001c6c:	8fb20018 	lw	s2,24(sp)
d6001c70:	8fb10014 	lw	s1,20(sp)
d6001c74:	8fb00010 	lw	s0,16(sp)
d6001c78:	03e00008 	jr	ra
d6001c7c:	27bd0020 	addiu	sp,sp,32
d6001c80:	1242ffba 	beq	s2,v0,d6001b6c <i2c_init+0x54>
d6001c84:	3c09b018 	lui	t1,0xb018
d6001c88:	1000fff7 	b	d6001c68 <i2c_init+0x150>
d6001c8c:	2402ffff 	li	v0,-1
d6001c90:	3c04d600 	lui	a0,0xd600
d6001c94:	3c05d600 	lui	a1,0xd600
d6001c98:	3c07d600 	lui	a3,0xd600
d6001c9c:	248456f8 	addiu	a0,a0,22264
d6001ca0:	24a556c8 	addiu	a1,a1,22216
d6001ca4:	24e74df0 	addiu	a3,a3,19952
d6001ca8:	0d8012ee 	jal	d6004bb8 <printf>
d6001cac:	240601e7 	li	a2,487
d6001cb0:	02001021 	move	v0,s0
d6001cb4:	8fbf001c 	lw	ra,28(sp)
d6001cb8:	8fb20018 	lw	s2,24(sp)
d6001cbc:	8fb10014 	lw	s1,20(sp)
d6001cc0:	8fb00010 	lw	s0,16(sp)
d6001cc4:	03e00008 	jr	ra
d6001cc8:	27bd0020 	addiu	sp,sp,32

d6001ccc <i2c_exit>:
d6001ccc:	27bdffe8 	addiu	sp,sp,-24
d6001cd0:	3c03d600 	lui	v1,0xd600
d6001cd4:	afbf0010 	sw	ra,16(sp)
d6001cd8:	8c6674ac 	lw	a2,29868(v1)
d6001cdc:	246574ac 	addiu	a1,v1,29868
d6001ce0:	2cc20002 	sltiu	v0,a2,2
d6001ce4:	24040017 	li	a0,23
d6001ce8:	10400009 	beqz	v0,d6001d10 <i2c_exit+0x44>
d6001cec:	2403ffff 	li	v1,-1
d6001cf0:	8ca70004 	lw	a3,4(a1)
d6001cf4:	ace00000 	sw	zero,0(a3)
d6001cf8:	0d80131e 	jal	d6004c78 <disable_module_clk>
d6001cfc:	00000000 	nop
d6001d00:	24040017 	li	a0,23
d6001d04:	0d801318 	jal	d6004c60 <multip_release_pinowner>
d6001d08:	24050001 	li	a1,1
d6001d0c:	00001821 	move	v1,zero
d6001d10:	8fbf0010 	lw	ra,16(sp)
d6001d14:	00601021 	move	v0,v1
d6001d18:	03e00008 	jr	ra
d6001d1c:	27bd0018 	addiu	sp,sp,24

d6001d20 <vi_bt_con_init>:
d6001d20:	27bdffe8 	addiu	sp,sp,-24
d6001d24:	afbf0010 	sw	ra,16(sp)
d6001d28:	0d80131b 	jal	d6004c6c <enable_module_clk>
d6001d2c:	2404000a 	li	a0,10
d6001d30:	3c0eb001 	lui	t6,0xb001
d6001d34:	35d90050 	ori	t9,t6,0x50
d6001d38:	8f2c0000 	lw	t4,0(t9)
d6001d3c:	35cf0014 	ori	t7,t6,0x14
d6001d40:	359f0001 	ori	ra,t4,0x1
d6001d44:	24180040 	li	t8,64
d6001d48:	af3f0000 	sw	ra,0(t9)
d6001d4c:	35c90054 	ori	t1,t6,0x54
d6001d50:	adf80000 	sw	t8,0(t7)
d6001d54:	8d260000 	lw	a2,0(t1)
d6001d58:	2407fff9 	li	a3,-7
d6001d5c:	3c04b02b 	lui	a0,0xb02b
d6001d60:	00c72824 	and	a1,a2,a3
d6001d64:	34ad0005 	ori	t5,a1,0x5
d6001d68:	348c801c 	ori	t4,a0,0x801c
d6001d6c:	348a8000 	ori	t2,a0,0x8000
d6001d70:	348b8008 	ori	t3,a0,0x8008
d6001d74:	34838018 	ori	v1,a0,0x8018
d6001d78:	24080014 	li	t0,20
d6001d7c:	24020010 	li	v0,16
d6001d80:	ad2d0000 	sw	t5,0(t1)
d6001d84:	8fbf0010 	lw	ra,16(sp)
d6001d88:	ad480000 	sw	t0,0(t2)
d6001d8c:	2404000a 	li	a0,10
d6001d90:	ad600000 	sw	zero,0(t3)
d6001d94:	24050001 	li	a1,1
d6001d98:	ac600000 	sw	zero,0(v1)
d6001d9c:	00003021 	move	a2,zero
d6001da0:	00003821 	move	a3,zero
d6001da4:	ad820000 	sw	v0,0(t4)
d6001da8:	09801315 	j	d6004c54 <multip_get_pinowner>
d6001dac:	27bd0018 	addiu	sp,sp,24

d6001db0 <vi_bt_con_exit>:
d6001db0:	27bdffe8 	addiu	sp,sp,-24
d6001db4:	afbf0010 	sw	ra,16(sp)
d6001db8:	0d80131e 	jal	d6004c78 <disable_module_clk>
d6001dbc:	2404000a 	li	a0,10
d6001dc0:	2404000a 	li	a0,10
d6001dc4:	0d801318 	jal	d6004c60 <multip_release_pinowner>
d6001dc8:	24050001 	li	a1,1
d6001dcc:	8fbf0010 	lw	ra,16(sp)
d6001dd0:	00001021 	move	v0,zero
d6001dd4:	03e00008 	jr	ra
d6001dd8:	27bd0018 	addiu	sp,sp,24

d6001ddc <vi_bt_get_data_addr>:
d6001ddc:	3c02102b 	lui	v0,0x102b
d6001de0:	03e00008 	jr	ra
d6001de4:	34428004 	ori	v0,v0,0x8004

d6001de8 <vi_bt_con_capture_start>:
d6001de8:	3c02b02b 	lui	v0,0xb02b
d6001dec:	34448000 	ori	a0,v0,0x8000
d6001df0:	8c850000 	lw	a1,0(a0)
d6001df4:	00001021 	move	v0,zero
d6001df8:	34a30001 	ori	v1,a1,0x1
d6001dfc:	ac830000 	sw	v1,0(a0)
d6001e00:	03e00008 	jr	ra
d6001e04:	00000000 	nop

d6001e08 <vi_bt_con_capture_stop>:
d6001e08:	3c06b02b 	lui	a2,0xb02b
d6001e0c:	34c28000 	ori	v0,a2,0x8000
d6001e10:	8c450000 	lw	a1,0(v0)
d6001e14:	2404fffe 	li	a0,-2
d6001e18:	00a41824 	and	v1,a1,a0
d6001e1c:	ac430000 	sw	v1,0(v0)
d6001e20:	03e00008 	jr	ra
d6001e24:	00001021 	move	v0,zero

d6001e28 <vi_bt_con_set_hsync>:
d6001e28:	2ca90800 	sltiu	t1,a1,2048
d6001e2c:	2c8d2000 	sltiu	t5,a0,8192
d6001e30:	39220001 	xori	v0,t1,0x1
d6001e34:	39ac0001 	xori	t4,t5,0x1
d6001e38:	3c07b02b 	lui	a3,0xb02b
d6001e3c:	3c0ad600 	lui	t2,0xd600
d6001e40:	01821825 	or	v1,t4,v0
d6001e44:	34eb800c 	ori	t3,a3,0x800c
d6001e48:	00044440 	sll	t0,a0,0x11
d6001e4c:	00053840 	sll	a3,a1,0x1
d6001e50:	254974c4 	addiu	t1,t2,29892
d6001e54:	1460000c 	bnez	v1,d6001e88 <vi_bt_con_set_hsync+0x60>
d6001e58:	2402ffff 	li	v0,-1
d6001e5c:	8d780000 	lw	t8,0(t3)
d6001e60:	3c03e000 	lui	v1,0xe000
d6001e64:	3479f800 	ori	t9,v1,0xf800
d6001e68:	03197824 	and	t7,t8,t9
d6001e6c:	01e87025 	or	t6,t7,t0
d6001e70:	ad260008 	sw	a2,8(t1)
d6001e74:	01c73025 	or	a2,t6,a3
d6001e78:	ad660000 	sw	a2,0(t3)
d6001e7c:	00001021 	move	v0,zero
d6001e80:	ad4474c4 	sw	a0,29892(t2)
d6001e84:	ad250004 	sw	a1,4(t1)
d6001e88:	03e00008 	jr	ra
d6001e8c:	00000000 	nop

d6001e90 <vi_bt_con_set_vsync>:
d6001e90:	2c8c2000 	sltiu	t4,a0,8192
d6001e94:	2ca70800 	sltiu	a3,a1,2048
d6001e98:	3c08b02b 	lui	t0,0xb02b
d6001e9c:	38e30001 	xori	v1,a3,0x1
d6001ea0:	398b0001 	xori	t3,t4,0x1
d6001ea4:	3c02d600 	lui	v0,0xd600
d6001ea8:	350a8010 	ori	t2,t0,0x8010
d6001eac:	00044c00 	sll	t1,a0,0x10
d6001eb0:	00804021 	move	t0,a0
d6001eb4:	01632025 	or	a0,t3,v1
d6001eb8:	244774c4 	addiu	a3,v0,29892
d6001ebc:	1480000c 	bnez	a0,d6001ef0 <vi_bt_con_set_vsync+0x60>
d6001ec0:	2402ffff 	li	v0,-1
d6001ec4:	8d4f0000 	lw	t7,0(t2)
d6001ec8:	3c19e000 	lui	t9,0xe000
d6001ecc:	3738f800 	ori	t8,t9,0xf800
d6001ed0:	01f87024 	and	t6,t7,t8
d6001ed4:	01c96825 	or	t5,t6,t1
d6001ed8:	ace60014 	sw	a2,20(a3)
d6001edc:	01a53025 	or	a2,t5,a1
d6001ee0:	ad460000 	sw	a2,0(t2)
d6001ee4:	00001021 	move	v0,zero
d6001ee8:	ace8000c 	sw	t0,12(a3)
d6001eec:	ace50010 	sw	a1,16(a3)
d6001ef0:	03e00008 	jr	ra
d6001ef4:	00000000 	nop

d6001ef8 <vi_bt_con_set_pix_fmt>:
d6001ef8:	27bdffe8 	addiu	sp,sp,-24
d6001efc:	3c07b02b 	lui	a3,0xb02b
d6001f00:	afbf0010 	sw	ra,16(sp)
d6001f04:	34e68000 	ori	a2,a3,0x8000
d6001f08:	8cc50000 	lw	a1,0(a2)
d6001f0c:	2402ff9f 	li	v0,-97
d6001f10:	24030008 	li	v1,8
d6001f14:	1083001d 	beq	a0,v1,d6001f8c <vi_bt_con_set_pix_fmt+0x94>
d6001f18:	00a22824 	and	a1,a1,v0
d6001f1c:	2c880009 	sltiu	t0,a0,9
d6001f20:	15000010 	bnez	t0,d6001f64 <vi_bt_con_set_pix_fmt+0x6c>
d6001f24:	24090002 	li	t1,2
d6001f28:	240a0040 	li	t2,64
d6001f2c:	108a001c 	beq	a0,t2,d6001fa0 <vi_bt_con_set_pix_fmt+0xa8>
d6001f30:	34a20040 	ori	v0,a1,0x40
d6001f34:	3c0bd600 	lui	t3,0xd600
d6001f38:	3c06d600 	lui	a2,0xd600
d6001f3c:	3c04d600 	lui	a0,0xd600
d6001f40:	24c74dfc 	addiu	a3,a2,19964
d6001f44:	24845734 	addiu	a0,a0,22324
d6001f48:	25655728 	addiu	a1,t3,22312
d6001f4c:	0d8012ee 	jal	d6004bb8 <printf>
d6001f50:	240600fe 	li	a2,254
d6001f54:	8fbf0010 	lw	ra,16(sp)
d6001f58:	2402ffff 	li	v0,-1
d6001f5c:	03e00008 	jr	ra
d6001f60:	27bd0018 	addiu	sp,sp,24
d6001f64:	1489fff4 	bne	a0,t1,d6001f38 <vi_bt_con_set_pix_fmt+0x40>
d6001f68:	3c0bd600 	lui	t3,0xd600
d6001f6c:	34a20020 	ori	v0,a1,0x20
d6001f70:	acc20000 	sw	v0,0(a2)
d6001f74:	3c0cd600 	lui	t4,0xd600
d6001f78:	ad8474dc 	sw	a0,29916(t4)
d6001f7c:	00001021 	move	v0,zero
d6001f80:	8fbf0010 	lw	ra,16(sp)
d6001f84:	03e00008 	jr	ra
d6001f88:	27bd0018 	addiu	sp,sp,24
d6001f8c:	3c0cd600 	lui	t4,0xd600
d6001f90:	00001021 	move	v0,zero
d6001f94:	acc50000 	sw	a1,0(a2)
d6001f98:	1000fff9 	b	d6001f80 <vi_bt_con_set_pix_fmt+0x88>
d6001f9c:	ad8474dc 	sw	a0,29916(t4)
d6001fa0:	acc20000 	sw	v0,0(a2)
d6001fa4:	1000fff4 	b	d6001f78 <vi_bt_con_set_pix_fmt+0x80>
d6001fa8:	3c0cd600 	lui	t4,0xd600

d6001fac <vi_dma_is_irq>:
d6001fac:	27bdffe0 	addiu	sp,sp,-32
d6001fb0:	afb10014 	sw	s1,20(sp)
d6001fb4:	3c11d600 	lui	s1,0xd600
d6001fb8:	afb00010 	sw	s0,16(sp)
d6001fbc:	8e3074e0 	lw	s0,29920(s1)
d6001fc0:	afbf0018 	sw	ra,24(sp)
d6001fc4:	0d801303 	jal	d6004c0c <get_dma_chan>
d6001fc8:	02002021 	move	a0,s0
d6001fcc:	00108040 	sll	s0,s0,0x1
d6001fd0:	24030001 	li	v1,1
d6001fd4:	10400007 	beqz	v0,d6001ff4 <vi_dma_is_irq+0x48>
d6001fd8:	02032004 	sllv	a0,v1,s0
d6001fdc:	3c07b022 	lui	a3,0xb022
d6001fe0:	34e20008 	ori	v0,a3,0x8
d6001fe4:	8c460000 	lw	a2,0(v0)
d6001fe8:	00c42824 	and	a1,a2,a0
d6001fec:	10a0000c 	beqz	a1,d6002020 <vi_dma_is_irq+0x74>
d6001ff0:	2402ffff 	li	v0,-1
d6001ff4:	8e3074e0 	lw	s0,29920(s1)
d6001ff8:	0d801303 	jal	d6004c0c <get_dma_chan>
d6001ffc:	02002021 	move	a0,s0
d6002000:	00104040 	sll	t0,s0,0x1
d6002004:	24040001 	li	a0,1
d6002008:	10400004 	beqz	v0,d600201c <vi_dma_is_irq+0x70>
d600200c:	01041804 	sllv	v1,a0,t0
d6002010:	3c0ab022 	lui	t2,0xb022
d6002014:	35490008 	ori	t1,t2,0x8
d6002018:	ad230000 	sw	v1,0(t1)
d600201c:	24020001 	li	v0,1
d6002020:	8fbf0018 	lw	ra,24(sp)
d6002024:	8fb10014 	lw	s1,20(sp)
d6002028:	8fb00010 	lw	s0,16(sp)
d600202c:	03e00008 	jr	ra
d6002030:	27bd0020 	addiu	sp,sp,32

d6002034 <vi_dma_init>:
d6002034:	27bdffe0 	addiu	sp,sp,-32
d6002038:	afb10014 	sw	s1,20(sp)
d600203c:	24020004 	li	v0,4
d6002040:	3c11d600 	lui	s1,0xd600
d6002044:	24040004 	li	a0,4
d6002048:	afbf0018 	sw	ra,24(sp)
d600204c:	afb00010 	sw	s0,16(sp)
d6002050:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002054:	ae2274e0 	sw	v0,29920(s1)
d6002058:	1040000d 	beqz	v0,d6002090 <vi_dma_init+0x5c>
d600205c:	8e3074e0 	lw	s0,29920(s1)
d6002060:	41646000 	di	a0
d6002064:	000000c0 	ehb
d6002068:	3c05b022 	lui	a1,0xb022
d600206c:	8ca70000 	lw	a3,0(a1)
d6002070:	3c030010 	lui	v1,0x10
d6002074:	00e33025 	or	a2,a3,v1
d6002078:	aca60000 	sw	a2,0(a1)
d600207c:	40016000 	mfc0	at,c0_status
d6002080:	7c810004 	ins	at,a0,0x0,0x1
d6002084:	40816000 	mtc0	at,c0_status
d6002088:	000000c0 	ehb
d600208c:	8e3074e0 	lw	s0,29920(s1)
d6002090:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002094:	02002021 	move	a0,s0
d6002098:	10400006 	beqz	v0,d60020b4 <vi_dma_init+0x80>
d600209c:	00106040 	sll	t4,s0,0x1
d60020a0:	240b0001 	li	t3,1
d60020a4:	3c0ab022 	lui	t2,0xb022
d60020a8:	018b4804 	sllv	t1,t3,t4
d60020ac:	35480008 	ori	t0,t2,0x8
d60020b0:	ad090000 	sw	t1,0(t0)
d60020b4:	8e3074e0 	lw	s0,29920(s1)
d60020b8:	0d801303 	jal	d6004c0c <get_dma_chan>
d60020bc:	02002021 	move	a0,s0
d60020c0:	10400007 	beqz	v0,d60020e0 <vi_dma_init+0xac>
d60020c4:	0010c840 	sll	t9,s0,0x1
d60020c8:	27380001 	addiu	t8,t9,1
d60020cc:	24100001 	li	s0,1
d60020d0:	3c0fb022 	lui	t7,0xb022
d60020d4:	03107004 	sllv	t6,s0,t8
d60020d8:	35ed0008 	ori	t5,t7,0x8
d60020dc:	adae0000 	sw	t6,0(t5)
d60020e0:	8e3074e0 	lw	s0,29920(s1)
d60020e4:	0d801303 	jal	d6004c0c <get_dma_chan>
d60020e8:	02002021 	move	a0,s0
d60020ec:	50400012 	beqzl	v0,d6002138 <vi_dma_init+0x104>
d60020f0:	8e3074e0 	lw	s0,29920(s1)
d60020f4:	417f6000 	di	ra
d60020f8:	000000c0 	ehb
d60020fc:	3c0ab022 	lui	t2,0xb022
d6002100:	00104840 	sll	t1,s0,0x1
d6002104:	35450004 	ori	a1,t2,0x4
d6002108:	25280001 	addiu	t0,t1,1
d600210c:	24030001 	li	v1,1
d6002110:	8ca60000 	lw	a2,0(a1)
d6002114:	01033804 	sllv	a3,v1,t0
d6002118:	00071027 	nor	v0,zero,a3
d600211c:	00c22024 	and	a0,a2,v0
d6002120:	aca40000 	sw	a0,0(a1)
d6002124:	40016000 	mfc0	at,c0_status
d6002128:	7fe10004 	ins	at,ra,0x0,0x1
d600212c:	40816000 	mtc0	at,c0_status
d6002130:	000000c0 	ehb
d6002134:	8e3074e0 	lw	s0,29920(s1)
d6002138:	0d801303 	jal	d6004c0c <get_dma_chan>
d600213c:	02002021 	move	a0,s0
d6002140:	10400010 	beqz	v0,d6002184 <vi_dma_init+0x150>
d6002144:	8fbf0018 	lw	ra,24(sp)
d6002148:	41716000 	di	s1
d600214c:	000000c0 	ehb
d6002150:	3c19b022 	lui	t9,0xb022
d6002154:	372b0004 	ori	t3,t9,0x4
d6002158:	8d6d0000 	lw	t5,0(t3)
d600215c:	0010c040 	sll	t8,s0,0x1
d6002160:	240f0001 	li	t7,1
d6002164:	030f7004 	sllv	t6,t7,t8
d6002168:	01ae6025 	or	t4,t5,t6
d600216c:	ad6c0000 	sw	t4,0(t3)
d6002170:	40016000 	mfc0	at,c0_status
d6002174:	7e210004 	ins	at,s1,0x0,0x1
d6002178:	40816000 	mtc0	at,c0_status
d600217c:	000000c0 	ehb
d6002180:	8fbf0018 	lw	ra,24(sp)
d6002184:	8fb10014 	lw	s1,20(sp)
d6002188:	8fb00010 	lw	s0,16(sp)
d600218c:	00001021 	move	v0,zero
d6002190:	03e00008 	jr	ra
d6002194:	27bd0020 	addiu	sp,sp,32

d6002198 <vi_dma_exit>:
d6002198:	27bdffe0 	addiu	sp,sp,-32
d600219c:	afb10014 	sw	s1,20(sp)
d60021a0:	afbf0018 	sw	ra,24(sp)
d60021a4:	afb00010 	sw	s0,16(sp)
d60021a8:	3c11d600 	lui	s1,0xd600
d60021ac:	8e3074e0 	lw	s0,29920(s1)
d60021b0:	0d801303 	jal	d6004c0c <get_dma_chan>
d60021b4:	02002021 	move	a0,s0
d60021b8:	5040000e 	beqzl	v0,d60021f4 <vi_dma_exit+0x5c>
d60021bc:	8e3074e0 	lw	s0,29920(s1)
d60021c0:	41646000 	di	a0
d60021c4:	000000c0 	ehb
d60021c8:	3c05b022 	lui	a1,0xb022
d60021cc:	8ca60000 	lw	a2,0(a1)
d60021d0:	3c070001 	lui	a3,0x1
d60021d4:	02071004 	sllv	v0,a3,s0
d60021d8:	00c21825 	or	v1,a2,v0
d60021dc:	aca30000 	sw	v1,0(a1)
d60021e0:	40016000 	mfc0	at,c0_status
d60021e4:	7c810004 	ins	at,a0,0x0,0x1
d60021e8:	40816000 	mtc0	at,c0_status
d60021ec:	000000c0 	ehb
d60021f0:	8e3074e0 	lw	s0,29920(s1)
d60021f4:	0d801303 	jal	d6004c0c <get_dma_chan>
d60021f8:	02002021 	move	a0,s0
d60021fc:	10400006 	beqz	v0,d6002218 <vi_dma_exit+0x80>
d6002200:	00106040 	sll	t4,s0,0x1
d6002204:	240b0001 	li	t3,1
d6002208:	3c0ab022 	lui	t2,0xb022
d600220c:	018b4804 	sllv	t1,t3,t4
d6002210:	35480008 	ori	t0,t2,0x8
d6002214:	ad090000 	sw	t1,0(t0)
d6002218:	8e3074e0 	lw	s0,29920(s1)
d600221c:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002220:	02002021 	move	a0,s0
d6002224:	10400007 	beqz	v0,d6002244 <vi_dma_exit+0xac>
d6002228:	0010c840 	sll	t9,s0,0x1
d600222c:	27380001 	addiu	t8,t9,1
d6002230:	24100001 	li	s0,1
d6002234:	3c0fb022 	lui	t7,0xb022
d6002238:	03107004 	sllv	t6,s0,t8
d600223c:	35ed0008 	ori	t5,t7,0x8
d6002240:	adae0000 	sw	t6,0(t5)
d6002244:	8e3074e0 	lw	s0,29920(s1)
d6002248:	0d801303 	jal	d6004c0c <get_dma_chan>
d600224c:	02002021 	move	a0,s0
d6002250:	50400012 	beqzl	v0,d600229c <vi_dma_exit+0x104>
d6002254:	8e3074e0 	lw	s0,29920(s1)
d6002258:	417f6000 	di	ra
d600225c:	000000c0 	ehb
d6002260:	3c0ab022 	lui	t2,0xb022
d6002264:	00104840 	sll	t1,s0,0x1
d6002268:	35450004 	ori	a1,t2,0x4
d600226c:	25280001 	addiu	t0,t1,1
d6002270:	24070001 	li	a3,1
d6002274:	8ca30000 	lw	v1,0(a1)
d6002278:	01071004 	sllv	v0,a3,t0
d600227c:	00023027 	nor	a2,zero,v0
d6002280:	00662024 	and	a0,v1,a2
d6002284:	aca40000 	sw	a0,0(a1)
d6002288:	40016000 	mfc0	at,c0_status
d600228c:	7fe10004 	ins	at,ra,0x0,0x1
d6002290:	40816000 	mtc0	at,c0_status
d6002294:	000000c0 	ehb
d6002298:	8e3074e0 	lw	s0,29920(s1)
d600229c:	0d801303 	jal	d6004c0c <get_dma_chan>
d60022a0:	02002021 	move	a0,s0
d60022a4:	10400011 	beqz	v0,d60022ec <vi_dma_exit+0x154>
d60022a8:	8fbf0018 	lw	ra,24(sp)
d60022ac:	41716000 	di	s1
d60022b0:	000000c0 	ehb
d60022b4:	3c19b022 	lui	t9,0xb022
d60022b8:	372b0004 	ori	t3,t9,0x4
d60022bc:	0010c040 	sll	t8,s0,0x1
d60022c0:	24100001 	li	s0,1
d60022c4:	8d6d0000 	lw	t5,0(t3)
d60022c8:	03107804 	sllv	t7,s0,t8
d60022cc:	000f7027 	nor	t6,zero,t7
d60022d0:	01ae6024 	and	t4,t5,t6
d60022d4:	ad6c0000 	sw	t4,0(t3)
d60022d8:	40016000 	mfc0	at,c0_status
d60022dc:	7e210004 	ins	at,s1,0x0,0x1
d60022e0:	40816000 	mtc0	at,c0_status
d60022e4:	000000c0 	ehb
d60022e8:	8fbf0018 	lw	ra,24(sp)
d60022ec:	8fb10014 	lw	s1,20(sp)
d60022f0:	8fb00010 	lw	s0,16(sp)
d60022f4:	00001021 	move	v0,zero
d60022f8:	03e00008 	jr	ra
d60022fc:	27bd0020 	addiu	sp,sp,32

d6002300 <vi_dma_start>:
d6002300:	27bdffe8 	addiu	sp,sp,-24
d6002304:	afbf0010 	sw	ra,16(sp)
d6002308:	3c02d600 	lui	v0,0xd600
d600230c:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002310:	8c4474e0 	lw	a0,29920(v0)
d6002314:	10400003 	beqz	v0,d6002324 <vi_dma_start+0x24>
d6002318:	24040001 	li	a0,1
d600231c:	8c430004 	lw	v1,4(v0)
d6002320:	ac640014 	sw	a0,20(v1)
d6002324:	8fbf0010 	lw	ra,16(sp)
d6002328:	00001021 	move	v0,zero
d600232c:	03e00008 	jr	ra
d6002330:	27bd0018 	addiu	sp,sp,24

d6002334 <vi_dma_stop>:
d6002334:	27bdffe8 	addiu	sp,sp,-24
d6002338:	afbf0010 	sw	ra,16(sp)
d600233c:	3c02d600 	lui	v0,0xd600
d6002340:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002344:	8c4474e0 	lw	a0,29920(v0)
d6002348:	1040000d 	beqz	v0,d6002380 <vi_dma_stop+0x4c>
d600234c:	8fbf0010 	lw	ra,16(sp)
d6002350:	41646000 	di	a0
d6002354:	000000c0 	ehb
d6002358:	8c450004 	lw	a1,4(v0)
d600235c:	2403fffe 	li	v1,-2
d6002360:	8ca70014 	lw	a3,20(a1)
d6002364:	00e33024 	and	a2,a3,v1
d6002368:	aca60014 	sw	a2,20(a1)
d600236c:	40016000 	mfc0	at,c0_status
d6002370:	7c810004 	ins	at,a0,0x0,0x1
d6002374:	40816000 	mtc0	at,c0_status
d6002378:	000000c0 	ehb
d600237c:	8fbf0010 	lw	ra,16(sp)
d6002380:	00001021 	move	v0,zero
d6002384:	03e00008 	jr	ra
d6002388:	27bd0018 	addiu	sp,sp,24

d600238c <vi_dma_set_dst>:
d600238c:	27bdffd8 	addiu	sp,sp,-40
d6002390:	afb10014 	sw	s1,20(sp)
d6002394:	afbf0020 	sw	ra,32(sp)
d6002398:	afb3001c 	sw	s3,28(sp)
d600239c:	afb20018 	sw	s2,24(sp)
d60023a0:	afb00010 	sw	s0,16(sp)
d60023a4:	10800033 	beqz	a0,d6002474 <vi_dma_set_dst+0xe8>
d60023a8:	00808821 	move	s1,a0
d60023ac:	3c13d600 	lui	s3,0xd600
d60023b0:	8e6474e0 	lw	a0,29920(s3)
d60023b4:	267274e0 	addiu	s2,s3,29920
d60023b8:	8e430008 	lw	v1,8(s2)
d60023bc:	2486fffc 	addiu	a2,a0,-4
d60023c0:	2cc20002 	sltiu	v0,a2,2
d60023c4:	14400023 	bnez	v0,d6002454 <vi_dma_set_dst+0xc8>
d60023c8:	00718021 	addu	s0,v1,s1
d60023cc:	8e49000c 	lw	t1,12(s2)
d60023d0:	248afffc 	addiu	t2,a0,-4
d60023d4:	2d480002 	sltiu	t0,t2,2
d60023d8:	15000016 	bnez	t0,d6002434 <vi_dma_set_dst+0xa8>
d60023dc:	01318021 	addu	s0,t1,s1
d60023e0:	8e4d0010 	lw	t5,16(s2)
d60023e4:	248efffc 	addiu	t6,a0,-4
d60023e8:	2dcc0002 	sltiu	t4,t6,2
d60023ec:	15800009 	bnez	t4,d6002414 <vi_dma_set_dst+0x88>
d60023f0:	01b18021 	addu	s0,t5,s1
d60023f4:	00001021 	move	v0,zero
d60023f8:	8fbf0020 	lw	ra,32(sp)
d60023fc:	8fb3001c 	lw	s3,28(sp)
d6002400:	8fb20018 	lw	s2,24(sp)
d6002404:	8fb10014 	lw	s1,20(sp)
d6002408:	8fb00010 	lw	s0,16(sp)
d600240c:	03e00008 	jr	ra
d6002410:	27bd0028 	addiu	sp,sp,40
d6002414:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002418:	00000000 	nop
d600241c:	5040fff6 	beqzl	v0,d60023f8 <vi_dma_set_dst+0x6c>
d6002420:	00001021 	move	v0,zero
d6002424:	8c4f0004 	lw	t7,4(v0)
d6002428:	adf0001c 	sw	s0,28(t7)
d600242c:	1000fff2 	b	d60023f8 <vi_dma_set_dst+0x6c>
d6002430:	00001021 	move	v0,zero
d6002434:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002438:	00000000 	nop
d600243c:	5040ffe8 	beqzl	v0,d60023e0 <vi_dma_set_dst+0x54>
d6002440:	8e6474e0 	lw	a0,29920(s3)
d6002444:	8c4b0004 	lw	t3,4(v0)
d6002448:	ad700018 	sw	s0,24(t3)
d600244c:	1000ffe4 	b	d60023e0 <vi_dma_set_dst+0x54>
d6002450:	8e6474e0 	lw	a0,29920(s3)
d6002454:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002458:	00000000 	nop
d600245c:	5040ffdb 	beqzl	v0,d60023cc <vi_dma_set_dst+0x40>
d6002460:	8e6474e0 	lw	a0,29920(s3)
d6002464:	8c470004 	lw	a3,4(v0)
d6002468:	acf00008 	sw	s0,8(a3)
d600246c:	1000ffd7 	b	d60023cc <vi_dma_set_dst+0x40>
d6002470:	8e6474e0 	lw	a0,29920(s3)
d6002474:	3c04d600 	lui	a0,0xd600
d6002478:	3c05d600 	lui	a1,0xd600
d600247c:	24845774 	addiu	a0,a0,22388
d6002480:	24a5579c 	addiu	a1,a1,22428
d6002484:	0d8012ee 	jal	d6004bb8 <printf>
d6002488:	240600e0 	li	a2,224
d600248c:	1000ffda 	b	d60023f8 <vi_dma_set_dst+0x6c>
d6002490:	2402ffff 	li	v0,-1

d6002494 <vi_dma_set_src>:
d6002494:	3c051fff 	lui	a1,0x1fff
d6002498:	27bdffe8 	addiu	sp,sp,-24
d600249c:	34a2ffff 	ori	v0,a1,0xffff
d60024a0:	3c03d600 	lui	v1,0xd600
d60024a4:	afb00010 	sw	s0,16(sp)
d60024a8:	00828024 	and	s0,a0,v0
d60024ac:	8c6474e0 	lw	a0,29920(v1)
d60024b0:	afbf0014 	sw	ra,20(sp)
d60024b4:	0d801303 	jal	d6004c0c <get_dma_chan>
d60024b8:	00000000 	nop
d60024bc:	10400004 	beqz	v0,d60024d0 <vi_dma_set_src+0x3c>
d60024c0:	8fbf0014 	lw	ra,20(sp)
d60024c4:	8c440004 	lw	a0,4(v0)
d60024c8:	ac900004 	sw	s0,4(a0)
d60024cc:	8fbf0014 	lw	ra,20(sp)
d60024d0:	8fb00010 	lw	s0,16(sp)
d60024d4:	00001021 	move	v0,zero
d60024d8:	03e00008 	jr	ra
d60024dc:	27bd0018 	addiu	sp,sp,24

d60024e0 <vi_dma_set_reload_mode>:
d60024e0:	27bdffe0 	addiu	sp,sp,-32
d60024e4:	afb10014 	sw	s1,20(sp)
d60024e8:	afbf0018 	sw	ra,24(sp)
d60024ec:	afb00010 	sw	s0,16(sp)
d60024f0:	1480000c 	bnez	a0,d6002524 <vi_dma_set_reload_mode+0x44>
d60024f4:	3c11d600 	lui	s1,0xd600
d60024f8:	0d801303 	jal	d6004c0c <get_dma_chan>
d60024fc:	8e2474e0 	lw	a0,29920(s1)
d6002500:	8e2474e0 	lw	a0,29920(s1)
d6002504:	10400003 	beqz	v0,d6002514 <vi_dma_set_reload_mode+0x34>
d6002508:	00001821 	move	v1,zero
d600250c:	8c420004 	lw	v0,4(v0)
d6002510:	8c430000 	lw	v1,0(v0)
d6002514:	3c067fff 	lui	a2,0x7fff
d6002518:	34c5ffff 	ori	a1,a2,0xffff
d600251c:	1000000a 	b	d6002548 <vi_dma_set_reload_mode+0x68>
d6002520:	00658024 	and	s0,v1,a1
d6002524:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002528:	8e2474e0 	lw	a0,29920(s1)
d600252c:	8e2474e0 	lw	a0,29920(s1)
d6002530:	10400003 	beqz	v0,d6002540 <vi_dma_set_reload_mode+0x60>
d6002534:	00001821 	move	v1,zero
d6002538:	8c470004 	lw	a3,4(v0)
d600253c:	8ce30000 	lw	v1,0(a3)
d6002540:	3c088000 	lui	t0,0x8000
d6002544:	00688025 	or	s0,v1,t0
d6002548:	0d801303 	jal	d6004c0c <get_dma_chan>
d600254c:	00000000 	nop
d6002550:	10400004 	beqz	v0,d6002564 <vi_dma_set_reload_mode+0x84>
d6002554:	8fbf0018 	lw	ra,24(sp)
d6002558:	8c430004 	lw	v1,4(v0)
d600255c:	ac700000 	sw	s0,0(v1)
d6002560:	8fbf0018 	lw	ra,24(sp)
d6002564:	8fb10014 	lw	s1,20(sp)
d6002568:	8fb00010 	lw	s0,16(sp)
d600256c:	00001021 	move	v0,zero
d6002570:	03e00008 	jr	ra
d6002574:	27bd0020 	addiu	sp,sp,32

d6002578 <vi_dma_set_param>:
d6002578:	3c09d600 	lui	t1,0xd600
d600257c:	27bdffe0 	addiu	sp,sp,-32
d6002580:	252674e0 	addiu	a2,t1,29920
d6002584:	00804021 	move	t0,a0
d6002588:	3c030312 	lui	v1,0x312
d600258c:	00052042 	srl	a0,a1,0x1
d6002590:	24020008 	li	v0,8
d6002594:	afb00018 	sw	s0,24(sp)
d6002598:	afbf001c 	sw	ra,28(sp)
d600259c:	00a03821 	move	a3,a1
d60025a0:	acc4000c 	sw	a0,12(a2)
d60025a4:	34700558 	ori	s0,v1,0x558
d60025a8:	11020022 	beq	t0,v0,d6002634 <vi_dma_set_param+0xbc>
d60025ac:	acc00008 	sw	zero,8(a2)
d60025b0:	2d050009 	sltiu	a1,t0,9
d60025b4:	14a00012 	bnez	a1,d6002600 <vi_dma_set_param+0x88>
d60025b8:	240a0002 	li	t2,2
d60025bc:	240b0040 	li	t3,64
d60025c0:	110b0028 	beq	t0,t3,d6002664 <vi_dma_set_param+0xec>
d60025c4:	000720c2 	srl	a0,a3,0x3
d60025c8:	3c10d600 	lui	s0,0xd600
d60025cc:	3c09d600 	lui	t1,0xd600
d60025d0:	3c06d600 	lui	a2,0xd600
d60025d4:	260457a8 	addiu	a0,s0,22440
d60025d8:	24c74e14 	addiu	a3,a2,19988
d60025dc:	2525579c 	addiu	a1,t1,22428
d60025e0:	2406014c 	li	a2,332
d60025e4:	0d8012ee 	jal	d6004bb8 <printf>
d60025e8:	afa80010 	sw	t0,16(sp)
d60025ec:	8fbf001c 	lw	ra,28(sp)
d60025f0:	8fb00018 	lw	s0,24(sp)
d60025f4:	2402ffff 	li	v0,-1
d60025f8:	03e00008 	jr	ra
d60025fc:	27bd0020 	addiu	sp,sp,32
d6002600:	550afff2 	bnel	t0,t2,d60025cc <vi_dma_set_param+0x54>
d6002604:	3c10d600 	lui	s0,0xd600
d6002608:	00077082 	srl	t6,a3,0x2
d600260c:	0007c0c2 	srl	t8,a3,0x3
d6002610:	00187880 	sll	t7,t8,0x2
d6002614:	000e6840 	sll	t5,t6,0x1
d6002618:	3c0c1000 	lui	t4,0x1000
d600261c:	01f83821 	addu	a3,t7,t8
d6002620:	01ae4021 	addu	t0,t5,t6
d6002624:	020c8025 	or	s0,s0,t4
d6002628:	acc80004 	sw	t0,4(a2)
d600262c:	10000002 	b	d6002638 <vi_dma_set_param+0xc0>
d6002630:	acc70010 	sw	a3,16(a2)
d6002634:	acc50004 	sw	a1,4(a2)
d6002638:	0d801303 	jal	d6004c0c <get_dma_chan>
d600263c:	8d2474e0 	lw	a0,29920(t1)
d6002640:	10400004 	beqz	v0,d6002654 <vi_dma_set_param+0xdc>
d6002644:	8fbf001c 	lw	ra,28(sp)
d6002648:	8c450004 	lw	a1,4(v0)
d600264c:	acb00000 	sw	s0,0(a1)
d6002650:	8fbf001c 	lw	ra,28(sp)
d6002654:	8fb00018 	lw	s0,24(sp)
d6002658:	00001021 	move	v0,zero
d600265c:	03e00008 	jr	ra
d6002660:	27bd0020 	addiu	sp,sp,32
d6002664:	00041840 	sll	v1,a0,0x1
d6002668:	0064f821 	addu	ra,v1,a0
d600266c:	3c023000 	lui	v0,0x3000
d6002670:	001fc840 	sll	t9,ra,0x1
d6002674:	02028025 	or	s0,s0,v0
d6002678:	acc70004 	sw	a3,4(a2)
d600267c:	1000ffee 	b	d6002638 <vi_dma_set_param+0xc0>
d6002680:	acd90010 	sw	t9,16(a2)

d6002684 <vi_dma_set_YUVmode>:
d6002684:	27bdffe0 	addiu	sp,sp,-32
d6002688:	afb10014 	sw	s1,20(sp)
d600268c:	2c861000 	sltiu	a2,a0,4096
d6002690:	00a08821 	move	s1,a1
d6002694:	2ca51000 	sltiu	a1,a1,4096
d6002698:	38a20001 	xori	v0,a1,0x1
d600269c:	afb00010 	sw	s0,16(sp)
d60026a0:	00808021 	move	s0,a0
d60026a4:	38c40001 	xori	a0,a2,0x1
d60026a8:	00821825 	or	v1,a0,v0
d60026ac:	afbf0018 	sw	ra,24(sp)
d60026b0:	3207001f 	andi	a3,s0,0x1f
d60026b4:	14600013 	bnez	v1,d6002704 <vi_dma_set_YUVmode+0x80>
d60026b8:	2402ffff 	li	v0,-1
d60026bc:	3c09d600 	lui	t1,0xd600
d60026c0:	3c08d600 	lui	t0,0xd600
d60026c4:	25245774 	addiu	a0,t1,22388
d60026c8:	2505579c 	addiu	a1,t0,22428
d60026cc:	14e0001a 	bnez	a3,d6002738 <vi_dma_set_YUVmode+0xb4>
d60026d0:	24060167 	li	a2,359
d60026d4:	3c18d600 	lui	t8,0xd600
d60026d8:	8f0f74e0 	lw	t7,29920(t8)
d60026dc:	00117300 	sll	t6,s1,0xc
d60026e0:	25edfffc 	addiu	t5,t7,-4
d60026e4:	3c0c00ff 	lui	t4,0xff
d60026e8:	01d05825 	or	t3,t6,s0
d60026ec:	358affff 	ori	t2,t4,0xffff
d60026f0:	2da70002 	sltiu	a3,t5,2
d60026f4:	01e02021 	move	a0,t7
d60026f8:	14e00007 	bnez	a3,d6002718 <vi_dma_set_YUVmode+0x94>
d60026fc:	016a8024 	and	s0,t3,t2
d6002700:	00001021 	move	v0,zero
d6002704:	8fbf0018 	lw	ra,24(sp)
d6002708:	8fb10014 	lw	s1,20(sp)
d600270c:	8fb00010 	lw	s0,16(sp)
d6002710:	03e00008 	jr	ra
d6002714:	27bd0020 	addiu	sp,sp,32
d6002718:	0d801303 	jal	d6004c0c <get_dma_chan>
d600271c:	00000000 	nop
d6002720:	5040fff8 	beqzl	v0,d6002704 <vi_dma_set_YUVmode+0x80>
d6002724:	00001021 	move	v0,zero
d6002728:	8c510004 	lw	s1,4(v0)
d600272c:	ae300020 	sw	s0,32(s1)
d6002730:	1000fff4 	b	d6002704 <vi_dma_set_YUVmode+0x80>
d6002734:	00001021 	move	v0,zero
d6002738:	0d8012ee 	jal	d6004bb8 <printf>
d600273c:	00000000 	nop
d6002740:	1000ffe5 	b	d60026d8 <vi_dma_set_YUVmode+0x54>
d6002744:	3c18d600 	lui	t8,0xd600

d6002748 <vi_dma_wait>:
d6002748:	27bdffe0 	addiu	sp,sp,-32
d600274c:	afb10014 	sw	s1,20(sp)
d6002750:	afb00010 	sw	s0,16(sp)
d6002754:	afbf0018 	sw	ra,24(sp)
d6002758:	00808021 	move	s0,a0
d600275c:	00008821 	move	s1,zero
d6002760:	2e2203e8 	sltiu	v0,s1,1000
d6002764:	24040001 	li	a0,1
d6002768:	12000018 	beqz	s0,d60027cc <vi_dma_wait+0x84>
d600276c:	26310001 	addiu	s1,s1,1
d6002770:	14400012 	bnez	v0,d60027bc <vi_dma_wait+0x74>
d6002774:	00000000 	nop
d6002778:	2610ffff 	addiu	s0,s0,-1
d600277c:	00008821 	move	s1,zero
d6002780:	3c02d600 	lui	v0,0xd600
d6002784:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002788:	8c4474e0 	lw	a0,29920(v0)
d600278c:	5040fff5 	beqzl	v0,d6002764 <vi_dma_wait+0x1c>
d6002790:	2e2203e8 	sltiu	v0,s1,1000
d6002794:	8c430004 	lw	v1,4(v0)
d6002798:	8c660014 	lw	a2,20(v1)
d600279c:	30c20001 	andi	v0,a2,0x1
d60027a0:	5440fff0 	bnezl	v0,d6002764 <vi_dma_wait+0x1c>
d60027a4:	2e2203e8 	sltiu	v0,s1,1000
d60027a8:	8fbf0018 	lw	ra,24(sp)
d60027ac:	8fb10014 	lw	s1,20(sp)
d60027b0:	8fb00010 	lw	s0,16(sp)
d60027b4:	03e00008 	jr	ra
d60027b8:	27bd0020 	addiu	sp,sp,32
d60027bc:	0d8012f4 	jal	d6004bd0 <udelay>
d60027c0:	00000000 	nop
d60027c4:	1000ffef 	b	d6002784 <vi_dma_wait+0x3c>
d60027c8:	3c02d600 	lui	v0,0xd600
d60027cc:	3c04d600 	lui	a0,0xd600
d60027d0:	3c05d600 	lui	a1,0xd600
d60027d4:	3c07d600 	lui	a3,0xd600
d60027d8:	248457f0 	addiu	a0,a0,22512
d60027dc:	24a5579c 	addiu	a1,a1,22428
d60027e0:	24e74e28 	addiu	a3,a3,20008
d60027e4:	0d8012ee 	jal	d6004bb8 <printf>
d60027e8:	24060185 	li	a2,389
d60027ec:	8fbf0018 	lw	ra,24(sp)
d60027f0:	8fb10014 	lw	s1,20(sp)
d60027f4:	8fb00010 	lw	s0,16(sp)
d60027f8:	2402ffff 	li	v0,-1
d60027fc:	03e00008 	jr	ra
d6002800:	27bd0020 	addiu	sp,sp,32

d6002804 <vi_read>:
d6002804:	03e00008 	jr	ra
d6002808:	00001021 	move	v0,zero

d600280c <vi_write>:
d600280c:	03e00008 	jr	ra
d6002810:	00001021 	move	v0,zero

d6002814 <vi_ioctl>:
d6002814:	00c02021 	move	a0,a2
d6002818:	09800c62 	j	d6003188 <vi_ioctl_inner>
d600281c:	00e02821 	move	a1,a3

d6002820 <vi_open>:
d6002820:	09800a9c 	j	d6002a70 <vi_open_inner>
d6002824:	00000000 	nop

d6002828 <vi_close>:
d6002828:	09800b66 	j	d6002d98 <vi_release_inner>
d600282c:	00000000 	nop

d6002830 <init_module>:
d6002830:	27bdffe0 	addiu	sp,sp,-32
d6002834:	afb00018 	sw	s0,24(sp)
d6002838:	afbf001c 	sw	ra,28(sp)
d600283c:	0d800a55 	jal	d6002954 <vi_get_gpio_config>
d6002840:	3c10d600 	lui	s0,0xd600
d6002844:	0d800748 	jal	d6001d20 <vi_bt_con_init>
d6002848:	00000000 	nop
d600284c:	0d800000 	jal	d6000000 <vi_ext_mod_work_on>
d6002850:	00000000 	nop
d6002854:	0d8000e5 	jal	d6000394 <vi_ext_mod_enter_standby>
d6002858:	00000000 	nop
d600285c:	0d80076c 	jal	d6001db0 <vi_bt_con_exit>
d6002860:	00000000 	nop
d6002864:	0d80130c 	jal	d6004c30 <driver_register>
d6002868:	260472cc 	addiu	a0,s0,29388
d600286c:	3c07d600 	lui	a3,0xd600
d6002870:	3c04d600 	lui	a0,0xd600
d6002874:	3c05d600 	lui	a1,0xd600
d6002878:	24e74e34 	addiu	a3,a3,20020
d600287c:	24845828 	addiu	a0,a0,22568
d6002880:	24a5585c 	addiu	a1,a1,22620
d6002884:	0440001d 	bltz	v0,d60028fc <init_module+0xcc>
d6002888:	2406011a 	li	a2,282
d600288c:	3c0ad600 	lui	t2,0xd600
d6002890:	3c09d600 	lui	t1,0xd600
d6002894:	240400f8 	li	a0,248
d6002898:	25455868 	addiu	a1,t2,22632
d600289c:	0d801306 	jal	d6004c18 <register_chrdev>
d60028a0:	252672ec 	addiu	a2,t1,29420
d60028a4:	00408021 	move	s0,v0
d60028a8:	3c06d600 	lui	a2,0xd600
d60028ac:	3c08d600 	lui	t0,0xd600
d60028b0:	3c03d600 	lui	v1,0xd600
d60028b4:	24c5585c 	addiu	a1,a2,22620
d60028b8:	25045874 	addiu	a0,t0,22644
d60028bc:	24674e34 	addiu	a3,v1,20020
d60028c0:	24060120 	li	a2,288
d60028c4:	06000005 	bltz	s0,d60028dc <init_module+0xac>
d60028c8:	00001021 	move	v0,zero
d60028cc:	8fbf001c 	lw	ra,28(sp)
d60028d0:	8fb00018 	lw	s0,24(sp)
d60028d4:	03e00008 	jr	ra
d60028d8:	27bd0020 	addiu	sp,sp,32
d60028dc:	240b00f8 	li	t3,248
d60028e0:	0d8012ee 	jal	d6004bb8 <printf>
d60028e4:	afab0010 	sw	t3,16(sp)
d60028e8:	02001021 	move	v0,s0
d60028ec:	8fbf001c 	lw	ra,28(sp)
d60028f0:	8fb00018 	lw	s0,24(sp)
d60028f4:	03e00008 	jr	ra
d60028f8:	27bd0020 	addiu	sp,sp,32
d60028fc:	8e0272cc 	lw	v0,29388(s0)
d6002900:	0d8012ee 	jal	d6004bb8 <printf>
d6002904:	afa20010 	sw	v0,16(sp)
d6002908:	1000ffe1 	b	d6002890 <init_module+0x60>
d600290c:	3c0ad600 	lui	t2,0xd600

d6002910 <cleanup_module>:
d6002910:	3c04d600 	lui	a0,0xd600
d6002914:	27bdffe8 	addiu	sp,sp,-24
d6002918:	afbf0010 	sw	ra,16(sp)
d600291c:	0d80130f 	jal	d6004c3c <driver_unregister>
d6002920:	248472cc 	addiu	a0,a0,29388
d6002924:	3c05d600 	lui	a1,0xd600
d6002928:	8fbf0010 	lw	ra,16(sp)
d600292c:	24a55868 	addiu	a1,a1,22632
d6002930:	240400f8 	li	a0,248
d6002934:	09801309 	j	d6004c24 <unregister_chrdev>
d6002938:	27bd0018 	addiu	sp,sp,24

d600293c <vi_suspend>:
d600293c:	03e00008 	jr	ra
d6002940:	00001021 	move	v0,zero

d6002944 <vi_resume>:
d6002944:	098000e5 	j	d6000394 <vi_ext_mod_enter_standby>
d6002948:	00000000 	nop

d600294c <vi_shutdown>:
d600294c:	03e00008 	jr	ra
d6002950:	00000000 	nop

d6002954 <vi_get_gpio_config>:
d6002954:	27bdffd8 	addiu	sp,sp,-40
d6002958:	3c02d600 	lui	v0,0xd600
d600295c:	244558b0 	addiu	a1,v0,22704
d6002960:	2404000a 	li	a0,10
d6002964:	afbf0020 	sw	ra,32(sp)
d6002968:	0d801321 	jal	d6004c84 <get_gpio>
d600296c:	27a60010 	addiu	a2,sp,16
d6002970:	3c05d600 	lui	a1,0xd600
d6002974:	24a558bc 	addiu	a1,a1,22716
d6002978:	2404000a 	li	a0,10
d600297c:	14400007 	bnez	v0,d600299c <vi_get_gpio_config+0x48>
d6002980:	27a60010 	addiu	a2,sp,16
d6002984:	83a80014 	lb	t0,20(sp)
d6002988:	8fa70010 	lw	a3,16(sp)
d600298c:	3c09d600 	lui	t1,0xd600
d6002990:	3c03d600 	lui	v1,0xd600
d6002994:	ad2773c0 	sw	a3,29632(t1)
d6002998:	ac687314 	sw	t0,29460(v1)
d600299c:	0d801321 	jal	d6004c84 <get_gpio>
d60029a0:	00000000 	nop
d60029a4:	3c04d600 	lui	a0,0xd600
d60029a8:	248558c4 	addiu	a1,a0,22724
d60029ac:	27a60010 	addiu	a2,sp,16
d60029b0:	14400007 	bnez	v0,d60029d0 <vi_get_gpio_config+0x7c>
d60029b4:	2404000a 	li	a0,10
d60029b8:	83ab0014 	lb	t3,20(sp)
d60029bc:	8fad0010 	lw	t5,16(sp)
d60029c0:	3c0cd600 	lui	t4,0xd600
d60029c4:	3c0ad600 	lui	t2,0xd600
d60029c8:	ad8d73b8 	sw	t5,29624(t4)
d60029cc:	ad4b730c 	sw	t3,29452(t2)
d60029d0:	0d801321 	jal	d6004c84 <get_gpio>
d60029d4:	00000000 	nop
d60029d8:	14400007 	bnez	v0,d60029f8 <vi_get_gpio_config+0xa4>
d60029dc:	8fbf0020 	lw	ra,32(sp)
d60029e0:	83ae0014 	lb	t6,20(sp)
d60029e4:	8fb80010 	lw	t8,16(sp)
d60029e8:	3c0fd600 	lui	t7,0xd600
d60029ec:	3c06d600 	lui	a2,0xd600
d60029f0:	adf873bc 	sw	t8,29628(t7)
d60029f4:	acce7310 	sw	t6,29456(a2)
d60029f8:	03e00008 	jr	ra
d60029fc:	27bd0028 	addiu	sp,sp,40

d6002a00 <irq_handle_dma>:
d6002a00:	27bdffe8 	addiu	sp,sp,-24
d6002a04:	afbf0010 	sw	ra,16(sp)
d6002a08:	0d8007eb 	jal	d6001fac <vi_dma_is_irq>
d6002a0c:	00000000 	nop
d6002a10:	24030001 	li	v1,1
d6002a14:	10430005 	beq	v0,v1,d6002a2c <irq_handle_dma+0x2c>
d6002a18:	00002021 	move	a0,zero
d6002a1c:	8fbf0010 	lw	ra,16(sp)
d6002a20:	00801021 	move	v0,a0
d6002a24:	03e00008 	jr	ra
d6002a28:	27bd0018 	addiu	sp,sp,24
d6002a2c:	3c05d600 	lui	a1,0xd600
d6002a30:	24a273cc 	addiu	v0,a1,29644
d6002a34:	90440010 	lbu	a0,16(v0)
d6002a38:	14800006 	bnez	a0,d6002a54 <irq_handle_dma+0x54>
d6002a3c:	00000000 	nop
d6002a40:	24040001 	li	a0,1
d6002a44:	8fbf0010 	lw	ra,16(sp)
d6002a48:	00801021 	move	v0,a0
d6002a4c:	03e00008 	jr	ra
d6002a50:	27bd0018 	addiu	sp,sp,24
d6002a54:	0d801099 	jal	d6004264 <vi_mem_update_frame>
d6002a58:	00000000 	nop
d6002a5c:	3c06d600 	lui	a2,0xd600
d6002a60:	0d8008e3 	jal	d600238c <vi_dma_set_dst>
d6002a64:	8cc47570 	lw	a0,30064(a2)
d6002a68:	1000fff6 	b	d6002a44 <irq_handle_dma+0x44>
d6002a6c:	24040001 	li	a0,1

d6002a70 <vi_open_inner>:
d6002a70:	27bdffb8 	addiu	sp,sp,-72
d6002a74:	afb30034 	sw	s3,52(sp)
d6002a78:	afb20030 	sw	s2,48(sp)
d6002a7c:	afbf0040 	sw	ra,64(sp)
d6002a80:	afb5003c 	sw	s5,60(sp)
d6002a84:	afb40038 	sw	s4,56(sp)
d6002a88:	afb1002c 	sw	s1,44(sp)
d6002a8c:	afb00028 	sw	s0,40(sp)
d6002a90:	3c13d600 	lui	s3,0xd600
d6002a94:	8e6273c8 	lw	v0,29640(s3)
d6002a98:	1840000e 	blez	v0,d6002ad4 <vi_open_inner+0x64>
d6002a9c:	00009021 	move	s2,zero
d6002aa0:	24420001 	addiu	v0,v0,1
d6002aa4:	00002821 	move	a1,zero
d6002aa8:	ae6273c8 	sw	v0,29640(s3)
d6002aac:	8fbf0040 	lw	ra,64(sp)
d6002ab0:	8fb5003c 	lw	s5,60(sp)
d6002ab4:	8fb40038 	lw	s4,56(sp)
d6002ab8:	8fb30034 	lw	s3,52(sp)
d6002abc:	8fb20030 	lw	s2,48(sp)
d6002ac0:	8fb1002c 	lw	s1,44(sp)
d6002ac4:	8fb00028 	lw	s0,40(sp)
d6002ac8:	00a01021 	move	v0,a1
d6002acc:	03e00008 	jr	ra
d6002ad0:	27bd0048 	addiu	sp,sp,72
d6002ad4:	3c14d600 	lui	s4,0xd600
d6002ad8:	268573cc 	addiu	a1,s4,29644
d6002adc:	24020008 	li	v0,8
d6002ae0:	24040001 	li	a0,1
d6002ae4:	aca20008 	sw	v0,8(a1)
d6002ae8:	aca00020 	sw	zero,32(a1)
d6002aec:	a0a00010 	sb	zero,16(a1)
d6002af0:	aca0000c 	sw	zero,12(a1)
d6002af4:	aca00004 	sw	zero,4(a1)
d6002af8:	aca00014 	sw	zero,20(a1)
d6002afc:	aca00018 	sw	zero,24(a1)
d6002b00:	aca0001c 	sw	zero,28(a1)
d6002b04:	ae8073cc 	sw	zero,29644(s4)
d6002b08:	afa00018 	sw	zero,24(sp)
d6002b0c:	afa0001c 	sw	zero,28(sp)
d6002b10:	afa00020 	sw	zero,32(sp)
d6002b14:	0d8012e2 	jal	d6004b88 <os_sem_create>
d6002b18:	afa00024 	sw	zero,36(sp)
d6002b1c:	3c03d600 	lui	v1,0xd600
d6002b20:	10400063 	beqz	v0,d6002cb0 <vi_open_inner+0x240>
d6002b24:	ac6273f0 	sw	v0,29680(v1)
d6002b28:	0d800748 	jal	d6001d20 <vi_bt_con_init>
d6002b2c:	00000000 	nop
d6002b30:	04400061 	bltz	v0,d6002cb8 <vi_open_inner+0x248>
d6002b34:	00409021 	move	s2,v0
d6002b38:	3c0bd600 	lui	t3,0xd600
d6002b3c:	3c0ad600 	lui	t2,0xd600
d6002b40:	3c09d600 	lui	t1,0xd600
d6002b44:	257158cc 	addiu	s1,t3,22732
d6002b48:	255558f4 	addiu	s5,t2,22772
d6002b4c:	25304e54 	addiu	s0,t1,20052
d6002b50:	24060141 	li	a2,321
d6002b54:	02003821 	move	a3,s0
d6002b58:	02202021 	move	a0,s1
d6002b5c:	0d8012ee 	jal	d6004bb8 <printf>
d6002b60:	02a02821 	move	a1,s5
d6002b64:	0d8004d7 	jal	d600135c <vi_ext_mod_init>
d6002b68:	00000000 	nop
d6002b6c:	3c08d600 	lui	t0,0xd600
d6002b70:	25045900 	addiu	a0,t0,22784
d6002b74:	00402821 	move	a1,v0
d6002b78:	0d8012ee 	jal	d6004bb8 <printf>
d6002b7c:	00409021 	move	s2,v0
d6002b80:	02202021 	move	a0,s1
d6002b84:	02a02821 	move	a1,s5
d6002b88:	02003821 	move	a3,s0
d6002b8c:	0d8012ee 	jal	d6004bb8 <printf>
d6002b90:	24060144 	li	a2,324
d6002b94:	06400055 	bltz	s2,d6002cec <vi_open_inner+0x27c>
d6002b98:	3c0dd600 	lui	t5,0xd600
d6002b9c:	0d8001a5 	jal	d6000694 <vi_ext_mod_set_work_mode>
d6002ba0:	8e8473cc 	lw	a0,29644(s4)
d6002ba4:	0d80080d 	jal	d6002034 <vi_dma_init>
d6002ba8:	00000000 	nop
d6002bac:	0440005a 	bltz	v0,d6002d18 <vi_open_inner+0x2a8>
d6002bb0:	00409021 	move	s2,v0
d6002bb4:	3c19d600 	lui	t9,0xd600
d6002bb8:	27322a00 	addiu	s2,t9,10752
d6002bbc:	3c18d600 	lui	t8,0xd600
d6002bc0:	02402821 	move	a1,s2
d6002bc4:	27075868 	addiu	a3,t8,22632
d6002bc8:	2404000b 	li	a0,11
d6002bcc:	3c060400 	lui	a2,0x400
d6002bd0:	0d8012fd 	jal	d6004bf4 <request_irq>
d6002bd4:	afb20010 	sw	s2,16(sp)
d6002bd8:	0440005b 	bltz	v0,d6002d48 <vi_open_inner+0x2d8>
d6002bdc:	00409021 	move	s2,v0
d6002be0:	3c1fd600 	lui	ra,0xd600
d6002be4:	27e574c4 	addiu	a1,ra,29892
d6002be8:	0d800f44 	jal	d6003d10 <vi_mem_init>
d6002bec:	8e8473cc 	lw	a0,29644(s4)
d6002bf0:	0440005f 	bltz	v0,d6002d70 <vi_open_inner+0x300>
d6002bf4:	00409021 	move	s2,v0
d6002bf8:	3c02d600 	lui	v0,0xd600
d6002bfc:	2444594c 	addiu	a0,v0,22860
d6002c00:	0d801312 	jal	d6004c48 <kernel_sym>
d6002c04:	3c11d600 	lui	s1,0xd600
d6002c08:	3c10d600 	lui	s0,0xd600
d6002c0c:	26245960 	addiu	a0,s1,22880
d6002c10:	0d801312 	jal	d6004c48 <kernel_sym>
d6002c14:	ae0273f4 	sw	v0,29684(s0)
d6002c18:	3c07d600 	lui	a3,0xd600
d6002c1c:	24e45970 	addiu	a0,a3,22896
d6002c20:	3c11d600 	lui	s1,0xd600
d6002c24:	0d801312 	jal	d6004c48 <kernel_sym>
d6002c28:	ae2273f8 	sw	v0,29688(s1)
d6002c2c:	8e0773f4 	lw	a3,29684(s0)
d6002c30:	3c06d600 	lui	a2,0xd600
d6002c34:	2ce4b1e1 	sltiu	a0,a3,-19999
d6002c38:	38850001 	xori	a1,a0,0x1
d6002c3c:	10a00005 	beqz	a1,d6002c54 <vi_open_inner+0x1e4>
d6002c40:	acc273fc 	sw	v0,29692(a2)
d6002c44:	8e6a73c8 	lw	t2,29640(s3)
d6002c48:	00002821 	move	a1,zero
d6002c4c:	1000ff96 	b	d6002aa8 <vi_open_inner+0x38>
d6002c50:	25420001 	addiu	v0,t2,1
d6002c54:	3c09d600 	lui	t1,0xd600
d6002c58:	2530597c 	addiu	s0,t1,22908
d6002c5c:	3c08d600 	lui	t0,0xd600
d6002c60:	25053110 	addiu	a1,t0,12560
d6002c64:	2404000b 	li	a0,11
d6002c68:	00e0f809 	jalr	a3
d6002c6c:	02003021 	move	a2,s0
d6002c70:	1040fff4 	beqz	v0,d6002c44 <vi_open_inner+0x1d4>
d6002c74:	00409021 	move	s2,v0
d6002c78:	8e2373f8 	lw	v1,29688(s1)
d6002c7c:	2c6cb1e1 	sltiu	t4,v1,-19999
d6002c80:	398b0001 	xori	t3,t4,0x1
d6002c84:	15600004 	bnez	t3,d6002c98 <vi_open_inner+0x228>
d6002c88:	00000000 	nop
d6002c8c:	02002821 	move	a1,s0
d6002c90:	0060f809 	jalr	v1
d6002c94:	2404000b 	li	a0,11
d6002c98:	0d800866 	jal	d6002198 <vi_dma_exit>
d6002c9c:	00000000 	nop
d6002ca0:	0d80019d 	jal	d6000674 <vi_ext_mod_exit>
d6002ca4:	00000000 	nop
d6002ca8:	0d80076c 	jal	d6001db0 <vi_bt_con_exit>
d6002cac:	00000000 	nop
d6002cb0:	1000ff7e 	b	d6002aac <vi_open_inner+0x3c>
d6002cb4:	02402821 	move	a1,s2
d6002cb8:	3c06d600 	lui	a2,0xd600
d6002cbc:	3c04d600 	lui	a0,0xd600
d6002cc0:	3c07d600 	lui	a3,0xd600
d6002cc4:	24c558f4 	addiu	a1,a2,22772
d6002cc8:	24845980 	addiu	a0,a0,22912
d6002ccc:	24e74e44 	addiu	a3,a3,20036
d6002cd0:	2406013c 	li	a2,316
d6002cd4:	0d8012ee 	jal	d6004bb8 <printf>
d6002cd8:	afa20010 	sw	v0,16(sp)
d6002cdc:	0d80076c 	jal	d6001db0 <vi_bt_con_exit>
d6002ce0:	00000000 	nop
d6002ce4:	1000ff71 	b	d6002aac <vi_open_inner+0x3c>
d6002ce8:	02402821 	move	a1,s2
d6002cec:	3c0cd600 	lui	t4,0xd600
d6002cf0:	25a45910 	addiu	a0,t5,22800
d6002cf4:	02a02821 	move	a1,s5
d6002cf8:	25874e44 	addiu	a3,t4,20036
d6002cfc:	24060148 	li	a2,328
d6002d00:	0d8012ee 	jal	d6004bb8 <printf>
d6002d04:	afb20010 	sw	s2,16(sp)
d6002d08:	0d80019d 	jal	d6000674 <vi_ext_mod_exit>
d6002d0c:	00000000 	nop
d6002d10:	1000ffe5 	b	d6002ca8 <vi_open_inner+0x238>
d6002d14:	00000000 	nop
d6002d18:	3c0fd600 	lui	t7,0xd600
d6002d1c:	3c0ed600 	lui	t6,0xd600
d6002d20:	25e459bc 	addiu	a0,t7,22972
d6002d24:	02a02821 	move	a1,s5
d6002d28:	25c74e44 	addiu	a3,t6,20036
d6002d2c:	24060153 	li	a2,339
d6002d30:	0d8012ee 	jal	d6004bb8 <printf>
d6002d34:	afb20010 	sw	s2,16(sp)
d6002d38:	0d800866 	jal	d6002198 <vi_dma_exit>
d6002d3c:	00000000 	nop
d6002d40:	1000ffd7 	b	d6002ca0 <vi_open_inner+0x230>
d6002d44:	00000000 	nop
d6002d48:	3c14d600 	lui	s4,0xd600
d6002d4c:	3c13d600 	lui	s3,0xd600
d6002d50:	268459f4 	addiu	a0,s4,23028
d6002d54:	02a02821 	move	a1,s5
d6002d58:	26674e44 	addiu	a3,s3,20036
d6002d5c:	2406015c 	li	a2,348
d6002d60:	0d8012ee 	jal	d6004bb8 <printf>
d6002d64:	afb20010 	sw	s2,16(sp)
d6002d68:	1000fff3 	b	d6002d38 <vi_open_inner+0x2c8>
d6002d6c:	00000000 	nop
d6002d70:	3c03d600 	lui	v1,0xd600
d6002d74:	02a02821 	move	a1,s5
d6002d78:	3c15d600 	lui	s5,0xd600
d6002d7c:	24645a3c 	addiu	a0,v1,23100
d6002d80:	26a74e44 	addiu	a3,s5,20036
d6002d84:	24060164 	li	a2,356
d6002d88:	0d8012ee 	jal	d6004bb8 <printf>
d6002d8c:	afb20010 	sw	s2,16(sp)
d6002d90:	1000ffe9 	b	d6002d38 <vi_open_inner+0x2c8>
d6002d94:	00000000 	nop

d6002d98 <vi_release_inner>:
d6002d98:	27bdffe0 	addiu	sp,sp,-32
d6002d9c:	afbf001c 	sw	ra,28(sp)
d6002da0:	afb00018 	sw	s0,24(sp)
d6002da4:	3c03d600 	lui	v1,0xd600
d6002da8:	8c6273c8 	lw	v0,29640(v1)
d6002dac:	18400046 	blez	v0,d6002ec8 <vi_release_inner+0x130>
d6002db0:	2442ffff 	addiu	v0,v0,-1
d6002db4:	ac6273c8 	sw	v0,29640(v1)
d6002db8:	18400006 	blez	v0,d6002dd4 <vi_release_inner+0x3c>
d6002dbc:	00001821 	move	v1,zero
d6002dc0:	8fbf001c 	lw	ra,28(sp)
d6002dc4:	8fb00018 	lw	s0,24(sp)
d6002dc8:	00601021 	move	v0,v1
d6002dcc:	03e00008 	jr	ra
d6002dd0:	27bd0020 	addiu	sp,sp,32
d6002dd4:	3c03d600 	lui	v1,0xd600
d6002dd8:	8c6373f8 	lw	v1,29688(v1)
d6002ddc:	2c68b1e1 	sltiu	t0,v1,-19999
d6002de0:	39060001 	xori	a2,t0,0x1
d6002de4:	10c00025 	beqz	a2,d6002e7c <vi_release_inner+0xe4>
d6002de8:	3c09d600 	lui	t1,0xd600
d6002dec:	0d800866 	jal	d6002198 <vi_dma_exit>
d6002df0:	3c10d600 	lui	s0,0xd600
d6002df4:	3c0ad600 	lui	t2,0xd600
d6002df8:	2404000b 	li	a0,11
d6002dfc:	0d801300 	jal	d6004c00 <free_irq>
d6002e00:	25452a00 	addiu	a1,t2,10752
d6002e04:	0d800f0c 	jal	d6003c30 <vi_mem_exit>
d6002e08:	00000000 	nop
d6002e0c:	0d80019d 	jal	d6000674 <vi_ext_mod_exit>
d6002e10:	00000000 	nop
d6002e14:	0d80076c 	jal	d6001db0 <vi_bt_con_exit>
d6002e18:	00000000 	nop
d6002e1c:	8e0473f0 	lw	a0,29680(s0)
d6002e20:	14800006 	bnez	a0,d6002e3c <vi_release_inner+0xa4>
d6002e24:	00001821 	move	v1,zero
d6002e28:	8fbf001c 	lw	ra,28(sp)
d6002e2c:	8fb00018 	lw	s0,24(sp)
d6002e30:	00601021 	move	v0,v1
d6002e34:	03e00008 	jr	ra
d6002e38:	27bd0020 	addiu	sp,sp,32
d6002e3c:	00002821 	move	a1,zero
d6002e40:	0d8012e8 	jal	d6004ba0 <os_sem_pend>
d6002e44:	27a60010 	addiu	a2,sp,16
d6002e48:	93ab0010 	lbu	t3,16(sp)
d6002e4c:	15600017 	bnez	t3,d6002eac <vi_release_inner+0x114>
d6002e50:	3c0dd600 	lui	t5,0xd600
d6002e54:	8e0473f0 	lw	a0,29680(s0)
d6002e58:	24050001 	li	a1,1
d6002e5c:	0d8012e5 	jal	d6004b94 <os_sem_del>
d6002e60:	27a60010 	addiu	a2,sp,16
d6002e64:	93ae0010 	lbu	t6,16(sp)
d6002e68:	15c00009 	bnez	t6,d6002e90 <vi_release_inner+0xf8>
d6002e6c:	3c18d600 	lui	t8,0xd600
d6002e70:	ae0073f0 	sw	zero,29680(s0)
d6002e74:	1000ffec 	b	d6002e28 <vi_release_inner+0x90>
d6002e78:	00001821 	move	v1,zero
d6002e7c:	2525597c 	addiu	a1,t1,22908
d6002e80:	0060f809 	jalr	v1
d6002e84:	2404000b 	li	a0,11
d6002e88:	1000ffd8 	b	d6002dec <vi_release_inner+0x54>
d6002e8c:	00000000 	nop
d6002e90:	3c0fd600 	lui	t7,0xd600
d6002e94:	27045774 	addiu	a0,t8,22388
d6002e98:	25e558f4 	addiu	a1,t7,22772
d6002e9c:	0d8012ee 	jal	d6004bb8 <printf>
d6002ea0:	240601bd 	li	a2,445
d6002ea4:	1000fff3 	b	d6002e74 <vi_release_inner+0xdc>
d6002ea8:	ae0073f0 	sw	zero,29680(s0)
d6002eac:	3c0cd600 	lui	t4,0xd600
d6002eb0:	25a45774 	addiu	a0,t5,22388
d6002eb4:	258558f4 	addiu	a1,t4,22772
d6002eb8:	0d8012ee 	jal	d6004bb8 <printf>
d6002ebc:	240601bb 	li	a2,443
d6002ec0:	1000ffe5 	b	d6002e58 <vi_release_inner+0xc0>
d6002ec4:	8e0473f0 	lw	a0,29680(s0)
d6002ec8:	3c04d600 	lui	a0,0xd600
d6002ecc:	3c05d600 	lui	a1,0xd600
d6002ed0:	3c07d600 	lui	a3,0xd600
d6002ed4:	24845a74 	addiu	a0,a0,23156
d6002ed8:	24a558f4 	addiu	a1,a1,22772
d6002edc:	24e74e64 	addiu	a3,a3,20068
d6002ee0:	0d8012ee 	jal	d6004bb8 <printf>
d6002ee4:	2406019d 	li	a2,413
d6002ee8:	1000ffb5 	b	d6002dc0 <vi_release_inner+0x28>
d6002eec:	2403ffff 	li	v1,-1

d6002ef0 <_vi_capture_start>:
d6002ef0:	27bdffe0 	addiu	sp,sp,-32
d6002ef4:	afb20018 	sw	s2,24(sp)
d6002ef8:	afb10014 	sw	s1,20(sp)
d6002efc:	afbf001c 	sw	ra,28(sp)
d6002f00:	afb00010 	sw	s0,16(sp)
d6002f04:	3c11d600 	lui	s1,0xd600
d6002f08:	8e3074e0 	lw	s0,29920(s1)
d6002f0c:	00809021 	move	s2,a0
d6002f10:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002f14:	02002021 	move	a0,s0
d6002f18:	5040000e 	beqzl	v0,d6002f54 <_vi_capture_start+0x64>
d6002f1c:	8e3074e0 	lw	s0,29920(s1)
d6002f20:	41646000 	di	a0
d6002f24:	000000c0 	ehb
d6002f28:	3c05b022 	lui	a1,0xb022
d6002f2c:	8ca60000 	lw	a2,0(a1)
d6002f30:	3c070001 	lui	a3,0x1
d6002f34:	02071004 	sllv	v0,a3,s0
d6002f38:	00c21825 	or	v1,a2,v0
d6002f3c:	aca30000 	sw	v1,0(a1)
d6002f40:	40016000 	mfc0	at,c0_status
d6002f44:	7c810004 	ins	at,a0,0x0,0x1
d6002f48:	40816000 	mtc0	at,c0_status
d6002f4c:	000000c0 	ehb
d6002f50:	8e3074e0 	lw	s0,29920(s1)
d6002f54:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002f58:	02002021 	move	a0,s0
d6002f5c:	10400010 	beqz	v0,d6002fa0 <_vi_capture_start+0xb0>
d6002f60:	00000000 	nop
d6002f64:	41686000 	di	t0
d6002f68:	000000c0 	ehb
d6002f6c:	3c18b022 	lui	t8,0xb022
d6002f70:	37090004 	ori	t1,t8,0x4
d6002f74:	00107840 	sll	t7,s0,0x1
d6002f78:	240e0001 	li	t6,1
d6002f7c:	8d2b0000 	lw	t3,0(t1)
d6002f80:	01ee6804 	sllv	t5,t6,t7
d6002f84:	000d6027 	nor	t4,zero,t5
d6002f88:	016c5024 	and	t2,t3,t4
d6002f8c:	ad2a0000 	sw	t2,0(t1)
d6002f90:	40016000 	mfc0	at,c0_status
d6002f94:	7d010004 	ins	at,t0,0x0,0x1
d6002f98:	40816000 	mtc0	at,c0_status
d6002f9c:	000000c0 	ehb
d6002fa0:	0d80100d 	jal	d6004034 <vi_mem_reset_frame_status>
d6002fa4:	00000000 	nop
d6002fa8:	0d800777 	jal	d6001ddc <vi_bt_get_data_addr>
d6002fac:	00000000 	nop
d6002fb0:	0d800925 	jal	d6002494 <vi_dma_set_src>
d6002fb4:	00402021 	move	a0,v0
d6002fb8:	8e2474e0 	lw	a0,29920(s1)
d6002fbc:	263974e0 	addiu	t9,s1,29920
d6002fc0:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002fc4:	8f300004 	lw	s0,4(t9)
d6002fc8:	10400005 	beqz	v0,d6002fe0 <_vi_capture_start+0xf0>
d6002fcc:	3c0300ff 	lui	v1,0xff
d6002fd0:	8c5f0004 	lw	ra,4(v0)
d6002fd4:	3465ffff 	ori	a1,v1,0xffff
d6002fd8:	02052024 	and	a0,s0,a1
d6002fdc:	afe4000c 	sw	a0,12(ra)
d6002fe0:	8e3074e0 	lw	s0,29920(s1)
d6002fe4:	0d801303 	jal	d6004c0c <get_dma_chan>
d6002fe8:	02002021 	move	a0,s0
d6002fec:	10400006 	beqz	v0,d6003008 <_vi_capture_start+0x118>
d6002ff0:	00104040 	sll	t0,s0,0x1
d6002ff4:	24070001 	li	a3,1
d6002ff8:	3c02b022 	lui	v0,0xb022
d6002ffc:	01073004 	sllv	a2,a3,t0
d6003000:	34500008 	ori	s0,v0,0x8
d6003004:	ae060000 	sw	a2,0(s0)
d6003008:	8e3074e0 	lw	s0,29920(s1)
d600300c:	0d801303 	jal	d6004c0c <get_dma_chan>
d6003010:	02002021 	move	a0,s0
d6003014:	1040000f 	beqz	v0,d6003054 <_vi_capture_start+0x164>
d6003018:	00000000 	nop
d600301c:	41716000 	di	s1
d6003020:	000000c0 	ehb
d6003024:	3c0fb022 	lui	t7,0xb022
d6003028:	35e90004 	ori	t1,t7,0x4
d600302c:	8d2b0000 	lw	t3,0(t1)
d6003030:	00107040 	sll	t6,s0,0x1
d6003034:	240d0001 	li	t5,1
d6003038:	01cd6004 	sllv	t4,t5,t6
d600303c:	016c5025 	or	t2,t3,t4
d6003040:	ad2a0000 	sw	t2,0(t1)
d6003044:	40016000 	mfc0	at,c0_status
d6003048:	7e210004 	ins	at,s1,0x0,0x1
d600304c:	40816000 	mtc0	at,c0_status
d6003050:	000000c0 	ehb
d6003054:	16400016 	bnez	s2,d60030b0 <_vi_capture_start+0x1c0>
d6003058:	00000000 	nop
d600305c:	0d800938 	jal	d60024e0 <vi_dma_set_reload_mode>
d6003060:	00002021 	move	a0,zero
d6003064:	3c18d600 	lui	t8,0xd600
d6003068:	2710750c 	addiu	s0,t8,29964
d600306c:	0d8008e3 	jal	d600238c <vi_dma_set_dst>
d6003070:	8e040008 	lw	a0,8(s0)
d6003074:	0d8008c0 	jal	d6002300 <vi_dma_start>
d6003078:	00000000 	nop
d600307c:	3c04d600 	lui	a0,0xd600
d6003080:	249f73cc 	addiu	ra,a0,29644
d6003084:	a3f20010 	sb	s2,16(ra)
d6003088:	0d80077a 	jal	d6001de8 <vi_bt_con_capture_start>
d600308c:	00000000 	nop
d6003090:	16400016 	bnez	s2,d60030ec <_vi_capture_start+0x1fc>
d6003094:	8fbf001c 	lw	ra,28(sp)
d6003098:	8fb20018 	lw	s2,24(sp)
d600309c:	8fb10014 	lw	s1,20(sp)
d60030a0:	8fb00010 	lw	s0,16(sp)
d60030a4:	00001021 	move	v0,zero
d60030a8:	03e00008 	jr	ra
d60030ac:	27bd0020 	addiu	sp,sp,32
d60030b0:	0d800938 	jal	d60024e0 <vi_dma_set_reload_mode>
d60030b4:	24040001 	li	a0,1
d60030b8:	3c19d600 	lui	t9,0xd600
d60030bc:	2730750c 	addiu	s0,t9,29964
d60030c0:	0d8008e3 	jal	d600238c <vi_dma_set_dst>
d60030c4:	8e040068 	lw	a0,104(s0)
d60030c8:	0d8008c0 	jal	d6002300 <vi_dma_start>
d60030cc:	00000000 	nop
d60030d0:	3c04d600 	lui	a0,0xd600
d60030d4:	249f73cc 	addiu	ra,a0,29644
d60030d8:	a3f20010 	sb	s2,16(ra)
d60030dc:	0d80077a 	jal	d6001de8 <vi_bt_con_capture_start>
d60030e0:	00000000 	nop
d60030e4:	1240ffec 	beqz	s2,d6003098 <_vi_capture_start+0x1a8>
d60030e8:	8fbf001c 	lw	ra,28(sp)
d60030ec:	0d8008e3 	jal	d600238c <vi_dma_set_dst>
d60030f0:	8e040064 	lw	a0,100(s0)
d60030f4:	8fbf001c 	lw	ra,28(sp)
d60030f8:	8fb20018 	lw	s2,24(sp)
d60030fc:	8fb10014 	lw	s1,20(sp)
d6003100:	8fb00010 	lw	s0,16(sp)
d6003104:	00001021 	move	v0,zero
d6003108:	03e00008 	jr	ra
d600310c:	27bd0020 	addiu	sp,sp,32

d6003110 <_vi_clk_cb>:
d6003110:	8fa20010 	lw	v0,16(sp)
d6003114:	24030001 	li	v1,1
d6003118:	10430005 	beq	v0,v1,d6003130 <_vi_clk_cb+0x20>
d600311c:	00a02021 	move	a0,a1
d6003120:	50e30006 	beql	a3,v1,d600313c <_vi_clk_cb+0x2c>
d6003124:	8c980004 	lw	t8,4(a0)
d6003128:	03e00008 	jr	ra
d600312c:	00000000 	nop
d6003130:	14e0fffd 	bnez	a3,d6003128 <_vi_clk_cb+0x18>
d6003134:	00000000 	nop
d6003138:	8c980004 	lw	t8,4(a0)
d600313c:	8c990008 	lw	t9,8(a0)
d6003140:	8c8f000c 	lw	t7,12(a0)
d6003144:	73197002 	mul	t6,t8,t9
d6003148:	8c8d0000 	lw	t5,0(a0)
d600314c:	71cf6002 	mul	t4,t6,t7
d6003150:	240b03e8 	li	t3,1000
d6003154:	01ac001b 	divu	zero,t5,t4
d6003158:	018001f4 	teq	t4,zero,0x7
d600315c:	3c0851eb 	lui	t0,0x51eb
d6003160:	3506851f 	ori	a2,t0,0x851f
d6003164:	00005012 	mflo	t2
d6003168:	714b4802 	mul	t1,t2,t3
d600316c:	25270063 	addiu	a3,t1,99
d6003170:	00e60019 	multu	a3,a2
d6003174:	00002810 	mfhi	a1
d6003178:	00051942 	srl	v1,a1,0x5
d600317c:	2464000f 	addiu	a0,v1,15
d6003180:	098005a9 	j	d60016a4 <i2c_change_clk_div>
d6003184:	00042102 	srl	a0,a0,0x4

d6003188 <vi_ioctl_inner>:
d6003188:	27bdffb8 	addiu	sp,sp,-72
d600318c:	afb3003c 	sw	s3,60(sp)
d6003190:	afb20038 	sw	s2,56(sp)
d6003194:	afb10034 	sw	s1,52(sp)
d6003198:	afb00030 	sw	s0,48(sp)
d600319c:	afbf0044 	sw	ra,68(sp)
d60031a0:	afb40040 	sw	s4,64(sp)
d60031a4:	3c13d600 	lui	s3,0xd600
d60031a8:	00808021 	move	s0,a0
d60031ac:	8e6473f0 	lw	a0,29680(s3)
d60031b0:	00a09021 	move	s2,a1
d60031b4:	27a60028 	addiu	a2,sp,40
d60031b8:	0d8012e8 	jal	d6004ba0 <os_sem_pend>
d60031bc:	00002821 	move	a1,zero
d60031c0:	93a20028 	lbu	v0,40(sp)
d60031c4:	1440008a 	bnez	v0,d60033f0 <vi_ioctl_inner+0x268>
d60031c8:	00008821 	move	s1,zero
d60031cc:	3c07fffb 	lui	a3,0xfffb
d60031d0:	34e68cff 	ori	a2,a3,0x8cff
d60031d4:	02061021 	addu	v0,s0,a2
d60031d8:	2c430112 	sltiu	v1,v0,274
d60031dc:	1060006f 	beqz	v1,d600339c <vi_ioctl_inner+0x214>
d60031e0:	3c0cd600 	lui	t4,0xd600
d60031e4:	00025080 	sll	t2,v0,0x2
d60031e8:	258b4ee0 	addiu	t3,t4,20192
d60031ec:	014b4821 	addu	t1,t2,t3
d60031f0:	8d280000 	lw	t0,0(t1)
d60031f4:	01000008 	jr	t0
d60031f8:	00000000 	nop
d60031fc:	3c12d600 	lui	s2,0xd600
d6003200:	8e5074e0 	lw	s0,29920(s2)
d6003204:	24140001 	li	s4,1
d6003208:	0d801303 	jal	d6004c0c <get_dma_chan>
d600320c:	02002021 	move	a0,s0
d6003210:	5040000e 	beqzl	v0,d600324c <vi_ioctl_inner+0xc4>
d6003214:	8e5074e0 	lw	s0,29920(s2)
d6003218:	416c6000 	di	t4
d600321c:	000000c0 	ehb
d6003220:	3c0db022 	lui	t5,0xb022
d6003224:	8daf0000 	lw	t7,0(t5)
d6003228:	3c190001 	lui	t9,0x1
d600322c:	0219c004 	sllv	t8,t9,s0
d6003230:	01f87025 	or	t6,t7,t8
d6003234:	adae0000 	sw	t6,0(t5)
d6003238:	40016000 	mfc0	at,c0_status
d600323c:	7d810004 	ins	at,t4,0x0,0x1
d6003240:	40816000 	mtc0	at,c0_status
d6003244:	000000c0 	ehb
d6003248:	8e5074e0 	lw	s0,29920(s2)
d600324c:	0d801303 	jal	d6004c0c <get_dma_chan>
d6003250:	02002021 	move	a0,s0
d6003254:	1040000f 	beqz	v0,d6003294 <vi_ioctl_inner+0x10c>
d6003258:	00000000 	nop
d600325c:	417f6000 	di	ra
d6003260:	000000c0 	ehb
d6003264:	3c04b022 	lui	a0,0xb022
d6003268:	34860004 	ori	a2,a0,0x4
d600326c:	00103840 	sll	a3,s0,0x1
d6003270:	8cc50000 	lw	a1,0(a2)
d6003274:	00f44004 	sllv	t0,s4,a3
d6003278:	00081027 	nor	v0,zero,t0
d600327c:	00a28024 	and	s0,a1,v0
d6003280:	acd00000 	sw	s0,0(a2)
d6003284:	40016000 	mfc0	at,c0_status
d6003288:	7fe10004 	ins	at,ra,0x0,0x1
d600328c:	40816000 	mtc0	at,c0_status
d6003290:	000000c0 	ehb
d6003294:	0d800777 	jal	d6001ddc <vi_bt_get_data_addr>
d6003298:	00000000 	nop
d600329c:	0d800925 	jal	d6002494 <vi_dma_set_src>
d60032a0:	00402021 	move	a0,v0
d60032a4:	8e4474e0 	lw	a0,29920(s2)
d60032a8:	264374e0 	addiu	v1,s2,29920
d60032ac:	0d801303 	jal	d6004c0c <get_dma_chan>
d60032b0:	8c700004 	lw	s0,4(v1)
d60032b4:	10400005 	beqz	v0,d60032cc <vi_ioctl_inner+0x144>
d60032b8:	3c0c00ff 	lui	t4,0xff
d60032bc:	8c490004 	lw	t1,4(v0)
d60032c0:	358bffff 	ori	t3,t4,0xffff
d60032c4:	020b5024 	and	t2,s0,t3
d60032c8:	ad2a000c 	sw	t2,12(t1)
d60032cc:	8e5074e0 	lw	s0,29920(s2)
d60032d0:	0d801303 	jal	d6004c0c <get_dma_chan>
d60032d4:	02002021 	move	a0,s0
d60032d8:	10400005 	beqz	v0,d60032f0 <vi_ioctl_inner+0x168>
d60032dc:	0010c040 	sll	t8,s0,0x1
d60032e0:	3c0fb022 	lui	t7,0xb022
d60032e4:	03147004 	sllv	t6,s4,t8
d60032e8:	35ed0008 	ori	t5,t7,0x8
d60032ec:	adae0000 	sw	t6,0(t5)
d60032f0:	8e5074e0 	lw	s0,29920(s2)
d60032f4:	0d801303 	jal	d6004c0c <get_dma_chan>
d60032f8:	02002021 	move	a0,s0
d60032fc:	1040000e 	beqz	v0,d6003338 <vi_ioctl_inner+0x1b0>
d6003300:	00000000 	nop
d6003304:	41726000 	di	s2
d6003308:	000000c0 	ehb
d600330c:	3c02b022 	lui	v0,0xb022
d6003310:	34590004 	ori	t9,v0,0x4
d6003314:	8f260000 	lw	a2,0(t9)
d6003318:	00102840 	sll	a1,s0,0x1
d600331c:	00b48004 	sllv	s0,s4,a1
d6003320:	00d0f825 	or	ra,a2,s0
d6003324:	af3f0000 	sw	ra,0(t9)
d6003328:	40016000 	mfc0	at,c0_status
d600332c:	7e410004 	ins	at,s2,0x0,0x1
d6003330:	40816000 	mtc0	at,c0_status
d6003334:	000000c0 	ehb
d6003338:	0d800938 	jal	d60024e0 <vi_dma_set_reload_mode>
d600333c:	24040001 	li	a0,1
d6003340:	3c04d600 	lui	a0,0xd600
d6003344:	2492750c 	addiu	s2,a0,29964
d6003348:	0d8008e3 	jal	d600238c <vi_dma_set_dst>
d600334c:	8e440068 	lw	a0,104(s2)
d6003350:	0d8008c0 	jal	d6002300 <vi_dma_start>
d6003354:	00000000 	nop
d6003358:	3c07d600 	lui	a3,0xd600
d600335c:	24e873cc 	addiu	t0,a3,29644
d6003360:	0d80077a 	jal	d6001de8 <vi_bt_con_capture_start>
d6003364:	a1140010 	sb	s4,16(t0)
d6003368:	0d8008e3 	jal	d600238c <vi_dma_set_dst>
d600336c:	8e440064 	lw	a0,100(s2)
d6003370:	0d8012eb 	jal	d6004bac <os_sem_post>
d6003374:	8e6473f0 	lw	a0,29680(s3)
d6003378:	02201021 	move	v0,s1
d600337c:	8fbf0044 	lw	ra,68(sp)
d6003380:	8fb40040 	lw	s4,64(sp)
d6003384:	8fb3003c 	lw	s3,60(sp)
d6003388:	8fb20038 	lw	s2,56(sp)
d600338c:	8fb10034 	lw	s1,52(sp)
d6003390:	8fb00030 	lw	s0,48(sp)
d6003394:	03e00008 	jr	ra
d6003398:	27bd0048 	addiu	sp,sp,72
d600339c:	3c03d600 	lui	v1,0xd600
d60033a0:	3c14d600 	lui	s4,0xd600
d60033a4:	3c04d600 	lui	a0,0xd600
d60033a8:	26874e78 	addiu	a3,s4,20088
d60033ac:	24845abc 	addiu	a0,a0,23228
d60033b0:	246558f4 	addiu	a1,v1,22772
d60033b4:	240602f8 	li	a2,760
d60033b8:	0d8012ee 	jal	d6004bb8 <printf>
d60033bc:	afb00010 	sw	s0,16(sp)
d60033c0:	8e6473f0 	lw	a0,29680(s3)
d60033c4:	0d8012eb 	jal	d6004bac <os_sem_post>
d60033c8:	2411ffff 	li	s1,-1
d60033cc:	02201021 	move	v0,s1
d60033d0:	8fbf0044 	lw	ra,68(sp)
d60033d4:	8fb40040 	lw	s4,64(sp)
d60033d8:	8fb3003c 	lw	s3,60(sp)
d60033dc:	8fb20038 	lw	s2,56(sp)
d60033e0:	8fb10034 	lw	s1,52(sp)
d60033e4:	8fb00030 	lw	s0,48(sp)
d60033e8:	03e00008 	jr	ra
d60033ec:	27bd0048 	addiu	sp,sp,72
d60033f0:	3c04d600 	lui	a0,0xd600
d60033f4:	3c05d600 	lui	a1,0xd600
d60033f8:	24845774 	addiu	a0,a0,22388
d60033fc:	24a558f4 	addiu	a1,a1,22772
d6003400:	0d8012ee 	jal	d6004bb8 <printf>
d6003404:	240601fb 	li	a2,507
d6003408:	1000ff71 	b	d60031d0 <vi_ioctl_inner+0x48>
d600340c:	3c07fffb 	lui	a3,0xfffb
d6003410:	3c03d600 	lui	v1,0xd600
d6003414:	246773cc 	addiu	a3,v1,29644
d6003418:	8ce80020 	lw	t0,32(a3)
d600341c:	8ce40014 	lw	a0,20(a3)
d6003420:	8ce50018 	lw	a1,24(a3)
d6003424:	8ce6001c 	lw	a2,28(a3)
d6003428:	ae48000c 	sw	t0,12(s2)
d600342c:	ae440000 	sw	a0,0(s2)
d6003430:	ae450004 	sw	a1,4(s2)
d6003434:	1000ffce 	b	d6003370 <vi_ioctl_inner+0x1e8>
d6003438:	ae460008 	sw	a2,8(s2)
d600343c:	1240015b 	beqz	s2,d60039ac <vi_ioctl_inner+0x824>
d6003440:	3c11d600 	lui	s1,0xd600
d6003444:	8e440008 	lw	a0,8(s2)
d6003448:	0d8009a1 	jal	d6002684 <vi_dma_set_YUVmode>
d600344c:	8e45000c 	lw	a1,12(s2)
d6003450:	0440015d 	bltz	v0,d60039c8 <vi_ioctl_inner+0x840>
d6003454:	00408021 	move	s0,v0
d6003458:	8e490008 	lw	t1,8(s2)
d600345c:	8e4a000c 	lw	t2,12(s2)
d6003460:	3c03d600 	lui	v1,0xd600
d6003464:	712a4002 	mul	t0,t1,t2
d6003468:	8c677484 	lw	a3,29828(v1)
d600346c:	3c04d600 	lui	a0,0xd600
d6003470:	71073002 	mul	a2,t0,a3
d6003474:	249173cc 	addiu	s1,a0,29644
d6003478:	8e240008 	lw	a0,8(s1)
d600347c:	0d80095e 	jal	d6002578 <vi_dma_set_param>
d6003480:	000628c2 	srl	a1,a2,0x3
d6003484:	0440017f 	bltz	v0,d6003a84 <vi_ioctl_inner+0x8fc>
d6003488:	00408021 	move	s0,v0
d600348c:	8e420008 	lw	v0,8(s2)
d6003490:	8e450000 	lw	a1,0(s2)
d6003494:	00a2f821 	addu	ra,a1,v0
d6003498:	27e6ffff 	addiu	a2,ra,-1
d600349c:	0d80078a 	jal	d6001e28 <vi_bt_con_set_hsync>
d60034a0:	00402021 	move	a0,v0
d60034a4:	8e59000c 	lw	t9,12(s2)
d60034a8:	8e450004 	lw	a1,4(s2)
d60034ac:	03202021 	move	a0,t9
d60034b0:	00b9c021 	addu	t8,a1,t9
d60034b4:	0d8007a4 	jal	d6001e90 <vi_bt_con_set_vsync>
d60034b8:	2706ffff 	addiu	a2,t8,-1
d60034bc:	8e4d000c 	lw	t5,12(s2)
d60034c0:	8e540000 	lw	s4,0(s2)
d60034c4:	8e4f0004 	lw	t7,4(s2)
d60034c8:	8e4e0008 	lw	t6,8(s2)
d60034cc:	24100001 	li	s0,1
d60034d0:	ae30000c 	sw	s0,12(s1)
d60034d4:	ae340014 	sw	s4,20(s1)
d60034d8:	ae2f0018 	sw	t7,24(s1)
d60034dc:	ae2e001c 	sw	t6,28(s1)
d60034e0:	ae2d0020 	sw	t5,32(s1)
d60034e4:	00001021 	move	v0,zero
d60034e8:	00408821 	move	s1,v0
d60034ec:	0d8012eb 	jal	d6004bac <os_sem_post>
d60034f0:	8e6473f0 	lw	a0,29680(s3)
d60034f4:	02201021 	move	v0,s1
d60034f8:	8fbf0044 	lw	ra,68(sp)
d60034fc:	8fb40040 	lw	s4,64(sp)
d6003500:	8fb3003c 	lw	s3,60(sp)
d6003504:	8fb20038 	lw	s2,56(sp)
d6003508:	8fb10034 	lw	s1,52(sp)
d600350c:	8fb00030 	lw	s0,48(sp)
d6003510:	03e00008 	jr	ra
d6003514:	27bd0048 	addiu	sp,sp,72
d6003518:	0d8008cd 	jal	d6002334 <vi_dma_stop>
d600351c:	00000000 	nop
d6003520:	3c0bd600 	lui	t3,0xd600
d6003524:	257173cc 	addiu	s1,t3,29644
d6003528:	a2200010 	sb	zero,16(s1)
d600352c:	0d800782 	jal	d6001e08 <vi_bt_con_capture_stop>
d6003530:	3c12d600 	lui	s2,0xd600
d6003534:	00408821 	move	s1,v0
d6003538:	1000ff8d 	b	d6003370 <vi_ioctl_inner+0x1e8>
d600353c:	ae4073c4 	sw	zero,29636(s2)
d6003540:	3c10d600 	lui	s0,0xd600
d6003544:	8e0973c4 	lw	t1,29636(s0)
d6003548:	1520ff89 	bnez	t1,d6003370 <vi_ioctl_inner+0x1e8>
d600354c:	00000000 	nop
d6003550:	0d800bbc 	jal	d6002ef0 <_vi_capture_start>
d6003554:	24040001 	li	a0,1
d6003558:	00408821 	move	s1,v0
d600355c:	240a0001 	li	t2,1
d6003560:	1000ff83 	b	d6003370 <vi_ioctl_inner+0x1e8>
d6003564:	ae0a73c4 	sw	t2,29636(s0)
d6003568:	0d800466 	jal	d6001198 <vi_ext_mod_set_res>
d600356c:	02402021 	move	a0,s2
d6003570:	0440012b 	bltz	v0,d6003a20 <vi_ioctl_inner+0x898>
d6003574:	00408021 	move	s0,v0
d6003578:	3c02d600 	lui	v0,0xd600
d600357c:	24507448 	addiu	s0,v0,29768
d6003580:	8e040034 	lw	a0,52(s0)
d6003584:	0d8009a1 	jal	d6002684 <vi_dma_set_YUVmode>
d6003588:	8e050038 	lw	a1,56(s0)
d600358c:	04400131 	bltz	v0,d6003a54 <vi_ioctl_inner+0x8cc>
d6003590:	00408821 	move	s1,v0
d6003594:	8e0a0034 	lw	t2,52(s0)
d6003598:	8e0b0038 	lw	t3,56(s0)
d600359c:	8e07003c 	lw	a3,60(s0)
d60035a0:	714b4802 	mul	t1,t2,t3
d60035a4:	3c03d600 	lui	v1,0xd600
d60035a8:	70e94002 	mul	t0,a3,t1
d60035ac:	2471750c 	addiu	s1,v1,29964
d60035b0:	8e250058 	lw	a1,88(s1)
d60035b4:	8e26005c 	lw	a2,92(s1)
d60035b8:	8e270060 	lw	a3,96(s1)
d60035bc:	0d800ee1 	jal	d6003b84 <vi_mem_set_frame>
d60035c0:	000820c2 	srl	a0,t0,0x3
d60035c4:	04400138 	bltz	v0,d6003aa8 <vi_ioctl_inner+0x920>
d60035c8:	00408021 	move	s0,v0
d60035cc:	3c0fd600 	lui	t7,0xd600
d60035d0:	25f073cc 	addiu	s0,t7,29644
d60035d4:	8e250054 	lw	a1,84(s1)
d60035d8:	0d80095e 	jal	d6002578 <vi_dma_set_param>
d60035dc:	8e040008 	lw	a0,8(s0)
d60035e0:	0440015d 	bltz	v0,d6003b58 <vi_ioctl_inner+0x9d0>
d60035e4:	00408821 	move	s1,v0
d60035e8:	00001021 	move	v0,zero
d60035ec:	ae120004 	sw	s2,4(s0)
d60035f0:	ae000018 	sw	zero,24(s0)
d60035f4:	ae00000c 	sw	zero,12(s0)
d60035f8:	ae00001c 	sw	zero,28(s0)
d60035fc:	ae000020 	sw	zero,32(s0)
d6003600:	1000ffb9 	b	d60034e8 <vi_ioctl_inner+0x360>
d6003604:	ae000014 	sw	zero,20(s0)
d6003608:	0d8001c2 	jal	d6000708 <vi_ext_mod_set_f_rate>
d600360c:	02402021 	move	a0,s2
d6003610:	1000ffb6 	b	d60034ec <vi_ioctl_inner+0x364>
d6003614:	00408821 	move	s1,v0
d6003618:	3c19d600 	lui	t9,0xd600
d600361c:	8f237470 	lw	v1,29808(t9)
d6003620:	ae430000 	sw	v1,0(s2)
d6003624:	0d8012eb 	jal	d6004bac <os_sem_post>
d6003628:	8e6473f0 	lw	a0,29680(s3)
d600362c:	02201021 	move	v0,s1
d6003630:	8fbf0044 	lw	ra,68(sp)
d6003634:	8fb40040 	lw	s4,64(sp)
d6003638:	8fb3003c 	lw	s3,60(sp)
d600363c:	8fb20038 	lw	s2,56(sp)
d6003640:	8fb10034 	lw	s1,52(sp)
d6003644:	8fb00030 	lw	s0,48(sp)
d6003648:	03e00008 	jr	ra
d600364c:	27bd0048 	addiu	sp,sp,72
d6003650:	24040001 	li	a0,1
d6003654:	0d80117d 	jal	d60045f4 <vi_mem_get_frame>
d6003658:	27a50018 	addiu	a1,sp,24
d600365c:	1040000b 	beqz	v0,d600368c <vi_ioctl_inner+0x504>
d6003660:	00408821 	move	s1,v0
d6003664:	3c0ad600 	lui	t2,0xd600
d6003668:	254c74c4 	addiu	t4,t2,29892
d600366c:	3c0bd600 	lui	t3,0xd600
d6003670:	8d89000c 	lw	t1,12(t4)
d6003674:	8d74753c 	lw	s4,30012(t3)
d6003678:	8d4374c4 	lw	v1,29892(t2)
d600367c:	afa9001c 	sw	t1,28(sp)
d6003680:	afa30018 	sw	v1,24(sp)
d6003684:	afb40020 	sw	s4,32(sp)
d6003688:	afa00024 	sw	zero,36(sp)
d600368c:	8fae001c 	lw	t6,28(sp)
d6003690:	8fad0020 	lw	t5,32(sp)
d6003694:	8faf0024 	lw	t7,36(sp)
d6003698:	8fb80018 	lw	t8,24(sp)
d600369c:	ae4f000c 	sw	t7,12(s2)
d60036a0:	ae580000 	sw	t8,0(s2)
d60036a4:	ae4e0004 	sw	t6,4(s2)
d60036a8:	1000ff31 	b	d6003370 <vi_ioctl_inner+0x1e8>
d60036ac:	ae4d0008 	sw	t5,8(s2)
d60036b0:	0d8001c4 	jal	d6000710 <vi_ext_mod_get_res_bitmap>
d60036b4:	00002021 	move	a0,zero
d60036b8:	ae420000 	sw	v0,0(s2)
d60036bc:	1000ff2c 	b	d6003370 <vi_ioctl_inner+0x1e8>
d60036c0:	ae430004 	sw	v1,4(s2)
d60036c4:	3c19d600 	lui	t9,0xd600
d60036c8:	8f2373d0 	lw	v1,29648(t9)
d60036cc:	1000ffd5 	b	d6003624 <vi_ioctl_inner+0x49c>
d60036d0:	ae430000 	sw	v1,0(s2)
d60036d4:	1000ff26 	b	d6003370 <vi_ioctl_inner+0x1e8>
d60036d8:	ae400000 	sw	zero,0(s2)
d60036dc:	3c04d600 	lui	a0,0xd600
d60036e0:	8c8973cc 	lw	t1,29644(a0)
d60036e4:	392a0006 	xori	t2,t1,0x6
d60036e8:	000a182b 	sltu	v1,zero,t2
d60036ec:	0009882b 	sltu	s1,zero,t1
d60036f0:	0223a024 	and	s4,s1,v1
d60036f4:	168000a3 	bnez	s4,d6003984 <vi_ioctl_inner+0x7fc>
d60036f8:	248f73cc 	addiu	t7,a0,29644
d60036fc:	91ee0010 	lbu	t6,16(t7)
d6003700:	11c00085 	beqz	t6,d6003918 <vi_ioctl_inner+0x790>
d6003704:	3c1fd600 	lui	ra,0xd600
d6003708:	3c19d600 	lui	t9,0xd600
d600370c:	3c18d600 	lui	t8,0xd600
d6003710:	27e45af4 	addiu	a0,ra,23284
d6003714:	272558f4 	addiu	a1,t9,22772
d6003718:	27074e78 	addiu	a3,t8,20088
d600371c:	0d8012ee 	jal	d6004bb8 <printf>
d6003720:	24060294 	li	a2,660
d6003724:	1000ff12 	b	d6003370 <vi_ioctl_inner+0x1e8>
d6003728:	2411ffff 	li	s1,-1
d600372c:	1000ffc9 	b	d6003654 <vi_ioctl_inner+0x4cc>
d6003730:	00002021 	move	a0,zero
d6003734:	0d801243 	jal	d600490c <vi_mem_reset_preview_buf_cnt>
d6003738:	02402021 	move	a0,s2
d600373c:	1000ff6b 	b	d60034ec <vi_ioctl_inner+0x364>
d6003740:	00408821 	move	s1,v0
d6003744:	0d8001c4 	jal	d6000710 <vi_ext_mod_get_res_bitmap>
d6003748:	24040001 	li	a0,1
d600374c:	ae420000 	sw	v0,0(s2)
d6003750:	1000ff07 	b	d6003370 <vi_ioctl_inner+0x1e8>
d6003754:	ae430004 	sw	v1,4(s2)
d6003758:	3c10d600 	lui	s0,0xd600
d600375c:	8e1173cc 	lw	s1,29644(s0)
d6003760:	1232000f 	beq	s1,s2,d60037a0 <vi_ioctl_inner+0x618>
d6003764:	00001821 	move	v1,zero
d6003768:	0d800f0c 	jal	d6003c30 <vi_mem_exit>
d600376c:	00000000 	nop
d6003770:	3c06d600 	lui	a2,0xd600
d6003774:	02402021 	move	a0,s2
d6003778:	24c574c4 	addiu	a1,a2,29892
d600377c:	0d800f44 	jal	d6003d10 <vi_mem_init>
d6003780:	ae1273cc 	sw	s2,29644(s0)
d6003784:	044000d1 	bltz	v0,d6003acc <vi_ioctl_inner+0x944>
d6003788:	00408821 	move	s1,v0
d600378c:	0d8001a5 	jal	d6000694 <vi_ext_mod_set_work_mode>
d6003790:	8e0473cc 	lw	a0,29644(s0)
d6003794:	00408021 	move	s0,v0
d6003798:	1440004a 	bnez	v0,d60038c4 <vi_ioctl_inner+0x73c>
d600379c:	00001821 	move	v1,zero
d60037a0:	1000fef3 	b	d6003370 <vi_ioctl_inner+0x1e8>
d60037a4:	00608821 	move	s1,v1
d60037a8:	3c10d600 	lui	s0,0xd600
d60037ac:	8e037490 	lw	v1,29840(s0)
d60037b0:	1000ff9c 	b	d6003624 <vi_ioctl_inner+0x49c>
d60037b4:	ae430000 	sw	v1,0(s2)
d60037b8:	0d8002db 	jal	d6000b6c <vi_ext_mod_set_expose_mode>
d60037bc:	02402021 	move	a0,s2
d60037c0:	1000ff4a 	b	d60034ec <vi_ioctl_inner+0x364>
d60037c4:	00408821 	move	s1,v0
d60037c8:	3c0fd600 	lui	t7,0xd600
d60037cc:	8de3748c 	lw	v1,29836(t7)
d60037d0:	1000ff94 	b	d6003624 <vi_ioctl_inner+0x49c>
d60037d4:	ae430000 	sw	v1,0(s2)
d60037d8:	0d800403 	jal	d600100c <vi_ext_mod_set_contrast>
d60037dc:	02402021 	move	a0,s2
d60037e0:	1000ff42 	b	d60034ec <vi_ioctl_inner+0x364>
d60037e4:	00408821 	move	s1,v0
d60037e8:	3c0ed600 	lui	t6,0xd600
d60037ec:	8dc37498 	lw	v1,29848(t6)
d60037f0:	1000ff8c 	b	d6003624 <vi_ioctl_inner+0x49c>
d60037f4:	ae430000 	sw	v1,0(s2)
d60037f8:	0d800304 	jal	d6000c10 <vi_ext_mod_set_brightness>
d60037fc:	02402021 	move	a0,s2
d6003800:	1000ff3a 	b	d60034ec <vi_ioctl_inner+0x364>
d6003804:	00408821 	move	s1,v0
d6003808:	3c1fd600 	lui	ra,0xd600
d600380c:	8fe374a4 	lw	v1,29860(ra)
d6003810:	1000ff84 	b	d6003624 <vi_ioctl_inner+0x49c>
d6003814:	ae430000 	sw	v1,0(s2)
d6003818:	3c0dd600 	lui	t5,0xd600
d600381c:	8da373d4 	lw	v1,29652(t5)
d6003820:	1000ff80 	b	d6003624 <vi_ioctl_inner+0x49c>
d6003824:	ae430000 	sw	v1,0(s2)
d6003828:	0d8007be 	jal	d6001ef8 <vi_bt_con_set_pix_fmt>
d600382c:	02402021 	move	a0,s2
d6003830:	04400072 	bltz	v0,d60039fc <vi_ioctl_inner+0x874>
d6003834:	00408021 	move	s0,v0
d6003838:	0d80022f 	jal	d60008bc <vi_ext_mod_set_pix_fmt>
d600383c:	02402021 	move	a0,s2
d6003840:	044000ad 	bltz	v0,d6003af8 <vi_ioctl_inner+0x970>
d6003844:	00408021 	move	s0,v0
d6003848:	3c18d600 	lui	t8,0xd600
d600384c:	271173cc 	addiu	s1,t8,29644
d6003850:	8e30000c 	lw	s0,12(s1)
d6003854:	16000026 	bnez	s0,d60038f0 <vi_ioctl_inner+0x768>
d6003858:	3c08d600 	lui	t0,0xd600
d600385c:	3c19d600 	lui	t9,0xd600
d6003860:	8f257560 	lw	a1,30048(t9)
d6003864:	02402021 	move	a0,s2
d6003868:	0d80095e 	jal	d6002578 <vi_dma_set_param>
d600386c:	00000000 	nop
d6003870:	044000ae 	bltz	v0,d6003b2c <vi_ioctl_inner+0x9a4>
d6003874:	00408021 	move	s0,v0
d6003878:	00001021 	move	v0,zero
d600387c:	1000ff1a 	b	d60034e8 <vi_ioctl_inner+0x360>
d6003880:	ae320008 	sw	s2,8(s1)
d6003884:	0d800367 	jal	d6000d9c <vi_ext_mod_set_white_balance>
d6003888:	02402021 	move	a0,s2
d600388c:	1000ff17 	b	d60034ec <vi_ioctl_inner+0x364>
d6003890:	00408821 	move	s1,v0
d6003894:	3c18d600 	lui	t8,0xd600
d6003898:	8f0374a0 	lw	v1,29856(t8)
d600389c:	1000ff61 	b	d6003624 <vi_ioctl_inner+0x49c>
d60038a0:	ae430000 	sw	v1,0(s2)
d60038a4:	0d800260 	jal	d6000980 <vi_ext_mod_set_special_mode>
d60038a8:	02402021 	move	a0,s2
d60038ac:	1000ff0f 	b	d60034ec <vi_ioctl_inner+0x364>
d60038b0:	00408821 	move	s1,v0
d60038b4:	3c14d600 	lui	s4,0xd600
d60038b8:	8e83749c 	lw	v1,29852(s4)
d60038bc:	1000ff59 	b	d6003624 <vi_ioctl_inner+0x49c>
d60038c0:	ae430000 	sw	v1,0(s2)
d60038c4:	3c07d600 	lui	a3,0xd600
d60038c8:	3c08d600 	lui	t0,0xd600
d60038cc:	3c02d600 	lui	v0,0xd600
d60038d0:	24e45b34 	addiu	a0,a3,23348
d60038d4:	250558f4 	addiu	a1,t0,22772
d60038d8:	24474ecc 	addiu	a3,v0,20172
d60038dc:	0d8012ee 	jal	d6004bb8 <printf>
d60038e0:	24060421 	li	a2,1057
d60038e4:	02001821 	move	v1,s0
d60038e8:	1000fea1 	b	d6003370 <vi_ioctl_inner+0x1e8>
d60038ec:	00608821 	move	s1,v1
d60038f0:	250774c4 	addiu	a3,t0,29892
d60038f4:	8d0674c4 	lw	a2,29892(t0)
d60038f8:	8ce3000c 	lw	v1,12(a3)
d60038fc:	3c04d600 	lui	a0,0xd600
d6003900:	70c32802 	mul	a1,a2,v1
d6003904:	8c827484 	lw	v0,29828(a0)
d6003908:	02402021 	move	a0,s2
d600390c:	70a2f802 	mul	ra,a1,v0
d6003910:	1000ffd5 	b	d6003868 <vi_ioctl_inner+0x6e0>
d6003914:	001f28c2 	srl	a1,ra,0x3
d6003918:	0d8001a9 	jal	d60006a4 <vi_ext_mod_wait_capture_ready>
d600391c:	00000000 	nop
d6003920:	0d800bbc 	jal	d6002ef0 <_vi_capture_start>
d6003924:	00002021 	move	a0,zero
d6003928:	240403e8 	li	a0,1000
d600392c:	0d8009d2 	jal	d6002748 <vi_dma_wait>
d6003930:	00002821 	move	a1,zero
d6003934:	04400079 	bltz	v0,d6003b1c <vi_ioctl_inner+0x994>
d6003938:	00408821 	move	s1,v0
d600393c:	3c08d600 	lui	t0,0xd600
d6003940:	250474c4 	addiu	a0,t0,29892
d6003944:	3c07d600 	lui	a3,0xd600
d6003948:	8c86000c 	lw	a2,12(a0)
d600394c:	8d0274c4 	lw	v0,29892(t0)
d6003950:	8cf07514 	lw	s0,29972(a3)
d6003954:	24050001 	li	a1,1
d6003958:	ae420000 	sw	v0,0(s2)
d600395c:	afa20018 	sw	v0,24(sp)
d6003960:	afa6001c 	sw	a2,28(sp)
d6003964:	afb00020 	sw	s0,32(sp)
d6003968:	afa50024 	sw	a1,36(sp)
d600396c:	ae45000c 	sw	a1,12(s2)
d6003970:	ae460004 	sw	a2,4(s2)
d6003974:	0d800782 	jal	d6001e08 <vi_bt_con_capture_stop>
d6003978:	ae500008 	sw	s0,8(s2)
d600397c:	1000fe7c 	b	d6003370 <vi_ioctl_inner+0x1e8>
d6003980:	00000000 	nop
d6003984:	3c0dd600 	lui	t5,0xd600
d6003988:	3c0cd600 	lui	t4,0xd600
d600398c:	3c0bd600 	lui	t3,0xd600
d6003990:	25a45b70 	addiu	a0,t5,23408
d6003994:	258558f4 	addiu	a1,t4,22772
d6003998:	25674e78 	addiu	a3,t3,20088
d600399c:	0d8012ee 	jal	d6004bb8 <printf>
d60039a0:	2406028d 	li	a2,653
d60039a4:	1000fe72 	b	d6003370 <vi_ioctl_inner+0x1e8>
d60039a8:	2411ffff 	li	s1,-1
d60039ac:	3c19d600 	lui	t9,0xd600
d60039b0:	26245774 	addiu	a0,s1,22388
d60039b4:	272558f4 	addiu	a1,t9,22772
d60039b8:	0d8012ee 	jal	d6004bb8 <printf>
d60039bc:	24060255 	li	a2,597
d60039c0:	1000fea1 	b	d6003448 <vi_ioctl_inner+0x2c0>
d60039c4:	8e440008 	lw	a0,8(s2)
d60039c8:	3c02d600 	lui	v0,0xd600
d60039cc:	3c05d600 	lui	a1,0xd600
d60039d0:	3c1fd600 	lui	ra,0xd600
d60039d4:	24445bd4 	addiu	a0,v0,23508
d60039d8:	24a558f4 	addiu	a1,a1,22772
d60039dc:	27e74eb4 	addiu	a3,ra,20148
d60039e0:	240603f3 	li	a2,1011
d60039e4:	afb00010 	sw	s0,16(sp)
d60039e8:	0d8012ee 	jal	d6004bb8 <printf>
d60039ec:	00000000 	nop
d60039f0:	02001021 	move	v0,s0
d60039f4:	1000febd 	b	d60034ec <vi_ioctl_inner+0x364>
d60039f8:	00408821 	move	s1,v0
d60039fc:	3c0fd600 	lui	t7,0xd600
d6003a00:	3c0ed600 	lui	t6,0xd600
d6003a04:	3c0dd600 	lui	t5,0xd600
d6003a08:	25e45c10 	addiu	a0,t7,23568
d6003a0c:	25c558f4 	addiu	a1,t6,22772
d6003a10:	25a74e88 	addiu	a3,t5,20104
d6003a14:	24060395 	li	a2,917
d6003a18:	1000fff3 	b	d60039e8 <vi_ioctl_inner+0x860>
d6003a1c:	afb00010 	sw	s0,16(sp)
d6003a20:	3c05d600 	lui	a1,0xd600
d6003a24:	3c1fd600 	lui	ra,0xd600
d6003a28:	3c11d600 	lui	s1,0xd600
d6003a2c:	24a45c50 	addiu	a0,a1,23632
d6003a30:	26274ea0 	addiu	a3,s1,20128
d6003a34:	27e558f4 	addiu	a1,ra,22772
d6003a38:	240603bd 	li	a2,957
d6003a3c:	afb20010 	sw	s2,16(sp)
d6003a40:	afb00014 	sw	s0,20(sp)
d6003a44:	0d8012ee 	jal	d6004bb8 <printf>
d6003a48:	00000000 	nop
d6003a4c:	1000ffe9 	b	d60039f4 <vi_ioctl_inner+0x86c>
d6003a50:	02001021 	move	v0,s0
d6003a54:	3c06d600 	lui	a2,0xd600
d6003a58:	3c04d600 	lui	a0,0xd600
d6003a5c:	3c12d600 	lui	s2,0xd600
d6003a60:	24c558f4 	addiu	a1,a2,22772
d6003a64:	24845bd4 	addiu	a0,a0,23508
d6003a68:	26474ea0 	addiu	a3,s2,20128
d6003a6c:	240603c5 	li	a2,965
d6003a70:	0d8012ee 	jal	d6004bb8 <printf>
d6003a74:	afb10010 	sw	s1,16(sp)
d6003a78:	02201021 	move	v0,s1
d6003a7c:	1000fe9b 	b	d60034ec <vi_ioctl_inner+0x364>
d6003a80:	00408821 	move	s1,v0
d6003a84:	3c0cd600 	lui	t4,0xd600
d6003a88:	3c0bd600 	lui	t3,0xd600
d6003a8c:	3c12d600 	lui	s2,0xd600
d6003a90:	25845c98 	addiu	a0,t4,23704
d6003a94:	256558f4 	addiu	a1,t3,22772
d6003a98:	26474eb4 	addiu	a3,s2,20148
d6003a9c:	240603fa 	li	a2,1018
d6003aa0:	1000ffd1 	b	d60039e8 <vi_ioctl_inner+0x860>
d6003aa4:	afb00010 	sw	s0,16(sp)
d6003aa8:	3c0ed600 	lui	t6,0xd600
d6003aac:	3c0dd600 	lui	t5,0xd600
d6003ab0:	3c0cd600 	lui	t4,0xd600
d6003ab4:	25c45cd4 	addiu	a0,t6,23764
d6003ab8:	25a558f4 	addiu	a1,t5,22772
d6003abc:	25874ea0 	addiu	a3,t4,20128
d6003ac0:	240603cf 	li	a2,975
d6003ac4:	1000ffc8 	b	d60039e8 <vi_ioctl_inner+0x860>
d6003ac8:	afb00010 	sw	s0,16(sp)
d6003acc:	3c05d600 	lui	a1,0xd600
d6003ad0:	3c10d600 	lui	s0,0xd600
d6003ad4:	3c12d600 	lui	s2,0xd600
d6003ad8:	24a45d10 	addiu	a0,a1,23824
d6003adc:	26474ecc 	addiu	a3,s2,20172
d6003ae0:	260558f4 	addiu	a1,s0,22772
d6003ae4:	0d8012ee 	jal	d6004bb8 <printf>
d6003ae8:	2406041a 	li	a2,1050
d6003aec:	02201821 	move	v1,s1
d6003af0:	1000fe1f 	b	d6003370 <vi_ioctl_inner+0x1e8>
d6003af4:	00608821 	move	s1,v1
d6003af8:	3c14d600 	lui	s4,0xd600
d6003afc:	3c12d600 	lui	s2,0xd600
d6003b00:	3c11d600 	lui	s1,0xd600
d6003b04:	26845d4c 	addiu	a0,s4,23884
d6003b08:	264558f4 	addiu	a1,s2,22772
d6003b0c:	26274e88 	addiu	a3,s1,20104
d6003b10:	2406039c 	li	a2,924
d6003b14:	1000ffb4 	b	d60039e8 <vi_ioctl_inner+0x860>
d6003b18:	afb00010 	sw	s0,16(sp)
d6003b1c:	0d800782 	jal	d6001e08 <vi_bt_con_capture_stop>
d6003b20:	2411ffff 	li	s1,-1
d6003b24:	1000fe12 	b	d6003370 <vi_ioctl_inner+0x1e8>
d6003b28:	00000000 	nop
d6003b2c:	8e29000c 	lw	t1,12(s1)
d6003b30:	3c0cd600 	lui	t4,0xd600
d6003b34:	3c0bd600 	lui	t3,0xd600
d6003b38:	3c0ad600 	lui	t2,0xd600
d6003b3c:	25845d8c 	addiu	a0,t4,23948
d6003b40:	256558f4 	addiu	a1,t3,22772
d6003b44:	25474e88 	addiu	a3,t2,20104
d6003b48:	240603ab 	li	a2,939
d6003b4c:	afa90010 	sw	t1,16(sp)
d6003b50:	1000ffbc 	b	d6003a44 <vi_ioctl_inner+0x8bc>
d6003b54:	afb00014 	sw	s0,20(sp)
d6003b58:	3c18d600 	lui	t8,0xd600
d6003b5c:	3c10d600 	lui	s0,0xd600
d6003b60:	3c14d600 	lui	s4,0xd600
d6003b64:	27045c98 	addiu	a0,t8,23704
d6003b68:	260558f4 	addiu	a1,s0,22772
d6003b6c:	26874ea0 	addiu	a3,s4,20128
d6003b70:	240603d7 	li	a2,983
d6003b74:	0d8012ee 	jal	d6004bb8 <printf>
d6003b78:	afb10010 	sw	s1,16(sp)
d6003b7c:	1000ffbf 	b	d6003a7c <vi_ioctl_inner+0x8f4>
d6003b80:	02201021 	move	v0,s1

d6003b84 <vi_mem_set_frame>:
d6003b84:	2cc90008 	sltiu	t1,a2,8
d6003b88:	2caa000a 	sltiu	t2,a1,10
d6003b8c:	39220001 	xori	v0,t1,0x1
d6003b90:	39480001 	xori	t0,t2,0x1
d6003b94:	27bdffe8 	addiu	sp,sp,-24
d6003b98:	01021825 	or	v1,t0,v0
d6003b9c:	afbf0010 	sw	ra,16(sp)
d6003ba0:	14600017 	bnez	v1,d6003c00 <vi_mem_set_frame+0x7c>
d6003ba4:	00004821 	move	t1,zero
d6003ba8:	2ceb0003 	sltiu	t3,a3,3
d6003bac:	51600015 	beqzl	t3,d6003c04 <vi_mem_set_frame+0x80>
d6003bb0:	3c04d600 	lui	a0,0xd600
d6003bb4:	3c0dd600 	lui	t5,0xd600
d6003bb8:	25ac750c 	addiu	t4,t5,29964
d6003bbc:	01804021 	move	t0,t4
d6003bc0:	ad840054 	sw	a0,84(t4)
d6003bc4:	ad850058 	sw	a1,88(t4)
d6003bc8:	ad86005c 	sw	a2,92(t4)
d6003bcc:	ad870060 	sw	a3,96(t4)
d6003bd0:	01801821 	move	v1,t4
d6003bd4:	25290001 	addiu	t1,t1,1
d6003bd8:	29260009 	slti	a2,t1,9
d6003bdc:	a060006c 	sb	zero,108(v1)
d6003be0:	ad00008c 	sw	zero,140(t0)
d6003be4:	24630001 	addiu	v1,v1,1
d6003be8:	14c0fffa 	bnez	a2,d6003bd4 <vi_mem_set_frame+0x50>
d6003bec:	25080004 	addiu	t0,t0,4
d6003bf0:	8fbf0010 	lw	ra,16(sp)
d6003bf4:	00001021 	move	v0,zero
d6003bf8:	03e00008 	jr	ra
d6003bfc:	27bd0018 	addiu	sp,sp,24
d6003c00:	3c04d600 	lui	a0,0xd600
d6003c04:	3c05d600 	lui	a1,0xd600
d6003c08:	3c07d600 	lui	a3,0xd600
d6003c0c:	24845de4 	addiu	a0,a0,24036
d6003c10:	24a55e2c 	addiu	a1,a1,24108
d6003c14:	24e75328 	addiu	a3,a3,21288
d6003c18:	0d8012ee 	jal	d6004bb8 <printf>
d6003c1c:	24060106 	li	a2,262
d6003c20:	8fbf0010 	lw	ra,16(sp)
d6003c24:	2402ffff 	li	v0,-1
d6003c28:	03e00008 	jr	ra
d6003c2c:	27bd0018 	addiu	sp,sp,24

d6003c30 <vi_mem_exit>:
d6003c30:	27bdffd8 	addiu	sp,sp,-40
d6003c34:	afb3001c 	sw	s3,28(sp)
d6003c38:	3c13d600 	lui	s3,0xd600
d6003c3c:	afb10014 	sw	s1,20(sp)
d6003c40:	afbf0020 	sw	ra,32(sp)
d6003c44:	afb20018 	sw	s2,24(sp)
d6003c48:	afb00010 	sw	s0,16(sp)
d6003c4c:	2662750c 	addiu	v0,s3,29964
d6003c50:	8c430058 	lw	v1,88(v0)
d6003c54:	00008821 	move	s1,zero
d6003c58:	14600007 	bnez	v1,d6003c78 <vi_mem_exit+0x48>
d6003c5c:	02602021 	move	a0,s3
d6003c60:	10000015 	b	d6003cb8 <vi_mem_exit+0x88>
d6003c64:	2670750c 	addiu	s0,s3,29964
d6003c68:	8e470058 	lw	a3,88(s2)
d6003c6c:	0227302b 	sltu	a2,s1,a3
d6003c70:	10c00010 	beqz	a2,d6003cb4 <vi_mem_exit+0x84>
d6003c74:	3c04d600 	lui	a0,0xd600
d6003c78:	2492750c 	addiu	s2,a0,29964
d6003c7c:	00112080 	sll	a0,s1,0x2
d6003c80:	00928021 	addu	s0,a0,s2
d6003c84:	8e05000c 	lw	a1,12(s0)
d6003c88:	26310001 	addiu	s1,s1,1
d6003c8c:	10a0fff6 	beqz	a1,d6003c68 <vi_mem_exit+0x38>
d6003c90:	00a02021 	move	a0,a1
d6003c94:	0d8012fa 	jal	d6004be8 <free_dma>
d6003c98:	00000000 	nop
d6003c9c:	8e470058 	lw	a3,88(s2)
d6003ca0:	ae000030 	sw	zero,48(s0)
d6003ca4:	0227302b 	sltu	a2,s1,a3
d6003ca8:	ae00000c 	sw	zero,12(s0)
d6003cac:	14c0fff2 	bnez	a2,d6003c78 <vi_mem_exit+0x48>
d6003cb0:	3c04d600 	lui	a0,0xd600
d6003cb4:	2670750c 	addiu	s0,s3,29964
d6003cb8:	8e040004 	lw	a0,4(s0)
d6003cbc:	14800008 	bnez	a0,d6003ce0 <vi_mem_exit+0xb0>
d6003cc0:	8fbf0020 	lw	ra,32(sp)
d6003cc4:	8fb3001c 	lw	s3,28(sp)
d6003cc8:	8fb20018 	lw	s2,24(sp)
d6003ccc:	8fb10014 	lw	s1,20(sp)
d6003cd0:	8fb00010 	lw	s0,16(sp)
d6003cd4:	00001021 	move	v0,zero
d6003cd8:	03e00008 	jr	ra
d6003cdc:	27bd0028 	addiu	sp,sp,40
d6003ce0:	0d8012fa 	jal	d6004be8 <free_dma>
d6003ce4:	00000000 	nop
d6003ce8:	ae000008 	sw	zero,8(s0)
d6003cec:	ae000004 	sw	zero,4(s0)
d6003cf0:	8fbf0020 	lw	ra,32(sp)
d6003cf4:	8fb3001c 	lw	s3,28(sp)
d6003cf8:	8fb20018 	lw	s2,24(sp)
d6003cfc:	8fb10014 	lw	s1,20(sp)
d6003d00:	8fb00010 	lw	s0,16(sp)
d6003d04:	00001021 	move	v0,zero
d6003d08:	03e00008 	jr	ra
d6003d0c:	27bd0028 	addiu	sp,sp,40

d6003d10 <vi_mem_init>:
d6003d10:	27bdffc0 	addiu	sp,sp,-64
d6003d14:	3c06d600 	lui	a2,0xd600
d6003d18:	3c030009 	lui	v1,0x9
d6003d1c:	3c09d600 	lui	t1,0xd600
d6003d20:	34626000 	ori	v0,v1,0x6000
d6003d24:	afb1002c 	sw	s1,44(sp)
d6003d28:	ad257418 	sw	a1,29720(t1)
d6003d2c:	24d1750c 	addiu	s1,a2,29964
d6003d30:	24050002 	li	a1,2
d6003d34:	24080009 	li	t0,9
d6003d38:	24070007 	li	a3,7
d6003d3c:	ae250060 	sw	a1,96(s1)
d6003d40:	ae220054 	sw	v0,84(s1)
d6003d44:	afbf0038 	sw	ra,56(sp)
d6003d48:	afb30034 	sw	s3,52(sp)
d6003d4c:	afb20030 	sw	s2,48(sp)
d6003d50:	afb00028 	sw	s0,40(sp)
d6003d54:	ae280058 	sw	t0,88(s1)
d6003d58:	ae27005c 	sw	a3,92(s1)
d6003d5c:	acc0750c 	sw	zero,29964(a2)
d6003d60:	ae200004 	sw	zero,4(s1)
d6003d64:	ae200008 	sw	zero,8(s1)
d6003d68:	02202821 	move	a1,s1
d6003d6c:	02201021 	move	v0,s1
d6003d70:	24030008 	li	v1,8
d6003d74:	2463ffff 	addiu	v1,v1,-1
d6003d78:	ac40000c 	sw	zero,12(v0)
d6003d7c:	ac400030 	sw	zero,48(v0)
d6003d80:	a0a0006c 	sb	zero,108(a1)
d6003d84:	ac40008c 	sw	zero,140(v0)
d6003d88:	24a50001 	addiu	a1,a1,1
d6003d8c:	0461fff9 	bgez	v1,d6003d74 <vi_mem_init+0x64>
d6003d90:	24420004 	addiu	v0,v0,4
d6003d94:	2c8a0007 	sltiu	t2,a0,7
d6003d98:	ae200078 	sw	zero,120(s1)
d6003d9c:	ae20007c 	sw	zero,124(s1)
d6003da0:	ae200080 	sw	zero,128(s1)
d6003da4:	ae200084 	sw	zero,132(s1)
d6003da8:	ae200088 	sw	zero,136(s1)
d6003dac:	27a50018 	addiu	a1,sp,24
d6003db0:	27a7001c 	addiu	a3,sp,28
d6003db4:	27a80020 	addiu	t0,sp,32
d6003db8:	11400008 	beqz	t2,d6003ddc <vi_mem_init+0xcc>
d6003dbc:	27a60024 	addiu	a2,sp,36
d6003dc0:	3c0ed600 	lui	t6,0xd600
d6003dc4:	00046080 	sll	t4,a0,0x2
d6003dc8:	25cd5348 	addiu	t5,t6,21320
d6003dcc:	018d5821 	addu	t3,t4,t5
d6003dd0:	8d640000 	lw	a0,0(t3)
d6003dd4:	00800008 	jr	a0
d6003dd8:	00000000 	nop
d6003ddc:	3c0f0009 	lui	t7,0x9
d6003de0:	35ee6000 	ori	t6,t7,0x6000
d6003de4:	24030005 	li	v1,5
d6003de8:	acee0000 	sw	t6,0(a3)
d6003dec:	acc30000 	sw	v1,0(a2)
d6003df0:	acae0000 	sw	t6,0(a1)
d6003df4:	ad030000 	sw	v1,0(t0)
d6003df8:	8fa60020 	lw	a2,32(sp)
d6003dfc:	8fa30024 	lw	v1,36(sp)
d6003e00:	00009021 	move	s2,zero
d6003e04:	ae2600b0 	sw	a2,176(s1)
d6003e08:	10c00010 	beqz	a2,d6003e4c <vi_mem_init+0x13c>
d6003e0c:	ae2300b4 	sw	v1,180(s1)
d6003e10:	3c071fff 	lui	a3,0x1fff
d6003e14:	34f3ffff 	ori	s3,a3,0xffff
d6003e18:	02208021 	move	s0,s1
d6003e1c:	0d8012f7 	jal	d6004bdc <malloc_dma>
d6003e20:	8fa40018 	lw	a0,24(sp)
d6003e24:	00532024 	and	a0,v0,s3
d6003e28:	10800007 	beqz	a0,d6003e48 <vi_mem_init+0x138>
d6003e2c:	8fb90020 	lw	t9,32(sp)
d6003e30:	26520001 	addiu	s2,s2,1
d6003e34:	0259c02b 	sltu	t8,s2,t9
d6003e38:	ae02000c 	sw	v0,12(s0)
d6003e3c:	ae040030 	sw	a0,48(s0)
d6003e40:	1700fff6 	bnez	t8,d6003e1c <vi_mem_init+0x10c>
d6003e44:	26100004 	addiu	s0,s0,4
d6003e48:	8fa30024 	lw	v1,36(sp)
d6003e4c:	0243802b 	sltu	s0,s2,v1
d6003e50:	16000068 	bnez	s0,d6003ff4 <vi_mem_init+0x2e4>
d6003e54:	8fa4001c 	lw	a0,28(sp)
d6003e58:	8e250030 	lw	a1,48(s1)
d6003e5c:	ae250064 	sw	a1,100(s1)
d6003e60:	ae250068 	sw	a1,104(s1)
d6003e64:	14800013 	bnez	a0,d6003eb4 <vi_mem_init+0x1a4>
d6003e68:	3c13d600 	lui	s3,0xd600
d6003e6c:	ae60750c 	sw	zero,29964(s3)
d6003e70:	ae200008 	sw	zero,8(s1)
d6003e74:	ae200004 	sw	zero,4(s1)
d6003e78:	8fa40018 	lw	a0,24(sp)
d6003e7c:	02402821 	move	a1,s2
d6003e80:	24060007 	li	a2,7
d6003e84:	0d800ee1 	jal	d6003b84 <vi_mem_set_frame>
d6003e88:	24070002 	li	a3,2
d6003e8c:	00401821 	move	v1,v0
d6003e90:	0460004b 	bltz	v1,d6003fc0 <vi_mem_init+0x2b0>
d6003e94:	00001021 	move	v0,zero
d6003e98:	8fbf0038 	lw	ra,56(sp)
d6003e9c:	8fb30034 	lw	s3,52(sp)
d6003ea0:	8fb20030 	lw	s2,48(sp)
d6003ea4:	8fb1002c 	lw	s1,44(sp)
d6003ea8:	8fb00028 	lw	s0,40(sp)
d6003eac:	03e00008 	jr	ra
d6003eb0:	27bd0040 	addiu	sp,sp,64
d6003eb4:	0d8012f7 	jal	d6004bdc <malloc_dma>
d6003eb8:	00000000 	nop
d6003ebc:	3c0a1fff 	lui	t2,0x1fff
d6003ec0:	3549ffff 	ori	t1,t2,0xffff
d6003ec4:	00401821 	move	v1,v0
d6003ec8:	00491024 	and	v0,v0,t1
d6003ecc:	1040002d 	beqz	v0,d6003f84 <vi_mem_init+0x274>
d6003ed0:	8fad001c 	lw	t5,28(sp)
d6003ed4:	ae220008 	sw	v0,8(s1)
d6003ed8:	ae6d750c 	sw	t5,29964(s3)
d6003edc:	1000ffe6 	b	d6003e78 <vi_mem_init+0x168>
d6003ee0:	ae230004 	sw	v1,4(s1)
d6003ee4:	3c0a0007 	lui	t2,0x7
d6003ee8:	35490800 	ori	t1,t2,0x800
d6003eec:	aca90000 	sw	t1,0(a1)
d6003ef0:	3c050009 	lui	a1,0x9
d6003ef4:	34a36000 	ori	v1,a1,0x6000
d6003ef8:	24020009 	li	v0,9
d6003efc:	241f0007 	li	ra,7
d6003f00:	ace30000 	sw	v1,0(a3)
d6003f04:	ad020000 	sw	v0,0(t0)
d6003f08:	1000ffbb 	b	d6003df8 <vi_mem_init+0xe8>
d6003f0c:	acdf0000 	sw	ra,0(a2)
d6003f10:	3c0c0003 	lui	t4,0x3
d6003f14:	35822a00 	ori	v0,t4,0x2a00
d6003f18:	240d0009 	li	t5,9
d6003f1c:	aca20000 	sw	v0,0(a1)
d6003f20:	ad0d0000 	sw	t5,0(t0)
d6003f24:	24080005 	li	t0,5
d6003f28:	acc80000 	sw	t0,0(a2)
d6003f2c:	1000ffb2 	b	d6003df8 <vi_mem_init+0xe8>
d6003f30:	ace00000 	sw	zero,0(a3)
d6003f34:	3c0b0009 	lui	t3,0x9
d6003f38:	24030005 	li	v1,5
d6003f3c:	35646000 	ori	a0,t3,0x6000
d6003f40:	aca40000 	sw	a0,0(a1)
d6003f44:	acc30000 	sw	v1,0(a2)
d6003f48:	1000ffaa 	b	d6003df4 <vi_mem_init+0xe4>
d6003f4c:	ace00000 	sw	zero,0(a3)
d6003f50:	3c190007 	lui	t9,0x7
d6003f54:	1000fff0 	b	d6003f18 <vi_mem_init+0x208>
d6003f58:	37220800 	ori	v0,t9,0x800
d6003f5c:	3c180007 	lui	t8,0x7
d6003f60:	3c120009 	lui	s2,0x9
d6003f64:	240f0005 	li	t7,5
d6003f68:	37130800 	ori	s3,t8,0x800
d6003f6c:	36506000 	ori	s0,s2,0x6000
d6003f70:	acb30000 	sw	s3,0(a1)
d6003f74:	acf00000 	sw	s0,0(a3)
d6003f78:	accf0000 	sw	t7,0(a2)
d6003f7c:	1000ff9e 	b	d6003df8 <vi_mem_init+0xe8>
d6003f80:	ad0f0000 	sw	t7,0(t0)
d6003f84:	8fa8001c 	lw	t0,28(sp)
d6003f88:	3c0cd600 	lui	t4,0xd600
d6003f8c:	3c0bd600 	lui	t3,0xd600
d6003f90:	3c04d600 	lui	a0,0xd600
d6003f94:	00089282 	srl	s2,t0,0xa
d6003f98:	24845e38 	addiu	a0,a0,24120
d6003f9c:	25855e2c 	addiu	a1,t4,24108
d6003fa0:	2567533c 	addiu	a3,t3,21308
d6003fa4:	240600bf 	li	a2,191
d6003fa8:	0d8012ee 	jal	d6004bb8 <printf>
d6003fac:	afb20010 	sw	s2,16(sp)
d6003fb0:	0d800f0c 	jal	d6003c30 <vi_mem_exit>
d6003fb4:	00000000 	nop
d6003fb8:	1000ffb7 	b	d6003e98 <vi_mem_init+0x188>
d6003fbc:	2402ffff 	li	v0,-1
d6003fc0:	3c0fd600 	lui	t7,0xd600
d6003fc4:	3c0ed600 	lui	t6,0xd600
d6003fc8:	3c06d600 	lui	a2,0xd600
d6003fcc:	24c45e84 	addiu	a0,a2,24196
d6003fd0:	25e55e2c 	addiu	a1,t7,24108
d6003fd4:	25c7533c 	addiu	a3,t6,21308
d6003fd8:	240600d4 	li	a2,212
d6003fdc:	0d8012ee 	jal	d6004bb8 <printf>
d6003fe0:	afa30010 	sw	v1,16(sp)
d6003fe4:	0d800f0c 	jal	d6003c30 <vi_mem_exit>
d6003fe8:	00000000 	nop
d6003fec:	1000ffaa 	b	d6003e98 <vi_mem_init+0x188>
d6003ff0:	2402ffff 	li	v0,-1
d6003ff4:	8fa20018 	lw	v0,24(sp)
d6003ff8:	3c03d600 	lui	v1,0xd600
d6003ffc:	3c1fd600 	lui	ra,0xd600
d6004000:	3c13d600 	lui	s3,0xd600
d6004004:	00028a82 	srl	s1,v0,0xa
d6004008:	24645ec0 	addiu	a0,v1,24256
d600400c:	27e55e2c 	addiu	a1,ra,24108
d6004010:	2667533c 	addiu	a3,s3,21308
d6004014:	240600b0 	li	a2,176
d6004018:	afb10010 	sw	s1,16(sp)
d600401c:	0d8012ee 	jal	d6004bb8 <printf>
d6004020:	afb20014 	sw	s2,20(sp)
d6004024:	0d800f0c 	jal	d6003c30 <vi_mem_exit>
d6004028:	00000000 	nop
d600402c:	1000ff9a 	b	d6003e98 <vi_mem_init+0x188>
d6004030:	2402ffff 	li	v0,-1

d6004034 <vi_mem_reset_frame_status>:
d6004034:	3c03d600 	lui	v1,0xd600
d6004038:	2462750c 	addiu	v0,v1,29964
d600403c:	8c44005c 	lw	a0,92(v0)
d6004040:	ac40007c 	sw	zero,124(v0)
d6004044:	ac400080 	sw	zero,128(v0)
d6004048:	ac400084 	sw	zero,132(v0)
d600404c:	1880000c 	blez	a0,d6004080 <vi_mem_reset_frame_status+0x4c>
d6004050:	ac400088 	sw	zero,136(v0)
d6004054:	3c05d600 	lui	a1,0xd600
d6004058:	3c06d600 	lui	a2,0xd600
d600405c:	24a3741c 	addiu	v1,a1,29724
d6004060:	24c275c4 	addiu	v0,a2,30148
d6004064:	2405ffff 	li	a1,-1
d6004068:	2484ffff 	addiu	a0,a0,-1
d600406c:	ac650000 	sw	a1,0(v1)
d6004070:	ac450008 	sw	a1,8(v0)
d6004074:	24630004 	addiu	v1,v1,4
d6004078:	1480fffb 	bnez	a0,d6004068 <vi_mem_reset_frame_status+0x34>
d600407c:	2442000c 	addiu	v0,v0,12
d6004080:	3c0ad600 	lui	t2,0xd600
d6004084:	8d44756c 	lw	a0,30060(t2)
d6004088:	3c09d600 	lui	t1,0xd600
d600408c:	3c08d600 	lui	t0,0xd600
d6004090:	3c07d600 	lui	a3,0xd600
d6004094:	ad207414 	sw	zero,29716(t1)
d6004098:	ad00740c 	sw	zero,29708(t0)
d600409c:	1880000c 	blez	a0,d60040d0 <vi_mem_reset_frame_status+0x9c>
d60040a0:	ace07410 	sw	zero,29712(a3)
d60040a4:	3c0cd600 	lui	t4,0xd600
d60040a8:	3c0bd600 	lui	t3,0xd600
d60040ac:	258274f4 	addiu	v0,t4,29940
d60040b0:	25637438 	addiu	v1,t3,29752
d60040b4:	2405ffff 	li	a1,-1
d60040b8:	2484ffff 	addiu	a0,a0,-1
d60040bc:	ac650000 	sw	a1,0(v1)
d60040c0:	ac450008 	sw	a1,8(v0)
d60040c4:	24630004 	addiu	v1,v1,4
d60040c8:	1480fffb 	bnez	a0,d60040b8 <vi_mem_reset_frame_status+0x84>
d60040cc:	2442000c 	addiu	v0,v0,12
d60040d0:	3c07d600 	lui	a3,0xd600
d60040d4:	24f8750c 	addiu	t8,a3,29964
d60040d8:	8f040058 	lw	a0,88(t8)
d60040dc:	3c0fd600 	lui	t7,0xd600
d60040e0:	3c0ed600 	lui	t6,0xd600
d60040e4:	3c0dd600 	lui	t5,0xd600
d60040e8:	ade07408 	sw	zero,29704(t7)
d60040ec:	adc07400 	sw	zero,29696(t6)
d60040f0:	ada07404 	sw	zero,29700(t5)
d60040f4:	00003021 	move	a2,zero
d60040f8:	1880000d 	blez	a0,d6004130 <vi_mem_reset_frame_status+0xfc>
d60040fc:	00e01021 	move	v0,a3
d6004100:	2442750c 	addiu	v0,v0,29964
d6004104:	8c470058 	lw	a3,88(v0)
d6004108:	00c22821 	addu	a1,a2,v0
d600410c:	00064080 	sll	t0,a2,0x2
d6004110:	24c60001 	addiu	a2,a2,1
d6004114:	01021821 	addu	v1,t0,v0
d6004118:	00c7c82a 	slt	t9,a2,a3
d600411c:	3c07d600 	lui	a3,0xd600
d6004120:	a0a0006c 	sb	zero,108(a1)
d6004124:	ac60008c 	sw	zero,140(v1)
d6004128:	1720fff5 	bnez	t9,d6004100 <vi_mem_reset_frame_status+0xcc>
d600412c:	00e01021 	move	v0,a3
d6004130:	24e6750c 	addiu	a2,a3,29964
d6004134:	8cc90030 	lw	t1,48(a2)
d6004138:	8ccc0034 	lw	t4,52(a2)
d600413c:	240b0001 	li	t3,1
d6004140:	240a0003 	li	t2,3
d6004144:	00001021 	move	v0,zero
d6004148:	accc0064 	sw	t4,100(a2)
d600414c:	a0cb006c 	sb	t3,108(a2)
d6004150:	a0ca006d 	sb	t2,109(a2)
d6004154:	03e00008 	jr	ra
d6004158:	acc90068 	sw	t1,104(a2)

d600415c <_vi_mem_data_in_capture_queue>:
d600415c:	3c0ad600 	lui	t2,0xd600
d6004160:	3c06d600 	lui	a2,0xd600
d6004164:	8d427410 	lw	v0,29712(t2)
d6004168:	8cc57568 	lw	a1,30056(a2)
d600416c:	24490001 	addiu	t1,v0,1
d6004170:	0045182a 	slt	v1,v0,a1
d6004174:	3c0bd600 	lui	t3,0xd600
d6004178:	00803821 	move	a3,a0
d600417c:	10600014 	beqz	v1,d60041d0 <_vi_mem_data_in_capture_queue+0x74>
d6004180:	2402ffff 	li	v0,-1
d6004184:	8d627414 	lw	v0,29716(t3)
d6004188:	8c880008 	lw	t0,8(a0)
d600418c:	00021840 	sll	v1,v0,0x1
d6004190:	24440001 	addiu	a0,v0,1
d6004194:	0062c821 	addu	t9,v1,v0
d6004198:	3c18d600 	lui	t8,0xd600
d600419c:	8ced0000 	lw	t5,0(a3)
d60041a0:	00197080 	sll	t6,t9,0x2
d60041a4:	8ce70004 	lw	a3,4(a3)
d60041a8:	0085282b 	sltu	a1,a0,a1
d60041ac:	270f75c4 	addiu	t7,t8,30148
d60041b0:	01cf6021 	addu	t4,t6,t7
d60041b4:	0005200a 	movz	a0,zero,a1
d60041b8:	ad880008 	sw	t0,8(t4)
d60041bc:	ad497410 	sw	t1,29712(t2)
d60041c0:	ad647414 	sw	a0,29716(t3)
d60041c4:	ad8d0000 	sw	t5,0(t4)
d60041c8:	ad870004 	sw	a3,4(t4)
d60041cc:	00001021 	move	v0,zero
d60041d0:	03e00008 	jr	ra
d60041d4:	00000000 	nop

d60041d8 <_vi_mem_data_out_capture_queue>:
d60041d8:	3c09d600 	lui	t1,0xd600
d60041dc:	8d227410 	lw	v0,29712(t1)
d60041e0:	3c0ad600 	lui	t2,0xd600
d60041e4:	00803821 	move	a3,a0
d60041e8:	2448ffff 	addiu	t0,v0,-1
d60041ec:	18400015 	blez	v0,d6004244 <_vi_mem_data_out_capture_queue+0x6c>
d60041f0:	2406ffff 	li	a2,-1
d60041f4:	8d46740c 	lw	a2,29708(t2)
d60041f8:	3c18d600 	lui	t8,0xd600
d60041fc:	00061040 	sll	v0,a2,0x1
d6004200:	0046c821 	addu	t9,v0,a2
d6004204:	00197080 	sll	t6,t9,0x2
d6004208:	270f75c4 	addiu	t7,t8,30148
d600420c:	01cf6821 	addu	t5,t6,t7
d6004210:	24c40001 	addiu	a0,a2,1
d6004214:	8dac0000 	lw	t4,0(t5)
d6004218:	8da60008 	lw	a2,8(t5)
d600421c:	8dab0004 	lw	t3,4(t5)
d6004220:	acec0000 	sw	t4,0(a3)
d6004224:	aceb0004 	sw	t3,4(a3)
d6004228:	ace60008 	sw	a2,8(a3)
d600422c:	3c07d600 	lui	a3,0xd600
d6004230:	8ce57568 	lw	a1,30056(a3)
d6004234:	ad287410 	sw	t0,29712(t1)
d6004238:	0085182b 	sltu	v1,a0,a1
d600423c:	0003200a 	movz	a0,zero,v1
d6004240:	ad44740c 	sw	a0,29708(t2)
d6004244:	03e00008 	jr	ra
d6004248:	00c01021 	move	v0,a2

d600424c <_vi_mem_print_buf_status>:
d600424c:	24020008 	li	v0,8
d6004250:	2442ffff 	addiu	v0,v0,-1
d6004254:	0443ffff 	bgezl	v0,d6004254 <_vi_mem_print_buf_status+0x8>
d6004258:	2442ffff 	addiu	v0,v0,-1
d600425c:	03e00008 	jr	ra
d6004260:	00000000 	nop

d6004264 <vi_mem_update_frame>:
d6004264:	27bdffa8 	addiu	sp,sp,-88
d6004268:	afb60050 	sw	s6,80(sp)
d600426c:	3c16d600 	lui	s6,0xd600
d6004270:	afb40048 	sw	s4,72(sp)
d6004274:	afb20040 	sw	s2,64(sp)
d6004278:	26c4750c 	addiu	a0,s6,29964
d600427c:	afbf0054 	sw	ra,84(sp)
d6004280:	afb5004c 	sw	s5,76(sp)
d6004284:	afb30044 	sw	s3,68(sp)
d6004288:	afb1003c 	sw	s1,60(sp)
d600428c:	afb00038 	sw	s0,56(sp)
d6004290:	8c85007c 	lw	a1,124(a0)
d6004294:	8c830058 	lw	v1,88(a0)
d6004298:	24a20001 	addiu	v0,a1,1
d600429c:	ac82007c 	sw	v0,124(a0)
d60042a0:	2414ffff 	li	s4,-1
d60042a4:	18600020 	blez	v1,d6004328 <vi_mem_update_frame+0xc4>
d60042a8:	00009021 	move	s2,zero
d60042ac:	00808021 	move	s0,a0
d60042b0:	24150001 	li	s5,1
d60042b4:	00809821 	move	s3,a0
d60042b8:	10000008 	b	d60042dc <vi_mem_update_frame+0x78>
d60042bc:	00808821 	move	s1,a0
d60042c0:	00808021 	move	s0,a0
d60042c4:	8c840058 	lw	a0,88(a0)
d60042c8:	26520001 	addiu	s2,s2,1
d60042cc:	0244282a 	slt	a1,s2,a0
d60042d0:	26310001 	addiu	s1,s1,1
d60042d4:	10a00014 	beqz	a1,d6004328 <vi_mem_update_frame+0xc4>
d60042d8:	26730004 	addiu	s3,s3,4
d60042dc:	9223006c 	lbu	v1,108(s1)
d60042e0:	1075002e 	beq	v1,s5,d600439c <vi_mem_update_frame+0x138>
d60042e4:	28640002 	slti	a0,v1,2
d60042e8:	14800025 	bnez	a0,d6004380 <vi_mem_update_frame+0x11c>
d60042ec:	24060003 	li	a2,3
d60042f0:	1466fff3 	bne	v1,a2,d60042c0 <vi_mem_update_frame+0x5c>
d60042f4:	02002021 	move	a0,s0
d60042f8:	8e630030 	lw	v1,48(s3)
d60042fc:	02002021 	move	a0,s0
d6004300:	ae030068 	sw	v1,104(s0)
d6004304:	00808021 	move	s0,a0
d6004308:	8c840058 	lw	a0,88(a0)
d600430c:	26520001 	addiu	s2,s2,1
d6004310:	0244282a 	slt	a1,s2,a0
d6004314:	a235006c 	sb	s5,108(s1)
d6004318:	ae60008c 	sw	zero,140(s3)
d600431c:	26310001 	addiu	s1,s1,1
d6004320:	14a0ffee 	bnez	a1,d60042dc <vi_mem_update_frame+0x78>
d6004324:	26730004 	addiu	s3,s3,4
d6004328:	2411ffff 	li	s1,-1
d600432c:	12910041 	beq	s4,s1,d6004434 <vi_mem_update_frame+0x1d0>
d6004330:	26d3750c 	addiu	s3,s6,29964
d6004334:	00143080 	sll	a2,s4,0x2
d6004338:	00d39021 	addu	s2,a2,s3
d600433c:	8e550030 	lw	s5,48(s2)
d6004340:	0293b021 	addu	s6,s4,s3
d6004344:	24140003 	li	s4,3
d6004348:	a2d4006c 	sb	s4,108(s6)
d600434c:	ae750064 	sw	s5,100(s3)
d6004350:	ae40008c 	sw	zero,140(s2)
d6004354:	00001021 	move	v0,zero
d6004358:	8fbf0054 	lw	ra,84(sp)
d600435c:	8fb60050 	lw	s6,80(sp)
d6004360:	8fb5004c 	lw	s5,76(sp)
d6004364:	8fb40048 	lw	s4,72(sp)
d6004368:	8fb30044 	lw	s3,68(sp)
d600436c:	8fb20040 	lw	s2,64(sp)
d6004370:	8fb1003c 	lw	s1,60(sp)
d6004374:	8fb00038 	lw	s0,56(sp)
d6004378:	03e00008 	jr	ra
d600437c:	27bd0058 	addiu	sp,sp,88
d6004380:	1460ffcf 	bnez	v1,d60042c0 <vi_mem_update_frame+0x5c>
d6004384:	02002021 	move	a0,s0
d6004388:	2402ffff 	li	v0,-1
d600438c:	1682ffcd 	bne	s4,v0,d60042c4 <vi_mem_update_frame+0x60>
d6004390:	00808021 	move	s0,a0
d6004394:	1000ffcb 	b	d60042c4 <vi_mem_update_frame+0x60>
d6004398:	0240a021 	move	s4,s2
d600439c:	3c0bd600 	lui	t3,0xd600
d60043a0:	8d687418 	lw	t0,29720(t3)
d60043a4:	240a0005 	li	t2,5
d60043a8:	a22a006c 	sb	t2,108(s1)
d60043ac:	8d090000 	lw	t1,0(t0)
d60043b0:	27a40018 	addiu	a0,sp,24
d60043b4:	afa90018 	sw	t1,24(sp)
d60043b8:	8d07000c 	lw	a3,12(t0)
d60043bc:	afb20020 	sw	s2,32(sp)
d60043c0:	0d801057 	jal	d600415c <_vi_mem_data_in_capture_queue>
d60043c4:	afa7001c 	sw	a3,28(sp)
d60043c8:	14400008 	bnez	v0,d60043ec <vi_mem_update_frame+0x188>
d60043cc:	00000000 	nop
d60043d0:	02002021 	move	a0,s0
d60043d4:	8e100078 	lw	s0,120(s0)
d60043d8:	56000001 	bnezl	s0,d60043e0 <vi_mem_update_frame+0x17c>
d60043dc:	ac800078 	sw	zero,120(a0)
d60043e0:	8c9f007c 	lw	ra,124(a0)
d60043e4:	1000ffb6 	b	d60042c0 <vi_mem_update_frame+0x5c>
d60043e8:	ae7f008c 	sw	ra,140(s3)
d60043ec:	0d801076 	jal	d60041d8 <_vi_mem_data_out_capture_queue>
d60043f0:	27a40028 	addiu	a0,sp,40
d60043f4:	04400020 	bltz	v0,d6004478 <vi_mem_update_frame+0x214>
d60043f8:	8fae0030 	lw	t6,48(sp)
d60043fc:	27a40018 	addiu	a0,sp,24
d6004400:	000e7880 	sll	t7,t6,0x2
d6004404:	01f06021 	addu	t4,t7,s0
d6004408:	01d06821 	addu	t5,t6,s0
d600440c:	a1a0006c 	sb	zero,108(t5)
d6004410:	ad80008c 	sw	zero,140(t4)
d6004414:	0d801057 	jal	d600415c <_vi_mem_data_in_capture_queue>
d6004418:	01c0a021 	move	s4,t6
d600441c:	14400023 	bnez	v0,d60044ac <vi_mem_update_frame+0x248>
d6004420:	3c0fd600 	lui	t7,0xd600
d6004424:	8e190080 	lw	t9,128(s0)
d6004428:	27380001 	addiu	t8,t9,1
d600442c:	1000ffe8 	b	d60043d0 <vi_mem_update_frame+0x16c>
d6004430:	ae180080 	sw	t8,128(s0)
d6004434:	0d801076 	jal	d60041d8 <_vi_mem_data_out_capture_queue>
d6004438:	27a40028 	addiu	a0,sp,40
d600443c:	04400026 	bltz	v0,d60044d8 <vi_mem_update_frame+0x274>
d6004440:	8fa40030 	lw	a0,48(sp)
d6004444:	26d9750c 	addiu	t9,s6,29964
d6004448:	00048880 	sll	s1,a0,0x2
d600444c:	0239c021 	addu	t8,s1,t9
d6004450:	8f230080 	lw	v1,128(t9)
d6004454:	8f100030 	lw	s0,48(t8)
d6004458:	247f0001 	addiu	ra,v1,1
d600445c:	00992821 	addu	a1,a0,t9
d6004460:	24020003 	li	v0,3
d6004464:	a0a2006c 	sb	v0,108(a1)
d6004468:	af3f0080 	sw	ra,128(t9)
d600446c:	af300064 	sw	s0,100(t9)
d6004470:	1000ffb8 	b	d6004354 <vi_mem_update_frame+0xf0>
d6004474:	af00008c 	sw	zero,140(t8)
d6004478:	3c0cd600 	lui	t4,0xd600
d600447c:	3c0bd600 	lui	t3,0xd600
d6004480:	3c0ad600 	lui	t2,0xd600
d6004484:	25845f44 	addiu	a0,t4,24388
d6004488:	25655e2c 	addiu	a1,t3,24108
d600448c:	25475364 	addiu	a3,t2,21348
d6004490:	24060159 	li	a2,345
d6004494:	0d8012ee 	jal	d6004bb8 <printf>
d6004498:	afa20010 	sw	v0,16(sp)
d600449c:	0d801093 	jal	d600424c <_vi_mem_print_buf_status>
d60044a0:	00000000 	nop
d60044a4:	1000ffac 	b	d6004358 <vi_mem_update_frame+0xf4>
d60044a8:	2402ffff 	li	v0,-1
d60044ac:	3c0ed600 	lui	t6,0xd600
d60044b0:	3c0dd600 	lui	t5,0xd600
d60044b4:	25e45f14 	addiu	a0,t7,24340
d60044b8:	25c55e2c 	addiu	a1,t6,24108
d60044bc:	25a75364 	addiu	a3,t5,21348
d60044c0:	0d8012ee 	jal	d6004bb8 <printf>
d60044c4:	24060163 	li	a2,355
d60044c8:	0d801093 	jal	d600424c <_vi_mem_print_buf_status>
d60044cc:	00000000 	nop
d60044d0:	1000ffa1 	b	d6004358 <vi_mem_update_frame+0xf4>
d60044d4:	2402ffff 	li	v0,-1
d60044d8:	3c09d600 	lui	t1,0xd600
d60044dc:	3c08d600 	lui	t0,0xd600
d60044e0:	3c07d600 	lui	a3,0xd600
d60044e4:	25245f84 	addiu	a0,t1,24452
d60044e8:	25055e2c 	addiu	a1,t0,24108
d60044ec:	24e75364 	addiu	a3,a3,21348
d60044f0:	240601a0 	li	a2,416
d60044f4:	0d8012ee 	jal	d6004bb8 <printf>
d60044f8:	afa20010 	sw	v0,16(sp)
d60044fc:	1000ffe7 	b	d600449c <vi_mem_update_frame+0x238>
d6004500:	00000000 	nop

d6004504 <_vi_mem_data_in_mmm_queue>:
d6004504:	3c0ad600 	lui	t2,0xd600
d6004508:	3c06d600 	lui	a2,0xd600
d600450c:	8d427404 	lw	v0,29700(t2)
d6004510:	8cc5756c 	lw	a1,30060(a2)
d6004514:	24490001 	addiu	t1,v0,1
d6004518:	0045182a 	slt	v1,v0,a1
d600451c:	3c0bd600 	lui	t3,0xd600
d6004520:	00803821 	move	a3,a0
d6004524:	10600014 	beqz	v1,d6004578 <_vi_mem_data_in_mmm_queue+0x74>
d6004528:	2402ffff 	li	v0,-1
d600452c:	8d627408 	lw	v0,29704(t3)
d6004530:	8c880008 	lw	t0,8(a0)
d6004534:	00021840 	sll	v1,v0,0x1
d6004538:	24440001 	addiu	a0,v0,1
d600453c:	0062c821 	addu	t9,v1,v0
d6004540:	3c18d600 	lui	t8,0xd600
d6004544:	8ced0000 	lw	t5,0(a3)
d6004548:	00197080 	sll	t6,t9,0x2
d600454c:	8ce70004 	lw	a3,4(a3)
d6004550:	0085282b 	sltu	a1,a0,a1
d6004554:	270f74f4 	addiu	t7,t8,29940
d6004558:	01cf6021 	addu	t4,t6,t7
d600455c:	0005200a 	movz	a0,zero,a1
d6004560:	ad880008 	sw	t0,8(t4)
d6004564:	ad497404 	sw	t1,29700(t2)
d6004568:	ad647408 	sw	a0,29704(t3)
d600456c:	ad8d0000 	sw	t5,0(t4)
d6004570:	ad870004 	sw	a3,4(t4)
d6004574:	00001021 	move	v0,zero
d6004578:	03e00008 	jr	ra
d600457c:	00000000 	nop

d6004580 <_vi_mem_data_out_mmm_queue>:
d6004580:	3c09d600 	lui	t1,0xd600
d6004584:	8d227404 	lw	v0,29700(t1)
d6004588:	3c0ad600 	lui	t2,0xd600
d600458c:	00803821 	move	a3,a0
d6004590:	2448ffff 	addiu	t0,v0,-1
d6004594:	18400015 	blez	v0,d60045ec <_vi_mem_data_out_mmm_queue+0x6c>
d6004598:	2406ffff 	li	a2,-1
d600459c:	8d467400 	lw	a2,29696(t2)
d60045a0:	3c18d600 	lui	t8,0xd600
d60045a4:	00061040 	sll	v0,a2,0x1
d60045a8:	0046c821 	addu	t9,v0,a2
d60045ac:	00197080 	sll	t6,t9,0x2
d60045b0:	270f74f4 	addiu	t7,t8,29940
d60045b4:	01cf6821 	addu	t5,t6,t7
d60045b8:	24c40001 	addiu	a0,a2,1
d60045bc:	8dac0000 	lw	t4,0(t5)
d60045c0:	8da60008 	lw	a2,8(t5)
d60045c4:	8dab0004 	lw	t3,4(t5)
d60045c8:	acec0000 	sw	t4,0(a3)
d60045cc:	aceb0004 	sw	t3,4(a3)
d60045d0:	ace60008 	sw	a2,8(a3)
d60045d4:	3c07d600 	lui	a3,0xd600
d60045d8:	8ce5756c 	lw	a1,30060(a3)
d60045dc:	ad287404 	sw	t0,29700(t1)
d60045e0:	0085182b 	sltu	v1,a0,a1
d60045e4:	0003200a 	movz	a0,zero,v1
d60045e8:	ad447400 	sw	a0,29696(t2)
d60045ec:	03e00008 	jr	ra
d60045f0:	00c01021 	move	v0,a2

d60045f4 <vi_mem_get_frame>:
d60045f4:	27bdffb0 	addiu	sp,sp,-80
d60045f8:	afb30044 	sw	s3,68(sp)
d60045fc:	afb1003c 	sw	s1,60(sp)
d6004600:	afbf0048 	sw	ra,72(sp)
d6004604:	afb20040 	sw	s2,64(sp)
d6004608:	afb00038 	sw	s0,56(sp)
d600460c:	00808821 	move	s1,a0
d6004610:	00a09821 	move	s3,a1
d6004614:	41706000 	di	s0
d6004618:	000000c0 	ehb
d600461c:	0d801076 	jal	d60041d8 <_vi_mem_data_out_capture_queue>
d6004620:	27a40018 	addiu	a0,sp,24
d6004624:	04400025 	bltz	v0,d60046bc <vi_mem_get_frame+0xc8>
d6004628:	3c02d600 	lui	v0,0xd600
d600462c:	0d801141 	jal	d6004504 <_vi_mem_data_in_mmm_queue>
d6004630:	27a40018 	addiu	a0,sp,24
d6004634:	1440004e 	bnez	v0,d6004770 <vi_mem_get_frame+0x17c>
d6004638:	8fa90020 	lw	t1,32(sp)
d600463c:	3c05d600 	lui	a1,0xd600
d6004640:	24af750c 	addiu	t7,a1,29964
d6004644:	8fa7001c 	lw	a3,28(sp)
d6004648:	8fa20018 	lw	v0,24(sp)
d600464c:	00093080 	sll	a2,t1,0x2
d6004650:	012f2021 	addu	a0,t1,t7
d6004654:	24080004 	li	t0,4
d6004658:	a088006c 	sb	t0,108(a0)
d600465c:	00cf1821 	addu	v1,a2,t7
d6004660:	8df80080 	lw	t8,128(t7)
d6004664:	8dff0084 	lw	ra,132(t7)
d6004668:	ae620000 	sw	v0,0(s3)
d600466c:	ae670004 	sw	a3,4(s3)
d6004670:	8c79008c 	lw	t9,140(v1)
d6004674:	8c720030 	lw	s2,48(v1)
d6004678:	031f8823 	subu	s1,t8,ra
d600467c:	ae79000c 	sw	t9,12(s3)
d6004680:	adf80084 	sw	t8,132(t7)
d6004684:	ae720008 	sw	s2,8(s3)
d6004688:	adf10088 	sw	s1,136(t7)
d600468c:	40016000 	mfc0	at,c0_status
d6004690:	7e010004 	ins	at,s0,0x0,0x1
d6004694:	40816000 	mtc0	at,c0_status
d6004698:	000000c0 	ehb
d600469c:	8fbf0048 	lw	ra,72(sp)
d60046a0:	8fb30044 	lw	s3,68(sp)
d60046a4:	8fb20040 	lw	s2,64(sp)
d60046a8:	8fb1003c 	lw	s1,60(sp)
d60046ac:	8fb00038 	lw	s0,56(sp)
d60046b0:	00001021 	move	v0,zero
d60046b4:	03e00008 	jr	ra
d60046b8:	27bd0050 	addiu	sp,sp,80
d60046bc:	2452750c 	addiu	s2,v0,29964
d60046c0:	24030001 	li	v1,1
d60046c4:	1223001e 	beq	s1,v1,d6004740 <vi_mem_get_frame+0x14c>
d60046c8:	ae430078 	sw	v1,120(s2)
d60046cc:	40016000 	mfc0	at,c0_status
d60046d0:	7e010004 	ins	at,s0,0x0,0x1
d60046d4:	40816000 	mtc0	at,c0_status
d60046d8:	000000c0 	ehb
d60046dc:	00008021 	move	s0,zero
d60046e0:	3411c350 	li	s1,0xc350
d60046e4:	24040001 	li	a0,1
d60046e8:	0d8012f4 	jal	d6004bd0 <udelay>
d60046ec:	26100001 	addiu	s0,s0,1
d60046f0:	0230202a 	slt	a0,s1,s0
d60046f4:	14800033 	bnez	a0,d60047c4 <vi_mem_get_frame+0x1d0>
d60046f8:	3c0ad600 	lui	t2,0xd600
d60046fc:	8e450078 	lw	a1,120(s2)
d6004700:	14a0fff9 	bnez	a1,d60046e8 <vi_mem_get_frame+0xf4>
d6004704:	24040001 	li	a0,1
d6004708:	41706000 	di	s0
d600470c:	000000c0 	ehb
d6004710:	0d801076 	jal	d60041d8 <_vi_mem_data_out_capture_queue>
d6004714:	27a40018 	addiu	a0,sp,24
d6004718:	0441ffc4 	bgez	v0,d600462c <vi_mem_get_frame+0x38>
d600471c:	3c06d600 	lui	a2,0xd600
d6004720:	3c08d600 	lui	t0,0xd600
d6004724:	3c07d600 	lui	a3,0xd600
d6004728:	24c55e2c 	addiu	a1,a2,24108
d600472c:	25046010 	addiu	a0,t0,24592
d6004730:	24e75378 	addiu	a3,a3,21368
d6004734:	240601ef 	li	a2,495
d6004738:	0d8012ee 	jal	d6004bb8 <printf>
d600473c:	afa20010 	sw	v0,16(sp)
d6004740:	40016000 	mfc0	at,c0_status
d6004744:	7e010004 	ins	at,s0,0x0,0x1
d6004748:	40816000 	mtc0	at,c0_status
d600474c:	000000c0 	ehb
d6004750:	2402ffff 	li	v0,-1
d6004754:	8fbf0048 	lw	ra,72(sp)
d6004758:	8fb30044 	lw	s3,68(sp)
d600475c:	8fb20040 	lw	s2,64(sp)
d6004760:	8fb1003c 	lw	s1,60(sp)
d6004764:	8fb00038 	lw	s0,56(sp)
d6004768:	03e00008 	jr	ra
d600476c:	27bd0050 	addiu	sp,sp,80
d6004770:	0d801160 	jal	d6004580 <_vi_mem_data_out_mmm_queue>
d6004774:	27a40028 	addiu	a0,sp,40
d6004778:	04400008 	bltz	v0,d600479c <vi_mem_get_frame+0x1a8>
d600477c:	8fab0030 	lw	t3,48(sp)
d6004780:	3c0ed600 	lui	t6,0xd600
d6004784:	25cc750c 	addiu	t4,t6,29964
d6004788:	000b6880 	sll	t5,t3,0x2
d600478c:	01ac4821 	addu	t1,t5,t4
d6004790:	016c5021 	addu	t2,t3,t4
d6004794:	a140006c 	sb	zero,108(t2)
d6004798:	ad20008c 	sw	zero,140(t1)
d600479c:	0d801141 	jal	d6004504 <_vi_mem_data_in_mmm_queue>
d60047a0:	27a40018 	addiu	a0,sp,24
d60047a4:	1040ffa5 	beqz	v0,d600463c <vi_mem_get_frame+0x48>
d60047a8:	8fa90020 	lw	t1,32(sp)
d60047ac:	40016000 	mfc0	at,c0_status
d60047b0:	7e010004 	ins	at,s0,0x0,0x1
d60047b4:	40816000 	mtc0	at,c0_status
d60047b8:	000000c0 	ehb
d60047bc:	1000ffe5 	b	d6004754 <vi_mem_get_frame+0x160>
d60047c0:	2402ffff 	li	v0,-1
d60047c4:	3c13d600 	lui	s3,0xd600
d60047c8:	3c10d600 	lui	s0,0xd600
d60047cc:	25445fd0 	addiu	a0,t2,24528
d60047d0:	26655e2c 	addiu	a1,s3,24108
d60047d4:	26075378 	addiu	a3,s0,21368
d60047d8:	0d8012ee 	jal	d6004bb8 <printf>
d60047dc:	240601e4 	li	a2,484
d60047e0:	1000ffdc 	b	d6004754 <vi_mem_get_frame+0x160>
d60047e4:	2402ffff 	li	v0,-1

d60047e8 <vi_mem_free_frame>:
d60047e8:	27bdffc8 	addiu	sp,sp,-56
d60047ec:	afb40030 	sw	s4,48(sp)
d60047f0:	afb20028 	sw	s2,40(sp)
d60047f4:	afbf0034 	sw	ra,52(sp)
d60047f8:	afb3002c 	sw	s3,44(sp)
d60047fc:	afb10024 	sw	s1,36(sp)
d6004800:	afb00020 	sw	s0,32(sp)
d6004804:	00809021 	move	s2,a0
d6004808:	2414ffff 	li	s4,-1
d600480c:	41736000 	di	s3
d6004810:	000000c0 	ehb
d6004814:	3c04d600 	lui	a0,0xd600
d6004818:	2482750c 	addiu	v0,a0,29964
d600481c:	8c430060 	lw	v1,96(v0)
d6004820:	04600017 	bltz	v1,d6004880 <vi_mem_free_frame+0x98>
d6004824:	00008821 	move	s1,zero
d6004828:	2490750c 	addiu	s0,a0,29964
d600482c:	8e050060 	lw	a1,96(s0)
d6004830:	10b10013 	beq	a1,s1,d6004880 <vi_mem_free_frame+0x98>
d6004834:	27a40010 	addiu	a0,sp,16
d6004838:	0d801160 	jal	d6004580 <_vi_mem_data_out_mmm_queue>
d600483c:	26310001 	addiu	s1,s1,1
d6004840:	0440000f 	bltz	v0,d6004880 <vi_mem_free_frame+0x98>
d6004844:	27a40010 	addiu	a0,sp,16
d6004848:	8fa50018 	lw	a1,24(sp)
d600484c:	00054080 	sll	t0,a1,0x2
d6004850:	01103021 	addu	a2,t0,s0
d6004854:	8cc70030 	lw	a3,48(a2)
d6004858:	50f20028 	beql	a3,s2,d60048fc <vi_mem_free_frame+0x114>
d600485c:	00b02021 	addu	a0,a1,s0
d6004860:	0d801141 	jal	d6004504 <_vi_mem_data_in_mmm_queue>
d6004864:	00000000 	nop
d6004868:	14400005 	bnez	v0,d6004880 <vi_mem_free_frame+0x98>
d600486c:	3c04d600 	lui	a0,0xd600
d6004870:	8e090060 	lw	t1,96(s0)
d6004874:	0131302a 	slt	a2,t1,s1
d6004878:	10c0ffec 	beqz	a2,d600482c <vi_mem_free_frame+0x44>
d600487c:	2490750c 	addiu	s0,a0,29964
d6004880:	40016000 	mfc0	at,c0_status
d6004884:	7e610004 	ins	at,s3,0x0,0x1
d6004888:	40816000 	mtc0	at,c0_status
d600488c:	000000c0 	ehb
d6004890:	16800009 	bnez	s4,d60048b8 <vi_mem_free_frame+0xd0>
d6004894:	02801021 	move	v0,s4
d6004898:	8fbf0034 	lw	ra,52(sp)
d600489c:	8fb40030 	lw	s4,48(sp)
d60048a0:	8fb3002c 	lw	s3,44(sp)
d60048a4:	8fb20028 	lw	s2,40(sp)
d60048a8:	8fb10024 	lw	s1,36(sp)
d60048ac:	8fb00020 	lw	s0,32(sp)
d60048b0:	03e00008 	jr	ra
d60048b4:	27bd0038 	addiu	sp,sp,56
d60048b8:	3c0cd600 	lui	t4,0xd600
d60048bc:	3c0bd600 	lui	t3,0xd600
d60048c0:	3c0ad600 	lui	t2,0xd600
d60048c4:	25846058 	addiu	a0,t4,24664
d60048c8:	25655e2c 	addiu	a1,t3,24108
d60048cc:	2547538c 	addiu	a3,t2,21388
d60048d0:	0d8012ee 	jal	d6004bb8 <printf>
d60048d4:	24060256 	li	a2,598
d60048d8:	02801021 	move	v0,s4
d60048dc:	8fbf0034 	lw	ra,52(sp)
d60048e0:	8fb40030 	lw	s4,48(sp)
d60048e4:	8fb3002c 	lw	s3,44(sp)
d60048e8:	8fb20028 	lw	s2,40(sp)
d60048ec:	8fb10024 	lw	s1,36(sp)
d60048f0:	8fb00020 	lw	s0,32(sp)
d60048f4:	03e00008 	jr	ra
d60048f8:	27bd0038 	addiu	sp,sp,56
d60048fc:	0000a021 	move	s4,zero
d6004900:	a080006c 	sb	zero,108(a0)
d6004904:	1000ffde 	b	d6004880 <vi_mem_free_frame+0x98>
d6004908:	acc0008c 	sw	zero,140(a2)

d600490c <vi_mem_reset_preview_buf_cnt>:
d600490c:	27bdffd0 	addiu	sp,sp,-48
d6004910:	3c05d600 	lui	a1,0xd600
d6004914:	afb30024 	sw	s3,36(sp)
d6004918:	afb20020 	sw	s2,32(sp)
d600491c:	afbf002c 	sw	ra,44(sp)
d6004920:	afb40028 	sw	s4,40(sp)
d6004924:	afb1001c 	sw	s1,28(sp)
d6004928:	afb00018 	sw	s0,24(sp)
d600492c:	24b2750c 	addiu	s2,a1,29964
d6004930:	8e4300b4 	lw	v1,180(s2)
d6004934:	0083102b 	sltu	v0,a0,v1
d6004938:	14400048 	bnez	v0,d6004a5c <vi_mem_reset_preview_buf_cnt+0x150>
d600493c:	00809821 	move	s3,a0
d6004940:	8e4600b0 	lw	a2,176(s2)
d6004944:	00c4202b 	sltu	a0,a2,a0
d6004948:	14800045 	bnez	a0,d6004a60 <vi_mem_reset_preview_buf_cnt+0x154>
d600494c:	3c0dd600 	lui	t5,0xd600
d6004950:	8e4e0054 	lw	t6,84(s2)
d6004954:	51c00082 	beqzl	t6,d6004b60 <vi_mem_reset_preview_buf_cnt+0x254>
d6004958:	3c13d600 	lui	s3,0xd600
d600495c:	8e430058 	lw	v1,88(s2)
d6004960:	1073005a 	beq	v1,s3,d6004acc <vi_mem_reset_preview_buf_cnt+0x1c0>
d6004964:	00001021 	move	v0,zero
d6004968:	10600014 	beqz	v1,d60049bc <vi_mem_reset_preview_buf_cnt+0xb0>
d600496c:	00008821 	move	s1,zero
d6004970:	0240a021 	move	s4,s2
d6004974:	10000005 	b	d600498c <vi_mem_reset_preview_buf_cnt+0x80>
d6004978:	02408021 	move	s0,s2
d600497c:	8e9f0058 	lw	ra,88(s4)
d6004980:	023fc82b 	sltu	t9,s1,ra
d6004984:	1320000d 	beqz	t9,d60049bc <vi_mem_reset_preview_buf_cnt+0xb0>
d6004988:	26100004 	addiu	s0,s0,4
d600498c:	8e18000c 	lw	t8,12(s0)
d6004990:	26310001 	addiu	s1,s1,1
d6004994:	1300fff9 	beqz	t8,d600497c <vi_mem_reset_preview_buf_cnt+0x70>
d6004998:	03002021 	move	a0,t8
d600499c:	0d8012fa 	jal	d6004be8 <free_dma>
d60049a0:	00000000 	nop
d60049a4:	8e9f0058 	lw	ra,88(s4)
d60049a8:	ae00000c 	sw	zero,12(s0)
d60049ac:	023fc82b 	sltu	t9,s1,ra
d60049b0:	ae000030 	sw	zero,48(s0)
d60049b4:	1720fff5 	bnez	t9,d600498c <vi_mem_reset_preview_buf_cnt+0x80>
d60049b8:	26100004 	addiu	s0,s0,4
d60049bc:	1260000f 	beqz	s3,d60049fc <vi_mem_reset_preview_buf_cnt+0xf0>
d60049c0:	00008821 	move	s1,zero
d60049c4:	3c021fff 	lui	v0,0x1fff
d60049c8:	3454ffff 	ori	s4,v0,0xffff
d60049cc:	02408021 	move	s0,s2
d60049d0:	0d8012f7 	jal	d6004bdc <malloc_dma>
d60049d4:	8e440054 	lw	a0,84(s2)
d60049d8:	00542024 	and	a0,v0,s4
d60049dc:	10800007 	beqz	a0,d60049fc <vi_mem_reset_preview_buf_cnt+0xf0>
d60049e0:	00000000 	nop
d60049e4:	26310001 	addiu	s1,s1,1
d60049e8:	0233282b 	sltu	a1,s1,s3
d60049ec:	ae02000c 	sw	v0,12(s0)
d60049f0:	ae040030 	sw	a0,48(s0)
d60049f4:	14a0fff6 	bnez	a1,d60049d0 <vi_mem_reset_preview_buf_cnt+0xc4>
d60049f8:	26100004 	addiu	s0,s0,4
d60049fc:	16330048 	bne	s1,s3,d6004b20 <vi_mem_reset_preview_buf_cnt+0x214>
d6004a00:	ae510058 	sw	s1,88(s2)
d6004a04:	8e500030 	lw	s0,48(s2)
d6004a08:	8e440054 	lw	a0,84(s2)
d6004a0c:	02602821 	move	a1,s3
d6004a10:	24060007 	li	a2,7
d6004a14:	24070002 	li	a3,2
d6004a18:	ae500064 	sw	s0,100(s2)
d6004a1c:	0d800ee1 	jal	d6003b84 <vi_mem_set_frame>
d6004a20:	ae500068 	sw	s0,104(s2)
d6004a24:	04400031 	bltz	v0,d6004aec <vi_mem_reset_preview_buf_cnt+0x1e0>
d6004a28:	3c0ad600 	lui	t2,0xd600
d6004a2c:	02602821 	move	a1,s3
d6004a30:	0d8012ee 	jal	d6004bb8 <printf>
d6004a34:	254460d8 	addiu	a0,t2,24792
d6004a38:	8fbf002c 	lw	ra,44(sp)
d6004a3c:	8fb40028 	lw	s4,40(sp)
d6004a40:	8fb30024 	lw	s3,36(sp)
d6004a44:	8fb20020 	lw	s2,32(sp)
d6004a48:	8fb1001c 	lw	s1,28(sp)
d6004a4c:	8fb00018 	lw	s0,24(sp)
d6004a50:	00001021 	move	v0,zero
d6004a54:	03e00008 	jr	ra
d6004a58:	27bd0030 	addiu	sp,sp,48
d6004a5c:	3c0dd600 	lui	t5,0xd600
d6004a60:	3c0cd600 	lui	t4,0xd600
d6004a64:	25b15e2c 	addiu	s1,t5,24108
d6004a68:	259053a0 	addiu	s0,t4,21408
d6004a6c:	3c0bd600 	lui	t3,0xd600
d6004a70:	256460fc 	addiu	a0,t3,24828
d6004a74:	02202821 	move	a1,s1
d6004a78:	24060384 	li	a2,900
d6004a7c:	02003821 	move	a3,s0
d6004a80:	0d8012ee 	jal	d6004bb8 <printf>
d6004a84:	afb30010 	sw	s3,16(sp)
d6004a88:	8e4900b4 	lw	t1,180(s2)
d6004a8c:	3c0ad600 	lui	t2,0xd600
d6004a90:	2544614c 	addiu	a0,t2,24908
d6004a94:	02202821 	move	a1,s1
d6004a98:	24060385 	li	a2,901
d6004a9c:	02003821 	move	a3,s0
d6004aa0:	0d8012ee 	jal	d6004bb8 <printf>
d6004aa4:	afa90010 	sw	t1,16(sp)
d6004aa8:	3c07d600 	lui	a3,0xd600
d6004aac:	8e4800b0 	lw	t0,176(s2)
d6004ab0:	24e46180 	addiu	a0,a3,24960
d6004ab4:	02202821 	move	a1,s1
d6004ab8:	02003821 	move	a3,s0
d6004abc:	24060386 	li	a2,902
d6004ac0:	0d8012ee 	jal	d6004bb8 <printf>
d6004ac4:	afa80010 	sw	t0,16(sp)
d6004ac8:	2402ffff 	li	v0,-1
d6004acc:	8fbf002c 	lw	ra,44(sp)
d6004ad0:	8fb40028 	lw	s4,40(sp)
d6004ad4:	8fb30024 	lw	s3,36(sp)
d6004ad8:	8fb20020 	lw	s2,32(sp)
d6004adc:	8fb1001c 	lw	s1,28(sp)
d6004ae0:	8fb00018 	lw	s0,24(sp)
d6004ae4:	03e00008 	jr	ra
d6004ae8:	27bd0030 	addiu	sp,sp,48
d6004aec:	3c09d600 	lui	t1,0xd600
d6004af0:	3c07d600 	lui	a3,0xd600
d6004af4:	3c11d600 	lui	s1,0xd600
d6004af8:	24e55e2c 	addiu	a1,a3,24108
d6004afc:	25245e84 	addiu	a0,t1,24196
d6004b00:	262753a0 	addiu	a3,s1,21408
d6004b04:	240603c1 	li	a2,961
d6004b08:	0d8012ee 	jal	d6004bb8 <printf>
d6004b0c:	afa20010 	sw	v0,16(sp)
d6004b10:	0d800f0c 	jal	d6003c30 <vi_mem_exit>
d6004b14:	00000000 	nop
d6004b18:	1000ffec 	b	d6004acc <vi_mem_reset_preview_buf_cnt+0x1c0>
d6004b1c:	2402ffff 	li	v0,-1
d6004b20:	8e480054 	lw	t0,84(s2)
d6004b24:	3c03d600 	lui	v1,0xd600
d6004b28:	3c06d600 	lui	a2,0xd600
d6004b2c:	3c04d600 	lui	a0,0xd600
d6004b30:	0008a282 	srl	s4,t0,0xa
d6004b34:	24c55e2c 	addiu	a1,a2,24108
d6004b38:	24845ec0 	addiu	a0,a0,24256
d6004b3c:	246753a0 	addiu	a3,v1,21408
d6004b40:	240603b4 	li	a2,948
d6004b44:	afb40010 	sw	s4,16(sp)
d6004b48:	0d8012ee 	jal	d6004bb8 <printf>
d6004b4c:	afb10014 	sw	s1,20(sp)
d6004b50:	0d800f0c 	jal	d6003c30 <vi_mem_exit>
d6004b54:	00000000 	nop
d6004b58:	1000ffdc 	b	d6004acc <vi_mem_reset_preview_buf_cnt+0x1c0>
d6004b5c:	2402ffff 	li	v0,-1
d6004b60:	3c12d600 	lui	s2,0xd600
d6004b64:	3c0fd600 	lui	t7,0xd600
d6004b68:	26646098 	addiu	a0,s3,24728
d6004b6c:	26455e2c 	addiu	a1,s2,24108
d6004b70:	25e753a0 	addiu	a3,t7,21408
d6004b74:	2406038c 	li	a2,908
d6004b78:	0d8012ee 	jal	d6004bb8 <printf>
d6004b7c:	afa00010 	sw	zero,16(sp)
d6004b80:	1000ffd2 	b	d6004acc <vi_mem_reset_preview_buf_cnt+0x1c0>
d6004b84:	2402ffff 	li	v0,-1

d6004b88 <os_sem_create>:
d6004b88:	3c030001 	lui	v1,0x1
d6004b8c:	3463001d 	ori	v1,v1,0x1d
d6004b90:	0000000c 	syscall	# syscall 0x0001001d OSSemCreate

d6004b94 <os_sem_del>:
d6004b94:	3c030001 	lui	v1,0x1
d6004b98:	3463001e 	ori	v1,v1,0x1e
d6004b9c:	0000000c 	syscall	# syscall 0x0001001e OSSemDel

d6004ba0 <os_sem_pend>:
d6004ba0:	3c030001 	lui	v1,0x1
d6004ba4:	3463001f 	ori	v1,v1,0x1f
d6004ba8:	0000000c 	syscall	# syscall 0x0001001f OSSemPend

d6004bac <os_sem_post>:
d6004bac:	3c030001 	lui	v1,0x1
d6004bb0:	34630020 	ori	v1,v1,0x20
d6004bb4:	0000000c 	syscall	# syscall 0x00010020 OSSemPost

d6004bb8 <printf>:
d6004bb8:	3c030001 	lui	v1,0x1
d6004bbc:	34630032 	ori	v1,v1,0x32
d6004bc0:	0000000c 	syscall	# syscall 0x00010032 printf

d6004bc4 <mdelay>:
d6004bc4:	3c030001 	lui	v1,0x1
d6004bc8:	34630035 	ori	v1,v1,0x35
d6004bcc:	0000000c 	syscall	# syscall 0x00010035 mdelay

d6004bd0 <udelay>:
d6004bd0:	3c030001 	lui	v1,0x1
d6004bd4:	34630036 	ori	v1,v1,0x36
d6004bd8:	0000000c 	syscall	# syscall 0x00010036 udelay

d6004bdc <malloc_dma>:
d6004bdc:	3c030001 	lui	v1,0x1
d6004be0:	3463003c 	ori	v1,v1,0x3c
d6004be4:	0000000c 	syscall	# syscall 0x0001003c kmalloc

d6004be8 <free_dma>:
d6004be8:	3c030001 	lui	v1,0x1
d6004bec:	3463003d 	ori	v1,v1,0x3d
d6004bf0:	0000000c 	syscall	# syscall 0x0001003d kfree

d6004bf4 <request_irq>:
d6004bf4:	3c030002 	lui	v1,0x2
d6004bf8:	34630017 	ori	v1,v1,0x17
d6004bfc:	0000000c 	syscall	# syscall 0x00020017 request_irq

d6004c00 <free_irq>:
d6004c00:	3c030002 	lui	v1,0x2
d6004c04:	34630018 	ori	v1,v1,0x18
d6004c08:	0000000c 	syscall	# syscall 0x00020018 free_irq

d6004c0c <get_dma_chan>:
d6004c0c:	3c030002 	lui	v1,0x2
d6004c10:	3463001b 	ori	v1,v1,0x1b
d6004c14:	0000000c 	syscall	# syscall 0x0002001b get_dma_chan

d6004c18 <register_chrdev>:
d6004c18:	3c030002 	lui	v1,0x2
d6004c1c:	34630025 	ori	v1,v1,0x25
d6004c20:	0000000c 	syscall	# syscall 0x00020025 register_chrdev

d6004c24 <unregister_chrdev>:
d6004c24:	3c030002 	lui	v1,0x2
d6004c28:	34630026 	ori	v1,v1,0x26
d6004c2c:	0000000c 	syscall	# syscall 0x00020026 unregister_chrdev

d6004c30 <driver_register>:
d6004c30:	3c030002 	lui	v1,0x2
d6004c34:	34630032 	ori	v1,v1,0x32
d6004c38:	0000000c 	syscall	# syscall 0x00020032 driver_register

d6004c3c <driver_unregister>:
d6004c3c:	3c030002 	lui	v1,0x2
d6004c40:	34630033 	ori	v1,v1,0x33
d6004c44:	0000000c 	syscall	# syscall 0x00020033 driver_unregister

d6004c48 <kernel_sym>:
d6004c48:	3c030002 	lui	v1,0x2
d6004c4c:	3463003e 	ori	v1,v1,0x3e
d6004c50:	0000000c 	syscall	# syscall 0x0002003e kernel_sym

d6004c54 <multip_get_pinowner>:
d6004c54:	3c03001a 	lui	v1,0x1a
d6004c58:	34630002 	ori	v1,v1,0x2
d6004c5c:	0000000c 	syscall	# syscall 0x001a0002 multip_get_pinowner

d6004c60 <multip_release_pinowner>:
d6004c60:	3c03001a 	lui	v1,0x1a
d6004c64:	34630003 	ori	v1,v1,0x3
d6004c68:	0000000c 	syscall	# syscall 0x001a0003 multip_release_pinowner

d6004c6c <enable_module_clk>:
d6004c6c:	3c03001a 	lui	v1,0x1a
d6004c70:	34630004 	ori	v1,v1,0x4
d6004c74:	0000000c 	syscall	# syscall 0x001a0004 enable_module_clk

d6004c78 <disable_module_clk>:
d6004c78:	3c03001a 	lui	v1,0x1a
d6004c7c:	34630005 	ori	v1,v1,0x5
d6004c80:	0000000c 	syscall	# syscall 0x001a0005 disable_module_clk

d6004c84 <get_gpio>:
d6004c84:	3c03001a 	lui	v1,0x1a
d6004c88:	34630009 	ori	v1,v1,0x9
d6004c8c:	0000000c 	syscall	# syscall 0x001a0009 get_gpio

d6004c90 <__func__.1>:
d6004c90:	5f69765f 5f747865 5f646f6d 5f746573     _vi_ext_mod_set_
d6004ca0:	00676572                                reg.

d6004ca4 <__func__.0>:
d6004ca4:	655f6976 6d5f7478 735f646f 705f7465     vi_ext_mod_set_p
d6004cb4:	665f7869 0000746d                       ix_fmt..

d6004cbc <__func__.2>:
d6004cbc:	655f6976 6d5f7478 735f646f 735f7465     vi_ext_mod_set_s
d6004ccc:	69636570 6d5f6c61 0065646f              pecial_mode.

d6004cd8 <__func__.3>:
d6004cd8:	655f6976 6d5f7478 735f646f 625f7465     vi_ext_mod_set_b
d6004ce8:	68676972 73656e74 00000073 d6000c78     rightness...x...
d6004cf8:	d6000ca0 d6000cc8 d6000cf0 d6000d18     ................
d6004d08:	d6000d40 d6000c44                       @...D...

d6004d10 <__func__.4>:
d6004d10:	655f6976 6d5f7478 735f646f 775f7465     vi_ext_mod_set_w
d6004d20:	65746968 6c61625f 65636e61 00000000     hite_balance....
d6004d30:	d6000f50 d6000ed4 d6000e58 d6000dd0     P.......X.......
d6004d40:	d6000dd0                                ....

d6004d44 <__func__.5>:
d6004d44:	655f6976 6d5f7478 735f646f 635f7465     vi_ext_mod_set_c
d6004d54:	72746e6f 00747361 d6001074 d600109c     ontrast.t.......
d6004d64:	d60010c4 d60010ec d6001114 d600113c     ............<...
d6004d74:	d6001040                                @...

d6004d78 <__func__.6>:
d6004d78:	655f6976 6d5f7478 735f646f 725f7465     vi_ext_mod_set_r
d6004d88:	00007365                                es..

d6004d8c <__func__.7>:
d6004d8c:	655f6976 6d5f7478 695f646f 0074696e     vi_ext_mod_init.

d6004d9c <__func__.8>:
d6004d9c:	5f69765f 5f747865 5f646f6d 5f746567     _vi_ext_mod_get_
d6004dac:	00676572                                reg.

d6004db0 <__func__.4>:
d6004db0:	6961775f 63745f74 00000062              _wait_tcb...

d6004dbc <__func__.5>:
d6004dbc:	5f633269 706f7473 00000000              i2c_stop....

d6004dc8 <__func__.3>:
d6004dc8:	5f633269 64616572 7479625f 00000065     i2c_read_byte...

d6004dd8 <__func__.2>:
d6004dd8:	5f633269 73747570 00000000              i2c_puts....

d6004de4 <__func__.1>:
d6004de4:	5f633269 73746567 00000000              i2c_gets....

d6004df0 <__func__.0>:
d6004df0:	5f633269 74696e69 00000000              i2c_init....

d6004dfc <__func__.0>:
d6004dfc:	625f6976 6f635f74 65735f6e 69705f74     vi_bt_con_set_pi
d6004e0c:	6d665f78 00000074                       x_fmt...

d6004e14 <__func__.1>:
d6004e14:	645f6976 735f616d 705f7465 6d617261     vi_dma_set_param
d6004e24:	00000000                                ....

d6004e28 <__func__.0>:
d6004e28:	645f6976 775f616d 00746961              vi_dma_wait.

d6004e34 <__func__.0>:
d6004e34:	6d5f6976 6c75646f 6e695f65 00007469     vi_module_init..

d6004e44 <__func__.6>:
d6004e44:	6f5f6976 5f6e6570 656e6e69 00000072     vi_open_inner...

d6004e54 <__FUNCTION__.7>:
d6004e54:	6f5f6976 5f6e6570 656e6e69 00000072     vi_open_inner...

d6004e64 <__func__.5>:
d6004e64:	725f6976 61656c65 695f6573 72656e6e     vi_release_inner
d6004e74:	00000000                                ....

d6004e78 <__func__.0>:
d6004e78:	695f6976 6c74636f 6e6e695f 00007265     vi_ioctl_inner..

d6004e88 <__func__.1>:
d6004e88:	5f69765f 5f746573 65786970 6f665f6c     _vi_set_pixel_fo
d6004e98:	74616d72 00000000                       rmat....

d6004ea0 <__func__.2>:
d6004ea0:	5f69765f 5f746573 6f736572 6974756c     _vi_set_resoluti
d6004eb0:	00006e6f                                on..

d6004eb4 <__func__.3>:
d6004eb4:	5f69765f 5f746573 6d6f6f7a 7061635f     _vi_set_zoom_cap
d6004ec4:	65727574 00000000                       ture....

d6004ecc <__func__.4>:
d6004ecc:	5f69765f 5f746573 6b726f77 646f6d5f     _vi_set_work_mod
d6004edc:	00000065 d6003568 d600339c d600339c     e...h5...3...3..
d6004eec:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d6004efc:	d600339c d6003540 d6003518 d60031fc     .3..@5...5...1..
d6004f0c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d6004f1c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d6004f2c:	d600339c d600339c d600372c d60036dc     .3...3..,7...6..
d6004f3c:	d60036d4 d60036c4 d600339c d600339c     .6...6...3...3..
d6004f4c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d6004f5c:	d600339c d60036b0 d6003650 d600339c     .3...6..P6...3..
d6004f6c:	d600339c d600339c d600339c d6003618     .3...3...3...6..
d6004f7c:	d6003608 d600339c d6003828 d6003818     .6...3..(8...8..
d6004f8c:	d6003808 d60037f8 d60037e8 d60037d8     .8...7...7...7..
d6004f9c:	d60037c8 d60037b8 d60038b4 d60038a4     .7...7...8...8..
d6004fac:	d6003894 d6003884 d60037a8 d600339c     .8...8...7...3..
d6004fbc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d6004fcc:	d6003758 d6003744 d6003734 d600339c     X7..D7..47...3..
d6004fdc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d6004fec:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d6004ffc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600500c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600501c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600502c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600503c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600504c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600505c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600506c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600507c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600508c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600509c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60050ac:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60050bc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60050cc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60050dc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60050ec:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60050fc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600510c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600511c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600512c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600513c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600514c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600515c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600516c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600517c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600518c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600519c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60051ac:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60051bc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60051cc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60051dc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60051ec:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60051fc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600520c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600521c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600522c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600523c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600524c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600525c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600526c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600527c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600528c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600529c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60052ac:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60052bc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60052cc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60052dc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d60052ec:	d600339c d600339c d600339c d6003370     .3...3...3..p3..
d60052fc:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600530c:	d600339c d600339c d600339c d600339c     .3...3...3...3..
d600531c:	d600339c d600343c d6003410              .3..<4...4..

d6005328 <__func__.4>:
d6005328:	6d5f6976 735f6d65 665f7465 656d6172     vi_mem_set_frame
d6005338:	00000000                                ....

d600533c <__func__.5>:
d600533c:	6d5f6976 695f6d65 0074696e d6003f5c     vi_mem_init.\?..
d600534c:	d6003f50 d6003f34 d6003f10 d6003f10     P?..4?...?...?..
d600535c:	d6003ddc d6003ee4                       .=...>..

d6005364 <__func__.3>:
d6005364:	6d5f6976 755f6d65 74616470 72665f65     vi_mem_update_fr
d6005374:	00656d61                                ame.

d6005378 <__func__.2>:
d6005378:	6d5f6976 675f6d65 665f7465 656d6172     vi_mem_get_frame
d6005388:	00000000                                ....

d600538c <__func__.1>:
d600538c:	6d5f6976 665f6d65 5f656572 6d617266     vi_mem_free_fram
d600539c:	00000065                                e...

d60053a0 <__func__.0>:
d60053a0:	6d5f6976 725f6d65 74657365 6572705f     vi_mem_reset_pre
d60053b0:	77656976 6675625f 746e635f 00000000     view_buf_cnt....
d60053c0:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d60053d0:	2c64252c 2d2d7325 7473202d 20747261     ,%d,%s--- start 
d60053e0:	0a727265 00000000 736e6573 6c5f726f     err.....sensor_l
d60053f0:	632f6269 5f736f6d 5f773033 30377868     ib/cmos_30w_hx70
d6005400:	65725f34 73726576 696c5f65 6f61706e     4_reverse_linpao
d6005410:	5f69762f 5f747865 2e646f6d 00000063     /vi_ext_mod.c...
d6005420:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6005430:	2c64252c 2d2d7325 7277202d 20657469     ,%d,%s--- write 
d6005440:	0a727265 00000000 4f525245 72652852     err.....ERROR(er
d6005450:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d6005460:	6573202d 65732074 726f736e 646f6d20     - set sensor mod
d6005470:	20656c75 65786970 6d66206c 766f2074     ule pixel fmt ov
d6005480:	72207265 65676e61 000a0a21 4f525245     er range!...ERRO
d6005490:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d60054a0:	2d2d7325 6573202d 70732074 61696365     %s--- set specia
d60054b0:	6665206c 74636566 65766f20 61722072     l effect over ra
d60054c0:	2165676e 00000a0a 4f525245 72652852     nge!....ERROR(er
d60054d0:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d60054e0:	6573202d 72622074 74686769 7373656e     - set brightness
d60054f0:	65766f20 61722072 2165676e 00000a0a      over range!....
d6005500:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6005510:	2c64252c 2d2d7325 6573202d 68772074     ,%d,%s--- set wh
d6005520:	20657469 616c6162 2065636e 7265766f     ite balance over
d6005530:	6e617220 0a216567 0000000a 4f525245      range!.....ERRO
d6005540:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d6005550:	2d2d7325 6573202d 6f632074 6172746e     %s--- set contra
d6005560:	6f207473 20726576 676e6172 0a0a2165     st over range!..
d6005570:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d6005580:	73252d29 2c64252c 2d2d7325 3269202d     )-%s,%d,%s--- i2
d6005590:	72652063 20726f72 6c696877 65732065     c error while se
d60055a0:	65722074 0a0a2173 00000000 6666696a     t res!......jiff
d60055b0:	00736569 4f525245 72652852 3d6f6e72     ies.ERROR(errno=
d60055c0:	73252d29 2c64252c 2d2d7325 3269202d     )-%s,%d,%s--- i2
d60055d0:	74732063 20747261 0a727265 00000000     c start err.....
d60055e0:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d60055f0:	2c64252c 2d2d7325 3269202d 65732063     ,%d,%s--- i2c se
d6005600:	65722074 72652067 00000a72 4f525245     t reg err...ERRO
d6005610:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d6005620:	2d2d7325 6573202d 726f736e 646f6d20     %s--- sensor mod
d6005630:	20656c75 74696e69 69616620 2c64656c     ule init failed,
d6005640:	253d6920 0a0a2164 00000000 4f525245      i=%d!......ERRO
d6005650:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d6005660:	2d2d7325 3269202d 65722063 72617473     %s--- i2c restar
d6005670:	72652074 00000a72 4f525245 72652852     t err...ERROR(er
d6005680:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d6005690:	3269202d 65722063 72206461 65206765     - i2c read reg e
d60056a0:	000a7272 4f525245 72652852 3d6f6e72     rr..ERROR(errno=
d60056b0:	73252d29 2c64252c 2d2d7325 6974202d     )-%s,%d,%s--- ti
d60056c0:	6f20656d 000a7475 5f633269 6d6d6f63     me out..i2c_comm
d60056d0:	0000632e 4f525245 72652852 3d6f6e72     .c..ERROR(errno=
d60056e0:	73252d29 2c64252c 2d2d7325 6572202d     )-%s,%d,%s--- re
d60056f0:	65206461 000a7272 4f525245 72652852     ad err..ERROR(er
d6005700:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d6005710:	6567202d 4f4d2074 32495f44 69702043     - get MOD_I2C pi
d6005720:	7265206e 000a0a72 625f6976 6f635f74     n err...vi_bt_co
d6005730:	00632e6e 4f525245 72652852 3d6f6e72     n.c.ERROR(errno=
d6005740:	73252d29 2c64252c 2d2d7325 6553202d     )-%s,%d,%s--- Se
d6005750:	54422074 746e6920 61667265 70206563     t BT interface p
d6005760:	66207869 6620746d 656c6961 0a0a2e64     ix fmt failed...
d6005770:	00000000 65737361 66207472 656c6961     ....assert faile
d6005780:	6e692064 6c696620 73252065 20746120     d in file %s at 
d6005790:	656e696c 0a642520 00000000 645f6976     line %d.....vi_d
d60057a0:	632e616d 00000000 4f525245 72652852     ma.c....ERROR(er
d60057b0:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d60057c0:	6d64202d 74732061 20747261 21727265     - dma start err!
d60057d0:	206f6e20 20786970 20746d66 2c746966      no pix fmt fit,
d60057e0:	74787020 746d665f 25203d20 00000a64      pxt_fmt = %d...
d60057f0:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6005800:	2c64252c 2d2d7325 6177202d 64207469     ,%d,%s--- wait d
d6005810:	7420616d 6f656d69 0a217475 0000000a     ma timeout!.....
d6005820:	65646976 006e696f 4f525245 72652852     videoin.ERROR(er
d6005830:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d6005840:	6163202d 2074276e 69676572 72657473     - can't register
d6005850:	69726420 20726576 000a7325 645f6976      driver %s..vi_d
d6005860:	632e7672 00000000 65646976 6e695f6f     rv.c....video_in
d6005870:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d6005880:	73252d29 2c64252c 2d2d7325 343c202d     )-%s,%d,%s--- <4
d6005890:	6469763e 695f6f65 63203a6e 74276e61     >video_in: can't
d60058a0:	74656720 6a616d20 2520726f 000a0a64      get major %d...
d60058b0:	5f44454c 534e4553 0000524f 45534552     LED_SENSOR..RESE
d60058c0:	00000054 5f574f50 00004e4f c6bb200a     T...POW_ON... ..
d60058d0:	ddbdf4c3 746e4520 25207265 25203a73     .... Enter %s: %
d60058e0:	22203a75 20227325 636e7566 6e6f6974     u: "%s" function
d60058f0:	0000002e 695f6976 72656e6e 0000632e     ....vi_inner.c..
d6005900:	c1e4b10a 746572bf 25203d20 00000a64     .....ret = %d...
d6005910:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6005920:	2c64252c 2d2d7325 6976202d 7478655f     ,%d,%s--- vi_ext
d6005930:	646f6d5f 696e695f 72652074 2c726f72     _mod_init error,
d6005940:	74657220 25203d20 00000a64 75716572      ret = %d...requ
d6005950:	5f747365 616b6c63 73756a64 00000074     est_clkadjust...
d6005960:	65657266 6b6c635f 756a6461 00007473     free_clkadjust..
d6005970:	5f746567 636f6c63 0000006b 00633269     get_clock...i2c.
d6005980:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6005990:	2c64252c 2d2d7325 6976202d 5f74625f     ,%d,%s--- vi_bt_
d60059a0:	5f6e6f63 74696e69 72726520 202c726f     con_init error, 
d60059b0:	20746572 6425203d 0000000a 4f525245     ret = %d....ERRO
d60059c0:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d60059d0:	2d2d7325 6976202d 616d645f 696e695f     %s--- vi_dma_ini
d60059e0:	72652074 2c726f72 74657220 25203d20     t error, ret = %
d60059f0:	00000a64 4f525245 72652852 3d6f6e72     d...ERROR(errno=
d6005a00:	73252d29 2c64252c 2d2d7325 6320202d     )-%s,%d,%s---  c
d6005a10:	74276e61 71657220 74736575 64697620     an't request vid
d6005a20:	69206f65 2073276e 20616d64 73717269     eo in's dma irqs
d6005a30:	6572202c 203d2074 000a6425 4f525245     , ret = %d..ERRO
d6005a40:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d6005a50:	2d2d7325 6976202d 6d656d5f 696e695f     %s--- vi_mem_ini
d6005a60:	72652074 2c726f72 74657220 25203d20     t error, ret = %
d6005a70:	00000a64 4f525245 72652852 3d6f6e72     d...ERROR(errno=
d6005a80:	73252d29 2c64252c 2d2d7325 6974202d     )-%s,%d,%s--- ti
d6005a90:	2073656d 63206f74 65736f6c 64697620     mes to close vid
d6005aa0:	695f6f65 6f6d206e 74206572 206e6168     eo_in more than 
d6005ab0:	6e65706f 2e746920 0000000a 4f525245     open it.....ERRO
d6005ac0:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d6005ad0:	2d2d7325 6f4e202d 63755320 6f632068     %s--- No Such co
d6005ae0:	6e616d6d 63202c64 3d20646d 78232520     mmand, cmd = %#x
d6005af0:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d6005b00:	73252d29 2c64252c 2d2d7325 6163202d     )-%s,%d,%s--- ca
d6005b10:	2074276e 20746567 20656e6f 6d617266     n't get one fram
d6005b20:	6e692065 63796320 6d20656c 2165646f     e in cycle mode!
d6005b30:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d6005b40:	73252d29 2c64252c 2d2d7325 6146202d     )-%s,%d,%s--- Fa
d6005b50:	74206c69 6573206f 78652074 6f6d5f74     il to set ext_mo
d6005b60:	6f772064 6d206b72 2165646f 0000000a     d work mode!....
d6005b70:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6005b80:	2c64252c 2d2d7325 6163202d 2074276e     ,%d,%s--- can't 
d6005b90:	20746567 20656e6f 6d617266 76202c65     get one frame, v
d6005ba0:	6f656469 206e695f 6e207369 6920746f     ideo_in is not i
d6005bb0:	4344206e 646f6d20 726f2065 5f495620     n DC mode or VI_
d6005bc0:	445f4344 494d5f56 5f444558 45444f4d     DC_DV_MIXED_MODE
d6005bd0:	000a0a2e 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d6005be0:	73252d29 2c64252c 2d2d7325 6976202d     )-%s,%d,%s--- vi
d6005bf0:	616d645f 7465735f 5655595f 65646f6d     _dma_set_YUVmode
d6005c00:	72726520 6572202c 203d2074 000a6425      err, ret = %d..
d6005c10:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6005c20:	2c64252c 2d2d7325 6976202d 5f74625f     ,%d,%s--- vi_bt_
d6005c30:	5f6e6f63 5f746573 5f786970 20746d66     con_set_pix_fmt 
d6005c40:	2c727265 74657220 25203d20 00000a64     err, ret = %d...
d6005c50:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6005c60:	2c64252c 2d2d7325 6976202d 7478655f     ,%d,%s--- vi_ext
d6005c70:	646f6d5f 7465735f 7365725f 72726520     _mod_set_res err
d6005c80:	6572202c 203d2073 202c6425 20746572     , res = %d, ret 
d6005c90:	6425203d 0000000a 4f525245 72652852     = %d....ERROR(er
d6005ca0:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d6005cb0:	6976202d 616d645f 7465735f 7261705f     - vi_dma_set_par
d6005cc0:	65206d61 202c7272 20746572 6425203d     am err, ret = %d
d6005cd0:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d6005ce0:	73252d29 2c64252c 2d2d7325 6976202d     )-%s,%d,%s--- vi
d6005cf0:	6d656d5f 7465735f 6172665f 6520656d     _mem_set_frame e
d6005d00:	202c7272 20746572 6425203d 0000000a     rr, ret = %d....
d6005d10:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6005d20:	2c64252c 2d2d7325 6146202d 74206c69     ,%d,%s--- Fail t
d6005d30:	6573206f 69762074 6d656d5f 726f7720     o set vi_mem wor
d6005d40:	6f6d206b 0a216564 00000000 4f525245     k mode!.....ERRO
d6005d50:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d6005d60:	2d2d7325 6976202d 7478655f 646f6d5f     %s--- vi_ext_mod
d6005d70:	7465735f 7869705f 746d665f 72726520     _set_pix_fmt err
d6005d80:	6572202c 203d2074 000a6425 4f525245     , ret = %d..ERRO
d6005d90:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d6005da0:	2d2d7325 6976202d 616d645f 7465735f     %s--- vi_dma_set
d6005db0:	7261705f 65206d61 202c7272 695f6976     _param err, vi_i
d6005dc0:	72656e6e 6f6f7a2e 74735f6d 73757461     nner.zoom_status
d6005dd0:	25203d20 72202c64 3d207465 0a642520      = %d, ret = %d.
d6005de0:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d6005df0:	73252d29 2c64252c 2d2d7325 7266202d     )-%s,%d,%s--- fr
d6005e00:	20656d61 657a6973 20726f20 20667562     ame size or buf 
d6005e10:	6e756f63 73692074 74657320 6f6f7420     count is set too
d6005e20:	72616c20 0a216567 0000000a 6d5f6976      large!.....vi_m
d6005e30:	632e6d65 00000000 4f525245 72652852     em.c....ERROR(er
d6005e40:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d6005e50:	6166202d 74206c69 6c61206f 61636f6c     - fail to alloca
d6005e60:	63206574 75747061 62206572 65666675     te capture buffe
d6005e70:	6d282072 6c5f6d65 203a6e65 294b6425     r (mem_len: %dK)
d6005e80:	00000a29 4f525245 72652852 3d6f6e72     )...ERROR(errno=
d6005e90:	73252d29 2c64252c 2d2d7325 6976202d     )-%s,%d,%s--- vi
d6005ea0:	6d656d5f 7465735f 6172665f 6520656d     _mem_set_frame e
d6005eb0:	726f7272 6572202c 203d2074 000a6425     rror, ret = %d..
d6005ec0:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6005ed0:	2c64252c 2d2d7325 6166202d 74206c69     ,%d,%s--- fail t
d6005ee0:	6c61206f 61636f6c 70206574 69766572     o allocate previ
d6005ef0:	62207765 65666675 6d202c72 6c5f6d65     ew buffer, mem_l
d6005f00:	253a6e65 202c4b64 6f6c6c61 64253a63     en:%dK, alloc:%d
d6005f10:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d6005f20:	73252d29 2c64252c 2d2d7325 6163202d     )-%s,%d,%s--- ca
d6005f30:	2074276e 20747570 71206e69 65756575     n't put in queue
d6005f40:	000a0a21 4f525245 72652852 3d6f6e72     !...ERROR(errno=
d6005f50:	73252d29 2c64252c 2d2d7325 7571202d     )-%s,%d,%s--- qu
d6005f60:	20657565 6c6c7566 646e6120 6e616320     eue full and can
d6005f70:	6f207427 202c7475 20746572 6425203d     't out, ret = %d
d6005f80:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
d6005f90:	73252d29 2c64252c 2d2d7325 6f6e202d     )-%s,%d,%s--- no
d6005fa0:	5f495620 41544144 4e4f4e5f 75622045      VI_DATA_NONE bu
d6005fb0:	6e612066 75712064 20657565 66207369     f and queue is f
d6005fc0:	2c6c6c75 74657220 25203d20 00000a64     ull, ret = %d...
d6005fd0:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6005fe0:	2c64252c 2d2d7325 6976202d 7465675f     ,%d,%s--- vi_get
d6005ff0:	6172665f 203a656d 74696177 616d6420     _frame: wait dma
d6006000:	71726920 6f6f7420 6e6f6c20 000a2167      irq too long!..
d6006010:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6006020:	2c64252c 2d2d7325 7473202d 206c6c69     ,%d,%s--- still 
d6006030:	72206f6e 79646165 66756220 74666120     no ready buf aft
d6006040:	77207265 69746961 202c676e 20746572     er waiting, ret 
d6006050:	6425203d 0000000a 4f525245 72652852     = %d....ERROR(er
d6006060:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d6006070:	666f202d 74657366 20736920 6e6f7277     - offset is wron
d6006080:	63202c67 74276e61 65726620 75622065     g, can't free bu
d6006090:	0a0a2166 00000000 4f525245 72652852     f!......ERROR(er
d60060a0:	3d6f6e72 73252d29 2c64252c 2d2d7325     rno=)-%s,%d,%s--
d60060b0:	6976202d 6d656d5f 6172662e 735f656d     - vi_mem.frame_s
d60060c0:	20657a69 7525203d 6e20202c 6320746f     ize = %u,  not c
d60060d0:	6572726f 000a7463 6d5f6976 725f6d65     orrect..vi_mem_r
d60060e0:	74657365 6572705f 77656976 6675625f     eset_preview_buf
d60060f0:	746e635f 206f7420 000a6425 4f525245     _cnt to %d..ERRO
d6006100:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d6006110:	2d2d7325 6976202d 6d656d5f 7365725f     %s--- vi_mem_res
d6006120:	705f7465 69766572 625f7765 635f6675     et_preview_buf_c
d6006130:	6f20746e 20726576 676e6172 63202c65     nt over range, c
d6006140:	746e756f 25203d20 00000a75 4f525245     ount = %u...ERRO
d6006150:	72652852 3d6f6e72 73252d29 2c64252c     R(errno=)-%s,%d,
d6006160:	2d2d7325 7270202d 65697665 75625f77     %s--- preview_bu
d6006170:	6e635f66 696d5f74 203d206e 000a7525     f_cnt_min = %u..
d6006180:	4f525245 72652852 3d6f6e72 73252d29     ERROR(errno=)-%s
d6006190:	2c64252c 2d2d7325 7270202d 65697665     ,%d,%s--- previe
d60061a0:	75625f77 6e635f66 616d5f74 203d2078     w_buf_cnt_max = 
d60061b0:	000a7525                                %u..
