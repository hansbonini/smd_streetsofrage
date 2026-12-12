; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018E3C: 018E3C-018ECA (confirmed: executed in the CDL runs)

sub_018E3C:
		tst.l   ($DCD0).w
		bne.w   loc_018EC8
		move.b  #$01,($FA01).w
		move.w  $008C(a1),d0
		subi.w  #$0220,d0
		cmp.w   $0002(a1),d0
		bhi.w   loc_018EC8
		clr.b   ($FA1D).w
		btst.b  #$06,($FA05).w
		bne.s   loc_018E96
		movem.l a1-a2,-(a7)
		lea     ($DD80).w,a1
		lea     ($F400).w,a2
		jsr     (sub_010454).l
		movem.l (a7)+,a1-a2
		moveq.l #$00,d0
		tst.b   ($FA63).w
		bne.s   loc_018EB6
		move.b  ($FA61).w,d0
		beq.s   loc_018EC8
		subq.b  #$01,d0
		muls.w  #$0003,d0
		addi.w  #$000C,d0
		bra.s   loc_018EBC
loc_018E96:
		movem.l a1-a2,-(a7)
		lea     ($DD80).w,a1
		lea     ($F400).w,a2
		jsr     (sub_010454).l
		movem.l (a7)+,a1-a2
		move.w  ($FF02).w,d0
		cmpi.w  #$0004,d0
		beq.s   loc_018EC2
loc_018EB6:
		moveq.l #$00,d0
		move.b  ($FA63).w,d0
loc_018EBC:
		jmp     (sub_008454).l
loc_018EC2:
		move.b  #$01,($FA5A).w
loc_018EC8:
		rts
