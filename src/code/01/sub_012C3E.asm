; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012C3E: 012C3E-012C5C (traced: reached by the static sweep)

sub_012C3E:
		bclr.b  #$00,($FA78).w
		bne.s   loc_012C48
		rts
loc_012C48:
		moveq.l #$00,d0
		move.b  ($FA78).w,d0
		lsr.b   #$04,d0
		subq.b  #$01,d0
		add.w   d0,d0
		move.w  jtbl_012C5C(pc,d0.w),d0
		jmp     jtbl_012C5C(pc,d0.w)
