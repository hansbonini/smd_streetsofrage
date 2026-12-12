; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006270: 006270-0062BA (traced: reached by the static sweep)

sub_006270:
		jsr     sub_006AA6(pc)
		ori.b   #$40,$0001(a0)
		move.b  #$02,$0034(a0)
		movea.l #SpriteMap_06FD42,a1
		moveq.l #$00,d1
		move.w  $0008(a0),d0
		beq.w   sub_00B1D6
		move.b  #$03,$0050(a0)
		moveq.l #$07,d2
		cmpi.w  #$0004,d0
		beq.s   loc_0062A6
		moveq.l #$08,d2
		bset.b  #$02,$0001(a0)
loc_0062A6:
		move.b  d2,$0030(a0)
		jsr     sub_00B19A(pc)
		cmpi.b  #$08,$0030(a0)
		beq.w   sub_0095CE
		rts
