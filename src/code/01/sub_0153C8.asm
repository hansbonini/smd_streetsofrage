; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0153C8: 0153C8-0153F4 (traced: reached by the static sweep)

sub_0153C8:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_0153DC
		move.w  $0058(a0),d0
		add.w   d0,$0018(a0)
		neg.w   $0058(a0)
		rts
loc_0153DC:
		move.l  #$00A00000,$0018(a0)
		move.w  #$0050,$0054(a0)
		move.b  #$04,$005B(a0)
		jmp     loc_0154B4(pc)
