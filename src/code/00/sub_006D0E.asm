; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006D0E: 006D0E-006D40 (confirmed: executed in the CDL runs)

sub_006D0E:
		subq.b  #$01,$0047(a0)
		beq.w   sub_006C6E
		move.l  #$0000E800,d0
		tst.l   $0024(a0)
		bmi.s   loc_006D28
		move.l  #$00018000,d0
loc_006D28:
		add.l   d0,$0024(a0)
		jsr     sub_00B20E(pc)
		jsr     sub_00AD2A(pc)
		beq.s   loc_006D3E
		move.l  #$FFFC0000,$0024(a0)
loc_006D3E:
		rts
