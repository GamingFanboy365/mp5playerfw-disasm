# apps_fmengine.app
# sha256 2997c60b90008c345f14e5582cdaad9dd99f6eda5d5c9d0afd73d398942970e5
# architecture: mips:isa32r2, flags 0x00000012:
# EXEC_P, HAS_SYMS
# start address 0x68c01b34
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  68c00000  68c00000  00000080  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         000027e1  68c00020  68c00020  000000a0  2**5
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  68c02804  68c02804  00002884  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        00000008  68c03000  68c03000  000028a4  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  68c03008  68c03008  000028ac  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         00000004  68c03014  68c03014  000028b8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .bss          000000cc  68c03018  68c03018  000028bc  2**2
#                   ALLOC
#   7 .reginfo      00000018  00000000  00000000  000028bc  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   8 .pdr          00000860  00000000  00000000  000028d4  2**2
#                   CONTENTS, READONLY
#   9 .mdebug.abi32 00000000  00000000  00000000  00003134  2**0
#                   CONTENTS, READONLY
#  10 .debug_abbrev 0000065f  00000000  00000000  00003134  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  11 .debug_info   0000222a  00000000  00000000  00003793  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  12 .debug_line   00000a4c  00000000  00000000  000059bd  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  13 .debug_frame  00000268  00000000  00000000  0000640c  2**2
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  14 .debug_pubnames 000001b2  00000000  00000000  00006674  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  15 .debug_aranges 00000170  00000000  00000000  00006828  2**3
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  16 .debug_ranges 00000110  00000000  00000000  00006998  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  17 .debug_str    00001af0  00000000  00000000  00006aa8  2**0
#                   CONTENTS, READONLY, DEBUGGING, OCTETS
#  18 .comment      000000d7  00000000  00000000  00008598  2**0
#                   CONTENTS, READONLY



Disassembly of section .init:

68c00000 <_init>:
68c00000:	27bdffe0 	addiu	sp,sp,-32
68c00004:	afbf0014 	sw	ra,20(sp)
68c00008:	0e30074e 	jal	68c01d38 <__do_global_ctors_aux>
68c0000c:	00000000 	nop
68c00010:	8fbf0014 	lw	ra,20(sp)
68c00014:	27bd0020 	addiu	sp,sp,32
68c00018:	03e00008 	jr	ra
68c0001c:	00000000 	nop

Disassembly of section .text:

68c00020 <_invalid_station_proc>:
68c00020:	03e00008 	jr	ra
68c00024:	24020001 	li	v0,1

68c00028 <_valid_station_proc>:
68c00028:	03e00008 	jr	ra
68c0002c:	24020001 	li	v0,1

68c00030 <_station_set_play>:
68c00030:	27bdffe8 	addiu	sp,sp,-24
68c00034:	afbf0010 	sw	ra,16(sp)
68c00038:	3c0268c0 	lui	v0,0x68c0
68c0003c:	8c443014 	lw	a0,12308(v0)
68c00040:	24050034 	li	a1,52
68c00044:	0e30079e 	jal	68c01e78 <ioctl>
68c00048:	00003021 	move	a2,zero
68c0004c:	3c0468c0 	lui	a0,0x68c0
68c00050:	8fbf0010 	lw	ra,16(sp)
68c00054:	24020001 	li	v0,1
68c00058:	248330ac 	addiu	v1,a0,12460
68c0005c:	27bd0018 	addiu	sp,sp,24
68c00060:	ac620004 	sw	v0,4(v1)
68c00064:	03e00008 	jr	ra
68c00068:	ac8230ac 	sw	v0,12460(a0)

68c0006c <fm_engine_close>:
68c0006c:	27bdf7c0 	addiu	sp,sp,-2112
68c00070:	3c0468c0 	lui	a0,0x68c0
68c00074:	24030fb6 	li	v1,4022
68c00078:	248422e8 	addiu	a0,a0,8936
68c0007c:	00003821 	move	a3,zero
68c00080:	27a50018 	addiu	a1,sp,24
68c00084:	27a60420 	addiu	a2,sp,1056
68c00088:	afb40838 	sw	s4,2104(sp)
68c0008c:	afb30834 	sw	s3,2100(sp)
68c00090:	afb20830 	sw	s2,2096(sp)
68c00094:	afb1082c 	sw	s1,2092(sp)
68c00098:	afa30018 	sw	v1,24(sp)
68c0009c:	afbf083c 	sw	ra,2108(sp)
68c000a0:	0e300659 	jal	68c01964 <send_sync_msg>
68c000a4:	afb00828 	sw	s0,2088(sp)
68c000a8:	00401821 	move	v1,v0
68c000ac:	24020001 	li	v0,1
68c000b0:	3c1168c0 	lui	s1,0x68c0
68c000b4:	3c1368c0 	lui	s3,0x68c0
68c000b8:	3c1468c0 	lui	s4,0x68c0
68c000bc:	1062002c 	beq	v1,v0,68c00170 <fm_engine_close+0x104>
68c000c0:	2412ffff 	li	s2,-1
68c000c4:	0e300774 	jal	68c01dd0 <__errno>
68c000c8:	00000000 	nop
68c000cc:	0e30076b 	jal	68c01dac <getpid>
68c000d0:	00408021 	move	s0,v0
68c000d4:	8e050000 	lw	a1,0(s0)
68c000d8:	3c0668c0 	lui	a2,0x68c0
68c000dc:	3c0768c0 	lui	a3,0x68c0
68c000e0:	3c0968c0 	lui	t1,0x68c0
68c000e4:	24c42308 	addiu	a0,a2,8968
68c000e8:	240a006c 	li	t2,108
68c000ec:	2528223c 	addiu	t0,t1,8764
68c000f0:	24e72348 	addiu	a3,a3,9032
68c000f4:	00403021 	move	a2,v0
68c000f8:	afaa0010 	sw	t2,16(sp)
68c000fc:	0e300879 	jal	68c021e4 <printf>
68c00100:	afa80014 	sw	t0,20(sp)
68c00104:	8e24301c 	lw	a0,12316(s1)
68c00108:	3c0c4d41 	lui	t4,0x4d41
68c0010c:	24060003 	li	a2,3
68c00110:	0e300889 	jal	68c02224 <mmm_ai_cmd>
68c00114:	35854924 	ori	a1,t4,0x4924
68c00118:	8e6b3014 	lw	t3,12308(s3)
68c0011c:	11720004 	beq	t3,s2,68c00130 <fm_engine_close+0xc4>
68c00120:	01602021 	move	a0,t3
68c00124:	0e30079b 	jal	68c01e6c <close>
68c00128:	00000000 	nop
68c0012c:	ae723014 	sw	s2,12308(s3)
68c00130:	8e2d301c 	lw	t5,12316(s1)
68c00134:	15a00020 	bnez	t5,68c001b8 <fm_engine_close+0x14c>
68c00138:	01a02021 	move	a0,t5
68c0013c:	8e8e3020 	lw	t6,12320(s4)
68c00140:	15c00010 	bnez	t6,68c00184 <fm_engine_close+0x118>
68c00144:	01c02021 	move	a0,t6
68c00148:	0e30063b 	jal	68c018ec <sys_forbid_auto_standby>
68c0014c:	00002021 	move	a0,zero
68c00150:	8fbf083c 	lw	ra,2108(sp)
68c00154:	8fb40838 	lw	s4,2104(sp)
68c00158:	8fb30834 	lw	s3,2100(sp)
68c0015c:	8fb20830 	lw	s2,2096(sp)
68c00160:	8fb1082c 	lw	s1,2092(sp)
68c00164:	8fb00828 	lw	s0,2088(sp)
68c00168:	03e00008 	jr	ra
68c0016c:	27bd0840 	addiu	sp,sp,2112
68c00170:	8fa50420 	lw	a1,1056(sp)
68c00174:	14a3ffd3 	bne	a1,v1,68c000c4 <fm_engine_close+0x58>
68c00178:	00000000 	nop
68c0017c:	1000ffe2 	b	68c00108 <fm_engine_close+0x9c>
68c00180:	8e24301c 	lw	a0,12316(s1)
68c00184:	0e30087f 	jal	68c021fc <dlclose>
68c00188:	00000000 	nop
68c0018c:	00002021 	move	a0,zero
68c00190:	0e30063b 	jal	68c018ec <sys_forbid_auto_standby>
68c00194:	ae803020 	sw	zero,12320(s4)
68c00198:	8fbf083c 	lw	ra,2108(sp)
68c0019c:	8fb40838 	lw	s4,2104(sp)
68c001a0:	8fb30834 	lw	s3,2100(sp)
68c001a4:	8fb20830 	lw	s2,2096(sp)
68c001a8:	8fb1082c 	lw	s1,2092(sp)
68c001ac:	8fb00828 	lw	s0,2088(sp)
68c001b0:	03e00008 	jr	ra
68c001b4:	27bd0840 	addiu	sp,sp,2112
68c001b8:	0e30088c 	jal	68c02230 <mmm_ai_close>
68c001bc:	00000000 	nop
68c001c0:	1000ffde 	b	68c0013c <fm_engine_close+0xd0>
68c001c4:	ae20301c 	sw	zero,12316(s1)

68c001c8 <_scene_tmp_timer>:
68c001c8:	24030001 	li	v1,1
68c001cc:	3c0268c0 	lui	v0,0x68c0
68c001d0:	03e00008 	jr	ra
68c001d4:	ac433024 	sw	v1,12324(v0)

68c001d8 <_auto_seek_over_mode1>:
68c001d8:	27bdffe0 	addiu	sp,sp,-32
68c001dc:	afb00010 	sw	s0,16(sp)
68c001e0:	3c1068c0 	lui	s0,0x68c0
68c001e4:	afb10014 	sw	s1,20(sp)
68c001e8:	afbf0018 	sw	ra,24(sp)
68c001ec:	26113088 	addiu	s1,s0,12424
68c001f0:	0e300647 	jal	68c0191c <stop_timer>
68c001f4:	8e240010 	lw	a0,16(s1)
68c001f8:	14400006 	bnez	v0,68c00214 <_auto_seek_over_mode1+0x3c>
68c001fc:	24047530 	li	a0,30000
68c00200:	8fbf0018 	lw	ra,24(sp)
68c00204:	8fb10014 	lw	s1,20(sp)
68c00208:	8fb00010 	lw	s0,16(sp)
68c0020c:	03e00008 	jr	ra
68c00210:	27bd0020 	addiu	sp,sp,32
68c00214:	0e300798 	jal	68c01e60 <usleep>
68c00218:	00000000 	nop
68c0021c:	3c0368c0 	lui	v1,0x68c0
68c00220:	8c623028 	lw	v0,12328(v1)
68c00224:	24663028 	addiu	a2,v1,12328
68c00228:	14400013 	bnez	v0,68c00278 <_auto_seek_over_mode1+0xa0>
68c0022c:	24050031 	li	a1,49
68c00230:	3c0568c0 	lui	a1,0x68c0
68c00234:	8e063088 	lw	a2,12424(s0)
68c00238:	8ca43014 	lw	a0,12308(a1)
68c0023c:	24050031 	li	a1,49
68c00240:	0e30079e 	jal	68c01e78 <ioctl>
68c00244:	00000000 	nop
68c00248:	3c0468c0 	lui	a0,0x68c0
68c0024c:	0440000e 	bltz	v0,68c00288 <_auto_seek_over_mode1+0xb0>
68c00250:	24842358 	addiu	a0,a0,9048
68c00254:	0e30000c 	jal	68c00030 <_station_set_play>
68c00258:	00000000 	nop
68c0025c:	24060001 	li	a2,1
68c00260:	ae260018 	sw	a2,24(s1)
68c00264:	8fbf0018 	lw	ra,24(sp)
68c00268:	8fb10014 	lw	s1,20(sp)
68c0026c:	8fb00010 	lw	s0,16(sp)
68c00270:	03e00008 	jr	ra
68c00274:	27bd0020 	addiu	sp,sp,32
68c00278:	3c0768c0 	lui	a3,0x68c0
68c0027c:	8ce43014 	lw	a0,12308(a3)
68c00280:	1000ffef 	b	68c00240 <_auto_seek_over_mode1+0x68>
68c00284:	8cc60004 	lw	a2,4(a2)
68c00288:	0e300879 	jal	68c021e4 <printf>
68c0028c:	00000000 	nop
68c00290:	0e30000c 	jal	68c00030 <_station_set_play>
68c00294:	00000000 	nop
68c00298:	24060001 	li	a2,1
68c0029c:	1000fff1 	b	68c00264 <_auto_seek_over_mode1+0x8c>
68c002a0:	ae260018 	sw	a2,24(s1)

68c002a4 <_once_seek_timer_mode1>:
68c002a4:	27bdffc0 	addiu	sp,sp,-64
68c002a8:	3c0368c0 	lui	v1,0x68c0
68c002ac:	afb00028 	sw	s0,40(sp)
68c002b0:	afbf0038 	sw	ra,56(sp)
68c002b4:	afb30034 	sw	s3,52(sp)
68c002b8:	afb20030 	sw	s2,48(sp)
68c002bc:	afb1002c 	sw	s1,44(sp)
68c002c0:	24703088 	addiu	s0,v1,12424
68c002c4:	8e020018 	lw	v0,24(s0)
68c002c8:	24050001 	li	a1,1
68c002cc:	10450044 	beq	v0,a1,68c003e0 <_once_seek_timer_mode1+0x13c>
68c002d0:	00000000 	nop
68c002d4:	8e040020 	lw	a0,32(s0)
68c002d8:	8e070004 	lw	a3,4(s0)
68c002dc:	00e4302b 	sltu	a2,a3,a0
68c002e0:	14c00004 	bnez	a2,68c002f4 <_once_seek_timer_mode1+0x50>
68c002e4:	8c683088 	lw	t0,12424(v1)
68c002e8:	0088182b 	sltu	v1,a0,t0
68c002ec:	1060000a 	beqz	v1,68c00318 <_once_seek_timer_mode1+0x74>
68c002f0:	3c1268c0 	lui	s2,0x68c0
68c002f4:	0e300076 	jal	68c001d8 <_auto_seek_over_mode1>
68c002f8:	00000000 	nop
68c002fc:	8fbf0038 	lw	ra,56(sp)
68c00300:	8fb30034 	lw	s3,52(sp)
68c00304:	8fb20030 	lw	s2,48(sp)
68c00308:	8fb1002c 	lw	s1,44(sp)
68c0030c:	8fb00028 	lw	s0,40(sp)
68c00310:	03e00008 	jr	ra
68c00314:	27bd0040 	addiu	sp,sp,64
68c00318:	8e4a3028 	lw	t2,12328(s2)
68c0031c:	2d490014 	sltiu	t1,t2,20
68c00320:	1120fff4 	beqz	t1,68c002f4 <_once_seek_timer_mode1+0x50>
68c00324:	00000000 	nop
68c00328:	8e0b001c 	lw	t3,28(s0)
68c0032c:	11650032 	beq	t3,a1,68c003f8 <_once_seek_timer_mode1+0x154>
68c00330:	3c1168c0 	lui	s1,0x68c0
68c00334:	8e243014 	lw	a0,12308(s1)
68c00338:	24050002 	li	a1,2
68c0033c:	0e30079e 	jal	68c01e78 <ioctl>
68c00340:	27a60010 	addiu	a2,sp,16
68c00344:	5440ffed 	bnezl	v0,68c002fc <_once_seek_timer_mode1+0x58>
68c00348:	ae00001c 	sw	zero,28(s0)
68c0034c:	8fa50010 	lw	a1,16(sp)
68c00350:	8fbf0014 	lw	ra,20(sp)
68c00354:	8fb90018 	lw	t9,24(sp)
68c00358:	8fa40020 	lw	a0,32(sp)
68c0035c:	26513028 	addiu	s1,s2,12328
68c00360:	24130001 	li	s3,1
68c00364:	ae3f005c 	sw	ra,92(s1)
68c00368:	ae390058 	sw	t9,88(s1)
68c0036c:	1093001a 	beq	a0,s3,68c003d8 <_once_seek_timer_mode1+0x134>
68c00370:	ae250054 	sw	a1,84(s1)
68c00374:	1080003a 	beqz	a0,68c00460 <_once_seek_timer_mode1+0x1bc>
68c00378:	00000000 	nop
68c0037c:	24120002 	li	s2,2
68c00380:	10920044 	beq	a0,s2,68c00494 <_once_seek_timer_mode1+0x1f0>
68c00384:	24020003 	li	v0,3
68c00388:	1482ffdd 	bne	a0,v0,68c00300 <_once_seek_timer_mode1+0x5c>
68c0038c:	8fbf0038 	lw	ra,56(sp)
68c00390:	8e19000c 	lw	t9,12(s0)
68c00394:	2738ffff 	addiu	t8,t9,-1
68c00398:	2f110002 	sltiu	s1,t8,2
68c0039c:	1220ffd5 	beqz	s1,68c002f4 <_once_seek_timer_mode1+0x50>
68c003a0:	00000000 	nop
68c003a4:	0e300647 	jal	68c0191c <stop_timer>
68c003a8:	8e040010 	lw	a0,16(s0)
68c003ac:	1040ffd4 	beqz	v0,68c00300 <_once_seek_timer_mode1+0x5c>
68c003b0:	8fbf0038 	lw	ra,56(sp)
68c003b4:	0e30000c 	jal	68c00030 <_station_set_play>
68c003b8:	ae130018 	sw	s3,24(s0)
68c003bc:	8fbf0038 	lw	ra,56(sp)
68c003c0:	8fb30034 	lw	s3,52(sp)
68c003c4:	8fb20030 	lw	s2,48(sp)
68c003c8:	8fb1002c 	lw	s1,44(sp)
68c003cc:	8fb00028 	lw	s0,40(sp)
68c003d0:	03e00008 	jr	ra
68c003d4:	27bd0040 	addiu	sp,sp,64
68c003d8:	1000ffc8 	b	68c002fc <_once_seek_timer_mode1+0x58>
68c003dc:	ae00001c 	sw	zero,28(s0)
68c003e0:	0e300647 	jal	68c0191c <stop_timer>
68c003e4:	8e040010 	lw	a0,16(s0)
68c003e8:	0e30000c 	jal	68c00030 <_station_set_play>
68c003ec:	00000000 	nop
68c003f0:	1000fff3 	b	68c003c0 <_once_seek_timer_mode1+0x11c>
68c003f4:	8fbf0038 	lw	ra,56(sp)
68c003f8:	3c0c68c0 	lui	t4,0x68c0
68c003fc:	8d8530c8 	lw	a1,12488(t4)
68c00400:	54a0000f 	bnezl	a1,68c00440 <_once_seek_timer_mode1+0x19c>
68c00404:	8e0e000c 	lw	t6,12(s0)
68c00408:	3c0368c0 	lui	v1,0x68c0
68c0040c:	ac6430d8 	sw	a0,12504(v1)
68c00410:	3c1168c0 	lui	s1,0x68c0
68c00414:	247330d8 	addiu	s3,v1,12504
68c00418:	24180001 	li	t8,1
68c0041c:	8e243014 	lw	a0,12308(s1)
68c00420:	02603021 	move	a2,s3
68c00424:	24050037 	li	a1,55
68c00428:	0e30079e 	jal	68c01e78 <ioctl>
68c0042c:	ae780004 	sw	t8,4(s3)
68c00430:	1440ffb3 	bnez	v0,68c00300 <_once_seek_timer_mode1+0x5c>
68c00434:	8fbf0038 	lw	ra,56(sp)
68c00438:	1000ffbf 	b	68c00338 <_once_seek_timer_mode1+0x94>
68c0043c:	8e243014 	lw	a0,12308(s1)
68c00440:	240d0002 	li	t5,2
68c00444:	51cd0016 	beql	t6,t5,68c004a0 <_once_seek_timer_mode1+0x1fc>
68c00448:	8e0f0008 	lw	t7,8(s0)
68c0044c:	8e110008 	lw	s1,8(s0)
68c00450:	3c0368c0 	lui	v1,0x68c0
68c00454:	00911021 	addu	v0,a0,s1
68c00458:	1000ffed 	b	68c00410 <_once_seek_timer_mode1+0x16c>
68c0045c:	ac6230d8 	sw	v0,12504(v1)
68c00460:	0e30000c 	jal	68c00030 <_station_set_play>
68c00464:	00000000 	nop
68c00468:	0e300647 	jal	68c0191c <stop_timer>
68c0046c:	8e040010 	lw	a0,16(s0)
68c00470:	1040ffa3 	beqz	v0,68c00300 <_once_seek_timer_mode1+0x5c>
68c00474:	8fbf0038 	lw	ra,56(sp)
68c00478:	8e07000c 	lw	a3,12(s0)
68c0047c:	24e6ffff 	addiu	a2,a3,-1
68c00480:	2cc40002 	sltiu	a0,a2,2
68c00484:	5080000a 	beqzl	a0,68c004b0 <_once_seek_timer_mode1+0x20c>
68c00488:	8e040014 	lw	a0,20(s0)
68c0048c:	1000ff9c 	b	68c00300 <_once_seek_timer_mode1+0x5c>
68c00490:	ae130018 	sw	s3,24(s0)
68c00494:	ae13001c 	sw	s3,28(s0)
68c00498:	1000ff98 	b	68c002fc <_once_seek_timer_mode1+0x58>
68c0049c:	ae050020 	sw	a1,32(s0)
68c004a0:	3c0368c0 	lui	v1,0x68c0
68c004a4:	008f1023 	subu	v0,a0,t7
68c004a8:	1000ffd9 	b	68c00410 <_once_seek_timer_mode1+0x16c>
68c004ac:	ac6230d8 	sw	v0,12504(v1)
68c004b0:	2403ffff 	li	v1,-1
68c004b4:	1083000e 	beq	a0,v1,68c004f0 <_once_seek_timer_mode1+0x24c>
68c004b8:	3c0b68c0 	lui	t3,0x68c0
68c004bc:	0e30064a 	jal	68c01928 <restart_timer>
68c004c0:	ad603024 	sw	zero,12324(t3)
68c004c4:	8e4f3028 	lw	t7,12328(s2)
68c004c8:	8fa50010 	lw	a1,16(sp)
68c004cc:	000f9880 	sll	s3,t7,0x2
68c004d0:	02717021 	addu	t6,s3,s1
68c004d4:	25ed0001 	addiu	t5,t7,1
68c004d8:	240c0001 	li	t4,1
68c004dc:	adc50004 	sw	a1,4(t6)
68c004e0:	ae4d3028 	sw	t5,12328(s2)
68c004e4:	ae0c001c 	sw	t4,28(s0)
68c004e8:	1000ff84 	b	68c002fc <_once_seek_timer_mode1+0x58>
68c004ec:	ae050020 	sw	a1,32(s0)
68c004f0:	3c0a68c0 	lui	t2,0x68c0
68c004f4:	3c0968c0 	lui	t1,0x68c0
68c004f8:	3c0868c0 	lui	t0,0x68c0
68c004fc:	254501c8 	addiu	a1,t2,456
68c00500:	25263098 	addiu	a2,t1,12440
68c00504:	240403e8 	li	a0,1000
68c00508:	0e300644 	jal	68c01910 <set_single_shot_timer>
68c0050c:	ad003024 	sw	zero,12324(t0)
68c00510:	1000ffec 	b	68c004c4 <_once_seek_timer_mode1+0x220>
68c00514:	ae020014 	sw	v0,20(s0)

