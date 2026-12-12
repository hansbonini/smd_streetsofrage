; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008E96: 008E96-008EAA (confirmed: executed in the CDL runs)

sub_008E96:
		subq.b  #$01,($F91C).w
		bne.s   loc_008EA8
		addq.w  #$0002,($F910).w
		addq.b  #$01,$0030(a0)
		moveq.l #$00,d0
		bra.s   loc_008E8E
loc_008EA8:
		rts
