; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A00E: 00A00E-00A04A (confirmed: executed in the CDL runs)

sub_00A00E:
		move.l  $0014(a0),d0
		move.l  $0020(a0),d1
		add.l   d0,d1
		cmpi.l  #$00020000,d1
		blt.s   loc_00A040
		cmpi.w  #$0006,($FF02).w
		beq.s   loc_00A038
		cmpi.l  #$00700000,d1
		bge.s   loc_00A040
loc_00A030:
		move.l  d1,d0
		move.l  d0,$0014(a0)
		rts
loc_00A038:
		cmpi.l  #$00A00000,d1
		blt.s   loc_00A030
loc_00A040:
		bset.l  #$01,d5
		move.l  d0,$0014(a0)
		rts
