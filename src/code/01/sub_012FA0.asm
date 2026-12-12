; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012FA0: 012FA0-012FBC (traced: reached by the static sweep)

sub_012FA0:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_012FB2
		move.b  #$00,$000A(a0)
		move.b  #$01,$0030(a0)
loc_012FB2:
		rts
loc_012FB4:
		lea     jtbl_012FBC(pc),a1
		jmp     sub_012B3C(pc)
