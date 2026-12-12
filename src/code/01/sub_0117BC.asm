; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0117BC: 0117BC-0117EC (traced: reached by the static sweep)

sub_0117BC:
		cmpa.w  #$B800,a0
		bne.s   loc_0117CA
		moveq.l #$00,d0
		lea     data_0117EC(pc),a3
		bra.s   loc_0117D0
loc_0117CA:
		moveq.l #$34,d0
		lea     data_0117F4(pc),a3
loc_0117D0:
		lea     ($00FF600A).l,a4
		lea     $00(a4,d0.w),a4
		move.w  (a3)+,d7
		move.w  (a3)+,d1
loc_0117DE:
		moveq.l #$00,d0
		move.b  (a3)+,d0
		add.w   d1,d0
		move.w  d0,(a4)+
		dbf     d7,loc_0117DE
		rts
