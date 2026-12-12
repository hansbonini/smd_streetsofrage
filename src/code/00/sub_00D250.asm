; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D250: 00D250-00D280 (confirmed: executed in the CDL runs)

sub_00D250:
		moveq.l #$00,d0
		jsr     sub_00B7D8(pc)
		jsr     sub_00B7F8(pc)
		lea     ($00C00004).l,a2
		move.w  #$9003,(a2)
		moveq.l #$07,d7
		lea     ($00FF5E00).l,a1
		moveq.l #$00,d1
loc_00D26E:
		jsr     (sub_0103D0).l
		dbf     d7,loc_00D26E
		move.b  #$03,$0030(a0)
		rts
