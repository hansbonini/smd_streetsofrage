; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C628: 00C628-00C642 (confirmed: executed in the CDL runs)

sub_00C628:
		ori.b   #$01,$0001(a0)
		move.b  #$01,$0030(a0)
		move.w  #$FF60,d0
		move.l  #$00DF0000,d1
		jmp     sub_00BA38(pc)
