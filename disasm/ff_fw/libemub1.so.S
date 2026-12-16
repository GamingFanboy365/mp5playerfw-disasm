# libemub1.so
# sha256 b16abe31333ed35f38fb4e1194c53bcd75c599d88594adc20183ddeed7e187bf
# architecture: mips:isa32r2, flags 0x00000002:
# EXEC_P
# start address 0x51800000
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  51800000  51800000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         00000118  51800020  51800020  00000094  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  51800138  51800138  000001ac  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        0000000c  51801000  51801000  000001cc  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  5180100c  5180100c  000001d8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         00000000  51801018  51801018  000001e4  2**0
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .bss          003f3800  51801018  51801018  000001e4  2**2
#                   ALLOC
#   7 .reginfo      00000018  00000000  00000000  000001e4  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   8 .mdebug.abi32 00000000  00000000  00000000  000001fc  2**0
#                   CONTENTS, READONLY



Disassembly of section .init:

51800000 <.init>:
51800000:	27bdffe0 	addiu	sp,sp,-32
51800004:	afbf0014 	sw	ra,20(sp)
51800008:	0c600034 	jal	0x518000d0
5180000c:	00000000 	nop
51800010:	8fbf0014 	lw	ra,20(sp)
51800014:	27bd0020 	addiu	sp,sp,32
51800018:	03e00008 	jr	ra
5180001c:	00000000 	nop

Disassembly of section .text:

51800020 <.text>:
51800020:	27bdfff8 	addiu	sp,sp,-8
51800024:	afbe0000 	sw	s8,0(sp)
51800028:	03a0f021 	move	s8,sp
5180002c:	00001021 	move	v0,zero
51800030:	03c0e821 	move	sp,s8
51800034:	8fbe0000 	lw	s8,0(sp)
51800038:	27bd0008 	addiu	sp,sp,8
5180003c:	03e00008 	jr	ra
51800040:	00000000 	nop
51800044:	27bdfff8 	addiu	sp,sp,-8
51800048:	afbe0000 	sw	s8,0(sp)
5180004c:	03a0f021 	move	s8,sp
51800050:	00001021 	move	v0,zero
51800054:	03c0e821 	move	sp,s8
51800058:	8fbe0000 	lw	s8,0(sp)
5180005c:	27bd0008 	addiu	sp,sp,8
51800060:	03e00008 	jr	ra
51800064:	00000000 	nop
51800068:	27bdffe0 	addiu	sp,sp,-32
5180006c:	afbf001c 	sw	ra,28(sp)
51800070:	afbe0018 	sw	s8,24(sp)
51800074:	03a0f021 	move	s8,sp
51800078:	3c025180 	lui	v0,0x5180
5180007c:	24421010 	addiu	v0,v0,4112
51800080:	afc20010 	sw	v0,16(s8)
51800084:	8fc20010 	lw	v0,16(s8)
51800088:	8c420000 	lw	v0,0(v0)
5180008c:	1040000a 	beqz	v0,0x518000b8
51800090:	00000000 	nop
51800094:	8fc20010 	lw	v0,16(s8)
51800098:	8c420000 	lw	v0,0(v0)
5180009c:	0040f809 	jalr	v0
518000a0:	00000000 	nop
518000a4:	8fc20010 	lw	v0,16(s8)
518000a8:	24420004 	addiu	v0,v0,4
518000ac:	afc20010 	sw	v0,16(s8)
518000b0:	1000fff4 	b	0x51800084
518000b4:	00000000 	nop
518000b8:	03c0e821 	move	sp,s8
518000bc:	8fbf001c 	lw	ra,28(sp)
518000c0:	8fbe0018 	lw	s8,24(sp)
518000c4:	27bd0020 	addiu	sp,sp,32
518000c8:	03e00008 	jr	ra
518000cc:	00000000 	nop
518000d0:	27bdffe0 	addiu	sp,sp,-32
518000d4:	afbf001c 	sw	ra,28(sp)
518000d8:	afbe0018 	sw	s8,24(sp)
518000dc:	03a0f021 	move	s8,sp
518000e0:	3c025180 	lui	v0,0x5180
518000e4:	24421004 	addiu	v0,v0,4100
518000e8:	afc20010 	sw	v0,16(s8)
518000ec:	8fc20010 	lw	v0,16(s8)
518000f0:	8c420000 	lw	v0,0(v0)
518000f4:	1040000a 	beqz	v0,0x51800120
518000f8:	00000000 	nop
518000fc:	8fc20010 	lw	v0,16(s8)
51800100:	8c420000 	lw	v0,0(v0)
51800104:	0040f809 	jalr	v0
51800108:	00000000 	nop
5180010c:	8fc20010 	lw	v0,16(s8)
51800110:	24420004 	addiu	v0,v0,4
51800114:	afc20010 	sw	v0,16(s8)
51800118:	1000fff4 	b	0x518000ec
5180011c:	00000000 	nop
51800120:	03c0e821 	move	sp,s8
51800124:	8fbf001c 	lw	ra,28(sp)
51800128:	8fbe0018 	lw	s8,24(sp)
5180012c:	27bd0020 	addiu	sp,sp,32
51800130:	03e00008 	jr	ra
51800134:	00000000 	nop

Disassembly of section .fini:

51800138 <.fini>:
51800138:	27bdffe0 	addiu	sp,sp,-32
5180013c:	afbf0014 	sw	ra,20(sp)
51800140:	0c60001a 	jal	0x51800068
51800144:	00000000 	nop
51800148:	8fbf0014 	lw	ra,20(sp)
5180014c:	27bd0020 	addiu	sp,sp,32
51800150:	03e00008 	jr	ra
51800154:	00000000 	nop
