; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0068AE: 0068AE-0068E2 (confirmed: executed in the CDL runs)

sub_0068AE:
		movea.w $003E(a0),a3
		btst.b  #$06,$0001(a3)
		bne.s   loc_0068D8
		move.w  $0014(a3),$0014(a0)
		move.w  $0010(a3),$0010(a0)
		move.w  $0018(a3),$0018(a0)
		jsr     sub_00AD2A(pc)
		bne.s   loc_0068D8
		move.w  d6,$0018(a0)
		rts
loc_0068D8:
		bclr.b  #$05,$0001(a3)
		jmp     sub_00B17E(pc)
