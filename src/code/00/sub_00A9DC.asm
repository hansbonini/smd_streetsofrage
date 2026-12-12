; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A9DC: 00A9DC-00AA02 (confirmed: executed in the CDL runs)

sub_00A9DC:
		cmpi.b  #$0C,$0000(a1)
		beq.s   loc_00AA0C
		move.w  #$0300,$0030(a0)
		moveq.l #$00,d0
		cmpa.w  #$C900,a1
		bcc.s   loc_00A9F8
		subq.w  #$0002,$0032(a0)
		bra.s   loc_00AA08
loc_00A9F8:
		move.b  $0034(a1),d0
		sub.w   d0,$0032(a0)
		bra.s   loc_00AA08
