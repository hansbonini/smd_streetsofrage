; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00656E: 00656E-0065BE (confirmed: executed in the CDL runs)

sub_00656E:
		jsr     sub_006AA6(pc)
		ori.b   #$04,$0001(a0)
		move.w  #$0028,$0050(a0)
		moveq.l #$06,d1
		movea.l #SpriteMap_01E78C,a1
		move.b  $000B(a0),d0
		beq.s   loc_00659C
		move.w  #$0002,$0050(a0)
		move.b  #$03,$0030(a0)
		jmp     sub_00B1FA(pc)
loc_00659C:
		bset.b  #$00,$0001(a0)
		addi.w  #$0080,$0010(a0)
		move.w  #$0060,$0014(a0)
		move.w  #$0000,$0018(a0)
		jsr     sub_00B1D6(pc)
		moveq.l #$AA,d7
		jmp     sub_005976(pc)
