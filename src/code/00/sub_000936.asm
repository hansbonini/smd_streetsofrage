; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000936: 000936-000966 (confirmed: executed in the CDL runs)

sub_000936:
		tst.b   ($FA70).w
		beq.s   loc_000964
		movea.l ($FC2C).w,a2
loc_000940:
		bsr.s   sub_000966
		bne.s   loc_00094A
		jsr     sub_000A66(pc)
		beq.s   loc_00095A
loc_00094A:
		bclr.b  #$05,($FA05).w
		addq.w  #$0006,a2
		cmpi.b  #$99,(a2)
		beq.s   loc_000964
		bra.s   loc_000940
loc_00095A:
		move.l  a2,($FC28).w
		move.w  #$000A,($FB14).w
loc_000964:
		rts
