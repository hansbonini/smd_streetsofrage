; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012074: 012074-0120A2 (traced: reached by the static sweep)

sub_012074:
		move.b  #$61,($FA78).w
		move.b  #$01,($DE10).w
		addq.w  #$0001,($DE04).w
		clr.w   ($DE08).w
		move.w  #$0202,($DE0A).w
		lea     data_01235C(pc),a1
		btst.b  #$07,($FF44).w
		beq.s   loc_01209E
		lea     data_012518(pc),a1
loc_01209E:
		jmp     loc_0121DA(pc)
