; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017A6E: 017A6E-017A94 (traced: reached by the static sweep)

sub_017A6E:
		moveq.l #$01,d1
		swap    d1
		addq.b  #$01,$006B(a0)
		move.b  $006B(a0),d7
		cmpi.w  #$0020,d7
		bcs.s   loc_017A8E
		cmpi.w  #$0040,d7
		bcs.s   loc_017A8C
		clr.b   $006B(a0)
		bra.s   loc_017A8E
loc_017A8C:
		neg.l   d1
loc_017A8E:
		move.l  d1,$0020(a0)
		rts
