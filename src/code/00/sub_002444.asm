; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002444: 002444-002452 (confirmed: executed in the CDL runs)

sub_002444:
		subq.b  #$01,$000D(a0)
		bne.s   loc_002450
		moveq.l #$60,d0
		jmp     sub_002C74(pc)
loc_002450:
		rts
