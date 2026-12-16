# apps_anim_off_anim_off.app
# sha256 84e112a8dea5382de3608447e71a02d18893777b5144b2c8482e37c94833869a
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0x60c01e9c
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  60c00000  60c00000  00000080  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         00003a93  60c00020  60c00020  000000a0  2**5
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  60c03ab4  60c03ab4  00003b34  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        00000008  60c04000  60c04000  00003b54  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  60c04008  60c04008  00003b5c  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         00000004  60c04014  60c04014  00003b68  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .bss          00000540  60c04018  60c04018  00003b6c  2**2
#                   ALLOC
#   7 .reginfo      00000018  00000000  00000000  00003b6c  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   8 .pdr          00000c20  00000000  00000000  00003b84  2**2
#                   CONTENTS, READONLY
#   9 .mdebug.abi32 00000000  00000000  00000000  000047a4  2**0
#                   CONTENTS, READONLY
#  10 .debug_abbrev 00000cab  00000000  00000000  000047a4  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_info   000046a0  00000000  00000000  0000544f  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_line   00000ee7  00000000  00000000  00009aef  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_frame  000002ec  00000000  00000000  0000a9d8  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_pubnames 00000368  00000000  00000000  0000acc4  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_aranges 000001b0  00000000  00000000  0000b030  2**3
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .debug_str    0000201a  00000000  00000000  0000b1e0  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  17 .comment      0000022f  00000000  00000000  0000d1fa  2**0
#                   CONTENTS, READONLY
#  18 .debug_ranges 00000240  00000000  00000000  0000d429  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS



Disassembly of section .init:

60c00000 <_init>:
60c00000:	27bdffe0 	addiu	sp,sp,-32
60c00004:	afbf0014 	sw	ra,20(sp)
60c00008:	0c300828 	jal	60c020a0 <__do_global_ctors_aux>
60c0000c:	00000000 	nop
60c00010:	8fbf0014 	lw	ra,20(sp)
60c00014:	27bd0020 	addiu	sp,sp,32
60c00018:	03e00008 	jr	ra
60c0001c:	00000000 	nop

Disassembly of section .text:

60c00020 <animation_cfg_read_start_mode>:
60c00020:	27bdffe0 	addiu	sp,sp,-32
60c00024:	3c0460c0 	lui	a0,0x60c0
60c00028:	24843218 	addiu	a0,a0,12824
60c0002c:	27a50010 	addiu	a1,sp,16
60c00030:	24060004 	li	a2,4
60c00034:	afbf0018 	sw	ra,24(sp)
60c00038:	0c300bae 	jal	60c02eb8 <get_config>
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
60c000a8:	24c43230 	addiu	a0,a2,12848
60c000ac:	1040000b 	beqz	v0,60c000dc <animation_cfg_read_filename+0x58>
60c000b0:	24060400 	li	a2,1024
60c000b4:	0c300bae 	jal	60c02eb8 <get_config>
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
60c000e4:	24e43250 	addiu	a0,a3,12880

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
60c0010c:	24c4322c 	addiu	a0,a2,12844
60c00110:	1040000b 	beqz	v0,60c00140 <animation_cfg_read_def_filename+0x58>
60c00114:	24060400 	li	a2,1024
60c00118:	0c300bae 	jal	60c02eb8 <get_config>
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
60c00148:	24e4324c 	addiu	a0,a3,12876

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
60c00188:	25cd2f84 	addiu	t5,t6,12164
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
60c001ec:	0c30084e 	jal	60c02138 <__errno>
60c001f0:	00000000 	nop
60c001f4:	0c300845 	jal	60c02114 <getpid>
60c001f8:	00408021 	move	s0,v0
60c001fc:	3c0a60c0 	lui	t2,0x60c0
60c00200:	3c0960c0 	lui	t1,0x60c0
60c00204:	8e050000 	lw	a1,0(s0)
60c00208:	2544326c 	addiu	a0,t2,12908
60c0020c:	00403021 	move	a2,v0
60c00210:	252732a8 	addiu	a3,t1,12968
60c00214:	2403012c 	li	v1,300
60c00218:	3c0b60c0 	lui	t3,0x60c0
60c0021c:	256c2f78 	addiu	t4,t3,12152
60c00220:	afa30010 	sw	v1,16(sp)
60c00224:	0c300bc7 	jal	60c02f1c <printf>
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
60c00360:	0c30084e 	jal	60c02138 <__errno>
60c00364:	00000000 	nop
60c00368:	0c300845 	jal	60c02114 <getpid>
60c0036c:	00408021 	move	s0,v0
60c00370:	3c0460c0 	lui	a0,0x60c0
60c00374:	3c0760c0 	lui	a3,0x60c0
60c00378:	8e050000 	lw	a1,0(s0)
60c0037c:	248432c4 	addiu	a0,a0,12996
60c00380:	00403021 	move	a2,v0
60c00384:	24e732a8 	addiu	a3,a3,12968
60c00388:	1000ffa3 	b	60c00218 <_set_buffer+0xcc>
60c0038c:	24030092 	li	v1,146

60c00390 <decoder_load_style>:
60c00390:	27bdfbc8 	addiu	sp,sp,-1080
60c00394:	afb1041c 	sw	s1,1052(sp)
60c00398:	27b10018 	addiu	s1,sp,24
60c0039c:	00002821 	move	a1,zero
60c003a0:	24060400 	li	a2,1024
60c003a4:	afb5042c 	sw	s5,1068(sp)
60c003a8:	0080a821 	move	s5,a0
60c003ac:	02202021 	move	a0,s1
60c003b0:	afbf0430 	sw	ra,1072(sp)
60c003b4:	afb30424 	sw	s3,1060(sp)
60c003b8:	afb00418 	sw	s0,1048(sp)
60c003bc:	afb40428 	sw	s4,1064(sp)
60c003c0:	0c300b48 	jal	60c02d20 <memset>
60c003c4:	afb20420 	sw	s2,1056(sp)
60c003c8:	0c30073f 	jal	60c01cfc <sty_get_view_rotation>
60c003cc:	24130001 	li	s3,1
60c003d0:	00408021 	move	s0,v0
60c003d4:	0c300742 	jal	60c01d08 <sty_set_screen_rotation>
60c003d8:	00402021 	move	a0,v0
60c003dc:	02002021 	move	a0,s0
60c003e0:	0c300021 	jal	60c00084 <animation_cfg_read_filename>
60c003e4:	02202821 	move	a1,s1
60c003e8:	1440001f 	bnez	v0,60c00468 <decoder_load_style+0xd8>
60c003ec:	02002021 	move	a0,s0
60c003f0:	0c30003a 	jal	60c000e8 <animation_cfg_read_def_filename>
60c003f4:	02202821 	move	a1,s1
60c003f8:	10530062 	beq	v0,s3,60c00584 <decoder_load_style+0x1f4>
60c003fc:	00000000 	nop
60c00400:	3a0900b4 	xori	t1,s0,0xb4
60c00404:	2d280001 	sltiu	t0,t1,1
60c00408:	2e070001 	sltiu	a3,s0,1
60c0040c:	00e81025 	or	v0,a3,t0
60c00410:	1040002f 	beqz	v0,60c004d0 <decoder_load_style+0x140>
60c00414:	3c0d60c0 	lui	t5,0x60c0
60c00418:	3c0b60c0 	lui	t3,0x60c0
60c0041c:	3c0a2dd7 	lui	t2,0x2dd7
60c00420:	8d644554 	lw	a0,17748(t3)
60c00424:	0c300705 	jal	60c01c14 <load_scene>
60c00428:	35451c48 	ori	a1,t2,0x1c48
60c0042c:	1040002e 	beqz	v0,60c004e8 <decoder_load_style+0x158>
60c00430:	00408021 	move	s0,v0
60c00434:	0c30073c 	jal	60c01cf0 <sty_set_app_scene>
60c00438:	00402021 	move	a0,v0
60c0043c:	aeb00004 	sw	s0,4(s5)
60c00440:	8fbf0430 	lw	ra,1072(sp)
60c00444:	8fb5042c 	lw	s5,1068(sp)
60c00448:	8fb40428 	lw	s4,1064(sp)
60c0044c:	8fb30424 	lw	s3,1060(sp)
60c00450:	8fb20420 	lw	s2,1056(sp)
60c00454:	8fb1041c 	lw	s1,1052(sp)
60c00458:	8fb00418 	lw	s0,1048(sp)
60c0045c:	24020001 	li	v0,1
60c00460:	03e00008 	jr	ra
60c00464:	27bd0438 	addiu	sp,sp,1080
60c00468:	0c300745 	jal	60c01d14 <sys_get_app_theme_res_dir>
60c0046c:	00000000 	nop
60c00470:	3c0560c0 	lui	a1,0x60c0
60c00474:	3c0360c0 	lui	v1,0x60c0
60c00478:	24b2413c 	addiu	s2,a1,16700
60c0047c:	247432f8 	addiu	s4,v1,13048
60c00480:	02402021 	move	a0,s2
60c00484:	24050400 	li	a1,1024
60c00488:	00403821 	move	a3,v0
60c0048c:	02803021 	move	a2,s4
60c00490:	0c30087d 	jal	60c021f4 <snprintf>
60c00494:	afb10010 	sw	s1,16(sp)
60c00498:	02402021 	move	a0,s2
60c0049c:	0c30087b 	jal	60c021ec <open>
60c004a0:	00002821 	move	a1,zero
60c004a4:	04400029 	bltz	v0,60c0054c <decoder_load_style+0x1bc>
60c004a8:	02002021 	move	a0,s0
60c004ac:	0c300875 	jal	60c021d4 <close>
60c004b0:	00402021 	move	a0,v0
60c004b4:	3a0900b4 	xori	t1,s0,0xb4
60c004b8:	2d280001 	sltiu	t0,t1,1
60c004bc:	2e070001 	sltiu	a3,s0,1
60c004c0:	00e81025 	or	v0,a3,t0
60c004c4:	1440ffd5 	bnez	v0,60c0041c <decoder_load_style+0x8c>
60c004c8:	3c0b60c0 	lui	t3,0x60c0
60c004cc:	3c0d60c0 	lui	t5,0x60c0
60c004d0:	3c0cffa7 	lui	t4,0xffa7
60c004d4:	8da44554 	lw	a0,17748(t5)
60c004d8:	0c300705 	jal	60c01c14 <load_scene>
60c004dc:	3585258c 	ori	a1,t4,0x258c
60c004e0:	1440ffd4 	bnez	v0,60c00434 <decoder_load_style+0xa4>
60c004e4:	00408021 	move	s0,v0
60c004e8:	0c30084e 	jal	60c02138 <__errno>
60c004ec:	3c1260c0 	lui	s2,0x60c0
60c004f0:	0c300845 	jal	60c02114 <getpid>
60c004f4:	00409821 	move	s3,v0
60c004f8:	3c1160c0 	lui	s1,0x60c0
60c004fc:	8e650000 	lw	a1,0(s3)
60c00500:	3c0f60c0 	lui	t7,0x60c0
60c00504:	26443300 	addiu	a0,s2,13056
60c00508:	262732a8 	addiu	a3,s1,12968
60c0050c:	24100222 	li	s0,546
60c00510:	25ee2fb4 	addiu	t6,t7,12212
60c00514:	00403021 	move	a2,v0
60c00518:	afb00010 	sw	s0,16(sp)
60c0051c:	0c300bc7 	jal	60c02f1c <printf>
60c00520:	afae0014 	sw	t6,20(sp)
60c00524:	8fbf0430 	lw	ra,1072(sp)
60c00528:	8fb5042c 	lw	s5,1068(sp)
60c0052c:	8fb40428 	lw	s4,1064(sp)
60c00530:	8fb30424 	lw	s3,1060(sp)
60c00534:	8fb20420 	lw	s2,1056(sp)
60c00538:	8fb1041c 	lw	s1,1052(sp)
60c0053c:	8fb00418 	lw	s0,1048(sp)
60c00540:	00001021 	move	v0,zero
60c00544:	03e00008 	jr	ra
60c00548:	27bd0438 	addiu	sp,sp,1080
60c0054c:	0c30003a 	jal	60c000e8 <animation_cfg_read_def_filename>
60c00550:	02202821 	move	a1,s1
60c00554:	5453ffab 	bnel	v0,s3,60c00404 <decoder_load_style+0x74>
60c00558:	3a0900b4 	xori	t1,s0,0xb4
60c0055c:	0c300745 	jal	60c01d14 <sys_get_app_theme_res_dir>
60c00560:	00000000 	nop
60c00564:	00403821 	move	a3,v0
60c00568:	02402021 	move	a0,s2
60c0056c:	02803021 	move	a2,s4
60c00570:	24050400 	li	a1,1024
60c00574:	0c30087d 	jal	60c021f4 <snprintf>
60c00578:	afb10010 	sw	s1,16(sp)
60c0057c:	1000ffa1 	b	60c00404 <decoder_load_style+0x74>
60c00580:	3a0900b4 	xori	t1,s0,0xb4
60c00584:	0c300745 	jal	60c01d14 <sys_get_app_theme_res_dir>
60c00588:	00000000 	nop
60c0058c:	3c0460c0 	lui	a0,0x60c0
60c00590:	3c0660c0 	lui	a2,0x60c0
60c00594:	2484413c 	addiu	a0,a0,16700
60c00598:	24c632f8 	addiu	a2,a2,13048
60c0059c:	00403821 	move	a3,v0
60c005a0:	24050400 	li	a1,1024
60c005a4:	0c30087d 	jal	60c021f4 <snprintf>
60c005a8:	afb10010 	sw	s1,16(sp)
60c005ac:	1000ff95 	b	60c00404 <decoder_load_style+0x74>
60c005b0:	3a0900b4 	xori	t1,s0,0xb4

60c005b4 <_proc_timer_paint>:
60c005b4:	3c0460c0 	lui	a0,0x60c0
60c005b8:	248b40c4 	addiu	t3,a0,16580
60c005bc:	3c0560c0 	lui	a1,0x60c0
60c005c0:	27bdffb8 	addiu	sp,sp,-72
60c005c4:	8ca44138 	lw	a0,16696(a1)
60c005c8:	8d66000c 	lw	a2,12(t3)
60c005cc:	8d650014 	lw	a1,20(t3)
60c005d0:	8d690008 	lw	t1,8(t3)
60c005d4:	8d6a0004 	lw	t2,4(t3)
60c005d8:	8d670010 	lw	a3,16(t3)
60c005dc:	24080002 	li	t0,2
60c005e0:	afb1003c 	sw	s1,60(sp)
60c005e4:	3c1160c0 	lui	s1,0x60c0
60c005e8:	afbf0044 	sw	ra,68(sp)
60c005ec:	afb20040 	sw	s2,64(sp)
60c005f0:	afb00038 	sw	s0,56(sp)
60c005f4:	afaa0010 	sw	t2,16(sp)
60c005f8:	afa90014 	sw	t1,20(sp)
60c005fc:	0c300bab 	jal	60c02eac <gui_dc_draw_bitmap_ext>
60c00600:	afa80018 	sw	t0,24(sp)
60c00604:	0c300b99 	jal	60c02e64 <gui_screen_update>
60c00608:	00000000 	nop
60c0060c:	8e24401c 	lw	a0,16412(s1)
60c00610:	3c0260c0 	lui	v0,0x60c0
60c00614:	3c0360c0 	lui	v1,0x60c0
60c00618:	24050096 	li	a1,150
60c0061c:	27a60020 	addiu	a2,sp,32
60c00620:	2450403c 	addiu	s0,v0,16444
60c00624:	0c300bb1 	jal	60c02ec4 <mmm_id_cmd>
60c00628:	24724080 	addiu	s2,v1,16512
60c0062c:	14400032 	bnez	v0,60c006f8 <_proc_timer_paint+0x144>
60c00630:	3c0e60c0 	lui	t6,0x60c0
60c00634:	8dcd4030 	lw	t5,16432(t6)
60c00638:	240c0001 	li	t4,1
60c0063c:	11ac000a 	beq	t5,t4,60c00668 <_proc_timer_paint+0xb4>
60c00640:	8faf0028 	lw	t7,40(sp)
60c00644:	0c300739 	jal	60c01ce4 <exit_msg_loop>
60c00648:	00000000 	nop
60c0064c:	8fbf0044 	lw	ra,68(sp)
60c00650:	8fb20040 	lw	s2,64(sp)
60c00654:	8fb1003c 	lw	s1,60(sp)
60c00658:	8fb00038 	lw	s0,56(sp)
60c0065c:	00001021 	move	v0,zero
60c00660:	03e00008 	jr	ra
60c00664:	27bd0048 	addiu	sp,sp,72
60c00668:	15e0fff6 	bnez	t7,60c00644 <_proc_timer_paint+0x90>
60c0066c:	02003021 	move	a2,s0
60c00670:	afb00030 	sw	s0,48(sp)
60c00674:	02403821 	move	a3,s2
60c00678:	26080040 	addiu	t0,s0,64
60c0067c:	8cc30000 	lw	v1,0(a2)
60c00680:	8cdf0004 	lw	ra,4(a2)
60c00684:	8cd90008 	lw	t9,8(a2)
60c00688:	8cd8000c 	lw	t8,12(a2)
60c0068c:	24c60010 	addiu	a2,a2,16
60c00690:	ace30000 	sw	v1,0(a3)
60c00694:	acff0004 	sw	ra,4(a3)
60c00698:	acf90008 	sw	t9,8(a3)
60c0069c:	acf8000c 	sw	t8,12(a3)
60c006a0:	14c8fff6 	bne	a2,t0,60c0067c <_proc_timer_paint+0xc8>
60c006a4:	24e70010 	addiu	a3,a3,16
60c006a8:	8cc20000 	lw	v0,0(a2)
60c006ac:	8e24401c 	lw	a0,16412(s1)
60c006b0:	24050097 	li	a1,151
60c006b4:	27a60030 	addiu	a2,sp,48
60c006b8:	ace20000 	sw	v0,0(a3)
60c006bc:	0c300bb1 	jal	60c02ec4 <mmm_id_cmd>
60c006c0:	afb20034 	sw	s2,52(sp)
60c006c4:	1040ffe2 	beqz	v0,60c00650 <_proc_timer_paint+0x9c>
60c006c8:	8fbf0044 	lw	ra,68(sp)
60c006cc:	0c30084e 	jal	60c02138 <__errno>
60c006d0:	3c1260c0 	lui	s2,0x60c0
60c006d4:	0c300845 	jal	60c02114 <getpid>
60c006d8:	00408021 	move	s0,v0
60c006dc:	3c1160c0 	lui	s1,0x60c0
60c006e0:	8e050000 	lw	a1,0(s0)
60c006e4:	26443338 	addiu	a0,s2,13112
60c006e8:	00403021 	move	a2,v0
60c006ec:	262732a8 	addiu	a3,s1,12968
60c006f0:	1000000c 	b	60c00724 <_proc_timer_paint+0x170>
60c006f4:	240301c9 	li	v1,457
60c006f8:	0c30084e 	jal	60c02138 <__errno>
60c006fc:	00000000 	nop
60c00700:	0c300845 	jal	60c02114 <getpid>
60c00704:	00408021 	move	s0,v0
60c00708:	3c0660c0 	lui	a2,0x60c0
60c0070c:	3c0760c0 	lui	a3,0x60c0
60c00710:	8e050000 	lw	a1,0(s0)
60c00714:	24c43374 	addiu	a0,a2,13172
60c00718:	24e732a8 	addiu	a3,a3,12968
60c0071c:	00403021 	move	a2,v0
60c00720:	240301b9 	li	v1,441
60c00724:	3c0960c0 	lui	t1,0x60c0
60c00728:	25282fc0 	addiu	t0,t1,12224
60c0072c:	afa30010 	sw	v1,16(sp)
60c00730:	0c300bc7 	jal	60c02f1c <printf>
60c00734:	afa80014 	sw	t0,20(sp)
60c00738:	1000ffc2 	b	60c00644 <_proc_timer_paint+0x90>
60c0073c:	00000000 	nop

60c00740 <_decode_cb>:
60c00740:	27bdffc0 	addiu	sp,sp,-64
60c00744:	afb00030 	sw	s0,48(sp)
60c00748:	afbf003c 	sw	ra,60(sp)
60c0074c:	afb20038 	sw	s2,56(sp)
60c00750:	afb10034 	sw	s1,52(sp)
60c00754:	3c1060c0 	lui	s0,0x60c0
60c00758:	8e04401c 	lw	a0,16412(s0)
60c0075c:	24050096 	li	a1,150
60c00760:	0c300bb1 	jal	60c02ec4 <mmm_id_cmd>
60c00764:	27a60018 	addiu	a2,sp,24
60c00768:	14400006 	bnez	v0,60c00784 <_decode_cb+0x44>
60c0076c:	8fbf003c 	lw	ra,60(sp)
60c00770:	8fa30018 	lw	v1,24(sp)
60c00774:	24020001 	li	v0,1
60c00778:	10620007 	beq	v1,v0,60c00798 <_decode_cb+0x58>
60c0077c:	3c0860c0 	lui	t0,0x60c0
60c00780:	8fbf003c 	lw	ra,60(sp)
60c00784:	8fb20038 	lw	s2,56(sp)
60c00788:	8fb10034 	lw	s1,52(sp)
60c0078c:	8fb00030 	lw	s0,48(sp)
60c00790:	03e00008 	jr	ra
60c00794:	27bd0040 	addiu	sp,sp,64
60c00798:	250b403c 	addiu	t3,t0,16444
60c0079c:	8d660008 	lw	a2,8(t3)
60c007a0:	8e07401c 	lw	a3,16412(s0)
60c007a4:	3c0860c0 	lui	t0,0x60c0
60c007a8:	8d6a000c 	lw	t2,12(t3)
60c007ac:	8d690010 	lw	t1,16(t3)
60c007b0:	8d650004 	lw	a1,4(t3)
60c007b4:	251040c4 	addiu	s0,t0,16580
60c007b8:	3c0460c0 	lui	a0,0x60c0
60c007bc:	ae0a000c 	sw	t2,12(s0)
60c007c0:	ae090010 	sw	t1,16(s0)
60c007c4:	ae050004 	sw	a1,4(s0)
60c007c8:	ae060008 	sw	a2,8(s0)
60c007cc:	10e00008 	beqz	a3,60c007f0 <_decode_cb+0xb0>
60c007d0:	24914080 	addiu	s1,a0,16512
60c007d4:	3c1260c0 	lui	s2,0x60c0
60c007d8:	8e4f4018 	lw	t7,16408(s2)
60c007dc:	2e2e0001 	sltiu	t6,s1,1
60c007e0:	2ded0001 	sltiu	t5,t7,1
60c007e4:	01ae6025 	or	t4,t5,t6
60c007e8:	11800022 	beqz	t4,60c00874 <_decode_cb+0x134>
60c007ec:	3c1960c0 	lui	t9,0x60c0
60c007f0:	0c30084e 	jal	60c02138 <__errno>
60c007f4:	3c1060c0 	lui	s0,0x60c0
60c007f8:	0c300845 	jal	60c02114 <getpid>
60c007fc:	00408821 	move	s1,v0
60c00800:	8e250000 	lw	a1,0(s1)
60c00804:	3c0460c0 	lui	a0,0x60c0
60c00808:	3c0760c0 	lui	a3,0x60c0
60c0080c:	3c0960c0 	lui	t1,0x60c0
60c00810:	00403021 	move	a2,v0
60c00814:	240a02be 	li	t2,702
60c00818:	25222fd0 	addiu	v0,t1,12240
60c0081c:	24843374 	addiu	a0,a0,13172
60c00820:	24e732a8 	addiu	a3,a3,12968
60c00824:	afaa0010 	sw	t2,16(sp)
60c00828:	0c300bc7 	jal	60c02f1c <printf>
60c0082c:	afa20014 	sw	v0,20(sp)
60c00830:	8e044014 	lw	a0,16404(s0)
60c00834:	18800009 	blez	a0,60c0085c <_decode_cb+0x11c>
60c00838:	3c0660c0 	lui	a2,0x60c0
60c0083c:	0c300721 	jal	60c01c84 <restart_timer>
60c00840:	00000000 	nop
60c00844:	8fbf003c 	lw	ra,60(sp)
60c00848:	8fb20038 	lw	s2,56(sp)
60c0084c:	8fb10034 	lw	s1,52(sp)
60c00850:	8fb00030 	lw	s0,48(sp)
60c00854:	03e00008 	jr	ra
60c00858:	27bd0040 	addiu	sp,sp,64
60c0085c:	24c505b4 	addiu	a1,a2,1460
60c00860:	24040001 	li	a0,1
60c00864:	0c30071e 	jal	60c01c78 <set_single_shot_timer>
60c00868:	00003021 	move	a2,zero
60c0086c:	1000ffc4 	b	60c00780 <_decode_cb+0x40>
60c00870:	ae024014 	sw	v0,16404(s0)
60c00874:	3c1860c0 	lui	t8,0x60c0
60c00878:	8f244034 	lw	a0,16436(t9)
60c0087c:	8f054038 	lw	a1,16440(t8)
60c00880:	02003021 	move	a2,s0
60c00884:	0c300053 	jal	60c0014c <_set_buffer>
60c00888:	ad0040c4 	sw	zero,16580(t0)
60c0088c:	8e444018 	lw	a0,16408(s2)
60c00890:	24050005 	li	a1,5
60c00894:	27a60028 	addiu	a2,sp,40
60c00898:	afb10028 	sw	s1,40(sp)
60c0089c:	0c300bb9 	jal	60c02ee4 <id_ipp_cmd>
60c008a0:	afb0002c 	sw	s0,44(sp)
60c008a4:	1040ffe2 	beqz	v0,60c00830 <_decode_cb+0xf0>
60c008a8:	3c1060c0 	lui	s0,0x60c0
60c008ac:	0c30084e 	jal	60c02138 <__errno>
60c008b0:	3c1160c0 	lui	s1,0x60c0
60c008b4:	0c300845 	jal	60c02114 <getpid>
60c008b8:	00408021 	move	s0,v0
60c008bc:	8e050000 	lw	a1,0(s0)
60c008c0:	3c0360c0 	lui	v1,0x60c0
60c008c4:	3c1f60c0 	lui	ra,0x60c0
60c008c8:	241201a8 	li	s2,424
60c008cc:	26302fdc 	addiu	s0,s1,12252
60c008d0:	2464339c 	addiu	a0,v1,13212
60c008d4:	00403021 	move	a2,v0
60c008d8:	27e732a8 	addiu	a3,ra,12968
60c008dc:	afb20010 	sw	s2,16(sp)
60c008e0:	0c300bc7 	jal	60c02f1c <printf>
60c008e4:	afb00014 	sw	s0,20(sp)
60c008e8:	1000ffc1 	b	60c007f0 <_decode_cb+0xb0>
60c008ec:	00000000 	nop

