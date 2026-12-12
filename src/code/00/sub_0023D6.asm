; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0023D6: 0023D6-0023F8 (confirmed: executed in the CDL runs)

sub_0023D6:
		jsr     sub_0039E8(pc)
		cmpi.b  #$04,$000A(a0)
		bne.s   loc_0023F6
		addq.b  #$08,$0030(a0)
		move.b  #$02,$000D(a0)
		subq.b  #$01,$000A(a0)
		move.b  #$01,$0051(a0)
loc_0023F6:
		rts
