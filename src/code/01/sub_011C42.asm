; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011C42: 011C42-011C74 (traced: reached by the static sweep)

sub_011C42:
		bclr.b  #$06,($B84B).w
		bclr.b  #$06,($B8CB).w
		moveq.l #$04,d0
		btst.b  #$07,($FF44).w
		beq.s   loc_011C5A
		moveq.l #$06,d0
loc_011C5A:
		jsr     sub_00A82A(pc)
		addq.w  #$0001,($DE04).w
		btst.b  #$07,($FF44).w
		bne.s   loc_011C72
		moveq.l #$1A,d0
		jmp     (sub_008454).l
loc_011C72:
		rts
