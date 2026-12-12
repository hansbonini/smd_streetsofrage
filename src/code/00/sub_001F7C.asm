; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001F7C: 001F7C-001F8E (confirmed: executed in the CDL runs)

sub_001F7C:
		clr.l   $0024(a0)
		subq.b  #$01,$000D(a0)
		bne.w   loc_002CD2
		moveq.l #$04,d0
		jmp     sub_002EE8(pc)
