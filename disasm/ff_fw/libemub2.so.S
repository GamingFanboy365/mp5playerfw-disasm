# libemub2.so
# sha256 0bb9950f7e8fef3a65873acdce1d3103c96499d11b1a9a308d6ab60510a0e113
# architecture: mips:isa32r2, flags 0x00000002:
# EXEC_P
# start address 0x51c00000
# Sections:
# Idx Name          Size      VMA       LMA       File off  Algn
#   0 .init         00000020  51c00000  51c00000  00000074  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   1 .text         00000118  51c00020  51c00020  00000094  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   2 .fini         00000020  51c00138  51c00138  000001ac  2**2
#                   CONTENTS, ALLOC, LOAD, READONLY, CODE
#   3 .ctors        0000000c  51c01000  51c01000  000001cc  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   4 .dtors        0000000c  51c0100c  51c0100c  000001d8  2**2
#                   CONTENTS, ALLOC, LOAD, DATA
#   5 .data         00000000  51c01018  51c01018  000001e4  2**0
#                   CONTENTS, ALLOC, LOAD, DATA
#   6 .bss          003f3800  51c01018  51c01018  000001e4  2**2
#                   ALLOC
#   7 .reginfo      00000018  00000000  00000000  000001e4  2**2
#                   CONTENTS, READONLY, LINK_ONCE_SAME_SIZE
#   8 .mdebug.abi32 00000000  00000000  00000000  000001fc  2**0
#                   CONTENTS, READONLY



Disassembly of section .init:

51c00000 <.init>:
51c00000:	27bdffe0 	addiu	sp,sp,-32
51c00004:	afbf0014 	sw	ra,20(sp)
51c00008:	0c700034 	jal	0x51c000d0
51c0000c:	00000000 	nop
51c00010:	8fbf0014 	lw	ra,20(sp)
51c00014:	27bd0020 	addiu	sp,sp,32
51c00018:	03e00008 	jr	ra
51c0001c:	00000000 	nop

Disassembly of section .text:

51c00020 <.text>:
51c00020:	27bdfff8 	addiu	sp,sp,-8
51c00024:	afbe0000 	sw	s8,0(sp)
51c00028:	03a0f021 	move	s8,sp
51c0002c:	00001021 	move	v0,zero
51c00030:	03c0e821 	move	sp,s8
51c00034:	8fbe0000 	lw	s8,0(sp)
51c00038:	27bd0008 	addiu	sp,sp,8
51c0003c:	03e00008 	jr	ra
51c00040:	00000000 	nop
51c00044:	27bdfff8 	addiu	sp,sp,-8
51c00048:	afbe0000 	sw	s8,0(sp)
51c0004c:	03a0f021 	move	s8,sp
51c00050:	00001021 	move	v0,zero
51c00054:	03c0e821 	move	sp,s8
51c00058:	8fbe0000 	lw	s8,0(sp)
51c0005c:	27bd0008 	addiu	sp,sp,8
51c00060:	03e00008 	jr	ra
51c00064:	00000000 	nop
51c00068:	27bdffe0 	addiu	sp,sp,-32
51c0006c:	afbf001c 	sw	ra,28(sp)
51c00070:	afbe0018 	sw	s8,24(sp)
51c00074:	03a0f021 	move	s8,sp
51c00078:	3c0251c0 	lui	v0,0x51c0
51c0007c:	24421010 	addiu	v0,v0,4112
51c00080:	afc20010 	sw	v0,16(s8)
51c00084:	8fc20010 	lw	v0,16(s8)
51c00088:	8c420000 	lw	v0,0(v0)
51c0008c:	1040000a 	beqz	v0,0x51c000b8
51c00090:	00000000 	nop
51c00094:	8fc20010 	lw	v0,16(s8)
51c00098:	8c420000 	lw	v0,0(v0)
51c0009c:	0040f809 	jalr	v0
51c000a0:	00000000 	nop
51c000a4:	8fc20010 	lw	v0,16(s8)
51c000a8:	24420004 	addiu	v0,v0,4
51c000ac:	afc20010 	sw	v0,16(s8)
51c000b0:	1000fff4 	b	0x51c00084
51c000b4:	00000000 	nop
51c000b8:	03c0e821 	move	sp,s8
51c000bc:	8fbf001c 	lw	ra,28(sp)
51c000c0:	8fbe0018 	lw	s8,24(sp)
51c000c4:	27bd0020 	addiu	sp,sp,32
51c000c8:	03e00008 	jr	ra
51c000cc:	00000000 	nop
51c000d0:	27bdffe0 	addiu	sp,sp,-32
51c000d4:	afbf001c 	sw	ra,28(sp)
51c000d8:	afbe0018 	sw	s8,24(sp)
51c000dc:	03a0f021 	move	s8,sp
51c000e0:	3c0251c0 	lui	v0,0x51c0
51c000e4:	24421004 	addiu	v0,v0,4100
51c000e8:	afc20010 	sw	v0,16(s8)
51c000ec:	8fc20010 	lw	v0,16(s8)
51c000f0:	8c420000 	lw	v0,0(v0)
51c000f4:	1040000a 	beqz	v0,0x51c00120
51c000f8:	00000000 	nop
51c000fc:	8fc20010 	lw	v0,16(s8)
51c00100:	8c420000 	lw	v0,0(v0)
51c00104:	0040f809 	jalr	v0
51c00108:	00000000 	nop
51c0010c:	8fc20010 	lw	v0,16(s8)
51c00110:	24420004 	addiu	v0,v0,4
51c00114:	afc20010 	sw	v0,16(s8)
51c00118:	1000fff4 	b	0x51c000ec
51c0011c:	00000000 	nop
51c00120:	03c0e821 	move	sp,s8
51c00124:	8fbf001c 	lw	ra,28(sp)
51c00128:	8fbe0018 	lw	s8,24(sp)
51c0012c:	27bd0020 	addiu	sp,sp,32
51c00130:	03e00008 	jr	ra
51c00134:	00000000 	nop

Disassembly of section .fini:

51c00138 <.fini>:
51c00138:	27bdffe0 	addiu	sp,sp,-32
51c0013c:	afbf0014 	sw	ra,20(sp)
51c00140:	0c70001a 	jal	0x51c00068
51c00144:	00000000 	nop
51c00148:	8fbf0014 	lw	ra,20(sp)
51c0014c:	27bd0020 	addiu	sp,sp,32
51c00150:	03e00008 	jr	ra
51c00154:	00000000 	nop
