; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0014F2: 0014F2-001546 (confirmed: executed in the CDL runs)

sub_0014F2:
		move.b  ($FC05).w,d1
		andi.b  #$03,d1
		beq.s   loc_001544
		move.w  ($FB0E).w,d2
		andi.b  #$01,d1
		bne.s   loc_001520
		addq.w  #$0002,d2
		tst.b   ($FA7B).w
		bne.s   loc_001516
		cmpi.b  #$1C,d2
		bne.s   loc_001516
		moveq.l #$24,d2
loc_001516:
		cmpi.b  #$26,d2
		bcs.s   loc_001538
		moveq.l #$10,d2
		bra.s   loc_001538
loc_001520:
		subq.w  #$0006,d2
		tst.b   ($FA7B).w
		bne.s   loc_001530
		cmpi.b  #$20,d2
		bne.s   loc_001530
		moveq.l #$18,d2
loc_001530:
		cmpi.b  #$10,d2
		bcc.s   loc_001538
		moveq.l #$24,d2
loc_001538:
		move.w  d2,($FB0E).w
		moveq.l #$B9,d7
		jmp     (sub_01069E).l
loc_001544:
		rts
