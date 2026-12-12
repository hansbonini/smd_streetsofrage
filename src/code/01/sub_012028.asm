; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012028: 012028-012050 (traced: reached by the static sweep)

sub_012028:
		move.b  #$41,($FA78).w
		addq.w  #$0001,($DE04).w
		clr.w   ($DE08).w
		move.w  #$0202,($DE0A).w
		lea     data_0122FE(pc),a1
		btst.b  #$07,($FF44).w
		beq.s   loc_01204C
		lea     data_01245E(pc),a1
loc_01204C:
		jmp     loc_0121DA(pc)
