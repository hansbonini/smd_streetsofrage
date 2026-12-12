; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C4A2: 00C4A2-00C4E6 (confirmed: executed in the CDL runs)

sub_00C4A2:
		ori.b   #$01,$0001(a0)
		moveq.l #$0B,d0
		jsr     sub_00B736(pc)
		jsr     (sub_01053E).l
		moveq.l #$0E,d0
		jsr     sub_00B736(pc)
		jsr     (sub_01053E).l
		move.w  #$0000,($E00E).w
		move.w  #$0000,($E10E).w
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$80,$0000(a1)
		move.w  #$0028,$0054(a0)
		move.b  #$01,$0030(a0)
		rts
