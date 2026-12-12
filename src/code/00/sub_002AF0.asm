; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002AF0: 002AF0-002B10 (confirmed: executed in the CDL runs)

sub_002AF0:
		jsr     sub_0039E8(pc)
		subq.b  #$01,$0041(a0)
		bne.s   loc_002B0E
		bclr.b  #$01,$0059(a0)
		clr.b   $0060(a0)
		clr.w   $005E(a0)
		moveq.l #$02,d0
		jmp     sub_002EE8(pc)
loc_002B0E:
		rts
