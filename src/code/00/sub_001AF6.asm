; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001AF6: 001AF6-001B34 (confirmed: executed in the CDL runs)

sub_001AF6:
		jsr     sub_0039E8(pc)
		moveq.l #$03,d0
		cmpi.b  #$01,$0050(a0)
		bne.s   loc_001B0E
		cmpi.b  #$0A,$0030(a0)
		bcs.s   loc_001B0E
		moveq.l #$06,d0
loc_001B0E:
		cmp.b   $000A(a0),d0
		bne.s   loc_001B32
		moveq.l #$a6,d7
		jsr     (sub_01069E).l
		addq.b  #$02,$0030(a0)
		move.w  $0008(a0),d0
		cmpi.b  #$0A,$0030(a0)
		bcs.s   loc_001B2E
		addq.w  #$0004,d0
loc_001B2E:
		jmp     sub_001C2E(pc)
loc_001B32:
		rts
