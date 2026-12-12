; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011B4C: 011B4C-011B94 (confirmed: executed in the CDL runs)

sub_011B4C:
		tst.b   ($DE00).w
		bne.s   loc_011B54
		rts
loc_011B54:
		move.w  ($DE04).w,d0
		lea     data_0120AA(pc),a1
		move.b  $00(a1,d0.w),d1
		beq.s   loc_011B7E
		cmpi.b  #$02,d1
		beq.s   loc_011B76
		bset.b  #$04,($B859).w
		bset.b  #$04,($B8D9).w
		bra.s   loc_011B8A
loc_011B76:
		clr.w   ($B854).w
		clr.w   ($B8D4).w
loc_011B7E:
		bclr.b  #$04,($B859).w
		bclr.b  #$04,($B8D9).w
loc_011B8A:
		add.w   d0,d0
		move.w  jtbl_011B94(pc,d0.w),d0
		jmp     jtbl_011B94(pc,d0.w)
