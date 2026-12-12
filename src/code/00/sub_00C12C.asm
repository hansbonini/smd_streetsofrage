; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C12C: 00C12C-00C160 (traced: reached by the static sweep)

sub_00C12C:
		ori.b   #$01,$0001(a0)
		tst.b   $0059(a0)
		bne.s   loc_00C14C
		move.b  #$01,$0030(a0)
		movea.l $005E(a0),a6
		move.b  #$06,$0068(a0)
		jmp     sub_00B82C(pc)
loc_00C14C:
		move.b  #$06,$0068(a0)
		move.b  $0068(a0),$0069(a0)
		move.b  #$02,$0030(a0)
		rts
