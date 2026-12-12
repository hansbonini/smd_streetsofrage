; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001ACA: 001ACA-001AF6 (confirmed: executed in the CDL runs)

sub_001ACA:
		jsr     sub_0039E8(pc)
		moveq.l #$02,d0
		cmpi.b  #$01,$0050(a0)
		bne.s   loc_001ADA
		moveq.l #$0B,d0
loc_001ADA:
		cmp.b   $000A(a0),d0
		bne.s   loc_001AF4
		subq.b  #$02,$0030(a0)
		moveq.l #$00,d0
		cmpi.b  #$01,$0050(a0)
		beq.s   loc_001AF0
		moveq.l #$02,d0
loc_001AF0:
		jmp     sub_001C2E(pc)
loc_001AF4:
		rts
