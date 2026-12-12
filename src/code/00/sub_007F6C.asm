; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007F6C: 007F6C-007F9C (confirmed: executed in the CDL runs)

sub_007F6C:
		lea     data_007FA4(pc),a0
		lea     ($00C00004).l,a1
		move.w  #$8000,d0
		moveq.l #$12,d7
loc_007F7C:
		move.b  (a0)+,d0
		move.w  d0,(a1)
		addi.w  #$0100,d0
		dbf     d7,loc_007F7C
		moveq.l #$00,d0
		btst.b  #$06,($FF44).w
		beq.s   loc_007F94
		moveq.l #$04,d0
loc_007F94:
		move.l  data_007F9C(pc,d0.w),($FF46).w
		rts
