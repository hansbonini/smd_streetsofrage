; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C732: 00C732-00C754 (confirmed: executed in the CDL runs)

sub_00C732:
		cmpi.w  #$0078,$0010(a0)
		blt.s   loc_00C746
		move.l  $005E(a0),d0
		add.l   d0,$001C(a0)
		jmp     sub_00B20E(pc)
loc_00C746:
		move.w  #$0078,$0010(a0)
		move.b  #$02,$0030(a0)
		rts
