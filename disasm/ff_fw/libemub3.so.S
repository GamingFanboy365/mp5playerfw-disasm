# libemub3.so
# sha256 96abfbf3a950ece91e1e1502cb4beda891ec361f696da6d0bd5f8c0f846c0fd6
# architecture: mips:isa32r2, flags 0x00000002:
# EXEC_P
# start address 0x52000000
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  52000000  52000000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         00000118  52000020  52000020  00000094  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  52000138  52000138  000001ac  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        0000000c  52001000  52001000  000001cc  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  5200100c  5200100c  000001d8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         00000000  52001018  52001018  000001e4  2**0
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .bss          003f3800  52001018  52001018  000001e4  2**2
#                   ALLOC
#   7 .reginfo      00000018  00000000  00000000  000001e4  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   8 .mdebug.abi32 00000000  00000000  00000000  000001fc  2**0
#                   CONTENTS, READONLY



Disassembly of section .init:

52000000 <.init>:
52000000:	27bdffe0 	addiu	sp,sp,-32
52000004:	afbf0014 	sw	ra,20(sp)
52000008:	0c800034 	jal	0x520000d0
5200000c:	00000000 	nop
52000010:	8fbf0014 	lw	ra,20(sp)
52000014:	27bd0020 	addiu	sp,sp,32
52000018:	03e00008 	jr	ra
5200001c:	00000000 	nop

Disassembly of section .text:

52000020 <.text>:
52000020:	27bdfff8 	addiu	sp,sp,-8
52000024:	afbe0000 	sw	s8,0(sp)
52000028:	03a0f021 	move	s8,sp
5200002c:	00001021 	move	v0,zero
52000030:	03c0e821 	move	sp,s8
52000034:	8fbe0000 	lw	s8,0(sp)
52000038:	27bd0008 	addiu	sp,sp,8
5200003c:	03e00008 	jr	ra
52000040:	00000000 	nop
52000044:	27bdfff8 	addiu	sp,sp,-8
52000048:	afbe0000 	sw	s8,0(sp)
5200004c:	03a0f021 	move	s8,sp
52000050:	00001021 	move	v0,zero
52000054:	03c0e821 	move	sp,s8
52000058:	8fbe0000 	lw	s8,0(sp)
5200005c:	27bd0008 	addiu	sp,sp,8
52000060:	03e00008 	jr	ra
52000064:	00000000 	nop
52000068:	27bdffe0 	addiu	sp,sp,-32
5200006c:	afbf001c 	sw	ra,28(sp)
52000070:	afbe0018 	sw	s8,24(sp)
52000074:	03a0f021 	move	s8,sp
52000078:	3c025200 	lui	v0,0x5200
5200007c:	24421010 	addiu	v0,v0,4112
52000080:	afc20010 	sw	v0,16(s8)
52000084:	8fc20010 	lw	v0,16(s8)
52000088:	8c420000 	lw	v0,0(v0)
5200008c:	1040000a 	beqz	v0,0x520000b8
52000090:	00000000 	nop
52000094:	8fc20010 	lw	v0,16(s8)
52000098:	8c420000 	lw	v0,0(v0)
5200009c:	0040f809 	jalr	v0
520000a0:	00000000 	nop
520000a4:	8fc20010 	lw	v0,16(s8)
520000a8:	24420004 	addiu	v0,v0,4
520000ac:	afc20010 	sw	v0,16(s8)
520000b0:	1000fff4 	b	0x52000084
520000b4:	00000000 	nop
520000b8:	03c0e821 	move	sp,s8
520000bc:	8fbf001c 	lw	ra,28(sp)
520000c0:	8fbe0018 	lw	s8,24(sp)
520000c4:	27bd0020 	addiu	sp,sp,32
520000c8:	03e00008 	jr	ra
520000cc:	00000000 	nop
520000d0:	27bdffe0 	addiu	sp,sp,-32
520000d4:	afbf001c 	sw	ra,28(sp)
520000d8:	afbe0018 	sw	s8,24(sp)
520000dc:	03a0f021 	move	s8,sp
520000e0:	3c025200 	lui	v0,0x5200
520000e4:	24421004 	addiu	v0,v0,4100
520000e8:	afc20010 	sw	v0,16(s8)
520000ec:	8fc20010 	lw	v0,16(s8)
520000f0:	8c420000 	lw	v0,0(v0)
520000f4:	1040000a 	beqz	v0,0x52000120
520000f8:	00000000 	nop
520000fc:	8fc20010 	lw	v0,16(s8)
52000100:	8c420000 	lw	v0,0(v0)
52000104:	0040f809 	jalr	v0
52000108:	00000000 	nop
5200010c:	8fc20010 	lw	v0,16(s8)
52000110:	24420004 	addiu	v0,v0,4
52000114:	afc20010 	sw	v0,16(s8)
52000118:	1000fff4 	b	0x520000ec
5200011c:	00000000 	nop
52000120:	03c0e821 	move	sp,s8
52000124:	8fbf001c 	lw	ra,28(sp)
52000128:	8fbe0018 	lw	s8,24(sp)
5200012c:	27bd0020 	addiu	sp,sp,32
52000130:	03e00008 	jr	ra
52000134:	00000000 	nop

Disassembly of section .fini:

52000138 <.fini>:
52000138:	27bdffe0 	addiu	sp,sp,-32
5200013c:	afbf0014 	sw	ra,20(sp)
52000140:	0c80001a 	jal	0x52000068
52000144:	00000000 	nop
52000148:	8fbf0014 	lw	ra,20(sp)
5200014c:	27bd0020 	addiu	sp,sp,32
52000150:	03e00008 	jr	ra
52000154:	00000000 	nop
