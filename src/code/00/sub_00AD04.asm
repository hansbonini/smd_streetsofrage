; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AD04: 00AD04-00AD18 (confirmed: executed in the CDL runs)

sub_00AD04:
		movea.w $0042(a0),a1
		lea     $0070(a1),a2
		tst.w   (a2)+
		beq.s   loc_00AD14
		jmp     sub_00AB24(pc)
loc_00AD14:
		moveq.l #$00,d7
		rts
