; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0096C0: 0096C0-0096EC (confirmed: executed in the CDL runs)

sub_0096C0:
		movea.w $0042(a0),a5
loc_0096C4:
		move.w  $0010(a5),d6
		cmp.w   $0010(a0),d6
		bgt.s   loc_0096D4
		bset.l  #$01,d0
		bra.s   loc_0096D8
loc_0096D4:
		bclr.l  #$01,d0
loc_0096D8:
		move.w  d0,$0008(a0)
		movea.l $0004(a0),a1
		jsr     sub_00B1A2(pc)
		btst.b  #$01,$0009(a0)
		rts
