; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01781E: 01781E-017858 (traced: reached by the static sweep)

sub_01781E:
		lea     $0080(a0),a1
loc_017822:
		tst.b   (a1)
		beq.s   loc_017832
		lea     $0080(a1),a1
		cmpa.w  #$D180,a1
		bcs.s   loc_017822
		rts
loc_017832:
		move.b  $004A(a0),$0034(a1)
		move.b  #$97,(a1)
		move.w  #$025C,$000E(a1)
		moveq.l #$38,d0
		move.l  #SpriteMap_02EF62,d2
		jsr     sub_017238(pc)
		exg.l   a0,a1
		jsr     sub_0178D0(pc)
		exg.l   a0,a1
		rts
