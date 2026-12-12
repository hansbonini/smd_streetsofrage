; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00059C: 00059C-0005F4 (confirmed: executed in the CDL runs)

sub_00059C:
		bset.b  #$06,($FA05).w
		bne.s   loc_0005D4
		move.b  #$E0,($F00A).w
		move.w  ($E002).w,($E01A).w
		move.w  ($E002).w,($E01E).w
		bsr.s   sub_000576
		moveq.l #$00,d0
		move.b  (a3)+,d0
		beq.s   loc_0005DA
		move.b  d0,($FA63).w
		jsr     (sub_008454).l
		move.b  #$01,($FA4D).w
		move.w  #$0020,($FB16).w
loc_0005D4:
		tst.l   ($DCD0).w
		bne.s   loc_0005F2
loc_0005DA:
		subq.w  #$0001,($FB16).w
		bne.s   loc_0005F2
		move.b  #$87,($F00A).w
		move.b  #$00,($FA4D).w
		move.w  #$0012,($FB14).w
loc_0005F2:
		rts
