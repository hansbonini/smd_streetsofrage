; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017206: 017206-017238 (traced: reached by the static sweep)

sub_017206:
		lea     $0080(a0),a1
loc_01720A:
		tst.b   (a1)
		beq.s   loc_01721A
		lea     $0080(a1),a1
		cmpa.w  #$D180,a1
		bcs.s   loc_01720A
		rts
loc_01721A:
		move.b  $004A(a0),$0034(a1)
		move.l  $004C(a0),$004C(a1)
		move.b  #$96,(a1)
		move.w  #$225C,$000E(a1)
		moveq.l #$38,d0
		move.l  #SpriteMap_02E8B4,d2
