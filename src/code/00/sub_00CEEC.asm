; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CEEC: 00CEEC-00CF38 (confirmed: executed in the CDL runs)

sub_00CEEC:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00CF02
		addi.w  #$FFF8,($E00E).w
		movea.w $0050(a0),a1
		addq.w  #$0008,$0018(a1)
		rts
loc_00CF02:
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$66,$0000(a1)
		move.w  a1,$0050(a0)
		move.w  #$0015,$0054(a0)
		move.b  #$07,$0059(a0)
		move.w  #$0028,$0056(a0)
		move.b  #$09,$0030(a0)
		move.w  #$FEC0,d0
		move.l  #$00980048,d1
		jmp     sub_00BA40(pc)
