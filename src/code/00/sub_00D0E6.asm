; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D0E6: 00D0E6-00D112 (confirmed: executed in the CDL runs)

sub_00D0E6:
		subq.w  #$0001,$0054(a0)
		bcs.s   loc_00D10E
		movea.w $0050(a0),a1
		addi.w  #$000A,$0010(a1)
		movea.w $0052(a0),a1
		addi.w  #$000A,$0010(a1)
		move.w  #$000A,d0
		move.l  #$00DF0000,d1
		jmp     sub_00BA38(pc)
loc_00D10E:
		jmp     sub_012B02(pc)
