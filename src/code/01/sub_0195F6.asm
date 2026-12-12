; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0195F6: 0195F6-019646 (confirmed: executed in the CDL runs)

sub_0195F6:
		move.w  d0,-(a7)
		moveq.l #$40,d0
		cmpi.w  #$0004,($FF02).w
		bcs.s   loc_01961C
		moveq.l #$50,d0
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_019610
		moveq.l #$60,d0
		bra.s   loc_019626
loc_019610:
		cmpi.w  #$0005,($FF04).w
		bcs.s   loc_019626
		moveq.l #$50,d0
		bra.s   loc_019626
loc_01961C:
		cmpi.w  #$0003,($FF04).w
		bcs.s   loc_019626
		moveq.l #$50,d0
loc_019626:
		move.w  d0,($FB00).w
		move.w  (a7)+,d0
		movem.l a1,-(a7)
		move.w  #$005A,($FB58).w
		lea     ($FB01).w,a6
		jsr     (sub_010CCC).l
		movem.l (a7)+,a1
		rts
