; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001FC0: 001FC0-001FDC (confirmed: executed in the CDL runs)

sub_001FC0:
		subq.b  #$01,$000D(a0)
		bne.s   loc_001FDA
		moveq.l #$00,d0
		move.b  $0030(a0),d0
		addq.b  #$02,d0
		jsr     sub_002EF2(pc)
		jsr     sub_003832(pc)
		jmp     sub_00384E(pc)
loc_001FDA:
		rts
