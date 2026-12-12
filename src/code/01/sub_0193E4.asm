; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0193E4: 0193E4-01940E (confirmed: executed in the CDL runs)

sub_0193E4:
		move.l  #$00100000,$0016(a1)
		jsr     sub_019074(pc)
		jsr     sub_0194E4(pc)
		move.w  $000E(a1),$0054(a1)
		move.w  $0012(a1),$0056(a1)
		cmpi.w  #$0500,$000E(a1)
		bcs.s   loc_01940C
		addq.w  #$0001,$0000(a1)
loc_01940C:
		rts
