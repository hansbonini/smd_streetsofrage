; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000C28: 000C28-000C60 (confirmed: executed in the CDL runs)

sub_000C28:
		bclr.b  #$00,($FA53).w
		beq.s   loc_000C5E
		btst.b  #$06,($FA05).w
		bne.s   loc_000C5E
		lea     ($B900).w,a1
		moveq.l #$1F,d7
loc_000C3E:
		moveq.l #$00,d0
		move.b  $0000(a1),d0
		beq.s   loc_000C4E
		jsr     (sub_009350).l
		beq.s   loc_000C5E
loc_000C4E:
		lea     $0080(a1),a1
		dbf     d7,loc_000C3E
		clr.b   ($FA05).w
		clr.w   ($FB14).w
loc_000C5E:
		rts
