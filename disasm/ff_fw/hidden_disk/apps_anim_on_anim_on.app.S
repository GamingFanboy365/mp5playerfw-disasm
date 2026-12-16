# apps_anim_on_anim_on.app
# sha256 648e4ca313f59d8493e2cf458fd7efa90f8af51f2cc144c908cbc249efa80793
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0x60c01f34
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  60c00000  60c00000  00000080  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         00003b4f  60c00020  60c00020  000000a0  2**5
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  60c03b70  60c03b70  00003bf0  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        00000008  60c04000  60c04000  00003c10  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  60c04008  60c04008  00003c18  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         00000004  60c04014  60c04014  00003c24  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .bss          00000540  60c04018  60c04018  00003c28  2**2
#                   ALLOC
#   7 .reginfo      00000018  00000000  00000000  00003c28  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   8 .pdr          00000ca0  00000000  00000000  00003c40  2**2
#                   CONTENTS, READONLY
#   9 .mdebug.abi32 00000000  00000000  00000000  000048e0  2**0
#                   CONTENTS, READONLY
#  10 .debug_abbrev 00000ca2  00000000  00000000  000048e0  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_info   000046e0  00000000  00000000  00005582  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_line   00000ef2  00000000  00000000  00009c62  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_frame  000002f0  00000000  00000000  0000ab54  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_pubnames 00000368  00000000  00000000  0000ae44  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_aranges 000001b0  00000000  00000000  0000b1b0  2**3
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .debug_str    0000204c  00000000  00000000  0000b360  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  17 .comment      0000022f  00000000  00000000  0000d3ac  2**0
#                   CONTENTS, READONLY
#  18 .debug_ranges 00000230  00000000  00000000  0000d5db  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS



Disassembly of section .init:

60c00000 <_init>:
60c00000:	27bdffe0 	addiu	sp,sp,-32
60c00004:	afbf0014 	sw	ra,20(sp)
60c00008:	0c30084e 	jal	60c02138 <__do_global_ctors_aux>
60c0000c:	00000000 	nop
60c00010:	8fbf0014 	lw	ra,20(sp)
60c00014:	27bd0020 	addiu	sp,sp,32
60c00018:	03e00008 	jr	ra
60c0001c:	00000000 	nop

Disassembly of section .text:

60c00020 <animation_cfg_read_start_mode>:
60c00020:	27bdffe0 	addiu	sp,sp,-32
60c00024:	3c0460c0 	lui	a0,0x60c0
60c00028:	248432d8 	addiu	a0,a0,13016
60c0002c:	27a50010 	addiu	a1,sp,16
60c00030:	24060004 	li	a2,4
60c00034:	afbf0018 	sw	ra,24(sp)
60c00038:	0c300bde 	jal	60c02f78 <get_config>
60c0003c:	afa00010 	sw	zero,16(sp)
60c00040:	2403ffff 	li	v1,-1
60c00044:	10430003 	beq	v0,v1,60c00054 <animation_cfg_read_start_mode+0x34>
60c00048:	8fa20010 	lw	v0,16(sp)
60c0004c:	14400007 	bnez	v0,60c0006c <animation_cfg_read_start_mode+0x4c>
60c00050:	8fbf0018 	lw	ra,24(sp)
60c00054:	8fbf0018 	lw	ra,24(sp)
60c00058:	3c0560c0 	lui	a1,0x60c0
60c0005c:	24020001 	li	v0,1
60c00060:	27bd0020 	addiu	sp,sp,32
60c00064:	03e00008 	jr	ra
60c00068:	aca04114 	sw	zero,16660(a1)
60c0006c:	24070001 	li	a3,1
60c00070:	3c0660c0 	lui	a2,0x60c0
60c00074:	24020001 	li	v0,1
60c00078:	27bd0020 	addiu	sp,sp,32
60c0007c:	03e00008 	jr	ra
60c00080:	acc74114 	sw	a3,16660(a2)

60c00084 <animation_cfg_read_filename>:
60c00084:	388300b4 	xori	v1,a0,0xb4
60c00088:	27bdffe8 	addiu	sp,sp,-24
60c0008c:	2c840001 	sltiu	a0,a0,1
60c00090:	2c620001 	sltiu	v0,v1,1
60c00094:	00821025 	or	v0,a0,v0
60c00098:	afbf0010 	sw	ra,16(sp)
60c0009c:	10a0000b 	beqz	a1,60c000cc <animation_cfg_read_filename+0x48>
60c000a0:	00002021 	move	a0,zero
60c000a4:	3c0660c0 	lui	a2,0x60c0
60c000a8:	24c432f0 	addiu	a0,a2,13040
60c000ac:	1040000b 	beqz	v0,60c000dc <animation_cfg_read_filename+0x58>
60c000b0:	24060400 	li	a2,1024
60c000b4:	0c300bde 	jal	60c02f78 <get_config>
60c000b8:	00000000 	nop
60c000bc:	2405ffff 	li	a1,-1
60c000c0:	10450002 	beq	v0,a1,60c000cc <animation_cfg_read_filename+0x48>
60c000c4:	00002021 	move	a0,zero
60c000c8:	24040001 	li	a0,1
60c000cc:	8fbf0010 	lw	ra,16(sp)
60c000d0:	00801021 	move	v0,a0
60c000d4:	03e00008 	jr	ra
60c000d8:	27bd0018 	addiu	sp,sp,24
60c000dc:	3c0760c0 	lui	a3,0x60c0
60c000e0:	1000fff4 	b	60c000b4 <animation_cfg_read_filename+0x30>
60c000e4:	24e43310 	addiu	a0,a3,13072

60c000e8 <animation_cfg_read_def_filename>:
60c000e8:	388300b4 	xori	v1,a0,0xb4
60c000ec:	27bdffe8 	addiu	sp,sp,-24
60c000f0:	2c840001 	sltiu	a0,a0,1
60c000f4:	2c620001 	sltiu	v0,v1,1
60c000f8:	00821025 	or	v0,a0,v0
60c000fc:	afbf0010 	sw	ra,16(sp)
60c00100:	10a0000b 	beqz	a1,60c00130 <animation_cfg_read_def_filename+0x48>
60c00104:	00002021 	move	a0,zero
60c00108:	3c0660c0 	lui	a2,0x60c0
60c0010c:	24c432ec 	addiu	a0,a2,13036
60c00110:	1040000b 	beqz	v0,60c00140 <animation_cfg_read_def_filename+0x58>
60c00114:	24060400 	li	a2,1024
60c00118:	0c300bde 	jal	60c02f78 <get_config>
60c0011c:	00000000 	nop
60c00120:	2405ffff 	li	a1,-1
60c00124:	10450002 	beq	v0,a1,60c00130 <animation_cfg_read_def_filename+0x48>
60c00128:	00002021 	move	a0,zero
60c0012c:	24040001 	li	a0,1
60c00130:	8fbf0010 	lw	ra,16(sp)
60c00134:	00801021 	move	v0,a0
60c00138:	03e00008 	jr	ra
60c0013c:	27bd0018 	addiu	sp,sp,24
60c00140:	3c0760c0 	lui	a3,0x60c0
60c00144:	1000fff4 	b	60c00118 <animation_cfg_read_def_filename+0x30>
60c00148:	24e4330c 	addiu	a0,a3,13068

60c0014c <_set_buffer>:
60c0014c:	27bdffe0 	addiu	sp,sp,-32
60c00150:	afbf001c 	sw	ra,28(sp)
60c00154:	afb00018 	sw	s0,24(sp)
60c00158:	00a06021 	move	t4,a1
60c0015c:	00c04021 	move	t0,a2
60c00160:	00805021 	move	t2,a0
60c00164:	8cc90004 	lw	t1,4(a2)
60c00168:	1080007d 	beqz	a0,60c00360 <_set_buffer+0x214>
60c0016c:	8cc50008 	lw	a1,8(a2)
60c00170:	8cc30000 	lw	v1,0(a2)
60c00174:	2c62000c 	sltiu	v0,v1,12
60c00178:	50400009 	beqzl	v0,60c001a0 <_set_buffer+0x54>
60c0017c:	8fbf001c 	lw	ra,28(sp)
60c00180:	3c0e60c0 	lui	t6,0x60c0
60c00184:	00035880 	sll	t3,v1,0x2
60c00188:	25cd3044 	addiu	t5,t6,12356
60c0018c:	016d3021 	addu	a2,t3,t5
60c00190:	8cc30000 	lw	v1,0(a2)
60c00194:	00600008 	jr	v1
60c00198:	00000000 	nop
60c0019c:	8fbf001c 	lw	ra,28(sp)
60c001a0:	8fb00018 	lw	s0,24(sp)
60c001a4:	24020001 	li	v0,1
60c001a8:	03e00008 	jr	ra
60c001ac:	27bd0020 	addiu	sp,sp,32
60c001b0:	008c1821 	addu	v1,a0,t4
60c001b4:	0009f840 	sll	ra,t1,0x1
60c001b8:	01805821 	move	t3,t4
60c001bc:	ad030024 	sw	v1,36(t0)
60c001c0:	ad1f0034 	sw	ra,52(t0)
60c001c4:	ad00003c 	sw	zero,60(t0)
60c001c8:	ad0c0018 	sw	t4,24(t0)
60c001cc:	ad000020 	sw	zero,32(t0)
60c001d0:	ad000028 	sw	zero,40(t0)
60c001d4:	ad0a0014 	sw	t2,20(t0)
60c001d8:	ad03001c 	sw	v1,28(t0)
60c001dc:	ad000038 	sw	zero,56(t0)
60c001e0:	018b402b 	sltu	t0,t4,t3
60c001e4:	1100ffee 	beqz	t0,60c001a0 <_set_buffer+0x54>
60c001e8:	8fbf001c 	lw	ra,28(sp)
60c001ec:	0c300874 	jal	60c021d0 <__errno>
60c001f0:	00000000 	nop
60c001f4:	0c30086b 	jal	60c021ac <getpid>
60c001f8:	00408021 	move	s0,v0
60c001fc:	3c0a60c0 	lui	t2,0x60c0
60c00200:	3c0960c0 	lui	t1,0x60c0
60c00204:	8e050000 	lw	a1,0(s0)
60c00208:	2544332c 	addiu	a0,t2,13100
60c0020c:	00403021 	move	a2,v0
60c00210:	25273368 	addiu	a3,t1,13160
60c00214:	2403012c 	li	v1,300
60c00218:	3c0b60c0 	lui	t3,0x60c0
60c0021c:	256c3038 	addiu	t4,t3,12344
60c00220:	afa30010 	sw	v1,16(sp)
60c00224:	0c300bf7 	jal	60c02fdc <printf>
60c00228:	afac0014 	sw	t4,20(sp)
60c0022c:	8fbf001c 	lw	ra,28(sp)
60c00230:	8fb00018 	lw	s0,24(sp)
60c00234:	00001021 	move	v0,zero
60c00238:	03e00008 	jr	ra
60c0023c:	27bd0020 	addiu	sp,sp,32
60c00240:	7125c002 	mul	t8,t1,a1
60c00244:	ad090038 	sw	t1,56(t0)
60c00248:	00982821 	addu	a1,a0,t8
60c0024c:	00b8c821 	addu	t9,a1,t8
60c00250:	00185840 	sll	t3,t8,0x1
60c00254:	ad190024 	sw	t9,36(t0)
60c00258:	ad00003c 	sw	zero,60(t0)
60c0025c:	ad180018 	sw	t8,24(t0)
60c00260:	ad180020 	sw	t8,32(t0)
60c00264:	ad000028 	sw	zero,40(t0)
60c00268:	ad040014 	sw	a0,20(t0)
60c0026c:	ad05001c 	sw	a1,28(t0)
60c00270:	1000ffdb 	b	60c001e0 <_set_buffer+0x94>
60c00274:	ad090034 	sw	t1,52(t0)
60c00278:	71257002 	mul	t6,t1,a1
60c0027c:	ad090038 	sw	t1,56(t0)
60c00280:	000e6842 	srl	t5,t6,0x1
60c00284:	008e3021 	addu	a2,a0,t6
60c00288:	00cd7821 	addu	t7,a2,t5
60c0028c:	01cd5821 	addu	t3,t6,t5
60c00290:	ad0f0024 	sw	t7,36(t0)
60c00294:	ad00003c 	sw	zero,60(t0)
60c00298:	ad0e0018 	sw	t6,24(t0)
60c0029c:	ad0d0020 	sw	t5,32(t0)
60c002a0:	ad000028 	sw	zero,40(t0)
60c002a4:	ad040014 	sw	a0,20(t0)
60c002a8:	ad06001c 	sw	a2,28(t0)
60c002ac:	1000ffcc 	b	60c001e0 <_set_buffer+0x94>
60c002b0:	ad090034 	sw	t1,52(t0)
60c002b4:	71251002 	mul	v0,t1,a1
60c002b8:	0009f842 	srl	ra,t1,0x1
60c002bc:	00028082 	srl	s0,v0,0x2
60c002c0:	00823821 	addu	a3,a0,v0
60c002c4:	00502021 	addu	a0,v0,s0
60c002c8:	00f01821 	addu	v1,a3,s0
60c002cc:	00905821 	addu	t3,a0,s0
60c002d0:	ad1f003c 	sw	ra,60(t0)
60c002d4:	ad030024 	sw	v1,36(t0)
60c002d8:	ad020018 	sw	v0,24(t0)
60c002dc:	ad100020 	sw	s0,32(t0)
60c002e0:	ad100028 	sw	s0,40(t0)
60c002e4:	ad0a0014 	sw	t2,20(t0)
60c002e8:	ad07001c 	sw	a3,28(t0)
60c002ec:	ad090034 	sw	t1,52(t0)
60c002f0:	1000ffbb 	b	60c001e0 <_set_buffer+0x94>
60c002f4:	ad1f0038 	sw	ra,56(t0)
60c002f8:	71253802 	mul	a3,t1,a1
60c002fc:	ad090034 	sw	t1,52(t0)
60c00300:	00871821 	addu	v1,a0,a3
60c00304:	00e05821 	move	t3,a3
60c00308:	ad030024 	sw	v1,36(t0)
60c0030c:	ad00003c 	sw	zero,60(t0)
60c00310:	1000ffae 	b	60c001cc <_set_buffer+0x80>
60c00314:	ad070018 	sw	a3,24(t0)
60c00318:	7125c802 	mul	t9,t1,a1
60c0031c:	00092840 	sll	a1,t1,0x1
60c00320:	0019c040 	sll	t8,t9,0x1
60c00324:	03191021 	addu	v0,t8,t9
60c00328:	00a91821 	addu	v1,a1,t1
60c0032c:	00405821 	move	t3,v0
60c00330:	ad03001c 	sw	v1,28(t0)
60c00334:	ad0a0014 	sw	t2,20(t0)
60c00338:	1000ffa9 	b	60c001e0 <_set_buffer+0x94>
60c0033c:	ad020018 	sw	v0,24(t0)
60c00340:	71257802 	mul	t7,t1,a1
60c00344:	00091840 	sll	v1,t1,0x1
60c00348:	000f1040 	sll	v0,t7,0x1
60c0034c:	00405821 	move	t3,v0
60c00350:	ad03001c 	sw	v1,28(t0)
60c00354:	ad0a0014 	sw	t2,20(t0)
60c00358:	1000ffa1 	b	60c001e0 <_set_buffer+0x94>
60c0035c:	ad020018 	sw	v0,24(t0)
60c00360:	0c300874 	jal	60c021d0 <__errno>
60c00364:	00000000 	nop
60c00368:	0c30086b 	jal	60c021ac <getpid>
60c0036c:	00408021 	move	s0,v0
60c00370:	3c0460c0 	lui	a0,0x60c0
60c00374:	3c0760c0 	lui	a3,0x60c0
60c00378:	8e050000 	lw	a1,0(s0)
60c0037c:	24843384 	addiu	a0,a0,13188
60c00380:	00403021 	move	a2,v0
60c00384:	24e73368 	addiu	a3,a3,13160
60c00388:	1000ffa3 	b	60c00218 <_set_buffer+0xcc>
60c0038c:	24030092 	li	v1,146

60c00390 <decoder_load_style>:
60c00390:	27bdfbc8 	addiu	sp,sp,-1080
60c00394:	afb00418 	sw	s0,1048(sp)
60c00398:	27b00018 	addiu	s0,sp,24
60c0039c:	00002821 	move	a1,zero
60c003a0:	afb5042c 	sw	s5,1068(sp)
60c003a4:	24060400 	li	a2,1024
60c003a8:	0080a821 	move	s5,a0
60c003ac:	02002021 	move	a0,s0
60c003b0:	afbf0430 	sw	ra,1072(sp)
60c003b4:	afb30424 	sw	s3,1060(sp)
60c003b8:	afb1041c 	sw	s1,1052(sp)
60c003bc:	afb40428 	sw	s4,1064(sp)
60c003c0:	0c300b78 	jal	60c02de0 <memset>
60c003c4:	afb20420 	sw	s2,1056(sp)
60c003c8:	0c300765 	jal	60c01d94 <sty_get_view_rotation>
60c003cc:	24130001 	li	s3,1
60c003d0:	00402021 	move	a0,v0
60c003d4:	02002821 	move	a1,s0
60c003d8:	0c300021 	jal	60c00084 <animation_cfg_read_filename>
60c003dc:	00408821 	move	s1,v0
60c003e0:	1440002a 	bnez	v0,60c0048c <decoder_load_style+0xfc>
60c003e4:	02202021 	move	a0,s1
60c003e8:	0c30003a 	jal	60c000e8 <animation_cfg_read_def_filename>
60c003ec:	02002821 	move	a1,s0
60c003f0:	1053006d 	beq	v0,s3,60c005a8 <decoder_load_style+0x218>
60c003f4:	00000000 	nop
60c003f8:	3a2900b4 	xori	t1,s1,0xb4
60c003fc:	2d280001 	sltiu	t0,t1,1
60c00400:	2e270001 	sltiu	a3,s1,1
60c00404:	00e81025 	or	v0,a3,t0
60c00408:	1040003a 	beqz	v0,60c004f4 <decoder_load_style+0x164>
60c0040c:	3c0d60c0 	lui	t5,0x60c0
60c00410:	3c0b60c0 	lui	t3,0x60c0
60c00414:	3c0a906c 	lui	t2,0x906c
60c00418:	8d644554 	lw	a0,17748(t3)
60c0041c:	0c300728 	jal	60c01ca0 <load_scene>
60c00420:	3545a0b4 	ori	a1,t2,0xa0b4
60c00424:	10400039 	beqz	v0,60c0050c <decoder_load_style+0x17c>
60c00428:	00408021 	move	s0,v0
60c0042c:	0c300762 	jal	60c01d88 <sty_set_app_scene>
60c00430:	00402021 	move	a0,v0
60c00434:	aeb00004 	sw	s0,4(s5)
60c00438:	821f0007 	lb	ra,7(s0)
60c0043c:	82060005 	lb	a2,5(s0)
60c00440:	92190004 	lbu	t9,4(s0)
60c00444:	92150006 	lbu	s5,6(s0)
60c00448:	001fa200 	sll	s4,ra,0x8
60c0044c:	0006c200 	sll	t8,a2,0x8
60c00450:	02952825 	or	a1,s4,s5
60c00454:	0c300744 	jal	60c01d10 <sty_set_screen_size>
60c00458:	03192025 	or	a0,t8,t9
60c0045c:	0c300768 	jal	60c01da0 <sty_set_screen_rotation>
60c00460:	02202021 	move	a0,s1
60c00464:	8fbf0430 	lw	ra,1072(sp)
60c00468:	8fb5042c 	lw	s5,1068(sp)
60c0046c:	8fb40428 	lw	s4,1064(sp)
60c00470:	8fb30424 	lw	s3,1060(sp)
60c00474:	8fb20420 	lw	s2,1056(sp)
60c00478:	8fb1041c 	lw	s1,1052(sp)
60c0047c:	8fb00418 	lw	s0,1048(sp)
60c00480:	24020001 	li	v0,1
60c00484:	03e00008 	jr	ra
60c00488:	27bd0438 	addiu	sp,sp,1080
60c0048c:	0c30076b 	jal	60c01dac <sys_get_app_theme_res_dir>
60c00490:	00000000 	nop
60c00494:	3c0560c0 	lui	a1,0x60c0
60c00498:	3c0360c0 	lui	v1,0x60c0
60c0049c:	24b2413c 	addiu	s2,a1,16700
60c004a0:	247433b8 	addiu	s4,v1,13240
60c004a4:	02402021 	move	a0,s2
60c004a8:	24050400 	li	a1,1024
60c004ac:	00403821 	move	a3,v0
60c004b0:	02803021 	move	a2,s4
60c004b4:	0c3008ac 	jal	60c022b0 <snprintf>
60c004b8:	afb00010 	sw	s0,16(sp)
60c004bc:	02402021 	move	a0,s2
60c004c0:	0c3008aa 	jal	60c022a8 <open>
60c004c4:	00002821 	move	a1,zero
60c004c8:	04400029 	bltz	v0,60c00570 <decoder_load_style+0x1e0>
60c004cc:	02202021 	move	a0,s1
60c004d0:	0c3008a4 	jal	60c02290 <close>
60c004d4:	00402021 	move	a0,v0
60c004d8:	3a2900b4 	xori	t1,s1,0xb4
60c004dc:	2d280001 	sltiu	t0,t1,1
60c004e0:	2e270001 	sltiu	a3,s1,1
60c004e4:	00e81025 	or	v0,a3,t0
60c004e8:	1440ffca 	bnez	v0,60c00414 <decoder_load_style+0x84>
60c004ec:	3c0b60c0 	lui	t3,0x60c0
60c004f0:	3c0d60c0 	lui	t5,0x60c0
60c004f4:	3c0cee29 	lui	t4,0xee29
60c004f8:	8da44554 	lw	a0,17748(t5)
60c004fc:	0c300728 	jal	60c01ca0 <load_scene>
60c00500:	35855ec8 	ori	a1,t4,0x5ec8
60c00504:	1440ffc9 	bnez	v0,60c0042c <decoder_load_style+0x9c>
60c00508:	00408021 	move	s0,v0
60c0050c:	0c300874 	jal	60c021d0 <__errno>
60c00510:	3c1260c0 	lui	s2,0x60c0
60c00514:	0c30086b 	jal	60c021ac <getpid>
60c00518:	00409821 	move	s3,v0
60c0051c:	3c1160c0 	lui	s1,0x60c0
60c00520:	8e650000 	lw	a1,0(s3)
60c00524:	3c0f60c0 	lui	t7,0x60c0
60c00528:	264433c0 	addiu	a0,s2,13248
60c0052c:	26273368 	addiu	a3,s1,13160
60c00530:	24100221 	li	s0,545
60c00534:	25ee3074 	addiu	t6,t7,12404
60c00538:	00403021 	move	a2,v0
60c0053c:	afb00010 	sw	s0,16(sp)
60c00540:	0c300bf7 	jal	60c02fdc <printf>
60c00544:	afae0014 	sw	t6,20(sp)
60c00548:	8fbf0430 	lw	ra,1072(sp)
60c0054c:	8fb5042c 	lw	s5,1068(sp)
60c00550:	8fb40428 	lw	s4,1064(sp)
60c00554:	8fb30424 	lw	s3,1060(sp)
60c00558:	8fb20420 	lw	s2,1056(sp)
60c0055c:	8fb1041c 	lw	s1,1052(sp)
60c00560:	8fb00418 	lw	s0,1048(sp)
60c00564:	00001021 	move	v0,zero
60c00568:	03e00008 	jr	ra
60c0056c:	27bd0438 	addiu	sp,sp,1080
60c00570:	0c30003a 	jal	60c000e8 <animation_cfg_read_def_filename>
60c00574:	02002821 	move	a1,s0
60c00578:	5453ffa0 	bnel	v0,s3,60c003fc <decoder_load_style+0x6c>
60c0057c:	3a2900b4 	xori	t1,s1,0xb4
60c00580:	0c30076b 	jal	60c01dac <sys_get_app_theme_res_dir>
60c00584:	00000000 	nop
60c00588:	00403821 	move	a3,v0
60c0058c:	02402021 	move	a0,s2
60c00590:	02803021 	move	a2,s4
60c00594:	24050400 	li	a1,1024
60c00598:	0c3008ac 	jal	60c022b0 <snprintf>
60c0059c:	afb00010 	sw	s0,16(sp)
60c005a0:	1000ff96 	b	60c003fc <decoder_load_style+0x6c>
60c005a4:	3a2900b4 	xori	t1,s1,0xb4
60c005a8:	0c30076b 	jal	60c01dac <sys_get_app_theme_res_dir>
60c005ac:	00000000 	nop
60c005b0:	3c0460c0 	lui	a0,0x60c0
60c005b4:	3c0660c0 	lui	a2,0x60c0
60c005b8:	2484413c 	addiu	a0,a0,16700
60c005bc:	24c633b8 	addiu	a2,a2,13240
60c005c0:	00403821 	move	a3,v0
60c005c4:	24050400 	li	a1,1024
60c005c8:	0c3008ac 	jal	60c022b0 <snprintf>
60c005cc:	afb00010 	sw	s0,16(sp)
60c005d0:	1000ff8a 	b	60c003fc <decoder_load_style+0x6c>
60c005d4:	3a2900b4 	xori	t1,s1,0xb4

