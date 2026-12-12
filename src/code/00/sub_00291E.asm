; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00291E: 00291E-002944 (confirmed: executed in the CDL runs)

sub_00291E:
		jsr     sub_00354E(pc)
		subq.b  #$01,$0041(a0)
		beq.s   loc_00292A
		rts
loc_00292A:
		addq.b  #$01,$0040(a0)
		move.b  #$04,$0041(a0)
		moveq.l #$00,d0
		move.b  $0040(a0),d0
		add.w   d0,d0
		move.w  loc_00292A+$18(pc,d0.w),d0
		jmp     jtbl_002944(pc,d0.w)
