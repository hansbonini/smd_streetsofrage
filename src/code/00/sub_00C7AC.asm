; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C7AC: 00C7AC-00C7CE (confirmed: executed in the CDL runs)

sub_00C7AC:
		cmpi.w  #$00D0,$0010(a0)
		bgt.s   loc_00C7C0
		move.l  $005E(a0),d0
		add.l   d0,$001C(a0)
		jmp     sub_00B20E(pc)
loc_00C7C0:
		move.w  #$00D0,$0010(a0)
		move.b  #$02,$0030(a0)
		rts
