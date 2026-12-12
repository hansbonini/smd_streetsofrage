; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0071EE: 0071EE-0071FE (confirmed: executed in the CDL runs)

sub_0071EE:
		move.w  #$0060,$0018(a0)
		lea     (SpriteMap_06D672).l,a1
		jmp     sub_006ABC(pc)
