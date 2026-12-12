; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015048: 015048-015094 (traced: reached by the static sweep)

sub_015048:
		cmpi.w  #$00A0,$0018(a0)
		bge.s   loc_01505E
		move.l  $0062(a0),d0
		add.l   d0,$0024(a0)
		jmp     (sub_00B20E).l
loc_01505E:
		jsr     (sub_004D40).l
		move.w  #$FFA3,d7
		jsr     (sub_01069E).l
		move.w  #$00A0,$0018(a0)
		move.w  #$0000,$001A(a0)
		move.l  #$FFFD0000,$0024(a0)
		move.w  #$0000,$0054(a0)
		move.b  #$03,$005B(a0)
		jmp     (sub_00B20E).l
