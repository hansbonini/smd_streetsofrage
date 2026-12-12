; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01750A: 01750A-01753A (traced: reached by the static sweep)

sub_01750A:
		lea     (data_02F4DE).l,a6
		move.l  $0018(a0),$004C(a0)
		jsr     sub_017F2E(pc)
		bsr.s   sub_01753A
		move.w  a1,$0064(a0)
		move.b  #$0C,$0001(a0)
		jsr     sub_017EDC(pc)
		lea     (SpriteMap_02EF62).l,a1
		move.w  #$225C,d1
		jmp     (sub_00B1D6).l
