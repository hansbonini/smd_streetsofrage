; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017238: 017238-01724C (traced: reached by the static sweep)

sub_017238:
		move.w  a0,$006E(a1)
		move.w  a1,$006E(a0)
		move.w  $0064(a0),$0064(a1)
		move.b  #$0C,$0001(a1)
