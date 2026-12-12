; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0163B0: 0163B0-0163D0 (traced: reached by the static sweep)

sub_0163B0:
		cmpi.b  #$03,$0030(a0)
		bcs.s   loc_0163CE
		cmpi.b  #$09,$0030(a0)
		beq.s   loc_0163CA
		clr.b   $0067(a0)
		bset.b  #$02,$0001(a0)
loc_0163CA:
		clr.b   $006D(a0)
loc_0163CE:
		rts
