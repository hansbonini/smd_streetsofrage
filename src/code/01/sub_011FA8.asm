; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011FA8: 011FA8-011FDA (traced: reached by the static sweep)

sub_011FA8:
		move.b  #$51,($FA78).w
		addq.w  #$0001,($DE04).w
		clr.w   ($DE08).w
		move.b  #$01,($FA43).w
		jsr     sub_011B12(pc)
		move.w  #$0202,($DE0A).w
		lea     data_01232C(pc),a1
		btst.b  #$07,($FF44).w
		beq.s   loc_011FD6
		lea     data_0124C0(pc),a1
loc_011FD6:
		jmp     loc_0121DA(pc)