60c005d8 <_proc_timer_paint>:
60c005d8:	3c0460c0 	lui	a0,0x60c0
60c005dc:	248b40c4 	addiu	t3,a0,16580
60c005e0:	3c0560c0 	lui	a1,0x60c0
60c005e4:	27bdffb8 	addiu	sp,sp,-72
60c005e8:	8ca44138 	lw	a0,16696(a1)
60c005ec:	8d66000c 	lw	a2,12(t3)
60c005f0:	8d650014 	lw	a1,20(t3)
60c005f4:	8d690008 	lw	t1,8(t3)
60c005f8:	8d6a0004 	lw	t2,4(t3)
60c005fc:	8d670010 	lw	a3,16(t3)
60c00600:	24080002 	li	t0,2
60c00604:	afb1003c 	sw	s1,60(sp)
60c00608:	3c1160c0 	lui	s1,0x60c0
60c0060c:	afbf0044 	sw	ra,68(sp)
60c00610:	afb20040 	sw	s2,64(sp)
60c00614:	afb00038 	sw	s0,56(sp)
60c00618:	afaa0010 	sw	t2,16(sp)
60c0061c:	afa90014 	sw	t1,20(sp)
60c00620:	0c300bdb 	jal	60c02f6c <gui_dc_draw_bitmap_ext>
60c00624:	afa80018 	sw	t0,24(sp)
60c00628:	0c300bc9 	jal	60c02f24 <gui_screen_update>
60c0062c:	00000000 	nop
60c00630:	8e24401c 	lw	a0,16412(s1)
60c00634:	3c0260c0 	lui	v0,0x60c0
60c00638:	3c0360c0 	lui	v1,0x60c0
60c0063c:	24050096 	li	a1,150
60c00640:	27a60020 	addiu	a2,sp,32
60c00644:	2450403c 	addiu	s0,v0,16444
60c00648:	0c300be1 	jal	60c02f84 <mmm_id_cmd>
60c0064c:	24724080 	addiu	s2,v1,16512
60c00650:	14400032 	bnez	v0,60c0071c <_proc_timer_paint+0x144>
60c00654:	3c0e60c0 	lui	t6,0x60c0
60c00658:	8dcd4030 	lw	t5,16432(t6)
60c0065c:	240c0001 	li	t4,1
60c00660:	11ac000a 	beq	t5,t4,60c0068c <_proc_timer_paint+0xb4>
60c00664:	8faf0028 	lw	t7,40(sp)
60c00668:	0c30075f 	jal	60c01d7c <exit_msg_loop>
60c0066c:	00000000 	nop
60c00670:	8fbf0044 	lw	ra,68(sp)
60c00674:	8fb20040 	lw	s2,64(sp)
60c00678:	8fb1003c 	lw	s1,60(sp)
60c0067c:	8fb00038 	lw	s0,56(sp)
60c00680:	00001021 	move	v0,zero
60c00684:	03e00008 	jr	ra
60c00688:	27bd0048 	addiu	sp,sp,72
60c0068c:	15e0fff6 	bnez	t7,60c00668 <_proc_timer_paint+0x90>
60c00690:	02003021 	move	a2,s0
60c00694:	afb00030 	sw	s0,48(sp)
60c00698:	02403821 	move	a3,s2
60c0069c:	26080040 	addiu	t0,s0,64
60c006a0:	8cc30000 	lw	v1,0(a2)
60c006a4:	8cdf0004 	lw	ra,4(a2)
60c006a8:	8cd90008 	lw	t9,8(a2)
60c006ac:	8cd8000c 	lw	t8,12(a2)
60c006b0:	24c60010 	addiu	a2,a2,16
60c006b4:	ace30000 	sw	v1,0(a3)
60c006b8:	acff0004 	sw	ra,4(a3)
60c006bc:	acf90008 	sw	t9,8(a3)
60c006c0:	acf8000c 	sw	t8,12(a3)
60c006c4:	14c8fff6 	bne	a2,t0,60c006a0 <_proc_timer_paint+0xc8>
60c006c8:	24e70010 	addiu	a3,a3,16
60c006cc:	8cc20000 	lw	v0,0(a2)
60c006d0:	8e24401c 	lw	a0,16412(s1)
60c006d4:	24050097 	li	a1,151
60c006d8:	27a60030 	addiu	a2,sp,48
60c006dc:	ace20000 	sw	v0,0(a3)
60c006e0:	0c300be1 	jal	60c02f84 <mmm_id_cmd>
60c006e4:	afb20034 	sw	s2,52(sp)
60c006e8:	1040ffe2 	beqz	v0,60c00674 <_proc_timer_paint+0x9c>
60c006ec:	8fbf0044 	lw	ra,68(sp)
60c006f0:	0c300874 	jal	60c021d0 <__errno>
60c006f4:	3c1260c0 	lui	s2,0x60c0
60c006f8:	0c30086b 	jal	60c021ac <getpid>
60c006fc:	00408021 	move	s0,v0
60c00700:	3c1160c0 	lui	s1,0x60c0
60c00704:	8e050000 	lw	a1,0(s0)
60c00708:	264433f8 	addiu	a0,s2,13304
60c0070c:	00403021 	move	a2,v0
60c00710:	26273368 	addiu	a3,s1,13160
60c00714:	1000000c 	b	60c00748 <_proc_timer_paint+0x170>
60c00718:	240301c9 	li	v1,457
60c0071c:	0c300874 	jal	60c021d0 <__errno>
60c00720:	00000000 	nop
60c00724:	0c30086b 	jal	60c021ac <getpid>
60c00728:	00408021 	move	s0,v0
60c0072c:	3c0660c0 	lui	a2,0x60c0
60c00730:	3c0760c0 	lui	a3,0x60c0
60c00734:	8e050000 	lw	a1,0(s0)
60c00738:	24c43434 	addiu	a0,a2,13364
60c0073c:	24e73368 	addiu	a3,a3,13160
60c00740:	00403021 	move	a2,v0
60c00744:	240301b9 	li	v1,441
60c00748:	3c0960c0 	lui	t1,0x60c0
60c0074c:	25283080 	addiu	t0,t1,12416
60c00750:	afa30010 	sw	v1,16(sp)
60c00754:	0c300bf7 	jal	60c02fdc <printf>
60c00758:	afa80014 	sw	t0,20(sp)
60c0075c:	1000ffc2 	b	60c00668 <_proc_timer_paint+0x90>
60c00760:	00000000 	nop

60c00764 <_decode_cb>:
60c00764:	27bdffc0 	addiu	sp,sp,-64
60c00768:	afb00030 	sw	s0,48(sp)
60c0076c:	24044e20 	li	a0,20000
60c00770:	3c1060c0 	lui	s0,0x60c0
60c00774:	afbf003c 	sw	ra,60(sp)
60c00778:	afb20038 	sw	s2,56(sp)
60c0077c:	0c3008a1 	jal	60c02284 <usleep>
60c00780:	afb10034 	sw	s1,52(sp)
60c00784:	8e04401c 	lw	a0,16412(s0)
60c00788:	24050096 	li	a1,150
60c0078c:	0c300be1 	jal	60c02f84 <mmm_id_cmd>
60c00790:	27a60018 	addiu	a2,sp,24
60c00794:	14400006 	bnez	v0,60c007b0 <_decode_cb+0x4c>
60c00798:	8fbf003c 	lw	ra,60(sp)
60c0079c:	8fa30018 	lw	v1,24(sp)
60c007a0:	24020001 	li	v0,1
60c007a4:	10620007 	beq	v1,v0,60c007c4 <_decode_cb+0x60>
60c007a8:	3c0860c0 	lui	t0,0x60c0
60c007ac:	8fbf003c 	lw	ra,60(sp)
60c007b0:	8fb20038 	lw	s2,56(sp)
60c007b4:	8fb10034 	lw	s1,52(sp)
60c007b8:	8fb00030 	lw	s0,48(sp)
60c007bc:	03e00008 	jr	ra
60c007c0:	27bd0040 	addiu	sp,sp,64
60c007c4:	250b403c 	addiu	t3,t0,16444
60c007c8:	8d660008 	lw	a2,8(t3)
60c007cc:	8e07401c 	lw	a3,16412(s0)
60c007d0:	3c0860c0 	lui	t0,0x60c0
60c007d4:	8d6a000c 	lw	t2,12(t3)
60c007d8:	8d690010 	lw	t1,16(t3)
60c007dc:	8d650004 	lw	a1,4(t3)
60c007e0:	251040c4 	addiu	s0,t0,16580
60c007e4:	3c0460c0 	lui	a0,0x60c0
60c007e8:	ae0a000c 	sw	t2,12(s0)
60c007ec:	ae090010 	sw	t1,16(s0)
60c007f0:	ae050004 	sw	a1,4(s0)
60c007f4:	ae060008 	sw	a2,8(s0)
60c007f8:	10e00008 	beqz	a3,60c0081c <_decode_cb+0xb8>
60c007fc:	24914080 	addiu	s1,a0,16512
60c00800:	3c1260c0 	lui	s2,0x60c0
60c00804:	8e4f4018 	lw	t7,16408(s2)
60c00808:	2e2e0001 	sltiu	t6,s1,1
60c0080c:	2ded0001 	sltiu	t5,t7,1
60c00810:	01ae6025 	or	t4,t5,t6
60c00814:	11800022 	beqz	t4,60c008a0 <_decode_cb+0x13c>
60c00818:	3c1960c0 	lui	t9,0x60c0
60c0081c:	0c300874 	jal	60c021d0 <__errno>
60c00820:	3c1060c0 	lui	s0,0x60c0
60c00824:	0c30086b 	jal	60c021ac <getpid>
60c00828:	00408821 	move	s1,v0
60c0082c:	8e250000 	lw	a1,0(s1)
60c00830:	3c0460c0 	lui	a0,0x60c0
60c00834:	3c0760c0 	lui	a3,0x60c0
60c00838:	3c0960c0 	lui	t1,0x60c0
60c0083c:	00403021 	move	a2,v0
60c00840:	240a02c4 	li	t2,708
60c00844:	25223090 	addiu	v0,t1,12432
60c00848:	24843434 	addiu	a0,a0,13364
60c0084c:	24e73368 	addiu	a3,a3,13160
60c00850:	afaa0010 	sw	t2,16(sp)
60c00854:	0c300bf7 	jal	60c02fdc <printf>
60c00858:	afa20014 	sw	v0,20(sp)
60c0085c:	8e044014 	lw	a0,16404(s0)
60c00860:	18800009 	blez	a0,60c00888 <_decode_cb+0x124>
60c00864:	3c0660c0 	lui	a2,0x60c0
60c00868:	0c300747 	jal	60c01d1c <restart_timer>
60c0086c:	00000000 	nop
60c00870:	8fbf003c 	lw	ra,60(sp)
60c00874:	8fb20038 	lw	s2,56(sp)
60c00878:	8fb10034 	lw	s1,52(sp)
60c0087c:	8fb00030 	lw	s0,48(sp)
60c00880:	03e00008 	jr	ra
60c00884:	27bd0040 	addiu	sp,sp,64
60c00888:	24c505d8 	addiu	a1,a2,1496
60c0088c:	24040001 	li	a0,1
60c00890:	0c300741 	jal	60c01d04 <set_single_shot_timer>
60c00894:	00003021 	move	a2,zero
60c00898:	1000ffc4 	b	60c007ac <_decode_cb+0x48>
60c0089c:	ae024014 	sw	v0,16404(s0)
60c008a0:	3c1860c0 	lui	t8,0x60c0
60c008a4:	8f244034 	lw	a0,16436(t9)
60c008a8:	8f054038 	lw	a1,16440(t8)
60c008ac:	02003021 	move	a2,s0
60c008b0:	0c300053 	jal	60c0014c <_set_buffer>
60c008b4:	ad0040c4 	sw	zero,16580(t0)
60c008b8:	8e444018 	lw	a0,16408(s2)
60c008bc:	24050005 	li	a1,5
60c008c0:	27a60028 	addiu	a2,sp,40
60c008c4:	afb10028 	sw	s1,40(sp)
60c008c8:	0c300be9 	jal	60c02fa4 <id_ipp_cmd>
60c008cc:	afb0002c 	sw	s0,44(sp)
60c008d0:	1040ffe2 	beqz	v0,60c0085c <_decode_cb+0xf8>
60c008d4:	3c1060c0 	lui	s0,0x60c0
60c008d8:	0c300874 	jal	60c021d0 <__errno>
60c008dc:	3c1160c0 	lui	s1,0x60c0
60c008e0:	0c30086b 	jal	60c021ac <getpid>
60c008e4:	00408021 	move	s0,v0
60c008e8:	8e050000 	lw	a1,0(s0)
60c008ec:	3c0360c0 	lui	v1,0x60c0
60c008f0:	3c1f60c0 	lui	ra,0x60c0
60c008f4:	241201a8 	li	s2,424
60c008f8:	2630309c 	addiu	s0,s1,12444
60c008fc:	2464345c 	addiu	a0,v1,13404
60c00900:	00403021 	move	a2,v0
60c00904:	27e73368 	addiu	a3,ra,13160
60c00908:	afb20010 	sw	s2,16(sp)
60c0090c:	0c300bf7 	jal	60c02fdc <printf>
60c00910:	afb00014 	sw	s0,20(sp)
60c00914:	1000ffc1 	b	60c0081c <_decode_cb+0xb8>
60c00918:	00000000 	nop

60c0091c <_callback>:
60c0091c:	08300bcc 	j	60c02f30 <gui_wm_default_callback>
60c00920:	00000000 	nop