60c008f0 <_callback>:
60c008f0:	08300b9c 	j	60c02e70 <gui_wm_default_callback>
60c008f4:	00000000 	nop

60c008f8 <animation_decoder_scene>:
60c008f8:	27bdfb70 	addiu	sp,sp,-1168
60c008fc:	afb30474 	sw	s3,1140(sp)
60c00900:	00002821 	move	a1,zero
60c00904:	24060010 	li	a2,16
60c00908:	3c1360c0 	lui	s3,0x60c0
60c0090c:	afb20470 	sw	s2,1136(sp)
60c00910:	afbf048c 	sw	ra,1164(sp)
60c00914:	afbe0488 	sw	s8,1160(sp)
60c00918:	afb70484 	sw	s7,1156(sp)
60c0091c:	afb60480 	sw	s6,1152(sp)
60c00920:	afb5047c 	sw	s5,1148(sp)
60c00924:	afb40478 	sw	s4,1144(sp)
60c00928:	afb1046c 	sw	s1,1132(sp)
60c0092c:	afb00468 	sw	s0,1128(sp)
60c00930:	0c300b48 	jal	60c02d20 <memset>
60c00934:	00809021 	move	s2,a0
60c00938:	8e634024 	lw	v1,16420(s3)
60c0093c:	106000dc 	beqz	v1,60c00cb0 <animation_decoder_scene+0x3b8>
60c00940:	3c0460c0 	lui	a0,0x60c0
60c00944:	3c1460c0 	lui	s4,0x60c0
60c00948:	8e854020 	lw	a1,16416(s4)
60c0094c:	10a00118 	beqz	a1,60c00db0 <animation_decoder_scene+0x4b8>
60c00950:	3c0a60c0 	lui	t2,0x60c0
60c00954:	3c1560c0 	lui	s5,0x60c0
60c00958:	8eb6401c 	lw	s6,16412(s5)
60c0095c:	12c0012b 	beqz	s6,60c00e0c <animation_decoder_scene+0x514>
60c00960:	00000000 	nop
60c00964:	3c1760c0 	lui	s7,0x60c0
60c00968:	8ee34018 	lw	v1,16408(s7)
60c0096c:	10600049 	beqz	v1,60c00a94 <animation_decoder_scene+0x19c>
60c00970:	00000000 	nop
60c00974:	0c3000e4 	jal	60c00390 <decoder_load_style>
60c00978:	02402021 	move	a0,s2
60c0097c:	5440005b 	bnezl	v0,60c00aec <animation_decoder_scene+0x1f4>
60c00980:	8e420004 	lw	v0,4(s2)
60c00984:	0c30084e 	jal	60c02138 <__errno>
60c00988:	00000000 	nop
60c0098c:	0c300845 	jal	60c02114 <getpid>
60c00990:	0040b021 	move	s6,v0
60c00994:	3c0660c0 	lui	a2,0x60c0
60c00998:	3c0760c0 	lui	a3,0x60c0
60c0099c:	240302f5 	li	v1,757
60c009a0:	3c0a60c0 	lui	t2,0x60c0
60c009a4:	8ec50000 	lw	a1,0(s6)
60c009a8:	24c433e0 	addiu	a0,a2,13280
60c009ac:	24e732a8 	addiu	a3,a3,12968
60c009b0:	00403021 	move	a2,v0
60c009b4:	afa30010 	sw	v1,16(sp)
60c009b8:	25422fec 	addiu	v0,t2,12268
60c009bc:	0c300bc7 	jal	60c02f1c <printf>
60c009c0:	afa20014 	sw	v0,20(sp)
60c009c4:	3c0360c0 	lui	v1,0x60c0
60c009c8:	3c0860c0 	lui	t0,0x60c0
60c009cc:	afa30458 	sw	v1,1112(sp)
60c009d0:	afa80460 	sw	t0,1120(sp)
60c009d4:	3c1160c0 	lui	s1,0x60c0
60c009d8:	8e244014 	lw	a0,16404(s1)
60c009dc:	2410ffff 	li	s0,-1
60c009e0:	50900005 	beql	a0,s0,60c009f8 <animation_decoder_scene+0x100>
60c009e4:	8e440008 	lw	a0,8(s2)
60c009e8:	0c300724 	jal	60c01c90 <kill_timer>
60c009ec:	00000000 	nop
60c009f0:	ae304014 	sw	s0,16404(s1)
60c009f4:	8e440008 	lw	a0,8(s2)
60c009f8:	18800004 	blez	a0,60c00a0c <animation_decoder_scene+0x114>
60c009fc:	00000000 	nop
60c00a00:	0c300ba5 	jal	60c02e94 <gui_wm_delete_window>
60c00a04:	00000000 	nop
60c00a08:	ae500008 	sw	s0,8(s2)
60c00a0c:	0c300709 	jal	60c01c24 <free_scene>
60c00a10:	8e440004 	lw	a0,4(s2)
60c00a14:	8ea4401c 	lw	a0,16412(s5)
60c00a18:	148000e1 	bnez	a0,60c00da0 <animation_decoder_scene+0x4a8>
60c00a1c:	ae400004 	sw	zero,4(s2)
60c00a20:	8ee44018 	lw	a0,16408(s7)
60c00a24:	148000da 	bnez	a0,60c00d90 <animation_decoder_scene+0x498>
60c00a28:	00000000 	nop
60c00a2c:	8e644024 	lw	a0,16420(s3)
60c00a30:	148000d3 	bnez	a0,60c00d80 <animation_decoder_scene+0x488>
60c00a34:	00000000 	nop
60c00a38:	8e844020 	lw	a0,16416(s4)
60c00a3c:	148000cc 	bnez	a0,60c00d70 <animation_decoder_scene+0x478>
60c00a40:	00000000 	nop
60c00a44:	8fb20458 	lw	s2,1112(sp)
60c00a48:	8e44402c 	lw	a0,16428(s2)
60c00a4c:	148000c2 	bnez	a0,60c00d58 <animation_decoder_scene+0x460>
60c00a50:	00000000 	nop
60c00a54:	8fb50460 	lw	s5,1120(sp)
60c00a58:	8ea44034 	lw	a0,16436(s5)
60c00a5c:	148000ac 	bnez	a0,60c00d10 <animation_decoder_scene+0x418>
60c00a60:	8fbf048c 	lw	ra,1164(sp)
60c00a64:	8fbe0488 	lw	s8,1160(sp)
60c00a68:	8fb70484 	lw	s7,1156(sp)
60c00a6c:	8fb60480 	lw	s6,1152(sp)
60c00a70:	8fb5047c 	lw	s5,1148(sp)
60c00a74:	8fb40478 	lw	s4,1144(sp)
60c00a78:	8fb30474 	lw	s3,1140(sp)
60c00a7c:	8fb20470 	lw	s2,1136(sp)
60c00a80:	8fb1046c 	lw	s1,1132(sp)
60c00a84:	8fb00468 	lw	s0,1128(sp)
60c00a88:	24020001 	li	v0,1
60c00a8c:	03e00008 	jr	ra
60c00a90:	27bd0490 	addiu	sp,sp,1168
60c00a94:	0c300bbf 	jal	60c02efc <id_ipp_open>
60c00a98:	00002021 	move	a0,zero
60c00a9c:	1440ffb5 	bnez	v0,60c00974 <animation_decoder_scene+0x7c>
60c00aa0:	aee24018 	sw	v0,16408(s7)
60c00aa4:	0c30084e 	jal	60c02138 <__errno>
60c00aa8:	00000000 	nop
60c00aac:	0c300845 	jal	60c02114 <getpid>
60c00ab0:	00408821 	move	s1,v0
60c00ab4:	00403021 	move	a2,v0
60c00ab8:	8e250000 	lw	a1,0(s1)
60c00abc:	3c0960c0 	lui	t1,0x60c0
60c00ac0:	3c0460c0 	lui	a0,0x60c0
60c00ac4:	3c0260c0 	lui	v0,0x60c0
60c00ac8:	24080262 	li	t0,610
60c00acc:	24843418 	addiu	a0,a0,13336
60c00ad0:	252732a8 	addiu	a3,t1,12968
60c00ad4:	24422ff4 	addiu	v0,v0,12276
60c00ad8:	afa80010 	sw	t0,16(sp)
60c00adc:	0c300bc7 	jal	60c02f1c <printf>
60c00ae0:	afa20014 	sw	v0,20(sp)
60c00ae4:	1000ffb8 	b	60c009c8 <animation_decoder_scene+0xd0>
60c00ae8:	3c0360c0 	lui	v1,0x60c0
60c00aec:	3c0c60c0 	lui	t4,0x60c0
60c00af0:	80440001 	lb	a0,1(v0)
60c00af4:	80430007 	lb	v1,7(v0)
60c00af8:	80490003 	lb	t1,3(v0)
60c00afc:	80480005 	lb	t0,5(v0)
60c00b00:	90500000 	lbu	s0,0(v0)
60c00b04:	905e0002 	lbu	s8,2(v0)
60c00b08:	90590004 	lbu	t9,4(v0)
60c00b0c:	904f0006 	lbu	t7,6(v0)
60c00b10:	0004fa00 	sll	ra,a0,0x8
60c00b14:	00092a00 	sll	a1,t1,0x8
60c00b18:	0008c200 	sll	t8,t0,0x8
60c00b1c:	00037200 	sll	t6,v1,0x8
60c00b20:	240d0002 	li	t5,2
60c00b24:	258b08f0 	addiu	t3,t4,2288
60c00b28:	03f02025 	or	a0,ra,s0
60c00b2c:	00be2825 	or	a1,a1,s8
60c00b30:	03193025 	or	a2,t8,t9
60c00b34:	01cf3825 	or	a3,t6,t7
60c00b38:	afad0010 	sw	t5,16(sp)
60c00b3c:	afab0014 	sw	t3,20(sp)
60c00b40:	0c300b9f 	jal	60c02e7c <gui_wm_create_window>
60c00b44:	afa00018 	sw	zero,24(sp)
60c00b48:	044000f1 	bltz	v0,60c00f10 <animation_decoder_scene+0x618>
60c00b4c:	ae420008 	sw	v0,8(s2)
60c00b50:	0c300ba8 	jal	60c02ea0 <gui_dc_get>
60c00b54:	00402021 	move	a0,v0
60c00b58:	184000c2 	blez	v0,60c00e64 <animation_decoder_scene+0x56c>
60c00b5c:	ae42000c 	sw	v0,12(s2)
60c00b60:	0c300ba2 	jal	60c02e88 <gui_wm_set_focus>
60c00b64:	8e440008 	lw	a0,8(s2)
60c00b68:	3c0960c0 	lui	t1,0x60c0
60c00b6c:	252d403c 	addiu	t5,t1,16444
60c00b70:	8e450004 	lw	a1,4(s2)
60c00b74:	ada0000c 	sw	zero,12(t5)
60c00b78:	ada00010 	sw	zero,16(t5)
60c00b7c:	80a80005 	lb	t0,5(a1)
60c00b80:	90a30004 	lbu	v1,4(a1)
60c00b84:	00088200 	sll	s0,t0,0x8
60c00b88:	0203f825 	or	ra,s0,v1
60c00b8c:	adbf0004 	sw	ra,4(t5)
60c00b90:	80b90007 	lb	t9,7(a1)
60c00b94:	90b80006 	lbu	t8,6(a1)
60c00b98:	00197a00 	sll	t7,t9,0x8
60c00b9c:	8ea5401c 	lw	a1,16412(s5)
60c00ba0:	01f87025 	or	t6,t7,t8
60c00ba4:	3c0c60c0 	lui	t4,0x60c0
60c00ba8:	3c0b60c0 	lui	t3,0x60c0
60c00bac:	adae0008 	sw	t6,8(t5)
60c00bb0:	01a0b021 	move	s6,t5
60c00bb4:	25914080 	addiu	s1,t4,16512
60c00bb8:	10a000ce 	beqz	a1,60c00ef4 <animation_decoder_scene+0x5fc>
60c00bbc:	2570413c 	addiu	s0,t3,16700
60c00bc0:	8eea4018 	lw	t2,16408(s7)
60c00bc4:	2e270001 	sltiu	a3,s1,1
60c00bc8:	2d420001 	sltiu	v0,t2,1
60c00bcc:	00472025 	or	a0,v0,a3
60c00bd0:	148000c9 	bnez	a0,60c00ef8 <animation_decoder_scene+0x600>
60c00bd4:	3c0260c0 	lui	v0,0x60c0
60c00bd8:	3c1e60c0 	lui	s8,0x60c0
60c00bdc:	3c0660c0 	lui	a2,0x60c0
60c00be0:	afbe0458 	sw	s8,1112(sp)
60c00be4:	12000020 	beqz	s0,60c00c68 <animation_decoder_scene+0x370>
60c00be8:	afa60460 	sw	a2,1120(sp)
60c00bec:	00a02021 	move	a0,a1
60c00bf0:	00003021 	move	a2,zero
60c00bf4:	0c300bb1 	jal	60c02ec4 <mmm_id_cmd>
60c00bf8:	24050099 	li	a1,153
60c00bfc:	3c0c60c0 	lui	t4,0x60c0
60c00c00:	3c0b60c0 	lui	t3,0x60c0
60c00c04:	8d84401c 	lw	a0,16412(t4)
60c00c08:	25660740 	addiu	a2,t3,1856
60c00c0c:	0c300bb1 	jal	60c02ec4 <mmm_id_cmd>
60c00c10:	2405009c 	li	a1,156
60c00c14:	504000a2 	beqzl	v0,60c00ea0 <animation_decoder_scene+0x5a8>
60c00c18:	8ea4401c 	lw	a0,16412(s5)
60c00c1c:	0c30084e 	jal	60c02138 <__errno>
60c00c20:	3c1660c0 	lui	s6,0x60c0
60c00c24:	0c300845 	jal	60c02114 <getpid>
60c00c28:	00408021 	move	s0,v0
60c00c2c:	8e050000 	lw	a1,0(s0)
60c00c30:	3c1960c0 	lui	t9,0x60c0
60c00c34:	3c1860c0 	lui	t8,0x60c0
60c00c38:	3c0e60c0 	lui	t6,0x60c0
60c00c3c:	240f014c 	li	t7,332
60c00c40:	25cd3000 	addiu	t5,t6,12288
60c00c44:	2724344c 	addiu	a0,t9,13388
60c00c48:	00403021 	move	a2,v0
60c00c4c:	270732a8 	addiu	a3,t8,12968
60c00c50:	3c1160c0 	lui	s1,0x60c0
60c00c54:	afaf0010 	sw	t7,16(sp)
60c00c58:	0c300bc7 	jal	60c02f1c <printf>
60c00c5c:	afad0014 	sw	t5,20(sp)
60c00c60:	afb60458 	sw	s6,1112(sp)
60c00c64:	afb10460 	sw	s1,1120(sp)
60c00c68:	0c300739 	jal	60c01ce4 <exit_msg_loop>
60c00c6c:	00000000 	nop
60c00c70:	3c1f60c0 	lui	ra,0x60c0
60c00c74:	27e412e8 	addiu	a0,ra,4840
60c00c78:	0c300733 	jal	60c01ccc <register_sys_dispatcher>
60c00c7c:	24100001 	li	s0,1
60c00c80:	10000003 	b	60c00c90 <animation_decoder_scene+0x398>
60c00c84:	00000000 	nop
60c00c88:	0c300730 	jal	60c01cc0 <dispatch_msg>
60c00c8c:	00000000 	nop
60c00c90:	0c30072d 	jal	60c01cb4 <get_msg>
60c00c94:	27a40020 	addiu	a0,sp,32
60c00c98:	1050fffb 	beq	v0,s0,60c00c88 <animation_decoder_scene+0x390>
60c00c9c:	27a40020 	addiu	a0,sp,32
60c00ca0:	0c300736 	jal	60c01cd8 <unregister_sys_dispatcher>
60c00ca4:	3c1160c0 	lui	s1,0x60c0
60c00ca8:	1000ff4c 	b	60c009dc <animation_decoder_scene+0xe4>
60c00cac:	8e244014 	lw	a0,16404(s1)
60c00cb0:	248433cc 	addiu	a0,a0,13260
60c00cb4:	0c300bca 	jal	60c02f28 <dlopen>
60c00cb8:	24050001 	li	a1,1
60c00cbc:	1440ff21 	bnez	v0,60c00944 <animation_decoder_scene+0x4c>
60c00cc0:	ae624024 	sw	v0,16420(s3)
60c00cc4:	0c30084e 	jal	60c02138 <__errno>
60c00cc8:	3c1460c0 	lui	s4,0x60c0
60c00ccc:	0c300845 	jal	60c02114 <getpid>
60c00cd0:	00408021 	move	s0,v0
60c00cd4:	8e050000 	lw	a1,0(s0)
60c00cd8:	3c0660c0 	lui	a2,0x60c0
60c00cdc:	3c0860c0 	lui	t0,0x60c0
60c00ce0:	3c0760c0 	lui	a3,0x60c0
60c00ce4:	24c43488 	addiu	a0,a2,13448
60c00ce8:	24090244 	li	t1,580
60c00cec:	00403021 	move	a2,v0
60c00cf0:	24e732a8 	addiu	a3,a3,12968
60c00cf4:	25022ff4 	addiu	v0,t0,12276
60c00cf8:	afa90010 	sw	t1,16(sp)
60c00cfc:	0c300bc7 	jal	60c02f1c <printf>
60c00d00:	afa20014 	sw	v0,20(sp)
60c00d04:	3c1560c0 	lui	s5,0x60c0
60c00d08:	1000ff2e 	b	60c009c4 <animation_decoder_scene+0xcc>
60c00d0c:	3c1760c0 	lui	s7,0x60c0
60c00d10:	0c300bd3 	jal	60c02f4c <sys_mem_free>
60c00d14:	3c1760c0 	lui	s7,0x60c0
60c00d18:	8fa90460 	lw	t1,1120(sp)
60c00d1c:	aee04038 	sw	zero,16440(s7)
60c00d20:	8fbf048c 	lw	ra,1164(sp)
60c00d24:	8fbe0488 	lw	s8,1160(sp)
60c00d28:	8fb70484 	lw	s7,1156(sp)
60c00d2c:	8fb60480 	lw	s6,1152(sp)
60c00d30:	8fb5047c 	lw	s5,1148(sp)
60c00d34:	8fb40478 	lw	s4,1144(sp)
60c00d38:	8fb30474 	lw	s3,1140(sp)
60c00d3c:	8fb20470 	lw	s2,1136(sp)
60c00d40:	8fb1046c 	lw	s1,1132(sp)
60c00d44:	8fb00468 	lw	s0,1128(sp)
60c00d48:	24020001 	li	v0,1
60c00d4c:	27bd0490 	addiu	sp,sp,1168
60c00d50:	03e00008 	jr	ra
60c00d54:	ad204034 	sw	zero,16436(t1)
60c00d58:	0c300bd3 	jal	60c02f4c <sys_mem_free>
60c00d5c:	3c1360c0 	lui	s3,0x60c0
60c00d60:	8fb40458 	lw	s4,1112(sp)
60c00d64:	ae80402c 	sw	zero,16428(s4)
60c00d68:	1000ff3a 	b	60c00a54 <animation_decoder_scene+0x15c>
60c00d6c:	ae604028 	sw	zero,16424(s3)
60c00d70:	0c300bcd 	jal	60c02f34 <dlclose>
60c00d74:	00000000 	nop
60c00d78:	1000ff32 	b	60c00a44 <animation_decoder_scene+0x14c>
60c00d7c:	ae804020 	sw	zero,16416(s4)
60c00d80:	0c300bcd 	jal	60c02f34 <dlclose>
60c00d84:	00000000 	nop
60c00d88:	1000ff2b 	b	60c00a38 <animation_decoder_scene+0x140>
60c00d8c:	ae604024 	sw	zero,16420(s3)
60c00d90:	0c300bbc 	jal	60c02ef0 <id_ipp_close>
60c00d94:	00002821 	move	a1,zero
60c00d98:	1000ff24 	b	60c00a2c <animation_decoder_scene+0x134>
60c00d9c:	aee04018 	sw	zero,16408(s7)
60c00da0:	0c300bb4 	jal	60c02ed0 <mmm_id_close>
60c00da4:	00002821 	move	a1,zero
60c00da8:	1000ff1d 	b	60c00a20 <animation_decoder_scene+0x128>
60c00dac:	aea0401c 	sw	zero,16412(s5)
60c00db0:	254433d8 	addiu	a0,t2,13272
60c00db4:	0c300bca 	jal	60c02f28 <dlopen>
60c00db8:	24050001 	li	a1,1
60c00dbc:	1440fee5 	bnez	v0,60c00954 <animation_decoder_scene+0x5c>
60c00dc0:	ae824020 	sw	v0,16416(s4)
60c00dc4:	0c30084e 	jal	60c02138 <__errno>
60c00dc8:	3c1560c0 	lui	s5,0x60c0
60c00dcc:	0c300845 	jal	60c02114 <getpid>
60c00dd0:	00408821 	move	s1,v0
60c00dd4:	8e250000 	lw	a1,0(s1)
60c00dd8:	3c0f60c0 	lui	t7,0x60c0
60c00ddc:	3c0e60c0 	lui	t6,0x60c0
60c00de0:	3c0c60c0 	lui	t4,0x60c0
60c00de4:	240d024e 	li	t5,590
60c00de8:	258b2ff4 	addiu	t3,t4,12276
60c00dec:	25e434c0 	addiu	a0,t7,13504
60c00df0:	00403021 	move	a2,v0
60c00df4:	25c732a8 	addiu	a3,t6,12968
60c00df8:	afad0010 	sw	t5,16(sp)
60c00dfc:	0c300bc7 	jal	60c02f1c <printf>
60c00e00:	afab0014 	sw	t3,20(sp)
60c00e04:	1000feef 	b	60c009c4 <animation_decoder_scene+0xcc>
60c00e08:	3c1760c0 	lui	s7,0x60c0
60c00e0c:	0c300bb7 	jal	60c02edc <mmm_id_open>
60c00e10:	00002021 	move	a0,zero
60c00e14:	1440fed3 	bnez	v0,60c00964 <animation_decoder_scene+0x6c>
60c00e18:	aea2401c 	sw	v0,16412(s5)
60c00e1c:	0c30084e 	jal	60c02138 <__errno>
60c00e20:	3c1e60c0 	lui	s8,0x60c0
60c00e24:	0c300845 	jal	60c02114 <getpid>
60c00e28:	00408021 	move	s0,v0
60c00e2c:	8e050000 	lw	a1,0(s0)
60c00e30:	3c1f60c0 	lui	ra,0x60c0
60c00e34:	3c1860c0 	lui	t8,0x60c0
60c00e38:	27172ff4 	addiu	s7,t8,12276
60c00e3c:	24190258 	li	t9,600
60c00e40:	27e434f8 	addiu	a0,ra,13560
60c00e44:	00403021 	move	a2,v0
60c00e48:	27c732a8 	addiu	a3,s8,12968
60c00e4c:	afb70014 	sw	s7,20(sp)
60c00e50:	afb90010 	sw	t9,16(sp)
60c00e54:	0c300bc7 	jal	60c02f1c <printf>
60c00e58:	3c1760c0 	lui	s7,0x60c0
60c00e5c:	1000feda 	b	60c009c8 <animation_decoder_scene+0xd0>
60c00e60:	3c0360c0 	lui	v1,0x60c0
60c00e64:	0c30084e 	jal	60c02138 <__errno>
60c00e68:	00000000 	nop
60c00e6c:	0c300845 	jal	60c02114 <getpid>
60c00e70:	0040f021 	move	s8,v0
60c00e74:	3c0a60c0 	lui	t2,0x60c0
60c00e78:	3c0660c0 	lui	a2,0x60c0
60c00e7c:	8fc50000 	lw	a1,0(s8)
60c00e80:	254732a8 	addiu	a3,t2,12968
60c00e84:	3c0a60c0 	lui	t2,0x60c0
60c00e88:	24c4352c 	addiu	a0,a2,13612
60c00e8c:	24030308 	li	v1,776
60c00e90:	00403021 	move	a2,v0
60c00e94:	25422fec 	addiu	v0,t2,12268
60c00e98:	1000fec8 	b	60c009bc <animation_decoder_scene+0xc4>
60c00e9c:	afa30010 	sw	v1,16(sp)
60c00ea0:	02003021 	move	a2,s0
60c00ea4:	0c300bb1 	jal	60c02ec4 <mmm_id_cmd>
60c00ea8:	24050093 	li	a1,147
60c00eac:	50400026 	beqzl	v0,60c00f48 <animation_decoder_scene+0x650>
60c00eb0:	27b00428 	addiu	s0,sp,1064
60c00eb4:	0c30084e 	jal	60c02138 <__errno>
60c00eb8:	00000000 	nop
60c00ebc:	0c300845 	jal	60c02114 <getpid>
60c00ec0:	0040f021 	move	s8,v0
60c00ec4:	8fc50000 	lw	a1,0(s8)
60c00ec8:	3c0460c0 	lui	a0,0x60c0
60c00ecc:	3c0960c0 	lui	t1,0x60c0
60c00ed0:	3c0360c0 	lui	v1,0x60c0
60c00ed4:	24080161 	li	t0,353
60c00ed8:	247f3000 	addiu	ra,v1,12288
60c00edc:	24843564 	addiu	a0,a0,13668
60c00ee0:	00403021 	move	a2,v0
60c00ee4:	afa80010 	sw	t0,16(sp)
60c00ee8:	afbf0014 	sw	ra,20(sp)
60c00eec:	0c300bc7 	jal	60c02f1c <printf>
60c00ef0:	252732a8 	addiu	a3,t1,12968
60c00ef4:	3c0260c0 	lui	v0,0x60c0
60c00ef8:	3c0560c0 	lui	a1,0x60c0
60c00efc:	afa20458 	sw	v0,1112(sp)
60c00f00:	0c300739 	jal	60c01ce4 <exit_msg_loop>
60c00f04:	afa50460 	sw	a1,1120(sp)
60c00f08:	1000ff5a 	b	60c00c74 <animation_decoder_scene+0x37c>
60c00f0c:	3c1f60c0 	lui	ra,0x60c0
60c00f10:	0c30084e 	jal	60c02138 <__errno>
60c00f14:	3c1160c0 	lui	s1,0x60c0
60c00f18:	0c300845 	jal	60c02114 <getpid>
60c00f1c:	0040b021 	move	s6,v0
60c00f20:	3c0760c0 	lui	a3,0x60c0
60c00f24:	8ec50000 	lw	a1,0(s6)
60c00f28:	3c0a60c0 	lui	t2,0x60c0
60c00f2c:	24e4359c 	addiu	a0,a3,13724
60c00f30:	00403021 	move	a2,v0
60c00f34:	24030300 	li	v1,768
60c00f38:	262732a8 	addiu	a3,s1,12968
60c00f3c:	25422fec 	addiu	v0,t2,12268
60c00f40:	1000fe9e 	b	60c009bc <animation_decoder_scene+0xc4>
60c00f44:	afa30010 	sw	v1,16(sp)
60c00f48:	8ea4401c 	lw	a0,16412(s5)
60c00f4c:	24050095 	li	a1,149
60c00f50:	0c300bb1 	jal	60c02ec4 <mmm_id_cmd>
60c00f54:	02003021 	move	a2,s0
60c00f58:	10400017 	beqz	v0,60c00fb8 <animation_decoder_scene+0x6c0>
60c00f5c:	3c0d60c0 	lui	t5,0x60c0
60c00f60:	0c30084e 	jal	60c02138 <__errno>
60c00f64:	3c1660c0 	lui	s6,0x60c0
60c00f68:	0c300845 	jal	60c02114 <getpid>
60c00f6c:	00408021 	move	s0,v0
60c00f70:	8e050000 	lw	a1,0(s0)
60c00f74:	3c0c60c0 	lui	t4,0x60c0
60c00f78:	3c0660c0 	lui	a2,0x60c0
60c00f7c:	24c435e4 	addiu	a0,a2,13796
60c00f80:	26c732a8 	addiu	a3,s6,12968
60c00f84:	258b3000 	addiu	t3,t4,12288
60c00f88:	00403021 	move	a2,v0
60c00f8c:	2411016a 	li	s1,362
60c00f90:	afb10010 	sw	s1,16(sp)
60c00f94:	0c300bc7 	jal	60c02f1c <printf>
60c00f98:	afab0014 	sw	t3,20(sp)
60c00f9c:	3c0a60c0 	lui	t2,0x60c0
60c00fa0:	3c0760c0 	lui	a3,0x60c0
60c00fa4:	afaa0458 	sw	t2,1112(sp)
60c00fa8:	0c300739 	jal	60c01ce4 <exit_msg_loop>
60c00fac:	afa70460 	sw	a3,1120(sp)
60c00fb0:	1000ff30 	b	60c00c74 <animation_decoder_scene+0x37c>
60c00fb4:	3c1f60c0 	lui	ra,0x60c0
60c00fb8:	02002021 	move	a0,s0
60c00fbc:	0c300b37 	jal	60c02cdc <strcmp>
60c00fc0:	25a535e0 	addiu	a1,t5,13792
60c00fc4:	1440005e 	bnez	v0,60c01140 <animation_decoder_scene+0x848>
60c00fc8:	3c1860c0 	lui	t8,0x60c0
60c00fcc:	240f0001 	li	t7,1
60c00fd0:	3c0e60c0 	lui	t6,0x60c0
60c00fd4:	adcf4030 	sw	t7,16432(t6)
60c00fd8:	8ede0004 	lw	s8,4(s6)
60c00fdc:	8ec50008 	lw	a1,8(s6)
60c00fe0:	3c0460c0 	lui	a0,0x60c0
60c00fe4:	73c51802 	mul	v1,s8,a1
60c00fe8:	8c884028 	lw	t0,16424(a0)
60c00fec:	00034840 	sll	t1,v1,0x1
60c00ff0:	01238021 	addu	s0,t1,v1
60c00ff4:	8fbf0430 	lw	ra,1072(sp)
60c00ff8:	3c0260c0 	lui	v0,0x60c0
60c00ffc:	0110c82b 	sltu	t9,t0,s0
60c01000:	afa4045c 	sw	a0,1116(sp)
60c01004:	aedf0000 	sw	ra,0(s6)
60c01008:	1320000c 	beqz	t9,60c0103c <animation_decoder_scene+0x744>
60c0100c:	afa20458 	sw	v0,1112(sp)
60c01010:	8c44402c 	lw	a0,16428(v0)
60c01014:	14800061 	bnez	a0,60c0119c <animation_decoder_scene+0x8a4>
60c01018:	00000000 	nop
60c0101c:	8fab045c 	lw	t3,1116(sp)
60c01020:	02002021 	move	a0,s0
60c01024:	24050006 	li	a1,6
60c01028:	0c300bd0 	jal	60c02f40 <sys_mem_allocate>
60c0102c:	ad704028 	sw	s0,16424(t3)
60c01030:	8faa0458 	lw	t2,1112(sp)
60c01034:	10400044 	beqz	v0,60c01148 <animation_decoder_scene+0x850>
60c01038:	ad42402c 	sw	v0,16428(t2)
60c0103c:	3c1e60c0 	lui	s8,0x60c0
60c01040:	8fdf4038 	lw	ra,16440(s8)
60c01044:	3c0360c0 	lui	v1,0x60c0
60c01048:	03f0c82b 	sltu	t9,ra,s0
60c0104c:	1320000b 	beqz	t9,60c0107c <animation_decoder_scene+0x784>
60c01050:	afa30460 	sw	v1,1120(sp)
60c01054:	8c644034 	lw	a0,16436(v1)
60c01058:	14800069 	bnez	a0,60c01200 <animation_decoder_scene+0x908>
60c0105c:	00000000 	nop
60c01060:	02002021 	move	a0,s0
60c01064:	24050006 	li	a1,6
60c01068:	0c300bd0 	jal	60c02f40 <sys_mem_allocate>
60c0106c:	afd04038 	sw	s0,16440(s8)
60c01070:	8fa30460 	lw	v1,1120(sp)
60c01074:	10400050 	beqz	v0,60c011b8 <animation_decoder_scene+0x8c0>
60c01078:	ac624034 	sw	v0,16436(v1)
60c0107c:	8fac045c 	lw	t4,1116(sp)
60c01080:	8fab0458 	lw	t3,1112(sp)
60c01084:	8d854028 	lw	a1,16424(t4)
60c01088:	8d64402c 	lw	a0,16428(t3)
60c0108c:	0c300053 	jal	60c0014c <_set_buffer>
60c01090:	02c03021 	move	a2,s6
60c01094:	02c03021 	move	a2,s6
60c01098:	afb60450 	sw	s6,1104(sp)
60c0109c:	02203821 	move	a3,s1
60c010a0:	26c80040 	addiu	t0,s6,64
60c010a4:	8cce0000 	lw	t6,0(a2)
60c010a8:	8ccd0004 	lw	t5,4(a2)
60c010ac:	8cc50008 	lw	a1,8(a2)
60c010b0:	8cd6000c 	lw	s6,12(a2)
60c010b4:	24c60010 	addiu	a2,a2,16
60c010b8:	acee0000 	sw	t6,0(a3)
60c010bc:	aced0004 	sw	t5,4(a3)
60c010c0:	ace50008 	sw	a1,8(a3)
60c010c4:	acf6000c 	sw	s6,12(a3)
60c010c8:	14c8fff6 	bne	a2,t0,60c010a4 <animation_decoder_scene+0x7ac>
60c010cc:	24e70010 	addiu	a3,a3,16
60c010d0:	8ccf0000 	lw	t7,0(a2)
60c010d4:	8ea4401c 	lw	a0,16412(s5)
60c010d8:	24050097 	li	a1,151
60c010dc:	27a60450 	addiu	a2,sp,1104
60c010e0:	acef0000 	sw	t7,0(a3)
60c010e4:	0c300bb1 	jal	60c02ec4 <mmm_id_cmd>
60c010e8:	afb10454 	sw	s1,1108(sp)
60c010ec:	5040fee1 	beqzl	v0,60c00c74 <animation_decoder_scene+0x37c>
60c010f0:	3c1f60c0 	lui	ra,0x60c0
60c010f4:	0c30084e 	jal	60c02138 <__errno>
60c010f8:	241e018a 	li	s8,394
60c010fc:	0c300845 	jal	60c02114 <getpid>
60c01100:	00408021 	move	s0,v0
60c01104:	8e050000 	lw	a1,0(s0)
60c01108:	3c1960c0 	lui	t9,0x60c0
60c0110c:	3c1860c0 	lui	t8,0x60c0
60c01110:	3c0660c0 	lui	a2,0x60c0
60c01114:	24c43338 	addiu	a0,a2,13112
60c01118:	27113000 	addiu	s1,t8,12288
60c0111c:	00403021 	move	a2,v0
60c01120:	272732a8 	addiu	a3,t9,12968
60c01124:	afbe0010 	sw	s8,16(sp)
60c01128:	0c300bc7 	jal	60c02f1c <printf>
60c0112c:	afb10014 	sw	s1,20(sp)
60c01130:	0c300739 	jal	60c01ce4 <exit_msg_loop>
60c01134:	00000000 	nop
60c01138:	1000fece 	b	60c00c74 <animation_decoder_scene+0x37c>
60c0113c:	3c1f60c0 	lui	ra,0x60c0
60c01140:	1000ffa5 	b	60c00fd8 <animation_decoder_scene+0x6e0>
60c01144:	af004030 	sw	zero,16432(t8)
60c01148:	0c30084e 	jal	60c02138 <__errno>
60c0114c:	00000000 	nop
60c01150:	0c300845 	jal	60c02114 <getpid>
60c01154:	0040f021 	move	s8,v0
60c01158:	8fc50000 	lw	a1,0(s8)
60c0115c:	3c1860c0 	lui	t8,0x60c0
60c01160:	3c0f60c0 	lui	t7,0x60c0
60c01164:	3c0d60c0 	lui	t5,0x60c0
60c01168:	00403021 	move	a2,v0
60c0116c:	240e0057 	li	t6,87
60c01170:	25b03010 	addiu	s0,t5,12304
60c01174:	27043618 	addiu	a0,t8,13848
60c01178:	25e732a8 	addiu	a3,t7,12968
60c0117c:	afae0010 	sw	t6,16(sp)
60c01180:	0c300bc7 	jal	60c02f1c <printf>
60c01184:	afb00014 	sw	s0,20(sp)
60c01188:	8fac045c 	lw	t4,1116(sp)
60c0118c:	3c0660c0 	lui	a2,0x60c0
60c01190:	afa60460 	sw	a2,1120(sp)
60c01194:	1000ffb9 	b	60c0107c <animation_decoder_scene+0x784>
60c01198:	ad804028 	sw	zero,16424(t4)
60c0119c:	0c300bd3 	jal	60c02f4c <sys_mem_free>
60c011a0:	00000000 	nop
60c011a4:	8fa70458 	lw	a3,1112(sp)
60c011a8:	8fa2045c 	lw	v0,1116(sp)
60c011ac:	ace0402c 	sw	zero,16428(a3)
60c011b0:	1000ff9a 	b	60c0101c <animation_decoder_scene+0x724>
60c011b4:	ac404028 	sw	zero,16424(v0)
60c011b8:	0c30084e 	jal	60c02138 <__errno>
60c011bc:	00000000 	nop
60c011c0:	0c300845 	jal	60c02114 <getpid>
60c011c4:	00408021 	move	s0,v0
60c011c8:	00403021 	move	a2,v0
60c011cc:	8e050000 	lw	a1,0(s0)
60c011d0:	3c0260c0 	lui	v0,0x60c0
60c011d4:	3c0460c0 	lui	a0,0x60c0
60c011d8:	3c0760c0 	lui	a3,0x60c0
60c011dc:	240a006b 	li	t2,107
60c011e0:	24493010 	addiu	t1,v0,12304
60c011e4:	24843618 	addiu	a0,a0,13848
60c011e8:	24e732a8 	addiu	a3,a3,12968
60c011ec:	afaa0010 	sw	t2,16(sp)
60c011f0:	0c300bc7 	jal	60c02f1c <printf>
60c011f4:	afa90014 	sw	t1,20(sp)
60c011f8:	1000ffa0 	b	60c0107c <animation_decoder_scene+0x784>
60c011fc:	afc04038 	sw	zero,16440(s8)
60c01200:	0c300bd3 	jal	60c02f4c <sys_mem_free>
60c01204:	00000000 	nop
60c01208:	8fa80460 	lw	t0,1120(sp)
60c0120c:	1000ff94 	b	60c01060 <animation_decoder_scene+0x768>
60c01210:	ad004034 	sw	zero,16436(t0)

