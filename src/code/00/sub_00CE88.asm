; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CE88: 00CE88-00CEC2 (confirmed: executed in the CDL runs)

sub_00CE88:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00CE9C
		move.w  #$FFF0,d0
		move.l  #$00DF0000,d1
		jmp     sub_00BA38(pc)
loc_00CE9C:
		move.w  #$FFA5,d7
		jsr     sub_01069E(pc)
		move.l  #$006A0001,d0
		jsr     sub_012B0A(pc)
		move.b  #$01,$0058(a1)
		move.b  #$05,$0030(a0)
		movea.w #$F41A,a1
		jmp     loc_00CFAA(pc)