60c00924 <animation_decoder_scene>:
60c00924:	27bdfb70 	addiu	sp,sp,-1168
60c00928:	afb30474 	sw	s3,1140(sp)
60c0092c:	00002821 	move	a1,zero
60c00930:	24060010 	li	a2,16
60c00934:	3c1360c0 	lui	s3,0x60c0
60c00938:	afb20470 	sw	s2,1136(sp)
60c0093c:	afbf048c 	sw	ra,1164(sp)
60c00940:	afbe0488 	sw	s8,1160(sp)
60c00944:	afb70484 	sw	s7,1156(sp)
60c00948:	afb60480 	sw	s6,1152(sp)
60c0094c:	afb5047c 	sw	s5,1148(sp)
60c00950:	afb40478 	sw	s4,1144(sp)
60c00954:	afb1046c 	sw	s1,1132(sp)
60c00958:	afb00468 	sw	s0,1128(sp)
60c0095c:	0c300b78 	jal	60c02de0 <memset>
60c00960:	00809021 	move	s2,a0
60c00964:	8e634024 	lw	v1,16420(s3)
60c00968:	106000da 	beqz	v1,60c00cd4 <animation_decoder_scene+0x3b0>
60c0096c:	3c0460c0 	lui	a0,0x60c0
60c00970:	3c1460c0 	lui	s4,0x60c0
60c00974:	8e854020 	lw	a1,16416(s4)
60c00978:	10a00116 	beqz	a1,60c00dd4 <animation_decoder_scene+0x4b0>
60c0097c:	3c0a60c0 	lui	t2,0x60c0
60c00980:	3c1560c0 	lui	s5,0x60c0
60c00984:	8eb6401c 	lw	s6,16412(s5)
60c00988:	12c00129 	beqz	s6,60c00e30 <animation_decoder_scene+0x50c>
60c0098c:	00000000 	nop
60c00990:	3c1760c0 	lui	s7,0x60c0
60c00994:	8ee34018 	lw	v1,16408(s7)
60c00998:	10600049 	beqz	v1,60c00ac0 <animation_decoder_scene+0x19c>
60c0099c:	00000000 	nop
60c009a0:	0c3000e4 	jal	60c00390 <decoder_load_style>
60c009a4:	02402021 	move	a0,s2
60c009a8:	5440005b 	bnezl	v0,60c00b18 <animation_decoder_scene+0x1f4>
60c009ac:	8e420004 	lw	v0,4(s2)
60c009b0:	0c300874 	jal	60c021d0 <__errno>
60c009b4:	00000000 	nop
60c009b8:	0c30086b 	jal	60c021ac <getpid>
60c009bc:	0040b021 	move	s6,v0
60c009c0:	3c0660c0 	lui	a2,0x60c0
60c009c4:	3c0760c0 	lui	a3,0x60c0
60c009c8:	240302fb 	li	v1,763
60c009cc:	3c0a60c0 	lui	t2,0x60c0
60c009d0:	8ec50000 	lw	a1,0(s6)
60c009d4:	24c434a0 	addiu	a0,a2,13472
60c009d8:	24e73368 	addiu	a3,a3,13160
60c009dc:	00403021 	move	a2,v0
60c009e0:	afa30010 	sw	v1,16(sp)
60c009e4:	254230ac 	addiu	v0,t2,12460
60c009e8:	0c300bf7 	jal	60c02fdc <printf>
60c009ec:	afa20014 	sw	v0,20(sp)
60c009f0:	3c0360c0 	lui	v1,0x60c0
60c009f4:	3c0860c0 	lui	t0,0x60c0
60c009f8:	afa30458 	sw	v1,1112(sp)
60c009fc:	afa80460 	sw	t0,1120(sp)
60c00a00:	3c1160c0 	lui	s1,0x60c0
60c00a04:	8e244014 	lw	a0,16404(s1)
60c00a08:	2410ffff 	li	s0,-1
60c00a0c:	50900005 	beql	a0,s0,60c00a24 <animation_decoder_scene+0x100>
60c00a10:	8e440008 	lw	a0,8(s2)
60c00a14:	0c30074a 	jal	60c01d28 <kill_timer>
60c00a18:	00000000 	nop
60c00a1c:	ae304014 	sw	s0,16404(s1)
60c00a20:	8e440008 	lw	a0,8(s2)
60c00a24:	18800004 	blez	a0,60c00a38 <animation_decoder_scene+0x114>
60c00a28:	00000000 	nop
60c00a2c:	0c300bd5 	jal	60c02f54 <gui_wm_delete_window>
60c00a30:	00000000 	nop
60c00a34:	ae500008 	sw	s0,8(s2)
60c00a38:	0c30072c 	jal	60c01cb0 <free_scene>
60c00a3c:	8e440004 	lw	a0,4(s2)
60c00a40:	8ea4401c 	lw	a0,16412(s5)
60c00a44:	148000df 	bnez	a0,60c00dc4 <animation_decoder_scene+0x4a0>
60c00a48:	ae400004 	sw	zero,4(s2)
60c00a4c:	8ee44018 	lw	a0,16408(s7)
60c00a50:	148000d8 	bnez	a0,60c00db4 <animation_decoder_scene+0x490>
60c00a54:	00000000 	nop
60c00a58:	8e644024 	lw	a0,16420(s3)
60c00a5c:	148000d1 	bnez	a0,60c00da4 <animation_decoder_scene+0x480>
60c00a60:	00000000 	nop
60c00a64:	8e844020 	lw	a0,16416(s4)
60c00a68:	148000ca 	bnez	a0,60c00d94 <animation_decoder_scene+0x470>
60c00a6c:	00000000 	nop
60c00a70:	8fb20458 	lw	s2,1112(sp)
60c00a74:	8e44402c 	lw	a0,16428(s2)
60c00a78:	148000c0 	bnez	a0,60c00d7c <animation_decoder_scene+0x458>
60c00a7c:	00000000 	nop
60c00a80:	8fb50460 	lw	s5,1120(sp)
60c00a84:	8ea44034 	lw	a0,16436(s5)
60c00a88:	148000aa 	bnez	a0,60c00d34 <animation_decoder_scene+0x410>
60c00a8c:	8fbf048c 	lw	ra,1164(sp)
60c00a90:	8fbe0488 	lw	s8,1160(sp)
60c00a94:	8fb70484 	lw	s7,1156(sp)
60c00a98:	8fb60480 	lw	s6,1152(sp)
60c00a9c:	8fb5047c 	lw	s5,1148(sp)
60c00aa0:	8fb40478 	lw	s4,1144(sp)
60c00aa4:	8fb30474 	lw	s3,1140(sp)
60c00aa8:	8fb20470 	lw	s2,1136(sp)
60c00aac:	8fb1046c 	lw	s1,1132(sp)
60c00ab0:	8fb00468 	lw	s0,1128(sp)
60c00ab4:	24020001 	li	v0,1
60c00ab8:	03e00008 	jr	ra
60c00abc:	27bd0490 	addiu	sp,sp,1168
60c00ac0:	0c300bef 	jal	60c02fbc <id_ipp_open>
60c00ac4:	00002021 	move	a0,zero
60c00ac8:	1440ffb5 	bnez	v0,60c009a0 <animation_decoder_scene+0x7c>
60c00acc:	aee24018 	sw	v0,16408(s7)
60c00ad0:	0c300874 	jal	60c021d0 <__errno>
60c00ad4:	00000000 	nop
60c00ad8:	0c30086b 	jal	60c021ac <getpid>
60c00adc:	00408821 	move	s1,v0
60c00ae0:	00403021 	move	a2,v0
60c00ae4:	8e250000 	lw	a1,0(s1)
60c00ae8:	3c0960c0 	lui	t1,0x60c0
60c00aec:	3c0460c0 	lui	a0,0x60c0
60c00af0:	3c0260c0 	lui	v0,0x60c0
60c00af4:	24080266 	li	t0,614
60c00af8:	248434d8 	addiu	a0,a0,13528
60c00afc:	25273368 	addiu	a3,t1,13160
60c00b00:	244230b4 	addiu	v0,v0,12468
60c00b04:	afa80010 	sw	t0,16(sp)
60c00b08:	0c300bf7 	jal	60c02fdc <printf>
60c00b0c:	afa20014 	sw	v0,20(sp)
60c00b10:	1000ffb8 	b	60c009f4 <animation_decoder_scene+0xd0>
60c00b14:	3c0360c0 	lui	v1,0x60c0
60c00b18:	3c0c60c0 	lui	t4,0x60c0
60c00b1c:	80440001 	lb	a0,1(v0)
60c00b20:	80430007 	lb	v1,7(v0)
60c00b24:	80490003 	lb	t1,3(v0)
60c00b28:	80480005 	lb	t0,5(v0)
60c00b2c:	90500000 	lbu	s0,0(v0)
60c00b30:	905e0002 	lbu	s8,2(v0)
60c00b34:	90590004 	lbu	t9,4(v0)
60c00b38:	904f0006 	lbu	t7,6(v0)
60c00b3c:	0004fa00 	sll	ra,a0,0x8
60c00b40:	00092a00 	sll	a1,t1,0x8
60c00b44:	0008c200 	sll	t8,t0,0x8
60c00b48:	00037200 	sll	t6,v1,0x8
60c00b4c:	240d0002 	li	t5,2
60c00b50:	258b091c 	addiu	t3,t4,2332
60c00b54:	03f02025 	or	a0,ra,s0
60c00b58:	00be2825 	or	a1,a1,s8
60c00b5c:	03193025 	or	a2,t8,t9
60c00b60:	01cf3825 	or	a3,t6,t7
60c00b64:	afad0010 	sw	t5,16(sp)
60c00b68:	afab0014 	sw	t3,20(sp)
60c00b6c:	0c300bcf 	jal	60c02f3c <gui_wm_create_window>
60c00b70:	afa00018 	sw	zero,24(sp)
60c00b74:	044000ed 	bltz	v0,60c00f2c <animation_decoder_scene+0x608>
60c00b78:	ae420008 	sw	v0,8(s2)
60c00b7c:	0c300bd8 	jal	60c02f60 <gui_dc_get>
60c00b80:	00402021 	move	a0,v0
60c00b84:	184000c0 	blez	v0,60c00e88 <animation_decoder_scene+0x564>
60c00b88:	ae42000c 	sw	v0,12(s2)
60c00b8c:	0c300bd2 	jal	60c02f48 <gui_wm_set_focus>
60c00b90:	8e440008 	lw	a0,8(s2)
60c00b94:	3c0960c0 	lui	t1,0x60c0
60c00b98:	252d403c 	addiu	t5,t1,16444
60c00b9c:	8e450004 	lw	a1,4(s2)
60c00ba0:	ada0000c 	sw	zero,12(t5)
60c00ba4:	ada00010 	sw	zero,16(t5)
60c00ba8:	80a80005 	lb	t0,5(a1)
60c00bac:	90a30004 	lbu	v1,4(a1)
60c00bb0:	00088200 	sll	s0,t0,0x8
60c00bb4:	0203f825 	or	ra,s0,v1
60c00bb8:	adbf0004 	sw	ra,4(t5)
60c00bbc:	80b90007 	lb	t9,7(a1)
60c00bc0:	90b80006 	lbu	t8,6(a1)
60c00bc4:	00197a00 	sll	t7,t9,0x8
60c00bc8:	8ea5401c 	lw	a1,16412(s5)
60c00bcc:	01f87025 	or	t6,t7,t8
60c00bd0:	3c0c60c0 	lui	t4,0x60c0
60c00bd4:	3c0b60c0 	lui	t3,0x60c0
60c00bd8:	adae0008 	sw	t6,8(t5)
60c00bdc:	01a0b021 	move	s6,t5
60c00be0:	25914080 	addiu	s1,t4,16512
60c00be4:	10a000cc 	beqz	a1,60c00f18 <animation_decoder_scene+0x5f4>
60c00be8:	2570413c 	addiu	s0,t3,16700
60c00bec:	8eea4018 	lw	t2,16408(s7)
60c00bf0:	2e270001 	sltiu	a3,s1,1
60c00bf4:	2d420001 	sltiu	v0,t2,1
60c00bf8:	00472025 	or	a0,v0,a3
60c00bfc:	148000c7 	bnez	a0,60c00f1c <animation_decoder_scene+0x5f8>
60c00c00:	3c0260c0 	lui	v0,0x60c0
60c00c04:	3c1e60c0 	lui	s8,0x60c0
60c00c08:	3c0660c0 	lui	a2,0x60c0
60c00c0c:	afbe0458 	sw	s8,1112(sp)
60c00c10:	12000020 	beqz	s0,60c00c94 <animation_decoder_scene+0x370>
60c00c14:	afa60460 	sw	a2,1120(sp)
60c00c18:	00a02021 	move	a0,a1
60c00c1c:	00003021 	move	a2,zero
60c00c20:	0c300be1 	jal	60c02f84 <mmm_id_cmd>
60c00c24:	24050099 	li	a1,153
60c00c28:	3c0c60c0 	lui	t4,0x60c0
60c00c2c:	3c0b60c0 	lui	t3,0x60c0
60c00c30:	8d84401c 	lw	a0,16412(t4)
60c00c34:	25660764 	addiu	a2,t3,1892
60c00c38:	0c300be1 	jal	60c02f84 <mmm_id_cmd>
60c00c3c:	2405009c 	li	a1,156
60c00c40:	504000a0 	beqzl	v0,60c00ec4 <animation_decoder_scene+0x5a0>
60c00c44:	8ea4401c 	lw	a0,16412(s5)
60c00c48:	0c300874 	jal	60c021d0 <__errno>
60c00c4c:	3c1660c0 	lui	s6,0x60c0
60c00c50:	0c30086b 	jal	60c021ac <getpid>
60c00c54:	00408021 	move	s0,v0
60c00c58:	8e050000 	lw	a1,0(s0)
60c00c5c:	3c1960c0 	lui	t9,0x60c0
60c00c60:	3c1860c0 	lui	t8,0x60c0
60c00c64:	3c0e60c0 	lui	t6,0x60c0
60c00c68:	240f014c 	li	t7,332
60c00c6c:	25cd30c0 	addiu	t5,t6,12480
60c00c70:	2724350c 	addiu	a0,t9,13580
60c00c74:	00403021 	move	a2,v0
60c00c78:	27073368 	addiu	a3,t8,13160
60c00c7c:	3c1160c0 	lui	s1,0x60c0
60c00c80:	afaf0010 	sw	t7,16(sp)
60c00c84:	0c300bf7 	jal	60c02fdc <printf>
60c00c88:	afad0014 	sw	t5,20(sp)
60c00c8c:	afb60458 	sw	s6,1112(sp)
60c00c90:	afb10460 	sw	s1,1120(sp)
60c00c94:	3c1f60c0 	lui	ra,0x60c0
60c00c98:	27e412f4 	addiu	a0,ra,4852
60c00c9c:	0c300759 	jal	60c01d64 <register_sys_dispatcher>
60c00ca0:	24100001 	li	s0,1
60c00ca4:	10000003 	b	60c00cb4 <animation_decoder_scene+0x390>
60c00ca8:	00000000 	nop
60c00cac:	0c300756 	jal	60c01d58 <dispatch_msg>
60c00cb0:	00000000 	nop
60c00cb4:	0c300753 	jal	60c01d4c <get_msg>
60c00cb8:	27a40020 	addiu	a0,sp,32
60c00cbc:	1050fffb 	beq	v0,s0,60c00cac <animation_decoder_scene+0x388>
60c00cc0:	27a40020 	addiu	a0,sp,32
60c00cc4:	0c30075c 	jal	60c01d70 <unregister_sys_dispatcher>
60c00cc8:	3c1160c0 	lui	s1,0x60c0
60c00ccc:	1000ff4e 	b	60c00a08 <animation_decoder_scene+0xe4>
60c00cd0:	8e244014 	lw	a0,16404(s1)
60c00cd4:	2484348c 	addiu	a0,a0,13452
60c00cd8:	0c300bfa 	jal	60c02fe8 <dlopen>
60c00cdc:	24050001 	li	a1,1
60c00ce0:	1440ff23 	bnez	v0,60c00970 <animation_decoder_scene+0x4c>
60c00ce4:	ae624024 	sw	v0,16420(s3)
60c00ce8:	0c300874 	jal	60c021d0 <__errno>
60c00cec:	3c1460c0 	lui	s4,0x60c0
60c00cf0:	0c30086b 	jal	60c021ac <getpid>
60c00cf4:	00408021 	move	s0,v0
60c00cf8:	8e050000 	lw	a1,0(s0)
60c00cfc:	3c0660c0 	lui	a2,0x60c0
60c00d00:	3c0860c0 	lui	t0,0x60c0
60c00d04:	3c0760c0 	lui	a3,0x60c0
60c00d08:	24c43548 	addiu	a0,a2,13640
60c00d0c:	24090248 	li	t1,584
60c00d10:	00403021 	move	a2,v0
60c00d14:	24e73368 	addiu	a3,a3,13160
60c00d18:	250230b4 	addiu	v0,t0,12468
60c00d1c:	afa90010 	sw	t1,16(sp)
60c00d20:	0c300bf7 	jal	60c02fdc <printf>
60c00d24:	afa20014 	sw	v0,20(sp)
60c00d28:	3c1560c0 	lui	s5,0x60c0
60c00d2c:	1000ff30 	b	60c009f0 <animation_decoder_scene+0xcc>
60c00d30:	3c1760c0 	lui	s7,0x60c0
60c00d34:	0c300c03 	jal	60c0300c <sys_mem_free>
60c00d38:	3c1760c0 	lui	s7,0x60c0
60c00d3c:	8fa90460 	lw	t1,1120(sp)
60c00d40:	aee04038 	sw	zero,16440(s7)
60c00d44:	8fbf048c 	lw	ra,1164(sp)
60c00d48:	8fbe0488 	lw	s8,1160(sp)
60c00d4c:	8fb70484 	lw	s7,1156(sp)
60c00d50:	8fb60480 	lw	s6,1152(sp)
60c00d54:	8fb5047c 	lw	s5,1148(sp)
60c00d58:	8fb40478 	lw	s4,1144(sp)
60c00d5c:	8fb30474 	lw	s3,1140(sp)
60c00d60:	8fb20470 	lw	s2,1136(sp)
60c00d64:	8fb1046c 	lw	s1,1132(sp)
60c00d68:	8fb00468 	lw	s0,1128(sp)
60c00d6c:	24020001 	li	v0,1
60c00d70:	27bd0490 	addiu	sp,sp,1168
60c00d74:	03e00008 	jr	ra
60c00d78:	ad204034 	sw	zero,16436(t1)
60c00d7c:	0c300c03 	jal	60c0300c <sys_mem_free>
60c00d80:	3c1360c0 	lui	s3,0x60c0
60c00d84:	8fb40458 	lw	s4,1112(sp)
60c00d88:	ae80402c 	sw	zero,16428(s4)
60c00d8c:	1000ff3c 	b	60c00a80 <animation_decoder_scene+0x15c>
60c00d90:	ae604028 	sw	zero,16424(s3)
60c00d94:	0c300bfd 	jal	60c02ff4 <dlclose>
60c00d98:	00000000 	nop
60c00d9c:	1000ff34 	b	60c00a70 <animation_decoder_scene+0x14c>
60c00da0:	ae804020 	sw	zero,16416(s4)
60c00da4:	0c300bfd 	jal	60c02ff4 <dlclose>
60c00da8:	00000000 	nop
60c00dac:	1000ff2d 	b	60c00a64 <animation_decoder_scene+0x140>
60c00db0:	ae604024 	sw	zero,16420(s3)
60c00db4:	0c300bec 	jal	60c02fb0 <id_ipp_close>
60c00db8:	00002821 	move	a1,zero
60c00dbc:	1000ff26 	b	60c00a58 <animation_decoder_scene+0x134>
60c00dc0:	aee04018 	sw	zero,16408(s7)
60c00dc4:	0c300be4 	jal	60c02f90 <mmm_id_close>
60c00dc8:	00002821 	move	a1,zero
60c00dcc:	1000ff1f 	b	60c00a4c <animation_decoder_scene+0x128>
60c00dd0:	aea0401c 	sw	zero,16412(s5)
60c00dd4:	25443498 	addiu	a0,t2,13464
60c00dd8:	0c300bfa 	jal	60c02fe8 <dlopen>
60c00ddc:	24050001 	li	a1,1
60c00de0:	1440fee7 	bnez	v0,60c00980 <animation_decoder_scene+0x5c>
60c00de4:	ae824020 	sw	v0,16416(s4)
60c00de8:	0c300874 	jal	60c021d0 <__errno>
60c00dec:	3c1560c0 	lui	s5,0x60c0
60c00df0:	0c30086b 	jal	60c021ac <getpid>
60c00df4:	00408821 	move	s1,v0
60c00df8:	8e250000 	lw	a1,0(s1)
60c00dfc:	3c0f60c0 	lui	t7,0x60c0
60c00e00:	3c0e60c0 	lui	t6,0x60c0
60c00e04:	3c0c60c0 	lui	t4,0x60c0
60c00e08:	240d0252 	li	t5,594
60c00e0c:	258b30b4 	addiu	t3,t4,12468
60c00e10:	25e43580 	addiu	a0,t7,13696
60c00e14:	00403021 	move	a2,v0
60c00e18:	25c73368 	addiu	a3,t6,13160
60c00e1c:	afad0010 	sw	t5,16(sp)
60c00e20:	0c300bf7 	jal	60c02fdc <printf>
60c00e24:	afab0014 	sw	t3,20(sp)
60c00e28:	1000fef1 	b	60c009f0 <animation_decoder_scene+0xcc>
60c00e2c:	3c1760c0 	lui	s7,0x60c0
60c00e30:	0c300be7 	jal	60c02f9c <mmm_id_open>
60c00e34:	00002021 	move	a0,zero
60c00e38:	1440fed5 	bnez	v0,60c00990 <animation_decoder_scene+0x6c>
60c00e3c:	aea2401c 	sw	v0,16412(s5)
60c00e40:	0c300874 	jal	60c021d0 <__errno>
60c00e44:	3c1e60c0 	lui	s8,0x60c0
60c00e48:	0c30086b 	jal	60c021ac <getpid>
60c00e4c:	00408021 	move	s0,v0
60c00e50:	8e050000 	lw	a1,0(s0)
60c00e54:	3c1f60c0 	lui	ra,0x60c0
60c00e58:	3c1860c0 	lui	t8,0x60c0
60c00e5c:	271730b4 	addiu	s7,t8,12468
60c00e60:	2419025c 	li	t9,604
60c00e64:	27e435b8 	addiu	a0,ra,13752
60c00e68:	00403021 	move	a2,v0
60c00e6c:	27c73368 	addiu	a3,s8,13160
60c00e70:	afb70014 	sw	s7,20(sp)
60c00e74:	afb90010 	sw	t9,16(sp)
60c00e78:	0c300bf7 	jal	60c02fdc <printf>
60c00e7c:	3c1760c0 	lui	s7,0x60c0
60c00e80:	1000fedc 	b	60c009f4 <animation_decoder_scene+0xd0>
60c00e84:	3c0360c0 	lui	v1,0x60c0
60c00e88:	0c300874 	jal	60c021d0 <__errno>
60c00e8c:	00000000 	nop
60c00e90:	0c30086b 	jal	60c021ac <getpid>
60c00e94:	0040f021 	move	s8,v0
60c00e98:	3c0a60c0 	lui	t2,0x60c0
60c00e9c:	3c0660c0 	lui	a2,0x60c0
60c00ea0:	8fc50000 	lw	a1,0(s8)
60c00ea4:	25473368 	addiu	a3,t2,13160
60c00ea8:	3c0a60c0 	lui	t2,0x60c0
60c00eac:	24c435ec 	addiu	a0,a2,13804
60c00eb0:	2403030e 	li	v1,782
60c00eb4:	00403021 	move	a2,v0
60c00eb8:	254230ac 	addiu	v0,t2,12460
60c00ebc:	1000feca 	b	60c009e8 <animation_decoder_scene+0xc4>
60c00ec0:	afa30010 	sw	v1,16(sp)
60c00ec4:	02003021 	move	a2,s0
60c00ec8:	0c300be1 	jal	60c02f84 <mmm_id_cmd>
60c00ecc:	24050093 	li	a1,147
60c00ed0:	50400024 	beqzl	v0,60c00f64 <animation_decoder_scene+0x640>
60c00ed4:	27b00428 	addiu	s0,sp,1064
60c00ed8:	0c300874 	jal	60c021d0 <__errno>
60c00edc:	00000000 	nop
60c00ee0:	0c30086b 	jal	60c021ac <getpid>
60c00ee4:	0040f021 	move	s8,v0
60c00ee8:	8fc50000 	lw	a1,0(s8)
60c00eec:	3c0460c0 	lui	a0,0x60c0
60c00ef0:	3c0960c0 	lui	t1,0x60c0
60c00ef4:	3c0360c0 	lui	v1,0x60c0
60c00ef8:	24080161 	li	t0,353
60c00efc:	247f30c0 	addiu	ra,v1,12480
60c00f00:	24843624 	addiu	a0,a0,13860
60c00f04:	00403021 	move	a2,v0
60c00f08:	afa80010 	sw	t0,16(sp)
60c00f0c:	afbf0014 	sw	ra,20(sp)
60c00f10:	0c300bf7 	jal	60c02fdc <printf>
60c00f14:	25273368 	addiu	a3,t1,13160
60c00f18:	3c0260c0 	lui	v0,0x60c0
60c00f1c:	3c0560c0 	lui	a1,0x60c0
60c00f20:	afa20458 	sw	v0,1112(sp)
60c00f24:	1000ff5b 	b	60c00c94 <animation_decoder_scene+0x370>
60c00f28:	afa50460 	sw	a1,1120(sp)
60c00f2c:	0c300874 	jal	60c021d0 <__errno>
60c00f30:	3c1160c0 	lui	s1,0x60c0
60c00f34:	0c30086b 	jal	60c021ac <getpid>
60c00f38:	0040b021 	move	s6,v0
60c00f3c:	3c0760c0 	lui	a3,0x60c0
60c00f40:	8ec50000 	lw	a1,0(s6)
60c00f44:	3c0a60c0 	lui	t2,0x60c0
60c00f48:	24e4365c 	addiu	a0,a3,13916
60c00f4c:	00403021 	move	a2,v0
60c00f50:	24030306 	li	v1,774
60c00f54:	26273368 	addiu	a3,s1,13160
60c00f58:	254230ac 	addiu	v0,t2,12460
60c00f5c:	1000fea2 	b	60c009e8 <animation_decoder_scene+0xc4>
60c00f60:	afa30010 	sw	v1,16(sp)
60c00f64:	8ea4401c 	lw	a0,16412(s5)
60c00f68:	24050095 	li	a1,149
60c00f6c:	0c300be1 	jal	60c02f84 <mmm_id_cmd>
60c00f70:	02003021 	move	a2,s0
60c00f74:	10400015 	beqz	v0,60c00fcc <animation_decoder_scene+0x6a8>
60c00f78:	3c0d60c0 	lui	t5,0x60c0
60c00f7c:	0c300874 	jal	60c021d0 <__errno>
60c00f80:	3c1660c0 	lui	s6,0x60c0
60c00f84:	0c30086b 	jal	60c021ac <getpid>
60c00f88:	00408021 	move	s0,v0
60c00f8c:	8e050000 	lw	a1,0(s0)
60c00f90:	3c0660c0 	lui	a2,0x60c0
60c00f94:	3c0c60c0 	lui	t4,0x60c0
60c00f98:	24c436a4 	addiu	a0,a2,13988
60c00f9c:	26c73368 	addiu	a3,s6,13160
60c00fa0:	258b30c0 	addiu	t3,t4,12480
60c00fa4:	00403021 	move	a2,v0
60c00fa8:	2411016a 	li	s1,362
60c00fac:	afb10010 	sw	s1,16(sp)
60c00fb0:	0c300bf7 	jal	60c02fdc <printf>
60c00fb4:	afab0014 	sw	t3,20(sp)
60c00fb8:	3c0a60c0 	lui	t2,0x60c0
60c00fbc:	3c0760c0 	lui	a3,0x60c0
60c00fc0:	afaa0458 	sw	t2,1112(sp)
60c00fc4:	1000ff33 	b	60c00c94 <animation_decoder_scene+0x370>
60c00fc8:	afa70460 	sw	a3,1120(sp)
60c00fcc:	02002021 	move	a0,s0
60c00fd0:	0c300b66 	jal	60c02d98 <strcmp>
60c00fd4:	25a536a0 	addiu	a1,t5,13984
60c00fd8:	1440005c 	bnez	v0,60c0114c <animation_decoder_scene+0x828>
60c00fdc:	3c1860c0 	lui	t8,0x60c0
60c00fe0:	240f0001 	li	t7,1
60c00fe4:	3c0e60c0 	lui	t6,0x60c0
60c00fe8:	adcf4030 	sw	t7,16432(t6)
60c00fec:	8ede0004 	lw	s8,4(s6)
60c00ff0:	8ec50008 	lw	a1,8(s6)
60c00ff4:	3c0460c0 	lui	a0,0x60c0
60c00ff8:	73c51802 	mul	v1,s8,a1
60c00ffc:	8c884028 	lw	t0,16424(a0)
60c01000:	00034840 	sll	t1,v1,0x1
60c01004:	01238021 	addu	s0,t1,v1
60c01008:	8fbf0430 	lw	ra,1072(sp)
60c0100c:	3c0260c0 	lui	v0,0x60c0
60c01010:	0110c82b 	sltu	t9,t0,s0
60c01014:	afa4045c 	sw	a0,1116(sp)
60c01018:	aedf0000 	sw	ra,0(s6)
60c0101c:	1320000c 	beqz	t9,60c01050 <animation_decoder_scene+0x72c>
60c01020:	afa20458 	sw	v0,1112(sp)
60c01024:	8c44402c 	lw	a0,16428(v0)
60c01028:	1480005f 	bnez	a0,60c011a8 <animation_decoder_scene+0x884>
60c0102c:	00000000 	nop
60c01030:	8fab045c 	lw	t3,1116(sp)
60c01034:	02002021 	move	a0,s0
60c01038:	24050006 	li	a1,6
60c0103c:	0c300c00 	jal	60c03000 <sys_mem_allocate>
60c01040:	ad704028 	sw	s0,16424(t3)
60c01044:	8faa0458 	lw	t2,1112(sp)
60c01048:	10400042 	beqz	v0,60c01154 <animation_decoder_scene+0x830>
60c0104c:	ad42402c 	sw	v0,16428(t2)
60c01050:	3c1e60c0 	lui	s8,0x60c0
60c01054:	8fdf4038 	lw	ra,16440(s8)
60c01058:	3c0360c0 	lui	v1,0x60c0
60c0105c:	03f0c82b 	sltu	t9,ra,s0
60c01060:	1320000b 	beqz	t9,60c01090 <animation_decoder_scene+0x76c>
60c01064:	afa30460 	sw	v1,1120(sp)
60c01068:	8c644034 	lw	a0,16436(v1)
60c0106c:	14800067 	bnez	a0,60c0120c <animation_decoder_scene+0x8e8>
60c01070:	00000000 	nop
60c01074:	02002021 	move	a0,s0
60c01078:	24050006 	li	a1,6
60c0107c:	0c300c00 	jal	60c03000 <sys_mem_allocate>
60c01080:	afd04038 	sw	s0,16440(s8)
60c01084:	8fa30460 	lw	v1,1120(sp)
60c01088:	1040004e 	beqz	v0,60c011c4 <animation_decoder_scene+0x8a0>
60c0108c:	ac624034 	sw	v0,16436(v1)
60c01090:	8fac045c 	lw	t4,1116(sp)
60c01094:	8fab0458 	lw	t3,1112(sp)
60c01098:	8d854028 	lw	a1,16424(t4)
60c0109c:	8d64402c 	lw	a0,16428(t3)
60c010a0:	0c300053 	jal	60c0014c <_set_buffer>
60c010a4:	02c03021 	move	a2,s6
60c010a8:	02c03021 	move	a2,s6
60c010ac:	afb60450 	sw	s6,1104(sp)
60c010b0:	02203821 	move	a3,s1
60c010b4:	26c80040 	addiu	t0,s6,64
60c010b8:	8cce0000 	lw	t6,0(a2)
60c010bc:	8ccd0004 	lw	t5,4(a2)
60c010c0:	8cc50008 	lw	a1,8(a2)
60c010c4:	8cd6000c 	lw	s6,12(a2)
60c010c8:	24c60010 	addiu	a2,a2,16
60c010cc:	acee0000 	sw	t6,0(a3)
60c010d0:	aced0004 	sw	t5,4(a3)
60c010d4:	ace50008 	sw	a1,8(a3)
60c010d8:	acf6000c 	sw	s6,12(a3)
60c010dc:	14c8fff6 	bne	a2,t0,60c010b8 <animation_decoder_scene+0x794>
60c010e0:	24e70010 	addiu	a3,a3,16
60c010e4:	8ccf0000 	lw	t7,0(a2)
60c010e8:	8ea4401c 	lw	a0,16412(s5)
60c010ec:	24050097 	li	a1,151
60c010f0:	27a60450 	addiu	a2,sp,1104
60c010f4:	acef0000 	sw	t7,0(a3)
60c010f8:	0c300be1 	jal	60c02f84 <mmm_id_cmd>
60c010fc:	afb10454 	sw	s1,1108(sp)
60c01100:	5040fee5 	beqzl	v0,60c00c98 <animation_decoder_scene+0x374>
60c01104:	3c1f60c0 	lui	ra,0x60c0
60c01108:	0c300874 	jal	60c021d0 <__errno>
60c0110c:	241e018a 	li	s8,394
60c01110:	0c30086b 	jal	60c021ac <getpid>
60c01114:	00408021 	move	s0,v0
60c01118:	8e050000 	lw	a1,0(s0)
60c0111c:	3c0660c0 	lui	a2,0x60c0
60c01120:	3c1960c0 	lui	t9,0x60c0
60c01124:	3c1860c0 	lui	t8,0x60c0
60c01128:	24c433f8 	addiu	a0,a2,13304
60c0112c:	271130c0 	addiu	s1,t8,12480
60c01130:	00403021 	move	a2,v0
60c01134:	27273368 	addiu	a3,t9,13160
60c01138:	afbe0010 	sw	s8,16(sp)
60c0113c:	0c300bf7 	jal	60c02fdc <printf>
60c01140:	afb10014 	sw	s1,20(sp)
60c01144:	1000fed4 	b	60c00c98 <animation_decoder_scene+0x374>
60c01148:	3c1f60c0 	lui	ra,0x60c0
60c0114c:	1000ffa7 	b	60c00fec <animation_decoder_scene+0x6c8>
60c01150:	af004030 	sw	zero,16432(t8)
60c01154:	0c300874 	jal	60c021d0 <__errno>
60c01158:	00000000 	nop
60c0115c:	0c30086b 	jal	60c021ac <getpid>
60c01160:	0040f021 	move	s8,v0
60c01164:	8fc50000 	lw	a1,0(s8)
60c01168:	3c1860c0 	lui	t8,0x60c0
60c0116c:	3c0f60c0 	lui	t7,0x60c0
60c01170:	3c0d60c0 	lui	t5,0x60c0
60c01174:	00403021 	move	a2,v0
60c01178:	240e0057 	li	t6,87
60c0117c:	25b030d0 	addiu	s0,t5,12496
60c01180:	270436d8 	addiu	a0,t8,14040
60c01184:	25e73368 	addiu	a3,t7,13160
60c01188:	afae0010 	sw	t6,16(sp)
60c0118c:	0c300bf7 	jal	60c02fdc <printf>
60c01190:	afb00014 	sw	s0,20(sp)
60c01194:	8fac045c 	lw	t4,1116(sp)
60c01198:	3c0660c0 	lui	a2,0x60c0
60c0119c:	afa60460 	sw	a2,1120(sp)
60c011a0:	1000ffbb 	b	60c01090 <animation_decoder_scene+0x76c>
60c011a4:	ad804028 	sw	zero,16424(t4)
60c011a8:	0c300c03 	jal	60c0300c <sys_mem_free>
60c011ac:	00000000 	nop
60c011b0:	8fa70458 	lw	a3,1112(sp)
60c011b4:	8fa2045c 	lw	v0,1116(sp)
60c011b8:	ace0402c 	sw	zero,16428(a3)
60c011bc:	1000ff9c 	b	60c01030 <animation_decoder_scene+0x70c>
60c011c0:	ac404028 	sw	zero,16424(v0)
60c011c4:	0c300874 	jal	60c021d0 <__errno>
60c011c8:	00000000 	nop
60c011cc:	0c30086b 	jal	60c021ac <getpid>
60c011d0:	00408021 	move	s0,v0
60c011d4:	00403021 	move	a2,v0
60c011d8:	8e050000 	lw	a1,0(s0)
60c011dc:	3c0260c0 	lui	v0,0x60c0
60c011e0:	3c0460c0 	lui	a0,0x60c0
60c011e4:	3c0760c0 	lui	a3,0x60c0
60c011e8:	240a006b 	li	t2,107
60c011ec:	244930d0 	addiu	t1,v0,12496
60c011f0:	248436d8 	addiu	a0,a0,14040
60c011f4:	24e73368 	addiu	a3,a3,13160
60c011f8:	afaa0010 	sw	t2,16(sp)
60c011fc:	0c300bf7 	jal	60c02fdc <printf>
60c01200:	afa90014 	sw	t1,20(sp)
60c01204:	1000ffa2 	b	60c01090 <animation_decoder_scene+0x76c>
60c01208:	afc04038 	sw	zero,16440(s8)
60c0120c:	0c300c03 	jal	60c0300c <sys_mem_free>
60c01210:	00000000 	nop
60c01214:	8fa80460 	lw	t0,1120(sp)
60c01218:	1000ff96 	b	60c01074 <animation_decoder_scene+0x750>
60c0121c:	ad004034 	sw	zero,16436(t0)

60c01220 <_lib_deinit>:
60c01220:	27bdffe8 	addiu	sp,sp,-24
60c01224:	3c0260c0 	lui	v0,0x60c0
60c01228:	afb00010 	sw	s0,16(sp)
60c0122c:	afbf0014 	sw	ra,20(sp)
60c01230:	24504114 	addiu	s0,v0,16660
60c01234:	8e040438 	lw	a0,1080(s0)
60c01238:	14800012 	bnez	a0,60c01284 <_lib_deinit+0x64>
60c0123c:	00000000 	nop
60c01240:	8e040434 	lw	a0,1076(s0)
60c01244:	14800014 	bnez	a0,60c01298 <_lib_deinit+0x78>
60c01248:	00000000 	nop
60c0124c:	8e040430 	lw	a0,1072(s0)
60c01250:	14800016 	bnez	a0,60c012ac <_lib_deinit+0x8c>
60c01254:	00000000 	nop
60c01258:	8e04042c 	lw	a0,1068(s0)
60c0125c:	14800018 	bnez	a0,60c012c0 <_lib_deinit+0xa0>
60c01260:	00000000 	nop
60c01264:	8e040428 	lw	a0,1064(s0)
60c01268:	1480001a 	bnez	a0,60c012d4 <_lib_deinit+0xb4>
60c0126c:	00000000 	nop
60c01270:	8fbf0014 	lw	ra,20(sp)
60c01274:	8fb00010 	lw	s0,16(sp)
60c01278:	24020001 	li	v0,1
60c0127c:	03e00008 	jr	ra
60c01280:	27bd0018 	addiu	sp,sp,24
60c01284:	0c300bfd 	jal	60c02ff4 <dlclose>
60c01288:	00000000 	nop
60c0128c:	8e040434 	lw	a0,1076(s0)
60c01290:	1080ffee 	beqz	a0,60c0124c <_lib_deinit+0x2c>
60c01294:	ae000438 	sw	zero,1080(s0)
60c01298:	0c300bfd 	jal	60c02ff4 <dlclose>
60c0129c:	00000000 	nop
60c012a0:	8e040430 	lw	a0,1072(s0)
60c012a4:	1080ffec 	beqz	a0,60c01258 <_lib_deinit+0x38>
60c012a8:	ae000434 	sw	zero,1076(s0)
60c012ac:	0c300bfd 	jal	60c02ff4 <dlclose>
60c012b0:	00000000 	nop
60c012b4:	8e04042c 	lw	a0,1068(s0)
60c012b8:	1080ffea 	beqz	a0,60c01264 <_lib_deinit+0x44>
60c012bc:	ae000430 	sw	zero,1072(s0)
60c012c0:	0c300bfd 	jal	60c02ff4 <dlclose>
60c012c4:	00000000 	nop
60c012c8:	8e040428 	lw	a0,1064(s0)
60c012cc:	1080ffe8 	beqz	a0,60c01270 <_lib_deinit+0x50>
60c012d0:	ae00042c 	sw	zero,1068(s0)
60c012d4:	0c300bfd 	jal	60c02ff4 <dlclose>
60c012d8:	00000000 	nop
60c012dc:	ae000428 	sw	zero,1064(s0)
60c012e0:	8fbf0014 	lw	ra,20(sp)
60c012e4:	8fb00010 	lw	s0,16(sp)
60c012e8:	24020001 	li	v0,1
60c012ec:	03e00008 	jr	ra
60c012f0:	27bd0018 	addiu	sp,sp,24

60c012f4 <proc_sys_msg>:
60c012f4:	27bdfbe0 	addiu	sp,sp,-1056
60c012f8:	27a40010 	addiu	a0,sp,16
60c012fc:	00002821 	move	a1,zero
60c01300:	afbf0418 	sw	ra,1048(sp)
60c01304:	0c300b78 	jal	60c02de0 <memset>
60c01308:	24060404 	li	a2,1028
60c0130c:	8fbf0418 	lw	ra,1048(sp)
60c01310:	24020001 	li	v0,1
60c01314:	03e00008 	jr	ra
60c01318:	27bd0420 	addiu	sp,sp,1056

