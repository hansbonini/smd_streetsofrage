; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01893C: 01893C-018970 (traced: reached by the static sweep)

sub_01893C:
		lea     ($FF0C).w,a4
		lea     ($FC40).w,a5
		bsr.s   sub_0189A4
		lea     ($FC44).w,a5
		bsr.s   sub_0189A4
		lea     ($FC48).w,a5
		bsr.s   sub_0189A4
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_0188EA
		move.w  #$06C0,($00FF6020).l
		move.w  #$06C1,($00FF6070).l
		lea     ($FC4C).w,a5
		bra.s   sub_0189A4
