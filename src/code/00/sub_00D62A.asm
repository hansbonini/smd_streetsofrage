; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D62A: 00D62A-00D64C (confirmed: executed in the CDL runs)

sub_00D62A:
		btst.b  #$00,$0031(a0)
		bne.s   loc_00D648
		tst.w   $006A(a0)
		beq.s   loc_00D648
		movea.w $006A(a0),a1
		move.b  #$02,$0051(a1)
		bclr.b  #$03,$0001(a1)
loc_00D648:
		jmp     sub_009D16(pc)
