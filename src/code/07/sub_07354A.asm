; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07354A: 07354A-073588 (confirmed: executed in the CDL runs)

sub_07354A:
		move.b  $0001(a3),d2
		andi.b  #$03,d2
		sub.b   d2,d0
		moveq.l #$00,d2
		move.b  d0,d2
		andi.b  #$F0,d2
		cmpi.b  #$40,d2
		bne.s   loc_073584
		move.b  d0,d2
		andi.b  #$0F,d2
		lsr.w   #$02,d2
		move.b  $001B(a3),d3
		andi.l  #$00000007,d3
		lea     (SoundCarrierMasks).l,a1
		btst.b  d2,$00(a1,d3.w)
		beq.s   loc_073584
		add.b   $0003(a3),d1
loc_073584:
		bra.w   sub_07326E
