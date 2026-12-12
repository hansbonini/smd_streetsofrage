; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002180: 002180-002198 (confirmed: executed in the CDL runs)

sub_002180:
		subq.b  #$01,$000D(a0)
		bne.s   loc_002196
		move.b  $0030(a0),d0
		andi.w  #$00FE,d0
		subi.b  #$10,d0
		jmp     sub_002DE6(pc)
loc_002196:
		rts
