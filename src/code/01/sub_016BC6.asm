; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016BC6: 016BC6-016C24 (traced: reached by the static sweep)

sub_016BC6:
		lea     $0080(a0),a1
loc_016BCA:
		tst.b   (a1)
		beq.s   loc_016BDA
		lea     $0080(a1),a1
		cmpa.w  #$D180,a1
		bcs.s   loc_016BCA
		rts
loc_016BDA:
		move.b  #$99,(a1)
		move.w  #$225C,$000E(a1)
		move.w  $0008(a0),d0
		move.l  #SpriteMap_02E44A,d2
		jsr     sub_01724C(pc)
		move.b  $000A(a0),$000A(a1)
		move.w  $0010(a0),$0010(a1)
		move.w  $0014(a0),$0014(a1)
		move.w  $0018(a0),$0018(a1)
		moveq.l #$03,d1
		tst.b   $005D(a0)
		bne.s   loc_016C1E
		moveq.l #$04,d1
		cmpi.b  #$03,($FF18).w
		beq.s   loc_016C1E
		moveq.l #$05,d1
loc_016C1E:
		move.b  d1,$0078(a1)
		rts
