; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D128: 00D128-00D146 (confirmed: executed in the CDL runs)

sub_00D128:
		ori.b   #$01,$0001(a0)
		moveq.l #$07,d0
		jsr     sub_00B736(pc)
		move.b  #$06,$0068(a0)
		jsr     sub_00B82C(pc)
		move.b  #$01,$0030(a0)
		rts
