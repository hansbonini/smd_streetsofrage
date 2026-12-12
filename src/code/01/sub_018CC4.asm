; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018CC4: 018CC4-018D46 (confirmed: executed in the CDL runs)

sub_018CC4:
		move.l  #$FFF00000,$000A(a1)
		jsr     sub_019074(pc)
		jsr     sub_0190E0(pc)
loc_018CD4:
		tst.b   ($FA1D).w
		bne.s   loc_018D44
		move.w  $008C(a1),d0
		subi.w  #$0200,d0
		cmp.w   $0002(a1),d0
		bcs.s   loc_018D44
		jsr     (sub_007EBE).l
		movem.l a1,-(a7)
		movea.l a6,a1
		moveq.l #$00,d1
		jsr     (sub_0103D0).l
		movem.l (a7)+,a1
		move.b  #$05,$0000(a6)
		move.w  #$0040,$0014(a6)
		move.w  #$00A8,$0018(a6)
		cmpi.w  #$0003,($FF02).w
		bne.s   loc_018D20
		move.w  #$0020,$0014(a6)
loc_018D20:
		move.b  #$01,($FA1D).w
		subi.w  #$0140,d0
		cmpi.w  #$0006,($FF02).w
		bne.s   loc_018D40
		move.w  #$0500,d1
		sub.w   ($E190).w,d1
		add.w   d1,$0018(a6)
		moveq.l #$C0,d0
loc_018D40:
		move.w  d0,$0010(a6)
loc_018D44:
		rts
