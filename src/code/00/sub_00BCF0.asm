; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BCF0: 00BCF0-00BD10 (traced: reached by the static sweep)

sub_00BCF0:
		cmpi.w  #$0078,$0018(a0)
		bhi.s   loc_00BCFC
		jmp     sub_00B20E(pc)
loc_00BCFC:
		move.l  #$008B0001,d0
		jsr     sub_012B0A(pc)
		move.b  #$01,$005A(a1)
		jmp     sub_012B02(pc)
