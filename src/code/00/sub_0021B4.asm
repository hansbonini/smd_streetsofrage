; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0021B4: 0021B4-0021E6 (confirmed: executed in the CDL runs)

sub_0021B4:
		btst.b  #$07,$0059(a0)
		beq.s   loc_0021CA
		subq.b  #$01,$004F(a0)
		bne.s   loc_0021DE
		bclr.b  #$07,$0059(a0)
		rts
loc_0021CA:
		cmpi.b  #$02,$007C(a0)
		bne.s   loc_0021E2
		bset.b  #$07,$0059(a0)
		move.b  #$04,$004F(a0)
loc_0021DE:
		moveq.l #$01,d7
		rts
loc_0021E2:
		moveq.l #$00,d7
		rts
