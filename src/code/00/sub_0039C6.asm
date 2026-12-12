; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0039C6: 0039C6-0039E8 (confirmed: executed in the CDL runs)

sub_0039C6:
		btst.b  #$00,$0059(a0)
		beq.s   loc_0039E6
		subq.b  #$01,$005C(a0)
		bne.s   loc_0039E6
		bclr.b  #$05,$0058(a0)
		bclr.b  #$04,$0058(a0)
		bclr.b  #$00,$0059(a0)
loc_0039E6:
		rts
