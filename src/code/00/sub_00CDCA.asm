; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CDCA: 00CDCA-00CE06 (confirmed: executed in the CDL runs)

sub_00CDCA:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00CDDE
		move.w  #$FFF0,d0
		move.l  #$00900000,d1
		jmp     sub_00BA40(pc)
loc_00CDDE:
		move.w  #$FFA5,d7
		jsr     sub_01069E(pc)
		move.b  #$00,$0058(a0)
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$6A,$0000(a1)
		move.b  #$02,$0030(a0)
		movea.w #$F416,a1
		jmp     loc_00CFAA(pc)
