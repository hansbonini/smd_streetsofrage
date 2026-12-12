; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0092AC: 0092AC-0092C8 (confirmed: executed in the CDL runs)

sub_0092AC:
		cmpi.w  #$0080,$0028(a0)
		bcs.s   loc_0092C0
		cmpi.w  #$01C0,$0028(a0)
		bcc.s   loc_0092C0
		moveq.l #$00,d7
		rts
loc_0092C0:
		move.w  #$0700,$0030(a0)
		rts
