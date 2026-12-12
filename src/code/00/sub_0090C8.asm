; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0090C8: 0090C8-009102 (confirmed: executed in the CDL runs)

sub_0090C8:
		tst.b   ($B858).w
		beq.s   loc_0090FE
		lea     ($B800).w,a0
		jsr     (sub_012B02).l
		move.w  ($FF48).w,($00C00004).l
		move.w  #$2500,sr
		jsr     sub_00B558(pc)
		move.w  ($FF46).w,($00C00004).l
		move.w  #$2700,sr
		move.w  #$012C,($FA10).w
		addq.w  #$0002,($FF00).w
loc_0090FE:
		jmp     loc_00AE8E(pc)
