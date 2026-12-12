; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007104: 007104-007142 (confirmed: executed in the CDL runs)

sub_007104:
		addi.l  #$00008800,$0024(a0)
		jsr     sub_00B20E(pc)
loc_007110:
		jsr     sub_00AD2A(pc)
		beq.s   loc_007140
		move.w  d6,$0018(a0)
		bset.b  #$02,$0001(a0)
		addq.b  #$01,$0050(a0)
		cmpi.b  #$02,$0050(a0)
		bcc.w   sub_006C6E
		move.l  $0024(a0),d0
		neg.l   d0
		asr.l   #$01,d0
		move.l  d0,$0024(a0)
		moveq.l #$C4,d7
		jmp     sub_006ACA(pc)
loc_007140:
		rts
