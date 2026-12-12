; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005BA4: 005BA4-005BE2 (confirmed: executed in the CDL runs)

sub_005BA4:
		subq.w  #$0001,$0052(a0)
		bne.s   loc_005BD8
		jsr     sub_007EBE(pc)
		move.b  #$05,$0000(a6)
		move.w  $0010(a0),$0010(a6)
		move.w  $0018(a0),$0018(a6)
		move.w  $0014(a0),$0014(a6)
		bset.b  #$02,$0001(a6)
		move.b  #$04,$000B(a6)
		move.w  #$0040,$0052(a6)
loc_005BD8:
		cmpi.b  #$03,$000A(a0)
		bcc.s   sub_005BE2
		rts
