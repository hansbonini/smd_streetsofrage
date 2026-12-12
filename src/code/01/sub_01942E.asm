; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01942E: 01942E-019484 (confirmed: executed in the CDL runs)

sub_01942E:
		move.l  #$00100000,$000A(a1)
		jsr     sub_019074(pc)
		jsr     sub_0194E4(pc)
		move.w  $0002(a1),$0050(a1)
		move.w  $0006(a1),$0052(a1)
		tst.b   ($FA1D).w
		beq.s   loc_019454
		jsr     sub_018E3C(pc)
loc_019454:
		cmpi.w  #$0300,$0002(a1)
		bcs.s   loc_019482
		move.w  #$0300,d0
		move.w  d0,$0002(a1)
		move.w  d0,$001A(a1)
		move.w  d0,$001E(a1)
		move.w  d0,($E01A).w
		move.w  d0,($E01E).w
		move.w  d0,($E002).w
		addq.w  #$0001,$0000(a1)
		move.b  #$01,($E0A6).w
loc_019482:
		rts
