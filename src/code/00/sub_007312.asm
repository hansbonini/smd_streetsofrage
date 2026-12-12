; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007312: 007312-00733A (traced: reached by the static sweep)

sub_007312:
		addi.l  #$00001000,$0020(a0)
		jsr     sub_00B20E(pc)
		cmpi.w  #$0030,$0014(a0)
		bcc.s   loc_007338
		move.b  #$07,$0030(a0)
		move.b  #$0A,$0050(a0)
		andi.b  #$FB,$0001(a0)
loc_007338:
		rts
