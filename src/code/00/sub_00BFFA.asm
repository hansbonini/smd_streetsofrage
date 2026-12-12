; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BFFA: 00BFFA-00C00C (traced: reached by the static sweep)

sub_00BFFA:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00C00A
		move.b  #$03,$0030(a0)
		jmp     loc_00C0BC(pc)
loc_00C00A:
		rts
