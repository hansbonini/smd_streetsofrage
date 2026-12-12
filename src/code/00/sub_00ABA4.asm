; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00ABA4: 00ABA4-00ABF8 (confirmed: executed in the CDL runs)

sub_00ABA4:
		moveq.l #$00,d0
		move.b  $0002(a1),d0
		beq.s   loc_00ABCC
		moveq.l #$00,d1
		move.b  $0003(a0),d1
		beq.s   loc_00ABCC
		bsr.s   sub_00ABF8
		beq.s   loc_00ABCC
		cmpi.w  #$0078,$0028(a0)
		bcs.s   loc_00ABF4
		cmpi.w  #$01C8,$0028(a0)
		bcc.s   loc_00ABF4
		moveq.l #$05,d7
		bra.s   loc_00ABF2
loc_00ABCC:
		moveq.l #$00,d1
		move.b  $0002(a0),d1
		beq.s   loc_00ABF4
		moveq.l #$00,d0
		move.b  $0003(a1),d0
		beq.s   loc_00ABF4
		bsr.s   sub_00ABF8
		beq.s   loc_00ABF2
		cmpi.w  #$0078,$0028(a0)
		bcs.s   loc_00ABF4
		cmpi.w  #$01C8,$0028(a0)
		bcc.s   loc_00ABF4
		moveq.l #$04,d7
loc_00ABF2:
		rts
loc_00ABF4:
		moveq.l #$00,d7
		rts
