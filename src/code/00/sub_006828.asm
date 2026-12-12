; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006828: 006828-006856 (confirmed: executed in the CDL runs)

sub_006828:
		subq.b  #$01,$000D(a0)
		bne.s   loc_00683A
		subq.b  #$01,$0050(a0)
		bmi.s   loc_00683C
		bsr.s   sub_0067F8
		subq.b  #$02,$0030(a0)
loc_00683A:
		rts
loc_00683C:
		move.w  $0052(a0),d0
		move.w  ($E002).w,d1
		eor.w   d0,d1
		bne.w   sub_00B17E
		addq.b  #$01,$0030(a0)
		move.b  #$30,$000D(a0)
		rts