60c01214 <_lib_deinit>:
60c01214:	27bdffe8 	addiu	sp,sp,-24
60c01218:	3c0260c0 	lui	v0,0x60c0
60c0121c:	afb00010 	sw	s0,16(sp)
60c01220:	afbf0014 	sw	ra,20(sp)
60c01224:	24504114 	addiu	s0,v0,16660
60c01228:	8e040438 	lw	a0,1080(s0)
60c0122c:	14800012 	bnez	a0,60c01278 <_lib_deinit+0x64>
60c01230:	00000000 	nop
60c01234:	8e040434 	lw	a0,1076(s0)
60c01238:	14800014 	bnez	a0,60c0128c <_lib_deinit+0x78>
60c0123c:	00000000 	nop
60c01240:	8e040430 	lw	a0,1072(s0)
60c01244:	14800016 	bnez	a0,60c012a0 <_lib_deinit+0x8c>
60c01248:	00000000 	nop
60c0124c:	8e04042c 	lw	a0,1068(s0)
60c01250:	14800018 	bnez	a0,60c012b4 <_lib_deinit+0xa0>
60c01254:	00000000 	nop
60c01258:	8e040428 	lw	a0,1064(s0)
60c0125c:	1480001a 	bnez	a0,60c012c8 <_lib_deinit+0xb4>
60c01260:	00000000 	nop
60c01264:	8fbf0014 	lw	ra,20(sp)
60c01268:	8fb00010 	lw	s0,16(sp)
60c0126c:	24020001 	li	v0,1
60c01270:	03e00008 	jr	ra
60c01274:	27bd0018 	addiu	sp,sp,24
60c01278:	0c300bcd 	jal	60c02f34 <dlclose>
60c0127c:	00000000 	nop
60c01280:	8e040434 	lw	a0,1076(s0)
60c01284:	1080ffee 	beqz	a0,60c01240 <_lib_deinit+0x2c>
60c01288:	ae000438 	sw	zero,1080(s0)
60c0128c:	0c300bcd 	jal	60c02f34 <dlclose>
60c01290:	00000000 	nop
60c01294:	8e040430 	lw	a0,1072(s0)
60c01298:	1080ffec 	beqz	a0,60c0124c <_lib_deinit+0x38>
60c0129c:	ae000434 	sw	zero,1076(s0)
60c012a0:	0c300bcd 	jal	60c02f34 <dlclose>
60c012a4:	00000000 	nop
60c012a8:	8e04042c 	lw	a0,1068(s0)
60c012ac:	1080ffea 	beqz	a0,60c01258 <_lib_deinit+0x44>
60c012b0:	ae000430 	sw	zero,1072(s0)
60c012b4:	0c300bcd 	jal	60c02f34 <dlclose>
60c012b8:	00000000 	nop
60c012bc:	8e040428 	lw	a0,1064(s0)
60c012c0:	1080ffe8 	beqz	a0,60c01264 <_lib_deinit+0x50>
60c012c4:	ae00042c 	sw	zero,1068(s0)
60c012c8:	0c300bcd 	jal	60c02f34 <dlclose>
60c012cc:	00000000 	nop
60c012d0:	ae000428 	sw	zero,1064(s0)
60c012d4:	8fbf0014 	lw	ra,20(sp)
60c012d8:	8fb00010 	lw	s0,16(sp)
60c012dc:	24020001 	li	v0,1
60c012e0:	03e00008 	jr	ra
60c012e4:	27bd0018 	addiu	sp,sp,24

60c012e8 <proc_sys_msg>:
60c012e8:	27bdfbe0 	addiu	sp,sp,-1056
60c012ec:	27a40010 	addiu	a0,sp,16
60c012f0:	00002821 	move	a1,zero
60c012f4:	afbf0418 	sw	ra,1048(sp)
60c012f8:	0c300b48 	jal	60c02d20 <memset>
60c012fc:	24060404 	li	a2,1028
60c01300:	8fbf0418 	lw	ra,1048(sp)
60c01304:	24020001 	li	v0,1
60c01308:	03e00008 	jr	ra
60c0130c:	27bd0420 	addiu	sp,sp,1056

60c01310 <main>:
60c01310:	27bdfbd0 	addiu	sp,sp,-1072
60c01314:	afb30424 	sw	s3,1060(sp)
60c01318:	00809821 	move	s3,a0
60c0131c:	3c0460c0 	lui	a0,0x60c0
60c01320:	afb40428 	sw	s4,1064(sp)
60c01324:	afb1041c 	sw	s1,1052(sp)
60c01328:	00a0a021 	move	s4,a1
60c0132c:	24843658 	addiu	a0,a0,13912
60c01330:	24050001 	li	a1,1
60c01334:	3c1160c0 	lui	s1,0x60c0
60c01338:	afb20420 	sw	s2,1056(sp)
60c0133c:	afbf042c 	sw	ra,1068(sp)
60c01340:	afb00418 	sw	s0,1048(sp)
60c01344:	0c300bca 	jal	60c02f28 <dlopen>
60c01348:	26324114 	addiu	s2,s1,16660
60c0134c:	10400086 	beqz	v0,60c01568 <main+0x258>
60c01350:	ae420428 	sw	v0,1064(s2)
60c01354:	3c0260c0 	lui	v0,0x60c0
60c01358:	24443660 	addiu	a0,v0,13920
60c0135c:	0c300bca 	jal	60c02f28 <dlopen>
60c01360:	24050001 	li	a1,1
60c01364:	10400062 	beqz	v0,60c014f0 <main+0x1e0>
60c01368:	ae42042c 	sw	v0,1068(s2)
60c0136c:	3c0560c0 	lui	a1,0x60c0
60c01370:	24a43678 	addiu	a0,a1,13944
60c01374:	0c300bca 	jal	60c02f28 <dlopen>
60c01378:	24050001 	li	a1,1
60c0137c:	1040008a 	beqz	v0,60c015a8 <main+0x298>
60c01380:	ae420430 	sw	v0,1072(s2)
60c01384:	3c0b60c0 	lui	t3,0x60c0
60c01388:	25643684 	addiu	a0,t3,13956
60c0138c:	0c300bca 	jal	60c02f28 <dlopen>
60c01390:	24050001 	li	a1,1
60c01394:	10400090 	beqz	v0,60c015d8 <main+0x2c8>
60c01398:	ae420434 	sw	v0,1076(s2)
60c0139c:	3c0e60c0 	lui	t6,0x60c0
60c013a0:	25c436a0 	addiu	a0,t6,13984
60c013a4:	0c300bca 	jal	60c02f28 <dlopen>
60c013a8:	24050001 	li	a1,1
60c013ac:	10400096 	beqz	v0,60c01608 <main+0x2f8>
60c013b0:	ae420438 	sw	v0,1080(s2)
60c013b4:	02602021 	move	a0,s3
60c013b8:	02802821 	move	a1,s4
60c013bc:	0c300727 	jal	60c01c9c <applib_init>
60c013c0:	00003021 	move	a2,zero
60c013c4:	1040003d 	beqz	v0,60c014bc <main+0x1ac>
60c013c8:	2403ffff 	li	v1,-1
60c013cc:	0c300718 	jal	60c01c60 <sys_forbid_screensaver>
60c013d0:	24040001 	li	a0,1
60c013d4:	0c30071b 	jal	60c01c6c <sys_forbid_auto_standby>
60c013d8:	24040001 	li	a0,1
60c013dc:	0c300745 	jal	60c01d14 <sys_get_app_theme_res_dir>
60c013e0:	3c1460c0 	lui	s4,0x60c0
60c013e4:	3c1360c0 	lui	s3,0x60c0
60c013e8:	268536c4 	addiu	a1,s4,14020
60c013ec:	00403021 	move	a2,v0
60c013f0:	266736d0 	addiu	a3,s3,14032
60c013f4:	0c300886 	jal	60c02218 <sprintf>
60c013f8:	27a40018 	addiu	a0,sp,24
60c013fc:	0c300711 	jal	60c01c44 <open_style_file>
60c01400:	27a40018 	addiu	a0,sp,24
60c01404:	1440004e 	bnez	v0,60c01540 <main+0x230>
60c01408:	ae420440 	sw	v0,1088(s2)
60c0140c:	0c30084e 	jal	60c02138 <__errno>
60c01410:	00000000 	nop
60c01414:	0c300845 	jal	60c02114 <getpid>
60c01418:	0040a021 	move	s4,v0
60c0141c:	3c0660c0 	lui	a2,0x60c0
60c01420:	8e850000 	lw	a1,0(s4)
60c01424:	3c0960c0 	lui	t1,0x60c0
60c01428:	24d336dc 	addiu	s3,a2,14044
60c0142c:	3c0760c0 	lui	a3,0x60c0
60c01430:	24e436f8 	addiu	a0,a3,14072
60c01434:	00403021 	move	a2,v0
60c01438:	02603821 	move	a3,s3
60c0143c:	240a0088 	li	t2,136
60c01440:	25283034 	addiu	t0,t1,12340
60c01444:	afaa0010 	sw	t2,16(sp)
60c01448:	0c300bc7 	jal	60c02f1c <printf>
60c0144c:	afa80014 	sw	t0,20(sp)
60c01450:	0c30084e 	jal	60c02138 <__errno>
60c01454:	00000000 	nop
60c01458:	0c300845 	jal	60c02114 <getpid>
60c0145c:	00408021 	move	s0,v0
60c01460:	8e050000 	lw	a1,0(s0)
60c01464:	3c0460c0 	lui	a0,0x60c0
60c01468:	3c0360c0 	lui	v1,0x60c0
60c0146c:	00403021 	move	a2,v0
60c01470:	24713020 	addiu	s1,v1,12320
60c01474:	240200bc 	li	v0,188
60c01478:	24843738 	addiu	a0,a0,14136
60c0147c:	02603821 	move	a3,s3
60c01480:	afa20010 	sw	v0,16(sp)
60c01484:	0c300bc7 	jal	60c02f1c <printf>
60c01488:	afb10014 	sw	s1,20(sp)
60c0148c:	0c300718 	jal	60c01c60 <sys_forbid_screensaver>
60c01490:	00002021 	move	a0,zero
60c01494:	0c30071b 	jal	60c01c6c <sys_forbid_auto_standby>
60c01498:	00002021 	move	a0,zero
60c0149c:	8e440440 	lw	a0,1088(s2)
60c014a0:	1480000f 	bnez	a0,60c014e0 <main+0x1d0>
60c014a4:	00000000 	nop
60c014a8:	0c30072a 	jal	60c01ca8 <applib_quit>
60c014ac:	00000000 	nop
60c014b0:	0c300485 	jal	60c01214 <_lib_deinit>
60c014b4:	00000000 	nop
60c014b8:	00001821 	move	v1,zero
60c014bc:	8fbf042c 	lw	ra,1068(sp)
60c014c0:	8fb40428 	lw	s4,1064(sp)
60c014c4:	8fb30424 	lw	s3,1060(sp)
60c014c8:	8fb20420 	lw	s2,1056(sp)
60c014cc:	8fb1041c 	lw	s1,1052(sp)
60c014d0:	8fb00418 	lw	s0,1048(sp)
60c014d4:	00601021 	move	v0,v1
60c014d8:	03e00008 	jr	ra
60c014dc:	27bd0430 	addiu	sp,sp,1072
60c014e0:	0c300701 	jal	60c01c04 <close_style_file>
60c014e4:	00000000 	nop
60c014e8:	1000ffef 	b	60c014a8 <main+0x198>
60c014ec:	ae400440 	sw	zero,1088(s2)
60c014f0:	0c30084e 	jal	60c02138 <__errno>
60c014f4:	00000000 	nop
60c014f8:	0c300845 	jal	60c02114 <getpid>
60c014fc:	00408021 	move	s0,v0
60c01500:	3c0660c0 	lui	a2,0x60c0
60c01504:	3c0860c0 	lui	t0,0x60c0
60c01508:	8e050000 	lw	a1,0(s0)
60c0150c:	24c43774 	addiu	a0,a2,14196
60c01510:	250736dc 	addiu	a3,t0,14044
60c01514:	00403021 	move	a2,v0
60c01518:	24030040 	li	v1,64
60c0151c:	3c1f60c0 	lui	ra,0x60c0
60c01520:	27f93028 	addiu	t9,ra,12328
60c01524:	afa30010 	sw	v1,16(sp)
60c01528:	0c300bc7 	jal	60c02f1c <printf>
60c0152c:	afb90014 	sw	t9,20(sp)
60c01530:	0c300485 	jal	60c01214 <_lib_deinit>
60c01534:	00000000 	nop
60c01538:	1000ff9f 	b	60c013b8 <main+0xa8>
60c0153c:	02602021 	move	a0,s3
60c01540:	0c300008 	jal	60c00020 <animation_cfg_read_start_mode>
60c01544:	00000000 	nop
60c01548:	8e254114 	lw	a1,16660(s1)
60c0154c:	14a00012 	bnez	a1,60c01598 <main+0x288>
60c01550:	3c0c60c0 	lui	t4,0x60c0
60c01554:	3c0b60c0 	lui	t3,0x60c0
60c01558:	0c3005e3 	jal	60c0178c <animation_res_scene>
60c0155c:	25644118 	addiu	a0,t3,16664
60c01560:	1000ffca 	b	60c0148c <main+0x17c>
60c01564:	00000000 	nop
60c01568:	0c30084e 	jal	60c02138 <__errno>
60c0156c:	00000000 	nop
60c01570:	0c300845 	jal	60c02114 <getpid>
60c01574:	00408021 	move	s0,v0
60c01578:	3c0360c0 	lui	v1,0x60c0
60c0157c:	3c0760c0 	lui	a3,0x60c0
60c01580:	8e050000 	lw	a1,0(s0)
60c01584:	246437b0 	addiu	a0,v1,14256
60c01588:	00403021 	move	a2,v0
60c0158c:	24e736dc 	addiu	a3,a3,14044
60c01590:	1000ffe2 	b	60c0151c <main+0x20c>
60c01594:	24030039 	li	v1,57
60c01598:	0c30023e 	jal	60c008f8 <animation_decoder_scene>
60c0159c:	2584412c 	addiu	a0,t4,16684
60c015a0:	1000ffba 	b	60c0148c <main+0x17c>
60c015a4:	00000000 	nop
60c015a8:	0c30084e 	jal	60c02138 <__errno>
60c015ac:	00000000 	nop
60c015b0:	0c300845 	jal	60c02114 <getpid>
60c015b4:	00408021 	move	s0,v0
60c015b8:	3c0a60c0 	lui	t2,0x60c0
60c015bc:	3c0960c0 	lui	t1,0x60c0
60c015c0:	8e050000 	lw	a1,0(s0)
60c015c4:	254437e8 	addiu	a0,t2,14312
60c015c8:	00403021 	move	a2,v0
60c015cc:	252736dc 	addiu	a3,t1,14044
60c015d0:	1000ffd2 	b	60c0151c <main+0x20c>
60c015d4:	24030047 	li	v1,71
60c015d8:	0c30084e 	jal	60c02138 <__errno>
60c015dc:	00000000 	nop
60c015e0:	0c300845 	jal	60c02114 <getpid>
60c015e4:	00408021 	move	s0,v0
60c015e8:	3c0d60c0 	lui	t5,0x60c0
60c015ec:	3c0c60c0 	lui	t4,0x60c0
60c015f0:	8e050000 	lw	a1,0(s0)
60c015f4:	25a43824 	addiu	a0,t5,14372
60c015f8:	00403021 	move	a2,v0
60c015fc:	258736dc 	addiu	a3,t4,14044
60c01600:	1000ffc6 	b	60c0151c <main+0x20c>
60c01604:	2403004e 	li	v1,78
60c01608:	0c30084e 	jal	60c02138 <__errno>
60c0160c:	00000000 	nop
60c01610:	0c300845 	jal	60c02114 <getpid>
60c01614:	00408021 	move	s0,v0
60c01618:	3c1860c0 	lui	t8,0x60c0
60c0161c:	3c0f60c0 	lui	t7,0x60c0
60c01620:	8e050000 	lw	a1,0(s0)
60c01624:	27043860 	addiu	a0,t8,14432
60c01628:	00403021 	move	a2,v0
60c0162c:	25e736dc 	addiu	a3,t7,14044
60c01630:	1000ffba 	b	60c0151c <main+0x20c>
60c01634:	24030055 	li	v1,85

