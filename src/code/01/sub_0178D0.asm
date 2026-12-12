; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0178D0: 0178D0-017920 (traced: reached by the static sweep)

sub_0178D0:
		move.w  $0010(a1),d0
		btst.b  #$01,$0009(a1)
		beq.s   loc_0178E8
		bset.b  #$01,$0009(a0)
		subi.w  #$0014,d0
		bra.s   loc_0178F2
loc_0178E8:
		bclr.b  #$01,$0009(a0)
		addi.w  #$0014,d0
loc_0178F2:
		move.w  d0,$0010(a0)
		move.w  $0014(a1),d0
		addq.w  #$0004,d0
		move.w  d0,$0014(a0)
		move.w  $0018(a1),d0
		move.b  $000A(a1),d1
		beq.s   loc_017916
		cmpi.b  #$15,d1
		beq.s   loc_017916
		subi.w  #$0034,d0
		bra.s   loc_01791A
loc_017916:
		subi.w  #$0033,d0
loc_01791A:
		move.w  d0,$0018(a0)
		rts
