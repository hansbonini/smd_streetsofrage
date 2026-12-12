; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D014: 00D014-00D08E (confirmed: executed in the CDL runs)

sub_00D014:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00D060
		movea.w $0052(a0),a1
		addi.w  #$FFF8,$0010(a1)
		movea.w $0050(a0),a1
		addq.w  #$0008,$0010(a1)
		movea.w $0056(a0),a1
		addi.w  #$FFF8,$0010(a1)
		move.w  #$FFF8,d0
		move.l  #$00480000,d1
		jsr     sub_00BA40(pc)
		move.w  #$0008,d0
		move.l  #$00DF0048,d1
		jsr     sub_00BA40(pc)
		move.w  #$FFF8,d0
		move.l  #$00DF0000,d1
		jmp     sub_00BA38(pc)
loc_00D060:
		movea.w $0052(a0),a1
		move.b  #$02,$0030(a1)
		movea.w $0050(a0),a1
		move.b  #$02,$0030(a1)
		movea.w $0056(a0),a1
		move.b  #$02,$0030(a1)
		move.b  #$01,($FA01).w
		jsr     (sub_00805A).l
		jmp     sub_012B02(pc)
