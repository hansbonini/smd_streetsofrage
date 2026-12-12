; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010F6A: 010F6A-010F80 (confirmed: executed in the CDL runs)

sub_010F6A:
		cmpi.b  #$01,d0
		beq.s   loc_010F7E
		cmpi.b  #$0C,d0
		beq.s   loc_010F7E
		cmpi.b  #$0D,d0
		beq.s   loc_010F7E
		moveq.l #$00,d0
loc_010F7E:
		rts
