; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0093CE: 0093CE-009406 (confirmed: executed in the CDL runs)

sub_0093CE:
		move.w  d6,d0
		add.w   d0,d0
		move.w  d0,d1
		add.w   d0,d0
		add.w   d1,d0
		add.b   $0049(a0),d0
		lea     (data_026FCE).l,a1
		move.b  $00(a1,d0.w),$0033(a0)
		move.b  $0033(a0),$0038(a0)
		move.b  $03(a1,d0.w),$0034(a0)
		cmpi.w  #$0003,($FFC6).w
		bne.s   loc_009404
		addq.b  #$04,$0033(a0)
		addq.b  #$04,$0034(a0)
loc_009404:
		rts
