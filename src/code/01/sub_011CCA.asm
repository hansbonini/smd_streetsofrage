; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011CCA: 011CCA-011CFE (traced: reached by the static sweep)

sub_011CCA:
		clr.b   ($DE10).w
		cmpi.b  #$03,($FF18).w
		bne.s   loc_011CDC
		move.w  #$0018,($DE04).w
loc_011CDC:
		addq.w  #$0001,($DE04).w
		clr.w   ($DE08).w
		move.w  #$0202,($DE0A).w
		lea     data_012286(pc),a1
		btst.b  #$07,($FF44).w
		beq.s   loc_011CFA
		lea     data_012390(pc),a1
loc_011CFA:
		jmp     loc_0121DA(pc)
