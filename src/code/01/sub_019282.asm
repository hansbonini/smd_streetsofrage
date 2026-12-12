; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019282: 019282-0192A4 (confirmed: executed in the CDL runs)

sub_019282:
		tst.b   ($FA44).w
		beq.s   loc_0192A2
		subq.b  #$01,($FA45).w
		bne.s   loc_019292
		clr.b   ($FA44).w
loc_019292:
		moveq.l #$03,d0
		btst.b  #$00,($FA45).w
		bne.s   loc_01929E
		neg.w   d0
loc_01929E:
		add.w   d0,$000E(a1)
loc_0192A2:
		rts
