; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D280: 00D280-00D2A4 (confirmed: executed in the CDL runs)

sub_00D280:
		moveq.l #$07,d7
		move.w  #$814D,d6
		move.l  #$01000000,d4
loc_00D28C:
		movem.l d7,-(a7)
		jsr     sub_00B9BA(pc)
		movem.l (a7)+,d7
		subq.b  #$01,d7
		cmpi.b  #$01,d7
		bhi.s   loc_00D28C
		jmp     sub_012B02(pc)
