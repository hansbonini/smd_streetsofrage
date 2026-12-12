; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017D3E: 017D3E-017D54 (traced: reached by the static sweep)

sub_017D3E:
		move.b  $0066(a0),d1
		clr.b   $0066(a0)
		andi.b  #$FE,d1
		bne.s   loc_017D4E
		rts
loc_017D4E:
		addq.w  #$0004,a7
		jmp     loc_017AAE(pc)
