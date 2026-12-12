; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0066C4: 0066C4-006720 (confirmed: executed in the CDL runs)

sub_0066C4:
		subq.b  #$01,$0053(a0)
		bne.s   loc_006702
		move.b  $0052(a0),$0053(a0)
		move.w  $0054(a0),d0
		move.b  data_006720(pc,d0.w),$0009(a0)
		bmi.s   loc_006704
		cmpi.w  #$000C,$0008(a0)
		bne.s   loc_0066FE
		move.w  $0014(a0),($FB40).w
		subi.w  #$000C,($FB40).w
		cmpi.w  #$000B,$0056(a0)
		bne.s   loc_0066FE
		move.b  #$01,($FA41).w
loc_0066FE:
		addq.w  #$0001,$0054(a0)
loc_006702:
		rts
loc_006704:
		cmpi.w  #$000F,$0056(a0)
		bcs.w   sub_005BE2
		bset.b  #$00,$0001(a0)
		move.w  #$0018,$0050(a0)
		addq.b  #$01,$0030(a0)
		rts
