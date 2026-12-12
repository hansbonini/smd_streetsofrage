; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011E50: 011E50-011E72 (traced: reached by the static sweep)

sub_011E50:
		bclr.b  #$01,($FA78).w
		beq.s   loc_011E70
		jsr     (sub_007EBE).l
		move.b  #$1A,$0000(a6)
		move.b  #$01,($FF34).w
		move.b  #$01,($FF36).w
loc_011E70:
		rts