60c01638 <res_load_style>:
60c01638:	27bdfbd8 	addiu	sp,sp,-1064
60c0163c:	afbf0420 	sw	ra,1056(sp)
60c01640:	afb1041c 	sw	s1,1052(sp)
60c01644:	afb00418 	sw	s0,1048(sp)
60c01648:	0c30073f 	jal	60c01cfc <sty_get_view_rotation>
60c0164c:	00808821 	move	s1,a0
60c01650:	00408021 	move	s0,v0
60c01654:	0c300742 	jal	60c01d08 <sty_set_screen_rotation>
60c01658:	00402021 	move	a0,v0
60c0165c:	3a0400b4 	xori	a0,s0,0xb4
60c01660:	2c830001 	sltiu	v1,a0,1
60c01664:	2e020001 	sltiu	v0,s0,1
60c01668:	3c052dd7 	lui	a1,0x2dd7
60c0166c:	00438025 	or	s0,v0,v1
60c01670:	12000020 	beqz	s0,60c016f4 <res_load_style+0xbc>
60c01674:	34a51c48 	ori	a1,a1,0x1c48
60c01678:	3c0660c0 	lui	a2,0x60c0
60c0167c:	0c300705 	jal	60c01c14 <load_scene>
60c01680:	8cc44554 	lw	a0,17748(a2)
60c01684:	00408021 	move	s0,v0
60c01688:	10400022 	beqz	v0,60c01714 <res_load_style+0xdc>
60c0168c:	00402021 	move	a0,v0
60c01690:	0c30073c 	jal	60c01cf0 <sty_set_app_scene>
60c01694:	00000000 	nop
60c01698:	0c300745 	jal	60c01d14 <sys_get_app_theme_res_dir>
60c0169c:	ae300004 	sw	s0,4(s1)
60c016a0:	3c1960c0 	lui	t9,0x60c0
60c016a4:	3c1860c0 	lui	t8,0x60c0
60c016a8:	2725389c 	addiu	a1,t9,14492
60c016ac:	00403021 	move	a2,v0
60c016b0:	270736d0 	addiu	a3,t8,14032
60c016b4:	0c300886 	jal	60c02218 <sprintf>
60c016b8:	27a40018 	addiu	a0,sp,24
60c016bc:	0c300b90 	jal	60c02e40 <gui_open_ui_res>
60c016c0:	27a40018 	addiu	a0,sp,24
60c016c4:	3c0f69cb 	lui	t7,0x69cb
60c016c8:	3c0e60c0 	lui	t6,0x60c0
60c016cc:	35e595ee 	ori	a1,t7,0x95ee
60c016d0:	14400022 	bnez	v0,60c0175c <res_load_style+0x124>
60c016d4:	adc24108 	sw	v0,16648(t6)
60c016d8:	00001821 	move	v1,zero
60c016dc:	8fbf0420 	lw	ra,1056(sp)
60c016e0:	8fb1041c 	lw	s1,1052(sp)
60c016e4:	8fb00418 	lw	s0,1048(sp)
60c016e8:	00601021 	move	v0,v1
60c016ec:	03e00008 	jr	ra
60c016f0:	27bd0428 	addiu	sp,sp,1064
60c016f4:	3c0860c0 	lui	t0,0x60c0
60c016f8:	8d044554 	lw	a0,17748(t0)
60c016fc:	3c07ffa7 	lui	a3,0xffa7
60c01700:	0c300705 	jal	60c01c14 <load_scene>
60c01704:	34e5258c 	ori	a1,a3,0x258c
60c01708:	00408021 	move	s0,v0
60c0170c:	1440ffe0 	bnez	v0,60c01690 <res_load_style+0x58>
60c01710:	00402021 	move	a0,v0
60c01714:	0c30084e 	jal	60c02138 <__errno>
60c01718:	00000000 	nop
60c0171c:	0c300845 	jal	60c02114 <getpid>
60c01720:	00408821 	move	s1,v0
60c01724:	8e250000 	lw	a1,0(s1)
60c01728:	3c0d60c0 	lui	t5,0x60c0
60c0172c:	3c0c60c0 	lui	t4,0x60c0
60c01730:	3c0a60c0 	lui	t2,0x60c0
60c01734:	240b006b 	li	t3,107
60c01738:	2549303c 	addiu	t1,t2,12348
60c0173c:	25a43300 	addiu	a0,t5,13056
60c01740:	00403021 	move	a2,v0
60c01744:	258738a8 	addiu	a3,t4,14504
60c01748:	afab0010 	sw	t3,16(sp)
60c0174c:	0c300bc7 	jal	60c02f1c <printf>
60c01750:	afa90014 	sw	t1,20(sp)
60c01754:	1000ffe1 	b	60c016dc <res_load_style+0xa4>
60c01758:	00001821 	move	v1,zero
60c0175c:	0c30070d 	jal	60c01c34 <get_scene_child>
60c01760:	8e240004 	lw	a0,4(s1)
60c01764:	ae220010 	sw	v0,16(s1)
60c01768:	24030001 	li	v1,1
60c0176c:	8fbf0420 	lw	ra,1056(sp)
60c01770:	8fb1041c 	lw	s1,1052(sp)
60c01774:	8fb00418 	lw	s0,1048(sp)
60c01778:	00601021 	move	v0,v1
60c0177c:	03e00008 	jr	ra
60c01780:	27bd0428 	addiu	sp,sp,1064

60c01784 <_callback>:
60c01784:	08300b9c 	j	60c02e70 <gui_wm_default_callback>
60c01788:	00000000 	nop

60c0178c <animation_res_scene>:
60c0178c:	27bdfb88 	addiu	sp,sp,-1144
60c01790:	afb10454 	sw	s1,1108(sp)
60c01794:	00002821 	move	a1,zero
60c01798:	00808821 	move	s1,a0
60c0179c:	24060014 	li	a2,20
60c017a0:	afbf0474 	sw	ra,1140(sp)
60c017a4:	afb50464 	sw	s5,1124(sp)
60c017a8:	afbe0470 	sw	s8,1136(sp)
60c017ac:	afb7046c 	sw	s7,1132(sp)
60c017b0:	afb60468 	sw	s6,1128(sp)
60c017b4:	afb40460 	sw	s4,1120(sp)
60c017b8:	afb3045c 	sw	s3,1116(sp)
60c017bc:	afb20458 	sw	s2,1112(sp)
60c017c0:	0c300b48 	jal	60c02d20 <memset>
60c017c4:	afb00450 	sw	s0,1104(sp)
60c017c8:	0c30058e 	jal	60c01638 <res_load_style>
60c017cc:	02202021 	move	a0,s1
60c017d0:	1440003d 	bnez	v0,60c018c8 <animation_res_scene+0x13c>
60c017d4:	0040a821 	move	s5,v0
60c017d8:	0c30084e 	jal	60c02138 <__errno>
60c017dc:	00000000 	nop
60c017e0:	0c300845 	jal	60c02114 <getpid>
60c017e4:	00408021 	move	s0,v0
60c017e8:	8e050000 	lw	a1,0(s0)
60c017ec:	3c0860c0 	lui	t0,0x60c0
60c017f0:	3c0460c0 	lui	a0,0x60c0
60c017f4:	3c0760c0 	lui	a3,0x60c0
60c017f8:	240900da 	li	t1,218
60c017fc:	2503305c 	addiu	v1,t0,12380
60c01800:	248438c0 	addiu	a0,a0,14528
60c01804:	00403021 	move	a2,v0
60c01808:	24e738a8 	addiu	a3,a3,14504
60c0180c:	afa90010 	sw	t1,16(sp)
60c01810:	0c300bc7 	jal	60c02f1c <printf>
60c01814:	afa30014 	sw	v1,20(sp)
60c01818:	3c0260c0 	lui	v0,0x60c0
60c0181c:	afa2044c 	sw	v0,1100(sp)
60c01820:	0c30084e 	jal	60c02138 <__errno>
60c01824:	3c1760c0 	lui	s7,0x60c0
60c01828:	0c300845 	jal	60c02114 <getpid>
60c0182c:	0040f021 	move	s8,v0
60c01830:	3c1660c0 	lui	s6,0x60c0
60c01834:	8fc50000 	lw	a1,0(s8)
60c01838:	3c1260c0 	lui	s2,0x60c0
60c0183c:	241401ae 	li	s4,430
60c01840:	26553048 	addiu	s5,s2,12360
60c01844:	26e438fc 	addiu	a0,s7,14588
60c01848:	00403021 	move	a2,v0
60c0184c:	26c738a8 	addiu	a3,s6,14504
60c01850:	afb40010 	sw	s4,16(sp)
60c01854:	0c300bc7 	jal	60c02f1c <printf>
60c01858:	afb50014 	sw	s5,20(sp)
60c0185c:	8e240008 	lw	a0,8(s1)
60c01860:	18800005 	blez	a0,60c01878 <animation_res_scene+0xec>
60c01864:	00000000 	nop
60c01868:	0c300ba5 	jal	60c02e94 <gui_wm_delete_window>
60c0186c:	00000000 	nop
60c01870:	240effff 	li	t6,-1
60c01874:	ae2e0008 	sw	t6,8(s1)
60c01878:	0c300709 	jal	60c01c24 <free_scene>
60c0187c:	8e240004 	lw	a0,4(s1)
60c01880:	8faf044c 	lw	t7,1100(sp)
60c01884:	ae200004 	sw	zero,4(s1)
60c01888:	0c300b93 	jal	60c02e4c <gui_close_resource_file>
60c0188c:	8de44108 	lw	a0,16648(t7)
60c01890:	8fb1044c 	lw	s1,1100(sp)
60c01894:	8fbf0474 	lw	ra,1140(sp)
60c01898:	ae204108 	sw	zero,16648(s1)
60c0189c:	8fbe0470 	lw	s8,1136(sp)
60c018a0:	8fb7046c 	lw	s7,1132(sp)
60c018a4:	8fb60468 	lw	s6,1128(sp)
60c018a8:	8fb50464 	lw	s5,1124(sp)
60c018ac:	8fb40460 	lw	s4,1120(sp)
60c018b0:	8fb3045c 	lw	s3,1116(sp)
60c018b4:	8fb20458 	lw	s2,1112(sp)
60c018b8:	8fb10454 	lw	s1,1108(sp)
60c018bc:	8fb00450 	lw	s0,1104(sp)
60c018c0:	03e00008 	jr	ra
60c018c4:	27bd0478 	addiu	sp,sp,1144
60c018c8:	8e3e0004 	lw	s8,4(s1)
60c018cc:	3c0b60c0 	lui	t3,0x60c0
60c018d0:	83d60007 	lb	s6,7(s8)
60c018d4:	83d90001 	lb	t9,1(s8)
60c018d8:	83d80003 	lb	t8,3(s8)
60c018dc:	83d70005 	lb	s7,5(s8)
60c018e0:	93d40000 	lbu	s4,0(s8)
60c018e4:	93d20002 	lbu	s2,2(s8)
60c018e8:	93cf0004 	lbu	t7,4(s8)
60c018ec:	93ce0006 	lbu	t6,6(s8)
60c018f0:	00199a00 	sll	s3,t9,0x8
60c018f4:	00182a00 	sll	a1,t8,0x8
60c018f8:	00166a00 	sll	t5,s6,0x8
60c018fc:	00173200 	sll	a2,s7,0x8
60c01900:	240c0002 	li	t4,2
60c01904:	256a1784 	addiu	t2,t3,6020
60c01908:	02742025 	or	a0,s3,s4
60c0190c:	00b22825 	or	a1,a1,s2
60c01910:	00cf3025 	or	a2,a2,t7
60c01914:	01ae3825 	or	a3,t5,t6
60c01918:	afac0010 	sw	t4,16(sp)
60c0191c:	afaa0014 	sw	t2,20(sp)
60c01920:	0c300b9f 	jal	60c02e7c <gui_wm_create_window>
60c01924:	afa00018 	sw	zero,24(sp)
60c01928:	0440001f 	bltz	v0,60c019a8 <animation_res_scene+0x21c>
60c0192c:	ae220008 	sw	v0,8(s1)
60c01930:	0c300ba8 	jal	60c02ea0 <gui_dc_get>
60c01934:	00402021 	move	a0,v0
60c01938:	18400077 	blez	v0,60c01b18 <animation_res_scene+0x38c>
60c0193c:	ae22000c 	sw	v0,12(s1)
60c01940:	8e240008 	lw	a0,8(s1)
60c01944:	0c300ba2 	jal	60c02e88 <gui_wm_set_focus>
60c01948:	00009021 	move	s2,zero
60c0194c:	8e2e0010 	lw	t6,16(s1)
60c01950:	3c0660c0 	lui	a2,0x60c0
60c01954:	afa00448 	sw	zero,1096(sp)
60c01958:	15c00025 	bnez	t6,60c019f0 <animation_res_scene+0x264>
60c0195c:	afa6044c 	sw	a2,1100(sp)
60c01960:	0c300739 	jal	60c01ce4 <exit_msg_loop>
60c01964:	00000000 	nop
60c01968:	12a0ffad 	beqz	s5,60c01820 <animation_res_scene+0x94>
60c0196c:	3c1060c0 	lui	s0,0x60c0
60c01970:	0c300733 	jal	60c01ccc <register_sys_dispatcher>
60c01974:	260412e8 	addiu	a0,s0,4840
60c01978:	10000003 	b	60c01988 <animation_res_scene+0x1fc>
60c0197c:	24100001 	li	s0,1
60c01980:	0c300730 	jal	60c01cc0 <dispatch_msg>
60c01984:	00000000 	nop
60c01988:	0c30072d 	jal	60c01cb4 <get_msg>
60c0198c:	27a40020 	addiu	a0,sp,32
60c01990:	1050fffb 	beq	v0,s0,60c01980 <animation_res_scene+0x1f4>
60c01994:	27a40020 	addiu	a0,sp,32
60c01998:	0c300736 	jal	60c01cd8 <unregister_sys_dispatcher>
60c0199c:	00000000 	nop
60c019a0:	1000ffaf 	b	60c01860 <animation_res_scene+0xd4>
60c019a4:	8e240008 	lw	a0,8(s1)
60c019a8:	0c30084e 	jal	60c02138 <__errno>
60c019ac:	3c1560c0 	lui	s5,0x60c0
60c019b0:	0c300845 	jal	60c02114 <getpid>
60c019b4:	00408021 	move	s0,v0
60c019b8:	00403021 	move	a2,v0
60c019bc:	8e050000 	lw	a1,0(s0)
60c019c0:	3c0960c0 	lui	t1,0x60c0
60c019c4:	3c0860c0 	lui	t0,0x60c0
60c019c8:	3c0260c0 	lui	v0,0x60c0
60c019cc:	240300e5 	li	v1,229
60c019d0:	245f305c 	addiu	ra,v0,12380
60c019d4:	2524359c 	addiu	a0,t1,13724
60c019d8:	afa30010 	sw	v1,16(sp)
60c019dc:	afbf0014 	sw	ra,20(sp)
60c019e0:	0c300bc7 	jal	60c02f1c <printf>
60c019e4:	250738a8 	addiu	a3,t0,14504
60c019e8:	1000ff8d 	b	60c01820 <animation_res_scene+0x94>
60c019ec:	afb5044c 	sw	s5,1100(sp)
60c019f0:	3c0f60c0 	lui	t7,0x60c0
60c019f4:	25e43934 	addiu	a0,t7,14644
60c019f8:	24050002 	li	a1,2
60c019fc:	0c30087b 	jal	60c021ec <open>
60c01a00:	00003021 	move	a2,zero
60c01a04:	04400057 	bltz	v0,60c01b64 <animation_res_scene+0x3d8>
60c01a08:	0040a021 	move	s4,v0
60c01a0c:	00402021 	move	a0,v0
60c01a10:	24054663 	li	a1,18019
60c01a14:	0c300878 	jal	60c021e0 <ioctl>
60c01a18:	27a60448 	addiu	a2,sp,1096
60c01a1c:	04400063 	bltz	v0,60c01bac <animation_res_scene+0x420>
60c01a20:	00409821 	move	s3,v0
60c01a24:	8e2c0010 	lw	t4,16(s1)
60c01a28:	3c0d60c0 	lui	t5,0x60c0
60c01a2c:	afad044c 	sw	t5,1100(sp)
60c01a30:	918b0013 	lbu	t3,19(t4)
60c01a34:	91870012 	lbu	a3,18(t4)
60c01a38:	000b5200 	sll	t2,t3,0x8
60c01a3c:	0147b025 	or	s6,t2,a3
60c01a40:	12c00031 	beqz	s6,60c01b08 <animation_res_scene+0x37c>
60c01a44:	00000000 	nop
60c01a48:	27be0428 	addiu	s8,sp,1064
60c01a4c:	27b70438 	addiu	s7,sp,1080
60c01a50:	0c300bdb 	jal	60c02f6c <get_ab_timer>
60c01a54:	00000000 	nop
60c01a58:	8e240010 	lw	a0,16(s1)
60c01a5c:	3245ffff 	andi	a1,s2,0xffff
60c01a60:	03c03021 	move	a2,s8
60c01a64:	8fb00448 	lw	s0,1096(sp)
60c01a68:	0c300714 	jal	60c01c50 <get_picregion_frame>
60c01a6c:	00409821 	move	s3,v0
60c01a70:	8e230004 	lw	v1,4(s1)
60c01a74:	8fa9044c 	lw	t1,1100(sp)
60c01a78:	80620007 	lb	v0,7(v1)
60c01a7c:	80680005 	lb	t0,5(v1)
60c01a80:	90660006 	lbu	a2,6(v1)
60c01a84:	907f0004 	lbu	ra,4(v1)
60c01a88:	0008ca00 	sll	t9,t0,0x8
60c01a8c:	0002c200 	sll	t8,v0,0x8
60c01a90:	03062825 	or	a1,t8,a2
60c01a94:	033f7825 	or	t7,t9,ra
60c01a98:	71e57002 	mul	t6,t7,a1
60c01a9c:	8d244108 	lw	a0,16648(t1)
60c01aa0:	97a50436 	lhu	a1,1078(sp)
60c01aa4:	02003021 	move	a2,s0
60c01aa8:	000e3840 	sll	a3,t6,0x1
60c01aac:	0c300b96 	jal	60c02e58 <gui_load_bitmap_into_buffer>
60c01ab0:	afb70010 	sw	s7,16(sp)
60c01ab4:	02802021 	move	a0,s4
60c01ab8:	24054666 	li	a1,18022
60c01abc:	00003021 	move	a2,zero
60c01ac0:	0c300878 	jal	60c021e0 <ioctl>
60c01ac4:	26520001 	addiu	s2,s2,1
60c01ac8:	0440000f 	bltz	v0,60c01b08 <animation_res_scene+0x37c>
60c01acc:	00000000 	nop
60c01ad0:	0c300bdb 	jal	60c02f6c <get_ab_timer>
60c01ad4:	00000000 	nop
60c01ad8:	00536823 	subu	t5,v0,s3
60c01adc:	240c03e8 	li	t4,1000
60c01ae0:	71ac5802 	mul	t3,t5,t4
60c01ae4:	340ac350 	li	t2,0xc350
60c01ae8:	014b2023 	subu	a0,t2,t3
60c01aec:	28874e20 	slti	a3,a0,20000
60c01af0:	24134e20 	li	s3,20000
60c01af4:	0c300872 	jal	60c021c8 <usleep>
60c01af8:	0267200b 	movn	a0,s3,a3
60c01afc:	0256202a 	slt	a0,s2,s6
60c01b00:	1480ffd3 	bnez	a0,60c01a50 <animation_res_scene+0x2c4>
60c01b04:	00000000 	nop
60c01b08:	0c300875 	jal	60c021d4 <close>
60c01b0c:	02802021 	move	a0,s4
60c01b10:	1000ff93 	b	60c01960 <animation_res_scene+0x1d4>
60c01b14:	00000000 	nop
60c01b18:	0c30084e 	jal	60c02138 <__errno>
60c01b1c:	00000000 	nop
60c01b20:	0c300845 	jal	60c02114 <getpid>
60c01b24:	00409021 	move	s2,v0
60c01b28:	8e450000 	lw	a1,0(s2)
60c01b2c:	3c0d60c0 	lui	t5,0x60c0
60c01b30:	3c0b60c0 	lui	t3,0x60c0
60c01b34:	3c0460c0 	lui	a0,0x60c0
60c01b38:	25a738a8 	addiu	a3,t5,14504
60c01b3c:	240c00ed 	li	t4,237
60c01b40:	256a305c 	addiu	t2,t3,12380
60c01b44:	2484352c 	addiu	a0,a0,13612
60c01b48:	00403021 	move	a2,v0
60c01b4c:	afac0010 	sw	t4,16(sp)
60c01b50:	0c300bc7 	jal	60c02f1c <printf>
60c01b54:	afaa0014 	sw	t2,20(sp)
60c01b58:	3c0760c0 	lui	a3,0x60c0
60c01b5c:	1000ff30 	b	60c01820 <animation_res_scene+0x94>
60c01b60:	afa7044c 	sw	a3,1100(sp)
60c01b64:	0c30084e 	jal	60c02138 <__errno>
60c01b68:	3c1760c0 	lui	s7,0x60c0
60c01b6c:	0c300845 	jal	60c02114 <getpid>
60c01b70:	0040f021 	move	s8,v0
60c01b74:	3c1460c0 	lui	s4,0x60c0
60c01b78:	8fc50000 	lw	a1,0(s8)
60c01b7c:	3c1860c0 	lui	t8,0x60c0
60c01b80:	2704393c 	addiu	a0,t8,14652
60c01b84:	00403021 	move	a2,v0
60c01b88:	26e738a8 	addiu	a3,s7,14504
60c01b8c:	24160179 	li	s6,377
60c01b90:	26933064 	addiu	s3,s4,12388
60c01b94:	afb60010 	sw	s6,16(sp)
60c01b98:	0c300bc7 	jal	60c02f1c <printf>
60c01b9c:	afb30014 	sw	s3,20(sp)
60c01ba0:	3c0560c0 	lui	a1,0x60c0
60c01ba4:	1000ff6e 	b	60c01960 <animation_res_scene+0x1d4>
60c01ba8:	afa5044c 	sw	a1,1100(sp)
60c01bac:	0c30084e 	jal	60c02138 <__errno>
60c01bb0:	00000000 	nop
60c01bb4:	0c300845 	jal	60c02114 <getpid>
60c01bb8:	00408021 	move	s0,v0
60c01bbc:	00403021 	move	a2,v0
60c01bc0:	8e050000 	lw	a1,0(s0)
60c01bc4:	3c0960c0 	lui	t1,0x60c0
60c01bc8:	3c0860c0 	lui	t0,0x60c0
60c01bcc:	3c0260c0 	lui	v0,0x60c0
60c01bd0:	25243978 	addiu	a0,t1,14712
60c01bd4:	24030180 	li	v1,384
60c01bd8:	245f3064 	addiu	ra,v0,12388
60c01bdc:	250738a8 	addiu	a3,t0,14504
60c01be0:	afa30010 	sw	v1,16(sp)
60c01be4:	afbf0014 	sw	ra,20(sp)
60c01be8:	0c300bc7 	jal	60c02f1c <printf>
60c01bec:	afb30018 	sw	s3,24(sp)
60c01bf0:	0c300875 	jal	60c021d4 <close>
60c01bf4:	02802021 	move	a0,s4
60c01bf8:	3c1960c0 	lui	t9,0x60c0
60c01bfc:	1000ff58 	b	60c01960 <animation_res_scene+0x1d4>
60c01c00:	afb9044c 	sw	t9,1100(sp)

