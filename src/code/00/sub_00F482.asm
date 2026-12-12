; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F482: 00F482-00F4A6 (traced: reached by the static sweep)

sub_00F482:
		movea.w $0042(a0),a1
		move.w  $0010(a1),d0
		sub.w   $0010(a0),d0
		bpl.s   loc_00F492
		neg.w   d0
loc_00F492:
		cmpi.w  #$0040,d0
		bcs.s   loc_00F49C
		moveq.l #$00,d7
		rts
loc_00F49C:
		move.w  #$0700,$0030(a0)
		moveq.l #$FF,d7
		rts
