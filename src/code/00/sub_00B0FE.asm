; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B0FE: 00B0FE-00B118 (confirmed: executed in the CDL runs)

sub_00B0FE:
		cmpi.w  #$0060,d0
		bcs.s   loc_00B10E
		cmpi.w  #$01E0,d0
		bcc.s   loc_00B10E
		moveq.l #$00,d5
		rts
loc_00B10E:
		subq.b  #$01,($FA02).w
		subq.w  #$0006,a2
		moveq.l #$FF,d5
		rts