60c0131c <main>:
60c0131c:	27bdfbc0 	addiu	sp,sp,-1088
60c01320:	afb30434 	sw	s3,1076(sp)
60c01324:	00809821 	move	s3,a0
60c01328:	27a40018 	addiu	a0,sp,24
60c0132c:	afbf0438 	sw	ra,1080(sp)
60c01330:	afb20430 	sw	s2,1072(sp)
60c01334:	afb1042c 	sw	s1,1068(sp)
60c01338:	afb00428 	sw	s0,1064(sp)
60c0133c:	0c300889 	jal	60c02224 <pthread_self>
60c01340:	00a08021 	move	s0,a1
60c01344:	8fa40018 	lw	a0,24(sp)
60c01348:	27a50420 	addiu	a1,sp,1056
60c0134c:	0c300880 	jal	60c02200 <pthread_getschedparam>
60c01350:	27a60424 	addiu	a2,sp,1060
60c01354:	8fa30424 	lw	v1,1060(sp)
60c01358:	27a4001c 	addiu	a0,sp,28
60c0135c:	24620002 	addiu	v0,v1,2
60c01360:	0c300889 	jal	60c02224 <pthread_self>
60c01364:	afa20424 	sw	v0,1060(sp)
60c01368:	8fa4001c 	lw	a0,28(sp)
60c0136c:	8fa50420 	lw	a1,1056(sp)
60c01370:	0c300883 	jal	60c0220c <pthread_setschedparam>
60c01374:	27a60424 	addiu	a2,sp,1060
60c01378:	3c0460c0 	lui	a0,0x60c0
60c0137c:	24843718 	addiu	a0,a0,14104
60c01380:	24050001 	li	a1,1
60c01384:	0c300bfa 	jal	60c02fe8 <dlopen>
60c01388:	3c1260c0 	lui	s2,0x60c0
60c0138c:	26514114 	addiu	s1,s2,16660
60c01390:	10400075 	beqz	v0,60c01568 <main+0x24c>
60c01394:	ae220428 	sw	v0,1064(s1)
60c01398:	3c0560c0 	lui	a1,0x60c0
60c0139c:	24a43720 	addiu	a0,a1,14112
60c013a0:	0c300bfa 	jal	60c02fe8 <dlopen>
60c013a4:	24050001 	li	a1,1
60c013a8:	10400045 	beqz	v0,60c014c0 <main+0x1a4>
60c013ac:	ae22042c 	sw	v0,1068(s1)
60c013b0:	3c0a60c0 	lui	t2,0x60c0
60c013b4:	25443738 	addiu	a0,t2,14136
60c013b8:	0c300bfa 	jal	60c02fe8 <dlopen>
60c013bc:	24050001 	li	a1,1
60c013c0:	10400081 	beqz	v0,60c015c8 <main+0x2ac>
60c013c4:	ae220430 	sw	v0,1072(s1)
60c013c8:	3c0d60c0 	lui	t5,0x60c0
60c013cc:	25a43744 	addiu	a0,t5,14148
60c013d0:	0c300bfa 	jal	60c02fe8 <dlopen>
60c013d4:	24050001 	li	a1,1
60c013d8:	10400087 	beqz	v0,60c015f8 <main+0x2dc>
60c013dc:	ae220434 	sw	v0,1076(s1)
60c013e0:	3c1860c0 	lui	t8,0x60c0
60c013e4:	27043760 	addiu	a0,t8,14176
60c013e8:	0c300bfa 	jal	60c02fe8 <dlopen>
60c013ec:	24050001 	li	a1,1
60c013f0:	10400069 	beqz	v0,60c01598 <main+0x27c>
60c013f4:	ae220438 	sw	v0,1080(s1)
60c013f8:	02602021 	move	a0,s3
60c013fc:	02002821 	move	a1,s0
60c01400:	0c30074d 	jal	60c01d34 <applib_init>
60c01404:	00003021 	move	a2,zero
60c01408:	10400023 	beqz	v0,60c01498 <main+0x17c>
60c0140c:	00000000 	nop
60c01410:	0c30073b 	jal	60c01cec <sys_forbid_screensaver>
60c01414:	24040001 	li	a0,1
60c01418:	0c30073e 	jal	60c01cf8 <sys_forbid_auto_standby>
60c0141c:	24040001 	li	a0,1
60c01420:	0c30076b 	jal	60c01dac <sys_get_app_theme_res_dir>
60c01424:	27b30020 	addiu	s3,sp,32
60c01428:	3c0b60c0 	lui	t3,0x60c0
60c0142c:	3c0660c0 	lui	a2,0x60c0
60c01430:	24c5378c 	addiu	a1,a2,14220
60c01434:	25673784 	addiu	a3,t3,14212
60c01438:	00403021 	move	a2,v0
60c0143c:	0c3008b5 	jal	60c022d4 <sprintf>
60c01440:	02602021 	move	a0,s3
60c01444:	0c300734 	jal	60c01cd0 <open_style_file>
60c01448:	02602021 	move	a0,s3
60c0144c:	1040007a 	beqz	v0,60c01638 <main+0x31c>
60c01450:	ae220440 	sw	v0,1088(s1)
60c01454:	0c300008 	jal	60c00020 <animation_cfg_read_start_mode>
60c01458:	00000000 	nop
60c0145c:	8e454114 	lw	a1,16660(s2)
60c01460:	10a00071 	beqz	a1,60c01628 <main+0x30c>
60c01464:	3c1260c0 	lui	s2,0x60c0
60c01468:	3c1960c0 	lui	t9,0x60c0
60c0146c:	0c300249 	jal	60c00924 <animation_decoder_scene>
60c01470:	2724412c 	addiu	a0,t9,16684
60c01474:	8e240440 	lw	a0,1088(s1)
60c01478:	14800081 	bnez	a0,60c01680 <main+0x364>
60c0147c:	00000000 	nop
60c01480:	0c30073b 	jal	60c01cec <sys_forbid_screensaver>
60c01484:	00002021 	move	a0,zero
60c01488:	0c30073e 	jal	60c01cf8 <sys_forbid_auto_standby>
60c0148c:	00002021 	move	a0,zero
60c01490:	0c300750 	jal	60c01d40 <applib_quit>
60c01494:	00000000 	nop
60c01498:	0c300488 	jal	60c01220 <_lib_deinit>
60c0149c:	00000000 	nop
60c014a0:	8fbf0438 	lw	ra,1080(sp)
60c014a4:	8fb30434 	lw	s3,1076(sp)
60c014a8:	8fb20430 	lw	s2,1072(sp)
60c014ac:	8fb1042c 	lw	s1,1068(sp)
60c014b0:	8fb00428 	lw	s0,1064(sp)
60c014b4:	00001021 	move	v0,zero
60c014b8:	03e00008 	jr	ra
60c014bc:	27bd0440 	addiu	sp,sp,1088
60c014c0:	0c300874 	jal	60c021d0 <__errno>
60c014c4:	00000000 	nop
60c014c8:	0c30086b 	jal	60c021ac <getpid>
60c014cc:	00408821 	move	s1,v0
60c014d0:	3c0960c0 	lui	t1,0x60c0
60c014d4:	3c0860c0 	lui	t0,0x60c0
60c014d8:	8e250000 	lw	a1,0(s1)
60c014dc:	25243798 	addiu	a0,t1,14232
60c014e0:	00403021 	move	a2,v0
60c014e4:	250737d4 	addiu	a3,t0,14292
60c014e8:	2403003e 	li	v1,62
60c014ec:	3c0a60c0 	lui	t2,0x60c0
60c014f0:	254930e8 	addiu	t1,t2,12520
60c014f4:	afa30010 	sw	v1,16(sp)
60c014f8:	0c300bf7 	jal	60c02fdc <printf>
60c014fc:	afa90014 	sw	t1,20(sp)
60c01500:	0c300488 	jal	60c01220 <_lib_deinit>
60c01504:	00000000 	nop
60c01508:	0c300874 	jal	60c021d0 <__errno>
60c0150c:	00000000 	nop
60c01510:	0c30086b 	jal	60c021ac <getpid>
60c01514:	00408821 	move	s1,v0
60c01518:	8e250000 	lw	a1,0(s1)
60c0151c:	3c0360c0 	lui	v1,0x60c0
60c01520:	3c0460c0 	lui	a0,0x60c0
60c01524:	3c0760c0 	lui	a3,0x60c0
60c01528:	00403021 	move	a2,v0
60c0152c:	240800b3 	li	t0,179
60c01530:	246230e0 	addiu	v0,v1,12512
60c01534:	248437f0 	addiu	a0,a0,14320
60c01538:	24e737d4 	addiu	a3,a3,14292
60c0153c:	afa80010 	sw	t0,16(sp)
60c01540:	0c300bf7 	jal	60c02fdc <printf>
60c01544:	afa20014 	sw	v0,20(sp)
60c01548:	00001021 	move	v0,zero
60c0154c:	8fbf0438 	lw	ra,1080(sp)
60c01550:	8fb30434 	lw	s3,1076(sp)
60c01554:	8fb20430 	lw	s2,1072(sp)
60c01558:	8fb1042c 	lw	s1,1068(sp)
60c0155c:	8fb00428 	lw	s0,1064(sp)
60c01560:	03e00008 	jr	ra
60c01564:	27bd0440 	addiu	sp,sp,1088
60c01568:	0c300874 	jal	60c021d0 <__errno>
60c0156c:	00000000 	nop
60c01570:	0c30086b 	jal	60c021ac <getpid>
60c01574:	00408021 	move	s0,v0
60c01578:	3c0660c0 	lui	a2,0x60c0
60c0157c:	3c0760c0 	lui	a3,0x60c0
60c01580:	8e050000 	lw	a1,0(s0)
60c01584:	24c4382c 	addiu	a0,a2,14380
60c01588:	24e737d4 	addiu	a3,a3,14292
60c0158c:	00403021 	move	a2,v0
60c01590:	1000ffd6 	b	60c014ec <main+0x1d0>
60c01594:	24030037 	li	v1,55
60c01598:	0c300874 	jal	60c021d0 <__errno>
60c0159c:	00000000 	nop
60c015a0:	0c30086b 	jal	60c021ac <getpid>
60c015a4:	00408021 	move	s0,v0
60c015a8:	3c1f60c0 	lui	ra,0x60c0
60c015ac:	3c1960c0 	lui	t9,0x60c0
60c015b0:	8e050000 	lw	a1,0(s0)
60c015b4:	27e43864 	addiu	a0,ra,14436
60c015b8:	00403021 	move	a2,v0
60c015bc:	272737d4 	addiu	a3,t9,14292
60c015c0:	1000ffca 	b	60c014ec <main+0x1d0>
60c015c4:	24030053 	li	v1,83
60c015c8:	0c300874 	jal	60c021d0 <__errno>
60c015cc:	00000000 	nop
60c015d0:	0c30086b 	jal	60c021ac <getpid>
60c015d4:	00409021 	move	s2,v0
60c015d8:	3c0c60c0 	lui	t4,0x60c0
60c015dc:	3c0b60c0 	lui	t3,0x60c0
60c015e0:	8e450000 	lw	a1,0(s2)
60c015e4:	258438a0 	addiu	a0,t4,14496
60c015e8:	00403021 	move	a2,v0
60c015ec:	256737d4 	addiu	a3,t3,14292
60c015f0:	1000ffbe 	b	60c014ec <main+0x1d0>
60c015f4:	24030045 	li	v1,69
60c015f8:	0c300874 	jal	60c021d0 <__errno>
60c015fc:	00000000 	nop
60c01600:	0c30086b 	jal	60c021ac <getpid>
60c01604:	00409821 	move	s3,v0
60c01608:	3c0f60c0 	lui	t7,0x60c0
60c0160c:	3c0e60c0 	lui	t6,0x60c0
60c01610:	8e650000 	lw	a1,0(s3)
60c01614:	25e438dc 	addiu	a0,t7,14556
60c01618:	00403021 	move	a2,v0
60c0161c:	25c737d4 	addiu	a3,t6,14292
60c01620:	1000ffb2 	b	60c014ec <main+0x1d0>
60c01624:	2403004c 	li	v1,76
60c01628:	0c300605 	jal	60c01814 <animation_res_scene>
60c0162c:	26444118 	addiu	a0,s2,16664
60c01630:	1000ff91 	b	60c01478 <main+0x15c>
60c01634:	8e240440 	lw	a0,1088(s1)
60c01638:	0c300874 	jal	60c021d0 <__errno>
60c0163c:	00000000 	nop
60c01640:	0c30086b 	jal	60c021ac <getpid>
60c01644:	00408021 	move	s0,v0
60c01648:	8e050000 	lw	a1,0(s0)
60c0164c:	3c1860c0 	lui	t8,0x60c0
60c01650:	3c0f60c0 	lui	t7,0x60c0
60c01654:	3c0d60c0 	lui	t5,0x60c0
60c01658:	240e0085 	li	t6,133
60c0165c:	25ac30f4 	addiu	t4,t5,12532
60c01660:	27043918 	addiu	a0,t8,14616
60c01664:	00403021 	move	a2,v0
60c01668:	25e737d4 	addiu	a3,t7,14292
60c0166c:	afae0010 	sw	t6,16(sp)
60c01670:	0c300bf7 	jal	60c02fdc <printf>
60c01674:	afac0014 	sw	t4,20(sp)
60c01678:	1000ff76 	b	60c01454 <main+0x138>
60c0167c:	00000000 	nop
60c01680:	0c300724 	jal	60c01c90 <close_style_file>
60c01684:	00000000 	nop
60c01688:	1000ff7d 	b	60c01480 <main+0x164>
60c0168c:	ae200440 	sw	zero,1088(s1)

60c01690 <res_load_style>:
60c01690:	27bdfbd8 	addiu	sp,sp,-1064
60c01694:	afb20420 	sw	s2,1056(sp)
60c01698:	afb1041c 	sw	s1,1052(sp)
60c0169c:	00809021 	move	s2,a0
60c016a0:	afbf0424 	sw	ra,1060(sp)
60c016a4:	0c300765 	jal	60c01d94 <sty_get_view_rotation>
60c016a8:	afb00418 	sw	s0,1048(sp)
60c016ac:	384600b4 	xori	a2,v0,0xb4
60c016b0:	2cc30001 	sltiu	v1,a2,1
60c016b4:	2c440001 	sltiu	a0,v0,1
60c016b8:	00408821 	move	s1,v0
60c016bc:	3c05906c 	lui	a1,0x906c
60c016c0:	00831025 	or	v0,a0,v1
60c016c4:	1040002c 	beqz	v0,60c01778 <res_load_style+0xe8>
60c016c8:	34a5a0b4 	ori	a1,a1,0xa0b4
60c016cc:	3c0760c0 	lui	a3,0x60c0
60c016d0:	0c300728 	jal	60c01ca0 <load_scene>
60c016d4:	8ce44554 	lw	a0,17748(a3)
60c016d8:	00408021 	move	s0,v0
60c016dc:	1040002e 	beqz	v0,60c01798 <res_load_style+0x108>
60c016e0:	00402021 	move	a0,v0
60c016e4:	0c300762 	jal	60c01d88 <sty_set_app_scene>
60c016e8:	00000000 	nop
60c016ec:	ae500004 	sw	s0,4(s2)
60c016f0:	82050007 	lb	a1,7(s0)
60c016f4:	82040005 	lb	a0,5(s0)
60c016f8:	92030004 	lbu	v1,4(s0)
60c016fc:	92020006 	lbu	v0,6(s0)
60c01700:	0004fa00 	sll	ra,a0,0x8
60c01704:	00053200 	sll	a2,a1,0x8
60c01708:	03e32025 	or	a0,ra,v1
60c0170c:	0c300744 	jal	60c01d10 <sty_set_screen_size>
60c01710:	00c22825 	or	a1,a2,v0
60c01714:	0c300768 	jal	60c01da0 <sty_set_screen_rotation>
60c01718:	02202021 	move	a0,s1
60c0171c:	0c30076b 	jal	60c01dac <sys_get_app_theme_res_dir>
60c01720:	3c1169cb 	lui	s1,0x69cb
60c01724:	3c1960c0 	lui	t9,0x60c0
60c01728:	3c1860c0 	lui	t8,0x60c0
60c0172c:	27253958 	addiu	a1,t9,14680
60c01730:	00403021 	move	a2,v0
60c01734:	27073784 	addiu	a3,t8,14212
60c01738:	0c3008b5 	jal	60c022d4 <sprintf>
60c0173c:	27a40018 	addiu	a0,sp,24
60c01740:	0c300bc0 	jal	60c02f00 <gui_open_ui_res>
60c01744:	27a40018 	addiu	a0,sp,24
60c01748:	3c0f60c0 	lui	t7,0x60c0
60c0174c:	362595ee 	ori	a1,s1,0x95ee
60c01750:	14400023 	bnez	v0,60c017e0 <res_load_style+0x150>
60c01754:	ade24108 	sw	v0,16648(t7)
60c01758:	00001821 	move	v1,zero
60c0175c:	8fbf0424 	lw	ra,1060(sp)
60c01760:	8fb20420 	lw	s2,1056(sp)
60c01764:	8fb1041c 	lw	s1,1052(sp)
60c01768:	8fb00418 	lw	s0,1048(sp)
60c0176c:	00601021 	move	v0,v1
60c01770:	03e00008 	jr	ra
60c01774:	27bd0428 	addiu	sp,sp,1064
60c01778:	3c0960c0 	lui	t1,0x60c0
60c0177c:	8d244554 	lw	a0,17748(t1)
60c01780:	3c08ee29 	lui	t0,0xee29
60c01784:	0c300728 	jal	60c01ca0 <load_scene>
60c01788:	35055ec8 	ori	a1,t0,0x5ec8
60c0178c:	00408021 	move	s0,v0
60c01790:	1440ffd4 	bnez	v0,60c016e4 <res_load_style+0x54>
60c01794:	00402021 	move	a0,v0
60c01798:	0c300874 	jal	60c021d0 <__errno>
60c0179c:	00000000 	nop
60c017a0:	0c30086b 	jal	60c021ac <getpid>
60c017a4:	00408021 	move	s0,v0
60c017a8:	8e050000 	lw	a1,0(s0)
60c017ac:	3c0e60c0 	lui	t6,0x60c0
60c017b0:	3c0d60c0 	lui	t5,0x60c0
60c017b4:	3c0b60c0 	lui	t3,0x60c0
60c017b8:	240c0068 	li	t4,104
60c017bc:	256a30fc 	addiu	t2,t3,12540
60c017c0:	25c433c0 	addiu	a0,t6,13248
60c017c4:	00403021 	move	a2,v0
60c017c8:	25a73964 	addiu	a3,t5,14692
60c017cc:	afac0010 	sw	t4,16(sp)
60c017d0:	0c300bf7 	jal	60c02fdc <printf>
60c017d4:	afaa0014 	sw	t2,20(sp)
60c017d8:	1000ffe0 	b	60c0175c <res_load_style+0xcc>
60c017dc:	00001821 	move	v1,zero
60c017e0:	0c300730 	jal	60c01cc0 <get_scene_child>
60c017e4:	8e440004 	lw	a0,4(s2)
60c017e8:	ae420010 	sw	v0,16(s2)
60c017ec:	24030001 	li	v1,1
60c017f0:	8fbf0424 	lw	ra,1060(sp)
60c017f4:	8fb20420 	lw	s2,1056(sp)
60c017f8:	8fb1041c 	lw	s1,1052(sp)
60c017fc:	8fb00418 	lw	s0,1048(sp)
60c01800:	00601021 	move	v0,v1
60c01804:	03e00008 	jr	ra
60c01808:	27bd0428 	addiu	sp,sp,1064

60c0180c <_callback>:
60c0180c:	08300bcc 	j	60c02f30 <gui_wm_default_callback>
60c01810:	00000000 	nop

