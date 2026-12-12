; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F996: 00F996-00F9B6 (traced: reached by the static sweep)

sub_00F996:
		move.w  ($E002).w,d0
		addi.w  #$00A0,d0
		moveq.l #$00,d2
		cmp.w   $0010(a0),d0
		blt.s   loc_00F9A8
		moveq.l #$01,d2
loc_00F9A8:
		cmp.b   $0077(a0),d2
		beq.s   loc_00F9B4
		move.w  #$1000,$0030(a0)
loc_00F9B4:
		rts
