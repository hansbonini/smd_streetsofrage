; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011564: 011564-01158C (confirmed: executed in the CDL runs)

sub_011564:
		lea     data_0115AC(pc),a6
		jsr     sub_010538(pc)
		moveq.l #$05,d0
		jsr     sub_00A63A(pc)
		lea     ($00C00000).l,a2
		lea     data_01158C(pc),a1
		move.l  #$5B200003,($00C00004).l
		jsr     sub_0104C6(pc)
		rts
