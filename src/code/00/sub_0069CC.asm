; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0069CC: 0069CC-0069E6 (confirmed: executed in the CDL runs)

sub_0069CC:
		tst.b   $0051(a0)
		beq.s   loc_0069E4
		movea.w $0052(a0),a1
		movem.l a0,-(a7)
		bsr.s   sub_0069E6
		movem.l (a7)+,a0
		jmp     sub_00B17E(pc)
loc_0069E4:
		rts
