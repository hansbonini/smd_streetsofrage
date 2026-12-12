; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0736DA: 0736DA-073728 (confirmed: executed in the CDL runs)

sub_0736DA:
		move.b  $001B(a3),d1
		andi.l  #$00000007,d1
		lea     (SoundCarrierMasks).l,a1
		adda.l  d1,a1
		move.b  (a1),d6
		move.b  $0009(a3),d1
		add.b   $0003(a3),d1
		moveq.l #$40,d7
		moveq.l #$03,d5
loc_0736FA:
		move.b  d7,d0
		lsr.b   #$01,d6
		bcc.s   loc_073704
		jsr     sub_07326E(pc)
loc_073704:
		addq.b  #$04,d7
		dbf     d5,loc_0736FA
		tst.b   ($00FFF006).l
		bne.w   loc_073726
		tst.b   $0028(a3)
		beq.s   loc_073726
		move.b  $0028(a3),d0
		move.b  $0029(a3),d1
		jsr     sub_07354A(pc)
loc_073726:
		rts
