; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D08E: 00D08E-00D0AC (confirmed: executed in the CDL runs)

sub_00D08E:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00D098
		jmp     sub_012B02(pc)
loc_00D098:
		ori.b   #$01,$0001(a0)
		move.w  #$FFF8,d0
		move.l  #$00DF0000,d1
		jmp     sub_00BA40(pc)
