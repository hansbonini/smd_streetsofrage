; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001B70: 001B70-001BB4 (confirmed: executed in the CDL runs)

sub_001B70:
		cmpi.b  #$03,$000A(a0)
		bcs.s   loc_001B40
		tst.l   $0024(a0)
		bne.s   loc_001B86
		move.l  #$FFF90000,$0024(a0)
loc_001B86:
		jsr     (sub_00B20E).l
		cmpi.w  #$00C0,$0018(a0)
		bcs.w   sub_0038AE
		clr.l   $0024(a0)
		move.w  #$00C0,$0018(a0)
		move.b  #$10,$0030(a0)
		moveq.l #$0E,d0
		jsr     sub_001C2E(pc)
		moveq.l #$a1,d7
		jmp     (sub_01069E).l
