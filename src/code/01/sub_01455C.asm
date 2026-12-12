; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01455C: 01455C-0145AE (traced: reached by the static sweep)

sub_01455C:
		move.w  ($FFC6).w,d0
		add.w   d0,d0
		move.b  data_0145AE(pc,d0.w),$0033(a0)
		move.b  data_0145AF(pc,d0.w),$0034(a0)
		move.b  $0040(a0),d0
		andi.b  #$0F,d0
		tst.b   d0
		beq.s   loc_014590
		addq.b  #$02,$0034(a0)
		move.b  $0049(a0),d0
		lsr.b   #$04,d0
		cmpi.b  #$02,d0
		bne.s   loc_01458E
		addq.w  #$0002,$0032(a0)
loc_01458E:
		rts
loc_014590:
		tst.b   $0041(a0)
		bne.s   loc_0145A2
		move.w  #$0006,($F50E).w
		move.w  a0,($F502).w
		rts
loc_0145A2:
		move.w  #$0007,($F50E).w
		move.w  a0,($F508).w
		rts
