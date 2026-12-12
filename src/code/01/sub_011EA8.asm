; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011EA8: 011EA8-011ED0 (traced: reached by the static sweep)

sub_011EA8:
		move.b  #$31,($FA78).w
		addq.w  #$0001,($DE04).w
		clr.w   ($DE08).w
		move.w  #$0202,($DE0A).w
		lea     data_0122D8(pc),a1
		btst.b  #$07,($FF44).w
		beq.s   loc_011ECC
		lea     data_01241A(pc),a1
loc_011ECC:
		jmp     loc_0121DA(pc)
