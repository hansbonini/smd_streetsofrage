; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A0C2: 00A0C2-00A112 (confirmed: executed in the CDL runs)

sub_00A0C2:
		move.b  d1,$004B(a0)
		bclr.b  #$02,$0001(a0)
		movea.w $003E(a0),a1
		btst.b  #$01,$0009(a1)
		bne.s   loc_00A0DC
		neg.w   d3
		addq.b  #$02,d0
loc_00A0DC:
		cmpi.b  #$02,$004B(a0)
		beq.s   loc_00A0EC
		cmpi.b  #$06,$004B(a0)
		bne.s   loc_00A0F0
loc_00A0EC:
		bchg.l  #$01,d0
loc_00A0F0:
		add.w   $0010(a1),d3
		move.w  d3,$0010(a0)
		move.w  $0014(a1),$0014(a0)
		move.w  $0018(a1),$0018(a0)
		move.w  d0,$0008(a0)
		move.b  d2,$000A(a0)
		clr.b   $0050(a0)
		rts
