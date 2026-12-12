; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014720: 014720-01476C (traced: reached by the static sweep)

sub_014720:
		jsr     sub_0154E0(pc)
		tst.w   d7
		beq.s   loc_01472A
		rts
loc_01472A:
		jsr     (sub_0097CE).l
		beq.s   loc_014744
		subq.w  #$0001,$0054(a0)
		beq.s   loc_014744
		jsr     (sub_00B20E).l
		moveq.l #$00,d0
		jmp     sub_01569C(pc)
loc_014744:
		andi.b  #$FB,$0001(a0)
		movea.w $0050(a0),a1
		andi.b  #$FB,$0001(a1)
		jsr     sub_0129F8(pc)
		move.w  #$0004,$0054(a0)
		move.b  #$00,$005B(a0)
		move.b  #$02,$0030(a0)
		rts
