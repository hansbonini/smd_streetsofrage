; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017D24: 017D24-017D32 (traced: reached by the static sweep)

sub_017D24:
		bset.b  #$00,$0037(a0)
		move.b  #$03,$006C(a0)
		bra.s   loc_017D38
