; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011C2E: 011C2E-011C42 (traced: reached by the static sweep)

sub_011C2E:
		move.b  #$01,($FA78).w
		btst.b  #$07,($FF44).w
		beq.s   sub_011C42
		move.b  #$01,($FA7A).w
