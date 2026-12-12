; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AAA0: 00AAA0-00AB24 (confirmed: executed in the CDL runs)

sub_00AAA0:
		lea     $0064(a1),a2
		tst.w   (a2)+
		beq.s   loc_00AB00
		moveq.l #$00,d1
		move.b  $0003(a0),d1
		beq.s   loc_00AB00
		bsr.s   sub_00AB24
		beq.s   loc_00AB00
		tst.b   $0034(a1)
		beq.s   loc_00AADC
		cmpi.w  #$0078,$0028(a0)
		bcs.s   loc_00AB20
		cmpi.w  #$01C8,$0028(a0)
		bcc.s   loc_00AB20
		move.b  $0042(a1),d0
		andi.b  #$FE,$0037(a0)
		or.b    d0,$0037(a0)
		moveq.l #$02,d7
		rts
loc_00AADC:
		tst.w   $004C(a1)
		bne.s   loc_00AB20
		cmpi.b  #$03,$007C(a1)
		beq.s   loc_00AB20
		move.w  $0018(a1),d2
		sub.w   $0018(a0),d2
		bpl.s   loc_00AAF6
		neg.w   d2
loc_00AAF6:
		cmpi.w  #$0008,d2
		bgt.s   loc_00AB20
		moveq.l #$03,d7
		rts
loc_00AB00:
		moveq.l #$00,d1
		move.b  $0002(a0),d1
		beq.s   loc_00AB20
		lea     $0070(a1),a2
		tst.w   (a2)+
		beq.s   loc_00AB20
		bsr.s   sub_00AB24
		beq.s   loc_00AB20
		btst.b  #$00,$007C(a1)
		bne.s   loc_00AB20
		moveq.l #$01,d7
		rts
loc_00AB20:
		moveq.l #$00,d7
		rts
