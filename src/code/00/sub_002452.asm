; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002452: 002452-0024C4 (confirmed: executed in the CDL runs)

sub_002452:
		jsr     sub_0039E8(pc)
		jsr     sub_0035E2(pc)
		movea.w $004C(a0),a1
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_00246C
		move.b  #$0C,$007D(a1)
loc_00246C:
		cmpi.b  #$02,$0050(a0)
		beq.s   loc_002490
		cmpi.b  #$02,$000A(a0)
		bne.s   loc_00248E
		clr.w   $004C(a0)
		moveq.l #$00,d0
		move.b  $0060(a0),d0
		bne.w   sub_002D20
		jmp     loc_002CD2(pc)
loc_00248E:
		rts
loc_002490:
		cmpi.b  #$03,$000A(a0)
		bcs.s   loc_0024C2
		clr.w   $004C(a0)
		tst.l   $0024(a0)
		bne.s   loc_0024BE
		move.l  #$FFF90000,$0024(a0)
		move.l  #$00007000,d0
		btst.b  #$00,$0030(a0)
		bne.s   loc_0024BA
		neg.l   d0
loc_0024BA:
		move.l  d0,$001C(a0)
loc_0024BE:
		jmp     sub_0038AE(pc)
loc_0024C2:
		rts
