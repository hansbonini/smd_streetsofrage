; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C956: 00C956-00C97A (confirmed: executed in the CDL runs)

sub_00C956:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00C978
		move.w  #$0014,$0054(a0)
		btst.b  #$00,$0001(a0)
		beq.s   loc_00C972
		andi.b  #$FE,$0001(a0)
		rts
loc_00C972:
		ori.b   #$01,$0001(a0)
loc_00C978:
		rts
