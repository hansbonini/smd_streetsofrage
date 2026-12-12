; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C3A6: 00C3A6-00C3DE (confirmed: executed in the CDL runs)

sub_00C3A6:
		ori.b   #$01,$0001(a0)
		moveq.l #$0B,d0
		jsr     sub_00B736(pc)
		jsr     (sub_01053E).l
		move.w  #$0000,($E00E).w
		move.w  #$0000,($E10E).w
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$75,$0000(a1)
		move.w  #$0014,$0054(a0)
		move.b  #$01,$0030(a0)
		rts
