; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015898: 015898-0158B4 (traced: reached by the static sweep)

sub_015898:
		move.w  $0008(a0),d0
loc_01589C:
		moveq.l #$00,d1
		move.b  $0000(a0),d1
		subi.w  #$0055,d1
		add.w   d1,d1
		add.w   d1,d1
		movea.l data_0158B4(pc,d1.w),a1
		jmp     (sub_00B1A2).l