60c01814 <animation_res_scene>:
60c01814:	27bdfb88 	addiu	sp,sp,-1144
60c01818:	afb10454 	sw	s1,1108(sp)
60c0181c:	00002821 	move	a1,zero
60c01820:	00808821 	move	s1,a0
60c01824:	24060014 	li	a2,20
60c01828:	afbf0474 	sw	ra,1140(sp)
60c0182c:	afb50464 	sw	s5,1124(sp)
60c01830:	afbe0470 	sw	s8,1136(sp)
60c01834:	afb7046c 	sw	s7,1132(sp)
60c01838:	afb60468 	sw	s6,1128(sp)
60c0183c:	afb40460 	sw	s4,1120(sp)
60c01840:	afb3045c 	sw	s3,1116(sp)
60c01844:	afb20458 	sw	s2,1112(sp)
60c01848:	0c300b78 	jal	60c02de0 <memset>
60c0184c:	afb00450 	sw	s0,1104(sp)
60c01850:	0c3005a4 	jal	60c01690 <res_load_style>
60c01854:	02202021 	move	a0,s1
60c01858:	1440003d 	bnez	v0,60c01950 <animation_res_scene+0x13c>
60c0185c:	0040a821 	move	s5,v0
60c01860:	0c300874 	jal	60c021d0 <__errno>
60c01864:	00000000 	nop
60c01868:	0c30086b 	jal	60c021ac <getpid>
60c0186c:	00408021 	move	s0,v0
60c01870:	8e050000 	lw	a1,0(s0)
60c01874:	3c0860c0 	lui	t0,0x60c0
60c01878:	3c0460c0 	lui	a0,0x60c0
60c0187c:	3c0760c0 	lui	a3,0x60c0
60c01880:	240900dd 	li	t1,221
60c01884:	2503311c 	addiu	v1,t0,12572
60c01888:	2484397c 	addiu	a0,a0,14716
60c0188c:	00403021 	move	a2,v0
60c01890:	24e73964 	addiu	a3,a3,14692
60c01894:	afa90010 	sw	t1,16(sp)
60c01898:	0c300bf7 	jal	60c02fdc <printf>
60c0189c:	afa30014 	sw	v1,20(sp)
60c018a0:	3c0260c0 	lui	v0,0x60c0
60c018a4:	afa2044c 	sw	v0,1100(sp)
60c018a8:	0c300874 	jal	60c021d0 <__errno>
60c018ac:	3c1760c0 	lui	s7,0x60c0
60c018b0:	0c30086b 	jal	60c021ac <getpid>
60c018b4:	0040f021 	move	s8,v0
60c018b8:	3c1660c0 	lui	s6,0x60c0
60c018bc:	8fc50000 	lw	a1,0(s8)
60c018c0:	3c1260c0 	lui	s2,0x60c0
60c018c4:	241401b6 	li	s4,438
60c018c8:	26553108 	addiu	s5,s2,12552
60c018cc:	26e439b8 	addiu	a0,s7,14776
60c018d0:	00403021 	move	a2,v0
60c018d4:	26c73964 	addiu	a3,s6,14692
60c018d8:	afb40010 	sw	s4,16(sp)
60c018dc:	0c300bf7 	jal	60c02fdc <printf>
60c018e0:	afb50014 	sw	s5,20(sp)
60c018e4:	8e240008 	lw	a0,8(s1)
60c018e8:	18800005 	blez	a0,60c01900 <animation_res_scene+0xec>
60c018ec:	00000000 	nop
60c018f0:	0c300bd5 	jal	60c02f54 <gui_wm_delete_window>
60c018f4:	00000000 	nop
60c018f8:	2405ffff 	li	a1,-1
60c018fc:	ae250008 	sw	a1,8(s1)
60c01900:	0c30072c 	jal	60c01cb0 <free_scene>
60c01904:	8e240004 	lw	a0,4(s1)
60c01908:	8fb8044c 	lw	t8,1100(sp)
60c0190c:	ae200004 	sw	zero,4(s1)
60c01910:	0c300bc3 	jal	60c02f0c <gui_close_resource_file>
60c01914:	8f044108 	lw	a0,16648(t8)
60c01918:	8fb1044c 	lw	s1,1100(sp)
60c0191c:	8fbf0474 	lw	ra,1140(sp)
60c01920:	ae204108 	sw	zero,16648(s1)
60c01924:	8fbe0470 	lw	s8,1136(sp)
60c01928:	8fb7046c 	lw	s7,1132(sp)
60c0192c:	8fb60468 	lw	s6,1128(sp)
60c01930:	8fb50464 	lw	s5,1124(sp)
60c01934:	8fb40460 	lw	s4,1120(sp)
60c01938:	8fb3045c 	lw	s3,1116(sp)
60c0193c:	8fb20458 	lw	s2,1112(sp)
60c01940:	8fb10454 	lw	s1,1108(sp)
60c01944:	8fb00450 	lw	s0,1104(sp)
60c01948:	03e00008 	jr	ra
60c0194c:	27bd0478 	addiu	sp,sp,1144
60c01950:	8e3e0004 	lw	s8,4(s1)
60c01954:	3c0b60c0 	lui	t3,0x60c0
60c01958:	83d60007 	lb	s6,7(s8)
60c0195c:	83d90001 	lb	t9,1(s8)
60c01960:	83d80003 	lb	t8,3(s8)
60c01964:	83d70005 	lb	s7,5(s8)
60c01968:	93d40000 	lbu	s4,0(s8)
60c0196c:	93d20002 	lbu	s2,2(s8)
60c01970:	93cf0004 	lbu	t7,4(s8)
60c01974:	93ce0006 	lbu	t6,6(s8)
60c01978:	00199a00 	sll	s3,t9,0x8
60c0197c:	00182a00 	sll	a1,t8,0x8
60c01980:	00166a00 	sll	t5,s6,0x8
60c01984:	00173200 	sll	a2,s7,0x8
60c01988:	240c0002 	li	t4,2
60c0198c:	256a180c 	addiu	t2,t3,6156
60c01990:	02742025 	or	a0,s3,s4
60c01994:	00b22825 	or	a1,a1,s2
60c01998:	00cf3025 	or	a2,a2,t7
60c0199c:	01ae3825 	or	a3,t5,t6
60c019a0:	afac0010 	sw	t4,16(sp)
60c019a4:	afaa0014 	sw	t2,20(sp)
60c019a8:	0c300bcf 	jal	60c02f3c <gui_wm_create_window>
60c019ac:	afa00018 	sw	zero,24(sp)
60c019b0:	0440001f 	bltz	v0,60c01a30 <animation_res_scene+0x21c>
60c019b4:	ae220008 	sw	v0,8(s1)
60c019b8:	0c300bd8 	jal	60c02f60 <gui_dc_get>
60c019bc:	00402021 	move	a0,v0
60c019c0:	18400078 	blez	v0,60c01ba4 <animation_res_scene+0x390>
60c019c4:	ae22000c 	sw	v0,12(s1)
60c019c8:	8e240008 	lw	a0,8(s1)
60c019cc:	0c300bd2 	jal	60c02f48 <gui_wm_set_focus>
60c019d0:	00009021 	move	s2,zero
60c019d4:	8e2e0010 	lw	t6,16(s1)
60c019d8:	3c0660c0 	lui	a2,0x60c0
60c019dc:	afa00448 	sw	zero,1096(sp)
60c019e0:	15c00025 	bnez	t6,60c01a78 <animation_res_scene+0x264>
60c019e4:	afa6044c 	sw	a2,1100(sp)
60c019e8:	0c30075f 	jal	60c01d7c <exit_msg_loop>
60c019ec:	00000000 	nop
60c019f0:	12a0ffad 	beqz	s5,60c018a8 <animation_res_scene+0x94>
60c019f4:	3c0f60c0 	lui	t7,0x60c0
60c019f8:	0c300759 	jal	60c01d64 <register_sys_dispatcher>
60c019fc:	25e412f4 	addiu	a0,t7,4852
60c01a00:	10000003 	b	60c01a10 <animation_res_scene+0x1fc>
60c01a04:	24100001 	li	s0,1
60c01a08:	0c300756 	jal	60c01d58 <dispatch_msg>
60c01a0c:	00000000 	nop
60c01a10:	0c300753 	jal	60c01d4c <get_msg>
60c01a14:	27a40020 	addiu	a0,sp,32
60c01a18:	1050fffb 	beq	v0,s0,60c01a08 <animation_res_scene+0x1f4>
60c01a1c:	27a40020 	addiu	a0,sp,32
60c01a20:	0c30075c 	jal	60c01d70 <unregister_sys_dispatcher>
60c01a24:	00000000 	nop
60c01a28:	1000ffaf 	b	60c018e8 <animation_res_scene+0xd4>
60c01a2c:	8e240008 	lw	a0,8(s1)
60c01a30:	0c300874 	jal	60c021d0 <__errno>
60c01a34:	3c1560c0 	lui	s5,0x60c0
60c01a38:	0c30086b 	jal	60c021ac <getpid>
60c01a3c:	00408021 	move	s0,v0
60c01a40:	00403021 	move	a2,v0
60c01a44:	8e050000 	lw	a1,0(s0)
60c01a48:	3c0960c0 	lui	t1,0x60c0
60c01a4c:	3c0860c0 	lui	t0,0x60c0
60c01a50:	3c0260c0 	lui	v0,0x60c0
60c01a54:	240300e8 	li	v1,232
60c01a58:	245f311c 	addiu	ra,v0,12572
60c01a5c:	2524365c 	addiu	a0,t1,13916
60c01a60:	afa30010 	sw	v1,16(sp)
60c01a64:	afbf0014 	sw	ra,20(sp)
60c01a68:	0c300bf7 	jal	60c02fdc <printf>
60c01a6c:	25073964 	addiu	a3,t0,14692
60c01a70:	1000ff8d 	b	60c018a8 <animation_res_scene+0x94>
60c01a74:	afb5044c 	sw	s5,1100(sp)
60c01a78:	3c0f60c0 	lui	t7,0x60c0
60c01a7c:	25e439f0 	addiu	a0,t7,14832
60c01a80:	24050002 	li	a1,2
60c01a84:	0c3008aa 	jal	60c022a8 <open>
60c01a88:	00003021 	move	a2,zero
60c01a8c:	04400058 	bltz	v0,60c01bf0 <animation_res_scene+0x3dc>
60c01a90:	0040a021 	move	s4,v0
60c01a94:	00402021 	move	a0,v0
60c01a98:	24054663 	li	a1,18019
60c01a9c:	0c3008a7 	jal	60c0229c <ioctl>
60c01aa0:	27a60448 	addiu	a2,sp,1096
60c01aa4:	04400064 	bltz	v0,60c01c38 <animation_res_scene+0x424>
60c01aa8:	00409821 	move	s3,v0
60c01aac:	8e2c0010 	lw	t4,16(s1)
60c01ab0:	3c0d60c0 	lui	t5,0x60c0
60c01ab4:	afad044c 	sw	t5,1100(sp)
60c01ab8:	918b0013 	lbu	t3,19(t4)
60c01abc:	91870012 	lbu	a3,18(t4)
60c01ac0:	000b5200 	sll	t2,t3,0x8
60c01ac4:	0147b025 	or	s6,t2,a3
60c01ac8:	12c00032 	beqz	s6,60c01b94 <animation_res_scene+0x380>
60c01acc:	00000000 	nop
60c01ad0:	27be0428 	addiu	s8,sp,1064
60c01ad4:	27b70438 	addiu	s7,sp,1080
60c01ad8:	0c300c0b 	jal	60c0302c <get_ab_timer>
60c01adc:	00000000 	nop
60c01ae0:	8e240010 	lw	a0,16(s1)
60c01ae4:	3245ffff 	andi	a1,s2,0xffff
60c01ae8:	03c03021 	move	a2,s8
60c01aec:	8fb00448 	lw	s0,1096(sp)
60c01af0:	0c300737 	jal	60c01cdc <get_picregion_frame>
60c01af4:	00409821 	move	s3,v0
60c01af8:	8e230004 	lw	v1,4(s1)
60c01afc:	8fa9044c 	lw	t1,1100(sp)
60c01b00:	80620007 	lb	v0,7(v1)
60c01b04:	80680005 	lb	t0,5(v1)
60c01b08:	90660006 	lbu	a2,6(v1)
60c01b0c:	907f0004 	lbu	ra,4(v1)
60c01b10:	0008ca00 	sll	t9,t0,0x8
60c01b14:	0002c200 	sll	t8,v0,0x8
60c01b18:	03062825 	or	a1,t8,a2
60c01b1c:	033f7825 	or	t7,t9,ra
60c01b20:	71e57002 	mul	t6,t7,a1
60c01b24:	8d244108 	lw	a0,16648(t1)
60c01b28:	97a50436 	lhu	a1,1078(sp)
60c01b2c:	02003021 	move	a2,s0
60c01b30:	000e3840 	sll	a3,t6,0x1
60c01b34:	0c300bc6 	jal	60c02f18 <gui_load_bitmap_into_buffer>
60c01b38:	afb70010 	sw	s7,16(sp)
60c01b3c:	02802021 	move	a0,s4
60c01b40:	24054666 	li	a1,18022
60c01b44:	00003021 	move	a2,zero
60c01b48:	0c3008a7 	jal	60c0229c <ioctl>
60c01b4c:	26520001 	addiu	s2,s2,1
60c01b50:	04400010 	bltz	v0,60c01b94 <animation_res_scene+0x380>
60c01b54:	00000000 	nop
60c01b58:	0c300c0b 	jal	60c0302c <get_ab_timer>
60c01b5c:	241003e8 	li	s0,1000
60c01b60:	00537023 	subu	t6,v0,s3
60c01b64:	71d06802 	mul	t5,t6,s0
60c01b68:	3c0a0001 	lui	t2,0x1
60c01b6c:	340cc350 	li	t4,0xc350
60c01b70:	018d2023 	subu	a0,t4,t5
60c01b74:	354b387f 	ori	t3,t2,0x387f
60c01b78:	0164382a 	slt	a3,t3,a0
60c01b7c:	35533880 	ori	s3,t2,0x3880
60c01b80:	0c3008a1 	jal	60c02284 <usleep>
60c01b84:	0267200a 	movz	a0,s3,a3
60c01b88:	0256202a 	slt	a0,s2,s6
60c01b8c:	1480ffd2 	bnez	a0,60c01ad8 <animation_res_scene+0x2c4>
60c01b90:	00000000 	nop
60c01b94:	0c3008a4 	jal	60c02290 <close>
60c01b98:	02802021 	move	a0,s4
60c01b9c:	1000ff92 	b	60c019e8 <animation_res_scene+0x1d4>
60c01ba0:	00000000 	nop
60c01ba4:	0c300874 	jal	60c021d0 <__errno>
60c01ba8:	00000000 	nop
60c01bac:	0c30086b 	jal	60c021ac <getpid>
60c01bb0:	00409021 	move	s2,v0
60c01bb4:	8e450000 	lw	a1,0(s2)
60c01bb8:	3c0d60c0 	lui	t5,0x60c0
60c01bbc:	3c0b60c0 	lui	t3,0x60c0
60c01bc0:	3c0460c0 	lui	a0,0x60c0
60c01bc4:	25a73964 	addiu	a3,t5,14692
60c01bc8:	240c00f0 	li	t4,240
60c01bcc:	256a311c 	addiu	t2,t3,12572
60c01bd0:	248435ec 	addiu	a0,a0,13804
60c01bd4:	00403021 	move	a2,v0
60c01bd8:	afac0010 	sw	t4,16(sp)
60c01bdc:	0c300bf7 	jal	60c02fdc <printf>
60c01be0:	afaa0014 	sw	t2,20(sp)
60c01be4:	3c0760c0 	lui	a3,0x60c0
60c01be8:	1000ff2f 	b	60c018a8 <animation_res_scene+0x94>
60c01bec:	afa7044c 	sw	a3,1100(sp)
60c01bf0:	0c300874 	jal	60c021d0 <__errno>
60c01bf4:	3c1760c0 	lui	s7,0x60c0
60c01bf8:	0c30086b 	jal	60c021ac <getpid>
60c01bfc:	0040f021 	move	s8,v0
60c01c00:	3c1460c0 	lui	s4,0x60c0
60c01c04:	8fc50000 	lw	a1,0(s8)
60c01c08:	3c1860c0 	lui	t8,0x60c0
60c01c0c:	270439f8 	addiu	a0,t8,14840
60c01c10:	00403021 	move	a2,v0
60c01c14:	26e73964 	addiu	a3,s7,14692
60c01c18:	2416017c 	li	s6,380
60c01c1c:	26933124 	addiu	s3,s4,12580
60c01c20:	afb60010 	sw	s6,16(sp)
60c01c24:	0c300bf7 	jal	60c02fdc <printf>
60c01c28:	afb30014 	sw	s3,20(sp)
60c01c2c:	3c0560c0 	lui	a1,0x60c0
60c01c30:	1000ff6d 	b	60c019e8 <animation_res_scene+0x1d4>
60c01c34:	afa5044c 	sw	a1,1100(sp)
60c01c38:	0c300874 	jal	60c021d0 <__errno>
60c01c3c:	00000000 	nop
60c01c40:	0c30086b 	jal	60c021ac <getpid>
60c01c44:	00408021 	move	s0,v0
60c01c48:	00403021 	move	a2,v0
60c01c4c:	8e050000 	lw	a1,0(s0)
60c01c50:	3c0960c0 	lui	t1,0x60c0
60c01c54:	3c0860c0 	lui	t0,0x60c0
60c01c58:	3c0260c0 	lui	v0,0x60c0
60c01c5c:	25243a34 	addiu	a0,t1,14900
60c01c60:	24030183 	li	v1,387
60c01c64:	245f3124 	addiu	ra,v0,12580
60c01c68:	25073964 	addiu	a3,t0,14692
60c01c6c:	afa30010 	sw	v1,16(sp)
60c01c70:	afbf0014 	sw	ra,20(sp)
60c01c74:	0c300bf7 	jal	60c02fdc <printf>
60c01c78:	afb30018 	sw	s3,24(sp)
60c01c7c:	0c3008a4 	jal	60c02290 <close>
60c01c80:	02802021 	move	a0,s4
60c01c84:	3c1960c0 	lui	t9,0x60c0
60c01c88:	1000ff57 	b	60c019e8 <animation_res_scene+0x1d4>
60c01c8c:	afb9044c 	sw	t9,1100(sp)

60c01c90 <close_style_file>:
60c01c90:	3c03000d 	lui	v1,0xd
60c01c94:	34630001 	ori	v1,v1,0x1
60c01c98:	0000000c 	syscall	# syscall 0x000d0001 close_style_file
60c01c9c:	00000000 	nop

60c01ca0 <load_scene>:
60c01ca0:	3c03000d 	lui	v1,0xd
60c01ca4:	34630002 	ori	v1,v1,0x2
60c01ca8:	0000000c 	syscall	# syscall 0x000d0002 load_scene
60c01cac:	00000000 	nop

60c01cb0 <free_scene>:
60c01cb0:	3c03000d 	lui	v1,0xd
60c01cb4:	34630003 	ori	v1,v1,0x3
60c01cb8:	0000000c 	syscall	# syscall 0x000d0003 free_scene
60c01cbc:	00000000 	nop

60c01cc0 <get_scene_child>:
60c01cc0:	3c03000d 	lui	v1,0xd
60c01cc4:	34630004 	ori	v1,v1,0x4
60c01cc8:	0000000c 	syscall	# syscall 0x000d0004 get_scene_child
60c01ccc:	00000000 	nop

60c01cd0 <open_style_file>:
60c01cd0:	3c03000d 	lui	v1,0xd
60c01cd4:	0000000c 	syscall	# syscall 0x000d0000 open_style_file
60c01cd8:	00000000 	nop

60c01cdc <get_picregion_frame>:
60c01cdc:	3c03000d 	lui	v1,0xd
60c01ce0:	34630008 	ori	v1,v1,0x8
60c01ce4:	0000000c 	syscall	# syscall 0x000d0008 get_picregion_frame
60c01ce8:	00000000 	nop

60c01cec <sys_forbid_screensaver>:
60c01cec:	3c030012 	lui	v1,0x12
60c01cf0:	3463007d 	ori	v1,v1,0x7d
60c01cf4:	0000000c 	syscall	# syscall 0x0012007d sys_forbid_screensaver

60c01cf8 <sys_forbid_auto_standby>:
60c01cf8:	3c030012 	lui	v1,0x12
60c01cfc:	34630080 	ori	v1,v1,0x80
60c01d00:	0000000c 	syscall	# syscall 0x00120080 sys_forbid_auto_standby

60c01d04 <set_single_shot_timer>:
60c01d04:	3c030012 	lui	v1,0x12
60c01d08:	34630010 	ori	v1,v1,0x10
60c01d0c:	0000000c 	syscall	# syscall 0x00120010 set_single_shot_timer

60c01d10 <sty_set_screen_size>:
60c01d10:	3c030012 	lui	v1,0x12
60c01d14:	346300b7 	ori	v1,v1,0xb7
60c01d18:	0000000c 	syscall	# syscall 0x001200b7 sty_set_screen_size

60c01d1c <restart_timer>:
60c01d1c:	3c030012 	lui	v1,0x12
60c01d20:	34630013 	ori	v1,v1,0x13
60c01d24:	0000000c 	syscall	# syscall 0x00120013 restart_timer

60c01d28 <kill_timer>:
60c01d28:	3c030012 	lui	v1,0x12
60c01d2c:	34630014 	ori	v1,v1,0x14
60c01d30:	0000000c 	syscall	# syscall 0x00120014 kill_timer

60c01d34 <applib_init>:
60c01d34:	3c030012 	lui	v1,0x12
60c01d38:	34630036 	ori	v1,v1,0x36
60c01d3c:	0000000c 	syscall	# syscall 0x00120036 applib_init

60c01d40 <applib_quit>:
60c01d40:	3c030012 	lui	v1,0x12
60c01d44:	34630037 	ori	v1,v1,0x37
60c01d48:	0000000c 	syscall	# syscall 0x00120037 applib_quit

60c01d4c <get_msg>:
60c01d4c:	3c030012 	lui	v1,0x12
60c01d50:	34630038 	ori	v1,v1,0x38
60c01d54:	0000000c 	syscall	# syscall 0x00120038 get_msg

60c01d58 <dispatch_msg>:
60c01d58:	3c030012 	lui	v1,0x12
60c01d5c:	3463003d 	ori	v1,v1,0x3d
60c01d60:	0000000c 	syscall	# syscall 0x0012003d dispatch_msg

60c01d64 <register_sys_dispatcher>:
60c01d64:	3c030012 	lui	v1,0x12
60c01d68:	3463003e 	ori	v1,v1,0x3e
60c01d6c:	0000000c 	syscall	# syscall 0x0012003e register_sys_dispatcher

60c01d70 <unregister_sys_dispatcher>:
60c01d70:	3c030012 	lui	v1,0x12
60c01d74:	3463003f 	ori	v1,v1,0x3f
60c01d78:	0000000c 	syscall	# syscall 0x0012003f unregister_sys_dispatcher

60c01d7c <exit_msg_loop>:
60c01d7c:	3c030012 	lui	v1,0x12
60c01d80:	34630040 	ori	v1,v1,0x40
60c01d84:	0000000c 	syscall	# syscall 0x00120040 exit_msg_loop

60c01d88 <sty_set_app_scene>:
60c01d88:	3c030012 	lui	v1,0x12
60c01d8c:	3463004f 	ori	v1,v1,0x4f
60c01d90:	0000000c 	syscall	# syscall 0x0012004f sty_set_app_scene

60c01d94 <sty_get_view_rotation>:
60c01d94:	3c030012 	lui	v1,0x12
60c01d98:	3463006d 	ori	v1,v1,0x6d
60c01d9c:	0000000c 	syscall	# syscall 0x0012006d sty_get_view_rotation

60c01da0 <sty_set_screen_rotation>:
60c01da0:	3c030012 	lui	v1,0x12
60c01da4:	3463006e 	ori	v1,v1,0x6e
60c01da8:	0000000c 	syscall	# syscall 0x0012006e sty_set_screen_rotation

60c01dac <sys_get_app_theme_res_dir>:
60c01dac:	3c030012 	lui	v1,0x12
60c01db0:	34630072 	ori	v1,v1,0x72
60c01db4:	0000000c 	syscall	# syscall 0x00120072 sys_get_app_theme_res_dir

60c01db8 <__do_global_dtors_aux>:
60c01db8:	27bdffe0 	addiu	sp,sp,-32
60c01dbc:	afbf001c 	sw	ra,28(sp)
60c01dc0:	afbe0018 	sw	s8,24(sp)
60c01dc4:	03a0f021 	move	s8,sp
60c01dc8:	3c0260c0 	lui	v0,0x60c0
60c01dcc:	2442400c 	addiu	v0,v0,16396
60c01dd0:	afc20010 	sw	v0,16(s8)
60c01dd4:	8fc20010 	lw	v0,16(s8)
60c01dd8:	8c420000 	lw	v0,0(v0)
60c01ddc:	1040000a 	beqz	v0,60c01e08 <__do_global_dtors_aux+0x50>
60c01de0:	00000000 	nop
60c01de4:	8fc20010 	lw	v0,16(s8)
60c01de8:	8c420000 	lw	v0,0(v0)
60c01dec:	0040f809 	jalr	v0
60c01df0:	00000000 	nop
60c01df4:	8fc20010 	lw	v0,16(s8)
60c01df8:	24420004 	addiu	v0,v0,4
60c01dfc:	afc20010 	sw	v0,16(s8)
60c01e00:	1000fff4 	b	60c01dd4 <__do_global_dtors_aux+0x1c>
60c01e04:	00000000 	nop
60c01e08:	03c0e821 	move	sp,s8
60c01e0c:	8fbf001c 	lw	ra,28(sp)
60c01e10:	8fbe0018 	lw	s8,24(sp)
60c01e14:	27bd0020 	addiu	sp,sp,32
60c01e18:	03e00008 	jr	ra
60c01e1c:	00000000 	nop

60c01e20 <exec_release>:
60c01e20:	03e00008 	jr	ra
60c01e24:	00001021 	move	v0,zero

60c01e28 <process_start>:
60c01e28:	27bdffe0 	addiu	sp,sp,-32
60c01e2c:	afbf001c 	sw	ra,28(sp)
60c01e30:	afb10014 	sw	s1,20(sp)
60c01e34:	afb20018 	sw	s2,24(sp)
60c01e38:	0c30086b 	jal	60c021ac <getpid>
60c01e3c:	afb00010 	sw	s0,16(sp)
60c01e40:	0c300871 	jal	60c021c4 <__kernel_get_process_struct>
60c01e44:	00402021 	move	a0,v0
60c01e48:	1040002b 	beqz	v0,60c01ef8 <process_start+0xd0>
60c01e4c:	00008821 	move	s1,zero
60c01e50:	8c520060 	lw	s2,96(v0)
60c01e54:	12400009 	beqz	s2,60c01e7c <process_start+0x54>
60c01e58:	3c0360c0 	lui	v1,0x60c0
60c01e5c:	8e420000 	lw	v0,0(s2)
60c01e60:	10400005 	beqz	v0,60c01e78 <process_start+0x50>
60c01e64:	02401821 	move	v1,s2
60c01e68:	24630004 	addiu	v1,v1,4
60c01e6c:	8c660000 	lw	a2,0(v1)
60c01e70:	14c0fffd 	bnez	a2,60c01e68 <process_start+0x40>
60c01e74:	26310001 	addiu	s1,s1,1
60c01e78:	3c0360c0 	lui	v1,0x60c0
60c01e7c:	24703a78 	addiu	s0,v1,14968
60c01e80:	02002021 	move	a0,s0
60c01e84:	0c300bfa 	jal	60c02fe8 <dlopen>
60c01e88:	24050002 	li	a1,2
60c01e8c:	5040000c 	beqzl	v0,60c01ec0 <process_start+0x98>
60c01e90:	02002021 	move	a0,s0
60c01e94:	02202021 	move	a0,s1
60c01e98:	0c3004c7 	jal	60c0131c <main>
60c01e9c:	02402821 	move	a1,s2
60c01ea0:	0c30089b 	jal	60c0226c <exit>
60c01ea4:	00002021 	move	a0,zero
60c01ea8:	8fbf001c 	lw	ra,28(sp)
60c01eac:	8fb20018 	lw	s2,24(sp)
60c01eb0:	8fb10014 	lw	s1,20(sp)
60c01eb4:	8fb00010 	lw	s0,16(sp)
60c01eb8:	03e00008 	jr	ra
60c01ebc:	27bd0020 	addiu	sp,sp,32
60c01ec0:	0c300bfa 	jal	60c02fe8 <dlopen>
60c01ec4:	24050002 	li	a1,2
60c01ec8:	5440fff3 	bnezl	v0,60c01e98 <process_start+0x70>
60c01ecc:	02202021 	move	a0,s1
60c01ed0:	0c300c09 	jal	60c03024 <os_cpu_save_sr>
60c01ed4:	00000000 	nop
60c01ed8:	3c0760c0 	lui	a3,0x60c0
60c01edc:	00408021 	move	s0,v0
60c01ee0:	0c300bf7 	jal	60c02fdc <printf>
60c01ee4:	24e43a84 	addiu	a0,a3,14980
60c01ee8:	0c300c06 	jal	60c03018 <os_cpu_store_sr>
60c01eec:	02002021 	move	a0,s0
60c01ef0:	1000ffe9 	b	60c01e98 <process_start+0x70>
60c01ef4:	02202021 	move	a0,s1
60c01ef8:	0c300c09 	jal	60c03024 <os_cpu_save_sr>
60c01efc:	00000000 	nop
60c01f00:	0c30086b 	jal	60c021ac <getpid>
60c01f04:	00408021 	move	s0,v0
60c01f08:	3c0460c0 	lui	a0,0x60c0
60c01f0c:	3c0560c0 	lui	a1,0x60c0
60c01f10:	24843a9c 	addiu	a0,a0,15004
60c01f14:	24a5312c 	addiu	a1,a1,12588
60c01f18:	00403821 	move	a3,v0
60c01f1c:	0c300bf7 	jal	60c02fdc <printf>
60c01f20:	2406004d 	li	a2,77
60c01f24:	0c300c06 	jal	60c03018 <os_cpu_store_sr>
60c01f28:	02002021 	move	a0,s0
60c01f2c:	1000ffde 	b	60c01ea8 <process_start+0x80>
60c01f30:	00001021 	move	v0,zero

60c01f34 <__start>:
60c01f34:	27bdffb0 	addiu	sp,sp,-80
60c01f38:	afbf004c 	sw	ra,76(sp)
60c01f3c:	afb20048 	sw	s2,72(sp)
60c01f40:	afb10044 	sw	s1,68(sp)
60c01f44:	afb00040 	sw	s0,64(sp)
60c01f48:	00808821 	move	s1,a0
60c01f4c:	00c09021 	move	s2,a2
60c01f50:	00a08021 	move	s0,a1
60c01f54:	0c300000 	jal	60c00000 <_init>
60c01f58:	afa00038 	sw	zero,56(sp)
60c01f5c:	0c300bf1 	jal	60c02fc4 <os_sched_lock>
60c01f60:	00000000 	nop
60c01f64:	0c30088c 	jal	60c02230 <__kernel_get_pid>
60c01f68:	27a40038 	addiu	a0,sp,56
60c01f6c:	14400055 	bnez	v0,60c020c4 <__start+0x190>
60c01f70:	00000000 	nop
60c01f74:	0c300877 	jal	60c021dc <__current_pid>
60c01f78:	00000000 	nop
60c01f7c:	8fa40038 	lw	a0,56(sp)
60c01f80:	0c30087a 	jal	60c021e8 <__kernel_insert_sub_to_parent>
60c01f84:	00402821 	move	a1,v0
60c01f88:	0c300877 	jal	60c021dc <__current_pid>
60c01f8c:	00000000 	nop
60c01f90:	8fa40038 	lw	a0,56(sp)
60c01f94:	02202821 	move	a1,s1
60c01f98:	02003021 	move	a2,s0
60c01f9c:	0c30086e 	jal	60c021b8 <__kernel_set_envp>
60c01fa0:	02403821 	move	a3,s2
60c01fa4:	14400026 	bnez	v0,60c02040 <__start+0x10c>
60c01fa8:	00408821 	move	s1,v0
60c01fac:	0c300871 	jal	60c021c4 <__kernel_get_process_struct>
60c01fb0:	8fa40038 	lw	a0,56(sp)
60c01fb4:	10400052 	beqz	v0,60c02100 <__start+0x1cc>
60c01fb8:	27a40010 	addiu	a0,sp,16
60c01fbc:	3c0860c0 	lui	t0,0x60c0
60c01fc0:	25071e20 	addiu	a3,t0,7712
60c01fc4:	0c30088f 	jal	60c0223c <pthread_attr_init>
60c01fc8:	ac470008 	sw	a3,8(v0)
60c01fcc:	27a40010 	addiu	a0,sp,16
60c01fd0:	0c300895 	jal	60c02254 <pthread_attr_setinheritsched>
60c01fd4:	24050002 	li	a1,2
60c01fd8:	00002821 	move	a1,zero
60c01fdc:	0c300898 	jal	60c02260 <pthread_attr_setdetachstate>
60c01fe0:	27a40010 	addiu	a0,sp,16
60c01fe4:	0c30089e 	jal	60c02278 <_kernel_change_thread_pid>
60c01fe8:	8fa40038 	lw	a0,56(sp)
60c01fec:	3c0660c0 	lui	a2,0x60c0
60c01ff0:	00409021 	move	s2,v0
60c01ff4:	24c61e28 	addiu	a2,a2,7720
60c01ff8:	00003821 	move	a3,zero
60c01ffc:	27a50010 	addiu	a1,sp,16
60c02000:	0c300886 	jal	60c02218 <pthread_create>
60c02004:	27a4003c 	addiu	a0,sp,60
60c02008:	02402021 	move	a0,s2
60c0200c:	0c30089e 	jal	60c02278 <_kernel_change_thread_pid>
60c02010:	00408821 	move	s1,v0
60c02014:	0c300892 	jal	60c02248 <pthread_attr_destroy>
60c02018:	27a40010 	addiu	a0,sp,16
60c0201c:	12200020 	beqz	s1,60c020a0 <__start+0x16c>
60c02020:	00000000 	nop
60c02024:	0c300877 	jal	60c021dc <__current_pid>
60c02028:	00000000 	nop
60c0202c:	8fa40038 	lw	a0,56(sp)
60c02030:	0c30087d 	jal	60c021f4 <__kernel_remove_sub_from_parent>
60c02034:	00402821 	move	a1,v0
60c02038:	0c300868 	jal	60c021a0 <__kernel_release_pid>
60c0203c:	8fa40038 	lw	a0,56(sp)
60c02040:	0c300874 	jal	60c021d0 <__errno>
60c02044:	00000000 	nop
60c02048:	0c300c09 	jal	60c03024 <os_cpu_save_sr>
60c0204c:	ac510000 	sw	s1,0(v0)
60c02050:	0c300874 	jal	60c021d0 <__errno>
60c02054:	00408021 	move	s0,v0
60c02058:	8c470000 	lw	a3,0(v0)
60c0205c:	3c0a60c0 	lui	t2,0x60c0
60c02060:	3c0960c0 	lui	t1,0x60c0
60c02064:	25243ac8 	addiu	a0,t1,15048
60c02068:	2545313c 	addiu	a1,t2,12604
60c0206c:	0c300bf7 	jal	60c02fdc <printf>
60c02070:	240600ba 	li	a2,186
60c02074:	0c300c06 	jal	60c03018 <os_cpu_store_sr>
60c02078:	02002021 	move	a0,s0
60c0207c:	0c300bf4 	jal	60c02fd0 <os_sched_unlock>
60c02080:	00000000 	nop
60c02084:	8fbf004c 	lw	ra,76(sp)
60c02088:	8fb20048 	lw	s2,72(sp)
60c0208c:	8fb10044 	lw	s1,68(sp)
60c02090:	8fb00040 	lw	s0,64(sp)
60c02094:	2402ffff 	li	v0,-1
60c02098:	03e00008 	jr	ra
60c0209c:	27bd0050 	addiu	sp,sp,80
60c020a0:	0c300bf4 	jal	60c02fd0 <os_sched_unlock>
60c020a4:	00000000 	nop
60c020a8:	8fbf004c 	lw	ra,76(sp)
60c020ac:	8fb20048 	lw	s2,72(sp)
60c020b0:	8fb10044 	lw	s1,68(sp)
60c020b4:	8fb00040 	lw	s0,64(sp)
60c020b8:	00001021 	move	v0,zero
60c020bc:	03e00008 	jr	ra
60c020c0:	27bd0050 	addiu	sp,sp,80
60c020c4:	0c300c09 	jal	60c03024 <os_cpu_save_sr>
60c020c8:	00000000 	nop
60c020cc:	3c0560c0 	lui	a1,0x60c0
60c020d0:	3c0460c0 	lui	a0,0x60c0
60c020d4:	00408021 	move	s0,v0
60c020d8:	24a5313c 	addiu	a1,a1,12604
60c020dc:	2406007c 	li	a2,124
60c020e0:	0c300bf7 	jal	60c02fdc <printf>
60c020e4:	24843aec 	addiu	a0,a0,15084
60c020e8:	0c300c06 	jal	60c03018 <os_cpu_store_sr>
60c020ec:	02002021 	move	a0,s0
60c020f0:	0c300bf4 	jal	60c02fd0 <os_sched_unlock>
60c020f4:	00000000 	nop
60c020f8:	1000ffe3 	b	60c02088 <__start+0x154>
60c020fc:	8fbf004c 	lw	ra,76(sp)
60c02100:	0c300c09 	jal	60c03024 <os_cpu_save_sr>
60c02104:	00000000 	nop
60c02108:	00408021 	move	s0,v0
60c0210c:	3c0360c0 	lui	v1,0x60c0
60c02110:	8fa70038 	lw	a3,56(sp)
60c02114:	3c0260c0 	lui	v0,0x60c0
60c02118:	24643a9c 	addiu	a0,v1,15004
60c0211c:	2445313c 	addiu	a1,v0,12604
60c02120:	0c300bf7 	jal	60c02fdc <printf>
60c02124:	24060095 	li	a2,149
60c02128:	0c300c06 	jal	60c03018 <os_cpu_store_sr>
60c0212c:	02002021 	move	a0,s0
60c02130:	1000ffd5 	b	60c02088 <__start+0x154>
60c02134:	8fbf004c 	lw	ra,76(sp)

