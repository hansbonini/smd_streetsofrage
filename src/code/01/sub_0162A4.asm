; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0162A4: 0162A4-0162C4 (traced: reached by the static sweep)

sub_0162A4:
		cmpi.b  #$16,d0
		beq.s   loc_0162BC
		cmpi.b  #$17,d0
		beq.s   loc_0162BC
		cmpi.b  #$42,d0
		beq.s   loc_0162BC
		cmpi.b  #$43,d0
		bne.s   loc_0162C2
loc_0162BC:
		move.b  #$01,$0079(a0)
loc_0162C2:
		rts
