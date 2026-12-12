; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016F96: 016F96-016FFE (traced: reached by the static sweep)

sub_016F96:
		tst.b   $0078(a0)
		bne.s   loc_016FD4
		bclr.b  #$00,$006A(a0)
		beq.s   loc_016FE0
		move.b  #$20,$0078(a0)
		moveq.l #$01,d1
		swap    d1
		cmpi.w  #$0038,$0014(a0)
		bcs.s   loc_016FB8
		neg.l   d1
loc_016FB8:
		move.l  d1,$0020(a0)
		tst.b   $0060(a0)
		bne.s   loc_016FCC
		move.l  #$FFFE8000,$001C(a0)
		bra.s   loc_016FD4
loc_016FCC:
		move.l  #$00018000,$001C(a0)
loc_016FD4:
		subq.b  #$01,$0078(a0)
		jsr     sub_0179AC(pc)
		jmp     sub_017AB8(pc)
loc_016FE0:
		jsr     sub_017B42(pc)
		cmpi.w  #$00C0,$0050(a0)
		bcs.w   loc_0170C8
		moveq.l #$2C,d0
loc_016FF0:
		move.b  #$1C,$0078(a0)
		addq.b  #$01,$0067(a0)
		jmp     sub_01588A(pc)
