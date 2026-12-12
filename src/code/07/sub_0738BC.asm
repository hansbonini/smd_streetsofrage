; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0738BC: 0738BC-0738D8 (confirmed: executed in the CDL runs)

sub_0738BC:
		movea.l $0004(a3),a4
		cmpi.b  #$FD,(a4)
		beq.s   loc_0738D6
		move.b  $000E(a3),d0
		cmp.b   $000D(a3),d0
		bne.s   loc_0738D6
		jsr     sub_073A42(pc)
		move.l  (a7)+,d0
loc_0738D6:
		rts
