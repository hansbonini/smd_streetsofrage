; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B0E8: 00B0E8-00B0FE (confirmed: executed in the CDL runs)

sub_00B0E8:
		cmpi.w  #$0060,d0
		bcs.s   loc_00B0F8
		cmpi.w  #$0180,d0
		bcc.s   loc_00B0F8
		moveq.l #$00,d5
		rts
loc_00B0F8:
		addq.w  #$0004,a1
		moveq.l #$FF,d5
		rts
