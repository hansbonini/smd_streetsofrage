; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0735D6: 0735D6-0735FC (confirmed: executed in the CDL runs)

sub_0735D6:
		move.b  (a4)+,d3
		tst.b   ($00FFF002).l
		bne.s   loc_0735FA
		tst.b   ($00FFF008).l
		bmi.w   loc_0735FA
loc_0735EA:
		move.b  d3,$000A(a3)
		ext.w   d3
		move.b  SoundVolumes+$4(pc,d3.w),$0009(a3)
		bra.w   sub_0736DA
loc_0735FA:
		rts
