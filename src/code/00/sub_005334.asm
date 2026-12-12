; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005334: 005334-005388 (confirmed: executed in the CDL runs)

sub_005334:
		lea     ($FF1A).w,a1
		lea     ($FF1E).w,a2
		lea     ($FF22).w,a3
		moveq.l #$00,d0
		cmpa.w  #$B800,a0
		beq.s   loc_005356
		lea     ($FF1C).w,a1
		lea     ($FF1F).w,a2
		lea     ($FF25).w,a3
		moveq.l #$01,d0
loc_005356:
		tst.b   $0063(a0)
		beq.s   loc_005368
		clr.w   (a1)
		clr.b   $0030(a0)
		move.b  #$01,(a3)
		rts
loc_005368:
		subq.w  #$0001,(a1)
		jsr     (sub_00B17E).l
		move.b  #$01,$0000(a0)
		move.b  (a2),$0050(a0)
		bset.b  #$02,$0059(a0)
		bset.b  d0,($FF18).w
		jmp     sub_00541A(pc)
