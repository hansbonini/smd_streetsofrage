; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009406: 009406-00945A (confirmed: executed in the CDL runs)

sub_009406:
		move.w  d6,d0
		lea     (data_000A4E).l,a2
		move.b  $00(a2,d0.w),d0
		andi.b  #$7F,d0
		move.w  #$0130,d1
		lea     ($FA60).w,a2
loc_00941E:
		cmp.b   (a2)+,d0
		beq.s   loc_009428
		addi.w  #$012C,d1
		bra.s   loc_00941E
loc_009428:
		move.w  d6,d0
		lea     (data_000A5A).l,a2
		move.b  $00(a2,d0.w),d0
		bclr.l  #$07,d0
		bne.s   loc_009454
		add.b   $0049(a0),d0
		lea     ($FA6A).w,a2
		move.w  #$2000,d2
		cmp.b   (a2)+,d0
		beq.s   loc_009450
		move.w  #$4000,d2
		cmp.b   (a2),d0
loc_009450:
		add.w   d2,d1
		rts
loc_009454:
		move.w  #$2000,d2
		bra.s   loc_009450