68c00518 <_once_seek_timer_mode0>:
68c00518:	27bdffd8 	addiu	sp,sp,-40
68c0051c:	afb20018 	sw	s2,24(sp)
68c00520:	3c1268c0 	lui	s2,0x68c0
68c00524:	afb00010 	sw	s0,16(sp)
68c00528:	afbf0020 	sw	ra,32(sp)
68c0052c:	afb3001c 	sw	s3,28(sp)
68c00530:	afb10014 	sw	s1,20(sp)
68c00534:	26503088 	addiu	s0,s2,12424
68c00538:	8e07000c 	lw	a3,12(s0)
68c0053c:	38e50003 	xori	a1,a3,0x3
68c00540:	38e60001 	xori	a2,a3,0x1
68c00544:	2cc40001 	sltiu	a0,a2,1
68c00548:	2ca30001 	sltiu	v1,a1,1
68c0054c:	00831025 	or	v0,a0,v1
68c00550:	50400019 	beqzl	v0,68c005b8 <_once_seek_timer_mode0+0xa0>
68c00554:	8e0a0020 	lw	t2,32(s0)
68c00558:	8e080020 	lw	t0,32(s0)
68c0055c:	8e090008 	lw	t1,8(s0)
68c00560:	01091021 	addu	v0,t0,t1
68c00564:	ae020020 	sw	v0,32(s0)
68c00568:	8e060020 	lw	a2,32(s0)
68c0056c:	8e0d0004 	lw	t5,4(s0)
68c00570:	01a6602b 	sltu	t4,t5,a2
68c00574:	15800005 	bnez	t4,68c0058c <_once_seek_timer_mode0+0x74>
68c00578:	02008821 	move	s1,s0
68c0057c:	8e4f3088 	lw	t7,12424(s2)
68c00580:	00cf702b 	sltu	t6,a2,t7
68c00584:	11c0000f 	beqz	t6,68c005c4 <_once_seek_timer_mode0+0xac>
68c00588:	3c1368c0 	lui	s3,0x68c0
68c0058c:	0e300647 	jal	68c0191c <stop_timer>
68c00590:	8e040010 	lw	a0,16(s0)
68c00594:	14400027 	bnez	v0,68c00634 <_once_seek_timer_mode0+0x11c>
68c00598:	00000000 	nop
68c0059c:	8fbf0020 	lw	ra,32(sp)
68c005a0:	8fb3001c 	lw	s3,28(sp)
68c005a4:	8fb20018 	lw	s2,24(sp)
68c005a8:	8fb10014 	lw	s1,20(sp)
68c005ac:	8fb00010 	lw	s0,16(sp)
68c005b0:	03e00008 	jr	ra
68c005b4:	27bd0028 	addiu	sp,sp,40
68c005b8:	8e0b0008 	lw	t3,8(s0)
68c005bc:	1000ffe9 	b	68c00564 <_once_seek_timer_mode0+0x4c>
68c005c0:	014b1023 	subu	v0,t2,t3
68c005c4:	8e793028 	lw	t9,12328(s3)
68c005c8:	2f380014 	sltiu	t8,t9,20
68c005cc:	1300ffef 	beqz	t8,68c0058c <_once_seek_timer_mode0+0x74>
68c005d0:	3c0568c0 	lui	a1,0x68c0
68c005d4:	8ca43014 	lw	a0,12308(a1)
68c005d8:	0e30079e 	jal	68c01e78 <ioctl>
68c005dc:	24050031 	li	a1,49
68c005e0:	1440ffef 	bnez	v0,68c005a0 <_once_seek_timer_mode0+0x88>
68c005e4:	8fbf0020 	lw	ra,32(sp)
68c005e8:	8e06000c 	lw	a2,12(s0)
68c005ec:	24040003 	li	a0,3
68c005f0:	10c4002a 	beq	a2,a0,68c0069c <_once_seek_timer_mode0+0x184>
68c005f4:	8e693028 	lw	t1,12328(s3)
68c005f8:	0e300647 	jal	68c0191c <stop_timer>
68c005fc:	8e040010 	lw	a0,16(s0)
68c00600:	1040ffe7 	beqz	v0,68c005a0 <_once_seek_timer_mode0+0x88>
68c00604:	8fbf0020 	lw	ra,32(sp)
68c00608:	0e30000c 	jal	68c00030 <_station_set_play>
68c0060c:	00000000 	nop
68c00610:	24190001 	li	t9,1
68c00614:	ae190018 	sw	t9,24(s0)
68c00618:	8fbf0020 	lw	ra,32(sp)
68c0061c:	8fb3001c 	lw	s3,28(sp)
68c00620:	8fb20018 	lw	s2,24(sp)
68c00624:	8fb10014 	lw	s1,20(sp)
68c00628:	8fb00010 	lw	s0,16(sp)
68c0062c:	03e00008 	jr	ra
68c00630:	27bd0028 	addiu	sp,sp,40
68c00634:	0e300798 	jal	68c01e60 <usleep>
68c00638:	24047530 	li	a0,30000
68c0063c:	3c0468c0 	lui	a0,0x68c0
68c00640:	8c913028 	lw	s1,12328(a0)
68c00644:	12200004 	beqz	s1,68c00658 <_once_seek_timer_mode0+0x140>
68c00648:	24130003 	li	s3,3
68c0064c:	8e1f000c 	lw	ra,12(s0)
68c00650:	53f3000b 	beql	ra,s3,68c00680 <_once_seek_timer_mode0+0x168>
68c00654:	24923028 	addiu	s2,a0,12328
68c00658:	3c0368c0 	lui	v1,0x68c0
68c0065c:	8c643014 	lw	a0,12308(v1)
68c00660:	8e463088 	lw	a2,12424(s2)
68c00664:	0e30079e 	jal	68c01e78 <ioctl>
68c00668:	24050031 	li	a1,49
68c0066c:	0e30000c 	jal	68c00030 <_station_set_play>
68c00670:	00000000 	nop
68c00674:	24190001 	li	t9,1
68c00678:	1000ffe7 	b	68c00618 <_once_seek_timer_mode0+0x100>
68c0067c:	ae190018 	sw	t9,24(s0)
68c00680:	3c0268c0 	lui	v0,0x68c0
68c00684:	8c443014 	lw	a0,12308(v0)
68c00688:	8e460004 	lw	a2,4(s2)
68c0068c:	0e30079e 	jal	68c01e78 <ioctl>
68c00690:	24050031 	li	a1,49
68c00694:	1000fff5 	b	68c0066c <_once_seek_timer_mode0+0x154>
68c00698:	00000000 	nop
68c0069c:	8e080020 	lw	t0,32(s0)
68c006a0:	00095080 	sll	t2,t1,0x2
68c006a4:	266b3028 	addiu	t3,s3,12328
68c006a8:	014b3821 	addu	a3,t2,t3
68c006ac:	25300001 	addiu	s0,t1,1
68c006b0:	ace80004 	sw	t0,4(a3)
68c006b4:	0e30000c 	jal	68c00030 <_station_set_play>
68c006b8:	ae703028 	sw	s0,12328(s3)
68c006bc:	0e300647 	jal	68c0191c <stop_timer>
68c006c0:	8e240010 	lw	a0,16(s1)
68c006c4:	1040ffb6 	beqz	v0,68c005a0 <_once_seek_timer_mode0+0x88>
68c006c8:	8fbf0020 	lw	ra,32(sp)
68c006cc:	8e240014 	lw	a0,20(s1)
68c006d0:	240cffff 	li	t4,-1
68c006d4:	108c0009 	beq	a0,t4,68c006fc <_once_seek_timer_mode0+0x1e4>
68c006d8:	3c1868c0 	lui	t8,0x68c0
68c006dc:	8fbf0020 	lw	ra,32(sp)
68c006e0:	8fb3001c 	lw	s3,28(sp)
68c006e4:	8fb20018 	lw	s2,24(sp)
68c006e8:	8fb10014 	lw	s1,20(sp)
68c006ec:	8fb00010 	lw	s0,16(sp)
68c006f0:	27bd0028 	addiu	sp,sp,40
68c006f4:	0a30064a 	j	68c01928 <restart_timer>
68c006f8:	af003024 	sw	zero,12324(t8)
68c006fc:	3c0f68c0 	lui	t7,0x68c0
68c00700:	3c0e68c0 	lui	t6,0x68c0
68c00704:	3c0d68c0 	lui	t5,0x68c0
68c00708:	25e501c8 	addiu	a1,t7,456
68c0070c:	25c63098 	addiu	a2,t6,12440
68c00710:	240403e8 	li	a0,1000
68c00714:	0e300644 	jal	68c01910 <set_single_shot_timer>
68c00718:	ada03024 	sw	zero,12324(t5)
68c0071c:	1000ff9f 	b	68c0059c <_once_seek_timer_mode0+0x84>
68c00720:	ae220014 	sw	v0,20(s1)

