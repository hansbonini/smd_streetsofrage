; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0166D4: 0166D4-016702 (traced: reached by the static sweep)

sub_0166D4:
		moveq.l #$DA,d7
		cmpi.b  #$58,(a0)
		bne.s   loc_0166DE
		moveq.l #$d5,d7
loc_0166DE:
		btst.b  #$06,($FA05).w
		beq.s   loc_0166FC
		tst.b   $005D(a0)
		beq.s   loc_0166F6
		movea.w $005E(a0),a6
		tst.w   $0032(a6)
		bgt.s   loc_0166FC
loc_0166F6:
		move.b  #$01,($FA79).w
loc_0166FC:
		jmp     (sub_01069E).l
