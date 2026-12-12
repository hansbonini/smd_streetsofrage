; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0147EE: 0147EE-014818 (traced: reached by the static sweep)

sub_0147EE:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_014814
		move.w  #$000A,$0054(a0)
		move.b  #$03,$005B(a0)
		jsr     sub_01577C(pc)
		andi.b  #$FB,$0001(a0)
		movea.w $0050(a0),a1
		andi.b  #$FB,$0001(a1)
loc_014814:
		jmp     sub_0154E0(pc)
