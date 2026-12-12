; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BEEC: 00BEEC-00BF00 (traced: reached by the static sweep)

sub_00BEEC:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00BEFE
		move.w  #$0004,$0054(a0)
		moveq.l #$00,d6
		jmp     loc_00BF2A(pc)
loc_00BEFE:
		rts
