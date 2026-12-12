; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013E4C: 013E4C-013E6C (traced: reached by the static sweep)

sub_013E4C:
		move.b  #$01,($FA77).w
		move.w  #$000C,($F50E).w
		move.w  a0,($F502).w
		ori.b   #$08,$0001(a0)
		move.b  #$00,($FA56).w
		jsr     sub_013EBC(pc)
