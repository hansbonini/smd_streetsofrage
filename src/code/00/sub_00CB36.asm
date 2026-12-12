; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CB36: 00CB36-00CB5C (confirmed: executed in the CDL runs)

sub_00CB36:
		tst.b   $0058(a0)
		bne.s   loc_00CB3E
		rts
loc_00CB3E:
		move.b  #$01,$0030(a0)
		addq.b  #$01,$0059(a0)
		cmpi.b  #$03,$0059(a0)
		bcs.s   loc_00CB54
		jmp     sub_012B02(pc)
loc_00CB54:
		move.w  #$0028,$0054(a0)
		rts
