; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003448: 003448-003468 (confirmed: executed in the CDL runs)

sub_003448:
		lea     ($FF21).w,a6
		cmpa.w  #$B800,a0
		beq.s   loc_003456
		lea     ($FF24).w,a6
loc_003456:
		tst.b   -$0001(a6)
		beq.s   loc_003464
		moveq.l #$0C,d7
		jsr     (sub_010DCA).l
loc_003464:
		jmp     sub_004E14(pc)
