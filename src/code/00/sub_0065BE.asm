; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0065BE: 0065BE-0065DC (confirmed: executed in the CDL runs)

sub_0065BE:
		subq.w  #$0001,$0050(a0)
		bne.s   loc_0065DA
		bclr.b  #$00,$0001(a0)
		addq.b  #$01,$0030(a0)
		move.w  #$0010,$0024(a0)
		move.w  #$0003,$001C(a0)
loc_0065DA:
		rts
