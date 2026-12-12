; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016D0A: 016D0A-016D40 (traced: reached by the static sweep)

sub_016D0A:
		move.b  #$0C,$0001(a0)
		move.l  $0018(a0),$004C(a0)
		jsr     sub_017F2E(pc)
		bsr.s   sub_016D40
		move.w  a1,$0064(a0)
		move.b  #$0C,$0001(a0)
		jsr     sub_017EDC(pc)
		move.b  $004A(a0),$0034(a0)
		lea     (SpriteMap_02E8B4).l,a1
		move.w  #$225C,d1
		jmp     (sub_00B1D6).l
