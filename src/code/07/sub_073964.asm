; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073964: 073964-073980 (confirmed: executed in the CDL runs)

sub_073964:
		btst.b  #$02,(a3)
		bne.s   loc_0739AA
		btst.b  #$01,(a3)
		bne.s   loc_0739AA
		move.w  $0010(a3),d4
		btst.b  #$03,(a3)
		beq.s   loc_073988
		btst.b  #$05,(a3)
		beq.s   loc_073988
