; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013942: 013942-013996 (traced: reached by the static sweep)

sub_013942:
		jsr     (sub_00AD2A).l
		bne.s   loc_013958
		move.l  $0062(a0),d0
		add.l   d0,$0024(a0)
		jmp     (sub_00B20E).l
loc_013958:
		move.w  d6,$0018(a0)
		move.w  #$0000,$001A(a0)
		move.w  #$FFA3,d7
		jsr     (sub_01069E).l
		move.l  $0024(a0),d0
		asr.l   #$01,d0
		cmpi.l  #$00008000,$0024(a0)
		blt.s   loc_013988
		neg.l   d0
		move.l  d0,$0024(a0)
		jmp     (sub_00B20E).l
loc_013988:
		move.w  #$0028,$0054(a0)
		move.b  #$04,$005B(a0)
		rts