68c00724 <fmengine_cb>:
68c00724:	27bdfbc8 	addiu	sp,sp,-1080
68c00728:	afb1041c 	sw	s1,1052(sp)
68c0072c:	afb00418 	sw	s0,1048(sp)
68c00730:	afbf0430 	sw	ra,1072(sp)
68c00734:	afb5042c 	sw	s5,1068(sp)
68c00738:	afb40428 	sw	s4,1064(sp)
68c0073c:	afb30424 	sw	s3,1060(sp)
68c00740:	afb20420 	sw	s2,1056(sp)
68c00744:	00808021 	move	s0,a0
68c00748:	2411fffe 	li	s1,-2
68c0074c:	10800028 	beqz	a0,68c007f0 <fmengine_cb+0xcc>
68c00750:	2402ffff 	li	v0,-1
68c00754:	27b20014 	addiu	s2,sp,20
68c00758:	02402021 	move	a0,s2
68c0075c:	00002821 	move	a1,zero
68c00760:	0e300828 	jal	68c020a0 <memset>
68c00764:	24060400 	li	a2,1024
68c00768:	8e030000 	lw	v1,0(s0)
68c0076c:	24021b60 	li	v0,7008
68c00770:	1062004b 	beq	v1,v0,68c008a0 <fmengine_cb+0x17c>
68c00774:	2c641b61 	sltiu	a0,v1,7009
68c00778:	50800026 	beqzl	a0,68c00814 <fmengine_cb+0xf0>
68c0077c:	24131b65 	li	s3,7013
68c00780:	24051b5b 	li	a1,7003
68c00784:	106500b5 	beq	v1,a1,68c00a5c <fmengine_cb+0x338>
68c00788:	2c661b5c 	sltiu	a2,v1,7004
68c0078c:	14c00054 	bnez	a2,68c008e0 <fmengine_cb+0x1bc>
68c00790:	240707db 	li	a3,2011
68c00794:	240c1b5d 	li	t4,7005
68c00798:	106c0116 	beq	v1,t4,68c00bf4 <fmengine_cb+0x4d0>
68c0079c:	2c6d1b5d 	sltiu	t5,v1,7005
68c007a0:	15a0010d 	bnez	t5,68c00bd8 <fmengine_cb+0x4b4>
68c007a4:	240e1b5e 	li	t6,7006
68c007a8:	106e0120 	beq	v1,t6,68c00c2c <fmengine_cb+0x508>
68c007ac:	240f1b5f 	li	t7,7007
68c007b0:	146f0042 	bne	v1,t7,68c008bc <fmengine_cb+0x198>
68c007b4:	240ffffe 	li	t7,-2
68c007b8:	3c0d68c0 	lui	t5,0x68c0
68c007bc:	8dac30a0 	lw	t4,12448(t5)
68c007c0:	8e060004 	lw	a2,4(s0)
68c007c4:	11800005 	beqz	t4,68c007dc <fmengine_cb+0xb8>
68c007c8:	2402ffff 	li	v0,-1
68c007cc:	3c0e68c0 	lui	t6,0x68c0
68c007d0:	8dc43014 	lw	a0,12308(t6)
68c007d4:	0e30079e 	jal	68c01e78 <ioctl>
68c007d8:	24050031 	li	a1,49
68c007dc:	00408821 	move	s1,v0
68c007e0:	240ffffe 	li	t7,-2
68c007e4:	162f0037 	bne	s1,t7,68c008c4 <fmengine_cb+0x1a0>
68c007e8:	24180002 	li	t8,2
68c007ec:	02201021 	move	v0,s1
68c007f0:	8fbf0430 	lw	ra,1072(sp)
68c007f4:	8fb5042c 	lw	s5,1068(sp)
68c007f8:	8fb40428 	lw	s4,1064(sp)
68c007fc:	8fb30424 	lw	s3,1060(sp)
68c00800:	8fb20420 	lw	s2,1056(sp)
68c00804:	8fb1041c 	lw	s1,1052(sp)
68c00808:	8fb00418 	lw	s0,1048(sp)
68c0080c:	03e00008 	jr	ra
68c00810:	27bd0438 	addiu	sp,sp,1080
68c00814:	10730098 	beq	v1,s3,68c00a78 <fmengine_cb+0x354>
68c00818:	2c741b66 	sltiu	s4,v1,7014
68c0081c:	1280003b 	beqz	s4,68c0090c <fmengine_cb+0x1e8>
68c00820:	24191b68 	li	t9,7016
68c00824:	24121b62 	li	s2,7010
68c00828:	107200f9 	beq	v1,s2,68c00c10 <fmengine_cb+0x4ec>
68c0082c:	2c751b62 	sltiu	s5,v1,7010
68c00830:	56a00061 	bnezl	s5,68c009b8 <fmengine_cb+0x294>
68c00834:	3c1568c0 	lui	s5,0x68c0
68c00838:	24181b63 	li	t8,7011
68c0083c:	10780104 	beq	v1,t8,68c00c50 <fmengine_cb+0x52c>
68c00840:	3c1f68c0 	lui	ra,0x68c0
68c00844:	24101b64 	li	s0,7012
68c00848:	1470001c 	bne	v1,s0,68c008bc <fmengine_cb+0x198>
68c0084c:	240ffffe 	li	t7,-2
68c00850:	0e30063b 	jal	68c018ec <sys_forbid_auto_standby>
68c00854:	24040001 	li	a0,1
68c00858:	3c0368c0 	lui	v1,0x68c0
68c0085c:	8c643014 	lw	a0,12308(v1)
68c00860:	3c1468c0 	lui	s4,0x68c0
68c00864:	24130001 	li	s3,1
68c00868:	24050034 	li	a1,52
68c0086c:	00003021 	move	a2,zero
68c00870:	0e30079e 	jal	68c01e78 <ioctl>
68c00874:	ae9330ac 	sw	s3,12460(s4)
68c00878:	3c0668c0 	lui	a2,0x68c0
68c0087c:	8cc4301c 	lw	a0,12316(a2)
68c00880:	3c054d41 	lui	a1,0x4d41
68c00884:	34a54924 	ori	a1,a1,0x4924
68c00888:	24060001 	li	a2,1
68c0088c:	0e300889 	jal	68c02224 <mmm_ai_cmd>
68c00890:	00408821 	move	s1,v0
68c00894:	268230ac 	addiu	v0,s4,12460
68c00898:	10000007 	b	68c008b8 <fmengine_cb+0x194>
68c0089c:	ac530004 	sw	s3,4(v0)
68c008a0:	3c1368c0 	lui	s3,0x68c0
68c008a4:	8e6f30a0 	lw	t7,12448(s3)
68c008a8:	8e060004 	lw	a2,4(s0)
68c008ac:	15e00038 	bnez	t7,68c00990 <fmengine_cb+0x26c>
68c008b0:	2411ffff 	li	s1,-1
68c008b4:	afa00014 	sw	zero,20(sp)
68c008b8:	240ffffe 	li	t7,-2
68c008bc:	122fffcb 	beq	s1,t7,68c007ec <fmengine_cb+0xc8>
68c008c0:	24180002 	li	t8,2
68c008c4:	24150001 	li	s5,1
68c008c8:	0311a80b 	movn	s5,t8,s1
68c008cc:	27a40010 	addiu	a0,sp,16
68c008d0:	0e30065c 	jal	68c01970 <reply_sync_msg>
68c008d4:	afb50010 	sw	s5,16(sp)
68c008d8:	1000ffc5 	b	68c007f0 <fmengine_cb+0xcc>
68c008dc:	02201021 	move	v0,s1
68c008e0:	1067005c 	beq	v1,a3,68c00a54 <fmengine_cb+0x330>
68c008e4:	2c6807dc 	sltiu	t0,v1,2012
68c008e8:	1100003b 	beqz	t0,68c009d8 <fmengine_cb+0x2b4>
68c008ec:	240a1b59 	li	t2,7001
68c008f0:	240903e9 	li	t1,1001
68c008f4:	5469fff1 	bnel	v1,t1,68c008bc <fmengine_cb+0x198>
68c008f8:	240ffffe 	li	t7,-2
68c008fc:	0e30066b 	jal	68c019ac <exit_msg_loop>
68c00900:	00000000 	nop
68c00904:	1000ffed 	b	68c008bc <fmengine_cb+0x198>
68c00908:	240ffffe 	li	t7,-2
68c0090c:	10790083 	beq	v1,t9,68c00b1c <fmengine_cb+0x3f8>
68c00910:	2c7f1b69 	sltiu	ra,v1,7017
68c00914:	13e0003b 	beqz	ra,68c00a04 <fmengine_cb+0x2e0>
68c00918:	24051b6a 	li	a1,7018
68c0091c:	24021b66 	li	v0,7014
68c00920:	1062006c 	beq	v1,v0,68c00ad4 <fmengine_cb+0x3b0>
68c00924:	24041b67 	li	a0,7015
68c00928:	1464ffe4 	bne	v1,a0,68c008bc <fmengine_cb+0x198>
68c0092c:	240ffffe 	li	t7,-2
68c00930:	3c1368c0 	lui	s3,0x68c0
68c00934:	24040001 	li	a0,1
68c00938:	0e30063b 	jal	68c018ec <sys_forbid_auto_standby>
68c0093c:	26723088 	addiu	s2,s3,12424
68c00940:	8e4a0018 	lw	t2,24(s2)
68c00944:	26050004 	addiu	a1,s0,4
68c00948:	1140ffdb 	beqz	t2,68c008b8 <fmengine_cb+0x194>
68c0094c:	2411ffff 	li	s1,-1
68c00950:	24100001 	li	s0,1
68c00954:	02402021 	move	a0,s2
68c00958:	24060010 	li	a2,16
68c0095c:	ae400018 	sw	zero,24(s2)
68c00960:	0e3007a8 	jal	68c01ea0 <memcpy>
68c00964:	ae50001c 	sw	s0,28(s2)
68c00968:	8e43000c 	lw	v1,12(s2)
68c0096c:	240b0003 	li	t3,3
68c00970:	506b00e1 	beql	v1,t3,68c00cf8 <fmengine_cb+0x5d4>
68c00974:	3c1168c0 	lui	s1,0x68c0
68c00978:	107000bb 	beq	v1,s0,68c00c68 <fmengine_cb+0x544>
68c0097c:	240c0002 	li	t4,2
68c00980:	106c0116 	beq	v1,t4,68c00ddc <fmengine_cb+0x6b8>
68c00984:	2411ffff 	li	s1,-1
68c00988:	1000ffcb 	b	68c008b8 <fmengine_cb+0x194>
68c0098c:	ae500018 	sw	s0,24(s2)
68c00990:	3c1468c0 	lui	s4,0x68c0
68c00994:	8e843014 	lw	a0,12308(s4)
68c00998:	24050031 	li	a1,49
68c0099c:	0e30079e 	jal	68c01e78 <ioctl>
68c009a0:	00000000 	nop
68c009a4:	0440ffc3 	bltz	v0,68c008b4 <fmengine_cb+0x190>
68c009a8:	00408821 	move	s1,v0
68c009ac:	24100001 	li	s0,1
68c009b0:	1000ffc1 	b	68c008b8 <fmengine_cb+0x194>
68c009b4:	afb00014 	sw	s0,20(sp)
68c009b8:	8eb230a0 	lw	s2,12448(s5)
68c009bc:	8e060004 	lw	a2,4(s0)
68c009c0:	1240ffbc 	beqz	s2,68c008b4 <fmengine_cb+0x190>
68c009c4:	2411ffff 	li	s1,-1
68c009c8:	3c1868c0 	lui	t8,0x68c0
68c009cc:	8f043014 	lw	a0,12308(t8)
68c009d0:	1000fff2 	b	68c0099c <fmengine_cb+0x278>
68c009d4:	24050039 	li	a1,57
68c009d8:	106a0045 	beq	v1,t2,68c00af0 <fmengine_cb+0x3cc>
68c009dc:	240b1b5a 	li	t3,7002
68c009e0:	146bffb6 	bne	v1,t3,68c008bc <fmengine_cb+0x198>
68c009e4:	240ffffe 	li	t7,-2
68c009e8:	3c1168c0 	lui	s1,0x68c0
68c009ec:	8e243014 	lw	a0,12308(s1)
68c009f0:	02403021 	move	a2,s2
68c009f4:	0e30079e 	jal	68c01e78 <ioctl>
68c009f8:	24050002 	li	a1,2
68c009fc:	1000ff78 	b	68c007e0 <fmengine_cb+0xbc>
68c00a00:	00408821 	move	s1,v0
68c00a04:	5065002f 	beql	v1,a1,68c00ac4 <fmengine_cb+0x3a0>
68c00a08:	3c1168c0 	lui	s1,0x68c0
68c00a0c:	24061b6b 	li	a2,7019
68c00a10:	1466ffaa 	bne	v1,a2,68c008bc <fmengine_cb+0x198>
68c00a14:	240ffffe 	li	t7,-2
68c00a18:	3c0b68c0 	lui	t3,0x68c0
68c00a1c:	02402021 	move	a0,s2
68c00a20:	25653028 	addiu	a1,t3,12328
68c00a24:	0e3007a8 	jal	68c01ea0 <memcpy>
68c00a28:	24060060 	li	a2,96
68c00a2c:	3c0a68c0 	lui	t2,0x68c0
68c00a30:	25453088 	addiu	a1,t2,12424
68c00a34:	8cb20018 	lw	s2,24(a1)
68c00a38:	1640ff9f 	bnez	s2,68c008b8 <fmengine_cb+0x194>
68c00a3c:	00008821 	move	s1,zero
68c00a40:	3c0e68c0 	lui	t6,0x68c0
68c00a44:	8dcd3024 	lw	t5,12324(t6)
68c00a48:	240c0001 	li	t4,1
68c00a4c:	51ac002f 	beql	t5,t4,68c00b0c <fmengine_cb+0x3e8>
68c00a50:	8ca40010 	lw	a0,16(a1)
68c00a54:	1000ff98 	b	68c008b8 <fmengine_cb+0x194>
68c00a58:	00008821 	move	s1,zero
68c00a5c:	3c0768c0 	lui	a3,0x68c0
68c00a60:	8ce43014 	lw	a0,12308(a3)
68c00a64:	02403021 	move	a2,s2
68c00a68:	0e30079e 	jal	68c01e78 <ioctl>
68c00a6c:	24050003 	li	a1,3
68c00a70:	1000ff5b 	b	68c007e0 <fmengine_cb+0xbc>
68c00a74:	00408821 	move	s1,v0
68c00a78:	0e30063b 	jal	68c018ec <sys_forbid_auto_standby>
68c00a7c:	00002021 	move	a0,zero
68c00a80:	3c0868c0 	lui	t0,0x68c0
68c00a84:	8d04301c 	lw	a0,12316(t0)
68c00a88:	3c074d41 	lui	a3,0x4d41
68c00a8c:	34e54924 	ori	a1,a3,0x4924
68c00a90:	24060003 	li	a2,3
68c00a94:	0e300889 	jal	68c02224 <mmm_ai_cmd>
68c00a98:	3c1168c0 	lui	s1,0x68c0
68c00a9c:	8e243014 	lw	a0,12308(s1)
68c00aa0:	3c1268c0 	lui	s2,0x68c0
68c00aa4:	24050035 	li	a1,53
68c00aa8:	00003021 	move	a2,zero
68c00aac:	0e30079e 	jal	68c01e78 <ioctl>
68c00ab0:	ae4030ac 	sw	zero,12460(s2)
68c00ab4:	00408821 	move	s1,v0
68c00ab8:	264430ac 	addiu	a0,s2,12460
68c00abc:	1000ff7e 	b	68c008b8 <fmengine_cb+0x194>
68c00ac0:	ac800004 	sw	zero,4(a0)
68c00ac4:	8e2430a0 	lw	a0,12448(s1)
68c00ac8:	00008821 	move	s1,zero
68c00acc:	1000ff7a 	b	68c008b8 <fmengine_cb+0x194>
68c00ad0:	afa40014 	sw	a0,20(sp)
68c00ad4:	3c0968c0 	lui	t1,0x68c0
68c00ad8:	8d243014 	lw	a0,12308(t1)
68c00adc:	8e060004 	lw	a2,4(s0)
68c00ae0:	0e30079e 	jal	68c01e78 <ioctl>
68c00ae4:	24050036 	li	a1,54
68c00ae8:	1000ff3d 	b	68c007e0 <fmengine_cb+0xbc>
68c00aec:	00408821 	move	s1,v0
68c00af0:	3c0368c0 	lui	v1,0x68c0
68c00af4:	8c643014 	lw	a0,12308(v1)
68c00af8:	02403021 	move	a2,s2
68c00afc:	0e30079e 	jal	68c01e78 <ioctl>
68c00b00:	24050001 	li	a1,1
68c00b04:	1000ff36 	b	68c007e0 <fmengine_cb+0xbc>
68c00b08:	00408821 	move	s1,v0
68c00b0c:	0e30064a 	jal	68c01928 <restart_timer>
68c00b10:	00000000 	nop
68c00b14:	1000ff68 	b	68c008b8 <fmengine_cb+0x194>
68c00b18:	00008821 	move	s1,zero
68c00b1c:	3c1468c0 	lui	s4,0x68c0
68c00b20:	26913088 	addiu	s1,s4,12424
68c00b24:	8e260018 	lw	a2,24(s1)
68c00b28:	24130001 	li	s3,1
68c00b2c:	10d3ff2b 	beq	a2,s3,68c007dc <fmengine_cb+0xb8>
68c00b30:	24020001 	li	v0,1
68c00b34:	3c1468c0 	lui	s4,0x68c0
68c00b38:	8e843014 	lw	a0,12308(s4)
68c00b3c:	24050038 	li	a1,56
68c00b40:	0e30079e 	jal	68c01e78 <ioctl>
68c00b44:	00003021 	move	a2,zero
68c00b48:	8e240010 	lw	a0,16(s1)
68c00b4c:	2410ffff 	li	s0,-1
68c00b50:	10900003 	beq	a0,s0,68c00b60 <fmengine_cb+0x43c>
68c00b54:	00409021 	move	s2,v0
68c00b58:	0e300647 	jal	68c0191c <stop_timer>
68c00b5c:	00000000 	nop
68c00b60:	8e240014 	lw	a0,20(s1)
68c00b64:	10900004 	beq	a0,s0,68c00b78 <fmengine_cb+0x454>
68c00b68:	3c0368c0 	lui	v1,0x68c0
68c00b6c:	0e300647 	jal	68c0191c <stop_timer>
68c00b70:	00000000 	nop
68c00b74:	3c0368c0 	lui	v1,0x68c0
68c00b78:	8c643028 	lw	a0,12328(v1)
68c00b7c:	2487ffff 	addiu	a3,a0,-1
68c00b80:	2ce50014 	sltiu	a1,a3,20
68c00b84:	14a00008 	bnez	a1,68c00ba8 <fmengine_cb+0x484>
68c00b88:	00044880 	sll	t1,a0,0x2
68c00b8c:	0e30000c 	jal	68c00030 <_station_set_play>
68c00b90:	00000000 	nop
68c00b94:	ae330018 	sw	s3,24(s1)
68c00b98:	ae20001c 	sw	zero,28(s1)
68c00b9c:	02401021 	move	v0,s2
68c00ba0:	1000ff0f 	b	68c007e0 <fmengine_cb+0xbc>
68c00ba4:	00408821 	move	s1,v0
68c00ba8:	24633028 	addiu	v1,v1,12328
68c00bac:	01234021 	addu	t0,t1,v1
68c00bb0:	8e843014 	lw	a0,12308(s4)
68c00bb4:	8d060000 	lw	a2,0(t0)
68c00bb8:	0e30079e 	jal	68c01e78 <ioctl>
68c00bbc:	24050031 	li	a1,49
68c00bc0:	0e30000c 	jal	68c00030 <_station_set_play>
68c00bc4:	00000000 	nop
68c00bc8:	02401021 	move	v0,s2
68c00bcc:	ae330018 	sw	s3,24(s1)
68c00bd0:	1000fff3 	b	68c00ba0 <fmengine_cb+0x47c>
68c00bd4:	ae20001c 	sw	zero,28(s1)
68c00bd8:	3c0868c0 	lui	t0,0x68c0
68c00bdc:	8d043014 	lw	a0,12308(t0)
68c00be0:	02403021 	move	a2,s2
68c00be4:	0e30079e 	jal	68c01e78 <ioctl>
68c00be8:	24050004 	li	a1,4
68c00bec:	1000fefc 	b	68c007e0 <fmengine_cb+0xbc>
68c00bf0:	00408821 	move	s1,v0
68c00bf4:	3c0968c0 	lui	t1,0x68c0
68c00bf8:	8d243014 	lw	a0,12308(t1)
68c00bfc:	02403021 	move	a2,s2
68c00c00:	0e30079e 	jal	68c01e78 <ioctl>
68c00c04:	24050005 	li	a1,5
68c00c08:	1000fef5 	b	68c007e0 <fmengine_cb+0xbc>
68c00c0c:	00408821 	move	s1,v0
68c00c10:	3c1968c0 	lui	t9,0x68c0
68c00c14:	8f243014 	lw	a0,12308(t9)
68c00c18:	8e060004 	lw	a2,4(s0)
68c00c1c:	0e30079e 	jal	68c01e78 <ioctl>
68c00c20:	24050032 	li	a1,50
68c00c24:	1000feee 	b	68c007e0 <fmengine_cb+0xbc>
68c00c28:	00408821 	move	s1,v0
68c00c2c:	3c0b68c0 	lui	t3,0x68c0
68c00c30:	8d643014 	lw	a0,12308(t3)
68c00c34:	02403021 	move	a2,s2
68c00c38:	0e30079e 	jal	68c01e78 <ioctl>
68c00c3c:	24050006 	li	a1,6
68c00c40:	284a0000 	slti	t2,v0,0
68c00c44:	2411ffff 	li	s1,-1
68c00c48:	1000ff1b 	b	68c008b8 <fmengine_cb+0x194>
68c00c4c:	000a880a 	movz	s1,zero,t2
68c00c50:	8fe43014 	lw	a0,12308(ra)
68c00c54:	8e060004 	lw	a2,4(s0)
68c00c58:	0e30079e 	jal	68c01e78 <ioctl>
68c00c5c:	24050033 	li	a1,51
68c00c60:	1000fedf 	b	68c007e0 <fmengine_cb+0xbc>
68c00c64:	00408821 	move	s1,v0
68c00c68:	3c1368c0 	lui	s3,0x68c0
68c00c6c:	3c0b68c0 	lui	t3,0x68c0
68c00c70:	3c0a68c0 	lui	t2,0x68c0
68c00c74:	8e643014 	lw	a0,12308(s3)
68c00c78:	256630a8 	addiu	a2,t3,12456
68c00c7c:	24050005 	li	a1,5
68c00c80:	ad5030e0 	sw	s0,12512(t2)
68c00c84:	0e30079e 	jal	68c01e78 <ioctl>
68c00c88:	00000000 	nop
68c00c8c:	8e643014 	lw	a0,12308(s3)
68c00c90:	24050035 	li	a1,53
68c00c94:	0e30079e 	jal	68c01e78 <ioctl>
68c00c98:	00003021 	move	a2,zero
68c00c9c:	8e440010 	lw	a0,16(s2)
68c00ca0:	240fffff 	li	t7,-1
68c00ca4:	148fff99 	bne	a0,t7,68c00b0c <fmengine_cb+0x3e8>
68c00ca8:	3c1068c0 	lui	s0,0x68c0
68c00cac:	8e1530c4 	lw	s5,12484(s0)
68c00cb0:	3c1868c0 	lui	t8,0x68c0
68c00cb4:	12a00003 	beqz	s5,68c00cc4 <fmengine_cb+0x5a0>
68c00cb8:	27050518 	addiu	a1,t8,1304
68c00cbc:	3c1968c0 	lui	t9,0x68c0
68c00cc0:	272502a4 	addiu	a1,t9,676
68c00cc4:	2404003c 	li	a0,60
68c00cc8:	0e300641 	jal	68c01904 <set_timer>
68c00ccc:	00003021 	move	a2,zero
68c00cd0:	ae420010 	sw	v0,16(s2)
68c00cd4:	8e530010 	lw	s3,16(s2)
68c00cd8:	241fffff 	li	ra,-1
68c00cdc:	567ffef6 	bnel	s3,ra,68c008b8 <fmengine_cb+0x194>
68c00ce0:	00008821 	move	s1,zero
68c00ce4:	0e30000c 	jal	68c00030 <_station_set_play>
68c00ce8:	2411ffff 	li	s1,-1
68c00cec:	24020001 	li	v0,1
68c00cf0:	1000fef1 	b	68c008b8 <fmengine_cb+0x194>
68c00cf4:	ae420018 	sw	v0,24(s2)
68c00cf8:	26353028 	addiu	s5,s1,12328
68c00cfc:	24060060 	li	a2,96
68c00d00:	02a02021 	move	a0,s5
68c00d04:	0e300828 	jal	68c020a0 <memset>
68c00d08:	00002821 	move	a1,zero
68c00d0c:	3c0e68c0 	lui	t6,0x68c0
68c00d10:	25d430ac 	addiu	s4,t6,12460
68c00d14:	8e663088 	lw	a2,12424(s3)
68c00d18:	8e8c001c 	lw	t4,28(s4)
68c00d1c:	3c0d68c0 	lui	t5,0x68c0
68c00d20:	adb030e0 	sw	s0,12512(t5)
68c00d24:	ae203028 	sw	zero,12328(s1)
68c00d28:	ae460020 	sw	a2,32(s2)
68c00d2c:	1580ffd7 	bnez	t4,68c00c8c <fmengine_cb+0x568>
68c00d30:	3c1368c0 	lui	s3,0x68c0
68c00d34:	8e8f0018 	lw	t7,24(s4)
68c00d38:	15f0ffd5 	bne	t7,s0,68c00c90 <fmengine_cb+0x56c>
68c00d3c:	8e643014 	lw	a0,12308(s3)
68c00d40:	0e30079e 	jal	68c01e78 <ioctl>
68c00d44:	24050031 	li	a1,49
68c00d48:	1440ffd1 	bnez	v0,68c00c90 <fmengine_cb+0x56c>
68c00d4c:	8e643014 	lw	a0,12308(s3)
68c00d50:	8e333028 	lw	s3,12328(s1)
68c00d54:	8e5f0020 	lw	ra,32(s2)
68c00d58:	00131080 	sll	v0,s3,0x2
68c00d5c:	8e580010 	lw	t8,16(s2)
68c00d60:	0055c821 	addu	t9,v0,s5
68c00d64:	26700001 	addiu	s0,s3,1
68c00d68:	2415ffff 	li	s5,-1
68c00d6c:	af3f0004 	sw	ra,4(t9)
68c00d70:	1715000f 	bne	t8,s5,68c00db0 <fmengine_cb+0x68c>
68c00d74:	ae303028 	sw	s0,12328(s1)
68c00d78:	8e860018 	lw	a2,24(s4)
68c00d7c:	3c1468c0 	lui	s4,0x68c0
68c00d80:	10c00003 	beqz	a2,68c00d90 <fmengine_cb+0x66c>
68c00d84:	26850518 	addiu	a1,s4,1304
68c00d88:	3c0568c0 	lui	a1,0x68c0
68c00d8c:	24a502a4 	addiu	a1,a1,676
68c00d90:	2404003c 	li	a0,60
68c00d94:	0e300641 	jal	68c01904 <set_timer>
68c00d98:	00003021 	move	a2,zero
68c00d9c:	ae420010 	sw	v0,16(s2)
68c00da0:	8e430010 	lw	v1,16(s2)
68c00da4:	2404ffff 	li	a0,-1
68c00da8:	1064ffce 	beq	v1,a0,68c00ce4 <fmengine_cb+0x5c0>
68c00dac:	00000000 	nop
68c00db0:	8e440010 	lw	a0,16(s2)
68c00db4:	0e300647 	jal	68c0191c <stop_timer>
68c00db8:	2411ffff 	li	s1,-1
68c00dbc:	8e440014 	lw	a0,20(s2)
68c00dc0:	1091000e 	beq	a0,s1,68c00dfc <fmengine_cb+0x6d8>
68c00dc4:	3c0968c0 	lui	t1,0x68c0
68c00dc8:	3c1268c0 	lui	s2,0x68c0
68c00dcc:	0e30064a 	jal	68c01928 <restart_timer>
68c00dd0:	ae403024 	sw	zero,12324(s2)
68c00dd4:	1000feb8 	b	68c008b8 <fmengine_cb+0x194>
68c00dd8:	00008821 	move	s1,zero
68c00ddc:	3c1368c0 	lui	s3,0x68c0
68c00de0:	3c0e68c0 	lui	t6,0x68c0
68c00de4:	8e643014 	lw	a0,12308(s3)
68c00de8:	3c0d68c0 	lui	t5,0x68c0
68c00dec:	25c630a8 	addiu	a2,t6,12456
68c00df0:	24050005 	li	a1,5
68c00df4:	1000ffa3 	b	68c00c84 <fmengine_cb+0x560>
68c00df8:	ada030e0 	sw	zero,12512(t5)
68c00dfc:	3c0868c0 	lui	t0,0x68c0
68c00e00:	3c0768c0 	lui	a3,0x68c0
68c00e04:	252501c8 	addiu	a1,t1,456
68c00e08:	25063098 	addiu	a2,t0,12440
68c00e0c:	240403e8 	li	a0,1000
68c00e10:	ace03024 	sw	zero,12324(a3)
68c00e14:	0e300644 	jal	68c01910 <set_single_shot_timer>
68c00e18:	00008821 	move	s1,zero
68c00e1c:	1000fea6 	b	68c008b8 <fmengine_cb+0x194>
68c00e20:	ae420014 	sw	v0,20(s2)

