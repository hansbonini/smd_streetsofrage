; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017CF2: 017CF2-017D10 (traced: reached by the static sweep)

sub_017CF2:
		btst.b  #$00,$0066(a0)
		bne.s   loc_017CFC
		rts
loc_017CFC:
		movea.w $0064(a0),a1
		moveq.l #$00,d0
		move.b  $007D(a1),d0
		add.w   d0,d0
		move.w  jtbl_017D10(pc,d0.w),d0
		jmp     jtbl_017D10(pc,d0.w)
