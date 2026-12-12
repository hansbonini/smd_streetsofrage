; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0097CE: 0097CE-0097E6 (confirmed: executed in the CDL runs)

sub_0097CE:
		moveq.l #$00,d0
		cmpi.w  #$0080,$0028(a0)
		bcs.s   loc_0097E2
		cmpi.w  #$01C0,$0028(a0)
		bcc.s   loc_0097E2
		moveq.l #$01,d0
loc_0097E2:
		move.w  d0,d0
		rts