60c01c04 <close_style_file>:
60c01c04:	3c03000d 	lui	v1,0xd
60c01c08:	34630001 	ori	v1,v1,0x1
60c01c0c:	0000000c 	syscall	# syscall 0x000d0001 close_style_file
60c01c10:	00000000 	nop

60c01c14 <load_scene>:
60c01c14:	3c03000d 	lui	v1,0xd
60c01c18:	34630002 	ori	v1,v1,0x2
60c01c1c:	0000000c 	syscall	# syscall 0x000d0002 load_scene
60c01c20:	00000000 	nop

60c01c24 <free_scene>:
60c01c24:	3c03000d 	lui	v1,0xd
60c01c28:	34630003 	ori	v1,v1,0x3
60c01c2c:	0000000c 	syscall	# syscall 0x000d0003 free_scene
60c01c30:	00000000 	nop

60c01c34 <get_scene_child>:
60c01c34:	3c03000d 	lui	v1,0xd
60c01c38:	34630004 	ori	v1,v1,0x4
60c01c3c:	0000000c 	syscall	# syscall 0x000d0004 get_scene_child
60c01c40:	00000000 	nop

60c01c44 <open_style_file>:
60c01c44:	3c03000d 	lui	v1,0xd
60c01c48:	0000000c 	syscall	# syscall 0x000d0000 open_style_file
60c01c4c:	00000000 	nop

60c01c50 <get_picregion_frame>:
60c01c50:	3c03000d 	lui	v1,0xd
60c01c54:	34630008 	ori	v1,v1,0x8
60c01c58:	0000000c 	syscall	# syscall 0x000d0008 get_picregion_frame
60c01c5c:	00000000 	nop

60c01c60 <sys_forbid_screensaver>:
60c01c60:	3c030012 	lui	v1,0x12
60c01c64:	3463007d 	ori	v1,v1,0x7d
60c01c68:	0000000c 	syscall	# syscall 0x0012007d sys_forbid_screensaver

60c01c6c <sys_forbid_auto_standby>:
60c01c6c:	3c030012 	lui	v1,0x12
60c01c70:	34630080 	ori	v1,v1,0x80
60c01c74:	0000000c 	syscall	# syscall 0x00120080 sys_forbid_auto_standby

60c01c78 <set_single_shot_timer>:
60c01c78:	3c030012 	lui	v1,0x12
60c01c7c:	34630010 	ori	v1,v1,0x10
60c01c80:	0000000c 	syscall	# syscall 0x00120010 set_single_shot_timer

60c01c84 <restart_timer>:
60c01c84:	3c030012 	lui	v1,0x12
60c01c88:	34630013 	ori	v1,v1,0x13
60c01c8c:	0000000c 	syscall	# syscall 0x00120013 restart_timer

60c01c90 <kill_timer>:
60c01c90:	3c030012 	lui	v1,0x12
60c01c94:	34630014 	ori	v1,v1,0x14
60c01c98:	0000000c 	syscall	# syscall 0x00120014 kill_timer

60c01c9c <applib_init>:
60c01c9c:	3c030012 	lui	v1,0x12
60c01ca0:	34630036 	ori	v1,v1,0x36
60c01ca4:	0000000c 	syscall	# syscall 0x00120036 applib_init

60c01ca8 <applib_quit>:
60c01ca8:	3c030012 	lui	v1,0x12
60c01cac:	34630037 	ori	v1,v1,0x37
60c01cb0:	0000000c 	syscall	# syscall 0x00120037 applib_quit

60c01cb4 <get_msg>:
60c01cb4:	3c030012 	lui	v1,0x12
60c01cb8:	34630038 	ori	v1,v1,0x38
60c01cbc:	0000000c 	syscall	# syscall 0x00120038 get_msg

60c01cc0 <dispatch_msg>:
60c01cc0:	3c030012 	lui	v1,0x12
60c01cc4:	3463003d 	ori	v1,v1,0x3d
60c01cc8:	0000000c 	syscall	# syscall 0x0012003d dispatch_msg

60c01ccc <register_sys_dispatcher>:
60c01ccc:	3c030012 	lui	v1,0x12
60c01cd0:	3463003e 	ori	v1,v1,0x3e
60c01cd4:	0000000c 	syscall	# syscall 0x0012003e register_sys_dispatcher

60c01cd8 <unregister_sys_dispatcher>:
60c01cd8:	3c030012 	lui	v1,0x12
60c01cdc:	3463003f 	ori	v1,v1,0x3f
60c01ce0:	0000000c 	syscall	# syscall 0x0012003f unregister_sys_dispatcher

60c01ce4 <exit_msg_loop>:
60c01ce4:	3c030012 	lui	v1,0x12
60c01ce8:	34630040 	ori	v1,v1,0x40
60c01cec:	0000000c 	syscall	# syscall 0x00120040 exit_msg_loop

60c01cf0 <sty_set_app_scene>:
60c01cf0:	3c030012 	lui	v1,0x12
60c01cf4:	3463004f 	ori	v1,v1,0x4f
60c01cf8:	0000000c 	syscall	# syscall 0x0012004f sty_set_app_scene

60c01cfc <sty_get_view_rotation>:
60c01cfc:	3c030012 	lui	v1,0x12
60c01d00:	3463006d 	ori	v1,v1,0x6d
60c01d04:	0000000c 	syscall	# syscall 0x0012006d sty_get_view_rotation

60c01d08 <sty_set_screen_rotation>:
60c01d08:	3c030012 	lui	v1,0x12
60c01d0c:	3463006e 	ori	v1,v1,0x6e
60c01d10:	0000000c 	syscall	# syscall 0x0012006e sty_set_screen_rotation

60c01d14 <sys_get_app_theme_res_dir>:
60c01d14:	3c030012 	lui	v1,0x12
60c01d18:	34630072 	ori	v1,v1,0x72
60c01d1c:	0000000c 	syscall	# syscall 0x00120072 sys_get_app_theme_res_dir

60c01d20 <__do_global_dtors_aux>:
60c01d20:	27bdffe0 	addiu	sp,sp,-32
60c01d24:	afbf001c 	sw	ra,28(sp)
60c01d28:	afbe0018 	sw	s8,24(sp)
60c01d2c:	03a0f021 	move	s8,sp
60c01d30:	3c0260c0 	lui	v0,0x60c0
60c01d34:	2442400c 	addiu	v0,v0,16396
60c01d38:	afc20010 	sw	v0,16(s8)
60c01d3c:	8fc20010 	lw	v0,16(s8)
60c01d40:	8c420000 	lw	v0,0(v0)
60c01d44:	1040000a 	beqz	v0,60c01d70 <__do_global_dtors_aux+0x50>
60c01d48:	00000000 	nop
60c01d4c:	8fc20010 	lw	v0,16(s8)
60c01d50:	8c420000 	lw	v0,0(v0)
60c01d54:	0040f809 	jalr	v0
60c01d58:	00000000 	nop
60c01d5c:	8fc20010 	lw	v0,16(s8)
60c01d60:	24420004 	addiu	v0,v0,4
60c01d64:	afc20010 	sw	v0,16(s8)
60c01d68:	1000fff4 	b	60c01d3c <__do_global_dtors_aux+0x1c>
60c01d6c:	00000000 	nop
60c01d70:	03c0e821 	move	sp,s8
60c01d74:	8fbf001c 	lw	ra,28(sp)
60c01d78:	8fbe0018 	lw	s8,24(sp)
60c01d7c:	27bd0020 	addiu	sp,sp,32
60c01d80:	03e00008 	jr	ra
60c01d84:	00000000 	nop

60c01d88 <exec_release>:
60c01d88:	03e00008 	jr	ra
60c01d8c:	00001021 	move	v0,zero

60c01d90 <process_start>:
60c01d90:	27bdffe0 	addiu	sp,sp,-32
60c01d94:	afbf001c 	sw	ra,28(sp)
60c01d98:	afb10014 	sw	s1,20(sp)
60c01d9c:	afb20018 	sw	s2,24(sp)
60c01da0:	0c300845 	jal	60c02114 <getpid>
60c01da4:	afb00010 	sw	s0,16(sp)
60c01da8:	0c30084b 	jal	60c0212c <__kernel_get_process_struct>
60c01dac:	00402021 	move	a0,v0
60c01db0:	1040002b 	beqz	v0,60c01e60 <process_start+0xd0>
60c01db4:	00008821 	move	s1,zero
60c01db8:	8c520060 	lw	s2,96(v0)
60c01dbc:	12400009 	beqz	s2,60c01de4 <process_start+0x54>
60c01dc0:	3c0360c0 	lui	v1,0x60c0
60c01dc4:	8e420000 	lw	v0,0(s2)
60c01dc8:	10400005 	beqz	v0,60c01de0 <process_start+0x50>
60c01dcc:	02401821 	move	v1,s2
60c01dd0:	24630004 	addiu	v1,v1,4
60c01dd4:	8c660000 	lw	a2,0(v1)
60c01dd8:	14c0fffd 	bnez	a2,60c01dd0 <process_start+0x40>
60c01ddc:	26310001 	addiu	s1,s1,1
60c01de0:	3c0360c0 	lui	v1,0x60c0
60c01de4:	247039bc 	addiu	s0,v1,14780
60c01de8:	02002021 	move	a0,s0
60c01dec:	0c300bca 	jal	60c02f28 <dlopen>
60c01df0:	24050002 	li	a1,2
60c01df4:	5040000c 	beqzl	v0,60c01e28 <process_start+0x98>
60c01df8:	02002021 	move	a0,s0
60c01dfc:	02202021 	move	a0,s1
60c01e00:	0c3004c4 	jal	60c01310 <main>
60c01e04:	02402821 	move	a1,s2
60c01e08:	0c30086c 	jal	60c021b0 <exit>
60c01e0c:	00002021 	move	a0,zero
60c01e10:	8fbf001c 	lw	ra,28(sp)
60c01e14:	8fb20018 	lw	s2,24(sp)
60c01e18:	8fb10014 	lw	s1,20(sp)
60c01e1c:	8fb00010 	lw	s0,16(sp)
60c01e20:	03e00008 	jr	ra
60c01e24:	27bd0020 	addiu	sp,sp,32
60c01e28:	0c300bca 	jal	60c02f28 <dlopen>
60c01e2c:	24050002 	li	a1,2
60c01e30:	5440fff3 	bnezl	v0,60c01e00 <process_start+0x70>
60c01e34:	02202021 	move	a0,s1
60c01e38:	0c300bd9 	jal	60c02f64 <os_cpu_save_sr>
60c01e3c:	00000000 	nop
60c01e40:	3c0760c0 	lui	a3,0x60c0
60c01e44:	00408021 	move	s0,v0
60c01e48:	0c300bc7 	jal	60c02f1c <printf>
60c01e4c:	24e439c8 	addiu	a0,a3,14792
60c01e50:	0c300bd6 	jal	60c02f58 <os_cpu_store_sr>
60c01e54:	02002021 	move	a0,s0
60c01e58:	1000ffe9 	b	60c01e00 <process_start+0x70>
60c01e5c:	02202021 	move	a0,s1
60c01e60:	0c300bd9 	jal	60c02f64 <os_cpu_save_sr>
60c01e64:	00000000 	nop
60c01e68:	0c300845 	jal	60c02114 <getpid>
60c01e6c:	00408021 	move	s0,v0
60c01e70:	3c0460c0 	lui	a0,0x60c0
60c01e74:	3c0560c0 	lui	a1,0x60c0
60c01e78:	248439e0 	addiu	a0,a0,14816
60c01e7c:	24a5306c 	addiu	a1,a1,12396
60c01e80:	00403821 	move	a3,v0
60c01e84:	0c300bc7 	jal	60c02f1c <printf>
60c01e88:	2406004d 	li	a2,77
60c01e8c:	0c300bd6 	jal	60c02f58 <os_cpu_store_sr>
60c01e90:	02002021 	move	a0,s0
60c01e94:	1000ffde 	b	60c01e10 <process_start+0x80>
60c01e98:	00001021 	move	v0,zero

60c01e9c <__start>:
60c01e9c:	27bdffb0 	addiu	sp,sp,-80
60c01ea0:	afbf004c 	sw	ra,76(sp)
60c01ea4:	afb20048 	sw	s2,72(sp)
60c01ea8:	afb10044 	sw	s1,68(sp)
60c01eac:	afb00040 	sw	s0,64(sp)
60c01eb0:	00808821 	move	s1,a0
60c01eb4:	00c09021 	move	s2,a2
60c01eb8:	00a08021 	move	s0,a1
60c01ebc:	0c300000 	jal	60c00000 <_init>
60c01ec0:	afa00038 	sw	zero,56(sp)
60c01ec4:	0c300bc1 	jal	60c02f04 <os_sched_lock>
60c01ec8:	00000000 	nop
60c01ecc:	0c30085d 	jal	60c02174 <__kernel_get_pid>
60c01ed0:	27a40038 	addiu	a0,sp,56
60c01ed4:	14400055 	bnez	v0,60c0202c <__start+0x190>
60c01ed8:	00000000 	nop
60c01edc:	0c300851 	jal	60c02144 <__current_pid>
60c01ee0:	00000000 	nop
60c01ee4:	8fa40038 	lw	a0,56(sp)
60c01ee8:	0c300854 	jal	60c02150 <__kernel_insert_sub_to_parent>
60c01eec:	00402821 	move	a1,v0
60c01ef0:	0c300851 	jal	60c02144 <__current_pid>
60c01ef4:	00000000 	nop
60c01ef8:	8fa40038 	lw	a0,56(sp)
60c01efc:	02202821 	move	a1,s1
60c01f00:	02003021 	move	a2,s0
60c01f04:	0c300848 	jal	60c02120 <__kernel_set_envp>
60c01f08:	02403821 	move	a3,s2
60c01f0c:	14400026 	bnez	v0,60c01fa8 <__start+0x10c>
60c01f10:	00408821 	move	s1,v0
60c01f14:	0c30084b 	jal	60c0212c <__kernel_get_process_struct>
60c01f18:	8fa40038 	lw	a0,56(sp)
60c01f1c:	10400052 	beqz	v0,60c02068 <__start+0x1cc>
60c01f20:	27a40010 	addiu	a0,sp,16
60c01f24:	3c0860c0 	lui	t0,0x60c0
60c01f28:	25071d88 	addiu	a3,t0,7560
60c01f2c:	0c300860 	jal	60c02180 <pthread_attr_init>
60c01f30:	ac470008 	sw	a3,8(v0)
60c01f34:	27a40010 	addiu	a0,sp,16
60c01f38:	0c300866 	jal	60c02198 <pthread_attr_setinheritsched>
60c01f3c:	24050002 	li	a1,2
60c01f40:	00002821 	move	a1,zero
60c01f44:	0c300869 	jal	60c021a4 <pthread_attr_setdetachstate>
60c01f48:	27a40010 	addiu	a0,sp,16
60c01f4c:	0c30086f 	jal	60c021bc <_kernel_change_thread_pid>
60c01f50:	8fa40038 	lw	a0,56(sp)
60c01f54:	3c0660c0 	lui	a2,0x60c0
60c01f58:	00409021 	move	s2,v0
60c01f5c:	24c61d90 	addiu	a2,a2,7568
60c01f60:	00003821 	move	a3,zero
60c01f64:	27a50010 	addiu	a1,sp,16
60c01f68:	0c30085a 	jal	60c02168 <pthread_create>
60c01f6c:	27a4003c 	addiu	a0,sp,60
60c01f70:	02402021 	move	a0,s2
60c01f74:	0c30086f 	jal	60c021bc <_kernel_change_thread_pid>
60c01f78:	00408821 	move	s1,v0
60c01f7c:	0c300863 	jal	60c0218c <pthread_attr_destroy>
60c01f80:	27a40010 	addiu	a0,sp,16
60c01f84:	12200020 	beqz	s1,60c02008 <__start+0x16c>
60c01f88:	00000000 	nop
60c01f8c:	0c300851 	jal	60c02144 <__current_pid>
60c01f90:	00000000 	nop
60c01f94:	8fa40038 	lw	a0,56(sp)
60c01f98:	0c300857 	jal	60c0215c <__kernel_remove_sub_from_parent>
60c01f9c:	00402821 	move	a1,v0
60c01fa0:	0c300842 	jal	60c02108 <__kernel_release_pid>
60c01fa4:	8fa40038 	lw	a0,56(sp)
60c01fa8:	0c30084e 	jal	60c02138 <__errno>
60c01fac:	00000000 	nop
60c01fb0:	0c300bd9 	jal	60c02f64 <os_cpu_save_sr>
60c01fb4:	ac510000 	sw	s1,0(v0)
60c01fb8:	0c30084e 	jal	60c02138 <__errno>
60c01fbc:	00408021 	move	s0,v0
60c01fc0:	8c470000 	lw	a3,0(v0)
60c01fc4:	3c0a60c0 	lui	t2,0x60c0
60c01fc8:	3c0960c0 	lui	t1,0x60c0
60c01fcc:	25243a0c 	addiu	a0,t1,14860
60c01fd0:	2545307c 	addiu	a1,t2,12412
60c01fd4:	0c300bc7 	jal	60c02f1c <printf>
60c01fd8:	240600ba 	li	a2,186
60c01fdc:	0c300bd6 	jal	60c02f58 <os_cpu_store_sr>
60c01fe0:	02002021 	move	a0,s0
60c01fe4:	0c300bc4 	jal	60c02f10 <os_sched_unlock>
60c01fe8:	00000000 	nop
60c01fec:	8fbf004c 	lw	ra,76(sp)
60c01ff0:	8fb20048 	lw	s2,72(sp)
60c01ff4:	8fb10044 	lw	s1,68(sp)
60c01ff8:	8fb00040 	lw	s0,64(sp)
60c01ffc:	2402ffff 	li	v0,-1
60c02000:	03e00008 	jr	ra
60c02004:	27bd0050 	addiu	sp,sp,80
60c02008:	0c300bc4 	jal	60c02f10 <os_sched_unlock>
60c0200c:	00000000 	nop
60c02010:	8fbf004c 	lw	ra,76(sp)
60c02014:	8fb20048 	lw	s2,72(sp)
60c02018:	8fb10044 	lw	s1,68(sp)
60c0201c:	8fb00040 	lw	s0,64(sp)
60c02020:	00001021 	move	v0,zero
60c02024:	03e00008 	jr	ra
60c02028:	27bd0050 	addiu	sp,sp,80
60c0202c:	0c300bd9 	jal	60c02f64 <os_cpu_save_sr>
60c02030:	00000000 	nop
60c02034:	3c0560c0 	lui	a1,0x60c0
60c02038:	3c0460c0 	lui	a0,0x60c0
60c0203c:	00408021 	move	s0,v0
60c02040:	24a5307c 	addiu	a1,a1,12412
60c02044:	2406007c 	li	a2,124
60c02048:	0c300bc7 	jal	60c02f1c <printf>
60c0204c:	24843a30 	addiu	a0,a0,14896
60c02050:	0c300bd6 	jal	60c02f58 <os_cpu_store_sr>
60c02054:	02002021 	move	a0,s0
60c02058:	0c300bc4 	jal	60c02f10 <os_sched_unlock>
60c0205c:	00000000 	nop
60c02060:	1000ffe3 	b	60c01ff0 <__start+0x154>
60c02064:	8fbf004c 	lw	ra,76(sp)
60c02068:	0c300bd9 	jal	60c02f64 <os_cpu_save_sr>
60c0206c:	00000000 	nop
60c02070:	00408021 	move	s0,v0
60c02074:	3c0360c0 	lui	v1,0x60c0
60c02078:	8fa70038 	lw	a3,56(sp)
60c0207c:	3c0260c0 	lui	v0,0x60c0
60c02080:	246439e0 	addiu	a0,v1,14816
60c02084:	2445307c 	addiu	a1,v0,12412
60c02088:	0c300bc7 	jal	60c02f1c <printf>
60c0208c:	24060095 	li	a2,149
60c02090:	0c300bd6 	jal	60c02f58 <os_cpu_store_sr>
60c02094:	02002021 	move	a0,s0
60c02098:	1000ffd5 	b	60c01ff0 <__start+0x154>
60c0209c:	8fbf004c 	lw	ra,76(sp)

60c020a0 <__do_global_ctors_aux>:
60c020a0:	27bdffe0 	addiu	sp,sp,-32
60c020a4:	afbf001c 	sw	ra,28(sp)
60c020a8:	afbe0018 	sw	s8,24(sp)
60c020ac:	03a0f021 	move	s8,sp
60c020b0:	3c0260c0 	lui	v0,0x60c0
60c020b4:	24424004 	addiu	v0,v0,16388
60c020b8:	afc20010 	sw	v0,16(s8)
60c020bc:	8fc20010 	lw	v0,16(s8)
60c020c0:	8c420000 	lw	v0,0(v0)
60c020c4:	1040000a 	beqz	v0,60c020f0 <__do_global_ctors_aux+0x50>
60c020c8:	00000000 	nop
60c020cc:	8fc20010 	lw	v0,16(s8)
60c020d0:	8c420000 	lw	v0,0(v0)
60c020d4:	0040f809 	jalr	v0
60c020d8:	00000000 	nop
60c020dc:	8fc20010 	lw	v0,16(s8)
60c020e0:	24420004 	addiu	v0,v0,4
60c020e4:	afc20010 	sw	v0,16(s8)
60c020e8:	1000fff4 	b	60c020bc <__do_global_ctors_aux+0x1c>
60c020ec:	00000000 	nop
60c020f0:	03c0e821 	move	sp,s8
60c020f4:	8fbf001c 	lw	ra,28(sp)
60c020f8:	8fbe0018 	lw	s8,24(sp)
60c020fc:	27bd0020 	addiu	sp,sp,32
60c02100:	03e00008 	jr	ra
60c02104:	00000000 	nop

