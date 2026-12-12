; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003E52: 003E52-003E78 (confirmed: executed in the CDL runs)

sub_003E52:
		move.l  #$FFFF0000,d0
loc_003E58:
		move.w  $004C(a0),d1
		beq.s   loc_003E74
		movea.w d1,a1
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_003E74
		bset.b  #$00,($FA75).w
		bne.s   sub_003E78
		add.l   d0,$0010(a1)
loc_003E74:
		add.l   d0,$0010(a0)
