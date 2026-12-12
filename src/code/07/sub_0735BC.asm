; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0735BC: 0735BC-0735D6 (confirmed: executed in the CDL runs)

sub_0735BC:
		move.b  (a4)+,d3
		tst.b   ($00FFF008).l
		bmi.w   loc_0735FA
		tst.b   ($00FFF002).l
		bne.s   loc_0735FA
		add.b   $000A(a3),d3
		bra.s   loc_0735EA
