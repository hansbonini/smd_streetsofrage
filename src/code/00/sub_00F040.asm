; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F040: 00F040-00F062 (confirmed: executed in the CDL runs)

sub_00F040:
		jsr     sub_00937A(pc)
		btst.b  #$00,$0001(a0)
		bne.s   loc_00F060
		move.b  $0040(a0),d0
		andi.b  #$0F,d0
		cmpi.b  #$01,d0
		bne.s   loc_00F060
		bset.b  #$00,$0001(a0)
loc_00F060:
		rts