60c02138 <__do_global_ctors_aux>:
60c02138:	27bdffe0 	addiu	sp,sp,-32
60c0213c:	afbf001c 	sw	ra,28(sp)
60c02140:	afbe0018 	sw	s8,24(sp)
60c02144:	03a0f021 	move	s8,sp
60c02148:	3c0260c0 	lui	v0,0x60c0
60c0214c:	24424004 	addiu	v0,v0,16388
60c02150:	afc20010 	sw	v0,16(s8)
60c02154:	8fc20010 	lw	v0,16(s8)
60c02158:	8c420000 	lw	v0,0(v0)
60c0215c:	1040000a 	beqz	v0,60c02188 <__do_global_ctors_aux+0x50>
60c02160:	00000000 	nop
60c02164:	8fc20010 	lw	v0,16(s8)
60c02168:	8c420000 	lw	v0,0(v0)
60c0216c:	0040f809 	jalr	v0
60c02170:	00000000 	nop
60c02174:	8fc20010 	lw	v0,16(s8)
60c02178:	24420004 	addiu	v0,v0,4
60c0217c:	afc20010 	sw	v0,16(s8)
60c02180:	1000fff4 	b	60c02154 <__do_global_ctors_aux+0x1c>
60c02184:	00000000 	nop
60c02188:	03c0e821 	move	sp,s8
60c0218c:	8fbf001c 	lw	ra,28(sp)
60c02190:	8fbe0018 	lw	s8,24(sp)
60c02194:	27bd0020 	addiu	sp,sp,32
60c02198:	03e00008 	jr	ra
60c0219c:	00000000 	nop

60c021a0 <__kernel_release_pid>:
60c021a0:	3c030007 	lui	v1,0x7
60c021a4:	34630005 	ori	v1,v1,0x5
60c021a8:	0000000c 	syscall	# syscall 0x00070005 __kernel_release_pid

60c021ac <getpid>:
60c021ac:	3c030007 	lui	v1,0x7
60c021b0:	34630016 	ori	v1,v1,0x16
60c021b4:	0000000c 	syscall	# syscall 0x00070016 libc_sys_api_16

60c021b8 <__kernel_set_envp>:
60c021b8:	3c030007 	lui	v1,0x7
60c021bc:	3463001d 	ori	v1,v1,0x1d
60c021c0:	0000000c 	syscall	# syscall 0x0007001d __kernel_set_envp

60c021c4 <__kernel_get_process_struct>:
60c021c4:	3c030007 	lui	v1,0x7
60c021c8:	34630006 	ori	v1,v1,0x6
60c021cc:	0000000c 	syscall	# syscall 0x00070006 libc_sys_api_06

60c021d0 <__errno>:
60c021d0:	3c030007 	lui	v1,0x7
60c021d4:	34630024 	ori	v1,v1,0x24
60c021d8:	0000000c 	syscall	# syscall 0x00070024 libc_sys_api_24

60c021dc <__current_pid>:
60c021dc:	3c030007 	lui	v1,0x7
60c021e0:	34630025 	ori	v1,v1,0x25
60c021e4:	0000000c 	syscall	# syscall 0x00070025 libc_sys_api_25

60c021e8 <__kernel_insert_sub_to_parent>:
60c021e8:	3c030007 	lui	v1,0x7
60c021ec:	34630027 	ori	v1,v1,0x27
60c021f0:	0000000c 	syscall	# syscall 0x00070027 __kernel_insert_sub_to_parent

60c021f4 <__kernel_remove_sub_from_parent>:
60c021f4:	3c030007 	lui	v1,0x7
60c021f8:	34630028 	ori	v1,v1,0x28
60c021fc:	0000000c 	syscall	# syscall 0x00070028 __kernel_remove_sub_from_parent

60c02200 <pthread_getschedparam>:
60c02200:	3c030007 	lui	v1,0x7
60c02204:	3463005d 	ori	v1,v1,0x5d
60c02208:	0000000c 	syscall	# syscall 0x0007005d pthread_getschedparam

60c0220c <pthread_setschedparam>:
60c0220c:	3c030007 	lui	v1,0x7
60c02210:	3463005e 	ori	v1,v1,0x5e
60c02214:	0000000c 	syscall	# syscall 0x0007005e pthread_setschedparam

60c02218 <pthread_create>:
60c02218:	3c030007 	lui	v1,0x7
60c0221c:	34630060 	ori	v1,v1,0x60
60c02220:	0000000c 	syscall	# syscall 0x00070060 pthread_create

60c02224 <pthread_self>:
60c02224:	3c030007 	lui	v1,0x7
60c02228:	34630063 	ori	v1,v1,0x63
60c0222c:	0000000c 	syscall	# syscall 0x00070063 libc_sys_api_63

60c02230 <__kernel_get_pid>:
60c02230:	3c030007 	lui	v1,0x7
60c02234:	34630004 	ori	v1,v1,0x4
60c02238:	0000000c 	syscall	# syscall 0x00070004 __kernel_get_pid

60c0223c <pthread_attr_init>:
60c0223c:	3c030007 	lui	v1,0x7
60c02240:	34630070 	ori	v1,v1,0x70
60c02244:	0000000c 	syscall	# syscall 0x00070070 pthread_attr_init

60c02248 <pthread_attr_destroy>:
60c02248:	3c030007 	lui	v1,0x7
60c0224c:	34630071 	ori	v1,v1,0x71
60c02250:	0000000c 	syscall	# syscall 0x00070071 pthread_attr_destroy

60c02254 <pthread_attr_setinheritsched>:
60c02254:	3c030007 	lui	v1,0x7
60c02258:	34630072 	ori	v1,v1,0x72
60c0225c:	0000000c 	syscall	# syscall 0x00070072 pthread_attr_setinheritsched

60c02260 <pthread_attr_setdetachstate>:
60c02260:	3c030007 	lui	v1,0x7
60c02264:	34630074 	ori	v1,v1,0x74
60c02268:	0000000c 	syscall	# syscall 0x00070074 pthread_attr_setdetachstate

60c0226c <exit>:
60c0226c:	3c030007 	lui	v1,0x7
60c02270:	34630082 	ori	v1,v1,0x82
60c02274:	0000000c 	syscall	# syscall 0x00070082 exit

60c02278 <_kernel_change_thread_pid>:
60c02278:	3c030007 	lui	v1,0x7
60c0227c:	3463000e 	ori	v1,v1,0xe
60c02280:	0000000c 	syscall	# syscall 0x0007000e libc_sys_api_0e

60c02284 <usleep>:
60c02284:	3c030007 	lui	v1,0x7
60c02288:	34630084 	ori	v1,v1,0x84
60c0228c:	0000000c 	syscall	# syscall 0x00070084 usleep

60c02290 <close>:
60c02290:	3c030006 	lui	v1,0x6
60c02294:	34630001 	ori	v1,v1,0x1
60c02298:	0000000c 	syscall	# syscall 0x00060001 close

60c0229c <ioctl>:
60c0229c:	3c030006 	lui	v1,0x6
60c022a0:	3463003f 	ori	v1,v1,0x3f
60c022a4:	0000000c 	syscall	# syscall 0x0006003f ioctl

60c022a8 <open>:
60c022a8:	3c030006 	lui	v1,0x6
60c022ac:	0000000c 	syscall	# syscall 0x00060000 open

60c022b0 <snprintf>:
60c022b0:	27bdffe8 	addiu	sp,sp,-24
60c022b4:	afa70024 	sw	a3,36(sp)
60c022b8:	27a70024 	addiu	a3,sp,36
60c022bc:	afbf0010 	sw	ra,16(sp)
60c022c0:	0c3008bf 	jal	60c022fc <vsnprintf>
60c022c4:	afa60020 	sw	a2,32(sp)
60c022c8:	8fbf0010 	lw	ra,16(sp)
60c022cc:	03e00008 	jr	ra
60c022d0:	27bd0018 	addiu	sp,sp,24

60c022d4 <sprintf>:
60c022d4:	27bdffe8 	addiu	sp,sp,-24
60c022d8:	afa60020 	sw	a2,32(sp)
60c022dc:	27a60020 	addiu	a2,sp,32
60c022e0:	afbf0010 	sw	ra,16(sp)
60c022e4:	afa70024 	sw	a3,36(sp)
60c022e8:	0c300996 	jal	60c02658 <vsprintf>
60c022ec:	afa5001c 	sw	a1,28(sp)
60c022f0:	8fbf0010 	lw	ra,16(sp)
60c022f4:	03e00008 	jr	ra
60c022f8:	27bd0018 	addiu	sp,sp,24

60c022fc <vsnprintf>:
60c022fc:	27bdfee0 	addiu	sp,sp,-288
60c02300:	afb10114 	sw	s1,276(sp)
60c02304:	00a08821 	move	s1,a1
60c02308:	afb00110 	sw	s0,272(sp)
60c0230c:	00918021 	addu	s0,a0,s1
60c02310:	00c01821 	move	v1,a2
60c02314:	00c02821 	move	a1,a2
60c02318:	afbf0118 	sw	ra,280(sp)
60c0231c:	00e03021 	move	a2,a3
60c02320:	1220000e 	beqz	s1,60c0235c <vsnprintf+0x60>
60c02324:	2602ffff 	addiu	v0,s0,-1
60c02328:	10820013 	beq	a0,v0,60c02378 <vsnprintf+0x7c>
60c0232c:	00602821 	move	a1,v1
60c02330:	0c300996 	jal	60c02658 <vsprintf>
60c02334:	00000000 	nop
60c02338:	0051182a 	slt	v1,v0,s1
60c0233c:	14600003 	bnez	v1,60c0234c <vsnprintf+0x50>
60c02340:	8fbf0118 	lw	ra,280(sp)
60c02344:	a200ffff 	sb	zero,-1(s0)
60c02348:	2622ffff 	addiu	v0,s1,-1
60c0234c:	8fb10114 	lw	s1,276(sp)
60c02350:	8fb00110 	lw	s0,272(sp)
60c02354:	03e00008 	jr	ra
60c02358:	27bd0120 	addiu	sp,sp,288
60c0235c:	0c300996 	jal	60c02658 <vsprintf>
60c02360:	27a40010 	addiu	a0,sp,16
60c02364:	8fbf0118 	lw	ra,280(sp)
60c02368:	8fb10114 	lw	s1,276(sp)
60c0236c:	8fb00110 	lw	s0,272(sp)
60c02370:	03e00008 	jr	ra
60c02374:	27bd0120 	addiu	sp,sp,288
60c02378:	0c300996 	jal	60c02658 <vsprintf>
60c0237c:	27a40010 	addiu	a0,sp,16
60c02380:	a200ffff 	sb	zero,-1(s0)
60c02384:	8fbf0118 	lw	ra,280(sp)
60c02388:	8fb10114 	lw	s1,276(sp)
60c0238c:	8fb00110 	lw	s0,272(sp)
60c02390:	03e00008 	jr	ra
60c02394:	27bd0120 	addiu	sp,sp,288

60c02398 <skip_atoi>:
60c02398:	8c870000 	lw	a3,0(a0)
60c0239c:	00804821 	move	t1,a0
60c023a0:	90e50000 	lbu	a1,0(a3)
60c023a4:	00004021 	move	t0,zero
60c023a8:	24a4ffd0 	addiu	a0,a1,-48
60c023ac:	308300ff 	andi	v1,a0,0xff
60c023b0:	2c62000a 	sltiu	v0,v1,10
60c023b4:	1040000f 	beqz	v0,60c023f4 <skip_atoi+0x5c>
60c023b8:	00e03021 	move	a2,a3
60c023bc:	24c60001 	addiu	a2,a2,1
60c023c0:	ad260000 	sw	a2,0(t1)
60c023c4:	24e70001 	addiu	a3,a3,1
60c023c8:	7c056c20 	seb	t5,a1
60c023cc:	90e50000 	lbu	a1,0(a3)
60c023d0:	0008c080 	sll	t8,t0,0x2
60c023d4:	03087821 	addu	t7,t8,t0
60c023d8:	24aeffd0 	addiu	t6,a1,-48
60c023dc:	31c800ff 	andi	t0,t6,0xff
60c023e0:	000f6040 	sll	t4,t7,0x1
60c023e4:	018d5821 	addu	t3,t4,t5
60c023e8:	2d0a000a 	sltiu	t2,t0,10
60c023ec:	1540fff3 	bnez	t2,60c023bc <skip_atoi+0x24>
60c023f0:	2568ffd0 	addiu	t0,t3,-48
60c023f4:	03e00008 	jr	ra
60c023f8:	01001021 	move	v0,t0

60c023fc <number_signed>:
60c023fc:	27bdffb8 	addiu	sp,sp,-72
60c02400:	8fab005c 	lw	t3,92(sp)
60c02404:	3c0260c0 	lui	v0,0x60c0
60c02408:	31630040 	andi	v1,t3,0x40
60c0240c:	00804021 	move	t0,a0
60c02410:	244d3b18 	addiu	t5,v0,15128
60c02414:	10600003 	beqz	v1,60c02424 <number_signed+0x28>
60c02418:	8fb80058 	lw	t8,88(sp)
60c0241c:	3c0460c0 	lui	a0,0x60c0
60c02420:	248d3b40 	addiu	t5,a0,15168
60c02424:	31690010 	andi	t1,t3,0x10
60c02428:	11200003 	beqz	t1,60c02438 <number_signed+0x3c>
60c0242c:	24cefffe 	addiu	t6,a2,-2
60c02430:	240afffe 	li	t2,-2
60c02434:	016a5824 	and	t3,t3,t2
60c02438:	2dcc0023 	sltiu	t4,t6,35
60c0243c:	11800050 	beqz	t4,60c02580 <number_signed+0x184>
60c02440:	00001821 	move	v1,zero
60c02444:	240f0020 	li	t7,32
60c02448:	31630001 	andi	v1,t3,0x1
60c0244c:	240c0030 	li	t4,48
60c02450:	31790002 	andi	t9,t3,0x2
60c02454:	01e3600a 	movz	t4,t7,v1
60c02458:	17200064 	bnez	t9,60c025ec <number_signed+0x1f0>
60c0245c:	00007821 	move	t7,zero
60c02460:	316e0020 	andi	t6,t3,0x20
60c02464:	11c00007 	beqz	t6,60c02484 <number_signed+0x88>
60c02468:	00005021 	move	t2,zero
60c0246c:	24090010 	li	t1,16
60c02470:	10c9006e 	beq	a2,t1,60c0262c <number_signed+0x230>
60c02474:	38d90008 	xori	t9,a2,0x8
60c02478:	2f2a0001 	sltiu	t2,t9,1
60c0247c:	00ea3823 	subu	a3,a3,t2
60c02480:	00005021 	move	t2,zero
60c02484:	14a00041 	bnez	a1,60c0258c <number_signed+0x190>
60c02488:	03a04821 	move	t1,sp
60c0248c:	24050030 	li	a1,48
60c02490:	240a0001 	li	t2,1
60c02494:	a3a50000 	sb	a1,0(sp)
60c02498:	030a482a 	slt	t1,t8,t2
60c0249c:	01402021 	move	a0,t2
60c024a0:	0309200a 	movz	a0,t8,t1
60c024a4:	31780011 	andi	t8,t3,0x11
60c024a8:	17000008 	bnez	t8,60c024cc <number_signed+0xd0>
60c024ac:	00e43823 	subu	a3,a3,a0
60c024b0:	18e00006 	blez	a3,60c024cc <number_signed+0xd0>
60c024b4:	00000000 	nop
60c024b8:	24020020 	li	v0,32
60c024bc:	24e7ffff 	addiu	a3,a3,-1
60c024c0:	a1020000 	sb	v0,0(t0)
60c024c4:	1ce0fffd 	bgtz	a3,60c024bc <number_signed+0xc0>
60c024c8:	25080001 	addiu	t0,t0,1
60c024cc:	11e00003 	beqz	t7,60c024dc <number_signed+0xe0>
60c024d0:	00000000 	nop
60c024d4:	a10f0000 	sb	t7,0(t0)
60c024d8:	25080001 	addiu	t0,t0,1
60c024dc:	51c00007 	beqzl	t6,60c024fc <number_signed+0x100>
60c024e0:	316d0010 	andi	t5,t3,0x10
60c024e4:	240e0008 	li	t6,8
60c024e8:	10ce004c 	beq	a2,t6,60c0261c <number_signed+0x220>
60c024ec:	240f0010 	li	t7,16
60c024f0:	10cf0054 	beq	a2,t7,60c02644 <number_signed+0x248>
60c024f4:	24030030 	li	v1,48
60c024f8:	316d0010 	andi	t5,t3,0x10
60c024fc:	15a00008 	bnez	t5,60c02520 <number_signed+0x124>
60c02500:	0144582a 	slt	t3,t2,a0
60c02504:	10000003 	b	60c02514 <number_signed+0x118>
60c02508:	00000000 	nop
60c0250c:	24e7ffff 	addiu	a3,a3,-1
60c02510:	25080001 	addiu	t0,t0,1
60c02514:	5ce0fffd 	bgtzl	a3,60c0250c <number_signed+0x110>
60c02518:	a10c0000 	sb	t4,0(t0)
60c0251c:	0144582a 	slt	t3,t2,a0
60c02520:	11600007 	beqz	t3,60c02540 <number_signed+0x144>
60c02524:	00000000 	nop
60c02528:	24030030 	li	v1,48
60c0252c:	2484ffff 	addiu	a0,a0,-1
60c02530:	0144602a 	slt	t4,t2,a0
60c02534:	a1030000 	sb	v1,0(t0)
60c02538:	1580fffc 	bnez	t4,60c0252c <number_signed+0x130>
60c0253c:	25080001 	addiu	t0,t0,1
60c02540:	19400008 	blez	t2,60c02564 <number_signed+0x168>
60c02544:	00000000 	nop
60c02548:	015d1821 	addu	v1,t2,sp
60c0254c:	2463ffff 	addiu	v1,v1,-1
60c02550:	90640000 	lbu	a0,0(v1)
60c02554:	254affff 	addiu	t2,t2,-1
60c02558:	a1040000 	sb	a0,0(t0)
60c0255c:	1d40fffb 	bgtz	t2,60c0254c <number_signed+0x150>
60c02560:	25080001 	addiu	t0,t0,1
60c02564:	18e00005 	blez	a3,60c0257c <number_signed+0x180>
60c02568:	24020020 	li	v0,32
60c0256c:	24e7ffff 	addiu	a3,a3,-1
60c02570:	a1020000 	sb	v0,0(t0)
60c02574:	1ce0fffd 	bgtz	a3,60c0256c <number_signed+0x170>
60c02578:	25080001 	addiu	t0,t0,1
60c0257c:	01001821 	move	v1,t0
60c02580:	00601021 	move	v0,v1
60c02584:	03e00008 	jr	ra
60c02588:	27bd0048 	addiu	sp,sp,72
60c0258c:	00a6001a 	div	zero,a1,a2
60c02590:	00c001f4 	teq	a2,zero,0x7
60c02594:	254a0001 	addiu	t2,t2,1
60c02598:	0000c810 	mfhi	t9
60c0259c:	00002012 	mflo	a0
60c025a0:	032d1021 	addu	v0,t9,t5
60c025a4:	90430000 	lbu	v1,0(v0)
60c025a8:	00002812 	mflo	a1
60c025ac:	a1230000 	sb	v1,0(t1)
60c025b0:	1080ffb9 	beqz	a0,60c02498 <number_signed+0x9c>
60c025b4:	25290001 	addiu	t1,t1,1
60c025b8:	00a6001a 	div	zero,a1,a2
60c025bc:	00c001f4 	teq	a2,zero,0x7
60c025c0:	254a0001 	addiu	t2,t2,1
60c025c4:	0000c810 	mfhi	t9
60c025c8:	00002012 	mflo	a0
60c025cc:	032d1021 	addu	v0,t9,t5
60c025d0:	90430000 	lbu	v1,0(v0)
60c025d4:	00002812 	mflo	a1
60c025d8:	a1230000 	sb	v1,0(t1)
60c025dc:	1480ffeb 	bnez	a0,60c0258c <number_signed+0x190>
60c025e0:	25290001 	addiu	t1,t1,1
60c025e4:	1000ffad 	b	60c0249c <number_signed+0xa0>
60c025e8:	030a482a 	slt	t1,t8,t2
60c025ec:	04a00011 	bltz	a1,60c02634 <number_signed+0x238>
60c025f0:	31620004 	andi	v0,t3,0x4
60c025f4:	54400007 	bnezl	v0,60c02614 <number_signed+0x218>
60c025f8:	24e7ffff 	addiu	a3,a3,-1
60c025fc:	31640008 	andi	a0,t3,0x8
60c02600:	1080ff98 	beqz	a0,60c02464 <number_signed+0x68>
60c02604:	316e0020 	andi	t6,t3,0x20
60c02608:	24e7ffff 	addiu	a3,a3,-1
60c0260c:	1000ff95 	b	60c02464 <number_signed+0x68>
60c02610:	240f0020 	li	t7,32
60c02614:	1000ff92 	b	60c02460 <number_signed+0x64>
60c02618:	240f002b 	li	t7,43
60c0261c:	24060030 	li	a2,48
60c02620:	a1060000 	sb	a2,0(t0)
60c02624:	1000ffb4 	b	60c024f8 <number_signed+0xfc>
60c02628:	25080001 	addiu	t0,t0,1
60c0262c:	1000ff94 	b	60c02480 <number_signed+0x84>
60c02630:	24e7fffe 	addiu	a3,a3,-2
60c02634:	00052823 	negu	a1,a1
60c02638:	24e7ffff 	addiu	a3,a3,-1
60c0263c:	1000ff88 	b	60c02460 <number_signed+0x64>
60c02640:	240f002d 	li	t7,45
60c02644:	a1030000 	sb	v1,0(t0)
60c02648:	91a50021 	lbu	a1,33(t5)
60c0264c:	a1050001 	sb	a1,1(t0)
60c02650:	1000ffa9 	b	60c024f8 <number_signed+0xfc>
60c02654:	25080002 	addiu	t0,t0,2

