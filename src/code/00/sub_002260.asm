; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002260: 002260-0022A4 (confirmed: executed in the CDL runs)

sub_002260:
		bsr.s   sub_0022A4
		bne.s   loc_00227C
		clr.l   $0024(a0)
		jsr     sub_002CA8(pc)
		bne.s   loc_00227C
		jsr     sub_002FE4(pc)
		bne.s   loc_00227E
		jsr     sub_002BA8(pc)
		beq.w   loc_00235A
loc_00227C:
		rts
loc_00227E:
		tst.b   ($FA43).w
		bne.s   loc_00227C
		movea.w $004C(a0),a1
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_00227C
		bset.b  #$06,$0059(a0)
		move.b  #$05,$004E(a0)
		move.w  #$0090,d0
		jmp     sub_002C74(pc)
