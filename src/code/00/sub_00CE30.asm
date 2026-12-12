; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CE30: 00CE30-00CE88 (confirmed: executed in the CDL runs)

sub_00CE30:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00CE44
		addq.w  #$0008,($E10E).w
		movea.w $0050(a0),a1
		subq.w  #$0008,$0018(a1)
		rts
loc_00CE44:
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$68,$0000(a1)
		move.w  a1,$0050(a0)
		move.w  #$0015,$0054(a0)
		move.b  #$04,$0059(a0)
		move.w  #$0028,$0056(a0)
		move.b  #$09,$0030(a0)
		move.w  #$0140,d0
		move.l  #$00980048,d1
		jsr     sub_00BA40(pc)
		move.w  #$FEC0,d0
		move.l  #$00DF0000,d1
		jmp     sub_00BA38(pc)