68c00e24 <_check_earinsert>:
68c00e24:	27bdfbb8 	addiu	sp,sp,-1096
68c00e28:	afb5043c 	sw	s5,1084(sp)
68c00e2c:	afb1042c 	sw	s1,1068(sp)
68c00e30:	afbf0440 	sw	ra,1088(sp)
68c00e34:	3c1168c0 	lui	s1,0x68c0
68c00e38:	afb40438 	sw	s4,1080(sp)
68c00e3c:	afb30434 	sw	s3,1076(sp)
68c00e40:	afb20430 	sw	s2,1072(sp)
68c00e44:	afb00428 	sw	s0,1064(sp)
68c00e48:	8e243014 	lw	a0,12308(s1)
68c00e4c:	24050006 	li	a1,6
68c00e50:	27a60420 	addiu	a2,sp,1056
68c00e54:	0e30079e 	jal	68c01e78 <ioctl>
68c00e58:	0220a821 	move	s5,s1
68c00e5c:	04400038 	bltz	v0,68c00f40 <_check_earinsert+0x11c>
68c00e60:	8e243014 	lw	a0,12308(s1)
68c00e64:	24050050 	li	a1,80
68c00e68:	0e30079e 	jal	68c01e78 <ioctl>
68c00e6c:	27a60424 	addiu	a2,sp,1060
68c00e70:	04400077 	bltz	v0,68c01050 <_check_earinsert+0x22c>
68c00e74:	00000000 	nop
68c00e78:	8fa30420 	lw	v1,1056(sp)
68c00e7c:	14600016 	bnez	v1,68c00ed8 <_check_earinsert+0xb4>
68c00e80:	8fa50424 	lw	a1,1060(sp)
68c00e84:	3c1468c0 	lui	s4,0x68c0
68c00e88:	8e9030ac 	lw	s0,12460(s4)
68c00e8c:	24060001 	li	a2,1
68c00e90:	12060044 	beq	s0,a2,68c00fa4 <_check_earinsert+0x180>
68c00e94:	3c0b68c0 	lui	t3,0x68c0
68c00e98:	27a40018 	addiu	a0,sp,24
68c00e9c:	10600003 	beqz	v1,68c00eac <_check_earinsert+0x88>
68c00ea0:	24021b69 	li	v0,7017
68c00ea4:	27a40018 	addiu	a0,sp,24
68c00ea8:	24021b6c 	li	v0,7020
68c00eac:	0e30065f 	jal	68c0197c <broadcast_msg>
68c00eb0:	afa20018 	sw	v0,24(sp)
68c00eb4:	8fbf0440 	lw	ra,1088(sp)
68c00eb8:	8fb5043c 	lw	s5,1084(sp)
68c00ebc:	8fb40438 	lw	s4,1080(sp)
68c00ec0:	8fb30434 	lw	s3,1076(sp)
68c00ec4:	8fb20430 	lw	s2,1072(sp)
68c00ec8:	8fb1042c 	lw	s1,1068(sp)
68c00ecc:	8fb00428 	lw	s0,1064(sp)
68c00ed0:	03e00008 	jr	ra
68c00ed4:	27bd0448 	addiu	sp,sp,1096
68c00ed8:	10a0ffeb 	beqz	a1,68c00e88 <_check_earinsert+0x64>
68c00edc:	3c1468c0 	lui	s4,0x68c0
68c00ee0:	3c1068c0 	lui	s0,0x68c0
68c00ee4:	8e1430ac 	lw	s4,12460(s0)
68c00ee8:	1680fff3 	bnez	s4,68c00eb8 <_check_earinsert+0x94>
68c00eec:	8fbf0440 	lw	ra,1088(sp)
68c00ef0:	261930ac 	addiu	t9,s0,12460
68c00ef4:	8f320004 	lw	s2,4(t9)
68c00ef8:	24150001 	li	s5,1
68c00efc:	1655ffef 	bne	s2,s5,68c00ebc <_check_earinsert+0x98>
68c00f00:	8fb5043c 	lw	s5,1084(sp)
68c00f04:	0e30063b 	jal	68c018ec <sys_forbid_auto_standby>
68c00f08:	24040001 	li	a0,1
68c00f0c:	8e243014 	lw	a0,12308(s1)
68c00f10:	24050034 	li	a1,52
68c00f14:	00003021 	move	a2,zero
68c00f18:	0e30079e 	jal	68c01e78 <ioctl>
68c00f1c:	ae1230ac 	sw	s2,12460(s0)
68c00f20:	3c0768c0 	lui	a3,0x68c0
68c00f24:	3c1f4d41 	lui	ra,0x4d41
68c00f28:	8ce4301c 	lw	a0,12316(a3)
68c00f2c:	37e54924 	ori	a1,ra,0x4924
68c00f30:	0e300889 	jal	68c02224 <mmm_ai_cmd>
68c00f34:	24060001 	li	a2,1
68c00f38:	1000ffdf 	b	68c00eb8 <_check_earinsert+0x94>
68c00f3c:	8fbf0440 	lw	ra,1088(sp)
68c00f40:	0e300774 	jal	68c01dd0 <__errno>
68c00f44:	00000000 	nop
68c00f48:	0e30076b 	jal	68c01dac <getpid>
68c00f4c:	00408021 	move	s0,v0
68c00f50:	3c0468c0 	lui	a0,0x68c0
68c00f54:	3c0768c0 	lui	a3,0x68c0
68c00f58:	8e050000 	lw	a1,0(s0)
68c00f5c:	24842380 	addiu	a0,a0,9088
68c00f60:	00403021 	move	a2,v0
68c00f64:	24e72348 	addiu	a3,a3,9032
68c00f68:	24030463 	li	v1,1123
68c00f6c:	3c0968c0 	lui	t1,0x68c0
68c00f70:	25282250 	addiu	t0,t1,8784
68c00f74:	afa30010 	sw	v1,16(sp)
68c00f78:	0e300879 	jal	68c021e4 <printf>
68c00f7c:	afa80014 	sw	t0,20(sp)
68c00f80:	8fbf0440 	lw	ra,1088(sp)
68c00f84:	8fb5043c 	lw	s5,1084(sp)
68c00f88:	8fb40438 	lw	s4,1080(sp)
68c00f8c:	8fb30434 	lw	s3,1076(sp)
68c00f90:	8fb20430 	lw	s2,1072(sp)
68c00f94:	8fb1042c 	lw	s1,1068(sp)
68c00f98:	8fb00428 	lw	s0,1064(sp)
68c00f9c:	03e00008 	jr	ra
68c00fa0:	27bd0448 	addiu	sp,sp,1096
68c00fa4:	25723088 	addiu	s2,t3,12424
68c00fa8:	8e4a0018 	lw	t2,24(s2)
68c00fac:	11500019 	beq	t2,s0,68c01014 <_check_earinsert+0x1f0>
68c00fb0:	8e243014 	lw	a0,12308(s1)
68c00fb4:	24050038 	li	a1,56
68c00fb8:	0e30079e 	jal	68c01e78 <ioctl>
68c00fbc:	00003021 	move	a2,zero
68c00fc0:	8e440010 	lw	a0,16(s2)
68c00fc4:	2413ffff 	li	s3,-1
68c00fc8:	50930004 	beql	a0,s3,68c00fdc <_check_earinsert+0x1b8>
68c00fcc:	8e440014 	lw	a0,20(s2)
68c00fd0:	0e300647 	jal	68c0191c <stop_timer>
68c00fd4:	00000000 	nop
68c00fd8:	8e440014 	lw	a0,20(s2)
68c00fdc:	10930004 	beq	a0,s3,68c00ff0 <_check_earinsert+0x1cc>
68c00fe0:	3c0368c0 	lui	v1,0x68c0
68c00fe4:	0e300647 	jal	68c0191c <stop_timer>
68c00fe8:	00000000 	nop
68c00fec:	3c0368c0 	lui	v1,0x68c0
68c00ff0:	8c643028 	lw	a0,12328(v1)
68c00ff4:	248dffff 	addiu	t5,a0,-1
68c00ff8:	2dac0014 	sltiu	t4,t5,20
68c00ffc:	15800020 	bnez	t4,68c01080 <_check_earinsert+0x25c>
68c01000:	00047880 	sll	t7,a0,0x2
68c01004:	0e30000c 	jal	68c00030 <_station_set_play>
68c01008:	00000000 	nop
68c0100c:	ae500018 	sw	s0,24(s2)
68c01010:	ae40001c 	sw	zero,28(s2)
68c01014:	0e30063b 	jal	68c018ec <sys_forbid_auto_standby>
68c01018:	00002021 	move	a0,zero
68c0101c:	3c1868c0 	lui	t8,0x68c0
68c01020:	8f04301c 	lw	a0,12316(t8)
68c01024:	3c124d41 	lui	s2,0x4d41
68c01028:	36454924 	ori	a1,s2,0x4924
68c0102c:	0e300889 	jal	68c02224 <mmm_ai_cmd>
68c01030:	24060003 	li	a2,3
68c01034:	8ea43014 	lw	a0,12308(s5)
68c01038:	24050035 	li	a1,53
68c0103c:	00003021 	move	a2,zero
68c01040:	0e30079e 	jal	68c01e78 <ioctl>
68c01044:	ae8030ac 	sw	zero,12460(s4)
68c01048:	1000ff93 	b	68c00e98 <_check_earinsert+0x74>
68c0104c:	8fa30420 	lw	v1,1056(sp)
68c01050:	0e300774 	jal	68c01dd0 <__errno>
68c01054:	00000000 	nop
68c01058:	0e30076b 	jal	68c01dac <getpid>
68c0105c:	00408821 	move	s1,v0
68c01060:	00403021 	move	a2,v0
68c01064:	3c0368c0 	lui	v1,0x68c0
68c01068:	3c0268c0 	lui	v0,0x68c0
68c0106c:	8e250000 	lw	a1,0(s1)
68c01070:	246423c0 	addiu	a0,v1,9152
68c01074:	24472348 	addiu	a3,v0,9032
68c01078:	1000ffbc 	b	68c00f6c <_check_earinsert+0x148>
68c0107c:	24030469 	li	v1,1129
68c01080:	24733028 	addiu	s3,v1,12328
68c01084:	01f37021 	addu	t6,t7,s3
68c01088:	8e243014 	lw	a0,12308(s1)
68c0108c:	8dc60000 	lw	a2,0(t6)
68c01090:	0e30079e 	jal	68c01e78 <ioctl>
68c01094:	24050031 	li	a1,49
68c01098:	0e30000c 	jal	68c00030 <_station_set_play>
68c0109c:	00000000 	nop
68c010a0:	ae500018 	sw	s0,24(s2)
68c010a4:	1000ffdb 	b	68c01014 <_check_earinsert+0x1f0>
68c010a8:	ae40001c 	sw	zero,28(s2)

68c010ac <_check_earinsert_nolinein>:
68c010ac:	27bdfbb8 	addiu	sp,sp,-1096
68c010b0:	afb40438 	sw	s4,1080(sp)
68c010b4:	afb1042c 	sw	s1,1068(sp)
68c010b8:	afbf0440 	sw	ra,1088(sp)
68c010bc:	3c1168c0 	lui	s1,0x68c0
68c010c0:	afb5043c 	sw	s5,1084(sp)
68c010c4:	afb30434 	sw	s3,1076(sp)
68c010c8:	afb20430 	sw	s2,1072(sp)
68c010cc:	afb00428 	sw	s0,1064(sp)
68c010d0:	8e243014 	lw	a0,12308(s1)
68c010d4:	24050006 	li	a1,6
68c010d8:	27a60420 	addiu	a2,sp,1056
68c010dc:	0e30079e 	jal	68c01e78 <ioctl>
68c010e0:	0220a021 	move	s4,s1
68c010e4:	04400057 	bltz	v0,68c01244 <_check_earinsert_nolinein+0x198>
68c010e8:	8fa50420 	lw	a1,1056(sp)
68c010ec:	10a00019 	beqz	a1,68c01154 <_check_earinsert_nolinein+0xa8>
68c010f0:	3c1568c0 	lui	s5,0x68c0
68c010f4:	3c1068c0 	lui	s0,0x68c0
68c010f8:	8e1430ac 	lw	s4,12460(s0)
68c010fc:	1680001d 	bnez	s4,68c01174 <_check_earinsert_nolinein+0xc8>
68c01100:	8fbf0440 	lw	ra,1088(sp)
68c01104:	261830ac 	addiu	t8,s0,12460
68c01108:	8f120004 	lw	s2,4(t8)
68c0110c:	24150001 	li	s5,1
68c01110:	16550019 	bne	s2,s5,68c01178 <_check_earinsert_nolinein+0xcc>
68c01114:	8fb5043c 	lw	s5,1084(sp)
68c01118:	0e30063b 	jal	68c018ec <sys_forbid_auto_standby>
68c0111c:	24040001 	li	a0,1
68c01120:	8e243014 	lw	a0,12308(s1)
68c01124:	24050034 	li	a1,52
68c01128:	00003021 	move	a2,zero
68c0112c:	0e30079e 	jal	68c01e78 <ioctl>
68c01130:	ae1230ac 	sw	s2,12460(s0)
68c01134:	3c1f68c0 	lui	ra,0x68c0
68c01138:	3c194d41 	lui	t9,0x4d41
68c0113c:	8fe4301c 	lw	a0,12316(ra)
68c01140:	37254924 	ori	a1,t9,0x4924
68c01144:	0e300889 	jal	68c02224 <mmm_ai_cmd>
68c01148:	24060001 	li	a2,1
68c0114c:	10000009 	b	68c01174 <_check_earinsert_nolinein+0xc8>
68c01150:	8fbf0440 	lw	ra,1088(sp)
68c01154:	8eb030ac 	lw	s0,12460(s5)
68c01158:	24060001 	li	a2,1
68c0115c:	1206000d 	beq	s0,a2,68c01194 <_check_earinsert_nolinein+0xe8>
68c01160:	24131b69 	li	s3,7017
68c01164:	27a40018 	addiu	a0,sp,24
68c01168:	0e30065f 	jal	68c0197c <broadcast_msg>
68c0116c:	afb30018 	sw	s3,24(sp)
68c01170:	8fbf0440 	lw	ra,1088(sp)
68c01174:	8fb5043c 	lw	s5,1084(sp)
68c01178:	8fb40438 	lw	s4,1080(sp)
68c0117c:	8fb30434 	lw	s3,1076(sp)
68c01180:	8fb20430 	lw	s2,1072(sp)
68c01184:	8fb1042c 	lw	s1,1068(sp)
68c01188:	8fb00428 	lw	s0,1064(sp)
68c0118c:	03e00008 	jr	ra
68c01190:	27bd0448 	addiu	sp,sp,1096
68c01194:	3c0a68c0 	lui	t2,0x68c0
68c01198:	25523088 	addiu	s2,t2,12424
68c0119c:	8e490018 	lw	t1,24(s2)
68c011a0:	11300019 	beq	t1,s0,68c01208 <_check_earinsert_nolinein+0x15c>
68c011a4:	8e243014 	lw	a0,12308(s1)
68c011a8:	24050038 	li	a1,56
68c011ac:	0e30079e 	jal	68c01e78 <ioctl>
68c011b0:	00003021 	move	a2,zero
68c011b4:	8e440010 	lw	a0,16(s2)
68c011b8:	2413ffff 	li	s3,-1
68c011bc:	50930004 	beql	a0,s3,68c011d0 <_check_earinsert_nolinein+0x124>
68c011c0:	8e440014 	lw	a0,20(s2)
68c011c4:	0e300647 	jal	68c0191c <stop_timer>
68c011c8:	00000000 	nop
68c011cc:	8e440014 	lw	a0,20(s2)
68c011d0:	10930004 	beq	a0,s3,68c011e4 <_check_earinsert_nolinein+0x138>
68c011d4:	3c0368c0 	lui	v1,0x68c0
68c011d8:	0e300647 	jal	68c0191c <stop_timer>
68c011dc:	00000000 	nop
68c011e0:	3c0368c0 	lui	v1,0x68c0
68c011e4:	8c643028 	lw	a0,12328(v1)
68c011e8:	248cffff 	addiu	t4,a0,-1
68c011ec:	2d8b0014 	sltiu	t3,t4,20
68c011f0:	1560002d 	bnez	t3,68c012a8 <_check_earinsert_nolinein+0x1fc>
68c011f4:	00047080 	sll	t6,a0,0x2
68c011f8:	0e30000c 	jal	68c00030 <_station_set_play>
68c011fc:	00000000 	nop
68c01200:	ae500018 	sw	s0,24(s2)
68c01204:	ae40001c 	sw	zero,28(s2)
68c01208:	00002021 	move	a0,zero
68c0120c:	0e30063b 	jal	68c018ec <sys_forbid_auto_standby>
68c01210:	3c1268c0 	lui	s2,0x68c0
68c01214:	3c114d41 	lui	s1,0x4d41
68c01218:	8e44301c 	lw	a0,12316(s2)
68c0121c:	36254924 	ori	a1,s1,0x4924
68c01220:	0e300889 	jal	68c02224 <mmm_ai_cmd>
68c01224:	24060003 	li	a2,3
68c01228:	8e843014 	lw	a0,12308(s4)
68c0122c:	24050035 	li	a1,53
68c01230:	00003021 	move	a2,zero
68c01234:	0e30079e 	jal	68c01e78 <ioctl>
68c01238:	aea030ac 	sw	zero,12460(s5)
68c0123c:	1000ffc9 	b	68c01164 <_check_earinsert_nolinein+0xb8>
68c01240:	24131b69 	li	s3,7017
68c01244:	0e300774 	jal	68c01dd0 <__errno>
68c01248:	00000000 	nop
68c0124c:	0e30076b 	jal	68c01dac <getpid>
68c01250:	00408021 	move	s0,v0
68c01254:	8e050000 	lw	a1,0(s0)
68c01258:	3c0368c0 	lui	v1,0x68c0
68c0125c:	3c0468c0 	lui	a0,0x68c0
68c01260:	3c0768c0 	lui	a3,0x68c0
68c01264:	00403021 	move	a2,v0
68c01268:	2408049e 	li	t0,1182
68c0126c:	24622264 	addiu	v0,v1,8804
68c01270:	24842380 	addiu	a0,a0,9088
68c01274:	24e72348 	addiu	a3,a3,9032
68c01278:	afa80010 	sw	t0,16(sp)
68c0127c:	0e300879 	jal	68c021e4 <printf>
68c01280:	afa20014 	sw	v0,20(sp)
68c01284:	8fbf0440 	lw	ra,1088(sp)
68c01288:	8fb5043c 	lw	s5,1084(sp)
68c0128c:	8fb40438 	lw	s4,1080(sp)
68c01290:	8fb30434 	lw	s3,1076(sp)
68c01294:	8fb20430 	lw	s2,1072(sp)
68c01298:	8fb1042c 	lw	s1,1068(sp)
68c0129c:	8fb00428 	lw	s0,1064(sp)
68c012a0:	03e00008 	jr	ra
68c012a4:	27bd0448 	addiu	sp,sp,1096
68c012a8:	246f3028 	addiu	t7,v1,12328
68c012ac:	01cf6821 	addu	t5,t6,t7
68c012b0:	8e243014 	lw	a0,12308(s1)
68c012b4:	8da60000 	lw	a2,0(t5)
68c012b8:	0e30079e 	jal	68c01e78 <ioctl>
68c012bc:	24050031 	li	a1,49
68c012c0:	0e30000c 	jal	68c00030 <_station_set_play>
68c012c4:	00000000 	nop
68c012c8:	ae500018 	sw	s0,24(s2)
68c012cc:	1000ffce 	b	68c01208 <_check_earinsert_nolinein+0x15c>
68c012d0:	ae40001c 	sw	zero,28(s2)

