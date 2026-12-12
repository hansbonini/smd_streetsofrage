; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01221E: 01221E-01226E (confirmed: executed in the CDL runs)

sub_01221E:
		move.w  d6,d7
loc_012220:
		moveq.l #$00,d0
		move.b  (a1)+,d0
		cmpi.b  #$00,d0
		beq.s   loc_012248
		cmpi.b  #$FB,d0
		beq.s   loc_01224E
		cmpi.b  #$FE,d0
		beq.s   loc_012264
		cmpi.b  #$FC,d0
		beq.s   loc_012254
		cmpi.b  #$FD,d0
		bne.s   loc_01225A
		move.w  #$87EE,d0
		bra.s   loc_01225C
loc_012248:
		move.w  #$86D7,d0
		bra.s   loc_01225C
loc_01224E:
		move.w  #$87E7,d0
		bra.s   loc_01225C
loc_012254:
		move.w  #$87ED,d0
		bra.s   loc_01225C
loc_01225A:
		add.w   d3,d0
loc_01225C:
		move.w  d0,(a2)+
		subq.b  #$01,d7
		bne.s   loc_012220
		rts
loc_012264:
		subq.b  #$01,d7
		bmi.s   loc_01226C
		move.w  d2,(a2)+
		bra.s   loc_012264
loc_01226C:
		rts
