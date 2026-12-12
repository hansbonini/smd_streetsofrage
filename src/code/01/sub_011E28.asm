; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011E28: 011E28-011E50 (traced: reached by the static sweep)

sub_011E28:
		move.b  #$21,($FA78).w
		addq.w  #$0001,($DE04).w
		clr.w   ($DE08).w
		move.w  #$0202,($DE0A).w
		lea     data_0122B2(pc),a1
		btst.b  #$07,($FF44).w
		beq.s   loc_011E4C
		lea     data_0123E2(pc),a1
loc_011E4C:
		jmp     loc_0121DA(pc)