68c012d4 <main>:
68c012d4:	27bdf3a0 	addiu	sp,sp,-3168
68c012d8:	afb00c40 	sw	s0,3136(sp)
68c012dc:	00808021 	move	s0,a0
68c012e0:	3c0468c0 	lui	a0,0x68c0
68c012e4:	afb10c44 	sw	s1,3140(sp)
68c012e8:	24842400 	addiu	a0,a0,9216
68c012ec:	00a08821 	move	s1,a1
68c012f0:	24050001 	li	a1,1
68c012f4:	afb20c48 	sw	s2,3144(sp)
68c012f8:	afbf0c58 	sw	ra,3160(sp)
68c012fc:	afb50c54 	sw	s5,3156(sp)
68c01300:	afb40c50 	sw	s4,3152(sp)
68c01304:	afb30c4c 	sw	s3,3148(sp)
68c01308:	0e30087c 	jal	68c021f0 <dlopen>
68c0130c:	3c1268c0 	lui	s2,0x68c0
68c01310:	1440001d 	bnez	v0,68c01388 <main+0xb4>
68c01314:	ae423018 	sw	v0,12312(s2)
68c01318:	0e300774 	jal	68c01dd0 <__errno>
68c0131c:	00000000 	nop
68c01320:	0e30076b 	jal	68c01dac <getpid>
68c01324:	00408021 	move	s0,v0
68c01328:	3c0668c0 	lui	a2,0x68c0
68c0132c:	24c4241c 	addiu	a0,a2,9244
68c01330:	00403021 	move	a2,v0
68c01334:	3c0268c0 	lui	v0,0x68c0
68c01338:	3c0768c0 	lui	a3,0x68c0
68c0133c:	24030036 	li	v1,54
68c01340:	24422288 	addiu	v0,v0,8840
68c01344:	8e050000 	lw	a1,0(s0)
68c01348:	24e72348 	addiu	a3,a3,9032
68c0134c:	afa30010 	sw	v1,16(sp)
68c01350:	afa20014 	sw	v0,20(sp)
68c01354:	0e300879 	jal	68c021e4 <printf>
68c01358:	00000000 	nop
68c0135c:	2403ffff 	li	v1,-1
68c01360:	8fbf0c58 	lw	ra,3160(sp)
68c01364:	8fb50c54 	lw	s5,3156(sp)
68c01368:	8fb40c50 	lw	s4,3152(sp)
68c0136c:	8fb30c4c 	lw	s3,3148(sp)
68c01370:	8fb20c48 	lw	s2,3144(sp)
68c01374:	8fb10c44 	lw	s1,3140(sp)
68c01378:	8fb00c40 	lw	s0,3136(sp)
68c0137c:	00601021 	move	v0,v1
68c01380:	03e00008 	jr	ra
68c01384:	27bd0c60 	addiu	sp,sp,3168
68c01388:	02002021 	move	a0,s0
68c0138c:	02202821 	move	a1,s1
68c01390:	0e300650 	jal	68c01940 <applib_init>
68c01394:	24060001 	li	a2,1
68c01398:	3c0568c0 	lui	a1,0x68c0
68c0139c:	24a42458 	addiu	a0,a1,9304
68c013a0:	0e30087c 	jal	68c021f0 <dlopen>
68c013a4:	24050001 	li	a1,1
68c013a8:	104000e6 	beqz	v0,68c01744 <main+0x470>
68c013ac:	00409821 	move	s3,v0
68c013b0:	3c0b68c0 	lui	t3,0x68c0
68c013b4:	3c0a68c0 	lui	t2,0x68c0
68c013b8:	25642464 	addiu	a0,t3,9316
68c013bc:	254530cc 	addiu	a1,t2,12492
68c013c0:	0e300870 	jal	68c021c0 <get_config>
68c013c4:	24060004 	li	a2,4
68c013c8:	2411ffff 	li	s1,-1
68c013cc:	1051ffe4 	beq	v0,s1,68c01360 <main+0x8c>
68c013d0:	2403ffff 	li	v1,-1
68c013d4:	3c0d68c0 	lui	t5,0x68c0
68c013d8:	3c0c68c0 	lui	t4,0x68c0
68c013dc:	25a42478 	addiu	a0,t5,9336
68c013e0:	258530c4 	addiu	a1,t4,12484
68c013e4:	0e300870 	jal	68c021c0 <get_config>
68c013e8:	24060004 	li	a2,4
68c013ec:	1051011a 	beq	v0,s1,68c01858 <main+0x584>
68c013f0:	00000000 	nop
68c013f4:	3c0468c0 	lui	a0,0x68c0
68c013f8:	3c0268c0 	lui	v0,0x68c0
68c013fc:	2484248c 	addiu	a0,a0,9356
68c01400:	244530c8 	addiu	a1,v0,12488
68c01404:	0e300870 	jal	68c021c0 <get_config>
68c01408:	24060004 	li	a2,4
68c0140c:	105100eb 	beq	v0,s1,68c017bc <main+0x4e8>
68c01410:	00000000 	nop
68c01414:	3c0c68c0 	lui	t4,0x68c0
68c01418:	3c0568c0 	lui	a1,0x68c0
68c0141c:	258424ac 	addiu	a0,t4,9388
68c01420:	24a530c0 	addiu	a1,a1,12480
68c01424:	0e300870 	jal	68c021c0 <get_config>
68c01428:	24060001 	li	a2,1
68c0142c:	105100f7 	beq	v0,s1,68c0180c <main+0x538>
68c01430:	00000000 	nop
68c01434:	3c0268c0 	lui	v0,0x68c0
68c01438:	244424b8 	addiu	a0,v0,9400
68c0143c:	0e30087c 	jal	68c021f0 <dlopen>
68c01440:	24050001 	li	a1,1
68c01444:	3c1068c0 	lui	s0,0x68c0
68c01448:	ae023020 	sw	v0,12320(s0)
68c0144c:	10400030 	beqz	v0,68c01510 <main+0x23c>
68c01450:	24150001 	li	s5,1
68c01454:	0e300887 	jal	68c0221c <mmm_ai_open>
68c01458:	3c1468c0 	lui	s4,0x68c0
68c0145c:	8e043020 	lw	a0,12320(s0)
68c01460:	14800036 	bnez	a0,68c0153c <main+0x268>
68c01464:	ae82301c 	sw	v0,12316(s4)
68c01468:	0e300774 	jal	68c01dd0 <__errno>
68c0146c:	00000000 	nop
68c01470:	0e30076b 	jal	68c01dac <getpid>
68c01474:	0040a821 	move	s5,v0
68c01478:	3c0368c0 	lui	v1,0x68c0
68c0147c:	3c0768c0 	lui	a3,0x68c0
68c01480:	8ea50000 	lw	a1,0(s5)
68c01484:	246424c4 	addiu	a0,v1,9412
68c01488:	00403021 	move	a2,v0
68c0148c:	24e72348 	addiu	a3,a3,9032
68c01490:	24030119 	li	v1,281
68c01494:	afa30010 	sw	v1,16(sp)
68c01498:	3c0368c0 	lui	v1,0x68c0
68c0149c:	246222ac 	addiu	v0,v1,8876
68c014a0:	0e300879 	jal	68c021e4 <printf>
68c014a4:	afa20014 	sw	v0,20(sp)
68c014a8:	0e300774 	jal	68c01dd0 <__errno>
68c014ac:	3c1468c0 	lui	s4,0x68c0
68c014b0:	0e30076b 	jal	68c01dac <getpid>
68c014b4:	00409021 	move	s2,v0
68c014b8:	3c0768c0 	lui	a3,0x68c0
68c014bc:	8e450000 	lw	a1,0(s2)
68c014c0:	3c0468c0 	lui	a0,0x68c0
68c014c4:	24f22348 	addiu	s2,a3,9032
68c014c8:	248424fc 	addiu	a0,a0,9468
68c014cc:	241f04dd 	li	ra,1245
68c014d0:	00403021 	move	a2,v0
68c014d4:	02403821 	move	a3,s2
68c014d8:	26912280 	addiu	s1,s4,8832
68c014dc:	afbf0010 	sw	ra,16(sp)
68c014e0:	0e300879 	jal	68c021e4 <printf>
68c014e4:	afb10014 	sw	s1,20(sp)
68c014e8:	0e30001b 	jal	68c0006c <fm_engine_close>
68c014ec:	00000000 	nop
68c014f0:	0e30087f 	jal	68c021fc <dlclose>
68c014f4:	02602021 	move	a0,s3
68c014f8:	044000a2 	bltz	v0,68c01784 <main+0x4b0>
68c014fc:	00000000 	nop
68c01500:	0e300653 	jal	68c0194c <applib_quit>
68c01504:	00000000 	nop
68c01508:	1000ff95 	b	68c01360 <main+0x8c>
68c0150c:	2403ffff 	li	v1,-1
68c01510:	0e300774 	jal	68c01dd0 <__errno>
68c01514:	3c1168c0 	lui	s1,0x68c0
68c01518:	0e30076b 	jal	68c01dac <getpid>
68c0151c:	0040a021 	move	s4,v0
68c01520:	3c1268c0 	lui	s2,0x68c0
68c01524:	8e850000 	lw	a1,0(s4)
68c01528:	2624253c 	addiu	a0,s1,9532
68c0152c:	00403021 	move	a2,v0
68c01530:	26472348 	addiu	a3,s2,9032
68c01534:	1000ffd7 	b	68c01494 <main+0x1c0>
68c01538:	24030112 	li	v1,274
68c0153c:	3c0968c0 	lui	t1,0x68c0
68c01540:	25242578 	addiu	a0,t1,9592
68c01544:	0e3007a1 	jal	68c01e84 <open>
68c01548:	24050002 	li	a1,2
68c0154c:	3c0868c0 	lui	t0,0x68c0
68c01550:	1051006b 	beq	v0,s1,68c01700 <main+0x42c>
68c01554:	ad023014 	sw	v0,12308(t0)
68c01558:	3c0668c0 	lui	a2,0x68c0
68c0155c:	24c422e8 	addiu	a0,a2,8936
68c01560:	240c0fb5 	li	t4,4021
68c01564:	27a50430 	addiu	a1,sp,1072
68c01568:	27a60838 	addiu	a2,sp,2104
68c0156c:	00003821 	move	a3,zero
68c01570:	0e300659 	jal	68c01964 <send_sync_msg>
68c01574:	afac0430 	sw	t4,1072(sp)
68c01578:	14550003 	bne	v0,s5,68c01588 <main+0x2b4>
68c0157c:	8fa50838 	lw	a1,2104(sp)
68c01580:	10b50012 	beq	a1,s5,68c015cc <main+0x2f8>
68c01584:	8e84301c 	lw	a0,12316(s4)
68c01588:	0e300774 	jal	68c01dd0 <__errno>
68c0158c:	00000000 	nop
68c01590:	0e30076b 	jal	68c01dac <getpid>
68c01594:	00408821 	move	s1,v0
68c01598:	8e250000 	lw	a1,0(s1)
68c0159c:	3c1968c0 	lui	t9,0x68c0
68c015a0:	3c1868c0 	lui	t8,0x68c0
68c015a4:	3c0e68c0 	lui	t6,0x68c0
68c015a8:	240f0056 	li	t7,86
68c015ac:	25cd22bc 	addiu	t5,t6,8892
68c015b0:	27242580 	addiu	a0,t9,9600
68c015b4:	00403021 	move	a2,v0
68c015b8:	27072348 	addiu	a3,t8,9032
68c015bc:	afaf0010 	sw	t7,16(sp)
68c015c0:	0e300879 	jal	68c021e4 <printf>
68c015c4:	afad0014 	sw	t5,20(sp)
68c015c8:	8e84301c 	lw	a0,12316(s4)
68c015cc:	3c104d41 	lui	s0,0x4d41
68c015d0:	36054924 	ori	a1,s0,0x4924
68c015d4:	0e300889 	jal	68c02224 <mmm_ai_cmd>
68c015d8:	24060003 	li	a2,3
68c015dc:	8e84301c 	lw	a0,12316(s4)
68c015e0:	24110001 	li	s1,1
68c015e4:	36054921 	ori	a1,s0,0x4921
68c015e8:	27a60420 	addiu	a2,sp,1056
68c015ec:	afb10420 	sw	s1,1056(sp)
68c015f0:	afb10424 	sw	s1,1060(sp)
68c015f4:	0e300889 	jal	68c02224 <mmm_ai_cmd>
68c015f8:	afb10428 	sw	s1,1064(sp)
68c015fc:	3c0a68c0 	lui	t2,0x68c0
68c01600:	254930ac 	addiu	t1,t2,12460
68c01604:	8d280020 	lw	t0,32(t1)
68c01608:	3c0b68c0 	lui	t3,0x68c0
68c0160c:	ad7130a0 	sw	s1,12448(t3)
68c01610:	ad5130ac 	sw	s1,12460(t2)
68c01614:	ad310004 	sw	s1,4(t1)
68c01618:	ad200008 	sw	zero,8(t1)
68c0161c:	111100a1 	beq	t0,s1,68c018a4 <main+0x5d0>
68c01620:	ad20000c 	sw	zero,12(t1)
68c01624:	3c0668c0 	lui	a2,0x68c0
68c01628:	24c510ac 	addiu	a1,a2,4268
68c0162c:	00003021 	move	a2,zero
68c01630:	0e300641 	jal	68c01904 <set_timer>
68c01634:	240403e8 	li	a0,1000
68c01638:	3c0e68c0 	lui	t6,0x68c0
68c0163c:	25d13088 	addiu	s1,t6,12424
68c01640:	240dffff 	li	t5,-1
68c01644:	00002021 	move	a0,zero
68c01648:	ae2d0014 	sw	t5,20(s1)
68c0164c:	ae2d0010 	sw	t5,16(s1)
68c01650:	0e30063e 	jal	68c018f8 <sys_set_key_tone_enable>
68c01654:	0040a021 	move	s4,v0
68c01658:	3c0568c0 	lui	a1,0x68c0
68c0165c:	0e300665 	jal	68c01994 <register_sys_dispatcher>
68c01660:	24a40724 	addiu	a0,a1,1828
68c01664:	10000003 	b	68c01674 <main+0x3a0>
68c01668:	24100001 	li	s0,1
68c0166c:	0e300662 	jal	68c01988 <dispatch_msg>
68c01670:	00000000 	nop
68c01674:	0e300656 	jal	68c01958 <get_msg>
68c01678:	27a40018 	addiu	a0,sp,24
68c0167c:	1050fffb 	beq	v0,s0,68c0166c <main+0x398>
68c01680:	27a40018 	addiu	a0,sp,24
68c01684:	0e300668 	jal	68c019a0 <unregister_sys_dispatcher>
68c01688:	2410ffff 	li	s0,-1
68c0168c:	0e30064d 	jal	68c01934 <kill_timer>
68c01690:	02802021 	move	a0,s4
68c01694:	8e240010 	lw	a0,16(s1)
68c01698:	50900005 	beql	a0,s0,68c016b0 <main+0x3dc>
68c0169c:	8e240014 	lw	a0,20(s1)
68c016a0:	0e30064d 	jal	68c01934 <kill_timer>
68c016a4:	00000000 	nop
68c016a8:	ae300010 	sw	s0,16(s1)
68c016ac:	8e240014 	lw	a0,20(s1)
68c016b0:	10900004 	beq	a0,s0,68c016c4 <main+0x3f0>
68c016b4:	00000000 	nop
68c016b8:	0e30064d 	jal	68c01934 <kill_timer>
68c016bc:	00000000 	nop
68c016c0:	ae300014 	sw	s0,20(s1)
68c016c4:	0e30063e 	jal	68c018f8 <sys_set_key_tone_enable>
68c016c8:	24040001 	li	a0,1
68c016cc:	0e30001b 	jal	68c0006c <fm_engine_close>
68c016d0:	00000000 	nop
68c016d4:	0e30087f 	jal	68c021fc <dlclose>
68c016d8:	02602021 	move	a0,s3
68c016dc:	04400074 	bltz	v0,68c018b0 <main+0x5dc>
68c016e0:	00000000 	nop
68c016e4:	0e300653 	jal	68c0194c <applib_quit>
68c016e8:	00000000 	nop
68c016ec:	8e443018 	lw	a0,12312(s2)
68c016f0:	1480000f 	bnez	a0,68c01730 <main+0x45c>
68c016f4:	00000000 	nop
68c016f8:	1000ff19 	b	68c01360 <main+0x8c>
68c016fc:	02a01821 	move	v1,s5
68c01700:	0e300774 	jal	68c01dd0 <__errno>
68c01704:	00000000 	nop
68c01708:	0e30076b 	jal	68c01dac <getpid>
68c0170c:	00408021 	move	s0,v0
68c01710:	3c0b68c0 	lui	t3,0x68c0
68c01714:	3c0a68c0 	lui	t2,0x68c0
68c01718:	8e050000 	lw	a1,0(s0)
68c0171c:	256425c0 	addiu	a0,t3,9664
68c01720:	00403021 	move	a2,v0
68c01724:	25472348 	addiu	a3,t2,9032
68c01728:	1000ff5a 	b	68c01494 <main+0x1c0>
68c0172c:	2403011f 	li	v1,287
68c01730:	0e30087f 	jal	68c021fc <dlclose>
68c01734:	00000000 	nop
68c01738:	02a01821 	move	v1,s5
68c0173c:	1000ff08 	b	68c01360 <main+0x8c>
68c01740:	ae403018 	sw	zero,12312(s2)
68c01744:	0e300774 	jal	68c01dd0 <__errno>
68c01748:	00000000 	nop
68c0174c:	0e30076b 	jal	68c01dac <getpid>
68c01750:	00408821 	move	s1,v0
68c01754:	3c0968c0 	lui	t1,0x68c0
68c01758:	3c0868c0 	lui	t0,0x68c0
68c0175c:	240304d1 	li	v1,1233
68c01760:	3c1968c0 	lui	t9,0x68c0
68c01764:	8e250000 	lw	a1,0(s1)
68c01768:	00403021 	move	a2,v0
68c0176c:	252425f8 	addiu	a0,t1,9720
68c01770:	25072348 	addiu	a3,t0,9032
68c01774:	afa30010 	sw	v1,16(sp)
68c01778:	27222280 	addiu	v0,t9,8832
68c0177c:	1000fef5 	b	68c01354 <main+0x80>
68c01780:	afa20014 	sw	v0,20(sp)
68c01784:	0e300774 	jal	68c01dd0 <__errno>
68c01788:	3c1568c0 	lui	s5,0x68c0
68c0178c:	0e30076b 	jal	68c01dac <getpid>
68c01790:	00408021 	move	s0,v0
68c01794:	8e050000 	lw	a1,0(s0)
68c01798:	241304e1 	li	s3,1249
68c0179c:	26a42634 	addiu	a0,s5,9780
68c017a0:	00403021 	move	a2,v0
68c017a4:	02403821 	move	a3,s2
68c017a8:	afb30010 	sw	s3,16(sp)
68c017ac:	0e300879 	jal	68c021e4 <printf>
68c017b0:	afb10014 	sw	s1,20(sp)
68c017b4:	1000feea 	b	68c01360 <main+0x8c>
68c017b8:	2403ffff 	li	v1,-1
68c017bc:	0e300774 	jal	68c01dd0 <__errno>
68c017c0:	00000000 	nop
68c017c4:	0e30076b 	jal	68c01dac <getpid>
68c017c8:	0040a021 	move	s4,v0
68c017cc:	8e850000 	lw	a1,0(s4)
68c017d0:	3c0668c0 	lui	a2,0x68c0
68c017d4:	3c0b68c0 	lui	t3,0x68c0
68c017d8:	3c0968c0 	lui	t1,0x68c0
68c017dc:	24c42670 	addiu	a0,a2,9840
68c017e0:	25672348 	addiu	a3,t3,9032
68c017e4:	240a0086 	li	t2,134
68c017e8:	25282294 	addiu	t0,t1,8852
68c017ec:	00403021 	move	a2,v0
68c017f0:	afaa0010 	sw	t2,16(sp)
68c017f4:	0e300879 	jal	68c021e4 <printf>
68c017f8:	afa80014 	sw	t0,20(sp)
68c017fc:	24030001 	li	v1,1
68c01800:	3c0768c0 	lui	a3,0x68c0
68c01804:	1000ff03 	b	68c01414 <main+0x140>
68c01808:	ace330c8 	sw	v1,12488(a3)
68c0180c:	0e300774 	jal	68c01dd0 <__errno>
68c01810:	3c1568c0 	lui	s5,0x68c0
68c01814:	0e30076b 	jal	68c01dac <getpid>
68c01818:	00408021 	move	s0,v0
68c0181c:	8e050000 	lw	a1,0(s0)
68c01820:	3c1f68c0 	lui	ra,0x68c0
68c01824:	3c1968c0 	lui	t9,0x68c0
68c01828:	2418008f 	li	t8,143
68c0182c:	26af2294 	addiu	t7,s5,8852
68c01830:	27e426cc 	addiu	a0,ra,9932
68c01834:	00403021 	move	a2,v0
68c01838:	27272348 	addiu	a3,t9,9032
68c0183c:	afb80010 	sw	t8,16(sp)
68c01840:	0e300879 	jal	68c021e4 <printf>
68c01844:	afaf0014 	sw	t7,20(sp)
68c01848:	240e0007 	li	t6,7
68c0184c:	3c0d68c0 	lui	t5,0x68c0
68c01850:	1000fef8 	b	68c01434 <main+0x160>
68c01854:	a1ae30c0 	sb	t6,12480(t5)
68c01858:	0e300774 	jal	68c01dd0 <__errno>
68c0185c:	3c1568c0 	lui	s5,0x68c0
68c01860:	0e30076b 	jal	68c01dac <getpid>
68c01864:	00408021 	move	s0,v0
68c01868:	8e050000 	lw	a1,0(s0)
68c0186c:	3c1f68c0 	lui	ra,0x68c0
68c01870:	3c1968c0 	lui	t9,0x68c0
68c01874:	2418007d 	li	t8,125
68c01878:	27e42714 	addiu	a0,ra,10004
68c0187c:	00403021 	move	a2,v0
68c01880:	27272348 	addiu	a3,t9,9032
68c01884:	26b42294 	addiu	s4,s5,8852
68c01888:	afb80010 	sw	t8,16(sp)
68c0188c:	0e300879 	jal	68c021e4 <printf>
68c01890:	afb40014 	sw	s4,20(sp)
68c01894:	240f0001 	li	t7,1
68c01898:	3c0e68c0 	lui	t6,0x68c0
68c0189c:	1000fed5 	b	68c013f4 <main+0x120>
68c018a0:	adcf30c4 	sw	t7,12484(t6)
68c018a4:	3c0c68c0 	lui	t4,0x68c0
68c018a8:	1000ff60 	b	68c0162c <main+0x358>
68c018ac:	25850e24 	addiu	a1,t4,3620
68c018b0:	0e300774 	jal	68c01dd0 <__errno>
68c018b4:	00000000 	nop
68c018b8:	0e30076b 	jal	68c01dac <getpid>
68c018bc:	0040a021 	move	s4,v0
68c018c0:	8e850000 	lw	a1,0(s4)
68c018c4:	3c1868c0 	lui	t8,0x68c0
68c018c8:	3c0f68c0 	lui	t7,0x68c0
68c018cc:	3c1968c0 	lui	t9,0x68c0
68c018d0:	00403021 	move	a2,v0
68c018d4:	24030513 	li	v1,1299
68c018d8:	27042634 	addiu	a0,t8,9780
68c018dc:	25e72348 	addiu	a3,t7,9032
68c018e0:	27222280 	addiu	v0,t9,8832
68c018e4:	1000ffa5 	b	68c0177c <main+0x4a8>
68c018e8:	afa30010 	sw	v1,16(sp)

