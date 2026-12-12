; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002332: 002332-00238E (confirmed: executed in the CDL runs)

sub_002332:
		btst.b  #$04,$0055(a0)
		beq.s   loc_002358
		movea.w $004C(a0),a1
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_00234C
		move.b  #$04,$007D(a1)
loc_00234C:
		moveq.l #$68,d0
		jsr     sub_002C74(pc)
		jsr     sub_0035DC(pc)
		moveq.l #$FF,d7
loc_002358:
		rts
loc_00235A:
		move.b  $0054(a0),d0
		move.w  $0008(a0),d1
		btst.l  #$02,d0
		bne.s   loc_002376
		btst.l  #$03,d0
		beq.s   loc_0023B2
		btst.l  #$01,d1
		bne.s   loc_00237C
		rts
loc_002376:
		btst.l  #$01,d1
		bne.s   loc_0023B2
loc_00237C:
		subq.b  #$01,$0063(a0)
		bpl.s   loc_0023B2
		movea.w $004C(a0),a1
		cmpi.b  #$01,$0000(a1)
		bne.s   sub_002390
