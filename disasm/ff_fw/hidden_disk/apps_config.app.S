# apps_config.app
# sha256 17c4664474a8bba2a9c70747727f7f18a3c28ba52b197f46775a39025216b181
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0x69c04da4
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  69c00000  69c00000  00000080  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         000067fd  69c00020  69c00020  000000a0  2**5
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  69c06820  69c06820  000068a0  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        00000008  69c07000  69c07000  000068c0  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  69c07008  69c07008  000068c8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         00001d08  69c07014  69c07014  000068d4  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .bss          00000058  69c08d1c  69c08d1c  000085dc  2**2
#                   ALLOC
#   7 .reginfo      00000018  00000000  00000000  000085dc  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   8 .pdr          00000fe0  00000000  00000000  000085f4  2**2
#                   CONTENTS, READONLY
#   9 .mdebug.abi32 00000000  00000000  00000000  000095d4  2**0
#                   CONTENTS, READONLY
#  10 .debug_abbrev 000009bf  00000000  00000000  000095d4  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_info   00002403  00000000  00000000  00009f93  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_line   00000d02  00000000  00000000  0000c396  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_frame  00000374  00000000  00000000  0000d098  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_pubnames 00000414  00000000  00000000  0000d40c  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_aranges 000001b0  00000000  00000000  0000d820  2**3
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .debug_str    00001c72  00000000  00000000  0000d9d0  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  17 .comment      00000285  00000000  00000000  0000f642  2**0
#                   CONTENTS, READONLY
#  18 .debug_ranges 000000c8  00000000  00000000  0000f8c7  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS



Disassembly of section .init:

69c00000 <_init>:
69c00000:	27bdffe0 	addiu	sp,sp,-32
69c00004:	afbf0014 	sw	ra,20(sp)
69c00008:	0e7013ea 	jal	69c04fa8 <__do_global_ctors_aux>
69c0000c:	00000000 	nop
69c00010:	8fbf0014 	lw	ra,20(sp)
69c00014:	27bd0020 	addiu	sp,sp,32
69c00018:	03e00008 	jr	ra
69c0001c:	00000000 	nop

Disassembly of section .text:

69c00020 <get_sys_configs>:
69c00020:	27bdffe0 	addiu	sp,sp,-32
69c00024:	3c0469c0 	lui	a0,0x69c0
69c00028:	24845b68 	addiu	a0,a0,23400
69c0002c:	27a50010 	addiu	a1,sp,16
69c00030:	24060004 	li	a2,4
69c00034:	afbf001c 	sw	ra,28(sp)
69c00038:	afb00018 	sw	s0,24(sp)
69c0003c:	0e7015e8 	jal	69c057a0 <get_config>
69c00040:	afa00010 	sw	zero,16(sp)
69c00044:	2403ffff 	li	v1,-1
69c00048:	10430004 	beq	v0,v1,69c0005c <get_sys_configs+0x3c>
69c0004c:	8fa30010 	lw	v1,16(sp)
69c00050:	24020001 	li	v0,1
69c00054:	10620055 	beq	v1,v0,69c001ac <get_sys_configs+0x18c>
69c00058:	3c0569c1 	lui	a1,0x69c1
69c0005c:	3c0769c0 	lui	a3,0x69c0
69c00060:	24060004 	li	a2,4
69c00064:	24e45b78 	addiu	a0,a3,23416
69c00068:	0e7015e8 	jal	69c057a0 <get_config>
69c0006c:	27a50010 	addiu	a1,sp,16
69c00070:	2406ffff 	li	a2,-1
69c00074:	10460004 	beq	v0,a2,69c00088 <get_sys_configs+0x68>
69c00078:	8fa30010 	lw	v1,16(sp)
69c0007c:	24080001 	li	t0,1
69c00080:	1068004c 	beq	v1,t0,69c001b4 <get_sys_configs+0x194>
69c00084:	3c0969c1 	lui	t1,0x69c1
69c00088:	3c0b69c0 	lui	t3,0x69c0
69c0008c:	25645b88 	addiu	a0,t3,23432
69c00090:	27a50010 	addiu	a1,sp,16
69c00094:	0e7015e8 	jal	69c057a0 <get_config>
69c00098:	24060004 	li	a2,4
69c0009c:	240affff 	li	t2,-1
69c000a0:	104a0004 	beq	v0,t2,69c000b4 <get_sys_configs+0x94>
69c000a4:	8fa30010 	lw	v1,16(sp)
69c000a8:	240c0001 	li	t4,1
69c000ac:	106c0043 	beq	v1,t4,69c001bc <get_sys_configs+0x19c>
69c000b0:	3c0d69c1 	lui	t5,0x69c1
69c000b4:	3c0f69c0 	lui	t7,0x69c0
69c000b8:	25e45b98 	addiu	a0,t7,23448
69c000bc:	27a50010 	addiu	a1,sp,16
69c000c0:	0e7015e8 	jal	69c057a0 <get_config>
69c000c4:	24060004 	li	a2,4
69c000c8:	240effff 	li	t6,-1
69c000cc:	104e0004 	beq	v0,t6,69c000e0 <get_sys_configs+0xc0>
69c000d0:	8fa30010 	lw	v1,16(sp)
69c000d4:	24100001 	li	s0,1
69c000d8:	1070003a 	beq	v1,s0,69c001c4 <get_sys_configs+0x1a4>
69c000dc:	3c1869c1 	lui	t8,0x69c1
69c000e0:	3c1f69c0 	lui	ra,0x69c0
69c000e4:	27e45ba8 	addiu	a0,ra,23464
69c000e8:	27a50010 	addiu	a1,sp,16
69c000ec:	0e7015e8 	jal	69c057a0 <get_config>
69c000f0:	24060004 	li	a2,4
69c000f4:	2419ffff 	li	t9,-1
69c000f8:	10590004 	beq	v0,t9,69c0010c <get_sys_configs+0xec>
69c000fc:	8fa30010 	lw	v1,16(sp)
69c00100:	24040001 	li	a0,1
69c00104:	10640016 	beq	v1,a0,69c00160 <get_sys_configs+0x140>
69c00108:	3c0269c1 	lui	v0,0x69c1
69c0010c:	3c0269c1 	lui	v0,0x69c1
69c00110:	ac408d1c 	sw	zero,-29412(v0)
69c00114:	8c508d1c 	lw	s0,-29412(v0)
69c00118:	24030001 	li	v1,1
69c0011c:	12030016 	beq	s0,v1,69c00178 <get_sys_configs+0x158>
69c00120:	3c0269c0 	lui	v0,0x69c0
69c00124:	3c0b69c0 	lui	t3,0x69c0
69c00128:	25645bd4 	addiu	a0,t3,23508
69c0012c:	27a50010 	addiu	a1,sp,16
69c00130:	0e7015e8 	jal	69c057a0 <get_config>
69c00134:	24060004 	li	a2,4
69c00138:	240affff 	li	t2,-1
69c0013c:	104a0004 	beq	v0,t2,69c00150 <get_sys_configs+0x130>
69c00140:	8fad0010 	lw	t5,16(sp)
69c00144:	240c0001 	li	t4,1
69c00148:	11ac0020 	beq	t5,t4,69c001cc <get_sys_configs+0x1ac>
69c0014c:	00000000 	nop
69c00150:	8fbf001c 	lw	ra,28(sp)
69c00154:	8fb00018 	lw	s0,24(sp)
69c00158:	03e00008 	jr	ra
69c0015c:	27bd0020 	addiu	sp,sp,32
69c00160:	ac438d1c 	sw	v1,-29412(v0)
69c00164:	8c508d1c 	lw	s0,-29412(v0)
69c00168:	24030001 	li	v1,1
69c0016c:	1603ffee 	bne	s0,v1,69c00128 <get_sys_configs+0x108>
69c00170:	3c0b69c0 	lui	t3,0x69c0
69c00174:	3c0269c0 	lui	v0,0x69c0
69c00178:	27a50010 	addiu	a1,sp,16
69c0017c:	24445bc0 	addiu	a0,v0,23488
69c00180:	0e7015e8 	jal	69c057a0 <get_config>
69c00184:	24060004 	li	a2,4
69c00188:	2405ffff 	li	a1,-1
69c0018c:	10450003 	beq	v0,a1,69c0019c <get_sys_configs+0x17c>
69c00190:	8fa60010 	lw	a2,16(sp)
69c00194:	10d00013 	beq	a2,s0,69c001e4 <get_sys_configs+0x1c4>
69c00198:	3c0769c1 	lui	a3,0x69c1
69c0019c:	24090001 	li	t1,1
69c001a0:	3c0869c1 	lui	t0,0x69c1
69c001a4:	1000ffdf 	b	69c00124 <get_sys_configs+0x104>
69c001a8:	ad098d20 	sw	t1,-29408(t0)
69c001ac:	1000ffab 	b	69c0005c <get_sys_configs+0x3c>
69c001b0:	aca38d30 	sw	v1,-29392(a1)
69c001b4:	1000ffb4 	b	69c00088 <get_sys_configs+0x68>
69c001b8:	ad238d2c 	sw	v1,-29396(t1)
69c001bc:	1000ffbd 	b	69c000b4 <get_sys_configs+0x94>
69c001c0:	ada38d28 	sw	v1,-29400(t5)
69c001c4:	1000ffc6 	b	69c000e0 <get_sys_configs+0xc0>
69c001c8:	af038d24 	sw	v1,-29404(t8)
69c001cc:	0e700298 	jal	69c00a60 <mount_flash_disk>
69c001d0:	00000000 	nop
69c001d4:	8fbf001c 	lw	ra,28(sp)
69c001d8:	8fb00018 	lw	s0,24(sp)
69c001dc:	03e00008 	jr	ra
69c001e0:	27bd0020 	addiu	sp,sp,32
69c001e4:	1000ffcf 	b	69c00124 <get_sys_configs+0x104>
69c001e8:	ace08d20 	sw	zero,-29408(a3)

69c001ec <store_system_setting>:
69c001ec:	27bdffe0 	addiu	sp,sp,-32
69c001f0:	afbf0018 	sw	ra,24(sp)
69c001f4:	0e700902 	jal	69c02408 <sys_get_default_displayer>
69c001f8:	27a40010 	addiu	a0,sp,16
69c001fc:	8fa30010 	lw	v1,16(sp)
69c00200:	24020001 	li	v0,1
69c00204:	10620002 	beq	v1,v0,69c00210 <store_system_setting+0x24>
69c00208:	24040001 	li	a0,1
69c0020c:	24040002 	li	a0,2
69c00210:	0e7008ff 	jal	69c023fc <sys_save_displayer_config>
69c00214:	00000000 	nop
69c00218:	0e7008f0 	jal	69c023c0 <sys_set_main_disk>
69c0021c:	00002021 	move	a0,zero
69c00220:	8fbf0018 	lw	ra,24(sp)
69c00224:	03e00008 	jr	ra
69c00228:	27bd0020 	addiu	sp,sp,32

69c0022c <restore_system_setting>:
69c0022c:	27bdfed0 	addiu	sp,sp,-304
69c00230:	00002021 	move	a0,zero
69c00234:	afbf0128 	sw	ra,296(sp)
69c00238:	afb10124 	sw	s1,292(sp)
69c0023c:	0e7008fc 	jal	69c023f0 <sys_load_displayer_config>
69c00240:	afb00120 	sw	s0,288(sp)
69c00244:	0e700902 	jal	69c02408 <sys_get_default_displayer>
69c00248:	27a40110 	addiu	a0,sp,272
69c0024c:	8fa30110 	lw	v1,272(sp)
69c00250:	27b10118 	addiu	s1,sp,280
69c00254:	38620001 	xori	v0,v1,0x1
69c00258:	02202021 	move	a0,s1
69c0025c:	14400006 	bnez	v0,69c00278 <restore_system_setting+0x4c>
69c00260:	0002802b 	sltu	s0,zero,v0
69c00264:	8fbf0128 	lw	ra,296(sp)
69c00268:	8fb10124 	lw	s1,292(sp)
69c0026c:	8fb00120 	lw	s0,288(sp)
69c00270:	03e00008 	jr	ra
69c00274:	27bd0130 	addiu	sp,sp,304
69c00278:	0e700908 	jal	69c02420 <sys_detect_displayer>
69c0027c:	00000000 	nop
69c00280:	8fa30118 	lw	v1,280(sp)
69c00284:	38650001 	xori	a1,v1,0x1
69c00288:	0005202b 	sltu	a0,zero,a1
69c0028c:	1490fff6 	bne	a0,s0,69c00268 <restore_system_setting+0x3c>
69c00290:	8fbf0128 	lw	ra,296(sp)
69c00294:	8fa60110 	lw	a2,272(sp)
69c00298:	02202021 	move	a0,s1
69c0029c:	1066fff2 	beq	v1,a2,69c00268 <restore_system_setting+0x3c>
69c002a0:	27a50010 	addiu	a1,sp,16
69c002a4:	0e700905 	jal	69c02414 <sys_displayer_to_string>
69c002a8:	00000000 	nop
69c002ac:	3c0769c0 	lui	a3,0x69c0
69c002b0:	24e45be4 	addiu	a0,a3,23524
69c002b4:	27a50010 	addiu	a1,sp,16
69c002b8:	0e7015e4 	jal	69c05790 <set_config>
69c002bc:	24060100 	li	a2,256
69c002c0:	1000ffe9 	b	69c00268 <restore_system_setting+0x3c>
69c002c4:	8fbf0128 	lw	ra,296(sp)

69c002c8 <set_config_upgrade_flag>:
69c002c8:	27bdffe0 	addiu	sp,sp,-32
69c002cc:	3c0469c0 	lui	a0,0x69c0
69c002d0:	27a50010 	addiu	a1,sp,16
69c002d4:	24845b68 	addiu	a0,a0,23400
69c002d8:	24060004 	li	a2,4
69c002dc:	afbf0018 	sw	ra,24(sp)
69c002e0:	0e7015e4 	jal	69c05790 <set_config>
69c002e4:	afa00010 	sw	zero,16(sp)
69c002e8:	8fbf0018 	lw	ra,24(sp)
69c002ec:	03e00008 	jr	ra
69c002f0:	27bd0020 	addiu	sp,sp,32

69c002f4 <writeback_config>:
69c002f4:	27bdffe0 	addiu	sp,sp,-32
69c002f8:	afbf001c 	sw	ra,28(sp)
69c002fc:	0e7015eb 	jal	69c057ac <sync_config>
69c00300:	afb00018 	sw	s0,24(sp)
69c00304:	0440001c 	bltz	v0,69c00378 <writeback_config+0x84>
69c00308:	00000000 	nop
69c0030c:	0e7015ef 	jal	69c057bc <nandflash_update>
69c00310:	00000000 	nop
69c00314:	04400004 	bltz	v0,69c00328 <writeback_config+0x34>
69c00318:	8fbf001c 	lw	ra,28(sp)
69c0031c:	8fb00018 	lw	s0,24(sp)
69c00320:	03e00008 	jr	ra
69c00324:	27bd0020 	addiu	sp,sp,32
69c00328:	0e701410 	jal	69c05040 <__errno>
69c0032c:	00000000 	nop
69c00330:	0e701407 	jal	69c0501c <getpid>
69c00334:	00408021 	move	s0,v0
69c00338:	8e050000 	lw	a1,0(s0)
69c0033c:	3c0669c0 	lui	a2,0x69c0
69c00340:	3c0c69c0 	lui	t4,0x69c0
69c00344:	3c0a69c0 	lui	t2,0x69c0
69c00348:	24c45bec 	addiu	a0,a2,23532
69c0034c:	240b00b4 	li	t3,180
69c00350:	25495900 	addiu	t1,t2,22784
69c00354:	00403021 	move	a2,v0
69c00358:	25875c34 	addiu	a3,t4,23604
69c0035c:	afab0010 	sw	t3,16(sp)
69c00360:	0e7015f9 	jal	69c057e4 <printf>
69c00364:	afa90014 	sw	t1,20(sp)
69c00368:	8fbf001c 	lw	ra,28(sp)
69c0036c:	8fb00018 	lw	s0,24(sp)
69c00370:	03e00008 	jr	ra
69c00374:	27bd0020 	addiu	sp,sp,32
69c00378:	0e701410 	jal	69c05040 <__errno>
69c0037c:	00000000 	nop
69c00380:	0e701407 	jal	69c0501c <getpid>
69c00384:	00408021 	move	s0,v0
69c00388:	8e050000 	lw	a1,0(s0)
69c0038c:	3c0369c0 	lui	v1,0x69c0
69c00390:	3c0469c0 	lui	a0,0x69c0
69c00394:	3c0769c0 	lui	a3,0x69c0
69c00398:	00403021 	move	a2,v0
69c0039c:	240800af 	li	t0,175
69c003a0:	24625900 	addiu	v0,v1,22784
69c003a4:	24845c44 	addiu	a0,a0,23620
69c003a8:	24e75c34 	addiu	a3,a3,23604
69c003ac:	afa80010 	sw	t0,16(sp)
69c003b0:	0e7015f9 	jal	69c057e4 <printf>
69c003b4:	afa20014 	sw	v0,20(sp)
69c003b8:	1000ffd4 	b	69c0030c <writeback_config+0x18>
69c003bc:	00000000 	nop

69c003c0 <config_lcd_shutoff>:
69c003c0:	27bdffd0 	addiu	sp,sp,-48
69c003c4:	3c0269c0 	lui	v0,0x69c0
69c003c8:	afb20028 	sw	s2,40(sp)
69c003cc:	24525c88 	addiu	s2,v0,23688
69c003d0:	02402021 	move	a0,s2
69c003d4:	24050002 	li	a1,2
69c003d8:	afb10024 	sw	s1,36(sp)
69c003dc:	afbf002c 	sw	ra,44(sp)
69c003e0:	0e701449 	jal	69c05124 <open>
69c003e4:	afb00020 	sw	s0,32(sp)
69c003e8:	00408821 	move	s1,v0
69c003ec:	00402021 	move	a0,v0
69c003f0:	24055300 	li	a1,21248
69c003f4:	04400027 	bltz	v0,69c00494 <config_lcd_shutoff+0xd4>
69c003f8:	00003021 	move	a2,zero
69c003fc:	0e701446 	jal	69c05118 <ioctl>
69c00400:	00000000 	nop
69c00404:	1440000a 	bnez	v0,69c00430 <config_lcd_shutoff+0x70>
69c00408:	02202021 	move	a0,s1
69c0040c:	0e701440 	jal	69c05100 <close>
69c00410:	00000000 	nop
69c00414:	8fbf002c 	lw	ra,44(sp)
69c00418:	8fb20028 	lw	s2,40(sp)
69c0041c:	8fb10024 	lw	s1,36(sp)
69c00420:	8fb00020 	lw	s0,32(sp)
69c00424:	24020001 	li	v0,1
69c00428:	03e00008 	jr	ra
69c0042c:	27bd0030 	addiu	sp,sp,48
69c00430:	0e701410 	jal	69c05040 <__errno>
69c00434:	00000000 	nop
69c00438:	0e701407 	jal	69c0501c <getpid>
69c0043c:	00409021 	move	s2,v0
69c00440:	8e450000 	lw	a1,0(s2)
69c00444:	3c0d69c0 	lui	t5,0x69c0
69c00448:	3c0b69c0 	lui	t3,0x69c0
69c0044c:	3c0669c0 	lui	a2,0x69c0
69c00450:	24c45ca4 	addiu	a0,a2,23716
69c00454:	240c0084 	li	t4,132
69c00458:	256a5914 	addiu	t2,t3,22804
69c0045c:	00403021 	move	a2,v0
69c00460:	25a75c90 	addiu	a3,t5,23696
69c00464:	afac0010 	sw	t4,16(sp)
69c00468:	0e7015f9 	jal	69c057e4 <printf>
69c0046c:	afaa0014 	sw	t2,20(sp)
69c00470:	0e701440 	jal	69c05100 <close>
69c00474:	02202021 	move	a0,s1
69c00478:	00001021 	move	v0,zero
69c0047c:	8fbf002c 	lw	ra,44(sp)
69c00480:	8fb20028 	lw	s2,40(sp)
69c00484:	8fb10024 	lw	s1,36(sp)
69c00488:	8fb00020 	lw	s0,32(sp)
69c0048c:	03e00008 	jr	ra
69c00490:	27bd0030 	addiu	sp,sp,48
69c00494:	0e701410 	jal	69c05040 <__errno>
69c00498:	00000000 	nop
69c0049c:	0e701407 	jal	69c0501c <getpid>
69c004a0:	00408021 	move	s0,v0
69c004a4:	8e050000 	lw	a1,0(s0)
69c004a8:	3c0869c0 	lui	t0,0x69c0
69c004ac:	3c0469c0 	lui	a0,0x69c0
69c004b0:	3c0769c0 	lui	a3,0x69c0
69c004b4:	2409007e 	li	t1,126
69c004b8:	25035914 	addiu	v1,t0,22804
69c004bc:	24845ce4 	addiu	a0,a0,23780
69c004c0:	00403021 	move	a2,v0
69c004c4:	24e75c90 	addiu	a3,a3,23696
69c004c8:	afa90010 	sw	t1,16(sp)
69c004cc:	afa30014 	sw	v1,20(sp)
69c004d0:	0e7015f9 	jal	69c057e4 <printf>
69c004d4:	afb20018 	sw	s2,24(sp)
69c004d8:	1000ffe8 	b	69c0047c <config_lcd_shutoff+0xbc>
69c004dc:	00001021 	move	v0,zero

69c004e0 <config_pm_shutoff>:
69c004e0:	3c0469c0 	lui	a0,0x69c0
69c004e4:	27bdffc8 	addiu	sp,sp,-56
69c004e8:	24845d18 	addiu	a0,a0,23832
69c004ec:	24050002 	li	a1,2
69c004f0:	00003021 	move	a2,zero
69c004f4:	afb40030 	sw	s4,48(sp)
69c004f8:	afb20028 	sw	s2,40(sp)
69c004fc:	afbf0034 	sw	ra,52(sp)
69c00500:	afb3002c 	sw	s3,44(sp)
69c00504:	afb10024 	sw	s1,36(sp)
69c00508:	afb00020 	sw	s0,32(sp)
69c0050c:	0e701449 	jal	69c05124 <open>
69c00510:	afa00018 	sw	zero,24(sp)
69c00514:	00409021 	move	s2,v0
69c00518:	0440003f 	bltz	v0,69c00618 <config_pm_shutoff+0x138>
69c0051c:	2414000a 	li	s4,10
69c00520:	3c0569c0 	lui	a1,0x69c0
69c00524:	24a45d20 	addiu	a0,a1,23840
69c00528:	00003021 	move	a2,zero
69c0052c:	0e701449 	jal	69c05124 <open>
69c00530:	24050002 	li	a1,2
69c00534:	00408021 	move	s0,v0
69c00538:	27b30018 	addiu	s3,sp,24
69c0053c:	04400050 	bltz	v0,69c00680 <config_pm_shutoff+0x1a0>
69c00540:	24110001 	li	s1,1
69c00544:	00402021 	move	a0,v0
69c00548:	24054800 	li	a1,18432
69c0054c:	0e701446 	jal	69c05118 <ioctl>
69c00550:	02603021 	move	a2,s3
69c00554:	04400048 	bltz	v0,69c00678 <config_pm_shutoff+0x198>
69c00558:	8fae0018 	lw	t6,24(sp)
69c0055c:	11c0005b 	beqz	t6,69c006cc <config_pm_shutoff+0x1ec>
69c00560:	02603021 	move	a2,s3
69c00564:	02002021 	move	a0,s0
69c00568:	0e701440 	jal	69c05100 <close>
69c0056c:	3c1369c0 	lui	s3,0x69c0
69c00570:	02201821 	move	v1,s1
69c00574:	26715c90 	addiu	s1,s3,23696
69c00578:	24180001 	li	t8,1
69c0057c:	10780022 	beq	v1,t8,69c00608 <config_pm_shutoff+0x128>
69c00580:	8fb90018 	lw	t9,24(sp)
69c00584:	2414000b 	li	s4,11
69c00588:	3c0369c0 	lui	v1,0x69c0
69c0058c:	0e7015f9 	jal	69c057e4 <printf>
69c00590:	24645d30 	addiu	a0,v1,23856
69c00594:	02402021 	move	a0,s2
69c00598:	02803021 	move	a2,s4
69c0059c:	0e701446 	jal	69c05118 <ioctl>
69c005a0:	24050008 	li	a1,8
69c005a4:	0e701410 	jal	69c05040 <__errno>
69c005a8:	00000000 	nop
69c005ac:	0e701407 	jal	69c0501c <getpid>
69c005b0:	00408021 	move	s0,v0
69c005b4:	8e050000 	lw	a1,0(s0)
69c005b8:	3c1f69c0 	lui	ra,0x69c0
69c005bc:	3c0469c0 	lui	a0,0x69c0
69c005c0:	27f45928 	addiu	s4,ra,22824
69c005c4:	00403021 	move	a2,v0
69c005c8:	02203821 	move	a3,s1
69c005cc:	24845d4c 	addiu	a0,a0,23884
69c005d0:	240200e6 	li	v0,230
69c005d4:	afb40014 	sw	s4,20(sp)
69c005d8:	0e7015f9 	jal	69c057e4 <printf>
69c005dc:	afa20010 	sw	v0,16(sp)
69c005e0:	0e701440 	jal	69c05100 <close>
69c005e4:	02402021 	move	a0,s2
69c005e8:	8fbf0034 	lw	ra,52(sp)
69c005ec:	8fb40030 	lw	s4,48(sp)
69c005f0:	8fb3002c 	lw	s3,44(sp)
69c005f4:	8fb20028 	lw	s2,40(sp)
69c005f8:	8fb10024 	lw	s1,36(sp)
69c005fc:	8fb00020 	lw	s0,32(sp)
69c00600:	03e00008 	jr	ra
69c00604:	27bd0038 	addiu	sp,sp,56
69c00608:	1720ffe0 	bnez	t9,69c0058c <config_pm_shutoff+0xac>
69c0060c:	3c0369c0 	lui	v1,0x69c0
69c00610:	1000ffde 	b	69c0058c <config_pm_shutoff+0xac>
69c00614:	2414000b 	li	s4,11
69c00618:	0e701410 	jal	69c05040 <__errno>
69c0061c:	00000000 	nop
69c00620:	0e701407 	jal	69c0501c <getpid>
69c00624:	00408021 	move	s0,v0
69c00628:	8e050000 	lw	a1,0(s0)
69c0062c:	3c0669c0 	lui	a2,0x69c0
69c00630:	3c0369c0 	lui	v1,0x69c0
69c00634:	3c0769c0 	lui	a3,0x69c0
69c00638:	24c45da8 	addiu	a0,a2,23976
69c0063c:	240800d2 	li	t0,210
69c00640:	00403021 	move	a2,v0
69c00644:	24e75c90 	addiu	a3,a3,23696
69c00648:	24625928 	addiu	v0,v1,22824
69c0064c:	afa80010 	sw	t0,16(sp)
69c00650:	0e7015f9 	jal	69c057e4 <printf>
69c00654:	afa20014 	sw	v0,20(sp)
69c00658:	8fbf0034 	lw	ra,52(sp)
69c0065c:	8fb40030 	lw	s4,48(sp)
69c00660:	8fb3002c 	lw	s3,44(sp)
69c00664:	8fb20028 	lw	s2,40(sp)
69c00668:	8fb10024 	lw	s1,36(sp)
69c0066c:	8fb00020 	lw	s0,32(sp)
69c00670:	03e00008 	jr	ra
69c00674:	27bd0038 	addiu	sp,sp,56
69c00678:	1000ffba 	b	69c00564 <config_pm_shutoff+0x84>
69c0067c:	00008821 	move	s1,zero
69c00680:	0e701410 	jal	69c05040 <__errno>
69c00684:	00000000 	nop
69c00688:	0e701407 	jal	69c0501c <getpid>
69c0068c:	00408821 	move	s1,v0
69c00690:	3c0d69c0 	lui	t5,0x69c0
69c00694:	8e250000 	lw	a1,0(s1)
69c00698:	3c0c69c0 	lui	t4,0x69c0
69c0069c:	25b15c90 	addiu	s1,t5,23696
69c006a0:	3c0a69c0 	lui	t2,0x69c0
69c006a4:	240b009e 	li	t3,158
69c006a8:	2549593c 	addiu	t1,t2,22844
69c006ac:	25845de4 	addiu	a0,t4,24036
69c006b0:	00403021 	move	a2,v0
69c006b4:	02203821 	move	a3,s1
69c006b8:	afab0010 	sw	t3,16(sp)
69c006bc:	0e7015f9 	jal	69c057e4 <printf>
69c006c0:	afa90014 	sw	t1,20(sp)
69c006c4:	1000ffac 	b	69c00578 <config_pm_shutoff+0x98>
69c006c8:	00001821 	move	v1,zero
69c006cc:	02002021 	move	a0,s0
69c006d0:	0e701446 	jal	69c05118 <ioctl>
69c006d4:	24054807 	li	a1,18439
69c006d8:	284f0000 	slti	t7,v0,0
69c006dc:	1000ffa1 	b	69c00564 <config_pm_shutoff+0x84>
69c006e0:	2df10001 	sltiu	s1,t7,1

69c006e4 <config_fb_open>:
69c006e4:	27bdffd0 	addiu	sp,sp,-48
69c006e8:	3c0269c0 	lui	v0,0x69c0
69c006ec:	afb10024 	sw	s1,36(sp)
69c006f0:	24515c88 	addiu	s1,v0,23688
69c006f4:	02202021 	move	a0,s1
69c006f8:	24050002 	li	a1,2
69c006fc:	afb00020 	sw	s0,32(sp)
69c00700:	afbf0028 	sw	ra,40(sp)
69c00704:	0e701449 	jal	69c05124 <open>
69c00708:	3c1069c0 	lui	s0,0x69c0
69c0070c:	3c0669c0 	lui	a2,0x69c0
69c00710:	00402021 	move	a0,v0
69c00714:	24c67014 	addiu	a2,a2,28692
69c00718:	24054664 	li	a1,18020
69c0071c:	0440000d 	bltz	v0,69c00754 <config_fb_open+0x70>
69c00720:	ae027044 	sw	v0,28740(s0)
69c00724:	0e701446 	jal	69c05118 <ioctl>
69c00728:	00000000 	nop
69c0072c:	8e047044 	lw	a0,28740(s0)
69c00730:	24054665 	li	a1,18021
69c00734:	0e701446 	jal	69c05118 <ioctl>
69c00738:	24060001 	li	a2,1
69c0073c:	8fbf0028 	lw	ra,40(sp)
69c00740:	8fb10024 	lw	s1,36(sp)
69c00744:	8fb00020 	lw	s0,32(sp)
69c00748:	24020001 	li	v0,1
69c0074c:	03e00008 	jr	ra
69c00750:	27bd0030 	addiu	sp,sp,48
69c00754:	0e701410 	jal	69c05040 <__errno>
69c00758:	00000000 	nop
69c0075c:	0e701407 	jal	69c0501c <getpid>
69c00760:	00408021 	move	s0,v0
69c00764:	8e050000 	lw	a1,0(s0)
69c00768:	3c0869c0 	lui	t0,0x69c0
69c0076c:	3c0469c0 	lui	a0,0x69c0
69c00770:	3c0769c0 	lui	a3,0x69c0
69c00774:	240900f6 	li	t1,246
69c00778:	25035950 	addiu	v1,t0,22864
69c0077c:	24845ce4 	addiu	a0,a0,23780
69c00780:	00403021 	move	a2,v0
69c00784:	24e75c90 	addiu	a3,a3,23696
69c00788:	afb10018 	sw	s1,24(sp)
69c0078c:	afa90010 	sw	t1,16(sp)
69c00790:	0e7015f9 	jal	69c057e4 <printf>
69c00794:	afa30014 	sw	v1,20(sp)
69c00798:	8fbf0028 	lw	ra,40(sp)
69c0079c:	8fb10024 	lw	s1,36(sp)
69c007a0:	8fb00020 	lw	s0,32(sp)
69c007a4:	00001021 	move	v0,zero
69c007a8:	03e00008 	jr	ra
69c007ac:	27bd0030 	addiu	sp,sp,48

69c007b0 <conifg_fb_set_display_num>:
69c007b0:	27bdffe0 	addiu	sp,sp,-32
69c007b4:	3c0469c0 	lui	a0,0x69c0
69c007b8:	24060004 	li	a2,4
69c007bc:	2402ffff 	li	v0,-1
69c007c0:	24845e28 	addiu	a0,a0,24104
69c007c4:	27a50010 	addiu	a1,sp,16
69c007c8:	afbf0018 	sw	ra,24(sp)
69c007cc:	0e7015e8 	jal	69c057a0 <get_config>
69c007d0:	afa20010 	sw	v0,16(sp)
69c007d4:	04400010 	bltz	v0,69c00818 <conifg_fb_set_display_num+0x68>
69c007d8:	24060001 	li	a2,1
69c007dc:	8fa60010 	lw	a2,16(sp)
69c007e0:	24c5ffff 	addiu	a1,a2,-1
69c007e4:	3c0769c0 	lui	a3,0x69c0
69c007e8:	2ca30003 	sltiu	v1,a1,3
69c007ec:	8ce47044 	lw	a0,28740(a3)
69c007f0:	14600003 	bnez	v1,69c00800 <conifg_fb_set_display_num+0x50>
69c007f4:	24054686 	li	a1,18054
69c007f8:	24060001 	li	a2,1
69c007fc:	afa60010 	sw	a2,16(sp)
69c00800:	0e701446 	jal	69c05118 <ioctl>
69c00804:	00000000 	nop
69c00808:	8fbf0018 	lw	ra,24(sp)
69c0080c:	24020001 	li	v0,1
69c00810:	03e00008 	jr	ra
69c00814:	27bd0020 	addiu	sp,sp,32
69c00818:	1000fff1 	b	69c007e0 <conifg_fb_set_display_num+0x30>
69c0081c:	afa60010 	sw	a2,16(sp)

69c00820 <config_fb_close>:
69c00820:	27bdffe8 	addiu	sp,sp,-24
69c00824:	afbf0010 	sw	ra,16(sp)
69c00828:	3c0269c0 	lui	v0,0x69c0
69c0082c:	8c437044 	lw	v1,28740(v0)
69c00830:	18600003 	blez	v1,69c00840 <config_fb_close+0x20>
69c00834:	00602021 	move	a0,v1
69c00838:	0e701440 	jal	69c05100 <close>
69c0083c:	00000000 	nop
69c00840:	8fbf0010 	lw	ra,16(sp)
69c00844:	24020001 	li	v0,1
69c00848:	03e00008 	jr	ra
69c0084c:	27bd0018 	addiu	sp,sp,24

69c00850 <hdmi_monitor_device_open>:
69c00850:	3c0469c0 	lui	a0,0x69c0
69c00854:	27bdffe0 	addiu	sp,sp,-32
69c00858:	24845e3c 	addiu	a0,a0,24124
69c0085c:	24050002 	li	a1,2
69c00860:	00003021 	move	a2,zero
69c00864:	afbf001c 	sw	ra,28(sp)
69c00868:	0e701449 	jal	69c05124 <open>
69c0086c:	afb00018 	sw	s0,24(sp)
69c00870:	3c0369c0 	lui	v1,0x69c0
69c00874:	04400005 	bltz	v0,69c0088c <hdmi_monitor_device_open+0x3c>
69c00878:	ac627040 	sw	v0,28736(v1)
69c0087c:	8fbf001c 	lw	ra,28(sp)
69c00880:	8fb00018 	lw	s0,24(sp)
69c00884:	03e00008 	jr	ra
69c00888:	27bd0020 	addiu	sp,sp,32
69c0088c:	0e701410 	jal	69c05040 <__errno>
69c00890:	00000000 	nop
69c00894:	0e701407 	jal	69c0501c <getpid>
69c00898:	00408021 	move	s0,v0
69c0089c:	8e050000 	lw	a1,0(s0)
69c008a0:	3c0669c0 	lui	a2,0x69c0
69c008a4:	3c0869c0 	lui	t0,0x69c0
69c008a8:	3c0769c0 	lui	a3,0x69c0
69c008ac:	24c45e50 	addiu	a0,a2,24144
69c008b0:	2409012a 	li	t1,298
69c008b4:	00403021 	move	a2,v0
69c008b8:	24e75c90 	addiu	a3,a3,23696
69c008bc:	25025960 	addiu	v0,t0,22880
69c008c0:	afa90010 	sw	t1,16(sp)
69c008c4:	0e7015f9 	jal	69c057e4 <printf>
69c008c8:	afa20014 	sw	v0,20(sp)
69c008cc:	8fbf001c 	lw	ra,28(sp)
69c008d0:	8fb00018 	lw	s0,24(sp)
69c008d4:	03e00008 	jr	ra
69c008d8:	27bd0020 	addiu	sp,sp,32

69c008dc <hdmi_monitor_device_close>:
69c008dc:	27bdffe0 	addiu	sp,sp,-32
69c008e0:	afb10014 	sw	s1,20(sp)
69c008e4:	3c1169c0 	lui	s1,0x69c0
69c008e8:	8e227040 	lw	v0,28736(s1)
69c008ec:	afb00010 	sw	s0,16(sp)
69c008f0:	2410ffff 	li	s0,-1
69c008f4:	afbf0018 	sw	ra,24(sp)
69c008f8:	10500004 	beq	v0,s0,69c0090c <hdmi_monitor_device_close+0x30>
69c008fc:	00402021 	move	a0,v0
69c00900:	0e701440 	jal	69c05100 <close>
69c00904:	00000000 	nop
69c00908:	ae307040 	sw	s0,28736(s1)
69c0090c:	8fbf0018 	lw	ra,24(sp)
69c00910:	8fb10014 	lw	s1,20(sp)
69c00914:	8fb00010 	lw	s0,16(sp)
69c00918:	03e00008 	jr	ra
69c0091c:	27bd0020 	addiu	sp,sp,32

69c00920 <sound_device_open>:
69c00920:	3c0469c0 	lui	a0,0x69c0
69c00924:	27bdffe0 	addiu	sp,sp,-32
69c00928:	24845e94 	addiu	a0,a0,24212
69c0092c:	24050002 	li	a1,2
69c00930:	afbf001c 	sw	ra,28(sp)
69c00934:	0e701626 	jal	69c05898 <dlopen>
69c00938:	afb00018 	sw	s0,24(sp)
69c0093c:	3c0369c1 	lui	v1,0x69c1
69c00940:	14400015 	bnez	v0,69c00998 <sound_device_open+0x78>
69c00944:	ac628d34 	sw	v0,-29388(v1)
69c00948:	0e701410 	jal	69c05040 <__errno>
69c0094c:	00000000 	nop
69c00950:	0e701407 	jal	69c0501c <getpid>
69c00954:	00408021 	move	s0,v0
69c00958:	3c0669c0 	lui	a2,0x69c0
69c0095c:	3c0769c0 	lui	a3,0x69c0
69c00960:	8e050000 	lw	a1,0(s0)
69c00964:	24c45ea0 	addiu	a0,a2,24224
69c00968:	24e75c90 	addiu	a3,a3,23696
69c0096c:	00403021 	move	a2,v0
69c00970:	2403013c 	li	v1,316
69c00974:	3c0a69c0 	lui	t2,0x69c0
69c00978:	2549597c 	addiu	t1,t2,22908
69c0097c:	afa30010 	sw	v1,16(sp)
69c00980:	0e7015f9 	jal	69c057e4 <printf>
69c00984:	afa90014 	sw	t1,20(sp)
69c00988:	8fbf001c 	lw	ra,28(sp)
69c0098c:	8fb00018 	lw	s0,24(sp)
69c00990:	03e00008 	jr	ra
69c00994:	27bd0020 	addiu	sp,sp,32
69c00998:	0e70163a 	jal	69c058e8 <mmm_ao_open>
69c0099c:	00000000 	nop
69c009a0:	3c0569c1 	lui	a1,0x69c1
69c009a4:	1440fff8 	bnez	v0,69c00988 <sound_device_open+0x68>
69c009a8:	aca28d38 	sw	v0,-29384(a1)
69c009ac:	0e701410 	jal	69c05040 <__errno>
69c009b0:	00000000 	nop
69c009b4:	0e701407 	jal	69c0501c <getpid>
69c009b8:	00408021 	move	s0,v0
69c009bc:	00403021 	move	a2,v0
69c009c0:	3c0869c0 	lui	t0,0x69c0
69c009c4:	3c0269c0 	lui	v0,0x69c0
69c009c8:	8e050000 	lw	a1,0(s0)
69c009cc:	25045ec8 	addiu	a0,t0,24264
69c009d0:	24475c90 	addiu	a3,v0,23696
69c009d4:	1000ffe7 	b	69c00974 <sound_device_open+0x54>
69c009d8:	24030147 	li	v1,327

69c009dc <sound_device_close>:
69c009dc:	27bdffe0 	addiu	sp,sp,-32
69c009e0:	afb10014 	sw	s1,20(sp)
69c009e4:	afb00010 	sw	s0,16(sp)
69c009e8:	afbf0018 	sw	ra,24(sp)
69c009ec:	3c1069c1 	lui	s0,0x69c1
69c009f0:	8e028d38 	lw	v0,-29384(s0)
69c009f4:	3c1169c1 	lui	s1,0x69c1
69c009f8:	14400009 	bnez	v0,69c00a20 <sound_device_close+0x44>
69c009fc:	00402021 	move	a0,v0
69c00a00:	8e238d34 	lw	v1,-29388(s1)
69c00a04:	1460000c 	bnez	v1,69c00a38 <sound_device_close+0x5c>
69c00a08:	00602021 	move	a0,v1
69c00a0c:	8fbf0018 	lw	ra,24(sp)
69c00a10:	8fb10014 	lw	s1,20(sp)
69c00a14:	8fb00010 	lw	s0,16(sp)
69c00a18:	03e00008 	jr	ra
69c00a1c:	27bd0020 	addiu	sp,sp,32
69c00a20:	0e70163d 	jal	69c058f4 <mmm_ao_close>
69c00a24:	00000000 	nop
69c00a28:	8e238d34 	lw	v1,-29388(s1)
69c00a2c:	ae008d38 	sw	zero,-29384(s0)
69c00a30:	1060fff6 	beqz	v1,69c00a0c <sound_device_close+0x30>
69c00a34:	00602021 	move	a0,v1
69c00a38:	0e701629 	jal	69c058a4 <dlclose>
69c00a3c:	00000000 	nop
69c00a40:	ae208d34 	sw	zero,-29388(s1)
69c00a44:	8fbf0018 	lw	ra,24(sp)
69c00a48:	8fb10014 	lw	s1,20(sp)
69c00a4c:	8fb00010 	lw	s0,16(sp)
69c00a50:	03e00008 	jr	ra
69c00a54:	27bd0020 	addiu	sp,sp,32

69c00a58 <_install_application_module>:
69c00a58:	03e00008 	jr	ra
69c00a5c:	00000000 	nop

69c00a60 <mount_flash_disk>:
69c00a60:	27bdfdc0 	addiu	sp,sp,-576
69c00a64:	afb20228 	sw	s2,552(sp)
69c00a68:	afbf0238 	sw	ra,568(sp)
69c00a6c:	afb50234 	sw	s5,564(sp)
69c00a70:	afb40230 	sw	s4,560(sp)
69c00a74:	afb3022c 	sw	s3,556(sp)
69c00a78:	afb10224 	sw	s1,548(sp)
69c00a7c:	afb00220 	sw	s0,544(sp)
69c00a80:	3c1269c1 	lui	s2,0x69c1
69c00a84:	8e428d44 	lw	v0,-29372(s2)
69c00a88:	10400009 	beqz	v0,69c00ab0 <mount_flash_disk+0x50>
69c00a8c:	8fbf0238 	lw	ra,568(sp)
69c00a90:	8fb50234 	lw	s5,564(sp)
69c00a94:	8fb40230 	lw	s4,560(sp)
69c00a98:	8fb3022c 	lw	s3,556(sp)
69c00a9c:	8fb20228 	lw	s2,552(sp)
69c00aa0:	8fb10224 	lw	s1,548(sp)
69c00aa4:	8fb00220 	lw	s0,544(sp)
69c00aa8:	03e00008 	jr	ra
69c00aac:	27bd0240 	addiu	sp,sp,576
69c00ab0:	3c0669c0 	lui	a2,0x69c0
69c00ab4:	24d35f08 	addiu	s3,a2,24328
69c00ab8:	02602021 	move	a0,s3
69c00abc:	24060140 	li	a2,320
69c00ac0:	0e701602 	jal	69c05808 <sys_mknod>
69c00ac4:	24056000 	li	a1,24576
69c00ac8:	3c0569c0 	lui	a1,0x69c0
69c00acc:	24a45f14 	addiu	a0,a1,24340
69c00ad0:	0e701620 	jal	69c05880 <insmod>
69c00ad4:	00002821 	move	a1,zero
69c00ad8:	3c0469c0 	lui	a0,0x69c0
69c00adc:	24845f1c 	addiu	a0,a0,24348
69c00ae0:	24056000 	li	a1,24576
69c00ae4:	0e701602 	jal	69c05808 <sys_mknod>
69c00ae8:	3406fe00 	li	a2,0xfe00
69c00aec:	0e7008ed 	jal	69c023b4 <sys_get_main_disk>
69c00af0:	00000000 	nop
69c00af4:	24030001 	li	v1,1
69c00af8:	1043000c 	beq	v0,v1,69c00b2c <mount_flash_disk+0xcc>
69c00afc:	02602021 	move	a0,s3
69c00b00:	240e0001 	li	t6,1
69c00b04:	ae4e8d44 	sw	t6,-29372(s2)
69c00b08:	8fbf0238 	lw	ra,568(sp)
69c00b0c:	8fb50234 	lw	s5,564(sp)
69c00b10:	8fb40230 	lw	s4,560(sp)
69c00b14:	8fb3022c 	lw	s3,556(sp)
69c00b18:	8fb20228 	lw	s2,552(sp)
69c00b1c:	8fb10224 	lw	s1,548(sp)
69c00b20:	8fb00220 	lw	s0,544(sp)
69c00b24:	03e00008 	jr	ra
69c00b28:	27bd0240 	addiu	sp,sp,576
69c00b2c:	00002821 	move	a1,zero
69c00b30:	0e701605 	jal	69c05814 <sys_open>
69c00b34:	00003021 	move	a2,zero
69c00b38:	0440005e 	bltz	v0,69c00cb4 <mount_flash_disk+0x254>
69c00b3c:	00408821 	move	s1,v0
69c00b40:	00402021 	move	a0,v0
69c00b44:	27a50020 	addiu	a1,sp,32
69c00b48:	0e70160b 	jal	69c0582c <sys_read>
69c00b4c:	24060200 	li	a2,512
69c00b50:	240c0200 	li	t4,512
69c00b54:	104c0010 	beq	v0,t4,69c00b98 <mount_flash_disk+0x138>
69c00b58:	00000000 	nop
69c00b5c:	0e701410 	jal	69c05040 <__errno>
69c00b60:	3c1569c0 	lui	s5,0x69c0
69c00b64:	0e701407 	jal	69c0501c <getpid>
69c00b68:	00408021 	move	s0,v0
69c00b6c:	3c1469c0 	lui	s4,0x69c0
69c00b70:	8e050000 	lw	a1,0(s0)
69c00b74:	3c0e69c0 	lui	t6,0x69c0
69c00b78:	240f0365 	li	t7,869
69c00b7c:	25cd59b4 	addiu	t5,t6,22964
69c00b80:	26a45f28 	addiu	a0,s5,24360
69c00b84:	00403021 	move	a2,v0
69c00b88:	26875f5c 	addiu	a3,s4,24412
69c00b8c:	afaf0010 	sw	t7,16(sp)
69c00b90:	0e7015f9 	jal	69c057e4 <printf>
69c00b94:	afad0014 	sw	t5,20(sp)
69c00b98:	0e701608 	jal	69c05820 <sys_close>
69c00b9c:	02202021 	move	a0,s1
69c00ba0:	93b8021e 	lbu	t8,542(sp)
69c00ba4:	24110055 	li	s1,85
69c00ba8:	17110005 	bne	t8,s1,69c00bc0 <mount_flash_disk+0x160>
69c00bac:	3c0269c0 	lui	v0,0x69c0
69c00bb0:	93bf021f 	lbu	ra,543(sp)
69c00bb4:	241900aa 	li	t9,170
69c00bb8:	13f90007 	beq	ra,t9,69c00bd8 <mount_flash_disk+0x178>
69c00bbc:	3c0669c0 	lui	a2,0x69c0
69c00bc0:	24455f6c 	addiu	a1,v0,24428
69c00bc4:	0e70126a 	jal	69c049a8 <format>
69c00bc8:	02602021 	move	a0,s3
69c00bcc:	1440004c 	bnez	v0,69c00d00 <mount_flash_disk+0x2a0>
69c00bd0:	3c0369c0 	lui	v1,0x69c0
69c00bd4:	3c0669c0 	lui	a2,0x69c0
69c00bd8:	24d45f74 	addiu	s4,a2,24436
69c00bdc:	02802021 	move	a0,s4
69c00be0:	0e701614 	jal	69c05850 <sys_mkdir>
69c00be4:	00002821 	move	a1,zero
69c00be8:	3c0569c0 	lui	a1,0x69c0
69c00bec:	24b55f80 	addiu	s5,a1,24448
69c00bf0:	02602021 	move	a0,s3
69c00bf4:	02802821 	move	a1,s4
69c00bf8:	02a03021 	move	a2,s5
69c00bfc:	00003821 	move	a3,zero
69c00c00:	0e7015ff 	jal	69c057fc <sys_mount>
69c00c04:	afa00010 	sw	zero,16(sp)
69c00c08:	0441ffbe 	bgez	v0,69c00b04 <mount_flash_disk+0xa4>
69c00c0c:	240e0001 	li	t6,1
69c00c10:	0e701410 	jal	69c05040 <__errno>
69c00c14:	00000000 	nop
69c00c18:	0e701407 	jal	69c0501c <getpid>
69c00c1c:	00408021 	move	s0,v0
69c00c20:	3c0c69c0 	lui	t4,0x69c0
69c00c24:	8e050000 	lw	a1,0(s0)
69c00c28:	3c0769c0 	lui	a3,0x69c0
69c00c2c:	25905f5c 	addiu	s0,t4,24412
69c00c30:	3c0a69c0 	lui	t2,0x69c0
69c00c34:	24e45f84 	addiu	a0,a3,24452
69c00c38:	240b01b4 	li	t3,436
69c00c3c:	254959a0 	addiu	t1,t2,22944
69c00c40:	00403021 	move	a2,v0
69c00c44:	02003821 	move	a3,s0
69c00c48:	afab0010 	sw	t3,16(sp)
69c00c4c:	afa90014 	sw	t1,20(sp)
69c00c50:	afb30018 	sw	s3,24(sp)
69c00c54:	0e7015f9 	jal	69c057e4 <printf>
69c00c58:	afb4001c 	sw	s4,28(sp)
69c00c5c:	3c0869c0 	lui	t0,0x69c0
69c00c60:	02602021 	move	a0,s3
69c00c64:	0e70126a 	jal	69c049a8 <format>
69c00c68:	25055f6c 	addiu	a1,t0,24428
69c00c6c:	1440002b 	bnez	v0,69c00d1c <mount_flash_disk+0x2bc>
69c00c70:	3c0d69c0 	lui	t5,0x69c0
69c00c74:	02602021 	move	a0,s3
69c00c78:	02802821 	move	a1,s4
69c00c7c:	02a03021 	move	a2,s5
69c00c80:	00003821 	move	a3,zero
69c00c84:	0e7015ff 	jal	69c057fc <sys_mount>
69c00c88:	afa00010 	sw	zero,16(sp)
69c00c8c:	1040ff9d 	beqz	v0,69c00b04 <mount_flash_disk+0xa4>
69c00c90:	240e0001 	li	t6,1
69c00c94:	3c1369c0 	lui	s3,0x69c0
69c00c98:	26645fd0 	addiu	a0,s3,24528
69c00c9c:	02002821 	move	a1,s0
69c00ca0:	0e7015f9 	jal	69c057e4 <printf>
69c00ca4:	240601b8 	li	a2,440
69c00ca8:	240e0001 	li	t6,1
69c00cac:	1000ff96 	b	69c00b08 <mount_flash_disk+0xa8>
69c00cb0:	ae4e8d44 	sw	t6,-29372(s2)
69c00cb4:	0e701410 	jal	69c05040 <__errno>
69c00cb8:	00000000 	nop
69c00cbc:	0e701407 	jal	69c0501c <getpid>
69c00cc0:	00408021 	move	s0,v0
69c00cc4:	8e050000 	lw	a1,0(s0)
69c00cc8:	3c0b69c0 	lui	t3,0x69c0
69c00ccc:	3c0969c0 	lui	t1,0x69c0
69c00cd0:	3c0769c0 	lui	a3,0x69c0
69c00cd4:	240a035e 	li	t2,862
69c00cd8:	252859b4 	addiu	t0,t1,22964
69c00cdc:	25645ff8 	addiu	a0,t3,24568
69c00ce0:	00403021 	move	a2,v0
69c00ce4:	24e75f5c 	addiu	a3,a3,24412
69c00ce8:	afaa0010 	sw	t2,16(sp)
69c00cec:	afa80014 	sw	t0,20(sp)
69c00cf0:	0e7015f9 	jal	69c057e4 <printf>
69c00cf4:	afb30018 	sw	s3,24(sp)
69c00cf8:	1000ffb7 	b	69c00bd8 <mount_flash_disk+0x178>
69c00cfc:	3c0669c0 	lui	a2,0x69c0
69c00d00:	3c0469c0 	lui	a0,0x69c0
69c00d04:	24845fd0 	addiu	a0,a0,24528
69c00d08:	24655f5c 	addiu	a1,v1,24412
69c00d0c:	0e7015f9 	jal	69c057e4 <printf>
69c00d10:	240601ad 	li	a2,429
69c00d14:	1000ffb0 	b	69c00bd8 <mount_flash_disk+0x178>
69c00d18:	3c0669c0 	lui	a2,0x69c0
69c00d1c:	25a45fd0 	addiu	a0,t5,24528
69c00d20:	02002821 	move	a1,s0
69c00d24:	0e7015f9 	jal	69c057e4 <printf>
69c00d28:	240601b6 	li	a2,438
69c00d2c:	1000ffd2 	b	69c00c78 <mount_flash_disk+0x218>
69c00d30:	02602021 	move	a0,s3

69c00d34 <_set_default_font>:
69c00d34:	27bdffd0 	addiu	sp,sp,-48
69c00d38:	afb00028 	sw	s0,40(sp)
69c00d3c:	afbf002c 	sw	ra,44(sp)
69c00d40:	3c0369c0 	lui	v1,0x69c0
69c00d44:	3c1069c0 	lui	s0,0x69c0
69c00d48:	3c0669c0 	lui	a2,0x69c0
69c00d4c:	8e047048 	lw	a0,28744(s0)
69c00d50:	8c6259e0 	lw	v0,23008(v1)
69c00d54:	8cc559e4 	lw	a1,23012(a2)
69c00d58:	24070001 	li	a3,1
69c00d5c:	afa7001c 	sw	a3,28(sp)
69c00d60:	afa50020 	sw	a1,32(sp)
69c00d64:	afa20024 	sw	v0,36(sp)
69c00d68:	afa00018 	sw	zero,24(sp)
69c00d6c:	18800006 	blez	a0,69c00d88 <_set_default_font+0x54>
69c00d70:	00001821 	move	v1,zero
69c00d74:	8fbf002c 	lw	ra,44(sp)
69c00d78:	8fb00028 	lw	s0,40(sp)
69c00d7c:	00601021 	move	v0,v1
69c00d80:	03e00008 	jr	ra
69c00d84:	27bd0030 	addiu	sp,sp,48
69c00d88:	0e70092f 	jal	69c024bc <sys_get_default_font_file>
69c00d8c:	00000000 	nop
69c00d90:	00402021 	move	a0,v0
69c00d94:	0e7015d8 	jal	69c05760 <gui_create_font>
69c00d98:	24050010 	li	a1,16
69c00d9c:	0440001a 	bltz	v0,69c00e08 <_set_default_font+0xd4>
69c00da0:	ae027048 	sw	v0,28744(s0)
69c00da4:	0e7015e1 	jal	69c05784 <gui_dc_set_default_fontface>
69c00da8:	8e047048 	lw	a0,28744(s0)
69c00dac:	04400037 	bltz	v0,69c00e8c <_set_default_font+0x158>
69c00db0:	3c0f69c0 	lui	t7,0x69c0
69c00db4:	25e46030 	addiu	a0,t7,24624
69c00db8:	27a5001c 	addiu	a1,sp,28
69c00dbc:	0e7015e8 	jal	69c057a0 <get_config>
69c00dc0:	24060004 	li	a2,4
69c00dc4:	0440ffeb 	bltz	v0,69c00d74 <_set_default_font+0x40>
69c00dc8:	00001821 	move	v1,zero
69c00dcc:	8fb8001c 	lw	t8,28(sp)
69c00dd0:	1700ffe8 	bnez	t8,69c00d74 <_set_default_font+0x40>
69c00dd4:	24030001 	li	v1,1
69c00dd8:	3c0369c1 	lui	v1,0x69c1
69c00ddc:	8c798d48 	lw	t9,-29368(v1)
69c00de0:	5720ffe4 	bnezl	t9,69c00d74 <_set_default_font+0x40>
69c00de4:	24030001 	li	v1,1
69c00de8:	241f0001 	li	ra,1
69c00dec:	27a40020 	addiu	a0,sp,32
69c00df0:	27a50024 	addiu	a1,sp,36
69c00df4:	ac7f8d48 	sw	ra,-29368(v1)
69c00df8:	0e7015de 	jal	69c05778 <gui_config_font_glyph_cache>
69c00dfc:	24060001 	li	a2,1
69c00e00:	1000ffdc 	b	69c00d74 <_set_default_font+0x40>
69c00e04:	24030001 	li	v1,1
69c00e08:	3c0869c0 	lui	t0,0x69c0
69c00e0c:	25045bd4 	addiu	a0,t0,23508
69c00e10:	27a50018 	addiu	a1,sp,24
69c00e14:	24060004 	li	a2,4
69c00e18:	0e7015e4 	jal	69c05790 <set_config>
69c00e1c:	afa00018 	sw	zero,24(sp)
69c00e20:	0440ffd4 	bltz	v0,69c00d74 <_set_default_font+0x40>
69c00e24:	00001821 	move	v1,zero
69c00e28:	0e70092f 	jal	69c024bc <sys_get_default_font_file>
69c00e2c:	00000000 	nop
69c00e30:	00402021 	move	a0,v0
69c00e34:	0e7015d8 	jal	69c05760 <gui_create_font>
69c00e38:	24050010 	li	a1,16
69c00e3c:	0441ffd9 	bgez	v0,69c00da4 <_set_default_font+0x70>
69c00e40:	ae027048 	sw	v0,28744(s0)
69c00e44:	0e701410 	jal	69c05040 <__errno>
69c00e48:	00000000 	nop
69c00e4c:	0e701407 	jal	69c0501c <getpid>
69c00e50:	00408021 	move	s0,v0
69c00e54:	3c0a69c0 	lui	t2,0x69c0
69c00e58:	3c0969c0 	lui	t1,0x69c0
69c00e5c:	8e050000 	lw	a1,0(s0)
69c00e60:	2544603c 	addiu	a0,t2,24636
69c00e64:	00403021 	move	a2,v0
69c00e68:	25275f5c 	addiu	a3,t1,24412
69c00e6c:	24030392 	li	v1,914
69c00e70:	3c0e69c0 	lui	t6,0x69c0
69c00e74:	25cd59cc 	addiu	t5,t6,22988
69c00e78:	afa30010 	sw	v1,16(sp)
69c00e7c:	0e7015f9 	jal	69c057e4 <printf>
69c00e80:	afad0014 	sw	t5,20(sp)
69c00e84:	1000ffbb 	b	69c00d74 <_set_default_font+0x40>
69c00e88:	00001821 	move	v1,zero
69c00e8c:	0e701410 	jal	69c05040 <__errno>
69c00e90:	00000000 	nop
69c00e94:	0e701407 	jal	69c0501c <getpid>
69c00e98:	00408021 	move	s0,v0
69c00e9c:	3c0c69c0 	lui	t4,0x69c0
69c00ea0:	3c0b69c0 	lui	t3,0x69c0
69c00ea4:	8e050000 	lw	a1,0(s0)
69c00ea8:	25846074 	addiu	a0,t4,24692
69c00eac:	00403021 	move	a2,v0
69c00eb0:	25675f5c 	addiu	a3,t3,24412
69c00eb4:	1000ffee 	b	69c00e70 <_set_default_font+0x13c>
69c00eb8:	24030399 	li	v1,921

69c00ebc <_unset_default_font>:
69c00ebc:	27bdffe8 	addiu	sp,sp,-24
69c00ec0:	afb00010 	sw	s0,16(sp)
69c00ec4:	3c1069c0 	lui	s0,0x69c0
69c00ec8:	8e027048 	lw	v0,28744(s0)
69c00ecc:	afbf0014 	sw	ra,20(sp)
69c00ed0:	00001821 	move	v1,zero
69c00ed4:	04400006 	bltz	v0,69c00ef0 <_unset_default_font+0x34>
69c00ed8:	00402021 	move	a0,v0
69c00edc:	0e7015db 	jal	69c0576c <gui_destroy_font>
69c00ee0:	00000000 	nop
69c00ee4:	2403ffff 	li	v1,-1
69c00ee8:	ae037048 	sw	v1,28744(s0)
69c00eec:	24030001 	li	v1,1
69c00ef0:	8fbf0014 	lw	ra,20(sp)
69c00ef4:	8fb00010 	lw	s0,16(sp)
69c00ef8:	00601021 	move	v0,v1
69c00efc:	03e00008 	jr	ra
69c00f00:	27bd0018 	addiu	sp,sp,24

69c00f04 <_config_msg_cb>:
69c00f04:	27bdf7a8 	addiu	sp,sp,-2136
69c00f08:	afbf0850 	sw	ra,2128(sp)
69c00f0c:	afb5084c 	sw	s5,2124(sp)
69c00f10:	afb40848 	sw	s4,2120(sp)
69c00f14:	afb30844 	sw	s3,2116(sp)
69c00f18:	afb20840 	sw	s2,2112(sp)
69c00f1c:	afb1083c 	sw	s1,2108(sp)
69c00f20:	afb00838 	sw	s0,2104(sp)
69c00f24:	8c840000 	lw	a0,0(a0)
69c00f28:	240203fe 	li	v0,1022
69c00f2c:	1082002b 	beq	a0,v0,69c00fdc <_config_msg_cb+0xd8>
69c00f30:	2c8303ff 	sltiu	v1,a0,1023
69c00f34:	10600010 	beqz	v1,69c00f78 <_config_msg_cb+0x74>
69c00f38:	240707db 	li	a3,2011
69c00f3c:	24050064 	li	a1,100
69c00f40:	1085003e 	beq	a0,a1,69c0103c <_config_msg_cb+0x138>
69c00f44:	240603e9 	li	a2,1001
69c00f48:	10860071 	beq	a0,a2,69c01110 <_config_msg_cb+0x20c>
69c00f4c:	00000000 	nop
69c00f50:	8fbf0850 	lw	ra,2128(sp)
69c00f54:	8fb5084c 	lw	s5,2124(sp)
69c00f58:	8fb40848 	lw	s4,2120(sp)
69c00f5c:	8fb30844 	lw	s3,2116(sp)
69c00f60:	8fb20840 	lw	s2,2112(sp)
69c00f64:	8fb1083c 	lw	s1,2108(sp)
69c00f68:	8fb00838 	lw	s0,2104(sp)
69c00f6c:	00001021 	move	v0,zero
69c00f70:	03e00008 	jr	ra
69c00f74:	27bd0858 	addiu	sp,sp,2136
69c00f78:	1087002a 	beq	a0,a3,69c01024 <_config_msg_cb+0x120>
69c00f7c:	2c8807dc 	sltiu	t0,a0,2012
69c00f80:	15000010 	bnez	t0,69c00fc4 <_config_msg_cb+0xc0>
69c00f84:	240903ff 	li	t1,1023
69c00f88:	240a07dd 	li	t2,2013
69c00f8c:	148afff1 	bne	a0,t2,69c00f54 <_config_msg_cb+0x50>
69c00f90:	8fbf0850 	lw	ra,2128(sp)
69c00f94:	3c1569c1 	lui	s5,0x69c1
69c00f98:	8ea38d3c 	lw	v1,-29380(s5)
69c00f9c:	2c640008 	sltiu	a0,v1,8
69c00fa0:	5080ffed 	beqzl	a0,69c00f58 <_config_msg_cb+0x54>
69c00fa4:	8fb5084c 	lw	s5,2124(sp)
69c00fa8:	3c1069c0 	lui	s0,0x69c0
69c00fac:	00037080 	sll	t6,v1,0x2
69c00fb0:	260f59f8 	addiu	t7,s0,23032
69c00fb4:	01cf6821 	addu	t5,t6,t7
69c00fb8:	8dac0000 	lw	t4,0(t5)
69c00fbc:	01800008 	jr	t4
69c00fc0:	00000000 	nop
69c00fc4:	1489ffe3 	bne	a0,t1,69c00f54 <_config_msg_cb+0x50>
69c00fc8:	8fbf0850 	lw	ra,2128(sp)
69c00fcc:	0e7003af 	jal	69c00ebc <_unset_default_font>
69c00fd0:	24150001 	li	s5,1
69c00fd4:	10000003 	b	69c00fe4 <_config_msg_cb+0xe0>
69c00fd8:	00000000 	nop
69c00fdc:	0e70034d 	jal	69c00d34 <_set_default_font>
69c00fe0:	24150001 	li	s5,1
69c00fe4:	1055004e 	beq	v0,s5,69c01120 <_config_msg_cb+0x21c>
69c00fe8:	240c0002 	li	t4,2
69c00fec:	afac0420 	sw	t4,1056(sp)
69c00ff0:	27a40420 	addiu	a0,sp,1056
69c00ff4:	0e70091a 	jal	69c02468 <reply_sync_msg>
69c00ff8:	00000000 	nop
69c00ffc:	8fbf0850 	lw	ra,2128(sp)
69c01000:	8fb5084c 	lw	s5,2124(sp)
69c01004:	8fb40848 	lw	s4,2120(sp)
69c01008:	8fb30844 	lw	s3,2116(sp)
69c0100c:	8fb20840 	lw	s2,2112(sp)
69c01010:	8fb1083c 	lw	s1,2108(sp)
69c01014:	8fb00838 	lw	s0,2104(sp)
69c01018:	00001021 	move	v0,zero
69c0101c:	03e00008 	jr	ra
69c01020:	27bd0858 	addiu	sp,sp,2136
69c01024:	240b0001 	li	t3,1
69c01028:	27a40420 	addiu	a0,sp,1056
69c0102c:	0e70091a 	jal	69c02468 <reply_sync_msg>
69c01030:	afab0420 	sw	t3,1056(sp)
69c01034:	1000fff2 	b	69c01000 <_config_msg_cb+0xfc>
69c01038:	8fbf0850 	lw	ra,2128(sp)
69c0103c:	0e7008f6 	jal	69c023d8 <filter_msg>
69c01040:	24040064 	li	a0,100
69c01044:	0e70092c 	jal	69c024b0 <clear_sys_msg_queue>
69c01048:	24040064 	li	a0,100
69c0104c:	0e7008f3 	jal	69c023cc <sys_enable_sys_evt_detect>
69c01050:	00002021 	move	a0,zero
69c01054:	27b1001c 	addiu	s1,sp,28
69c01058:	3c1869c0 	lui	t8,0x69c0
69c0105c:	270560bc 	addiu	a1,t8,24764
69c01060:	02202021 	move	a0,s1
69c01064:	24060400 	li	a2,1024
69c01068:	241007d9 	li	s0,2009
69c0106c:	0e7014a8 	jal	69c052a0 <strncpy>
69c01070:	afb00018 	sw	s0,24(sp)
69c01074:	3c0f69c0 	lui	t7,0x69c0
69c01078:	25f260d8 	addiu	s2,t7,24792
69c0107c:	27b30420 	addiu	s3,sp,1056
69c01080:	02402021 	move	a0,s2
69c01084:	27a50018 	addiu	a1,sp,24
69c01088:	02603021 	move	a2,s3
69c0108c:	0e700917 	jal	69c0245c <send_sync_msg>
69c01090:	00003821 	move	a3,zero
69c01094:	8fae0420 	lw	t6,1056(sp)
69c01098:	240d0002 	li	t5,2
69c0109c:	11cd0023 	beq	t6,t5,69c0112c <_config_msg_cb+0x228>
69c010a0:	3c0769c0 	lui	a3,0x69c0
69c010a4:	24f060f4 	addiu	s0,a3,24820
69c010a8:	0e7008ea 	jal	69c023a8 <basename>
69c010ac:	02002021 	move	a0,s0
69c010b0:	0e70090b 	jal	69c0242c <is_app_exist>
69c010b4:	00402021 	move	a0,v0
69c010b8:	24030001 	li	v1,1
69c010bc:	104300e9 	beq	v0,v1,69c01464 <_config_msg_cb+0x560>
69c010c0:	240907d4 	li	t1,2004
69c010c4:	02202021 	move	a0,s1
69c010c8:	00002821 	move	a1,zero
69c010cc:	24060400 	li	a2,1024
69c010d0:	0e701570 	jal	69c055c0 <memset>
69c010d4:	afa90018 	sw	t1,24(sp)
69c010d8:	3c0569c0 	lui	a1,0x69c0
69c010dc:	24060400 	li	a2,1024
69c010e0:	02202021 	move	a0,s1
69c010e4:	0e7014a8 	jal	69c052a0 <strncpy>
69c010e8:	24a5611c 	addiu	a1,a1,24860
69c010ec:	02402021 	move	a0,s2
69c010f0:	0e70091d 	jal	69c02474 <send_async_msg>
69c010f4:	27a50018 	addiu	a1,sp,24
69c010f8:	24030006 	li	v1,6
69c010fc:	3c0669c1 	lui	a2,0x69c1
69c01100:	1000ff93 	b	69c00f50 <_config_msg_cb+0x4c>
69c01104:	acc38d3c 	sw	v1,-29380(a2)
69c01108:	24040008 	li	a0,8
69c0110c:	aea48d3c 	sw	a0,-29380(s5)
69c01110:	0e700929 	jal	69c024a4 <exit_msg_loop>
69c01114:	00000000 	nop
69c01118:	1000ff8e 	b	69c00f54 <_config_msg_cb+0x50>
69c0111c:	8fbf0850 	lw	ra,2128(sp)
69c01120:	27a40420 	addiu	a0,sp,1056
69c01124:	1000ffb3 	b	69c00ff4 <_config_msg_cb+0xf0>
69c01128:	afa20420 	sw	v0,1056(sp)
69c0112c:	0e701410 	jal	69c05040 <__errno>
69c01130:	3c1269c0 	lui	s2,0x69c0
69c01134:	0e701407 	jal	69c0501c <getpid>
69c01138:	00409821 	move	s3,v0
69c0113c:	8e650000 	lw	a1,0(s3)
69c01140:	00403021 	move	a2,v0
69c01144:	3c1969c0 	lui	t9,0x69c0
69c01148:	3c0269c0 	lui	v0,0x69c0
69c0114c:	241f0322 	li	ra,802
69c01150:	273159e8 	addiu	s1,t9,23016
69c01154:	2644613c 	addiu	a0,s2,24892
69c01158:	24475f5c 	addiu	a3,v0,24412
69c0115c:	afbf0010 	sw	ra,16(sp)
69c01160:	0e7015f9 	jal	69c057e4 <printf>
69c01164:	afb10014 	sw	s1,20(sp)
69c01168:	1000ff7a 	b	69c00f54 <_config_msg_cb+0x50>
69c0116c:	8fbf0850 	lw	ra,2128(sp)
69c01170:	3c0869c1 	lui	t0,0x69c1
69c01174:	8d068d24 	lw	a2,-29404(t0)
69c01178:	24050001 	li	a1,1
69c0117c:	10c500ef 	beq	a2,a1,69c0153c <_config_msg_cb+0x638>
69c01180:	27b4001c 	addiu	s4,sp,28
69c01184:	0e700929 	jal	69c024a4 <exit_msg_loop>
69c01188:	00000000 	nop
69c0118c:	24020008 	li	v0,8
69c01190:	1000ff6f 	b	69c00f50 <_config_msg_cb+0x4c>
69c01194:	aea28d3c 	sw	v0,-29380(s5)
69c01198:	27b3001c 	addiu	s3,sp,28
69c0119c:	240707d4 	li	a3,2004
69c011a0:	02602021 	move	a0,s3
69c011a4:	00002821 	move	a1,zero
69c011a8:	24060400 	li	a2,1024
69c011ac:	0e701570 	jal	69c055c0 <memset>
69c011b0:	afa70018 	sw	a3,24(sp)
69c011b4:	3c0369c0 	lui	v1,0x69c0
69c011b8:	2465611c 	addiu	a1,v1,24860
69c011bc:	02602021 	move	a0,s3
69c011c0:	24060400 	li	a2,1024
69c011c4:	0e7014a8 	jal	69c052a0 <strncpy>
69c011c8:	3c1269c0 	lui	s2,0x69c0
69c011cc:	264460d8 	addiu	a0,s2,24792
69c011d0:	0e70091d 	jal	69c02474 <send_async_msg>
69c011d4:	27a50018 	addiu	a1,sp,24
69c011d8:	24030006 	li	v1,6
69c011dc:	1000ff5c 	b	69c00f50 <_config_msg_cb+0x4c>
69c011e0:	aea38d3c 	sw	v1,-29380(s5)
69c011e4:	3c0469c1 	lui	a0,0x69c1
69c011e8:	8c8b8d20 	lw	t3,-29408(a0)
69c011ec:	116000c1 	beqz	t3,69c014f4 <_config_msg_cb+0x5f0>
69c011f0:	3c0e69c0 	lui	t6,0x69c0
69c011f4:	25d260d8 	addiu	s2,t6,24792
69c011f8:	27b00420 	addiu	s0,sp,1056
69c011fc:	27b1001c 	addiu	s1,sp,28
69c01200:	3c0269c0 	lui	v0,0x69c0
69c01204:	241f07d2 	li	ra,2002
69c01208:	02202021 	move	a0,s1
69c0120c:	afbf0018 	sw	ra,24(sp)
69c01210:	0e70149d 	jal	69c05274 <strcpy>
69c01214:	244560f4 	addiu	a1,v0,24820
69c01218:	00003821 	move	a3,zero
69c0121c:	02003021 	move	a2,s0
69c01220:	27a50018 	addiu	a1,sp,24
69c01224:	0e700917 	jal	69c0245c <send_sync_msg>
69c01228:	02402021 	move	a0,s2
69c0122c:	3c1969c0 	lui	t9,0x69c0
69c01230:	0e7008e7 	jal	69c0239c <sys_pm_clear_clk_domain>
69c01234:	27245998 	addiu	a0,t9,22936
69c01238:	3c1869c0 	lui	t8,0x69c0
69c0123c:	0e7008e4 	jal	69c02390 <sys_pm_set_clk_domain>
69c01240:	27045990 	addiu	a0,t8,22928
69c01244:	241007e1 	li	s0,2017
69c01248:	27a50018 	addiu	a1,sp,24
69c0124c:	02402021 	move	a0,s2
69c01250:	0e70091d 	jal	69c02474 <send_async_msg>
69c01254:	afb00018 	sw	s0,24(sp)
69c01258:	0e701425 	jal	69c05094 <pthread_self>
69c0125c:	27a4082c 	addiu	a0,sp,2092
69c01260:	8fa4082c 	lw	a0,2092(sp)
69c01264:	27a50830 	addiu	a1,sp,2096
69c01268:	0e70141c 	jal	69c05070 <pthread_getschedparam>
69c0126c:	27a60834 	addiu	a2,sp,2100
69c01270:	8fb10834 	lw	s1,2100(sp)
69c01274:	27a40828 	addiu	a0,sp,2088
69c01278:	262f0001 	addiu	t7,s1,1
69c0127c:	0e701425 	jal	69c05094 <pthread_self>
69c01280:	afaf0834 	sw	t7,2100(sp)
69c01284:	8fa40828 	lw	a0,2088(sp)
69c01288:	8fa50830 	lw	a1,2096(sp)
69c0128c:	0e70141f 	jal	69c0507c <pthread_setschedparam>
69c01290:	27a60834 	addiu	a2,sp,2100
69c01294:	24030004 	li	v1,4
69c01298:	1000ff2d 	b	69c00f50 <_config_msg_cb+0x4c>
69c0129c:	aea38d3c 	sw	v1,-29380(s5)
69c012a0:	3c0569c1 	lui	a1,0x69c1
69c012a4:	8ca38d30 	lw	v1,-29392(a1)
69c012a8:	24100001 	li	s0,1
69c012ac:	1070007c 	beq	v1,s0,69c014a0 <_config_msg_cb+0x59c>
69c012b0:	3c1169c1 	lui	s1,0x69c1
69c012b4:	8e268d2c 	lw	a2,-29396(s1)
69c012b8:	10d00079 	beq	a2,s0,69c014a0 <_config_msg_cb+0x59c>
69c012bc:	3c0f69c1 	lui	t7,0x69c1
69c012c0:	8dee8d20 	lw	t6,-29408(t7)
69c012c4:	11d000df 	beq	t6,s0,69c01644 <_config_msg_cb+0x740>
69c012c8:	3c1269c0 	lui	s2,0x69c0
69c012cc:	265060f4 	addiu	s0,s2,24820
69c012d0:	27b40420 	addiu	s4,sp,1056
69c012d4:	27b3001c 	addiu	s3,sp,28
69c012d8:	241207de 	li	s2,2014
69c012dc:	24110001 	li	s1,1
69c012e0:	02602021 	move	a0,s3
69c012e4:	02002821 	move	a1,s0
69c012e8:	0e70149d 	jal	69c05274 <strcpy>
69c012ec:	afb20018 	sw	s2,24(sp)
69c012f0:	02002021 	move	a0,s0
69c012f4:	27a50018 	addiu	a1,sp,24
69c012f8:	02803021 	move	a2,s4
69c012fc:	0e700917 	jal	69c0245c <send_sync_msg>
69c01300:	00003821 	move	a3,zero
69c01304:	14510003 	bne	v0,s1,69c01314 <_config_msg_cb+0x410>
69c01308:	8fb90420 	lw	t9,1056(sp)
69c0130c:	13220016 	beq	t9,v0,69c01368 <_config_msg_cb+0x464>
69c01310:	00000000 	nop
69c01314:	0e70143d 	jal	69c050f4 <usleep>
69c01318:	24042710 	li	a0,10000
69c0131c:	1000fff1 	b	69c012e4 <_config_msg_cb+0x3e0>
69c01320:	02602021 	move	a0,s3
69c01324:	3c1369c1 	lui	s3,0x69c1
69c01328:	8e728d20 	lw	s2,-29408(s3)
69c0132c:	24110001 	li	s1,1
69c01330:	12510093 	beq	s2,s1,69c01580 <_config_msg_cb+0x67c>
69c01334:	3c0369c0 	lui	v1,0x69c0
69c01338:	247360bc 	addiu	s3,v1,24764
69c0133c:	27a4001c 	addiu	a0,sp,28
69c01340:	02602821 	move	a1,s3
69c01344:	240207dd 	li	v0,2013
69c01348:	0e70149d 	jal	69c05274 <strcpy>
69c0134c:	afa20018 	sw	v0,24(sp)
69c01350:	02602021 	move	a0,s3
69c01354:	0e70091d 	jal	69c02474 <send_async_msg>
69c01358:	27a50018 	addiu	a1,sp,24
69c0135c:	24020002 	li	v0,2
69c01360:	1000fefb 	b	69c00f50 <_config_msg_cb+0x4c>
69c01364:	aea28d3c 	sw	v0,-29380(s5)
69c01368:	0e7008ed 	jal	69c023b4 <sys_get_main_disk>
69c0136c:	00000000 	nop
69c01370:	241f0001 	li	ra,1
69c01374:	105f0033 	beq	v0,ra,69c01444 <_config_msg_cb+0x540>
69c01378:	24040001 	li	a0,1
69c0137c:	3c0369c0 	lui	v1,0x69c0
69c01380:	2470611c 	addiu	s0,v1,24860
69c01384:	241207de 	li	s2,2014
69c01388:	24110001 	li	s1,1
69c0138c:	02602021 	move	a0,s3
69c01390:	02002821 	move	a1,s0
69c01394:	0e70149d 	jal	69c05274 <strcpy>
69c01398:	afb20018 	sw	s2,24(sp)
69c0139c:	02002021 	move	a0,s0
69c013a0:	27a50018 	addiu	a1,sp,24
69c013a4:	02803021 	move	a2,s4
69c013a8:	0e700917 	jal	69c0245c <send_sync_msg>
69c013ac:	00003821 	move	a3,zero
69c013b0:	14510003 	bne	v0,s1,69c013c0 <_config_msg_cb+0x4bc>
69c013b4:	8fa50420 	lw	a1,1056(sp)
69c013b8:	50a20005 	beql	a1,v0,69c013d0 <_config_msg_cb+0x4cc>
69c013bc:	3c1369c0 	lui	s3,0x69c0
69c013c0:	0e70143d 	jal	69c050f4 <usleep>
69c013c4:	24042710 	li	a0,10000
69c013c8:	1000fff1 	b	69c01390 <_config_msg_cb+0x48c>
69c013cc:	02602021 	move	a0,s3
69c013d0:	267060d8 	addiu	s0,s3,24792
69c013d4:	3c0a69c0 	lui	t2,0x69c0
69c013d8:	0e7008e7 	jal	69c0239c <sys_pm_clear_clk_domain>
69c013dc:	25445998 	addiu	a0,t2,22936
69c013e0:	3c0969c0 	lui	t1,0x69c0
69c013e4:	0e7008e4 	jal	69c02390 <sys_pm_set_clk_domain>
69c013e8:	25245990 	addiu	a0,t1,22928
69c013ec:	240807e1 	li	t0,2017
69c013f0:	27a50018 	addiu	a1,sp,24
69c013f4:	02002021 	move	a0,s0
69c013f8:	0e70091d 	jal	69c02474 <send_async_msg>
69c013fc:	afa80018 	sw	t0,24(sp)
69c01400:	0e701425 	jal	69c05094 <pthread_self>
69c01404:	27a40828 	addiu	a0,sp,2088
69c01408:	8fa40828 	lw	a0,2088(sp)
69c0140c:	27a50830 	addiu	a1,sp,2096
69c01410:	0e70141c 	jal	69c05070 <pthread_getschedparam>
69c01414:	27a60834 	addiu	a2,sp,2100
69c01418:	8fa70834 	lw	a3,2100(sp)
69c0141c:	27a4082c 	addiu	a0,sp,2092
69c01420:	24e60001 	addiu	a2,a3,1
69c01424:	0e701425 	jal	69c05094 <pthread_self>
69c01428:	afa60834 	sw	a2,2100(sp)
69c0142c:	8fa4082c 	lw	a0,2092(sp)
69c01430:	8fa50830 	lw	a1,2096(sp)
69c01434:	0e70141f 	jal	69c0507c <pthread_setschedparam>
69c01438:	27a60834 	addiu	a2,sp,2100
69c0143c:	1000ff96 	b	69c01298 <_config_msg_cb+0x394>
69c01440:	24030004 	li	v1,4
69c01444:	0e7008f9 	jal	69c023e4 <sys_get_media_dir>
69c01448:	24050013 	li	a1,19
69c0144c:	00402021 	move	a0,v0
69c01450:	3c0269c0 	lui	v0,0x69c0
69c01454:	0e7008e1 	jal	69c02384 <sys_check_media_dir>
69c01458:	24455f74 	addiu	a1,v0,24436
69c0145c:	1000ffc8 	b	69c01380 <_config_msg_cb+0x47c>
69c01460:	3c0369c0 	lui	v1,0x69c0
69c01464:	240807d4 	li	t0,2004
69c01468:	02202021 	move	a0,s1
69c0146c:	02002821 	move	a1,s0
69c01470:	24060400 	li	a2,1024
69c01474:	0e7014a8 	jal	69c052a0 <strncpy>
69c01478:	afa80018 	sw	t0,24(sp)
69c0147c:	02603021 	move	a2,s3
69c01480:	02402021 	move	a0,s2
69c01484:	27a50018 	addiu	a1,sp,24
69c01488:	0e700917 	jal	69c0245c <send_sync_msg>
69c0148c:	00003821 	move	a3,zero
69c01490:	24030005 	li	v1,5
69c01494:	3c0669c1 	lui	a2,0x69c1
69c01498:	1000fead 	b	69c00f50 <_config_msg_cb+0x4c>
69c0149c:	acc38d3c 	sw	v1,-29380(a2)
69c014a0:	10700077 	beq	v1,s0,69c01680 <_config_msg_cb+0x77c>
69c014a4:	00000000 	nop
69c014a8:	8e278d2c 	lw	a3,-29396(s1)
69c014ac:	00f04026 	xor	t0,a3,s0
69c014b0:	0008380a 	movz	a3,zero,t0
69c014b4:	0e7008ed 	jal	69c023b4 <sys_get_main_disk>
69c014b8:	ae278d2c 	sw	a3,-29396(s1)
69c014bc:	1050004c 	beq	v0,s0,69c015f0 <_config_msg_cb+0x6ec>
69c014c0:	3c0d69c0 	lui	t5,0x69c0
69c014c4:	25b460bc 	addiu	s4,t5,24764
69c014c8:	240c07dd 	li	t4,2013
69c014cc:	27a4001c 	addiu	a0,sp,28
69c014d0:	02802821 	move	a1,s4
69c014d4:	0e70149d 	jal	69c05274 <strcpy>
69c014d8:	afac0018 	sw	t4,24(sp)
69c014dc:	02802021 	move	a0,s4
69c014e0:	0e70091d 	jal	69c02474 <send_async_msg>
69c014e4:	27a50018 	addiu	a1,sp,24
69c014e8:	24020003 	li	v0,3
69c014ec:	1000fe98 	b	69c00f50 <_config_msg_cb+0x4c>
69c014f0:	aea28d3c 	sw	v0,-29380(s5)
69c014f4:	3c0d69c0 	lui	t5,0x69c0
69c014f8:	27b1001c 	addiu	s1,sp,28
69c014fc:	3c1469c0 	lui	s4,0x69c0
69c01500:	25a5611c 	addiu	a1,t5,24860
69c01504:	02202021 	move	a0,s1
69c01508:	240c07d2 	li	t4,2002
69c0150c:	24060400 	li	a2,1024
69c01510:	269260d8 	addiu	s2,s4,24792
69c01514:	27b00420 	addiu	s0,sp,1056
69c01518:	0e7014a8 	jal	69c052a0 <strncpy>
69c0151c:	afac0018 	sw	t4,24(sp)
69c01520:	02402021 	move	a0,s2
69c01524:	27a50018 	addiu	a1,sp,24
69c01528:	02003021 	move	a2,s0
69c0152c:	0e700917 	jal	69c0245c <send_sync_msg>
69c01530:	00003821 	move	a3,zero
69c01534:	1000ff33 	b	69c01204 <_config_msg_cb+0x300>
69c01538:	3c0269c0 	lui	v0,0x69c0
69c0153c:	240b07d1 	li	t3,2001
69c01540:	24060400 	li	a2,1024
69c01544:	02802021 	move	a0,s4
69c01548:	00002821 	move	a1,zero
69c0154c:	0e701570 	jal	69c055c0 <memset>
69c01550:	afab0018 	sw	t3,24(sp)
69c01554:	3c0a69c0 	lui	t2,0x69c0
69c01558:	25456164 	addiu	a1,t2,24932
69c0155c:	0e70149d 	jal	69c05274 <strcpy>
69c01560:	02802021 	move	a0,s4
69c01564:	3c0969c0 	lui	t1,0x69c0
69c01568:	252460d8 	addiu	a0,t1,24792
69c0156c:	0e70091d 	jal	69c02474 <send_async_msg>
69c01570:	27a50018 	addiu	a1,sp,24
69c01574:	24030007 	li	v1,7
69c01578:	1000fe75 	b	69c00f50 <_config_msg_cb+0x4c>
69c0157c:	aea38d3c 	sw	v1,-29380(s5)
69c01580:	3c1f69c0 	lui	ra,0x69c0
69c01584:	27b2001c 	addiu	s2,sp,28
69c01588:	27e5611c 	addiu	a1,ra,24860
69c0158c:	241107d2 	li	s1,2002
69c01590:	02402021 	move	a0,s2
69c01594:	24060400 	li	a2,1024
69c01598:	0e7014a8 	jal	69c052a0 <strncpy>
69c0159c:	afb10018 	sw	s1,24(sp)
69c015a0:	3c1969c0 	lui	t9,0x69c0
69c015a4:	273060d8 	addiu	s0,t9,24792
69c015a8:	27b40420 	addiu	s4,sp,1056
69c015ac:	02803021 	move	a2,s4
69c015b0:	00003821 	move	a3,zero
69c015b4:	02002021 	move	a0,s0
69c015b8:	0e700917 	jal	69c0245c <send_sync_msg>
69c015bc:	27a50018 	addiu	a1,sp,24
69c015c0:	3c1869c0 	lui	t8,0x69c0
69c015c4:	2705618c 	addiu	a1,t8,24972
69c015c8:	02402021 	move	a0,s2
69c015cc:	0e70149d 	jal	69c05274 <strcpy>
69c015d0:	afb10018 	sw	s1,24(sp)
69c015d4:	02002021 	move	a0,s0
69c015d8:	02803021 	move	a2,s4
69c015dc:	27a50018 	addiu	a1,sp,24
69c015e0:	0e700917 	jal	69c0245c <send_sync_msg>
69c015e4:	00003821 	move	a3,zero
69c015e8:	1000ff5d 	b	69c01360 <_config_msg_cb+0x45c>
69c015ec:	24020002 	li	v0,2
69c015f0:	24040001 	li	a0,1
69c015f4:	0e7008f9 	jal	69c023e4 <sys_get_media_dir>
69c015f8:	24050013 	li	a1,19
69c015fc:	3c0469c0 	lui	a0,0x69c0
69c01600:	24855f74 	addiu	a1,a0,24436
69c01604:	0e7008e1 	jal	69c02384 <sys_check_media_dir>
69c01608:	00402021 	move	a0,v0
69c0160c:	3c0b69c0 	lui	t3,0x69c0
69c01610:	256561b4 	addiu	a1,t3,25012
69c01614:	240a07d2 	li	t2,2002
69c01618:	27a4001c 	addiu	a0,sp,28
69c0161c:	0e70149d 	jal	69c05274 <strcpy>
69c01620:	afaa0018 	sw	t2,24(sp)
69c01624:	3c0969c0 	lui	t1,0x69c0
69c01628:	252460d8 	addiu	a0,t1,24792
69c0162c:	27a50018 	addiu	a1,sp,24
69c01630:	27a60420 	addiu	a2,sp,1056
69c01634:	0e700917 	jal	69c0245c <send_sync_msg>
69c01638:	00003821 	move	a3,zero
69c0163c:	1000ffab 	b	69c014ec <_config_msg_cb+0x5e8>
69c01640:	24020003 	li	v0,3
69c01644:	3c1869c0 	lui	t8,0x69c0
69c01648:	241007d2 	li	s0,2002
69c0164c:	3c1169c0 	lui	s1,0x69c0
69c01650:	270560f4 	addiu	a1,t8,24820
69c01654:	27a4001c 	addiu	a0,sp,28
69c01658:	afb00018 	sw	s0,24(sp)
69c0165c:	0e70149d 	jal	69c05274 <strcpy>
69c01660:	263060d8 	addiu	s0,s1,24792
69c01664:	02002021 	move	a0,s0
69c01668:	27a50018 	addiu	a1,sp,24
69c0166c:	27a60420 	addiu	a2,sp,1056
69c01670:	0e700917 	jal	69c0245c <send_sync_msg>
69c01674:	00003821 	move	a3,zero
69c01678:	1000ff57 	b	69c013d8 <_config_msg_cb+0x4d4>
69c0167c:	3c0a69c0 	lui	t2,0x69c0
69c01680:	0e7000b2 	jal	69c002c8 <set_config_upgrade_flag>
69c01684:	00000000 	nop
69c01688:	1000ff88 	b	69c014ac <_config_msg_cb+0x5a8>
69c0168c:	8e278d2c 	lw	a3,-29396(s1)

69c01690 <main>:
69c01690:	27bdef68 	addiu	sp,sp,-4248
69c01694:	afb11074 	sw	s1,4212(sp)
69c01698:	00808821 	move	s1,a0
69c0169c:	27a41030 	addiu	a0,sp,4144
69c016a0:	afbf1094 	sw	ra,4244(sp)
69c016a4:	afb7108c 	sw	s7,4236(sp)
69c016a8:	afb21078 	sw	s2,4216(sp)
69c016ac:	afbe1090 	sw	s8,4240(sp)
69c016b0:	00a09021 	move	s2,a1
69c016b4:	afb61088 	sw	s6,4232(sp)
69c016b8:	afb51084 	sw	s5,4228(sp)
69c016bc:	afb41080 	sw	s4,4224(sp)
69c016c0:	afb3107c 	sw	s3,4220(sp)
69c016c4:	0e701425 	jal	69c05094 <pthread_self>
69c016c8:	afb01070 	sw	s0,4208(sp)
69c016cc:	8fa41030 	lw	a0,4144(sp)
69c016d0:	27a51060 	addiu	a1,sp,4192
69c016d4:	0e70141c 	jal	69c05070 <pthread_getschedparam>
69c016d8:	27a61064 	addiu	a2,sp,4196
69c016dc:	8fa31064 	lw	v1,4196(sp)
69c016e0:	27a41034 	addiu	a0,sp,4148
69c016e4:	2462ffff 	addiu	v0,v1,-1
69c016e8:	0e701425 	jal	69c05094 <pthread_self>
69c016ec:	afa21064 	sw	v0,4196(sp)
69c016f0:	8fa41034 	lw	a0,4148(sp)
69c016f4:	8fa51060 	lw	a1,4192(sp)
69c016f8:	0e70141f 	jal	69c0507c <pthread_setschedparam>
69c016fc:	27a61064 	addiu	a2,sp,4196
69c01700:	3c0469c0 	lui	a0,0x69c0
69c01704:	248461dc 	addiu	a0,a0,25052
69c01708:	0e701626 	jal	69c05898 <dlopen>
69c0170c:	24050002 	li	a1,2
69c01710:	3c1769c1 	lui	s7,0x69c1
69c01714:	144001f4 	bnez	v0,69c01ee8 <main+0x858>
69c01718:	aee28d4c 	sw	v0,-29364(s7)
69c0171c:	0e701410 	jal	69c05040 <__errno>
69c01720:	00000000 	nop
69c01724:	0e701407 	jal	69c0501c <getpid>
69c01728:	00408021 	move	s0,v0
69c0172c:	3c0669c0 	lui	a2,0x69c0
69c01730:	3c0769c0 	lui	a3,0x69c0
69c01734:	8e050000 	lw	a1,0(s0)
69c01738:	24c461f8 	addiu	a0,a2,25080
69c0173c:	24e75f5c 	addiu	a3,a3,24412
69c01740:	00403021 	move	a2,v0
69c01744:	24030068 	li	v1,104
69c01748:	3c0b69c0 	lui	t3,0x69c0
69c0174c:	256a5a20 	addiu	t2,t3,23072
69c01750:	afa30010 	sw	v1,16(sp)
69c01754:	0e7015f9 	jal	69c057e4 <printf>
69c01758:	afaa0014 	sw	t2,20(sp)
69c0175c:	02202021 	move	a0,s1
69c01760:	02402821 	move	a1,s2
69c01764:	0e70090e 	jal	69c02438 <applib_init>
69c01768:	24060001 	li	a2,1
69c0176c:	3c0569c0 	lui	a1,0x69c0
69c01770:	24b36748 	addiu	s3,a1,26440
69c01774:	8e640000 	lw	a0,0(s3)
69c01778:	0e701620 	jal	69c05880 <insmod>
69c0177c:	00002821 	move	a1,zero
69c01780:	3c0669c0 	lui	a2,0x69c0
69c01784:	24c45d18 	addiu	a0,a2,23832
69c01788:	24052000 	li	a1,8192
69c0178c:	0e701602 	jal	69c05808 <sys_mknod>
69c01790:	24060200 	li	a2,512
69c01794:	3c0769c0 	lui	a3,0x69c0
69c01798:	24e3674c 	addiu	v1,a3,26444
69c0179c:	8c640000 	lw	a0,0(v1)
69c017a0:	00002821 	move	a1,zero
69c017a4:	0e701620 	jal	69c05880 <insmod>
69c017a8:	3c1069c0 	lui	s0,0x69c0
69c017ac:	26045c88 	addiu	a0,s0,23688
69c017b0:	24061d00 	li	a2,7424
69c017b4:	0e701602 	jal	69c05808 <sys_mknod>
69c017b8:	24052000 	li	a1,8192
69c017bc:	3c0469c0 	lui	a0,0x69c0
69c017c0:	24826750 	addiu	v0,a0,26448
69c017c4:	8c440000 	lw	a0,0(v0)
69c017c8:	0e701620 	jal	69c05880 <insmod>
69c017cc:	00002821 	move	a1,zero
69c017d0:	3c1f69c0 	lui	ra,0x69c0
69c017d4:	27e4624c 	addiu	a0,ra,25164
69c017d8:	3406f000 	li	a2,0xf000
69c017dc:	24052000 	li	a1,8192
69c017e0:	0e701602 	jal	69c05808 <sys_mknod>
69c017e4:	3c1e69c0 	lui	s8,0x69c0
69c017e8:	27c46258 	addiu	a0,s8,25176
69c017ec:	0e701620 	jal	69c05880 <insmod>
69c017f0:	00002821 	move	a1,zero
69c017f4:	3c1969c0 	lui	t9,0x69c0
69c017f8:	27246260 	addiu	a0,t9,25184
69c017fc:	3406ff00 	li	a2,0xff00
69c01800:	0e701602 	jal	69c05808 <sys_mknod>
69c01804:	24052000 	li	a1,8192
69c01808:	3c1869c0 	lui	t8,0x69c0
69c0180c:	27166754 	addiu	s6,t8,26452
69c01810:	8ec40000 	lw	a0,0(s6)
69c01814:	00002821 	move	a1,zero
69c01818:	0e701620 	jal	69c05880 <insmod>
69c0181c:	3c1569c0 	lui	s5,0x69c0
69c01820:	24061400 	li	a2,5120
69c01824:	26a46274 	addiu	a0,s5,25204
69c01828:	0e701602 	jal	69c05808 <sys_mknod>
69c0182c:	24052000 	li	a1,8192
69c01830:	3c0f69c0 	lui	t7,0x69c0
69c01834:	25ee6758 	addiu	t6,t7,26456
69c01838:	8dc40000 	lw	a0,0(t6)
69c0183c:	0e701620 	jal	69c05880 <insmod>
69c01840:	00002821 	move	a1,zero
69c01844:	3c0d69c0 	lui	t5,0x69c0
69c01848:	25a4628c 	addiu	a0,t5,25228
69c0184c:	24052000 	li	a1,8192
69c01850:	0e701602 	jal	69c05808 <sys_mknod>
69c01854:	3c060001 	lui	a2,0x1
69c01858:	3c0c69c0 	lui	t4,0x69c0
69c0185c:	0e701635 	jal	69c058d4 <kernel_sym>
69c01860:	25846298 	addiu	a0,t4,25240
69c01864:	2c52b1e1 	sltiu	s2,v0,-19999
69c01868:	3a510001 	xori	s1,s2,0x1
69c0186c:	16200214 	bnez	s1,69c020c0 <main+0xa30>
69c01870:	00408021 	move	s0,v0
69c01874:	0200f809 	jalr	s0
69c01878:	00000000 	nop
69c0187c:	0e7001b9 	jal	69c006e4 <config_fb_open>
69c01880:	00000000 	nop
69c01884:	3c0b69c0 	lui	t3,0x69c0
69c01888:	0e701635 	jal	69c058d4 <kernel_sym>
69c0188c:	256462b0 	addiu	a0,t3,25264
69c01890:	2c4ab1e1 	sltiu	t2,v0,-19999
69c01894:	39540001 	xori	s4,t2,0x1
69c01898:	168001e4 	bnez	s4,69c0202c <main+0x99c>
69c0189c:	00408021 	move	s0,v0
69c018a0:	0200f809 	jalr	s0
69c018a4:	3c1669c1 	lui	s6,0x69c1
69c018a8:	3c0d69c0 	lui	t5,0x69c0
69c018ac:	0e7008e4 	jal	69c02390 <sys_pm_set_clk_domain>
69c018b0:	25a45998 	addiu	a0,t5,22936
69c018b4:	8ecc8d40 	lw	t4,-29376(s6)
69c018b8:	118001eb 	beqz	t4,69c02068 <main+0x9d8>
69c018bc:	3c0e69c0 	lui	t6,0x69c0
69c018c0:	3c1369c0 	lui	s3,0x69c0
69c018c4:	2666675c 	addiu	a2,s3,26460
69c018c8:	8cc40000 	lw	a0,0(a2)
69c018cc:	24110001 	li	s1,1
69c018d0:	00002821 	move	a1,zero
69c018d4:	0e701620 	jal	69c05880 <insmod>
69c018d8:	afb11068 	sw	s1,4200(sp)
69c018dc:	3c0769c0 	lui	a3,0x69c0
69c018e0:	24e462d8 	addiu	a0,a3,25304
69c018e4:	3406e800 	li	a2,0xe800
69c018e8:	0e701602 	jal	69c05808 <sys_mknod>
69c018ec:	24052000 	li	a1,8192
69c018f0:	3c0469c0 	lui	a0,0x69c0
69c018f4:	24836760 	addiu	v1,a0,26464
69c018f8:	8c640000 	lw	a0,0(v1)
69c018fc:	0e701620 	jal	69c05880 <insmod>
69c01900:	00002821 	move	a1,zero
69c01904:	3c0269c0 	lui	v0,0x69c0
69c01908:	3406ec00 	li	a2,0xec00
69c0190c:	244462f0 	addiu	a0,v0,25328
69c01910:	0e701602 	jal	69c05808 <sys_mknod>
69c01914:	24052000 	li	a1,8192
69c01918:	3c1f69c0 	lui	ra,0x69c0
69c0191c:	27f06764 	addiu	s0,ra,26468
69c01920:	8e040000 	lw	a0,0(s0)
69c01924:	00002821 	move	a1,zero
69c01928:	0e701620 	jal	69c05880 <insmod>
69c0192c:	3c1e69c0 	lui	s8,0x69c0
69c01930:	27c46308 	addiu	a0,s8,25352
69c01934:	3406ef00 	li	a2,0xef00
69c01938:	0e701602 	jal	69c05808 <sys_mknod>
69c0193c:	24052000 	li	a1,8192
69c01940:	3c1969c0 	lui	t9,0x69c0
69c01944:	27386768 	addiu	t8,t9,26472
69c01948:	8f040000 	lw	a0,0(t8)
69c0194c:	00002821 	move	a1,zero
69c01950:	0e701620 	jal	69c05880 <insmod>
69c01954:	3c1569c0 	lui	s5,0x69c0
69c01958:	26a46318 	addiu	a0,s5,25368
69c0195c:	3406e600 	li	a2,0xe600
69c01960:	0e701602 	jal	69c05808 <sys_mknod>
69c01964:	24052000 	li	a1,8192
69c01968:	3c0f69c0 	lui	t7,0x69c0
69c0196c:	25ee676c 	addiu	t6,t7,26476
69c01970:	8dc40000 	lw	a0,0(t6)
69c01974:	0e701620 	jal	69c05880 <insmod>
69c01978:	00002821 	move	a1,zero
69c0197c:	3c0d69c0 	lui	t5,0x69c0
69c01980:	25a46330 	addiu	a0,t5,25392
69c01984:	3406e500 	li	a2,0xe500
69c01988:	0e701602 	jal	69c05808 <sys_mknod>
69c0198c:	24052000 	li	a1,8192
69c01990:	3c0c69c0 	lui	t4,0x69c0
69c01994:	25926770 	addiu	s2,t4,26480
69c01998:	8e440000 	lw	a0,0(s2)
69c0199c:	0e701620 	jal	69c05880 <insmod>
69c019a0:	00002821 	move	a1,zero
69c019a4:	3c0b69c0 	lui	t3,0x69c0
69c019a8:	2564634c 	addiu	a0,t3,25420
69c019ac:	3406ed00 	li	a2,0xed00
69c019b0:	0e701602 	jal	69c05808 <sys_mknod>
69c019b4:	24052000 	li	a1,8192
69c019b8:	3c0a69c0 	lui	t2,0x69c0
69c019bc:	25446358 	addiu	a0,t2,25432
69c019c0:	00002821 	move	a1,zero
69c019c4:	0e701620 	jal	69c05880 <insmod>
69c019c8:	3c1469c0 	lui	s4,0x69c0
69c019cc:	26845e3c 	addiu	a0,s4,24124
69c019d0:	3406f600 	li	a2,0xf600
69c019d4:	0e701602 	jal	69c05808 <sys_mknod>
69c019d8:	24052000 	li	a1,8192
69c019dc:	3c0969c0 	lui	t1,0x69c0
69c019e0:	25246364 	addiu	a0,t1,25444
69c019e4:	0e701620 	jal	69c05880 <insmod>
69c019e8:	00002821 	move	a1,zero
69c019ec:	3c0869c0 	lui	t0,0x69c0
69c019f0:	2504636c 	addiu	a0,t0,25452
69c019f4:	3406f100 	li	a2,0xf100
69c019f8:	0e701602 	jal	69c05808 <sys_mknod>
69c019fc:	24052000 	li	a1,8192
69c01a00:	3c0569c0 	lui	a1,0x69c0
69c01a04:	24b36774 	addiu	s3,a1,26484
69c01a08:	8e640000 	lw	a0,0(s3)
69c01a0c:	0e701620 	jal	69c05880 <insmod>
69c01a10:	00002821 	move	a1,zero
69c01a14:	3c0669c0 	lui	a2,0x69c0
69c01a18:	24c46384 	addiu	a0,a2,25476
69c01a1c:	24052000 	li	a1,8192
69c01a20:	0e701602 	jal	69c05808 <sys_mknod>
69c01a24:	3406fe00 	li	a2,0xfe00
69c01a28:	3c0769c0 	lui	a3,0x69c0
69c01a2c:	24e46390 	addiu	a0,a3,25488
69c01a30:	0e701620 	jal	69c05880 <insmod>
69c01a34:	00002821 	move	a1,zero
69c01a38:	3c0369c0 	lui	v1,0x69c0
69c01a3c:	2464639c 	addiu	a0,v1,25500
69c01a40:	3406f300 	li	a2,0xf300
69c01a44:	0e701602 	jal	69c05808 <sys_mknod>
69c01a48:	24052000 	li	a1,8192
69c01a4c:	3c0469c0 	lui	a0,0x69c0
69c01a50:	24826778 	addiu	v0,a0,26488
69c01a54:	8c440000 	lw	a0,0(v0)
69c01a58:	0e701620 	jal	69c05880 <insmod>
69c01a5c:	27a51068 	addiu	a1,sp,4200
69c01a60:	3c1069c0 	lui	s0,0x69c0
69c01a64:	3c1f69c0 	lui	ra,0x69c0
69c01a68:	27e463c4 	addiu	a0,ra,25540
69c01a6c:	3406e700 	li	a2,0xe700
69c01a70:	24052000 	li	a1,8192
69c01a74:	0e701602 	jal	69c05808 <sys_mknod>
69c01a78:	261e677c 	addiu	s8,s0,26492
69c01a7c:	8fc40000 	lw	a0,0(s8)
69c01a80:	0e701620 	jal	69c05880 <insmod>
69c01a84:	00002821 	move	a1,zero
69c01a88:	3c1969c0 	lui	t9,0x69c0
69c01a8c:	272463d0 	addiu	a0,t9,25552
69c01a90:	3406fa00 	li	a2,0xfa00
69c01a94:	0e701602 	jal	69c05808 <sys_mknod>
69c01a98:	24052000 	li	a1,8192
69c01a9c:	8fb81040 	lw	t8,4160(sp)
69c01aa0:	3c1569c0 	lui	s5,0x69c0
69c01aa4:	370e0007 	ori	t6,t8,0x7
69c01aa8:	240ffff7 	li	t7,-9
69c01aac:	26be63d8 	addiu	s8,s5,25560
69c01ab0:	01cf9024 	and	s2,t6,t7
69c01ab4:	240d01f4 	li	t5,500
69c01ab8:	240c0064 	li	t4,100
69c01abc:	03c02021 	move	a0,s8
69c01ac0:	27a51038 	addiu	a1,sp,4152
69c01ac4:	a7ad103c 	sh	t5,4156(sp)
69c01ac8:	a7ac103e 	sh	t4,4158(sp)
69c01acc:	afb21040 	sw	s2,4160(sp)
69c01ad0:	0e701620 	jal	69c05880 <insmod>
69c01ad4:	afb11038 	sw	s1,4152(sp)
69c01ad8:	3c0b69c0 	lui	t3,0x69c0
69c01adc:	25645d20 	addiu	a0,t3,23840
69c01ae0:	24052000 	li	a1,8192
69c01ae4:	0e701602 	jal	69c05808 <sys_mknod>
69c01ae8:	24060a00 	li	a2,2560
69c01aec:	3c0a69c0 	lui	t2,0x69c0
69c01af0:	254463e4 	addiu	a0,t2,25572
69c01af4:	24052000 	li	a1,8192
69c01af8:	24060d00 	li	a2,3328
69c01afc:	0e701602 	jal	69c05808 <sys_mknod>
69c01b00:	3c1469c0 	lui	s4,0x69c0
69c01b04:	268463f4 	addiu	a0,s4,25588
69c01b08:	24052000 	li	a1,8192
69c01b0c:	0e701602 	jal	69c05808 <sys_mknod>
69c01b10:	24060d00 	li	a2,3328
69c01b14:	3c0969c0 	lui	t1,0x69c0
69c01b18:	25246400 	addiu	a0,t1,25600
69c01b1c:	24052000 	li	a1,8192
69c01b20:	0e701602 	jal	69c05808 <sys_mknod>
69c01b24:	24063d00 	li	a2,15616
69c01b28:	3c0869c0 	lui	t0,0x69c0
69c01b2c:	2504640c 	addiu	a0,t0,25612
69c01b30:	24052000 	li	a1,8192
69c01b34:	0e701602 	jal	69c05808 <sys_mknod>
69c01b38:	24063c00 	li	a2,15360
69c01b3c:	3c0569c0 	lui	a1,0x69c0
69c01b40:	24a46418 	addiu	a0,a1,25624
69c01b44:	3406f800 	li	a2,0xf800
69c01b48:	24052000 	li	a1,8192
69c01b4c:	0e701602 	jal	69c05808 <sys_mknod>
69c01b50:	3c1369c0 	lui	s3,0x69c0
69c01b54:	26646428 	addiu	a0,s3,25640
69c01b58:	24052000 	li	a1,8192
69c01b5c:	0e701602 	jal	69c05808 <sys_mknod>
69c01b60:	3406fc00 	li	a2,0xfc00
69c01b64:	3c0669c0 	lui	a2,0x69c0
69c01b68:	24c46434 	addiu	a0,a2,25652
69c01b6c:	24052000 	li	a1,8192
69c01b70:	0e701602 	jal	69c05808 <sys_mknod>
69c01b74:	24060c00 	li	a2,3072
69c01b78:	3c0769c0 	lui	a3,0x69c0
69c01b7c:	24e46440 	addiu	a0,a3,25664
69c01b80:	24052000 	li	a1,8192
69c01b84:	0e701602 	jal	69c05808 <sys_mknod>
69c01b88:	24060d00 	li	a2,3328
69c01b8c:	3c0369c0 	lui	v1,0x69c0
69c01b90:	2464644c 	addiu	a0,v1,25676
69c01b94:	24052000 	li	a1,8192
69c01b98:	0e701602 	jal	69c05808 <sys_mknod>
69c01b9c:	3406fb00 	li	a2,0xfb00
69c01ba0:	3c0469c0 	lui	a0,0x69c0
69c01ba4:	24846458 	addiu	a0,a0,25688
69c01ba8:	24052000 	li	a1,8192
69c01bac:	0e701602 	jal	69c05808 <sys_mknod>
69c01bb0:	3406fd00 	li	a2,0xfd00
69c01bb4:	0e700214 	jal	69c00850 <hdmi_monitor_device_open>
69c01bb8:	00000000 	nop
69c01bbc:	0e700248 	jal	69c00920 <sound_device_open>
69c01bc0:	00000000 	nop
69c01bc4:	0e7001ec 	jal	69c007b0 <conifg_fb_set_display_num>
69c01bc8:	00000000 	nop
69c01bcc:	0e700008 	jal	69c00020 <get_sys_configs>
69c01bd0:	00000000 	nop
69c01bd4:	0e70008b 	jal	69c0022c <restore_system_setting>
69c01bd8:	00000000 	nop
69c01bdc:	0e70034d 	jal	69c00d34 <_set_default_font>
69c01be0:	00000000 	nop
69c01be4:	3c0269c1 	lui	v0,0x69c1
69c01be8:	8c5f8d28 	lw	ra,-29400(v0)
69c01bec:	13f10160 	beq	ra,s1,69c02170 <main+0xae0>
69c01bf0:	3c1469c0 	lui	s4,0x69c0
69c01bf4:	269260bc 	addiu	s2,s4,24764
69c01bf8:	27b40424 	addiu	s4,sp,1060
69c01bfc:	3c0b69c1 	lui	t3,0x69c1
69c01c00:	240a07dd 	li	t2,2013
69c01c04:	02802021 	move	a0,s4
69c01c08:	02402821 	move	a1,s2
69c01c0c:	27b50420 	addiu	s5,sp,1056
69c01c10:	ad718d3c 	sw	s1,-29380(t3)
69c01c14:	afaa0420 	sw	t2,1056(sp)
69c01c18:	0e70149d 	jal	69c05274 <strcpy>
69c01c1c:	3c1069c1 	lui	s0,0x69c1
69c01c20:	02402021 	move	a0,s2
69c01c24:	0e70091d 	jal	69c02474 <send_async_msg>
69c01c28:	02a02821 	move	a1,s5
69c01c2c:	0e700298 	jal	69c00a60 <mount_flash_disk>
69c01c30:	00000000 	nop
69c01c34:	8e038d30 	lw	v1,-29392(s0)
69c01c38:	240c0001 	li	t4,1
69c01c3c:	106c0163 	beq	v1,t4,69c021cc <main+0xb3c>
69c01c40:	27b20c30 	addiu	s2,sp,3120
69c01c44:	54600006 	bnezl	v1,69c01c60 <main+0x5d0>
69c01c48:	3c1569c0 	lui	s5,0x69c0
69c01c4c:	3c1969c1 	lui	t9,0x69c1
69c01c50:	8f388d2c 	lw	t8,-29396(t9)
69c01c54:	130000b7 	beqz	t8,69c01f34 <main+0x8a4>
69c01c58:	3c1f69c1 	lui	ra,0x69c1
69c01c5c:	3c1569c0 	lui	s5,0x69c0
69c01c60:	0e700923 	jal	69c0248c <register_sys_dispatcher>
69c01c64:	26a40f04 	addiu	a0,s5,3844
69c01c68:	10000003 	b	69c01c78 <main+0x5e8>
69c01c6c:	24100001 	li	s0,1
69c01c70:	0e700920 	jal	69c02480 <dispatch_msg>
69c01c74:	00000000 	nop
69c01c78:	0e700914 	jal	69c02450 <get_msg>
69c01c7c:	27a40018 	addiu	a0,sp,24
69c01c80:	1050fffb 	beq	v0,s0,69c01c70 <main+0x5e0>
69c01c84:	27a40018 	addiu	a0,sp,24
69c01c88:	0e7003af 	jal	69c00ebc <_unset_default_font>
69c01c8c:	00000000 	nop
69c01c90:	0e7000f0 	jal	69c003c0 <config_lcd_shutoff>
69c01c94:	00000000 	nop
69c01c98:	0e7015fc 	jal	69c057f0 <mdelay>
69c01c9c:	240400c8 	li	a0,200
69c01ca0:	0e700277 	jal	69c009dc <sound_device_close>
69c01ca4:	00000000 	nop
69c01ca8:	0e700237 	jal	69c008dc <hdmi_monitor_device_close>
69c01cac:	00000000 	nop
69c01cb0:	0e700208 	jal	69c00820 <config_fb_close>
69c01cb4:	00000000 	nop
69c01cb8:	0e70007b 	jal	69c001ec <store_system_setting>
69c01cbc:	00000000 	nop
69c01cc0:	0e7000bd 	jal	69c002f4 <writeback_config>
69c01cc4:	00000000 	nop
69c01cc8:	8ec48d40 	lw	a0,-29376(s6)
69c01ccc:	14800124 	bnez	a0,69c02160 <main+0xad0>
69c01cd0:	00000000 	nop
69c01cd4:	3c1669c0 	lui	s6,0x69c0
69c01cd8:	0e7008e7 	jal	69c0239c <sys_pm_clear_clk_domain>
69c01cdc:	26c45990 	addiu	a0,s6,22928
69c01ce0:	0e700926 	jal	69c02498 <unregister_sys_dispatcher>
69c01ce4:	00000000 	nop
69c01ce8:	0e700911 	jal	69c02444 <applib_quit>
69c01cec:	00000000 	nop
69c01cf0:	8ee48d4c 	lw	a0,-29364(s7)
69c01cf4:	14800116 	bnez	a0,69c02150 <main+0xac0>
69c01cf8:	00000000 	nop
69c01cfc:	3c1769c1 	lui	s7,0x69c1
69c01d00:	26f08d4c 	addiu	s0,s7,-29364
69c01d04:	8e040018 	lw	a0,24(s0)
69c01d08:	1480010d 	bnez	a0,69c02140 <main+0xab0>
69c01d0c:	00000000 	nop
69c01d10:	8e040004 	lw	a0,4(s0)
69c01d14:	14800106 	bnez	a0,69c02130 <main+0xaa0>
69c01d18:	00000000 	nop
69c01d1c:	8e040008 	lw	a0,8(s0)
69c01d20:	148000ff 	bnez	a0,69c02120 <main+0xa90>
69c01d24:	00000000 	nop
69c01d28:	8e04000c 	lw	a0,12(s0)
69c01d2c:	148000f8 	bnez	a0,69c02110 <main+0xa80>
69c01d30:	00000000 	nop
69c01d34:	8e040010 	lw	a0,16(s0)
69c01d38:	148000f1 	bnez	a0,69c02100 <main+0xa70>
69c01d3c:	00000000 	nop
69c01d40:	8e040014 	lw	a0,20(s0)
69c01d44:	148000ea 	bnez	a0,69c020f0 <main+0xa60>
69c01d48:	00000000 	nop
69c01d4c:	8e04001c 	lw	a0,28(s0)
69c01d50:	148000e3 	bnez	a0,69c020e0 <main+0xa50>
69c01d54:	00000000 	nop
69c01d58:	0e701638 	jal	69c058e0 <os_cpu_save_sr>
69c01d5c:	3c1669c0 	lui	s6,0x69c0
69c01d60:	0e700138 	jal	69c004e0 <config_pm_shutoff>
69c01d64:	26d5676c 	addiu	s5,s6,26476
69c01d68:	3c0569c0 	lui	a1,0x69c0
69c01d6c:	24a46464 	addiu	a0,a1,25700
69c01d70:	0e7015f9 	jal	69c057e4 <printf>
69c01d74:	00002821 	move	a1,zero
69c01d78:	3c0969c0 	lui	t1,0x69c0
69c01d7c:	25245f14 	addiu	a0,t1,24340
69c01d80:	0e701623 	jal	69c0588c <rmmod>
69c01d84:	00002821 	move	a1,zero
69c01d88:	03c02021 	move	a0,s8
69c01d8c:	0e701623 	jal	69c0588c <rmmod>
69c01d90:	00002821 	move	a1,zero
69c01d94:	3c0869c0 	lui	t0,0x69c0
69c01d98:	25066774 	addiu	a2,t0,26484
69c01d9c:	8cc40000 	lw	a0,0(a2)
69c01da0:	3c1e69c0 	lui	s8,0x69c0
69c01da4:	27d76770 	addiu	s7,s8,26480
69c01da8:	0e701623 	jal	69c0588c <rmmod>
69c01dac:	00002821 	move	a1,zero
69c01db0:	8ee40000 	lw	a0,0(s7)
69c01db4:	0e701623 	jal	69c0588c <rmmod>
69c01db8:	00002821 	move	a1,zero
69c01dbc:	8ea40000 	lw	a0,0(s5)
69c01dc0:	0e701623 	jal	69c0588c <rmmod>
69c01dc4:	00002821 	move	a1,zero
69c01dc8:	3c0469c0 	lui	a0,0x69c0
69c01dcc:	24876768 	addiu	a3,a0,26472
69c01dd0:	8ce40000 	lw	a0,0(a3)
69c01dd4:	0e701623 	jal	69c0588c <rmmod>
69c01dd8:	00002821 	move	a1,zero
69c01ddc:	3c0369c0 	lui	v1,0x69c0
69c01de0:	246464ac 	addiu	a0,v1,25772
69c01de4:	0e701623 	jal	69c0588c <rmmod>
69c01de8:	00002821 	move	a1,zero
69c01dec:	3c0269c0 	lui	v0,0x69c0
69c01df0:	24536764 	addiu	s3,v0,26468
69c01df4:	8e640000 	lw	a0,0(s3)
69c01df8:	3c1169c0 	lui	s1,0x69c0
69c01dfc:	26306778 	addiu	s0,s1,26488
69c01e00:	0e701623 	jal	69c0588c <rmmod>
69c01e04:	00002821 	move	a1,zero
69c01e08:	8e040000 	lw	a0,0(s0)
69c01e0c:	00002821 	move	a1,zero
69c01e10:	0e701623 	jal	69c0588c <rmmod>
69c01e14:	3c1269c0 	lui	s2,0x69c0
69c01e18:	265f6760 	addiu	ra,s2,26464
69c01e1c:	8fe40000 	lw	a0,0(ra)
69c01e20:	0e701623 	jal	69c0588c <rmmod>
69c01e24:	00002821 	move	a1,zero
69c01e28:	3c1969c0 	lui	t9,0x69c0
69c01e2c:	2738675c 	addiu	t8,t9,26460
69c01e30:	8f040000 	lw	a0,0(t8)
69c01e34:	0e701623 	jal	69c0588c <rmmod>
69c01e38:	00002821 	move	a1,zero
69c01e3c:	3c0f69c0 	lui	t7,0x69c0
69c01e40:	25ee674c 	addiu	t6,t7,26444
69c01e44:	8dc40000 	lw	a0,0(t6)
69c01e48:	0e701623 	jal	69c0588c <rmmod>
69c01e4c:	00002821 	move	a1,zero
69c01e50:	3c0d69c0 	lui	t5,0x69c0
69c01e54:	25ac6750 	addiu	t4,t5,26448
69c01e58:	8d840000 	lw	a0,0(t4)
69c01e5c:	00002821 	move	a1,zero
69c01e60:	0e701623 	jal	69c0588c <rmmod>
69c01e64:	3c1469c0 	lui	s4,0x69c0
69c01e68:	268b6758 	addiu	t3,s4,26456
69c01e6c:	8d640000 	lw	a0,0(t3)
69c01e70:	0e701623 	jal	69c0588c <rmmod>
69c01e74:	00002821 	move	a1,zero
69c01e78:	3c0a69c0 	lui	t2,0x69c0
69c01e7c:	25456748 	addiu	a1,t2,26440
69c01e80:	8ca40000 	lw	a0,0(a1)
69c01e84:	0e701623 	jal	69c0588c <rmmod>
69c01e88:	00002821 	move	a1,zero
69c01e8c:	3c0969c0 	lui	t1,0x69c0
69c01e90:	25286754 	addiu	t0,t1,26452
69c01e94:	8d040000 	lw	a0,0(t0)
69c01e98:	0e701623 	jal	69c0588c <rmmod>
69c01e9c:	00002821 	move	a1,zero
69c01ea0:	3c0669c0 	lui	a2,0x69c0
69c01ea4:	24de677c 	addiu	s8,a2,26492
69c01ea8:	8fc40000 	lw	a0,0(s8)
69c01eac:	0e701623 	jal	69c0588c <rmmod>
69c01eb0:	00002821 	move	a1,zero
69c01eb4:	8fbf1094 	lw	ra,4244(sp)
69c01eb8:	8fbe1090 	lw	s8,4240(sp)
69c01ebc:	8fb7108c 	lw	s7,4236(sp)
69c01ec0:	8fb61088 	lw	s6,4232(sp)
69c01ec4:	8fb51084 	lw	s5,4228(sp)
69c01ec8:	8fb41080 	lw	s4,4224(sp)
69c01ecc:	8fb3107c 	lw	s3,4220(sp)
69c01ed0:	8fb21078 	lw	s2,4216(sp)
69c01ed4:	8fb11074 	lw	s1,4212(sp)
69c01ed8:	8fb01070 	lw	s0,4208(sp)
69c01edc:	00001021 	move	v0,zero
69c01ee0:	03e00008 	jr	ra
69c01ee4:	27bd1098 	addiu	sp,sp,4248
69c01ee8:	3c0569c0 	lui	a1,0x69c0
69c01eec:	24a464b8 	addiu	a0,a1,25784
69c01ef0:	0e701626 	jal	69c05898 <dlopen>
69c01ef4:	24050002 	li	a1,2
69c01ef8:	26f08d4c 	addiu	s0,s7,-29364
69c01efc:	14400033 	bnez	v0,69c01fcc <main+0x93c>
69c01f00:	ae020018 	sw	v0,24(s0)
69c01f04:	0e701410 	jal	69c05040 <__errno>
69c01f08:	00000000 	nop
69c01f0c:	0e701407 	jal	69c0501c <getpid>
69c01f10:	00409821 	move	s3,v0
69c01f14:	3c0969c0 	lui	t1,0x69c0
69c01f18:	3c0869c0 	lui	t0,0x69c0
69c01f1c:	8e650000 	lw	a1,0(s3)
69c01f20:	252464c0 	addiu	a0,t1,25792
69c01f24:	00403021 	move	a2,v0
69c01f28:	25075f5c 	addiu	a3,t0,24412
69c01f2c:	1000fe06 	b	69c01748 <main+0xb8>
69c01f30:	24030070 	li	v1,112
69c01f34:	8ff08d20 	lw	s0,-29408(ra)
69c01f38:	5600ff49 	bnezl	s0,69c01c60 <main+0x5d0>
69c01f3c:	3c1569c0 	lui	s5,0x69c0
69c01f40:	3c0769c0 	lui	a3,0x69c0
69c01f44:	24e5611c 	addiu	a1,a3,24860
69c01f48:	24060400 	li	a2,1024
69c01f4c:	241307d2 	li	s3,2002
69c01f50:	02802021 	move	a0,s4
69c01f54:	0e7014a8 	jal	69c052a0 <strncpy>
69c01f58:	afb30420 	sw	s3,1056(sp)
69c01f5c:	3c0469c0 	lui	a0,0x69c0
69c01f60:	249164f8 	addiu	s1,a0,25848
69c01f64:	02202821 	move	a1,s1
69c01f68:	0e70148a 	jal	69c05228 <strcat>
69c01f6c:	02802021 	move	a0,s4
69c01f70:	3c0369c0 	lui	v1,0x69c0
69c01f74:	247060d8 	addiu	s0,v1,24792
69c01f78:	27b20828 	addiu	s2,sp,2088
69c01f7c:	02403021 	move	a2,s2
69c01f80:	00003821 	move	a3,zero
69c01f84:	02002021 	move	a0,s0
69c01f88:	0e700917 	jal	69c0245c <send_sync_msg>
69c01f8c:	02a02821 	move	a1,s5
69c01f90:	3c0269c0 	lui	v0,0x69c0
69c01f94:	02802021 	move	a0,s4
69c01f98:	244560f4 	addiu	a1,v0,24820
69c01f9c:	0e70149d 	jal	69c05274 <strcpy>
69c01fa0:	afb30420 	sw	s3,1056(sp)
69c01fa4:	02802021 	move	a0,s4
69c01fa8:	0e70148a 	jal	69c05228 <strcat>
69c01fac:	02202821 	move	a1,s1
69c01fb0:	02002021 	move	a0,s0
69c01fb4:	02a02821 	move	a1,s5
69c01fb8:	02403021 	move	a2,s2
69c01fbc:	0e700917 	jal	69c0245c <send_sync_msg>
69c01fc0:	00003821 	move	a3,zero
69c01fc4:	1000ff26 	b	69c01c60 <main+0x5d0>
69c01fc8:	3c1569c0 	lui	s5,0x69c0
69c01fcc:	3c0a69c0 	lui	t2,0x69c0
69c01fd0:	25446504 	addiu	a0,t2,25860
69c01fd4:	0e701626 	jal	69c05898 <dlopen>
69c01fd8:	24050002 	li	a1,2
69c01fdc:	10400095 	beqz	v0,69c02234 <main+0xba4>
69c01fe0:	ae020004 	sw	v0,4(s0)
69c01fe4:	3c0d69c0 	lui	t5,0x69c0
69c01fe8:	25a46528 	addiu	a0,t5,25896
69c01fec:	0e701626 	jal	69c05898 <dlopen>
69c01ff0:	24050002 	li	a1,2
69c01ff4:	1440009b 	bnez	v0,69c02264 <main+0xbd4>
69c01ff8:	ae020008 	sw	v0,8(s0)
69c01ffc:	0e701410 	jal	69c05040 <__errno>
69c02000:	00000000 	nop
69c02004:	0e701407 	jal	69c0501c <getpid>
69c02008:	0040a821 	move	s5,v0
69c0200c:	3c0f69c0 	lui	t7,0x69c0
69c02010:	3c0e69c0 	lui	t6,0x69c0
69c02014:	8ea50000 	lw	a1,0(s5)
69c02018:	25e46544 	addiu	a0,t7,25924
69c0201c:	00403021 	move	a2,v0
69c02020:	25c75f5c 	addiu	a3,t6,24412
69c02024:	1000fdc8 	b	69c01748 <main+0xb8>
69c02028:	2403007e 	li	v1,126
69c0202c:	3c1269c0 	lui	s2,0x69c0
69c02030:	3c1169c0 	lui	s1,0x69c0
69c02034:	26445fd0 	addiu	a0,s2,24528
69c02038:	26255f5c 	addiu	a1,s1,24412
69c0203c:	0e7015f9 	jal	69c057e4 <printf>
69c02040:	240600fd 	li	a2,253
69c02044:	0200f809 	jalr	s0
69c02048:	3c1669c1 	lui	s6,0x69c1
69c0204c:	3c0d69c0 	lui	t5,0x69c0
69c02050:	0e7008e4 	jal	69c02390 <sys_pm_set_clk_domain>
69c02054:	25a45998 	addiu	a0,t5,22936
69c02058:	8ecc8d40 	lw	t4,-29376(s6)
69c0205c:	1580fe19 	bnez	t4,69c018c4 <main+0x234>
69c02060:	3c1369c0 	lui	s3,0x69c0
69c02064:	3c0e69c0 	lui	t6,0x69c0
69c02068:	25c462c4 	addiu	a0,t6,25284
69c0206c:	0e701626 	jal	69c05898 <dlopen>
69c02070:	24050002 	li	a1,2
69c02074:	1440fe12 	bnez	v0,69c018c0 <main+0x230>
69c02078:	aec28d40 	sw	v0,-29376(s6)
69c0207c:	0e701410 	jal	69c05040 <__errno>
69c02080:	3c1e69c0 	lui	s8,0x69c0
69c02084:	0e701407 	jal	69c0501c <getpid>
69c02088:	00408021 	move	s0,v0
69c0208c:	3c1569c0 	lui	s5,0x69c0
69c02090:	8e050000 	lw	a1,0(s0)
69c02094:	3c1969c0 	lui	t9,0x69c0
69c02098:	241803d8 	li	t8,984
69c0209c:	26af5a18 	addiu	t7,s5,23064
69c020a0:	27c46580 	addiu	a0,s8,25984
69c020a4:	00403021 	move	a2,v0
69c020a8:	27275f5c 	addiu	a3,t9,24412
69c020ac:	afb80010 	sw	t8,16(sp)
69c020b0:	0e7015f9 	jal	69c057e4 <printf>
69c020b4:	afaf0014 	sw	t7,20(sp)
69c020b8:	1000fe02 	b	69c018c4 <main+0x234>
69c020bc:	3c1369c0 	lui	s3,0x69c0
69c020c0:	3c0969c0 	lui	t1,0x69c0
69c020c4:	3c0869c0 	lui	t0,0x69c0
69c020c8:	25245fd0 	addiu	a0,t1,24528
69c020cc:	25055f5c 	addiu	a1,t0,24412
69c020d0:	0e7015f9 	jal	69c057e4 <printf>
69c020d4:	240600f4 	li	a2,244
69c020d8:	1000fde6 	b	69c01874 <main+0x1e4>
69c020dc:	00000000 	nop
69c020e0:	0e701629 	jal	69c058a4 <dlclose>
69c020e4:	00000000 	nop
69c020e8:	1000ff1b 	b	69c01d58 <main+0x6c8>
69c020ec:	ae00001c 	sw	zero,28(s0)
69c020f0:	0e701629 	jal	69c058a4 <dlclose>
69c020f4:	00000000 	nop
69c020f8:	1000ff14 	b	69c01d4c <main+0x6bc>
69c020fc:	ae000014 	sw	zero,20(s0)
69c02100:	0e701629 	jal	69c058a4 <dlclose>
69c02104:	00000000 	nop
69c02108:	1000ff0d 	b	69c01d40 <main+0x6b0>
69c0210c:	ae000010 	sw	zero,16(s0)
69c02110:	0e701629 	jal	69c058a4 <dlclose>
69c02114:	00000000 	nop
69c02118:	1000ff06 	b	69c01d34 <main+0x6a4>
69c0211c:	ae00000c 	sw	zero,12(s0)
69c02120:	0e701629 	jal	69c058a4 <dlclose>
69c02124:	00000000 	nop
69c02128:	1000feff 	b	69c01d28 <main+0x698>
69c0212c:	ae000008 	sw	zero,8(s0)
69c02130:	0e701629 	jal	69c058a4 <dlclose>
69c02134:	00000000 	nop
69c02138:	1000fef8 	b	69c01d1c <main+0x68c>
69c0213c:	ae000004 	sw	zero,4(s0)
69c02140:	0e701629 	jal	69c058a4 <dlclose>
69c02144:	00000000 	nop
69c02148:	1000fef1 	b	69c01d10 <main+0x680>
69c0214c:	ae000018 	sw	zero,24(s0)
69c02150:	0e701629 	jal	69c058a4 <dlclose>
69c02154:	00000000 	nop
69c02158:	1000fee8 	b	69c01cfc <main+0x66c>
69c0215c:	aee08d4c 	sw	zero,-29364(s7)
69c02160:	0e701629 	jal	69c058a4 <dlclose>
69c02164:	3c1669c0 	lui	s6,0x69c0
69c02168:	1000fedb 	b	69c01cd8 <main+0x648>
69c0216c:	00000000 	nop
69c02170:	3c0969c1 	lui	t1,0x69c1
69c02174:	27b40424 	addiu	s4,sp,1060
69c02178:	3c0569c0 	lui	a1,0x69c0
69c0217c:	ad318d3c 	sw	s1,-29380(t1)
69c02180:	240807d2 	li	t0,2002
69c02184:	24a565bc 	addiu	a1,a1,26044
69c02188:	02802021 	move	a0,s4
69c0218c:	27b50420 	addiu	s5,sp,1056
69c02190:	3c1169c0 	lui	s1,0x69c0
69c02194:	afa80420 	sw	t0,1056(sp)
69c02198:	0e70149d 	jal	69c05274 <strcpy>
69c0219c:	3c1069c1 	lui	s0,0x69c1
69c021a0:	262460d8 	addiu	a0,s1,24792
69c021a4:	02a02821 	move	a1,s5
69c021a8:	27a60828 	addiu	a2,sp,2088
69c021ac:	0e700917 	jal	69c0245c <send_sync_msg>
69c021b0:	00003821 	move	a3,zero
69c021b4:	0e700298 	jal	69c00a60 <mount_flash_disk>
69c021b8:	00000000 	nop
69c021bc:	8e038d30 	lw	v1,-29392(s0)
69c021c0:	240c0001 	li	t4,1
69c021c4:	146cfe9f 	bne	v1,t4,69c01c44 <main+0x5b4>
69c021c8:	27b20c30 	addiu	s2,sp,3120
69c021cc:	3c0d69c0 	lui	t5,0x69c0
69c021d0:	25a465e0 	addiu	a0,t5,26080
69c021d4:	02402821 	move	a1,s2
69c021d8:	0e7015e8 	jal	69c057a0 <get_config>
69c021dc:	24060400 	li	a2,1024
69c021e0:	18400012 	blez	v0,69c0222c <main+0xb9c>
69c021e4:	3c0f69c0 	lui	t7,0x69c0
69c021e8:	3c0e0001 	lui	t6,0x1
69c021ec:	25e45f74 	addiu	a0,t7,24436
69c021f0:	35c50002 	ori	a1,t6,0x2
69c021f4:	0e701449 	jal	69c05124 <open>
69c021f8:	00003021 	move	a2,zero
69c021fc:	0440000b 	bltz	v0,69c0222c <main+0xb9c>
69c02200:	00408821 	move	s1,v0
69c02204:	00402021 	move	a0,v0
69c02208:	24050022 	li	a1,34
69c0220c:	0e701443 	jal	69c0510c <fcntl>
69c02210:	00003021 	move	a2,zero
69c02214:	02202021 	move	a0,s1
69c02218:	02403021 	move	a2,s2
69c0221c:	0e701443 	jal	69c0510c <fcntl>
69c02220:	24050020 	li	a1,32
69c02224:	0e701440 	jal	69c05100 <close>
69c02228:	02202021 	move	a0,s1
69c0222c:	1000fe85 	b	69c01c44 <main+0x5b4>
69c02230:	8e038d30 	lw	v1,-29392(s0)
69c02234:	0e701410 	jal	69c05040 <__errno>
69c02238:	00000000 	nop
69c0223c:	0e701407 	jal	69c0501c <getpid>
69c02240:	0040a021 	move	s4,v0
69c02244:	3c0c69c0 	lui	t4,0x69c0
69c02248:	3c0b69c0 	lui	t3,0x69c0
69c0224c:	8e850000 	lw	a1,0(s4)
69c02250:	258465ec 	addiu	a0,t4,26092
69c02254:	00403021 	move	a2,v0
69c02258:	25675f5c 	addiu	a3,t3,24412
69c0225c:	1000fd3a 	b	69c01748 <main+0xb8>
69c02260:	24030077 	li	v1,119
69c02264:	3c1669c0 	lui	s6,0x69c0
69c02268:	26c462c4 	addiu	a0,s6,25284
69c0226c:	0e701626 	jal	69c05898 <dlopen>
69c02270:	24050002 	li	a1,2
69c02274:	10400013 	beqz	v0,69c022c4 <main+0xc34>
69c02278:	ae02000c 	sw	v0,12(s0)
69c0227c:	3c1f69c0 	lui	ra,0x69c0
69c02280:	27e46628 	addiu	a0,ra,26152
69c02284:	0e701626 	jal	69c05898 <dlopen>
69c02288:	24050002 	li	a1,2
69c0228c:	14400019 	bnez	v0,69c022f4 <main+0xc64>
69c02290:	ae020010 	sw	v0,16(s0)
69c02294:	0e701410 	jal	69c05040 <__errno>
69c02298:	00000000 	nop
69c0229c:	0e701407 	jal	69c0501c <getpid>
69c022a0:	00408021 	move	s0,v0
69c022a4:	00403021 	move	a2,v0
69c022a8:	3c0469c0 	lui	a0,0x69c0
69c022ac:	3c0269c0 	lui	v0,0x69c0
69c022b0:	8e050000 	lw	a1,0(s0)
69c022b4:	24846634 	addiu	a0,a0,26164
69c022b8:	24475f5c 	addiu	a3,v0,24412
69c022bc:	1000fd22 	b	69c01748 <main+0xb8>
69c022c0:	2403008c 	li	v1,140
69c022c4:	0e701410 	jal	69c05040 <__errno>
69c022c8:	00000000 	nop
69c022cc:	0e701407 	jal	69c0501c <getpid>
69c022d0:	0040f021 	move	s8,v0
69c022d4:	3c1969c0 	lui	t9,0x69c0
69c022d8:	3c1869c0 	lui	t8,0x69c0
69c022dc:	8fc50000 	lw	a1,0(s8)
69c022e0:	27246670 	addiu	a0,t9,26224
69c022e4:	00403021 	move	a2,v0
69c022e8:	27075f5c 	addiu	a3,t8,24412
69c022ec:	1000fd16 	b	69c01748 <main+0xb8>
69c022f0:	24030085 	li	v1,133
69c022f4:	3c0369c0 	lui	v1,0x69c0
69c022f8:	246466ac 	addiu	a0,v1,26284
69c022fc:	0e701626 	jal	69c05898 <dlopen>
69c02300:	24050002 	li	a1,2
69c02304:	1440000d 	bnez	v0,69c0233c <main+0xcac>
69c02308:	ae020014 	sw	v0,20(s0)
69c0230c:	0e701410 	jal	69c05040 <__errno>
69c02310:	00000000 	nop
69c02314:	0e701407 	jal	69c0501c <getpid>
69c02318:	00409821 	move	s3,v0
69c0231c:	3c0669c0 	lui	a2,0x69c0
69c02320:	3c0769c0 	lui	a3,0x69c0
69c02324:	8e650000 	lw	a1,0(s3)
69c02328:	24c466b8 	addiu	a0,a2,26296
69c0232c:	24e75f5c 	addiu	a3,a3,24412
69c02330:	00403021 	move	a2,v0
69c02334:	1000fd04 	b	69c01748 <main+0xb8>
69c02338:	24030093 	li	v1,147
69c0233c:	3c0569c0 	lui	a1,0x69c0
69c02340:	24a466f4 	addiu	a0,a1,26356
69c02344:	0e701626 	jal	69c05898 <dlopen>
69c02348:	24050002 	li	a1,2
69c0234c:	1440fd03 	bnez	v0,69c0175c <main+0xcc>
69c02350:	ae02001c 	sw	v0,28(s0)
69c02354:	0e701410 	jal	69c05040 <__errno>
69c02358:	00000000 	nop
69c0235c:	0e701407 	jal	69c0501c <getpid>
69c02360:	0040a021 	move	s4,v0
69c02364:	3c0969c0 	lui	t1,0x69c0
69c02368:	3c0869c0 	lui	t0,0x69c0
69c0236c:	8e850000 	lw	a1,0(s4)
69c02370:	2524670c 	addiu	a0,t1,26380
69c02374:	00403021 	move	a2,v0
69c02378:	25075f5c 	addiu	a3,t0,24412
69c0237c:	1000fcf2 	b	69c01748 <main+0xb8>
69c02380:	2403009a 	li	v1,154

69c02384 <sys_check_media_dir>:
69c02384:	3c030012 	lui	v1,0x12
69c02388:	3463007c 	ori	v1,v1,0x7c
69c0238c:	0000000c 	syscall	# syscall 0x0012007c sys_check_media_dir

69c02390 <sys_pm_set_clk_domain>:
69c02390:	3c030012 	lui	v1,0x12
69c02394:	3463008f 	ori	v1,v1,0x8f
69c02398:	0000000c 	syscall	# syscall 0x0012008f sys_pm_set_clk_domain

69c0239c <sys_pm_clear_clk_domain>:
69c0239c:	3c030012 	lui	v1,0x12
69c023a0:	34630090 	ori	v1,v1,0x90
69c023a4:	0000000c 	syscall	# syscall 0x00120090 sys_pm_clear_clk_domain

69c023a8 <basename>:
69c023a8:	3c030012 	lui	v1,0x12
69c023ac:	34630092 	ori	v1,v1,0x92
69c023b0:	0000000c 	syscall	# syscall 0x00120092 basename

69c023b4 <sys_get_main_disk>:
69c023b4:	3c030012 	lui	v1,0x12
69c023b8:	3463009c 	ori	v1,v1,0x9c
69c023bc:	0000000c 	syscall	# syscall 0x0012009c sys_get_main_disk

69c023c0 <sys_set_main_disk>:
69c023c0:	3c030012 	lui	v1,0x12
69c023c4:	3463009d 	ori	v1,v1,0x9d
69c023c8:	0000000c 	syscall	# syscall 0x0012009d sys_set_main_disk

69c023cc <sys_enable_sys_evt_detect>:
69c023cc:	3c030012 	lui	v1,0x12
69c023d0:	346300a1 	ori	v1,v1,0xa1
69c023d4:	0000000c 	syscall	# syscall 0x001200a1 sys_enable_sys_evt_detect

69c023d8 <filter_msg>:
69c023d8:	3c030012 	lui	v1,0x12
69c023dc:	346300a2 	ori	v1,v1,0xa2
69c023e0:	0000000c 	syscall	# syscall 0x001200a2 filter_msg

69c023e4 <sys_get_media_dir>:
69c023e4:	3c030012 	lui	v1,0x12
69c023e8:	346300a6 	ori	v1,v1,0xa6
69c023ec:	0000000c 	syscall	# syscall 0x001200a6 sys_get_media_dir

69c023f0 <sys_load_displayer_config>:
69c023f0:	3c030012 	lui	v1,0x12
69c023f4:	346300ba 	ori	v1,v1,0xba
69c023f8:	0000000c 	syscall	# syscall 0x001200ba sys_load_displayer_config

69c023fc <sys_save_displayer_config>:
69c023fc:	3c030012 	lui	v1,0x12
69c02400:	346300bb 	ori	v1,v1,0xbb
69c02404:	0000000c 	syscall	# syscall 0x001200bb sys_save_displayer_config

69c02408 <sys_get_default_displayer>:
69c02408:	3c030012 	lui	v1,0x12
69c0240c:	346300bc 	ori	v1,v1,0xbc
69c02410:	0000000c 	syscall	# syscall 0x001200bc sys_get_default_displayer

69c02414 <sys_displayer_to_string>:
69c02414:	3c030012 	lui	v1,0x12
69c02418:	346300be 	ori	v1,v1,0xbe
69c0241c:	0000000c 	syscall	# syscall 0x001200be sys_displayer_to_string

69c02420 <sys_detect_displayer>:
69c02420:	3c030012 	lui	v1,0x12
69c02424:	346300c0 	ori	v1,v1,0xc0
69c02428:	0000000c 	syscall	# syscall 0x001200c0 sys_detect_displayer

69c0242c <is_app_exist>:
69c0242c:	3c030012 	lui	v1,0x12
69c02430:	34630002 	ori	v1,v1,0x2
69c02434:	0000000c 	syscall	# syscall 0x00120002 is_app_exist

69c02438 <applib_init>:
69c02438:	3c030012 	lui	v1,0x12
69c0243c:	34630036 	ori	v1,v1,0x36
69c02440:	0000000c 	syscall	# syscall 0x00120036 applib_init

69c02444 <applib_quit>:
69c02444:	3c030012 	lui	v1,0x12
69c02448:	34630037 	ori	v1,v1,0x37
69c0244c:	0000000c 	syscall	# syscall 0x00120037 applib_quit

69c02450 <get_msg>:
69c02450:	3c030012 	lui	v1,0x12
69c02454:	34630038 	ori	v1,v1,0x38
69c02458:	0000000c 	syscall	# syscall 0x00120038 get_msg

69c0245c <send_sync_msg>:
69c0245c:	3c030012 	lui	v1,0x12
69c02460:	34630039 	ori	v1,v1,0x39
69c02464:	0000000c 	syscall	# syscall 0x00120039 send_sync_msg

69c02468 <reply_sync_msg>:
69c02468:	3c030012 	lui	v1,0x12
69c0246c:	3463003a 	ori	v1,v1,0x3a
69c02470:	0000000c 	syscall	# syscall 0x0012003a reply_sync_msg

69c02474 <send_async_msg>:
69c02474:	3c030012 	lui	v1,0x12
69c02478:	3463003b 	ori	v1,v1,0x3b
69c0247c:	0000000c 	syscall	# syscall 0x0012003b send_async_msg

69c02480 <dispatch_msg>:
69c02480:	3c030012 	lui	v1,0x12
69c02484:	3463003d 	ori	v1,v1,0x3d
69c02488:	0000000c 	syscall	# syscall 0x0012003d dispatch_msg

69c0248c <register_sys_dispatcher>:
69c0248c:	3c030012 	lui	v1,0x12
69c02490:	3463003e 	ori	v1,v1,0x3e
69c02494:	0000000c 	syscall	# syscall 0x0012003e register_sys_dispatcher

69c02498 <unregister_sys_dispatcher>:
69c02498:	3c030012 	lui	v1,0x12
69c0249c:	3463003f 	ori	v1,v1,0x3f
69c024a0:	0000000c 	syscall	# syscall 0x0012003f unregister_sys_dispatcher

69c024a4 <exit_msg_loop>:
69c024a4:	3c030012 	lui	v1,0x12
69c024a8:	34630040 	ori	v1,v1,0x40
69c024ac:	0000000c 	syscall	# syscall 0x00120040 exit_msg_loop

69c024b0 <clear_sys_msg_queue>:
69c024b0:	3c030012 	lui	v1,0x12
69c024b4:	34630041 	ori	v1,v1,0x41
69c024b8:	0000000c 	syscall	# syscall 0x00120041 clear_sys_msg_queue

69c024bc <sys_get_default_font_file>:
69c024bc:	3c030012 	lui	v1,0x12
69c024c0:	3463007b 	ori	v1,v1,0x7b
69c024c4:	0000000c 	syscall	# syscall 0x0012007b sys_get_default_font_file

69c024c8 <vfat_set_bit>:
69c024c8:	27bdffe8 	addiu	sp,sp,-24
69c024cc:	afbe0010 	sw	s8,16(sp)
69c024d0:	03a0f021 	move	s8,sp
69c024d4:	afc40018 	sw	a0,24(s8)
69c024d8:	afc5001c 	sw	a1,28(s8)
69c024dc:	8fc2001c 	lw	v0,28(s8)
69c024e0:	000210c2 	srl	v0,v0,0x3
69c024e4:	afc20000 	sw	v0,0(s8)
69c024e8:	8fc30018 	lw	v1,24(s8)
69c024ec:	8fc20000 	lw	v0,0(s8)
69c024f0:	00621021 	addu	v0,v1,v0
69c024f4:	afc20004 	sw	v0,4(s8)
69c024f8:	8fc20004 	lw	v0,4(s8)
69c024fc:	90420000 	lbu	v0,0(v0)
69c02500:	a3c20008 	sb	v0,8(s8)
69c02504:	8fc40004 	lw	a0,4(s8)
69c02508:	8fc2001c 	lw	v0,28(s8)
69c0250c:	30430007 	andi	v1,v0,0x7
69c02510:	24020001 	li	v0,1
69c02514:	00621004 	sllv	v0,v0,v1
69c02518:	00401821 	move	v1,v0
69c0251c:	93c20008 	lbu	v0,8(s8)
69c02520:	00621025 	or	v0,v1,v0
69c02524:	a0820000 	sb	v0,0(a0)
69c02528:	03c0e821 	move	sp,s8
69c0252c:	8fbe0010 	lw	s8,16(sp)
69c02530:	27bd0018 	addiu	sp,sp,24
69c02534:	03e00008 	jr	ra
69c02538:	00000000 	nop

69c0253c <exfat_format>:
69c0253c:	27bdff40 	addiu	sp,sp,-192
69c02540:	afbf00bc 	sw	ra,188(sp)
69c02544:	afbe00b8 	sw	s8,184(sp)
69c02548:	03a0f021 	move	s8,sp
69c0254c:	afc400c0 	sw	a0,192(s8)
69c02550:	afc00068 	sw	zero,104(s8)
69c02554:	8fc400c0 	lw	a0,192(s8)
69c02558:	27c50018 	addiu	a1,s8,24
69c0255c:	0e701617 	jal	69c0585c <sys_fstat>
69c02560:	00000000 	nop
69c02564:	afc200a0 	sw	v0,160(s8)
69c02568:	8fc200a0 	lw	v0,160(s8)
69c0256c:	04410003 	bgez	v0,69c0257c <exfat_format+0x40>
69c02570:	00000000 	nop
69c02574:	100002bb 	b	69c03064 <exfat_format+0xb28>
69c02578:	00000000 	nop
69c0257c:	8fc20044 	lw	v0,68(s8)
69c02580:	afc2006c 	sw	v0,108(s8)
69c02584:	8fc20040 	lw	v0,64(s8)
69c02588:	afc200a4 	sw	v0,164(s8)
69c0258c:	24020009 	li	v0,9
69c02590:	a3c200ac 	sb	v0,172(s8)
69c02594:	2402ffea 	li	v0,-22
69c02598:	afc200a0 	sw	v0,160(s8)
69c0259c:	8fc300a4 	lw	v1,164(s8)
69c025a0:	24020200 	li	v0,512
69c025a4:	1062000b 	beq	v1,v0,69c025d4 <exfat_format+0x98>
69c025a8:	00000000 	nop
69c025ac:	8fc300a4 	lw	v1,164(s8)
69c025b0:	24020400 	li	v0,1024
69c025b4:	10620007 	beq	v1,v0,69c025d4 <exfat_format+0x98>
69c025b8:	00000000 	nop
69c025bc:	8fc300a4 	lw	v1,164(s8)
69c025c0:	24020800 	li	v0,2048
69c025c4:	10620003 	beq	v1,v0,69c025d4 <exfat_format+0x98>
69c025c8:	00000000 	nop
69c025cc:	100002a5 	b	69c03064 <exfat_format+0xb28>
69c025d0:	00000000 	nop
69c025d4:	8fc300a4 	lw	v1,164(s8)
69c025d8:	24020400 	li	v0,1024
69c025dc:	14620003 	bne	v1,v0,69c025ec <exfat_format+0xb0>
69c025e0:	00000000 	nop
69c025e4:	2402000a 	li	v0,10
69c025e8:	a3c200ac 	sb	v0,172(s8)
69c025ec:	8fc300a4 	lw	v1,164(s8)
69c025f0:	24020800 	li	v0,2048
69c025f4:	14620003 	bne	v1,v0,69c02604 <exfat_format+0xc8>
69c025f8:	00000000 	nop
69c025fc:	2402000b 	li	v0,11
69c02600:	a3c200ac 	sb	v0,172(s8)
69c02604:	8fc2006c 	lw	v0,108(s8)
69c02608:	24037fff 	li	v1,32767
69c0260c:	0062102a 	slt	v0,v1,v0
69c02610:	14400003 	bnez	v0,69c02620 <exfat_format+0xe4>
69c02614:	00000000 	nop
69c02618:	10000292 	b	69c03064 <exfat_format+0xb28>
69c0261c:	00000000 	nop
69c02620:	24020006 	li	v0,6
69c02624:	a3c200ad 	sb	v0,173(s8)
69c02628:	24020040 	li	v0,64
69c0262c:	afc20070 	sw	v0,112(s8)
69c02630:	8fc20070 	lw	v0,112(s8)
69c02634:	10400019 	beqz	v0,69c0269c <exfat_format+0x160>
69c02638:	00000000 	nop
69c0263c:	8fc20070 	lw	v0,112(s8)
69c02640:	00021940 	sll	v1,v0,0x5
69c02644:	8fc2006c 	lw	v0,108(s8)
69c02648:	00431823 	subu	v1,v0,v1
69c0264c:	8fc20070 	lw	v0,112(s8)
69c02650:	000211c0 	sll	v0,v0,0x7
69c02654:	0062001b 	divu	zero,v1,v0
69c02658:	004001f4 	teq	v0,zero,0x7
69c0265c:	00001012 	mflo	v0
69c02660:	afc20074 	sw	v0,116(s8)
69c02664:	8fc20074 	lw	v0,116(s8)
69c02668:	2c420081 	sltiu	v0,v0,129
69c0266c:	14400003 	bnez	v0,69c0267c <exfat_format+0x140>
69c02670:	00000000 	nop
69c02674:	10000009 	b	69c0269c <exfat_format+0x160>
69c02678:	00000000 	nop
69c0267c:	93c200ad 	lbu	v0,173(s8)
69c02680:	2442ffff 	addiu	v0,v0,-1
69c02684:	a3c200ad 	sb	v0,173(s8)
69c02688:	8fc20070 	lw	v0,112(s8)
69c0268c:	00021042 	srl	v0,v0,0x1
69c02690:	afc20070 	sw	v0,112(s8)
69c02694:	1000ffe6 	b	69c02630 <exfat_format+0xf4>
69c02698:	00000000 	nop
69c0269c:	8fc20070 	lw	v0,112(s8)
69c026a0:	14400003 	bnez	v0,69c026b0 <exfat_format+0x174>
69c026a4:	00000000 	nop
69c026a8:	1000026e 	b	69c03064 <exfat_format+0xb28>
69c026ac:	00000000 	nop
69c026b0:	8fc20074 	lw	v0,116(s8)
69c026b4:	24420001 	addiu	v0,v0,1
69c026b8:	afc20074 	sw	v0,116(s8)
69c026bc:	8fc20074 	lw	v0,116(s8)
69c026c0:	afc20084 	sw	v0,132(s8)
69c026c4:	8fc20074 	lw	v0,116(s8)
69c026c8:	3042007f 	andi	v0,v0,0x7f
69c026cc:	10400006 	beqz	v0,69c026e8 <exfat_format+0x1ac>
69c026d0:	00000000 	nop
69c026d4:	8fc20074 	lw	v0,116(s8)
69c026d8:	000211c2 	srl	v0,v0,0x7
69c026dc:	000211c0 	sll	v0,v0,0x7
69c026e0:	24420080 	addiu	v0,v0,128
69c026e4:	afc20084 	sw	v0,132(s8)
69c026e8:	24020080 	li	v0,128
69c026ec:	afc20080 	sw	v0,128(s8)
69c026f0:	8fc30084 	lw	v1,132(s8)
69c026f4:	8fc20080 	lw	v0,128(s8)
69c026f8:	00621021 	addu	v0,v1,v0
69c026fc:	afc20084 	sw	v0,132(s8)
69c02700:	8fc3006c 	lw	v1,108(s8)
69c02704:	8fc20084 	lw	v0,132(s8)
69c02708:	00621823 	subu	v1,v1,v0
69c0270c:	8fc20070 	lw	v0,112(s8)
69c02710:	0062001a 	div	zero,v1,v0
69c02714:	004001f4 	teq	v0,zero,0x7
69c02718:	00001012 	mflo	v0
69c0271c:	afc20078 	sw	v0,120(s8)
69c02720:	8fc20078 	lw	v0,120(s8)
69c02724:	afc200b0 	sw	v0,176(s8)
69c02728:	8fc200b0 	lw	v0,176(s8)
69c0272c:	04410004 	bgez	v0,69c02740 <exfat_format+0x204>
69c02730:	00000000 	nop
69c02734:	8fc300b0 	lw	v1,176(s8)
69c02738:	24630007 	addiu	v1,v1,7
69c0273c:	afc300b0 	sw	v1,176(s8)
69c02740:	8fc400b0 	lw	a0,176(s8)
69c02744:	000410c3 	sra	v0,a0,0x3
69c02748:	afc2007c 	sw	v0,124(s8)
69c0274c:	8fc20078 	lw	v0,120(s8)
69c02750:	30420007 	andi	v0,v0,0x7
69c02754:	10400004 	beqz	v0,69c02768 <exfat_format+0x22c>
69c02758:	00000000 	nop
69c0275c:	8fc2007c 	lw	v0,124(s8)
69c02760:	24420001 	addiu	v0,v0,1
69c02764:	afc2007c 	sw	v0,124(s8)
69c02768:	8fc30070 	lw	v1,112(s8)
69c0276c:	8fc200a4 	lw	v0,164(s8)
69c02770:	70621002 	mul	v0,v1,v0
69c02774:	afc200a8 	sw	v0,168(s8)
69c02778:	24020002 	li	v0,2
69c0277c:	afc20088 	sw	v0,136(s8)
69c02780:	afc0008c 	sw	zero,140(s8)
69c02784:	8fc2007c 	lw	v0,124(s8)
69c02788:	afc2009c 	sw	v0,156(s8)
69c0278c:	8fc2009c 	lw	v0,156(s8)
69c02790:	1840000a 	blez	v0,69c027bc <exfat_format+0x280>
69c02794:	00000000 	nop
69c02798:	8fc2008c 	lw	v0,140(s8)
69c0279c:	24420001 	addiu	v0,v0,1
69c027a0:	afc2008c 	sw	v0,140(s8)
69c027a4:	8fc3009c 	lw	v1,156(s8)
69c027a8:	8fc200a8 	lw	v0,168(s8)
69c027ac:	00621023 	subu	v0,v1,v0
69c027b0:	afc2009c 	sw	v0,156(s8)
69c027b4:	1000fff5 	b	69c0278c <exfat_format+0x250>
69c027b8:	00000000 	nop
69c027bc:	8fc2008c 	lw	v0,140(s8)
69c027c0:	24420002 	addiu	v0,v0,2
69c027c4:	afc20090 	sw	v0,144(s8)
69c027c8:	afc00094 	sw	zero,148(s8)
69c027cc:	240216d0 	li	v0,5840
69c027d0:	afc2009c 	sw	v0,156(s8)
69c027d4:	8fc2009c 	lw	v0,156(s8)
69c027d8:	1840000a 	blez	v0,69c02804 <exfat_format+0x2c8>
69c027dc:	00000000 	nop
69c027e0:	8fc20094 	lw	v0,148(s8)
69c027e4:	24420001 	addiu	v0,v0,1
69c027e8:	afc20094 	sw	v0,148(s8)
69c027ec:	8fc3009c 	lw	v1,156(s8)
69c027f0:	8fc200a8 	lw	v0,168(s8)
69c027f4:	00621023 	subu	v0,v1,v0
69c027f8:	afc2009c 	sw	v0,156(s8)
69c027fc:	1000fff5 	b	69c027d4 <exfat_format+0x298>
69c02800:	00000000 	nop
69c02804:	2402fff4 	li	v0,-12
69c02808:	afc200a0 	sw	v0,160(s8)
69c0280c:	24042000 	li	a0,8192
69c02810:	240500d0 	li	a1,208
69c02814:	0e70162f 	jal	69c058bc <kmalloc>
69c02818:	00000000 	nop
69c0281c:	afc20068 	sw	v0,104(s8)
69c02820:	8fc20068 	lw	v0,104(s8)
69c02824:	14400003 	bnez	v0,69c02834 <exfat_format+0x2f8>
69c02828:	00000000 	nop
69c0282c:	1000020d 	b	69c03064 <exfat_format+0xb28>
69c02830:	00000000 	nop
69c02834:	8fc20068 	lw	v0,104(s8)
69c02838:	afc2005c 	sw	v0,92(s8)
69c0283c:	8fc4005c 	lw	a0,92(s8)
69c02840:	00002821 	move	a1,zero
69c02844:	24061800 	li	a2,6144
69c02848:	0e701570 	jal	69c055c0 <memset>
69c0284c:	00000000 	nop
69c02850:	8fc4005c 	lw	a0,92(s8)
69c02854:	3c0269c1 	lui	v0,0x69c1
69c02858:	2445871c 	addiu	a1,v0,-30948
69c0285c:	24060200 	li	a2,512
69c02860:	0e7014f0 	jal	69c053c0 <memcpy>
69c02864:	00000000 	nop
69c02868:	8fc3005c 	lw	v1,92(s8)
69c0286c:	2402ffeb 	li	v0,-21
69c02870:	a0620000 	sb	v0,0(v1)
69c02874:	8fc3005c 	lw	v1,92(s8)
69c02878:	24020076 	li	v0,118
69c0287c:	a0620001 	sb	v0,1(v1)
69c02880:	8fc3005c 	lw	v1,92(s8)
69c02884:	2402ff90 	li	v0,-112
69c02888:	a0620002 	sb	v0,2(v1)
69c0288c:	8fc2005c 	lw	v0,92(s8)
69c02890:	24420003 	addiu	v0,v0,3
69c02894:	00402021 	move	a0,v0
69c02898:	3c0269c0 	lui	v0,0x69c0
69c0289c:	24455a28 	addiu	a1,v0,23080
69c028a0:	24060008 	li	a2,8
69c028a4:	0e7014f0 	jal	69c053c0 <memcpy>
69c028a8:	00000000 	nop
69c028ac:	8fc2005c 	lw	v0,92(s8)
69c028b0:	00002021 	move	a0,zero
69c028b4:	00002821 	move	a1,zero
69c028b8:	ac440040 	sw	a0,64(v0)
69c028bc:	ac450044 	sw	a1,68(v0)
69c028c0:	8fc3005c 	lw	v1,92(s8)
69c028c4:	8fc2006c 	lw	v0,108(s8)
69c028c8:	ac620048 	sw	v0,72(v1)
69c028cc:	ac60004c 	sw	zero,76(v1)
69c028d0:	8fc3005c 	lw	v1,92(s8)
69c028d4:	8fc20080 	lw	v0,128(s8)
69c028d8:	ac620050 	sw	v0,80(v1)
69c028dc:	8fc3005c 	lw	v1,92(s8)
69c028e0:	8fc20074 	lw	v0,116(s8)
69c028e4:	ac620054 	sw	v0,84(v1)
69c028e8:	8fc3005c 	lw	v1,92(s8)
69c028ec:	8fc20084 	lw	v0,132(s8)
69c028f0:	ac620058 	sw	v0,88(v1)
69c028f4:	8fc3005c 	lw	v1,92(s8)
69c028f8:	8fc20078 	lw	v0,120(s8)
69c028fc:	ac62005c 	sw	v0,92(v1)
69c02900:	8fc4005c 	lw	a0,92(s8)
69c02904:	8fc3008c 	lw	v1,140(s8)
69c02908:	8fc20094 	lw	v0,148(s8)
69c0290c:	00621021 	addu	v0,v1,v0
69c02910:	24420002 	addiu	v0,v0,2
69c02914:	ac820060 	sw	v0,96(a0)
69c02918:	8fc3005c 	lw	v1,92(s8)
69c0291c:	93c200ac 	lbu	v0,172(s8)
69c02920:	a062006c 	sb	v0,108(v1)
69c02924:	8fc3005c 	lw	v1,92(s8)
69c02928:	93c200ad 	lbu	v0,173(s8)
69c0292c:	a062006d 	sb	v0,109(v1)
69c02930:	8fc3005c 	lw	v1,92(s8)
69c02934:	24020001 	li	v0,1
69c02938:	a062006e 	sb	v0,110(v1)
69c0293c:	8fc3005c 	lw	v1,92(s8)
69c02940:	2402ffff 	li	v0,-1
69c02944:	a0620070 	sb	v0,112(v1)
69c02948:	8fc3005c 	lw	v1,92(s8)
69c0294c:	2402aa55 	li	v0,-21931
69c02950:	a46201fe 	sh	v0,510(v1)
69c02954:	afc0009c 	sw	zero,156(s8)
69c02958:	8fc2009c 	lw	v0,156(s8)
69c0295c:	28420008 	slti	v0,v0,8
69c02960:	1040000c 	beqz	v0,69c02994 <exfat_format+0x458>
69c02964:	00000000 	nop
69c02968:	8fc3005c 	lw	v1,92(s8)
69c0296c:	8fc2009c 	lw	v0,156(s8)
69c02970:	00021240 	sll	v0,v0,0x9
69c02974:	00431821 	addu	v1,v0,v1
69c02978:	2402aa55 	li	v0,-21931
69c0297c:	a46203fe 	sh	v0,1022(v1)
69c02980:	8fc2009c 	lw	v0,156(s8)
69c02984:	24420001 	addiu	v0,v0,1
69c02988:	afc2009c 	sw	v0,156(s8)
69c0298c:	1000fff2 	b	69c02958 <exfat_format+0x41c>
69c02990:	00000000 	nop
69c02994:	24021600 	li	v0,5632
69c02998:	afc2009c 	sw	v0,156(s8)
69c0299c:	afc00060 	sw	zero,96(s8)
69c029a0:	afc00098 	sw	zero,152(s8)
69c029a4:	8fc20098 	lw	v0,152(s8)
69c029a8:	8fc3009c 	lw	v1,156(s8)
69c029ac:	0043102a 	slt	v0,v0,v1
69c029b0:	10400024 	beqz	v0,69c02a44 <exfat_format+0x508>
69c029b4:	00000000 	nop
69c029b8:	8fc30098 	lw	v1,152(s8)
69c029bc:	2402006a 	li	v0,106
69c029c0:	1062001b 	beq	v1,v0,69c02a30 <exfat_format+0x4f4>
69c029c4:	00000000 	nop
69c029c8:	8fc30098 	lw	v1,152(s8)
69c029cc:	2402006b 	li	v0,107
69c029d0:	10620017 	beq	v1,v0,69c02a30 <exfat_format+0x4f4>
69c029d4:	00000000 	nop
69c029d8:	8fc30098 	lw	v1,152(s8)
69c029dc:	24020070 	li	v0,112
69c029e0:	10620013 	beq	v1,v0,69c02a30 <exfat_format+0x4f4>
69c029e4:	00000000 	nop
69c029e8:	8fc20060 	lw	v0,96(s8)
69c029ec:	00022042 	srl	a0,v0,0x1
69c029f0:	8fc30068 	lw	v1,104(s8)
69c029f4:	8fc20098 	lw	v0,152(s8)
69c029f8:	00621021 	addu	v0,v1,v0
69c029fc:	90420000 	lbu	v0,0(v0)
69c02a00:	00822021 	addu	a0,a0,v0
69c02a04:	afc400b4 	sw	a0,180(s8)
69c02a08:	8fc20060 	lw	v0,96(s8)
69c02a0c:	30420001 	andi	v0,v0,0x1
69c02a10:	10400005 	beqz	v0,69c02a28 <exfat_format+0x4ec>
69c02a14:	00000000 	nop
69c02a18:	3c028000 	lui	v0,0x8000
69c02a1c:	8fc500b4 	lw	a1,180(s8)
69c02a20:	00a22821 	addu	a1,a1,v0
69c02a24:	afc500b4 	sw	a1,180(s8)
69c02a28:	8fc200b4 	lw	v0,180(s8)
69c02a2c:	afc20060 	sw	v0,96(s8)
69c02a30:	8fc20098 	lw	v0,152(s8)
69c02a34:	24420001 	addiu	v0,v0,1
69c02a38:	afc20098 	sw	v0,152(s8)
69c02a3c:	1000ffd9 	b	69c029a4 <exfat_format+0x468>
69c02a40:	00000000 	nop
69c02a44:	afc00098 	sw	zero,152(s8)
69c02a48:	8fc20098 	lw	v0,152(s8)
69c02a4c:	28420080 	slti	v0,v0,128
69c02a50:	1040000c 	beqz	v0,69c02a84 <exfat_format+0x548>
69c02a54:	00000000 	nop
69c02a58:	8fc3005c 	lw	v1,92(s8)
69c02a5c:	8fc20098 	lw	v0,152(s8)
69c02a60:	00021080 	sll	v0,v0,0x2
69c02a64:	00431821 	addu	v1,v0,v1
69c02a68:	8fc20060 	lw	v0,96(s8)
69c02a6c:	ac621600 	sw	v0,5632(v1)
69c02a70:	8fc20098 	lw	v0,152(s8)
69c02a74:	24420001 	addiu	v0,v0,1
69c02a78:	afc20098 	sw	v0,152(s8)
69c02a7c:	1000fff2 	b	69c02a48 <exfat_format+0x50c>
69c02a80:	00000000 	nop
69c02a84:	afa00010 	sw	zero,16(sp)
69c02a88:	8fc400c0 	lw	a0,192(s8)
69c02a8c:	00003021 	move	a2,zero
69c02a90:	00003821 	move	a3,zero
69c02a94:	0e701611 	jal	69c05844 <sys_lseek>
69c02a98:	00000000 	nop
69c02a9c:	afc200a0 	sw	v0,160(s8)
69c02aa0:	24021800 	li	v0,6144
69c02aa4:	afc2009c 	sw	v0,156(s8)
69c02aa8:	8fc400c0 	lw	a0,192(s8)
69c02aac:	8fc50068 	lw	a1,104(s8)
69c02ab0:	8fc6009c 	lw	a2,156(s8)
69c02ab4:	0e70160e 	jal	69c05838 <sys_write>
69c02ab8:	00000000 	nop
69c02abc:	afc200a0 	sw	v0,160(s8)
69c02ac0:	8fc300a0 	lw	v1,160(s8)
69c02ac4:	8fc2009c 	lw	v0,156(s8)
69c02ac8:	10620003 	beq	v1,v0,69c02ad8 <exfat_format+0x59c>
69c02acc:	00000000 	nop
69c02ad0:	10000164 	b	69c03064 <exfat_format+0xb28>
69c02ad4:	00000000 	nop
69c02ad8:	8fc400c0 	lw	a0,192(s8)
69c02adc:	8fc50068 	lw	a1,104(s8)
69c02ae0:	8fc6009c 	lw	a2,156(s8)
69c02ae4:	0e70160e 	jal	69c05838 <sys_write>
69c02ae8:	00000000 	nop
69c02aec:	afc200a0 	sw	v0,160(s8)
69c02af0:	8fc300a0 	lw	v1,160(s8)
69c02af4:	8fc2009c 	lw	v0,156(s8)
69c02af8:	10620003 	beq	v1,v0,69c02b08 <exfat_format+0x5cc>
69c02afc:	00000000 	nop
69c02b00:	10000158 	b	69c03064 <exfat_format+0xb28>
69c02b04:	00000000 	nop
69c02b08:	8fc40068 	lw	a0,104(s8)
69c02b0c:	00002821 	move	a1,zero
69c02b10:	24060200 	li	a2,512
69c02b14:	0e701570 	jal	69c055c0 <memset>
69c02b18:	00000000 	nop
69c02b1c:	8fc20068 	lw	v0,104(s8)
69c02b20:	afc20064 	sw	v0,100(s8)
69c02b24:	8fc30064 	lw	v1,100(s8)
69c02b28:	2402fff8 	li	v0,-8
69c02b2c:	ac620000 	sw	v0,0(v1)
69c02b30:	8fc20064 	lw	v0,100(s8)
69c02b34:	24420004 	addiu	v0,v0,4
69c02b38:	afc20064 	sw	v0,100(s8)
69c02b3c:	8fc30064 	lw	v1,100(s8)
69c02b40:	2402ffff 	li	v0,-1
69c02b44:	ac620000 	sw	v0,0(v1)
69c02b48:	8fc20064 	lw	v0,100(s8)
69c02b4c:	24420004 	addiu	v0,v0,4
69c02b50:	afc20064 	sw	v0,100(s8)
69c02b54:	24020003 	li	v0,3
69c02b58:	afc2009c 	sw	v0,156(s8)
69c02b5c:	24020001 	li	v0,1
69c02b60:	afc20098 	sw	v0,152(s8)
69c02b64:	8fc20098 	lw	v0,152(s8)
69c02b68:	8fc3008c 	lw	v1,140(s8)
69c02b6c:	0043102a 	slt	v0,v0,v1
69c02b70:	1040000f 	beqz	v0,69c02bb0 <exfat_format+0x674>
69c02b74:	00000000 	nop
69c02b78:	8fc30064 	lw	v1,100(s8)
69c02b7c:	8fc2009c 	lw	v0,156(s8)
69c02b80:	ac620000 	sw	v0,0(v1)
69c02b84:	8fc20064 	lw	v0,100(s8)
69c02b88:	24420004 	addiu	v0,v0,4
69c02b8c:	afc20064 	sw	v0,100(s8)
69c02b90:	8fc20098 	lw	v0,152(s8)
69c02b94:	24420001 	addiu	v0,v0,1
69c02b98:	afc20098 	sw	v0,152(s8)
69c02b9c:	8fc2009c 	lw	v0,156(s8)
69c02ba0:	24420001 	addiu	v0,v0,1
69c02ba4:	afc2009c 	sw	v0,156(s8)
69c02ba8:	1000ffee 	b	69c02b64 <exfat_format+0x628>
69c02bac:	00000000 	nop
69c02bb0:	8fc30064 	lw	v1,100(s8)
69c02bb4:	2402ffff 	li	v0,-1
69c02bb8:	ac620000 	sw	v0,0(v1)
69c02bbc:	8fc20064 	lw	v0,100(s8)
69c02bc0:	24420004 	addiu	v0,v0,4
69c02bc4:	afc20064 	sw	v0,100(s8)
69c02bc8:	8fc2008c 	lw	v0,140(s8)
69c02bcc:	24420003 	addiu	v0,v0,3
69c02bd0:	afc2009c 	sw	v0,156(s8)
69c02bd4:	24020001 	li	v0,1
69c02bd8:	afc20098 	sw	v0,152(s8)
69c02bdc:	8fc20098 	lw	v0,152(s8)
69c02be0:	8fc30094 	lw	v1,148(s8)
69c02be4:	0043102a 	slt	v0,v0,v1
69c02be8:	1040000f 	beqz	v0,69c02c28 <exfat_format+0x6ec>
69c02bec:	00000000 	nop
69c02bf0:	8fc30064 	lw	v1,100(s8)
69c02bf4:	8fc2009c 	lw	v0,156(s8)
69c02bf8:	ac620000 	sw	v0,0(v1)
69c02bfc:	8fc20064 	lw	v0,100(s8)
69c02c00:	24420004 	addiu	v0,v0,4
69c02c04:	afc20064 	sw	v0,100(s8)
69c02c08:	8fc20098 	lw	v0,152(s8)
69c02c0c:	24420001 	addiu	v0,v0,1
69c02c10:	afc20098 	sw	v0,152(s8)
69c02c14:	8fc2009c 	lw	v0,156(s8)
69c02c18:	24420001 	addiu	v0,v0,1
69c02c1c:	afc2009c 	sw	v0,156(s8)
69c02c20:	1000ffee 	b	69c02bdc <exfat_format+0x6a0>
69c02c24:	00000000 	nop
69c02c28:	8fc30064 	lw	v1,100(s8)
69c02c2c:	2402ffff 	li	v0,-1
69c02c30:	ac620000 	sw	v0,0(v1)
69c02c34:	8fc20064 	lw	v0,100(s8)
69c02c38:	24420004 	addiu	v0,v0,4
69c02c3c:	afc20064 	sw	v0,100(s8)
69c02c40:	8fc30064 	lw	v1,100(s8)
69c02c44:	2402ffff 	li	v0,-1
69c02c48:	ac620000 	sw	v0,0(v1)
69c02c4c:	8fc30080 	lw	v1,128(s8)
69c02c50:	8fc200a4 	lw	v0,164(s8)
69c02c54:	70622002 	mul	a0,v1,v0
69c02c58:	00042fc3 	sra	a1,a0,0x1f
69c02c5c:	00801021 	move	v0,a0
69c02c60:	00a01821 	move	v1,a1
69c02c64:	afa00010 	sw	zero,16(sp)
69c02c68:	8fc400c0 	lw	a0,192(s8)
69c02c6c:	00403021 	move	a2,v0
69c02c70:	00603821 	move	a3,v1
69c02c74:	0e701611 	jal	69c05844 <sys_lseek>
69c02c78:	00000000 	nop
69c02c7c:	afc200a0 	sw	v0,160(s8)
69c02c80:	8fc400c0 	lw	a0,192(s8)
69c02c84:	8fc50068 	lw	a1,104(s8)
69c02c88:	24060200 	li	a2,512
69c02c8c:	0e70160e 	jal	69c05838 <sys_write>
69c02c90:	00000000 	nop
69c02c94:	afc200a0 	sw	v0,160(s8)
69c02c98:	8fc300a0 	lw	v1,160(s8)
69c02c9c:	24020200 	li	v0,512
69c02ca0:	10620003 	beq	v1,v0,69c02cb0 <exfat_format+0x774>
69c02ca4:	00000000 	nop
69c02ca8:	100000ee 	b	69c03064 <exfat_format+0xb28>
69c02cac:	00000000 	nop
69c02cb0:	8fc3008c 	lw	v1,140(s8)
69c02cb4:	8fc20094 	lw	v0,148(s8)
69c02cb8:	00621021 	addu	v0,v1,v0
69c02cbc:	24420001 	addiu	v0,v0,1
69c02cc0:	afc2009c 	sw	v0,156(s8)
69c02cc4:	8fc40068 	lw	a0,104(s8)
69c02cc8:	00002821 	move	a1,zero
69c02ccc:	24061000 	li	a2,4096
69c02cd0:	0e701570 	jal	69c055c0 <memset>
69c02cd4:	00000000 	nop
69c02cd8:	afc00098 	sw	zero,152(s8)
69c02cdc:	8fc20098 	lw	v0,152(s8)
69c02ce0:	8fc3009c 	lw	v1,156(s8)
69c02ce4:	0043102a 	slt	v0,v0,v1
69c02ce8:	1040000a 	beqz	v0,69c02d14 <exfat_format+0x7d8>
69c02cec:	00000000 	nop
69c02cf0:	8fc40068 	lw	a0,104(s8)
69c02cf4:	8fc50098 	lw	a1,152(s8)
69c02cf8:	0e700932 	jal	69c024c8 <vfat_set_bit>
69c02cfc:	00000000 	nop
69c02d00:	8fc20098 	lw	v0,152(s8)
69c02d04:	24420001 	addiu	v0,v0,1
69c02d08:	afc20098 	sw	v0,152(s8)
69c02d0c:	1000fff3 	b	69c02cdc <exfat_format+0x7a0>
69c02d10:	00000000 	nop
69c02d14:	8fc3008c 	lw	v1,140(s8)
69c02d18:	8fc200a4 	lw	v0,164(s8)
69c02d1c:	70621802 	mul	v1,v1,v0
69c02d20:	8fc20070 	lw	v0,112(s8)
69c02d24:	70621002 	mul	v0,v1,v0
69c02d28:	afc2009c 	sw	v0,156(s8)
69c02d2c:	8fc30084 	lw	v1,132(s8)
69c02d30:	8fc200a4 	lw	v0,164(s8)
69c02d34:	70622002 	mul	a0,v1,v0
69c02d38:	00042fc3 	sra	a1,a0,0x1f
69c02d3c:	00801021 	move	v0,a0
69c02d40:	00a01821 	move	v1,a1
69c02d44:	afa00010 	sw	zero,16(sp)
69c02d48:	8fc400c0 	lw	a0,192(s8)
69c02d4c:	00403021 	move	a2,v0
69c02d50:	00603821 	move	a3,v1
69c02d54:	0e701611 	jal	69c05844 <sys_lseek>
69c02d58:	00000000 	nop
69c02d5c:	8fc400c0 	lw	a0,192(s8)
69c02d60:	8fc50068 	lw	a1,104(s8)
69c02d64:	24061000 	li	a2,4096
69c02d68:	0e70160e 	jal	69c05838 <sys_write>
69c02d6c:	00000000 	nop
69c02d70:	afc200a0 	sw	v0,160(s8)
69c02d74:	8fc40068 	lw	a0,104(s8)
69c02d78:	00002821 	move	a1,zero
69c02d7c:	24061000 	li	a2,4096
69c02d80:	0e701570 	jal	69c055c0 <memset>
69c02d84:	00000000 	nop
69c02d88:	24021000 	li	v0,4096
69c02d8c:	afc20098 	sw	v0,152(s8)
69c02d90:	8fc20098 	lw	v0,152(s8)
69c02d94:	8fc3009c 	lw	v1,156(s8)
69c02d98:	0043102a 	slt	v0,v0,v1
69c02d9c:	1040000c 	beqz	v0,69c02dd0 <exfat_format+0x894>
69c02da0:	00000000 	nop
69c02da4:	8fc400c0 	lw	a0,192(s8)
69c02da8:	8fc50068 	lw	a1,104(s8)
69c02dac:	24061000 	li	a2,4096
69c02db0:	0e70160e 	jal	69c05838 <sys_write>
69c02db4:	00000000 	nop
69c02db8:	afc200a0 	sw	v0,160(s8)
69c02dbc:	8fc20098 	lw	v0,152(s8)
69c02dc0:	24421000 	addiu	v0,v0,4096
69c02dc4:	afc20098 	sw	v0,152(s8)
69c02dc8:	1000fff1 	b	69c02d90 <exfat_format+0x854>
69c02dcc:	00000000 	nop
69c02dd0:	8fc40068 	lw	a0,104(s8)
69c02dd4:	00002821 	move	a1,zero
69c02dd8:	24062000 	li	a2,8192
69c02ddc:	0e701570 	jal	69c055c0 <memset>
69c02de0:	00000000 	nop
69c02de4:	8fc40068 	lw	a0,104(s8)
69c02de8:	3c0269c0 	lui	v0,0x69c0
69c02dec:	2445704c 	addiu	a1,v0,28748
69c02df0:	240616d0 	li	a2,5840
69c02df4:	0e7014f0 	jal	69c053c0 <memcpy>
69c02df8:	00000000 	nop
69c02dfc:	8fc3008c 	lw	v1,140(s8)
69c02e00:	8fc20070 	lw	v0,112(s8)
69c02e04:	70621802 	mul	v1,v1,v0
69c02e08:	8fc20084 	lw	v0,132(s8)
69c02e0c:	00621821 	addu	v1,v1,v0
69c02e10:	8fc200a4 	lw	v0,164(s8)
69c02e14:	70621002 	mul	v0,v1,v0
69c02e18:	afc2009c 	sw	v0,156(s8)
69c02e1c:	8fc2009c 	lw	v0,156(s8)
69c02e20:	000227c3 	sra	a0,v0,0x1f
69c02e24:	8fc2009c 	lw	v0,156(s8)
69c02e28:	00801821 	move	v1,a0
69c02e2c:	afa00010 	sw	zero,16(sp)
69c02e30:	8fc400c0 	lw	a0,192(s8)
69c02e34:	00403021 	move	a2,v0
69c02e38:	00603821 	move	a3,v1
69c02e3c:	0e701611 	jal	69c05844 <sys_lseek>
69c02e40:	00000000 	nop
69c02e44:	8fc30094 	lw	v1,148(s8)
69c02e48:	8fc200a4 	lw	v0,164(s8)
69c02e4c:	70621802 	mul	v1,v1,v0
69c02e50:	8fc20070 	lw	v0,112(s8)
69c02e54:	70621002 	mul	v0,v1,v0
69c02e58:	afc2009c 	sw	v0,156(s8)
69c02e5c:	8fc400c0 	lw	a0,192(s8)
69c02e60:	8fc50068 	lw	a1,104(s8)
69c02e64:	24062000 	li	a2,8192
69c02e68:	0e70160e 	jal	69c05838 <sys_write>
69c02e6c:	00000000 	nop
69c02e70:	afc200a0 	sw	v0,160(s8)
69c02e74:	8fc40068 	lw	a0,104(s8)
69c02e78:	00002821 	move	a1,zero
69c02e7c:	24062000 	li	a2,8192
69c02e80:	0e701570 	jal	69c055c0 <memset>
69c02e84:	00000000 	nop
69c02e88:	24022000 	li	v0,8192
69c02e8c:	afc20098 	sw	v0,152(s8)
69c02e90:	8fc20098 	lw	v0,152(s8)
69c02e94:	8fc3009c 	lw	v1,156(s8)
69c02e98:	0043102a 	slt	v0,v0,v1
69c02e9c:	1040000c 	beqz	v0,69c02ed0 <exfat_format+0x994>
69c02ea0:	00000000 	nop
69c02ea4:	8fc400c0 	lw	a0,192(s8)
69c02ea8:	8fc50068 	lw	a1,104(s8)
69c02eac:	24062000 	li	a2,8192
69c02eb0:	0e70160e 	jal	69c05838 <sys_write>
69c02eb4:	00000000 	nop
69c02eb8:	afc200a0 	sw	v0,160(s8)
69c02ebc:	8fc20098 	lw	v0,152(s8)
69c02ec0:	24422000 	addiu	v0,v0,8192
69c02ec4:	afc20098 	sw	v0,152(s8)
69c02ec8:	1000fff1 	b	69c02e90 <exfat_format+0x954>
69c02ecc:	00000000 	nop
69c02ed0:	8fc3008c 	lw	v1,140(s8)
69c02ed4:	8fc20094 	lw	v0,148(s8)
69c02ed8:	00621821 	addu	v1,v1,v0
69c02edc:	8fc20070 	lw	v0,112(s8)
69c02ee0:	70621802 	mul	v1,v1,v0
69c02ee4:	8fc20084 	lw	v0,132(s8)
69c02ee8:	00621821 	addu	v1,v1,v0
69c02eec:	8fc200a4 	lw	v0,164(s8)
69c02ef0:	70621002 	mul	v0,v1,v0
69c02ef4:	afc2009c 	sw	v0,156(s8)
69c02ef8:	8fc2009c 	lw	v0,156(s8)
69c02efc:	000227c3 	sra	a0,v0,0x1f
69c02f00:	8fc2009c 	lw	v0,156(s8)
69c02f04:	00801821 	move	v1,a0
69c02f08:	afa00010 	sw	zero,16(sp)
69c02f0c:	8fc400c0 	lw	a0,192(s8)
69c02f10:	00403021 	move	a2,v0
69c02f14:	00603821 	move	a3,v1
69c02f18:	0e701611 	jal	69c05844 <sys_lseek>
69c02f1c:	00000000 	nop
69c02f20:	8fc30070 	lw	v1,112(s8)
69c02f24:	8fc200a4 	lw	v0,164(s8)
69c02f28:	70621002 	mul	v0,v1,v0
69c02f2c:	afc2009c 	sw	v0,156(s8)
69c02f30:	8fc40068 	lw	a0,104(s8)
69c02f34:	00002821 	move	a1,zero
69c02f38:	24062000 	li	a2,8192
69c02f3c:	0e701570 	jal	69c055c0 <memset>
69c02f40:	00000000 	nop
69c02f44:	8fc20068 	lw	v0,104(s8)
69c02f48:	afc20058 	sw	v0,88(s8)
69c02f4c:	8fc30058 	lw	v1,88(s8)
69c02f50:	24020003 	li	v0,3
69c02f54:	a0620000 	sb	v0,0(v1)
69c02f58:	8fc20058 	lw	v0,88(s8)
69c02f5c:	24420020 	addiu	v0,v0,32
69c02f60:	afc20058 	sw	v0,88(s8)
69c02f64:	8fc30058 	lw	v1,88(s8)
69c02f68:	2402ff81 	li	v0,-127
69c02f6c:	a0620000 	sb	v0,0(v1)
69c02f70:	8fc30058 	lw	v1,88(s8)
69c02f74:	24020002 	li	v0,2
69c02f78:	ac620014 	sw	v0,20(v1)
69c02f7c:	8fc30058 	lw	v1,88(s8)
69c02f80:	8fc2007c 	lw	v0,124(s8)
69c02f84:	ac620018 	sw	v0,24(v1)
69c02f88:	000217c3 	sra	v0,v0,0x1f
69c02f8c:	ac62001c 	sw	v0,28(v1)
69c02f90:	8fc20058 	lw	v0,88(s8)
69c02f94:	24420020 	addiu	v0,v0,32
69c02f98:	afc20058 	sw	v0,88(s8)
69c02f9c:	8fc30058 	lw	v1,88(s8)
69c02fa0:	2402ff82 	li	v0,-126
69c02fa4:	a0620000 	sb	v0,0(v1)
69c02fa8:	8fc30058 	lw	v1,88(s8)
69c02fac:	3c02e619 	lui	v0,0xe619
69c02fb0:	3442d30d 	ori	v0,v0,0xd30d
69c02fb4:	ac620004 	sw	v0,4(v1)
69c02fb8:	8fc30058 	lw	v1,88(s8)
69c02fbc:	8fc2008c 	lw	v0,140(s8)
69c02fc0:	24420002 	addiu	v0,v0,2
69c02fc4:	ac620014 	sw	v0,20(v1)
69c02fc8:	8fc40058 	lw	a0,88(s8)
69c02fcc:	240216cc 	li	v0,5836
69c02fd0:	00001821 	move	v1,zero
69c02fd4:	ac820018 	sw	v0,24(a0)
69c02fd8:	ac83001c 	sw	v1,28(a0)
69c02fdc:	8fc400c0 	lw	a0,192(s8)
69c02fe0:	8fc50068 	lw	a1,104(s8)
69c02fe4:	24062000 	li	a2,8192
69c02fe8:	0e70160e 	jal	69c05838 <sys_write>
69c02fec:	00000000 	nop
69c02ff0:	afc200a0 	sw	v0,160(s8)
69c02ff4:	8fc40068 	lw	a0,104(s8)
69c02ff8:	00002821 	move	a1,zero
69c02ffc:	24062000 	li	a2,8192
69c03000:	0e701570 	jal	69c055c0 <memset>
69c03004:	00000000 	nop
69c03008:	8fc30070 	lw	v1,112(s8)
69c0300c:	8fc200a4 	lw	v0,164(s8)
69c03010:	70621002 	mul	v0,v1,v0
69c03014:	afc2009c 	sw	v0,156(s8)
69c03018:	24022000 	li	v0,8192
69c0301c:	afc20098 	sw	v0,152(s8)
69c03020:	8fc20098 	lw	v0,152(s8)
69c03024:	8fc3009c 	lw	v1,156(s8)
69c03028:	0043102a 	slt	v0,v0,v1
69c0302c:	1040000c 	beqz	v0,69c03060 <exfat_format+0xb24>
69c03030:	00000000 	nop
69c03034:	8fc400c0 	lw	a0,192(s8)
69c03038:	8fc50068 	lw	a1,104(s8)
69c0303c:	24062000 	li	a2,8192
69c03040:	0e70160e 	jal	69c05838 <sys_write>
69c03044:	00000000 	nop
69c03048:	afc200a0 	sw	v0,160(s8)
69c0304c:	8fc20098 	lw	v0,152(s8)
69c03050:	24422000 	addiu	v0,v0,8192
69c03054:	afc20098 	sw	v0,152(s8)
69c03058:	1000fff1 	b	69c03020 <exfat_format+0xae4>
69c0305c:	00000000 	nop
69c03060:	afc000a0 	sw	zero,160(s8)
69c03064:	8fc20068 	lw	v0,104(s8)
69c03068:	10400004 	beqz	v0,69c0307c <exfat_format+0xb40>
69c0306c:	00000000 	nop
69c03070:	8fc40068 	lw	a0,104(s8)
69c03074:	0e701632 	jal	69c058c8 <kfree>
69c03078:	00000000 	nop
69c0307c:	8fc200a0 	lw	v0,160(s8)
69c03080:	03c0e821 	move	sp,s8
69c03084:	8fbf00bc 	lw	ra,188(sp)
69c03088:	8fbe00b8 	lw	s8,184(sp)
69c0308c:	27bd00c0 	addiu	sp,sp,192
69c03090:	03e00008 	jr	ra
69c03094:	00000000 	nop

69c03098 <fs_os_formatfat16>:
69c03098:	27bdff50 	addiu	sp,sp,-176
69c0309c:	afbf00ac 	sw	ra,172(sp)
69c030a0:	afbe00a8 	sw	s8,168(sp)
69c030a4:	03a0f021 	move	s8,sp
69c030a8:	afc400b0 	sw	a0,176(s8)
69c030ac:	8fc400b0 	lw	a0,176(s8)
69c030b0:	27c50018 	addiu	a1,s8,24
69c030b4:	0e701617 	jal	69c0585c <sys_fstat>
69c030b8:	00000000 	nop
69c030bc:	afc20070 	sw	v0,112(s8)
69c030c0:	8fc20070 	lw	v0,112(s8)
69c030c4:	04410003 	bgez	v0,69c030d4 <fs_os_formatfat16+0x3c>
69c030c8:	00000000 	nop
69c030cc:	10000262 	b	69c03a58 <fs_os_formatfat16+0x9c0>
69c030d0:	00000000 	nop
69c030d4:	8fc20044 	lw	v0,68(s8)
69c030d8:	afc20058 	sw	v0,88(s8)
69c030dc:	2402ffea 	li	v0,-22
69c030e0:	afc20070 	sw	v0,112(s8)
69c030e4:	24020200 	li	v0,512
69c030e8:	afc20064 	sw	v0,100(s8)
69c030ec:	8fc20064 	lw	v0,100(s8)
69c030f0:	afc20088 	sw	v0,136(s8)
69c030f4:	8fc20088 	lw	v0,136(s8)
69c030f8:	04410004 	bgez	v0,69c0310c <fs_os_formatfat16+0x74>
69c030fc:	00000000 	nop
69c03100:	8fc30088 	lw	v1,136(s8)
69c03104:	246301ff 	addiu	v1,v1,511
69c03108:	afc30088 	sw	v1,136(s8)
69c0310c:	8fc30088 	lw	v1,136(s8)
69c03110:	00031243 	sra	v0,v1,0x9
69c03114:	afc2006c 	sw	v0,108(s8)
69c03118:	8fc30058 	lw	v1,88(s8)
69c0311c:	8fc2006c 	lw	v0,108(s8)
69c03120:	0062001a 	div	zero,v1,v0
69c03124:	004001f4 	teq	v0,zero,0x7
69c03128:	00001012 	mflo	v0
69c0312c:	afc2005c 	sw	v0,92(s8)
69c03130:	8fc2005c 	lw	v0,92(s8)
69c03134:	28421016 	slti	v0,v0,4118
69c03138:	10400003 	beqz	v0,69c03148 <fs_os_formatfat16+0xb0>
69c0313c:	00000000 	nop
69c03140:	10000245 	b	69c03a58 <fs_os_formatfat16+0x9c0>
69c03144:	00000000 	nop
69c03148:	8fc2005c 	lw	v0,92(s8)
69c0314c:	3403ffff 	li	v1,0xffff
69c03150:	0062102a 	slt	v0,v1,v0
69c03154:	14400005 	bnez	v0,69c0316c <fs_os_formatfat16+0xd4>
69c03158:	00000000 	nop
69c0315c:	24020001 	li	v0,1
69c03160:	afc20060 	sw	v0,96(s8)
69c03164:	1000003b 	b	69c03254 <fs_os_formatfat16+0x1bc>
69c03168:	00000000 	nop
69c0316c:	8fc3005c 	lw	v1,92(s8)
69c03170:	3c020001 	lui	v0,0x1
69c03174:	3442ffff 	ori	v0,v0,0xffff
69c03178:	0043102a 	slt	v0,v0,v1
69c0317c:	14400005 	bnez	v0,69c03194 <fs_os_formatfat16+0xfc>
69c03180:	00000000 	nop
69c03184:	24020002 	li	v0,2
69c03188:	afc20060 	sw	v0,96(s8)
69c0318c:	10000031 	b	69c03254 <fs_os_formatfat16+0x1bc>
69c03190:	00000000 	nop
69c03194:	8fc3005c 	lw	v1,92(s8)
69c03198:	3c020003 	lui	v0,0x3
69c0319c:	3442ffff 	ori	v0,v0,0xffff
69c031a0:	0043102a 	slt	v0,v0,v1
69c031a4:	14400005 	bnez	v0,69c031bc <fs_os_formatfat16+0x124>
69c031a8:	00000000 	nop
69c031ac:	24020004 	li	v0,4
69c031b0:	afc20060 	sw	v0,96(s8)
69c031b4:	10000027 	b	69c03254 <fs_os_formatfat16+0x1bc>
69c031b8:	00000000 	nop
69c031bc:	8fc3005c 	lw	v1,92(s8)
69c031c0:	3c020007 	lui	v0,0x7
69c031c4:	3442ffff 	ori	v0,v0,0xffff
69c031c8:	0043102a 	slt	v0,v0,v1
69c031cc:	14400005 	bnez	v0,69c031e4 <fs_os_formatfat16+0x14c>
69c031d0:	00000000 	nop
69c031d4:	24020008 	li	v0,8
69c031d8:	afc20060 	sw	v0,96(s8)
69c031dc:	1000001d 	b	69c03254 <fs_os_formatfat16+0x1bc>
69c031e0:	00000000 	nop
69c031e4:	8fc3005c 	lw	v1,92(s8)
69c031e8:	3c02000f 	lui	v0,0xf
69c031ec:	3442ffff 	ori	v0,v0,0xffff
69c031f0:	0043102a 	slt	v0,v0,v1
69c031f4:	14400005 	bnez	v0,69c0320c <fs_os_formatfat16+0x174>
69c031f8:	00000000 	nop
69c031fc:	24020010 	li	v0,16
69c03200:	afc20060 	sw	v0,96(s8)
69c03204:	10000013 	b	69c03254 <fs_os_formatfat16+0x1bc>
69c03208:	00000000 	nop
69c0320c:	8fc3005c 	lw	v1,92(s8)
69c03210:	3c02001f 	lui	v0,0x1f
69c03214:	3442ffff 	ori	v0,v0,0xffff
69c03218:	0043102a 	slt	v0,v0,v1
69c0321c:	14400005 	bnez	v0,69c03234 <fs_os_formatfat16+0x19c>
69c03220:	00000000 	nop
69c03224:	24020020 	li	v0,32
69c03228:	afc20060 	sw	v0,96(s8)
69c0322c:	10000009 	b	69c03254 <fs_os_formatfat16+0x1bc>
69c03230:	00000000 	nop
69c03234:	8fc3005c 	lw	v1,92(s8)
69c03238:	3c02003f 	lui	v0,0x3f
69c0323c:	3442ffff 	ori	v0,v0,0xffff
69c03240:	0043102a 	slt	v0,v0,v1
69c03244:	14400204 	bnez	v0,69c03a58 <fs_os_formatfat16+0x9c0>
69c03248:	00000000 	nop
69c0324c:	24020040 	li	v0,64
69c03250:	afc20060 	sw	v0,96(s8)
69c03254:	2402fff4 	li	v0,-12
69c03258:	afc20070 	sw	v0,112(s8)
69c0325c:	24042000 	li	a0,8192
69c03260:	240500d0 	li	a1,208
69c03264:	0e70162f 	jal	69c058bc <kmalloc>
69c03268:	00000000 	nop
69c0326c:	afc20074 	sw	v0,116(s8)
69c03270:	8fc20074 	lw	v0,116(s8)
69c03274:	14400003 	bnez	v0,69c03284 <fs_os_formatfat16+0x1ec>
69c03278:	00000000 	nop
69c0327c:	100001f6 	b	69c03a58 <fs_os_formatfat16+0x9c0>
69c03280:	00000000 	nop
69c03284:	8fc20060 	lw	v0,96(s8)
69c03288:	00021040 	sll	v0,v0,0x1
69c0328c:	00021823 	negu	v1,v0
69c03290:	8fc20058 	lw	v0,88(s8)
69c03294:	00621021 	addu	v0,v1,v0
69c03298:	2442ffc0 	addiu	v0,v0,-64
69c0329c:	afc20068 	sw	v0,104(s8)
69c032a0:	8fc30064 	lw	v1,100(s8)
69c032a4:	000317c3 	sra	v0,v1,0x1f
69c032a8:	000217c2 	srl	v0,v0,0x1f
69c032ac:	00621021 	addu	v0,v1,v0
69c032b0:	00021843 	sra	v1,v0,0x1
69c032b4:	8fc20060 	lw	v0,96(s8)
69c032b8:	70621002 	mul	v0,v1,v0
69c032bc:	24420002 	addiu	v0,v0,2
69c032c0:	afc2006c 	sw	v0,108(s8)
69c032c4:	8fc30068 	lw	v1,104(s8)
69c032c8:	8fc2006c 	lw	v0,108(s8)
69c032cc:	0062001a 	div	zero,v1,v0
69c032d0:	004001f4 	teq	v0,zero,0x7
69c032d4:	00001010 	mfhi	v0
69c032d8:	afc20070 	sw	v0,112(s8)
69c032dc:	8fc30068 	lw	v1,104(s8)
69c032e0:	8fc2006c 	lw	v0,108(s8)
69c032e4:	0062001a 	div	zero,v1,v0
69c032e8:	004001f4 	teq	v0,zero,0x7
69c032ec:	00001012 	mflo	v0
69c032f0:	afc20068 	sw	v0,104(s8)
69c032f4:	8fc20070 	lw	v0,112(s8)
69c032f8:	10400004 	beqz	v0,69c0330c <fs_os_formatfat16+0x274>
69c032fc:	00000000 	nop
69c03300:	8fc20068 	lw	v0,104(s8)
69c03304:	24420001 	addiu	v0,v0,1
69c03308:	afc20068 	sw	v0,104(s8)
69c0330c:	8fc30068 	lw	v1,104(s8)
69c03310:	8fc20068 	lw	v0,104(s8)
69c03314:	00621021 	addu	v0,v1,v0
69c03318:	afc20080 	sw	v0,128(s8)
69c0331c:	8fc20080 	lw	v0,128(s8)
69c03320:	3042001f 	andi	v0,v0,0x1f
69c03324:	1040000d 	beqz	v0,69c0335c <fs_os_formatfat16+0x2c4>
69c03328:	00000000 	nop
69c0332c:	8fc20080 	lw	v0,128(s8)
69c03330:	3043001f 	andi	v1,v0,0x1f
69c03334:	8fc20058 	lw	v0,88(s8)
69c03338:	00431023 	subu	v0,v0,v1
69c0333c:	afc20058 	sw	v0,88(s8)
69c03340:	8fc20080 	lw	v0,128(s8)
69c03344:	3043001f 	andi	v1,v0,0x1f
69c03348:	24020020 	li	v0,32
69c0334c:	00431023 	subu	v0,v0,v1
69c03350:	afc20080 	sw	v0,128(s8)
69c03354:	10000003 	b	69c03364 <fs_os_formatfat16+0x2cc>
69c03358:	00000000 	nop
69c0335c:	24020020 	li	v0,32
69c03360:	afc20080 	sw	v0,128(s8)
69c03364:	8fc20068 	lw	v0,104(s8)
69c03368:	afa20010 	sw	v0,16(sp)
69c0336c:	8fc20058 	lw	v0,88(s8)
69c03370:	afa20014 	sw	v0,20(sp)
69c03374:	3c0269c0 	lui	v0,0x69c0
69c03378:	24445a48 	addiu	a0,v0,23112
69c0337c:	3c0269c0 	lui	v0,0x69c0
69c03380:	24455a34 	addiu	a1,v0,23092
69c03384:	240603cb 	li	a2,971
69c03388:	8fc70080 	lw	a3,128(s8)
69c0338c:	0e7015f9 	jal	69c057e4 <printf>
69c03390:	00000000 	nop
69c03394:	8fc40074 	lw	a0,116(s8)
69c03398:	00002821 	move	a1,zero
69c0339c:	24062000 	li	a2,8192
69c033a0:	0e701570 	jal	69c055c0 <memset>
69c033a4:	00000000 	nop
69c033a8:	8fc40074 	lw	a0,116(s8)
69c033ac:	3c0269c1 	lui	v0,0x69c1
69c033b0:	2445891c 	addiu	a1,v0,-30436
69c033b4:	24060200 	li	a2,512
69c033b8:	0e7014f0 	jal	69c053c0 <memcpy>
69c033bc:	00000000 	nop
69c033c0:	8fc30074 	lw	v1,116(s8)
69c033c4:	3c020090 	lui	v0,0x90
69c033c8:	34423eeb 	ori	v0,v0,0x3eeb
69c033cc:	ac620000 	sw	v0,0(v1)
69c033d0:	8fc20074 	lw	v0,116(s8)
69c033d4:	afc2008c 	sw	v0,140(s8)
69c033d8:	8fc20064 	lw	v0,100(s8)
69c033dc:	afc20090 	sw	v0,144(s8)
69c033e0:	8fc30090 	lw	v1,144(s8)
69c033e4:	04610004 	bgez	v1,69c033f8 <fs_os_formatfat16+0x360>
69c033e8:	00000000 	nop
69c033ec:	8fc20090 	lw	v0,144(s8)
69c033f0:	244200ff 	addiu	v0,v0,255
69c033f4:	afc20090 	sw	v0,144(s8)
69c033f8:	8fc30090 	lw	v1,144(s8)
69c033fc:	00031203 	sra	v0,v1,0x8
69c03400:	8fc3008c 	lw	v1,140(s8)
69c03404:	a062000c 	sb	v0,12(v1)
69c03408:	8fc30074 	lw	v1,116(s8)
69c0340c:	8fc20060 	lw	v0,96(s8)
69c03410:	a062000d 	sb	v0,13(v1)
69c03414:	8fc30074 	lw	v1,116(s8)
69c03418:	8fc20080 	lw	v0,128(s8)
69c0341c:	a462000e 	sh	v0,14(v1)
69c03420:	8fc30074 	lw	v1,116(s8)
69c03424:	24020002 	li	v0,2
69c03428:	a0620010 	sb	v0,16(v1)
69c0342c:	8fc30074 	lw	v1,116(s8)
69c03430:	24020002 	li	v0,2
69c03434:	a0620012 	sb	v0,18(v1)
69c03438:	8fc30074 	lw	v1,116(s8)
69c0343c:	2402fff8 	li	v0,-8
69c03440:	a0620015 	sb	v0,21(v1)
69c03444:	8fc30074 	lw	v1,116(s8)
69c03448:	8fc20068 	lw	v0,104(s8)
69c0344c:	a4620016 	sh	v0,22(v1)
69c03450:	8fc20074 	lw	v0,116(s8)
69c03454:	afc20094 	sw	v0,148(s8)
69c03458:	8fc20064 	lw	v0,100(s8)
69c0345c:	afc20098 	sw	v0,152(s8)
69c03460:	8fc30098 	lw	v1,152(s8)
69c03464:	04610004 	bgez	v1,69c03478 <fs_os_formatfat16+0x3e0>
69c03468:	00000000 	nop
69c0346c:	8fc20098 	lw	v0,152(s8)
69c03470:	244201ff 	addiu	v0,v0,511
69c03474:	afc20098 	sw	v0,152(s8)
69c03478:	8fc20098 	lw	v0,152(s8)
69c0347c:	00021a43 	sra	v1,v0,0x9
69c03480:	8fc20058 	lw	v0,88(s8)
69c03484:	0043001a 	div	zero,v0,v1
69c03488:	006001f4 	teq	v1,zero,0x7
69c0348c:	00001012 	mflo	v0
69c03490:	8fc30094 	lw	v1,148(s8)
69c03494:	ac620020 	sw	v0,32(v1)
69c03498:	8fc30074 	lw	v1,116(s8)
69c0349c:	2402ffff 	li	v0,-1
69c034a0:	a46201be 	sh	v0,446(v1)
69c034a4:	8fc30074 	lw	v1,116(s8)
69c034a8:	2402aa55 	li	v0,-21931
69c034ac:	a46201fe 	sh	v0,510(v1)
69c034b0:	8fc20080 	lw	v0,128(s8)
69c034b4:	00021240 	sll	v0,v0,0x9
69c034b8:	28422001 	slti	v0,v0,8193
69c034bc:	14400024 	bnez	v0,69c03550 <fs_os_formatfat16+0x4b8>
69c034c0:	00000000 	nop
69c034c4:	8fc400b0 	lw	a0,176(s8)
69c034c8:	8fc50074 	lw	a1,116(s8)
69c034cc:	24062000 	li	a2,8192
69c034d0:	0e70160e 	jal	69c05838 <sys_write>
69c034d4:	00000000 	nop
69c034d8:	afc20070 	sw	v0,112(s8)
69c034dc:	8fc30070 	lw	v1,112(s8)
69c034e0:	24022000 	li	v0,8192
69c034e4:	10620003 	beq	v1,v0,69c034f4 <fs_os_formatfat16+0x45c>
69c034e8:	00000000 	nop
69c034ec:	1000015e 	b	69c03a68 <fs_os_formatfat16+0x9d0>
69c034f0:	00000000 	nop
69c034f4:	8fc20080 	lw	v0,128(s8)
69c034f8:	2442fff0 	addiu	v0,v0,-16
69c034fc:	afc2006c 	sw	v0,108(s8)
69c03500:	8fc40074 	lw	a0,116(s8)
69c03504:	00002821 	move	a1,zero
69c03508:	24062000 	li	a2,8192
69c0350c:	0e701570 	jal	69c055c0 <memset>
69c03510:	00000000 	nop
69c03514:	8fc2006c 	lw	v0,108(s8)
69c03518:	00021240 	sll	v0,v0,0x9
69c0351c:	8fc400b0 	lw	a0,176(s8)
69c03520:	8fc50074 	lw	a1,116(s8)
69c03524:	00403021 	move	a2,v0
69c03528:	0e70160e 	jal	69c05838 <sys_write>
69c0352c:	00000000 	nop
69c03530:	afc20070 	sw	v0,112(s8)
69c03534:	8fc2006c 	lw	v0,108(s8)
69c03538:	00021a40 	sll	v1,v0,0x9
69c0353c:	8fc20070 	lw	v0,112(s8)
69c03540:	10620012 	beq	v1,v0,69c0358c <fs_os_formatfat16+0x4f4>
69c03544:	00000000 	nop
69c03548:	10000147 	b	69c03a68 <fs_os_formatfat16+0x9d0>
69c0354c:	00000000 	nop
69c03550:	8fc20080 	lw	v0,128(s8)
69c03554:	00021240 	sll	v0,v0,0x9
69c03558:	8fc400b0 	lw	a0,176(s8)
69c0355c:	8fc50074 	lw	a1,116(s8)
69c03560:	00403021 	move	a2,v0
69c03564:	0e70160e 	jal	69c05838 <sys_write>
69c03568:	00000000 	nop
69c0356c:	afc20070 	sw	v0,112(s8)
69c03570:	8fc20080 	lw	v0,128(s8)
69c03574:	00021a40 	sll	v1,v0,0x9
69c03578:	8fc20070 	lw	v0,112(s8)
69c0357c:	10620003 	beq	v1,v0,69c0358c <fs_os_formatfat16+0x4f4>
69c03580:	00000000 	nop
69c03584:	10000138 	b	69c03a68 <fs_os_formatfat16+0x9d0>
69c03588:	00000000 	nop
69c0358c:	8fc20080 	lw	v0,128(s8)
69c03590:	00022240 	sll	a0,v0,0x9
69c03594:	00042fc3 	sra	a1,a0,0x1f
69c03598:	00801021 	move	v0,a0
69c0359c:	00a01821 	move	v1,a1
69c035a0:	afa00010 	sw	zero,16(sp)
69c035a4:	8fc400b0 	lw	a0,176(s8)
69c035a8:	00403021 	move	a2,v0
69c035ac:	00603821 	move	a3,v1
69c035b0:	0e701611 	jal	69c05844 <sys_lseek>
69c035b4:	00000000 	nop
69c035b8:	afc20070 	sw	v0,112(s8)
69c035bc:	8fc40074 	lw	a0,116(s8)
69c035c0:	00002821 	move	a1,zero
69c035c4:	24062000 	li	a2,8192
69c035c8:	0e701570 	jal	69c055c0 <memset>
69c035cc:	00000000 	nop
69c035d0:	8fc30074 	lw	v1,116(s8)
69c035d4:	2402fff8 	li	v0,-8
69c035d8:	ac620000 	sw	v0,0(v1)
69c035dc:	8fc20080 	lw	v0,128(s8)
69c035e0:	3042000f 	andi	v0,v0,0xf
69c035e4:	1040001b 	beqz	v0,69c03654 <fs_os_formatfat16+0x5bc>
69c035e8:	00000000 	nop
69c035ec:	8fc20080 	lw	v0,128(s8)
69c035f0:	3043000f 	andi	v1,v0,0xf
69c035f4:	24020010 	li	v0,16
69c035f8:	00431023 	subu	v0,v0,v1
69c035fc:	afc2006c 	sw	v0,108(s8)
69c03600:	8fc2006c 	lw	v0,108(s8)
69c03604:	00021240 	sll	v0,v0,0x9
69c03608:	8fc400b0 	lw	a0,176(s8)
69c0360c:	8fc50074 	lw	a1,116(s8)
69c03610:	00403021 	move	a2,v0
69c03614:	0e70160e 	jal	69c05838 <sys_write>
69c03618:	00000000 	nop
69c0361c:	afc20070 	sw	v0,112(s8)
69c03620:	8fc2006c 	lw	v0,108(s8)
69c03624:	00021a40 	sll	v1,v0,0x9
69c03628:	8fc20070 	lw	v0,112(s8)
69c0362c:	10620003 	beq	v1,v0,69c0363c <fs_os_formatfat16+0x5a4>
69c03630:	00000000 	nop
69c03634:	1000010c 	b	69c03a68 <fs_os_formatfat16+0x9d0>
69c03638:	00000000 	nop
69c0363c:	8fc20068 	lw	v0,104(s8)
69c03640:	8fc3006c 	lw	v1,108(s8)
69c03644:	00431023 	subu	v0,v0,v1
69c03648:	afc2007c 	sw	v0,124(s8)
69c0364c:	10000010 	b	69c03690 <fs_os_formatfat16+0x5f8>
69c03650:	00000000 	nop
69c03654:	8fc400b0 	lw	a0,176(s8)
69c03658:	8fc50074 	lw	a1,116(s8)
69c0365c:	24062000 	li	a2,8192
69c03660:	0e70160e 	jal	69c05838 <sys_write>
69c03664:	00000000 	nop
69c03668:	afc20070 	sw	v0,112(s8)
69c0366c:	8fc30070 	lw	v1,112(s8)
69c03670:	24022000 	li	v0,8192
69c03674:	10620003 	beq	v1,v0,69c03684 <fs_os_formatfat16+0x5ec>
69c03678:	00000000 	nop
69c0367c:	100000fa 	b	69c03a68 <fs_os_formatfat16+0x9d0>
69c03680:	00000000 	nop
69c03684:	8fc20068 	lw	v0,104(s8)
69c03688:	2442fff0 	addiu	v0,v0,-16
69c0368c:	afc2007c 	sw	v0,124(s8)
69c03690:	8fc40074 	lw	a0,116(s8)
69c03694:	00002821 	move	a1,zero
69c03698:	24062000 	li	a2,8192
69c0369c:	0e701570 	jal	69c055c0 <memset>
69c036a0:	00000000 	nop
69c036a4:	8fc2007c 	lw	v0,124(s8)
69c036a8:	afc2009c 	sw	v0,156(s8)
69c036ac:	8fc2009c 	lw	v0,156(s8)
69c036b0:	04410004 	bgez	v0,69c036c4 <fs_os_formatfat16+0x62c>
69c036b4:	00000000 	nop
69c036b8:	8fc3009c 	lw	v1,156(s8)
69c036bc:	2463000f 	addiu	v1,v1,15
69c036c0:	afc3009c 	sw	v1,156(s8)
69c036c4:	8fc3009c 	lw	v1,156(s8)
69c036c8:	00031103 	sra	v0,v1,0x4
69c036cc:	afc20078 	sw	v0,120(s8)
69c036d0:	afc0006c 	sw	zero,108(s8)
69c036d4:	8fc2006c 	lw	v0,108(s8)
69c036d8:	8fc30078 	lw	v1,120(s8)
69c036dc:	0043102a 	slt	v0,v0,v1
69c036e0:	10400012 	beqz	v0,69c0372c <fs_os_formatfat16+0x694>
69c036e4:	00000000 	nop
69c036e8:	8fc400b0 	lw	a0,176(s8)
69c036ec:	8fc50074 	lw	a1,116(s8)
69c036f0:	24062000 	li	a2,8192
69c036f4:	0e70160e 	jal	69c05838 <sys_write>
69c036f8:	00000000 	nop
69c036fc:	afc20070 	sw	v0,112(s8)
69c03700:	8fc30070 	lw	v1,112(s8)
69c03704:	24022000 	li	v0,8192
69c03708:	10620003 	beq	v1,v0,69c03718 <fs_os_formatfat16+0x680>
69c0370c:	00000000 	nop
69c03710:	100000d5 	b	69c03a68 <fs_os_formatfat16+0x9d0>
69c03714:	00000000 	nop
69c03718:	8fc2006c 	lw	v0,108(s8)
69c0371c:	24420001 	addiu	v0,v0,1
69c03720:	afc2006c 	sw	v0,108(s8)
69c03724:	1000ffeb 	b	69c036d4 <fs_os_formatfat16+0x63c>
69c03728:	00000000 	nop
69c0372c:	8fc40074 	lw	a0,116(s8)
69c03730:	00002821 	move	a1,zero
69c03734:	24062000 	li	a2,8192
69c03738:	0e701570 	jal	69c055c0 <memset>
69c0373c:	00000000 	nop
69c03740:	8fc2007c 	lw	v0,124(s8)
69c03744:	3042000f 	andi	v0,v0,0xf
69c03748:	afc2006c 	sw	v0,108(s8)
69c0374c:	8fc2006c 	lw	v0,108(s8)
69c03750:	00021240 	sll	v0,v0,0x9
69c03754:	8fc400b0 	lw	a0,176(s8)
69c03758:	8fc50074 	lw	a1,116(s8)
69c0375c:	00403021 	move	a2,v0
69c03760:	0e70160e 	jal	69c05838 <sys_write>
69c03764:	00000000 	nop
69c03768:	afc20070 	sw	v0,112(s8)
69c0376c:	8fc2006c 	lw	v0,108(s8)
69c03770:	00021a40 	sll	v1,v0,0x9
69c03774:	8fc20070 	lw	v0,112(s8)
69c03778:	10620003 	beq	v1,v0,69c03788 <fs_os_formatfat16+0x6f0>
69c0377c:	00000000 	nop
69c03780:	100000b9 	b	69c03a68 <fs_os_formatfat16+0x9d0>
69c03784:	00000000 	nop
69c03788:	8fc30080 	lw	v1,128(s8)
69c0378c:	8fc20068 	lw	v0,104(s8)
69c03790:	00621021 	addu	v0,v1,v0
69c03794:	00022240 	sll	a0,v0,0x9
69c03798:	00042fc3 	sra	a1,a0,0x1f
69c0379c:	00801021 	move	v0,a0
69c037a0:	00a01821 	move	v1,a1
69c037a4:	afa00010 	sw	zero,16(sp)
69c037a8:	8fc400b0 	lw	a0,176(s8)
69c037ac:	00403021 	move	a2,v0
69c037b0:	00603821 	move	a3,v1
69c037b4:	0e701611 	jal	69c05844 <sys_lseek>
69c037b8:	00000000 	nop
69c037bc:	afc20070 	sw	v0,112(s8)
69c037c0:	8fc40074 	lw	a0,116(s8)
69c037c4:	00002821 	move	a1,zero
69c037c8:	24062000 	li	a2,8192
69c037cc:	0e701570 	jal	69c055c0 <memset>
69c037d0:	00000000 	nop
69c037d4:	8fc30074 	lw	v1,116(s8)
69c037d8:	2402fff8 	li	v0,-8
69c037dc:	ac620000 	sw	v0,0(v1)
69c037e0:	8fc30080 	lw	v1,128(s8)
69c037e4:	8fc20068 	lw	v0,104(s8)
69c037e8:	00621021 	addu	v0,v1,v0
69c037ec:	3042000f 	andi	v0,v0,0xf
69c037f0:	1040001d 	beqz	v0,69c03868 <fs_os_formatfat16+0x7d0>
69c037f4:	00000000 	nop
69c037f8:	8fc30080 	lw	v1,128(s8)
69c037fc:	8fc20068 	lw	v0,104(s8)
69c03800:	00621021 	addu	v0,v1,v0
69c03804:	3043000f 	andi	v1,v0,0xf
69c03808:	24020010 	li	v0,16
69c0380c:	00431023 	subu	v0,v0,v1
69c03810:	afc2006c 	sw	v0,108(s8)
69c03814:	8fc2006c 	lw	v0,108(s8)
69c03818:	00021240 	sll	v0,v0,0x9
69c0381c:	8fc400b0 	lw	a0,176(s8)
69c03820:	8fc50074 	lw	a1,116(s8)
69c03824:	00403021 	move	a2,v0
69c03828:	0e70160e 	jal	69c05838 <sys_write>
69c0382c:	00000000 	nop
69c03830:	afc20070 	sw	v0,112(s8)
69c03834:	8fc2006c 	lw	v0,108(s8)
69c03838:	00021a40 	sll	v1,v0,0x9
69c0383c:	8fc20070 	lw	v0,112(s8)
69c03840:	10620003 	beq	v1,v0,69c03850 <fs_os_formatfat16+0x7b8>
69c03844:	00000000 	nop
69c03848:	10000087 	b	69c03a68 <fs_os_formatfat16+0x9d0>
69c0384c:	00000000 	nop
69c03850:	8fc20068 	lw	v0,104(s8)
69c03854:	8fc3006c 	lw	v1,108(s8)
69c03858:	00431023 	subu	v0,v0,v1
69c0385c:	afc2007c 	sw	v0,124(s8)
69c03860:	10000010 	b	69c038a4 <fs_os_formatfat16+0x80c>
69c03864:	00000000 	nop
69c03868:	8fc400b0 	lw	a0,176(s8)
69c0386c:	8fc50074 	lw	a1,116(s8)
69c03870:	24062000 	li	a2,8192
69c03874:	0e70160e 	jal	69c05838 <sys_write>
69c03878:	00000000 	nop
69c0387c:	afc20070 	sw	v0,112(s8)
69c03880:	8fc30070 	lw	v1,112(s8)
69c03884:	24022000 	li	v0,8192
69c03888:	10620003 	beq	v1,v0,69c03898 <fs_os_formatfat16+0x800>
69c0388c:	00000000 	nop
69c03890:	10000075 	b	69c03a68 <fs_os_formatfat16+0x9d0>
69c03894:	00000000 	nop
69c03898:	8fc20068 	lw	v0,104(s8)
69c0389c:	2442fff0 	addiu	v0,v0,-16
69c038a0:	afc2007c 	sw	v0,124(s8)
69c038a4:	8fc40074 	lw	a0,116(s8)
69c038a8:	00002821 	move	a1,zero
69c038ac:	24062000 	li	a2,8192
69c038b0:	0e701570 	jal	69c055c0 <memset>
69c038b4:	00000000 	nop
69c038b8:	8fc2007c 	lw	v0,124(s8)
69c038bc:	afc200a0 	sw	v0,160(s8)
69c038c0:	8fc200a0 	lw	v0,160(s8)
69c038c4:	04410004 	bgez	v0,69c038d8 <fs_os_formatfat16+0x840>
69c038c8:	00000000 	nop
69c038cc:	8fc300a0 	lw	v1,160(s8)
69c038d0:	2463000f 	addiu	v1,v1,15
69c038d4:	afc300a0 	sw	v1,160(s8)
69c038d8:	8fc300a0 	lw	v1,160(s8)
69c038dc:	00031103 	sra	v0,v1,0x4
69c038e0:	afc20078 	sw	v0,120(s8)
69c038e4:	afc0006c 	sw	zero,108(s8)
69c038e8:	8fc2006c 	lw	v0,108(s8)
69c038ec:	8fc30078 	lw	v1,120(s8)
69c038f0:	0043102a 	slt	v0,v0,v1
69c038f4:	10400012 	beqz	v0,69c03940 <fs_os_formatfat16+0x8a8>
69c038f8:	00000000 	nop
69c038fc:	8fc400b0 	lw	a0,176(s8)
69c03900:	8fc50074 	lw	a1,116(s8)
69c03904:	24062000 	li	a2,8192
69c03908:	0e70160e 	jal	69c05838 <sys_write>
69c0390c:	00000000 	nop
69c03910:	afc20070 	sw	v0,112(s8)
69c03914:	8fc30070 	lw	v1,112(s8)
69c03918:	24022000 	li	v0,8192
69c0391c:	10620003 	beq	v1,v0,69c0392c <fs_os_formatfat16+0x894>
69c03920:	00000000 	nop
69c03924:	10000050 	b	69c03a68 <fs_os_formatfat16+0x9d0>
69c03928:	00000000 	nop
69c0392c:	8fc2006c 	lw	v0,108(s8)
69c03930:	24420001 	addiu	v0,v0,1
69c03934:	afc2006c 	sw	v0,108(s8)
69c03938:	1000ffeb 	b	69c038e8 <fs_os_formatfat16+0x850>
69c0393c:	00000000 	nop
69c03940:	8fc40074 	lw	a0,116(s8)
69c03944:	00002821 	move	a1,zero
69c03948:	24062000 	li	a2,8192
69c0394c:	0e701570 	jal	69c055c0 <memset>
69c03950:	00000000 	nop
69c03954:	8fc2007c 	lw	v0,124(s8)
69c03958:	3042000f 	andi	v0,v0,0xf
69c0395c:	afc2006c 	sw	v0,108(s8)
69c03960:	8fc2006c 	lw	v0,108(s8)
69c03964:	00021240 	sll	v0,v0,0x9
69c03968:	8fc400b0 	lw	a0,176(s8)
69c0396c:	8fc50074 	lw	a1,116(s8)
69c03970:	00403021 	move	a2,v0
69c03974:	0e70160e 	jal	69c05838 <sys_write>
69c03978:	00000000 	nop
69c0397c:	afc20070 	sw	v0,112(s8)
69c03980:	8fc2006c 	lw	v0,108(s8)
69c03984:	00021a40 	sll	v1,v0,0x9
69c03988:	8fc20070 	lw	v0,112(s8)
69c0398c:	10620003 	beq	v1,v0,69c0399c <fs_os_formatfat16+0x904>
69c03990:	00000000 	nop
69c03994:	10000034 	b	69c03a68 <fs_os_formatfat16+0x9d0>
69c03998:	00000000 	nop
69c0399c:	8fc30080 	lw	v1,128(s8)
69c039a0:	8fc20068 	lw	v0,104(s8)
69c039a4:	00621821 	addu	v1,v1,v0
69c039a8:	8fc20068 	lw	v0,104(s8)
69c039ac:	00621021 	addu	v0,v1,v0
69c039b0:	00022240 	sll	a0,v0,0x9
69c039b4:	00042fc3 	sra	a1,a0,0x1f
69c039b8:	00801021 	move	v0,a0
69c039bc:	00a01821 	move	v1,a1
69c039c0:	afa00010 	sw	zero,16(sp)
69c039c4:	8fc400b0 	lw	a0,176(s8)
69c039c8:	00403021 	move	a2,v0
69c039cc:	00603821 	move	a3,v1
69c039d0:	0e701611 	jal	69c05844 <sys_lseek>
69c039d4:	00000000 	nop
69c039d8:	afc20070 	sw	v0,112(s8)
69c039dc:	8fc40074 	lw	a0,116(s8)
69c039e0:	00002821 	move	a1,zero
69c039e4:	24062000 	li	a2,8192
69c039e8:	0e701570 	jal	69c055c0 <memset>
69c039ec:	00000000 	nop
69c039f0:	24020002 	li	v0,2
69c039f4:	afc2006c 	sw	v0,108(s8)
69c039f8:	8fc2006c 	lw	v0,108(s8)
69c039fc:	18400012 	blez	v0,69c03a48 <fs_os_formatfat16+0x9b0>
69c03a00:	00000000 	nop
69c03a04:	8fc400b0 	lw	a0,176(s8)
69c03a08:	8fc50074 	lw	a1,116(s8)
69c03a0c:	24062000 	li	a2,8192
69c03a10:	0e70160e 	jal	69c05838 <sys_write>
69c03a14:	00000000 	nop
69c03a18:	afc20070 	sw	v0,112(s8)
69c03a1c:	8fc30070 	lw	v1,112(s8)
69c03a20:	24022000 	li	v0,8192
69c03a24:	10620003 	beq	v1,v0,69c03a34 <fs_os_formatfat16+0x99c>
69c03a28:	00000000 	nop
69c03a2c:	1000000e 	b	69c03a68 <fs_os_formatfat16+0x9d0>
69c03a30:	00000000 	nop
69c03a34:	8fc2006c 	lw	v0,108(s8)
69c03a38:	2442ffff 	addiu	v0,v0,-1
69c03a3c:	afc2006c 	sw	v0,108(s8)
69c03a40:	1000ffed 	b	69c039f8 <fs_os_formatfat16+0x960>
69c03a44:	00000000 	nop
69c03a48:	afc00070 	sw	zero,112(s8)
69c03a4c:	8fc40074 	lw	a0,116(s8)
69c03a50:	0e701632 	jal	69c058c8 <kfree>
69c03a54:	00000000 	nop
69c03a58:	8fc20070 	lw	v0,112(s8)
69c03a5c:	afc20084 	sw	v0,132(s8)
69c03a60:	10000006 	b	69c03a7c <fs_os_formatfat16+0x9e4>
69c03a64:	00000000 	nop
69c03a68:	8fc40074 	lw	a0,116(s8)
69c03a6c:	0e701632 	jal	69c058c8 <kfree>
69c03a70:	00000000 	nop
69c03a74:	2402fffb 	li	v0,-5
69c03a78:	afc20084 	sw	v0,132(s8)
69c03a7c:	8fc20084 	lw	v0,132(s8)
69c03a80:	03c0e821 	move	sp,s8
69c03a84:	8fbf00ac 	lw	ra,172(sp)
69c03a88:	8fbe00a8 	lw	s8,168(sp)
69c03a8c:	27bd00b0 	addiu	sp,sp,176
69c03a90:	03e00008 	jr	ra
69c03a94:	00000000 	nop

69c03a98 <fs_os_formatfat32>:
69c03a98:	27bdff48 	addiu	sp,sp,-184
69c03a9c:	afbf00b4 	sw	ra,180(sp)
69c03aa0:	afbe00b0 	sw	s8,176(sp)
69c03aa4:	03a0f021 	move	s8,sp
69c03aa8:	afc400b8 	sw	a0,184(s8)
69c03aac:	afc500bc 	sw	a1,188(s8)
69c03ab0:	afc0008c 	sw	zero,140(s8)
69c03ab4:	8fc400b8 	lw	a0,184(s8)
69c03ab8:	27c50018 	addiu	a1,s8,24
69c03abc:	0e701617 	jal	69c0585c <sys_fstat>
69c03ac0:	00000000 	nop
69c03ac4:	afc20070 	sw	v0,112(s8)
69c03ac8:	8fc20070 	lw	v0,112(s8)
69c03acc:	04410003 	bgez	v0,69c03adc <fs_os_formatfat32+0x44>
69c03ad0:	00000000 	nop
69c03ad4:	100003a4 	b	69c04968 <fs_os_formatfat32+0xed0>
69c03ad8:	00000000 	nop
69c03adc:	8fc20044 	lw	v0,68(s8)
69c03ae0:	afc20058 	sw	v0,88(s8)
69c03ae4:	2402ffea 	li	v0,-22
69c03ae8:	afc20070 	sw	v0,112(s8)
69c03aec:	8fc400bc 	lw	a0,188(s8)
69c03af0:	3c0269c0 	lui	v0,0x69c0
69c03af4:	24455a88 	addiu	a1,v0,23176
69c03af8:	0e7014bd 	jal	69c052f4 <strstr>
69c03afc:	00000000 	nop
69c03b00:	1040000b 	beqz	v0,69c03b30 <fs_os_formatfat32+0x98>
69c03b04:	00000000 	nop
69c03b08:	27c2008c 	addiu	v0,s8,140
69c03b0c:	8fc400b8 	lw	a0,184(s8)
69c03b10:	2405038a 	li	a1,906
69c03b14:	00403021 	move	a2,v0
69c03b18:	0e70161d 	jal	69c05874 <sys_ioctl>
69c03b1c:	00000000 	nop
69c03b20:	04410005 	bgez	v0,69c03b38 <fs_os_formatfat32+0xa0>
69c03b24:	00000000 	nop
69c03b28:	1000038f 	b	69c04968 <fs_os_formatfat32+0xed0>
69c03b2c:	00000000 	nop
69c03b30:	24020200 	li	v0,512
69c03b34:	afc20078 	sw	v0,120(s8)
69c03b38:	3c0269c0 	lui	v0,0x69c0
69c03b3c:	24445a94 	addiu	a0,v0,23188
69c03b40:	3c0269c0 	lui	v0,0x69c0
69c03b44:	24455a74 	addiu	a1,v0,23156
69c03b48:	240604aa 	li	a2,1194
69c03b4c:	8fc7008c 	lw	a3,140(s8)
69c03b50:	0e7015f9 	jal	69c057e4 <printf>
69c03b54:	00000000 	nop
69c03b58:	8fc3008c 	lw	v1,140(s8)
69c03b5c:	24021000 	li	v0,4096
69c03b60:	14620005 	bne	v1,v0,69c03b78 <fs_os_formatfat32+0xe0>
69c03b64:	00000000 	nop
69c03b68:	24020200 	li	v0,512
69c03b6c:	afc20078 	sw	v0,120(s8)
69c03b70:	10000019 	b	69c03bd8 <fs_os_formatfat32+0x140>
69c03b74:	00000000 	nop
69c03b78:	8fc3008c 	lw	v1,140(s8)
69c03b7c:	24022000 	li	v0,8192
69c03b80:	14620005 	bne	v1,v0,69c03b98 <fs_os_formatfat32+0x100>
69c03b84:	00000000 	nop
69c03b88:	24020400 	li	v0,1024
69c03b8c:	afc20078 	sw	v0,120(s8)
69c03b90:	10000011 	b	69c03bd8 <fs_os_formatfat32+0x140>
69c03b94:	00000000 	nop
69c03b98:	8fc3008c 	lw	v1,140(s8)
69c03b9c:	24024000 	li	v0,16384
69c03ba0:	10620007 	beq	v1,v0,69c03bc0 <fs_os_formatfat32+0x128>
69c03ba4:	00000000 	nop
69c03ba8:	8fc3008c 	lw	v1,140(s8)
69c03bac:	34028000 	li	v0,0x8000
69c03bb0:	10620003 	beq	v1,v0,69c03bc0 <fs_os_formatfat32+0x128>
69c03bb4:	00000000 	nop
69c03bb8:	10000005 	b	69c03bd0 <fs_os_formatfat32+0x138>
69c03bbc:	00000000 	nop
69c03bc0:	24020800 	li	v0,2048
69c03bc4:	afc20078 	sw	v0,120(s8)
69c03bc8:	10000003 	b	69c03bd8 <fs_os_formatfat32+0x140>
69c03bcc:	00000000 	nop
69c03bd0:	24020200 	li	v0,512
69c03bd4:	afc20078 	sw	v0,120(s8)
69c03bd8:	8fc20058 	lw	v0,88(s8)
69c03bdc:	afc2005c 	sw	v0,92(s8)
69c03be0:	8fc3005c 	lw	v1,92(s8)
69c03be4:	3402ffff 	li	v0,0xffff
69c03be8:	0043102a 	slt	v0,v0,v1
69c03bec:	14400003 	bnez	v0,69c03bfc <fs_os_formatfat32+0x164>
69c03bf0:	00000000 	nop
69c03bf4:	1000035c 	b	69c04968 <fs_os_formatfat32+0xed0>
69c03bf8:	00000000 	nop
69c03bfc:	8fc3005c 	lw	v1,92(s8)
69c03c00:	3c020001 	lui	v0,0x1
69c03c04:	3442ffff 	ori	v0,v0,0xffff
69c03c08:	0043102a 	slt	v0,v0,v1
69c03c0c:	14400005 	bnez	v0,69c03c24 <fs_os_formatfat32+0x18c>
69c03c10:	00000000 	nop
69c03c14:	24020001 	li	v0,1
69c03c18:	afc20060 	sw	v0,96(s8)
69c03c1c:	1000003b 	b	69c03d0c <fs_os_formatfat32+0x274>
69c03c20:	00000000 	nop
69c03c24:	8fc3005c 	lw	v1,92(s8)
69c03c28:	3c020003 	lui	v0,0x3
69c03c2c:	3442ffff 	ori	v0,v0,0xffff
69c03c30:	0043102a 	slt	v0,v0,v1
69c03c34:	14400005 	bnez	v0,69c03c4c <fs_os_formatfat32+0x1b4>
69c03c38:	00000000 	nop
69c03c3c:	24020002 	li	v0,2
69c03c40:	afc20060 	sw	v0,96(s8)
69c03c44:	10000031 	b	69c03d0c <fs_os_formatfat32+0x274>
69c03c48:	00000000 	nop
69c03c4c:	8fc3005c 	lw	v1,92(s8)
69c03c50:	3c020007 	lui	v0,0x7
69c03c54:	3442ffff 	ori	v0,v0,0xffff
69c03c58:	0043102a 	slt	v0,v0,v1
69c03c5c:	14400005 	bnez	v0,69c03c74 <fs_os_formatfat32+0x1dc>
69c03c60:	00000000 	nop
69c03c64:	24020004 	li	v0,4
69c03c68:	afc20060 	sw	v0,96(s8)
69c03c6c:	10000027 	b	69c03d0c <fs_os_formatfat32+0x274>
69c03c70:	00000000 	nop
69c03c74:	8fc3005c 	lw	v1,92(s8)
69c03c78:	3c02001f 	lui	v0,0x1f
69c03c7c:	3442ffff 	ori	v0,v0,0xffff
69c03c80:	0043102a 	slt	v0,v0,v1
69c03c84:	14400005 	bnez	v0,69c03c9c <fs_os_formatfat32+0x204>
69c03c88:	00000000 	nop
69c03c8c:	24020004 	li	v0,4
69c03c90:	afc20060 	sw	v0,96(s8)
69c03c94:	1000001d 	b	69c03d0c <fs_os_formatfat32+0x274>
69c03c98:	00000000 	nop
69c03c9c:	8fc3005c 	lw	v1,92(s8)
69c03ca0:	3c02003f 	lui	v0,0x3f
69c03ca4:	3442ffff 	ori	v0,v0,0xffff
69c03ca8:	0043102a 	slt	v0,v0,v1
69c03cac:	14400005 	bnez	v0,69c03cc4 <fs_os_formatfat32+0x22c>
69c03cb0:	00000000 	nop
69c03cb4:	24020008 	li	v0,8
69c03cb8:	afc20060 	sw	v0,96(s8)
69c03cbc:	10000013 	b	69c03d0c <fs_os_formatfat32+0x274>
69c03cc0:	00000000 	nop
69c03cc4:	8fc3005c 	lw	v1,92(s8)
69c03cc8:	3c0203ff 	lui	v0,0x3ff
69c03ccc:	3442ffff 	ori	v0,v0,0xffff
69c03cd0:	0043102a 	slt	v0,v0,v1
69c03cd4:	14400005 	bnez	v0,69c03cec <fs_os_formatfat32+0x254>
69c03cd8:	00000000 	nop
69c03cdc:	24020008 	li	v0,8
69c03ce0:	afc20060 	sw	v0,96(s8)
69c03ce4:	10000009 	b	69c03d0c <fs_os_formatfat32+0x274>
69c03ce8:	00000000 	nop
69c03cec:	8fc3005c 	lw	v1,92(s8)
69c03cf0:	3c020fff 	lui	v0,0xfff
69c03cf4:	3442ffff 	ori	v0,v0,0xffff
69c03cf8:	0043102a 	slt	v0,v0,v1
69c03cfc:	1440031a 	bnez	v0,69c04968 <fs_os_formatfat32+0xed0>
69c03d00:	00000000 	nop
69c03d04:	24020008 	li	v0,8
69c03d08:	afc20060 	sw	v0,96(s8)
69c03d0c:	2402fff4 	li	v0,-12
69c03d10:	afc20070 	sw	v0,112(s8)
69c03d14:	24042000 	li	a0,8192
69c03d18:	240500d0 	li	a1,208
69c03d1c:	0e70162f 	jal	69c058bc <kmalloc>
69c03d20:	00000000 	nop
69c03d24:	afc20074 	sw	v0,116(s8)
69c03d28:	8fc20074 	lw	v0,116(s8)
69c03d2c:	14400003 	bnez	v0,69c03d3c <fs_os_formatfat32+0x2a4>
69c03d30:	00000000 	nop
69c03d34:	1000030c 	b	69c04968 <fs_os_formatfat32+0xed0>
69c03d38:	00000000 	nop
69c03d3c:	8fc20078 	lw	v0,120(s8)
69c03d40:	afc20094 	sw	v0,148(s8)
69c03d44:	8fc20094 	lw	v0,148(s8)
69c03d48:	04410004 	bgez	v0,69c03d5c <fs_os_formatfat32+0x2c4>
69c03d4c:	00000000 	nop
69c03d50:	8fc30094 	lw	v1,148(s8)
69c03d54:	246301ff 	addiu	v1,v1,511
69c03d58:	afc30094 	sw	v1,148(s8)
69c03d5c:	8fc30094 	lw	v1,148(s8)
69c03d60:	00031243 	sra	v0,v1,0x9
69c03d64:	afc2006c 	sw	v0,108(s8)
69c03d68:	8fc30060 	lw	v1,96(s8)
69c03d6c:	8fc2006c 	lw	v0,108(s8)
69c03d70:	70621002 	mul	v0,v1,v0
69c03d74:	00021840 	sll	v1,v0,0x1
69c03d78:	8fc20058 	lw	v0,88(s8)
69c03d7c:	00621021 	addu	v0,v1,v0
69c03d80:	2442ffc0 	addiu	v0,v0,-64
69c03d84:	afc20064 	sw	v0,100(s8)
69c03d88:	8fc30060 	lw	v1,96(s8)
69c03d8c:	8fc2006c 	lw	v0,108(s8)
69c03d90:	70621002 	mul	v0,v1,v0
69c03d94:	000211c0 	sll	v0,v0,0x7
69c03d98:	24420002 	addiu	v0,v0,2
69c03d9c:	afc20068 	sw	v0,104(s8)
69c03da0:	8fc30064 	lw	v1,100(s8)
69c03da4:	8fc20068 	lw	v0,104(s8)
69c03da8:	0062001a 	div	zero,v1,v0
69c03dac:	004001f4 	teq	v0,zero,0x7
69c03db0:	00001010 	mfhi	v0
69c03db4:	afc20070 	sw	v0,112(s8)
69c03db8:	8fc30064 	lw	v1,100(s8)
69c03dbc:	8fc20068 	lw	v0,104(s8)
69c03dc0:	0062001a 	div	zero,v1,v0
69c03dc4:	004001f4 	teq	v0,zero,0x7
69c03dc8:	00001012 	mflo	v0
69c03dcc:	afc20064 	sw	v0,100(s8)
69c03dd0:	8fc20070 	lw	v0,112(s8)
69c03dd4:	10400004 	beqz	v0,69c03de8 <fs_os_formatfat32+0x350>
69c03dd8:	00000000 	nop
69c03ddc:	8fc20064 	lw	v0,100(s8)
69c03de0:	24420001 	addiu	v0,v0,1
69c03de4:	afc20064 	sw	v0,100(s8)
69c03de8:	8fc30064 	lw	v1,100(s8)
69c03dec:	8fc2006c 	lw	v0,108(s8)
69c03df0:	0062001a 	div	zero,v1,v0
69c03df4:	004001f4 	teq	v0,zero,0x7
69c03df8:	00001010 	mfhi	v0
69c03dfc:	afc20070 	sw	v0,112(s8)
69c03e00:	8fc30064 	lw	v1,100(s8)
69c03e04:	8fc2006c 	lw	v0,108(s8)
69c03e08:	0062001a 	div	zero,v1,v0
69c03e0c:	004001f4 	teq	v0,zero,0x7
69c03e10:	00001012 	mflo	v0
69c03e14:	afc20064 	sw	v0,100(s8)
69c03e18:	8fc20070 	lw	v0,112(s8)
69c03e1c:	10400004 	beqz	v0,69c03e30 <fs_os_formatfat32+0x398>
69c03e20:	00000000 	nop
69c03e24:	8fc20064 	lw	v0,100(s8)
69c03e28:	24420001 	addiu	v0,v0,1
69c03e2c:	afc20064 	sw	v0,100(s8)
69c03e30:	8fc30064 	lw	v1,100(s8)
69c03e34:	8fc20064 	lw	v0,100(s8)
69c03e38:	00621021 	addu	v0,v1,v0
69c03e3c:	afc20084 	sw	v0,132(s8)
69c03e40:	8fc20064 	lw	v0,100(s8)
69c03e44:	afa20010 	sw	v0,16(sp)
69c03e48:	8fc20084 	lw	v0,132(s8)
69c03e4c:	afa20014 	sw	v0,20(sp)
69c03e50:	3c0269c0 	lui	v0,0x69c0
69c03e54:	24445aac 	addiu	a0,v0,23212
69c03e58:	3c0269c0 	lui	v0,0x69c0
69c03e5c:	24455a74 	addiu	a1,v0,23156
69c03e60:	24060511 	li	a2,1297
69c03e64:	8fc7006c 	lw	a3,108(s8)
69c03e68:	0e7015f9 	jal	69c057e4 <printf>
69c03e6c:	00000000 	nop
69c03e70:	8fc2006c 	lw	v0,108(s8)
69c03e74:	afc20098 	sw	v0,152(s8)
69c03e78:	24020002 	li	v0,2
69c03e7c:	8fc30098 	lw	v1,152(s8)
69c03e80:	10620007 	beq	v1,v0,69c03ea0 <fs_os_formatfat32+0x408>
69c03e84:	00000000 	nop
69c03e88:	24020004 	li	v0,4
69c03e8c:	8fc30098 	lw	v1,152(s8)
69c03e90:	10620012 	beq	v1,v0,69c03edc <fs_os_formatfat32+0x444>
69c03e94:	00000000 	nop
69c03e98:	1000001f 	b	69c03f18 <fs_os_formatfat32+0x480>
69c03e9c:	00000000 	nop
69c03ea0:	8fc20084 	lw	v0,132(s8)
69c03ea4:	30420007 	andi	v0,v0,0x7
69c03ea8:	10400008 	beqz	v0,69c03ecc <fs_os_formatfat32+0x434>
69c03eac:	00000000 	nop
69c03eb0:	8fc20084 	lw	v0,132(s8)
69c03eb4:	30430007 	andi	v1,v0,0x7
69c03eb8:	24020020 	li	v0,32
69c03ebc:	00431023 	subu	v0,v0,v1
69c03ec0:	afc20084 	sw	v0,132(s8)
69c03ec4:	10000021 	b	69c03f4c <fs_os_formatfat32+0x4b4>
69c03ec8:	00000000 	nop
69c03ecc:	24020010 	li	v0,16
69c03ed0:	afc20084 	sw	v0,132(s8)
69c03ed4:	1000001d 	b	69c03f4c <fs_os_formatfat32+0x4b4>
69c03ed8:	00000000 	nop
69c03edc:	8fc20084 	lw	v0,132(s8)
69c03ee0:	30420003 	andi	v0,v0,0x3
69c03ee4:	10400008 	beqz	v0,69c03f08 <fs_os_formatfat32+0x470>
69c03ee8:	00000000 	nop
69c03eec:	8fc20084 	lw	v0,132(s8)
69c03ef0:	30430003 	andi	v1,v0,0x3
69c03ef4:	24020010 	li	v0,16
69c03ef8:	00431023 	subu	v0,v0,v1
69c03efc:	afc20084 	sw	v0,132(s8)
69c03f00:	10000012 	b	69c03f4c <fs_os_formatfat32+0x4b4>
69c03f04:	00000000 	nop
69c03f08:	24020008 	li	v0,8
69c03f0c:	afc20084 	sw	v0,132(s8)
69c03f10:	1000000e 	b	69c03f4c <fs_os_formatfat32+0x4b4>
69c03f14:	00000000 	nop
69c03f18:	8fc20084 	lw	v0,132(s8)
69c03f1c:	3042001f 	andi	v0,v0,0x1f
69c03f20:	10400008 	beqz	v0,69c03f44 <fs_os_formatfat32+0x4ac>
69c03f24:	00000000 	nop
69c03f28:	8fc20084 	lw	v0,132(s8)
69c03f2c:	3043001f 	andi	v1,v0,0x1f
69c03f30:	24020040 	li	v0,64
69c03f34:	00431023 	subu	v0,v0,v1
69c03f38:	afc20084 	sw	v0,132(s8)
69c03f3c:	10000003 	b	69c03f4c <fs_os_formatfat32+0x4b4>
69c03f40:	00000000 	nop
69c03f44:	24020020 	li	v0,32
69c03f48:	afc20084 	sw	v0,132(s8)
69c03f4c:	8fc20084 	lw	v0,132(s8)
69c03f50:	afa20010 	sw	v0,16(sp)
69c03f54:	3c0269c0 	lui	v0,0x69c0
69c03f58:	24445ad4 	addiu	a0,v0,23252
69c03f5c:	3c0269c0 	lui	v0,0x69c0
69c03f60:	24455a74 	addiu	a1,v0,23156
69c03f64:	24060540 	li	a2,1344
69c03f68:	8fc70064 	lw	a3,100(s8)
69c03f6c:	0e7015f9 	jal	69c057e4 <printf>
69c03f70:	00000000 	nop
69c03f74:	8fc40074 	lw	a0,116(s8)
69c03f78:	00002821 	move	a1,zero
69c03f7c:	24062000 	li	a2,8192
69c03f80:	0e701570 	jal	69c055c0 <memset>
69c03f84:	00000000 	nop
69c03f88:	8fc40074 	lw	a0,116(s8)
69c03f8c:	3c0269c1 	lui	v0,0x69c1
69c03f90:	24458b1c 	addiu	a1,v0,-29924
69c03f94:	24060200 	li	a2,512
69c03f98:	0e7014f0 	jal	69c053c0 <memcpy>
69c03f9c:	00000000 	nop
69c03fa0:	8fc30074 	lw	v1,116(s8)
69c03fa4:	3c020090 	lui	v0,0x90
69c03fa8:	344258eb 	ori	v0,v0,0x58eb
69c03fac:	ac620000 	sw	v0,0(v1)
69c03fb0:	8fc20074 	lw	v0,116(s8)
69c03fb4:	afc2009c 	sw	v0,156(s8)
69c03fb8:	8fc20078 	lw	v0,120(s8)
69c03fbc:	afc200a0 	sw	v0,160(s8)
69c03fc0:	8fc300a0 	lw	v1,160(s8)
69c03fc4:	04610004 	bgez	v1,69c03fd8 <fs_os_formatfat32+0x540>
69c03fc8:	00000000 	nop
69c03fcc:	8fc200a0 	lw	v0,160(s8)
69c03fd0:	244200ff 	addiu	v0,v0,255
69c03fd4:	afc200a0 	sw	v0,160(s8)
69c03fd8:	8fc300a0 	lw	v1,160(s8)
69c03fdc:	00031203 	sra	v0,v1,0x8
69c03fe0:	8fc3009c 	lw	v1,156(s8)
69c03fe4:	a062000c 	sb	v0,12(v1)
69c03fe8:	8fc30074 	lw	v1,116(s8)
69c03fec:	8fc20060 	lw	v0,96(s8)
69c03ff0:	a062000d 	sb	v0,13(v1)
69c03ff4:	8fc30074 	lw	v1,116(s8)
69c03ff8:	8fc20084 	lw	v0,132(s8)
69c03ffc:	a462000e 	sh	v0,14(v1)
69c04000:	8fc30074 	lw	v1,116(s8)
69c04004:	24020002 	li	v0,2
69c04008:	a0620010 	sb	v0,16(v1)
69c0400c:	8fc30074 	lw	v1,116(s8)
69c04010:	2402fff8 	li	v0,-8
69c04014:	a0620015 	sb	v0,21(v1)
69c04018:	8fc20074 	lw	v0,116(s8)
69c0401c:	afc200a4 	sw	v0,164(s8)
69c04020:	8fc20078 	lw	v0,120(s8)
69c04024:	afc200a8 	sw	v0,168(s8)
69c04028:	8fc300a8 	lw	v1,168(s8)
69c0402c:	04610004 	bgez	v1,69c04040 <fs_os_formatfat32+0x5a8>
69c04030:	00000000 	nop
69c04034:	8fc200a8 	lw	v0,168(s8)
69c04038:	244201ff 	addiu	v0,v0,511
69c0403c:	afc200a8 	sw	v0,168(s8)
69c04040:	8fc200a8 	lw	v0,168(s8)
69c04044:	00021a43 	sra	v1,v0,0x9
69c04048:	8fc20058 	lw	v0,88(s8)
69c0404c:	0043001a 	div	zero,v0,v1
69c04050:	006001f4 	teq	v1,zero,0x7
69c04054:	00001012 	mflo	v0
69c04058:	8fc300a4 	lw	v1,164(s8)
69c0405c:	ac620020 	sw	v0,32(v1)
69c04060:	8fc30074 	lw	v1,116(s8)
69c04064:	8fc20064 	lw	v0,100(s8)
69c04068:	ac620024 	sw	v0,36(v1)
69c0406c:	8fc30074 	lw	v1,116(s8)
69c04070:	24020002 	li	v0,2
69c04074:	ac62002c 	sw	v0,44(v1)
69c04078:	8fc30074 	lw	v1,116(s8)
69c0407c:	24020029 	li	v0,41
69c04080:	a0620042 	sb	v0,66(v1)
69c04084:	8fc20074 	lw	v0,116(s8)
69c04088:	24420052 	addiu	v0,v0,82
69c0408c:	00402021 	move	a0,v0
69c04090:	3c0269c0 	lui	v0,0x69c0
69c04094:	24455af8 	addiu	a1,v0,23288
69c04098:	24060008 	li	a2,8
69c0409c:	0e7014f0 	jal	69c053c0 <memcpy>
69c040a0:	00000000 	nop
69c040a4:	8fc30074 	lw	v1,116(s8)
69c040a8:	2402ffff 	li	v0,-1
69c040ac:	a46201be 	sh	v0,446(v1)
69c040b0:	8fc30074 	lw	v1,116(s8)
69c040b4:	2402aa55 	li	v0,-21931
69c040b8:	a46201fe 	sh	v0,510(v1)
69c040bc:	8fc30084 	lw	v1,132(s8)
69c040c0:	8fc20078 	lw	v0,120(s8)
69c040c4:	70621002 	mul	v0,v1,v0
69c040c8:	28422001 	slti	v0,v0,8193
69c040cc:	1440005b 	bnez	v0,69c0423c <fs_os_formatfat32+0x7a4>
69c040d0:	00000000 	nop
69c040d4:	8fc400b8 	lw	a0,184(s8)
69c040d8:	8fc50074 	lw	a1,116(s8)
69c040dc:	24062000 	li	a2,8192
69c040e0:	0e70160e 	jal	69c05838 <sys_write>
69c040e4:	00000000 	nop
69c040e8:	afc20070 	sw	v0,112(s8)
69c040ec:	8fc30070 	lw	v1,112(s8)
69c040f0:	24022000 	li	v0,8192
69c040f4:	10620003 	beq	v1,v0,69c04104 <fs_os_formatfat32+0x66c>
69c040f8:	00000000 	nop
69c040fc:	1000021e 	b	69c04978 <fs_os_formatfat32+0xee0>
69c04100:	00000000 	nop
69c04104:	24032000 	li	v1,8192
69c04108:	8fc20078 	lw	v0,120(s8)
69c0410c:	0062001a 	div	zero,v1,v0
69c04110:	004001f4 	teq	v0,zero,0x7
69c04114:	00001812 	mflo	v1
69c04118:	8fc20084 	lw	v0,132(s8)
69c0411c:	00431023 	subu	v0,v0,v1
69c04120:	afc20068 	sw	v0,104(s8)
69c04124:	8fc40074 	lw	a0,116(s8)
69c04128:	00002821 	move	a1,zero
69c0412c:	24062000 	li	a2,8192
69c04130:	0e701570 	jal	69c055c0 <memset>
69c04134:	00000000 	nop
69c04138:	24032000 	li	v1,8192
69c0413c:	8fc20078 	lw	v0,120(s8)
69c04140:	0062001a 	div	zero,v1,v0
69c04144:	004001f4 	teq	v0,zero,0x7
69c04148:	00001812 	mflo	v1
69c0414c:	8fc20068 	lw	v0,104(s8)
69c04150:	0043001a 	div	zero,v0,v1
69c04154:	006001f4 	teq	v1,zero,0x7
69c04158:	00001012 	mflo	v0
69c0415c:	afc20080 	sw	v0,128(s8)
69c04160:	afc00068 	sw	zero,104(s8)
69c04164:	8fc20068 	lw	v0,104(s8)
69c04168:	8fc30080 	lw	v1,128(s8)
69c0416c:	0043102a 	slt	v0,v0,v1
69c04170:	10400012 	beqz	v0,69c041bc <fs_os_formatfat32+0x724>
69c04174:	00000000 	nop
69c04178:	8fc400b8 	lw	a0,184(s8)
69c0417c:	8fc50074 	lw	a1,116(s8)
69c04180:	24062000 	li	a2,8192
69c04184:	0e70160e 	jal	69c05838 <sys_write>
69c04188:	00000000 	nop
69c0418c:	afc20070 	sw	v0,112(s8)
69c04190:	8fc30070 	lw	v1,112(s8)
69c04194:	24022000 	li	v0,8192
69c04198:	10620003 	beq	v1,v0,69c041a8 <fs_os_formatfat32+0x710>
69c0419c:	00000000 	nop
69c041a0:	100001f5 	b	69c04978 <fs_os_formatfat32+0xee0>
69c041a4:	00000000 	nop
69c041a8:	8fc20068 	lw	v0,104(s8)
69c041ac:	24420001 	addiu	v0,v0,1
69c041b0:	afc20068 	sw	v0,104(s8)
69c041b4:	1000ffeb 	b	69c04164 <fs_os_formatfat32+0x6cc>
69c041b8:	00000000 	nop
69c041bc:	24032000 	li	v1,8192
69c041c0:	8fc20078 	lw	v0,120(s8)
69c041c4:	0062001a 	div	zero,v1,v0
69c041c8:	004001f4 	teq	v0,zero,0x7
69c041cc:	00001812 	mflo	v1
69c041d0:	8fc20084 	lw	v0,132(s8)
69c041d4:	00432023 	subu	a0,v0,v1
69c041d8:	24032000 	li	v1,8192
69c041dc:	8fc20078 	lw	v0,120(s8)
69c041e0:	0062001a 	div	zero,v1,v0
69c041e4:	004001f4 	teq	v0,zero,0x7
69c041e8:	00001012 	mflo	v0
69c041ec:	2442ffff 	addiu	v0,v0,-1
69c041f0:	00821024 	and	v0,a0,v0
69c041f4:	afc20068 	sw	v0,104(s8)
69c041f8:	8fc30068 	lw	v1,104(s8)
69c041fc:	8fc20078 	lw	v0,120(s8)
69c04200:	70621002 	mul	v0,v1,v0
69c04204:	8fc400b8 	lw	a0,184(s8)
69c04208:	8fc50074 	lw	a1,116(s8)
69c0420c:	00403021 	move	a2,v0
69c04210:	0e70160e 	jal	69c05838 <sys_write>
69c04214:	00000000 	nop
69c04218:	afc20070 	sw	v0,112(s8)
69c0421c:	8fc30068 	lw	v1,104(s8)
69c04220:	8fc20078 	lw	v0,120(s8)
69c04224:	70621802 	mul	v1,v1,v0
69c04228:	8fc20070 	lw	v0,112(s8)
69c0422c:	10620014 	beq	v1,v0,69c04280 <fs_os_formatfat32+0x7e8>
69c04230:	00000000 	nop
69c04234:	100001d0 	b	69c04978 <fs_os_formatfat32+0xee0>
69c04238:	00000000 	nop
69c0423c:	8fc30084 	lw	v1,132(s8)
69c04240:	8fc20078 	lw	v0,120(s8)
69c04244:	70621002 	mul	v0,v1,v0
69c04248:	8fc400b8 	lw	a0,184(s8)
69c0424c:	8fc50074 	lw	a1,116(s8)
69c04250:	00403021 	move	a2,v0
69c04254:	0e70160e 	jal	69c05838 <sys_write>
69c04258:	00000000 	nop
69c0425c:	afc20070 	sw	v0,112(s8)
69c04260:	8fc30084 	lw	v1,132(s8)
69c04264:	8fc20078 	lw	v0,120(s8)
69c04268:	70621802 	mul	v1,v1,v0
69c0426c:	8fc20070 	lw	v0,112(s8)
69c04270:	10620003 	beq	v1,v0,69c04280 <fs_os_formatfat32+0x7e8>
69c04274:	00000000 	nop
69c04278:	100001bf 	b	69c04978 <fs_os_formatfat32+0xee0>
69c0427c:	00000000 	nop
69c04280:	8fc30084 	lw	v1,132(s8)
69c04284:	8fc20078 	lw	v0,120(s8)
69c04288:	70622002 	mul	a0,v1,v0
69c0428c:	00042fc3 	sra	a1,a0,0x1f
69c04290:	00801021 	move	v0,a0
69c04294:	00a01821 	move	v1,a1
69c04298:	afa00010 	sw	zero,16(sp)
69c0429c:	8fc400b8 	lw	a0,184(s8)
69c042a0:	00403021 	move	a2,v0
69c042a4:	00603821 	move	a3,v1
69c042a8:	0e701611 	jal	69c05844 <sys_lseek>
69c042ac:	00000000 	nop
69c042b0:	afc20070 	sw	v0,112(s8)
69c042b4:	8fc40074 	lw	a0,116(s8)
69c042b8:	00002821 	move	a1,zero
69c042bc:	24062000 	li	a2,8192
69c042c0:	0e701570 	jal	69c055c0 <memset>
69c042c4:	00000000 	nop
69c042c8:	8fc30074 	lw	v1,116(s8)
69c042cc:	3c020fff 	lui	v0,0xfff
69c042d0:	3442fff8 	ori	v0,v0,0xfff8
69c042d4:	ac620000 	sw	v0,0(v1)
69c042d8:	8fc30074 	lw	v1,116(s8)
69c042dc:	2402ffff 	li	v0,-1
69c042e0:	ac620004 	sw	v0,4(v1)
69c042e4:	8fc30074 	lw	v1,116(s8)
69c042e8:	3c020fff 	lui	v0,0xfff
69c042ec:	3442ffff 	ori	v0,v0,0xffff
69c042f0:	ac620008 	sw	v0,8(v1)
69c042f4:	24032000 	li	v1,8192
69c042f8:	8fc20078 	lw	v0,120(s8)
69c042fc:	0062001a 	div	zero,v1,v0
69c04300:	004001f4 	teq	v0,zero,0x7
69c04304:	00001012 	mflo	v0
69c04308:	2443ffff 	addiu	v1,v0,-1
69c0430c:	8fc20084 	lw	v0,132(s8)
69c04310:	00621024 	and	v0,v1,v0
69c04314:	10400027 	beqz	v0,69c043b4 <fs_os_formatfat32+0x91c>
69c04318:	00000000 	nop
69c0431c:	24032000 	li	v1,8192
69c04320:	8fc20078 	lw	v0,120(s8)
69c04324:	0062001a 	div	zero,v1,v0
69c04328:	004001f4 	teq	v0,zero,0x7
69c0432c:	00002012 	mflo	a0
69c04330:	24032000 	li	v1,8192
69c04334:	8fc20078 	lw	v0,120(s8)
69c04338:	0062001a 	div	zero,v1,v0
69c0433c:	004001f4 	teq	v0,zero,0x7
69c04340:	00001012 	mflo	v0
69c04344:	2443ffff 	addiu	v1,v0,-1
69c04348:	8fc20084 	lw	v0,132(s8)
69c0434c:	00621024 	and	v0,v1,v0
69c04350:	00821023 	subu	v0,a0,v0
69c04354:	afc20068 	sw	v0,104(s8)
69c04358:	8fc30068 	lw	v1,104(s8)
69c0435c:	8fc20078 	lw	v0,120(s8)
69c04360:	70621002 	mul	v0,v1,v0
69c04364:	8fc400b8 	lw	a0,184(s8)
69c04368:	8fc50074 	lw	a1,116(s8)
69c0436c:	00403021 	move	a2,v0
69c04370:	0e70160e 	jal	69c05838 <sys_write>
69c04374:	00000000 	nop
69c04378:	afc20070 	sw	v0,112(s8)
69c0437c:	8fc30068 	lw	v1,104(s8)
69c04380:	8fc20078 	lw	v0,120(s8)
69c04384:	70621802 	mul	v1,v1,v0
69c04388:	8fc20070 	lw	v0,112(s8)
69c0438c:	10620003 	beq	v1,v0,69c0439c <fs_os_formatfat32+0x904>
69c04390:	00000000 	nop
69c04394:	10000178 	b	69c04978 <fs_os_formatfat32+0xee0>
69c04398:	00000000 	nop
69c0439c:	8fc20064 	lw	v0,100(s8)
69c043a0:	8fc30068 	lw	v1,104(s8)
69c043a4:	00431023 	subu	v0,v0,v1
69c043a8:	afc2007c 	sw	v0,124(s8)
69c043ac:	10000015 	b	69c04404 <fs_os_formatfat32+0x96c>
69c043b0:	00000000 	nop
69c043b4:	8fc400b8 	lw	a0,184(s8)
69c043b8:	8fc50074 	lw	a1,116(s8)
69c043bc:	24062000 	li	a2,8192
69c043c0:	0e70160e 	jal	69c05838 <sys_write>
69c043c4:	00000000 	nop
69c043c8:	afc20070 	sw	v0,112(s8)
69c043cc:	8fc30070 	lw	v1,112(s8)
69c043d0:	24022000 	li	v0,8192
69c043d4:	10620003 	beq	v1,v0,69c043e4 <fs_os_formatfat32+0x94c>
69c043d8:	00000000 	nop
69c043dc:	10000166 	b	69c04978 <fs_os_formatfat32+0xee0>
69c043e0:	00000000 	nop
69c043e4:	24032000 	li	v1,8192
69c043e8:	8fc20078 	lw	v0,120(s8)
69c043ec:	0062001a 	div	zero,v1,v0
69c043f0:	004001f4 	teq	v0,zero,0x7
69c043f4:	00001812 	mflo	v1
69c043f8:	8fc20064 	lw	v0,100(s8)
69c043fc:	00431023 	subu	v0,v0,v1
69c04400:	afc2007c 	sw	v0,124(s8)
69c04404:	8fc40074 	lw	a0,116(s8)
69c04408:	00002821 	move	a1,zero
69c0440c:	24062000 	li	a2,8192
69c04410:	0e701570 	jal	69c055c0 <memset>
69c04414:	00000000 	nop
69c04418:	24032000 	li	v1,8192
69c0441c:	8fc20078 	lw	v0,120(s8)
69c04420:	0062001a 	div	zero,v1,v0
69c04424:	004001f4 	teq	v0,zero,0x7
69c04428:	00001812 	mflo	v1
69c0442c:	8fc2007c 	lw	v0,124(s8)
69c04430:	0043001a 	div	zero,v0,v1
69c04434:	006001f4 	teq	v1,zero,0x7
69c04438:	00001012 	mflo	v0
69c0443c:	afc20080 	sw	v0,128(s8)
69c04440:	afc00068 	sw	zero,104(s8)
69c04444:	8fc20068 	lw	v0,104(s8)
69c04448:	8fc30080 	lw	v1,128(s8)
69c0444c:	0043102a 	slt	v0,v0,v1
69c04450:	10400012 	beqz	v0,69c0449c <fs_os_formatfat32+0xa04>
69c04454:	00000000 	nop
69c04458:	8fc400b8 	lw	a0,184(s8)
69c0445c:	8fc50074 	lw	a1,116(s8)
69c04460:	24062000 	li	a2,8192
69c04464:	0e70160e 	jal	69c05838 <sys_write>
69c04468:	00000000 	nop
69c0446c:	afc20070 	sw	v0,112(s8)
69c04470:	8fc30070 	lw	v1,112(s8)
69c04474:	24022000 	li	v0,8192
69c04478:	10620003 	beq	v1,v0,69c04488 <fs_os_formatfat32+0x9f0>
69c0447c:	00000000 	nop
69c04480:	1000013d 	b	69c04978 <fs_os_formatfat32+0xee0>
69c04484:	00000000 	nop
69c04488:	8fc20068 	lw	v0,104(s8)
69c0448c:	24420001 	addiu	v0,v0,1
69c04490:	afc20068 	sw	v0,104(s8)
69c04494:	1000ffeb 	b	69c04444 <fs_os_formatfat32+0x9ac>
69c04498:	00000000 	nop
69c0449c:	8fc40074 	lw	a0,116(s8)
69c044a0:	00002821 	move	a1,zero
69c044a4:	24062000 	li	a2,8192
69c044a8:	0e701570 	jal	69c055c0 <memset>
69c044ac:	00000000 	nop
69c044b0:	24032000 	li	v1,8192
69c044b4:	8fc20078 	lw	v0,120(s8)
69c044b8:	0062001a 	div	zero,v1,v0
69c044bc:	004001f4 	teq	v0,zero,0x7
69c044c0:	00001012 	mflo	v0
69c044c4:	2443ffff 	addiu	v1,v0,-1
69c044c8:	8fc2007c 	lw	v0,124(s8)
69c044cc:	00621024 	and	v0,v1,v0
69c044d0:	afc20068 	sw	v0,104(s8)
69c044d4:	8fc30068 	lw	v1,104(s8)
69c044d8:	8fc20078 	lw	v0,120(s8)
69c044dc:	70621002 	mul	v0,v1,v0
69c044e0:	8fc400b8 	lw	a0,184(s8)
69c044e4:	8fc50074 	lw	a1,116(s8)
69c044e8:	00403021 	move	a2,v0
69c044ec:	0e70160e 	jal	69c05838 <sys_write>
69c044f0:	00000000 	nop
69c044f4:	afc20070 	sw	v0,112(s8)
69c044f8:	8fc30068 	lw	v1,104(s8)
69c044fc:	8fc20078 	lw	v0,120(s8)
69c04500:	70621802 	mul	v1,v1,v0
69c04504:	8fc20070 	lw	v0,112(s8)
69c04508:	10620003 	beq	v1,v0,69c04518 <fs_os_formatfat32+0xa80>
69c0450c:	00000000 	nop
69c04510:	10000119 	b	69c04978 <fs_os_formatfat32+0xee0>
69c04514:	00000000 	nop
69c04518:	8fc30084 	lw	v1,132(s8)
69c0451c:	8fc20064 	lw	v0,100(s8)
69c04520:	00621821 	addu	v1,v1,v0
69c04524:	8fc20078 	lw	v0,120(s8)
69c04528:	70622002 	mul	a0,v1,v0
69c0452c:	00042fc3 	sra	a1,a0,0x1f
69c04530:	00801021 	move	v0,a0
69c04534:	00a01821 	move	v1,a1
69c04538:	afa00010 	sw	zero,16(sp)
69c0453c:	8fc400b8 	lw	a0,184(s8)
69c04540:	00403021 	move	a2,v0
69c04544:	00603821 	move	a3,v1
69c04548:	0e701611 	jal	69c05844 <sys_lseek>
69c0454c:	00000000 	nop
69c04550:	afc20070 	sw	v0,112(s8)
69c04554:	8fc40074 	lw	a0,116(s8)
69c04558:	00002821 	move	a1,zero
69c0455c:	24062000 	li	a2,8192
69c04560:	0e701570 	jal	69c055c0 <memset>
69c04564:	00000000 	nop
69c04568:	8fc30074 	lw	v1,116(s8)
69c0456c:	3c020fff 	lui	v0,0xfff
69c04570:	3442fff8 	ori	v0,v0,0xfff8
69c04574:	ac620000 	sw	v0,0(v1)
69c04578:	8fc30074 	lw	v1,116(s8)
69c0457c:	2402ffff 	li	v0,-1
69c04580:	ac620004 	sw	v0,4(v1)
69c04584:	8fc30074 	lw	v1,116(s8)
69c04588:	3c020fff 	lui	v0,0xfff
69c0458c:	3442ffff 	ori	v0,v0,0xffff
69c04590:	ac620008 	sw	v0,8(v1)
69c04594:	8fc30084 	lw	v1,132(s8)
69c04598:	8fc20064 	lw	v0,100(s8)
69c0459c:	00622021 	addu	a0,v1,v0
69c045a0:	24032000 	li	v1,8192
69c045a4:	8fc20078 	lw	v0,120(s8)
69c045a8:	0062001a 	div	zero,v1,v0
69c045ac:	004001f4 	teq	v0,zero,0x7
69c045b0:	00001012 	mflo	v0
69c045b4:	2442ffff 	addiu	v0,v0,-1
69c045b8:	00821024 	and	v0,a0,v0
69c045bc:	10400029 	beqz	v0,69c04664 <fs_os_formatfat32+0xbcc>
69c045c0:	00000000 	nop
69c045c4:	24032000 	li	v1,8192
69c045c8:	8fc20078 	lw	v0,120(s8)
69c045cc:	0062001a 	div	zero,v1,v0
69c045d0:	004001f4 	teq	v0,zero,0x7
69c045d4:	00002812 	mflo	a1
69c045d8:	8fc30084 	lw	v1,132(s8)
69c045dc:	8fc20064 	lw	v0,100(s8)
69c045e0:	00622021 	addu	a0,v1,v0
69c045e4:	24032000 	li	v1,8192
69c045e8:	8fc20078 	lw	v0,120(s8)
69c045ec:	0062001a 	div	zero,v1,v0
69c045f0:	004001f4 	teq	v0,zero,0x7
69c045f4:	00001012 	mflo	v0
69c045f8:	2442ffff 	addiu	v0,v0,-1
69c045fc:	00821024 	and	v0,a0,v0
69c04600:	00a21023 	subu	v0,a1,v0
69c04604:	afc20068 	sw	v0,104(s8)
69c04608:	8fc30068 	lw	v1,104(s8)
69c0460c:	8fc20078 	lw	v0,120(s8)
69c04610:	70621002 	mul	v0,v1,v0
69c04614:	8fc400b8 	lw	a0,184(s8)
69c04618:	8fc50074 	lw	a1,116(s8)
69c0461c:	00403021 	move	a2,v0
69c04620:	0e70160e 	jal	69c05838 <sys_write>
69c04624:	00000000 	nop
69c04628:	afc20070 	sw	v0,112(s8)
69c0462c:	8fc30068 	lw	v1,104(s8)
69c04630:	8fc20078 	lw	v0,120(s8)
69c04634:	70621802 	mul	v1,v1,v0
69c04638:	8fc20070 	lw	v0,112(s8)
69c0463c:	10620003 	beq	v1,v0,69c0464c <fs_os_formatfat32+0xbb4>
69c04640:	00000000 	nop
69c04644:	100000cc 	b	69c04978 <fs_os_formatfat32+0xee0>
69c04648:	00000000 	nop
69c0464c:	8fc20064 	lw	v0,100(s8)
69c04650:	8fc30068 	lw	v1,104(s8)
69c04654:	00431023 	subu	v0,v0,v1
69c04658:	afc2007c 	sw	v0,124(s8)
69c0465c:	10000015 	b	69c046b4 <fs_os_formatfat32+0xc1c>
69c04660:	00000000 	nop
69c04664:	8fc400b8 	lw	a0,184(s8)
69c04668:	8fc50074 	lw	a1,116(s8)
69c0466c:	24062000 	li	a2,8192
69c04670:	0e70160e 	jal	69c05838 <sys_write>
69c04674:	00000000 	nop
69c04678:	afc20070 	sw	v0,112(s8)
69c0467c:	8fc30070 	lw	v1,112(s8)
69c04680:	24022000 	li	v0,8192
69c04684:	10620003 	beq	v1,v0,69c04694 <fs_os_formatfat32+0xbfc>
69c04688:	00000000 	nop
69c0468c:	100000ba 	b	69c04978 <fs_os_formatfat32+0xee0>
69c04690:	00000000 	nop
69c04694:	24032000 	li	v1,8192
69c04698:	8fc20078 	lw	v0,120(s8)
69c0469c:	0062001a 	div	zero,v1,v0
69c046a0:	004001f4 	teq	v0,zero,0x7
69c046a4:	00001812 	mflo	v1
69c046a8:	8fc20064 	lw	v0,100(s8)
69c046ac:	00431023 	subu	v0,v0,v1
69c046b0:	afc2007c 	sw	v0,124(s8)
69c046b4:	8fc40074 	lw	a0,116(s8)
69c046b8:	00002821 	move	a1,zero
69c046bc:	24062000 	li	a2,8192
69c046c0:	0e701570 	jal	69c055c0 <memset>
69c046c4:	00000000 	nop
69c046c8:	24032000 	li	v1,8192
69c046cc:	8fc20078 	lw	v0,120(s8)
69c046d0:	0062001a 	div	zero,v1,v0
69c046d4:	004001f4 	teq	v0,zero,0x7
69c046d8:	00001812 	mflo	v1
69c046dc:	8fc2007c 	lw	v0,124(s8)
69c046e0:	0043001a 	div	zero,v0,v1
69c046e4:	006001f4 	teq	v1,zero,0x7
69c046e8:	00001012 	mflo	v0
69c046ec:	afc20080 	sw	v0,128(s8)
69c046f0:	afc00068 	sw	zero,104(s8)
69c046f4:	8fc20068 	lw	v0,104(s8)
69c046f8:	8fc30080 	lw	v1,128(s8)
69c046fc:	0043102a 	slt	v0,v0,v1
69c04700:	10400012 	beqz	v0,69c0474c <fs_os_formatfat32+0xcb4>
69c04704:	00000000 	nop
69c04708:	8fc400b8 	lw	a0,184(s8)
69c0470c:	8fc50074 	lw	a1,116(s8)
69c04710:	24062000 	li	a2,8192
69c04714:	0e70160e 	jal	69c05838 <sys_write>
69c04718:	00000000 	nop
69c0471c:	afc20070 	sw	v0,112(s8)
69c04720:	8fc30070 	lw	v1,112(s8)
69c04724:	24022000 	li	v0,8192
69c04728:	10620003 	beq	v1,v0,69c04738 <fs_os_formatfat32+0xca0>
69c0472c:	00000000 	nop
69c04730:	10000091 	b	69c04978 <fs_os_formatfat32+0xee0>
69c04734:	00000000 	nop
69c04738:	8fc20068 	lw	v0,104(s8)
69c0473c:	24420001 	addiu	v0,v0,1
69c04740:	afc20068 	sw	v0,104(s8)
69c04744:	1000ffeb 	b	69c046f4 <fs_os_formatfat32+0xc5c>
69c04748:	00000000 	nop
69c0474c:	8fc40074 	lw	a0,116(s8)
69c04750:	00002821 	move	a1,zero
69c04754:	24062000 	li	a2,8192
69c04758:	0e701570 	jal	69c055c0 <memset>
69c0475c:	00000000 	nop
69c04760:	24032000 	li	v1,8192
69c04764:	8fc20078 	lw	v0,120(s8)
69c04768:	0062001a 	div	zero,v1,v0
69c0476c:	004001f4 	teq	v0,zero,0x7
69c04770:	00001012 	mflo	v0
69c04774:	2443ffff 	addiu	v1,v0,-1
69c04778:	8fc2007c 	lw	v0,124(s8)
69c0477c:	00621024 	and	v0,v1,v0
69c04780:	afc20068 	sw	v0,104(s8)
69c04784:	8fc30068 	lw	v1,104(s8)
69c04788:	8fc20078 	lw	v0,120(s8)
69c0478c:	70621002 	mul	v0,v1,v0
69c04790:	8fc400b8 	lw	a0,184(s8)
69c04794:	8fc50074 	lw	a1,116(s8)
69c04798:	00403021 	move	a2,v0
69c0479c:	0e70160e 	jal	69c05838 <sys_write>
69c047a0:	00000000 	nop
69c047a4:	afc20070 	sw	v0,112(s8)
69c047a8:	8fc30068 	lw	v1,104(s8)
69c047ac:	8fc20078 	lw	v0,120(s8)
69c047b0:	70621802 	mul	v1,v1,v0
69c047b4:	8fc20070 	lw	v0,112(s8)
69c047b8:	10620003 	beq	v1,v0,69c047c8 <fs_os_formatfat32+0xd30>
69c047bc:	00000000 	nop
69c047c0:	1000006d 	b	69c04978 <fs_os_formatfat32+0xee0>
69c047c4:	00000000 	nop
69c047c8:	8fc40074 	lw	a0,116(s8)
69c047cc:	00002821 	move	a1,zero
69c047d0:	24062000 	li	a2,8192
69c047d4:	0e701570 	jal	69c055c0 <memset>
69c047d8:	00000000 	nop
69c047dc:	8fc30084 	lw	v1,132(s8)
69c047e0:	8fc20064 	lw	v0,100(s8)
69c047e4:	00621821 	addu	v1,v1,v0
69c047e8:	8fc20064 	lw	v0,100(s8)
69c047ec:	00621821 	addu	v1,v1,v0
69c047f0:	8fc20078 	lw	v0,120(s8)
69c047f4:	70622002 	mul	a0,v1,v0
69c047f8:	00042fc3 	sra	a1,a0,0x1f
69c047fc:	00801021 	move	v0,a0
69c04800:	00a01821 	move	v1,a1
69c04804:	afa00010 	sw	zero,16(sp)
69c04808:	8fc400b8 	lw	a0,184(s8)
69c0480c:	00403021 	move	a2,v0
69c04810:	00603821 	move	a3,v1
69c04814:	0e701611 	jal	69c05844 <sys_lseek>
69c04818:	00000000 	nop
69c0481c:	afc20070 	sw	v0,112(s8)
69c04820:	8fc20060 	lw	v0,96(s8)
69c04824:	afc20088 	sw	v0,136(s8)
69c04828:	24032000 	li	v1,8192
69c0482c:	8fc20078 	lw	v0,120(s8)
69c04830:	0062001a 	div	zero,v1,v0
69c04834:	004001f4 	teq	v0,zero,0x7
69c04838:	00001812 	mflo	v1
69c0483c:	8fc20088 	lw	v0,136(s8)
69c04840:	0062102a 	slt	v0,v1,v0
69c04844:	10400033 	beqz	v0,69c04914 <fs_os_formatfat32+0xe7c>
69c04848:	00000000 	nop
69c0484c:	24032000 	li	v1,8192
69c04850:	8fc20078 	lw	v0,120(s8)
69c04854:	0062001a 	div	zero,v1,v0
69c04858:	004001f4 	teq	v0,zero,0x7
69c0485c:	00001812 	mflo	v1
69c04860:	8fc20088 	lw	v0,136(s8)
69c04864:	0043001a 	div	zero,v0,v1
69c04868:	006001f4 	teq	v1,zero,0x7
69c0486c:	00001012 	mflo	v0
69c04870:	afc20080 	sw	v0,128(s8)
69c04874:	24032000 	li	v1,8192
69c04878:	8fc20078 	lw	v0,120(s8)
69c0487c:	0062001a 	div	zero,v1,v0
69c04880:	004001f4 	teq	v0,zero,0x7
69c04884:	00001012 	mflo	v0
69c04888:	2443ffff 	addiu	v1,v0,-1
69c0488c:	8fc20088 	lw	v0,136(s8)
69c04890:	00621024 	and	v0,v1,v0
69c04894:	10400008 	beqz	v0,69c048b8 <fs_os_formatfat32+0xe20>
69c04898:	00000000 	nop
69c0489c:	3c0269c0 	lui	v0,0x69c0
69c048a0:	24445b04 	addiu	a0,v0,23300
69c048a4:	3c0269c0 	lui	v0,0x69c0
69c048a8:	24455b2c 	addiu	a1,v0,23340
69c048ac:	240605f3 	li	a2,1523
69c048b0:	0e7015f9 	jal	69c057e4 <printf>
69c048b4:	00000000 	nop
69c048b8:	afc00068 	sw	zero,104(s8)
69c048bc:	8fc20068 	lw	v0,104(s8)
69c048c0:	8fc30080 	lw	v1,128(s8)
69c048c4:	0043102a 	slt	v0,v0,v1
69c048c8:	10400023 	beqz	v0,69c04958 <fs_os_formatfat32+0xec0>
69c048cc:	00000000 	nop
69c048d0:	8fc400b8 	lw	a0,184(s8)
69c048d4:	8fc50074 	lw	a1,116(s8)
69c048d8:	24062000 	li	a2,8192
69c048dc:	0e70160e 	jal	69c05838 <sys_write>
69c048e0:	00000000 	nop
69c048e4:	afc20070 	sw	v0,112(s8)
69c048e8:	8fc30070 	lw	v1,112(s8)
69c048ec:	24022000 	li	v0,8192
69c048f0:	10620003 	beq	v1,v0,69c04900 <fs_os_formatfat32+0xe68>
69c048f4:	00000000 	nop
69c048f8:	1000001f 	b	69c04978 <fs_os_formatfat32+0xee0>
69c048fc:	00000000 	nop
69c04900:	8fc20068 	lw	v0,104(s8)
69c04904:	24420001 	addiu	v0,v0,1
69c04908:	afc20068 	sw	v0,104(s8)
69c0490c:	1000ffeb 	b	69c048bc <fs_os_formatfat32+0xe24>
69c04910:	00000000 	nop
69c04914:	8fc30088 	lw	v1,136(s8)
69c04918:	8fc20078 	lw	v0,120(s8)
69c0491c:	70621002 	mul	v0,v1,v0
69c04920:	8fc400b8 	lw	a0,184(s8)
69c04924:	8fc50074 	lw	a1,116(s8)
69c04928:	00403021 	move	a2,v0
69c0492c:	0e70160e 	jal	69c05838 <sys_write>
69c04930:	00000000 	nop
69c04934:	afc20070 	sw	v0,112(s8)
69c04938:	8fc30088 	lw	v1,136(s8)
69c0493c:	8fc20078 	lw	v0,120(s8)
69c04940:	70621802 	mul	v1,v1,v0
69c04944:	8fc20070 	lw	v0,112(s8)
69c04948:	10620003 	beq	v1,v0,69c04958 <fs_os_formatfat32+0xec0>
69c0494c:	00000000 	nop
69c04950:	10000009 	b	69c04978 <fs_os_formatfat32+0xee0>
69c04954:	00000000 	nop
69c04958:	afc00070 	sw	zero,112(s8)
69c0495c:	8fc40074 	lw	a0,116(s8)
69c04960:	0e701632 	jal	69c058c8 <kfree>
69c04964:	00000000 	nop
69c04968:	8fc20070 	lw	v0,112(s8)
69c0496c:	afc20090 	sw	v0,144(s8)
69c04970:	10000006 	b	69c0498c <fs_os_formatfat32+0xef4>
69c04974:	00000000 	nop
69c04978:	8fc40074 	lw	a0,116(s8)
69c0497c:	0e701632 	jal	69c058c8 <kfree>
69c04980:	00000000 	nop
69c04984:	2402fffb 	li	v0,-5
69c04988:	afc20090 	sw	v0,144(s8)
69c0498c:	8fc20090 	lw	v0,144(s8)
69c04990:	03c0e821 	move	sp,s8
69c04994:	8fbf00b4 	lw	ra,180(sp)
69c04998:	8fbe00b0 	lw	s8,176(sp)
69c0499c:	27bd00b8 	addiu	sp,sp,184
69c049a0:	03e00008 	jr	ra
69c049a4:	00000000 	nop

69c049a8 <format>:
69c049a8:	27bdffd8 	addiu	sp,sp,-40
69c049ac:	afbf0024 	sw	ra,36(sp)
69c049b0:	afbe0020 	sw	s8,32(sp)
69c049b4:	03a0f021 	move	s8,sp
69c049b8:	afc40028 	sw	a0,40(s8)
69c049bc:	afc5002c 	sw	a1,44(s8)
69c049c0:	afc00010 	sw	zero,16(s8)
69c049c4:	8fc40028 	lw	a0,40(s8)
69c049c8:	24050002 	li	a1,2
69c049cc:	00003021 	move	a2,zero
69c049d0:	0e701605 	jal	69c05814 <sys_open>
69c049d4:	00000000 	nop
69c049d8:	afc20014 	sw	v0,20(s8)
69c049dc:	8fc20014 	lw	v0,20(s8)
69c049e0:	04410005 	bgez	v0,69c049f8 <format+0x50>
69c049e4:	00000000 	nop
69c049e8:	8fc20014 	lw	v0,20(s8)
69c049ec:	afc20018 	sw	v0,24(s8)
69c049f0:	10000049 	b	69c04b18 <format+0x170>
69c049f4:	00000000 	nop
69c049f8:	8fc4002c 	lw	a0,44(s8)
69c049fc:	3c0269c0 	lui	v0,0x69c0
69c04a00:	24455b38 	addiu	a1,v0,23352
69c04a04:	0e70144b 	jal	69c0512c <strcasecmp>
69c04a08:	00000000 	nop
69c04a0c:	14400013 	bnez	v0,69c04a5c <format+0xb4>
69c04a10:	00000000 	nop
69c04a14:	8fc40014 	lw	a0,20(s8)
69c04a18:	8fc50028 	lw	a1,40(s8)
69c04a1c:	0e700ea6 	jal	69c03a98 <fs_os_formatfat32>
69c04a20:	00000000 	nop
69c04a24:	afc20010 	sw	v0,16(s8)
69c04a28:	8fc20010 	lw	v0,16(s8)
69c04a2c:	10400032 	beqz	v0,69c04af8 <format+0x150>
69c04a30:	00000000 	nop
69c04a34:	0e701410 	jal	69c05040 <__errno>
69c04a38:	00000000 	nop
69c04a3c:	00401821 	move	v1,v0
69c04a40:	8fc20010 	lw	v0,16(s8)
69c04a44:	00021023 	negu	v0,v0
69c04a48:	ac620000 	sw	v0,0(v1)
69c04a4c:	2402ffff 	li	v0,-1
69c04a50:	afc20010 	sw	v0,16(s8)
69c04a54:	10000028 	b	69c04af8 <format+0x150>
69c04a58:	00000000 	nop
69c04a5c:	8fc4002c 	lw	a0,44(s8)
69c04a60:	3c0269c0 	lui	v0,0x69c0
69c04a64:	24455b40 	addiu	a1,v0,23360
69c04a68:	0e70144b 	jal	69c0512c <strcasecmp>
69c04a6c:	00000000 	nop
69c04a70:	14400012 	bnez	v0,69c04abc <format+0x114>
69c04a74:	00000000 	nop
69c04a78:	8fc40014 	lw	a0,20(s8)
69c04a7c:	0e700c26 	jal	69c03098 <fs_os_formatfat16>
69c04a80:	00000000 	nop
69c04a84:	afc20010 	sw	v0,16(s8)
69c04a88:	8fc20010 	lw	v0,16(s8)
69c04a8c:	1040001a 	beqz	v0,69c04af8 <format+0x150>
69c04a90:	00000000 	nop
69c04a94:	0e701410 	jal	69c05040 <__errno>
69c04a98:	00000000 	nop
69c04a9c:	00401821 	move	v1,v0
69c04aa0:	8fc20010 	lw	v0,16(s8)
69c04aa4:	00021023 	negu	v0,v0
69c04aa8:	ac620000 	sw	v0,0(v1)
69c04aac:	2402ffff 	li	v0,-1
69c04ab0:	afc20010 	sw	v0,16(s8)
69c04ab4:	10000010 	b	69c04af8 <format+0x150>
69c04ab8:	00000000 	nop
69c04abc:	8fc4002c 	lw	a0,44(s8)
69c04ac0:	3c0269c0 	lui	v0,0x69c0
69c04ac4:	24455b48 	addiu	a1,v0,23368
69c04ac8:	0e70144b 	jal	69c0512c <strcasecmp>
69c04acc:	00000000 	nop
69c04ad0:	14400007 	bnez	v0,69c04af0 <format+0x148>
69c04ad4:	00000000 	nop
69c04ad8:	8fc40014 	lw	a0,20(s8)
69c04adc:	0e70094f 	jal	69c0253c <exfat_format>
69c04ae0:	00000000 	nop
69c04ae4:	afc20010 	sw	v0,16(s8)
69c04ae8:	10000003 	b	69c04af8 <format+0x150>
69c04aec:	00000000 	nop
69c04af0:	2402ffff 	li	v0,-1
69c04af4:	afc20010 	sw	v0,16(s8)
69c04af8:	8fc40014 	lw	a0,20(s8)
69c04afc:	0e70161a 	jal	69c05868 <sys_fsync>
69c04b00:	00000000 	nop
69c04b04:	8fc40014 	lw	a0,20(s8)
69c04b08:	0e701608 	jal	69c05820 <sys_close>
69c04b0c:	00000000 	nop
69c04b10:	8fc20010 	lw	v0,16(s8)
69c04b14:	afc20018 	sw	v0,24(s8)
69c04b18:	8fc20018 	lw	v0,24(s8)
69c04b1c:	03c0e821 	move	sp,s8
69c04b20:	8fbf0024 	lw	ra,36(sp)
69c04b24:	8fbe0020 	lw	s8,32(sp)
69c04b28:	27bd0028 	addiu	sp,sp,40
69c04b2c:	03e00008 	jr	ra
69c04b30:	00000000 	nop

69c04b34 <is_block_dev_format>:
69c04b34:	27bdfdd8 	addiu	sp,sp,-552
69c04b38:	afbf0224 	sw	ra,548(sp)
69c04b3c:	afbe0220 	sw	s8,544(sp)
69c04b40:	03a0f021 	move	s8,sp
69c04b44:	afc40228 	sw	a0,552(s8)
69c04b48:	8fc40228 	lw	a0,552(s8)
69c04b4c:	00002821 	move	a1,zero
69c04b50:	00003021 	move	a2,zero
69c04b54:	0e701605 	jal	69c05814 <sys_open>
69c04b58:	00000000 	nop
69c04b5c:	afc20210 	sw	v0,528(s8)
69c04b60:	8fc20210 	lw	v0,528(s8)
69c04b64:	1c400008 	bgtz	v0,69c04b88 <is_block_dev_format+0x54>
69c04b68:	00000000 	nop
69c04b6c:	3c0269c0 	lui	v0,0x69c0
69c04b70:	24445b04 	addiu	a0,v0,23300
69c04b74:	3c0269c0 	lui	v0,0x69c0
69c04b78:	24455b2c 	addiu	a1,v0,23340
69c04b7c:	24060650 	li	a2,1616
69c04b80:	0e7015f9 	jal	69c057e4 <printf>
69c04b84:	00000000 	nop
69c04b88:	8fc40210 	lw	a0,528(s8)
69c04b8c:	27c50010 	addiu	a1,s8,16
69c04b90:	24060200 	li	a2,512
69c04b94:	0e70160b 	jal	69c0582c <sys_read>
69c04b98:	00000000 	nop
69c04b9c:	afc20214 	sw	v0,532(s8)
69c04ba0:	8fc30214 	lw	v1,532(s8)
69c04ba4:	24020200 	li	v0,512
69c04ba8:	10620008 	beq	v1,v0,69c04bcc <is_block_dev_format+0x98>
69c04bac:	00000000 	nop
69c04bb0:	3c0269c0 	lui	v0,0x69c0
69c04bb4:	24445b04 	addiu	a0,v0,23300
69c04bb8:	3c0269c0 	lui	v0,0x69c0
69c04bbc:	24455b2c 	addiu	a1,v0,23340
69c04bc0:	24060653 	li	a2,1619
69c04bc4:	0e7015f9 	jal	69c057e4 <printf>
69c04bc8:	00000000 	nop
69c04bcc:	8fc40210 	lw	a0,528(s8)
69c04bd0:	0e701608 	jal	69c05820 <sys_close>
69c04bd4:	00000000 	nop
69c04bd8:	93c3020e 	lbu	v1,526(s8)
69c04bdc:	24020055 	li	v0,85
69c04be0:	14620009 	bne	v1,v0,69c04c08 <is_block_dev_format+0xd4>
69c04be4:	00000000 	nop
69c04be8:	93c3020f 	lbu	v1,527(s8)
69c04bec:	240200aa 	li	v0,170
69c04bf0:	14620005 	bne	v1,v0,69c04c08 <is_block_dev_format+0xd4>
69c04bf4:	00000000 	nop
69c04bf8:	24020001 	li	v0,1
69c04bfc:	afc20218 	sw	v0,536(s8)
69c04c00:	10000002 	b	69c04c0c <is_block_dev_format+0xd8>
69c04c04:	00000000 	nop
69c04c08:	afc00218 	sw	zero,536(s8)
69c04c0c:	8fc20218 	lw	v0,536(s8)
69c04c10:	03c0e821 	move	sp,s8
69c04c14:	8fbf0224 	lw	ra,548(sp)
69c04c18:	8fbe0220 	lw	s8,544(sp)
69c04c1c:	27bd0228 	addiu	sp,sp,552
69c04c20:	03e00008 	jr	ra
69c04c24:	00000000 	nop

69c04c28 <__do_global_dtors_aux>:
69c04c28:	27bdffe0 	addiu	sp,sp,-32
69c04c2c:	afbf001c 	sw	ra,28(sp)
69c04c30:	afbe0018 	sw	s8,24(sp)
69c04c34:	03a0f021 	move	s8,sp
69c04c38:	3c0269c0 	lui	v0,0x69c0
69c04c3c:	2442700c 	addiu	v0,v0,28684
69c04c40:	afc20010 	sw	v0,16(s8)
69c04c44:	8fc20010 	lw	v0,16(s8)
69c04c48:	8c420000 	lw	v0,0(v0)
69c04c4c:	1040000a 	beqz	v0,69c04c78 <__do_global_dtors_aux+0x50>
69c04c50:	00000000 	nop
69c04c54:	8fc20010 	lw	v0,16(s8)
69c04c58:	8c420000 	lw	v0,0(v0)
69c04c5c:	0040f809 	jalr	v0
69c04c60:	00000000 	nop
69c04c64:	8fc20010 	lw	v0,16(s8)
69c04c68:	24420004 	addiu	v0,v0,4
69c04c6c:	afc20010 	sw	v0,16(s8)
69c04c70:	1000fff4 	b	69c04c44 <__do_global_dtors_aux+0x1c>
69c04c74:	00000000 	nop
69c04c78:	03c0e821 	move	sp,s8
69c04c7c:	8fbf001c 	lw	ra,28(sp)
69c04c80:	8fbe0018 	lw	s8,24(sp)
69c04c84:	27bd0020 	addiu	sp,sp,32
69c04c88:	03e00008 	jr	ra
69c04c8c:	00000000 	nop

69c04c90 <exec_release>:
69c04c90:	03e00008 	jr	ra
69c04c94:	00001021 	move	v0,zero

69c04c98 <process_start>:
69c04c98:	27bdffe0 	addiu	sp,sp,-32
69c04c9c:	afbf001c 	sw	ra,28(sp)
69c04ca0:	afb10014 	sw	s1,20(sp)
69c04ca4:	afb20018 	sw	s2,24(sp)
69c04ca8:	0e701407 	jal	69c0501c <getpid>
69c04cac:	afb00010 	sw	s0,16(sp)
69c04cb0:	0e70140d 	jal	69c05034 <__kernel_get_process_struct>
69c04cb4:	00402021 	move	a0,v0
69c04cb8:	1040002b 	beqz	v0,69c04d68 <process_start+0xd0>
69c04cbc:	00008821 	move	s1,zero
69c04cc0:	8c520060 	lw	s2,96(v0)
69c04cc4:	12400009 	beqz	s2,69c04cec <process_start+0x54>
69c04cc8:	3c0369c0 	lui	v1,0x69c0
69c04ccc:	8e420000 	lw	v0,0(s2)
69c04cd0:	10400005 	beqz	v0,69c04ce8 <process_start+0x50>
69c04cd4:	02401821 	move	v1,s2
69c04cd8:	24630004 	addiu	v1,v1,4
69c04cdc:	8c660000 	lw	a2,0(v1)
69c04ce0:	14c0fffd 	bnez	a2,69c04cd8 <process_start+0x40>
69c04ce4:	26310001 	addiu	s1,s1,1
69c04ce8:	3c0369c0 	lui	v1,0x69c0
69c04cec:	24706780 	addiu	s0,v1,26496
69c04cf0:	02002021 	move	a0,s0
69c04cf4:	0e701626 	jal	69c05898 <dlopen>
69c04cf8:	24050002 	li	a1,2
69c04cfc:	5040000c 	beqzl	v0,69c04d30 <process_start+0x98>
69c04d00:	02002021 	move	a0,s0
69c04d04:	02202021 	move	a0,s1
69c04d08:	0e7005a4 	jal	69c01690 <main>
69c04d0c:	02402821 	move	a1,s2
69c04d10:	0e701437 	jal	69c050dc <exit>
69c04d14:	00002021 	move	a0,zero
69c04d18:	8fbf001c 	lw	ra,28(sp)
69c04d1c:	8fb20018 	lw	s2,24(sp)
69c04d20:	8fb10014 	lw	s1,20(sp)
69c04d24:	8fb00010 	lw	s0,16(sp)
69c04d28:	03e00008 	jr	ra
69c04d2c:	27bd0020 	addiu	sp,sp,32
69c04d30:	0e701626 	jal	69c05898 <dlopen>
69c04d34:	24050002 	li	a1,2
69c04d38:	5440fff3 	bnezl	v0,69c04d08 <process_start+0x70>
69c04d3c:	02202021 	move	a0,s1
69c04d40:	0e701638 	jal	69c058e0 <os_cpu_save_sr>
69c04d44:	00000000 	nop
69c04d48:	3c0769c0 	lui	a3,0x69c0
69c04d4c:	00408021 	move	s0,v0
69c04d50:	0e7015f9 	jal	69c057e4 <printf>
69c04d54:	24e4678c 	addiu	a0,a3,26508
69c04d58:	0e70162c 	jal	69c058b0 <os_cpu_store_sr>
69c04d5c:	02002021 	move	a0,s0
69c04d60:	1000ffe9 	b	69c04d08 <process_start+0x70>
69c04d64:	02202021 	move	a0,s1
69c04d68:	0e701638 	jal	69c058e0 <os_cpu_save_sr>
69c04d6c:	00000000 	nop
69c04d70:	0e701407 	jal	69c0501c <getpid>
69c04d74:	00408021 	move	s0,v0
69c04d78:	3c0469c0 	lui	a0,0x69c0
69c04d7c:	3c0569c0 	lui	a1,0x69c0
69c04d80:	248467a4 	addiu	a0,a0,26532
69c04d84:	24a55b50 	addiu	a1,a1,23376
69c04d88:	00403821 	move	a3,v0
69c04d8c:	0e7015f9 	jal	69c057e4 <printf>
69c04d90:	2406004d 	li	a2,77
69c04d94:	0e70162c 	jal	69c058b0 <os_cpu_store_sr>
69c04d98:	02002021 	move	a0,s0
69c04d9c:	1000ffde 	b	69c04d18 <process_start+0x80>
69c04da0:	00001021 	move	v0,zero

69c04da4 <__start>:
69c04da4:	27bdffb0 	addiu	sp,sp,-80
69c04da8:	afbf004c 	sw	ra,76(sp)
69c04dac:	afb20048 	sw	s2,72(sp)
69c04db0:	afb10044 	sw	s1,68(sp)
69c04db4:	afb00040 	sw	s0,64(sp)
69c04db8:	00808821 	move	s1,a0
69c04dbc:	00c09021 	move	s2,a2
69c04dc0:	00a08021 	move	s0,a1
69c04dc4:	0e700000 	jal	69c00000 <_init>
69c04dc8:	afa00038 	sw	zero,56(sp)
69c04dcc:	0e7015f3 	jal	69c057cc <os_sched_lock>
69c04dd0:	00000000 	nop
69c04dd4:	0e701428 	jal	69c050a0 <__kernel_get_pid>
69c04dd8:	27a40038 	addiu	a0,sp,56
69c04ddc:	14400055 	bnez	v0,69c04f34 <__start+0x190>
69c04de0:	00000000 	nop
69c04de4:	0e701413 	jal	69c0504c <__current_pid>
69c04de8:	00000000 	nop
69c04dec:	8fa40038 	lw	a0,56(sp)
69c04df0:	0e701416 	jal	69c05058 <__kernel_insert_sub_to_parent>
69c04df4:	00402821 	move	a1,v0
69c04df8:	0e701413 	jal	69c0504c <__current_pid>
69c04dfc:	00000000 	nop
69c04e00:	8fa40038 	lw	a0,56(sp)
69c04e04:	02202821 	move	a1,s1
69c04e08:	02003021 	move	a2,s0
69c04e0c:	0e70140a 	jal	69c05028 <__kernel_set_envp>
69c04e10:	02403821 	move	a3,s2
69c04e14:	14400026 	bnez	v0,69c04eb0 <__start+0x10c>
69c04e18:	00408821 	move	s1,v0
69c04e1c:	0e70140d 	jal	69c05034 <__kernel_get_process_struct>
69c04e20:	8fa40038 	lw	a0,56(sp)
69c04e24:	10400052 	beqz	v0,69c04f70 <__start+0x1cc>
69c04e28:	27a40010 	addiu	a0,sp,16
69c04e2c:	3c0869c0 	lui	t0,0x69c0
69c04e30:	25074c90 	addiu	a3,t0,19600
69c04e34:	0e70142b 	jal	69c050ac <pthread_attr_init>
69c04e38:	ac470008 	sw	a3,8(v0)
69c04e3c:	27a40010 	addiu	a0,sp,16
69c04e40:	0e701431 	jal	69c050c4 <pthread_attr_setinheritsched>
69c04e44:	24050002 	li	a1,2
69c04e48:	00002821 	move	a1,zero
69c04e4c:	0e701434 	jal	69c050d0 <pthread_attr_setdetachstate>
69c04e50:	27a40010 	addiu	a0,sp,16
69c04e54:	0e70143a 	jal	69c050e8 <_kernel_change_thread_pid>
69c04e58:	8fa40038 	lw	a0,56(sp)
69c04e5c:	3c0669c0 	lui	a2,0x69c0
69c04e60:	00409021 	move	s2,v0
69c04e64:	24c64c98 	addiu	a2,a2,19608
69c04e68:	00003821 	move	a3,zero
69c04e6c:	27a50010 	addiu	a1,sp,16
69c04e70:	0e701422 	jal	69c05088 <pthread_create>
69c04e74:	27a4003c 	addiu	a0,sp,60
69c04e78:	02402021 	move	a0,s2
69c04e7c:	0e70143a 	jal	69c050e8 <_kernel_change_thread_pid>
69c04e80:	00408821 	move	s1,v0
69c04e84:	0e70142e 	jal	69c050b8 <pthread_attr_destroy>
69c04e88:	27a40010 	addiu	a0,sp,16
69c04e8c:	12200020 	beqz	s1,69c04f10 <__start+0x16c>
69c04e90:	00000000 	nop
69c04e94:	0e701413 	jal	69c0504c <__current_pid>
69c04e98:	00000000 	nop
69c04e9c:	8fa40038 	lw	a0,56(sp)
69c04ea0:	0e701419 	jal	69c05064 <__kernel_remove_sub_from_parent>
69c04ea4:	00402821 	move	a1,v0
69c04ea8:	0e701404 	jal	69c05010 <__kernel_release_pid>
69c04eac:	8fa40038 	lw	a0,56(sp)
69c04eb0:	0e701410 	jal	69c05040 <__errno>
69c04eb4:	00000000 	nop
69c04eb8:	0e701638 	jal	69c058e0 <os_cpu_save_sr>
69c04ebc:	ac510000 	sw	s1,0(v0)
69c04ec0:	0e701410 	jal	69c05040 <__errno>
69c04ec4:	00408021 	move	s0,v0
69c04ec8:	8c470000 	lw	a3,0(v0)
69c04ecc:	3c0a69c0 	lui	t2,0x69c0
69c04ed0:	3c0969c0 	lui	t1,0x69c0
69c04ed4:	252467d0 	addiu	a0,t1,26576
69c04ed8:	25455b60 	addiu	a1,t2,23392
69c04edc:	0e7015f9 	jal	69c057e4 <printf>
69c04ee0:	240600ba 	li	a2,186
69c04ee4:	0e70162c 	jal	69c058b0 <os_cpu_store_sr>
69c04ee8:	02002021 	move	a0,s0
69c04eec:	0e7015f6 	jal	69c057d8 <os_sched_unlock>
69c04ef0:	00000000 	nop
69c04ef4:	8fbf004c 	lw	ra,76(sp)
69c04ef8:	8fb20048 	lw	s2,72(sp)
69c04efc:	8fb10044 	lw	s1,68(sp)
69c04f00:	8fb00040 	lw	s0,64(sp)
69c04f04:	2402ffff 	li	v0,-1
69c04f08:	03e00008 	jr	ra
69c04f0c:	27bd0050 	addiu	sp,sp,80
69c04f10:	0e7015f6 	jal	69c057d8 <os_sched_unlock>
69c04f14:	00000000 	nop
69c04f18:	8fbf004c 	lw	ra,76(sp)
69c04f1c:	8fb20048 	lw	s2,72(sp)
69c04f20:	8fb10044 	lw	s1,68(sp)
69c04f24:	8fb00040 	lw	s0,64(sp)
69c04f28:	00001021 	move	v0,zero
69c04f2c:	03e00008 	jr	ra
69c04f30:	27bd0050 	addiu	sp,sp,80
69c04f34:	0e701638 	jal	69c058e0 <os_cpu_save_sr>
69c04f38:	00000000 	nop
69c04f3c:	3c0569c0 	lui	a1,0x69c0
69c04f40:	3c0469c0 	lui	a0,0x69c0
69c04f44:	00408021 	move	s0,v0
69c04f48:	24a55b60 	addiu	a1,a1,23392
69c04f4c:	2406007c 	li	a2,124
69c04f50:	0e7015f9 	jal	69c057e4 <printf>
69c04f54:	248467f4 	addiu	a0,a0,26612
69c04f58:	0e70162c 	jal	69c058b0 <os_cpu_store_sr>
69c04f5c:	02002021 	move	a0,s0
69c04f60:	0e7015f6 	jal	69c057d8 <os_sched_unlock>
69c04f64:	00000000 	nop
69c04f68:	1000ffe3 	b	69c04ef8 <__start+0x154>
69c04f6c:	8fbf004c 	lw	ra,76(sp)
69c04f70:	0e701638 	jal	69c058e0 <os_cpu_save_sr>
69c04f74:	00000000 	nop
69c04f78:	00408021 	move	s0,v0
69c04f7c:	3c0369c0 	lui	v1,0x69c0
69c04f80:	8fa70038 	lw	a3,56(sp)
69c04f84:	3c0269c0 	lui	v0,0x69c0
69c04f88:	246467a4 	addiu	a0,v1,26532
69c04f8c:	24455b60 	addiu	a1,v0,23392
69c04f90:	0e7015f9 	jal	69c057e4 <printf>
69c04f94:	24060095 	li	a2,149
69c04f98:	0e70162c 	jal	69c058b0 <os_cpu_store_sr>
69c04f9c:	02002021 	move	a0,s0
69c04fa0:	1000ffd5 	b	69c04ef8 <__start+0x154>
69c04fa4:	8fbf004c 	lw	ra,76(sp)

69c04fa8 <__do_global_ctors_aux>:
69c04fa8:	27bdffe0 	addiu	sp,sp,-32
69c04fac:	afbf001c 	sw	ra,28(sp)
69c04fb0:	afbe0018 	sw	s8,24(sp)
69c04fb4:	03a0f021 	move	s8,sp
69c04fb8:	3c0269c0 	lui	v0,0x69c0
69c04fbc:	24427004 	addiu	v0,v0,28676
69c04fc0:	afc20010 	sw	v0,16(s8)
69c04fc4:	8fc20010 	lw	v0,16(s8)
69c04fc8:	8c420000 	lw	v0,0(v0)
69c04fcc:	1040000a 	beqz	v0,69c04ff8 <__do_global_ctors_aux+0x50>
69c04fd0:	00000000 	nop
69c04fd4:	8fc20010 	lw	v0,16(s8)
69c04fd8:	8c420000 	lw	v0,0(v0)
69c04fdc:	0040f809 	jalr	v0
69c04fe0:	00000000 	nop
69c04fe4:	8fc20010 	lw	v0,16(s8)
69c04fe8:	24420004 	addiu	v0,v0,4
69c04fec:	afc20010 	sw	v0,16(s8)
69c04ff0:	1000fff4 	b	69c04fc4 <__do_global_ctors_aux+0x1c>
69c04ff4:	00000000 	nop
69c04ff8:	03c0e821 	move	sp,s8
69c04ffc:	8fbf001c 	lw	ra,28(sp)
69c05000:	8fbe0018 	lw	s8,24(sp)
69c05004:	27bd0020 	addiu	sp,sp,32
69c05008:	03e00008 	jr	ra
69c0500c:	00000000 	nop

69c05010 <__kernel_release_pid>:
69c05010:	3c030007 	lui	v1,0x7
69c05014:	34630005 	ori	v1,v1,0x5
69c05018:	0000000c 	syscall	# syscall 0x00070005 __kernel_release_pid

69c0501c <getpid>:
69c0501c:	3c030007 	lui	v1,0x7
69c05020:	34630016 	ori	v1,v1,0x16
69c05024:	0000000c 	syscall	# syscall 0x00070016 getpid

69c05028 <__kernel_set_envp>:
69c05028:	3c030007 	lui	v1,0x7
69c0502c:	3463001d 	ori	v1,v1,0x1d
69c05030:	0000000c 	syscall	# syscall 0x0007001d __kernel_set_envp

69c05034 <__kernel_get_process_struct>:
69c05034:	3c030007 	lui	v1,0x7
69c05038:	34630006 	ori	v1,v1,0x6
69c0503c:	0000000c 	syscall	# syscall 0x00070006 __kernel_get_process_struct

69c05040 <__errno>:
69c05040:	3c030007 	lui	v1,0x7
69c05044:	34630024 	ori	v1,v1,0x24
69c05048:	0000000c 	syscall	# syscall 0x00070024 __errno

69c0504c <__current_pid>:
69c0504c:	3c030007 	lui	v1,0x7
69c05050:	34630025 	ori	v1,v1,0x25
69c05054:	0000000c 	syscall	# syscall 0x00070025 __current_pid

69c05058 <__kernel_insert_sub_to_parent>:
69c05058:	3c030007 	lui	v1,0x7
69c0505c:	34630027 	ori	v1,v1,0x27
69c05060:	0000000c 	syscall	# syscall 0x00070027 __kernel_insert_sub_to_parent

69c05064 <__kernel_remove_sub_from_parent>:
69c05064:	3c030007 	lui	v1,0x7
69c05068:	34630028 	ori	v1,v1,0x28
69c0506c:	0000000c 	syscall	# syscall 0x00070028 __kernel_remove_sub_from_parent

69c05070 <pthread_getschedparam>:
69c05070:	3c030007 	lui	v1,0x7
69c05074:	3463005d 	ori	v1,v1,0x5d
69c05078:	0000000c 	syscall	# syscall 0x0007005d pthread_getschedparam

69c0507c <pthread_setschedparam>:
69c0507c:	3c030007 	lui	v1,0x7
69c05080:	3463005e 	ori	v1,v1,0x5e
69c05084:	0000000c 	syscall	# syscall 0x0007005e pthread_setschedparam

69c05088 <pthread_create>:
69c05088:	3c030007 	lui	v1,0x7
69c0508c:	34630060 	ori	v1,v1,0x60
69c05090:	0000000c 	syscall	# syscall 0x00070060 pthread_create

69c05094 <pthread_self>:
69c05094:	3c030007 	lui	v1,0x7
69c05098:	34630063 	ori	v1,v1,0x63
69c0509c:	0000000c 	syscall	# syscall 0x00070063 pthread_self

69c050a0 <__kernel_get_pid>:
69c050a0:	3c030007 	lui	v1,0x7
69c050a4:	34630004 	ori	v1,v1,0x4
69c050a8:	0000000c 	syscall	# syscall 0x00070004 __kernel_get_pid

69c050ac <pthread_attr_init>:
69c050ac:	3c030007 	lui	v1,0x7
69c050b0:	34630070 	ori	v1,v1,0x70
69c050b4:	0000000c 	syscall	# syscall 0x00070070 pthread_attr_init

69c050b8 <pthread_attr_destroy>:
69c050b8:	3c030007 	lui	v1,0x7
69c050bc:	34630071 	ori	v1,v1,0x71
69c050c0:	0000000c 	syscall	# syscall 0x00070071 pthread_attr_destroy

69c050c4 <pthread_attr_setinheritsched>:
69c050c4:	3c030007 	lui	v1,0x7
69c050c8:	34630072 	ori	v1,v1,0x72
69c050cc:	0000000c 	syscall	# syscall 0x00070072 pthread_attr_setinheritsched

69c050d0 <pthread_attr_setdetachstate>:
69c050d0:	3c030007 	lui	v1,0x7
69c050d4:	34630074 	ori	v1,v1,0x74
69c050d8:	0000000c 	syscall	# syscall 0x00070074 pthread_attr_setdetachstate

69c050dc <exit>:
69c050dc:	3c030007 	lui	v1,0x7
69c050e0:	34630082 	ori	v1,v1,0x82
69c050e4:	0000000c 	syscall	# syscall 0x00070082 exit

69c050e8 <_kernel_change_thread_pid>:
69c050e8:	3c030007 	lui	v1,0x7
69c050ec:	3463000e 	ori	v1,v1,0xe
69c050f0:	0000000c 	syscall	# syscall 0x0007000e _kernel_change_thread_pid

69c050f4 <usleep>:
69c050f4:	3c030007 	lui	v1,0x7
69c050f8:	34630084 	ori	v1,v1,0x84
69c050fc:	0000000c 	syscall	# syscall 0x00070084 usleep

69c05100 <close>:
69c05100:	3c030006 	lui	v1,0x6
69c05104:	34630001 	ori	v1,v1,0x1
69c05108:	0000000c 	syscall	# syscall 0x00060001 close

69c0510c <fcntl>:
69c0510c:	3c030006 	lui	v1,0x6
69c05110:	34630005 	ori	v1,v1,0x5
69c05114:	0000000c 	syscall	# syscall 0x00060005 fcntl

69c05118 <ioctl>:
69c05118:	3c030006 	lui	v1,0x6
69c0511c:	3463003f 	ori	v1,v1,0x3f
69c05120:	0000000c 	syscall	# syscall 0x0006003f ioctl

69c05124 <open>:
69c05124:	3c030006 	lui	v1,0x6
69c05128:	0000000c 	syscall	# syscall 0x00060000 open

69c0512c <strcasecmp>:
69c0512c:	10850018 	beq	a0,a1,69c05190 <strcasecmp+0x64>
69c05130:	00001021 	move	v0,zero
69c05134:	90860000 	lbu	a2,0(a0)
69c05138:	24840001 	addiu	a0,a0,1
69c0513c:	24c8ffbf 	addiu	t0,a2,-65
69c05140:	310700ff 	andi	a3,t0,0xff
69c05144:	2ce2001a 	sltiu	v0,a3,26
69c05148:	24c30020 	addiu	v1,a2,32
69c0514c:	14400002 	bnez	v0,69c05158 <strcasecmp+0x2c>
69c05150:	306700ff 	andi	a3,v1,0xff
69c05154:	30c700ff 	andi	a3,a2,0xff
69c05158:	90a60000 	lbu	a2,0(a1)
69c0515c:	24a50001 	addiu	a1,a1,1
69c05160:	24ccffbf 	addiu	t4,a2,-65
69c05164:	318b00ff 	andi	t3,t4,0xff
69c05168:	24ca0020 	addiu	t2,a2,32
69c0516c:	2d69001a 	sltiu	t1,t3,26
69c05170:	15200002 	bnez	t1,69c0517c <strcasecmp+0x50>
69c05174:	314300ff 	andi	v1,t2,0xff
69c05178:	30c300ff 	andi	v1,a2,0xff
69c0517c:	10e00004 	beqz	a3,69c05190 <strcasecmp+0x64>
69c05180:	00e31023 	subu	v0,a3,v1
69c05184:	50e3ffec 	beql	a3,v1,69c05138 <strcasecmp+0xc>
69c05188:	90860000 	lbu	a2,0(a0)
69c0518c:	00e31023 	subu	v0,a3,v1
69c05190:	03e00008 	jr	ra
69c05194:	00000000 	nop

69c05198 <strncasecmp>:
69c05198:	00854026 	xor	t0,a0,a1
69c0519c:	2cc30001 	sltiu	v1,a2,1
69c051a0:	2d070001 	sltiu	a3,t0,1
69c051a4:	00e31025 	or	v0,a3,v1
69c051a8:	1440001d 	bnez	v0,69c05220 <strncasecmp+0x88>
69c051ac:	00001821 	move	v1,zero
69c051b0:	90870000 	lbu	a3,0(a0)
69c051b4:	24c6ffff 	addiu	a2,a2,-1
69c051b8:	24ecffbf 	addiu	t4,a3,-65
69c051bc:	318b00ff 	andi	t3,t4,0xff
69c051c0:	24ea0020 	addiu	t2,a3,32
69c051c4:	2d69001a 	sltiu	t1,t3,26
69c051c8:	15200002 	bnez	t1,69c051d4 <strncasecmp+0x3c>
69c051cc:	314800ff 	andi	t0,t2,0xff
69c051d0:	30e800ff 	andi	t0,a3,0xff
69c051d4:	90a70000 	lbu	a3,0(a1)
69c051d8:	2d090001 	sltiu	t1,t0,1
69c051dc:	24f8ffbf 	addiu	t8,a3,-65
69c051e0:	330f00ff 	andi	t7,t8,0xff
69c051e4:	24ee0020 	addiu	t6,a3,32
69c051e8:	2ded001a 	sltiu	t5,t7,26
69c051ec:	24840001 	addiu	a0,a0,1
69c051f0:	24a50001 	addiu	a1,a1,1
69c051f4:	15a00002 	bnez	t5,69c05200 <strncasecmp+0x68>
69c051f8:	31c300ff 	andi	v1,t6,0xff
69c051fc:	30e300ff 	andi	v1,a3,0xff
69c05200:	01033826 	xor	a3,t0,v1
69c05204:	0007102b 	sltu	v0,zero,a3
69c05208:	0122c825 	or	t9,t1,v0
69c0520c:	57200004 	bnezl	t9,69c05220 <strncasecmp+0x88>
69c05210:	01031823 	subu	v1,t0,v1
69c05214:	54c0ffe7 	bnezl	a2,69c051b4 <strncasecmp+0x1c>
69c05218:	90870000 	lbu	a3,0(a0)
69c0521c:	01031823 	subu	v1,t0,v1
69c05220:	03e00008 	jr	ra
69c05224:	00601021 	move	v0,v1

69c05228 <strcat>:
69c05228:	2c870001 	sltiu	a3,a0,1
69c0522c:	2ca30001 	sltiu	v1,a1,1
69c05230:	00e31025 	or	v0,a3,v1
69c05234:	1440000d 	bnez	v0,69c0526c <strcat+0x44>
69c05238:	00803021 	move	a2,a0
69c0523c:	10000002 	b	69c05248 <strcat+0x20>
69c05240:	80820000 	lb	v0,0(a0)
69c05244:	80820000 	lb	v0,0(a0)
69c05248:	5440fffe 	bnezl	v0,69c05244 <strcat+0x1c>
69c0524c:	24840001 	addiu	a0,a0,1
69c05250:	10000004 	b	69c05264 <strcat+0x3c>
69c05254:	90a20000 	lbu	v0,0(a1)
69c05258:	24a50001 	addiu	a1,a1,1
69c0525c:	90a20000 	lbu	v0,0(a1)
69c05260:	24840001 	addiu	a0,a0,1
69c05264:	1440fffc 	bnez	v0,69c05258 <strcat+0x30>
69c05268:	a0820000 	sb	v0,0(a0)
69c0526c:	03e00008 	jr	ra
69c05270:	00c01021 	move	v0,a2

69c05274 <strcpy>:
69c05274:	90a20000 	lbu	v0,0(a1)
69c05278:	00801821 	move	v1,a0
69c0527c:	10000004 	b	69c05290 <strcpy+0x1c>
69c05280:	a0820000 	sb	v0,0(a0)
69c05284:	90a20000 	lbu	v0,0(a1)
69c05288:	24840001 	addiu	a0,a0,1
69c0528c:	a0820000 	sb	v0,0(a0)
69c05290:	5440fffc 	bnezl	v0,69c05284 <strcpy+0x10>
69c05294:	24a50001 	addiu	a1,a1,1
69c05298:	03e00008 	jr	ra
69c0529c:	00601021 	move	v0,v1

69c052a0 <strncpy>:
69c052a0:	10c00008 	beqz	a2,69c052c4 <strncpy+0x24>
69c052a4:	00801821 	move	v1,a0
69c052a8:	90a20000 	lbu	v0,0(a1)
69c052ac:	24a50001 	addiu	a1,a1,1
69c052b0:	10400006 	beqz	v0,69c052cc <strncpy+0x2c>
69c052b4:	a0820000 	sb	v0,0(a0)
69c052b8:	24c6ffff 	addiu	a2,a2,-1
69c052bc:	14c0fffa 	bnez	a2,69c052a8 <strncpy+0x8>
69c052c0:	24840001 	addiu	a0,a0,1
69c052c4:	03e00008 	jr	ra
69c052c8:	00601021 	move	v0,v1
69c052cc:	10c0fffd 	beqz	a2,69c052c4 <strncpy+0x24>
69c052d0:	00000000 	nop
69c052d4:	10000003 	b	69c052e4 <strncpy+0x44>
69c052d8:	24c6ffff 	addiu	a2,a2,-1
69c052dc:	24c6ffff 	addiu	a2,a2,-1
69c052e0:	a0800000 	sb	zero,0(a0)
69c052e4:	14c0fffd 	bnez	a2,69c052dc <strncpy+0x3c>
69c052e8:	24840001 	addiu	a0,a0,1
69c052ec:	03e00008 	jr	ra
69c052f0:	00601021 	move	v0,v1

69c052f4 <strstr>:
69c052f4:	27bdffd8 	addiu	sp,sp,-40
69c052f8:	afb3001c 	sw	s3,28(sp)
69c052fc:	afb20018 	sw	s2,24(sp)
69c05300:	afb10014 	sw	s1,20(sp)
69c05304:	afbf0020 	sw	ra,32(sp)
69c05308:	00808821 	move	s1,a0
69c0530c:	afb00010 	sw	s0,16(sp)
69c05310:	00a02021 	move	a0,a1
69c05314:	0e7015d0 	jal	69c05740 <strlen>
69c05318:	00a09821 	move	s3,a1
69c0531c:	00409021 	move	s2,v0
69c05320:	12400011 	beqz	s2,69c05368 <strstr+0x74>
69c05324:	02201021 	move	v0,s1
69c05328:	0e7015d0 	jal	69c05740 <strlen>
69c0532c:	02202021 	move	a0,s1
69c05330:	00408021 	move	s0,v0
69c05334:	0052102a 	slt	v0,v0,s2
69c05338:	1440000b 	bnez	v0,69c05368 <strstr+0x74>
69c0533c:	00001021 	move	v0,zero
69c05340:	02202021 	move	a0,s1
69c05344:	02602821 	move	a1,s3
69c05348:	02403021 	move	a2,s2
69c0534c:	0e7015b8 	jal	69c056e0 <memcmp>
69c05350:	2610ffff 	addiu	s0,s0,-1
69c05354:	1040000b 	beqz	v0,69c05384 <strstr+0x90>
69c05358:	0212182a 	slt	v1,s0,s2
69c0535c:	1060fff8 	beqz	v1,69c05340 <strstr+0x4c>
69c05360:	26310001 	addiu	s1,s1,1
69c05364:	00001021 	move	v0,zero
69c05368:	8fbf0020 	lw	ra,32(sp)
69c0536c:	8fb3001c 	lw	s3,28(sp)
69c05370:	8fb20018 	lw	s2,24(sp)
69c05374:	8fb10014 	lw	s1,20(sp)
69c05378:	8fb00010 	lw	s0,16(sp)
69c0537c:	03e00008 	jr	ra
69c05380:	27bd0028 	addiu	sp,sp,40
69c05384:	02201021 	move	v0,s1
69c05388:	8fbf0020 	lw	ra,32(sp)
69c0538c:	8fb3001c 	lw	s3,28(sp)
69c05390:	8fb20018 	lw	s2,24(sp)
69c05394:	8fb10014 	lw	s1,20(sp)
69c05398:	8fb00010 	lw	s0,16(sp)
69c0539c:	03e00008 	jr	ra
69c053a0:	27bd0028 	addiu	sp,sp,40
69c053a4:	00000000 	nop
69c053a8:	00000000 	nop
69c053ac:	00000000 	nop
69c053b0:	00000000 	nop
69c053b4:	00000000 	nop
69c053b8:	00000000 	nop
69c053bc:	00000000 	nop

69c053c0 <memcpy>:
69c053c0:	00801021 	move	v0,a0

69c053c4 <__memcpy>:
69c053c4:	cca00000 	pref	0x0,0(a1)
69c053c8:	cc810000 	pref	0x1,0(a0)
69c053cc:	2cca0004 	sltiu	t2,a2,4
69c053d0:	30890003 	andi	t1,a0,0x3
69c053d4:	cca00010 	pref	0x0,16(a1)
69c053d8:	cc810010 	pref	0x1,16(a0)
69c053dc:	15400066 	bnez	t2,69c05578 <copy_bytes_checklen>
69c053e0:	30a80003 	andi	t0,a1,0x3
69c053e4:	cca00020 	pref	0x0,32(a1)
69c053e8:	cc810020 	pref	0x1,32(a0)
69c053ec:	15200035 	bnez	t1,69c054c4 <dst_unaligned>
69c053f0:	00000000 	nop
69c053f4:	1500003e 	bnez	t0,69c054f0 <src_unaligned_dst_aligned>

69c053f8 <both_aligned>:
69c053f8:	00064102 	srl	t0,a2,0x4
69c053fc:	11000013 	beqz	t0,69c0544c <cleanup_both_aligned>
69c05400:	30d8000f 	andi	t8,a2,0xf
69c05404:	cca00030 	pref	0x0,48(a1)
69c05408:	cc810030 	pref	0x1,48(a0)
69c0540c:	00000000 	nop
69c05410:	8ca80000 	lw	t0,0(a1)
69c05414:	8ca90004 	lw	t1,4(a1)
69c05418:	8caa0008 	lw	t2,8(a1)
69c0541c:	8cab000c 	lw	t3,12(a1)
69c05420:	ac880000 	sw	t0,0(a0)
69c05424:	ac890004 	sw	t1,4(a0)
69c05428:	ac8a0008 	sw	t2,8(a0)
69c0542c:	ac8b000c 	sw	t3,12(a0)
69c05430:	20c6fff0 	addi	a2,a2,-16
69c05434:	24a50010 	addiu	a1,a1,16
69c05438:	24840010 	addiu	a0,a0,16
69c0543c:	cca00030 	pref	0x0,48(a1)
69c05440:	cc810030 	pref	0x1,48(a0)
69c05444:	14d8fff2 	bne	a2,t8,69c05410 <both_aligned+0x18>
69c05448:	00000000 	nop

69c0544c <cleanup_both_aligned>:
69c0544c:	10c00057 	beqz	a2,69c055ac <done>
69c05450:	2cc80008 	sltiu	t0,a2,8
69c05454:	15000009 	bnez	t0,69c0547c <less_than_2units>
69c05458:	30d80003 	andi	t8,a2,0x3
69c0545c:	8ca80000 	lw	t0,0(a1)
69c05460:	8ca90004 	lw	t1,4(a1)
69c05464:	20c6fff8 	addi	a2,a2,-8
69c05468:	20a50008 	addi	a1,a1,8
69c0546c:	ac880000 	sw	t0,0(a0)
69c05470:	ac890004 	sw	t1,4(a0)
69c05474:	10c0004d 	beqz	a2,69c055ac <done>
69c05478:	20840008 	addi	a0,a0,8

69c0547c <less_than_2units>:
69c0547c:	13060040 	beq	t8,a2,69c05580 <copy_bytes>
69c05480:	00000000 	nop
69c05484:	8ca80000 	lw	t0,0(a1)
69c05488:	24a50004 	addiu	a1,a1,4
69c0548c:	20c6fffc 	addi	a2,a2,-4
69c05490:	ac880000 	sw	t0,0(a0)
69c05494:	1706fffb 	bne	t8,a2,69c05484 <less_than_2units+0x8>
69c05498:	24840004 	addiu	a0,a0,4
69c0549c:	10c00043 	beqz	a2,69c055ac <done>
69c054a0:	00864820 	add	t1,a0,a2
69c054a4:	240a0020 	li	t2,32
69c054a8:	0006c0c0 	sll	t8,a2,0x3
69c054ac:	8ca80000 	lw	t0,0(a1)
69c054b0:	01585022 	sub	t2,t2,t8
69c054b4:	01484004 	sllv	t0,t0,t2
69c054b8:	a928ffff 	swl	t0,-1(t1)
69c054bc:	03e00008 	jr	ra
69c054c0:	00003021 	move	a2,zero

69c054c4 <dst_unaligned>:
69c054c4:	98ab0000 	lwr	t3,0(a1)
69c054c8:	240a0004 	li	t2,4
69c054cc:	88ab0003 	lwl	t3,3(a1)
69c054d0:	01495022 	sub	t2,t2,t1
69c054d4:	0109c026 	xor	t8,t0,t1
69c054d8:	b88b0000 	swr	t3,0(a0)
69c054dc:	10ca0033 	beq	a2,t2,69c055ac <done>
69c054e0:	00ca3022 	sub	a2,a2,t2
69c054e4:	008a2020 	add	a0,a0,t2
69c054e8:	1300ffc3 	beqz	t8,69c053f8 <both_aligned>
69c054ec:	00aa2820 	add	a1,a1,t2

69c054f0 <src_unaligned_dst_aligned>:
69c054f0:	00064102 	srl	t0,a2,0x4
69c054f4:	cca00030 	pref	0x0,48(a1)
69c054f8:	11000014 	beqz	t0,69c0554c <cleanup_src_unaligned>
69c054fc:	30d8000f 	andi	t8,a2,0xf
69c05500:	cc800030 	pref	0x0,48(a0)
69c05504:	98a80000 	lwr	t0,0(a1)
69c05508:	98a90004 	lwr	t1,4(a1)
69c0550c:	20c6fff0 	addi	a2,a2,-16
69c05510:	88a80003 	lwl	t0,3(a1)
69c05514:	88a90007 	lwl	t1,7(a1)
69c05518:	98aa0008 	lwr	t2,8(a1)
69c0551c:	98ab000c 	lwr	t3,12(a1)
69c05520:	88aa000b 	lwl	t2,11(a1)
69c05524:	88ab000f 	lwl	t3,15(a1)
69c05528:	cca00050 	pref	0x0,80(a1)
69c0552c:	20a50010 	addi	a1,a1,16
69c05530:	ac880000 	sw	t0,0(a0)
69c05534:	ac890004 	sw	t1,4(a0)
69c05538:	ac8a0008 	sw	t2,8(a0)
69c0553c:	ac8b000c 	sw	t3,12(a0)
69c05540:	cc810050 	pref	0x1,80(a0)
69c05544:	14d8ffef 	bne	a2,t8,69c05504 <src_unaligned_dst_aligned+0x14>
69c05548:	20840010 	addi	a0,a0,16

69c0554c <cleanup_src_unaligned>:
69c0554c:	10c00017 	beqz	a2,69c055ac <done>
69c05550:	30d80003 	andi	t8,a2,0x3
69c05554:	1306000a 	beq	t8,a2,69c05580 <copy_bytes>
69c05558:	00000000 	nop
69c0555c:	98a80000 	lwr	t0,0(a1)
69c05560:	88a80003 	lwl	t0,3(a1)
69c05564:	20a50004 	addi	a1,a1,4
69c05568:	20c6fffc 	addi	a2,a2,-4
69c0556c:	ac880000 	sw	t0,0(a0)
69c05570:	14d8fffa 	bne	a2,t8,69c0555c <cleanup_src_unaligned+0x10>
69c05574:	20840004 	addi	a0,a0,4

69c05578 <copy_bytes_checklen>:
69c05578:	10c0000c 	beqz	a2,69c055ac <done>
69c0557c:	00000000 	nop

69c05580 <copy_bytes>:
69c05580:	80a80000 	lb	t0,0(a1)
69c05584:	20c6ffff 	addi	a2,a2,-1
69c05588:	10c00008 	beqz	a2,69c055ac <done>
69c0558c:	a0880000 	sb	t0,0(a0)
69c05590:	80a80001 	lb	t0,1(a1)
69c05594:	20c6ffff 	addi	a2,a2,-1
69c05598:	10c00004 	beqz	a2,69c055ac <done>
69c0559c:	a0880001 	sb	t0,1(a0)
69c055a0:	80a80002 	lb	t0,2(a1)
69c055a4:	20c6ffff 	addi	a2,a2,-1
69c055a8:	a0880002 	sb	t0,2(a0)

69c055ac <done>:
69c055ac:	03e00008 	jr	ra
69c055b0:	00000000 	nop
69c055b4:	00000000 	nop
69c055b8:	00000000 	nop
69c055bc:	00000000 	nop

69c055c0 <memset>:
69c055c0:	10a00004 	beqz	a1,69c055d4 <memset+0x14>
69c055c4:	00801021 	move	v0,a0
69c055c8:	30a500ff 	andi	a1,a1,0xff
69c055cc:	7ca57a04 	ins	a1,a1,0x8,0x8
69c055d0:	7ca5fc04 	ins	a1,a1,0x10,0x10
69c055d4:	2cc80004 	sltiu	t0,a2,4
69c055d8:	15000039 	bnez	t0,69c056c0 <small_memset>
69c055dc:	30880003 	andi	t0,a0,0x3
69c055e0:	11000004 	beqz	t0,69c055f4 <memset+0x34>
69c055e4:	2508fffc 	addiu	t0,t0,-4
69c055e8:	b8850000 	swr	a1,0(a0)
69c055ec:	00882023 	subu	a0,a0,t0
69c055f0:	00c83021 	addu	a2,a2,t0
69c055f4:	34c9003f 	ori	t1,a2,0x3f
69c055f8:	3929003f 	xori	t1,t1,0x3f
69c055fc:	11200015 	beqz	t1,69c05654 <memset_partial>
69c05600:	30c8003c 	andi	t0,a2,0x3c
69c05604:	01244821 	addu	t1,t1,a0
69c05608:	24840040 	addiu	a0,a0,64
69c0560c:	ac85ffc0 	sw	a1,-64(a0)
69c05610:	ac85ffc4 	sw	a1,-60(a0)
69c05614:	ac85ffc8 	sw	a1,-56(a0)
69c05618:	ac85ffcc 	sw	a1,-52(a0)
69c0561c:	ac85ffd0 	sw	a1,-48(a0)
69c05620:	ac85ffd4 	sw	a1,-44(a0)
69c05624:	ac85ffd8 	sw	a1,-40(a0)
69c05628:	ac85ffdc 	sw	a1,-36(a0)
69c0562c:	ac85ffe0 	sw	a1,-32(a0)
69c05630:	ac85ffe4 	sw	a1,-28(a0)
69c05634:	ac85ffe8 	sw	a1,-24(a0)
69c05638:	ac85ffec 	sw	a1,-20(a0)
69c0563c:	ac85fff0 	sw	a1,-16(a0)
69c05640:	ac85fff4 	sw	a1,-12(a0)
69c05644:	ac85fff8 	sw	a1,-8(a0)
69c05648:	ac85fffc 	sw	a1,-4(a0)
69c0564c:	1524ffee 	bne	t1,a0,69c05608 <memset+0x48>
69c05650:	00000000 	nop

69c05654 <memset_partial>:
69c05654:	3c0969c0 	lui	t1,0x69c0
69c05658:	252956a8 	addiu	t1,t1,22184
69c0565c:	01284823 	subu	t1,t1,t0
69c05660:	01200008 	jr	t1
69c05664:	00882021 	addu	a0,a0,t0
69c05668:	ac85ffc0 	sw	a1,-64(a0)
69c0566c:	ac85ffc4 	sw	a1,-60(a0)
69c05670:	ac85ffc8 	sw	a1,-56(a0)
69c05674:	ac85ffcc 	sw	a1,-52(a0)
69c05678:	ac85ffd0 	sw	a1,-48(a0)
69c0567c:	ac85ffd4 	sw	a1,-44(a0)
69c05680:	ac85ffd8 	sw	a1,-40(a0)
69c05684:	ac85ffdc 	sw	a1,-36(a0)
69c05688:	ac85ffe0 	sw	a1,-32(a0)
69c0568c:	ac85ffe4 	sw	a1,-28(a0)
69c05690:	ac85ffe8 	sw	a1,-24(a0)
69c05694:	ac85ffec 	sw	a1,-20(a0)
69c05698:	ac85fff0 	sw	a1,-16(a0)
69c0569c:	ac85fff4 	sw	a1,-12(a0)
69c056a0:	ac85fff8 	sw	a1,-8(a0)
69c056a4:	ac85fffc 	sw	a1,-4(a0)
69c056a8:	30c60003 	andi	a2,a2,0x3
69c056ac:	10c00002 	beqz	a2,69c056b8 <memset_partial+0x64>
69c056b0:	00862021 	addu	a0,a0,a2
69c056b4:	a885ffff 	swl	a1,-1(a0)
69c056b8:	03e00008 	jr	ra
69c056bc:	00003021 	move	a2,zero

69c056c0 <small_memset>:
69c056c0:	10c00004 	beqz	a2,69c056d4 <small_memset+0x14>
69c056c4:	00864821 	addu	t1,a0,a2
69c056c8:	24840001 	addiu	a0,a0,1
69c056cc:	1524fffe 	bne	t1,a0,69c056c8 <small_memset+0x8>
69c056d0:	a085ffff 	sb	a1,-1(a0)
69c056d4:	03e00008 	jr	ra
69c056d8:	00003021 	move	a2,zero
69c056dc:	00000000 	nop

69c056e0 <memcmp>:
69c056e0:	00001021 	move	v0,zero
69c056e4:	10c00008 	beqz	a2,69c05708 <memcmp+0x28>
69c056e8:	00000000 	nop
69c056ec:	90830000 	lbu	v1,0(a0)
69c056f0:	90a20000 	lbu	v0,0(a1)
69c056f4:	24c6ffff 	addiu	a2,a2,-1
69c056f8:	00621023 	subu	v0,v1,v0
69c056fc:	24840001 	addiu	a0,a0,1
69c05700:	1040fff8 	beqz	v0,69c056e4 <memcmp+0x4>
69c05704:	24a50001 	addiu	a1,a1,1
69c05708:	03e00008 	jr	ra
69c0570c:	00000000 	nop

69c05710 <bcmp>:
69c05710:	00001021 	move	v0,zero
69c05714:	10c00008 	beqz	a2,69c05738 <bcmp+0x28>
69c05718:	00000000 	nop
69c0571c:	90830000 	lbu	v1,0(a0)
69c05720:	90a20000 	lbu	v0,0(a1)
69c05724:	24c6ffff 	addiu	a2,a2,-1
69c05728:	00621023 	subu	v0,v1,v0
69c0572c:	24840001 	addiu	a0,a0,1
69c05730:	1040fff8 	beqz	v0,69c05714 <bcmp+0x4>
69c05734:	24a50001 	addiu	a1,a1,1
69c05738:	03e00008 	jr	ra
69c0573c:	00000000 	nop

69c05740 <strlen>:
69c05740:	80820000 	lb	v0,0(a0)
69c05744:	10000002 	b	69c05750 <strlen+0x10>
69c05748:	00801821 	move	v1,a0
69c0574c:	80620000 	lb	v0,0(v1)
69c05750:	5440fffe 	bnezl	v0,69c0574c <strlen+0xc>
69c05754:	24630001 	addiu	v1,v1,1
69c05758:	03e00008 	jr	ra
69c0575c:	00641023 	subu	v0,v1,a0

69c05760 <gui_create_font>:
69c05760:	3c030003 	lui	v1,0x3
69c05764:	3463002b 	ori	v1,v1,0x2b
69c05768:	0000000c 	syscall	# syscall 0x0003002b gui_create_font

69c0576c <gui_destroy_font>:
69c0576c:	3c030003 	lui	v1,0x3
69c05770:	3463002c 	ori	v1,v1,0x2c
69c05774:	0000000c 	syscall	# syscall 0x0003002c gui_destroy_font

69c05778 <gui_config_font_glyph_cache>:
69c05778:	3c030003 	lui	v1,0x3
69c0577c:	3463002d 	ori	v1,v1,0x2d
69c05780:	0000000c 	syscall	# syscall 0x0003002d gui_config_font_glyph_cache

69c05784 <gui_dc_set_default_fontface>:
69c05784:	3c030003 	lui	v1,0x3
69c05788:	34630058 	ori	v1,v1,0x58
69c0578c:	0000000c 	syscall	# syscall 0x00030058 gui_dc_set_default_fontface

69c05790 <set_config>:
69c05790:	3c030011 	lui	v1,0x11
69c05794:	34630001 	ori	v1,v1,0x1
69c05798:	0000000c 	syscall	# syscall 0x00110001 set_config
69c0579c:	00000000 	nop

69c057a0 <get_config>:
69c057a0:	3c030011 	lui	v1,0x11
69c057a4:	0000000c 	syscall	# syscall 0x00110000 get_config
69c057a8:	00000000 	nop

69c057ac <sync_config>:
69c057ac:	3c030011 	lui	v1,0x11
69c057b0:	34630006 	ori	v1,v1,0x6
69c057b4:	0000000c 	syscall	# syscall 0x00110006 sync_config
69c057b8:	00000000 	nop

69c057bc <nandflash_update>:
69c057bc:	3c030011 	lui	v1,0x11
69c057c0:	34630007 	ori	v1,v1,0x7
69c057c4:	0000000c 	syscall	# syscall 0x00110007 nandflash_update
69c057c8:	00000000 	nop

69c057cc <os_sched_lock>:
69c057cc:	3c030001 	lui	v1,0x1
69c057d0:	34630002 	ori	v1,v1,0x2
69c057d4:	0000000c 	syscall	# syscall 0x00010002 OSSchedLock

69c057d8 <os_sched_unlock>:
69c057d8:	3c030001 	lui	v1,0x1
69c057dc:	34630003 	ori	v1,v1,0x3
69c057e0:	0000000c 	syscall	# syscall 0x00010003 OSSchedUnlock

69c057e4 <printf>:
69c057e4:	3c030001 	lui	v1,0x1
69c057e8:	34630032 	ori	v1,v1,0x32
69c057ec:	0000000c 	syscall	# syscall 0x00010032 printf

69c057f0 <mdelay>:
69c057f0:	3c030001 	lui	v1,0x1
69c057f4:	34630035 	ori	v1,v1,0x35
69c057f8:	0000000c 	syscall	# syscall 0x00010035 mdelay

69c057fc <sys_mount>:
69c057fc:	3c030001 	lui	v1,0x1
69c05800:	34630041 	ori	v1,v1,0x41
69c05804:	0000000c 	syscall	# syscall 0x00010041 sys_mount

69c05808 <sys_mknod>:
69c05808:	3c030001 	lui	v1,0x1
69c0580c:	34630043 	ori	v1,v1,0x43
69c05810:	0000000c 	syscall	# syscall 0x00010043 sys_mknod

69c05814 <sys_open>:
69c05814:	3c030001 	lui	v1,0x1
69c05818:	34630044 	ori	v1,v1,0x44
69c0581c:	0000000c 	syscall	# syscall 0x00010044 sys_open

69c05820 <sys_close>:
69c05820:	3c030001 	lui	v1,0x1
69c05824:	34630045 	ori	v1,v1,0x45
69c05828:	0000000c 	syscall	# syscall 0x00010045 sys_close

69c0582c <sys_read>:
69c0582c:	3c030001 	lui	v1,0x1
69c05830:	34630046 	ori	v1,v1,0x46
69c05834:	0000000c 	syscall	# syscall 0x00010046 sys_read

69c05838 <sys_write>:
69c05838:	3c030001 	lui	v1,0x1
69c0583c:	34630047 	ori	v1,v1,0x47
69c05840:	0000000c 	syscall	# syscall 0x00010047 sys_write

69c05844 <sys_lseek>:
69c05844:	3c030001 	lui	v1,0x1
69c05848:	34630048 	ori	v1,v1,0x48
69c0584c:	0000000c 	syscall	# syscall 0x00010048 sys_lseek

69c05850 <sys_mkdir>:
69c05850:	3c030001 	lui	v1,0x1
69c05854:	3463004e 	ori	v1,v1,0x4e
69c05858:	0000000c 	syscall	# syscall 0x0001004e sys_mkdir

69c0585c <sys_fstat>:
69c0585c:	3c030001 	lui	v1,0x1
69c05860:	34630050 	ori	v1,v1,0x50
69c05864:	0000000c 	syscall	# syscall 0x00010050 sys_fstat

69c05868 <sys_fsync>:
69c05868:	3c030001 	lui	v1,0x1
69c0586c:	34630056 	ori	v1,v1,0x56
69c05870:	0000000c 	syscall	# syscall 0x00010056 sys_fsync

69c05874 <sys_ioctl>:
69c05874:	3c030001 	lui	v1,0x1
69c05878:	34630061 	ori	v1,v1,0x61
69c0587c:	0000000c 	syscall	# syscall 0x00010061 sys_ioctl

69c05880 <insmod>:
69c05880:	3c030001 	lui	v1,0x1
69c05884:	3463006a 	ori	v1,v1,0x6a
69c05888:	0000000c 	syscall	# syscall 0x0001006a insmod

69c0588c <rmmod>:
69c0588c:	3c030001 	lui	v1,0x1
69c05890:	3463006b 	ori	v1,v1,0x6b
69c05894:	0000000c 	syscall	# syscall 0x0001006b rmmod

69c05898 <dlopen>:
69c05898:	3c030001 	lui	v1,0x1
69c0589c:	3463006c 	ori	v1,v1,0x6c
69c058a0:	0000000c 	syscall	# syscall 0x0001006c dlopen

69c058a4 <dlclose>:
69c058a4:	3c030001 	lui	v1,0x1
69c058a8:	3463006d 	ori	v1,v1,0x6d
69c058ac:	0000000c 	syscall	# syscall 0x0001006d dlclose

69c058b0 <os_cpu_store_sr>:
69c058b0:	3c030002 	lui	v1,0x2
69c058b4:	34630001 	ori	v1,v1,0x1
69c058b8:	0000000c 	syscall	# syscall 0x00020001 os_cpu_store_sr

69c058bc <kmalloc>:
69c058bc:	3c030002 	lui	v1,0x2
69c058c0:	34630023 	ori	v1,v1,0x23
69c058c4:	0000000c 	syscall	# syscall 0x00020023 kmalloc

69c058c8 <kfree>:
69c058c8:	3c030002 	lui	v1,0x2
69c058cc:	34630024 	ori	v1,v1,0x24
69c058d0:	0000000c 	syscall	# syscall 0x00020024 kfree

69c058d4 <kernel_sym>:
69c058d4:	3c030002 	lui	v1,0x2
69c058d8:	3463003e 	ori	v1,v1,0x3e
69c058dc:	0000000c 	syscall	# syscall 0x0002003e kernel_sym

69c058e0 <os_cpu_save_sr>:
69c058e0:	3c030002 	lui	v1,0x2
69c058e4:	0000000c 	syscall	# syscall 0x00020000 os_cpu_save_sr

69c058e8 <mmm_ao_open>:
69c058e8:	3c030015 	lui	v1,0x15
69c058ec:	34630004 	ori	v1,v1,0x4
69c058f0:	0000000c 	syscall	# syscall 0x00150004 mmm_ao_open

69c058f4 <mmm_ao_close>:
69c058f4:	3c030015 	lui	v1,0x15
69c058f8:	34630007 	ori	v1,v1,0x7
69c058fc:	0000000c 	syscall	# syscall 0x00150007 mmm_ao_close

69c05900 <__func__.0>:
69c05900:	74697277 63616265 6f635f6b 6769666e     writeback_config
69c05910:	00000000                                ....

69c05914 <__func__.5>:
69c05914:	666e6f63 6c5f6769 735f6463 6f747568     config_lcd_shuto
69c05924:	00006666                                ff..

69c05928 <__func__.3>:
69c05928:	666e6f63 705f6769 68735f6d 666f7475     config_pm_shutof
69c05938:	00000066                                f...

69c0593c <__func__.4>:
69c0593c:	6273755f 7465675f 6e6f635f 7463656e     _usb_get_connect
69c0594c:	00000000                                ....

69c05950 <__func__.2>:
69c05950:	666e6f63 665f6769 706f5f62 00006e65     config_fb_open..

69c05960 <__func__.1>:
69c05960:	696d6468 6e6f6d5f 726f7469 7665645f     hdmi_monitor_dev
69c05970:	5f656369 6e65706f 00000000              ice_open....

69c0597c <__func__.0>:
69c0597c:	6e756f73 65645f64 65636976 65706f5f     sound_device_ope
69c0598c:	0000006e                                n...

69c05990 <s_clk_domain_running>:
69c05990:	00000000 0000000d                       ........

69c05998 <s_clk_domain_boot>:
69c05998:	00000000 00000014                       ........

69c059a0 <__func__.5>:
69c059a0:	6e756f6d 6c665f74 5f687361 6b736964     mount_flash_disk
69c059b0:	00000000                                ....

69c059b4 <__func__.7>:
69c059b4:	5f73695f 636f6c62 65645f6b 6f665f76     _is_block_dev_fo
69c059c4:	74616d72 00006465                       rmated..

69c059cc <__func__.2>:
69c059cc:	7465735f 6665645f 746c7561 6e6f665f     _set_default_fon
69c059dc:	00000074 00020000 00000010              t...........

69c059e8 <__func__.4>:
69c059e8:	6e6f635f 5f676966 5f67736d 00006263     _config_msg_cb..
69c059f8:	69c00f50 69c01324 69c012a0 69c011e4     P..i$..i...i...i
69c05a08:	69c00f50 69c01198 69c01170 69c01108     P..i...ip..i...i

69c05a18 <__func__.0>:
69c05a18:	6e69616d 00000000                       main....

69c05a20 <__func__.1>:
69c05a20:	696e695f 00000074 41465845 20202054     _init...EXFAT   
69c05a30:	00000000                                ....

69c05a34 <__FUNCTION__.0>:
69c05a34:	6f5f7366 6f665f73 74616d72 31746166     fs_os_formatfat1
69c05a44:	00000036 202c7325 202c6425 65736572     6...%s, %d, rese
69c05a54:	3a657672 202c7825 5f746166 657a6973     rve:%x, fat_size
69c05a64:	2c78253a 746f7420 253a6c61 00000a78     :%x, total:%x...

69c05a74 <__FUNCTION__.1>:
69c05a74:	6f5f7366 6f665f73 74616d72 33746166     fs_os_formatfat3
69c05a84:	00000032 7665642f 616c662f 00006873     2.../dev/flash..
69c05a94:	202c7325 202c6425 65676170 7a69735f     %s, %d, page_siz
69c05aa4:	64253a65 0000000a 202c7325 202c6425     e:%d....%s, %d, 
69c05ab4:	64253a6e 6166202c 69735f74 253a657a     n:%d, fat_size:%
69c05ac4:	72202c64 72657365 253a6576 00000a64     d, reserve:%d...
69c05ad4:	202c7325 202c6425 5f746166 657a6973     %s, %d, fat_size
69c05ae4:	2c64253a 73657220 65767265 0a64253a     :%d, reserve:%d.
69c05af4:	00000000 33544146 20202032 00000000     ....FAT32   ....
69c05b04:	65737361 66207472 656c6961 6e692064     assert failed in
69c05b14:	6c696620 73252065 20746120 656e696c      file %s at line
69c05b24:	0a642520 00000000 6d726f66 632e7461      %d.....format.c
69c05b34:	00000000 33746166 00000032 31746166     ....fat32...fat1
69c05b44:	00000036 61667865 00000074              6...exfat...

69c05b50 <__FUNCTION__.1>:
69c05b50:	636f7270 5f737365 72617473 00000074     process_start...

69c05b60 <__FUNCTION__.0>:
69c05b60:	74735f5f 00747261 52475055 5f454441     __start.UPGRADE_
69c05b70:	47414c46 00000000 6465656e 6e65675f     FLAG....need_gen
69c05b80:	696c705f 00007473 65776f70 5f6e6f72     _plist..poweron_
69c05b90:	62616e65 0000656c 65776f70 66666f72     enable..poweroff
69c05ba0:	616e655f 00656c62 494c4143 54415242     _enable.CALIBRAT
69c05bb0:	5f4e4f49 4e454857 4253555f 004e495f     ION_WHEN_USB_IN.
69c05bc0:	435f5054 42494c41 49544152 465f4e4f     TP_CALIBRATION_F
69c05bd0:	0047414c 52455355 4e4f465f 41565f54     LAG.USER_FONT_VA
69c05be0:	0044494c 554f5654 00000054 4f525245     LID.TVOUT...ERRO
69c05bf0:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
69c05c00:	252d6425 64252c73 2d73252c 69202d2d     %d-%s,%d,%s--- i
69c05c10:	6b6f766e 616e2065 6c66646e 5f687361     nvoke nandflash_
69c05c20:	61647075 29286574 69616620 2164656c     update() failed!
69c05c30:	0000000a 666e6f63 635f6769 69666e6f     ....config_confi
69c05c40:	00632e67 4f525245 72652852 3d6f6e72     g.c.ERROR(errno=
69c05c50:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
69c05c60:	2d73252c 69202d2d 6b6f766e 79732065     ,%s--- invoke sy
69c05c70:	635f636e 69666e6f 20292867 6c696166     nc_config() fail
69c05c80:	0a216465 00000000 7665642f 0062662f     ed!...../dev/fb.
69c05c90:	666e6f63 645f6769 65766972 632e7372     config_drivers.c
69c05ca0:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
69c05cb0:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
69c05cc0:	2d73252c 65202d2d 7265746e 64636c20     ,%s--- enter lcd
69c05cd0:	61747320 7962646e 69616620 2164656c      standby failed!
69c05ce0:	0000000a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
69c05cf0:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
69c05d00:	2d73252c 6f202d2d 206e6570 66207325     ,%s--- open %s f
69c05d10:	656c6961 000a2164 7665642f 006d702f     ailed!../dev/pm.
69c05d20:	7665642f 6f6d752f 6f74696e 00000072     /dev/umonitor...
69c05d30:	74737973 77206d65 206c6c69 65746e65     system will ente
69c05d40:	68732072 666f7475 000a0a66 4f525245     r shutoff...ERRO
69c05d50:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
69c05d60:	252d6425 64252c73 2d73252c 0a202d2d     %d-%s,%d,%s--- .
69c05d70:	746e6520 73207265 6f747568 66206666      enter shutoff f
69c05d80:	2e6c6961 20666920 73696874 69727020     ail. if this pri
69c05d90:	202c746e 73206d70 6f747568 65206666     nt, pm shutoff e
69c05da0:	0a0a7272 0000000a 4f525245 72652852     rr......ERROR(er
69c05db0:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
69c05dc0:	64252c73 2d73252c 45202d2d 726f7272     s,%d,%s--- Error
69c05dd0:	706f203a 70206e65 6564206d 65636976     : open pm device
69c05de0:	000a0a0a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
69c05df0:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
69c05e00:	2d73252c 45202d2d 726f7272 706f203a     ,%s--- Error: op
69c05e10:	75206e65 6f6d6273 6f74696e 65642072     en usbmonitor de
69c05e20:	65636976 000a0a0a 554f5654 49445f54     vice....TVOUT_DI
69c05e30:	414c5053 5f524559 004d554e 7665642f     SPLAYER_NUM./dev
69c05e40:	6d64682f 6f6d5f69 6f74696e 00000072     /hdmi_monitor...
69c05e50:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
69c05e60:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
69c05e70:	6f202d2d 206e6570 696d6468 6e6f6d20     -- open hdmi mon
69c05e80:	726f7469 76656420 20656369 0a727265     itor device err.
69c05e90:	00000a0a 7362696c 646e756f 006f732e     ....libsound.so.
69c05ea0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
69c05eb0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
69c05ec0:	0a202d2d 0000000a 4f525245 72652852     -- .....ERROR(er
69c05ed0:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
69c05ee0:	64252c73 2d73252c 73202d2d 756f735f     s,%d,%s--- s_sou
69c05ef0:	615f646e 61685f6f 656c646e 20736920     nd_ao_handle is 
69c05f00:	4c4c554e 00000a0a 7665642f 616c662f     NULL..../dev/fla
69c05f10:	00756873 64726163 006f6b2e 7665642f     shu.card.ko./dev
69c05f20:	7261632f 00000064 4f525245 72652852     /card...ERROR(er
69c05f30:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
69c05f40:	64252c73 2d73252c 73202d2d 725f7379     s,%d,%s--- sys_r
69c05f50:	20646165 6c696166 000a6465 666e6f63     ead failed..conf
69c05f60:	6d5f6769 2e6e6961 00000063 33746166     ig_main.c...fat3
69c05f70:	00000032 746e6d2f 7369642f 0000306b     2.../mnt/disk0..
69c05f80:	00746166 4f525245 72652852 3d6f6e72     fat.ERROR(errno=
69c05f90:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
69c05fa0:	2d73252c 6d202d2d 746e756f 20732520     ,%s--- mount %s 
69c05fb0:	25206f74 72652073 21726f72 79727420     to %s error! try
69c05fc0:	206f7420 6d726f66 69207461 000a2074      to format it ..
69c05fd0:	65737361 66207472 656c6961 6e692064     assert failed in
69c05fe0:	6c696620 73252065 20746120 656e696c      file %s at line
69c05ff0:	0a642520 00000000 4f525245 72652852      %d.....ERROR(er
69c06000:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
69c06010:	64252c73 2d73252c 73202d2d 6f5f7379     s,%d,%s--- sys_o
69c06020:	206e6570 66207325 656c6961 000a2e64     pen %s failed...
69c06030:	444e414e 45534142 00000000 4f525245     NANDBASE....ERRO
69c06040:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
69c06050:	252d6425 64252c73 2d73252c 63202d2d     %d-%s,%d,%s--- c
69c06060:	74616572 6f662065 6620746e 656c6961     reate font faile
69c06070:	000a2164 4f525245 72652852 3d6f6e72     d!..ERROR(errno=
69c06080:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
69c06090:	2d73252c 67202d2d 645f6975 65735f63     ,%s--- gui_dc_se
69c060a0:	65645f74 6c756166 6f665f74 6166746e     t_default_fontfa
69c060b0:	66206563 656c6961 00000a64 746e6d2f     ce failed.../mnt
69c060c0:	7369642f 612f616b 2f737070 666e6f63     /diska/apps/conf
69c060d0:	612e6769 00007070 746e6d2f 7369642f     ig.app../mnt/dis
69c060e0:	612f616b 2f737070 616e616d 2e726567     ka/apps/manager.
69c060f0:	00707061 746e6d2f 7369642f 612f616b     app./mnt/diska/a
69c06100:	2f737070 6e75616c 72656863 75616c2f     pps/launcher/lau
69c06110:	6568636e 70612e72 00000070 746e6d2f     ncher.app.../mnt
69c06120:	7369642f 612f616b 2f737070 5f67736d     /diska/apps/msg_
69c06130:	76726573 7070612e 00000000 4f525245     serv.app....ERRO
69c06140:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
69c06150:	252d6425 64252c73 2d73252c 0a202d2d     %d-%s,%d,%s--- .
69c06160:	00000000 746e6d2f 7369642f 612f616b     ..../mnt/diska/a
69c06170:	2f737070 6d696e61 66666f5f 696e612f     pps/anim_off/ani
69c06180:	666f5f6d 70612e66 00000070 746e6d2f     m_off.app.../mnt
69c06190:	7369642f 612f616b 2f737070 696c6163     /diska/apps/cali
69c061a0:	74617262 6c61632f 61726269 70612e74     brat/calibrat.ap
69c061b0:	00000070 746e6d2f 7369642f 612f616b     p.../mnt/diska/a
69c061c0:	2f737070 675f6c70 72656e65 5f6c702f     pps/pl_gener/pl_
69c061d0:	656e6567 70612e72 00000070 746e6d2f     gener.app.../mnt
69c061e0:	7369642f 6c2f616b 612f6269 696c7070     /diska/lib/appli
69c061f0:	6f732e62 00000000 4f525245 72652852     b.so....ERROR(er
69c06200:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
69c06210:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
69c06220:	6c707061 732e6269 7265206f 0a202172     applib.so err! .
69c06230:	0000000a 6b2e6d70 0000006f 6b2e6266     ....pm.ko...fb.k
69c06240:	0000006f 2e64636c 00006f6b 7665642f     o...lcd.ko../dev
69c06250:	64636c2f 00000000 6373696d 006f6b2e     /lcd....misc.ko.
69c06260:	7665642f 73696d2f 00000063 2e746666     /dev/misc...fft.
69c06270:	00006f6b 7665642f 7466662f 00000000     ko../dev/fft....
69c06280:	746e6168 6b2e6f72 0000006f 7665642f     hantro.ko.../dev
69c06290:	6e61682f 006f7274 5f797274 74736574     /hantro.try_test
69c062a0:	646f6d5f 62665f65 657a6973 00000000     _mode_fbsize....
69c062b0:	5f797274 74736574 646f6d5f 6c635f65     try_test_mode_cl
69c062c0:	0000006b 6f637061 6769666e 006f732e     k...apconfig.so.
69c062d0:	2e79656b 00006f6b 7665642f 79656b2f     key.ko../dev/key
69c062e0:	00000000 72616863 6b2e6567 0000006f     ....charge.ko...
69c062f0:	7665642f 6168632f 72656772 00000000     /dev/charger....
69c06300:	6b2e6d66 0000006f 7665642f 006d662f     fm.ko.../dev/fm.
69c06310:	2e637472 00006f6b 7665642f 6374722f     rtc.ko../dev/rtc
69c06320:	00000000 6e72656b 6f666e69 006f6b2e     ....kerninfo.ko.
69c06330:	7665642f 72656b2f 666e696e 0000006f     /dev/kerninfo...
69c06340:	756f7674 6f6b2e74 00000000 7665642f     tvout.ko..../dev
69c06350:	6f76742f 00007475 696d6468 746f6d5f     /tvout..hdmi_mot
69c06360:	006f6b2e 696d6468 006f6b2e 7665642f     .ko.hdmi.ko./dev
69c06370:	6d64682f 00000069 72616c61 6f6b2e6d     /hdmi...alarm.ko
69c06380:	00000000 7665642f 616c612f 00006d72     ..../dev/alarm..
69c06390:	5f646e73 2e676663 00006f6b 7665642f     snd_cfg.ko../dev
69c063a0:	646e732f 6766635f 00000000 72646e73     /snd_cfg....sndr
69c063b0:	6f6b2e76 00000000 63746177 676f6468     v.ko....watchdog
69c063c0:	006f6b2e 7665642f 756f732f 0000646e     .ko./dev/sound..
69c063d0:	7665642f 0064772f 6e6f6d75 726f7469     /dev/wd.umonitor
69c063e0:	006f6b2e 7665642f 6770752f 65646172     .ko./dev/upgrade
69c063f0:	00000000 7665642f 63736d2f 00000000     ..../dev/msc....
69c06400:	7665642f 70746d2f 006d7264 7665642f     /dev/mtpdrm./dev
69c06410:	6e75742f 006c656e 7665642f 6469762f     /tunnel./dev/vid
69c06420:	695f6f65 0000006e 7665642f 7073642f     eo_in.../dev/dsp
69c06430:	0065615f 7665642f 6364752f 00000000     _ae./dev/udc....
69c06440:	7665642f 6376752f 00000000 7665642f     /dev/uvc..../dev
69c06450:	7073642f 0064615f 7665642f 7264612f     /dsp_ad./dev/adr
69c06460:	0000006d 610a0a0a 72657466 736e6920     m......after ins
69c06470:	20646f6d 74756873 2c66666f 73657220     mod shutoff, res
69c06480:	3a746c75 2e2e6425 6e697270 68742074     ult:%d..print th
69c06490:	69207369 68732073 666f7475 61662066     is is shutoff fa
69c064a0:	64656c69 0a0a0a0a 00000000 65646976     iled........vide
69c064b0:	6e695f6f 006f6b2e 2e697567 00006f73     o_in.ko.gui.so..
69c064c0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
69c064d0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
69c064e0:	6f202d2d 206e6570 2e697567 65206f73     -- open gui.so e
69c064f0:	20217272 00000a0a 6e6f6320 656c6f73     rr! .... console
69c06500:	00000000 746e6d2f 7369642f 6c2f616b     ..../mnt/diska/l
69c06510:	632f6269 6f6d6d6f 2f69756e 6d6d6f63     ib/commonui/comm
69c06520:	69756e6f 006f732e 746e6d2f 7369642f     onui.so./mnt/dis
69c06530:	6c2f616b 662f6269 6f697375 6f732e6e     ka/lib/fusion.so
69c06540:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
69c06550:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
69c06560:	2d73252c 6f202d2d 206e6570 69737566     ,%s--- open fusi
69c06570:	732e6e6f 7265206f 0a202172 0000000a     on.so err! .....
69c06580:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
69c06590:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
69c065a0:	64202d2d 65706f6c 7567206e 6f732e69     -- dlopen gui.so
69c065b0:	69616620 2e64656c 0000000a 746e6d2f      failed...../mnt
69c065c0:	7369642f 612f616b 2f737070 6d696e61     /diska/apps/anim
69c065d0:	2f6e6f5f 6d696e61 2e6e6f5f 00707061     _on/anim_on.app.
69c065e0:	73696455 6c6f566b 00656d75 4f525245     UdiskVolume.ERRO
69c065f0:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
69c06600:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
69c06610:	206e6570 6d6d6f63 69756e6f 206f732e     pen commonui.so 
69c06620:	21727265 000a0a20 76616e6d 6f732e69     err! ...mnavi.so
69c06630:	00000000 4f525245 72652852 3d6f6e72     ....ERROR(errno=
69c06640:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
69c06650:	2d73252c 6f202d2d 206e6570 76616e6d     ,%s--- open mnav
69c06660:	6f732e69 72726520 0a0a2021 00000000     i.so err! ......
69c06670:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
69c06680:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
69c06690:	6f202d2d 206e6570 6f637061 6769666e     -- open apconfig
69c066a0:	206f732e 21727265 000a0a20 79616c70     .so err! ...play
69c066b0:	7473696c 006f732e 4f525245 72652852     list.so.ERROR(er
69c066c0:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
69c066d0:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
69c066e0:	79616c70 7473696c 206f732e 21727265     playlist.so err!
69c066f0:	000a0a20 746e6d2f 7369642f 6c2f616b      .../mnt/diska/l
69c06700:	732f6269 656c7974 006f732e 4f525245     ib/style.so.ERRO
69c06710:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
69c06720:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
69c06730:	206e6570 6c797473 6f732e65 72726520     pen style.so err
69c06740:	0a0a2021 00000000 69c06234 69c0623c     ! ......4b.i<b.i
69c06750:	69c06244 69c0626c 69c06280 69c062d0     Db.ilb.i.b.i.b.i
69c06760:	69c062e4 69c06300 69c06310 69c06324     .b.i.c.i.c.i$c.i
69c06770:	69c06340 69c06378 69c063ac 69c063b8     @c.ixc.i.c.i.c.i
69c06780:	6362696c 2e73665f 00006f73 6362696c     libc_fs.so..libc
69c06790:	2e73665f 6f206f73 206e6570 6f727265     _fs.so open erro
69c067a0:	00000a72 6f727265 25202172 64252c73     r...error! %s,%d
69c067b0:	b7dece3a b5d2d5a8 697028bd 253d3d64     :........(pid==%
69c067c0:	c4b52964 ccb3f8bd b9b9e1bd 000ae5cc     d)..............
69c067d0:	6f727265 25202172 64252c73 b3f8bd3a     error! %s,%d:...
69c067e0:	bdb4b4cc b0a7caa8 727265dc 253d6f6e     .........errno=%
69c067f0:	00000a64 6f727265 25202172 64252c73     d...error! %s,%d
69c06800:	b4d1d23a cfbdb5ef d6b3cdb5 b5d6b3a7     :...............
69c06810:	b4eed7c4 b3f8bdf3 0afdcacc               .............

Disassembly of section .fini:

69c06820 <_fini>:
69c06820:	27bdffe0 	addiu	sp,sp,-32
69c06824:	afbf0014 	sw	ra,20(sp)
69c06828:	0e70130a 	jal	69c04c28 <__do_global_dtors_aux>
69c0682c:	00000000 	nop
69c06830:	8fbf0014 	lw	ra,20(sp)
69c06834:	27bd0020 	addiu	sp,sp,32
69c06838:	03e00008 	jr	ra
69c0683c:	00000000 	nop