68c018ec <sys_forbid_auto_standby>:
68c018ec:	3c030012 	lui	v1,0x12
68c018f0:	34630080 	ori	v1,v1,0x80
68c018f4:	0000000c 	syscall	# syscall 0x00120080 sys_forbid_auto_standby

68c018f8 <sys_set_key_tone_enable>:
68c018f8:	3c030012 	lui	v1,0x12
68c018fc:	3463008e 	ori	v1,v1,0x8e
68c01900:	0000000c 	syscall	# syscall 0x0012008e sys_set_key_tone_enable

68c01904 <set_timer>:
68c01904:	3c030012 	lui	v1,0x12
68c01908:	3463000f 	ori	v1,v1,0xf
68c0190c:	0000000c 	syscall	# syscall 0x0012000f set_timer

68c01910 <set_single_shot_timer>:
68c01910:	3c030012 	lui	v1,0x12
68c01914:	34630010 	ori	v1,v1,0x10
68c01918:	0000000c 	syscall	# syscall 0x00120010 set_single_shot_timer

68c0191c <stop_timer>:
68c0191c:	3c030012 	lui	v1,0x12
68c01920:	34630012 	ori	v1,v1,0x12
68c01924:	0000000c 	syscall	# syscall 0x00120012 stop_timer

68c01928 <restart_timer>:
68c01928:	3c030012 	lui	v1,0x12
68c0192c:	34630013 	ori	v1,v1,0x13
68c01930:	0000000c 	syscall	# syscall 0x00120013 restart_timer

68c01934 <kill_timer>:
68c01934:	3c030012 	lui	v1,0x12
68c01938:	34630014 	ori	v1,v1,0x14
68c0193c:	0000000c 	syscall	# syscall 0x00120014 kill_timer

68c01940 <applib_init>:
68c01940:	3c030012 	lui	v1,0x12
68c01944:	34630036 	ori	v1,v1,0x36
68c01948:	0000000c 	syscall	# syscall 0x00120036 applib_init

68c0194c <applib_quit>:
68c0194c:	3c030012 	lui	v1,0x12
68c01950:	34630037 	ori	v1,v1,0x37
68c01954:	0000000c 	syscall	# syscall 0x00120037 applib_quit

68c01958 <get_msg>:
68c01958:	3c030012 	lui	v1,0x12
68c0195c:	34630038 	ori	v1,v1,0x38
68c01960:	0000000c 	syscall	# syscall 0x00120038 get_msg

68c01964 <send_sync_msg>:
68c01964:	3c030012 	lui	v1,0x12
68c01968:	34630039 	ori	v1,v1,0x39
68c0196c:	0000000c 	syscall	# syscall 0x00120039 send_sync_msg

68c01970 <reply_sync_msg>:
68c01970:	3c030012 	lui	v1,0x12
68c01974:	3463003a 	ori	v1,v1,0x3a
68c01978:	0000000c 	syscall	# syscall 0x0012003a reply_sync_msg

68c0197c <broadcast_msg>:
68c0197c:	3c030012 	lui	v1,0x12
68c01980:	3463003c 	ori	v1,v1,0x3c
68c01984:	0000000c 	syscall	# syscall 0x0012003c broadcast_msg

68c01988 <dispatch_msg>:
68c01988:	3c030012 	lui	v1,0x12
68c0198c:	3463003d 	ori	v1,v1,0x3d
68c01990:	0000000c 	syscall	# syscall 0x0012003d dispatch_msg

68c01994 <register_sys_dispatcher>:
68c01994:	3c030012 	lui	v1,0x12
68c01998:	3463003e 	ori	v1,v1,0x3e
68c0199c:	0000000c 	syscall	# syscall 0x0012003e register_sys_dispatcher

68c019a0 <unregister_sys_dispatcher>:
68c019a0:	3c030012 	lui	v1,0x12
68c019a4:	3463003f 	ori	v1,v1,0x3f
68c019a8:	0000000c 	syscall	# syscall 0x0012003f unregister_sys_dispatcher

68c019ac <exit_msg_loop>:
68c019ac:	3c030012 	lui	v1,0x12
68c019b0:	34630040 	ori	v1,v1,0x40
68c019b4:	0000000c 	syscall	# syscall 0x00120040 exit_msg_loop

68c019b8 <__do_global_dtors_aux>:
68c019b8:	27bdffe0 	addiu	sp,sp,-32
68c019bc:	afbf001c 	sw	ra,28(sp)
68c019c0:	afbe0018 	sw	s8,24(sp)
68c019c4:	03a0f021 	move	s8,sp
68c019c8:	3c0268c0 	lui	v0,0x68c0
68c019cc:	2442300c 	addiu	v0,v0,12300
68c019d0:	afc20010 	sw	v0,16(s8)
68c019d4:	8fc20010 	lw	v0,16(s8)
68c019d8:	8c420000 	lw	v0,0(v0)
68c019dc:	1040000a 	beqz	v0,68c01a08 <__do_global_dtors_aux+0x50>
68c019e0:	00000000 	nop
68c019e4:	8fc20010 	lw	v0,16(s8)
68c019e8:	8c420000 	lw	v0,0(v0)
68c019ec:	0040f809 	jalr	v0
68c019f0:	00000000 	nop
68c019f4:	8fc20010 	lw	v0,16(s8)
68c019f8:	24420004 	addiu	v0,v0,4
68c019fc:	afc20010 	sw	v0,16(s8)
68c01a00:	1000fff4 	b	68c019d4 <__do_global_dtors_aux+0x1c>
68c01a04:	00000000 	nop
68c01a08:	03c0e821 	move	sp,s8
68c01a0c:	8fbf001c 	lw	ra,28(sp)
68c01a10:	8fbe0018 	lw	s8,24(sp)
68c01a14:	27bd0020 	addiu	sp,sp,32
68c01a18:	03e00008 	jr	ra
68c01a1c:	00000000 	nop

68c01a20 <exec_release>:
68c01a20:	03e00008 	jr	ra
68c01a24:	00001021 	move	v0,zero

68c01a28 <process_start>:
68c01a28:	27bdffe0 	addiu	sp,sp,-32
68c01a2c:	afbf001c 	sw	ra,28(sp)
68c01a30:	afb10014 	sw	s1,20(sp)
68c01a34:	afb20018 	sw	s2,24(sp)
68c01a38:	0e30076b 	jal	68c01dac <getpid>
68c01a3c:	afb00010 	sw	s0,16(sp)
68c01a40:	0e300771 	jal	68c01dc4 <__kernel_get_process_struct>
68c01a44:	00402021 	move	a0,v0
68c01a48:	1040002b 	beqz	v0,68c01af8 <process_start+0xd0>
68c01a4c:	00008821 	move	s1,zero
68c01a50:	8c520060 	lw	s2,96(v0)
68c01a54:	12400009 	beqz	s2,68c01a7c <process_start+0x54>
68c01a58:	3c0368c0 	lui	v1,0x68c0
68c01a5c:	8e420000 	lw	v0,0(s2)
68c01a60:	10400005 	beqz	v0,68c01a78 <process_start+0x50>
68c01a64:	02401821 	move	v1,s2
68c01a68:	24630004 	addiu	v1,v1,4
68c01a6c:	8c660000 	lw	a2,0(v1)
68c01a70:	14c0fffd 	bnez	a2,68c01a68 <process_start+0x40>
68c01a74:	26310001 	addiu	s1,s1,1
68c01a78:	3c0368c0 	lui	v1,0x68c0
68c01a7c:	24702764 	addiu	s0,v1,10084
68c01a80:	02002021 	move	a0,s0
68c01a84:	0e30087c 	jal	68c021f0 <dlopen>
68c01a88:	24050002 	li	a1,2
68c01a8c:	5040000c 	beqzl	v0,68c01ac0 <process_start+0x98>
68c01a90:	02002021 	move	a0,s0
68c01a94:	02202021 	move	a0,s1
68c01a98:	0e3004b5 	jal	68c012d4 <main>
68c01a9c:	02402821 	move	a1,s2
68c01aa0:	0e300792 	jal	68c01e48 <exit>
68c01aa4:	00002021 	move	a0,zero
68c01aa8:	8fbf001c 	lw	ra,28(sp)
68c01aac:	8fb20018 	lw	s2,24(sp)
68c01ab0:	8fb10014 	lw	s1,20(sp)
68c01ab4:	8fb00010 	lw	s0,16(sp)
68c01ab8:	03e00008 	jr	ra
68c01abc:	27bd0020 	addiu	sp,sp,32
68c01ac0:	0e30087c 	jal	68c021f0 <dlopen>
68c01ac4:	24050002 	li	a1,2
68c01ac8:	5440fff3 	bnezl	v0,68c01a98 <process_start+0x70>
68c01acc:	02202021 	move	a0,s1
68c01ad0:	0e300885 	jal	68c02214 <os_cpu_save_sr>
68c01ad4:	00000000 	nop
68c01ad8:	3c0768c0 	lui	a3,0x68c0
68c01adc:	00408021 	move	s0,v0
68c01ae0:	0e300879 	jal	68c021e4 <printf>
68c01ae4:	24e42770 	addiu	a0,a3,10096
68c01ae8:	0e300882 	jal	68c02208 <os_cpu_store_sr>
68c01aec:	02002021 	move	a0,s0
68c01af0:	1000ffe9 	b	68c01a98 <process_start+0x70>
68c01af4:	02202021 	move	a0,s1
68c01af8:	0e300885 	jal	68c02214 <os_cpu_save_sr>
68c01afc:	00000000 	nop
68c01b00:	0e30076b 	jal	68c01dac <getpid>
68c01b04:	00408021 	move	s0,v0
68c01b08:	3c0468c0 	lui	a0,0x68c0
68c01b0c:	3c0568c0 	lui	a1,0x68c0
68c01b10:	24842788 	addiu	a0,a0,10120
68c01b14:	24a522d0 	addiu	a1,a1,8912
68c01b18:	00403821 	move	a3,v0
68c01b1c:	0e300879 	jal	68c021e4 <printf>
68c01b20:	2406004d 	li	a2,77
68c01b24:	0e300882 	jal	68c02208 <os_cpu_store_sr>
68c01b28:	02002021 	move	a0,s0
68c01b2c:	1000ffde 	b	68c01aa8 <process_start+0x80>
68c01b30:	00001021 	move	v0,zero

