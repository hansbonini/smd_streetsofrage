; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00384E: 00384E-003886 (confirmed: executed in the CDL runs)

sub_00384E:
		move.l  #$00030000,d0
		btst.b  #$02,$0054(a0)
		bne.s   loc_003872
		btst.b  #$03,$0054(a0)
		beq.s   loc_003884
		bclr.b  #$00,$0030(a0)
		bclr.b  #$01,$0009(a0)
		bra.s   loc_003880
loc_003872:
		neg.l   d0
		bset.b  #$00,$0030(a0)
		bset.b  #$01,$0009(a0)
loc_003880:
		move.l  d0,$001C(a0)
loc_003884:
		rts
