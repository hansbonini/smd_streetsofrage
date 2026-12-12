; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013BFC: 013BFC-013C4E (traced: reached by the static sweep)

sub_013BFC:
		cmpi.l  #$00028000,$0014(a0)
		ble.s   loc_013C10
		jsr     (sub_00B20E).l
		jmp     sub_013ED8(pc)
loc_013C10:
		move.l  #$00028000,$0014(a0)
		ori.b   #$04,$0001(a0)
		move.w  #$0004,d0
		btst.b  #$01,$0009(a0)
		beq.s   loc_013C2E
		move.w  #$0006,d0
loc_013C2E:
		move.w  d0,$0008(a0)
		move.w  #$22EC,d1
		jsr     sub_0140CE(pc)
		move.w  #$0015,$0054(a0)
		move.b  #$02,$005B(a0)
		move.b  #$FF,$005A(a0)
		rts
