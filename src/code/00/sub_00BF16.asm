; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BF16: 00BF16-00BF76 (traced: reached by the static sweep)

sub_00BF16:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00BF28
		move.w  #$0004,$0054(a0)
		moveq.l #$01,d6
		jmp     loc_00BF2A(pc)
loc_00BF28:
		rts
loc_00BF2A:
		moveq.l #$00,d0
		moveq.l #$00,d1
		move.w  $0050(a0),d0
loc_00BF32:
		lea     ($00FF0000).l,a1
		move.b  #$F0,d7
		btst.l  #$00,d0
		beq.s   loc_00BF44
		not.b   d7
loc_00BF44:
		move.w  d0,d1
		lsr.w   #$01,d1
		adda.w  d1,a1
		tst.w   d6
		bne.s   loc_00BF58
		move.b  (a1),d1
		and.b   d7,d1
		or.b    d1,$0620(a1)
		bra.s   loc_00BF62
loc_00BF58:
		move.b  $0620(a1),d1
		not.b   d7
		and.b   d7,$0620(a1)
loc_00BF62:
		addi.w  #$003D,d0
		cmpi.w  #$0C40,d0
		blt.s   loc_00BF32
		subi.w  #$0C40,d0
		move.w  d0,$0050(a0)
		rts
