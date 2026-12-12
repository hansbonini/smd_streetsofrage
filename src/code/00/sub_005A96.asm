; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005A96: 005A96-005ACC (confirmed: executed in the CDL runs)

sub_005A96:
		addi.l  #$FFFEA000,$001C(a0)
		jsr     sub_00B20E(pc)
		move.w  ($E002).w,d0
		addi.w  #$0080,d0
		cmp.w   $0010(a0),d0
		bge.s   loc_005ACA
		moveq.l #$AE,d7
		jsr     sub_005976(pc)
		addq.b  #$01,$0030(a0)
		move.w  #$0014,$0052(a0)
		movea.w $0050(a0),a1
		bclr.b  #$02,$0001(a1)
loc_005ACA:
		rts
