; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0097E6: 0097E6-0097FE (confirmed: executed in the CDL runs)

sub_0097E6:
		moveq.l #$00,d0
		cmpi.w  #$0070,$0028(a0)
		bcs.s   loc_0097FA
		cmpi.w  #$01D0,$0028(a0)
		bcc.s   loc_0097FA
		moveq.l #$01,d0
loc_0097FA:
		move.w  d0,d0
		rts
