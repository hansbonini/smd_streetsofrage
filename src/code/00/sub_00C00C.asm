; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C00C: 00C00C-00C05E (traced: reached by the static sweep)

sub_00C00C:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00C03A
		move.w  #$0002,$0054(a0)
		movea.l $005E(a0),a1
		move.w  $0050(a0),d0
		move.w  #$0000,d2
		move.w  #$0080,d3
		moveq.l #$01,d7
		jsr     sub_00BA82(pc)
		moveq.l #$00,d0
		move.b  $0031(a0),d0
		cmp.b   $0058(a0),d0
		bls.s   loc_00C03C
loc_00C03A:
		rts
loc_00C03C:
		addq.b  #$01,$0059(a0)
		cmpi.b  #$03,$0059(a0)
		bgt.s   loc_00C056
		move.w  #$012C,$0054(a0)
		move.b  #$04,$0030(a0)
		rts
loc_00C056:
		move.b  #$05,$0030(a0)
		rts
