; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0018FA: 0018FA-001916 (confirmed: executed in the CDL runs)

sub_0018FA:
		move.w  #$000A,$0018(a0)
		moveq.l #$00,d1
		lea     (SpriteMap_071EFC).l,a1
		cmpa.w  #$B800,a0
		beq.w   sub_000FE2
		jmp     (sub_00B1DA).l
