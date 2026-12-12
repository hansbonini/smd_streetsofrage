; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009350: 009350-00936E (confirmed: executed in the CDL runs)

sub_009350:
		andi.w  #$00FF,d0
		subi.b  #$20,d0
		bmi.s   loc_00936A
		cmpi.b  #$0B,d0
		bcc.s   loc_00936A
		move.b  data_00936E(pc,d0.w),d0
		bne.s   loc_00936A
		moveq.l #$00,d0
		rts
loc_00936A:
		moveq.l #$01,d0
		rts
