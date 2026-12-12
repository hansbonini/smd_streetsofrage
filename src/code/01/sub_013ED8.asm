; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013ED8: 013ED8-013EFC (traced: reached by the static sweep)

sub_013ED8:
		jsr     (sub_00AA22).l
		bne.s   loc_013EE2
		rts
loc_013EE2:
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_013EEE
		move.w  a1,$005C(a0)
loc_013EEE:
		move.w  d7,d5
		subq.b  #$01,d5
		add.w   d5,d5
		move.w  jtbl_013EFC(pc,d5.w),d5
		jmp     jtbl_013EFC(pc,d5.w)
