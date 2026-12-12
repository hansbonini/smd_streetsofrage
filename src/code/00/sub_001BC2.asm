; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001BC2: 001BC2-001BDC (confirmed: executed in the CDL runs)

sub_001BC2:
		subq.b  #$01,$000D(a0)
		bne.s   loc_001BDA
		move.w  #$0012,$005E(a0)
		move.b  #$0E,$0030(a0)
		moveq.l #$02,d0
		jmp     sub_001C2E(pc)
loc_001BDA:
		rts
