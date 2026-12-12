; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017DB6: 017DB6-017DF4 (traced: reached by the static sweep)

sub_017DB6:
		bset.b  #$03,$0066(a0)
		bne.s   loc_017D84
		andi.b  #$09,$0066(a0)
		movea.w $0064(a0),a1
		lea     data_017DF4(pc),a2
		move.w  #$000C,$0008(a0)
		jsr     sub_017E22(pc)
		move.b  #$06,$0030(a0)
		move.b  #$2D,$0062(a0)
		move.b  #$03,$0063(a0)
		addq.w  #$0004,a7
		jsr     sub_017B42(pc)
		jmp     (sub_0095CE).l
