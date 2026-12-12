; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01300C: 01300C-013048 (traced: reached by the static sweep)

sub_01300C:
		jsr     (sub_00AD2A).l
		bne.s   loc_013022
		move.l  $0062(a0),d0
		add.l   d0,$0024(a0)
		jmp     (sub_00B20E).l
loc_013022:
		move.w  d6,$0018(a0)
		move.w  #$0000,$001A(a0)
		move.l  $0024(a0),d0
		asr.l   #$01,d0
		cmpi.l  #$00010000,$0024(a0)
		ble.s   sub_013048
		neg.l   d0
		move.l  d0,$0024(a0)
		jmp     (sub_00B20E).l
