; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008A0C: 008A0C-008A4C (traced: reached by the static sweep)

sub_008A0C:
		lea     data_0089A8(pc),a1
loc_008A10:
		move.w  ($F462).w,d0
		subi.w  #$0222,d0
		bne.s   loc_008A40
		move.w  ($F912).w,d0
		moveq.l #$00,d1
		move.w  #$07C0,($F918).w
		move.w  (a1)+,d1
		add.w   d0,d0
		add.w   d0,d1
		move.w  d1,($F914).w
		move.w  (a1),($F916).w
		subq.w  #$0002,($F910).w
		addq.w  #$0001,($F912).w
		move.w  #$0EEE,d0
loc_008A40:
		move.w  d0,($F462).w
		move.b  #$01,($FA01).w
		rts
