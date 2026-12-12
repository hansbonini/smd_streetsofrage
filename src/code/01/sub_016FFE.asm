; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016FFE: 016FFE-01703E (traced: reached by the static sweep)

sub_016FFE:
		subq.b  #$01,$0078(a0)
		beq.s   loc_017006
		rts
loc_017006:
		bclr.b  #$00,$006A(a0)
		beq.s   loc_01701C
loc_01700E:
		moveq.l #$00,d0
		move.b  d0,$0067(a0)
		move.b  d0,$0078(a0)
		jmp     sub_01588A(pc)
loc_01701C:
		moveq.l #$01,d1
		swap    d1
		cmpi.w  #$0080,$0050(a0)
		bcs.s   loc_01702A
		neg.l   d1
loc_01702A:
		tst.b   $0060(a0)
		bne.s   loc_017032
		neg.l   d1
loc_017032:
		jsr     sub_017B42(pc)
		move.l  d1,$001C(a0)
		moveq.l #$28,d0
		bra.s   loc_016FF0
