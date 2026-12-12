; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010296: 010296-0102F2 (confirmed: executed in the CDL runs)

sub_010296:
		btst.b  #$03,$0031(a0)
		bne.s   loc_0102BC
		movea.w $003E(a0),a1
		btst.b  #$02,$0031(a1)
		beq.s   loc_0102E0
		bset.b  #$03,$0031(a0)
		move.w  #$FFFF,$0024(a0)
		moveq.l #$CA,d7
		jsr     sub_01069E(pc)
loc_0102BC:
		subq.b  #$01,$0050(a0)
		bne.s   loc_0102E2
		tst.b   $0040(a0)
		bne.w   loc_009E3E
		movea.w $003E(a0),a1
		bset.b  #$01,$0031(a1)
		bclr.b  #$03,$0001(a0)
		move.w  #$0400,$0030(a0)
loc_0102E0:
		rts
loc_0102E2:
		tst.b   $0040(a0)
		beq.s   loc_0102E0
		bset.b  #$07,$0001(a0)
		jmp     sub_00B21E(pc)
