; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007424: 007424-007444 (traced: reached by the static sweep)

sub_007424:
		cmpi.b  #$45,$0000(a0)
		bne.s   loc_007432
		tst.b   $0040(a0)
		beq.s   loc_00743A
loc_007432:
		move.b  #$01,$007D(a1)
		rts
loc_00743A:
		clr.w   $007E(a1)
		clr.b   $007C(a1)
		rts