60c02658 <vsprintf>:
60c02658:	27bdff80 	addiu	sp,sp,-128
60c0265c:	2ca20001 	sltiu	v0,a1,1
60c02660:	afb40070 	sw	s4,112(sp)
60c02664:	0080a021 	move	s4,a0
60c02668:	2c840001 	sltiu	a0,a0,1
60c0266c:	00821825 	or	v1,a0,v0
60c02670:	afb50074 	sw	s5,116(sp)
60c02674:	afb3006c 	sw	s3,108(sp)
60c02678:	afbf0078 	sw	ra,120(sp)
60c0267c:	afb20068 	sw	s2,104(sp)
60c02680:	afb10064 	sw	s1,100(sp)
60c02684:	afb00060 	sw	s0,96(sp)
60c02688:	00a04021 	move	t0,a1
60c0268c:	afa50084 	sw	a1,132(sp)
60c02690:	00c09821 	move	s3,a2
60c02694:	0000a821 	move	s5,zero
60c02698:	14600013 	bnez	v1,60c026e8 <vsprintf+0x90>
60c0269c:	00001021 	move	v0,zero
60c026a0:	91040000 	lbu	a0,0(t0)
60c026a4:	7c041c20 	seb	v1,a0
60c026a8:	1060000d 	beqz	v1,60c026e0 <vsprintf+0x88>
60c026ac:	02808021 	move	s0,s4
60c026b0:	24050025 	li	a1,37
60c026b4:	10650016 	beq	v1,a1,60c02710 <vsprintf+0xb8>
60c026b8:	00008821 	move	s1,zero
60c026bc:	a2040000 	sb	a0,0(s0)
60c026c0:	8fa80084 	lw	t0,132(sp)
60c026c4:	26100001 	addiu	s0,s0,1
60c026c8:	25080001 	addiu	t0,t0,1
60c026cc:	afa80084 	sw	t0,132(sp)
60c026d0:	91040000 	lbu	a0,0(t0)
60c026d4:	7c041c20 	seb	v1,a0
60c026d8:	1460fff6 	bnez	v1,60c026b4 <vsprintf+0x5c>
60c026dc:	24050025 	li	a1,37
60c026e0:	02141023 	subu	v0,s0,s4
60c026e4:	a2000000 	sb	zero,0(s0)
60c026e8:	8fbf0078 	lw	ra,120(sp)
60c026ec:	8fb50074 	lw	s5,116(sp)
60c026f0:	8fb40070 	lw	s4,112(sp)
60c026f4:	8fb3006c 	lw	s3,108(sp)
60c026f8:	8fb20068 	lw	s2,104(sp)
60c026fc:	8fb10064 	lw	s1,100(sp)
60c02700:	8fb00060 	lw	s0,96(sp)
60c02704:	03e00008 	jr	ra
60c02708:	27bd0080 	addiu	sp,sp,128
60c0270c:	36310001 	ori	s1,s1,0x1
60c02710:	25080001 	addiu	t0,t0,1
60c02714:	afa80084 	sw	t0,132(sp)
60c02718:	91070000 	lbu	a3,0(t0)
60c0271c:	7c072420 	seb	a0,a3
60c02720:	388d002d 	xori	t5,a0,0x2d
60c02724:	388c002b 	xori	t4,a0,0x2b
60c02728:	2daa0001 	sltiu	t2,t5,1
60c0272c:	2d8b0001 	sltiu	t3,t4,1
60c02730:	014b4825 	or	t1,t2,t3
60c02734:	15200008 	bnez	t1,60c02758 <vsprintf+0x100>
60c02738:	01003021 	move	a2,t0
60c0273c:	240e0023 	li	t6,35
60c02740:	108e0005 	beq	a0,t6,60c02758 <vsprintf+0x100>
60c02744:	240f0030 	li	t7,48
60c02748:	108f0003 	beq	a0,t7,60c02758 <vsprintf+0x100>
60c0274c:	24120020 	li	s2,32
60c02750:	14920015 	bne	a0,s2,60c027a8 <vsprintf+0x150>
60c02754:	24eaffd0 	addiu	t2,a3,-48
60c02758:	80c70000 	lb	a3,0(a2)
60c0275c:	24e2ffe0 	addiu	v0,a3,-32
60c02760:	2c460011 	sltiu	a2,v0,17
60c02764:	50c0ffeb 	beqzl	a2,60c02714 <vsprintf+0xbc>
60c02768:	25080001 	addiu	t0,t0,1
60c0276c:	3c0460c0 	lui	a0,0x60c0
60c02770:	0002f880 	sll	ra,v0,0x2
60c02774:	24833144 	addiu	v1,a0,12612
60c02778:	03e3c821 	addu	t9,ra,v1
60c0277c:	8f380000 	lw	t8,0(t9)
60c02780:	03000008 	jr	t8
60c02784:	00000000 	nop
60c02788:	1000ffe1 	b	60c02710 <vsprintf+0xb8>
60c0278c:	36310010 	ori	s1,s1,0x10
60c02790:	1000ffdf 	b	60c02710 <vsprintf+0xb8>
60c02794:	36310004 	ori	s1,s1,0x4
60c02798:	1000ffdd 	b	60c02710 <vsprintf+0xb8>
60c0279c:	36310020 	ori	s1,s1,0x20
60c027a0:	1000ffdb 	b	60c02710 <vsprintf+0xb8>
60c027a4:	36310008 	ori	s1,s1,0x8
60c027a8:	314900ff 	andi	t1,t2,0xff
60c027ac:	2d22000a 	sltiu	v0,t1,10
60c027b0:	14400030 	bnez	v0,60c02874 <vsprintf+0x21c>
60c027b4:	2412ffff 	li	s2,-1
60c027b8:	240b002a 	li	t3,42
60c027bc:	508b004b 	beql	a0,t3,60c028ec <vsprintf+0x294>
60c027c0:	26730004 	addiu	s3,s3,4
60c027c4:	91050000 	lbu	a1,0(t0)
60c027c8:	240d002e 	li	t5,46
60c027cc:	7c057420 	seb	t6,a1
60c027d0:	11cd0031 	beq	t6,t5,60c02898 <vsprintf+0x240>
60c027d4:	240cffff 	li	t4,-1
60c027d8:	7c052420 	seb	a0,a1
60c027dc:	38830068 	xori	v1,a0,0x68
60c027e0:	3889006c 	xori	t1,a0,0x6c
60c027e4:	2c7f0001 	sltiu	ra,v1,1
60c027e8:	2d220001 	sltiu	v0,t1,1
60c027ec:	03e2c825 	or	t9,ra,v0
60c027f0:	17200010 	bnez	t9,60c02834 <vsprintf+0x1dc>
60c027f4:	2407ffff 	li	a3,-1
60c027f8:	240a0071 	li	t2,113
60c027fc:	108a000d 	beq	a0,t2,60c02834 <vsprintf+0x1dc>
60c02800:	2482ffdb 	addiu	v0,a0,-37
60c02804:	2c450054 	sltiu	a1,v0,84
60c02808:	14a00013 	bnez	a1,60c02858 <vsprintf+0x200>
60c0280c:	2406000a 	li	a2,10
60c02810:	240a0025 	li	t2,37
60c02814:	a20a0000 	sb	t2,0(s0)
60c02818:	8fa30084 	lw	v1,132(sp)
60c0281c:	26100001 	addiu	s0,s0,1
60c02820:	90640000 	lbu	a0,0(v1)
60c02824:	1080ffa8 	beqz	a0,60c026c8 <vsprintf+0x70>
60c02828:	2468ffff 	addiu	t0,v1,-1
60c0282c:	1000ffa4 	b	60c026c0 <vsprintf+0x68>
60c02830:	a2040000 	sb	a0,0(s0)
60c02834:	25080001 	addiu	t0,t0,1
60c02838:	afa80084 	sw	t0,132(sp)
60c0283c:	91050000 	lbu	a1,0(t0)
60c02840:	00803821 	move	a3,a0
60c02844:	7c052420 	seb	a0,a1
60c02848:	2482ffdb 	addiu	v0,a0,-37
60c0284c:	2c450054 	sltiu	a1,v0,84
60c02850:	10a0ffef 	beqz	a1,60c02810 <vsprintf+0x1b8>
60c02854:	2406000a 	li	a2,10
60c02858:	3c1860c0 	lui	t8,0x60c0
60c0285c:	00027080 	sll	t6,v0,0x2
60c02860:	270f3188 	addiu	t7,t8,12680
60c02864:	01cf6821 	addu	t5,t6,t7
60c02868:	8dab0000 	lw	t3,0(t5)
60c0286c:	01600008 	jr	t3
60c02870:	00000000 	nop
60c02874:	0c3008e6 	jal	60c02398 <skip_atoi>
60c02878:	27a40084 	addiu	a0,sp,132
60c0287c:	8fa80084 	lw	t0,132(sp)
60c02880:	240d002e 	li	t5,46
60c02884:	91050000 	lbu	a1,0(t0)
60c02888:	00409021 	move	s2,v0
60c0288c:	7c057420 	seb	t6,a1
60c02890:	15cdffd1 	bne	t6,t5,60c027d8 <vsprintf+0x180>
60c02894:	240cffff 	li	t4,-1
60c02898:	25080001 	addiu	t0,t0,1
60c0289c:	afa80084 	sw	t0,132(sp)
60c028a0:	91030000 	lbu	v1,0(t0)
60c028a4:	2466ffd0 	addiu	a2,v1,-48
60c028a8:	30cf00ff 	andi	t7,a2,0xff
60c028ac:	2dec000a 	sltiu	t4,t7,10
60c028b0:	15800015 	bnez	t4,60c02908 <vsprintf+0x2b0>
60c028b4:	7c03c420 	seb	t8,v1
60c028b8:	2407002a 	li	a3,42
60c028bc:	53070004 	beql	t8,a3,60c028d0 <vsprintf+0x278>
60c028c0:	26730004 	addiu	s3,s3,4
60c028c4:	91050000 	lbu	a1,0(t0)
60c028c8:	1000ffc3 	b	60c027d8 <vsprintf+0x180>
60c028cc:	00006021 	move	t4,zero
60c028d0:	25080001 	addiu	t0,t0,1
60c028d4:	8e6cfffc 	lw	t4,-4(s3)
60c028d8:	afa80084 	sw	t0,132(sp)
60c028dc:	0580fffa 	bltz	t4,60c028c8 <vsprintf+0x270>
60c028e0:	91050000 	lbu	a1,0(t0)
60c028e4:	1000ffbd 	b	60c027dc <vsprintf+0x184>
60c028e8:	7c052420 	seb	a0,a1
60c028ec:	8e72fffc 	lw	s2,-4(s3)
60c028f0:	25080001 	addiu	t0,t0,1
60c028f4:	0641ffb3 	bgez	s2,60c027c4 <vsprintf+0x16c>
60c028f8:	afa80084 	sw	t0,132(sp)
60c028fc:	00129023 	negu	s2,s2
60c02900:	1000ffb0 	b	60c027c4 <vsprintf+0x16c>
60c02904:	36310010 	ori	s1,s1,0x10
60c02908:	0c3008e6 	jal	60c02398 <skip_atoi>
60c0290c:	27a40084 	addiu	a0,sp,132
60c02910:	8fa80084 	lw	t0,132(sp)
60c02914:	1000fff1 	b	60c028dc <vsprintf+0x284>
60c02918:	00406021 	move	t4,v0
60c0291c:	36310040 	ori	s1,s1,0x40
60c02920:	24060010 	li	a2,16
60c02924:	2405006c 	li	a1,108
60c02928:	10e50003 	beq	a3,a1,60c02938 <vsprintf+0x2e0>
60c0292c:	24040068 	li	a0,104
60c02930:	10e400fb 	beq	a3,a0,60c02d20 <vsprintf+0x6c8>
60c02934:	32220002 	andi	v0,s1,0x2
60c02938:	32220002 	andi	v0,s1,0x2
60c0293c:	104000f6 	beqz	v0,60c02d18 <vsprintf+0x6c0>
60c02940:	26730004 	addiu	s3,s3,4
60c02944:	8e65fffc 	lw	a1,-4(s3)
60c02948:	144000f9 	bnez	v0,60c02d30 <vsprintf+0x6d8>
60c0294c:	02002021 	move	a0,s0
60c02950:	02002821 	move	a1,s0
60c02954:	322e0040 	andi	t6,s1,0x40
60c02958:	3c1060c0 	lui	s0,0x60c0
60c0295c:	260d3b18 	addiu	t5,s0,15128
60c02960:	02205821 	move	t3,s1
60c02964:	02403821 	move	a3,s2
60c02968:	02a05021 	move	t2,s5
60c0296c:	11c00003 	beqz	t6,60c0297c <vsprintf+0x324>
60c02970:	01808021 	move	s0,t4
60c02974:	3c0f60c0 	lui	t7,0x60c0
60c02978:	25ed3b40 	addiu	t5,t7,15168
60c0297c:	31780010 	andi	t8,t3,0x10
60c02980:	13000003 	beqz	t8,60c02990 <vsprintf+0x338>
60c02984:	24dffffe 	addiu	ra,a2,-2
60c02988:	2411fffe 	li	s1,-2
60c0298c:	01715824 	and	t3,t3,s1
60c02990:	2ff90023 	sltiu	t9,ra,35
60c02994:	13200057 	beqz	t9,60c02af4 <vsprintf+0x49c>
60c02998:	00002021 	move	a0,zero
60c0299c:	31620001 	andi	v0,t3,0x1
60c029a0:	240e0030 	li	t6,48
60c029a4:	24120020 	li	s2,32
60c029a8:	31680002 	andi	t0,t3,0x2
60c029ac:	0242700a 	movz	t6,s2,v0
60c029b0:	11000006 	beqz	t0,60c029cc <vsprintf+0x374>
60c029b4:	00008821 	move	s1,zero
60c029b8:	31690004 	andi	t1,t3,0x4
60c029bc:	112000e4 	beqz	t1,60c02d50 <vsprintf+0x6f8>
60c029c0:	31630008 	andi	v1,t3,0x8
60c029c4:	24e7ffff 	addiu	a3,a3,-1
60c029c8:	2411002b 	li	s1,43
60c029cc:	316f0020 	andi	t7,t3,0x20
60c029d0:	11e00007 	beqz	t7,60c029f0 <vsprintf+0x398>
60c029d4:	00004821 	move	t1,zero
60c029d8:	24040010 	li	a0,16
60c029dc:	10c400e1 	beq	a2,a0,60c02d64 <vsprintf+0x70c>
60c029e0:	38d90008 	xori	t9,a2,0x8
60c029e4:	2f380001 	sltiu	t8,t9,1
60c029e8:	00f83823 	subu	a3,a3,t8
60c029ec:	00004821 	move	t1,zero
60c029f0:	16a00044 	bnez	s5,60c02b04 <vsprintf+0x4ac>
60c029f4:	27a80018 	addiu	t0,sp,24
60c029f8:	240a0030 	li	t2,48
60c029fc:	24090001 	li	t1,1
60c02a00:	a3aa0018 	sb	t2,24(sp)
60c02a04:	0189402a 	slt	t0,t4,t1
60c02a08:	01202021 	move	a0,t1
60c02a0c:	0208200a 	movz	a0,s0,t0
60c02a10:	316c0011 	andi	t4,t3,0x11
60c02a14:	15800008 	bnez	t4,60c02a38 <vsprintf+0x3e0>
60c02a18:	00e43823 	subu	a3,a3,a0
60c02a1c:	18e00006 	blez	a3,60c02a38 <vsprintf+0x3e0>
60c02a20:	00000000 	nop
60c02a24:	24020020 	li	v0,32
60c02a28:	24e7ffff 	addiu	a3,a3,-1
60c02a2c:	a0a20000 	sb	v0,0(a1)
60c02a30:	1ce0fffd 	bgtz	a3,60c02a28 <vsprintf+0x3d0>
60c02a34:	24a50001 	addiu	a1,a1,1
60c02a38:	12200003 	beqz	s1,60c02a48 <vsprintf+0x3f0>
60c02a3c:	00000000 	nop
60c02a40:	a0b10000 	sb	s1,0(a1)
60c02a44:	24a50001 	addiu	a1,a1,1
60c02a48:	11e00007 	beqz	t7,60c02a68 <vsprintf+0x410>
60c02a4c:	31780010 	andi	t8,t3,0x10
60c02a50:	24100008 	li	s0,8
60c02a54:	10d000c5 	beq	a2,s0,60c02d6c <vsprintf+0x714>
60c02a58:	240f0010 	li	t7,16
60c02a5c:	10cf00c9 	beq	a2,t7,60c02d84 <vsprintf+0x72c>
60c02a60:	24110030 	li	s1,48
60c02a64:	31780010 	andi	t8,t3,0x10
60c02a68:	17000008 	bnez	t8,60c02a8c <vsprintf+0x434>
60c02a6c:	0124582a 	slt	t3,t1,a0
60c02a70:	10000003 	b	60c02a80 <vsprintf+0x428>
60c02a74:	00000000 	nop
60c02a78:	24e7ffff 	addiu	a3,a3,-1
60c02a7c:	24a50001 	addiu	a1,a1,1
60c02a80:	5ce0fffd 	bgtzl	a3,60c02a78 <vsprintf+0x420>
60c02a84:	a0ae0000 	sb	t6,0(a1)
60c02a88:	0124582a 	slt	t3,t1,a0
60c02a8c:	11600007 	beqz	t3,60c02aac <vsprintf+0x454>
60c02a90:	00000000 	nop
60c02a94:	24030030 	li	v1,48
60c02a98:	2484ffff 	addiu	a0,a0,-1
60c02a9c:	0124702a 	slt	t6,t1,a0
60c02aa0:	a0a30000 	sb	v1,0(a1)
60c02aa4:	15c0fffc 	bnez	t6,60c02a98 <vsprintf+0x440>
60c02aa8:	24a50001 	addiu	a1,a1,1
60c02aac:	19200008 	blez	t1,60c02ad0 <vsprintf+0x478>
60c02ab0:	27a40018 	addiu	a0,sp,24
60c02ab4:	01241821 	addu	v1,t1,a0
60c02ab8:	2463ffff 	addiu	v1,v1,-1
60c02abc:	90790000 	lbu	t9,0(v1)
60c02ac0:	2529ffff 	addiu	t1,t1,-1
60c02ac4:	a0b90000 	sb	t9,0(a1)
60c02ac8:	1d20fffb 	bgtz	t1,60c02ab8 <vsprintf+0x460>
60c02acc:	24a50001 	addiu	a1,a1,1
60c02ad0:	18e00007 	blez	a3,60c02af0 <vsprintf+0x498>
60c02ad4:	8fa80084 	lw	t0,132(sp)
60c02ad8:	24020020 	li	v0,32
60c02adc:	24e7ffff 	addiu	a3,a3,-1
60c02ae0:	a0a20000 	sb	v0,0(a1)
60c02ae4:	1ce0fffd 	bgtz	a3,60c02adc <vsprintf+0x484>
60c02ae8:	24a50001 	addiu	a1,a1,1
60c02aec:	8fa80084 	lw	t0,132(sp)
60c02af0:	00a02021 	move	a0,a1
60c02af4:	25080001 	addiu	t0,t0,1
60c02af8:	00808021 	move	s0,a0
60c02afc:	1000fef4 	b	60c026d0 <vsprintf+0x78>
60c02b00:	afa80084 	sw	t0,132(sp)
60c02b04:	0146001b 	divu	zero,t2,a2
60c02b08:	00c001f4 	teq	a2,zero,0x7
60c02b0c:	25290001 	addiu	t1,t1,1
60c02b10:	00001810 	mfhi	v1
60c02b14:	0000f812 	mflo	ra
60c02b18:	006d1021 	addu	v0,v1,t5
60c02b1c:	90520000 	lbu	s2,0(v0)
60c02b20:	00005012 	mflo	t2
60c02b24:	a1120000 	sb	s2,0(t0)
60c02b28:	13e0ffb6 	beqz	ra,60c02a04 <vsprintf+0x3ac>
60c02b2c:	25080001 	addiu	t0,t0,1
60c02b30:	0146001b 	divu	zero,t2,a2
60c02b34:	00c001f4 	teq	a2,zero,0x7
60c02b38:	25290001 	addiu	t1,t1,1
60c02b3c:	00001810 	mfhi	v1
60c02b40:	0000f812 	mflo	ra
60c02b44:	006d1021 	addu	v0,v1,t5
60c02b48:	90520000 	lbu	s2,0(v0)
60c02b4c:	00005012 	mflo	t2
60c02b50:	a1120000 	sb	s2,0(t0)
60c02b54:	17e0ffeb 	bnez	ra,60c02b04 <vsprintf+0x4ac>
60c02b58:	25080001 	addiu	t0,t0,1
60c02b5c:	1000ffaa 	b	60c02a08 <vsprintf+0x3b0>
60c02b60:	0189402a 	slt	t0,t4,t1
60c02b64:	26730004 	addiu	s3,s3,4
60c02b68:	8e64fffc 	lw	a0,-4(s3)
60c02b6c:	10800083 	beqz	a0,60c02d7c <vsprintf+0x724>
60c02b70:	3c0660c0 	lui	a2,0x60c0
60c02b74:	01802821 	move	a1,t4
60c02b78:	1180000a 	beqz	t4,60c02ba4 <vsprintf+0x54c>
60c02b7c:	00801821 	move	v1,a0
60c02b80:	80820000 	lb	v0,0(a0)
60c02b84:	10400008 	beqz	v0,60c02ba8 <vsprintf+0x550>
60c02b88:	00643023 	subu	a2,v1,a0
60c02b8c:	24a5ffff 	addiu	a1,a1,-1
60c02b90:	10a00004 	beqz	a1,60c02ba4 <vsprintf+0x54c>
60c02b94:	24630001 	addiu	v1,v1,1
60c02b98:	80620000 	lb	v0,0(v1)
60c02b9c:	1440fffc 	bnez	v0,60c02b90 <vsprintf+0x538>
60c02ba0:	24a5ffff 	addiu	a1,a1,-1
60c02ba4:	00643023 	subu	a2,v1,a0
60c02ba8:	322c0010 	andi	t4,s1,0x10
60c02bac:	15800009 	bnez	t4,60c02bd4 <vsprintf+0x57c>
60c02bb0:	00d2282a 	slt	a1,a2,s2
60c02bb4:	10a00007 	beqz	a1,60c02bd4 <vsprintf+0x57c>
60c02bb8:	00000000 	nop
60c02bbc:	24020020 	li	v0,32
60c02bc0:	2652ffff 	addiu	s2,s2,-1
60c02bc4:	00d2282a 	slt	a1,a2,s2
60c02bc8:	a2020000 	sb	v0,0(s0)
60c02bcc:	14a0fffc 	bnez	a1,60c02bc0 <vsprintf+0x568>
60c02bd0:	26100001 	addiu	s0,s0,1
60c02bd4:	18c00007 	blez	a2,60c02bf4 <vsprintf+0x59c>
60c02bd8:	00c01821 	move	v1,a2
60c02bdc:	90870000 	lbu	a3,0(a0)
60c02be0:	2463ffff 	addiu	v1,v1,-1
60c02be4:	a2070000 	sb	a3,0(s0)
60c02be8:	24840001 	addiu	a0,a0,1
60c02bec:	1460fffb 	bnez	v1,60c02bdc <vsprintf+0x584>
60c02bf0:	26100001 	addiu	s0,s0,1
60c02bf4:	10a00006 	beqz	a1,60c02c10 <vsprintf+0x5b8>
60c02bf8:	24030020 	li	v1,32
60c02bfc:	2652ffff 	addiu	s2,s2,-1
60c02c00:	00d2c82a 	slt	t9,a2,s2
60c02c04:	a2030000 	sb	v1,0(s0)
60c02c08:	1720fffc 	bnez	t9,60c02bfc <vsprintf+0x5a4>
60c02c0c:	26100001 	addiu	s0,s0,1
60c02c10:	8fa80084 	lw	t0,132(sp)
60c02c14:	25080001 	addiu	t0,t0,1
60c02c18:	1000fead 	b	60c026d0 <vsprintf+0x78>
60c02c1c:	afa80084 	sw	t0,132(sp)
60c02c20:	241fffff 	li	ra,-1
60c02c24:	125f0035 	beq	s2,ra,60c02cfc <vsprintf+0x6a4>
60c02c28:	26730004 	addiu	s3,s3,4
60c02c2c:	8e65fffc 	lw	a1,-4(s3)
60c02c30:	02002021 	move	a0,s0
60c02c34:	02403821 	move	a3,s2
60c02c38:	24060010 	li	a2,16
60c02c3c:	afac0010 	sw	t4,16(sp)
60c02c40:	0c3008ff 	jal	60c023fc <number_signed>
60c02c44:	afb10014 	sw	s1,20(sp)
60c02c48:	00408021 	move	s0,v0
60c02c4c:	1000fff1 	b	60c02c14 <vsprintf+0x5bc>
60c02c50:	8fa80084 	lw	t0,132(sp)
60c02c54:	1000ff33 	b	60c02924 <vsprintf+0x2cc>
60c02c58:	24060008 	li	a2,8
60c02c5c:	26730004 	addiu	s3,s3,4
60c02c60:	8e72fffc 	lw	s2,-4(s3)
60c02c64:	02141023 	subu	v0,s0,s4
60c02c68:	25080001 	addiu	t0,t0,1
60c02c6c:	ae420000 	sw	v0,0(s2)
60c02c70:	1000fe97 	b	60c026d0 <vsprintf+0x78>
60c02c74:	afa80084 	sw	t0,132(sp)
60c02c78:	1000ff2a 	b	60c02924 <vsprintf+0x2cc>
60c02c7c:	36310080 	ori	s1,s1,0x80
60c02c80:	1000ff28 	b	60c02924 <vsprintf+0x2cc>
60c02c84:	36310002 	ori	s1,s1,0x2
60c02c88:	32280010 	andi	t0,s1,0x10
60c02c8c:	5500000a 	bnezl	t0,60c02cb8 <vsprintf+0x660>
60c02c90:	26730004 	addiu	s3,s3,4
60c02c94:	2652ffff 	addiu	s2,s2,-1
60c02c98:	5a400007 	blezl	s2,60c02cb8 <vsprintf+0x660>
60c02c9c:	26730004 	addiu	s3,s3,4
60c02ca0:	24020020 	li	v0,32
60c02ca4:	2652ffff 	addiu	s2,s2,-1
60c02ca8:	a2020000 	sb	v0,0(s0)
60c02cac:	1e40fffd 	bgtz	s2,60c02ca4 <vsprintf+0x64c>
60c02cb0:	26100001 	addiu	s0,s0,1
60c02cb4:	26730004 	addiu	s3,s3,4
60c02cb8:	8e71fffc 	lw	s1,-4(s3)
60c02cbc:	2647ffff 	addiu	a3,s2,-1
60c02cc0:	a2110000 	sb	s1,0(s0)
60c02cc4:	18e0ffd2 	blez	a3,60c02c10 <vsprintf+0x5b8>
60c02cc8:	26100001 	addiu	s0,s0,1
60c02ccc:	24020020 	li	v0,32
60c02cd0:	24e7ffff 	addiu	a3,a3,-1
60c02cd4:	a2020000 	sb	v0,0(s0)
60c02cd8:	1ce0fffd 	bgtz	a3,60c02cd0 <vsprintf+0x678>
60c02cdc:	26100001 	addiu	s0,s0,1
60c02ce0:	1000ffcc 	b	60c02c14 <vsprintf+0x5bc>
60c02ce4:	8fa80084 	lw	t0,132(sp)
60c02ce8:	24090025 	li	t1,37
60c02cec:	a2090000 	sb	t1,0(s0)
60c02cf0:	8fa80084 	lw	t0,132(sp)
60c02cf4:	1000fe74 	b	60c026c8 <vsprintf+0x70>
60c02cf8:	26100001 	addiu	s0,s0,1
60c02cfc:	24120008 	li	s2,8
60c02d00:	8e65fffc 	lw	a1,-4(s3)
60c02d04:	36310001 	ori	s1,s1,0x1
60c02d08:	02002021 	move	a0,s0
60c02d0c:	02403821 	move	a3,s2
60c02d10:	1000ffca 	b	60c02c3c <vsprintf+0x5e4>
60c02d14:	24060010 	li	a2,16
60c02d18:	1000ff0d 	b	60c02950 <vsprintf+0x2f8>
60c02d1c:	8e75fffc 	lw	s5,-4(s3)
60c02d20:	10400009 	beqz	v0,60c02d48 <vsprintf+0x6f0>
60c02d24:	26730004 	addiu	s3,s3,4
60c02d28:	1000ff07 	b	60c02948 <vsprintf+0x2f0>
60c02d2c:	8665fffc 	lh	a1,-4(s3)
60c02d30:	02403821 	move	a3,s2
60c02d34:	afac0010 	sw	t4,16(sp)
60c02d38:	0c3008ff 	jal	60c023fc <number_signed>
60c02d3c:	afb10014 	sw	s1,20(sp)
60c02d40:	1000ffc2 	b	60c02c4c <vsprintf+0x5f4>
60c02d44:	00408021 	move	s0,v0
60c02d48:	1000ff01 	b	60c02950 <vsprintf+0x2f8>
60c02d4c:	9675fffc 	lhu	s5,-4(s3)
60c02d50:	1060ff1f 	beqz	v1,60c029d0 <vsprintf+0x378>
60c02d54:	316f0020 	andi	t7,t3,0x20
60c02d58:	24e7ffff 	addiu	a3,a3,-1
60c02d5c:	1000ff1c 	b	60c029d0 <vsprintf+0x378>
60c02d60:	24110020 	li	s1,32
60c02d64:	1000ff21 	b	60c029ec <vsprintf+0x394>
60c02d68:	24e7fffe 	addiu	a3,a3,-2
60c02d6c:	240d0030 	li	t5,48
60c02d70:	a0ad0000 	sb	t5,0(a1)
60c02d74:	1000ff3b 	b	60c02a64 <vsprintf+0x40c>
60c02d78:	24a50001 	addiu	a1,a1,1
60c02d7c:	1000ff7d 	b	60c02b74 <vsprintf+0x51c>
60c02d80:	24c43b68 	addiu	a0,a2,15208
60c02d84:	a0b10000 	sb	s1,0(a1)
60c02d88:	91a60021 	lbu	a2,33(t5)
60c02d8c:	a0a60001 	sb	a2,1(a1)
60c02d90:	1000ff34 	b	60c02a64 <vsprintf+0x40c>
60c02d94:	24a50002 	addiu	a1,a1,2

