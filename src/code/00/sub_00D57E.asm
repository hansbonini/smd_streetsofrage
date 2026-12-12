; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D57E: 00D57E-00D5B0 (confirmed: executed in the CDL runs)

sub_00D57E:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00D592
		move.w  #$8000,d0
		moveq.l #$01,d4
		move.w  #$FFFE,d5
		jmp     loc_00B838(pc)
loc_00D592:
		move.b  #$04,$0068(a0)
		moveq.l #$0D,d0
		jsr     sub_00B736(pc)
		jsr     sub_00B82C(pc)
		move.w  #$0040,$0054(a0)
		move.b  #$02,$0030(a0)
		rts
