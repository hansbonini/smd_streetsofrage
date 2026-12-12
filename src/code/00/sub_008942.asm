; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008942: 008942-00898E (traced: reached by the static sweep)

sub_008942:
		lea     data_0089A8(pc),a1
loc_008946:
		move.w  ($F91A).w,d0
		cmpi.w  #$0007,d0
		bne.s   loc_00897A
		move.w  ($F912).w,d0
		moveq.l #$00,d1
		move.b  $04(a1,d0.w),d1
		addi.w  #$07C0,d1
		move.w  d1,($F918).w
		move.w  (a1)+,d1
		add.w   d0,d0
		add.w   d0,d1
		move.w  d1,($F914).w
		move.w  (a1),($F916).w
		subq.w  #$0002,($F910).w
		addq.w  #$0001,($F912).w
		moveq.l #$00,d0
loc_00897A:
		muls.w  #$0222,d0
		move.w  d0,($F462).w
		addq.w  #$0001,($F91A).w
		move.b  #$01,($FA01).w
		rts
