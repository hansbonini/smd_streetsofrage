; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015C18: 015C18-015C60 (traced: reached by the static sweep)

sub_015C18:
		bclr.b  #$00,$004B(a0)
		beq.s   loc_015C2E
		tst.b   $005D(a0)
		bne.s   loc_015C2E
		bclr.b  #$01,$007B(a0)
		rts
loc_015C2E:
		clr.b   $0074(a0)
		jsr     sub_015BE8(pc)
		bsr.s   sub_015C72
		tst.b   $0077(a0)
		bne.s   loc_015BEE
		bchg.b  #$00,$007A(a0)
		beq.s   loc_015C54
		tst.b   $005D(a0)
		bne.s   loc_015C54
		bclr.b  #$01,$007B(a0)
		rts
loc_015C54:
		move.b  #$01,$0067(a0)
		moveq.l #$04,d0
		jmp     sub_01588A(pc)
