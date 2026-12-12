; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000464: 000464-0004CA (confirmed: executed in the CDL runs)

sub_000464:
		btst.b  #$06,($FA72).w
		bne.s   loc_00049A
		tst.w   ($FB1E).w
		bne.s   loc_0004C8
		bset.b  #$01,($FA72).w
		beq.s   loc_0004C2
		move.b  #$E0,($F00A).w
		moveq.l #$06,d0
		move.b  #$00,($FA65).w
		move.b  #$0F,($FA63).w
		jsr     (sub_008454).l
		bset.b  #$06,($FA72).w
loc_00049A:
		tst.l   ($DCD0).w
		bne.s   loc_0004C8
		bset.b  #$07,($FA72).w
		bne.s   loc_0004C2
		bset.b  #$03,($FA72).w
		move.b  #$90,($F00A).w
		move.b  #$01,($FA60).w
		moveq.l #$0D,d0
		jmp     (sub_008454).l
loc_0004C2:
		move.w  #$0014,($FB14).w
loc_0004C8:
		rts