60c02108 <__kernel_release_pid>:
60c02108:	3c030007 	lui	v1,0x7
60c0210c:	34630005 	ori	v1,v1,0x5
60c02110:	0000000c 	syscall	# syscall 0x00070005 __kernel_release_pid

60c02114 <getpid>:
60c02114:	3c030007 	lui	v1,0x7
60c02118:	34630016 	ori	v1,v1,0x16
60c0211c:	0000000c 	syscall	# syscall 0x00070016 getpid

60c02120 <__kernel_set_envp>:
60c02120:	3c030007 	lui	v1,0x7
60c02124:	3463001d 	ori	v1,v1,0x1d
60c02128:	0000000c 	syscall	# syscall 0x0007001d __kernel_set_envp

60c0212c <__kernel_get_process_struct>:
60c0212c:	3c030007 	lui	v1,0x7
60c02130:	34630006 	ori	v1,v1,0x6
60c02134:	0000000c 	syscall	# syscall 0x00070006 __kernel_get_process_struct

60c02138 <__errno>:
60c02138:	3c030007 	lui	v1,0x7
60c0213c:	34630024 	ori	v1,v1,0x24
60c02140:	0000000c 	syscall	# syscall 0x00070024 __errno

60c02144 <__current_pid>:
60c02144:	3c030007 	lui	v1,0x7
60c02148:	34630025 	ori	v1,v1,0x25
60c0214c:	0000000c 	syscall	# syscall 0x00070025 __current_pid

60c02150 <__kernel_insert_sub_to_parent>:
60c02150:	3c030007 	lui	v1,0x7
60c02154:	34630027 	ori	v1,v1,0x27
60c02158:	0000000c 	syscall	# syscall 0x00070027 __kernel_insert_sub_to_parent

60c0215c <__kernel_remove_sub_from_parent>:
60c0215c:	3c030007 	lui	v1,0x7
60c02160:	34630028 	ori	v1,v1,0x28
60c02164:	0000000c 	syscall	# syscall 0x00070028 __kernel_remove_sub_from_parent

60c02168 <pthread_create>:
60c02168:	3c030007 	lui	v1,0x7
60c0216c:	34630060 	ori	v1,v1,0x60
60c02170:	0000000c 	syscall	# syscall 0x00070060 pthread_create

60c02174 <__kernel_get_pid>:
60c02174:	3c030007 	lui	v1,0x7
60c02178:	34630004 	ori	v1,v1,0x4
60c0217c:	0000000c 	syscall	# syscall 0x00070004 __kernel_get_pid

60c02180 <pthread_attr_init>:
60c02180:	3c030007 	lui	v1,0x7
60c02184:	34630070 	ori	v1,v1,0x70
60c02188:	0000000c 	syscall	# syscall 0x00070070 pthread_attr_init

60c0218c <pthread_attr_destroy>:
60c0218c:	3c030007 	lui	v1,0x7
60c02190:	34630071 	ori	v1,v1,0x71
60c02194:	0000000c 	syscall	# syscall 0x00070071 pthread_attr_destroy

60c02198 <pthread_attr_setinheritsched>:
60c02198:	3c030007 	lui	v1,0x7
60c0219c:	34630072 	ori	v1,v1,0x72
60c021a0:	0000000c 	syscall	# syscall 0x00070072 pthread_attr_setinheritsched

60c021a4 <pthread_attr_setdetachstate>:
60c021a4:	3c030007 	lui	v1,0x7
60c021a8:	34630074 	ori	v1,v1,0x74
60c021ac:	0000000c 	syscall	# syscall 0x00070074 pthread_attr_setdetachstate

60c021b0 <exit>:
60c021b0:	3c030007 	lui	v1,0x7
60c021b4:	34630082 	ori	v1,v1,0x82
60c021b8:	0000000c 	syscall	# syscall 0x00070082 exit

60c021bc <_kernel_change_thread_pid>:
60c021bc:	3c030007 	lui	v1,0x7
60c021c0:	3463000e 	ori	v1,v1,0xe
60c021c4:	0000000c 	syscall	# syscall 0x0007000e _kernel_change_thread_pid

60c021c8 <usleep>:
60c021c8:	3c030007 	lui	v1,0x7
60c021cc:	34630084 	ori	v1,v1,0x84
60c021d0:	0000000c 	syscall	# syscall 0x00070084 usleep

60c021d4 <close>:
60c021d4:	3c030006 	lui	v1,0x6
60c021d8:	34630001 	ori	v1,v1,0x1
60c021dc:	0000000c 	syscall	# syscall 0x00060001 close

60c021e0 <ioctl>:
60c021e0:	3c030006 	lui	v1,0x6
60c021e4:	3463003f 	ori	v1,v1,0x3f
60c021e8:	0000000c 	syscall	# syscall 0x0006003f ioctl

60c021ec <open>:
60c021ec:	3c030006 	lui	v1,0x6
60c021f0:	0000000c 	syscall	# syscall 0x00060000 open

60c021f4 <snprintf>:
60c021f4:	27bdffe8 	addiu	sp,sp,-24
60c021f8:	afa70024 	sw	a3,36(sp)
60c021fc:	27a70024 	addiu	a3,sp,36
60c02200:	afbf0010 	sw	ra,16(sp)
60c02204:	0c300890 	jal	60c02240 <vsnprintf>
60c02208:	afa60020 	sw	a2,32(sp)
60c0220c:	8fbf0010 	lw	ra,16(sp)
60c02210:	03e00008 	jr	ra
60c02214:	27bd0018 	addiu	sp,sp,24

60c02218 <sprintf>:
60c02218:	27bdffe8 	addiu	sp,sp,-24
60c0221c:	afa60020 	sw	a2,32(sp)
60c02220:	27a60020 	addiu	a2,sp,32
60c02224:	afbf0010 	sw	ra,16(sp)
60c02228:	afa70024 	sw	a3,36(sp)
60c0222c:	0c300967 	jal	60c0259c <vsprintf>
60c02230:	afa5001c 	sw	a1,28(sp)
60c02234:	8fbf0010 	lw	ra,16(sp)
60c02238:	03e00008 	jr	ra
60c0223c:	27bd0018 	addiu	sp,sp,24

60c02240 <vsnprintf>:
60c02240:	27bdfee0 	addiu	sp,sp,-288
60c02244:	afb10114 	sw	s1,276(sp)
60c02248:	00a08821 	move	s1,a1
60c0224c:	afb00110 	sw	s0,272(sp)
60c02250:	00918021 	addu	s0,a0,s1
60c02254:	00c01821 	move	v1,a2
60c02258:	00c02821 	move	a1,a2
60c0225c:	afbf0118 	sw	ra,280(sp)
60c02260:	00e03021 	move	a2,a3
60c02264:	1220000e 	beqz	s1,60c022a0 <vsnprintf+0x60>
60c02268:	2602ffff 	addiu	v0,s0,-1
60c0226c:	10820013 	beq	a0,v0,60c022bc <vsnprintf+0x7c>
60c02270:	00602821 	move	a1,v1
60c02274:	0c300967 	jal	60c0259c <vsprintf>
60c02278:	00000000 	nop
60c0227c:	0051182a 	slt	v1,v0,s1
60c02280:	14600003 	bnez	v1,60c02290 <vsnprintf+0x50>
60c02284:	8fbf0118 	lw	ra,280(sp)
60c02288:	a200ffff 	sb	zero,-1(s0)
60c0228c:	2622ffff 	addiu	v0,s1,-1
60c02290:	8fb10114 	lw	s1,276(sp)
60c02294:	8fb00110 	lw	s0,272(sp)
60c02298:	03e00008 	jr	ra
60c0229c:	27bd0120 	addiu	sp,sp,288
60c022a0:	0c300967 	jal	60c0259c <vsprintf>
60c022a4:	27a40010 	addiu	a0,sp,16
60c022a8:	8fbf0118 	lw	ra,280(sp)
60c022ac:	8fb10114 	lw	s1,276(sp)
60c022b0:	8fb00110 	lw	s0,272(sp)
60c022b4:	03e00008 	jr	ra
60c022b8:	27bd0120 	addiu	sp,sp,288
60c022bc:	0c300967 	jal	60c0259c <vsprintf>
60c022c0:	27a40010 	addiu	a0,sp,16
60c022c4:	a200ffff 	sb	zero,-1(s0)
60c022c8:	8fbf0118 	lw	ra,280(sp)
60c022cc:	8fb10114 	lw	s1,276(sp)
60c022d0:	8fb00110 	lw	s0,272(sp)
60c022d4:	03e00008 	jr	ra
60c022d8:	27bd0120 	addiu	sp,sp,288

60c022dc <skip_atoi>:
60c022dc:	8c870000 	lw	a3,0(a0)
60c022e0:	00804821 	move	t1,a0
60c022e4:	90e50000 	lbu	a1,0(a3)
60c022e8:	00004021 	move	t0,zero
60c022ec:	24a4ffd0 	addiu	a0,a1,-48
60c022f0:	308300ff 	andi	v1,a0,0xff
60c022f4:	2c62000a 	sltiu	v0,v1,10
60c022f8:	1040000f 	beqz	v0,60c02338 <skip_atoi+0x5c>
60c022fc:	00e03021 	move	a2,a3
60c02300:	24c60001 	addiu	a2,a2,1
60c02304:	ad260000 	sw	a2,0(t1)
60c02308:	24e70001 	addiu	a3,a3,1
60c0230c:	7c056c20 	seb	t5,a1
60c02310:	90e50000 	lbu	a1,0(a3)
60c02314:	0008c080 	sll	t8,t0,0x2
60c02318:	03087821 	addu	t7,t8,t0
60c0231c:	24aeffd0 	addiu	t6,a1,-48
60c02320:	31c800ff 	andi	t0,t6,0xff
60c02324:	000f6040 	sll	t4,t7,0x1
60c02328:	018d5821 	addu	t3,t4,t5
60c0232c:	2d0a000a 	sltiu	t2,t0,10
60c02330:	1540fff3 	bnez	t2,60c02300 <skip_atoi+0x24>
60c02334:	2568ffd0 	addiu	t0,t3,-48
60c02338:	03e00008 	jr	ra
60c0233c:	01001021 	move	v0,t0

60c02340 <number_signed>:
60c02340:	27bdffb8 	addiu	sp,sp,-72
60c02344:	8fab005c 	lw	t3,92(sp)
60c02348:	3c0260c0 	lui	v0,0x60c0
60c0234c:	31630040 	andi	v1,t3,0x40
60c02350:	00804021 	move	t0,a0
60c02354:	244d3a5c 	addiu	t5,v0,14940
60c02358:	10600003 	beqz	v1,60c02368 <number_signed+0x28>
60c0235c:	8fb80058 	lw	t8,88(sp)
60c02360:	3c0460c0 	lui	a0,0x60c0
60c02364:	248d3a84 	addiu	t5,a0,14980
60c02368:	31690010 	andi	t1,t3,0x10
60c0236c:	11200003 	beqz	t1,60c0237c <number_signed+0x3c>
60c02370:	24cefffe 	addiu	t6,a2,-2
60c02374:	240afffe 	li	t2,-2
60c02378:	016a5824 	and	t3,t3,t2
60c0237c:	2dcc0023 	sltiu	t4,t6,35
60c02380:	11800050 	beqz	t4,60c024c4 <number_signed+0x184>
60c02384:	00001821 	move	v1,zero
60c02388:	240f0020 	li	t7,32
60c0238c:	31630001 	andi	v1,t3,0x1
60c02390:	240c0030 	li	t4,48
60c02394:	31790002 	andi	t9,t3,0x2
60c02398:	01e3600a 	movz	t4,t7,v1
60c0239c:	17200064 	bnez	t9,60c02530 <number_signed+0x1f0>
60c023a0:	00007821 	move	t7,zero
60c023a4:	316e0020 	andi	t6,t3,0x20
60c023a8:	11c00007 	beqz	t6,60c023c8 <number_signed+0x88>
60c023ac:	00005021 	move	t2,zero
60c023b0:	24090010 	li	t1,16
60c023b4:	10c9006e 	beq	a2,t1,60c02570 <number_signed+0x230>
60c023b8:	38d90008 	xori	t9,a2,0x8
60c023bc:	2f2a0001 	sltiu	t2,t9,1
60c023c0:	00ea3823 	subu	a3,a3,t2
60c023c4:	00005021 	move	t2,zero
60c023c8:	14a00041 	bnez	a1,60c024d0 <number_signed+0x190>
60c023cc:	03a04821 	move	t1,sp
60c023d0:	24050030 	li	a1,48
60c023d4:	240a0001 	li	t2,1
60c023d8:	a3a50000 	sb	a1,0(sp)
60c023dc:	030a482a 	slt	t1,t8,t2
60c023e0:	01402021 	move	a0,t2
60c023e4:	0309200a 	movz	a0,t8,t1
60c023e8:	31780011 	andi	t8,t3,0x11
60c023ec:	17000008 	bnez	t8,60c02410 <number_signed+0xd0>
60c023f0:	00e43823 	subu	a3,a3,a0
60c023f4:	18e00006 	blez	a3,60c02410 <number_signed+0xd0>
60c023f8:	00000000 	nop
60c023fc:	24020020 	li	v0,32
60c02400:	24e7ffff 	addiu	a3,a3,-1
60c02404:	a1020000 	sb	v0,0(t0)
60c02408:	1ce0fffd 	bgtz	a3,60c02400 <number_signed+0xc0>
60c0240c:	25080001 	addiu	t0,t0,1
60c02410:	11e00003 	beqz	t7,60c02420 <number_signed+0xe0>
60c02414:	00000000 	nop
60c02418:	a10f0000 	sb	t7,0(t0)
60c0241c:	25080001 	addiu	t0,t0,1
60c02420:	51c00007 	beqzl	t6,60c02440 <number_signed+0x100>
60c02424:	316d0010 	andi	t5,t3,0x10
60c02428:	240e0008 	li	t6,8
60c0242c:	10ce004c 	beq	a2,t6,60c02560 <number_signed+0x220>
60c02430:	240f0010 	li	t7,16
60c02434:	10cf0054 	beq	a2,t7,60c02588 <number_signed+0x248>
60c02438:	24030030 	li	v1,48
60c0243c:	316d0010 	andi	t5,t3,0x10
60c02440:	15a00008 	bnez	t5,60c02464 <number_signed+0x124>
60c02444:	0144582a 	slt	t3,t2,a0
60c02448:	10000003 	b	60c02458 <number_signed+0x118>
60c0244c:	00000000 	nop
60c02450:	24e7ffff 	addiu	a3,a3,-1
60c02454:	25080001 	addiu	t0,t0,1
60c02458:	5ce0fffd 	bgtzl	a3,60c02450 <number_signed+0x110>
60c0245c:	a10c0000 	sb	t4,0(t0)
60c02460:	0144582a 	slt	t3,t2,a0
60c02464:	11600007 	beqz	t3,60c02484 <number_signed+0x144>
60c02468:	00000000 	nop
60c0246c:	24030030 	li	v1,48
60c02470:	2484ffff 	addiu	a0,a0,-1
60c02474:	0144602a 	slt	t4,t2,a0
60c02478:	a1030000 	sb	v1,0(t0)
60c0247c:	1580fffc 	bnez	t4,60c02470 <number_signed+0x130>
60c02480:	25080001 	addiu	t0,t0,1
60c02484:	19400008 	blez	t2,60c024a8 <number_signed+0x168>
60c02488:	00000000 	nop
60c0248c:	015d1821 	addu	v1,t2,sp
60c02490:	2463ffff 	addiu	v1,v1,-1
60c02494:	90640000 	lbu	a0,0(v1)
60c02498:	254affff 	addiu	t2,t2,-1
60c0249c:	a1040000 	sb	a0,0(t0)
60c024a0:	1d40fffb 	bgtz	t2,60c02490 <number_signed+0x150>
60c024a4:	25080001 	addiu	t0,t0,1
60c024a8:	18e00005 	blez	a3,60c024c0 <number_signed+0x180>
60c024ac:	24020020 	li	v0,32
60c024b0:	24e7ffff 	addiu	a3,a3,-1
60c024b4:	a1020000 	sb	v0,0(t0)
60c024b8:	1ce0fffd 	bgtz	a3,60c024b0 <number_signed+0x170>
60c024bc:	25080001 	addiu	t0,t0,1
60c024c0:	01001821 	move	v1,t0
60c024c4:	00601021 	move	v0,v1
60c024c8:	03e00008 	jr	ra
60c024cc:	27bd0048 	addiu	sp,sp,72
60c024d0:	00a6001a 	div	zero,a1,a2
60c024d4:	00c001f4 	teq	a2,zero,0x7
60c024d8:	254a0001 	addiu	t2,t2,1
60c024dc:	0000c810 	mfhi	t9
60c024e0:	00002012 	mflo	a0
60c024e4:	032d1021 	addu	v0,t9,t5
60c024e8:	90430000 	lbu	v1,0(v0)
60c024ec:	00002812 	mflo	a1
60c024f0:	a1230000 	sb	v1,0(t1)
60c024f4:	1080ffb9 	beqz	a0,60c023dc <number_signed+0x9c>
60c024f8:	25290001 	addiu	t1,t1,1
60c024fc:	00a6001a 	div	zero,a1,a2
60c02500:	00c001f4 	teq	a2,zero,0x7
60c02504:	254a0001 	addiu	t2,t2,1
60c02508:	0000c810 	mfhi	t9
60c0250c:	00002012 	mflo	a0
60c02510:	032d1021 	addu	v0,t9,t5
60c02514:	90430000 	lbu	v1,0(v0)
60c02518:	00002812 	mflo	a1
60c0251c:	a1230000 	sb	v1,0(t1)
60c02520:	1480ffeb 	bnez	a0,60c024d0 <number_signed+0x190>
60c02524:	25290001 	addiu	t1,t1,1
60c02528:	1000ffad 	b	60c023e0 <number_signed+0xa0>
60c0252c:	030a482a 	slt	t1,t8,t2
60c02530:	04a00011 	bltz	a1,60c02578 <number_signed+0x238>
60c02534:	31620004 	andi	v0,t3,0x4
60c02538:	54400007 	bnezl	v0,60c02558 <number_signed+0x218>
60c0253c:	24e7ffff 	addiu	a3,a3,-1
60c02540:	31640008 	andi	a0,t3,0x8
60c02544:	1080ff98 	beqz	a0,60c023a8 <number_signed+0x68>
60c02548:	316e0020 	andi	t6,t3,0x20
60c0254c:	24e7ffff 	addiu	a3,a3,-1
60c02550:	1000ff95 	b	60c023a8 <number_signed+0x68>
60c02554:	240f0020 	li	t7,32
60c02558:	1000ff92 	b	60c023a4 <number_signed+0x64>
60c0255c:	240f002b 	li	t7,43
60c02560:	24060030 	li	a2,48
60c02564:	a1060000 	sb	a2,0(t0)
60c02568:	1000ffb4 	b	60c0243c <number_signed+0xfc>
60c0256c:	25080001 	addiu	t0,t0,1
60c02570:	1000ff94 	b	60c023c4 <number_signed+0x84>
60c02574:	24e7fffe 	addiu	a3,a3,-2
60c02578:	00052823 	negu	a1,a1
60c0257c:	24e7ffff 	addiu	a3,a3,-1
60c02580:	1000ff88 	b	60c023a4 <number_signed+0x64>
60c02584:	240f002d 	li	t7,45
60c02588:	a1030000 	sb	v1,0(t0)
60c0258c:	91a50021 	lbu	a1,33(t5)
60c02590:	a1050001 	sb	a1,1(t0)
60c02594:	1000ffa9 	b	60c0243c <number_signed+0xfc>
60c02598:	25080002 	addiu	t0,t0,2

