; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001F8E: 001F8E-001FB0 (confirmed: executed in the CDL runs)

sub_001F8E:
		clr.l   $0024(a0)
		jsr     sub_0039E8(pc)
		moveq.l #$02,d0
		cmpi.b  #$01,$0050(a0)
		bne.s   loc_001FA2
		moveq.l #$0B,d0
loc_001FA2:
		cmp.b   $000A(a0),d0
		bne.w   loc_002CD2
		moveq.l #$02,d0
		jmp     sub_002EE8(pc)