60c02d98 <strcmp>:
60c02d98:	90820000 	lbu	v0,0(a0)
60c02d9c:	90a30000 	lbu	v1,0(a1)
60c02da0:	24840001 	addiu	a0,a0,1
60c02da4:	10400005 	beqz	v0,60c02dbc <strcmp+0x24>
60c02da8:	24a50001 	addiu	a1,a1,1
60c02dac:	5043fffb 	beql	v0,v1,60c02d9c <strcmp+0x4>
60c02db0:	90820000 	lbu	v0,0(a0)
60c02db4:	03e00008 	jr	ra
60c02db8:	00431023 	subu	v0,v0,v1
60c02dbc:	03e00008 	jr	ra
60c02dc0:	00031023 	negu	v0,v1
60c02dc4:	00000000 	nop
60c02dc8:	00000000 	nop
60c02dcc:	00000000 	nop
60c02dd0:	00000000 	nop
60c02dd4:	00000000 	nop
60c02dd8:	00000000 	nop
60c02ddc:	00000000 	nop

60c02de0 <memset>:
60c02de0:	10a00004 	beqz	a1,60c02df4 <memset+0x14>
60c02de4:	00801021 	move	v0,a0
60c02de8:	30a500ff 	andi	a1,a1,0xff
60c02dec:	7ca57a04 	ins	a1,a1,0x8,0x8
60c02df0:	7ca5fc04 	ins	a1,a1,0x10,0x10
60c02df4:	2cc80004 	sltiu	t0,a2,4
60c02df8:	15000039 	bnez	t0,60c02ee0 <small_memset>
60c02dfc:	30880003 	andi	t0,a0,0x3
60c02e00:	11000004 	beqz	t0,60c02e14 <memset+0x34>
60c02e04:	2508fffc 	addiu	t0,t0,-4
60c02e08:	b8850000 	swr	a1,0(a0)
60c02e0c:	00882023 	subu	a0,a0,t0
60c02e10:	00c83021 	addu	a2,a2,t0
60c02e14:	34c9003f 	ori	t1,a2,0x3f
60c02e18:	3929003f 	xori	t1,t1,0x3f
60c02e1c:	11200015 	beqz	t1,60c02e74 <memset_partial>
60c02e20:	30c8003c 	andi	t0,a2,0x3c
60c02e24:	01244821 	addu	t1,t1,a0
60c02e28:	24840040 	addiu	a0,a0,64
60c02e2c:	ac85ffc0 	sw	a1,-64(a0)
60c02e30:	ac85ffc4 	sw	a1,-60(a0)
60c02e34:	ac85ffc8 	sw	a1,-56(a0)
60c02e38:	ac85ffcc 	sw	a1,-52(a0)
60c02e3c:	ac85ffd0 	sw	a1,-48(a0)
60c02e40:	ac85ffd4 	sw	a1,-44(a0)
60c02e44:	ac85ffd8 	sw	a1,-40(a0)
60c02e48:	ac85ffdc 	sw	a1,-36(a0)
60c02e4c:	ac85ffe0 	sw	a1,-32(a0)
60c02e50:	ac85ffe4 	sw	a1,-28(a0)
60c02e54:	ac85ffe8 	sw	a1,-24(a0)
60c02e58:	ac85ffec 	sw	a1,-20(a0)
60c02e5c:	ac85fff0 	sw	a1,-16(a0)
60c02e60:	ac85fff4 	sw	a1,-12(a0)
60c02e64:	ac85fff8 	sw	a1,-8(a0)
60c02e68:	ac85fffc 	sw	a1,-4(a0)
60c02e6c:	1524ffee 	bne	t1,a0,60c02e28 <memset+0x48>
60c02e70:	00000000 	nop

60c02e74 <memset_partial>:
60c02e74:	3c0960c0 	lui	t1,0x60c0
60c02e78:	25292ec8 	addiu	t1,t1,11976
60c02e7c:	01284823 	subu	t1,t1,t0
60c02e80:	01200008 	jr	t1
60c02e84:	00882021 	addu	a0,a0,t0
60c02e88:	ac85ffc0 	sw	a1,-64(a0)
60c02e8c:	ac85ffc4 	sw	a1,-60(a0)
60c02e90:	ac85ffc8 	sw	a1,-56(a0)
60c02e94:	ac85ffcc 	sw	a1,-52(a0)
60c02e98:	ac85ffd0 	sw	a1,-48(a0)
60c02e9c:	ac85ffd4 	sw	a1,-44(a0)
60c02ea0:	ac85ffd8 	sw	a1,-40(a0)
60c02ea4:	ac85ffdc 	sw	a1,-36(a0)
60c02ea8:	ac85ffe0 	sw	a1,-32(a0)
60c02eac:	ac85ffe4 	sw	a1,-28(a0)
60c02eb0:	ac85ffe8 	sw	a1,-24(a0)
60c02eb4:	ac85ffec 	sw	a1,-20(a0)
60c02eb8:	ac85fff0 	sw	a1,-16(a0)
60c02ebc:	ac85fff4 	sw	a1,-12(a0)
60c02ec0:	ac85fff8 	sw	a1,-8(a0)
60c02ec4:	ac85fffc 	sw	a1,-4(a0)
60c02ec8:	30c60003 	andi	a2,a2,0x3
60c02ecc:	10c00002 	beqz	a2,60c02ed8 <memset_partial+0x64>
60c02ed0:	00862021 	addu	a0,a0,a2
60c02ed4:	a885ffff 	swl	a1,-1(a0)
60c02ed8:	03e00008 	jr	ra
60c02edc:	00003021 	move	a2,zero

60c02ee0 <small_memset>:
60c02ee0:	10c00004 	beqz	a2,60c02ef4 <small_memset+0x14>
60c02ee4:	00864821 	addu	t1,a0,a2
60c02ee8:	24840001 	addiu	a0,a0,1
60c02eec:	1524fffe 	bne	t1,a0,60c02ee8 <small_memset+0x8>
60c02ef0:	a085ffff 	sb	a1,-1(a0)
60c02ef4:	03e00008 	jr	ra
60c02ef8:	00003021 	move	a2,zero
60c02efc:	00000000 	nop

60c02f00 <gui_open_ui_res>:
60c02f00:	3c030003 	lui	v1,0x3
60c02f04:	34630013 	ori	v1,v1,0x13
60c02f08:	0000000c 	syscall	# syscall 0x00030013 gui_open_ui_res

60c02f0c <gui_close_resource_file>:
60c02f0c:	3c030003 	lui	v1,0x3
60c02f10:	34630015 	ori	v1,v1,0x15
60c02f14:	0000000c 	syscall	# syscall 0x00030015 gui_close_resource_file

60c02f18 <gui_load_bitmap_into_buffer>:
60c02f18:	3c030003 	lui	v1,0x3
60c02f1c:	34630023 	ori	v1,v1,0x23
60c02f20:	0000000c 	syscall	# syscall 0x00030023 gui_load_bitmap_into_buffer

60c02f24 <gui_screen_update>:
60c02f24:	3c030003 	lui	v1,0x3
60c02f28:	3463003c 	ori	v1,v1,0x3c
60c02f2c:	0000000c 	syscall	# syscall 0x0003003c gui_screen_update

60c02f30 <gui_wm_default_callback>:
60c02f30:	3c030003 	lui	v1,0x3
60c02f34:	34630040 	ori	v1,v1,0x40
60c02f38:	0000000c 	syscall	# syscall 0x00030040 gui_wm_default_callback

60c02f3c <gui_wm_create_window>:
60c02f3c:	3c030003 	lui	v1,0x3
60c02f40:	34630048 	ori	v1,v1,0x48
60c02f44:	0000000c 	syscall	# syscall 0x00030048 gui_wm_create_window

60c02f48 <gui_wm_set_focus>:
60c02f48:	3c030003 	lui	v1,0x3
60c02f4c:	3463004a 	ori	v1,v1,0x4a
60c02f50:	0000000c 	syscall	# syscall 0x0003004a gui_wm_set_focus

60c02f54 <gui_wm_delete_window>:
60c02f54:	3c030003 	lui	v1,0x3
60c02f58:	3463004b 	ori	v1,v1,0x4b
60c02f5c:	0000000c 	syscall	# syscall 0x0003004b gui_wm_delete_window

60c02f60 <gui_dc_get>:
60c02f60:	3c030003 	lui	v1,0x3
60c02f64:	34630056 	ori	v1,v1,0x56
60c02f68:	0000000c 	syscall	# syscall 0x00030056 gui_dc_get

60c02f6c <gui_dc_draw_bitmap_ext>:
60c02f6c:	3c030003 	lui	v1,0x3
60c02f70:	34630073 	ori	v1,v1,0x73
60c02f74:	0000000c 	syscall	# syscall 0x00030073 gui_dc_draw_bitmap_ext

60c02f78 <get_config>:
60c02f78:	3c030011 	lui	v1,0x11
60c02f7c:	0000000c 	syscall	# syscall 0x00110000 get_config
60c02f80:	00000000 	nop

60c02f84 <mmm_id_cmd>:
60c02f84:	3c030018 	lui	v1,0x18
60c02f88:	34630001 	ori	v1,v1,0x1
60c02f8c:	0000000c 	syscall	# syscall 0x00180001 mmm_id_cmd

60c02f90 <mmm_id_close>:
60c02f90:	3c030018 	lui	v1,0x18
60c02f94:	34630002 	ori	v1,v1,0x2
60c02f98:	0000000c 	syscall	# syscall 0x00180002 mmm_id_close

60c02f9c <mmm_id_open>:
60c02f9c:	3c030018 	lui	v1,0x18
60c02fa0:	0000000c 	syscall	# syscall 0x00180000 mmm_id_open

60c02fa4 <id_ipp_cmd>:
60c02fa4:	3c03001b 	lui	v1,0x1b
60c02fa8:	34630001 	ori	v1,v1,0x1
60c02fac:	0000000c 	syscall	# syscall 0x001b0001 id_ipp_cmd

60c02fb0 <id_ipp_close>:
60c02fb0:	3c03001b 	lui	v1,0x1b
60c02fb4:	34630002 	ori	v1,v1,0x2
60c02fb8:	0000000c 	syscall	# syscall 0x001b0002 id_ipp_close

60c02fbc <id_ipp_open>:
60c02fbc:	3c03001b 	lui	v1,0x1b
60c02fc0:	0000000c 	syscall	# syscall 0x001b0000 id_ipp_open

60c02fc4 <os_sched_lock>:
60c02fc4:	3c030001 	lui	v1,0x1
60c02fc8:	34630002 	ori	v1,v1,0x2
60c02fcc:	0000000c 	syscall	# syscall 0x00010002 OSSchedLock

60c02fd0 <os_sched_unlock>:
60c02fd0:	3c030001 	lui	v1,0x1
60c02fd4:	34630003 	ori	v1,v1,0x3
60c02fd8:	0000000c 	syscall	# syscall 0x00010003 OSSchedUnlock

60c02fdc <printf>:
60c02fdc:	3c030001 	lui	v1,0x1
60c02fe0:	34630032 	ori	v1,v1,0x32
60c02fe4:	0000000c 	syscall	# syscall 0x00010032 printf

60c02fe8 <dlopen>:
60c02fe8:	3c030001 	lui	v1,0x1
60c02fec:	3463006c 	ori	v1,v1,0x6c
60c02ff0:	0000000c 	syscall	# syscall 0x0001006c dlopen

60c02ff4 <dlclose>:
60c02ff4:	3c030001 	lui	v1,0x1
60c02ff8:	3463006d 	ori	v1,v1,0x6d
60c02ffc:	0000000c 	syscall	# syscall 0x0001006d dlclose

60c03000 <sys_mem_allocate>:
60c03000:	3c030001 	lui	v1,0x1
60c03004:	34630072 	ori	v1,v1,0x72
60c03008:	0000000c 	syscall	# syscall 0x00010072 sys_mem_allocate

60c0300c <sys_mem_free>:
60c0300c:	3c030001 	lui	v1,0x1
60c03010:	34630073 	ori	v1,v1,0x73
60c03014:	0000000c 	syscall	# syscall 0x00010073 sys_mem_free

60c03018 <os_cpu_store_sr>:
60c03018:	3c030002 	lui	v1,0x2
60c0301c:	34630001 	ori	v1,v1,0x1
60c03020:	0000000c 	syscall	# syscall 0x00020001 os_cpu_store_sr

60c03024 <os_cpu_save_sr>:
60c03024:	3c030002 	lui	v1,0x2
60c03028:	0000000c 	syscall	# syscall 0x00020000 os_cpu_save_sr

60c0302c <get_ab_timer>:
60c0302c:	3c030002 	lui	v1,0x2
60c03030:	3463005c 	ori	v1,v1,0x5c
60c03034:	0000000c 	syscall	# syscall 0x0002005c get_ab_timer

60c03038 <__func__.4>:
60c03038:	7465735f 6675625f 00726566 60c00340     _set_buffer.@..`
60c03048:	60c00318 60c0019c 60c0019c 60c002f8     ...`...`...`...`
60c03058:	60c002b4 60c0019c 60c0019c 60c0019c     ...`...`...`...`
60c03068:	60c00278 60c00240 60c001b0              x..`@..`...`

60c03074 <__func__.8>:
60c03074:	65706f5f 68745f6e 00656d65              _open_theme.

60c03080 <__func__.7>:
60c03080:	696e615f 72705f6d 7365636f 00000073     _anim_process...

60c03090 <__func__.5>:
60c03090:	6365645f 5f65646f 00006263              _decode_cb..

60c0309c <__func__.6>:
60c0309c:	736f705f 72705f74 7365636f 00000073     _post_process...

60c030ac <__func__.0>:
60c030ac:	696e695f 00000074                       _init...

60c030b4 <__func__.1>:
60c030b4:	6365645f 65706f5f 0000006e              _dec_open...

60c030c0 <__func__.2>:
60c030c0:	6572705f 6f72705f 73736563 00000000     _pre_process....

60c030d0 <__func__.3>:
60c030d0:	6c616d5f 5f636f6c 66667562 00007265     _malloc_buffer..

60c030e0 <__func__.0>:
60c030e0:	6e69616d 00000000                       main....

60c030e8 <__func__.1>:
60c030e8:	62696c5f 696e695f 00000074              _lib_init...

60c030f4 <__func__.2>:
60c030f4:	696e695f 00000074                       _init...

60c030fc <__func__.3>:
60c030fc:	65706f5f 68745f6e 00656d65              _open_theme.

60c03108 <__func__.0>:
60c03108:	6d696e61 6f697461 65725f6e 63735f73     animation_res_sc
60c03118:	00656e65                                ene.

60c0311c <__func__.1>:
60c0311c:	696e695f 00000074                       _init...

60c03124 <__func__.2>:
60c03124:	6961705f 0000746e                       _paint..

60c0312c <__FUNCTION__.1>:
60c0312c:	636f7270 5f737365 72617473 00000074     process_start...

60c0313c <__FUNCTION__.0>:
60c0313c:	74735f5f 00747261 60c027a0 60c02710     __start..'.`.'.`
60c0314c:	60c02710 60c02798 60c02710 60c02710     .'.`.'.`.'.`.'.`
60c0315c:	60c02710 60c02710 60c02710 60c02710     .'.`.'.`.'.`.'.`
60c0316c:	60c02710 60c02790 60c02710 60c02788     .'.`.'.`.'.`.'.`
60c0317c:	60c02710 60c02710 60c0270c 60c02ce8     .'.`.'.`.'.`.,.`
60c0318c:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c0319c:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c031ac:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c031bc:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c031cc:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c031dc:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c031ec:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c031fc:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c0320c:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c0321c:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c0322c:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c0323c:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c0324c:	60c02810 60c02810 60c0291c 60c02810     .(.`.(.`.).`.(.`
60c0325c:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c0326c:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c0327c:	60c02810 60c02c88 60c02c80 60c02810     .(.`.,.`.,.`.(.`
60c0328c:	60c02810 60c02810 60c02810 60c02c80     .(.`.(.`.(.`.,.`
60c0329c:	60c02810 60c02810 60c02810 60c02810     .(.`.(.`.(.`.(.`
60c032ac:	60c02c5c 60c02c54 60c02c20 60c02810     \,.`T,.` ,.`.(.`
60c032bc:	60c02810 60c02b64 60c02810 60c02c78     .(.`d+.`.(.`x,.`
60c032cc:	60c02810 60c02810 60c02920 65776f70     .(.`.(.` ).`powe
60c032dc:	5f6e6f72 72617473 6f6d5f74 00006564     ron_start_mode..
60c032ec:	5f666564 65776f70 5f6e6f72 5f636970     def_poweron_pic_
60c032fc:	65646973 676e6f6c 6d616e5f 00000065     sidelong_name...
60c0330c:	5f666564 65776f70 5f6e6f72 5f636970     def_poweron_pic_
60c0331c:	69727075 5f746867 656d616e 00000000     upright_name....
60c0332c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c0333c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c0334c:	62202d2d 65666675 73692072 746f6e20     -- buffer is not
60c0335c:	6f6e6520 20686775 00000a21 6d696e61      enough !...anim
60c0336c:	6f697461 65645f6e 65646f63 63735f72     ation_decoder_sc
60c0337c:	2e656e65 00000063 4f525245 72652852     ene.c...ERROR(er
60c0338c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
60c0339c:	64252c73 2d73252c 62202d2d 65666675     s,%d,%s--- buffe
60c033ac:	73692072 4c554e20 00000a4c 252f7325     r is NULL...%s/%
60c033bc:	00000073 4f525245 72652852 3d6f6e72     s...ERROR(errno=
60c033cc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
60c033dc:	2d73252c 6c202d2d 5f64616f 6e656373     ,%s--- load_scen
60c033ec:	61662065 0a0a6c69 0000000a 4f525245     e fail......ERRO
60c033fc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c0340c:	252d6425 64252c73 2d73252c 64202d2d     %d-%s,%d,%s--- d
60c0341c:	646f6365 6c612065 206d7562 6c696166     ecode album fail
60c0342c:	0a216465 00000000 4f525245 72652852     ed!.....ERROR(er
60c0343c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
60c0344c:	64252c73 2d73252c 0a202d2d 00000000     s,%d,%s--- .....
60c0345c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c0346c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c0347c:	7a202d2d 206d6f6f 6c696166 000a6465     -- zoom failed..
60c0348c:	6d62696c 64696d6d 006f732e 2e707069     libmmmid.so.ipp.
60c0349c:	00006f73 4f525245 72652852 3d6f6e72     so..ERROR(errno=
60c034ac:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
60c034bc:	2d73252c 6c202d2d 5f64616f 6c797473     ,%s--- load_styl
60c034cc:	61662065 0a0a6c69 0000000a 4f525245     e fail......ERRO
60c034dc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c034ec:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
60c034fc:	206e6570 20707069 21727265 00000a0a     pen ipp err!....
60c0350c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c0351c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c0352c:	73202d2d 63207465 626c6c61 206b6361     -- set callback 
60c0353c:	6c696166 0a216465 00000000 4f525245     failed!.....ERRO
60c0354c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c0355c:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
60c0356c:	206e6570 65646f63 72652063 0a0a2172     pen codec err!..
60c0357c:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
60c0358c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
60c0359c:	2d73252c 6f202d2d 206e6570 20707069     ,%s--- open ipp 
60c035ac:	2062696c 21727265 00000a0a 4f525245     lib err!....ERRO
60c035bc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c035cc:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
60c035dc:	206e6570 206d6d6d 21727265 00000a0a     pen mmm err!....
60c035ec:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c035fc:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c0360c:	67202d2d 645f6975 65675f63 61662074     -- gui_dc_get fa
60c0361c:	0a0a6c69 0000000a 4f525245 72652852     il......ERROR(er
60c0362c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
60c0363c:	64252c73 2d73252c 73202d2d 66207465     s,%d,%s--- set f
60c0364c:	20656c69 6c696166 0a216465 00000000     ile failed!.....
60c0365c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c0366c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c0367c:	67202d2d 775f6975 72635f6d 65746165     -- gui_wm_create
60c0368c:	6e69775f 20776f64 6c696166 0a0a6465     _window failed..
60c0369c:	0000000a 00666967 4f525245 72652852     ....gif.ERROR(er
60c036ac:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
60c036bc:	64252c73 2d73252c 67202d2d 69207465     s,%d,%s--- get i
60c036cc:	206f666e 6c696166 000a6465 4f525245     nfo failed..ERRO
60c036dc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c036ec:	252d6425 64252c73 2d73252c 73202d2d     %d-%s,%d,%s--- s
60c036fc:	6d5f7379 615f6d65 636f6c6c 20657461     ys_mem_allocate 
60c0370c:	6c696166 21206465 0000000a 2e697567     failed !....gui.
60c0371c:	00006f73 746e6d2f 7369642f 6c2f616b     so../mnt/diska/l
60c0372c:	732f6269 656c7974 006f732e 6f637061     ib/style.so.apco
60c0373c:	6769666e 006f732e 746e6d2f 7369642f     nfig.so./mnt/dis
60c0374c:	6c2f616b 612f6269 696c7070 6f732e62     ka/lib/applib.so
60c0375c:	00000000 746e6d2f 7369642f 6c2f616b     ..../mnt/diska/l
60c0376c:	632f6269 6f6d6d6f 2f69756e 6d6d6f63     ib/commonui/comm
60c0377c:	69756e6f 006f732e 6d696e61 006e6f5f     onui.so.anim_on.
60c0378c:	252f7325 74732e73 00000079 4f525245     %s/%s.sty...ERRO
60c0379c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c037ac:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
60c037bc:	206e6570 6c797473 6f732e65 72726520     pen style.so err
60c037cc:	0a0a2021 00000000 6d696e61 6f697461     ! ......animatio
60c037dc:	6f705f6e 6f726577 616d5f6e 632e6e69     n_poweron_main.c
60c037ec:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
60c037fc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
60c0380c:	2d73252c 70202d2d 7265776f 69206e6f     ,%s--- poweron i
60c0381c:	2074696e 6f727265 0a0a2172 00000000     nit error!......
60c0382c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c0383c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c0384c:	6f202d2d 206e6570 2e697567 65206f73     -- open gui.so e
60c0385c:	20217272 00000a0a 4f525245 72652852     rr! ....ERROR(er
60c0386c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
60c0387c:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
60c0388c:	6d6d6f63 69756e6f 206f732e 21727265     commonui.so err!
60c0389c:	000a0a20 4f525245 72652852 3d6f6e72      ...ERROR(errno=
60c038ac:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
60c038bc:	2d73252c 6f202d2d 206e6570 6f637061     ,%s--- open apco
60c038cc:	6769666e 206f732e 21727265 000a0a20     nfig.so err! ...
60c038dc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c038ec:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c038fc:	6f202d2d 206e6570 6c707061 732e6269     -- open applib.s
60c0390c:	7265206f 0a202172 0000000a 4f525245     o err! .....ERRO
60c0391c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c0392c:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
60c0393c:	206e6570 6e65706f 7974735f 665f656c     pen open_style_f
60c0394c:	20656c69 21727265 000a0a20 252f7325     ile err! ...%s/%
60c0395c:	65722e73 00000073 6d696e61 6f697461     s.res...animatio
60c0396c:	65725f6e 63735f73 2e656e65 00000063     n_res_scene.c...
60c0397c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c0398c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c0399c:	72202d2d 6c5f7365 5f64616f 6c797473     -- res_load_styl
60c039ac:	61662065 0a0a6c69 0000000a 4f525245     e fail......ERRO
60c039bc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c039cc:	252d6425 64252c73 2d73252c 73202d2d     %d-%s,%d,%s--- s
60c039dc:	656e6563 696e6920 72652074 21726f72     cene init error!
60c039ec:	00000a0a 7665642f 0062662f 4f525245     ..../dev/fb.ERRO
60c039fc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c03a0c:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
60c03a1c:	206e6570 69766564 66206563 61662062     pen device fb fa
60c03a2c:	64656c69 000a0a21 4f525245 72652852     iled!...ERROR(er
60c03a3c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
60c03a4c:	64252c73 2d73252c 69202d2d 6c74636f     s,%d,%s--- ioctl
60c03a5c:	76656420 20656369 66206266 656c6961      device fb faile
60c03a6c:	72202164 253d7465 000a0a64 6362696c     d! ret=%d...libc
60c03a7c:	2e73665f 00006f73 6362696c 2e73665f     _fs.so..libc_fs.
60c03a8c:	6f206f73 206e6570 6f727265 00000a72     so open error...
60c03a9c:	6f727265 25202172 64252c73 b7dece3a     error! %s,%d:...
60c03aac:	b5d2d5a8 697028bd 253d3d64 c4b52964     .....(pid==%d)..
60c03abc:	ccb3f8bd b9b9e1bd 000ae5cc 6f727265     ............erro
60c03acc:	25202172 64252c73 b3f8bd3a bdb4b4cc     r! %s,%d:.......
60c03adc:	b0a7caa8 727265dc 253d6f6e 00000a64     .....errno=%d...
60c03aec:	6f727265 25202172 64252c73 b4d1d23a     error! %s,%d:...
60c03afc:	cfbdb5ef d6b3cdb5 b5d6b3a7 b4eed7c4     ................
60c03b0c:	b3f8bdf3 0afdcacc 00000000 33323130     ............0123
60c03b1c:	37363534 62613938 66656463 6a696867     456789abcdefghij
60c03b2c:	6e6d6c6b 7271706f 76757473 7a797877     klmnopqrstuvwxyz
60c03b3c:	00000000 33323130 37363534 42413938     ....0123456789AB
60c03b4c:	46454443 4a494847 4e4d4c4b 5251504f     CDEFGHIJKLMNOPQR
60c03b5c:	56555453 5a595857 00000000 4c554e3c     STUVWXYZ....<NUL
60c03b6c:	                                         L>.

Disassembly of section .fini:

60c03b70 <_fini>:
60c03b70:	27bdffe0 	addiu	sp,sp,-32
60c03b74:	afbf0014 	sw	ra,20(sp)
60c03b78:	0c30076e 	jal	60c01db8 <__do_global_dtors_aux>
60c03b7c:	00000000 	nop
60c03b80:	8fbf0014 	lw	ra,20(sp)
60c03b84:	27bd0020 	addiu	sp,sp,32
60c03b88:	03e00008 	jr	ra
60c03b8c:	00000000 	nop
