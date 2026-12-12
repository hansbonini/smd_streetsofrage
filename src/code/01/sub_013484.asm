; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013484: 013484-0134DA (traced: reached by the static sweep)

sub_013484:
		movea.w $005C(a0),a1
		move.b  $000A(a1),d0
		cmp.b   $005A(a0),d0
		bne.s   loc_013494
		rts
loc_013494:
		move.b  d0,$005A(a0)
		cmpi.b  #$03,$000A(a1)
		beq.s   loc_0134B4
		addq.b  #$01,$000A(a0)
		cmpi.b  #$02,$000A(a0)
		bcs.s   loc_0134D0
		move.b  #$02,$000A(a0)
		bra.s   loc_0134D0
loc_0134B4:
		jsr     (sub_004D40).l
		move.w  #$FFA3,d7
		jsr     (sub_01069E).l
		move.w  #$000A,$0054(a0)
		move.b  #$02,$005B(a0)
loc_0134D0:
		moveq.l #$01,d0
		move.w  $0058(a0),d7
		jmp     sub_015220(pc)
