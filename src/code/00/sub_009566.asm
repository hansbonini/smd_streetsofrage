; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009566: 009566-0095CE (confirmed: executed in the CDL runs)

sub_009566:
		move.w  ($E002).w,($FB44).w
		lea     ($B900).w,a1
		moveq.l #$1F,d7
loc_009572:
		move.b  (a1),d0
		beq.s   loc_0095A2
		btst.b  #$00,$0001(a1)
		bne.s   loc_0095A2
		tst.l   $0004(a1)
		beq.s   loc_0095A2
		jsr     sub_009350(pc)
		bne.s   loc_0095A2
		move.w  #$0400,$0030(a1)
		move.w  #$FFFF,$0032(a1)
		move.w  $0010(a1),d0
		andi.b  #$03,d0
		move.b  d0,$004A(a1)
loc_0095A2:
		lea     $0080(a1),a1
		dbf     d7,loc_009572
		lea     ($C900).w,a1
		moveq.l #$17,d7
loc_0095B0:
		tst.b   $0000(a1)
		bne.s   loc_0095BE
		move.b  #$29,$0000(a1)
		bra.s   loc_0095CC
loc_0095BE:
		lea     $0080(a1),a1
		dbf     d7,loc_0095B0
		move.w  #$2900,($C900).w
loc_0095CC:
		rts
