; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0092D0: 0092D0-0092F0 (confirmed: executed in the CDL runs)

sub_0092D0:
		jsr     sub_00AD2A(pc)
		beq.w   sub_00973E
loc_0092D8:
		cmpi.b  #$02,d7
		bne.s   loc_0092E2
		addq.w  #$0001,$0010(a0)
loc_0092E2:
		cmpi.b  #$03,d7
		bne.s   loc_0092EE
		subq.w  #$0001,$0010(a0)
		moveq.l #$01,d7
loc_0092EE:
		rts
