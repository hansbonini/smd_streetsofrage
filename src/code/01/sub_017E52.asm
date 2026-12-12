; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017E52: 017E52-017E90 (traced: reached by the static sweep)

sub_017E52:
		bset.b  #$03,$0066(a0)
		bne.s   loc_017E8E
		andi.b  #$09,$0066(a0)
		movea.w $0064(a0),a1
		lea     data_017E90(pc),a2
		move.w  #$0010,$0008(a0)
		bsr.s   sub_017E22
		move.b  #$07,$0030(a0)
		move.b  #$2D,$0062(a0)
		move.b  #$03,$0063(a0)
		addq.w  #$0004,a7
		jsr     sub_017B42(pc)
		jmp     (sub_0095CE).l
loc_017E8E:
		rts
