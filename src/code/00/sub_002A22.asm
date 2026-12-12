; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002A22: 002A22-002A6E (confirmed: executed in the CDL runs)

sub_002A22:
		subq.b  #$01,$004E(a0)
		bne.s   loc_002A40
		move.b  #$04,$004E(a0)
		cmpi.b  #$02,$000A(a0)
		beq.s   loc_002A42
		addq.b  #$01,$000A(a0)
		move.b  #$01,$0051(a0)
loc_002A40:
		rts
loc_002A42:
		movea.w $004C(a0),a1
		clr.w   $004C(a0)
		move.b  #$05,$007D(a1)
		move.w  #$FFFD,$0024(a0)
		subi.w  #$0018,$0018(a0)
		move.b  #$02,$0041(a0)
		moveq.l #$00,d0
		move.b  $0030(a0),d0
		addq.b  #$02,d0
		jmp     sub_002C7E(pc)
