; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001B34: 001B34-001B6C (confirmed: executed in the CDL runs)

sub_001B34:
		jsr     sub_0039E8(pc)
		cmpi.b  #$02,$0050(a0)
		beq.s   sub_001B70
loc_001B40:
		moveq.l #$00,d0
		move.b  $0050(a0),d0
		move.b  data_001B6C(pc,d0.w),d0
		cmp.b   $000A(a0),d0
		bne.s   loc_001B6A
		move.w  #$0012,$005E(a0)
		addq.b  #$02,$0030(a0)
		moveq.l #$00,d0
		cmpi.b  #$01,$0050(a0)
		beq.s   loc_001B66
		moveq.l #$02,d0
loc_001B66:
		jmp     sub_001C2E(pc)
loc_001B6A:
		rts
