; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0153F4: 0153F4-015444 (traced: reached by the static sweep)

sub_0153F4:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_015402
		move.b  #$05,$005B(a0)
		rts
loc_015402:
		cmpi.w  #$003C,$0054(a0)
		bgt.s   loc_01543A
		ori.b   #$40,$0001(a0)
		andi.b  #$DF,$0001(a0)
		cmpi.w  #$0028,$0054(a0)
		blt.s   loc_01543C
		move.w  $0054(a0),d0
		andi.w  #$0001,d0
		cmpi.w  #$0001,d0
		bne.s   loc_01543A
		bclr.b  #$00,$0001(a0)
		bne.s   loc_01543A
		bset.b  #$00,$0001(a0)
loc_01543A:
		rts
loc_01543C:
		ori.b   #$01,$0001(a0)
		rts
