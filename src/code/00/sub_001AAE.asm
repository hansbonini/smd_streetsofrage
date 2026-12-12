; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001AAE: 001AAE-001ACA (confirmed: executed in the CDL runs)

sub_001AAE:
		subq.b  #$01,$000D(a0)
		bne.s   loc_001AC8
		addq.b  #$02,$0030(a0)
		moveq.l #$04,d0
		cmpi.b  #$01,$0050(a0)
		beq.s   loc_001AC4
		moveq.l #$06,d0
loc_001AC4:
		jmp     sub_001C2E(pc)
loc_001AC8:
		rts
