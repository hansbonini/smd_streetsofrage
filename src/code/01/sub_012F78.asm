; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012F78: 012F78-012F92 (traced: reached by the static sweep)

sub_012F78:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_012F90
		jsr     (sub_004D40).l
		move.b  #$00,$000A(a0)
		move.b  #$01,$0030(a0)
loc_012F90:
		rts
