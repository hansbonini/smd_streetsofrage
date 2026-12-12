; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0133AA: 0133AA-0133EC (traced: reached by the static sweep)

sub_0133AA:
		cmpi.w  #$00A8,$0018(a0)
		bge.s   loc_0133C0
		move.l  $0062(a0),d0
		add.l   d0,$0024(a0)
		jmp     (sub_00B20E).l
loc_0133C0:
		move.w  #$00A8,$0018(a0)
		move.w  #$0000,$001A(a0)
		jsr     (sub_004D40).l
		move.l  #$FFFD0000,$0024(a0)
		move.w  #$0000,$0054(a0)
		move.b  #$03,$005B(a0)
		jmp     (sub_00B20E).l
