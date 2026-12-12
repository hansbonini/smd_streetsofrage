; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0154E0: 0154E0-015504 (traced: reached by the static sweep)

sub_0154E0:
		jsr     (sub_00AA22).l
		bne.s   loc_0154EA
		rts
loc_0154EA:
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_0154F6
		move.w  a1,$005C(a0)
loc_0154F6:
		move.w  d7,d5
		subq.b  #$01,d5
		add.w   d5,d5
		move.w  jtbl_015504(pc,d5.w),d5
		jmp     jtbl_015504(pc,d5.w)
