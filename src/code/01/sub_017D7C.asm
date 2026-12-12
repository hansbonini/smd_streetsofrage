; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017D7C: 017D7C-017DB0 (traced: reached by the static sweep)

sub_017D7C:
		bset.b  #$02,$0066(a0)
		beq.s   loc_017D86
loc_017D84:
		rts
loc_017D86:
		andi.b  #$05,$0066(a0)
		movea.w $0064(a0),a1
		move.w  #$0010,$0008(a0)
		lea     data_017DB0(pc),a2
		jsr     sub_017E22(pc)
loc_017D9E:
		clr.b   $0067(a0)
		move.b  #$04,$0030(a0)
		jsr     sub_017B42(pc)
		jmp     loc_015896(pc)
