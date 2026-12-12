; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0039E8: 0039E8-003A14 (confirmed: executed in the CDL runs)

sub_0039E8:
		subq.b  #$01,$000D(a0)
		bne.s   loc_003A12
		move.b  #$01,$0051(a0)
		movea.l $0004(a0),a1
		move.w  $0008(a0),d0
		adda.w  $00(a1,d0.w),a1
		addq.b  #$01,$000A(a0)
		move.b  $000A(a0),d0
		cmp.b   (a1),d0
		bcs.s   loc_003A10
		clr.b   $000A(a0)
loc_003A10:
		bra.s   sub_003A14
loc_003A12:
		rts
