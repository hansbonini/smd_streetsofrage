; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0029AC: 0029AC-0029D0 (confirmed: executed in the CDL runs)

sub_0029AC:
		moveq.l #$20,d0
		btst.b  #$00,$0030(a0)
		bne.s   loc_0029B8
		neg.w   d0
loc_0029B8:
		add.w   d0,$0010(a0)
		addi.w  #$0020,$0018(a0)
		move.b  #$01,$000A(a0)
		move.b  #$01,$0051(a0)
		rts
