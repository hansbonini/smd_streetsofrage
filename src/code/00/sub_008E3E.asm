; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008E3E: 008E3E-008E62 (traced: reached by the static sweep)

sub_008E3E:
		bset.b  #$01,$0001(a0)
		move.w  ($F90C).w,d0
		lsl.w   #$02,d0
		movea.l data_008E62(pc,d0.w),a1
		move.w  data_008E6E(pc,d0.w),$0010(a0)
		move.w  data_008E70(pc,d0.w),$0018(a0)
		move.w  #$4100,d1
		jmp     sub_00B1D6(pc)
