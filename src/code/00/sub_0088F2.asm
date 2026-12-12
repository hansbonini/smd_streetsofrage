; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0088F2: 0088F2-008942 (traced: reached by the static sweep)

sub_0088F2:
		lea     data_0089A8(pc),a1
loc_0088F6:
		move.w  ($F912).w,d0
		moveq.l #$00,d1
		move.b  $04(a1,d0.w),d1
		cmpi.b  #$FE,d1
		beq.s   loc_008938
		cmpi.b  #$FF,d1
		beq.s   loc_008938
		cmpi.b  #$00,d1
		bne.s   loc_008918
		addq.w  #$0001,($F912).w
		bra.s   loc_0088F6
loc_008918:
		addi.w  #$67C0,d1
		move.w  d1,($F918).w
		move.w  (a1)+,d1
		add.w   d0,d0
		add.w   d0,d1
		move.w  d1,($F914).w
		move.w  (a1),($F916).w
		clr.w   ($F91A).w
		addq.w  #$0002,($F910).w
		rts
loc_008938:
		addq.w  #$0004,($F910).w
		clr.w   ($F912).w
		rts