68c01b34 <__start>:
68c01b34:	27bdffb0 	addiu	sp,sp,-80
68c01b38:	afbf004c 	sw	ra,76(sp)
68c01b3c:	afb20048 	sw	s2,72(sp)
68c01b40:	afb10044 	sw	s1,68(sp)
68c01b44:	afb00040 	sw	s0,64(sp)
68c01b48:	00808821 	move	s1,a0
68c01b4c:	00c09021 	move	s2,a2
68c01b50:	00a08021 	move	s0,a1
68c01b54:	0e300000 	jal	68c00000 <_init>
68c01b58:	afa00038 	sw	zero,56(sp)
68c01b5c:	0e300873 	jal	68c021cc <os_sched_lock>
68c01b60:	00000000 	nop
68c01b64:	0e300783 	jal	68c01e0c <__kernel_get_pid>
68c01b68:	27a40038 	addiu	a0,sp,56
68c01b6c:	14400055 	bnez	v0,68c01cc4 <__start+0x190>
68c01b70:	00000000 	nop
68c01b74:	0e300777 	jal	68c01ddc <__current_pid>
68c01b78:	00000000 	nop
68c01b7c:	8fa40038 	lw	a0,56(sp)
68c01b80:	0e30077a 	jal	68c01de8 <__kernel_insert_sub_to_parent>
68c01b84:	00402821 	move	a1,v0
68c01b88:	0e300777 	jal	68c01ddc <__current_pid>
68c01b8c:	00000000 	nop
68c01b90:	8fa40038 	lw	a0,56(sp)
68c01b94:	02202821 	move	a1,s1
68c01b98:	02003021 	move	a2,s0
68c01b9c:	0e30076e 	jal	68c01db8 <__kernel_set_envp>
68c01ba0:	02403821 	move	a3,s2
68c01ba4:	14400026 	bnez	v0,68c01c40 <__start+0x10c>
68c01ba8:	00408821 	move	s1,v0
68c01bac:	0e300771 	jal	68c01dc4 <__kernel_get_process_struct>
68c01bb0:	8fa40038 	lw	a0,56(sp)
68c01bb4:	10400052 	beqz	v0,68c01d00 <__start+0x1cc>
68c01bb8:	27a40010 	addiu	a0,sp,16
68c01bbc:	3c0868c0 	lui	t0,0x68c0
68c01bc0:	25071a20 	addiu	a3,t0,6688
68c01bc4:	0e300786 	jal	68c01e18 <pthread_attr_init>
68c01bc8:	ac470008 	sw	a3,8(v0)
68c01bcc:	27a40010 	addiu	a0,sp,16
68c01bd0:	0e30078c 	jal	68c01e30 <pthread_attr_setinheritsched>
68c01bd4:	24050002 	li	a1,2
68c01bd8:	00002821 	move	a1,zero
68c01bdc:	0e30078f 	jal	68c01e3c <pthread_attr_setdetachstate>
68c01be0:	27a40010 	addiu	a0,sp,16
68c01be4:	0e300795 	jal	68c01e54 <_kernel_change_thread_pid>
68c01be8:	8fa40038 	lw	a0,56(sp)
68c01bec:	3c0668c0 	lui	a2,0x68c0
68c01bf0:	00409021 	move	s2,v0
68c01bf4:	24c61a28 	addiu	a2,a2,6696
68c01bf8:	00003821 	move	a3,zero
68c01bfc:	27a50010 	addiu	a1,sp,16
68c01c00:	0e300780 	jal	68c01e00 <pthread_create>
68c01c04:	27a4003c 	addiu	a0,sp,60
68c01c08:	02402021 	move	a0,s2
68c01c0c:	0e300795 	jal	68c01e54 <_kernel_change_thread_pid>
68c01c10:	00408821 	move	s1,v0
68c01c14:	0e300789 	jal	68c01e24 <pthread_attr_destroy>
68c01c18:	27a40010 	addiu	a0,sp,16
68c01c1c:	12200020 	beqz	s1,68c01ca0 <__start+0x16c>
68c01c20:	00000000 	nop
68c01c24:	0e300777 	jal	68c01ddc <__current_pid>
68c01c28:	00000000 	nop
68c01c2c:	8fa40038 	lw	a0,56(sp)
68c01c30:	0e30077d 	jal	68c01df4 <__kernel_remove_sub_from_parent>
68c01c34:	00402821 	move	a1,v0
68c01c38:	0e300768 	jal	68c01da0 <__kernel_release_pid>
68c01c3c:	8fa40038 	lw	a0,56(sp)
68c01c40:	0e300774 	jal	68c01dd0 <__errno>
68c01c44:	00000000 	nop
68c01c48:	0e300885 	jal	68c02214 <os_cpu_save_sr>
68c01c4c:	ac510000 	sw	s1,0(v0)
68c01c50:	0e300774 	jal	68c01dd0 <__errno>
68c01c54:	00408021 	move	s0,v0
68c01c58:	8c470000 	lw	a3,0(v0)
68c01c5c:	3c0a68c0 	lui	t2,0x68c0
68c01c60:	3c0968c0 	lui	t1,0x68c0
68c01c64:	252427b4 	addiu	a0,t1,10164
68c01c68:	254522e0 	addiu	a1,t2,8928
68c01c6c:	0e300879 	jal	68c021e4 <printf>
68c01c70:	240600ba 	li	a2,186
68c01c74:	0e300882 	jal	68c02208 <os_cpu_store_sr>
68c01c78:	02002021 	move	a0,s0
68c01c7c:	0e300876 	jal	68c021d8 <os_sched_unlock>
68c01c80:	00000000 	nop
68c01c84:	8fbf004c 	lw	ra,76(sp)
68c01c88:	8fb20048 	lw	s2,72(sp)
68c01c8c:	8fb10044 	lw	s1,68(sp)
68c01c90:	8fb00040 	lw	s0,64(sp)
68c01c94:	2402ffff 	li	v0,-1
68c01c98:	03e00008 	jr	ra
68c01c9c:	27bd0050 	addiu	sp,sp,80
68c01ca0:	0e300876 	jal	68c021d8 <os_sched_unlock>
68c01ca4:	00000000 	nop
68c01ca8:	8fbf004c 	lw	ra,76(sp)
68c01cac:	8fb20048 	lw	s2,72(sp)
68c01cb0:	8fb10044 	lw	s1,68(sp)
68c01cb4:	8fb00040 	lw	s0,64(sp)
68c01cb8:	00001021 	move	v0,zero
68c01cbc:	03e00008 	jr	ra
68c01cc0:	27bd0050 	addiu	sp,sp,80
68c01cc4:	0e300885 	jal	68c02214 <os_cpu_save_sr>
68c01cc8:	00000000 	nop
68c01ccc:	3c0568c0 	lui	a1,0x68c0
68c01cd0:	3c0468c0 	lui	a0,0x68c0
68c01cd4:	00408021 	move	s0,v0
68c01cd8:	24a522e0 	addiu	a1,a1,8928
68c01cdc:	2406007c 	li	a2,124
68c01ce0:	0e300879 	jal	68c021e4 <printf>
68c01ce4:	248427d8 	addiu	a0,a0,10200
68c01ce8:	0e300882 	jal	68c02208 <os_cpu_store_sr>
68c01cec:	02002021 	move	a0,s0
68c01cf0:	0e300876 	jal	68c021d8 <os_sched_unlock>
68c01cf4:	00000000 	nop
68c01cf8:	1000ffe3 	b	68c01c88 <__start+0x154>
68c01cfc:	8fbf004c 	lw	ra,76(sp)
68c01d00:	0e300885 	jal	68c02214 <os_cpu_save_sr>
68c01d04:	00000000 	nop
68c01d08:	00408021 	move	s0,v0
68c01d0c:	3c0368c0 	lui	v1,0x68c0
68c01d10:	8fa70038 	lw	a3,56(sp)
68c01d14:	3c0268c0 	lui	v0,0x68c0
68c01d18:	24642788 	addiu	a0,v1,10120
68c01d1c:	244522e0 	addiu	a1,v0,8928
68c01d20:	0e300879 	jal	68c021e4 <printf>
68c01d24:	24060095 	li	a2,149
68c01d28:	0e300882 	jal	68c02208 <os_cpu_store_sr>
68c01d2c:	02002021 	move	a0,s0
68c01d30:	1000ffd5 	b	68c01c88 <__start+0x154>
68c01d34:	8fbf004c 	lw	ra,76(sp)

68c01d38 <__do_global_ctors_aux>:
68c01d38:	27bdffe0 	addiu	sp,sp,-32
68c01d3c:	afbf001c 	sw	ra,28(sp)
68c01d40:	afbe0018 	sw	s8,24(sp)
68c01d44:	03a0f021 	move	s8,sp
68c01d48:	3c0268c0 	lui	v0,0x68c0
68c01d4c:	24423004 	addiu	v0,v0,12292
68c01d50:	afc20010 	sw	v0,16(s8)
68c01d54:	8fc20010 	lw	v0,16(s8)
68c01d58:	8c420000 	lw	v0,0(v0)
68c01d5c:	1040000a 	beqz	v0,68c01d88 <__do_global_ctors_aux+0x50>
68c01d60:	00000000 	nop
68c01d64:	8fc20010 	lw	v0,16(s8)
68c01d68:	8c420000 	lw	v0,0(v0)
68c01d6c:	0040f809 	jalr	v0
68c01d70:	00000000 	nop
68c01d74:	8fc20010 	lw	v0,16(s8)
68c01d78:	24420004 	addiu	v0,v0,4
68c01d7c:	afc20010 	sw	v0,16(s8)
68c01d80:	1000fff4 	b	68c01d54 <__do_global_ctors_aux+0x1c>
68c01d84:	00000000 	nop
68c01d88:	03c0e821 	move	sp,s8
68c01d8c:	8fbf001c 	lw	ra,28(sp)
68c01d90:	8fbe0018 	lw	s8,24(sp)
68c01d94:	27bd0020 	addiu	sp,sp,32
68c01d98:	03e00008 	jr	ra
68c01d9c:	00000000 	nop

68c01da0 <__kernel_release_pid>:
68c01da0:	3c030007 	lui	v1,0x7
68c01da4:	34630005 	ori	v1,v1,0x5
68c01da8:	0000000c 	syscall	# syscall 0x00070005 __kernel_release_pid

68c01dac <getpid>:
68c01dac:	3c030007 	lui	v1,0x7
68c01db0:	34630016 	ori	v1,v1,0x16
68c01db4:	0000000c 	syscall	# syscall 0x00070016 getpid

68c01db8 <__kernel_set_envp>:
68c01db8:	3c030007 	lui	v1,0x7
68c01dbc:	3463001d 	ori	v1,v1,0x1d
68c01dc0:	0000000c 	syscall	# syscall 0x0007001d __kernel_set_envp

68c01dc4 <__kernel_get_process_struct>:
68c01dc4:	3c030007 	lui	v1,0x7
68c01dc8:	34630006 	ori	v1,v1,0x6
68c01dcc:	0000000c 	syscall	# syscall 0x00070006 __kernel_get_process_struct

68c01dd0 <__errno>:
68c01dd0:	3c030007 	lui	v1,0x7
68c01dd4:	34630024 	ori	v1,v1,0x24
68c01dd8:	0000000c 	syscall	# syscall 0x00070024 __errno

68c01ddc <__current_pid>:
68c01ddc:	3c030007 	lui	v1,0x7
68c01de0:	34630025 	ori	v1,v1,0x25
68c01de4:	0000000c 	syscall	# syscall 0x00070025 __current_pid

68c01de8 <__kernel_insert_sub_to_parent>:
68c01de8:	3c030007 	lui	v1,0x7
68c01dec:	34630027 	ori	v1,v1,0x27
68c01df0:	0000000c 	syscall	# syscall 0x00070027 __kernel_insert_sub_to_parent

68c01df4 <__kernel_remove_sub_from_parent>:
68c01df4:	3c030007 	lui	v1,0x7
68c01df8:	34630028 	ori	v1,v1,0x28
68c01dfc:	0000000c 	syscall	# syscall 0x00070028 __kernel_remove_sub_from_parent

68c01e00 <pthread_create>:
68c01e00:	3c030007 	lui	v1,0x7
68c01e04:	34630060 	ori	v1,v1,0x60
68c01e08:	0000000c 	syscall	# syscall 0x00070060 pthread_create

68c01e0c <__kernel_get_pid>:
68c01e0c:	3c030007 	lui	v1,0x7
68c01e10:	34630004 	ori	v1,v1,0x4
68c01e14:	0000000c 	syscall	# syscall 0x00070004 __kernel_get_pid

68c01e18 <pthread_attr_init>:
68c01e18:	3c030007 	lui	v1,0x7
68c01e1c:	34630070 	ori	v1,v1,0x70
68c01e20:	0000000c 	syscall	# syscall 0x00070070 pthread_attr_init

68c01e24 <pthread_attr_destroy>:
68c01e24:	3c030007 	lui	v1,0x7
68c01e28:	34630071 	ori	v1,v1,0x71
68c01e2c:	0000000c 	syscall	# syscall 0x00070071 pthread_attr_destroy

68c01e30 <pthread_attr_setinheritsched>:
68c01e30:	3c030007 	lui	v1,0x7
68c01e34:	34630072 	ori	v1,v1,0x72
68c01e38:	0000000c 	syscall	# syscall 0x00070072 pthread_attr_setinheritsched

68c01e3c <pthread_attr_setdetachstate>:
68c01e3c:	3c030007 	lui	v1,0x7
68c01e40:	34630074 	ori	v1,v1,0x74
68c01e44:	0000000c 	syscall	# syscall 0x00070074 pthread_attr_setdetachstate

68c01e48 <exit>:
68c01e48:	3c030007 	lui	v1,0x7
68c01e4c:	34630082 	ori	v1,v1,0x82
68c01e50:	0000000c 	syscall	# syscall 0x00070082 exit

68c01e54 <_kernel_change_thread_pid>:
68c01e54:	3c030007 	lui	v1,0x7
68c01e58:	3463000e 	ori	v1,v1,0xe
68c01e5c:	0000000c 	syscall	# syscall 0x0007000e _kernel_change_thread_pid

68c01e60 <usleep>:
68c01e60:	3c030007 	lui	v1,0x7
68c01e64:	34630084 	ori	v1,v1,0x84
68c01e68:	0000000c 	syscall	# syscall 0x00070084 usleep

68c01e6c <close>:
68c01e6c:	3c030006 	lui	v1,0x6
68c01e70:	34630001 	ori	v1,v1,0x1
68c01e74:	0000000c 	syscall	# syscall 0x00060001 close

68c01e78 <ioctl>:
68c01e78:	3c030006 	lui	v1,0x6
68c01e7c:	3463003f 	ori	v1,v1,0x3f
68c01e80:	0000000c 	syscall	# syscall 0x0006003f ioctl

68c01e84 <open>:
68c01e84:	3c030006 	lui	v1,0x6
68c01e88:	0000000c 	syscall	# syscall 0x00060000 open
68c01e8c:	00000000 	nop
68c01e90:	00000000 	nop
68c01e94:	00000000 	nop
68c01e98:	00000000 	nop
68c01e9c:	00000000 	nop

68c01ea0 <memcpy>:
68c01ea0:	00801021 	move	v0,a0

68c01ea4 <__memcpy>:
68c01ea4:	cca00000 	pref	0x0,0(a1)
68c01ea8:	cc810000 	pref	0x1,0(a0)
68c01eac:	2cca0004 	sltiu	t2,a2,4
68c01eb0:	30890003 	andi	t1,a0,0x3
68c01eb4:	cca00010 	pref	0x0,16(a1)
68c01eb8:	cc810010 	pref	0x1,16(a0)
68c01ebc:	15400066 	bnez	t2,68c02058 <copy_bytes_checklen>
68c01ec0:	30a80003 	andi	t0,a1,0x3
68c01ec4:	cca00020 	pref	0x0,32(a1)
68c01ec8:	cc810020 	pref	0x1,32(a0)
68c01ecc:	15200035 	bnez	t1,68c01fa4 <dst_unaligned>
68c01ed0:	00000000 	nop
68c01ed4:	1500003e 	bnez	t0,68c01fd0 <src_unaligned_dst_aligned>

68c01ed8 <both_aligned>:
68c01ed8:	00064102 	srl	t0,a2,0x4
68c01edc:	11000013 	beqz	t0,68c01f2c <cleanup_both_aligned>
68c01ee0:	30d8000f 	andi	t8,a2,0xf
68c01ee4:	cca00030 	pref	0x0,48(a1)
68c01ee8:	cc810030 	pref	0x1,48(a0)
68c01eec:	00000000 	nop
68c01ef0:	8ca80000 	lw	t0,0(a1)
68c01ef4:	8ca90004 	lw	t1,4(a1)
68c01ef8:	8caa0008 	lw	t2,8(a1)
68c01efc:	8cab000c 	lw	t3,12(a1)
68c01f00:	ac880000 	sw	t0,0(a0)
68c01f04:	ac890004 	sw	t1,4(a0)
68c01f08:	ac8a0008 	sw	t2,8(a0)
68c01f0c:	ac8b000c 	sw	t3,12(a0)
68c01f10:	20c6fff0 	addi	a2,a2,-16
68c01f14:	24a50010 	addiu	a1,a1,16
68c01f18:	24840010 	addiu	a0,a0,16
68c01f1c:	cca00030 	pref	0x0,48(a1)
68c01f20:	cc810030 	pref	0x1,48(a0)
68c01f24:	14d8fff2 	bne	a2,t8,68c01ef0 <both_aligned+0x18>
68c01f28:	00000000 	nop

68c01f2c <cleanup_both_aligned>:
68c01f2c:	10c00057 	beqz	a2,68c0208c <done>
68c01f30:	2cc80008 	sltiu	t0,a2,8
68c01f34:	15000009 	bnez	t0,68c01f5c <less_than_2units>
68c01f38:	30d80003 	andi	t8,a2,0x3
68c01f3c:	8ca80000 	lw	t0,0(a1)
68c01f40:	8ca90004 	lw	t1,4(a1)
68c01f44:	20c6fff8 	addi	a2,a2,-8
68c01f48:	20a50008 	addi	a1,a1,8
68c01f4c:	ac880000 	sw	t0,0(a0)
68c01f50:	ac890004 	sw	t1,4(a0)
68c01f54:	10c0004d 	beqz	a2,68c0208c <done>
68c01f58:	20840008 	addi	a0,a0,8

68c01f5c <less_than_2units>:
68c01f5c:	13060040 	beq	t8,a2,68c02060 <copy_bytes>
68c01f60:	00000000 	nop
68c01f64:	8ca80000 	lw	t0,0(a1)
68c01f68:	24a50004 	addiu	a1,a1,4
68c01f6c:	20c6fffc 	addi	a2,a2,-4
68c01f70:	ac880000 	sw	t0,0(a0)
68c01f74:	1706fffb 	bne	t8,a2,68c01f64 <less_than_2units+0x8>
68c01f78:	24840004 	addiu	a0,a0,4
68c01f7c:	10c00043 	beqz	a2,68c0208c <done>
68c01f80:	00864820 	add	t1,a0,a2
68c01f84:	240a0020 	li	t2,32
68c01f88:	0006c0c0 	sll	t8,a2,0x3
68c01f8c:	8ca80000 	lw	t0,0(a1)
68c01f90:	01585022 	sub	t2,t2,t8
68c01f94:	01484004 	sllv	t0,t0,t2
68c01f98:	a928ffff 	swl	t0,-1(t1)
68c01f9c:	03e00008 	jr	ra
68c01fa0:	00003021 	move	a2,zero

68c01fa4 <dst_unaligned>:
68c01fa4:	98ab0000 	lwr	t3,0(a1)
68c01fa8:	240a0004 	li	t2,4
68c01fac:	88ab0003 	lwl	t3,3(a1)
68c01fb0:	01495022 	sub	t2,t2,t1
68c01fb4:	0109c026 	xor	t8,t0,t1
68c01fb8:	b88b0000 	swr	t3,0(a0)
68c01fbc:	10ca0033 	beq	a2,t2,68c0208c <done>
68c01fc0:	00ca3022 	sub	a2,a2,t2
68c01fc4:	008a2020 	add	a0,a0,t2
68c01fc8:	1300ffc3 	beqz	t8,68c01ed8 <both_aligned>
68c01fcc:	00aa2820 	add	a1,a1,t2

