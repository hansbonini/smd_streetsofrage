; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072BFE: 072BFE-072C1A (confirmed: executed in the CDL runs)

sub_072BFE:
		movea.l $0004(a3),a4
		cmpi.b  #$FD,(a4)
		beq.s   loc_072C18
		move.b  $000E(a3),d0
		cmp.b   $000D(a3),d0
		bne.s   loc_072C18
		jsr     sub_0731DE(pc)
		move.l  (a7)+,d0
loc_072C18:
		rts
