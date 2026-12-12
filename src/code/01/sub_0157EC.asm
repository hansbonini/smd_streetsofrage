; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0157EC: 0157EC-01581C (traced: reached by the static sweep)

sub_0157EC:
		tst.b   $0058(a0)
		beq.s   loc_01581A
		move.b  #$00,$0058(a0)
		move.w  $0008(a0),d0
		lsr.w   #$01,d0
		btst.l  #$00,d0
		bne.s   loc_015808
		moveq.l #$12,d0
		bra.s   loc_01580A
loc_015808:
		moveq.l #$10,d0
loc_01580A:
		movea.l $0004(a0),a1
		jsr     (sub_00B1A2).l
		move.b  #$01,$0030(a0)
loc_01581A:
		rts
