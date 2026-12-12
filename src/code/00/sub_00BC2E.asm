; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BC2E: 00BC2E-00BC5C (traced: reached by the static sweep)

sub_00BC2E:
		tst.b   $0058(a0)
		bne.w   sub_012B02
		cmpi.w  #$0046,$0010(a0)
		bhi.w   sub_00B20E
		move.w  #$00F0,$0010(a0)
		jsr     (sub_0104D8).l
		andi.w  #$000F,d0
		move.w  #$0040,$0018(a0)
		add.w   d0,$0018(a0)
		rts
