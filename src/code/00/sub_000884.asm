; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000884: 000884-000936 (confirmed: executed in the CDL runs)

sub_000884:
		jmp     (sub_000200).w
loc_000888:
		moveq.l #$02,d0
loc_00088A:
		lea     ($FA6D).w,a2
		addq.b  #$01,$00(a2,d0.w)
loc_000892:
		lea     $0080(a1),a1
		dbf     d7,loc_000822
		movea.l ($FC14).w,a2
		move.w  (a2)+,d0
		move.l  a2,($FC2C).w
		movea.l a2,a3
		adda.w  d0,a2
		move.l  a2,($FC14).w
		cmpi.b  #$99,(a3)
		beq.s   loc_000910
loc_0008B2:
		move.b  $0004(a3),d3
		andi.w  #$0003,d3
		cmp.b   ($FB5B).w,d3
		bhi.s   loc_0008D0
		cmpi.b  #$03,($FF38).w
		beq.s   loc_0008E8
		move.b  (a3),d0
		bclr.l  #$07,d0
		beq.s   loc_0008E8
loc_0008D0:
		movea.l a3,a4
		lea     $0006(a4),a4
loc_0008D6:
		move.l  (a4)+,-$000A(a4)
		cmpi.b  #$99,-$000A(a4)
		beq.s   loc_0008EC
		move.w  (a4)+,-$0008(a4)
		bra.s   loc_0008D6
loc_0008E8:
		lea     $0006(a3),a3
loc_0008EC:
		cmpi.b  #$99,(a3)
		bne.s   loc_0008B2
		tst.w   ($FB1E).w
		bne.s   loc_0008FE
		move.b  #$02,($FA70).w
loc_0008FE:
		movea.l ($FC2C).w,a2
		cmpi.w  #$9900,(a2)
		beq.s   loc_000928
		move.w  #$0008,($FB14).w
		rts
loc_000910:
		tst.w   ($FB1E).w
		bne.s   loc_000928
		btst.b  #$06,($FA05).w
		bne.s   loc_000928
		clr.b   ($FA05).w
		clr.w   ($FB14).w
		rts
loc_000928:
		bset.b  #$03,($FA05).w
		move.w  #$000C,($FB14).w
		rts