60c0259c <vsprintf>:
60c0259c:	27bdff80 	addiu	sp,sp,-128
60c025a0:	2ca20001 	sltiu	v0,a1,1
60c025a4:	afb40070 	sw	s4,112(sp)
60c025a8:	0080a021 	move	s4,a0
60c025ac:	2c840001 	sltiu	a0,a0,1
60c025b0:	00821825 	or	v1,a0,v0
60c025b4:	afb50074 	sw	s5,116(sp)
60c025b8:	afb3006c 	sw	s3,108(sp)
60c025bc:	afbf0078 	sw	ra,120(sp)
60c025c0:	afb20068 	sw	s2,104(sp)
60c025c4:	afb10064 	sw	s1,100(sp)
60c025c8:	afb00060 	sw	s0,96(sp)
60c025cc:	00a04021 	move	t0,a1
60c025d0:	afa50084 	sw	a1,132(sp)
60c025d4:	00c09821 	move	s3,a2
60c025d8:	0000a821 	move	s5,zero
60c025dc:	14600013 	bnez	v1,60c0262c <vsprintf+0x90>
60c025e0:	00001021 	move	v0,zero
60c025e4:	91040000 	lbu	a0,0(t0)
60c025e8:	7c041c20 	seb	v1,a0
60c025ec:	1060000d 	beqz	v1,60c02624 <vsprintf+0x88>
60c025f0:	02808021 	move	s0,s4
60c025f4:	24050025 	li	a1,37
60c025f8:	10650016 	beq	v1,a1,60c02654 <vsprintf+0xb8>
60c025fc:	00008821 	move	s1,zero
60c02600:	a2040000 	sb	a0,0(s0)
60c02604:	8fa80084 	lw	t0,132(sp)
60c02608:	26100001 	addiu	s0,s0,1
60c0260c:	25080001 	addiu	t0,t0,1
60c02610:	afa80084 	sw	t0,132(sp)
60c02614:	91040000 	lbu	a0,0(t0)
60c02618:	7c041c20 	seb	v1,a0
60c0261c:	1460fff6 	bnez	v1,60c025f8 <vsprintf+0x5c>
60c02620:	24050025 	li	a1,37
60c02624:	02141023 	subu	v0,s0,s4
60c02628:	a2000000 	sb	zero,0(s0)
60c0262c:	8fbf0078 	lw	ra,120(sp)
60c02630:	8fb50074 	lw	s5,116(sp)
60c02634:	8fb40070 	lw	s4,112(sp)
60c02638:	8fb3006c 	lw	s3,108(sp)
60c0263c:	8fb20068 	lw	s2,104(sp)
60c02640:	8fb10064 	lw	s1,100(sp)
60c02644:	8fb00060 	lw	s0,96(sp)
60c02648:	03e00008 	jr	ra
60c0264c:	27bd0080 	addiu	sp,sp,128
60c02650:	36310001 	ori	s1,s1,0x1
60c02654:	25080001 	addiu	t0,t0,1
60c02658:	afa80084 	sw	t0,132(sp)
60c0265c:	91070000 	lbu	a3,0(t0)
60c02660:	7c072420 	seb	a0,a3
60c02664:	388d002d 	xori	t5,a0,0x2d
60c02668:	388c002b 	xori	t4,a0,0x2b
60c0266c:	2daa0001 	sltiu	t2,t5,1
60c02670:	2d8b0001 	sltiu	t3,t4,1
60c02674:	014b4825 	or	t1,t2,t3
60c02678:	15200008 	bnez	t1,60c0269c <vsprintf+0x100>
60c0267c:	01003021 	move	a2,t0
60c02680:	240e0023 	li	t6,35
60c02684:	108e0005 	beq	a0,t6,60c0269c <vsprintf+0x100>
60c02688:	240f0030 	li	t7,48
60c0268c:	108f0003 	beq	a0,t7,60c0269c <vsprintf+0x100>
60c02690:	24120020 	li	s2,32
60c02694:	14920015 	bne	a0,s2,60c026ec <vsprintf+0x150>
60c02698:	24eaffd0 	addiu	t2,a3,-48
60c0269c:	80c70000 	lb	a3,0(a2)
60c026a0:	24e2ffe0 	addiu	v0,a3,-32
60c026a4:	2c460011 	sltiu	a2,v0,17
60c026a8:	50c0ffeb 	beqzl	a2,60c02658 <vsprintf+0xbc>
60c026ac:	25080001 	addiu	t0,t0,1
60c026b0:	3c0460c0 	lui	a0,0x60c0
60c026b4:	0002f880 	sll	ra,v0,0x2
60c026b8:	24833084 	addiu	v1,a0,12420
60c026bc:	03e3c821 	addu	t9,ra,v1
60c026c0:	8f380000 	lw	t8,0(t9)
60c026c4:	03000008 	jr	t8
60c026c8:	00000000 	nop
60c026cc:	1000ffe1 	b	60c02654 <vsprintf+0xb8>
60c026d0:	36310010 	ori	s1,s1,0x10
60c026d4:	1000ffdf 	b	60c02654 <vsprintf+0xb8>
60c026d8:	36310004 	ori	s1,s1,0x4
60c026dc:	1000ffdd 	b	60c02654 <vsprintf+0xb8>
60c026e0:	36310020 	ori	s1,s1,0x20
60c026e4:	1000ffdb 	b	60c02654 <vsprintf+0xb8>
60c026e8:	36310008 	ori	s1,s1,0x8
60c026ec:	314900ff 	andi	t1,t2,0xff
60c026f0:	2d22000a 	sltiu	v0,t1,10
60c026f4:	14400030 	bnez	v0,60c027b8 <vsprintf+0x21c>
60c026f8:	2412ffff 	li	s2,-1
60c026fc:	240b002a 	li	t3,42
60c02700:	508b004b 	beql	a0,t3,60c02830 <vsprintf+0x294>
60c02704:	26730004 	addiu	s3,s3,4
60c02708:	91050000 	lbu	a1,0(t0)
60c0270c:	240d002e 	li	t5,46
60c02710:	7c057420 	seb	t6,a1
60c02714:	11cd0031 	beq	t6,t5,60c027dc <vsprintf+0x240>
60c02718:	240cffff 	li	t4,-1
60c0271c:	7c052420 	seb	a0,a1
60c02720:	38830068 	xori	v1,a0,0x68
60c02724:	3889006c 	xori	t1,a0,0x6c
60c02728:	2c7f0001 	sltiu	ra,v1,1
60c0272c:	2d220001 	sltiu	v0,t1,1
60c02730:	03e2c825 	or	t9,ra,v0
60c02734:	17200010 	bnez	t9,60c02778 <vsprintf+0x1dc>
60c02738:	2407ffff 	li	a3,-1
60c0273c:	240a0071 	li	t2,113
60c02740:	108a000d 	beq	a0,t2,60c02778 <vsprintf+0x1dc>
60c02744:	2482ffdb 	addiu	v0,a0,-37
60c02748:	2c450054 	sltiu	a1,v0,84
60c0274c:	14a00013 	bnez	a1,60c0279c <vsprintf+0x200>
60c02750:	2406000a 	li	a2,10
60c02754:	240a0025 	li	t2,37
60c02758:	a20a0000 	sb	t2,0(s0)
60c0275c:	8fa30084 	lw	v1,132(sp)
60c02760:	26100001 	addiu	s0,s0,1
60c02764:	90640000 	lbu	a0,0(v1)
60c02768:	1080ffa8 	beqz	a0,60c0260c <vsprintf+0x70>
60c0276c:	2468ffff 	addiu	t0,v1,-1
60c02770:	1000ffa4 	b	60c02604 <vsprintf+0x68>
60c02774:	a2040000 	sb	a0,0(s0)
60c02778:	25080001 	addiu	t0,t0,1
60c0277c:	afa80084 	sw	t0,132(sp)
60c02780:	91050000 	lbu	a1,0(t0)
60c02784:	00803821 	move	a3,a0
60c02788:	7c052420 	seb	a0,a1
60c0278c:	2482ffdb 	addiu	v0,a0,-37
60c02790:	2c450054 	sltiu	a1,v0,84
60c02794:	10a0ffef 	beqz	a1,60c02754 <vsprintf+0x1b8>
60c02798:	2406000a 	li	a2,10
60c0279c:	3c1860c0 	lui	t8,0x60c0
60c027a0:	00027080 	sll	t6,v0,0x2
60c027a4:	270f30c8 	addiu	t7,t8,12488
60c027a8:	01cf6821 	addu	t5,t6,t7
60c027ac:	8dab0000 	lw	t3,0(t5)
60c027b0:	01600008 	jr	t3
60c027b4:	00000000 	nop
60c027b8:	0c3008b7 	jal	60c022dc <skip_atoi>
60c027bc:	27a40084 	addiu	a0,sp,132
60c027c0:	8fa80084 	lw	t0,132(sp)
60c027c4:	240d002e 	li	t5,46
60c027c8:	91050000 	lbu	a1,0(t0)
60c027cc:	00409021 	move	s2,v0
60c027d0:	7c057420 	seb	t6,a1
60c027d4:	15cdffd1 	bne	t6,t5,60c0271c <vsprintf+0x180>
60c027d8:	240cffff 	li	t4,-1
60c027dc:	25080001 	addiu	t0,t0,1
60c027e0:	afa80084 	sw	t0,132(sp)
60c027e4:	91030000 	lbu	v1,0(t0)
60c027e8:	2466ffd0 	addiu	a2,v1,-48
60c027ec:	30cf00ff 	andi	t7,a2,0xff
60c027f0:	2dec000a 	sltiu	t4,t7,10
60c027f4:	15800015 	bnez	t4,60c0284c <vsprintf+0x2b0>
60c027f8:	7c03c420 	seb	t8,v1
60c027fc:	2407002a 	li	a3,42
60c02800:	53070004 	beql	t8,a3,60c02814 <vsprintf+0x278>
60c02804:	26730004 	addiu	s3,s3,4
60c02808:	91050000 	lbu	a1,0(t0)
60c0280c:	1000ffc3 	b	60c0271c <vsprintf+0x180>
60c02810:	00006021 	move	t4,zero
60c02814:	25080001 	addiu	t0,t0,1
60c02818:	8e6cfffc 	lw	t4,-4(s3)
60c0281c:	afa80084 	sw	t0,132(sp)
60c02820:	0580fffa 	bltz	t4,60c0280c <vsprintf+0x270>
60c02824:	91050000 	lbu	a1,0(t0)
60c02828:	1000ffbd 	b	60c02720 <vsprintf+0x184>
60c0282c:	7c052420 	seb	a0,a1
60c02830:	8e72fffc 	lw	s2,-4(s3)
60c02834:	25080001 	addiu	t0,t0,1
60c02838:	0641ffb3 	bgez	s2,60c02708 <vsprintf+0x16c>
60c0283c:	afa80084 	sw	t0,132(sp)
60c02840:	00129023 	negu	s2,s2
60c02844:	1000ffb0 	b	60c02708 <vsprintf+0x16c>
60c02848:	36310010 	ori	s1,s1,0x10
60c0284c:	0c3008b7 	jal	60c022dc <skip_atoi>
60c02850:	27a40084 	addiu	a0,sp,132
60c02854:	8fa80084 	lw	t0,132(sp)
60c02858:	1000fff1 	b	60c02820 <vsprintf+0x284>
60c0285c:	00406021 	move	t4,v0
60c02860:	36310040 	ori	s1,s1,0x40
60c02864:	24060010 	li	a2,16
60c02868:	2405006c 	li	a1,108
60c0286c:	10e50003 	beq	a3,a1,60c0287c <vsprintf+0x2e0>
60c02870:	24040068 	li	a0,104
60c02874:	10e400fb 	beq	a3,a0,60c02c64 <vsprintf+0x6c8>
60c02878:	32220002 	andi	v0,s1,0x2
60c0287c:	32220002 	andi	v0,s1,0x2
60c02880:	104000f6 	beqz	v0,60c02c5c <vsprintf+0x6c0>
60c02884:	26730004 	addiu	s3,s3,4
60c02888:	8e65fffc 	lw	a1,-4(s3)
60c0288c:	144000f9 	bnez	v0,60c02c74 <vsprintf+0x6d8>
60c02890:	02002021 	move	a0,s0
60c02894:	02002821 	move	a1,s0
60c02898:	322e0040 	andi	t6,s1,0x40
60c0289c:	3c1060c0 	lui	s0,0x60c0
60c028a0:	260d3a5c 	addiu	t5,s0,14940
60c028a4:	02205821 	move	t3,s1
60c028a8:	02403821 	move	a3,s2
60c028ac:	02a05021 	move	t2,s5
60c028b0:	11c00003 	beqz	t6,60c028c0 <vsprintf+0x324>
60c028b4:	01808021 	move	s0,t4
60c028b8:	3c0f60c0 	lui	t7,0x60c0
60c028bc:	25ed3a84 	addiu	t5,t7,14980
60c028c0:	31780010 	andi	t8,t3,0x10
60c028c4:	13000003 	beqz	t8,60c028d4 <vsprintf+0x338>
60c028c8:	24dffffe 	addiu	ra,a2,-2
60c028cc:	2411fffe 	li	s1,-2
60c028d0:	01715824 	and	t3,t3,s1
60c028d4:	2ff90023 	sltiu	t9,ra,35
60c028d8:	13200057 	beqz	t9,60c02a38 <vsprintf+0x49c>
60c028dc:	00002021 	move	a0,zero
60c028e0:	31620001 	andi	v0,t3,0x1
60c028e4:	240e0030 	li	t6,48
60c028e8:	24120020 	li	s2,32
60c028ec:	31680002 	andi	t0,t3,0x2
60c028f0:	0242700a 	movz	t6,s2,v0
60c028f4:	11000006 	beqz	t0,60c02910 <vsprintf+0x374>
60c028f8:	00008821 	move	s1,zero
60c028fc:	31690004 	andi	t1,t3,0x4
60c02900:	112000e4 	beqz	t1,60c02c94 <vsprintf+0x6f8>
60c02904:	31630008 	andi	v1,t3,0x8
60c02908:	24e7ffff 	addiu	a3,a3,-1
60c0290c:	2411002b 	li	s1,43
60c02910:	316f0020 	andi	t7,t3,0x20
60c02914:	11e00007 	beqz	t7,60c02934 <vsprintf+0x398>
60c02918:	00004821 	move	t1,zero
60c0291c:	24040010 	li	a0,16
60c02920:	10c400e1 	beq	a2,a0,60c02ca8 <vsprintf+0x70c>
60c02924:	38d90008 	xori	t9,a2,0x8
60c02928:	2f380001 	sltiu	t8,t9,1
60c0292c:	00f83823 	subu	a3,a3,t8
60c02930:	00004821 	move	t1,zero
60c02934:	16a00044 	bnez	s5,60c02a48 <vsprintf+0x4ac>
60c02938:	27a80018 	addiu	t0,sp,24
60c0293c:	240a0030 	li	t2,48
60c02940:	24090001 	li	t1,1
60c02944:	a3aa0018 	sb	t2,24(sp)
60c02948:	0189402a 	slt	t0,t4,t1
60c0294c:	01202021 	move	a0,t1
60c02950:	0208200a 	movz	a0,s0,t0
60c02954:	316c0011 	andi	t4,t3,0x11
60c02958:	15800008 	bnez	t4,60c0297c <vsprintf+0x3e0>
60c0295c:	00e43823 	subu	a3,a3,a0
60c02960:	18e00006 	blez	a3,60c0297c <vsprintf+0x3e0>
60c02964:	00000000 	nop
60c02968:	24020020 	li	v0,32
60c0296c:	24e7ffff 	addiu	a3,a3,-1
60c02970:	a0a20000 	sb	v0,0(a1)
60c02974:	1ce0fffd 	bgtz	a3,60c0296c <vsprintf+0x3d0>
60c02978:	24a50001 	addiu	a1,a1,1
60c0297c:	12200003 	beqz	s1,60c0298c <vsprintf+0x3f0>
60c02980:	00000000 	nop
60c02984:	a0b10000 	sb	s1,0(a1)
60c02988:	24a50001 	addiu	a1,a1,1
60c0298c:	11e00007 	beqz	t7,60c029ac <vsprintf+0x410>
60c02990:	31780010 	andi	t8,t3,0x10
60c02994:	24100008 	li	s0,8
60c02998:	10d000c5 	beq	a2,s0,60c02cb0 <vsprintf+0x714>
60c0299c:	240f0010 	li	t7,16
60c029a0:	10cf00c9 	beq	a2,t7,60c02cc8 <vsprintf+0x72c>
60c029a4:	24110030 	li	s1,48
60c029a8:	31780010 	andi	t8,t3,0x10
60c029ac:	17000008 	bnez	t8,60c029d0 <vsprintf+0x434>
60c029b0:	0124582a 	slt	t3,t1,a0
60c029b4:	10000003 	b	60c029c4 <vsprintf+0x428>
60c029b8:	00000000 	nop
60c029bc:	24e7ffff 	addiu	a3,a3,-1
60c029c0:	24a50001 	addiu	a1,a1,1
60c029c4:	5ce0fffd 	bgtzl	a3,60c029bc <vsprintf+0x420>
60c029c8:	a0ae0000 	sb	t6,0(a1)
60c029cc:	0124582a 	slt	t3,t1,a0
60c029d0:	11600007 	beqz	t3,60c029f0 <vsprintf+0x454>
60c029d4:	00000000 	nop
60c029d8:	24030030 	li	v1,48
60c029dc:	2484ffff 	addiu	a0,a0,-1
60c029e0:	0124702a 	slt	t6,t1,a0
60c029e4:	a0a30000 	sb	v1,0(a1)
60c029e8:	15c0fffc 	bnez	t6,60c029dc <vsprintf+0x440>
60c029ec:	24a50001 	addiu	a1,a1,1
60c029f0:	19200008 	blez	t1,60c02a14 <vsprintf+0x478>
60c029f4:	27a40018 	addiu	a0,sp,24
60c029f8:	01241821 	addu	v1,t1,a0
60c029fc:	2463ffff 	addiu	v1,v1,-1
60c02a00:	90790000 	lbu	t9,0(v1)
60c02a04:	2529ffff 	addiu	t1,t1,-1
60c02a08:	a0b90000 	sb	t9,0(a1)
60c02a0c:	1d20fffb 	bgtz	t1,60c029fc <vsprintf+0x460>
60c02a10:	24a50001 	addiu	a1,a1,1
60c02a14:	18e00007 	blez	a3,60c02a34 <vsprintf+0x498>
60c02a18:	8fa80084 	lw	t0,132(sp)
60c02a1c:	24020020 	li	v0,32
60c02a20:	24e7ffff 	addiu	a3,a3,-1
60c02a24:	a0a20000 	sb	v0,0(a1)
60c02a28:	1ce0fffd 	bgtz	a3,60c02a20 <vsprintf+0x484>
60c02a2c:	24a50001 	addiu	a1,a1,1
60c02a30:	8fa80084 	lw	t0,132(sp)
60c02a34:	00a02021 	move	a0,a1
60c02a38:	25080001 	addiu	t0,t0,1
60c02a3c:	00808021 	move	s0,a0
60c02a40:	1000fef4 	b	60c02614 <vsprintf+0x78>
60c02a44:	afa80084 	sw	t0,132(sp)
60c02a48:	0146001b 	divu	zero,t2,a2
60c02a4c:	00c001f4 	teq	a2,zero,0x7
60c02a50:	25290001 	addiu	t1,t1,1
60c02a54:	00001810 	mfhi	v1
60c02a58:	0000f812 	mflo	ra
60c02a5c:	006d1021 	addu	v0,v1,t5
60c02a60:	90520000 	lbu	s2,0(v0)
60c02a64:	00005012 	mflo	t2
60c02a68:	a1120000 	sb	s2,0(t0)
60c02a6c:	13e0ffb6 	beqz	ra,60c02948 <vsprintf+0x3ac>
60c02a70:	25080001 	addiu	t0,t0,1
60c02a74:	0146001b 	divu	zero,t2,a2
60c02a78:	00c001f4 	teq	a2,zero,0x7
60c02a7c:	25290001 	addiu	t1,t1,1
60c02a80:	00001810 	mfhi	v1
60c02a84:	0000f812 	mflo	ra
60c02a88:	006d1021 	addu	v0,v1,t5
60c02a8c:	90520000 	lbu	s2,0(v0)
60c02a90:	00005012 	mflo	t2
60c02a94:	a1120000 	sb	s2,0(t0)
60c02a98:	17e0ffeb 	bnez	ra,60c02a48 <vsprintf+0x4ac>
60c02a9c:	25080001 	addiu	t0,t0,1
60c02aa0:	1000ffaa 	b	60c0294c <vsprintf+0x3b0>
60c02aa4:	0189402a 	slt	t0,t4,t1
60c02aa8:	26730004 	addiu	s3,s3,4
60c02aac:	8e64fffc 	lw	a0,-4(s3)
60c02ab0:	10800083 	beqz	a0,60c02cc0 <vsprintf+0x724>
60c02ab4:	3c0660c0 	lui	a2,0x60c0
60c02ab8:	01802821 	move	a1,t4
60c02abc:	1180000a 	beqz	t4,60c02ae8 <vsprintf+0x54c>
60c02ac0:	00801821 	move	v1,a0
60c02ac4:	80820000 	lb	v0,0(a0)
60c02ac8:	10400008 	beqz	v0,60c02aec <vsprintf+0x550>
60c02acc:	00643023 	subu	a2,v1,a0
60c02ad0:	24a5ffff 	addiu	a1,a1,-1
60c02ad4:	10a00004 	beqz	a1,60c02ae8 <vsprintf+0x54c>
60c02ad8:	24630001 	addiu	v1,v1,1
60c02adc:	80620000 	lb	v0,0(v1)
60c02ae0:	1440fffc 	bnez	v0,60c02ad4 <vsprintf+0x538>
60c02ae4:	24a5ffff 	addiu	a1,a1,-1
60c02ae8:	00643023 	subu	a2,v1,a0
60c02aec:	322c0010 	andi	t4,s1,0x10
60c02af0:	15800009 	bnez	t4,60c02b18 <vsprintf+0x57c>
60c02af4:	00d2282a 	slt	a1,a2,s2
60c02af8:	10a00007 	beqz	a1,60c02b18 <vsprintf+0x57c>
60c02afc:	00000000 	nop
60c02b00:	24020020 	li	v0,32
60c02b04:	2652ffff 	addiu	s2,s2,-1
60c02b08:	00d2282a 	slt	a1,a2,s2
60c02b0c:	a2020000 	sb	v0,0(s0)
60c02b10:	14a0fffc 	bnez	a1,60c02b04 <vsprintf+0x568>
60c02b14:	26100001 	addiu	s0,s0,1
60c02b18:	18c00007 	blez	a2,60c02b38 <vsprintf+0x59c>
60c02b1c:	00c01821 	move	v1,a2
60c02b20:	90870000 	lbu	a3,0(a0)
60c02b24:	2463ffff 	addiu	v1,v1,-1
60c02b28:	a2070000 	sb	a3,0(s0)
60c02b2c:	24840001 	addiu	a0,a0,1
60c02b30:	1460fffb 	bnez	v1,60c02b20 <vsprintf+0x584>
60c02b34:	26100001 	addiu	s0,s0,1
60c02b38:	10a00006 	beqz	a1,60c02b54 <vsprintf+0x5b8>
60c02b3c:	24030020 	li	v1,32
60c02b40:	2652ffff 	addiu	s2,s2,-1
60c02b44:	00d2c82a 	slt	t9,a2,s2
60c02b48:	a2030000 	sb	v1,0(s0)
60c02b4c:	1720fffc 	bnez	t9,60c02b40 <vsprintf+0x5a4>
60c02b50:	26100001 	addiu	s0,s0,1
60c02b54:	8fa80084 	lw	t0,132(sp)
60c02b58:	25080001 	addiu	t0,t0,1
60c02b5c:	1000fead 	b	60c02614 <vsprintf+0x78>
60c02b60:	afa80084 	sw	t0,132(sp)
60c02b64:	241fffff 	li	ra,-1
60c02b68:	125f0035 	beq	s2,ra,60c02c40 <vsprintf+0x6a4>
60c02b6c:	26730004 	addiu	s3,s3,4
60c02b70:	8e65fffc 	lw	a1,-4(s3)
60c02b74:	02002021 	move	a0,s0
60c02b78:	02403821 	move	a3,s2
60c02b7c:	24060010 	li	a2,16
60c02b80:	afac0010 	sw	t4,16(sp)
60c02b84:	0c3008d0 	jal	60c02340 <number_signed>
60c02b88:	afb10014 	sw	s1,20(sp)
60c02b8c:	00408021 	move	s0,v0
60c02b90:	1000fff1 	b	60c02b58 <vsprintf+0x5bc>
60c02b94:	8fa80084 	lw	t0,132(sp)
60c02b98:	1000ff33 	b	60c02868 <vsprintf+0x2cc>
60c02b9c:	24060008 	li	a2,8
60c02ba0:	26730004 	addiu	s3,s3,4
60c02ba4:	8e72fffc 	lw	s2,-4(s3)
60c02ba8:	02141023 	subu	v0,s0,s4
60c02bac:	25080001 	addiu	t0,t0,1
60c02bb0:	ae420000 	sw	v0,0(s2)
60c02bb4:	1000fe97 	b	60c02614 <vsprintf+0x78>
60c02bb8:	afa80084 	sw	t0,132(sp)
60c02bbc:	1000ff2a 	b	60c02868 <vsprintf+0x2cc>
60c02bc0:	36310080 	ori	s1,s1,0x80
60c02bc4:	1000ff28 	b	60c02868 <vsprintf+0x2cc>
60c02bc8:	36310002 	ori	s1,s1,0x2
60c02bcc:	32280010 	andi	t0,s1,0x10
60c02bd0:	5500000a 	bnezl	t0,60c02bfc <vsprintf+0x660>
60c02bd4:	26730004 	addiu	s3,s3,4
60c02bd8:	2652ffff 	addiu	s2,s2,-1
60c02bdc:	5a400007 	blezl	s2,60c02bfc <vsprintf+0x660>
60c02be0:	26730004 	addiu	s3,s3,4
60c02be4:	24020020 	li	v0,32
60c02be8:	2652ffff 	addiu	s2,s2,-1
60c02bec:	a2020000 	sb	v0,0(s0)
60c02bf0:	1e40fffd 	bgtz	s2,60c02be8 <vsprintf+0x64c>
60c02bf4:	26100001 	addiu	s0,s0,1
60c02bf8:	26730004 	addiu	s3,s3,4
60c02bfc:	8e71fffc 	lw	s1,-4(s3)
60c02c00:	2647ffff 	addiu	a3,s2,-1
60c02c04:	a2110000 	sb	s1,0(s0)
60c02c08:	18e0ffd2 	blez	a3,60c02b54 <vsprintf+0x5b8>
60c02c0c:	26100001 	addiu	s0,s0,1
60c02c10:	24020020 	li	v0,32
60c02c14:	24e7ffff 	addiu	a3,a3,-1
60c02c18:	a2020000 	sb	v0,0(s0)
60c02c1c:	1ce0fffd 	bgtz	a3,60c02c14 <vsprintf+0x678>
60c02c20:	26100001 	addiu	s0,s0,1
60c02c24:	1000ffcc 	b	60c02b58 <vsprintf+0x5bc>
60c02c28:	8fa80084 	lw	t0,132(sp)
60c02c2c:	24090025 	li	t1,37
60c02c30:	a2090000 	sb	t1,0(s0)
60c02c34:	8fa80084 	lw	t0,132(sp)
60c02c38:	1000fe74 	b	60c0260c <vsprintf+0x70>
60c02c3c:	26100001 	addiu	s0,s0,1
60c02c40:	24120008 	li	s2,8
60c02c44:	8e65fffc 	lw	a1,-4(s3)
60c02c48:	36310001 	ori	s1,s1,0x1
60c02c4c:	02002021 	move	a0,s0
60c02c50:	02403821 	move	a3,s2
60c02c54:	1000ffca 	b	60c02b80 <vsprintf+0x5e4>
60c02c58:	24060010 	li	a2,16
60c02c5c:	1000ff0d 	b	60c02894 <vsprintf+0x2f8>
60c02c60:	8e75fffc 	lw	s5,-4(s3)
60c02c64:	10400009 	beqz	v0,60c02c8c <vsprintf+0x6f0>
60c02c68:	26730004 	addiu	s3,s3,4
60c02c6c:	1000ff07 	b	60c0288c <vsprintf+0x2f0>
60c02c70:	8665fffc 	lh	a1,-4(s3)
60c02c74:	02403821 	move	a3,s2
60c02c78:	afac0010 	sw	t4,16(sp)
60c02c7c:	0c3008d0 	jal	60c02340 <number_signed>
60c02c80:	afb10014 	sw	s1,20(sp)
60c02c84:	1000ffc2 	b	60c02b90 <vsprintf+0x5f4>
60c02c88:	00408021 	move	s0,v0
60c02c8c:	1000ff01 	b	60c02894 <vsprintf+0x2f8>
60c02c90:	9675fffc 	lhu	s5,-4(s3)
60c02c94:	1060ff1f 	beqz	v1,60c02914 <vsprintf+0x378>
60c02c98:	316f0020 	andi	t7,t3,0x20
60c02c9c:	24e7ffff 	addiu	a3,a3,-1
60c02ca0:	1000ff1c 	b	60c02914 <vsprintf+0x378>
60c02ca4:	24110020 	li	s1,32
60c02ca8:	1000ff21 	b	60c02930 <vsprintf+0x394>
60c02cac:	24e7fffe 	addiu	a3,a3,-2
60c02cb0:	240d0030 	li	t5,48
60c02cb4:	a0ad0000 	sb	t5,0(a1)
60c02cb8:	1000ff3b 	b	60c029a8 <vsprintf+0x40c>
60c02cbc:	24a50001 	addiu	a1,a1,1
60c02cc0:	1000ff7d 	b	60c02ab8 <vsprintf+0x51c>
60c02cc4:	24c43aac 	addiu	a0,a2,15020
60c02cc8:	a0b10000 	sb	s1,0(a1)
60c02ccc:	91a60021 	lbu	a2,33(t5)
60c02cd0:	a0a60001 	sb	a2,1(a1)
60c02cd4:	1000ff34 	b	60c029a8 <vsprintf+0x40c>
60c02cd8:	24a50002 	addiu	a1,a1,2

60c02cdc <strcmp>:
60c02cdc:	90820000 	lbu	v0,0(a0)
60c02ce0:	90a30000 	lbu	v1,0(a1)
60c02ce4:	24840001 	addiu	a0,a0,1
60c02ce8:	10400005 	beqz	v0,60c02d00 <strcmp+0x24>
60c02cec:	24a50001 	addiu	a1,a1,1
60c02cf0:	5043fffb 	beql	v0,v1,60c02ce0 <strcmp+0x4>
60c02cf4:	90820000 	lbu	v0,0(a0)
60c02cf8:	03e00008 	jr	ra
60c02cfc:	00431023 	subu	v0,v0,v1
60c02d00:	03e00008 	jr	ra
60c02d04:	00031023 	negu	v0,v1
60c02d08:	00000000 	nop
60c02d0c:	00000000 	nop
60c02d10:	00000000 	nop
60c02d14:	00000000 	nop
60c02d18:	00000000 	nop
60c02d1c:	00000000 	nop

