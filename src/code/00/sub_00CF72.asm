; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CF72: 00CF72-00CF96 (confirmed: executed in the CDL runs)

sub_00CF72:
		tst.b   $0058(a0)
		beq.s   loc_00CF94
		move.l  #$006A0001,d0
		jsr     sub_012B0A(pc)
		move.b  #$01,$0058(a1)
		movea.w #$F418,a1
		jsr     sub_00CFA4(pc)
		jmp     sub_012B02(pc)
loc_00CF94:
		rts
