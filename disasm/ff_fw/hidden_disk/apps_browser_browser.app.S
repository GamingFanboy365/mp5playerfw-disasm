# apps_browser_browser.app
# sha256 2e27a26954e2a9d956f37853e45797588f8fdeca7da7164cdd1276abffb4cef9
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0x6400a794
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  64000000  64000000  00000080  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         0000d717  64000020  64000020  000000a0  2**5
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  6400d738  6400d738  0000d7b8  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        00000008  6400e000  6400e000  0000d7d8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  6400e008  6400e008  0000d7e0  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         000000ac  6400e014  6400e014  0000d7ec  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .bss          00002154  6400e0c0  6400e0c0  0000d898  2**2
#                   ALLOC
#   7 .reginfo      00000018  00000000  00000000  0000d898  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   8 .pdr          00002880  00000000  00000000  0000d8b0  2**2
#                   CONTENTS, READONLY
#   9 .mdebug.abi32 00000000  00000000  00000000  00010130  2**0
#                   CONTENTS, READONLY
#  10 .debug_abbrev 000012fd  00000000  00000000  00010130  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_info   0000c16b  00000000  00000000  0001142d  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_line   00002b56  00000000  00000000  0001d598  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_frame  00000e90  00000000  00000000  000200f0  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_pubnames 00000b00  00000000  00000000  00020f80  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_aranges 00000210  00000000  00000000  00021a80  2**3
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .debug_ranges 00000608  00000000  00000000  00021c90  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  17 .debug_str    00004525  00000000  00000000  00022298  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  18 .comment      00000408  00000000  00000000  000267bd  2**0
#                   CONTENTS, READONLY



Disassembly of section .init:

64000000 <_init>:
64000000:	27bdffe0 	addiu	sp,sp,-32
64000004:	afbf0014 	sw	ra,20(sp)
64000008:	0d002a66 	jal	6400a998 <__do_global_ctors_aux>
6400000c:	00000000 	nop
64000010:	8fbf0014 	lw	ra,20(sp)
64000014:	27bd0020 	addiu	sp,sp,32
64000018:	03e00008 	jr	ra
6400001c:	00000000 	nop

Disassembly of section .text:

64000020 <_opt_search_file_process>:
64000020:	27bdffd8 	addiu	sp,sp,-40
64000024:	24020002 	li	v0,2
64000028:	afbf0020 	sw	ra,32(sp)
6400002c:	afb1001c 	sw	s1,28(sp)
64000030:	10a2000e 	beq	a1,v0,6400006c <_opt_search_file_process+0x4c>
64000034:	afb00018 	sw	s0,24(sp)
64000038:	24030003 	li	v1,3
6400003c:	10a30007 	beq	a1,v1,6400005c <_opt_search_file_process+0x3c>
64000040:	00000000 	nop
64000044:	00001021 	move	v0,zero
64000048:	8fbf0020 	lw	ra,32(sp)
6400004c:	8fb1001c 	lw	s1,28(sp)
64000050:	8fb00018 	lw	s0,24(sp)
64000054:	03e00008 	jr	ra
64000058:	27bd0028 	addiu	sp,sp,40
6400005c:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
64000060:	00000000 	nop
64000064:	1000fff8 	b	64000048 <_opt_search_file_process+0x28>
64000068:	00001021 	move	v0,zero
6400006c:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
64000070:	3c116401 	lui	s1,0x6401
64000074:	8e30e540 	lw	s0,-6848(s1)
64000078:	8e030070 	lw	v1,112(s0)
6400007c:	8c640004 	lw	a0,4(v1)
64000080:	1480fff1 	bnez	a0,64000048 <_opt_search_file_process+0x28>
64000084:	00001021 	move	v0,zero
64000088:	8c660008 	lw	a2,8(v1)
6400008c:	24050001 	li	a1,1
64000090:	10c50011 	beq	a2,a1,640000d8 <_opt_search_file_process+0xb8>
64000094:	00000000 	nop
64000098:	3c086400 	lui	t0,0x6400
6400009c:	2505042c 	addiu	a1,t0,1068
640000a0:	0d0028b9 	jal	6400a2e4 <softkeyboard_create>
640000a4:	24040001 	li	a0,1
640000a8:	8e23e540 	lw	v1,-6848(s1)
640000ac:	ae020080 	sw	v0,128(s0)
640000b0:	8c670080 	lw	a3,128(v1)
640000b4:	10e0000c 	beqz	a3,640000e8 <_opt_search_file_process+0xc8>
640000b8:	00000000 	nop
640000bc:	0d00082a 	jal	640020a8 <browser_widget_filelist_hide>
640000c0:	8c640070 	lw	a0,112(v1)
640000c4:	8e2ee540 	lw	t6,-6848(s1)
640000c8:	0d0028bc 	jal	6400a2f0 <softkeyboard_paint>
640000cc:	8dc40080 	lw	a0,128(t6)
640000d0:	1000ffdd 	b	64000048 <_opt_search_file_process+0x28>
640000d4:	00001021 	move	v0,zero
640000d8:	0d000711 	jal	64001c44 <browser_widget_filelist_toggle_select_mode>
640000dc:	00000000 	nop
640000e0:	1000ffed 	b	64000098 <_opt_search_file_process+0x78>
640000e4:	8e30e540 	lw	s0,-6848(s1)
640000e8:	0d002ac1 	jal	6400ab04 <__errno>
640000ec:	00000000 	nop
640000f0:	0d002ab8 	jal	6400aae0 <getpid>
640000f4:	00408021 	move	s0,v0
640000f8:	8e050000 	lw	a1,0(s0)
640000fc:	3c0d6401 	lui	t5,0x6401
64000100:	3c0c6401 	lui	t4,0x6401
64000104:	3c0a6401 	lui	t2,0x6401
64000108:	240b0038 	li	t3,56
6400010c:	2549bf4c 	addiu	t1,t2,-16564
64000110:	25a4c5ec 	addiu	a0,t5,-14868
64000114:	00403021 	move	a2,v0
64000118:	2587c634 	addiu	a3,t4,-14796
6400011c:	afab0010 	sw	t3,16(sp)
64000120:	0d002fb9 	jal	6400bee4 <printf>
64000124:	afa90014 	sw	t1,20(sp)
64000128:	1000ffc7 	b	64000048 <_opt_search_file_process+0x28>
6400012c:	2402ffff 	li	v0,-1

64000130 <_opt_select_all_process>:
64000130:	27bdffd8 	addiu	sp,sp,-40
64000134:	24020002 	li	v0,2
64000138:	afbf0024 	sw	ra,36(sp)
6400013c:	10a20009 	beq	a1,v0,64000164 <_opt_select_all_process+0x34>
64000140:	afb00020 	sw	s0,32(sp)
64000144:	24030003 	li	v1,3
64000148:	10a3001b 	beq	a1,v1,640001b8 <_opt_select_all_process+0x88>
6400014c:	00000000 	nop
64000150:	8fbf0024 	lw	ra,36(sp)
64000154:	8fb00020 	lw	s0,32(sp)
64000158:	00001021 	move	v0,zero
6400015c:	03e00008 	jr	ra
64000160:	27bd0028 	addiu	sp,sp,40
64000164:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
64000168:	3c106401 	lui	s0,0x6401
6400016c:	0d002900 	jal	6400a400 <sys_power_threshold_check>
64000170:	24040001 	li	a0,1
64000174:	14400017 	bnez	v0,640001d4 <_opt_select_all_process+0xa4>
64000178:	27a40010 	addiu	a0,sp,16
6400017c:	3c0d6401 	lui	t5,0x6401
64000180:	8dabe540 	lw	t3,-6848(t5)
64000184:	240c0005 	li	t4,5
64000188:	8d6a0060 	lw	t2,96(t3)
6400018c:	afac0010 	sw	t4,16(sp)
64000190:	9149001e 	lbu	t1,30(t2)
64000194:	9148001d 	lbu	t0,29(t2)
64000198:	00093a00 	sll	a3,t1,0x8
6400019c:	00e83025 	or	a2,a3,t0
640001a0:	24050001 	li	a1,1
640001a4:	a7a60014 	sh	a2,20(sp)
640001a8:	0d00283e 	jal	6400a0f8 <dialog_modal>
640001ac:	ae05e0c0 	sw	a1,-8000(s0)
640001b0:	1000ffe7 	b	64000150 <_opt_select_all_process+0x20>
640001b4:	ae00e0c0 	sw	zero,-8000(s0)
640001b8:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
640001bc:	00000000 	nop
640001c0:	8fbf0024 	lw	ra,36(sp)
640001c4:	8fb00020 	lw	s0,32(sp)
640001c8:	00001021 	move	v0,zero
640001cc:	03e00008 	jr	ra
640001d0:	27bd0028 	addiu	sp,sp,40
640001d4:	0d000711 	jal	64001c44 <browser_widget_filelist_toggle_select_mode>
640001d8:	00000000 	nop
640001dc:	1000ffdd 	b	64000154 <_opt_select_all_process+0x24>
640001e0:	8fbf0024 	lw	ra,36(sp)

640001e4 <_opt_select_number_process>:
640001e4:	27bdffd8 	addiu	sp,sp,-40
640001e8:	24020002 	li	v0,2
640001ec:	afbf0024 	sw	ra,36(sp)
640001f0:	10a20009 	beq	a1,v0,64000218 <_opt_select_number_process+0x34>
640001f4:	afb00020 	sw	s0,32(sp)
640001f8:	24030003 	li	v1,3
640001fc:	10a3001b 	beq	a1,v1,6400026c <_opt_select_number_process+0x88>
64000200:	00000000 	nop
64000204:	8fbf0024 	lw	ra,36(sp)
64000208:	8fb00020 	lw	s0,32(sp)
6400020c:	00001021 	move	v0,zero
64000210:	03e00008 	jr	ra
64000214:	27bd0028 	addiu	sp,sp,40
64000218:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
6400021c:	3c106401 	lui	s0,0x6401
64000220:	0d002900 	jal	6400a400 <sys_power_threshold_check>
64000224:	24040001 	li	a0,1
64000228:	14400017 	bnez	v0,64000288 <_opt_select_number_process+0xa4>
6400022c:	27a40010 	addiu	a0,sp,16
64000230:	3c0d6401 	lui	t5,0x6401
64000234:	8dabe540 	lw	t3,-6848(t5)
64000238:	240c0005 	li	t4,5
6400023c:	8d6a0060 	lw	t2,96(t3)
64000240:	afac0010 	sw	t4,16(sp)
64000244:	9149001e 	lbu	t1,30(t2)
64000248:	9148001d 	lbu	t0,29(t2)
6400024c:	00093a00 	sll	a3,t1,0x8
64000250:	00e83025 	or	a2,a3,t0
64000254:	24050001 	li	a1,1
64000258:	a7a60014 	sh	a2,20(sp)
6400025c:	0d00283e 	jal	6400a0f8 <dialog_modal>
64000260:	ae05e0c0 	sw	a1,-8000(s0)
64000264:	1000ffe7 	b	64000204 <_opt_select_number_process+0x20>
64000268:	ae00e0c0 	sw	zero,-8000(s0)
6400026c:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
64000270:	00000000 	nop
64000274:	8fbf0024 	lw	ra,36(sp)
64000278:	8fb00020 	lw	s0,32(sp)
6400027c:	00001021 	move	v0,zero
64000280:	03e00008 	jr	ra
64000284:	27bd0028 	addiu	sp,sp,40
64000288:	0d000928 	jal	640024a0 <browser_widget_filelist_number_select_mode>
6400028c:	00000000 	nop
64000290:	1000ffdd 	b	64000208 <_opt_select_number_process+0x24>
64000294:	8fbf0024 	lw	ra,36(sp)

64000298 <_opt_move_process>:
64000298:	27bdffd8 	addiu	sp,sp,-40
6400029c:	24020002 	li	v0,2
640002a0:	afbf0024 	sw	ra,36(sp)
640002a4:	10a20009 	beq	a1,v0,640002cc <_opt_move_process+0x34>
640002a8:	afb00020 	sw	s0,32(sp)
640002ac:	24030003 	li	v1,3
640002b0:	10a3001b 	beq	a1,v1,64000320 <_opt_move_process+0x88>
640002b4:	00000000 	nop
640002b8:	8fbf0024 	lw	ra,36(sp)
640002bc:	8fb00020 	lw	s0,32(sp)
640002c0:	00001021 	move	v0,zero
640002c4:	03e00008 	jr	ra
640002c8:	27bd0028 	addiu	sp,sp,40
640002cc:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
640002d0:	3c106401 	lui	s0,0x6401
640002d4:	0d002900 	jal	6400a400 <sys_power_threshold_check>
640002d8:	24040001 	li	a0,1
640002dc:	14400017 	bnez	v0,6400033c <_opt_move_process+0xa4>
640002e0:	27a40010 	addiu	a0,sp,16
640002e4:	3c0d6401 	lui	t5,0x6401
640002e8:	8dabe540 	lw	t3,-6848(t5)
640002ec:	240c0005 	li	t4,5
640002f0:	8d6a0060 	lw	t2,96(t3)
640002f4:	afac0010 	sw	t4,16(sp)
640002f8:	9149001e 	lbu	t1,30(t2)
640002fc:	9148001d 	lbu	t0,29(t2)
64000300:	00093a00 	sll	a3,t1,0x8
64000304:	00e83025 	or	a2,a3,t0
64000308:	24050001 	li	a1,1
6400030c:	a7a60014 	sh	a2,20(sp)
64000310:	0d00283e 	jal	6400a0f8 <dialog_modal>
64000314:	ae05e0c0 	sw	a1,-8000(s0)
64000318:	1000ffe7 	b	640002b8 <_opt_move_process+0x20>
6400031c:	ae00e0c0 	sw	zero,-8000(s0)
64000320:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
64000324:	00000000 	nop
64000328:	8fbf0024 	lw	ra,36(sp)
6400032c:	8fb00020 	lw	s0,32(sp)
64000330:	00001021 	move	v0,zero
64000334:	03e00008 	jr	ra
64000338:	27bd0028 	addiu	sp,sp,40
6400033c:	3c106401 	lui	s0,0x6401
64000340:	8e0fe540 	lw	t7,-6848(s0)
64000344:	240e0001 	li	t6,1
64000348:	8de40070 	lw	a0,112(t7)
6400034c:	0d001020 	jal	64004080 <browser_widget_filelist_enter_move_mode>
64000350:	ac8e0004 	sw	t6,4(a0)
64000354:	1000ffd9 	b	640002bc <_opt_move_process+0x24>
64000358:	8fbf0024 	lw	ra,36(sp)

6400035c <_opt_copy_process>:
6400035c:	27bdffd0 	addiu	sp,sp,-48
64000360:	24020002 	li	v0,2
64000364:	afb00020 	sw	s0,32(sp)
64000368:	afbf0028 	sw	ra,40(sp)
6400036c:	afb10024 	sw	s1,36(sp)
64000370:	10a2000a 	beq	a1,v0,6400039c <_opt_copy_process+0x40>
64000374:	00a08021 	move	s0,a1
64000378:	24030003 	li	v1,3
6400037c:	10a3001c 	beq	a1,v1,640003f0 <_opt_copy_process+0x94>
64000380:	00000000 	nop
64000384:	8fbf0028 	lw	ra,40(sp)
64000388:	8fb10024 	lw	s1,36(sp)
6400038c:	8fb00020 	lw	s0,32(sp)
64000390:	00001021 	move	v0,zero
64000394:	03e00008 	jr	ra
64000398:	27bd0030 	addiu	sp,sp,48
6400039c:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
640003a0:	3c116401 	lui	s1,0x6401
640003a4:	0d002900 	jal	6400a400 <sys_power_threshold_check>
640003a8:	24040001 	li	a0,1
640003ac:	14400018 	bnez	v0,64000410 <_opt_copy_process+0xb4>
640003b0:	27a40010 	addiu	a0,sp,16
640003b4:	3c0d6401 	lui	t5,0x6401
640003b8:	8dabe540 	lw	t3,-6848(t5)
640003bc:	240c0005 	li	t4,5
640003c0:	8d6a0060 	lw	t2,96(t3)
640003c4:	afac0010 	sw	t4,16(sp)
640003c8:	9149001e 	lbu	t1,30(t2)
640003cc:	9148001d 	lbu	t0,29(t2)
640003d0:	00093a00 	sll	a3,t1,0x8
640003d4:	00e83025 	or	a2,a3,t0
640003d8:	24050001 	li	a1,1
640003dc:	a7a60014 	sh	a2,20(sp)
640003e0:	0d00283e 	jal	6400a0f8 <dialog_modal>
640003e4:	ae25e0c0 	sw	a1,-8000(s1)
640003e8:	1000ffe6 	b	64000384 <_opt_copy_process+0x28>
640003ec:	ae20e0c0 	sw	zero,-8000(s1)
640003f0:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
640003f4:	00000000 	nop
640003f8:	8fbf0028 	lw	ra,40(sp)
640003fc:	8fb10024 	lw	s1,36(sp)
64000400:	8fb00020 	lw	s0,32(sp)
64000404:	00001021 	move	v0,zero
64000408:	03e00008 	jr	ra
6400040c:	27bd0030 	addiu	sp,sp,48
64000410:	3c0f6401 	lui	t7,0x6401
64000414:	8deee540 	lw	t6,-6848(t7)
64000418:	8dc40070 	lw	a0,112(t6)
6400041c:	0d001013 	jal	6400404c <browser_widget_filelist_enter_copy_mode>
64000420:	ac900004 	sw	s0,4(a0)
64000424:	1000ffd8 	b	64000388 <_opt_copy_process+0x2c>
64000428:	8fbf0028 	lw	ra,40(sp)

6400042c <_com_softkey_cb>:
6400042c:	27bdffe8 	addiu	sp,sp,-24
64000430:	24020001 	li	v0,1
64000434:	afbf0014 	sw	ra,20(sp)
64000438:	afb00010 	sw	s0,16(sp)
6400043c:	10a20008 	beq	a1,v0,64000460 <_com_softkey_cb+0x34>
64000440:	24040001 	li	a0,1
64000444:	24030002 	li	v1,2
64000448:	10a30010 	beq	a1,v1,6400048c <_com_softkey_cb+0x60>
6400044c:	3c106401 	lui	s0,0x6401
64000450:	8fbf0014 	lw	ra,20(sp)
64000454:	8fb00010 	lw	s0,16(sp)
64000458:	03e00008 	jr	ra
6400045c:	27bd0018 	addiu	sp,sp,24
64000460:	0d002909 	jal	6400a424 <sys_forbid_interrupt_evt>
64000464:	00000000 	nop
64000468:	0d001774 	jal	64005dd0 <com_create_loadingbox_widget>
6400046c:	00000000 	nop
64000470:	3c046400 	lui	a0,0x6400
64000474:	8fbf0014 	lw	ra,20(sp)
64000478:	8fb00010 	lw	s0,16(sp)
6400047c:	248404b4 	addiu	a0,a0,1204
64000480:	00002821 	move	a1,zero
64000484:	0900172e 	j	64005cb8 <create_thread>
64000488:	27bd0018 	addiu	sp,sp,24
6400048c:	8e06e540 	lw	a2,-6848(s0)
64000490:	0d0028bf 	jal	6400a2fc <softkeyboard_delete>
64000494:	8cc40080 	lw	a0,128(a2)
64000498:	8e05e540 	lw	a1,-6848(s0)
6400049c:	8fbf0014 	lw	ra,20(sp)
640004a0:	8ca40070 	lw	a0,112(a1)
640004a4:	8fb00010 	lw	s0,16(sp)
640004a8:	aca00080 	sw	zero,128(a1)
640004ac:	09000838 	j	640020e0 <browser_widget_filelist_show>
640004b0:	27bd0018 	addiu	sp,sp,24

640004b4 <_deal_searching>:
640004b4:	27bdff68 	addiu	sp,sp,-152
640004b8:	afbf0090 	sw	ra,144(sp)
640004bc:	3c026401 	lui	v0,0x6401
640004c0:	8c43e540 	lw	v1,-6848(v0)
640004c4:	27a50010 	addiu	a1,sp,16
640004c8:	8c640080 	lw	a0,128(v1)
640004cc:	0d0028c2 	jal	6400a308 <softkeyboard_get_text>
640004d0:	24060080 	li	a2,128
640004d4:	0d000e65 	jal	64003994 <browser_widget_filelist_enter_search_mode>
640004d8:	27a40010 	addiu	a0,sp,16
640004dc:	3c056400 	lui	a1,0x6400
640004e0:	24a504fc 	addiu	a1,a1,1276
640004e4:	24040001 	li	a0,1
640004e8:	0d002903 	jal	6400a40c <set_single_shot_timer>
640004ec:	00003021 	move	a2,zero
640004f0:	8fbf0090 	lw	ra,144(sp)
640004f4:	03e00008 	jr	ra
640004f8:	27bd0098 	addiu	sp,sp,152

640004fc <_searching_done>:
640004fc:	27bdffe8 	addiu	sp,sp,-24
64000500:	00002021 	move	a0,zero
64000504:	afb00010 	sw	s0,16(sp)
64000508:	afbf0014 	sw	ra,20(sp)
6400050c:	0d002909 	jal	6400a424 <sys_forbid_interrupt_evt>
64000510:	3c106401 	lui	s0,0x6401
64000514:	0d0017a8 	jal	64005ea0 <com_delete_loadingbox_widget>
64000518:	00000000 	nop
6400051c:	8e06e540 	lw	a2,-6848(s0)
64000520:	3c046401 	lui	a0,0x6401
64000524:	8cc90070 	lw	t1,112(a2)
64000528:	8d28002c 	lw	t0,44(t1)
6400052c:	8d070004 	lw	a3,4(t0)
64000530:	8ce50004 	lw	a1,4(a3)
64000534:	8ca2000c 	lw	v0,12(a1)
64000538:	8c430008 	lw	v1,8(v0)
6400053c:	1460000b 	bnez	v1,6400056c <_searching_done+0x70>
64000540:	2484bf68 	addiu	a0,a0,-16536
64000544:	0d000e65 	jal	64003994 <browser_widget_filelist_enter_search_mode>
64000548:	00000000 	nop
6400054c:	0d0010ea 	jal	640043a8 <browser_widget_filelist_show_no_matching_items>
64000550:	00000000 	nop
64000554:	8fbf0014 	lw	ra,20(sp)
64000558:	8fb00010 	lw	s0,16(sp)
6400055c:	3c0a6401 	lui	t2,0x6401
64000560:	27bd0018 	addiu	sp,sp,24
64000564:	03e00008 	jr	ra
64000568:	ad40e538 	sw	zero,-6856(t2)
6400056c:	0d0028bf 	jal	6400a2fc <softkeyboard_delete>
64000570:	8cc40080 	lw	a0,128(a2)
64000574:	8e06e540 	lw	a2,-6848(s0)
64000578:	8cc40070 	lw	a0,112(a2)
6400057c:	0d000838 	jal	640020e0 <browser_widget_filelist_show>
64000580:	acc00080 	sw	zero,128(a2)
64000584:	8fbf0014 	lw	ra,20(sp)
64000588:	8fb00010 	lw	s0,16(sp)
6400058c:	3c0a6401 	lui	t2,0x6401
64000590:	27bd0018 	addiu	sp,sp,24
64000594:	03e00008 	jr	ra
64000598:	ad40e538 	sw	zero,-6856(t2)

6400059c <_com_dialog_cb>:
6400059c:	27bdffd0 	addiu	sp,sp,-48
640005a0:	afb10024 	sw	s1,36(sp)
640005a4:	afb00020 	sw	s0,32(sp)
640005a8:	afbf0028 	sw	ra,40(sp)
640005ac:	3c106401 	lui	s0,0x6401
640005b0:	10a00008 	beqz	a1,640005d4 <_com_dialog_cb+0x38>
640005b4:	24110003 	li	s1,3
640005b8:	24020001 	li	v0,1
640005bc:	10a20024 	beq	a1,v0,64000650 <_com_dialog_cb+0xb4>
640005c0:	8fbf0028 	lw	ra,40(sp)
640005c4:	8fb10024 	lw	s1,36(sp)
640005c8:	8fb00020 	lw	s0,32(sp)
640005cc:	03e00008 	jr	ra
640005d0:	27bd0030 	addiu	sp,sp,48
640005d4:	8e0ae540 	lw	t2,-6848(s0)
640005d8:	0d00283b 	jal	6400a0ec <dialog_delete>
640005dc:	8d440078 	lw	a0,120(t2)
640005e0:	8e09e540 	lw	t1,-6848(s0)
640005e4:	afb10010 	sw	s1,16(sp)
640005e8:	8d280044 	lw	t0,68(t1)
640005ec:	ad200078 	sw	zero,120(t1)
640005f0:	9107001e 	lbu	a3,30(t0)
640005f4:	9106001d 	lbu	a2,29(t0)
640005f8:	00072200 	sll	a0,a3,0x8
640005fc:	00862825 	or	a1,a0,a2
64000600:	27a40010 	addiu	a0,sp,16
64000604:	0d0017c2 	jal	64005f08 <com_create_noop_dialog_widget>
64000608:	a7a50014 	sh	a1,20(sp)
6400060c:	24030001 	li	v1,1
64000610:	10430019 	beq	v0,v1,64000678 <_com_dialog_cb+0xdc>
64000614:	8e0be540 	lw	t3,-6848(s0)
64000618:	0d002909 	jal	6400a424 <sys_forbid_interrupt_evt>
6400061c:	24040001 	li	a0,1
64000620:	8e0ee540 	lw	t6,-6848(s0)
64000624:	3c0d6400 	lui	t5,0x6400
64000628:	8dcc0070 	lw	t4,112(t6)
6400062c:	25a43324 	addiu	a0,t5,13092
64000630:	ad910004 	sw	s1,4(t4)
64000634:	0d00172e 	jal	64005cb8 <create_thread>
64000638:	00002821 	move	a1,zero
6400063c:	8fbf0028 	lw	ra,40(sp)
64000640:	8fb10024 	lw	s1,36(sp)
64000644:	8fb00020 	lw	s0,32(sp)
64000648:	03e00008 	jr	ra
6400064c:	27bd0030 	addiu	sp,sp,48
64000650:	8e11e540 	lw	s1,-6848(s0)
64000654:	0d00283b 	jal	6400a0ec <dialog_delete>
64000658:	8e240078 	lw	a0,120(s1)
6400065c:	8e0fe540 	lw	t7,-6848(s0)
64000660:	8fbf0028 	lw	ra,40(sp)
64000664:	8fb10024 	lw	s1,36(sp)
64000668:	8fb00020 	lw	s0,32(sp)
6400066c:	27bd0030 	addiu	sp,sp,48
64000670:	03e00008 	jr	ra
64000674:	ade00078 	sw	zero,120(t7)
64000678:	0d002832 	jal	6400a0c8 <dialog_paint>
6400067c:	8d640078 	lw	a0,120(t3)
64000680:	0d002f94 	jal	6400be50 <gui_screen_update>
64000684:	00000000 	nop
64000688:	1000ffe3 	b	64000618 <_com_dialog_cb+0x7c>
6400068c:	00000000 	nop

64000690 <browser_browsing_option_init>:
64000690:	27bdfe80 	addiu	sp,sp,-384
64000694:	afb1016c 	sw	s1,364(sp)
64000698:	3c116401 	lui	s1,0x6401
6400069c:	8e22e0c4 	lw	v0,-7996(s1)
640006a0:	afbf0178 	sw	ra,376(sp)
640006a4:	afb30174 	sw	s3,372(sp)
640006a8:	afb20170 	sw	s2,368(sp)
640006ac:	afb00168 	sw	s0,360(sp)
640006b0:	14400098 	bnez	v0,64000914 <browser_browsing_option_init+0x284>
640006b4:	00001821 	move	v1,zero
640006b8:	0d00285c 	jal	6400a170 <menu_create>
640006bc:	00000000 	nop
640006c0:	1040009c 	beqz	v0,64000934 <browser_browsing_option_init+0x2a4>
640006c4:	ae22e0c4 	sw	v0,-7996(s1)
640006c8:	0d00294e 	jal	6400a538 <sty_get_app_scene>
640006cc:	00000000 	nop
640006d0:	104000aa 	beqz	v0,6400097c <browser_browsing_option_init+0x2ec>
640006d4:	00000000 	nop
640006d8:	3c05bc7a 	lui	a1,0xbc7a
640006dc:	00402021 	move	a0,v0
640006e0:	0d0028e6 	jal	6400a398 <get_scene_child>
640006e4:	34a55c4d 	ori	a1,a1,0x5c4d
640006e8:	104000b9 	beqz	v0,640009d0 <browser_browsing_option_init+0x340>
640006ec:	00408021 	move	s0,v0
640006f0:	27a40018 	addiu	a0,sp,24
640006f4:	00002821 	move	a1,zero
640006f8:	0d002f28 	jal	6400bca0 <memset>
640006fc:	24060034 	li	a2,52
64000700:	3c0e3c6e 	lui	t6,0x3c6e
64000704:	02002021 	move	a0,s0
64000708:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
6400070c:	35c56115 	ori	a1,t6,0x6115
64000710:	10400006 	beqz	v0,6400072c <browser_browsing_option_init+0x9c>
64000714:	3c036400 	lui	v1,0x6400
64000718:	9059001e 	lbu	t9,30(v0)
6400071c:	9058001d 	lbu	t8,29(v0)
64000720:	00199a00 	sll	s3,t9,0x8
64000724:	02787825 	or	t7,s3,t8
64000728:	afaf0028 	sw	t7,40(sp)
6400072c:	8e24e0c4 	lw	a0,-7996(s1)
64000730:	24620020 	addiu	v0,v1,32
64000734:	27a50018 	addiu	a1,sp,24
64000738:	24130001 	li	s3,1
6400073c:	27b20050 	addiu	s2,sp,80
64000740:	afa20030 	sw	v0,48(sp)
64000744:	0d002871 	jal	6400a1c4 <menu_append_item>
64000748:	afb3002c 	sw	s3,44(sp)
6400074c:	02402021 	move	a0,s2
64000750:	00002821 	move	a1,zero
64000754:	0d002f28 	jal	6400bca0 <memset>
64000758:	24060034 	li	a2,52
6400075c:	3c1f80e0 	lui	ra,0x80e0
64000760:	37e5c04c 	ori	a1,ra,0xc04c
64000764:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64000768:	02002021 	move	a0,s0
6400076c:	10400006 	beqz	v0,64000788 <browser_browsing_option_init+0xf8>
64000770:	3c0c6400 	lui	t4,0x6400
64000774:	9044001e 	lbu	a0,30(v0)
64000778:	9047001d 	lbu	a3,29(v0)
6400077c:	00044a00 	sll	t1,a0,0x8
64000780:	01274025 	or	t0,t1,a3
64000784:	afa80060 	sw	t0,96(sp)
64000788:	8e24e0c4 	lw	a0,-7996(s1)
6400078c:	02402821 	move	a1,s2
64000790:	258b0130 	addiu	t3,t4,304
64000794:	27b20088 	addiu	s2,sp,136
64000798:	afab0068 	sw	t3,104(sp)
6400079c:	0d002871 	jal	6400a1c4 <menu_append_item>
640007a0:	afb30064 	sw	s3,100(sp)
640007a4:	02402021 	move	a0,s2
640007a8:	00002821 	move	a1,zero
640007ac:	0d002f28 	jal	6400bca0 <memset>
640007b0:	24060034 	li	a2,52
640007b4:	3c0a1082 	lui	t2,0x1082
640007b8:	02002021 	move	a0,s0
640007bc:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640007c0:	35457f60 	ori	a1,t2,0x7f60
640007c4:	10400006 	beqz	v0,640007e0 <browser_browsing_option_init+0x150>
640007c8:	3c196400 	lui	t9,0x6400
640007cc:	904e001e 	lbu	t6,30(v0)
640007d0:	9045001d 	lbu	a1,29(v0)
640007d4:	000e3200 	sll	a2,t6,0x8
640007d8:	00c56825 	or	t5,a2,a1
640007dc:	afad0098 	sw	t5,152(sp)
640007e0:	8e24e0c4 	lw	a0,-7996(s1)
640007e4:	02402821 	move	a1,s2
640007e8:	273801e4 	addiu	t8,t9,484
640007ec:	27b200c0 	addiu	s2,sp,192
640007f0:	afb800a0 	sw	t8,160(sp)
640007f4:	0d002871 	jal	6400a1c4 <menu_append_item>
640007f8:	afb3009c 	sw	s3,156(sp)
640007fc:	02402021 	move	a0,s2
64000800:	00002821 	move	a1,zero
64000804:	0d002f28 	jal	6400bca0 <memset>
64000808:	24060034 	li	a2,52
6400080c:	3c0f271d 	lui	t7,0x271d
64000810:	02002021 	move	a0,s0
64000814:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64000818:	35e56acf 	ori	a1,t7,0x6acf
6400081c:	10400006 	beqz	v0,64000838 <browser_browsing_option_init+0x1a8>
64000820:	3c0a6400 	lui	t2,0x6400
64000824:	9048001e 	lbu	t0,30(v0)
64000828:	9043001d 	lbu	v1,29(v0)
6400082c:	00081200 	sll	v0,t0,0x8
64000830:	0043f825 	or	ra,v0,v1
64000834:	afbf00d0 	sw	ra,208(sp)
64000838:	8e24e0c4 	lw	a0,-7996(s1)
6400083c:	02402821 	move	a1,s2
64000840:	25470298 	addiu	a3,t2,664
64000844:	27b200f8 	addiu	s2,sp,248
64000848:	afa700d8 	sw	a3,216(sp)
6400084c:	0d002871 	jal	6400a1c4 <menu_append_item>
64000850:	afb300d4 	sw	s3,212(sp)
64000854:	02402021 	move	a0,s2
64000858:	00002821 	move	a1,zero
6400085c:	0d002f28 	jal	6400bca0 <memset>
64000860:	24060034 	li	a2,52
64000864:	3c0912d3 	lui	t1,0x12d3
64000868:	02002021 	move	a0,s0
6400086c:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64000870:	3525425f 	ori	a1,t1,0x425f
64000874:	10400006 	beqz	v0,64000890 <browser_browsing_option_init+0x200>
64000878:	3c0e6400 	lui	t6,0x6400
6400087c:	904d001e 	lbu	t5,30(v0)
64000880:	904c001d 	lbu	t4,29(v0)
64000884:	000d5a00 	sll	t3,t5,0x8
64000888:	016c2025 	or	a0,t3,t4
6400088c:	afa40108 	sw	a0,264(sp)
64000890:	8e24e0c4 	lw	a0,-7996(s1)
64000894:	25c6035c 	addiu	a2,t6,860
64000898:	02402821 	move	a1,s2
6400089c:	27b20130 	addiu	s2,sp,304
640008a0:	afa60110 	sw	a2,272(sp)
640008a4:	0d002871 	jal	6400a1c4 <menu_append_item>
640008a8:	afb3010c 	sw	s3,268(sp)
640008ac:	02402021 	move	a0,s2
640008b0:	00002821 	move	a1,zero
640008b4:	0d002f28 	jal	6400bca0 <memset>
640008b8:	24060034 	li	a2,52
640008bc:	02002021 	move	a0,s0
640008c0:	3c107e32 	lui	s0,0x7e32
640008c4:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640008c8:	36055e09 	ori	a1,s0,0x5e09
640008cc:	10400007 	beqz	v0,640008ec <browser_browsing_option_init+0x25c>
640008d0:	8e24e0c4 	lw	a0,-7996(s1)
640008d4:	9059001e 	lbu	t9,30(v0)
640008d8:	9058001d 	lbu	t8,29(v0)
640008dc:	00197a00 	sll	t7,t9,0x8
640008e0:	01f82825 	or	a1,t7,t8
640008e4:	afa50140 	sw	a1,320(sp)
640008e8:	8e24e0c4 	lw	a0,-7996(s1)
640008ec:	afb30144 	sw	s3,324(sp)
640008f0:	3c136400 	lui	s3,0x6400
640008f4:	02402821 	move	a1,s2
640008f8:	26720a9c 	addiu	s2,s3,2716
640008fc:	0d002871 	jal	6400a1c4 <menu_append_item>
64000900:	afb20148 	sw	s2,328(sp)
64000904:	8e24e0c4 	lw	a0,-7996(s1)
64000908:	0d002862 	jal	6400a188 <menu_set_cur_index>
6400090c:	00002821 	move	a1,zero
64000910:	8e23e0c4 	lw	v1,-7996(s1)
64000914:	8fbf0178 	lw	ra,376(sp)
64000918:	8fb30174 	lw	s3,372(sp)
6400091c:	8fb20170 	lw	s2,368(sp)
64000920:	8fb1016c 	lw	s1,364(sp)
64000924:	8fb00168 	lw	s0,360(sp)
64000928:	00601021 	move	v0,v1
6400092c:	03e00008 	jr	ra
64000930:	27bd0180 	addiu	sp,sp,384
64000934:	0d002ac1 	jal	6400ab04 <__errno>
64000938:	00000000 	nop
6400093c:	0d002ab8 	jal	6400aae0 <getpid>
64000940:	00408021 	move	s0,v0
64000944:	8e050000 	lw	a1,0(s0)
64000948:	3c086401 	lui	t0,0x6401
6400094c:	3c046401 	lui	a0,0x6401
64000950:	3c076401 	lui	a3,0x6401
64000954:	2503bf6c 	addiu	v1,t0,-16532
64000958:	24090161 	li	t1,353
6400095c:	2484c650 	addiu	a0,a0,-14768
64000960:	00403021 	move	a2,v0
64000964:	24e7c634 	addiu	a3,a3,-14796
64000968:	afa30014 	sw	v1,20(sp)
6400096c:	0d002fb9 	jal	6400bee4 <printf>
64000970:	afa90010 	sw	t1,16(sp)
64000974:	1000ffe7 	b	64000914 <browser_browsing_option_init+0x284>
64000978:	00001821 	move	v1,zero
6400097c:	0d002ac1 	jal	6400ab04 <__errno>
64000980:	00000000 	nop
64000984:	0d002ab8 	jal	6400aae0 <getpid>
64000988:	00409021 	move	s2,v0
6400098c:	8e450000 	lw	a1,0(s2)
64000990:	3c0d6401 	lui	t5,0x6401
64000994:	3c0b6401 	lui	t3,0x6401
64000998:	3c066401 	lui	a2,0x6401
6400099c:	24c4c688 	addiu	a0,a2,-14712
640009a0:	240c0168 	li	t4,360
640009a4:	256abf6c 	addiu	t2,t3,-16532
640009a8:	00403021 	move	a2,v0
640009ac:	25a7c634 	addiu	a3,t5,-14796
640009b0:	afac0010 	sw	t4,16(sp)
640009b4:	0d002fb9 	jal	6400bee4 <printf>
640009b8:	afaa0014 	sw	t2,20(sp)
640009bc:	0d00285f 	jal	6400a17c <menu_delete>
640009c0:	8e24e0c4 	lw	a0,-7996(s1)
640009c4:	00001821 	move	v1,zero
640009c8:	1000ffd2 	b	64000914 <browser_browsing_option_init+0x284>
640009cc:	ae20e0c4 	sw	zero,-7996(s1)
640009d0:	0d00285f 	jal	6400a17c <menu_delete>
640009d4:	8e24e0c4 	lw	a0,-7996(s1)
640009d8:	00001821 	move	v1,zero
640009dc:	1000ffcd 	b	64000914 <browser_browsing_option_init+0x284>
640009e0:	ae20e0c4 	sw	zero,-7996(s1)

640009e4 <browser_browsing_option_deinit>:
640009e4:	27bdffe8 	addiu	sp,sp,-24
640009e8:	afb00010 	sw	s0,16(sp)
640009ec:	afbf0014 	sw	ra,20(sp)
640009f0:	3c106401 	lui	s0,0x6401
640009f4:	8e02e0c4 	lw	v0,-7996(s0)
640009f8:	14400006 	bnez	v0,64000a14 <browser_browsing_option_deinit+0x30>
640009fc:	00402021 	move	a0,v0
64000a00:	8fbf0014 	lw	ra,20(sp)
64000a04:	8fb00010 	lw	s0,16(sp)
64000a08:	24020001 	li	v0,1
64000a0c:	03e00008 	jr	ra
64000a10:	27bd0018 	addiu	sp,sp,24
64000a14:	0d00285f 	jal	6400a17c <menu_delete>
64000a18:	00000000 	nop
64000a1c:	ae00e0c4 	sw	zero,-7996(s0)
64000a20:	8fbf0014 	lw	ra,20(sp)
64000a24:	8fb00010 	lw	s0,16(sp)
64000a28:	24020001 	li	v0,1
64000a2c:	03e00008 	jr	ra
64000a30:	27bd0018 	addiu	sp,sp,24

64000a34 <browser_browsing_option_enter>:
64000a34:	27bdffe8 	addiu	sp,sp,-24
64000a38:	afbf0014 	sw	ra,20(sp)
64000a3c:	afb00010 	sw	s0,16(sp)
64000a40:	0d0001a4 	jal	64000690 <browser_browsing_option_init>
64000a44:	00808021 	move	s0,a0
64000a48:	00402821 	move	a1,v0
64000a4c:	0d002898 	jal	6400a260 <menuview_set_menu>
64000a50:	02002021 	move	a0,s0
64000a54:	8fbf0014 	lw	ra,20(sp)
64000a58:	8fb00010 	lw	s0,16(sp)
64000a5c:	24020001 	li	v0,1
64000a60:	03e00008 	jr	ra
64000a64:	27bd0018 	addiu	sp,sp,24

64000a68 <browser_browsing_option_exit>:
64000a68:	27bdffe8 	addiu	sp,sp,-24
64000a6c:	afb00010 	sw	s0,16(sp)
64000a70:	afbf0014 	sw	ra,20(sp)
64000a74:	0d000279 	jal	640009e4 <browser_browsing_option_deinit>
64000a78:	00808021 	move	s0,a0
64000a7c:	02002021 	move	a0,s0
64000a80:	0d0015e8 	jal	640057a0 <browser_browsing_widget_option_exit>
64000a84:	00002821 	move	a1,zero
64000a88:	8fbf0014 	lw	ra,20(sp)
64000a8c:	8fb00010 	lw	s0,16(sp)
64000a90:	24020001 	li	v0,1
64000a94:	03e00008 	jr	ra
64000a98:	27bd0018 	addiu	sp,sp,24

64000a9c <opt_delete_process>:
64000a9c:	27bdffc8 	addiu	sp,sp,-56
64000aa0:	24020002 	li	v0,2
64000aa4:	afbf0030 	sw	ra,48(sp)
64000aa8:	afb1002c 	sw	s1,44(sp)
64000aac:	10a20010 	beq	a1,v0,64000af0 <opt_delete_process+0x54>
64000ab0:	afb00028 	sw	s0,40(sp)
64000ab4:	24060003 	li	a2,3
64000ab8:	10a60007 	beq	a1,a2,64000ad8 <opt_delete_process+0x3c>
64000abc:	00000000 	nop
64000ac0:	00001021 	move	v0,zero
64000ac4:	8fbf0030 	lw	ra,48(sp)
64000ac8:	8fb1002c 	lw	s1,44(sp)
64000acc:	8fb00028 	lw	s0,40(sp)
64000ad0:	03e00008 	jr	ra
64000ad4:	27bd0038 	addiu	sp,sp,56
64000ad8:	5080fffa 	beqzl	a0,64000ac4 <opt_delete_process+0x28>
64000adc:	00001021 	move	v0,zero
64000ae0:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
64000ae4:	00000000 	nop
64000ae8:	1000fff6 	b	64000ac4 <opt_delete_process+0x28>
64000aec:	00001021 	move	v0,zero
64000af0:	10800003 	beqz	a0,64000b00 <opt_delete_process+0x64>
64000af4:	00000000 	nop
64000af8:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
64000afc:	00000000 	nop
64000b00:	0d002900 	jal	6400a400 <sys_power_threshold_check>
64000b04:	24040001 	li	a0,1
64000b08:	14400012 	bnez	v0,64000b54 <opt_delete_process+0xb8>
64000b0c:	3c106401 	lui	s0,0x6401
64000b10:	3c0c6401 	lui	t4,0x6401
64000b14:	8d8be540 	lw	t3,-6848(t4)
64000b18:	240a0005 	li	t2,5
64000b1c:	8d690060 	lw	t1,96(t3)
64000b20:	afaa0018 	sw	t2,24(sp)
64000b24:	9128001e 	lbu	t0,30(t1)
64000b28:	9127001d 	lbu	a3,29(t1)
64000b2c:	00082200 	sll	a0,t0,0x8
64000b30:	00872825 	or	a1,a0,a3
64000b34:	3c106401 	lui	s0,0x6401
64000b38:	24030001 	li	v1,1
64000b3c:	27a40018 	addiu	a0,sp,24
64000b40:	a7a5001c 	sh	a1,28(sp)
64000b44:	0d00283e 	jal	6400a0f8 <dialog_modal>
64000b48:	ae03e0c0 	sw	v1,-8000(s0)
64000b4c:	1000ffdc 	b	64000ac0 <opt_delete_process+0x24>
64000b50:	ae00e0c0 	sw	zero,-8000(s0)
64000b54:	8e11e540 	lw	s1,-6848(s0)
64000b58:	afa00018 	sw	zero,24(sp)
64000b5c:	8e220040 	lw	v0,64(s1)
64000b60:	3c186400 	lui	t8,0x6400
64000b64:	9046001e 	lbu	a2,30(v0)
64000b68:	905f001d 	lbu	ra,29(v0)
64000b6c:	0006ca00 	sll	t9,a2,0x8
64000b70:	033f7825 	or	t7,t9,ra
64000b74:	27a40018 	addiu	a0,sp,24
64000b78:	240e0001 	li	t6,1
64000b7c:	2705059c 	addiu	a1,t8,1436
64000b80:	a7af001c 	sh	t7,28(sp)
64000b84:	0d002838 	jal	6400a0e0 <dialog_create>
64000b88:	afae0020 	sw	t6,32(sp)
64000b8c:	8e0de540 	lw	t5,-6848(s0)
64000b90:	ae220078 	sw	v0,120(s1)
64000b94:	8da40078 	lw	a0,120(t5)
64000b98:	10800005 	beqz	a0,64000bb0 <opt_delete_process+0x114>
64000b9c:	00000000 	nop
64000ba0:	0d002832 	jal	6400a0c8 <dialog_paint>
64000ba4:	00000000 	nop
64000ba8:	1000ffc6 	b	64000ac4 <opt_delete_process+0x28>
64000bac:	00001021 	move	v0,zero
64000bb0:	0d002ac1 	jal	6400ab04 <__errno>
64000bb4:	00000000 	nop
64000bb8:	0d002ab8 	jal	6400aae0 <getpid>
64000bbc:	00408821 	move	s1,v0
64000bc0:	8e250000 	lw	a1,0(s1)
64000bc4:	3c086401 	lui	t0,0x6401
64000bc8:	3c046401 	lui	a0,0x6401
64000bcc:	3c076401 	lui	a3,0x6401
64000bd0:	2409020b 	li	t1,523
64000bd4:	2503bf8c 	addiu	v1,t0,-16500
64000bd8:	2484c6d0 	addiu	a0,a0,-14640
64000bdc:	00403021 	move	a2,v0
64000be0:	24e7c634 	addiu	a3,a3,-14796
64000be4:	afa90010 	sw	t1,16(sp)
64000be8:	0d002fb9 	jal	6400bee4 <printf>
64000bec:	afa30014 	sw	v1,20(sp)
64000bf0:	1000ffb4 	b	64000ac4 <opt_delete_process+0x28>
64000bf4:	2402ffff 	li	v0,-1

64000bf8 <browser_widget_filelist_exit>:
64000bf8:	27bdffe8 	addiu	sp,sp,-24
64000bfc:	afbf0010 	sw	ra,16(sp)
64000c00:	8c820018 	lw	v0,24(a0)
64000c04:	0040f809 	jalr	v0
64000c08:	24050001 	li	a1,1
64000c0c:	8fbf0010 	lw	ra,16(sp)
64000c10:	24020001 	li	v0,1
64000c14:	03e00008 	jr	ra
64000c18:	27bd0018 	addiu	sp,sp,24

64000c1c <_entry_view_init>:
64000c1c:	27bdffd8 	addiu	sp,sp,-40
64000c20:	afb20020 	sw	s2,32(sp)
64000c24:	afb1001c 	sw	s1,28(sp)
64000c28:	afb00018 	sw	s0,24(sp)
64000c2c:	afbf0024 	sw	ra,36(sp)
64000c30:	00808021 	move	s0,a0
64000c34:	3c056400 	lui	a1,0x6400
64000c38:	8c84000c 	lw	a0,12(a0)
64000c3c:	0d002883 	jal	6400a20c <menuview_create>
64000c40:	24a542f4 	addiu	a1,a1,17140
64000c44:	3c116401 	lui	s1,0x6401
64000c48:	00402021 	move	a0,v0
64000c4c:	2412ffff 	li	s2,-1
64000c50:	14400018 	bnez	v0,64000cb4 <_entry_view_init+0x98>
64000c54:	ae020004 	sw	v0,4(s0)
64000c58:	0d002ac1 	jal	6400ab04 <__errno>
64000c5c:	00000000 	nop
64000c60:	0d002ab8 	jal	6400aae0 <getpid>
64000c64:	00408021 	move	s0,v0
64000c68:	8e050000 	lw	a1,0(s0)
64000c6c:	3c036401 	lui	v1,0x6401
64000c70:	3c046401 	lui	a0,0x6401
64000c74:	3c076401 	lui	a3,0x6401
64000c78:	00403021 	move	a2,v0
64000c7c:	24080139 	li	t0,313
64000c80:	2462bfa0 	addiu	v0,v1,-16480
64000c84:	2484c70c 	addiu	a0,a0,-14580
64000c88:	24e7c74c 	addiu	a3,a3,-14516
64000c8c:	afa80010 	sw	t0,16(sp)
64000c90:	0d002fb9 	jal	6400bee4 <printf>
64000c94:	afa20014 	sw	v0,20(sp)
64000c98:	8fbf0024 	lw	ra,36(sp)
64000c9c:	8fb20020 	lw	s2,32(sp)
64000ca0:	8fb1001c 	lw	s1,28(sp)
64000ca4:	8fb00018 	lw	s0,24(sp)
64000ca8:	00001021 	move	v0,zero
64000cac:	03e00008 	jr	ra
64000cb0:	27bd0028 	addiu	sp,sp,40
64000cb4:	3c0b6401 	lui	t3,0x6401
64000cb8:	8d69e0d4 	lw	t1,-7980(t3)
64000cbc:	8c4a0004 	lw	t2,4(v0)
64000cc0:	8e050008 	lw	a1,8(s0)
64000cc4:	0d002898 	jal	6400a260 <menuview_set_menu>
64000cc8:	ad2a0014 	sw	t2,20(t1)
64000ccc:	8e26e024 	lw	a2,-8156(s1)
64000cd0:	10d20006 	beq	a2,s2,64000cec <_entry_view_init+0xd0>
64000cd4:	00c02821 	move	a1,a2
64000cd8:	0d002862 	jal	6400a188 <menu_set_cur_index>
64000cdc:	8e040008 	lw	a0,8(s0)
64000ce0:	8e2ce024 	lw	t4,-8156(s1)
64000ce4:	0242600a 	movz	t4,s2,v0
64000ce8:	ae2ce024 	sw	t4,-8156(s1)
64000cec:	8fbf0024 	lw	ra,36(sp)
64000cf0:	8fb20020 	lw	s2,32(sp)
64000cf4:	8fb1001c 	lw	s1,28(sp)
64000cf8:	8fb00018 	lw	s0,24(sp)
64000cfc:	24020001 	li	v0,1
64000d00:	03e00008 	jr	ra
64000d04:	27bd0028 	addiu	sp,sp,40

64000d08 <_content_view_unload>:
64000d08:	27bdffe8 	addiu	sp,sp,-24
64000d0c:	afb00010 	sw	s0,16(sp)
64000d10:	afbf0014 	sw	ra,20(sp)
64000d14:	8c820004 	lw	v0,4(a0)
64000d18:	00808021 	move	s0,a0
64000d1c:	14400006 	bnez	v0,64000d38 <_content_view_unload+0x30>
64000d20:	00402021 	move	a0,v0
64000d24:	8fbf0014 	lw	ra,20(sp)
64000d28:	8fb00010 	lw	s0,16(sp)
64000d2c:	24020001 	li	v0,1
64000d30:	03e00008 	jr	ra
64000d34:	27bd0018 	addiu	sp,sp,24
64000d38:	0d002886 	jal	6400a218 <menuview_delete>
64000d3c:	00000000 	nop
64000d40:	3c036401 	lui	v1,0x6401
64000d44:	8c64e0d4 	lw	a0,-7980(v1)
64000d48:	ae000004 	sw	zero,4(s0)
64000d4c:	8fbf0014 	lw	ra,20(sp)
64000d50:	8fb00010 	lw	s0,16(sp)
64000d54:	24020001 	li	v0,1
64000d58:	27bd0018 	addiu	sp,sp,24
64000d5c:	03e00008 	jr	ra
64000d60:	ac800014 	sw	zero,20(a0)

64000d64 <_entry_get_path>:
64000d64:	27bdffe8 	addiu	sp,sp,-24
64000d68:	afbf0010 	sw	ra,16(sp)
64000d6c:	0d002865 	jal	6400a194 <menu_get_cur_index>
64000d70:	8c840008 	lw	a0,8(a0)
64000d74:	3c076401 	lui	a3,0x6401
64000d78:	00022080 	sll	a0,v0,0x2
64000d7c:	24e6e014 	addiu	a2,a3,-8172
64000d80:	00862821 	addu	a1,a0,a2
64000d84:	8ca40000 	lw	a0,0(a1)
64000d88:	3c026401 	lui	v0,0x6401
64000d8c:	24030001 	li	v1,1
64000d90:	10830008 	beq	a0,v1,64000db4 <_entry_get_path+0x50>
64000d94:	2442c770 	addiu	v0,v0,-14480
64000d98:	3c086401 	lui	t0,0x6401
64000d9c:	10800005 	beqz	a0,64000db4 <_entry_get_path+0x50>
64000da0:	2502c77c 	addiu	v0,t0,-14468
64000da4:	3c0a6401 	lui	t2,0x6401
64000da8:	24090002 	li	t1,2
64000dac:	14890004 	bne	a0,t1,64000dc0 <_entry_get_path+0x5c>
64000db0:	2542c788 	addiu	v0,t2,-14456
64000db4:	8fbf0010 	lw	ra,16(sp)
64000db8:	03e00008 	jr	ra
64000dbc:	27bd0018 	addiu	sp,sp,24
64000dc0:	8fbf0010 	lw	ra,16(sp)
64000dc4:	00001021 	move	v0,zero
64000dc8:	03e00008 	jr	ra
64000dcc:	27bd0018 	addiu	sp,sp,24

64000dd0 <_content_init>:
64000dd0:	27bdffd8 	addiu	sp,sp,-40
64000dd4:	afb20020 	sw	s2,32(sp)
64000dd8:	afb00018 	sw	s0,24(sp)
64000ddc:	afbf0024 	sw	ra,36(sp)
64000de0:	afb1001c 	sw	s1,28(sp)
64000de4:	3c126401 	lui	s2,0x6401
64000de8:	8e45e0d4 	lw	a1,-7980(s2)
64000dec:	8ca3002c 	lw	v1,44(a1)
64000df0:	8c710004 	lw	s1,4(v1)
64000df4:	8e22000c 	lw	v0,12(s1)
64000df8:	1040005e 	beqz	v0,64000f74 <_content_init+0x1a4>
64000dfc:	00808021 	move	s0,a0
64000e00:	8e260010 	lw	a2,16(s1)
64000e04:	10c00073 	beqz	a2,64000fd4 <_content_init+0x204>
64000e08:	3c026401 	lui	v0,0x6401
64000e0c:	0010c880 	sll	t9,s0,0x2
64000e10:	245fe014 	addiu	ra,v0,-8172
64000e14:	033fc021 	addu	t8,t9,ra
64000e18:	8f040000 	lw	a0,0(t8)
64000e1c:	240f0001 	li	t7,1
64000e20:	508f0083 	beql	a0,t7,64001030 <_content_init+0x260>
64000e24:	3c046401 	lui	a0,0x6401
64000e28:	3c036401 	lui	v1,0x6401
64000e2c:	14800018 	bnez	a0,64000e90 <_content_init+0xc0>
64000e30:	2465c7a4 	addiu	a1,v1,-14428
64000e34:	ae2500a8 	sw	a1,168(s1)
64000e38:	0d002a8c 	jal	6400aa30 <fsel_setworkdir>
64000e3c:	00c02021 	move	a0,a2
64000e40:	1440001b 	bnez	v0,64000eb0 <_content_init+0xe0>
64000e44:	240c0005 	li	t4,5
64000e48:	3c0b6400 	lui	t3,0x6400
64000e4c:	ae2c0008 	sw	t4,8(s1)
64000e50:	256546b8 	addiu	a1,t3,18104
64000e54:	0d002883 	jal	6400a20c <menuview_create>
64000e58:	24040005 	li	a0,5
64000e5c:	1040002c 	beqz	v0,64000f10 <_content_init+0x140>
64000e60:	ae220004 	sw	v0,4(s1)
64000e64:	8e51e0d4 	lw	s1,-7980(s2)
64000e68:	8c4e0004 	lw	t6,4(v0)
64000e6c:	24040001 	li	a0,1
64000e70:	ae2e0014 	sw	t6,20(s1)
64000e74:	8fbf0024 	lw	ra,36(sp)
64000e78:	8fb20020 	lw	s2,32(sp)
64000e7c:	8fb1001c 	lw	s1,28(sp)
64000e80:	8fb00018 	lw	s0,24(sp)
64000e84:	00801021 	move	v0,a0
64000e88:	03e00008 	jr	ra
64000e8c:	27bd0028 	addiu	sp,sp,40
64000e90:	24050002 	li	a1,2
64000e94:	10850068 	beq	a0,a1,64001038 <_content_init+0x268>
64000e98:	3c086401 	lui	t0,0x6401
64000e9c:	8e2500a8 	lw	a1,168(s1)
64000ea0:	0d002a8c 	jal	6400aa30 <fsel_setworkdir>
64000ea4:	00c02021 	move	a0,a2
64000ea8:	1040ffe7 	beqz	v0,64000e48 <_content_init+0x78>
64000eac:	240c0005 	li	t4,5
64000eb0:	0d002ac1 	jal	6400ab04 <__errno>
64000eb4:	00000000 	nop
64000eb8:	0d002ab8 	jal	6400aae0 <getpid>
64000ebc:	00408021 	move	s0,v0
64000ec0:	8e050000 	lw	a1,0(s0)
64000ec4:	3c0a6401 	lui	t2,0x6401
64000ec8:	3c066401 	lui	a2,0x6401
64000ecc:	3c076401 	lui	a3,0x6401
64000ed0:	24c4c7c0 	addiu	a0,a2,-14400
64000ed4:	2549bfb4 	addiu	t1,t2,-16460
64000ed8:	00403021 	move	a2,v0
64000edc:	24e7c74c 	addiu	a3,a3,-14516
64000ee0:	241001ee 	li	s0,494
64000ee4:	afa90014 	sw	t1,20(sp)
64000ee8:	0d002fb9 	jal	6400bee4 <printf>
64000eec:	afb00010 	sw	s0,16(sp)
64000ef0:	240c0005 	li	t4,5
64000ef4:	3c0b6400 	lui	t3,0x6400
64000ef8:	ae2c0008 	sw	t4,8(s1)
64000efc:	256546b8 	addiu	a1,t3,18104
64000f00:	0d002883 	jal	6400a20c <menuview_create>
64000f04:	24040005 	li	a0,5
64000f08:	1440ffd6 	bnez	v0,64000e64 <_content_init+0x94>
64000f0c:	ae220004 	sw	v0,4(s1)
64000f10:	0d002ac1 	jal	6400ab04 <__errno>
64000f14:	3c126401 	lui	s2,0x6401
64000f18:	0d002ab8 	jal	6400aae0 <getpid>
64000f1c:	00408021 	move	s0,v0
64000f20:	3c0d6401 	lui	t5,0x6401
64000f24:	8e050000 	lw	a1,0(s0)
64000f28:	25a4c800 	addiu	a0,t5,-14336
64000f2c:	00403021 	move	a2,v0
64000f30:	2647c74c 	addiu	a3,s2,-14516
64000f34:	240301f5 	li	v1,501
64000f38:	3c186401 	lui	t8,0x6401
64000f3c:	270fbfb4 	addiu	t7,t8,-16460
64000f40:	afa30010 	sw	v1,16(sp)
64000f44:	0d002fb9 	jal	6400bee4 <printf>
64000f48:	afaf0014 	sw	t7,20(sp)
64000f4c:	0d002fc5 	jal	6400bf14 <dlclose>
64000f50:	8e24000c 	lw	a0,12(s1)
64000f54:	00002021 	move	a0,zero
64000f58:	8fbf0024 	lw	ra,36(sp)
64000f5c:	8fb20020 	lw	s2,32(sp)
64000f60:	8fb1001c 	lw	s1,28(sp)
64000f64:	8fb00018 	lw	s0,24(sp)
64000f68:	00801021 	move	v0,a0
64000f6c:	03e00008 	jr	ra
64000f70:	27bd0028 	addiu	sp,sp,40
64000f74:	3c046401 	lui	a0,0x6401
64000f78:	2484c828 	addiu	a0,a0,-14296
64000f7c:	0d002fc2 	jal	6400bf08 <dlopen>
64000f80:	24050001 	li	a1,1
64000f84:	1440ff9e 	bnez	v0,64000e00 <_content_init+0x30>
64000f88:	ae22000c 	sw	v0,12(s1)
64000f8c:	0d002ac1 	jal	6400ab04 <__errno>
64000f90:	00000000 	nop
64000f94:	0d002ab8 	jal	6400aae0 <getpid>
64000f98:	00408021 	move	s0,v0
64000f9c:	8e050000 	lw	a1,0(s0)
64000fa0:	3c066401 	lui	a2,0x6401
64000fa4:	3c096401 	lui	t1,0x6401
64000fa8:	3c076401 	lui	a3,0x6401
64000fac:	24c4c834 	addiu	a0,a2,-14284
64000fb0:	240a01bf 	li	t2,447
64000fb4:	2528bfb4 	addiu	t0,t1,-16460
64000fb8:	00403021 	move	a2,v0
64000fbc:	24e7c74c 	addiu	a3,a3,-14516
64000fc0:	afaa0010 	sw	t2,16(sp)
64000fc4:	0d002fb9 	jal	6400bee4 <printf>
64000fc8:	afa80014 	sw	t0,20(sp)
64000fcc:	1000ffe2 	b	64000f58 <_content_init+0x188>
64000fd0:	00002021 	move	a0,zero
64000fd4:	0d002a98 	jal	6400aa60 <fsel_open>
64000fd8:	00000000 	nop
64000fdc:	10400018 	beqz	v0,64001040 <_content_init+0x270>
64000fe0:	ae220010 	sw	v0,16(s1)
64000fe4:	24060003 	li	a2,3
64000fe8:	3c0e6401 	lui	t6,0x6401
64000fec:	00402021 	move	a0,v0
64000ff0:	24050002 	li	a1,2
64000ff4:	0d002a83 	jal	6400aa0c <fsel_subdir_setting>
64000ff8:	adc2e0d0 	sw	v0,-7984(t6)
64000ffc:	3c0d6401 	lui	t5,0x6401
64001000:	8e240010 	lw	a0,16(s1)
64001004:	0d002aa0 	jal	6400aa80 <fsel_sortstyle>
64001008:	8da5e100 	lw	a1,-7936(t5)
6400100c:	3c026401 	lui	v0,0x6401
64001010:	0010c880 	sll	t9,s0,0x2
64001014:	245fe014 	addiu	ra,v0,-8172
64001018:	033fc021 	addu	t8,t9,ra
6400101c:	8f040000 	lw	a0,0(t8)
64001020:	240f0001 	li	t7,1
64001024:	148fff80 	bne	a0,t7,64000e28 <_content_init+0x58>
64001028:	8e260010 	lw	a2,16(s1)
6400102c:	3c046401 	lui	a0,0x6401
64001030:	1000ff80 	b	64000e34 <_content_init+0x64>
64001034:	2485c798 	addiu	a1,a0,-14440
64001038:	1000ff7e 	b	64000e34 <_content_init+0x64>
6400103c:	2505c7b0 	addiu	a1,t0,-14416
64001040:	0d002ac1 	jal	6400ab04 <__errno>
64001044:	00000000 	nop
64001048:	0d002ab8 	jal	6400aae0 <getpid>
6400104c:	00409021 	move	s2,v0
64001050:	3c0c6401 	lui	t4,0x6401
64001054:	3c0b6401 	lui	t3,0x6401
64001058:	8e450000 	lw	a1,0(s2)
6400105c:	2584c870 	addiu	a0,t4,-14224
64001060:	00403021 	move	a2,v0
64001064:	2567c74c 	addiu	a3,t3,-14516
64001068:	1000ffb3 	b	64000f38 <_content_init+0x168>
6400106c:	240301ca 	li	v1,458

64001070 <browser_widget_filelist_paint>:
64001070:	8c830000 	lw	v1,0(a0)
64001074:	10600005 	beqz	v1,6400108c <browser_widget_filelist_paint+0x1c>
64001078:	24020001 	li	v0,1
6400107c:	50620007 	beql	v1,v0,6400109c <browser_widget_filelist_paint+0x2c>
64001080:	8c86002c 	lw	a2,44(a0)
64001084:	03e00008 	jr	ra
64001088:	00000000 	nop
6400108c:	8c85002c 	lw	a1,44(a0)
64001090:	8ca30000 	lw	v1,0(a1)
64001094:	09002889 	j	6400a224 <menuview_paint>
64001098:	8c640004 	lw	a0,4(v1)
6400109c:	8cc30004 	lw	v1,4(a2)
640010a0:	09002889 	j	6400a224 <menuview_paint>
640010a4:	8c640004 	lw	a0,4(v1)

640010a8 <_content_populate_dirs>:
640010a8:	3c0a6401 	lui	t2,0x6401
640010ac:	27bdff90 	addiu	sp,sp,-112
640010b0:	8d49e0d4 	lw	t1,-7980(t2)
640010b4:	afb50064 	sw	s5,100(sp)
640010b8:	afb40060 	sw	s4,96(sp)
640010bc:	afb10054 	sw	s1,84(sp)
640010c0:	afbf006c 	sw	ra,108(sp)
640010c4:	afb60068 	sw	s6,104(sp)
640010c8:	afb3005c 	sw	s3,92(sp)
640010cc:	afb20058 	sw	s2,88(sp)
640010d0:	afb00050 	sw	s0,80(sp)
640010d4:	8d28002c 	lw	t0,44(t1)
640010d8:	00808821 	move	s1,a0
640010dc:	8d100004 	lw	s0,4(t0)
640010e0:	0000a821 	move	s5,zero
640010e4:	8e1200b0 	lw	s2,176(s0)
640010e8:	8e460004 	lw	a2,4(s2)
640010ec:	8e470008 	lw	a3,8(s2)
640010f0:	00c72823 	subu	a1,a2,a3
640010f4:	24a20001 	addiu	v0,a1,1
640010f8:	0082182a 	slt	v1,a0,v0
640010fc:	0043880a 	movz	s1,v0,v1
64001100:	1a200031 	blez	s1,640011c8 <_content_populate_dirs+0x120>
64001104:	0000a021 	move	s4,zero
64001108:	001159c0 	sll	t3,s1,0x7
6400110c:	01712021 	addu	a0,t3,s1
64001110:	0d002fbc 	jal	6400bef0 <malloc>
64001114:	000420c0 	sll	a0,a0,0x3
64001118:	8e040010 	lw	a0,16(s0)
6400111c:	8e460008 	lw	a2,8(s2)
64001120:	02203821 	move	a3,s1
64001124:	00402821 	move	a1,v0
64001128:	0040b021 	move	s6,v0
6400112c:	0d002a9a 	jal	6400aa68 <fsel_listdir>
64001130:	afa00010 	sw	zero,16(sp)
64001134:	0040a821 	move	s5,v0
64001138:	1840001f 	blez	v0,640011b8 <_content_populate_dirs+0x110>
6400113c:	02c08821 	move	s1,s6
64001140:	24130001 	li	s3,1
64001144:	00002821 	move	a1,zero
64001148:	24060034 	li	a2,52
6400114c:	0d002f28 	jal	6400bca0 <memset>
64001150:	27a40018 	addiu	a0,sp,24
64001154:	0d002dd0 	jal	6400b740 <strdup>
64001158:	26240004 	addiu	a0,s1,4
6400115c:	8e0c009c 	lw	t4,156(s0)
64001160:	11930024 	beq	t4,s3,640011f4 <_content_populate_dirs+0x14c>
64001164:	afa20034 	sw	v0,52(sp)
64001168:	8e030054 	lw	v1,84(s0)
6400116c:	8e050014 	lw	a1,20(s0)
64001170:	90640013 	lbu	a0,19(v1)
64001174:	906a0012 	lbu	t2,18(v1)
64001178:	00044a00 	sll	t1,a0,0x8
6400117c:	012a4025 	or	t0,t1,t2
64001180:	afa8001c 	sw	t0,28(sp)
64001184:	90a70013 	lbu	a3,19(a1)
64001188:	90a60012 	lbu	a2,18(a1)
6400118c:	8e440020 	lw	a0,32(s2)
64001190:	00072a00 	sll	a1,a3,0x8
64001194:	00a61825 	or	v1,a1,a2
64001198:	26940001 	addiu	s4,s4,1
6400119c:	27a50018 	addiu	a1,sp,24
640011a0:	afa30018 	sw	v1,24(sp)
640011a4:	0d002871 	jal	6400a1c4 <menu_append_item>
640011a8:	afb3002c 	sw	s3,44(sp)
640011ac:	0295102a 	slt	v0,s4,s5
640011b0:	1440ffe4 	bnez	v0,64001144 <_content_populate_dirs+0x9c>
640011b4:	26310408 	addiu	s1,s1,1032
640011b8:	12c00004 	beqz	s6,640011cc <_content_populate_dirs+0x124>
640011bc:	02a01021 	move	v0,s5
640011c0:	0d002fbf 	jal	6400befc <free>
640011c4:	02c02021 	move	a0,s6
640011c8:	02a01021 	move	v0,s5
640011cc:	8fbf006c 	lw	ra,108(sp)
640011d0:	8fb60068 	lw	s6,104(sp)
640011d4:	8fb50064 	lw	s5,100(sp)
640011d8:	8fb40060 	lw	s4,96(sp)
640011dc:	8fb3005c 	lw	s3,92(sp)
640011e0:	8fb20058 	lw	s2,88(sp)
640011e4:	8fb10054 	lw	s1,84(sp)
640011e8:	8fb00050 	lw	s0,80(sp)
640011ec:	03e00008 	jr	ra
640011f0:	27bd0070 	addiu	sp,sp,112
640011f4:	8e5f0008 	lw	ra,8(s2)
640011f8:	8e1800a0 	lw	t8,160(s0)
640011fc:	03f4c821 	addu	t9,ra,s4
64001200:	00197880 	sll	t7,t9,0x2
64001204:	01f87021 	addu	t6,t7,t8
64001208:	8dcdfffc 	lw	t5,-4(t6)
6400120c:	55b3ffd7 	bnel	t5,s3,6400116c <_content_populate_dirs+0xc4>
64001210:	8e030054 	lw	v1,84(s0)
64001214:	8e030074 	lw	v1,116(s0)
64001218:	1000ffd5 	b	64001170 <_content_populate_dirs+0xc8>
6400121c:	8e050034 	lw	a1,52(s0)

64001220 <_clear_menuitem>:
64001220:	27bdffe8 	addiu	sp,sp,-24
64001224:	afb00010 	sw	s0,16(sp)
64001228:	afbf0014 	sw	ra,20(sp)
6400122c:	1080000d 	beqz	a0,64001264 <_clear_menuitem+0x44>
64001230:	00808021 	move	s0,a0
64001234:	8c84001c 	lw	a0,28(a0)
64001238:	1480001d 	bnez	a0,640012b0 <_clear_menuitem+0x90>
6400123c:	00000000 	nop
64001240:	8e040028 	lw	a0,40(s0)
64001244:	5480000b 	bnezl	a0,64001274 <_clear_menuitem+0x54>
64001248:	8c820008 	lw	v0,8(a0)
6400124c:	8e040020 	lw	a0,32(s0)
64001250:	1480000f 	bnez	a0,64001290 <_clear_menuitem+0x70>
64001254:	00000000 	nop
64001258:	8e040024 	lw	a0,36(s0)
6400125c:	14800011 	bnez	a0,640012a4 <_clear_menuitem+0x84>
64001260:	8fbf0014 	lw	ra,20(sp)
64001264:	8fbf0014 	lw	ra,20(sp)
64001268:	8fb00010 	lw	s0,16(sp)
6400126c:	03e00008 	jr	ra
64001270:	27bd0018 	addiu	sp,sp,24
64001274:	14400012 	bnez	v0,640012c0 <_clear_menuitem+0xa0>
64001278:	00000000 	nop
6400127c:	0d002fbf 	jal	6400befc <free>
64001280:	00000000 	nop
64001284:	8e040020 	lw	a0,32(s0)
64001288:	5080fff4 	beqzl	a0,6400125c <_clear_menuitem+0x3c>
6400128c:	8e040024 	lw	a0,36(s0)
64001290:	0d002fbf 	jal	6400befc <free>
64001294:	00000000 	nop
64001298:	8e040024 	lw	a0,36(s0)
6400129c:	1080fff2 	beqz	a0,64001268 <_clear_menuitem+0x48>
640012a0:	8fbf0014 	lw	ra,20(sp)
640012a4:	8fb00010 	lw	s0,16(sp)
640012a8:	09002fbf 	j	6400befc <free>
640012ac:	27bd0018 	addiu	sp,sp,24
640012b0:	0d002fbf 	jal	6400befc <free>
640012b4:	00000000 	nop
640012b8:	1000ffe2 	b	64001244 <_clear_menuitem+0x24>
640012bc:	8e040028 	lw	a0,40(s0)
640012c0:	0d002fbf 	jal	6400befc <free>
640012c4:	00402021 	move	a0,v0
640012c8:	0d002fbf 	jal	6400befc <free>
640012cc:	8e040028 	lw	a0,40(s0)
640012d0:	1000ffed 	b	64001288 <_clear_menuitem+0x68>
640012d4:	8e040020 	lw	a0,32(s0)

640012d8 <_clear_menu>:
640012d8:	27bdffe0 	addiu	sp,sp,-32
640012dc:	afb10014 	sw	s1,20(sp)
640012e0:	afbf0018 	sw	ra,24(sp)
640012e4:	afb00010 	sw	s0,16(sp)
640012e8:	1080000e 	beqz	a0,64001324 <_clear_menu+0x4c>
640012ec:	00808821 	move	s1,a0
640012f0:	8c820008 	lw	v0,8(a0)
640012f4:	1840000b 	blez	v0,64001324 <_clear_menu+0x4c>
640012f8:	00008021 	move	s0,zero
640012fc:	02002821 	move	a1,s0
64001300:	0d00286b 	jal	6400a1ac <menu_get_item>
64001304:	02202021 	move	a0,s1
64001308:	0d000488 	jal	64001220 <_clear_menuitem>
6400130c:	00402021 	move	a0,v0
64001310:	8e240008 	lw	a0,8(s1)
64001314:	26100001 	addiu	s0,s0,1
64001318:	0204182a 	slt	v1,s0,a0
6400131c:	1460fff8 	bnez	v1,64001300 <_clear_menu+0x28>
64001320:	02002821 	move	a1,s0
64001324:	8fbf0018 	lw	ra,24(sp)
64001328:	8fb10014 	lw	s1,20(sp)
6400132c:	8fb00010 	lw	s0,16(sp)
64001330:	03e00008 	jr	ra
64001334:	27bd0020 	addiu	sp,sp,32

64001338 <_entry_unload>:
64001338:	27bdffe8 	addiu	sp,sp,-24
6400133c:	afb00010 	sw	s0,16(sp)
64001340:	afbf0014 	sw	ra,20(sp)
64001344:	8c820008 	lw	v0,8(a0)
64001348:	00808021 	move	s0,a0
6400134c:	1440000f 	bnez	v0,6400138c <_entry_unload+0x54>
64001350:	00402021 	move	a0,v0
64001354:	8e030004 	lw	v1,4(s0)
64001358:	14600005 	bnez	v1,64001370 <_entry_unload+0x38>
6400135c:	00602021 	move	a0,v1
64001360:	8fbf0014 	lw	ra,20(sp)
64001364:	8fb00010 	lw	s0,16(sp)
64001368:	03e00008 	jr	ra
6400136c:	27bd0018 	addiu	sp,sp,24
64001370:	0d002886 	jal	6400a218 <menuview_delete>
64001374:	00000000 	nop
64001378:	ae000004 	sw	zero,4(s0)
6400137c:	8fbf0014 	lw	ra,20(sp)
64001380:	8fb00010 	lw	s0,16(sp)
64001384:	03e00008 	jr	ra
64001388:	27bd0018 	addiu	sp,sp,24
6400138c:	0d0004b6 	jal	640012d8 <_clear_menu>
64001390:	00000000 	nop
64001394:	0d00285f 	jal	6400a17c <menu_delete>
64001398:	8e040008 	lw	a0,8(s0)
6400139c:	1000ffed 	b	64001354 <_entry_unload+0x1c>
640013a0:	ae000008 	sw	zero,8(s0)

640013a4 <_content_data_unload>:
640013a4:	27bdffe0 	addiu	sp,sp,-32
640013a8:	afb20018 	sw	s2,24(sp)
640013ac:	afbf001c 	sw	ra,28(sp)
640013b0:	afb10014 	sw	s1,20(sp)
640013b4:	afb00010 	sw	s0,16(sp)
640013b8:	8c9000b0 	lw	s0,176(a0)
640013bc:	1600000a 	bnez	s0,640013e8 <_content_data_unload+0x44>
640013c0:	00809021 	move	s2,a0
640013c4:	1000001a 	b	64001430 <_content_data_unload+0x8c>
640013c8:	8e440010 	lw	a0,16(s2)
640013cc:	8e030000 	lw	v1,0(s0)
640013d0:	14600010 	bnez	v1,64001414 <_content_data_unload+0x70>
640013d4:	00602021 	move	a0,v1
640013d8:	0d002fbf 	jal	6400befc <free>
640013dc:	02002021 	move	a0,s0
640013e0:	12200012 	beqz	s1,6400142c <_content_data_unload+0x88>
640013e4:	02208021 	move	s0,s1
640013e8:	8e020020 	lw	v0,32(s0)
640013ec:	8e110024 	lw	s1,36(s0)
640013f0:	1040fff6 	beqz	v0,640013cc <_content_data_unload+0x28>
640013f4:	00402021 	move	a0,v0
640013f8:	0d0004b6 	jal	640012d8 <_clear_menu>
640013fc:	00000000 	nop
64001400:	0d00285f 	jal	6400a17c <menu_delete>
64001404:	8e040020 	lw	a0,32(s0)
64001408:	8e030000 	lw	v1,0(s0)
6400140c:	1060fff2 	beqz	v1,640013d8 <_content_data_unload+0x34>
64001410:	00602021 	move	a0,v1
64001414:	0d002fbf 	jal	6400befc <free>
64001418:	00000000 	nop
6400141c:	0d002fbf 	jal	6400befc <free>
64001420:	02002021 	move	a0,s0
64001424:	1620fff0 	bnez	s1,640013e8 <_content_data_unload+0x44>
64001428:	02208021 	move	s0,s1
6400142c:	8e440010 	lw	a0,16(s2)
64001430:	1480000a 	bnez	a0,6400145c <_content_data_unload+0xb8>
64001434:	8fbf001c 	lw	ra,28(sp)
64001438:	ae40009c 	sw	zero,156(s2)
6400143c:	ae4000ac 	sw	zero,172(s2)
64001440:	ae4000b0 	sw	zero,176(s2)
64001444:	ae4000a0 	sw	zero,160(s2)
64001448:	8fb20018 	lw	s2,24(sp)
6400144c:	8fb10014 	lw	s1,20(sp)
64001450:	8fb00010 	lw	s0,16(sp)
64001454:	03e00008 	jr	ra
64001458:	27bd0020 	addiu	sp,sp,32
6400145c:	0d002a89 	jal	6400aa24 <fsel_close>
64001460:	00000000 	nop
64001464:	ae400010 	sw	zero,16(s2)
64001468:	ae40009c 	sw	zero,156(s2)
6400146c:	ae4000ac 	sw	zero,172(s2)
64001470:	ae4000b0 	sw	zero,176(s2)
64001474:	ae4000a0 	sw	zero,160(s2)
64001478:	8fbf001c 	lw	ra,28(sp)
6400147c:	8fb20018 	lw	s2,24(sp)
64001480:	8fb10014 	lw	s1,20(sp)
64001484:	8fb00010 	lw	s0,16(sp)
64001488:	03e00008 	jr	ra
6400148c:	27bd0020 	addiu	sp,sp,32

64001490 <_entry_data_init>:
64001490:	27bdff10 	addiu	sp,sp,-240
64001494:	3c026401 	lui	v0,0x6401
64001498:	24030002 	li	v1,2
6400149c:	afb300e4 	sw	s3,228(sp)
640014a0:	2453e014 	addiu	s3,v0,-8172
640014a4:	ac83000c 	sw	v1,12(a0)
640014a8:	afb400e8 	sw	s4,232(sp)
640014ac:	afb200e0 	sw	s2,224(sp)
640014b0:	afbf00ec 	sw	ra,236(sp)
640014b4:	00809021 	move	s2,a0
640014b8:	afb100dc 	sw	s1,220(sp)
640014bc:	afb000d8 	sw	s0,216(sp)
640014c0:	0000a021 	move	s4,zero
640014c4:	24040003 	li	a0,3
640014c8:	02601821 	move	v1,s3
640014cc:	24020002 	li	v0,2
640014d0:	2442ffff 	addiu	v0,v0,-1
640014d4:	ac640000 	sw	a0,0(v1)
640014d8:	0441fffd 	bgez	v0,640014d0 <_entry_data_init+0x40>
640014dc:	24630004 	addiu	v1,v1,4
640014e0:	8e440008 	lw	a0,8(s2)
640014e4:	1480003d 	bnez	a0,640015dc <_entry_data_init+0x14c>
640014e8:	00000000 	nop
640014ec:	0d00285c 	jal	6400a170 <menu_create>
640014f0:	00000000 	nop
640014f4:	1440001a 	bnez	v0,64001560 <_entry_data_init+0xd0>
640014f8:	ae420008 	sw	v0,8(s2)
640014fc:	0d002ac1 	jal	6400ab04 <__errno>
64001500:	00000000 	nop
64001504:	0d002ab8 	jal	6400aae0 <getpid>
64001508:	00408021 	move	s0,v0
6400150c:	8e050000 	lw	a1,0(s0)
64001510:	3c096401 	lui	t1,0x6401
64001514:	3c046401 	lui	a0,0x6401
64001518:	3c076401 	lui	a3,0x6401
6400151c:	240a00fd 	li	t2,253
64001520:	2528bfc4 	addiu	t0,t1,-16444
64001524:	2484c8a8 	addiu	a0,a0,-14168
64001528:	00403021 	move	a2,v0
6400152c:	24e7c74c 	addiu	a3,a3,-14516
64001530:	afaa0010 	sw	t2,16(sp)
64001534:	0d002fb9 	jal	6400bee4 <printf>
64001538:	afa80014 	sw	t0,20(sp)
6400153c:	8fbf00ec 	lw	ra,236(sp)
64001540:	8fb400e8 	lw	s4,232(sp)
64001544:	8fb300e4 	lw	s3,228(sp)
64001548:	8fb200e0 	lw	s2,224(sp)
6400154c:	8fb100dc 	lw	s1,220(sp)
64001550:	8fb000d8 	lw	s0,216(sp)
64001554:	00001021 	move	v0,zero
64001558:	03e00008 	jr	ra
6400155c:	27bd00f0 	addiu	sp,sp,240
64001560:	27a50050 	addiu	a1,sp,80
64001564:	0d002966 	jal	6400a598 <sys_get_hotplugin_dev_info>
64001568:	24040001 	li	a0,1
6400156c:	8fa50054 	lw	a1,84(sp)
64001570:	10a00020 	beqz	a1,640015f4 <_entry_data_init+0x164>
64001574:	24040002 	li	a0,2
64001578:	0d002966 	jal	6400a598 <sys_get_hotplugin_dev_info>
6400157c:	27a50090 	addiu	a1,sp,144
64001580:	8fb10094 	lw	s1,148(sp)
64001584:	12200032 	beqz	s1,64001650 <_entry_data_init+0x1c0>
64001588:	27b00058 	addiu	s0,sp,88
6400158c:	24040003 	li	a0,3
64001590:	0d002966 	jal	6400a598 <sys_get_hotplugin_dev_info>
64001594:	27a500d0 	addiu	a1,sp,208
64001598:	8faa00d4 	lw	t2,212(sp)
6400159c:	11400045 	beqz	t2,640016b4 <_entry_data_init+0x224>
640015a0:	27b10098 	addiu	s1,sp,152
640015a4:	3c146400 	lui	s4,0x6400
640015a8:	268544a8 	addiu	a1,s4,17576
640015ac:	24040001 	li	a0,1
640015b0:	0d002903 	jal	6400a40c <set_single_shot_timer>
640015b4:	00003021 	move	a2,zero
640015b8:	8fbf00ec 	lw	ra,236(sp)
640015bc:	8fb400e8 	lw	s4,232(sp)
640015c0:	8fb300e4 	lw	s3,228(sp)
640015c4:	8fb200e0 	lw	s2,224(sp)
640015c8:	8fb100dc 	lw	s1,220(sp)
640015cc:	8fb000d8 	lw	s0,216(sp)
640015d0:	24020001 	li	v0,1
640015d4:	03e00008 	jr	ra
640015d8:	27bd00f0 	addiu	sp,sp,240
640015dc:	0d0004b6 	jal	640012d8 <_clear_menu>
640015e0:	00000000 	nop
640015e4:	0d00285f 	jal	6400a17c <menu_delete>
640015e8:	8e440008 	lw	a0,8(s2)
640015ec:	1000ffbf 	b	640014ec <_entry_data_init+0x5c>
640015f0:	00000000 	nop
640015f4:	27a40018 	addiu	a0,sp,24
640015f8:	00002821 	move	a1,zero
640015fc:	0d002f28 	jal	6400bca0 <memset>
64001600:	24060034 	li	a2,52
64001604:	8e4e0010 	lw	t6,16(s2)
64001608:	240f0001 	li	t7,1
6400160c:	afaf002c 	sw	t7,44(sp)
64001610:	91cd001e 	lbu	t5,30(t6)
64001614:	91cc001d 	lbu	t4,29(t6)
64001618:	000d5a00 	sll	t3,t5,0x8
6400161c:	8e440008 	lw	a0,8(s2)
64001620:	016c3025 	or	a2,t3,t4
64001624:	27a50018 	addiu	a1,sp,24
64001628:	0d002871 	jal	6400a1c4 <menu_append_item>
6400162c:	afa60028 	sw	a2,40(sp)
64001630:	ae600000 	sw	zero,0(s3)
64001634:	24040002 	li	a0,2
64001638:	0d002966 	jal	6400a598 <sys_get_hotplugin_dev_info>
6400163c:	27a50090 	addiu	a1,sp,144
64001640:	8fb10094 	lw	s1,148(sp)
64001644:	1620ffd1 	bnez	s1,6400158c <_entry_data_init+0xfc>
64001648:	24140001 	li	s4,1
6400164c:	27b00058 	addiu	s0,sp,88
64001650:	24060034 	li	a2,52
64001654:	02002021 	move	a0,s0
64001658:	0d002f28 	jal	6400bca0 <memset>
6400165c:	00002821 	move	a1,zero
64001660:	24110001 	li	s1,1
64001664:	8e490018 	lw	t1,24(s2)
64001668:	afb1006c 	sw	s1,108(sp)
6400166c:	9122001e 	lbu	v0,30(t1)
64001670:	9128001d 	lbu	t0,29(t1)
64001674:	00021a00 	sll	v1,v0,0x8
64001678:	8e440008 	lw	a0,8(s2)
6400167c:	0068f825 	or	ra,v1,t0
64001680:	afbf0068 	sw	ra,104(sp)
64001684:	0d002871 	jal	6400a1c4 <menu_append_item>
64001688:	02002821 	move	a1,s0
6400168c:	0014c880 	sll	t9,s4,0x2
64001690:	0333c021 	addu	t8,t9,s3
64001694:	af110000 	sw	s1,0(t8)
64001698:	24040003 	li	a0,3
6400169c:	0d002966 	jal	6400a598 <sys_get_hotplugin_dev_info>
640016a0:	27a500d0 	addiu	a1,sp,208
640016a4:	8faa00d4 	lw	t2,212(sp)
640016a8:	1540ffbe 	bnez	t2,640015a4 <_entry_data_init+0x114>
640016ac:	26940001 	addiu	s4,s4,1
640016b0:	27b10098 	addiu	s1,sp,152
640016b4:	02202021 	move	a0,s1
640016b8:	00002821 	move	a1,zero
640016bc:	0d002f28 	jal	6400bca0 <memset>
640016c0:	24060034 	li	a2,52
640016c4:	8e440014 	lw	a0,20(s2)
640016c8:	240d0001 	li	t5,1
640016cc:	afad00ac 	sw	t5,172(sp)
640016d0:	908c001e 	lbu	t4,30(a0)
640016d4:	908b001d 	lbu	t3,29(a0)
640016d8:	000c2a00 	sll	a1,t4,0x8
640016dc:	8e440008 	lw	a0,8(s2)
640016e0:	00ab3025 	or	a2,a1,t3
640016e4:	02202821 	move	a1,s1
640016e8:	0d002871 	jal	6400a1c4 <menu_append_item>
640016ec:	afa600a8 	sw	a2,168(sp)
640016f0:	00143880 	sll	a3,s4,0x2
640016f4:	00f39021 	addu	s2,a3,s3
640016f8:	24130002 	li	s3,2
640016fc:	1000ffa9 	b	640015a4 <_entry_data_init+0x114>
64001700:	ae530000 	sw	s3,0(s2)

64001704 <_entry_reload>:
64001704:	27bdffe8 	addiu	sp,sp,-24
64001708:	afb00010 	sw	s0,16(sp)
6400170c:	afbf0014 	sw	ra,20(sp)
64001710:	0d0004ce 	jal	64001338 <_entry_unload>
64001714:	00808021 	move	s0,a0
64001718:	0d000524 	jal	64001490 <_entry_data_init>
6400171c:	02002021 	move	a0,s0
64001720:	0d000307 	jal	64000c1c <_entry_view_init>
64001724:	02002021 	move	a0,s0
64001728:	8fbf0014 	lw	ra,20(sp)
6400172c:	8fb00010 	lw	s0,16(sp)
64001730:	24020001 	li	v0,1
64001734:	03e00008 	jr	ra
64001738:	27bd0018 	addiu	sp,sp,24

6400173c <_content_populate_files>:
6400173c:	3c0a6401 	lui	t2,0x6401
64001740:	27bdff90 	addiu	sp,sp,-112
64001744:	8d49e0d4 	lw	t1,-7980(t2)
64001748:	afb60068 	sw	s6,104(sp)
6400174c:	afb50064 	sw	s5,100(sp)
64001750:	afb40060 	sw	s4,96(sp)
64001754:	afb00050 	sw	s0,80(sp)
64001758:	afbf006c 	sw	ra,108(sp)
6400175c:	afb3005c 	sw	s3,92(sp)
64001760:	afb20058 	sw	s2,88(sp)
64001764:	afb10054 	sw	s1,84(sp)
64001768:	8d28002c 	lw	t0,44(t1)
6400176c:	00808021 	move	s0,a0
64001770:	8d110004 	lw	s1,4(t0)
64001774:	0000a821 	move	s5,zero
64001778:	8e3300b0 	lw	s3,176(s1)
6400177c:	0000b021 	move	s6,zero
64001780:	8e660010 	lw	a2,16(s3)
64001784:	8e670014 	lw	a3,20(s3)
64001788:	00c72823 	subu	a1,a2,a3
6400178c:	24a20001 	addiu	v0,a1,1
64001790:	0082182a 	slt	v1,a0,v0
64001794:	0043800a 	movz	s0,v0,v1
64001798:	1a00000e 	blez	s0,640017d4 <_content_populate_files+0x98>
6400179c:	0000a021 	move	s4,zero
640017a0:	001059c0 	sll	t3,s0,0x7
640017a4:	01702021 	addu	a0,t3,s0
640017a8:	0d002fbc 	jal	6400bef0 <malloc>
640017ac:	000420c0 	sll	a0,a0,0x3
640017b0:	8e240010 	lw	a0,16(s1)
640017b4:	8e660014 	lw	a2,20(s3)
640017b8:	02003821 	move	a3,s0
640017bc:	00402821 	move	a1,v0
640017c0:	0040b021 	move	s6,v0
640017c4:	0d002a95 	jal	6400aa54 <fsel_listfile>
640017c8:	afa00010 	sw	zero,16(sp)
640017cc:	0040a821 	move	s5,v0
640017d0:	02c0a021 	move	s4,s6
640017d4:	1aa00024 	blez	s5,64001868 <_content_populate_files+0x12c>
640017d8:	00009021 	move	s2,zero
640017dc:	00002821 	move	a1,zero
640017e0:	24060034 	li	a2,52
640017e4:	26900004 	addiu	s0,s4,4
640017e8:	0d002f28 	jal	6400bca0 <memset>
640017ec:	27a40018 	addiu	a0,sp,24
640017f0:	0d002dd0 	jal	6400b740 <strdup>
640017f4:	02002021 	move	a0,s0
640017f8:	02002021 	move	a0,s0
640017fc:	0d0027b4 	jal	64009ed0 <find_file_type>
64001800:	afa20034 	sw	v0,52(sp)
64001804:	8e2d009c 	lw	t5,156(s1)
64001808:	00027080 	sll	t6,v0,0x2
6400180c:	240c0001 	li	t4,1
64001810:	11ac0024 	beq	t5,t4,640018a4 <_content_populate_files+0x168>
64001814:	01d12821 	addu	a1,t6,s1
64001818:	8ca30054 	lw	v1,84(a1)
6400181c:	8ca50014 	lw	a1,20(a1)
64001820:	906f0013 	lbu	t7,19(v1)
64001824:	906e0012 	lbu	t6,18(v1)
64001828:	000f6a00 	sll	t5,t7,0x8
6400182c:	01ae6025 	or	t4,t5,t6
64001830:	afac001c 	sw	t4,28(sp)
64001834:	90ab0013 	lbu	t3,19(a1)
64001838:	90a40012 	lbu	a0,18(a1)
6400183c:	000b5200 	sll	t2,t3,0x8
64001840:	01443025 	or	a2,t2,a0
64001844:	8e640020 	lw	a0,32(s3)
64001848:	27a50018 	addiu	a1,sp,24
6400184c:	26520001 	addiu	s2,s2,1
64001850:	afa60018 	sw	a2,24(sp)
64001854:	0d002871 	jal	6400a1c4 <menu_append_item>
64001858:	afa0002c 	sw	zero,44(sp)
6400185c:	0255282a 	slt	a1,s2,s5
64001860:	14a0ffde 	bnez	a1,640017dc <_content_populate_files+0xa0>
64001864:	26940408 	addiu	s4,s4,1032
64001868:	12c00004 	beqz	s6,6400187c <_content_populate_files+0x140>
6400186c:	02a01021 	move	v0,s5
64001870:	0d002fbf 	jal	6400befc <free>
64001874:	02c02021 	move	a0,s6
64001878:	02a01021 	move	v0,s5
6400187c:	8fbf006c 	lw	ra,108(sp)
64001880:	8fb60068 	lw	s6,104(sp)
64001884:	8fb50064 	lw	s5,100(sp)
64001888:	8fb40060 	lw	s4,96(sp)
6400188c:	8fb3005c 	lw	s3,92(sp)
64001890:	8fb20058 	lw	s2,88(sp)
64001894:	8fb10054 	lw	s1,84(sp)
64001898:	8fb00050 	lw	s0,80(sp)
6400189c:	03e00008 	jr	ra
640018a0:	27bd0070 	addiu	sp,sp,112
640018a4:	8e690004 	lw	t1,4(s3)
640018a8:	8e680014 	lw	t0,20(s3)
640018ac:	01323821 	addu	a3,t1,s2
640018b0:	00e81021 	addu	v0,a3,t0
640018b4:	8e2300a0 	lw	v1,160(s1)
640018b8:	0002f880 	sll	ra,v0,0x2
640018bc:	03e3c821 	addu	t9,ra,v1
640018c0:	8f38fffc 	lw	t8,-4(t9)
640018c4:	5300ffd5 	beqzl	t8,6400181c <_content_populate_files+0xe0>
640018c8:	8ca30054 	lw	v1,84(a1)
640018cc:	8ca30074 	lw	v1,116(a1)
640018d0:	1000ffd3 	b	64001820 <_content_populate_files+0xe4>
640018d4:	8ca50034 	lw	a1,52(a1)

640018d8 <_content_populate>:
640018d8:	3c066401 	lui	a2,0x6401
640018dc:	27bdffe0 	addiu	sp,sp,-32
640018e0:	8cc3e0d4 	lw	v1,-7980(a2)
640018e4:	afbf0018 	sw	ra,24(sp)
640018e8:	afb10014 	sw	s1,20(sp)
640018ec:	afb00010 	sw	s0,16(sp)
640018f0:	8c64002c 	lw	a0,44(v1)
640018f4:	8c650024 	lw	a1,36(v1)
640018f8:	8c910004 	lw	s1,4(a0)
640018fc:	24020001 	li	v0,1
64001900:	8e3000b0 	lw	s0,176(s1)
64001904:	ae020014 	sw	v0,20(s0)
64001908:	ae00000c 	sw	zero,12(s0)
6400190c:	ae020008 	sw	v0,8(s0)
64001910:	10a00017 	beqz	a1,64001970 <_content_populate+0x98>
64001914:	ae000018 	sw	zero,24(s0)
64001918:	3c086401 	lui	t0,0x6401
6400191c:	8d07e0d8 	lw	a3,-7976(t0)
64001920:	14e00013 	bnez	a3,64001970 <_content_populate+0x98>
64001924:	00000000 	nop
64001928:	8e2b00a4 	lw	t3,164(s1)
6400192c:	256affff 	addiu	t2,t3,-1
64001930:	2d490002 	sltiu	t1,t2,2
64001934:	1520000a 	bnez	t1,64001960 <_content_populate+0x88>
64001938:	8fbf0018 	lw	ra,24(sp)
6400193c:	8e0d001c 	lw	t5,28(s0)
64001940:	8e0e000c 	lw	t6,12(s0)
64001944:	01ae6023 	subu	t4,t5,t6
64001948:	19800005 	blez	t4,64001960 <_content_populate+0x88>
6400194c:	01802021 	move	a0,t4
64001950:	0d0005cf 	jal	6400173c <_content_populate_files>
64001954:	00000000 	nop
64001958:	ae020018 	sw	v0,24(s0)
6400195c:	8fbf0018 	lw	ra,24(sp)
64001960:	8fb10014 	lw	s1,20(sp)
64001964:	8fb00010 	lw	s0,16(sp)
64001968:	03e00008 	jr	ra
6400196c:	27bd0020 	addiu	sp,sp,32
64001970:	0d00042a 	jal	640010a8 <_content_populate_dirs>
64001974:	8e04001c 	lw	a0,28(s0)
64001978:	1000ffeb 	b	64001928 <_content_populate+0x50>
6400197c:	ae02000c 	sw	v0,12(s0)

64001980 <_content_refresh>:
64001980:	27bdffd8 	addiu	sp,sp,-40
64001984:	afb40020 	sw	s4,32(sp)
64001988:	afbf0024 	sw	ra,36(sp)
6400198c:	afb3001c 	sw	s3,28(sp)
64001990:	afb20018 	sw	s2,24(sp)
64001994:	afb10014 	sw	s1,20(sp)
64001998:	afb00010 	sw	s0,16(sp)
6400199c:	3c146401 	lui	s4,0x6401
640019a0:	8e82e0d4 	lw	v0,-7980(s4)
640019a4:	8c43002c 	lw	v1,44(v0)
640019a8:	8c710004 	lw	s1,4(v1)
640019ac:	8e3200b0 	lw	s2,176(s1)
640019b0:	12400028 	beqz	s2,64001a54 <_content_refresh+0xd4>
640019b4:	8e330010 	lw	s3,16(s1)
640019b8:	0d0004b6 	jal	640012d8 <_clear_menu>
640019bc:	8e440020 	lw	a0,32(s2)
640019c0:	0d00287a 	jal	6400a1e8 <menu_remove_all_items>
640019c4:	8e440020 	lw	a0,32(s2)
640019c8:	8e3000b0 	lw	s0,176(s1)
640019cc:	02602021 	move	a0,s3
640019d0:	0d002a92 	jal	6400aa48 <fsel_getfilenum>
640019d4:	24050002 	li	a1,2
640019d8:	ae020004 	sw	v0,4(s0)
640019dc:	02602021 	move	a0,s3
640019e0:	24050001 	li	a1,1
640019e4:	0d002a92 	jal	6400aa48 <fsel_getfilenum>
640019e8:	8e3000b0 	lw	s0,176(s1)
640019ec:	8e85e0d4 	lw	a1,-7980(s4)
640019f0:	ae020010 	sw	v0,16(s0)
640019f4:	8ca40024 	lw	a0,36(a1)
640019f8:	5480002d 	bnezl	a0,64001ab0 <_content_refresh+0x130>
640019fc:	8e2c00b0 	lw	t4,176(s1)
64001a00:	8e2800a4 	lw	t0,164(s1)
64001a04:	2507ffff 	addiu	a3,t0,-1
64001a08:	2ce60002 	sltiu	a2,a3,2
64001a0c:	50c00019 	beqzl	a2,64001a74 <_content_refresh+0xf4>
64001a10:	8e4b0004 	lw	t3,4(s2)
64001a14:	8e2900b0 	lw	t1,176(s1)
64001a18:	8e440020 	lw	a0,32(s2)
64001a1c:	8e450004 	lw	a1,4(s2)
64001a20:	0d002880 	jal	6400a200 <menu_set_global_size>
64001a24:	ad200010 	sw	zero,16(t1)
64001a28:	8e440020 	lw	a0,32(s2)
64001a2c:	0d00287d 	jal	6400a1f4 <menu_set_global_offset>
64001a30:	00002821 	move	a1,zero
64001a34:	8fbf0024 	lw	ra,36(sp)
64001a38:	8fb40020 	lw	s4,32(sp)
64001a3c:	8fb3001c 	lw	s3,28(sp)
64001a40:	8fb20018 	lw	s2,24(sp)
64001a44:	8fb10014 	lw	s1,20(sp)
64001a48:	8fb00010 	lw	s0,16(sp)
64001a4c:	09000636 	j	640018d8 <_content_populate>
64001a50:	27bd0028 	addiu	sp,sp,40
64001a54:	8fbf0024 	lw	ra,36(sp)
64001a58:	8fb40020 	lw	s4,32(sp)
64001a5c:	8fb3001c 	lw	s3,28(sp)
64001a60:	8fb20018 	lw	s2,24(sp)
64001a64:	8fb10014 	lw	s1,20(sp)
64001a68:	8fb00010 	lw	s0,16(sp)
64001a6c:	03e00008 	jr	ra
64001a70:	27bd0028 	addiu	sp,sp,40
64001a74:	8e4a0010 	lw	t2,16(s2)
64001a78:	8e440020 	lw	a0,32(s2)
64001a7c:	0d002880 	jal	6400a200 <menu_set_global_size>
64001a80:	016a2821 	addu	a1,t3,t2
64001a84:	8e440020 	lw	a0,32(s2)
64001a88:	0d00287d 	jal	6400a1f4 <menu_set_global_offset>
64001a8c:	00002821 	move	a1,zero
64001a90:	8fbf0024 	lw	ra,36(sp)
64001a94:	8fb40020 	lw	s4,32(sp)
64001a98:	8fb3001c 	lw	s3,28(sp)
64001a9c:	8fb20018 	lw	s2,24(sp)
64001aa0:	8fb10014 	lw	s1,20(sp)
64001aa4:	8fb00010 	lw	s0,16(sp)
64001aa8:	09000636 	j	640018d8 <_content_populate>
64001aac:	27bd0028 	addiu	sp,sp,40
64001ab0:	8e440020 	lw	a0,32(s2)
64001ab4:	8e450010 	lw	a1,16(s2)
64001ab8:	0d002880 	jal	6400a200 <menu_set_global_size>
64001abc:	ad800004 	sw	zero,4(t4)
64001ac0:	8e440020 	lw	a0,32(s2)
64001ac4:	0d00287d 	jal	6400a1f4 <menu_set_global_offset>
64001ac8:	00002821 	move	a1,zero
64001acc:	8fbf0024 	lw	ra,36(sp)
64001ad0:	8fb40020 	lw	s4,32(sp)
64001ad4:	8fb3001c 	lw	s3,28(sp)
64001ad8:	8fb20018 	lw	s2,24(sp)
64001adc:	8fb10014 	lw	s1,20(sp)
64001ae0:	8fb00010 	lw	s0,16(sp)
64001ae4:	09000636 	j	640018d8 <_content_populate>
64001ae8:	27bd0028 	addiu	sp,sp,40

64001aec <_content_update_all>:
64001aec:	27bdffd8 	addiu	sp,sp,-40
64001af0:	afb3001c 	sw	s3,28(sp)
64001af4:	afbf0020 	sw	ra,32(sp)
64001af8:	afb20018 	sw	s2,24(sp)
64001afc:	afb10014 	sw	s1,20(sp)
64001b00:	afb00010 	sw	s0,16(sp)
64001b04:	3c136401 	lui	s3,0x6401
64001b08:	8e62e0d4 	lw	v0,-7980(s3)
64001b0c:	8c43002c 	lw	v1,44(v0)
64001b10:	8c710004 	lw	s1,4(v1)
64001b14:	8e3000b0 	lw	s0,176(s1)
64001b18:	12000022 	beqz	s0,64001ba4 <_content_update_all+0xb8>
64001b1c:	8e320010 	lw	s2,16(s1)
64001b20:	0d0004b6 	jal	640012d8 <_clear_menu>
64001b24:	8e040020 	lw	a0,32(s0)
64001b28:	0d00287a 	jal	6400a1e8 <menu_remove_all_items>
64001b2c:	8e040020 	lw	a0,32(s0)
64001b30:	02402021 	move	a0,s2
64001b34:	0d002a92 	jal	6400aa48 <fsel_getfilenum>
64001b38:	24050001 	li	a1,1
64001b3c:	8e65e0d4 	lw	a1,-7980(s3)
64001b40:	ae020010 	sw	v0,16(s0)
64001b44:	8ca40024 	lw	a0,36(a1)
64001b48:	10800032 	beqz	a0,64001c14 <_content_update_all+0x128>
64001b4c:	02402021 	move	a0,s2
64001b50:	ae000004 	sw	zero,4(s0)
64001b54:	8e040020 	lw	a0,32(s0)
64001b58:	8e050004 	lw	a1,4(s0)
64001b5c:	8c83000c 	lw	v1,12(a0)
64001b60:	00a33023 	subu	a2,a1,v1
64001b64:	18c00016 	blez	a2,64001bc0 <_content_update_all+0xd4>
64001b68:	24680001 	addiu	t0,v1,1
64001b6c:	8e04001c 	lw	a0,28(s0)
64001b70:	0d00042a 	jal	640010a8 <_content_populate_dirs>
64001b74:	ae080008 	sw	t0,8(s0)
64001b78:	8e2700a4 	lw	a3,164(s1)
64001b7c:	10e00029 	beqz	a3,64001c24 <_content_update_all+0x138>
64001b80:	ae02000c 	sw	v0,12(s0)
64001b84:	8e64e0d4 	lw	a0,-7980(s3)
64001b88:	8fbf0020 	lw	ra,32(sp)
64001b8c:	8fb3001c 	lw	s3,28(sp)
64001b90:	8fb20018 	lw	s2,24(sp)
64001b94:	8fb10014 	lw	s1,20(sp)
64001b98:	8fb00010 	lw	s0,16(sp)
64001b9c:	0900041c 	j	64001070 <browser_widget_filelist_paint>
64001ba0:	27bd0028 	addiu	sp,sp,40
64001ba4:	8fbf0020 	lw	ra,32(sp)
64001ba8:	8fb3001c 	lw	s3,28(sp)
64001bac:	8fb20018 	lw	s2,24(sp)
64001bb0:	8fb10014 	lw	s1,20(sp)
64001bb4:	8fb00010 	lw	s0,16(sp)
64001bb8:	03e00008 	jr	ra
64001bbc:	27bd0028 	addiu	sp,sp,40
64001bc0:	8e2b00a4 	lw	t3,164(s1)
64001bc4:	24ac0001 	addiu	t4,a1,1
64001bc8:	ae0c0008 	sw	t4,8(s0)
64001bcc:	1560ffed 	bnez	t3,64001b84 <_content_update_all+0x98>
64001bd0:	ae00000c 	sw	zero,12(s0)
64001bd4:	8c8f000c 	lw	t7,12(a0)
64001bd8:	8e04001c 	lw	a0,28(s0)
64001bdc:	01e57023 	subu	t6,t7,a1
64001be0:	25cd0001 	addiu	t5,t6,1
64001be4:	ae0d0014 	sw	t5,20(s0)
64001be8:	0d0005cf 	jal	6400173c <_content_populate_files>
64001bec:	00000000 	nop
64001bf0:	8e64e0d4 	lw	a0,-7980(s3)
64001bf4:	ae020018 	sw	v0,24(s0)
64001bf8:	8fbf0020 	lw	ra,32(sp)
64001bfc:	8fb3001c 	lw	s3,28(sp)
64001c00:	8fb20018 	lw	s2,24(sp)
64001c04:	8fb10014 	lw	s1,20(sp)
64001c08:	8fb00010 	lw	s0,16(sp)
64001c0c:	0900041c 	j	64001070 <browser_widget_filelist_paint>
64001c10:	27bd0028 	addiu	sp,sp,40
64001c14:	0d002a92 	jal	6400aa48 <fsel_getfilenum>
64001c18:	24050002 	li	a1,2
64001c1c:	1000ffcd 	b	64001b54 <_content_update_all+0x68>
64001c20:	ae020004 	sw	v0,4(s0)
64001c24:	8e0a001c 	lw	t2,28(s0)
64001c28:	24090001 	li	t1,1
64001c2c:	01422023 	subu	a0,t2,v0
64001c30:	ae090014 	sw	t1,20(s0)
64001c34:	1880ffd3 	blez	a0,64001b84 <_content_update_all+0x98>
64001c38:	ae000018 	sw	zero,24(s0)
64001c3c:	1000ffea 	b	64001be8 <_content_update_all+0xfc>
64001c40:	00000000 	nop

64001c44 <browser_widget_filelist_toggle_select_mode>:
64001c44:	27bdffd0 	addiu	sp,sp,-48
64001c48:	afb00018 	sw	s0,24(sp)
64001c4c:	afbf002c 	sw	ra,44(sp)
64001c50:	afb40028 	sw	s4,40(sp)
64001c54:	afb30024 	sw	s3,36(sp)
64001c58:	afb20020 	sw	s2,32(sp)
64001c5c:	afb1001c 	sw	s1,28(sp)
64001c60:	3c106401 	lui	s0,0x6401
64001c64:	8e05e0d4 	lw	a1,-7980(s0)
64001c68:	8ca2002c 	lw	v0,44(a1)
64001c6c:	8c540004 	lw	s4,4(v0)
64001c70:	8e83009c 	lw	v1,156(s4)
64001c74:	14600034 	bnez	v1,64001d48 <browser_widget_filelist_toggle_select_mode+0x104>
64001c78:	8e9300b0 	lw	s3,176(s4)
64001c7c:	8e650004 	lw	a1,4(s3)
64001c80:	8e660010 	lw	a2,16(s3)
64001c84:	00a62021 	addu	a0,a1,a2
64001c88:	0d002fbc 	jal	6400bef0 <malloc>
64001c8c:	00042080 	sll	a0,a0,0x2
64001c90:	1040004f 	beqz	v0,64001dd0 <browser_widget_filelist_toggle_select_mode+0x18c>
64001c94:	ae8200a0 	sw	v0,160(s4)
64001c98:	8e6c0004 	lw	t4,4(s3)
64001c9c:	8e6d0010 	lw	t5,16(s3)
64001ca0:	018d1821 	addu	v1,t4,t5
64001ca4:	58600007 	blezl	v1,64001cc4 <browser_widget_filelist_toggle_select_mode+0x80>
64001ca8:	8e780020 	lw	t8,32(s3)
64001cac:	24040001 	li	a0,1
64001cb0:	2463ffff 	addiu	v1,v1,-1
64001cb4:	ac440000 	sw	a0,0(v0)
64001cb8:	1460fffd 	bnez	v1,64001cb0 <browser_widget_filelist_toggle_select_mode+0x6c>
64001cbc:	24420004 	addiu	v0,v0,4
64001cc0:	8e780020 	lw	t8,32(s3)
64001cc4:	8e0ee0d4 	lw	t6,-7980(s0)
64001cc8:	240f0001 	li	t7,1
64001ccc:	ae8f009c 	sw	t7,156(s4)
64001cd0:	03002021 	move	a0,t8
64001cd4:	adcf0008 	sw	t7,8(t6)
64001cd8:	8f100004 	lw	s0,4(t8)
64001cdc:	8f110010 	lw	s1,16(t8)
64001ce0:	0d0004b6 	jal	640012d8 <_clear_menu>
64001ce4:	8f12000c 	lw	s2,12(t8)
64001ce8:	0d00287a 	jal	6400a1e8 <menu_remove_all_items>
64001cec:	8e640020 	lw	a0,32(s3)
64001cf0:	0d00042a 	jal	640010a8 <_content_populate_dirs>
64001cf4:	8e64000c 	lw	a0,12(s3)
64001cf8:	0d0005cf 	jal	6400173c <_content_populate_files>
64001cfc:	8e640018 	lw	a0,24(s3)
64001d00:	8e640020 	lw	a0,32(s3)
64001d04:	0d002862 	jal	6400a188 <menu_set_cur_index>
64001d08:	02002821 	move	a1,s0
64001d0c:	8e640020 	lw	a0,32(s3)
64001d10:	0d002880 	jal	6400a200 <menu_set_global_size>
64001d14:	02202821 	move	a1,s1
64001d18:	8e640020 	lw	a0,32(s3)
64001d1c:	0d00287d 	jal	6400a1f4 <menu_set_global_offset>
64001d20:	02402821 	move	a1,s2
64001d24:	8e840004 	lw	a0,4(s4)
64001d28:	8fbf002c 	lw	ra,44(sp)
64001d2c:	8fb40028 	lw	s4,40(sp)
64001d30:	8fb30024 	lw	s3,36(sp)
64001d34:	8fb20020 	lw	s2,32(sp)
64001d38:	8fb1001c 	lw	s1,28(sp)
64001d3c:	8fb00018 	lw	s0,24(sp)
64001d40:	09002889 	j	6400a224 <menuview_paint>
64001d44:	27bd0030 	addiu	sp,sp,48
64001d48:	8e8400a0 	lw	a0,160(s4)
64001d4c:	ae80009c 	sw	zero,156(s4)
64001d50:	0d002fbf 	jal	6400befc <free>
64001d54:	aca00008 	sw	zero,8(a1)
64001d58:	8e780020 	lw	t8,32(s3)
64001d5c:	03002021 	move	a0,t8
64001d60:	8f100004 	lw	s0,4(t8)
64001d64:	8f110010 	lw	s1,16(t8)
64001d68:	0d0004b6 	jal	640012d8 <_clear_menu>
64001d6c:	8f12000c 	lw	s2,12(t8)
64001d70:	0d00287a 	jal	6400a1e8 <menu_remove_all_items>
64001d74:	8e640020 	lw	a0,32(s3)
64001d78:	0d00042a 	jal	640010a8 <_content_populate_dirs>
64001d7c:	8e64000c 	lw	a0,12(s3)
64001d80:	0d0005cf 	jal	6400173c <_content_populate_files>
64001d84:	8e640018 	lw	a0,24(s3)
64001d88:	8e640020 	lw	a0,32(s3)
64001d8c:	0d002862 	jal	6400a188 <menu_set_cur_index>
64001d90:	02002821 	move	a1,s0
64001d94:	8e640020 	lw	a0,32(s3)
64001d98:	0d002880 	jal	6400a200 <menu_set_global_size>
64001d9c:	02202821 	move	a1,s1
64001da0:	8e640020 	lw	a0,32(s3)
64001da4:	0d00287d 	jal	6400a1f4 <menu_set_global_offset>
64001da8:	02402821 	move	a1,s2
64001dac:	8e840004 	lw	a0,4(s4)
64001db0:	8fbf002c 	lw	ra,44(sp)
64001db4:	8fb40028 	lw	s4,40(sp)
64001db8:	8fb30024 	lw	s3,36(sp)
64001dbc:	8fb20020 	lw	s2,32(sp)
64001dc0:	8fb1001c 	lw	s1,28(sp)
64001dc4:	8fb00018 	lw	s0,24(sp)
64001dc8:	09002889 	j	6400a224 <menuview_paint>
64001dcc:	27bd0030 	addiu	sp,sp,48
64001dd0:	0d002ac1 	jal	6400ab04 <__errno>
64001dd4:	00000000 	nop
64001dd8:	0d002ab8 	jal	6400aae0 <getpid>
64001ddc:	00408021 	move	s0,v0
64001de0:	8e050000 	lw	a1,0(s0)
64001de4:	3c0b6401 	lui	t3,0x6401
64001de8:	3c096401 	lui	t1,0x6401
64001dec:	3c076401 	lui	a3,0x6401
64001df0:	240a079c 	li	t2,1948
64001df4:	2528bfd8 	addiu	t0,t1,-16424
64001df8:	2564c8e4 	addiu	a0,t3,-14108
64001dfc:	00403021 	move	a2,v0
64001e00:	24e7c74c 	addiu	a3,a3,-14516
64001e04:	afaa0010 	sw	t2,16(sp)
64001e08:	0d002fb9 	jal	6400bee4 <printf>
64001e0c:	afa80014 	sw	t0,20(sp)
64001e10:	8fbf002c 	lw	ra,44(sp)
64001e14:	8fb40028 	lw	s4,40(sp)
64001e18:	8fb30024 	lw	s3,36(sp)
64001e1c:	8fb20020 	lw	s2,32(sp)
64001e20:	8fb1001c 	lw	s1,28(sp)
64001e24:	8fb00018 	lw	s0,24(sp)
64001e28:	03e00008 	jr	ra
64001e2c:	27bd0030 	addiu	sp,sp,48

64001e30 <_content_push>:
64001e30:	3c0e6401 	lui	t6,0x6401
64001e34:	8dc9e0d4 	lw	t1,-7980(t6)
64001e38:	3c056401 	lui	a1,0x6401
64001e3c:	8d2d002c 	lw	t5,44(t1)
64001e40:	3c046401 	lui	a0,0x6401
64001e44:	8da90004 	lw	t1,4(t5)
64001e48:	3c0b6401 	lui	t3,0x6401
64001e4c:	8d2c00ac 	lw	t4,172(t1)
64001e50:	8d2a00b0 	lw	t2,176(t1)
64001e54:	8d26009c 	lw	a2,156(t1)
64001e58:	8d2700a0 	lw	a3,160(t1)
64001e5c:	3c086401 	lui	t0,0x6401
64001e60:	3c026401 	lui	v0,0x6401
64001e64:	3c036401 	lui	v1,0x6401
64001e68:	ad6ce0f0 	sw	t4,-7952(t3)
64001e6c:	ad0ae0dc 	sw	t2,-7972(t0)
64001e70:	aca6e0e0 	sw	a2,-7968(a1)
64001e74:	ac87e0ec 	sw	a3,-7956(a0)
64001e78:	ad2000ac 	sw	zero,172(t1)
64001e7c:	ad2000b0 	sw	zero,176(t1)
64001e80:	ad2000a0 	sw	zero,160(t1)
64001e84:	ad20009c 	sw	zero,156(t1)
64001e88:	2445e014 	addiu	a1,v0,-8172
64001e8c:	2463e028 	addiu	v1,v1,-8152
64001e90:	24040002 	li	a0,2
64001e94:	8caf0000 	lw	t7,0(a1)
64001e98:	2484ffff 	addiu	a0,a0,-1
64001e9c:	ac6f0000 	sw	t7,0(v1)
64001ea0:	24a50004 	addiu	a1,a1,4
64001ea4:	0481fffb 	bgez	a0,64001e94 <_content_push+0x64>
64001ea8:	24630004 	addiu	v1,v1,4
64001eac:	8d2b0004 	lw	t3,4(t1)
64001eb0:	3c0a6401 	lui	t2,0x6401
64001eb4:	8d68000c 	lw	t0,12(t3)
64001eb8:	8d240010 	lw	a0,16(t1)
64001ebc:	8d190004 	lw	t9,4(t0)
64001ec0:	8d07000c 	lw	a3,12(t0)
64001ec4:	8d46e024 	lw	a2,-8156(t2)
64001ec8:	3c056401 	lui	a1,0x6401
64001ecc:	3c026401 	lui	v0,0x6401
64001ed0:	3c036401 	lui	v1,0x6401
64001ed4:	3c186401 	lui	t8,0x6401
64001ed8:	aca4e0d8 	sw	a0,-7976(a1)
64001edc:	ac46e020 	sw	a2,-8160(v0)
64001ee0:	ac67e0e8 	sw	a3,-7960(v1)
64001ee4:	af19e0e4 	sw	t9,-7964(t8)
64001ee8:	03e00008 	jr	ra
64001eec:	ad200010 	sw	zero,16(t1)

64001ef0 <browser_widget_filelist_delete>:
64001ef0:	27bdffe0 	addiu	sp,sp,-32
64001ef4:	afb10014 	sw	s1,20(sp)
64001ef8:	afbf0018 	sw	ra,24(sp)
64001efc:	afb00010 	sw	s0,16(sp)
64001f00:	00808821 	move	s1,a0
64001f04:	10800012 	beqz	a0,64001f50 <browser_widget_filelist_delete+0x60>
64001f08:	00001021 	move	v0,zero
64001f0c:	8c84002c 	lw	a0,44(a0)
64001f10:	1080000a 	beqz	a0,64001f3c <browser_widget_filelist_delete+0x4c>
64001f14:	00000000 	nop
64001f18:	8c820000 	lw	v0,0(a0)
64001f1c:	14400023 	bnez	v0,64001fac <browser_widget_filelist_delete+0xbc>
64001f20:	00000000 	nop
64001f24:	8c900004 	lw	s0,4(a0)
64001f28:	1600000e 	bnez	s0,64001f64 <browser_widget_filelist_delete+0x74>
64001f2c:	00000000 	nop
64001f30:	0d002fbf 	jal	6400befc <free>
64001f34:	00000000 	nop
64001f38:	ae20002c 	sw	zero,44(s1)
64001f3c:	0d002fbf 	jal	6400befc <free>
64001f40:	02202021 	move	a0,s1
64001f44:	3c046401 	lui	a0,0x6401
64001f48:	ac80e0d4 	sw	zero,-7980(a0)
64001f4c:	24020001 	li	v0,1
64001f50:	8fbf0018 	lw	ra,24(sp)
64001f54:	8fb10014 	lw	s1,20(sp)
64001f58:	8fb00010 	lw	s0,16(sp)
64001f5c:	03e00008 	jr	ra
64001f60:	27bd0020 	addiu	sp,sp,32
64001f64:	0d0004e9 	jal	640013a4 <_content_data_unload>
64001f68:	02002021 	move	a0,s0
64001f6c:	0d000342 	jal	64000d08 <_content_view_unload>
64001f70:	02002021 	move	a0,s0
64001f74:	8e040010 	lw	a0,16(s0)
64001f78:	14800014 	bnez	a0,64001fcc <browser_widget_filelist_delete+0xdc>
64001f7c:	00000000 	nop
64001f80:	8e04000c 	lw	a0,12(s0)
64001f84:	14800015 	bnez	a0,64001fdc <browser_widget_filelist_delete+0xec>
64001f88:	00000000 	nop
64001f8c:	8e23002c 	lw	v1,44(s1)
64001f90:	0d002fbf 	jal	6400befc <free>
64001f94:	8c640004 	lw	a0,4(v1)
64001f98:	8e24002c 	lw	a0,44(s1)
64001f9c:	0d002fbf 	jal	6400befc <free>
64001fa0:	ac800004 	sw	zero,4(a0)
64001fa4:	1000ffe5 	b	64001f3c <browser_widget_filelist_delete+0x4c>
64001fa8:	ae20002c 	sw	zero,44(s1)
64001fac:	0d0004ce 	jal	64001338 <_entry_unload>
64001fb0:	00402021 	move	a0,v0
64001fb4:	8e22002c 	lw	v0,44(s1)
64001fb8:	0d002fbf 	jal	6400befc <free>
64001fbc:	8c440000 	lw	a0,0(v0)
64001fc0:	8e24002c 	lw	a0,44(s1)
64001fc4:	1000ffd7 	b	64001f24 <browser_widget_filelist_delete+0x34>
64001fc8:	ac800000 	sw	zero,0(a0)
64001fcc:	0d002a89 	jal	6400aa24 <fsel_close>
64001fd0:	00000000 	nop
64001fd4:	1000ffea 	b	64001f80 <browser_widget_filelist_delete+0x90>
64001fd8:	ae000010 	sw	zero,16(s0)
64001fdc:	0d002fc5 	jal	6400bf14 <dlclose>
64001fe0:	00000000 	nop
64001fe4:	1000ffe9 	b	64001f8c <browser_widget_filelist_delete+0x9c>
64001fe8:	ae00000c 	sw	zero,12(s0)

64001fec <browser_widget_filelist_enterbackgroud>:
64001fec:	27bdffe0 	addiu	sp,sp,-32
64001ff0:	afb10014 	sw	s1,20(sp)
64001ff4:	afb00010 	sw	s0,16(sp)
64001ff8:	afbf0018 	sw	ra,24(sp)
64001ffc:	00808021 	move	s0,a0
64002000:	3c056401 	lui	a1,0x6401
64002004:	8e030000 	lw	v1,0(s0)
64002008:	24b1e104 	addiu	s1,a1,-7932
6400200c:	24020001 	li	v0,1
64002010:	24060400 	li	a2,1024
64002014:	00002821 	move	a1,zero
64002018:	10620007 	beq	v1,v0,64002038 <browser_widget_filelist_enterbackgroud+0x4c>
6400201c:	02202021 	move	a0,s1
64002020:	8fbf0018 	lw	ra,24(sp)
64002024:	8fb10014 	lw	s1,20(sp)
64002028:	8fb00010 	lw	s0,16(sp)
6400202c:	24020001 	li	v0,1
64002030:	03e00008 	jr	ra
64002034:	27bd0020 	addiu	sp,sp,32
64002038:	0d002f28 	jal	6400bca0 <memset>
6400203c:	00000000 	nop
64002040:	8e0a002c 	lw	t2,44(s0)
64002044:	02202021 	move	a0,s1
64002048:	8d490004 	lw	t1,4(t2)
6400204c:	8d2800b0 	lw	t0,176(t1)
64002050:	0d002dc5 	jal	6400b714 <strcpy>
64002054:	8d050000 	lw	a1,0(t0)
64002058:	8e050020 	lw	a1,32(s0)
6400205c:	0d002da7 	jal	6400b69c <strcat>
64002060:	02202021 	move	a0,s1
64002064:	3c076401 	lui	a3,0x6401
64002068:	24e4c92c 	addiu	a0,a3,-14036
6400206c:	02202821 	move	a1,s1
64002070:	0d002fac 	jal	6400beb0 <set_config>
64002074:	240603ff 	li	a2,1023
64002078:	3c066401 	lui	a2,0x6401
6400207c:	3c046401 	lui	a0,0x6401
64002080:	24c5e024 	addiu	a1,a2,-8156
64002084:	2484c940 	addiu	a0,a0,-14016
64002088:	0d002fac 	jal	6400beb0 <set_config>
6400208c:	24060004 	li	a2,4
64002090:	8fbf0018 	lw	ra,24(sp)
64002094:	8fb10014 	lw	s1,20(sp)
64002098:	8fb00010 	lw	s0,16(sp)
6400209c:	24020001 	li	v0,1
640020a0:	03e00008 	jr	ra
640020a4:	27bd0020 	addiu	sp,sp,32

640020a8 <browser_widget_filelist_hide>:
640020a8:	8c830000 	lw	v1,0(a0)
640020ac:	10600005 	beqz	v1,640020c4 <browser_widget_filelist_hide+0x1c>
640020b0:	24020001 	li	v0,1
640020b4:	50620007 	beql	v1,v0,640020d4 <browser_widget_filelist_hide+0x2c>
640020b8:	8c86002c 	lw	a2,44(a0)
640020bc:	03e00008 	jr	ra
640020c0:	00000000 	nop
640020c4:	8c85002c 	lw	a1,44(a0)
640020c8:	8ca30000 	lw	v1,0(a1)
640020cc:	09002895 	j	6400a254 <menuview_hide>
640020d0:	8c640004 	lw	a0,4(v1)
640020d4:	8cc30004 	lw	v1,4(a2)
640020d8:	09002895 	j	6400a254 <menuview_hide>
640020dc:	8c640004 	lw	a0,4(v1)

640020e0 <browser_widget_filelist_show>:
640020e0:	27bdffe8 	addiu	sp,sp,-24
640020e4:	afb00010 	sw	s0,16(sp)
640020e8:	afbf0014 	sw	ra,20(sp)
640020ec:	8c830000 	lw	v1,0(a0)
640020f0:	10600007 	beqz	v1,64002110 <browser_widget_filelist_show+0x30>
640020f4:	00808021 	move	s0,a0
640020f8:	24020001 	li	v0,1
640020fc:	1062000f 	beq	v1,v0,6400213c <browser_widget_filelist_show+0x5c>
64002100:	8fbf0014 	lw	ra,20(sp)
64002104:	8fb00010 	lw	s0,16(sp)
64002108:	03e00008 	jr	ra
6400210c:	27bd0018 	addiu	sp,sp,24
64002110:	8c84002c 	lw	a0,44(a0)
64002114:	8c850000 	lw	a1,0(a0)
64002118:	0d002892 	jal	6400a248 <menuview_show>
6400211c:	8ca40004 	lw	a0,4(a1)
64002120:	8e03002c 	lw	v1,44(s0)
64002124:	8fbf0014 	lw	ra,20(sp)
64002128:	8c620000 	lw	v0,0(v1)
6400212c:	8fb00010 	lw	s0,16(sp)
64002130:	8c440004 	lw	a0,4(v0)
64002134:	09002889 	j	6400a224 <menuview_paint>
64002138:	27bd0018 	addiu	sp,sp,24
6400213c:	8c88002c 	lw	t0,44(a0)
64002140:	8d070004 	lw	a3,4(t0)
64002144:	0d002892 	jal	6400a248 <menuview_show>
64002148:	8ce40004 	lw	a0,4(a3)
6400214c:	8e06002c 	lw	a2,44(s0)
64002150:	8fbf0014 	lw	ra,20(sp)
64002154:	8cc20004 	lw	v0,4(a2)
64002158:	8fb00010 	lw	s0,16(sp)
6400215c:	8c440004 	lw	a0,4(v0)
64002160:	09002889 	j	6400a224 <menuview_paint>
64002164:	27bd0018 	addiu	sp,sp,24

64002168 <browser_widget_filelist_proc_gui>:
64002168:	8c830000 	lw	v1,0(a0)
6400216c:	10600005 	beqz	v1,64002184 <browser_widget_filelist_proc_gui+0x1c>
64002170:	24020001 	li	v0,1
64002174:	50620007 	beql	v1,v0,64002194 <browser_widget_filelist_proc_gui+0x2c>
64002178:	8c87002c 	lw	a3,44(a0)
6400217c:	03e00008 	jr	ra
64002180:	00000000 	nop
64002184:	8c86002c 	lw	a2,44(a0)
64002188:	8cc30000 	lw	v1,0(a2)
6400218c:	0900288c 	j	6400a230 <menuview_proc_gui>
64002190:	8c640004 	lw	a0,4(v1)
64002194:	8ce30004 	lw	v1,4(a3)
64002198:	0900288c 	j	6400a230 <menuview_proc_gui>
6400219c:	8c640004 	lw	a0,4(v1)

640021a0 <browser_widget_filelist_load_resource>:
640021a0:	27bdffc0 	addiu	sp,sp,-64
640021a4:	afb20020 	sw	s2,32(sp)
640021a8:	afb1001c 	sw	s1,28(sp)
640021ac:	afbf0038 	sw	ra,56(sp)
640021b0:	afb70034 	sw	s7,52(sp)
640021b4:	afb60030 	sw	s6,48(sp)
640021b8:	afb5002c 	sw	s5,44(sp)
640021bc:	afb40028 	sw	s4,40(sp)
640021c0:	afb30024 	sw	s3,36(sp)
640021c4:	afb00018 	sw	s0,24(sp)
640021c8:	8c82002c 	lw	v0,44(a0)
640021cc:	00808821 	move	s1,a0
640021d0:	0d00294e 	jal	6400a538 <sty_get_app_scene>
640021d4:	8c570004 	lw	s7,4(v0)
640021d8:	10400059 	beqz	v0,64002340 <browser_widget_filelist_load_resource+0x1a0>
640021dc:	00409021 	move	s2,v0
640021e0:	3c19b0aa 	lui	t9,0xb0aa
640021e4:	3725ff7b 	ori	a1,t9,0xff7b
640021e8:	0d0028e6 	jal	6400a398 <get_scene_child>
640021ec:	00402021 	move	a0,v0
640021f0:	3c18811d 	lui	t8,0x811d
640021f4:	3705c685 	ori	a1,t8,0xc685
640021f8:	02402021 	move	a0,s2
640021fc:	0d0028e6 	jal	6400a398 <get_scene_child>
64002200:	aee20094 	sw	v0,148(s7)
64002204:	3c16c506 	lui	s6,0xc506
64002208:	36c5c864 	ori	a1,s6,0xc864
6400220c:	02402021 	move	a0,s2
64002210:	0d0028e6 	jal	6400a398 <get_scene_child>
64002214:	aee20098 	sw	v0,152(s7)
64002218:	8e35002c 	lw	s5,44(s1)
6400221c:	3c146744 	lui	s4,0x6744
64002220:	8eb10000 	lw	s1,0(s5)
64002224:	3685479d 	ori	a1,s4,0x479d
64002228:	00402021 	move	a0,v0
6400222c:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64002230:	00409821 	move	s3,v0
64002234:	3c0fe62f 	lui	t7,0xe62f
64002238:	35e59487 	ori	a1,t7,0x9487
6400223c:	02602021 	move	a0,s3
64002240:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64002244:	ae220010 	sw	v0,16(s1)
64002248:	3c0ed0e7 	lui	t6,0xd0e7
6400224c:	35c512c0 	ori	a1,t6,0x12c0
64002250:	02602021 	move	a0,s3
64002254:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64002258:	ae220014 	sw	v0,20(s1)
6400225c:	3c0dea3e 	lui	t5,0xea3e
64002260:	02602021 	move	a0,s3
64002264:	35a544df 	ori	a1,t5,0x44df
64002268:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
6400226c:	ae220018 	sw	v0,24(s1)
64002270:	3c0cd649 	lui	t4,0xd649
64002274:	ae22001c 	sw	v0,28(s1)
64002278:	02402021 	move	a0,s2
6400227c:	0d0028e6 	jal	6400a398 <get_scene_child>
64002280:	3585f436 	ori	a1,t4,0xf436
64002284:	3c0b6401 	lui	t3,0x6401
64002288:	3c0a6401 	lui	t2,0x6401
6400228c:	3c066401 	lui	a2,0x6401
64002290:	3c056401 	lui	a1,0x6401
64002294:	00408821 	move	s1,v0
64002298:	2576e034 	addiu	s6,t3,-8140
6400229c:	2555e054 	addiu	s5,t2,-8108
640022a0:	24d4e074 	addiu	s4,a2,-8076
640022a4:	24b3e094 	addiu	s3,a1,-8044
640022a8:	02e08021 	move	s0,s7
640022ac:	00009021 	move	s2,zero
640022b0:	8e650000 	lw	a1,0(s3)
640022b4:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640022b8:	02202021 	move	a0,s1
640022bc:	8e850000 	lw	a1,0(s4)
640022c0:	ae020014 	sw	v0,20(s0)
640022c4:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640022c8:	02202021 	move	a0,s1
640022cc:	8ea50000 	lw	a1,0(s5)
640022d0:	ae020034 	sw	v0,52(s0)
640022d4:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640022d8:	02202021 	move	a0,s1
640022dc:	8ec50000 	lw	a1,0(s6)
640022e0:	ae020054 	sw	v0,84(s0)
640022e4:	26520001 	addiu	s2,s2,1
640022e8:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640022ec:	02202021 	move	a0,s1
640022f0:	2e570008 	sltiu	s7,s2,8
640022f4:	ae020074 	sw	v0,116(s0)
640022f8:	26730004 	addiu	s3,s3,4
640022fc:	26100004 	addiu	s0,s0,4
64002300:	26940004 	addiu	s4,s4,4
64002304:	26b50004 	addiu	s5,s5,4
64002308:	16e0ffe9 	bnez	s7,640022b0 <browser_widget_filelist_load_resource+0x110>
6400230c:	26d60004 	addiu	s6,s6,4
64002310:	8fbf0038 	lw	ra,56(sp)
64002314:	8fb70034 	lw	s7,52(sp)
64002318:	8fb60030 	lw	s6,48(sp)
6400231c:	8fb5002c 	lw	s5,44(sp)
64002320:	8fb40028 	lw	s4,40(sp)
64002324:	8fb30024 	lw	s3,36(sp)
64002328:	8fb20020 	lw	s2,32(sp)
6400232c:	8fb1001c 	lw	s1,28(sp)
64002330:	8fb00018 	lw	s0,24(sp)
64002334:	24020001 	li	v0,1
64002338:	03e00008 	jr	ra
6400233c:	27bd0040 	addiu	sp,sp,64
64002340:	0d002ac1 	jal	6400ab04 <__errno>
64002344:	00000000 	nop
64002348:	0d002ab8 	jal	6400aae0 <getpid>
6400234c:	00408021 	move	s0,v0
64002350:	8e050000 	lw	a1,0(s0)
64002354:	3c086401 	lui	t0,0x6401
64002358:	3c046401 	lui	a0,0x6401
6400235c:	3c076401 	lui	a3,0x6401
64002360:	2409073d 	li	t1,1853
64002364:	2503c004 	addiu	v1,t0,-16380
64002368:	2484c688 	addiu	a0,a0,-14712
6400236c:	00403021 	move	a2,v0
64002370:	24e7c74c 	addiu	a3,a3,-14516
64002374:	afa90010 	sw	t1,16(sp)
64002378:	0d002fb9 	jal	6400bee4 <printf>
6400237c:	afa30014 	sw	v1,20(sp)
64002380:	8fbf0038 	lw	ra,56(sp)
64002384:	8fb70034 	lw	s7,52(sp)
64002388:	8fb60030 	lw	s6,48(sp)
6400238c:	8fb5002c 	lw	s5,44(sp)
64002390:	8fb40028 	lw	s4,40(sp)
64002394:	8fb30024 	lw	s3,36(sp)
64002398:	8fb20020 	lw	s2,32(sp)
6400239c:	8fb1001c 	lw	s1,28(sp)
640023a0:	8fb00018 	lw	s0,24(sp)
640023a4:	00001021 	move	v0,zero
640023a8:	03e00008 	jr	ra
640023ac:	27bd0040 	addiu	sp,sp,64

640023b0 <browser_widget_filelist_load_style>:
640023b0:	27bdffe8 	addiu	sp,sp,-24
640023b4:	afb00010 	sw	s0,16(sp)
640023b8:	afbf0014 	sw	ra,20(sp)
640023bc:	8c830000 	lw	v1,0(a0)
640023c0:	10600008 	beqz	v1,640023e4 <browser_widget_filelist_load_style+0x34>
640023c4:	00808021 	move	s0,a0
640023c8:	24020001 	li	v0,1
640023cc:	1062000f 	beq	v1,v0,6400240c <browser_widget_filelist_load_style+0x5c>
640023d0:	8fbf0014 	lw	ra,20(sp)
640023d4:	8fb00010 	lw	s0,16(sp)
640023d8:	24020001 	li	v0,1
640023dc:	03e00008 	jr	ra
640023e0:	27bd0018 	addiu	sp,sp,24
640023e4:	8c84002c 	lw	a0,44(a0)
640023e8:	8c830000 	lw	v1,0(a0)
640023ec:	8c65000c 	lw	a1,12(v1)
640023f0:	0d00288f 	jal	6400a23c <menuview_load_style>
640023f4:	8c640004 	lw	a0,4(v1)
640023f8:	8fbf0014 	lw	ra,20(sp)
640023fc:	8fb00010 	lw	s0,16(sp)
64002400:	24020001 	li	v0,1
64002404:	03e00008 	jr	ra
64002408:	27bd0018 	addiu	sp,sp,24
6400240c:	8c88002c 	lw	t0,44(a0)
64002410:	8d070004 	lw	a3,4(t0)
64002414:	8ce50008 	lw	a1,8(a3)
64002418:	0d00288f 	jal	6400a23c <menuview_load_style>
6400241c:	8ce40004 	lw	a0,4(a3)
64002420:	8e06002c 	lw	a2,44(s0)
64002424:	8cc50004 	lw	a1,4(a2)
64002428:	8ca40004 	lw	a0,4(a1)
6400242c:	0d00289b 	jal	6400a26c <menuview_get_lines>
64002430:	8cb000b0 	lw	s0,176(a1)
64002434:	0d000660 	jal	64001980 <_content_refresh>
64002438:	ae02001c 	sw	v0,28(s0)
6400243c:	8fbf0014 	lw	ra,20(sp)
64002440:	8fb00010 	lw	s0,16(sp)
64002444:	24020001 	li	v0,1
64002448:	03e00008 	jr	ra
6400244c:	27bd0018 	addiu	sp,sp,24

64002450 <browser_widget_filelist_get_bitmap_width>:
64002450:	8c83002c 	lw	v1,44(a0)
64002454:	00001021 	move	v0,zero
64002458:	8c640004 	lw	a0,4(v1)
6400245c:	8c850004 	lw	a1,4(a0)
64002460:	14a00003 	bnez	a1,64002470 <browser_widget_filelist_get_bitmap_width+0x20>
64002464:	00a02021 	move	a0,a1
64002468:	03e00008 	jr	ra
6400246c:	00000000 	nop
64002470:	0900289e 	j	6400a278 <menuview_get_bitmap_width>
64002474:	00000000 	nop

64002478 <browser_widget_filelist_get_bitmap_height>:
64002478:	8c83002c 	lw	v1,44(a0)
6400247c:	00001021 	move	v0,zero
64002480:	8c640004 	lw	a0,4(v1)
64002484:	8c850004 	lw	a1,4(a0)
64002488:	14a00003 	bnez	a1,64002498 <browser_widget_filelist_get_bitmap_height+0x20>
6400248c:	00a02021 	move	a0,a1
64002490:	03e00008 	jr	ra
64002494:	00000000 	nop
64002498:	090028a1 	j	6400a284 <menuview_get_bitmap_height>
6400249c:	00000000 	nop

640024a0 <browser_widget_filelist_number_select_mode>:
640024a0:	27bdffd0 	addiu	sp,sp,-48
640024a4:	afb00018 	sw	s0,24(sp)
640024a8:	afbf002c 	sw	ra,44(sp)
640024ac:	afb40028 	sw	s4,40(sp)
640024b0:	afb30024 	sw	s3,36(sp)
640024b4:	afb20020 	sw	s2,32(sp)
640024b8:	afb1001c 	sw	s1,28(sp)
640024bc:	3c106401 	lui	s0,0x6401
640024c0:	8e06e0d4 	lw	a2,-7980(s0)
640024c4:	8cc5002c 	lw	a1,44(a2)
640024c8:	8cb40004 	lw	s4,4(a1)
640024cc:	8e9300b0 	lw	s3,176(s4)
640024d0:	8e630004 	lw	v1,4(s3)
640024d4:	8e620010 	lw	v0,16(s3)
640024d8:	00622021 	addu	a0,v1,v0
640024dc:	0d002fbc 	jal	6400bef0 <malloc>
640024e0:	00042080 	sll	a0,a0,0x2
640024e4:	1040002c 	beqz	v0,64002598 <browser_widget_filelist_number_select_mode+0xf8>
640024e8:	ae8200a0 	sw	v0,160(s4)
640024ec:	8e6c0004 	lw	t4,4(s3)
640024f0:	8e6d0010 	lw	t5,16(s3)
640024f4:	018d1821 	addu	v1,t4,t5
640024f8:	58600006 	blezl	v1,64002514 <browser_widget_filelist_number_select_mode+0x74>
640024fc:	8e6e0020 	lw	t6,32(s3)
64002500:	2463ffff 	addiu	v1,v1,-1
64002504:	ac400000 	sw	zero,0(v0)
64002508:	1460fffd 	bnez	v1,64002500 <browser_widget_filelist_number_select_mode+0x60>
6400250c:	24420004 	addiu	v0,v0,4
64002510:	8e6e0020 	lw	t6,32(s3)
64002514:	8e0fe0d4 	lw	t7,-7980(s0)
64002518:	24180001 	li	t8,1
6400251c:	ae98009c 	sw	t8,156(s4)
64002520:	01c02021 	move	a0,t6
64002524:	adf80008 	sw	t8,8(t7)
64002528:	8dd00004 	lw	s0,4(t6)
6400252c:	8dd10010 	lw	s1,16(t6)
64002530:	0d0004b6 	jal	640012d8 <_clear_menu>
64002534:	8dd2000c 	lw	s2,12(t6)
64002538:	0d00287a 	jal	6400a1e8 <menu_remove_all_items>
6400253c:	8e640020 	lw	a0,32(s3)
64002540:	0d00042a 	jal	640010a8 <_content_populate_dirs>
64002544:	8e64000c 	lw	a0,12(s3)
64002548:	0d0005cf 	jal	6400173c <_content_populate_files>
6400254c:	8e640018 	lw	a0,24(s3)
64002550:	8e640020 	lw	a0,32(s3)
64002554:	0d002862 	jal	6400a188 <menu_set_cur_index>
64002558:	02002821 	move	a1,s0
6400255c:	8e640020 	lw	a0,32(s3)
64002560:	0d002880 	jal	6400a200 <menu_set_global_size>
64002564:	02202821 	move	a1,s1
64002568:	8e640020 	lw	a0,32(s3)
6400256c:	0d00287d 	jal	6400a1f4 <menu_set_global_offset>
64002570:	02402821 	move	a1,s2
64002574:	8e840004 	lw	a0,4(s4)
64002578:	8fbf002c 	lw	ra,44(sp)
6400257c:	8fb40028 	lw	s4,40(sp)
64002580:	8fb30024 	lw	s3,36(sp)
64002584:	8fb20020 	lw	s2,32(sp)
64002588:	8fb1001c 	lw	s1,28(sp)
6400258c:	8fb00018 	lw	s0,24(sp)
64002590:	09002889 	j	6400a224 <menuview_paint>
64002594:	27bd0030 	addiu	sp,sp,48
64002598:	0d002ac1 	jal	6400ab04 <__errno>
6400259c:	00000000 	nop
640025a0:	0d002ab8 	jal	6400aae0 <getpid>
640025a4:	00408021 	move	s0,v0
640025a8:	8e050000 	lw	a1,0(s0)
640025ac:	3c0b6401 	lui	t3,0x6401
640025b0:	3c096401 	lui	t1,0x6401
640025b4:	3c076401 	lui	a3,0x6401
640025b8:	240a07d7 	li	t2,2007
640025bc:	2528c02c 	addiu	t0,t1,-16340
640025c0:	2564c8e4 	addiu	a0,t3,-14108
640025c4:	00403021 	move	a2,v0
640025c8:	24e7c74c 	addiu	a3,a3,-14516
640025cc:	afaa0010 	sw	t2,16(sp)
640025d0:	0d002fb9 	jal	6400bee4 <printf>
640025d4:	afa80014 	sw	t0,20(sp)
640025d8:	8fbf002c 	lw	ra,44(sp)
640025dc:	8fb40028 	lw	s4,40(sp)
640025e0:	8fb30024 	lw	s3,36(sp)
640025e4:	8fb20020 	lw	s2,32(sp)
640025e8:	8fb1001c 	lw	s1,28(sp)
640025ec:	8fb00018 	lw	s0,24(sp)
640025f0:	03e00008 	jr	ra
640025f4:	27bd0030 	addiu	sp,sp,48

640025f8 <browser_widget_filelist_exit_fileop_mode>:
640025f8:	27bdffd8 	addiu	sp,sp,-40
640025fc:	afb20020 	sw	s2,32(sp)
64002600:	afbf0024 	sw	ra,36(sp)
64002604:	afb1001c 	sw	s1,28(sp)
64002608:	afb00018 	sw	s0,24(sp)
6400260c:	3c126401 	lui	s2,0x6401
64002610:	8e44e0d4 	lw	a0,-7980(s2)
64002614:	8c85002c 	lw	a1,44(a0)
64002618:	8cb10004 	lw	s1,4(a1)
6400261c:	8ca40000 	lw	a0,0(a1)
64002620:	0d0004ce 	jal	64001338 <_entry_unload>
64002624:	ae2000a4 	sw	zero,164(s1)
64002628:	8e42e0d4 	lw	v0,-7980(s2)
6400262c:	24030001 	li	v1,1
64002630:	8c420000 	lw	v0,0(v0)
64002634:	1043005e 	beq	v0,v1,640027b0 <browser_widget_filelist_exit_fileop_mode+0x1b8>
64002638:	00000000 	nop
6400263c:	1440000b 	bnez	v0,6400266c <browser_widget_filelist_exit_fileop_mode+0x74>
64002640:	3c066400 	lui	a2,0x6400
64002644:	8e240008 	lw	a0,8(s1)
64002648:	0d002883 	jal	6400a20c <menuview_create>
6400264c:	24c546b8 	addiu	a1,a2,18104
64002650:	00407021 	move	t6,v0
64002654:	1040005a 	beqz	v0,640027c0 <browser_widget_filelist_exit_fileop_mode+0x1c8>
64002658:	ae220004 	sw	v0,4(s1)
6400265c:	8e4ce0d4 	lw	t4,-7980(s2)
64002660:	8c4d0004 	lw	t5,4(v0)
64002664:	10000012 	b	640026b0 <browser_widget_filelist_exit_fileop_mode+0xb8>
64002668:	ad8d0014 	sw	t5,20(t4)
6400266c:	0d002ac1 	jal	6400ab04 <__errno>
64002670:	00000000 	nop
64002674:	0d002ab8 	jal	6400aae0 <getpid>
64002678:	00408021 	move	s0,v0
6400267c:	8e050000 	lw	a1,0(s0)
64002680:	3c1f6401 	lui	ra,0x6401
64002684:	3c196401 	lui	t9,0x6401
64002688:	3c0f6401 	lui	t7,0x6401
6400268c:	2418082e 	li	t8,2094
64002690:	25eec058 	addiu	t6,t7,-16296
64002694:	27e4c800 	addiu	a0,ra,-14336
64002698:	00403021 	move	a2,v0
6400269c:	2727c74c 	addiu	a3,t9,-14516
640026a0:	afb80010 	sw	t8,16(sp)
640026a4:	0d002fb9 	jal	6400bee4 <printf>
640026a8:	afae0014 	sw	t6,20(sp)
640026ac:	8e2e0004 	lw	t6,4(s1)
640026b0:	8e49e0d4 	lw	t1,-7980(s2)
640026b4:	3c0d6401 	lui	t5,0x6401
640026b8:	8d28002c 	lw	t0,44(t1)
640026bc:	3c056401 	lui	a1,0x6401
640026c0:	8da6e0dc 	lw	a2,-7972(t5)
640026c4:	8d040004 	lw	a0,4(t0)
640026c8:	8cace0f0 	lw	t4,-7952(a1)
640026cc:	3c0a6401 	lui	t2,0x6401
640026d0:	ac8c00ac 	sw	t4,172(a0)
640026d4:	aca0e0f0 	sw	zero,-7952(a1)
640026d8:	ac8600b0 	sw	a2,176(a0)
640026dc:	3c0b6401 	lui	t3,0x6401
640026e0:	3c0c6401 	lui	t4,0x6401
640026e4:	8e2200b0 	lw	v0,176(s1)
640026e8:	8d8fe0d8 	lw	t7,-7976(t4)
640026ec:	8d43e0e0 	lw	v1,-7968(t2)
640026f0:	8d70e0ec 	lw	s0,-7956(t3)
640026f4:	3c186401 	lui	t8,0x6401
640026f8:	8f1fe020 	lw	ra,-8160(t8)
640026fc:	8c450020 	lw	a1,32(v0)
64002700:	ac8f0010 	sw	t7,16(a0)
64002704:	ac83009c 	sw	v1,156(a0)
64002708:	3c196401 	lui	t9,0x6401
6400270c:	3c076401 	lui	a3,0x6401
64002710:	3c096401 	lui	t1,0x6401
64002714:	3c086401 	lui	t0,0x6401
64002718:	ac9000a0 	sw	s0,160(a0)
6400271c:	01c02021 	move	a0,t6
64002720:	240effff 	li	t6,-1
64002724:	af3fe024 	sw	ra,-8156(t9)
64002728:	af0ee020 	sw	t6,-8160(t8)
6400272c:	acefe0d0 	sw	t7,-7984(a3)
64002730:	ada0e0dc 	sw	zero,-7972(t5)
64002734:	ad40e0e0 	sw	zero,-7968(t2)
64002738:	ad60e0ec 	sw	zero,-7956(t3)
6400273c:	ad20e0e8 	sw	zero,-7960(t1)
64002740:	ad00e0e4 	sw	zero,-7964(t0)
64002744:	0d002898 	jal	6400a260 <menuview_set_menu>
64002748:	ad80e0d8 	sw	zero,-7976(t4)
6400274c:	8e2600b0 	lw	a2,176(s1)
64002750:	8e240010 	lw	a0,16(s1)
64002754:	0d002a8c 	jal	6400aa30 <fsel_setworkdir>
64002758:	8cc50000 	lw	a1,0(a2)
6400275c:	3c026401 	lui	v0,0x6401
64002760:	2450e104 	addiu	s0,v0,-7932
64002764:	24060400 	li	a2,1024
64002768:	02002021 	move	a0,s0
6400276c:	0d002f28 	jal	6400bca0 <memset>
64002770:	00002821 	move	a1,zero
64002774:	8e2300b0 	lw	v1,176(s1)
64002778:	02002021 	move	a0,s0
6400277c:	8c650000 	lw	a1,0(v1)
64002780:	0d002dc5 	jal	6400b714 <strcpy>
64002784:	24110001 	li	s1,1
64002788:	0d000660 	jal	64001980 <_content_refresh>
6400278c:	00000000 	nop
64002790:	8e44e0d4 	lw	a0,-7980(s2)
64002794:	8fbf0024 	lw	ra,36(sp)
64002798:	ac910000 	sw	s1,0(a0)
6400279c:	8fb20020 	lw	s2,32(sp)
640027a0:	8fb1001c 	lw	s1,28(sp)
640027a4:	8fb00018 	lw	s0,24(sp)
640027a8:	0900041c 	j	64001070 <browser_widget_filelist_paint>
640027ac:	27bd0028 	addiu	sp,sp,40
640027b0:	0d0004e9 	jal	640013a4 <_content_data_unload>
640027b4:	02202021 	move	a0,s1
640027b8:	1000ffbd 	b	640026b0 <browser_widget_filelist_exit_fileop_mode+0xb8>
640027bc:	8e2e0004 	lw	t6,4(s1)
640027c0:	0d002ac1 	jal	6400ab04 <__errno>
640027c4:	00000000 	nop
640027c8:	0d002ab8 	jal	6400aae0 <getpid>
640027cc:	00408021 	move	s0,v0
640027d0:	8e050000 	lw	a1,0(s0)
640027d4:	3c0b6401 	lui	t3,0x6401
640027d8:	3c096401 	lui	t1,0x6401
640027dc:	3c076401 	lui	a3,0x6401
640027e0:	240a0827 	li	t2,2087
640027e4:	2528c058 	addiu	t0,t1,-16296
640027e8:	2564c800 	addiu	a0,t3,-14336
640027ec:	00403021 	move	a2,v0
640027f0:	24e7c74c 	addiu	a3,a3,-14516
640027f4:	afaa0010 	sw	t2,16(sp)
640027f8:	0d002fb9 	jal	6400bee4 <printf>
640027fc:	afa80014 	sw	t0,20(sp)
64002800:	8fbf0024 	lw	ra,36(sp)
64002804:	8fb20020 	lw	s2,32(sp)
64002808:	8fb1001c 	lw	s1,28(sp)
6400280c:	8fb00018 	lw	s0,24(sp)
64002810:	03e00008 	jr	ra
64002814:	27bd0028 	addiu	sp,sp,40

64002818 <browser_widget_filelist_exec_fileop>:
64002818:	3c076401 	lui	a3,0x6401
6400281c:	27bde380 	addiu	sp,sp,-7296
64002820:	8ce5e0d4 	lw	a1,-7980(a3)
64002824:	afbf1c7c 	sw	ra,7292(sp)
64002828:	afbe1c78 	sw	s8,7288(sp)
6400282c:	afb71c74 	sw	s7,7284(sp)
64002830:	afb61c70 	sw	s6,7280(sp)
64002834:	afb51c6c 	sw	s5,7276(sp)
64002838:	afb41c68 	sw	s4,7272(sp)
6400283c:	afb31c64 	sw	s3,7268(sp)
64002840:	afb21c60 	sw	s2,7264(sp)
64002844:	afb11c5c 	sw	s1,7260(sp)
64002848:	afb01c58 	sw	s0,7256(sp)
6400284c:	8ca3002c 	lw	v1,44(a1)
64002850:	3c066401 	lui	a2,0x6401
64002854:	8cc4e0e0 	lw	a0,-7968(a2)
64002858:	8c620000 	lw	v0,0(v1)
6400285c:	24060001 	li	a2,1
64002860:	afa71c44 	sw	a3,7236(sp)
64002864:	afa21c18 	sw	v0,7192(sp)
64002868:	aca6000c 	sw	a2,12(a1)
6400286c:	aca00010 	sw	zero,16(a1)
64002870:	1080013a 	beqz	a0,64002d5c <browser_widget_filelist_exec_fileop+0x544>
64002874:	8c7e0004 	lw	s8,4(v1)
64002878:	8cb10024 	lw	s1,36(a1)
6400287c:	3c156401 	lui	s5,0x6401
64002880:	afb51c34 	sw	s5,7220(sp)
64002884:	162000c2 	bnez	s1,64002b90 <browser_widget_filelist_exec_fileop+0x378>
64002888:	aea6e0bc 	sw	a2,-8004(s5)
6400288c:	3c046401 	lui	a0,0x6401
64002890:	8c9fe0dc 	lw	ra,-7972(a0)
64002894:	afa41c3c 	sw	a0,7228(sp)
64002898:	8ff90010 	lw	t9,16(ra)
6400289c:	8ff20004 	lw	s2,4(ra)
640028a0:	24100001 	li	s0,1
640028a4:	0259c021 	addu	t8,s2,t9
640028a8:	0018b9c0 	sll	s7,t8,0x7
640028ac:	02f8b021 	addu	s6,s7,t8
640028b0:	001620c0 	sll	a0,s6,0x3
640028b4:	afb01c1c 	sw	s0,7196(sp)
640028b8:	0d002fbc 	jal	6400bef0 <malloc>
640028bc:	afa01c20 	sw	zero,7200(sp)
640028c0:	0040b821 	move	s7,v0
640028c4:	1040022c 	beqz	v0,64003178 <browser_widget_filelist_exec_fileop+0x960>
640028c8:	afa01c24 	sw	zero,7204(sp)
640028cc:	8fa91c3c 	lw	t1,7228(sp)
640028d0:	3c056401 	lui	a1,0x6401
640028d4:	8d28e0dc 	lw	t0,-7972(t1)
640028d8:	8ca4e0d8 	lw	a0,-7976(a1)
640028dc:	8d070004 	lw	a3,4(t0)
640028e0:	afa51c40 	sw	a1,7232(sp)
640028e4:	24060001 	li	a2,1
640028e8:	00402821 	move	a1,v0
640028ec:	0d002a9a 	jal	6400aa68 <fsel_listdir>
640028f0:	afa00010 	sw	zero,16(sp)
640028f4:	00409821 	move	s3,v0
640028f8:	02e08021 	move	s0,s7
640028fc:	18400045 	blez	v0,64002a14 <browser_widget_filelist_exec_fileop+0x1fc>
64002900:	00008821 	move	s1,zero
64002904:	3c0b6401 	lui	t3,0x6401
64002908:	3c0a6401 	lui	t2,0x6401
6400290c:	24150001 	li	s5,1
64002910:	27b60c18 	addiu	s6,sp,3096
64002914:	27b41018 	addiu	s4,sp,4120
64002918:	afab1c38 	sw	t3,7224(sp)
6400291c:	10000004 	b	64002930 <browser_widget_filelist_exec_fileop+0x118>
64002920:	afaa1c28 	sw	t2,7208(sp)
64002924:	0233482a 	slt	t1,s1,s3
64002928:	1120003a 	beqz	t1,64002a14 <browser_widget_filelist_exec_fileop+0x1fc>
6400292c:	26100408 	addiu	s0,s0,1032
64002930:	8fb81c38 	lw	t8,7224(sp)
64002934:	00117080 	sll	t6,s1,0x2
64002938:	8f0fe0ec 	lw	t7,-7956(t8)
6400293c:	01cf6821 	addu	t5,t6,t7
64002940:	8dac0000 	lw	t4,0(t5)
64002944:	5595fff7 	bnel	t4,s5,64002924 <browser_widget_filelist_exec_fileop+0x10c>
64002948:	26310001 	addiu	s1,s1,1
6400294c:	24060400 	li	a2,1024
64002950:	02c02021 	move	a0,s6
64002954:	0d002f28 	jal	6400bca0 <memset>
64002958:	00002821 	move	a1,zero
6400295c:	8e050404 	lw	a1,1028(s0)
64002960:	02c02021 	move	a0,s6
64002964:	0d002dc5 	jal	6400b714 <strcpy>
64002968:	26120004 	addiu	s2,s0,4
6400296c:	02c02021 	move	a0,s6
64002970:	0d002da7 	jal	6400b69c <strcat>
64002974:	02402821 	move	a1,s2
64002978:	02802021 	move	a0,s4
6400297c:	00002821 	move	a1,zero
64002980:	0d002f28 	jal	6400bca0 <memset>
64002984:	24060400 	li	a2,1024
64002988:	8fa31c44 	lw	v1,7236(sp)
6400298c:	24190001 	li	t9,1
64002990:	8c64e0d4 	lw	a0,-7980(v1)
64002994:	afb91c20 	sw	t9,7200(sp)
64002998:	8c9f0000 	lw	ra,0(a0)
6400299c:	53f9019e 	beql	ra,t9,64003018 <browser_widget_filelist_exec_fileop+0x800>
640029a0:	8fc700b0 	lw	a3,176(s8)
640029a4:	0d000359 	jal	64000d64 <_entry_get_path>
640029a8:	8fa41c18 	lw	a0,7192(sp)
640029ac:	10400005 	beqz	v0,640029c4 <browser_widget_filelist_exec_fileop+0x1ac>
640029b0:	8fa81c28 	lw	t0,7208(sp)
640029b4:	00402821 	move	a1,v0
640029b8:	0d002dc5 	jal	6400b714 <strcpy>
640029bc:	02802021 	move	a0,s4
640029c0:	8fa81c28 	lw	t0,7208(sp)
640029c4:	02802021 	move	a0,s4
640029c8:	0d002da7 	jal	6400b69c <strcat>
640029cc:	2505c958 	addiu	a1,t0,-13992
640029d0:	0d002e19 	jal	6400b864 <strlen>
640029d4:	02802021 	move	a0,s4
640029d8:	240503ff 	li	a1,1023
640029dc:	00a23023 	subu	a2,a1,v0
640029e0:	02802021 	move	a0,s4
640029e4:	0d002e21 	jal	6400b884 <strncat>
640029e8:	02402821 	move	a1,s2
640029ec:	8fc300a4 	lw	v1,164(s8)
640029f0:	10750205 	beq	v1,s5,64003208 <browser_widget_filelist_exec_fileop+0x9f0>
640029f4:	24120002 	li	s2,2
640029f8:	10720221 	beq	v1,s2,64003280 <browser_widget_filelist_exec_fileop+0xa68>
640029fc:	02c02021 	move	a0,s6
64002a00:	26310001 	addiu	s1,s1,1
64002a04:	0233482a 	slt	t1,s1,s3
64002a08:	afa01c1c 	sw	zero,7196(sp)
64002a0c:	1520ffc8 	bnez	t1,64002930 <browser_widget_filelist_exec_fileop+0x118>
64002a10:	26100408 	addiu	s0,s0,1032
64002a14:	8fac1c3c 	lw	t4,7228(sp)
64002a18:	8fab1c40 	lw	t3,7232(sp)
64002a1c:	8d8ae0dc 	lw	t2,-7972(t4)
64002a20:	8d64e0d8 	lw	a0,-7976(t3)
64002a24:	8d560004 	lw	s6,4(t2)
64002a28:	8d470010 	lw	a3,16(t2)
64002a2c:	0016a9c0 	sll	s5,s6,0x7
64002a30:	02b68821 	addu	s1,s5,s6
64002a34:	0011a0c0 	sll	s4,s1,0x3
64002a38:	02972821 	addu	a1,s4,s7
64002a3c:	24060001 	li	a2,1
64002a40:	0d002a95 	jal	6400aa54 <fsel_listfile>
64002a44:	afa00010 	sw	zero,16(sp)
64002a48:	0040a821 	move	s5,v0
64002a4c:	18400046 	blez	v0,64002b68 <browser_widget_filelist_exec_fileop+0x350>
64002a50:	00009021 	move	s2,zero
64002a54:	00138880 	sll	s1,s3,0x2
64002a58:	3c0d6401 	lui	t5,0x6401
64002a5c:	3c136401 	lui	s3,0x6401
64002a60:	24160001 	li	s6,1
64002a64:	27b41018 	addiu	s4,sp,4120
64002a68:	afad1c48 	sw	t5,7240(sp)
64002a6c:	10000005 	b	64002a84 <browser_widget_filelist_exec_fileop+0x26c>
64002a70:	afb31c2c 	sw	s3,7212(sp)
64002a74:	0255602a 	slt	t4,s2,s5
64002a78:	26100408 	addiu	s0,s0,1032
64002a7c:	1180003a 	beqz	t4,64002b68 <browser_widget_filelist_exec_fileop+0x350>
64002a80:	26310004 	addiu	s1,s1,4
64002a84:	8fb91c48 	lw	t9,7240(sp)
64002a88:	8f38e0ec 	lw	t8,-7956(t9)
64002a8c:	02387821 	addu	t7,s1,t8
64002a90:	8dee0000 	lw	t6,0(t7)
64002a94:	55d6fff7 	bnel	t6,s6,64002a74 <browser_widget_filelist_exec_fileop+0x25c>
64002a98:	26520001 	addiu	s2,s2,1
64002a9c:	24060400 	li	a2,1024
64002aa0:	27a40c18 	addiu	a0,sp,3096
64002aa4:	0d002f28 	jal	6400bca0 <memset>
64002aa8:	00002821 	move	a1,zero
64002aac:	8e050404 	lw	a1,1028(s0)
64002ab0:	27a40c18 	addiu	a0,sp,3096
64002ab4:	0d002dc5 	jal	6400b714 <strcpy>
64002ab8:	26130004 	addiu	s3,s0,4
64002abc:	27a40c18 	addiu	a0,sp,3096
64002ac0:	0d002da7 	jal	6400b69c <strcat>
64002ac4:	02602821 	move	a1,s3
64002ac8:	02802021 	move	a0,s4
64002acc:	00002821 	move	a1,zero
64002ad0:	0d002f28 	jal	6400bca0 <memset>
64002ad4:	24060400 	li	a2,1024
64002ad8:	8fa71c44 	lw	a3,7236(sp)
64002adc:	24020001 	li	v0,1
64002ae0:	8ce3e0d4 	lw	v1,-7980(a3)
64002ae4:	241f0001 	li	ra,1
64002ae8:	8c640000 	lw	a0,0(v1)
64002aec:	109f0172 	beq	a0,ra,640030b8 <browser_widget_filelist_exec_fileop+0x8a0>
64002af0:	afa21c24 	sw	v0,7204(sp)
64002af4:	0d000359 	jal	64000d64 <_entry_get_path>
64002af8:	8fa41c18 	lw	a0,7192(sp)
64002afc:	10400005 	beqz	v0,64002b14 <browser_widget_filelist_exec_fileop+0x2fc>
64002b00:	8faa1c2c 	lw	t2,7212(sp)
64002b04:	00402821 	move	a1,v0
64002b08:	0d002dc5 	jal	6400b714 <strcpy>
64002b0c:	02802021 	move	a0,s4
64002b10:	8faa1c2c 	lw	t2,7212(sp)
64002b14:	02802021 	move	a0,s4
64002b18:	0d002da7 	jal	6400b69c <strcat>
64002b1c:	2545c958 	addiu	a1,t2,-13992
64002b20:	0d002e19 	jal	6400b864 <strlen>
64002b24:	02802021 	move	a0,s4
64002b28:	240503ff 	li	a1,1023
64002b2c:	00a23023 	subu	a2,a1,v0
64002b30:	02802021 	move	a0,s4
64002b34:	0d002e21 	jal	6400b884 <strncat>
64002b38:	02602821 	move	a1,s3
64002b3c:	8fc300a4 	lw	v1,164(s8)
64002b40:	107601c8 	beq	v1,s6,64003264 <browser_widget_filelist_exec_fileop+0xa4c>
64002b44:	240b0002 	li	t3,2
64002b48:	106b01d1 	beq	v1,t3,64003290 <browser_widget_filelist_exec_fileop+0xa78>
64002b4c:	27a40c18 	addiu	a0,sp,3096
64002b50:	26520001 	addiu	s2,s2,1
64002b54:	0255602a 	slt	t4,s2,s5
64002b58:	afa01c1c 	sw	zero,7196(sp)
64002b5c:	26100408 	addiu	s0,s0,1032
64002b60:	1580ffc8 	bnez	t4,64002a84 <browser_widget_filelist_exec_fileop+0x26c>
64002b64:	26310004 	addiu	s1,s1,4
64002b68:	8fb01c24 	lw	s0,7204(sp)
64002b6c:	8fb41c20 	lw	s4,7200(sp)
64002b70:	02909025 	or	s2,s4,s0
64002b74:	8fb01c1c 	lw	s0,7196(sp)
64002b78:	0012800a 	movz	s0,zero,s2
64002b7c:	0d002fbf 	jal	6400befc <free>
64002b80:	02e02021 	move	a0,s7
64002b84:	02001021 	move	v0,s0
64002b88:	100000c6 	b	64002ea4 <browser_widget_filelist_exec_fileop+0x68c>
64002b8c:	00409021 	move	s2,v0
64002b90:	3c136401 	lui	s3,0x6401
64002b94:	8e76e0dc 	lw	s6,-7972(s3)
64002b98:	afb31c3c 	sw	s3,7228(sp)
64002b9c:	8ed50010 	lw	s5,16(s6)
64002ba0:	001589c0 	sll	s1,s5,0x7
64002ba4:	0235b821 	addu	s7,s1,s5
64002ba8:	0d002fbc 	jal	6400bef0 <malloc>
64002bac:	001720c0 	sll	a0,s7,0x3
64002bb0:	10400183 	beqz	v0,640031c0 <browser_widget_filelist_exec_fileop+0x9a8>
64002bb4:	0040b821 	move	s7,v0
64002bb8:	8fa31c3c 	lw	v1,7228(sp)
64002bbc:	3c1f6401 	lui	ra,0x6401
64002bc0:	8c64e0dc 	lw	a0,-7972(v1)
64002bc4:	00402821 	move	a1,v0
64002bc8:	8c870010 	lw	a3,16(a0)
64002bcc:	8fe4e0d8 	lw	a0,-7976(ra)
64002bd0:	24060001 	li	a2,1
64002bd4:	afbf1c4c 	sw	ra,7244(sp)
64002bd8:	0d002a95 	jal	6400aa54 <fsel_listfile>
64002bdc:	afa00010 	sw	zero,16(sp)
64002be0:	8fb91c4c 	lw	t9,7244(sp)
64002be4:	0040b021 	move	s6,v0
64002be8:	8f24e0d8 	lw	a0,-7976(t9)
64002bec:	0d002a92 	jal	6400aa48 <fsel_getfilenum>
64002bf0:	24050002 	li	a1,2
64002bf4:	02e08821 	move	s1,s7
64002bf8:	1ac00053 	blez	s6,64002d48 <browser_widget_filelist_exec_fileop+0x530>
64002bfc:	00009021 	move	s2,zero
64002c00:	24500001 	addiu	s0,v0,1
64002c04:	3c076401 	lui	a3,0x6401
64002c08:	3c026401 	lui	v0,0x6401
64002c0c:	24140001 	li	s4,1
64002c10:	27b51818 	addiu	s5,sp,6168
64002c14:	afa71c50 	sw	a3,7248(sp)
64002c18:	10000005 	b	64002c30 <browser_widget_filelist_exec_fileop+0x418>
64002c1c:	afa21c30 	sw	v0,7216(sp)
64002c20:	0256282a 	slt	a1,s2,s6
64002c24:	26310408 	addiu	s1,s1,1032
64002c28:	10a00047 	beqz	a1,64002d48 <browser_widget_filelist_exec_fileop+0x530>
64002c2c:	26100001 	addiu	s0,s0,1
64002c30:	8faa1c50 	lw	t2,7248(sp)
64002c34:	00124880 	sll	t1,s2,0x2
64002c38:	8d45e0ec 	lw	a1,-7956(t2)
64002c3c:	01254021 	addu	t0,t1,a1
64002c40:	8d060000 	lw	a2,0(t0)
64002c44:	54d4fff6 	bnel	a2,s4,64002c20 <browser_widget_filelist_exec_fileop+0x408>
64002c48:	26520001 	addiu	s2,s2,1
64002c4c:	27a41418 	addiu	a0,sp,5144
64002c50:	00002821 	move	a1,zero
64002c54:	0d002f28 	jal	6400bca0 <memset>
64002c58:	24060400 	li	a2,1024
64002c5c:	3c046401 	lui	a0,0x6401
64002c60:	249fcba4 	addiu	ra,a0,-13404
64002c64:	8fe40000 	lw	a0,0(ra)
64002c68:	00002821 	move	a1,zero
64002c6c:	0d002f28 	jal	6400bca0 <memset>
64002c70:	24060400 	li	a2,1024
64002c74:	8fb91c4c 	lw	t9,7244(sp)
64002c78:	3c186401 	lui	t8,0x6401
64002c7c:	270fcba4 	addiu	t7,t8,-13404
64002c80:	8f24e0d8 	lw	a0,-7976(t9)
64002c84:	8de50000 	lw	a1,0(t7)
64002c88:	0d002a86 	jal	6400aa18 <fsel_getfullpath>
64002c8c:	02003021 	move	a2,s0
64002c90:	3c0e6401 	lui	t6,0x6401
64002c94:	25d3cba4 	addiu	s3,t6,-13404
64002c98:	8e650000 	lw	a1,0(s3)
64002c9c:	27a41418 	addiu	a0,sp,5144
64002ca0:	0d002dc5 	jal	6400b714 <strcpy>
64002ca4:	26330004 	addiu	s3,s1,4
64002ca8:	27a41418 	addiu	a0,sp,5144
64002cac:	02602821 	move	a1,s3
64002cb0:	0d002de9 	jal	6400b7a4 <strlcat>
64002cb4:	24060400 	li	a2,1024
64002cb8:	02a02021 	move	a0,s5
64002cbc:	00002821 	move	a1,zero
64002cc0:	0d002f28 	jal	6400bca0 <memset>
64002cc4:	24060400 	li	a2,1024
64002cc8:	8fad1c44 	lw	t5,7236(sp)
64002ccc:	8dace0d4 	lw	t4,-7980(t5)
64002cd0:	8d8b0000 	lw	t3,0(t4)
64002cd4:	517400e4 	beql	t3,s4,64003068 <browser_widget_filelist_exec_fileop+0x850>
64002cd8:	8fc200b0 	lw	v0,176(s8)
64002cdc:	0d000359 	jal	64000d64 <_entry_get_path>
64002ce0:	8fa41c18 	lw	a0,7192(sp)
64002ce4:	10400003 	beqz	v0,64002cf4 <browser_widget_filelist_exec_fileop+0x4dc>
64002ce8:	00402821 	move	a1,v0
64002cec:	0d002dc5 	jal	6400b714 <strcpy>
64002cf0:	02a02021 	move	a0,s5
64002cf4:	8fa81c30 	lw	t0,7216(sp)
64002cf8:	02a02021 	move	a0,s5
64002cfc:	0d002da7 	jal	6400b69c <strcat>
64002d00:	2505c958 	addiu	a1,t0,-13992
64002d04:	0d002e19 	jal	6400b864 <strlen>
64002d08:	02a02021 	move	a0,s5
64002d0c:	240603ff 	li	a2,1023
64002d10:	00c23023 	subu	a2,a2,v0
64002d14:	02602821 	move	a1,s3
64002d18:	0d002e21 	jal	6400b884 <strncat>
64002d1c:	02a02021 	move	a0,s5
64002d20:	8fc300a4 	lw	v1,164(s8)
64002d24:	1074014a 	beq	v1,s4,64003250 <browser_widget_filelist_exec_fileop+0xa38>
64002d28:	24090002 	li	t1,2
64002d2c:	5469ffbc 	bnel	v1,t1,64002c20 <browser_widget_filelist_exec_fileop+0x408>
64002d30:	26520001 	addiu	s2,s2,1
64002d34:	27a41418 	addiu	a0,sp,5144
64002d38:	0d0021b6 	jal	640086d8 <copy_file>
64002d3c:	02a02821 	move	a1,s5
64002d40:	5040ffb7 	beqzl	v0,64002c20 <browser_widget_filelist_exec_fileop+0x408>
64002d44:	26520001 	addiu	s2,s2,1
64002d48:	0d002fbf 	jal	6400befc <free>
64002d4c:	02e02021 	move	a0,s7
64002d50:	00001021 	move	v0,zero
64002d54:	10000053 	b	64002ea4 <browser_widget_filelist_exec_fileop+0x68c>
64002d58:	00409021 	move	s2,v0
64002d5c:	27b40418 	addiu	s4,sp,1048
64002d60:	3c096401 	lui	t1,0x6401
64002d64:	02802021 	move	a0,s4
64002d68:	00002821 	move	a1,zero
64002d6c:	24060400 	li	a2,1024
64002d70:	0d002f28 	jal	6400bca0 <memset>
64002d74:	afa91c3c 	sw	t1,7228(sp)
64002d78:	8fa81c3c 	lw	t0,7228(sp)
64002d7c:	8d05e0dc 	lw	a1,-7972(t0)
64002d80:	0d002868 	jal	6400a1a0 <menu_get_cur_item>
64002d84:	8ca40020 	lw	a0,32(a1)
64002d88:	1040014f 	beqz	v0,640032c8 <browser_widget_filelist_exec_fileop+0xab0>
64002d8c:	00409821 	move	s3,v0
64002d90:	8fb21c44 	lw	s2,7236(sp)
64002d94:	8e51e0d4 	lw	s1,-7980(s2)
64002d98:	8e2f0024 	lw	t7,36(s1)
64002d9c:	11e00095 	beqz	t7,64002ff4 <browser_widget_filelist_exec_fileop+0x7dc>
64002da0:	8fb61c3c 	lw	s6,7228(sp)
64002da4:	3c126401 	lui	s2,0x6401
64002da8:	8e44e0d8 	lw	a0,-7976(s2)
64002dac:	0d002a92 	jal	6400aa48 <fsel_getfilenum>
64002db0:	24050002 	li	a1,2
64002db4:	3c066401 	lui	a2,0x6401
64002db8:	24d7e104 	addiu	s7,a2,-7932
64002dbc:	02e02021 	move	a0,s7
64002dc0:	00002821 	move	a1,zero
64002dc4:	24060400 	li	a2,1024
64002dc8:	0d002f28 	jal	6400bca0 <memset>
64002dcc:	00408021 	move	s0,v0
64002dd0:	3c026401 	lui	v0,0x6401
64002dd4:	8c44e0e8 	lw	a0,-7960(v0)
64002dd8:	3c036401 	lui	v1,0x6401
64002ddc:	8c7fe0e4 	lw	ra,-7964(v1)
64002de0:	0204c821 	addu	t9,s0,a0
64002de4:	033fc021 	addu	t8,t9,ra
64002de8:	8e44e0d8 	lw	a0,-7976(s2)
64002dec:	02e02821 	move	a1,s7
64002df0:	0d002a86 	jal	6400aa18 <fsel_getfullpath>
64002df4:	27060001 	addiu	a2,t8,1
64002df8:	02802021 	move	a0,s4
64002dfc:	02e02821 	move	a1,s7
64002e00:	0d002dc5 	jal	6400b714 <strcpy>
64002e04:	00000000 	nop
64002e08:	8e65001c 	lw	a1,28(s3)
64002e0c:	02802021 	move	a0,s4
64002e10:	0d002da7 	jal	6400b69c <strcat>
64002e14:	27b00818 	addiu	s0,sp,2072
64002e18:	00002821 	move	a1,zero
64002e1c:	02002021 	move	a0,s0
64002e20:	0d002f28 	jal	6400bca0 <memset>
64002e24:	24060400 	li	a2,1024
64002e28:	8fa91c44 	lw	t1,7236(sp)
64002e2c:	24070001 	li	a3,1
64002e30:	8d28e0d4 	lw	t0,-7980(t1)
64002e34:	8d050000 	lw	a1,0(t0)
64002e38:	50a700bd 	beql	a1,a3,64003130 <browser_widget_filelist_exec_fileop+0x918>
64002e3c:	8fcb00b0 	lw	t3,176(s8)
64002e40:	0d000359 	jal	64000d64 <_entry_get_path>
64002e44:	8fa41c18 	lw	a0,7192(sp)
64002e48:	10400003 	beqz	v0,64002e58 <browser_widget_filelist_exec_fileop+0x640>
64002e4c:	00402821 	move	a1,v0
64002e50:	0d002dc5 	jal	6400b714 <strcpy>
64002e54:	02002021 	move	a0,s0
64002e58:	3c0d6401 	lui	t5,0x6401
64002e5c:	25a5c958 	addiu	a1,t5,-13992
64002e60:	0d002da7 	jal	6400b69c <strcat>
64002e64:	02002021 	move	a0,s0
64002e68:	8e65001c 	lw	a1,28(s3)
64002e6c:	02002021 	move	a0,s0
64002e70:	0d002da7 	jal	6400b69c <strcat>
64002e74:	00000000 	nop
64002e78:	8e6e0014 	lw	t6,20(s3)
64002e7c:	24030001 	li	v1,1
64002e80:	11c300a2 	beq	t6,v1,6400310c <browser_widget_filelist_exec_fileop+0x8f4>
64002e84:	8fc400a4 	lw	a0,164(s8)
64002e88:	1083010a 	beq	a0,v1,640032b4 <browser_widget_filelist_exec_fileop+0xa9c>
64002e8c:	240f0002 	li	t7,2
64002e90:	108f00e7 	beq	a0,t7,64003230 <browser_widget_filelist_exec_fileop+0xa18>
64002e94:	00001821 	move	v1,zero
64002e98:	3c146401 	lui	s4,0x6401
64002e9c:	00609021 	move	s2,v1
64002ea0:	afb41c34 	sw	s4,7220(sp)
64002ea4:	8fb41c44 	lw	s4,7236(sp)
64002ea8:	8fa41c34 	lw	a0,7220(sp)
64002eac:	8e83e0d4 	lw	v1,-7980(s4)
64002eb0:	8c90e0bc 	lw	s0,-8004(a0)
64002eb4:	ac60000c 	sw	zero,12(v1)
64002eb8:	16000038 	bnez	s0,64002f9c <browser_widget_filelist_exec_fileop+0x784>
64002ebc:	ac600010 	sw	zero,16(v1)
64002ec0:	8c770000 	lw	s7,0(v1)
64002ec4:	24110001 	li	s1,1
64002ec8:	12f1004e 	beq	s7,s1,64003004 <browser_widget_filelist_exec_fileop+0x7ec>
64002ecc:	ac91e0bc 	sw	s1,-8004(a0)
64002ed0:	8fac1c18 	lw	t4,7192(sp)
64002ed4:	3c1e6401 	lui	s8,0x6401
64002ed8:	0d002865 	jal	6400a194 <menu_get_cur_index>
64002edc:	8d840008 	lw	a0,8(t4)
64002ee0:	00002821 	move	a1,zero
64002ee4:	27a40018 	addiu	a0,sp,24
64002ee8:	24060400 	li	a2,1024
64002eec:	0d002f28 	jal	6400bca0 <memset>
64002ef0:	00409821 	move	s3,v0
64002ef4:	3c0b6401 	lui	t3,0x6401
64002ef8:	0013b080 	sll	s6,s3,0x2
64002efc:	256ae014 	addiu	t2,t3,-8172
64002f00:	02caa821 	addu	s5,s6,t2
64002f04:	8eb00000 	lw	s0,0(s5)
64002f08:	12110017 	beq	s0,s1,64002f68 <browser_widget_filelist_exec_fileop+0x750>
64002f0c:	27c5c770 	addiu	a1,s8,-14480
64002f10:	12000013 	beqz	s0,64002f60 <browser_widget_filelist_exec_fileop+0x748>
64002f14:	240d0002 	li	t5,2
64002f18:	120d00e1 	beq	s0,t5,640032a0 <browser_widget_filelist_exec_fileop+0xa88>
64002f1c:	3c0e6401 	lui	t6,0x6401
64002f20:	0d002ac1 	jal	6400ab04 <__errno>
64002f24:	00000000 	nop
64002f28:	0d002ab8 	jal	6400aae0 <getpid>
64002f2c:	00408021 	move	s0,v0
64002f30:	8e050000 	lw	a1,0(s0)
64002f34:	3c046401 	lui	a0,0x6401
64002f38:	3c1f6401 	lui	ra,0x6401
64002f3c:	3c186401 	lui	t8,0x6401
64002f40:	24190879 	li	t9,2169
64002f44:	270fc084 	addiu	t7,t8,-16252
64002f48:	2484c800 	addiu	a0,a0,-14336
64002f4c:	00403021 	move	a2,v0
64002f50:	27e7c74c 	addiu	a3,ra,-14516
64002f54:	afb90010 	sw	t9,16(sp)
64002f58:	0d002fb9 	jal	6400bee4 <printf>
64002f5c:	afaf0014 	sw	t7,20(sp)
64002f60:	3c036401 	lui	v1,0x6401
64002f64:	2465c77c 	addiu	a1,v1,-14468
64002f68:	27a40018 	addiu	a0,sp,24
64002f6c:	0d002dc5 	jal	6400b714 <strcpy>
64002f70:	3c106401 	lui	s0,0x6401
64002f74:	8e04e0d0 	lw	a0,-7984(s0)
64002f78:	27a50018 	addiu	a1,sp,24
64002f7c:	0d002aa6 	jal	6400aa98 <fsel_update>
64002f80:	00003021 	move	a2,zero
64002f84:	8fa71c3c 	lw	a3,7228(sp)
64002f88:	8e04e0d0 	lw	a0,-7984(s0)
64002f8c:	8ce2e0dc 	lw	v0,-7972(a3)
64002f90:	24060001 	li	a2,1
64002f94:	0d002aa6 	jal	6400aa98 <fsel_update>
64002f98:	8c450000 	lw	a1,0(v0)
64002f9c:	3c066400 	lui	a2,0x6400
64002fa0:	24c56f10 	addiu	a1,a2,28432
64002fa4:	24140001 	li	s4,1
64002fa8:	3c096401 	lui	t1,0x6401
64002fac:	3c086401 	lui	t0,0x6401
64002fb0:	24040001 	li	a0,1
64002fb4:	00003021 	move	a2,zero
64002fb8:	ad34e0c8 	sw	s4,-7992(t1)
64002fbc:	0d002903 	jal	6400a40c <set_single_shot_timer>
64002fc0:	ad12e0cc 	sw	s2,-7988(t0)
64002fc4:	8fbf1c7c 	lw	ra,7292(sp)
64002fc8:	8fbe1c78 	lw	s8,7288(sp)
64002fcc:	8fb71c74 	lw	s7,7284(sp)
64002fd0:	8fb61c70 	lw	s6,7280(sp)
64002fd4:	8fb51c6c 	lw	s5,7276(sp)
64002fd8:	8fb41c68 	lw	s4,7272(sp)
64002fdc:	8fb31c64 	lw	s3,7268(sp)
64002fe0:	8fb21c60 	lw	s2,7264(sp)
64002fe4:	8fb11c5c 	lw	s1,7260(sp)
64002fe8:	8fb01c58 	lw	s0,7256(sp)
64002fec:	03e00008 	jr	ra
64002ff0:	27bd1c80 	addiu	sp,sp,7296
64002ff4:	02802021 	move	a0,s4
64002ff8:	8ed5e0dc 	lw	s5,-7972(s6)
64002ffc:	1000ff80 	b	64002e00 <browser_widget_filelist_exec_fileop+0x5e8>
64003000:	8ea50000 	lw	a1,0(s5)
64003004:	8fd100b0 	lw	s1,176(s8)
64003008:	3c106401 	lui	s0,0x6401
6400300c:	8e250000 	lw	a1,0(s1)
64003010:	1000ffda 	b	64002f7c <browser_widget_filelist_exec_fileop+0x764>
64003014:	8e04e0d0 	lw	a0,-7984(s0)
64003018:	02802021 	move	a0,s4
6400301c:	0d002dc5 	jal	6400b714 <strcpy>
64003020:	8ce50000 	lw	a1,0(a3)
64003024:	8fc200b0 	lw	v0,176(s8)
64003028:	0d002868 	jal	6400a1a0 <menu_get_cur_item>
6400302c:	8c440020 	lw	a0,32(v0)
64003030:	50400009 	beqzl	v0,64003058 <browser_widget_filelist_exec_fileop+0x840>
64003034:	02402821 	move	a1,s2
64003038:	8c45001c 	lw	a1,28(v0)
6400303c:	0d002da7 	jal	6400b69c <strcat>
64003040:	02802021 	move	a0,s4
64003044:	8fa61c28 	lw	a2,7208(sp)
64003048:	02802021 	move	a0,s4
6400304c:	0d002da7 	jal	6400b69c <strcat>
64003050:	24c5c958 	addiu	a1,a2,-13992
64003054:	02402821 	move	a1,s2
64003058:	0d002da7 	jal	6400b69c <strcat>
6400305c:	02802021 	move	a0,s4
64003060:	1000fe63 	b	640029f0 <browser_widget_filelist_exec_fileop+0x1d8>
64003064:	8fc300a4 	lw	v1,164(s8)
64003068:	02a02021 	move	a0,s5
6400306c:	0d002dc5 	jal	6400b714 <strcpy>
64003070:	8c450000 	lw	a1,0(v0)
64003074:	8fc300b0 	lw	v1,176(s8)
64003078:	0d002868 	jal	6400a1a0 <menu_get_cur_item>
6400307c:	8c640020 	lw	a0,32(v1)
64003080:	50400009 	beqzl	v0,640030a8 <browser_widget_filelist_exec_fileop+0x890>
64003084:	02602821 	move	a1,s3
64003088:	8c45001c 	lw	a1,28(v0)
6400308c:	0d002da7 	jal	6400b69c <strcat>
64003090:	02a02021 	move	a0,s5
64003094:	8fa71c30 	lw	a3,7216(sp)
64003098:	02a02021 	move	a0,s5
6400309c:	0d002da7 	jal	6400b69c <strcat>
640030a0:	24e5c958 	addiu	a1,a3,-13992
640030a4:	02602821 	move	a1,s3
640030a8:	0d002da7 	jal	6400b69c <strcat>
640030ac:	02a02021 	move	a0,s5
640030b0:	1000ff1c 	b	64002d24 <browser_widget_filelist_exec_fileop+0x50c>
640030b4:	8fc300a4 	lw	v1,164(s8)
640030b8:	8fc800b0 	lw	t0,176(s8)
640030bc:	02802021 	move	a0,s4
640030c0:	0d002dc5 	jal	6400b714 <strcpy>
640030c4:	8d050000 	lw	a1,0(t0)
640030c8:	8fc600b0 	lw	a2,176(s8)
640030cc:	0d002868 	jal	6400a1a0 <menu_get_cur_item>
640030d0:	8cc40020 	lw	a0,32(a2)
640030d4:	50400009 	beqzl	v0,640030fc <browser_widget_filelist_exec_fileop+0x8e4>
640030d8:	02602821 	move	a1,s3
640030dc:	8c45001c 	lw	a1,28(v0)
640030e0:	0d002da7 	jal	6400b69c <strcat>
640030e4:	02802021 	move	a0,s4
640030e8:	8fa91c2c 	lw	t1,7212(sp)
640030ec:	02802021 	move	a0,s4
640030f0:	0d002da7 	jal	6400b69c <strcat>
640030f4:	2525c958 	addiu	a1,t1,-13992
640030f8:	02602821 	move	a1,s3
640030fc:	0d002da7 	jal	6400b69c <strcat>
64003100:	02802021 	move	a0,s4
64003104:	1000fe8e 	b	64002b40 <browser_widget_filelist_exec_fileop+0x328>
64003108:	8fc300a4 	lw	v1,164(s8)
6400310c:	10830080 	beq	a0,v1,64003310 <browser_widget_filelist_exec_fileop+0xaf8>
64003110:	24130002 	li	s3,2
64003114:	1493ff60 	bne	a0,s3,64002e98 <browser_widget_filelist_exec_fileop+0x680>
64003118:	00001821 	move	v1,zero
6400311c:	02802021 	move	a0,s4
64003120:	0d0024a4 	jal	64009290 <copy_dir>
64003124:	02002821 	move	a1,s0
64003128:	10000045 	b	64003240 <browser_widget_filelist_exec_fileop+0xa28>
6400312c:	00001821 	move	v1,zero
64003130:	02002021 	move	a0,s0
64003134:	0d002dc5 	jal	6400b714 <strcpy>
64003138:	8d650000 	lw	a1,0(t3)
6400313c:	8fca00b0 	lw	t2,176(s8)
64003140:	0d002868 	jal	6400a1a0 <menu_get_cur_item>
64003144:	8d440020 	lw	a0,32(t2)
64003148:	50400009 	beqzl	v0,64003170 <browser_widget_filelist_exec_fileop+0x958>
6400314c:	8e65001c 	lw	a1,28(s3)
64003150:	8c45001c 	lw	a1,28(v0)
64003154:	0d002da7 	jal	6400b69c <strcat>
64003158:	02002021 	move	a0,s0
6400315c:	3c0c6401 	lui	t4,0x6401
64003160:	2585c958 	addiu	a1,t4,-13992
64003164:	0d002da7 	jal	6400b69c <strcat>
64003168:	02002021 	move	a0,s0
6400316c:	8e65001c 	lw	a1,28(s3)
64003170:	1000ff3f 	b	64002e70 <browser_widget_filelist_exec_fileop+0x658>
64003174:	02002021 	move	a0,s0
64003178:	0d002ac1 	jal	6400ab04 <__errno>
6400317c:	00000000 	nop
64003180:	0d002ab8 	jal	6400aae0 <getpid>
64003184:	00409821 	move	s3,v0
64003188:	3c066401 	lui	a2,0x6401
6400318c:	8e650000 	lw	a1,0(s3)
64003190:	24c4c95c 	addiu	a0,a2,-13988
64003194:	3c076401 	lui	a3,0x6401
64003198:	00403021 	move	a2,v0
6400319c:	3c036401 	lui	v1,0x6401
640031a0:	2402092c 	li	v0,2348
640031a4:	afa20010 	sw	v0,16(sp)
640031a8:	24e7c74c 	addiu	a3,a3,-14516
640031ac:	2462c0c4 	addiu	v0,v1,-16188
640031b0:	0d002fb9 	jal	6400bee4 <printf>
640031b4:	afa20014 	sw	v0,20(sp)
640031b8:	1000fee6 	b	64002d54 <browser_widget_filelist_exec_fileop+0x53c>
640031bc:	00001021 	move	v0,zero
640031c0:	0d002ac1 	jal	6400ab04 <__errno>
640031c4:	00000000 	nop
640031c8:	0d002ab8 	jal	6400aae0 <getpid>
640031cc:	00409021 	move	s2,v0
640031d0:	8e450000 	lw	a1,0(s2)
640031d4:	3c186401 	lui	t8,0x6401
640031d8:	3c0f6401 	lui	t7,0x6401
640031dc:	3c0d6401 	lui	t5,0x6401
640031e0:	00403021 	move	a2,v0
640031e4:	240e09de 	li	t6,2526
640031e8:	25a2c0e4 	addiu	v0,t5,-16156
640031ec:	2704c95c 	addiu	a0,t8,-13988
640031f0:	25e7c74c 	addiu	a3,t7,-14516
640031f4:	afae0010 	sw	t6,16(sp)
640031f8:	0d002fb9 	jal	6400bee4 <printf>
640031fc:	afa20014 	sw	v0,20(sp)
64003200:	1000fed4 	b	64002d54 <browser_widget_filelist_exec_fileop+0x53c>
64003204:	00001021 	move	v0,zero
64003208:	02c02021 	move	a0,s6
6400320c:	0d0025d9 	jal	64009764 <move_dir>
64003210:	02802821 	move	a1,s4
64003214:	1040fdc3 	beqz	v0,64002924 <browser_widget_filelist_exec_fileop+0x10c>
64003218:	26310001 	addiu	s1,s1,1
6400321c:	00008021 	move	s0,zero
64003220:	0d002fbf 	jal	6400befc <free>
64003224:	02e02021 	move	a0,s7
64003228:	1000fe57 	b	64002b88 <browser_widget_filelist_exec_fileop+0x370>
6400322c:	02001021 	move	v0,s0
64003230:	02802021 	move	a0,s4
64003234:	0d0021b6 	jal	640086d8 <copy_file>
64003238:	02002821 	move	a1,s0
6400323c:	00001821 	move	v1,zero
64003240:	5040ff15 	beqzl	v0,64002e98 <browser_widget_filelist_exec_fileop+0x680>
64003244:	24030001 	li	v1,1
64003248:	1000ff14 	b	64002e9c <browser_widget_filelist_exec_fileop+0x684>
6400324c:	3c146401 	lui	s4,0x6401
64003250:	27a41418 	addiu	a0,sp,5144
64003254:	0d00234b 	jal	64008d2c <move_file>
64003258:	02a02821 	move	a1,s5
6400325c:	1000feb8 	b	64002d40 <browser_widget_filelist_exec_fileop+0x528>
64003260:	00000000 	nop
64003264:	27a40c18 	addiu	a0,sp,3096
64003268:	0d00234b 	jal	64008d2c <move_file>
6400326c:	02802821 	move	a1,s4
64003270:	5040fe00 	beqzl	v0,64002a74 <browser_widget_filelist_exec_fileop+0x25c>
64003274:	26520001 	addiu	s2,s2,1
64003278:	1000ffe9 	b	64003220 <browser_widget_filelist_exec_fileop+0xa08>
6400327c:	00008021 	move	s0,zero
64003280:	0d0024a4 	jal	64009290 <copy_dir>
64003284:	02802821 	move	a1,s4
64003288:	1000ffe2 	b	64003214 <browser_widget_filelist_exec_fileop+0x9fc>
6400328c:	00000000 	nop
64003290:	0d0021b6 	jal	640086d8 <copy_file>
64003294:	02802821 	move	a1,s4
64003298:	1000fff5 	b	64003270 <browser_widget_filelist_exec_fileop+0xa58>
6400329c:	00000000 	nop
640032a0:	25c5c788 	addiu	a1,t6,-14456
640032a4:	0d002dc5 	jal	6400b714 <strcpy>
640032a8:	27a40018 	addiu	a0,sp,24
640032ac:	1000ff1c 	b	64002f20 <browser_widget_filelist_exec_fileop+0x708>
640032b0:	00000000 	nop
640032b4:	02802021 	move	a0,s4
640032b8:	0d00234b 	jal	64008d2c <move_file>
640032bc:	02002821 	move	a1,s0
640032c0:	1000ffdf 	b	64003240 <browser_widget_filelist_exec_fileop+0xa28>
640032c4:	00001821 	move	v1,zero
640032c8:	0d002ac1 	jal	6400ab04 <__errno>
640032cc:	3c146401 	lui	s4,0x6401
640032d0:	0d002ab8 	jal	6400aae0 <getpid>
640032d4:	00408021 	move	s0,v0
640032d8:	8e050000 	lw	a1,0(s0)
640032dc:	3c0e6401 	lui	t6,0x6401
640032e0:	3c0d6401 	lui	t5,0x6401
640032e4:	3c0b6401 	lui	t3,0x6401
640032e8:	240c089a 	li	t4,2202
640032ec:	256ac0a8 	addiu	t2,t3,-16216
640032f0:	25c4c800 	addiu	a0,t6,-14336
640032f4:	00403021 	move	a2,v0
640032f8:	25a7c74c 	addiu	a3,t5,-14516
640032fc:	afac0010 	sw	t4,16(sp)
64003300:	0d002fb9 	jal	6400bee4 <printf>
64003304:	afaa0014 	sw	t2,20(sp)
64003308:	1000fee4 	b	64002e9c <browser_widget_filelist_exec_fileop+0x684>
6400330c:	00001821 	move	v1,zero
64003310:	02802021 	move	a0,s4
64003314:	0d0025d9 	jal	64009764 <move_dir>
64003318:	02002821 	move	a1,s0
6400331c:	1000ffc8 	b	64003240 <browser_widget_filelist_exec_fileop+0xa28>
64003320:	00001821 	move	v1,zero

64003324 <browser_widget_filelist_exec_delete_fileop>:
64003324:	27bdfbb8 	addiu	sp,sp,-1096
64003328:	afbe0440 	sw	s8,1088(sp)
6400332c:	afb7043c 	sw	s7,1084(sp)
64003330:	afb60438 	sw	s6,1080(sp)
64003334:	afb00420 	sw	s0,1056(sp)
64003338:	afbf0444 	sw	ra,1092(sp)
6400333c:	afb50434 	sw	s5,1076(sp)
64003340:	afb40430 	sw	s4,1072(sp)
64003344:	afb3042c 	sw	s3,1068(sp)
64003348:	afb20428 	sw	s2,1064(sp)
6400334c:	afb10424 	sw	s1,1060(sp)
64003350:	3c106401 	lui	s0,0x6401
64003354:	8e04e0d4 	lw	a0,-7980(s0)
64003358:	24020003 	li	v0,3
6400335c:	8c85002c 	lw	a1,44(a0)
64003360:	24170001 	li	s7,1
64003364:	8cb30004 	lw	s3,4(a1)
64003368:	0000b021 	move	s6,zero
6400336c:	8e63009c 	lw	v1,156(s3)
64003370:	ae6200a4 	sw	v0,164(s3)
64003374:	afa00418 	sw	zero,1048(sp)
64003378:	106000c6 	beqz	v1,64003694 <browser_widget_filelist_exec_delete_fileop+0x370>
6400337c:	0000f021 	move	s8,zero
64003380:	8c960024 	lw	s6,36(a0)
64003384:	3c066401 	lui	a2,0x6401
64003388:	afa6041c 	sw	a2,1052(sp)
6400338c:	12c0005c 	beqz	s6,64003500 <browser_widget_filelist_exec_delete_fileop+0x1dc>
64003390:	acd7e0bc 	sw	s7,-8004(a2)
64003394:	8e6700b0 	lw	a3,176(s3)
64003398:	8cf60010 	lw	s6,16(a3)
6400339c:	0016a1c0 	sll	s4,s6,0x7
640033a0:	02968821 	addu	s1,s4,s6
640033a4:	0d002fbc 	jal	6400bef0 <malloc>
640033a8:	001120c0 	sll	a0,s1,0x3
640033ac:	104000fe 	beqz	v0,640037a8 <browser_widget_filelist_exec_delete_fileop+0x484>
640033b0:	0040b021 	move	s6,v0
640033b4:	8e6c00b0 	lw	t4,176(s3)
640033b8:	8e640010 	lw	a0,16(s3)
640033bc:	8d870010 	lw	a3,16(t4)
640033c0:	00402821 	move	a1,v0
640033c4:	24060001 	li	a2,1
640033c8:	0d002a95 	jal	6400aa54 <fsel_listfile>
640033cc:	afa00010 	sw	zero,16(sp)
640033d0:	8e640010 	lw	a0,16(s3)
640033d4:	0040a021 	move	s4,v0
640033d8:	0d002a92 	jal	6400aa48 <fsel_getfilenum>
640033dc:	24050002 	li	a1,2
640033e0:	02c08021 	move	s0,s6
640033e4:	1a8000a5 	blez	s4,6400367c <browser_widget_filelist_exec_delete_fileop+0x358>
640033e8:	00009021 	move	s2,zero
640033ec:	3c0d6401 	lui	t5,0x6401
640033f0:	25b5e104 	addiu	s5,t5,-7932
640033f4:	10000005 	b	6400340c <browser_widget_filelist_exec_delete_fileop+0xe8>
640033f8:	24510001 	addiu	s1,v0,1
640033fc:	26310001 	addiu	s1,s1,1
64003400:	0254282a 	slt	a1,s2,s4
64003404:	10a0009d 	beqz	a1,6400367c <browser_widget_filelist_exec_delete_fileop+0x358>
64003408:	26100408 	addiu	s0,s0,1032
6400340c:	8e7f00a0 	lw	ra,160(s3)
64003410:	0012c880 	sll	t9,s2,0x2
64003414:	033fc021 	addu	t8,t9,ra
64003418:	8f0f0000 	lw	t7,0(t8)
6400341c:	240e0001 	li	t6,1
64003420:	27a40018 	addiu	a0,sp,24
64003424:	00002821 	move	a1,zero
64003428:	24060400 	li	a2,1024
6400342c:	15eefff3 	bne	t7,t6,640033fc <browser_widget_filelist_exec_delete_fileop+0xd8>
64003430:	26520001 	addiu	s2,s2,1
64003434:	0d002f28 	jal	6400bca0 <memset>
64003438:	241e0001 	li	s8,1
6400343c:	02a02021 	move	a0,s5
64003440:	00002821 	move	a1,zero
64003444:	0d002f28 	jal	6400bca0 <memset>
64003448:	24060400 	li	a2,1024
6400344c:	3c026401 	lui	v0,0x6401
64003450:	8c44e0d0 	lw	a0,-7984(v0)
64003454:	02203021 	move	a2,s1
64003458:	0d002a86 	jal	6400aa18 <fsel_getfullpath>
6400345c:	02a02821 	move	a1,s5
64003460:	27a40018 	addiu	a0,sp,24
64003464:	0d002dc5 	jal	6400b714 <strcpy>
64003468:	02a02821 	move	a1,s5
6400346c:	27a40018 	addiu	a0,sp,24
64003470:	26050004 	addiu	a1,s0,4
64003474:	0d002de9 	jal	6400b7a4 <strlcat>
64003478:	24060400 	li	a2,1024
6400347c:	0d002185 	jal	64008614 <remove_file>
64003480:	27a40018 	addiu	a0,sp,24
64003484:	1040ffdf 	beqz	v0,64003404 <browser_widget_filelist_exec_delete_fileop+0xe0>
64003488:	0254282a 	slt	a1,s2,s4
6400348c:	0000b821 	move	s7,zero
64003490:	8fa8041c 	lw	t0,1052(sp)
64003494:	ae6000a4 	sw	zero,164(s3)
64003498:	8d06e0bc 	lw	a2,-8004(t0)
6400349c:	50c000b4 	beqzl	a2,64003770 <browser_widget_filelist_exec_delete_fileop+0x44c>
640034a0:	8e6a00b0 	lw	t2,176(s3)
640034a4:	12c00004 	beqz	s6,640034b8 <browser_widget_filelist_exec_delete_fileop+0x194>
640034a8:	3c046400 	lui	a0,0x6400
640034ac:	0d002fbf 	jal	6400befc <free>
640034b0:	02c02021 	move	a0,s6
640034b4:	3c046400 	lui	a0,0x6400
640034b8:	24856f10 	addiu	a1,a0,28432
640034bc:	3c146401 	lui	s4,0x6401
640034c0:	24040001 	li	a0,1
640034c4:	00003021 	move	a2,zero
640034c8:	0d002903 	jal	6400a40c <set_single_shot_timer>
640034cc:	ae97e0cc 	sw	s7,-7988(s4)
640034d0:	8fbf0444 	lw	ra,1092(sp)
640034d4:	8fbe0440 	lw	s8,1088(sp)
640034d8:	8fb7043c 	lw	s7,1084(sp)
640034dc:	8fb60438 	lw	s6,1080(sp)
640034e0:	8fb50434 	lw	s5,1076(sp)
640034e4:	8fb40430 	lw	s4,1072(sp)
640034e8:	8fb3042c 	lw	s3,1068(sp)
640034ec:	8fb20428 	lw	s2,1064(sp)
640034f0:	8fb10424 	lw	s1,1060(sp)
640034f4:	8fb00420 	lw	s0,1056(sp)
640034f8:	03e00008 	jr	ra
640034fc:	27bd0448 	addiu	sp,sp,1096
64003500:	8e6b00b0 	lw	t3,176(s3)
64003504:	8d670010 	lw	a3,16(t3)
64003508:	8d6a0004 	lw	t2,4(t3)
6400350c:	01474821 	addu	t1,t2,a3
64003510:	000941c0 	sll	t0,t1,0x7
64003514:	01092021 	addu	a0,t0,t1
64003518:	0d002fbc 	jal	6400bef0 <malloc>
6400351c:	000420c0 	sll	a0,a0,0x3
64003520:	104000b3 	beqz	v0,640037f0 <browser_widget_filelist_exec_delete_fileop+0x4cc>
64003524:	0040b021 	move	s6,v0
64003528:	8e6c00b0 	lw	t4,176(s3)
6400352c:	8e640010 	lw	a0,16(s3)
64003530:	8d870004 	lw	a3,4(t4)
64003534:	00402821 	move	a1,v0
64003538:	24060001 	li	a2,1
6400353c:	0d002a9a 	jal	6400aa68 <fsel_listdir>
64003540:	afa00010 	sw	zero,16(sp)
64003544:	0040a021 	move	s4,v0
64003548:	02c08821 	move	s1,s6
6400354c:	1840001f 	blez	v0,640035cc <browser_widget_filelist_exec_delete_fileop+0x2a8>
64003550:	00008021 	move	s0,zero
64003554:	10000004 	b	64003568 <browser_widget_filelist_exec_delete_fileop+0x244>
64003558:	24120001 	li	s2,1
6400355c:	0214f82a 	slt	ra,s0,s4
64003560:	13e0001a 	beqz	ra,640035cc <browser_widget_filelist_exec_delete_fileop+0x2a8>
64003564:	26310408 	addiu	s1,s1,1032
64003568:	8e7800a0 	lw	t8,160(s3)
6400356c:	00107880 	sll	t7,s0,0x2
64003570:	01f87021 	addu	t6,t7,t8
64003574:	8dcd0000 	lw	t5,0(t6)
64003578:	24060400 	li	a2,1024
6400357c:	27a40018 	addiu	a0,sp,24
64003580:	00002821 	move	a1,zero
64003584:	15b2fff5 	bne	t5,s2,6400355c <browser_widget_filelist_exec_delete_fileop+0x238>
64003588:	26100001 	addiu	s0,s0,1
6400358c:	0d002f28 	jal	6400bca0 <memset>
64003590:	00000000 	nop
64003594:	8e250404 	lw	a1,1028(s1)
64003598:	0d002dc5 	jal	6400b714 <strcpy>
6400359c:	27a40018 	addiu	a0,sp,24
640035a0:	27a40018 	addiu	a0,sp,24
640035a4:	0d002da7 	jal	6400b69c <strcat>
640035a8:	26250004 	addiu	a1,s1,4
640035ac:	24190001 	li	t9,1
640035b0:	27a40018 	addiu	a0,sp,24
640035b4:	0d0023ba 	jal	64008ee8 <remove_dir_recursive>
640035b8:	afb90418 	sw	t9,1048(sp)
640035bc:	1440ffb3 	bnez	v0,6400348c <browser_widget_filelist_exec_delete_fileop+0x168>
640035c0:	0214f82a 	slt	ra,s0,s4
640035c4:	17e0ffe8 	bnez	ra,64003568 <browser_widget_filelist_exec_delete_fileop+0x244>
640035c8:	26310408 	addiu	s1,s1,1032
640035cc:	8e6600b0 	lw	a2,176(s3)
640035d0:	8e640010 	lw	a0,16(s3)
640035d4:	8cc30004 	lw	v1,4(a2)
640035d8:	8cc70010 	lw	a3,16(a2)
640035dc:	000329c0 	sll	a1,v1,0x7
640035e0:	00a31021 	addu	v0,a1,v1
640035e4:	000290c0 	sll	s2,v0,0x3
640035e8:	02562821 	addu	a1,s2,s6
640035ec:	24060001 	li	a2,1
640035f0:	0d002a95 	jal	6400aa54 <fsel_listfile>
640035f4:	afa00010 	sw	zero,16(sp)
640035f8:	0040a821 	move	s5,v0
640035fc:	1840001f 	blez	v0,6400367c <browser_widget_filelist_exec_delete_fileop+0x358>
64003600:	00009021 	move	s2,zero
64003604:	00148080 	sll	s0,s4,0x2
64003608:	10000004 	b	6400361c <browser_widget_filelist_exec_delete_fileop+0x2f8>
6400360c:	24140001 	li	s4,1
64003610:	0255202a 	slt	a0,s2,s5
64003614:	10800019 	beqz	a0,6400367c <browser_widget_filelist_exec_delete_fileop+0x358>
64003618:	26310408 	addiu	s1,s1,1032
6400361c:	8e6a00a0 	lw	t2,160(s3)
64003620:	24060400 	li	a2,1024
64003624:	020a4821 	addu	t1,s0,t2
64003628:	8d280000 	lw	t0,0(t1)
6400362c:	27a40018 	addiu	a0,sp,24
64003630:	00002821 	move	a1,zero
64003634:	26520001 	addiu	s2,s2,1
64003638:	1514fff5 	bne	t0,s4,64003610 <browser_widget_filelist_exec_delete_fileop+0x2ec>
6400363c:	26100004 	addiu	s0,s0,4
64003640:	0d002f28 	jal	6400bca0 <memset>
64003644:	241e0001 	li	s8,1
64003648:	8e250404 	lw	a1,1028(s1)
6400364c:	0d002dc5 	jal	6400b714 <strcpy>
64003650:	27a40018 	addiu	a0,sp,24
64003654:	27a40018 	addiu	a0,sp,24
64003658:	0d002da7 	jal	6400b69c <strcat>
6400365c:	26250004 	addiu	a1,s1,4
64003660:	0d002185 	jal	64008614 <remove_file>
64003664:	27a40018 	addiu	a0,sp,24
64003668:	5440ff89 	bnezl	v0,64003490 <browser_widget_filelist_exec_delete_fileop+0x16c>
6400366c:	0000b821 	move	s7,zero
64003670:	0255202a 	slt	a0,s2,s5
64003674:	1480ffe9 	bnez	a0,6400361c <browser_widget_filelist_exec_delete_fileop+0x2f8>
64003678:	26310408 	addiu	s1,s1,1032
6400367c:	8fa30418 	lw	v1,1048(sp)
64003680:	007e9025 	or	s2,v1,s8
64003684:	5240ff82 	beqzl	s2,64003490 <browser_widget_filelist_exec_delete_fileop+0x16c>
64003688:	0000b821 	move	s7,zero
6400368c:	1000ff81 	b	64003494 <browser_widget_filelist_exec_delete_fileop+0x170>
64003690:	8fa8041c 	lw	t0,1052(sp)
64003694:	8e6600b0 	lw	a2,176(s3)
64003698:	0d002868 	jal	6400a1a0 <menu_get_cur_item>
6400369c:	8cc40020 	lw	a0,32(a2)
640036a0:	1040005e 	beqz	v0,6400381c <browser_widget_filelist_exec_delete_fileop+0x4f8>
640036a4:	0040a021 	move	s4,v0
640036a8:	27a40018 	addiu	a0,sp,24
640036ac:	00002821 	move	a1,zero
640036b0:	0d002f28 	jal	6400bca0 <memset>
640036b4:	24060400 	li	a2,1024
640036b8:	8e0de0d4 	lw	t5,-7980(s0)
640036bc:	8dac0024 	lw	t4,36(t5)
640036c0:	51800028 	beqzl	t4,64003764 <browser_widget_filelist_exec_delete_fileop+0x440>
640036c4:	8e6e00b0 	lw	t6,176(s3)
640036c8:	3c116401 	lui	s1,0x6401
640036cc:	8e24e0d0 	lw	a0,-7984(s1)
640036d0:	0d002a92 	jal	6400aa48 <fsel_getfilenum>
640036d4:	24050002 	li	a1,2
640036d8:	3c036401 	lui	v1,0x6401
640036dc:	2475e104 	addiu	s5,v1,-7932
640036e0:	02a02021 	move	a0,s5
640036e4:	00002821 	move	a1,zero
640036e8:	24060400 	li	a2,1024
640036ec:	0d002f28 	jal	6400bca0 <memset>
640036f0:	00409021 	move	s2,v0
640036f4:	8e7f0004 	lw	ra,4(s3)
640036f8:	8e24e0d0 	lw	a0,-7984(s1)
640036fc:	8ffe000c 	lw	s8,12(ra)
64003700:	02a02821 	move	a1,s5
64003704:	8fd9000c 	lw	t9,12(s8)
64003708:	8fd80004 	lw	t8,4(s8)
6400370c:	03328821 	addu	s1,t9,s2
64003710:	02387821 	addu	t7,s1,t8
64003714:	0d002a86 	jal	6400aa18 <fsel_getfullpath>
64003718:	25e60001 	addiu	a2,t7,1
6400371c:	02a02821 	move	a1,s5
64003720:	27a40018 	addiu	a0,sp,24
64003724:	0d002dc5 	jal	6400b714 <strcpy>
64003728:	00000000 	nop
6400372c:	8e85001c 	lw	a1,28(s4)
64003730:	0d002da7 	jal	6400b69c <strcat>
64003734:	27a40018 	addiu	a0,sp,24
64003738:	8e820014 	lw	v0,20(s4)
6400373c:	24140001 	li	s4,1
64003740:	10540015 	beq	v0,s4,64003798 <browser_widget_filelist_exec_delete_fileop+0x474>
64003744:	00000000 	nop
64003748:	0d002185 	jal	64008614 <remove_file>
6400374c:	27a40018 	addiu	a0,sp,24
64003750:	3c056401 	lui	a1,0x6401
64003754:	1040ff4e 	beqz	v0,64003490 <browser_widget_filelist_exec_delete_fileop+0x16c>
64003758:	afa5041c 	sw	a1,1052(sp)
6400375c:	1000ff4c 	b	64003490 <browser_widget_filelist_exec_delete_fileop+0x16c>
64003760:	0000b821 	move	s7,zero
64003764:	27a40018 	addiu	a0,sp,24
64003768:	1000ffee 	b	64003724 <browser_widget_filelist_exec_delete_fileop+0x400>
6400376c:	8dc50000 	lw	a1,0(t6)
64003770:	3c116401 	lui	s1,0x6401
64003774:	8fb3041c 	lw	s3,1052(sp)
64003778:	8e24e0d0 	lw	a0,-7984(s1)
6400377c:	8d450000 	lw	a1,0(t2)
64003780:	24090001 	li	t1,1
64003784:	24060001 	li	a2,1
64003788:	0d002aa6 	jal	6400aa98 <fsel_update>
6400378c:	ae69e0bc 	sw	t1,-8004(s3)
64003790:	1000ff44 	b	640034a4 <browser_widget_filelist_exec_delete_fileop+0x180>
64003794:	00000000 	nop
64003798:	0d0023ba 	jal	64008ee8 <remove_dir_recursive>
6400379c:	27a40018 	addiu	a0,sp,24
640037a0:	1000ffec 	b	64003754 <browser_widget_filelist_exec_delete_fileop+0x430>
640037a4:	3c056401 	lui	a1,0x6401
640037a8:	0d002ac1 	jal	6400ab04 <__errno>
640037ac:	3c1e6401 	lui	s8,0x6401
640037b0:	0d002ab8 	jal	6400aae0 <getpid>
640037b4:	0040b821 	move	s7,v0
640037b8:	3c0b6401 	lui	t3,0x6401
640037bc:	8ee50000 	lw	a1,0(s7)
640037c0:	2564c95c 	addiu	a0,t3,-13988
640037c4:	00403021 	move	a2,v0
640037c8:	27c7c74c 	addiu	a3,s8,-14516
640037cc:	24030acb 	li	v1,2763
640037d0:	3c156401 	lui	s5,0x6401
640037d4:	26b0c108 	addiu	s0,s5,-16120
640037d8:	afa30010 	sw	v1,16(sp)
640037dc:	afb00014 	sw	s0,20(sp)
640037e0:	0d002fb9 	jal	6400bee4 <printf>
640037e4:	0000b821 	move	s7,zero
640037e8:	1000ff2a 	b	64003494 <browser_widget_filelist_exec_delete_fileop+0x170>
640037ec:	8fa8041c 	lw	t0,1052(sp)
640037f0:	0d002ac1 	jal	6400ab04 <__errno>
640037f4:	3c106401 	lui	s0,0x6401
640037f8:	0d002ab8 	jal	6400aae0 <getpid>
640037fc:	0040a821 	move	s5,v0
64003800:	3c176401 	lui	s7,0x6401
64003804:	8ea50000 	lw	a1,0(s5)
64003808:	2604c95c 	addiu	a0,s0,-13988
6400380c:	00403021 	move	a2,v0
64003810:	26e7c74c 	addiu	a3,s7,-14516
64003814:	1000ffee 	b	640037d0 <browser_widget_filelist_exec_delete_fileop+0x4ac>
64003818:	24030a8b 	li	v1,2699
6400381c:	0d002ac1 	jal	6400ab04 <__errno>
64003820:	00000000 	nop
64003824:	0d002ab8 	jal	6400aae0 <getpid>
64003828:	00408021 	move	s0,v0
6400382c:	8e050000 	lw	a1,0(s0)
64003830:	3c0b6401 	lui	t3,0x6401
64003834:	3c096401 	lui	t1,0x6401
64003838:	3c076401 	lui	a3,0x6401
6400383c:	2564c800 	addiu	a0,t3,-14336
64003840:	240a0a55 	li	t2,2645
64003844:	2528c108 	addiu	t0,t1,-16120
64003848:	00403021 	move	a2,v0
6400384c:	24e7c74c 	addiu	a3,a3,-14516
64003850:	afaa0010 	sw	t2,16(sp)
64003854:	0d002fb9 	jal	6400bee4 <printf>
64003858:	afa80014 	sw	t0,20(sp)
6400385c:	3c046401 	lui	a0,0x6401
64003860:	1000ff0b 	b	64003490 <browser_widget_filelist_exec_delete_fileop+0x16c>
64003864:	afa4041c 	sw	a0,1052(sp)

64003868 <browser_widget_filelist_exit_delete_fileop_mode>:
64003868:	27bdffe0 	addiu	sp,sp,-32
6400386c:	afb10014 	sw	s1,20(sp)
64003870:	afbf001c 	sw	ra,28(sp)
64003874:	afb20018 	sw	s2,24(sp)
64003878:	afb00010 	sw	s0,16(sp)
6400387c:	3c116401 	lui	s1,0x6401
64003880:	8e25e0d4 	lw	a1,-7980(s1)
64003884:	8ca2002c 	lw	v0,44(a1)
64003888:	8c420004 	lw	v0,4(v0)
6400388c:	8c5000b0 	lw	s0,176(v0)
64003890:	5200002e 	beqzl	s0,6400394c <browser_widget_filelist_exit_delete_fileop_mode+0xe4>
64003894:	8fbf001c 	lw	ra,28(sp)
64003898:	8c43009c 	lw	v1,156(v0)
6400389c:	1460000c 	bnez	v1,640038d0 <browser_widget_filelist_exit_delete_fileop_mode+0x68>
640038a0:	3c076401 	lui	a3,0x6401
640038a4:	8ce4e0cc 	lw	a0,-7988(a3)
640038a8:	24060001 	li	a2,1
640038ac:	50860012 	beql	a0,a2,640038f8 <browser_widget_filelist_exit_delete_fileop_mode+0x90>
640038b0:	8e050020 	lw	a1,32(s0)
640038b4:	8fbf001c 	lw	ra,28(sp)
640038b8:	8fb20018 	lw	s2,24(sp)
640038bc:	8fb10014 	lw	s1,20(sp)
640038c0:	8fb00010 	lw	s0,16(sp)
640038c4:	00a02021 	move	a0,a1
640038c8:	0900041c 	j	64001070 <browser_widget_filelist_paint>
640038cc:	27bd0020 	addiu	sp,sp,32
640038d0:	0d000660 	jal	64001980 <_content_refresh>
640038d4:	00000000 	nop
640038d8:	8e25e0d4 	lw	a1,-7980(s1)
640038dc:	8fbf001c 	lw	ra,28(sp)
640038e0:	8fb20018 	lw	s2,24(sp)
640038e4:	8fb10014 	lw	s1,20(sp)
640038e8:	8fb00010 	lw	s0,16(sp)
640038ec:	00a02021 	move	a0,a1
640038f0:	0900041c 	j	64001070 <browser_widget_filelist_paint>
640038f4:	27bd0020 	addiu	sp,sp,32
640038f8:	8caf0010 	lw	t7,16(a1)
640038fc:	8ca6000c 	lw	a2,12(a1)
64003900:	25eeffff 	addiu	t6,t7,-1
64003904:	acae0010 	sw	t6,16(a1)
64003908:	8cad0008 	lw	t5,8(a1)
6400390c:	8e0b0004 	lw	t3,4(s0)
64003910:	8e0c0010 	lw	t4,16(s0)
64003914:	01a64821 	addu	t1,t5,a2
64003918:	016c5021 	addu	t2,t3,t4
6400391c:	012a402a 	slt	t0,t1,t2
64003920:	15000004 	bnez	t0,64003934 <browser_widget_filelist_exit_delete_fileop_mode+0xcc>
64003924:	8cb20004 	lw	s2,4(a1)
64003928:	18c0000d 	blez	a2,64003960 <browser_widget_filelist_exit_delete_fileop_mode+0xf8>
6400392c:	24d8ffff 	addiu	t8,a2,-1
64003930:	acb8000c 	sw	t8,12(a1)
64003934:	0d0006bb 	jal	64001aec <_content_update_all>
64003938:	00000000 	nop
6400393c:	8e190020 	lw	t9,32(s0)
64003940:	8e25e0d4 	lw	a1,-7980(s1)
64003944:	1000ffdb 	b	640038b4 <browser_widget_filelist_exit_delete_fileop_mode+0x4c>
64003948:	af320004 	sw	s2,4(t9)
6400394c:	8fb20018 	lw	s2,24(sp)
64003950:	8fb10014 	lw	s1,20(sp)
64003954:	8fb00010 	lw	s0,16(sp)
64003958:	03e00008 	jr	ra
6400395c:	27bd0020 	addiu	sp,sp,32
64003960:	0d0006bb 	jal	64001aec <_content_update_all>
64003964:	00000000 	nop
64003968:	8e030020 	lw	v1,32(s0)
6400396c:	8c7f0008 	lw	ra,8(v1)
64003970:	27f0ffff 	addiu	s0,ra,-1
64003974:	0212282a 	slt	a1,s0,s2
64003978:	14a00003 	bnez	a1,64003988 <browser_widget_filelist_exit_delete_fileop_mode+0x120>
6400397c:	8e25e0d4 	lw	a1,-7980(s1)
64003980:	1000ffcc 	b	640038b4 <browser_widget_filelist_exit_delete_fileop_mode+0x4c>
64003984:	ac720004 	sw	s2,4(v1)
64003988:	2651ffff 	addiu	s1,s2,-1
6400398c:	1000ffc9 	b	640038b4 <browser_widget_filelist_exit_delete_fileop_mode+0x4c>
64003990:	ac710004 	sw	s1,4(v1)

64003994 <browser_widget_filelist_enter_search_mode>:
64003994:	27bdffd0 	addiu	sp,sp,-48
64003998:	afb3001c 	sw	s3,28(sp)
6400399c:	afb10014 	sw	s1,20(sp)
640039a0:	afbf0028 	sw	ra,40(sp)
640039a4:	afb50024 	sw	s5,36(sp)
640039a8:	afb40020 	sw	s4,32(sp)
640039ac:	afb20018 	sw	s2,24(sp)
640039b0:	afb00010 	sw	s0,16(sp)
640039b4:	3c136401 	lui	s3,0x6401
640039b8:	8e63e0d4 	lw	v1,-7980(s3)
640039bc:	00808821 	move	s1,a0
640039c0:	8c62002c 	lw	v0,44(v1)
640039c4:	8c640024 	lw	a0,36(v1)
640039c8:	1480001a 	bnez	a0,64003a34 <browser_widget_filelist_enter_search_mode+0xa0>
640039cc:	8c520004 	lw	s2,4(v0)
640039d0:	52200006 	beqzl	s1,640039ec <browser_widget_filelist_enter_search_mode+0x58>
640039d4:	8e440010 	lw	a0,16(s2)
640039d8:	0d002e19 	jal	6400b864 <strlen>
640039dc:	02202021 	move	a0,s1
640039e0:	14400019 	bnez	v0,64003a48 <browser_widget_filelist_enter_search_mode+0xb4>
640039e4:	00000000 	nop
640039e8:	8e440010 	lw	a0,16(s2)
640039ec:	24050002 	li	a1,2
640039f0:	0d002a83 	jal	6400aa0c <fsel_subdir_setting>
640039f4:	24060003 	li	a2,3
640039f8:	8e62e0d4 	lw	v0,-7980(s3)
640039fc:	8e440010 	lw	a0,16(s2)
64003a00:	8c450024 	lw	a1,36(v0)
64003a04:	00003021 	move	a2,zero
64003a08:	0d002a80 	jal	6400aa00 <fsel_set_query>
64003a0c:	00000000 	nop
64003a10:	8fbf0028 	lw	ra,40(sp)
64003a14:	8fb50024 	lw	s5,36(sp)
64003a18:	8fb40020 	lw	s4,32(sp)
64003a1c:	8fb3001c 	lw	s3,28(sp)
64003a20:	8fb20018 	lw	s2,24(sp)
64003a24:	8fb10014 	lw	s1,20(sp)
64003a28:	8fb00010 	lw	s0,16(sp)
64003a2c:	09000660 	j	64001980 <_content_refresh>
64003a30:	27bd0030 	addiu	sp,sp,48
64003a34:	0d002fbf 	jal	6400befc <free>
64003a38:	00000000 	nop
64003a3c:	8e64e0d4 	lw	a0,-7980(s3)
64003a40:	1000ffe3 	b	640039d0 <browser_widget_filelist_enter_search_mode+0x3c>
64003a44:	ac800024 	sw	zero,36(a0)
64003a48:	0d002e19 	jal	6400b864 <strlen>
64003a4c:	02202021 	move	a0,s1
64003a50:	82270000 	lb	a3,0(s1)
64003a54:	00514021 	addu	t0,v0,s1
64003a58:	24050020 	li	a1,32
64003a5c:	10e50034 	beq	a3,a1,64003b30 <browser_widget_filelist_enter_search_mode+0x19c>
64003a60:	2506ffff 	addiu	a2,t0,-1
64003a64:	00d1202b 	sltu	a0,a2,s1
64003a68:	1480ffe9 	bnez	a0,64003a10 <browser_widget_filelist_enter_search_mode+0x7c>
64003a6c:	240a0020 	li	t2,32
64003a70:	80cb0000 	lb	t3,0(a2)
64003a74:	116a0035 	beq	t3,t2,64003b4c <browser_widget_filelist_enter_search_mode+0x1b8>
64003a78:	24030020 	li	v1,32
64003a7c:	1480ffe5 	bnez	a0,64003a14 <browser_widget_filelist_enter_search_mode+0x80>
64003a80:	8fbf0028 	lw	ra,40(sp)
64003a84:	00d1a823 	subu	s5,a2,s1
64003a88:	26b40004 	addiu	s4,s5,4
64003a8c:	8e70e0d4 	lw	s0,-7980(s3)
64003a90:	0d002fbc 	jal	6400bef0 <malloc>
64003a94:	02802021 	move	a0,s4
64003a98:	8e66e0d4 	lw	a2,-7980(s3)
64003a9c:	ae020024 	sw	v0,36(s0)
64003aa0:	8cc40024 	lw	a0,36(a2)
64003aa4:	1080ffdb 	beqz	a0,64003a14 <browser_widget_filelist_enter_search_mode+0x80>
64003aa8:	8fbf0028 	lw	ra,40(sp)
64003aac:	02803021 	move	a2,s4
64003ab0:	0d002f28 	jal	6400bca0 <memset>
64003ab4:	00002821 	move	a1,zero
64003ab8:	8e79e0d4 	lw	t9,-7980(s3)
64003abc:	3c1f6401 	lui	ra,0x6401
64003ac0:	27f4c998 	addiu	s4,ra,-13928
64003ac4:	8f240024 	lw	a0,36(t9)
64003ac8:	02802821 	move	a1,s4
64003acc:	0d002e4a 	jal	6400b928 <strncpy>
64003ad0:	24060001 	li	a2,1
64003ad4:	8e78e0d4 	lw	t8,-7980(s3)
64003ad8:	02202821 	move	a1,s1
64003adc:	8f040024 	lw	a0,36(t8)
64003ae0:	0d002e21 	jal	6400b884 <strncat>
64003ae4:	26a60001 	addiu	a2,s5,1
64003ae8:	8e71e0d4 	lw	s1,-7980(s3)
64003aec:	02802821 	move	a1,s4
64003af0:	8e240024 	lw	a0,36(s1)
64003af4:	0d002e21 	jal	6400b884 <strncat>
64003af8:	24060001 	li	a2,1
64003afc:	8e6fe0d4 	lw	t7,-7980(s3)
64003b00:	240d0001 	li	t5,1
64003b04:	8dee0028 	lw	t6,40(t7)
64003b08:	11cd0019 	beq	t6,t5,64003b70 <browser_widget_filelist_enter_search_mode+0x1dc>
64003b0c:	8e440010 	lw	a0,16(s2)
64003b10:	24050002 	li	a1,2
64003b14:	0d002a83 	jal	6400aa0c <fsel_subdir_setting>
64003b18:	24060003 	li	a2,3
64003b1c:	8e75e0d4 	lw	s5,-7980(s3)
64003b20:	8e440010 	lw	a0,16(s2)
64003b24:	8ea50024 	lw	a1,36(s5)
64003b28:	1000ffb7 	b	64003a08 <browser_widget_filelist_enter_search_mode+0x74>
64003b2c:	24060001 	li	a2,1
64003b30:	24030020 	li	v1,32
64003b34:	26310001 	addiu	s1,s1,1
64003b38:	82290000 	lb	t1,0(s1)
64003b3c:	5123fffe 	beql	t1,v1,64003b38 <browser_widget_filelist_enter_search_mode+0x1a4>
64003b40:	26310001 	addiu	s1,s1,1
64003b44:	1000ffc8 	b	64003a68 <browser_widget_filelist_enter_search_mode+0xd4>
64003b48:	00d1202b 	sltu	a0,a2,s1
64003b4c:	24c6ffff 	addiu	a2,a2,-1
64003b50:	00d1202b 	sltu	a0,a2,s1
64003b54:	1480ffaf 	bnez	a0,64003a14 <browser_widget_filelist_enter_search_mode+0x80>
64003b58:	8fbf0028 	lw	ra,40(sp)
64003b5c:	80cc0000 	lb	t4,0(a2)
64003b60:	5183fffb 	beql	t4,v1,64003b50 <browser_widget_filelist_enter_search_mode+0x1bc>
64003b64:	24c6ffff 	addiu	a2,a2,-1
64003b68:	1000ffc4 	b	64003a7c <browser_widget_filelist_enter_search_mode+0xe8>
64003b6c:	00000000 	nop
64003b70:	1000ffe8 	b	64003b14 <browser_widget_filelist_enter_search_mode+0x180>
64003b74:	24050001 	li	a1,1

64003b78 <_content_cd>:
64003b78:	27bdffc8 	addiu	sp,sp,-56
64003b7c:	afb40028 	sw	s4,40(sp)
64003b80:	afb30024 	sw	s3,36(sp)
64003b84:	afb00018 	sw	s0,24(sp)
64003b88:	afbf0034 	sw	ra,52(sp)
64003b8c:	afb60030 	sw	s6,48(sp)
64003b90:	afb5002c 	sw	s5,44(sp)
64003b94:	afb20020 	sw	s2,32(sp)
64003b98:	afb1001c 	sw	s1,28(sp)
64003b9c:	3c146401 	lui	s4,0x6401
64003ba0:	8e82e0d4 	lw	v0,-7980(s4)
64003ba4:	00809821 	move	s3,a0
64003ba8:	8c43002c 	lw	v1,44(v0)
64003bac:	2404002c 	li	a0,44
64003bb0:	8c710004 	lw	s1,4(v1)
64003bb4:	8e320010 	lw	s2,16(s1)
64003bb8:	0d002fbc 	jal	6400bef0 <malloc>
64003bbc:	8e350004 	lw	s5,4(s1)
64003bc0:	10400061 	beqz	v0,64003d48 <_content_cd+0x1d0>
64003bc4:	00408021 	move	s0,v0
64003bc8:	1260000b 	beqz	s3,64003bf8 <_content_cd+0x80>
64003bcc:	3c166401 	lui	s6,0x6401
64003bd0:	02602821 	move	a1,s3
64003bd4:	0d002a9d 	jal	6400aa74 <fsel_cd>
64003bd8:	02402021 	move	a0,s2
64003bdc:	8e8de0d4 	lw	t5,-7980(s4)
64003be0:	2c4b0001 	sltiu	t3,v0,1
64003be4:	8dac0024 	lw	t4,36(t5)
64003be8:	000c302b 	sltu	a2,zero,t4
64003bec:	00cb2824 	and	a1,a2,t3
64003bf0:	14a00040 	bnez	a1,64003cf4 <_content_cd+0x17c>
64003bf4:	8ecee0d8 	lw	t6,-7976(s6)
64003bf8:	0d002a8f 	jal	6400aa3c <fsel_getworkdir>
64003bfc:	02402021 	move	a0,s2
64003c00:	50400005 	beqzl	v0,64003c18 <_content_cd+0xa0>
64003c04:	ae000000 	sw	zero,0(s0)
64003c08:	0d002dd0 	jal	6400b740 <strdup>
64003c0c:	00402021 	move	a0,v0
64003c10:	14400047 	bnez	v0,64003d30 <_content_cd+0x1b8>
64003c14:	ae020000 	sw	v0,0(s0)
64003c18:	02402021 	move	a0,s2
64003c1c:	0d002a92 	jal	6400aa48 <fsel_getfilenum>
64003c20:	24050002 	li	a1,2
64003c24:	ae020004 	sw	v0,4(s0)
64003c28:	02402021 	move	a0,s2
64003c2c:	0d002a92 	jal	6400aa48 <fsel_getfilenum>
64003c30:	24050001 	li	a1,1
64003c34:	0d00285c 	jal	6400a170 <menu_create>
64003c38:	ae020010 	sw	v0,16(s0)
64003c3c:	ae020020 	sw	v0,32(s0)
64003c40:	0d00289b 	jal	6400a26c <menuview_get_lines>
64003c44:	02a02021 	move	a0,s5
64003c48:	8e3200a4 	lw	s2,164(s1)
64003c4c:	16400035 	bnez	s2,64003d24 <_content_cd+0x1ac>
64003c50:	ae02001c 	sw	v0,28(s0)
64003c54:	8e150004 	lw	s5,4(s0)
64003c58:	8e140010 	lw	s4,16(s0)
64003c5c:	8e040020 	lw	a0,32(s0)
64003c60:	02b42821 	addu	a1,s5,s4
64003c64:	0d002880 	jal	6400a200 <menu_set_global_size>
64003c68:	00000000 	nop
64003c6c:	8e040020 	lw	a0,32(s0)
64003c70:	0d00287d 	jal	6400a1f4 <menu_set_global_offset>
64003c74:	00002821 	move	a1,zero
64003c78:	ae000028 	sw	zero,40(s0)
64003c7c:	ae000024 	sw	zero,36(s0)
64003c80:	8e3800ac 	lw	t8,172(s1)
64003c84:	53000001 	beqzl	t8,64003c8c <_content_cd+0x114>
64003c88:	ae3000ac 	sw	s0,172(s1)
64003c8c:	8e2200b0 	lw	v0,176(s1)
64003c90:	50400005 	beqzl	v0,64003ca8 <_content_cd+0x130>
64003c94:	8e240004 	lw	a0,4(s1)
64003c98:	ac500028 	sw	s0,40(v0)
64003c9c:	8e3900b0 	lw	t9,176(s1)
64003ca0:	ae190024 	sw	t9,36(s0)
64003ca4:	8e240004 	lw	a0,4(s1)
64003ca8:	8e050020 	lw	a1,32(s0)
64003cac:	0d002898 	jal	6400a260 <menuview_set_menu>
64003cb0:	ae3000b0 	sw	s0,176(s1)
64003cb4:	0d000636 	jal	640018d8 <_content_populate>
64003cb8:	00000000 	nop
64003cbc:	8ed1e0d8 	lw	s1,-7976(s6)
64003cc0:	12200012 	beqz	s1,64003d0c <_content_cd+0x194>
64003cc4:	3c166400 	lui	s6,0x6400
64003cc8:	24020001 	li	v0,1
64003ccc:	8fbf0034 	lw	ra,52(sp)
64003cd0:	8fb60030 	lw	s6,48(sp)
64003cd4:	8fb5002c 	lw	s5,44(sp)
64003cd8:	8fb40028 	lw	s4,40(sp)
64003cdc:	8fb30024 	lw	s3,36(sp)
64003ce0:	8fb20020 	lw	s2,32(sp)
64003ce4:	8fb1001c 	lw	s1,28(sp)
64003ce8:	8fb00018 	lw	s0,24(sp)
64003cec:	03e00008 	jr	ra
64003cf0:	27bd0038 	addiu	sp,sp,56
64003cf4:	15c0ffc0 	bnez	t6,64003bf8 <_content_cd+0x80>
64003cf8:	3c0f6401 	lui	t7,0x6401
64003cfc:	0d000e65 	jal	64003994 <browser_widget_filelist_enter_search_mode>
64003d00:	25e4c140 	addiu	a0,t7,-16064
64003d04:	1000ffbc 	b	64003bf8 <_content_cd+0x80>
64003d08:	00000000 	nop
64003d0c:	26c543f4 	addiu	a1,s6,17396
64003d10:	24040001 	li	a0,1
64003d14:	0d002903 	jal	6400a40c <set_single_shot_timer>
64003d18:	00003021 	move	a2,zero
64003d1c:	1000ffeb 	b	64003ccc <_content_cd+0x154>
64003d20:	24020001 	li	v0,1
64003d24:	8e040020 	lw	a0,32(s0)
64003d28:	1000ffce 	b	64003c64 <_content_cd+0xec>
64003d2c:	8e050004 	lw	a1,4(s0)
64003d30:	3c136401 	lui	s3,0x6401
64003d34:	2664e104 	addiu	a0,s3,-7932
64003d38:	0d002dc5 	jal	6400b714 <strcpy>
64003d3c:	00402821 	move	a1,v0
64003d40:	1000ffb6 	b	64003c1c <_content_cd+0xa4>
64003d44:	02402021 	move	a0,s2
64003d48:	0d002ac1 	jal	6400ab04 <__errno>
64003d4c:	00000000 	nop
64003d50:	0d002ab8 	jal	6400aae0 <getpid>
64003d54:	00408021 	move	s0,v0
64003d58:	8e050000 	lw	a1,0(s0)
64003d5c:	3c096401 	lui	t1,0x6401
64003d60:	3c046401 	lui	a0,0x6401
64003d64:	3c076401 	lui	a3,0x6401
64003d68:	240a0318 	li	t2,792
64003d6c:	2528c134 	addiu	t0,t1,-16076
64003d70:	2484c99c 	addiu	a0,a0,-13924
64003d74:	00403021 	move	a2,v0
64003d78:	24e7c74c 	addiu	a3,a3,-14516
64003d7c:	afaa0010 	sw	t2,16(sp)
64003d80:	0d002fb9 	jal	6400bee4 <printf>
64003d84:	afa80014 	sw	t0,20(sp)
64003d88:	1000ffd0 	b	64003ccc <_content_cd+0x154>
64003d8c:	00001021 	move	v0,zero

64003d90 <_bringup_content>:
64003d90:	3c086401 	lui	t0,0x6401
64003d94:	27bdffd0 	addiu	sp,sp,-48
64003d98:	8d03e0fc 	lw	v1,-7940(t0)
64003d9c:	3c056401 	lui	a1,0x6401
64003da0:	afb20020 	sw	s2,32(sp)
64003da4:	3c026401 	lui	v0,0x6401
64003da8:	00809021 	move	s2,a0
64003dac:	afb30024 	sw	s3,36(sp)
64003db0:	afb1001c 	sw	s1,28(sp)
64003db4:	afb00018 	sw	s0,24(sp)
64003db8:	24a7e014 	addiu	a3,a1,-8172
64003dbc:	afbf0028 	sw	ra,40(sp)
64003dc0:	3c136401 	lui	s3,0x6401
64003dc4:	00002821 	move	a1,zero
64003dc8:	27a60010 	addiu	a2,sp,16
64003dcc:	00002021 	move	a0,zero
64003dd0:	24100001 	li	s0,1
64003dd4:	ac52e024 	sw	s2,-8156(v0)
64003dd8:	14600006 	bnez	v1,64003df4 <_bringup_content+0x64>
64003ddc:	00008821 	move	s1,zero
64003de0:	8ce30004 	lw	v1,4(a3)
64003de4:	24090003 	li	t1,3
64003de8:	50690019 	beql	v1,t1,64003e50 <_bringup_content+0xc0>
64003dec:	8cea0008 	lw	t2,8(a3)
64003df0:	24110001 	li	s1,1
64003df4:	1230001a 	beq	s1,s0,64003e60 <_bringup_content+0xd0>
64003df8:	00000000 	nop
64003dfc:	8e64e0d4 	lw	a0,-7980(s3)
64003e00:	8c87002c 	lw	a3,44(a0)
64003e04:	0d0004ce 	jal	64001338 <_entry_unload>
64003e08:	8ce40000 	lw	a0,0(a3)
64003e0c:	0d000374 	jal	64000dd0 <_content_init>
64003e10:	02402021 	move	a0,s2
64003e14:	0d000ede 	jal	64003b78 <_content_cd>
64003e18:	00002021 	move	a0,zero
64003e1c:	8e66e0d4 	lw	a2,-7980(s3)
64003e20:	00c02021 	move	a0,a2
64003e24:	0d00041c 	jal	64001070 <browser_widget_filelist_paint>
64003e28:	acd00000 	sw	s0,0(a2)
64003e2c:	12300020 	beq	s1,s0,64003eb0 <_bringup_content+0x120>
64003e30:	00002021 	move	a0,zero
64003e34:	8fbf0028 	lw	ra,40(sp)
64003e38:	8fb30024 	lw	s3,36(sp)
64003e3c:	8fb20020 	lw	s2,32(sp)
64003e40:	8fb1001c 	lw	s1,28(sp)
64003e44:	8fb00018 	lw	s0,24(sp)
64003e48:	03e00008 	jr	ra
64003e4c:	27bd0030 	addiu	sp,sp,48
64003e50:	5543ffe8 	bnel	t2,v1,64003df4 <_bringup_content+0x64>
64003e54:	24110001 	li	s1,1
64003e58:	1000ffe6 	b	64003df4 <_bringup_content+0x64>
64003e5c:	00000000 	nop
64003e60:	0d002981 	jal	6400a604 <fusion_get_config>
64003e64:	00000000 	nop
64003e68:	0d002984 	jal	6400a610 <fusion_set_effect>
64003e6c:	27a40010 	addiu	a0,sp,16
64003e70:	0d002978 	jal	6400a5e0 <fusion_set_first_frame>
64003e74:	00002021 	move	a0,zero
64003e78:	8e64e0d4 	lw	a0,-7980(s3)
64003e7c:	8c87002c 	lw	a3,44(a0)
64003e80:	0d0004ce 	jal	64001338 <_entry_unload>
64003e84:	8ce40000 	lw	a0,0(a3)
64003e88:	0d000374 	jal	64000dd0 <_content_init>
64003e8c:	02402021 	move	a0,s2
64003e90:	0d000ede 	jal	64003b78 <_content_cd>
64003e94:	00002021 	move	a0,zero
64003e98:	8e66e0d4 	lw	a2,-7980(s3)
64003e9c:	00c02021 	move	a0,a2
64003ea0:	0d00041c 	jal	64001070 <browser_widget_filelist_paint>
64003ea4:	acd00000 	sw	s0,0(a2)
64003ea8:	1630ffe2 	bne	s1,s0,64003e34 <_bringup_content+0xa4>
64003eac:	00002021 	move	a0,zero
64003eb0:	0d00297b 	jal	6400a5ec <fusion_set_last_frame>
64003eb4:	00000000 	nop
64003eb8:	0d00297e 	jal	6400a5f8 <fusion_display>
64003ebc:	00002021 	move	a0,zero
64003ec0:	8fbf0028 	lw	ra,40(sp)
64003ec4:	8fb30024 	lw	s3,36(sp)
64003ec8:	8fb20020 	lw	s2,32(sp)
64003ecc:	8fb1001c 	lw	s1,28(sp)
64003ed0:	8fb00018 	lw	s0,24(sp)
64003ed4:	03e00008 	jr	ra
64003ed8:	27bd0030 	addiu	sp,sp,48

64003edc <_bringup_entry>:
64003edc:	27bdffd0 	addiu	sp,sp,-48
64003ee0:	24050001 	li	a1,1
64003ee4:	27a60018 	addiu	a2,sp,24
64003ee8:	afb10024 	sw	s1,36(sp)
64003eec:	00808821 	move	s1,a0
64003ef0:	00002021 	move	a0,zero
64003ef4:	afbf0028 	sw	ra,40(sp)
64003ef8:	0d002981 	jal	6400a604 <fusion_get_config>
64003efc:	afb00020 	sw	s0,32(sp)
64003f00:	3c106401 	lui	s0,0x6401
64003f04:	0d002984 	jal	6400a610 <fusion_set_effect>
64003f08:	27a40018 	addiu	a0,sp,24
64003f0c:	8e04e0d4 	lw	a0,-7980(s0)
64003f10:	8c85002c 	lw	a1,44(a0)
64003f14:	0d000524 	jal	64001490 <_entry_data_init>
64003f18:	8ca40000 	lw	a0,0(a1)
64003f1c:	3c036401 	lui	v1,0x6401
64003f20:	8c62e014 	lw	v0,-8172(v1)
64003f24:	2464e014 	addiu	a0,v1,-8172
64003f28:	24030003 	li	v1,3
64003f2c:	10430004 	beq	v0,v1,64003f40 <_bringup_entry+0x64>
64003f30:	8e0de0d4 	lw	t5,-7980(s0)
64003f34:	8c860004 	lw	a2,4(a0)
64003f38:	10c3001b 	beq	a2,v1,64003fa8 <_bringup_entry+0xcc>
64003f3c:	00000000 	nop
64003f40:	8dac002c 	lw	t4,44(t5)
64003f44:	0d0004e9 	jal	640013a4 <_content_data_unload>
64003f48:	8d840004 	lw	a0,4(t4)
64003f4c:	8e0be0d4 	lw	t3,-7980(s0)
64003f50:	8d6a002c 	lw	t2,44(t3)
64003f54:	0d000342 	jal	64000d08 <_content_view_unload>
64003f58:	8d440004 	lw	a0,4(t2)
64003f5c:	8e09e0d4 	lw	t1,-7980(s0)
64003f60:	8d28002c 	lw	t0,44(t1)
64003f64:	0d000307 	jal	64000c1c <_entry_view_init>
64003f68:	8d040000 	lw	a0,0(t0)
64003f6c:	0d002978 	jal	6400a5e0 <fusion_set_first_frame>
64003f70:	00002021 	move	a0,zero
64003f74:	8e07e0d4 	lw	a3,-7980(s0)
64003f78:	00e02021 	move	a0,a3
64003f7c:	0d00041c 	jal	64001070 <browser_widget_filelist_paint>
64003f80:	ace00000 	sw	zero,0(a3)
64003f84:	0d00297b 	jal	6400a5ec <fusion_set_last_frame>
64003f88:	00002021 	move	a0,zero
64003f8c:	0d00297e 	jal	6400a5f8 <fusion_display>
64003f90:	00002021 	move	a0,zero
64003f94:	8fbf0028 	lw	ra,40(sp)
64003f98:	8fb10024 	lw	s1,36(sp)
64003f9c:	8fb00020 	lw	s0,32(sp)
64003fa0:	03e00008 	jr	ra
64003fa4:	27bd0030 	addiu	sp,sp,48
64003fa8:	12200018 	beqz	s1,6400400c <_bringup_entry+0x130>
64003fac:	24190001 	li	t9,1
64003fb0:	12390022 	beq	s1,t9,6400403c <_bringup_entry+0x160>
64003fb4:	00000000 	nop
64003fb8:	0d002ac1 	jal	6400ab04 <__errno>
64003fbc:	00000000 	nop
64003fc0:	0d002ab8 	jal	6400aae0 <getpid>
64003fc4:	00408821 	move	s1,v0
64003fc8:	8e250000 	lw	a1,0(s1)
64003fcc:	3c1f6401 	lui	ra,0x6401
64003fd0:	3c036401 	lui	v1,0x6401
64003fd4:	3c046401 	lui	a0,0x6401
64003fd8:	27f0c144 	addiu	s0,ra,-16060
64003fdc:	00403021 	move	a2,v0
64003fe0:	2484c800 	addiu	a0,a0,-14336
64003fe4:	240200da 	li	v0,218
64003fe8:	2467c74c 	addiu	a3,v1,-14516
64003fec:	afb00014 	sw	s0,20(sp)
64003ff0:	0d002fb9 	jal	6400bee4 <printf>
64003ff4:	afa20010 	sw	v0,16(sp)
64003ff8:	8fbf0028 	lw	ra,40(sp)
64003ffc:	8fb10024 	lw	s1,36(sp)
64004000:	8fb00020 	lw	s0,32(sp)
64004004:	03e00008 	jr	ra
64004008:	27bd0030 	addiu	sp,sp,48
6400400c:	8e18e0d4 	lw	t8,-7980(s0)
64004010:	8f11002c 	lw	s1,44(t8)
64004014:	0d0004e9 	jal	640013a4 <_content_data_unload>
64004018:	8e240004 	lw	a0,4(s1)
6400401c:	8e0fe0d4 	lw	t7,-7980(s0)
64004020:	8dee002c 	lw	t6,44(t7)
64004024:	0d000342 	jal	64000d08 <_content_view_unload>
64004028:	8dc40004 	lw	a0,4(t6)
6400402c:	0d000f64 	jal	64003d90 <_bringup_content>
64004030:	00002021 	move	a0,zero
64004034:	1000ffd8 	b	64003f98 <_bringup_entry+0xbc>
64004038:	8fbf0028 	lw	ra,40(sp)
6400403c:	0d0002fe 	jal	64000bf8 <browser_widget_filelist_exit>
64004040:	8e04e0d4 	lw	a0,-7980(s0)
64004044:	1000ffd4 	b	64003f98 <_bringup_entry+0xbc>
64004048:	8fbf0028 	lw	ra,40(sp)

6400404c <browser_widget_filelist_enter_copy_mode>:
6400404c:	3c066401 	lui	a2,0x6401
64004050:	27bdffe8 	addiu	sp,sp,-24
64004054:	8cc3e0d4 	lw	v1,-7980(a2)
64004058:	afbf0010 	sw	ra,16(sp)
6400405c:	8c64002c 	lw	a0,44(v1)
64004060:	24020002 	li	v0,2
64004064:	8c850004 	lw	a1,4(a0)
64004068:	0d00078c 	jal	64001e30 <_content_push>
6400406c:	aca200a4 	sw	v0,164(a1)
64004070:	8fbf0010 	lw	ra,16(sp)
64004074:	00002021 	move	a0,zero
64004078:	09000fb7 	j	64003edc <_bringup_entry>
6400407c:	27bd0018 	addiu	sp,sp,24

64004080 <browser_widget_filelist_enter_move_mode>:
64004080:	3c066401 	lui	a2,0x6401
64004084:	27bdffe8 	addiu	sp,sp,-24
64004088:	8cc3e0d4 	lw	v1,-7980(a2)
6400408c:	afbf0010 	sw	ra,16(sp)
64004090:	8c64002c 	lw	a0,44(v1)
64004094:	24020001 	li	v0,1
64004098:	8c850004 	lw	a1,4(a0)
6400409c:	0d00078c 	jal	64001e30 <_content_push>
640040a0:	aca200a4 	sw	v0,164(a1)
640040a4:	8fbf0010 	lw	ra,16(sp)
640040a8:	00002021 	move	a0,zero
640040ac:	09000fb7 	j	64003edc <_bringup_entry>
640040b0:	27bd0018 	addiu	sp,sp,24

640040b4 <browser_widget_filelist_proc_sys>:
640040b4:	27bdffd8 	addiu	sp,sp,-40
640040b8:	afb00010 	sw	s0,16(sp)
640040bc:	afbf0024 	sw	ra,36(sp)
640040c0:	afb40020 	sw	s4,32(sp)
640040c4:	afb3001c 	sw	s3,28(sp)
640040c8:	afb20018 	sw	s2,24(sp)
640040cc:	afb10014 	sw	s1,20(sp)
640040d0:	8ca50000 	lw	a1,0(a1)
640040d4:	240203ef 	li	v0,1007
640040d8:	10a2003a 	beq	a1,v0,640041c4 <browser_widget_filelist_proc_sys+0x110>
640040dc:	00808021 	move	s0,a0
640040e0:	2ca303f0 	sltiu	v1,a1,1008
640040e4:	1060000c 	beqz	v1,64004118 <browser_widget_filelist_proc_sys+0x64>
640040e8:	240603f0 	li	a2,1008
640040ec:	240403ed 	li	a0,1005
640040f0:	50a4004e 	beql	a1,a0,6400422c <browser_widget_filelist_proc_sys+0x178>
640040f4:	8e110000 	lw	s1,0(s0)
640040f8:	8fbf0024 	lw	ra,36(sp)
640040fc:	8fb40020 	lw	s4,32(sp)
64004100:	8fb3001c 	lw	s3,28(sp)
64004104:	8fb20018 	lw	s2,24(sp)
64004108:	8fb10014 	lw	s1,20(sp)
6400410c:	8fb00010 	lw	s0,16(sp)
64004110:	03e00008 	jr	ra
64004114:	27bd0028 	addiu	sp,sp,40
64004118:	10a60043 	beq	a1,a2,64004228 <browser_widget_filelist_proc_sys+0x174>
6400411c:	240703f2 	li	a3,1010
64004120:	14a7fff6 	bne	a1,a3,640040fc <browser_widget_filelist_proc_sys+0x48>
64004124:	8fbf0024 	lw	ra,36(sp)
64004128:	8c910000 	lw	s1,0(a0)
6400412c:	24060001 	li	a2,1
64004130:	56260028 	bnel	s1,a2,640041d4 <browser_widget_filelist_proc_sys+0x120>
64004134:	3c066401 	lui	a2,0x6401
64004138:	3c0c6401 	lui	t4,0x6401
6400413c:	8d8be024 	lw	t3,-8156(t4)
64004140:	3c0a6401 	lui	t2,0x6401
64004144:	000b4080 	sll	t0,t3,0x2
64004148:	2549e014 	addiu	t1,t2,-8172
6400414c:	01092821 	addu	a1,t0,t1
64004150:	8ca70000 	lw	a3,0(a1)
64004154:	24120002 	li	s2,2
64004158:	10f20062 	beq	a3,s2,640042e4 <browser_widget_filelist_proc_sys+0x230>
6400415c:	3c186401 	lui	t8,0x6401
64004160:	3c146401 	lui	s4,0x6401
64004164:	8e99e020 	lw	t9,-8160(s4)
64004168:	00197880 	sll	t7,t9,0x2
6400416c:	2713e028 	addiu	s3,t8,-8152
64004170:	01f37021 	addu	t6,t7,s3
64004174:	8dcd0000 	lw	t5,0(t6)
64004178:	55b2ffe1 	bnel	t5,s2,64004100 <browser_widget_filelist_proc_sys+0x4c>
6400417c:	8fb40020 	lw	s4,32(sp)
64004180:	8e020018 	lw	v0,24(s0)
64004184:	0040f809 	jalr	v0
64004188:	24050005 	li	a1,5
6400418c:	8e9fe020 	lw	ra,-8160(s4)
64004190:	001f8080 	sll	s0,ra,0x2
64004194:	02131821 	addu	v1,s0,s3
64004198:	8c640000 	lw	a0,0(v1)
6400419c:	1092004b 	beq	a0,s2,640042cc <browser_widget_filelist_proc_sys+0x218>
640041a0:	24120003 	li	s2,3
640041a4:	0d000fb7 	jal	64003edc <_bringup_entry>
640041a8:	00002021 	move	a0,zero
640041ac:	3c036401 	lui	v1,0x6401
640041b0:	8c73e0c8 	lw	s3,-7992(v1)
640041b4:	5271ffd0 	beql	s3,s1,640040f8 <browser_widget_filelist_proc_sys+0x44>
640041b8:	ac60e0c8 	sw	zero,-7992(v1)
640041bc:	1000ffcf 	b	640040fc <browser_widget_filelist_proc_sys+0x48>
640041c0:	8fbf0024 	lw	ra,36(sp)
640041c4:	8c910000 	lw	s1,0(a0)
640041c8:	24050001 	li	a1,1
640041cc:	12250025 	beq	s1,a1,64004264 <browser_widget_filelist_proc_sys+0x1b0>
640041d0:	3c066401 	lui	a2,0x6401
640041d4:	8cd1e020 	lw	s1,-8160(a2)
640041d8:	2403ffff 	li	v1,-1
640041dc:	52230016 	beql	s1,v1,64004238 <browser_widget_filelist_proc_sys+0x184>
640041e0:	8e05002c 	lw	a1,44(s0)
640041e4:	8e080018 	lw	t0,24(s0)
640041e8:	0100f809 	jalr	t0
640041ec:	24050005 	li	a1,5
640041f0:	8e07002c 	lw	a3,44(s0)
640041f4:	0d0004ce 	jal	64001338 <_entry_unload>
640041f8:	8ce40000 	lw	a0,0(a3)
640041fc:	0d000fb7 	jal	64003edc <_bringup_entry>
64004200:	00002021 	move	a0,zero
64004204:	02002021 	move	a0,s0
64004208:	8fbf0024 	lw	ra,36(sp)
6400420c:	8fb40020 	lw	s4,32(sp)
64004210:	8fb3001c 	lw	s3,28(sp)
64004214:	8fb20018 	lw	s2,24(sp)
64004218:	8fb10014 	lw	s1,20(sp)
6400421c:	8fb00010 	lw	s0,16(sp)
64004220:	0900041c 	j	64001070 <browser_widget_filelist_paint>
64004224:	27bd0028 	addiu	sp,sp,40
64004228:	8e110000 	lw	s1,0(s0)
6400422c:	1620ffb3 	bnez	s1,640040fc <browser_widget_filelist_proc_sys+0x48>
64004230:	8fbf0024 	lw	ra,36(sp)
64004234:	8e05002c 	lw	a1,44(s0)
64004238:	0d0005c1 	jal	64001704 <_entry_reload>
6400423c:	8ca40000 	lw	a0,0(a1)
64004240:	02002021 	move	a0,s0
64004244:	8fbf0024 	lw	ra,36(sp)
64004248:	8fb40020 	lw	s4,32(sp)
6400424c:	8fb3001c 	lw	s3,28(sp)
64004250:	8fb20018 	lw	s2,24(sp)
64004254:	8fb10014 	lw	s1,20(sp)
64004258:	8fb00010 	lw	s0,16(sp)
6400425c:	0900041c 	j	64001070 <browser_widget_filelist_paint>
64004260:	27bd0028 	addiu	sp,sp,40
64004264:	3c0e6401 	lui	t6,0x6401
64004268:	8dcde024 	lw	t5,-8156(t6)
6400426c:	3c0c6401 	lui	t4,0x6401
64004270:	000d5080 	sll	t2,t5,0x2
64004274:	258be014 	addiu	t3,t4,-8172
64004278:	014b4821 	addu	t1,t2,t3
6400427c:	8d280000 	lw	t0,0(t1)
64004280:	11110014 	beq	t0,s1,640042d4 <browser_widget_filelist_proc_sys+0x220>
64004284:	3c196401 	lui	t9,0x6401
64004288:	3c136401 	lui	s3,0x6401
6400428c:	8e72e020 	lw	s2,-8160(s3)
64004290:	0012c080 	sll	t8,s2,0x2
64004294:	2732e028 	addiu	s2,t9,-8152
64004298:	0312a021 	addu	s4,t8,s2
6400429c:	8e8f0000 	lw	t7,0(s4)
640042a0:	15f1ff96 	bne	t7,s1,640040fc <browser_widget_filelist_proc_sys+0x48>
640042a4:	8fbf0024 	lw	ra,36(sp)
640042a8:	8e030018 	lw	v1,24(s0)
640042ac:	0060f809 	jalr	v1
640042b0:	24050005 	li	a1,5
640042b4:	8e62e020 	lw	v0,-8160(s3)
640042b8:	0002f880 	sll	ra,v0,0x2
640042bc:	03f21821 	addu	v1,ra,s2
640042c0:	8c700000 	lw	s0,0(v1)
640042c4:	1611ffb7 	bne	s0,s1,640041a4 <browser_widget_filelist_proc_sys+0xf0>
640042c8:	24120003 	li	s2,3
640042cc:	1000ffb5 	b	640041a4 <browser_widget_filelist_proc_sys+0xf0>
640042d0:	ac720000 	sw	s2,0(v1)
640042d4:	3c136401 	lui	s3,0x6401
640042d8:	2672e028 	addiu	s2,s3,-8152
640042dc:	1000fff2 	b	640042a8 <browser_widget_filelist_proc_sys+0x1f4>
640042e0:	3c136401 	lui	s3,0x6401
640042e4:	3c146401 	lui	s4,0x6401
640042e8:	2693e028 	addiu	s3,s4,-8152
640042ec:	1000ffa4 	b	64004180 <browser_widget_filelist_proc_sys+0xcc>
640042f0:	3c146401 	lui	s4,0x6401

640042f4 <_entry_callback>:
640042f4:	27bdffe0 	addiu	sp,sp,-32
640042f8:	afb10014 	sw	s1,20(sp)
640042fc:	afb00010 	sw	s0,16(sp)
64004300:	afbf0018 	sw	ra,24(sp)
64004304:	8c84000c 	lw	a0,12(a0)
64004308:	00a08021 	move	s0,a1
6400430c:	0d002868 	jal	6400a1a0 <menu_get_cur_item>
64004310:	00808821 	move	s1,a0
64004314:	00401821 	move	v1,v0
64004318:	24020003 	li	v0,3
6400431c:	12020013 	beq	s0,v0,6400436c <_entry_callback+0x78>
64004320:	2e040004 	sltiu	a0,s0,4
64004324:	14800009 	bnez	a0,6400434c <_entry_callback+0x58>
64004328:	24050002 	li	a1,2
6400432c:	24030007 	li	v1,7
64004330:	12030015 	beq	s0,v1,64004388 <_entry_callback+0x94>
64004334:	3c076401 	lui	a3,0x6401
64004338:	8fbf0018 	lw	ra,24(sp)
6400433c:	8fb10014 	lw	s1,20(sp)
64004340:	8fb00010 	lw	s0,16(sp)
64004344:	03e00008 	jr	ra
64004348:	27bd0020 	addiu	sp,sp,32
6400434c:	1605fffb 	bne	s0,a1,6400433c <_entry_callback+0x48>
64004350:	8fbf0018 	lw	ra,24(sp)
64004354:	1060fff9 	beqz	v1,6400433c <_entry_callback+0x48>
64004358:	8fb00010 	lw	s0,16(sp)
6400435c:	8e240004 	lw	a0,4(s1)
64004360:	8fb10014 	lw	s1,20(sp)
64004364:	09000f64 	j	64003d90 <_bringup_content>
64004368:	27bd0020 	addiu	sp,sp,32
6400436c:	3c066401 	lui	a2,0x6401
64004370:	8cc4e0d4 	lw	a0,-7980(a2)
64004374:	8fbf0018 	lw	ra,24(sp)
64004378:	8fb10014 	lw	s1,20(sp)
6400437c:	8fb00010 	lw	s0,16(sp)
64004380:	090002fe 	j	64000bf8 <browser_widget_filelist_exit>
64004384:	27bd0020 	addiu	sp,sp,32
64004388:	8ce4e0d4 	lw	a0,-7980(a3)
6400438c:	8fbf0018 	lw	ra,24(sp)
64004390:	8c990018 	lw	t9,24(a0)
64004394:	8fb10014 	lw	s1,20(sp)
64004398:	8fb00010 	lw	s0,16(sp)
6400439c:	24050003 	li	a1,3
640043a0:	03200008 	jr	t9
640043a4:	27bd0020 	addiu	sp,sp,32

640043a8 <browser_widget_filelist_show_no_matching_items>:
640043a8:	3c0b6401 	lui	t3,0x6401
640043ac:	27bdffd8 	addiu	sp,sp,-40
640043b0:	8d6ae0d4 	lw	t2,-7980(t3)
640043b4:	afbf0020 	sw	ra,32(sp)
640043b8:	8d44002c 	lw	a0,44(t2)
640043bc:	24090004 	li	t1,4
640043c0:	8c880004 	lw	t0,4(a0)
640043c4:	afa90010 	sw	t1,16(sp)
640043c8:	8d070098 	lw	a3,152(t0)
640043cc:	27a40010 	addiu	a0,sp,16
640043d0:	90e6001e 	lbu	a2,30(a3)
640043d4:	90e5001d 	lbu	a1,29(a3)
640043d8:	00061a00 	sll	v1,a2,0x8
640043dc:	00651025 	or	v0,v1,a1
640043e0:	0d00283e 	jal	6400a0f8 <dialog_modal>
640043e4:	a7a20014 	sh	v0,20(sp)
640043e8:	8fbf0020 	lw	ra,32(sp)
640043ec:	03e00008 	jr	ra
640043f0:	27bd0028 	addiu	sp,sp,40

640043f4 <_show_nofile>:
640043f4:	27bdffd8 	addiu	sp,sp,-40
640043f8:	afb00020 	sw	s0,32(sp)
640043fc:	afbf0024 	sw	ra,36(sp)
64004400:	3c106401 	lui	s0,0x6401
64004404:	8e02e0f8 	lw	v0,-7944(s0)
64004408:	24060001 	li	a2,1
6400440c:	50460014 	beql	v0,a2,64004460 <_show_nofile+0x6c>
64004410:	8fbf0024 	lw	ra,36(sp)
64004414:	3c046401 	lui	a0,0x6401
64004418:	8c83e0f4 	lw	v1,-7948(a0)
6400441c:	1066000f 	beq	v1,a2,6400445c <_show_nofile+0x68>
64004420:	3c086401 	lui	t0,0x6401
64004424:	8d07e0d4 	lw	a3,-7980(t0)
64004428:	8ce5002c 	lw	a1,44(a3)
6400442c:	8ca30004 	lw	v1,4(a1)
64004430:	1060000b 	beqz	v1,64004460 <_show_nofile+0x6c>
64004434:	8fbf0024 	lw	ra,36(sp)
64004438:	8c620004 	lw	v0,4(v1)
6400443c:	10400008 	beqz	v0,64004460 <_show_nofile+0x6c>
64004440:	00000000 	nop
64004444:	8c42000c 	lw	v0,12(v0)
64004448:	50400006 	beqzl	v0,64004464 <_show_nofile+0x70>
6400444c:	8fb00020 	lw	s0,32(sp)
64004450:	8c490008 	lw	t1,8(v0)
64004454:	11200005 	beqz	t1,6400446c <_show_nofile+0x78>
64004458:	27a40010 	addiu	a0,sp,16
6400445c:	8fbf0024 	lw	ra,36(sp)
64004460:	8fb00020 	lw	s0,32(sp)
64004464:	03e00008 	jr	ra
64004468:	27bd0028 	addiu	sp,sp,40
6400446c:	8c6e0094 	lw	t6,148(v1)
64004470:	240f0004 	li	t7,4
64004474:	afaf0010 	sw	t7,16(sp)
64004478:	91cd001e 	lbu	t5,30(t6)
6400447c:	91cc001d 	lbu	t4,29(t6)
64004480:	000d5a00 	sll	t3,t5,0x8
64004484:	016c5025 	or	t2,t3,t4
64004488:	a7aa0014 	sh	t2,20(sp)
6400448c:	0d00283e 	jal	6400a0f8 <dialog_modal>
64004490:	ae06e0f8 	sw	a2,-7944(s0)
64004494:	ae00e0f8 	sw	zero,-7944(s0)
64004498:	8fbf0024 	lw	ra,36(sp)
6400449c:	8fb00020 	lw	s0,32(sp)
640044a0:	03e00008 	jr	ra
640044a4:	27bd0028 	addiu	sp,sp,40

640044a8 <_show_nodisk>:
640044a8:	27bdffd0 	addiu	sp,sp,-48
640044ac:	afb10024 	sw	s1,36(sp)
640044b0:	3c116401 	lui	s1,0x6401
640044b4:	8e22e0f4 	lw	v0,-7948(s1)
640044b8:	afb00020 	sw	s0,32(sp)
640044bc:	24100001 	li	s0,1
640044c0:	10500011 	beq	v0,s0,64004508 <_show_nodisk+0x60>
640044c4:	afbf0028 	sw	ra,40(sp)
640044c8:	3c046401 	lui	a0,0x6401
640044cc:	8c83e0f8 	lw	v1,-7944(a0)
640044d0:	1070000e 	beq	v1,s0,6400450c <_show_nodisk+0x64>
640044d4:	8fbf0028 	lw	ra,40(sp)
640044d8:	0d002945 	jal	6400a514 <app_running_list_get_this_app_info>
640044dc:	00000000 	nop
640044e0:	10400005 	beqz	v0,640044f8 <_show_nodisk+0x50>
640044e4:	3c086401 	lui	t0,0x6401
640044e8:	8c450068 	lw	a1,104(v0)
640044ec:	14a00007 	bnez	a1,6400450c <_show_nodisk+0x64>
640044f0:	8fbf0028 	lw	ra,40(sp)
640044f4:	3c086401 	lui	t0,0x6401
640044f8:	8d07e014 	lw	a3,-8172(t0)
640044fc:	24060003 	li	a2,3
64004500:	10e60006 	beq	a3,a2,6400451c <_show_nodisk+0x74>
64004504:	27a40010 	addiu	a0,sp,16
64004508:	8fbf0028 	lw	ra,40(sp)
6400450c:	8fb10024 	lw	s1,36(sp)
64004510:	8fb00020 	lw	s0,32(sp)
64004514:	03e00008 	jr	ra
64004518:	27bd0030 	addiu	sp,sp,48
6400451c:	3c1f6401 	lui	ra,0x6401
64004520:	8ff8e0d4 	lw	t8,-7980(ra)
64004524:	24190004 	li	t9,4
64004528:	8f0f002c 	lw	t7,44(t8)
6400452c:	afb90010 	sw	t9,16(sp)
64004530:	8dee0000 	lw	t6,0(t7)
64004534:	8dcd001c 	lw	t5,28(t6)
64004538:	91ac001e 	lbu	t4,30(t5)
6400453c:	91ab001d 	lbu	t3,29(t5)
64004540:	000c5200 	sll	t2,t4,0x8
64004544:	014b4825 	or	t1,t2,t3
64004548:	a7a90014 	sh	t1,20(sp)
6400454c:	0d00283e 	jal	6400a0f8 <dialog_modal>
64004550:	ae30e0f4 	sw	s0,-7948(s1)
64004554:	1000ffec 	b	64004508 <_show_nodisk+0x60>
64004558:	ae20e0f4 	sw	zero,-7948(s1)

6400455c <_locate_highlight_item>:
6400455c:	27bdffd8 	addiu	sp,sp,-40
64004560:	afb20020 	sw	s2,32(sp)
64004564:	afb00018 	sw	s0,24(sp)
64004568:	afbf0024 	sw	ra,36(sp)
6400456c:	afb1001c 	sw	s1,28(sp)
64004570:	3c126401 	lui	s2,0x6401
64004574:	8e47e0d4 	lw	a3,-7980(s2)
64004578:	00802821 	move	a1,a0
6400457c:	8ce3002c 	lw	v1,44(a3)
64004580:	8c660004 	lw	a2,4(v1)
64004584:	8cc40010 	lw	a0,16(a2)
64004588:	0d002aa3 	jal	6400aa8c <fsel_getidbyname>
6400458c:	8cd100b0 	lw	s1,176(a2)
64004590:	8e230020 	lw	v1,32(s1)
64004594:	00408021 	move	s0,v0
64004598:	8c650008 	lw	a1,8(v1)
6400459c:	00452023 	subu	a0,v0,a1
640045a0:	00a2102a 	slt	v0,a1,v0
640045a4:	14400012 	bnez	v0,640045f0 <_locate_highlight_item+0x94>
640045a8:	00000000 	nop
640045ac:	1a000025 	blez	s0,64004644 <_locate_highlight_item+0xe8>
640045b0:	00000000 	nop
640045b4:	0d0006bb 	jal	64001aec <_content_update_all>
640045b8:	ac60000c 	sw	zero,12(v1)
640045bc:	8e42e0d4 	lw	v0,-7980(s2)
640045c0:	8e2c0020 	lw	t4,32(s1)
640045c4:	8c5f002c 	lw	ra,44(v0)
640045c8:	260dffff 	addiu	t5,s0,-1
640045cc:	8ff20004 	lw	s2,4(ra)
640045d0:	8fb1001c 	lw	s1,28(sp)
640045d4:	8e440004 	lw	a0,4(s2)
640045d8:	8fbf0024 	lw	ra,36(sp)
640045dc:	8fb20020 	lw	s2,32(sp)
640045e0:	8fb00018 	lw	s0,24(sp)
640045e4:	ad8d0004 	sw	t5,4(t4)
640045e8:	09002889 	j	6400a224 <menuview_paint>
640045ec:	27bd0028 	addiu	sp,sp,40
640045f0:	0d0006bb 	jal	64001aec <_content_update_all>
640045f4:	ac64000c 	sw	a0,12(v1)
640045f8:	8e4be0d4 	lw	t3,-7980(s2)
640045fc:	8e250020 	lw	a1,32(s1)
64004600:	8d64002c 	lw	a0,44(t3)
64004604:	8caa0008 	lw	t2,8(a1)
64004608:	8c890004 	lw	t1,4(a0)
6400460c:	2548ffff 	addiu	t0,t2,-1
64004610:	8d240004 	lw	a0,4(t1)
64004614:	0d002898 	jal	6400a260 <menuview_set_menu>
64004618:	aca80004 	sw	t0,4(a1)
6400461c:	8e42e0d4 	lw	v0,-7980(s2)
64004620:	8fb1001c 	lw	s1,28(sp)
64004624:	8c5f002c 	lw	ra,44(v0)
64004628:	8fb00018 	lw	s0,24(sp)
6400462c:	8ff20004 	lw	s2,4(ra)
64004630:	8fbf0024 	lw	ra,36(sp)
64004634:	8e440004 	lw	a0,4(s2)
64004638:	8fb20020 	lw	s2,32(sp)
6400463c:	09002889 	j	6400a224 <menuview_paint>
64004640:	27bd0028 	addiu	sp,sp,40
64004644:	0d0006bb 	jal	64001aec <_content_update_all>
64004648:	ac60000c 	sw	zero,12(v1)
6400464c:	8e390020 	lw	t9,32(s1)
64004650:	3c116401 	lui	s1,0x6401
64004654:	0d002ac1 	jal	6400ab04 <__errno>
64004658:	af200004 	sw	zero,4(t9)
6400465c:	0d002ab8 	jal	6400aae0 <getpid>
64004660:	00408021 	move	s0,v0
64004664:	8e050000 	lw	a1,0(s0)
64004668:	3c186401 	lui	t8,0x6401
6400466c:	3c0f6401 	lui	t7,0x6401
64004670:	2704c800 	addiu	a0,t8,-14336
64004674:	2627c74c 	addiu	a3,s1,-14516
64004678:	24100c43 	li	s0,3139
6400467c:	25eec154 	addiu	t6,t7,-16044
64004680:	00403021 	move	a2,v0
64004684:	afb00010 	sw	s0,16(sp)
64004688:	0d002fb9 	jal	6400bee4 <printf>
6400468c:	afae0014 	sw	t6,20(sp)
64004690:	8e42e0d4 	lw	v0,-7980(s2)
64004694:	8fb1001c 	lw	s1,28(sp)
64004698:	8c5f002c 	lw	ra,44(v0)
6400469c:	8fb00018 	lw	s0,24(sp)
640046a0:	8ff20004 	lw	s2,4(ra)
640046a4:	8fbf0024 	lw	ra,36(sp)
640046a8:	8e440004 	lw	a0,4(s2)
640046ac:	8fb20020 	lw	s2,32(sp)
640046b0:	09002889 	j	6400a224 <menuview_paint>
640046b4:	27bd0028 	addiu	sp,sp,40

640046b8 <_content_callback>:
640046b8:	27bdf790 	addiu	sp,sp,-2160
640046bc:	afb40868 	sw	s4,2152(sp)
640046c0:	afb30864 	sw	s3,2148(sp)
640046c4:	afb20860 	sw	s2,2144(sp)
640046c8:	afb00858 	sw	s0,2136(sp)
640046cc:	afbf086c 	sw	ra,2156(sp)
640046d0:	afb1085c 	sw	s1,2140(sp)
640046d4:	3c146401 	lui	s4,0x6401
640046d8:	8e86e0d4 	lw	a2,-7980(s4)
640046dc:	8c84000c 	lw	a0,12(a0)
640046e0:	8cc3002c 	lw	v1,44(a2)
640046e4:	00a08021 	move	s0,a1
640046e8:	8c710004 	lw	s1,4(v1)
640046ec:	0d002868 	jal	6400a1a0 <menu_get_cur_item>
640046f0:	00809021 	move	s2,a0
640046f4:	00409821 	move	s3,v0
640046f8:	2e02000a 	sltiu	v0,s0,10
640046fc:	1040001a 	beqz	v0,64004768 <_content_callback+0xb0>
64004700:	8fbf086c 	lw	ra,2156(sp)
64004704:	3c096401 	lui	t1,0x6401
64004708:	00103880 	sll	a3,s0,0x2
6400470c:	2528c16c 	addiu	t0,t1,-16020
64004710:	00e82821 	addu	a1,a3,t0
64004714:	8ca40000 	lw	a0,0(a1)
64004718:	00800008 	jr	a0
6400471c:	00000000 	nop
64004720:	8e2a009c 	lw	t2,156(s1)
64004724:	24100001 	li	s0,1
64004728:	1150012e 	beq	t2,s0,64004be4 <_content_callback+0x52c>
6400472c:	00000000 	nop
64004730:	1260000d 	beqz	s3,64004768 <_content_callback+0xb0>
64004734:	8fbf086c 	lw	ra,2156(sp)
64004738:	8e710014 	lw	s1,20(s3)
6400473c:	123001a0 	beq	s1,s0,64004dc0 <_content_callback+0x708>
64004740:	8e84e0d4 	lw	a0,-7980(s4)
64004744:	8c980024 	lw	t8,36(a0)
64004748:	570001ea 	bnezl	t8,64004ef4 <_content_callback+0x83c>
6400474c:	8c89002c 	lw	t1,44(a0)
64004750:	8e6a001c 	lw	t2,28(s3)
64004754:	8c930018 	lw	s3,24(a0)
64004758:	ac8a0020 	sw	t2,32(a0)
6400475c:	0260f809 	jalr	s3
64004760:	00002821 	move	a1,zero
64004764:	8fbf086c 	lw	ra,2156(sp)
64004768:	8fb40868 	lw	s4,2152(sp)
6400476c:	8fb30864 	lw	s3,2148(sp)
64004770:	8fb20860 	lw	s2,2144(sp)
64004774:	8fb1085c 	lw	s1,2140(sp)
64004778:	8fb00858 	lw	s0,2136(sp)
6400477c:	03e00008 	jr	ra
64004780:	27bd0870 	addiu	sp,sp,2160
64004784:	1260fff7 	beqz	s3,64004764 <_content_callback+0xac>
64004788:	8e84e0d4 	lw	a0,-7980(s4)
6400478c:	8c880018 	lw	t0,24(a0)
64004790:	0100f809 	jalr	t0
64004794:	24050004 	li	a1,4
64004798:	1000fff3 	b	64004768 <_content_callback+0xb0>
6400479c:	8fbf086c 	lw	ra,2156(sp)
640047a0:	8e2b009c 	lw	t3,156(s1)
640047a4:	24040001 	li	a0,1
640047a8:	116401ce 	beq	t3,a0,64004ee4 <_content_callback+0x82c>
640047ac:	8e84e0d4 	lw	a0,-7980(s4)
640047b0:	8c850024 	lw	a1,36(a0)
640047b4:	14a000f9 	bnez	a1,64004b9c <_content_callback+0x4e4>
640047b8:	3c0d6401 	lui	t5,0x6401
640047bc:	8c92002c 	lw	s2,44(a0)
640047c0:	8c8f0024 	lw	t7,36(a0)
640047c4:	8e510004 	lw	s1,4(s2)
640047c8:	11e00005 	beqz	t7,640047e0 <_content_callback+0x128>
640047cc:	8e3000b0 	lw	s0,176(s1)
640047d0:	3c196401 	lui	t9,0x6401
640047d4:	8f38e0d8 	lw	t8,-7976(t9)
640047d8:	130001dc 	beqz	t8,64004f4c <_content_callback+0x894>
640047dc:	3c1f6401 	lui	ra,0x6401
640047e0:	8e020024 	lw	v0,36(s0)
640047e4:	50400162 	beqzl	v0,64004d70 <_content_callback+0x6b8>
640047e8:	8e2400a8 	lw	a0,168(s1)
640047ec:	8e040020 	lw	a0,32(s0)
640047f0:	1480017e 	bnez	a0,64004dec <_content_callback+0x734>
640047f4:	00000000 	nop
640047f8:	8e040000 	lw	a0,0(s0)
640047fc:	14800177 	bnez	a0,64004ddc <_content_callback+0x724>
64004800:	00000000 	nop
64004804:	8e080024 	lw	t0,36(s0)
64004808:	02002021 	move	a0,s0
6400480c:	ae2800b0 	sw	t0,176(s1)
64004810:	0d002fbf 	jal	6400befc <free>
64004814:	ad000028 	sw	zero,40(t0)
64004818:	8e2700b0 	lw	a3,176(s1)
6400481c:	3c066401 	lui	a2,0x6401
64004820:	8ce50000 	lw	a1,0(a3)
64004824:	0d002dc5 	jal	6400b714 <strcpy>
64004828:	24c4e104 	addiu	a0,a2,-7932
6400482c:	8e2300b0 	lw	v1,176(s1)
64004830:	8e240004 	lw	a0,4(s1)
64004834:	8c650020 	lw	a1,32(v1)
64004838:	0d002898 	jal	6400a260 <menuview_set_menu>
6400483c:	3c106401 	lui	s0,0x6401
64004840:	8e240010 	lw	a0,16(s1)
64004844:	0d002a9d 	jal	6400aa74 <fsel_cd>
64004848:	2605c9dc 	addiu	a1,s0,-13860
6400484c:	24030001 	li	v1,1
64004850:	24110001 	li	s1,1
64004854:	1471ffc4 	bne	v1,s1,64004768 <_content_callback+0xb0>
64004858:	8fbf086c 	lw	ra,2156(sp)
6400485c:	3c106401 	lui	s0,0x6401
64004860:	8e0ae0c8 	lw	t2,-7992(s0)
64004864:	11430128 	beq	t2,v1,64004d08 <_content_callback+0x650>
64004868:	3c0b6401 	lui	t3,0x6401
6400486c:	8e85e0d4 	lw	a1,-7980(s4)
64004870:	00a02021 	move	a0,a1
64004874:	0d00041c 	jal	64001070 <browser_widget_filelist_paint>
64004878:	00000000 	nop
6400487c:	1000ffba 	b	64004768 <_content_callback+0xb0>
64004880:	8fbf086c 	lw	ra,2156(sp)
64004884:	8e92e0d4 	lw	s2,-7980(s4)
64004888:	8e4f002c 	lw	t7,44(s2)
6400488c:	8df20004 	lw	s2,4(t7)
64004890:	8e5100b0 	lw	s1,176(s2)
64004894:	8e250018 	lw	a1,24(s1)
64004898:	10a00011 	beqz	a1,640048e0 <_content_callback+0x228>
6400489c:	8e89e0d4 	lw	t1,-7980(s4)
640048a0:	8e240020 	lw	a0,32(s1)
640048a4:	8c990008 	lw	t9,8(a0)
640048a8:	0d00286b 	jal	6400a1ac <menu_get_item>
640048ac:	2725ffff 	addiu	a1,t9,-1
640048b0:	0d000488 	jal	64001220 <_clear_menuitem>
640048b4:	00402021 	move	a0,v0
640048b8:	0d002877 	jal	6400a1dc <menu_remove_last_item>
640048bc:	8e240020 	lw	a0,32(s1)
640048c0:	8e260014 	lw	a2,20(s1)
640048c4:	28d80002 	slti	t8,a2,2
640048c8:	5300014e 	beqzl	t8,64004e04 <_content_callback+0x74c>
640048cc:	8e440010 	lw	a0,16(s2)
640048d0:	8e230018 	lw	v1,24(s1)
640048d4:	2470ffff 	addiu	s0,v1,-1
640048d8:	ae300018 	sw	s0,24(s1)
640048dc:	8e89e0d4 	lw	t1,-7980(s4)
640048e0:	24070001 	li	a3,1
640048e4:	8d31002c 	lw	s1,44(t1)
640048e8:	27a50418 	addiu	a1,sp,1048
640048ec:	8e300004 	lw	s0,4(s1)
640048f0:	27b20820 	addiu	s2,sp,2080
640048f4:	8e1100b0 	lw	s1,176(s0)
640048f8:	8e040010 	lw	a0,16(s0)
640048fc:	8e280008 	lw	t0,8(s1)
64004900:	afa00010 	sw	zero,16(sp)
64004904:	0d002a9a 	jal	6400aa68 <fsel_listdir>
64004908:	2506ffff 	addiu	a2,t0,-1
6400490c:	00002821 	move	a1,zero
64004910:	24060034 	li	a2,52
64004914:	0d002f28 	jal	6400bca0 <memset>
64004918:	02402021 	move	a0,s2
6400491c:	0d002dd0 	jal	6400b740 <strdup>
64004920:	27a4041c 	addiu	a0,sp,1052
64004924:	8e05009c 	lw	a1,156(s0)
64004928:	24060001 	li	a2,1
6400492c:	10a600d0 	beq	a1,a2,64004c70 <_content_callback+0x5b8>
64004930:	afa2083c 	sw	v0,2108(sp)
64004934:	8e030054 	lw	v1,84(s0)
64004938:	8e050014 	lw	a1,20(s0)
6400493c:	90620013 	lbu	v0,19(v1)
64004940:	90700012 	lbu	s0,18(v1)
64004944:	0002fa00 	sll	ra,v0,0x8
64004948:	03f0c825 	or	t9,ra,s0
6400494c:	afb90824 	sw	t9,2084(sp)
64004950:	90b80013 	lbu	t8,19(a1)
64004954:	90af0012 	lbu	t7,18(a1)
64004958:	8e240020 	lw	a0,32(s1)
6400495c:	00182a00 	sll	a1,t8,0x8
64004960:	00af7025 	or	t6,a1,t7
64004964:	24130001 	li	s3,1
64004968:	02402821 	move	a1,s2
6400496c:	afae0820 	sw	t6,2080(sp)
64004970:	0d00286e 	jal	6400a1b8 <menu_prepend_item>
64004974:	afb30834 	sw	s3,2100(sp)
64004978:	8e23000c 	lw	v1,12(s1)
6400497c:	8e2d001c 	lw	t5,28(s1)
64004980:	006d602a 	slt	t4,v1,t5
64004984:	118000ee 	beqz	t4,64004d40 <_content_callback+0x688>
64004988:	24720001 	addiu	s2,v1,1
6400498c:	8e280008 	lw	t0,8(s1)
64004990:	2506ffff 	addiu	a2,t0,-1
64004994:	ae32000c 	sw	s2,12(s1)
64004998:	1000ff72 	b	64004764 <_content_callback+0xac>
6400499c:	ae260008 	sw	a2,8(s1)
640049a0:	8e91e0d4 	lw	s1,-7980(s4)
640049a4:	8e27002c 	lw	a3,44(s1)
640049a8:	8cf10004 	lw	s1,4(a3)
640049ac:	8e3000b0 	lw	s0,176(s1)
640049b0:	8e09000c 	lw	t1,12(s0)
640049b4:	11200046 	beqz	t1,64004ad0 <_content_callback+0x418>
640049b8:	8e8fe0d4 	lw	t7,-7980(s4)
640049bc:	8e040020 	lw	a0,32(s0)
640049c0:	0d00286b 	jal	6400a1ac <menu_get_item>
640049c4:	00002821 	move	a1,zero
640049c8:	0d000488 	jal	64001220 <_clear_menuitem>
640049cc:	00402021 	move	a0,v0
640049d0:	0d002874 	jal	6400a1d0 <menu_remove_first_item>
640049d4:	8e040020 	lw	a0,32(s0)
640049d8:	8e0c0004 	lw	t4,4(s0)
640049dc:	8e060008 	lw	a2,8(s0)
640049e0:	8e02000c 	lw	v0,12(s0)
640049e4:	01862023 	subu	a0,t4,a2
640049e8:	00825823 	subu	t3,a0,v0
640049ec:	256a0001 	addiu	t2,t3,1
640049f0:	19400032 	blez	t2,64004abc <_content_callback+0x404>
640049f4:	24070001 	li	a3,1
640049f8:	8e240010 	lw	a0,16(s1)
640049fc:	00c23021 	addu	a2,a2,v0
64004a00:	27a50418 	addiu	a1,sp,1048
64004a04:	27b20820 	addiu	s2,sp,2080
64004a08:	0d002a9a 	jal	6400aa68 <fsel_listdir>
64004a0c:	afa00010 	sw	zero,16(sp)
64004a10:	00002821 	move	a1,zero
64004a14:	02402021 	move	a0,s2
64004a18:	0d002f28 	jal	6400bca0 <memset>
64004a1c:	24060034 	li	a2,52
64004a20:	0d002dd0 	jal	6400b740 <strdup>
64004a24:	27a4041c 	addiu	a0,sp,1052
64004a28:	8e25009c 	lw	a1,156(s1)
64004a2c:	24140001 	li	s4,1
64004a30:	10b400a9 	beq	a1,s4,64004cd8 <_content_callback+0x620>
64004a34:	afa2083c 	sw	v0,2108(sp)
64004a38:	8e230054 	lw	v1,84(s1)
64004a3c:	8e250014 	lw	a1,20(s1)
64004a40:	906b0013 	lbu	t3,19(v1)
64004a44:	906a0012 	lbu	t2,18(v1)
64004a48:	000b8a00 	sll	s1,t3,0x8
64004a4c:	022a3825 	or	a3,s1,t2
64004a50:	afa70824 	sw	a3,2084(sp)
64004a54:	90a90013 	lbu	t1,19(a1)
64004a58:	90a80012 	lbu	t0,18(a1)
64004a5c:	00093200 	sll	a2,t1,0x8
64004a60:	8e040020 	lw	a0,32(s0)
64004a64:	02402821 	move	a1,s2
64004a68:	00c81825 	or	v1,a2,t0
64004a6c:	24120001 	li	s2,1
64004a70:	afa30820 	sw	v1,2080(sp)
64004a74:	0d002871 	jal	6400a1c4 <menu_append_item>
64004a78:	afb20834 	sw	s2,2100(sp)
64004a7c:	8e020008 	lw	v0,8(s0)
64004a80:	24450001 	addiu	a1,v0,1
64004a84:	1000ff37 	b	64004764 <_content_callback+0xac>
64004a88:	ae050008 	sw	a1,8(s0)
64004a8c:	0d0006bb 	jal	64001aec <_content_update_all>
64004a90:	00000000 	nop
64004a94:	1000ff34 	b	64004768 <_content_callback+0xb0>
64004a98:	8fbf086c 	lw	ra,2156(sp)
64004a9c:	1260004a 	beqz	s3,64004bc8 <_content_callback+0x510>
64004aa0:	8e84e0d4 	lw	a0,-7980(s4)
64004aa4:	24050003 	li	a1,3
64004aa8:	8c880018 	lw	t0,24(a0)
64004aac:	0100f809 	jalr	t0
64004ab0:	00000000 	nop
64004ab4:	1000ff2c 	b	64004768 <_content_callback+0xb0>
64004ab8:	8fbf086c 	lw	ra,2156(sp)
64004abc:	24c40001 	addiu	a0,a2,1
64004ac0:	244cffff 	addiu	t4,v0,-1
64004ac4:	ae0c000c 	sw	t4,12(s0)
64004ac8:	ae040008 	sw	a0,8(s0)
64004acc:	8e8fe0d4 	lw	t7,-7980(s4)
64004ad0:	24070001 	li	a3,1
64004ad4:	8df3002c 	lw	s3,44(t7)
64004ad8:	27a50418 	addiu	a1,sp,1048
64004adc:	8e720004 	lw	s2,4(s3)
64004ae0:	27b30820 	addiu	s3,sp,2080
64004ae4:	8e5100b0 	lw	s1,176(s2)
64004ae8:	8e440010 	lw	a0,16(s2)
64004aec:	8e2e0014 	lw	t6,20(s1)
64004af0:	8e2d0018 	lw	t5,24(s1)
64004af4:	27b0041c 	addiu	s0,sp,1052
64004af8:	01cd3021 	addu	a2,t6,t5
64004afc:	0d002a95 	jal	6400aa54 <fsel_listfile>
64004b00:	afa00010 	sw	zero,16(sp)
64004b04:	24060034 	li	a2,52
64004b08:	00002821 	move	a1,zero
64004b0c:	0d002f28 	jal	6400bca0 <memset>
64004b10:	02602021 	move	a0,s3
64004b14:	0d002dd0 	jal	6400b740 <strdup>
64004b18:	02002021 	move	a0,s0
64004b1c:	02002021 	move	a0,s0
64004b20:	0d0027b4 	jal	64009ed0 <find_file_type>
64004b24:	afa2083c 	sw	v0,2108(sp)
64004b28:	8e54009c 	lw	s4,156(s2)
64004b2c:	24100001 	li	s0,1
64004b30:	12900059 	beq	s4,s0,64004c98 <_content_callback+0x5e0>
64004b34:	00403021 	move	a2,v0
64004b38:	00062080 	sll	a0,a2,0x2
64004b3c:	00925821 	addu	t3,a0,s2
64004b40:	8d640054 	lw	a0,84(t3)
64004b44:	8d650014 	lw	a1,20(t3)
64004b48:	909f0013 	lbu	ra,19(a0)
64004b4c:	90990012 	lbu	t9,18(a0)
64004b50:	001fc200 	sll	t8,ra,0x8
64004b54:	03197825 	or	t7,t8,t9
64004b58:	afaf0824 	sw	t7,2084(sp)
64004b5c:	90ae0013 	lbu	t6,19(a1)
64004b60:	90ad0012 	lbu	t5,18(a1)
64004b64:	000e8200 	sll	s0,t6,0x8
64004b68:	8e240020 	lw	a0,32(s1)
64004b6c:	020da025 	or	s4,s0,t5
64004b70:	02602821 	move	a1,s3
64004b74:	afb40820 	sw	s4,2080(sp)
64004b78:	0d002871 	jal	6400a1c4 <menu_append_item>
64004b7c:	afa00834 	sw	zero,2100(sp)
64004b80:	8e230018 	lw	v1,24(s1)
64004b84:	8e2c001c 	lw	t4,28(s1)
64004b88:	006c902a 	slt	s2,v1,t4
64004b8c:	12400081 	beqz	s2,64004d94 <_content_callback+0x6dc>
64004b90:	24730001 	addiu	s3,v1,1
64004b94:	1000fef3 	b	64004764 <_content_callback+0xac>
64004b98:	ae330018 	sw	s3,24(s1)
64004b9c:	8dace0d8 	lw	t4,-7976(t5)
64004ba0:	5580ff07 	bnezl	t4,640047c0 <_content_callback+0x108>
64004ba4:	8c92002c 	lw	s2,44(a0)
64004ba8:	3c0e6401 	lui	t6,0x6401
64004bac:	0d000e65 	jal	64003994 <browser_widget_filelist_enter_search_mode>
64004bb0:	25c4c140 	addiu	a0,t6,-16064
64004bb4:	8e84e0d4 	lw	a0,-7980(s4)
64004bb8:	0d00041c 	jal	64001070 <browser_widget_filelist_paint>
64004bbc:	00000000 	nop
64004bc0:	1000fee9 	b	64004768 <_content_callback+0xb0>
64004bc4:	8fbf086c 	lw	ra,2156(sp)
64004bc8:	3c026401 	lui	v0,0x6401
64004bcc:	8c51e0d8 	lw	s1,-7976(v0)
64004bd0:	5220fee5 	beqzl	s1,64004768 <_content_callback+0xb0>
64004bd4:	8fbf086c 	lw	ra,2156(sp)
64004bd8:	8e84e0d4 	lw	a0,-7980(s4)
64004bdc:	1000ffb2 	b	64004aa8 <_content_callback+0x3f0>
64004be0:	24050003 	li	a1,3
64004be4:	1260fee0 	beqz	s3,64004768 <_content_callback+0xb0>
64004be8:	8fbf086c 	lw	ra,2156(sp)
64004bec:	0d0027b4 	jal	64009ed0 <find_file_type>
64004bf0:	8e64001c 	lw	a0,28(s3)
64004bf4:	8e540004 	lw	s4,4(s2)
64004bf8:	8e4f000c 	lw	t7,12(s2)
64004bfc:	8e2d00a0 	lw	t5,160(s1)
64004c00:	01f47021 	addu	t6,t7,s4
64004c04:	000e6080 	sll	t4,t6,0x2
64004c08:	00402821 	move	a1,v0
64004c0c:	018d1021 	addu	v0,t4,t5
64004c10:	8c4b0000 	lw	t3,0(v0)
64004c14:	517000ea 	beql	t3,s0,64004fc0 <_content_callback+0x908>
64004c18:	ac400000 	sw	zero,0(v0)
64004c1c:	ac500000 	sw	s0,0(v0)
64004c20:	8e790014 	lw	t9,20(s3)
64004c24:	133000ed 	beq	t9,s0,64004fdc <_content_callback+0x924>
64004c28:	00055880 	sll	t3,a1,0x2
64004c2c:	01715021 	addu	t2,t3,s1
64004c30:	8d440074 	lw	a0,116(t2)
64004c34:	8d450034 	lw	a1,52(t2)
64004c38:	90900013 	lbu	s0,19(a0)
64004c3c:	90920012 	lbu	s2,18(a0)
64004c40:	0010a200 	sll	s4,s0,0x8
64004c44:	02927825 	or	t7,s4,s2
64004c48:	ae6f0004 	sw	t7,4(s3)
64004c4c:	90ae0013 	lbu	t6,19(a1)
64004c50:	90ad0012 	lbu	t5,18(a1)
64004c54:	000e6200 	sll	t4,t6,0x8
64004c58:	018d2825 	or	a1,t4,t5
64004c5c:	8e240004 	lw	a0,4(s1)
64004c60:	0d002889 	jal	6400a224 <menuview_paint>
64004c64:	ae650000 	sw	a1,0(s3)
64004c68:	1000febf 	b	64004768 <_content_callback+0xb0>
64004c6c:	8fbf086c 	lw	ra,2156(sp)
64004c70:	8e340008 	lw	s4,8(s1)
64004c74:	8e0400a0 	lw	a0,160(s0)
64004c78:	00145880 	sll	t3,s4,0x2
64004c7c:	01645021 	addu	t2,t3,a0
64004c80:	8d47fff8 	lw	a3,-8(t2)
64004c84:	54e5ff2c 	bnel	a3,a1,64004938 <_content_callback+0x280>
64004c88:	8e030054 	lw	v1,84(s0)
64004c8c:	8e030074 	lw	v1,116(s0)
64004c90:	1000ff2a 	b	6400493c <_content_callback+0x284>
64004c94:	8e050034 	lw	a1,52(s0)
64004c98:	8e270004 	lw	a3,4(s1)
64004c9c:	8e230018 	lw	v1,24(s1)
64004ca0:	8e290014 	lw	t1,20(s1)
64004ca4:	00e34021 	addu	t0,a3,v1
64004ca8:	01091021 	addu	v0,t0,t1
64004cac:	8e4500a0 	lw	a1,160(s2)
64004cb0:	0002f880 	sll	ra,v0,0x2
64004cb4:	03e5c821 	addu	t9,ra,a1
64004cb8:	8f38fffc 	lw	t8,-4(t9)
64004cbc:	5300ff9f 	beqzl	t8,64004b3c <_content_callback+0x484>
64004cc0:	00062080 	sll	a0,a2,0x2
64004cc4:	00065080 	sll	t2,a2,0x2
64004cc8:	01523021 	addu	a2,t2,s2
64004ccc:	8cc40074 	lw	a0,116(a2)
64004cd0:	1000ff9d 	b	64004b48 <_content_callback+0x490>
64004cd4:	8cc50034 	lw	a1,52(a2)
64004cd8:	8e190008 	lw	t9,8(s0)
64004cdc:	8e1f000c 	lw	ra,12(s0)
64004ce0:	8e2f00a0 	lw	t7,160(s1)
64004ce4:	033fc021 	addu	t8,t9,ra
64004ce8:	00187080 	sll	t6,t8,0x2
64004cec:	01cf9821 	addu	s3,t6,t7
64004cf0:	8e6dfffc 	lw	t5,-4(s3)
64004cf4:	55a5ff51 	bnel	t5,a1,64004a3c <_content_callback+0x384>
64004cf8:	8e230054 	lw	v1,84(s1)
64004cfc:	8e230074 	lw	v1,116(s1)
64004d00:	1000ff4f 	b	64004a40 <_content_callback+0x388>
64004d04:	8e250034 	lw	a1,52(s1)
64004d08:	8d64e0d8 	lw	a0,-7976(t3)
64004d0c:	1480fed8 	bnez	a0,64004870 <_content_callback+0x1b8>
64004d10:	8e85e0d4 	lw	a1,-7980(s4)
64004d14:	0d000660 	jal	64001980 <_content_refresh>
64004d18:	00000000 	nop
64004d1c:	8e85e0d4 	lw	a1,-7980(s4)
64004d20:	8cae002c 	lw	t6,44(a1)
64004d24:	8dcd0004 	lw	t5,4(t6)
64004d28:	8dac00b0 	lw	t4,176(t5)
64004d2c:	8d940024 	lw	s4,36(t4)
64004d30:	1680fed0 	bnez	s4,64004874 <_content_callback+0x1bc>
64004d34:	00a02021 	move	a0,a1
64004d38:	1000fece 	b	64004874 <_content_callback+0x1bc>
64004d3c:	ae00e0c8 	sw	zero,-7992(s0)
64004d40:	8e240020 	lw	a0,32(s1)
64004d44:	8c830008 	lw	v1,8(a0)
64004d48:	0d00286b 	jal	6400a1ac <menu_get_item>
64004d4c:	2465ffff 	addiu	a1,v1,-1
64004d50:	0d000488 	jal	64001220 <_clear_menuitem>
64004d54:	00402021 	move	a0,v0
64004d58:	0d002877 	jal	6400a1dc <menu_remove_last_item>
64004d5c:	8e240020 	lw	a0,32(s1)
64004d60:	8e280008 	lw	t0,8(s1)
64004d64:	2506ffff 	addiu	a2,t0,-1
64004d68:	1000fe7e 	b	64004764 <_content_callback+0xac>
64004d6c:	ae260008 	sw	a2,8(s1)
64004d70:	0d0020f5 	jal	640083d4 <is_sub_dir>
64004d74:	8e050000 	lw	a1,0(s0)
64004d78:	24090001 	li	t1,1
64004d7c:	10490078 	beq	v0,t1,64004f60 <_content_callback+0x8a8>
64004d80:	27a40018 	addiu	a0,sp,24
64004d84:	0d000fb7 	jal	64003edc <_bringup_entry>
64004d88:	24040001 	li	a0,1
64004d8c:	1000feb0 	b	64004850 <_content_callback+0x198>
64004d90:	00001821 	move	v1,zero
64004d94:	8e240020 	lw	a0,32(s1)
64004d98:	0d00286b 	jal	6400a1ac <menu_get_item>
64004d9c:	00002821 	move	a1,zero
64004da0:	0d000488 	jal	64001220 <_clear_menuitem>
64004da4:	00402021 	move	a0,v0
64004da8:	0d002874 	jal	6400a1d0 <menu_remove_first_item>
64004dac:	8e240020 	lw	a0,32(s1)
64004db0:	8e250014 	lw	a1,20(s1)
64004db4:	24a30001 	addiu	v1,a1,1
64004db8:	1000fe6a 	b	64004764 <_content_callback+0xac>
64004dbc:	ae230014 	sw	v1,20(s1)
64004dc0:	8e64001c 	lw	a0,28(s3)
64004dc4:	5080fe68 	beqzl	a0,64004768 <_content_callback+0xb0>
64004dc8:	8fbf086c 	lw	ra,2156(sp)
64004dcc:	0d000ede 	jal	64003b78 <_content_cd>
64004dd0:	00000000 	nop
64004dd4:	1000ff78 	b	64004bb8 <_content_callback+0x500>
64004dd8:	8e84e0d4 	lw	a0,-7980(s4)
64004ddc:	0d002fbf 	jal	6400befc <free>
64004de0:	00000000 	nop
64004de4:	1000fe88 	b	64004808 <_content_callback+0x150>
64004de8:	8e080024 	lw	t0,36(s0)
64004dec:	0d0004b6 	jal	640012d8 <_clear_menu>
64004df0:	00000000 	nop
64004df4:	0d00285f 	jal	6400a17c <menu_delete>
64004df8:	8e040020 	lw	a0,32(s0)
64004dfc:	1000fe7f 	b	640047fc <_content_callback+0x144>
64004e00:	8e040000 	lw	a0,0(s0)
64004e04:	24070001 	li	a3,1
64004e08:	24c6ffff 	addiu	a2,a2,-1
64004e0c:	27a50418 	addiu	a1,sp,1048
64004e10:	27b30820 	addiu	s3,sp,2080
64004e14:	27b0041c 	addiu	s0,sp,1052
64004e18:	0d002a95 	jal	6400aa54 <fsel_listfile>
64004e1c:	afa00010 	sw	zero,16(sp)
64004e20:	00002821 	move	a1,zero
64004e24:	24060034 	li	a2,52
64004e28:	0d002f28 	jal	6400bca0 <memset>
64004e2c:	02602021 	move	a0,s3
64004e30:	0d002dd0 	jal	6400b740 <strdup>
64004e34:	02002021 	move	a0,s0
64004e38:	02002021 	move	a0,s0
64004e3c:	0d0027b4 	jal	64009ed0 <find_file_type>
64004e40:	afa2083c 	sw	v0,2108(sp)
64004e44:	00402821 	move	a1,v0
64004e48:	8e42009c 	lw	v0,156(s2)
64004e4c:	241f0001 	li	ra,1
64004e50:	505f0017 	beql	v0,ra,64004eb0 <_content_callback+0x7f8>
64004e54:	8e2a0004 	lw	t2,4(s1)
64004e58:	00056880 	sll	t5,a1,0x2
64004e5c:	01b26021 	addu	t4,t5,s2
64004e60:	8d840054 	lw	a0,84(t4)
64004e64:	8d850014 	lw	a1,20(t4)
64004e68:	90820013 	lbu	v0,19(a0)
64004e6c:	909f0012 	lbu	ra,18(a0)
64004e70:	0002ca00 	sll	t9,v0,0x8
64004e74:	033fc025 	or	t8,t9,ra
64004e78:	afb80824 	sw	t8,2084(sp)
64004e7c:	90b20013 	lbu	s2,19(a1)
64004e80:	90af0012 	lbu	t7,18(a1)
64004e84:	8e240020 	lw	a0,32(s1)
64004e88:	00122a00 	sll	a1,s2,0x8
64004e8c:	00af7025 	or	t6,a1,t7
64004e90:	02602821 	move	a1,s3
64004e94:	afae0820 	sw	t6,2080(sp)
64004e98:	0d00286e 	jal	6400a1b8 <menu_prepend_item>
64004e9c:	afa00834 	sw	zero,2100(sp)
64004ea0:	8e330014 	lw	s3,20(s1)
64004ea4:	2663ffff 	addiu	v1,s3,-1
64004ea8:	1000fe2e 	b	64004764 <_content_callback+0xac>
64004eac:	ae230014 	sw	v1,20(s1)
64004eb0:	8e240014 	lw	a0,20(s1)
64004eb4:	8e4800a0 	lw	t0,160(s2)
64004eb8:	01444821 	addu	t1,t2,a0
64004ebc:	00093880 	sll	a3,t1,0x2
64004ec0:	00e83021 	addu	a2,a3,t0
64004ec4:	8cc3fff8 	lw	v1,-8(a2)
64004ec8:	1060ffe4 	beqz	v1,64004e5c <_content_callback+0x7a4>
64004ecc:	00056880 	sll	t5,a1,0x2
64004ed0:	0005a080 	sll	s4,a1,0x2
64004ed4:	02925821 	addu	t3,s4,s2
64004ed8:	8d640074 	lw	a0,116(t3)
64004edc:	1000ffe2 	b	64004e68 <_content_callback+0x7b0>
64004ee0:	8d650034 	lw	a1,52(t3)
64004ee4:	0d000711 	jal	64001c44 <browser_widget_filelist_toggle_select_mode>
64004ee8:	00000000 	nop
64004eec:	1000fe1e 	b	64004768 <_content_callback+0xb0>
64004ef0:	8fbf086c 	lw	ra,2156(sp)
64004ef4:	24050002 	li	a1,2
64004ef8:	8d280004 	lw	t0,4(t1)
64004efc:	0d002a92 	jal	6400aa48 <fsel_getfilenum>
64004f00:	8d040010 	lw	a0,16(t0)
64004f04:	3c076401 	lui	a3,0x6401
64004f08:	24f0e104 	addiu	s0,a3,-7932
64004f0c:	02002021 	move	a0,s0
64004f10:	00002821 	move	a1,zero
64004f14:	24060400 	li	a2,1024
64004f18:	0d002f28 	jal	6400bca0 <memset>
64004f1c:	00408821 	move	s1,v0
64004f20:	8e46000c 	lw	a2,12(s2)
64004f24:	8e430004 	lw	v1,4(s2)
64004f28:	00d11021 	addu	v0,a2,s1
64004f2c:	3c1f6401 	lui	ra,0x6401
64004f30:	0043c821 	addu	t9,v0,v1
64004f34:	8fe4e0d0 	lw	a0,-7984(ra)
64004f38:	02002821 	move	a1,s0
64004f3c:	0d002a86 	jal	6400aa18 <fsel_getfullpath>
64004f40:	27260001 	addiu	a2,t9,1
64004f44:	1000fe02 	b	64004750 <_content_callback+0x98>
64004f48:	8e84e0d4 	lw	a0,-7980(s4)
64004f4c:	27e4c140 	addiu	a0,ra,-16064
64004f50:	0d000e65 	jal	64003994 <browser_widget_filelist_enter_search_mode>
64004f54:	00000000 	nop
64004f58:	1000fe22 	b	640047e4 <_content_callback+0x12c>
64004f5c:	8e020024 	lw	v0,36(s0)
64004f60:	00002821 	move	a1,zero
64004f64:	0d002f28 	jal	6400bca0 <memset>
64004f68:	24060400 	li	a2,1024
64004f6c:	8e050000 	lw	a1,0(s0)
64004f70:	27a40018 	addiu	a0,sp,24
64004f74:	0d002e4a 	jal	6400b928 <strncpy>
64004f78:	240603ff 	li	a2,1023
64004f7c:	8e040020 	lw	a0,32(s0)
64004f80:	1480002b 	bnez	a0,64005030 <_content_callback+0x978>
64004f84:	00000000 	nop
64004f88:	8e040000 	lw	a0,0(s0)
64004f8c:	14800024 	bnez	a0,64005020 <_content_callback+0x968>
64004f90:	00000000 	nop
64004f94:	02002021 	move	a0,s0
64004f98:	0d002fbf 	jal	6400befc <free>
64004f9c:	3c136401 	lui	s3,0x6401
64004fa0:	2664c9dc 	addiu	a0,s3,-13860
64004fa4:	ae2000ac 	sw	zero,172(s1)
64004fa8:	0d000ede 	jal	64003b78 <_content_cd>
64004fac:	ae2000b0 	sw	zero,176(s1)
64004fb0:	0d001157 	jal	6400455c <_locate_highlight_item>
64004fb4:	27a40018 	addiu	a0,sp,24
64004fb8:	1000fe25 	b	64004850 <_content_callback+0x198>
64004fbc:	24030001 	li	v1,1
64004fc0:	8e720014 	lw	s2,20(s3)
64004fc4:	12500020 	beq	s2,s0,64005048 <_content_callback+0x990>
64004fc8:	0005c080 	sll	t8,a1,0x2
64004fcc:	03118021 	addu	s0,t8,s1
64004fd0:	8e040054 	lw	a0,84(s0)
64004fd4:	1000ff18 	b	64004c38 <_content_callback+0x580>
64004fd8:	8e050014 	lw	a1,20(s0)
64004fdc:	8e230074 	lw	v1,116(s1)
64004fe0:	8e250034 	lw	a1,52(s1)
64004fe4:	90690013 	lbu	t1,19(v1)
64004fe8:	90640012 	lbu	a0,18(v1)
64004fec:	00094200 	sll	t0,t1,0x8
64004ff0:	01043825 	or	a3,t0,a0
64004ff4:	ae670004 	sw	a3,4(s3)
64004ff8:	90a60013 	lbu	a2,19(a1)
64004ffc:	90a20012 	lbu	v0,18(a1)
64005000:	00061a00 	sll	v1,a2,0x8
64005004:	0062f825 	or	ra,v1,v0
64005008:	8e240004 	lw	a0,4(s1)
6400500c:	ae7f0000 	sw	ra,0(s3)
64005010:	0d002889 	jal	6400a224 <menuview_paint>
64005014:	00000000 	nop
64005018:	1000fdd3 	b	64004768 <_content_callback+0xb0>
6400501c:	8fbf086c 	lw	ra,2156(sp)
64005020:	0d002fbf 	jal	6400befc <free>
64005024:	00000000 	nop
64005028:	1000ffdb 	b	64004f98 <_content_callback+0x8e0>
6400502c:	02002021 	move	a0,s0
64005030:	0d0004b6 	jal	640012d8 <_clear_menu>
64005034:	00000000 	nop
64005038:	0d00285f 	jal	6400a17c <menu_delete>
6400503c:	8e040020 	lw	a0,32(s0)
64005040:	1000ffd2 	b	64004f8c <_content_callback+0x8d4>
64005044:	8e040000 	lw	a0,0(s0)
64005048:	8e230054 	lw	v1,84(s1)
6400504c:	1000ffe5 	b	64004fe4 <_content_callback+0x92c>
64005050:	8e250014 	lw	a1,20(s1)

64005054 <browser_widget_filelist_create>:
64005054:	27bdefc8 	addiu	sp,sp,-4152
64005058:	afb21028 	sw	s2,4136(sp)
6400505c:	00809021 	move	s2,a0
64005060:	24040030 	li	a0,48
64005064:	afb11024 	sw	s1,4132(sp)
64005068:	afbf1034 	sw	ra,4148(sp)
6400506c:	afb41030 	sw	s4,4144(sp)
64005070:	afb3102c 	sw	s3,4140(sp)
64005074:	0d002fbc 	jal	6400bef0 <malloc>
64005078:	afb01020 	sw	s0,4128(sp)
6400507c:	1040016c 	beqz	v0,64005630 <browser_widget_filelist_create+0x5dc>
64005080:	00408821 	move	s1,v0
64005084:	00402021 	move	a0,v0
64005088:	00002821 	move	a1,zero
6400508c:	0d002f28 	jal	6400bca0 <memset>
64005090:	24060030 	li	a2,48
64005094:	0d002fbc 	jal	6400bef0 <malloc>
64005098:	24040008 	li	a0,8
6400509c:	104000e5 	beqz	v0,64005434 <browser_widget_filelist_create+0x3e0>
640050a0:	ae22002c 	sw	v0,44(s1)
640050a4:	00002821 	move	a1,zero
640050a8:	00402021 	move	a0,v0
640050ac:	0d002f28 	jal	6400bca0 <memset>
640050b0:	24060008 	li	a2,8
640050b4:	8e33002c 	lw	s3,44(s1)
640050b8:	0d002fbc 	jal	6400bef0 <malloc>
640050bc:	24040020 	li	a0,32
640050c0:	8e25002c 	lw	a1,44(s1)
640050c4:	ae620000 	sw	v0,0(s3)
640050c8:	8ca40000 	lw	a0,0(a1)
640050cc:	108000f4 	beqz	a0,640054a0 <browser_widget_filelist_create+0x44c>
640050d0:	00002821 	move	a1,zero
640050d4:	0d002f28 	jal	6400bca0 <memset>
640050d8:	24060020 	li	a2,32
640050dc:	8e33002c 	lw	s3,44(s1)
640050e0:	0d002fbc 	jal	6400bef0 <malloc>
640050e4:	240400b4 	li	a0,180
640050e8:	8e39002c 	lw	t9,44(s1)
640050ec:	ae620004 	sw	v0,4(s3)
640050f0:	8f240004 	lw	a0,4(t9)
640050f4:	108000ff 	beqz	a0,640054f4 <browser_widget_filelist_create+0x4a0>
640050f8:	00002821 	move	a1,zero
640050fc:	0d002f28 	jal	6400bca0 <memset>
64005100:	240600b4 	li	a2,180
64005104:	3c0a6401 	lui	t2,0x6401
64005108:	2549e104 	addiu	t1,t2,-7932
6400510c:	3c146401 	lui	s4,0x6401
64005110:	ae320018 	sw	s2,24(s1)
64005114:	ae29001c 	sw	t1,28(s1)
64005118:	ae200014 	sw	zero,20(s1)
6400511c:	02202021 	move	a0,s1
64005120:	0d000868 	jal	640021a0 <browser_widget_filelist_load_resource>
64005124:	ae91e0d4 	sw	s1,-7980(s4)
64005128:	10400055 	beqz	v0,64005280 <browser_widget_filelist_create+0x22c>
6400512c:	00000000 	nop
64005130:	27b00c18 	addiu	s0,sp,3096
64005134:	02002021 	move	a0,s0
64005138:	00002821 	move	a1,zero
6400513c:	0d002f28 	jal	6400bca0 <memset>
64005140:	24060400 	li	a2,1024
64005144:	3c0f6401 	lui	t7,0x6401
64005148:	02002821 	move	a1,s0
6400514c:	25e4c9e0 	addiu	a0,t7,-13856
64005150:	0d002fb0 	jal	6400bec0 <get_config>
64005154:	24060400 	li	a2,1024
64005158:	2405ffff 	li	a1,-1
6400515c:	10450006 	beq	v0,a1,64005178 <browser_widget_filelist_create+0x124>
64005160:	3c186401 	lui	t8,0x6401
64005164:	2705c9f0 	addiu	a1,t8,-13840
64005168:	0d002dba 	jal	6400b6e8 <strcmp>
6400516c:	02002021 	move	a0,s0
64005170:	10400059 	beqz	v0,640052d8 <browser_widget_filelist_create+0x284>
64005174:	8e99e0d4 	lw	t9,-7980(s4)
64005178:	8e9fe0d4 	lw	ra,-7980(s4)
6400517c:	afe00028 	sw	zero,40(ra)
64005180:	02002021 	move	a0,s0
64005184:	00002821 	move	a1,zero
64005188:	0d002f28 	jal	6400bca0 <memset>
6400518c:	24060400 	li	a2,1024
64005190:	3c026401 	lui	v0,0x6401
64005194:	2444c9f4 	addiu	a0,v0,-13836
64005198:	02002821 	move	a1,s0
6400519c:	0d002fb0 	jal	6400bec0 <get_config>
640051a0:	24060400 	li	a2,1024
640051a4:	2403ffff 	li	v1,-1
640051a8:	10430008 	beq	v0,v1,640051cc <browser_widget_filelist_create+0x178>
640051ac:	3c086401 	lui	t0,0x6401
640051b0:	2505ca04 	addiu	a1,t0,-13820
640051b4:	0d002dba 	jal	6400b6e8 <strcmp>
640051b8:	02002021 	move	a0,s0
640051bc:	14400049 	bnez	v0,640052e4 <browser_widget_filelist_create+0x290>
640051c0:	24030001 	li	v1,1
640051c4:	3c046401 	lui	a0,0x6401
640051c8:	ac83e100 	sw	v1,-7936(a0)
640051cc:	3c126401 	lui	s2,0x6401
640051d0:	8e4ae50c 	lw	t2,-6900(s2)
640051d4:	24090001 	li	t1,1
640051d8:	11490072 	beq	t2,t1,640053a4 <browser_widget_filelist_create+0x350>
640051dc:	27a40018 	addiu	a0,sp,24
640051e0:	8e2e002c 	lw	t6,44(s1)
640051e4:	0d000524 	jal	64001490 <_entry_data_init>
640051e8:	8dc40000 	lw	a0,0(t6)
640051ec:	104000d9 	beqz	v0,64005554 <browser_widget_filelist_create+0x500>
640051f0:	00000000 	nop
640051f4:	8e26002c 	lw	a2,44(s1)
640051f8:	0d000307 	jal	64000c1c <_entry_view_init>
640051fc:	8cc40000 	lw	a0,0(a2)
64005200:	104000f1 	beqz	v0,640055c8 <browser_widget_filelist_create+0x574>
64005204:	3c106401 	lui	s0,0x6401
64005208:	8e0ae014 	lw	t2,-8172(s0)
6400520c:	24040003 	li	a0,3
64005210:	ae200000 	sw	zero,0(s1)
64005214:	11440005 	beq	t2,a0,6400522c <browser_widget_filelist_create+0x1d8>
64005218:	ae200004 	sw	zero,4(s1)
6400521c:	260ce014 	addiu	t4,s0,-8172
64005220:	8d8b0004 	lw	t3,4(t4)
64005224:	11640037 	beq	t3,a0,64005304 <browser_widget_filelist_create+0x2b0>
64005228:	8e43e50c 	lw	v1,-6900(s2)
6400522c:	8e43e50c 	lw	v1,-6900(s2)
64005230:	240d0001 	li	t5,1
64005234:	146d0024 	bne	v1,t5,640052c8 <browser_widget_filelist_create+0x274>
64005238:	00000000 	nop
6400523c:	24020001 	li	v0,1
64005240:	50620034 	beql	v1,v0,64005314 <browser_widget_filelist_create+0x2c0>
64005244:	8e38002c 	lw	t8,44(s1)
64005248:	3c146401 	lui	s4,0x6401
6400524c:	00002021 	move	a0,zero
64005250:	0d000f64 	jal	64003d90 <_bringup_content>
64005254:	ae82e0fc 	sw	v0,-7940(s4)
64005258:	ae80e0fc 	sw	zero,-7940(s4)
6400525c:	02201021 	move	v0,s1
64005260:	8fbf1034 	lw	ra,4148(sp)
64005264:	8fb41030 	lw	s4,4144(sp)
64005268:	8fb3102c 	lw	s3,4140(sp)
6400526c:	8fb21028 	lw	s2,4136(sp)
64005270:	8fb11024 	lw	s1,4132(sp)
64005274:	8fb01020 	lw	s0,4128(sp)
64005278:	03e00008 	jr	ra
6400527c:	27bd1038 	addiu	sp,sp,4152
64005280:	0d002ac1 	jal	6400ab04 <__errno>
64005284:	00000000 	nop
64005288:	0d002ab8 	jal	6400aae0 <getpid>
6400528c:	00408021 	move	s0,v0
64005290:	8e050000 	lw	a1,0(s0)
64005294:	3c066401 	lui	a2,0x6401
64005298:	3c0e6401 	lui	t6,0x6401
6400529c:	3c0c6401 	lui	t4,0x6401
640052a0:	24c4ca0c 	addiu	a0,a2,-13812
640052a4:	240d05cd 	li	t5,1485
640052a8:	258bc194 	addiu	t3,t4,-15980
640052ac:	00403021 	move	a2,v0
640052b0:	25c7c74c 	addiu	a3,t6,-14516
640052b4:	afad0010 	sw	t5,16(sp)
640052b8:	0d002fb9 	jal	6400bee4 <printf>
640052bc:	afab0014 	sw	t3,20(sp)
640052c0:	1000ff9c 	b	64005134 <browser_widget_filelist_create+0xe0>
640052c4:	27b00c18 	addiu	s0,sp,3096
640052c8:	0d00041c 	jal	64001070 <browser_widget_filelist_paint>
640052cc:	02202021 	move	a0,s1
640052d0:	1000ffe3 	b	64005260 <browser_widget_filelist_create+0x20c>
640052d4:	02201021 	move	v0,s1
640052d8:	24130001 	li	s3,1
640052dc:	1000ffa8 	b	64005180 <browser_widget_filelist_create+0x12c>
640052e0:	af330028 	sw	s3,40(t9)
640052e4:	3c076401 	lui	a3,0x6401
640052e8:	02002021 	move	a0,s0
640052ec:	0d002dba 	jal	6400b6e8 <strcmp>
640052f0:	24e5ca48 	addiu	a1,a3,-13752
640052f4:	144000af 	bnez	v0,640055b4 <browser_widget_filelist_create+0x560>
640052f8:	3c126401 	lui	s2,0x6401
640052fc:	1000ffb1 	b	640051c4 <browser_widget_filelist_create+0x170>
64005300:	24030002 	li	v1,2
64005304:	24020001 	li	v0,1
64005308:	5462ffd0 	bnel	v1,v0,6400524c <browser_widget_filelist_create+0x1f8>
6400530c:	3c146401 	lui	s4,0x6401
64005310:	8e38002c 	lw	t8,44(s1)
64005314:	afa01018 	sw	zero,4120(sp)
64005318:	0d0004ce 	jal	64001338 <_entry_unload>
6400531c:	8f040000 	lw	a0,0(t8)
64005320:	3c0f6401 	lui	t7,0x6401
64005324:	25e4c940 	addiu	a0,t7,-14016
64005328:	27a51018 	addiu	a1,sp,4120
6400532c:	0d002fb0 	jal	6400bec0 <get_config>
64005330:	24060004 	li	a2,4
64005334:	240effff 	li	t6,-1
64005338:	104e00a0 	beq	v0,t6,640055bc <browser_widget_filelist_create+0x568>
6400533c:	8fa51018 	lw	a1,4120(sp)
64005340:	2606e014 	addiu	a2,s0,-8172
64005344:	00059080 	sll	s2,a1,0x2
64005348:	02469821 	addu	s3,s2,a2
6400534c:	8e790000 	lw	t9,0(s3)
64005350:	24100003 	li	s0,3
64005354:	1330009a 	beq	t9,s0,640055c0 <browser_widget_filelist_create+0x56c>
64005358:	3c1f6401 	lui	ra,0x6401
6400535c:	00a02021 	move	a0,a1
64005360:	3c056401 	lui	a1,0x6401
64005364:	aca4e024 	sw	a0,-8156(a1)
64005368:	8e88e0d4 	lw	t0,-7980(s4)
6400536c:	24070001 	li	a3,1
64005370:	0d000374 	jal	64000dd0 <_content_init>
64005374:	ad070000 	sw	a3,0(t0)
64005378:	8e23002c 	lw	v1,44(s1)
6400537c:	27a50818 	addiu	a1,sp,2072
64005380:	8c620004 	lw	v0,4(v1)
64005384:	0d002a8c 	jal	6400aa30 <fsel_setworkdir>
64005388:	8c440010 	lw	a0,16(v0)
6400538c:	0d000ede 	jal	64003b78 <_content_cd>
64005390:	00002021 	move	a0,zero
64005394:	0d001157 	jal	6400455c <_locate_highlight_item>
64005398:	27a40418 	addiu	a0,sp,1048
6400539c:	1000ffb0 	b	64005260 <browser_widget_filelist_create+0x20c>
640053a0:	02201021 	move	v0,s1
640053a4:	00002821 	move	a1,zero
640053a8:	24060400 	li	a2,1024
640053ac:	0d002f28 	jal	6400bca0 <memset>
640053b0:	27b30418 	addiu	s3,sp,1048
640053b4:	27b00818 	addiu	s0,sp,2072
640053b8:	02602021 	move	a0,s3
640053bc:	00002821 	move	a1,zero
640053c0:	0d002f28 	jal	6400bca0 <memset>
640053c4:	24060400 	li	a2,1024
640053c8:	02002021 	move	a0,s0
640053cc:	00002821 	move	a1,zero
640053d0:	0d002f28 	jal	6400bca0 <memset>
640053d4:	24060400 	li	a2,1024
640053d8:	3c0c6401 	lui	t4,0x6401
640053dc:	2584c92c 	addiu	a0,t4,-14036
640053e0:	27a50018 	addiu	a1,sp,24
640053e4:	0d002fb0 	jal	6400bec0 <get_config>
640053e8:	24060400 	li	a2,1024
640053ec:	240bffff 	li	t3,-1
640053f0:	104b0004 	beq	v0,t3,64005404 <browser_widget_filelist_create+0x3b0>
640053f4:	02602021 	move	a0,s3
640053f8:	27a50018 	addiu	a1,sp,24
640053fc:	0d002e4a 	jal	6400b928 <strncpy>
64005400:	240603ff 	li	a2,1023
64005404:	02602821 	move	a1,s3
64005408:	240603ff 	li	a2,1023
6400540c:	0d002e4a 	jal	6400b928 <strncpy>
64005410:	02002021 	move	a0,s0
64005414:	0d0028f7 	jal	6400a3dc <dirname>
64005418:	02002021 	move	a0,s0
6400541c:	0d0020e7 	jal	6400839c <is_dir_exist>
64005420:	02002021 	move	a0,s0
64005424:	8e4de50c 	lw	t5,-6900(s2)
64005428:	0002680a 	movz	t5,zero,v0
6400542c:	1000ff6c 	b	640051e0 <browser_widget_filelist_create+0x18c>
64005430:	ae4de50c 	sw	t5,-6900(s2)
64005434:	0d002ac1 	jal	6400ab04 <__errno>
64005438:	00000000 	nop
6400543c:	0d002ab8 	jal	6400aae0 <getpid>
64005440:	00409021 	move	s2,v0
64005444:	8e450000 	lw	a1,0(s2)
64005448:	3c066401 	lui	a2,0x6401
6400544c:	3c0c6401 	lui	t4,0x6401
64005450:	3c0a6401 	lui	t2,0x6401
64005454:	24c4ca50 	addiu	a0,a2,-13744
64005458:	240b05a3 	li	t3,1443
6400545c:	2549c194 	addiu	t1,t2,-15980
64005460:	00403021 	move	a2,v0
64005464:	2587c74c 	addiu	a3,t4,-14516
64005468:	afab0010 	sw	t3,16(sp)
6400546c:	0d002fb9 	jal	6400bee4 <printf>
64005470:	afa90014 	sw	t1,20(sp)
64005474:	0d002fbf 	jal	6400befc <free>
64005478:	02202021 	move	a0,s1
6400547c:	00001021 	move	v0,zero
64005480:	8fbf1034 	lw	ra,4148(sp)
64005484:	8fb41030 	lw	s4,4144(sp)
64005488:	8fb3102c 	lw	s3,4140(sp)
6400548c:	8fb21028 	lw	s2,4136(sp)
64005490:	8fb11024 	lw	s1,4132(sp)
64005494:	8fb01020 	lw	s0,4128(sp)
64005498:	03e00008 	jr	ra
6400549c:	27bd1038 	addiu	sp,sp,4152
640054a0:	0d002ac1 	jal	6400ab04 <__errno>
640054a4:	3c146401 	lui	s4,0x6401
640054a8:	0d002ab8 	jal	6400aae0 <getpid>
640054ac:	00408021 	move	s0,v0
640054b0:	8e050000 	lw	a1,0(s0)
640054b4:	3c186401 	lui	t8,0x6401
640054b8:	3c0e6401 	lui	t6,0x6401
640054bc:	2684ca9c 	addiu	a0,s4,-13668
640054c0:	240f05ac 	li	t7,1452
640054c4:	25cdc194 	addiu	t5,t6,-15980
640054c8:	00403021 	move	a2,v0
640054cc:	2707c74c 	addiu	a3,t8,-14516
640054d0:	afaf0010 	sw	t7,16(sp)
640054d4:	0d002fb9 	jal	6400bee4 <printf>
640054d8:	afad0014 	sw	t5,20(sp)
640054dc:	0d002fbf 	jal	6400befc <free>
640054e0:	8e24002c 	lw	a0,44(s1)
640054e4:	0d002fbf 	jal	6400befc <free>
640054e8:	02202021 	move	a0,s1
640054ec:	1000ffe4 	b	64005480 <browser_widget_filelist_create+0x42c>
640054f0:	00001021 	move	v0,zero
640054f4:	0d002ac1 	jal	6400ab04 <__errno>
640054f8:	00000000 	nop
640054fc:	0d002ab8 	jal	6400aae0 <getpid>
64005500:	00409021 	move	s2,v0
64005504:	8e450000 	lw	a1,0(s2)
64005508:	3c036401 	lui	v1,0x6401
6400550c:	3c076401 	lui	a3,0x6401
64005510:	3c046401 	lui	a0,0x6401
64005514:	00403021 	move	a2,v0
64005518:	2484cae0 	addiu	a0,a0,-13600
6400551c:	240805b6 	li	t0,1462
64005520:	2462c194 	addiu	v0,v1,-15980
64005524:	24e7c74c 	addiu	a3,a3,-14516
64005528:	afa80010 	sw	t0,16(sp)
6400552c:	0d002fb9 	jal	6400bee4 <printf>
64005530:	afa20014 	sw	v0,20(sp)
64005534:	8e3f002c 	lw	ra,44(s1)
64005538:	8fe40000 	lw	a0,0(ra)
6400553c:	0d002fbf 	jal	6400befc <free>
64005540:	00000000 	nop
64005544:	0d002fbf 	jal	6400befc <free>
64005548:	8e24002c 	lw	a0,44(s1)
6400554c:	1000ffe5 	b	640054e4 <browser_widget_filelist_create+0x490>
64005550:	00000000 	nop
64005554:	0d002ac1 	jal	6400ab04 <__errno>
64005558:	3c136401 	lui	s3,0x6401
6400555c:	0d002ab8 	jal	6400aae0 <getpid>
64005560:	00409021 	move	s2,v0
64005564:	8e450000 	lw	a1,0(s2)
64005568:	3c196401 	lui	t9,0x6401
6400556c:	3c0f6401 	lui	t7,0x6401
64005570:	2724cb24 	addiu	a0,t9,-13532
64005574:	241805fa 	li	t8,1530
64005578:	25f0c194 	addiu	s0,t7,-15980
6400557c:	00403021 	move	a2,v0
64005580:	2667c74c 	addiu	a3,s3,-14516
64005584:	afb80010 	sw	t8,16(sp)
64005588:	0d002fb9 	jal	6400bee4 <printf>
6400558c:	afb00014 	sw	s0,20(sp)
64005590:	8e34002c 	lw	s4,44(s1)
64005594:	0d002fbf 	jal	6400befc <free>
64005598:	8e840000 	lw	a0,0(s4)
6400559c:	8e29002c 	lw	t1,44(s1)
640055a0:	8d240004 	lw	a0,4(t1)
640055a4:	0d002fbf 	jal	6400befc <free>
640055a8:	00000000 	nop
640055ac:	1000ffe5 	b	64005544 <browser_widget_filelist_create+0x4f0>
640055b0:	00000000 	nop
640055b4:	1000ff05 	b	640051cc <browser_widget_filelist_create+0x178>
640055b8:	ae40e100 	sw	zero,-7936(s2)
640055bc:	3c1f6401 	lui	ra,0x6401
640055c0:	1000ff69 	b	64005368 <browser_widget_filelist_create+0x314>
640055c4:	8fe4e024 	lw	a0,-8156(ra)
640055c8:	0d002ac1 	jal	6400ab04 <__errno>
640055cc:	00000000 	nop
640055d0:	0d002ab8 	jal	6400aae0 <getpid>
640055d4:	0040a021 	move	s4,v0
640055d8:	00403021 	move	a2,v0
640055dc:	8e850000 	lw	a1,0(s4)
640055e0:	3c026401 	lui	v0,0x6401
640055e4:	3c076401 	lui	a3,0x6401
640055e8:	3c046401 	lui	a0,0x6401
640055ec:	24080605 	li	t0,1541
640055f0:	2443c194 	addiu	v1,v0,-15980
640055f4:	24e7c74c 	addiu	a3,a3,-14516
640055f8:	2484cb24 	addiu	a0,a0,-13532
640055fc:	afa80010 	sw	t0,16(sp)
64005600:	0d002fb9 	jal	6400bee4 <printf>
64005604:	afa30014 	sw	v1,20(sp)
64005608:	8e3f002c 	lw	ra,44(s1)
6400560c:	8fe40000 	lw	a0,0(ra)
64005610:	0d0004ce 	jal	64001338 <_entry_unload>
64005614:	00000000 	nop
64005618:	8e25002c 	lw	a1,44(s1)
6400561c:	0d002fbf 	jal	6400befc <free>
64005620:	8ca40000 	lw	a0,0(a1)
64005624:	8e29002c 	lw	t1,44(s1)
64005628:	1000ffde 	b	640055a4 <browser_widget_filelist_create+0x550>
6400562c:	8d240004 	lw	a0,4(t1)
64005630:	0d002ac1 	jal	6400ab04 <__errno>
64005634:	00000000 	nop
64005638:	0d002ab8 	jal	6400aae0 <getpid>
6400563c:	00408021 	move	s0,v0
64005640:	8e050000 	lw	a1,0(s0)
64005644:	3c036401 	lui	v1,0x6401
64005648:	3c046401 	lui	a0,0x6401
6400564c:	3c076401 	lui	a3,0x6401
64005650:	00403021 	move	a2,v0
64005654:	2408059b 	li	t0,1435
64005658:	2462c194 	addiu	v0,v1,-15980
6400565c:	2484cb64 	addiu	a0,a0,-13468
64005660:	24e7c74c 	addiu	a3,a3,-14516
64005664:	afa80010 	sw	t0,16(sp)
64005668:	0d002fb9 	jal	6400bee4 <printf>
6400566c:	afa20014 	sw	v0,20(sp)
64005670:	1000ff83 	b	64005480 <browser_widget_filelist_create+0x42c>
64005674:	00001021 	move	v0,zero

64005678 <_menuview_callback>:
64005678:	03e00008 	jr	ra
6400567c:	00000000 	nop

64005680 <browser_browsing_widget_option_create>:
64005680:	27bdffd8 	addiu	sp,sp,-40
64005684:	3c056400 	lui	a1,0x6400
64005688:	afb1001c 	sw	s1,28(sp)
6400568c:	24a55678 	addiu	a1,a1,22136
64005690:	00808821 	move	s1,a0
64005694:	afb00018 	sw	s0,24(sp)
64005698:	afbf0020 	sw	ra,32(sp)
6400569c:	0d002883 	jal	6400a20c <menuview_create>
640056a0:	00002021 	move	a0,zero
640056a4:	10400014 	beqz	v0,640056f8 <browser_browsing_widget_option_create+0x78>
640056a8:	00408021 	move	s0,v0
640056ac:	3c066401 	lui	a2,0x6401
640056b0:	8cc2e508 	lw	v0,-6904(a2)
640056b4:	1040000c 	beqz	v0,640056e8 <browser_browsing_widget_option_create+0x68>
640056b8:	02002021 	move	a0,s0
640056bc:	0040f809 	jalr	v0
640056c0:	00000000 	nop
640056c4:	3c096401 	lui	t1,0x6401
640056c8:	02002021 	move	a0,s0
640056cc:	ad31e504 	sw	s1,-6908(t1)
640056d0:	8fbf0020 	lw	ra,32(sp)
640056d4:	8fb1001c 	lw	s1,28(sp)
640056d8:	8fb00018 	lw	s0,24(sp)
640056dc:	00801021 	move	v0,a0
640056e0:	03e00008 	jr	ra
640056e4:	27bd0028 	addiu	sp,sp,40
640056e8:	0d00028d 	jal	64000a34 <browser_browsing_option_enter>
640056ec:	02002021 	move	a0,s0
640056f0:	1000fff5 	b	640056c8 <browser_browsing_widget_option_create+0x48>
640056f4:	3c096401 	lui	t1,0x6401
640056f8:	0d002ac1 	jal	6400ab04 <__errno>
640056fc:	00000000 	nop
64005700:	0d002ab8 	jal	6400aae0 <getpid>
64005704:	00408021 	move	s0,v0
64005708:	8e050000 	lw	a1,0(s0)
6400570c:	3c036401 	lui	v1,0x6401
64005710:	3c046401 	lui	a0,0x6401
64005714:	3c076401 	lui	a3,0x6401
64005718:	2484cba8 	addiu	a0,a0,-13400
6400571c:	00403021 	move	a2,v0
64005720:	2408002c 	li	t0,44
64005724:	2462c1b4 	addiu	v0,v1,-15948
64005728:	24e7cbe4 	addiu	a3,a3,-13340
6400572c:	afa80010 	sw	t0,16(sp)
64005730:	0d002fb9 	jal	6400bee4 <printf>
64005734:	afa20014 	sw	v0,20(sp)
64005738:	1000ffe5 	b	640056d0 <browser_browsing_widget_option_create+0x50>
6400573c:	00002021 	move	a0,zero

64005740 <browser_browsing_widget_option_delete>:
64005740:	27bdffe8 	addiu	sp,sp,-24
64005744:	afbf0010 	sw	ra,16(sp)
64005748:	10800008 	beqz	a0,6400576c <browser_browsing_widget_option_delete+0x2c>
6400574c:	00001021 	move	v0,zero
64005750:	0d002886 	jal	6400a218 <menuview_delete>
64005754:	00000000 	nop
64005758:	3c036401 	lui	v1,0x6401
6400575c:	8c62e540 	lw	v0,-6848(v1)
64005760:	0d000279 	jal	640009e4 <browser_browsing_option_deinit>
64005764:	ac400074 	sw	zero,116(v0)
64005768:	24020001 	li	v0,1
6400576c:	8fbf0010 	lw	ra,16(sp)
64005770:	03e00008 	jr	ra
64005774:	27bd0018 	addiu	sp,sp,24

64005778 <browser_browsing_widget_option_load_style>:
64005778:	10800003 	beqz	a0,64005788 <browser_browsing_widget_option_load_style+0x10>
6400577c:	00000000 	nop
64005780:	0900288f 	j	6400a23c <menuview_load_style>
64005784:	8c850000 	lw	a1,0(a0)
64005788:	03e00008 	jr	ra
6400578c:	00001021 	move	v0,zero

64005790 <browser_browsing_widget_option_paint>:
64005790:	09002889 	j	6400a224 <menuview_paint>
64005794:	00000000 	nop

64005798 <browser_browsing_widget_option_proc_gui>:
64005798:	0900288c 	j	6400a230 <menuview_proc_gui>
6400579c:	00000000 	nop

640057a0 <browser_browsing_widget_option_exit>:
640057a0:	27bdffe8 	addiu	sp,sp,-24
640057a4:	3c026401 	lui	v0,0x6401
640057a8:	afbf0010 	sw	ra,16(sp)
640057ac:	8c46e504 	lw	a2,-6908(v0)
640057b0:	3c036401 	lui	v1,0x6401
640057b4:	ac65e508 	sw	a1,-6904(v1)
640057b8:	00001021 	move	v0,zero
640057bc:	14c00004 	bnez	a2,640057d0 <browser_browsing_widget_option_exit+0x30>
640057c0:	24050003 	li	a1,3
640057c4:	8fbf0010 	lw	ra,16(sp)
640057c8:	03e00008 	jr	ra
640057cc:	27bd0018 	addiu	sp,sp,24
640057d0:	00c0f809 	jalr	a2
640057d4:	00000000 	nop
640057d8:	8fbf0010 	lw	ra,16(sp)
640057dc:	24020001 	li	v0,1
640057e0:	03e00008 	jr	ra
640057e4:	27bd0018 	addiu	sp,sp,24

640057e8 <_lib_deinit>:
640057e8:	27bdffe8 	addiu	sp,sp,-24
640057ec:	afb00010 	sw	s0,16(sp)
640057f0:	afbf0014 	sw	ra,20(sp)
640057f4:	00808021 	move	s0,a0
640057f8:	8c840000 	lw	a0,0(a0)
640057fc:	14800015 	bnez	a0,64005854 <_lib_deinit+0x6c>
64005800:	00000000 	nop
64005804:	8e040004 	lw	a0,4(s0)
64005808:	14800017 	bnez	a0,64005868 <_lib_deinit+0x80>
6400580c:	00000000 	nop
64005810:	8e040008 	lw	a0,8(s0)
64005814:	14800019 	bnez	a0,6400587c <_lib_deinit+0x94>
64005818:	00000000 	nop
6400581c:	8e040014 	lw	a0,20(s0)
64005820:	1480001b 	bnez	a0,64005890 <_lib_deinit+0xa8>
64005824:	00000000 	nop
64005828:	8e040010 	lw	a0,16(s0)
6400582c:	1480001d 	bnez	a0,640058a4 <_lib_deinit+0xbc>
64005830:	00000000 	nop
64005834:	8e04000c 	lw	a0,12(s0)
64005838:	1480001f 	bnez	a0,640058b8 <_lib_deinit+0xd0>
6400583c:	00000000 	nop
64005840:	8fbf0014 	lw	ra,20(sp)
64005844:	8fb00010 	lw	s0,16(sp)
64005848:	24020001 	li	v0,1
6400584c:	03e00008 	jr	ra
64005850:	27bd0018 	addiu	sp,sp,24
64005854:	0d002fc5 	jal	6400bf14 <dlclose>
64005858:	00000000 	nop
6400585c:	8e040004 	lw	a0,4(s0)
64005860:	1080ffeb 	beqz	a0,64005810 <_lib_deinit+0x28>
64005864:	ae000000 	sw	zero,0(s0)
64005868:	0d002fc5 	jal	6400bf14 <dlclose>
6400586c:	00000000 	nop
64005870:	8e040008 	lw	a0,8(s0)
64005874:	1080ffe9 	beqz	a0,6400581c <_lib_deinit+0x34>
64005878:	ae000004 	sw	zero,4(s0)
6400587c:	0d002fc5 	jal	6400bf14 <dlclose>
64005880:	00000000 	nop
64005884:	8e040014 	lw	a0,20(s0)
64005888:	1080ffe7 	beqz	a0,64005828 <_lib_deinit+0x40>
6400588c:	ae000008 	sw	zero,8(s0)
64005890:	0d002fc5 	jal	6400bf14 <dlclose>
64005894:	00000000 	nop
64005898:	8e040010 	lw	a0,16(s0)
6400589c:	1080ffe5 	beqz	a0,64005834 <_lib_deinit+0x4c>
640058a0:	ae000014 	sw	zero,20(s0)
640058a4:	0d002fc5 	jal	6400bf14 <dlclose>
640058a8:	00000000 	nop
640058ac:	8e04000c 	lw	a0,12(s0)
640058b0:	1080ffe3 	beqz	a0,64005840 <_lib_deinit+0x58>
640058b4:	ae000010 	sw	zero,16(s0)
640058b8:	0d002fc5 	jal	6400bf14 <dlclose>
640058bc:	00000000 	nop
640058c0:	ae00000c 	sw	zero,12(s0)
640058c4:	8fbf0014 	lw	ra,20(sp)
640058c8:	8fb00010 	lw	s0,16(sp)
640058cc:	24020001 	li	v0,1
640058d0:	03e00008 	jr	ra
640058d4:	27bd0018 	addiu	sp,sp,24

640058d8 <main>:
640058d8:	27bdfbd0 	addiu	sp,sp,-1072
640058dc:	24020002 	li	v0,2
640058e0:	afb20420 	sw	s2,1056(sp)
640058e4:	afb00418 	sw	s0,1048(sp)
640058e8:	afbf0428 	sw	ra,1064(sp)
640058ec:	afb30424 	sw	s3,1060(sp)
640058f0:	afb1041c 	sw	s1,1052(sp)
640058f4:	00808021 	move	s0,a0
640058f8:	1082009b 	beq	a0,v0,64005b68 <main+0x290>
640058fc:	00a09021 	move	s2,a1
64005900:	3c076401 	lui	a3,0x6401
64005904:	24e4cc08 	addiu	a0,a3,-13304
64005908:	0d002fc2 	jal	6400bf08 <dlopen>
6400590c:	24050001 	li	a1,1
64005910:	3c066401 	lui	a2,0x6401
64005914:	24d1e514 	addiu	s1,a2,-6892
64005918:	acc2e514 	sw	v0,-6892(a2)
6400591c:	1040007a 	beqz	v0,64005b08 <main+0x230>
64005920:	02209821 	move	s3,s1
64005924:	3c0a6401 	lui	t2,0x6401
64005928:	2544cc24 	addiu	a0,t2,-13276
6400592c:	0d002fc2 	jal	6400bf08 <dlopen>
64005930:	24050001 	li	a1,1
64005934:	1040004a 	beqz	v0,64005a60 <main+0x188>
64005938:	ae220004 	sw	v0,4(s1)
6400593c:	3c0d6401 	lui	t5,0x6401
64005940:	25a4cc48 	addiu	a0,t5,-13240
64005944:	0d002fc2 	jal	6400bf08 <dlopen>
64005948:	24050001 	li	a1,1
6400594c:	10400090 	beqz	v0,64005b90 <main+0x2b8>
64005950:	ae220008 	sw	v0,8(s1)
64005954:	3c186401 	lui	t8,0x6401
64005958:	2704cc64 	addiu	a0,t8,-13212
6400595c:	0d002fc2 	jal	6400bf08 <dlopen>
64005960:	24050001 	li	a1,1
64005964:	10400096 	beqz	v0,64005bc0 <main+0x2e8>
64005968:	ae22000c 	sw	v0,12(s1)
6400596c:	3c026401 	lui	v0,0x6401
64005970:	2444cc6c 	addiu	a0,v0,-13204
64005974:	0d002fc2 	jal	6400bf08 <dlopen>
64005978:	24050001 	li	a1,1
6400597c:	1040006e 	beqz	v0,64005b38 <main+0x260>
64005980:	ae220010 	sw	v0,16(s1)
64005984:	3c056401 	lui	a1,0x6401
64005988:	24a4cc84 	addiu	a0,a1,-13180
6400598c:	0d002fc2 	jal	6400bf08 <dlopen>
64005990:	24050001 	li	a1,1
64005994:	104000a8 	beqz	v0,64005c38 <main+0x360>
64005998:	ae220014 	sw	v0,20(s1)
6400599c:	02002021 	move	a0,s0
640059a0:	02402821 	move	a1,s2
640059a4:	0d002912 	jal	6400a448 <applib_init>
640059a8:	00003021 	move	a2,zero
640059ac:	104000ae 	beqz	v0,64005c68 <main+0x390>
640059b0:	3c066401 	lui	a2,0x6401
640059b4:	24d3e0b4 	addiu	s3,a2,-8012
640059b8:	0d0028f1 	jal	6400a3c4 <sys_pm_set_clk_domain>
640059bc:	02602021 	move	a0,s3
640059c0:	0d0028fa 	jal	6400a3e8 <sys_get_common_theme_res_dir>
640059c4:	02209021 	move	s2,s1
640059c8:	3c076401 	lui	a3,0x6401
640059cc:	24f0cc90 	addiu	s0,a3,-13168
640059d0:	3c056401 	lui	a1,0x6401
640059d4:	24a7cc9c 	addiu	a3,a1,-13156
640059d8:	00403021 	move	a2,v0
640059dc:	02002821 	move	a1,s0
640059e0:	0d002b1d 	jal	6400ac74 <sprintf>
640059e4:	27a40018 	addiu	a0,sp,24
640059e8:	0d0028ee 	jal	6400a3b8 <open_style_file>
640059ec:	27a40018 	addiu	a0,sp,24
640059f0:	0d002969 	jal	6400a5a4 <sys_get_app_theme_res_dir>
640059f4:	ae22001c 	sw	v0,28(s1)
640059f8:	3c046401 	lui	a0,0x6401
640059fc:	02002821 	move	a1,s0
64005a00:	2487cca8 	addiu	a3,a0,-13144
64005a04:	00403021 	move	a2,v0
64005a08:	0d002b1d 	jal	6400ac74 <sprintf>
64005a0c:	27a40018 	addiu	a0,sp,24
64005a10:	0d0028ee 	jal	6400a3b8 <open_style_file>
64005a14:	27a40018 	addiu	a0,sp,24
64005a18:	ae220018 	sw	v0,24(s1)
64005a1c:	3c036401 	lui	v1,0x6401
64005a20:	24020001 	li	v0,1
64005a24:	24100001 	li	s0,1
64005a28:	ac71e510 	sw	s1,-6896(v1)
64005a2c:	10000005 	b	64005a44 <main+0x16c>
64005a30:	ae220020 	sw	v0,32(s1)
64005a34:	ae400020 	sw	zero,32(s2)
64005a38:	8e290020 	lw	t1,32(s1)
64005a3c:	1120006c 	beqz	t1,64005bf0 <main+0x318>
64005a40:	00000000 	nop
64005a44:	8e280020 	lw	t0,32(s1)
64005a48:	1510fffa 	bne	t0,s0,64005a34 <main+0x15c>
64005a4c:	00002021 	move	a0,zero
64005a50:	0d001e91 	jal	64007a44 <browser_scene_browsing>
64005a54:	00000000 	nop
64005a58:	1000fff7 	b	64005a38 <main+0x160>
64005a5c:	ae220020 	sw	v0,32(s1)
64005a60:	0d002ac1 	jal	6400ab04 <__errno>
64005a64:	00000000 	nop
64005a68:	0d002ab8 	jal	6400aae0 <getpid>
64005a6c:	00408821 	move	s1,v0
64005a70:	3c0c6401 	lui	t4,0x6401
64005a74:	3c0b6401 	lui	t3,0x6401
64005a78:	8e250000 	lw	a1,0(s1)
64005a7c:	2584ccb0 	addiu	a0,t4,-13136
64005a80:	00403021 	move	a2,v0
64005a84:	2567ccec 	addiu	a3,t3,-13076
64005a88:	24030054 	li	v1,84
64005a8c:	3c0d6401 	lui	t5,0x6401
64005a90:	25acc1e4 	addiu	t4,t5,-15900
64005a94:	afa30010 	sw	v1,16(sp)
64005a98:	0d002fb9 	jal	6400bee4 <printf>
64005a9c:	afac0014 	sw	t4,20(sp)
64005aa0:	0d0015fa 	jal	640057e8 <_lib_deinit>
64005aa4:	02602021 	move	a0,s3
64005aa8:	0d002ac1 	jal	6400ab04 <__errno>
64005aac:	00000000 	nop
64005ab0:	0d002ab8 	jal	6400aae0 <getpid>
64005ab4:	00408021 	move	s0,v0
64005ab8:	8e050000 	lw	a1,0(s0)
64005abc:	3c0b6401 	lui	t3,0x6401
64005ac0:	3c0a6401 	lui	t2,0x6401
64005ac4:	3c086401 	lui	t0,0x6401
64005ac8:	240900b0 	li	t1,176
64005acc:	2513c1dc 	addiu	s3,t0,-15908
64005ad0:	2564ccfc 	addiu	a0,t3,-13060
64005ad4:	00403021 	move	a2,v0
64005ad8:	2547ccec 	addiu	a3,t2,-13076
64005adc:	afa90010 	sw	t1,16(sp)
64005ae0:	0d002fb9 	jal	6400bee4 <printf>
64005ae4:	afb30014 	sw	s3,20(sp)
64005ae8:	00001021 	move	v0,zero
64005aec:	8fbf0428 	lw	ra,1064(sp)
64005af0:	8fb30424 	lw	s3,1060(sp)
64005af4:	8fb20420 	lw	s2,1056(sp)
64005af8:	8fb1041c 	lw	s1,1052(sp)
64005afc:	8fb00418 	lw	s0,1048(sp)
64005b00:	03e00008 	jr	ra
64005b04:	27bd0430 	addiu	sp,sp,1072
64005b08:	0d002ac1 	jal	6400ab04 <__errno>
64005b0c:	00000000 	nop
64005b10:	0d002ab8 	jal	6400aae0 <getpid>
64005b14:	00408021 	move	s0,v0
64005b18:	3c096401 	lui	t1,0x6401
64005b1c:	3c086401 	lui	t0,0x6401
64005b20:	8e050000 	lw	a1,0(s0)
64005b24:	2524cd30 	addiu	a0,t1,-13008
64005b28:	00403021 	move	a2,v0
64005b2c:	2507ccec 	addiu	a3,t0,-13076
64005b30:	1000ffd6 	b	64005a8c <main+0x1b4>
64005b34:	2403004d 	li	v1,77
64005b38:	0d002ac1 	jal	6400ab04 <__errno>
64005b3c:	00000000 	nop
64005b40:	0d002ab8 	jal	6400aae0 <getpid>
64005b44:	00408821 	move	s1,v0
64005b48:	3c036401 	lui	v1,0x6401
64005b4c:	3c046401 	lui	a0,0x6401
64005b50:	8e250000 	lw	a1,0(s1)
64005b54:	2467ccec 	addiu	a3,v1,-13076
64005b58:	2484cd68 	addiu	a0,a0,-12952
64005b5c:	00403021 	move	a2,v0
64005b60:	1000ffca 	b	64005a8c <main+0x1b4>
64005b64:	24030069 	li	v1,105
64005b68:	8ca40004 	lw	a0,4(a1)
64005b6c:	3c056401 	lui	a1,0x6401
64005b70:	0d002dba 	jal	6400b6e8 <strcmp>
64005b74:	24a5cda4 	addiu	a1,a1,-12892
64005b78:	1440ff62 	bnez	v0,64005904 <main+0x2c>
64005b7c:	3c076401 	lui	a3,0x6401
64005b80:	24030001 	li	v1,1
64005b84:	3c046401 	lui	a0,0x6401
64005b88:	1000ff5e 	b	64005904 <main+0x2c>
64005b8c:	ac83e50c 	sw	v1,-6900(a0)
64005b90:	0d002ac1 	jal	6400ab04 <__errno>
64005b94:	00000000 	nop
64005b98:	0d002ab8 	jal	6400aae0 <getpid>
64005b9c:	00409021 	move	s2,v0
64005ba0:	3c0f6401 	lui	t7,0x6401
64005ba4:	3c0e6401 	lui	t6,0x6401
64005ba8:	8e450000 	lw	a1,0(s2)
64005bac:	25e4cdac 	addiu	a0,t7,-12884
64005bb0:	00403021 	move	a2,v0
64005bb4:	25c7ccec 	addiu	a3,t6,-13076
64005bb8:	1000ffb4 	b	64005a8c <main+0x1b4>
64005bbc:	2403005b 	li	v1,91
64005bc0:	0d002ac1 	jal	6400ab04 <__errno>
64005bc4:	00000000 	nop
64005bc8:	0d002ab8 	jal	6400aae0 <getpid>
64005bcc:	00408021 	move	s0,v0
64005bd0:	3c1f6401 	lui	ra,0x6401
64005bd4:	3c196401 	lui	t9,0x6401
64005bd8:	8e050000 	lw	a1,0(s0)
64005bdc:	27e4cde4 	addiu	a0,ra,-12828
64005be0:	00403021 	move	a2,v0
64005be4:	2727ccec 	addiu	a3,t9,-13076
64005be8:	1000ffa8 	b	64005a8c <main+0x1b4>
64005bec:	24030062 	li	v1,98
64005bf0:	0d0028f4 	jal	6400a3d0 <sys_pm_clear_clk_domain>
64005bf4:	02602021 	move	a0,s3
64005bf8:	0d0028da 	jal	6400a368 <close_style_file>
64005bfc:	8e24001c 	lw	a0,28(s1)
64005c00:	0d0028da 	jal	6400a368 <close_style_file>
64005c04:	8e240018 	lw	a0,24(s1)
64005c08:	0d002915 	jal	6400a454 <applib_quit>
64005c0c:	00000000 	nop
64005c10:	0d0015fa 	jal	640057e8 <_lib_deinit>
64005c14:	02202021 	move	a0,s1
64005c18:	8fbf0428 	lw	ra,1064(sp)
64005c1c:	8fb30424 	lw	s3,1060(sp)
64005c20:	8fb20420 	lw	s2,1056(sp)
64005c24:	8fb1041c 	lw	s1,1052(sp)
64005c28:	8fb00418 	lw	s0,1048(sp)
64005c2c:	00001021 	move	v0,zero
64005c30:	03e00008 	jr	ra
64005c34:	27bd0430 	addiu	sp,sp,1072
64005c38:	0d002ac1 	jal	6400ab04 <__errno>
64005c3c:	00000000 	nop
64005c40:	0d002ab8 	jal	6400aae0 <getpid>
64005c44:	00409021 	move	s2,v0
64005c48:	3c066401 	lui	a2,0x6401
64005c4c:	3c076401 	lui	a3,0x6401
64005c50:	8e450000 	lw	a1,0(s2)
64005c54:	24c4ce1c 	addiu	a0,a2,-12772
64005c58:	24e7ccec 	addiu	a3,a3,-13076
64005c5c:	00403021 	move	a2,v0
64005c60:	1000ff8a 	b	64005a8c <main+0x1b4>
64005c64:	2403006f 	li	v1,111
64005c68:	0d002ac1 	jal	6400ab04 <__errno>
64005c6c:	00000000 	nop
64005c70:	0d002ab8 	jal	6400aae0 <getpid>
64005c74:	00409021 	move	s2,v0
64005c78:	8e450000 	lw	a1,0(s2)
64005c7c:	3c1f6401 	lui	ra,0x6401
64005c80:	3c196401 	lui	t9,0x6401
64005c84:	3c0f6401 	lui	t7,0x6401
64005c88:	27e4ce5c 	addiu	a0,ra,-12708
64005c8c:	241800b8 	li	t8,184
64005c90:	25eec1dc 	addiu	t6,t7,-15908
64005c94:	00403021 	move	a2,v0
64005c98:	2727ccec 	addiu	a3,t9,-13076
64005c9c:	afb80010 	sw	t8,16(sp)
64005ca0:	0d002fb9 	jal	6400bee4 <printf>
64005ca4:	afae0014 	sw	t6,20(sp)
64005ca8:	0d0015fa 	jal	640057e8 <_lib_deinit>
64005cac:	02202021 	move	a0,s1
64005cb0:	1000ffda 	b	64005c1c <main+0x344>
64005cb4:	8fbf0428 	lw	ra,1064(sp)

64005cb8 <create_thread>:
64005cb8:	27bdff98 	addiu	sp,sp,-104
64005cbc:	afb1005c 	sw	s1,92(sp)
64005cc0:	00808821 	move	s1,a0
64005cc4:	27a40020 	addiu	a0,sp,32
64005cc8:	afbf0060 	sw	ra,96(sp)
64005ccc:	afb00058 	sw	s0,88(sp)
64005cd0:	0d002ad9 	jal	6400ab64 <pthread_attr_init>
64005cd4:	00a08021 	move	s0,a1
64005cd8:	27a40020 	addiu	a0,sp,32
64005cdc:	0d002adf 	jal	6400ab7c <pthread_attr_setinheritsched>
64005ce0:	24050002 	li	a1,2
64005ce4:	27a40020 	addiu	a0,sp,32
64005ce8:	0d002ae2 	jal	6400ab88 <pthread_attr_setdetachstate>
64005cec:	00002821 	move	a1,zero
64005cf0:	24050001 	li	a1,1
64005cf4:	0d002ae5 	jal	6400ab94 <pthread_attr_setscope>
64005cf8:	27a40020 	addiu	a0,sp,32
64005cfc:	0d002ad3 	jal	6400ab4c <pthread_self>
64005d00:	27a40048 	addiu	a0,sp,72
64005d04:	8fa40048 	lw	a0,72(sp)
64005d08:	27a60050 	addiu	a2,sp,80
64005d0c:	0d002acd 	jal	6400ab34 <pthread_getschedparam>
64005d10:	27a5004c 	addiu	a1,sp,76
64005d14:	8fa30050 	lw	v1,80(sp)
64005d18:	27a40020 	addiu	a0,sp,32
64005d1c:	2462fffe 	addiu	v0,v1,-2
64005d20:	27a50050 	addiu	a1,sp,80
64005d24:	0d002ae8 	jal	6400aba0 <pthread_attr_setschedparam>
64005d28:	afa20050 	sw	v0,80(sp)
64005d2c:	02203021 	move	a2,s1
64005d30:	27a40054 	addiu	a0,sp,84
64005d34:	02003821 	move	a3,s0
64005d38:	0d002ad0 	jal	6400ab40 <pthread_create>
64005d3c:	27a50020 	addiu	a1,sp,32
64005d40:	00408821 	move	s1,v0
64005d44:	0d002adc 	jal	6400ab70 <pthread_attr_destroy>
64005d48:	27a40020 	addiu	a0,sp,32
64005d4c:	16200009 	bnez	s1,64005d74 <create_thread+0xbc>
64005d50:	8fbf0060 	lw	ra,96(sp)
64005d54:	8fb1005c 	lw	s1,92(sp)
64005d58:	8fb00058 	lw	s0,88(sp)
64005d5c:	24060001 	li	a2,1
64005d60:	3c056401 	lui	a1,0x6401
64005d64:	24020001 	li	v0,1
64005d68:	27bd0068 	addiu	sp,sp,104
64005d6c:	03e00008 	jr	ra
64005d70:	aca6e538 	sw	a2,-6856(a1)
64005d74:	0d002ac1 	jal	6400ab04 <__errno>
64005d78:	00000000 	nop
64005d7c:	0d002ab8 	jal	6400aae0 <getpid>
64005d80:	00408021 	move	s0,v0
64005d84:	8e050000 	lw	a1,0(s0)
64005d88:	3c096401 	lui	t1,0x6401
64005d8c:	3c046401 	lui	a0,0x6401
64005d90:	3c076401 	lui	a3,0x6401
64005d94:	240a0082 	li	t2,130
64005d98:	2528c1f0 	addiu	t0,t1,-15888
64005d9c:	2484ce94 	addiu	a0,a0,-12652
64005da0:	00403021 	move	a2,v0
64005da4:	24e7cedc 	addiu	a3,a3,-12580
64005da8:	afb10018 	sw	s1,24(sp)
64005dac:	afaa0010 	sw	t2,16(sp)
64005db0:	0d002fb9 	jal	6400bee4 <printf>
64005db4:	afa80014 	sw	t0,20(sp)
64005db8:	8fbf0060 	lw	ra,96(sp)
64005dbc:	8fb1005c 	lw	s1,92(sp)
64005dc0:	8fb00058 	lw	s0,88(sp)
64005dc4:	00001021 	move	v0,zero
64005dc8:	03e00008 	jr	ra
64005dcc:	27bd0068 	addiu	sp,sp,104

64005dd0 <com_create_loadingbox_widget>:
64005dd0:	27bdffd8 	addiu	sp,sp,-40
64005dd4:	afb1001c 	sw	s1,28(sp)
64005dd8:	afbf0020 	sw	ra,32(sp)
64005ddc:	afb00018 	sw	s0,24(sp)
64005de0:	3c116401 	lui	s1,0x6401
64005de4:	8e30e540 	lw	s0,-6848(s1)
64005de8:	3c056400 	lui	a1,0x6400
64005dec:	8e020084 	lw	v0,132(s0)
64005df0:	24a55e98 	addiu	a1,a1,24216
64005df4:	10400007 	beqz	v0,64005e14 <com_create_loadingbox_widget+0x44>
64005df8:	00002021 	move	a0,zero
64005dfc:	8fbf0020 	lw	ra,32(sp)
64005e00:	8fb1001c 	lw	s1,28(sp)
64005e04:	8fb00018 	lw	s0,24(sp)
64005e08:	24020001 	li	v0,1
64005e0c:	03e00008 	jr	ra
64005e10:	27bd0028 	addiu	sp,sp,40
64005e14:	0d002850 	jal	6400a140 <loadingbox_create>
64005e18:	00000000 	nop
64005e1c:	8e23e540 	lw	v1,-6848(s1)
64005e20:	ae020084 	sw	v0,132(s0)
64005e24:	8c660084 	lw	a2,132(v1)
64005e28:	14c00017 	bnez	a2,64005e88 <com_create_loadingbox_widget+0xb8>
64005e2c:	00c02021 	move	a0,a2
64005e30:	0d002ac1 	jal	6400ab04 <__errno>
64005e34:	00000000 	nop
64005e38:	0d002ab8 	jal	6400aae0 <getpid>
64005e3c:	00408021 	move	s0,v0
64005e40:	8e050000 	lw	a1,0(s0)
64005e44:	3c096401 	lui	t1,0x6401
64005e48:	3c046401 	lui	a0,0x6401
64005e4c:	3c076401 	lui	a3,0x6401
64005e50:	240a00f8 	li	t2,248
64005e54:	2528c200 	addiu	t0,t1,-15872
64005e58:	2484cef8 	addiu	a0,a0,-12552
64005e5c:	00403021 	move	a2,v0
64005e60:	24e7cedc 	addiu	a3,a3,-12580
64005e64:	afaa0010 	sw	t2,16(sp)
64005e68:	0d002fb9 	jal	6400bee4 <printf>
64005e6c:	afa80014 	sw	t0,20(sp)
64005e70:	8fbf0020 	lw	ra,32(sp)
64005e74:	8fb1001c 	lw	s1,28(sp)
64005e78:	8fb00018 	lw	s0,24(sp)
64005e7c:	00001021 	move	v0,zero
64005e80:	03e00008 	jr	ra
64005e84:	27bd0028 	addiu	sp,sp,40
64005e88:	0d002856 	jal	6400a158 <loadingbox_paint>
64005e8c:	00000000 	nop
64005e90:	1000ffdb 	b	64005e00 <com_create_loadingbox_widget+0x30>
64005e94:	8fbf0020 	lw	ra,32(sp)

64005e98 <_loadingbox_widget_cb>:
64005e98:	03e00008 	jr	ra
64005e9c:	00000000 	nop

64005ea0 <com_delete_loadingbox_widget>:
64005ea0:	27bdffe8 	addiu	sp,sp,-24
64005ea4:	afb00010 	sw	s0,16(sp)
64005ea8:	afbf0014 	sw	ra,20(sp)
64005eac:	3c106401 	lui	s0,0x6401
64005eb0:	8e03e540 	lw	v1,-6848(s0)
64005eb4:	00002821 	move	a1,zero
64005eb8:	8c620084 	lw	v0,132(v1)
64005ebc:	14400006 	bnez	v0,64005ed8 <com_delete_loadingbox_widget+0x38>
64005ec0:	00402021 	move	a0,v0
64005ec4:	8fbf0014 	lw	ra,20(sp)
64005ec8:	8fb00010 	lw	s0,16(sp)
64005ecc:	00a01021 	move	v0,a1
64005ed0:	03e00008 	jr	ra
64005ed4:	27bd0018 	addiu	sp,sp,24
64005ed8:	0d002853 	jal	6400a14c <loadingbox_delete>
64005edc:	00000000 	nop
64005ee0:	8e04e540 	lw	a0,-6848(s0)
64005ee4:	24050001 	li	a1,1
64005ee8:	8fbf0014 	lw	ra,20(sp)
64005eec:	8fb00010 	lw	s0,16(sp)
64005ef0:	00a01021 	move	v0,a1
64005ef4:	27bd0018 	addiu	sp,sp,24
64005ef8:	03e00008 	jr	ra
64005efc:	ac800084 	sw	zero,132(a0)

64005f00 <_com_noop_dialog_widget_cb>:
64005f00:	03e00008 	jr	ra
64005f04:	00000000 	nop

64005f08 <com_create_noop_dialog_widget>:
64005f08:	27bdffd8 	addiu	sp,sp,-40
64005f0c:	afb1001c 	sw	s1,28(sp)
64005f10:	3c116401 	lui	s1,0x6401
64005f14:	afb00018 	sw	s0,24(sp)
64005f18:	8e30e540 	lw	s0,-6848(s1)
64005f1c:	afbf0020 	sw	ra,32(sp)
64005f20:	8e020078 	lw	v0,120(s0)
64005f24:	3c056400 	lui	a1,0x6400
64005f28:	10400007 	beqz	v0,64005f48 <com_create_noop_dialog_widget+0x40>
64005f2c:	24a55f00 	addiu	a1,a1,24320
64005f30:	24020001 	li	v0,1
64005f34:	8fbf0020 	lw	ra,32(sp)
64005f38:	8fb1001c 	lw	s1,28(sp)
64005f3c:	8fb00018 	lw	s0,24(sp)
64005f40:	03e00008 	jr	ra
64005f44:	27bd0028 	addiu	sp,sp,40
64005f48:	0d002838 	jal	6400a0e0 <dialog_create>
64005f4c:	00000000 	nop
64005f50:	8e23e540 	lw	v1,-6848(s1)
64005f54:	ae020078 	sw	v0,120(s0)
64005f58:	8c640078 	lw	a0,120(v1)
64005f5c:	5480fff5 	bnezl	a0,64005f34 <com_create_noop_dialog_widget+0x2c>
64005f60:	24020001 	li	v0,1
64005f64:	0d002ac1 	jal	6400ab04 <__errno>
64005f68:	00000000 	nop
64005f6c:	0d002ab8 	jal	6400aae0 <getpid>
64005f70:	00408021 	move	s0,v0
64005f74:	8e050000 	lw	a1,0(s0)
64005f78:	3c066401 	lui	a2,0x6401
64005f7c:	3c096401 	lui	t1,0x6401
64005f80:	3c076401 	lui	a3,0x6401
64005f84:	24c4c6d0 	addiu	a0,a2,-14640
64005f88:	240a0123 	li	t2,291
64005f8c:	2528c220 	addiu	t0,t1,-15840
64005f90:	00403021 	move	a2,v0
64005f94:	24e7cedc 	addiu	a3,a3,-12580
64005f98:	afaa0010 	sw	t2,16(sp)
64005f9c:	0d002fb9 	jal	6400bee4 <printf>
64005fa0:	afa80014 	sw	t0,20(sp)
64005fa4:	1000ffe3 	b	64005f34 <com_create_noop_dialog_widget+0x2c>
64005fa8:	00001021 	move	v0,zero

64005fac <com_create_modal_dialog_widget>:
64005fac:	3c046401 	lui	a0,0x6401
64005fb0:	27bdffe8 	addiu	sp,sp,-24
64005fb4:	3c026401 	lui	v0,0x6401
64005fb8:	24840204 	addiu	a0,a0,516
64005fbc:	afbf0014 	sw	ra,20(sp)
64005fc0:	afb00010 	sw	s0,16(sp)
64005fc4:	0d00283e 	jal	6400a0f8 <dialog_modal>
64005fc8:	24500200 	addiu	s0,v0,512
64005fcc:	ae020010 	sw	v0,16(s0)
64005fd0:	02002021 	move	a0,s0
64005fd4:	8fbf0014 	lw	ra,20(sp)
64005fd8:	8fb00010 	lw	s0,16(sp)
64005fdc:	09002ab2 	j	6400aac8 <sem_post>
64005fe0:	27bd0018 	addiu	sp,sp,24

64005fe4 <volumebar_cb>:
64005fe4:	27bdffe8 	addiu	sp,sp,-24
64005fe8:	24020001 	li	v0,1
64005fec:	10a20004 	beq	a1,v0,64006000 <volumebar_cb+0x1c>
64005ff0:	afbf0010 	sw	ra,16(sp)
64005ff4:	8fbf0010 	lw	ra,16(sp)
64005ff8:	03e00008 	jr	ra
64005ffc:	27bd0018 	addiu	sp,sp,24
64006000:	0d0028ce 	jal	6400a338 <volumebar_delete>
64006004:	00000000 	nop
64006008:	3c036401 	lui	v1,0x6401
6400600c:	8c64e540 	lw	a0,-6848(v1)
64006010:	8fbf0010 	lw	ra,16(sp)
64006014:	27bd0018 	addiu	sp,sp,24
64006018:	03e00008 	jr	ra
6400601c:	ac80007c 	sw	zero,124(a0)

64006020 <_com_headbar_cb>:
64006020:	03e00008 	jr	ra
64006024:	00000000 	nop

64006028 <_com_msgbox_cb>:
64006028:	24020009 	li	v0,9
6400602c:	10a20003 	beq	a1,v0,6400603c <_com_msgbox_cb+0x14>
64006030:	24030001 	li	v1,1
64006034:	03e00008 	jr	ra
64006038:	00000000 	nop
6400603c:	3c046401 	lui	a0,0x6401
64006040:	03e00008 	jr	ra
64006044:	ac83e53c 	sw	v1,-6852(a0)

64006048 <_com_create_dialog>:
64006048:	27bdffd8 	addiu	sp,sp,-40
6400604c:	afb1001c 	sw	s1,28(sp)
64006050:	3c116401 	lui	s1,0x6401
64006054:	afb00018 	sw	s0,24(sp)
64006058:	8e30e540 	lw	s0,-6848(s1)
6400605c:	afbf0020 	sw	ra,32(sp)
64006060:	8e020078 	lw	v0,120(s0)
64006064:	3c056400 	lui	a1,0x6400
64006068:	10400007 	beqz	v0,64006088 <_com_create_dialog+0x40>
6400606c:	24a56144 	addiu	a1,a1,24900
64006070:	24020001 	li	v0,1
64006074:	8fbf0020 	lw	ra,32(sp)
64006078:	8fb1001c 	lw	s1,28(sp)
6400607c:	8fb00018 	lw	s0,24(sp)
64006080:	03e00008 	jr	ra
64006084:	27bd0028 	addiu	sp,sp,40
64006088:	0d002838 	jal	6400a0e0 <dialog_create>
6400608c:	00000000 	nop
64006090:	8e23e540 	lw	v1,-6848(s1)
64006094:	ae020078 	sw	v0,120(s0)
64006098:	8c640078 	lw	a0,120(v1)
6400609c:	5480fff5 	bnezl	a0,64006074 <_com_create_dialog+0x2c>
640060a0:	24020001 	li	v0,1
640060a4:	0d002ac1 	jal	6400ab04 <__errno>
640060a8:	00000000 	nop
640060ac:	0d002ab8 	jal	6400aae0 <getpid>
640060b0:	00408021 	move	s0,v0
640060b4:	8e050000 	lw	a1,0(s0)
640060b8:	3c066401 	lui	a2,0x6401
640060bc:	3c096401 	lui	t1,0x6401
640060c0:	3c076401 	lui	a3,0x6401
640060c4:	24c4c6d0 	addiu	a0,a2,-14640
640060c8:	240a01e8 	li	t2,488
640060cc:	2528c240 	addiu	t0,t1,-15808
640060d0:	00403021 	move	a2,v0
640060d4:	24e7cedc 	addiu	a3,a3,-12580
640060d8:	afaa0010 	sw	t2,16(sp)
640060dc:	0d002fb9 	jal	6400bee4 <printf>
640060e0:	afa80014 	sw	t0,20(sp)
640060e4:	1000ffe3 	b	64006074 <_com_create_dialog+0x2c>
640060e8:	00001021 	move	v0,zero

640060ec <_com_delete_dialog>:
640060ec:	27bdffe8 	addiu	sp,sp,-24
640060f0:	afb00010 	sw	s0,16(sp)
640060f4:	afbf0014 	sw	ra,20(sp)
640060f8:	3c106401 	lui	s0,0x6401
640060fc:	8e02e540 	lw	v0,-6848(s0)
64006100:	8c430078 	lw	v1,120(v0)
64006104:	14600006 	bnez	v1,64006120 <_com_delete_dialog+0x34>
64006108:	00602021 	move	a0,v1
6400610c:	8fbf0014 	lw	ra,20(sp)
64006110:	8fb00010 	lw	s0,16(sp)
64006114:	24020001 	li	v0,1
64006118:	03e00008 	jr	ra
6400611c:	27bd0018 	addiu	sp,sp,24
64006120:	0d00283b 	jal	6400a0ec <dialog_delete>
64006124:	00000000 	nop
64006128:	8e04e540 	lw	a0,-6848(s0)
6400612c:	8fbf0014 	lw	ra,20(sp)
64006130:	8fb00010 	lw	s0,16(sp)
64006134:	24020001 	li	v0,1
64006138:	27bd0018 	addiu	sp,sp,24
6400613c:	03e00008 	jr	ra
64006140:	ac800078 	sw	zero,120(a0)

64006144 <_com_dialog_cb>:
64006144:	27bdffc8 	addiu	sp,sp,-56
64006148:	afb20030 	sw	s2,48(sp)
6400614c:	afb1002c 	sw	s1,44(sp)
64006150:	afbf0034 	sw	ra,52(sp)
64006154:	afb00028 	sw	s0,40(sp)
64006158:	3c116401 	lui	s1,0x6401
6400615c:	8e22e540 	lw	v0,-6848(s1)
64006160:	02209021 	move	s2,s1
64006164:	8c430070 	lw	v1,112(v0)
64006168:	10a0000a 	beqz	a1,64006194 <_com_dialog_cb+0x50>
6400616c:	8c700004 	lw	s0,4(v1)
64006170:	24040001 	li	a0,1
64006174:	10a4003e 	beq	a1,a0,64006270 <_com_dialog_cb+0x12c>
64006178:	2619ffff 	addiu	t9,s0,-1
6400617c:	8fbf0034 	lw	ra,52(sp)
64006180:	8fb20030 	lw	s2,48(sp)
64006184:	8fb1002c 	lw	s1,44(sp)
64006188:	8fb00028 	lw	s0,40(sp)
6400618c:	03e00008 	jr	ra
64006190:	27bd0038 	addiu	sp,sp,56
64006194:	2605ffff 	addiu	a1,s0,-1
64006198:	2ca30002 	sltiu	v1,a1,2
6400619c:	14600016 	bnez	v1,640061f8 <_com_dialog_cb+0xb4>
640061a0:	00000000 	nop
640061a4:	0d002ac1 	jal	6400ab04 <__errno>
640061a8:	3c126401 	lui	s2,0x6401
640061ac:	0d002ab8 	jal	6400aae0 <getpid>
640061b0:	00408021 	move	s0,v0
640061b4:	3c116401 	lui	s1,0x6401
640061b8:	8e050000 	lw	a1,0(s0)
640061bc:	2644c800 	addiu	a0,s2,-14336
640061c0:	00403021 	move	a2,v0
640061c4:	2627cedc 	addiu	a3,s1,-12580
640061c8:	240301c5 	li	v1,453
640061cc:	3c096401 	lui	t1,0x6401
640061d0:	2528c254 	addiu	t0,t1,-15788
640061d4:	afa30010 	sw	v1,16(sp)
640061d8:	0d002fb9 	jal	6400bee4 <printf>
640061dc:	afa80014 	sw	t0,20(sp)
640061e0:	8fbf0034 	lw	ra,52(sp)
640061e4:	8fb20030 	lw	s2,48(sp)
640061e8:	8fb1002c 	lw	s1,44(sp)
640061ec:	8fb00028 	lw	s0,40(sp)
640061f0:	03e00008 	jr	ra
640061f4:	27bd0038 	addiu	sp,sp,56
640061f8:	0d00183b 	jal	640060ec <_com_delete_dialog>
640061fc:	00000000 	nop
64006200:	24070003 	li	a3,3
64006204:	24060001 	li	a2,1
64006208:	12060027 	beq	s0,a2,640062a8 <_com_dialog_cb+0x164>
6400620c:	afa70018 	sw	a3,24(sp)
64006210:	8e29e540 	lw	t1,-6848(s1)
64006214:	8d240034 	lw	a0,52(t1)
64006218:	908e001e 	lbu	t6,30(a0)
6400621c:	908d001d 	lbu	t5,29(a0)
64006220:	000e6200 	sll	t4,t6,0x8
64006224:	018d5825 	or	t3,t4,t5
64006228:	27a40018 	addiu	a0,sp,24
6400622c:	0d0017c2 	jal	64005f08 <com_create_noop_dialog_widget>
64006230:	a7ab001c 	sh	t3,28(sp)
64006234:	240a0001 	li	t2,1
64006238:	104a002a 	beq	v0,t2,640062e4 <_com_dialog_cb+0x1a0>
6400623c:	8e4fe540 	lw	t7,-6848(s2)
64006240:	24040001 	li	a0,1
64006244:	0d002909 	jal	6400a424 <sys_forbid_interrupt_evt>
64006248:	3c106400 	lui	s0,0x6400
6400624c:	26042818 	addiu	a0,s0,10264
64006250:	0d00172e 	jal	64005cb8 <create_thread>
64006254:	00002821 	move	a1,zero
64006258:	8fbf0034 	lw	ra,52(sp)
6400625c:	8fb20030 	lw	s2,48(sp)
64006260:	8fb1002c 	lw	s1,44(sp)
64006264:	8fb00028 	lw	s0,40(sp)
64006268:	03e00008 	jr	ra
6400626c:	27bd0038 	addiu	sp,sp,56
64006270:	2f380002 	sltiu	t8,t9,2
64006274:	1300000f 	beqz	t8,640062b4 <_com_dialog_cb+0x170>
64006278:	00000000 	nop
6400627c:	8c7f000c 	lw	ra,12(v1)
64006280:	17e0ffbf 	bnez	ra,64006180 <_com_dialog_cb+0x3c>
64006284:	8fbf0034 	lw	ra,52(sp)
64006288:	0d00183b 	jal	640060ec <_com_delete_dialog>
6400628c:	00000000 	nop
64006290:	0d00097e 	jal	640025f8 <browser_widget_filelist_exit_fileop_mode>
64006294:	00000000 	nop
64006298:	8e22e540 	lw	v0,-6848(s1)
6400629c:	8c440070 	lw	a0,112(v0)
640062a0:	1000ffb6 	b	6400617c <_com_dialog_cb+0x38>
640062a4:	ac800004 	sw	zero,4(a0)
640062a8:	8e28e540 	lw	t0,-6848(s1)
640062ac:	1000ffda 	b	64006218 <_com_dialog_cb+0xd4>
640062b0:	8d040024 	lw	a0,36(t0)
640062b4:	0d002ac1 	jal	6400ab04 <__errno>
640062b8:	00000000 	nop
640062bc:	0d002ab8 	jal	6400aae0 <getpid>
640062c0:	00408821 	move	s1,v0
640062c4:	3c066401 	lui	a2,0x6401
640062c8:	3c036401 	lui	v1,0x6401
640062cc:	8e250000 	lw	a1,0(s1)
640062d0:	24c4c800 	addiu	a0,a2,-14336
640062d4:	2467cedc 	addiu	a3,v1,-12580
640062d8:	00403021 	move	a2,v0
640062dc:	1000ffbb 	b	640061cc <_com_dialog_cb+0x88>
640062e0:	240301d7 	li	v1,471
640062e4:	0d002832 	jal	6400a0c8 <dialog_paint>
640062e8:	8de40078 	lw	a0,120(t7)
640062ec:	0d002f94 	jal	6400be50 <gui_screen_update>
640062f0:	00000000 	nop
640062f4:	1000ffd3 	b	64006244 <_com_dialog_cb+0x100>
640062f8:	24040001 	li	a0,1

640062fc <_scene_browsing_open_theme>:
640062fc:	27bdfbd0 	addiu	sp,sp,-1072
64006300:	afbf042c 	sw	ra,1068(sp)
64006304:	afb10424 	sw	s1,1060(sp)
64006308:	afb00420 	sw	s0,1056(sp)
6400630c:	0d002960 	jal	6400a580 <sty_get_view_rotation>
64006310:	afb20428 	sw	s2,1064(sp)
64006314:	00408821 	move	s1,v0
64006318:	0d002963 	jal	6400a58c <sty_set_screen_rotation>
6400631c:	00402021 	move	a0,v0
64006320:	3a2400b4 	xori	a0,s1,0xb4
64006324:	2c830001 	sltiu	v1,a0,1
64006328:	2e220001 	sltiu	v0,s1,1
6400632c:	00438025 	or	s0,v0,v1
64006330:	1200002e 	beqz	s0,640063ec <_scene_browsing_open_theme+0xf0>
64006334:	3c116401 	lui	s1,0x6401
64006338:	8e28e510 	lw	t0,-6896(s1)
6400633c:	3c075b65 	lui	a3,0x5b65
64006340:	8d04001c 	lw	a0,28(t0)
64006344:	34e592b2 	ori	a1,a3,0x92b2
64006348:	3c126401 	lui	s2,0x6401
6400634c:	0d0028de 	jal	6400a378 <load_scene>
64006350:	8e50e540 	lw	s0,-6848(s2)
64006354:	8e26e510 	lw	a2,-6896(s1)
64006358:	3c057b6f 	lui	a1,0x7b6f
6400635c:	8cc40018 	lw	a0,24(a2)
64006360:	ae020004 	sw	v0,4(s0)
64006364:	34a5cf44 	ori	a1,a1,0xcf44
64006368:	0d0028de 	jal	6400a378 <load_scene>
6400636c:	8e50e540 	lw	s0,-6848(s2)
64006370:	ae020000 	sw	v0,0(s0)
64006374:	8e42e540 	lw	v0,-6848(s2)
64006378:	8c440004 	lw	a0,4(v0)
6400637c:	10800004 	beqz	a0,64006390 <_scene_browsing_open_theme+0x94>
64006380:	00000000 	nop
64006384:	8c4d0000 	lw	t5,0(v0)
64006388:	15a00025 	bnez	t5,64006420 <_scene_browsing_open_theme+0x124>
6400638c:	00000000 	nop
64006390:	0d002ac1 	jal	6400ab04 <__errno>
64006394:	2412031b 	li	s2,795
64006398:	0d002ab8 	jal	6400aae0 <getpid>
6400639c:	00408821 	move	s1,v0
640063a0:	8e250000 	lw	a1,0(s1)
640063a4:	3c196401 	lui	t9,0x6401
640063a8:	3c186401 	lui	t8,0x6401
640063ac:	3c0f6401 	lui	t7,0x6401
640063b0:	25eec264 	addiu	t6,t7,-15772
640063b4:	2724cf38 	addiu	a0,t9,-12488
640063b8:	00403021 	move	a2,v0
640063bc:	2707cedc 	addiu	a3,t8,-12580
640063c0:	afb20010 	sw	s2,16(sp)
640063c4:	0d002fb9 	jal	6400bee4 <printf>
640063c8:	afae0014 	sw	t6,20(sp)
640063cc:	00001821 	move	v1,zero
640063d0:	8fbf042c 	lw	ra,1068(sp)
640063d4:	8fb20428 	lw	s2,1064(sp)
640063d8:	8fb10424 	lw	s1,1060(sp)
640063dc:	8fb00420 	lw	s0,1056(sp)
640063e0:	00601021 	move	v0,v1
640063e4:	03e00008 	jr	ra
640063e8:	27bd0430 	addiu	sp,sp,1072
640063ec:	8e2ce510 	lw	t4,-6896(s1)
640063f0:	3c0b220f 	lui	t3,0x220f
640063f4:	8d84001c 	lw	a0,28(t4)
640063f8:	3565bd5a 	ori	a1,t3,0xbd5a
640063fc:	3c126401 	lui	s2,0x6401
64006400:	0d0028de 	jal	6400a378 <load_scene>
64006404:	8e50e540 	lw	s0,-6848(s2)
64006408:	8e2ae510 	lw	t2,-6896(s1)
6400640c:	3c09532a 	lui	t1,0x532a
64006410:	8d440018 	lw	a0,24(t2)
64006414:	35258798 	ori	a1,t1,0x8798
64006418:	1000ffd3 	b	64006368 <_scene_browsing_open_theme+0x6c>
6400641c:	ae020004 	sw	v0,4(s0)
64006420:	0d002951 	jal	6400a544 <sty_set_common_scene>
64006424:	00000000 	nop
64006428:	3c046401 	lui	a0,0x6401
6400642c:	8c82e540 	lw	v0,-6848(a0)
64006430:	0d00294b 	jal	6400a52c <sty_set_app_scene>
64006434:	8c440000 	lw	a0,0(v0)
64006438:	0d0028fa 	jal	6400a3e8 <sys_get_common_theme_res_dir>
6400643c:	00000000 	nop
64006440:	3c036401 	lui	v1,0x6401
64006444:	2470cf88 	addiu	s0,v1,-12408
64006448:	3c1f6401 	lui	ra,0x6401
6400644c:	27a40020 	addiu	a0,sp,32
64006450:	00403021 	move	a2,v0
64006454:	27e7cc9c 	addiu	a3,ra,-13156
64006458:	0d002b1d 	jal	6400ac74 <sprintf>
6400645c:	02002821 	move	a1,s0
64006460:	0d002930 	jal	6400a4c0 <sty_open_common_pic_res>
64006464:	27a40020 	addiu	a0,sp,32
64006468:	14400015 	bnez	v0,640064c0 <_scene_browsing_open_theme+0x1c4>
6400646c:	00000000 	nop
64006470:	0d002ac1 	jal	6400ab04 <__errno>
64006474:	00000000 	nop
64006478:	0d002ab8 	jal	6400aae0 <getpid>
6400647c:	00408021 	move	s0,v0
64006480:	3c066401 	lui	a2,0x6401
64006484:	3c076401 	lui	a3,0x6401
64006488:	8e050000 	lw	a1,0(s0)
6400648c:	24c4cf94 	addiu	a0,a2,-12396
64006490:	24e7cedc 	addiu	a3,a3,-12580
64006494:	00403021 	move	a2,v0
64006498:	2403032a 	li	v1,810
6400649c:	3c0d6401 	lui	t5,0x6401
640064a0:	25acc264 	addiu	t4,t5,-15772
640064a4:	27ab0020 	addiu	t3,sp,32
640064a8:	afa30010 	sw	v1,16(sp)
640064ac:	afac0014 	sw	t4,20(sp)
640064b0:	0d002fb9 	jal	6400bee4 <printf>
640064b4:	afab0018 	sw	t3,24(sp)
640064b8:	1000ffc5 	b	640063d0 <_scene_browsing_open_theme+0xd4>
640064bc:	00001821 	move	v1,zero
640064c0:	0d002969 	jal	6400a5a4 <sys_get_app_theme_res_dir>
640064c4:	00000000 	nop
640064c8:	3c086401 	lui	t0,0x6401
640064cc:	02002821 	move	a1,s0
640064d0:	00403021 	move	a2,v0
640064d4:	2507cca8 	addiu	a3,t0,-13144
640064d8:	0d002b1d 	jal	6400ac74 <sprintf>
640064dc:	27a40020 	addiu	a0,sp,32
640064e0:	0d00293c 	jal	6400a4f0 <sty_open_app_pic_res>
640064e4:	27a40020 	addiu	a0,sp,32
640064e8:	1440ffb9 	bnez	v0,640063d0 <_scene_browsing_open_theme+0xd4>
640064ec:	24030001 	li	v1,1
640064f0:	0d002ac1 	jal	6400ab04 <__errno>
640064f4:	00000000 	nop
640064f8:	0d002ab8 	jal	6400aae0 <getpid>
640064fc:	00409021 	move	s2,v0
64006500:	3c0a6401 	lui	t2,0x6401
64006504:	3c096401 	lui	t1,0x6401
64006508:	8e450000 	lw	a1,0(s2)
6400650c:	2544cf94 	addiu	a0,t2,-12396
64006510:	00403021 	move	a2,v0
64006514:	2527cedc 	addiu	a3,t1,-12580
64006518:	1000ffe0 	b	6400649c <_scene_browsing_open_theme+0x1a0>
6400651c:	24030334 	li	v1,820

64006520 <_scene_browsing_close_theme>:
64006520:	27bdffe0 	addiu	sp,sp,-32
64006524:	afbf001c 	sw	ra,28(sp)
64006528:	afb00018 	sw	s0,24(sp)
6400652c:	3c106401 	lui	s0,0x6401
64006530:	8e05e540 	lw	a1,-6848(s0)
64006534:	0d0028e2 	jal	6400a388 <free_scene>
64006538:	8ca40004 	lw	a0,4(a1)
6400653c:	8e03e540 	lw	v1,-6848(s0)
64006540:	8c640000 	lw	a0,0(v1)
64006544:	0d0028e2 	jal	6400a388 <free_scene>
64006548:	ac600004 	sw	zero,4(v1)
6400654c:	8e02e540 	lw	v0,-6848(s0)
64006550:	0d002936 	jal	6400a4d8 <sty_close_common_pic_res>
64006554:	ac400000 	sw	zero,0(v0)
64006558:	14400017 	bnez	v0,640065b8 <_scene_browsing_close_theme+0x98>
6400655c:	00000000 	nop
64006560:	0d002ac1 	jal	6400ab04 <__errno>
64006564:	00000000 	nop
64006568:	0d002ab8 	jal	6400aae0 <getpid>
6400656c:	00408021 	move	s0,v0
64006570:	3c046401 	lui	a0,0x6401
64006574:	3c076401 	lui	a3,0x6401
64006578:	8e050000 	lw	a1,0(s0)
6400657c:	2484cfc8 	addiu	a0,a0,-12344
64006580:	00403021 	move	a2,v0
64006584:	24e7cedc 	addiu	a3,a3,-12580
64006588:	24030344 	li	v1,836
6400658c:	3c0a6401 	lui	t2,0x6401
64006590:	2549c280 	addiu	t1,t2,-15744
64006594:	afa30010 	sw	v1,16(sp)
64006598:	0d002fb9 	jal	6400bee4 <printf>
6400659c:	afa90014 	sw	t1,20(sp)
640065a0:	00001821 	move	v1,zero
640065a4:	8fbf001c 	lw	ra,28(sp)
640065a8:	8fb00018 	lw	s0,24(sp)
640065ac:	00601021 	move	v0,v1
640065b0:	03e00008 	jr	ra
640065b4:	27bd0020 	addiu	sp,sp,32
640065b8:	0d002942 	jal	6400a508 <sty_close_app_pic_res>
640065bc:	00000000 	nop
640065c0:	1440fff8 	bnez	v0,640065a4 <_scene_browsing_close_theme+0x84>
640065c4:	24030001 	li	v1,1
640065c8:	0d002ac1 	jal	6400ab04 <__errno>
640065cc:	00000000 	nop
640065d0:	0d002ab8 	jal	6400aae0 <getpid>
640065d4:	00408021 	move	s0,v0
640065d8:	3c066401 	lui	a2,0x6401
640065dc:	3c086401 	lui	t0,0x6401
640065e0:	8e050000 	lw	a1,0(s0)
640065e4:	24c4d014 	addiu	a0,a2,-12268
640065e8:	2507cedc 	addiu	a3,t0,-12580
640065ec:	00403021 	move	a2,v0
640065f0:	1000ffe6 	b	6400658c <_scene_browsing_close_theme+0x6c>
640065f4:	2403034a 	li	v1,842

640065f8 <_scene_browsing_open_str_res>:
640065f8:	27bdfbd0 	addiu	sp,sp,-1072
640065fc:	afbf0428 	sw	ra,1064(sp)
64006600:	afb10424 	sw	s1,1060(sp)
64006604:	0d0028fd 	jal	6400a3f4 <sys_get_common_string_res_dir>
64006608:	afb00420 	sw	s0,1056(sp)
6400660c:	0d00296f 	jal	6400a5bc <sys_get_cur_language_codes>
64006610:	00408021 	move	s0,v0
64006614:	3c036401 	lui	v1,0x6401
64006618:	2471d05c 	addiu	s1,v1,-12196
6400661c:	3c076401 	lui	a3,0x6401
64006620:	27a40020 	addiu	a0,sp,32
64006624:	02003021 	move	a2,s0
64006628:	24e7cc9c 	addiu	a3,a3,-13156
6400662c:	02202821 	move	a1,s1
64006630:	0d002b1d 	jal	6400ac74 <sprintf>
64006634:	afa20010 	sw	v0,16(sp)
64006638:	0d002933 	jal	6400a4cc <sty_open_common_str_res>
6400663c:	27a40020 	addiu	a0,sp,32
64006640:	14400019 	bnez	v0,640066a8 <_scene_browsing_open_str_res+0xb0>
64006644:	00000000 	nop
64006648:	0d002ac1 	jal	6400ab04 <__errno>
6400664c:	00000000 	nop
64006650:	0d002ab8 	jal	6400aae0 <getpid>
64006654:	00408821 	move	s1,v0
64006658:	00403021 	move	a2,v0
6400665c:	3c046401 	lui	a0,0x6401
64006660:	3c026401 	lui	v0,0x6401
64006664:	8e250000 	lw	a1,0(s1)
64006668:	2484cf94 	addiu	a0,a0,-12396
6400666c:	2447cedc 	addiu	a3,v0,-12580
64006670:	2403035b 	li	v1,859
64006674:	3c0c6401 	lui	t4,0x6401
64006678:	27aa0020 	addiu	t2,sp,32
6400667c:	258bc29c 	addiu	t3,t4,-15716
64006680:	afa30010 	sw	v1,16(sp)
64006684:	afab0014 	sw	t3,20(sp)
64006688:	0d002fb9 	jal	6400bee4 <printf>
6400668c:	afaa0018 	sw	t2,24(sp)
64006690:	8fbf0428 	lw	ra,1064(sp)
64006694:	8fb10424 	lw	s1,1060(sp)
64006698:	8fb00420 	lw	s0,1056(sp)
6400669c:	00001021 	move	v0,zero
640066a0:	03e00008 	jr	ra
640066a4:	27bd0430 	addiu	sp,sp,1072
640066a8:	0d00296c 	jal	6400a5b0 <sys_get_app_string_res_dir>
640066ac:	00000000 	nop
640066b0:	0d00296f 	jal	6400a5bc <sys_get_cur_language_codes>
640066b4:	00408021 	move	s0,v0
640066b8:	3c086401 	lui	t0,0x6401
640066bc:	02202821 	move	a1,s1
640066c0:	02003021 	move	a2,s0
640066c4:	2507cca8 	addiu	a3,t0,-13144
640066c8:	27a40020 	addiu	a0,sp,32
640066cc:	0d002b1d 	jal	6400ac74 <sprintf>
640066d0:	afa20010 	sw	v0,16(sp)
640066d4:	0d00293f 	jal	6400a4fc <sty_open_app_str_res>
640066d8:	27a40020 	addiu	a0,sp,32
640066dc:	1440000d 	bnez	v0,64006714 <_scene_browsing_open_str_res+0x11c>
640066e0:	24040001 	li	a0,1
640066e4:	0d002ac1 	jal	6400ab04 <__errno>
640066e8:	00000000 	nop
640066ec:	0d002ab8 	jal	6400aae0 <getpid>
640066f0:	00408821 	move	s1,v0
640066f4:	3c066401 	lui	a2,0x6401
640066f8:	3c096401 	lui	t1,0x6401
640066fc:	8e250000 	lw	a1,0(s1)
64006700:	24c4cf94 	addiu	a0,a2,-12396
64006704:	2527cedc 	addiu	a3,t1,-12580
64006708:	00403021 	move	a2,v0
6400670c:	1000ffd9 	b	64006674 <_scene_browsing_open_str_res+0x7c>
64006710:	24030365 	li	v1,869
64006714:	0d002954 	jal	6400a550 <sty_set_text_encoding>
64006718:	00000000 	nop
6400671c:	0d002972 	jal	6400a5c8 <sys_get_cur_language_id>
64006720:	00000000 	nop
64006724:	0d002f88 	jal	6400be20 <gui_set_language_mode>
64006728:	00402021 	move	a0,v0
6400672c:	8fbf0428 	lw	ra,1064(sp)
64006730:	8fb10424 	lw	s1,1060(sp)
64006734:	8fb00420 	lw	s0,1056(sp)
64006738:	24020001 	li	v0,1
6400673c:	03e00008 	jr	ra
64006740:	27bd0430 	addiu	sp,sp,1072

64006744 <_scene_browsing_close_str_res>:
64006744:	27bdffe0 	addiu	sp,sp,-32
64006748:	afbf001c 	sw	ra,28(sp)
6400674c:	0d002939 	jal	6400a4e4 <sty_close_common_str_res>
64006750:	afb00018 	sw	s0,24(sp)
64006754:	14400017 	bnez	v0,640067b4 <_scene_browsing_close_str_res+0x70>
64006758:	00000000 	nop
6400675c:	0d002ac1 	jal	6400ab04 <__errno>
64006760:	00000000 	nop
64006764:	0d002ab8 	jal	6400aae0 <getpid>
64006768:	00408021 	move	s0,v0
6400676c:	3c046401 	lui	a0,0x6401
64006770:	3c076401 	lui	a3,0x6401
64006774:	8e050000 	lw	a1,0(s0)
64006778:	2484d06c 	addiu	a0,a0,-12180
6400677c:	00403021 	move	a2,v0
64006780:	24e7cedc 	addiu	a3,a3,-12580
64006784:	24030373 	li	v1,883
64006788:	3c096401 	lui	t1,0x6401
6400678c:	2528c2bc 	addiu	t0,t1,-15684
64006790:	afa30010 	sw	v1,16(sp)
64006794:	0d002fb9 	jal	6400bee4 <printf>
64006798:	afa80014 	sw	t0,20(sp)
6400679c:	00001821 	move	v1,zero
640067a0:	8fbf001c 	lw	ra,28(sp)
640067a4:	8fb00018 	lw	s0,24(sp)
640067a8:	00601021 	move	v0,v1
640067ac:	03e00008 	jr	ra
640067b0:	27bd0020 	addiu	sp,sp,32
640067b4:	0d002948 	jal	6400a520 <sty_close_app_str_res>
640067b8:	00000000 	nop
640067bc:	1440fff8 	bnez	v0,640067a0 <_scene_browsing_close_str_res+0x5c>
640067c0:	24030001 	li	v1,1
640067c4:	0d002ac1 	jal	6400ab04 <__errno>
640067c8:	00000000 	nop
640067cc:	0d002ab8 	jal	6400aae0 <getpid>
640067d0:	00408021 	move	s0,v0
640067d4:	00403021 	move	a2,v0
640067d8:	3c036401 	lui	v1,0x6401
640067dc:	3c026401 	lui	v0,0x6401
640067e0:	8e050000 	lw	a1,0(s0)
640067e4:	2464d0b4 	addiu	a0,v1,-12108
640067e8:	2447cedc 	addiu	a3,v0,-12580
640067ec:	1000ffe6 	b	64006788 <_scene_browsing_close_str_res+0x44>
640067f0:	24030379 	li	v1,889

640067f4 <_scene_browsing_load_resources>:
640067f4:	27bdffd8 	addiu	sp,sp,-40
640067f8:	afb10014 	sw	s1,20(sp)
640067fc:	3c116401 	lui	s1,0x6401
64006800:	afb3001c 	sw	s3,28(sp)
64006804:	8e33e540 	lw	s3,-6848(s1)
64006808:	afbf0020 	sw	ra,32(sp)
6400680c:	afb20018 	sw	s2,24(sp)
64006810:	afb00010 	sw	s0,16(sp)
64006814:	3c08d344 	lui	t0,0xd344
64006818:	8e640004 	lw	a0,4(s3)
6400681c:	0d0028e6 	jal	6400a398 <get_scene_child>
64006820:	350592b2 	ori	a1,t0,0x92b2
64006824:	8e32e540 	lw	s2,-6848(s1)
64006828:	3c074c49 	lui	a3,0x4c49
6400682c:	8e440000 	lw	a0,0(s2)
64006830:	34e5b0e3 	ori	a1,a3,0xb0e3
64006834:	0d0028e6 	jal	6400a398 <get_scene_child>
64006838:	ae620010 	sw	v0,16(s3)
6400683c:	8e30e540 	lw	s0,-6848(s1)
64006840:	3c069fb1 	lui	a2,0x9fb1
64006844:	8e040000 	lw	a0,0(s0)
64006848:	34c5cbbd 	ori	a1,a2,0xcbbd
6400684c:	0d0028e6 	jal	6400a398 <get_scene_child>
64006850:	ae420014 	sw	v0,20(s2)
64006854:	8e33e540 	lw	s3,-6848(s1)
64006858:	3c035f66 	lui	v1,0x5f66
6400685c:	8e640000 	lw	a0,0(s3)
64006860:	346544c8 	ori	a1,v1,0x44c8
64006864:	0d0028e6 	jal	6400a398 <get_scene_child>
64006868:	ae020018 	sw	v0,24(s0)
6400686c:	8e30e540 	lw	s0,-6848(s1)
64006870:	ae620060 	sw	v0,96(s3)
64006874:	8e040000 	lw	a0,0(s0)
64006878:	3c0203b9 	lui	v0,0x3b9
6400687c:	0d0028e6 	jal	6400a398 <get_scene_child>
64006880:	3445ee62 	ori	a1,v0,0xee62
64006884:	8e25e540 	lw	a1,-6848(s1)
64006888:	3c1fbc7a 	lui	ra,0xbc7a
6400688c:	8ca40000 	lw	a0,0(a1)
64006890:	37e55c4d 	ori	a1,ra,0x5c4d
64006894:	0d0028e6 	jal	6400a398 <get_scene_child>
64006898:	ae020064 	sw	v0,100(s0)
6400689c:	3c19a721 	lui	t9,0xa721
640068a0:	37256282 	ori	a1,t9,0x6282
640068a4:	8e32e540 	lw	s2,-6848(s1)
640068a8:	00402021 	move	a0,v0
640068ac:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640068b0:	00408021 	move	s0,v0
640068b4:	3c189577 	lui	t8,0x9577
640068b8:	37055052 	ori	a1,t8,0x5052
640068bc:	8e33e540 	lw	s3,-6848(s1)
640068c0:	02002021 	move	a0,s0
640068c4:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640068c8:	ae420020 	sw	v0,32(s2)
640068cc:	3c0fa181 	lui	t7,0xa181
640068d0:	35e5e6be 	ori	a1,t7,0xe6be
640068d4:	8e32e540 	lw	s2,-6848(s1)
640068d8:	02002021 	move	a0,s0
640068dc:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640068e0:	ae620024 	sw	v0,36(s3)
640068e4:	3c0e0104 	lui	t6,0x104
640068e8:	35c56add 	ori	a1,t6,0x6add
640068ec:	8e33e540 	lw	s3,-6848(s1)
640068f0:	02002021 	move	a0,s0
640068f4:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640068f8:	ae420028 	sw	v0,40(s2)
640068fc:	3c0d9779 	lui	t5,0x9779
64006900:	35a5bd12 	ori	a1,t5,0xbd12
64006904:	8e32e540 	lw	s2,-6848(s1)
64006908:	02002021 	move	a0,s0
6400690c:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64006910:	ae62002c 	sw	v0,44(s3)
64006914:	3c0c5add 	lui	t4,0x5add
64006918:	358563ae 	ori	a1,t4,0x63ae
6400691c:	8e33e540 	lw	s3,-6848(s1)
64006920:	02002021 	move	a0,s0
64006924:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64006928:	ae420030 	sw	v0,48(s2)
6400692c:	3c0b3c12 	lui	t3,0x3c12
64006930:	3565f3ae 	ori	a1,t3,0xf3ae
64006934:	8e32e540 	lw	s2,-6848(s1)
64006938:	02002021 	move	a0,s0
6400693c:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64006940:	ae620034 	sw	v0,52(s3)
64006944:	3c0ae6f4 	lui	t2,0xe6f4
64006948:	3545c32d 	ori	a1,t2,0xc32d
6400694c:	8e33e540 	lw	s3,-6848(s1)
64006950:	02002021 	move	a0,s0
64006954:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64006958:	ae420038 	sw	v0,56(s2)
6400695c:	3c0990d7 	lui	t1,0x90d7
64006960:	352598ec 	ori	a1,t1,0x98ec
64006964:	8e32e540 	lw	s2,-6848(s1)
64006968:	02002021 	move	a0,s0
6400696c:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64006970:	ae62003c 	sw	v0,60(s3)
64006974:	3c08ef80 	lui	t0,0xef80
64006978:	35057704 	ori	a1,t0,0x7704
6400697c:	8e33e540 	lw	s3,-6848(s1)
64006980:	02002021 	move	a0,s0
64006984:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64006988:	ae420040 	sw	v0,64(s2)
6400698c:	3c07ea1e 	lui	a3,0xea1e
64006990:	34e5b9d0 	ori	a1,a3,0xb9d0
64006994:	8e32e540 	lw	s2,-6848(s1)
64006998:	02002021 	move	a0,s0
6400699c:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640069a0:	ae620044 	sw	v0,68(s3)
640069a4:	3c064f7e 	lui	a2,0x4f7e
640069a8:	34c58eab 	ori	a1,a2,0x8eab
640069ac:	8e33e540 	lw	s3,-6848(s1)
640069b0:	02002021 	move	a0,s0
640069b4:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640069b8:	ae420048 	sw	v0,72(s2)
640069bc:	3c041d90 	lui	a0,0x1d90
640069c0:	8e32e540 	lw	s2,-6848(s1)
640069c4:	34857385 	ori	a1,a0,0x7385
640069c8:	ae62004c 	sw	v0,76(s3)
640069cc:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640069d0:	02002021 	move	a0,s0
640069d4:	3c03535d 	lui	v1,0x535d
640069d8:	34658e97 	ori	a1,v1,0x8e97
640069dc:	8e33e540 	lw	s3,-6848(s1)
640069e0:	02002021 	move	a0,s0
640069e4:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
640069e8:	ae420050 	sw	v0,80(s2)
640069ec:	ae620054 	sw	v0,84(s3)
640069f0:	3c024128 	lui	v0,0x4128
640069f4:	8e32e540 	lw	s2,-6848(s1)
640069f8:	02002021 	move	a0,s0
640069fc:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64006a00:	344508ab 	ori	a1,v0,0x8ab
64006a04:	3c0503de 	lui	a1,0x3de
64006a08:	8e33e540 	lw	s3,-6848(s1)
64006a0c:	ae420058 	sw	v0,88(s2)
64006a10:	02002021 	move	a0,s0
64006a14:	0d0028ea 	jal	6400a3a8 <get_resgroup_child>
64006a18:	34a539e8 	ori	a1,a1,0x39e8
64006a1c:	ae62005c 	sw	v0,92(s3)
64006a20:	8fbf0020 	lw	ra,32(sp)
64006a24:	8fb3001c 	lw	s3,28(sp)
64006a28:	8fb20018 	lw	s2,24(sp)
64006a2c:	8fb10014 	lw	s1,20(sp)
64006a30:	8fb00010 	lw	s0,16(sp)
64006a34:	03e00008 	jr	ra
64006a38:	27bd0028 	addiu	sp,sp,40

64006a3c <_scene_browsing_quit>:
64006a3c:	27bdffe8 	addiu	sp,sp,-24
64006a40:	afbf0010 	sw	ra,16(sp)
64006a44:	0d00292a 	jal	6400a4a8 <exit_msg_loop>
64006a48:	00000000 	nop
64006a4c:	3c026401 	lui	v0,0x6401
64006a50:	8c43e540 	lw	v1,-6848(v0)
64006a54:	8fbf0010 	lw	ra,16(sp)
64006a58:	27bd0018 	addiu	sp,sp,24
64006a5c:	03e00008 	jr	ra
64006a60:	ac600088 	sw	zero,136(v1)

64006a64 <_com_filelist_cb>:
64006a64:	27bdff48 	addiu	sp,sp,-184
64006a68:	2ca20006 	sltiu	v0,a1,6
64006a6c:	afb200a8 	sw	s2,168(sp)
64006a70:	afbf00b0 	sw	ra,176(sp)
64006a74:	afb300ac 	sw	s3,172(sp)
64006a78:	afb100a4 	sw	s1,164(sp)
64006a7c:	afb000a0 	sw	s0,160(sp)
64006a80:	10400043 	beqz	v0,64006b90 <_com_filelist_cb+0x12c>
64006a84:	00809021 	move	s2,a0
64006a88:	3c076401 	lui	a3,0x6401
64006a8c:	00053080 	sll	a2,a1,0x2
64006a90:	24e3c2f8 	addiu	v1,a3,-15624
64006a94:	00c32821 	addu	a1,a2,v1
64006a98:	8ca40000 	lw	a0,0(a1)
64006a9c:	00800008 	jr	a0
64006aa0:	00000000 	nop
64006aa4:	146000f4 	bnez	v1,64006e78 <_com_filelist_cb+0x414>
64006aa8:	3c126401 	lui	s2,0x6401
64006aac:	8e50e540 	lw	s0,-6848(s2)
64006ab0:	8e0e0074 	lw	t6,116(s0)
64006ab4:	15c00037 	bnez	t6,64006b94 <_com_filelist_cb+0x130>
64006ab8:	8fbf00b0 	lw	ra,176(sp)
64006abc:	0d0015a0 	jal	64005680 <browser_browsing_widget_option_create>
64006ac0:	00002021 	move	a0,zero
64006ac4:	8e58e540 	lw	t8,-6848(s2)
64006ac8:	ae020074 	sw	v0,116(s0)
64006acc:	8f0f0074 	lw	t7,116(t8)
64006ad0:	11e00104 	beqz	t7,64006ee4 <_com_filelist_cb+0x480>
64006ad4:	27b00038 	addiu	s0,sp,56
64006ad8:	02003021 	move	a2,s0
64006adc:	00002821 	move	a1,zero
64006ae0:	0d002981 	jal	6400a604 <fusion_get_config>
64006ae4:	24040002 	li	a0,2
64006ae8:	0d002984 	jal	6400a610 <fusion_set_effect>
64006aec:	02002021 	move	a0,s0
64006af0:	8e4ae540 	lw	t2,-6848(s2)
64006af4:	27a50058 	addiu	a1,sp,88
64006af8:	8d490074 	lw	t1,116(t2)
64006afc:	0d00290f 	jal	6400a43c <canvas_get_info>
64006b00:	8d240004 	lw	a0,4(t1)
64006b04:	8fa8005c 	lw	t0,92(sp)
64006b08:	8fa30060 	lw	v1,96(sp)
64006b0c:	8fa70064 	lw	a3,100(sp)
64006b10:	8fa60068 	lw	a2,104(sp)
64006b14:	27a40040 	addiu	a0,sp,64
64006b18:	afa80040 	sw	t0,64(sp)
64006b1c:	afa30044 	sw	v1,68(sp)
64006b20:	afa70048 	sw	a3,72(sp)
64006b24:	afa6004c 	sw	a2,76(sp)
64006b28:	afa00050 	sw	zero,80(sp)
64006b2c:	0d002978 	jal	6400a5e0 <fusion_set_first_frame>
64006b30:	afa00054 	sw	zero,84(sp)
64006b34:	8e45e540 	lw	a1,-6848(s2)
64006b38:	0d0015e4 	jal	64005790 <browser_browsing_widget_option_paint>
64006b3c:	8ca40074 	lw	a0,116(a1)
64006b40:	8e44e540 	lw	a0,-6848(s2)
64006b44:	27a50088 	addiu	a1,sp,136
64006b48:	8c930074 	lw	s3,116(a0)
64006b4c:	0d00290f 	jal	6400a43c <canvas_get_info>
64006b50:	8e640004 	lw	a0,4(s3)
64006b54:	8fa2008c 	lw	v0,140(sp)
64006b58:	8fbf0090 	lw	ra,144(sp)
64006b5c:	8fb90094 	lw	t9,148(sp)
64006b60:	8fb00098 	lw	s0,152(sp)
64006b64:	8fb2009c 	lw	s2,156(sp)
64006b68:	27a40070 	addiu	a0,sp,112
64006b6c:	afa20070 	sw	v0,112(sp)
64006b70:	afbf0074 	sw	ra,116(sp)
64006b74:	afb90078 	sw	t9,120(sp)
64006b78:	afb0007c 	sw	s0,124(sp)
64006b7c:	afb20080 	sw	s2,128(sp)
64006b80:	0d00297b 	jal	6400a5ec <fusion_set_last_frame>
64006b84:	afb10084 	sw	s1,132(sp)
64006b88:	0d00297e 	jal	6400a5f8 <fusion_display>
64006b8c:	00002021 	move	a0,zero
64006b90:	8fbf00b0 	lw	ra,176(sp)
64006b94:	8fb300ac 	lw	s3,172(sp)
64006b98:	8fb200a8 	lw	s2,168(sp)
64006b9c:	8fb100a4 	lw	s1,164(sp)
64006ba0:	8fb000a0 	lw	s0,160(sp)
64006ba4:	03e00008 	jr	ra
64006ba8:	27bd00b8 	addiu	sp,sp,184
64006bac:	3c106401 	lui	s0,0x6401
64006bb0:	8e0de540 	lw	t5,-6848(s0)
64006bb4:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
64006bb8:	8da40074 	lw	a0,116(t5)
64006bbc:	0d00183b 	jal	640060ec <_com_delete_dialog>
64006bc0:	00000000 	nop
64006bc4:	8e0ce540 	lw	t4,-6848(s0)
64006bc8:	8d840080 	lw	a0,128(t4)
64006bcc:	1480006d 	bnez	a0,64006d84 <_com_filelist_cb+0x320>
64006bd0:	00000000 	nop
64006bd4:	8e580004 	lw	t8,4(s2)
64006bd8:	270fffff 	addiu	t7,t8,-1
64006bdc:	2df30002 	sltiu	s3,t7,2
64006be0:	16600064 	bnez	s3,64006d74 <_com_filelist_cb+0x310>
64006be4:	00000000 	nop
64006be8:	8e590008 	lw	t9,8(s2)
64006bec:	24120001 	li	s2,1
64006bf0:	5732ffe8 	bnel	t9,s2,64006b94 <_com_filelist_cb+0x130>
64006bf4:	8fbf00b0 	lw	ra,176(sp)
64006bf8:	0d000711 	jal	64001c44 <browser_widget_filelist_toggle_select_mode>
64006bfc:	00000000 	nop
64006c00:	1000ffe4 	b	64006b94 <_com_filelist_cb+0x130>
64006c04:	8fbf00b0 	lw	ra,176(sp)
64006c08:	0d002737 	jal	64009cdc <find_open_app>
64006c0c:	8e440020 	lw	a0,32(s2)
64006c10:	10400004 	beqz	v0,64006c24 <_com_filelist_cb+0x1c0>
64006c14:	00409821 	move	s3,v0
64006c18:	8c4b0004 	lw	t3,4(v0)
64006c1c:	5560005e 	bnezl	t3,64006d98 <_com_filelist_cb+0x334>
64006c20:	3c046401 	lui	a0,0x6401
64006c24:	3c0c6401 	lui	t4,0x6401
64006c28:	8d8be540 	lw	t3,-6848(t4)
64006c2c:	240a0004 	li	t2,4
64006c30:	8d69005c 	lw	t1,92(t3)
64006c34:	afaa0028 	sw	t2,40(sp)
64006c38:	9128001e 	lbu	t0,30(t1)
64006c3c:	9123001d 	lbu	v1,29(t1)
64006c40:	00083a00 	sll	a3,t0,0x8
64006c44:	00e33025 	or	a2,a3,v1
64006c48:	27a40028 	addiu	a0,sp,40
64006c4c:	0d00283e 	jal	6400a0f8 <dialog_modal>
64006c50:	a7a6002c 	sh	a2,44(sp)
64006c54:	1000ffcf 	b	64006b94 <_com_filelist_cb+0x130>
64006c58:	8fbf00b0 	lw	ra,176(sp)
64006c5c:	3c0a6401 	lui	t2,0x6401
64006c60:	8d49e540 	lw	t1,-6848(t2)
64006c64:	8d230070 	lw	v1,112(t1)
64006c68:	8c680004 	lw	t0,4(v1)
64006c6c:	1500002b 	bnez	t0,64006d1c <_com_filelist_cb+0x2b8>
64006c70:	00000000 	nop
64006c74:	0d001a8f 	jal	64006a3c <_scene_browsing_quit>
64006c78:	00000000 	nop
64006c7c:	1000ffc5 	b	64006b94 <_com_filelist_cb+0x130>
64006c80:	8fbf00b0 	lw	ra,176(sp)
64006c84:	8e4d0000 	lw	t5,0(s2)
64006c88:	24110001 	li	s1,1
64006c8c:	11b1ff85 	beq	t5,s1,64006aa4 <_com_filelist_cb+0x40>
64006c90:	8e430004 	lw	v1,4(s2)
64006c94:	10710088 	beq	v1,s1,64006eb8 <_com_filelist_cb+0x454>
64006c98:	24180002 	li	t8,2
64006c9c:	10780023 	beq	v1,t8,64006d2c <_com_filelist_cb+0x2c8>
64006ca0:	3c106401 	lui	s0,0x6401
64006ca4:	0d002ac1 	jal	6400ab04 <__errno>
64006ca8:	00000000 	nop
64006cac:	0d002ab8 	jal	6400aae0 <getpid>
64006cb0:	00408021 	move	s0,v0
64006cb4:	3c036401 	lui	v1,0x6401
64006cb8:	3c046401 	lui	a0,0x6401
64006cbc:	8e050000 	lw	a1,0(s0)
64006cc0:	2467cedc 	addiu	a3,v1,-12580
64006cc4:	2484c800 	addiu	a0,a0,-14336
64006cc8:	00403021 	move	a2,v0
64006ccc:	240302b6 	li	v1,694
64006cd0:	3c096401 	lui	t1,0x6401
64006cd4:	2528c2dc 	addiu	t0,t1,-15652
64006cd8:	afa30010 	sw	v1,16(sp)
64006cdc:	0d002fb9 	jal	6400bee4 <printf>
64006ce0:	afa80014 	sw	t0,20(sp)
64006ce4:	1000ffab 	b	64006b94 <_com_filelist_cb+0x130>
64006ce8:	8fbf00b0 	lw	ra,176(sp)
64006cec:	8e510000 	lw	s1,0(s2)
64006cf0:	240a0001 	li	t2,1
64006cf4:	162affa7 	bne	s1,t2,64006b94 <_com_filelist_cb+0x130>
64006cf8:	8fbf00b0 	lw	ra,176(sp)
64006cfc:	8e4b0004 	lw	t3,4(s2)
64006d00:	1560ffa5 	bnez	t3,64006b98 <_com_filelist_cb+0x134>
64006d04:	8fb300ac 	lw	s3,172(sp)
64006d08:	00002021 	move	a0,zero
64006d0c:	0d0002a7 	jal	64000a9c <opt_delete_process>
64006d10:	24050002 	li	a1,2
64006d14:	1000ff9f 	b	64006b94 <_com_filelist_cb+0x130>
64006d18:	8fbf00b0 	lw	ra,176(sp)
64006d1c:	0d00097e 	jal	640025f8 <browser_widget_filelist_exit_fileop_mode>
64006d20:	ac600004 	sw	zero,4(v1)
64006d24:	1000ff9b 	b	64006b94 <_com_filelist_cb+0x130>
64006d28:	8fbf00b0 	lw	ra,176(sp)
64006d2c:	8e19e540 	lw	t9,-6848(s0)
64006d30:	afa00028 	sw	zero,40(sp)
64006d34:	8f230030 	lw	v1,48(t9)
64006d38:	9066001e 	lbu	a2,30(v1)
64006d3c:	9065001d 	lbu	a1,29(v1)
64006d40:	00061200 	sll	v0,a2,0x8
64006d44:	0045f825 	or	ra,v0,a1
64006d48:	27a40028 	addiu	a0,sp,40
64006d4c:	a7bf002c 	sh	ra,44(sp)
64006d50:	0d001812 	jal	64006048 <_com_create_dialog>
64006d54:	afb10030 	sw	s1,48(sp)
64006d58:	5451ff8e 	bnel	v0,s1,64006b94 <_com_filelist_cb+0x130>
64006d5c:	8fbf00b0 	lw	ra,176(sp)
64006d60:	8e07e540 	lw	a3,-6848(s0)
64006d64:	0d002832 	jal	6400a0c8 <dialog_paint>
64006d68:	8ce40078 	lw	a0,120(a3)
64006d6c:	1000ff89 	b	64006b94 <_com_filelist_cb+0x130>
64006d70:	8fbf00b0 	lw	ra,176(sp)
64006d74:	0d00097e 	jal	640025f8 <browser_widget_filelist_exit_fileop_mode>
64006d78:	00000000 	nop
64006d7c:	1000ff9a 	b	64006be8 <_com_filelist_cb+0x184>
64006d80:	ae400004 	sw	zero,4(s2)
64006d84:	0d0028bf 	jal	6400a2fc <softkeyboard_delete>
64006d88:	00000000 	nop
64006d8c:	8e0ee540 	lw	t6,-6848(s0)
64006d90:	1000ff90 	b	64006bd4 <_com_filelist_cb+0x170>
64006d94:	adc00080 	sw	zero,128(t6)
64006d98:	24060408 	li	a2,1032
64006d9c:	2484e54c 	addiu	a0,a0,-6836
64006da0:	0d002f28 	jal	6400bca0 <memset>
64006da4:	00002821 	move	a1,zero
64006da8:	3c026401 	lui	v0,0x6401
64006dac:	2450e550 	addiu	s0,v0,-6832
64006db0:	8e650004 	lw	a1,4(s3)
64006db4:	0d002dc5 	jal	6400b714 <strcpy>
64006db8:	02002021 	move	a0,s0
64006dbc:	3c1f6401 	lui	ra,0x6401
64006dc0:	27f1d0fc 	addiu	s1,ra,-12036
64006dc4:	02002021 	move	a0,s0
64006dc8:	0d002da7 	jal	6400b69c <strcat>
64006dcc:	02202821 	move	a1,s1
64006dd0:	8e65000c 	lw	a1,12(s3)
64006dd4:	0d002da7 	jal	6400b69c <strcat>
64006dd8:	02002021 	move	a0,s0
64006ddc:	02002021 	move	a0,s0
64006de0:	0d002da7 	jal	6400b69c <strcat>
64006de4:	02202821 	move	a1,s1
64006de8:	3c196401 	lui	t9,0x6401
64006dec:	2731d100 	addiu	s1,t9,-12032
64006df0:	02002021 	move	a0,s0
64006df4:	0d002da7 	jal	6400b69c <strcat>
64006df8:	02202821 	move	a1,s1
64006dfc:	8e45001c 	lw	a1,28(s2)
64006e00:	0d002da7 	jal	6400b69c <strcat>
64006e04:	02002021 	move	a0,s0
64006e08:	8e450020 	lw	a1,32(s2)
64006e0c:	0d002da7 	jal	6400b69c <strcat>
64006e10:	02002021 	move	a0,s0
64006e14:	3c136401 	lui	s3,0x6401
64006e18:	02002021 	move	a0,s0
64006e1c:	0d002da7 	jal	6400b69c <strcat>
64006e20:	02202821 	move	a1,s1
64006e24:	8e78e540 	lw	t8,-6848(s3)
64006e28:	24120003 	li	s2,3
64006e2c:	8f110058 	lw	s1,88(t8)
64006e30:	afb20018 	sw	s2,24(sp)
64006e34:	9230001e 	lbu	s0,30(s1)
64006e38:	922f001d 	lbu	t7,29(s1)
64006e3c:	00107200 	sll	t6,s0,0x8
64006e40:	01cf6825 	or	t5,t6,t7
64006e44:	27a40018 	addiu	a0,sp,24
64006e48:	0d001812 	jal	64006048 <_com_create_dialog>
64006e4c:	a7ad001c 	sh	t5,28(sp)
64006e50:	240c0001 	li	t4,1
64006e54:	104c001d 	beq	v0,t4,64006ecc <_com_filelist_cb+0x468>
64006e58:	8e65e540 	lw	a1,-6848(s3)
64006e5c:	3c136400 	lui	s3,0x6400
64006e60:	26657a08 	addiu	a1,s3,31240
64006e64:	24040001 	li	a0,1
64006e68:	0d002903 	jal	6400a40c <set_single_shot_timer>
64006e6c:	00003021 	move	a2,zero
64006e70:	1000ff48 	b	64006b94 <_com_filelist_cb+0x130>
64006e74:	8fbf00b0 	lw	ra,176(sp)
64006e78:	1071000f 	beq	v1,s1,64006eb8 <_com_filelist_cb+0x454>
64006e7c:	240c0002 	li	t4,2
64006e80:	106cffaa 	beq	v1,t4,64006d2c <_com_filelist_cb+0x2c8>
64006e84:	3c106401 	lui	s0,0x6401
64006e88:	0d002ac1 	jal	6400ab04 <__errno>
64006e8c:	00000000 	nop
64006e90:	0d002ab8 	jal	6400aae0 <getpid>
64006e94:	00409821 	move	s3,v0
64006e98:	3c0e6401 	lui	t6,0x6401
64006e9c:	3c0d6401 	lui	t5,0x6401
64006ea0:	8e650000 	lw	a1,0(s3)
64006ea4:	25c4c800 	addiu	a0,t6,-14336
64006ea8:	00403021 	move	a2,v0
64006eac:	25a7cedc 	addiu	a3,t5,-12580
64006eb0:	1000ff87 	b	64006cd0 <_com_filelist_cb+0x26c>
64006eb4:	24030299 	li	v1,665
64006eb8:	3c106401 	lui	s0,0x6401
64006ebc:	8e0fe540 	lw	t7,-6848(s0)
64006ec0:	afa00028 	sw	zero,40(sp)
64006ec4:	1000ff9c 	b	64006d38 <_com_filelist_cb+0x2d4>
64006ec8:	8de30020 	lw	v1,32(t7)
64006ecc:	0d002832 	jal	6400a0c8 <dialog_paint>
64006ed0:	8ca40078 	lw	a0,120(a1)
64006ed4:	0d002f94 	jal	6400be50 <gui_screen_update>
64006ed8:	3c136400 	lui	s3,0x6400
64006edc:	1000ffe1 	b	64006e64 <_com_filelist_cb+0x400>
64006ee0:	26657a08 	addiu	a1,s3,31240
64006ee4:	0d002ac1 	jal	6400ab04 <__errno>
64006ee8:	3c116401 	lui	s1,0x6401
64006eec:	0d002ab8 	jal	6400aae0 <getpid>
64006ef0:	00409021 	move	s2,v0
64006ef4:	3c0b6401 	lui	t3,0x6401
64006ef8:	8e450000 	lw	a1,0(s2)
64006efc:	2564c800 	addiu	a0,t3,-14336
64006f00:	00403021 	move	a2,v0
64006f04:	2627cedc 	addiu	a3,s1,-12580
64006f08:	1000ff71 	b	64006cd0 <_com_filelist_cb+0x26c>
64006f0c:	2403027d 	li	v1,637

64006f10 <file_op_done>:
64006f10:	27bdffc8 	addiu	sp,sp,-56
64006f14:	afbf0030 	sw	ra,48(sp)
64006f18:	afb1002c 	sw	s1,44(sp)
64006f1c:	afb00028 	sw	s0,40(sp)
64006f20:	3c026401 	lui	v0,0x6401
64006f24:	8c43e0cc 	lw	v1,-7988(v0)
64006f28:	24050001 	li	a1,1
64006f2c:	10650052 	beq	v1,a1,64007078 <file_op_done+0x168>
64006f30:	3c076401 	lui	a3,0x6401
64006f34:	8ceae954 	lw	t2,-5804(a3)
64006f38:	24060002 	li	a2,2
64006f3c:	2409001c 	li	t1,28
64006f40:	1149005f 	beq	t2,t1,640070c0 <file_op_done+0x1b0>
64006f44:	afa60018 	sw	a2,24(sp)
64006f48:	3c116401 	lui	s1,0x6401
64006f4c:	8e24e540 	lw	a0,-6848(s1)
64006f50:	8c990070 	lw	t9,112(a0)
64006f54:	8f230004 	lw	v1,4(t9)
64006f58:	50650089 	beql	v1,a1,64007180 <file_op_done+0x270>
64006f5c:	8c82002c 	lw	v0,44(a0)
64006f60:	1066009e 	beq	v1,a2,640071dc <file_op_done+0x2cc>
64006f64:	241f0003 	li	ra,3
64006f68:	507f008b 	beql	v1,ra,64007198 <file_op_done+0x288>
64006f6c:	8c82004c 	lw	v0,76(a0)
64006f70:	0d002ac1 	jal	6400ab04 <__errno>
64006f74:	00000000 	nop
64006f78:	0d002ab8 	jal	6400aae0 <getpid>
64006f7c:	00408021 	move	s0,v0
64006f80:	3c086401 	lui	t0,0x6401
64006f84:	3c076401 	lui	a3,0x6401
64006f88:	8e050000 	lw	a1,0(s0)
64006f8c:	2504c800 	addiu	a0,t0,-14336
64006f90:	00403021 	move	a2,v0
64006f94:	24e7cedc 	addiu	a3,a3,-12580
64006f98:	240300c0 	li	v1,192
64006f9c:	3c0a6401 	lui	t2,0x6401
64006fa0:	2549c310 	addiu	t1,t2,-15600
64006fa4:	afa30010 	sw	v1,16(sp)
64006fa8:	0d002fb9 	jal	6400bee4 <printf>
64006fac:	afa90014 	sw	t1,20(sp)
64006fb0:	0d002909 	jal	6400a424 <sys_forbid_interrupt_evt>
64006fb4:	00002021 	move	a0,zero
64006fb8:	8e24e540 	lw	a0,-6848(s1)
64006fbc:	8c8d0070 	lw	t5,112(a0)
64006fc0:	8da30004 	lw	v1,4(t5)
64006fc4:	246cffff 	addiu	t4,v1,-1
64006fc8:	2d8b0002 	sltiu	t3,t4,2
64006fcc:	1160004e 	beqz	t3,64007108 <file_op_done+0x1f8>
64006fd0:	240e0003 	li	t6,3
64006fd4:	0d00097e 	jal	640025f8 <browser_widget_filelist_exit_fileop_mode>
64006fd8:	00000000 	nop
64006fdc:	8e24e540 	lw	a0,-6848(s1)
64006fe0:	8c980070 	lw	t8,112(a0)
64006fe4:	24100001 	li	s0,1
64006fe8:	0d00183b 	jal	640060ec <_com_delete_dialog>
64006fec:	af000004 	sw	zero,4(t8)
64006ff0:	8e2fe540 	lw	t7,-6848(s1)
64006ff4:	8de40070 	lw	a0,112(t7)
64006ff8:	8c910008 	lw	s1,8(a0)
64006ffc:	1630004c 	bne	s1,s0,64007130 <file_op_done+0x220>
64007000:	00000000 	nop
64007004:	0d000711 	jal	64001c44 <browser_widget_filelist_toggle_select_mode>
64007008:	00000000 	nop
6400700c:	0d0017c2 	jal	64005f08 <com_create_noop_dialog_widget>
64007010:	27a40018 	addiu	a0,sp,24
64007014:	1450004a 	bne	v0,s0,64007140 <file_op_done+0x230>
64007018:	3c1f6401 	lui	ra,0x6401
6400701c:	8ff9e540 	lw	t9,-6848(ra)
64007020:	0d002832 	jal	6400a0c8 <dialog_paint>
64007024:	8f240078 	lw	a0,120(t9)
64007028:	0d002f94 	jal	6400be50 <gui_screen_update>
6400702c:	00000000 	nop
64007030:	0d002af1 	jal	6400abc4 <sleep>
64007034:	24040001 	li	a0,1
64007038:	0d00183b 	jal	640060ec <_com_delete_dialog>
6400703c:	00000000 	nop
64007040:	3c056401 	lui	a1,0x6401
64007044:	8ca6e548 	lw	a2,-6840(a1)
64007048:	3c026401 	lui	v0,0x6401
6400704c:	3c036401 	lui	v1,0x6401
64007050:	ac40e53c 	sw	zero,-6852(v0)
64007054:	14d00045 	bne	a2,s0,6400716c <file_op_done+0x25c>
64007058:	ac60e538 	sw	zero,-6856(v1)
6400705c:	0d001a8f 	jal	64006a3c <_scene_browsing_quit>
64007060:	00000000 	nop
64007064:	8fbf0030 	lw	ra,48(sp)
64007068:	8fb1002c 	lw	s1,44(sp)
6400706c:	8fb00028 	lw	s0,40(sp)
64007070:	03e00008 	jr	ra
64007074:	27bd0038 	addiu	sp,sp,56
64007078:	3c116401 	lui	s1,0x6401
6400707c:	8e24e540 	lw	a0,-6848(s1)
64007080:	afa50018 	sw	a1,24(sp)
64007084:	8c860070 	lw	a2,112(a0)
64007088:	8cc30004 	lw	v1,4(a2)
6400708c:	1065005a 	beq	v1,a1,640071f8 <file_op_done+0x2e8>
64007090:	24050002 	li	a1,2
64007094:	10650046 	beq	v1,a1,640071b0 <file_op_done+0x2a0>
64007098:	24070003 	li	a3,3
6400709c:	1467005d 	bne	v1,a3,64007214 <file_op_done+0x304>
640070a0:	00000000 	nop
640070a4:	8c820048 	lw	v0,72(a0)
640070a8:	9045001e 	lbu	a1,30(v0)
640070ac:	9046001d 	lbu	a2,29(v0)
640070b0:	00051200 	sll	v0,a1,0x8
640070b4:	00461825 	or	v1,v0,a2
640070b8:	1000000a 	b	640070e4 <file_op_done+0x1d4>
640070bc:	a7a3001c 	sh	v1,28(sp)
640070c0:	3c116401 	lui	s1,0x6401
640070c4:	8e38e540 	lw	t8,-6848(s1)
640070c8:	8f0f0064 	lw	t7,100(t8)
640070cc:	91ee001e 	lbu	t6,30(t7)
640070d0:	91ed001d 	lbu	t5,29(t7)
640070d4:	000e6200 	sll	t4,t6,0x8
640070d8:	018d5825 	or	t3,t4,t5
640070dc:	a7ab001c 	sh	t3,28(sp)
640070e0:	ace0e954 	sw	zero,-5804(a3)
640070e4:	0d002909 	jal	6400a424 <sys_forbid_interrupt_evt>
640070e8:	00002021 	move	a0,zero
640070ec:	8e24e540 	lw	a0,-6848(s1)
640070f0:	8c8d0070 	lw	t5,112(a0)
640070f4:	8da30004 	lw	v1,4(t5)
640070f8:	246cffff 	addiu	t4,v1,-1
640070fc:	2d8b0002 	sltiu	t3,t4,2
64007100:	1560ffb4 	bnez	t3,64006fd4 <file_op_done+0xc4>
64007104:	240e0003 	li	t6,3
64007108:	106e0030 	beq	v1,t6,640071cc <file_op_done+0x2bc>
6400710c:	24100001 	li	s0,1
64007110:	8c980070 	lw	t8,112(a0)
64007114:	0d00183b 	jal	640060ec <_com_delete_dialog>
64007118:	af000004 	sw	zero,4(t8)
6400711c:	8e2fe540 	lw	t7,-6848(s1)
64007120:	8de40070 	lw	a0,112(t7)
64007124:	8c910008 	lw	s1,8(a0)
64007128:	1230ffb6 	beq	s1,s0,64007004 <file_op_done+0xf4>
6400712c:	00000000 	nop
64007130:	0d0017c2 	jal	64005f08 <com_create_noop_dialog_widget>
64007134:	27a40018 	addiu	a0,sp,24
64007138:	1050ffb8 	beq	v0,s0,6400701c <file_op_done+0x10c>
6400713c:	3c1f6401 	lui	ra,0x6401
64007140:	0d002af1 	jal	6400abc4 <sleep>
64007144:	24040001 	li	a0,1
64007148:	0d00183b 	jal	640060ec <_com_delete_dialog>
6400714c:	00000000 	nop
64007150:	3c056401 	lui	a1,0x6401
64007154:	8ca6e548 	lw	a2,-6840(a1)
64007158:	3c026401 	lui	v0,0x6401
6400715c:	3c036401 	lui	v1,0x6401
64007160:	ac40e53c 	sw	zero,-6852(v0)
64007164:	10d0ffbd 	beq	a2,s0,6400705c <file_op_done+0x14c>
64007168:	ac60e538 	sw	zero,-6856(v1)
6400716c:	8fbf0030 	lw	ra,48(sp)
64007170:	8fb1002c 	lw	s1,44(sp)
64007174:	8fb00028 	lw	s0,40(sp)
64007178:	03e00008 	jr	ra
6400717c:	27bd0038 	addiu	sp,sp,56
64007180:	9045001e 	lbu	a1,30(v0)
64007184:	9046001d 	lbu	a2,29(v0)
64007188:	00051200 	sll	v0,a1,0x8
6400718c:	00461825 	or	v1,v0,a2
64007190:	1000ffd4 	b	640070e4 <file_op_done+0x1d4>
64007194:	a7a3001c 	sh	v1,28(sp)
64007198:	9045001e 	lbu	a1,30(v0)
6400719c:	9046001d 	lbu	a2,29(v0)
640071a0:	00051200 	sll	v0,a1,0x8
640071a4:	00461825 	or	v1,v0,a2
640071a8:	1000ffce 	b	640070e4 <file_op_done+0x1d4>
640071ac:	a7a3001c 	sh	v1,28(sp)
640071b0:	8c820038 	lw	v0,56(a0)
640071b4:	9045001e 	lbu	a1,30(v0)
640071b8:	9046001d 	lbu	a2,29(v0)
640071bc:	00051200 	sll	v0,a1,0x8
640071c0:	00461825 	or	v1,v0,a2
640071c4:	1000ffc7 	b	640070e4 <file_op_done+0x1d4>
640071c8:	a7a3001c 	sh	v1,28(sp)
640071cc:	0d000e1a 	jal	64003868 <browser_widget_filelist_exit_delete_fileop_mode>
640071d0:	00000000 	nop
640071d4:	1000ff82 	b	64006fe0 <file_op_done+0xd0>
640071d8:	8e24e540 	lw	a0,-6848(s1)
640071dc:	8c82003c 	lw	v0,60(a0)
640071e0:	9045001e 	lbu	a1,30(v0)
640071e4:	9046001d 	lbu	a2,29(v0)
640071e8:	00051200 	sll	v0,a1,0x8
640071ec:	00461825 	or	v1,v0,a2
640071f0:	1000ffbc 	b	640070e4 <file_op_done+0x1d4>
640071f4:	a7a3001c 	sh	v1,28(sp)
640071f8:	8c820028 	lw	v0,40(a0)
640071fc:	9045001e 	lbu	a1,30(v0)
64007200:	9046001d 	lbu	a2,29(v0)
64007204:	00051200 	sll	v0,a1,0x8
64007208:	00461825 	or	v1,v0,a2
6400720c:	1000ffb5 	b	640070e4 <file_op_done+0x1d4>
64007210:	a7a3001c 	sh	v1,28(sp)
64007214:	0d002ac1 	jal	6400ab04 <__errno>
64007218:	00000000 	nop
6400721c:	0d002ab8 	jal	6400aae0 <getpid>
64007220:	00408021 	move	s0,v0
64007224:	3c046401 	lui	a0,0x6401
64007228:	3c086401 	lui	t0,0x6401
6400722c:	8e050000 	lw	a1,0(s0)
64007230:	2484c800 	addiu	a0,a0,-14336
64007234:	00403021 	move	a2,v0
64007238:	2507cedc 	addiu	a3,t0,-12580
6400723c:	1000ff57 	b	64006f9c <file_op_done+0x8c>
64007240:	240300a3 	li	v1,163

64007244 <_scene_browsing_paint>:
64007244:	27bdffe8 	addiu	sp,sp,-24
64007248:	afb00010 	sw	s0,16(sp)
6400724c:	3c106401 	lui	s0,0x6401
64007250:	8e02e540 	lw	v0,-6848(s0)
64007254:	afbf0014 	sw	ra,20(sp)
64007258:	0d002fa6 	jal	6400be98 <gui_dc_get>
6400725c:	94440008 	lhu	a0,8(v0)
64007260:	8e03e540 	lw	v1,-6848(s0)
64007264:	00402021 	move	a0,v0
64007268:	8c65001c 	lw	a1,28(v1)
6400726c:	00003021 	move	a2,zero
64007270:	0d002957 	jal	6400a55c <sty_draw_bitmap>
64007274:	00003821 	move	a3,zero
64007278:	8fbf0014 	lw	ra,20(sp)
6400727c:	8fb00010 	lw	s0,16(sp)
64007280:	24020001 	li	v0,1
64007284:	03e00008 	jr	ra
64007288:	27bd0018 	addiu	sp,sp,24

6400728c <_scene_proc_sys_msg>:
6400728c:	27bdfbc8 	addiu	sp,sp,-1080
64007290:	afb00428 	sw	s0,1064(sp)
64007294:	00002821 	move	a1,zero
64007298:	00808021 	move	s0,a0
6400729c:	24060404 	li	a2,1028
640072a0:	27a40018 	addiu	a0,sp,24
640072a4:	afbf0434 	sw	ra,1076(sp)
640072a8:	afb20430 	sw	s2,1072(sp)
640072ac:	0d002f28 	jal	6400bca0 <memset>
640072b0:	afb1042c 	sw	s1,1068(sp)
640072b4:	8e030000 	lw	v1,0(s0)
640072b8:	240207dd 	li	v0,2013
640072bc:	10620015 	beq	v1,v0,64007314 <_scene_proc_sys_msg+0x88>
640072c0:	8fbf0434 	lw	ra,1076(sp)
640072c4:	2c6407de 	sltiu	a0,v1,2014
640072c8:	14800018 	bnez	a0,6400732c <_scene_proc_sys_msg+0xa0>
640072cc:	240503e9 	li	a1,1001
640072d0:	240707e2 	li	a3,2018
640072d4:	1067003e 	beq	v1,a3,640073d0 <_scene_proc_sys_msg+0x144>
640072d8:	24080fba 	li	t0,4026
640072dc:	50680052 	beql	v1,t0,64007428 <_scene_proc_sys_msg+0x19c>
640072e0:	27b10420 	addiu	s1,sp,1056
640072e4:	240a03ea 	li	t2,1002
640072e8:	106a001a 	beq	v1,t2,64007354 <_scene_proc_sys_msg+0xc8>
640072ec:	3c0d6401 	lui	t5,0x6401
640072f0:	3c116401 	lui	s1,0x6401
640072f4:	8e24e540 	lw	a0,-6848(s1)
640072f8:	8c820070 	lw	v0,112(a0)
640072fc:	5440001b 	bnezl	v0,6400736c <_scene_proc_sys_msg+0xe0>
64007300:	00402021 	move	a0,v0
64007304:	8c84006c 	lw	a0,108(a0)
64007308:	1480001e 	bnez	a0,64007384 <_scene_proc_sys_msg+0xf8>
6400730c:	00000000 	nop
64007310:	8fbf0434 	lw	ra,1076(sp)
64007314:	8fb20430 	lw	s2,1072(sp)
64007318:	8fb1042c 	lw	s1,1068(sp)
6400731c:	8fb00428 	lw	s0,1064(sp)
64007320:	24020001 	li	v0,1
64007324:	03e00008 	jr	ra
64007328:	27bd0438 	addiu	sp,sp,1080
6400732c:	1065001e 	beq	v1,a1,640073a8 <_scene_proc_sys_msg+0x11c>
64007330:	240607db 	li	a2,2011
64007334:	1466ffec 	bne	v1,a2,640072e8 <_scene_proc_sys_msg+0x5c>
64007338:	240a03ea 	li	t2,1002
6400733c:	24030001 	li	v1,1
64007340:	27a40018 	addiu	a0,sp,24
64007344:	0d00291b 	jal	6400a46c <reply_sync_msg>
64007348:	afa30018 	sw	v1,24(sp)
6400734c:	1000fff1 	b	64007314 <_scene_proc_sys_msg+0x88>
64007350:	8fbf0434 	lw	ra,1076(sp)
64007354:	8dace0c0 	lw	t4,-8000(t5)
64007358:	240b0001 	li	t3,1
6400735c:	158bffe5 	bne	t4,t3,640072f4 <_scene_proc_sys_msg+0x68>
64007360:	3c116401 	lui	s1,0x6401
64007364:	1000ffeb 	b	64007314 <_scene_proc_sys_msg+0x88>
64007368:	8fbf0434 	lw	ra,1076(sp)
6400736c:	0d00102d 	jal	640040b4 <browser_widget_filelist_proc_sys>
64007370:	02002821 	move	a1,s0
64007374:	8e24e540 	lw	a0,-6848(s1)
64007378:	8c84006c 	lw	a0,108(a0)
6400737c:	1080ffe5 	beqz	a0,64007314 <_scene_proc_sys_msg+0x88>
64007380:	8fbf0434 	lw	ra,1076(sp)
64007384:	0d0028a7 	jal	6400a29c <msgbox_proc_sys>
64007388:	02002821 	move	a1,s0
6400738c:	8fbf0434 	lw	ra,1076(sp)
64007390:	8fb20430 	lw	s2,1072(sp)
64007394:	8fb1042c 	lw	s1,1068(sp)
64007398:	8fb00428 	lw	s0,1064(sp)
6400739c:	24020001 	li	v0,1
640073a0:	03e00008 	jr	ra
640073a4:	27bd0438 	addiu	sp,sp,1080
640073a8:	3c096401 	lui	t1,0x6401
640073ac:	8d27e538 	lw	a3,-6856(t1)
640073b0:	24030001 	li	v1,1
640073b4:	3c086401 	lui	t0,0x6401
640073b8:	14e0ffd5 	bnez	a3,64007310 <_scene_proc_sys_msg+0x84>
640073bc:	ad03e548 	sw	v1,-6840(t0)
640073c0:	0d001a8f 	jal	64006a3c <_scene_browsing_quit>
640073c4:	00000000 	nop
640073c8:	1000ffd2 	b	64007314 <_scene_proc_sys_msg+0x88>
640073cc:	8fbf0434 	lw	ra,1076(sp)
640073d0:	3c116401 	lui	s1,0x6401
640073d4:	8e30e540 	lw	s0,-6848(s1)
640073d8:	8e04001c 	lw	a0,28(s0)
640073dc:	1480005d 	bnez	a0,64007554 <_scene_proc_sys_msg+0x2c8>
640073e0:	00000000 	nop
640073e4:	3c1f6401 	lui	ra,0x6401
640073e8:	27e4d104 	addiu	a0,ra,-12028
640073ec:	0d00290c 	jal	6400a430 <get_user_bg_pic>
640073f0:	00000000 	nop
640073f4:	8e31e540 	lw	s1,-6848(s1)
640073f8:	ae02001c 	sw	v0,28(s0)
640073fc:	8e32001c 	lw	s2,28(s1)
64007400:	1640ffc4 	bnez	s2,64007314 <_scene_proc_sys_msg+0x88>
64007404:	8fbf0434 	lw	ra,1076(sp)
64007408:	8e220010 	lw	v0,16(s1)
6400740c:	90460013 	lbu	a2,19(v0)
64007410:	90450012 	lbu	a1,18(v0)
64007414:	00062200 	sll	a0,a2,0x8
64007418:	0d00295a 	jal	6400a568 <sty_create_bitmap>
6400741c:	00852025 	or	a0,a0,a1
64007420:	1000ffbb 	b	64007310 <_scene_proc_sys_msg+0x84>
64007424:	ae22001c 	sw	v0,28(s1)
64007428:	00002821 	move	a1,zero
6400742c:	02203021 	move	a2,s1
64007430:	0d002981 	jal	6400a604 <fusion_get_config>
64007434:	24040004 	li	a0,4
64007438:	0d002984 	jal	6400a610 <fusion_set_effect>
6400743c:	02202021 	move	a0,s1
64007440:	3c126401 	lui	s2,0x6401
64007444:	0d002978 	jal	6400a5e0 <fusion_set_first_frame>
64007448:	00002021 	move	a0,zero
6400744c:	0d001948 	jal	64006520 <_scene_browsing_close_theme>
64007450:	00000000 	nop
64007454:	0d0018bf 	jal	640062fc <_scene_browsing_open_theme>
64007458:	00000000 	nop
6400745c:	0d0019d1 	jal	64006744 <_scene_browsing_close_str_res>
64007460:	00000000 	nop
64007464:	0d00197e 	jal	640065f8 <_scene_browsing_open_str_res>
64007468:	00000000 	nop
6400746c:	0d0019fd 	jal	640067f4 <_scene_browsing_load_resources>
64007470:	00000000 	nop
64007474:	8e50e540 	lw	s0,-6848(s2)
64007478:	8e0f0000 	lw	t7,0(s0)
6400747c:	8e040008 	lw	a0,8(s0)
64007480:	81ed0007 	lb	t5,7(t7)
64007484:	81ee0005 	lb	t6,5(t7)
64007488:	91ec0004 	lbu	t4,4(t7)
6400748c:	91ea0006 	lbu	t2,6(t7)
64007490:	000e5a00 	sll	t3,t6,0x8
64007494:	000d4a00 	sll	t1,t5,0x8
64007498:	016c2825 	or	a1,t3,t4
6400749c:	0d002fa3 	jal	6400be8c <gui_wm_set_size>
640074a0:	012a3025 	or	a2,t1,t2
640074a4:	8e50e540 	lw	s0,-6848(s2)
640074a8:	8e04001c 	lw	a0,28(s0)
640074ac:	1480007b 	bnez	a0,6400769c <_scene_proc_sys_msg+0x410>
640074b0:	00000000 	nop
640074b4:	3c196401 	lui	t9,0x6401
640074b8:	0d00290c 	jal	6400a430 <get_user_bg_pic>
640074bc:	2724d104 	addiu	a0,t9,-12028
640074c0:	8e51e540 	lw	s1,-6848(s2)
640074c4:	ae02001c 	sw	v0,28(s0)
640074c8:	8e38001c 	lw	t8,28(s1)
640074cc:	53000057 	beqzl	t8,6400762c <_scene_proc_sys_msg+0x3a0>
640074d0:	8e270010 	lw	a3,16(s1)
640074d4:	0d001c91 	jal	64007244 <_scene_browsing_paint>
640074d8:	00000000 	nop
640074dc:	8e44e540 	lw	a0,-6848(s2)
640074e0:	8c820070 	lw	v0,112(a0)
640074e4:	1440004a 	bnez	v0,64007610 <_scene_proc_sys_msg+0x384>
640074e8:	00000000 	nop
640074ec:	8c820068 	lw	v0,104(a0)
640074f0:	14400040 	bnez	v0,640075f4 <_scene_proc_sys_msg+0x368>
640074f4:	00000000 	nop
640074f8:	8c820080 	lw	v0,128(a0)
640074fc:	14400036 	bnez	v0,640075d8 <_scene_proc_sys_msg+0x34c>
64007500:	00000000 	nop
64007504:	8c820078 	lw	v0,120(a0)
64007508:	1440002c 	bnez	v0,640075bc <_scene_proc_sys_msg+0x330>
6400750c:	00000000 	nop
64007510:	8c82007c 	lw	v0,124(a0)
64007514:	14400022 	bnez	v0,640075a0 <_scene_proc_sys_msg+0x314>
64007518:	00000000 	nop
6400751c:	8c82006c 	lw	v0,108(a0)
64007520:	14400018 	bnez	v0,64007584 <_scene_proc_sys_msg+0x2f8>
64007524:	00000000 	nop
64007528:	8c840074 	lw	a0,116(a0)
6400752c:	1480000e 	bnez	a0,64007568 <_scene_proc_sys_msg+0x2dc>
64007530:	00000000 	nop
64007534:	0d002f91 	jal	6400be44 <gui_framebuffer_update>
64007538:	00000000 	nop
6400753c:	0d00297b 	jal	6400a5ec <fusion_set_last_frame>
64007540:	00002021 	move	a0,zero
64007544:	0d00297e 	jal	6400a5f8 <fusion_display>
64007548:	00002021 	move	a0,zero
6400754c:	1000ff71 	b	64007314 <_scene_proc_sys_msg+0x88>
64007550:	8fbf0434 	lw	ra,1076(sp)
64007554:	0d00295d 	jal	6400a574 <sty_delete_bitmap>
64007558:	00000000 	nop
6400755c:	8e30e540 	lw	s0,-6848(s1)
64007560:	1000ffa0 	b	640073e4 <_scene_proc_sys_msg+0x158>
64007564:	ae00001c 	sw	zero,28(s0)
64007568:	0d00288f 	jal	6400a23c <menuview_load_style>
6400756c:	00002821 	move	a1,zero
64007570:	8e59e540 	lw	t9,-6848(s2)
64007574:	0d002889 	jal	6400a224 <menuview_paint>
64007578:	8f240074 	lw	a0,116(t9)
6400757c:	1000ffed 	b	64007534 <_scene_proc_sys_msg+0x2a8>
64007580:	00000000 	nop
64007584:	0d0028b3 	jal	6400a2cc <msgbox_load_style>
64007588:	00402021 	move	a0,v0
6400758c:	8e58e540 	lw	t8,-6848(s2)
64007590:	0d0028ad 	jal	6400a2b4 <msgbox_paint>
64007594:	8f04006c 	lw	a0,108(t8)
64007598:	1000ffe3 	b	64007528 <_scene_proc_sys_msg+0x29c>
6400759c:	8e44e540 	lw	a0,-6848(s2)
640075a0:	0d0028d4 	jal	6400a350 <volumebar_load_style>
640075a4:	00402021 	move	a0,v0
640075a8:	8e51e540 	lw	s1,-6848(s2)
640075ac:	0d0028d1 	jal	6400a344 <volumebar_paint>
640075b0:	8e24007c 	lw	a0,124(s1)
640075b4:	1000ffd9 	b	6400751c <_scene_proc_sys_msg+0x290>
640075b8:	8e44e540 	lw	a0,-6848(s2)
640075bc:	0d0028d7 	jal	6400a35c <dialog_load_style>
640075c0:	00402021 	move	a0,v0
640075c4:	8e4fe540 	lw	t7,-6848(s2)
640075c8:	0d002832 	jal	6400a0c8 <dialog_paint>
640075cc:	8de40078 	lw	a0,120(t7)
640075d0:	1000ffcf 	b	64007510 <_scene_proc_sys_msg+0x284>
640075d4:	8e44e540 	lw	a0,-6848(s2)
640075d8:	0d0028c5 	jal	6400a314 <softkeyboard_load_style>
640075dc:	00402021 	move	a0,v0
640075e0:	8e4ee540 	lw	t6,-6848(s2)
640075e4:	0d0028bc 	jal	6400a2f0 <softkeyboard_paint>
640075e8:	8dc40080 	lw	a0,128(t6)
640075ec:	1000ffc5 	b	64007504 <_scene_proc_sys_msg+0x278>
640075f0:	8e44e540 	lw	a0,-6848(s2)
640075f4:	0d002841 	jal	6400a104 <headbar_load_style>
640075f8:	00402021 	move	a0,v0
640075fc:	8e4de540 	lw	t5,-6848(s2)
64007600:	0d002844 	jal	6400a110 <headbar_paint>
64007604:	8da40068 	lw	a0,104(t5)
64007608:	1000ffbb 	b	640074f8 <_scene_proc_sys_msg+0x26c>
6400760c:	8e44e540 	lw	a0,-6848(s2)
64007610:	0d0008ec 	jal	640023b0 <browser_widget_filelist_load_style>
64007614:	00402021 	move	a0,v0
64007618:	8e4ce540 	lw	t4,-6848(s2)
6400761c:	0d00041c 	jal	64001070 <browser_widget_filelist_paint>
64007620:	8d840070 	lw	a0,112(t4)
64007624:	1000ffb1 	b	640074ec <_scene_proc_sys_msg+0x260>
64007628:	8e44e540 	lw	a0,-6848(s2)
6400762c:	90e60013 	lbu	a2,19(a3)
64007630:	90e50012 	lbu	a1,18(a3)
64007634:	00061200 	sll	v0,a2,0x8
64007638:	0d00295a 	jal	6400a568 <sty_create_bitmap>
6400763c:	00452025 	or	a0,v0,a1
64007640:	8e44e540 	lw	a0,-6848(s2)
64007644:	ae22001c 	sw	v0,28(s1)
64007648:	8c9f001c 	lw	ra,28(a0)
6400764c:	17e0ffa1 	bnez	ra,640074d4 <_scene_proc_sys_msg+0x248>
64007650:	00000000 	nop
64007654:	0d002ac1 	jal	6400ab04 <__errno>
64007658:	00000000 	nop
6400765c:	0d002ab8 	jal	6400aae0 <getpid>
64007660:	00408021 	move	s0,v0
64007664:	8e050000 	lw	a1,0(s0)
64007668:	3c0b6401 	lui	t3,0x6401
6400766c:	3c0a6401 	lui	t2,0x6401
64007670:	3c036401 	lui	v1,0x6401
64007674:	240903eb 	li	t1,1003
64007678:	2468c320 	addiu	t0,v1,-15584
6400767c:	2564c800 	addiu	a0,t3,-14336
64007680:	00403021 	move	a2,v0
64007684:	2547cedc 	addiu	a3,t2,-12580
64007688:	afa90010 	sw	t1,16(sp)
6400768c:	0d002fb9 	jal	6400bee4 <printf>
64007690:	afa80014 	sw	t0,20(sp)
64007694:	1000ff8f 	b	640074d4 <_scene_proc_sys_msg+0x248>
64007698:	00000000 	nop
6400769c:	0d00295d 	jal	6400a574 <sty_delete_bitmap>
640076a0:	00000000 	nop
640076a4:	8e50e540 	lw	s0,-6848(s2)
640076a8:	1000ff82 	b	640074b4 <_scene_proc_sys_msg+0x228>
640076ac:	ae00001c 	sw	zero,28(s0)

640076b0 <_scene_browsing_cb>:
640076b0:	27bdffd0 	addiu	sp,sp,-48
640076b4:	afb20020 	sw	s2,32(sp)
640076b8:	afb40028 	sw	s4,40(sp)
640076bc:	afb30024 	sw	s3,36(sp)
640076c0:	afb1001c 	sw	s1,28(sp)
640076c4:	afb00018 	sw	s0,24(sp)
640076c8:	afbf002c 	sw	ra,44(sp)
640076cc:	0d002906 	jal	6400a418 <canvas_get_focus>
640076d0:	00809021 	move	s2,a0
640076d4:	8e430000 	lw	v1,0(s2)
640076d8:	00408821 	move	s1,v0
640076dc:	3c146401 	lui	s4,0x6401
640076e0:	24020003 	li	v0,3
640076e4:	8e90e540 	lw	s0,-6848(s4)
640076e8:	1062000b 	beq	v1,v0,64007718 <_scene_browsing_cb+0x68>
640076ec:	00009821 	move	s3,zero
640076f0:	28640004 	slti	a0,v1,4
640076f4:	14800040 	bnez	a0,640077f8 <_scene_browsing_cb+0x148>
640076f8:	24050001 	li	a1,1
640076fc:	2406000c 	li	a2,12
64007700:	10660006 	beq	v1,a2,6400771c <_scene_browsing_cb+0x6c>
64007704:	2407000d 	li	a3,13
64007708:	5067004c 	beql	v1,a3,6400783c <_scene_browsing_cb+0x18c>
6400770c:	8e4a0008 	lw	t2,8(s2)
64007710:	0d002f97 	jal	6400be5c <gui_wm_default_callback>
64007714:	02402021 	move	a0,s2
64007718:	24050001 	li	a1,1
6400771c:	1265002e 	beq	s3,a1,640077d8 <_scene_browsing_cb+0x128>
64007720:	8e83e540 	lw	v1,-6848(s4)
64007724:	8c640070 	lw	a0,112(v1)
64007728:	50800005 	beqzl	a0,64007740 <_scene_browsing_cb+0x90>
6400772c:	8c640078 	lw	a0,120(v1)
64007730:	8c940014 	lw	s4,20(a0)
64007734:	12910080 	beq	s4,s1,64007938 <_scene_browsing_cb+0x288>
64007738:	02402821 	move	a1,s2
6400773c:	8c640078 	lw	a0,120(v1)
64007740:	50800005 	beqzl	a0,64007758 <_scene_browsing_cb+0xa8>
64007744:	8c640080 	lw	a0,128(v1)
64007748:	8c8a0014 	lw	t2,20(a0)
6400774c:	11510082 	beq	t2,s1,64007958 <_scene_browsing_cb+0x2a8>
64007750:	02402821 	move	a1,s2
64007754:	8c640080 	lw	a0,128(v1)
64007758:	50800005 	beqzl	a0,64007770 <_scene_browsing_cb+0xc0>
6400775c:	8c640074 	lw	a0,116(v1)
64007760:	8c8b0000 	lw	t3,0(a0)
64007764:	1171005c 	beq	t3,s1,640078d8 <_scene_browsing_cb+0x228>
64007768:	02402821 	move	a1,s2
6400776c:	8c640074 	lw	a0,116(v1)
64007770:	50800005 	beqzl	a0,64007788 <_scene_browsing_cb+0xd8>
64007774:	8c64007c 	lw	a0,124(v1)
64007778:	8c8c0004 	lw	t4,4(a0)
6400777c:	1191005e 	beq	t4,s1,640078f8 <_scene_browsing_cb+0x248>
64007780:	02402821 	move	a1,s2
64007784:	8c64007c 	lw	a0,124(v1)
64007788:	50800005 	beqzl	a0,640077a0 <_scene_browsing_cb+0xf0>
6400778c:	8c640084 	lw	a0,132(v1)
64007790:	8c8d0010 	lw	t5,16(a0)
64007794:	11b10060 	beq	t5,s1,64007918 <_scene_browsing_cb+0x268>
64007798:	02402821 	move	a1,s2
6400779c:	8c640084 	lw	a0,132(v1)
640077a0:	5480001b 	bnezl	a0,64007810 <_scene_browsing_cb+0x160>
640077a4:	8c8e0004 	lw	t6,4(a0)
640077a8:	8c64006c 	lw	a0,108(v1)
640077ac:	50800005 	beqzl	a0,640077c4 <_scene_browsing_cb+0x114>
640077b0:	8c640068 	lw	a0,104(v1)
640077b4:	8c8f0000 	lw	t7,0(a0)
640077b8:	11f1007d 	beq	t7,s1,640079b0 <_scene_browsing_cb+0x300>
640077bc:	02402821 	move	a1,s2
640077c0:	8c640068 	lw	a0,104(v1)
640077c4:	10800005 	beqz	a0,640077dc <_scene_browsing_cb+0x12c>
640077c8:	8fbf002c 	lw	ra,44(sp)
640077cc:	8c980010 	lw	t8,16(a0)
640077d0:	13110069 	beq	t8,s1,64007978 <_scene_browsing_cb+0x2c8>
640077d4:	02402821 	move	a1,s2
640077d8:	8fbf002c 	lw	ra,44(sp)
640077dc:	8fb40028 	lw	s4,40(sp)
640077e0:	8fb30024 	lw	s3,36(sp)
640077e4:	8fb20020 	lw	s2,32(sp)
640077e8:	8fb1001c 	lw	s1,28(sp)
640077ec:	8fb00018 	lw	s0,24(sp)
640077f0:	03e00008 	jr	ra
640077f4:	27bd0030 	addiu	sp,sp,48
640077f8:	5065ffc8 	beql	v1,a1,6400771c <_scene_browsing_cb+0x6c>
640077fc:	24050001 	li	a1,1
64007800:	0d002f97 	jal	6400be5c <gui_wm_default_callback>
64007804:	02402021 	move	a0,s2
64007808:	1000ffc4 	b	6400771c <_scene_browsing_cb+0x6c>
6400780c:	24050001 	li	a1,1
64007810:	55d1ffe6 	bnel	t6,s1,640077ac <_scene_browsing_cb+0xfc>
64007814:	8c64006c 	lw	a0,108(v1)
64007818:	02402821 	move	a1,s2
6400781c:	8fbf002c 	lw	ra,44(sp)
64007820:	8fb40028 	lw	s4,40(sp)
64007824:	8fb30024 	lw	s3,36(sp)
64007828:	8fb20020 	lw	s2,32(sp)
6400782c:	8fb1001c 	lw	s1,28(sp)
64007830:	8fb00018 	lw	s0,24(sp)
64007834:	09002859 	j	6400a164 <loadingbox_proc_gui>
64007838:	27bd0030 	addiu	sp,sp,48
6400783c:	3c032000 	lui	v1,0x2000
64007840:	8d490004 	lw	t1,4(t2)
64007844:	8d480000 	lw	t0,0(t2)
64007848:	34624000 	ori	v0,v1,0x4000
6400784c:	01092025 	or	a0,t0,t1
64007850:	1082005f 	beq	a0,v0,640079d0 <_scene_browsing_cb+0x320>
64007854:	0044582b 	sltu	t3,v0,a0
64007858:	1160004e 	beqz	t3,64007994 <_scene_browsing_cb+0x2e4>
6400785c:	3c0fdfff 	lui	t7,0xdfff
64007860:	3c182400 	lui	t8,0x2400
64007864:	1498ffad 	bne	a0,t8,6400771c <_scene_browsing_cb+0x6c>
64007868:	24050001 	li	a1,1
6400786c:	8e04007c 	lw	a0,124(s0)
64007870:	1480ffaa 	bnez	a0,6400771c <_scene_browsing_cb+0x6c>
64007874:	24050001 	li	a1,1
64007878:	3c136400 	lui	s3,0x6400
6400787c:	26655fe4 	addiu	a1,s3,24548
64007880:	0d0028cb 	jal	6400a32c <volumebar_create>
64007884:	00002021 	move	a0,zero
64007888:	1440005b 	bnez	v0,640079f8 <_scene_browsing_cb+0x348>
6400788c:	ae02007c 	sw	v0,124(s0)
64007890:	0d002ac1 	jal	6400ab04 <__errno>
64007894:	24130001 	li	s3,1
64007898:	0d002ab8 	jal	6400aae0 <getpid>
6400789c:	00408021 	move	s0,v0
640078a0:	8e050000 	lw	a1,0(s0)
640078a4:	3c066401 	lui	a2,0x6401
640078a8:	3c096401 	lui	t1,0x6401
640078ac:	3c076401 	lui	a3,0x6401
640078b0:	24c4c800 	addiu	a0,a2,-14336
640078b4:	24030503 	li	v1,1283
640078b8:	2528c338 	addiu	t0,t1,-15560
640078bc:	00403021 	move	a2,v0
640078c0:	24e7cedc 	addiu	a3,a3,-12580
640078c4:	afa30010 	sw	v1,16(sp)
640078c8:	0d002fb9 	jal	6400bee4 <printf>
640078cc:	afa80014 	sw	t0,20(sp)
640078d0:	1000ff92 	b	6400771c <_scene_browsing_cb+0x6c>
640078d4:	24050001 	li	a1,1
640078d8:	8fbf002c 	lw	ra,44(sp)
640078dc:	8fb40028 	lw	s4,40(sp)
640078e0:	8fb30024 	lw	s3,36(sp)
640078e4:	8fb20020 	lw	s2,32(sp)
640078e8:	8fb1001c 	lw	s1,28(sp)
640078ec:	8fb00018 	lw	s0,24(sp)
640078f0:	090028b6 	j	6400a2d8 <softkeyboard_proc_gui>
640078f4:	27bd0030 	addiu	sp,sp,48
640078f8:	8fbf002c 	lw	ra,44(sp)
640078fc:	8fb40028 	lw	s4,40(sp)
64007900:	8fb30024 	lw	s3,36(sp)
64007904:	8fb20020 	lw	s2,32(sp)
64007908:	8fb1001c 	lw	s1,28(sp)
6400790c:	8fb00018 	lw	s0,24(sp)
64007910:	090015e6 	j	64005798 <browser_browsing_widget_option_proc_gui>
64007914:	27bd0030 	addiu	sp,sp,48
64007918:	8fbf002c 	lw	ra,44(sp)
6400791c:	8fb40028 	lw	s4,40(sp)
64007920:	8fb30024 	lw	s3,36(sp)
64007924:	8fb20020 	lw	s2,32(sp)
64007928:	8fb1001c 	lw	s1,28(sp)
6400792c:	8fb00018 	lw	s0,24(sp)
64007930:	090028c8 	j	6400a320 <volumebar_proc_gui>
64007934:	27bd0030 	addiu	sp,sp,48
64007938:	8fbf002c 	lw	ra,44(sp)
6400793c:	8fb40028 	lw	s4,40(sp)
64007940:	8fb30024 	lw	s3,36(sp)
64007944:	8fb20020 	lw	s2,32(sp)
64007948:	8fb1001c 	lw	s1,28(sp)
6400794c:	8fb00018 	lw	s0,24(sp)
64007950:	0900085a 	j	64002168 <browser_widget_filelist_proc_gui>
64007954:	27bd0030 	addiu	sp,sp,48
64007958:	8fbf002c 	lw	ra,44(sp)
6400795c:	8fb40028 	lw	s4,40(sp)
64007960:	8fb30024 	lw	s3,36(sp)
64007964:	8fb20020 	lw	s2,32(sp)
64007968:	8fb1001c 	lw	s1,28(sp)
6400796c:	8fb00018 	lw	s0,24(sp)
64007970:	09002835 	j	6400a0d4 <dialog_proc_gui>
64007974:	27bd0030 	addiu	sp,sp,48
64007978:	8fb40028 	lw	s4,40(sp)
6400797c:	8fb30024 	lw	s3,36(sp)
64007980:	8fb20020 	lw	s2,32(sp)
64007984:	8fb1001c 	lw	s1,28(sp)
64007988:	8fb00018 	lw	s0,24(sp)
6400798c:	09002847 	j	6400a11c <headbar_proc_gui>
64007990:	27bd0030 	addiu	sp,sp,48
64007994:	35eeffff 	ori	t6,t7,0xffff
64007998:	008e6821 	addu	t5,a0,t6
6400799c:	2dac0002 	sltiu	t4,t5,2
640079a0:	1180ff5e 	beqz	t4,6400771c <_scene_browsing_cb+0x6c>
640079a4:	24050001 	li	a1,1
640079a8:	1000ffb1 	b	64007870 <_scene_browsing_cb+0x1c0>
640079ac:	8e04007c 	lw	a0,124(s0)
640079b0:	8fbf002c 	lw	ra,44(sp)
640079b4:	8fb40028 	lw	s4,40(sp)
640079b8:	8fb30024 	lw	s3,36(sp)
640079bc:	8fb20020 	lw	s2,32(sp)
640079c0:	8fb1001c 	lw	s1,28(sp)
640079c4:	8fb00018 	lw	s0,24(sp)
640079c8:	090028a4 	j	6400a290 <msgbox_proc_gui>
640079cc:	27bd0030 	addiu	sp,sp,48
640079d0:	3c026401 	lui	v0,0x6401
640079d4:	8c50e538 	lw	s0,-6856(v0)
640079d8:	241f0001 	li	ra,1
640079dc:	3c196401 	lui	t9,0x6401
640079e0:	1600ff4d 	bnez	s0,64007718 <_scene_browsing_cb+0x68>
640079e4:	af3fe548 	sw	ra,-6840(t9)
640079e8:	0d001a8f 	jal	64006a3c <_scene_browsing_quit>
640079ec:	00000000 	nop
640079f0:	1000ff4a 	b	6400771c <_scene_browsing_cb+0x6c>
640079f4:	24050001 	li	a1,1
640079f8:	0d0028d1 	jal	6400a344 <volumebar_paint>
640079fc:	00402021 	move	a0,v0
64007a00:	1000ff45 	b	64007718 <_scene_browsing_cb+0x68>
64007a04:	24130001 	li	s3,1

64007a08 <_scene_browsing_invoke_app>:
64007a08:	3c066401 	lui	a2,0x6401
64007a0c:	27bdffe8 	addiu	sp,sp,-24
64007a10:	8cc5e540 	lw	a1,-6848(a2)
64007a14:	afbf0010 	sw	ra,16(sp)
64007a18:	0d0007fb 	jal	64001fec <browser_widget_filelist_enterbackgroud>
64007a1c:	8ca40070 	lw	a0,112(a1)
64007a20:	3c036401 	lui	v1,0x6401
64007a24:	3c046401 	lui	a0,0x6401
64007a28:	240207d3 	li	v0,2003
64007a2c:	8fbf0010 	lw	ra,16(sp)
64007a30:	2484d114 	addiu	a0,a0,-12012
64007a34:	2465e54c 	addiu	a1,v1,-6836
64007a38:	27bd0018 	addiu	sp,sp,24
64007a3c:	0900291e 	j	6400a478 <send_async_msg>
64007a40:	ac62e54c 	sw	v0,-6836(v1)

64007a44 <browser_scene_browsing>:
64007a44:	27bdfb80 	addiu	sp,sp,-1152
64007a48:	afb00468 	sw	s0,1128(sp)
64007a4c:	27b00428 	addiu	s0,sp,1064
64007a50:	00804021 	move	t0,a0
64007a54:	00802821 	move	a1,a0
64007a58:	3c076401 	lui	a3,0x6401
64007a5c:	02003021 	move	a2,s0
64007a60:	24040001 	li	a0,1
64007a64:	afbf047c 	sw	ra,1148(sp)
64007a68:	ace8e544 	sw	t0,-6844(a3)
64007a6c:	afb40478 	sw	s4,1144(sp)
64007a70:	afb20470 	sw	s2,1136(sp)
64007a74:	afb30474 	sw	s3,1140(sp)
64007a78:	0d002981 	jal	6400a604 <fusion_get_config>
64007a7c:	afb1046c 	sw	s1,1132(sp)
64007a80:	0d002984 	jal	6400a610 <fusion_set_effect>
64007a84:	02002021 	move	a0,s0
64007a88:	3c026401 	lui	v0,0x6401
64007a8c:	24540200 	addiu	s4,v0,512
64007a90:	02802021 	move	a0,s4
64007a94:	00002821 	move	a1,zero
64007a98:	00003021 	move	a2,zero
64007a9c:	0d002aa9 	jal	6400aaa4 <sem_init>
64007aa0:	3c126401 	lui	s2,0x6401
64007aa4:	8e43e540 	lw	v1,-6848(s2)
64007aa8:	1460001b 	bnez	v1,64007b18 <browser_scene_browsing+0xd4>
64007aac:	00000000 	nop
64007ab0:	0d002fbc 	jal	6400bef0 <malloc>
64007ab4:	2404008c 	li	a0,140
64007ab8:	14400013 	bnez	v0,64007b08 <browser_scene_browsing+0xc4>
64007abc:	ae42e540 	sw	v0,-6848(s2)
64007ac0:	0d002ac1 	jal	6400ab04 <__errno>
64007ac4:	00000000 	nop
64007ac8:	0d002ab8 	jal	6400aae0 <getpid>
64007acc:	00408821 	move	s1,v0
64007ad0:	3c046401 	lui	a0,0x6401
64007ad4:	3c096401 	lui	t1,0x6401
64007ad8:	8e250000 	lw	a1,0(s1)
64007adc:	2484c800 	addiu	a0,a0,-14336
64007ae0:	00403021 	move	a2,v0
64007ae4:	2527cedc 	addiu	a3,t1,-12580
64007ae8:	24030433 	li	v1,1075
64007aec:	3c196401 	lui	t9,0x6401
64007af0:	2738c348 	addiu	t8,t9,-15544
64007af4:	afa30010 	sw	v1,16(sp)
64007af8:	0d002fb9 	jal	6400bee4 <printf>
64007afc:	afb80014 	sw	t8,20(sp)
64007b00:	10000009 	b	64007b28 <browser_scene_browsing+0xe4>
64007b04:	8e43e540 	lw	v1,-6848(s2)
64007b08:	00402021 	move	a0,v0
64007b0c:	00002821 	move	a1,zero
64007b10:	0d002f28 	jal	6400bca0 <memset>
64007b14:	2406008c 	li	a2,140
64007b18:	0d0018bf 	jal	640062fc <_scene_browsing_open_theme>
64007b1c:	00000000 	nop
64007b20:	14400037 	bnez	v0,64007c00 <browser_scene_browsing+0x1bc>
64007b24:	8e43e540 	lw	v1,-6848(s2)
64007b28:	8c64000c 	lw	a0,12(v1)
64007b2c:	18800005 	blez	a0,64007b44 <browser_scene_browsing+0x100>
64007b30:	3c106401 	lui	s0,0x6401
64007b34:	0d002f8e 	jal	6400be38 <gui_destroy_font>
64007b38:	00000000 	nop
64007b3c:	8e49e540 	lw	t1,-6848(s2)
64007b40:	ad20000c 	sw	zero,12(t1)
64007b44:	0d001948 	jal	64006520 <_scene_browsing_close_theme>
64007b48:	00000000 	nop
64007b4c:	0d0019d1 	jal	64006744 <_scene_browsing_close_str_res>
64007b50:	00000000 	nop
64007b54:	8e02e540 	lw	v0,-6848(s0)
64007b58:	10400021 	beqz	v0,64007be0 <browser_scene_browsing+0x19c>
64007b5c:	8fbf047c 	lw	ra,1148(sp)
64007b60:	8c440008 	lw	a0,8(v0)
64007b64:	1480005a 	bnez	a0,64007cd0 <browser_scene_browsing+0x28c>
64007b68:	00000000 	nop
64007b6c:	8c44001c 	lw	a0,28(v0)
64007b70:	1480005d 	bnez	a0,64007ce8 <browser_scene_browsing+0x2a4>
64007b74:	00000000 	nop
64007b78:	8c440068 	lw	a0,104(v0)
64007b7c:	14800060 	bnez	a0,64007d00 <browser_scene_browsing+0x2bc>
64007b80:	00000000 	nop
64007b84:	8c44006c 	lw	a0,108(v0)
64007b88:	14800063 	bnez	a0,64007d18 <browser_scene_browsing+0x2d4>
64007b8c:	00000000 	nop
64007b90:	0d0007bc 	jal	64001ef0 <browser_widget_filelist_delete>
64007b94:	8c440070 	lw	a0,112(v0)
64007b98:	8e12e540 	lw	s2,-6848(s0)
64007b9c:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
64007ba0:	8e440074 	lw	a0,116(s2)
64007ba4:	0d00183b 	jal	640060ec <_com_delete_dialog>
64007ba8:	00000000 	nop
64007bac:	8e04e540 	lw	a0,-6848(s0)
64007bb0:	8c82007c 	lw	v0,124(a0)
64007bb4:	14400067 	bnez	v0,64007d54 <browser_scene_browsing+0x310>
64007bb8:	00000000 	nop
64007bbc:	8c820080 	lw	v0,128(a0)
64007bc0:	1440006a 	bnez	v0,64007d6c <browser_scene_browsing+0x328>
64007bc4:	00000000 	nop
64007bc8:	0d002fbf 	jal	6400befc <free>
64007bcc:	00000000 	nop
64007bd0:	02802021 	move	a0,s4
64007bd4:	0d002aac 	jal	6400aab0 <sem_destroy>
64007bd8:	ae00e540 	sw	zero,-6848(s0)
64007bdc:	8fbf047c 	lw	ra,1148(sp)
64007be0:	8fb40478 	lw	s4,1144(sp)
64007be4:	8fb30474 	lw	s3,1140(sp)
64007be8:	8fb20470 	lw	s2,1136(sp)
64007bec:	8fb1046c 	lw	s1,1132(sp)
64007bf0:	8fb00468 	lw	s0,1128(sp)
64007bf4:	00001021 	move	v0,zero
64007bf8:	03e00008 	jr	ra
64007bfc:	27bd0480 	addiu	sp,sp,1152
64007c00:	0d00197e 	jal	640065f8 <_scene_browsing_open_str_res>
64007c04:	00000000 	nop
64007c08:	1040ffc7 	beqz	v0,64007b28 <browser_scene_browsing+0xe4>
64007c0c:	8e43e540 	lw	v1,-6848(s2)
64007c10:	8e50e540 	lw	s0,-6848(s2)
64007c14:	8e05000c 	lw	a1,12(s0)
64007c18:	18a0012e 	blez	a1,640080d4 <browser_scene_browsing+0x690>
64007c1c:	00000000 	nop
64007c20:	0d0019fd 	jal	640067f4 <_scene_browsing_load_resources>
64007c24:	00000000 	nop
64007c28:	8e51e540 	lw	s1,-6848(s2)
64007c2c:	3c1f6400 	lui	ra,0x6400
64007c30:	8e300000 	lw	s0,0(s1)
64007c34:	24030002 	li	v1,2
64007c38:	82070007 	lb	a3,7(s0)
64007c3c:	82130005 	lb	s3,5(s0)
64007c40:	820d0001 	lb	t5,1(s0)
64007c44:	820c0003 	lb	t4,3(s0)
64007c48:	920b0000 	lbu	t3,0(s0)
64007c4c:	92080002 	lbu	t0,2(s0)
64007c50:	92090004 	lbu	t1,4(s0)
64007c54:	920a0006 	lbu	t2,6(s0)
64007c58:	000d2200 	sll	a0,t5,0x8
64007c5c:	000c2a00 	sll	a1,t4,0x8
64007c60:	00133200 	sll	a2,s3,0x8
64007c64:	00071200 	sll	v0,a3,0x8
64007c68:	008b2025 	or	a0,a0,t3
64007c6c:	27f976b0 	addiu	t9,ra,30384
64007c70:	00a82825 	or	a1,a1,t0
64007c74:	00c93025 	or	a2,a2,t1
64007c78:	004a3825 	or	a3,v0,t2
64007c7c:	afa30010 	sw	v1,16(sp)
64007c80:	afb90014 	sw	t9,20(sp)
64007c84:	0d002f9a 	jal	6400be68 <gui_wm_create_window>
64007c88:	afa00018 	sw	zero,24(sp)
64007c8c:	8e58e540 	lw	t8,-6848(s2)
64007c90:	ae220008 	sw	v0,8(s1)
64007c94:	8f040008 	lw	a0,8(t8)
64007c98:	14800039 	bnez	a0,64007d80 <browser_scene_browsing+0x33c>
64007c9c:	3c136401 	lui	s3,0x6401
64007ca0:	0d002ac1 	jal	6400ab04 <__errno>
64007ca4:	00000000 	nop
64007ca8:	0d002ab8 	jal	6400aae0 <getpid>
64007cac:	00408821 	move	s1,v0
64007cb0:	3c0f6401 	lui	t7,0x6401
64007cb4:	3c0e6401 	lui	t6,0x6401
64007cb8:	8e250000 	lw	a1,0(s1)
64007cbc:	25e4c800 	addiu	a0,t7,-14336
64007cc0:	00403021 	move	a2,v0
64007cc4:	25c7cedc 	addiu	a3,t6,-12580
64007cc8:	1000ff88 	b	64007aec <browser_scene_browsing+0xa8>
64007ccc:	2403045a 	li	v1,1114
64007cd0:	0d002fa0 	jal	6400be80 <gui_wm_delete_window>
64007cd4:	00000000 	nop
64007cd8:	8e02e540 	lw	v0,-6848(s0)
64007cdc:	8c44001c 	lw	a0,28(v0)
64007ce0:	5080ffa6 	beqzl	a0,64007b7c <browser_scene_browsing+0x138>
64007ce4:	8c440068 	lw	a0,104(v0)
64007ce8:	0d00295d 	jal	6400a574 <sty_delete_bitmap>
64007cec:	00000000 	nop
64007cf0:	8e02e540 	lw	v0,-6848(s0)
64007cf4:	8c440068 	lw	a0,104(v0)
64007cf8:	1080ffa2 	beqz	a0,64007b84 <browser_scene_browsing+0x140>
64007cfc:	ac40001c 	sw	zero,28(v0)
64007d00:	0d00284d 	jal	6400a134 <headbar_delete>
64007d04:	00000000 	nop
64007d08:	8e02e540 	lw	v0,-6848(s0)
64007d0c:	8c44006c 	lw	a0,108(v0)
64007d10:	1080ff9f 	beqz	a0,64007b90 <browser_scene_browsing+0x14c>
64007d14:	ac400068 	sw	zero,104(v0)
64007d18:	0d0028b0 	jal	6400a2c0 <msgbox_delete>
64007d1c:	00000000 	nop
64007d20:	8e02e540 	lw	v0,-6848(s0)
64007d24:	8c440070 	lw	a0,112(v0)
64007d28:	0d0007bc 	jal	64001ef0 <browser_widget_filelist_delete>
64007d2c:	ac40006c 	sw	zero,108(v0)
64007d30:	8e12e540 	lw	s2,-6848(s0)
64007d34:	0d0015d0 	jal	64005740 <browser_browsing_widget_option_delete>
64007d38:	8e440074 	lw	a0,116(s2)
64007d3c:	0d00183b 	jal	640060ec <_com_delete_dialog>
64007d40:	00000000 	nop
64007d44:	8e04e540 	lw	a0,-6848(s0)
64007d48:	8c82007c 	lw	v0,124(a0)
64007d4c:	5040ff9c 	beqzl	v0,64007bc0 <browser_scene_browsing+0x17c>
64007d50:	8c820080 	lw	v0,128(a0)
64007d54:	0d0028ce 	jal	6400a338 <volumebar_delete>
64007d58:	00402021 	move	a0,v0
64007d5c:	8e04e540 	lw	a0,-6848(s0)
64007d60:	8c820080 	lw	v0,128(a0)
64007d64:	1040ff98 	beqz	v0,64007bc8 <browser_scene_browsing+0x184>
64007d68:	ac80007c 	sw	zero,124(a0)
64007d6c:	0d0028bf 	jal	6400a2fc <softkeyboard_delete>
64007d70:	00402021 	move	a0,v0
64007d74:	8e04e540 	lw	a0,-6848(s0)
64007d78:	1000ff93 	b	64007bc8 <browser_scene_browsing+0x184>
64007d7c:	ac800080 	sw	zero,128(a0)
64007d80:	0d002f9d 	jal	6400be74 <gui_wm_set_focus>
64007d84:	00000000 	nop
64007d88:	3c036401 	lui	v1,0x6401
64007d8c:	8e70e540 	lw	s0,-6848(s3)
64007d90:	0d00290c 	jal	6400a430 <get_user_bg_pic>
64007d94:	2464d104 	addiu	a0,v1,-12028
64007d98:	8e71e540 	lw	s1,-6848(s3)
64007d9c:	ae02001c 	sw	v0,28(s0)
64007da0:	8e3f001c 	lw	ra,28(s1)
64007da4:	53e0008d 	beqzl	ra,64007fdc <browser_scene_browsing+0x598>
64007da8:	8e250010 	lw	a1,16(s1)
64007dac:	8e380000 	lw	t8,0(s1)
64007db0:	27a40430 	addiu	a0,sp,1072
64007db4:	83100001 	lb	s0,1(t8)
64007db8:	930b0000 	lbu	t3,0(t8)
64007dbc:	00104200 	sll	t0,s0,0x8
64007dc0:	010b2825 	or	a1,t0,t3
64007dc4:	afa50430 	sw	a1,1072(sp)
64007dc8:	83090003 	lb	t1,3(t8)
64007dcc:	93020002 	lbu	v0,2(t8)
64007dd0:	00093200 	sll	a2,t1,0x8
64007dd4:	00c25025 	or	t2,a2,v0
64007dd8:	afaa0434 	sw	t2,1076(sp)
64007ddc:	83030005 	lb	v1,5(t8)
64007de0:	931f0004 	lbu	ra,4(t8)
64007de4:	0003ca00 	sll	t9,v1,0x8
64007de8:	033f8825 	or	s1,t9,ra
64007dec:	afb10438 	sw	s1,1080(sp)
64007df0:	830f0007 	lb	t7,7(t8)
64007df4:	930e0006 	lbu	t6,6(t8)
64007df8:	000f6a00 	sll	t5,t7,0x8
64007dfc:	01ae6025 	or	t4,t5,t6
64007e00:	afac043c 	sw	t4,1084(sp)
64007e04:	afa00440 	sw	zero,1088(sp)
64007e08:	0d002978 	jal	6400a5e0 <fusion_set_first_frame>
64007e0c:	afa00444 	sw	zero,1092(sp)
64007e10:	3c076400 	lui	a3,0x6400
64007e14:	8e70e540 	lw	s0,-6848(s3)
64007e18:	0d0028aa 	jal	6400a2a8 <msgbox_create>
64007e1c:	24e46028 	addiu	a0,a3,24616
64007e20:	8e71e540 	lw	s1,-6848(s3)
64007e24:	ae02006c 	sw	v0,108(s0)
64007e28:	8e2b006c 	lw	t3,108(s1)
64007e2c:	11600085 	beqz	t3,64008044 <browser_scene_browsing+0x600>
64007e30:	00000000 	nop
64007e34:	8e2b0018 	lw	t3,24(s1)
64007e38:	afa00448 	sw	zero,1096(sp)
64007e3c:	9168001e 	lbu	t0,30(t3)
64007e40:	9165001d 	lbu	a1,29(t3)
64007e44:	00084a00 	sll	t1,t0,0x8
64007e48:	01251025 	or	v0,t1,a1
64007e4c:	8e260014 	lw	a2,20(s1)
64007e50:	a7a2044e 	sh	v0,1102(sp)
64007e54:	90c30013 	lbu	v1,19(a2)
64007e58:	90ca0012 	lbu	t2,18(a2)
64007e5c:	0003fa00 	sll	ra,v1,0x8
64007e60:	3c196400 	lui	t9,0x6400
64007e64:	03eac025 	or	t8,ra,t2
64007e68:	27a40448 	addiu	a0,sp,1096
64007e6c:	27256020 	addiu	a1,t9,24608
64007e70:	0d00284a 	jal	6400a128 <headbar_create>
64007e74:	a7b8044c 	sh	t8,1100(sp)
64007e78:	8e6fe540 	lw	t7,-6848(s3)
64007e7c:	ae220068 	sw	v0,104(s1)
64007e80:	8de40068 	lw	a0,104(t7)
64007e84:	1480006b 	bnez	a0,64008034 <browser_scene_browsing+0x5f0>
64007e88:	00000000 	nop
64007e8c:	0d002ac1 	jal	6400ab04 <__errno>
64007e90:	3c106401 	lui	s0,0x6401
64007e94:	0d002ab8 	jal	6400aae0 <getpid>
64007e98:	00408821 	move	s1,v0
64007e9c:	8e250000 	lw	a1,0(s1)
64007ea0:	3c0e6401 	lui	t6,0x6401
64007ea4:	3c0d6401 	lui	t5,0x6401
64007ea8:	240c015b 	li	t4,347
64007eac:	2613c398 	addiu	s3,s0,-15464
64007eb0:	25c4d120 	addiu	a0,t6,-12000
64007eb4:	00403021 	move	a2,v0
64007eb8:	25a7cedc 	addiu	a3,t5,-12580
64007ebc:	afac0010 	sw	t4,16(sp)
64007ec0:	0d002fb9 	jal	6400bee4 <printf>
64007ec4:	afb30014 	sw	s3,20(sp)
64007ec8:	0d002061 	jal	64008184 <s_map_init>
64007ecc:	00000000 	nop
64007ed0:	3c046400 	lui	a0,0x6400
64007ed4:	8e53e540 	lw	s3,-6848(s2)
64007ed8:	0d001415 	jal	64005054 <browser_widget_filelist_create>
64007edc:	24846a64 	addiu	a0,a0,27236
64007ee0:	8e43e540 	lw	v1,-6848(s2)
64007ee4:	ae620070 	sw	v0,112(s3)
64007ee8:	8c670070 	lw	a3,112(v1)
64007eec:	10e00067 	beqz	a3,6400808c <browser_scene_browsing+0x648>
64007ef0:	00000000 	nop
64007ef4:	8c640068 	lw	a0,104(v1)
64007ef8:	0d002844 	jal	6400a110 <headbar_paint>
64007efc:	24100001 	li	s0,1
64007f00:	0d001c91 	jal	64007244 <_scene_browsing_paint>
64007f04:	00000000 	nop
64007f08:	3c046401 	lui	a0,0x6401
64007f0c:	8c86e540 	lw	a2,-6848(a0)
64007f10:	27a40450 	addiu	a0,sp,1104
64007f14:	8cc50000 	lw	a1,0(a2)
64007f18:	80aa0001 	lb	t2,1(a1)
64007f1c:	90bf0000 	lbu	ra,0(a1)
64007f20:	000aca00 	sll	t9,t2,0x8
64007f24:	033fc025 	or	t8,t9,ra
64007f28:	afb80450 	sw	t8,1104(sp)
64007f2c:	80af0003 	lb	t7,3(a1)
64007f30:	90b30002 	lbu	s3,2(a1)
64007f34:	000f3a00 	sll	a3,t7,0x8
64007f38:	00f38825 	or	s1,a3,s3
64007f3c:	afb10454 	sw	s1,1108(sp)
64007f40:	80ae0005 	lb	t6,5(a1)
64007f44:	90ad0004 	lbu	t5,4(a1)
64007f48:	000e6200 	sll	t4,t6,0x8
64007f4c:	018d5825 	or	t3,t4,t5
64007f50:	afab0458 	sw	t3,1112(sp)
64007f54:	80a80007 	lb	t0,7(a1)
64007f58:	90a20006 	lbu	v0,6(a1)
64007f5c:	00084a00 	sll	t1,t0,0x8
64007f60:	01223025 	or	a2,t1,v0
64007f64:	afa6045c 	sw	a2,1116(sp)
64007f68:	afa00460 	sw	zero,1120(sp)
64007f6c:	0d00297b 	jal	6400a5ec <fusion_set_last_frame>
64007f70:	afa00464 	sw	zero,1124(sp)
64007f74:	0d00297e 	jal	6400a5f8 <fusion_display>
64007f78:	00002021 	move	a0,zero
64007f7c:	2404ffff 	li	a0,-1
64007f80:	0d00292d 	jal	6400a4b4 <clear_key_msg_queue>
64007f84:	2405ffff 	li	a1,-1
64007f88:	2404ffff 	li	a0,-1
64007f8c:	0d00292d 	jal	6400a4b4 <clear_key_msg_queue>
64007f90:	00002821 	move	a1,zero
64007f94:	2404ffff 	li	a0,-1
64007f98:	0d00292d 	jal	6400a4b4 <clear_key_msg_queue>
64007f9c:	24050001 	li	a1,1
64007fa0:	3c036400 	lui	v1,0x6400
64007fa4:	0d002924 	jal	6400a490 <register_sys_dispatcher>
64007fa8:	2464728c 	addiu	a0,v1,29324
64007fac:	10000003 	b	64007fbc <browser_scene_browsing+0x578>
64007fb0:	00000000 	nop
64007fb4:	0d002921 	jal	6400a484 <dispatch_msg>
64007fb8:	00000000 	nop
64007fbc:	0d002918 	jal	6400a460 <get_msg>
64007fc0:	27a40020 	addiu	a0,sp,32
64007fc4:	1050fffb 	beq	v0,s0,64007fb4 <browser_scene_browsing+0x570>
64007fc8:	27a40020 	addiu	a0,sp,32
64007fcc:	0d002927 	jal	6400a49c <unregister_sys_dispatcher>
64007fd0:	00000000 	nop
64007fd4:	1000fed4 	b	64007b28 <browser_scene_browsing+0xe4>
64007fd8:	8e43e540 	lw	v1,-6848(s2)
64007fdc:	90a90013 	lbu	t1,19(a1)
64007fe0:	90a60012 	lbu	a2,18(a1)
64007fe4:	00095200 	sll	t2,t1,0x8
64007fe8:	0d00295a 	jal	6400a568 <sty_create_bitmap>
64007fec:	01462025 	or	a0,t2,a2
64007ff0:	ae22001c 	sw	v0,28(s1)
64007ff4:	8e71e540 	lw	s1,-6848(s3)
64007ff8:	8e22001c 	lw	v0,28(s1)
64007ffc:	5440ff6c 	bnezl	v0,64007db0 <browser_scene_browsing+0x36c>
64008000:	8e380000 	lw	t8,0(s1)
64008004:	0d002ac1 	jal	6400ab04 <__errno>
64008008:	00000000 	nop
6400800c:	0d002ab8 	jal	6400aae0 <getpid>
64008010:	00409821 	move	s3,v0
64008014:	3c046401 	lui	a0,0x6401
64008018:	3c086401 	lui	t0,0x6401
6400801c:	8e650000 	lw	a1,0(s3)
64008020:	2484c800 	addiu	a0,a0,-14336
64008024:	00403021 	move	a2,v0
64008028:	2507cedc 	addiu	a3,t0,-12580
6400802c:	1000feaf 	b	64007aec <browser_scene_browsing+0xa8>
64008030:	24030469 	li	v1,1129
64008034:	0d002844 	jal	6400a110 <headbar_paint>
64008038:	00000000 	nop
6400803c:	1000ffa2 	b	64007ec8 <browser_scene_browsing+0x484>
64008040:	00000000 	nop
64008044:	0d002ac1 	jal	6400ab04 <__errno>
64008048:	00000000 	nop
6400804c:	0d002ab8 	jal	6400aae0 <getpid>
64008050:	00408821 	move	s1,v0
64008054:	8e250000 	lw	a1,0(s1)
64008058:	3c0d6401 	lui	t5,0x6401
6400805c:	3c046401 	lui	a0,0x6401
64008060:	3c076401 	lui	a3,0x6401
64008064:	240e018f 	li	t6,399
64008068:	25acc384 	addiu	t4,t5,-15484
6400806c:	2484d15c 	addiu	a0,a0,-11940
64008070:	00403021 	move	a2,v0
64008074:	24e7cedc 	addiu	a3,a3,-12580
64008078:	afae0010 	sw	t6,16(sp)
6400807c:	0d002fb9 	jal	6400bee4 <printf>
64008080:	afac0014 	sw	t4,20(sp)
64008084:	1000ff6b 	b	64007e34 <browser_scene_browsing+0x3f0>
64008088:	8e71e540 	lw	s1,-6848(s3)
6400808c:	0d002ac1 	jal	6400ab04 <__errno>
64008090:	00000000 	nop
64008094:	0d002ab8 	jal	6400aae0 <getpid>
64008098:	00408021 	move	s0,v0
6400809c:	8e050000 	lw	a1,0(s0)
640080a0:	3c0a6401 	lui	t2,0x6401
640080a4:	3c1f6401 	lui	ra,0x6401
640080a8:	3c186401 	lui	t8,0x6401
640080ac:	241902c0 	li	t9,704
640080b0:	270fc3ac 	addiu	t7,t8,-15444
640080b4:	2544d198 	addiu	a0,t2,-11880
640080b8:	00403021 	move	a2,v0
640080bc:	27e7cedc 	addiu	a3,ra,-12580
640080c0:	afb90010 	sw	t9,16(sp)
640080c4:	0d002fb9 	jal	6400bee4 <printf>
640080c8:	afaf0014 	sw	t7,20(sp)
640080cc:	1000ff89 	b	64007ef4 <browser_scene_browsing+0x4b0>
640080d0:	8e43e540 	lw	v1,-6848(s2)
640080d4:	0d002975 	jal	6400a5d4 <sys_get_default_font_file>
640080d8:	00000000 	nop
640080dc:	00402021 	move	a0,v0
640080e0:	0d002f8b 	jal	6400be2c <gui_create_font>
640080e4:	24050010 	li	a1,16
640080e8:	8e46e540 	lw	a2,-6848(s2)
640080ec:	ae02000c 	sw	v0,12(s0)
640080f0:	8cc4000c 	lw	a0,12(a2)
640080f4:	04800017 	bltz	a0,64008154 <browser_scene_browsing+0x710>
640080f8:	00000000 	nop
640080fc:	0d002fa9 	jal	6400bea4 <gui_dc_set_default_fontface>
64008100:	00000000 	nop
64008104:	0441fec6 	bgez	v0,64007c20 <browser_scene_browsing+0x1dc>
64008108:	00000000 	nop
6400810c:	0d002ac1 	jal	6400ab04 <__errno>
64008110:	00000000 	nop
64008114:	0d002ab8 	jal	6400aae0 <getpid>
64008118:	00408021 	move	s0,v0
6400811c:	3c0d6401 	lui	t5,0x6401
64008120:	3c0c6401 	lui	t4,0x6401
64008124:	8e050000 	lw	a1,0(s0)
64008128:	25a4d1d8 	addiu	a0,t5,-11816
6400812c:	00403021 	move	a2,v0
64008130:	2587cedc 	addiu	a3,t4,-12580
64008134:	24030391 	li	v1,913
64008138:	3c0f6401 	lui	t7,0x6401
6400813c:	25eec360 	addiu	t6,t7,-15520
64008140:	afa30010 	sw	v1,16(sp)
64008144:	0d002fb9 	jal	6400bee4 <printf>
64008148:	afae0014 	sw	t6,20(sp)
6400814c:	1000feb4 	b	64007c20 <browser_scene_browsing+0x1dc>
64008150:	00000000 	nop
64008154:	0d002ac1 	jal	6400ab04 <__errno>
64008158:	00000000 	nop
6400815c:	0d002ab8 	jal	6400aae0 <getpid>
64008160:	00409821 	move	s3,v0
64008164:	3c0b6401 	lui	t3,0x6401
64008168:	3c0a6401 	lui	t2,0x6401
6400816c:	8e650000 	lw	a1,0(s3)
64008170:	2564d220 	addiu	a0,t3,-11744
64008174:	00403021 	move	a2,v0
64008178:	2547cedc 	addiu	a3,t2,-12580
6400817c:	1000ffee 	b	64008138 <browser_scene_browsing+0x6f4>
64008180:	2403038b 	li	v1,907

64008184 <s_map_init>:
64008184:	27bdffd8 	addiu	sp,sp,-40
64008188:	3c186401 	lui	t8,0x6401
6400818c:	afb00018 	sw	s0,24(sp)
64008190:	3c0f6401 	lui	t7,0x6401
64008194:	2710e958 	addiu	s0,t8,-5800
64008198:	3c086401 	lui	t0,0x6401
6400819c:	25eed260 	addiu	t6,t7,-11680
640081a0:	2507d280 	addiu	a3,t0,-11648
640081a4:	afbf0024 	sw	ra,36(sp)
640081a8:	afb20020 	sw	s2,32(sp)
640081ac:	261f0010 	addiu	ra,s0,16
640081b0:	3c0d6401 	lui	t5,0x6401
640081b4:	24090002 	li	t1,2
640081b8:	24120001 	li	s2,1
640081bc:	af12e958 	sw	s2,-5800(t8)
640081c0:	ae0e0004 	sw	t6,4(s0)
640081c4:	25abe9f8 	addiu	t3,t5,-5640
640081c8:	afe70004 	sw	a3,4(ra)
640081cc:	3c056401 	lui	a1,0x6401
640081d0:	ae090010 	sw	t1,16(s0)
640081d4:	3c026401 	lui	v0,0x6401
640081d8:	3c186401 	lui	t8,0x6401
640081dc:	3c0e6401 	lui	t6,0x6401
640081e0:	3c096401 	lui	t1,0x6401
640081e4:	3c076401 	lui	a3,0x6401
640081e8:	ae0b0008 	sw	t3,8(s0)
640081ec:	260c0020 	addiu	t4,s0,32
640081f0:	260a0030 	addiu	t2,s0,48
640081f4:	2443edf8 	addiu	v1,v0,-4616
640081f8:	afb1001c 	sw	s1,28(sp)
640081fc:	24190003 	li	t9,3
64008200:	24b1d2a0 	addiu	s1,a1,-11616
64008204:	270fd2a8 	addiu	t7,t8,-11608
64008208:	25cdf1f8 	addiu	t5,t6,-3592
6400820c:	240b0004 	li	t3,4
64008210:	2528d2c8 	addiu	t0,t1,-11576
64008214:	24e2f5f8 	addiu	v0,a3,-2568
64008218:	3c046401 	lui	a0,0x6401
6400821c:	afe30008 	sw	v1,8(ra)
64008220:	aff1000c 	sw	s1,12(ra)
64008224:	24060004 	li	a2,4
64008228:	ad91000c 	sw	s1,12(t4)
6400822c:	ad8f0004 	sw	t7,4(t4)
64008230:	ad8d0008 	sw	t5,8(t4)
64008234:	ad51000c 	sw	s1,12(t2)
64008238:	2484d2e8 	addiu	a0,a0,-11544
6400823c:	27a50010 	addiu	a1,sp,16
64008240:	ae190020 	sw	t9,32(s0)
64008244:	ae0b0030 	sw	t3,48(s0)
64008248:	ad480004 	sw	t0,4(t2)
6400824c:	ad420008 	sw	v0,8(t2)
64008250:	ae11000c 	sw	s1,12(s0)
64008254:	0d002fb0 	jal	6400bec0 <get_config>
64008258:	afa00010 	sw	zero,16(sp)
6400825c:	2403ffff 	li	v1,-1
64008260:	10430004 	beq	v0,v1,64008274 <s_map_init+0xf0>
64008264:	24060004 	li	a2,4
64008268:	8faa0010 	lw	t2,16(sp)
6400826c:	1152001a 	beq	t2,s2,640082d8 <s_map_init+0x154>
64008270:	26040040 	addiu	a0,s0,64
64008274:	00066900 	sll	t5,a2,0x4
64008278:	01b04021 	addu	t0,t5,s0
6400827c:	24cf0001 	addiu	t7,a2,1
64008280:	ad11000c 	sw	s1,12(t0)
64008284:	000f7100 	sll	t6,t7,0x4
64008288:	3c116401 	lui	s1,0x6401
6400828c:	01d03821 	addu	a3,t6,s0
64008290:	2630fdf8 	addiu	s0,s1,-520
64008294:	ad100008 	sw	s0,8(t0)
64008298:	3c096401 	lui	t1,0x6401
6400829c:	8fbf0024 	lw	ra,36(sp)
640082a0:	8fb20020 	lw	s2,32(sp)
640082a4:	8fb1001c 	lw	s1,28(sp)
640082a8:	8fb00018 	lw	s0,24(sp)
640082ac:	24020001 	li	v0,1
640082b0:	240b0006 	li	t3,6
640082b4:	2523d2f8 	addiu	v1,t1,-11528
640082b8:	27bd0028 	addiu	sp,sp,40
640082bc:	ad0b0000 	sw	t3,0(t0)
640082c0:	ad030004 	sw	v1,4(t0)
640082c4:	ace0000c 	sw	zero,12(a3)
640082c8:	ace00000 	sw	zero,0(a3)
640082cc:	ace00004 	sw	zero,4(a3)
640082d0:	03e00008 	jr	ra
640082d4:	ace00008 	sw	zero,8(a3)
640082d8:	3c126401 	lui	s2,0x6401
640082dc:	2646f9f8 	addiu	a2,s2,-1544
640082e0:	ac860008 	sw	a2,8(a0)
640082e4:	24060005 	li	a2,5
640082e8:	00066900 	sll	t5,a2,0x4
640082ec:	01b04021 	addu	t0,t5,s0
640082f0:	24cf0001 	addiu	t7,a2,1
640082f4:	ac91000c 	sw	s1,12(a0)
640082f8:	241f0005 	li	ra,5
640082fc:	ad11000c 	sw	s1,12(t0)
64008300:	000f7100 	sll	t6,t7,0x4
64008304:	3c116401 	lui	s1,0x6401
64008308:	01d03821 	addu	a3,t6,s0
6400830c:	ae1f0040 	sw	ra,64(s0)
64008310:	2630fdf8 	addiu	s0,s1,-520
64008314:	ad100008 	sw	s0,8(t0)
64008318:	3c196401 	lui	t9,0x6401
6400831c:	3c096401 	lui	t1,0x6401
64008320:	8fbf0024 	lw	ra,36(sp)
64008324:	8fb20020 	lw	s2,32(sp)
64008328:	8fb1001c 	lw	s1,28(sp)
6400832c:	8fb00018 	lw	s0,24(sp)
64008330:	272cd320 	addiu	t4,t9,-11488
64008334:	24020001 	li	v0,1
64008338:	240b0006 	li	t3,6
6400833c:	2523d2f8 	addiu	v1,t1,-11528
64008340:	27bd0028 	addiu	sp,sp,40
64008344:	ac8c0004 	sw	t4,4(a0)
64008348:	ad0b0000 	sw	t3,0(t0)
6400834c:	ad030004 	sw	v1,4(t0)
64008350:	ace0000c 	sw	zero,12(a3)
64008354:	ace00000 	sw	zero,0(a3)
64008358:	ace00004 	sw	zero,4(a3)
6400835c:	03e00008 	jr	ra
64008360:	ace00008 	sw	zero,8(a3)

64008364 <is_file_exist>:
64008364:	27bdffa8 	addiu	sp,sp,-88
64008368:	afbf0050 	sw	ra,80(sp)
6400836c:	0d002afd 	jal	6400abf4 <stat>
64008370:	27a50010 	addiu	a1,sp,16
64008374:	14400005 	bnez	v0,6400838c <is_file_exist+0x28>
64008378:	00001821 	move	v1,zero
6400837c:	8fa40018 	lw	a0,24(sp)
64008380:	3083f000 	andi	v1,a0,0xf000
64008384:	38628000 	xori	v0,v1,0x8000
64008388:	2c430001 	sltiu	v1,v0,1
6400838c:	8fbf0050 	lw	ra,80(sp)
64008390:	00601021 	move	v0,v1
64008394:	03e00008 	jr	ra
64008398:	27bd0058 	addiu	sp,sp,88

6400839c <is_dir_exist>:
6400839c:	27bdffa8 	addiu	sp,sp,-88
640083a0:	afbf0050 	sw	ra,80(sp)
640083a4:	0d002afd 	jal	6400abf4 <stat>
640083a8:	27a50010 	addiu	a1,sp,16
640083ac:	14400005 	bnez	v0,640083c4 <is_dir_exist+0x28>
640083b0:	00001821 	move	v1,zero
640083b4:	8fa40018 	lw	a0,24(sp)
640083b8:	3083f000 	andi	v1,a0,0xf000
640083bc:	38624000 	xori	v0,v1,0x4000
640083c0:	2c430001 	sltiu	v1,v0,1
640083c4:	8fbf0050 	lw	ra,80(sp)
640083c8:	00601021 	move	v0,v1
640083cc:	03e00008 	jr	ra
640083d0:	27bd0058 	addiu	sp,sp,88

640083d4 <is_sub_dir>:
640083d4:	27bdf7d8 	addiu	sp,sp,-2088
640083d8:	2ca30001 	sltiu	v1,a1,1
640083dc:	afb00810 	sw	s0,2064(sp)
640083e0:	00808021 	move	s0,a0
640083e4:	2c840001 	sltiu	a0,a0,1
640083e8:	00831025 	or	v0,a0,v1
640083ec:	afb10814 	sw	s1,2068(sp)
640083f0:	afbf0820 	sw	ra,2080(sp)
640083f4:	afb3081c 	sw	s3,2076(sp)
640083f8:	afb20818 	sw	s2,2072(sp)
640083fc:	00a08821 	move	s1,a1
64008400:	14400006 	bnez	v0,6400841c <is_sub_dir+0x48>
64008404:	00001821 	move	v1,zero
64008408:	82030000 	lb	v1,0(s0)
6400840c:	2405002f 	li	a1,47
64008410:	5065000a 	beql	v1,a1,6400843c <is_sub_dir+0x68>
64008414:	82320000 	lb	s2,0(s1)
64008418:	00001821 	move	v1,zero
6400841c:	8fbf0820 	lw	ra,2080(sp)
64008420:	8fb3081c 	lw	s3,2076(sp)
64008424:	8fb20818 	lw	s2,2072(sp)
64008428:	8fb10814 	lw	s1,2068(sp)
6400842c:	8fb00810 	lw	s0,2064(sp)
64008430:	00601021 	move	v0,v1
64008434:	03e00008 	jr	ra
64008438:	27bd0828 	addiu	sp,sp,2088
6400843c:	1643fff7 	bne	s2,v1,6400841c <is_sub_dir+0x48>
64008440:	00001821 	move	v1,zero
64008444:	27a40010 	addiu	a0,sp,16
64008448:	00002821 	move	a1,zero
6400844c:	24060400 	li	a2,1024
64008450:	0d002f28 	jal	6400bca0 <memset>
64008454:	27b30410 	addiu	s3,sp,1040
64008458:	02602021 	move	a0,s3
6400845c:	00002821 	move	a1,zero
64008460:	0d002f28 	jal	6400bca0 <memset>
64008464:	24060400 	li	a2,1024
64008468:	02002821 	move	a1,s0
6400846c:	24060400 	li	a2,1024
64008470:	0d002e4a 	jal	6400b928 <strncpy>
64008474:	27a40010 	addiu	a0,sp,16
64008478:	0d002e19 	jal	6400b864 <strlen>
6400847c:	02002021 	move	a0,s0
64008480:	02202821 	move	a1,s1
64008484:	24060400 	li	a2,1024
64008488:	02602021 	move	a0,s3
6400848c:	0d002e4a 	jal	6400b928 <strncpy>
64008490:	00408021 	move	s0,v0
64008494:	02202021 	move	a0,s1
64008498:	0d002e19 	jal	6400b864 <strlen>
6400849c:	27b10010 	addiu	s1,sp,16
640084a0:	02111821 	addu	v1,s0,s1
640084a4:	8066ffff 	lb	a2,-1(v1)
640084a8:	10d20010 	beq	a2,s2,640084ec <is_sub_dir+0x118>
640084ac:	00402821 	move	a1,v0
640084b0:	02252021 	addu	a0,s1,a1
640084b4:	808903ff 	lb	t1,1023(a0)
640084b8:	2408002f 	li	t0,47
640084bc:	11280013 	beq	t1,t0,6400850c <is_sub_dir+0x138>
640084c0:	02602821 	move	a1,s3
640084c4:	27a40010 	addiu	a0,sp,16
640084c8:	0d002e39 	jal	6400b8e4 <strncmp>
640084cc:	02003021 	move	a2,s0
640084d0:	1440ffd2 	bnez	v0,6400841c <is_sub_dir+0x48>
640084d4:	00001821 	move	v1,zero
640084d8:	02306821 	addu	t5,s1,s0
640084dc:	81ac0400 	lb	t4,1024(t5)
640084e0:	398b002f 	xori	t3,t4,0x2f
640084e4:	1000ffcd 	b	6400841c <is_sub_dir+0x48>
640084e8:	2d630001 	sltiu	v1,t3,1
640084ec:	2404002f 	li	a0,47
640084f0:	a060ffff 	sb	zero,-1(v1)
640084f4:	2463ffff 	addiu	v1,v1,-1
640084f8:	8067ffff 	lb	a3,-1(v1)
640084fc:	10e4fffc 	beq	a3,a0,640084f0 <is_sub_dir+0x11c>
64008500:	2610ffff 	addiu	s0,s0,-1
64008504:	1000ffeb 	b	640084b4 <is_sub_dir+0xe0>
64008508:	02252021 	addu	a0,s1,a1
6400850c:	00801821 	move	v1,a0
64008510:	2404002f 	li	a0,47
64008514:	a06003ff 	sb	zero,1023(v1)
64008518:	2463ffff 	addiu	v1,v1,-1
6400851c:	806a03ff 	lb	t2,1023(v1)
64008520:	5144fffd 	beql	t2,a0,64008518 <is_sub_dir+0x144>
64008524:	a06003ff 	sb	zero,1023(v1)
64008528:	1000ffe6 	b	640084c4 <is_sub_dir+0xf0>
6400852c:	02602821 	move	a1,s3

64008530 <in_same_disk>:
64008530:	27bdffd8 	addiu	sp,sp,-40
64008534:	3c026401 	lui	v0,0x6401
64008538:	afb00018 	sw	s0,24(sp)
6400853c:	2450c77c 	addiu	s0,v0,-14468
64008540:	afb1001c 	sw	s1,28(sp)
64008544:	00a08821 	move	s1,a1
64008548:	02002821 	move	a1,s0
6400854c:	afb20020 	sw	s2,32(sp)
64008550:	afbf0024 	sw	ra,36(sp)
64008554:	0d002e7a 	jal	6400b9e8 <strstr>
64008558:	00809021 	move	s2,a0
6400855c:	14400009 	bnez	v0,64008584 <in_same_disk+0x54>
64008560:	02202021 	move	a0,s1
64008564:	3c036401 	lui	v1,0x6401
64008568:	2470c770 	addiu	s0,v1,-14480
6400856c:	02402021 	move	a0,s2
64008570:	0d002e7a 	jal	6400b9e8 <strstr>
64008574:	02002821 	move	a1,s0
64008578:	1040000e 	beqz	v0,640085b4 <in_same_disk+0x84>
6400857c:	3c046401 	lui	a0,0x6401
64008580:	02202021 	move	a0,s1
64008584:	0d002e7a 	jal	6400b9e8 <strstr>
64008588:	02002821 	move	a1,s0
6400858c:	14400002 	bnez	v0,64008598 <in_same_disk+0x68>
64008590:	24030001 	li	v1,1
64008594:	00001821 	move	v1,zero
64008598:	8fbf0024 	lw	ra,36(sp)
6400859c:	8fb20020 	lw	s2,32(sp)
640085a0:	8fb1001c 	lw	s1,28(sp)
640085a4:	8fb00018 	lw	s0,24(sp)
640085a8:	00601021 	move	v0,v1
640085ac:	03e00008 	jr	ra
640085b0:	27bd0028 	addiu	sp,sp,40
640085b4:	2490c788 	addiu	s0,a0,-14456
640085b8:	02002821 	move	a1,s0
640085bc:	0d002e7a 	jal	6400b9e8 <strstr>
640085c0:	02402021 	move	a0,s2
640085c4:	1440ffef 	bnez	v0,64008584 <in_same_disk+0x54>
640085c8:	02202021 	move	a0,s1
640085cc:	0d002ac1 	jal	6400ab04 <__errno>
640085d0:	00000000 	nop
640085d4:	0d002ab8 	jal	6400aae0 <getpid>
640085d8:	00408021 	move	s0,v0
640085dc:	8e050000 	lw	a1,0(s0)
640085e0:	3c066401 	lui	a2,0x6401
640085e4:	3c096401 	lui	t1,0x6401
640085e8:	3c076401 	lui	a3,0x6401
640085ec:	24c4c800 	addiu	a0,a2,-14336
640085f0:	240a00e2 	li	t2,226
640085f4:	2528c3c4 	addiu	t0,t1,-15420
640085f8:	00403021 	move	a2,v0
640085fc:	24e7d340 	addiu	a3,a3,-11456
64008600:	afaa0010 	sw	t2,16(sp)
64008604:	0d002fb9 	jal	6400bee4 <printf>
64008608:	afa80014 	sw	t0,20(sp)
6400860c:	1000ffe2 	b	64008598 <in_same_disk+0x68>
64008610:	00001821 	move	v1,zero

64008614 <remove_file>:
64008614:	27bdffd0 	addiu	sp,sp,-48
64008618:	afb10024 	sw	s1,36(sp)
6400861c:	afb00020 	sw	s0,32(sp)
64008620:	3c026401 	lui	v0,0x6401
64008624:	afbf0028 	sw	ra,40(sp)
64008628:	8c43e53c 	lw	v1,-6852(v0)
6400862c:	24100001 	li	s0,1
64008630:	00808821 	move	s1,a0
64008634:	1070000b 	beq	v1,s0,64008664 <remove_file+0x50>
64008638:	2402fffe 	li	v0,-2
6400863c:	0d002b15 	jal	6400ac54 <remove>
64008640:	00000000 	nop
64008644:	14400011 	bnez	v0,6400868c <remove_file+0x78>
64008648:	00000000 	nop
6400864c:	3c056401 	lui	a1,0x6401
64008650:	8ca4e0bc 	lw	a0,-8004(a1)
64008654:	24060001 	li	a2,1
64008658:	10900007 	beq	a0,s0,64008678 <remove_file+0x64>
6400865c:	02202821 	move	a1,s1
64008660:	00001021 	move	v0,zero
64008664:	8fbf0028 	lw	ra,40(sp)
64008668:	8fb10024 	lw	s1,36(sp)
6400866c:	8fb00020 	lw	s0,32(sp)
64008670:	03e00008 	jr	ra
64008674:	27bd0030 	addiu	sp,sp,48
64008678:	3c076401 	lui	a3,0x6401
6400867c:	0d002aa6 	jal	6400aa98 <fsel_update>
64008680:	8ce4e0d0 	lw	a0,-7984(a3)
64008684:	1000fff7 	b	64008664 <remove_file+0x50>
64008688:	00001021 	move	v0,zero
6400868c:	0d002ac1 	jal	6400ab04 <__errno>
64008690:	00000000 	nop
64008694:	0d002ab8 	jal	6400aae0 <getpid>
64008698:	00408021 	move	s0,v0
6400869c:	8e050000 	lw	a1,0(s0)
640086a0:	3c066401 	lui	a2,0x6401
640086a4:	3c0b6401 	lui	t3,0x6401
640086a8:	3c096401 	lui	t1,0x6401
640086ac:	24c4d354 	addiu	a0,a2,-11436
640086b0:	240a02f8 	li	t2,760
640086b4:	2528c3d4 	addiu	t0,t1,-15404
640086b8:	00403021 	move	a2,v0
640086bc:	2567d340 	addiu	a3,t3,-11456
640086c0:	afaa0010 	sw	t2,16(sp)
640086c4:	afa80014 	sw	t0,20(sp)
640086c8:	0d002fb9 	jal	6400bee4 <printf>
640086cc:	afb10018 	sw	s1,24(sp)
640086d0:	1000ffe4 	b	64008664 <remove_file+0x50>
640086d4:	2402ffff 	li	v0,-1

640086d8 <copy_file>:
640086d8:	27bdff48 	addiu	sp,sp,-184
640086dc:	afb600b0 	sw	s6,176(sp)
640086e0:	afb500ac 	sw	s5,172(sp)
640086e4:	afb400a8 	sw	s4,168(sp)
640086e8:	afb200a0 	sw	s2,160(sp)
640086ec:	afb00098 	sw	s0,152(sp)
640086f0:	afbf00b4 	sw	ra,180(sp)
640086f4:	afb300a4 	sw	s3,164(sp)
640086f8:	afb1009c 	sw	s1,156(sp)
640086fc:	3c156401 	lui	s5,0x6401
64008700:	8ea2e53c 	lw	v0,-6852(s5)
64008704:	24100001 	li	s0,1
64008708:	0080a021 	move	s4,a0
6400870c:	00a0b021 	move	s6,a1
64008710:	00009021 	move	s2,zero
64008714:	10500005 	beq	v0,s0,6400872c <copy_file+0x54>
64008718:	2406fffe 	li	a2,-2
6400871c:	0d002dba 	jal	6400b6e8 <strcmp>
64008720:	00000000 	nop
64008724:	1440000c 	bnez	v0,64008758 <copy_file+0x80>
64008728:	00003021 	move	a2,zero
6400872c:	8fbf00b4 	lw	ra,180(sp)
64008730:	8fb600b0 	lw	s6,176(sp)
64008734:	8fb500ac 	lw	s5,172(sp)
64008738:	8fb400a8 	lw	s4,168(sp)
6400873c:	8fb300a4 	lw	s3,164(sp)
64008740:	8fb200a0 	lw	s2,160(sp)
64008744:	8fb1009c 	lw	s1,156(sp)
64008748:	8fb00098 	lw	s0,152(sp)
6400874c:	00c01021 	move	v0,a2
64008750:	03e00008 	jr	ra
64008754:	27bd00b8 	addiu	sp,sp,184
64008758:	0d0020d9 	jal	64008364 <is_file_exist>
6400875c:	02c02021 	move	a0,s6
64008760:	10500063 	beq	v0,s0,640088f0 <copy_file+0x218>
64008764:	00408821 	move	s1,v0
64008768:	02c02021 	move	a0,s6
6400876c:	0d002b0f 	jal	6400ac3c <statfs>
64008770:	27a50020 	addiu	a1,sp,32
64008774:	14400104 	bnez	v0,64008b88 <copy_file+0x4b0>
64008778:	02802021 	move	a0,s4
6400877c:	0d002afd 	jal	6400abf4 <stat>
64008780:	27a50058 	addiu	a1,sp,88
64008784:	14400126 	bnez	v0,64008c20 <copy_file+0x548>
64008788:	8fb10024 	lw	s1,36(sp)
6400878c:	1220001f 	beqz	s1,6400880c <copy_file+0x134>
64008790:	8fae0030 	lw	t6,48(sp)
64008794:	24050001 	li	a1,1
64008798:	12250009 	beq	s1,a1,640087c0 <copy_file+0xe8>
6400879c:	00009021 	move	s2,zero
640087a0:	24030001 	li	v1,1
640087a4:	2e440015 	sltiu	a0,s2,21
640087a8:	108000e4 	beqz	a0,64008b3c <copy_file+0x464>
640087ac:	00000000 	nop
640087b0:	26520001 	addiu	s2,s2,1
640087b4:	02433804 	sllv	a3,v1,s2
640087b8:	14f1fffb 	bne	a3,s1,640087a8 <copy_file+0xd0>
640087bc:	2e440015 	sltiu	a0,s2,21
640087c0:	8fa40078 	lw	a0,120(sp)
640087c4:	8fa5007c 	lw	a1,124(sp)
640087c8:	262cffff 	addiu	t4,s1,-1
640087cc:	00005821 	move	t3,zero
640087d0:	008c3024 	and	a2,a0,t4
640087d4:	00ab5024 	and	t2,a1,t3
640087d8:	00ca4825 	or	t1,a2,t2
640087dc:	02404027 	nor	t0,s2,zero
640087e0:	02443006 	srlv	a2,a0,s2
640087e4:	01054004 	sllv	t0,a1,t0
640087e8:	02453806 	srlv	a3,a1,s2
640087ec:	00084040 	sll	t0,t0,0x1
640087f0:	00c83025 	or	a2,a2,t0
640087f4:	32480020 	andi	t0,s2,0x20
640087f8:	00e8300b 	movn	a2,a3,t0
640087fc:	0008380b 	movn	a3,zero,t0
64008800:	0009402b 	sltu	t0,zero,t1
64008804:	01069021 	addu	s2,t0,a2
64008808:	8fae0030 	lw	t6,48(sp)
6400880c:	024e682b 	sltu	t5,s2,t6
64008810:	11a000ef 	beqz	t5,64008bd0 <copy_file+0x4f8>
64008814:	3c040001 	lui	a0,0x1
64008818:	0d002fc8 	jal	6400bf20 <sys_mem_allocate>
6400881c:	2405000a 	li	a1,10
64008820:	10400136 	beqz	v0,64008cfc <copy_file+0x624>
64008824:	00409021 	move	s2,v0
64008828:	02802021 	move	a0,s4
6400882c:	0d002b18 	jal	6400ac60 <open>
64008830:	00002821 	move	a1,zero
64008834:	04400105 	bltz	v0,64008c4c <copy_file+0x574>
64008838:	00409821 	move	s3,v0
6400883c:	00402021 	move	a0,v0
64008840:	24050025 	li	a1,37
64008844:	0d002b12 	jal	6400ac48 <fcntl>
64008848:	00003021 	move	a2,zero
6400884c:	02c02021 	move	a0,s6
64008850:	0d002b18 	jal	6400ac60 <open>
64008854:	24050201 	li	a1,513
64008858:	04400111 	bltz	v0,64008ca0 <copy_file+0x5c8>
6400885c:	00408821 	move	s1,v0
64008860:	00402021 	move	a0,v0
64008864:	24050025 	li	a1,37
64008868:	0d002b12 	jal	6400ac48 <fcntl>
6400886c:	00003021 	move	a2,zero
64008870:	1000000a 	b	6400889c <copy_file+0x1c4>
64008874:	3c146401 	lui	s4,0x6401
64008878:	02402821 	move	a1,s2
6400887c:	0d002b03 	jal	6400ac0c <write>
64008880:	02003021 	move	a2,s0
64008884:	0050182a 	slt	v1,v0,s0
64008888:	14600039 	bnez	v1,64008970 <copy_file+0x298>
6400888c:	8ea7e53c 	lw	a3,-6852(s5)
64008890:	24090001 	li	t1,1
64008894:	10e90036 	beq	a3,t1,64008970 <copy_file+0x298>
64008898:	00000000 	nop
6400889c:	02602021 	move	a0,s3
640088a0:	02402821 	move	a1,s2
640088a4:	0d002b00 	jal	6400ac00 <read>
640088a8:	3c060001 	lui	a2,0x1
640088ac:	00408021 	move	s0,v0
640088b0:	3c1f6401 	lui	ra,0x6401
640088b4:	3c020001 	lui	v0,0x1
640088b8:	0050182a 	slt	v1,v0,s0
640088bc:	27e4d38c 	addiu	a0,ra,-11380
640088c0:	2685d340 	addiu	a1,s4,-11456
640088c4:	12000087 	beqz	s0,64008ae4 <copy_file+0x40c>
640088c8:	2406023d 	li	a2,573
640088cc:	2408ffff 	li	t0,-1
640088d0:	12080086 	beq	s0,t0,64008aec <copy_file+0x414>
640088d4:	00000000 	nop
640088d8:	5060ffe7 	beqzl	v1,64008878 <copy_file+0x1a0>
640088dc:	02202021 	move	a0,s1
640088e0:	0d002fb9 	jal	6400bee4 <printf>
640088e4:	00000000 	nop
640088e8:	1000ffe3 	b	64008878 <copy_file+0x1a0>
640088ec:	02202021 	move	a0,s1
640088f0:	3c136401 	lui	s3,0x6401
640088f4:	8e64e540 	lw	a0,-6848(s3)
640088f8:	8c850070 	lw	a1,112(a0)
640088fc:	8ca30010 	lw	v1,16(a1)
64008900:	10620074 	beq	v1,v0,64008ad4 <copy_file+0x3fc>
64008904:	3c0c6401 	lui	t4,0x6401
64008908:	25900200 	addiu	s0,t4,512
6400890c:	8c8b0050 	lw	t3,80(a0)
64008910:	ae000004 	sw	zero,4(s0)
64008914:	916a001e 	lbu	t2,30(t3)
64008918:	9169001d 	lbu	t1,29(t3)
6400891c:	000a4200 	sll	t0,t2,0x8
64008920:	01093825 	or	a3,t0,t1
64008924:	3c066400 	lui	a2,0x6400
64008928:	24c55fac 	addiu	a1,a2,24492
6400892c:	24040001 	li	a0,1
64008930:	00003021 	move	a2,zero
64008934:	a6070008 	sh	a3,8(s0)
64008938:	0d002903 	jal	6400a40c <set_single_shot_timer>
6400893c:	ae02000c 	sw	v0,12(s0)
64008940:	0d002aaf 	jal	6400aabc <sem_wait>
64008944:	02002021 	move	a0,s0
64008948:	8e040010 	lw	a0,16(s0)
6400894c:	1480ff77 	bnez	a0,6400872c <copy_file+0x54>
64008950:	2406fffe 	li	a2,-2
64008954:	8e6ee540 	lw	t6,-6848(s3)
64008958:	02c02021 	move	a0,s6
6400895c:	8dcd0070 	lw	t5,112(t6)
64008960:	0d002185 	jal	64008614 <remove_file>
64008964:	adb10010 	sw	s1,16(t5)
64008968:	1000ff80 	b	6400876c <copy_file+0x94>
6400896c:	02c02021 	move	a0,s6
64008970:	0d002ac1 	jal	6400ab04 <__errno>
64008974:	2415ffff 	li	s5,-1
64008978:	8c4e0000 	lw	t6,0(v0)
6400897c:	3c0d6401 	lui	t5,0x6401
64008980:	0d002ac1 	jal	6400ab04 <__errno>
64008984:	adaee954 	sw	t6,-5804(t5)
64008988:	0d002ab8 	jal	6400aae0 <getpid>
6400898c:	00408021 	move	s0,v0
64008990:	3c0b6401 	lui	t3,0x6401
64008994:	3c046401 	lui	a0,0x6401
64008998:	240c0242 	li	t4,578
6400899c:	256ac3e0 	addiu	t2,t3,-15392
640089a0:	8e050000 	lw	a1,0(s0)
640089a4:	2484c800 	addiu	a0,a0,-14336
640089a8:	00403021 	move	a2,v0
640089ac:	2687d340 	addiu	a3,s4,-11456
640089b0:	afac0010 	sw	t4,16(sp)
640089b4:	afaa0014 	sw	t2,20(sp)
640089b8:	0d002fb9 	jal	6400bee4 <printf>
640089bc:	00000000 	nop
640089c0:	0d002fcb 	jal	6400bf2c <sys_mem_free>
640089c4:	02402021 	move	a0,s2
640089c8:	0d002afa 	jal	6400abe8 <close>
640089cc:	02602021 	move	a0,s3
640089d0:	0d002afa 	jal	6400abe8 <close>
640089d4:	02202021 	move	a0,s1
640089d8:	2412ffff 	li	s2,-1
640089dc:	10520019 	beq	v0,s2,64008a44 <copy_file+0x36c>
640089e0:	00000000 	nop
640089e4:	16a00027 	bnez	s5,64008a84 <copy_file+0x3ac>
640089e8:	3c196401 	lui	t9,0x6401
640089ec:	8f25e0bc 	lw	a1,-8004(t9)
640089f0:	24060001 	li	a2,1
640089f4:	10a6000d 	beq	a1,a2,64008a2c <copy_file+0x354>
640089f8:	3c1f6401 	lui	ra,0x6401
640089fc:	02a03021 	move	a2,s5
64008a00:	8fbf00b4 	lw	ra,180(sp)
64008a04:	8fb600b0 	lw	s6,176(sp)
64008a08:	8fb500ac 	lw	s5,172(sp)
64008a0c:	8fb400a8 	lw	s4,168(sp)
64008a10:	8fb300a4 	lw	s3,164(sp)
64008a14:	8fb200a0 	lw	s2,160(sp)
64008a18:	8fb1009c 	lw	s1,156(sp)
64008a1c:	8fb00098 	lw	s0,152(sp)
64008a20:	00c01021 	move	v0,a2
64008a24:	03e00008 	jr	ra
64008a28:	27bd00b8 	addiu	sp,sp,184
64008a2c:	8fe4e0d0 	lw	a0,-7984(ra)
64008a30:	00003021 	move	a2,zero
64008a34:	0d002aa6 	jal	6400aa98 <fsel_update>
64008a38:	02c02821 	move	a1,s6
64008a3c:	1000fff0 	b	64008a00 <copy_file+0x328>
64008a40:	02a03021 	move	a2,s5
64008a44:	0d002ac1 	jal	6400ab04 <__errno>
64008a48:	3c156401 	lui	s5,0x6401
64008a4c:	0d002ab8 	jal	6400aae0 <getpid>
64008a50:	0040a021 	move	s4,v0
64008a54:	3c116401 	lui	s1,0x6401
64008a58:	8e850000 	lw	a1,0(s4)
64008a5c:	3c186401 	lui	t8,0x6401
64008a60:	26a7d340 	addiu	a3,s5,-11456
64008a64:	240f024d 	li	t7,589
64008a68:	2704c800 	addiu	a0,t8,-14336
64008a6c:	00403021 	move	a2,v0
64008a70:	2633c3e0 	addiu	s3,s1,-15392
64008a74:	afaf0010 	sw	t7,16(sp)
64008a78:	afb30014 	sw	s3,20(sp)
64008a7c:	0d002fb9 	jal	6400bee4 <printf>
64008a80:	2415ffff 	li	s5,-1
64008a84:	0d002ac1 	jal	6400ab04 <__errno>
64008a88:	00000000 	nop
64008a8c:	0d002ab8 	jal	6400aae0 <getpid>
64008a90:	00408021 	move	s0,v0
64008a94:	8e050000 	lw	a1,0(s0)
64008a98:	3c096401 	lui	t1,0x6401
64008a9c:	3c086401 	lui	t0,0x6401
64008aa0:	3c076401 	lui	a3,0x6401
64008aa4:	00403021 	move	a2,v0
64008aa8:	24e4c800 	addiu	a0,a3,-14336
64008aac:	2403025a 	li	v1,602
64008ab0:	2502c3e0 	addiu	v0,t0,-15392
64008ab4:	2527d340 	addiu	a3,t1,-11456
64008ab8:	afa30010 	sw	v1,16(sp)
64008abc:	0d002fb9 	jal	6400bee4 <printf>
64008ac0:	afa20014 	sw	v0,20(sp)
64008ac4:	0d002b15 	jal	6400ac54 <remove>
64008ac8:	02c02021 	move	a0,s6
64008acc:	1000ffcc 	b	64008a00 <copy_file+0x328>
64008ad0:	02a03021 	move	a2,s5
64008ad4:	0d002185 	jal	64008614 <remove_file>
64008ad8:	02c02021 	move	a0,s6
64008adc:	1000ff23 	b	6400876c <copy_file+0x94>
64008ae0:	02c02021 	move	a0,s6
64008ae4:	1000ffb6 	b	640089c0 <copy_file+0x2e8>
64008ae8:	0000a821 	move	s5,zero
64008aec:	0d002ac1 	jal	6400ab04 <__errno>
64008af0:	3c156401 	lui	s5,0x6401
64008af4:	8c590000 	lw	t9,0(v0)
64008af8:	3c056401 	lui	a1,0x6401
64008afc:	0d002ac1 	jal	6400ab04 <__errno>
64008b00:	acb9e954 	sw	t9,-5804(a1)
64008b04:	0d002ab8 	jal	6400aae0 <getpid>
64008b08:	0040a021 	move	s4,v0
64008b0c:	8e850000 	lw	a1,0(s4)
64008b10:	3c066401 	lui	a2,0x6401
64008b14:	3c186401 	lui	t8,0x6401
64008b18:	26afc3e0 	addiu	t7,s5,-15392
64008b1c:	24c4c800 	addiu	a0,a2,-14336
64008b20:	24100239 	li	s0,569
64008b24:	00403021 	move	a2,v0
64008b28:	2707d340 	addiu	a3,t8,-11456
64008b2c:	2415ffff 	li	s5,-1
64008b30:	afb00010 	sw	s0,16(sp)
64008b34:	1000ffa0 	b	640089b8 <copy_file+0x2e0>
64008b38:	afaf0014 	sw	t7,20(sp)
64008b3c:	0d002ac1 	jal	6400ab04 <__errno>
64008b40:	00000000 	nop
64008b44:	0d002ab8 	jal	6400aae0 <getpid>
64008b48:	00408021 	move	s0,v0
64008b4c:	00403021 	move	a2,v0
64008b50:	8e050000 	lw	a1,0(s0)
64008b54:	3c036401 	lui	v1,0x6401
64008b58:	3c026401 	lui	v0,0x6401
64008b5c:	3c196401 	lui	t9,0x6401
64008b60:	241f01f3 	li	ra,499
64008b64:	2738c3e0 	addiu	t8,t9,-15392
64008b68:	2464d3b4 	addiu	a0,v1,-11340
64008b6c:	2447d340 	addiu	a3,v0,-11456
64008b70:	afb10018 	sw	s1,24(sp)
64008b74:	afbf0010 	sw	ra,16(sp)
64008b78:	0d002fb9 	jal	6400bee4 <printf>
64008b7c:	afb80014 	sw	t8,20(sp)
64008b80:	1000ff0f 	b	640087c0 <copy_file+0xe8>
64008b84:	8fb10024 	lw	s1,36(sp)
64008b88:	0d002ac1 	jal	6400ab04 <__errno>
64008b8c:	3c116401 	lui	s1,0x6401
64008b90:	0d002ab8 	jal	6400aae0 <getpid>
64008b94:	00409021 	move	s2,v0
64008b98:	3c0f6401 	lui	t7,0x6401
64008b9c:	8e450000 	lw	a1,0(s2)
64008ba0:	2624c800 	addiu	a0,s1,-14336
64008ba4:	00403021 	move	a2,v0
64008ba8:	25e7d340 	addiu	a3,t7,-11456
64008bac:	240301dc 	li	v1,476
64008bb0:	3c026401 	lui	v0,0x6401
64008bb4:	245fc3e0 	addiu	ra,v0,-15392
64008bb8:	afa30010 	sw	v1,16(sp)
64008bbc:	afbf0014 	sw	ra,20(sp)
64008bc0:	0d002fb9 	jal	6400bee4 <printf>
64008bc4:	00000000 	nop
64008bc8:	1000fed8 	b	6400872c <copy_file+0x54>
64008bcc:	2406fffe 	li	a2,-2
64008bd0:	0d002ac1 	jal	6400ab04 <__errno>
64008bd4:	3c156401 	lui	s5,0x6401
64008bd8:	0d002ab8 	jal	6400aae0 <getpid>
64008bdc:	00408021 	move	s0,v0
64008be0:	3c146401 	lui	s4,0x6401
64008be4:	8e050000 	lw	a1,0(s0)
64008be8:	3c126401 	lui	s2,0x6401
64008bec:	00403021 	move	a2,v0
64008bf0:	26a4d3e0 	addiu	a0,s5,-11296
64008bf4:	2687d340 	addiu	a3,s4,-11456
64008bf8:	24130207 	li	s3,519
64008bfc:	2651c3e0 	addiu	s1,s2,-15392
64008c00:	afb30010 	sw	s3,16(sp)
64008c04:	afb10014 	sw	s1,20(sp)
64008c08:	0d002fb9 	jal	6400bee4 <printf>
64008c0c:	3c166401 	lui	s6,0x6401
64008c10:	240f001c 	li	t7,28
64008c14:	2406ffff 	li	a2,-1
64008c18:	1000fec4 	b	6400872c <copy_file+0x54>
64008c1c:	aecfe954 	sw	t7,-5804(s6)
64008c20:	0d002ac1 	jal	6400ab04 <__errno>
64008c24:	3c146401 	lui	s4,0x6401
64008c28:	0d002ab8 	jal	6400aae0 <getpid>
64008c2c:	0040a821 	move	s5,v0
64008c30:	3c136401 	lui	s3,0x6401
64008c34:	8ea50000 	lw	a1,0(s5)
64008c38:	2684c800 	addiu	a0,s4,-14336
64008c3c:	00403021 	move	a2,v0
64008c40:	2667d340 	addiu	a3,s3,-11456
64008c44:	1000ffda 	b	64008bb0 <copy_file+0x4d8>
64008c48:	240301e2 	li	v1,482
64008c4c:	0d002ac1 	jal	6400ab04 <__errno>
64008c50:	00000000 	nop
64008c54:	0d002ab8 	jal	6400aae0 <getpid>
64008c58:	00408821 	move	s1,v0
64008c5c:	8e250000 	lw	a1,0(s1)
64008c60:	3c086401 	lui	t0,0x6401
64008c64:	3c046401 	lui	a0,0x6401
64008c68:	3c076401 	lui	a3,0x6401
64008c6c:	00403021 	move	a2,v0
64008c70:	24090218 	li	t1,536
64008c74:	2503c3e0 	addiu	v1,t0,-15392
64008c78:	2484d418 	addiu	a0,a0,-11240
64008c7c:	24e7d340 	addiu	a3,a3,-11456
64008c80:	afa90010 	sw	t1,16(sp)
64008c84:	afa30014 	sw	v1,20(sp)
64008c88:	0d002fb9 	jal	6400bee4 <printf>
64008c8c:	afb40018 	sw	s4,24(sp)
64008c90:	0d002fcb 	jal	6400bf2c <sys_mem_free>
64008c94:	02402021 	move	a0,s2
64008c98:	1000fea4 	b	6400872c <copy_file+0x54>
64008c9c:	2406ffff 	li	a2,-1
64008ca0:	0d002ac1 	jal	6400ab04 <__errno>
64008ca4:	00000000 	nop
64008ca8:	0d002ab8 	jal	6400aae0 <getpid>
64008cac:	0040a021 	move	s4,v0
64008cb0:	8e850000 	lw	a1,0(s4)
64008cb4:	3c0e6401 	lui	t6,0x6401
64008cb8:	3c0d6401 	lui	t5,0x6401
64008cbc:	3c0b6401 	lui	t3,0x6401
64008cc0:	00403021 	move	a2,v0
64008cc4:	25a4d418 	addiu	a0,t5,-11240
64008cc8:	240c0222 	li	t4,546
64008ccc:	256ac3e0 	addiu	t2,t3,-15392
64008cd0:	25c7d340 	addiu	a3,t6,-11456
64008cd4:	afac0010 	sw	t4,16(sp)
64008cd8:	afaa0014 	sw	t2,20(sp)
64008cdc:	0d002fb9 	jal	6400bee4 <printf>
64008ce0:	afb60018 	sw	s6,24(sp)
64008ce4:	0d002fcb 	jal	6400bf2c <sys_mem_free>
64008ce8:	02402021 	move	a0,s2
64008cec:	0d002afa 	jal	6400abe8 <close>
64008cf0:	02602021 	move	a0,s3
64008cf4:	1000fe8d 	b	6400872c <copy_file+0x54>
64008cf8:	2406ffff 	li	a2,-1
64008cfc:	0d002ac1 	jal	6400ab04 <__errno>
64008d00:	00000000 	nop
64008d04:	0d002ab8 	jal	6400aae0 <getpid>
64008d08:	0040b021 	move	s6,v0
64008d0c:	3c196401 	lui	t9,0x6401
64008d10:	3c186401 	lui	t8,0x6401
64008d14:	8ec50000 	lw	a1,0(s6)
64008d18:	2724d44c 	addiu	a0,t9,-11188
64008d1c:	00403021 	move	a2,v0
64008d20:	2707d340 	addiu	a3,t8,-11456
64008d24:	1000ffa2 	b	64008bb0 <copy_file+0x4d8>
64008d28:	24030210 	li	v1,528

64008d2c <move_file>:
64008d2c:	27bdffd8 	addiu	sp,sp,-40
64008d30:	afb3001c 	sw	s3,28(sp)
64008d34:	afb20018 	sw	s2,24(sp)
64008d38:	00809821 	move	s3,a0
64008d3c:	afbf0024 	sw	ra,36(sp)
64008d40:	afb40020 	sw	s4,32(sp)
64008d44:	afb10014 	sw	s1,20(sp)
64008d48:	afb00010 	sw	s0,16(sp)
64008d4c:	0d002dba 	jal	6400b6e8 <strcmp>
64008d50:	00a09021 	move	s2,a1
64008d54:	10400035 	beqz	v0,64008e2c <move_file+0x100>
64008d58:	00002021 	move	a0,zero
64008d5c:	3c026401 	lui	v0,0x6401
64008d60:	8c43e53c 	lw	v1,-6852(v0)
64008d64:	24100001 	li	s0,1
64008d68:	10700030 	beq	v1,s0,64008e2c <move_file+0x100>
64008d6c:	2404fffe 	li	a0,-2
64008d70:	0d0020d9 	jal	64008364 <is_file_exist>
64008d74:	02402021 	move	a0,s2
64008d78:	14500022 	bne	v0,s0,64008e04 <move_file+0xd8>
64008d7c:	00408821 	move	s1,v0
64008d80:	3c146401 	lui	s4,0x6401
64008d84:	8e84e540 	lw	a0,-6848(s4)
64008d88:	8c860070 	lw	a2,112(a0)
64008d8c:	8cc50010 	lw	a1,16(a2)
64008d90:	10a2002f 	beq	a1,v0,64008e50 <move_file+0x124>
64008d94:	3c0d6401 	lui	t5,0x6401
64008d98:	25b00200 	addiu	s0,t5,512
64008d9c:	8c8c0050 	lw	t4,80(a0)
64008da0:	ae000004 	sw	zero,4(s0)
64008da4:	918b001e 	lbu	t3,30(t4)
64008da8:	918a001d 	lbu	t2,29(t4)
64008dac:	000b4a00 	sll	t1,t3,0x8
64008db0:	012a4025 	or	t0,t1,t2
64008db4:	3c046400 	lui	a0,0x6400
64008db8:	24855fac 	addiu	a1,a0,24492
64008dbc:	00003021 	move	a2,zero
64008dc0:	24040001 	li	a0,1
64008dc4:	a6080008 	sh	t0,8(s0)
64008dc8:	0d002903 	jal	6400a40c <set_single_shot_timer>
64008dcc:	ae02000c 	sw	v0,12(s0)
64008dd0:	0d002aaf 	jal	6400aabc <sem_wait>
64008dd4:	02002021 	move	a0,s0
64008dd8:	8e070010 	lw	a3,16(s0)
64008ddc:	14e00013 	bnez	a3,64008e2c <move_file+0x100>
64008de0:	2404fffe 	li	a0,-2
64008de4:	8e8fe540 	lw	t7,-6848(s4)
64008de8:	02402021 	move	a0,s2
64008dec:	8dee0070 	lw	t6,112(t7)
64008df0:	add10010 	sw	s1,16(t6)
64008df4:	0d002185 	jal	64008614 <remove_file>
64008df8:	00000000 	nop
64008dfc:	0440000b 	bltz	v0,64008e2c <move_file+0x100>
64008e00:	00402021 	move	a0,v0
64008e04:	02602021 	move	a0,s3
64008e08:	0d002b1a 	jal	6400ac68 <rename>
64008e0c:	02402821 	move	a1,s2
64008e10:	14400011 	bnez	v0,64008e58 <move_file+0x12c>
64008e14:	3c186401 	lui	t8,0x6401
64008e18:	8f14e0bc 	lw	s4,-8004(t8)
64008e1c:	24110001 	li	s1,1
64008e20:	1291001d 	beq	s4,s1,64008e98 <move_file+0x16c>
64008e24:	3c106401 	lui	s0,0x6401
64008e28:	00002021 	move	a0,zero
64008e2c:	8fbf0024 	lw	ra,36(sp)
64008e30:	8fb40020 	lw	s4,32(sp)
64008e34:	8fb3001c 	lw	s3,28(sp)
64008e38:	8fb20018 	lw	s2,24(sp)
64008e3c:	8fb10014 	lw	s1,20(sp)
64008e40:	8fb00010 	lw	s0,16(sp)
64008e44:	00801021 	move	v0,a0
64008e48:	03e00008 	jr	ra
64008e4c:	27bd0028 	addiu	sp,sp,40
64008e50:	1000ffe8 	b	64008df4 <move_file+0xc8>
64008e54:	02402021 	move	a0,s2
64008e58:	02602021 	move	a0,s3
64008e5c:	0d0021b6 	jal	640086d8 <copy_file>
64008e60:	02402821 	move	a1,s2
64008e64:	0440fff1 	bltz	v0,64008e2c <move_file+0x100>
64008e68:	00402021 	move	a0,v0
64008e6c:	0d002b15 	jal	6400ac54 <remove>
64008e70:	02602021 	move	a0,s3
64008e74:	14400018 	bnez	v0,64008ed8 <move_file+0x1ac>
64008e78:	00408021 	move	s0,v0
64008e7c:	3c1f6401 	lui	ra,0x6401
64008e80:	8ff9e0bc 	lw	t9,-8004(ra)
64008e84:	24120001 	li	s2,1
64008e88:	1332000d 	beq	t9,s2,64008ec0 <move_file+0x194>
64008e8c:	3c036401 	lui	v1,0x6401
64008e90:	1000ffe6 	b	64008e2c <move_file+0x100>
64008e94:	02002021 	move	a0,s0
64008e98:	8e04e0d0 	lw	a0,-7984(s0)
64008e9c:	02402821 	move	a1,s2
64008ea0:	0d002aa6 	jal	6400aa98 <fsel_update>
64008ea4:	00003021 	move	a2,zero
64008ea8:	8e04e0d0 	lw	a0,-7984(s0)
64008eac:	02602821 	move	a1,s3
64008eb0:	0d002aa6 	jal	6400aa98 <fsel_update>
64008eb4:	24060001 	li	a2,1
64008eb8:	1000ffdc 	b	64008e2c <move_file+0x100>
64008ebc:	00002021 	move	a0,zero
64008ec0:	8c64e0d0 	lw	a0,-7984(v1)
64008ec4:	02602821 	move	a1,s3
64008ec8:	0d002aa6 	jal	6400aa98 <fsel_update>
64008ecc:	24060001 	li	a2,1
64008ed0:	1000ffd6 	b	64008e2c <move_file+0x100>
64008ed4:	02002021 	move	a0,s0
64008ed8:	0d002185 	jal	64008614 <remove_file>
64008edc:	02402021 	move	a0,s2
64008ee0:	1000ffd2 	b	64008e2c <move_file+0x100>
64008ee4:	02002021 	move	a0,s0

64008ee8 <remove_dir_recursive>:
64008ee8:	27bdffb0 	addiu	sp,sp,-80
64008eec:	afbe0048 	sw	s8,72(sp)
64008ef0:	afb5003c 	sw	s5,60(sp)
64008ef4:	afb20030 	sw	s2,48(sp)
64008ef8:	afbf004c 	sw	ra,76(sp)
64008efc:	afb70044 	sw	s7,68(sp)
64008f00:	afb60040 	sw	s6,64(sp)
64008f04:	afb40038 	sw	s4,56(sp)
64008f08:	afb30034 	sw	s3,52(sp)
64008f0c:	afb1002c 	sw	s1,44(sp)
64008f10:	afb00028 	sw	s0,40(sp)
64008f14:	0d002b06 	jal	6400ac18 <opendir>
64008f18:	0080f021 	move	s8,a0
64008f1c:	0040a821 	move	s5,v0
64008f20:	104000c8 	beqz	v0,64009244 <remove_dir_recursive+0x35c>
64008f24:	00009021 	move	s2,zero
64008f28:	3c056401 	lui	a1,0x6401
64008f2c:	afa50020 	sw	a1,32(sp)
64008f30:	0d002b09 	jal	6400ac24 <readdir>
64008f34:	02a02021 	move	a0,s5
64008f38:	1040005a 	beqz	v0,640090a4 <remove_dir_recursive+0x1bc>
64008f3c:	00408021 	move	s0,v0
64008f40:	3c136401 	lui	s3,0x6401
64008f44:	8e6fe53c 	lw	t7,-6852(s3)
64008f48:	24140001 	li	s4,1
64008f4c:	11f4007b 	beq	t7,s4,6400913c <remove_dir_recursive+0x254>
64008f50:	24510010 	addiu	s1,v0,16
64008f54:	3c166401 	lui	s6,0x6401
64008f58:	26c5d48c 	addiu	a1,s6,-11124
64008f5c:	0d002dba 	jal	6400b6e8 <strcmp>
64008f60:	02202021 	move	a0,s1
64008f64:	1040fff2 	beqz	v0,64008f30 <remove_dir_recursive+0x48>
64008f68:	3c176401 	lui	s7,0x6401
64008f6c:	26e5c9dc 	addiu	a1,s7,-13860
64008f70:	0d002dba 	jal	6400b6e8 <strcmp>
64008f74:	02202021 	move	a0,s1
64008f78:	1040ffed 	beqz	v0,64008f30 <remove_dir_recursive+0x48>
64008f7c:	00000000 	nop
64008f80:	0d002e19 	jal	6400b864 <strlen>
64008f84:	03c02021 	move	a0,s8
64008f88:	02202021 	move	a0,s1
64008f8c:	0d002e19 	jal	6400b864 <strlen>
64008f90:	0040b021 	move	s6,v0
64008f94:	02c2c021 	addu	t8,s6,v0
64008f98:	27120002 	addiu	s2,t8,2
64008f9c:	02402021 	move	a0,s2
64008fa0:	0d002fbc 	jal	6400bef0 <malloc>
64008fa4:	0040b821 	move	s7,v0
64008fa8:	1040006e 	beqz	v0,64009164 <remove_dir_recursive+0x27c>
64008fac:	00409821 	move	s3,v0
64008fb0:	02403021 	move	a2,s2
64008fb4:	00402021 	move	a0,v0
64008fb8:	0d002f28 	jal	6400bca0 <memset>
64008fbc:	00002821 	move	a1,zero
64008fc0:	02602021 	move	a0,s3
64008fc4:	03c02821 	move	a1,s8
64008fc8:	0d002e4a 	jal	6400b928 <strncpy>
64008fcc:	02c03021 	move	a2,s6
64008fd0:	3c1f6401 	lui	ra,0x6401
64008fd4:	27e5c958 	addiu	a1,ra,-13992
64008fd8:	02602021 	move	a0,s3
64008fdc:	0d002e21 	jal	6400b884 <strncat>
64008fe0:	24060001 	li	a2,1
64008fe4:	02602021 	move	a0,s3
64008fe8:	02202821 	move	a1,s1
64008fec:	0d002e21 	jal	6400b884 <strncat>
64008ff0:	02e03021 	move	a2,s7
64008ff4:	9219000e 	lbu	t9,14(s0)
64008ff8:	33320010 	andi	s2,t9,0x10
64008ffc:	1240001b 	beqz	s2,6400906c <remove_dir_recursive+0x184>
64009000:	00000000 	nop
64009004:	0d0023ba 	jal	64008ee8 <remove_dir_recursive>
64009008:	02602021 	move	a0,s3
6400900c:	00409021 	move	s2,v0
64009010:	0d002fbf 	jal	6400befc <free>
64009014:	02602021 	move	a0,s3
64009018:	0641ffc5 	bgez	s2,64008f30 <remove_dir_recursive+0x48>
6400901c:	00000000 	nop
64009020:	0d002ac1 	jal	6400ab04 <__errno>
64009024:	00000000 	nop
64009028:	0d002ab8 	jal	6400aae0 <getpid>
6400902c:	00408021 	move	s0,v0
64009030:	8fa80020 	lw	t0,32(sp)
64009034:	8e050000 	lw	a1,0(s0)
64009038:	3c076401 	lui	a3,0x6401
6400903c:	00403021 	move	a2,v0
64009040:	3c026401 	lui	v0,0x6401
64009044:	24e4d490 	addiu	a0,a3,-11120
64009048:	24030345 	li	v1,837
6400904c:	2454c3ec 	addiu	s4,v0,-15380
64009050:	2507d340 	addiu	a3,t0,-11456
64009054:	afa30010 	sw	v1,16(sp)
64009058:	afb40014 	sw	s4,20(sp)
6400905c:	0d002fb9 	jal	6400bee4 <printf>
64009060:	afb10018 	sw	s1,24(sp)
64009064:	10000015 	b	640090bc <remove_dir_recursive+0x1d4>
64009068:	00000000 	nop
6400906c:	0d002185 	jal	64008614 <remove_file>
64009070:	02602021 	move	a0,s3
64009074:	1440005f 	bnez	v0,640091f4 <remove_dir_recursive+0x30c>
64009078:	00409021 	move	s2,v0
6400907c:	3c096401 	lui	t1,0x6401
64009080:	8d24e0bc 	lw	a0,-8004(t1)
64009084:	1094002f 	beq	a0,s4,64009144 <remove_dir_recursive+0x25c>
64009088:	3c0a6401 	lui	t2,0x6401
6400908c:	0d002fbf 	jal	6400befc <free>
64009090:	02602021 	move	a0,s3
64009094:	0d002b09 	jal	6400ac24 <readdir>
64009098:	02a02021 	move	a0,s5
6400909c:	1440ffa8 	bnez	v0,64008f40 <remove_dir_recursive+0x58>
640090a0:	00408021 	move	s0,v0
640090a4:	0d002ac1 	jal	6400ab04 <__errno>
640090a8:	00000000 	nop
640090ac:	8c4e0000 	lw	t6,0(v0)
640090b0:	240d0009 	li	t5,9
640090b4:	51cd0001 	beql	t6,t5,640090bc <remove_dir_recursive+0x1d4>
640090b8:	2412ffff 	li	s2,-1
640090bc:	0d002b0c 	jal	6400ac30 <closedir>
640090c0:	02a02021 	move	a0,s5
640090c4:	1240000d 	beqz	s2,640090fc <remove_dir_recursive+0x214>
640090c8:	02401021 	move	v0,s2
640090cc:	8fbf004c 	lw	ra,76(sp)
640090d0:	8fbe0048 	lw	s8,72(sp)
640090d4:	8fb70044 	lw	s7,68(sp)
640090d8:	8fb60040 	lw	s6,64(sp)
640090dc:	8fb5003c 	lw	s5,60(sp)
640090e0:	8fb40038 	lw	s4,56(sp)
640090e4:	8fb30034 	lw	s3,52(sp)
640090e8:	8fb20030 	lw	s2,48(sp)
640090ec:	8fb1002c 	lw	s1,44(sp)
640090f0:	8fb00028 	lw	s0,40(sp)
640090f4:	03e00008 	jr	ra
640090f8:	27bd0050 	addiu	sp,sp,80
640090fc:	0d002af7 	jal	6400abdc <rmdir>
64009100:	03c02021 	move	a0,s8
64009104:	14400029 	bnez	v0,640091ac <remove_dir_recursive+0x2c4>
64009108:	00409021 	move	s2,v0
6400910c:	3c0e6401 	lui	t6,0x6401
64009110:	8dc5e0bc 	lw	a1,-8004(t6)
64009114:	24150001 	li	s5,1
64009118:	54b5ffec 	bnel	a1,s5,640090cc <remove_dir_recursive+0x1e4>
6400911c:	02401021 	move	v0,s2
64009120:	3c0f6401 	lui	t7,0x6401
64009124:	8de4e0d0 	lw	a0,-7984(t7)
64009128:	03c02821 	move	a1,s8
6400912c:	0d002aa6 	jal	6400aa98 <fsel_update>
64009130:	24060001 	li	a2,1
64009134:	1000ffe5 	b	640090cc <remove_dir_recursive+0x1e4>
64009138:	02401021 	move	v0,s2
6400913c:	1000ffdf 	b	640090bc <remove_dir_recursive+0x1d4>
64009140:	2412fffe 	li	s2,-2
64009144:	8d44e0d0 	lw	a0,-7984(t2)
64009148:	02602821 	move	a1,s3
6400914c:	0d002aa6 	jal	6400aa98 <fsel_update>
64009150:	24060001 	li	a2,1
64009154:	0d002fbf 	jal	6400befc <free>
64009158:	02602021 	move	a0,s3
6400915c:	1000ffcd 	b	64009094 <remove_dir_recursive+0x1ac>
64009160:	00000000 	nop
64009164:	0d002ac1 	jal	6400ab04 <__errno>
64009168:	00000000 	nop
6400916c:	0d002ab8 	jal	6400aae0 <getpid>
64009170:	00408821 	move	s1,v0
64009174:	8e250000 	lw	a1,0(s1)
64009178:	3c066401 	lui	a2,0x6401
6400917c:	3c0c6401 	lui	t4,0x6401
64009180:	3c0a6401 	lui	t2,0x6401
64009184:	24c4c800 	addiu	a0,a2,-14336
64009188:	240b0336 	li	t3,822
6400918c:	2549c3ec 	addiu	t1,t2,-15380
64009190:	00403021 	move	a2,v0
64009194:	2587d340 	addiu	a3,t4,-11456
64009198:	afab0010 	sw	t3,16(sp)
6400919c:	0d002fb9 	jal	6400bee4 <printf>
640091a0:	afa90014 	sw	t1,20(sp)
640091a4:	1000ffc5 	b	640090bc <remove_dir_recursive+0x1d4>
640091a8:	2412ffff 	li	s2,-1
640091ac:	0d002ac1 	jal	6400ab04 <__errno>
640091b0:	3c176401 	lui	s7,0x6401
640091b4:	0d002ab8 	jal	6400aae0 <getpid>
640091b8:	0040a021 	move	s4,v0
640091bc:	8e850000 	lw	a1,0(s4)
640091c0:	3c1f6401 	lui	ra,0x6401
640091c4:	3c196401 	lui	t9,0x6401
640091c8:	2418036c 	li	t8,876
640091cc:	26f3c3ec 	addiu	s3,s7,-15380
640091d0:	27e4d490 	addiu	a0,ra,-11120
640091d4:	00403021 	move	a2,v0
640091d8:	2727d340 	addiu	a3,t9,-11456
640091dc:	afb80010 	sw	t8,16(sp)
640091e0:	afb30014 	sw	s3,20(sp)
640091e4:	0d002fb9 	jal	6400bee4 <printf>
640091e8:	afbe0018 	sw	s8,24(sp)
640091ec:	1000ffb7 	b	640090cc <remove_dir_recursive+0x1e4>
640091f0:	02401021 	move	v0,s2
640091f4:	0d002ac1 	jal	6400ab04 <__errno>
640091f8:	24110355 	li	s1,853
640091fc:	0d002ab8 	jal	6400aae0 <getpid>
64009200:	0040b021 	move	s6,v0
64009204:	8fad0020 	lw	t5,32(sp)
64009208:	8ec50000 	lw	a1,0(s6)
6400920c:	3c0c6401 	lui	t4,0x6401
64009210:	3c066401 	lui	a2,0x6401
64009214:	24c4d4d0 	addiu	a0,a2,-11056
64009218:	258bc3ec 	addiu	t3,t4,-15380
6400921c:	00403021 	move	a2,v0
64009220:	25a7d340 	addiu	a3,t5,-11456
64009224:	afb10010 	sw	s1,16(sp)
64009228:	afab0014 	sw	t3,20(sp)
6400922c:	0d002fb9 	jal	6400bee4 <printf>
64009230:	afb30018 	sw	s3,24(sp)
64009234:	0d002fbf 	jal	6400befc <free>
64009238:	02602021 	move	a0,s3
6400923c:	1000ff9f 	b	640090bc <remove_dir_recursive+0x1d4>
64009240:	00000000 	nop
64009244:	0d002ac1 	jal	6400ab04 <__errno>
64009248:	00000000 	nop
6400924c:	0d002ab8 	jal	6400aae0 <getpid>
64009250:	00408021 	move	s0,v0
64009254:	8e050000 	lw	a1,0(s0)
64009258:	3c036401 	lui	v1,0x6401
6400925c:	3c046401 	lui	a0,0x6401
64009260:	3c076401 	lui	a3,0x6401
64009264:	00403021 	move	a2,v0
64009268:	24080311 	li	t0,785
6400926c:	2462c3ec 	addiu	v0,v1,-15380
64009270:	2484d50c 	addiu	a0,a0,-10996
64009274:	24e7d340 	addiu	a3,a3,-11456
64009278:	afa80010 	sw	t0,16(sp)
6400927c:	afa20014 	sw	v0,20(sp)
64009280:	0d002fb9 	jal	6400bee4 <printf>
64009284:	afbe0018 	sw	s8,24(sp)
64009288:	1000ff90 	b	640090cc <remove_dir_recursive+0x1e4>
6400928c:	2402ffff 	li	v0,-1

64009290 <copy_dir>:
64009290:	27bdffb8 	addiu	sp,sp,-72
64009294:	afbe0040 	sw	s8,64(sp)
64009298:	afa40048 	sw	a0,72(sp)
6400929c:	afbf0044 	sw	ra,68(sp)
640092a0:	afb7003c 	sw	s7,60(sp)
640092a4:	afb60038 	sw	s6,56(sp)
640092a8:	afb50034 	sw	s5,52(sp)
640092ac:	afb40030 	sw	s4,48(sp)
640092b0:	afb3002c 	sw	s3,44(sp)
640092b4:	afb20028 	sw	s2,40(sp)
640092b8:	afb10024 	sw	s1,36(sp)
640092bc:	afb00020 	sw	s0,32(sp)
640092c0:	0d002dba 	jal	6400b6e8 <strcmp>
640092c4:	00a0f021 	move	s8,a1
640092c8:	1440000e 	bnez	v0,64009304 <copy_dir+0x74>
640092cc:	00002021 	move	a0,zero
640092d0:	8fbf0044 	lw	ra,68(sp)
640092d4:	8fbe0040 	lw	s8,64(sp)
640092d8:	8fb7003c 	lw	s7,60(sp)
640092dc:	8fb60038 	lw	s6,56(sp)
640092e0:	8fb50034 	lw	s5,52(sp)
640092e4:	8fb40030 	lw	s4,48(sp)
640092e8:	8fb3002c 	lw	s3,44(sp)
640092ec:	8fb20028 	lw	s2,40(sp)
640092f0:	8fb10024 	lw	s1,36(sp)
640092f4:	8fb00020 	lw	s0,32(sp)
640092f8:	00801021 	move	v0,a0
640092fc:	03e00008 	jr	ra
64009300:	27bd0048 	addiu	sp,sp,72
64009304:	8fa40048 	lw	a0,72(sp)
64009308:	0d0020f5 	jal	640083d4 <is_sub_dir>
6400930c:	03c02821 	move	a1,s8
64009310:	24100001 	li	s0,1
64009314:	105000d7 	beq	v0,s0,64009674 <copy_dir+0x3e4>
64009318:	3c0b6401 	lui	t3,0x6401
6400931c:	0d0020e7 	jal	6400839c <is_dir_exist>
64009320:	03c02021 	move	a0,s8
64009324:	1050006c 	beq	v0,s0,640094d8 <copy_dir+0x248>
64009328:	00408821 	move	s1,v0
6400932c:	0d002b06 	jal	6400ac18 <opendir>
64009330:	8fa40048 	lw	a0,72(sp)
64009334:	104000e3 	beqz	v0,640096c4 <copy_dir+0x434>
64009338:	0040a821 	move	s5,v0
6400933c:	03c02021 	move	a0,s8
64009340:	0d002af4 	jal	6400abd0 <mkdir>
64009344:	240501ff 	li	a1,511
64009348:	044000f1 	bltz	v0,64009710 <copy_dir+0x480>
6400934c:	3c036401 	lui	v1,0x6401
64009350:	8c70e0bc 	lw	s0,-8004(v1)
64009354:	24050001 	li	a1,1
64009358:	12050093 	beq	s0,a1,640095a8 <copy_dir+0x318>
6400935c:	3c026401 	lui	v0,0x6401
64009360:	0d002b09 	jal	6400ac24 <readdir>
64009364:	02a02021 	move	a0,s5
64009368:	24510010 	addiu	s1,v0,16
6400936c:	3c046401 	lui	a0,0x6401
64009370:	2485d48c 	addiu	a1,a0,-11124
64009374:	00409021 	move	s2,v0
64009378:	1040007b 	beqz	v0,64009568 <copy_dir+0x2d8>
6400937c:	02202021 	move	a0,s1
64009380:	0d002dba 	jal	6400b6e8 <strcmp>
64009384:	3c136401 	lui	s3,0x6401
64009388:	2665c9dc 	addiu	a1,s3,-13860
6400938c:	1040fff4 	beqz	v0,64009360 <copy_dir+0xd0>
64009390:	02202021 	move	a0,s1
64009394:	0d002dba 	jal	6400b6e8 <strcmp>
64009398:	00000000 	nop
6400939c:	1040fff0 	beqz	v0,64009360 <copy_dir+0xd0>
640093a0:	8fa40048 	lw	a0,72(sp)
640093a4:	0d002e19 	jal	6400b864 <strlen>
640093a8:	00000000 	nop
640093ac:	03c02021 	move	a0,s8
640093b0:	0d002e19 	jal	6400b864 <strlen>
640093b4:	00409821 	move	s3,v0
640093b8:	02202021 	move	a0,s1
640093bc:	0d002e19 	jal	6400b864 <strlen>
640093c0:	0040b821 	move	s7,v0
640093c4:	02624021 	addu	t0,s3,v0
640093c8:	25100002 	addiu	s0,t0,2
640093cc:	02002021 	move	a0,s0
640093d0:	0d002fbc 	jal	6400bef0 <malloc>
640093d4:	0040b021 	move	s6,v0
640093d8:	0040a021 	move	s4,v0
640093dc:	02003021 	move	a2,s0
640093e0:	00402021 	move	a0,v0
640093e4:	1040008f 	beqz	v0,64009624 <copy_dir+0x394>
640093e8:	00002821 	move	a1,zero
640093ec:	0d002f28 	jal	6400bca0 <memset>
640093f0:	00000000 	nop
640093f4:	8fa50048 	lw	a1,72(sp)
640093f8:	02603021 	move	a2,s3
640093fc:	0d002e4a 	jal	6400b928 <strncpy>
64009400:	02802021 	move	a0,s4
64009404:	3c076401 	lui	a3,0x6401
64009408:	24ead63c 	addiu	t2,a3,-10692
6400940c:	8d450000 	lw	a1,0(t2)
64009410:	02802021 	move	a0,s4
64009414:	0d002e21 	jal	6400b884 <strncat>
64009418:	24060001 	li	a2,1
6400941c:	02202821 	move	a1,s1
64009420:	02c03021 	move	a2,s6
64009424:	0d002e21 	jal	6400b884 <strncat>
64009428:	02802021 	move	a0,s4
6400942c:	02f64821 	addu	t1,s7,s6
64009430:	25300002 	addiu	s0,t1,2
64009434:	0d002fbc 	jal	6400bef0 <malloc>
64009438:	02002021 	move	a0,s0
6400943c:	00409821 	move	s3,v0
64009440:	02003021 	move	a2,s0
64009444:	00402021 	move	a0,v0
64009448:	10400061 	beqz	v0,640095d0 <copy_dir+0x340>
6400944c:	00002821 	move	a1,zero
64009450:	0d002f28 	jal	6400bca0 <memset>
64009454:	00000000 	nop
64009458:	02602021 	move	a0,s3
6400945c:	03c02821 	move	a1,s8
64009460:	0d002e4a 	jal	6400b928 <strncpy>
64009464:	02e03021 	move	a2,s7
64009468:	3c0d6401 	lui	t5,0x6401
6400946c:	25acd63c 	addiu	t4,t5,-10692
64009470:	8d850000 	lw	a1,0(t4)
64009474:	02602021 	move	a0,s3
64009478:	0d002e21 	jal	6400b884 <strncat>
6400947c:	24060001 	li	a2,1
64009480:	02602021 	move	a0,s3
64009484:	02202821 	move	a1,s1
64009488:	0d002e21 	jal	6400b884 <strncat>
6400948c:	02c03021 	move	a2,s6
64009490:	924b000e 	lbu	t3,14(s2)
64009494:	02802021 	move	a0,s4
64009498:	31660010 	andi	a2,t3,0x10
6400949c:	10c0002e 	beqz	a2,64009558 <copy_dir+0x2c8>
640094a0:	02602821 	move	a1,s3
640094a4:	0d0024a4 	jal	64009290 <copy_dir>
640094a8:	00000000 	nop
640094ac:	02802021 	move	a0,s4
640094b0:	0d002fbf 	jal	6400befc <free>
640094b4:	00408021 	move	s0,v0
640094b8:	0d002fbf 	jal	6400befc <free>
640094bc:	02602021 	move	a0,s3
640094c0:	0601ffa7 	bgez	s0,64009360 <copy_dir+0xd0>
640094c4:	00000000 	nop
640094c8:	0d002b0c 	jal	6400ac30 <closedir>
640094cc:	02a02021 	move	a0,s5
640094d0:	1000ff7f 	b	640092d0 <copy_dir+0x40>
640094d4:	02002021 	move	a0,s0
640094d8:	3c126401 	lui	s2,0x6401
640094dc:	8e44e540 	lw	a0,-6848(s2)
640094e0:	8c8d0070 	lw	t5,112(a0)
640094e4:	8dac0010 	lw	t4,16(t5)
640094e8:	11820035 	beq	t4,v0,640095c0 <copy_dir+0x330>
640094ec:	3c196401 	lui	t9,0x6401
640094f0:	27330200 	addiu	s3,t9,512
640094f4:	8c980050 	lw	t8,80(a0)
640094f8:	ae600004 	sw	zero,4(s3)
640094fc:	9317001e 	lbu	s7,30(t8)
64009500:	9316001d 	lbu	s6,29(t8)
64009504:	0017aa00 	sll	s5,s7,0x8
64009508:	02b67825 	or	t7,s5,s6
6400950c:	3c146400 	lui	s4,0x6400
64009510:	26855fac 	addiu	a1,s4,24492
64009514:	24040001 	li	a0,1
64009518:	00003021 	move	a2,zero
6400951c:	a66f0008 	sh	t7,8(s3)
64009520:	0d002903 	jal	6400a40c <set_single_shot_timer>
64009524:	ae62000c 	sw	v0,12(s3)
64009528:	0d002aaf 	jal	6400aabc <sem_wait>
6400952c:	02602021 	move	a0,s3
64009530:	8e6e0010 	lw	t6,16(s3)
64009534:	15c0ff66 	bnez	t6,640092d0 <copy_dir+0x40>
64009538:	2404fffe 	li	a0,-2
6400953c:	8e5fe540 	lw	ra,-6848(s2)
64009540:	03c02021 	move	a0,s8
64009544:	8ff20070 	lw	s2,112(ra)
64009548:	0d0023ba 	jal	64008ee8 <remove_dir_recursive>
6400954c:	ae510010 	sw	s1,16(s2)
64009550:	1000ff76 	b	6400932c <copy_dir+0x9c>
64009554:	00000000 	nop
64009558:	0d0021b6 	jal	640086d8 <copy_file>
6400955c:	02602821 	move	a1,s3
64009560:	1000ffd3 	b	640094b0 <copy_dir+0x220>
64009564:	02802021 	move	a0,s4
64009568:	0d002b0c 	jal	6400ac30 <closedir>
6400956c:	02a02021 	move	a0,s5
64009570:	00002021 	move	a0,zero
64009574:	8fbf0044 	lw	ra,68(sp)
64009578:	8fbe0040 	lw	s8,64(sp)
6400957c:	8fb7003c 	lw	s7,60(sp)
64009580:	8fb60038 	lw	s6,56(sp)
64009584:	8fb50034 	lw	s5,52(sp)
64009588:	8fb40030 	lw	s4,48(sp)
6400958c:	8fb3002c 	lw	s3,44(sp)
64009590:	8fb20028 	lw	s2,40(sp)
64009594:	8fb10024 	lw	s1,36(sp)
64009598:	8fb00020 	lw	s0,32(sp)
6400959c:	00801021 	move	v0,a0
640095a0:	03e00008 	jr	ra
640095a4:	27bd0048 	addiu	sp,sp,72
640095a8:	8c44e0d0 	lw	a0,-7984(v0)
640095ac:	03c02821 	move	a1,s8
640095b0:	0d002aa6 	jal	6400aa98 <fsel_update>
640095b4:	00003021 	move	a2,zero
640095b8:	1000ff69 	b	64009360 <copy_dir+0xd0>
640095bc:	00000000 	nop
640095c0:	0d0023ba 	jal	64008ee8 <remove_dir_recursive>
640095c4:	03c02021 	move	a0,s8
640095c8:	1000ff58 	b	6400932c <copy_dir+0x9c>
640095cc:	00000000 	nop
640095d0:	0d002ac1 	jal	6400ab04 <__errno>
640095d4:	3c126401 	lui	s2,0x6401
640095d8:	0d002ab8 	jal	6400aae0 <getpid>
640095dc:	00408821 	move	s1,v0
640095e0:	8e250000 	lw	a1,0(s1)
640095e4:	3c1f6401 	lui	ra,0x6401
640095e8:	3c186401 	lui	t8,0x6401
640095ec:	24190167 	li	t9,359
640095f0:	2717c404 	addiu	s7,t8,-15356
640095f4:	00403021 	move	a2,v0
640095f8:	27e7d340 	addiu	a3,ra,-11456
640095fc:	2644c800 	addiu	a0,s2,-14336
64009600:	afb90010 	sw	t9,16(sp)
64009604:	0d002fb9 	jal	6400bee4 <printf>
64009608:	afb70014 	sw	s7,20(sp)
6400960c:	0d002fbf 	jal	6400befc <free>
64009610:	02802021 	move	a0,s4
64009614:	0d002b0c 	jal	6400ac30 <closedir>
64009618:	02a02021 	move	a0,s5
6400961c:	1000ff2c 	b	640092d0 <copy_dir+0x40>
64009620:	2404ffff 	li	a0,-1
64009624:	0d002ac1 	jal	6400ab04 <__errno>
64009628:	00000000 	nop
6400962c:	0d002ab8 	jal	6400aae0 <getpid>
64009630:	0040b021 	move	s6,v0
64009634:	8ec50000 	lw	a1,0(s6)
64009638:	3c0f6401 	lui	t7,0x6401
6400963c:	3c0e6401 	lui	t6,0x6401
64009640:	3c0c6401 	lui	t4,0x6401
64009644:	25e4c800 	addiu	a0,t7,-14336
64009648:	240d015b 	li	t5,347
6400964c:	258bc404 	addiu	t3,t4,-15356
64009650:	00403021 	move	a2,v0
64009654:	25c7d340 	addiu	a3,t6,-11456
64009658:	afad0010 	sw	t5,16(sp)
6400965c:	0d002fb9 	jal	6400bee4 <printf>
64009660:	afab0014 	sw	t3,20(sp)
64009664:	0d002b0c 	jal	6400ac30 <closedir>
64009668:	02a02021 	move	a0,s5
6400966c:	1000ff18 	b	640092d0 <copy_dir+0x40>
64009670:	2404ffff 	li	a0,-1
64009674:	8d69e540 	lw	t1,-6848(t3)
64009678:	3c0a6401 	lui	t2,0x6401
6400967c:	25500200 	addiu	s0,t2,512
64009680:	8d270054 	lw	a3,84(t1)
64009684:	24080002 	li	t0,2
64009688:	ae080004 	sw	t0,4(s0)
6400968c:	90e6001e 	lbu	a2,30(a3)
64009690:	90e2001d 	lbu	v0,29(a3)
64009694:	00062200 	sll	a0,a2,0x8
64009698:	00821825 	or	v1,a0,v0
6400969c:	3c056400 	lui	a1,0x6400
640096a0:	24a55fac 	addiu	a1,a1,24492
640096a4:	24040001 	li	a0,1
640096a8:	00003021 	move	a2,zero
640096ac:	0d002903 	jal	6400a40c <set_single_shot_timer>
640096b0:	a6030008 	sh	v1,8(s0)
640096b4:	0d002aaf 	jal	6400aabc <sem_wait>
640096b8:	02002021 	move	a0,s0
640096bc:	1000ff04 	b	640092d0 <copy_dir+0x40>
640096c0:	2404fffe 	li	a0,-2
640096c4:	0d002ac1 	jal	6400ab04 <__errno>
640096c8:	3c106401 	lui	s0,0x6401
640096cc:	0d002ab8 	jal	6400aae0 <getpid>
640096d0:	00409821 	move	s3,v0
640096d4:	00403021 	move	a2,v0
640096d8:	8e650000 	lw	a1,0(s3)
640096dc:	3c026401 	lui	v0,0x6401
640096e0:	8fb10048 	lw	s1,72(sp)
640096e4:	3c046401 	lui	a0,0x6401
640096e8:	2484d50c 	addiu	a0,a0,-10996
640096ec:	24030131 	li	v1,305
640096f0:	2447d340 	addiu	a3,v0,-11456
640096f4:	261ec404 	addiu	s8,s0,-15356
640096f8:	afa30010 	sw	v1,16(sp)
640096fc:	afbe0014 	sw	s8,20(sp)
64009700:	0d002fb9 	jal	6400bee4 <printf>
64009704:	afb10018 	sw	s1,24(sp)
64009708:	1000fef1 	b	640092d0 <copy_dir+0x40>
6400970c:	2404ffff 	li	a0,-1
64009710:	0d002ac1 	jal	6400ab04 <__errno>
64009714:	00000000 	nop
64009718:	0d002ab8 	jal	6400aae0 <getpid>
6400971c:	0040a021 	move	s4,v0
64009720:	8e850000 	lw	a1,0(s4)
64009724:	3c096401 	lui	t1,0x6401
64009728:	3c066401 	lui	a2,0x6401
6400972c:	3c076401 	lui	a3,0x6401
64009730:	24c4d550 	addiu	a0,a2,-10928
64009734:	240a0137 	li	t2,311
64009738:	2528c404 	addiu	t0,t1,-15356
6400973c:	00403021 	move	a2,v0
64009740:	24e7d340 	addiu	a3,a3,-11456
64009744:	afaa0010 	sw	t2,16(sp)
64009748:	afa80014 	sw	t0,20(sp)
6400974c:	0d002fb9 	jal	6400bee4 <printf>
64009750:	afbe0018 	sw	s8,24(sp)
64009754:	0d002b0c 	jal	6400ac30 <closedir>
64009758:	02a02021 	move	a0,s5
6400975c:	1000fedc 	b	640092d0 <copy_dir+0x40>
64009760:	2404ffff 	li	a0,-1

64009764 <move_dir>:
64009764:	27bdffe0 	addiu	sp,sp,-32
64009768:	afb10014 	sw	s1,20(sp)
6400976c:	afb00010 	sw	s0,16(sp)
64009770:	00808821 	move	s1,a0
64009774:	afbf0018 	sw	ra,24(sp)
64009778:	0d002dba 	jal	6400b6e8 <strcmp>
6400977c:	00a08021 	move	s0,a1
64009780:	02002821 	move	a1,s0
64009784:	02202021 	move	a0,s1
64009788:	14400007 	bnez	v0,640097a8 <move_dir+0x44>
6400978c:	00001821 	move	v1,zero
64009790:	8fbf0018 	lw	ra,24(sp)
64009794:	8fb10014 	lw	s1,20(sp)
64009798:	8fb00010 	lw	s0,16(sp)
6400979c:	00601021 	move	v0,v1
640097a0:	03e00008 	jr	ra
640097a4:	27bd0020 	addiu	sp,sp,32
640097a8:	0d0024a4 	jal	64009290 <copy_dir>
640097ac:	00000000 	nop
640097b0:	14400006 	bnez	v0,640097cc <move_dir+0x68>
640097b4:	02202021 	move	a0,s1
640097b8:	8fbf0018 	lw	ra,24(sp)
640097bc:	8fb10014 	lw	s1,20(sp)
640097c0:	8fb00010 	lw	s0,16(sp)
640097c4:	090023ba 	j	64008ee8 <remove_dir_recursive>
640097c8:	27bd0020 	addiu	sp,sp,32
640097cc:	1000fff0 	b	64009790 <move_dir+0x2c>
640097d0:	2403ffff 	li	v1,-1

640097d4 <_load_config>:
640097d4:	27bdfbc8 	addiu	sp,sp,-1080
640097d8:	3c046401 	lui	a0,0x6401
640097dc:	3c056401 	lui	a1,0x6401
640097e0:	afb5042c 	sw	s5,1068(sp)
640097e4:	afb1041c 	sw	s1,1052(sp)
640097e8:	2484d588 	addiu	a0,a0,-10872
640097ec:	24a5e9f9 	addiu	a1,a1,-5639
640097f0:	3c116401 	lui	s1,0x6401
640097f4:	2415007c 	li	s5,124
640097f8:	240603fe 	li	a2,1022
640097fc:	afb40428 	sw	s4,1064(sp)
64009800:	afbf0430 	sw	ra,1072(sp)
64009804:	afb30424 	sw	s3,1060(sp)
64009808:	afb20420 	sw	s2,1056(sp)
6400980c:	afb00418 	sw	s0,1048(sp)
64009810:	a235e9f8 	sb	s5,-5640(s1)
64009814:	0d002fb0 	jal	6400bec0 <get_config>
64009818:	2414ffff 	li	s4,-1
6400981c:	10540066 	beq	v0,s4,640099b8 <_load_config+0x1e4>
64009820:	3c0e6401 	lui	t6,0x6401
64009824:	25d3d5a0 	addiu	s3,t6,-10848
64009828:	2624e9f8 	addiu	a0,s1,-5640
6400982c:	02602821 	move	a1,s3
64009830:	0d002e21 	jal	6400b884 <strncat>
64009834:	24060001 	li	a2,1
64009838:	27a40018 	addiu	a0,sp,24
6400983c:	00002821 	move	a1,zero
64009840:	0d002f28 	jal	6400bca0 <memset>
64009844:	24060400 	li	a2,1024
64009848:	3c0d6401 	lui	t5,0x6401
6400984c:	25a4d5a4 	addiu	a0,t5,-10844
64009850:	27a50018 	addiu	a1,sp,24
64009854:	0d002fb0 	jal	6400bec0 <get_config>
64009858:	24060400 	li	a2,1024
6400985c:	00026027 	nor	t4,zero,v0
64009860:	00008821 	move	s1,zero
64009864:	004c880b 	movn	s1,v0,t4
64009868:	3c0b6401 	lui	t3,0x6401
6400986c:	3c0a6401 	lui	t2,0x6401
64009870:	240903fe 	li	t1,1022
64009874:	3c126401 	lui	s2,0x6401
64009878:	2564d5c0 	addiu	a0,t3,-10816
6400987c:	2545edf9 	addiu	a1,t2,-4615
64009880:	01313023 	subu	a2,t1,s1
64009884:	0d002fb0 	jal	6400bec0 <get_config>
64009888:	a255edf8 	sb	s5,-4616(s2)
6400988c:	10540076 	beq	v0,s4,64009a68 <_load_config+0x294>
64009890:	2650edf8 	addiu	s0,s2,-4616
64009894:	02002021 	move	a0,s0
64009898:	02602821 	move	a1,s3
6400989c:	0d002e21 	jal	6400b884 <strncat>
640098a0:	24060001 	li	a2,1
640098a4:	02203021 	move	a2,s1
640098a8:	02002021 	move	a0,s0
640098ac:	0d002e21 	jal	6400b884 <strncat>
640098b0:	27a50018 	addiu	a1,sp,24
640098b4:	3c116401 	lui	s1,0x6401
640098b8:	02002021 	move	a0,s0
640098bc:	02602821 	move	a1,s3
640098c0:	24060001 	li	a2,1
640098c4:	0d002e21 	jal	6400b884 <strncat>
640098c8:	3c126401 	lui	s2,0x6401
640098cc:	2625f1f9 	addiu	a1,s1,-3591
640098d0:	2644d5d8 	addiu	a0,s2,-10792
640098d4:	3c116401 	lui	s1,0x6401
640098d8:	240603fe 	li	a2,1022
640098dc:	0d002fb0 	jal	6400bec0 <get_config>
640098e0:	a235f1f8 	sb	s5,-3592(s1)
640098e4:	10540087 	beq	v0,s4,64009b04 <_load_config+0x330>
640098e8:	2624f1f8 	addiu	a0,s1,-3592
640098ec:	02602821 	move	a1,s3
640098f0:	0d002e21 	jal	6400b884 <strncat>
640098f4:	24060001 	li	a2,1
640098f8:	3c096401 	lui	t1,0x6401
640098fc:	3c056401 	lui	a1,0x6401
64009900:	3c116401 	lui	s1,0x6401
64009904:	2524d5f0 	addiu	a0,t1,-10768
64009908:	24a5f5f9 	addiu	a1,a1,-2567
6400990c:	240603fe 	li	a2,1022
64009910:	0d002fb0 	jal	6400bec0 <get_config>
64009914:	a235f5f8 	sb	s5,-2568(s1)
64009918:	10540098 	beq	v0,s4,64009b7c <_load_config+0x3a8>
6400991c:	2624f5f8 	addiu	a0,s1,-2568
64009920:	02602821 	move	a1,s3
64009924:	0d002e21 	jal	6400b884 <strncat>
64009928:	24060001 	li	a2,1
6400992c:	3c186401 	lui	t8,0x6401
64009930:	3c0f6401 	lui	t7,0x6401
64009934:	3c116401 	lui	s1,0x6401
64009938:	2704d608 	addiu	a0,t8,-10744
6400993c:	25e5f9f9 	addiu	a1,t7,-1543
64009940:	240603fe 	li	a2,1022
64009944:	0d002fb0 	jal	6400bec0 <get_config>
64009948:	a235f9f8 	sb	s5,-1544(s1)
6400994c:	105400a9 	beq	v0,s4,64009bf4 <_load_config+0x420>
64009950:	2624f9f8 	addiu	a0,s1,-1544
64009954:	02602821 	move	a1,s3
64009958:	0d002e21 	jal	6400b884 <strncat>
6400995c:	24060001 	li	a2,1
64009960:	3c116401 	lui	s1,0x6401
64009964:	3c086401 	lui	t0,0x6401
64009968:	2625fdf9 	addiu	a1,s1,-519
6400996c:	2504d620 	addiu	a0,t0,-10720
64009970:	3c116401 	lui	s1,0x6401
64009974:	240603fe 	li	a2,1022
64009978:	0d002fb0 	jal	6400bec0 <get_config>
6400997c:	a235fdf8 	sb	s5,-520(s1)
64009980:	105400ba 	beq	v0,s4,64009c6c <_load_config+0x498>
64009984:	2624fdf8 	addiu	a0,s1,-520
64009988:	02602821 	move	a1,s3
6400998c:	0d002e21 	jal	6400b884 <strncat>
64009990:	24060001 	li	a2,1
64009994:	8fbf0430 	lw	ra,1072(sp)
64009998:	8fb5042c 	lw	s5,1068(sp)
6400999c:	8fb40428 	lw	s4,1064(sp)
640099a0:	8fb30424 	lw	s3,1060(sp)
640099a4:	8fb20420 	lw	s2,1056(sp)
640099a8:	8fb1041c 	lw	s1,1052(sp)
640099ac:	8fb00418 	lw	s0,1048(sp)
640099b0:	03e00008 	jr	ra
640099b4:	27bd0438 	addiu	sp,sp,1080
640099b8:	0d002ac1 	jal	6400ab04 <__errno>
640099bc:	3c126401 	lui	s2,0x6401
640099c0:	0d002ab8 	jal	6400aae0 <getpid>
640099c4:	00408021 	move	s0,v0
640099c8:	3c036401 	lui	v1,0x6401
640099cc:	8e050000 	lw	a1,0(s0)
640099d0:	3c066401 	lui	a2,0x6401
640099d4:	3c076401 	lui	a3,0x6401
640099d8:	240803fb 	li	t0,1019
640099dc:	24e7d340 	addiu	a3,a3,-11456
640099e0:	24c4c800 	addiu	a0,a2,-14336
640099e4:	00403021 	move	a2,v0
640099e8:	2462c410 	addiu	v0,v1,-15344
640099ec:	afa80010 	sw	t0,16(sp)
640099f0:	0d002fb9 	jal	6400bee4 <printf>
640099f4:	afa20014 	sw	v0,20(sp)
640099f8:	3c0e6401 	lui	t6,0x6401
640099fc:	25d3d5a0 	addiu	s3,t6,-10848
64009a00:	2624e9f8 	addiu	a0,s1,-5640
64009a04:	02602821 	move	a1,s3
64009a08:	0d002e21 	jal	6400b884 <strncat>
64009a0c:	24060001 	li	a2,1
64009a10:	27a40018 	addiu	a0,sp,24
64009a14:	00002821 	move	a1,zero
64009a18:	0d002f28 	jal	6400bca0 <memset>
64009a1c:	24060400 	li	a2,1024
64009a20:	3c0d6401 	lui	t5,0x6401
64009a24:	25a4d5a4 	addiu	a0,t5,-10844
64009a28:	27a50018 	addiu	a1,sp,24
64009a2c:	0d002fb0 	jal	6400bec0 <get_config>
64009a30:	24060400 	li	a2,1024
64009a34:	00026027 	nor	t4,zero,v0
64009a38:	00008821 	move	s1,zero
64009a3c:	004c880b 	movn	s1,v0,t4
64009a40:	3c0b6401 	lui	t3,0x6401
64009a44:	3c0a6401 	lui	t2,0x6401
64009a48:	240903fe 	li	t1,1022
64009a4c:	2564d5c0 	addiu	a0,t3,-10816
64009a50:	2545edf9 	addiu	a1,t2,-4615
64009a54:	01313023 	subu	a2,t1,s1
64009a58:	0d002fb0 	jal	6400bec0 <get_config>
64009a5c:	a255edf8 	sb	s5,-4616(s2)
64009a60:	1454ff8c 	bne	v0,s4,64009894 <_load_config+0xc0>
64009a64:	2650edf8 	addiu	s0,s2,-4616
64009a68:	0d002ac1 	jal	6400ab04 <__errno>
64009a6c:	00000000 	nop
64009a70:	0d002ab8 	jal	6400aae0 <getpid>
64009a74:	00408021 	move	s0,v0
64009a78:	8e050000 	lw	a1,0(s0)
64009a7c:	3c1f6401 	lui	ra,0x6401
64009a80:	3c186401 	lui	t8,0x6401
64009a84:	3c046401 	lui	a0,0x6401
64009a88:	2419040f 	li	t9,1039
64009a8c:	270fc410 	addiu	t7,t8,-15344
64009a90:	27e7d340 	addiu	a3,ra,-11456
64009a94:	2650edf8 	addiu	s0,s2,-4616
64009a98:	2484c800 	addiu	a0,a0,-14336
64009a9c:	00403021 	move	a2,v0
64009aa0:	afb90010 	sw	t9,16(sp)
64009aa4:	0d002fb9 	jal	6400bee4 <printf>
64009aa8:	afaf0014 	sw	t7,20(sp)
64009aac:	02002021 	move	a0,s0
64009ab0:	02602821 	move	a1,s3
64009ab4:	0d002e21 	jal	6400b884 <strncat>
64009ab8:	24060001 	li	a2,1
64009abc:	02203021 	move	a2,s1
64009ac0:	02002021 	move	a0,s0
64009ac4:	0d002e21 	jal	6400b884 <strncat>
64009ac8:	27a50018 	addiu	a1,sp,24
64009acc:	3c116401 	lui	s1,0x6401
64009ad0:	02002021 	move	a0,s0
64009ad4:	02602821 	move	a1,s3
64009ad8:	24060001 	li	a2,1
64009adc:	0d002e21 	jal	6400b884 <strncat>
64009ae0:	3c126401 	lui	s2,0x6401
64009ae4:	2625f1f9 	addiu	a1,s1,-3591
64009ae8:	2644d5d8 	addiu	a0,s2,-10792
64009aec:	3c116401 	lui	s1,0x6401
64009af0:	240603fe 	li	a2,1022
64009af4:	0d002fb0 	jal	6400bec0 <get_config>
64009af8:	a235f1f8 	sb	s5,-3592(s1)
64009afc:	1454ff7b 	bne	v0,s4,640098ec <_load_config+0x118>
64009b00:	2624f1f8 	addiu	a0,s1,-3592
64009b04:	0d002ac1 	jal	6400ab04 <__errno>
64009b08:	00000000 	nop
64009b0c:	0d002ab8 	jal	6400aae0 <getpid>
64009b10:	00409021 	move	s2,v0
64009b14:	8e450000 	lw	a1,0(s2)
64009b18:	3c036401 	lui	v1,0x6401
64009b1c:	3c066401 	lui	a2,0x6401
64009b20:	3c076401 	lui	a3,0x6401
64009b24:	24c4c800 	addiu	a0,a2,-14336
64009b28:	2408041e 	li	t0,1054
64009b2c:	00403021 	move	a2,v0
64009b30:	24e7d340 	addiu	a3,a3,-11456
64009b34:	2462c410 	addiu	v0,v1,-15344
64009b38:	afa80010 	sw	t0,16(sp)
64009b3c:	0d002fb9 	jal	6400bee4 <printf>
64009b40:	afa20014 	sw	v0,20(sp)
64009b44:	2624f1f8 	addiu	a0,s1,-3592
64009b48:	02602821 	move	a1,s3
64009b4c:	0d002e21 	jal	6400b884 <strncat>
64009b50:	24060001 	li	a2,1
64009b54:	3c096401 	lui	t1,0x6401
64009b58:	3c056401 	lui	a1,0x6401
64009b5c:	3c116401 	lui	s1,0x6401
64009b60:	2524d5f0 	addiu	a0,t1,-10768
64009b64:	24a5f5f9 	addiu	a1,a1,-2567
64009b68:	240603fe 	li	a2,1022
64009b6c:	0d002fb0 	jal	6400bec0 <get_config>
64009b70:	a235f5f8 	sb	s5,-2568(s1)
64009b74:	1454ff6a 	bne	v0,s4,64009920 <_load_config+0x14c>
64009b78:	2624f5f8 	addiu	a0,s1,-2568
64009b7c:	0d002ac1 	jal	6400ab04 <__errno>
64009b80:	00000000 	nop
64009b84:	0d002ab8 	jal	6400aae0 <getpid>
64009b88:	00408021 	move	s0,v0
64009b8c:	8e050000 	lw	a1,0(s0)
64009b90:	3c0e6401 	lui	t6,0x6401
64009b94:	3c0d6401 	lui	t5,0x6401
64009b98:	3c0b6401 	lui	t3,0x6401
64009b9c:	25c4c800 	addiu	a0,t6,-14336
64009ba0:	240c042a 	li	t4,1066
64009ba4:	256ac410 	addiu	t2,t3,-15344
64009ba8:	00403021 	move	a2,v0
64009bac:	25a7d340 	addiu	a3,t5,-11456
64009bb0:	afac0010 	sw	t4,16(sp)
64009bb4:	0d002fb9 	jal	6400bee4 <printf>
64009bb8:	afaa0014 	sw	t2,20(sp)
64009bbc:	2624f5f8 	addiu	a0,s1,-2568
64009bc0:	02602821 	move	a1,s3
64009bc4:	0d002e21 	jal	6400b884 <strncat>
64009bc8:	24060001 	li	a2,1
64009bcc:	3c186401 	lui	t8,0x6401
64009bd0:	3c0f6401 	lui	t7,0x6401
64009bd4:	3c116401 	lui	s1,0x6401
64009bd8:	2704d608 	addiu	a0,t8,-10744
64009bdc:	25e5f9f9 	addiu	a1,t7,-1543
64009be0:	240603fe 	li	a2,1022
64009be4:	0d002fb0 	jal	6400bec0 <get_config>
64009be8:	a235f9f8 	sb	s5,-1544(s1)
64009bec:	1454ff59 	bne	v0,s4,64009954 <_load_config+0x180>
64009bf0:	2624f9f8 	addiu	a0,s1,-1544
64009bf4:	0d002ac1 	jal	6400ab04 <__errno>
64009bf8:	00000000 	nop
64009bfc:	0d002ab8 	jal	6400aae0 <getpid>
64009c00:	00409021 	move	s2,v0
64009c04:	8e450000 	lw	a1,0(s2)
64009c08:	3c036401 	lui	v1,0x6401
64009c0c:	3c1f6401 	lui	ra,0x6401
64009c10:	3c046401 	lui	a0,0x6401
64009c14:	00403021 	move	a2,v0
64009c18:	27f9c410 	addiu	t9,ra,-15344
64009c1c:	2484c800 	addiu	a0,a0,-14336
64009c20:	2467d340 	addiu	a3,v1,-11456
64009c24:	24020436 	li	v0,1078
64009c28:	afb90014 	sw	t9,20(sp)
64009c2c:	0d002fb9 	jal	6400bee4 <printf>
64009c30:	afa20010 	sw	v0,16(sp)
64009c34:	2624f9f8 	addiu	a0,s1,-1544
64009c38:	02602821 	move	a1,s3
64009c3c:	0d002e21 	jal	6400b884 <strncat>
64009c40:	24060001 	li	a2,1
64009c44:	3c116401 	lui	s1,0x6401
64009c48:	3c086401 	lui	t0,0x6401
64009c4c:	2625fdf9 	addiu	a1,s1,-519
64009c50:	2504d620 	addiu	a0,t0,-10720
64009c54:	3c116401 	lui	s1,0x6401
64009c58:	240603fe 	li	a2,1022
64009c5c:	0d002fb0 	jal	6400bec0 <get_config>
64009c60:	a235fdf8 	sb	s5,-520(s1)
64009c64:	1454ff48 	bne	v0,s4,64009988 <_load_config+0x1b4>
64009c68:	2624fdf8 	addiu	a0,s1,-520
64009c6c:	0d002ac1 	jal	6400ab04 <__errno>
64009c70:	3c156401 	lui	s5,0x6401
64009c74:	0d002ab8 	jal	6400aae0 <getpid>
64009c78:	00408021 	move	s0,v0
64009c7c:	8e050000 	lw	a1,0(s0)
64009c80:	3c066401 	lui	a2,0x6401
64009c84:	3c076401 	lui	a3,0x6401
64009c88:	24c4c800 	addiu	a0,a2,-14336
64009c8c:	24090442 	li	t1,1090
64009c90:	26b4c410 	addiu	s4,s5,-15344
64009c94:	00403021 	move	a2,v0
64009c98:	24e7d340 	addiu	a3,a3,-11456
64009c9c:	afa90010 	sw	t1,16(sp)
64009ca0:	0d002fb9 	jal	6400bee4 <printf>
64009ca4:	afb40014 	sw	s4,20(sp)
64009ca8:	2624fdf8 	addiu	a0,s1,-520
64009cac:	02602821 	move	a1,s3
64009cb0:	0d002e21 	jal	6400b884 <strncat>
64009cb4:	24060001 	li	a2,1
64009cb8:	8fbf0430 	lw	ra,1072(sp)
64009cbc:	8fb5042c 	lw	s5,1068(sp)
64009cc0:	8fb40428 	lw	s4,1064(sp)
64009cc4:	8fb30424 	lw	s3,1060(sp)
64009cc8:	8fb20420 	lw	s2,1056(sp)
64009ccc:	8fb1041c 	lw	s1,1052(sp)
64009cd0:	8fb00418 	lw	s0,1048(sp)
64009cd4:	03e00008 	jr	ra
64009cd8:	27bd0438 	addiu	sp,sp,1080

64009cdc <find_open_app>:
64009cdc:	27bdffd0 	addiu	sp,sp,-48
64009ce0:	2405002e 	li	a1,46
64009ce4:	afb30024 	sw	s3,36(sp)
64009ce8:	afb00018 	sw	s0,24(sp)
64009cec:	afbf0028 	sw	ra,40(sp)
64009cf0:	afb20020 	sw	s2,32(sp)
64009cf4:	0d002e5f 	jal	6400b97c <strrchr>
64009cf8:	afb1001c 	sw	s1,28(sp)
64009cfc:	3c046401 	lui	a0,0x6401
64009d00:	8083e9f8 	lb	v1,-5640(a0)
64009d04:	00408021 	move	s0,v0
64009d08:	2402007c 	li	v0,124
64009d0c:	10620003 	beq	v1,v0,64009d1c <find_open_app+0x40>
64009d10:	2413000a 	li	s3,10
64009d14:	0d0025f5 	jal	640097d4 <_load_config>
64009d18:	00000000 	nop
64009d1c:	12000064 	beqz	s0,64009eb0 <find_open_app+0x1d4>
64009d20:	26110001 	addiu	s1,s0,1
64009d24:	0d002e19 	jal	6400b864 <strlen>
64009d28:	02202021 	move	a0,s1
64009d2c:	24500003 	addiu	s0,v0,3
64009d30:	0d002fbc 	jal	6400bef0 <malloc>
64009d34:	02002021 	move	a0,s0
64009d38:	1040004d 	beqz	v0,64009e70 <find_open_app+0x194>
64009d3c:	00409021 	move	s2,v0
64009d40:	02003021 	move	a2,s0
64009d44:	00402021 	move	a0,v0
64009d48:	0d002f28 	jal	6400bca0 <memset>
64009d4c:	00002821 	move	a1,zero
64009d50:	3c056401 	lui	a1,0x6401
64009d54:	24b0d5a0 	addiu	s0,a1,-10848
64009d58:	02402021 	move	a0,s2
64009d5c:	0d002dc5 	jal	6400b714 <strcpy>
64009d60:	02002821 	move	a1,s0
64009d64:	02402021 	move	a0,s2
64009d68:	0d002da7 	jal	6400b69c <strcat>
64009d6c:	02202821 	move	a1,s1
64009d70:	02402021 	move	a0,s2
64009d74:	0d002da7 	jal	6400b69c <strcat>
64009d78:	02002821 	move	a1,s0
64009d7c:	92440000 	lbu	a0,0(s2)
64009d80:	7c041420 	seb	v0,a0
64009d84:	10400017 	beqz	v0,64009de4 <find_open_app+0x108>
64009d88:	02403021 	move	a2,s2
64009d8c:	00802821 	move	a1,a0
64009d90:	00401821 	move	v1,v0
64009d94:	2479ffbf 	addiu	t9,v1,-65
64009d98:	247fff9f 	addiu	ra,v1,-97
64009d9c:	33f800ff 	andi	t8,ra,0xff
64009da0:	333100ff 	andi	s1,t9,0xff
64009da4:	24afffbf 	addiu	t7,a1,-65
64009da8:	2f0d001a 	sltiu	t5,t8,26
64009dac:	2e2e001a 	sltiu	t6,s1,26
64009db0:	31ec00ff 	andi	t4,t7,0xff
64009db4:	01ae5825 	or	t3,t5,t6
64009db8:	11600005 	beqz	t3,64009dd0 <find_open_app+0xf4>
64009dbc:	2d84001a 	sltiu	a0,t4,26
64009dc0:	14800002 	bnez	a0,64009dcc <find_open_app+0xf0>
64009dc4:	24a20020 	addiu	v0,a1,32
64009dc8:	00a01021 	move	v0,a1
64009dcc:	a0c20000 	sb	v0,0(a2)
64009dd0:	24c60001 	addiu	a2,a2,1
64009dd4:	90c50000 	lbu	a1,0(a2)
64009dd8:	7c051c20 	seb	v1,a1
64009ddc:	1460ffee 	bnez	v1,64009d98 <find_open_app+0xbc>
64009de0:	2479ffbf 	addiu	t9,v1,-65
64009de4:	3c026401 	lui	v0,0x6401
64009de8:	2451e958 	addiu	s1,v0,-5800
64009dec:	10000005 	b	64009e04 <find_open_app+0x128>
64009df0:	00008021 	move	s0,zero
64009df4:	26100001 	addiu	s0,s0,1
64009df8:	2a04000a 	slti	a0,s0,10
64009dfc:	1080000e 	beqz	a0,64009e38 <find_open_app+0x15c>
64009e00:	02402021 	move	a0,s2
64009e04:	8e230008 	lw	v1,8(s1)
64009e08:	02402821 	move	a1,s2
64009e0c:	00602021 	move	a0,v1
64009e10:	1060fff8 	beqz	v1,64009df4 <find_open_app+0x118>
64009e14:	26310010 	addiu	s1,s1,16
64009e18:	0d002e7a 	jal	6400b9e8 <strstr>
64009e1c:	00000000 	nop
64009e20:	0202980b 	movn	s3,s0,v0
64009e24:	26100001 	addiu	s0,s0,1
64009e28:	2a04000a 	slti	a0,s0,10
64009e2c:	5480fff6 	bnezl	a0,64009e08 <find_open_app+0x12c>
64009e30:	8e230008 	lw	v1,8(s1)
64009e34:	02402021 	move	a0,s2
64009e38:	0d002fbf 	jal	6400befc <free>
64009e3c:	2a72000a 	slti	s2,s3,10
64009e40:	1240001b 	beqz	s2,64009eb0 <find_open_app+0x1d4>
64009e44:	3c096401 	lui	t1,0x6401
64009e48:	00134100 	sll	t0,s3,0x4
64009e4c:	2533e958 	addiu	s3,t1,-5800
64009e50:	01131021 	addu	v0,t0,s3
64009e54:	8fbf0028 	lw	ra,40(sp)
64009e58:	8fb30024 	lw	s3,36(sp)
64009e5c:	8fb20020 	lw	s2,32(sp)
64009e60:	8fb1001c 	lw	s1,28(sp)
64009e64:	8fb00018 	lw	s0,24(sp)
64009e68:	03e00008 	jr	ra
64009e6c:	27bd0030 	addiu	sp,sp,48
64009e70:	0d002ac1 	jal	6400ab04 <__errno>
64009e74:	00000000 	nop
64009e78:	0d002ab8 	jal	6400aae0 <getpid>
64009e7c:	00408021 	move	s0,v0
64009e80:	8e050000 	lw	a1,0(s0)
64009e84:	3c066401 	lui	a2,0x6401
64009e88:	3c076401 	lui	a3,0x6401
64009e8c:	3c096401 	lui	t1,0x6401
64009e90:	24c4c800 	addiu	a0,a2,-14336
64009e94:	240a0389 	li	t2,905
64009e98:	2528c420 	addiu	t0,t1,-15328
64009e9c:	00403021 	move	a2,v0
64009ea0:	24e7d340 	addiu	a3,a3,-11456
64009ea4:	afaa0010 	sw	t2,16(sp)
64009ea8:	0d002fb9 	jal	6400bee4 <printf>
64009eac:	afa80014 	sw	t0,20(sp)
64009eb0:	8fbf0028 	lw	ra,40(sp)
64009eb4:	8fb30024 	lw	s3,36(sp)
64009eb8:	8fb20020 	lw	s2,32(sp)
64009ebc:	8fb1001c 	lw	s1,28(sp)
64009ec0:	8fb00018 	lw	s0,24(sp)
64009ec4:	00001021 	move	v0,zero
64009ec8:	03e00008 	jr	ra
64009ecc:	27bd0030 	addiu	sp,sp,48

64009ed0 <find_file_type>:
64009ed0:	27bdffd0 	addiu	sp,sp,-48
64009ed4:	2405002e 	li	a1,46
64009ed8:	afb30024 	sw	s3,36(sp)
64009edc:	afb00018 	sw	s0,24(sp)
64009ee0:	afbf0028 	sw	ra,40(sp)
64009ee4:	afb20020 	sw	s2,32(sp)
64009ee8:	0d002e5f 	jal	6400b97c <strrchr>
64009eec:	afb1001c 	sw	s1,28(sp)
64009ef0:	3c046401 	lui	a0,0x6401
64009ef4:	8083e9f8 	lb	v1,-5640(a0)
64009ef8:	00408021 	move	s0,v0
64009efc:	2402007c 	li	v0,124
64009f00:	10620003 	beq	v1,v0,64009f10 <find_file_type+0x40>
64009f04:	2413000a 	li	s3,10
64009f08:	0d0025f5 	jal	640097d4 <_load_config>
64009f0c:	00000000 	nop
64009f10:	12000065 	beqz	s0,6400a0a8 <find_file_type+0x1d8>
64009f14:	26110001 	addiu	s1,s0,1
64009f18:	0d002e19 	jal	6400b864 <strlen>
64009f1c:	02202021 	move	a0,s1
64009f20:	24500003 	addiu	s0,v0,3
64009f24:	0d002fbc 	jal	6400bef0 <malloc>
64009f28:	02002021 	move	a0,s0
64009f2c:	1040004e 	beqz	v0,6400a068 <find_file_type+0x198>
64009f30:	00409021 	move	s2,v0
64009f34:	02003021 	move	a2,s0
64009f38:	00402021 	move	a0,v0
64009f3c:	0d002f28 	jal	6400bca0 <memset>
64009f40:	00002821 	move	a1,zero
64009f44:	3c056401 	lui	a1,0x6401
64009f48:	24b0d5a0 	addiu	s0,a1,-10848
64009f4c:	02402021 	move	a0,s2
64009f50:	0d002dc5 	jal	6400b714 <strcpy>
64009f54:	02002821 	move	a1,s0
64009f58:	02402021 	move	a0,s2
64009f5c:	0d002da7 	jal	6400b69c <strcat>
64009f60:	02202821 	move	a1,s1
64009f64:	02402021 	move	a0,s2
64009f68:	0d002da7 	jal	6400b69c <strcat>
64009f6c:	02002821 	move	a1,s0
64009f70:	92440000 	lbu	a0,0(s2)
64009f74:	7c041420 	seb	v0,a0
64009f78:	10400017 	beqz	v0,64009fd8 <find_file_type+0x108>
64009f7c:	02403021 	move	a2,s2
64009f80:	00802821 	move	a1,a0
64009f84:	00401821 	move	v1,v0
64009f88:	2479ffbf 	addiu	t9,v1,-65
64009f8c:	247fff9f 	addiu	ra,v1,-97
64009f90:	33f800ff 	andi	t8,ra,0xff
64009f94:	333100ff 	andi	s1,t9,0xff
64009f98:	24afffbf 	addiu	t7,a1,-65
64009f9c:	2f0d001a 	sltiu	t5,t8,26
64009fa0:	2e2e001a 	sltiu	t6,s1,26
64009fa4:	31ec00ff 	andi	t4,t7,0xff
64009fa8:	01ae5825 	or	t3,t5,t6
64009fac:	11600005 	beqz	t3,64009fc4 <find_file_type+0xf4>
64009fb0:	2d84001a 	sltiu	a0,t4,26
64009fb4:	14800002 	bnez	a0,64009fc0 <find_file_type+0xf0>
64009fb8:	24a20020 	addiu	v0,a1,32
64009fbc:	00a01021 	move	v0,a1
64009fc0:	a0c20000 	sb	v0,0(a2)
64009fc4:	24c60001 	addiu	a2,a2,1
64009fc8:	90c50000 	lbu	a1,0(a2)
64009fcc:	7c051c20 	seb	v1,a1
64009fd0:	1460ffee 	bnez	v1,64009f8c <find_file_type+0xbc>
64009fd4:	2479ffbf 	addiu	t9,v1,-65
64009fd8:	3c026401 	lui	v0,0x6401
64009fdc:	2451e958 	addiu	s1,v0,-5800
64009fe0:	10000005 	b	64009ff8 <find_file_type+0x128>
64009fe4:	00008021 	move	s0,zero
64009fe8:	26100001 	addiu	s0,s0,1
64009fec:	2a04000a 	slti	a0,s0,10
64009ff0:	1080000e 	beqz	a0,6400a02c <find_file_type+0x15c>
64009ff4:	02402021 	move	a0,s2
64009ff8:	8e230008 	lw	v1,8(s1)
64009ffc:	02402821 	move	a1,s2
6400a000:	00602021 	move	a0,v1
6400a004:	1060fff8 	beqz	v1,64009fe8 <find_file_type+0x118>
6400a008:	26310010 	addiu	s1,s1,16
6400a00c:	0d002e7a 	jal	6400b9e8 <strstr>
6400a010:	00000000 	nop
6400a014:	0202980b 	movn	s3,s0,v0
6400a018:	26100001 	addiu	s0,s0,1
6400a01c:	2a04000a 	slti	a0,s0,10
6400a020:	5480fff6 	bnezl	a0,64009ffc <find_file_type+0x12c>
6400a024:	8e230008 	lw	v1,8(s1)
6400a028:	02402021 	move	a0,s2
6400a02c:	0d002fbf 	jal	6400befc <free>
6400a030:	2a72000a 	slti	s2,s3,10
6400a034:	1240001c 	beqz	s2,6400a0a8 <find_file_type+0x1d8>
6400a038:	3c0a6401 	lui	t2,0x6401
6400a03c:	00134100 	sll	t0,s3,0x4
6400a040:	2549e958 	addiu	t1,t2,-5800
6400a044:	01099821 	addu	s3,t0,t1
6400a048:	8e620000 	lw	v0,0(s3)
6400a04c:	8fbf0028 	lw	ra,40(sp)
6400a050:	8fb30024 	lw	s3,36(sp)
6400a054:	8fb20020 	lw	s2,32(sp)
6400a058:	8fb1001c 	lw	s1,28(sp)
6400a05c:	8fb00018 	lw	s0,24(sp)
6400a060:	03e00008 	jr	ra
6400a064:	27bd0030 	addiu	sp,sp,48
6400a068:	0d002ac1 	jal	6400ab04 <__errno>
6400a06c:	00000000 	nop
6400a070:	0d002ab8 	jal	6400aae0 <getpid>
6400a074:	00408021 	move	s0,v0
6400a078:	8e050000 	lw	a1,0(s0)
6400a07c:	3c066401 	lui	a2,0x6401
6400a080:	3c076401 	lui	a3,0x6401
6400a084:	3c096401 	lui	t1,0x6401
6400a088:	24c4c800 	addiu	a0,a2,-14336
6400a08c:	240a03c7 	li	t2,967
6400a090:	2528c430 	addiu	t0,t1,-15312
6400a094:	00403021 	move	a2,v0
6400a098:	24e7d340 	addiu	a3,a3,-11456
6400a09c:	afaa0010 	sw	t2,16(sp)
6400a0a0:	0d002fb9 	jal	6400bee4 <printf>
6400a0a4:	afa80014 	sw	t0,20(sp)
6400a0a8:	8fbf0028 	lw	ra,40(sp)
6400a0ac:	8fb30024 	lw	s3,36(sp)
6400a0b0:	8fb20020 	lw	s2,32(sp)
6400a0b4:	8fb1001c 	lw	s1,28(sp)
6400a0b8:	8fb00018 	lw	s0,24(sp)
6400a0bc:	24020007 	li	v0,7
6400a0c0:	03e00008 	jr	ra
6400a0c4:	27bd0030 	addiu	sp,sp,48

6400a0c8 <dialog_paint>:
6400a0c8:	3c030013 	lui	v1,0x13
6400a0cc:	3463000c 	ori	v1,v1,0xc
6400a0d0:	0000000c 	syscall	# syscall 0x0013000c dialog_paint

6400a0d4 <dialog_proc_gui>:
6400a0d4:	3c030013 	lui	v1,0x13
6400a0d8:	3463000d 	ori	v1,v1,0xd
6400a0dc:	0000000c 	syscall	# syscall 0x0013000d dialog_proc_gui

6400a0e0 <dialog_create>:
6400a0e0:	3c030013 	lui	v1,0x13
6400a0e4:	3463000e 	ori	v1,v1,0xe
6400a0e8:	0000000c 	syscall	# syscall 0x0013000e dialog_create

6400a0ec <dialog_delete>:
6400a0ec:	3c030013 	lui	v1,0x13
6400a0f0:	3463000f 	ori	v1,v1,0xf
6400a0f4:	0000000c 	syscall	# syscall 0x0013000f dialog_delete

6400a0f8 <dialog_modal>:
6400a0f8:	3c030013 	lui	v1,0x13
6400a0fc:	34630010 	ori	v1,v1,0x10
6400a100:	0000000c 	syscall	# syscall 0x00130010 dialog_modal

6400a104 <headbar_load_style>:
6400a104:	3c030013 	lui	v1,0x13
6400a108:	34630026 	ori	v1,v1,0x26
6400a10c:	0000000c 	syscall	# syscall 0x00130026 headbar_load_style

6400a110 <headbar_paint>:
6400a110:	3c030013 	lui	v1,0x13
6400a114:	34630027 	ori	v1,v1,0x27
6400a118:	0000000c 	syscall	# syscall 0x00130027 headbar_paint

6400a11c <headbar_proc_gui>:
6400a11c:	3c030013 	lui	v1,0x13
6400a120:	34630028 	ori	v1,v1,0x28
6400a124:	0000000c 	syscall	# syscall 0x00130028 headbar_proc_gui

6400a128 <headbar_create>:
6400a128:	3c030013 	lui	v1,0x13
6400a12c:	34630029 	ori	v1,v1,0x29
6400a130:	0000000c 	syscall	# syscall 0x00130029 headbar_create

6400a134 <headbar_delete>:
6400a134:	3c030013 	lui	v1,0x13
6400a138:	3463002a 	ori	v1,v1,0x2a
6400a13c:	0000000c 	syscall	# syscall 0x0013002a headbar_delete

6400a140 <loadingbox_create>:
6400a140:	3c030013 	lui	v1,0x13
6400a144:	3463002b 	ori	v1,v1,0x2b
6400a148:	0000000c 	syscall	# syscall 0x0013002b loadingbox_create

6400a14c <loadingbox_delete>:
6400a14c:	3c030013 	lui	v1,0x13
6400a150:	3463002c 	ori	v1,v1,0x2c
6400a154:	0000000c 	syscall	# syscall 0x0013002c loadingbox_delete

6400a158 <loadingbox_paint>:
6400a158:	3c030013 	lui	v1,0x13
6400a15c:	3463002d 	ori	v1,v1,0x2d
6400a160:	0000000c 	syscall	# syscall 0x0013002d loadingbox_paint

6400a164 <loadingbox_proc_gui>:
6400a164:	3c030013 	lui	v1,0x13
6400a168:	3463002e 	ori	v1,v1,0x2e
6400a16c:	0000000c 	syscall	# syscall 0x0013002e loadingbox_proc_gui

6400a170 <menu_create>:
6400a170:	3c030013 	lui	v1,0x13
6400a174:	34630032 	ori	v1,v1,0x32
6400a178:	0000000c 	syscall	# syscall 0x00130032 menu_create

6400a17c <menu_delete>:
6400a17c:	3c030013 	lui	v1,0x13
6400a180:	34630033 	ori	v1,v1,0x33
6400a184:	0000000c 	syscall	# syscall 0x00130033 menu_delete

6400a188 <menu_set_cur_index>:
6400a188:	3c030013 	lui	v1,0x13
6400a18c:	34630034 	ori	v1,v1,0x34
6400a190:	0000000c 	syscall	# syscall 0x00130034 menu_set_cur_index

6400a194 <menu_get_cur_index>:
6400a194:	3c030013 	lui	v1,0x13
6400a198:	34630035 	ori	v1,v1,0x35
6400a19c:	0000000c 	syscall	# syscall 0x00130035 menu_get_cur_index

6400a1a0 <menu_get_cur_item>:
6400a1a0:	3c030013 	lui	v1,0x13
6400a1a4:	34630039 	ori	v1,v1,0x39
6400a1a8:	0000000c 	syscall	# syscall 0x00130039 menu_get_cur_item

6400a1ac <menu_get_item>:
6400a1ac:	3c030013 	lui	v1,0x13
6400a1b0:	3463003a 	ori	v1,v1,0x3a
6400a1b4:	0000000c 	syscall	# syscall 0x0013003a menu_get_item

6400a1b8 <menu_prepend_item>:
6400a1b8:	3c030013 	lui	v1,0x13
6400a1bc:	3463003d 	ori	v1,v1,0x3d
6400a1c0:	0000000c 	syscall	# syscall 0x0013003d menu_prepend_item

6400a1c4 <menu_append_item>:
6400a1c4:	3c030013 	lui	v1,0x13
6400a1c8:	3463003e 	ori	v1,v1,0x3e
6400a1cc:	0000000c 	syscall	# syscall 0x0013003e menu_append_item

6400a1d0 <menu_remove_first_item>:
6400a1d0:	3c030013 	lui	v1,0x13
6400a1d4:	34630041 	ori	v1,v1,0x41
6400a1d8:	0000000c 	syscall	# syscall 0x00130041 menu_remove_first_item

6400a1dc <menu_remove_last_item>:
6400a1dc:	3c030013 	lui	v1,0x13
6400a1e0:	34630042 	ori	v1,v1,0x42
6400a1e4:	0000000c 	syscall	# syscall 0x00130042 menu_remove_last_item

6400a1e8 <menu_remove_all_items>:
6400a1e8:	3c030013 	lui	v1,0x13
6400a1ec:	34630043 	ori	v1,v1,0x43
6400a1f0:	0000000c 	syscall	# syscall 0x00130043 menu_remove_all_items

6400a1f4 <menu_set_global_offset>:
6400a1f4:	3c030013 	lui	v1,0x13
6400a1f8:	34630044 	ori	v1,v1,0x44
6400a1fc:	0000000c 	syscall	# syscall 0x00130044 menu_set_global_offset

6400a200 <menu_set_global_size>:
6400a200:	3c030013 	lui	v1,0x13
6400a204:	34630046 	ori	v1,v1,0x46
6400a208:	0000000c 	syscall	# syscall 0x00130046 menu_set_global_size

6400a20c <menuview_create>:
6400a20c:	3c030013 	lui	v1,0x13
6400a210:	34630048 	ori	v1,v1,0x48
6400a214:	0000000c 	syscall	# syscall 0x00130048 menuview_create

6400a218 <menuview_delete>:
6400a218:	3c030013 	lui	v1,0x13
6400a21c:	34630049 	ori	v1,v1,0x49
6400a220:	0000000c 	syscall	# syscall 0x00130049 menuview_delete

6400a224 <menuview_paint>:
6400a224:	3c030013 	lui	v1,0x13
6400a228:	3463004a 	ori	v1,v1,0x4a
6400a22c:	0000000c 	syscall	# syscall 0x0013004a menuview_paint

6400a230 <menuview_proc_gui>:
6400a230:	3c030013 	lui	v1,0x13
6400a234:	3463004b 	ori	v1,v1,0x4b
6400a238:	0000000c 	syscall	# syscall 0x0013004b menuview_proc_gui

6400a23c <menuview_load_style>:
6400a23c:	3c030013 	lui	v1,0x13
6400a240:	3463004c 	ori	v1,v1,0x4c
6400a244:	0000000c 	syscall	# syscall 0x0013004c menuview_load_style

6400a248 <menuview_show>:
6400a248:	3c030013 	lui	v1,0x13
6400a24c:	3463004d 	ori	v1,v1,0x4d
6400a250:	0000000c 	syscall	# syscall 0x0013004d menuview_show

6400a254 <menuview_hide>:
6400a254:	3c030013 	lui	v1,0x13
6400a258:	3463004e 	ori	v1,v1,0x4e
6400a25c:	0000000c 	syscall	# syscall 0x0013004e menuview_hide

6400a260 <menuview_set_menu>:
6400a260:	3c030013 	lui	v1,0x13
6400a264:	3463004f 	ori	v1,v1,0x4f
6400a268:	0000000c 	syscall	# syscall 0x0013004f menuview_set_menu

6400a26c <menuview_get_lines>:
6400a26c:	3c030013 	lui	v1,0x13
6400a270:	34630052 	ori	v1,v1,0x52
6400a274:	0000000c 	syscall	# syscall 0x00130052 menuview_get_lines

6400a278 <menuview_get_bitmap_width>:
6400a278:	3c030013 	lui	v1,0x13
6400a27c:	34630053 	ori	v1,v1,0x53
6400a280:	0000000c 	syscall	# syscall 0x00130053 menuview_get_bitmap_width

6400a284 <menuview_get_bitmap_height>:
6400a284:	3c030013 	lui	v1,0x13
6400a288:	34630054 	ori	v1,v1,0x54
6400a28c:	0000000c 	syscall	# syscall 0x00130054 menuview_get_bitmap_height

6400a290 <msgbox_proc_gui>:
6400a290:	3c030013 	lui	v1,0x13
6400a294:	34630056 	ori	v1,v1,0x56
6400a298:	0000000c 	syscall	# syscall 0x00130056 msgbox_proc_gui

6400a29c <msgbox_proc_sys>:
6400a29c:	3c030013 	lui	v1,0x13
6400a2a0:	34630057 	ori	v1,v1,0x57
6400a2a4:	0000000c 	syscall	# syscall 0x00130057 msgbox_proc_sys

6400a2a8 <msgbox_create>:
6400a2a8:	3c030013 	lui	v1,0x13
6400a2ac:	34630058 	ori	v1,v1,0x58
6400a2b0:	0000000c 	syscall	# syscall 0x00130058 msgbox_create

6400a2b4 <msgbox_paint>:
6400a2b4:	3c030013 	lui	v1,0x13
6400a2b8:	34630059 	ori	v1,v1,0x59
6400a2bc:	0000000c 	syscall	# syscall 0x00130059 msgbox_paint

6400a2c0 <msgbox_delete>:
6400a2c0:	3c030013 	lui	v1,0x13
6400a2c4:	3463005a 	ori	v1,v1,0x5a
6400a2c8:	0000000c 	syscall	# syscall 0x0013005a msgbox_delete

6400a2cc <msgbox_load_style>:
6400a2cc:	3c030013 	lui	v1,0x13
6400a2d0:	3463005b 	ori	v1,v1,0x5b
6400a2d4:	0000000c 	syscall	# syscall 0x0013005b msgbox_load_style

6400a2d8 <softkeyboard_proc_gui>:
6400a2d8:	3c030013 	lui	v1,0x13
6400a2dc:	34630063 	ori	v1,v1,0x63
6400a2e0:	0000000c 	syscall	# syscall 0x00130063 softkeyboard_proc_gui

6400a2e4 <softkeyboard_create>:
6400a2e4:	3c030013 	lui	v1,0x13
6400a2e8:	34630064 	ori	v1,v1,0x64
6400a2ec:	0000000c 	syscall	# syscall 0x00130064 softkeyboard_create

6400a2f0 <softkeyboard_paint>:
6400a2f0:	3c030013 	lui	v1,0x13
6400a2f4:	34630065 	ori	v1,v1,0x65
6400a2f8:	0000000c 	syscall	# syscall 0x00130065 softkeyboard_paint

6400a2fc <softkeyboard_delete>:
6400a2fc:	3c030013 	lui	v1,0x13
6400a300:	34630066 	ori	v1,v1,0x66
6400a304:	0000000c 	syscall	# syscall 0x00130066 softkeyboard_delete

6400a308 <softkeyboard_get_text>:
6400a308:	3c030013 	lui	v1,0x13
6400a30c:	34630067 	ori	v1,v1,0x67
6400a310:	0000000c 	syscall	# syscall 0x00130067 softkeyboard_get_text

6400a314 <softkeyboard_load_style>:
6400a314:	3c030013 	lui	v1,0x13
6400a318:	3463006a 	ori	v1,v1,0x6a
6400a31c:	0000000c 	syscall	# syscall 0x0013006a softkeyboard_load_style

6400a320 <volumebar_proc_gui>:
6400a320:	3c030013 	lui	v1,0x13
6400a324:	3463006b 	ori	v1,v1,0x6b
6400a328:	0000000c 	syscall	# syscall 0x0013006b volumebar_proc_gui

6400a32c <volumebar_create>:
6400a32c:	3c030013 	lui	v1,0x13
6400a330:	3463006c 	ori	v1,v1,0x6c
6400a334:	0000000c 	syscall	# syscall 0x0013006c volumebar_create

6400a338 <volumebar_delete>:
6400a338:	3c030013 	lui	v1,0x13
6400a33c:	3463006d 	ori	v1,v1,0x6d
6400a340:	0000000c 	syscall	# syscall 0x0013006d volumebar_delete

6400a344 <volumebar_paint>:
6400a344:	3c030013 	lui	v1,0x13
6400a348:	3463006e 	ori	v1,v1,0x6e
6400a34c:	0000000c 	syscall	# syscall 0x0013006e volumebar_paint

6400a350 <volumebar_load_style>:
6400a350:	3c030013 	lui	v1,0x13
6400a354:	3463006f 	ori	v1,v1,0x6f
6400a358:	0000000c 	syscall	# syscall 0x0013006f volumebar_load_style

6400a35c <dialog_load_style>:
6400a35c:	3c030013 	lui	v1,0x13
6400a360:	3463000b 	ori	v1,v1,0xb
6400a364:	0000000c 	syscall	# syscall 0x0013000b dialog_load_style

6400a368 <close_style_file>:
6400a368:	3c03000d 	lui	v1,0xd
6400a36c:	34630001 	ori	v1,v1,0x1
6400a370:	0000000c 	syscall	# syscall 0x000d0001 close_style_file
6400a374:	00000000 	nop

6400a378 <load_scene>:
6400a378:	3c03000d 	lui	v1,0xd
6400a37c:	34630002 	ori	v1,v1,0x2
6400a380:	0000000c 	syscall	# syscall 0x000d0002 load_scene
6400a384:	00000000 	nop

6400a388 <free_scene>:
6400a388:	3c03000d 	lui	v1,0xd
6400a38c:	34630003 	ori	v1,v1,0x3
6400a390:	0000000c 	syscall	# syscall 0x000d0003 free_scene
6400a394:	00000000 	nop

6400a398 <get_scene_child>:
6400a398:	3c03000d 	lui	v1,0xd
6400a39c:	34630004 	ori	v1,v1,0x4
6400a3a0:	0000000c 	syscall	# syscall 0x000d0004 get_scene_child
6400a3a4:	00000000 	nop

6400a3a8 <get_resgroup_child>:
6400a3a8:	3c03000d 	lui	v1,0xd
6400a3ac:	34630006 	ori	v1,v1,0x6
6400a3b0:	0000000c 	syscall	# syscall 0x000d0006 get_resgroup_child
6400a3b4:	00000000 	nop

6400a3b8 <open_style_file>:
6400a3b8:	3c03000d 	lui	v1,0xd
6400a3bc:	0000000c 	syscall	# syscall 0x000d0000 open_style_file
6400a3c0:	00000000 	nop

6400a3c4 <sys_pm_set_clk_domain>:
6400a3c4:	3c030012 	lui	v1,0x12
6400a3c8:	3463008f 	ori	v1,v1,0x8f
6400a3cc:	0000000c 	syscall	# syscall 0x0012008f sys_pm_set_clk_domain

6400a3d0 <sys_pm_clear_clk_domain>:
6400a3d0:	3c030012 	lui	v1,0x12
6400a3d4:	34630090 	ori	v1,v1,0x90
6400a3d8:	0000000c 	syscall	# syscall 0x00120090 sys_pm_clear_clk_domain

6400a3dc <dirname>:
6400a3dc:	3c030012 	lui	v1,0x12
6400a3e0:	34630093 	ori	v1,v1,0x93
6400a3e4:	0000000c 	syscall	# syscall 0x00120093 dirname

6400a3e8 <sys_get_common_theme_res_dir>:
6400a3e8:	3c030012 	lui	v1,0x12
6400a3ec:	34630094 	ori	v1,v1,0x94
6400a3f0:	0000000c 	syscall	# syscall 0x00120094 sys_get_common_theme_res_dir

6400a3f4 <sys_get_common_string_res_dir>:
6400a3f4:	3c030012 	lui	v1,0x12
6400a3f8:	34630095 	ori	v1,v1,0x95
6400a3fc:	0000000c 	syscall	# syscall 0x00120095 sys_get_common_string_res_dir

6400a400 <sys_power_threshold_check>:
6400a400:	3c030012 	lui	v1,0x12
6400a404:	34630096 	ori	v1,v1,0x96
6400a408:	0000000c 	syscall	# syscall 0x00120096 sys_power_threshold_check

6400a40c <set_single_shot_timer>:
6400a40c:	3c030012 	lui	v1,0x12
6400a410:	34630010 	ori	v1,v1,0x10
6400a414:	0000000c 	syscall	# syscall 0x00120010 set_single_shot_timer

6400a418 <canvas_get_focus>:
6400a418:	3c030012 	lui	v1,0x12
6400a41c:	3463009f 	ori	v1,v1,0x9f
6400a420:	0000000c 	syscall	# syscall 0x0012009f canvas_get_focus

6400a424 <sys_forbid_interrupt_evt>:
6400a424:	3c030012 	lui	v1,0x12
6400a428:	346300b3 	ori	v1,v1,0xb3
6400a42c:	0000000c 	syscall	# syscall 0x001200b3 sys_forbid_interrupt_evt

6400a430 <get_user_bg_pic>:
6400a430:	3c030012 	lui	v1,0x12
6400a434:	34630023 	ori	v1,v1,0x23
6400a438:	0000000c 	syscall	# syscall 0x00120023 get_user_bg_pic

6400a43c <canvas_get_info>:
6400a43c:	3c030012 	lui	v1,0x12
6400a440:	3463002e 	ori	v1,v1,0x2e
6400a444:	0000000c 	syscall	# syscall 0x0012002e canvas_get_info

6400a448 <applib_init>:
6400a448:	3c030012 	lui	v1,0x12
6400a44c:	34630036 	ori	v1,v1,0x36
6400a450:	0000000c 	syscall	# syscall 0x00120036 applib_init

6400a454 <applib_quit>:
6400a454:	3c030012 	lui	v1,0x12
6400a458:	34630037 	ori	v1,v1,0x37
6400a45c:	0000000c 	syscall	# syscall 0x00120037 applib_quit

6400a460 <get_msg>:
6400a460:	3c030012 	lui	v1,0x12
6400a464:	34630038 	ori	v1,v1,0x38
6400a468:	0000000c 	syscall	# syscall 0x00120038 get_msg

6400a46c <reply_sync_msg>:
6400a46c:	3c030012 	lui	v1,0x12
6400a470:	3463003a 	ori	v1,v1,0x3a
6400a474:	0000000c 	syscall	# syscall 0x0012003a reply_sync_msg

6400a478 <send_async_msg>:
6400a478:	3c030012 	lui	v1,0x12
6400a47c:	3463003b 	ori	v1,v1,0x3b
6400a480:	0000000c 	syscall	# syscall 0x0012003b send_async_msg

6400a484 <dispatch_msg>:
6400a484:	3c030012 	lui	v1,0x12
6400a488:	3463003d 	ori	v1,v1,0x3d
6400a48c:	0000000c 	syscall	# syscall 0x0012003d dispatch_msg

6400a490 <register_sys_dispatcher>:
6400a490:	3c030012 	lui	v1,0x12
6400a494:	3463003e 	ori	v1,v1,0x3e
6400a498:	0000000c 	syscall	# syscall 0x0012003e register_sys_dispatcher

6400a49c <unregister_sys_dispatcher>:
6400a49c:	3c030012 	lui	v1,0x12
6400a4a0:	3463003f 	ori	v1,v1,0x3f
6400a4a4:	0000000c 	syscall	# syscall 0x0012003f unregister_sys_dispatcher

6400a4a8 <exit_msg_loop>:
6400a4a8:	3c030012 	lui	v1,0x12
6400a4ac:	34630040 	ori	v1,v1,0x40
6400a4b0:	0000000c 	syscall	# syscall 0x00120040 exit_msg_loop

6400a4b4 <clear_key_msg_queue>:
6400a4b4:	3c030012 	lui	v1,0x12
6400a4b8:	34630042 	ori	v1,v1,0x42
6400a4bc:	0000000c 	syscall	# syscall 0x00120042 clear_key_msg_queue

6400a4c0 <sty_open_common_pic_res>:
6400a4c0:	3c030012 	lui	v1,0x12
6400a4c4:	34630047 	ori	v1,v1,0x47
6400a4c8:	0000000c 	syscall	# syscall 0x00120047 sty_open_common_pic_res

6400a4cc <sty_open_common_str_res>:
6400a4cc:	3c030012 	lui	v1,0x12
6400a4d0:	34630048 	ori	v1,v1,0x48
6400a4d4:	0000000c 	syscall	# syscall 0x00120048 sty_open_common_str_res

6400a4d8 <sty_close_common_pic_res>:
6400a4d8:	3c030012 	lui	v1,0x12
6400a4dc:	34630049 	ori	v1,v1,0x49
6400a4e0:	0000000c 	syscall	# syscall 0x00120049 sty_close_common_pic_res

6400a4e4 <sty_close_common_str_res>:
6400a4e4:	3c030012 	lui	v1,0x12
6400a4e8:	3463004a 	ori	v1,v1,0x4a
6400a4ec:	0000000c 	syscall	# syscall 0x0012004a sty_close_common_str_res

6400a4f0 <sty_open_app_pic_res>:
6400a4f0:	3c030012 	lui	v1,0x12
6400a4f4:	3463004b 	ori	v1,v1,0x4b
6400a4f8:	0000000c 	syscall	# syscall 0x0012004b sty_open_app_pic_res

6400a4fc <sty_open_app_str_res>:
6400a4fc:	3c030012 	lui	v1,0x12
6400a500:	3463004c 	ori	v1,v1,0x4c
6400a504:	0000000c 	syscall	# syscall 0x0012004c sty_open_app_str_res

6400a508 <sty_close_app_pic_res>:
6400a508:	3c030012 	lui	v1,0x12
6400a50c:	3463004d 	ori	v1,v1,0x4d
6400a510:	0000000c 	syscall	# syscall 0x0012004d sty_close_app_pic_res

6400a514 <app_running_list_get_this_app_info>:
6400a514:	3c030012 	lui	v1,0x12
6400a518:	34630007 	ori	v1,v1,0x7
6400a51c:	0000000c 	syscall	# syscall 0x00120007 app_running_list_get_this_app_info

6400a520 <sty_close_app_str_res>:
6400a520:	3c030012 	lui	v1,0x12
6400a524:	3463004e 	ori	v1,v1,0x4e
6400a528:	0000000c 	syscall	# syscall 0x0012004e sty_close_app_str_res

6400a52c <sty_set_app_scene>:
6400a52c:	3c030012 	lui	v1,0x12
6400a530:	3463004f 	ori	v1,v1,0x4f
6400a534:	0000000c 	syscall	# syscall 0x0012004f sty_set_app_scene

6400a538 <sty_get_app_scene>:
6400a538:	3c030012 	lui	v1,0x12
6400a53c:	34630050 	ori	v1,v1,0x50
6400a540:	0000000c 	syscall	# syscall 0x00120050 sty_get_app_scene

6400a544 <sty_set_common_scene>:
6400a544:	3c030012 	lui	v1,0x12
6400a548:	34630051 	ori	v1,v1,0x51
6400a54c:	0000000c 	syscall	# syscall 0x00120051 sty_set_common_scene

6400a550 <sty_set_text_encoding>:
6400a550:	3c030012 	lui	v1,0x12
6400a554:	34630053 	ori	v1,v1,0x53
6400a558:	0000000c 	syscall	# syscall 0x00120053 sty_set_text_encoding

6400a55c <sty_draw_bitmap>:
6400a55c:	3c030012 	lui	v1,0x12
6400a560:	34630066 	ori	v1,v1,0x66
6400a564:	0000000c 	syscall	# syscall 0x00120066 sty_draw_bitmap

6400a568 <sty_create_bitmap>:
6400a568:	3c030012 	lui	v1,0x12
6400a56c:	34630068 	ori	v1,v1,0x68
6400a570:	0000000c 	syscall	# syscall 0x00120068 sty_create_bitmap

6400a574 <sty_delete_bitmap>:
6400a574:	3c030012 	lui	v1,0x12
6400a578:	3463006a 	ori	v1,v1,0x6a
6400a57c:	0000000c 	syscall	# syscall 0x0012006a sty_delete_bitmap

6400a580 <sty_get_view_rotation>:
6400a580:	3c030012 	lui	v1,0x12
6400a584:	3463006d 	ori	v1,v1,0x6d
6400a588:	0000000c 	syscall	# syscall 0x0012006d sty_get_view_rotation

6400a58c <sty_set_screen_rotation>:
6400a58c:	3c030012 	lui	v1,0x12
6400a590:	3463006e 	ori	v1,v1,0x6e
6400a594:	0000000c 	syscall	# syscall 0x0012006e sty_set_screen_rotation

6400a598 <sys_get_hotplugin_dev_info>:
6400a598:	3c030012 	lui	v1,0x12
6400a59c:	34630071 	ori	v1,v1,0x71
6400a5a0:	0000000c 	syscall	# syscall 0x00120071 sys_get_hotplugin_dev_info

6400a5a4 <sys_get_app_theme_res_dir>:
6400a5a4:	3c030012 	lui	v1,0x12
6400a5a8:	34630072 	ori	v1,v1,0x72
6400a5ac:	0000000c 	syscall	# syscall 0x00120072 sys_get_app_theme_res_dir

6400a5b0 <sys_get_app_string_res_dir>:
6400a5b0:	3c030012 	lui	v1,0x12
6400a5b4:	34630074 	ori	v1,v1,0x74
6400a5b8:	0000000c 	syscall	# syscall 0x00120074 sys_get_app_string_res_dir

6400a5bc <sys_get_cur_language_codes>:
6400a5bc:	3c030012 	lui	v1,0x12
6400a5c0:	34630075 	ori	v1,v1,0x75
6400a5c4:	0000000c 	syscall	# syscall 0x00120075 sys_get_cur_language_codes

6400a5c8 <sys_get_cur_language_id>:
6400a5c8:	3c030012 	lui	v1,0x12
6400a5cc:	34630076 	ori	v1,v1,0x76
6400a5d0:	0000000c 	syscall	# syscall 0x00120076 sys_get_cur_language_id

6400a5d4 <sys_get_default_font_file>:
6400a5d4:	3c030012 	lui	v1,0x12
6400a5d8:	3463007b 	ori	v1,v1,0x7b
6400a5dc:	0000000c 	syscall	# syscall 0x0012007b sys_get_default_font_file

6400a5e0 <fusion_set_first_frame>:
6400a5e0:	3c030017 	lui	v1,0x17
6400a5e4:	34630001 	ori	v1,v1,0x1
6400a5e8:	0000000c 	syscall	# syscall 0x00170001 fusion_set_first_frame

6400a5ec <fusion_set_last_frame>:
6400a5ec:	3c030017 	lui	v1,0x17
6400a5f0:	34630002 	ori	v1,v1,0x2
6400a5f4:	0000000c 	syscall	# syscall 0x00170002 fusion_set_last_frame

6400a5f8 <fusion_display>:
6400a5f8:	3c030017 	lui	v1,0x17
6400a5fc:	34630003 	ori	v1,v1,0x3
6400a600:	0000000c 	syscall	# syscall 0x00170003 fusion_display

6400a604 <fusion_get_config>:
6400a604:	3c030017 	lui	v1,0x17
6400a608:	34630005 	ori	v1,v1,0x5
6400a60c:	0000000c 	syscall	# syscall 0x00170005 fusion_get_config

6400a610 <fusion_set_effect>:
6400a610:	3c030017 	lui	v1,0x17
6400a614:	0000000c 	syscall	# syscall 0x00170000 fusion_set_effect

6400a618 <__do_global_dtors_aux>:
6400a618:	27bdffe0 	addiu	sp,sp,-32
6400a61c:	afbf001c 	sw	ra,28(sp)
6400a620:	afbe0018 	sw	s8,24(sp)
6400a624:	03a0f021 	move	s8,sp
6400a628:	3c026401 	lui	v0,0x6401
6400a62c:	2442e00c 	addiu	v0,v0,-8180
6400a630:	afc20010 	sw	v0,16(s8)
6400a634:	8fc20010 	lw	v0,16(s8)
6400a638:	8c420000 	lw	v0,0(v0)
6400a63c:	1040000a 	beqz	v0,6400a668 <__do_global_dtors_aux+0x50>
6400a640:	00000000 	nop
6400a644:	8fc20010 	lw	v0,16(s8)
6400a648:	8c420000 	lw	v0,0(v0)
6400a64c:	0040f809 	jalr	v0
6400a650:	00000000 	nop
6400a654:	8fc20010 	lw	v0,16(s8)
6400a658:	24420004 	addiu	v0,v0,4
6400a65c:	afc20010 	sw	v0,16(s8)
6400a660:	1000fff4 	b	6400a634 <__do_global_dtors_aux+0x1c>
6400a664:	00000000 	nop
6400a668:	03c0e821 	move	sp,s8
6400a66c:	8fbf001c 	lw	ra,28(sp)
6400a670:	8fbe0018 	lw	s8,24(sp)
6400a674:	27bd0020 	addiu	sp,sp,32
6400a678:	03e00008 	jr	ra
6400a67c:	00000000 	nop

6400a680 <exec_release>:
6400a680:	03e00008 	jr	ra
6400a684:	00001021 	move	v0,zero

6400a688 <process_start>:
6400a688:	27bdffe0 	addiu	sp,sp,-32
6400a68c:	afbf001c 	sw	ra,28(sp)
6400a690:	afb10014 	sw	s1,20(sp)
6400a694:	afb20018 	sw	s2,24(sp)
6400a698:	0d002ab8 	jal	6400aae0 <getpid>
6400a69c:	afb00010 	sw	s0,16(sp)
6400a6a0:	0d002abe 	jal	6400aaf8 <__kernel_get_process_struct>
6400a6a4:	00402021 	move	a0,v0
6400a6a8:	1040002b 	beqz	v0,6400a758 <process_start+0xd0>
6400a6ac:	00008821 	move	s1,zero
6400a6b0:	8c520060 	lw	s2,96(v0)
6400a6b4:	12400009 	beqz	s2,6400a6dc <process_start+0x54>
6400a6b8:	3c036401 	lui	v1,0x6401
6400a6bc:	8e420000 	lw	v0,0(s2)
6400a6c0:	10400005 	beqz	v0,6400a6d8 <process_start+0x50>
6400a6c4:	02401821 	move	v1,s2
6400a6c8:	24630004 	addiu	v1,v1,4
6400a6cc:	8c660000 	lw	a2,0(v1)
6400a6d0:	14c0fffd 	bnez	a2,6400a6c8 <process_start+0x40>
6400a6d4:	26310001 	addiu	s1,s1,1
6400a6d8:	3c036401 	lui	v1,0x6401
6400a6dc:	2470d640 	addiu	s0,v1,-10688
6400a6e0:	02002021 	move	a0,s0
6400a6e4:	0d002fc2 	jal	6400bf08 <dlopen>
6400a6e8:	24050002 	li	a1,2
6400a6ec:	5040000c 	beqzl	v0,6400a720 <process_start+0x98>
6400a6f0:	02002021 	move	a0,s0
6400a6f4:	02202021 	move	a0,s1
6400a6f8:	0d001636 	jal	640058d8 <main>
6400a6fc:	02402821 	move	a1,s2
6400a700:	0d002aeb 	jal	6400abac <exit>
6400a704:	00002021 	move	a0,zero
6400a708:	8fbf001c 	lw	ra,28(sp)
6400a70c:	8fb20018 	lw	s2,24(sp)
6400a710:	8fb10014 	lw	s1,20(sp)
6400a714:	8fb00010 	lw	s0,16(sp)
6400a718:	03e00008 	jr	ra
6400a71c:	27bd0020 	addiu	sp,sp,32
6400a720:	0d002fc2 	jal	6400bf08 <dlopen>
6400a724:	24050002 	li	a1,2
6400a728:	5440fff3 	bnezl	v0,6400a6f8 <process_start+0x70>
6400a72c:	02202021 	move	a0,s1
6400a730:	0d002fd1 	jal	6400bf44 <os_cpu_save_sr>
6400a734:	00000000 	nop
6400a738:	3c076401 	lui	a3,0x6401
6400a73c:	00408021 	move	s0,v0
6400a740:	0d002fb9 	jal	6400bee4 <printf>
6400a744:	24e4d64c 	addiu	a0,a3,-10676
6400a748:	0d002fce 	jal	6400bf38 <os_cpu_store_sr>
6400a74c:	02002021 	move	a0,s0
6400a750:	1000ffe9 	b	6400a6f8 <process_start+0x70>
6400a754:	02202021 	move	a0,s1
6400a758:	0d002fd1 	jal	6400bf44 <os_cpu_save_sr>
6400a75c:	00000000 	nop
6400a760:	0d002ab8 	jal	6400aae0 <getpid>
6400a764:	00408021 	move	s0,v0
6400a768:	3c046401 	lui	a0,0x6401
6400a76c:	3c056401 	lui	a1,0x6401
6400a770:	2484d664 	addiu	a0,a0,-10652
6400a774:	24a5c440 	addiu	a1,a1,-15296
6400a778:	00403821 	move	a3,v0
6400a77c:	0d002fb9 	jal	6400bee4 <printf>
6400a780:	2406004d 	li	a2,77
6400a784:	0d002fce 	jal	6400bf38 <os_cpu_store_sr>
6400a788:	02002021 	move	a0,s0
6400a78c:	1000ffde 	b	6400a708 <process_start+0x80>
6400a790:	00001021 	move	v0,zero

6400a794 <__start>:
6400a794:	27bdffb0 	addiu	sp,sp,-80
6400a798:	afbf004c 	sw	ra,76(sp)
6400a79c:	afb20048 	sw	s2,72(sp)
6400a7a0:	afb10044 	sw	s1,68(sp)
6400a7a4:	afb00040 	sw	s0,64(sp)
6400a7a8:	00808821 	move	s1,a0
6400a7ac:	00c09021 	move	s2,a2
6400a7b0:	00a08021 	move	s0,a1
6400a7b4:	0d000000 	jal	64000000 <_init>
6400a7b8:	afa00038 	sw	zero,56(sp)
6400a7bc:	0d002fb3 	jal	6400becc <os_sched_lock>
6400a7c0:	00000000 	nop
6400a7c4:	0d002ad6 	jal	6400ab58 <__kernel_get_pid>
6400a7c8:	27a40038 	addiu	a0,sp,56
6400a7cc:	14400055 	bnez	v0,6400a924 <__start+0x190>
6400a7d0:	00000000 	nop
6400a7d4:	0d002ac4 	jal	6400ab10 <__current_pid>
6400a7d8:	00000000 	nop
6400a7dc:	8fa40038 	lw	a0,56(sp)
6400a7e0:	0d002ac7 	jal	6400ab1c <__kernel_insert_sub_to_parent>
6400a7e4:	00402821 	move	a1,v0
6400a7e8:	0d002ac4 	jal	6400ab10 <__current_pid>
6400a7ec:	00000000 	nop
6400a7f0:	8fa40038 	lw	a0,56(sp)
6400a7f4:	02202821 	move	a1,s1
6400a7f8:	02003021 	move	a2,s0
6400a7fc:	0d002abb 	jal	6400aaec <__kernel_set_envp>
6400a800:	02403821 	move	a3,s2
6400a804:	14400026 	bnez	v0,6400a8a0 <__start+0x10c>
6400a808:	00408821 	move	s1,v0
6400a80c:	0d002abe 	jal	6400aaf8 <__kernel_get_process_struct>
6400a810:	8fa40038 	lw	a0,56(sp)
6400a814:	10400052 	beqz	v0,6400a960 <__start+0x1cc>
6400a818:	27a40010 	addiu	a0,sp,16
6400a81c:	3c086401 	lui	t0,0x6401
6400a820:	2507a680 	addiu	a3,t0,-22912
6400a824:	0d002ad9 	jal	6400ab64 <pthread_attr_init>
6400a828:	ac470008 	sw	a3,8(v0)
6400a82c:	27a40010 	addiu	a0,sp,16
6400a830:	0d002adf 	jal	6400ab7c <pthread_attr_setinheritsched>
6400a834:	24050002 	li	a1,2
6400a838:	00002821 	move	a1,zero
6400a83c:	0d002ae2 	jal	6400ab88 <pthread_attr_setdetachstate>
6400a840:	27a40010 	addiu	a0,sp,16
6400a844:	0d002aee 	jal	6400abb8 <_kernel_change_thread_pid>
6400a848:	8fa40038 	lw	a0,56(sp)
6400a84c:	3c066401 	lui	a2,0x6401
6400a850:	00409021 	move	s2,v0
6400a854:	24c6a688 	addiu	a2,a2,-22904
6400a858:	00003821 	move	a3,zero
6400a85c:	27a50010 	addiu	a1,sp,16
6400a860:	0d002ad0 	jal	6400ab40 <pthread_create>
6400a864:	27a4003c 	addiu	a0,sp,60
6400a868:	02402021 	move	a0,s2
6400a86c:	0d002aee 	jal	6400abb8 <_kernel_change_thread_pid>
6400a870:	00408821 	move	s1,v0
6400a874:	0d002adc 	jal	6400ab70 <pthread_attr_destroy>
6400a878:	27a40010 	addiu	a0,sp,16
6400a87c:	12200020 	beqz	s1,6400a900 <__start+0x16c>
6400a880:	00000000 	nop
6400a884:	0d002ac4 	jal	6400ab10 <__current_pid>
6400a888:	00000000 	nop
6400a88c:	8fa40038 	lw	a0,56(sp)
6400a890:	0d002aca 	jal	6400ab28 <__kernel_remove_sub_from_parent>
6400a894:	00402821 	move	a1,v0
6400a898:	0d002ab5 	jal	6400aad4 <__kernel_release_pid>
6400a89c:	8fa40038 	lw	a0,56(sp)
6400a8a0:	0d002ac1 	jal	6400ab04 <__errno>
6400a8a4:	00000000 	nop
6400a8a8:	0d002fd1 	jal	6400bf44 <os_cpu_save_sr>
6400a8ac:	ac510000 	sw	s1,0(v0)
6400a8b0:	0d002ac1 	jal	6400ab04 <__errno>
6400a8b4:	00408021 	move	s0,v0
6400a8b8:	8c470000 	lw	a3,0(v0)
6400a8bc:	3c0a6401 	lui	t2,0x6401
6400a8c0:	3c096401 	lui	t1,0x6401
6400a8c4:	2524d690 	addiu	a0,t1,-10608
6400a8c8:	2545c450 	addiu	a1,t2,-15280
6400a8cc:	0d002fb9 	jal	6400bee4 <printf>
6400a8d0:	240600ba 	li	a2,186
6400a8d4:	0d002fce 	jal	6400bf38 <os_cpu_store_sr>
6400a8d8:	02002021 	move	a0,s0
6400a8dc:	0d002fb6 	jal	6400bed8 <os_sched_unlock>
6400a8e0:	00000000 	nop
6400a8e4:	8fbf004c 	lw	ra,76(sp)
6400a8e8:	8fb20048 	lw	s2,72(sp)
6400a8ec:	8fb10044 	lw	s1,68(sp)
6400a8f0:	8fb00040 	lw	s0,64(sp)
6400a8f4:	2402ffff 	li	v0,-1
6400a8f8:	03e00008 	jr	ra
6400a8fc:	27bd0050 	addiu	sp,sp,80
6400a900:	0d002fb6 	jal	6400bed8 <os_sched_unlock>
6400a904:	00000000 	nop
6400a908:	8fbf004c 	lw	ra,76(sp)
6400a90c:	8fb20048 	lw	s2,72(sp)
6400a910:	8fb10044 	lw	s1,68(sp)
6400a914:	8fb00040 	lw	s0,64(sp)
6400a918:	00001021 	move	v0,zero
6400a91c:	03e00008 	jr	ra
6400a920:	27bd0050 	addiu	sp,sp,80
6400a924:	0d002fd1 	jal	6400bf44 <os_cpu_save_sr>
6400a928:	00000000 	nop
6400a92c:	3c056401 	lui	a1,0x6401
6400a930:	3c046401 	lui	a0,0x6401
6400a934:	00408021 	move	s0,v0
6400a938:	24a5c450 	addiu	a1,a1,-15280
6400a93c:	2406007c 	li	a2,124
6400a940:	0d002fb9 	jal	6400bee4 <printf>
6400a944:	2484d6b4 	addiu	a0,a0,-10572
6400a948:	0d002fce 	jal	6400bf38 <os_cpu_store_sr>
6400a94c:	02002021 	move	a0,s0
6400a950:	0d002fb6 	jal	6400bed8 <os_sched_unlock>
6400a954:	00000000 	nop
6400a958:	1000ffe3 	b	6400a8e8 <__start+0x154>
6400a95c:	8fbf004c 	lw	ra,76(sp)
6400a960:	0d002fd1 	jal	6400bf44 <os_cpu_save_sr>
6400a964:	00000000 	nop
6400a968:	00408021 	move	s0,v0
6400a96c:	3c036401 	lui	v1,0x6401
6400a970:	8fa70038 	lw	a3,56(sp)
6400a974:	3c026401 	lui	v0,0x6401
6400a978:	2464d664 	addiu	a0,v1,-10652
6400a97c:	2445c450 	addiu	a1,v0,-15280
6400a980:	0d002fb9 	jal	6400bee4 <printf>
6400a984:	24060095 	li	a2,149
6400a988:	0d002fce 	jal	6400bf38 <os_cpu_store_sr>
6400a98c:	02002021 	move	a0,s0
6400a990:	1000ffd5 	b	6400a8e8 <__start+0x154>
6400a994:	8fbf004c 	lw	ra,76(sp)

6400a998 <__do_global_ctors_aux>:
6400a998:	27bdffe0 	addiu	sp,sp,-32
6400a99c:	afbf001c 	sw	ra,28(sp)
6400a9a0:	afbe0018 	sw	s8,24(sp)
6400a9a4:	03a0f021 	move	s8,sp
6400a9a8:	3c026401 	lui	v0,0x6401
6400a9ac:	2442e004 	addiu	v0,v0,-8188
6400a9b0:	afc20010 	sw	v0,16(s8)
6400a9b4:	8fc20010 	lw	v0,16(s8)
6400a9b8:	8c420000 	lw	v0,0(v0)
6400a9bc:	1040000a 	beqz	v0,6400a9e8 <__do_global_ctors_aux+0x50>
6400a9c0:	00000000 	nop
6400a9c4:	8fc20010 	lw	v0,16(s8)
6400a9c8:	8c420000 	lw	v0,0(v0)
6400a9cc:	0040f809 	jalr	v0
6400a9d0:	00000000 	nop
6400a9d4:	8fc20010 	lw	v0,16(s8)
6400a9d8:	24420004 	addiu	v0,v0,4
6400a9dc:	afc20010 	sw	v0,16(s8)
6400a9e0:	1000fff4 	b	6400a9b4 <__do_global_ctors_aux+0x1c>
6400a9e4:	00000000 	nop
6400a9e8:	03c0e821 	move	sp,s8
6400a9ec:	8fbf001c 	lw	ra,28(sp)
6400a9f0:	8fbe0018 	lw	s8,24(sp)
6400a9f4:	27bd0020 	addiu	sp,sp,32
6400a9f8:	03e00008 	jr	ra
6400a9fc:	00000000 	nop

6400aa00 <fsel_set_query>:
6400aa00:	3c03000a 	lui	v1,0xa
6400aa04:	3463000c 	ori	v1,v1,0xc
6400aa08:	0000000c 	syscall	# syscall 0x000a000c fsel_set_query

6400aa0c <fsel_subdir_setting>:
6400aa0c:	3c03000a 	lui	v1,0xa
6400aa10:	3463000d 	ori	v1,v1,0xd
6400aa14:	0000000c 	syscall	# syscall 0x000a000d fsel_subdir_setting

6400aa18 <fsel_getfullpath>:
6400aa18:	3c03000a 	lui	v1,0xa
6400aa1c:	3463000e 	ori	v1,v1,0xe
6400aa20:	0000000c 	syscall	# syscall 0x000a000e fsel_getfullpath

6400aa24 <fsel_close>:
6400aa24:	3c03000a 	lui	v1,0xa
6400aa28:	34630001 	ori	v1,v1,0x1
6400aa2c:	0000000c 	syscall	# syscall 0x000a0001 fsel_close

6400aa30 <fsel_setworkdir>:
6400aa30:	3c03000a 	lui	v1,0xa
6400aa34:	34630002 	ori	v1,v1,0x2
6400aa38:	0000000c 	syscall	# syscall 0x000a0002 fsel_setworkdir

6400aa3c <fsel_getworkdir>:
6400aa3c:	3c03000a 	lui	v1,0xa
6400aa40:	34630003 	ori	v1,v1,0x3
6400aa44:	0000000c 	syscall	# syscall 0x000a0003 fsel_getworkdir

6400aa48 <fsel_getfilenum>:
6400aa48:	3c03000a 	lui	v1,0xa
6400aa4c:	34630005 	ori	v1,v1,0x5
6400aa50:	0000000c 	syscall	# syscall 0x000a0005 fsel_getfilenum

6400aa54 <fsel_listfile>:
6400aa54:	3c03000a 	lui	v1,0xa
6400aa58:	34630006 	ori	v1,v1,0x6
6400aa5c:	0000000c 	syscall	# syscall 0x000a0006 fsel_listfile

6400aa60 <fsel_open>:
6400aa60:	3c03000a 	lui	v1,0xa
6400aa64:	0000000c 	syscall	# syscall 0x000a0000 fsel_open

6400aa68 <fsel_listdir>:
6400aa68:	3c03000a 	lui	v1,0xa
6400aa6c:	34630007 	ori	v1,v1,0x7
6400aa70:	0000000c 	syscall	# syscall 0x000a0007 fsel_listdir

6400aa74 <fsel_cd>:
6400aa74:	3c03000a 	lui	v1,0xa
6400aa78:	34630008 	ori	v1,v1,0x8
6400aa7c:	0000000c 	syscall	# syscall 0x000a0008 fsel_cd

6400aa80 <fsel_sortstyle>:
6400aa80:	3c03000a 	lui	v1,0xa
6400aa84:	34630009 	ori	v1,v1,0x9
6400aa88:	0000000c 	syscall	# syscall 0x000a0009 fsel_sortstyle

6400aa8c <fsel_getidbyname>:
6400aa8c:	3c03000a 	lui	v1,0xa
6400aa90:	3463000a 	ori	v1,v1,0xa
6400aa94:	0000000c 	syscall	# syscall 0x000a000a fsel_getidbyname

6400aa98 <fsel_update>:
6400aa98:	3c03000a 	lui	v1,0xa
6400aa9c:	3463000b 	ori	v1,v1,0xb
6400aaa0:	0000000c 	syscall	# syscall 0x000a000b fsel_update

6400aaa4 <sem_init>:
6400aaa4:	3c030007 	lui	v1,0x7
6400aaa8:	346300a3 	ori	v1,v1,0xa3
6400aaac:	0000000c 	syscall	# syscall 0x000700a3 sem_init

6400aab0 <sem_destroy>:
6400aab0:	3c030007 	lui	v1,0x7
6400aab4:	346300a4 	ori	v1,v1,0xa4
6400aab8:	0000000c 	syscall	# syscall 0x000700a4 sem_destroy

6400aabc <sem_wait>:
6400aabc:	3c030007 	lui	v1,0x7
6400aac0:	346300a6 	ori	v1,v1,0xa6
6400aac4:	0000000c 	syscall	# syscall 0x000700a6 sem_wait

6400aac8 <sem_post>:
6400aac8:	3c030007 	lui	v1,0x7
6400aacc:	346300a9 	ori	v1,v1,0xa9
6400aad0:	0000000c 	syscall	# syscall 0x000700a9 sem_post

6400aad4 <__kernel_release_pid>:
6400aad4:	3c030007 	lui	v1,0x7
6400aad8:	34630005 	ori	v1,v1,0x5
6400aadc:	0000000c 	syscall	# syscall 0x00070005 __kernel_release_pid

6400aae0 <getpid>:
6400aae0:	3c030007 	lui	v1,0x7
6400aae4:	34630016 	ori	v1,v1,0x16
6400aae8:	0000000c 	syscall	# syscall 0x00070016 libc_sys_api_16

6400aaec <__kernel_set_envp>:
6400aaec:	3c030007 	lui	v1,0x7
6400aaf0:	3463001d 	ori	v1,v1,0x1d
6400aaf4:	0000000c 	syscall	# syscall 0x0007001d __kernel_set_envp

6400aaf8 <__kernel_get_process_struct>:
6400aaf8:	3c030007 	lui	v1,0x7
6400aafc:	34630006 	ori	v1,v1,0x6
6400ab00:	0000000c 	syscall	# syscall 0x00070006 libc_sys_api_06

6400ab04 <__errno>:
6400ab04:	3c030007 	lui	v1,0x7
6400ab08:	34630024 	ori	v1,v1,0x24
6400ab0c:	0000000c 	syscall	# syscall 0x00070024 libc_sys_api_24

6400ab10 <__current_pid>:
6400ab10:	3c030007 	lui	v1,0x7
6400ab14:	34630025 	ori	v1,v1,0x25
6400ab18:	0000000c 	syscall	# syscall 0x00070025 libc_sys_api_25

6400ab1c <__kernel_insert_sub_to_parent>:
6400ab1c:	3c030007 	lui	v1,0x7
6400ab20:	34630027 	ori	v1,v1,0x27
6400ab24:	0000000c 	syscall	# syscall 0x00070027 __kernel_insert_sub_to_parent

6400ab28 <__kernel_remove_sub_from_parent>:
6400ab28:	3c030007 	lui	v1,0x7
6400ab2c:	34630028 	ori	v1,v1,0x28
6400ab30:	0000000c 	syscall	# syscall 0x00070028 __kernel_remove_sub_from_parent

6400ab34 <pthread_getschedparam>:
6400ab34:	3c030007 	lui	v1,0x7
6400ab38:	3463005d 	ori	v1,v1,0x5d
6400ab3c:	0000000c 	syscall	# syscall 0x0007005d pthread_getschedparam

6400ab40 <pthread_create>:
6400ab40:	3c030007 	lui	v1,0x7
6400ab44:	34630060 	ori	v1,v1,0x60
6400ab48:	0000000c 	syscall	# syscall 0x00070060 pthread_create

6400ab4c <pthread_self>:
6400ab4c:	3c030007 	lui	v1,0x7
6400ab50:	34630063 	ori	v1,v1,0x63
6400ab54:	0000000c 	syscall	# syscall 0x00070063 libc_sys_api_63

6400ab58 <__kernel_get_pid>:
6400ab58:	3c030007 	lui	v1,0x7
6400ab5c:	34630004 	ori	v1,v1,0x4
6400ab60:	0000000c 	syscall	# syscall 0x00070004 __kernel_get_pid

6400ab64 <pthread_attr_init>:
6400ab64:	3c030007 	lui	v1,0x7
6400ab68:	34630070 	ori	v1,v1,0x70
6400ab6c:	0000000c 	syscall	# syscall 0x00070070 pthread_attr_init

6400ab70 <pthread_attr_destroy>:
6400ab70:	3c030007 	lui	v1,0x7
6400ab74:	34630071 	ori	v1,v1,0x71
6400ab78:	0000000c 	syscall	# syscall 0x00070071 pthread_attr_destroy

6400ab7c <pthread_attr_setinheritsched>:
6400ab7c:	3c030007 	lui	v1,0x7
6400ab80:	34630072 	ori	v1,v1,0x72
6400ab84:	0000000c 	syscall	# syscall 0x00070072 pthread_attr_setinheritsched

6400ab88 <pthread_attr_setdetachstate>:
6400ab88:	3c030007 	lui	v1,0x7
6400ab8c:	34630074 	ori	v1,v1,0x74
6400ab90:	0000000c 	syscall	# syscall 0x00070074 pthread_attr_setdetachstate

6400ab94 <pthread_attr_setscope>:
6400ab94:	3c030007 	lui	v1,0x7
6400ab98:	34630078 	ori	v1,v1,0x78
6400ab9c:	0000000c 	syscall	# syscall 0x00070078 pthread_attr_setscope

6400aba0 <pthread_attr_setschedparam>:
6400aba0:	3c030007 	lui	v1,0x7
6400aba4:	3463007c 	ori	v1,v1,0x7c
6400aba8:	0000000c 	syscall	# syscall 0x0007007c pthread_attr_setschedparam

6400abac <exit>:
6400abac:	3c030007 	lui	v1,0x7
6400abb0:	34630082 	ori	v1,v1,0x82
6400abb4:	0000000c 	syscall	# syscall 0x00070082 exit

6400abb8 <_kernel_change_thread_pid>:
6400abb8:	3c030007 	lui	v1,0x7
6400abbc:	3463000e 	ori	v1,v1,0xe
6400abc0:	0000000c 	syscall	# syscall 0x0007000e libc_sys_api_0e

6400abc4 <sleep>:
6400abc4:	3c030007 	lui	v1,0x7
6400abc8:	34630083 	ori	v1,v1,0x83
6400abcc:	0000000c 	syscall	# syscall 0x00070083 sleep

6400abd0 <mkdir>:
6400abd0:	3c030006 	lui	v1,0x6
6400abd4:	3463000f 	ori	v1,v1,0xf
6400abd8:	0000000c 	syscall	# syscall 0x0006000f mkdir

6400abdc <rmdir>:
6400abdc:	3c030006 	lui	v1,0x6
6400abe0:	34630010 	ori	v1,v1,0x10
6400abe4:	0000000c 	syscall	# syscall 0x00060010 rmdir

6400abe8 <close>:
6400abe8:	3c030006 	lui	v1,0x6
6400abec:	34630001 	ori	v1,v1,0x1
6400abf0:	0000000c 	syscall	# syscall 0x00060001 close

6400abf4 <stat>:
6400abf4:	3c030006 	lui	v1,0x6
6400abf8:	34630012 	ori	v1,v1,0x12
6400abfc:	0000000c 	syscall	# syscall 0x00060012 stat

6400ac00 <read>:
6400ac00:	3c030006 	lui	v1,0x6
6400ac04:	34630002 	ori	v1,v1,0x2
6400ac08:	0000000c 	syscall	# syscall 0x00060002 read

6400ac0c <write>:
6400ac0c:	3c030006 	lui	v1,0x6
6400ac10:	34630003 	ori	v1,v1,0x3
6400ac14:	0000000c 	syscall	# syscall 0x00060003 write

6400ac18 <opendir>:
6400ac18:	3c030006 	lui	v1,0x6
6400ac1c:	3463002a 	ori	v1,v1,0x2a
6400ac20:	0000000c 	syscall	# syscall 0x0006002a opendir

6400ac24 <readdir>:
6400ac24:	3c030006 	lui	v1,0x6
6400ac28:	3463002b 	ori	v1,v1,0x2b
6400ac2c:	0000000c 	syscall	# syscall 0x0006002b readdir

6400ac30 <closedir>:
6400ac30:	3c030006 	lui	v1,0x6
6400ac34:	34630030 	ori	v1,v1,0x30
6400ac38:	0000000c 	syscall	# syscall 0x00060030 closedir

6400ac3c <statfs>:
6400ac3c:	3c030006 	lui	v1,0x6
6400ac40:	34630033 	ori	v1,v1,0x33
6400ac44:	0000000c 	syscall	# syscall 0x00060033 statfs

6400ac48 <fcntl>:
6400ac48:	3c030006 	lui	v1,0x6
6400ac4c:	34630005 	ori	v1,v1,0x5
6400ac50:	0000000c 	syscall	# syscall 0x00060005 fcntl

6400ac54 <remove>:
6400ac54:	3c030006 	lui	v1,0x6
6400ac58:	34630007 	ori	v1,v1,0x7
6400ac5c:	0000000c 	syscall	# syscall 0x00060007 remove

6400ac60 <open>:
6400ac60:	3c030006 	lui	v1,0x6
6400ac64:	0000000c 	syscall	# syscall 0x00060000 open

6400ac68 <rename>:
6400ac68:	3c030006 	lui	v1,0x6
6400ac6c:	34630008 	ori	v1,v1,0x8
6400ac70:	0000000c 	syscall	# syscall 0x00060008 rename

6400ac74 <sprintf>:
6400ac74:	27bdffe8 	addiu	sp,sp,-24
6400ac78:	afa60020 	sw	a2,32(sp)
6400ac7c:	27a60020 	addiu	a2,sp,32
6400ac80:	afbf0010 	sw	ra,16(sp)
6400ac84:	afa70024 	sw	a3,36(sp)
6400ac88:	0d002bd7 	jal	6400af5c <vsprintf>
6400ac8c:	afa5001c 	sw	a1,28(sp)
6400ac90:	8fbf0010 	lw	ra,16(sp)
6400ac94:	03e00008 	jr	ra
6400ac98:	27bd0018 	addiu	sp,sp,24

6400ac9c <skip_atoi>:
6400ac9c:	8c870000 	lw	a3,0(a0)
6400aca0:	00804821 	move	t1,a0
6400aca4:	90e50000 	lbu	a1,0(a3)
6400aca8:	00004021 	move	t0,zero
6400acac:	24a4ffd0 	addiu	a0,a1,-48
6400acb0:	308300ff 	andi	v1,a0,0xff
6400acb4:	2c62000a 	sltiu	v0,v1,10
6400acb8:	1040000f 	beqz	v0,6400acf8 <skip_atoi+0x5c>
6400acbc:	00e03021 	move	a2,a3
6400acc0:	24c60001 	addiu	a2,a2,1
6400acc4:	ad260000 	sw	a2,0(t1)
6400acc8:	24e70001 	addiu	a3,a3,1
6400accc:	7c056c20 	seb	t5,a1
6400acd0:	90e50000 	lbu	a1,0(a3)
6400acd4:	0008c080 	sll	t8,t0,0x2
6400acd8:	03087821 	addu	t7,t8,t0
6400acdc:	24aeffd0 	addiu	t6,a1,-48
6400ace0:	31c800ff 	andi	t0,t6,0xff
6400ace4:	000f6040 	sll	t4,t7,0x1
6400ace8:	018d5821 	addu	t3,t4,t5
6400acec:	2d0a000a 	sltiu	t2,t0,10
6400acf0:	1540fff3 	bnez	t2,6400acc0 <skip_atoi+0x24>
6400acf4:	2568ffd0 	addiu	t0,t3,-48
6400acf8:	03e00008 	jr	ra
6400acfc:	01001021 	move	v0,t0

6400ad00 <number_signed>:
6400ad00:	27bdffb8 	addiu	sp,sp,-72
6400ad04:	8fab005c 	lw	t3,92(sp)
6400ad08:	3c026401 	lui	v0,0x6401
6400ad0c:	31630040 	andi	v1,t3,0x40
6400ad10:	00804021 	move	t0,a0
6400ad14:	244dd6e0 	addiu	t5,v0,-10528
6400ad18:	10600003 	beqz	v1,6400ad28 <number_signed+0x28>
6400ad1c:	8fb80058 	lw	t8,88(sp)
6400ad20:	3c046401 	lui	a0,0x6401
6400ad24:	248dd708 	addiu	t5,a0,-10488
6400ad28:	31690010 	andi	t1,t3,0x10
6400ad2c:	11200003 	beqz	t1,6400ad3c <number_signed+0x3c>
6400ad30:	24cefffe 	addiu	t6,a2,-2
6400ad34:	240afffe 	li	t2,-2
6400ad38:	016a5824 	and	t3,t3,t2
6400ad3c:	2dcc0023 	sltiu	t4,t6,35
6400ad40:	11800050 	beqz	t4,6400ae84 <number_signed+0x184>
6400ad44:	00001821 	move	v1,zero
6400ad48:	240f0020 	li	t7,32
6400ad4c:	31630001 	andi	v1,t3,0x1
6400ad50:	240c0030 	li	t4,48
6400ad54:	31790002 	andi	t9,t3,0x2
6400ad58:	01e3600a 	movz	t4,t7,v1
6400ad5c:	17200064 	bnez	t9,6400aef0 <number_signed+0x1f0>
6400ad60:	00007821 	move	t7,zero
6400ad64:	316e0020 	andi	t6,t3,0x20
6400ad68:	11c00007 	beqz	t6,6400ad88 <number_signed+0x88>
6400ad6c:	00005021 	move	t2,zero
6400ad70:	24090010 	li	t1,16
6400ad74:	10c9006e 	beq	a2,t1,6400af30 <number_signed+0x230>
6400ad78:	38d90008 	xori	t9,a2,0x8
6400ad7c:	2f2a0001 	sltiu	t2,t9,1
6400ad80:	00ea3823 	subu	a3,a3,t2
6400ad84:	00005021 	move	t2,zero
6400ad88:	14a00041 	bnez	a1,6400ae90 <number_signed+0x190>
6400ad8c:	03a04821 	move	t1,sp
6400ad90:	24050030 	li	a1,48
6400ad94:	240a0001 	li	t2,1
6400ad98:	a3a50000 	sb	a1,0(sp)
6400ad9c:	030a482a 	slt	t1,t8,t2
6400ada0:	01402021 	move	a0,t2
6400ada4:	0309200a 	movz	a0,t8,t1
6400ada8:	31780011 	andi	t8,t3,0x11
6400adac:	17000008 	bnez	t8,6400add0 <number_signed+0xd0>
6400adb0:	00e43823 	subu	a3,a3,a0
6400adb4:	18e00006 	blez	a3,6400add0 <number_signed+0xd0>
6400adb8:	00000000 	nop
6400adbc:	24020020 	li	v0,32
6400adc0:	24e7ffff 	addiu	a3,a3,-1
6400adc4:	a1020000 	sb	v0,0(t0)
6400adc8:	1ce0fffd 	bgtz	a3,6400adc0 <number_signed+0xc0>
6400adcc:	25080001 	addiu	t0,t0,1
6400add0:	11e00003 	beqz	t7,6400ade0 <number_signed+0xe0>
6400add4:	00000000 	nop
6400add8:	a10f0000 	sb	t7,0(t0)
6400addc:	25080001 	addiu	t0,t0,1
6400ade0:	51c00007 	beqzl	t6,6400ae00 <number_signed+0x100>
6400ade4:	316d0010 	andi	t5,t3,0x10
6400ade8:	240e0008 	li	t6,8
6400adec:	10ce004c 	beq	a2,t6,6400af20 <number_signed+0x220>
6400adf0:	240f0010 	li	t7,16
6400adf4:	10cf0054 	beq	a2,t7,6400af48 <number_signed+0x248>
6400adf8:	24030030 	li	v1,48
6400adfc:	316d0010 	andi	t5,t3,0x10
6400ae00:	15a00008 	bnez	t5,6400ae24 <number_signed+0x124>
6400ae04:	0144582a 	slt	t3,t2,a0
6400ae08:	10000003 	b	6400ae18 <number_signed+0x118>
6400ae0c:	00000000 	nop
6400ae10:	24e7ffff 	addiu	a3,a3,-1
6400ae14:	25080001 	addiu	t0,t0,1
6400ae18:	5ce0fffd 	bgtzl	a3,6400ae10 <number_signed+0x110>
6400ae1c:	a10c0000 	sb	t4,0(t0)
6400ae20:	0144582a 	slt	t3,t2,a0
6400ae24:	11600007 	beqz	t3,6400ae44 <number_signed+0x144>
6400ae28:	00000000 	nop
6400ae2c:	24030030 	li	v1,48
6400ae30:	2484ffff 	addiu	a0,a0,-1
6400ae34:	0144602a 	slt	t4,t2,a0
6400ae38:	a1030000 	sb	v1,0(t0)
6400ae3c:	1580fffc 	bnez	t4,6400ae30 <number_signed+0x130>
6400ae40:	25080001 	addiu	t0,t0,1
6400ae44:	19400008 	blez	t2,6400ae68 <number_signed+0x168>
6400ae48:	00000000 	nop
6400ae4c:	015d1821 	addu	v1,t2,sp
6400ae50:	2463ffff 	addiu	v1,v1,-1
6400ae54:	90640000 	lbu	a0,0(v1)
6400ae58:	254affff 	addiu	t2,t2,-1
6400ae5c:	a1040000 	sb	a0,0(t0)
6400ae60:	1d40fffb 	bgtz	t2,6400ae50 <number_signed+0x150>
6400ae64:	25080001 	addiu	t0,t0,1
6400ae68:	18e00005 	blez	a3,6400ae80 <number_signed+0x180>
6400ae6c:	24020020 	li	v0,32
6400ae70:	24e7ffff 	addiu	a3,a3,-1
6400ae74:	a1020000 	sb	v0,0(t0)
6400ae78:	1ce0fffd 	bgtz	a3,6400ae70 <number_signed+0x170>
6400ae7c:	25080001 	addiu	t0,t0,1
6400ae80:	01001821 	move	v1,t0
6400ae84:	00601021 	move	v0,v1
6400ae88:	03e00008 	jr	ra
6400ae8c:	27bd0048 	addiu	sp,sp,72
6400ae90:	00a6001a 	div	zero,a1,a2
6400ae94:	00c001f4 	teq	a2,zero,0x7
6400ae98:	254a0001 	addiu	t2,t2,1
6400ae9c:	0000c810 	mfhi	t9
6400aea0:	00002012 	mflo	a0
6400aea4:	032d1021 	addu	v0,t9,t5
6400aea8:	90430000 	lbu	v1,0(v0)
6400aeac:	00002812 	mflo	a1
6400aeb0:	a1230000 	sb	v1,0(t1)
6400aeb4:	1080ffb9 	beqz	a0,6400ad9c <number_signed+0x9c>
6400aeb8:	25290001 	addiu	t1,t1,1
6400aebc:	00a6001a 	div	zero,a1,a2
6400aec0:	00c001f4 	teq	a2,zero,0x7
6400aec4:	254a0001 	addiu	t2,t2,1
6400aec8:	0000c810 	mfhi	t9
6400aecc:	00002012 	mflo	a0
6400aed0:	032d1021 	addu	v0,t9,t5
6400aed4:	90430000 	lbu	v1,0(v0)
6400aed8:	00002812 	mflo	a1
6400aedc:	a1230000 	sb	v1,0(t1)
6400aee0:	1480ffeb 	bnez	a0,6400ae90 <number_signed+0x190>
6400aee4:	25290001 	addiu	t1,t1,1
6400aee8:	1000ffad 	b	6400ada0 <number_signed+0xa0>
6400aeec:	030a482a 	slt	t1,t8,t2
6400aef0:	04a00011 	bltz	a1,6400af38 <number_signed+0x238>
6400aef4:	31620004 	andi	v0,t3,0x4
6400aef8:	54400007 	bnezl	v0,6400af18 <number_signed+0x218>
6400aefc:	24e7ffff 	addiu	a3,a3,-1
6400af00:	31640008 	andi	a0,t3,0x8
6400af04:	1080ff98 	beqz	a0,6400ad68 <number_signed+0x68>
6400af08:	316e0020 	andi	t6,t3,0x20
6400af0c:	24e7ffff 	addiu	a3,a3,-1
6400af10:	1000ff95 	b	6400ad68 <number_signed+0x68>
6400af14:	240f0020 	li	t7,32
6400af18:	1000ff92 	b	6400ad64 <number_signed+0x64>
6400af1c:	240f002b 	li	t7,43
6400af20:	24060030 	li	a2,48
6400af24:	a1060000 	sb	a2,0(t0)
6400af28:	1000ffb4 	b	6400adfc <number_signed+0xfc>
6400af2c:	25080001 	addiu	t0,t0,1
6400af30:	1000ff94 	b	6400ad84 <number_signed+0x84>
6400af34:	24e7fffe 	addiu	a3,a3,-2
6400af38:	00052823 	negu	a1,a1
6400af3c:	24e7ffff 	addiu	a3,a3,-1
6400af40:	1000ff88 	b	6400ad64 <number_signed+0x64>
6400af44:	240f002d 	li	t7,45
6400af48:	a1030000 	sb	v1,0(t0)
6400af4c:	91a50021 	lbu	a1,33(t5)
6400af50:	a1050001 	sb	a1,1(t0)
6400af54:	1000ffa9 	b	6400adfc <number_signed+0xfc>
6400af58:	25080002 	addiu	t0,t0,2

6400af5c <vsprintf>:
6400af5c:	27bdff80 	addiu	sp,sp,-128
6400af60:	2ca20001 	sltiu	v0,a1,1
6400af64:	afb40070 	sw	s4,112(sp)
6400af68:	0080a021 	move	s4,a0
6400af6c:	2c840001 	sltiu	a0,a0,1
6400af70:	00821825 	or	v1,a0,v0
6400af74:	afb50074 	sw	s5,116(sp)
6400af78:	afb3006c 	sw	s3,108(sp)
6400af7c:	afbf0078 	sw	ra,120(sp)
6400af80:	afb20068 	sw	s2,104(sp)
6400af84:	afb10064 	sw	s1,100(sp)
6400af88:	afb00060 	sw	s0,96(sp)
6400af8c:	00a04021 	move	t0,a1
6400af90:	afa50084 	sw	a1,132(sp)
6400af94:	00c09821 	move	s3,a2
6400af98:	0000a821 	move	s5,zero
6400af9c:	14600013 	bnez	v1,6400afec <vsprintf+0x90>
6400afa0:	00001021 	move	v0,zero
6400afa4:	91040000 	lbu	a0,0(t0)
6400afa8:	7c041c20 	seb	v1,a0
6400afac:	1060000d 	beqz	v1,6400afe4 <vsprintf+0x88>
6400afb0:	02808021 	move	s0,s4
6400afb4:	24050025 	li	a1,37
6400afb8:	10650016 	beq	v1,a1,6400b014 <vsprintf+0xb8>
6400afbc:	00008821 	move	s1,zero
6400afc0:	a2040000 	sb	a0,0(s0)
6400afc4:	8fa80084 	lw	t0,132(sp)
6400afc8:	26100001 	addiu	s0,s0,1
6400afcc:	25080001 	addiu	t0,t0,1
6400afd0:	afa80084 	sw	t0,132(sp)
6400afd4:	91040000 	lbu	a0,0(t0)
6400afd8:	7c041c20 	seb	v1,a0
6400afdc:	1460fff6 	bnez	v1,6400afb8 <vsprintf+0x5c>
6400afe0:	24050025 	li	a1,37
6400afe4:	02141023 	subu	v0,s0,s4
6400afe8:	a2000000 	sb	zero,0(s0)
6400afec:	8fbf0078 	lw	ra,120(sp)
6400aff0:	8fb50074 	lw	s5,116(sp)
6400aff4:	8fb40070 	lw	s4,112(sp)
6400aff8:	8fb3006c 	lw	s3,108(sp)
6400affc:	8fb20068 	lw	s2,104(sp)
6400b000:	8fb10064 	lw	s1,100(sp)
6400b004:	8fb00060 	lw	s0,96(sp)
6400b008:	03e00008 	jr	ra
6400b00c:	27bd0080 	addiu	sp,sp,128
6400b010:	36310001 	ori	s1,s1,0x1
6400b014:	25080001 	addiu	t0,t0,1
6400b018:	afa80084 	sw	t0,132(sp)
6400b01c:	91070000 	lbu	a3,0(t0)
6400b020:	7c072420 	seb	a0,a3
6400b024:	388d002d 	xori	t5,a0,0x2d
6400b028:	388c002b 	xori	t4,a0,0x2b
6400b02c:	2daa0001 	sltiu	t2,t5,1
6400b030:	2d8b0001 	sltiu	t3,t4,1
6400b034:	014b4825 	or	t1,t2,t3
6400b038:	15200008 	bnez	t1,6400b05c <vsprintf+0x100>
6400b03c:	01003021 	move	a2,t0
6400b040:	240e0023 	li	t6,35
6400b044:	108e0005 	beq	a0,t6,6400b05c <vsprintf+0x100>
6400b048:	240f0030 	li	t7,48
6400b04c:	108f0003 	beq	a0,t7,6400b05c <vsprintf+0x100>
6400b050:	24120020 	li	s2,32
6400b054:	14920015 	bne	a0,s2,6400b0ac <vsprintf+0x150>
6400b058:	24eaffd0 	addiu	t2,a3,-48
6400b05c:	80c70000 	lb	a3,0(a2)
6400b060:	24e2ffe0 	addiu	v0,a3,-32
6400b064:	2c460011 	sltiu	a2,v0,17
6400b068:	50c0ffeb 	beqzl	a2,6400b018 <vsprintf+0xbc>
6400b06c:	25080001 	addiu	t0,t0,1
6400b070:	3c046401 	lui	a0,0x6401
6400b074:	0002f880 	sll	ra,v0,0x2
6400b078:	2483c458 	addiu	v1,a0,-15272
6400b07c:	03e3c821 	addu	t9,ra,v1
6400b080:	8f380000 	lw	t8,0(t9)
6400b084:	03000008 	jr	t8
6400b088:	00000000 	nop
6400b08c:	1000ffe1 	b	6400b014 <vsprintf+0xb8>
6400b090:	36310010 	ori	s1,s1,0x10
6400b094:	1000ffdf 	b	6400b014 <vsprintf+0xb8>
6400b098:	36310004 	ori	s1,s1,0x4
6400b09c:	1000ffdd 	b	6400b014 <vsprintf+0xb8>
6400b0a0:	36310020 	ori	s1,s1,0x20
6400b0a4:	1000ffdb 	b	6400b014 <vsprintf+0xb8>
6400b0a8:	36310008 	ori	s1,s1,0x8
6400b0ac:	314900ff 	andi	t1,t2,0xff
6400b0b0:	2d22000a 	sltiu	v0,t1,10
6400b0b4:	14400030 	bnez	v0,6400b178 <vsprintf+0x21c>
6400b0b8:	2412ffff 	li	s2,-1
6400b0bc:	240b002a 	li	t3,42
6400b0c0:	508b004b 	beql	a0,t3,6400b1f0 <vsprintf+0x294>
6400b0c4:	26730004 	addiu	s3,s3,4
6400b0c8:	91050000 	lbu	a1,0(t0)
6400b0cc:	240d002e 	li	t5,46
6400b0d0:	7c057420 	seb	t6,a1
6400b0d4:	11cd0031 	beq	t6,t5,6400b19c <vsprintf+0x240>
6400b0d8:	240cffff 	li	t4,-1
6400b0dc:	7c052420 	seb	a0,a1
6400b0e0:	38830068 	xori	v1,a0,0x68
6400b0e4:	3889006c 	xori	t1,a0,0x6c
6400b0e8:	2c7f0001 	sltiu	ra,v1,1
6400b0ec:	2d220001 	sltiu	v0,t1,1
6400b0f0:	03e2c825 	or	t9,ra,v0
6400b0f4:	17200010 	bnez	t9,6400b138 <vsprintf+0x1dc>
6400b0f8:	2407ffff 	li	a3,-1
6400b0fc:	240a0071 	li	t2,113
6400b100:	108a000d 	beq	a0,t2,6400b138 <vsprintf+0x1dc>
6400b104:	2482ffdb 	addiu	v0,a0,-37
6400b108:	2c450054 	sltiu	a1,v0,84
6400b10c:	14a00013 	bnez	a1,6400b15c <vsprintf+0x200>
6400b110:	2406000a 	li	a2,10
6400b114:	240a0025 	li	t2,37
6400b118:	a20a0000 	sb	t2,0(s0)
6400b11c:	8fa30084 	lw	v1,132(sp)
6400b120:	26100001 	addiu	s0,s0,1
6400b124:	90640000 	lbu	a0,0(v1)
6400b128:	1080ffa8 	beqz	a0,6400afcc <vsprintf+0x70>
6400b12c:	2468ffff 	addiu	t0,v1,-1
6400b130:	1000ffa4 	b	6400afc4 <vsprintf+0x68>
6400b134:	a2040000 	sb	a0,0(s0)
6400b138:	25080001 	addiu	t0,t0,1
6400b13c:	afa80084 	sw	t0,132(sp)
6400b140:	91050000 	lbu	a1,0(t0)
6400b144:	00803821 	move	a3,a0
6400b148:	7c052420 	seb	a0,a1
6400b14c:	2482ffdb 	addiu	v0,a0,-37
6400b150:	2c450054 	sltiu	a1,v0,84
6400b154:	10a0ffef 	beqz	a1,6400b114 <vsprintf+0x1b8>
6400b158:	2406000a 	li	a2,10
6400b15c:	3c186401 	lui	t8,0x6401
6400b160:	00027080 	sll	t6,v0,0x2
6400b164:	270fc49c 	addiu	t7,t8,-15204
6400b168:	01cf6821 	addu	t5,t6,t7
6400b16c:	8dab0000 	lw	t3,0(t5)
6400b170:	01600008 	jr	t3
6400b174:	00000000 	nop
6400b178:	0d002b27 	jal	6400ac9c <skip_atoi>
6400b17c:	27a40084 	addiu	a0,sp,132
6400b180:	8fa80084 	lw	t0,132(sp)
6400b184:	240d002e 	li	t5,46
6400b188:	91050000 	lbu	a1,0(t0)
6400b18c:	00409021 	move	s2,v0
6400b190:	7c057420 	seb	t6,a1
6400b194:	15cdffd1 	bne	t6,t5,6400b0dc <vsprintf+0x180>
6400b198:	240cffff 	li	t4,-1
6400b19c:	25080001 	addiu	t0,t0,1
6400b1a0:	afa80084 	sw	t0,132(sp)
6400b1a4:	91030000 	lbu	v1,0(t0)
6400b1a8:	2466ffd0 	addiu	a2,v1,-48
6400b1ac:	30cf00ff 	andi	t7,a2,0xff
6400b1b0:	2dec000a 	sltiu	t4,t7,10
6400b1b4:	15800015 	bnez	t4,6400b20c <vsprintf+0x2b0>
6400b1b8:	7c03c420 	seb	t8,v1
6400b1bc:	2407002a 	li	a3,42
6400b1c0:	53070004 	beql	t8,a3,6400b1d4 <vsprintf+0x278>
6400b1c4:	26730004 	addiu	s3,s3,4
6400b1c8:	91050000 	lbu	a1,0(t0)
6400b1cc:	1000ffc3 	b	6400b0dc <vsprintf+0x180>
6400b1d0:	00006021 	move	t4,zero
6400b1d4:	25080001 	addiu	t0,t0,1
6400b1d8:	8e6cfffc 	lw	t4,-4(s3)
6400b1dc:	afa80084 	sw	t0,132(sp)
6400b1e0:	0580fffa 	bltz	t4,6400b1cc <vsprintf+0x270>
6400b1e4:	91050000 	lbu	a1,0(t0)
6400b1e8:	1000ffbd 	b	6400b0e0 <vsprintf+0x184>
6400b1ec:	7c052420 	seb	a0,a1
6400b1f0:	8e72fffc 	lw	s2,-4(s3)
6400b1f4:	25080001 	addiu	t0,t0,1
6400b1f8:	0641ffb3 	bgez	s2,6400b0c8 <vsprintf+0x16c>
6400b1fc:	afa80084 	sw	t0,132(sp)
6400b200:	00129023 	negu	s2,s2
6400b204:	1000ffb0 	b	6400b0c8 <vsprintf+0x16c>
6400b208:	36310010 	ori	s1,s1,0x10
6400b20c:	0d002b27 	jal	6400ac9c <skip_atoi>
6400b210:	27a40084 	addiu	a0,sp,132
6400b214:	8fa80084 	lw	t0,132(sp)
6400b218:	1000fff1 	b	6400b1e0 <vsprintf+0x284>
6400b21c:	00406021 	move	t4,v0
6400b220:	36310040 	ori	s1,s1,0x40
6400b224:	24060010 	li	a2,16
6400b228:	2405006c 	li	a1,108
6400b22c:	10e50003 	beq	a3,a1,6400b23c <vsprintf+0x2e0>
6400b230:	24040068 	li	a0,104
6400b234:	10e400fb 	beq	a3,a0,6400b624 <vsprintf+0x6c8>
6400b238:	32220002 	andi	v0,s1,0x2
6400b23c:	32220002 	andi	v0,s1,0x2
6400b240:	104000f6 	beqz	v0,6400b61c <vsprintf+0x6c0>
6400b244:	26730004 	addiu	s3,s3,4
6400b248:	8e65fffc 	lw	a1,-4(s3)
6400b24c:	144000f9 	bnez	v0,6400b634 <vsprintf+0x6d8>
6400b250:	02002021 	move	a0,s0
6400b254:	02002821 	move	a1,s0
6400b258:	322e0040 	andi	t6,s1,0x40
6400b25c:	3c106401 	lui	s0,0x6401
6400b260:	260dd6e0 	addiu	t5,s0,-10528
6400b264:	02205821 	move	t3,s1
6400b268:	02403821 	move	a3,s2
6400b26c:	02a05021 	move	t2,s5
6400b270:	11c00003 	beqz	t6,6400b280 <vsprintf+0x324>
6400b274:	01808021 	move	s0,t4
6400b278:	3c0f6401 	lui	t7,0x6401
6400b27c:	25edd708 	addiu	t5,t7,-10488
6400b280:	31780010 	andi	t8,t3,0x10
6400b284:	13000003 	beqz	t8,6400b294 <vsprintf+0x338>
6400b288:	24dffffe 	addiu	ra,a2,-2
6400b28c:	2411fffe 	li	s1,-2
6400b290:	01715824 	and	t3,t3,s1
6400b294:	2ff90023 	sltiu	t9,ra,35
6400b298:	13200057 	beqz	t9,6400b3f8 <vsprintf+0x49c>
6400b29c:	00002021 	move	a0,zero
6400b2a0:	31620001 	andi	v0,t3,0x1
6400b2a4:	240e0030 	li	t6,48
6400b2a8:	24120020 	li	s2,32
6400b2ac:	31680002 	andi	t0,t3,0x2
6400b2b0:	0242700a 	movz	t6,s2,v0
6400b2b4:	11000006 	beqz	t0,6400b2d0 <vsprintf+0x374>
6400b2b8:	00008821 	move	s1,zero
6400b2bc:	31690004 	andi	t1,t3,0x4
6400b2c0:	112000e4 	beqz	t1,6400b654 <vsprintf+0x6f8>
6400b2c4:	31630008 	andi	v1,t3,0x8
6400b2c8:	24e7ffff 	addiu	a3,a3,-1
6400b2cc:	2411002b 	li	s1,43
6400b2d0:	316f0020 	andi	t7,t3,0x20
6400b2d4:	11e00007 	beqz	t7,6400b2f4 <vsprintf+0x398>
6400b2d8:	00004821 	move	t1,zero
6400b2dc:	24040010 	li	a0,16
6400b2e0:	10c400e1 	beq	a2,a0,6400b668 <vsprintf+0x70c>
6400b2e4:	38d90008 	xori	t9,a2,0x8
6400b2e8:	2f380001 	sltiu	t8,t9,1
6400b2ec:	00f83823 	subu	a3,a3,t8
6400b2f0:	00004821 	move	t1,zero
6400b2f4:	16a00044 	bnez	s5,6400b408 <vsprintf+0x4ac>
6400b2f8:	27a80018 	addiu	t0,sp,24
6400b2fc:	240a0030 	li	t2,48
6400b300:	24090001 	li	t1,1
6400b304:	a3aa0018 	sb	t2,24(sp)
6400b308:	0189402a 	slt	t0,t4,t1
6400b30c:	01202021 	move	a0,t1
6400b310:	0208200a 	movz	a0,s0,t0
6400b314:	316c0011 	andi	t4,t3,0x11
6400b318:	15800008 	bnez	t4,6400b33c <vsprintf+0x3e0>
6400b31c:	00e43823 	subu	a3,a3,a0
6400b320:	18e00006 	blez	a3,6400b33c <vsprintf+0x3e0>
6400b324:	00000000 	nop
6400b328:	24020020 	li	v0,32
6400b32c:	24e7ffff 	addiu	a3,a3,-1
6400b330:	a0a20000 	sb	v0,0(a1)
6400b334:	1ce0fffd 	bgtz	a3,6400b32c <vsprintf+0x3d0>
6400b338:	24a50001 	addiu	a1,a1,1
6400b33c:	12200003 	beqz	s1,6400b34c <vsprintf+0x3f0>
6400b340:	00000000 	nop
6400b344:	a0b10000 	sb	s1,0(a1)
6400b348:	24a50001 	addiu	a1,a1,1
6400b34c:	11e00007 	beqz	t7,6400b36c <vsprintf+0x410>
6400b350:	31780010 	andi	t8,t3,0x10
6400b354:	24100008 	li	s0,8
6400b358:	10d000c5 	beq	a2,s0,6400b670 <vsprintf+0x714>
6400b35c:	240f0010 	li	t7,16
6400b360:	10cf00c9 	beq	a2,t7,6400b688 <vsprintf+0x72c>
6400b364:	24110030 	li	s1,48
6400b368:	31780010 	andi	t8,t3,0x10
6400b36c:	17000008 	bnez	t8,6400b390 <vsprintf+0x434>
6400b370:	0124582a 	slt	t3,t1,a0
6400b374:	10000003 	b	6400b384 <vsprintf+0x428>
6400b378:	00000000 	nop
6400b37c:	24e7ffff 	addiu	a3,a3,-1
6400b380:	24a50001 	addiu	a1,a1,1
6400b384:	5ce0fffd 	bgtzl	a3,6400b37c <vsprintf+0x420>
6400b388:	a0ae0000 	sb	t6,0(a1)
6400b38c:	0124582a 	slt	t3,t1,a0
6400b390:	11600007 	beqz	t3,6400b3b0 <vsprintf+0x454>
6400b394:	00000000 	nop
6400b398:	24030030 	li	v1,48
6400b39c:	2484ffff 	addiu	a0,a0,-1
6400b3a0:	0124702a 	slt	t6,t1,a0
6400b3a4:	a0a30000 	sb	v1,0(a1)
6400b3a8:	15c0fffc 	bnez	t6,6400b39c <vsprintf+0x440>
6400b3ac:	24a50001 	addiu	a1,a1,1
6400b3b0:	19200008 	blez	t1,6400b3d4 <vsprintf+0x478>
6400b3b4:	27a40018 	addiu	a0,sp,24
6400b3b8:	01241821 	addu	v1,t1,a0
6400b3bc:	2463ffff 	addiu	v1,v1,-1
6400b3c0:	90790000 	lbu	t9,0(v1)
6400b3c4:	2529ffff 	addiu	t1,t1,-1
6400b3c8:	a0b90000 	sb	t9,0(a1)
6400b3cc:	1d20fffb 	bgtz	t1,6400b3bc <vsprintf+0x460>
6400b3d0:	24a50001 	addiu	a1,a1,1
6400b3d4:	18e00007 	blez	a3,6400b3f4 <vsprintf+0x498>
6400b3d8:	8fa80084 	lw	t0,132(sp)
6400b3dc:	24020020 	li	v0,32
6400b3e0:	24e7ffff 	addiu	a3,a3,-1
6400b3e4:	a0a20000 	sb	v0,0(a1)
6400b3e8:	1ce0fffd 	bgtz	a3,6400b3e0 <vsprintf+0x484>
6400b3ec:	24a50001 	addiu	a1,a1,1
6400b3f0:	8fa80084 	lw	t0,132(sp)
6400b3f4:	00a02021 	move	a0,a1
6400b3f8:	25080001 	addiu	t0,t0,1
6400b3fc:	00808021 	move	s0,a0
6400b400:	1000fef4 	b	6400afd4 <vsprintf+0x78>
6400b404:	afa80084 	sw	t0,132(sp)
6400b408:	0146001b 	divu	zero,t2,a2
6400b40c:	00c001f4 	teq	a2,zero,0x7
6400b410:	25290001 	addiu	t1,t1,1
6400b414:	00001810 	mfhi	v1
6400b418:	0000f812 	mflo	ra
6400b41c:	006d1021 	addu	v0,v1,t5
6400b420:	90520000 	lbu	s2,0(v0)
6400b424:	00005012 	mflo	t2
6400b428:	a1120000 	sb	s2,0(t0)
6400b42c:	13e0ffb6 	beqz	ra,6400b308 <vsprintf+0x3ac>
6400b430:	25080001 	addiu	t0,t0,1
6400b434:	0146001b 	divu	zero,t2,a2
6400b438:	00c001f4 	teq	a2,zero,0x7
6400b43c:	25290001 	addiu	t1,t1,1
6400b440:	00001810 	mfhi	v1
6400b444:	0000f812 	mflo	ra
6400b448:	006d1021 	addu	v0,v1,t5
6400b44c:	90520000 	lbu	s2,0(v0)
6400b450:	00005012 	mflo	t2
6400b454:	a1120000 	sb	s2,0(t0)
6400b458:	17e0ffeb 	bnez	ra,6400b408 <vsprintf+0x4ac>
6400b45c:	25080001 	addiu	t0,t0,1
6400b460:	1000ffaa 	b	6400b30c <vsprintf+0x3b0>
6400b464:	0189402a 	slt	t0,t4,t1
6400b468:	26730004 	addiu	s3,s3,4
6400b46c:	8e64fffc 	lw	a0,-4(s3)
6400b470:	10800083 	beqz	a0,6400b680 <vsprintf+0x724>
6400b474:	3c066401 	lui	a2,0x6401
6400b478:	01802821 	move	a1,t4
6400b47c:	1180000a 	beqz	t4,6400b4a8 <vsprintf+0x54c>
6400b480:	00801821 	move	v1,a0
6400b484:	80820000 	lb	v0,0(a0)
6400b488:	10400008 	beqz	v0,6400b4ac <vsprintf+0x550>
6400b48c:	00643023 	subu	a2,v1,a0
6400b490:	24a5ffff 	addiu	a1,a1,-1
6400b494:	10a00004 	beqz	a1,6400b4a8 <vsprintf+0x54c>
6400b498:	24630001 	addiu	v1,v1,1
6400b49c:	80620000 	lb	v0,0(v1)
6400b4a0:	1440fffc 	bnez	v0,6400b494 <vsprintf+0x538>
6400b4a4:	24a5ffff 	addiu	a1,a1,-1
6400b4a8:	00643023 	subu	a2,v1,a0
6400b4ac:	322c0010 	andi	t4,s1,0x10
6400b4b0:	15800009 	bnez	t4,6400b4d8 <vsprintf+0x57c>
6400b4b4:	00d2282a 	slt	a1,a2,s2
6400b4b8:	10a00007 	beqz	a1,6400b4d8 <vsprintf+0x57c>
6400b4bc:	00000000 	nop
6400b4c0:	24020020 	li	v0,32
6400b4c4:	2652ffff 	addiu	s2,s2,-1
6400b4c8:	00d2282a 	slt	a1,a2,s2
6400b4cc:	a2020000 	sb	v0,0(s0)
6400b4d0:	14a0fffc 	bnez	a1,6400b4c4 <vsprintf+0x568>
6400b4d4:	26100001 	addiu	s0,s0,1
6400b4d8:	18c00007 	blez	a2,6400b4f8 <vsprintf+0x59c>
6400b4dc:	00c01821 	move	v1,a2
6400b4e0:	90870000 	lbu	a3,0(a0)
6400b4e4:	2463ffff 	addiu	v1,v1,-1
6400b4e8:	a2070000 	sb	a3,0(s0)
6400b4ec:	24840001 	addiu	a0,a0,1
6400b4f0:	1460fffb 	bnez	v1,6400b4e0 <vsprintf+0x584>
6400b4f4:	26100001 	addiu	s0,s0,1
6400b4f8:	10a00006 	beqz	a1,6400b514 <vsprintf+0x5b8>
6400b4fc:	24030020 	li	v1,32
6400b500:	2652ffff 	addiu	s2,s2,-1
6400b504:	00d2c82a 	slt	t9,a2,s2
6400b508:	a2030000 	sb	v1,0(s0)
6400b50c:	1720fffc 	bnez	t9,6400b500 <vsprintf+0x5a4>
6400b510:	26100001 	addiu	s0,s0,1
6400b514:	8fa80084 	lw	t0,132(sp)
6400b518:	25080001 	addiu	t0,t0,1
6400b51c:	1000fead 	b	6400afd4 <vsprintf+0x78>
6400b520:	afa80084 	sw	t0,132(sp)
6400b524:	241fffff 	li	ra,-1
6400b528:	125f0035 	beq	s2,ra,6400b600 <vsprintf+0x6a4>
6400b52c:	26730004 	addiu	s3,s3,4
6400b530:	8e65fffc 	lw	a1,-4(s3)
6400b534:	02002021 	move	a0,s0
6400b538:	02403821 	move	a3,s2
6400b53c:	24060010 	li	a2,16
6400b540:	afac0010 	sw	t4,16(sp)
6400b544:	0d002b40 	jal	6400ad00 <number_signed>
6400b548:	afb10014 	sw	s1,20(sp)
6400b54c:	00408021 	move	s0,v0
6400b550:	1000fff1 	b	6400b518 <vsprintf+0x5bc>
6400b554:	8fa80084 	lw	t0,132(sp)
6400b558:	1000ff33 	b	6400b228 <vsprintf+0x2cc>
6400b55c:	24060008 	li	a2,8
6400b560:	26730004 	addiu	s3,s3,4
6400b564:	8e72fffc 	lw	s2,-4(s3)
6400b568:	02141023 	subu	v0,s0,s4
6400b56c:	25080001 	addiu	t0,t0,1
6400b570:	ae420000 	sw	v0,0(s2)
6400b574:	1000fe97 	b	6400afd4 <vsprintf+0x78>
6400b578:	afa80084 	sw	t0,132(sp)
6400b57c:	1000ff2a 	b	6400b228 <vsprintf+0x2cc>
6400b580:	36310080 	ori	s1,s1,0x80
6400b584:	1000ff28 	b	6400b228 <vsprintf+0x2cc>
6400b588:	36310002 	ori	s1,s1,0x2
6400b58c:	32280010 	andi	t0,s1,0x10
6400b590:	5500000a 	bnezl	t0,6400b5bc <vsprintf+0x660>
6400b594:	26730004 	addiu	s3,s3,4
6400b598:	2652ffff 	addiu	s2,s2,-1
6400b59c:	5a400007 	blezl	s2,6400b5bc <vsprintf+0x660>
6400b5a0:	26730004 	addiu	s3,s3,4
6400b5a4:	24020020 	li	v0,32
6400b5a8:	2652ffff 	addiu	s2,s2,-1
6400b5ac:	a2020000 	sb	v0,0(s0)
6400b5b0:	1e40fffd 	bgtz	s2,6400b5a8 <vsprintf+0x64c>
6400b5b4:	26100001 	addiu	s0,s0,1
6400b5b8:	26730004 	addiu	s3,s3,4
6400b5bc:	8e71fffc 	lw	s1,-4(s3)
6400b5c0:	2647ffff 	addiu	a3,s2,-1
6400b5c4:	a2110000 	sb	s1,0(s0)
6400b5c8:	18e0ffd2 	blez	a3,6400b514 <vsprintf+0x5b8>
6400b5cc:	26100001 	addiu	s0,s0,1
6400b5d0:	24020020 	li	v0,32
6400b5d4:	24e7ffff 	addiu	a3,a3,-1
6400b5d8:	a2020000 	sb	v0,0(s0)
6400b5dc:	1ce0fffd 	bgtz	a3,6400b5d4 <vsprintf+0x678>
6400b5e0:	26100001 	addiu	s0,s0,1
6400b5e4:	1000ffcc 	b	6400b518 <vsprintf+0x5bc>
6400b5e8:	8fa80084 	lw	t0,132(sp)
6400b5ec:	24090025 	li	t1,37
6400b5f0:	a2090000 	sb	t1,0(s0)
6400b5f4:	8fa80084 	lw	t0,132(sp)
6400b5f8:	1000fe74 	b	6400afcc <vsprintf+0x70>
6400b5fc:	26100001 	addiu	s0,s0,1
6400b600:	24120008 	li	s2,8
6400b604:	8e65fffc 	lw	a1,-4(s3)
6400b608:	36310001 	ori	s1,s1,0x1
6400b60c:	02002021 	move	a0,s0
6400b610:	02403821 	move	a3,s2
6400b614:	1000ffca 	b	6400b540 <vsprintf+0x5e4>
6400b618:	24060010 	li	a2,16
6400b61c:	1000ff0d 	b	6400b254 <vsprintf+0x2f8>
6400b620:	8e75fffc 	lw	s5,-4(s3)
6400b624:	10400009 	beqz	v0,6400b64c <vsprintf+0x6f0>
6400b628:	26730004 	addiu	s3,s3,4
6400b62c:	1000ff07 	b	6400b24c <vsprintf+0x2f0>
6400b630:	8665fffc 	lh	a1,-4(s3)
6400b634:	02403821 	move	a3,s2
6400b638:	afac0010 	sw	t4,16(sp)
6400b63c:	0d002b40 	jal	6400ad00 <number_signed>
6400b640:	afb10014 	sw	s1,20(sp)
6400b644:	1000ffc2 	b	6400b550 <vsprintf+0x5f4>
6400b648:	00408021 	move	s0,v0
6400b64c:	1000ff01 	b	6400b254 <vsprintf+0x2f8>
6400b650:	9675fffc 	lhu	s5,-4(s3)
6400b654:	1060ff1f 	beqz	v1,6400b2d4 <vsprintf+0x378>
6400b658:	316f0020 	andi	t7,t3,0x20
6400b65c:	24e7ffff 	addiu	a3,a3,-1
6400b660:	1000ff1c 	b	6400b2d4 <vsprintf+0x378>
6400b664:	24110020 	li	s1,32
6400b668:	1000ff21 	b	6400b2f0 <vsprintf+0x394>
6400b66c:	24e7fffe 	addiu	a3,a3,-2
6400b670:	240d0030 	li	t5,48
6400b674:	a0ad0000 	sb	t5,0(a1)
6400b678:	1000ff3b 	b	6400b368 <vsprintf+0x40c>
6400b67c:	24a50001 	addiu	a1,a1,1
6400b680:	1000ff7d 	b	6400b478 <vsprintf+0x51c>
6400b684:	24c4d730 	addiu	a0,a2,-10448
6400b688:	a0b10000 	sb	s1,0(a1)
6400b68c:	91a60021 	lbu	a2,33(t5)
6400b690:	a0a60001 	sb	a2,1(a1)
6400b694:	1000ff34 	b	6400b368 <vsprintf+0x40c>
6400b698:	24a50002 	addiu	a1,a1,2

6400b69c <strcat>:
6400b69c:	2c870001 	sltiu	a3,a0,1
6400b6a0:	2ca30001 	sltiu	v1,a1,1
6400b6a4:	00e31025 	or	v0,a3,v1
6400b6a8:	1440000d 	bnez	v0,6400b6e0 <strcat+0x44>
6400b6ac:	00803021 	move	a2,a0
6400b6b0:	10000002 	b	6400b6bc <strcat+0x20>
6400b6b4:	80820000 	lb	v0,0(a0)
6400b6b8:	80820000 	lb	v0,0(a0)
6400b6bc:	5440fffe 	bnezl	v0,6400b6b8 <strcat+0x1c>
6400b6c0:	24840001 	addiu	a0,a0,1
6400b6c4:	10000004 	b	6400b6d8 <strcat+0x3c>
6400b6c8:	90a20000 	lbu	v0,0(a1)
6400b6cc:	24a50001 	addiu	a1,a1,1
6400b6d0:	90a20000 	lbu	v0,0(a1)
6400b6d4:	24840001 	addiu	a0,a0,1
6400b6d8:	1440fffc 	bnez	v0,6400b6cc <strcat+0x30>
6400b6dc:	a0820000 	sb	v0,0(a0)
6400b6e0:	03e00008 	jr	ra
6400b6e4:	00c01021 	move	v0,a2

6400b6e8 <strcmp>:
6400b6e8:	90820000 	lbu	v0,0(a0)
6400b6ec:	90a30000 	lbu	v1,0(a1)
6400b6f0:	24840001 	addiu	a0,a0,1
6400b6f4:	10400005 	beqz	v0,6400b70c <strcmp+0x24>
6400b6f8:	24a50001 	addiu	a1,a1,1
6400b6fc:	5043fffb 	beql	v0,v1,6400b6ec <strcmp+0x4>
6400b700:	90820000 	lbu	v0,0(a0)
6400b704:	03e00008 	jr	ra
6400b708:	00431023 	subu	v0,v0,v1
6400b70c:	03e00008 	jr	ra
6400b710:	00031023 	negu	v0,v1

6400b714 <strcpy>:
6400b714:	90a20000 	lbu	v0,0(a1)
6400b718:	00801821 	move	v1,a0
6400b71c:	10000004 	b	6400b730 <strcpy+0x1c>
6400b720:	a0820000 	sb	v0,0(a0)
6400b724:	90a20000 	lbu	v0,0(a1)
6400b728:	24840001 	addiu	a0,a0,1
6400b72c:	a0820000 	sb	v0,0(a0)
6400b730:	5440fffc 	bnezl	v0,6400b724 <strcpy+0x10>
6400b734:	24a50001 	addiu	a1,a1,1
6400b738:	03e00008 	jr	ra
6400b73c:	00601021 	move	v0,v1

6400b740 <strdup>:
6400b740:	27bdffe0 	addiu	sp,sp,-32
6400b744:	afbf001c 	sw	ra,28(sp)
6400b748:	afb20018 	sw	s2,24(sp)
6400b74c:	afb10014 	sw	s1,20(sp)
6400b750:	afb00010 	sw	s0,16(sp)
6400b754:	0d002e19 	jal	6400b864 <strlen>
6400b758:	00808821 	move	s1,a0
6400b75c:	24500001 	addiu	s0,v0,1
6400b760:	0d002fbc 	jal	6400bef0 <malloc>
6400b764:	02002021 	move	a0,s0
6400b768:	00409021 	move	s2,v0
6400b76c:	00402021 	move	a0,v0
6400b770:	02202821 	move	a1,s1
6400b774:	02003021 	move	a2,s0
6400b778:	12400004 	beqz	s2,6400b78c <strdup+0x4c>
6400b77c:	00001021 	move	v0,zero
6400b780:	0d002ea8 	jal	6400baa0 <memcpy>
6400b784:	00000000 	nop
6400b788:	02401021 	move	v0,s2
6400b78c:	8fbf001c 	lw	ra,28(sp)
6400b790:	8fb20018 	lw	s2,24(sp)
6400b794:	8fb10014 	lw	s1,20(sp)
6400b798:	8fb00010 	lw	s0,16(sp)
6400b79c:	03e00008 	jr	ra
6400b7a0:	27bd0020 	addiu	sp,sp,32

6400b7a4 <strlcat>:
6400b7a4:	27bdffe8 	addiu	sp,sp,-24
6400b7a8:	00805021 	move	t2,a0
6400b7ac:	afbf0014 	sw	ra,20(sp)
6400b7b0:	afb00010 	sw	s0,16(sp)
6400b7b4:	00a02021 	move	a0,a1
6400b7b8:	01403821 	move	a3,t2
6400b7bc:	00a04021 	move	t0,a1
6400b7c0:	10c0000b 	beqz	a2,6400b7f0 <strlcat+0x4c>
6400b7c4:	24c3ffff 	addiu	v1,a2,-1
6400b7c8:	81420000 	lb	v0,0(t2)
6400b7cc:	10400009 	beqz	v0,6400b7f4 <strlcat+0x50>
6400b7d0:	00ea8023 	subu	s0,a3,t2
6400b7d4:	2409ffff 	li	t1,-1
6400b7d8:	2463ffff 	addiu	v1,v1,-1
6400b7dc:	10690004 	beq	v1,t1,6400b7f0 <strlcat+0x4c>
6400b7e0:	24e70001 	addiu	a3,a3,1
6400b7e4:	80e50000 	lb	a1,0(a3)
6400b7e8:	54a0fffc 	bnezl	a1,6400b7dc <strlcat+0x38>
6400b7ec:	2463ffff 	addiu	v1,v1,-1
6400b7f0:	00ea8023 	subu	s0,a3,t2
6400b7f4:	00d03023 	subu	a2,a2,s0
6400b7f8:	54c00008 	bnezl	a2,6400b81c <strlcat+0x78>
6400b7fc:	90820000 	lbu	v0,0(a0)
6400b800:	0d002e19 	jal	6400b864 <strlen>
6400b804:	00000000 	nop
6400b808:	00501021 	addu	v0,v0,s0
6400b80c:	8fbf0014 	lw	ra,20(sp)
6400b810:	8fb00010 	lw	s0,16(sp)
6400b814:	03e00008 	jr	ra
6400b818:	27bd0018 	addiu	sp,sp,24
6400b81c:	5040000b 	beqzl	v0,6400b84c <strlcat+0xa8>
6400b820:	01041023 	subu	v0,t0,a0
6400b824:	24030001 	li	v1,1
6400b828:	10c30004 	beq	a2,v1,6400b83c <strlcat+0x98>
6400b82c:	25080001 	addiu	t0,t0,1
6400b830:	a0e20000 	sb	v0,0(a3)
6400b834:	24c6ffff 	addiu	a2,a2,-1
6400b838:	24e70001 	addiu	a3,a3,1
6400b83c:	91020000 	lbu	v0,0(t0)
6400b840:	1440fff9 	bnez	v0,6400b828 <strlcat+0x84>
6400b844:	00000000 	nop
6400b848:	01041023 	subu	v0,t0,a0
6400b84c:	00501021 	addu	v0,v0,s0
6400b850:	8fbf0014 	lw	ra,20(sp)
6400b854:	8fb00010 	lw	s0,16(sp)
6400b858:	27bd0018 	addiu	sp,sp,24
6400b85c:	03e00008 	jr	ra
6400b860:	a0e00000 	sb	zero,0(a3)

6400b864 <strlen>:
6400b864:	80820000 	lb	v0,0(a0)
6400b868:	10000002 	b	6400b874 <strlen+0x10>
6400b86c:	00801821 	move	v1,a0
6400b870:	80620000 	lb	v0,0(v1)
6400b874:	5440fffe 	bnezl	v0,6400b870 <strlen+0xc>
6400b878:	24630001 	addiu	v1,v1,1
6400b87c:	03e00008 	jr	ra
6400b880:	00641023 	subu	v0,v1,a0

6400b884 <strncat>:
6400b884:	2c880001 	sltiu	t0,a0,1
6400b888:	2ca30001 	sltiu	v1,a1,1
6400b88c:	01031025 	or	v0,t0,v1
6400b890:	14400012 	bnez	v0,6400b8dc <strncat+0x58>
6400b894:	00803821 	move	a3,a0
6400b898:	10c00010 	beqz	a2,6400b8dc <strncat+0x58>
6400b89c:	00000000 	nop
6400b8a0:	10000002 	b	6400b8ac <strncat+0x28>
6400b8a4:	80820000 	lb	v0,0(a0)
6400b8a8:	80820000 	lb	v0,0(a0)
6400b8ac:	5440fffe 	bnezl	v0,6400b8a8 <strncat+0x24>
6400b8b0:	24840001 	addiu	a0,a0,1
6400b8b4:	90a20000 	lbu	v0,0(a1)
6400b8b8:	a0820000 	sb	v0,0(a0)
6400b8bc:	10400007 	beqz	v0,6400b8dc <strncat+0x58>
6400b8c0:	24840001 	addiu	a0,a0,1
6400b8c4:	24a50001 	addiu	a1,a1,1
6400b8c8:	90a20000 	lbu	v0,0(a1)
6400b8cc:	24c6ffff 	addiu	a2,a2,-1
6400b8d0:	14c0fffa 	bnez	a2,6400b8bc <strncat+0x38>
6400b8d4:	a0820000 	sb	v0,0(a0)
6400b8d8:	a0800000 	sb	zero,0(a0)
6400b8dc:	03e00008 	jr	ra
6400b8e0:	00e01021 	move	v0,a3

6400b8e4 <strncmp>:
6400b8e4:	00003821 	move	a3,zero
6400b8e8:	00004021 	move	t0,zero
6400b8ec:	10c0000c 	beqz	a2,6400b920 <strncmp+0x3c>
6400b8f0:	24c6ffff 	addiu	a2,a2,-1
6400b8f4:	90870000 	lbu	a3,0(a0)
6400b8f8:	90a80000 	lbu	t0,0(a1)
6400b8fc:	2ce90001 	sltiu	t1,a3,1
6400b900:	00e85026 	xor	t2,a3,t0
6400b904:	000a102b 	sltu	v0,zero,t2
6400b908:	01221825 	or	v1,t1,v0
6400b90c:	24840001 	addiu	a0,a0,1
6400b910:	1060fff6 	beqz	v1,6400b8ec <strncmp+0x8>
6400b914:	24a50001 	addiu	a1,a1,1
6400b918:	03e00008 	jr	ra
6400b91c:	00e81023 	subu	v0,a3,t0
6400b920:	03e00008 	jr	ra
6400b924:	00e81023 	subu	v0,a3,t0

6400b928 <strncpy>:
6400b928:	10c00008 	beqz	a2,6400b94c <strncpy+0x24>
6400b92c:	00801821 	move	v1,a0
6400b930:	90a20000 	lbu	v0,0(a1)
6400b934:	24a50001 	addiu	a1,a1,1
6400b938:	10400006 	beqz	v0,6400b954 <strncpy+0x2c>
6400b93c:	a0820000 	sb	v0,0(a0)
6400b940:	24c6ffff 	addiu	a2,a2,-1
6400b944:	14c0fffa 	bnez	a2,6400b930 <strncpy+0x8>
6400b948:	24840001 	addiu	a0,a0,1
6400b94c:	03e00008 	jr	ra
6400b950:	00601021 	move	v0,v1
6400b954:	10c0fffd 	beqz	a2,6400b94c <strncpy+0x24>
6400b958:	00000000 	nop
6400b95c:	10000003 	b	6400b96c <strncpy+0x44>
6400b960:	24c6ffff 	addiu	a2,a2,-1
6400b964:	24c6ffff 	addiu	a2,a2,-1
6400b968:	a0800000 	sb	zero,0(a0)
6400b96c:	14c0fffd 	bnez	a2,6400b964 <strncpy+0x3c>
6400b970:	24840001 	addiu	a0,a0,1
6400b974:	03e00008 	jr	ra
6400b978:	00601021 	move	v0,v1

6400b97c <strrchr>:
6400b97c:	27bdffe0 	addiu	sp,sp,-32
6400b980:	afb10014 	sw	s1,20(sp)
6400b984:	afb00010 	sw	s0,16(sp)
6400b988:	afbf0018 	sw	ra,24(sp)
6400b98c:	00a08021 	move	s0,a1
6400b990:	0d002e19 	jal	6400b864 <strlen>
6400b994:	00808821 	move	s1,a0
6400b998:	00511821 	addu	v1,v0,s1
6400b99c:	7c108420 	seb	s0,s0
6400b9a0:	80620000 	lb	v0,0(v1)
6400b9a4:	1050000b 	beq	v0,s0,6400b9d4 <strrchr+0x58>
6400b9a8:	8fbf0018 	lw	ra,24(sp)
6400b9ac:	2463ffff 	addiu	v1,v1,-1
6400b9b0:	0071202b 	sltu	a0,v1,s1
6400b9b4:	5080fffb 	beqzl	a0,6400b9a4 <strrchr+0x28>
6400b9b8:	80620000 	lb	v0,0(v1)
6400b9bc:	8fbf0018 	lw	ra,24(sp)
6400b9c0:	8fb10014 	lw	s1,20(sp)
6400b9c4:	8fb00010 	lw	s0,16(sp)
6400b9c8:	00001021 	move	v0,zero
6400b9cc:	03e00008 	jr	ra
6400b9d0:	27bd0020 	addiu	sp,sp,32
6400b9d4:	8fb10014 	lw	s1,20(sp)
6400b9d8:	8fb00010 	lw	s0,16(sp)
6400b9dc:	00601021 	move	v0,v1
6400b9e0:	03e00008 	jr	ra
6400b9e4:	27bd0020 	addiu	sp,sp,32

6400b9e8 <strstr>:
6400b9e8:	27bdffd8 	addiu	sp,sp,-40
6400b9ec:	afb3001c 	sw	s3,28(sp)
6400b9f0:	afb20018 	sw	s2,24(sp)
6400b9f4:	afb10014 	sw	s1,20(sp)
6400b9f8:	afbf0020 	sw	ra,32(sp)
6400b9fc:	00808821 	move	s1,a0
6400ba00:	afb00010 	sw	s0,16(sp)
6400ba04:	00a02021 	move	a0,a1
6400ba08:	0d002e19 	jal	6400b864 <strlen>
6400ba0c:	00a09821 	move	s3,a1
6400ba10:	00409021 	move	s2,v0
6400ba14:	12400011 	beqz	s2,6400ba5c <strstr+0x74>
6400ba18:	02201021 	move	v0,s1
6400ba1c:	0d002e19 	jal	6400b864 <strlen>
6400ba20:	02202021 	move	a0,s1
6400ba24:	00408021 	move	s0,v0
6400ba28:	0052102a 	slt	v0,v0,s2
6400ba2c:	1440000b 	bnez	v0,6400ba5c <strstr+0x74>
6400ba30:	00001021 	move	v0,zero
6400ba34:	02202021 	move	a0,s1
6400ba38:	02602821 	move	a1,s3
6400ba3c:	02403021 	move	a2,s2
6400ba40:	0d002f70 	jal	6400bdc0 <memcmp>
6400ba44:	2610ffff 	addiu	s0,s0,-1
6400ba48:	1040000b 	beqz	v0,6400ba78 <strstr+0x90>
6400ba4c:	0212182a 	slt	v1,s0,s2
6400ba50:	1060fff8 	beqz	v1,6400ba34 <strstr+0x4c>
6400ba54:	26310001 	addiu	s1,s1,1
6400ba58:	00001021 	move	v0,zero
6400ba5c:	8fbf0020 	lw	ra,32(sp)
6400ba60:	8fb3001c 	lw	s3,28(sp)
6400ba64:	8fb20018 	lw	s2,24(sp)
6400ba68:	8fb10014 	lw	s1,20(sp)
6400ba6c:	8fb00010 	lw	s0,16(sp)
6400ba70:	03e00008 	jr	ra
6400ba74:	27bd0028 	addiu	sp,sp,40
6400ba78:	02201021 	move	v0,s1
6400ba7c:	8fbf0020 	lw	ra,32(sp)
6400ba80:	8fb3001c 	lw	s3,28(sp)
6400ba84:	8fb20018 	lw	s2,24(sp)
6400ba88:	8fb10014 	lw	s1,20(sp)
6400ba8c:	8fb00010 	lw	s0,16(sp)
6400ba90:	03e00008 	jr	ra
6400ba94:	27bd0028 	addiu	sp,sp,40
6400ba98:	00000000 	nop
6400ba9c:	00000000 	nop

6400baa0 <memcpy>:
6400baa0:	00801021 	move	v0,a0

6400baa4 <__memcpy>:
6400baa4:	cca00000 	pref	0x0,0(a1)
6400baa8:	cc810000 	pref	0x1,0(a0)
6400baac:	2cca0004 	sltiu	t2,a2,4
6400bab0:	30890003 	andi	t1,a0,0x3
6400bab4:	cca00010 	pref	0x0,16(a1)
6400bab8:	cc810010 	pref	0x1,16(a0)
6400babc:	15400066 	bnez	t2,6400bc58 <copy_bytes_checklen>
6400bac0:	30a80003 	andi	t0,a1,0x3
6400bac4:	cca00020 	pref	0x0,32(a1)
6400bac8:	cc810020 	pref	0x1,32(a0)
6400bacc:	15200035 	bnez	t1,6400bba4 <dst_unaligned>
6400bad0:	00000000 	nop
6400bad4:	1500003e 	bnez	t0,6400bbd0 <src_unaligned_dst_aligned>

6400bad8 <both_aligned>:
6400bad8:	00064102 	srl	t0,a2,0x4
6400badc:	11000013 	beqz	t0,6400bb2c <cleanup_both_aligned>
6400bae0:	30d8000f 	andi	t8,a2,0xf
6400bae4:	cca00030 	pref	0x0,48(a1)
6400bae8:	cc810030 	pref	0x1,48(a0)
6400baec:	00000000 	nop
6400baf0:	8ca80000 	lw	t0,0(a1)
6400baf4:	8ca90004 	lw	t1,4(a1)
6400baf8:	8caa0008 	lw	t2,8(a1)
6400bafc:	8cab000c 	lw	t3,12(a1)
6400bb00:	ac880000 	sw	t0,0(a0)
6400bb04:	ac890004 	sw	t1,4(a0)
6400bb08:	ac8a0008 	sw	t2,8(a0)
6400bb0c:	ac8b000c 	sw	t3,12(a0)
6400bb10:	20c6fff0 	addi	a2,a2,-16
6400bb14:	24a50010 	addiu	a1,a1,16
6400bb18:	24840010 	addiu	a0,a0,16
6400bb1c:	cca00030 	pref	0x0,48(a1)
6400bb20:	cc810030 	pref	0x1,48(a0)
6400bb24:	14d8fff2 	bne	a2,t8,6400baf0 <both_aligned+0x18>
6400bb28:	00000000 	nop

6400bb2c <cleanup_both_aligned>:
6400bb2c:	10c00057 	beqz	a2,6400bc8c <done>
6400bb30:	2cc80008 	sltiu	t0,a2,8
6400bb34:	15000009 	bnez	t0,6400bb5c <less_than_2units>
6400bb38:	30d80003 	andi	t8,a2,0x3
6400bb3c:	8ca80000 	lw	t0,0(a1)
6400bb40:	8ca90004 	lw	t1,4(a1)
6400bb44:	20c6fff8 	addi	a2,a2,-8
6400bb48:	20a50008 	addi	a1,a1,8
6400bb4c:	ac880000 	sw	t0,0(a0)
6400bb50:	ac890004 	sw	t1,4(a0)
6400bb54:	10c0004d 	beqz	a2,6400bc8c <done>
6400bb58:	20840008 	addi	a0,a0,8

6400bb5c <less_than_2units>:
6400bb5c:	13060040 	beq	t8,a2,6400bc60 <copy_bytes>
6400bb60:	00000000 	nop
6400bb64:	8ca80000 	lw	t0,0(a1)
6400bb68:	24a50004 	addiu	a1,a1,4
6400bb6c:	20c6fffc 	addi	a2,a2,-4
6400bb70:	ac880000 	sw	t0,0(a0)
6400bb74:	1706fffb 	bne	t8,a2,6400bb64 <less_than_2units+0x8>
6400bb78:	24840004 	addiu	a0,a0,4
6400bb7c:	10c00043 	beqz	a2,6400bc8c <done>
6400bb80:	00864820 	add	t1,a0,a2
6400bb84:	240a0020 	li	t2,32
6400bb88:	0006c0c0 	sll	t8,a2,0x3
6400bb8c:	8ca80000 	lw	t0,0(a1)
6400bb90:	01585022 	sub	t2,t2,t8
6400bb94:	01484004 	sllv	t0,t0,t2
6400bb98:	a928ffff 	swl	t0,-1(t1)
6400bb9c:	03e00008 	jr	ra
6400bba0:	00003021 	move	a2,zero

6400bba4 <dst_unaligned>:
6400bba4:	98ab0000 	lwr	t3,0(a1)
6400bba8:	240a0004 	li	t2,4
6400bbac:	88ab0003 	lwl	t3,3(a1)
6400bbb0:	01495022 	sub	t2,t2,t1
6400bbb4:	0109c026 	xor	t8,t0,t1
6400bbb8:	b88b0000 	swr	t3,0(a0)
6400bbbc:	10ca0033 	beq	a2,t2,6400bc8c <done>
6400bbc0:	00ca3022 	sub	a2,a2,t2
6400bbc4:	008a2020 	add	a0,a0,t2
6400bbc8:	1300ffc3 	beqz	t8,6400bad8 <both_aligned>
6400bbcc:	00aa2820 	add	a1,a1,t2

6400bbd0 <src_unaligned_dst_aligned>:
6400bbd0:	00064102 	srl	t0,a2,0x4
6400bbd4:	cca00030 	pref	0x0,48(a1)
6400bbd8:	11000014 	beqz	t0,6400bc2c <cleanup_src_unaligned>
6400bbdc:	30d8000f 	andi	t8,a2,0xf
6400bbe0:	cc800030 	pref	0x0,48(a0)
6400bbe4:	98a80000 	lwr	t0,0(a1)
6400bbe8:	98a90004 	lwr	t1,4(a1)
6400bbec:	20c6fff0 	addi	a2,a2,-16
6400bbf0:	88a80003 	lwl	t0,3(a1)
6400bbf4:	88a90007 	lwl	t1,7(a1)
6400bbf8:	98aa0008 	lwr	t2,8(a1)
6400bbfc:	98ab000c 	lwr	t3,12(a1)
6400bc00:	88aa000b 	lwl	t2,11(a1)
6400bc04:	88ab000f 	lwl	t3,15(a1)
6400bc08:	cca00050 	pref	0x0,80(a1)
6400bc0c:	20a50010 	addi	a1,a1,16
6400bc10:	ac880000 	sw	t0,0(a0)
6400bc14:	ac890004 	sw	t1,4(a0)
6400bc18:	ac8a0008 	sw	t2,8(a0)
6400bc1c:	ac8b000c 	sw	t3,12(a0)
6400bc20:	cc810050 	pref	0x1,80(a0)
6400bc24:	14d8ffef 	bne	a2,t8,6400bbe4 <src_unaligned_dst_aligned+0x14>
6400bc28:	20840010 	addi	a0,a0,16

6400bc2c <cleanup_src_unaligned>:
6400bc2c:	10c00017 	beqz	a2,6400bc8c <done>
6400bc30:	30d80003 	andi	t8,a2,0x3
6400bc34:	1306000a 	beq	t8,a2,6400bc60 <copy_bytes>
6400bc38:	00000000 	nop
6400bc3c:	98a80000 	lwr	t0,0(a1)
6400bc40:	88a80003 	lwl	t0,3(a1)
6400bc44:	20a50004 	addi	a1,a1,4
6400bc48:	20c6fffc 	addi	a2,a2,-4
6400bc4c:	ac880000 	sw	t0,0(a0)
6400bc50:	14d8fffa 	bne	a2,t8,6400bc3c <cleanup_src_unaligned+0x10>
6400bc54:	20840004 	addi	a0,a0,4

6400bc58 <copy_bytes_checklen>:
6400bc58:	10c0000c 	beqz	a2,6400bc8c <done>
6400bc5c:	00000000 	nop

6400bc60 <copy_bytes>:
6400bc60:	80a80000 	lb	t0,0(a1)
6400bc64:	20c6ffff 	addi	a2,a2,-1
6400bc68:	10c00008 	beqz	a2,6400bc8c <done>
6400bc6c:	a0880000 	sb	t0,0(a0)
6400bc70:	80a80001 	lb	t0,1(a1)
6400bc74:	20c6ffff 	addi	a2,a2,-1
6400bc78:	10c00004 	beqz	a2,6400bc8c <done>
6400bc7c:	a0880001 	sb	t0,1(a0)
6400bc80:	80a80002 	lb	t0,2(a1)
6400bc84:	20c6ffff 	addi	a2,a2,-1
6400bc88:	a0880002 	sb	t0,2(a0)

6400bc8c <done>:
6400bc8c:	03e00008 	jr	ra
6400bc90:	00000000 	nop
6400bc94:	00000000 	nop
6400bc98:	00000000 	nop
6400bc9c:	00000000 	nop

6400bca0 <memset>:
6400bca0:	10a00004 	beqz	a1,6400bcb4 <memset+0x14>
6400bca4:	00801021 	move	v0,a0
6400bca8:	30a500ff 	andi	a1,a1,0xff
6400bcac:	7ca57a04 	ins	a1,a1,0x8,0x8
6400bcb0:	7ca5fc04 	ins	a1,a1,0x10,0x10
6400bcb4:	2cc80004 	sltiu	t0,a2,4
6400bcb8:	15000039 	bnez	t0,6400bda0 <small_memset>
6400bcbc:	30880003 	andi	t0,a0,0x3
6400bcc0:	11000004 	beqz	t0,6400bcd4 <memset+0x34>
6400bcc4:	2508fffc 	addiu	t0,t0,-4
6400bcc8:	b8850000 	swr	a1,0(a0)
6400bccc:	00882023 	subu	a0,a0,t0
6400bcd0:	00c83021 	addu	a2,a2,t0
6400bcd4:	34c9003f 	ori	t1,a2,0x3f
6400bcd8:	3929003f 	xori	t1,t1,0x3f
6400bcdc:	11200015 	beqz	t1,6400bd34 <memset_partial>
6400bce0:	30c8003c 	andi	t0,a2,0x3c
6400bce4:	01244821 	addu	t1,t1,a0
6400bce8:	24840040 	addiu	a0,a0,64
6400bcec:	ac85ffc0 	sw	a1,-64(a0)
6400bcf0:	ac85ffc4 	sw	a1,-60(a0)
6400bcf4:	ac85ffc8 	sw	a1,-56(a0)
6400bcf8:	ac85ffcc 	sw	a1,-52(a0)
6400bcfc:	ac85ffd0 	sw	a1,-48(a0)
6400bd00:	ac85ffd4 	sw	a1,-44(a0)
6400bd04:	ac85ffd8 	sw	a1,-40(a0)
6400bd08:	ac85ffdc 	sw	a1,-36(a0)
6400bd0c:	ac85ffe0 	sw	a1,-32(a0)
6400bd10:	ac85ffe4 	sw	a1,-28(a0)
6400bd14:	ac85ffe8 	sw	a1,-24(a0)
6400bd18:	ac85ffec 	sw	a1,-20(a0)
6400bd1c:	ac85fff0 	sw	a1,-16(a0)
6400bd20:	ac85fff4 	sw	a1,-12(a0)
6400bd24:	ac85fff8 	sw	a1,-8(a0)
6400bd28:	ac85fffc 	sw	a1,-4(a0)
6400bd2c:	1524ffee 	bne	t1,a0,6400bce8 <memset+0x48>
6400bd30:	00000000 	nop

6400bd34 <memset_partial>:
6400bd34:	3c096401 	lui	t1,0x6401
6400bd38:	2529bd88 	addiu	t1,t1,-17016
6400bd3c:	01284823 	subu	t1,t1,t0
6400bd40:	01200008 	jr	t1
6400bd44:	00882021 	addu	a0,a0,t0
6400bd48:	ac85ffc0 	sw	a1,-64(a0)
6400bd4c:	ac85ffc4 	sw	a1,-60(a0)
6400bd50:	ac85ffc8 	sw	a1,-56(a0)
6400bd54:	ac85ffcc 	sw	a1,-52(a0)
6400bd58:	ac85ffd0 	sw	a1,-48(a0)
6400bd5c:	ac85ffd4 	sw	a1,-44(a0)
6400bd60:	ac85ffd8 	sw	a1,-40(a0)
6400bd64:	ac85ffdc 	sw	a1,-36(a0)
6400bd68:	ac85ffe0 	sw	a1,-32(a0)
6400bd6c:	ac85ffe4 	sw	a1,-28(a0)
6400bd70:	ac85ffe8 	sw	a1,-24(a0)
6400bd74:	ac85ffec 	sw	a1,-20(a0)
6400bd78:	ac85fff0 	sw	a1,-16(a0)
6400bd7c:	ac85fff4 	sw	a1,-12(a0)
6400bd80:	ac85fff8 	sw	a1,-8(a0)
6400bd84:	ac85fffc 	sw	a1,-4(a0)
6400bd88:	30c60003 	andi	a2,a2,0x3
6400bd8c:	10c00002 	beqz	a2,6400bd98 <memset_partial+0x64>
6400bd90:	00862021 	addu	a0,a0,a2
6400bd94:	a885ffff 	swl	a1,-1(a0)
6400bd98:	03e00008 	jr	ra
6400bd9c:	00003021 	move	a2,zero

6400bda0 <small_memset>:
6400bda0:	10c00004 	beqz	a2,6400bdb4 <small_memset+0x14>
6400bda4:	00864821 	addu	t1,a0,a2
6400bda8:	24840001 	addiu	a0,a0,1
6400bdac:	1524fffe 	bne	t1,a0,6400bda8 <small_memset+0x8>
6400bdb0:	a085ffff 	sb	a1,-1(a0)
6400bdb4:	03e00008 	jr	ra
6400bdb8:	00003021 	move	a2,zero
6400bdbc:	00000000 	nop

6400bdc0 <memcmp>:
6400bdc0:	00001021 	move	v0,zero
6400bdc4:	10c00008 	beqz	a2,6400bde8 <memcmp+0x28>
6400bdc8:	00000000 	nop
6400bdcc:	90830000 	lbu	v1,0(a0)
6400bdd0:	90a20000 	lbu	v0,0(a1)
6400bdd4:	24c6ffff 	addiu	a2,a2,-1
6400bdd8:	00621023 	subu	v0,v1,v0
6400bddc:	24840001 	addiu	a0,a0,1
6400bde0:	1040fff8 	beqz	v0,6400bdc4 <memcmp+0x4>
6400bde4:	24a50001 	addiu	a1,a1,1
6400bde8:	03e00008 	jr	ra
6400bdec:	00000000 	nop

6400bdf0 <bcmp>:
6400bdf0:	00001021 	move	v0,zero
6400bdf4:	10c00008 	beqz	a2,6400be18 <bcmp+0x28>
6400bdf8:	00000000 	nop
6400bdfc:	90830000 	lbu	v1,0(a0)
6400be00:	90a20000 	lbu	v0,0(a1)
6400be04:	24c6ffff 	addiu	a2,a2,-1
6400be08:	00621023 	subu	v0,v1,v0
6400be0c:	24840001 	addiu	a0,a0,1
6400be10:	1040fff8 	beqz	v0,6400bdf4 <bcmp+0x4>
6400be14:	24a50001 	addiu	a1,a1,1
6400be18:	03e00008 	jr	ra
6400be1c:	00000000 	nop

6400be20 <gui_set_language_mode>:
6400be20:	3c030003 	lui	v1,0x3
6400be24:	34630021 	ori	v1,v1,0x21
6400be28:	0000000c 	syscall	# syscall 0x00030021 gui_set_language_mode

6400be2c <gui_create_font>:
6400be2c:	3c030003 	lui	v1,0x3
6400be30:	3463002b 	ori	v1,v1,0x2b
6400be34:	0000000c 	syscall	# syscall 0x0003002b gui_create_font

6400be38 <gui_destroy_font>:
6400be38:	3c030003 	lui	v1,0x3
6400be3c:	3463002c 	ori	v1,v1,0x2c
6400be40:	0000000c 	syscall	# syscall 0x0003002c gui_destroy_font

6400be44 <gui_framebuffer_update>:
6400be44:	3c030003 	lui	v1,0x3
6400be48:	3463003b 	ori	v1,v1,0x3b
6400be4c:	0000000c 	syscall	# syscall 0x0003003b gui_framebuffer_update

6400be50 <gui_screen_update>:
6400be50:	3c030003 	lui	v1,0x3
6400be54:	3463003c 	ori	v1,v1,0x3c
6400be58:	0000000c 	syscall	# syscall 0x0003003c gui_screen_update

6400be5c <gui_wm_default_callback>:
6400be5c:	3c030003 	lui	v1,0x3
6400be60:	34630040 	ori	v1,v1,0x40
6400be64:	0000000c 	syscall	# syscall 0x00030040 gui_wm_default_callback

6400be68 <gui_wm_create_window>:
6400be68:	3c030003 	lui	v1,0x3
6400be6c:	34630048 	ori	v1,v1,0x48
6400be70:	0000000c 	syscall	# syscall 0x00030048 gui_wm_create_window

6400be74 <gui_wm_set_focus>:
6400be74:	3c030003 	lui	v1,0x3
6400be78:	3463004a 	ori	v1,v1,0x4a
6400be7c:	0000000c 	syscall	# syscall 0x0003004a gui_wm_set_focus

6400be80 <gui_wm_delete_window>:
6400be80:	3c030003 	lui	v1,0x3
6400be84:	3463004b 	ori	v1,v1,0x4b
6400be88:	0000000c 	syscall	# syscall 0x0003004b gui_wm_delete_window

6400be8c <gui_wm_set_size>:
6400be8c:	3c030003 	lui	v1,0x3
6400be90:	34630050 	ori	v1,v1,0x50
6400be94:	0000000c 	syscall	# syscall 0x00030050 gui_wm_set_size

6400be98 <gui_dc_get>:
6400be98:	3c030003 	lui	v1,0x3
6400be9c:	34630056 	ori	v1,v1,0x56
6400bea0:	0000000c 	syscall	# syscall 0x00030056 gui_dc_get

6400bea4 <gui_dc_set_default_fontface>:
6400bea4:	3c030003 	lui	v1,0x3
6400bea8:	34630058 	ori	v1,v1,0x58
6400beac:	0000000c 	syscall	# syscall 0x00030058 gui_dc_set_default_fontface

6400beb0 <set_config>:
6400beb0:	3c030011 	lui	v1,0x11
6400beb4:	34630001 	ori	v1,v1,0x1
6400beb8:	0000000c 	syscall	# syscall 0x00110001 set_config
6400bebc:	00000000 	nop

6400bec0 <get_config>:
6400bec0:	3c030011 	lui	v1,0x11
6400bec4:	0000000c 	syscall	# syscall 0x00110000 get_config
6400bec8:	00000000 	nop

6400becc <os_sched_lock>:
6400becc:	3c030001 	lui	v1,0x1
6400bed0:	34630002 	ori	v1,v1,0x2
6400bed4:	0000000c 	syscall	# syscall 0x00010002 OSSchedLock

6400bed8 <os_sched_unlock>:
6400bed8:	3c030001 	lui	v1,0x1
6400bedc:	34630003 	ori	v1,v1,0x3
6400bee0:	0000000c 	syscall	# syscall 0x00010003 OSSchedUnlock

6400bee4 <printf>:
6400bee4:	3c030001 	lui	v1,0x1
6400bee8:	34630032 	ori	v1,v1,0x32
6400beec:	0000000c 	syscall	# syscall 0x00010032 printf

6400bef0 <malloc>:
6400bef0:	3c030001 	lui	v1,0x1
6400bef4:	3463003a 	ori	v1,v1,0x3a
6400bef8:	0000000c 	syscall	# syscall 0x0001003a malloc

6400befc <free>:
6400befc:	3c030001 	lui	v1,0x1
6400bf00:	3463003b 	ori	v1,v1,0x3b
6400bf04:	0000000c 	syscall	# syscall 0x0001003b free

6400bf08 <dlopen>:
6400bf08:	3c030001 	lui	v1,0x1
6400bf0c:	3463006c 	ori	v1,v1,0x6c
6400bf10:	0000000c 	syscall	# syscall 0x0001006c dlopen

6400bf14 <dlclose>:
6400bf14:	3c030001 	lui	v1,0x1
6400bf18:	3463006d 	ori	v1,v1,0x6d
6400bf1c:	0000000c 	syscall	# syscall 0x0001006d dlclose

6400bf20 <sys_mem_allocate>:
6400bf20:	3c030001 	lui	v1,0x1
6400bf24:	34630072 	ori	v1,v1,0x72
6400bf28:	0000000c 	syscall	# syscall 0x00010072 sys_mem_allocate

6400bf2c <sys_mem_free>:
6400bf2c:	3c030001 	lui	v1,0x1
6400bf30:	34630073 	ori	v1,v1,0x73
6400bf34:	0000000c 	syscall	# syscall 0x00010073 sys_mem_free

6400bf38 <os_cpu_store_sr>:
6400bf38:	3c030002 	lui	v1,0x2
6400bf3c:	34630001 	ori	v1,v1,0x1
6400bf40:	0000000c 	syscall	# syscall 0x00020001 os_cpu_store_sr

6400bf44 <os_cpu_save_sr>:
6400bf44:	3c030002 	lui	v1,0x2
6400bf48:	0000000c 	syscall	# syscall 0x00020000 os_cpu_save_sr

6400bf4c <__func__.2>:
6400bf4c:	74706f5f 6165735f 5f686372 656c6966     _opt_search_file
6400bf5c:	6f72705f 73736563 00000000 00000000     _process........

6400bf6c <__func__.1>:
6400bf6c:	776f7262 5f726573 776f7262 676e6973     browser_browsing
6400bf7c:	74706f5f 5f6e6f69 74696e69 00000000     _option_init....

6400bf8c <__func__.0>:
6400bf8c:	5f74706f 656c6564 705f6574 65636f72     opt_delete_proce
6400bf9c:	00007373                                ss..

6400bfa0 <__func__.10>:
6400bfa0:	746e655f 765f7972 5f776569 74696e69     _entry_view_init
6400bfb0:	00000000                                ....

6400bfb4 <__func__.11>:
6400bfb4:	6e6f635f 746e6574 696e695f 00000074     _content_init...

6400bfc4 <__func__.9>:
6400bfc4:	746e655f 645f7972 5f617461 74696e69     _entry_data_init
6400bfd4:	00000000                                ....

6400bfd8 <__func__.13>:
6400bfd8:	776f7262 5f726573 67646977 665f7465     browser_widget_f
6400bfe8:	6c656c69 5f747369 67676f74 735f656c     ilelist_toggle_s
6400bff8:	63656c65 6f6d5f74 00006564              elect_mode..

6400c004 <__func__.14>:
6400c004:	776f7262 5f726573 67646977 665f7465     browser_widget_f
6400c014:	6c656c69 5f747369 64616f6c 7365725f     ilelist_load_res
6400c024:	6372756f 00000065                       ource...

6400c02c <__func__.12>:
6400c02c:	776f7262 5f726573 67646977 665f7465     browser_widget_f
6400c03c:	6c656c69 5f747369 626d756e 735f7265     ilelist_number_s
6400c04c:	63656c65 6f6d5f74 00006564              elect_mode..

6400c058 <__func__.5>:
6400c058:	776f7262 5f726573 67646977 665f7465     browser_widget_f
6400c068:	6c656c69 5f747369 74697865 6c69665f     ilelist_exit_fil
6400c078:	5f706f65 65646f6d 00000000              eop_mode....

6400c084 <__func__.1>:
6400c084:	776f7262 5f726573 67646977 665f7465     browser_widget_f
6400c094:	6c656c69 5f747369 63657865 6c69665f     ilelist_exec_fil
6400c0a4:	00706f65                                eop.

6400c0a8 <__func__.2>:
6400c0a8:	6e69735f 5f656c67 6d657469 6578655f     _single_item_exe
6400c0b8:	69665f63 706f656c 00000000              c_fileop....

6400c0c4 <__func__.3>:
6400c0c4:	6c756d5f 695f6974 5f6d6574 63657865     _multi_item_exec
6400c0d4:	6c69665f 5f706f65 6d726f6e 00006c61     _fileop_normal..

6400c0e4 <__func__.4>:
6400c0e4:	6c756d5f 695f6974 5f6d6574 63657865     _multi_item_exec
6400c0f4:	6c69665f 5f706f65 72616573 6f6d6863     _fileop_searchmo
6400c104:	00006564                                de..

6400c108 <__func__.0>:
6400c108:	776f7262 5f726573 67646977 665f7465     browser_widget_f
6400c118:	6c656c69 5f747369 63657865 6c65645f     ilelist_exec_del
6400c128:	5f657465 656c6966 0000706f              ete_fileop..

6400c134 <__func__.6>:
6400c134:	6e6f635f 746e6574 0064635f 00000000     _content_cd.....

6400c144 <__func__.8>:
6400c144:	6972625f 7075676e 746e655f 00007972     _bringup_entry..

6400c154 <__func__.7>:
6400c154:	636f6c5f 5f657461 68676968 6867696c     _locate_highligh
6400c164:	74695f74 00006d65 64004764 64004764     t_item..dG.ddG.d
6400c174:	64004720 640047a0 64004884 640049a0      G.d.G.d.H.d.I.d
6400c184:	64004a8c 64004a9c 64004764 64004784     .J.d.J.ddG.d.G.d

6400c194 <__func__.15>:
6400c194:	776f7262 5f726573 67646977 665f7465     browser_widget_f
6400c1a4:	6c656c69 5f747369 61657263 00006574     ilelist_create..

6400c1b4 <__func__.0>:
6400c1b4:	776f7262 5f726573 776f7262 676e6973     browser_browsing
6400c1c4:	6469775f 5f746567 6974706f 635f6e6f     _widget_option_c
6400c1d4:	74616572 00000065                       reate...

6400c1dc <__func__.0>:
6400c1dc:	6e69616d 00000000                       main....

6400c1e4 <__func__.1>:
6400c1e4:	62696c5f 696e695f 00000074              _lib_init...

6400c1f0 <__func__.17>:
6400c1f0:	61657263 745f6574 61657268 00000064     create_thread...

6400c200 <__func__.15>:
6400c200:	5f6d6f63 61657263 6c5f6574 6964616f     com_create_loadi
6400c210:	6f62676e 69775f78 74656764 00000000     ngbox_widget....

6400c220 <__func__.14>:
6400c220:	5f6d6f63 61657263 6e5f6574 5f706f6f     com_create_noop_
6400c230:	6c616964 775f676f 65676469 00000074     dialog_widget...

6400c240 <__func__.7>:
6400c240:	6d6f635f 6572635f 5f657461 6c616964     _com_create_dial
6400c250:	0000676f                                og..

6400c254 <__func__.8>:
6400c254:	6d6f635f 6169645f 5f676f6c 00006263     _com_dialog_cb..

6400c264 <__func__.1>:
6400c264:	6563735f 625f656e 73776f72 5f676e69     _scene_browsing_
6400c274:	6e65706f 6568745f 0000656d              open_theme..

6400c280 <__func__.11>:
6400c280:	6563735f 625f656e 73776f72 5f676e69     _scene_browsing_
6400c290:	736f6c63 68745f65 00656d65              close_theme.

6400c29c <__func__.2>:
6400c29c:	6563735f 625f656e 73776f72 5f676e69     _scene_browsing_
6400c2ac:	6e65706f 7274735f 7365725f 00000000     open_str_res....

6400c2bc <__func__.12>:
6400c2bc:	6563735f 625f656e 73776f72 5f676e69     _scene_browsing_
6400c2cc:	736f6c63 74735f65 65725f72 00000073     close_str_res...

6400c2dc <__func__.9>:
6400c2dc:	6d6f635f 6c69665f 73696c65 68735f74     _com_filelist_sh
6400c2ec:	6d74726f 5f756e65 00006263 64006c08     ortmenu_cb...l.d
6400c2fc:	64006c5c 64006b90 64006c84 64006cec     \l.d.k.d.l.d.l.d
6400c30c:	64006bac                                .k.d

6400c310 <__func__.16>:
6400c310:	656c6966 5f706f5f 656e6f64 00000000     file_op_done....

6400c320 <__func__.13>:
6400c320:	6563735f 625f656e 73776f72 5f676e69     _scene_browsing_
6400c330:	61746f72 00006574                       rotate..

6400c338 <__func__.10>:
6400c338:	6563735f 705f656e 5f636f72 00697567     _scene_proc_gui.

6400c348 <__func__.0>:
6400c348:	6563735f 625f656e 73776f72 5f676e69     _scene_browsing_
6400c358:	74696e69 00000000                       init....

6400c360 <__func__.3>:
6400c360:	6563735f 625f656e 73776f72 5f676e69     _scene_browsing_
6400c370:	5f746573 61666564 5f746c75 746e6f66     set_default_font
6400c380:	00000000                                ....

6400c384 <__func__.4>:
6400c384:	6d6f635f 6572635f 5f657461 6267736d     _com_create_msgb
6400c394:	0000786f                                ox..

6400c398 <__func__.5>:
6400c398:	6d6f635f 6572635f 5f657461 64616568     _com_create_head
6400c3a8:	00726162                                bar.

6400c3ac <__func__.6>:
6400c3ac:	6d6f635f 6572635f 5f657461 656c6966     _com_create_file
6400c3bc:	7473696c 00000000                       list....

6400c3c4 <__func__.7>:
6400c3c4:	735f6e69 5f656d61 6b736964 00000000     in_same_disk....

6400c3d4 <__func__.4>:
6400c3d4:	6f6d6572 665f6576 00656c69              remove_file.

6400c3e0 <__func__.5>:
6400c3e0:	79706f63 6c69665f 00000065              copy_file...

6400c3ec <__func__.3>:
6400c3ec:	6f6d6572 645f6576 725f7269 72756365     remove_dir_recur
6400c3fc:	65766973 00000000                       sive....

6400c404 <__func__.6>:
6400c404:	79706f63 7269645f 00000000              copy_dir....

6400c410 <__func__.1>:
6400c410:	616f6c5f 6f635f64 6769666e 00000000     _load_config....

6400c420 <__func__.2>:
6400c420:	646e6966 65706f5f 70615f6e 00000070     find_open_app...

6400c430 <__func__.0>:
6400c430:	646e6966 6c69665f 79745f65 00006570     find_file_type..

6400c440 <__FUNCTION__.1>:
6400c440:	636f7270 5f737365 72617473 00000074     process_start...

6400c450 <__FUNCTION__.0>:
6400c450:	74735f5f 00747261 6400b0a4 6400b014     __start....d...d
6400c460:	6400b014 6400b09c 6400b014 6400b014     ...d...d...d...d
6400c470:	6400b014 6400b014 6400b014 6400b014     ...d...d...d...d
6400c480:	6400b014 6400b094 6400b014 6400b08c     ...d...d...d...d
6400c490:	6400b014 6400b014 6400b010 6400b5ec     ...d...d...d...d
6400c4a0:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c4b0:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c4c0:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c4d0:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c4e0:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c4f0:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c500:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c510:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c520:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c530:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c540:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c550:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c560:	6400b114 6400b114 6400b220 6400b114     ...d...d ..d...d
6400c570:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c580:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c590:	6400b114 6400b58c 6400b584 6400b114     ...d...d...d...d
6400c5a0:	6400b114 6400b114 6400b114 6400b584     ...d...d...d...d
6400c5b0:	6400b114 6400b114 6400b114 6400b114     ...d...d...d...d
6400c5c0:	6400b560 6400b558 6400b524 6400b114     `..dX..d$..d...d
6400c5d0:	6400b114 6400b468 6400b114 6400b57c     ...dh..d...d|..d
6400c5e0:	6400b114 6400b114 6400b224 4f525245     ...d...d$..dERRO
6400c5f0:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400c600:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
6400c610:	74616572 6f732065 6b207466 6f627965     reate soft keybo
6400c620:	20647261 67646977 66207465 656c6961     ard widget faile
6400c630:	000a2164 776f7262 5f726573 776f7262     d!..browser_brow
6400c640:	676e6973 74706f5f 2e6e6f69 00000063     sing_option.c...
6400c650:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400c660:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400c670:	6d202d2d 5f756e65 61657263 66206574     -- menu_create f
6400c680:	656c6961 000a2e64 4f525245 72652852     ailed...ERROR(er
6400c690:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6400c6a0:	64252c73 2d73252c 63202d2d 206c6c61     s,%d,%s--- call 
6400c6b0:	5f797473 5f746567 6d6d6f63 735f6e6f     sty_get_common_s
6400c6c0:	656e6563 69616620 2e64656c 00000a0a     cene failed.....
6400c6d0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400c6e0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400c6f0:	64202d2d 6f6c6169 72635f67 65746165     -- dialog_create
6400c700:	69616620 0a64656c 00000a0a 4f525245      failed.....ERRO
6400c710:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400c720:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
6400c730:	74616572 656d2065 6976756e 745f7765     reate menuview_t
6400c740:	69616620 2e64656c 00000a0a 776f7262      failed.....brow
6400c750:	5f726573 776f7262 676e6973 6469775f     ser_browsing_wid
6400c760:	5f746567 656c6966 7473696c 0000632e     get_filelist.c..
6400c770:	746e6d2f 7261632f 00000064 746e6d2f     /mnt/card.../mnt
6400c780:	7369642f 0000306b 746e6d2f 7478652f     /disk0../mnt/ext
6400c790:	616e7265 0000006c 746e6d2f 7261632f     ernal.../mnt/car
6400c7a0:	00002f64 746e6d2f 7369642f 002f306b     d/../mnt/disk0/.
6400c7b0:	746e6d2f 7478652f 616e7265 00002f6c     /mnt/external/..
6400c7c0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400c7d0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400c7e0:	66202d2d 5f6c6573 77746573 646b726f     -- fsel_setworkd
6400c7f0:	66207269 656c6961 0a0a2e64 00000000     ir failed.......
6400c800:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400c810:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400c820:	0a202d2d 00000000 76616e6d 6f732e69     -- .....mnavi.so
6400c830:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
6400c840:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6400c850:	2d73252c 6c202d2d 2064616f 76616e6d     ,%s--- load mnav
6400c860:	6f732e69 69616620 2e64656c 00000a0a     i.so failed.....
6400c870:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400c880:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400c890:	66202d2d 5f6c6573 6e65706f 69616620     -- fsel_open fai
6400c8a0:	2e64656c 00000a0a 4f525245 72652852     led.....ERROR(er
6400c8b0:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6400c8c0:	64252c73 2d73252c 63202d2d 74616572     s,%d,%s--- creat
6400c8d0:	656d2065 745f756e 69616620 2e64656c     e menu_t failed.
6400c8e0:	00000a0a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
6400c8f0:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6400c900:	2d73252c 6d202d2d 6f6c6c61 6f632063     ,%s--- malloc co
6400c910:	6e65746e 733e2d74 63656c65 6c665f74     ntent->select_fl
6400c920:	66206761 656c6961 000a2e64 776f7262     ag failed...brow
6400c930:	5f726573 7473616c 7461705f 00000068     ser_last_path...
6400c940:	776f7262 5f726573 7473616c 746e655f     browser_last_ent
6400c950:	695f7972 00007864 0000002f 4f525245     ry_idx../...ERRO
6400c960:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400c970:	252d6425 64252c73 2d73252c 6d202d2d     %d-%s,%d,%s--- m
6400c980:	6f6c6c61 73662063 705f6c65 69616620     alloc fsel_p fai
6400c990:	2e64656c 0000000a 0000002a 4f525245     led.....*...ERRO
6400c9a0:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400c9b0:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
6400c9c0:	74616572 69642065 656c5f72 5f6c6576     reate dir_level_
6400c9d0:	61662074 64656c69 000a0a2e 00002e2e     t failed........
6400c9e0:	52414553 465f4843 45444c4f 00000052     SEARCH_FOLDER...
6400c9f0:	00006e6f 6c657366 726f735f 74735f74     on..fsel_sort_st
6400ca00:	00656c79 796e6970 00006e69 4f525245     yle.pinyin..ERRO
6400ca10:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400ca20:	252d6425 64252c73 2d73252c 6c202d2d     %d-%s,%d,%s--- l
6400ca30:	2064616f 6f736572 65637275 69616620     oad resource fai
6400ca40:	2e64656c 00000a0a 63696e75 0065646f     led.....unicode.
6400ca50:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400ca60:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400ca70:	6d202d2d 6f6c6c61 69662063 696c656c     -- malloc fileli
6400ca80:	705f7473 61766972 645f6574 5f617461     st_private_data_
6400ca90:	61662074 64656c69 000a0a2e 4f525245     t failed....ERRO
6400caa0:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400cab0:	252d6425 64252c73 2d73252c 6d202d2d     %d-%s,%d,%s--- m
6400cac0:	6f6c6c61 6e652063 5f797274 7473696c     alloc entry_list
6400cad0:	6620745f 656c6961 0a0a2e64 00000000     _t failed.......
6400cae0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400caf0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400cb00:	6d202d2d 6f6c6c61 6f632063 6e65746e     -- malloc conten
6400cb10:	696c5f74 745f7473 69616620 2e64656c     t_list_t failed.
6400cb20:	00000a0a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
6400cb30:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6400cb40:	2d73252c 69202d2d 2074696e 72746e65     ,%s--- init entr
6400cb50:	696c5f79 66207473 656c6961 0a0a2e64     y_list failed...
6400cb60:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
6400cb70:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6400cb80:	2d73252c 6d202d2d 6f6c6c61 69662063     ,%s--- malloc fi
6400cb90:	696c656c 745f7473 69616620 2e64656c     lelist_t failed.
6400cba0:	00000a0a 6400e104 4f525245 72652852     .......dERROR(er
6400cbb0:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6400cbc0:	64252c73 2d73252c 6d202d2d 76756e65     s,%d,%s--- menuv
6400cbd0:	20776569 61657263 66206574 216c6961     iew create fail!
6400cbe0:	0000000a 776f7262 5f726573 776f7262     ....browser_brow
6400cbf0:	676e6973 6469775f 5f746567 6974706f     sing_widget_opti
6400cc00:	632e6e6f 00000000 746e6d2f 7369642f     on.c..../mnt/dis
6400cc10:	6c2f616b 612f6269 696c7070 6f732e62     ka/lib/applib.so
6400cc20:	00000000 746e6d2f 7369642f 6c2f616b     ..../mnt/diska/l
6400cc30:	632f6269 6f6d6d6f 2f69756e 6d6d6f63     ib/commonui/comm
6400cc40:	69756e6f 006f732e 746e6d2f 7369642f     onui.so./mnt/dis
6400cc50:	6c2f616b 662f6269 6f697375 6f732e6e     ka/lib/fusion.so
6400cc60:	00000000 2e697567 00006f73 746e6d2f     ....gui.so../mnt
6400cc70:	7369642f 6c2f616b 732f6269 656c7974     /diska/lib/style
6400cc80:	006f732e 6f637061 6769666e 006f732e     .so.apconfig.so.
6400cc90:	252f7325 74732e73 00000079 6d6d6f63     %s/%s.sty...comm
6400cca0:	69756e6f 00000000 776f7262 00726573     onui....browser.
6400ccb0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400ccc0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400ccd0:	6f202d2d 206e6570 6d6d6f63 69756e6f     -- open commonui
6400cce0:	72726520 0a0a2021 00000000 776f7262      err! ......brow
6400ccf0:	5f726573 6e69616d 0000632e 4f525245     ser_main.c..ERRO
6400cd00:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400cd10:	252d6425 64252c73 2d73252c 6c202d2d     %d-%s,%d,%s--- l
6400cd20:	69206269 2074696e 6f727265 000a2172     ib init error!..
6400cd30:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400cd40:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400cd50:	6f202d2d 206e6570 6c707061 65206269     -- open applib e
6400cd60:	20217272 00000a0a 4f525245 72652852     rr! ....ERROR(er
6400cd70:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6400cd80:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
6400cd90:	6c797473 696c2065 72652062 0a202172     style lib err! .
6400cda0:	0000000a 75736572 0000656d 4f525245     ....resume..ERRO
6400cdb0:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400cdc0:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
6400cdd0:	206e6570 69737566 65206e6f 20217272     pen fusion err! 
6400cde0:	00000a0a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
6400cdf0:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6400ce00:	2d73252c 6f202d2d 206e6570 20697567     ,%s--- open gui 
6400ce10:	2062696c 21727265 000a0a20 4f525245     lib err! ...ERRO
6400ce20:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400ce30:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
6400ce40:	206e6570 6f637061 6769666e 62696c20     pen apconfig lib
6400ce50:	72726520 0a0a2021 00000000 4f525245      err! ......ERRO
6400ce60:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400ce70:	252d6425 64252c73 2d73252c 61202d2d     %d-%s,%d,%s--- a
6400ce80:	696c7070 6e692062 65207469 726f7272     pplib init error
6400ce90:	00000a21 4f525245 72652852 3d6f6e72     !...ERROR(errno=
6400cea0:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6400ceb0:	2d73252c 63202d2d afa16e61 72632074     ,%s--- can..t cr
6400cec0:	65746165 72687420 2c646165 73657220     eate thread, res
6400ced0:	3a746c75 0a0a6425 00000000 776f7262     ult:%d......brow
6400cee0:	5f726573 6e656373 72625f65 6973776f     ser_scene_browsi
6400cef0:	632e676e 00000000 4f525245 72652852     ng.c....ERROR(er
6400cf00:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6400cf10:	64252c73 2d73252c 6c202d2d 6964616f     s,%d,%s--- loadi
6400cf20:	6f62676e 72635f78 65746165 69616620     ngbox_create fai
6400cf30:	0a64656c 00000a0a 4f525245 72652852     led.....ERROR(er
6400cf40:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6400cf50:	64252c73 2d73252c 6c202d2d 2064616f     s,%d,%s--- load 
6400cf60:	6d6d6f63 69756e6f 646e6120 70706120     commonui and app
6400cf70:	6163696c 6e6f6974 65637320 6620656e     lication scene f
6400cf80:	656c6961 00000a64 252f7325 65722e73     ailed...%s/%s.re
6400cf90:	00000073 4f525245 72652852 3d6f6e72     s...ERROR(errno=
6400cfa0:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6400cfb0:	2d73252c 6f202d2d 206e6570 66207325     ,%s--- open %s f
6400cfc0:	656c6961 000a2164 4f525245 72652852     ailed!..ERROR(er
6400cfd0:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6400cfe0:	64252c73 2d73252c 63202d2d 65736f6c     s,%d,%s--- close
6400cff0:	6d6f6320 206e6f6d 74636970 20657275      common picture 
6400d000:	6f736572 65637275 72726520 0a21726f     resource error!.
6400d010:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
6400d020:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6400d030:	2d73252c 63202d2d 65736f6c 70706120     ,%s--- close app
6400d040:	63697020 65727574 73657220 6372756f      picture resourc
6400d050:	72652065 21726f72 0000000a 252f7325     e error!....%s/%
6400d060:	73255f73 7274732e 00000000 4f525245     s_%s.str....ERRO
6400d070:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400d080:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
6400d090:	65736f6c 6d6f6320 206e6f6d 69727473     lose common stri
6400d0a0:	7220676e 756f7365 20656372 6f727265     ng resource erro
6400d0b0:	000a2172 4f525245 72652852 3d6f6e72     r!..ERROR(errno=
6400d0c0:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6400d0d0:	2d73252c 63202d2d 65736f6c 70706120     ,%s--- close app
6400d0e0:	72747320 20676e69 6f736572 65637275      string resource
6400d0f0:	72726520 0a21726f 00000000 00000020      error!..... ...
6400d100:	00000022 705f6762 6f746f68 6e69622e     "...bg_photo.bin
6400d110:	00000000 616e616d 2e726567 00707061     ....manager.app.
6400d120:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400d130:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400d140:	68202d2d 62646165 635f7261 74616572     -- headbar_creat
6400d150:	61662065 64656c69 000a0a0a 4f525245     e failed....ERRO
6400d160:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400d170:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
6400d180:	74616572 736d2065 786f6267 69616620     reate msgbox fai
6400d190:	2164656c 0000000a 4f525245 72652852     led!....ERROR(er
6400d1a0:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6400d1b0:	64252c73 2d73252c 66202d2d 6c656c69     s,%d,%s--- filel
6400d1c0:	5f747369 61657263 66206574 656c6961     ist_create faile
6400d1d0:	0a0a0a64 00000000 4f525245 72652852     d.......ERROR(er
6400d1e0:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6400d1f0:	64252c73 2d73252c 67202d2d 645f6975     s,%d,%s--- gui_d
6400d200:	65735f63 65645f74 6c756166 6f665f74     c_set_default_fo
6400d210:	6166746e 66206563 656c6961 00000a64     ntface failed...
6400d220:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400d230:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400d240:	63202d2d 206c6c61 5f697567 61657263     -- call gui_crea
6400d250:	665f6574 20746e6f 6c696166 000a6465     te_font failed..
6400d260:	746e6d2f 7369642f 612f616b 2f737070     /mnt/diska/apps/
6400d270:	6973756d 756d2f63 2e636973 00707061     music/music.app.
6400d280:	746e6d2f 7369642f 612f616b 2f737070     /mnt/diska/apps/
6400d290:	65646976 69762f6f 2e6f6564 00707061     video/video.app.
6400d2a0:	79616c70 00676e69 746e6d2f 7369642f     playing./mnt/dis
6400d2b0:	612f616b 2f737070 746f6870 68702f6f     ka/apps/photo/ph
6400d2c0:	2e6f746f 00707061 746e6d2f 7369642f     oto.app./mnt/dis
6400d2d0:	612f616b 2f737070 6f6f6265 62652f6b     ka/apps/ebook/eb
6400d2e0:	2e6b6f6f 00707061 73616c66 75735f68     ook.app.flash_su
6400d2f0:	726f7070 00000074 746e6d2f 7369642f     pport.../mnt/dis
6400d300:	612f616b 2f737070 6c756d65 726f7461     ka/apps/emulator
6400d310:	756d652f 6f74616c 70612e72 00000070     /emulator.app...
6400d320:	746e6d2f 7369642f 612f616b 2f737070     /mnt/diska/apps/
6400d330:	73616c66 6c662f68 2e687361 00707061     flash/flash.app.
6400d340:	656c6966 65706f5f 69746172 632e6e6f     file_operation.c
6400d350:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
6400d360:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6400d370:	2d73252c 20202d2d 6f6d6572 25286576     ,%s---  remove(%
6400d380:	66202973 656c6961 000a2e64 65737361     s) failed...asse
6400d390:	66207472 656c6961 6e692064 6c696620     rt failed in fil
6400d3a0:	73252065 20746120 656e696c 0a642520     e %s at line %d.
6400d3b0:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
6400d3c0:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
6400d3d0:	2d73252c 69202d2d 0a64253a 0000000a     ,%s--- i:%d.....
6400d3e0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400d3f0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400d400:	6e202d2d 6520746f 67756f6e 70732068     -- not enough sp
6400d410:	21656361 00000a0a 4f525245 72652852     ace!....ERROR(er
6400d420:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
6400d430:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
6400d440:	66207325 656c6961 000a2e64 4f525245     %s failed...ERRO
6400d450:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400d460:	252d6425 64252c73 2d73252c 61202d2d     %d-%s,%d,%s--- a
6400d470:	6d5f7463 615f6d65 636f6c6c 20657461     ct_mem_allocate 
6400d480:	6c696166 0a2e6465 00000000 0000002e     failed..........
6400d490:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400d4a0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400d4b0:	63202d2d 74276e61 6d657220 2065766f     -- can't remove 
6400d4c0:	65726964 726f7463 73255b79 000a0a5d     directory[%s]...
6400d4d0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400d4e0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400d4f0:	63202d2d 74276e61 6d657220 2065766f     -- can't remove 
6400d500:	656c6966 5d73255b 00000a0a 4f525245     file[%s]....ERRO
6400d510:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
6400d520:	252d6425 64252c73 2d73252c 66202d2d     %d-%s,%d,%s--- f
6400d530:	656c6961 6f742064 65706f20 6964206e     ailed to open di
6400d540:	74636572 3a79726f 0a732520 0000000a     rectory: %s.....
6400d550:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
6400d560:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
6400d570:	66202d2d 656c6961 6f742064 646b6d20     -- failed to mkd
6400d580:	25207269 000a2e73 5f707061 70707573     ir %s...app_supp
6400d590:	5f74726f 5f747865 6973756d 00000063     ort_ext_music...
6400d5a0:	0000007c 5f707061 70707573 5f74726f     |...app_support_
6400d5b0:	5f747865 65646976 77735f6f 00000066     ext_video_swf...
6400d5c0:	5f707061 70707573 5f74726f 5f747865     app_support_ext_
6400d5d0:	65646976 0000006f 5f707061 70707573     video...app_supp
6400d5e0:	5f74726f 5f747865 746f6870 0000006f     ort_ext_photo...
6400d5f0:	5f707061 70707573 5f74726f 5f747865     app_support_ext_
6400d600:	6f6f6265 0000006b 5f707061 70707573     ebook...app_supp
6400d610:	5f74726f 5f747865 73616c66 00000068     ort_ext_flash...
6400d620:	5f707061 70707573 5f74726f 5f747865     app_support_ext_
6400d630:	6c756d65 726f7461 00000000 6400c958     emulator....X..d
6400d640:	6362696c 2e73665f 00006f73 6362696c     libc_fs.so..libc
6400d650:	2e73665f 6f206f73 206e6570 6f727265     _fs.so open erro
6400d660:	00000a72 6f727265 25202172 64252c73     r...error! %s,%d
6400d670:	b7dece3a b5d2d5a8 697028bd 253d3d64     :........(pid==%
6400d680:	c4b52964 ccb3f8bd b9b9e1bd 000ae5cc     d)..............
6400d690:	6f727265 25202172 64252c73 b3f8bd3a     error! %s,%d:...
6400d6a0:	bdb4b4cc b0a7caa8 727265dc 253d6f6e     .........errno=%
6400d6b0:	00000a64 6f727265 25202172 64252c73     d...error! %s,%d
6400d6c0:	b4d1d23a cfbdb5ef d6b3cdb5 b5d6b3a7     :...............
6400d6d0:	b4eed7c4 b3f8bdf3 0afdcacc 00000000     ................
6400d6e0:	33323130 37363534 62613938 66656463     0123456789abcdef
6400d6f0:	6a696867 6e6d6c6b 7271706f 76757473     ghijklmnopqrstuv
6400d700:	7a797877 00000000 33323130 37363534     wxyz....01234567
6400d710:	42413938 46454443 4a494847 4e4d4c4b     89ABCDEFGHIJKLMN
6400d720:	5251504f 56555453 5a595857 00000000     OPQRSTUVWXYZ....
6400d730:	4c554e3c                                 <NULL>.

Disassembly of section .fini:

6400d738 <_fini>:
6400d738:	27bdffe0 	addiu	sp,sp,-32
6400d73c:	afbf0014 	sw	ra,20(sp)
6400d740:	0d002986 	jal	6400a618 <__do_global_dtors_aux>
6400d744:	00000000 	nop
6400d748:	8fbf0014 	lw	ra,20(sp)
6400d74c:	27bd0020 	addiu	sp,sp,32
6400d750:	03e00008 	jr	ra
6400d754:	00000000 	nop
