; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015CE0: 015CE0-015D0C (traced: reached by the static sweep)

sub_015CE0:
		cmpi.b  #$02,$000D(a0)
		bne.s   loc_015D06
		cmpi.b  #$02,$000A(a0)
		bne.s   loc_015CF8
		subi.w  #$001C,$0018(a0)
		bra.s   loc_015D06
loc_015CF8:
		cmpi.b  #$0C,$000A(a0)
		bne.s   loc_015D06
		addi.w  #$001C,$0018(a0)
loc_015D06:
		jmp     (loc_015AF4).l
