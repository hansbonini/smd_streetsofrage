; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014818: 014818-01484E (traced: reached by the static sweep)

sub_014818:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_01482A
		subq.b  #$01,$0058(a0)
		ble.s   loc_01482E
		move.b  #$01,$005B(a0)
loc_01482A:
		jmp     sub_0154E0(pc)
loc_01482E:
		jsr     sub_0129F8(pc)
		jsr     sub_01577C(pc)
		jsr     sub_01566E(pc)
		move.w  #$0001,$0054(a0)
		move.b  #$00,$005B(a0)
		move.b  #$02,$0030(a0)
		rts
