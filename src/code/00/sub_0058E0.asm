; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0058E0: 0058E0-005904 (traced: reached by the static sweep)

sub_0058E0:
		lea     ($00FF6064).l,a2
		cmpa.w  #$B800,a0
		beq.s   loc_0058F0
		lea     $0034(a2),a2
loc_0058F0:
		adda.w  $0060(a0),a2
		move.w  $0062(a0),d0
		move.b  data_005904(pc,d0.w),d0
		addi.w  #$07C0,d0
		move.w  d0,(a2)
		rts
