; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006618: 006618-006652 (confirmed: executed in the CDL runs)

sub_006618:
		subq.w  #$0001,$0050(a0)
		bne.s   loc_00664A
		bset.b  #$01,($FA51).w
		bne.s   loc_00662C
		moveq.l #$AD,d7
		jsr     sub_005976(pc)
loc_00662C:
		addq.b  #$01,$0030(a0)
		move.w  #$0201,$0052(a0)
		clr.w   $0054(a0)
		cmpi.w  #$000F,$0056(a0)
		bcc.s   loc_00664A
		move.b  $000B(a0),d2
		beq.s   loc_00664C
		bra.s   sub_006652
loc_00664A:
		rts
loc_00664C:
		moveq.l #$01,d2
		bsr.s   sub_006652
		moveq.l #$FF,d2
