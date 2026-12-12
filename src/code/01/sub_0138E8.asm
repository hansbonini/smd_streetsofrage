; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0138E8: 0138E8-013942 (traced: reached by the static sweep)

sub_0138E8:
		cmpi.w  #$00A8,$0018(a0)
		bge.s   loc_013914
		move.l  $0062(a0),d0
		add.l   d0,$0024(a0)
		cmpi.l  #$00040000,$0024(a0)
		ble.s   loc_01390A
		move.l  #$00040000,$0024(a0)
loc_01390A:
		jsr     sub_013A7A(pc)
		jmp     (sub_00B20E).l
loc_013914:
		move.l  #$00A80000,$0018(a0)
		move.w  #$FFA3,d7
		jsr     (sub_01069E).l
		move.l  #$FFFC0000,$0024(a0)
		move.l  #$00008000,$0062(a0)
		move.b  #$03,$005B(a0)
		jmp     (sub_00B20E).l