68c01fd0 <src_unaligned_dst_aligned>:
68c01fd0:	00064102 	srl	t0,a2,0x4
68c01fd4:	cca00030 	pref	0x0,48(a1)
68c01fd8:	11000014 	beqz	t0,68c0202c <cleanup_src_unaligned>
68c01fdc:	30d8000f 	andi	t8,a2,0xf
68c01fe0:	cc800030 	pref	0x0,48(a0)
68c01fe4:	98a80000 	lwr	t0,0(a1)
68c01fe8:	98a90004 	lwr	t1,4(a1)
68c01fec:	20c6fff0 	addi	a2,a2,-16
68c01ff0:	88a80003 	lwl	t0,3(a1)
68c01ff4:	88a90007 	lwl	t1,7(a1)
68c01ff8:	98aa0008 	lwr	t2,8(a1)
68c01ffc:	98ab000c 	lwr	t3,12(a1)
68c02000:	88aa000b 	lwl	t2,11(a1)
68c02004:	88ab000f 	lwl	t3,15(a1)
68c02008:	cca00050 	pref	0x0,80(a1)
68c0200c:	20a50010 	addi	a1,a1,16
68c02010:	ac880000 	sw	t0,0(a0)
68c02014:	ac890004 	sw	t1,4(a0)
68c02018:	ac8a0008 	sw	t2,8(a0)
68c0201c:	ac8b000c 	sw	t3,12(a0)
68c02020:	cc810050 	pref	0x1,80(a0)
68c02024:	14d8ffef 	bne	a2,t8,68c01fe4 <src_unaligned_dst_aligned+0x14>
68c02028:	20840010 	addi	a0,a0,16

68c0202c <cleanup_src_unaligned>:
68c0202c:	10c00017 	beqz	a2,68c0208c <done>
68c02030:	30d80003 	andi	t8,a2,0x3
68c02034:	1306000a 	beq	t8,a2,68c02060 <copy_bytes>
68c02038:	00000000 	nop
68c0203c:	98a80000 	lwr	t0,0(a1)
68c02040:	88a80003 	lwl	t0,3(a1)
68c02044:	20a50004 	addi	a1,a1,4
68c02048:	20c6fffc 	addi	a2,a2,-4
68c0204c:	ac880000 	sw	t0,0(a0)
68c02050:	14d8fffa 	bne	a2,t8,68c0203c <cleanup_src_unaligned+0x10>
68c02054:	20840004 	addi	a0,a0,4

68c02058 <copy_bytes_checklen>:
68c02058:	10c0000c 	beqz	a2,68c0208c <done>
68c0205c:	00000000 	nop

68c02060 <copy_bytes>:
68c02060:	80a80000 	lb	t0,0(a1)
68c02064:	20c6ffff 	addi	a2,a2,-1
68c02068:	10c00008 	beqz	a2,68c0208c <done>
68c0206c:	a0880000 	sb	t0,0(a0)
68c02070:	80a80001 	lb	t0,1(a1)
68c02074:	20c6ffff 	addi	a2,a2,-1
68c02078:	10c00004 	beqz	a2,68c0208c <done>
68c0207c:	a0880001 	sb	t0,1(a0)
68c02080:	80a80002 	lb	t0,2(a1)
68c02084:	20c6ffff 	addi	a2,a2,-1
68c02088:	a0880002 	sb	t0,2(a0)

68c0208c <done>:
68c0208c:	03e00008 	jr	ra
68c02090:	00000000 	nop
68c02094:	00000000 	nop
68c02098:	00000000 	nop
68c0209c:	00000000 	nop

68c020a0 <memset>:
68c020a0:	10a00004 	beqz	a1,68c020b4 <memset+0x14>
68c020a4:	00801021 	move	v0,a0
68c020a8:	30a500ff 	andi	a1,a1,0xff
68c020ac:	7ca57a04 	ins	a1,a1,0x8,0x8
68c020b0:	7ca5fc04 	ins	a1,a1,0x10,0x10
68c020b4:	2cc80004 	sltiu	t0,a2,4
68c020b8:	15000039 	bnez	t0,68c021a0 <small_memset>
68c020bc:	30880003 	andi	t0,a0,0x3
68c020c0:	11000004 	beqz	t0,68c020d4 <memset+0x34>
68c020c4:	2508fffc 	addiu	t0,t0,-4
68c020c8:	b8850000 	swr	a1,0(a0)
68c020cc:	00882023 	subu	a0,a0,t0
68c020d0:	00c83021 	addu	a2,a2,t0
68c020d4:	34c9003f 	ori	t1,a2,0x3f
68c020d8:	3929003f 	xori	t1,t1,0x3f
68c020dc:	11200015 	beqz	t1,68c02134 <memset_partial>
68c020e0:	30c8003c 	andi	t0,a2,0x3c
68c020e4:	01244821 	addu	t1,t1,a0
68c020e8:	24840040 	addiu	a0,a0,64
68c020ec:	ac85ffc0 	sw	a1,-64(a0)
68c020f0:	ac85ffc4 	sw	a1,-60(a0)
68c020f4:	ac85ffc8 	sw	a1,-56(a0)
68c020f8:	ac85ffcc 	sw	a1,-52(a0)
68c020fc:	ac85ffd0 	sw	a1,-48(a0)
68c02100:	ac85ffd4 	sw	a1,-44(a0)
68c02104:	ac85ffd8 	sw	a1,-40(a0)
68c02108:	ac85ffdc 	sw	a1,-36(a0)
68c0210c:	ac85ffe0 	sw	a1,-32(a0)
68c02110:	ac85ffe4 	sw	a1,-28(a0)
68c02114:	ac85ffe8 	sw	a1,-24(a0)
68c02118:	ac85ffec 	sw	a1,-20(a0)
68c0211c:	ac85fff0 	sw	a1,-16(a0)
68c02120:	ac85fff4 	sw	a1,-12(a0)
68c02124:	ac85fff8 	sw	a1,-8(a0)
68c02128:	ac85fffc 	sw	a1,-4(a0)
68c0212c:	1524ffee 	bne	t1,a0,68c020e8 <memset+0x48>
68c02130:	00000000 	nop

68c02134 <memset_partial>:
68c02134:	3c0968c0 	lui	t1,0x68c0
68c02138:	25292188 	addiu	t1,t1,8584
68c0213c:	01284823 	subu	t1,t1,t0
68c02140:	01200008 	jr	t1
68c02144:	00882021 	addu	a0,a0,t0
68c02148:	ac85ffc0 	sw	a1,-64(a0)
68c0214c:	ac85ffc4 	sw	a1,-60(a0)
68c02150:	ac85ffc8 	sw	a1,-56(a0)
68c02154:	ac85ffcc 	sw	a1,-52(a0)
68c02158:	ac85ffd0 	sw	a1,-48(a0)
68c0215c:	ac85ffd4 	sw	a1,-44(a0)
68c02160:	ac85ffd8 	sw	a1,-40(a0)
68c02164:	ac85ffdc 	sw	a1,-36(a0)
68c02168:	ac85ffe0 	sw	a1,-32(a0)
68c0216c:	ac85ffe4 	sw	a1,-28(a0)
68c02170:	ac85ffe8 	sw	a1,-24(a0)
68c02174:	ac85ffec 	sw	a1,-20(a0)
68c02178:	ac85fff0 	sw	a1,-16(a0)
68c0217c:	ac85fff4 	sw	a1,-12(a0)
68c02180:	ac85fff8 	sw	a1,-8(a0)
68c02184:	ac85fffc 	sw	a1,-4(a0)
68c02188:	30c60003 	andi	a2,a2,0x3
68c0218c:	10c00002 	beqz	a2,68c02198 <memset_partial+0x64>
68c02190:	00862021 	addu	a0,a0,a2
68c02194:	a885ffff 	swl	a1,-1(a0)
68c02198:	03e00008 	jr	ra
68c0219c:	00003021 	move	a2,zero

68c021a0 <small_memset>:
68c021a0:	10c00004 	beqz	a2,68c021b4 <small_memset+0x14>
68c021a4:	00864821 	addu	t1,a0,a2
68c021a8:	24840001 	addiu	a0,a0,1
68c021ac:	1524fffe 	bne	t1,a0,68c021a8 <small_memset+0x8>
68c021b0:	a085ffff 	sb	a1,-1(a0)
68c021b4:	03e00008 	jr	ra
68c021b8:	00003021 	move	a2,zero
68c021bc:	00000000 	nop

68c021c0 <get_config>:
68c021c0:	3c030011 	lui	v1,0x11
68c021c4:	0000000c 	syscall	# syscall 0x00110000 get_config
68c021c8:	00000000 	nop

68c021cc <os_sched_lock>:
68c021cc:	3c030001 	lui	v1,0x1
68c021d0:	34630002 	ori	v1,v1,0x2
68c021d4:	0000000c 	syscall	# syscall 0x00010002 OSSchedLock

68c021d8 <os_sched_unlock>:
68c021d8:	3c030001 	lui	v1,0x1
68c021dc:	34630003 	ori	v1,v1,0x3
68c021e0:	0000000c 	syscall	# syscall 0x00010003 OSSchedUnlock

68c021e4 <printf>:
68c021e4:	3c030001 	lui	v1,0x1
68c021e8:	34630032 	ori	v1,v1,0x32
68c021ec:	0000000c 	syscall	# syscall 0x00010032 printf

68c021f0 <dlopen>:
68c021f0:	3c030001 	lui	v1,0x1
68c021f4:	3463006c 	ori	v1,v1,0x6c
68c021f8:	0000000c 	syscall	# syscall 0x0001006c dlopen

68c021fc <dlclose>:
68c021fc:	3c030001 	lui	v1,0x1
68c02200:	3463006d 	ori	v1,v1,0x6d
68c02204:	0000000c 	syscall	# syscall 0x0001006d dlclose

68c02208 <os_cpu_store_sr>:
68c02208:	3c030002 	lui	v1,0x2
68c0220c:	34630001 	ori	v1,v1,0x1
68c02210:	0000000c 	syscall	# syscall 0x00020001 os_cpu_store_sr

68c02214 <os_cpu_save_sr>:
68c02214:	3c030002 	lui	v1,0x2
68c02218:	0000000c 	syscall	# syscall 0x00020000 os_cpu_save_sr

68c0221c <mmm_ai_open>:
68c0221c:	3c030015 	lui	v1,0x15
68c02220:	0000000c 	syscall	# syscall 0x00150000 mmm_ai_open

68c02224 <mmm_ai_cmd>:
68c02224:	3c030015 	lui	v1,0x15
68c02228:	34630001 	ori	v1,v1,0x1
68c0222c:	0000000c 	syscall	# syscall 0x00150001 mmm_ai_cmd

68c02230 <mmm_ai_close>:
68c02230:	3c030015 	lui	v1,0x15
68c02234:	34630003 	ori	v1,v1,0x3
68c02238:	0000000c 	syscall	# syscall 0x00150003 mmm_ai_close

68c0223c <__func__.5>:
68c0223c:	6978655f 6d665f74 6c6f765f 646f6d5f     _exit_fm_vol_mod
68c0224c:	00000065                                e...

68c02250 <__func__.7>:
68c02250:	6568635f 655f6b63 6e697261 74726573     _check_earinsert
68c02260:	00000000                                ....

68c02264 <__func__.6>:
68c02264:	6568635f 655f6b63 6e697261 74726573     _check_earinsert
68c02274:	6c6f6e5f 69656e69 0000006e              _nolinein...

68c02280 <__func__.0>:
68c02280:	6e69616d 00000000                       main....

68c02288 <__func__.1>:
68c02288:	62696c5f 696e695f 00000074              _lib_init...

68c02294 <__func__.2>:
68c02294:	5f6d665f 69676e65 6c5f656e 5f64616f     _fm_engine_load_
68c022a4:	666e6f63 00006769                       config..

68c022ac <__func__.3>:
68c022ac:	655f6d66 6e69676e 706f5f65 00006e65     fm_engine_open..

68c022bc <__func__.4>:
68c022bc:	746e655f 665f7265 6f765f6d 6f6d5f6c     _enter_fm_vol_mo
68c022cc:	00006564                                de..

68c022d0 <__FUNCTION__.1>:
68c022d0:	636f7270 5f737365 72617473 00000074     process_start...

68c022e0 <__FUNCTION__.0>:
68c022e0:	74735f5f 00747261 746e6d2f 7369642f     __start./mnt/dis
68c022f0:	612f616b 2f737070 5f67736d 76726573     ka/apps/msg_serv
68c02300:	7070612e 00000000 4f525245 72652852     .app....ERROR(er
68c02310:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
68c02320:	64252c73 2d73252c 65202d2d 20746978     s,%d,%s--- exit 
68c02330:	76206d66 6d756c6f 6f6d2065 66206564     fm volume mode f
68c02340:	656c6961 00000a64 6e656d66 656e6967     ailed...fmengine
68c02350:	69616d5f 00632e6e 204d465b 69676e65     _main.c.[FM engi
68c02360:	735d656e 66207465 20716572 6c696166     ne]set freq fail
68c02370:	2e0a6465 2e2e2e2e 2e2e2e2e 00000000     ed..............
68c02380:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
68c02390:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
68c023a0:	52202d2d 4f494441 5445475f 544e415f     -- RADIO_GET_ANT
68c023b0:	414e4e45 72726520 0a21726f 0000000a     ENNA error!.....
68c023c0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
68c023d0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
68c023e0:	52202d2d 4f494441 4548435f 4c5f4b43     -- RADIO_CHECK_L
68c023f0:	49454e49 7265204e 21726f72 00000a0a     INEIN error!....
68c02400:	746e6d2f 7369642f 6c2f616b 612f6269     /mnt/diska/lib/a
68c02410:	696c7070 6f732e62 00000000 4f525245     pplib.so....ERRO
68c02420:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
68c02430:	252d6425 64252c73 2d73252c 6c202d2d     %d-%s,%d,%s--- l
68c02440:	2064616f 6c707061 732e6269 6166206f     oad applib.so fa
68c02450:	64656c69 00000a2e 6f637061 6769666e     iled....apconfig
68c02460:	006f732e 6c5f6d66 5f656e69 635f6e69     .so.fm_line_in_c
68c02470:	6b636568 00000000 725f6d66 5f6c6165     heck....fm_real_
68c02480:	6f747561 6565735f 0000006b 615f6d66     auto_seek...fm_a
68c02490:	5f6f7475 6b656573 6174735f 665f7472     uto_seek_start_f
68c024a0:	5f716572 63656863 0000006b 6d5f6d66     req_check...fm_m
68c024b0:	675f7861 006e6961 7362696c 646e756f     ax_gain.libsound
68c024c0:	006f732e 4f525245 72652852 3d6f6e72     .so.ERROR(errno=
68c024d0:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
68c024e0:	2d73252c 6d202d2d 61206d6d 706f2069     ,%s--- mmm ai op
68c024f0:	65206e65 726f7272 0000000a 4f525245     en error....ERRO
68c02500:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
68c02510:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
68c02520:	206e6570 64206d66 63697665 69662065     pen fm device fi
68c02530:	6520656c 726f7272 00000a0a 4f525245     le error....ERRO
68c02540:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
68c02550:	252d6425 64252c73 2d73252c 6f202d2d     %d-%s,%d,%s--- o
68c02560:	206e6570 7362696c 646e756f 206f732e     pen libsound.so 
68c02570:	6f727265 00000a72 7665642f 006d662f     error.../dev/fm.
68c02580:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
68c02590:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
68c025a0:	73202d2d 66207465 6f76206d 656d756c     -- set fm volume
68c025b0:	646f6d20 61662065 64656c69 0000000a      mode failed....
68c025c0:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
68c025d0:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
68c025e0:	6f202d2d 206e6570 64206d66 63697665     -- open fm devic
68c025f0:	72652065 00000a72 4f525245 72652852     e err...ERROR(er
68c02600:	3d6f6e72 2d296425 3a646970 252d6425     rno=%d)-pid:%d-%
68c02610:	64252c73 2d73252c 6f202d2d 206e6570     s,%d,%s--- open 
68c02620:	6f637061 6769666e 62696c20 72726520     apconfig lib err
68c02630:	00000a21 4f525245 72652852 3d6f6e72     !...ERROR(errno=
68c02640:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
68c02650:	2d73252c 63202d2d 65736f6c 6e6f6320     ,%s--- close con
68c02660:	20676966 2062696c 21727265 0000000a     fig lib err!....
68c02670:	4f525245 72652852 3d6f6e72 2d296425     ERROR(errno=%d)-
68c02680:	3a646970 252d6425 64252c73 2d73252c     pid:%d-%s,%d,%s-
68c02690:	67202d2d 43207465 465f4746 55415f4d     -- get CFG_FM_AU
68c026a0:	535f4f54 5f4b4545 52415453 52465f54     TO_SEEK_START_FR
68c026b0:	435f5145 4b434548 6e6f6320 20676966     EQ_CHECK config 
68c026c0:	6f727265 0a0a2172 00000000 4f525245     error!......ERRO
68c026d0:	72652852 3d6f6e72 2d296425 3a646970     R(errno=%d)-pid:
68c026e0:	252d6425 64252c73 2d73252c 67202d2d     %d-%s,%d,%s--- g
68c026f0:	43207465 465f4746 414d5f4d 41475f58     et CFG_FM_MAX_GA
68c02700:	63204e49 69666e6f 72652067 21726f72     IN config error!
68c02710:	00000a0a 4f525245 72652852 3d6f6e72     ....ERROR(errno=
68c02720:	2d296425 3a646970 252d6425 64252c73     %d)-pid:%d-%s,%d
68c02730:	2d73252c 67202d2d 43207465 465f4746     ,%s--- get CFG_F
68c02740:	45525f4d 415f4c41 5f4f5455 4b454553     M_REAL_AUTO_SEEK
68c02750:	6e6f6320 20676966 6f727265 0a0a2172      config error!..
68c02760:	00000000 6362696c 2e73665f 00006f73     ....libc_fs.so..
68c02770:	6362696c 2e73665f 6f206f73 206e6570     libc_fs.so open 
68c02780:	6f727265 00000a72 6f727265 25202172     error...error! %
68c02790:	64252c73 b7dece3a b5d2d5a8 697028bd     s,%d:........(pi
68c027a0:	253d3d64 c4b52964 ccb3f8bd b9b9e1bd     d==%d)..........
68c027b0:	000ae5cc 6f727265 25202172 64252c73     ....error! %s,%d
68c027c0:	b3f8bd3a bdb4b4cc b0a7caa8 727265dc     :............err
68c027d0:	253d6f6e 00000a64 6f727265 25202172     no=%d...error! %
68c027e0:	64252c73 b4d1d23a cfbdb5ef d6b3cdb5     s,%d:...........
68c027f0:	b5d6b3a7 b4eed7c4 b3f8bdf3 0afdcacc     ................
68c02800:	                                         .

Disassembly of section .fini:

68c02804 <_fini>:
68c02804:	27bdffe0 	addiu	sp,sp,-32
68c02808:	afbf0014 	sw	ra,20(sp)
68c0280c:	0e30066e 	jal	68c019b8 <__do_global_dtors_aux>
68c02810:	00000000 	nop
68c02814:	8fbf0014 	lw	ra,20(sp)
68c02818:	27bd0020 	addiu	sp,sp,32
68c0281c:	03e00008 	jr	ra
68c02820:	00000000 	nop
