; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0069B6: 0069B6-0069CA (confirmed: executed in the CDL runs)

sub_0069B6:
		jsr     sub_00AD2A(pc)
		bne.s   loc_0069C6
		move.w  #$0003,$0024(a0)
		jmp     sub_00B20E(pc)
loc_0069C6:
		addq.b  #$01,$0030(a0)
