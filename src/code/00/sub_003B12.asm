; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003B12: 003B12-003B4E (confirmed: executed in the CDL runs)

sub_003B12:
		movea.l $0004(a0),a1
		move.w  $0008(a0),d0
		adda.w  $00(a1,d0.w),a1
		moveq.l #$00,d0
		move.b  $000A(a0),d0
		add.w   d0,d0
		move.w  $02(a1,d0.w),d0
		bclr.l  #$0F,d0
		adda.w  d0,a1
		bne.s   loc_003B40
		move.b  $0001(a1),$0002(a0)
		move.b  $0002(a1),$0003(a0)
		rts
loc_003B40:
		move.b  $0003(a1),$0002(a0)
		move.b  $0004(a1),$0003(a0)
		rts
