; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018F32: 018F32-018F5C (confirmed: executed in the CDL runs)

sub_018F32:
		bclr.b  #$00,($FA0D).w
		beq.s   loc_018F5A
		addq.w  #$0001,($FF04).w
		move.b  #$01,($FA14).w
		move.w  #$0202,($FA12).w
		clr.w   ($FB36).w
		clr.b   ($FA16).w
		clr.l   ($FC20).w
		jmp     sub_0195F6(pc)
loc_018F5A:
		rts
