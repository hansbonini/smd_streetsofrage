; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002A6E: 002A6E-002AA0 (confirmed: executed in the CDL runs)

sub_002A6E:
		jsr     sub_0038A6(pc)
		move.b  $000A(a0),d6
		jsr     sub_0039E8(pc)
		move.b  $000A(a0),d5
		eor.b   d5,d6
		beq.s   loc_002A9E
		tst.b   d5
		bne.s   loc_002A9E
		subq.b  #$01,$0041(a0)
		bne.s   loc_002A9E
		addi.w  #$0010,$0018(a0)
		moveq.l #$00,d0
		move.b  $0030(a0),d0
		addq.b  #$02,d0
		jmp     sub_002C7E(pc)
loc_002A9E:
		rts
