; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001FE8: 001FE8-002000 (confirmed: executed in the CDL runs)

sub_001FE8:
		subq.b  #$01,$000D(a0)
		bne.s   loc_001FFE
		move.b  $0030(a0),d0
		andi.w  #$00FE,d0
		subi.b  #$12,d0
		jmp     sub_002EE8(pc)
loc_001FFE:
		rts
