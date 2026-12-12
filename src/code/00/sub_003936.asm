; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003936: 003936-00394E (confirmed: executed in the CDL runs)

sub_003936:
		move.b  #$01,$0051(a0)
		moveq.l #$00,d7
		move.b  $0030(a0),d7
		lsr.w   #$01,d7
		move.b  data_00394E(pc,d7.w),d7
		and.b   d7,$0058(a0)
		rts
