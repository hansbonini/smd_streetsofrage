; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008A4C: 008A4C-008A62 (traced: reached by the static sweep)

sub_008A4C:
		move.l  #data_008AE8,($F922).w
		addq.w  #$0002,($F910).w
		lea     (data_01F98C).l,a6
		jsr     sub_01053E(pc)
