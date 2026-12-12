; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000810: 000810-000882 (confirmed: executed in the CDL runs)

sub_000810:
		bset.b  #$02,($FA05).w
		lea     ($B900).w,a1
		lea     (data_000A4E).l,a3
		moveq.l #$1F,d7
loc_000822:
		moveq.l #$00,d0
		move.b  $0000(a1),d0
		beq.w   loc_000892
		subi.b  #$20,d0
		bmi.w   loc_000892
		cmpi.b  #$0B,d0
		bcc.w   loc_000892
		move.b  $00(a3,d0.w),d0
		bmi.w   loc_000892
		lea     ($FA60).w,a2
		moveq.l #$04,d1
loc_00084A:
		cmp.b   (a2)+,d0
		beq.s   loc_000854
		dbf     d1,loc_00084A
		bra.s   sub_000884
loc_000854:
		addq.b  #$01,$0004(a2)
		move.w  $000E(a1),d1
		andi.w  #$F000,d1
		moveq.l #$01,d0
		cmpi.w  #$4000,d1
		beq.s   loc_00088A
		moveq.l #$00,d0
		cmpi.w  #$2000,d1
		bne.s   sub_000884
		cmpi.b  #$26,$0000(a1)
		beq.s   loc_000888
		cmpi.b  #$27,$0000(a1)
		beq.s   loc_000888
		bra.s   loc_00088A
