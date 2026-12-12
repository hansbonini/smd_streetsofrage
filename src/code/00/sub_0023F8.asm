; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0023F8: 0023F8-002426 (confirmed: executed in the CDL runs)

sub_0023F8:
		subq.b  #$01,$000D(a0)
		bne.s   loc_002416
		cmpi.b  #$01,$000A(a0)
		beq.s   loc_002418
		subq.b  #$01,$000A(a0)
		move.b  #$02,$000D(a0)
		move.b  #$01,$0051(a0)
loc_002416:
		rts
loc_002418:
		moveq.l #$00,d0
		move.b  $0060(a0),d0
		bne.w   sub_002D20
		jmp     loc_002CD2(pc)
