; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00DA10: 00DA10-00DA6C (confirmed: executed in the CDL runs)

sub_00DA10:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00DA24
		bclr.b  #$02,$0001(a0)
		move.b  #$28,$0050(a0)
loc_00DA24:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00DA52
		jsr     sub_0092D0(pc)
		beq.s   loc_00DA52
		jsr     sub_009654(pc)
		jsr     sub_009604(pc)
		beq.s   loc_00DA54
		subq.b  #$01,$0050(a0)
		beq.s   loc_00DA54
		jsr     sub_00DA6C(pc)
		beq.s   loc_00DA52
		bset.b  #$02,$0001(a0)
		move.w  #$0800,$0030(a0)
loc_00DA52:
		rts
loc_00DA54:
		cmpi.b  #$01,$0040(a0)
		beq.s   loc_00DA64
		move.w  #$0700,$0030(a0)
		rts
loc_00DA64:
		move.w  #$0B00,$0030(a0)
		rts
