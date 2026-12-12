; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D4EA: 00D4EA-00D53C (confirmed: executed in the CDL runs)

sub_00D4EA:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00D4FC
		move.w  #$8001,d0
		moveq.l #$01,d4
		moveq.l #$00,d5
		jmp     loc_00B838(pc)
loc_00D4FC:
		moveq.l #$01,d0
		move.l  #$00DF0000,d1
		jsr     sub_00BA5C(pc)
		move.b  #$04,($FA0E).w
		jsr     (sub_010502).l
		move.b  #$00,($FA0E).w
		move.b  #$02,$0068(a0)
		moveq.l #$07,d0
		jsr     sub_00B736(pc)
		jsr     sub_00B82C(pc)
		moveq.l #$0F,d0
		jsr     sub_00B736(pc)
		jsr     sub_00B82C(pc)
		move.b  #$02,$0030(a0)
		rts
