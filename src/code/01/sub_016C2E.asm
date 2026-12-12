; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016C2E: 016C2E-016C60 (traced: reached by the static sweep)

sub_016C2E:
		lea     $0080(a0),a1
loc_016C32:
		tst.b   (a1)
		beq.s   loc_016C42
		lea     $0080(a1),a1
		cmpa.w  #$D180,a1
		bcs.s   loc_016C32
		rts
loc_016C42:
		move.b  #$98,(a1)
		move.w  #$225C,$000E(a1)
		moveq.l #$24,d0
		move.l  #SpriteMap_02E44A,d2
		jsr     sub_017238(pc)
		exg.l   a0,a1
		bsr.s   sub_016C6E
		exg.l   a0,a1
		rts
