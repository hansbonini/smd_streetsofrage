; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015168: 015168-0151C4 (traced: reached by the static sweep)

sub_015168:
		movea.w $005C(a0),a1
		move.b  $000A(a1),d0
		cmp.b   $005A(a0),d0
		bne.s   loc_015178
		rts
loc_015178:
		move.b  d0,$005A(a0)
		cmpi.b  #$03,$000A(a1)
		beq.s   loc_01519E
		addq.b  #$01,$000A(a0)
		cmpi.b  #$02,$000A(a0)
		bcs.s   loc_0151BA
		move.b  #$02,$000A(a0)
		move.w  #$225C,$000E(a0)
		bra.s   loc_0151BA
loc_01519E:
		jsr     (sub_004D40).l
		move.w  #$FFA3,d7
		jsr     (sub_01069E).l
		move.w  #$000A,$0054(a0)
		move.b  #$02,$005B(a0)
loc_0151BA:
		moveq.l #$01,d0
		move.w  $0058(a0),d7
		jmp     sub_015220(pc)
