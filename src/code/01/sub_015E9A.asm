; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015E9A: 015E9A-015EDA (traced: reached by the static sweep)

sub_015E9A:
		lea     (data_02F44E).l,a6
		move.l  $0018(a0),$004C(a0)
		jsr     sub_017F2E(pc)
		jsr     sub_016294(pc)
		move.w  a1,$0064(a0)
		move.l  #$FFFF0000,$001C(a0)
		move.b  #$0C,$0001(a0)
		jsr     sub_017EDC(pc)
		move.b  $004A(a0),$0034(a0)
		lea     (SpriteMap_02E44A).l,a1
		move.w  #$225C,d1
		jmp     (sub_00B1D6).l
