; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018970: 018970-0189A4 (traced: reached by the static sweep)

sub_018970:
		lea     ($FF14).w,a4
		lea     ($FC40).w,a5
		bsr.s   sub_0189A4
		lea     ($FC44).w,a5
		bsr.s   sub_0189A4
		lea     ($FC48).w,a5
		bsr.s   sub_0189A4
		cmpi.w  #$0007,($FF02).w
		bne.w   loc_0188EA
		move.w  #$06C0,($00FF6054).l
		move.w  #$06C1,($00FF60A4).l
		lea     ($FC50).w,a5