60c02d20 <memset>:
60c02d20:	10a00004 	beqz	a1,60c02d34 <memset+0x14>
60c02d24:	00801021 	move	v0,a0
60c02d28:	30a500ff 	andi	a1,a1,0xff
60c02d2c:	7ca57a04 	ins	a1,a1,0x8,0x8
60c02d30:	7ca5fc04 	ins	a1,a1,0x10,0x10
60c02d34:	2cc80004 	sltiu	t0,a2,4
60c02d38:	15000039 	bnez	t0,60c02e20 <small_memset>
60c02d3c:	30880003 	andi	t0,a0,0x3
60c02d40:	11000004 	beqz	t0,60c02d54 <memset+0x34>
60c02d44:	2508fffc 	addiu	t0,t0,-4
60c02d48:	b8850000 	swr	a1,0(a0)
60c02d4c:	00882023 	subu	a0,a0,t0
60c02d50:	00c83021 	addu	a2,a2,t0
60c02d54:	34c9003f 	ori	t1,a2,0x3f
60c02d58:	3929003f 	xori	t1,t1,0x3f
60c02d5c:	11200015 	beqz	t1,60c02db4 <memset_partial>
60c02d60:	30c8003c 	andi	t0,a2,0x3c
60c02d64:	01244821 	addu	t1,t1,a0
60c02d68:	24840040 	addiu	a0,a0,64
60c02d6c:	ac85ffc0 	sw	a1,-64(a0)
60c02d70:	ac85ffc4 	sw	a1,-60(a0)
60c02d74:	ac85ffc8 	sw	a1,-56(a0)
60c02d78:	ac85ffcc 	sw	a1,-52(a0)
60c02d7c:	ac85ffd0 	sw	a1,-48(a0)
60c02d80:	ac85ffd4 	sw	a1,-44(a0)
60c02d84:	ac85ffd8 	sw	a1,-40(a0)
60c02d88:	ac85ffdc 	sw	a1,-36(a0)
60c02d8c:	ac85ffe0 	sw	a1,-32(a0)
60c02d90:	ac85ffe4 	sw	a1,-28(a0)
60c02d94:	ac85ffe8 	sw	a1,-24(a0)
60c02d98:	ac85ffec 	sw	a1,-20(a0)
60c02d9c:	ac85fff0 	sw	a1,-16(a0)
60c02da0:	ac85fff4 	sw	a1,-12(a0)
60c02da4:	ac85fff8 	sw	a1,-8(a0)
60c02da8:	ac85fffc 	sw	a1,-4(a0)
60c02dac:	1524ffee 	bne	t1,a0,60c02d68 <memset+0x48>
60c02db0:	00000000 	nop

60c02db4 <memset_partial>:
60c02db4:	3c0960c0 	lui	t1,0x60c0
60c02db8:	25292e08 	addiu	t1,t1,11784
60c02dbc:	01284823 	subu	t1,t1,t0
60c02dc0:	01200008 	jr	t1
60c02dc4:	00882021 	addu	a0,a0,t0
60c02dc8:	ac85ffc0 	sw	a1,-64(a0)
60c02dcc:	ac85ffc4 	sw	a1,-60(a0)
60c02dd0:	ac85ffc8 	sw	a1,-56(a0)
60c02dd4:	ac85ffcc 	sw	a1,-52(a0)
60c02dd8:	ac85ffd0 	sw	a1,-48(a0)
60c02ddc:	ac85ffd4 	sw	a1,-44(a0)
60c02de0:	ac85ffd8 	sw	a1,-40(a0)
60c02de4:	ac85ffdc 	sw	a1,-36(a0)
60c02de8:	ac85ffe0 	sw	a1,-32(a0)
60c02dec:	ac85ffe4 	sw	a1,-28(a0)
60c02df0:	ac85ffe8 	sw	a1,-24(a0)
60c02df4:	ac85ffec 	sw	a1,-20(a0)
60c02df8:	ac85fff0 	sw	a1,-16(a0)
60c02dfc:	ac85fff4 	sw	a1,-12(a0)
60c02e00:	ac85fff8 	sw	a1,-8(a0)
60c02e04:	ac85fffc 	sw	a1,-4(a0)
60c02e08:	30c60003 	andi	a2,a2,0x3
60c02e0c:	10c00002 	beqz	a2,60c02e18 <memset_partial+0x64>
60c02e10:	00862021 	addu	a0,a0,a2
60c02e14:	a885ffff 	swl	a1,-1(a0)
60c02e18:	03e00008 	jr	ra
60c02e1c:	00003021 	move	a2,zero

60c02e20 <small_memset>:
60c02e20:	10c00004 	beqz	a2,60c02e34 <small_memset+0x14>
60c02e24:	00864821 	addu	t1,a0,a2
60c02e28:	24840001 	addiu	a0,a0,1
60c02e2c:	1524fffe 	bne	t1,a0,60c02e28 <small_memset+0x8>
60c02e30:	a085ffff 	sb	a1,-1(a0)
60c02e34:	03e00008 	jr	ra
60c02e38:	00003021 	move	a2,zero
60c02e3c:	00000000 	nop

60c02e40 <gui_open_ui_res>:
60c02e40:	3c030003 	lui	v1,0x3
60c02e44:	34630013 	ori	v1,v1,0x13
60c02e48:	0000000c 	syscall	# syscall 0x00030013 gui_open_ui_res

60c02e4c <gui_close_resource_file>:
60c02e4c:	3c030003 	lui	v1,0x3
60c02e50:	34630015 	ori	v1,v1,0x15
60c02e54:	0000000c 	syscall	# syscall 0x00030015 gui_close_resource_file

60c02e58 <gui_load_bitmap_into_buffer>:
60c02e58:	3c030003 	lui	v1,0x3
60c02e5c:	34630023 	ori	v1,v1,0x23
60c02e60:	0000000c 	syscall	# syscall 0x00030023 gui_load_bitmap_into_buffer

60c02e64 <gui_screen_update>:
60c02e64:	3c030003 	lui	v1,0x3
60c02e68:	3463003c 	ori	v1,v1,0x3c
60c02e6c:	0000000c 	syscall	# syscall 0x0003003c gui_screen_update

60c02e70 <gui_wm_default_callback>:
60c02e70:	3c030003 	lui	v1,0x3
60c02e74:	34630040 	ori	v1,v1,0x40
60c02e78:	0000000c 	syscall	# syscall 0x00030040 gui_wm_default_callback

60c02e7c <gui_wm_create_window>:
60c02e7c:	3c030003 	lui	v1,0x3
60c02e80:	34630048 	ori	v1,v1,0x48
60c02e84:	0000000c 	syscall	# syscall 0x00030048 gui_wm_create_window

60c02e88 <gui_wm_set_focus>:
60c02e88:	3c030003 	lui	v1,0x3
60c02e8c:	3463004a 	ori	v1,v1,0x4a
60c02e90:	0000000c 	syscall	# syscall 0x0003004a gui_wm_set_focus

60c02e94 <gui_wm_delete_window>:
60c02e94:	3c030003 	lui	v1,0x3
60c02e98:	3463004b 	ori	v1,v1,0x4b
60c02e9c:	0000000c 	syscall	# syscall 0x0003004b gui_wm_delete_window

60c02ea0 <gui_dc_get>:
60c02ea0:	3c030003 	lui	v1,0x3
60c02ea4:	34630056 	ori	v1,v1,0x56
60c02ea8:	0000000c 	syscall	# syscall 0x00030056 gui_dc_get

60c02eac <gui_dc_draw_bitmap_ext>:
60c02eac:	3c030003 	lui	v1,0x3
60c02eb0:	34630073 	ori	v1,v1,0x73
60c02eb4:	0000000c 	syscall	# syscall 0x00030073 gui_dc_draw_bitmap_ext

60c02eb8 <get_config>:
60c02eb8:	3c030011 	lui	v1,0x11
60c02ebc:	0000000c 	syscall	# syscall 0x00110000 get_config
60c02ec0:	00000000 	nop

60c02ec4 <mmm_id_cmd>:
60c02ec4:	3c030018 	lui	v1,0x18
60c02ec8:	34630001 	ori	v1,v1,0x1
60c02ecc:	0000000c 	syscall	# syscall 0x00180001 mmm_id_cmd

60c02ed0 <mmm_id_close>:
60c02ed0:	3c030018 	lui	v1,0x18
60c02ed4:	34630002 	ori	v1,v1,0x2
60c02ed8:	0000000c 	syscall	# syscall 0x00180002 mmm_id_close

60c02edc <mmm_id_open>:
60c02edc:	3c030018 	lui	v1,0x18
60c02ee0:	0000000c 	syscall	# syscall 0x00180000 mmm_id_open

60c02ee4 <id_ipp_cmd>:
60c02ee4:	3c03001b 	lui	v1,0x1b
60c02ee8:	34630001 	ori	v1,v1,0x1
60c02eec:	0000000c 	syscall	# syscall 0x001b0001 id_ipp_cmd

60c02ef0 <id_ipp_close>:
60c02ef0:	3c03001b 	lui	v1,0x1b
60c02ef4:	34630002 	ori	v1,v1,0x2
60c02ef8:	0000000c 	syscall	# syscall 0x001b0002 id_ipp_close

60c02efc <id_ipp_open>:
60c02efc:	3c03001b 	lui	v1,0x1b
60c02f00:	0000000c 	syscall	# syscall 0x001b0000 id_ipp_open

60c02f04 <os_sched_lock>:
60c02f04:	3c030001 	lui	v1,0x1
60c02f08:	34630002 	ori	v1,v1,0x2
60c02f0c:	0000000c 	syscall	# syscall 0x00010002 OSSchedLock

60c02f10 <os_sched_unlock>:
60c02f10:	3c030001 	lui	v1,0x1
60c02f14:	34630003 	ori	v1,v1,0x3
60c02f18:	0000000c 	syscall	# syscall 0x00010003 OSSchedUnlock

60c02f1c <printf>:
60c02f1c:	3c030001 	lui	v1,0x1
60c02f20:	34630032 	ori	v1,v1,0x32
60c02f24:	0000000c 	syscall	# syscall 0x00010032 printf

60c02f28 <dlopen>:
60c02f28:	3c030001 	lui	v1,0x1
60c02f2c:	3463006c 	ori	v1,v1,0x6c
60c02f30:	0000000c 	syscall	# syscall 0x0001006c dlopen

60c02f34 <dlclose>:
60c02f34:	3c030001 	lui	v1,0x1
60c02f38:	3463006d 	ori	v1,v1,0x6d
60c02f3c:	0000000c 	syscall	# syscall 0x0001006d dlclose

60c02f40 <sys_mem_allocate>:
60c02f40:	3c030001 	lui	v1,0x1
60c02f44:	34630072 	ori	v1,v1,0x72
60c02f48:	0000000c 	syscall	# syscall 0x00010072 sys_mem_allocate

60c02f4c <sys_mem_free>:
60c02f4c:	3c030001 	lui	v1,0x1
60c02f50:	34630073 	ori	v1,v1,0x73
60c02f54:	0000000c 	syscall	# syscall 0x00010073 sys_mem_free

60c02f58 <os_cpu_store_sr>:
60c02f58:	3c030002 	lui	v1,0x2
60c02f5c:	34630001 	ori	v1,v1,0x1
60c02f60:	0000000c 	syscall	# syscall 0x00020001 os_cpu_store_sr

60c02f64 <os_cpu_save_sr>:
60c02f64:	3c030002 	lui	v1,0x2
60c02f68:	0000000c 	syscall	# syscall 0x00020000 os_cpu_save_sr

60c02f6c <get_ab_timer>:
60c02f6c:	3c030002 	lui	v1,0x2
60c02f70:	3463005c 	ori	v1,v1,0x5c
60c02f74:	0000000c 	syscall	# syscall 0x0002005c get_ab_timer

60c02f78 <__func__.4>:
60c02f78:	7465735f 6675625f 00726566 60c00340     _set_buffer.@..`
60c02f88:	60c00318 60c0019c 60c0019c 60c002f8     ...`...`...`...`
60c02f98:	60c002b4 60c0019c 60c0019c 60c0019c     ...`...`...`...`
60c02fa8:	60c00278 60c00240 60c001b0              x..`@..`...`

60c02fb4 <__func__.8>:
60c02fb4:	65706f5f 68745f6e 00656d65              _open_theme.

60c02fc0 <__func__.7>:
60c02fc0:	696e615f 72705f6d 7365636f 00000073     _anim_process...

60c02fd0 <__func__.5>:
60c02fd0:	6365645f 5f65646f 00006263              _decode_cb..

60c02fdc <__func__.6>:
60c02fdc:	736f705f 72705f74 7365636f 00000073     _post_process...

60c02fec <__func__.0>:
60c02fec:	696e695f 00000074                       _init...

60c02ff4 <__func__.1>:
60c02ff4:	6365645f 65706f5f 0000006e              _dec_open...

60c03000 <__func__.2>:
60c03000:	6572705f 6f72705f 73736563 00000000     _pre_process....

60c03010 <__func__.3>:
60c03010:	6c616d5f 5f636f6c 66667562 00007265     _malloc_buffer..

60c03020 <__func__.0>:
60c03020:	6e69616d 00000000                       main....

60c03028 <__func__.1>:
60c03028:	62696c5f 696e695f 00000074              _lib_init...

60c03034 <__func__.2>:
60c03034:	696e695f 00000074                       _init...

60c0303c <__func__.3>:
60c0303c:	65706f5f 68745f6e 00656d65              _open_theme.

60c03048 <__func__.0>:
60c03048:	6d696e61 6f697461 65725f6e 63735f73     animation_res_sc
60c03058:	00656e65                                ene.

60c0305c <__func__.1>:
60c0305c:	696e695f 00000074                       _init...

60c03064 <__func__.2>:
60c03064:	6961705f 0000746e                       _paint..

60c0306c <__FUNCTION__.1>:
60c0306c:	636f7270 5f737365 72617473 00000074     process_start...

60c0307c <__FUNCTION__.0>:
60c0307c:	74735f5f 00747261 60c026e4 60c02654     __start..&.`T&.`
60c0308c:	60c02654 60c026dc 60c02654 60c02654     T&.`.&.`T&.`T&.`
60c0309c:	60c02654 60c02654 60c02654 60c02654     T&.`T&.`T&.`T&.`
60c030ac:	60c02654 60c026d4 60c02654 60c026cc     T&.`.&.`T&.`.&.`
60c030bc:	60c02654 60c02654 60c02650 60c02c2c     T&.`T&.`P&.`,,.`
60c030cc:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c030dc:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c030ec:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c030fc:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c0310c:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c0311c:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c0312c:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c0313c:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c0314c:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c0315c:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c0316c:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c0317c:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c0318c:	60c02754 60c02754 60c02860 60c02754     T'.`T'.``(.`T'.`
60c0319c:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c031ac:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c031bc:	60c02754 60c02bcc 60c02bc4 60c02754     T'.`.+.`.+.`T'.`
60c031cc:	60c02754 60c02754 60c02754 60c02bc4     T'.`T'.`T'.`.+.`
60c031dc:	60c02754 60c02754 60c02754 60c02754     T'.`T'.`T'.`T'.`
60c031ec:	60c02ba0 60c02b98 60c02b64 60c02754     .+.`.+.`d+.`T'.`
60c031fc:	60c02754 60c02aa8 60c02754 60c02bbc     T'.`.*.`T'.`.+.`
60c0320c:	60c02754 60c02754 60c02864 65776f70     T'.`T'.`d(.`powe
60c0321c:	66666f72 6174735f 6d5f7472 0065646f     roff_start_mode.
60c0322c:	5f666564 65776f70 66666f72 6369705f     def_poweroff_pic
60c0323c:	6469735f 6e6f6c65 616e5f67 0000656d     _sidelong_name..
60c0324c:	5f666564 65776f70 66666f72 6369705f     def_poweroff_pic
60c0325c:	7270755f 74686769 6d616e5f 00000065     _upright_name...
60c0326c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c0327c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c0328c:	62202d2d 65666675 73692072 746f6e20     -- buffer is not
60c0329c:	6f6e6520 20686775 00000a21 6d696e61      enough !...anim
60c032ac:	6f697461 65645f6e 65646f63 63735f72     ation_decoder_sc
60c032bc:	2e656e65 00000063 4f525245 72652852     ene.c...ERROR(er
60c032cc:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
60c032dc:	64252c73 2d73252c 62202d2d 65666675     s,%d,%s--- buffe
60c032ec:	73692072 4c554e20 00000a4c 252f7325     r is NULL...%s/%
60c032fc:	00000073 4f525245 72652852 3d6f6e72     s...ERROR(errno=
60c0330c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
60c0331c:	2d73252c 6c202d2d 5f64616f 6e656373     ,%s--- load_scen
60c0332c:	61662065 0a0a6c69 0000000a 4f525245     e fail......ERRO
60c0333c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c0334c:	252d6425 64252c73 2d73252c 64202d2d     %d-%s,%d,%s--- d
60c0335c:	646f6365 6c612065 206d7562 6c696166     ecode album fail
60c0336c:	0a216465 00000000 4f525245 72652852     ed!.....ERROR(er
60c0337c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
60c0338c:	64252c73 2d73252c 0a202d2d 00000000     s,%d,%s--- .....
60c0339c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c033ac:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c033bc:	7a202d2d 206d6f6f 6c696166 000a6465     -- zoom failed..
60c033cc:	6d62696c 64696d6d 006f732e 2e707069     libmmmid.so.ipp.
60c033dc:	00006f73 4f525245 72652852 3d6f6e72     so..ERROR(errno=
60c033ec:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
60c033fc:	2d73252c 6c202d2d 5f64616f 6c797473     ,%s--- load_styl
60c0340c:	61662065 0a0a6c69 0000000a 4f525245     e fail......ERRO
60c0341c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c0342c:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
60c0343c:	206e6570 20707069 21727265 00000a0a     pen ipp err!....
60c0344c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c0345c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c0346c:	73202d2d 63207465 626c6c61 206b6361     -- set callback 
60c0347c:	6c696166 0a216465 00000000 4f525245     failed!.....ERRO
60c0348c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c0349c:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
60c034ac:	206e6570 65646f63 72652063 0a0a2172     pen codec err!..
60c034bc:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
60c034cc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
60c034dc:	2d73252c 6f202d2d 206e6570 20707069     ,%s--- open ipp 
60c034ec:	2062696c 21727265 00000a0a 4f525245     lib err!....ERRO
60c034fc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c0350c:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
60c0351c:	206e6570 206d6d6d 21727265 00000a0a     pen mmm err!....
60c0352c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c0353c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c0354c:	67202d2d 645f6975 65675f63 61662074     -- gui_dc_get fa
60c0355c:	0a0a6c69 0000000a 4f525245 72652852     il......ERROR(er
60c0356c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
60c0357c:	64252c73 2d73252c 73202d2d 66207465     s,%d,%s--- set f
60c0358c:	20656c69 6c696166 0a216465 00000000     ile failed!.....
60c0359c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c035ac:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c035bc:	67202d2d 775f6975 72635f6d 65746165     -- gui_wm_create
60c035cc:	6e69775f 20776f64 6c696166 0a0a6465     _window failed..
60c035dc:	0000000a 00666967 4f525245 72652852     ....gif.ERROR(er
60c035ec:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
60c035fc:	64252c73 2d73252c 67202d2d 69207465     s,%d,%s--- get i
60c0360c:	206f666e 6c696166 000a6465 4f525245     nfo failed..ERRO
60c0361c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c0362c:	252d6425 64252c73 2d73252c 73202d2d     %d-%s,%d,%s--- s
60c0363c:	6d5f7379 615f6d65 636f6c6c 20657461     ys_mem_allocate 
60c0364c:	6c696166 21206465 0000000a 2e697567     failed !....gui.
60c0365c:	00006f73 746e6d2f 7369642f 6c2f616b     so../mnt/diska/l
60c0366c:	732f6269 656c7974 006f732e 6f637061     ib/style.so.apco
60c0367c:	6769666e 006f732e 746e6d2f 7369642f     nfig.so./mnt/dis
60c0368c:	6c2f616b 612f6269 696c7070 6f732e62     ka/lib/applib.so
60c0369c:	00000000 746e6d2f 7369642f 6c2f616b     ..../mnt/diska/l
60c036ac:	632f6269 6f6d6d6f 2f69756e 6d6d6f63     ib/commonui/comm
60c036bc:	69756e6f 006f732e 252f7325 74732e73     onui.so.%s/%s.st
60c036cc:	00000079 6d696e61 66666f5f 00000000     y...anim_off....
60c036dc:	6d696e61 6f697461 6f705f6e 6f726577     animation_powero
60c036ec:	6d5f6666 2e6e6961 00000063 4f525245     ff_main.c...ERRO
60c036fc:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c0370c:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
60c0371c:	206e6570 6e65706f 7974735f 665f656c     pen open_style_f
60c0372c:	20656c69 21727265 000a0a20 4f525245     ile err! ...ERRO
60c0373c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c0374c:	252d6425 64252c73 2d73252c 70202d2d     %d-%s,%d,%s--- p
60c0375c:	7265776f 2066666f 74696e69 72726520     oweroff init err
60c0376c:	0a21726f 0000000a 4f525245 72652852     or!.....ERROR(er
60c0377c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
60c0378c:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
60c0379c:	6c797473 6f732e65 72726520 0a0a2021     style.so err! ..
60c037ac:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
60c037bc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
60c037cc:	2d73252c 6f202d2d 206e6570 2e697567     ,%s--- open gui.
60c037dc:	65206f73 20217272 00000a0a 4f525245     so err! ....ERRO
60c037ec:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c037fc:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
60c0380c:	206e6570 6f637061 6769666e 206f732e     pen apconfig.so 
60c0381c:	21727265 000a0a20 4f525245 72652852     err! ...ERROR(er
60c0382c:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
60c0383c:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
60c0384c:	6c707061 732e6269 7265206f 0a202172     applib.so err! .
60c0385c:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
60c0386c:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
60c0387c:	2d73252c 6f202d2d 206e6570 6d6d6f63     ,%s--- open comm
60c0388c:	69756e6f 206f732e 21727265 000a0a20     onui.so err! ...
60c0389c:	252f7325 65722e73 00000073 6d696e61     %s/%s.res...anim
60c038ac:	6f697461 65725f6e 63735f73 2e656e65     ation_res_scene.
60c038bc:	00000063 4f525245 72652852 3d6f6e72     c...ERROR(errno=
60c038cc:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
60c038dc:	2d73252c 72202d2d 6c5f7365 5f64616f     ,%s--- res_load_
60c038ec:	6c797473 61662065 0a0a6c69 0000000a     style fail......
60c038fc:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c0390c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c0391c:	73202d2d 656e6563 696e6920 72652074     -- scene init er
60c0392c:	21726f72 00000a0a 7665642f 0062662f     ror!..../dev/fb.
60c0393c:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
60c0394c:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
60c0395c:	6f202d2d 206e6570 69766564 66206563     -- open device f
60c0396c:	61662062 64656c69 000a0a21 4f525245     b failed!...ERRO
60c0397c:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
60c0398c:	252d6425 64252c73 2d73252c 69202d2d     %d-%s,%d,%s--- i
60c0399c:	6c74636f 76656420 20656369 66206266     octl device fb f
60c039ac:	656c6961 72202164 253d7465 000a0a64     ailed! ret=%d...
60c039bc:	6362696c 2e73665f 00006f73 6362696c     libc_fs.so..libc
60c039cc:	2e73665f 6f206f73 206e6570 6f727265     _fs.so open erro
60c039dc:	00000a72 6f727265 25202172 64252c73     r...error! %s,%d
60c039ec:	b7dece3a b5d2d5a8 697028bd 253d3d64     :........(pid==%
60c039fc:	c4b52964 ccb3f8bd b9b9e1bd 000ae5cc     d)..............
60c03a0c:	6f727265 25202172 64252c73 b3f8bd3a     error! %s,%d:...
60c03a1c:	bdb4b4cc b0a7caa8 727265dc 253d6f6e     .........errno=%
60c03a2c:	00000a64 6f727265 25202172 64252c73     d...error! %s,%d
60c03a3c:	b4d1d23a cfbdb5ef d6b3cdb5 b5d6b3a7     :...............
60c03a4c:	b4eed7c4 b3f8bdf3 0afdcacc 00000000     ................
60c03a5c:	33323130 37363534 62613938 66656463     0123456789abcdef
60c03a6c:	6a696867 6e6d6c6b 7271706f 76757473     ghijklmnopqrstuv
60c03a7c:	7a797877 00000000 33323130 37363534     wxyz....01234567
60c03a8c:	42413938 46454443 4a494847 4e4d4c4b     89ABCDEFGHIJKLMN
60c03a9c:	5251504f 56555453 5a595857 00000000     OPQRSTUVWXYZ....
60c03aac:	4c554e3c                                 <NULL>.

Disassembly of section .fini:

60c03ab4 <_fini>:
60c03ab4:	27bdffe0 	addiu	sp,sp,-32
60c03ab8:	afbf0014 	sw	ra,20(sp)
60c03abc:	0c300748 	jal	60c01d20 <__do_global_dtors_aux>
60c03ac0:	00000000 	nop
60c03ac4:	8fbf0014 	lw	ra,20(sp)
60c03ac8:	27bd0020 	addiu	sp,sp,32
60c03acc:	03e00008 	jr	ra
60c03ad0:	00000000 	nop
