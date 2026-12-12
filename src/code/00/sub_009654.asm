; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009654: 009654-00969E (confirmed: executed in the CDL runs)

sub_009654:
		movea.w $0042(a0),a1
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_009696
		move.w  $0014(a1),d0
		move.w  $0068(a0),d1
		add.w   d1,d0
		bmi.s   loc_009674
		cmpi.w  #$0070,d0
		bge.s   loc_009674
		bra.s   loc_00967A
loc_009674:
		neg.w   d1
		add.w   d1,d1
		add.w   d1,d0
loc_00967A:
		move.w  d0,$0062(a0)
		move.w  $0066(a0),d1
loc_009682:
		move.w  $0010(a1),d0
		cmp.w   $0010(a0),d0
		blt.s   loc_00968E
		neg.w   d1
loc_00968E:
		add.w   d1,d0
		move.w  d0,$0060(a0)
		rts
loc_009696:
		move.w  #$0100,$0030(a0)
		rts
