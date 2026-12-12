; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002972: 002972-002994 (confirmed: executed in the CDL runs)

sub_002972:
		andi.w  #$0002,$0008(a0)
		addi.w  #$0090,$0008(a0)
		move.b  #$01,$0051(a0)
		clr.w   $004C(a0)
		jsr     sub_003614(pc)
		addi.w  #$FFD8,$0018(a0)
		rts
