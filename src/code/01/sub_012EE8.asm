; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012EE8: 012EE8-012F1C (traced: reached by the static sweep)

sub_012EE8:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_012F12
		move.w  #$2130,d1
		moveq.l #$28,d0
		jsr     sub_0140CE(pc)
		andi.b  #$FB,$0001(a0)
		moveq.l #$00,d0
		move.b  $0058(a0),d0
		bset.b  d0,($FA72).w
		addq.b  #$02,$0058(a0)
		move.b  $005A(a0),$0030(a0)
loc_012F12:
		rts
loc_012F14:
		lea     jtbl_012F1C(pc),a1
		jmp     sub_012B3C(pc)
