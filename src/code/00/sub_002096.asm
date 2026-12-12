; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002096: 002096-0020E8 (confirmed: executed in the CDL runs)

sub_002096:
		jsr     sub_0039E8(pc)
		jsr     sub_004462(pc)
		cmpi.b  #$02,$0050(a0)
		beq.s   loc_0020BA
loc_0020A6:
		moveq.l #$00,d0
		move.b  $0050(a0),d0
		move.b  data_0020E8(pc,d0.w),d0
		cmp.b   $000A(a0),d0
		beq.w   loc_002CD2
		rts
loc_0020BA:
		cmpi.b  #$03,$000A(a0)
		bcs.s   loc_0020A6
		tst.l   $0024(a0)
		bne.s   loc_0020E4
		move.l  #$FFF90000,$0024(a0)
		move.l  #$00007000,d0
		btst.b  #$00,$0030(a0)
		bne.s   loc_0020E0
		neg.l   d0
loc_0020E0:
		move.l  d0,$001C(a0)
loc_0020E4:
		jmp     sub_0038AE(pc)
