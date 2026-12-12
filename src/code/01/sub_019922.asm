; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019922: 019922-01998A (confirmed: executed in the CDL runs)

sub_019922:
		move.l  a4,$002A(a1)
		move.w  (a2)+,$002E(a1)
		move.w  (a2)+,$0030(a1)
		move.w  (a2)+,d0
		move.w  d0,$0042(a1)
		lsl.w   #$03,d0
		cmpi.w  #$0006,($FF02).w
		bne.s   loc_019946
		cmpa.w  #$E000,a1
		bne.s   loc_019946
		addq.w  #$0008,d0
loc_019946:
		move.w  data_01998A(pc,d0.w),$0026(a1)
		move.w  data_01998C(pc,d0.w),$0022(a1)
		move.w  data_01998E(pc,d0.w),$001E(a1)
		move.w  data_019990(pc,d0.w),$001A(a1)
		move.w  (a2)+,d0
		move.w  d0,$0002(a1)
		move.w  d0,$0006(a1)
		move.w  (a2)+,d0
		move.w  d0,$000E(a1)
		move.w  d0,$0012(a1)
		move.w  (a2)+,$0000(a1)
		move.w  ($FF02).w,d0
		lsl.w   #$02,d0
		cmpa.w  #$E000,a1
		beq.s   loc_019984
		addq.w  #$0002,d0
loc_019984:
		jsr     sub_0199C6(pc)
		rts
