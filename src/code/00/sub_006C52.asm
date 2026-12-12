; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006C52: 006C52-006C66 (confirmed: executed in the CDL runs)

sub_006C52:
		subq.b  #$01,$0047(a0)
		bne.s   loc_006C64
		move.b  #$08,$0047(a0)
		move.b  #$04,$0030(a0)
loc_006C64:
		rts
